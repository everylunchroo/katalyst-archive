return function()
	return function(CTX)
		local j = game:GetService("Players")
		local o = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local A = game:GetService("Lighting")
		local B = game:GetService("UserInputService")
		local C = game:GetService("TeleportService")
		local D = game:GetService("HttpService")
		local E = game:GetService("VirtualUser")
		local F = game:GetService("VirtualInputManager")
		local G = game:GetService("CollectionService")
		local H = game:GetService("SoundService")
		local I = game:GetService("TweenService")
		local J = game:GetService("GuiService")
		local K = j.LocalPlayer or j.PlayerAdded:Wait()
		local L = CTX.ZeroUI()
		local M = "Rogue_Lineage"
		local N = 1087859240
		local O = {
			[3541961102] = "Gaia",
			[3541987450] = "Khei",
			[4597639767] = "Private",
			[5208655184] = "Rogue Lineage",
			[5583699265] = "Hub",
			[12687102410] = "Khei/Event",
		}
		local P = 4556484
		local Q = "rbxassetid://12187371840"
		local R = "rbxassetid://437475935"
		local T = "rbxassetid://2865227039"
		local U = "2452480039"
		local V = "rbxassetid://73239144351142"
		local W = {
			Locations = {
				["Oresfall"] = _cf(-1291, 143, 323),
				["Wayside Inn"] = _cf(1355, 144, 921),
				["Sentinel"] = _cf(1334, 146, 1622),
				["Central Sanctuary"] = _cf(1366, 262, 1617),
				["Brom (Sentinel Merchant)"] = _cf(1396, 287, 1710),
				["Santorini / Fir"] = _cf(1521, 455, 2939),
				["Cardinal Crossing"] = _cf(
					2000.60046,
					143.362045,
					-2276.92163,
					0.999785006,
					5.48514656e-08,
					-0.0207340494,
					-5.39884475e-08,
					1,
					4.21831174e-08,
					0.0207340494,
					-4.10546477e-08,
					0.999785006
				),
				["Castle Sanctuary"] = _cf(416, 3735, -36),
				["Crypt of Kings"] = _cf(508, 3703, -49),
				["Castle Rock / Spire"] = _cf(177, 3777, 167),
				["Temple of Fire"] = _cf(2955, 257, -26),
				["Flowerlight Town"] = _cf(2848, 256, 73),
				["Dormin / Scroomville"] = _cf(2852, 287, 76),
				["Renova"] = _cf(1576, 245, 1347),
				["Renova Jagen Ledge"] = _cf(1741, 234, 1317),
				["Cave / Snail Approach"] = _cf(2426, 26, 450),
				["Tundra 7 / Dorgoth"] = _cf(6142, 1344, 93),
				["Khei Spire Approach"] = _cf(6145, 1344, 118),
				["Flagellant's Spire (Purity)"] = _cf(-3622, 1220, 2241),
				["Khei Bounty Officer"] = _cf(-7164, 274, 2772),
			},
			KheiInns = {
				["Cavern Sanctuary"] = { keeper = "Inn Keeper", at = _vn(-3622, 1220, 2241) },
				["Southern Sanctuary"] = { keeper = "Inn Keeper", at = _vn(1576, 245, 1347) },
				["Central Sanctuary"] = { keeper = "Inn Keeper", at = _vn(1366, 262, 1617) },
				["Wayside Inn"] = { keeper = "Inn Keeper", at = _vn(1355, 144, 921) },
				["Oresfall"] = { keeper = "Inn Keeper", at = _vn(-1291, 143, 323) },
				["Renova"] = { keeper = "Inn Keeper", at = _vn(1576, 245, 1347) },
				["Flowerlight Town"] = { keeper = "Inn Keeper", at = _vn(2848, 256, 73) },
				["Castle Sanctuary"] = { keeper = "Inn Keeper", at = _vn(416, 3735, -36) },
			},
			Dungeons = {
				{ label = "Castle Rock", trigger = "CastleRockSnake" },
				{ label = "Deep Sunken", trigger = "evileye2" },
				{ label = "Crypt of Kings", trigger = "CryptTrigger" },
				{ label = "Temple of Fire", trigger = "MazeSnakes" },
			},
			ParryAnimations = {
				["rbxassetid://73239144351142"] = { name = "Special/Counter", delay = 0.02, hold = 0.25 },
				["rbxassetid://2604492936"] = { name = "Light/M1", delay = 0.05, hold = 0.28 },
				["rbxassetid://2604509857"] = { name = "M1 Swing 2", delay = 0.05, hold = 0.28 },
				["rbxassetid://2604512331"] = { name = "M1 Swing 3", delay = 0.05, hold = 0.28 },
				["rbxassetid://2604513567"] = { name = "M1 Swing 4", delay = 0.05, hold = 0.28 },
				["rbxassetid://2604515616"] = { name = "Heavy/Finisher", delay = 0.14, hold = 0.34 },
				["rbxassetid://5196551436"] = { name = "Skill Startup 1", delay = 0.09, hold = 0.32 },
				["rbxassetid://5196577540"] = { name = "Skill Startup 2", delay = 0.09, hold = 0.32 },
				["rbxassetid://5196776695"] = { name = "Weapon Skill 1", delay = 0.10, hold = 0.32 },
				["rbxassetid://5196782997"] = { name = "Weapon Skill 2", delay = 0.10, hold = 0.32 },
				["rbxassetid://5196963069"] = { name = "Weapon Skill 3", delay = 0.11, hold = 0.32 },
				["rbxassetid://5196975152"] = { name = "Weapon Skill 4", delay = 0.11, hold = 0.32 },
				["rbxassetid://5197099782"] = { name = "Heavy Skill 1", delay = 0.12, hold = 0.34 },
				["rbxassetid://5197111525"] = { name = "Heavy Skill 2", delay = 0.12, hold = 0.34 },
				["rbxassetid://5204003946"] = { name = "Thrust/Dash", delay = 0.07, hold = 0.30 },
				["rbxassetid://5204453430"] = { name = "Overhead", delay = 0.13, hold = 0.34 },
				["rbxassetid://7216854028"] = { name = "Combo Strike 1", delay = 0.06, hold = 0.28 },
				["rbxassetid://7216854161"] = { name = "Combo Strike 2", delay = 0.06, hold = 0.28 },
				["rbxassetid://2818022247"] = { name = "Rapier/Spear", delay = 0.05, hold = 0.28 },
				["rbxassetid://15933589192"] = { name = "New Strike 1", delay = 0.06, hold = 0.30 },
				["rbxassetid://15975920249"] = { name = "New Strike 2", delay = 0.06, hold = 0.30 },
				["rbxassetid://131481965346967"] = { name = "Special Cast", delay = 0.08, hold = 0.32 },
				["rbxassetid://2739347995"] = { name = "Slash Alt", delay = 0.06, hold = 0.28 },
				["rbxassetid://2916750659"] = { name = "Strike Alt", delay = 0.08, hold = 0.30 },
				["rbxassetid://2960432568"] = { name = "Dagger/Fist", delay = 0.04, hold = 0.26 },
				["rbxassetid://2986649587"] = { name = "Spear Thrust", delay = 0.07, hold = 0.30 },
				["rbxassetid://4027112893"] = { name = "Khei Skill 1", delay = 0.08, hold = 0.32 },
				["rbxassetid://4103271893"] = { name = "Khei Skill 2", delay = 0.09, hold = 0.32 },
				["rbxassetid://5985792885"] = { name = "Khei Skill 3", delay = 0.09, hold = 0.32 },
				["rbxassetid://6432593850"] = { name = "Spell Snap", delay = 0.06, hold = 0.30 },
				["rbxassetid://8047533775"] = { name = "Endgame Skill", delay = 0.08, hold = 0.32 },
				["rbxassetid://2560512359"] = { name = "Punch/Brawler", delay = 0.04, hold = 0.26 },
				["rbxassetid://1327087642"] = { name = "Cast Release", delay = 0.05, hold = 0.28 },
				["rbxassetid://1693890393"] = { name = "Sword Slash", delay = 0.05, hold = 0.28 },
				["rbxassetid://242076158"] = { name = "Legacy Swing", delay = 0.05, hold = 0.28 },
				["rbxassetid://11827591422"] = { name = "Dual Strike", delay = 0.06, hold = 0.28 },
			},
			ParryAbilities = {
				"Abyssal Scream",
				"Action Surge",
				"Agility",
				"Armis",
				"Augimas",
				"Augimas 2",
				"Axe Kick",
				"Bane",
				"Bomb Jump",
				"Bullseye",
				"Celeritas",
				"Chain Pull",
				"Chain of Fate",
				"Command Monsters",
				"Compress",
				"Contrarium",
				"Cruel Wind",
				"Custos",
				"Dagger Throw",
				"Dark Eruption",
				"Deep Sacrifice",
				"Deflecting Spin",
				"Demon Flip",
				"Disarming Strike",
				"Dominus",
				"Dragon Roar",
				"Duelist Dash",
				"Elegant Slash",
				"Ensnaring Strikes",
				"Ethereal Strike",
				"Falling Darkness",
				"Fimbulvetr",
				"Flash of Darkness",
				"Fons Vitae",
				"Gelidus",
				"Grapple",
				"Great Cyclone",
				"Heroic Volley",
				"Hoppa",
				"Hystericus",
				"Ignis",
				"Impale",
				"Justice Spears",
				"Leg Breaker",
				"Leviathan Plunge",
				"Light Piercer",
				"Lightning Drop",
				"Lightning Elbow",
				"Lightning Smite",
				"Mana Grenade",
				"Manus Dei",
				"Monastic Stance",
				"Needle's Eye",
				"Nocere",
				"Opal Shard",
				"Owl Slash",
				"Percutiens",
				"Pommel Strike",
				"Rampage",
				"Rising Cloud",
				"Rising Dragon",
				"Rod of Narsa",
				"Ruby Shard",
				"Sagitta Sol",
				"Sapphire Shard",
				"Secare",
				"Seismic Toss",
				"Serpent Strike",
				"Shadow Fan",
				"Shadowrush",
				"Shoulder Bash",
				"Snarvindur",
				"Soul Burst",
				"Soul Siphon",
				"Spin Kick",
				"Spinning Soul",
				"Subzero Strike",
				"Telorum",
				"Terra Rebus",
				"Tethering Lance",
				"The Wraith",
				"Thunder Spear Crash",
				"Thundering Leap",
				"Trahere",
				"Trickstus",
				"Trinket Shift",
				"Triple Dagger Throw",
				"Triple Strike",
				"Velo",
				"Viribus",
				"Void Slicer",
				"Void Spear",
				"Wing Soar",
				"Wrathful Leap",
			},
			Cooldowns = {
				skills = {
					["Wing Soar"] = 15,
					["Thunder Spear Crash"] = 15,
					["Dragon Roar"] = 15,
					["Ensnaring Strikes"] = 21,
					["Justice Spears"] = 1,
					["Triple Strike"] = 15,
					["Serpent Strike"] = 15,
					["Great Cyclone"] = 10,
					["Void Slicer"] = 10,
					["Deflecting Spin"] = 17,
					["Wrathful Leap"] = 11,
					["Shoulder Bash"] = 15,
					["Abyssal Scream"] = 15,
					["Demon Flip"] = 10,
					["Augimas"] = 4,
					["Augimas 2"] = 6.5,
					["Leg Breaker"] = 10,
					["Spin Kick"] = 10,
					["Axe Kick"] = 10,
					["Bomb Jump"] = 15,
					["Duelist Dash"] = 15,
					["Mana Grenade"] = 10,
					["Auto Reload"] = 20,
					["Needle's Eye"] = 10,
					["The Wraith"] = 2.5,
					["Elegant Slash"] = 10,
					["Sapphire Shard"] = 15,
					["Ruby Shard"] = 15,
					["Opal Shard"] = 15,
					["Bane"] = 40,
					["Grapple"] = 4,
					["Rising Cloud"] = 4,
					["Cruel Wind"] = 4,
					["Shadowrush"] = 8,
					["Light Piercer"] = 8.5,
					["Tethering Lance"] = 1,
					["Deep Sacrifice"] = 15,
					["Leviathan Plunge"] = 80,
					["Impale"] = 15,
					["Chain Pull"] = 15,
					["Action Surge"] = 22,
					["Pommel Strike"] = 15,
					["Disarming Strike"] = 30,
					["Hyper Body"] = 120,
					["Rod of Narsa"] = 5,
					["Counter"] = 10,
					["Dominus"] = 20,
					["Custos"] = 25,
					["Compress"] = 8,
					["Command Monsters"] = 2,
					["Shadow Fan"] = 10,
					["Ethereal Strike"] = 15,
					["Dagger Throw"] = 10,
					["Lethality"] = 30,
					["Falling Darkness"] = 25,
					["Lightning Drop"] = 6,
					["Lightning Elbow"] = 10,
					["Monastic Stance"] = 30,
					["Seismic Toss"] = 10,
					["Lightning Smite"] = 15,
					["Thundering Leap"] = 15,
					["Mirror"] = 10,
					["Soul Burst"] = 10,
					["Flock"] = 20,
					["Shift"] = 2.5,
					["Trinket Shift"] = 1,
					["Exhaust"] = 30,
					["Swiftfoot"] = 45,
					["Fury"] = 300,
					["Subzero Strike"] = 15,
					["Agility"] = 40,
				},
				spells = {
					["Celeritas"] = 3,
					["Gate"] = 1,
					["Gelidus"] = 3,
					["Ignis"] = 10,
					["Sagitta Sol"] = 3,
					["Snarvindur"] = 5,
					["Telorum"] = 4.5,
					["Trickstus"] = 3,
					["Velo"] = 1,
					["Contrarium"] = 10,
					["Hoppa"] = 5,
					["Percutiens"] = 4,
					["Hystericus"] = 3,
					["Verdien"] = 3,
					["Fons Vitae"] = 6.5,
					["Floresco"] = 3,
				},
				special = { Floresco = 5 },
			},
			TrinketTypes = {
				"Amulet",
				"Old Amulet",
				"Amulet of the White King",
				"Lannis's Amulet",
				"Lannis Amulet",
				"Ring",
				"Old Ring",
				"Signet Ring",
				"Goblet",
				"Idol of War",
				"Idol of the Forgotten",
				"Opal",
				"Opal Shard",
				"Ruby",
				"Ruby Shard",
				"Sapphire",
				"Sapphire Shard",
				"Emerald",
				"Diamond",
				"Ice Essence",
				"Azael Horn",
				"Phoenix Down",
				"Mysterious Artifact",
				"Philosopher's Stone",
				"Howler Friend",
				"Scroll",
				"Scroll of Armis",
				"Scroll of Celeritas",
				"Scroll of Contrarium",
				"Scroll of Fimbulvetr",
				"Scroll of Gelidus",
				"Scroll of Hoppa",
				"Scroll of Hystericus",
				"Scroll of Ignis",
				"Scroll of Manus Dei",
				"Scroll of Nocere",
				"Scroll of Percutiens",
				"Scroll of Sagitta Sol",
				"Scroll of Scrupus",
				"Scroll of Snarvindur",
				"Scroll of Sraunus",
				"Scroll of Telorum",
				"Scroll of Tenebris",
				"Scroll of Trahere",
				"Scroll of Trickstus",
				"Scroll of Velo",
				"Scroll of Viribus",
			},
			ScrollSpells = {
				"Armis",
				"Celeritas",
				"Contrarium",
				"Fimbulvetr",
				"Gelidus",
				"Hoppa",
				"Hystericus",
				"Ignis",
				"Manus Dei",
				"Nocere",
				"Percutiens",
				"Sagitta Sol",
				"Scrupus",
				"Snarvindur",
				"Sraunus",
				"Telorum",
				"Tenebris",
				"Trahere",
				"Trickstus",
				"Velo",
				"Viribus",
				"Floresco",
				"Perflora",
				"Fons Vitae",
				"Dominus",
				"Custos",
			},
			IngredientTypes = {
				"Blood Thorn",
				"Crown Flower",
				"Crystal Root",
				"Dire Flower",
				"Foul Root",
				"FreezeRoot",
				"Indie Flower",
				"Lava Flower",
				"Moss Plant",
				"Petri Flower",
				"Phoenix Flower",
				"Polar Plant",
				"Scroomflora",
				"Glow Scroom",
				"Stone Scroom",
			},
			OreTypes = { "Mythril", "Copper", "Iron", "Tin" },
			WeaponCraftTypes = { "Mythril Sword", "Mythril Spear", "Mythril Dagger", "Iron Bar", "Tin Bar" },
			Monsters = {
				"Shrieker",
				"Sealed Shrieker",
				"Howler",
				"Zombie Scroom",
				"Evil Eye",
				"Terra Serpent",
				"Ice Dragon",
				"Dragonling",
				"Deep Knight",
				"Wraith Knight",
				"The Yeti",
			},
			RaceColors = {
				Ashiin = _cr(235, 165, 75),
				Castellan = _cr(210, 210, 255),
				Dinakeri = _cr(160, 75, 225),
				Dzin = _cr(220, 80, 120),
				Fischeran = _cr(115, 215, 255),
				Gaian = _cr(150, 170, 185),
				Haseldan = _cr(225, 95, 75),
				Kasparan = _cr(240, 130, 65),
				Madrasian = _cr(190, 165, 130),
				Morvid = _cr(105, 95, 135),
				Navaran = _cr(255, 215, 100),
				Rigan = _cr(70, 155, 255),
				Scroom = _cr(210, 180, 145),
				Metascroom = _cr(170, 220, 185),
				Vind = _cr(175, 235, 255),
				Azael = _cr(255, 70, 70),
				Cameo = _cr(240, 180, 240),
			},
			ProgClasses = {
				"Sigil Knight",
				"Dark Sigil Knight",
				"Dragon Slayer",
				"Dragon Sage",
				"Oni",
				"Whisperer",
				"Faceless One",
				"Deep Knight",
				"Shinobi",
				"Illusionist",
				"Necromancer",
			},
			ParryBlockers = { "Grabbed", "Climbing", "ClimbCoolDown", "ManaStop", "SpellBlocking", "ActiveCast", "Stun" },
		}
		local X = {
			BlatantMode = _F,
			AntiKick = _T,
			NoKick = _T,
			SpoofTheSoul = _F,
			SpoofAcrobat = _F,
			CriticalDistance = 120,
			AutoParry = _F,
			AutoPerfectBlock = _F,
			EnableCustomBlocks = _F,
			ActiveCustomBlocks = {},
			ParryDebug = _F,
			ParryAbilities = {},
			AutoCounter = {},
			ParryFovAngle = 140,
			ParryPingAdjust = _T,
			ParryCustomDelay = _F,
			ParryCustomDelayMs = 45,
			ParryIgnoreVisibility = _F,
			ParryDisableWhenUnfocused = _T,
			ParrySemiBlatantBlock = _F,
			ObserveBlock = _F,
			HoldBlock = _F,
			HoldBlockDelay = 0.25,
			CooldownIndicator = _F,
			JudgementTool = _F,
			JudgementDelay = 0.08,
			SilentAim = _F,
			SilentAimMode = "Legit",
			SilentAimSmooth = 4,
			SilentAimFov = 180,
			SilentAimMobs = _F,
			SilentAimVisibleCheck = _T,
			IgnoreBlocking = _F,
			HideFovCircle = _F,
			FovCircleColor = _cr(255, 255, 255),
			AttachToBack = _F,
			AutoWeapon = _F,
			Autoclicker = _F,
			AutoclickerHold = _F,
			AutoclickerCPS = 10,
			AutoclickerSpellCheck = _T,
			AutoclickerInventoryCheck = _T,
			AutoclickerAllowedSpells = {},
			RuneCastGuard = _F,
			RuneCastCast = {},
			RuneCastSnap = {},
			BetterManaCharge = _F,
			AutoCharge = _F,
			AutoChargeThreshold = 80,
			ManaStop = _F,
			DirectionalManaRun = _F,
			TrainClimb = _F,
			SnapTrain = _F,
			AutoBard = _F,
			BetterUnequip = _F,
			AutoMisogi = _F,
			NoHystericus = _F,
			PerfloraTeleport = _F,
			SpellBlocking = _F,
			AntiGlobus = _F,
			AntiVampirism = _F,
			ManaOverlay = _F,
			ChangeManaColor = _F,
			ManaColorValue = _cr(0, 175, 255),
			RainbowMana = _F,
			ChangeVulnColor = _F,
			VulnColorValue = _cr(255, 65, 95),
			RainbowVulnere = _F,
			AutoTrinket = _F,
			TrinketRange = 250,
			TrinketBotSpeed = 80,
			TrinketBotPing = 250,
			KickOnTrinket = _F,
			KickTrinketList = { ["Azael Horn"] = _T, ["Phoenix Down"] = _T, ["Lannis's Amulet"] = _T },
			PickupTrinkets = _T,
			PickupScrolls = _T,
			PickupIceEssence = _T,
			PickupMythicsArtifacts = _T,
			PickupEventItems = _T,
			AutoBag = _F,
			BotBagRange = 45,
			ShowBagRange = _F,
			LootAreaRadius = 90,
			DayFarm = _F,
			DayFarmMode = "Legit",
			DayGoal = 5,
			DayFarmRange = 450,
			DayFarmUseChair = _F,
			DayFarmAutoPopPD = _T,
			DayFarmIgnoreFriends = _T,
			CastleRockFarm = _F,
			CastleStayInServer = _F,
			CastleOnlyLootRoom = _F,
			CastleSkipIllusionist = _T,
			CastlePickupTrinkets = _T,
			CastlePickupScrolls = _T,
			CastlePickupIceEssence = _T,
			CastlePickupMythicsArtifacts = _T,
			CastlePickupEventItems = _T,
			CastleMinPlayers = 0,
			CastleMinLastLooted = 0,
			CastleLoopWait = 600,
			CastleHoldPebble = _F,
			ProgClass = "Sigil Knight",
			ProgGoToKhei = _F,
			ProgStayInServer = _F,
			ProgSkipIllusionist = _T,
			ProgProximity = 350,
			ScroomBotEnabled = _F,
			ScroomBotTarget = "",
			RotBotEnabled = _F,
			RotMaster = "",
			RotAlts = "",
			RotSpeed = 70,
			HealerBotEnabled = _F,
			HealerTarget = "",
			HealerVision = _F,
			GripBotEnabled = _F,
			GripMaster = "",
			GripTargets = "",
			GripProximity = 200,
			GripStopOnIllusionist = _T,
			AutoPotion = _F,
			PotionType = "Health Potion",
			AutoPopPDs = _F,
			AutoResurrection = _F,
			AutoCraft = _F,
			WeaponType = "Mythril Sword",
			AutoCraftDelay = 0.35,
			DoubleCraft = _F,
			AutoDropItems = {},
			AutoIngredient = _F,
			IngredientRange = 180,
			IngredientTypes = {},
			NodeOres = {},
			InstantMine = _F,
			GachaStopRolls = {},
			SpeedBoost = _F,
			SpeedBoostValue = 28,
			GelidusSpeed = 110,
			ClimbBoost = _F,
			ClimbBoostValue = 35,
			Flight = _F,
			BetterFlight = _F,
			FlightSpeed = 85,
			Fling = _F,
			FlingSpeed = 120,
			Noclip = _F,
			NoFall = _F,
			FallDamageReducer = _F,
			NoKillBricks = _F,
			NoOrderlyBarriers = _F,
			NoMobTrigger = _F,
			NoInsane = _F,
			NoSanity = _F,
			NoBlindness = _F,
			NoBlur = _F,
			FireProtection = _F,
			TemperatureLock = _F,
			AntiAFK = _T,
			Freecam = _F,
			FreecamSpeed = 60,
			FreecamMoveCharacter = _F,
			FOVAngle = 70,
			SelectedLocation = "Oresfall",
			MenuTeleportDest = "Central Sanctuary",
			MenuTeleportPlayer = "",
			GateLocation = "",
			WaypointName = "",
			SelectedWaypoint = "",
			VisualizePoints = _F,
			PathName = "",
			SavedPathsSelected = "",
			PointWaitTime = 0.4,
			ActiveMacros = {},
			PlayerESP = _F,
			PlayerName = _T,
			PlayerBox = _F,
			PlayerHealth = _T,
			PlayerESPInfo = { ["Class"] = _T, ["Days"] = _T, ["Danger"] = _T },
			PlayerHoverDetails = _F,
			PlayerRange = 2500,
			PlayerHealthview = _F,
			PlayerHealthviewRange = 180,
			PlayerChams = _F,
			PlayerFriendlyChams = _T,
			PlayerLowHealth = _F,
			PlayerAimbotChams = _F,
			PlayerAimbotChamsColor = _cr(255, 65, 115),
			PlayerRacialChams = _F,
			PlayerChamsPulse = _F,
			PlayerChamsOccluded = _T,
			PlayerESPColor = _cr(0, 210, 255),
			DamageIndicator = _F,
			DamageIndicatorMobs = _F,
			DamageIndicatorRange = 200,
			MonsterEsp = _F,
			MonsterName = _T,
			MonsterBox = _F,
			MonsterHealth = _T,
			MonsterChams = _F,
			MonsterChamsOccluded = _T,
			MonsterRange = 1200,
			MonsterESPColor = _cr(255, 110, 70),
			ShriekerChams = _F,
			TrinketEsp = _F,
			TrinketShowArea = _F,
			TrinketTypes = {},
			TrinketIgnoreRangeTypes = { ["Scroll"] = _T, ["Mysterious Artifact"] = _T, ["Azael Horn"] = _T },
			TrinketESPColor = _cr(255, 215, 70),
			IngredientEsp = _F,
			ore_esp = _F,
			mythril_esp = _T,
			copper_esp = _T,
			iron_esp = _T,
			tin_esp = _T,
			ore_range = 800,
			FallionEsp = _F,
			NpcEsp = _F,
			CharCustomMaster = _F,
			CharBundle = "",
			BundleHeadSize = 1,
			BundleHeadY = 0,
			BundleHeadZ = 0,
			BundleExtraWear = _F,
			BundleSnap = _F,
			CharCustomBody = "",
			CharCustomHead = "",
			CharShirt = "",
			CharPants = "",
			RLFaceColor = _cr(255, 255, 255),
			ClothingDye = _cr(195, 33, 72),
			HideSigilHelmet = _F,
			SkinWeapon = "Sword",
			SkinAsset = "",
			SkinColor = _cr(255, 255, 255),
			SkinRemoveEnchant = _F,
			SkinSnap = _F,
			SkinX = 0,
			SkinY = 0,
			SkinZ = 0,
			SkinRotX = 0,
			SkinRotY = 0,
			SkinRotZ = 0,
			SkinScale = 1,
			SkinLength = 1,
			StreamerMode = _F,
			StreamerName = "Anonymous",
			StreamerScramble = _F,
			BetterLeaderboard = _F,
			LeaderboardObserve = _F,
			SpoofDays = _F,
			CustomDays = 0,
			Fullbright = _F,
			BrightnessLevel = 2,
			NoFog = _F,
			ChangeTime = _F,
			ClockTimeValue = 12,
			NoTextures = _F,
			DisableSnow = _F,
			DisableGPURendering = _F,
			BotCustomFPS = _F,
			BotFPS = 30,
			SafeServer = _F,
			SafeServerSound = _T,
			SafeServerAutoPlay = _F,
			SafeServerMenuIntruder = _T,
			SafeServerJoinLeave = _F,
			SafeServerCustomFPS = _F,
			SafeServerFPS = 15,
			SafeServerPing = 250,
			ModeratorDetector = _T,
			DangerHealth = 70,
			ProximityNotifier = _F,
			ProximityDistance = 120,
			ProximityIgnoreAllies = _T,
			AutoFriendAlly = _F,
			AutoHousemateAlly = _F,
			IgnoreFriendly = _T,
			IgnoreDanger = _F,
			AvoidOtherBots = _F,
			SkipIllusionist = _T,
			ShowInArtifactStream = _T,
			HopTo = "Random",
			HopTimer = _F,
			HopTimerMinutes = 25,
			JoinOldestServer = _F,
			JoinSmallestServer = _F,
			JoinLargestServer = _F,
			MinPlayersInServer = 1,
			PSCode = "",
			PSServerList = "",
			JobIdInput = "",
			ServerPlayerInput = "",
			WebhookURL = "",
			WebhookAlertPing = "",
			WebhookUsername = "Katalyst",
			ProgWebhook = _F,
			StayInServer = _F,
			ExecuteOnServerhop = _F,
			LovenseTriggers = {},
			LovenseStrength = 8,
			LovenseSeconds = 2,
			NsfwMode = _F,
			OrigLighting = nil,
			OrigFOV = nil,
			OrigFallHeight = nil,
			OrigNameCache = {},
			SavedWaypoints = {},
			SavedPaths = {},
			PrivateServers = {},
			Allies = {},
			HooksInstalled = _F,
			NoFallUntil = 0,
			ParryCoolUntil = 0,
			CurrentAimTarget = nil,
			RecentHops = {},
		}
		local Y = {}
		local Z = {}
		local aa = {}
		local ac = {}
		local ad = {}
		local ae = {}
		local af = {}
		local ag = {}
		local ah = {}
		local ai = {}
		local aj = {}
		local ak = { Namecall = nil, NewIndex = nil, Destroy = nil, FireServer = nil }
		local function al(am, fn, ...)
			local ok, an = _pc(fn, ...)
			if not ok and not Z[am] then
				Z[am] = _T
				warn("[KatalystHub:" .. M .. "] " .. _ts(am) .. ": " .. _ts(an))
			end
			return ok, an
		end
		local function am(an)
			local ao = Y[an]
			if ao then
				if _tf(ao) == "RBXScriptConnection" or (type(ao) == "table" and type(ao.Disconnect) == "function") then
					_pc(function()
						ao:Disconnect()
					end)
				end
				Y[an] = nil
			end
		end
		local an = _T
		Y._WindowFocused = B.WindowFocused:Connect(function()
			an = _T
		end)
		Y._WindowFocusReleased = B.WindowFocusReleased:Connect(function()
			an = _F
		end)
		local function ao()
			if type(iswindowactive) == "function" then
				local ok, ap = _pc(iswindowactive)
				if ok and type(ap) == "boolean" then
					return ap
				end
			elseif type(isrbxactive) == "function" then
				local ok, ap = _pc(isrbxactive)
				if ok and type(ap) == "boolean" then
					return ap
				end
			end
			return an
		end
		local function ap()
			return K and K.Character
		end
		local function aq(ar)
			local as = ar or ap()
			return as and as:FindFirstChild("HumanoidRootPart")
		end
		local function ar(as)
			local at = as or ap()
			return at and at:FindFirstChildOfClass("Humanoid")
		end
		local function as(at, au, av, aw)
			al("SoundAlert", function()
				local ax = _iw("Sound")
				ax.SoundId = at or R
				ax.Volume = au or 2.5
				ax.PlaybackSpeed = av or 1.35
				ax.RollOffMaxDistance = aw or 80
				ax.Parent = H
				ax:Play()
				_tkd(4, function()
					if ax and ax.Parent then
						ax:Destroy()
					end
				end)
			end)
		end
		local function at(au)
			local av = o:FindFirstChild("Requests")
			if av then
				local aw = av:FindFirstChild(au, _T)
				if aw then
					return aw
				end
			end
			local aw = o:FindFirstChild(au, _T)
			if aw and (aw:IsA("RemoteEvent") or aw:IsA("RemoteFunction")) then
				return aw
			end
			return nil
		end
		local function au()
			local av = ap()
			if not av then
				return nil
			end
			local aw = av:FindFirstChild("CharacterHandler", _T)
			if not aw then
				return nil
			end
			return aw:FindFirstChild("Remotes")
		end
		local function av(aw, ...)
			local ax = au()
			if not ax then
				return _F
			end
			local ay = ax:FindFirstChild(aw)
			if ay and ay:IsA("RemoteEvent") then
				al("CharRemote:" .. aw, ay.FireServer, ay, ...)
				return _T
			end
			return _F
		end
		local function aw(ax, ...)
			local ay = at(ax)
			if ay and ay:IsA("RemoteEvent") then
				al("ReqRemote:" .. ax, ay.FireServer, ay, ...)
				return _T
			end
			return _F
		end
		local function ax(ay, ...)
			local az = at(ay)
			if az and az:IsA("RemoteFunction") then
				return al("Invoke:" .. ay, az.InvokeServer, az, ...)
			end
			return _F, nil
		end
		local function ay(az)
			local aA = o:FindFirstChild("Requests")
			local aB = aA and aA:FindFirstChild("Get")
			if aB and aB:IsA("RemoteFunction") then
				local ok, aC = al("Requests.Get:" .. _ts(az), aB.InvokeServer, aB, utf8.char(65532) .. "", az)
				if ok and type(aC) == "table" then
					return aC[az]
				end
			end
			return nil
		end
		local function az()
			return at("ApplyFallDamage") or at("FallDamage")
		end
		local function aA(aB, aC)
			local aD = az()
			if aD and aD:IsA("RemoteEvent") then
				if aC ~= nil then
					al("FallDamage", aD.FireServer, aD, aB, aC)
				else
					al("FallDamage", aD.FireServer, aD, aB)
				end
				return _T
			end
			return _F
		end
		local function aB(aC)
			local aD = at("PostDialogue") or at("SendDialogue") or at("Dialogue")
			if aD and aD:IsA("RemoteEvent") then
				if aC == _T then
					al("DialogueExit", aD.FireServer, aD, { exit = _T })
				else
					al("DialogueChoice", aD.FireServer, aD, { choice = aC })
				end
				return _T
			end
			return _F
		end
		local function aC(aD)
			if not aD then
				return _F
			end
			local cd = aD:IsA("ClickDetector") and aD or aD:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				local ok = _pc(fireclickdetector, cd)
				if ok then
					return _T
				end
			end
			local pp = aD:IsA("ProximityPrompt") and aD or aD:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if pp and type(fireproximityprompt) == "function" then
				local ok = _pc(fireproximityprompt, pp)
				if ok then
					return _T
				end
			end
			return _F
		end
		local function aD(aE)
			if not aE or not aE:IsA("BasePart") then
				return _F
			end
			local aF = aq()
			if not aF or type(firetouchinterest) ~= "function" then
				return _F
			end
			local ok = _pc(function()
				firetouchinterest(aF, aE, 0)
				_tkw(0.03)
				firetouchinterest(aF, aE, 1)
			end)
			return ok
		end
		local function aE(aF)
			if not aF then
				return _F
			end
			if type(replicatesignal) == "function" and aF.MouseButton1Click then
				local ok = _pc(replicatesignal, aF.MouseButton1Click)
				if ok then
					return _T
				end
			end
			if type(firesignal) == "function" and aF.MouseButton1Click then
				local ok = _pc(firesignal, aF.MouseButton1Click)
				if ok then
					return _T
				end
			end
			return _F
		end
		local function aF()
			local ok = ax("ReturnToMenu")
			if ok then
				return _T
			end
			local aG = K and K:FindFirstChild("PlayerGui")
			local aH = aG and aG:FindFirstChild("MenuReturnGui")
			local aI = aH and aH:FindFirstChild("Menu", _T)
			if aI then
				return aE(aI)
			end
			return _F
		end
		local function aG(aH)
			if aw("JoinPublicServer", aH) then
				return _T
			end
			C:TeleportToPlaceInstance(game.PlaceId, aH, K)
			return _T
		end
		local function aH(aI)
			if aw("JoinPrivateServer", aI) then
				return _T
			end
			L:Notify({ Title = "Private Server", Description = "JoinPrivateServer remote not found", Time = 3 })
			return _F
		end
		local function aI()
			local aJ = K and K:FindFirstChild("PlayerGui")
			local aK = aJ and aJ:FindFirstChild("ServerStatsGui")
			local aL = aK and aK:FindFirstChild("Stats", _T)
			local aM = aL and aL:FindFirstChild("ServerName")
			local aN = aL and aL:FindFirstChild("ServerRegion")
			local aO = aM and aM:IsA("TextLabel") and (aM.Text:match("Server Name: (.+)") or aM.Text) or "Unknown"
			local aP = aN and aN:IsA("TextLabel") and (aN.Text:match("Server Region: (.+)") or aN.Text) or "Unknown"
			return aO, aP
		end
		local function aJ()
			local aK = ap()
			if not aK then
				return _F
			end
			if G:HasTag(aK, "Danger") or aK:FindFirstChild("Danger") or aK:GetAttribute("Danger") then
				return _T
			end
			if K and K:FindFirstChild("Danger") then
				return _T
			end
			return _F
		end
		local function aK(aL)
			if not aL or aL == K then
				return _T
			end
			if X.Allies[aL.UserId] then
				return _T
			end
			if X.AutoFriendAlly and K then
				local ok, aM = _pc(function()
					return K:IsFriendsWith(aL.UserId)
				end)
				if ok and aM then
					return _T
				end
			end
			if X.AutoHousemateAlly and K then
				local aM = K:FindFirstChild("leaderstats")
				local aN = aL:FindFirstChild("leaderstats")
				local aO = aM and aM:FindFirstChild("LastName")
				local aP = aN and aN:FindFirstChild("LastName")
				if aO and aP and _ts(aO.Value) ~= "" and aO.Value == aP.Value then
					return _T
				end
			end
			return _F
		end
		local function aL(aM)
			if not aM or not aM.Character then
				return _F
			end
			local bp = aM:FindFirstChildOfClass("Backpack")
			if
				bp and (bp:FindFirstChild("Observe") or bp:FindFirstChild("Observing") or bp:FindFirstChild("MindMage"))
			then
				return _T
			end
			if aM.Character:FindFirstChild("Observe") or aM.Character:FindFirstChild("Observing") then
				return _T
			end
			if aM.Character:FindFirstChild("MindMage", _T) then
				return _T
			end
			return _F
		end
		local function aM(aN)
			if not aN or aN == K then
				return nil
			end
			if ag[aN.UserId] then
				return ag[aN.UserId]
			end
			local ok, aO = _pc(function()
				return aN:IsInGroup(P)
			end)
			if ok and aO then
				local aP, aQ = _pc(function()
					return aN:GetRoleInGroup(P)
				end)
				local aR = (aP and aQ and aQ ~= "Guest") and ("Group Mod [" .. _ts(aQ) .. "]") or "is a Moderator"
				ag[aN.UserId] = aR
				return aR
			end
			return nil
		end
		local function aN()
			local aO = ap()
			if not aO then
				return _F
			end
			for _, b in _ip(W.ParryBlockers) do
				if aO:FindFirstChild(b) then
					return _F
				end
			end
			if G:HasTag(aO, "Knocked") or G:HasTag(aO, "Unconscious") then
				return _F
			end
			return _T
		end
		local function aO(aP, aQ)
			al("KeyTap", function()
				if type(F.SendKeyEvent) == "function" then
					F:SendKeyEvent(_T, aP, _F, game)
					_tkw(aQ or 0.05)
					F:SendKeyEvent(_F, aP, _F, game)
				end
			end)
		end
		local function aP(aQ, aR)
			aR = aR or 0.28
			if aQ == "vim" then
				aO(Enum.KeyCode.F, aR)
				return
			end
			local aS = au()
			local aT = aS and aS:FindFirstChild("Block")
			local aU = aS and aS:FindFirstChild("Unblock")
			if aT and aU and aT:IsA("RemoteEvent") and aU:IsA("RemoteEvent") then
				if aQ == "semiblatant" then
					_tks(function()
						_pc(aT.FireServer, aT, _F)
						_tkw(_mn(aR, 0.14))
						_pc(aU.FireServer, aU, _F)
					end)
				else
					_pc(aT.FireServer, aT, _F)
					_tkd(aR, function()
						if aU and aU.Parent then
							_pc(aU.FireServer, aU, _F)
						end
					end)
				end
			else
				aO(Enum.KeyCode.F, aR)
			end
		end
		local function aQ(aR, aS, fn)
			am(aR)
			X[aR] = _T
			_tks(function()
				while X[aR] and not L.Unloaded do
					al("Loop:" .. aR, fn)
					_tkw(aS)
				end
			end)
		end
		local function aR(aS, aT)
			if type(X.WebhookURL) ~= "string" then
				return _F
			end
			if
				not (
					X.WebhookURL:match("^https://discord%.com/api/webhooks/%d+/%S+$")
					or X.WebhookURL:match("^https://discordapp%.com/api/webhooks/%d+/%S+$")
				)
			then
				return _F
			end
			local aU = (syn and syn.request) or http_request or request
			if type(aU) ~= "function" then
				return _F
			end
			local aV = (#X.WebhookAlertPing > 0) and (X.WebhookAlertPing .. " ") or ""
			local aW, aX = aI()
			local aY = D:JSONEncode({
				username = (#X.WebhookUsername > 0) and X.WebhookUsername or "Katalyst",
				content = aV ~= "" and aV or nil,
				embeds = {
					{
						title = aS,
						description = aT .. _sf("\n**Server:** `%s (%s)` | `%s`", aW, aX, _ts(game.JobId)),
						color = 12788040,
					},
				},
			})
			local ok = _pc(
				aU,
				{ Url = X.WebhookURL, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aY }
			)
			return ok
		end
		local function aS(aT)
			local aU = aq()
			if not aU or not aT then
				return _F
			end
			local aV = (aU.Position - aT.Position).Magnitude
			if not X.BlatantMode and aV > 200 then
				L:Notify({
					Title = "Katalyst",
					Description = _sf("Refused a %.0f-stud teleport (enable Blatant Mode)", aV),
					Time = 3,
				})
				return _F
			end
			X.NoFallUntil = tick() + 3
			aU.CFrame = aT
			aU.AssemblyLinearVelocity = _V3.zero
			return _T
		end
		local function aT(aU, aV)
			local aW = aq()
			if not aW or not aU then
				return _F
			end
			local aX = (aW.Position - aU).Magnitude
			if aX <= 6 then
				return _T
			end
			if X.BlatantMode then
				X.NoFallUntil = tick() + 2
				local aY = _mc(aX / _mx(aV or X.TrinketBotSpeed or 80, 30), 0.05, 8)
				local aZ = I:Create(aW, _tw(aY, Enum.EasingStyle.Linear), { CFrame = _cf(aU + _vn(0, 3, 0)) })
				aZ:Play()
				local a0 = tick() + aY + 0.1
				while tick() < a0 and not L.Unloaded do
					_tkw(0.05)
				end
				return _T
			end
			local aY = ar()
			if aY then
				aY:MoveTo(aU)
			end
			return _F
		end
		local function aU(aV)
			for id, aW in _pr(aa) do
				if _ssb(id, 1, #aV) == aV then
					_pc(function()
						if aW and aW.Destroy then
							aW:Destroy()
						elseif aW and aW.Remove then
							aW:Remove()
						end
					end)
					aa[id] = nil
				end
			end
		end
		local function aV(id, aW, aX, aY, aZ, a0)
			if not aW or not aW.Parent then
				return
			end
			local hl = aa[id]
			if not hl or not hl.Parent then
				hl = _iw("Highlight")
				hl.Name = "_ZeroESP_" .. id
				hl.Adornee = aW
				hl.Parent = aW
				aa[id] = hl
			end
			hl.FillColor = aX
			hl.OutlineColor = _cn(1, 1, 1)
			hl.FillTransparency = a0 and (0.45 + 0.35 * math.sin(tick() * 4)) or 0.6
			hl.DepthMode = aZ and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
			if aY then
				local a1 = id .. "_BB"
				local bb = aa[a1]
				local a2 = aW:IsA("BasePart") and aW or aW:FindFirstChildWhichIsA("BasePart", _T)
				if a2 then
					if not bb or not bb.Parent then
						bb = _iw("BillboardGui")
						bb.Name = "_ZeroBB_" .. id
						bb.AlwaysOnTop = _T
						bb.Size = _uo(200, 42)
						bb.StudsOffset = _vn(0, 3.2, 0)
						bb.Adornee = a2
						local a3 = _iw("TextLabel")
						a3.Name = "Info"
						a3.Size = _us(1, 1)
						a3.BackgroundTransparency = 1
						a3.Font = Enum.Font.GothamBold
						a3.TextSize = 13
						a3.TextStrokeTransparency = 0.35
						a3.Parent = bb
						bb.Parent = a2
						aa[a1] = bb
					end
					local a3 = bb:FindFirstChild("Info")
					if a3 and a3:IsA("TextLabel") then
						a3.TextColor3 = aX
						a3.Text = aY
					end
				end
			end
		end
		local function aW(aX, aY)
			if X.ParryIgnoreVisibility then
				return _T
			end
			local aZ = workspace.CurrentCamera
			if not aZ or not aX or not aY then
				return _F
			end
			local _, a0 = aZ:WorldToScreenPoint(aY.Position)
			if not a0 then
				return _F
			end
			local a1 = (aY.Position - aX.Position)
			if a1.Magnitude <= 0.01 then
				return _T
			end
			local a2 = aX.CFrame.LookVector:Dot(a1.Unit)
			if a2 <= math.cos(_mr(X.ParryFovAngle / 2)) then
				return _F
			end
			local a3 = _RP.new()
			a3.FilterType = Enum.RaycastFilterType.Exclude
			a3.FilterDescendantsInstances = { ap(), aY.Parent }
			local a4 = workspace:Raycast(aZ.CFrame.Position, aY.Position - aZ.CFrame.Position, a3)
			return a4 == nil
		end
		local function aX(aY, aZ, a0)
			local a1 = workspace.CurrentCamera
			local a2 = aq()
			if not a1 or not a2 then
				return nil
			end
			local a3 = B:GetMouseLocation()
			local a4, a5 = nil, aY or 180
			local function a6(a7, a8)
				if not a7 or a7 == ap() then
					return
				end
				local a9 = a7:FindFirstChildOfClass("Humanoid")
				local a_ = a7:FindFirstChild("Head") or a7:FindFirstChild("HumanoidRootPart")
				if not a9 or a9.Health <= 0 or not a_ then
					return
				end
				if X.IgnoreBlocking and a7:FindFirstChild("SpellBlocking") then
					return
				end
				if a8 then
					local ba = j:GetPlayerFromCharacter(a7)
					if ba and aK(ba) then
						return
					end
				end
				if (a_.Position - a2.Position).Magnitude > 130 then
					return
				end
				local ba, bd = a1:WorldToViewportPoint(a_.Position)
				if not bd then
					return
				end
				local be = (_v2(ba.X, ba.Y) - a3).Magnitude
				if be < a5 then
					if not aZ or aW(a2, a_) then
						a5 = be
						a4 = a_
					end
				end
			end
			for _, a7 in _ip(j:GetPlayers()) do
				if a7 ~= K and a7.Character then
					a6(a7.Character, _T)
				end
			end
			if a0 then
				local a7 = workspace:FindFirstChild("Live")
				if a7 then
					for _, m in _ip(a7:GetChildren()) do
						if m:IsA("Model") and not j:GetPlayerFromCharacter(m) then
							a6(m, _F)
						end
					end
				end
			end
			return a4
		end
		local function aY(aZ)
			if not aZ then
				return nil, 0
			end
			local nm = aZ.Name or ""
			local a0 = _slw(nm)
			if a0:find("scroll") then
				return nm, 4
			elseif
				a0:find("azael")
				or a0:find("phoenix")
				or a0:find("lannis")
				or a0:find("white king")
				or a0:find("philosopher")
				or a0:find("artifact")
				or a0:find("howler friend")
			then
				return nm, 5
			elseif a0:find("ice essence") or a0:find("opal") then
				return nm, 4
			elseif
				a0:find("diamond")
				or a0:find("emerald")
				or a0:find("ruby")
				or a0:find("sapphire")
				or a0:find("idol")
			then
				return nm, 3
			elseif a0:find("amulet") or a0:find("ring") or a0:find("goblet") or a0:find("trinket") then
				return nm, 2
			end
			for _, kw in _ip(W.TrinketTypes) do
				if a0:find(_slw(kw), 1, _T) then
					return nm, 2
				end
			end
			return nil, 0
		end
		local function aZ()
			if X.HooksInstalled then
				return
			end
			X.HooksInstalled = _T
			if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
				al("Hook:Namecall", function()
					ak.Namecall = hookmetamethod(game, "__namecall", function(self, ...)
						local a0 = getnamecallmethod()
						local a1 = { ... }
						if (X.AntiKick or X.NoKick) and a0 == "Kick" and self == K then
							return nil
						end
						if a0 == "HasTag" and a1[2] then
							if X.SpoofTheSoul and a1[2] == "The Soul" then
								return _T
							end
							if X.SpoofAcrobat and a1[2] == "Acrobat" then
								return _T
							end
						end
						if (a0 == "FireServer" or a0 == "InvokeServer") and _tf(self) == "Instance" then
							local a2 = self.Name
							if
								(X.NoFall or X.FallDamageReducer or tick() < (X.NoFallUntil or 0))
								and (a2 == "ApplyFallDamage" or a2 == "FallDamage")
							then
								if X.NoFall or tick() < (X.NoFallUntil or 0) then
									return nil
								elseif
									X.FallDamageReducer
									and type(a1[1]) == "table"
									and type(a1[1][1]) == "number"
								then
									a1[1][1] = a1[1][1] * 0.25
									return ak.Namecall(self, table.unpack(a1))
								end
							end
							if X.RuneCastGuard and (a2 == "LeftClick" or a2 == "RightClick") then
								local a3 = ap()
								local a4 = a3 and a3:FindFirstChild("Mana")
								if a4 and a4.Value == 0 then
									local wl = (a2 == "RightClick") and X.RuneCastSnap or X.RuneCastCast
									for _, a5 in _ip(a3:GetChildren()) do
										if a5:FindFirstChild("Spell") and wl[a5.Name] ~= _T then
											return nil
										end
									end
								end
							end
							if
								X.SilentAim
								and X.SilentAimMode == "Silent"
								and X.CurrentAimTarget
								and (a2 == "MouseActionReplicated" or a2 == "LeftClick" or a2 == "RightClick")
							then
								for i, v in _ip(a1) do
									if _tf(v) == "CFrame" then
										a1[i] = _cf(X.CurrentAimTarget.Position)
									elseif _tf(v) == "Vector3" then
										a1[i] = X.CurrentAimTarget.Position
									end
								end
								return ak.Namecall(self, table.unpack(a1))
							end
						end
						return ak.Namecall(self, ...)
					end)
				end)
			elseif type(getrawmetatable) == "function" then
				al("Hook:RawMeta", function()
					local mt = getrawmetatable(game)
					if mt and type(mt.__namecall) == "function" then
						ak.Namecall = mt.__namecall
					end
				end)
			end
			if type(hookfunction) == "function" then
				al("Hook:Destroy", function()
					local a0
					a0 = hookfunction(workspace.Destroy, function(self, ...)
						if
							(X.AntiKick or X.NoKick)
							and _tf(self) == "Instance"
							and self:IsDescendantOf(K)
							and not self:FindFirstChild("CharacterHandler")
						then
							return nil
						end
						return a0(self, ...)
					end)
					ak.Destroy = a0
				end)
			end
			if type(getconnections) == "function" and K and K.Idled then
				al("Hook:Idled", function()
					for _, a0 in _ip(getconnections(K.Idled)) do
						if X.AntiAFK and a0.Disable then
							a0:Disable()
						end
					end
				end)
			end
			if type(getgc) == "function" then
				al("Hook:GetGC", function()
					for _, a0 in _ip(getgc(_T)) do
						if type(a0) == "table" and _rg(a0, "ApplyFallDamage") and _rg(a0, "LeftClick") then
							ak.ClientRemotes = a0
							break
						end
					end
				end)
			end
			local a0 = at("ClientVFX")
			if a0 and a0:IsA("RemoteEvent") then
				am("ClientVFX")
				Y.ClientVFX = a0.OnClientEvent:Connect(function(a1, a2, a3)
					local a4 = _ts(a1 or "")
					if a4:find("Fimbulvetr") or a4:find("Manus") then
						if X.AutoParry or X.AutoPerfectBlock then
							if aN() and (not X.ParryDisableWhenUnfocused or ao()) then
								aP(X.ParrySemiBlatantBlock and "semiblatant" or "default", 0.35)
							end
						end
						if X.ParryDebug then
							warn("[KatalystHub:ClientVFX] Fimbulvetr/Manus Dei detected")
						end
					elseif a4:find("Celeritas") and X.ParryDebug and _tf(a3) == "Vector3" then
						local a5 = aq()
						if a5 then
							warn(
								_sf(
									"[KatalystHub:ClientVFX] %s snapped Celeritas (%.0f studs)",
									_ts(a2),
									(a3 - a5.Position).Magnitude
								)
							)
						end
					end
				end)
			end
		end
		local function a0()
			if X.OrigLighting then
				_pc(function()
					A.Brightness = X.OrigLighting.Brightness
					A.ClockTime = X.OrigLighting.ClockTime
					A.FogEnd = X.OrigLighting.FogEnd
					A.FogStart = X.OrigLighting.FogStart
					A.GlobalShadows = X.OrigLighting.GlobalShadows
					A.Ambient = X.OrigLighting.Ambient
					A.OutdoorAmbient = X.OrigLighting.OutdoorAmbient
				end)
			end
			local a1 = workspace.CurrentCamera
			if a1 then
				if X.OrigFOV then
					a1.FieldOfView = X.OrigFOV
				end
				a1.CameraType = Enum.CameraType.Custom
				local a2 = ar()
				if a2 then
					a1.CameraSubject = a2
				end
			end
			if X.OrigFallHeight then
				_pc(function()
					workspace.FallenPartsDestroyHeight = X.OrigFallHeight
				end)
			end
			local a2 = ar()
			if a2 then
				a2.WalkSpeed = 16
				a2:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _T)
			end
			for a3, a4 in _pr(ac) do
				if a3 and a3.Parent then
					_pc(function()
						a3.CanTouch = a4
					end)
				end
			end
			table.clear(ac)
			for a3, a4 in _pr(ad) do
				if a3 and a3.Parent then
					_pc(function()
						a3.CanCollide = a4
					end)
				end
			end
			table.clear(ad)
			for a3, a4 in _pr(ae) do
				if a3 and a3.Parent then
					_pc(function()
						a3.Enabled = a4
					end)
				end
			end
			table.clear(ae)
			for a3, a4 in _pr(af) do
				if a3 and a3.Parent then
					_pc(function()
						a3.Material = a4
					end)
				end
			end
			table.clear(af)
			if type(u.Set3dRenderingEnabled) == "function" then
				_pc(function()
					u:Set3dRenderingEnabled(_T)
				end)
			end
			if type(setfpscap) == "function" then
				_pc(setfpscap, 0)
			end
			if type(getconnections) == "function" and K and K.Idled then
				_pc(function()
					for _, a3 in _ip(getconnections(K.Idled)) do
						if a3.Enable then
							a3:Enable()
						end
					end
				end)
			end
		end
		local function a1(a2, a3)
			a2 = a2 or X.HopTo or "Random"
			local a4 = (a2 == "Fullest" or a2 == "Largest") and "Desc" or "Asc"
			local a5 = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				a4
			)
			local ok, a6 = _pc(game.HttpGet, game, a5)
			if not ok or type(a6) ~= "string" then
				L:Notify({ Title = "Server Hop", Description = "Failed to fetch server list", Time = 3 })
				return _F
			end
			local a7, a8 = _pc(D.JSONDecode, D, a6)
			local a9 = (a7 and type(a8) == "table" and a8.data) or {}
			local a_ = {}
			for _, ba in _ip(a9) do
				if
					ba.id
					and ba.id ~= game.JobId
					and (ba.playing or 0) >= X.MinPlayersInServer
					and (ba.playing or 0) < (ba.maxPlayers or 23)
				then
					if not (a3 and X.RecentHops[ba.id]) then
						_tin(a_, ba)
					end
				end
			end
			if #a_ == 0 then
				L:Notify({ Title = "Server Hop", Description = "No other server found", Time = 3 })
				return _F
			end
			if a2 == "Lowest Ping" then
				table.sort(a_, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
			elseif a2 == "Smallest" then
				table.sort(a_, function(a, b)
					return (a.playing or 99) < (b.playing or 99)
				end)
			elseif a2 == "Fullest" or a2 == "Largest" then
				table.sort(a_, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
			end
			local ba = (a2 == "Random") and a_[math.random(1, #a_)] or a_[1]
			X.RecentHops[ba.id] = tick()
			return aG(ba.id)
		end
		local a2 = L:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ROGUE LINEAGE",
			ConfigFolder = "KatalystHub_" .. M,
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		a2:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"True 1:1 port from lifted KatalystHub Rogue Lineage codebase",
				"Auto Parry (anim/sound/cone/ping/counter/custom blocks) + Silent Aim + Rune Cast",
				"Auto Trinket, Castle Rock, Day Farm, Khei/Auto-Sigil, Scroom/Rot/Healer/Grip Bots",
				"Character Customizer, Weapon Skins, Streamer Mode, Safe Server & Mod Detector",
			},
		})
		local a3 = a2:AddCategory("Combat")
		local a4 = a3:AddTab("Parry & Aim", "shield")
		local a5 = a3:AddTab("Mana & Skills", "sparkles")
		local a6 = a2:AddCategory("Automation")
		local a7 = a6:AddTab("Trinkets & Bots", "coins")
		local a8 = a6:AddTab("Day & Castle", "sun")
		local a9 = a2:AddCategory("World & Visuals")
		local a_ = a9:AddTab("Movement", "wind")
		local ba = a9:AddTab("Teleports & Paths", "map-pin")
		local bd = a9:AddTab("Visuals & ESP", "eye")
		local be = a9:AddTab("Character & Skins", "user")
		local bf = a2:AddCategory("Safety & Server")
		local bi = bf:AddTab("Safe Server", "shield-alert")
		local bj = bf:AddTab("Server & Hooks", "server")
		do
			local bk = a4:AddGroupbox("Parry & Defense", "shield")
			local bl = {}
			local function bm(bn)
				if bn == K or bl[bn] then
					return
				end
				local function bo(bq)
					if not bq then
						return
					end
					local br = bq:WaitForChild("Humanoid", 5)
					local bs = br and br:FindFirstChildOfClass("Animator")
					if not bs then
						return
					end
					if bl[bn] then
						bl[bn]:Disconnect()
					end
					bl[bn] = bs.AnimationPlayed:Connect(function(bt)
						if not (X.AutoParry or X.AutoPerfectBlock) then
							return
						end
						if X.ParryDisableWhenUnfocused and (not ao() or B:GetFocusedTextBox() ~= nil) then
							return
						end
						if tick() < X.ParryCoolUntil or not aN() then
							return
						end
						if X.IgnoreFriendly and aK(bn) then
							return
						end
						local bu = aq()
						local bz = aq(bq)
						if not bu or not bz or (bz.Position - bu.Position).Magnitude > 18 then
							return
						end
						if not aW(bu, bz) then
							return
						end
						local bA = bt.Animation and bt.Animation.AnimationId or ""
						local bB = W.ParryAnimations[bA]
						if not bB and not X.AutoPerfectBlock then
							return
						end
						local bC = (X.ParryCustomDelay and (X.ParryCustomDelayMs / 1000)) or (bB and bB.delay) or 0.05
						if X.ParryPingAdjust then
							local bD = K:GetNetworkPing() * 1000
							bC = _mx(0, bC - (bD / 1000) * 0.5)
						end
						local bD = X.ParrySemiBlatantBlock and "semiblatant" or "default"
						local bE = bB and bB.name
						local bF = bE and X.AutoCounter[bE] == _T
						if X.ParryDebug then
							warn(_sf("[ParryDebug] %s anim=%s delay=%.3fs counter=%s", bn.Name, bA, bC, _ts(bF)))
						end
						X.ParryCoolUntil = tick() + 0.35
						_tkd(bC, function()
							if (X.AutoParry or X.AutoPerfectBlock) and aN() then
								if bF then
									av("RightClick", { math.random(1, 10), math.random() })
								else
									aP(bD, bB and bB.hold or 0.28)
								end
							end
						end)
					end)
				end
				if bn.Character then
					_tks(bo, bn.Character)
				end
				bn.CharacterAdded:Connect(bo)
			end
			local bn = bk:AddToggle("AutoPerfectBlock", {
				Text = "Auto Parry",
				Description = "Parries attacks for you",
				Default = _F,
				Callback = function(v)
					X.AutoParry = v
					X.AutoPerfectBlock = v
					if v then
						for _, bo in _ip(j:GetPlayers()) do
							bm(bo)
						end
						am("ParryPlayerAdded")
						Y.ParryPlayerAdded = j.PlayerAdded:Connect(bm)
					else
						am("ParryPlayerAdded")
						for p, c in _pr(bl) do
							_pc(function()
								c:Disconnect()
							end)
							bl[p] = nil
						end
					end
				end,
			})
			L:BindKeybind(bn, { Default = nil, Mode = "Toggle" })
			bk:AddToggle("EnableCustomBlocks", {
				Text = "Enable Custom Blocks",
				Description = "Blocks your picked custom parries",
				Default = _F,
				Callback = function(v)
					X.EnableCustomBlocks = v
				end,
			})
			bk:AddDropdown("ParryAbilities", {
				Text = "Abilities to Parry",
				Description = "Abilities to parry",
				Values = W.ParryAbilities,
				Multi = _T,
				Default = {
					["Wing Soar"] = _T,
					["Justice Spears"] = _T,
					["Action Surge"] = _T,
					["Axe Kick"] = _T,
					["Shadowrush"] = _T,
				},
				Callback = function(v)
					X.ParryAbilities = v
				end,
			})
			bk:AddDropdown("AutoCounter", {
				Text = "Auto Counter",
				Description = "Counters these instead of blocking",
				Values = W.ParryAbilities,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.AutoCounter = v
				end,
			})
			bk:AddSlider("ParryFovAngle", {
				Text = "Parry FOV",
				Description = "How wide the parry looks",
				Min = 30,
				Max = 360,
				Default = 140,
				Rounding = 0,
				Suffix = "°",
				Callback = function(v)
					X.ParryFovAngle = v
				end,
			})
			bk:AddToggle("ParryPingAdjust", {
				Text = "Parry Ping Adjust",
				Description = "Adjusts parry timing for ping",
				Default = _T,
				Callback = function(v)
					X.ParryPingAdjust = v
				end,
			})
			bk:AddToggle("ParryCustomDelay", {
				Text = "Use Custom Delay",
				Description = "Uses your own parry delay",
				Default = _F,
				Callback = function(v)
					X.ParryCustomDelay = v
				end,
			})
			bk:AddSlider("ParryCustomDelayMs", {
				Text = "Custom Delay",
				Description = "Your parry delay",
				Min = 0,
				Max = 250,
				Default = 45,
				Rounding = 0,
				Suffix = " ms",
				Callback = function(v)
					X.ParryCustomDelayMs = v
				end,
			})
			bk:AddToggle("ParrySemiBlatantBlock", {
				Text = "Semi-Blatant Block",
				Description = "Faster, more obvious blocks",
				Default = _F,
				Callback = function(v)
					X.ParrySemiBlatantBlock = v
				end,
			})
			bk:AddToggle("ParryDisableWhenUnfocused", {
				Text = "Disable When Unfocused",
				Description = "Off while tabbed out or typing",
				Default = _T,
				Callback = function(v)
					X.ParryDisableWhenUnfocused = v
				end,
			})
			bk:AddToggle("ParryIgnoreVisibility", {
				Text = "Ignore Visibility",
				Description = "Parries attacks you can't see",
				Default = _F,
				Callback = function(v)
					X.ParryIgnoreVisibility = v
				end,
			})
			bk:AddToggle("ParryDebug", {
				Text = "Debug Parries",
				Description = "Prints what the parry saw",
				Default = _F,
				Callback = function(v)
					X.ParryDebug = v
				end,
			})
		end
		do
			local bk = a4:AddGroupbox("Hold Block & Judgement", "sword")
			bk:AddToggle("HoldBlock", {
				Text = "Hold Block",
				Description = "Hold F to keep blocking",
				Default = _F,
				Callback = function(v)
					X.HoldBlock = v
					am("HoldBlock")
					if v then
						Y.HoldBlock = B.InputBegan:Connect(function(bl, bm)
							if not bm and bl.KeyCode == Enum.KeyCode.F and X.HoldBlock then
								_tkw(X.HoldBlockDelay)
								if B:IsKeyDown(Enum.KeyCode.F) then
									av("Block", _F)
								end
							end
						end)
					end
				end,
			})
			bk:AddSlider("HoldBlockDelay", {
				Text = "Block Delay",
				Description = "Delay before blocking",
				Min = 0.05,
				Max = 1,
				Default = 0.25,
				Rounding = 2,
				Suffix = " s",
				Callback = function(v)
					X.HoldBlockDelay = v
				end,
			})
			bk:AddToggle("ObserveBlock", {
				Text = "Observe Block",
				Description = "Blocks when an Illusionist observes you",
				Default = _F,
				Callback = function(v)
					X.ObserveBlock = v
				end,
			})
			bk:AddToggle("CooldownIndicator", {
				Text = "Cooldown Indicator",
				Description = "Shades skills on cooldown",
				Default = _F,
				Callback = function(v)
					X.CooldownIndicator = v
				end,
			})
			local bl = a4:AddGroupbox("Judgement", "gavel")
			bl:AddToggle("JudgementTool", {
				Text = "Judgement Tool",
				Description = "Auto-triggers Judgement fall timing",
				Default = _F,
				Callback = function(v)
					X.JudgementTool = v
					am("Judgement")
					if v then
						Y.Judgement = u.Heartbeat:Connect(function()
							local bm = ap()
							if bm and (bm:FindFirstChild("judgement") or bm:FindFirstChild("judgementfall")) then
								aA({ 205 + math.random() * 9 }, {})
								_tkw(X.JudgementDelay)
							end
						end)
					end
				end,
			})
			local bm = bl:AddToggle("AttachToBack", {
				Text = "Attach to Back",
				Description = "Sticks behind your target (requires Blatant Mode)",
				Default = _F,
				Callback = function(v)
					if v and not X.BlatantMode then
						L:Notify({ Title = "Katalyst", Description = "Attach to Back requires Blatant Mode", Time = 3 })
						if L.Options.AttachToBack then
							L.Options.AttachToBack:SetValue(_F)
						end
						return
					end
					X.AttachToBack = v
					am("AttachToBack")
					if v then
						Y.AttachToBack = u.Heartbeat:Connect(function()
							local bn = aX(X.SilentAimFov, _F, X.SilentAimMobs)
							local bo = aq()
							if bn and bo then
								X.CurrentAimTarget = bn
								bo.CFrame = bn.CFrame * _cf(0, 0, 3.5)
							end
						end)
					end
				end,
			})
			L:BindKeybind(bm, { Default = nil, Mode = "Hold" })
		end
		do
			local bk = a4:AddGroupbox("Silent Aim & Autoclicker", "crosshair")
			local bl = nil
			if type(Drawing) == "table" and type(Drawing.new) == "function" then
				_pc(function()
					bl = Drawing.new("Circle")
					bl.Visible = _F
					bl.Thickness = 1.2
					bl.NumSides = 64
					bl.Filled = _F
				end)
			end
			local bm = bk:AddToggle("SilentAim", {
				Text = "Silent Aim",
				Description = "Aims your attacks for you",
				Default = _F,
				Callback = function(v)
					X.SilentAim = v
					am("SilentAimLoop")
					if v then
						Y.SilentAimLoop = u.RenderStepped:Connect(function()
							if not X.SilentAim then
								return
							end
							local bn = aX(X.SilentAimFov, X.SilentAimVisibleCheck, X.SilentAimMobs)
							X.CurrentAimTarget = bn
							if bl then
								bl.Visible = not X.HideFovCircle
								bl.Radius = X.SilentAimFov
								bl.Color = X.FovCircleColor
								bl.Position = B:GetMouseLocation()
							end
							if bn and X.SilentAimMode == "Legit" and ao() then
								local bo = workspace.CurrentCamera
								if bo then
									local bq, br = bo:WorldToViewportPoint(bn.Position)
									if br and type(mousemoverel) == "function" then
										local m = B:GetMouseLocation()
										local bs = _mx(X.SilentAimSmooth, 1)
										_pc(mousemoverel, (bq.X - m.X) / bs, (bq.Y - m.Y) / bs)
									end
								end
							end
						end)
					elseif bl then
						bl.Visible = _F
						X.CurrentAimTarget = nil
					end
				end,
			})
			L:BindKeybind(bm, { Default = nil, Mode = "Hold" })
			bk:AddDropdown("SilentAimMode", {
				Text = "Silent Aim Mode",
				Description = "Silent or legit aim",
				Values = { "Legit", "Silent" },
				Default = "Legit",
				Callback = function(v)
					X.SilentAimMode = v
				end,
			})
			bk:AddSlider("SilentAimSmooth", {
				Text = "Legit Smoothness",
				Description = "How smooth legit aim is",
				Min = 1,
				Max = 15,
				Default = 4,
				Rounding = 1,
				Callback = function(v)
					X.SilentAimSmooth = v
				end,
			})
			bk:AddSlider("SilentAimFov", {
				Text = "FOV Radius",
				Description = "Aim circle size",
				Min = 30,
				Max = 600,
				Default = 180,
				Rounding = 0,
				Suffix = " px",
				Callback = function(v)
					X.SilentAimFov = v
				end,
			})
			bk:AddToggle("IgnoreBlocking", {
				Text = "Ignore Blocking Players",
				Description = "Skips blocking players",
				Default = _F,
				Callback = function(v)
					X.IgnoreBlocking = v
				end,
			})
			bk:AddToggle("SilentAimMobs", {
				Text = "Target Mobs",
				Description = "Aims at mobs too",
				Default = _F,
				Callback = function(v)
					X.SilentAimMobs = v
				end,
			})
			bk:AddToggle("SilentAimVisibleCheck", {
				Text = "Visible Check",
				Description = "Only aims at visible targets",
				Default = _T,
				Callback = function(v)
					X.SilentAimVisibleCheck = v
				end,
			})
			bk:AddToggle("HideFovCircle", {
				Text = "Hide FOV Circle",
				Description = "Hides the aim circle",
				Default = _F,
				Callback = function(v)
					X.HideFovCircle = v
				end,
			})
			bk:AddColorPicker("FovCircleColor", {
				Text = "FOV Circle Color",
				Default = X.FovCircleColor,
				Callback = function(c)
					X.FovCircleColor = c
				end,
			})
			bk:AddDivider()
			bk:AddToggle("AutoclickerHold", {
				Text = "Autoclicker (Hold M1)",
				Description = "Hold M1 to keep clicking",
				Default = _F,
				Callback = function(v)
					X.AutoclickerHold = v
					if v then
						aQ("AutoclickerHold", 0.05, function()
							if not ao() or not B:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
								return
							end
							if X.AutoclickerInventoryCheck then
								local bn = K:FindFirstChild("PlayerGui")
								local bo = bn and bn:FindFirstChild("BackpackGui")
								if bo and bo.Enabled then
									return
								end
							end
							local bn = ap()
							if X.AutoclickerSpellCheck and bn then
								for _, ch in _ip(bn:GetChildren()) do
									if
										ch:IsA("Tool")
										and ch:FindFirstChild("Spell")
										and X.AutoclickerAllowedSpells[ch.Name] ~= _T
									then
										return
									end
								end
							end
							av("LeftClick", _F)
							_tkw(_mc(1 / _mx(X.AutoclickerCPS, 1), 0.03, 0.5))
							av("LeftClickRelease", _F)
						end)
					else
						am("AutoclickerHold")
					end
				end,
			})
			bk:AddSlider("AutoclickerCPS", {
				Text = "Autoclicker CPS",
				Description = "Clicks per second",
				Min = 1,
				Max = 25,
				Default = 10,
				Rounding = 0,
				Callback = function(v)
					X.AutoclickerCPS = v
				end,
			})
			bk:AddToggle("AutoclickerSpellCheck", {
				Text = "Spell Check",
				Description = "Stops while holding a spell",
				Default = _T,
				Callback = function(v)
					X.AutoclickerSpellCheck = v
				end,
			})
			bk:AddToggle("AutoclickerInventoryCheck", {
				Text = "Inventory Check",
				Description = "Stops with your bag open",
				Default = _T,
				Callback = function(v)
					X.AutoclickerInventoryCheck = v
				end,
			})
			bk:AddDropdown("AutoclickerAllowedSpells", {
				Text = "Allowed Spells",
				Description = "Spells still clicked",
				Values = W.ScrollSpells,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.AutoclickerAllowedSpells = v
				end,
			})
		end
		do
			local bk = a5:AddGroupbox("Mana & Training", "sparkles")
			bk:AddToggle("BetterManaCharge", {
				Text = "Better Mana Charge",
				Description = "Hold G to charge through stuns",
				Default = _F,
				Callback = function(v)
					X.BetterManaCharge = v
					if v then
						aQ("BetterManaCharge", 0.12, function()
							if B:IsKeyDown(Enum.KeyCode.G) and ao() then
								aw("SetManaChargeState", _T)
								av("Charge", _T)
							end
						end)
					else
						am("BetterManaCharge")
					end
				end,
			})
			bk:AddToggle("AutoCharge", {
				Text = "Auto Mana Charge",
				Description = "Automatically charges mana below threshold",
				Default = _F,
				Callback = function(v)
					X.AutoCharge = v
					if v then
						aQ("AutoCharge", 0.2, function()
							local bl = ap()
							local bm = bl and bl:FindFirstChild("Mana")
							if bm and bm.Value < X.AutoChargeThreshold and not aJ() then
								aw("SetManaChargeState", _T)
							end
						end)
					else
						am("AutoCharge")
					end
				end,
			})
			bk:AddSlider("AutoChargeThreshold", {
				Text = "Charge Threshold",
				Min = 10,
				Max = 100,
				Default = 80,
				Rounding = 0,
				Suffix = "%",
				Callback = function(v)
					X.AutoChargeThreshold = v
				end,
			})
			bk:AddToggle("DirectionalManaRun", {
				Text = "Directional Mana Run",
				Description = "Keeps mana running cleanly while strafing",
				Default = _F,
				Callback = function(v)
					X.DirectionalManaRun = v
				end,
			})
			bk:AddToggle("TrainClimb", {
				Text = "Train Climb",
				Description = "Automatically farms climb skill",
				Default = _F,
				Callback = function(v)
					X.TrainClimb = v
					if v then
						aQ("TrainClimb", 0.3, function()
							local bl = ar()
							if bl and bl.Health > 0 then
								bl:ChangeState(Enum.HumanoidStateType.Climbing)
							end
						end)
					else
						am("TrainClimb")
					end
				end,
			})
			bk:AddToggle("SnapTrain", {
				Text = "Snap Train",
				Description = "Auto-snaps spells at threshold",
				Default = _F,
				Callback = function(v)
					X.SnapTrain = v
					if v then
						aQ("SnapTrain", 0.45, function()
							local bl = ap()
							local bm = bl and bl:FindFirstChild("Mana")
							if bm and bm.Value >= 80 then
								av("RightClick", { math.random(1, 10), math.random() })
							end
						end)
					else
						am("SnapTrain")
					end
				end,
			})
			bk:AddToggle("AutoBard", {
				Text = "Auto Bard",
				Description = "Auto-hits Bard minigame notes (needs replicatesignal or firesignal)",
				Default = _F,
				Callback = function(v)
					X.AutoBard = v
					if v then
						if type(replicatesignal) ~= "function" and type(firesignal) ~= "function" then
							L:Notify({
								Title = "Auto Bard",
								Description = "Auto Bard needs replicatesignal or firesignal (unsupported executor)",
								Time = 4,
							})
						end
						aQ("AutoBard", 0.15, function()
							local bl = K and K:FindFirstChild("PlayerGui")
							local bm = bl and bl:FindFirstChild("BardGui")
							if not bm then
								return
							end
							for _, d in _ip(bm:GetDescendants()) do
								if d:IsA("ImageButton") and d.Name == "Button" and d.Visible then
									if d.Parent and d.Parent:IsA("GuiObject") then
										d.Parent.Visible = _T
									end
									_tkw(0.9 + math.random(3, 11) / 100)
									if X.AutoBard then
										aE(d)
									end
								end
							end
						end)
					else
						am("AutoBard")
					end
				end,
			})
			bk:AddToggle("AutoMisogi", {
				Text = "Auto Misogi",
				Description = "Uses Misogi for you (Rising Dragon)",
				Default = _F,
				Callback = function(v)
					X.AutoMisogi = v
					if v then
						aQ("AutoMisogi", 0.35, function()
							local bl = ap()
							local bm = ar(bl)
							if not bl or not bm or bl:FindFirstChild("TPSafe") then
								return
							end
							if not bl:FindFirstChild("Rising Dragon") then
								local bp = K:FindFirstChildOfClass("Backpack")
								local rd = bp and bp:FindFirstChild("Rising Dragon")
								if rd and rd:IsA("Tool") then
									bm:EquipTool(rd)
								end
							end
							if bl:FindFirstChild("Rising Dragon") then
								av("RightClick", { math.random(1, 10), math.random() })
							end
						end)
					else
						am("AutoMisogi")
					end
				end,
			})
			bk:AddToggle("BetterUnequip", {
				Text = "Better Unequip",
				Description = "Skips the unequip animation",
				Default = _F,
				Callback = function(v)
					X.BetterUnequip = v
				end,
			})
			bk:AddToggle("NoHystericus", {
				Text = "No Hystericus",
				Description = "Removes Hystericus (Confused)",
				Default = _F,
				Callback = function(v)
					X.NoHystericus = v
					if v then
						aQ("NoHystericus", 0.25, function()
							local bl = ap()
							local bm = bl and bl:FindFirstChild("Confused")
							if bm then
								bm:Destroy()
							end
						end)
					else
						am("NoHystericus")
					end
				end,
			})
			bk:AddToggle("PerfloraTeleport", {
				Text = "Perflora Teleport",
				Description = "Teleports with Perflora",
				Default = _F,
				Callback = function(v)
					X.PerfloraTeleport = v
				end,
			})
			bk:AddToggle("AntiGlobus", {
				Text = "Anti Globus",
				Default = _F,
				Callback = function(v)
					X.AntiGlobus = v
				end,
			})
			bk:AddToggle("AntiVampirism", {
				Text = "Anti Vampirism",
				Default = _F,
				Callback = function(v)
					X.AntiVampirism = v
				end,
			})
		end
		do
			local bk = a5:AddGroupbox("Rune Cast", "flame")
			bk:AddToggle("RuneCastGuard", {
				Text = "Rune Cast Whitelist",
				Description = "Only listed spells cast at 0 mana",
				Default = _F,
				Callback = function(v)
					X.RuneCastGuard = v
				end,
			})
			bk:AddDropdown("RuneCastCast", {
				Text = "Cast Whitelist",
				Description = "Spell to cast at 0 mana",
				Values = W.ScrollSpells,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.RuneCastCast = v
				end,
			})
			bk:AddDropdown("RuneCastSnap", {
				Text = "Rune Snap Whitelist",
				Description = "Spell to snap at 0 mana",
				Values = W.ScrollSpells,
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.RuneCastSnap = v
				end,
			})
			local bl = a5:AddGroupbox("Mana & Vulnere Colors", "palette")
			local function bm(bn, bo)
				if not bn then
					return
				end
				if bn:IsA("BasePart") then
					bn.Color = bo
				end
				for _, d in _ip(bn:GetDescendants()) do
					if d:IsA("BasePart") then
						d.Color = bo
					elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
						d.Color = ColorSequence.new(bo)
					elseif d:IsA("Light") then
						d.Color = bo
					end
				end
			end
			bl:AddToggle("ChangeManaColor", {
				Text = "Change Mana Color",
				Default = _F,
				Callback = function(v)
					X.ChangeManaColor = v
					if v then
						aQ("ManaColor", 0.1, function()
							local bn = X.RainbowMana and _C3.fromHSV((tick() * 0.25) % 1, 1, 1) or X.ManaColorValue
							local bo = ap()
							if not bo then
								return
							end
							for _, d in _ip(bo:GetDescendants()) do
								if d.Name:lower():find("mana") or d.Name:lower():find("aura") then
									bm(d, bn)
								end
							end
						end)
					else
						am("ManaColor")
					end
				end,
			})
			bl:AddColorPicker("ManaColorValue", {
				Text = "Mana Color",
				Default = X.ManaColorValue,
				Callback = function(c)
					X.ManaColorValue = c
				end,
			})
			bl:AddToggle("RainbowMana", {
				Text = "Rainbow Mana",
				Default = _F,
				Callback = function(v)
					X.RainbowMana = v
				end,
			})
			bl:AddToggle("ChangeVulnColor", {
				Text = "Change Vulnere Color",
				Default = _F,
				Callback = function(v)
					X.ChangeVulnColor = v
				end,
			})
			bl:AddColorPicker("VulnColorValue", {
				Text = "Vulnere Color",
				Default = X.VulnColorValue,
				Callback = function(c)
					X.VulnColorValue = c
				end,
			})
			bl:AddToggle("RainbowVulnere", {
				Text = "Rainbow Vulnere",
				Default = _F,
				Callback = function(v)
					X.RainbowVulnere = v
				end,
			})
			bl:AddToggle("ManaOverlay", {
				Text = "Mana Overlay",
				Description = "Displays exact mana percentage on HUD",
				Default = _F,
				Callback = function(v)
					X.ManaOverlay = v
				end,
			})
		end
		do
			local bk = a7:AddGroupbox("Auto Trinket", "gem")
			local bl = bk:AddToggle("AutoTrinket", {
				Text = "Auto Trinket",
				Description = "Collects filtered trinkets & scrolls in range",
				Default = _F,
				Callback = function(v)
					X.AutoTrinket = v
					if v then
						aQ("AutoTrinket", 0.35, function()
							local bm = aq()
							if not bm then
								return
							end
							for _, bn in _ip(workspace:GetChildren()) do
								if not X.AutoTrinket then
									return
								end
								local bo = bn:IsA("BasePart") and bn.Position
									or (bn:IsA("Model") and bn:GetPivot().Position)
								if bo and (bo - bm.Position).Magnitude <= X.TrinketRange then
									local bq, br = aY(bn)
									if bq then
										local bs = (br == 4 and bq:lower():find("scroll") and X.PickupScrolls)
											or (br >= 4 and X.PickupMythicsArtifacts)
											or (br >= 2 and X.PickupTrinkets)
										if
											bs
											and (
												bn:FindFirstChildWhichIsA("ClickDetector", _T)
												or bn:FindFirstChildWhichIsA("ProximityPrompt", _T)
											)
										then
											aT(bo, X.TrinketBotSpeed)
											aC(bn)
											if X.KickOnTrinket and X.KickTrinketList[bq] then
												K:Kick("Katalyst trinket bot: kicked after picking up " .. bq)
												return
											end
										end
									end
								end
							end
						end)
					else
						am("AutoTrinket")
					end
				end,
			})
			L:BindKeybind(bl, { Default = nil, Mode = "Toggle" })
			bk:AddSlider("TrinketRange", {
				Text = "Trinket Range",
				Min = 25,
				Max = 2500,
				Default = 250,
				Rounding = 0,
				Suffix = " studs",
				Callback = function(v)
					X.TrinketRange = v
				end,
			})
			bk:AddSlider("TrinketBotSpeed", {
				Text = "Travel Speed",
				Min = 20,
				Max = 200,
				Default = 80,
				Rounding = 0,
				Callback = function(v)
					X.TrinketBotSpeed = v
				end,
			})
			bk:AddToggle("PickupTrinkets", {
				Text = "Pick Up Common Trinkets",
				Default = _T,
				Callback = function(v)
					X.PickupTrinkets = v
				end,
			})
			bk:AddToggle("PickupScrolls", {
				Text = "Pick Up Scrolls",
				Default = _T,
				Callback = function(v)
					X.PickupScrolls = v
				end,
			})
			bk:AddToggle("PickupIceEssence", {
				Text = "Pick Up Ice Essence",
				Default = _T,
				Callback = function(v)
					X.PickupIceEssence = v
				end,
			})
			bk:AddToggle("PickupMythicsArtifacts", {
				Text = "Pick Up Mythics/Artifacts",
				Default = _T,
				Callback = function(v)
					X.PickupMythicsArtifacts = v
				end,
			})
			bk:AddToggle("KickOnTrinket", {
				Text = "Kick on Trinket Pickup",
				Default = _F,
				Callback = function(v)
					X.KickOnTrinket = v
				end,
			})
			bk:AddDropdown("KickTrinketList", {
				Text = "Kick Trinket List",
				Values = {
					"Azael Horn",
					"Phoenix Down",
					"Lannis's Amulet",
					"Amulet of the White King",
					"Philosopher's Stone",
					"Mysterious Artifact",
				},
				Multi = _T,
				Default = X.KickTrinketList,
				Callback = function(v)
					X.KickTrinketList = v
				end,
			})
			bk:AddToggle("AutoBag", {
				Text = "Auto Bag",
				Description = "Auto-loots Thrown bags using firetouchinterest",
				Default = _F,
				Callback = function(v)
					X.AutoBag = v
					if v then
						if type(firetouchinterest) ~= "function" then
							L:Notify({
								Title = "Auto Bag",
								Description = "Auto Bag needs firetouchinterest (unsupported executor)",
								Time = 4,
							})
						end
						aQ("AutoBag", 0.35, function()
							local bm = aq()
							local bn = workspace:FindFirstChild("Thrown")
							if not bm or not bn then
								return
							end
							for _, bo in _ip(bn:GetChildren()) do
								if bo.Name:find("Bag") or bo.Name:find("MoneyBag") or bo.Name:find("ToolBag") then
									local bq = bo:IsA("BasePart") and bo or bo:FindFirstChildWhichIsA("BasePart", _T)
									if bq and (bq.Position - bm.Position).Magnitude <= X.BotBagRange then
										aD(bq)
									end
								end
							end
						end)
					else
						am("AutoBag")
					end
				end,
			})
			bk:AddSlider("BotBagRange", {
				Text = "Bag Range",
				Min = 10,
				Max = 150,
				Default = 45,
				Rounding = 0,
				Suffix = " studs",
				Callback = function(v)
					X.BotBagRange = v
				end,
			})
			bk:AddButton({
				Text = "Loot Area",
				Description = "Grabs every trinket in radius",
				Func = function()
					local bm = aq()
					if not bm then
						return
					end
					local bn = 0
					for _, bo in _ip(workspace:GetChildren()) do
						local bq = bo:IsA("BasePart") and bo.Position or (bo:IsA("Model") and bo:GetPivot().Position)
						if bq and (bq - bm.Position).Magnitude <= X.LootAreaRadius then
							if aY(bo) then
								if aC(bo) then
									bn += 1
								end
							end
						end
					end
					L:Notify({ Title = "Katalyst", Description = _sf("Loot Area: %d trinket(s) in range", bn), Time = 3 })
				end,
			})
		end
		do
			local bk = a7:AddGroupbox("Scroom, Rot, Healer & Craft", "bot")
			bk:AddToggle("ScroomBotEnabled", {
				Text = "Enable Scroom Bot",
				Description = "Hunts Zombie Scrooms in Workspace.Live",
				Default = _F,
				Callback = function(v)
					X.ScroomBotEnabled = v
					if v then
						aQ("ScroomBot", 0.4, function()
							local bl = workspace:FindFirstChild("Live")
							local bm = aq()
							if not bl or not bm then
								return
							end
							local bn, bo = nil, math.huge
							for _, m in _ip(bl:GetChildren()) do
								if m.Name:find("Zombie Scroom") then
									local bq = m:FindFirstChild("HumanoidRootPart")
									local br = m:FindFirstChildOfClass("Humanoid")
									if bq and br and br.Health > 0 then
										local d = (bq.Position - bm.Position).Magnitude
										if d < bo then
											bo = d
											bn = bq
										end
									end
								end
							end
							if bn then
								X.ScroomBotTarget = bn.Parent.Name
								aT(bn.Position + _vn(0, 0, 3), 75)
								av("LeftClick", _F)
							end
						end)
					else
						am("ScroomBot")
					end
				end,
			})
			bk:AddToggle("RotBotEnabled", {
				Text = "Enable Rot Bot",
				Description = "Requires Blatant Mode",
				Default = _F,
				Callback = function(v)
					if v and not X.BlatantMode then
						L:Notify({ Title = "Katalyst", Description = "Enable Rot Bot requires Blatant Mode", Time = 3 })
						if L.Options.RotBotEnabled then
							L.Options.RotBotEnabled:SetValue(_F)
						end
						return
					end
					X.RotBotEnabled = v
					if v then
						aQ("RotBot", 0.6, function()
							if not az() then
								L:Notify({
									Title = "Rot Bot",
									Description = "Rot Bot: ApplyFallDamage unavailable (KeyHandler off?)",
									Time = 4,
								})
								X.RotBotEnabled = _F
								return
							end
							for bl in string.gmatch(X.RotAlts, "[^,%s]+") do
								local bm = j:FindFirstChild(bl)
								if bm and bm.Character then
									local bn = aq(bm.Character)
									local bo = aq()
									if bn and bo then
										aT(bn.Position + _vn(0, 0, 3), X.RotSpeed)
										if G:HasTag(bm.Character, "Knocked") then
											aO(Enum.KeyCode.B, 0.08)
										else
											av("LeftClick", _F)
										end
										break
									end
								end
							end
						end)
					else
						am("RotBot")
					end
				end,
			})
			bk:AddInput("RotMaster", {
				Text = "Rot Master",
				Default = "",
				Placeholder = "Master player name",
				Callback = function(v)
					X.RotMaster = v
				end,
			})
			bk:AddInput("RotAlts", {
				Text = "Rot Alts",
				Default = "",
				Placeholder = "Alt1, Alt2...",
				Callback = function(v)
					X.RotAlts = v
				end,
			})
			bk:AddSlider("RotSpeed", {
				Text = "Rot Speed",
				Min = 20,
				Max = 160,
				Default = 70,
				Rounding = 0,
				Callback = function(v)
					X.RotSpeed = v
				end,
			})
			bk:AddToggle("HealerBotEnabled", {
				Text = "Enable Healer",
				Default = _F,
				Callback = function(v)
					X.HealerBotEnabled = v
					if v then
						aQ("HealerBot", 0.5, function()
							local bl = j:FindFirstChild(X.HealerTarget)
							if not bl or not bl.Character then
								return
							end
							local bm = ar(bl.Character)
							local bn = aq(bl.Character)
							local bo = aq()
							if bm and bn and bo and bm.Health < bm.MaxHealth * 0.9 then
								local bp = K:FindFirstChildOfClass("Backpack")
								local bq = (ap() and ap():FindFirstChild("Health Potion"))
									or (bp and bp:FindFirstChild("Health Potion"))
								if bq then
									if bq.Parent == bp and ar() then
										ar():EquipTool(bq)
									end
									av("LeftClick", _F)
								end
							end
						end)
					else
						am("HealerBot")
					end
				end,
			})
			bk:AddInput("HealerTarget", {
				Text = "Healer Target",
				Default = "",
				Placeholder = "Player username",
				Callback = function(v)
					X.HealerTarget = v
				end,
			})
			bk:AddToggle("GripBotEnabled", {
				Text = "Enable Grip Bot",
				Description = "Grips knocked targets (requires Blatant Mode)",
				Default = _F,
				Callback = function(v)
					if v and not X.BlatantMode then
						L:Notify({ Title = "Katalyst", Description = "Grip Bot requires Blatant Mode", Time = 3 })
						if L.Options.GripBotEnabled then
							L.Options.GripBotEnabled:SetValue(_F)
						end
						return
					end
					X.GripBotEnabled = v
					if v then
						aQ("GripBot", 0.45, function()
							local bl = aq()
							if not bl then
								return
							end
							for _, bm in _ip(j:GetPlayers()) do
								if bm ~= K and bm.Character and not aK(bm) then
									if G:HasTag(bm.Character, "Knocked") or G:HasTag(bm.Character, "Unconscious") then
										local bn = aq(bm.Character)
										if bn and (bn.Position - bl.Position).Magnitude <= X.GripProximity then
											aT(bn.Position + _vn(0, 0, 2.5), 80)
											aO(Enum.KeyCode.B, 0.08)
											return
										end
									end
								end
							end
						end)
					else
						am("GripBot")
					end
				end,
			})
			bk:AddInput("GripMaster", {
				Text = "Grip Master",
				Default = "",
				Placeholder = "Master username",
				Callback = function(v)
					X.GripMaster = v
				end,
			})
			bk:AddDivider()
			bk:AddToggle("AutoCraft", {
				Text = "Auto Crafting",
				Description = "Needs fireclickdetector",
				Default = _F,
				Callback = function(v)
					X.AutoCraft = v
					if v then
						if type(fireclickdetector) ~= "function" then
							L:Notify({
								Title = "Auto Craft",
								Description = "Auto Crafting needs fireclickdetector (unsupported executor)",
								Time = 4,
							})
						end
						aQ("AutoCraft", X.AutoCraftDelay, function()
							local bl = workspace:FindFirstChild("NPCs")
							if bl then
								local bm = bl:FindFirstChild("Smithing") or bl:FindFirstChild("Smith")
								if bm then
									aC(bm)
								end
							end
						end)
					else
						am("AutoCraft")
					end
				end,
			})
			bk:AddDropdown("WeaponType", {
				Text = "Weapon Type",
				Values = W.WeaponCraftTypes,
				Default = "Mythril Sword",
				Callback = function(v)
					X.WeaponType = v
				end,
			})
			bk:AddSlider("AutoCraftDelay", {
				Text = "Craft Delay",
				Min = 0.1,
				Max = 2.0,
				Default = 0.35,
				Rounding = 2,
				Suffix = " s",
				Callback = function(v)
					X.AutoCraftDelay = v
				end,
			})
			bk:AddToggle("AutoPotion", {
				Text = "Auto Potion",
				Default = _F,
				Callback = function(v)
					X.AutoPotion = v
					if v then
						aQ("AutoPotion", 0.5, function()
							local bl = ap()
							local bm = ar(bl)
							if bm and bm.Health > 0 and bm.Health < bm.MaxHealth * 0.65 then
								local bp = K:FindFirstChildOfClass("Backpack")
								local bn = (bl and bl:FindFirstChild(X.PotionType))
									or (bp and bp:FindFirstChild(X.PotionType))
								if bn then
									if bn.Parent == bp then
										bm:EquipTool(bn)
									end
									av("LeftClick", _F)
								end
							end
						end)
					else
						am("AutoPotion")
					end
				end,
			})
			bk:AddDropdown("PotionType", {
				Text = "Potion Type",
				Values = { "Health Potion", "Tespian Elixir", "Featherfall Potion", "Switch Witch" },
				Default = "Health Potion",
				Callback = function(v)
					X.PotionType = v
				end,
			})
			bk:AddToggle("AutoPopPDs", {
				Text = "Auto-Pop Phoenix Downs",
				Description = "Pops a Phoenix Down each day unless you're at max lives",
				Default = _F,
				Callback = function(v)
					X.AutoPopPDs = v
				end,
			})
			bk:AddToggle("InstantMine", {
				Text = "Instant Mine / Node Ores",
				Description = "Auto-mines selected ore nodes with Pickaxe",
				Default = _F,
				Callback = function(v)
					X.InstantMine = v
					if v then
						aQ("InstantMine", 0.4, function()
							local bl = ap()
							local bp = K:FindFirstChildOfClass("Backpack")
							local bm = (bl and bl:FindFirstChild("Pickaxe")) or (bp and bp:FindFirstChild("Pickaxe"))
							if not bm then
								return
							end
							local bn = workspace:FindFirstChild("Ores")
							local bo = aq(bl)
							if not bn or not bo then
								return
							end
							for _, bq in _ip(bn:GetChildren()) do
								local br = _F
								for k, on in _pr(X.NodeOres) do
									if on and bq.Name:lower():find(k:lower(), 1, _T) then
										br = _T
										break
									end
								end
								if br then
									local bs = bq:IsA("BasePart") and bq.Position
										or (bq:IsA("Model") and bq:GetPivot().Position)
									if bs and (bs - bo.Position).Magnitude <= 25 then
										if bm.Parent == bp and ar(bl) then
											ar(bl):EquipTool(bm)
										end
										aC(bq)
										av("LeftClick", _F)
										return
									end
								end
							end
						end)
					else
						am("InstantMine")
					end
				end,
			})
			bk:AddDropdown("NodeOres", {
				Text = "Node Ore Filter",
				Values = W.OreTypes,
				Multi = _T,
				Default = { Mythril = _T },
				Callback = function(v)
					X.NodeOres = v
				end,
			})
			bk:AddToggle("AutoIngredient", {
				Text = "Auto Ingredient Pickup",
				Default = _F,
				Callback = function(v)
					X.AutoIngredient = v
					if v then
						aQ("AutoIngredient", 0.45, function()
							local bl = aq()
							if not bl then
								return
							end
							for _, bm in _ip(workspace:GetChildren()) do
								local bn = bm.Name:lower()
								for _, kw in _ip(W.IngredientTypes) do
									if bn:find(kw:lower(), 1, _T) then
										local bo = bm:IsA("BasePart") and bm.Position
											or (bm:IsA("Model") and bm:GetPivot().Position)
										if bo and (bo - bl.Position).Magnitude <= X.IngredientRange then
											aT(bo, 75)
											aC(bm)
											return
										end
									end
								end
							end
						end)
					else
						am("AutoIngredient")
					end
				end,
			})
			bk:AddDropdown("AutoDropItems", {
				Text = "Auto-Drop Items",
				Values = { "Copper", "Tin", "Iron", "Goblet", "Old Ring", "Old Amulet" },
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.AutoDropItems = v
					local bl = _F
					for _, on in _pr(v) do
						if on then
							bl = _T
							break
						end
					end
					if bl then
						aQ("AutoDropItems", 0.6, function()
							local bp = K:FindFirstChildOfClass("Backpack")
							local bm = ar()
							if not bp or not bm then
								return
							end
							for _, bn in _ip(bp:GetChildren()) do
								if bn:IsA("Tool") and X.AutoDropItems[bn.Name] then
									bm:EquipTool(bn)
									_tkw(0.08)
									aw("Drop")
									aO(Enum.KeyCode.Backspace, 0.05)
									return
								end
							end
						end)
					else
						am("AutoDropItems")
					end
				end,
			})
			bk:AddButton({
				Text = "Roll Xenyari Gacha",
				Description = "Talks to Xenyari until a race in Xenyari Stop Rolls is hit",
				Func = function()
					local bl = workspace:FindFirstChild("NPCs")
					local bm = bl and bl:FindFirstChild("Xenyari")
					if not bm then
						L:Notify({ Title = "Katalyst", Description = "Xenyari not loaded in NPCs", Time = 3 })
						return
					end
					aC(bm)
					_tkd(0.35, function()
						aB("Sure.")
					end)
				end,
			})
			bk:AddDropdown("GachaStopRolls", {
				Text = "Xenyari Stop Rolls",
				Values = { "Azael", "Cameo", "Dinakeri", "Dzin", "Fischeran", "Navaran", "Rigan", "Vind", "Kasparan" },
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.GachaStopRolls = v
				end,
			})
		end
		do
			local bk = a8:AddGroupbox("Day Farm", "sun")
			bk:AddToggle("DayFarm", {
				Text = "Day Farm",
				Default = _F,
				Callback = function(v)
					X.DayFarm = v
					if v then
						aQ("DayFarm", 1, function()
							local ls = K:FindFirstChild("leaderstats")
							local bl = ls and ls:FindFirstChild("DaysSurvived")
							if bl and _tn(bl.Value) and _tn(bl.Value) >= X.DayGoal then
								L:Notify({ Title = "Day Farm", Description = "Day goal reached, waiting in the menu", Time = 5 })
								X.DayFarm = _F
								if L.Options.DayFarm then
									L.Options.DayFarm:SetValue(_F)
								end
								aF()
								return
							end
							if aJ() and X.BlatantMode then
								X.BlatantMode = _F
								if L.Options.BlatantMode then
									L.Options.BlatantMode:SetValue(_F)
								end
								L:Notify({
									Title = "Katalyst",
									Description = "Caught in Danger - disabled Blatant Mode, waiting it out",
									Time = 4,
								})
							end
						end)
					else
						am("DayFarm")
					end
				end,
			})
			bk:AddDropdown("DayFarmMode", {
				Text = "Day Farm Mode",
				Values = { "Legit", "Blatant" },
				Default = "Legit",
				Callback = function(v)
					X.DayFarmMode = v
				end,
			})
			bk:AddSlider("DayGoal", {
				Text = "Day Goal",
				Min = 1,
				Max = 30,
				Default = 5,
				Rounding = 0,
				Suffix = " days",
				Callback = function(v)
					X.DayGoal = v
				end,
			})
			bk:AddSlider("DayFarmRange", {
				Text = "Day Farm Range",
				Min = 100,
				Max = 2000,
				Default = 450,
				Rounding = 0,
				Suffix = " studs",
				Callback = function(v)
					X.DayFarmRange = v
				end,
			})
			bk:AddToggle("DayFarmUseChair", {
				Text = "Use Chair",
				Default = _F,
				Callback = function(v)
					X.DayFarmUseChair = v
				end,
			})
			bk:AddToggle("DayFarmAutoPopPD", {
				Text = "Auto-Pop PD in Day Farm",
				Default = _T,
				Callback = function(v)
					X.DayFarmAutoPopPD = v
				end,
			})
			bk:AddToggle("DayFarmIgnoreFriends", {
				Text = "Ignore Friends",
				Default = _T,
				Callback = function(v)
					X.DayFarmIgnoreFriends = v
				end,
			})
		end
		do
			local bk = a8:AddGroupbox("Castle Rock & Khei Progression", "castle")
			bk:AddToggle("CastleRockFarm", {
				Text = "Castle Rock",
				Default = _F,
				Callback = function(v)
					X.CastleRockFarm = v
					if v then
						aQ("CastleRock", 1.5, function()
							if X.CastleSkipIllusionist then
								for _, bl in _ip(j:GetPlayers()) do
									if bl ~= K and aL(bl) then
										L:Notify({
											Title = "Castle Rock",
											Description = "Illusionist in server, hopping...",
											Time = 3,
										})
										a1(X.HopTo, _T)
										return
									end
								end
							end
							if #j:GetPlayers() < X.CastleMinPlayers then
								return
							end
							local bl = aq()
							if not bl then
								return
							end
							if (bl.Position - W.Locations["Castle Sanctuary"].Position).Magnitude > 600 then
								aT(W.Locations["Castle Sanctuary"].Position, 85)
							end
							for _, bm in _ip(workspace:GetChildren()) do
								local nm, bn = aY(bm)
								if nm then
									local bo = bm:IsA("BasePart") and bm.Position
										or (bm:IsA("Model") and bm:GetPivot().Position)
									if bo and (bo - bl.Position).Magnitude <= 350 then
										local bq = (bn == 4 and nm:lower():find("scroll") and X.CastlePickupScrolls)
											or (nm:lower():find("ice essence") and X.CastlePickupIceEssence)
											or (bn >= 4 and X.CastlePickupMythicsArtifacts)
											or (bn >= 2 and X.CastlePickupTrinkets)
										if bq then
											aT(bo, 85)
											aC(bm)
										end
									end
								end
							end
							if not X.CastleStayInServer then
								_tkw(2)
								a1(X.HopTo, _T)
							end
						end)
					else
						am("CastleRock")
					end
				end,
			})
			bk:AddToggle("CastleStayInServer", {
				Text = "Stay In Server (Castle)",
				Default = _F,
				Callback = function(v)
					X.CastleStayInServer = v
				end,
			})
			bk:AddToggle("CastleOnlyLootRoom", {
				Text = "Only Loot Room",
				Default = _F,
				Callback = function(v)
					X.CastleOnlyLootRoom = v
				end,
			})
			bk:AddToggle("CastleSkipIllusionist", {
				Text = "Skip Illusionist (Castle)",
				Default = _T,
				Callback = function(v)
					X.CastleSkipIllusionist = v
				end,
			})
			bk:AddToggle("CastlePickupTrinkets", {
				Text = "Castle Pick Up Trinkets",
				Default = _T,
				Callback = function(v)
					X.CastlePickupTrinkets = v
				end,
			})
			bk:AddToggle("CastlePickupScrolls", {
				Text = "Castle Pick Up Scrolls",
				Default = _T,
				Callback = function(v)
					X.CastlePickupScrolls = v
				end,
			})
			bk:AddToggle("CastlePickupIceEssence", {
				Text = "Castle Pick Up Ice Essence",
				Default = _T,
				Callback = function(v)
					X.CastlePickupIceEssence = v
				end,
			})
			bk:AddToggle("CastlePickupMythicsArtifacts", {
				Text = "Castle Pick Up Mythics/Artifacts",
				Default = _T,
				Callback = function(v)
					X.CastlePickupMythicsArtifacts = v
				end,
			})
			bk:AddToggle("CastlePickupEventItems", {
				Text = "Castle Pick Up Event Items",
				Default = _T,
				Callback = function(v)
					X.CastlePickupEventItems = v
				end,
			})
			bk:AddSlider("CastleLoopWait", {
				Text = "Castle Loop Wait",
				Min = 60,
				Max = 900,
				Default = 600,
				Rounding = 0,
				Suffix = " s",
				Callback = function(v)
					X.CastleLoopWait = v
				end,
			})
			bk:AddDivider()
			bk:AddDropdown("ProgClass", {
				Text = "Auto-Sigil Target Class",
				Values = W.ProgClasses,
				Default = "Sigil Knight",
				Callback = function(v)
					X.ProgClass = v
				end,
			})
			bk:AddToggle("ProgGoToKhei", {
				Text = "Auto Go To Khei",
				Description = "Goes to Khei when it's done (Yaalda / Flagellant's Spire)",
				Default = _F,
				Callback = function(v)
					if v and X.StayInServer then
						X.StayInServer = _F
						if L.Options.StayInServer then
							L.Options.StayInServer:SetValue(_F)
						end
						L:Notify({
							Title = "Katalyst",
							Description = "Stay In Server turned off: going to Khei needs to leave",
							Time = 3,
						})
					end
					X.ProgGoToKhei = v
				end,
			})
			bk:AddToggle("ProgStayInServer", {
				Text = "Stay In Server (Auto-Sigil)",
				Default = _F,
				Callback = function(v)
					X.ProgStayInServer = v
				end,
			})
			bk:AddToggle("ProgSkipIllusionist", {
				Text = "Skip Illusionist (Auto-Sigil)",
				Default = _T,
				Callback = function(v)
					X.ProgSkipIllusionist = v
				end,
			})
		end
		do
			local bk = a_:AddGroupbox("Speed & Flight", "wind")
			bk:AddToggle("BlatantMode", {
				Text = "Blatant Mode",
				Description = "Unlocks uncapped SpeedBoost, Gelidus Speed, Fling, Rot/Grip Bots, and long teleports",
				Default = _F,
				Callback = function(v)
					X.BlatantMode = v
					if not v and X.SpeedBoostValue > 20 and L.Options.SpeedBoostValue then
						L.Options.SpeedBoostValue:SetValue(20)
					end
					if not v and X.GelidusSpeed > 110 and L.Options.GelidusSpeed then
						L.Options.GelidusSpeed:SetValue(110)
					end
				end,
			})
			bk:AddToggle("SpeedBoost", {
				Text = "Speed Boost",
				Default = _F,
				Callback = function(v)
					X.SpeedBoost = v
					if v then
						aQ("SpeedBoost", 0.08, function()
							local bl = ar()
							if bl then
								local bm = X.BlatantMode and X.SpeedBoostValue or _mn(X.SpeedBoostValue, 20)
								bl.WalkSpeed = bm
							end
						end)
					else
						am("SpeedBoost")
						local bl = ar()
						if bl then
							bl.WalkSpeed = 16
						end
					end
				end,
			})
			bk:AddSlider("SpeedBoostValue", {
				Text = "Speed Value",
				Description = "Capped at 20 without Blatant",
				Min = 16,
				Max = 120,
				Default = 20,
				Rounding = 0,
				Callback = function(v)
					if not X.BlatantMode and v > 20 then
						X.SpeedBoostValue = 20
					else
						X.SpeedBoostValue = v
					end
				end,
			})
			bk:AddSlider("GelidusSpeed", {
				Text = "Gelidus Speed",
				Description = "Capped at 110 without Blatant Mode",
				Min = 40,
				Max = 260,
				Default = 110,
				Rounding = 0,
				Callback = function(v)
					X.GelidusSpeed = X.BlatantMode and v or _mn(v, 110)
				end,
			})
			local bl = nil
			local function bm()
				am("FlightLoop")
				if bl and bl.Parent then
					bl:Destroy()
				end
				bl = nil
			end
			local bn = bk:AddToggle("BetterFlight", {
				Text = "Better Flight",
				Default = _F,
				Callback = function(v)
					X.BetterFlight = v
					X.Flight = v
					bm()
					if v then
						Y.FlightLoop = u.RenderStepped:Connect(function()
							local bo = aq()
							local bq = workspace.CurrentCamera
							if not bo or not bq then
								return
							end
							if not bl or bl.Parent ~= bo then
								bl = _iw("BodyVelocity")
								bl.Name = "_ZeroFlight"
								bl.MaxForce = _vn(1e5, 1e5, 1e5)
								bl.Parent = bo
							end
							local br = _V3.zero
							if ao() and not B:GetFocusedTextBox() then
								if B:IsKeyDown(Enum.KeyCode.W) then
									br += bq.CFrame.LookVector
								end
								if B:IsKeyDown(Enum.KeyCode.S) then
									br -= bq.CFrame.LookVector
								end
								if B:IsKeyDown(Enum.KeyCode.A) then
									br -= bq.CFrame.RightVector
								end
								if B:IsKeyDown(Enum.KeyCode.D) then
									br += bq.CFrame.RightVector
								end
								if B:IsKeyDown(Enum.KeyCode.Space) then
									br += _vn(0, 1, 0)
								end
								if B:IsKeyDown(Enum.KeyCode.LeftControl) then
									br -= _vn(0, 1, 0)
								end
							end
							bl.Velocity = (br.Magnitude > 0 and br.Unit or _V3.zero) * X.FlightSpeed
						end)
					end
				end,
			})
			L:BindKeybind(bn, { Default = nil, Mode = "Toggle" })
			bk:AddSlider("FlightSpeed", {
				Text = "Flight Speed",
				Min = 20,
				Max = 250,
				Default = 85,
				Rounding = 0,
				Callback = function(v)
					X.FlightSpeed = v
				end,
			})
			local bo = bk:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(v)
					X.Noclip = v
					am("Noclip")
					if v then
						Y.Noclip = u.Stepped:Connect(function()
							local bq = ap()
							if bq then
								for _, p in _ip(bq:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					end
				end,
			})
			L:BindKeybind(bo, { Default = nil, Mode = "Toggle" })
			bk:AddToggle("Fling", {
				Text = "Fling Flight",
				Default = _F,
				Callback = function(v)
					X.Fling = v
				end,
			})
		end
		do
			local bk = a_:AddGroupbox("Protections & Bypass", "shield-check")
			bk:AddToggle("NoFall", {
				Text = "No Fall Damage",
				Default = _F,
				Callback = function(v)
					X.NoFall = v
				end,
			})
			bk:AddToggle("FallDamageReducer", {
				Text = "Fall Damage Reducer",
				Default = _F,
				Callback = function(v)
					X.FallDamageReducer = v
				end,
			})
			bk:AddButton({
				Text = "Knock Self",
				Description = "Fires ApplyFallDamage safely to knock yourself",
				Func = function()
					aA({ 205 + math.random() * 9 }, {})
				end,
			})
			bk:AddToggle("NoKillBricks", {
				Text = "No Kill Bricks",
				Default = _F,
				Callback = function(v)
					X.NoKillBricks = v
					local bl = workspace:FindFirstChild("Map")
					if bl then
						for _, p in _ip(bl:GetDescendants()) do
							if p:IsA("BasePart") and p:FindFirstChildOfClass("TouchTransmitter") then
								if v then
									ac[p] = p.CanTouch
									p.CanTouch = _F
								elseif ac[p] ~= nil then
									p.CanTouch = ac[p]
									ac[p] = nil
								end
							end
						end
					end
				end,
			})
			bk:AddToggle("NoOrderlyBarriers", {
				Text = "No Orderly Barriers",
				Description = "Disables collision on OrderField, PurityField, MageField",
				Default = _F,
				Callback = function(v)
					X.NoOrderlyBarriers = v
					local bl = workspace:FindFirstChild("Map")
					if bl then
						for _, p in _ip(bl:GetDescendants()) do
							if
								p:IsA("BasePart") and (
									p.Name == "OrderField"
									or p.Name == "PurityField"
									or p.Name == "MageField"
								)
							then
								if v then
									ad[p] = p.CanCollide
									p.CanCollide = _F
								elseif ad[p] ~= nil then
									p.CanCollide = ad[p]
									ad[p] = nil
								end
							end
						end
					end
				end,
			})
			bk:AddToggle("TemperatureLock", {
				Text = "Temperature Lock",
				Description = "Prevents GeliFreezing / IceCase frostbite",
				Default = _F,
				Callback = function(v)
					X.TemperatureLock = v
					if v then
						aQ("TemperatureLock", 0.3, function()
							local bl = ap()
							if bl then
								local g = bl:FindFirstChild("GeliFreezing")
								local ic = bl:FindFirstChild("IceCase")
								if g then
									g:Destroy()
								end
								if ic then
									ic:Destroy()
								end
							end
						end)
					else
						am("TemperatureLock")
					end
				end,
			})
			bk:AddToggle("FireProtection", {
				Text = "Fire Protection",
				Default = _F,
				Callback = function(v)
					X.FireProtection = v
				end,
			})
			bk:AddToggle("NoMobTrigger", {
				Text = "No Mob Trigger",
				Default = _F,
				Callback = function(v)
					X.NoMobTrigger = v
				end,
			})
			bk:AddToggle("NoInsane", {
				Text = "No Insane",
				Default = _F,
				Callback = function(v)
					X.NoInsane = v
				end,
			})
			bk:AddToggle("NoSanity", {
				Text = "No Sanity",
				Default = _F,
				Callback = function(v)
					X.NoSanity = v
				end,
			})
			bk:AddToggle("NoBlindness", {
				Text = "No Blindness",
				Default = _F,
				Callback = function(v)
					X.NoBlindness = v
				end,
			})
			bk:AddToggle("NoBlur", {
				Text = "No Blur",
				Default = _F,
				Callback = function(v)
					X.NoBlur = v
					if v then
						aQ("NoBlur", 0.3, function()
							for _, e in _ip(A:GetChildren()) do
								if e:IsA("BlurEffect") then
									e.Enabled = _F
								end
							end
						end)
					else
						am("NoBlur")
					end
				end,
			})
			bk:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _T,
				Callback = function(v)
					X.AntiAFK = v
					if type(getconnections) == "function" and K and K.Idled then
						for _, bl in _ip(getconnections(K.Idled)) do
							if v and bl.Disable then
								bl:Disable()
							elseif not v and bl.Enable then
								bl:Enable()
							end
						end
					end
				end,
			})
			local bl = nil
			local bm = bk:AddToggle("Freecam", {
				Text = "Freecam",
				Default = _F,
				Callback = function(v)
					X.Freecam = v
					am("Freecam")
					local bn = workspace.CurrentCamera
					if v and bn then
						bl = bn.CFrame
						bn.CameraType = Enum.CameraType.Scriptable
						Y.Freecam = u.RenderStepped:Connect(function(dt)
							if not X.Freecam or not bn then
								return
							end
							local bo = _V3.zero
							if ao() and not B:GetFocusedTextBox() then
								if B:IsKeyDown(Enum.KeyCode.W) then
									bo += bn.CFrame.LookVector
								end
								if B:IsKeyDown(Enum.KeyCode.S) then
									bo -= bn.CFrame.LookVector
								end
								if B:IsKeyDown(Enum.KeyCode.A) then
									bo -= bn.CFrame.RightVector
								end
								if B:IsKeyDown(Enum.KeyCode.D) then
									bo += bn.CFrame.RightVector
								end
								if B:IsKeyDown(Enum.KeyCode.E) or B:IsKeyDown(Enum.KeyCode.Space) then
									bo += _vn(0, 1, 0)
								end
								if B:IsKeyDown(Enum.KeyCode.Q) or B:IsKeyDown(Enum.KeyCode.LeftControl) then
									bo -= _vn(0, 1, 0)
								end
							end
							bl = bl + bo * (X.FreecamSpeed * dt)
							bn.CFrame = bl
						end)
					elseif bn then
						bn.CameraType = Enum.CameraType.Custom
						local bo = ar()
						if bo then
							bn.CameraSubject = bo
						end
					end
				end,
			})
			L:BindKeybind(bm, { Default = nil, Mode = "Toggle" })
			bk:AddSlider("FreecamSpeed", {
				Text = "Freecam Speed",
				Min = 10,
				Max = 250,
				Default = 60,
				Rounding = 0,
				Callback = function(v)
					X.FreecamSpeed = v
				end,
			})
		end
		do
			local bk = ba:AddGroupbox("Locations & Menu TP", "map-pin")
			local bl = {}
			for k in _pr(W.Locations) do
				_tin(bl, k)
			end
			table.sort(bl)
			bk:AddDropdown("SelectedLocation", {
				Text = "Location",
				Values = bl,
				Default = "Oresfall",
				Callback = function(v)
					X.SelectedLocation = v
				end,
			})
			bk:AddButton({
				Text = "Teleport to Location",
				Func = function()
					local cf = W.Locations[X.SelectedLocation]
					if cf then
						aS(cf)
					end
				end,
			})
			bk:AddDropdown("MenuTeleportDest", {
				Text = "Menu TP Destination",
				Values = bl,
				Default = "Central Sanctuary",
				Callback = function(v)
					X.MenuTeleportDest = v
				end,
			})
			bk:AddButton({
				Text = "Menu Teleport",
				Description = "Uses ReturnToMenu then lands at selected destination",
				Func = function()
					aF()
					_tkd(2.5, function()
						local cf = W.Locations[X.MenuTeleportDest]
						if cf then
							aS(cf)
						end
					end)
				end,
			})
			bk:AddButton({
				Text = "Set Inn (Current Town)",
				Func = function()
					local bm = workspace:FindFirstChild("NPCs")
					local bn = aq()
					if not bm or not bn then
						return
					end
					for _, bo in _ip(bm:GetChildren()) do
						if bo.Name == "Inn Keeper" or bo.Name:find("Inn") then
							local bq = bo:FindFirstChild("HumanoidRootPart") or bo:FindFirstChildWhichIsA("BasePart")
							if bq and (bq.Position - bn.Position).Magnitude <= 120 then
								aC(bo)
								L:Notify({ Title = "Katalyst", Description = "Inn set near " .. bo.Name, Time = 3 })
								return
							end
						end
					end
					L:Notify({
						Title = "Katalyst",
						Description = "Set Inn failed: no keeper here - be in that town first",
						Time = 3,
					})
				end,
			})
			bk:AddDivider()
			bk:AddInput("WaypointName", {
				Text = "Waypoint Name",
				Default = "",
				Placeholder = "e.g. Crypt Perch",
				Callback = function(v)
					X.WaypointName = v
				end,
			})
			local bm = bk:AddDropdown("SavedWaypoints", {
				Text = "Saved Waypoints",
				Values = { "--" },
				Default = "--",
				Callback = function(v)
					X.SelectedWaypoint = v
				end,
			})
			bk:AddButtonRow({
				Text = "Save Waypoint",
				Func = function()
					local bn = aq()
					if not bn then
						return
					end
					local bo = (#X.WaypointName > 0) and X.WaypointName or ("WP_" .. os.date("%H%M%S"))
					X.SavedWaypoints[bo] = { cf = bn.CFrame, placeId = game.PlaceId }
					local bq = {}
					for k in _pr(X.SavedWaypoints) do
						_tin(bq, k)
					end
					table.sort(bq)
					bm:SetValues(bq)
					bm:SetValue(bo)
					L:Notify({ Title = "Katalyst", Description = "Saved waypoint: " .. bo, Time = 3 })
				end,
			}, {
				Text = "TP Waypoint",
				Func = function()
					local wp = X.SavedWaypoints[X.SelectedWaypoint]
					if not wp then
						L:Notify({ Title = "Katalyst", Description = "Pick a saved waypoint first", Time = 3 })
						return
					end
					if wp.placeId ~= game.PlaceId then
						L:Notify({ Title = "Katalyst", Description = "That waypoint was saved in another realm", Time = 3 })
						return
					end
					aS(wp.cf)
				end,
			})
			bk:AddButton({
				Text = "Delete Waypoint",
				Color = "Danger",
				Func = function()
					if X.SavedWaypoints[X.SelectedWaypoint] then
						X.SavedWaypoints[X.SelectedWaypoint] = nil
						local bn = {}
						for k in _pr(X.SavedWaypoints) do
							_tin(bn, k)
						end
						bm:SetValues(#bn > 0 and bn or { "--" })
						L:Notify({ Title = "Katalyst", Description = "Deleted waypoint " .. _ts(X.SelectedWaypoint), Time = 3 })
					end
				end,
			})
		end
		do
			local bk = ba:AddGroupbox("Path Recorder & Macros", "route")
			bk:AddInput("PathName", {
				Text = "Path Name",
				Default = "",
				Placeholder = "trinket_route_1",
				Callback = function(v)
					X.PathName = v
				end,
			})
			bk:AddSlider("PointWaitTime", {
				Text = "Point Wait Time",
				Min = 0,
				Max = 5,
				Default = 0.4,
				Rounding = 2,
				Suffix = " s",
				Callback = function(v)
					X.PointWaitTime = v
				end,
			})
			bk:AddDropdown("SavedPaths", {
				Text = "Saved Paths",
				Values = { "--" },
				Default = "--",
				Callback = function(v)
					X.SavedPathsSelected = v
				end,
			})
			bk:AddToggle("VisualizePoints", {
				Text = "Visualize Points",
				Default = _F,
				Callback = function(v)
					X.VisualizePoints = v
				end,
			})
			bk:AddDropdown("ActiveMacros", {
				Text = "Active Macros",
				Values = { "--" },
				Multi = _T,
				Default = {},
				Callback = function(v)
					X.ActiveMacros = v
				end,
			})
		end
		do
			local bk = bd:AddGroupbox("Player ESP & Chams", "eye")
			local function bl()
				aU("PLR_")
				if not (X.PlayerESP or X.PlayerChams) then
					return
				end
				local bm = aq()
				for _, bn in _ip(j:GetPlayers()) do
					if bn ~= K and bn.Character then
						local bo = aq(bn.Character)
						local bq = ar(bn.Character)
						if bo and bq then
							local br = bm and (bo.Position - bm.Position).Magnitude or 0
							if br <= X.PlayerRange then
								local bs = X.PlayerESPColor
								if X.PlayerFriendlyChams and aK(bn) then
									bs = _cr(80, 235, 130)
								elseif
									X.PlayerAimbotChams
									and X.CurrentAimTarget
									and X.CurrentAimTarget:IsDescendantOf(bn.Character)
								then
									bs = X.PlayerAimbotChamsColor
								elseif X.PlayerLowHealth and bq.Health < bq.MaxHealth * 0.35 then
									bs = _cr(255, 65, 65)
								elseif X.PlayerRacialChams then
									local ls = bn:FindFirstChild("leaderstats")
									local bt = ls and ls:FindFirstChild("Race")
									if bt and W.RaceColors[_ts(bt.Value)] then
										bs = W.RaceColors[_ts(bt.Value)]
									end
								end
								local bt = nil
								if X.PlayerESP then
									local bu = {}
									if X.PlayerName then
										_tin(bu, bn.Name)
									end
									if X.PlayerHealth then
										_tin(bu, _sf("%.0fHP", bq.Health))
									end
									_tin(bu, _sf("[%.0fm]", br))
									bt = _tcc(bu, " ")
								end
								aV("PLR_" .. bn.UserId, bn.Character, bs, bt, X.PlayerChamsOccluded, X.PlayerChamsPulse)
							end
						end
					end
				end
			end
			local bm = bk:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Description = "Shows players through walls",
				Default = _F,
				Callback = function(v)
					X.PlayerESP = v
					if v or X.PlayerChams then
						aQ("PlayerESP", 0.35, bl)
					else
						am("PlayerESP")
						aU("PLR_")
					end
				end,
			})
			L:BindKeybind(bm, { Default = nil, Mode = "Toggle" })
			bk:AddToggle("PlayerName", {
				Text = "Player Names",
				Description = "Shows player names",
				Default = _T,
				Callback = function(v)
					X.PlayerName = v
				end,
			})
			bk:AddToggle("PlayerBox", {
				Text = "Player Boxes",
				Description = "Draws boxes on players",
				Default = _F,
				Callback = function(v)
					X.PlayerBox = v
				end,
			})
			bk:AddToggle("PlayerHealth", {
				Text = "Player Health",
				Description = "Shows player health",
				Default = _T,
				Callback = function(v)
					X.PlayerHealth = v
				end,
			})
			bk:AddToggle("PlayerChams", {
				Text = "Player Chams",
				Description = "Highlights players",
				Default = _F,
				Callback = function(v)
					X.PlayerChams = v
				end,
			})
			bk:AddToggle("PlayerFriendlyChams", {
				Text = "Friendly Chams",
				Description = "Highlights friends",
				Default = _T,
				Callback = function(v)
					X.PlayerFriendlyChams = v
				end,
			})
			bk:AddToggle("PlayerLowHealth", {
				Text = "Low Health Chams",
				Description = "Highlights low health players",
				Default = _F,
				Callback = function(v)
					X.PlayerLowHealth = v
				end,
			})
			bk:AddToggle("PlayerAimbotChams", {
				Text = "Player Aimbot Chams",
				Description = "Highlights your aim target",
				Default = _F,
				Callback = function(v)
					X.PlayerAimbotChams = v
				end,
			})
			bk:AddColorPicker("PlayerAimbotChamsColor", {
				Text = "Aimbot Chams Color",
				Default = X.PlayerAimbotChamsColor,
				Callback = function(c)
					X.PlayerAimbotChamsColor = c
				end,
			})
			bk:AddToggle("PlayerRacialChams", {
				Text = "Racial Chams",
				Description = "Colors players by race",
				Default = _F,
				Callback = function(v)
					X.PlayerRacialChams = v
				end,
			})
			bk:AddToggle("PlayerChamsPulse", {
				Text = "Chams Pulse",
				Description = "Pulsing highlights",
				Default = _F,
				Callback = function(v)
					X.PlayerChamsPulse = v
				end,
			})
			bk:AddToggle("PlayerChamsOccluded", {
				Text = "Chams Occluded",
				Description = "Highlights through walls",
				Default = _T,
				Callback = function(v)
					X.PlayerChamsOccluded = v
				end,
			})
			bk:AddSlider("PlayerRange", {
				Text = "Player Range",
				Description = "How far players show",
				Min = 100,
				Max = 5000,
				Default = 2500,
				Rounding = 0,
				Callback = function(v)
					X.PlayerRange = v
				end,
			})
			bk:AddToggle("DamageIndicator", {
				Text = "Damage Indicator",
				Default = _F,
				Callback = function(v)
					X.DamageIndicator = v
				end,
			})
		end
		do
			local bk = bd:AddGroupbox("World ESP & Lighting", "sparkles")
			local function bl()
				aU("WLD_")
				local bm = aq()
				if X.TrinketEsp then
					for i, bn in _ip(workspace:GetChildren()) do
						local bo = bn:IsA("BasePart") and bn.Position or (bn:IsA("Model") and bn:GetPivot().Position)
						local bq = (bm and bo) and (bo - bm.Position).Magnitude or 0
						if bq <= X.TrinketRange then
							local nm, br = aY(bn)
							if nm and br > 0 then
								aV("WLD_TR_" .. i, bn, X.TrinketESPColor, _sf("%s [%.0fm]", nm, bq), _T, _F)
							end
						end
					end
				end
				if X.MonsterEsp or X.ShriekerChams then
					local bn = workspace:FindFirstChild("Live")
					if bn then
						for i, m in _ip(bn:GetChildren()) do
							if m:IsA("Model") and not j:GetPlayerFromCharacter(m) then
								local bo = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart")
								local bq = (bm and bo) and (bo.Position - bm.Position).Magnitude or 0
								local br = m.Name:lower():find("shrieker") ~= nil
								if (X.MonsterEsp and bq <= X.MonsterRange) or (X.ShriekerChams and br) then
									aV(
										"WLD_MOB_" .. i,
										m,
										br and _cr(255, 65, 165) or X.MonsterESPColor,
										_sf("%s [%.0fm]", m.Name, bq),
										_T,
										_F
									)
								end
							end
						end
					end
				end
				if X.NpcEsp or X.FallionEsp then
					local bn = workspace:FindFirstChild("NPCs")
					if bn then
						for i, bo in _ip(bn:GetChildren()) do
							local bq = bo.Name:lower():find("fallion") ~= nil
							if X.NpcEsp or (X.FallionEsp and bq) then
								aV("WLD_NPC_" .. i, bo, _cr(160, 210, 255), bo.Name, _T, _F)
							end
						end
					end
				end
				if X.IngredientEsp then
					for i, bn in _ip(workspace:GetChildren()) do
						local bo = bn.Name:lower()
						for _, kw in _ip(W.IngredientTypes) do
							if bo:find(kw:lower(), 1, _T) then
								local bq = bn:IsA("BasePart") and bn.Position
									or (bn:IsA("Model") and bn:GetPivot().Position)
								local br = (bm and bq) and (bq - bm.Position).Magnitude or 0
								if br <= X.IngredientRange then
									aV("WLD_ING_" .. i, bn, _cr(115, 240, 145), _sf("%s [%.0fm]", bn.Name, br), _T, _F)
								end
								break
							end
						end
					end
				end
				if X.ore_esp then
					local bn = workspace:FindFirstChild("Ores")
					if bn then
						for i, bo in _ip(bn:GetChildren()) do
							local l = bo.Name:lower()
							local bq = (X.mythril_esp and l:find("mythril"))
								or (X.copper_esp and l:find("copper"))
								or (X.iron_esp and l:find("iron"))
								or (X.tin_esp and l:find("tin"))
							if bq then
								local br = bo:IsA("BasePart") and bo.Position
									or (bo:IsA("Model") and bo:GetPivot().Position)
								local bs = (bm and br) and (br - bm.Position).Magnitude or 0
								if bs <= X.ore_range then
									aV("WLD_ORE_" .. i, bo, _cr(145, 225, 255), _sf("%s [%.0fm]", bo.Name, bs), _T, _F)
								end
							end
						end
					end
				end
			end
			local function bm()
				if
					X.TrinketEsp
					or X.MonsterEsp
					or X.ShriekerChams
					or X.IngredientEsp
					or X.ore_esp
					or X.FallionEsp
					or X.NpcEsp
				then
					aQ("WorldESP", 0.75, bl)
				else
					am("WorldESP")
					aU("WLD_")
				end
			end
			bk:AddToggle("TrinketEsp", {
				Text = "Trinket ESP",
				Description = "Shows trinkets through walls",
				Default = _F,
				Callback = function(v)
					X.TrinketEsp = v
					bm()
				end,
			})
			bk:AddToggle("MonsterEsp", {
				Text = "Monster ESP",
				Description = "Shows monsters",
				Default = _F,
				Callback = function(v)
					X.MonsterEsp = v
					bm()
				end,
			})
			bk:AddToggle("ShriekerChams", {
				Text = "Shrieker Chams",
				Description = "Highlights Shriekers",
				Default = _F,
				Callback = function(v)
					X.ShriekerChams = v
					bm()
				end,
			})
			bk:AddToggle("FallionEsp", {
				Text = "Fallion ESP",
				Description = "Shows Fallion",
				Default = _F,
				Callback = function(v)
					X.FallionEsp = v
					bm()
				end,
			})
			bk:AddToggle("NpcEsp", {
				Text = "NPC ESP",
				Description = "Shows NPCs",
				Default = _F,
				Callback = function(v)
					X.NpcEsp = v
					bm()
				end,
			})
			bk:AddToggle("IngredientEsp", {
				Text = "Ingredient ESP",
				Description = "Shows ingredients",
				Default = _F,
				Callback = function(v)
					X.IngredientEsp = v
					bm()
				end,
			})
			bk:AddToggle("ore_esp", {
				Text = "Ore ESP",
				Description = "Shows ores",
				Default = _F,
				Callback = function(v)
					X.ore_esp = v
					bm()
				end,
			})
			bk:AddDivider()
			local function bn()
				if not X.OrigLighting then
					X.OrigLighting = {
						Brightness = A.Brightness,
						ClockTime = A.ClockTime,
						FogEnd = A.FogEnd,
						FogStart = A.FogStart,
						GlobalShadows = A.GlobalShadows,
						Ambient = A.Ambient,
						OutdoorAmbient = A.OutdoorAmbient,
					}
				end
			end
			bk:AddToggle("Fullbright", {
				Text = "Fullbright",
				Default = _F,
				Callback = function(v)
					X.Fullbright = v
					bn()
					if v then
						A.Brightness = X.BrightnessLevel
						A.GlobalShadows = _F
						A.Ambient = _cr(220, 220, 220)
						A.OutdoorAmbient = _cr(220, 220, 220)
					else
						a0()
					end
				end,
			})
			bk:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(v)
					X.NoFog = v
					bn()
					if v then
						A.FogEnd = 100000
						A.FogStart = 99999
					else
						A.FogEnd = X.OrigLighting.FogEnd
						A.FogStart = X.OrigLighting.FogStart
					end
				end,
			})
			bk:AddToggle("DisableSnow", {
				Text = "Disable Snow",
				Default = _F,
				Callback = function(v)
					X.DisableSnow = v
					for _, d in _ip(workspace:GetDescendants()) do
						if (d:IsA("ParticleEmitter") or d:IsA("Beam")) and d.Name:lower():find("snow") then
							if v then
								ae[d] = d.Enabled
								d.Enabled = _F
							elseif ae[d] ~= nil then
								d.Enabled = ae[d]
								ae[d] = nil
							end
						end
					end
				end,
			})
			bk:AddToggle("NoTextures", {
				Text = "No Textures",
				Default = _F,
				Callback = function(v)
					X.NoTextures = v
					local bo = workspace:FindFirstChild("Map")
					if bo then
						for _, p in _ip(bo:GetDescendants()) do
							if p:IsA("BasePart") then
								if v then
									af[p] = p.Material
									p.Material = Enum.Material.SmoothPlastic
								elseif af[p] then
									p.Material = af[p]
									af[p] = nil
								end
							end
						end
					end
				end,
			})
			bk:AddToggle("DisableGPURendering", {
				Text = "Disable GPU Rendering",
				Description = "Stops rendering while tabbed out",
				Default = _F,
				Callback = function(v)
					X.DisableGPURendering = v
					if type(u.Set3dRenderingEnabled) == "function" then
						_pc(function()
							u:Set3dRenderingEnabled(not v)
						end)
					end
				end,
			})
			bk:AddToggle("BotCustomFPS", {
				Text = "Custom FPS Cap",
				Default = _F,
				Callback = function(v)
					X.BotCustomFPS = v
					if type(setfpscap) == "function" then
						_pc(setfpscap, v and X.BotFPS or 0)
					end
				end,
			})
			bk:AddSlider("BotFPS", {
				Text = "FPS Cap",
				Min = 5,
				Max = 240,
				Default = 30,
				Rounding = 0,
				Callback = function(v)
					X.BotFPS = v
					if X.BotCustomFPS and type(setfpscap) == "function" then
						_pc(setfpscap, v)
					end
				end,
			})
		end
		do
			local bk = be:AddGroupbox("Character Customizer & Streamer", "user")
			bk:AddToggle("CharCustomMaster", {
				Text = "Enable Character Customization",
				Default = _F,
				Callback = function(v)
					X.CharCustomMaster = v
				end,
			})
			bk:AddInput("CharBundle", {
				Text = "Bundle ID",
				Default = "",
				Placeholder = "Catalog bundle ID or link",
				Callback = function(v)
					X.CharBundle = v
				end,
			})
			bk:AddInput("CharShirt", {
				Text = "Shirt ID",
				Default = "",
				Placeholder = "Shirt template ID",
				Callback = function(v)
					X.CharShirt = v
				end,
			})
			bk:AddInput("CharPants", {
				Text = "Pants ID",
				Default = "",
				Placeholder = "Pants template ID",
				Callback = function(v)
					X.CharPants = v
				end,
			})
			bk:AddButton({
				Text = "Apply Shirt & Pants",
				Func = function()
					if not X.CharCustomMaster then
						L:Notify({ Title = "Katalyst", Description = "Enable Character Customization first", Time = 3 })
						return
					end
					local bl = ap()
					if not bl then
						return
					end
					local bm = bl:FindFirstChildOfClass("Shirt")
					local bn = bl:FindFirstChildOfClass("Pants")
					if bm and #X.CharShirt > 0 then
						bm.ShirtTemplate = "rbxassetid://" .. (X.CharShirt:match("%d+") or X.CharShirt)
					end
					if bn and #X.CharPants > 0 then
						bn.PantsTemplate = "rbxassetid://" .. (X.CharPants:match("%d+") or X.CharPants)
					end
				end,
			})
			bk:AddToggle("HideSigilHelmet", {
				Text = "Hide Sigil Helmet",
				Default = _F,
				Callback = function(v)
					X.HideSigilHelmet = v
				end,
			})
			bk:AddDivider()
			bk:AddToggle("StreamerMode", {
				Text = "Streamer Mode",
				Description = "Hides your Roblox username and leaderboard details (needs getconnections)",
				Default = _F,
				Callback = function(v)
					X.StreamerMode = v
					if v and type(getconnections) ~= "function" then
						L:Notify({
							Title = "Katalyst",
							Description = "Streamer Mode needs getconnections (unsupported executor)",
							Time = 4,
						})
					end
					local bl = K and K:FindFirstChild("PlayerGui")
					local bm = bl and bl:FindFirstChild("StatGui")
					local bn = bm and bm:FindFirstChild("CharacterName", _T)
					if bn and bn:IsA("TextLabel") then
						if v then
							X.OrigNameCache[bn] = bn.Text
							bn.Text = X.StreamerName
						elseif X.OrigNameCache[bn] then
							bn.Text = X.OrigNameCache[bn]
						end
					end
				end,
			})
			bk:AddInput("StreamerName", {
				Text = "Streamer Name",
				Default = "Anonymous",
				Callback = function(v)
					X.StreamerName = v
				end,
			})
			bk:AddToggle("StreamerScramble", {
				Text = "Scramble Names",
				Default = _F,
				Callback = function(v)
					X.StreamerScramble = v
				end,
			})
			bk:AddToggle("BetterLeaderboard", {
				Text = "Better Leaderboard",
				Default = _F,
				Callback = function(v)
					X.BetterLeaderboard = v
				end,
			})
			bk:AddToggle("SpoofDays", {
				Text = "Spoof Days",
				Default = _F,
				Callback = function(v)
					X.SpoofDays = v
				end,
			})
			bk:AddSlider("CustomDays", {
				Text = "Custom Days",
				Min = 0,
				Max = 100,
				Default = 0,
				Rounding = 0,
				Callback = function(v)
					X.CustomDays = v
				end,
			})
		end
		do
			local bk = be:AddGroupbox("Weapon Skins", "sword")
			bk:AddDropdown("SkinWeapon", {
				Text = "Target Weapon",
				Values = { "Sword", "Dagger", "Spear", "Greatsword", "Caestus" },
				Default = "Sword",
				Callback = function(v)
					X.SkinWeapon = v
				end,
			})
			bk:AddInput("SkinAsset", {
				Text = "Skin Asset ID",
				Default = "",
				Placeholder = "rbxassetid://...",
				Callback = function(v)
					X.SkinAsset = v
				end,
			})
			bk:AddSlider("SkinX", {
				Text = "Offset X",
				Min = -5,
				Max = 5,
				Default = 0,
				Rounding = 2,
				Callback = function(v)
					X.SkinX = v
				end,
			})
			bk:AddSlider("SkinY", {
				Text = "Offset Y",
				Min = -5,
				Max = 5,
				Default = 0,
				Rounding = 2,
				Callback = function(v)
					X.SkinY = v
				end,
			})
			bk:AddSlider("SkinZ", {
				Text = "Offset Z",
				Min = -5,
				Max = 5,
				Default = 0,
				Rounding = 2,
				Callback = function(v)
					X.SkinZ = v
				end,
			})
			bk:AddSlider("SkinScale", {
				Text = "Skin Scale",
				Min = 0.2,
				Max = 3,
				Default = 1,
				Rounding = 2,
				Callback = function(v)
					X.SkinScale = v
				end,
			})
			bk:AddSlider("SkinLength", {
				Text = "Skin Length",
				Min = 0.2,
				Max = 3,
				Default = 1,
				Rounding = 2,
				Callback = function(v)
					X.SkinLength = v
				end,
			})
		end
		do
			local bk = bi:AddGroupbox("Safe Server & Mod Detector", "shield-alert")
			bk:AddToggle("SafeServer", {
				Text = "Safe Server",
				Default = _F,
				Callback = function(v)
					X.SafeServer = v
					if v then
						aQ("SafeServer", 0.5, function()
							local bl = ar()
							if bl and bl.MaxHealth > 0 then
								local bm = (bl.Health / bl.MaxHealth) * 100
								if bm <= X.DangerHealth then
									if X.SafeServerSound then
										as(R, 2.5, 1.35, 80)
									end
									if X.SafeServerMenuIntruder then
										aF()
									end
								end
							end
							for _, bm in _ip(j:GetPlayers()) do
								if bm ~= K and X.ModeratorDetector then
									local bn = aM(bm)
									if bn then
										as(R, 2.5, 1.35, 80)
										L:Notify({
											Title = "Moderator Detected",
											Description = bm.Name .. " (" .. bn .. ")",
											Time = 6,
										})
										aR("Moderator Detected", _sf("**%s** (`%d`): %s", bm.Name, bm.UserId, bn))
										aF()
										return
									end
								end
								if X.SkipIllusionist and not ai[bm.UserId] and aL(bm) then
									ai[bm.UserId] = _T
									as(T, 4, 2, 80)
									L:Notify({ Title = "Katalyst", Description = bm.Name .. " is an illusionist", Time = 5 })
								end
							end
						end)
					else
						am("SafeServer")
					end
				end,
			})
			bk:AddToggle("ModeratorDetector", {
				Text = "Moderator Detector",
				Description = "Checks group 4556484 & known mod list",
				Default = _T,
				Callback = function(v)
					X.ModeratorDetector = v
				end,
			})
			bk:AddSlider("LowHealthPercent", {
				Text = "Danger Health",
				Min = 5,
				Max = 95,
				Default = 70,
				Rounding = 0,
				Suffix = "%",
				Callback = function(v)
					X.DangerHealth = v
				end,
			})
			bk:AddToggle("SkipIllusionist", {
				Text = "Skip Illusionist Server",
				Default = _T,
				Callback = function(v)
					X.SkipIllusionist = v
				end,
			})
			bk:AddToggle("AvoidOtherBots", {
				Text = "Avoid Other Bots",
				Default = _F,
				Callback = function(v)
					X.AvoidOtherBots = v
				end,
			})
			bk:AddToggle("SafeServerMenuIntruder", {
				Text = "Menu on Intruder",
				Default = _T,
				Callback = function(v)
					X.SafeServerMenuIntruder = v
				end,
			})
			bk:AddToggle("SafeServerSound", {
				Text = "Safe Server Alert Sound",
				Default = _T,
				Callback = function(v)
					X.SafeServerSound = v
				end,
			})
			bk:AddSlider("SafeServerPing", {
				Text = "Hop Above Ping",
				Min = 80,
				Max = 1000,
				Default = 250,
				Rounding = 0,
				Suffix = " ms",
				Callback = function(v)
					X.SafeServerPing = v
				end,
			})
			bk:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(v)
					X.HopTimer = v
					if v then
						local bl = tick()
						aQ("HopTimer", 5, function()
							if (tick() - bl) >= X.HopTimerMinutes * 60 then
								bl = tick()
								a1(X.HopTo, _T)
							end
						end)
					else
						am("HopTimer")
					end
				end,
			})
			bk:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (Minutes)",
				Min = 5,
				Max = 120,
				Default = 25,
				Rounding = 0,
				Suffix = " min",
				Callback = function(v)
					X.HopTimerMinutes = v
				end,
			})
		end
		do
			local bk = bi:AddGroupbox("Proximity & Allies", "radar")
			bk:AddToggle("ProximityNotifier", {
				Text = "Proximity Notifier",
				Default = _F,
				Callback = function(v)
					X.ProximityNotifier = v
					if v then
						aQ("Proximity", 0.5, function()
							local bl = aq()
							if not bl then
								return
							end
							for _, bm in _ip(j:GetPlayers()) do
								if bm ~= K and bm.Character then
									if not (X.ProximityIgnoreAllies and aK(bm)) then
										local bn = aq(bm.Character)
										if bn and (bn.Position - bl.Position).Magnitude <= X.ProximityDistance then
											as(R, 1.8, 1.2, 80)
											L:Notify({
												Title = "Proximity Alert",
												Description = _sf(
													"%s is %.0f studs away",
													bm.Name,
													(bn.Position - bl.Position).Magnitude
												),
												Time = 2,
											})
										end
									end
								end
							end
						end)
					else
						am("Proximity")
					end
				end,
			})
			bk:AddSlider("ProximityDistance", {
				Text = "Proximity Range",
				Min = 20,
				Max = 1000,
				Default = 120,
				Rounding = 0,
				Suffix = " studs",
				Callback = function(v)
					X.ProximityDistance = v
				end,
			})
			bk:AddToggle("ProximityIgnoreAllies", {
				Text = "Ignore Friends Proximity",
				Default = _T,
				Callback = function(v)
					X.ProximityIgnoreAllies = v
				end,
			})
			bk:AddToggle("AutoFriendAlly", {
				Text = "Auto-Ally Roblox Friends",
				Default = _F,
				Callback = function(v)
					X.AutoFriendAlly = v
				end,
			})
			bk:AddToggle("AutoHousemateAlly", {
				Text = "Auto-Ally Housemates",
				Default = _F,
				Callback = function(v)
					X.AutoHousemateAlly = v
				end,
			})
		end
		do
			local bk = bj:AddGroupbox("Server Browser & Hop", "server")
			bk:AddDropdown("HopTo", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					X.HopTo = v
				end,
			})
			bk:AddSlider("MinPlayersInServer", {
				Text = "Min Players In Server",
				Min = 0,
				Max = 22,
				Default = 1,
				Rounding = 0,
				Callback = function(v)
					X.MinPlayersInServer = v
				end,
			})
			bk:AddButtonRow({
				Text = "Server Hop",
				Func = function()
					a1(X.HopTo, _T)
				end,
			}, {
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Func = function()
					aG(game.JobId)
				end,
			})
			bk:AddButtonRow({
				Text = "Join Smallest Server",
				Func = function()
					a1("Smallest", _F)
				end,
			}, {
				Text = "Join Largest Server",
				Func = function()
					a1("Fullest", _F)
				end,
			})
			bk:AddInput("JobIdInput", {
				Text = "Job ID",
				Default = "",
				Placeholder = "Enter Job ID",
				Callback = function(v)
					X.JobIdInput = v
				end,
			})
			bk:AddButton({
				Text = "Join by Job ID",
				Func = function()
					if #X.JobIdInput > 0 then
						aG(X.JobIdInput)
					end
				end,
			})
			bk:AddInput("PSCode", {
				Text = "PS Code",
				Default = "",
				Placeholder = "Private server code",
				Callback = function(v)
					X.PSCode = v
				end,
			})
			bk:AddButtonRow({
				Text = "Join PS Code",
				Func = function()
					if #X.PSCode > 0 then
						aH(X.PSCode)
					end
				end,
			}, {
				Text = "Clear Server History",
				Func = function()
					table.clear(X.RecentHops)
					L:Notify({ Title = "Katalyst", Description = "History cleared", Time = 3 })
				end,
			})
		end
		do
			local bk = bj:AddGroupbox("Hooks & Webhooks", "webhook")
			bk:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Hooks Kick / Destroy / HasTag guards",
				Default = _T,
				Callback = function(v)
					X.AntiKick = v
					X.NoKick = v
				end,
			})
			bk:AddToggle("SpoofTheSoul", {
				Text = "Spoof The Soul",
				Default = _F,
				Callback = function(v)
					X.SpoofTheSoul = v
				end,
			})
			bk:AddToggle("SpoofAcrobat", {
				Text = "Spoof Acrobat",
				Default = _F,
				Callback = function(v)
					X.SpoofAcrobat = v
				end,
			})
			bk:AddToggle("StayInServer", {
				Text = "Stay In Server",
				Default = _F,
				Callback = function(v)
					X.StayInServer = v
				end,
			})
			bk:AddInput("WebhookURL", {
				Text = "Discord Webhook URL",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(v)
					X.WebhookURL = v
				end,
			})
			bk:AddInput("WebhookAlertPing", {
				Text = "Webhook Pings",
				Default = "",
				Placeholder = "@everyone or role ID",
				Callback = function(v)
					X.WebhookAlertPing = v
				end,
			})
			bk:AddButton({
				Text = "Test Webhook",
				Func = function()
					local ok = aR("Katalyst — Rogue Lineage", "Test message from Katalyst")
					L:Notify({ Title = "Webhook", Description = ok and "Webhook sent" or "Webhook send failed", Time = 3 })
				end,
			})
		end
		local bk =
			{ Parry = a4, Mana = a5, Trinkets = a7, Prog = a8, Move = a_, Tp = ba, Visuals = bd, Custom = be, Safety = bi, Server = bj }
		local S =
			{ Unloaded = _F, Connections = Y, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = X }
		local bl = {
			safeCall = al,
			clearConnection = am,
			isWindowFocused = ao,
			getCharacter = ap,
			getRoot = aq,
			getHumanoid = ar,
			playAlertSound = as,
			findRequestRemote = at,
			getCharacterRemotes = au,
			fireCharRemote = av,
			fireRequestRemote = aw,
			invokeRequestRemote = ax,
			invokeGetRequest = ay,
			getFallDamageRemote = az,
			fireFallDamage = aA,
			fireDialogue = aB,
			fireDetectorOrPrompt = aC,
			touchInstance = aD,
			fireGuiSignal = aE,
			returnToMenuSafe = aF,
			joinPublicServerRemote = aG,
			joinPrivateServerRemote = aH,
			getServerNameAndRegion = aI,
			isInDanger = aJ,
			isAlly = aK,
			isIllusionist = aL,
			isModerator = aM,
			canParry = aN,
			sendKeyTap = aO,
			executeBlock = aP,
			startWorkerLoop = aQ,
			sendWebhook = aR,
			teleportRoot = aS,
			walkOrTeleportTo = aT,
			clearESPGroup = aU,
			applyHighlight = aV,
			isEnemyVisible = aW,
			getClosestAimTarget = aX,
			identifyTrinket = aY,
			hopServer = a1,
		}
		local function bm(bn, bo)
			if X[bn] ~= nil then
				return X[bn]
			end
			local bq = L and L.Flags or {}
			if bq[bn] ~= nil then
				return bq[bn]
			end
			local br = L and L.Options or {}
			local bs = br[bn]
			if type(bs) == "table" and bs.Value ~= nil then
				return bs.Value
			end
			return bo
		end
		local bn = {
			CLEAN_SLUG = M,
			Library = L,
			Window = a2,
			Tabs = bk,
			S = S,
			State = X,
			Connections = Y,
			ESPObjects = aa,
			RogueData = W,
			Helpers = bl,
			safeCall = al,
			getFlag = bm,
			installHooks = aZ,
			restoreHooksAndVisuals = a0,
			SOUND_AA_GUN_ID = U,
			Players = j,
			ReplicatedStorage = o,
			RunService = u,
			Lighting = A,
			UserInputService = B,
			TeleportService = C,
			HttpService = D,
			VirtualUser = E,
			VirtualInputManager = F,
			CollectionService = G,
			SoundService = H,
			TweenService = I,
			GuiService = J,
			LocalPlayer = K,
		}
		do
			local bo = (function()
				return function(bq)
					local br = bq.Library
					local bs = bq.Window
					local bt = bq.Tabs
					local S = bq.S
					local bu = bq.State
					local bz = bq.Connections
					local bA = bq.RogueData
					local bB = bq.Helpers
					local bC = bq.safeCall
					local bD = bq.getFlag
					local bE = bq.CLEAN_SLUG or "Rogue_Lineage"
					local bF = bq.Players
					local bG = bq.ReplicatedStorage
					local bH = bq.RunService
					local bI = bq.Lighting
					local bJ = bq.UserInputService
					local bK = bq.TeleportService
					local bL = bq.HttpService
					local bM = bq.VirtualUser
					local bN = bq.VirtualInputManager
					local bO = bq.CollectionService
					local bP = bq.SoundService
					local bQ = bq.TweenService
					local bR = bq.GuiService
					local bS = bq.LocalPlayer
					local bT = type(getgenv) == "function" and getgenv or function()
						return _G
					end
					local bU = bT()
					local function bV(bW)
						local fn = _rg(bU, bW)
						if type(fn) == "function" then
							return fn
						end
						local bX = _rg(_G, bW)
						if type(bX) == "function" then
							return bX
						end
						return nil
					end
					local bW = type(cloneref) == "function" and cloneref
						or bV("clonereference")
						or function(bX)
							return bX
						end
					local function bX(bY)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, bZ = _pc(game.GetService, game, bY)
						if ok and bZ ~= nil then
							return bW(bZ)
						end
						return nil
					end
					local bY = bX("StarterPlayer")
					local bZ = bX("TextChatService")
					local b0 = bX("CoreGui")
					local b1 = bX("Stats")
					local b2 = bX("Debris")
					local b3 = type(hookmetamethod) == "function" and hookmetamethod or nil
					local b4 = type(hookfunction) == "function" and hookfunction or nil
					local b5 = type(newcclosure) == "function" and newcclosure or function(fn)
						return fn
					end
					local b6 = type(checkcaller) == "function" and checkcaller or function()
						return _F
					end
					local b7 = type(getnamecallmethod) == "function" and getnamecallmethod or nil
					local b8 = type(getrawmetatable) == "function" and getrawmetatable or nil
					local b9 = type(setreadonly) == "function" and setreadonly or nil
					local b_ = type(isreadonly) == "function" and isreadonly or nil
					local cc = type(getgc) == "function" and getgc or nil
					local ce = type(filtergc) == "function" and filtergc or nil
					local cg = type(getconnections) == "function" and getconnections or nil
					local ci = bV("isfunctionhooked")
					local cj = type(islclosure) == "function" and islclosure or nil
					local ck = type(iscclosure) == "function" and iscclosure or nil
					local cl = type(getupvalues) == "function" and getupvalues
						or (debug and type(debug.getupvalues) == "function" and debug.getupvalues)
						or nil
					local cn = type(getconstants) == "function" and getconstants
						or (debug and type(debug.getconstants) == "function" and debug.getconstants)
						or nil
					local co = bV("getsenv")
					local cq = type(getrenv) == "function" and getrenv or nil
					local cr = type(getfenv) == "function" and getfenv or nil
					local cs = type(getthreadidentity) == "function" and getthreadidentity or nil
					local ct = type(getcallingscript) == "function" and getcallingscript or nil
					local cu = type(fireclickdetector) == "function" and fireclickdetector or nil
					local cv = type(fireproximityprompt) == "function" and fireproximityprompt or nil
					local cw = type(firetouchinterest) == "function" and firetouchinterest or nil
					local cx = type(replicatesignal) == "function" and replicatesignal or nil
					local cy = type(firesignal) == "function" and firesignal or nil
					local cz = type(setfpscap) == "function" and setfpscap or nil
					local cA = (type(queue_on_teleport) == "function" and queue_on_teleport)
						or (type(queueonteleport) == "function" and queueonteleport)
						or nil
					local cB = bV("clearteleportqueue") or bV("clear_teleport_queue") or nil
					local cC = 3541987450
					local cD = 3541961102
					local cE = 4556484
					local cF = "rbxassetid://437475935"
					local cG = "rbxassetid://2865227039"
					local cH = bq.SOUND_AA_GUN_ID or "2452480039"
					local cI = "KatalystHub/RogueLineage/macros"
					local cJ = "KatalystHub/RogueLineage/private_servers.json"
					local cK = "KatalystHub/RogueLineage/moderators_cache.json"
					bq.HooksExt = bq.HooksExt or {}
					bq.RemotesExt = bq.RemotesExt or {}
					local cL = bq.HooksExt
					local cM = bq.RemotesExt
					S.Hooks = S.Hooks
						or {
							Installed = {},
							Orig = {},
							BypassLogs = {},
							RemoteTraffic = {},
							ModEncounters = {},
							ModCallbacks = {},
							FlaggedMods = {},
							IllusionistSeen = {},
							ObservingPlayers = {},
							AAGunHits = {},
							DisabledIdled = {},
							CustomConnections = {},
							EnvReport = {},
							ActiveMacros = {},
							MacroRecording = _F,
							MacroRecordedActions = {},
							CooldownTracker = {},
							BlockedKickCount = 0,
							BlockedBanRemoteCount = 0,
						}
					local function cN()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function cO(cP, cQ)
						local cR =
							{ at = cN(), time = os.date("%H:%M:%S"), category = _ts(cP or "Hooks"), message = _ts(
								cQ or ""
							) }
						_tin(S.Hooks.BypassLogs, cR)
						if #S.Hooks.BypassLogs > 300 then
							_trm(S.Hooks.BypassLogs, 1)
						end
						return cR
					end
					cL.log = cO
					cL.Logs = S.Hooks.BypassLogs
					local function cP(cQ, cR, cS)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = cQ or "Katalyst", Description = _ts(cR or ""), Time = cS or 4 }
							)
						end
					end
					local function cQ()
						if not bS then
							return nil
						end
						return bS.Character
					end
					local function cR(cS)
						local cT = cS or cQ()
						if not cT then
							return nil
						end
						return cT:FindFirstChild("HumanoidRootPart") or cT.PrimaryPart
					end
					local function cS(cT)
						local cU = cT or cQ()
						if not cU then
							return nil
						end
						return cU:FindFirstChildOfClass("Humanoid")
					end
					local function cT(cU)
						if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
							return _F
						end
						for _, cV in _ip(cU) do
							local cW, cX = _pc(isfolder, cV)
							if not cW or not cX then
								_pc(makefolder, cV)
							end
						end
						return _T
					end
					local function cU(cV)
						if type(isfile) ~= "function" or type(readfile) ~= "function" or not bL then
							return nil
						end
						local cW, cX = _pc(isfile, cV)
						if not cW or not cX then
							return nil
						end
						local cY, cZ = _pc(readfile, cV)
						if not cY or type(cZ) ~= "string" or #cZ == 0 then
							return nil
						end
						local c0, c3 = _pc(bL.JSONDecode, bL, cZ)
						if c0 and type(c3) == "table" then
							return c3
						end
						return nil
					end
					local function cV(cW, cX)
						if type(writefile) ~= "function" or not bL then
							return _F
						end
						cT({ "KatalystHub", "KatalystHub/RogueLineage", cI })
						local cY, cZ = _pc(bL.JSONEncode, bL, cX)
						if not cY or type(cZ) ~= "string" then
							return _F
						end
						local c0 = _pc(writefile, cW, cZ)
						return c0 == _T
					end
					do
						local cW = {}
						cW.__index = cW
						function cW.new()
							return _sm({ _tasks = {} }, cW)
						end
						function cW.isMaid(cX)
							return type(cX) == "table" and cX.ClassName == "Maid"
						end
						cW.ClassName = "Maid"
						function cW:Add(cX)
							assert(cX ~= nil, "Maid task cannot be nil")
							local cY = #self._tasks + 1
							self._tasks[cY] = cX
							return cX
						end
						cW.Give = cW.Add
						function cW:GiveTask(cX)
							assert(cX ~= nil, "Maid task cannot be nil")
							local cY = #self._tasks + 1
							self._tasks[cY] = cX
							return cY
						end
						function cW:Connect(cX, fn)
							if not cX or type(cX.Connect) ~= "function" then
								return nil
							end
							local cY = cX:Connect(fn)
							self:Add(cY)
							return cY
						end
						function cW:DoCleaning()
							local cX = self._tasks
							for k, v in _pr(cX) do
								cX[k] = nil
								if _tf(v) == "RBXScriptConnection" then
									_pc(function()
										v:Disconnect()
									end)
								elseif type(v) == "function" then
									_pc(v)
								elseif type(v) == "table" then
									if type(v.Disconnect) == "function" then
										_pc(v.Disconnect, v)
									elseif type(v.Destroy) == "function" then
										_pc(v.Destroy, v)
									elseif type(v.DoCleaning) == "function" then
										_pc(v.DoCleaning, v)
									end
								elseif _tf(v) == "Instance" then
									_pc(function()
										v:Destroy()
									end)
								end
							end
						end
						cW.Destroy = cW.DoCleaning
						cL.Maid = cW
						function cL.createModuleLoader(cX)
							local cY = {}
							local cZ = {}
							local c0 = {}
							local c3 = {}
							local function c4(c5)
								local c6 = cY[c5]
								if c6 ~= nil then
									if c6 == cZ or c6 == c0 then
										return nil
									end
									return c6
								end
								local c7 = c3[c5]
								if not c7 then
									if type(cX) == "function" then
										return cX(c5)
									end
									local c8 = type(c5) == "string" and ('"' .. c5 .. '"') or _ts(c5)
									error("Tried to require " .. c8 .. ", but no such module has been registered")
								end
								cY[c5] = cZ
								local c8 = c7(c4, cY, nil, c3)
								cY[c5] = c8 ~= nil and c8 or c0
								return c8
							end
							return c4, cY, c3
						end
					end
					do
						local cW = {
							"Get",
							"ReturnToMenu",
							"JoinPublicServer",
							"JoinPrivateServer",
							"PostDialogue",
							"SendDialogue",
							"Dialogue",
							"ApplyFallDamage",
							"FallDamage",
							"SetManaChargeState",
							"Charge",
							"PlaceTool",
							"Drop",
							"PlaceMoney",
							"MoneyBag",
							"ClientVFX",
							"DaysSurvivedChanged",
							"MouseActionReplicated",
							"Network",
						}
						local cX = {
							"LeftClick",
							"LeftClickRelease",
							"RightClick",
							"Block",
							"Unblock",
							"Charge",
							"Dodge",
							"Roll",
						}
						local cY = {
							"ban",
							"exploit",
							"anticheat",
							"anti_cheat",
							"violation",
							"integrity",
							"tamper",
							"logban",
							"kickplayer",
							"cheatdetect",
							"flagplayer",
						}
						cM.Signatures = {
							Get = {
								kind = "RemoteFunction",
								parent = "ReplicatedStorage.Requests",
								args = { utf8.char(65532) .. "", "<key:string>" },
								returns = "table[key]",
							},
							ReturnToMenu = { kind = "RemoteFunction", parent = "ReplicatedStorage.Requests", args = {} },
							JoinPublicServer = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "<jobId:string>" },
							},
							JoinPrivateServer = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "<psCode:string>" },
							},
							PostDialogue = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "{ choice = <string> } | { exit = true }" },
							},
							SendDialogue = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "{ choice = <string> } | { exit = true }" },
							},
							ApplyFallDamage = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								argsGaia = { "{ math.random(), <reason:string> }", "{}" },
								argsKhei = { "{ 205 + math.random() * 9 }", "{}" },
							},
							SetManaChargeState = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "<charging:boolean>" },
							},
							PlaceTool = { kind = "RemoteEvent", parent = "ReplicatedStorage.Requests", args = {
								"<toolOrNil>",
							} },
							PlaceMoney = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "<amount:number>" },
							},
							ClientVFX = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								direction = "OnClientEvent",
								args = { "<effectName:string>", "<caster:Player|Model>", "<position:Vector3>" },
							},
							DaysSurvivedChanged = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								direction = "OnClientEvent",
								args = { "<days:number>" },
							},
							LeftClick = {
								kind = "RemoteEvent",
								parent = "Character.CharacterHandler.Remotes",
								args = { "<bool|table>" },
							},
							LeftClickRelease = {
								kind = "RemoteEvent",
								parent = "Character.CharacterHandler.Remotes",
								args = { "<bool>" },
							},
							RightClick = {
								kind = "RemoteEvent",
								parent = "Character.CharacterHandler.Remotes",
								args = { "{ math.random(1, 10), math.random() } | boolean" },
							},
							Block = { kind = "RemoteEvent", parent = "Character.CharacterHandler.Remotes", args = {
								"false",
							} },
							Unblock = {
								kind = "RemoteEvent",
								parent = "Character.CharacterHandler.Remotes",
								args = { "false | {}" },
							},
							Network = {
								kind = "RemoteEvent",
								parent = "ReplicatedStorage.Requests",
								args = { "'Click' | 'Click2'", "..." },
							},
						}
						local cZ =
							{ cache = {}, charCache = {}, tableRef = nil, ready = _F, lastScan = 0, world = "Unknown" }
						cM.KeyHandler = cZ
						local function c0(c3)
							return _tf(c3) == "Instance"
								and (
									c3:IsA("RemoteEvent")
									or c3:IsA("RemoteFunction")
									or c3:IsA("UnreliableRemoteEvent")
								)
						end
						function cM.isBanRemoteName(c3)
							if type(c3) ~= "string" then
								return _F
							end
							local c4 = _slw(c3)
							for _, c5 in _ip(cY) do
								if _sfi(c4, c5, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function cM.isKeyHandlerDisabled()
							if bU.SentinelNoKeyHandler == _T then
								return _T
							end
							return _F
						end
						function cM.isManaHookDisabled()
							return bU.SentinelNoMana == _T
						end
						function cM.getWorldLabel()
							if game.PlaceId == cC then
								return "Khei"
							elseif game.PlaceId == cD then
								return "Gaia"
							elseif game.PlaceId == 5208655184 then
								return "Rogue Lineage"
							end
							return "Place:" .. _ts(game.PlaceId)
						end
						function cM.preloadKeyHandler(c3)
							if cM.isKeyHandlerDisabled() then
								cZ.ready = _F
								return nil
							end
							local c4 = cN()
							if cZ.ready and not c3 and (c4 - cZ.lastScan) < 8 then
								return cZ
							end
							cZ.lastScan = c4
							cZ.world = cM.getWorldLabel()
							local c5 = bG and bG:FindFirstChild("Requests")
							if c5 then
								for _, c6 in _ip(c5:GetDescendants()) do
									if c0(c6) and #c6.Name > 0 then
										cZ.cache[c6.Name] = c6
									end
								end
							end
							local c6 = cQ()
							if c6 then
								local ch = c6:FindFirstChild("CharacterHandler")
								local c7 = ch and ch:FindFirstChild("Remotes")
								if c7 then
									for _, c8 in _ip(c7:GetChildren()) do
										if c0(c8) and #c8.Name > 0 then
											cZ.charCache[c8.Name] = c8
										end
									end
								end
							end
							if cc then
								local c7, c8 = _pc(cc, _T)
								if c7 and type(c8) == "table" then
									for _, c9 in _ip(c8) do
										if type(c9) == "table" then
											local c_ = _rg(c9, "ApplyFallDamage") or _rg(c9, "FallDamage")
											local da = _rg(c9, "LeftClick") or _rg(c9, "RightClick")
											if c_ and da then
												cZ.tableRef = c9
												for _, db in _ip(cW) do
													local dc = _rg(c9, db)
													if c0(dc) then
														cZ.cache[db] = dc
													end
												end
												for _, db in _ip(cX) do
													local dc = _rg(c9, db)
													if c0(dc) then
														cZ.charCache[db] = dc
													end
												end
												break
											end
										end
									end
								end
							end
							if ce and not cZ.tableRef then
								local c7, c8 = _pc(ce, "table", { Keys = { "LeftClick", "ApplyFallDamage" } })
								if c7 and type(c8) == "table" then
									for _, c9 in _ip(c8) do
										if type(c9) == "table" then
											cZ.tableRef = c9
											for k, v in _pr(c9) do
												if type(k) == "string" and c0(v) then
													cZ.cache[k] = v
												end
											end
											break
										end
									end
								end
							end
							cZ.ready = next(cZ.cache) ~= nil or next(cZ.charCache) ~= nil or cZ.tableRef ~= nil
							if cZ.ready then
								cO("KeyHandler", "Ready (world=" .. cZ.world .. ")")
							end
							return cZ
						end
						function cM.getRemote(c3)
							if type(c3) ~= "string" or #c3 == 0 then
								return nil
							end
							local c4 = cZ.cache[c3]
							if c4 and _tf(c4) == "Instance" and c4.Parent then
								return c4
							end
							if cZ.tableRef then
								local c5 = _rg(cZ.tableRef, c3)
								if c0(c5) and c5.Parent then
									cZ.cache[c3] = c5
									return c5
								end
							end
							local c5 = bG and bG:FindFirstChild("Requests")
							if c5 then
								local c6 = c5:FindFirstChild(c3) or c5:FindFirstChild(c3, _T)
								if c0(c6) then
									cZ.cache[c3] = c6
									return c6
								end
							end
							if bB and type(bB.findRequestRemote) == "function" then
								local c6 = bB.findRequestRemote(c3)
								if c0(c6) then
									cZ.cache[c3] = c6
									return c6
								end
							end
							return nil
						end
						cM.requestRemote = cM.getRemote
						function cM.getCharacterHandler(c3)
							local c4 = c3 or cQ()
							if c4 then
								local ch = c4:FindFirstChild("CharacterHandler")
								if ch then
									return ch
								end
							end
							return nil
						end
						function cM.getCombatAnims(c3)
							local c4 = c3 or cQ()
							local ch = c4 and c4:FindFirstChild("CharacterHandler")
							if ch then
								local ca = ch:FindFirstChild("CombatAnims")
								if ca then
									return ca
								end
							end
							local c5 = bY and bY:FindFirstChild("StarterCharacterScripts")
							local c6 = c5 and c5:FindFirstChild("CharacterHandler")
							if c6 then
								local ca = c6:FindFirstChild("CombatAnims")
								if ca then
									return ca
								end
							end
							return bG and bG:FindFirstChild("CombatAnims") or nil
						end
						function cM.getCharacterRemote(c3)
							if type(c3) ~= "string" or #c3 == 0 then
								return nil
							end
							local c4 = cQ()
							if c4 then
								local ch = c4:FindFirstChild("CharacterHandler")
									or c4:FindFirstChild("CharacterHandler", _T)
								local c5 = ch and ch:FindFirstChild("Remotes")
								if c5 then
									local c6 = c5:FindFirstChild(c3)
									if c0(c6) then
										cZ.charCache[c3] = c6
										return c6
									end
								end
							end
							local c5 = cZ.charCache[c3]
							if c5 and _tf(c5) == "Instance" and c5.Parent then
								return c5
							end
							if cZ.tableRef then
								local c6 = _rg(cZ.tableRef, c3)
								if c0(c6) and c6.Parent then
									return c6
								end
							end
							return nil
						end
						function cM.fireCharRemote(c3, ...)
							local c4 = cM.getCharacterRemote(c3)
							if c4 and c4:IsA("RemoteEvent") then
								local ok = _pc(c4.FireServer, c4, ...)
								return ok
							end
							return _F
						end
						function cM.fireLeftClick(c3)
							if c3 == nil then
								c3 = _F
							end
							return cM.fireCharRemote("LeftClick", c3)
						end
						function cM.fireLeftClickRelease(c3)
							if c3 == nil then
								c3 = _F
							end
							return cM.fireCharRemote("LeftClickRelease", c3)
						end
						function cM.fireRightClick(c3)
							if c3 == nil then
								c3 = { math.random(1, 10), math.random() }
							end
							return cM.fireCharRemote("RightClick", c3)
						end
						function cM.fireUnblock()
							local c3 = cM.getCharacterRemote("Unblock")
							if c3 and c3:IsA("RemoteEvent") then
								local ok = _pc(c3.FireServer, c3, _F)
								if not ok then
									ok = _pc(c3.FireServer, c3, {})
								end
								return ok
							end
							return _F
						end
						function cM.fireBlock(c3, c4)
							c4 = c4 or 0.28
							if c3 == "vim" then
								if bB and type(bB.sendKeyTap) == "function" then
									bB.sendKeyTap(Enum.KeyCode.F, c4)
								end
								return _T
							end
							local c5 = cM.getCharacterRemote("Block")
							local c6 = cM.getCharacterRemote("Unblock")
							if c5 and c6 and c5:IsA("RemoteEvent") and c6:IsA("RemoteEvent") then
								if c3 == "semiblatant" then
									_tks(function()
										_pc(c5.FireServer, c5, _F)
										_tkw(_mn(c4, 0.14))
										if c6 and c6.Parent then
											_pc(c6.FireServer, c6, _F)
										end
									end)
								else
									_pc(c5.FireServer, c5, _F)
									_tkd(c4, function()
										if c6 and c6.Parent then
											_pc(c6.FireServer, c6, _F)
										end
									end)
								end
								return _T
							end
							if bB and type(bB.sendKeyTap) == "function" then
								bB.sendKeyTap(Enum.KeyCode.F, c4)
								return _T
							end
							return _F
						end
						function cM.getFallDamageRemote()
							return cM.getRemote("ApplyFallDamage") or cM.getRemote("FallDamage")
						end
						function cM.fireFallDamage(c3, c4)
							local c5 = cM.getFallDamageRemote()
							if not c5 or not c5:IsA("RemoteEvent") then
								return _F
							end
							bu.fallDamageBypassUntil = cN() + 0.5
							if game.PlaceId == cC then
								local c6 = type(c3) == "number" and c3 or (205 + math.random() * 9)
								local ok = _pc(c5.FireServer, c5, { c6 }, {})
								return ok
							else
								local c6 = _ts(c4 or "ceysytu")
								local ok = _pc(c5.FireServer, c5, { math.random(), c6 }, {})
								return ok
							end
						end
						function cM.invokeGet(c3)
							local c4 = cM.getRemote("Get")
							if not c4 or not c4:IsA("RemoteFunction") then
								return nil
							end
							local ok, c5 = _pc(c4.InvokeServer, c4, utf8.char(65532) .. "", c3)
							if ok and type(c5) == "table" then
								return c5[c3]
							end
							return nil
						end
						function cM.setManaChargeState(c3)
							local c4 = cM.getRemote("SetManaChargeState") or cM.getRemote("Charge")
							if c4 and c4:IsA("RemoteEvent") then
								return _pc(c4.FireServer, c4, c3 == _T)
							end
							return cM.fireCharRemote("Charge", c3 == _T)
						end
						function cM.getDropRemote()
							return cM.getRemote("PlaceTool") or cM.getRemote("Drop")
						end
						function cM.getPlaceMoneyRemote()
							return cM.getRemote("PlaceMoney") or cM.getRemote("MoneyBag")
						end
						function cM.fireDrop(c3)
							local c4 = cM.getDropRemote()
							if c4 and c4:IsA("RemoteEvent") then
								if c3 ~= nil then
									return _pc(c4.FireServer, c4, c3)
								end
								return _pc(c4.FireServer, c4)
							end
							return _F
						end
						function cM.firePlaceMoney(c3)
							local c4 = cM.getPlaceMoneyRemote()
							if c4 and c4:IsA("RemoteEvent") then
								return _pc(c4.FireServer, c4, c3)
							end
							return _F
						end
						function cM.getDialogueRemote()
							return cM.getRemote("PostDialogue")
								or cM.getRemote("SendDialogue")
								or cM.getRemote("Dialogue")
						end
						function cM.inDialogue()
							local c3 = cQ()
							return c3 ~= nil and c3:FindFirstChild("InDialogue") ~= nil
						end
						function cM.postDialogue(c3)
							local c4 = cM.getDialogueRemote()
							if not c4 or not c4:IsA("RemoteEvent") then
								return _F
							end
							if c3 == _T then
								return _pc(c4.FireServer, c4, { exit = _T })
							end
							return _pc(c4.FireServer, c4, { choice = c3 })
						end
						function cM.exitDialogue(c3)
							if not cM.inDialogue() then
								return _T
							end
							local c4 = cM.getDialogueRemote()
							if not c4 then
								return _F
							end
							local c5 = cN() + (c3 or 4)
							while cM.inDialogue() and cN() < c5 and not S.Unloaded do
								_pc(c4.FireServer, c4, { exit = _T })
								local c6 = 0
								while cM.inDialogue() and c6 < 0.8 and cN() < c5 and not S.Unloaded do
									_tkw(0.1)
									c6 += 0.1
								end
							end
							return not cM.inDialogue()
						end
						function cM.getStartMenu()
							local pg = bS and bS:FindFirstChildOfClass("PlayerGui")
							return pg and pg:FindFirstChild("StartMenu") or nil
						end
						function cM.isMenuGuiVisible(c3)
							local c4 = cN() + (c3 or 0)
							repeat
								local pg = bS and bS:FindFirstChildOfClass("PlayerGui")
								if pg then
									local c5 = pg:FindFirstChild("MenuReturnGui")
									if c5 then
										local c6 = c5:FindFirstChild("Menu") or c5:FindFirstChild("Menu", _T)
										if c6 and c6:IsA("GuiObject") and c6.Visible then
											return _T
										end
									end
									if pg:FindFirstChild("StartMenu") then
										return _T
									end
								end
								if cN() >= c4 then
									break
								end
								_tkw(0.1)
							until S.Unloaded
							return _F
						end
						function cM.safeToMenu()
							if bB and type(bB.isInDanger) == "function" and bB.isInDanger() then
								return _F
							end
							local c3 = cQ()
							if c3 and (bO:HasTag(c3, "Knocked") or bO:HasTag(c3, "Unconscious")) then
								return _F
							end
							return _T
						end
						function cM.safeReturnToMenu(c3)
							local c4 = cM.getRemote("ReturnToMenu")
							if not c4 or not c4:IsA("RemoteFunction") then
								if bB and type(bB.returnToMenuSafe) == "function" then
									return bB.returnToMenuSafe()
								end
								return _F
							end
							c3 = c3 or 4
							local c5 = 0
							while c5 < c3 and not S.Unloaded do
								if cM.safeToMenu() then
									_pc(c4.InvokeServer, c4)
								end
								_tkw(0.35)
								c5 += 0.35
								if cM.getStartMenu() then
									return _T
								end
							end
							return cM.getStartMenu() ~= nil
						end
						function cM.joinPublicServer(c3)
							if type(c3) ~= "string" or #c3 == 0 then
								return _F, "invalid jobId"
							end
							local c4 = cM.getRemote("JoinPublicServer")
							if not c4 or not c4:IsA("RemoteEvent") then
								if bK and bS then
									local c5 = _pc(bK.TeleportToPlaceInstance, bK, game.PlaceId, c3, bS)
									return c5, c5 and nil or "TeleportToPlaceInstance failed"
								end
								return _F, "JoinPublicServer remote missing"
							end
							local c5 = _F
							local c6 = nil
							local c7 = _F
							local c8 = nil
							if bK and bK.TeleportInitFailed then
								c8 = bK.TeleportInitFailed:Connect(function(c9, c_, da)
									if c9 == bS then
										c5 = _T
										c6 = _ts(da or c_)
									end
								end)
							end
							local c9 = game.JobId
							_pc(c4.FireServer, c4, c3)
							local c_ = 0
							local da = 6
							while c_ < da and not S.Unloaded do
								if c5 then
									if c8 then
										_pc(function()
											c8:Disconnect()
										end)
									end
									return _F, c6
								end
								if game.JobId ~= c9 then
									if c8 then
										_pc(function()
											c8:Disconnect()
										end)
									end
									return _T
								end
								if c7 then
									da = 15
								end
								_tkw(0.1)
								c_ += 0.1
							end
							if c8 then
								_pc(function()
									c8:Disconnect()
								end)
							end
							if c7 then
								return _F, c6 or "the teleport started but never landed"
							end
							return _F, c6 or "the server did not act on the join"
						end
						function cM.joinPrivateServer(c3)
							if type(c3) ~= "string" or #c3 == 0 then
								return _F
							end
							local c4 = cM.getRemote("JoinPrivateServer")
							if not c4 or not c4:IsA("RemoteEvent") then
								cP("Private Server", "JoinPrivateServer remote not found", 3)
								return _F
							end
							if bB and type(bB.isInDanger) == "function" and bB.isInDanger() then
								cP("Katalyst", "In Danger, holding the join until combat clears", 4)
								local c5 = cN()
								while bB.isInDanger() and (cN() - c5) < 35 and not S.Unloaded do
									_tkw(0.4)
								end
							end
							local ok = _pc(c4.FireServer, c4, c3)
							if ok then
								cP("Katalyst", "Joining private server", 3)
							end
							return ok
						end
						function cM.fireClick(c3)
							if _tf(c3) ~= "Instance" then
								return _F
							end
							local cd = c3:IsA("ClickDetector") and c3 or c3:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd then
								return _F
							end
							if cu then
								local ok = _pc(cu, cd)
								if ok then
									return _T
								end
							end
							return _F
						end
						function cM.firePrompt(c3)
							if _tf(c3) ~= "Instance" then
								return _F
							end
							local pp = c3:IsA("ProximityPrompt") and c3
								or c3:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not pp then
								return _F
							end
							if cv then
								local ok = _pc(cv, pp)
								if ok then
									return _T
								end
							end
							return _F
						end
						function cM.fireTouch(c3, c4)
							if _tf(c3) ~= "Instance" or not c3:IsA("BasePart") or not cw then
								return _F
							end
							local c5 = c4 or cR()
							if not c5 or not c5:IsA("BasePart") then
								return _F
							end
							local ok = _pc(function()
								cw(c5, c3, 0)
								_tkw(0.03)
								cw(c5, c3, 1)
							end)
							return ok
						end
						function cM.fireGuiSignal(c3, c4)
							if _tf(c3) ~= "Instance" then
								return _F
							end
							local c5 = c3[c4 or "MouseButton1Click"]
							if not c5 then
								return _F
							end
							if cx then
								local ok = _pc(cx, c5)
								if ok then
									return _T
								end
							end
							if cy then
								local ok = _pc(cy, c5)
								if ok then
									return _T
								end
							end
							if cg then
								local ok, c6 = _pc(cg, c5)
								if ok and type(c6) == "table" then
									for _, c7 in _ip(c6) do
										if c7 and type(c7.Fire) == "function" then
											_pc(c7.Fire, c7)
										end
									end
									return _T
								end
							end
							return _F
						end
						cM.Utility = {
							alive = function()
								local c3 = cS()
								local c4 = cQ()
								if not c3 or c3.Health <= 0 or not c4 then
									return _F
								end
								return not (bO:HasTag(c4, "Knocked") or bO:HasTag(c4, "Unconscious"))
							end,
							wait = function(c3)
								return _tkw(c3)
							end,
							char = cQ,
							root = cR,
							hum = cS,
							pos = function(c3)
								if _tf(c3) == "Vector3" then
									return c3
								elseif _tf(c3) == "CFrame" then
									return c3.Position
								elseif _tf(c3) == "Instance" then
									if c3:IsA("Player") then
										c3 = c3.Character
										if not c3 then
											return nil
										end
									end
									if c3:IsA("BasePart") then
										return c3.Position
									elseif c3:IsA("Model") then
										local ok, c4 = _pc(c3.GetPivot, c3)
										if ok and c4 then
											return c4.Position
										end
										local c5 = c3:FindFirstChild("HumanoidRootPart")
											or c3:FindFirstChildWhichIsA("BasePart", _T)
										return c5 and c5.Position or nil
									elseif c3:IsA("Attachment") then
										return c3.WorldPosition
									else
										local bp = c3:FindFirstChildWhichIsA("BasePart", _T)
										return bp and bp.Position or nil
									end
								end
								return nil
							end,
							tp = function(cf, c3)
								local c4 = cR()
								local p = cM.Utility.pos(cf)
								if c4 and p then
									bu.NoFallUntil = cN() + 3
									c4.CFrame = _cf(p + (c3 or _vn(0, 3, 0))) * c4.CFrame.Rotation
									c4.AssemblyLinearVelocity = _V3.zero
									return _T
								end
								return _F
							end,
							prompt = cM.firePrompt,
							click = cM.fireClick,
							touch = cM.fireTouch,
							notify = function(c3, c4)
								cP(c4 or "Katalyst", c3, 3)
							end,
						}
					end
					do
						local function cW(cX)
							local cY = {}
							for i = 1, _mn(#cX, 4) do
								local v = cX[i]
								local t = _tf(v)
								if t == "string" then
									_tin(cY, _sf("%q", _ssb(v, 1, 32)))
								elseif t == "Instance" then
									_tin(cY, v.Name)
								elseif t == "table" then
									_tin(cY, "{...}")
								else
									_tin(cY, _ts(v))
								end
							end
							return _tcc(cY, ", ")
						end
						local function cX(cY, cZ, c0)
							if not bu.RemoteTrafficLog then
								return
							end
							_tin(
								S.Hooks.RemoteTraffic,
								{ at = os.date("%H:%M:%S"), method = cY, name = cZ, args = cW(c0) }
							)
							if #S.Hooks.RemoteTraffic > 150 then
								_trm(S.Hooks.RemoteTraffic, 1)
							end
						end
						local function cY(cZ)
							if not bu.RuneCastGuard then
								return _F
							end
							local c0 = _sfi(cZ, "RightClick", 1, _T) ~= nil
							local c3 = _sfi(cZ, "LeftClick", 1, _T) ~= nil
							if not c0 and not c3 then
								return _F
							end
							local c4 = cQ()
							local c5 = c4 and c4:FindFirstChild("Mana")
							if not c5 or c5.Value ~= 0 then
								return _F
							end
							local c6 = c0 and (bu.RuneCastSnap or {}) or (bu.RuneCastCast or {})
							for _, c7 in _ip(c4:GetChildren()) do
								if c7:FindFirstChild("Spell") and c6[c7.Name] ~= _T then
									return _T
								end
							end
							return _F
						end
						local function cZ(c0, self, c3)
							if _tf(self) ~= "Instance" then
								return _F, nil
							end
							local c4 = self.Name
							cX(c0, c4, c3)
							if not b6() and cM.isBanRemoteName(c4) then
								S.Hooks.BlockedBanRemoteCount = (S.Hooks.BlockedBanRemoteCount or 0) + 1
								cO("AntiBan", "Blocked suspicious remote " .. c0 .. " -> " .. c4)
								return _T, nil
							end
							if c4 == "ApplyFallDamage" or c4 == "FallDamage" then
								local c5 = bu.NoFall
									or bu.ScroomNoFallOverride
									or (cN() < (bu.NoFallUntil or 0))
									or (cN() < (bu.fallDamageBypassUntil or 0))
								if c5 then
									return _T, nil
								end
								if bu.FallDamageReducer and type(c3[1]) == "table" and type(c3[1][1]) == "number" then
									c3[1][1] = c3[1][1] * 0.25
									return _F, "modified"
								end
							end
							if cY(c4) then
								cO("RuneCast", "Blocked 0-mana cast on " .. c4)
								return _T, nil
							end
							if bu.SilentAim and bu.SilentAimMode == "Silent" and bu.CurrentAimTarget then
								local c5 = (c4 == "MouseActionReplicated" or c4 == "LeftClick" or c4 == "RightClick")
								if not c5 and c4 == "Network" then
									c5 = (c3[1] == "Click" or c3[1] == "Click2")
								end
								if c5 then
									local c6 = _F
									for i, v in _ip(c3) do
										if _tf(v) == "CFrame" then
											c3[i] = _cf(bu.CurrentAimTarget.Position)
											c6 = _T
										elseif _tf(v) == "Vector3" then
											c3[i] = bu.CurrentAimTarget.Position
											c6 = _T
										end
									end
									if c6 then
										return _F, "modified"
									end
								end
							end
							return _F, nil
						end
						function cL.installNamecallHook()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							if not b3 or not b7 then
								if b8 then
									local c0, mt = _pc(b8, game)
									if c0 and type(mt) == "table" and type(mt.__namecall) == "function" then
										S.Hooks.Orig.Namecall = mt.__namecall
									end
								end
								cO("Namecall", "hookmetamethod/getnamecallmethod unavailable; degraded")
								return _F
							end
							local c0, c3 = _pc(function()
								local c4
								c4 = b3(
									game,
									"__namecall",
									b5(function(self, ...)
										local c5 = b7()
										local c6 = { ... }
										if (bu.AntiKick or bu.NoKick) and self == bS and _slw(_ts(c5)) == "kick" then
											if not b6() then
												S.Hooks.BlockedKickCount = (S.Hooks.BlockedKickCount or 0) + 1
												cO("AntiKick", "Blocked LocalPlayer:Kick(" .. _ts(c6[1] or "") .. ")")
												return nil
											end
										end
										if c5 == "HasTag" and not b6() then
											local c7 = c6[2] or c6[1]
											local c8 = cQ()
											if c8 and (c6[1] == c8 or self == c8) then
												if bu.SpoofTheSoul and c7 == "The Soul" then
													return _T
												end
												if bu.SpoofAcrobat and c7 == "Acrobat" then
													return _T
												end
											end
										end
										if (c5 == "FireServer" or c5 == "InvokeServer") and _tf(self) == "Instance" then
											local c7, c8 = cZ(c5, self, c6)
											if c7 then
												return nil
											end
											if c8 == "modified" then
												return c4(self, table.unpack(c6))
											end
										end
										return c4(self, ...)
									end)
								)
								return c4
							end)
							if c0 and c3 then
								S.Hooks.Orig.Namecall = c3
								S.Hooks.Installed.Namecall = _T
								cO("Namecall", "Installed unified __namecall hook")
								return _T
							end
							cO("Namecall", "Failed to install __namecall hook: " .. _ts(c3))
							return _F
						end
						function cL.installNewIndexHook()
							if S.Hooks.Installed.NewIndex then
								return _T
							end
							if not b3 then
								return _F
							end
							local c0, c3 = _pc(function()
								local c4
								c4 = b3(
									game,
									"__newindex",
									b5(function(self, c5, c6)
										if not b6() and _tf(self) == "Instance" then
											if
												c5 == "FieldOfView"
												and self:IsA("Camera")
												and bu.FOVAngle
												and bu.FOVAngle ~= 70
											then
												return c4(self, c5, bu.FOVAngle)
											end
											if c5 == "WalkSpeed" and bu.SpeedBoost and self:IsA("Humanoid") then
												local c7 = cS()
												if c7 and self == c7 then
													local c8 = bu.BlatantMode and bu.SpeedBoostValue
														or _mn(bu.SpeedBoostValue or 20, 20)
													return c4(self, c5, c8)
												end
											end
										end
										return c4(self, c5, c6)
									end)
								)
								return c4
							end)
							if c0 and c3 then
								S.Hooks.Orig.NewIndex = c3
								S.Hooks.Installed.NewIndex = _T
								cO("NewIndex", "Installed __newindex camera/speed guard")
								return _T
							end
							return _F
						end
						function cL.installFunctionHooks()
							if S.Hooks.Installed.Functions then
								return _T
							end
							if not b4 then
								cO("HookFunction", "hookfunction unavailable")
								return _F
							end
							S.Hooks.Installed.Functions = _T
							_pc(function()
								local c0
								c0 = b4(
									workspace.Destroy,
									b5(function(self, ...)
										if (bu.AntiKick or bu.NoKick) and not b6() and _tf(self) == "Instance" then
											if
												_ts(self) == "CharacterHandler"
												or (
													bS
													and self:IsDescendantOf(bS)
													and not self:FindFirstChild("CharacterHandler")
												)
											then
												cO("AntiDestroy", "Blocked external Destroy on " .. _ts(self))
												return nil
											end
										end
										return c0(self, ...)
									end)
								)
								S.Hooks.Orig.Destroy = c0
							end)
							_pc(function()
								local c0 = _iw("RemoteEvent")
								local c3
								c3 = b4(
									c0.FireServer,
									b5(function(self, ...)
										if _tf(self) == "Instance" then
											local c4 = { ... }
											local c5, c6 = cZ("FireServer", self, c4)
											if c5 then
												return nil
											end
											if c6 == "modified" then
												return c3(self, table.unpack(c4))
											end
										end
										return c3(self, ...)
									end)
								)
								S.Hooks.Orig.FireServer = c3
								c0:Destroy()
							end)
							_pc(function()
								local c0 = _iw("RemoteFunction")
								local c3
								c3 = b4(
									c0.InvokeServer,
									b5(function(self, ...)
										if _tf(self) == "Instance" and not b6() then
											if cM.isBanRemoteName(self.Name) then
												S.Hooks.BlockedBanRemoteCount = (S.Hooks.BlockedBanRemoteCount or 0) + 1
												cO("AntiBan", "Blocked direct InvokeServer -> " .. self.Name)
												return nil
											end
										end
										return c3(self, ...)
									end)
								)
								S.Hooks.Orig.InvokeServer = c3
								c0:Destroy()
							end)
							if bO and type(bO.HasTag) == "function" then
								_pc(function()
									local c0
									c0 = b4(
										bO.HasTag,
										b5(function(self, c3, c4)
											if not b6() and c3 == cQ() then
												if c4 == "The Soul" and bu.SpoofTheSoul then
													return _T
												end
												if c4 == "Acrobat" and bu.SpoofAcrobat then
													return _T
												end
											end
											return c0(self, c3, c4)
										end)
									)
									S.Hooks.Orig.HasTag = c0
								end)
							end
							if
								bu.AntiCheatWrapGuard
								and coroutine
								and type(coroutine.wrap) == "function"
								and cj
								and cl
							then
								_pc(function()
									local c0
									c0 = b4(
										coroutine.wrap,
										b5(function(fn)
											if not b6() and type(fn) == "function" and cj(fn) then
												local c3, c4 = _pc(cl, fn)
												if
													c3
													and type(c4) == "table"
													and #c4 == 1
													and type(c4[1]) == "Instance"
												then
													if cn then
														_pc(cn, fn)
													end
												end
											end
											return c0(fn)
										end)
									)
									S.Hooks.Orig.CoroutineWrap = c0
								end)
							end
							cO("HookFunction", "Installed Destroy / FireServer / InvokeServer / HasTag guards")
							return _T
						end
						function cL.setAntiAFK(c0)
							bu.AntiAFK = c0 and _T or _F
							if not cg or not bS or not bS.Idled then
								return _F
							end
							local ok, c3 = _pc(cg, bS.Idled)
							if not ok or type(c3) ~= "table" then
								return _F
							end
							for _, c4 in _ip(c3) do
								if c4 then
									if bu.AntiAFK and type(c4.Disable) == "function" then
										_pc(c4.Disable, c4)
										_tin(S.Hooks.DisabledIdled, c4)
									elseif not bu.AntiAFK and type(c4.Enable) == "function" then
										_pc(c4.Enable, c4)
									end
								end
							end
							if not bu.AntiAFK then
								table.clear(S.Hooks.DisabledIdled)
							end
							return _T
						end
						function cL.auditEnvironment()
							local c0 = {
								timestamp = os.date("%H:%M:%S"),
								executor = "Unknown",
								lockedMetatableOk = _F,
								hookedCount = 0,
								capabilities = {},
								warnings = {},
							}
							if type(identifyexecutor) == "function" then
								local c3, c4 = _pc(identifyexecutor)
								if c3 and type(c4) == "string" then
									c0.executor = c4
								end
							end
							local c3 = {
								hookmetamethod = b3 ~= nil,
								hookfunction = b4 ~= nil,
								newcclosure = type(newcclosure) == "function",
								checkcaller = type(checkcaller) == "function",
								getnamecallmethod = b7 ~= nil,
								getgc = cc ~= nil,
								filtergc = ce ~= nil,
								getconnections = cg ~= nil,
								isfunctionhooked = ci ~= nil,
								fireclickdetector = cu ~= nil,
								fireproximityprompt = cv ~= nil,
								firetouchinterest = cw ~= nil,
								replicatesignal = cx ~= nil,
								firesignal = cy ~= nil,
								setfpscap = cz ~= nil,
								Drawing = type(Drawing) == "table" and type(Drawing.new) == "function",
								queue_on_teleport = cA ~= nil,
							}
							c0.capabilities = c3
							local c4 = _sm({}, {
								__index = function()
									return nil
								end,
								__metatable = "KatalystHub/RogueLineage/locked",
							})
							local c5 = getmetatable(c4)
							if c5 == "KatalystHub/RogueLineage/locked" then
								c0.lockedMetatableOk = _T
							else
								_tin(c0.warnings, "getmetatable bypassed __metatable lock")
							end
							if ci then
								local c6 = {
									{ "pcall", _pc },
									{ "loadstring", loadstring },
									{ "Random.new", Random and Random.new },
									{ "http.request", (http and http.request) or request or (syn and syn.request) },
									{ "RemoteEvent.FireServer", _iw("RemoteEvent").FireServer },
								}
								for _, c7 in _ip(c6) do
									if type(c7[2]) == "function" then
										local c8, c9 = _pc(ci, c7[2])
										if c8 and c9 then
											c0.hookedCount += 1
										end
									end
								end
							end
							if not c3.hookmetamethod then
								_tin(c0.warnings, "hookmetamethod missing")
							end
							if not c3.fireclickdetector then
								_tin(c0.warnings, "fireclickdetector missing")
							end
							if not c3.firetouchinterest then
								_tin(c0.warnings, "firetouchinterest missing")
							end
							S.Hooks.EnvReport = c0
							cO("Audit", _sf("%s | hooked=%d | warnings=%d", c0.executor, c0.hookedCount, #c0.warnings))
							return c0
						end
						function cL.installAllHooks()
							bu.HooksInstalled = _T
							cM.preloadKeyHandler(_F)
							cL.installNamecallHook()
							cL.installNewIndexHook()
							cL.installFunctionHooks()
							cL.setAntiAFK(bu.AntiAFK)
							cL.auditEnvironment()
							return _T
						end
						bq.installHooks = cL.installAllHooks
					end
					do
						cL.ModeratorGroupIds = { [cE] = "Rogue Lineage Staff" }
						cL.KnownModeratorIds = bu.moderatorIds or {}
						cL.IgnoredGroupRoles = { ["Guest"] = _T, ["Vdtbe"] = _T, ["Member"] = _T, ["Civilian"] = _T }
						local cW = cU(cK)
						if type(cW) == "table" then
							for cX, ts in _pr(cW) do
								local cY = _tn(cX)
								if cY then
									cL.KnownModeratorIds[cY] = _tn(ts) or os.time()
								end
							end
						end
						function cL.saveModeratorCache()
							cV(cK, cL.KnownModeratorIds)
						end
						function cL.registerModeratorCallback(cb)
							if type(cb) == "function" then
								_tin(S.Hooks.ModCallbacks, cb)
							end
						end
						function cL.isModerator(cX)
							if not cX or cX == bS then
								return nil
							end
							if S.Hooks.FlaggedMods[cX.UserId] then
								return S.Hooks.FlaggedMods[cX.UserId]
							end
							if cL.KnownModeratorIds[cX.UserId] then
								local cY = "is a Moderator"
								S.Hooks.FlaggedMods[cX.UserId] = cY
								return cY
							end
							if type(bu.moderatorGroups) == "table" then
								for _, cY in _ip(bu.moderatorGroups) do
									local cZ, c0 = _pc(cX.IsInGroup, cX, cY)
									if cZ and c0 then
										local c3, c4 = _pc(cX.GetRoleInGroup, cX, cY)
										local c5 = c3 and _ts(c4 or "") or ""
										if c5 ~= "" and not cL.IgnoredGroupRoles[c5] then
											local c6 = "is in group " .. _ts(cY) .. " [" .. c5 .. "]"
											S.Hooks.FlaggedMods[cX.UserId] = c6
											return c6
										end
									end
								end
							end
							for cY, cZ in _pr(cL.ModeratorGroupIds) do
								local c0, c3 = _pc(cX.IsInGroup, cX, cY)
								if c0 and c3 then
									local c4, c5 = _pc(cX.GetRoleInGroup, cX, cY)
									local c6 = c4 and _ts(c5 or "") or ""
									if c6 ~= "" and not cL.IgnoredGroupRoles[c6] then
										local c7 = _sf("%s [%s]", cZ, c6)
										S.Hooks.FlaggedMods[cX.UserId] = c7
										return c7
									end
								end
							end
							return nil
						end
						function cL.onPlayerFlaggedModerator(cX, cY)
							if not cX then
								return
							end
							local cZ = cX.UserId
							S.Hooks.ModEncounters[cZ] = (S.Hooks.ModEncounters[cZ] or 0) + 1
							local c0 = S.Hooks.ModEncounters[cZ]
							S.Hooks.FlaggedMods[cZ] = cY or "is a Moderator"
							cL.KnownModeratorIds[cZ] = os.time()
							cL.saveModeratorCache()
							cO("Moderator", _sf("%s (%d) encounter %d: %s", cX.Name, cZ, c0, _ts(cY)))
							for _, cb in _ip(S.Hooks.ModCallbacks) do
								_tks(cb, cX, S.Hooks.FlaggedMods[cZ], c0)
							end
							if bu.SafeServerSound and bB and type(bB.playAlertSound) == "function" then
								bB.playAlertSound(cF, 2.5, 1.35, 80)
							end
							cP("Moderator Detected", _sf("%s (%s) [encounter %d]", cX.Name, _ts(cY), c0), 6)
							if bB and type(bB.sendWebhook) == "function" and #_ts(bu.WebhookURL or "") > 0 then
								local c3 = bu.SafeServerMenuIntruder and "menuing" or "alerting"
								bB.sendWebhook(
									"Moderator Detected",
									_sf(
										"@everyone Moderator **%s** (`%d`, encounter %d) — %s (%s)",
										cX.Name,
										cZ,
										c0,
										_ts(cY),
										c3
									)
								)
							end
							if bu.SafeServer and bu.SafeServerMenuIntruder then
								cM.safeReturnToMenu(4)
							end
						end
						function cL.isIllusionist(cX)
							if not cX or cX == bS then
								return _F
							end
							local cY = cX.Character
							if not cY then
								return _F
							end
							local bp = cX:FindFirstChildOfClass("Backpack")
							if game.PlaceId == cC then
								if cY:FindFirstChild("Observe") or cY:FindFirstChild("Observing") then
									return _T
								end
								if bp and bp:FindFirstChild("Observe") then
									return _T
								end
								if cY:FindFirstChild("MindMage", _T) then
									return _T
								end
								return _F
							end
							if cY:FindFirstChild("Observing") or cY:FindFirstChild("Observe") then
								return _T
							end
							if
								bp
								and (
									bp:FindFirstChild("Observe")
									or bp:FindFirstChild("Observing")
									or bp:FindFirstChild("MindMage")
								)
							then
								return _T
							end
							if cY:FindFirstChild("MindMage", _T) then
								return _T
							end
							return _F
						end
						function cL.findIllusionist()
							for _, cX in _ip(bF:GetPlayers()) do
								if cX ~= bS and not (bB and bB.isAlly and bB.isAlly(cX)) then
									if cL.isIllusionist(cX) then
										return cX
									end
								end
							end
							return nil
						end
						local function cX(cY)
							if not cY or cY == bS then
								return
							end
							if bB and bB.isAlly and bB.isAlly(cY) then
								return
							end
							local cZ = S.Hooks.ObservingPlayers[cY.UserId] or 0
							if (cN() - cZ) < 4 then
								return
							end
							S.Hooks.ObservingPlayers[cY.UserId] = cN()
							cO("Illusionist", cY.Name .. " triggered Observe / MindMage")
							if bu.ObserveBlock then
								local c0 = cR()
								local c3 = cY.Character and cR(cY.Character)
								local c4 = (c0 and c3) and (c0.Position - c3.Position).Magnitude or 0
								if c4 <= 320 and bB and bB.canParry and bB.canParry() then
									cM.fireBlock(bu.ParrySemiBlatantBlock and "semiblatant" or "default", 0.35)
									cO("ObserveBlock", _sf("Blocked Observe from %s (%.0f studs)", cY.Name, c4))
								end
							end
							if bu.SkipIllusionist and not S.Hooks.IllusionistSeen[cY.UserId] then
								S.Hooks.IllusionistSeen[cY.UserId] = _T
								if bu.SafeServerSound and bB and bB.playAlertSound then
									bB.playAlertSound(cG, 3.2, 1.8, 80)
								end
								cP("Illusionist Alert", cY.Name .. " is an Illusionist / Observing", 5)
							end
						end
						local function cY(cZ)
							if not cZ or cZ == bS then
								return
							end
							local c0 = "WatchPlr_" .. _ts(cZ.UserId)
							local function c3(c4)
								if not c4 then
									return
								end
								if bz[c0 .. "_Child"] then
									bB.clearConnection(c0 .. "_Child")
								end
								if bz[c0 .. "_Desc"] then
									bB.clearConnection(c0 .. "_Desc")
								end
								if c4:FindFirstChild("Observing") or c4:FindFirstChild("Observe") then
									cX(cZ)
								end
								bz[c0 .. "_Child"] = c4.ChildAdded:Connect(function(c5)
									if S.Unloaded then
										return
									end
									if c5.Name == "Observing" or c5.Name == "Observe" or c5.Name == "MindMage" then
										cX(cZ)
									end
								end)
								bz[c0 .. "_Desc"] = c4.DescendantAdded:Connect(function(c5)
									if S.Unloaded then
										return
									end
									if c5.Name == "MindMage" and c5:IsA("ParticleEmitter") then
										c5:GetPropertyChangedSignal("Enabled"):Connect(function()
											if c5.Enabled then
												cX(cZ)
											end
										end)
										if c5.Enabled then
											cX(cZ)
										end
									elseif c5.Name == "Observing" then
										cX(cZ)
									end
								end)
							end
							if cZ.Character then
								c3(cZ.Character)
							end
							bz[c0 .. "_Added"] = cZ.CharacterAdded:Connect(c3)
						end
						local cZ = { SoundId = cH, hits = S.Hooks.AAGunHits, watchedSounds = {} }
						function cZ.count()
							return #cZ.hits
						end
						function cZ.lastAt()
							local n = #cZ.hits
							return n > 0 and cZ.hits[n].at or nil
						end
						function cZ.record(c0)
							local c3 = {
								at = os.time(),
								tickAt = cN(),
								name = c0 and c0.Name or "AAGun",
								parent = c0 and c0.Parent and c0.Parent:GetFullName() or "SoundService",
							}
							_tin(cZ.hits, c3)
							if #cZ.hits > 50 then
								_trm(cZ.hits, 1)
							end
							bu.AAGunDetectedAt = c3.tickAt
							cO("AAGun", "AA Gun / trap sound detected (" .. c3.parent .. ")")
							cP("AA Gun Alert", "AA Gun / trap sound detected", 4)
						end
						function cZ.clear()
							table.clear(cZ.hits)
							bu.AAGunDetectedAt = nil
						end
						local function c0(c3)
							if _tf(c3) ~= "Instance" or not c3:IsA("Sound") then
								return
							end
							if not _sfi(_ts(c3.SoundId), cH, 1, _T) then
								return
							end
							if cZ.watchedSounds[c3] then
								return
							end
							cZ.watchedSounds[c3] = c3.Played:Connect(function()
								if not S.Unloaded then
									cZ.record(c3)
								end
							end)
							c3.Destroying:Once(function()
								local c = cZ.watchedSounds[c3]
								if c then
									_pc(function()
										c:Disconnect()
									end)
									cZ.watchedSounds[c3] = nil
								end
							end)
							if c3.IsPlaying then
								cZ.record(c3)
							end
						end
						function cZ.watch()
							if bz.AAGunWorkspaceWatcher then
								bB.clearConnection("AAGunWorkspaceWatcher")
							end
							if bz.AAGunSoundServiceWatcher then
								bB.clearConnection("AAGunSoundServiceWatcher")
							end
							if bP then
								for _, d in _ip(bP:GetDescendants()) do
									c0(d)
								end
								bz.AAGunSoundServiceWatcher = bP.DescendantAdded:Connect(c0)
							end
							bz.AAGunWorkspaceWatcher = workspace.DescendantAdded:Connect(c0)
						end
						function cZ.awaitPlaced(c3, c4)
							local c5 = cN() + (c4 or 40)
							while cN() < c5 and not S.Unloaded do
								local c6 = cQ()
								local c7 = cS(c6)
								if c6 and c7 and c7.Health > 0 then
									if type(c3) ~= "function" or c3(c6) then
										return _T
									end
								end
								_tkw(0.25)
							end
							return _F
						end
						cL.AAGun = cZ
						local c3 = 85
						local c4 = 140
						local function c5(c6, c7, c8)
							local c9 = _ts(c6 or "")
							local c_ = _slw(c9)
							local da = cR()
							local db = (da and _tf(c8) == "Vector3") and (c8 - da.Position).Magnitude or nil
							local dc = _tf(c7) == "Instance"
									and (c7:IsA("Player") and c7 or bF:GetPlayerFromCharacter(c7))
								or nil
							if dc and bB and bB.isAlly and bB.isAlly(dc) then
								return
							end
							if c_:find("fimbulvetr") or c_:find("manus") then
								if not db or db <= c3 then
									cO(
										"ClientVFX",
										"Fimbulvetr/Manus Dei detected" .. (db and _sf(" (%.0f studs)", db) or "")
									)
									if
										(bu.AutoParry or bu.AutoPerfectBlock)
										and bB
										and bB.canParry
										and bB.canParry()
									then
										if
											not bu.ParryDisableWhenUnfocused
											or (bB.isWindowFocused and bB.isWindowFocused())
										then
											cM.fireBlock(bu.ParrySemiBlatantBlock and "semiblatant" or "default", 0.36)
										end
									end
								end
							elseif
								c_:find("celeritas")
								or c_:find("gelidus")
								or c_:find("snarvindur")
								or c_:find("sagitta")
								or c_:find("telorum")
							then
								if db and db <= c4 then
									cO("ClientVFX", _sf("%s cast %s (%.0f studs)", _ts(c7), c9, db))
									if bu.ParryDebug then
										warn(_sf("[KatalystHub:ClientVFX] %s cast %s (%.0f studs)", _ts(c7), c9, db))
									end
								end
							elseif c_:find("globus") and bu.AntiGlobus then
								cO("AntiGlobus", "Globus VFX detected")
							end
						end
						function cL.installClientVFXWatcher()
							local c6 = cM.getRemote("ClientVFX")
							if c6 and c6:IsA("RemoteEvent") then
								bB.clearConnection("Mod01_ClientVFX")
								bz.Mod01_ClientVFX = c6.OnClientEvent:Connect(function(c7, c8, c9)
									if not S.Unloaded then
										c5(c7, c8, c9)
									end
								end)
								cO("ClientVFX", "Connected ClientVFX spell & snap detector")
							end
							local c7 = workspace:FindFirstChild("Thrown")
							local function c8(c9)
								bB.clearConnection("Mod01_ThrownVFX")
								bz.Mod01_ThrownVFX = c9.ChildAdded:Connect(function(c_)
									if S.Unloaded then
										return
									end
									if
										c_:IsA("BasePart")
										and (c_.Name:lower():find("fimbul") or c_.Name:lower():find("manus"))
									then
										c5(c_.Name, nil, c_.Position)
									end
								end)
							end
							if c7 then
								c8(c7)
							else
								bB.clearConnection("Mod01_WaitThrown")
								bz.Mod01_WaitThrown = workspace.ChildAdded:Connect(function(c9)
									if c9.Name == "Thrown" then
										c8(c9)
									end
								end)
							end
						end
						function cL.readDaysFromRemote()
							local c6 = cM.getRemote("DaysSurvivedChanged")
							if not c6 or not c6:IsA("RemoteEvent") or not cg or not cl then
								return nil
							end
							local c7, c8 = _pc(cg, c6.OnClientEvent)
							if not c7 or type(c8) ~= "table" then
								return nil
							end
							for _, c9 in _ip(c8) do
								if c9 and type(c9.Function) == "function" then
									local c_, da = _pc(cl, c9.Function)
									if c_ and type(da) == "table" then
										for _, db in _pr(da) do
											if type(db) == "number" and db >= 0 and db < 5000 then
												return db
											end
										end
									end
								end
							end
							return nil
						end
						function cL.installDaysListener()
							local c6 = cM.getRemote("DaysSurvivedChanged")
							if c6 and c6:IsA("RemoteEvent") then
								bB.clearConnection("Mod01_DaysChanged")
								bz.Mod01_DaysChanged = c6.OnClientEvent:Connect(function(c7)
									if S.Unloaded then
										return
									end
									bu.LastObservedDays = _tn(c7) or bu.LastObservedDays
									cO("Days", "DaysSurvivedChanged -> " .. _ts(c7))
								end)
							end
						end
						local function c6()
							local c7 = cQ()
							if not c7 then
								return
							end
							if bu.TemperatureLock then
								local c8 = c7:FindFirstChild("GeliFreezing")
								local c9 = c7:FindFirstChild("IceCase")
								if c8 then
									c8:Destroy()
								end
								if c9 then
									c9:Destroy()
								end
							end
							if bu.NoHystericus then
								local c8 = c7:FindFirstChild("Confused")
								if c8 then
									c8:Destroy()
								end
							end
							if bu.NoInsane then
								local c8 = c7:FindFirstChild("Insane") or c7:FindFirstChild("Insanity")
								if c8 then
									c8:Destroy()
								end
							end
							if bu.NoSanity then
								local c8 = c7:FindFirstChild("Sanity")
								if c8 and c8:IsA("NumberValue") then
									c8.Value = 100
								end
							end
							if bu.NoBlindness then
								local c8 = c7:FindFirstChild("Blind") or c7:FindFirstChild("Blindness")
								if c8 then
									c8:Destroy()
								end
								local pg = bS and bS:FindFirstChildOfClass("PlayerGui")
								local c9 = pg and (pg:FindFirstChild("BlindGui") or pg:FindFirstChild("BlindnessGui"))
								if c9 and c9:IsA("ScreenGui") then
									c9.Enabled = _F
								end
							end
							if bu.FireProtection then
								local c8 = c7:FindFirstChild("Burning") or c7:FindFirstChild("OnFire")
								if c8 then
									c8:Destroy()
								end
							end
							if bu.AntiVampirism then
								local c8 = c7:FindFirstChild("Sunburn") or c7:FindFirstChild("VampireBurn")
								if c8 then
									c8:Destroy()
								end
							end
							if bu.AntiGlobus then
								local c8 = c7:FindFirstChild("Globus") or c7:FindFirstChild("GlobusEffect")
								if c8 then
									c8:Destroy()
								end
							end
							if bu.NoMobTrigger then
								for _, c8 in _ip({ "MonsterTarget", "Aggro" }) do
									if bO:HasTag(c7, c8) then
										_pc(bO.RemoveTag, bO, c7, c8)
									end
								end
							end
						end
						function cL.performBetterUnequip(c7)
							local c8 = cS()
							local c9 = cQ()
							local bp = bS and bS:FindFirstChildOfClass("Backpack")
							if not c8 or not c9 or not bp then
								return _F
							end
							_pc(c8.UnequipTools, c8)
							if type(c7) == "string" and #c7 > 0 then
								local c_ = bp:FindFirstChild(c7)
								if c_ and c_:IsA("Tool") and c8.Health > 0 then
									c8:EquipTool(c_)
									for _ = 1, 6 do
										_pc(c_.Activate, c_)
										_pc(c8.UnequipTools, c8)
									end
									c8:EquipTool(c_)
									return _T
								end
							end
							return _T
						end
						function cL.checkCriticalDistance()
							local c7 = _tn(bu.CriticalDistance) or 0
							if c7 <= 0 then
								return _F, nil
							end
							local c8 = cR()
							if not c8 then
								return _F, nil
							end
							for _, c9 in _ip(bF:GetPlayers()) do
								if c9 ~= bS and c9.Character then
									if not (bB and bB.isAlly and bB.isAlly(c9)) then
										local c_ = cR(c9.Character)
										if c_ then
											local d = (c_.Position - c8.Position).Magnitude
											if d <= c7 then
												return _T, _sf("%s (%.0f studs)", c9.Name, d)
											end
										end
									end
								end
							end
							return _F, nil
						end
						function cL.isTwinBot(c7)
							if not c7 or c7 == bS then
								return _F
							end
							if c7:GetAttribute("_ZeroBot") == _T then
								return _T
							end
							if type(bu.AvoidBotNames) == "table" and bu.AvoidBotNames[c7.Name] then
								return _T
							end
							return _F
						end
						function cL.tryAutoPlayStartMenu()
							if not bu.SafeServerAutoPlay then
								return _F
							end
							if cQ() then
								return _F
							end
							local c7 = cM.getStartMenu()
							if not c7 then
								return _F
							end
							local c8 = c7:FindFirstChild("Play") or c7:FindFirstChild("PlayButton", _T)
							if c8 and (c8:IsA("TextButton") or c8:IsA("ImageButton")) and c8.Visible then
								if cM.fireGuiSignal(c8, "MouseButton1Click") then
									cO("AutoPlay", "Clicked StartMenu Play button")
									return _T
								end
							end
							return _F
						end
						for _, c7 in _ip(bF:GetPlayers()) do
							cY(c7)
						end
						bB.clearConnection("Mod01_PlayerAdded")
						bz.Mod01_PlayerAdded = bF.PlayerAdded:Connect(function(c7)
							if S.Unloaded then
								return
							end
							cY(c7)
							if bu.SafeServerJoinLeave then
								cP("Server Monitor", c7.Name .. " joined the server", 3)
							end
							_tkd(0.8, function()
								if S.Unloaded or not c7.Parent then
									return
								end
								if bu.ModeratorDetector then
									local c8 = cL.isModerator(c7)
									if c8 then
										cL.onPlayerFlaggedModerator(c7, c8)
										return
									end
								end
								if bu.AvoidOtherBots and cL.isTwinBot(c7) then
									cO("TwinBot", "Another KatalystHub bot joined: " .. c7.Name)
									cP("Bot Avoidance", "Another bot (" .. c7.Name .. ") joined", 4)
								end
							end)
						end)
						bB.clearConnection("Mod01_PlayerRemoving")
						bz.Mod01_PlayerRemoving = bF.PlayerRemoving:Connect(function(c7)
							if S.Unloaded then
								return
							end
							local c8 = "WatchPlr_" .. _ts(c7.UserId)
							bB.clearConnection(c8 .. "_Added")
							bB.clearConnection(c8 .. "_Child")
							bB.clearConnection(c8 .. "_Desc")
							if bu.SafeServerJoinLeave then
								cP("Server Monitor", c7.Name .. " left the server", 3)
							end
						end)
						if bS then
							bB.clearConnection("Mod01_LocalCharAdded")
							bz.Mod01_LocalCharAdded = bS.CharacterAdded:Connect(function(c7)
								if S.Unloaded then
									return
								end
								task.defer(function()
									cM.preloadKeyHandler(_T)
									c6()
								end)
								c7.ChildAdded:Connect(function(c8)
									if S.Unloaded then
										return
									end
									if c8.Name == "GeliFreezing" or c8.Name == "IceCase" then
										if bu.TemperatureLock then
											task.defer(function()
												if c8 and c8.Parent then
													c8:Destroy()
												end
											end)
										end
									elseif c8.Name == "Confused" and bu.NoHystericus then
										task.defer(function()
											if c8 and c8.Parent then
												c8:Destroy()
											end
										end)
									elseif (c8.Name == "Blind" or c8.Name == "Blindness") and bu.NoBlindness then
										task.defer(function()
											if c8 and c8.Parent then
												c8:Destroy()
											end
										end)
									end
								end)
							end)
						end
						cZ.watch()
						cL.installClientVFXWatcher()
						cL.installDaysListener()
						cL.applyCharacterProtections = c6
					end
					do
						local cW = {}
						local cX = {}
						function cL.ensureMacroFolder()
							return cT({ "KatalystHub", "KatalystHub/RogueLineage", cI })
						end
						function cL.listMacros()
							cL.ensureMacroFolder()
							local cY = {}
							if type(listfiles) ~= "function" then
								return cY
							end
							local ok, cZ = _pc(listfiles, cI)
							if not ok or type(cZ) ~= "table" then
								return cY
							end
							for _, c0 in _ip(cZ) do
								local c3 = _ts(c0):match("([^/\\]+)%.json$")
								if c3 then
									_tin(cY, c3)
								end
							end
							table.sort(cY)
							return cY
						end
						function cL.loadMacro(cY)
							if type(cY) ~= "string" or #cY == 0 then
								return nil
							end
							local cZ = cU(cI .. "/" .. cY .. ".json")
							if type(cZ) == "table" and type(cZ.actions) == "table" then
								return cZ
							end
							return nil
						end
						function cL.saveMacro(cY, cZ)
							if type(cY) ~= "string" or #cY == 0 then
								cP("Macro", "Enter a macro name first", 3)
								return _F
							end
							if type(cZ) ~= "table" then
								return _F
							end
							local ok = cV(cI .. "/" .. cY .. ".json", cZ)
							if ok then
								cL.refreshMacroLists()
								cO("Macro", "Saved macro " .. cY)
							end
							return ok
						end
						function cL.deleteMacro(cY)
							if type(cY) ~= "string" or #cY == 0 then
								return _F
							end
							if type(delfile) == "function" then
								_pc(delfile, cI .. "/" .. cY .. ".json")
							end
							cL.refreshMacroLists()
							return _T
						end
						function cL.refreshMacroLists()
							local cY = cL.listMacros()
							local cZ = br and br.Options and br.Options.ActiveMacros
							if cZ and type(cZ.SetValues) == "function" then
								cZ:SetValues(#cY > 0 and cY or { "--" })
							end
							return cY
						end
						function cL.stopMacro(cY)
							if cY then
								cW[cY] = _F
								if cX[cY] then
									_pc(task.cancel, cX[cY])
									cX[cY] = nil
								end
								return
							end
							for k in _pr(cW) do
								cW[k] = _F
							end
							for k, th in _pr(cX) do
								_pc(task.cancel, th)
								cX[k] = nil
							end
						end
						function cL.playMacro(cY, cZ)
							local c0 = cL.loadMacro(cY)
							if not c0 then
								cP("Macro", "Macro not found or invalid: " .. _ts(cY), 3)
								return _F
							end
							cL.stopMacro(cY)
							cW[cY] = _T
							local c3 = _tn(cZ) or (c0.loop and 999999 or 1)
							cX[cY] = _tks(function()
								for _ = 1, c3 do
									if not cW[cY] or S.Unloaded then
										break
									end
									for _, c4 in _ip(c0.actions) do
										if not cW[cY] or S.Unloaded then
											break
										end
										local c5 = _ts(c4.type or c4.kind or "")
										if c5 == "wait" then
											_tkw(_mc(_tn(c4.duration or c4.time) or 0.1, 0.01, 30))
										elseif c5 == "key" then
											local kc = c4.keyCode and Enum.KeyCode[_ts(c4.keyCode)]
											if kc and bB and bB.sendKeyTap then
												bB.sendKeyTap(kc, _tn(c4.hold) or 0.06)
											end
										elseif c5 == "leftclick" then
											cM.fireLeftClick(_F)
										elseif c5 == "rightclick" then
											cM.fireRightClick()
										elseif c5 == "block" then
											cM.fireBlock(
												bu.ParrySemiBlatantBlock and "semiblatant" or "default",
												_tn(c4.hold) or 0.28
											)
										elseif c5 == "unblock" then
											cM.fireUnblock()
										elseif c5 == "equip" and c4.tool then
											local c6 = cS()
											local bp = bS and bS:FindFirstChildOfClass("Backpack")
											local c7 = bp and bp:FindFirstChild(_ts(c4.tool))
											if c6 and c7 and c7:IsA("Tool") then
												c6:EquipTool(c7)
											end
										elseif c5 == "unequip" then
											local c6 = cS()
											if c6 then
												_pc(c6.UnequipTools, c6)
											end
										end
										if c4.delay and _tn(c4.delay) and _tn(c4.delay) > 0 then
											_tkw(_mn(_tn(c4.delay), 10))
										end
									end
								end
								cW[cY] = _F
								cX[cY] = nil
							end)
							return _T
						end
						function cL.startMacroRecording()
							if S.Hooks.MacroRecording then
								return
							end
							S.Hooks.MacroRecording = _T
							S.Hooks.MacroRecordedActions = {}
							local cY = cN()
							bB.clearConnection("Mod01_MacroRec")
							bz.Mod01_MacroRec = bJ.InputBegan:Connect(function(cZ, c0)
								if not S.Hooks.MacroRecording or c0 or S.Unloaded then
									return
								end
								local c3 = cN()
								local c4 = c3 - cY
								cY = c3
								if c4 > 0.02 then
									_tin(
										S.Hooks.MacroRecordedActions,
										{ type = "wait", duration = _mf(c4 * 1000) / 1000 }
									)
								end
								if cZ.UserInputType == Enum.UserInputType.MouseButton1 then
									_tin(S.Hooks.MacroRecordedActions, { type = "leftclick" })
								elseif cZ.UserInputType == Enum.UserInputType.MouseButton2 then
									_tin(S.Hooks.MacroRecordedActions, { type = "rightclick" })
								elseif cZ.KeyCode ~= Enum.KeyCode.Unknown then
									_tin(
										S.Hooks.MacroRecordedActions,
										{ type = "key", keyCode = cZ.KeyCode.Name, hold = 0.05 }
									)
								end
							end)
							cP("Macro Recorder", "Recording inputs...", 3)
						end
						function cL.stopMacroRecording(cY)
							S.Hooks.MacroRecording = _F
							bB.clearConnection("Mod01_MacroRec")
							local cZ = #S.Hooks.MacroRecordedActions
							if type(cY) == "string" and #cY > 0 and cZ > 0 then
								cL.saveMacro(
									cY,
									{ name = cY, createdAt = os.time(), actions = S.Hooks.MacroRecordedActions }
								)
								cP("Macro Recorder", _sf("Saved '%s' (%d actions)", cY, cZ), 3)
							else
								cP("Macro Recorder", _sf("Stopped recording (%d actions)", cZ), 3)
							end
							return S.Hooks.MacroRecordedActions
						end
						local cY = cL.Maid.new()
						function cL.getOrCreateJudgementFolder(cZ)
							if _tf(cZ) ~= "Instance" then
								return nil
							end
							local c0 = "JudgementStrings" .. cZ.Name
							local c3 = cZ:FindFirstChild(c0)
							if c3 then
								return c3
							end
							local c4 = _iw("Folder")
							c4.Name = c0
							c4.Parent = cZ
							return c4
						end
						function cL.triggerJudgementTarget(cZ)
							local c0 = cR()
							if not c0 then
								return _F
							end
							local c3 = cZ and cR(cZ)
							if c3 and (c3.Position - c0.Position).Magnitude > 125 then
								cP("Judgement", "Target is over 125 studs away", 3)
								return _F
							end
							if cZ then
								cL.getOrCreateJudgementFolder(cZ)
							end
							bu.fallDamageBypassUntil = cN() + 0.6
							cM.fireFallDamage(205 + math.random() * 9, "judgement")
							_tkd(_tn(bu.JudgementDelay) or 0.08, function()
								if bu.JudgementTool then
									cM.fireFallDamage(205 + math.random() * 9, "judgementfall")
								end
							end)
							return _T
						end
						function cL.syncJudgementTool(cZ)
							cY:DoCleaning()
							if not cZ then
								return
							end
							local bp = bS and bS:FindFirstChildOfClass("Backpack")
							if not bp then
								return
							end
							local c0 = bp:FindFirstChild("Judgement")
							if c0 then
								c0:Destroy()
							end
							local c3 = _iw("Tool")
							c3.Name = "Judgement"
							c3.RequiresHandle = _F
							c3.CanBeDropped = _F
							c3.Parent = bp
							cY:Add(c3)
							cY:Connect(c3.Activated, function()
								if not bu.JudgementTool then
									return
								end
								local c4 = bB and bB.getClosestAimTarget and bB.getClosestAimTarget(260, _F, _F)
								local c5 = c4 and c4.Parent or nil
								cL.triggerJudgementTarget(c5)
							end)
						end
						function cL.pulseFlingVelocity(cZ)
							if not bu.Fling or not bu.BlatantMode then
								return _F
							end
							local c0 = cQ()
							if not c0 then
								return _F
							end
							local c3 = {}
							local c4 = _tn(cZ or bu.FlingSpeed) or 120
							for _, c5 in _ip(c0:GetDescendants()) do
								if c5:IsA("BasePart") then
									c3[c5] = c5.AssemblyLinearVelocity
									c5.AssemblyLinearVelocity = _vn(0, c4, 0)
								end
							end
							bH.RenderStepped:Wait()
							for c5, c6 in _pr(c3) do
								if c5 and c5.Parent then
									c5.AssemblyLinearVelocity = bu.Fling and c6 or _V3.zero
								end
							end
							return _T
						end
						local function cZ(c0)
							if type(c0) ~= "string" then
								return
							end
							local c3 = c0:match("^%s*(.-)%s*$")
							local c4 = _slw(c3)
							if bu.JudgementTool and c4:match("^%.?judgement") then
								local c5 = bB and bB.getClosestAimTarget and bB.getClosestAimTarget(260, _F, _F)
								cL.triggerJudgementTarget(c5 and c5.Parent or nil)
								return
							end
							if not bu.ChatCommands then
								return
							end
							if c4 == ".hop" or c4 == "/e hop" then
								if bB and bB.hopServer then
									bB.hopServer(bu.HopTo, _T)
								end
							elseif c4 == ".menu" or c4 == "/e menu" then
								cM.safeReturnToMenu(4)
							elseif c4 == ".rejoin" or c4 == "/e rejoin" then
								cM.joinPublicServer(game.JobId)
							elseif c4 == ".veil" or c4 == "/e veil" then
								cL.performBetterUnequip()
							elseif c4:sub(1, 7) == ".macro " then
								local c5 = c3:sub(8):match("^%s*(.-)%s*$")
								if #c5 > 0 then
									cL.playMacro(c5)
								end
							elseif c4:sub(1, 5) == ".join" then
								local c5 = c3:sub(6):match("^%s*(.-)%s*$")
								if #c5 > 0 then
									if c5:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then
										cM.joinPublicServer(c5)
									else
										cM.joinPrivateServer(c5)
									end
								end
							end
						end
						if bS and bS.Chatted then
							bB.clearConnection("Mod01_ChatCommands")
							bz.Mod01_ChatCommands = bS.Chatted:Connect(function(c0)
								if not S.Unloaded then
									cZ(c0)
								end
							end)
						end
						cL.handleChatCommand = cZ
						cL.judgementMaid = cY
					end
					do
						local cW = br and br.Options or {}
						local function cX(cY, cZ, c0)
							if cW[cZ] == nil and cY and type(cY.AddToggle) == "function" then
								return cY:AddToggle(cZ, c0)
							end
							return cW[cZ]
						end
						local function cY(cZ, c0, c3)
							if cW[c0] == nil and cZ and type(cZ.AddSlider) == "function" then
								return cZ:AddSlider(c0, c3)
							end
							return cW[c0]
						end
						local function cZ(c0, c3, c4)
							if cW[c3] == nil and c0 and type(c0.AddDropdown) == "function" then
								return c0:AddDropdown(c3, c4)
							end
							return cW[c3]
						end
						local function c0(c3, c4, c5)
							if cW[c4] == nil and c3 and type(c3.AddInput) == "function" then
								return c3:AddInput(c4, c5)
							end
							return cW[c4]
						end
						if cW.ObserveBlock and type(cW.ObserveBlock.OnChanged) == "function" then
							cW.ObserveBlock:OnChanged(function(v)
								bu.ObserveBlock = v
								if v then
									local c3 = cL.findIllusionist()
									if c3 then
										cP("Observe Block", c3.Name .. " is already Observing!", 3)
									end
								end
							end)
						end
						if cW.JudgementTool and type(cW.JudgementTool.OnChanged) == "function" then
							cW.JudgementTool:OnChanged(function(v)
								cL.syncJudgementTool(v)
							end)
						end
						if cW.AntiAFK and type(cW.AntiAFK.OnChanged) == "function" then
							cW.AntiAFK:OnChanged(function(v)
								cL.setAntiAFK(v)
							end)
						end
						if cW.BetterUnequip and type(cW.BetterUnequip.OnChanged) == "function" then
							cW.BetterUnequip:OnChanged(function(v)
								bu.BetterUnequip = v
								if v then
									cL.performBetterUnequip()
								end
							end)
						end
						if cW.CooldownIndicator and type(cW.CooldownIndicator.OnChanged) == "function" then
							cW.CooldownIndicator:OnChanged(function(v)
								bu.CooldownIndicator = v
								if not v then
									local pg = bS and bS:FindFirstChildOfClass("PlayerGui")
									local bg = pg and pg:FindFirstChild("BackpackGui")
									if bg then
										for _, d in _ip(bg:GetDescendants()) do
											if d.Name == "_ZeroCDShade" then
												d:Destroy()
											end
										end
									end
								end
							end)
						end
						if cW.ActiveMacros and type(cW.ActiveMacros.OnChanged) == "function" then
							cW.ActiveMacros:OnChanged(function(c3)
								bu.ActiveMacros = c3 or {}
								for c4, c5 in _pr(bu.ActiveMacros) do
									if c4 ~= "--" then
										if c5 then
											cL.playMacro(c4)
										else
											cL.stopMacro(c4)
										end
									end
								end
							end)
						end
						if bt and bt.Parry and type(bt.Parry.AddGroupbox) == "function" then
							local c3 = bt.Parry:AddGroupbox("Custom Blocks & Timing", "shield-check")
							cZ(c3, "ActiveCustomBlocks", {
								Text = "Custom Block Animations",
								Description = "Custom parry abilities to auto-block",
								Values = bA.ParryAbilities or {},
								Multi = _T,
								Default = bu.ActiveCustomBlocks or {},
								Callback = function(v)
									bu.ActiveCustomBlocks = v
								end,
							})
							cY(c3, "JudgementDelay", {
								Text = "Judgement Fall Delay",
								Min = 0.02,
								Max = 0.35,
								Default = bu.JudgementDelay or 0.08,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									bu.JudgementDelay = v
								end,
							})
							cX(c3, "AutoWeapon", {
								Text = "Auto Equip Weapon",
								Description = "Keeps your primary weapon equipped in combat",
								Default = bu.AutoWeapon or _F,
								Callback = function(v)
									bu.AutoWeapon = v
								end,
							})
						end
						if bt and bt.Safety and type(bt.Safety.AddGroupbox) == "function" then
							local c3 = bt.Safety:AddGroupbox("Anticheat, Alerts & FPS", "shield")
							local c4 = c3:AddLabel("Hooks: initializing | KeyHandler: pending")
							cY(c3, "CriticalDistance", {
								Text = "Critical Distance",
								Description = "Hops/aborts path if a player enters this range (0 = off)",
								Min = 0,
								Max = 500,
								Default = bu.CriticalDistance or 120,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									bu.CriticalDistance = v
								end,
							})
							cX(c3, "SafeServerAutoPlay", {
								Text = "Auto Play Menu",
								Description = "Automatically presses Play when sitting in StartMenu",
								Default = bu.SafeServerAutoPlay or _F,
								Callback = function(v)
									bu.SafeServerAutoPlay = v
								end,
							})
							cX(c3, "SafeServerJoinLeave", {
								Text = "Notify Join / Leave",
								Description = "Shows notifications when players join or leave",
								Default = bu.SafeServerJoinLeave or _F,
								Callback = function(v)
									bu.SafeServerJoinLeave = v
								end,
							})
							cX(c3, "SafeServerCustomFPS", {
								Text = "Safe Server FPS Cap",
								Description = "Caps FPS while Safe Server is active",
								Default = bu.SafeServerCustomFPS or _F,
								Callback = function(v)
									bu.SafeServerCustomFPS = v
									if cz then
										_pc(cz, (v and bu.SafeServer) and (bu.SafeServerFPS or 15) or 0)
									end
								end,
							})
							cY(c3, "SafeServerFPS", {
								Text = "Safe Server FPS",
								Min = 5,
								Max = 120,
								Default = bu.SafeServerFPS or 15,
								Decimals = 0,
								Callback = function(v)
									bu.SafeServerFPS = v
									if bu.SafeServer and bu.SafeServerCustomFPS and cz then
										_pc(cz, v)
									end
								end,
							})
							cX(c3, "IgnoreDanger", {
								Text = "Ignore Danger Check",
								Description = "Allows actions even while Danger tag is active",
								Default = bu.IgnoreDanger or _F,
								Callback = function(v)
									bu.IgnoreDanger = v
								end,
							})
							cX(c3, "ShowInArtifactStream", {
								Text = "Show In Artifact Stream",
								Default = bu.ShowInArtifactStream ~= _F,
								Callback = function(v)
									bu.ShowInArtifactStream = v
								end,
							})
							cX(c3, "AntiCheatWrapGuard", {
								Text = "Coroutine Anti-Tamper Guard",
								Description = "Guards coroutine.wrap inspection probes (requires hookfunction)",
								Default = bu.AntiCheatWrapGuard or _F,
								Callback = function(v)
									bu.AntiCheatWrapGuard = v
								end,
							})
							c3:AddButtonRow({
								Text = "Audit Executor",
								Func = function()
									local c5 = cL.auditEnvironment()
									cP(
										"Env Audit",
										_sf(
											"%s | Lock=%s | Hooked=%d | Warn=%d",
											c5.executor,
											_ts(c5.lockedMetatableOk),
											c5.hookedCount,
											#c5.warnings
										),
										5
									)
								end,
							}, {
								Text = "Scan KeyHandler",
								Func = function()
									local kh = cM.preloadKeyHandler(_T)
									local c5 = 0
									if kh then
										for _ in _pr(kh.cache) do
											c5 += 1
										end
									end
									cP("KeyHandler", _sf("World: %s | Remotes cached: %d", cM.getWorldLabel(), c5), 4)
								end,
							})
							c3:AddButtonRow({
								Text = "Clear AA / Mod Logs",
								Func = function()
									cL.AAGun.clear()
									table.clear(S.Hooks.BypassLogs)
									table.clear(S.Hooks.FlaggedMods)
									cP("Katalyst", "Cleared detection & hook logs", 3)
								end,
							}, {
								Text = "Refresh Status",
								Func = function()
									local c5 = cM.KeyHandler.ready and "ready" or "pending"
									local c6 = 0
									for _ in _pr(S.Hooks.FlaggedMods) do
										c6 += 1
									end
									c4:SetText(
										_sf(
											"Hooks: %s | KH: %s | Kicks blocked: %d | Mods: %d | AA Hits: %d",
											bu.HooksInstalled and "on" or "off",
											c5,
											S.Hooks.BlockedKickCount or 0,
											c6,
											cL.AAGun.count()
										)
									)
								end,
							})
							cL._SafetyStatusLabel = c4
						end
						if bt and bt.Server and type(bt.Server.AddGroupbox) == "function" then
							local c3 = bt.Server:AddGroupbox("Private Servers, Macros & Remotes", "terminal")
							local c4 = cU(cJ) or {}
							local function c5()
								return #c4 > 0 and c4 or { "--" }
							end
							local c6 = cZ(c3, "PSServerList", {
								Text = "Saved PS Codes",
								Values = c5(),
								Default = "--",
								Callback = function(v)
									bu.PSServerList = v
									if type(v) == "string" and v ~= "--" and cW.PSCode then
										cW.PSCode:SetValue(v)
									end
								end,
							})
							c3:AddButtonRow({
								Text = "Save PS Code",
								Func = function()
									local c7 = _ts(bu.PSCode or "")
									if #c7 > 0 and not _tfd(c4, c7) then
										_tin(c4, c7)
										cV(cJ, c4)
										if c6 and c6.SetValues then
											c6:SetValues(c5())
											c6:SetValue(c7)
										end
										cP("Private Server", "Saved PS code", 3)
									end
								end,
							}, {
								Text = "Remove PS Code",
								Color = "Danger",
								Func = function()
									local c7 = bu.PSServerList
									local c8 = c7 and _tfd(c4, c7)
									if c8 then
										_trm(c4, c8)
										cV(cJ, c4)
										if c6 and c6.SetValues then
											c6:SetValues(c5())
										end
										cP("Private Server", "Removed PS code", 3)
									end
								end,
							})
							c0(c3, "WebhookUsername", {
								Text = "Webhook Username",
								Default = bu.WebhookUsername or "Katalyst",
								Callback = function(v)
									bu.WebhookUsername = v
								end,
							})
							cX(c3, "ProgWebhook", {
								Text = "Progression Webhook",
								Default = bu.ProgWebhook or _F,
								Callback = function(v)
									bu.ProgWebhook = v
								end,
							})
							cX(c3, "ExecuteOnServerhop", {
								Text = "Queue Script on Hop",
								Description = "Re-queues KatalystHub across server hops (needs queue_on_teleport)",
								Default = bu.ExecuteOnServerhop or _F,
								Callback = function(v)
									bu.ExecuteOnServerhop = v
									if not v and cB then
										_pc(cB)
									end
								end,
							})
							cX(c3, "ChatCommands", {
								Text = "Chat Commands",
								Description = ".hop, .menu, .rejoin, .veil, .macro <name>, .join <code>",
								Default = bu.ChatCommands or _F,
								Callback = function(v)
									bu.ChatCommands = v
								end,
							})
							cX(c3, "RemoteTrafficLog", {
								Text = "Log Outbound Remotes",
								Description = "Records recent FireServer/InvokeServer calls locally",
								Default = bu.RemoteTrafficLog or _F,
								Callback = function(v)
									bu.RemoteTrafficLog = v
								end,
							})
							c3:AddButtonRow({
								Text = "Record Macro",
								Func = function()
									if S.Hooks.MacroRecording then
										cL.stopMacroRecording(bu.PathName)
									else
										cL.startMacroRecording()
									end
								end,
							}, {
								Text = "Stop All Macros",
								Color = "Danger",
								Func = function()
									cL.stopMacro(nil)
									cP("Macro", "Stopped all running macros", 3)
								end,
							})
							c3:AddButtonRow({
								Text = "Reinstall Hooks",
								Func = function()
									S.Hooks.Installed.Namecall = _F
									S.Hooks.Installed.NewIndex = _F
									S.Hooks.Installed.Functions = _F
									cL.installAllHooks()
									cP("Hooks", "Refreshed runtime hooks & KeyHandler", 3)
								end,
							}, {
								Text = "Dump Remote Log",
								Func = function()
									local c7 = #S.Hooks.RemoteTraffic
									for i = _mx(1, c7 - 15), c7 do
										local e = S.Hooks.RemoteTraffic[i]
										if e then
											warn(
												_sf(
													"[KatalystHub:Remote] [%s] %s:%s(%s)",
													e.at,
													e.name,
													e.method,
													e.args
												)
											)
										end
									end
									cP(
										"Remote Log",
										_sf("Printed latest of %d logged remote call(s) to console", c7),
										3
									)
								end,
							})
						end
						cL.refreshMacroLists()
					end
					do
						local cW = 0
						local cX = 0
						local cY = 0
						_tin(S.StepHooks, {
							name = "Mod01_SafetyAndDetections",
							fn = function(dt)
								cW += dt
								if cW < 0.5 then
									return
								end
								cW = 0
								if bu.SafeServerAutoPlay then
									cL.tryAutoPlayStartMenu()
								end
								if bu.SafeServer and b1 and (bu.SafeServerPing or 0) > 0 then
									local cZ, c0 = _pc(function()
										return b1.Network.ServerStatsItem["Data Ping"]:GetValue()
									end)
									if cZ and type(c0) == "number" and c0 > bu.SafeServerPing then
										S.Hooks.HighPingStreak = (S.Hooks.HighPingStreak or 0) + 1
										if S.Hooks.HighPingStreak >= 6 then
											S.Hooks.HighPingStreak = 0
											cO("Ping", _sf("Sustained high ping %.0fms > %dms", c0, bu.SafeServerPing))
											if bB and bB.hopServer then
												bB.hopServer(bu.HopTo, _T)
											end
										end
									else
										S.Hooks.HighPingStreak = 0
									end
								end
								if cL._SafetyStatusLabel then
									local cZ = 0
									for _ in _pr(S.Hooks.FlaggedMods) do
										cZ += 1
									end
									cL._SafetyStatusLabel:SetText(
										_sf(
											"Hooks: %s | KH: %s | Kicks: %d | Mods: %d | AA: %d",
											bu.HooksInstalled and "on" or "off",
											cM.KeyHandler.ready and "ready" or "idle",
											S.Hooks.BlockedKickCount or 0,
											cZ,
											cL.AAGun.count()
										)
									)
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod01_CharacterProtections",
							fn = function(dt)
								cX += dt
								if cX < 0.2 then
									return
								end
								cX = 0
								if cL.applyCharacterProtections then
									cL.applyCharacterProtections()
								end
								if bu.AutoWeapon and cQ() then
									local cZ = cQ()
									local c0 = cS(cZ)
									if c0 and c0.Health > 0 and not cZ:FindFirstChildOfClass("Tool") then
										local bp = bS and bS:FindFirstChildOfClass("Backpack")
										if bp then
											for _, c3 in _ip(bp:GetChildren()) do
												if c3:IsA("Tool") and not c3:FindFirstChild("Spell") then
													local c4 = _slw(c3.Name)
													if
														c4:find("sword")
														or c4:find("spear")
														or c4:find("dagger")
														or c4:find("caestus")
														or c4:find("fist")
													then
														c0:EquipTool(c3)
														break
													end
												end
											end
										end
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod01_CooldownAndMacros",
							fn = function(dt)
								cY += dt
								if cY < 0.25 then
									return
								end
								cY = 0
								if bu.CooldownIndicator and bS then
									local pg = bS:FindFirstChildOfClass("PlayerGui")
									local bg = pg and pg:FindFirstChild("BackpackGui")
									if bg then
										local cZ = bA.Cooldowns and bA.Cooldowns.skills or {}
										local c0 = bA.Cooldowns and bA.Cooldowns.spells or {}
										for _, c3 in _ip(bg:GetDescendants()) do
											if c3:IsA("TextButton") or c3:IsA("ImageButton") then
												local c4 = c3.Name
												local c5 = cZ[c4] or c0[c4]
												if c5 then
													local c6 = S.Hooks.CooldownTracker[c4]
													local c7 = c3:FindFirstChild("_ZeroCDShade")
													if c6 and cN() < c6 then
														if not c7 then
															c7 = _iw("Frame")
															c7.Name = "_ZeroCDShade"
															c7.BackgroundColor3 = _cr(15, 15, 20)
															c7.BackgroundTransparency = 0.45
															c7.BorderSizePixel = 0
															c7.ZIndex = c3.ZIndex + 2
															c7.Parent = c3
														end
														local c8 = _mc((c6 - cN()) / c5, 0, 1)
														c7.Size = _us(1, c8)
													elseif c7 then
														c7:Destroy()
													end
												end
											end
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							cL.stopMacro(nil)
							if S.Hooks.MacroRecording then
								cL.stopMacroRecording(nil)
							end
							if cL.judgementMaid then
								cL.judgementMaid:DoCleaning()
							end
							for _, cZ in _pr(cL.AAGun.watchedSounds) do
								_pc(function()
									cZ:Disconnect()
								end)
							end
							table.clear(cL.AAGun.watchedSounds)
							cL.setAntiAFK(_F)
							if cz then
								_pc(cz, 0)
							end
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bs = bq.Window
					local bt = bq.Tabs or {}
					local S = bq.S or {}
					local bu = bq.State or (S and S.State) or {}
					local bz = bq.Connections or (S and S.Connections) or {}
					local bA = bq.RogueData or {}
					local bB = bq.Helpers or {}
					local bC = bq.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local bD = bq.getFlag or function(bE, bF)
						if bu[bE] ~= nil then
							return bu[bE]
						end
						return bF
					end
					local bE = bq.Players or game:GetService("Players")
					local bF = bq.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bG = bq.RunService or game:GetService("RunService")
					local bH = bq.UserInputService or game:GetService("UserInputService")
					local bI = bq.CollectionService or game:GetService("CollectionService")
					local bJ = bq.SoundService or game:GetService("SoundService")
					local bK = bq.HttpService or game:GetService("HttpService")
					local bL = bq.VirtualInputManager
					local bM = bq.LocalPlayer or (bE and bE.LocalPlayer)
					local bN = nil
					local bO = nil
					local bP = nil
					_pc(function()
						bN = game:GetService("Debris")
					end)
					_pc(function()
						bO = game:GetService("Stats")
					end)
					_pc(function()
						bP = game:GetService("ContextActionService")
					end)
					local bQ = bq.CombatExt or {}
					bq.CombatExt = bQ
					do
						local bR = {
							AutoFeint = _F,
							FeintChance = 45,
							ParryMinIntervalMs = 110,
							AutoWeapon = _F,
							Autoclicker = _F,
							JudgementDelay = 0.08,
							AshiinCombat = _F,
							SnapFimbulvetr = _F,
							BetterManusDei = _F,
							AntiKnockback = _F,
							AutoGripNearby = _F,
							GripNearbyRange = 18,
							DamageIndicator = _F,
							DamageIndicatorMobs = _F,
							DamageIndicatorRange = 200,
							DamageIndicatorSize = 14,
							DamageIndicatorLight = _cr(255, 225, 110),
							DamageIndicatorHeavy = _cr(255, 75, 75),
							ClassSkillAuto = _F,
							SelectedClassSkill = "Action Surge",
							ManaText = _T,
							ManaOutline = _T,
							ActiveCustomBlocks = {},
						}
						for k, v in _pr(bR) do
							if bu[k] == nil then
								bu[k] = v
							end
						end
						bQ.Conns = bQ.Conns or {}
						bQ.PlayerConns = bQ.PlayerConns or {}
						bQ.ActiveParryTracks = bQ.ActiveParryTracks or {}
						bQ.OnCooldown = bQ.OnCooldown or {}
						bQ.CustomBlocks = bQ.CustomBlocks or {}
						bQ.BuilderDraft = bQ.BuilderDraft
							or {
								id = "",
								name = "Custom Parry",
								delay = 60,
								frame = 0,
								blockDuration = 0.28,
								useVim = _F,
								ignoreCooldown = _F,
								enabled = _T,
							}
						bQ.Runtime = bQ.Runtime
							or {
								LastParryAt = 0,
								LastParryClock = 0,
								LastFeintAt = 0,
								LastAutoclickAt = 0,
								LastAttackAt = 0,
								LastObserveBlockAt = 0,
								LastMisogiAt = 0,
								LastSnapTrainAt = 0,
								LastGripAt = 0,
								LastClassSkillAt = 0,
								SpearEscapeActive = _F,
								FimbulEscapeActive = _F,
								InputLocked = _F,
								EquippedSpellName = "",
								DamageTracker = {},
								ForwardVelocities = {},
								ManaOverlayGui = nil,
								JudgementToolObj = nil,
								TapHistory = {},
								ManaColorActive = {},
								VulnColorHistory = {},
							}
					end
					local function bR(bS, bT)
						if not bS then
							return bS
						end
						if bT then
							local bU = bQ.Conns[bT]
							if bU and type(bU.Disconnect) == "function" then
								_pc(bU.Disconnect, bU)
							end
							bQ.Conns[bT] = bS
						else
							_tin(bQ.Conns, bS)
						end
						return bS
					end
					local function bS(bT)
						if type(bT) ~= "table" then
							return
						end
						for k, v in _pr(bT) do
							if
								_tf(v) == "RBXScriptConnection" or (
									type(v) == "table" and type(v.Disconnect) == "function"
								)
							then
								_pc(function()
									v:Disconnect()
								end)
							elseif type(v) == "table" then
								bS(v)
							end
							bT[k] = nil
						end
					end
					local function bT(bU, bV, bW)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = bU or "Katalyst", Description = _ts(bV or ""), Time = bW or 3 }
							)
						end
					end
					local function bU()
						if type(bB.getCharacter) == "function" then
							return bB.getCharacter()
						end
						return bM and bM.Character or nil
					end
					local function bV(bW)
						local bX = bW or bU()
						return bX and bX:FindFirstChildOfClass("Humanoid") or nil
					end
					local function bW(bX)
						local bY = bX or bU()
						return bY and (bY:FindFirstChild("HumanoidRootPart") or bY.PrimaryPart) or nil
					end
					local function bX(bY)
						local bZ = bY or bM
						return bZ and bZ:FindFirstChildOfClass("Backpack") or nil
					end
					local function bY(bZ)
						if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
							return _F
						end
						if isfolder(bZ) then
							return _T
						end
						local b0 = string.split(bZ, "/")
						local b1 = ""
						for _, b2 in _ip(b0) do
							if b2 ~= "" then
								b1 = (b1 == "") and b2 or (b1 .. "/" .. b2)
								if not isfolder(b1) then
									_pc(makefolder, b1)
								end
							end
						end
						return isfolder(bZ)
					end
					do
						bA.ParryAnimations = bA.ParryAnimations or {}
						bA.ParryAbilities = bA.ParryAbilities or {}
						bA.Cooldowns = bA.Cooldowns or { skills = {}, spells = {}, special = {} }
						bA.Cooldowns.skills = bA.Cooldowns.skills or {}
						bA.Cooldowns.spells = bA.Cooldowns.spells or {}
						bA.Cooldowns.special = bA.Cooldowns.special or {}
						local function bZ(b0)
							local s = _ts(b0 or "")
							s = s:gsub("%%20", ""):gsub("%s+", "")
							local b1 = s:match("rbxassetid://(%d+)") or s:match("^(%d+)$")
							if b1 then
								return "rbxassetid://" .. b1, b1
							end
							return s, nil
						end
						bQ.normalizeAnimId = bZ
						local b0 = {
							["rbxassetid://73239144351142"] = {
								name = "Counter",
								weapon = "Counter",
								category = "Counter",
								delay = 0.02,
								hold = 0.25,
								isParryStance = _T,
							},
							["rbxassetid://2604492936"] = {
								name = "Sword M1 1",
								weapon = "Sword",
								category = "M1",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://2604509857"] = {
								name = "Sword M1 2",
								weapon = "Sword",
								category = "M1",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://2604512331"] = {
								name = "Sword M1 3",
								weapon = "Sword",
								category = "M1",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://2604513567"] = {
								name = "Sword M1 4",
								weapon = "Sword",
								category = "M1",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://2604515616"] = {
								name = "Heavy/Finisher",
								weapon = "Sword",
								category = "Heavy",
								delay = 0.14,
								hold = 0.34,
							},
							["rbxassetid://5196551436"] = {
								name = "Skill Startup 1",
								weapon = "Universal",
								category = "Skill",
								delay = 0.09,
								hold = 0.32,
							},
							["rbxassetid://5196577540"] = {
								name = "Skill Startup 2",
								weapon = "Universal",
								category = "Skill",
								delay = 0.09,
								hold = 0.32,
							},
							["rbxassetid://5196776695"] = {
								name = "Action Surge",
								weapon = "Sigil",
								category = "ClassSkill",
								delay = 0.10,
								hold = 0.32,
							},
							["rbxassetid://5196782997"] = {
								name = "Pommel Strike",
								weapon = "Sigil",
								category = "ClassSkill",
								delay = 0.10,
								hold = 0.32,
							},
							["rbxassetid://5196963069"] = {
								name = "Disarming Strike",
								weapon = "Sigil",
								category = "ClassSkill",
								delay = 0.11,
								hold = 0.32,
							},
							["rbxassetid://5196975152"] = {
								name = "Wing Soar",
								weapon = "Spear",
								category = "ClassSkill",
								delay = 0.11,
								hold = 0.32,
							},
							["rbxassetid://5197099782"] = {
								name = "Thunder Spear Crash",
								weapon = "Spear",
								category = "HeavySkill",
								delay = 0.12,
								hold = 0.34,
							},
							["rbxassetid://5197111525"] = {
								name = "Abyssal Scream",
								weapon = "Greatsword",
								category = "HeavySkill",
								delay = 0.12,
								hold = 0.34,
							},
							["rbxassetid://5204003946"] = {
								name = "Shadowrush",
								weapon = "Dagger",
								category = "DashSkill",
								delay = 0.07,
								hold = 0.30,
							},
							["rbxassetid://5204453430"] = {
								name = "Void Slicer",
								weapon = "Greatsword",
								category = "Overhead",
								delay = 0.13,
								hold = 0.34,
							},
							["rbxassetid://7216854028"] = {
								name = "Combo Strike 1",
								weapon = "Fist",
								category = "Combo",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://7216854161"] = {
								name = "Combo Strike 2",
								weapon = "Fist",
								category = "Combo",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2818022247"] = {
								name = "Rapier/Spear",
								weapon = "Rapier",
								category = "Thrust",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://15933589192"] = {
								name = "New Strike 1",
								weapon = "Universal",
								category = "Strike",
								delay = 0.06,
								hold = 0.30,
							},
							["rbxassetid://15975920249"] = {
								name = "New Strike 2",
								weapon = "Universal",
								category = "Strike",
								delay = 0.06,
								hold = 0.30,
							},
							["rbxassetid://131481965346967"] = {
								name = "SpecialSlash",
								weapon = "Solan",
								category = "SpecialCast",
								delay = 0.08,
								hold = 0.32,
							},
							["rbxassetid://2739347995"] = {
								name = "Slash Alt",
								weapon = "Sword",
								category = "Slash",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2916750659"] = {
								name = "Strike Alt",
								weapon = "Sword",
								category = "Strike",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://2960432568"] = {
								name = "Dagger/Fist",
								weapon = "Dagger",
								category = "Light",
								delay = 0.04,
								hold = 0.26,
							},
							["rbxassetid://2986649587"] = {
								name = "Spear Thrust",
								weapon = "Spear",
								category = "Thrust",
								delay = 0.07,
								hold = 0.30,
							},
							["rbxassetid://4027112893"] = {
								name = "Khei Skill 1",
								weapon = "Khei",
								category = "UberSkill",
								delay = 0.08,
								hold = 0.32,
							},
							["rbxassetid://4103271893"] = {
								name = "Khei Skill 2",
								weapon = "Khei",
								category = "UberSkill",
								delay = 0.09,
								hold = 0.32,
							},
							["rbxassetid://5985792885"] = {
								name = "Khei Skill 3",
								weapon = "Khei",
								category = "UberSkill",
								delay = 0.09,
								hold = 0.32,
							},
							["rbxassetid://6432593850"] = {
								name = "Spell Snap",
								weapon = "Tome",
								category = "Snap",
								delay = 0.06,
								hold = 0.30,
							},
							["rbxassetid://8047533775"] = {
								name = "Endgame Skill",
								weapon = "Uber",
								category = "UberSkill",
								delay = 0.08,
								hold = 0.32,
							},
							["rbxassetid://2560512359"] = {
								name = "MonkPunch",
								weapon = "Fist",
								category = "Brawler",
								delay = 0.04,
								hold = 0.26,
							},
							["rbxassetid://1327087642"] = {
								name = "Cast Release",
								weapon = "Tome",
								category = "Cast",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://1693890393"] = {
								name = "Sword Slash",
								weapon = "Sword",
								category = "Slash",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://242076158"] = {
								name = "Legacy Swing",
								weapon = "Sword",
								category = "M1",
								delay = 0.05,
								hold = 0.28,
							},
							["rbxassetid://11827591422"] = {
								name = "Dual Strike",
								weapon = "Dagger",
								category = "Combo",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2520762076"] = {
								name = "Ashiin M1 / Fist Variant",
								weapon = "Fist",
								category = "Ashiin",
								delay = 0.05,
								hold = 0.26,
							},
							["rbxassetid://2877143560"] = {
								name = "Ashiin Combo / Special",
								weapon = "Fist",
								category = "Ashiin",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2766925267"] = {
								name = "MonkPunch1",
								weapon = "Oni",
								category = "MonkPunch",
								delay = 0.04,
								hold = 0.26,
							},
							["rbxassetid://2766925214"] = {
								name = "MonkPunch2",
								weapon = "Oni",
								category = "MonkPunch",
								delay = 0.04,
								hold = 0.26,
							},
							["rbxassetid://2766925228"] = {
								name = "MonkPunch3",
								weapon = "Oni",
								category = "MonkPunch",
								delay = 0.04,
								hold = 0.26,
							},
							["rbxassetid://2766925304"] = {
								name = "MonkPunch4",
								weapon = "Oni",
								category = "MonkPunch",
								delay = 0.05,
								hold = 0.26,
							},
							["rbxassetid://2766925245"] = {
								name = "MonkPunch5",
								weapon = "Oni",
								category = "MonkPunch",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2766802752"] = {
								name = "Dagger Swing 1",
								weapon = "Dagger",
								category = "M1",
								delay = 0.04,
								hold = 0.25,
							},
							["rbxassetid://2766802713"] = {
								name = "Dagger Swing 2",
								weapon = "Dagger",
								category = "M1",
								delay = 0.04,
								hold = 0.25,
							},
							["rbxassetid://2766802766"] = {
								name = "Dagger Heavy",
								weapon = "Dagger",
								category = "Heavy",
								delay = 0.11,
								hold = 0.30,
							},
							["rbxassetid://2773353559"] = {
								name = "Spear Swing",
								weapon = "Spear",
								category = "M1",
								delay = 0.06,
								hold = 0.28,
							},
							["rbxassetid://2960178471"] = {
								name = "Dagger Throw",
								weapon = "Dagger",
								category = "Projectile",
								delay = 0.07,
								hold = 0.28,
							},
							["rbxassetid://3049345298"] = {
								name = "Axe Kick",
								weapon = "Oni",
								category = "ClassSkill",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://3049556532"] = {
								name = "Spin Kick",
								weapon = "Oni",
								category = "ClassSkill",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://3215371492"] = {
								name = "Rising Dragon",
								weapon = "Oni",
								category = "ClassSkill",
								delay = 0.06,
								hold = 0.30,
							},
							["rbxassetid://4117970107"] = {
								name = "Dragon Roar",
								weapon = "Dragon",
								category = "ClassSkill",
								delay = 0.09,
								hold = 0.32,
							},
							["rbxassetid://2889328423"] = {
								name = "Demon Flip",
								weapon = "Oni",
								category = "ClassSkill",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://2620905234"] = {
								name = "Heavy Punch",
								weapon = "Fist",
								category = "Heavy",
								delay = 0.12,
								hold = 0.32,
							},
							["rbxassetid://2575167210"] = {
								name = "Shoulder Bash",
								weapon = "Sigil",
								category = "ClassSkill",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://9858299042"] = {
								name = "Wrathful Leap",
								weapon = "AbyssWalker",
								category = "ClassSkill",
								delay = 0.10,
								hold = 0.32,
							},
							["rbxassetid://15583017412"] = {
								name = "Justice Spears",
								weapon = "Vanguard",
								category = "ClassSkill",
								delay = 0.08,
								hold = 0.30,
							},
							["rbxassetid://77406341502228"] = {
								name = "SolanBall",
								weapon = "Solan",
								category = "UberSkill",
								delay = 0.08,
								hold = 0.32,
							},
							["rbxassetid://110718109649132"] = {
								name = "SolansGate",
								weapon = "Solan",
								category = "UberSkill",
								delay = 0.10,
								hold = 0.34,
							},
							["rbxassetid://135210454467508"] = {
								name = "Flowing Counter",
								weapon = "Samurai",
								category = "Counter",
								delay = 0.03,
								hold = 0.26,
								isParryStance = _T,
							},
							["rbxassetid://78990214596147"] = {
								name = "Owl Slash",
								weapon = "Shinobi",
								category = "ClassSkill",
								delay = 0.07,
								hold = 0.30,
							},
							["rbxassetid://118090092039844"] = {
								name = "Triple Slash",
								weapon = "Solan",
								category = "ClassSkill",
								delay = 0.07,
								hold = 0.30,
							},
							["rbxassetid://130937394581985"] = {
								name = "Lightning Drop",
								weapon = "DragonSage",
								category = "ClassSkill",
								delay = 0.09,
								hold = 0.32,
							},
						}
						bQ.ParryAnimByDigits = bQ.ParryAnimByDigits or {}
						for b1, b2 in _pr(b0) do
							local b3, b4 = bZ(b1)
							local b5 = bA.ParryAnimations[b1] or bA.ParryAnimations[b3]
							if not b5 then
								local b6 = table.clone(b2)
								b6.id = b3
								bA.ParryAnimations[b3] = b6
								b5 = b6
							else
								for k, v in _pr(b2) do
									if b5[k] == nil then
										b5[k] = v
									end
								end
								b5.id = b5.id or b3
							end
							if b4 then
								bQ.ParryAnimByDigits[b4] = b5
							end
						end
						for b1, b2 in _pr(bA.ParryAnimations) do
							local _, b3 = bZ(b1)
							if b3 and not bQ.ParryAnimByDigits[b3] then
								bQ.ParryAnimByDigits[b3] = b2
							end
						end
						bQ.AshiinAnimIds = {
							M1_1 = "rbxassetid://2520762076",
							M1_2 = "rbxassetid://2877143560",
							Encoded_1 = "rbxassetid://%202520762076%20",
							Encoded_2 = "rbxassetid://%202877143560%20",
						}
						bQ.SoundIds = {
							AlertDefault = "rbxassetid://437475935",
							IllusionistAlert = "rbxassetid://2865227039",
							AAGun = "2452480039",
						}
						bQ.CastAnimIds = {
							["rbxassetid://1327087642"] = _T,
							["rbxassetid://6432593850"] = _T,
							["rbxassetid://131481965346967"] = _T,
						}
						local b1 = {
							"AIRSLASH",
							"Counter",
							"CounterSpell",
							"EarthSpear",
							"Energy Spear",
							"Flowing Counter",
							"GroundSpear",
							"Heavy Punch",
							"MonkPunch1",
							"MonkPunch2",
							"MonkPunch3",
							"MonkPunch4",
							"MonkPunch5",
							"New Verdien",
							"SolanBall",
							"SolansGate",
							"SpecialSlash",
							"Triple Slash",
							"Verdien",
						}
						local b2 = {}
						for _, ab in _ip(bA.ParryAbilities) do
							b2[ab] = _T
						end
						for _, ab in _ip(b1) do
							if not b2[ab] then
								b2[ab] = _T
								_tin(bA.ParryAbilities, ab)
							end
						end
						table.sort(bA.ParryAbilities)
						local b3 = {
							["Wing Soar"] = 15,
							["Thunder Spear Crash"] = 15,
							["Dragon Roar"] = 15,
							["Ensnaring Strikes"] = 21,
							["Heroic Volley"] = 15,
							["Justice Spears"] = 1,
							["Triple Strike"] = 15,
							["Serpent Strike"] = 15,
							["Great Cyclone"] = 10,
							["Void Slicer"] = 10,
							["Deflecting Spin"] = 17,
							["Spinning Soul"] = 15,
							["Wrathful Leap"] = 11,
							["Shoulder Bash"] = 15,
							["Abyssal Scream"] = 15,
							["Demon Flip"] = 10,
							["Rising Dragon"] = 15,
							["Augimas"] = 4,
							["Augimas 2"] = 6.5,
							["Rampage"] = 20,
							["Leg Breaker"] = 10,
							["Spin Kick"] = 10,
							["Axe Kick"] = 10,
							["Bomb Jump"] = 15,
							["Duelist Dash"] = 15,
							["Mana Grenade"] = 10,
							["Bullseye"] = 15,
							["Auto Reload"] = 20,
							["Needle's Eye"] = 10,
							["The Wraith"] = 2.5,
							["Elegant Slash"] = 10,
							["Sapphire Shard"] = 15,
							["Ruby Shard"] = 15,
							["Opal Shard"] = 15,
							["Bane"] = 40,
							["Grapple"] = 4,
							["Rising Cloud"] = 4,
							["Cruel Wind"] = 4,
							["Owl Slash"] = 10,
							["Shadowrush"] = 8,
							["Soul Siphon"] = 15,
							["Light Piercer"] = 8.5,
							["Tethering Lance"] = 1,
							["Deep Sacrifice"] = 15,
							["Void Spear"] = 15,
							["Leviathan Plunge"] = 80,
							["Impale"] = 15,
							["Chain Pull"] = 15,
							["Action Surge"] = 22,
							["Pommel Strike"] = 15,
							["Disarming Strike"] = 30,
							["Hyper Body"] = 120,
							["Rod of Narsa"] = 5,
							["Chain of Fate"] = 15,
							["Counter"] = 10,
							["Flowing Counter"] = 10,
							["CounterSpell"] = 10,
							["Dominus"] = 20,
							["Custos"] = 25,
							["Compress"] = 8,
							["Terra Rebus"] = 15,
							["Command Monsters"] = 2,
							["Shadow Fan"] = 10,
							["Ethereal Strike"] = 15,
							["Dagger Throw"] = 10,
							["Lethality"] = 30,
							["Triple Dagger Throw"] = 15,
							["Falling Darkness"] = 25,
							["Flash of Darkness"] = 15,
							["Lightning Drop"] = 6,
							["Lightning Elbow"] = 10,
							["Monastic Stance"] = 30,
							["Seismic Toss"] = 10,
							["Lightning Smite"] = 15,
							["Thundering Leap"] = 15,
							["Dark Eruption"] = 15,
							["Mirror"] = 10,
							["Soul Burst"] = 10,
							["Chase"] = 15,
							["Flock"] = 20,
							["Shift"] = 2.5,
							["Trinket Shift"] = 1,
							["Exhaust"] = 30,
							["Swiftfoot"] = 45,
							["Fury"] = 300,
							["Subzero Strike"] = 15,
							["Pickpocket"] = 10,
							["Agility"] = 40,
							["Stealth"] = 15,
							["SpecialSlash"] = 8,
							["Triple Slash"] = 12,
							["SolanBall"] = 15,
							["SolansGate"] = 25,
						}
						for k, v in _pr(b3) do
							if bA.Cooldowns.skills[k] == nil then
								bA.Cooldowns.skills[k] = v
							end
						end
						local b4 = {
							["Armis"] = 10,
							["Celeritas"] = 3,
							["Gate"] = 1,
							["Gelidus"] = 3,
							["Ignis"] = 10,
							["Nocere"] = 8,
							["Sagitta Sol"] = 3,
							["Shrieker"] = 10,
							["Snarvindur"] = 5,
							["Telorum"] = 4.5,
							["Tenebris"] = 10,
							["Trickstus"] = 3,
							["Velo"] = 1,
							["Viribus"] = 10,
							["Contrarium"] = 10,
							["Fimbulvetr"] = 20,
							["Hoppa"] = 5,
							["Manus Dei"] = 25,
							["Percutiens"] = 4,
							["Sraunus"] = 8,
							["Gourdus"] = 8,
							["Hystericus"] = 3,
							["Nosferatus"] = 12,
							["Trahere"] = 10,
							["Pondus"] = 8,
							["Mori"] = 15,
							["Howler"] = 25,
							["Intermissium"] = 12,
							["Ligans"] = 8,
							["Reditus"] = 10,
							["Custos"] = 15,
							["Globus"] = 12,
							["Dominus"] = 15,
							["Claritum"] = 6,
							["Verdien"] = 3,
							["Fons Vitae"] = 6.5,
							["Floresco"] = 3,
							["Perflora"] = 8,
							["Scrupus"] = 8,
						}
						for k, v in _pr(b4) do
							if bA.Cooldowns.spells[k] == nil then
								bA.Cooldowns.spells[k] = v
							end
						end
						bA.Cooldowns.special.Floresco = bA.Cooldowns.special.Floresco or 5
						bQ.SpellCosts = {
							["Armis"] = { cost = 35, castMin = 40, castMax = 80, snapMin = 80 },
							["Celeritas"] = { cost = 20, castMin = 30, castMax = 75, snapMin = 75 },
							["Contrarium"] = { cost = 45, castMin = 50, castMax = 85, snapMin = 85 },
							["Fimbulvetr"] = { cost = 60, castMin = 65, castMax = 95, snapMin = 95 },
							["Gelidus"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Hoppa"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Hystericus"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Ignis"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Manus Dei"] = { cost = 75, castMin = 75, castMax = 98, snapMin = 98 },
							["Nocere"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Percutiens"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Sagitta Sol"] = { cost = 20, castMin = 30, castMax = 75, snapMin = 75 },
							["Scrupus"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Snarvindur"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Sraunus"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Telorum"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Tenebris"] = { cost = 35, castMin = 45, castMax = 85, snapMin = 85 },
							["Trahere"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Trickstus"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Velo"] = { cost = 15, castMin = 25, castMax = 70, snapMin = 70 },
							["Viribus"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Gate"] = { cost = 60, castMin = 60, castMax = 90, snapMin = 90 },
							["Verdien"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Floresco"] = { cost = 30, castMin = 40, castMax = 80, snapMin = 80 },
							["Perflora"] = { cost = 35, castMin = 45, castMax = 85, snapMin = 85 },
							["Fons Vitae"] = { cost = 35, castMin = 45, castMax = 85, snapMin = 85 },
							["Dominus"] = { cost = 40, castMin = 50, castMax = 85, snapMin = 85 },
							["Custos"] = { cost = 40, castMin = 50, castMax = 85, snapMin = 85 },
							["Globus"] = { cost = 45, castMin = 55, castMax = 88, snapMin = 88 },
							["Claritum"] = { cost = 25, castMin = 35, castMax = 75, snapMin = 75 },
							["Secare"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Mori"] = { cost = 50, castMin = 60, castMax = 90, snapMin = 90 },
							["Howler"] = { cost = 45, castMin = 55, castMax = 88, snapMin = 88 },
							["Shrieker"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Intermissium"] = { cost = 40, castMin = 50, castMax = 85, snapMin = 85 },
							["Ligans"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Reditus"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Gourdus"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
							["Nosferatus"] = { cost = 40, castMin = 50, castMax = 85, snapMin = 85 },
							["Pondus"] = { cost = 35, castMin = 45, castMax = 80, snapMin = 80 },
						}
						bu.spellCost = bu.spellCost or bQ.SpellCosts
					end
					do
						function bQ.getPingMs()
							if bO then
								local ok, bZ = _pc(function()
									local b0 = bO:FindFirstChild("PerformanceStats")
									local b1 = b0 and b0:FindFirstChild("Ping")
									if b1 and type(b1.GetValue) == "function" then
										return b1:GetValue()
									end
									return nil
								end)
								if ok and type(bZ) == "number" and bZ > 0 then
									return bZ
								end
							end
							if bM and type(bM.GetNetworkPing) == "function" then
								local ok, bZ = _pc(bM.GetNetworkPing, bM)
								if ok and type(bZ) == "number" then
									return bZ * 1000
								end
							end
							return 0
						end
						function bQ.isParryUnfocusedBlocked()
							if not bD("ParryDisableWhenUnfocused", _T) then
								return _F
							end
							if bH and bH:GetFocusedTextBox() ~= nil then
								return _T
							end
							if type(bB.isWindowFocused) == "function" then
								return not bB.isWindowFocused()
							end
							return _F
						end
						function bQ.isInParryCone(bZ)
							if bD("ParryIgnoreVisibility", _F) then
								return _T
							end
							local b0 = workspace.CurrentCamera
							local b1 = bW()
							if not b0 or not b1 or not bZ then
								return _F
							end
							local _, b2 = b0:WorldToScreenPoint(bZ.Position)
							if not b2 then
								return _F
							end
							local b3 = bZ.Position - b1.Position
							if b3.Magnitude <= 0.05 then
								return _T
							end
							local b4 = b1.CFrame.LookVector:Dot(b3.Unit)
							local b5 = _tn(bD("ParryFovAngle", 140)) or 140
							if b4 <= math.cos(_mr(b5 / 2)) then
								return _F
							end
							local b6 = _RP.new()
							b6.FilterType = Enum.RaycastFilterType.Exclude
							local b7 = {}
							local b8 = bU()
							if b8 then
								_tin(b7, b8)
							end
							if bZ.Parent then
								_tin(b7, bZ.Parent)
							end
							b6.FilterDescendantsInstances = b7
							local b9 = workspace:Raycast(b0.CFrame.Position, bZ.Position - b0.CFrame.Position, b6)
							return b9 == nil
						end
						bQ.InvisibleAllowedClasses = bQ.InvisibleAllowedClasses
							or {
								["Whisperer"] = _T,
								["Faceless One"] = _T,
								["Shinobi"] = _T,
								["Illusionist"] = _T,
								["Observing"] = _T,
							}
						function bQ.isTargetCombatValid(bZ, b0, b1)
							if not bZ or bZ == bU() then
								return _F
							end
							local b2 = bZ:FindFirstChild("Head")
							if not b2 then
								return _F
							end
							if b2:IsA("BasePart") and b2.Transparency == 1 then
								if not bQ.InvisibleAllowedClasses[b0] then
									return _F
								end
							end
							if bZ:FindFirstChild("SpellBlocking") and not b1 then
								return _F
							end
							for _, b3 in _ip(bA.ParryBlockers or {}) do
								if b3 ~= "SpellBlocking" and bZ:FindFirstChild(b3) then
									return _F
								end
							end
							if b2:FindFirstChild("Bone") ~= nil then
								return _F
							end
							local b3 = workspace:FindFirstChild("Live")
							if not b3 then
								return _F
							end
							return b3:FindFirstChild(bZ.Name) ~= nil
						end
						function bQ.waitTimingStep(bZ, b0)
							local b1 = _tn(bZ and bZ.frame) or 0
							if b1 > 0 and b0 then
								local b2 = b1 / 100
								local b3 = 0
								while b3 < 2.5 and not S.Unloaded do
									local b4 = _tn(b0.Length) or 0
									local b5 = _tn(b0.TimePosition) or 0
									if b4 > 0 and (b5 / b4) >= b2 then
										return _T
									end
									if not b0.IsPlaying then
										return _F
									end
									_tkw()
									b3 += 0.03
								end
								return _T
							end
							local b2 = _tn(bZ and bZ.delay) or 0
							if bD("ParryCustomDelay", _F) then
								b2 = _tn(bD("ParryCustomDelayMs", 45)) or b2
							end
							local b3 = b2 / 1000
							if bD("ParryPingAdjust", _T) then
								b3 = _mx(0, b3 - (bQ.getPingMs() / 1000) * 0.5)
							end
							if b3 > 0 then
								_tkw(b3)
							end
							return _T
						end
						function bQ.getSidestepPosition(bZ, b0)
							local b1 = bW()
							if not b1 or not bZ then
								return nil
							end
							local b2 = _vn(b1.Position.X - bZ.X, 0, b1.Position.Z - bZ.Z)
							if b2.Magnitude < 0.05 then
								b2 = _vn(1, 0, 0)
							end
							local b3 = _vn(-b2.Unit.Z, 0, b2.Unit.X)
							return b1.Position + b3 * (b0 or 12)
						end
						function bQ.getBehindTargetPosition(bZ, b0)
							if not bZ then
								return nil
							end
							local b1 = _vn(bZ.CFrame.LookVector.X, 0, bZ.CFrame.LookVector.Z)
							if b1.Magnitude < 0.01 then
								b1 = _vn(0, 0, -1)
							else
								b1 = b1.Unit
							end
							return bZ.Position - b1 * (b0 or 3.5)
						end
						function bQ.stepBehindTarget(bZ, b0, b1, b2)
							if not bZ or not b0 or not b1 then
								return
							end
							local b3 = bQ.getBehindTargetPosition(b1, b2 or 1.1)
							if not b3 then
								return
							end
							local b4 = _vn(b3.X, b0.Position.Y, b3.Z)
							if (b0.Position - b4).Magnitude > 0.35 then
								bZ:MoveTo(b4)
							else
								b0.CFrame = _CF.lookAt(b0.Position, _vn(b1.Position.X, b0.Position.Y, b1.Position.Z))
							end
						end
					end
					do
						local bZ = "KatalystHub/RogueLineage/autoblocks"
						local b0 = {}
						function b0.ensureDir()
							return bY(bZ)
						end
						function b0.refreshDropdown()
							local b1 = {}
							for b2 in _pr(bQ.CustomBlocks) do
								_tin(b1, b2)
							end
							table.sort(b1)
							local b2 = br and br.Options
							if b2 and b2.ActiveCustomBlocks and type(b2.ActiveCustomBlocks.SetValues) == "function" then
								_pc(b2.ActiveCustomBlocks.SetValues, b2.ActiveCustomBlocks, b1)
							end
							if bQ.BuilderCallbacks and type(bQ.BuilderCallbacks.SetSavedBlocks) == "function" then
								_pc(bQ.BuilderCallbacks.SetSavedBlocks, bQ.BuilderCallbacks, b1)
							end
							return b1
						end
						function b0.loadAll()
							table.clear(bQ.CustomBlocks)
							b0.ensureDir()
							if
								type(listfiles) ~= "function"
								or type(isfile) ~= "function"
								or type(readfile) ~= "function"
								or not bK
							then
								return b0.refreshDropdown()
							end
							local b1, b2 = _pc(listfiles, bZ)
							if b1 and type(b2) == "table" then
								for _, b3 in _ip(b2) do
									local b4 = _ts(b3):match("([^/\\]+)%.json$")
									if b4 and isfile(_ts(b3)) then
										local b5, b6 = _pc(readfile, _ts(b3))
										if b5 and type(b6) == "string" then
											local b7, b8 = _pc(bK.JSONDecode, bK, b6)
											if b7 and type(b8) == "table" and b8.id then
												b8.name = b8.name or b4
												bQ.CustomBlocks[b4] = b8
											end
										end
									end
								end
							end
							return b0.refreshDropdown()
						end
						function b0.save(b1, b2)
							local b3 = _ts(b1 or ""):match("^%s*(.-)%s*$")
							if b3 == "" then
								bT("Auto Block Builder", "Enter a block name first", 3)
								return _F
							end
							if type(b2) ~= "table" or not b2.id or _ts(b2.id) == "" then
								bT("Auto Block Builder", "Animation ID is required", 3)
								return _F
							end
							local b4 = bQ.normalizeAnimId(b2.id)
							local b5 = {
								id = b4,
								name = b3,
								delay = _tn(b2.delay) or 60,
								frame = _tn(b2.frame) or 0,
								blockDuration = _tn(b2.blockDuration) or 0.28,
								useVim = b2.useVim == _T,
								ignoreCooldown = b2.ignoreCooldown == _T,
								enabled = b2.enabled ~= _F,
							}
							bQ.CustomBlocks[b3] = b5
							b0.ensureDir()
							if type(writefile) == "function" and bK then
								local b6, b7 = _pc(bK.JSONEncode, bK, b5)
								if b6 and type(b7) == "string" then
									_pc(writefile, bZ .. "/" .. b3 .. ".json", b7)
								end
							end
							b0.refreshDropdown()
							bT("Auto Block Builder", "Saved block: " .. b3, 3)
							return _T
						end
						function b0.rename(b1, b2)
							local b3 = _ts(b2 or ""):match("^%s*(.-)%s*$")
							if b3 == "" then
								bT("Auto Block Builder", "Enter a block name first", 3)
								return _F
							end
							local b4 = bQ.CustomBlocks[b1]
							if not b4 then
								return _F
							end
							bQ.CustomBlocks[b1] = nil
							if type(delfile) == "function" then
								_pc(delfile, bZ .. "/" .. _ts(b1) .. ".json")
							end
							b4.name = b3
							b0.save(b3, b4)
							bT("Auto Block Builder", "Renamed block to: " .. b3, 3)
							return _T
						end
						function b0.delete(b1)
							if not b1 or b1 == "" then
								return _F
							end
							bQ.CustomBlocks[b1] = nil
							if type(delfile) == "function" then
								_pc(delfile, bZ .. "/" .. _ts(b1) .. ".json")
							end
							b0.refreshDropdown()
							bT("Auto Block Builder", "Deleted block: " .. _ts(b1), 3)
							return _T
						end
						function b0.findMatch(b1)
							if not bD("EnableCustomBlocks", _F) then
								return nil
							end
							local b2 = bQ.normalizeAnimId(b1)
							local b3 = bD("ActiveCustomBlocks", {})
							if type(b3) ~= "table" then
								b3 = {}
							end
							for b4, b5 in _pr(bQ.CustomBlocks) do
								if b3[b4] == _T and b5.enabled ~= _F then
									if bQ.normalizeAnimId(b5.id) == b2 then
										return b5
									end
								end
							end
							return nil
						end
						bQ.CustomBlockManager = b0
						bC("CustomBlocks.Load", b0.loadAll)
					end
					do
						local bZ = {}
						function bZ.debugLog(b0, ...)
							if not bD("ParryDebug", _F) then
								return
							end
							local ok, b1 = _pc(string.format, _ts(b0), ...)
							warn("[KatalystHub:Parry] " .. (ok and b1 or _ts(b0)))
						end
						function bZ.hasParryCool(b0)
							local b1 = b0 or bU()
							if not b1 then
								return _F
							end
							if b1:FindFirstChild("ParryCool") or (tick() < (bu.ParryCoolUntil or 0)) then
								return _T
							end
							return _F
						end
						function bZ.hasNoDash(b0)
							local b1 = b0 or bU()
							return b1 ~= nil and b1:FindFirstChild("NoDash") ~= nil
						end
						function bZ.hasManaBlock(b0)
							local b1 = b0 or bU()
							if not b1 then
								return _F
							end
							return b1:FindFirstChild("SpellBlocking") ~= nil or b1:FindFirstChild("ManaStop") ~= nil
						end
						function bZ.canParryNow()
							local b0 = bU()
							if not b0 then
								return _F, "no character"
							end
							for _, b in _ip(bA.ParryBlockers or {}) do
								if b0:FindFirstChild(b) then
									return _F, b .. " is up"
								end
							end
							if bI then
								if bI:HasTag(b0, "Knocked") then
									return _F, "Knocked"
								end
								if bI:HasTag(b0, "Unconscious") then
									return _F, "Unconscious"
								end
							end
							return _T, nil
						end
						function bZ.isPlayingParryAnim(b0, b1)
							if not b0 then
								return _F
							end
							local b2 = bV(b0)
							local b3 = b2 and b2:FindFirstChildOfClass("Animator")
							if not b3 or type(b3.GetPlayingAnimationTracks) ~= "function" then
								return _F
							end
							local ok, b4 = _pc(b3.GetPlayingAnimationTracks, b3)
							if not ok or type(b4) ~= "table" then
								return _F
							end
							for _, tr in _ip(b4) do
								local b5 = tr.Animation and _ts(tr.Animation.AnimationId or "") or ""
								local b6 = bQ.normalizeAnimId(b5)
								if b6 == "rbxassetid://73239144351142" or b6 == "rbxassetid://135210454467508" then
									return _T
								end
								if b1 and b6 == bQ.normalizeAnimId(b1) then
									return _T
								end
							end
							return _F
						end
						function bZ.lockParryInputs(b0)
							if not bP or bQ.Runtime.InputLocked then
								return
							end
							bQ.Runtime.InputLocked = _T
							_pc(function()
								bP:BindAction(
									"SentinelParryKeys",
									function()
										return Enum.ContextActionResult.Sink
									end,
									_F,
									Enum.KeyCode.W,
									Enum.KeyCode.A,
									Enum.KeyCode.S,
									Enum.KeyCode.D,
									Enum.KeyCode.Q,
									Enum.KeyCode.F
								)
								if b0 then
									bP:BindAction("SentinelParryMouse", function()
										return Enum.ContextActionResult.Sink
									end, _F, Enum.UserInputType.MouseButton1, Enum.UserInputType.MouseButton2)
								end
							end)
						end
						function bZ.unlockParryInputs()
							if not bP or not bQ.Runtime.InputLocked then
								return
							end
							bQ.Runtime.InputLocked = _F
							_pc(bP.UnbindAction, bP, "SentinelParryKeys")
							_pc(bP.UnbindAction, bP, "SentinelParryMouse")
						end
						function bZ.tryExecuteCounter()
							local b0, b1 = bZ.canParryNow()
							if not b0 then
								bZ.debugLog("counter unavailable, %s", _ts(b1))
								return _F
							end
							local b2 = bU()
							local b3 = bV(b2)
							local bp = bX()
							if not b2 or not b3 then
								bZ.debugLog("counter unavailable, no character")
								return _F
							end
							local b4 = { "Counter", "Flowing Counter", "CounterSpell" }
							local b5 = nil
							for _, b6 in _ip(b4) do
								b5 = b2:FindFirstChild(b6)
								if b5 then
									break
								end
							end
							if not b5 and bp then
								for _, b6 in _ip(b4) do
									local b7 = bp:FindFirstChild(b6)
									if b7 and b7:IsA("Tool") then
										b3:EquipTool(b7)
										_tkw(0.03)
										b5 = b2:FindFirstChild(b6)
										break
									end
								end
							end
							if not b5 then
								bZ.debugLog("counter unavailable, the tool is not on us")
								return _F
							end
							bQ.Runtime.LastCounterAt = os.clock()
							if type(bB.fireCharRemote) == "function" then
								local b6 = { math.random(1, 10), _tn("0." .. _ts(math.random(100000, 999999))) }
								bB.fireCharRemote("RightClick", b6)
							end
							_pc(function()
								if b5:IsA("Tool") then
									b5:Activate()
								end
							end)
							return _T
						end
						function bZ.executeBlockWithMode(b0, b1, b2, b3, b4)
							if not b3 and bZ.hasParryCool() then
								return _F
							end
							local b5 = _mc(_tn(b0) or 0.28, 0.08, 1.2)
							local b6 = b1 and "vim" or (b2 and "semiblatant" or "default")
							bu.ParryCoolUntil = tick() + 0.35
							bQ.Runtime.LastParryAt = tick()
							bQ.Runtime.LastParryClock = os.clock()
							if type(bB.executeBlock) == "function" then
								bB.executeBlock(b6, b5)
							elseif type(bB.sendKeyTap) == "function" then
								bB.sendKeyTap(Enum.KeyCode.F, b5)
							end
							bZ.debugLog("[blocking] %s mode=%s hold=%.2fs", _ts(b4 or "Block"), b6, b5)
							return _T
						end
						function bZ.tryAutoFeint(b0)
							if not bD("AutoFeint", _F) then
								return _F
							end
							local b1 = tick()
							if b1 - (bQ.Runtime.LastFeintAt or 0) < 0.45 then
								return _F
							end
							local b2 = bU()
							if not b2 then
								return _F
							end
							local b3 = b2:FindFirstChild("LightAttack")
								or b2:FindFirstChild("HeavyAttack")
								or b2:FindFirstChild("ActiveSwing")
							if not b3 then
								return _F
							end
							if b0 and not bZ.isPlayingParryAnim(b0) then
								return _F
							end
							local b4 = _tn(bD("FeintChance", 45)) or 45
							if math.random(1, 100) > b4 then
								return _F
							end
							bQ.Runtime.LastFeintAt = b1
							if type(bB.fireCharRemote) == "function" then
								bB.fireCharRemote("RightClick", { math.random(1, 10), math.random() })
							end
							if bL and type(bL.SendMouseButtonEvent) == "function" then
								bC("FeintM2", function()
									bL:SendMouseButtonEvent(0, 0, 1, _T, game, 0)
									_tkw(0.03)
									bL:SendMouseButtonEvent(0, 0, 1, _F, game, 0)
								end)
							end
							bZ.debugLog("Feinted swing against %s", _ts(b0 and b0.Name or "target"))
							return _T
						end
						function bZ.processEnemyAnimation(b0, b1, b2)
							if S.Unloaded or not (bD("AutoParry", _F) or bD("AutoPerfectBlock", _F)) then
								return
							end
							if not b2 or not b2.Animation or not b1 then
								return
							end
							if bZ.isParryUnfocusedBlocked() then
								return
							end
							if bD("IgnoreFriendly", _T) and type(bB.isAlly) == "function" and bB.isAlly(b0) then
								return
							end
							local b3 = bU()
							local b4 = bW(b3)
							local b5 = bW(b1)
							if not b3 or not b4 or not b5 then
								return
							end
							local b6 = (b5.Position - b4.Position).Magnitude
							if b6 > 22 then
								return
							end
							if not bQ.isInParryCone(b5) then
								return
							end
							local b7 = _ts(b2.Animation.AnimationId or "")
							local b8, b9 = bQ.normalizeAnimId(b7)
							local b_ = bQ.CustomBlockManager and bQ.CustomBlockManager.findMatch(b8) or nil
							local cc = bA.ParryAnimations[b8]
								or bA.ParryAnimations[b7]
								or (b9 and bQ.ParryAnimByDigits[b9])
							if b_ then
								cc = {
									name = b_.name or "custom block",
									delay = (_tn(b_.delay) or 60) / 1000,
									frame = _tn(b_.frame) or 0,
									hold = _tn(b_.blockDuration) or 0.28,
									useVim = b_.useVim == _T,
									ignoreCooldown = b_.ignoreCooldown == _T,
								}
							elseif not cc then
								if not bD("AutoPerfectBlock", _F) then
									return
								end
								cc = { name = "Generic Swing", delay = 0.05, hold = 0.28 }
							end
							if cc.isParryStance then
								bZ.tryAutoFeint(b1)
								return
							end
							local ce = _ts(cc.name or "Attack")
							local cg = b0 and b0.Name or b1.Name
							local ci = bD("ParryAbilities", {})
							if type(ci) == "table" and next(ci) ~= nil and not b_ then
								if ci[ce] == _F then
									return
								end
							end
							local cj = bD("ParrySemiBlatantBlock", _F)
							if not cc.ignoreCooldown and bZ.hasParryCool(b3) then
								bZ.debugLog("%s from %s skipped, ParryCool is up", ce, cg)
								return
							end
							if bZ.hasManaBlock(b3) then
								bZ.debugLog("%s from %s skipped, a mana block is already up", ce, cg)
								return
							end
							if bZ.hasNoDash(b3) and not cj then
								bZ.debugLog("%s from %s skipped, NoDash is up and semi blatant block is off", ce, cg)
								return
							end
							local ck = (os.clock() - (bQ.Runtime.LastParryClock or 0)) * 1000
							local cl = _tn(bD("ParryMinIntervalMs", 110)) or 110
							if ck < cl then
								bZ.debugLog("%s from %s skipped, only %.0fms since the last parry", ce, cg, ck)
								return
							end
							local cn, _ = bZ.canParryNow()
							if not cn then
								return
							end
							local co = os.clock()
							_tks(function()
								local cq = (_tn(cc.delay) or 0.05) * 1000
								local cr = bQ.waitTimingStep({ frame = cc.frame or 0, delay = cq }, b2)
								if not cr or S.Unloaded then
									return
								end
								if not (bD("AutoParry", _F) or bD("AutoPerfectBlock", _F)) then
									return
								end
								if not cc.ignoreCooldown and bZ.hasParryCool() then
									bZ.debugLog("%s from %s dropped mid wait, ParryCool came up", ce, cg)
									return
								end
								local cs = bW()
								local ct = bW(b1)
								if not cs or not ct or (ct.Position - cs.Position).Magnitude > 22 then
									bZ.debugLog("%s dropped, it is not us being slashed", ce)
									return
								end
								local cu = bD("AutoCounter", {})
								local cv = type(cu) == "table" and cu[ce] == _T
								if cv then
									if bZ.tryExecuteCounter() then
										bZ.debugLog("%s from %s countered instead of blocked", ce, cg)
										return
									end
									bZ.debugLog("%s from %s could not be countered, blocking instead", ce, cg)
								end
								local cw = (os.clock() - co) * 1000
								local cx = _tn(cc.hold) or 0.28
								bZ.debugLog(
									"%s from %s, blocking %.0fms after a %.0fms wait (%s%s)",
									ce,
									cg,
									cx * 1000,
									cw,
									cj and "semi-blatant" or "normal",
									b_ and ", custom" or ""
								)
								bZ.executeBlockWithMode(cx, cc.useVim == _T, cj, cc.ignoreCooldown == _T, ce)
							end)
						end
						function bZ.attachCharacterWatchers(b0, b1)
							if not b1 or S.Unloaded then
								return
							end
							local b2 = b0 and ("char_" .. _ts(b0.UserId)) or ("npc_" .. _ts(b1:GetDebugId()))
							bS(bQ.PlayerConns[b2])
							bQ.PlayerConns[b2] = {}
							local b3 = bQ.PlayerConns[b2]
							local function b4(b5)
								if not b5 then
									return
								end
								local b6 = b5:FindFirstChildOfClass("Animator") or b5:WaitForChild("Animator", 4)
								if b6 and b6.AnimationPlayed then
									b3.anim = b6.AnimationPlayed:Connect(function(b7)
										bC("Parry.Anim", bZ.processEnemyAnimation, b0, b1, b7)
									end)
								end
							end
							local b5 = b1:FindFirstChildOfClass("Humanoid")
							if b5 then
								b4(b5)
							else
								b3.humAdd = b1.ChildAdded:Connect(function(ch)
									if ch:IsA("Humanoid") then
										b4(ch)
									end
								end)
							end
							local function b6(b7)
								if S.Unloaded or not b7:IsA("Sound") then
									return
								end
								if not (bD("AutoParry", _F) or bD("AutoPerfectBlock", _F)) then
									return
								end
								local b8 = _ts(b7.SoundId or "")
								if b8:find("2865227039", 1, _T) and bD("ObserveBlock", _F) then
									bZ.executeBlockWithMode(
										0.32,
										_F,
										bD("ParrySemiBlatantBlock", _F),
										_F,
										"[OBSERVE BLOCK]"
									)
								end
							end
							for _, d in _ip(b1:GetDescendants()) do
								if d:IsA("Sound") then
									b6(d)
								end
							end
							b3.soundAdd = b1.DescendantAdded:Connect(b6)
						end
						function bZ.bindPlayerParry(b0)
							if not b0 or b0 == bM then
								return
							end
							local b1 = "cadd_" .. _ts(b0.UserId)
							if bQ.PlayerConns[b1] then
								return
							end
							bQ.PlayerConns[b1] = b0.CharacterAdded:Connect(function(b2)
								task.defer(bZ.attachCharacterWatchers, b0, b2)
							end)
							if b0.Character then
								_tks(bZ.attachCharacterWatchers, b0, b0.Character)
							end
						end
						function bZ.onThrownThreat(b0)
							if S.Unloaded or not b0 then
								return
							end
							local nm = b0.Name
							if nm == "Laser" or nm:find("Fimbulvetr", 1, _T) or nm:find("Manus", 1, _T) then
								if
									not bQ.Runtime.FimbulEscapeActive and (
										bD("AutoParry", _F) or bD("AutoPerfectBlock", _F)
									)
								then
									local b1 = bW()
									local b2 = b0:IsA("BasePart") and b0.Position
										or (b0:IsA("Model") and b0:GetPivot().Position)
									if b1 and b2 and (b2 - b1.Position).Magnitude <= 65 then
										if not bZ.hasParryCool() and not bZ.hasManaBlock() then
											bZ.executeBlockWithMode(
												0.35,
												_F,
												bD("ParrySemiBlatantBlock", _F),
												_F,
												"Fimbulvetr/Manus Dei"
											)
										end
									end
								end
							elseif
								nm == "JusticeSpear"
								or nm:find("Justice", 1, _T)
								or nm:find("GroundSpear", 1, _T)
								or nm:find("EarthSpear", 1, _T)
							then
								if
									not bQ.Runtime.SpearEscapeActive and (
										bD("AutoParry", _F) or bD("AutoPerfectBlock", _F)
									)
								then
									local b1 = bW()
									local b2 = b0:IsA("BasePart") and b0.Position
										or (b0:IsA("Model") and b0:GetPivot().Position)
									if b1 and b2 then
										local b3 = (b2 - b1.Position).Magnitude
										if b3 <= 55 then
											bZ.debugLog("Justice Spear incoming (%.0f studs)", b3)
											bZ.executeBlockWithMode(
												0.34,
												_F,
												bD("ParrySemiBlatantBlock", _F),
												_F,
												"Justice Spears"
											)
										end
									end
								end
							elseif nm:find("Viribus", 1, _T) then
								local b1 = b0:IsA("BasePart") and b0.Position
									or (b0:IsA("Model") and b0:GetPivot().Position)
								local b2 = bW()
								if b2 and b1 then
									if (b1 - b2.Position).Magnitude <= 32 then
										if not bQ.isInParryCone({ Position = b1 }) then
											bZ.debugLog("Viribus dropped, the crater is outside the parry cone")
											return
										end
										bZ.executeBlockWithMode(
											0.32,
											_F,
											bD("ParrySemiBlatantBlock", _F),
											_F,
											"Viribus"
										)
									end
								end
							elseif nm == "SolanBall" or nm == "SolansGate" then
								local b1 = bW()
								local b2 = b0:IsA("BasePart") and b0.Position
									or (b0:IsA("Model") and b0:GetPivot().Position)
								if b1 and b2 and (b2 - b1.Position).Magnitude <= 45 then
									bZ.executeBlockWithMode(0.32, _F, bD("ParrySemiBlatantBlock", _F), _F, nm)
								end
							end
						end
						function bZ.stepObserveBlock()
							if not bD("ObserveBlock", _F) then
								return
							end
							local b0 = tick()
							if b0 - (bQ.Runtime.LastObserveBlockAt or 0) < 0.75 then
								return
							end
							local b1 = bW()
							if not b1 or not bE then
								return
							end
							for _, b2 in _ip(bE:GetPlayers()) do
								if b2 ~= bM and b2.Character then
									if
										not (
											bD("IgnoreFriendly", _T)
											and type(bB.isAlly) == "function"
											and bB.isAlly(b2)
										)
									then
										local b3 = b2.Character:FindFirstChild("Observing")
											or (
												b2:FindFirstChildOfClass("Backpack")
												and b2:FindFirstChildOfClass("Backpack"):FindFirstChild("Observing")
											)
										if b3 then
											local b4 = bW(b2.Character)
											if b4 and (b4.Position - b1.Position).Magnitude <= 140 then
												bQ.Runtime.LastObserveBlockAt = b0
												bZ.executeBlockWithMode(
													0.3,
													_F,
													bD("ParrySemiBlatantBlock", _F),
													_F,
													"[OBSERVE BLOCK]"
												)
												break
											end
										end
									end
								end
							end
						end
						bQ.ParryEngine = bZ
					end
					do
						local bZ = {}
						bZ.ClassSignatures = {
							["Dark Sigil Knight"] = { "Dark Sigil Helmet", "Dark Flame", "Hyper Body", "Disarming Strike" },
							["Sigil Knight"] = {
								"Action Surge",
								"Pommel Strike",
								"Flame Charge",
								"Thunder Charge",
								"Ice Charge",
							},
							["Oni"] = { "Demon Flip", "Rising Dragon", "Axe Kick", "Spin Kick", "Leg Breaker" },
							["Shinobi"] = { "Grapple", "Owl Slash", "OwlSlash", "Owlslash", "Bane" },
							["Faceless One"] = {
								"Shadow Fan",
								"Ethereal Strike",
								"Lethality",
								"Triple Dagger Throw",
								"Chain of Fate",
							},
							["Deep Knight"] = {
								"Deep Sacrifice",
								"Leviathan Plunge",
								"Impale",
								"Chain Pull",
								"Tethering Lance",
							},
							["Dragon Sage"] = {
								"Dragon Roar",
								"Lightning Drop",
								"Lightning Elbow",
								"Monastic Stance",
								"Seismic Toss",
								"Lightning Smite",
								"Thundering Leap",
							},
							["Dragon Slayer"] = {
								"Wing Soar",
								"Thunder Spear Crash",
								"Dragon Awakening",
								"Dragon Resurrection",
							},
							["Whisperer"] = {
								"Bullseye",
								"Needle's Eye",
								"Bomb Jump",
								"Duelist Dash",
								"Mana Grenade",
								"Heroic Volley",
							},
							["Druid"] = { "Verdien", "New Verdien", "Floresco", "Perflora", "Fons Vitae" },
							["Necromancer"] = { "Command Monsters", "Compress", "Secare", "Mori", "Tenebris" },
							["Illusionist"] = {
								"Observe",
								"Observing",
								"MindMage",
								"Hystericus",
								"Trickstus",
								"Dominus",
								"Custos",
								"Intermissum",
							},
							["Abyss Walker"] = {
								"Abyssal Scream",
								"Abyssbypass",
								"Dark Eruption",
								"Flash of Darkness",
								"Falling Darkness",
								"Void Slicer",
								"Void Spear",
								"Wrathful Leap",
							},
							["Vanguard"] = {
								"Justice Spears",
								"GroundSpear",
								"EarthSpear",
								"Energy Spear",
								"Deflecting Spin",
								"Spinning Soul",
								"Shoulder Bash",
								"Rampage",
							},
							["Lapidarist"] = {
								"Sapphire Shard",
								"Ruby Shard",
								"Opal Shard",
								"Elegant Slash",
								"The Wraith",
								"Soul Burst",
								"Soul Siphon",
								"Rod of Narsa",
								"Augimas",
							},
							["Solan"] = {
								"SolanBall",
								"SolansGate",
								"SpecialSlash",
								"Triple Slash",
								"Triple Strike",
								"Serpent Strike",
								"Ensnaring Strikes",
							},
							["Mage"] = {
								"WiseCasting",
								"ScholarsBoon",
								"MageField",
								"Snap Fimbulvetr",
								"Fimbulvetr",
								"Manus Dei",
							},
						}
						bZ.ClassPriority = {
							"Dark Sigil Knight",
							"Sigil Knight",
							"Oni",
							"Shinobi",
							"Faceless One",
							"Deep Knight",
							"Dragon Sage",
							"Dragon Slayer",
							"Whisperer",
							"Druid",
							"Necromancer",
							"Illusionist",
							"Abyss Walker",
							"Vanguard",
							"Lapidarist",
							"Solan",
							"Mage",
						}
						function bZ.collectPlayerTools(b0)
							local b1 = {}
							if not b0 then
								return b1
							end
							local b2 = { b0:FindFirstChildOfClass("Backpack"), b0.Character }
							for _, b3 in _ip(b2) do
								if b3 then
									for _, b4 in _ip(b3:GetChildren()) do
										if b4:IsA("Tool") or b4:IsA("Folder") then
											b1[b4.Name] = _T
										end
									end
								end
							end
							return b1
						end
						function bZ.hasUltraMarkers(b0)
							local b1 = b0 and b0.Character
							if not b1 then
								return _F
							end
							return b1:FindFirstChild("ManaAbilities") ~= nil and b1:FindFirstChild("Ultra") ~= nil
						end
						function bZ.detectClass(b0)
							local b1 = b0 or bM
							if not b1 then
								return "Freshie"
							end
							local b2 = bZ.collectPlayerTools(b1)
							for _, b3 in _ip(bZ.ClassPriority) do
								local b4 = bZ.ClassSignatures[b3]
								if b4 then
									for _, b5 in _ip(b4) do
										if b2[b5] then
											return b3
										end
									end
								end
							end
							if bZ.hasUltraMarkers(b1) then
								return "Ultra Class"
							end
							if b2["Observe"] or b2["Observing"] then
								return "Observing"
							end
							return "Freshie"
						end
						function bZ.getSpecSkills(b0)
							local b1 = bZ.collectPlayerTools(b0 or bM)
							local b2 = {}
							for b3 in _pr(b1) do
								if bA.Cooldowns.skills[b3] ~= nil then
									_tin(b2, b3)
								end
							end
							table.sort(b2)
							return b2
						end
						function bZ.findTool(b0)
							if not b0 or b0 == "" or not bM then
								return nil
							end
							local b1 = _slw(_ts(b0))
							local b2 = { bX(bM), bU() }
							for _, b3 in _ip(b2) do
								if b3 then
									for _, b4 in _ip(b3:GetChildren()) do
										if b4:IsA("Tool") and _slw(b4.Name) == b1 then
											return b4
										end
									end
								end
							end
							return nil
						end
						function bZ.equipAndActivate(b0)
							local b1 = bU()
							local b2 = bV(b1)
							if not b1 or not b2 or not b0 then
								return _F
							end
							local bp = bX(bM)
							b2:UnequipTools()
							if bp and b0.Parent == bp then
								b2:EquipTool(b0)
							end
							if not b1:FindFirstChild(b0.Name) then
								local b3 = os.clock() + 0.6
								while os.clock() < b3 and not b1:FindFirstChild(b0.Name) and not S.Unloaded do
									_tkw(0.02)
								end
							end
							_tkw(0.025)
							local b3 = b1:FindFirstChild(b0.Name)
							if b3 and b3:IsA("Tool") then
								_pc(b3.Activate, b3)
								return _T
							end
							return _F
						end
						function bZ.castSkill(b0, b1)
							b1 = b1 or {}
							local b2 = bU()
							if not b2 then
								return _F, "no character"
							end
							if b0 == "Verdien" or b0 == "New Verdien" then
								local b3 = bZ.detectClass(bM)
								if b3 ~= "Druid" and not b1.force then
									return _F, b2.Name .. " has Verdien but is not a druid"
								end
							end
							local b3 = bQ.OnCooldown[b0]
							if b3 and os.clock() < b3 and not b1.ignoreCooldown then
								return _F, _sf("%.1fs left on the cooldown", b3 - os.clock())
							end
							local b4 = bZ.findTool(b0)
							if not b4 then
								return _F, "tool not found: " .. _ts(b0)
							end
							local ok = bZ.equipAndActivate(b4)
							if not ok then
								return _F, "failed to activate"
							end
							if b1.rightClick and type(bB.fireCharRemote) == "function" then
								bB.fireCharRemote("RightClick", { math.random(1, 10), math.random() })
							elseif b1.leftClick and type(bB.fireCharRemote) == "function" then
								bB.fireCharRemote("LeftClick", _F)
								_tkd(0.06, function()
									bB.fireCharRemote("LeftClickRelease", _F)
								end)
							end
							local b5 = bA.Cooldowns.skills[b0] or bA.Cooldowns.spells[b0]
							if type(b5) == "number" and b5 > 0 then
								bQ.OnCooldown[b0] = os.clock() + b5
							end
							return _T, nil
						end
						bZ.ClassRoutines = {
							Sigil = function()
								return bZ.castSkill("Action Surge")
									or bZ.castSkill("Pommel Strike")
									or bZ.castSkill("Disarming Strike")
							end,
							Oni = function()
								local b0 = bU()
								if b0 and b0:FindFirstChild("LandedShoryuExcept") then
									return bZ.castSkill("Rising Dragon", { rightClick = _T })
								end
								return bZ.castSkill("Demon Flip")
									or bZ.castSkill("Axe Kick")
									or bZ.castSkill("Spin Kick")
									or bZ.castSkill("Leg Breaker")
							end,
							Shinobi = function()
								return bZ.castSkill("Owl Slash")
									or bZ.castSkill("Shadowrush")
									or bZ.castSkill("Dagger Throw")
							end,
							Faceless = function()
								return bZ.castSkill("Shadow Fan")
									or bZ.castSkill("Ethereal Strike")
									or bZ.castSkill("Lethality")
									or bZ.castSkill("Triple Dagger Throw")
									or bZ.castSkill("Chain of Fate")
							end,
							DeepKnight = function()
								return bZ.castSkill("Impale")
									or bZ.castSkill("Chain Pull")
									or bZ.castSkill("Deep Sacrifice")
									or bZ.castSkill("Light Piercer")
							end,
							DragonSage = function()
								return bZ.castSkill("Lightning Drop")
									or bZ.castSkill("Lightning Elbow")
									or bZ.castSkill("Seismic Toss")
									or bZ.castSkill("Dragon Roar")
									or bZ.castSkill("Lightning Smite")
									or bZ.castSkill("Thundering Leap")
							end,
							Whisperer = function()
								return bZ.castSkill("Needle's Eye")
									or bZ.castSkill("Mana Grenade")
									or bZ.castSkill("Bullseye")
									or bZ.castSkill("Heroic Volley")
							end,
							Druid = function()
								return bZ.castSkill("Perflora")
									or bZ.castSkill("Floresco")
									or bZ.castSkill("Fons Vitae")
									or bZ.castSkill("Verdien")
							end,
							Necro = function()
								return bZ.castSkill("Command Monsters")
									or bZ.castSkill("Compress")
									or bZ.castSkill("Secare")
									or bZ.castSkill("Tenebris")
							end,
							Illusionist = function()
								return bZ.castSkill("Hystericus")
									or bZ.castSkill("Trickstus")
									or bZ.castSkill("Dominus")
									or bZ.castSkill("Mirror")
							end,
							Mage = function()
								return bZ.castSkill("Snarvindur")
									or bZ.castSkill("Telorum")
									or bZ.castSkill("Ignis")
									or bZ.castSkill("Gelidus")
							end,
							AbyssWalker = function()
								return bZ.castSkill("Abyssal Scream")
									or bZ.castSkill("Void Slicer")
									or bZ.castSkill("Wrathful Leap")
									or bZ.castSkill("Great Cyclone")
									or bZ.castSkill("Dark Eruption")
							end,
							Vanguard = function()
								return bZ.castSkill("Justice Spears")
									or bZ.castSkill("Shoulder Bash")
									or bZ.castSkill("Deflecting Spin")
									or bZ.castSkill("Spinning Soul")
							end,
							Lapidarist = function()
								return bZ.castSkill("Elegant Slash")
									or bZ.castSkill("Ruby Shard")
									or bZ.castSkill("Sapphire Shard")
									or bZ.castSkill("Opal Shard")
									or bZ.castSkill("Rod of Narsa")
							end,
							Solan = function()
								return bZ.castSkill("SpecialSlash")
									or bZ.castSkill("Triple Slash")
									or bZ.castSkill("SolanBall")
									or bZ.castSkill("SolansGate")
							end,
						}
						function bZ.applyAshiinSwap(b0)
							if not bD("AshiinCombat", _F) or not b0 then
								return
							end
							local b1 = bV(b0)
							local b2 = b1 and b1:FindFirstChildOfClass("Animator")
							if not b2 then
								return
							end
							bR(
								b2.AnimationPlayed:Connect(function(b3)
									if not bD("AshiinCombat", _F) or S.Unloaded then
										return
									end
									local b4 = b3.Animation and _ts(b3.Animation.AnimationId or "") or ""
									local b5 = bQ.normalizeAnimId(b4)
									if
										b5 == "rbxassetid://2560512359"
										or b5 == "rbxassetid://2766925267"
										or b5 == "rbxassetid://2766925214"
									then
										local b6 = _iw("Animation")
										b6.AnimationId = (b5 == "rbxassetid://2766925214") and bQ.AshiinAnimIds.M1_2
											or bQ.AshiinAnimIds.M1_1
										local b7, b8 = _pc(b2.LoadAnimation, b2, b6)
										if b7 and b8 then
											_pc(b3.Stop, b3, 0)
											_pc(b8.Play, b8, 0.05, 1, 1.1)
										end
										b6:Destroy()
									end
								end),
								"AshiinSwap"
							)
						end
						function bZ.hookLocalClassWatchers(b0)
							if not b0 or S.Unloaded then
								return
							end
							bZ.applyAshiinSwap(b0)
							bR(
								b0.ChildAdded:Connect(function(b1)
									if S.Unloaded then
										return
									end
									if b1.Name == "LandedShoryuExcept" and bD("AutoMisogi", _F) then
										local b2 = os.clock()
										if b2 - (bQ.Runtime.LastMisogiAt or 0) < 0.25 then
											return
										end
										bQ.Runtime.LastMisogiAt = b2
										_tkw(0.02)
										local b3 = bV(b0)
										local bp = bX(bM)
										local rd = bp and bp:FindFirstChild("Rising Dragon")
										if b3 and rd and rd:IsA("Tool") then
											b3:EquipTool(rd)
											_tks(function()
												if type(bB.fireCharRemote) == "function" then
													bB.fireCharRemote(
														"RightClick",
														{ math.random(1, 10), math.random() }
													)
												end
											end)
										end
									elseif b1.Name == "Confused" and bD("NoHystericus", _F) then
										task.defer(function()
											if b1 and b1.Parent then
												_pc(b1.Destroy, b1)
											end
										end)
									elseif b1:IsA("Tool") and bQ.SpellCosts[b1.Name] then
										bQ.Runtime.EquippedSpellName = b1.Name
										bR(
											b1.AncestryChanged:Connect(function(_, b2)
												if b2 ~= b0 then
													if bQ.Runtime.EquippedSpellName == b1.Name then
														bQ.Runtime.EquippedSpellName = ""
													end
												end
											end),
											"SpellMoved"
										)
									end
								end),
								"LocalClassChild"
							)
						end
						bQ.ClassSystem = bZ
					end
					do
						local bZ = {}
						local b0 = "KatalystHub/RogueLineage/bin/runecast.json"
						local b1 = { idle = _cr(35, 35, 42), spell = _cr(165, 55, 85), meleeShown = _cr(195, 115, 45) }
						function bZ.loadRuneCast()
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not bK then
								return {}
							end
							if not isfile(b0) then
								return {}
							end
							local ok, b2 = _pc(readfile, b0)
							if ok and type(b2) == "string" then
								local b3, b4 = _pc(bK.JSONDecode, bK, b2)
								if b3 and type(b4) == "table" then
									local b5 = bM and _ts(bM.UserId) or "0"
									local b6 = b4[b5]
									if type(b6) == "table" then
										if b6.enabled ~= nil then
											bu.RuneCastGuard = b6.enabled == _T
										end
										if type(b6.cast) == "table" then
											bu.RuneCastCast = b6.cast
										end
										if type(b6.snap) == "table" then
											bu.RuneCastSnap = b6.snap
										end
									end
									return b4
								end
							end
							return {}
						end
						function bZ.saveRuneCast()
							bY("KatalystHub/RogueLineage/bin")
							if type(writefile) ~= "function" or not bK then
								return _F
							end
							local b2 = bZ.loadRuneCast()
							local b3 = bM and _ts(bM.UserId) or "0"
							b2[b3] = {
								enabled = bD("RuneCastGuard", _F),
								cast = bD("RuneCastCast", {}),
								snap = bD("RuneCastSnap", {}),
							}
							local b4, b5 = _pc(bK.JSONEncode, bK, b2)
							if b4 and type(b5) == "string" then
								return _pc(writefile, b0, b5)
							end
							return _F
						end
						function bZ.shouldBlockZeroManaCast(b2)
							if not bD("RuneCastGuard", _F) then
								return _F
							end
							local b3 = _ts(b2 or "")
							local b4 = b3:match("RightClick") ~= nil
							if not b4 and not b3:match("LeftClick") then
								return _F
							end
							local b5 = bU()
							local b6 = b5 and b5:FindFirstChild("Mana")
							if not b6 or b6.Value ~= 0 then
								return _F
							end
							local b7 = b4 and bD("RuneCastSnap", {}) or bD("RuneCastCast", {})
							if type(b7) ~= "table" then
								b7 = {}
							end
							for _, b8 in _ip(b5:GetChildren()) do
								if
									b8:FindFirstChild("Spell")
									or b8:FindFirstChild("GodSpell")
									or b8:FindFirstChild("SkillSpell")
								then
									if b7[b8.Name] ~= _T then
										return _T
									end
								end
							end
							return _F
						end
						function bZ.getHeldSpellTool()
							local b2 = bU()
							if not b2 then
								return nil
							end
							for _, b3 in _ip(b2:GetChildren()) do
								if b3:IsA("Tool") then
									if
										b3:FindFirstChild("Spell")
										or b3:FindFirstChild("GodSpell")
										or b3:FindFirstChild("SkillSpell")
										or bQ.SpellCosts[b3.Name]
									then
										bQ.Runtime.EquippedSpellName = b3.Name
										return b3
									end
								end
							end
							return nil
						end
						function bZ.onLocalAnimationPlayed(b2)
							if not b2 or not b2.Animation then
								return
							end
							local b3 = bQ.normalizeAnimId(b2.Animation.AnimationId)
							if not bQ.CastAnimIds[b3] then
								return
							end
							local b4 = bQ.Runtime.EquippedSpellName
							if b4 == "" then
								local b5 = bZ.getHeldSpellTool()
								b4 = b5 and b5.Name or ""
							end
							if b4 == "" then
								return
							end
							local cd = bA.Cooldowns.spells[b4]
							if type(cd) == "number" and cd > 0 then
								bQ.OnCooldown[b4] = os.clock() + cd
							end
							local b5 = bA.Cooldowns.special[b4]
							if type(b5) == "number" and b5 > 0 then
								bQ.OnCooldown[b4 .. ":special"] = os.clock() + b5
							end
						end
						function bZ.clearAllCooldowns()
							table.clear(bQ.OnCooldown)
							bQ.Runtime.EquippedSpellName = ""
							bZ.updateCooldownOverlay(_F)
						end
						function bZ.forEachHotbarSlot(fn)
							local b2 = bM and bM:FindFirstChildOfClass("PlayerGui")
							local b3 = b2 and b2:FindFirstChild("BackpackGui")
							if not b3 then
								return
							end
							local b4 = b3:FindFirstChild("MainFrame")
							local b5 = b3:FindFirstChild("BackpackFrame")
							local b6 = b5 and b5:FindFirstChild("ScrollingFrame")
							local b7 = { b4, b6, b3 }
							for _, b8 in _ip(b7) do
								if b8 then
									for _, b9 in _ip(b8:GetChildren()) do
										if
											b9:IsA("GuiObject")
											and #b9.Name > 1
											and b9:FindFirstChild("Slot")
											and b9:FindFirstChild("Overlay")
										then
											fn(b9)
										end
									end
								end
							end
						end
						function bZ.updateCooldownOverlay(b2)
							local b3 = b2
							if b3 == nil then
								b3 = bD("CooldownIndicator", _F)
							end
							local b4 = os.clock()
							bZ.forEachHotbarSlot(function(b5)
								local b6 = b5:FindFirstChild("SpellFrame")
								local b7 = b5:FindFirstChild("MeleeFrame")
								local b8 = b5:FindFirstChild("Overlay")
								local b9 = b5:FindFirstChild("ToolName") or b5:FindFirstChild("TextLabel")
								local b_ = b9 and b9:IsA("TextLabel") and b9.Text or b5.Name
								local cc = bQ.OnCooldown[b_]
								local ce = b3 and cc ~= nil and b4 < cc
								if not b3 then
									if b6 and b6:IsA("GuiObject") then
										b6.Visible = _F
									end
									if b7 and b7:IsA("GuiObject") then
										b7.Visible = _F
									end
									if b8 and b8:IsA("ImageLabel") then
										b8.ImageColor3 = b1.idle
									end
								elseif ce then
									local cg = bQ.SpellCosts[b_] ~= nil or bA.Cooldowns.spells[b_] ~= nil
									if b6 and b6:IsA("GuiObject") then
										b6.Visible = cg
									end
									if b7 and b7:IsA("GuiObject") then
										b7.Visible = not cg
									end
									if b8 and b8:IsA("ImageLabel") then
										b8.ImageColor3 = cg and b1.spell or b1.meleeShown
									end
								else
									if b6 and b6:IsA("GuiObject") then
										b6.Visible = _F
									end
									if b7 and b7:IsA("GuiObject") then
										b7.Visible = _F
									end
									if b8 and b8:IsA("ImageLabel") then
										b8.ImageColor3 = b1.idle
									end
								end
							end)
						end
						function bZ.castSpellAtOptimalMana(b2, b3)
							local b4 = bQ.SpellCosts[b2] or { cost = 30, castMin = 35, castMax = 80, snapMin = 80 }
							local b5 = bU()
							local b6 = b5 and b5:FindFirstChild("Mana")
							local b7 = b6 and _tn(b6.Value) or 0
							local b8 = bQ.ClassSystem.findTool(b2)
							if not b8 then
								return _F, "spell tool not found"
							end
							local b9 = bV(b5)
							if b9 and b8.Parent ~= b5 then
								b9:EquipTool(b8)
								_tkw(0.04)
							end
							local b_ = b3 and b4.snapMin or b4.castMin
							if b7 < b_ then
								bQ.ManaEngine.chargeUntil(b_, 3.5)
							end
							if b3 or (b2 == "Fimbulvetr" and bD("SnapFimbulvetr", _F)) then
								if type(bB.fireCharRemote) == "function" then
									bB.fireCharRemote("RightClick", { math.random(1, 10), math.random() })
								end
							else
								if type(bB.fireCharRemote) == "function" then
									bB.fireCharRemote("LeftClick", _F)
									_tkd(0.06, function()
										bB.fireCharRemote("LeftClickRelease", _F)
									end)
								end
							end
							local cd = bA.Cooldowns.spells[b2]
							if type(cd) == "number" and cd > 0 then
								bQ.OnCooldown[b2] = os.clock() + cd
							end
							return _T, nil
						end
						function bZ.stepManaOverlay()
							local b2 = bD("ManaOverlay", _F)
							local b3 = bQ.Runtime.ManaOverlayGui
							if not b2 then
								if b3 and b3.Parent then
									b3.Enabled = _F
								end
								return
							end
							local b4 = bM and bM:FindFirstChildOfClass("PlayerGui")
							if not b4 then
								return
							end
							if not b3 or not b3.Parent then
								b3 = _iw("ScreenGui")
								b3.Name = "_ZeroManaOverlay"
								b3.ResetOnSpawn = _F
								b3.IgnoreGuiInset = _T
								local b5 = _iw("TextLabel")
								b5.Name = "ManaText"
								b5.Size = _uo(220, 26)
								b5.Position = _un(0.5, -110, 0.86, 0)
								b5.BackgroundColor3 = _cr(16, 16, 20)
								b5.BackgroundTransparency = 0.25
								b5.BorderSizePixel = 0
								b5.Font = Enum.Font.GothamBold
								b5.TextSize = 13
								b5.TextColor3 = _cr(120, 220, 255)
								b5.TextStrokeTransparency = 0.4
								b5.Parent = b3
								local b6 = _iw("UIStroke")
								b6.Name = "ManaOutline"
								b6.Thickness = 1.2
								b6.Color = _cr(0, 175, 255)
								b6.Parent = b5
								b3.Parent = b4
								bQ.Runtime.ManaOverlayGui = b3
							end
							b3.Enabled = _T
							local b5 = b3:FindFirstChild("ManaText")
							if b5 and b5:IsA("TextLabel") then
								local b6 = bU()
								local b7 = b6 and b6:FindFirstChild("Mana")
								local b8 = b7 and _tn(b7.Value) or 0
								local b9 = bZ.getHeldSpellTool()
								local b_ = b9 and bQ.SpellCosts[b9.Name]
								if b_ then
									b5.Text = _sf(
										"Mana: %.0f%% | %s [%d-%d%% / Snap %d%%]",
										b8,
										b9.Name,
										b_.castMin,
										b_.castMax,
										b_.snapMin
									)
								else
									b5.Text = _sf("Mana: %.0f%%", b8)
								end
							end
						end
						bQ.SpellSystem = bZ
						bC("RuneCast.Load", bZ.loadRuneCast)
					end
					do
						local bZ = {}
						function bZ.hasCanClimb()
							local b0 = bU()
							local b1 = b0 and b0:FindFirstChild("ManaAbilities")
							return b1 ~= nil and b1:FindFirstChild("CanClimb") ~= nil
						end
						function bZ.hasManaDash()
							local b0 = bU()
							local b1 = b0 and b0:FindFirstChild("ManaAbilities")
							return b1 ~= nil and b1:FindFirstChild("ManaDash") ~= nil
						end
						function bZ.available()
							local b0 = bU()
							return b0 ~= nil and b0:FindFirstChild("Mana") ~= nil
						end
						function bZ.getManaValue()
							local b0 = bU()
							local b1 = b0 and b0:FindFirstChild("Mana")
							return b1 and _tn(b1.Value) or 0
						end
						function bZ.resolveChargeRemote()
							if type(bB.findRequestRemote) == "function" then
								return bB.findRequestRemote("SetManaChargeState") or bB.findRequestRemote("Charge")
							end
							return nil
						end
						function bZ.setCharging(b0)
							local b1 = bZ.resolveChargeRemote()
							if b1 and b1:IsA("RemoteEvent") then
								_pc(b1.FireServer, b1, b0 == _T)
								return _T
							end
							if type(bB.fireCharRemote) == "function" and bB.fireCharRemote("Charge", b0 == _T) then
								return _T
							end
							if b0 and bL and type(bL.SendKeyEvent) == "function" then
								_pc(bL.SendKeyEvent, bL, _T, Enum.KeyCode.G, _F, game)
								return _T
							elseif not b0 and bL and type(bL.SendKeyEvent) == "function" then
								_pc(bL.SendKeyEvent, bL, _F, Enum.KeyCode.G, _F, game)
							end
							return _F
						end
						function bZ.chargeUntil(b0, b1, b2)
							local b3 = os.clock() + (_tn(b1) or 4)
							bZ.setCharging(_T)
							while os.clock() < b3 and not S.Unloaded do
								if type(b2) == "function" and b2() then
									break
								end
								if bZ.getManaValue() >= (_tn(b0) or 80) then
									break
								end
								_tkw(0.08)
							end
							bZ.setCharging(_F)
							return bZ.getManaValue() >= (_tn(b0) or 80)
						end
						function bZ.onInputBegan(b0, b1)
							if b1 or S.Unloaded then
								return
							end
							if not bD("DirectionalManaRun", _F) then
								return
							end
							if bZ.available() == _F then
								return
							end
							local kc = b0.KeyCode
							if kc ~= Enum.KeyCode.A and kc ~= Enum.KeyCode.S and kc ~= Enum.KeyCode.D then
								return
							end
							local b2 = tick()
							local b3 = bQ.Runtime.TapHistory
							local b4 = b3[kc] or 0
							b3[kc] = b2
							if b4 > 0 and (b2 - b4) <= 0.25 then
								b3[kc] = 0
								if bZ.getManaValue() > 5 then
									local b5 = bW()
									if b5 then
										local b6 = (kc == Enum.KeyCode.A and -b5.CFrame.RightVector)
											or (kc == Enum.KeyCode.D and b5.CFrame.RightVector)
											or -b5.CFrame.LookVector
										b5.AssemblyLinearVelocity =
											_vn(b6.X * 68, b5.AssemblyLinearVelocity.Y, b6.Z * 68)
									end
								end
							end
						end
						function bZ.isMyClimbBuff(b0)
							return b0 ~= nil
								and b0:IsA("NumberValue")
								and b0.Name == "ClimbBoost"
								and b0:GetAttribute("MyClimbBuff") == _T
						end
						function bZ.quickToggleTool(b0)
							local b1 = bU()
							if not b1 then
								return _F
							end
							if bI and bI:HasTag(b1, "nOeQUIP") then
								return _F
							end
							local b2 = bV(b1)
							if not b2 then
								return _F
							end
							if b1:FindFirstChild(b0) then
								b2:UnequipTools()
								return _T
							end
							local bp = bX(bM)
							local b3 = bp and bp:FindFirstChild(b0)
							if b3 and b3:IsA("Tool") then
								b2:EquipTool(b3)
								return _T
							end
							return _F
						end
						function bZ.getActiveManaColor()
							if bD("RainbowMana", _F) then
								return _C3.fromHSV((tick() * 0.25) % 1, 1, 1)
							end
							return bD("ManaColorValue", _cr(0, 175, 255))
						end
						function bZ.getActiveVulnColor()
							if bD("ChangeVulnColor", _F) then
								if bD("RainbowVulnere", _F) then
									return _C3.fromHSV((tick() * 0.35) % 1, 1, 1)
								end
								return bD("VulnColorValue", _cr(255, 65, 95))
							end
							if bD("ChangeManaColor", _F) then
								return bZ.getActiveManaColor()
							end
							return nil
						end
						function bZ.recolorInstance(b0, b1)
							if not b0 or not b1 then
								return
							end
							if b0:IsA("BasePart") then
								b0.Color = b1
							elseif b0:IsA("ParticleEmitter") or b0:IsA("Trail") or b0:IsA("Beam") then
								b0.Color = ColorSequence.new(b1)
							elseif b0:IsA("Light") then
								b0.Color = b1
							end
							for _, d in _ip(b0:GetDescendants()) do
								if d:IsA("BasePart") then
									d.Color = b1
								elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
									d.Color = ColorSequence.new(b1)
								elseif d:IsA("Light") then
									d.Color = b1
								end
							end
						end
						function bZ.stepManaAndSkillLoops()
							local b0 = bU()
							if not b0 then
								return
							end
							if bD("AntiGlobus", _F) then
								local b1 = b0:FindFirstChild("Globus") or b0:FindFirstChild("GlobusEffect")
								if b1 then
									_pc(b1.Destroy, b1)
								end
							end
							if bD("AntiVampirism", _F) then
								local b1 = b0:FindFirstChild("Vampirism") or b0:FindFirstChild("VampireBurn")
								if b1 then
									_pc(b1.Destroy, b1)
								end
							end
							if bD("GelidusSpeed", 110) > 110 and not bD("BlatantMode", _F) then
								bu.GelidusSpeed = 110
								local b1 = br and br.Options and br.Options.GelidusSpeed
								if b1 and type(b1.SetValue) == "function" then
									_pc(b1.SetValue, b1, 110)
								end
							end
							if bD("ChangeVulnColor", _F) then
								local b1 = bZ.getActiveVulnColor()
								if b1 then
									for _, d in _ip(b0:GetDescendants()) do
										local nl = _slw(d.Name)
										if
											nl:find("vuln")
											or nl:find("laser")
											or nl:find("crystal")
											or nl:find("tether")
										then
											bZ.recolorInstance(d, b1)
										end
									end
								end
							end
							if bD("SnapFimbulvetr", _F) or bD("BetterManusDei", _F) then
								local b1 = bQ.SpellSystem.getHeldSpellTool()
								if b1 then
									local b2 = bZ.getManaValue()
									if b1.Name == "Fimbulvetr" and bD("SnapFimbulvetr", _F) and b2 >= 95 then
										if os.clock() - (bQ.Runtime.LastSnapTrainAt or 0) > 1.2 then
											bQ.Runtime.LastSnapTrainAt = os.clock()
											if type(bB.fireCharRemote) == "function" then
												bB.fireCharRemote("RightClick", { math.random(1, 10), math.random() })
											end
										end
									elseif b1.Name == "Manus Dei" and bD("BetterManusDei", _F) and b2 >= 98 then
										if os.clock() - (bQ.Runtime.LastSnapTrainAt or 0) > 1.2 then
											bQ.Runtime.LastSnapTrainAt = os.clock()
											if type(bB.fireCharRemote) == "function" then
												bB.fireCharRemote("RightClick", { math.random(1, 10), math.random() })
											end
										end
									end
								end
							end
						end
						function bZ.bindAutoBardGui()
							local b0 = bM and bM:FindFirstChildOfClass("PlayerGui")
							if not b0 then
								return
							end
							local function b1(b2)
								if S.Unloaded or not bD("AutoBard", _F) then
									return
								end
								if b2:IsA("ImageButton") and b2.Name == "Button" then
									if b2.Parent and b2.Parent:IsA("GuiObject") then
										b2.Parent.Visible = _T
									end
									_tkw(0.9 + math.random(3, 11) / 100)
									if bD("AutoBard", _F) and b2.Parent and type(bB.fireGuiSignal) == "function" then
										bB.fireGuiSignal(b2)
									end
								end
							end
							local function b2(bg)
								if not bg or bg.Name ~= "BardGui" then
									return
								end
								for _, d in _ip(bg:GetDescendants()) do
									if d:IsA("ImageButton") and d.Name == "Button" then
										_tks(b1, d)
									end
								end
								bR(
									bg.DescendantAdded:Connect(function(d)
										if d:IsA("ImageButton") and d.Name == "Button" then
											_tks(b1, d)
										end
									end),
									"BardGuiDesc"
								)
							end
							local b3 = b0:FindFirstChild("BardGui")
							if b3 then
								b2(b3)
							end
							bR(b0.ChildAdded:Connect(b2), "BardGuiAdd")
						end
						bQ.ManaEngine = bZ
					end
					do
						local bZ = {}
						function bZ.refreshAllowedSpells()
							local b0 = {}
							for b1 in _pr(bQ.SpellCosts or {}) do
								b0[b1] = _T
							end
							local b1 = { bX(bM), bU() }
							for _, b2 in _ip(b1) do
								if b2 then
									for _, ch in _ip(b2:GetChildren()) do
										if
											ch:IsA("Tool")
											and (
												ch:FindFirstChild("Spell")
												or ch:FindFirstChild("GodSpell")
												or ch:FindFirstChild("SkillSpell")
											)
										then
											b0[ch.Name] = _T
										end
									end
								end
							end
							local b2 = {}
							for b3 in _pr(b0) do
								_tin(b2, b3)
							end
							table.sort(b2)
							local b3 = br and br.Options
							if
								b3
								and b3.AutoclickerAllowedSpells
								and type(b3.AutoclickerAllowedSpells.SetValues) == "function"
							then
								_pc(b3.AutoclickerAllowedSpells.SetValues, b3.AutoclickerAllowedSpells, b2)
							end
							return b2
						end
						function bZ.getSilentAimMouseData()
							local b0 = bu.CurrentAimTarget
							local b1 = workspace.CurrentCamera
							if not b0 or not b1 then
								return nil
							end
							local b2 = b0.Position
							local sp = b1:WorldToScreenPoint(b2)
							return {
								Hit = _cf(b2),
								Target = b0,
								X = sp.X,
								Y = sp.Y,
								UnitRay = Ray.new(b1.CFrame.Position, (b2 - b1.CFrame.Position).Unit),
							}
						end
						function bZ.fireMouseActionBurst(b0)
							local b1 = bU()
							local b2 = bV(b1)
							if b2 then
								_pc(b2.UnequipTools, b2)
								_tkw(0.15)
							end
							if type(b0) == "table" and b0.MouseActionReplicated then
								for _, b3 in _ip({ 1, 0, 2 }) do
									_pc(function()
										b0.MouseActionReplicated:FireServer(bM, b3)
									end)
								end
							end
						end
						function bZ.isInventoryGuiOpen()
							local b0 = bM and bM:FindFirstChildOfClass("PlayerGui")
							local b1 = b0 and b0:FindFirstChild("BackpackGui")
							return b1 ~= nil and b1.Enabled == _T
						end
						function bZ.stepAutoclicker()
							local b0 = bD("Autoclicker", _F)
							local b1 = bD("AutoclickerHold", _F)
							if not b0 and not b1 then
								return
							end
							if type(bB.isWindowFocused) == "function" and not bB.isWindowFocused() then
								return
							end
							if bH and bH:GetFocusedTextBox() ~= nil then
								return
							end
							if b1 and not b0 then
								if not (bH and bH:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
									return
								end
							end
							if bD("AutoclickerInventoryCheck", _T) and bZ.isInventoryGuiOpen() then
								return
							end
							local b2 = bU()
							local b3 = bV(b2)
							if not b2 or not b3 or b3.Health <= 0 then
								return
							end
							if bD("AutoclickerSpellCheck", _T) then
								local b4 = bD("AutoclickerAllowedSpells", {})
								for _, ch in _ip(b2:GetChildren()) do
									if
										ch:IsA("Tool")
										and (
											ch:FindFirstChild("Spell")
											or ch:FindFirstChild("GodSpell")
											or ch:FindFirstChild("SkillSpell")
										)
									then
										if type(b4) ~= "table" or b4[ch.Name] ~= _T then
											return
										end
									end
								end
							end
							local b4 = _mc(_tn(bD("AutoclickerCPS", 10)) or 10, 1, 25)
							local b5 = 1 / b4
							local b6 = os.clock()
							if b6 - (bQ.Runtime.LastAutoclickAt or 0) < b5 then
								return
							end
							bQ.Runtime.LastAutoclickAt = b6
							if bD("AutoWeapon", _F) then
								bZ.equipPrimaryWeapon()
							end
							if type(bB.fireCharRemote) == "function" then
								bB.fireCharRemote("LeftClick", _F)
								_tkd(_mc(b5 * 0.4, 0.02, 0.12), function()
									if not S.Unloaded then
										bB.fireCharRemote("LeftClickRelease", _F)
									end
								end)
							end
						end
						function bZ.equipPrimaryWeapon()
							local b0 = bU()
							local b1 = bV(b0)
							local bp = bX(bM)
							if not b0 or not b1 or not bp then
								return nil
							end
							local b2 = {
								"Mythril Sword",
								"Steel Sword",
								"Bronze Sword",
								"Sword",
								"Mythril Spear",
								"Steel Spear",
								"Bronze Spear",
								"Spear",
								"Mythril Dagger",
								"Steel Dagger",
								"Bronze Dagger",
								"Dagger",
								"Rapier",
								"Caestus",
							}
							for _, b3 in _ip(b2) do
								if b0:FindFirstChild(b3) then
									return b0:FindFirstChild(b3)
								end
							end
							for _, b3 in _ip(b2) do
								local b4 = bp:FindFirstChild(b3)
								if b4 and b4:IsA("Tool") then
									b1:EquipTool(b4)
									return b4
								end
							end
							return nil
						end
						function bZ.ensureJudgementStringsFolder(b0)
							if not b0 then
								return nil
							end
							local b1 = "JudgementStrings" .. b0.Name
							local b2 = b0:FindFirstChild(b1)
							if b2 then
								return b2
							end
							local b3 = _iw("Folder")
							b3.Name = b1
							b3.Parent = b0
							return b3
						end
						function bZ.createJudgementTool()
							local bp = bX(bM)
							if not bp then
								return nil
							end
							local b0 = bp:FindFirstChild("Judgement") or (bU() and bU():FindFirstChild("Judgement"))
							if b0 and b0:IsA("Tool") then
								bQ.Runtime.JudgementToolObj = b0
								return b0
							end
							local b1 = _iw("Tool")
							b1.Name = "Judgement"
							b1.RequiresHandle = _F
							b1.CanBeDropped = _F
							b1.Parent = bp
							bQ.Runtime.JudgementToolObj = b1
							bR(
								b1.Activated:Connect(function()
									if S.Unloaded then
										return
									end
									local b2 = type(bB.getClosestAimTarget) == "function"
											and bB.getClosestAimTarget(260, _F, _F)
										or nil
									local b3 = bW()
									if not b2 or not b3 or (b2.Position - b3.Position).Magnitude > 125 then
										bT("Judgement", "Judgement: no one within 125 studs of the cursor", 2.5)
										return
									end
									if type(bB.fireFallDamage) == "function" then
										bB.fireFallDamage({ 205 + math.random() * 9 }, {})
									end
								end),
								"JudgementToolAct"
							)
							return b1
						end
						function bZ.getDamageMultiplier(b0)
							local b1 = b0 or bU()
							if not b1 then
								return 1
							end
							local b2 = b1:FindFirstChild("Boosts")
							if not b2 then
								return 1
							end
							local b3 = 1
							local b4 = b2:FindFirstChild("HaseldanDamageMultiplier")
							if b4 and (b4:IsA("NumberValue") or b4:IsA("IntValue")) then
								b3 *= _mx(_tn(b4.Value) or 1, 0.1)
							end
							return b3
						end
						function bZ.spawnDamageBillboard(b0, b1, b2)
							if not b0 or not b0.Parent or S.Unloaded then
								return
							end
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroDmgInd"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(120, 32)
							bb.StudsOffset = _vn((math.random() - 0.5) * 2, 2.5, 0)
							bb.Adornee = b0
							local b3 = _iw("TextLabel")
							b3.Size = _us(1, 1)
							b3.BackgroundTransparency = 1
							b3.Font = Enum.Font.GothamBold
							b3.TextSize = _tn(bD("DamageIndicatorSize", 14)) or 14
							b3.TextStrokeTransparency = 0.3
							local b4 = (b2 and b2 > 0 and (b1 / b2) >= 0.18) or b1 >= 20
							b3.TextColor3 = b4 and bD("DamageIndicatorHeavy", _cr(255, 75, 75))
								or bD("DamageIndicatorLight", _cr(255, 225, 110))
							b3.Text = _sf("-%.1f", b1)
							b3.Parent = bb
							bb.Parent = b0
							_tks(function()
								for i = 1, 18 do
									if not bb or not bb.Parent then
										return
									end
									bb.StudsOffset = bb.StudsOffset + _vn(0, 0.08, 0)
									b3.TextTransparency = i / 18
									b3.TextStrokeTransparency = 0.3 + (i / 18) * 0.7
									_tkw(0.03)
								end
								if bb and bb.Parent then
									bb:Destroy()
								end
							end)
						end
						function bZ.stepDamageIndicators()
							if not bD("DamageIndicator", _F) then
								return
							end
							local b0 = workspace.CurrentCamera
							local b1 = _tn(bD("DamageIndicatorRange", 200)) or 200
							local b2 = bD("DamageIndicatorMobs", _F)
							local b3 = workspace:FindFirstChild("Live")
							local b4 = bQ.Runtime.DamageTracker
							if not b3 or not b0 then
								return
							end
							for _, b5 in _ip(b3:GetChildren()) do
								if b5:IsA("Model") and b5 ~= bU() then
									local b6 = bE and bE:GetPlayerFromCharacter(b5) ~= nil
									if b6 or b2 then
										local b7 = b5:FindFirstChildOfClass("Humanoid")
										local b8 = b5:FindFirstChild("Head") or b5:FindFirstChild("HumanoidRootPart")
										if b7 and b8 then
											local b9 = b4[b5]
											local b_ = b7.Health
											if b9 ~= nil then
												local cc = b9 - b_
												if cc > 0.05 and (b0.CFrame.Position - b8.Position).Magnitude <= b1 then
													bZ.spawnDamageBillboard(b8, cc, b7.MaxHealth)
												end
											end
											b4[b5] = b_
										end
									end
								end
							end
							for m in _pr(b4) do
								if not m or not m.Parent then
									b4[m] = nil
								end
							end
						end
						function bZ.isKnockedOrDisabled(b0)
							if not b0 then
								return _F
							end
							if bI then
								if bI:HasTag(b0, "Knocked") or bI:HasTag(b0, "Unconscious") then
									return _T
								end
							end
							if b0:FindFirstChild("Grabbed") or b0:FindFirstChild("Climbing") then
								return _T
							end
							return _F
						end
						function bZ.isKnockedOnly(b0)
							if not b0 then
								return _F
							end
							if bI then
								return bI:HasTag(b0, "Knocked") or bI:HasTag(b0, "Unconscious")
							end
							return b0:FindFirstChild("Knocked") ~= nil or b0:FindFirstChild("Unconscious") ~= nil
						end
						function bZ.knockSelf(b0)
							if not bD("BlatantMode", _F) then
								bT("Knock Self", "Knock Self requires Blatant Mode", 3)
								return _F
							end
							local b1 = bW()
							if not b1 then
								return _F
							end
							if b0 == "void" then
								b1.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
								return _T
							end
							if type(bB.fireFallDamage) == "function" then
								return bB.fireFallDamage({ 210 + math.random() * 15 }, {})
							end
							return _F
						end
						function bZ.enableMercenaryCarry()
							local bp = bX(bM)
							if not bp then
								return _F
							end
							if not bp:FindFirstChild("MercenaryCarry") then
								local f = _iw("Folder")
								f.Name = "MercenaryCarry"
								f.Parent = bp
							end
							return _T
						end
						function bZ.gripNearby(b0)
							local b1 = bW()
							local b2 = workspace:FindFirstChild("Live")
							if not b1 or not b2 then
								return _F
							end
							local b3 = _tn(b0) or _tn(bD("GripNearbyRange", 18)) or 18
							local b4, b5, b6 = nil, nil, b3
							for _, b7 in _ip(b2:GetChildren()) do
								if b7:IsA("Model") and b7 ~= bU() and bZ.isKnockedOnly(b7) then
									local b8 = bE and bE:GetPlayerFromCharacter(b7)
									if not (b8 and type(bB.isAlly) == "function" and bB.isAlly(b8)) then
										local b9 = bW(b7)
										if b9 then
											local d = (b9.Position - b1.Position).Magnitude
											if d <= b6 then
												b6 = d
												b4 = b7
												b5 = b9
											end
										end
									end
								end
							end
							if not b4 or not b5 then
								return _F
							end
							if bD("BlatantMode", _F) and b6 > 6 then
								bu.NoFallUntil = tick() + 2
								b1.CFrame = _cf(b5.Position + _vn(0, 2, 0))
								b1.AssemblyLinearVelocity = _V3.zero
							end
							if type(bB.sendKeyTap) == "function" then
								bB.sendKeyTap(Enum.KeyCode.B, 0.08)
							end
							if type(bB.fireCharRemote) == "function" then
								bB.fireCharRemote("Grip", b4)
							end
							return _T
						end
						function bZ.stepAntiKnockback()
							if not bD("AntiKnockback", _F) then
								return
							end
							local b0 = bU()
							local b1 = bW(b0)
							if not b1 then
								return
							end
							for _, b2 in _ip(b1:GetChildren()) do
								if
									b2:IsA("BodyVelocity")
									and (
										b2.Name == "ForwardVelocity"
										or b2.Name == "GrappleVelocity"
										or b2.Name == "Knockback"
									)
								then
									_pc(b2.Destroy, b2)
								end
							end
						end
						bQ.CombatHelpers = bZ
					end
					do
						local bZ = br and br.Options or {}
						local b0 = bt.Parry
						local b1 = bt.Mana
						if b0 and type(b0.AddGroupbox) == "function" then
							local b2 = b0:AddGroupbox("Custom Blocks, Feint & Counters", "swords")
							if bZ.ActiveCustomBlocks == nil then
								b2:AddDropdown("ActiveCustomBlocks", {
									Text = "Active Custom Blocks",
									Description = "Custom parries to use from KatalystHub/RogueLineage/autoblocks",
									Values = bQ.CustomBlockManager.refreshDropdown(),
									Multi = _T,
									Default = {},
									Callback = function(v)
										bu.ActiveCustomBlocks = v
									end,
								})
							end
							if bZ.AutoFeint == nil then
								b2:AddToggle("AutoFeint", {
									Text = "Auto Feint",
									Description = "Feints swings when opponent starts parrying",
									Default = _F,
									Callback = function(v)
										bu.AutoFeint = v
									end,
								})
							end
							if bZ.FeintChance == nil then
								b2:AddSlider("FeintChance", {
									Text = "Feint Chance",
									Description = "Chance to feint against parry stances",
									Min = 0,
									Max = 100,
									Default = 45,
									Rounding = 0,
									Suffix = "%",
									Callback = function(v)
										bu.FeintChance = v
									end,
								})
							end
							if bZ.ParryMinIntervalMs == nil then
								b2:AddSlider("ParryMinIntervalMs", {
									Text = "Parry Min Interval",
									Description = "Minimum milliseconds between automatic parries",
									Min = 30,
									Max = 400,
									Default = 110,
									Rounding = 0,
									Suffix = " ms",
									Callback = function(v)
										bu.ParryMinIntervalMs = v
									end,
								})
							end
							if bZ.JudgementDelay == nil then
								b2:AddSlider("JudgementDelay", {
									Text = "Judgement Fall Delay",
									Description = "Interval between Judgement fall damage ticks",
									Min = 0.02,
									Max = 0.5,
									Default = 0.08,
									Rounding = 2,
									Suffix = " s",
									Callback = function(v)
										bu.JudgementDelay = v
									end,
								})
							end
							b2:AddButtonRow({
								Text = "Reload Custom Blocks",
								Func = function()
									local b3 = bQ.CustomBlockManager.loadAll()
									bT("Auto Block Builder", _sf("Loaded %d custom block(s)", #b3), 2.5)
								end,
							}, {
								Text = "Give Judgement Tool",
								Func = function()
									bQ.CombatHelpers.createJudgementTool()
									bT("Judgement", "Judgement tool added to Backpack", 2.5)
								end,
							})
							local b3 = b0:AddGroupbox("Combat Helpers, Damage & Grips", "skull")
							if bZ.Autoclicker == nil then
								b3:AddToggle("Autoclicker", {
									Text = "Autoclicker (Always)",
									Description = "Continuously clicks M1 using Autoclicker CPS & checks",
									Default = _F,
									Callback = function(v)
										bu.Autoclicker = v
									end,
								})
							end
							if bZ.AutoWeapon == nil then
								b3:AddToggle("AutoWeapon", {
									Text = "Auto Equip Weapon",
									Description = "Equips your primary weapon automatically when swinging",
									Default = _F,
									Callback = function(v)
										bu.AutoWeapon = v
									end,
								})
							end
							if bZ.AntiKnockback == nil then
								b3:AddToggle("AntiKnockback", {
									Text = "Anti Knockback",
									Description = "Strips ForwardVelocity / GrappleVelocity impulses",
									Default = _F,
									Callback = function(v)
										bu.AntiKnockback = v
									end,
								})
							end
							if bZ.DamageIndicator == nil then
								b3:AddToggle("DamageIndicator", {
									Text = "Damage Indicator",
									Description = "Shows floating damage numbers on hit targets",
									Default = _F,
									Callback = function(v)
										bu.DamageIndicator = v
									end,
								})
							end
							if bZ.DamageIndicatorMobs == nil then
								b3:AddToggle("DamageIndicatorMobs", {
									Text = "Damage Indicator Mobs",
									Description = "Show damage numbers on monsters too",
									Default = _F,
									Callback = function(v)
										bu.DamageIndicatorMobs = v
									end,
								})
							end
							if bZ.DamageIndicatorRange == nil then
								b3:AddSlider("DamageIndicatorRange", {
									Text = "Damage Indicator Range",
									Min = 30,
									Max = 600,
									Default = 200,
									Rounding = 0,
									Suffix = " studs",
									Callback = function(v)
										bu.DamageIndicatorRange = v
									end,
								})
							end
							if bZ.AutoGripNearby == nil then
								b3:AddToggle("AutoGripNearby", {
									Text = "Auto Grip Nearby",
									Description = "Automatically grips knocked non-allies in range",
									Default = _F,
									Callback = function(v)
										bu.AutoGripNearby = v
									end,
								})
							end
							if bZ.GripNearbyRange == nil then
								b3:AddSlider("GripNearbyRange", {
									Text = "Grip Range",
									Min = 6,
									Max = 40,
									Default = 18,
									Rounding = 0,
									Suffix = " studs",
									Callback = function(v)
										bu.GripNearbyRange = v
									end,
								})
							end
							b3:AddButtonRow({
								Text = "Grip Nearby Now",
								Func = function()
									if not bQ.CombatHelpers.gripNearby() then
										bT("Grip", "No knocked target in range", 2)
									end
								end,
							}, {
								Text = "Knock Self",
								Func = function()
									bQ.CombatHelpers.knockSelf("fall")
								end,
							})
						end
						if b1 and type(b1.AddGroupbox) == "function" then
							local b2 = b1:AddGroupbox("Class Skills & Tome Timing", "zap")
							if bZ.AshiinCombat == nil then
								b2:AddToggle("AshiinCombat", {
									Text = "Ashiin Combat",
									Description = "Swaps the plain fist M1s for Ashiin m1",
									Default = _F,
									Callback = function(v)
										bu.AshiinCombat = v
									end,
								})
							end
							if bZ.SnapFimbulvetr == nil then
								b2:AddToggle("SnapFimbulvetr", {
									Text = "Snap Fimbulvetr",
									Description = "Auto-snaps Fimbulvetr at optimal mana window",
									Default = _F,
									Callback = function(v)
										bu.SnapFimbulvetr = v
									end,
								})
							end
							if bZ.BetterManusDei == nil then
								b2:AddToggle("BetterManusDei", {
									Text = "Better Manus Dei",
									Description = "Auto-snaps Manus Dei at peak mana window",
									Default = _F,
									Callback = function(v)
										bu.BetterManusDei = v
									end,
								})
							end
							if bZ.SelectedClassSkill == nil then
								local b3 = {}
								for k in _pr(bA.Cooldowns.skills) do
									_tin(b3, k)
								end
								table.sort(b3)
								b2:AddDropdown("SelectedClassSkill", {
									Text = "Class / Ultra Skill",
									Description = "Skill to trigger via hotkey or auto-cast",
									Values = b3,
									Default = "Action Surge",
									Callback = function(v)
										bu.SelectedClassSkill = v
									end,
								})
							end
							if bZ.ClassSkillAuto == nil then
								b2:AddToggle("ClassSkillAuto", {
									Text = "Auto Cast Class Routine",
									Description = "Automatically runs your detected class skill rotation when close to an enemy",
									Default = _F,
									Callback = function(v)
										bu.ClassSkillAuto = v
									end,
								})
							end
							b2:AddButtonRow({
								Text = "Use Selected Skill",
								Func = function()
									local sk = bD("SelectedClassSkill", "Action Surge")
									local ok, b3 = bQ.ClassSystem.castSkill(sk)
									if not ok then
										bT("Class Skill", _ts(b3 or "Failed"), 2.5)
									end
								end,
							}, {
								Text = "Detect My Class",
								Func = function()
									local b3 = bQ.ClassSystem.detectClass(bM)
									local b4 = bQ.ClassSystem.getSpecSkills(bM)
									local b5 = bQ.CombatHelpers.getDamageMultiplier()
									bT(
										"Class Info",
										_sf(
											"%s | Damage x%.2f | Skills: %s",
											b3,
											b5,
											(#b4 > 0 and _tcc(b4, ", ") or "None")
										),
										4
									)
								end,
							})
							b2:AddButtonRow({
								Text = "Save RuneCast",
								Func = function()
									local ok = bQ.SpellSystem.saveRuneCast()
									bT(
										"Rune Cast",
										ok and "Saved RuneCast whitelist" or "Save failed (no file API)",
										2.5
									)
								end,
							}, {
								Text = "Reset Cooldowns",
								Func = function()
									bQ.SpellSystem.clearAllCooldowns()
									bT("Cooldowns", "Cleared tracked skill/spell cooldowns", 2)
								end,
							})
						end
						if bE then
							for _, b2 in _ip(bE:GetPlayers()) do
								bQ.ParryEngine.bindPlayerParry(b2)
							end
							bR(
								bE.PlayerAdded:Connect(function(b2)
									bQ.ParryEngine.bindPlayerParry(b2)
								end),
								"ParryPlayerJoin"
							)
							bR(
								bE.PlayerRemoving:Connect(function(b2)
									local b3 = "cadd_" .. _ts(b2.UserId)
									if bQ.PlayerConns[b3] then
										_pc(function()
											bQ.PlayerConns[b3]:Disconnect()
										end)
										bQ.PlayerConns[b3] = nil
									end
									local b4 = "char_" .. _ts(b2.UserId)
									bS(bQ.PlayerConns[b4])
									bQ.PlayerConns[b4] = nil
								end),
								"ParryPlayerLeave"
							)
						end
						local b2 = workspace:FindFirstChild("Thrown")
						if b2 then
							bR(
								b2.ChildAdded:Connect(function(b3)
									bC("Parry.Thrown", bQ.ParryEngine.onThrownThreat, b3)
								end),
								"ThrownThreat"
							)
						end
						if bH then
							bR(
								bH.InputBegan:Connect(function(b3, b4)
									bQ.ManaEngine.onInputBegan(b3, b4)
								end),
								"DirManaRun"
							)
						end
						local function b3(b4)
							if not b4 or S.Unloaded then
								return
							end
							bQ.ClassSystem.hookLocalClassWatchers(b4)
							local b5 = bV(b4) or b4:WaitForChild("Humanoid", 4)
							local b6 = b5 and (b5:FindFirstChildOfClass("Animator") or b5:WaitForChild("Animator", 4))
							if b6 and b6.AnimationPlayed then
								bR(
									b6.AnimationPlayed:Connect(function(b7)
										bQ.SpellSystem.onLocalAnimationPlayed(b7)
									end),
									"LocalSpellAnim"
								)
							end
						end
						if bM then
							if bM.Character then
								task.defer(b3, bM.Character)
							end
							bR(
								bM.CharacterAdded:Connect(function(b4)
									bQ.SpellSystem.clearAllCooldowns()
									task.defer(b3, b4)
								end),
								"LocalCharAdded"
							)
						end
						if bD("AutoBard", _F) then
							bQ.ManaEngine.bindAutoBardGui()
						end
						bQ.CombatHelpers.refreshAllowedSpells()
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "CombatExt.ParryAndObserve",
							fn = function()
								bQ.ParryEngine.stepObserveBlock()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.CombatHelpers",
							fn = function()
								bQ.CombatHelpers.stepAutoclicker()
								bQ.CombatHelpers.stepAntiKnockback()
								if bD("AutoGripNearby", _F) then
									local b4 = os.clock()
									if b4 - (bQ.Runtime.LastGripAt or 0) >= 0.4 then
										bQ.Runtime.LastGripAt = b4
										bQ.CombatHelpers.gripNearby()
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.DamageIndicators",
							fn = function()
								bQ.CombatHelpers.stepDamageIndicators()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.CooldownAndMana",
							fn = function()
								bQ.SpellSystem.updateCooldownOverlay()
								bQ.SpellSystem.stepManaOverlay()
								bQ.ManaEngine.stepManaAndSkillLoops()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.ClassAutoRoutine",
							fn = function()
								if not bD("ClassSkillAuto", _F) then
									return
								end
								local b4 = os.clock()
								if b4 - (bQ.Runtime.LastClassSkillAt or 0) < 0.85 then
									return
								end
								local b5 = type(bB.getClosestAimTarget) == "function"
										and bB.getClosestAimTarget(260, _T, _F)
									or nil
								local b6 = bW()
								if not b5 or not b6 or (b5.Position - b6.Position).Magnitude > 28 then
									return
								end
								bQ.Runtime.LastClassSkillAt = b4
								local b7 = bQ.ClassSystem.detectClass(bM)
								local b8 = {
									["Dark Sigil Knight"] = "Sigil",
									["Sigil Knight"] = "Sigil",
									["Oni"] = "Oni",
									["Shinobi"] = "Shinobi",
									["Faceless One"] = "Faceless",
									["Deep Knight"] = "DeepKnight",
									["Dragon Sage"] = "DragonSage",
									["Dragon Slayer"] = "DragonSage",
									["Whisperer"] = "Whisperer",
									["Druid"] = "Druid",
									["Necromancer"] = "Necro",
									["Illusionist"] = "Illusionist",
									["Mage"] = "Mage",
									["Abyss Walker"] = "AbyssWalker",
									["Vanguard"] = "Vanguard",
									["Lapidarist"] = "Lapidarist",
									["Solan"] = "Solan",
								}
								local fn = bQ.ClassSystem.ClassRoutines[b8[b7] or ""]
								if type(fn) == "function" then
									fn()
								end
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							bQ.ParryEngine.unlockParryInputs()
							bS(bQ.Conns)
							bS(bQ.PlayerConns)
							table.clear(bQ.ActiveParryTracks)
							table.clear(bQ.OnCooldown)
							table.clear(bQ.Runtime.DamageTracker)
							table.clear(bQ.Runtime.TapHistory)
							if bQ.Runtime.ManaOverlayGui and bQ.Runtime.ManaOverlayGui.Parent then
								_pc(bQ.Runtime.ManaOverlayGui.Destroy, bQ.Runtime.ManaOverlayGui)
								bQ.Runtime.ManaOverlayGui = nil
							end
							if bQ.Runtime.JudgementToolObj and bQ.Runtime.JudgementToolObj.Parent then
								_pc(bQ.Runtime.JudgementToolObj.Destroy, bQ.Runtime.JudgementToolObj)
								bQ.Runtime.JudgementToolObj = nil
							end
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bs = bq.Tabs or {}
					local S = bq.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local bt = bq.State or S.State or {}
					local bu = bq.Connections or S.Connections or {}
					local bz = bq.RogueData or {}
					local bA = bq.Helpers or {}
					local bB = bq.Players or game:GetService("Players")
					local bC = bq.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bD = bq.RunService or game:GetService("RunService")
					local bE = bq.Lighting or game:GetService("Lighting")
					local bF = bq.UserInputService or game:GetService("UserInputService")
					local bG = bq.TweenService or game:GetService("TweenService")
					local bH = bq.CollectionService or game:GetService("CollectionService")
					local bI = bq.HttpService or game:GetService("HttpService")
					local bJ = game:GetService("ContextActionService")
					local bK = bq.LocalPlayer or (bB and bB.LocalPlayer)
					local bL = bq.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local bM = bq.MovementExt or {}
					bq.MovementExt = bM
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or bt
					local M3 = {
						Unloaded = _F,
						Connections = {},
						CachedPartsChar = nil,
						CachedPartsAt = 0,
						CachedParts = {},
						SavedCollide = {},
						SavedKillBricks = {},
						SavedBarriers = {},
						NoclipVelZero = _F,
						FlightBV = nil,
						FlightWasActive = _F,
						AirWalkPart = nil,
						AirWalkY = nil,
						WaterWalkPart = nil,
						SpiderActive = _F,
						LastKnockDashAt = 0,
						LastSpeedLimitNotifyAt = 0,
						LastGelidusLimitNotifyAt = 0,
						SpeedBuffObj = nil,
						ClimbBuffObj = nil,
						SitLoopRunning = _F,
						RagdollLoopRunning = _F,
						SpinAngle = 0,
						FreecamCF = nil,
						FreecamWasActive = _F,
						FreecamActionBound = _F,
						OrigMaxZoom = nil,
						OrigFOV = bt.OrigFOV,
						AreaCache = {},
						MenuTeleRunning = _F,
						MenuTeleFailed = nil,
						PointTeleporting = _F,
						PathRunning = _F,
						PathThread = nil,
						CurrentPathName = "",
						PathPoints = {},
						VisualFolder = nil,
						VisualLastHash = "",
						LastStepAt = 0,
						KillBrickWatcher = nil,
						BarrierWatcher = nil,
						CharAddedConn = nil,
						BoostsConn = nil,
						TempLockUntil = 0,
						FireFallCounter = 0,
						GatingUntil = 0,
						ProximityWarnings = {},
						CurrentGateSection = 1,
					}
					S.State.Mod03 = M3
					local bN = "KatalystHub/RogueLineage/waypoints"
					local bO = "KatalystHub/RogueLineage/paths"
					local function bP(bQ, bR, bS)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = bQ or "Katalyst", Description = _ts(bR or ""), Time = bS or 3 }
							)
						end
					end
					local function bQ()
						if workspace ~= nil then
							return workspace
						end
						if game and type(game.GetService) == "function" then
							local ok, ws = _pc(game.GetService, game, "Workspace")
							if ok then
								return ws
							end
						end
						return nil
					end
					local function bR()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function bS()
						if type(bA.isWindowFocused) == "function" then
							local ok, bT = _pc(bA.isWindowFocused)
							if ok then
								return bT == _T
							end
						end
						if type(iswindowactive) == "function" then
							local ok, bT = _pc(iswindowactive)
							if ok and type(bT) == "boolean" then
								return bT
							end
						end
						return _T
					end
					local function bT()
						if type(bA.getCharacter) == "function" then
							return bA.getCharacter()
						end
						return bK and bK.Character or nil
					end
					local function bU(bV)
						if type(bA.getRoot) == "function" then
							return bA.getRoot(bV)
						end
						local c = bV or bT()
						if not c then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart
					end
					local function bV(bW)
						if type(bA.getHumanoid) == "function" then
							return bA.getHumanoid(bW)
						end
						local c = bW or bT()
						if not c then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function bW()
						local c = bT()
						if not c then
							return _F
						end
						local bX = c:FindFirstChildOfClass("Humanoid")
						if not bX or bX.Health <= 0 then
							return _F
						end
						local bY = c:FindFirstChild("HumanoidRootPart")
						if not bY then
							return _F
						end
						return c:FindFirstChild("FakeHumanoid", _T) ~= nil or bX.Health > 0
					end
					local function bX(bY)
						if not br then
							return _T
						end
						if br.Options and br.Options[bY] ~= nil then
							return _T
						end
						if br.Toggles and br.Toggles[bY] ~= nil then
							return _T
						end
						return _F
					end
					local function bY(bZ, b0)
						if bt[bZ] ~= nil then
							return bt[bZ]
						end
						if br and br.Options and br.Options[bZ] ~= nil then
							local b1 = br.Options[bZ]
							if type(b1) == "table" and b1.Value ~= nil then
								return b1.Value
							end
						end
						if br and br.Toggles and br.Toggles[bZ] ~= nil then
							local b1 = br.Toggles[bZ]
							if type(b1) == "table" and b1.Value ~= nil then
								return b1.Value
							end
						end
						return b0
					end
					local function bZ(b0, b1)
						bt[b0] = b1
						if br and br.Options and br.Options[b0] and type(br.Options[b0].SetValue) == "function" then
							_pc(br.Options[b0].SetValue, br.Options[b0], b1)
						elseif br and br.Toggles and br.Toggles[b0] and type(br.Toggles[b0].SetValue) == "function" then
							_pc(br.Toggles[b0].SetValue, br.Toggles[b0], b1)
						end
					end
					local function b0(s)
						return _ts(s or ""):match("^%s*(.-)%s*$") or ""
					end
					local function b1()
						if type(makefolder) == "function" then
							_pc(makefolder, "KatalystHub")
							_pc(makefolder, "KatalystHub/RogueLineage")
							_pc(makefolder, bN)
							_pc(makefolder, bO)
						end
					end
					local function b2(b3)
						if type(isfile) ~= "function" or type(readfile) ~= "function" then
							return nil
						end
						if not isfile(b3) then
							return nil
						end
						local b4, b5 = _pc(readfile, b3)
						if not b4 or type(b5) ~= "string" then
							return nil
						end
						local b6, b7 = _pc(bI.JSONDecode, bI, b5)
						if b6 and type(b7) == "table" then
							return b7
						end
						return nil
					end
					local function b3(b4, b5)
						if type(writefile) ~= "function" then
							return _F
						end
						b1()
						local b6, b7 = _pc(bI.JSONEncode, bI, b5)
						if not b6 or type(b7) ~= "string" then
							return _F
						end
						local b8 = _pc(writefile, b4, b7)
						return b8 == _T
					end
					do
						bz.Locations = bz.Locations or {}
						bz.Trainers = bz.Trainers or {}
						bz.KheiInns = bz.KheiInns or {}
						bz.GateDestinations = bz.GateDestinations or {}
						bz.LandmarkMeta = bz.LandmarkMeta or {}
						local b4 = {
							["Oresfall"] = _cf(-1291, 143, 323),
							["Wayside Inn"] = _cf(1355, 144, 921),
							["Sentinel"] = _cf(1334, 146, 1622),
							["Central Sanctuary"] = _cf(1366, 262, 1617),
							["Brom (Sentinel Merchant)"] = _cf(1396, 287, 1710),
							["Santorini / Fir"] = _cf(1521, 455, 2939),
							["Santorini Cliff Path 1"] = _cf(1355, 431, 2998),
							["Santorini Cliff Path 2"] = _cf(1419, 442, 3006),
							["Santorini Cliff Path 3"] = _cf(1446, 456, 3006),
							["Cardinal Crossing"] = _cf(
								2000.60046,
								143.362045,
								-2276.92163,
								0.999785006,
								5.48514656e-08,
								-0.0207340494,
								-5.39884475e-08,
								1,
								4.21831174e-08,
								0.0207340494,
								-4.10546477e-08,
								0.999785006
							),
							["Castle Sanctuary"] = _cf(416, 3735, -36),
							["Crypt of Kings"] = _cf(508, 3703, -49),
							["Castle Rock / Spire"] = _cf(177, 3777, 167),
							["Temple of Fire"] = _cf(2955, 257, -26),
							["Flowerlight Town"] = _cf(2848, 256, 73),
							["Flowerlight Town (Dormin Approach)"] = _cf(2862, 255, 72),
							["Dormin / Scroomville"] = _cf(2852, 287, 76),
							["Renova"] = _cf(1576, 245, 1347),
							["Renova Upper Path"] = _cf(1653, 237, 1348),
							["Renova Jagen Ledge"] = _cf(1741, 234, 1317),
							["Renova Drop Ledge"] = _cf(1745, 200, 1317),
							["Renova Lower Drop"] = _cf(1733, 89, 1316),
							["Cave / Snail Base"] = _cf(2854, 43, 100),
							["Cave / Snail Approach"] = _cf(2426, 26, 450),
							["Alana / Snail NPC (Nchbtoem)"] = _cf(2407, 58, 444),
							["Tundra 7 / Dorgoth"] = _cf(6142, 1344, 93),
							["Khei Spire Approach"] = _cf(6145, 1344, 118),
							["Flagellant's Spire (Purity)"] = _cf(-3622, 1220, 2241),
							["Khei Bounty Officer"] = _cf(-7164, 274, 2772),
							["Khei Bounty Officer (Wipe Post)"] = _cf(-7143, 274, 2771),
							["Cavern Sanctuary Inn"] = _cf(-3622, 1220, 2241),
							["Southern Sanctuary Inn"] = _cf(1576, 245, 1347),
							["Central Sanctuary Inn"] = _cf(1366, 262, 1617),
						}
						for b5, cf in _pr(b4) do
							if bz.Locations[b5] == nil then
								bz.Locations[b5] = cf
							end
						end
						local b5 = {
							["Brom (Sentinel Merchant)"] = {
								cf = _cf(1396, 287, 1710),
								realm = "Gaia",
								category = "Merchant",
								npcName = "Brom",
								approach = {
									_vn(1355, 144, 921),
									_vn(1334, 146, 1622),
									_vn(1366, 262, 1617),
									_vn(1396, 287, 1710),
								},
							},
							["Fir (Santorini Quest)"] = {
								cf = _cf(1521, 455, 2939),
								realm = "Gaia",
								category = "NPC",
								npcName = "Fir",
								approach = {
									_vn(1355, 431, 2998),
									_vn(1419, 442, 3006),
									_vn(1446, 456, 3006),
									_vn(1521, 455, 2939),
								},
							},
							["Dormin (Scroomville Quest)"] = {
								cf = _cf(2852, 287, 76),
								realm = "Gaia",
								category = "NPC",
								npcName = "Dormin",
								approach = { _vn(2955, 257, -26), _vn(2848, 256, 73), _vn(2852, 287, 76) },
							},
							["Reneri (Castle Sanctuary)"] = {
								cf = _cf(416, 3735, -36),
								realm = "Gaia",
								category = "NPC",
								npcName = "Reneri",
								approach = { _vn(416, 3735, -36) },
							},
							["Alana / Snail NPC"] = {
								cf = _cf(2407, 58, 444),
								realm = "Gaia",
								category = "NPC",
								npcName = "Nchbtoem",
								approach = { _vn(2854, 43, 100), _vn(2426, 26, 450), _vn(2407, 58, 444) },
							},
							["Oresfall Quest NPC"] = {
								cf = _cf(-1291, 143, 323),
								realm = "Gaia",
								category = "NPC",
								npcName = "Oresfall",
								approach = { _vn(-1291, 143, 323) },
							},
							["Dorgoth (Khei Spire)"] = {
								cf = _cf(6142, 1344, 93),
								realm = "Khei",
								category = "Trainer",
								npcName = "Dorgoth",
								approach = { _vn(6142, 1344, 93) },
							},
							["Purity (Flagellant's Spire)"] = {
								cf = _cf(-3622, 1220, 2241),
								realm = "Khei",
								category = "Shrine",
								npcName = "Purity",
								approach = { _vn(-3622, 1220, 2241) },
							},
							["Khei Bounty Officer"] = {
								cf = _cf(-7164, 274, 2772),
								realm = "Khei",
								category = "NPC",
								npcName = "Bounty Officer",
								approach = { _vn(-7164, 274, 2772), _vn(-7143, 274, 2771) },
							},
							["Xenyari (Live NPC Lookup)"] = {
								cf = _cf(1334, 146, 1622),
								realm = "Gaia",
								category = "Gacha",
								npcName = "Xenyari",
								liveLookup = _T,
							},
							["Yaalda (Live NPC Lookup)"] = {
								cf = _cf(416, 3735, -36),
								realm = "Gaia",
								category = "KheiGate",
								npcName = "Yaalda",
								liveLookup = _T,
							},
							["The Yeti (Live NPC Lookup)"] = {
								cf = _cf(6142, 1344, 93),
								realm = "Khei",
								category = "Boss",
								npcName = "The Yeti",
								liveLookup = _T,
							},
						}
						for b6, b7 in _pr(b5) do
							if bz.Trainers[b6] == nil then
								bz.Trainers[b6] = b7
							end
						end
						local b6 = {
							["Cavern Sanctuary"] = { keeper = "Inn Keeper", at = _vn(-3622, 1220, 2241) },
							["Southern Sanctuary"] = { keeper = "Inn Keeper", at = _vn(1576, 245, 1347) },
							["Central Sanctuary"] = { keeper = "Inn Keeper", at = _vn(1366, 262, 1617) },
							["Wayside Inn"] = { keeper = "Inn Keeper", at = _vn(1355, 144, 921) },
							["Oresfall"] = { keeper = "Inn Keeper", at = _vn(-1291, 143, 323) },
							["Renova"] = { keeper = "Inn Keeper", at = _vn(1576, 245, 1347) },
							["Flowerlight Town"] = { keeper = "Inn Keeper", at = _vn(2848, 256, 73) },
							["Castle Sanctuary"] = { keeper = "Inn Keeper", at = _vn(416, 3735, -36) },
						}
						for k, v in _pr(b6) do
							if bz.KheiInns[k] == nil then
								bz.KheiInns[k] = v
							end
						end
						local b7 = {
							["Sentinel"] = "Sentinel",
							["Oresfall"] = "Oresfall",
							["Wayside Inn"] = "Wayside Inn",
							["Central Sanctuary"] = "Central Sanctuary",
							["Renova"] = "Renova",
							["Flowerlight Town"] = "Flowerlight Town",
							["Dormin / Scroomville"] = "Dormin",
							["Temple of Fire"] = "Temple of Fire",
							["Castle Sanctuary"] = "Castle Sanctuary",
							["Crypt of Kings"] = "Crypt of Kings",
							["Snail"] = "Snail",
							["Cave / Snail Approach"] = "Snail",
							["Cardinal Crossing"] = "Cardinal Crossing",
							["Tundra 7 / Dorgoth"] = "Tundra 7",
							["Flagellant's Spire (Purity)"] = "Flagellant's Spire",
							["Khei Bounty Officer"] = "Bounty Officer",
						}
						for k, v in _pr(b7) do
							if bz.GateDestinations[k] == nil then
								bz.GateDestinations[k] = v
							end
						end
						local b8 = {
							["Oresfall"] = { realm = "Gaia", kind = "Town" },
							["Wayside Inn"] = { realm = "Gaia", kind = "Inn" },
							["Sentinel"] = { realm = "Gaia", kind = "Town" },
							["Central Sanctuary"] = { realm = "Gaia", kind = "Sanctuary" },
							["Brom (Sentinel Merchant)"] = { realm = "Gaia", kind = "Store" },
							["Santorini / Fir"] = { realm = "Gaia", kind = "Landmark" },
							["Cardinal Crossing"] = { realm = "Gaia", kind = "Landmark" },
							["Castle Sanctuary"] = { realm = "Gaia", kind = "Sanctuary" },
							["Crypt of Kings"] = { realm = "Gaia", kind = "Dungeon" },
							["Castle Rock / Spire"] = { realm = "Gaia", kind = "Dungeon" },
							["Temple of Fire"] = { realm = "Gaia", kind = "Dungeon" },
							["Flowerlight Town"] = { realm = "Gaia", kind = "Town" },
							["Dormin / Scroomville"] = { realm = "Gaia", kind = "Town" },
							["Renova"] = { realm = "Gaia", kind = "Town" },
							["Renova Jagen Ledge"] = { realm = "Gaia", kind = "Landmark" },
							["Cave / Snail Approach"] = { realm = "Gaia", kind = "Landmark" },
							["Cave / Snail Base"] = { realm = "Gaia", kind = "Landmark" },
							["Alana / Snail NPC (Nchbtoem)"] = { realm = "Gaia", kind = "NPC" },
							["Tundra 7 / Dorgoth"] = { realm = "Khei", kind = "Trainer" },
							["Khei Spire Approach"] = { realm = "Khei", kind = "Landmark" },
							["Flagellant's Spire (Purity)"] = { realm = "Khei", kind = "Shrine" },
							["Khei Bounty Officer"] = { realm = "Khei", kind = "Store" },
							["Khei Bounty Officer (Wipe Post)"] = { realm = "Khei", kind = "Landmark" },
							["Cavern Sanctuary Inn"] = { realm = "Khei", kind = "Inn" },
							["Southern Sanctuary Inn"] = { realm = "Khei", kind = "Inn" },
							["Central Sanctuary Inn"] = { realm = "Khei", kind = "Inn" },
						}
						for k, v in _pr(b8) do
							if bz.LandmarkMeta[k] == nil then
								bz.LandmarkMeta[k] = v
							end
						end
						function bM.canonicalInn(b9)
							local s = b0(b9):lower()
							if s == "" then
								return nil
							end
							for k in _pr(bz.KheiInns) do
								if k:lower() == s then
									return k
								end
							end
							if s:find("cavern") or s:find("purity") or s:find("flagellant") then
								return "Cavern Sanctuary"
							elseif s:find("southern") or s:find("renova") then
								return "Southern Sanctuary"
							elseif s:find("central") or s:find("sentinel") then
								return "Central Sanctuary"
							elseif s:find("wayside") then
								return "Wayside Inn"
							elseif s:find("oresfall") then
								return "Oresfall"
							elseif s:find("flower") or s:find("dormin") or s:find("scroom") then
								return "Flowerlight Town"
							elseif s:find("castle") then
								return "Castle Sanctuary"
							end
							return nil
						end
						function bM.getSortedLocationNames()
							local b9 = {}
							for k in _pr(bz.Locations) do
								_tin(b9, k)
							end
							table.sort(b9)
							return b9
						end
						function bM.getSortedTrainerNames()
							local b9 = {}
							for k in _pr(bz.Trainers) do
								_tin(b9, k)
							end
							table.sort(b9)
							return b9
						end
						if br and br.Options then
							local b9 = bM.getSortedLocationNames()
							if
								br.Options.SelectedLocation
								and type(br.Options.SelectedLocation.SetValues) == "function"
							then
								_pc(br.Options.SelectedLocation.SetValues, br.Options.SelectedLocation, b9)
							end
							if
								br.Options.MenuTeleportDest
								and type(br.Options.MenuTeleportDest.SetValues) == "function"
							then
								_pc(br.Options.MenuTeleportDest.SetValues, br.Options.MenuTeleportDest, b9)
							end
						end
					end
					do
						function bM.noclip(b4, b5)
							local b6 = b4 or bT()
							if not b6 then
								return _F
							end
							local b7 = os.clock()
							if b6 ~= M3.CachedPartsChar or (b7 - M3.CachedPartsAt) > 0.5 then
								M3.CachedPartsChar = b6
								M3.CachedPartsAt = b7
								table.clear(M3.CachedParts)
								for _, b8 in _ip(b6:GetDescendants()) do
									if b8:IsA("BasePart") then
										_tin(M3.CachedParts, b8)
										if M3.SavedCollide[b8] == nil then
											M3.SavedCollide[b8] = b8.CanCollide
										end
									end
								end
							end
							for _, b8 in _ip(M3.CachedParts) do
								if b8 and b8.Parent then
									b8.CanCollide = _F
									if b5 and b8.Name ~= "HumanoidRootPart" then
										b8.RotVelocity = _V3.zero
									end
								end
							end
							if b5 then
								local b8 = b6:FindFirstChild("HumanoidRootPart")
								if b8 and b8:IsA("BasePart") then
									b8.AssemblyLinearVelocity = _V3.zero
									b8.AssemblyAngularVelocity = _V3.zero
								end
							end
							return _T
						end
						function bM.restoreCanCollide(b4)
							local b5 = b4 or bT()
							if b5 then
								for _, b6 in _ip(b5:GetDescendants()) do
									if b6:IsA("BasePart") then
										if M3.SavedCollide[b6] ~= nil then
											b6.CanCollide = M3.SavedCollide[b6]
										elseif b6.Name ~= "HumanoidRootPart" then
											b6.CanCollide = (
												b6.Name == "Head"
												or b6.Name == "Torso"
												or b6.Name == "UpperTorso"
												or b6.Name == "LowerTorso"
											)
										end
									end
								end
							end
							table.clear(M3.SavedCollide)
							table.clear(M3.CachedParts)
							M3.CachedPartsChar = nil
							M3.CachedPartsAt = 0
						end
						function bM.snapRootCFrame(b4, b5, b6)
							local b7 = bT()
							local b8 = bU(b7)
							if not b8 or not b4 then
								return _F
							end
							local cf = _tf(b4) == "CFrame" and b4 or _cf(b4)
							if b6 and b6 > 0 then
								bM.grantNoFallWindow(b6)
							else
								bM.grantNoFallWindow(2.5)
							end
							b8.CFrame = cf
							if b5 ~= _F then
								b8.AssemblyLinearVelocity = _V3.zero
								b8.AssemblyAngularVelocity = _V3.zero
							end
							return _T
						end
						function bM.faceTargetHorizontal(b4, b5)
							local b6 = b4 or bU()
							if not b6 or _tf(b5) ~= "Vector3" then
								return _F
							end
							local b7 = _vn(b5.X, b6.Position.Y, b5.Z)
							if (b7 - b6.Position).Magnitude > 0.01 then
								b6.CFrame = _CF.lookAt(b6.Position, b7)
							end
							return _T
						end
						function bM.getOpalClearPosition(b4, b5)
							local b6 = bU()
							if not b6 or _tf(b4) ~= "Vector3" then
								return nil
							end
							local b7 = b6.Position - b4
							if b7.Magnitude < 0.1 then
								b7 = _vn(1, 0, 0)
							end
							return _vn(b4.X, b6.Position.Y, b4.Z) + b7.Unit * (b5 or 12)
						end
						function bM.canActMove()
							local b4 = bT()
							if not b4 then
								return _F
							end
							local b5 = bz.ParryBlockers
								or {
									"Grabbed",
									"Climbing",
									"ClimbCoolDown",
									"ManaStop",
									"SpellBlocking",
									"ActiveCast",
									"Stun",
								}
							for _, b6 in _ip(b5) do
								if b4:FindFirstChild(b6) then
									return _F
								end
							end
							if bH:HasTag(b4, "Knocked") or bH:HasTag(b4, "Unconscious") then
								return _F
							end
							return _T
						end
						function bM.clearBoostsMatching(b4, b5)
							local b6 = b4 or bT()
							if not b6 then
								return 0
							end
							local b7 = b6:FindFirstChild("Boosts")
							if not b7 then
								return 0
							end
							local b8 = 0
							for _, b9 in _ip(b7:GetChildren()) do
								if type(b5) == "function" and b5(b9) then
									_pc(b9.Destroy, b9)
									b8 += 1
								end
							end
							return b8
						end
					end
					do
						function bM.getDesiredSpeed()
							if bY("SpeedBoost", _F) then
								local b4 = _tn(bY("SpeedBoostValue", 20)) or 20
								if not bY("BlatantMode", _F) then
									b4 = _mn(b4, 20)
								end
								return b4
							end
							return 0
						end
						function bM.enforceSpeedCap(b4)
							local b5 = _tn(b4) or 16
							if not bY("BlatantMode", _F) and b5 > 20 then
								bZ("SpeedBoostValue", 20)
								local b6 = bR()
								if b6 - M3.LastSpeedLimitNotifyAt > 2 then
									M3.LastSpeedLimitNotifyAt = b6
									bP("Katalyst", "Speed limited to 20 (Blatant Mode off)", 3)
								end
								b5 = 20
							else
								bt.SpeedBoostValue = b5
							end
							if bY("SpeedBoost", _F) and M3.SpeedBuffObj and M3.SpeedBuffObj.Parent then
								M3.SpeedBuffObj.Value = b5
							end
							return b5
						end
						function bM.enforceGelidusCap(b4)
							local b5 = _tn(b4) or 110
							if not bY("BlatantMode", _F) and b5 > 110 then
								bZ("GelidusSpeed", 110)
								local b6 = bR()
								if b6 - M3.LastGelidusLimitNotifyAt > 2 then
									M3.LastGelidusLimitNotifyAt = b6
									bP("Katalyst", "Gelidus speed limited to 110 (Blatant Mode off)", 3)
								end
								b5 = 110
							else
								bt.GelidusSpeed = b5
							end
							return b5
						end
						function bM.applySpeedBoost(b4)
							local b5 = b4 or bT()
							if not b5 then
								return nil
							end
							local b6 = b5:FindFirstChild("Boosts")
							if not b6 then
								return nil
							end
							if M3.SpeedBuffObj and M3.SpeedBuffObj.Parent == b6 then
								M3.SpeedBuffObj.Value = bM.getDesiredSpeed()
								return M3.SpeedBuffObj
							end
							if M3.SpeedBuffObj and M3.SpeedBuffObj.Parent then
								_pc(M3.SpeedBuffObj.Destroy, M3.SpeedBuffObj)
							end
							local b7 = _iw("IntValue")
							b7.Name = "SpeedBoost"
							b7.Value = bM.getDesiredSpeed()
							b7:SetAttribute("ZeroSpeedBuff", _T)
							b7.Parent = b6
							M3.SpeedBuffObj = b7
							return b7
						end
						function bM.removeSpeedBoost()
							if M3.SpeedBuffObj and M3.SpeedBuffObj.Parent then
								_pc(M3.SpeedBuffObj.Destroy, M3.SpeedBuffObj)
							end
							M3.SpeedBuffObj = nil
							local b4 = bV()
							if b4 then
								b4.WalkSpeed = 16
							end
						end
						function bM.setWalkSpeed(on, b4)
							local b5 = bV()
							if on == _F then
								bM.removeSpeedBoost()
								if b5 then
									b5.WalkSpeed = 16
								end
								return
							end
							local b6 = _mc(_tn(b4) or 16, 0, 500)
							if not bY("BlatantMode", _F) then
								b6 = _mn(b6, 20)
							end
							if b5 then
								b5.WalkSpeed = b6
							end
						end
						function bM.applyClimbBoost(b4)
							local b5 = b4 or bT()
							if not b5 then
								return nil
							end
							local b6 = b5:FindFirstChild("Boosts")
							if not b6 then
								return nil
							end
							local b7 = _tn(bY("ClimbBoostValue", 35)) or 35
							if not bY("BlatantMode", _F) then
								b7 = _mn(b7, 40)
							end
							if M3.ClimbBuffObj and M3.ClimbBuffObj.Parent == b6 then
								M3.ClimbBuffObj.Value = b7
								return M3.ClimbBuffObj
							end
							if M3.ClimbBuffObj and M3.ClimbBuffObj.Parent then
								_pc(M3.ClimbBuffObj.Destroy, M3.ClimbBuffObj)
							end
							local cb = _iw("NumberValue")
							cb.Name = "ClimbBoost"
							cb.Value = b7
							cb:SetAttribute("MyClimbBuff", _T)
							cb.Parent = b6
							M3.ClimbBuffObj = cb
							return cb
						end
						function bM.removeClimbBoost()
							if M3.ClimbBuffObj and M3.ClimbBuffObj.Parent then
								_pc(M3.ClimbBuffObj.Destroy, M3.ClimbBuffObj)
							end
							M3.ClimbBuffObj = nil
						end
						function bM.stopFlight()
							if M3.FlightBV and M3.FlightBV.Parent then
								_pc(M3.FlightBV.Destroy, M3.FlightBV)
							end
							M3.FlightBV = nil
							M3.FlightWasActive = _F
							local b4 = bU()
							if b4 then
								b4.AssemblyLinearVelocity = _V3.zero
								b4.AssemblyAngularVelocity = _V3.zero
							end
						end
						function bM.stepFlight(dt)
							local b4 = bY("BetterFlight", _F) or bY("Flight", _F)
							if not b4 then
								if M3.FlightWasActive then
									bM.stopFlight()
								end
								return
							end
							local b5 = bU()
							local ws = bQ()
							local b6 = ws and ws.CurrentCamera
							if not b5 or not b6 then
								return
							end
							M3.FlightWasActive = _T
							bM.grantNoFallWindow(1.5)
							if not M3.FlightBV or M3.FlightBV.Parent ~= b5 then
								local b7 = b5:FindFirstChild("_ZeroFlight")
								if b7 and b7:IsA("BodyVelocity") then
									M3.FlightBV = b7
								else
									local bv = _iw("BodyVelocity")
									bv.Name = "_ZeroFlight"
									bv.MaxForce = _vn(1e5, 1e5, 1e5)
									bv.P = 12500
									bv.Parent = b5
									M3.FlightBV = bv
								end
							end
							local b7 = _V3.zero
							if bS() and not bF:GetFocusedTextBox() then
								if bF:IsKeyDown(Enum.KeyCode.W) then
									b7 += b6.CFrame.LookVector
								end
								if bF:IsKeyDown(Enum.KeyCode.S) then
									b7 -= b6.CFrame.LookVector
								end
								if bF:IsKeyDown(Enum.KeyCode.A) then
									b7 -= b6.CFrame.RightVector
								end
								if bF:IsKeyDown(Enum.KeyCode.D) then
									b7 += b6.CFrame.RightVector
								end
								if bF:IsKeyDown(Enum.KeyCode.Space) then
									b7 += _vn(0, 1, 0)
								end
								if bF:IsKeyDown(Enum.KeyCode.LeftControl) then
									b7 -= _vn(0, 1, 0)
								end
							end
							local b8 = _tn(bY("FlightSpeed", 85)) or 85
							if bY("Fling", _F) and bY("BlatantMode", _F) then
								local b9 = _tn(bY("FlingSpeed", 120)) or 120
								b5.AssemblyAngularVelocity = _vn(0, b9, 0)
								b8 = _mx(b8, b9)
							end
							M3.FlightBV.Velocity = (b7.Magnitude > 0 and b7.Unit or _V3.zero) * b8
							local b9 = bV()
							if b9 then
								b9:ChangeState(Enum.HumanoidStateType.Freefall)
							end
						end
						function bM.stopAirWalk()
							if M3.AirWalkPart and M3.AirWalkPart.Parent then
								_pc(M3.AirWalkPart.Destroy, M3.AirWalkPart)
							end
							M3.AirWalkPart = nil
							M3.AirWalkY = nil
						end
						function bM.stepAirWalk(dt)
							if not bY("AirWalk", _F) then
								if M3.AirWalkPart then
									bM.stopAirWalk()
								end
								return
							end
							local b4 = bU()
							local ws = bQ()
							if not b4 or not ws then
								return
							end
							if not M3.AirWalkPart or not M3.AirWalkPart.Parent then
								local b5 = _iw("Part")
								b5.Name = "_ZeroAirWalk"
								b5.Anchored = _T
								b5.CanCollide = _T
								b5.CanQuery = _F
								b5.CanTouch = _F
								b5.Transparency = 1
								b5.Size = _vn(24, 1.5, 24)
								b5.Parent = ws
								M3.AirWalkPart = b5
								M3.AirWalkY = b4.Position.Y - 3.6
							end
							local b5 = _tn(bY("AirWalkHeight", 0)) or 0
							if bS() and not bF:GetFocusedTextBox() then
								if bF:IsKeyDown(Enum.KeyCode.Space) then
									M3.AirWalkY += 28 * _mc(dt or 0.016, 0.005, 0.1)
								elseif bF:IsKeyDown(Enum.KeyCode.LeftControl) then
									M3.AirWalkY -= 28 * _mc(dt or 0.016, 0.005, 0.1)
								end
							end
							if not M3.AirWalkY then
								M3.AirWalkY = b4.Position.Y - 3.6
							end
							M3.AirWalkPart.CFrame = _cf(b4.Position.X, M3.AirWalkY + b5, b4.Position.Z)
							bM.grantNoFallWindow(1.0)
						end
						function bM.stopWaterWalk()
							if M3.WaterWalkPart and M3.WaterWalkPart.Parent then
								_pc(M3.WaterWalkPart.Destroy, M3.WaterWalkPart)
							end
							M3.WaterWalkPart = nil
						end
						function bM.stepWaterWalk()
							if not bY("WaterWalk", _F) then
								if M3.WaterWalkPart then
									bM.stopWaterWalk()
								end
								return
							end
							local b4 = bU()
							local ws = bQ()
							local b5 = ws and ws:FindFirstChildOfClass("Terrain")
							if not b4 or not ws then
								return
							end
							local b6 = _F
							local b7 = b4.Position.Y - 3.2
							if b5 then
								local p = b4.Position
								local b8 = Region3.new(_vn(p.X - 4, p.Y - 8, p.Z - 4), _vn(p.X + 4, p.Y + 4, p.Z + 4))
									:ExpandToGrid(4)
								local b9, b_ = _pc(b5.ReadVoxels, b5, b8, 4)
								if b9 and type(b_) == "table" and b_.Size then
									local sx, sy, sz = b_.Size.X, b_.Size.Y, b_.Size.Z
									local cc = b8.CFrame.Position.Y - b8.Size.Y * 0.5
									for ix = 1, sx do
										for iy = 1, sy do
											for iz = 1, sz do
												if b_[ix][iy][iz] == Enum.Material.Water then
													b6 = _T
													local ce = cc + iy * 4
													if ce > b7 then
														b7 = ce
													end
												end
											end
										end
									end
								end
							end
							if not b6 then
								local rp = _RP.new()
								rp.FilterType = Enum.RaycastFilterType.Exclude
								rp.FilterDescendantsInstances = { bT(), M3.WaterWalkPart }
								local b8 = ws:Raycast(b4.Position + _vn(0, 2, 0), _vn(0, -14, 0), rp)
								if
									b8
									and b8.Instance
									and (b8.Material == Enum.Material.Water or b8.Instance.Name:lower():find("water"))
								then
									b6 = _T
									b7 = b8.Position.Y
								end
							end
							if b6 then
								if not M3.WaterWalkPart or not M3.WaterWalkPart.Parent then
									local wp = _iw("Part")
									wp.Name = "_ZeroWaterWalk"
									wp.Anchored = _T
									wp.CanCollide = _T
									wp.CanQuery = _F
									wp.CanTouch = _F
									wp.Transparency = 1
									wp.Size = _vn(18, 1.2, 18)
									wp.Parent = ws
									M3.WaterWalkPart = wp
								end
								M3.WaterWalkPart.CFrame = _cf(b4.Position.X, b7 - 0.6, b4.Position.Z)
								if b4.Position.Y < b7 + 1.5 then
									b4.CFrame = _cf(b4.Position.X, b7 + 2.8, b4.Position.Z) * b4.CFrame.Rotation
									local b8 = b4.AssemblyLinearVelocity
									if b8.Y < 0 then
										b4.AssemblyLinearVelocity = _vn(b8.X, 0, b8.Z)
									end
								end
							elseif M3.WaterWalkPart then
								M3.WaterWalkPart.CFrame = _cf(0, -5000, 0)
							end
						end
						function bM.stepSpiderAndClimb()
							local b4 = bT()
							local b5 = bU(b4)
							local b6 = bV(b4)
							if not b4 or not b5 or not b6 then
								return
							end
							if bY("ClimbBoost", _F) then
								bM.applyClimbBoost(b4)
								if b6:GetState() == Enum.HumanoidStateType.Climbing then
									local b7 = _tn(bY("ClimbBoostValue", 35)) or 35
									if not bY("BlatantMode", _F) then
										b7 = _mn(b7, 40)
									end
									if bS() and bF:IsKeyDown(Enum.KeyCode.W) then
										b5.AssemblyLinearVelocity =
											_vn(b5.AssemblyLinearVelocity.X, b7, b5.AssemblyLinearVelocity.Z)
									end
								end
							elseif M3.ClimbBuffObj then
								bM.removeClimbBoost()
							end
							if bY("SpiderClimb", _F) then
								local ws = bQ()
								if ws and bS() and not bF:GetFocusedTextBox() then
									local b7 = bF:IsKeyDown(Enum.KeyCode.W) or b6.MoveDirection.Magnitude > 0.1
									if b7 then
										local rp = _RP.new()
										rp.FilterType = Enum.RaycastFilterType.Exclude
										rp.FilterDescendantsInstances = { b4 }
										local b8 = ws:Raycast(b5.Position, b5.CFrame.LookVector * 3.4, rp)
										if b8 and b8.Instance and b8.Instance.CanCollide then
											local b9 = bY("ClimbBoost", _F) and (_tn(bY("ClimbBoostValue", 35)) or 35)
												or 28
											if not bY("BlatantMode", _F) then
												b9 = _mn(b9, 40)
											end
											b5.AssemblyLinearVelocity =
												_vn(b5.AssemblyLinearVelocity.X, b9, b5.AssemblyLinearVelocity.Z)
											b6:ChangeState(Enum.HumanoidStateType.Climbing)
											bM.grantNoFallWindow(1.0)
											M3.SpiderActive = _T
											return
										end
									end
								end
							end
							M3.SpiderActive = _F
						end
						function bM.stepBunnyhop()
							if not bY("Bunnyhop", _F) then
								return
							end
							local b4 = bV()
							local b5 = bU()
							if not b4 or not b5 or b4.Health <= 0 then
								return
							end
							if bS() and not bF:GetFocusedTextBox() and b4.MoveDirection.Magnitude > 0.05 then
								if b4.FloorMaterial ~= Enum.Material.Air then
									b4.Jump = _T
									local b6 = b4.MoveDirection.Unit
									local b7 = b5.AssemblyLinearVelocity
									local b8 = _vn(b7.X, 0, b7.Z).Magnitude
									local b9 = _mx(b8, b4.WalkSpeed * 1.15)
									if not bY("BlatantMode", _F) then
										b9 = _mn(b9, 32)
									else
										b9 = _mn(b9, 90)
									end
									b5.AssemblyLinearVelocity = _vn(b6.X * b9, _mx(b7.Y, 36), b6.Z * b9)
								end
							end
						end
						function bM.triggerKnockDash()
							local b4 = bR()
							if b4 - M3.LastKnockDashAt < 0.35 then
								return _F
							end
							local b5 = bT()
							local b6 = bU(b5)
							local ws = bQ()
							local b7 = ws and ws.CurrentCamera
							if not b6 or not b7 then
								return _F
							end
							M3.LastKnockDashAt = b4
							local b8 = _tn(bY("KnockDashPower", 95)) or 95
							if not bY("BlatantMode", _F) then
								b8 = _mn(b8, 70)
							end
							local b9 = b7.CFrame.LookVector
							local b_ = _vn(b9.X, 0, b9.Z)
							local cc = b_.Magnitude > 0.05 and b_.Unit or b6.CFrame.LookVector
							bM.grantNoFallWindow(2.0)
							b6.AssemblyLinearVelocity = cc * b8 + _vn(0, 18, 0)
							return _T
						end
						function bM.flingSelf()
							local b4 = bU()
							if not b4 then
								bP("Katalyst", "Fling failed: no character", 3)
								return _F
							end
							bM.grantNoFallWindow(4.0)
							b4.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							return _T
						end
						function bM.isChairTool(b4)
							if not b4 or not b4:IsA("Tool") then
								return _F
							end
							local b5 = b4:GetAttribute("ToolType")
							if b5 ~= nil then
								return _ts(b5):lower() == "chair"
							end
							local b6 = b4:FindFirstChild("ToolType")
							if b6 and b6:IsA("ValueBase") then
								return _ts(b6.Value):lower() == "chair"
							end
							local b7 = b4:FindFirstChild("Sit", _T)
							return b7 ~= nil and b7:IsA("Animation")
						end
						function bM.isSittingInChair()
							local b4 = bT()
							if not b4 then
								return _F
							end
							local b5 = b4:FindFirstChild("Chair") or b4:FindFirstChild("Hcjby")
							if b5 then
								local b6 = b5:FindFirstChild("Seat", _T)
								if not b6 then
									return _T
								end
								return b6:FindFirstChild("ChairWeld") ~= nil
							end
							local b6 = bV(b4)
							return b6 ~= nil and b6.Sit == _T
						end
						function bM.stepSitRagdollSpin(dt)
							local b4 = bV()
							local b5 = bU()
							if bY("SitMode", _F) and b4 then
								if not b4.Sit then
									b4.Sit = _T
								end
							end
							if bY("RagdollMode", _F) and b4 then
								if not b4.PlatformStand then
									b4.PlatformStand = _T
								end
								M3.RagdollLoopRunning = _T
							elseif M3.RagdollLoopRunning and b4 then
								M3.RagdollLoopRunning = _F
								b4.PlatformStand = _F
							end
							if bY("SpinMode", _F) and b5 then
								local b6 = _tn(bY("SpinSpeed", 25)) or 25
								M3.SpinAngle = (M3.SpinAngle + b6 * (dt or 0.016)) % (math.pi * 2)
								b5.CFrame = _cf(b5.Position) * _ca(0, M3.SpinAngle, 0)
							end
						end
						local function b4(b5)
							if M3.BoostsConn then
								_pc(M3.BoostsConn.Disconnect, M3.BoostsConn)
								M3.BoostsConn = nil
							end
							if not b5 then
								return
							end
							_tks(function()
								local b6 = b5:WaitForChild("Boosts", 10)
								if not b6 or M3.Unloaded then
									return
								end
								if bY("SpeedBoost", _F) then
									bM.applySpeedBoost(b5)
								end
								if bY("ClimbBoost", _F) then
									bM.applyClimbBoost(b5)
								end
							end)
						end
						if bK then
							if bK.Character then
								b4(bK.Character)
							end
							M3.CharAddedConn = bK.CharacterAdded:Connect(function(b5)
								M3.CachedPartsChar = nil
								M3.CachedPartsAt = 0
								table.clear(M3.CachedParts)
								table.clear(M3.SavedCollide)
								M3.AirWalkY = nil
								b4(b5)
							end)
						end
						_tin(S.StepHooks, {
							name = "Mod03_MovementLoop",
							fn = function(dt)
								if M3.Unloaded or S.Unloaded then
									return
								end
								local b5 = bT()
								local b6 = bV(b5)
								if bY("SpeedBoost", _F) then
									local b7 = bM.getDesiredSpeed()
									if b6 and b6.Health > 0 then
										b6.WalkSpeed = b7
									end
									if b5 and b5:FindFirstChild("Boosts") then
										bM.applySpeedBoost(b5)
									end
								elseif M3.SpeedBuffObj then
									bM.removeSpeedBoost()
								end
								if bY("Noclip", _F) and b5 then
									bM.noclip(b5, M3.NoclipVelZero)
								elseif next(M3.SavedCollide) ~= nil then
									bM.restoreCanCollide(b5)
								end
								bM.stepFlight(dt)
								bM.stepAirWalk(dt)
								bM.stepWaterWalk()
								bM.stepSpiderAndClimb()
								bM.stepBunnyhop()
								bM.stepSitRagdollSpin(dt)
							end,
						})
					end
					do
						function bM.grantNoFallWindow(b4)
							local b5 = _tn(b4) or 2.5
							local b6 = bR() + b5
							if (bt.NoFallUntil or 0) < b6 then
								bt.NoFallUntil = b6
							end
							return bt.NoFallUntil
						end
						function bM.fireRotFallKnock()
							local b4 = bT()
							local b5 = bV(b4)
							local b6 = bU(b4)
							local b7 = b5 and b5.Health or 0
							M3.FireFallCounter += 1
							local id = M3.FireFallCounter
							if type(bA.fireFallDamage) == "function" then
								local ok = bA.fireFallDamage(2.39, "rotbot")
								if not ok then
									bP("Katalyst", "Rot Bot: ApplyFallDamage unavailable (KeyHandler off?)", 4)
									return _F
								end
								_tkd(0.8, function()
									local b8 = bT()
									local b9 = bV(b8)
									local b_ = b9 and b9.Health or 0
									local cc = b_ - b7
									local ce = b6 and _ts(b6.AssemblyLinearVelocity) or "nil"
									print(
										_sf(
											"[Katalyst] fireFall[%d] vel=%s | hp %.1f -> %.1f (delta %.1f)",
											id,
											ce,
											b7,
											b_,
											cc
										)
									)
								end)
								return _T
							end
							bP("Katalyst", "Rot Bot: ApplyFallDamage helper missing", 4)
							return _F
						end
						function bM.setKillBricks(b4)
							bt.NoKillBricks = b4 == _T
							local ws = bQ()
							if not ws then
								return 0
							end
							local b5 = ws:FindFirstChild("Map") or ws
							local b6 = 0
							if b4 then
								for _, b7 in _ip(b5:GetDescendants()) do
									if
										b7:IsA("BasePart")
										and (
											b7:FindFirstChildOfClass("TouchTransmitter")
											or b7:FindFirstChild("TouchInterest")
										)
									then
										if M3.SavedKillBricks[b7] == nil then
											M3.SavedKillBricks[b7] = b7.CanTouch
										end
										b7.CanTouch = _F
										b6 += 1
									end
								end
								if not M3.KillBrickWatcher then
									M3.KillBrickWatcher = b5.DescendantAdded:Connect(function(b7)
										if not M3.Unloaded and bY("NoKillBricks", _F) and b7:IsA("BasePart") then
											if
												b7:FindFirstChildOfClass("TouchTransmitter")
												or b7:FindFirstChild("TouchInterest")
											then
												if M3.SavedKillBricks[b7] == nil then
													M3.SavedKillBricks[b7] = b7.CanTouch
												end
												b7.CanTouch = _F
											end
										end
									end)
								end
							else
								if M3.KillBrickWatcher then
									_pc(M3.KillBrickWatcher.Disconnect, M3.KillBrickWatcher)
									M3.KillBrickWatcher = nil
								end
								for b7, b8 in _pr(M3.SavedKillBricks) do
									if b7 and b7.Parent then
										_pc(function()
											b7.CanTouch = b8
										end)
										b6 += 1
									end
								end
								table.clear(M3.SavedKillBricks)
							end
							return b6
						end
						local b4 = { OrderField = _T, PurityField = _T, MageField = _T }
						function bM.setOrderlyBarriers(b5)
							bt.NoOrderlyBarriers = b5 == _T
							local ws = bQ()
							if not ws then
								return 0
							end
							local b6 = ws:FindFirstChild("Map") or ws
							local b7 = 0
							if b5 then
								for _, b8 in _ip({ b6, ws }) do
									for _, b9 in _ip(b8:GetDescendants()) do
										if b9:IsA("BasePart") and b4[b9.Name] then
											if M3.SavedBarriers[b9] == nil then
												M3.SavedBarriers[b9] = b9.CanCollide
											end
											b9.CanCollide = _F
											b7 += 1
										end
									end
								end
								if not M3.BarrierWatcher then
									M3.BarrierWatcher = ws.DescendantAdded:Connect(function(b8)
										if
											not M3.Unloaded
											and bY("NoOrderlyBarriers", _F)
											and b8:IsA("BasePart")
											and b4[b8.Name]
										then
											if M3.SavedBarriers[b8] == nil then
												M3.SavedBarriers[b8] = b8.CanCollide
											end
											b8.CanCollide = _F
										end
									end)
								end
							else
								if M3.BarrierWatcher then
									_pc(M3.BarrierWatcher.Disconnect, M3.BarrierWatcher)
									M3.BarrierWatcher = nil
								end
								for b8, b9 in _pr(M3.SavedBarriers) do
									if b8 and b8.Parent then
										_pc(function()
											b8.CanCollide = b9
										end)
										b7 += 1
									end
								end
								table.clear(M3.SavedBarriers)
							end
							return b7
						end
						function bM.freecamInputFilter(_, _, b5)
							local b6 = bY("FreecamKeybind", "None")
							if b6 and b6 ~= "None" and b5 and b5.KeyCode == Enum.KeyCode[b6] then
								return Enum.ContextActionResult.Pass
							end
							if bS() and not bF:GetFocusedTextBox() then
								return Enum.ContextActionResult.Pass
							end
							return Enum.ContextActionResult.Sink
						end
						function bM.restoreCamera()
							if M3.FreecamActionBound then
								_pc(bJ.UnbindAction, bJ, "ZeroFreecamSink")
								M3.FreecamActionBound = _F
							end
							_pc(function()
								bF.MouseBehavior = Enum.MouseBehavior.Default
							end)
							local ws = bQ()
							local b5 = ws and ws.CurrentCamera
							if b5 then
								b5.CameraType = Enum.CameraType.Custom
								local b6 = bV()
								if b6 then
									b5.CameraSubject = b6
								end
								if M3.OrigFOV then
									b5.FieldOfView = M3.OrigFOV
								end
							end
							if bK and M3.OrigMaxZoom then
								_pc(function()
									bK.CameraMaxZoomDistance = M3.OrigMaxZoom
								end)
							end
							M3.FreecamWasActive = _F
							M3.FreecamCF = nil
						end
						_tin(S.StepHooks, {
							name = "Mod03_ProtectionsAndCamera",
							fn = function(dt)
								if M3.Unloaded or S.Unloaded then
									return
								end
								local b5 = bT()
								local b6 = bU(b5)
								local ws = bQ()
								if bE then
									local b7 = { NoBlindness = "Blindness", NoBlur = "Blur", NoSanity = "Sanity" }
									for b8, b9 in _pr(b7) do
										if bY(b8, _F) then
											local b_ = bE:FindFirstChild(b9)
											if b_ and b_:IsA("PostEffect") then
												b_.Enabled = _F
											end
										end
									end
									if bY("NoBlur", _F) then
										for _, b8 in _ip(bE:GetChildren()) do
											if b8:IsA("BlurEffect") and b8.Enabled then
												b8.Enabled = _F
											end
										end
									end
								end
								if b5 then
									if bY("TemperatureLock", _F) then
										local b7 = b5:FindFirstChild("GeliFreezing")
										if b7 then
											_pc(b7.Destroy, b7)
										end
										local b8 = b5:FindFirstChild("IceCase")
										if b8 then
											_pc(b8.Destroy, b8)
										end
										if b5:FindFirstChild("FlightOk") and os.clock() > M3.TempLockUntil then
											M3.TempLockUntil = os.clock() + math.random(60, 85)
										end
									end
									if bY("FireProtection", _F) then
										for _, b7 in _ip({ "Burning", "Fire", "OnFire" }) do
											local f = b5:FindFirstChild(b7)
											if f then
												_pc(f.Destroy, f)
											end
										end
									end
									if bY("NoInsane", _F) or bY("NoSanity", _F) then
										for _, b7 in _ip({ "Insane", "Insanity", "Confused" }) do
											local b8 = b5:FindFirstChild(b7)
											if b8 then
												_pc(b8.Destroy, b8)
											end
										end
									end
									if bY("NoMobTrigger", _F) then
										for _, b7 in _ip(b5:GetChildren()) do
											if b7.Name == "Aggro" or b7.Name == "MobTarget" then
												_pc(b7.Destroy, b7)
											end
										end
									end
								end
								if bY("NoOrderlyBarriers", _F) and not M3.BarrierWatcher then
									bM.setOrderlyBarriers(_T)
								end
								if bY("NoKillBricks", _F) and not M3.KillBrickWatcher then
									bM.setKillBricks(_T)
								end
								if bY("VoidGuard", _F) and b6 and ws then
									local b7 = (ws.FallenPartsDestroyHeight or -500) + 65
									if b6.Position.Y < b7 then
										local b8 = bz.Locations["Central Sanctuary"]
											or _cf(b6.Position.X, b7 + 120, b6.Position.Z)
										bM.snapRootCFrame(b8, _T, 3.0)
										bP("Katalyst", "Void Guard rescued you from falling into the void", 3)
									end
								end
								local b7 = ws and ws.CurrentCamera
								if b7 then
									if M3.OrigFOV == nil then
										M3.OrigFOV = b7.FieldOfView
										bt.OrigFOV = bt.OrigFOV or M3.OrigFOV
									end
									if bY("FOVChanger", _F) then
										b7.FieldOfView = _tn(bY("FOVAngle", 70)) or 70
									end
									if bY("Freecam", _F) then
										M3.FreecamWasActive = _T
										if not M3.FreecamCF then
											M3.FreecamCF = b7.CFrame
										end
										if bY("FreecamMoveCharacter", _F) and b6 then
											bM.grantNoFallWindow(1.0)
											b6.CFrame = _cf(b7.CFrame.Position)
											b6.AssemblyLinearVelocity = _V3.zero
										end
									elseif M3.FreecamWasActive then
										M3.FreecamWasActive = _F
										M3.FreecamCF = nil
									end
								end
								if bK then
									if bY("InfiniteZoom", _F) then
										if M3.OrigMaxZoom == nil then
											M3.OrigMaxZoom = bK.CameraMaxZoomDistance
										end
										bK.CameraMaxZoomDistance = 100000
									elseif M3.OrigMaxZoom ~= nil then
										bK.CameraMaxZoomDistance = M3.OrigMaxZoom
										M3.OrigMaxZoom = nil
									end
								end
							end,
						})
					end
					do
						function bM.playerByName(b4)
							local b5 = b0(b4):lower()
							if b5 == "" or not bB then
								return nil
							end
							local b6 = nil
							local b7 = nil
							for _, b8 in _ip(bB:GetPlayers()) do
								if b8 ~= bK then
									local nm = _ts(b8.Name or ""):lower()
									local dn = _ts(b8.DisplayName or ""):lower()
									if nm == b5 or dn == b5 then
										return b8
									end
									if not b6 and (nm:sub(1, #b5) == b5 or dn:sub(1, #b5) == b5) then
										b6 = b8
									end
									if not b7 and (nm:find(b5, 1, _T) or dn:find(b5, 1, _T)) then
										b7 = b8
									end
								end
							end
							return b6 or b7
						end
						function bM.playerPos(b4)
							local b5 = bM.playerByName(b4)
							if not b5 or not b5.Character then
								return nil
							end
							local b6 = b5.Character:FindFirstChild("HumanoidRootPart")
							return b6 and b6.Position or nil
						end
						function bM.nearestModel(b4, b5, b6)
							if not b4 then
								return nil, nil
							end
							local b7, b8 = nil, nil
							for _, b9 in _ip(b4:GetChildren()) do
								if b9.Name == b5 then
									local b_ = b9:FindFirstChild("HumanoidRootPart")
									if not b_ and b9:IsA("BasePart") then
										b_ = b9
									end
									if not b_ then
										b_ = b9:FindFirstChildWhichIsA("BasePart")
									end
									if b_ then
										local cc = (b_.Position - b6).Magnitude
										if not b8 or cc < b8 then
											b8 = cc
											b7 = b9
										end
									end
								end
							end
							return b7, b8
						end
						function bM.getNpcId(b4)
							if not b4 then
								return nil
							end
							return b4:GetAttribute("NPCID") or b4:GetAttribute("npcId") or b4:GetAttribute("NpcName")
						end
						function bM.getXenyariPos()
							local ws = bQ()
							local b4 = ws and ws:FindFirstChild("NPCs")
							local b5 = b4 and b4:FindFirstChild("Xenyari")
							local b6 = b5 and b5:FindFirstChild("HumanoidRootPart")
							return b6 and b6.Position or nil
						end
						function bM.getYaaldaPos()
							local ws = bQ()
							local b4 = ws and ws:FindFirstChild("NPCs")
							local b5 = b4 and b4:FindFirstChild("Yaalda")
							local b6 = b5 and b5:FindFirstChild("HumanoidRootPart")
							return b6 and b6.Position or nil
						end
						function bM.getNearestBountyOfficer(b4)
							local ws = bQ()
							local b5 = ws and ws:FindFirstChild("NPCs")
							local b6 = bU()
							if not b5 or not b6 then
								return nil
							end
							local b7, b8 = bM.nearestModel(b5, "Bounty Officer", b6.Position)
							if b7 and b8 and b8 <= (b4 or 150) then
								return b7
							end
							return nil
						end
						function bM.getCurrentArea(b4)
							local ws = bQ()
							local b5 = ws and ws:FindFirstChild("AreaMarkers")
							if not b5 then
								return "None"
							end
							local b6 = _tf(b4) == "Vector3" and b4 or (b4 and b4.Position)
							if not b6 then
								local b7 = bU()
								b6 = b7 and b7.Position
							end
							if not b6 then
								return "None"
							end
							local b7 = "None"
							local b8 = math.huge
							for _, m in _ip(b5:GetChildren()) do
								if m:IsA("BasePart") then
									local d = b6 - m.Position
									local sq = d.X * d.X + d.Y * d.Y + d.Z * d.Z
									if sq < b8 then
										b8 = sq
										b7 = m.Name
									end
								end
							end
							return b7
						end
						function bM.getQuantizedArea(b4)
							if _tf(b4) ~= "Vector3" then
								return ""
							end
							local b5 = _sf("%d_%d_%d", b4.X // 4, b4.Y // 4, b4.Z // 4)
							if M3.AreaCache[b5] ~= nil then
								return M3.AreaCache[b5]
							end
							local b6 = bM.getCurrentArea(b4)
							if b6 == "None" then
								b6 = ""
							end
							M3.AreaCache[b5] = b6
							return b6
						end
						function bM.hasNearbyNonAlly(b4, b5)
							if not bB or type(b4) ~= "table" then
								return nil
							end
							local b6 = b5 or 120
							for _, b7 in _ip(bB:GetPlayers()) do
								if b7 ~= bK and not (type(bA.isAlly) == "function" and bA.isAlly(b7)) then
									local b8 = b7.Character and b7.Character:FindFirstChild("HumanoidRootPart")
									if b8 then
										for _, pt in _ip(b4) do
											if (b8.Position - pt).Magnitude <= b6 then
												return b7.Name
											end
										end
									end
								end
							end
							return nil
						end
						function bM.resolveDestination(b4)
							if _tf(b4) == "CFrame" then
								return b4
							end
							if _tf(b4) == "Vector3" then
								return _cf(b4)
							end
							local b5 = b0(b4)
							if b5 == "" then
								return nil
							end
							if bz.Locations and bz.Locations[b5] then
								return bz.Locations[b5]
							end
							local tr = bz.Trainers and bz.Trainers[b5]
							if tr then
								if tr.liveLookup then
									local ws = bQ()
									local b6 = ws and ws:FindFirstChild("NPCs")
									local b7 = b6 and b6:FindFirstChild(tr.npcName)
									local b8 = b7
										and (
											b7:FindFirstChild("HumanoidRootPart")
											or b7:FindFirstChildWhichIsA("BasePart")
										)
									if b8 then
										return _cf(b8.Position + _vn(0, 2, 4))
									end
								end
								return tr.cf
							end
							local b6 = bM.canonicalInn(b5)
							if b6 and bz.KheiInns[b6] and bz.KheiInns[b6].at then
								return _cf(bz.KheiInns[b6].at)
							end
							local b7 = bM.playerPos(b5)
							if b7 then
								return _cf(b7 + _vn(0, 3, 3))
							end
							return nil
						end
						function bM.tweenTo(b4, b5, b6)
							local cf = bM.resolveDestination(b4)
							local b7 = bT()
							local b8 = bU(b7)
							if not cf or not b8 then
								return _F
							end
							local b9 = (b8.Position - cf.Position).Magnitude
							if b9 <= 5 then
								return _T
							end
							if not bY("BlatantMode", _F) and b9 > 200 then
								bP("Katalyst", _sf("Refused a %.0f-stud tween (enable Blatant Mode)", b9), 3)
								return _F
							end
							local b_ = _mx(_tn(b5) or _tn(bY("TweenSpeed", 85)) or 85, 25)
							local cc = _mc(b9 / b_, 0.08, 25)
							local ce = b8.Position
							local cg = cf.Position
							local ci = os.clock()
							bM.grantNoFallWindow(cc + 2.0)
							while os.clock() - ci < cc do
								if M3.Unloaded or S.Unloaded then
									return _F
								end
								if type(b6) == "function" and not b6() then
									return _F
								end
								b7 = bT()
								b8 = bU(b7)
								if not b8 then
									return _F
								end
								bM.noclip(b7, _T)
								local cj = _mn((os.clock() - ci) / cc, 1)
								local ck = b8.CFrame.Rotation
								b8.CFrame = _cf(ce:Lerp(cg, cj)) * ck
								b8.AssemblyLinearVelocity = _V3.zero
								bD.Heartbeat:Wait()
							end
							bM.snapRootCFrame(cf, _T, 2.0)
							if not bY("Noclip", _F) then
								bM.restoreCanCollide(bT())
							end
							return _T
						end
						function bM.walkTo(b4, b5, b6)
							if _tf(b4) ~= "Vector3" then
								local cf = bM.resolveDestination(b4)
								b4 = cf and cf.Position or nil
							end
							if not b4 then
								return _F
							end
							local b7 = _tn(b5) or 20
							local b8 = 0
							while b8 < b7 do
								if M3.Unloaded or S.Unloaded then
									return _F
								end
								if type(b6) == "function" and not b6() then
									return _F
								end
								local b9 = bT()
								local b_ = bU(b9)
								local cc = bV(b9)
								if b_ and (b_.Position - b4).Magnitude < 6 then
									return _T
								end
								if cc then
									cc:MoveTo(b4)
								end
								_tkw(0.2)
								b8 += 0.2
							end
							warn(_sf("[KatalystHub] Walk To: never reached the point in %ds", b7))
							return _F
						end
						function bM.goTo(b4, b5)
							local cf = bM.resolveDestination(b4)
							if not cf then
								return _F
							end
							local b6 = cf.Position
							if b5 then
								local b7 = bU()
								local b8 = b7 and (b7.Position - b6).Magnitude or math.huge
								if b8 > 300 then
									warn(
										_sf(
											"[KatalystHub] goTo: %.0f studs from target - out of position, recovering instead of teleporting",
											b8
										)
									)
									b5()
									return _F
								end
							end
							return bM.tweenTo(cf, bY("TweenSpeed", 85))
						end
						function bM.waitMenuReady(b4, b5)
							local b6 = tick() + (b4 or 10)
							while tick() < b6 and not M3.Unloaded do
								local b7 = bK and bK:FindFirstChildOfClass("PlayerGui")
								local b8 = b7 and b7:FindFirstChild("StartMenu")
								if b8 then
									if not b5 then
										return _T
									end
									if b7:FindFirstChild("StatGui") or bT() ~= nil then
										return _T
									end
								end
								_tkw(0.1)
							end
							return _F
						end
						function bM.waitCharacterRespawn(b4, b5, b6)
							local b7 = 0
							local b8 = b6 or 20
							while b7 < b8 and not M3.Unloaded do
								_tkw(0.3)
								b7 += 0.3
								if type(b5) == "function" and not b5() then
									return _F
								end
								local b9 = bT()
								if b9 and b9 ~= b4 and b9:FindFirstChild("HumanoidRootPart") then
									return _T
								end
							end
							return _F
						end
						function bM.menuTele(b4, b5)
							if M3.MenuTeleRunning then
								return _F
							end
							if not bY("BlatantMode", _F) then
								bP("Katalyst", "Menu Teleport requires Blatant Mode", 3)
								return _F
							end
							local cf = bM.resolveDestination(b4)
							if not cf then
								bP("Katalyst", _sf("Menu TP: could not read a destination from %q", _ts(b4)), 3)
								M3.MenuTeleFailed = _ts(b4 or "")
								return _F
							end
							M3.MenuTeleRunning = _T
							M3.MenuTeleFailed = nil
							local b6 = bT()
							local b7 = _sf("%.0f, %.0f, %.0f", cf.Position.X, cf.Position.Y, cf.Position.Z)
							local b8 = _F
							if type(bA.returnToMenuSafe) == "function" then
								b8 = bA.returnToMenuSafe()
							end
							if not b8 then
								M3.MenuTeleRunning = _F
								M3.MenuTeleFailed = b7
								bP("Katalyst", _ts(b4) .. " not reachable from here", 3)
								return _F
							end
							bM.waitMenuReady(12, _F)
							local b9 = bK and bK:FindFirstChildOfClass("PlayerGui")
							local b_ = b9 and b9:FindFirstChild("StartMenu")
							local cc = b_ and b_:FindFirstChild("Choices")
							local ce = cc and cc:FindFirstChild("Play")
							if ce and type(bA.fireGuiSignal) == "function" then
								_tkw(0.25)
								bA.fireGuiSignal(ce)
							end
							local cg = bM.waitCharacterRespawn(b6, function()
								return not M3.Unloaded and M3.MenuTeleRunning
							end, 16)
							local ci = _F
							if cg or bU() then
								bM.noclip(bT(), _T)
								ci = bM.snapRootCFrame(cf, _T, 3.0)
								if not bY("Noclip", _F) then
									_tkd(0.2, function()
										if not bY("Noclip", _F) then
											bM.restoreCanCollide(bT())
										end
									end)
								end
							end
							M3.MenuTeleRunning = _F
							if not ci then
								M3.MenuTeleFailed = b7
							end
							bP("Katalyst", _sf("Menu TP %s -> %s", ci and "landed" or "failed", b7), 3)
							if ci and type(b5) == "function" then
								_pc(b5, cf)
							end
							return ci
						end
						function bM.gateTo(b4)
							local b5 = b0(b4 or bY("GateLocation", ""))
							if b5 == "" then
								bP("Katalyst", "Set a Gate Location first", 3)
								return _F
							end
							local b6 = bT()
							local b7 = bV(b6)
							local b8 = bU(b6)
							if not b6 or not b7 or not b8 then
								bP("Katalyst", "Gate failed: no character", 3)
								return _F
							end
							if b7:GetState() == Enum.HumanoidStateType.Freefall and not bY("BetterFlight", _F) then
								bP("Katalyst", "Gate: still airborne - holding gate rather than wasting it midair", 3)
								return _F
							end
							local b9 = bz.GateDestinations[b5] or b5
							local bp = bK and bK:FindFirstChildOfClass("Backpack")
							local b_ = b6:FindFirstChild("Gate") or (bp and bp:FindFirstChild("Gate"))
							if b_ and b_:IsA("Tool") then
								if b_.Parent == bp then
									b7:EquipTool(b_)
									_tkw(0.1)
								end
								if type(bA.fireCharRemote) == "function" then
									bA.fireCharRemote("LeftClick", _F)
									_tkw(0.15)
								end
								if type(bA.fireRequestRemote) == "function" then
									bA.fireRequestRemote("Gate", b9)
								end
								M3.GatingUntil = 0
								bP("Katalyst", "Gate cast toward: " .. b9, 3)
								return _T
							end
							if type(bA.fireRequestRemote) == "function" and bA.fireRequestRemote("Gate", b9) then
								bP("Katalyst", "Gate remote fired: " .. b9, 3)
								return _T
							end
							local cf = bM.resolveDestination(b5)
							if cf then
								return bM.tweenTo(cf, bY("TweenSpeed", 85))
							end
							bP("Katalyst", "No Gate tool or matching destination found for: " .. b5, 3)
							return _F
						end
					end
					do
						function bM.listWaypointFiles()
							local b4 = {}
							if type(listfiles) == "function" then
								b1()
								local ok, b5 = _pc(listfiles, bN)
								if ok and type(b5) == "table" then
									for _, b6 in _ip(b5) do
										local nm = _ts(b6):match("([^/\\]+)%.json$")
										if nm then
											_tin(b4, nm)
										end
									end
								end
							end
							for k in _pr(bt.SavedWaypoints or {}) do
								if not _tfd(b4, k) then
									_tin(b4, k)
								end
							end
							table.sort(b4)
							return b4
						end
						function bM.loadWaypointFile(b4)
							local b5 = b0(b4)
							if b5 == "" then
								return nil
							end
							local b6 = b2(bN .. "/" .. b5 .. ".json")
							if b6 and type(b6.x) == "number" and type(b6.y) == "number" and type(b6.z) == "number" then
								return { cf = _cf(b6.x, b6.y, b6.z), placeId = _tn(b6.placeId) or game.PlaceId }
							end
							return bt.SavedWaypoints and bt.SavedWaypoints[b5] or nil
						end
						function bM.saveWaypoint(b4)
							local b5 = bU()
							if not b5 then
								bP("Katalyst", "No character root to save waypoint", 3)
								return nil
							end
							local b6 = b0(b4)
							if b6 == "" then
								b6 = "WP_" .. os.date("%H%M%S")
							end
							bt.SavedWaypoints = bt.SavedWaypoints or {}
							bt.SavedWaypoints[b6] = { cf = b5.CFrame, placeId = game.PlaceId }
							b3(
								bN .. "/" .. b6 .. ".json",
								{ x = b5.Position.X, y = b5.Position.Y, z = b5.Position.Z, placeId = game.PlaceId }
							)
							local b7 = bM.listWaypointFiles()
							if
								br
								and br.Options
								and br.Options.SavedWaypoints
								and type(br.Options.SavedWaypoints.SetValues) == "function"
							then
								_pc(
									br.Options.SavedWaypoints.SetValues,
									br.Options.SavedWaypoints,
									#b7 > 0 and b7 or { "--" }
								)
								_pc(br.Options.SavedWaypoints.SetValue, br.Options.SavedWaypoints, b6)
							end
							return b6
						end
						function bM.deleteWaypoint(b4)
							local b5 = b0(b4)
							if b5 == "" or b5 == "--" then
								return _F
							end
							if bt.SavedWaypoints then
								bt.SavedWaypoints[b5] = nil
							end
							if type(delfile) == "function" then
								_pc(delfile, bN .. "/" .. b5 .. ".json")
							end
							local b6 = bM.listWaypointFiles()
							if
								br
								and br.Options
								and br.Options.SavedWaypoints
								and type(br.Options.SavedWaypoints.SetValues) == "function"
							then
								_pc(
									br.Options.SavedWaypoints.SetValues,
									br.Options.SavedWaypoints,
									#b6 > 0 and b6 or { "--" }
								)
							end
							bP("Katalyst", "Deleted waypoint " .. b5, 3)
							return _T
						end
						local function b4(b5)
							local vn = _ts(b5 or "")
							if vn == "days" or vn == "DaysSurvived" then
								local ls = bK and bK:FindFirstChild("leaderstats")
								local dv = ls and ls:FindFirstChild("DaysSurvived")
								return dv and _tn(dv.Value) or nil
							elseif vn == "mana" or vn == "Mana" then
								local c = bT()
								local mv = c and c:FindFirstChild("Mana")
								return mv and _tn(mv.Value) or nil
							elseif vn == "health" or vn == "Health" then
								local h = bV()
								return h and h.Health or nil
							elseif vn == "players" or vn == "Players" then
								return bB and #bB:GetPlayers() or nil
							elseif vn == "silver" or vn == "Silver" then
								local ls = bK and bK:FindFirstChild("leaderstats")
								local sv = ls and ls:FindFirstChild("Silver")
								return sv and _tn(sv.Value) or nil
							end
							return nil
						end
						function bM.evaluateCondition(b5)
							if type(b5) ~= "table" or not b5.var then
								return _T
							end
							local b6 = b4(b5.var)
							local b7 = _tn(b5.value)
							if b6 == nil or b7 == nil then
								return _T
							end
							local op = b5.op
							if op == ">=" then
								return b6 >= b7
							elseif op == "<=" then
								return b6 <= b7
							elseif op == ">" then
								return b6 > b7
							elseif op == "<" then
								return b6 < b7
							elseif op == "==" then
								return b6 == b7
							end
							return _T
						end
						function bM.findOpenIfBlock(b5, b6)
							local b7 = _mn(b6 or #b5, #b5)
							local b8 = 0
							local b9 = nil
							for i = 1, b7 do
								local b_ = b5[i] and b5[i].action
								if b_ == "if" then
									if b8 == 0 then
										b9 = i
									end
									b8 += 1
								elseif b_ == "endif" then
									b8 = _mx(0, b8 - 1)
									if b8 == 0 then
										b9 = nil
									end
								end
							end
							if b8 > 0 and b9 then
								return b9
							end
							return b6
						end
						function bM.findMatchingEndif(b5, b6)
							local b7 = 0
							for i = b6, #b5 do
								local b8 = b5[i] and b5[i].action
								if b8 == "if" then
									b7 += 1
								elseif b8 == "endif" then
									b7 -= 1
									if b7 <= 0 then
										return i
									end
								end
							end
							return #b5
						end
						function bM.isSpecialPoint(pt)
							if pt == nil then
								return _T
							end
							if
								pt.action
								or pt.is_gate_point
								or pt.condition
								or pt.wait_for_trinket
								or pt.wait_for_node
							then
								return _T
							end
							return (_tn(pt.wait_time) or 0) > 0
						end
						local b5 = {
							"wait_time",
							"gate_location",
							"node_range",
							"action",
							"wait_for_trinket",
							"wait_for_node",
						}
						function bM.pointsEqual(a, b)
							if not a or not b then
								return _F
							end
							if a.position ~= b.position then
								return _F
							end
							if a.is_gate_point ~= b.is_gate_point then
								return _F
							end
							for _, f in _ip(b5) do
								if a[f] ~= b[f] then
									return _F
								end
							end
							local ca, cb = a.condition, b.condition
							if (ca == nil) ~= (cb == nil) then
								return _F
							end
							if ca ~= nil then
								return ca.var == cb.var and ca.op == cb.op and ca.value == cb.value
							end
							return _T
						end
						function bM.checkGateLookahead(b6, b7, b8)
							if type(b8) ~= "function" then
								return _T
							end
							local b9 = b6[b7 + 1]
							if b9 then
								local b_, cc = b8(b9.position, 180)
								if b_ then
									return _F, cc
								end
							end
							for i = b7 + 1, #b6 do
								local pt = b6[i]
								if pt.is_gate_point then
									break
								end
								if pt.wait_for_trinket then
									local b_, cc = b8(pt.position, 180)
									if b_ then
										return _F, cc
									end
								end
							end
							return _T
						end
						function bM.clampInsertIndex(b6)
							local n = _tn(b6)
							if n then
								return _mc(n + 1, 1, #M3.PathPoints + 1)
							end
							return #M3.PathPoints + 1
						end
						function bM.addPathPoint(b6)
							local b7 = bU()
							if not b7 then
								bP("Katalyst", "No character root to record point", 3)
								return nil
							end
							local pt = { position = b7.Position, wait_time = _tn(bY("PointWaitTime", 0.4)) or 0.4 }
							local b8 = type(b6) == "string" and b6 or bY("PathPointAction", "move")
							if b8 == "gate" then
								pt.is_gate_point = _T
								pt.gate_location = b0(bY("GateLocation", ""))
							elseif b8 == "wait" then
								pt.wait_for_trinket = _T
							elseif b8 == "node" then
								pt.wait_for_node = _T
								pt.node_range = 150
							elseif b8 == "if" or b8 == "endif" then
								pt.action = b8
							end
							_tin(M3.PathPoints, pt)
							bM.refreshPathVisuals()
							return #M3.PathPoints
						end
						function bM.undoLastPathPoint()
							if #M3.PathPoints == 0 then
								return _F
							end
							_trm(M3.PathPoints)
							bM.refreshPathVisuals()
							return _T
						end
						function bM.movePathPoint(b6, b7)
							local b8 = _trm(M3.PathPoints, b6)
							if not b8 then
								return _F
							end
							_tin(M3.PathPoints, _mc(b7, 1, #M3.PathPoints + 1), b8)
							bM.refreshPathVisuals()
							return _T
						end
						function bM.removePathPoints(b6)
							if type(b6) ~= "table" then
								return 0
							end
							table.sort(b6)
							local b7 = 0
							for i = #b6, 1, -1 do
								if _trm(M3.PathPoints, b6[i]) then
									b7 += 1
								end
							end
							bM.refreshPathVisuals()
							return b7
						end
						local b6 = {
							"wait_time",
							"gate_location",
							"node_range",
							"action",
							"wait_for_trinket",
							"wait_for_node",
						}
						local b7 = { wait_time = 0.4, node_range = 150 }
						function bM.updatePointField(b8, b9, b_)
							local pt = M3.PathPoints[b8]
							if not pt or not _tfd(b6, b9) then
								return _F
							end
							if b_ == nil then
								pt[b9] = nil
							elseif b7[b9] ~= nil then
								pt[b9] = _tn(b_) or b7[b9]
							else
								pt[b9] = _ts(b_)
							end
							bM.refreshPathVisuals()
							return _T
						end
						function bM.setPointAction(b8, b9)
							local pt = M3.PathPoints[b8]
							if not pt then
								return _F
							end
							if b9 == "if" or b9 == "endif" then
								pt.action = b9
								pt.is_gate_point = nil
								pt.wait_for_trinket = _F
								pt.wait_for_node = _F
							else
								pt.action = nil
								pt.is_gate_point = (b9 == "gate") or nil
								pt.wait_for_trinket = (b9 == "wait")
								pt.wait_for_node = (b9 == "node")
								if b9 == "node" and not pt.node_range then
									pt.node_range = 150
								elseif b9 == "gate" and not pt.gate_location then
									pt.gate_location = ""
								end
							end
							bM.refreshPathVisuals()
							return _T
						end
						function bM.teleportToPathPoint(b8)
							local pt = M3.PathPoints[b8]
							if not pt or _tf(pt.position) ~= "Vector3" then
								bP("Katalyst", "That point has no position to teleport to", 3)
								return _F
							end
							if M3.PathRunning then
								bP("Katalyst", "Stop the bot before teleporting", 3)
								return _F
							end
							if M3.PointTeleporting then
								return _F
							end
							if not bY("BlatantMode", _F) then
								bP("Katalyst", "Point teleport requires Blatant Mode", 3)
								return _F
							end
							M3.PointTeleporting = _T
							local ok = bM.tweenTo(_cf(pt.position), bY("TweenSpeed", 85))
							M3.PointTeleporting = _F
							return ok
						end
						function bM.teleportToPathStart()
							if #M3.PathPoints == 0 then
								bP("Katalyst", "No path points recorded", 3)
								return _F
							end
							return bM.snapRootCFrame(_cf(M3.PathPoints[1].position), _T, 2.5)
						end
						function bM.findBestResumePoint(b8, b9)
							local b_ = nil
							local cc = nil
							for _, pt in _ip(M3.PathPoints) do
								if not pt.is_gate_point and _tf(pt.position) == "Vector3" then
									local d = (pt.position - b8).Magnitude
									if d >= 50 and d <= 300 then
										local ce = b9 and (pt.position - b9).Magnitude or d
										if not cc or ce > cc then
											cc = ce
											b_ = pt.position
										end
									end
								end
							end
							return b_
						end
						function bM.copyPointsToClipboard(b8)
							local b9 = {}
							local b_ = type(b8) == "table" and b8 or nil
							if b_ then
								for _, cc in _ip(b_) do
									local pt = M3.PathPoints[cc]
									if pt then
										_tin(
											b9,
											{
												x = pt.position.X,
												y = pt.position.Y,
												z = pt.position.Z,
												wait_time = pt.wait_time,
												action = pt.action,
												is_gate_point = pt.is_gate_point,
												gate_location = pt.gate_location,
											}
										)
									end
								end
							else
								for _, pt in _ip(M3.PathPoints) do
									_tin(
										b9,
										{
											x = pt.position.X,
											y = pt.position.Y,
											z = pt.position.Z,
											wait_time = pt.wait_time,
											action = pt.action,
											is_gate_point = pt.is_gate_point,
											gate_location = pt.gate_location,
										}
									)
								end
							end
							if type(setclipboard) == "function" then
								local cc, ce = _pc(bI.JSONEncode, bI, b9)
								if cc then
									_pc(setclipboard, ce)
								end
							end
							bP("Katalyst", _sf("Copied %d point%s", #b9, #b9 == 1 and "" or "s"), 3)
							return #b9
						end
						function bM.listSavedPaths()
							local b8 = {}
							if type(listfiles) == "function" then
								b1()
								local ok, b9 = _pc(listfiles, bO)
								if ok and type(b9) == "table" then
									for _, b_ in _ip(b9) do
										local nm = _ts(b_):match("([^/\\]+)%.json$")
										if nm then
											_tin(b8, nm)
										end
									end
								end
							end
							for k in _pr(bt.SavedPaths or {}) do
								if not _tfd(b8, k) then
									_tin(b8, k)
								end
							end
							table.sort(b8)
							return b8
						end
						function bM.saveCurrentPath(b8)
							local b9 = b0(b8 or bY("PathName", ""))
							if b9 == "" then
								b9 = "path_" .. os.date("%H%M%S")
							end
							local b_ = {}
							for _, pt in _ip(M3.PathPoints) do
								_tin(
									b_,
									{
										x = pt.position.X,
										y = pt.position.Y,
										z = pt.position.Z,
										wait_time = pt.wait_time,
										action = pt.action,
										is_gate_point = pt.is_gate_point,
										gate_location = pt.gate_location,
										wait_for_trinket = pt.wait_for_trinket,
										wait_for_node = pt.wait_for_node,
										node_range = pt.node_range,
										condition = pt.condition,
									}
								)
							end
							bt.SavedPaths = bt.SavedPaths or {}
							bt.SavedPaths[b9] = b_
							b3(bO .. "/" .. b9 .. ".json", { points = b_ })
							M3.CurrentPathName = b9
							local cc = bM.listSavedPaths()
							if
								br
								and br.Options
								and br.Options.SavedPaths
								and type(br.Options.SavedPaths.SetValues) == "function"
							then
								_pc(br.Options.SavedPaths.SetValues, br.Options.SavedPaths, #cc > 0 and cc or { "--" })
								_pc(br.Options.SavedPaths.SetValue, br.Options.SavedPaths, b9)
							end
							bP("Katalyst", _sf("Saved path '%s' (%d points)", b9, #b_), 3)
							return _T
						end
						function bM.loadSavedPath(b8)
							local b9 = b0(b8 or bY("SavedPaths", ""))
							if b9 == "" or b9 == "--" then
								return _F
							end
							local b_ = b2(bO .. "/" .. b9 .. ".json")
							local cc = (b_ and b_.points) or (bt.SavedPaths and bt.SavedPaths[b9])
							if type(cc) ~= "table" then
								bP("Katalyst", "Could not load path: " .. b9, 3)
								return _F
							end
							table.clear(M3.PathPoints)
							for _, ce in _ip(cc) do
								if type(ce.x) == "number" and type(ce.y) == "number" and type(ce.z) == "number" then
									_tin(
										M3.PathPoints,
										{
											position = _vn(ce.x, ce.y, ce.z),
											wait_time = _tn(ce.wait_time) or 0.4,
											action = ce.action,
											is_gate_point = ce.is_gate_point,
											gate_location = ce.gate_location,
											wait_for_trinket = ce.wait_for_trinket,
											wait_for_node = ce.wait_for_node,
											node_range = ce.node_range,
											condition = ce.condition,
										}
									)
								end
							end
							M3.CurrentPathName = b9
							bM.refreshPathVisuals()
							bP("Katalyst", _sf("Loaded path '%s' (%d points)", b9, #M3.PathPoints), 3)
							return _T
						end
						function bM.clearPathVisuals()
							if M3.VisualFolder and M3.VisualFolder.Parent then
								_pc(M3.VisualFolder.Destroy, M3.VisualFolder)
							end
							M3.VisualFolder = nil
						end
						function bM.refreshPathVisuals()
							if not bY("VisualizePoints", _F) then
								bM.clearPathVisuals()
								return
							end
							local ws = bQ()
							if not ws then
								return
							end
							bM.clearPathVisuals()
							local b8 = _iw("Folder")
							b8.Name = "_ZeroPathVisuals"
							b8.Parent = ws
							M3.VisualFolder = b8
							for b9, pt in _ip(M3.PathPoints) do
								if _tf(pt.position) == "Vector3" then
									local b_ = _iw("Part")
									b_.Name = "Pt_" .. _ts(b9)
									b_.Anchored = _T
									b_.CanCollide = _F
									b_.CanQuery = _F
									b_.CanTouch = _F
									b_.Shape = Enum.PartType.Ball
									b_.Material = Enum.Material.Neon
									b_.Size = _vn(1.6, 1.6, 1.6)
									b_.Color = pt.is_gate_point and _cr(165, 110, 255)
										or (pt.wait_for_trinket and _cr(255, 215, 75))
										or _cr(80, 220, 255)
									b_.Position = pt.position
									b_.Parent = b8
									local bb = _iw("BillboardGui")
									bb.AlwaysOnTop = _T
									bb.Size = _uo(100, 24)
									bb.StudsOffset = _vn(0, 2.2, 0)
									bb.Adornee = b_
									local cc = _iw("TextLabel")
									cc.Size = _us(1, 1)
									cc.BackgroundTransparency = 1
									cc.Font = Enum.Font.GothamBold
									cc.TextSize = 12
									cc.TextColor3 = b_.Color
									cc.TextStrokeTransparency = 0.3
									cc.Text = _sf(
										"#%d %s",
										b9,
										pt.is_gate_point and "[GATE]" or (pt.action and ("[" .. pt.action .. "]") or "")
									)
									cc.Parent = bb
									bb.Parent = b_
								end
							end
						end
						function bM.stopActivePath()
							M3.PathRunning = _F
							if M3.PathThread then
								_pc(task.cancel, M3.PathThread)
								M3.PathThread = nil
							end
							if not bY("Noclip", _F) then
								bM.restoreCanCollide(bT())
							end
						end
						function bM.runActivePath(b8)
							if #M3.PathPoints == 0 then
								bP("Katalyst", "No path points to run", 3)
								return _F
							end
							bM.stopActivePath()
							M3.PathRunning = _T
							M3.PathThread = _tks(function()
								repeat
									local i = 1
									while
										i <= #M3.PathPoints
										and M3.PathRunning
										and not M3.Unloaded
										and not S.Unloaded
									do
										local pt = M3.PathPoints[i]
										if pt.action == "if" then
											if not bM.evaluateCondition(pt.condition) then
												i = bM.findMatchingEndif(M3.PathPoints, i) + 1
												continue
											end
										elseif pt.action ~= "endif" then
											if pt.is_gate_point then
												local b9 = bM.checkGateLookahead(M3.PathPoints, i, function(b_, cc)
													local ce = bM.hasNearbyNonAlly({ b_ }, cc)
													return ce ~= nil, ce
												end)
												if b9 then
													bM.gateTo(pt.gate_location)
												end
											elseif _tf(pt.position) == "Vector3" then
												if bY("BlatantMode", _F) then
													bM.tweenTo(_cf(pt.position), bY("TweenSpeed", 85), function()
														return M3.PathRunning
													end)
												else
													bM.walkTo(pt.position, 20, function()
														return M3.PathRunning
													end)
												end
											end
											local w = _tn(pt.wait_time) or 0
											if w > 0 and M3.PathRunning then
												_tkw(w)
											end
										end
										i += 1
									end
								until not (b8 and M3.PathRunning and not M3.Unloaded and not S.Unloaded)
								M3.PathRunning = _F
								M3.PathThread = nil
							end)
							return _T
						end
					end
					do
						local b4 = bs.Move
						if b4 and type(b4.AddGroupbox) == "function" then
							local b5 = b4:AddGroupbox("Advanced Movement & Exploits", "zap")
							if not bX("ClimbBoost") then
								b5:AddToggle("ClimbBoost", {
									Text = "Climb Boost",
									Description = "Boosts climb velocity via Boosts.ClimbBoost",
									Default = bt.ClimbBoost == _T,
									Callback = function(v)
										bt.ClimbBoost = v
										if not v then
											bM.removeClimbBoost()
										end
									end,
								})
							end
							if not bX("ClimbBoostValue") then
								b5:AddSlider("ClimbBoostValue", {
									Text = "Climb Speed",
									Min = 16,
									Max = 120,
									Default = bt.ClimbBoostValue or 35,
									Rounding = 0,
									Callback = function(v)
										bt.ClimbBoostValue = v
									end,
								})
							end
							if not bX("SpiderClimb") then
								b5:AddToggle("SpiderClimb", {
									Text = "Spider Climb",
									Description = "Climbs vertical walls automatically when moving forward",
									Default = _F,
									Callback = function(v)
										bt.SpiderClimb = v
									end,
								})
							end
							if not bX("AirWalk") then
								local b6 = b5:AddToggle("AirWalk", {
									Text = "Air Walk",
									Description = "Invisible floor beneath you (Space/Ctrl adjusts height)",
									Default = _F,
									Callback = function(v)
										bt.AirWalk = v
										if not v then
											bM.stopAirWalk()
										end
									end,
								})
								if type(br.BindKeybind) == "function" then
									br:BindKeybind(b6, { Default = nil, Mode = "Toggle" })
								end
							end
							if not bX("AirWalkHeight") then
								b5:AddSlider("AirWalkHeight", {
									Text = "Air Walk Offset",
									Min = -10,
									Max = 10,
									Default = 0,
									Rounding = 1,
									Callback = function(v)
										bt.AirWalkHeight = v
									end,
								})
							end
							if not bX("WaterWalk") then
								b5:AddToggle("WaterWalk", {
									Text = "Water Walk",
									Description = "Walk across water surfaces cleanly",
									Default = _F,
									Callback = function(v)
										bt.WaterWalk = v
										if not v then
											bM.stopWaterWalk()
										end
									end,
								})
							end
							if not bX("Bunnyhop") then
								b5:AddToggle("Bunnyhop", {
									Text = "Bunnyhop",
									Description = "Auto-jumps and preserves strafe momentum",
									Default = _F,
									Callback = function(v)
										bt.Bunnyhop = v
									end,
								})
							end
							if not bX("KnockDash") then
								local b6 = b5:AddToggle("KnockDash", {
									Text = "Knock Dash",
									Description = "Bindable directional velocity burst",
									Default = _F,
									Callback = function(v)
										bt.KnockDash = v
										if v then
											bM.triggerKnockDash()
										end
									end,
								})
								if type(br.BindKeybind) == "function" then
									br:BindKeybind(b6, { Default = nil, Mode = "Hold" })
								end
							end
							if not bX("KnockDashPower") then
								b5:AddSlider("KnockDashPower", {
									Text = "Knock Dash Power",
									Min = 30,
									Max = 200,
									Default = 95,
									Rounding = 0,
									Callback = function(v)
										bt.KnockDashPower = v
									end,
								})
							end
							if not bX("FlingSpeed") then
								b5:AddSlider("FlingSpeed", {
									Text = "Fling Speed",
									Min = 40,
									Max = 350,
									Default = bt.FlingSpeed or 120,
									Rounding = 0,
									Callback = function(v)
										bt.FlingSpeed = v
									end,
								})
							end
							if not bX("SitMode") then
								b5:AddToggle("SitMode", {
									Text = "Sit Mode",
									Description = "Keeps Humanoid.Sit active",
									Default = _F,
									Callback = function(v)
										bt.SitMode = v
										local b6 = bV()
										if b6 and not v then
											b6.Sit = _F
										end
									end,
								})
							end
							if not bX("RagdollMode") then
								b5:AddToggle("RagdollMode", {
									Text = "Ragdoll / PlatformStand",
									Default = _F,
									Callback = function(v)
										bt.RagdollMode = v
										local b6 = bV()
										if b6 and not v then
											b6.PlatformStand = _F
										end
									end,
								})
							end
							if not bX("SpinMode") then
								b5:AddToggle("SpinMode", {
									Text = "Spin Mode",
									Default = _F,
									Callback = function(v)
										bt.SpinMode = v
									end,
								})
							end
							if not bX("SpinSpeed") then
								b5:AddSlider("SpinSpeed", {
									Text = "Spin Speed",
									Min = 5,
									Max = 80,
									Default = 25,
									Rounding = 0,
									Callback = function(v)
										bt.SpinSpeed = v
									end,
								})
							end
							local b6 = b4:AddGroupbox("Camera & World Bypasses", "compass")
							if not bX("FreecamMoveCharacter") then
								b6:AddToggle("FreecamMoveCharacter", {
									Text = "Freecam Moves Character",
									Default = bt.FreecamMoveCharacter == _T,
									Callback = function(v)
										bt.FreecamMoveCharacter = v
									end,
								})
							end
							if not bX("FOVChanger") then
								b6:AddToggle("FOVChanger", {
									Text = "Custom FOV",
									Default = _F,
									Callback = function(v)
										bt.FOVChanger = v
										if not v then
											local ws = bQ()
											local b7 = ws and ws.CurrentCamera
											if b7 and M3.OrigFOV then
												b7.FieldOfView = M3.OrigFOV
											end
										end
									end,
								})
							end
							if not bX("FOVAngle") then
								b6:AddSlider("FOVAngle", {
									Text = "FOV Angle",
									Min = 40,
									Max = 120,
									Default = bt.FOVAngle or 70,
									Rounding = 0,
									Callback = function(v)
										bt.FOVAngle = v
									end,
								})
							end
							if not bX("InfiniteZoom") then
								b6:AddToggle("InfiniteZoom", {
									Text = "Infinite Camera Zoom",
									Default = _F,
									Callback = function(v)
										bt.InfiniteZoom = v
									end,
								})
							end
							if not bX("VoidGuard") then
								b6:AddToggle("VoidGuard", {
									Text = "Anti-Void Rescue",
									Description = "Teleports safely out if falling below destroy height",
									Default = _F,
									Callback = function(v)
										bt.VoidGuard = v
									end,
								})
							end
							b6:AddButtonRow({
								Text = "Rot Knock (2.39)",
								Func = function()
									bM.fireRotFallKnock()
								end,
							}, {
								Text = "Fling Impulse",
								Func = function()
									bM.flingSelf()
								end,
							})
							b6:AddButton({
								Text = "Detect Current Area",
								Func = function()
									local b7 = bU()
									local b8 = b7 and bM.getCurrentArea(b7.Position) or "No Character"
									bP("Current Area", b8, 4)
								end,
							})
						end
						local b5 = bs.Tp
						if b5 and type(b5.AddGroupbox) == "function" then
							local b6 = b5:AddGroupbox("Trainers, Shrines & Gate TP", "map")
							local b7 = bM.getSortedTrainerNames()
							if not bX("SelectedTrainer") then
								b6:AddDropdown("SelectedTrainer", {
									Text = "Trainer / NPC / Shrine",
									Values = b7,
									Default = b7[1] or "Brom (Sentinel Merchant)",
									Callback = function(v)
										bt.SelectedTrainer = v
									end,
								})
							end
							b6:AddButtonRow({
								Text = "Tween to Trainer",
								Func = function()
									local b8 = bY("SelectedTrainer", b7[1])
									local cf = bM.resolveDestination(b8)
									if cf then
										bM.tweenTo(cf, bY("TweenSpeed", 85))
									else
										bP("Katalyst", "Trainer coordinate not resolved: " .. _ts(b8), 3)
									end
								end,
							}, {
								Text = "TP to Trainer",
								Func = function()
									local b8 = bY("SelectedTrainer", b7[1])
									local cf = bM.resolveDestination(b8)
									if cf and type(bA.teleportRoot) == "function" then
										bA.teleportRoot(cf)
									elseif cf then
										bM.snapRootCFrame(cf, _T, 3.0)
									end
								end,
							})
							local b8 = bM.getSortedLocationNames()
							if not bX("TweenLocationDest") then
								b6:AddDropdown("TweenLocationDest", {
									Text = "Tween Landmark",
									Values = b8,
									Default = b8[1] or "Oresfall",
									Callback = function(v)
										bt.TweenLocationDest = v
									end,
								})
							end
							b6:AddButton({
								Text = "Tween to Landmark",
								Func = function()
									local b9 = bY("TweenLocationDest", b8[1])
									bM.tweenTo(b9, bY("TweenSpeed", 85))
								end,
							})
							if not bX("GateLocation") then
								b6:AddInput("GateLocation", {
									Text = "Gate Location",
									Default = bt.GateLocation or "",
									Placeholder = "Sentinel / Oresfall / Snail...",
									Callback = function(v)
										bt.GateLocation = v
									end,
								})
							end
							b6:AddButton({
								Text = "Gate Teleport",
								Func = function()
									bM.gateTo(bY("GateLocation", ""))
								end,
							})
							if not bX("MenuTeleportPlayer") then
								b6:AddInput("MenuTeleportPlayer", {
									Text = "Target Player Name",
									Default = bt.MenuTeleportPlayer or "",
									Placeholder = "Username or DisplayName",
									Callback = function(v)
										bt.MenuTeleportPlayer = v
									end,
								})
							end
							b6:AddButtonRow({
								Text = "Menu TP to Player",
								Func = function()
									local b9 = bY("MenuTeleportPlayer", "")
									bM.menuTele(b9)
								end,
							}, {
								Text = "Tween to Player",
								Func = function()
									local b9 = bY("MenuTeleportPlayer", "")
									bM.tweenTo(b9, bY("TweenSpeed", 85))
								end,
							})
							b6:AddButtonRow({
								Text = "TP Xenyari",
								Func = function()
									local b9 = bM.getXenyariPos()
									if b9 then
										bM.tweenTo(_cf(b9 + _vn(0, 2, 4)), bY("TweenSpeed", 85))
									else
										bP("Katalyst", "Xenyari not currently loaded in NPCs", 3)
									end
								end,
							}, {
								Text = "TP Yaalda",
								Func = function()
									local b9 = bM.getYaaldaPos()
									if b9 then
										bM.tweenTo(_cf(b9 + _vn(0, 2, 4)), bY("TweenSpeed", 85))
									else
										bP("Katalyst", "Yaalda not currently loaded in NPCs", 3)
									end
								end,
							})
							local b9 = b5:AddGroupbox("Path Runner & Waypoint Tools", "navigation")
							if not bX("TweenSpeed") then
								b9:AddSlider("TweenSpeed", {
									Text = "Tween Speed",
									Min = 20,
									Max = 250,
									Default = 85,
									Rounding = 0,
									Callback = function(v)
										bt.TweenSpeed = v
									end,
								})
							end
							if not bX("PathLoopEnabled") then
								b9:AddToggle("PathLoopEnabled", {
									Text = "Loop Active Path",
									Default = _F,
									Callback = function(v)
										bt.PathLoopEnabled = v
									end,
								})
							end
							if not bX("PathPointAction") then
								b9:AddDropdown("PathPointAction", {
									Text = "Next Point Type",
									Values = { "move", "wait", "gate", "node", "if", "endif" },
									Default = "move",
									Callback = function(v)
										bt.PathPointAction = v
									end,
								})
							end
							b9:AddButtonRow({
								Text = "Record Point",
								Func = function()
									local b_ = bM.addPathPoint()
									if b_ then
										bP("Katalyst", _sf("Added point #%d", b_), 2)
									end
								end,
							}, {
								Text = "Undo Point",
								Func = function()
									if bM.undoLastPathPoint() then
										bP("Katalyst", _sf("Undid point (%d left)", #M3.PathPoints), 2)
									end
								end,
							})
							b9:AddButtonRow({
								Text = "Run Path",
								Func = function()
									bM.runActivePath(bY("PathLoopEnabled", _F))
								end,
							}, {
								Text = "Stop Path",
								Func = function()
									bM.stopActivePath()
									bP("Katalyst", "Path stopped", 2)
								end,
							})
							b9:AddButtonRow({
								Text = "Save Path JSON",
								Func = function()
									bM.saveCurrentPath(bY("PathName", ""))
								end,
							}, {
								Text = "Load Path JSON",
								Func = function()
									bM.loadSavedPath(bY("SavedPaths", ""))
								end,
							})
							b9:AddButtonRow({
								Text = "TP Path Start",
								Func = function()
									bM.teleportToPathStart()
								end,
							}, {
								Text = "Copy Points JSON",
								Func = function()
									bM.copyPointsToClipboard()
								end,
							})
							b9:AddButton({
								Text = "Clear Recorded Path",
								Color = "Danger",
								Func = function()
									bM.stopActivePath()
									table.clear(M3.PathPoints)
									bM.clearPathVisuals()
									bP("Katalyst", "Cleared path points", 2)
								end,
							})
							local b_ = bM.listSavedPaths()
							if
								#b_ > 0
								and br
								and br.Options
								and br.Options.SavedPaths
								and type(br.Options.SavedPaths.SetValues) == "function"
							then
								_pc(br.Options.SavedPaths.SetValues, br.Options.SavedPaths, b_)
							end
							local cc = bM.listWaypointFiles()
							if
								#cc > 0
								and br
								and br.Options
								and br.Options.SavedWaypoints
								and type(br.Options.SavedWaypoints.SetValues) == "function"
							then
								_pc(br.Options.SavedWaypoints.SetValues, br.Options.SavedWaypoints, cc)
							end
						end
					end
					_tin(S.UnloadHooks, function()
						M3.Unloaded = _T
						bM.stopActivePath()
						bM.clearPathVisuals()
						bM.stopFlight()
						bM.stopAirWalk()
						bM.stopWaterWalk()
						bM.removeSpeedBoost()
						bM.removeClimbBoost()
						bM.restoreCanCollide(bT())
						bM.setKillBricks(_F)
						bM.setOrderlyBarriers(_F)
						bM.restoreCamera()
						local b4 = bU()
						if b4 then
							b4.AssemblyLinearVelocity = _V3.zero
							b4.AssemblyAngularVelocity = _V3.zero
							b4.RotVelocity = _V3.zero
						end
						local b5 = bV()
						if b5 then
							b5.WalkSpeed = 16
							b5.Sit = _F
							b5.PlatformStand = _F
						end
						if M3.CharAddedConn then
							_pc(M3.CharAddedConn.Disconnect, M3.CharAddedConn)
							M3.CharAddedConn = nil
						end
						if M3.BoostsConn then
							_pc(M3.BoostsConn.Disconnect, M3.BoostsConn)
							M3.BoostsConn = nil
						end
						for _, b6 in _ip(M3.Connections) do
							if b6 and type(b6.Disconnect) == "function" then
								_pc(b6.Disconnect, b6)
							end
						end
						table.clear(M3.Connections)
					end)
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					local br = bq.Library
					local bs = bq.Tabs
					local S = bq.S
					local bt = bq.State
					local bu = bq.RogueData
					local bz = bq.Helpers
					local bA = bq.safeCall
					local bB = bq.getFlag
					local bC = bq.Players
					local bD = bq.ReplicatedStorage
					local bE = bq.RunService
					local bF = bq.CollectionService
					local bG = bq.HttpService
					local bH = bq.VirtualInputManager
					local bI = bq.GuiService
					local bJ = bq.LocalPlayer
					local bK = bq.FarmExt or {}
					bq.FarmExt = bK
					local bL = {}
					local bM = {}
					local bN = {}
					local bO = {}
					local bP = {}
					local bQ = {}
					local bR = {}
					local bS = {}
					local bT = {}
					local bU = {}
					local bV = {}
					local bW = {}
					local bX = {}
					local bY = {}
					local bZ = {}
					local b0 = {}
					local b1 = {}
					bK.Persist = bL
					bK.SafeExec = bM
					bK.ItemData = bN
					bK.AreaData = bO
					bK.PathEngine = bP
					bK.Hazard = bQ
					bK.FarmLoops = bR
					bK.Crafting = bS
					bK.UtilityActions = bT
					bK.Bots = bU
					bK.MonsterFarms = bV
					bK.DayFarm = bW
					bK.CastleRock = bX
					bK.SigilProg = bY
					bK.ActiveRunners = bZ
					local function b2(b3, b4)
						if br and br.Notify then
							_pc(function()
								br:Notify({ Title = "Katalyst", Description = _ts(b3), Time = b4 or 4 })
							end)
						end
					end
					local function b3(b4, b5)
						bt[b4] = b5
						if br and br.Options and br.Options[b4] and br.Options[b4].SetValue then
							local b6 = br.Options[b4].Value
							if b6 ~= b5 then
								_pc(function()
									br.Options[b4]:SetValue(b5)
								end)
							end
						end
					end
					local function b4(b5, b6)
						local v = bB(b5)
						if v ~= nil then
							return v
						end
						if bt[b5] ~= nil then
							return bt[b5]
						end
						return b6
					end
					local function b5(b6, b7)
						if b0[b6] then
							_pc(function()
								b0[b6]:Disconnect()
							end)
							b0[b6] = nil
						end
						if b7 then
							b0[b6] = b7
						end
						return b7
					end
					local function b6()
						for k, b7 in _pr(b0) do
							_pc(function()
								b7:Disconnect()
							end)
							b0[k] = nil
						end
					end
					do
						local b7 = {}
						local b8 = "KatalystHub/RogueLineage"
						local b9 = b8 .. "/trinket_paths"
						local b_ = b9 .. "/lua"
						local cc = b8 .. "/.cache/debugging"
						local ce = b8 .. "/castlerock_settings.json"
						local cg = b8 .. "/progression_settings.json"
						local ci = b8 .. "/prog_stamps.json"
						local cj = b8 .. "/trinket_bot_settings.json"
						local ck = b8 .. "/rotbot_settings.json"
						local cl = b8 .. "/grips.json"
						local cn = b8 .. "/job_tracker.json"
						local co = 600
						local function cq()
							return type(isfile) == "function"
								and type(readfile) == "function"
								and type(writefile) == "function"
						end
						function bM.isFolder(p)
							if type(isfolder) == "function" then
								local ok, cr = _pc(isfolder, p)
								return ok and cr == _T
							end
							return _F
						end
						function bM.makeFolder(p)
							if type(makefolder) == "function" then
								_pc(makefolder, p)
							end
						end
						function bM.isFile(p)
							if type(isfile) == "function" then
								local ok, cr = _pc(isfile, p)
								return ok and cr == _T
							end
							return b7[p] ~= nil
						end
						function bM.readFile(p)
							if type(readfile) == "function" and bM.isFile(p) then
								local ok, cr = _pc(readfile, p)
								if ok and type(cr) == "string" then
									return cr
								end
							end
							return b7[p]
						end
						function bM.writeFile(p, cr)
							b7[p] = cr
							if type(writefile) == "function" then
								return _pc(writefile, p, cr)
							end
							return _F
						end
						function bM.delFile(p)
							b7[p] = nil
							if type(delfile) == "function" then
								return _pc(delfile, p)
							end
							return _F
						end
						function bM.listFiles(cr)
							if type(listfiles) == "function" then
								local ok, cs = _pc(listfiles, cr)
								if ok and type(cs) == "table" then
									return cs
								end
							end
							return {}
						end
						function bM.ensureFolders()
							bM.makeFolder("KatalystHub")
							bM.makeFolder(b8)
							bM.makeFolder(b8 .. "/.cache")
							bM.makeFolder(b9)
							bM.makeFolder(b_)
						end
						function bM.fireClick(cd)
							if not cd or not cd.Parent then
								return _F
							end
							if type(fireclickdetector) == "function" then
								local ok = _pc(fireclickdetector, cd)
								if ok then
									return _T
								end
							end
							return bz.fireDetectorOrPrompt(cd)
						end
						function bM.firePrompt(cr)
							if not cr or not cr.Parent then
								return _F
							end
							if type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, cr)
								if ok then
									return _T
								end
							end
							return bz.fireDetectorOrPrompt(cr)
						end
						function bM.fireTouch(p1, p2, cr)
							if not p1 or not p2 then
								return _F
							end
							if type(firetouchinterest) == "function" then
								_pc(firetouchinterest, p1, p2, cr or 0)
								if cr == nil then
									_tkw(0.03)
									_pc(firetouchinterest, p1, p2, 1)
								end
								return _T
							end
							return bz.touchInstance(p2)
						end
						function bM.hasSignalTools()
							return type(replicatesignal) == "function" or type(firesignal) == "function"
						end
						function bM.fireGui(cr)
							if not cr then
								return _F
							end
							if type(firesignal) == "function" then
								if cr:IsA("GuiButton") then
									local ok = _pc(firesignal, cr.MouseButton1Click)
									if ok then
										return _T
									end
								end
							end
							if type(replicatesignal) == "function" then
								local ok = _pc(function()
									if cr.MouseButton1Click then
										replicatesignal(cr.MouseButton1Click)
									end
								end)
								if ok then
									return _T
								end
							end
							return bz.fireGuiSignal(cr)
						end
						function bM.queueTeleport(cr)
							if type(queue_on_teleport) == "function" and type(cr) == "string" then
								return _pc(queue_on_teleport, cr)
							end
							return _F
						end
						function bM.readJson(cr, cs)
							local ct = bM.readFile(cr)
							if type(ct) == "string" and #ct > 0 then
								local ok, cu = _pc(function()
									return bG:JSONDecode(ct)
								end)
								if ok and type(cu) == "table" then
									return cu
								end
							end
							return cs or {}
						end
						function bM.writeJson(cr, cs)
							bM.ensureFolders()
							local ok, ct = _pc(function()
								return bG:JSONEncode(cs)
							end)
							if ok and type(ct) == "string" then
								bM.writeFile(cr, ct)
								return _T
							end
							return _F
						end
						local cr = {}
						local cs = (type(getgenv) == "function" and getgenv()) or _G
						if type(cs.__ZeroHubRuntimeFlags) == "table" then
							cr = cs.__ZeroHubRuntimeFlags
						elseif type(cs) == "table" then
							cs.__ZeroHubRuntimeFlags = cr
						end
						function bL.set(ct, cu)
							local cv = _ts(cu)
							cr[ct] = cv
							bM.ensureFolders()
							local st = bM.readJson(b8 .. "/runtime_flags.json", {})
							st[ct] = cv
							bM.writeJson(b8 .. "/runtime_flags.json", st)
						end
						function bL.get(ct)
							if cr[ct] ~= nil then
								return cr[ct]
							end
							local st = bM.readJson(b8 .. "/runtime_flags.json", {})
							if st[ct] ~= nil then
								cr[ct] = st[ct]
								return st[ct]
							end
							return nil
						end
						function bL.remove(ct)
							cr[ct] = nil
							local st = bM.readJson(b8 .. "/runtime_flags.json", {})
							if st[ct] ~= nil then
								st[ct] = nil
								bM.writeJson(b8 .. "/runtime_flags.json", st)
							end
						end
						function bL.claimResume(ct)
							local cu = _F
							if type(ct) == "table" then
								for _, k in _ip(ct) do
									if bL.get(k) == "true" then
										cu = _T
									end
									bL.remove(k)
								end
							end
							return cu
						end
						function bL.isAnyBotActive()
							return bL.get("botstarted") == "true"
								or bL.get("dayfarming") == "true"
								or bL.get("progression_active") == "true"
								or bL.get("rotbot_active") == "true"
								or bL.get("khei_run") == "true"
								or bL.get("castlerock_active") == "true"
								or bL.get("execute_on_serverhop") == "true"
						end
						function bL.readCastleSettings()
							return bM.readJson(ce, {})
						end
						function bL.writeCastleSettings(ct)
							return bM.writeJson(ce, ct)
						end
						function bL.clearCastleCooldown()
							local t = bL.readCastleSettings()
							t.castleRock = nil
							bL.writeCastleSettings(t)
						end
						function bL.markCastleSuccess()
							local t = bL.readCastleSettings()
							t.castleRock = { lastSuccess = os.time() }
							bL.writeCastleSettings(t)
						end
						function bL.readProgSettings()
							return bM.readJson(cg, { phase = "P0", stamps = {}, skipIllu = _T })
						end
						function bL.writeProgSettings(ct)
							return bM.writeJson(cg, ct)
						end
						function bL.readProgStamps()
							return bM.readJson(ci, {})
						end
						function bL.writeProgStamps(ct)
							return bM.writeJson(ci, ct)
						end
						function bL.readGrips()
							return bM.readJson(cl, {})
						end
						function bL.writeGrips(ct)
							return bM.writeJson(cl, ct)
						end
						function bL.readTrinketSettings()
							return bM.readJson(cj, {})
						end
						function bL.writeTrinketSettings(ct)
							return bM.writeJson(cj, ct)
						end
						function bL.readRotSettings()
							return bM.readJson(ck, {})
						end
						function bL.writeRotSettings(ct)
							return bM.writeJson(ck, ct)
						end
						function bL.logDebug(ct)
							if not b4("DebugLogging", _F) then
								return
							end
							bM.ensureFolders()
							local cu = os.date("%H:%M:%S")
							local cv = _sf("[%s] %s\n", _ts(cu), _ts(ct))
							if type(appendfile) == "function" then
								_pc(appendfile, cc, cv)
							elseif cq() then
								local cw = bM.readFile(cc) or ""
								if #cw > 65536 then
									cw = _ssb(cw, -32768)
								end
								bM.writeFile(cc, cw .. cv)
							end
						end
						function bL.trackBotJob(ct)
							ct = _ts(ct or game.JobId or "")
							if ct == "" then
								return
							end
							local cu = bM.readJson(cn, {})
							local cv = os.time()
							for cw, cx in _pr(cu) do
								local ts = type(cx) == "table" and _tn(cx.ts) or _tn(cx)
								if not ts or (cv - ts) > co then
									cu[cw] = nil
								end
							end
							cu[ct] = { ts = cv, player = bJ and bJ.Name or "unknown" }
							bM.writeJson(cn, cu)
						end
						function bL.isJobUsedByAlt(ct)
							ct = _ts(ct or game.JobId or "")
							if ct == "" then
								return _F
							end
							local cu = bM.readJson(cn, {})
							local cv = cu[ct]
							if type(cv) == "table" then
								local ts = _tn(cv.ts) or 0
								if (os.time() - ts) <= co and cv.player ~= (bJ and bJ.Name) then
									return _T
								end
							end
							return _F
						end
						function bL.listSavedPathNames()
							bM.ensureFolders()
							local ct = {}
							for _, fp in _ip(bM.listFiles(b9)) do
								local cu = _ts(fp):match("([^/\\]+)%.json$")
								if cu then
									_tin(ct, cu)
								end
							end
							table.sort(ct)
							return ct
						end
						function bL.getPathsDir()
							return b9
						end
						function bL.getLuaPathsDir()
							return b_
						end
					end
					do
						function bN.extractAssetId(b7)
							if b7 == nil then
								return nil
							end
							local s = _ts(b7)
							if s == "" then
								return nil
							end
							s = s:gsub("ggpr", "")
							local b8 = s:match("(%d%d%d%d%d+)")
							return b8
						end
						function bN.getMeshFromPart(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return nil
							end
							local sm = b7:FindFirstChildOfClass("SpecialMesh")
							if sm then
								return sm
							end
							return b7:FindFirstChildWhichIsA("DataModelMesh")
						end
						function bN.getAssetSignature(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return nil, nil, nil
							end
							local b8, b9, b_ = nil, nil, nil
							if b7:IsA("MeshPart") then
								b8 = bN.extractAssetId(b7.MeshId)
								b9 = bN.extractAssetId(b7.TextureID)
								b_ = b7.Color
							elseif b7:IsA("BasePart") then
								b_ = b7.Color
								local cc = bN.getMeshFromPart(b7)
								if cc then
									_pc(function()
										b8 = bN.extractAssetId(cc.MeshId)
										b9 = bN.extractAssetId(cc.TextureId)
									end)
								end
							elseif b7:IsA("Model") then
								local cc = b7.PrimaryPart or b7:FindFirstChildWhichIsA("BasePart")
								if cc then
									return bN.getAssetSignature(cc)
								end
							end
							if not b9 then
								for _, ch in _ip(b7:GetChildren()) do
									if ch:IsA("Decal") or ch:IsA("Texture") then
										b9 = bN.extractAssetId(ch.Texture)
										if b9 then
											break
										end
									elseif ch:IsA("SurfaceAppearance") then
										b9 = bN.extractAssetId(ch.ColorMap)
										if b9 then
											break
										end
									end
								end
							end
							return b8, b9, b_
						end
						bN.Trinkets = {
							["Old Ring"] = {
								rarity = 1,
								value = 5,
								category = "Trinket",
								color = _cr(165, 165, 165),
								meshes = { "2766802713" },
								textures = { "2766802752" },
							},
							["Ring"] = {
								rarity = 2,
								value = 10,
								category = "Trinket",
								color = _cr(220, 195, 90),
								meshes = { "2766802713" },
								textures = { "2766802766" },
							},
							["Signet Ring"] = {
								rarity = 2,
								value = 25,
								category = "Trinket",
								color = _cr(240, 215, 100),
								meshes = { "2766802713", "3049345298" },
								textures = { "3049556532" },
							},
							["Old Amulet"] = {
								rarity = 1,
								value = 10,
								category = "Trinket",
								color = _cr(175, 175, 185),
								meshes = { "2766925214" },
								textures = { "2766925228" },
							},
							["Amulet"] = {
								rarity = 2,
								value = 15,
								category = "Trinket",
								color = _cr(245, 210, 85),
								meshes = { "2766925214" },
								textures = { "2766925245" },
							},
							["Goblet"] = {
								rarity = 2,
								value = 20,
								category = "Trinket",
								color = _cr(235, 195, 70),
								meshes = { "2766925267" },
								textures = { "2766925304" },
							},
							["Ruby Shard"] = {
								rarity = 3,
								value = 15,
								category = "Trinket",
								color = _cr(235, 65, 65),
								meshes = { "2889328423" },
								textures = {},
							},
							["Sapphire Shard"] = {
								rarity = 3,
								value = 15,
								category = "Trinket",
								color = _cr(65, 130, 245),
								meshes = { "2889328423" },
								textures = {},
							},
							["Opal Shard"] = {
								rarity = 3,
								value = 25,
								category = "Trinket",
								color = _cr(245, 245, 255),
								meshes = { "2889328423" },
								textures = {},
							},
							["Ruby"] = {
								rarity = 3,
								value = 30,
								category = "Trinket",
								color = _cr(230, 45, 45),
								meshes = { "2773353559" },
								textures = {},
							},
							["Sapphire"] = {
								rarity = 3,
								value = 30,
								category = "Trinket",
								color = _cr(50, 120, 255),
								meshes = { "2773353559" },
								textures = {},
							},
							["Emerald"] = {
								rarity = 3,
								value = 30,
								category = "Trinket",
								color = _cr(55, 220, 100),
								meshes = { "2773353559" },
								textures = {},
							},
							["Diamond"] = {
								rarity = 3,
								value = 40,
								category = "Trinket",
								color = _cr(160, 235, 255),
								meshes = { "2773353559" },
								textures = {},
							},
							["Opal"] = {
								rarity = 4,
								value = 50,
								category = "Trinket",
								color = _cr(255, 220, 255),
								meshes = { "2773353559" },
								textures = {},
							},
							["Idol of the Forgotten"] = {
								rarity = 3,
								value = 60,
								category = "Trinket",
								color = _cr(170, 140, 230),
								meshes = { "2960178471" },
								textures = {},
							},
							["Idol of War"] = {
								rarity = 3,
								value = 75,
								category = "Trinket",
								color = _cr(220, 90, 90),
								meshes = { "2960178471" },
								textures = {},
							},
							["Scroll"] = {
								rarity = 4,
								value = 50,
								category = "Scroll",
								color = _cr(255, 240, 175),
								meshes = { "3215371492" },
								textures = {},
							},
							["Ice Essence"] = {
								rarity = 4,
								value = 200,
								category = "Essence",
								color = _cr(120, 230, 255),
								meshes = { "4117970107" },
								textures = {},
							},
							["Mysterious Artifact"] = {
								rarity = 5,
								value = 0,
								category = "Artifact",
								color = _cr(255, 85, 255),
								meshes = { "9858299042" },
								textures = {},
							},
							["Amulet of the White King"] = {
								rarity = 5,
								value = 0,
								category = "Artifact",
								color = _cr(255, 255, 255),
								meshes = { "15583017412" },
								textures = {},
							},
							["Lannis's Amulet"] = {
								rarity = 5,
								value = 0,
								category = "Artifact",
								color = _cr(255, 215, 110),
								meshes = { "110718109649132" },
								textures = {},
							},
							["Phoenix Down"] = {
								rarity = 5,
								value = 0,
								category = "Artifact",
								color = _cr(255, 145, 55),
								meshes = { "118090092039844" },
								textures = {},
							},
							["Philosopher's Stone"] = {
								rarity = 6,
								value = 0,
								category = "Artifact",
								color = _cr(255, 50, 95),
								meshes = { "130937394581985" },
								textures = {},
							},
							["Azael Horn"] = {
								rarity = 6,
								value = 0,
								category = "Artifact",
								color = _cr(220, 35, 35),
								meshes = { "135210454467508" },
								textures = {},
							},
							["Howler Friend"] = {
								rarity = 5,
								value = 0,
								category = "Artifact",
								color = _cr(165, 195, 255),
								meshes = { "77406341502228" },
								textures = {},
							},
							["Dark Sigil Helmet"] = {
								rarity = 5,
								value = 0,
								category = "Event",
								color = _cr(85, 95, 125),
								meshes = { "78990214596147" },
								textures = {},
							},
							["Justinian's Helm"] = {
								rarity = 5,
								value = 0,
								category = "Event",
								color = _cr(225, 200, 120),
								meshes = {},
								textures = {},
							},
							["Undying Justinian"] = {
								rarity = 6,
								value = 0,
								category = "Event",
								color = _cr(255, 180, 90),
								meshes = {},
								textures = {},
							},
							["Silver Sun"] = {
								rarity = 5,
								value = 0,
								category = "Event",
								color = _cr(215, 235, 255),
								meshes = {},
								textures = {},
							},
							["Strange Feather"] = {
								rarity = 4,
								value = 0,
								category = "Event",
								color = _cr(210, 210, 235),
								meshes = {},
								textures = {},
							},
							["Candy"] = {
								rarity = 3,
								value = 0,
								category = "Event",
								color = _cr(255, 130, 190),
								meshes = {},
								textures = {},
							},
						}
						bN.MeshToTrinket = {}
						bN.TextureToTrinket = {}
						for b7, b8 in _pr(bN.Trinkets) do
							for _, b9 in _ip(b8.meshes) do
								if not bN.MeshToTrinket[b9] then
									bN.MeshToTrinket[b9] = b7
								end
							end
							for _, b9 in _ip(b8.textures) do
								if not bN.TextureToTrinket[b9] then
									bN.TextureToTrinket[b9] = b7
								end
							end
						end
						bN.ScrollSpells = {
							Armis = _T,
							Celeritas = _T,
							Gate = _T,
							Gelidus = _T,
							Ignis = _T,
							Nocere = _T,
							["Sagitta Sol"] = _T,
							Shrieker = _T,
							Snarvindur = _T,
							Telorum = _T,
							Tenebris = _T,
							Trickstus = _T,
							Velo = _T,
							Viribus = _T,
							Contrarium = _T,
							Fimbulvetr = _T,
							Hoppa = _T,
							["Manus Dei"] = _T,
							Percutiens = _T,
							Sraunus = _T,
							Gourdus = _T,
							Hystericus = _T,
							Nosferatus = _T,
							Trahere = _T,
							Pondus = _T,
							Mori = _T,
							Howler = _T,
							Intermissium = _T,
							Ligans = _T,
							Reditus = _T,
							Custos = _T,
							Globus = _T,
							Dominus = _T,
							Claritum = _T,
							Verdien = _T,
							["Fons Vitae"] = _T,
							Floresco = _T,
							Perflora = _T,
						}
						bN.Ingredients = {
							["Blood Thorn"] = { dangerous = _T, color = _cr(165, 25, 25), zone = "Crypt / Tundra" },
							["Crown Flower"] = { dangerous = _F, color = _cr(255, 225, 90), zone = "Flowerlight" },
							["Crystal Root"] = { dangerous = _F, color = _cr(125, 225, 255), zone = "Sunken Passage" },
							["Crystal Lotus"] = { dangerous = _F, color = _cr(165, 240, 255), zone = "Khei" },
							["Crystal Extract"] = { dangerous = _F, color = _cr(185, 245, 255), zone = "Crystal Nodes" },
							["Dire Flower"] = { dangerous = _F, color = _cr(180, 60, 120), zone = "Forest" },
							["Evoflower"] = { dangerous = _F, color = _cr(190, 125, 255), zone = "Flowerlight" },
							["Foul Root"] = { dangerous = _F, color = _cr(120, 145, 70), zone = "Swamp" },
							["FreezeRoot"] = { dangerous = _F, color = _cr(115, 195, 255), zone = "Tundra" },
							["Glow Scroom"] = { dangerous = _F, color = _cr(100, 255, 180), zone = "Caves" },
							["Indie Flower"] = { dangerous = _F, color = _cr(130, 130, 255), zone = "Plains" },
							["Lava Flower"] = { dangerous = _F, color = _cr(255, 110, 45), zone = "Volcano" },
							["Moss Plant"] = { dangerous = _F, color = _cr(80, 185, 95), zone = "Forest" },
							["Petrii Flower"] = { dangerous = _F, color = _cr(175, 240, 140), zone = "Forest" },
							["Petri Flower"] = {
								dangerous = _F,
								color = _cr(175, 240, 140),
								zone = "Forest",
								alias = "Petrii Flower",
							},
							["Phoenix Flower"] = { dangerous = _F, color = _cr(255, 130, 50), zone = "Tundra / Skycastle" },
							["Polar Plant"] = { dangerous = _F, color = _cr(195, 240, 255), zone = "Tundra" },
							["Scroomflora"] = { dangerous = _F, color = _cr(190, 95, 255), zone = "Scroomville" },
							["Snowscroom"] = { dangerous = _F, color = _cr(235, 245, 255), zone = "Tundra" },
							["Stone Scroom"] = { dangerous = _F, color = _cr(150, 150, 160), zone = "Scroomville" },
							["Sunflower"] = { dangerous = _F, color = _cr(255, 215, 45), zone = "Flowerlight Town" },
							["Turnip"] = { dangerous = _F, color = _cr(235, 215, 245), zone = "Dorgoth" },
						}
						bN.Ores = {
							Mythril = { color = _cr(95, 245, 225), bar = "Mythril Bar", priority = 5 },
							Crystal = { color = _cr(175, 235, 255), bar = "Crystal Extract", priority = 4 },
							Iron = { color = _cr(190, 195, 205), bar = "Iron Bar", priority = 3 },
							Copper = { color = _cr(220, 130, 75), bar = "Copper Bar", priority = 2 },
							Tin = { color = _cr(165, 175, 185), bar = "Tin Bar", priority = 1 },
						}
						bN.PotionRecipes = {
							["Health Potion"] = { "Moss Plant", "Moss Plant", "Glow Scroom" },
							["Tespian Elixir"] = { "Scroomflora", "Crown Flower", "Phoenix Flower" },
							["Featherfall Potion"] = { "Indie Flower", "Dire Flower", "Moss Plant" },
							["Switch Witch"] = { "Glow Scroom", "Foul Root", "FreezeRoot" },
							["Liquid Wisdom"] = { "Crystal Root", "Polar Plant", "Crown Flower" },
							["Bone Growth"] = { "Dire Flower", "Stone Scroom" },
						}
						bN.WeaponCraftRecipes = {
							["Mythril Sword"] = { ore = "Mythril", bars = 3, barName = "Mythril Bar", silver = 100 },
							["Mythril Spear"] = { ore = "Mythril", bars = 3, barName = "Mythril Bar", silver = 100 },
							["Mythril Dagger"] = { ore = "Mythril", bars = 2, barName = "Mythril Bar", silver = 80 },
							["Steel Spear"] = { ore = "Iron", bars = 3, barName = "Iron Bar", silver = 60 },
						}
						bN.RottenKeywords = { "rotten", "spoiled", "moldy", "stale", "expired", "rotting" }
						bN.ConsumableFoods =
							{ "Meat", "Steak", "Bread", "Apple", "Turnip", "Fish", "Scroom", "Cooked Meat" }
						function bN.isScrollName(b7)
							if type(b7) ~= "string" then
								return _F
							end
							if bN.ScrollSpells[b7] == _T then
								return _T
							end
							if b7:find("Scroll of ", 1, _T) ~= nil then
								return _T
							end
							return b7:lower():find("scroll", 1, _T) ~= nil
						end
						function bN.isArtifact(b7)
							local b8 = b7 and bN.Trinkets[b7]
							if b8 and (b8.category == "Artifact" or (b8.rarity or 0) >= 5) then
								return _T
							end
							if type(b7) == "string" then
								local lw = b7:lower()
								return lw:find("azael") ~= nil
									or lw:find("phoenix down") ~= nil
									or lw:find("lannis") ~= nil
									or lw:find("white king") ~= nil
									or lw:find("philosopher") ~= nil
									or lw:find("howler friend") ~= nil
									or lw:find("mysterious artifact") ~= nil
							end
							return _F
						end
						function bN.isEventItem(b7)
							local b8 = b7 and bN.Trinkets[b7]
							if b8 and b8.category == "Event" then
								return _T
							end
							if type(b7) == "string" then
								local lw = b7:lower()
								return lw:find("justinian") ~= nil
									or lw:find("silver sun") ~= nil
									or lw:find("dark sigil helmet") ~= nil
									or lw:find("strange feather") ~= nil
									or lw:find("candy") ~= nil
							end
							return _F
						end
						function bN.isHighPriorityLoot(b7, b8)
							if b8 == 5 or b8 == 6 then
								return _T
							end
							return b7 == "Azael Horn"
								or b7 == "Phoenix Down"
								or b7 == "Phoenix Flower"
								or b7 == "Ice Essence"
								or (type(b7) == "string" and b7:find("Scroll") ~= nil)
						end
						function bN.identifyTrinket(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return nil, 0
							end
							local b8, b9, b_ = bN.getAssetSignature(b7)
							if b9 and bN.TextureToTrinket[b9] then
								local cc = bN.TextureToTrinket[b9]
								local ce = bN.Trinkets[cc]
								return cc, ce and ce.rarity or 2
							end
							if b8 == "2773353559" and b_ then
								if b_.R > 0.75 and b_.G < 0.4 and b_.B < 0.4 then
									return "Ruby", 3
								elseif b_.B > 0.75 and b_.R < 0.45 and b_.G < 0.65 then
									return "Sapphire", 3
								elseif b_.G > 0.7 and b_.R < 0.45 then
									return "Emerald", 3
								elseif b_.R > 0.8 and b_.G > 0.7 and b_.B > 0.85 then
									return "Opal", 4
								end
								return "Diamond", 3
							elseif b8 == "2889328423" and b_ then
								if b_.R > 0.75 and b_.G < 0.45 then
									return "Ruby Shard", 3
								elseif b_.B > 0.75 and b_.R < 0.5 then
									return "Sapphire Shard", 3
								end
								return "Opal Shard", 3
							elseif b8 == "2960178471" and b_ then
								if b_.R > b_.B + 0.15 then
									return "Idol of War", 3
								end
								return "Idol of the Forgotten", 3
							elseif b8 and bN.MeshToTrinket[b8] then
								local cc = bN.MeshToTrinket[b8]
								local ce = bN.Trinkets[cc]
								return cc, ce and ce.rarity or 2
							end
							local nm = b7.Name or ""
							if bN.Trinkets[nm] then
								return nm, bN.Trinkets[nm].rarity
							end
							local cc = nm:lower()
							if cc:find("lannis") then
								return "Lannis's Amulet", 5
							elseif cc:find("philosopher") then
								return "Philosopher's Stone", 6
							elseif cc:find("azael") then
								return "Azael Horn", 6
							elseif cc:find("phoenix down") then
								return "Phoenix Down", 5
							elseif cc:find("howler friend") then
								return "Howler Friend", 5
							elseif cc:find("white king") then
								return "Amulet of the White King", 5
							elseif cc:find("mysterious artifact") then
								return "Mysterious Artifact", 5
							elseif cc:find("ice essence") then
								return "Ice Essence", 4
							elseif cc:find("strange feather") then
								return "Strange Feather", 4
							elseif cc:find("scroll") then
								return nm, 4
							end
							if bz.identifyTrinket then
								local ce, cg = bz.identifyTrinket(b7)
								if ce then
									return ce, cg or 2
								end
							end
							return nil, 0
						end
						function bN.identifyIngredient(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return nil
							end
							local nm = b7.Name or ""
							local b8 = bN.Ingredients[nm]
							if b8 then
								return b8.alias or nm
							end
							local b9 = nm:lower()
							if b9:find("blood thorn") then
								return "Blood Thorn"
							elseif b9:find("petri") then
								return "Petrii Flower"
							elseif b9:find("scroomflora") then
								return "Scroomflora"
							elseif b9:find("sunflower") then
								return "Sunflower"
							elseif b9:find("evoflower") then
								return "Evoflower"
							elseif b9:find("snowscroom") then
								return "Snowscroom"
							elseif b9:find("glow scroom") then
								return "Glow Scroom"
							elseif b9:find("stone scroom") then
								return "Stone Scroom"
							elseif b9:find("phoenix flower") then
								return "Phoenix Flower"
							elseif b9:find("crystal root") then
								return "Crystal Root"
							elseif b9:find("crystal lotus") then
								return "Crystal Lotus"
							elseif b9:find("crystal extract") then
								return "Crystal Extract"
							elseif b9:find("crown flower") then
								return "Crown Flower"
							elseif b9:find("dire flower") then
								return "Dire Flower"
							elseif b9:find("foul root") then
								return "Foul Root"
							elseif b9:find("freezeroot") or b9:find("freeze root") then
								return "FreezeRoot"
							elseif b9:find("indie") then
								return "Indie Flower"
							elseif b9:find("lava flower") then
								return "Lava Flower"
							elseif b9:find("moss plant") then
								return "Moss Plant"
							elseif b9:find("polar plant") then
								return "Polar Plant"
							end
							local b_ = b7.Parent
							if b_ and bN.Ingredients[b_.Name] then
								return bN.Ingredients[b_.Name].alias or b_.Name
							end
							return nil
						end
						function bN.identifyOre(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return nil
							end
							local nm = (b7.Name or ""):lower()
							if nm:find("mythril") then
								return "Mythril"
							elseif nm:find("crystal") then
								return "Crystal"
							elseif nm:find("iron") then
								return "Iron"
							elseif nm:find("copper") then
								return "Copper"
							elseif nm:find("tin") then
								return "Tin"
							end
							local p = b7.Parent
							if p and p ~= workspace then
								local b8 = p.Name:lower()
								for b9 in _pr(bN.Ores) do
									if b8:find(b9:lower(), 1, _T) then
										return b9
									end
								end
							end
							return nil
						end
						function bN.isRottenItem(b7)
							if not b7 or _tf(b7) ~= "Instance" then
								return _F
							end
							local b8 = (b7.Name or ""):lower()
							for _, kw in _ip(bN.RottenKeywords) do
								if b8:find(kw, 1, _T) then
									return _T
								end
							end
							local b9 = b7:FindFirstChild("Rotten") or b7:FindFirstChild("Spoiled")
							return b9 ~= nil
						end
						function bN.getOwnedTools()
							local b7 = {}
							local b8 = bz.getCharacter()
							local bp = bJ and bJ:FindFirstChildOfClass("Backpack")
							if bp then
								for _, ch in _ip(bp:GetChildren()) do
									_tin(b7, ch)
								end
							end
							if b8 then
								for _, ch in _ip(b8:GetChildren()) do
									if ch:IsA("Tool") then
										_tin(b7, ch)
									end
								end
							end
							return b7
						end
						function bN.findOwnedItem(b7)
							local b8 = _ts(b7):lower()
							for _, b9 in _ip(bN.getOwnedTools()) do
								if b9.Name:lower() == b8 or b9.Name:lower():find(b8, 1, _T) then
									return b9
								end
							end
							return nil
						end
						function bN.countOwnedItem(b7)
							local b8 = 0
							local b9 = _ts(b7):lower()
							for _, b_ in _ip(bN.getOwnedTools()) do
								if b_.Name:lower() == b9 then
									b8 += 1
								end
							end
							return b8
						end
						function bN.getSilverValue()
							if not bJ then
								return 0
							end
							local ls = bJ:FindFirstChild("leaderstats")
							if ls then
								local s = ls:FindFirstChild("Silver") or ls:FindFirstChild("SilverValue")
								if s and (s:IsA("IntValue") or s:IsA("NumberValue")) then
									return _tn(s.Value) or 0
								end
							end
							local b7 = bJ:FindFirstChild("Data") or bD:FindFirstChild("PlayerData")
							if b7 then
								local b8 = b7:FindFirstChild(bJ.Name) or b7
								local b9 = b8:FindFirstChild("Silver") or b8:FindFirstChild("SilverValue")
								if b9 and (b9:IsA("IntValue") or b9:IsA("NumberValue")) then
									return _tn(b9.Value) or 0
								end
							end
							return 0
						end
						function bN.getInventorySellValue()
							local b7 = 0
							for _, b8 in _ip(bN.getOwnedTools()) do
								local b9 = bN.Trinkets[b8.Name]
								if b9 and (b9.value or 0) > 0 then
									b7 += b9.value
								end
							end
							return b7
						end
						local b7 = {}
						local b8 = {
							{ name = "Castle Rock", pos = _vn(-215, 290, -1480), radius = 450 },
							{ name = "Sentinel", pos = _vn(-60, 120, -400), radius = 550 },
							{ name = "Oresfall", pos = _vn(430, 140, 290), radius = 550 },
							{ name = "Wayside Inn", pos = _vn(280, 110, 820), radius = 320 },
							{ name = "Renova Town", pos = _vn(1650, 220, 1320), radius = 500 },
							{ name = "Scroomville", pos = _vn(1860, 85, 1180), radius = 380 },
							{ name = "Central Sanctuary", pos = _vn(6140, 1344, 105), radius = 420 },
							{ name = "Southern Sanctuary", pos = _vn(-820, 120, 1180), radius = 400 },
							{ name = "Flowerlight Town", pos = _vn(-680, 110, -240), radius = 380 },
							{ name = "Sunken Passage", pos = _vn(-155, -240, -110), radius = 450 },
							{ name = "Lannis's Lab", pos = _vn(-235, 310, -1515), radius = 140 },
							{ name = "Skycastle", pos = _vn(120, 1850, -90), radius = 900 },
							{ name = "Cavern Sanctuary", pos = _vn(3200, -120, -800), radius = 600 },
							{ name = "Flagellant's Spire", pos = _vn(4100, 480, 200), radius = 500 },
						}
						function bO.getTrinketArea(b9)
							local b_ = nil
							if _tf(b9) == "Vector3" then
								b_ = b9
							elseif _tf(b9) == "Instance" then
								if b9:IsA("BasePart") then
									b_ = b9.Position
								elseif b9:IsA("Model") and b9.PrimaryPart then
									b_ = b9.PrimaryPart.Position
								else
									local bp = b9:FindFirstChildWhichIsA("BasePart")
									if bp then
										b_ = bp.Position
									end
								end
							end
							if not b_ then
								return "Unknown"
							end
							local gx = _mf(b_.X / 4 + 0.5) * 4
							local gy = _mf(b_.Y / 4 + 0.5) * 4
							local gz = _mf(b_.Z / 4 + 0.5) * 4
							local cc = gx .. "," .. gy .. "," .. gz
							if b7[cc] then
								return b7[cc]
							end
							local ce = "Wilderness"
							local cg = math.huge
							local ci = workspace:FindFirstChild("AreaMarkers") or workspace:FindFirstChild("Locations")
							if ci then
								for _, m in _ip(ci:GetChildren()) do
									if m:IsA("BasePart") then
										local d = (m.Position - b_).Magnitude
										if d < cg then
											cg = d
											ce = m.Name
										end
									end
								end
							end
							for _, z in _ip(b8) do
								local d = (z.pos - b_).Magnitude
								if d <= z.radius and d < cg then
									cg = d
									ce = z.name
								end
							end
							b7[cc] = ce
							return ce
						end
						function bO.isInLannisLab(b9)
							local b_ = bz.getRoot()
							if not b_ then
								return _F
							end
							b9 = b9 or 300
							for _, cc in _ip(workspace:GetChildren()) do
								if cc.Name == "Part" and cc:IsA("BasePart") and cc:FindFirstChild("ID") then
									if (cc.Position - b_.Position).Magnitude <= b9 then
										if bO.getTrinketArea(cc) == "Lannis's Lab" then
											return _T
										end
									end
								end
							end
							return bO.getTrinketArea(b_.Position) == "Lannis's Lab"
						end
						function bO.clearCache()
							table.clear(b7)
						end
						bt.identifyTrinket = bN.identifyTrinket
						bt.identifyIngredient = bN.identifyIngredient
						bt.identifyOre = bN.identifyOre
						bt.trinketArea = bO.getTrinketArea
						bt.potionRecipes = bN.PotionRecipes
						bt.potionNames = {
							"Health Potion",
							"Tespian Elixir",
							"Featherfall Potion",
							"Switch Witch",
							"Liquid Wisdom",
							"Bone Growth",
						}
						bt.artifacts = {
							["Azael Horn"] = _T,
							["Philosopher's Stone"] = _T,
							["PhilosophersStone"] = _T,
							["Mysterious Artifact"] = _T,
							["Amulet of the White King"] = _T,
							["Lannis's Amulet"] = _T,
							["Phoenix Down"] = _T,
							["Howler Friend"] = _T,
						}
					end
					do
						bQ.RANGE =
							{ opalHold = 120, opalClear = 160, shrieker = 140, playerDanger = 95, criticalGate = 140 }
						function bQ.isCharacterAlive()
							local b7 = bz.getCharacter()
							local b8 = bz.getHumanoid()
							local b9 = bz.getRoot()
							return b7 ~= nil and b9 ~= nil and b8 ~= nil and b8.Health > 0
						end
						function bQ.getServerStats()
							local b7 = { ping = 80, serverName = "", region = "", days = 0 }
							local pg = bJ and bJ:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return b7
							end
							local b8 = pg:FindFirstChild("ServerStatsGui")
							if b8 then
								local fr = b8:FindFirstChild("Frame")
								local b9 = fr and fr:FindFirstChild("Stats")
								if b9 and b9:IsA("TextLabel") then
									local b_ = b9.Text or ""
									b7.serverName = b_:match("Server Name:%s*(.-)\n")
										or b_:match("Server Name:%s*(.+)")
										or ""
									b7.region = b_:match("Server Region:%s*(.+)") or ""
								end
							end
							if bJ and bJ:FindFirstChild("Data") then
								local d = bJ.Data
								local b9 = d:FindFirstChild("Days") or d:FindFirstChild("DaysSurvived")
								if b9 and (b9:IsA("IntValue") or b9:IsA("NumberValue")) then
									b7.days = _tn(b9.Value) or 0
								end
							end
							local b9, b_ = _pc(function()
								return bJ:GetNetworkPing()
							end)
							if b9 and type(b_) == "number" then
								b7.ping = _mf(b_ * 1000 + 0.5)
							end
							return b7
						end
						function bQ.currentDay()
							local b7 = bQ.getServerStats()
							return b7.days or 0
						end
						function bQ.hasSpawnForcefield()
							local b7 = bz.getCharacter()
							if not b7 then
								return _F
							end
							return b7:FindFirstChildOfClass("ForceField") ~= nil
						end
						function bQ.hasDangerTag()
							if bz.isInDanger and bz.isInDanger() then
								return _T
							end
							local b7 = bz.getCharacter()
							if b7 and (b7:FindFirstChild("Danger") or b7:FindFirstChild("CombatTag")) then
								return _T
							end
							local pg = bJ and bJ:FindFirstChildOfClass("PlayerGui")
							local dg = pg and pg:FindFirstChild("DangerGui")
							if dg and dg.Enabled then
								return _T
							end
							return _F
						end
						function bQ.awaitPlaced(b7, b8)
							local b9 = tick() + (b8 or 40)
							while tick() < b9 and not S.Unloaded do
								local b_ = bz.getCharacter()
								local cc = bz.getHumanoid()
								local ce = bz.getRoot()
								if b_ and ce and cc and cc.Health > 0 then
									if not b7 or b7(b_, ce, cc) then
										return _T
									end
								end
								_tkw(0.25)
							end
							return _F
						end
						function bQ.waitForDangerClear(b7)
							local b8 = tick() + (b7 or 45)
							while tick() < b8 and not S.Unloaded do
								if not bQ.hasDangerTag() then
									return _T
								end
								_tkw(0.4)
							end
							return not bQ.hasDangerTag()
						end
						function bQ.detectShrieker(b7)
							b7 = b7 or bQ.RANGE.shrieker
							local b8 = bz.getRoot()
							local b9 = workspace:FindFirstChild("Live")
							if not b8 or not b9 then
								return nil, nil
							end
							local b_, cc = nil, b7
							for _, m in _ip(b9:GetChildren()) do
								if m:IsA("Model") and m.Name:find("Shrieker", 1, _T) then
									local mi = m:FindFirstChild("MonsterInfo")
									local ce = mi and mi:FindFirstChild("Master")
									local cg = ce and bJ and (_ts(ce.Value) == bJ.Name or ce.Value == bJ)
									local ci = m:FindFirstChild("HumanoidRootPart")
									local cj = m:FindFirstChildOfClass("Humanoid")
									if ci and cj and cj.Health > 0 and not cg then
										local d = (ci.Position - b8.Position).Magnitude
										if d < cc then
											cc = d
											b_ = m
										end
									end
								end
							end
							return b_, cc
						end
						function bQ.detectNearbyThreat(b7, b8)
							local b9 = bz.getRoot()
							if not b9 then
								return nil, nil
							end
							b7 = b7 or bQ.RANGE.playerDanger
							for _, b_ in _ip(bC:GetPlayers()) do
								if b_ ~= bJ and b_.Character then
									if bz.isModerator and bz.isModerator(b_) then
										return b_, "Moderator"
									end
									local cc = b_.Character:FindFirstChild("HumanoidRootPart")
									local ce = b_.Character:FindFirstChildOfClass("Humanoid")
									if cc and ce and ce.Health > 0 then
										local d = (cc.Position - b9.Position).Magnitude
										if d <= b7 then
											local cg = b8 and bz.isAlly and bz.isAlly(b_)
											if not cg then
												if bz.isIllusionist and bz.isIllusionist(b_) then
													return b_, "Illusionist"
												end
												if
													b_.Character:FindFirstChild("OpalShard")
													or b_.Character:FindFirstChild("Opal Shard")
												then
													return b_, "OpalShard"
												end
												return b_, "Player"
											end
										end
									end
								end
							end
							return nil, nil
						end
						function bQ.computeOpalClearPosition(b7, b8)
							local b9 = bz.getRoot()
							if not b9 or not b7 then
								return nil
							end
							local b_ = _vn(b9.Position.X - b7.X, 0, b9.Position.Z - b7.Z)
							if b_.Magnitude < 0.1 then
								b_ = _vn(1, 0, 0)
							end
							return _vn(b7.X, b9.Position.Y, b7.Z) + b_.Unit * (b8 or bQ.RANGE.opalClear)
						end
						function bQ.isCaptchaOpen()
							local pg = bJ and bJ:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return _F
							end
							local b7 = pg:FindFirstChild("Captcha")
							if b7 then
								if b7:IsA("ScreenGui") and not b7.Enabled then
									return _F
								end
								local mf = b7:FindFirstChild("MainFrame")
								if mf and mf.Visible then
									return _T
								end
							end
							return _F
						end
						function bQ.detectAAGunOrCeleritasVFX()
							local b7 = workspace:FindFirstChild("ClientVFX") or workspace:FindFirstChild("Thrown")
							local b8 = bz.getRoot()
							if not b7 or not b8 then
								return _F, nil
							end
							for _, b9 in _ip(b7:GetChildren()) do
								if b9:IsA("BasePart") and (b9.Position - b8.Position).Magnitude <= 90 then
									local nm = b9.Name:lower()
									if nm:find("laser") or nm:find("snap") or nm:find("celeritas") then
										return _T, b9
									end
								end
							end
							return _F, nil
						end
						local b7 = { name = "default", path_points = {} }
						bP.CurrentPath = b7
						bP.Running = _F
						bP.StopRequested = _F
						function bP.isSignificantPoint(pt)
							if pt == nil then
								return _T
							end
							return pt.action ~= nil
								or pt.is_gate_point == _T
								or pt.condition ~= nil
								or pt.wait_for_trinket == _T
								or pt.wait_for_node == _T
								or (_tn(pt.wait_time) or 0) > 0
						end
						function bP.getPointKind(pt)
							if type(pt) ~= "table" then
								return "normal"
							end
							if pt.action then
								return _ts(pt.action)
							elseif pt.is_gate_point then
								return "gate"
							elseif pt.wait_for_node then
								return "node"
							elseif pt.wait_for_trinket then
								return "wait"
							end
							return "normal"
						end
						local function b8(pt)
							local p = pt.position
							return {
								x = p and p.X or 0,
								y = p and p.Y or 0,
								z = p and p.Z or 0,
								wait_for_trinket = pt.wait_for_trinket or _F,
								wait_for_node = pt.wait_for_node or _F,
								wait_time = _tn(pt.wait_time) or 0,
								is_gate_point = pt.is_gate_point or _F,
								gate_location = pt.gate_location,
								action = pt.action,
								tool = pt.tool,
								condition = pt.condition,
							}
						end
						local function b9(b_)
							if type(b_) ~= "table" then
								return nil
							end
							return {
								position = _vn(_tn(b_.x) or 0, _tn(b_.y) or 0, _tn(b_.z) or 0),
								wait_for_trinket = b_.wait_for_trinket == _T,
								wait_for_node = b_.wait_for_node == _T,
								wait_time = _tn(b_.wait_time) or 0,
								is_gate_point = b_.is_gate_point == _T,
								gate_location = b_.gate_location,
								action = b_.action,
								tool = b_.tool,
								condition = b_.condition,
							}
						end
						function bP.savePath(b_)
							b_ = b_ or b7.name or "default"
							b7.name = b_
							local cc = { name = b_, path_points = {} }
							for _, pt in _ip(b7.path_points) do
								_tin(cc.path_points, b8(pt))
							end
							bM.writeJson(bL.getPathsDir() .. "/" .. b_ .. ".json", cc)
							b2("Saved trinket path: " .. b_ .. " (" .. #cc.path_points .. " pts)")
						end
						function bP.loadPath(b_)
							if not b_ or b_ == "" then
								return _F
							end
							local cc = bM.readJson(bL.getPathsDir() .. "/" .. b_ .. ".json", nil)
							if type(cc) ~= "table" or type(cc.path_points) ~= "table" then
								return _F
							end
							local ce = {}
							for _, cg in _ip(cc.path_points) do
								local ci = b9(cg)
								if ci then
									_tin(ce, ci)
								end
							end
							b7.name = b_
							b7.path_points = ce
							b2("Loaded path " .. b_ .. " (" .. #ce .. " pts)")
							return _T
						end
						function bP.deletePath(b_)
							if not b_ or b_ == "" then
								return _F
							end
							bM.delFile(bL.getPathsDir() .. "/" .. b_ .. ".json")
							b2("Deleted path: " .. b_)
							return _T
						end
						function bP.recordPoint(b_, cc)
							local ce = bz.getRoot()
							if not ce then
								b2("No character to record from")
								return _F
							end
							_tin(
								b7.path_points,
								{
									position = ce.Position,
									wait_for_trinket = b_ == _T,
									wait_for_node = _F,
									wait_time = _tn(cc) or _tn(b4("PointWaitTime", 0)) or 0,
								}
							)
							return _T
						end
						function bP.recordGatePoint(b_)
							local cc = bz.getRoot()
							if not cc then
								b2("No character to record from")
								return _F
							end
							_tin(
								b7.path_points,
								{
									position = cc.Position,
									is_gate_point = _T,
									gate_location = b_ or b4("GateLocation", "Sentinel"),
									wait_for_trinket = _F,
									wait_time = 0,
								}
							)
							return _T
						end
						function bP.insertEquipAction(b_, cc)
							local ce = bz.getRoot()
							local cg = ce and ce.Position or _V3.zero
							local ci = _mc((b_ or #b7.path_points) + 1, 1, #b7.path_points + 1)
							_tin(
								b7.path_points,
								ci,
								{ position = cg, action = "equip", tool = cc or "", wait_for_trinket = _F, wait_time = 0 }
							)
							return ci
						end
						function bP.findNearestStartPoint(b_)
							local cc = bz.getRoot()
							if not cc or #b7.path_points == 0 then
								return 1, math.huge
							end
							local ce = b7.path_points[1]
							local cg = (ce.position - cc.Position).Magnitude
							if cg <= (b_ or 180) then
								return 1, cg
							end
							local ci, cj = 1, cg
							for i, pt in _ip(b7.path_points) do
								if not pt.is_gate_point then
									local d = (pt.position - cc.Position).Magnitude
									if d < cj then
										cj = d
										ci = i
									end
								end
							end
							return ci, cj
						end
						function bP.findFirstGatePoint()
							for i, pt in _ip(b7.path_points) do
								if pt.is_gate_point then
									return i, pt
								end
							end
							return nil, nil
						end
						function bP.castGateToLocation(b_)
							local cc = _ts(b_ or "Sentinel")
							local ce = bN.findOwnedItem("Gate")
							local cg = bz.getCharacter()
							local ci = bz.getHumanoid()
							if not ce or not cg or not ci then
								return _F
							end
							if ce.Parent ~= cg then
								_pc(function()
									ci:EquipTool(ce)
								end)
								_tkw(0.2)
							end
							local ok = _pc(function()
								local cj = bD:FindFirstChild("Requests")
									and (bD.Requests:FindFirstChild("Gate") or bD.Requests:FindFirstChild("GateCast"))
								if cj and cj:IsA("RemoteEvent") then
									cj:FireServer(cc)
								else
									bz.fireCharRemote("LeftClick", _cf())
								end
							end)
							bL.logDebug("Gate: attempting -> " .. cc)
							return ok
						end
						function bP.moveToPosition(b_, cc, ce)
							local cg = bz.getRoot()
							if not cg or not b_ then
								return _F
							end
							cc = _tn(cc) or _tn(b4("TrinketBotSpeed", 140)) or 140
							local ci = (b_ - cg.Position).Magnitude
							if ci <= 6 then
								return _T
							end
							if bz.walkOrTeleportTo then
								local ok = _pc(function()
									bz.walkOrTeleportTo(b_, cc)
								end)
								if ok then
									return _T
								end
							end
							local cj = _mx(1, math.ceil(ci / _mx(18, cc * 0.1)))
							local ck = cg.Position
							for cl = 1, cj do
								if S.Unloaded or (ce and ce()) then
									return _F
								end
								cg = bz.getRoot()
								if not cg then
									return _F
								end
								local cn = cl / cj
								cg.CFrame = _cf(ck:Lerp(b_, cn))
								_tkw(0.05)
							end
							return _T
						end
						function bP.runPath(b_, cc)
							if bP.Running then
								return _F
							end
							if #b7.path_points == 0 then
								return _F
							end
							bP.Running = _T
							bP.StopRequested = _F
							local ce, cg = bP.findNearestStartPoint(200)
							if ce > 1 then
								bL.logDebug(_sf("Start: %.0f studs from point 1, starting at point %d", cg, ce))
							end
							for ci = ce, #b7.path_points do
								if S.Unloaded or bP.StopRequested or (cc and cc()) then
									bL.logDebug(_sf("Path stopped at point %d/%d", ci, #b7.path_points))
									break
								end
								local pt = b7.path_points[ci]
								if pt.is_gate_point then
									local cj, ck = bQ.detectNearbyThreat(bQ.RANGE.criticalGate, _T)
									if cj and ck == "Moderator" then
										bL.logDebug("Moderator within critical distance pre-gate - stopping path")
										break
									end
									bP.moveToPosition(pt.position, b4("TrinketBotSpeed", 140), cc)
									bP.castGateToLocation(pt.gate_location or b4("GateLocation", "Sentinel"))
									_tkw(2.2)
								else
									local ok = bP.moveToPosition(pt.position, b4("TrinketBotSpeed", 140), cc)
									if not ok then
										break
									end
									if pt.action == "equip" and pt.tool and pt.tool ~= "" then
										local cj = bN.findOwnedItem(pt.tool)
										local ck = bz.getHumanoid()
										if cj and ck then
											_pc(function()
												ck:EquipTool(cj)
											end)
										end
									elseif pt.action == "craft" and bS.runCraft then
										bS.runCraft("Smithing", b4("WeaponType", "Mythril Sword"))
									end
									if pt.wait_for_trinket or (pt.wait_time or 0) > 0 then
										local wt = _mx(_tn(pt.wait_time) or 0.4, pt.wait_for_trinket and 0.6 or 0)
										_tkw(wt)
									end
								end
								if b_ then
									b_(ci, pt)
								end
							end
							bP.Running = _F
							return _T
						end
					end
					do
						local function b7(b8, b9, b_)
							if b_ then
								if bN.isHighPriorityLoot(b8, b9) then
									if b8 == "Ice Essence" then
										return b4("CastlePickupIceEssence", _T) == _T
									elseif bN.isScrollName(b8) then
										return b4("CastlePickupScrolls", _T) == _T
									end
									return b4("CastlePickupMythicsArtifacts", _T) == _T
								end
								if bN.isEventItem(b8) then
									return b4("CastlePickupEventItems", _F) == _T
								end
								return b4("CastlePickupTrinkets", _F) == _T
							else
								if bN.isArtifact(b8) or (b9 >= 5) then
									return b4("PickupMythicsArtifacts", _T) == _T
								elseif bN.isEventItem(b8) then
									return b4("PickupEventItems", _F) == _T
								elseif b8 == "Ice Essence" then
									return b4("PickupIceEssence", _T) == _T
								elseif bN.isScrollName(b8) then
									return b4("PickupScrolls", _T) == _T
								end
								return b4("PickupTrinkets", _T) == _T
							end
						end
						function bR.collectInstance(b8)
							if not b8 or not b8.Parent then
								return _F
							end
							local b9 = bz.getRoot()
							if not b9 then
								return _F
							end
							local cd = b8:FindFirstChildWhichIsA("ClickDetector", _T)
							local pp = b8:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if cd then
								return bM.fireClick(cd)
							elseif pp then
								return bM.firePrompt(pp)
							elseif b8:IsA("BasePart") then
								return bM.fireTouch(b9, b8)
							end
							return _F
						end
						function bR.scanAndPickupTrinkets(b8, b9)
							local b_ = bz.getRoot()
							if not b_ then
								return 0
							end
							b8 = _tn(b8) or _tn(b4("TrinketRange", 1200)) or 1200
							local cc = 0
							local ce = b4("KickTrinketList", {})
							local cg = b4("KickOnTrinket", _F) == _T
							for _, ci in _ip(workspace:GetChildren()) do
								if S.Unloaded then
									break
								end
								if ci:IsA("BasePart") or ci:IsA("Model") then
									local cj, ck = bN.identifyTrinket(ci)
									if cj then
										if cj == "Azael Horn" and not b7(cj, ck, b9) then
											continue
										end
										if b7(cj, ck, b9) then
											local cl = ci:IsA("BasePart") and ci
												or ci:FindFirstChildWhichIsA("BasePart")
											if cl and (cl.Position - b_.Position).Magnitude <= b8 then
												local cn = _tn(b4("TrinketBotSpeed", 140)) or 140
												bP.moveToPosition(cl.Position + _vn(0, 2, 0), cn)
												_tkw(0.08)
												if bR.collectInstance(ci) then
													cc += 1
													bL.logDebug("Picked up trinket: " .. _ts(cj))
													if cg and type(ce) == "table" and ce[cj] then
														local co = b4("CastleStayInServer", _F)
														if not co and not bQ.hasDangerTag() then
															b2("Kick-on-trinket triggered: " .. _ts(cj))
															bz.returnToMenuSafe()
															return cc
														end
													end
												end
											end
										end
									end
								end
							end
							return cc
						end
						function bR.lootAreaOnce(b8)
							local b9 = bz.getRoot()
							if not b9 then
								return 0
							end
							b8 = _tn(b8) or _tn(b4("LootAreaRadius", 85)) or 85
							local b_ = 0
							for _, cc in _ip(workspace:GetDescendants()) do
								if cc:IsA("ClickDetector") and cc.Parent and cc.Parent:IsA("BasePart") then
									if (cc.Parent.Position - b9.Position).Magnitude <= b8 then
										local ce = bN.identifyTrinket(cc.Parent) or bN.identifyIngredient(cc.Parent)
										if ce ~= "Blood Thorn" and ce ~= "Azael Horn" then
											if bM.fireClick(cc) then
												b_ += 1
											end
										elseif ce == "Azael Horn" and b4("PickupMythicsArtifacts", _T) then
											if bM.fireClick(cc) then
												b_ += 1
											end
										end
									end
								end
							end
							if b_ > 0 then
								b2("Loot Area collected " .. b_ .. " item(s)")
							end
							return b_
						end
						function bR.scanBagsOnce()
							local b8 = bz.getRoot()
							if not b8 then
								return 0
							end
							local b9 = _tn(b4("BotBagRange", 45)) or 45
							local b_ = workspace:FindFirstChild("Thrown") or workspace
							local cc = 0
							for _, ce in _ip(b_:GetChildren()) do
								if ce.Name == "MoneyBag" or ce.Name == "ToolBag" then
									local cg = ce:IsA("BasePart") and ce or ce:FindFirstChildWhichIsA("BasePart")
									if cg and (cg.Position - b8.Position).Magnitude <= b9 then
										bM.fireTouch(b8, cg)
										local cd = ce:FindFirstChildWhichIsA("ClickDetector", _T)
										if cd then
											bM.fireClick(cd)
										end
										cc += 1
									end
								end
							end
							return cc
						end
						function bR.updateBagRangeCircle()
							local b8 = b4("ShowBagRange", _F) == _T
							if not b8 then
								if b1.BagCircle then
									_pc(function()
										b1.BagCircle.Visible = _F
									end)
								end
								return
							end
							if type(Drawing) ~= "table" and type(Drawing) ~= "function" then
								return
							end
							if not b1.BagCircle then
								local ok, c = _pc(Drawing.new, "Circle")
								if ok and c then
									c.Thickness = 1.5
									c.NumSides = 48
									c.Color = _cr(255, 210, 95)
									c.Filled = _F
									b1.BagCircle = c
								end
							end
							local b9 = b1.BagCircle
							local b_ = bz.getRoot()
							local cc = workspace.CurrentCamera
							if b9 and b_ and cc then
								local v, ce = cc:WorldToViewportPoint(b_.Position)
								if ce then
									b9.Position = _v2(v.X, v.Y)
									b9.Radius = _mc((_tn(b4("BotBagRange", 45)) or 45) * 2.5, 16, 400)
									b9.Visible = _T
								else
									b9.Visible = _F
								end
							elseif b9 then
								b9.Visible = _F
							end
						end
						function bR.scanIngredientsOnce()
							local b8 = bz.getRoot()
							if not b8 then
								return 0
							end
							local b9 = _tn(b4("IngredientRange", 180)) or 180
							local b_ = b4("IngredientTypes", {})
							local cc = type(b_) == "table" and next(b_) ~= nil
							local ce = 0
							for _, cg in _ip(workspace:GetDescendants()) do
								if cg:IsA("ClickDetector") and cg.Parent and cg.Parent:IsA("BasePart") then
									local ci = bN.identifyIngredient(cg.Parent)
									if ci and ci ~= "Blood Thorn" then
										if not cc or b_[ci] then
											if (cg.Parent.Position - b8.Position).Magnitude <= b9 then
												bP.moveToPosition(
													cg.Parent.Position + _vn(0, 2, 0),
													b4("TrinketBotSpeed", 140)
												)
												if bM.fireClick(cg) then
													ce += 1
													_tkw(0.12)
												end
											end
										end
									end
								end
							end
							return ce
						end
						function bS.equipPickaxe()
							local b8 = bz.getCharacter()
							local b9 = bz.getHumanoid()
							local bp = bJ and bJ:FindFirstChildOfClass("Backpack")
							if not b8 or not b9 or not bp then
								return _F
							end
							local b_ = bp:FindFirstChild("Pickaxe") or b8:FindFirstChild("Pickaxe")
							if not b_ then
								b2("Node: no Pickaxe in backpack/character - can't mine")
								return _F
							end
							if b_.Parent ~= b8 then
								b9:UnequipTools()
								b9:EquipTool(b_)
								_tkw(0.15)
							end
							return _T
						end
						function bR.mineSelectedOresOnce()
							local b8 = bz.getRoot()
							if not b8 then
								return 0
							end
							local b9 = b4("NodeOres", {})
							local b_ = type(b9) == "table" and next(b9) ~= nil
							local cc = 0
							for _, ce in _ip(workspace:GetDescendants()) do
								if S.Unloaded then
									break
								end
								if ce:IsA("BasePart") or ce:IsA("Model") then
									local cg = bN.identifyOre(ce)
									if cg and (not b_ or b9[cg]) then
										local cd = ce:FindFirstChildWhichIsA("ClickDetector", _T)
										local ci = ce:IsA("BasePart") and ce or ce:FindFirstChildWhichIsA("BasePart")
										if cd and ci and (ci.Position - b8.Position).Magnitude <= 200 then
											if not bS.equipPickaxe() then
												return cc
											end
											bP.moveToPosition(ci.Position + _vn(0, 2.5, 0), b4("TrinketBotSpeed", 140))
											if bM.fireClick(cd) then
												cc += 1
												_tkw(0.1)
											end
										end
									end
								end
							end
							return cc
						end
						bS.ActiveSmithing = _F
						bS.ActiveAlchemy = _F
						function bS.hasTrait(b8)
							local b9 = bz.getCharacter()
							local bp = bJ and bJ:FindFirstChildOfClass("Backpack")
							local b_ = b8:lower()
							if b9 then
								for _, c in _ip(b9:GetChildren()) do
									if c.Name:lower():find(b_, 1, _T) then
										return _T
									end
								end
							end
							if bp then
								for _, c in _ip(bp:GetChildren()) do
									if c.Name:lower():find(b_, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function bS.canDoubleCraft()
							return bS.hasTrait("Double Craft") and not bS.hasTrait("Snake Blood")
						end
						function bS.findSmithStation()
							local b8 = bz.getRoot()
							if not b8 then
								return nil, nil
							end
							local b9 = workspace:FindFirstChild("NPCs")
							if b9 then
								for _, b_ in _ip(b9:GetChildren()) do
									if b_.Name:lower():find("blacksmith") or b_.Name:lower():find("smith") then
										local cd = b_:FindFirstChildWhichIsA("ClickDetector", _T)
										local cc = b_:FindFirstChild("HumanoidRootPart")
										if cd and cc then
											return b_, cd
										end
									end
								end
							end
							return nil, nil
						end
						function bS.findCauldron()
							local b8 = bz.getRoot()
							if not b8 then
								return nil, nil
							end
							for _, b9 in _ip(workspace:GetDescendants()) do
								if b9.Name:lower():find("cauldron") and (b9:IsA("Model") or b9:IsA("BasePart")) then
									local b_ = b9:IsA("BasePart") and b9 or b9:FindFirstChildWhichIsA("BasePart")
									local cd = b9:FindFirstChildWhichIsA("ClickDetector", _T)
									if b_ and cd and (b_.Position - b8.Position).Magnitude <= 350 then
										return b_, cd
									end
								end
							end
							return nil, nil
						end
						function bS.runCraft(b8, b9)
							if b8 ~= "Alchemy" then
								bS.ActiveSmithing = _T
							else
								bS.ActiveAlchemy = _T
							end
							local b_ = 0
							local ok = _F
							if b8 == "Alchemy" then
								local cc = bN.PotionRecipes[b9]
								if not cc then
									bS.ActiveAlchemy = _F
									return _F, 0, "Unknown potion recipe"
								end
								for _, ce in _ip(cc) do
									if not bN.findOwnedItem(ce) then
										bS.ActiveAlchemy = _F
										return _F, 0, "Missing ingredient: " .. ce
									end
								end
								local ce, cd = bS.findCauldron()
								if not ce or not cd then
									bS.ActiveAlchemy = _F
									return _F, 0, "No cauldron in range"
								end
								bP.moveToPosition(ce.Position + _vn(0, 3, 0), 120)
								for _, cg in _ip(cc) do
									local ci = bN.findOwnedItem(cg)
									local cj = bz.getHumanoid()
									if ci and cj then
										cj:EquipTool(ci)
										_tkw(0.12)
										bM.fireClick(cd)
										_tkw(0.25)
									end
								end
								b_ = 1
								ok = _T
							else
								local cc = bN.WeaponCraftRecipes[b9]
								local ce = cc and cc.bars or 3
								local cg = cc and cc.barName or "Mythril Bar"
								local ci = cc and cc.ore or "Mythril"
								local cj = bN.countOwnedItem(cg)
								local ck = bN.countOwnedItem(ci)
								if cj < ce and ck < ce then
									bS.ActiveSmithing = _F
									return _F, 0, "Insufficient ore/bars for " .. _ts(b9)
								end
								local cl, cd = bS.findSmithStation()
								if cl and cd then
									local cn = cl:FindFirstChild("HumanoidRootPart")
									if cn then
										bP.moveToPosition(cn.Position + _vn(0, 2, 3), 120)
									end
									bM.fireClick(cd)
									_tkw(_tn(b4("AutoCraftDelay", 0.5)) or 0.5)
									bz.fireDialogue(b9)
									b_ = bS.canDoubleCraft() and 2 or 1
									ok = _T
								else
									bS.ActiveSmithing = _F
									return _F, 0, "Blacksmith NPC not found"
								end
							end
							bS.ActiveAlchemy = _F
							bS.ActiveSmithing = _F
							return ok, b_, ok and "Done" or "Stopped"
						end
						function bS.runAutoCraftLoop()
							if bZ.AutoCraft then
								return
							end
							bZ.AutoCraft = _T
							_tks(function()
								while b4("AutoCraft", _F) and not S.Unloaded do
									local b8 = b4("WeaponType", "Mythril Sword")
									local ok = bS.runCraft("Smithing", b8)
									if not ok then
										b3("AutoCraft", _F)
										break
									end
									_tkw(_tn(b4("AutoCraftDelay", 0.6)) or 0.6)
								end
								bZ.AutoCraft = _F
							end)
						end
						function bS.runAutoPotionLoop()
							if bZ.AutoPotion then
								return
							end
							bZ.AutoPotion = _T
							_tks(function()
								while b4("AutoPotion", _F) and not S.Unloaded do
									local b8 = b4("PotionType", "Health Potion")
									local ok, _, b9 = bS.runCraft("Alchemy", b8)
									if not ok then
										b2("Potion crafting stopped: " .. _ts(b9))
										b3("AutoPotion", _F)
										break
									end
									_tkw(0.8)
								end
								bZ.AutoPotion = _F
							end)
						end
						local b8 = _F
						function bT.handleBardButton(b9)
							if not b4("AutoBard", _F) or not b8 then
								return
							end
							if b9 and b9:IsA("ImageButton") and b9.Name == "Button" then
								if b9.Parent and b9.Parent:IsA("LayerCollector") then
									b9.Parent.Enabled = _T
								end
								_tkw(0.9 + math.random(3, 11) / 100)
								if b4("AutoBard", _F) and b8 and b9.Parent then
									bM.fireGui(b9)
								end
							end
						end
						function bT.attachBardGui(b9)
							if not b9 or b9.Name ~= "BardGui" then
								return
							end
							for _, b_ in _ip(b9:GetDescendants()) do
								if b_:IsA("ImageButton") and b_.Name == "Button" then
									_tks(bT.handleBardButton, b_)
								end
							end
							b5(
								"BardDesc",
								b9.DescendantAdded:Connect(function(b_)
									if b_:IsA("ImageButton") and b_.Name == "Button" then
										_tks(bT.handleBardButton, b_)
									end
								end)
							)
						end
						function bT.autoBardSetup()
							if b8 then
								return
							end
							if not bM.hasSignalTools() then
								b2("Auto Bard needs replicatesignal or firesignal (unsupported executor)")
								b3("AutoBard", _F)
								return
							end
							b8 = _T
							local pg = bJ and bJ:FindFirstChildOfClass("PlayerGui")
							if pg then
								local b9 = pg:FindFirstChild("BardGui")
								if b9 then
									bT.attachBardGui(b9)
								end
								b5(
									"BardGuiWatch",
									pg.ChildAdded:Connect(function(ch)
										if ch.Name == "BardGui" and b4("AutoBard", _F) then
											bT.attachBardGui(ch)
										end
									end)
								)
							end
						end
						function bT.autoBardClear()
							b8 = _F
							b5("BardGuiWatch", nil)
							b5("BardDesc", nil)
						end
						bt.autoBardSetup = bT.autoBardSetup
						bt.autoBardClear = bT.autoBardClear
						function bT.dropMatchingItems(b9)
							local b_ = bz.getCharacter()
							local cc = bz.getHumanoid()
							local bp = bJ and bJ:FindFirstChildOfClass("Backpack")
							if not b_ or not cc or not bp then
								return 0
							end
							local ce = 0
							for _, cg in _ip(bp:GetChildren()) do
								if cg:IsA("Tool") and b9(cg) then
									cc:EquipTool(cg)
									_tkw(0.08)
									if cg.Parent == b_ then
										cg.Parent = workspace
									end
									if bH then
										_pc(function()
											bH:SendKeyEvent(_T, Enum.KeyCode.Backspace, _F, game)
											_tkw(0.03)
											bH:SendKeyEvent(_F, Enum.KeyCode.Backspace, _F, game)
										end)
									end
									ce += 1
									_tkw(0.1)
								end
							end
							return ce
						end
						function bT.dropRottenFoodOnce()
							return bT.dropMatchingItems(function(b9)
								return bN.isRottenItem(b9)
							end)
						end
						function bT.feedOrConsumeOnce()
							local b9 = bz.getCharacter()
							local b_ = bz.getHumanoid()
							if not b9 or not b_ or b_.Health <= 0 then
								return _F
							end
							for _, cc in _ip(bN.ConsumableFoods) do
								local ce = bN.findOwnedItem(cc)
								if ce and not bN.isRottenItem(ce) then
									b_:EquipTool(ce)
									_tkw(0.1)
									bz.fireCharRemote("LeftClick", _cf())
									_pc(function()
										ce:Activate()
									end)
									return _T
								end
							end
							return _F
						end
						function bT.burnItemsOrTrashOnce()
							local b9 = bz.getCharacter()
							local b_ = bz.getRoot()
							if not b9 or not b_ then
								return _F
							end
							for _, cc in _ip(workspace:GetDescendants()) do
								if
									cc:IsA("BasePart")
									and (
										cc.Name:lower():find("campfire")
										or cc.Name:lower():find("brazier")
										or cc.Name:lower():find("fire")
									)
								then
									if (cc.Position - b_.Position).Magnitude <= 120 then
										local cd = cc:FindFirstChildWhichIsA("ClickDetector", _T)
										local pp = cc:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if cd or pp then
											bP.moveToPosition(cc.Position + _vn(0, 2.5, 0), 110)
											if cd then
												bM.fireClick(cd)
											else
												bM.firePrompt(pp)
											end
											return _T
										end
									end
								end
							end
							return _F
						end
						function bT.sellTrinketsOnce(b9)
							local b_ = workspace:FindFirstChild("NPCs")
							local cc = bz.getRoot()
							if not b_ or not cc then
								return 0
							end
							local ce, cg, ci = nil, nil, nil
							for _, cj in _ip(b_:GetChildren()) do
								local nm = cj.Name:lower()
								if nm:find("merchant") or nm:find("collector") or nm:find("trinket") then
									local r = cj:FindFirstChild("HumanoidRootPart")
									local cd = cj:FindFirstChildWhichIsA("ClickDetector", _T)
									if r and cd then
										ce, cg, ci = cj, r, cd
										break
									end
								end
							end
							if not ce or not cg or not ci then
								return 0
							end
							local cj = bz.getHumanoid()
							if not cj then
								return 0
							end
							bP.moveToPosition(cg.Position + _vn(0, 2, 3), 130)
							local ck = 0
							for _, cl in _ip(bN.getOwnedTools()) do
								local cn = bN.Trinkets[cl.Name]
								if
									cn
									and (cn.value or 0) > 0
									and not bN.isArtifact(cl.Name)
									and not (b9 and b9[cl.Name])
								then
									cj:EquipTool(cl)
									_tkw(0.1)
									bM.fireClick(ci)
									_tkw(0.25)
									bz.fireDialogue("Sell")
									bz.fireDialogue("Here")
									ck += 1
									_tkw(0.2)
								end
							end
							return ck
						end
						function bT.buyPickaxesToCount(b9)
							b9 = b9 or 1
							local b_ = bN.countOwnedItem("Pickaxe")
							if b_ >= b9 then
								return _T
							end
							local cc = workspace:FindFirstChild("NPCs")
							if not cc then
								return _F
							end
							for _, ce in _ip(cc:GetChildren()) do
								if
									ce.Name:lower():find("blacksmith")
									or ce.Name:lower():find("merchant")
									or ce.Name:lower():find("mine")
								then
									local r = ce:FindFirstChild("HumanoidRootPart")
									local cd = ce:FindFirstChildWhichIsA("ClickDetector", _T)
									if r and cd then
										bP.moveToPosition(r.Position + _vn(0, 2, 3), 120)
										while bN.countOwnedItem("Pickaxe") < b9 and not S.Unloaded do
											if bN.getSilverValue() < 25 then
												return _F
											end
											bM.fireClick(cd)
											_tkw(0.25)
											bz.fireDialogue("Pickaxe")
											_tkw(0.3)
										end
										return bN.countOwnedItem("Pickaxe") >= b9
									end
								end
							end
							return _F
						end
						function bT.tryPopPhoenixDown()
							local b9 = bz.getCharacter()
							local b_ = bz.getHumanoid()
							if not b9 or not b_ then
								return _F
							end
							local cc = b9:FindFirstChild("Lives")
								or (bJ:FindFirstChild("Data") and bJ.Data:FindFirstChild("Lives"))
							if cc and cc:IsA("IntValue") and cc.Value >= 3 then
								return _F
							end
							local pd = bN.findOwnedItem("Phoenix Down")
							if pd then
								b_:EquipTool(pd)
								_tkw(0.12)
								bz.fireCharRemote("LeftClick", _cf())
								_pc(function()
									pd:Activate()
								end)
								return _T
							end
							return _F
						end
						function bT.waitAutoResurrection(b9)
							return bQ.awaitPlaced(function(b_)
								return b_ ~= b9
							end, 40)
						end
					end
					do
						local b7 =
							{ _vn(1653, 237, 1348), _vn(1741, 234, 1317), _vn(1745, 200, 1317), _vn(1733, 89, 1316) }
						bU.SCROOM_LEDGE_WAYPOINTS = b7
						function bU.isScroomRace()
							if not bJ then
								return _F
							end
							local b8 = bJ:FindFirstChild("Data")
							local b9 = b8 and b8:FindFirstChild("Race")
							if b9 then
								return b9.Value == "Scroom" or b9.Value == "Metascroom"
							end
							return _F
						end
						function bU.countZombieScroomsNear(b8, b9, b_)
							local cc = workspace:FindFirstChild("Live")
							if not cc then
								return 0
							end
							local n = 0
							for _, m in _ip(cc:GetChildren()) do
								if m.Name:find("Zombie Scroom", 1, _T) then
									local r = m:FindFirstChild("HumanoidRootPart")
									local h = m:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 and (r.Position - b8).Magnitude <= b9 then
										if not b_ or _ma(r.Position.Y - b8.Y) <= b_ then
											n += 1
										end
									end
								end
							end
							return n
						end
						function bU.findClosestZombieScroom(b8)
							local b9 = workspace:FindFirstChild("Live")
							if not b9 then
								return nil, nil, math.huge
							end
							local b_, cc, ce = nil, nil, math.huge
							for _, m in _ip(b9:GetChildren()) do
								if m.Name:find("Zombie Scroom", 1, _T) then
									local r = m:FindFirstChild("HumanoidRootPart")
									local h = m:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local d = (r.Position - b8).Magnitude
										if d < ce then
											ce = d
											b_ = m
											cc = r.Position
										end
									end
								end
							end
							return b_, cc, ce
						end
						function bU.attackTargetModel(b8)
							local b9 = bz.getRoot()
							local b_ = bz.getCharacter()
							if not b9 or not b_ or not b8 then
								return _F
							end
							local cc = b8:FindFirstChild("HumanoidRootPart")
							local ce = b8:FindFirstChildOfClass("Humanoid")
							if not cc or not ce or ce.Health <= 0 then
								return _F
							end
							bP.moveToPosition(cc.Position + _vn(0, 4, 2.5), 140)
							bz.fireCharRemote("LeftClick", _cf(cc.Position))
							return _T
						end
						function bU.startScroomBot()
							if bZ.ScroomBot then
								return
							end
							if not bU.isScroomRace() and not b4("ScroomAllowAnyRace", _F) then
								b2("Scroom Bot: you must be a Scroom or Metascroom")
								b3("ScroomBotEnabled", _F)
								return
							end
							bZ.ScroomBot = _T
							bL.set("botstarted", "true")
							_tks(function()
								local b8 = 0
								while b4("ScroomBotEnabled", _F) and not S.Unloaded do
									local b9 = bz.getRoot()
									if b9 then
										local b_, cc = bU.findClosestZombieScroom(b9.Position)
										if b_ and cc then
											local ce = _F
											local cg = b_:FindFirstChildOfClass("Humanoid")
											bU.attackTargetModel(b_)
											_tkw(0.2)
											if cg and cg.Health <= 0 then
												ce = _T
												b8 = 0
											else
												b8 += 1
											end
											if b8 >= 20 and not ce then
												b2("Pulled scrooms 20x without a kill, check weapon/fist")
												b8 = 0
											end
										else
											for _, wp in _ip(b7) do
												if not b4("ScroomBotEnabled", _F) or S.Unloaded then
													break
												end
												bP.moveToPosition(wp, 120)
												if bU.countZombieScroomsNear(wp, 60) > 0 then
													break
												end
												_tkw(0.4)
											end
										end
									end
									_tkw(0.25)
								end
								bL.remove("botstarted")
								bZ.ScroomBot = _F
							end)
						end
						function bV.findClosestLiveMob(b8, b9, b_)
							local cc = bz.getRoot()
							local ce = workspace:FindFirstChild("Live")
							if not cc or not ce then
								return nil, math.huge
							end
							local cg = b8:lower()
							local ci, cj = nil, b9 or math.huge
							for _, m in _ip(ce:GetChildren()) do
								if m:IsA("Model") and m.Name:lower():find(cg, 1, _T) then
									if b_ then
										local mi = m:FindFirstChild("MonsterInfo")
										local ck = mi and mi:FindFirstChild("Master")
										if ck and bJ and (_ts(ck.Value) == bJ.Name or ck.Value == bJ) then
											continue
										end
									end
									local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
									local h = m:FindFirstChildOfClass("Humanoid")
									if r and h and h.Health > 0 then
										local d = (r.Position - cc.Position).Magnitude
										if d < cj then
											cj = d
											ci = m
										end
									end
								end
							end
							return ci, cj
						end
						function bV.runMobFarmLoop(b8, b9, b_, cc)
							if bZ[b8] then
								return
							end
							bZ[b8] = _T
							b_ = b_ or _vn(0, 6, 3)
							_tks(function()
								while b4(b8, _F) and not S.Unloaded do
									local ce = bV.findClosestLiveMob(b9, 2500, cc)
									if ce then
										local cg = ce:FindFirstChild("HumanoidRootPart") or ce.PrimaryPart
										local ci = ce:FindFirstChildOfClass("Humanoid")
										if cg and ci and ci.Health > 0 then
											bP.moveToPosition(cg.Position + b_, b4("TrinketBotSpeed", 140))
											bz.fireCharRemote("LeftClick", _cf(cg.Position))
											_tkw(0.18)
										end
									else
										bR.scanBagsOnce()
										_tkw(0.6)
									end
									_tkw(0.1)
								end
								bZ[b8] = _F
							end)
						end
						function bV.startTerrasharkFarm()
							bV.runMobFarmLoop("TerrasharkFarm", "Terrashark", _vn(0, 9.5, 4), _F)
						end
						function bV.startShriekerFarm()
							bV.runMobFarmLoop("ShriekerFarm", "Shrieker", _vn(0, 4, 2.5), _T)
						end
						function bV.startHowlerFarm()
							bV.runMobFarmLoop("HowlerFarm", "Howler", _vn(0, 5.5, 3), _F)
						end
						function bV.startSunflowerFarm()
							if bZ.SunflowerFarm then
								return
							end
							bZ.SunflowerFarm = _T
							_tks(function()
								while b4("SunflowerFarm", _F) and not S.Unloaded do
									local b8 = bz.getRoot()
									if b8 then
										local b9 = 0
										for _, b_ in _ip(workspace:GetDescendants()) do
											if not b4("SunflowerFarm", _F) or S.Unloaded then
												break
											end
											if b_:IsA("ClickDetector") and b_.Parent and b_.Parent:IsA("BasePart") then
												local cc = bN.identifyIngredient(b_.Parent)
												if
													cc == "Sunflower"
													or cc == "Evoflower"
													or cc == "Indie Flower"
													or cc == "Crown Flower"
													or cc == "Petrii Flower"
												then
													bP.moveToPosition(
														b_.Parent.Position + _vn(0, 2, 0),
														b4("TrinketBotSpeed", 140)
													)
													bM.fireClick(b_)
													b9 += 1
													_tkw(0.15)
												end
											end
										end
										if b9 == 0 then
											bP.moveToPosition(_vn(-680, 110, -240), b4("TrinketBotSpeed", 140))
											_tkw(1.5)
										end
									end
									_tkw(0.3)
								end
								bZ.SunflowerFarm = _F
							end)
						end
						local b8 = { "Renova", "Fir", "Brom" }
						local b9 = _tn(bL.get("rotbot_count")) or 0
						function bU.fireRotFallDamage()
							if bt.fireFall then
								return bt.fireFall(2.39, "rotbot")
							end
							if bz.fireFallDamage then
								return bz.fireFallDamage(2.39)
							end
							b2("Rot Bot: ApplyFallDamage unavailable (KeyHandler off?)")
							return _F
						end
						function bU.incrementRotCount()
							b9 += 1
							bL.set("rotbot_count", b9)
						end
						function bU.resetRotCount()
							b9 = 0
							bL.set("rotbot_count", 0)
						end
						function bU.stopRotBot()
							b3("RotBotEnabled", _F)
							bL.remove("rotbot_active")
							bZ.RotBot = _F
						end
						function bU.startRotBot()
							if bZ.RotBot then
								return
							end
							local b_ = _ts(b4("RotMaster", ""))
							if b_ == "" then
								b2("Rot Bot: no master set, waiting in the menu")
								return
							end
							bZ.RotBot = _T
							bL.set("rotbot_active", "true")
							bL.set("rotbot_target", b_)
							_tks(function()
								while b4("RotBotEnabled", _F) and not S.Unloaded do
									local cc = bz.getRoot()
									local ce = bC:FindFirstChild(b_)
									if
										cc
										and ce
										and ce.Character
										and ce.Character:FindFirstChild("HumanoidRootPart")
									then
										local cg = ce.Character.HumanoidRootPart
										bP.moveToPosition(cg.Position + _vn(2, 0, 0), _tn(b4("RotSpeed", 120)) or 120)
										bU.fireRotFallDamage()
										bU.incrementRotCount()
										_tkw(1.2)
									else
										local cg = workspace:FindFirstChild("NPCs")
										if cg then
											for _, ci in _ip(b8) do
												local cj = cg:FindFirstChild(ci)
												if cj and cj:FindFirstChild("HumanoidRootPart") then
													bP.moveToPosition(cj.HumanoidRootPart.Position + _vn(0, 2, 3), 120)
													break
												end
											end
										end
										_tkw(1.0)
									end
								end
								bL.remove("rotbot_active")
								bZ.RotBot = _F
							end)
						end
						function bU.stopHealerBot()
							bZ.HealerBot = _F
							b5("HealerLeaving", nil)
							if bz.clearESPGroup then
								bz.clearESPGroup("HealerVision")
							end
						end
						function bU.startHealerBot()
							if bZ.HealerBot then
								return
							end
							local b_ = _ts(b4("HealerTarget", ""))
							if b_ == "" then
								b2("Healer: pick a target first")
								b3("HealerBotEnabled", _F)
								return
							end
							bZ.HealerBot = _T
							b5(
								"HealerLeaving",
								bC.PlayerRemoving:Connect(function(cc)
									if cc.Name == b4("HealerTarget", "") then
										b2("Healer: target left the server")
										b3("HealerBotEnabled", _F)
									end
								end)
							)
							_tks(function()
								while b4("HealerBotEnabled", _F) and not S.Unloaded do
									local cc = _ts(b4("HealerTarget", ""))
									local ce = bC:FindFirstChild(cc)
									if ce and ce.Character then
										local cg = ce.Character:FindFirstChild("HumanoidRootPart")
										local ci = ce.Character:FindFirstChildOfClass("Humanoid")
										if cg and ci then
											if b4("HealerVision", _F) and bz.applyHighlight then
												bz.applyHighlight(ce.Character, _cr(100, 255, 140), "HealerVision")
											end
											if
												ci.Health < ci.MaxHealth * 0.7
												or ce.Character:FindFirstChild("Knocked")
												or ce.Character:FindFirstChild("Unconscious")
											then
												local cj = bN.findOwnedItem("Health Potion")
												if not cj then
													b2("Healer: out of Health Potions")
													b3("HealerBotEnabled", _F)
													break
												end
												bP.moveToPosition(cg.Position + _vn(0, 2, 2.5), 140)
												local ck = bz.getHumanoid()
												if ck then
													ck:EquipTool(cj)
													_tkw(0.12)
													bz.fireCharRemote("LeftClick", _cf(cg.Position))
													_pc(function()
														cj:Activate()
													end)
												end
											end
										end
									end
									_tkw(0.35)
								end
								bU.stopHealerBot()
							end)
						end
						function bU.ensureMercenaryCarryFolder()
							local bp = bJ and bJ:FindFirstChildOfClass("Backpack")
							if bp and not bp:FindFirstChild("MercenaryCarry") then
								local f = _iw("Folder")
								f.Name = "MercenaryCarry"
								f.Parent = bp
							end
						end
						function bU.collectGripTargets()
							local b_ = bz.getRoot()
							if not b_ then
								return {}
							end
							local cc = _tn(b4("GripProximity", 180)) or 180
							local ce = b4("GripTargets", {})
							local cg = type(ce) == "table" and next(ce) ~= nil
							local ci = {}
							for _, cj in _ip(bC:GetPlayers()) do
								if cj ~= bJ and cj.Character then
									if bz.isAlly and bz.isAlly(cj) then
										continue
									end
									if cg and not ce[cj.Name] then
										continue
									end
									local ck = cj.Character:FindFirstChild("HumanoidRootPart")
									local cl = cj.Character:FindFirstChildOfClass("Humanoid")
									if ck and cl and cl.Health > 0 then
										local cn = cj.Character:FindFirstChild("Knocked") ~= nil
											or cj.Character:FindFirstChild("Unconscious") ~= nil
											or cl.Health <= 15
										if cn and (ck.Position - b_.Position).Magnitude <= cc then
											_tin(ci, cj)
										end
									end
								end
							end
							return ci
						end
						function bU.startGripBot()
							if bZ.GripBot then
								return
							end
							bZ.GripBot = _T
							bU.ensureMercenaryCarryFolder()
							_tks(function()
								while b4("GripBotEnabled", _F) and not S.Unloaded do
									if b4("GripStopOnIllusionist", _T) then
										local b_, cc = bQ.detectNearbyThreat(180, _T)
										if b_ and (cc == "Illusionist" or cc == "Moderator") then
											b2("Grip Bot paused: " .. _ts(cc) .. " nearby")
											_tkw(1.5)
											continue
										end
									end
									local b_ = bU.collectGripTargets()
									if #b_ > 0 then
										local cc = b_[1]
										local ce = cc.Character and cc.Character:FindFirstChild("HumanoidRootPart")
										if ce then
											bP.moveToPosition(ce.Position + _vn(0, 1.5, 1.5), 145)
											bz.sendKeyTap(Enum.KeyCode.B)
											_tkw(0.25)
											bz.fireCharRemote("LeftClick", _cf(ce.Position))
										end
									end
									_tkw(0.3)
								end
								bZ.GripBot = _F
							end)
						end
						function bW.findXenyari()
							local b_ = workspace:FindFirstChild("NPCs")
							local cc = b_ and b_:FindFirstChild("Xenyari")
							if cc then
								local r = cc:FindFirstChild("HumanoidRootPart")
								local cd = cc:FindFirstChildWhichIsA("ClickDetector", _T)
								if r and cd then
									return cc, r, cd
								end
							end
							return nil, nil, nil
						end
						local function b_()
							local cc = b4("GachaStopRolls", nil)
							if type(cc) == "table" then
								return next(cc) ~= nil
							end
							return (_tn(cc) or 0) > 0
						end
						function bW.rollXenyariGachaOnce()
							local cc = _tn(b4("GachaStopRolls", 0)) or 0
							local ce = b_()
							local cg = bN.getSilverValue()
							if cg < 350 then
								b2(_sf("Xenyari gacha skipped: %d silver, 350 needed", cg))
								return _F, "no_silver"
							end
							local _, ci, cj = bW.findXenyari()
							if not ci or not cj then
								return _F, "no_xenyari"
							end
							bP.moveToPosition(ci.Position + _vn(0, 2, 3), 130)
							bM.fireClick(cj)
							_tkw(0.4)
							local ck = tick() + 6
							while tick() < ck and not bQ.isCaptchaOpen() do
								_tkw(0.2)
							end
							if bQ.isCaptchaOpen() then
								bL.logDebug("Xenyari captcha opened - waiting for solve")
								local cl = tick() + 25
								while tick() < cl and bQ.isCaptchaOpen() and not S.Unloaded do
									_tkw(0.5)
								end
							end
							bL.set("dayfarm_gacha_day", bQ.currentDay())
							if ce then
								local cl = (_tn(bL.get("dayfarm_rolls_done")) or 0) + 1
								bL.set("dayfarm_rolls_done", cl)
							end
							return _T
						end
						function bW.findNearestChair()
							local cc = bz.getRoot()
							if not cc then
								return nil
							end
							local ce, cg = nil, 250
							for _, ci in _ip(workspace:GetDescendants()) do
								if ci:IsA("Seat") then
									local d = (ci.Position - cc.Position).Magnitude
									if d < cg then
										cg = d
										ce = ci
									end
								end
							end
							return ce
						end
						function bW.start()
							if bZ.DayFarm then
								return
							end
							bZ.DayFarm = _T
							bL.set("dayfarming", "true")
							bL.set("dayfarm_start_silver", bN.getSilverValue())
							_tks(function()
								while b4("DayFarm", _F) and not S.Unloaded do
									local cc = _tn(b4("DayGoal", 15)) or 15
									local ce = bQ.currentDay()
									if ce >= cc then
										b2("Day goal reached (" .. _ts(ce) .. "), waiting in menu")
										b3("DayFarm", _F)
										bz.returnToMenuSafe()
										break
									end
									if bQ.hasDangerTag() and not bQ.hasSpawnForcefield() then
										b2("Day farm: lost forcefield in Danger - waiting for combat clear")
										bQ.waitForDangerClear(40)
									end
									local cg, ci = bQ.detectNearbyThreat(
										_tn(b4("DayFarmRange", 300)) or 300,
										b4("DayFarmIgnoreFriends", _T)
									)
									if cg then
										if ci == "Moderator" then
											b2("Day farm moderator detected - server hopping")
											bz.hopServer()
											break
										elseif b4("DayFarmMode", "Legit") == "Blatant" then
											local cj = bQ.computeOpalClearPosition(
												cg.Character
													and cg.Character:FindFirstChild("HumanoidRootPart")
													and cg.Character.HumanoidRootPart.Position,
												220
											)
											if cj then
												bP.moveToPosition(cj, 150)
											end
										end
									end
									if b4("DayFarmAutoPopPD", _F) then
										bT.tryPopPhoenixDown()
									end
									if b4("DayFarmUseChair", _F) then
										local cj = bz.getCharacter()
										local ck = bz.getHumanoid()
										if cj and ck and not ck.Sit then
											local cl = bW.findNearestChair()
											if cl then
												bP.moveToPosition(cl.Position + _vn(0, 2, 0), 120)
												_pc(function()
													cl:Sit(ck)
												end)
											end
										end
									end
									if _tn(bL.get("dayfarm_gacha_day")) ~= ce and b_() then
										bW.rollXenyariGachaOnce()
									end
									_tkw(1.0)
								end
								bL.remove("dayfarming")
								bZ.DayFarm = _F
							end)
						end
						function bW.stop()
							b3("DayFarm", _F)
							bL.remove("dayfarming")
							bZ.DayFarm = _F
						end
					end
					do
						local b7 = 1800
						local b8 = _vn(-215, 290, -1480)
						local b9 = _vn(-245, 315, -1515)
						local b_ = _vn(-198, 286, -1462)
						local cc = 0
						function bX.hasEagleStatueTag()
							local ce = bz.getCharacter()
							if not ce then
								return _F
							end
							return ce:FindFirstChild("EagleStatue") ~= nil or bF:HasTag(ce, "EagleStatue")
						end
						function bX.getCooldownRemaining()
							local ce = bL.readCastleSettings()
							if ce.castleRock and ce.castleRock.lastSuccess then
								local cg = os.time() - (_tn(ce.castleRock.lastSuccess) or 0)
								if cg < b7 then
									return b7 - cg
								end
							end
							return 0
						end
						function bX.bindSleepingSnail()
							local ce = workspace:FindFirstChild("NPCs")
								and workspace.NPCs:FindFirstChild("Sleeping Snail")
							if not ce then
								return _F
							end
							local r = ce:FindFirstChild("HumanoidRootPart")
							local cd = ce:FindFirstChildWhichIsA("ClickDetector", _T)
							if r and cd then
								bP.moveToPosition(r.Position + _vn(0, 2, 3), 130)
								bM.fireClick(cd)
								_tkw(0.35)
								bz.fireDialogue("Bind")
								return _T
							end
							return _F
						end
						function bX.acquireStrangeFeather()
							if bN.findOwnedItem("Strange Feather") then
								return _T
							end
							local ce = workspace:FindFirstChild("Strange Feather", _T)
							if ce and ce:IsA("BasePart") then
								bP.moveToPosition(ce.Position + _vn(0, 2, 0), 140)
								bR.collectInstance(ce)
								_tkw(0.3)
							end
							return bN.findOwnedItem("Strange Feather") ~= nil
						end
						function bX.start()
							if bZ.CastleRock then
								return
							end
							bZ.CastleRock = _T
							bL.set("castlerock_active", "true")
							bL.trackBotJob()
							_tks(function()
								while b4("CastleRockFarm", _F) and not S.Unloaded do
									local ce = _tn(b4("CastleMinPlayers", 0)) or 0
									if #bC:GetPlayers() < ce and not b4("CastleStayInServer", _F) then
										bL.logDebug("Castle Rock: below CastleMinPlayers, hopping")
										bz.hopServer()
										break
									end
									local cg = bX.getCooldownRemaining()
									if cg > 0 then
										local ci = math.ceil(cg / 60)
										if b4("CastleStayInServer", _F) then
											bL.logDebug(_sf("Castle Rock on cooldown, %dm left, sitting it out", ci))
											_tkw(10)
											continue
										else
											bL.logDebug(
												_sf(
													"Castle Rock on cooldown (%dm), waiting %ds",
													ci,
													_tn(b4("CastleLoopWait", 30)) or 30
												)
											)
											_tkw(_tn(b4("CastleLoopWait", 30)) or 30)
											continue
										end
									end
									local ci, cj = bQ.detectNearbyThreat(220, _F)
									if ci and cj == "Moderator" then
										cc += 1
										if cc >= 3 then
											b2("Castle Rock: Moderator encountered 3x - kicking/hopping")
											if b4("CastleStayInServer", _F) then
												b3("CastleRockFarm", _F)
												break
											end
											bz.hopServer()
											break
										end
									elseif ci and cj == "Illusionist" and b4("CastleSkipIllusionist", _T) then
										bL.logDebug("Castle Rock: Illusionist in server, hopping")
										bz.hopServer()
										break
									end
									if not bQ.isCharacterAlive() then
										b2("Castle Rock: character died - waiting respawn")
										if not bQ.awaitPlaced(nil, 25) then
											b3("CastleRockFarm", _F)
											break
										end
									end
									local ck = b4("CastleOnlyLootRoom", _F) and b9 or b_
									bP.moveToPosition(ck, b4("TrinketBotSpeed", 140))
									if bQ.isCaptchaOpen() then
										b2("Castle Rock: captcha failed/open, waiting 5m30s")
										_tkw(330)
										continue
									end
									local cl = bR.scanAndPickupTrinkets(320, _T)
									if cl > 0 then
										bL.markCastleSuccess()
									end
									if b4("CastleHoldPebble", _F) then
										local cn = bN.findOwnedItem("Pebble")
										local co = bz.getHumanoid()
										if cn and co then
											co:EquipTool(cn)
										end
									end
									if not b4("CastleStayInServer", _F) then
										_tkw(_tn(b4("CastleLoopWait", 30)) or 30)
									else
										bP.moveToPosition(b8, 120)
										_tkw(15)
									end
								end
								bL.remove("castlerock_active")
								bZ.CastleRock = _F
							end)
						end
						function bX.stop()
							b3("CastleRockFarm", _F)
							bL.remove("castlerock_active")
							bZ.CastleRock = _F
						end
						local ce = {
							Dorgoth = _vn(6142, 1344, 93),
							Draug = _vn(6145, 1344, 118),
							Reneri = _vn(416, 3735, -36),
							Jagen = _vn(1741, 234, 1317),
							Alana = _vn(428, 145, 295),
							Alfric = _vn(6120, 1344, 102),
							Kothe = _vn(6135, 1344, 112),
							Frey = _vn(6138, 1344, 108),
							Yaalda = _vn(165, 1852, -85),
							Valter = _vn(4120, 482, 215),
						}
						local cg = {
							"p7_hendrick",
							"p7_dormin",
							"p7_lerase",
							"p7_rita",
							"p7_reneri",
							"p7_fanari",
							"p7_ria",
							"p7_lilin",
						}
						function bY.talkNpc(ci, cj, ck)
							local cl = workspace:FindFirstChild("NPCs")
							local cn = cl and cl:FindFirstChild(ci)
							local co = cj
							if cn and cn:FindFirstChild("HumanoidRootPart") then
								co = cn.HumanoidRootPart.Position
							end
							if co then
								bP.moveToPosition(co + _vn(0, 2, 3), 130)
							end
							local cd = cn and cn:FindFirstChildWhichIsA("ClickDetector", _T)
							if cd then
								bM.fireClick(cd)
								_tkw(0.35)
								if type(ck) == "table" then
									for _, cq in _ip(ck) do
										bz.fireDialogue(cq)
										_tkw(0.28)
									end
								end
								return _T
							end
							return _F
						end
						function bY.setInn(ci)
							local cj = workspace:FindFirstChild("NPCs")
							if not cj then
								return _F
							end
							for _, ck in _ip(cj:GetChildren()) do
								if ck.Name:lower():find("inn") or ck.Name:lower():find("keeper") then
									local r = ck:FindFirstChild("HumanoidRootPart")
									local cd = ck:FindFirstChildWhichIsA("ClickDetector", _T)
									if r and cd and bO.getTrinketArea(r.Position) == ci then
										bP.moveToPosition(r.Position + _vn(0, 2, 3), 130)
										bM.fireClick(cd)
										_tkw(0.35)
										bz.fireDialogue("Room")
										bL.logDebug("setInn -> " .. _ts(ci))
										return _T
									end
								end
							end
							return _F
						end
						function bY.findKheiMirror()
							for _, ci in _ip(workspace:GetDescendants()) do
								if ci.Name == "WttpRuotVriiti" and ci:IsA("BasePart") then
									return ci
								end
							end
							return nil
						end
						function bY.hasCanClimb()
							local ci = bz.getCharacter()
							return (ci and ci:FindFirstChild("CanClimb") ~= nil) or bS.hasTrait("CanClimb")
						end
						function bY.stepPhase(st)
							local ci = st.phase or "P0"
							st.stamps = st.stamps or {}
							if ci == "P0" then
								st.phase = "P1"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P1" then
								bR.scanBagsOnce()
								st.phase = "P2"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P2" then
								st.phase = "P3"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P3" then
								local cj = bN.getSilverValue() + bN.getInventorySellValue()
								if cj < 250 then
									bR.scanAndPickupTrinkets(450, _F)
									bT.sellTrinketsOnce()
								end
								st.phase = "P4"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P4" then
								if not bN.findOwnedItem("Sword") then
									bT.sellTrinketsOnce()
									bY.talkNpc("Blacksmith", _vn(430, 145, 290), { "Bronze Sword" })
								end
								st.phase = "P5"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P5" then
								if not bY.hasCanClimb() then
									local _, cj = bU.findClosestZombieScroom(
										bz.getRoot() and bz.getRoot().Position or bU.SCROOM_LEDGE_WAYPOINTS[4]
									)
									if cj then
										bP.moveToPosition(cj + _vn(0, 3, 2), 125)
										bz.fireCharRemote("LeftClick", _cf(cj))
									end
									return _T
								end
								st.phase = "P6"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P6" then
								if not st.stamps.p6_dorgoth then
									if not bN.findOwnedItem("Turnip") then
										bY.talkNpc("Dorgoth", ce.Dorgoth, { "Yes." })
									end
									if bN.findOwnedItem("Turnip") then
										st.stamps.p6_dorgoth = _T
									else
										bL.logDebug("Dorgoth did not hand over the Turnip")
									end
								end
								if not st.stamps.p6_alana then
									if bN.findOwnedItem("Health Potion") then
										if bY.talkNpc("Alana", ce.Alana, { "Here." }) then
											st.stamps.p6_alana = _T
										end
									else
										bL.logDebug("skipped Alana: no Health Potion in the pack")
									end
								end
								if not st.stamps.p6_reynauld then
									if bN.findOwnedItem("Dagger") then
										st.stamps.p6_reynauld = _T
									elseif bY.talkNpc("Reynauld", _vn(448, 145, 310), { "Yes." }) then
										st.stamps.p6_reynauld = _T
									else
										bL.logDebug("no dagger to hand over, Reynauld never gave it")
									end
								end
								if not st.stamps.p6_alfric then
									if bY.talkNpc("Alfric", ce.Alfric, { "Yes." }) then
										st.stamps.p6_alfric = _T
									end
								end
								if not st.stamps.p6_kothe then
									if bN.findOwnedItem("Liquid Wisdom") then
										if bY.talkNpc("Kothe", ce.Kothe, { "Here." }) then
											st.stamps.p6_kothe = _T
										end
									else
										bL.logDebug("skipped Kothe: no Liquid Wisdom in the pack")
									end
								end
								if not st.stamps.p6_frey then
									if bY.talkNpc("Frey", ce.Frey, { "Teach me", "Yes." }) then
										st.stamps.p6_frey = _T
									end
								end
								if not st.stamps.p6_draug then
									if bY.talkNpc("Draug", ce.Draug, { "Thank you." }) then
										st.stamps.p6_draug = _T
									end
								end
								st.phase = "P7"
								bL.writeProgSettings(st)
								return _T
							elseif ci == "P7" then
								bY.setInn("Oresfall")
								for _, cj in _ip(cg) do
									if not st.stamps[cj] then
										if cj == "p7_reneri" then
											bY.talkNpc("Reneri", ce.Reneri, { "What are you doing?", "Yeah." })
										end
										st.stamps[cj] = _T
									end
								end
								if not bS.hasTrait("Mana Dash") then
									bY.talkNpc("Jagen", ce.Jagen, { "Train", "Yes." })
								end
								if b4("ProgGoToKhei", _F) then
									st.phase = "KHEI"
								else
									st.phase = "DONE"
								end
								bL.writeProgSettings(st)
								return _T
							elseif ci == "KHEI" then
								for cj = 1, 3 do
									if bY.talkNpc("Yaalda", ce.Yaalda, { "Take me" }) then
										break
									end
									bL.logDebug(_sf("finish: Yaalda handoff attempt %d/3", cj))
									_tkw(1.0)
								end
								for cj = 1, 3 do
									if bY.setInn("Cavern Sanctuary") then
										break
									end
									bL.logDebug(_sf("Khei: binding Cavern Sanctuary, attempt %d/3", cj))
									_tkw(0.8)
								end
								for cj = 1, 3 do
									if bY.talkNpc("Purity", _vn(4100, 480, 200), { "Yes." }) then
										break
									end
									bL.logDebug(_sf("Khei: reaching Flagellant's Spire, attempt %d/3", cj))
									_tkw(0.8)
								end
								local cj = bY.findKheiMirror()
								if cj then
									bP.moveToPosition(cj.Position + _vn(0, 2, 0), 130)
									bM.fireTouch(bz.getRoot(), cj)
									_tkw(0.8)
								end
								bY.talkNpc("Valter", ce.Valter, { "Ready", "Yes." })
								st.phase = "DONE"
								bL.writeProgSettings(st)
								return _F
							end
							return _F
						end
						function bY.start()
							if bZ.AutoSigil then
								return
							end
							bZ.AutoSigil = _T
							bL.set("progression_active", "true")
							_tks(function()
								local st = bL.readProgSettings()
								while b4("AutoSigilEnabled", _F) and st.phase ~= "DONE" and not S.Unloaded do
									if not bQ.isCharacterAlive() then
										b2("auto-sigil: bot died - waiting respawn")
										if not bQ.awaitPlaced(nil, 25) then
											break
										end
									end
									local ci, cj = bQ.detectNearbyThreat(_tn(b4("ProgProximity", 220)) or 220, _F)
									if ci and cj == "Moderator" then
										b2("auto-sigil: moderator encountered - hopping")
										bz.hopServer()
										break
									elseif ci and cj == "Illusionist" and b4("ProgSkipIllusionist", _T) then
										bz.hopServer()
										break
									end
									local ck = bY.stepPhase(st)
									if not ck then
										break
									end
									_tkw(0.6)
								end
								bL.remove("progression_active")
								bZ.AutoSigil = _F
							end)
						end
						function bY.stop()
							b3("AutoSigilEnabled", _F)
							bL.remove("progression_active")
							bZ.AutoSigil = _F
						end
						function bY.reset()
							local ci = { phase = "P0", stamps = {}, skipIllu = _T }
							bL.writeProgSettings(ci)
							bL.writeProgStamps({})
							b2("auto-sigil progress reset")
						end
					end
					do
						local function b7(b8, b9, b_)
							local cc = br and br.Options and br.Options[b8]
							if cc and cc.OnChanged then
								cc:OnChanged(function(ce)
									bt[b8] = ce
									if ce then
										if b9 then
											b9()
										end
									else
										if b_ then
											b_()
										end
									end
								end)
							end
						end
						local function b8(b9, b_, cc)
							if br and br.Options and br.Options[b_] == nil then
								return b9:AddToggle(b_, cc)
							end
							return br and br.Options and br.Options[b_]
						end
						local function b9(b_, cc, ce)
							if br and br.Options and br.Options[cc] == nil then
								return b_:AddSlider(cc, ce)
							end
							return br and br.Options and br.Options[cc]
						end
						local function b_(cc, ce, cg)
							if br and br.Options and br.Options[ce] == nil then
								return cc:AddDropdown(ce, cg)
							end
							return br and br.Options and br.Options[ce]
						end
						local function cc(ce, cg, ci)
							if br and br.Options and br.Options[cg] == nil then
								return ce:AddInput(cg, ci)
							end
							return br and br.Options and br.Options[cg]
						end
						b7("AutoTrinket", function()
							if bZ.AutoTrinket then
								return
							end
							bZ.AutoTrinket = _T
							bL.set("botstarted", "true")
							_tks(function()
								while b4("AutoTrinket", _F) and not S.Unloaded do
									bR.scanAndPickupTrinkets(b4("TrinketRange", 1200), _F)
									if #bP.CurrentPath.path_points > 0 then
										bP.runPath(function()
											bR.scanAndPickupTrinkets(b4("TrinketRange", 1200), _F)
										end, function()
											return not b4("AutoTrinket", _F)
										end)
									end
									_tkw(0.45)
								end
								bL.remove("botstarted")
								bZ.AutoTrinket = _F
							end)
						end, function()
							bP.StopRequested = _T
							bL.remove("botstarted")
						end)
						b7("AutoBag", function()
							if bZ.AutoBag then
								return
							end
							bZ.AutoBag = _T
							_tks(function()
								while b4("AutoBag", _F) and not S.Unloaded do
									bR.scanBagsOnce()
									_tkw(0.25)
								end
								bZ.AutoBag = _F
							end)
						end)
						b7("AutoIngredient", function()
							if bZ.AutoIngredient then
								return
							end
							bZ.AutoIngredient = _T
							_tks(function()
								while b4("AutoIngredient", _F) and not S.Unloaded do
									bR.scanIngredientsOnce()
									_tkw(0.45)
								end
								bZ.AutoIngredient = _F
							end)
						end)
						b7("InstantMine", function()
							if bZ.InstantMine then
								return
							end
							bZ.InstantMine = _T
							_tks(function()
								while b4("InstantMine", _F) and not S.Unloaded do
									bR.mineSelectedOresOnce()
									_tkw(0.4)
								end
								bZ.InstantMine = _F
							end)
						end)
						b7("AutoDropItems", function()
							if bZ.AutoDropItems then
								return
							end
							bZ.AutoDropItems = _T
							_tks(function()
								while b4("AutoDropItems", _F) and not S.Unloaded do
									bT.dropRottenFoodOnce()
									_tkw(1.0)
								end
								bZ.AutoDropItems = _F
							end)
						end)
						b7("AutoPopPDs", function()
							if bZ.AutoPopPDs then
								return
							end
							bZ.AutoPopPDs = _T
							_tks(function()
								while b4("AutoPopPDs", _F) and not S.Unloaded do
									bT.tryPopPhoenixDown()
									_tkw(2.5)
								end
								bZ.AutoPopPDs = _F
							end)
						end)
						b7("ScroomBotEnabled", bU.startScroomBot)
						b7("RotBotEnabled", bU.startRotBot, bU.stopRotBot)
						b7("HealerBotEnabled", bU.startHealerBot, bU.stopHealerBot)
						b7("GripBotEnabled", bU.startGripBot)
						b7("AutoCraft", bS.runAutoCraftLoop)
						b7("AutoPotion", bS.runAutoPotionLoop)
						b7("DayFarm", bW.start, bW.stop)
						b7("CastleRockFarm", bX.start, bX.stop)
						b7("AutoBard", bT.autoBardSetup, bT.autoBardClear)
						if bs and bs.Trinkets then
							local ce = bs.Trinkets:AddGroupbox("Paths, Bags & Extended Utility", "route")
							b_(ce, "SavedPaths", {
								Text = "Saved Trinket Paths",
								Values = bL.listSavedPathNames(),
								Default = nil,
								Callback = function(v)
									bP.loadPath(v)
								end,
							})
							cc(
								ce,
								"GateLocation",
								{
									Text = "Gate Checkpoint Location",
									Default = "Sentinel",
									Placeholder = "Sentinel / Oresfall / Renova",
								}
							)
							b9(
								ce,
								"PointWaitTime",
								{ Text = "Point Wait Time", Default = 0, Min = 0, Max = 10, Decimals = 1, Suffix = "s" }
							)
							b9(
								ce,
								"LootAreaRadius",
								{ Text = "Loot Area Radius", Default = 85, Min = 15, Max = 250, Decimals = 0, Suffix = " studs" }
							)
							b8(ce, "PickupEventItems", {
								Text = "Pickup Event Items",
								Default = bt.PickupEventItems or _F,
								Callback = function(v)
									bt.PickupEventItems = v
								end,
							})
							b8(ce, "ShowBagRange", {
								Text = "Show Bag Range Circle",
								Default = bt.ShowBagRange or _F,
								Callback = function(v)
									bt.ShowBagRange = v
								end,
							})
							b9(
								ce,
								"IngredientRange",
								{
									Text = "Ingredient Scan Range",
									Default = bt.IngredientRange or 180,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Suffix = " studs",
								}
							)
							ce:AddButtonRow({
								Text = "Record Point",
								Callback = function()
									bP.recordPoint(_F)
								end,
							}, {
								Text = "Record Gate",
								Callback = function()
									bP.recordGatePoint()
								end,
							})
							ce:AddButtonRow({
								Text = "Save Path",
								Callback = function()
									bP.savePath(b4("SavedPaths", "default"))
								end,
							}, {
								Text = "Delete Path",
								Callback = function()
									bP.deletePath(b4("SavedPaths", ""))
								end,
							})
							ce:AddButton({
								Text = "Sell Trinkets to Merchant",
								Callback = function()
									local cg = bT.sellTrinketsOnce()
									b2("Sold " .. _ts(cg) .. " trinket(s)")
								end,
							})
							local cg = bs.Trinkets:AddGroupbox("Mob, Flower & Sustenance Farms", "skull")
							b8(cg, "ShriekerFarm", {
								Text = "Auto Shrieker Farm",
								Default = _F,
								Callback = function(v)
									bt.ShriekerFarm = v
									if v then
										bV.startShriekerFarm()
									end
								end,
							})
							b8(cg, "HowlerFarm", {
								Text = "Auto Howler Farm",
								Default = _F,
								Callback = function(v)
									bt.HowlerFarm = v
									if v then
										bV.startHowlerFarm()
									end
								end,
							})
							b8(cg, "TerrasharkFarm", {
								Text = "Auto Terrashark / Sea Farm",
								Default = _F,
								Callback = function(v)
									bt.TerrasharkFarm = v
									if v then
										bV.startTerrasharkFarm()
									end
								end,
							})
							b8(cg, "SunflowerFarm", {
								Text = "Auto Sunflower / Flower Farm",
								Default = _F,
								Callback = function(v)
									bt.SunflowerFarm = v
									if v then
										bV.startSunflowerFarm()
									end
								end,
							})
							b8(cg, "AutoRottenFood", {
								Text = "Auto Drop Rotten Food",
								Default = _F,
								Callback = function(v)
									bt.AutoRottenFood = v
									if v and not bZ.AutoRottenFood then
										bZ.AutoRottenFood = _T
										_tks(function()
											while b4("AutoRottenFood", _F) and not S.Unloaded do
												bT.dropRottenFoodOnce()
												_tkw(1.5)
											end
											bZ.AutoRottenFood = _F
										end)
									end
								end,
							})
							b8(cg, "AutoFeedItems", {
								Text = "Auto Feed Food",
								Default = _F,
								Callback = function(v)
									bt.AutoFeedItems = v
								end,
							})
							b8(cg, "AutoBurnItems", {
								Text = "Auto Burn / Campfire",
								Default = _F,
								Callback = function(v)
									bt.AutoBurnItems = v
								end,
							})
							b8(cg, "HealerVision", {
								Text = "Healer Vision Highlight",
								Default = bt.HealerVision or _F,
								Callback = function(v)
									bt.HealerVision = v
								end,
							})
							b9(
								cg,
								"GripProximity",
								{
									Text = "Grip Bot Proximity",
									Default = bt.GripProximity or 180,
									Min = 25,
									Max = 500,
									Decimals = 0,
									Suffix = " studs",
								}
							)
							b8(cg, "GripStopOnIllusionist", {
								Text = "Grip Stop On Illusionist",
								Default = bt.GripStopOnIllusionist ~= _F,
								Callback = function(v)
									bt.GripStopOnIllusionist = v
								end,
							})
							b8(cg, "AutoBard", {
								Text = "Auto Bard Minigame",
								Default = bt.AutoBard or _F,
								Callback = function(v)
									bt.AutoBard = v
									if v then
										bT.autoBardSetup()
									else
										bT.autoBardClear()
									end
								end,
							})
						end
						if bs and bs.Prog then
							local ce = bs.Prog:AddGroupbox("Auto-Sigil, Castle Tuning & Recovery", "compass")
							b8(ce, "AutoSigilEnabled", {
								Text = "Auto-Sigil & Khei Progression",
								Default = _F,
								Callback = function(v)
									bt.AutoSigilEnabled = v
									if v then
										bY.start()
									else
										bY.stop()
									end
								end,
							})
							b9(
								ce,
								"CastleMinPlayers",
								{
									Text = "Castle Rock Min Players",
									Default = bt.CastleMinPlayers or 0,
									Min = 0,
									Max = 25,
									Decimals = 0,
								}
							)
							b9(
								ce,
								"CastleMinLastLooted",
								{
									Text = "Min Minutes Since Loot",
									Default = bt.CastleMinLastLooted or 0,
									Min = 0,
									Max = 60,
									Decimals = 0,
									Suffix = "m",
								}
							)
							b8(ce, "CastleHoldPebble", {
								Text = "Castle Rock Hold Pebble",
								Default = bt.CastleHoldPebble or _F,
								Callback = function(v)
									bt.CastleHoldPebble = v
								end,
							})
							b8(ce, "DoubleCraft", {
								Text = "Double Craft Mode",
								Default = bt.DoubleCraft or _F,
								Callback = function(v)
									bt.DoubleCraft = v
								end,
							})
							b8(ce, "TrinketBotPing", {
								Text = "Ping On Rare Trinkets",
								Default = bt.TrinketBotPing or _F,
								Callback = function(v)
									bt.TrinketBotPing = v
								end,
							})
							b9(
								ce,
								"ProgProximity",
								{
									Text = "Prog Threat Proximity",
									Default = bt.ProgProximity or 220,
									Min = 50,
									Max = 600,
									Decimals = 0,
									Suffix = " studs",
								}
							)
							b8(ce, "AutoResurrection", {
								Text = "Auto Wait Resurrection",
								Default = bt.AutoResurrection or _F,
								Callback = function(v)
									bt.AutoResurrection = v
								end,
							})
							ce:AddButtonRow({
								Text = "Reset Sigil Progress",
								Callback = function()
									bY.reset()
								end,
							}, {
								Text = "Clear Castle CD",
								Callback = function()
									bL.clearCastleCooldown()
									b2("Castle Rock cooldown cleared")
								end,
							})
						end
						if bJ then
							b5(
								"AutoResurrectionWatch",
								bJ.CharacterRemoving:Connect(function(ce)
									if b4("AutoResurrection", _F) and not S.Unloaded then
										_tks(function()
											if bT.waitAutoResurrection(ce) and b4("AutoPopPDs", _F) then
												bT.tryPopPhoenixDown()
											end
										end)
									end
								end)
							)
						end
						if b4("AutoBard", _F) then
							_tks(bT.autoBardSetup)
						end
						local ce = 0
						_tin(S.StepHooks, {
							name = "Module04_AutofarmStep",
							fn = function()
								bR.updateBagRangeCircle()
								local cg = tick()
								if (cg - ce) < 1.2 then
									return
								end
								ce = cg
								if b4("AutoFeedItems", _F) then
									local ci = bz.getHumanoid()
									if ci and ci.Health > 0 and ci.Health < ci.MaxHealth * 0.85 then
										bT.feedOrConsumeOnce()
									end
								end
								if b4("AutoBurnItems", _F) then
									bT.burnItemsOrTrashOnce()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bP.StopRequested = _T
							bT.autoBardClear()
							bW.stop()
							bX.stop()
							bY.stop()
							bU.stopRotBot()
							bU.stopHealerBot()
							b6()
							if b1.BagCircle then
								_pc(function()
									b1.BagCircle.Visible = _F
									b1.BagCircle:Remove()
								end)
								b1.BagCircle = nil
							end
							if bz.clearESPGroup then
								bz.clearESPGroup("HealerVision")
							end
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bs = bq.Tabs or {}
					local S = bq.S
						or { State = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Connections = {}, TempConnections = {} }
					local bt = bq.State or S.State or {}
					local bu = bq.Connections or S.Connections or {}
					local bz = bq.ESPObjects or {}
					local bA = bq.RogueData or {}
					local bB = bq.Helpers or {}
					local bC = bq.Players
					local bD = bq.ReplicatedStorage
					local bE = bq.RunService
					local bF = bq.Lighting
					local bG = bq.UserInputService
					local bH = bq.TweenService
					local bI = bq.CollectionService
					local bJ = bq.SoundService
					local bK = bq.HttpService
					local bL = bq.LocalPlayer
					local bM = bq.safeCall
						or function(bN, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bO, bP = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Rogue_Lineage][" .. _ts(bN) .. "] " .. _ts(bO))
							end
							return ok, bO, bP
						end
					local bN = bq.getFlag
						or function(bO, bP)
							if bt[bO] ~= nil then
								return bt[bO]
							end
							if br and br.Flags and br.Flags[bO] ~= nil then
								return br.Flags[bO]
							end
							if br and br.Options and br.Options[bO] and br.Options[bO].Value ~= nil then
								return br.Options[bO].Value
							end
							return bP
						end
					local function bO(bP, bQ, bR)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = bR or "Katalyst", Description = _ts(bP or ""), Time = bQ or 3 }
							)
						end
					end
					local function bP(bQ)
						if game and type(game.GetService) == "function" then
							local ok, bR = _pc(game.GetService, game, bQ)
							if ok then
								return bR
							end
						end
						return nil
					end
					local bQ = bP("CoreGui")
					local bR = bP("InsertService")
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.StepHooks = S.StepHooks or {}
					local bS = {
						Conns = {},
						WorldConns = {},
						DamageConns = {},
						CosmeticConns = {},
						LeaderboardConns = {},
						ObserveConns = {},
						PlayerEntries = {},
						WorldObjects = {},
						WorldDrawings = {},
						WorldHighlights = {},
						WorldBillboards = {},
						BagRingLines = {},
						DamagePopups = {},
						HudDrawings = {},
						PlayerMeta = {},
						StreamerAliases = {},
						OrigCharNames = {},
						SavedLighting = nil,
						SavedAtmosphere = {},
						SavedEffects = {},
						SavedWeather = {},
						SavedTextures = {},
						SavedQuality = nil,
						SavedCamera = { fov = nil, maxZoom = nil, occlusion = nil },
						Freecam = {
							active = _F,
							navSpeed = 1,
							yaw = 0,
							pitch = 0,
							currentCF = nil,
							cameraType = nil,
							cameraCFrame = nil,
							cameraFocus = nil,
							mouseIconEnabled = nil,
							mouseBehavior = nil,
							savedAnchored = nil,
						},
						Spectate = { active = _F, targetName = nil, lastCheck = 0, savedSubject = nil },
						Cosmetic = {
							parts = {},
							hidden = {},
							veil = {},
							stash = {},
							conns = {},
							morphs = {},
							acc = {},
							helm = {},
							helmConns = {},
							skinParts = {},
							skinHidden = {},
							disabledEnchants = {},
							origDisplayType = nil,
							bundleId = nil,
							spinActive = _F,
							lastApply = 0,
						},
						ZeroFolder = nil,
						DrawingSupported = nil,
						OrigNameSet = bt.OrigNameCache or {},
					}
					local bT = {}
					local bU = {}
					local bV = {}
					local bW = {}
					local bX = {}
					local function bY()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function bZ()
						return workspace and workspace.CurrentCamera or nil
					end
					local function b0()
						if not bL then
							return nil, nil, nil
						end
						local b1 = bL.Character
						if not b1 then
							return nil, nil, nil
						end
						local b2 = b1:FindFirstChildOfClass("Humanoid")
						local b3 = b1:FindFirstChild("HumanoidRootPart")
						return b1, b2, b3
					end
					local function b1(b2)
						if not b2 then
							return nil
						end
						if b2.Character and b2.Character.Parent then
							return b2.Character
						end
						if workspace then
							local b3 = workspace:FindFirstChild("Live")
							if b3 then
								return b3:FindFirstChild(b2.Name)
							end
						end
						return nil
					end
					local function b2()
						if bG and type(bG.GetFocusedTextBox) == "function" then
							local ok, tb = _pc(bG.GetFocusedTextBox, bG)
							if ok and tb ~= nil then
								return _T
							end
						end
						if type(bB.isWindowFocused) == "function" then
							return not bB.isWindowFocused()
						end
						return _F
					end
					local function b3(b4, b5)
						if b4 then
							_tin(b5 or bS.Conns, b4)
						end
						return b4
					end
					local function b4(b5)
						if type(b5) ~= "table" then
							return
						end
						for i = #b5, 1, -1 do
							local c = b5[i]
							b5[i] = nil
							if
								_tf(c) == "RBXScriptConnection" or (
									type(c) == "table" and type(c.Disconnect) == "function"
								)
							then
								_pc(c.Disconnect, c)
							elseif _tf(c) == "Instance" then
								_pc(c.Destroy, c)
							end
						end
					end
					local function b5()
						if bS.DrawingSupported ~= nil then
							return bS.DrawingSupported
						end
						if Drawing == nil or (type(Drawing) ~= "table" and type(Drawing) ~= "userdata") then
							bS.DrawingSupported = _F
							return _F
						end
						if type(Drawing.new) ~= "function" then
							bS.DrawingSupported = _F
							return _F
						end
						local ok, b6 = _pc(Drawing.new, "Square")
						if ok and b6 then
							_pc(function()
								if type(b6.Remove) == "function" then
									b6:Remove()
								elseif type(b6.Destroy) == "function" then
									b6:Destroy()
								end
							end)
							bS.DrawingSupported = _T
							return _T
						end
						bS.DrawingSupported = _F
						return _F
					end
					local function b6(b7, b8)
						if not b5() then
							return nil
						end
						local ok, b9 = _pc(Drawing.new, b7)
						if not ok or not b9 then
							return nil
						end
						if type(b8) == "table" then
							for k, v in _pr(b8) do
								_pc(function()
									b9[k] = v
								end)
							end
						end
						return b9
					end
					local function b7(b8)
						if not b8 then
							return
						end
						if type(b8.Remove) == "function" then
							_pc(b8.Remove, b8)
						elseif type(b8.Destroy) == "function" then
							_pc(b8.Destroy, b8)
						end
					end
					local function b8(b9, b_)
						if not b_ then
							return nil
						end
						if type(b_) == "table" and not b_.Destroy and not b_.Remove then
							b_.Destroy = function(self)
								for k, v in _pr(self) do
									if k ~= "Destroy" then
										b7(v)
										self[k] = nil
									end
								end
							end
						end
						bz[b9] = b_
						return b_
					end
					local function b9(b_)
						local cc = bz[b_]
						if cc then
							_pc(function()
								if cc.Destroy then
									cc:Destroy()
								elseif cc.Remove then
									cc:Remove()
								end
							end)
							bz[b_] = nil
						end
					end
					local function b_()
						if type(gethui) == "function" then
							local ok, h = _pc(gethui)
							if ok and h then
								return h
							end
						end
						if bQ then
							local cc = _pc(function()
								local ce = _iw("Folder")
								ce.Parent = bQ
								ce:Destroy()
							end)
							if cc then
								return bQ
							end
						end
						if bL then
							return bL:FindFirstChildOfClass("PlayerGui")
						end
						return nil
					end
					local function cc()
						if bS.ZeroFolder and bS.ZeroFolder.Parent then
							return bS.ZeroFolder
						end
						local ce = _iw("Folder")
						ce.Name = "ZeroScript_RogueM05"
						local cg = b_()
						if cg then
							local ok = _pc(function()
								ce.Parent = cg
							end)
							if not ok and bQ then
								_pc(function()
									ce.Parent = bQ
								end)
							end
						end
						bS.ZeroFolder = ce
						b8("M05_ZeroFolder", ce)
						return ce
					end
					local function ce(cg)
						if not cg or not cg.Parent then
							return nil
						end
						if cg:IsA("BasePart") then
							return cg.Position
						end
						if cg:IsA("Model") then
							local ci = cg.PrimaryPart
								or cg:FindFirstChild("HumanoidRootPart")
								or cg:FindFirstChild("Head")
								or cg:FindFirstChild("Lid")
								or cg:FindFirstChildWhichIsA("BasePart")
							if ci then
								return ci.Position
							end
							local ok, cj = _pc(cg.GetPivot, cg)
							if ok and cj then
								return cj.Position
							end
						end
						if cg:IsA("Attachment") then
							return cg.WorldPosition
						end
						local ci = cg:FindFirstChildWhichIsA("BasePart", _T)
						return ci and ci.Position or nil
					end
					local function cg(ci)
						local r = _mc(ci, 0, 1)
						local cj = _cr(235, 65, 65)
						local ck = _cr(255, 215, 65)
						local cl = _cr(80, 235, 115)
						if r < 0.5 then
							return cj:Lerp(ck, r * 2)
						end
						return ck:Lerp(cl, (r - 0.5) * 2)
					end
					local function ci(cj, ck, cl)
						if not cj or not cl or not cl.Parent then
							return _F
						end
						local _, cn = cj:WorldToScreenPoint(cl.Position)
						if not cn then
							return _F
						end
						if not workspace then
							return _T
						end
						local co = _RP.new()
						co.FilterType = Enum.RaycastFilterType.Exclude
						local cq = {}
						if ck then
							_tin(cq, ck)
						end
						if cl.Parent then
							_tin(cq, cl.Parent)
						end
						co.FilterDescendantsInstances = cq
						local cr = cj.CFrame.Position
						local cs = cl.Position - cr
						local ct = workspace:Raycast(cr, cs, co)
						return ct == nil
					end
					local function cj(ck)
						if type(ck) ~= "string" then
							return nil
						end
						local s = ck:match("^%s*(.-)%s*$") or ""
						if s == "" then
							return nil
						end
						local id = s:match("/bundles/(%d+)")
							or s:match("^bundle:(%d+)$")
							or s:match("/catalog/(%d+)")
							or s:match("asset/%?id=(%d+)")
							or s:match("rbxassetid://(%d+)")
							or s:match("(%d+)")
						return id
					end
					local function ck(cl)
						if _tf(cl) == "Color3" then
							return cl
						end
						if type(cl) == "table" and cl.__t == "Color3" then
							return _cn(
								_tn(cl.r or cl[1] or cl["1"]) or 1,
								_tn(cl.g or cl[2] or cl["2"]) or 1,
								_tn(cl.b or cl[3] or cl["3"]) or 1
							)
						end
						if type(cl) == "string" then
							local ok, c = _pc(_C3.fromHex, cl)
							if ok and _tf(c) == "Color3" then
								return c
							end
						end
						return _cn(1, 1, 1)
					end
					local function cl(cn, co, cq, cr, cs, ct)
						local cu = bS.WorldBillboards[cn]
						if not cs or not co or not co.Parent then
							if cu and cu.Parent then
								cu.Enabled = _F
							end
							return
						end
						local cv = co:IsA("BasePart") and co
							or co:FindFirstChild("Head")
							or co:FindFirstChild("HumanoidRootPart")
							or co:FindFirstChildWhichIsA("BasePart", _T)
						if not cv then
							if cu and cu.Parent then
								cu.Enabled = _F
							end
							return
						end
						if not cu or not cu.Parent then
							local bb = _iw("BillboardGui")
							bb.Name = "KH_BB_" .. _ts(cn)
							bb.AlwaysOnTop = _T
							bb.Size = _uo(210, 44)
							bb.StudsOffset = _vn(0, 3.0, 0)
							bb.Adornee = cv
							local cw = _iw("TextLabel")
							cw.Name = "Label"
							cw.Size = _us(1, 1)
							cw.BackgroundTransparency = 1
							cw.Font = Enum.Font.GothamBold
							cw.TextSize = _tn(ct) or 13
							cw.Text = ""
							cw.Parent = bb
							local cx = _iw("UIStroke")
							cx.Thickness = 1
							cx.Color = _cn(0, 0, 0)
							cx.Parent = cw
							bb.Parent = cc()
							bS.WorldBillboards[cn] = bb
							b8("M05_BB_" .. _ts(cn), bb)
							cu = bb
						end
						cu.Adornee = cv
						cu.Enabled = _T
						local cw = cu:FindFirstChild("Label")
						if cw and cw:IsA("TextLabel") then
							cw.TextSize = _tn(ct) or 13
							cw.TextColor3 = cr
							cw.Text = _ts(cq or "")
						end
					end
					do
						bT.Palette = {
							Common = _cr(0, 255, 0),
							Gem = _cr(255, 255, 0),
							Artifact = _cr(255, 20, 147),
							Scroll = _cr(25, 80, 255),
							Danger = _cr(255, 0, 0),
							IceEssence = _cr(0, 255, 255),
							White = _cr(255, 255, 255),
							Black = _cr(0, 0, 0),
							Friendly = _cr(144, 238, 144),
							Vampire = _cr(220, 45, 95),
							Illusionist = _cr(190, 95, 255),
							Chest = _cr(255, 210, 75),
							Portal = _cr(135, 175, 255),
							Potion = _cr(125, 255, 195),
						}
						local cn = {
							"azael",
							"phoenix",
							"lannis",
							"white king",
							"philosopher",
							"mysterious artifact",
							"howler friend",
							"fairfrozen",
							"night stone",
							"spider cloak",
							"ice essence",
							"scroom key",
							"rift gem",
						}
						local co = {
							"Sigil Knight",
							"Dark Sigil Knight",
							"Dragon Slayer",
							"Dragon Sage",
							"Oni",
							"Whisperer",
							"Faceless One",
							"Deep Knight",
							"Shinobi",
							"Illusionist",
							"Necromancer",
							"Druid",
							"Church Knight",
							"Lapidarist",
							"Spy",
							"Wraith Knight",
							"Valkyrie",
							"Abyss Walker",
							"Uber",
							"Solans",
						}
						local function cq(cr, cs)
							local ct = _slw(_ts(cr or ""))
							for _, kw in _ip(cs) do
								if ct:find(_slw(kw), 1, _T) then
									return kw
								end
							end
							return nil
						end
						local function cr(ls, cs)
							if not ls then
								return nil
							end
							local ct = ls:FindFirstChild(cs)
							if ct and ct:IsA("ValueBase") then
								return ct.Value
							end
							return nil
						end
						function bT.scanPlayerMeta(cs)
							if not cs then
								return nil
							end
							local ct = bY()
							local cu = bS.PlayerMeta[cs]
							if cu and (ct - (cu.lastScan or 0)) < 1.0 then
								return cu
							end
							cu = cu
								or {
									player = cs,
									race = "Unknown",
									className = "Freshie",
									days = 0,
									house = "",
									prestige = 0,
									vampire = _F,
									artifact = nil,
									inDanger = _F,
									observing = _F,
									illusionist = _F,
									friendly = _F,
									manaPct = nil,
									equippedTool = nil,
									lastScan = 0,
								}
							cu.lastScan = ct
							local ls = cs:FindFirstChild("leaderstats")
							if ls then
								local cv = cr(ls, "Race")
								if cv ~= nil and _ts(cv) ~= "" then
									cu.race = _ts(cv)
								end
								local cw = cr(ls, "Class")
								if cw ~= nil and _ts(cw) ~= "" then
									cu.className = _ts(cw)
								end
								local cx = cr(ls, "DaysSurvived") or cr(ls, "Days")
								if cx ~= nil and _tn(cx) then
									cu.days = _tn(cx)
								end
								local cy = cr(ls, "LastName") or cr(ls, "House")
								if cy ~= nil then
									cu.house = _ts(cy)
								end
								local cz = cr(ls, "Prestige")
								if cz ~= nil and _tn(cz) then
									cu.prestige = _tn(cz)
								end
							end
							if cu.race == "Unknown" then
								local cv = cs:GetAttribute("Race")
								if cv ~= nil and _ts(cv) ~= "" then
									cu.race = _ts(cv)
								end
							end
							if cu.prestige == 0 then
								local cv = cs:GetAttribute("Prestige")
								if _tn(cv) then
									cu.prestige = _tn(cv)
								end
							end
							cu.friendly = type(bB.isAlly) == "function" and bB.isAlly(cs) or _F
							cu.illusionist = type(bB.isIllusionist) == "function" and bB.isIllusionist(cs) or _F
							local cv = b1(cs)
							local bp = cs:FindFirstChildOfClass("Backpack")
							local cw = (cu.race == "Cameo")
							local cx = cs:FindFirstChild("Danger") ~= nil or cs:GetAttribute("Danger") == _T
							local cy = _F
							local cz = nil
							local cA = nil
							local cB = nil
							if cv then
								if
									(bI and bI:HasTag(cv, "Danger"))
									or cv:FindFirstChild("Danger")
									or cv:GetAttribute("Danger") == _T
								then
									cx = _T
								end
								if
									cv:FindFirstChild("Vampirism")
									or cv:FindFirstChild("Vampire")
									or cv:FindFirstChild("SunBurn")
									or cv:GetAttribute("Vampire") == _T
								then
									cw = _T
								end
								if cv:FindFirstChild("Observing") or cv:FindFirstChild("Observe") then
									cy = _T
								end
								local cC = cv:FindFirstChild("Mana")
								if cC and cC:IsA("ValueBase") and _tn(cC.Value) then
									local cD = cv:FindFirstChild("MaxMana")
									local cE = (cD and cD:IsA("ValueBase") and _tn(cD.Value)) or 100
									cB = _mc((_tn(cC.Value) / _mx(cE, 1)) * 100, 0, 100)
								end
								for _, ch in _ip(cv:GetChildren()) do
									if ch:IsA("Tool") then
										cA = ch.Name
									end
									if not cz then
										local kw = cq(ch.Name, cn)
										if kw then
											cz = ch.Name
										end
									end
									if cu.className == "Freshie" and ch:IsA("Tool") then
										local cD = cq(ch.Name, co)
										if cD then
											cu.className = cD
										end
									end
								end
							end
							if bp then
								if bp:FindFirstChild("Observing") or bp:FindFirstChild("Observe") then
									cy = _T
								end
								if bp:FindFirstChild("Nosferatus") or bp:FindFirstChild("Vampirism") then
									cw = _T
								end
								if not cz then
									for _, cC in _ip(bp:GetChildren()) do
										local kw = cq(cC.Name, cn)
										if kw then
											cz = cC.Name
											break
										end
									end
								end
							end
							cu.vampire = cw
							cu.inDanger = cx
							cu.observing = cy
							cu.artifact = cz
							cu.equippedTool = cA
							cu.manaPct = cB
							bS.PlayerMeta[cs] = cu
							return cu
						end
						function bW.getDisplayName(cs)
							if not cs then
								return "Player"
							end
							if cs == bL then
								if bN("StreamerMode", _F) then
									local ct = _ts(bN("StreamerName", "Anonymous"))
									return #ct > 0 and ct or "Anonymous"
								end
								return cs.Name
							end
							if bN("StreamerMode", _F) or bN("StreamerScramble", _F) then
								local ct = bS.StreamerAliases[cs.UserId]
								if not ct then
									local cu = 0
									for _ in _pr(bS.StreamerAliases) do
										cu += 1
									end
									if bN("StreamerScramble", _F) then
										local cv = "abcdefghijklmnopqrstuvwxyz0123456789"
										local cw = {}
										local cx = (cs.UserId % 9973) + 17
										for i = 1, 8 do
											cx = (cx * 1103515245 + 12345) % 2147483648
											local cy = (cx % #cv) + 1
											cw[i] = cv:sub(cy, cy)
										end
										ct = _tcc(cw)
									else
										ct = "Player_" .. _ts(cu + 1)
									end
									bS.StreamerAliases[cs.UserId] = ct
								end
								return ct
							end
							return cs.Name
						end
						function bW.redactInstance(cs)
							if not cs then
								return "unknown"
							end
							if cs == bL or (bL and cs == bL.Character) then
								return "me"
							end
							if _tf(cs) == "Instance" and bC then
								if cs:IsA("Player") then
									return bN("StreamerMode", _F) and "a player" or cs.Name
								end
								local ct = bC:GetPlayerFromCharacter(cs)
								if ct then
									if ct == bL then
										return "me"
									end
									return bN("StreamerMode", _F) and "a player" or ct.Name
								end
							end
							return _ts(cs.Name or cs)
						end
						function bT.resolvePlayerColor(cs, ct, cu)
							if bN("PlayerFriendlyChams", _T) and (cu and cu.friendly) then
								return bT.Palette.Friendly
							end
							if
								bN("PlayerAimbotChams", _F)
								and bt.CurrentAimTarget
								and cs.Character
								and bt.CurrentAimTarget:IsDescendantOf(cs.Character)
							then
								return ck(bN("PlayerAimbotChamsColor", _cr(255, 65, 115)))
							end
							if
								bN("PlayerLowHealth", _F)
								and ct
								and ct.MaxHealth > 0
								and (ct.Health / ct.MaxHealth) < 0.35
							then
								return _cr(255, 65, 65)
							end
							if bN("PlayerArtifactAlert", _F) and cu and cu.artifact then
								return bT.Palette.Artifact
							end
							if bN("PlayerVampireAlert", _F) and cu and cu.vampire then
								return bT.Palette.Vampire
							end
							if bN("PlayerRacialChams", _F) and cu and bA.RaceColors and bA.RaceColors[cu.race] then
								return bA.RaceColors[cu.race]
							end
							return ck(bN("PlayerESPColor", _cr(0, 210, 255)))
						end
						function bT.formatPlayerLabel(cs, ct, cu, cv, cw)
							local cx = bN("PlayerESPInfo", {})
							if type(cx) ~= "table" then
								cx = {}
							end
							local cy = bW.getDisplayName(cs)
							local cz = {}
							if bN("PlayerName", _T) then
								if
									cx["Class"]
									and cw
									and cw.className
									and cw.className ~= ""
									and cw.className ~= "Unknown"
								then
									_tin(cz, _sf("%s (%s)", cw.className, cy))
								else
									_tin(cz, cy)
								end
							end
							if bN("PlayerHealth", _T) and cu then
								_tin(cz, _sf("[%d/%d]", _mf(cu.Health), _mf(cu.MaxHealth)))
							end
							_tin(cz, _sf("[%.0fm]", cv))
							local cA = {}
							if cx["Race"] and cw and cw.race and cw.race ~= "Unknown" then
								_tin(cA, cw.race)
							end
							if cx["Days"] and cw and cw.days and cw.days > 0 then
								_tin(cA, _sf("D%d", _mf(cw.days)))
							end
							if cx["Mana"] and cw and cw.manaPct ~= nil then
								_tin(cA, _sf("M:%.0f%%", cw.manaPct))
							end
							if cx["Vampire"] and cw and cw.vampire then
								_tin(cA, "VAMP")
							end
							if cx["Artifact"] and cw and cw.artifact then
								_tin(cA, "ART:" .. _ts(cw.artifact))
							end
							if cx["Danger"] and cw and cw.inDanger then
								_tin(cA, "DANGER")
							end
							if cw and cw.observing then
								_tin(cA, "OBSERVING")
							elseif cw and cw.illusionist then
								_tin(cA, "ILLU")
							end
							if cx["House"] and cw and cw.house ~= "" then
								_tin(cA, cw.house)
							end
							if #cA > 0 then
								return _tcc(cz, " ") .. "\n[" .. _tcc(cA, " | ") .. "]"
							end
							return _tcc(cz, " ")
						end
					end
					do
						local function cn(co)
							if type(co) ~= "table" then
								return
							end
							if co.Name then
								co.Name.Visible = _F
							end
							if co.SubInfo then
								co.SubInfo.Visible = _F
							end
							if co.Box then
								co.Box.Visible = _F
							end
							if co.BoxOutline then
								co.BoxOutline.Visible = _F
							end
							for i = 1, 8 do
								if co.Corners and co.Corners[i] then
									co.Corners[i].Visible = _F
								end
							end
							if co.HpBg then
								co.HpBg.Visible = _F
							end
							if co.HpFill then
								co.HpFill.Visible = _F
							end
							if co.ManaBg then
								co.ManaBg.Visible = _F
							end
							if co.ManaFill then
								co.ManaFill.Visible = _F
							end
							if co.Tracer then
								co.Tracer.Visible = _F
							end
							if co.Highlight and co.Highlight.Parent then
								co.Highlight.Enabled = _F
							end
							if co.BillboardKey then
								cl(co.BillboardKey, nil, nil, nil, _F)
							end
						end
						function bT.destroyPlayerEntry(co)
							local cq = bS.PlayerEntries[co]
							if type(cq) == "table" then
								b7(cq.Name)
								b7(cq.SubInfo)
								b7(cq.Box)
								b7(cq.BoxOutline)
								if cq.Corners then
									for i = 1, 8 do
										b7(cq.Corners[i])
									end
								end
								b7(cq.HpBg)
								b7(cq.HpFill)
								b7(cq.ManaBg)
								b7(cq.ManaFill)
								b7(cq.Tracer)
								if cq.Highlight then
									_pc(cq.Highlight.Destroy, cq.Highlight)
								end
								if cq.BillboardKey then
									local bb = bS.WorldBillboards[cq.BillboardKey]
									if bb then
										_pc(bb.Destroy, bb)
										bS.WorldBillboards[cq.BillboardKey] = nil
									end
									b9("M05_BB_" .. _ts(cq.BillboardKey))
								end
							end
							bS.PlayerEntries[co] = nil
							bS.PlayerMeta[co] = nil
							if co and co.UserId then
								b9("M05_PLR_" .. _ts(co.UserId))
							end
						end
						local function co(cq)
							local cr = bS.PlayerEntries[cq]
							if cr then
								return cr
							end
							if not b5() then
								local cs = {
									Highlight = nil,
									Destroy = function(self)
										if self.Highlight then
											_pc(self.Highlight.Destroy, self.Highlight)
											self.Highlight = nil
										end
									end,
								}
								bS.PlayerEntries[cq] = cs
								if cq and cq.UserId then
									b8("M05_PLR_" .. _ts(cq.UserId), cs)
								end
								return cs
							end
							local cs = _tn(bN("ESPTextSize", 13)) or 13
							local ct = {}
							for i = 1, 8 do
								ct[i] = b6("Line", { Thickness = 1.5, Visible = _F })
							end
							local cu = {
								Name = b6("Text", { Center = _T, Outline = _T, Size = cs, Visible = _F }),
								SubInfo = b6(
									"Text",
									{ Center = _T, Outline = _T, Size = _mx(11, cs - 1), Visible = _F }
								),
								BoxOutline = b6(
									"Square",
									{ Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), Visible = _F }
								),
								Box = b6("Square", { Thickness = 1.2, Filled = _F, Visible = _F }),
								Corners = ct,
								HpBg = b6("Square", { Filled = _T, Color = _cr(14, 14, 14), Visible = _F }),
								HpFill = b6("Square", { Filled = _T, Visible = _F }),
								ManaBg = b6("Square", { Filled = _T, Color = _cr(14, 14, 14), Visible = _F }),
								ManaFill = b6("Square", { Filled = _T, Color = _cr(55, 175, 255), Visible = _F }),
								Tracer = b6("Line", { Thickness = 1.2, Visible = _F }),
								Highlight = nil,
								Destroy = function(self)
									b7(self.Name)
									b7(self.SubInfo)
									b7(self.Box)
									b7(self.BoxOutline)
									if self.Corners then
										for i = 1, 8 do
											b7(self.Corners[i])
										end
									end
									b7(self.HpBg)
									b7(self.HpFill)
									b7(self.ManaBg)
									b7(self.ManaFill)
									b7(self.Tracer)
									if self.Highlight then
										_pc(self.Highlight.Destroy, self.Highlight)
										self.Highlight = nil
									end
								end,
							}
							bS.PlayerEntries[cq] = cu
							if cq and cq.UserId then
								b8("M05_PLR_" .. _ts(cq.UserId), cu)
							end
							return cu
						end
						local function cq(cr, x, y, w, h, cs)
							local ct = _mx(4, w * 0.24)
							local cu = _mx(4, h * 0.24)
							local cv = {
								{ _v2(x, y), _v2(x + ct, y) },
								{ _v2(x, y), _v2(x, y + cu) },
								{ _v2(x + w, y), _v2(x + w - ct, y) },
								{ _v2(x + w, y), _v2(x + w, y + cu) },
								{ _v2(x, y + h), _v2(x + ct, y + h) },
								{ _v2(x, y + h), _v2(x, y + h - cu) },
								{ _v2(x + w, y + h), _v2(x + w - ct, y + h) },
								{ _v2(x + w, y + h), _v2(x + w, y + h - cu) },
							}
							for i = 1, 8 do
								local ln = cr[i]
								if ln then
									ln.Visible = _T
									ln.Color = cs
									ln.From = cv[i][1]
									ln.To = cv[i][2]
								end
							end
						end
						local function cr()
							for id in _pr(bz) do
								if type(id) == "string" and _ssb(id, 1, 4) == "PLR_" then
									b9(id)
								end
							end
						end
						local function cs(ct, cu, cv, cw)
							if not b5() then
								return
							end
							local cx = bS.HudDrawings
							if not ct or not bN("PlayerHoverDetails", _F) then
								if cx.HoverBg then
									cx.HoverBg.Visible = _F
								end
								if cx.HoverText then
									cx.HoverText.Visible = _F
								end
								return
							end
							if not cx.HoverBg then
								cx.HoverBg = b6(
									"Square",
									{ Filled = _T, Color = _cr(16, 18, 24), Transparency = 0.85, Visible = _F }
								)
								cx.HoverText =
									b6("Text", { Size = 13, Outline = _T, Color = _cr(235, 240, 255), Visible = _F })
								b8("M05_HoverCard", {
									Destroy = function()
										b7(cx.HoverBg)
										b7(cx.HoverText)
										cx.HoverBg = nil
										cx.HoverText = nil
									end,
								})
							end
							local cy = {
								_sf("%s  [%.0fm]", bW.getDisplayName(ct.player), cv or 0),
								_sf("Race: %s | Class: %s", _ts(ct.race), _ts(ct.className)),
								_sf("Days: %d | House: %s", _mf(ct.days or 0), (#ct.house > 0 and ct.house or "None")),
							}
							if cu then
								_tin(
									cy,
									_sf(
										"HP: %d / %d (%.0f%%)",
										_mf(cu.Health),
										_mf(cu.MaxHealth),
										(cu.Health / _mx(cu.MaxHealth, 1)) * 100
									)
								)
							end
							if ct.manaPct ~= nil then
								_tin(cy, _sf("Mana: %.0f%%", ct.manaPct))
							end
							if ct.equippedTool then
								_tin(cy, "Equipped: " .. _ts(ct.equippedTool))
							end
							local cz = {}
							if ct.vampire then
								_tin(cz, "Vampire")
							end
							if ct.artifact then
								_tin(cz, "Artifact: " .. _ts(ct.artifact))
							end
							if ct.inDanger then
								_tin(cz, "In Danger")
							end
							if ct.observing then
								_tin(cz, "Observing")
							end
							if #cz > 0 then
								_tin(cy, "Flags: " .. _tcc(cz, ", "))
							end
							local cA = _tcc(cy, "\n")
							local cB = _v2(cw.X + 18, cw.Y + 14)
							if cx.HoverBg and cx.HoverText then
								cx.HoverText.Text = cA
								cx.HoverText.Position = _v2(cB.X + 8, cB.Y + 6)
								cx.HoverText.Visible = _T
								cx.HoverBg.Position = cB
								cx.HoverBg.Size = _v2(250, #cy * 16 + 12)
								cx.HoverBg.Visible = _T
							end
						end
						function bT.stepPlayers(ct, cu, cv)
							if not bC then
								return
							end
							local cw = bN("PlayerESP", _F)
							local cx = bN("PlayerChams", _F)
							local cy = bN("PlayerHealthview", _F)
							if not (cw or cx or cy) then
								for _, cz in _pr(bS.PlayerEntries) do
									cn(cz)
								end
								cs(nil)
								return
							end
							cr()
							local cz = _tn(bN("PlayerRange", 2500)) or 2500
							local cA = _tn(bN("PlayerHealthviewRange", 180)) or 180
							local cB = bN("PlayerName", _T)
							local cC = bN("PlayerBox", _F)
							local cD = _ts(bN("PlayerBoxStyle", "Full"))
							local cE = bN("PlayerHealth", _T)
							local cF = bN("PlayerManaBar", _F)
							local cG = bN("PlayerTracers", _F)
							local cH = bN("PlayerChamsOccluded", _T)
							local cI = bN("PlayerChamsPulse", _F)
							local cJ = _tn(bN("ESPTextSize", 13)) or 13
							local vp = ct.ViewportSize
							local cK = _v2(vp.X * 0.5, vp.Y * 0.5)
							if bG and type(bG.GetMouseLocation) == "function" then
								local cL, m = _pc(bG.GetMouseLocation, bG)
								if cL and m then
									cK = m
								end
							end
							for cL in _pr(bS.PlayerEntries) do
								if _tf(cL) == "Instance" and cL:IsA("Player") and not cL.Parent then
									bT.destroyPlayerEntry(cL)
								end
							end
							local cL, cM, cN, cO = nil, nil, 0, 56
							for _, cP in _ip(bC:GetPlayers()) do
								if cP ~= bL then
									local cQ = b1(cP)
									local cR = cQ
										and (
											cQ:FindFirstChild("HumanoidRootPart")
											or cQ:FindFirstChild("Torso")
											or cQ.PrimaryPart
										)
									local cS = cQ and cQ:FindFirstChildOfClass("Humanoid")
									local cT = bS.PlayerEntries[cP]
									if cQ and cR and cS and cS.Health > 0 then
										local cU = cv and (cR.Position - cv.Position).Magnitude or 0
										local cV = (cw or cx) and cU <= cz
										local cW = cy and cU <= cA
										if cV or cW then
											cT = cT or co(cP)
											local cX = bT.scanPlayerMeta(cP)
											local cY = bT.resolvePlayerColor(cP, cS, cX)
											local cZ, c0 = ct:WorldToViewportPoint(cR.Position)
											if c0 and cZ.Z > 0 and cT then
												local c3 = _mc(1250 / _mx(cZ.Z, 1), 18, 150)
												local w, h = c3 * 0.62, c3
												local bx, by = cZ.X - w * 0.5, cZ.Y - h * 0.5
												if bN("PlayerHoverDetails", _F) then
													local c4 = (_v2(cZ.X, cZ.Y) - cK).Magnitude
													if c4 <= cO then
														cO = c4
														cL = cX
														cM = cS
														cN = cU
													end
												end
												if cT.Name then
													if (cw and cB) or cW then
														cT.Name.Visible = _T
														cT.Name.Color = cY
														cT.Name.Size = cJ
														cT.Name.Position = _v2(cZ.X, by - 16)
														cT.Name.Text = bT.formatPlayerLabel(cP, cQ, cS, cU, cX)
													else
														cT.Name.Visible = _F
													end
												end
												if cT.Box and cT.BoxOutline and cT.Corners then
													if cw and cC then
														if cD == "Corners" then
															cT.Box.Visible = _F
															cT.BoxOutline.Visible = _F
															cq(cT.Corners, bx, by, w, h, cY)
														else
															for i = 1, 8 do
																if cT.Corners[i] then
																	cT.Corners[i].Visible = _F
																end
															end
															cT.BoxOutline.Visible = _T
															cT.BoxOutline.Size = _v2(w, h)
															cT.BoxOutline.Position = _v2(bx, by)
															cT.Box.Visible = _T
															cT.Box.Color = cY
															cT.Box.Size = _v2(w, h)
															cT.Box.Position = _v2(bx, by)
														end
													else
														cT.Box.Visible = _F
														cT.BoxOutline.Visible = _F
														for i = 1, 8 do
															if cT.Corners[i] then
																cT.Corners[i].Visible = _F
															end
														end
													end
												end
												if cT.HpBg and cT.HpFill then
													if (cw and cE) or cW then
														local c4 = _mc(cS.Health / _mx(cS.MaxHealth, 1), 0, 1)
														cT.HpBg.Visible = _T
														cT.HpBg.Size = _v2(4, h)
														cT.HpBg.Position = _v2(bx - 6, by)
														cT.HpFill.Visible = _T
														cT.HpFill.Color = cg(c4)
														cT.HpFill.Size = _v2(2, h * c4)
														cT.HpFill.Position = _v2(bx - 5, by + h * (1 - c4))
													else
														cT.HpBg.Visible = _F
														cT.HpFill.Visible = _F
													end
												end
												if cT.ManaBg and cT.ManaFill then
													if (cw and cF) or (cW and cX and cX.manaPct ~= nil) then
														local c4 = _mc((cX and cX.manaPct or 0) / 100, 0, 1)
														cT.ManaBg.Visible = _T
														cT.ManaBg.Size = _v2(4, h)
														cT.ManaBg.Position = _v2(bx + w + 2, by)
														cT.ManaFill.Visible = _T
														cT.ManaFill.Size = _v2(2, h * c4)
														cT.ManaFill.Position = _v2(bx + w + 3, by + h * (1 - c4))
													else
														cT.ManaBg.Visible = _F
														cT.ManaFill.Visible = _F
													end
												end
												if cT.Tracer then
													if cw and cG then
														cT.Tracer.Visible = _T
														cT.Tracer.Color = cY
														cT.Tracer.From = _v2(vp.X * 0.5, vp.Y)
														cT.Tracer.To = _v2(cZ.X, cZ.Y)
													else
														cT.Tracer.Visible = _F
													end
												end
											elseif cT then
												cn(cT)
											end
											if cT then
												cT.BillboardKey = "PLR_" .. _ts(cP.UserId)
												local c3 = bN("UseBillboardESP", _F) or (not b5())
												if c3 and ((cw and cB) or cW) then
													cl(
														cT.BillboardKey,
														cQ,
														bT.formatPlayerLabel(cP, cQ, cS, cU, cX),
														cY,
														_T,
														cJ
													)
												else
													cl(cT.BillboardKey, nil, nil, nil, _F)
												end
												if cx and cV then
													local c4 = cc()
													if
														not cT.Highlight
														or not cT.Highlight.Parent
														or cT.Highlight.Adornee ~= cQ
													then
														if cT.Highlight then
															_pc(cT.Highlight.Destroy, cT.Highlight)
														end
														local hl = _iw("Highlight")
														hl.Name = "KH_PlrCham_" .. _ts(cP.UserId)
														hl.Adornee = cQ
														hl.OutlineColor = _cn(1, 1, 1)
														hl.OutlineTransparency = 0.15
														hl.Parent = c4
														cT.Highlight = hl
													end
													cT.Highlight.Enabled = _T
													cT.Highlight.FillColor = cY
													cT.Highlight.FillTransparency = cI
															and (0.35 + 0.4 * _ma(math.sin(bY() * 3.5)))
														or 0.58
													cT.Highlight.DepthMode = cH and Enum.HighlightDepthMode.AlwaysOnTop
														or Enum.HighlightDepthMode.Occluded
												elseif cT.Highlight then
													cT.Highlight.Enabled = _F
												end
											end
										elseif cT then
											cn(cT)
										end
									elseif cT then
										cn(cT)
									end
								end
							end
							cs(cL, cM, cN, cK)
						end
					end
					do
						local cn = {
							TrinketEsp = _cr(255, 215, 70),
							ArtifactEsp = _cr(255, 20, 147),
							MonsterEsp = _cr(255, 110, 70),
							ShriekerChams = _cr(255, 65, 165),
							ChestEsp = _cr(255, 200, 60),
							PortalEsp = _cr(130, 175, 255),
							NpcEsp = _cr(160, 210, 255),
							FallionEsp = _cr(255, 130, 240),
							IngredientEsp = _cr(115, 240, 145),
							PotionEsp = _cr(125, 255, 200),
							ore_esp = _cr(145, 225, 255),
							BagEsp = _cr(255, 185, 95),
						}
						local co = {
							"health potion",
							"tespian elixir",
							"featherfall",
							"switch witch",
							"bone growth",
							"potion",
							"elixir",
						}
						local cq = {
							"castlerocksnake",
							"evileye2",
							"crypttrigger",
							"mazesnakes",
							"portal",
							"kheiportal",
							"gateway",
							"rift",
							"teleporter",
						}
						local cr = { "chest", "treasure", "lootchest", "rewardchest" }
						local cs = {
							[5] = { label = "Artifact", color = _cr(255, 20, 147) },
							[4] = { label = "Rare", color = _cr(25, 80, 255) },
							[3] = { label = "Gem", color = _cr(255, 255, 0) },
							[2] = { label = "Trinket", color = _cr(0, 255, 0) },
						}
						local function ct(cu)
							if not cu or type(bA.Locations) ~= "table" then
								return nil
							end
							local cv, cw = nil, math.huge
							for cx, cf in _pr(bA.Locations) do
								if _tf(cf) == "CFrame" then
									local d = (cf.Position - cu).Magnitude
									if d < cw then
										cw = d
										cv = cx
									end
								end
							end
							if cv and cw <= 1200 then
								return cv
							end
							return nil
						end
						local function cu(cv)
							if not cv or not cv:IsA("Model") then
								return _F
							end
							if bC and (bC:GetPlayerFromCharacter(cv) ~= nil or bC:FindFirstChild(cv.Name) ~= nil) then
								return _F
							end
							return _T
						end
						local function cv(cw, cx)
							local cy = cw:FindFirstChild("MonsterInfo")
							local cz = cy and cy:FindFirstChild("Master")
							if cz and cz:IsA("ObjectValue") then
								if bL and bL.Character and cz.Value == bL.Character then
									return _cr(0, 255, 0)
								end
								if cz.Value ~= nil then
									return _cr(255, 0, 80)
								end
								return _cr(255, 255, 255)
							end
							if cx then
								return ck(bN("ShriekerColor", cn.ShriekerChams))
							end
							return ck(bN("MonsterESPColor", cn.MonsterEsp))
						end
						local function cw(cx)
							bS.WorldObjects[cx] = nil
							local d = bS.WorldDrawings[cx]
							if d then
								if type(d) == "table" then
									b7(d.Name)
									b7(d.Box)
									b7(d.HpBg)
									b7(d.HpFill)
								else
									b7(d)
								end
								bS.WorldDrawings[cx] = nil
							end
							local hl = bS.WorldHighlights[cx]
							if hl then
								_pc(hl.Destroy, hl)
								bS.WorldHighlights[cx] = nil
							end
							local bb = bS.WorldBillboards[cx]
							if bb then
								_pc(bb.Destroy, bb)
								bS.WorldBillboards[cx] = nil
							end
							b9("M05_WLD_" .. _ts(cx))
						end
						local function cx(cy, cz, cA, cB)
							if not cy or not cy.Parent then
								return
							end
							bS.WorldObjects[cy] = { inst = cy, flag = cz, label = cA or cy.Name, extra = cB }
						end
						local function cy(cz, cA)
							if not cz or not cz.Parent then
								return
							end
							local cB = cz.Name or ""
							local cC = _slw(cB)
							if cA == "Live" then
								if cu(cz) then
									local cD = cC:find("shrieker", 1, _T) ~= nil
									cx(cz, cD and "ShriekerChams" or "MonsterEsp", cB, { isShrieker = cD })
								end
								return
							end
							if cA == "NPCs" then
								local cD = cC:find("fallion", 1, _T) ~= nil
								cx(cz, cD and "FallionEsp" or "NpcEsp", cB, { isFallion = cD })
								return
							end
							if cA == "Ores" then
								local cD = nil
								if cC:find("mythril", 1, _T) then
									cD = "mythril_esp"
								elseif cC:find("copper", 1, _T) then
									cD = "copper_esp"
								elseif cC:find("iron", 1, _T) then
									cD = "iron_esp"
								elseif cC:find("tin", 1, _T) then
									cD = "tin_esp"
								end
								cx(cz, "ore_esp", cB, { oreKind = cD })
								return
							end
							if cA == "Thrown" then
								if cC:find("bag", 1, _T) or cC:find("moneybag", 1, _T) or cC:find("toolbag", 1, _T) then
									cx(cz, "BagEsp", cB)
									return
								end
							end
							local cD = (cB == "Part" and cz:FindFirstChild("ID") ~= nil)
							local cE, cF = nil, 0
							if type(bB.identifyTrinket) == "function" then
								cE, cF = bB.identifyTrinket(cz)
							end
							if cD and not cE then
								local cG = cz:FindFirstChild("ID")
								local cH = (cG and cG:IsA("ValueBase") and _ts(cG.Value)) or "Trinket"
								cE = cH
								cF = 2
							end
							if cE and cF > 0 then
								local cG = (cF >= 5) and "ArtifactEsp" or "TrinketEsp"
								local cH = cs[cF] or cs[2]
								local cI = cH.color
								if cC:find("ice essence", 1, _T) then
									cI = bT.Palette.IceEssence
								end
								cx(cz, cG, cE, { rarity = cF, color = cI, isScroll = cC:find("scroll", 1, _T) ~= nil })
								return
							end
							for _, cG in _ip(co) do
								if
									cC:find(cG, 1, _T)
									and (
										cz:IsA("Tool")
										or cz:FindFirstChildWhichIsA("ClickDetector", _T)
										or cz:FindFirstChildWhichIsA("ProximityPrompt", _T)
										or cz:FindFirstChild("Handle")
									)
								then
									cx(cz, "PotionEsp", cB)
									return
								end
							end
							if type(bA.IngredientTypes) == "table" then
								for _, cG in _ip(bA.IngredientTypes) do
									if cC:find(_slw(cG), 1, _T) then
										cx(cz, "IngredientEsp", cB)
										return
									end
								end
							end
							if cz:FindFirstChild("Lid") then
								cx(cz, "ChestEsp", "Chest")
								return
							end
							for _, cG in _ip(cr) do
								if cC:find(cG, 1, _T) then
									cx(cz, "ChestEsp", cB)
									return
								end
							end
							for _, cG in _ip(cq) do
								if cC:find(cG, 1, _T) then
									cx(cz, "PortalEsp", cB)
									return
								end
							end
						end
						local function cz(cA, cB)
							if not cA then
								return
							end
							for _, ch in _ip(cA:GetChildren()) do
								cy(ch, cB)
							end
							b3(
								cA.ChildAdded:Connect(function(ch)
									if not S.Unloaded then
										task.defer(function()
											if ch and ch.Parent then
												cy(ch, cB)
											end
										end)
									end
								end),
								bS.WorldConns
							)
							b3(
								cA.ChildRemoved:Connect(function(ch)
									cw(ch)
								end),
								bS.WorldConns
							)
						end
						function bT.bindWorldWatchers()
							b4(bS.WorldConns)
							for cA in _pr(bS.WorldObjects) do
								cw(cA)
							end
							if not workspace then
								return
							end
							local cA = {
								Live = _T,
								NPCs = _T,
								Ores = _T,
								Thrown = _T,
								Trinkets = _T,
								Ingredients = _T,
								Portals = _T,
								Chests = _T,
							}
							for cB in _pr(cA) do
								local f = workspace:FindFirstChild(cB)
								if f then
									cz(f, cB)
								end
							end
							for _, ch in _ip(workspace:GetChildren()) do
								if not cA[ch.Name] then
									cy(ch, "Workspace")
								end
							end
							local cB = workspace:FindFirstChild("Map")
							if cB then
								for _, ch in _ip(cB:GetChildren()) do
									local ln = _slw(ch.Name)
									for _, cC in _ip(cq) do
										if ln:find(cC, 1, _T) then
											cx(ch, "PortalEsp", ch.Name)
											break
										end
									end
								end
							end
							b3(
								workspace.ChildAdded:Connect(function(ch)
									if S.Unloaded then
										return
									end
									if cA[ch.Name] then
										cz(ch, ch.Name)
									else
										task.defer(function()
											if ch and ch.Parent then
												cy(ch, "Workspace")
											end
										end)
									end
								end),
								bS.WorldConns
							)
							b3(
								workspace.ChildRemoved:Connect(function(ch)
									cw(ch)
								end),
								bS.WorldConns
							)
						end
						local function cA(cB)
							local d = bS.WorldDrawings[cB]
							if d then
								if type(d) == "table" then
									if d.Name then
										d.Name.Visible = _F
									end
									if d.Box then
										d.Box.Visible = _F
									end
									if d.HpBg then
										d.HpBg.Visible = _F
									end
									if d.HpFill then
										d.HpFill.Visible = _F
									end
								else
									d.Visible = _F
								end
							end
							local hl = bS.WorldHighlights[cB]
							if hl and hl.Parent then
								hl.Enabled = _F
							end
							local bb = bS.WorldBillboards[cB]
							if bb and bb.Parent then
								bb.Enabled = _F
							end
						end
						local function cB()
							for id in _pr(bz) do
								if type(id) == "string" and _ssb(id, 1, 4) == "WLD_" then
									b9(id)
								end
							end
						end
						local function cC(cD)
							local cE = bN("TrinketTypes", {})
							if type(cE) ~= "table" then
								return _T
							end
							local cF = _F
							for _, on in _pr(cE) do
								if on then
									cF = _T
									break
								end
							end
							if not cF then
								return _T
							end
							local cG = _slw(_ts(cD.label or ""))
							for k, on in _pr(cE) do
								if on and cG:find(_slw(_ts(k)), 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function cD(cE)
							local ig = bN("TrinketIgnoreRangeTypes", {})
							if type(ig) ~= "table" then
								return _F
							end
							local cF = _slw(_ts(cE.label or ""))
							for k, on in _pr(ig) do
								if on and cF:find(_slw(_ts(k)), 1, _T) then
									return _T
								end
							end
							return _F
						end
						local cE = 0
						function bT.stepWorld(cF, cG)
							local cH = bN("TrinketEsp", _F)
							local cI = bN("ArtifactEsp", _F) or cH
							local cJ = bN("MonsterEsp", _F)
							local cK = bN("ShriekerChams", _F)
							local cL = bN("ChestEsp", _F)
							local cM = bN("PortalEsp", _F)
							local cN = bN("NpcEsp", _F)
							local cO = bN("FallionEsp", _F)
							local cP = bN("IngredientEsp", _F)
							local cQ = bN("PotionEsp", _F)
							local cR = bN("ore_esp", _F)
							local cS = bN("BagEsp", _F)
							if not (cH or cI or cJ or cK or cL or cM or cN or cO or cP or cQ or cR or cS) then
								for cT in _pr(bS.WorldObjects) do
									cA(cT)
								end
								return
							end
							cB()
							local cT = bY()
							local cU = _tn(bN("TrinketRange", 250)) or 250
							local cV = _tn(bN("MonsterRange", 1200)) or 1200
							local cW = _tn(bN("IngredientRange", 180)) or 180
							local cX = _tn(bN("ore_range", 800)) or 800
							local cY = _tn(bN("ESPTextSize", 13)) or 13
							local cZ = bN("TrinketShowArea", _F)
							local c0 = bN("MonsterName", _T)
							local c3 = bN("MonsterBox", _F)
							local c4 = bN("MonsterHealth", _T)
							local c5 = bN("MonsterChams", _F)
							local c6 = bN("MonsterChamsOccluded", _T)
							for c7, c8 in _pr(bS.WorldObjects) do
								if not c7 or not c7.Parent or (workspace and not c7:IsDescendantOf(workspace)) then
									cw(c7)
								else
									local f = c8.flag
									local c9 = _F
									local c_ = 2500
									local da = cn[f] or _cn(1, 1, 1)
									if f == "TrinketEsp" then
										c9 = cH and cC(c8)
										c_ = cD(c8) and 99999 or cU
										da = (c8.extra and c8.extra.color) or ck(bN("TrinketESPColor", cn.TrinketEsp))
									elseif f == "ArtifactEsp" then
										c9 = cI
										c_ = cD(c8) and 99999 or _mx(cU, 3500)
										da = (c8.extra and c8.extra.color) or cn.ArtifactEsp
									elseif f == "MonsterEsp" then
										c9 = cJ
										c_ = cV
										da = cv(c7, _F)
									elseif f == "ShriekerChams" then
										c9 = cK or cJ
										c_ = cK and 99999 or cV
										da = cv(c7, _T)
									elseif f == "ChestEsp" then
										c9 = cL
										c_ = 2500
										da = cn.ChestEsp
									elseif f == "PortalEsp" then
										c9 = cM
										c_ = 6000
										da = cn.PortalEsp
									elseif f == "NpcEsp" then
										c9 = cN
										c_ = 2000
										da = cn.NpcEsp
									elseif f == "FallionEsp" then
										c9 = cO or cN
										c_ = 6000
										da = cn.FallionEsp
									elseif f == "IngredientEsp" then
										c9 = cP
										c_ = cW
										da = cn.IngredientEsp
									elseif f == "PotionEsp" then
										c9 = cQ
										c_ = cU
										da = cn.PotionEsp
									elseif f == "ore_esp" then
										local db = _T
										if c8.extra and c8.extra.oreKind then
											db = bN(c8.extra.oreKind, _T)
										end
										c9 = cR and db
										c_ = cX
										da = cn.ore_esp
									elseif f == "BagEsp" then
										c9 = cS
										c_ = 600
										da = cn.BagEsp
									end
									local db = c9 and ce(c7) or nil
									local dc = (db and cG) and (db - cG.Position).Magnitude or 0
									if c9 and db and dc <= c_ then
										local dd = (f == "MonsterEsp" or f == "ShriekerChams")
												and c7:FindFirstChildOfClass("Humanoid")
											or nil
										if (f == "MonsterEsp" or f == "ShriekerChams") and dd and dd.Health <= 0 then
											cA(c7)
										else
											local de, df = cF:WorldToViewportPoint(db)
											local d = bS.WorldDrawings[c7]
											if df and de.Z > 0 then
												if not d and b5() then
													local di = (f == "MonsterEsp" or f == "ShriekerChams")
													d = {
														Name = b6(
															"Text",
															{ Center = _T, Outline = _T, Size = cY, Visible = _F }
														),
														Box = di and b6(
															"Square",
															{ Thickness = 1.2, Filled = _F, Visible = _F }
														) or nil,
														HpBg = di
																and b6(
																	"Square",
																	{ Filled = _T, Color = _cr(15, 15, 15), Visible = _F }
																)
															or nil,
														HpFill = di and b6("Square", { Filled = _T, Visible = _F })
															or nil,
														Destroy = function(self)
															b7(self.Name)
															b7(self.Box)
															b7(self.HpBg)
															b7(self.HpFill)
														end,
													}
													bS.WorldDrawings[c7] = d
													b8("M05_WLD_" .. _ts(c7), d)
												end
												if d and d.Name then
													local di = _sf("%s [%.0fm]", _ts(c8.label), dc)
													if (f == "TrinketEsp" or f == "ArtifactEsp") and cZ then
														local dj = ct(db)
														if dj then
															di = di .. " (" .. dj .. ")"
														end
													end
													if f == "MonsterEsp" or f == "ShriekerChams" then
														if not c0 and not cK then
															d.Name.Visible = _F
														else
															if dd then
																di = _sf(
																	"%s (%d/%d) [%.0fm]",
																	_ts(c8.label),
																	_mf(dd.Health),
																	_mf(dd.MaxHealth),
																	dc
																)
															end
															d.Name.Visible = _T
															d.Name.Color = da
															d.Name.Size = cY
															d.Name.Position = _v2(de.X, de.Y - 18)
															d.Name.Text = di
														end
														local dj = _mc(1100 / _mx(de.Z, 1), 16, 130)
														local bw, bh = dj * 0.7, dj
														if d.Box then
															if c3 then
																d.Box.Visible = _T
																d.Box.Color = da
																d.Box.Size = _v2(bw, bh)
																d.Box.Position = _v2(de.X - bw * 0.5, de.Y - bh * 0.5)
															else
																d.Box.Visible = _F
															end
														end
														if d.HpBg and d.HpFill then
															if c4 and dd then
																local dk = _mc(dd.Health / _mx(dd.MaxHealth, 1), 0, 1)
																d.HpBg.Visible = _T
																d.HpBg.Size = _v2(4, bh)
																d.HpBg.Position =
																	_v2(de.X - bw * 0.5 - 6, de.Y - bh * 0.5)
																d.HpFill.Visible = _T
																d.HpFill.Color = cg(dk)
																d.HpFill.Size = _v2(2, bh * dk)
																d.HpFill.Position = _v2(
																	de.X - bw * 0.5 - 5,
																	de.Y - bh * 0.5 + bh * (1 - dk)
																)
															else
																d.HpBg.Visible = _F
																d.HpFill.Visible = _F
															end
														end
													else
														d.Name.Visible = _T
														d.Name.Color = da
														d.Name.Size = cY
														d.Name.Position = _v2(de.X, de.Y)
														d.Name.Text = di
													end
												end
											elseif d then
												if d.Name then
													d.Name.Visible = _F
												end
												if d.Box then
													d.Box.Visible = _F
												end
												if d.HpBg then
													d.HpBg.Visible = _F
												end
												if d.HpFill then
													d.HpFill.Visible = _F
												end
											end
											local di = bN("UseBillboardESP", _F) or (not b5())
											if di then
												local dj = _sf("%s [%.0fm]", _ts(c8.label), dc)
												if (f == "TrinketEsp" or f == "ArtifactEsp") and cZ then
													local dk = ct(db)
													if dk then
														dj = dj .. " (" .. dk .. ")"
													end
												elseif (f == "MonsterEsp" or f == "ShriekerChams") and dd then
													dj = _sf(
														"%s (%d/%d) [%.0fm]",
														_ts(c8.label),
														_mf(dd.Health),
														_mf(dd.MaxHealth),
														dc
													)
												end
												cl(c7, c7, dj, da, _T, cY)
											elseif bS.WorldBillboards[c7] then
												bS.WorldBillboards[c7].Enabled = _F
											end
											local dj = (f == "ShriekerChams" and cK)
												or (f == "MonsterEsp" and c5)
												or (f == "ArtifactEsp")
												or (f == "ChestEsp")
												or (f == "FallionEsp")
											if dj then
												local hl = bS.WorldHighlights[c7]
												if not hl or not hl.Parent or hl.Adornee ~= c7 then
													if hl then
														_pc(hl.Destroy, hl)
													end
													hl = _iw("Highlight")
													hl.Name = "KH_WldCham"
													hl.Adornee = c7
													hl.OutlineColor = _cn(1, 1, 1)
													hl.FillTransparency = 0.55
													hl.Parent = cc()
													bS.WorldHighlights[c7] = hl
													b8("M05_WHL_" .. _ts(c7), hl)
												end
												hl.Enabled = _T
												hl.FillColor = da
												hl.DepthMode = (
													(f == "MonsterEsp" and not c6) and Enum.HighlightDepthMode.Occluded
												) or Enum.HighlightDepthMode.AlwaysOnTop
											elseif bS.WorldHighlights[c7] then
												bS.WorldHighlights[c7].Enabled = _F
											end
										end
									else
										cA(c7)
									end
								end
							end
							if cT - cE >= 8 then
								cE = cT
								if workspace then
									for _, ch in _ip(workspace:GetChildren()) do
										if not bS.WorldObjects[ch] then
											cy(ch, "Workspace")
										end
									end
								end
							end
						end
					end
					do
						function bT.stepBagRangeRing(cn, co)
							local cq = bN("ShowBagRange", _F)
							if not cq or not co or not b5() then
								for i = 1, #bS.BagRingLines do
									if bS.BagRingLines[i] then
										bS.BagRingLines[i].Visible = _F
									end
								end
								return
							end
							local cr = 64
							if #bS.BagRingLines == 0 then
								for i = 1, cr do
									local ln = b6("Line", { Thickness = 1.6, Color = _cr(255, 200, 80), Visible = _F })
									if not ln then
										return
									end
									bS.BagRingLines[i] = ln
								end
								b8("M05_BagRing", {
									Destroy = function()
										for i = #bS.BagRingLines, 1, -1 do
											b7(bS.BagRingLines[i])
											bS.BagRingLines[i] = nil
										end
									end,
								})
							end
							local cs = _tn(bN("BotBagRange", 45)) or 45
							local ct = co.Position - _vn(0, 2.5, 0)
							local cu = (math.pi * 2) / cr
							local cv, cw = nil, _F
							local cx, cy = nil, _F
							for i = 1, cr do
								local a = (i - 1) * cu
								local wp = ct + _vn(math.cos(a) * cs, 0, math.sin(a) * cs)
								local cz, on = cn:WorldToViewportPoint(wp)
								local cA = _v2(cz.X, cz.Y)
								local cB = on and cz.Z > 0
								if i == 1 then
									cx, cy = cA, cB
								else
									local ln = bS.BagRingLines[i - 1]
									if ln then
										if cw and cB then
											ln.Visible = _T
											ln.From = cv
											ln.To = cA
										else
											ln.Visible = _F
										end
									end
								end
								cv, cw = cA, cB
							end
							local cz = bS.BagRingLines[cr]
							if cz then
								if cw and cy then
									cz.Visible = _T
									cz.From = cv
									cz.To = cx
								else
									cz.Visible = _F
								end
							end
						end
						local function cn(co, cq)
							if _ma(cq) < 0.5 then
								return
							end
							local cr = _tn(bN("DamageIndicatorRange", 200)) or 200
							local _, _, cs = b0()
							if cs and (co - cs.Position).Magnitude > cr then
								return
							end
							local ct = cq > 0
							local cu = ct and _sf("+%.0f", cq) or _sf("-%.0f", _ma(cq))
							local cv = ct and _cr(95, 255, 130) or _cr(255, 75, 75)
							local cw = b5() and b6(
								"Text",
								{ Text = cu, Size = 16, Center = _T, Outline = _T, Color = cv, Visible = _F }
							) or nil
							if not cw then
								return
							end
							local cx = {
								drawing = cw,
								worldPos = co + _vn((math.random() - 0.5) * 2, 2.8, (math.random() - 0.5) * 2),
								createdAt = bY(),
								life = 1.15,
							}
							_tin(bS.DamagePopups, cx)
						end
						local co = {}
						local function cq(cr)
							if not cr or co[cr] then
								return
							end
							local cs = cr:FindFirstChildOfClass("Humanoid")
							if not cs then
								return
							end
							co[cr] = _T
							local ct = cs.Health
							b3(
								cs.HealthChanged:Connect(function(cu)
									if S.Unloaded then
										return
									end
									local cv = cu - ct
									ct = cu
									if not bN("DamageIndicator", _F) then
										return
									end
									local cw = bC and bC:GetPlayerFromCharacter(cr) ~= nil
									if not cw and not bN("DamageIndicatorMobs", _F) then
										return
									end
									local cx = ce(cr)
									if cx then
										cn(cx, cv)
									end
								end),
								bS.DamageConns
							)
						end
						function bT.bindDamageWatchers()
							b4(bS.DamageConns)
							table.clear(co)
							if bC then
								for _, cr in _ip(bC:GetPlayers()) do
									if cr.Character then
										cq(cr.Character)
									end
									b3(
										cr.CharacterAdded:Connect(function(cs)
											if not S.Unloaded then
												_tkw(0.25)
												cq(cs)
											end
										end),
										bS.DamageConns
									)
								end
								b3(
									bC.PlayerAdded:Connect(function(cr)
										if S.Unloaded then
											return
										end
										b3(
											cr.CharacterAdded:Connect(function(cs)
												if not S.Unloaded then
													_tkw(0.25)
													cq(cs)
												end
											end),
											bS.DamageConns
										)
									end),
									bS.DamageConns
								)
							end
							if workspace then
								local cr = workspace:FindFirstChild("Live")
								if cr then
									for _, m in _ip(cr:GetChildren()) do
										cq(m)
									end
									b3(
										cr.ChildAdded:Connect(function(m)
											if not S.Unloaded then
												_tkw(0.15)
												cq(m)
											end
										end),
										bS.DamageConns
									)
								end
							end
						end
						function bT.stepDamagePopups(cr)
							if #bS.DamagePopups == 0 then
								return
							end
							local cs = bY()
							for i = #bS.DamagePopups, 1, -1 do
								local p = bS.DamagePopups[i]
								local ct = cs - p.createdAt
								if ct >= p.life then
									b7(p.drawing)
									_trm(bS.DamagePopups, i)
								else
									local cu = 1 - (ct / p.life)
									local cv = p.worldPos + _vn(0, ct * 3.2, 0)
									local cw, cx = cr:WorldToViewportPoint(cv)
									if cx and cw.Z > 0 and p.drawing then
										p.drawing.Position = _v2(cw.X, cw.Y)
										p.drawing.Transparency = _mc(cu, 0, 1)
										p.drawing.Visible = _T
									elseif p.drawing then
										p.drawing.Visible = _F
									end
								end
							end
						end
						function bU.stepHudOverlays()
							if not b5() then
								return
							end
							local cr = bZ()
							local vp = cr and cr.ViewportSize or _v2(1920, 1080)
							local cs = bS.HudDrawings
							if bN("ManaOverlay", _F) then
								if not cs.ManaText then
									cs.ManaText = b6(
										"Text",
										{ Size = 15, Center = _T, Outline = _T, Color = _cr(95, 200, 255), Visible = _F }
									)
									b8("M05_ManaOverlay", {
										Destroy = function()
											b7(cs.ManaText)
											cs.ManaText = nil
										end,
									})
								end
								local ct = b0()
								local cu = ct and ct:FindFirstChild("Mana")
								local cv = ct and ct:FindFirstChild("MaxMana")
								local cw = (cu and cu:IsA("ValueBase") and _tn(cu.Value)) or 0
								local cx = (cv and cv:IsA("ValueBase") and _tn(cv.Value)) or 100
								local cy = _mc((cw / _mx(cx, 1)) * 100, 0, 100)
								if cs.ManaText then
									local cz = bN("RainbowMana", _F) and _C3.fromHSV((bY() * 0.25) % 1, 0.9, 1)
										or ck(bN("ManaColorValue", _cr(0, 175, 255)))
									cs.ManaText.Color = cz
									cs.ManaText.Position = _v2(vp.X * 0.5, vp.Y - 125)
									cs.ManaText.Text = _sf("Mana: %.0f%% (%.0f/%.0f)", cy, cw, cx)
									cs.ManaText.Visible = _T
								end
							elseif cs.ManaText then
								cs.ManaText.Visible = _F
							end
							if bN("PlayerVampireAlert", _F) or bN("LeaderboardObserve", _F) then
								local ct = b0()
								local cu = nil
								if bC then
									for _, cv in _ip(bC:GetPlayers()) do
										if cv ~= bL then
											local c = b1(cv)
											if c and (c:FindFirstChild("Observing") or c:FindFirstChild("Observe")) then
												cu = bW.getDisplayName(cv)
												break
											end
										end
									end
								end
								if not cs.StatusText then
									cs.StatusText = b6(
										"Text",
										{ Size = 14, Center = _T, Outline = _T, Color = _cr(255, 165, 220), Visible = _F }
									)
									b8("M05_StatusOverlay", {
										Destroy = function()
											b7(cs.StatusText)
											cs.StatusText = nil
										end,
									})
								end
								local cv = {}
								if cu then
									_tin(cv, "Observing: " .. cu)
								end
								if ct and (ct:FindFirstChild("SunBurn") or ct:FindFirstChild("Vampirism")) then
									local cw = ct:FindFirstChild("SunBurn")
									if cw then
										_tin(cv, "SUN BURN ACTIVE")
									end
								end
								if cs.StatusText then
									if #cv > 0 then
										cs.StatusText.Position = _v2(vp.X * 0.5, 42)
										cs.StatusText.Text = _tcc(cv, " | ")
										cs.StatusText.Visible = _T
									else
										cs.StatusText.Visible = _F
									end
								end
							elseif cs.StatusText then
								cs.StatusText.Visible = _F
							end
							if bN("VisualizePoints", _F) and type(bt.SavedWaypoints) == "table" and cr then
								cs.WaypointDrawings = cs.WaypointDrawings or {}
								local ct = {}
								for cu, cv in _pr(bt.SavedWaypoints) do
									if
										type(cv) == "table"
										and _tf(cv.cf) == "CFrame"
										and (cv.placeId == nil or cv.placeId == game.PlaceId)
									then
										ct[cu] = _T
										local cw = cs.WaypointDrawings[cu]
										if not cw then
											cw = b6(
												"Text",
												{ Size = 13, Center = _T, Outline = _T, Color = _cr(120, 235, 255), Visible = _F }
											)
											cs.WaypointDrawings[cu] = cw
										end
										if cw then
											local cx, on = cr:WorldToViewportPoint(cv.cf.Position)
											if on and cx.Z > 0 then
												local _, _, mr = b0()
												local d = mr and (cv.cf.Position - mr.Position).Magnitude or 0
												cw.Position = _v2(cx.X, cx.Y)
												cw.Text = _sf("[WP] %s (%.0fm)", _ts(cu), d)
												cw.Visible = _T
											else
												cw.Visible = _F
											end
										end
									end
								end
								for k, cu in _pr(cs.WaypointDrawings) do
									if not ct[k] then
										b7(cu)
										cs.WaypointDrawings[k] = nil
									end
								end
							elseif cs.WaypointDrawings then
								for k, ct in _pr(cs.WaypointDrawings) do
									b7(ct)
									cs.WaypointDrawings[k] = nil
								end
							end
						end
						function bU.stepAuraColors()
							local cr = bN("ChangeManaColor", _F)
							local cs = bN("ChangeVulnColor", _F)
							if not (cr or cs) then
								return
							end
							local ct = b0()
							if not ct then
								return
							end
							local cu = bY()
							local cv = bN("RainbowMana", _F) and _C3.fromHSV((cu * 0.25) % 1, 1, 1)
								or ck(bN("ManaColorValue", _cr(0, 175, 255)))
							local cw = bN("RainbowVulnere", _F) and _C3.fromHSV(((cu * 0.25) + 0.5) % 1, 1, 1)
								or ck(bN("VulnColorValue", _cr(255, 65, 95)))
							for _, d in _ip(ct:GetDescendants()) do
								local ln = _slw(d.Name)
								local cx = nil
								if cr and (ln:find("mana", 1, _T) or ln:find("aura", 1, _T)) then
									cx = cv
								elseif
									cs and (
										ln:find("vuln", 1, _T)
										or ln:find("curse", 1, _T)
										or ln:find("sigil", 1, _T)
									)
								then
									cx = cw
								end
								if cx then
									if d:IsA("BasePart") then
										d.Color = cx
									elseif d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
										d.Color = ColorSequence.new(cx)
									elseif d:IsA("Light") then
										d.Color = cx
									end
								end
							end
						end
					end
					do
						function bV.getTargetCandidates()
							local cn = {}
							if bC then
								for _, co in _ip(bC:GetPlayers()) do
									if co ~= bL then
										_tin(cn, co.Name)
									end
								end
							end
							table.sort(cn)
							return cn
						end
						function bV.setTarget(cn)
							local st = bS.Spectate
							st.targetName = cn
							local co = bZ()
							if not co then
								return
							end
							local cq = bN("SpectateEnabled", _F) or bN("LeaderboardObserve", _F)
							if not cn or cn == "" or cn == "--" or not cq then
								st.active = _F
								local _, cr = b0()
								if cr and co.CameraSubject ~= cr then
									_pc(function()
										co.CameraSubject = cr
									end)
								end
								return
							end
							local cr = nil
							if bC then
								local cs = _slw(_ts(cn))
								for _, p in _ip(bC:GetPlayers()) do
									if _slw(p.Name) == cs or _slw(p.DisplayName) == cs then
										cr = p
										break
									end
								end
							end
							local cs = cr and b1(cr)
							local ct = cs and cs:FindFirstChildOfClass("Humanoid")
							local cu = cs and cs:FindFirstChild("Head")
							if ct then
								st.active = _T
								_pc(function()
									co.CameraSubject = ct
								end)
							elseif cu then
								st.active = _T
								_pc(function()
									co.CameraSubject = cu
								end)
							else
								bO("Cannot spectate " .. _ts(cn) .. " (character not loaded)", 3)
							end
						end
						function bV.step()
							local st = bS.Spectate
							local cn = bY()
							if cn - (st.lastCheck or 0) < 0.25 then
								return
							end
							st.lastCheck = cn
							if bN("Freecam", _F) then
								return
							end
							local co = bZ()
							if not co then
								return
							end
							local cq = bN("SpectateEnabled", _F) or bN("LeaderboardObserve", _F)
							if not cq then
								if st.active then
									bV.setTarget(nil)
								end
								return
							end
							local cr = st.targetName or bN("SpectateTarget", "")
							if type(cr) == "string" and #cr > 0 and cr ~= "--" then
								local cs = bC and bC:FindFirstChild(cr)
								local ct = cs and b1(cs)
								local cu = ct and ct:FindFirstChildOfClass("Humanoid")
								if cu then
									if co.CameraSubject ~= cu then
										st.active = _T
										_pc(function()
											co.CameraSubject = cu
										end)
									end
								elseif st.active then
									bV.setTarget(nil)
								end
							end
						end
						function bU.restoreFreecam()
							local fc = bS.Freecam
							fc.active = _F
							local cn = bZ()
							if cn then
								if fc.cameraType ~= nil then
									_pc(function()
										cn.CameraType = fc.cameraType
									end)
								else
									_pc(function()
										cn.CameraType = Enum.CameraType.Custom
									end)
								end
								if fc.cameraCFrame ~= nil then
									_pc(function()
										cn.CFrame = fc.cameraCFrame
									end)
								end
								if fc.cameraFocus ~= nil then
									_pc(function()
										cn.Focus = fc.cameraFocus
									end)
								end
								local _, co = b0()
								if co and not bS.Spectate.active then
									_pc(function()
										cn.CameraSubject = co
									end)
								end
							end
							fc.cameraType = nil
							fc.cameraCFrame = nil
							fc.cameraFocus = nil
							if bG then
								if fc.mouseIconEnabled ~= nil then
									_pc(function()
										bG.MouseIconEnabled = fc.mouseIconEnabled
									end)
								end
								if fc.mouseBehavior ~= nil then
									_pc(function()
										bG.MouseBehavior = fc.mouseBehavior
									end)
								end
							end
							fc.mouseIconEnabled = nil
							fc.mouseBehavior = nil
							local _, _, co = b0()
							if co and fc.savedAnchored ~= nil then
								_pc(function()
									co.Anchored = fc.savedAnchored
								end)
							end
							fc.savedAnchored = nil
						end
						function bU.applyFreecam(cn)
							local fc = bS.Freecam
							if not cn then
								if fc.active then
									bU.restoreFreecam()
								end
								return
							end
							local co = bZ()
							if not co then
								return
							end
							if not fc.active then
								fc.cameraType = co.CameraType
								fc.cameraCFrame = co.CFrame
								fc.cameraFocus = co.Focus
								if bG then
									fc.mouseIconEnabled = bG.MouseIconEnabled
									fc.mouseBehavior = bG.MouseBehavior
								end
								local rx, ry = co.CFrame:ToOrientation()
								fc.pitch = rx
								fc.yaw = ry
								fc.currentCF = co.CFrame
								local _, _, cq = b0()
								if cq and not bN("FreecamMoveCharacter", _F) then
									fc.savedAnchored = cq.Anchored
									cq.Anchored = _T
								end
								fc.active = _T
								co.CameraType = Enum.CameraType.Scriptable
							end
						end
						function bU.stepFreecam(dt)
							local cn = bN("Freecam", _F)
							local fc = bS.Freecam
							if not cn then
								if fc.active then
									bU.restoreFreecam()
								end
								return
							end
							if type(bB.clearConnection) == "function" and bu.Freecam then
								bB.clearConnection("Freecam")
							end
							if not fc.active then
								bU.applyFreecam(_T)
								return
							end
							local co = bZ()
							if not co then
								return
							end
							co.CameraType = Enum.CameraType.Scriptable
							local _, _, cq = b0()
							if cq then
								if bN("FreecamMoveCharacter", _F) then
									if fc.savedAnchored ~= nil then
										cq.Anchored = fc.savedAnchored
										fc.savedAnchored = nil
									end
								elseif fc.savedAnchored == nil then
									fc.savedAnchored = cq.Anchored
									cq.Anchored = _T
								end
							end
							if bG and not b2() then
								if bG:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									bG.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
									local cr = bG:GetMouseDelta()
									fc.yaw = fc.yaw - cr.X * 0.004
									fc.pitch = _mc(fc.pitch - cr.Y * 0.004, -1.48, 1.48)
								else
									bG.MouseBehavior = Enum.MouseBehavior.Default
								end
								local cr = (bG:IsKeyDown(Enum.KeyCode.W) and 1 or 0)
									- (bG:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
								local cs = (bG:IsKeyDown(Enum.KeyCode.D) and 1 or 0)
									- (bG:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
								local ct = (
									(bG:IsKeyDown(Enum.KeyCode.E) or bG:IsKeyDown(Enum.KeyCode.Space)) and 1 or 0
								)
									- (
										(bG:IsKeyDown(Enum.KeyCode.Q) or bG:IsKeyDown(Enum.KeyCode.LeftControl))
											and 1
										or 0
									)
								local cu = (_tn(bN("FreecamSpeed", 60)) or 60) * (fc.navSpeed or 1)
								if bG:IsKeyDown(Enum.KeyCode.LeftShift) then
									cu = cu * 2.5
								end
								local cv = _CF.fromOrientation(fc.pitch, fc.yaw, 0)
								local cw = (cv.LookVector * cr + cv.RightVector * cs + _vn(0, ct, 0))
									* cu
									* (dt or 0.016)
								local cx = (fc.currentCF and fc.currentCF.Position or co.CFrame.Position) + cw
								fc.currentCF = _cf(cx) * cv
								co.CFrame = fc.currentCF
								co.Focus = fc.currentCF
							elseif fc.currentCF then
								co.CFrame = fc.currentCF
								co.Focus = fc.currentCF
							end
						end
						function bU.applyCameraUnlock(cn)
							if not bL then
								return
							end
							if cn then
								if bS.SavedCamera.maxZoom == nil then
									bS.SavedCamera.maxZoom = bL.CameraMaxZoomDistance
								end
								bL.CameraMaxZoomDistance = 10000
							elseif bS.SavedCamera.maxZoom ~= nil then
								bL.CameraMaxZoomDistance = bS.SavedCamera.maxZoom
								bS.SavedCamera.maxZoom = nil
							end
						end
						function bU.applyNoCameraClip(cn)
							if not bL or not Enum or not Enum.DevCameraOcclusionMode then
								return
							end
							if cn then
								if bS.SavedCamera.occlusion == nil then
									bS.SavedCamera.occlusion = bL.DevCameraOcclusionMode
								end
								bL.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
							elseif bS.SavedCamera.occlusion ~= nil then
								bL.DevCameraOcclusionMode = bS.SavedCamera.occlusion
								bS.SavedCamera.occlusion = nil
							end
						end
						function bU.applyFOV(cn, co)
							local cq = bZ()
							if not cq then
								return
							end
							if cn then
								if bS.SavedCamera.fov == nil then
									bS.SavedCamera.fov = cq.FieldOfView
								end
								cq.FieldOfView = _mc(_tn(co) or 70, 20, 120)
							elseif bS.SavedCamera.fov ~= nil then
								cq.FieldOfView = bS.SavedCamera.fov
								bS.SavedCamera.fov = nil
							end
						end
					end
					do
						local function cn()
							if not bF or bS.SavedLighting then
								return
							end
							bS.SavedLighting = {
								Brightness = bF.Brightness,
								ClockTime = bF.ClockTime,
								FogEnd = bF.FogEnd,
								FogStart = bF.FogStart,
								FogColor = bF.FogColor,
								GlobalShadows = bF.GlobalShadows,
								Ambient = bF.Ambient,
								OutdoorAmbient = bF.OutdoorAmbient,
								ExposureCompensation = bF.ExposureCompensation,
							}
							bt.OrigLighting = bt.OrigLighting or bS.SavedLighting
						end
						function bU.syncLighting()
							if not bF then
								return
							end
							cn()
							local co = bS.SavedLighting
							if not co then
								return
							end
							if bN("Fullbright", _F) then
								bF.Brightness = _tn(bN("BrightnessLevel", 2)) or 2
								bF.GlobalShadows = _F
								bF.Ambient = _cr(220, 220, 220)
								bF.OutdoorAmbient = _cr(220, 220, 220)
							else
								bF.Brightness = co.Brightness
								bF.Ambient = co.Ambient
								bF.OutdoorAmbient = co.OutdoorAmbient
								if bN("NoShadows", _F) then
									bF.GlobalShadows = _F
								else
									bF.GlobalShadows = co.GlobalShadows
								end
							end
							if bN("NoFog", _F) then
								bF.FogEnd = 1000000
								bF.FogStart = 999999
								for _, cq in _ip(bF:GetChildren()) do
									if cq:IsA("Atmosphere") then
										if bS.SavedAtmosphere[cq] == nil then
											bS.SavedAtmosphere[cq] = cq.Density
										end
										cq.Density = 0
									end
								end
							else
								bF.FogEnd = co.FogEnd
								bF.FogStart = co.FogStart
								for cq, cr in _pr(bS.SavedAtmosphere) do
									if cq and cq.Parent then
										cq.Density = cr
									end
									bS.SavedAtmosphere[cq] = nil
								end
							end
							if bN("ChangeTime", _F) then
								bF.ClockTime = _mc(_tn(bN("ClockTimeValue", 12)) or 12, 0, 24)
							else
								bF.ClockTime = co.ClockTime
							end
							local cq = bN("NoBlur", _F)
							local cr = bN("NoBlindness", _F)
							local cs = bN("NoTint", _F)
							for _, ct in _ip(bF:GetChildren()) do
								if ct:IsA("BlurEffect") and cq then
									if bS.SavedEffects[ct] == nil then
										bS.SavedEffects[ct] = ct.Enabled
									end
									ct.Enabled = _F
								elseif ct:IsA("ColorCorrectionEffect") and (cr or cs) then
									if bS.SavedEffects[ct] == nil then
										bS.SavedEffects[ct] = ct.Enabled
									end
									ct.Enabled = _F
								elseif bS.SavedEffects[ct] ~= nil then
									local cu = (ct:IsA("BlurEffect") and cq)
										or (ct:IsA("ColorCorrectionEffect") and (cr or cs))
									if not cu then
										ct.Enabled = bS.SavedEffects[ct]
										bS.SavedEffects[ct] = nil
									end
								end
							end
						end
						local function co(cq)
							if not cq then
								return _F, _F
							end
							local ln = _slw(cq.Name or "")
							local cr = ln:find("snow", 1, _T) ~= nil
								or ln:find("blizzard", 1, _T) ~= nil
								or ln:find("frost", 1, _T) ~= nil
							local cs = cr
								or ln:find("rain", 1, _T) ~= nil
								or ln:find("weather", 1, _T) ~= nil
								or ln:find("ash", 1, _T) ~= nil
								or ln:find("storm", 1, _T) ~= nil
								or ln:find("mist", 1, _T) ~= nil
							return cr, cs
						end
						function bU.applyWeatherAndSnow()
							local cq = bN("DisableSnow", _F)
							local cr = bN("NoWeather", _F)
							if not cq and not cr then
								for cs, ct in _pr(bS.SavedWeather) do
									if cs and cs.Parent then
										_pc(function()
											if cs:IsA("Sound") then
												cs.Volume = ct
											else
												cs.Enabled = ct
											end
										end)
									end
									bS.SavedWeather[cs] = nil
								end
								return
							end
							local cs = {}
							if workspace then
								_tin(cs, workspace)
							end
							if bL then
								local ct = bL:FindFirstChildOfClass("PlayerGui")
								if ct then
									_tin(cs, ct)
								end
							end
							for _, ct in _ip(cs) do
								for _, d in _ip(ct:GetDescendants()) do
									if
										d:IsA("ParticleEmitter")
										or d:IsA("Beam")
										or d:IsA("Trail")
										or d:IsA("Sound")
									then
										local cu, cv = co(d)
										if (cq and cu) or (cr and cv) then
											if bS.SavedWeather[d] == nil then
												bS.SavedWeather[d] = d:IsA("Sound") and d.Volume or d.Enabled
											end
											if d:IsA("Sound") then
												d.Volume = 0
											else
												d.Enabled = _F
											end
										end
									end
								end
							end
						end
						function bU.applyNoTextures(cq)
							if not workspace then
								return
							end
							if not cq then
								for cr, cs in _pr(bS.SavedTextures) do
									if cr and cr.Parent then
										_pc(function()
											if cr:IsA("BasePart") then
												cr.Material = cs
											elseif cr:IsA("Decal") or cr:IsA("Texture") then
												cr.Transparency = cs
											elseif cr:IsA("SurfaceAppearance") then
												cr.Parent = cs
											end
										end)
									end
									bS.SavedTextures[cr] = nil
								end
								return
							end
							local cr = workspace:FindFirstChild("Map") or workspace
							for _, d in _ip(cr:GetDescendants()) do
								if d:IsA("BasePart") then
									if bS.SavedTextures[d] == nil then
										bS.SavedTextures[d] = d.Material
									end
									d.Material = Enum.Material.SmoothPlastic
								elseif d:IsA("Decal") or d:IsA("Texture") then
									if bS.SavedTextures[d] == nil then
										bS.SavedTextures[d] = d.Transparency
									end
									d.Transparency = 1
								end
							end
						end
						function bU.applyLowQuality(cq)
							_pc(function()
								local cr = settings().Rendering
								if cq then
									if bS.SavedQuality == nil then
										bS.SavedQuality = cr.QualityLevel
									end
									cr.QualityLevel = Enum.QualityLevel.Level01
								elseif bS.SavedQuality ~= nil then
									cr.QualityLevel = bS.SavedQuality
									bS.SavedQuality = nil
								end
							end)
						end
						function bU.applyPerformance()
							if bE and type(bE.Set3dRenderingEnabled) == "function" then
								_pc(function()
									bE:Set3dRenderingEnabled(not bN("DisableGPURendering", _F))
								end)
							end
							if type(setfpscap) == "function" then
								if bN("BotCustomFPS", _F) then
									local cq = _mc(_tn(bN("BotFPS", 30)) or 30, 5, 240)
									_pc(setfpscap, cq)
								else
									_pc(setfpscap, 0)
								end
							end
						end
					end
					do
						local function cn()
							if not bL then
								return nil, nil
							end
							local co = bL:FindFirstChildOfClass("PlayerGui")
							if not co then
								return nil, nil
							end
							for _, ch in _ip(co:GetChildren()) do
								if ch.Name == "LeaderboardGui" and ch ~= (br and br.Holder) then
									return ch, co
								end
							end
							return nil, co
						end
						local function co()
							if not bL then
								return nil
							end
							local cq = bL:FindFirstChildOfClass("PlayerGui")
							local cr = cq and cq:FindFirstChild("StatGui")
							if not cr then
								return nil
							end
							local cs = cr:FindFirstChild("Container")
							local ct = (cs and cs:FindFirstChild("CharacterName"))
								or cr:FindFirstChild("CharacterName", _T)
							return ct
						end
						function bW.applyHideOverheadName(cq)
							local cr, cs = b0()
							if not cs then
								return
							end
							if cq then
								if bS.Cosmetic.origDisplayType == nil then
									bS.Cosmetic.origDisplayType = cs.DisplayDistanceType
								end
								cs.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
							elseif bS.Cosmetic.origDisplayType ~= nil then
								cs.DisplayDistanceType = bS.Cosmetic.origDisplayType
								bS.Cosmetic.origDisplayType = nil
							end
						end
						function bW.syncAll()
							local cq = bN("StreamerMode", _F)
							local cr = bN("StreamerScramble", _F)
							local cs = bN("BetterLeaderboard", _F)
							local ct = bN("LeaderboardObserve", _F)
							local cu = bN("SpoofDays", _F)
							local cv = _mf(_tn(bN("CustomDays", 0)) or 0)
							local cw = bN("HideOverheadName", _F) or cq
							bW.applyHideOverheadName(cw)
							local cx = co()
							if cx and cx:IsA("TextLabel") then
								if cq then
									if bS.OrigNameSet[cx] == nil then
										bS.OrigNameSet[cx] = cx.Text
									end
									local cy = bW.getDisplayName(bL)
									cx.Text = cy
									local sh = cx:FindFirstChild("Shadow")
									if sh and sh:IsA("TextLabel") then
										if bS.OrigNameSet[sh] == nil then
											bS.OrigNameSet[sh] = sh.Text
										end
										sh.Text = cy
									end
								elseif bS.OrigNameSet[cx] ~= nil then
									cx.Text = bS.OrigNameSet[cx]
									bS.OrigNameSet[cx] = nil
									local sh = cx:FindFirstChild("Shadow")
									if sh and sh:IsA("TextLabel") and bS.OrigNameSet[sh] ~= nil then
										sh.Text = bS.OrigNameSet[sh]
										bS.OrigNameSet[sh] = nil
									end
								end
							end
							if bL then
								local cy = bL:FindFirstChildOfClass("PlayerGui")
								local cz = cy and cy:FindFirstChild("StatGui")
								local cA = cz
									and (cz:FindFirstChild("Days", _T) or cz:FindFirstChild("DaysSurvived", _T))
								if cA and cA:IsA("TextLabel") then
									if cu then
										if bS.OrigNameSet[cA] == nil then
											bS.OrigNameSet[cA] = cA.Text
										end
										cA.Text = "Day " .. _ts(cv)
									elseif bS.OrigNameSet[cA] ~= nil then
										cA.Text = bS.OrigNameSet[cA]
										bS.OrigNameSet[cA] = nil
									end
								end
							end
							if bC then
								for _, cy in _ip(bC:GetPlayers()) do
									local cz = cy.Character
									if cz and cz.Parent then
										if cq or cr then
											if bS.OrigCharNames[cz] == nil then
												bS.OrigCharNames[cz] = cz.Name
											end
											local cA = bW.getDisplayName(cy)
											if cz.Name ~= cA then
												_pc(function()
													cz.Name = cA
												end)
											end
										elseif bS.OrigCharNames[cz] ~= nil then
											local cA = bS.OrigCharNames[cz]
											bS.OrigCharNames[cz] = nil
											_pc(function()
												cz.Name = cA
											end)
										end
									end
								end
							end
							local cy = cn()
							if cy then
								for _, cz in _ip(cy:GetDescendants()) do
									if cz:IsA("TextLabel") or cz:IsA("TextButton") then
										if (cq or cr) and bC then
											local cA = cz.Text
											for _, cB in _ip(bC:GetPlayers()) do
												if cA == cB.Name or cA:find(cB.Name, 1, _T) then
													if bS.OrigNameSet[cz] == nil then
														bS.OrigNameSet[cz] = cA
													end
													cz.Text = cA:gsub(cB.Name, bW.getDisplayName(cB))
													break
												end
											end
										elseif bS.OrigNameSet[cz] ~= nil then
											cz.Text = bS.OrigNameSet[cz]
											bS.OrigNameSet[cz] = nil
										end
									end
									if cz.Name == "Prestige" and cz:IsA("GuiObject") then
										if cq then
											cz.Visible = _F
										elseif cs then
											cz.Visible = _T
										end
									end
									if
										ct
										and (cz:IsA("TextButton") or cz:IsA("Frame"))
										and cz.Parent
										and cz.Parent.Name == "ScrollingFrame"
									then
										if not bS.LeaderboardConns[cz] then
											bS.LeaderboardConns[cz] = _T
											if cz:IsA("GuiButton") then
												b3(
													cz.MouseButton1Click:Connect(function()
														if not bN("LeaderboardObserve", _F) then
															return
														end
														local cA = cz:GetAttribute("PlayerName") or cz.Name
														local cB = cz:FindFirstChildWhichIsA("TextLabel")
														local cC = (bC and bC:FindFirstChild(cA))
															or (cB and bC and bC:FindFirstChild(cB.Text))
														if cC then
															bt.SpectateEnabled = _T
															if br and br.Options and br.Options.SpectateEnabled then
																br.Options.SpectateEnabled:SetValue(_T)
															end
															if br and br.Options and br.Options.SpectateTarget then
																br.Options.SpectateTarget:SetValue(cC.Name)
															end
															bV.setTarget(cC.Name)
														end
													end),
													bS.Conns
												)
											end
										end
									end
								end
							end
						end
						function bW.readServerInfo()
							if not bL then
								return "", ""
							end
							local cq = bL:FindFirstChildOfClass("PlayerGui")
							local cr = cq and cq:FindFirstChild("ServerStatsGui")
							local cs = cr and cr:FindFirstChild("Stats", _T)
							if not cs then
								return "", ""
							end
							local ct = cs:FindFirstChild("ServerName")
							local cu = cs:FindFirstChild("ServerRegion")
							local cv = (ct and ct:IsA("TextLabel") and (ct.Text:match("Server Name: (.+)") or ct.Text))
								or ""
							local cw = (
								cu
								and cu:IsA("TextLabel")
								and (cu.Text:match("Server Region: (.+)") or cu.Text)
							) or ""
							return cv, cw
						end
					end
					do
						local function cn(co)
							if not co then
								return nil
							end
							for _, cq in _ip({ "Head", "FaceHolder" }) do
								local cr = co:FindFirstChild(cq)
								if cr then
									local cs = cr:FindFirstChild("RLFace")
									if cs and cs:IsA("Decal") then
										return cs
									end
								end
							end
							return nil
						end
						local function co(cq)
							if not cq then
								return nil
							end
							return cq:FindFirstChildOfClass("SpecialMesh") or cq:FindFirstChildWhichIsA("DataModelMesh")
						end
						local function cq(cr)
							local cs = {}
							if not cr then
								return cs
							end
							for _, d in _ip(cr:GetDescendants()) do
								if d.Name == "EnchantEffect" and d:IsA("ParticleEmitter") then
									_tin(cs, d)
								end
							end
							return cs
						end
						local function cr(cs)
							local ct = _tn(cs)
							if not ct or not bR then
								return nil
							end
							local ok, cu = _pc(bR.LoadAsset, bR, ct)
							if ok and cu then
								return cu
							end
							return nil
						end
						function bX.applyHideCharacter(cs)
							local ct = b0()
							if not ct then
								return
							end
							local cu = bS.Cosmetic
							if not cs then
								for _, cv in _ip(ct:GetDescendants()) do
									if cv:IsA("BasePart") or cv:IsA("Decal") then
										local cw = cv:GetAttribute("_KH_OrigTrans")
										if cw ~= nil then
											cv.Transparency = cw
											cv:SetAttribute("_KH_OrigTrans", nil)
										end
									end
								end
								return
							end
							for _, cv in _ip(ct:GetDescendants()) do
								if cv:IsA("BasePart") or cv:IsA("Decal") then
									if cv:GetAttribute("_KH_OrigTrans") == nil then
										cv:SetAttribute("_KH_OrigTrans", cv.Transparency)
									end
									cv.Transparency = 1
									cu.hidden[cv.Name] = cu.hidden[cv.Name] or cv:GetAttribute("_KH_OrigTrans")
								end
							end
						end
						function bX.setCharacterSpin(cs)
							bS.Cosmetic.spinActive = cs == _T
							if not cs then
								return
							end
							if bS.Cosmetic._spinLoopRunning then
								return
							end
							bS.Cosmetic._spinLoopRunning = _T
							_tks(function()
								while bS.Cosmetic.spinActive and not S.Unloaded do
									local _, _, ct = b0()
									if ct then
										ct.CFrame = ct.CFrame * _ca(0, 0.6981317007977318, 0)
									end
									if bE then
										bE.Heartbeat:Wait()
									else
										_tkw(0.016)
									end
								end
								bS.Cosmetic._spinLoopRunning = _F
							end)
						end
						function bX.applyClothingAndFace()
							if not bN("CharCustomMaster", _F) then
								return
							end
							local cs = b0()
							if not cs then
								return
							end
							local ct = cj(_ts(bN("CharShirt", "")))
							if ct then
								local cu = cs:FindFirstChildOfClass("Shirt") or _iw("Shirt", cs)
								if cu then
									if bS.Cosmetic.stash.shirt == nil then
										bS.Cosmetic.stash.shirt = cu.ShirtTemplate
									end
									cu.ShirtTemplate = "rbxassetid://" .. ct
								end
							end
							local cu = cj(_ts(bN("CharPants", "")))
							if cu then
								local cv = cs:FindFirstChildOfClass("Pants") or _iw("Pants", cs)
								if cv then
									if bS.Cosmetic.stash.pants == nil then
										bS.Cosmetic.stash.pants = cv.PantsTemplate
									end
									cv.PantsTemplate = "rbxassetid://" .. cu
								end
							end
							local cv = ck(bN("ClothingDye", _cr(195, 33, 72)))
							if bN("ApplyClothingDye", _F) then
								local cw = cs:FindFirstChildOfClass("Shirt")
								local cx = cs:FindFirstChildOfClass("Pants")
								if cw then
									if bS.Cosmetic.stash.shirtColor == nil then
										bS.Cosmetic.stash.shirtColor = cw.Color3
									end
									cw.Color3 = cv
								end
								if cx then
									if bS.Cosmetic.stash.pantsColor == nil then
										bS.Cosmetic.stash.pantsColor = cx.Color3
									end
									cx.Color3 = cv
								end
							end
							local cw = cn(cs)
							if cw then
								local cx = cj(_ts(bN("RLFaceId", "")))
								if cx then
									if bS.Cosmetic.stash.faceTex == nil then
										bS.Cosmetic.stash.faceTex = cw.Texture
									end
									cw.Texture = "rbxassetid://" .. cx
								end
								if bN("ApplyFaceColor", _F) then
									if bS.Cosmetic.stash.faceCol == nil then
										bS.Cosmetic.stash.faceCol = cw.Color3
									end
									cw.Color3 = ck(bN("RLFaceColor", _cr(255, 255, 255)))
								end
							end
							if bN("ApplySkinTone", _F) then
								local bc = cs:FindFirstChildOfClass("BodyColors")
								local cx = ck(bN("SkinToneColor", _cr(255, 224, 189)))
								if bc then
									if bS.Cosmetic.stash.skinHead == nil then
										bS.Cosmetic.stash.skinHead = bc.HeadColor3
										bS.Cosmetic.stash.skinTorso = bc.TorsoColor3
										bS.Cosmetic.stash.skinLA = bc.LeftArmColor3
										bS.Cosmetic.stash.skinRA = bc.RightArmColor3
										bS.Cosmetic.stash.skinLL = bc.LeftLegColor3
										bS.Cosmetic.stash.skinRL = bc.RightLegColor3
									end
									bc.HeadColor3 = cx
									bc.TorsoColor3 = cx
									bc.LeftArmColor3 = cx
									bc.RightArmColor3 = cx
									bc.LeftLegColor3 = cx
									bc.RightLegColor3 = cx
								end
							end
							local cx = cs:FindFirstChild("HeadScale")
							if cx and cx:IsA("NumberValue") then
								cx.Value = _tn(bN("BundleHeadSize", 1)) or 1
							end
							local cy = cs:FindFirstChild("Head")
							if cy and cy:IsA("BasePart") then
								local cz = co(cy)
								if cz and cz:IsA("SpecialMesh") then
									if bS.Cosmetic.stash.headMeshScale == nil then
										bS.Cosmetic.stash.headMeshScale = cz.Scale
										bS.Cosmetic.stash.headMeshOffset = cz.Offset
									end
									local hs = _tn(bN("BundleHeadSize", 1)) or 1
									local hy = _tn(bN("BundleHeadY", 0)) or 0
									local hz = _tn(bN("BundleHeadZ", 0)) or 0
									cz.Scale = bS.Cosmetic.stash.headMeshScale * hs
									cz.Offset = _vn(0, hy, hz)
								end
							end
							if bN("HideSigilHelmet", _F) then
								for _, cz in _ip(cs:GetChildren()) do
									local ln = _slw(cz.Name)
									if
										(cz:IsA("Accessory") or cz:IsA("Model") or cz:IsA("BasePart"))
										and (
											ln:find("helm", 1, _T)
											or ln:find("sigil", 1, _T)
											or ln:find("knight", 1, _T)
										)
									then
										for _, p in _ip(cz:IsA("BasePart") and { cz } or cz:GetDescendants()) do
											if p:IsA("BasePart") or p:IsA("Decal") then
												if bS.Cosmetic.helm[p] == nil then
													bS.Cosmetic.helm[p] = p.Transparency
												end
												p.Transparency = 1
											end
										end
									end
								end
							else
								for p, cz in _pr(bS.Cosmetic.helm) do
									if p and p.Parent then
										p.Transparency = cz
									end
									bS.Cosmetic.helm[p] = nil
								end
							end
						end
						function bX.clearMorphAccessories()
							for i = #bS.Cosmetic.acc, 1, -1 do
								local a = bS.Cosmetic.acc[i]
								bS.Cosmetic.acc[i] = nil
								if a and a.Parent then
									_pc(a.Destroy, a)
								end
							end
							for i = #bS.Cosmetic.morphs, 1, -1 do
								local m = bS.Cosmetic.morphs[i]
								bS.Cosmetic.morphs[i] = nil
								if m and m.Parent then
									_pc(m.Destroy, m)
								end
							end
						end
						function bX.applyBundleOrCustomBody()
							if not bN("CharCustomMaster", _F) then
								return
							end
							local cs = b0()
							if not cs then
								return
							end
							bX.clearMorphAccessories()
							local ct = _ts(bN("CharBundle", ""))
							local cu = _ts(bN("CharCustomBody", ""))
							local cv = _ts(bN("CharCustomHead", ""))
							local function cw(cx, cy)
								local id = cj(cx)
								if not id then
									return 0
								end
								local cz = cr(id)
								if not cz then
									return 0
								end
								local cA = 0
								for _, cB in _ip(cz:GetDescendants()) do
									if cB:IsA("Accessory") then
										local cC = cB:Clone()
										cC.Name = "_KH_MorphAcc_" .. cy .. "_" .. cC.Name
										local cD = cs:FindFirstChildOfClass("Humanoid")
										if cD then
											_pc(cD.AddAccessory, cD, cC)
										else
											cC.Parent = cs
										end
										_tin(bS.Cosmetic.acc, cC)
										cA += 1
									elseif cB:IsA("Shirt") then
										local sh = cs:FindFirstChildOfClass("Shirt") or _iw("Shirt", cs)
										sh.ShirtTemplate = cB.ShirtTemplate
										cA += 1
									elseif cB:IsA("Pants") then
										local pn = cs:FindFirstChildOfClass("Pants") or _iw("Pants", cs)
										pn.PantsTemplate = cB.PantsTemplate
										cA += 1
									elseif cB:IsA("CharacterMesh") then
										local cm = cB:Clone()
										cm.Parent = cs
										_tin(bS.Cosmetic.morphs, cm)
										cA += 1
									end
								end
								_pc(cz.Destroy, cz)
								return cA
							end
							local cx = 0
							if #ct > 0 then
								cx += cw(ct, "Bundle")
							end
							if #cu > 0 then
								cx += cw(cu, "Body")
							end
							if #cv > 0 then
								cx += cw(cv, "Head")
							end
							bX.applyClothingAndFace()
							if cx > 0 then
								bO(_sf("Applied %d cosmetic asset element(s)", cx), 3)
							end
						end
						function bX.resetFit()
							local cs = {
								BundleHeadSize = 1,
								BundleHeadY = 0,
								BundleHeadZ = 0,
								SkinX = 0,
								SkinY = 0,
								SkinZ = 0,
								SkinRotX = 0,
								SkinRotY = 0,
								SkinRotZ = 0,
								SkinScale = 1,
								SkinLength = 1,
							}
							for ct, cu in _pr(cs) do
								bt[ct] = cu
								if
									br
									and br.Options
									and br.Options[ct]
									and type(br.Options[ct].SetValue) == "function"
								then
									_pc(br.Options[ct].SetValue, br.Options[ct], cu)
								end
							end
							bX.clearMorphAccessories()
							bX.clearWeaponSkin()
							bX.restoreCharacterCosmetics()
							bO("Character & weapon fit reset", 3)
						end
						function bX.clearWeaponSkin()
							for i = #bS.Cosmetic.skinParts, 1, -1 do
								local p = bS.Cosmetic.skinParts[i]
								bS.Cosmetic.skinParts[i] = nil
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
							for cs, ct in _pr(bS.Cosmetic.skinHidden) do
								if cs and cs.Parent then
									_pc(function()
										cs.Transparency = ct
									end)
								end
								bS.Cosmetic.skinHidden[cs] = nil
							end
							for em, cs in _pr(bS.Cosmetic.disabledEnchants) do
								if em and em.Parent then
									_pc(function()
										em.Enabled = cs
									end)
								end
								bS.Cosmetic.disabledEnchants[em] = nil
							end
						end
						local function cs()
							local x = _tn(bN("SkinX", 0)) or 0
							local y = _tn(bN("SkinY", 0)) or 0
							local z = _tn(bN("SkinZ", 0)) or 0
							local rx = _mr(_tn(bN("SkinRotX", 0)) or 0)
							local ry = _mr(_tn(bN("SkinRotY", 0)) or 0)
							local rz = _mr(_tn(bN("SkinRotZ", 0)) or 0)
							return _cf(x, y, z) * _ca(rx, ry, rz)
						end
						function bX.applyWeaponSkin()
							bX.clearWeaponSkin()
							local ct = b0()
							if not ct then
								return
							end
							local cu = cj(_ts(bN("SkinAsset", "")))
							if not cu then
								return
							end
							local cv = _slw(_ts(bN("SkinWeapon", "Sword")))
							local cw = ct:FindFirstChildOfClass("Tool")
							if not cw and bL then
								local bp = bL:FindFirstChildOfClass("Backpack")
								if bp then
									for _, t in _ip(bp:GetChildren()) do
										if t:IsA("Tool") and _slw(t.Name):find(cv, 1, _T) then
											cw = t
											break
										end
									end
								end
							end
							if not cw then
								return
							end
							local cx = cw:FindFirstChild("Handle") or cw:FindFirstChildWhichIsA("BasePart")
							if not cx then
								return
							end
							local cy = cr(cu)
							if not cy then
								return
							end
							local cz = cy:FindFirstChildOfClass("Tool") or cy:FindFirstChildOfClass("Model") or cy
							local cA = cz:FindFirstChild("Handle") or cz:FindFirstChildWhichIsA("BasePart", _T)
							if not cA then
								_pc(cy.Destroy, cy)
								return
							end
							for _, p in _ip(cw:GetDescendants()) do
								if p:IsA("BasePart") or p:IsA("Decal") then
									if bS.Cosmetic.skinHidden[p] == nil then
										bS.Cosmetic.skinHidden[p] = p.Transparency
									end
									p.Transparency = 1
								end
							end
							local cB = _tn(bN("SkinScale", 1)) or 1
							local cC = _tn(bN("SkinLength", 1)) or 1
							local cD = ck(bN("SkinColor", _cr(255, 255, 255)))
							local cE = cs()
							local cF = {}
							for _, cG in _ip(cz:GetDescendants()) do
								if cG:IsA("BasePart") then
									local cp = cG:Clone()
									cp.Name = "_KH_WeaponSkin_" .. cp.Name
									cp.Anchored = _F
									cp.CanCollide = _F
									cp.Massless = _T
									cp.Color = cD
									cp.Size = _vn(cp.Size.X * cB, cp.Size.Y * cB * cC, cp.Size.Z * cB)
									cp.CFrame = cx.CFrame * cE
									cp.Parent = cw
									local cH = _iw("WeldConstraint")
									cH.Part0 = cx
									cH.Part1 = cp
									cH.Parent = cp
									_tin(bS.Cosmetic.skinParts, cp)
									_tin(cF, cp)
								end
							end
							local cG = bN("SkinRemoveEnchant", _F)
							local cH = cq(cw)
							local cI = 0
							local cJ = cF[1]
							for _, em in _ip(cH) do
								if em.Enabled then
									bS.Cosmetic.disabledEnchants[em] = _T
									em.Enabled = _F
									if not cG and cJ then
										local cK = em:Clone()
										cK.Enabled = _T
										cK.Parent = cJ
										_tin(bS.Cosmetic.skinParts, cK)
										cI += 1
									end
								end
							end
							_pc(cy.Destroy, cy)
							if cG then
								bO("Applied weapon skin (enchant stripped)", 3)
							else
								bO(_sf("Applied weapon skin (%d enchant emitter(s) moved)", cI), 3)
							end
						end
						function bX.restoreCharacterCosmetics()
							bX.applyHideCharacter(_F)
							bX.setCharacterSpin(_F)
							bX.clearMorphAccessories()
							bX.clearWeaponSkin()
							local ct = b0()
							if not ct then
								return
							end
							local st = bS.Cosmetic.stash
							local cu = ct:FindFirstChildOfClass("Shirt")
							if cu then
								if st.shirt ~= nil then
									cu.ShirtTemplate = st.shirt
								end
								if st.shirtColor ~= nil then
									cu.Color3 = st.shirtColor
								end
							end
							local cv = ct:FindFirstChildOfClass("Pants")
							if cv then
								if st.pants ~= nil then
									cv.PantsTemplate = st.pants
								end
								if st.pantsColor ~= nil then
									cv.Color3 = st.pantsColor
								end
							end
							local cw = cn(ct)
							if cw then
								if st.faceTex ~= nil then
									cw.Texture = st.faceTex
								end
								if st.faceCol ~= nil then
									cw.Color3 = st.faceCol
								end
							end
							local bc = ct:FindFirstChildOfClass("BodyColors")
							if bc and st.skinHead ~= nil then
								bc.HeadColor3 = st.skinHead
								bc.TorsoColor3 = st.skinTorso
								bc.LeftArmColor3 = st.skinLA
								bc.RightArmColor3 = st.skinRA
								bc.LeftLegColor3 = st.skinLL
								bc.RightLegColor3 = st.skinRL
							end
							local cx = ct:FindFirstChild("Head")
							local cy = cx and co(cx)
							if cy and cy:IsA("SpecialMesh") and st.headMeshScale ~= nil then
								cy.Scale = st.headMeshScale
								cy.Offset = st.headMeshOffset or _V3.zero
							end
							for p, cz in _pr(bS.Cosmetic.helm) do
								if p and p.Parent then
									p.Transparency = cz
								end
								bS.Cosmetic.helm[p] = nil
							end
							table.clear(bS.Cosmetic.stash)
						end
						function bX.stepPersistence()
							local ct = bY()
							if ct - (bS.Cosmetic.lastApply or 0) < 1.5 then
								return
							end
							bS.Cosmetic.lastApply = ct
							if bN("CharCustomMaster", _F) then
								bX.applyClothingAndFace()
							end
							if bN("HideCharacter", _F) then
								bX.applyHideCharacter(_T)
							end
							bW.syncAll()
						end
					end
					do
						local cn = (br and br.Options) or {}
						local function co(cq, fn)
							local cr = cn[cq]
							if type(cr) == "table" and type(cr.OnChanged) == "function" then
								cr:OnChanged(fn)
							end
						end
						local function cq(gb, cr, cs)
							if gb and cn[cr] == nil and type(gb.AddToggle) == "function" then
								return gb:AddToggle(cr, cs)
							end
							return cn[cr]
						end
						local function cr(gb, cs, ct)
							if gb and cn[cs] == nil and type(gb.AddSlider) == "function" then
								return gb:AddSlider(cs, ct)
							end
							return cn[cs]
						end
						local function cs(gb, ct, cu)
							if gb and cn[ct] == nil and type(gb.AddDropdown) == "function" then
								return gb:AddDropdown(ct, cu)
							end
							return cn[ct]
						end
						local function ct(gb, cu, cv)
							if gb and cn[cu] == nil and type(gb.AddInput) == "function" then
								return gb:AddInput(cu, cv)
							end
							return cn[cu]
						end
						local function cu(gb, cv, cw)
							if gb and cn[cv] == nil and type(gb.AddColorPicker) == "function" then
								return gb:AddColorPicker(cv, cw)
							end
							return cn[cv]
						end
						co("PlayerESP", function(v)
							bt.PlayerESP = v
							if type(bB.clearConnection) == "function" then
								bB.clearConnection("PlayerESP")
							end
							if type(bB.clearESPGroup) == "function" then
								bB.clearESPGroup("PLR_")
							end
						end)
						co("PlayerChams", function(v)
							bt.PlayerChams = v
						end)
						for _, cv in _ip({
							"TrinketEsp",
							"MonsterEsp",
							"ShriekerChams",
							"FallionEsp",
							"NpcEsp",
							"IngredientEsp",
							"ore_esp",
						}) do
							co(cv, function(v)
								bt[cv] = v
								if type(bB.clearConnection) == "function" then
									bB.clearConnection("WorldESP")
								end
								if type(bB.clearESPGroup) == "function" then
									bB.clearESPGroup("WLD_")
								end
							end)
						end
						co("Fullbright", function(v)
							bt.Fullbright = v
							bU.syncLighting()
						end)
						co("NoFog", function(v)
							bt.NoFog = v
							bU.syncLighting()
						end)
						co("NoBlur", function(v)
							bt.NoBlur = v
							bU.syncLighting()
						end)
						co("NoBlindness", function(v)
							bt.NoBlindness = v
							bU.syncLighting()
						end)
						co("DisableSnow", function(v)
							bt.DisableSnow = v
							bU.applyWeatherAndSnow()
						end)
						co("NoTextures", function(v)
							bt.NoTextures = v
							bU.applyNoTextures(v)
						end)
						co("DisableGPURendering", function(v)
							bt.DisableGPURendering = v
							bU.applyPerformance()
						end)
						co("BotCustomFPS", function(v)
							bt.BotCustomFPS = v
							bU.applyPerformance()
						end)
						co("BotFPS", function(v)
							bt.BotFPS = v
							bU.applyPerformance()
						end)
						co("Freecam", function(v)
							bt.Freecam = v
							bU.applyFreecam(v)
						end)
						co("StreamerMode", function(v)
							bt.StreamerMode = v
							bW.syncAll()
						end)
						co("StreamerName", function(v)
							bt.StreamerName = v
							bW.syncAll()
						end)
						co("StreamerScramble", function(v)
							bt.StreamerScramble = v
							bW.syncAll()
						end)
						co("BetterLeaderboard", function(v)
							bt.BetterLeaderboard = v
							bW.syncAll()
						end)
						co("SpoofDays", function(v)
							bt.SpoofDays = v
							bW.syncAll()
						end)
						co("CustomDays", function(v)
							bt.CustomDays = v
							bW.syncAll()
						end)
						co("CharCustomMaster", function(v)
							bt.CharCustomMaster = v
							if v then
								bX.applyClothingAndFace()
							else
								bX.restoreCharacterCosmetics()
							end
						end)
						co("HideSigilHelmet", function(v)
							bt.HideSigilHelmet = v
							bX.applyClothingAndFace()
						end)
						local cv = bs.Visuals
						if cv and type(cv.AddGroupbox) == "function" then
							local cw = cv:AddGroupbox("Player ESP Styling & Overlays", "sliders")
							cs(cw, "PlayerESPInfo", {
								Text = "Player Info Tags",
								Values = { "Class", "Race", "Days", "Mana", "Vampire", "Artifact", "Danger", "House" },
								Multi = _T,
								Default = bt.PlayerESPInfo or { Class = _T, Days = _T, Danger = _T },
								Callback = function(v)
									bt.PlayerESPInfo = v
								end,
							})
							cs(cw, "PlayerBoxStyle", {
								Text = "Box Style",
								Values = { "Full", "Corners" },
								Default = "Full",
								Callback = function(v)
									bt.PlayerBoxStyle = v
								end,
							})
							cr(cw, "ESPTextSize", {
								Text = "ESP Text Size",
								Min = 10,
								Max = 22,
								Default = 13,
								Rounding = 0,
								Callback = function(v)
									bt.ESPTextSize = v
								end,
							})
							cu(cw, "PlayerESPColor", {
								Text = "Player ESP Color",
								Default = bt.PlayerESPColor or _cr(0, 210, 255),
								Callback = function(c)
									bt.PlayerESPColor = c
								end,
							})
							cq(cw, "PlayerManaBar", {
								Text = "Player Mana Bars",
								Default = _F,
								Callback = function(v)
									bt.PlayerManaBar = v
								end,
							})
							cq(cw, "PlayerTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									bt.PlayerTracers = v
								end,
							})
							cq(cw, "PlayerHoverDetails", {
								Text = "Hover Player Card",
								Description = "Shows detailed player stats near cursor",
								Default = _F,
								Callback = function(v)
									bt.PlayerHoverDetails = v
								end,
							})
							cq(cw, "PlayerHealthview", {
								Text = "Nearby Healthview",
								Default = _F,
								Callback = function(v)
									bt.PlayerHealthview = v
								end,
							})
							cr(cw, "PlayerHealthviewRange", {
								Text = "Healthview Range",
								Min = 40,
								Max = 600,
								Default = 180,
								Rounding = 0,
								Suffix = " studs",
								Callback = function(v)
									bt.PlayerHealthviewRange = v
								end,
							})
							cq(cw, "PlayerVampireAlert", {
								Text = "Highlight Vampires",
								Default = _F,
								Callback = function(v)
									bt.PlayerVampireAlert = v
								end,
							})
							cq(cw, "PlayerArtifactAlert", {
								Text = "Highlight Artifact Holders",
								Default = _F,
								Callback = function(v)
									bt.PlayerArtifactAlert = v
								end,
							})
							cq(cw, "DamageIndicatorMobs", {
								Text = "Damage Indicator (Mobs)",
								Default = _F,
								Callback = function(v)
									bt.DamageIndicatorMobs = v
								end,
							})
							cr(cw, "DamageIndicatorRange", {
								Text = "Damage Popup Range",
								Min = 40,
								Max = 600,
								Default = 200,
								Rounding = 0,
								Suffix = " studs",
								Callback = function(v)
									bt.DamageIndicatorRange = v
								end,
							})
							cq(cw, "ShowBagRange", {
								Text = "Show Bag Range Ring",
								Default = _F,
								Callback = function(v)
									bt.ShowBagRange = v
								end,
							})
							cq(cw, "UseBillboardESP", {
								Text = "Use Billboard Fallback",
								Description = "Renders 3D BillboardGui labels alongside/instead of Drawing",
								Default = _F,
								Callback = function(v)
									bt.UseBillboardESP = v
								end,
							})
							local cx = cv:AddGroupbox("World, Trinket & Monster Filters", "map")
							cq(cx, "ArtifactEsp", {
								Text = "Artifact ESP",
								Default = _F,
								Callback = function(v)
									bt.ArtifactEsp = v
								end,
							})
							cq(cx, "ChestEsp", {
								Text = "Chest ESP",
								Default = _F,
								Callback = function(v)
									bt.ChestEsp = v
								end,
							})
							cq(cx, "PortalEsp", {
								Text = "Portal & Dungeon ESP",
								Default = _F,
								Callback = function(v)
									bt.PortalEsp = v
								end,
							})
							cq(cx, "PotionEsp", {
								Text = "Potion ESP",
								Default = _F,
								Callback = function(v)
									bt.PotionEsp = v
								end,
							})
							cq(cx, "BagEsp", {
								Text = "Thrown Bag ESP",
								Default = _F,
								Callback = function(v)
									bt.BagEsp = v
								end,
							})
							cq(cx, "TrinketShowArea", {
								Text = "Show Nearest Trinket Area",
								Default = _F,
								Callback = function(v)
									bt.TrinketShowArea = v
								end,
							})
							cs(cx, "TrinketTypes", {
								Text = "Trinket Filter",
								Values = bA.TrinketTypes or {
									"Scroll",
									"Mysterious Artifact",
									"Azael Horn",
									"Phoenix Down",
									"Lannis's Amulet",
									"Ice Essence",
								},
								Multi = _T,
								Default = bt.TrinketTypes or {},
								Callback = function(v)
									bt.TrinketTypes = v
								end,
							})
							cs(cx, "TrinketIgnoreRangeTypes", {
								Text = "Ignore Range For",
								Values = {
									"Scroll",
									"Mysterious Artifact",
									"Azael Horn",
									"Phoenix Down",
									"Lannis's Amulet",
									"Philosopher's Stone",
									"Ice Essence",
								},
								Multi = _T,
								Default = bt.TrinketIgnoreRangeTypes
									or { ["Scroll"] = _T, ["Mysterious Artifact"] = _T, ["Azael Horn"] = _T },
								Callback = function(v)
									bt.TrinketIgnoreRangeTypes = v
								end,
							})
							cu(cx, "TrinketESPColor", {
								Text = "Default Trinket Color",
								Default = bt.TrinketESPColor or _cr(255, 215, 70),
								Callback = function(c)
									bt.TrinketESPColor = c
								end,
							})
							cq(cx, "MonsterName", {
								Text = "Monster Names",
								Default = _T,
								Callback = function(v)
									bt.MonsterName = v
								end,
							})
							cq(cx, "MonsterBox", {
								Text = "Monster Boxes",
								Default = _F,
								Callback = function(v)
									bt.MonsterBox = v
								end,
							})
							cq(cx, "MonsterHealth", {
								Text = "Monster Health",
								Default = _T,
								Callback = function(v)
									bt.MonsterHealth = v
								end,
							})
							cq(cx, "MonsterChams", {
								Text = "Monster Chams",
								Default = _F,
								Callback = function(v)
									bt.MonsterChams = v
								end,
							})
							cq(cx, "MonsterChamsOccluded", {
								Text = "Monster Chams Occluded",
								Default = _T,
								Callback = function(v)
									bt.MonsterChamsOccluded = v
								end,
							})
							cr(cx, "MonsterRange", {
								Text = "Monster Range",
								Min = 100,
								Max = 4000,
								Default = 1200,
								Rounding = 0,
								Callback = function(v)
									bt.MonsterRange = v
								end,
							})
							cu(cx, "MonsterESPColor", {
								Text = "Monster ESP Color",
								Default = bt.MonsterESPColor or _cr(255, 110, 70),
								Callback = function(c)
									bt.MonsterESPColor = c
								end,
							})
							cq(cx, "mythril_esp", {
								Text = "Ore: Mythril",
								Default = _T,
								Callback = function(v)
									bt.mythril_esp = v
								end,
							})
							cq(cx, "copper_esp", {
								Text = "Ore: Copper",
								Default = _T,
								Callback = function(v)
									bt.copper_esp = v
								end,
							})
							cq(cx, "iron_esp", {
								Text = "Ore: Iron",
								Default = _T,
								Callback = function(v)
									bt.iron_esp = v
								end,
							})
							cq(cx, "tin_esp", {
								Text = "Ore: Tin",
								Default = _T,
								Callback = function(v)
									bt.tin_esp = v
								end,
							})
							cr(cx, "ore_range", {
								Text = "Ore Range",
								Min = 100,
								Max = 3000,
								Default = 800,
								Rounding = 0,
								Callback = function(v)
									bt.ore_range = v
								end,
							})
							local cy = cv:AddGroupbox("Spectate, Camera & Environment", "camera")
							cq(cy, "SpectateEnabled", {
								Text = "Spectate Player",
								Default = _F,
								Callback = function(v)
									bt.SpectateEnabled = v
									bV.setTarget(v and bN("SpectateTarget", "") or nil)
								end,
							})
							cs(cy, "SpectateTarget", {
								Text = "Spectate Target",
								Values = bV.getTargetCandidates(),
								Default = "",
								Callback = function(v)
									bt.SpectateTarget = v
									if bN("SpectateEnabled", _F) or bN("LeaderboardObserve", _F) then
										bV.setTarget(v)
									end
								end,
							})
							cy:AddButtonRow({
								Text = "Refresh Spectate",
								Func = function()
									local cz = bV.getTargetCandidates()
									if cn.SpectateTarget and type(cn.SpectateTarget.SetValues) == "function" then
										cn.SpectateTarget:SetValues(#cz > 0 and cz or { "--" })
									end
									bO("Refreshed " .. _ts(#cz) .. " spectate player(s)", 2)
								end,
							}, {
								Text = "Stop Spectate",
								Func = function()
									bt.SpectateEnabled = _F
									if cn.SpectateEnabled and type(cn.SpectateEnabled.SetValue) == "function" then
										cn.SpectateEnabled:SetValue(_F)
									end
									bV.setTarget(nil)
								end,
							})
							cq(cy, "LeaderboardObserve", {
								Text = "Click Leaderboard to Spectate",
								Default = _F,
								Callback = function(v)
									bt.LeaderboardObserve = v
									bW.syncAll()
								end,
							})
							cq(cy, "FreecamMoveCharacter", {
								Text = "Allow Move in Freecam",
								Default = _F,
								Callback = function(v)
									bt.FreecamMoveCharacter = v
								end,
							})
							cq(cy, "CameraUnlock", {
								Text = "Unlock Camera Zoom",
								Default = _F,
								Callback = function(v)
									bt.CameraUnlock = v
									bU.applyCameraUnlock(v)
								end,
							})
							cq(cy, "NoCameraClip", {
								Text = "No Camera Clip (Invisicam)",
								Default = _F,
								Callback = function(v)
									bt.NoCameraClip = v
									bU.applyNoCameraClip(v)
								end,
							})
							cq(cy, "FOVEnabled", {
								Text = "Override Camera FOV",
								Default = _F,
								Callback = function(v)
									bt.FOVEnabled = v
									bU.applyFOV(v, bN("FOVAngle", 70))
								end,
							})
							cr(cy, "FOVAngle", {
								Text = "Field of View",
								Min = 30,
								Max = 120,
								Default = 70,
								Rounding = 0,
								Callback = function(v)
									bt.FOVAngle = v
									if bN("FOVEnabled", _F) then
										bU.applyFOV(_T, v)
									end
								end,
							})
							cr(cy, "BrightnessLevel", {
								Text = "Fullbright Intensity",
								Min = 1,
								Max = 8,
								Default = 2,
								Rounding = 1,
								Callback = function(v)
									bt.BrightnessLevel = v
									bU.syncLighting()
								end,
							})
							cq(cy, "ChangeTime", {
								Text = "Override Clock Time",
								Default = _F,
								Callback = function(v)
									bt.ChangeTime = v
									bU.syncLighting()
								end,
							})
							cr(cy, "ClockTimeValue", {
								Text = "Clock Time",
								Min = 0,
								Max = 24,
								Default = 12,
								Rounding = 1,
								Callback = function(v)
									bt.ClockTimeValue = v
									bU.syncLighting()
								end,
							})
							cq(cy, "NoShadows", {
								Text = "No Shadows",
								Default = _F,
								Callback = function(v)
									bt.NoShadows = v
									bU.syncLighting()
								end,
							})
							cq(cy, "NoWeather", {
								Text = "Disable All Weather",
								Default = _F,
								Callback = function(v)
									bt.NoWeather = v
									bU.applyWeatherAndSnow()
								end,
							})
							cq(cy, "NoTint", {
								Text = "Disable Color Tint",
								Default = _F,
								Callback = function(v)
									bt.NoTint = v
									bU.syncLighting()
								end,
							})
							cq(cy, "LowQuality", {
								Text = "Low Quality Mode",
								Default = _F,
								Callback = function(v)
									bt.LowQuality = v
									bU.applyLowQuality(v)
								end,
							})
						end
						local cw = bs.Custom
						if cw and type(cw.AddGroupbox) == "function" then
							local cx = cw:AddGroupbox("Bundles, Faces & Visual FX", "sparkles")
							ct(cx, "CharCustomBody", {
								Text = "Custom Body Asset ID",
								Default = "",
								Placeholder = "Catalog asset ID",
								Callback = function(v)
									bt.CharCustomBody = v
								end,
							})
							ct(cx, "CharCustomHead", {
								Text = "Custom Head Asset ID",
								Default = "",
								Placeholder = "Head asset ID",
								Callback = function(v)
									bt.CharCustomHead = v
								end,
							})
							ct(cx, "RLFaceId", {
								Text = "RLFace Decal ID",
								Default = "",
								Placeholder = "Decal asset ID",
								Callback = function(v)
									bt.RLFaceId = v
									bX.applyClothingAndFace()
								end,
							})
							cq(cx, "ApplyFaceColor", {
								Text = "Tint Face Color",
								Default = _F,
								Callback = function(v)
									bt.ApplyFaceColor = v
									bX.applyClothingAndFace()
								end,
							})
							cu(cx, "RLFaceColor", {
								Text = "RLFace Color",
								Default = bt.RLFaceColor or _cr(255, 255, 255),
								Callback = function(c)
									bt.RLFaceColor = c
									bX.applyClothingAndFace()
								end,
							})
							cq(cx, "ApplyClothingDye", {
								Text = "Apply Clothing Dye",
								Default = _F,
								Callback = function(v)
									bt.ApplyClothingDye = v
									bX.applyClothingAndFace()
								end,
							})
							cu(cx, "ClothingDye", {
								Text = "Clothing Dye Color",
								Default = bt.ClothingDye or _cr(195, 33, 72),
								Callback = function(c)
									bt.ClothingDye = c
									bX.applyClothingAndFace()
								end,
							})
							cq(cx, "ApplySkinTone", {
								Text = "Override Skin Tone",
								Default = _F,
								Callback = function(v)
									bt.ApplySkinTone = v
									bX.applyClothingAndFace()
								end,
							})
							cu(cx, "SkinToneColor", {
								Text = "Skin Tone Color",
								Default = _cr(255, 224, 189),
								Callback = function(c)
									bt.SkinToneColor = c
									bX.applyClothingAndFace()
								end,
							})
							cr(cx, "BundleHeadSize", {
								Text = "Head Scale",
								Min = 0.5,
								Max = 2.5,
								Default = 1,
								Rounding = 2,
								Callback = function(v)
									bt.BundleHeadSize = v
									bX.applyClothingAndFace()
								end,
							})
							cr(cx, "BundleHeadY", {
								Text = "Head Offset Y",
								Min = -2,
								Max = 2,
								Default = 0,
								Rounding = 2,
								Callback = function(v)
									bt.BundleHeadY = v
									bX.applyClothingAndFace()
								end,
							})
							cr(cx, "BundleHeadZ", {
								Text = "Head Offset Z",
								Min = -2,
								Max = 2,
								Default = 0,
								Rounding = 2,
								Callback = function(v)
									bt.BundleHeadZ = v
									bX.applyClothingAndFace()
								end,
							})
							cq(cx, "HideCharacter", {
								Text = "Hide Local Character",
								Default = _F,
								Callback = function(v)
									bt.HideCharacter = v
									bX.applyHideCharacter(v)
								end,
							})
							cq(cx, "HideOverheadName", {
								Text = "Hide Overhead Nameplate",
								Default = _F,
								Callback = function(v)
									bt.HideOverheadName = v
									bW.applyHideOverheadName(v)
								end,
							})
							cq(cx, "CharacterSpin", {
								Text = "Character Spin",
								Default = _F,
								Callback = function(v)
									bt.CharacterSpin = v
									bX.setCharacterSpin(v)
								end,
							})
							cx:AddButtonRow({
								Text = "Apply Bundle / Body",
								Func = function()
									bX.applyBundleOrCustomBody()
								end,
							}, {
								Text = "Reset Fit",
								Func = function()
									bX.resetFit()
								end,
							})
							local cy = cw:AddGroupbox("Weapon Skin Transform & Enchants", "wand")
							cu(cy, "SkinColor", {
								Text = "Weapon Skin Color",
								Default = bt.SkinColor or _cr(255, 255, 255),
								Callback = function(c)
									bt.SkinColor = c
								end,
							})
							cq(cy, "SkinRemoveEnchant", {
								Text = "Strip Enchant Particles",
								Default = _F,
								Callback = function(v)
									bt.SkinRemoveEnchant = v
								end,
							})
							cr(cy, "SkinRotX", {
								Text = "Rotation X",
								Min = -180,
								Max = 180,
								Default = 0,
								Rounding = 0,
								Callback = function(v)
									bt.SkinRotX = v
								end,
							})
							cr(cy, "SkinRotY", {
								Text = "Rotation Y",
								Min = -180,
								Max = 180,
								Default = 0,
								Rounding = 0,
								Callback = function(v)
									bt.SkinRotY = v
								end,
							})
							cr(cy, "SkinRotZ", {
								Text = "Rotation Z",
								Min = -180,
								Max = 180,
								Default = 0,
								Rounding = 0,
								Callback = function(v)
									bt.SkinRotZ = v
								end,
							})
							cy:AddButtonRow({
								Text = "Apply Weapon Skin",
								Func = function()
									bX.applyWeaponSkin()
								end,
							}, {
								Text = "Clear Weapon Skin",
								Func = function()
									bX.clearWeaponSkin()
								end,
							})
						end
						bM("M05.BindWorld", bT.bindWorldWatchers)
						bM("M05.BindDamage", bT.bindDamageWatchers)
						if bC then
							b3(
								bC.PlayerAdded:Connect(function(cx)
									if S.Unloaded then
										return
									end
									if cn.SpectateTarget and type(cn.SpectateTarget.SetValues) == "function" then
										local cy = bV.getTargetCandidates()
										_pc(cn.SpectateTarget.SetValues, cn.SpectateTarget, #cy > 0 and cy or { "--" })
									end
									b3(
										cx.CharacterAdded:Connect(function()
											if not S.Unloaded then
												_tkw(0.35)
												bW.syncAll()
											end
										end),
										bS.Conns
									)
								end),
								bS.Conns
							)
							b3(
								bC.PlayerRemoving:Connect(function(cx)
									bT.destroyPlayerEntry(cx)
									bS.StreamerAliases[cx.UserId] = nil
									if bS.Spectate.active and bS.Spectate.targetName == cx.Name then
										bV.setTarget(nil)
									end
									if cn.SpectateTarget and type(cn.SpectateTarget.SetValues) == "function" then
										local cy = bV.getTargetCandidates()
										_pc(cn.SpectateTarget.SetValues, cn.SpectateTarget, #cy > 0 and cy or { "--" })
									end
								end),
								bS.Conns
							)
						end
						if bL then
							b3(
								bL.CharacterAdded:Connect(function()
									if S.Unloaded then
										return
									end
									_tkw(0.5)
									if bN("CharCustomMaster", _F) then
										bX.applyBundleOrCustomBody()
									end
									if bN("HideCharacter", _F) then
										bX.applyHideCharacter(_T)
									end
									bW.syncAll()
								end),
								bS.Conns
							)
							local cx = bL:FindFirstChildOfClass("PlayerGui")
							if cx then
								b3(
									cx.ChildAdded:Connect(function(ch)
										if not S.Unloaded and (ch.Name == "LeaderboardGui" or ch.Name == "StatGui") then
											_tkw(0.25)
											bW.syncAll()
										end
									end),
									bS.Conns
								)
							end
						end
						if workspace then
							b3(
								workspace.DescendantAdded:Connect(function(cx)
									if S.Unloaded then
										return
									end
									if
										(bN("DisableSnow", _F) or bN("NoWeather", _F))
										and (
											cx:IsA("ParticleEmitter")
											or cx:IsA("Beam")
											or cx:IsA("Trail")
											or cx:IsA("Sound")
										)
									then
										local ln = _slw(cx.Name or "")
										if
											ln:find("snow", 1, _T)
											or ln:find("rain", 1, _T)
											or ln:find("weather", 1, _T)
											or ln:find("ash", 1, _T)
										then
											if bS.SavedWeather[cx] == nil then
												bS.SavedWeather[cx] = cx:IsA("Sound") and cx.Volume or cx.Enabled
											end
											if cx:IsA("Sound") then
												cx.Volume = 0
											else
												cx.Enabled = _F
											end
										end
									end
								end),
								bS.Conns
							)
						end
						if bG and Enum and Enum.UserInputType then
							b3(
								bG.InputChanged:Connect(function(cx)
									if S.Unloaded or not bS.Freecam.active then
										return
									end
									if cx.UserInputType == Enum.UserInputType.MouseWheel then
										bS.Freecam.navSpeed =
											_mc((bS.Freecam.navSpeed or 1) * (1 + cx.Position.Z * 0.15), 0.1, 8)
									end
								end),
								bS.Conns
							)
						end
						_tin(S.RenderHooks, {
							name = "Module05_ESP_Render",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								local cx = bZ()
								if not cx then
									return
								end
								local cy, _, cz = b0()
								bM("M05.ESP.Players", bT.stepPlayers, cx, cy, cz)
								bM("M05.ESP.World", bT.stepWorld, cx, cz)
								bM("M05.ESP.BagRing", bT.stepBagRangeRing, cx, cz)
								bM("M05.ESP.DamagePopups", bT.stepDamagePopups, cx)
								bM("M05.Visuals.HudOverlays", bU.stepHudOverlays)
								bM("M05.Visuals.AuraColors", bU.stepAuraColors)
								bM("M05.Visuals.Freecam", bU.stepFreecam, dt)
								bM("M05.Spectate.Step", bV.step)
								bM("M05.Cosmetics.Step", bX.stepPersistence)
							end,
						})
						_tin(S.UnloadHooks, function()
							b4(bS.Conns)
							b4(bS.WorldConns)
							b4(bS.DamageConns)
							b4(bS.CosmeticConns)
							b4(bS.ObserveConns)
							for cx in _pr(bS.PlayerEntries) do
								bT.destroyPlayerEntry(cx)
							end
							for cx in _pr(bS.WorldObjects) do
								bS.WorldObjects[cx] = nil
							end
							for cx, d in _pr(bS.WorldDrawings) do
								if type(d) == "table" then
									b7(d.Name)
									b7(d.Box)
									b7(d.HpBg)
									b7(d.HpFill)
								else
									b7(d)
								end
								bS.WorldDrawings[cx] = nil
							end
							for cx, hl in _pr(bS.WorldHighlights) do
								if hl then
									_pc(hl.Destroy, hl)
								end
								bS.WorldHighlights[cx] = nil
							end
							for cx, bb in _pr(bS.WorldBillboards) do
								if bb then
									_pc(bb.Destroy, bb)
								end
								bS.WorldBillboards[cx] = nil
							end
							for i = #bS.BagRingLines, 1, -1 do
								b7(bS.BagRingLines[i])
								bS.BagRingLines[i] = nil
							end
							for i = #bS.DamagePopups, 1, -1 do
								local p = bS.DamagePopups[i]
								bS.DamagePopups[i] = nil
								if p and p.drawing then
									b7(p.drawing)
								end
							end
							if bS.HudDrawings.WaypointDrawings then
								for k, cx in _pr(bS.HudDrawings.WaypointDrawings) do
									b7(cx)
									bS.HudDrawings.WaypointDrawings[k] = nil
								end
							end
							for k, cx in _pr(bS.HudDrawings) do
								if k ~= "WaypointDrawings" then
									b7(cx)
								end
								bS.HudDrawings[k] = nil
							end
							bU.restoreFreecam()
							bV.setTarget(nil)
							bU.applyCameraUnlock(_F)
							bU.applyNoCameraClip(_F)
							bU.applyFOV(_F)
							bU.applyNoTextures(_F)
							bU.applyLowQuality(_F)
							bU.applyWeatherAndSnow()
							if bF and bS.SavedLighting then
								_pc(function()
									bF.Brightness = bS.SavedLighting.Brightness
									bF.ClockTime = bS.SavedLighting.ClockTime
									bF.FogEnd = bS.SavedLighting.FogEnd
									bF.FogStart = bS.SavedLighting.FogStart
									bF.GlobalShadows = bS.SavedLighting.GlobalShadows
									bF.Ambient = bS.SavedLighting.Ambient
									bF.OutdoorAmbient = bS.SavedLighting.OutdoorAmbient
								end)
							end
							for cx, cy in _pr(bS.SavedAtmosphere) do
								if cx and cx.Parent then
									_pc(function()
										cx.Density = cy
									end)
								end
								bS.SavedAtmosphere[cx] = nil
							end
							for cx, cy in _pr(bS.SavedEffects) do
								if cx and cx.Parent then
									_pc(function()
										cx.Enabled = cy
									end)
								end
								bS.SavedEffects[cx] = nil
							end
							bX.restoreCharacterCosmetics()
							bW.applyHideOverheadName(_F)
							for cx, cy in _pr(bS.OrigCharNames) do
								if cx and cx.Parent then
									_pc(function()
										cx.Name = cy
									end)
								end
								bS.OrigCharNames[cx] = nil
							end
							for cx, cy in _pr(bS.OrigNameSet) do
								if cx and cx.Parent then
									_pc(function()
										cx.Text = cy
									end)
								end
								bS.OrigNameSet[cx] = nil
							end
							if bS.ZeroFolder and bS.ZeroFolder.Parent then
								_pc(bS.ZeroFolder.Destroy, bS.ZeroFolder)
								bS.ZeroFolder = nil
							end
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bs = bq.Tabs or {}
					local S = bq.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local bt = bq.State or S.State or {}
					local bu = bq.Connections or S.Connections or {}
					local bz = bq.RogueData or {}
					local bA = bq.Helpers or {}
					local bB = bq.Players
					local bC = bq.ReplicatedStorage
					local bD = bq.RunService
					local bE = bq.Lighting
					local bF = bq.UserInputService
					local bG = bq.TeleportService
					local bH = bq.HttpService
					local bI = bq.VirtualUser
					local bJ = bq.VirtualInputManager
					local bK = bq.CollectionService
					local bL = bq.SoundService
					local bM = bq.TweenService
					local bN = bq.GuiService
					local bO = bq.LocalPlayer
					local bP = bq.safeCall
						or function(bQ, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bR, bS = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Rogue_Lineage][" .. _ts(bQ) .. "] " .. _ts(bR))
							end
							return ok, bR, bS
						end
					local bQ = bq.getFlag
						or function(bR, bS)
							if bt[bR] ~= nil then
								return bt[bR]
							end
							local bT = br and br.Flags or {}
							if bT[bR] ~= nil then
								return bT[bR]
							end
							local bU = br and br.Options or {}
							local bV = bU[bR]
							if type(bV) == "table" and bV.Value ~= nil then
								return bV.Value
							end
							return bS
						end
					local function bR(bS)
						if game and type(game.GetService) == "function" then
							local ok, bT = _pc(game.GetService, game, bS)
							if ok and bT ~= nil then
								return bT
							end
						end
						return nil
					end
					local bS = bR("MemStorageService")
					local bT = bR("LocalizationService")
					local bU = bR("TextChatService")
					local bV = bR("CoreGui")
					local bW = bR("Stats")
					bq.ServerExt = bq.ServerExt or {}
					local bX = bq.ServerExt
					S.State = S.State or bt
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State.Mod6Conns = S.State.Mod6Conns or {}
					S.State.Mod6DialogueConns = S.State.Mod6DialogueConns or {}
					S.State.Mod6ChatConns = S.State.Mod6ChatConns or {}
					S.State.BlacklistedServers = S.State.BlacklistedServers or {}
					S.State.SessionLoot = S.State.SessionLoot or {}
					S.State.LootBaselines = S.State.LootBaselines or {}
					S.State.AlertDedupe = S.State.AlertDedupe or {}
					S.State.SeenAAGuns = S.State.SeenAAGuns or {}
					S.State.SeenDangerousTools = S.State.SeenDangerousTools or {}
					S.State.BlockedPlayerIds = S.State.BlockedPlayerIds or {}
					S.State.WatchedPlayers = S.State.WatchedPlayers or {}
					S.State.ChatHistory = S.State.ChatHistory or {}
					S.State.RecentDialogueLines = S.State.RecentDialogueLines or {}
					S.State.BotRoster = S.State.BotRoster or {}
					S.State.OrderlyQuestsDone = S.State.OrderlyQuestsDone or {}
					S.State.SavedPropertyCache = S.State.SavedPropertyCache or {}
					S.State.TrackedLeaderLabels = S.State.TrackedLeaderLabels or {}
					S.State.PrivateServersList = S.State.PrivateServersList or {}
					S.State.LastSafetyTick = S.State.LastSafetyTick or 0
					S.State.LastBotSyncTick = S.State.LastBotSyncTick or 0
					S.State.LastAntiAfkTick = S.State.LastAntiAfkTick or 0
					S.State.LastPingSample = S.State.LastPingSample or 0
					S.State.LastDaysCheckAt = S.State.LastDaysCheckAt or 0
					S.State.CachedDaysSurvived = S.State.CachedDaysSurvived or 0
					S.State.ServerRegionCache = S.State.ServerRegionCache or nil
					S.State.WitheredDetected = S.State.WitheredDetected or _F
					S.State.CaptchaDetected = S.State.CaptchaDetected or _F
					S.State.Mod6HopTimerStartedAt = S.State.Mod6HopTimerStartedAt or os.clock()
					S.State.ServerJoinClock = S.State.ServerJoinClock or os.clock()
					local function bY()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function bZ(b0, b1, b2)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = b0 or "Katalyst", Description = _ts(b1 or ""), Time = b2 or 4 }
							)
						end
					end
					local function b0(b1, b2)
						if b1 then
							_tin(b2 or S.State.Mod6Conns, b1)
						end
						return b1
					end
					local function b1(b2)
						if type(b2) ~= "table" then
							return
						end
						for i = #b2, 1, -1 do
							local c = b2[i]
							b2[i] = nil
							if c and type(c.Disconnect) == "function" then
								_pc(c.Disconnect, c)
							end
						end
					end
					local function b2()
						if type(identifyexecutor) == "function" then
							local ok, b3 = _pc(identifyexecutor)
							if ok and type(b3) == "string" and #b3 > 0 then
								return b3
							end
						end
						return "Unknown"
					end
					local function b3(b4)
						local b5 = b4 or bO
						if not b5 then
							return nil
						end
						local b6 = workspace and workspace:FindFirstChild("Live")
						if b6 and b5.Name then
							local b7 = b6:FindFirstChild(b5.Name)
							if b7 then
								return b7
							end
						end
						return b5.Character
					end
					local function b4(b5)
						local b6 = b5
						if _tf(b5) == "Instance" and b5:IsA("Player") then
							b6 = b3(b5)
						elseif not b6 then
							b6 = b3(bO)
						end
						if not b6 then
							return nil
						end
						return b6:FindFirstChild("HumanoidRootPart")
					end
					local function b5(b6)
						local b7 = b6 or b3(bO)
						if not b7 then
							return nil
						end
						return b7:FindFirstChildOfClass("Humanoid")
					end
					local function b6()
						if type(gethui) == "function" then
							local ok, h = _pc(gethui)
							if ok and h then
								return h
							end
						end
						if bV then
							local b7 = _pc(function()
								local b8 = _iw("Folder")
								b8.Parent = bV
								b8:Destroy()
							end)
							if b7 then
								return bV
							end
						end
						if bO then
							return bO:FindFirstChildOfClass("PlayerGui")
						end
						return nil
					end
					local function b7(b8)
						if type(b8) ~= "string" or #b8 == 0 then
							return nil
						end
						local b9 = workspace
						local b_ = _T
						for cc in string.gmatch(b8, "[^%.]+") do
							if b_ then
								b_ = _F
								local ce = _slw(cc)
								if ce == "game" then
									b9 = game
								elseif ce == "workspace" then
									b9 = workspace
								else
									b9 = b9 and b9:FindFirstChild(cc)
								end
							else
								if not b9 then
									return nil
								end
								b9 = b9:FindFirstChild(cc)
							end
						end
						return b9
					end
					local function b8(b9)
						if type(b9) == "string" then
							local b_ = b7(b9)
							return b_ and b_:GetChildren() or {}
						elseif _tf(b9) == "Instance" then
							return b9:GetChildren()
						elseif type(b9) == "table" then
							return b9
						end
						return {}
					end
					local function b9(b_)
						if not b_ or not b_.Parent then
							return nil
						end
						if b_:IsA("BasePart") then
							return b_.Position
						end
						if b_:IsA("Model") then
							local cc = b_:FindFirstChild("HumanoidRootPart")
								or b_.PrimaryPart
								or b_:FindFirstChildWhichIsA("BasePart")
							if cc then
								return cc.Position
							end
							local ok, ce = _pc(b_.GetPivot, b_)
							if ok and ce then
								return ce.Position
							end
						end
						local cc = b_:FindFirstChildWhichIsA("BasePart", _T)
						return cc and cc.Position or nil
					end
					local function b_(cc, ce)
						local cg = ce or bO
						if not cg or type(cc) ~= "string" then
							return nil
						end
						local ci = b3(cg)
						if ci then
							local cj = ci:FindFirstChild(cc)
							if cj then
								return cj
							end
						end
						local bp = cg:FindFirstChildOfClass("Backpack")
						if bp then
							return bp:FindFirstChild(cc)
						end
						return nil
					end
					local function cc(ce, cg)
						return b_(cg, ce) ~= nil
					end
					local function ce(cg)
						if not cg or _tf(cg) ~= "Instance" then
							return _F
						end
						if cg:IsA("Player") then
							return cg ~= bO
						end
						if bB then
							local ci = bB:GetPlayerFromCharacter(cg)
							if ci ~= nil then
								return ci ~= bO
							end
						end
						return _F
					end
					do
						local cg = {
							"KatalystHub",
							"KatalystHub/RogueLineage",
							"KatalystHub/RogueLineage/trinket_paths",
							"KatalystHub/RogueLineage/trinket_paths/lua",
							"KatalystHub/RogueLineage/waypoints",
							"KatalystHub/RogueLineage/autoblocks",
							"KatalystHub/RogueLineage/chatlogs",
							"KatalystHub/RogueLineage/logs",
							"KatalystHub/RogueLineage/assets",
							"KatalystHub/RogueLineage/configs",
						}
						local ci = "KatalystHub/RogueLineage"
						local cj = ci .. "/script_state.json"
						local ck = ci .. "/blacklisted_servers.json"
						local cl = ci .. "/private_servers.json"
						function bX.ensureFolderTree()
							if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
								return _F
							end
							for _, cn in _ip(cg) do
								if not isfolder(cn) then
									_pc(makefolder, cn)
								end
							end
							if type(isfile) == "function" and type(writefile) == "function" then
								if not isfile(ck) then
									_pc(writefile, ck, "[]")
								end
								if not isfile(cl) then
									_pc(writefile, cl, "[]")
								end
								if not isfile(cj) and bH then
									local cn =
										{ last_executed = bY(), game_slug = "Rogue_Lineage", build_id = bH:GenerateGUID(
											_F
										) }
									local co, cq = _pc(bH.JSONEncode, bH, cn)
									if co and type(cq) == "string" then
										_pc(writefile, cj, cq)
									end
								end
							end
							return _T
						end
						function bX.getScriptState()
							if type(isfile) == "function" and type(readfile) == "function" and isfile(cj) and bH then
								local cn, co = _pc(readfile, cj)
								if cn and type(co) == "string" and #co > 0 then
									local cq, cr = _pc(bH.JSONDecode, bH, co)
									if cq and type(cr) == "table" then
										return cr
									end
								end
							end
							return {
								last_executed = bY(),
								game_slug = "Rogue_Lineage",
								build_id = bH and bH:GenerateGUID(_F) or "local",
							}
						end
						function bX.saveScriptState(cn)
							if type(writefile) == "function" and bH and type(cn) == "table" then
								local co, cq = _pc(bH.JSONEncode, bH, cn)
								if co and type(cq) == "string" then
									return _pc(writefile, cj, cq)
								end
							end
							return _F
						end
						function bX.appendLog(cn, co)
							local cq = _sf("[%s][%s] %s", os.date("%H:%M:%S"), _ts(cn or "log"), _ts(co or ""))
							if bQ("DebugLogs", _F) then
								print("[Katalyst] " .. cq)
							end
							if
								type(appendfile) == "function"
								and type(isfolder) == "function"
								and isfolder(ci .. "/logs")
							then
								local cr = ci .. "/logs/" .. _ts(cn or "general"):gsub("[^%w_%-]", "_") .. ".txt"
								_pc(appendfile, cr, cq .. "\n")
							end
							return cq
						end
						local cn = { current = "{}" }
						local function co()
							if not bS then
								return "{}"
							end
							local cq, cr = _pc(bS.HasItem, bS, "persistent_data")
							if b2() == "Synapse Z" then
								local cs, ct = _pc(bS.GetItem, bS, "persistent_data")
								if not cs or type(ct) ~= "string" or #ct == 0 then
									_pc(bS.SetItem, bS, "persistent_data", "{}")
								end
							elseif not cq or not cr then
								_pc(bS.SetItem, bS, "persistent_data", "{}")
							end
							local cs, ct = _pc(bS.GetItem, bS, "persistent_data")
							if cs and type(ct) == "string" and #ct > 0 then
								return ct
							end
							return "{}"
						end
						function cn.init()
							cn.current = co()
						end
						function cn.decode()
							if bH then
								local ok, cq = _pc(bH.JSONDecode, bH, cn.current or "{}")
								if ok and type(cq) == "table" then
									return cq
								end
							end
							return {}
						end
						function cn.get(cq, cr)
							local cs = cn.decode()
							local ct = cs[cq]
							if ct == nil then
								return cr
							end
							return ct
						end
						function cn.set(cq, cr)
							local cs = cn.decode()
							cs[cq] = cr
							if bH then
								local ok, ct = _pc(bH.JSONEncode, bH, cs)
								if ok and type(ct) == "string" then
									cn.current = ct
									if bS then
										_pc(bS.SetItem, bS, "persistent_data", ct)
									end
									return _T
								end
							end
							return _F
						end
						function cn.remove(cq)
							return cn.set(cq, nil)
						end
						function cn.getJSON(cq, cr)
							local cs = cn.get(cq, nil)
							if type(cs) == "table" then
								return cs
							end
							if type(cs) == "string" and #cs > 0 and bH then
								local ok, ct = _pc(bH.JSONDecode, bH, cs)
								if ok and type(ct) == "table" then
									return ct
								end
							end
							return cr
						end
						function cn.setJSON(cq, cr)
							if type(cr) ~= "table" or not bH then
								return cn.set(cq, cr)
							end
							local ok, cs = _pc(bH.JSONEncode, bH, cr)
							if ok and type(cs) == "string" then
								return cn.set(cq, cs)
							end
							return _F
						end
						function cn.claimResume(cq)
							if type(cq) ~= "table" then
								return {}
							end
							local cr = {}
							for _, k in _ip(cq) do
								cr[k] = cn.get(k, nil)
								cn.remove(k)
							end
							return cr
						end
						function cn.wipe()
							cn.current = "{}"
							if bS then
								_pc(bS.SetItem, bS, "persistent_data", "{}")
							end
						end
						bX.PersistentData = cn
						function bX.saveConfigFile(cq, cr)
							if type(writefile) ~= "function" or not bH or type(cr) ~= "table" then
								return _F
							end
							local cs = ci .. "/configs/" .. _ts(cq):gsub("[^%w_%-]", "_") .. ".json"
							local ct, cu = _pc(bH.JSONEncode, bH, cr)
							if ct and type(cu) == "string" then
								return _pc(writefile, cs, cu)
							end
							return _F
						end
						function bX.loadConfigFile(cq)
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not bH then
								return nil
							end
							local cr = ci .. "/configs/" .. _ts(cq):gsub("[^%w_%-]", "_") .. ".json"
							if not isfile(cr) then
								return nil
							end
							local cs, ct = _pc(readfile, cr)
							if cs and type(ct) == "string" and #ct > 0 then
								local cu, cv = _pc(bH.JSONDecode, bH, ct)
								if cu and type(cv) == "table" then
									return cv
								end
							end
							return nil
						end
						function bX.syncOptionValue(cq, cr)
							local cs = br and br.Options or {}
							local ct = cs[cq]
							if cr == nil or not ct then
								return _F
							end
							if type(ct.SetValue) == "function" then
								if ct.Value == cr then
									return _T
								end
								_pc(ct.SetValue, ct, cr)
								return _T
							end
							return _F
						end
						function bX.restoreSettingsPreset(cq)
							local cr = cn.getJSON(cq, nil) or bX.loadConfigFile(cq)
							if type(cr) ~= "table" then
								return _F
							end
							S.State.LoadingPreset = _T
							if type(cr.toggles) == "table" then
								for cs, ct in _pr(cr.toggles) do
									bX.syncOptionValue(cs, ct)
								end
							end
							if type(cr.options) == "table" then
								for cs, ct in _pr(cr.options) do
									bX.syncOptionValue(cs, ct)
								end
							end
							S.State.LoadingPreset = _F
							return _T
						end
						function bX.saveSettingsPreset(cq, cr, cs)
							local ct = br and br.Options or {}
							local cu = { toggles = {}, options = {} }
							for _, f in _ip(cr or {}) do
								if ct[f] ~= nil then
									cu.toggles[f] = ct[f].Value
								elseif bt[f] ~= nil then
									cu.toggles[f] = bt[f]
								end
							end
							for _, f in _ip(cs or {}) do
								if ct[f] ~= nil then
									cu.options[f] = ct[f].Value
								elseif bt[f] ~= nil then
									cu.options[f] = bt[f]
								end
							end
							cn.setJSON(cq, cu)
							bX.saveConfigFile(cq, cu)
							return cu
						end
						function bX.clearDayFarmResumeKeys()
							local cq = {
								"dayfarming",
								"dayfarming_range",
								"day_goal_kick",
								"no_kick",
								"daygoal",
								"dayfarm_mode",
								"dayfarm_autopoppd",
								"dayfarm_stoprolls",
								"dayfarm_friends",
								"dayfarm_chair",
							}
							for _, k in _ip(cq) do
								cn.remove(k)
							end
							return _T
						end
						function bX.listSavedWaypoints()
							local cq = {}
							if type(listfiles) ~= "function" or type(isfolder) ~= "function" then
								return cq
							end
							local cr = ci .. "/waypoints"
							if not isfolder(cr) then
								return cq
							end
							local ok, cs = _pc(listfiles, cr)
							if ok and type(cs) == "table" then
								for _, ct in _ip(cs) do
									local cu = _ts(ct):match("([^/\\]+)%.json$")
									if cu then
										_tin(cq, cu)
									end
								end
							end
							table.sort(cq)
							return cq
						end
						function bX.deleteCustomAutoblock(cq)
							if type(cq) ~= "string" or #cq == 0 or type(delfile) ~= "function" then
								return _F
							end
							local cr = ci .. "/autoblocks/" .. cq:gsub("[^%w_%-]", "_") .. ".json"
							local ok = _pc(delfile, cr)
							return ok
						end
						function bX.saveStatusOverlayPos(cq, cr)
							if not cq or _tf(cq) ~= "Instance" then
								return _F
							end
							return cn.setJSON(
								"status_pos",
								{ px = cq.Position.X.Offset, py = cq.Position.Y.Offset, scale = cr or 1 }
							)
						end
						function bX.saveSpoofRealName(cq)
							if type(cq) == "string" and #cq > 0 and cq ~= "nil" then
								S.State.SpoofRealName = cq
								cn.set("spoof_real_name", cq)
								return _T
							end
							return _F
						end
						bX.ensureFolderTree()
						cn.init()
					end
					do
						local cg = bX.PersistentData
						function bX.getSlotMetadata(ci)
							local cj = ci or bO
							if not cj then
								return {}
							end
							local ls = cj:FindFirstChild("leaderstats")
							local ck = b3(cj)
							local function cl(cn)
								if ls then
									local co = ls:FindFirstChild(cn)
									if co and co:IsA("ValueBase") then
										return co.Value
									end
								end
								if cj:GetAttribute(cn) ~= nil then
									return cj:GetAttribute(cn)
								end
								if ck and ck:GetAttribute(cn) ~= nil then
									return ck:GetAttribute(cn)
								end
								return nil
							end
							local cn = _ts(cl("FirstName") or "")
							local co = _ts(cl("LastName") or "")
							local cq = (cn ~= "" and co ~= "") and (cn .. " " .. co) or (cn ~= "" and cn or cj.Name)
							local cr = _tn(cl("DaysSurvived")) or _tn(cl("Days"))
							if not cr and bA.invokeGetRequest then
								local cs, ct = _pc(bA.invokeGetRequest, "DaysSurvived")
								if cs and _tn(ct) then
									cr = _tn(ct)
								end
							end
							local cs = cj:GetAttribute("HouseRank")
							if type(cs) ~= "string" or cs == "" then
								cs = nil
							end
							return {
								username = cj.Name,
								displayName = cj.DisplayName,
								userId = cj.UserId,
								rogueName = cq,
								firstName = cn,
								lastName = co,
								houseRank = cs,
								race = _ts(cl("Race") or "Unknown"),
								className = _ts(cl("Class") or cl("Progression") or "Freshspawn"),
								days = cr or 0,
								silver = _tn(cl("Silver")) or 0,
								lives = _tn(cl("Lives")) or 0,
								orderly = _tn(cl("Orderly")) or 0,
								chaotic = _tn(cl("Chaotic")) or 0,
							}
						end
						function bX.refreshDaysSurvivedCache()
							local ci = os.clock()
							if ci - S.State.LastDaysCheckAt < 5 then
								return S.State.CachedDaysSurvived
							end
							S.State.LastDaysCheckAt = ci
							local cj = bX.getSlotMetadata(bO)
							if cj.days then
								S.State.CachedDaysSurvived = cj.days
							end
							return S.State.CachedDaysSurvived
						end
						function bX.registerBot(ci, cj, ck)
							if type(ci) ~= "string" then
								return
							end
							S.State.BotRoster[ci] = { name = ci, stop = cj, running = ck }
						end
						function bX.hasAnyBotRunning()
							local ci = {
								"AutoTrinket",
								"AutoBag",
								"ScroomBotEnabled",
								"RotBotEnabled",
								"HealerBotEnabled",
								"GripBotEnabled",
								"AutoCraft",
								"InstantMine",
								"AutoIngredient",
								"DayFarm",
								"CastleRockFarm",
							}
							for _, f in _ip(ci) do
								if bt[f] == _T then
									return _T
								end
							end
							for _, cj in _pr(S.State.BotRoster) do
								if type(cj.running) == "function" then
									local ok, ck = _pc(cj.running)
									if ok and ck == _T then
										return _T
									end
								end
							end
							return _F
						end
						function bX.stopAllBots(ci)
							local cj = {
								"AutoTrinket",
								"AutoBag",
								"ScroomBotEnabled",
								"RotBotEnabled",
								"HealerBotEnabled",
								"GripBotEnabled",
								"AutoCraft",
								"InstantMine",
								"AutoIngredient",
								"DayFarm",
								"CastleRockFarm",
							}
							local ck = br and br.Options or {}
							for _, cl in _ip(cj) do
								bt[cl] = _F
								if ck[cl] and type(ck[cl].SetValue) == "function" then
									_pc(ck[cl].SetValue, ck[cl], _F)
								end
							end
							for _, cl in _ip({
								"AutoTrinket",
								"AutoBag",
								"ScroomBot",
								"RotBot",
								"HealerBot",
								"GripBot",
								"AutoCraft",
								"InstantMine",
								"AutoIngredient",
								"DayFarm",
								"CastleRock",
							}) do
								if bA.clearConnection then
									bA.clearConnection(cl)
								end
							end
							for _, cl in _pr(S.State.BotRoster) do
								if type(cl.stop) == "function" then
									_pc(cl.stop)
								end
							end
							S.State.PathRunning = _F
							if not ci then
								bZ("Bot Manager", "All active bots and farms stopped", 3)
							end
							return _T
						end
						function bX.stopProgressionRun(ci)
							bt.ProgActive = _F
							bt.CastleRockFarm = _F
							cg.remove("progression_active")
							cg.remove("khei_run")
							cg.remove("khei_handoff_servers")
							bX.stopAllBots(_T)
							if not ci then
								bZ("Progression", "Progression run stopped & resume state cleared", 3)
							end
							return _T
						end
						function bX.getActiveRosterNames()
							local ci = {}
							if bB then
								for _, cj in _ip(bB:GetPlayers()) do
									if cj ~= bO then
										_tin(ci, cj.Name)
									end
								end
							end
							table.sort(ci)
							return ci
						end
						function bX.hasSelectedRotAlts()
							local ci = br and br.Options or {}
							local cj = ci.RotAlts and ci.RotAlts.Value
							if type(cj) == "table" then
								for _, ck in _pr(cj) do
									if ck then
										return _T
									end
								end
							elseif type(bt.RotAlts) == "string" and #bt.RotAlts:gsub("%s+", "") > 0 then
								return _T
							end
							return _F
						end
						function bX.syncBotTargetDropdowns()
							local ci = br and br.Options or {}
							local cj = bX.getActiveRosterNames()
							local function ck(cl)
								if not cl or type(cl.SetValues) ~= "function" then
									return
								end
								local cn = cl._ZeroLastValues
								local co = type(cn) ~= "table" or #cn ~= #cj
								if not co then
									for i, v in _ip(cj) do
										if cn[i] ~= v then
											co = _T
											break
										end
									end
								end
								if co then
									cl._ZeroLastValues = cj
									_pc(cl.SetValues, cl, cj)
								end
							end
							ck(ci.GripTargets)
							ck(ci.RotAlts)
							return cj
						end
						function bX.checkRotBotResume()
							if cg.get("rotbot_active", nil) ~= "true" then
								return nil
							end
							local ci = cg.claimResume({ "rotbot_active", "rotbot_target" })
							return ci
						end
						function bX.snapshotCurrentPlayers()
							table.clear(S.State.BlockedPlayerIds)
							if bB then
								for _, ci in _ip(bB:GetPlayers()) do
									if ci ~= bO then
										S.State.BlockedPlayerIds[ci.UserId] = { name = ci.Name, joinedAt = bY() }
									end
								end
							end
							return S.State.BlockedPlayerIds
						end
						function bX.propagateTrapCodes(ci)
							if ci == nil then
								return
							end
							S.State.LastTrapCode = ci
							for _, cj in _pr(S.State.BotRoster) do
								if type(cj.onTrapCode) == "function" then
									_pc(cj.onTrapCode, ci)
								end
							end
						end
						function bX.countBackpackItems(ci)
							local cj = {}
							if not bO then
								return cj
							end
							local bp = bO:FindFirstChildOfClass("Backpack")
							local ck = b3(bO)
							for _, cl in _ip({ bp, ck }) do
								if cl then
									for _, cn in _ip(cl:GetChildren()) do
										if
											cn:IsA("Tool")
											or cn:IsA("Accessory")
											or (bA.identifyTrinket and bA.identifyTrinket(cn))
										then
											local co = _T
											if type(ci) == "function" then
												co = ci(cn.Name, cn) == _T
											end
											if co then
												cj[cn.Name] = (cj[cn.Name] or 0) + 1
											end
										end
									end
								end
							end
							return cj
						end
						function bX.resetSessionLoot()
							table.clear(S.State.SessionLoot)
							S.State.LootBaselines = bX.countBackpackItems()
							local ci = bX.getSlotMetadata(bO)
							S.State.LootBaselines._Silver = ci.silver or 0
							return S.State.LootBaselines
						end
						function bX.pollLootDelta()
							if next(S.State.LootBaselines) == nil then
								bX.resetSessionLoot()
								return S.State.SessionLoot
							end
							local ci = bX.countBackpackItems()
							for cj, ck in _pr(ci) do
								local cl = S.State.LootBaselines[cj] or 0
								local cn = S.State.SessionLoot[cj] or 0
								local co = ck - cl - cn
								if co > 0 then
									S.State.SessionLoot[cj] = cn + co
								end
							end
							local cj = bX.getSlotMetadata(bO)
							local ck = (cj.silver or 0)
								- (S.State.LootBaselines._Silver or 0)
								- (S.State.SessionLoot._Silver or 0)
							if ck > 0 then
								S.State.SessionLoot._Silver = (S.State.SessionLoot._Silver or 0) + ck
							end
							return S.State.SessionLoot
						end
						function bX.formatLootSummary()
							local ci = bX.pollLootDelta()
							local cj = {}
							for ck, cl in _pr(ci) do
								if cl > 0 then
									local cn = (ck == "_Silver") and "Silver" or ck
									_tin(cj, _sf("%s x%d", cn, cl))
								end
							end
							table.sort(cj)
							return (#cj > 0) and _tcc(cj, " | ") or "none"
						end
						function bX.waitForFreshCharacter(ci, cj)
							local ck = bY() + (ci or 20)
							local cl = cj or b3(bO)
							while bY() < ck and not S.Unloaded do
								local cn = bO and bO.Character
								if cn and cn ~= cl and cn:FindFirstChild("HumanoidRootPart") then
									return cn
								end
								_tkw(0.3)
							end
							return nil
						end
						function bX.waitForSpiredOrRespawn(ci)
							local cj = b3(bO)
							local ck = bY() + (ci or 25)
							local cl = _F
							while bY() < ck and not S.Unloaded do
								local cn = bO and bO.Character
								if cn then
									if bK and bK:HasTag(cn, "Spired") then
										cl = _T
									end
									if cn ~= cj and cn:FindFirstChild("HumanoidRootPart") then
										return cl, cn
									end
								end
								_tkw(0.25)
							end
							return cl, nil
						end
						function bX.callAccountBridge(ci, cj, ck, cl, cn)
							local co = (syn and syn.request) or http_request or request
							if type(co) ~= "function" or not bH then
								return nil, "HTTP request function unavailable"
							end
							local cq = _sf(
								"http://127.0.0.1:%d/%s?Account=%s",
								_tn(ci) or 7963,
								_ts(cj or "GetAccount"),
								bH:UrlEncode(_ts(ck or (bO and bO.Name) or ""))
							)
							for _, cr in _ip(cl or {}) do
								cq = cq .. "&" .. _ts(cr)
							end
							if type(cn) == "string" and #cn >= 6 then
								cq = cq .. "&Password=" .. bH:UrlEncode(cn)
							end
							local ok, cr = _pc(co, { Url = cq, Method = "GET" })
							if not ok or type(cr) ~= "table" then
								return nil, "Request failed"
							end
							local cs = cr.StatusCode or cr.status_code
							if cs and cs ~= 200 then
								return nil, "HTTP " .. _ts(cs)
							end
							return cr.Body or cr.body, nil
						end
					end
					do
						function bX.alertOnce(id, cg, ci, cj)
							local ck = _ts(id) .. ":" .. _ts(cg)
							if S.State.AlertDedupe[ck] then
								return _F
							end
							S.State.AlertDedupe[ck] = bY()
							bZ("Katalyst Alert", ci, cj or 5)
							return _T
						end
						function bX.isAtStartMenu()
							if not bO then
								return _F
							end
							local cg = bO:FindFirstChildOfClass("PlayerGui")
							local ci = cg and cg:FindFirstChild("StartMenu")
							if ci and ci:IsA("ScreenGui") and ci.Enabled then
								return _T
							end
							local cj = b3(bO)
							return cj == nil
						end
						function bX.canSafeToMenu()
							if bA.isInDanger and bA.isInDanger() then
								return _F
							end
							local cg = b3(bO)
							if not cg then
								return _T
							end
							if bK and (bK:HasTag(cg, "Knocked") or bK:HasTag(cg, "Grabbed")) then
								return _F
							end
							return _T
						end
						function bX.waitMenuReady(cg, ci)
							local cj = bY() + (cg or 25)
							while bY() < cj and not (ci and S.Unloaded) do
								if bX.canSafeToMenu() or bX.isAtStartMenu() then
									return _T
								end
								_tkw(0.35)
							end
							return bX.canSafeToMenu()
						end
						function bX.returnToMenuRetry(cg)
							local ci = bY() + (cg or 10)
							if bX.isAtStartMenu() then
								return _T
							end
							while bY() < ci and not S.Unloaded do
								if bX.canSafeToMenu() then
									if bA.returnToMenuSafe then
										_pc(bA.returnToMenuSafe)
									end
								end
								_tkw(0.4)
								if bX.isAtStartMenu() then
									return _T
								end
							end
							return bX.isAtStartMenu()
						end
						function bX.killToMenuSafe()
							if bX.isAtStartMenu() then
								return _T
							end
							bX.stopAllBots(_T)
							local cg = b3(bO)
							bt.NoFallUntil = 0
							local ci = b5(cg)
							if ci then
								_pc(function()
									ci.Health = 0
								end)
							elseif bA.fireFallDamage then
								bA.fireFallDamage({ 999 }, {})
							end
							local cj = bX.waitForFreshCharacter(45, cg)
							if not cj then
								bX.appendLog("safety", "no fresh character after kill, menuing anyway")
							end
							bX.waitMenuReady(25, _T)
							return bX.returnToMenuRetry(10)
						end
						function bX.executeAutoLog(cg)
							bX.appendLog("autolog", cg or "triggered")
							bX.stopAllBots(_T)
							if bQ("SafeServerSound", _T) and bA.playAlertSound then
								bA.playAlertSound("rbxassetid://437475935", 2.5, 1.35, 80)
							end
							if bQ("AutoLogUseKillMenu", _F) then
								_tks(bX.killToMenuSafe)
							else
								_tks(bX.returnToMenuRetry, 10)
							end
						end
						function bX.hasObserveTool(cg)
							if not cg then
								return _F
							end
							local ci = cg.Character
							if ci then
								for _, nm in _ip({ "Observe", "Observing", "Hcai", "MindMage" }) do
									local cj = ci:FindFirstChild(nm)
									if cj and (cj:IsA("Tool") or nm == "Observing") then
										return _T
									end
								end
							end
							local bp = cg:FindFirstChildOfClass("Backpack")
							if bp then
								for _, nm in _ip({ "Observe", "Observing", "Hcai", "MindMage" }) do
									if bp:FindFirstChild(nm) then
										return _T
									end
								end
							end
							return _F
						end
						function bX.isIllusionistDetailed(cg)
							if bX.hasObserveTool(cg) then
								return _T
							end
							if bA.isIllusionist and bA.isIllusionist(cg) then
								return _T
							end
							return _F
						end
						local cg = {
							["Gate"] = _T,
							["Manus Dei"] = _T,
							["Fimbulvetr"] = _T,
							["Snarvindur"] = _T,
							["Snap"] = _T,
							["Observe"] = _T,
							["Phoenix Down"] = _T,
							["Mysterious Artifact"] = _T,
							["Lannis's Amulet"] = _T,
							["Lannis Amulet"] = _T,
							["Philosopher's Stone"] = _T,
							["Abyssal Scream"] = _T,
							["Soul Siphon"] = _T,
						}
						function bX.scanPlayerDangerousTools(ci)
							if not ci or ci == bO then
								return nil
							end
							local cj = ci.Character
							local bp = ci:FindFirstChildOfClass("Backpack")
							for _, ck in _ip({ cj, bp }) do
								if ck then
									for _, cl in _ip(ck:GetChildren()) do
										if cl:IsA("Tool") and cg[cl.Name] then
											return cl.Name
										end
									end
								end
							end
							return nil
						end
						function bX.findNearestIntruder(ci, cj)
							local ck = b4(bO)
							if not ck or not bB then
								return nil, nil
							end
							local cl = ci or 250
							local cn, co = nil, nil
							for _, cq in _ip(bB:GetPlayers()) do
								if cq ~= bO then
									local cr = cj and bA.isAlly and bA.isAlly(cq)
									if not cr then
										local cs = b4(cq)
										if cs then
											local ct = (cs.Position - ck.Position).Magnitude
											if ct <= cl and (co == nil or ct < co) then
												co = ct
												cn = cq
											end
										end
									end
								end
							end
							return cn, co
						end
						function bX.handleModerator(ci, cj)
							if not ci or ci == bO then
								return _F
							end
							if S.State.AlertDedupe["mod_" .. _ts(ci.UserId)] then
								return _F
							end
							S.State.AlertDedupe["mod_" .. _ts(ci.UserId)] = bY()
							local ck = cj or "Moderator"
							bZ("Moderator Detected", ci.Name .. " (" .. ck .. ") — stopping & menuing", 7)
							bX.appendLog("moderator", ci.Name .. " (" .. ck .. ")")
							if type(bX.sendModeratorAlertWebhook) == "function" then
								_tks(bX.sendModeratorAlertWebhook, ci, ck)
							end
							if bQ("SafeServerMenuIntruder", _T) then
								bX.executeAutoLog("Moderator detected: " .. ci.Name)
							end
							return _T
						end
						function bX.processAAGunSound(ci)
							if not ci or not ci:IsA("Sound") then
								return _F
							end
							local cj = _ts(ci.SoundId or "")
							local ck = _ts(bq.SOUND_AA_GUN_ID or "2452480039")
							if not cj:find(ck, 1, _T) then
								return _F
							end
							local cl = os.clock()
							if cl - (S.State.SeenAAGuns[ci] or -math.huge) < 4 then
								return _F
							end
							S.State.SeenAAGuns[ci] = cl
							local cn = b4(bO)
							local co = b9(ci.Parent)
							local cq = (cn and co) and (cn.Position - co).Magnitude or 9999
							local cr = cq <= 35
							local cs = _sf(
								"aa gun sound at %.0fm (%s) -> %s",
								cq,
								_ts(ci.Parent and ci.Parent.Name or "SoundService"),
								cr and "OURS" or "someone else, ignoring"
							)
							bX.appendLog("aagun", cs)
							if cr then
								bZ("AA Gun Alert", cs, 5)
								if bQ("SafeServerMenuIntruder", _T) and bQ("AAGunDetector", _T) then
									bX.executeAutoLog("AA gun sound triggered on us")
								end
							end
							return _T
						end
						function bX.findCaptchaGui()
							if not bO then
								return nil
							end
							local ci = bO:FindFirstChildOfClass("PlayerGui")
							if not ci then
								return nil
							end
							return ci:FindFirstChild("CaptchaLoad") or ci:FindFirstChild("Captcha")
						end
						function bX.checkWitheredText(ci)
							if type(ci) ~= "string" then
								return _F
							end
							if ci:find("withered by the harsh winds", 1, _T) then
								S.State.WitheredDetected = _T
								bX.appendLog("khei", "Withered by harsh winds detected")
								bZ("Khei Alert", "Withered by the harsh winds detected!", 5)
								return _T
							end
							return _F
						end
						function bX.getNetworkPingMs()
							if bW then
								local ci = bW:FindFirstChild("Network")
								local cj = ci and ci:FindFirstChild("ServerStatsItem")
								local ck = cj and cj:FindFirstChild("Data Ping")
								if ck and type(ck.GetValue) == "function" then
									local ok, v = _pc(ck.GetValue, ck)
									if ok and type(v) == "number" then
										return v
									end
								end
							end
							if bO and type(bO.GetNetworkPing) == "function" then
								local ok, p = _pc(bO.GetNetworkPing, bO)
								if ok and type(p) == "number" then
									return p * 1000
								end
							end
							return 0
						end
						function bX.checkPingSpike()
							local ci = bX.getNetworkPingMs()
							local cj = S.State.LastPingSample or ci
							S.State.LastPingSample = ci
							local ck = _tn(bQ("PingSpikeThreshold", 350)) or 350
							if bQ("PingSpikeAlert", _F) and ci >= ck and cj < ck then
								local cl = _sf("ping spiked to %.0fms from %.0fms", ci, cj)
								bX.appendLog("network", cl)
								bZ("Ping Spike", cl, 4)
								if type(bX.sendPingSpikeWebhook) == "function" then
									_tks(bX.sendPingSpikeWebhook, ci, cj)
								end
							end
							return ci
						end
						function bX.bindDisconnectErrorWatcher()
							if S.State._ErrorWatcherBound or not bN then
								return
							end
							S.State._ErrorWatcherBound = _T
							if bN.ErrorMessageChanged then
								b0(bN.ErrorMessageChanged:Connect(function(ci)
									if S.Unloaded then
										return
									end
									if type(ci) == "string" and #ci > 0 then
										bX.appendLog("disconnect", "ErrorMessageChanged: " .. ci)
										if bQ("AutoRejoinOnError", _F) and bG and bO then
											_tkd(2, function()
												if not S.Unloaded then
													_pc(function()
														bG:Teleport(game.PlaceId, bO)
													end)
												end
											end)
										end
									end
								end))
							end
						end
						function bX.stepSafetyMonitor()
							if S.Unloaded then
								return
							end
							if bQ("CaptchaAlert", _T) then
								local ci = bX.findCaptchaGui()
								if ci and not S.State.CaptchaDetected then
									S.State.CaptchaDetected = _T
									bX.stopAllBots(_T)
									if bA.playAlertSound then
										bA.playAlertSound("rbxassetid://437475935", 3, 1.2, 80)
									end
									bZ("Captcha Detected", "Captcha GUI opened — bots paused!", 8)
								elseif not ci then
									S.State.CaptchaDetected = _F
								end
							end
							bX.checkPingSpike()
							local ci = bQ("SafeServer", _F)
							local cj = bQ("AutoLogOnNewPlayer", _F)
							local ck = bQ("AutoLogOnIllusionist", _F)
							local cl = bQ("WebhookLogDangerItems", _F)
							if not (ci or cj or ck or cl or bQ("DayFarm", _F)) then
								return
							end
							if ci then
								local cn = b5(b3(bO))
								if cn and cn.MaxHealth > 0 and cn.Health > 0 then
									local co = _mf((cn.Health / cn.MaxHealth) * 100)
									local cq = _tn(bQ("LowHealthPercent", bQ("DangerHealth", 70))) or 70
									if co <= cq and not bX.isAtStartMenu() then
										if
											bX.alertOnce(
												"lowhp",
												_ts(_mf(co / 5)),
												_sf("Low HP (%d%%) — auto-menuing", co),
												4
											)
										then
											if bQ("SafeServerMenuIntruder", _T) then
												bX.executeAutoLog(_sf("Low HP (%d%%)", co))
												return
											end
										end
									end
								end
							end
							if bB then
								for _, cn in _ip(bB:GetPlayers()) do
									if cn ~= bO then
										if bQ("ModeratorDetector", _T) and bA.isModerator then
											local co = bA.isModerator(cn)
											if co then
												bX.handleModerator(cn, co)
												return
											end
										end
										if
											(ck or (ci and bQ("SkipIllusionist", _T))) and bX.isIllusionistDetailed(cn)
										then
											if
												bX.alertOnce(
													"illu_" .. _ts(cn.UserId),
													"detected",
													cn.Name .. " is an Illusionist",
													5
												)
											then
												if type(bX.sendIllusionistAlertWebhook) == "function" then
													_tks(bX.sendIllusionistAlertWebhook, cn)
												end
												if ck then
													bX.executeAutoLog("Illusionist detected: " .. cn.Name)
													return
												end
											end
										end
										if cl then
											local co = bX.scanPlayerDangerousTools(cn)
											if co and not S.State.SeenDangerousTools[_ts(cn.UserId) .. ":" .. co] then
												S.State.SeenDangerousTools[_ts(cn.UserId) .. ":" .. co] = _T
												if type(bX.sendDangerousItemWebhook) == "function" then
													_tks(bX.sendDangerousItemWebhook, cn, co)
												end
											end
										end
										if
											cj
											and not (bA.isAlly and bA.isAlly(cn))
											and not S.State.BlockedPlayerIds[cn.UserId]
										then
											bX.executeAutoLog("New non-ally player joined: " .. cn.Name)
											return
										end
									end
								end
							end
							if bQ("DayFarm", _F) and not bX.isAtStartMenu() then
								local cn = _tn(bQ("DayFarmRange", 450)) or 450
								local co = bQ("DayFarmIgnoreFriends", _T)
								local cq, cr = bX.findNearestIntruder(cn, co)
								if cq then
									if bQ("DayFarmMode", "Legit") == "Blatant" then
										bX.executeAutoLog("DayFarm blatant mode: intruder " .. cq.Name)
									elseif
										bX.alertOnce(
											"dayintruder_" .. _ts(cq.UserId),
											"near",
											_sf("%s came within %.0f studs", cq.Name, cr or 0),
											4
										)
									then
										if type(bX.sendIntruderAlertWebhook) == "function" then
											_tks(bX.sendIntruderAlertWebhook, cq, cr or 0)
										end
									end
								end
							end
						end
						function bX.bindPlayerLifecycleWatchers()
							if S.State.Mod6PlayerWatchersBound then
								return
							end
							S.State.Mod6PlayerWatchersBound = _T
							if bB then
								b0(bB.PlayerAdded:Connect(function(ci)
									if S.Unloaded then
										return
									end
									if
										bQ("WebhookLogJoinLeave", _F)
										and type(bX.sendJoinLeaveWebhook) == "function"
									then
										_tks(bX.sendJoinLeaveWebhook, "join", ci, nil)
									end
									if bQ("AutoLogOnNewPlayer", _F) and not (bA.isAlly and bA.isAlly(ci)) then
										bX.executeAutoLog("PlayerAdded: " .. ci.Name)
									end
								end))
								b0(bB.PlayerRemoving:Connect(function(ci)
									if S.Unloaded then
										return
									end
									if
										bQ("WebhookLogJoinLeave", _F)
										and type(bX.sendJoinLeaveWebhook) == "function"
									then
										_tks(bX.sendJoinLeaveWebhook, "leave", ci, nil)
									end
								end))
							end
							if bL then
								b0(bL.DescendantAdded:Connect(function(ci)
									if not S.Unloaded and bQ("AAGunDetector", _T) then
										bX.processAAGunSound(ci)
									end
								end))
							end
						end
					end
					do
						local cg = bX.PersistentData
						local ci = "KatalystHub/RogueLineage/blacklisted_servers.json"
						local cj = "KatalystHub/RogueLineage/private_servers.json"
						local ck = {
							[3541961102] = "Gaia",
							[3541987450] = "Khei",
							[4597639767] = "Private",
							[5208655184] = "Rogue Lineage",
							[5583699265] = "Hub",
							[12687102410] = "Khei/Event",
						}
						function bX.getRealmName(cl)
							local cn = _tn(cl or (game and game.PlaceId)) or 0
							return ck[cn] or ("Place " .. _ts(cn))
						end
						function bX.isKheiPlace()
							return game and (game.PlaceId == 3541987450 or game.PlaceId == 12687102410)
						end
						function bX.isInCastleRockAltitude()
							local cl = b4(bO)
							return cl ~= nil and cl.Position.Y > 3600
						end
						function bX.minutesSince(cl)
							local cn = _mx(0, _mf((os.clock() - (cl or S.State.ServerJoinClock or os.clock())) / 60))
							return cn
						end
						function bX.formatMinutesAgo(cl)
							return _ts(bX.minutesSince(cl)) .. "m"
						end
						function bX.getCastleRockCooldownRemaining()
							local cl = bX.getScriptState()
							if type(cl) == "table" and type(cl.castleRock) == "table" then
								local cn = _tn(cl.castleRock.lastSuccess)
								if cn then
									return _mx(0, 1800 - (os.time() - cn))
								end
							end
							return 0
						end
						function bX.markCastleRockLooted()
							local cl = bX.getScriptState()
							cl.castleRock = cl.castleRock or {}
							cl.castleRock.lastSuccess = os.time()
							bX.saveScriptState(cl)
							return cl.castleRock.lastSuccess
						end
						function bX.getPlayerRegionCode(cl)
							if S.State.ServerRegionCache and not cl then
								return S.State.ServerRegionCache
							end
							local _, cn = "Unknown", "Unknown"
							if bA.getServerNameAndRegion then
								local co, sn, sr = _pc(bA.getServerNameAndRegion)
								if co and sr and sr ~= "Unknown" then
									cn = sr
								end
							end
							local co = nil
							if bT and bO and type(bT.GetCountryRegionForPlayerAsync) == "function" then
								local cq, cr = _pc(bT.GetCountryRegionForPlayerAsync, bT, bO)
								if cq and type(cr) == "string" and #cr > 0 then
									co = cr
								end
							end
							local cq = (cn ~= "Unknown") and (co and (cn .. " (" .. co .. ")") or cn)
								or (co or "Unknown")
							S.State.ServerRegionCache = cq
							return cq
						end
						function bX.getServerAgeSeconds()
							if
								workspace
								and type(workspace.DistributedGameTime) == "number"
								and workspace.DistributedGameTime > 0
							then
								return _mf(workspace.DistributedGameTime)
							end
							return _mf(os.clock() - (S.State.ServerJoinClock or os.clock()))
						end
						function bX.getServerInfoSummary()
							local cl, cn = "Unknown", "Unknown"
							if bA.getServerNameAndRegion then
								local co, n, r = _pc(bA.getServerNameAndRegion)
								if co then
									cl = n or cl
									cn = r or cn
								end
							end
							if cn == "Unknown" then
								cn = bX.getPlayerRegionCode(_F)
							end
							local co = bX.getServerAgeSeconds()
							local cq = _mf(co / 3600)
							local cr = _mf((co % 3600) / 60)
							local cs = bB and #bB:GetPlayers() or 0
							local ct = bB and bB.MaxPlayers or 23
							local cu = bX.refreshDaysSurvivedCache()
							return {
								realm = bX.getRealmName(),
								serverName = cl,
								serverRegion = cn,
								jobId = game and _ts(game.JobId) or "",
								placeId = game and _tn(game.PlaceId) or 0,
								ageSeconds = co,
								ageFormatted = _sf("%dh %dm", cq, cr),
								sessionMinutes = bX.formatMinutesAgo(S.State.ServerJoinClock),
								playerCount = cs,
								maxPlayers = ct,
								daysSurvived = cu,
								pingMs = _mf(bX.getNetworkPingMs()),
								castleCooldownSec = bX.getCastleRockCooldownRemaining(),
							}
						end
						function bX.loadServerBlacklist()
							if type(isfile) == "function" and type(readfile) == "function" and isfile(ci) and bH then
								local cl, cn = _pc(readfile, ci)
								if cl and type(cn) == "string" and #cn > 0 then
									local co, cq = _pc(bH.JSONDecode, bH, cn)
									if co and type(cq) == "table" then
										S.State.BlacklistedServers = cq
									end
								end
							end
							local cl = os.time()
							for i = #S.State.BlacklistedServers, 1, -1 do
								local cn = S.State.BlacklistedServers[i]
								if type(cn) ~= "table" or (cn.expiresAt and cn.expiresAt <= cl) then
									_trm(S.State.BlacklistedServers, i)
								end
							end
							return S.State.BlacklistedServers
						end
						function bX.saveServerBlacklist()
							if type(writefile) == "function" and bH then
								local cl, cn = _pc(bH.JSONEncode, bH, S.State.BlacklistedServers)
								if cl and type(cn) == "string" then
									_pc(writefile, ci, cn)
								end
							end
						end
						function bX.isServerBlacklisted(cl)
							if type(cl) ~= "string" or #cl == 0 then
								return _F
							end
							local cn = os.time()
							for _, co in _ip(S.State.BlacklistedServers) do
								if co.id == cl and (not co.expiresAt or co.expiresAt > cn) then
									return _T
								end
							end
							return _F
						end
						function bX.blacklistServer(cl, cn)
							local co = _ts(cl or (game and game.JobId) or "")
							if #co == 0 then
								return _F
							end
							local cq = _tn(cn) or ((_tn(bQ("BlacklistDurationMin", 30)) or 30) * 60)
							local cr = os.time() + _mx(60, cq)
							for _, cs in _ip(S.State.BlacklistedServers) do
								if cs.id == co then
									cs.expiresAt = cr
									bX.saveServerBlacklist()
									return _T
								end
							end
							_tin(S.State.BlacklistedServers, { id = co, addedAt = os.time(), expiresAt = cr })
							bX.saveServerBlacklist()
							return _T
						end
						function bX.clearServerBlacklist()
							table.clear(S.State.BlacklistedServers)
							bX.saveServerBlacklist()
							return _T
						end
						function bX.parseServerInviteLink(cl)
							if type(cl) ~= "string" then
								return nil, nil
							end
							local cn = cl:match("^%s*(.-)%s*$")
							local co = cn:match("gameInstanceId=([%x%-]+)")
							if not co then
								co = cn:match("([%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+)")
							end
							if not co or #co < 16 then
								return nil, nil
							end
							local cq = _tn(cn:match("placeId=(%d+)")) or (game and game.PlaceId) or 0
							return cq, co
						end
						function bX.joinByPlaceAndJob(cl, cn)
							if type(cn) ~= "string" or #cn == 0 then
								return _F
							end
							local co = _tn(cl) or (game and game.PlaceId) or 0
							if co == (game and game.PlaceId) and bA.joinPublicServerRemote then
								return bA.joinPublicServerRemote(cn)
							end
							if bG and bO then
								local ok = _pc(bG.TeleportToPlaceInstance, bG, co, cn, bO)
								return ok
							end
							return _F
						end
						function bX.fetchPublicServers(cl, cn, co)
							if not game or not bH then
								return nil, "Game/HttpService unavailable"
							end
							local cq = _tn(cl or game.PlaceId) or 0
							local cr = (cn == "Desc") and "Desc" or "Asc"
							local cs = bQ("ServerHopExcludeFull", _T) and "true" or "false"
							local ct = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=%s&limit=100%s",
								cq,
								cr,
								cs,
								(type(co) == "string" and #co > 0) and ("&cursor=" .. bH:UrlEncode(co)) or ""
							)
							local ok, cu = _pc(game.HttpGet, game, ct)
							if not ok or type(cu) ~= "string" then
								local cv = (syn and syn.request) or http_request or request
								if type(cv) == "function" then
									local cw, cx = _pc(cv, { Url = ct, Method = "GET" })
									if cw and type(cx) == "table" and type(cx.Body) == "string" then
										cu = cx.Body
										ok = _T
									end
								end
							end
							if not ok or type(cu) ~= "string" then
								return nil, "HTTP request failed"
							end
							local cv, cw = _pc(bH.JSONDecode, bH, cu)
							if not cv or type(cw) ~= "table" then
								return nil, "JSON decode failed"
							end
							return cw, nil
						end
						function bX.hopServerAdvanced(cl, cn, co)
							local cq = type(co) == "table" and co or {}
							local cr = cl or bQ("HopTo", "Random")
							local cs = (cr == "Fullest" or cr == "Largest") and "Desc" or "Asc"
							local ct = _tn(cq.minPlayers or bQ("MinPlayersInServer", 1)) or 0
							local cu = _tn(cq.maxPlayers or bQ("ServerHopMaxPlayers", 22)) or 23
							local cv = _tn(cq.maxPing or bQ("ServerHopMaxPing", 350)) or 9999
							local cw = _tn(cq.maxPages) or 2
							local cx = {}
							local cy = nil
							for _ = 1, cw do
								local cz, cA = bX.fetchPublicServers(cq.placeId, cs, cy)
								if not cz or type(cz.data) ~= "table" then
									if #cx == 0 then
										bZ("Server Sniper", "Failed to query servers: " .. _ts(cA), 3)
										return _F
									end
									break
								end
								for _, cB in _ip(cz.data) do
									local cC = cB.id
									local cD = _tn(cB.playing) or 0
									local cE = _tn(cB.maxPlayers) or 23
									local cF = _tn(cB.ping) or 0
									if cC and cC ~= (game and game.JobId) and cD >= ct and cD <= _mn(cu, cE - 1) then
										if cF <= cv and not bX.isServerBlacklisted(cC) then
											if not (cn and bt.RecentHops and bt.RecentHops[cC]) then
												_tin(cx, cB)
											end
										end
									end
								end
								cy = cz.nextPageCursor
								if not cy or #cx >= 25 then
									break
								end
							end
							if #cx == 0 then
								bZ("Server Sniper", "No matching server found (try relaxing filters)", 3)
								return _F
							end
							if cr == "Lowest Ping" then
								table.sort(cx, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							elseif cr == "Smallest" then
								table.sort(cx, function(a, b)
									return (_tn(a.playing) or 99) < (_tn(b.playing) or 99)
								end)
							elseif cr == "Fullest" or cr == "Largest" then
								table.sort(cx, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
							end
							local cz = (cr == "Random") and cx[math.random(1, #cx)] or cx[1]
							if bt.RecentHops then
								bt.RecentHops[cz.id] = bY()
							end
							if
								bQ("QueueOnTeleportEnabled", _F)
								and type(bt.QueueScriptSource) == "string"
								and #bt.QueueScriptSource > 0
							then
								bX.setupQueueOnTeleport(bt.QueueScriptSource)
							end
							bZ(
								"Server Sniper",
								_sf(
									"Joining %s (%d/%d players, %dms)",
									_ssb(cz.id, 1, 8),
									cz.playing or 0,
									cz.maxPlayers or 23,
									cz.ping or 0
								),
								3
							)
							return bX.joinByPlaceAndJob(cq.placeId or (game and game.PlaceId), cz.id)
						end
						function bX.saveSpotAndRejoin()
							local cl = b4(bO)
							if cl then
								local cf = cl.CFrame
								cg.setJSON(
									"rejoin_spot",
									{ placeId = game and game.PlaceId or 0, pos = { cf.X, cf.Y, cf.Z }, savedAt = os.time() }
								)
							end
							if game and #_ts(game.JobId) > 0 then
								return bX.joinByPlaceAndJob(game.PlaceId, game.JobId)
							end
							if bG and bO then
								return _pc(bG.Teleport, bG, game.PlaceId, bO)
							end
							return _F
						end
						function bX.restoreSavedSpotIfPresent()
							local cl = cg.getJSON("rejoin_spot", nil)
							if type(cl) ~= "table" or type(cl.pos) ~= "table" then
								return _F
							end
							if (os.time() - (_tn(cl.savedAt) or 0)) > 180 or cl.placeId ~= (game and game.PlaceId) then
								cg.remove("rejoin_spot")
								return _F
							end
							cg.remove("rejoin_spot")
							local cn = b4(bO)
							if cn and bA.teleportRoot then
								bA.teleportRoot(_cf(cl.pos[1], cl.pos[2], cl.pos[3]))
								return _T
							end
							return _F
						end
						function bX.loadPrivateServers()
							if type(isfile) == "function" and type(readfile) == "function" and isfile(cj) and bH then
								local cl, cn = _pc(readfile, cj)
								if cl and type(cn) == "string" and #cn > 0 then
									local co, cq = _pc(bH.JSONDecode, bH, cn)
									if co and type(cq) == "table" then
										S.State.PrivateServersList = cq
									end
								end
							end
							return S.State.PrivateServersList
						end
						function bX.savePrivateServerEntry(cl, cn)
							if type(cn) ~= "string" or #cn == 0 then
								return _F
							end
							local co = (type(cl) == "string" and #cl > 0) and cl or ("PS_" .. _ssb(cn, 1, 6))
							S.State.PrivateServersList[co] = cn
							if type(writefile) == "function" and bH then
								local cq, cr = _pc(bH.JSONEncode, bH, S.State.PrivateServersList)
								if cq and type(cr) == "string" then
									_pc(writefile, cj, cr)
								end
							end
							return _T
						end
						function bX.setupQueueOnTeleport(cl)
							local cn = (type(queue_on_teleport) == "function" and queue_on_teleport)
								or (type(queueonteleport) == "function" and queueonteleport)
								or (syn and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
							if type(cl) ~= "string" or #cl == 0 or type(cn) ~= "function" then
								return _F
							end
							return _pc(cn, cl)
						end
						bX.loadServerBlacklist()
						bX.loadPrivateServers()
					end
					do
						function bX.sanitizePlayerNames(cg)
							local ci = _ts(cg or "")
							if not bB then
								return ci
							end
							for _, cj in _ip(bB:GetPlayers()) do
								local ck = (cj == bO) and "me" or "a player"
								for _, nm in _ip({ cj.Name, cj.DisplayName }) do
									if type(nm) == "string" and #nm >= 3 then
										local cl = nm:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1")
										ci = ci:gsub(cl, ck)
									end
								end
							end
							return ci
						end
						function bX.newEmbedLineBuilder(cg)
							local ci = { lines = {}, length = 0, limit = _tn(cg) or 2400 }
							function ci:addLine(cj)
								local ck = _ts(cj or "")
								if self.length + #ck + 1 > self.limit then
									return _F
								end
								self.length = self.length + #ck + 1
								_tin(self.lines, ck)
								return _T
							end
							function ci:build()
								return _tcc(self.lines, "\n")
							end
							return ci
						end
						function bX.validateWebhookUrl(cg)
							if type(cg) ~= "string" or #cg == 0 then
								return _F
							end
							return cg:match("^https://discord%.com/api/webhooks/%d+/%S+$") ~= nil
								or cg:match("^https://discordapp%.com/api/webhooks/%d+/%S+$") ~= nil
						end
						function bX.sendFormattedWebhook(cg, ci, cj, ck)
							local cl = _ts(bQ("WebhookURL", "") or "")
							if not bX.validateWebhookUrl(cl) then
								return _F
							end
							local cn = (syn and syn.request) or http_request or request
							if type(cn) ~= "function" or not bH then
								return _F
							end
							local co = _ts(ci or "")
							if bQ("WebhookSanitizeNames", _F) then
								co = bX.sanitizePlayerNames(co)
							end
							if #co > 2400 then
								co = _ssb(co, 1, 2380) .. "\n...(truncated)"
							end
							local cq = bX.getServerInfoSummary()
							local cr = _ts(bQ("WebhookAlertPing", "") or "")
							local cs = _ts(bQ("WebhookUsername", "Katalyst") or "Katalyst")
							if #cs == 0 then
								cs = "Katalyst"
							end
							local ct = type(ck) == "table" and ck or {}
							_tin(
								ct,
								{
									name = "Server",
									value = _sf(
										"`%s` | `%s (%s)`\nJobId: `%s` | Players: `%d/%d`",
										cq.realm,
										cq.serverName,
										cq.serverRegion,
										cq.jobId,
										cq.playerCount,
										cq.maxPlayers
									),
									inline = _F,
								}
							)
							if bQ("WebhookIncludeSlotInfo", _T) then
								local cu = bX.getSlotMetadata(bO)
								local cv = bQ("WebhookSanitizeNames", _F) and "Hidden Slot" or cu.rogueName
								_tin(
									ct,
									{
										name = "Slot",
										value = _sf(
											"`%s` | `%s` | `%s` | Days: `%d` | Lives: `%d` | Silver: `%d`",
											cv,
											cu.race,
											cu.className,
											cu.days,
											cu.lives,
											cu.silver
										),
										inline = _F,
									}
								)
							end
							local cu = {
								username = cs,
								content = (#cr > 0) and cr or nil,
								embeds = {
									{
										title = _ts(cg or "Katalyst Alert"),
										description = co,
										color = _tn(cj) or 12788040,
										fields = ct,
										footer = {
											text = _sf(
												"Katalyst Rogue Lineage | Ping %dms | Age %s",
												cq.pingMs,
												cq.ageFormatted
											),
										},
									},
								},
							}
							local cv, cw = _pc(bH.JSONEncode, bH, cu)
							if not cv or type(cw) ~= "string" then
								return _F
							end
							local ok = _pc(
								cn,
								{ Url = cl, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = cw }
							)
							return ok
						end
						function bX.sendModeratorAlertWebhook(cg, ci)
							return bX.sendFormattedWebhook(
								"Moderator Detected",
								_sf(
									"**%s** (`%d`) flagged as **%s**. Stopping bots & returning to menu.",
									cg.Name,
									cg.UserId,
									_ts(ci)
								),
								15158332
							)
						end
						function bX.sendIllusionistAlertWebhook(cg)
							return bX.sendFormattedWebhook(
								"Illusionist Detected",
								_sf("**%s** (`%d`) has Observe / MindMage in server.", cg.Name, cg.UserId),
								10181046
							)
						end
						function bX.sendIntruderAlertWebhook(cg, ci)
							return bX.sendFormattedWebhook(
								"Proximity Intruder",
								_sf("**%s** (`%d`) came too close (`%.0f` studs).", cg.Name, cg.UserId, _tn(ci) or 0),
								15105570
							)
						end
						function bX.sendDangerousItemWebhook(cg, ci)
							return bX.sendFormattedWebhook(
								"Dangerous Item Spotted",
								_sf("**%s** (`%d`) has dangerous item: **%s**", cg.Name, cg.UserId, _ts(ci)),
								15158332
							)
						end
						function bX.sendPingSpikeWebhook(cg, ci)
							return bX.sendFormattedWebhook(
								"Network Ping Spike",
								_sf("Ping spiked to `%.0fms` from `%.0fms`.", _tn(cg) or 0, _tn(ci) or 0),
								15844367
							)
						end
						function bX.sendJoinLeaveWebhook(cg, ci, cj)
							local ck = (cg == "leave") and "left the server" or "joined the server"
							local cl =
								_sf("**%s** (`%d`) %s.%s", ci.Name, ci.UserId, ck, cj and ("\n" .. _ts(cj)) or "")
							return bX.sendFormattedWebhook(
								(cg == "leave") and "Player Left" or "Player Joined",
								cl,
								(cg == "leave") and 9807270 or 3066993
							)
						end
						function bX.sendServerSnapshotWebhook()
							local cg = bX.newEmbedLineBuilder(2200)
							cg:addLine("**Session Loot:** " .. bX.formatLootSummary())
							if bB then
								local ci = {}
								for _, p in _ip(bB:GetPlayers()) do
									local cj = bX.getSlotMetadata(p)
									local ck = {}
									if bX.isIllusionistDetailed(p) then
										_tin(ck, "Illusionist")
									end
									if bA.isAlly and bA.isAlly(p) and p ~= bO then
										_tin(ck, "Ally")
									end
									local cl = (#ck > 0) and (" [" .. _tcc(ck, ", ") .. "]") or ""
									_tin(
										ci,
										_sf("- `%s` (%s | %s | %dd)%s", p.Name, cj.race, cj.className, cj.days, cl)
									)
								end
								cg:addLine("**Players in Server (" .. _ts(#ci) .. "):**")
								for _, ln in _ip(ci) do
									if not cg:addLine(ln) then
										break
									end
								end
							end
							return bX.sendFormattedWebhook("Server Snapshot", cg:build(), 3447003)
						end
					end
					do
						function bX.isInDialogue()
							if not bO then
								return _F
							end
							local cg = bO:FindFirstChildOfClass("PlayerGui")
							local ci = cg and cg:FindFirstChild("DialogueGui")
							local cj = ci and ci:FindFirstChild("DialogueFrame")
							return cj ~= nil and cj.Visible == _T
						end
						function bX.bindDialogueRemoteWatcher()
							if S.State._DialogueWatcherBound or not bC then
								return
							end
							S.State._DialogueWatcherBound = _T
							local cg = bC:FindFirstChild("Requests")
							if not cg then
								return
							end
							local ci = cg:FindFirstChild("Dialogue")
							if ci and ci:IsA("RemoteEvent") then
								b0(
									ci.OnClientEvent:Connect(function(cj)
										if S.Unloaded or type(cj) ~= "table" then
											return
										end
										_tin(
											S.State.RecentDialogueLines,
											1,
											{
												at = bY(),
												msg = cj.msg or cj.text or "",
												speaker = cj.speaker or cj.name or "",
												choices = cj.choices,
											}
										)
										while #S.State.RecentDialogueLines > 20 do
											_trm(S.State.RecentDialogueLines)
										end
										if type(cj.msg) == "string" then
											bX.checkWitheredText(cj.msg)
										end
									end),
									S.State.Mod6DialogueConns
								)
							end
						end
						function bX.exitDialogueLoop(cg)
							if not bX.isInDialogue() then
								return _T
							end
							local ci = 0
							while bX.isInDialogue() and ci < 4 and not S.Unloaded do
								ci = ci + 1
								bX.appendLog("dialogue", _sf("exit dialogue (%s, attempt %d)", _ts(cg or "manual"), ci))
								if bA.fireDialogue then
									_pc(bA.fireDialogue, _T)
								end
								local cj = 0
								while bX.isInDialogue() and cj < 0.8 and not S.Unloaded do
									_tkw(0.1)
									cj = cj + 0.1
								end
							end
							return not bX.isInDialogue()
						end
						function bX.findNpcByName(cg, ci)
							local cj = workspace and workspace:FindFirstChild("NPCs")
							if not cj or type(cg) ~= "string" then
								return nil, nil, nil
							end
							local ck = b4(bO)
							local cl, cn, co = nil, nil, nil
							local cq = _slw(cg)
							for _, cr in _ip(cj:GetChildren()) do
								if _slw(cr.Name):find(cq, 1, _T) then
									local cs = b9(cr)
									local ct = (ck and cs) and (cs - ck.Position).Magnitude or 0
									if (not ci or ct <= ci) and (co == nil or ct < co) then
										cl = cr
										cn = cs
										co = ct
									end
								end
							end
							return cl, cn, co
						end
						function bX.getYaaldaPos()
							local _, cg = bX.findNpcByName("Yaalda")
							return cg
						end
						function bX.getTheYetiPos()
							local _, cg = bX.findNpcByName("The Yeti")
							return cg
						end
						function bX.getPurityNpc(cg)
							local ci, _, cj = bX.findNpcByName("Purity", cg or 20)
							return ci, cj
						end
						function bX.getDorminApproachWaypoints()
							return { _vn(2955, 257, -26), _vn(2848, 256, 73), _vn(2852, 287, 76) }
						end
						function bX.interactWithDormin()
							local cg, ci = bX.findNpcByName("Dormin", 40)
							if not cg then
								return _F, "Dormin not within 40 studs"
							end
							if bA.fireDetectorOrPrompt then
								bA.fireDetectorOrPrompt(cg)
							end
							_tkd(0.25, function()
								if bA.fireDialogue then
									bA.fireDialogue("Of course.")
								end
							end)
							return _T, ci
						end
						function bX.buyItemOnce(cg)
							local ci = bA.findRequestRemote
								and (
									bA.findRequestRemote("Purchase")
									or bA.findRequestRemote("Buy")
									or bA.findRequestRemote("BuyItem")
								)
							if ci then
								if ci:IsA("RemoteFunction") then
									local ok, cj = _pc(ci.InvokeServer, ci, cg)
									return ok and cj ~= _F
								elseif ci:IsA("RemoteEvent") then
									local ok = _pc(ci.FireServer, ci, cg)
									return ok
								end
							end
							if bA.fireDialogue then
								return bA.fireDialogue(_ts(cg))
							end
							return _F
						end
						function bX.batchBuyItem(cg, ci)
							local cj = _ts(cg or ""):match("^%s*(.-)%s*$")
							if #cj == 0 then
								return _F
							end
							if _slw(cj) == "silver" then
								return bX.buyItemOnce(_tn(ci) or 0)
							end
							local ck = _mx(1, _mf(_tn(ci) or 1))
							local cl = 0
							for i = 1, ck do
								if S.Unloaded then
									break
								end
								if not bX.buyItemOnce(cj) then
									break
								end
								cl = cl + 1
								if i < ck then
									_tkw(0.25)
								end
							end
							return cl > 0, cl
						end
						function bX.sellWithInventoryVerify(cg, ci)
							if not cg then
								return _F
							end
							local function cj()
								local ck = bX.countBackpackItems()
								local cl = 0
								for _, n in _pr(ck) do
									cl = cl + n
								end
								return cl
							end
							local ck = cj()
							local cl = 0
							while cl < 3 and not S.Unloaded do
								cl = cl + 1
								if bA.fireDetectorOrPrompt then
									bA.fireDetectorOrPrompt(cg)
								end
								_tkw(0.25)
								if bA.fireDialogue and ci then
									bA.fireDialogue(ci)
								end
								_tkw(0.3)
								if cj() < ck then
									return _T
								end
							end
							bX.appendLog(
								"merchant",
								_sf(
									"sale via %s did not reduce inventory (%d) - name/dialogue may be wrong",
									_ts(cg.Name),
									cj()
								)
							)
							return _F
						end
						function bX.setInnInCurrentTown(cg)
							local ci, _, cj = bX.findNpcByName("Inn Keeper", 120)
							if not ci then
								bZ("Set Inn", "No Inn Keeper nearby — be in " .. _ts(cg or "the town") .. " first", 3)
								return _F
							end
							bX.appendLog("inn", _sf("Set Inn -> %s (%.0f studs)", _ts(cg or ci.Name), cj or 0))
							if bA.fireDetectorOrPrompt then
								bA.fireDetectorOrPrompt(ci)
							end
							_tkd(0.25, function()
								if bA.fireDialogue then
									bA.fireDialogue("Sure.")
								end
							end)
							bZ("Set Inn", "Interacted with Inn Keeper near " .. _ts(cg or "current town"), 3)
							return _T
						end
						function bX.cureAtNearbyDoctor()
							local cg, _, ci = bX.findNpcByName("Doctor", 80)
							if not cg then
								cg, _, ci = bX.findNpcByName("Healer", 80)
							end
							if not cg then
								bZ("Doctor Helper", "No Doctor / Healer NPC within 80 studs", 3)
								return _F
							end
							if bA.fireDetectorOrPrompt then
								bA.fireDetectorOrPrompt(cg)
							end
							_tkd(0.25, function()
								if bA.fireDialogue then
									bA.fireDialogue("Heal me.")
								end
							end)
							bZ("Doctor Helper", _sf("Interacted with %s (%.0f studs)", cg.Name, ci or 0), 3)
							return _T
						end
						function bX.findTurnipTool()
							return b_("Turnip", bO)
						end
						function bX.findWeaponTrainerSkill(cg)
							if not bO then
								return nil
							end
							local bp = bO:FindFirstChildOfClass("Backpack")
							if not bp then
								return nil
							end
							local ci = "Action Surge"
							if cg == "Dagger" then
								ci = "Owl Slash"
							elseif cg == "Rapier" then
								ci = "Dagger Throw"
							end
							for _, cj in _ip(bp:GetChildren()) do
								if cj:IsA("Tool") and cj.Name == ci then
									return cj
								end
							end
							return nil
						end
						function bX.isScrollName(cg)
							if type(cg) ~= "string" then
								return _F
							end
							if cg:find("Scroll of ", 1, _T) ~= nil then
								return _T
							end
							for _, ci in _ip(bz.ScrollSpells or {}) do
								if cg == ci or cg == ("Scroll of " .. ci) then
									return _T
								end
							end
							return _F
						end
						function bX.classifyTrinketFull(cg)
							local ci, cj = nil, 0
							if bA.identifyTrinket then
								ci, cj = bA.identifyTrinket(cg)
							end
							if not ci then
								return nil
							end
							local ck =
								{ [1] = "Junk", [2] = "Common", [3] = "Gem", [4] = "Rare/Scroll", [5] = "Mythic/Artifact" }
							local cl = {
								[2] = _cr(210, 210, 210),
								[3] = _cr(90, 200, 255),
								[4] = _cr(185, 115, 255),
								[5] = _cr(255, 195, 65),
							}
							return { name = ci, rarity = ck[cj] or "Common", zindex = cj, color = cl[cj]
								or _cr(255, 215, 70) }
						end
						function bX.compareBagSnapshot(cg, ci)
							if not bH or type(cg) ~= "string" then
								return _T
							end
							local ok, cj = _pc(bH.JSONDecode, bH, cg)
							if not ok or type(cj) ~= "table" then
								return _T
							end
							local ck = {}
							for _, cl in _ip(cj) do
								ck[cl] = (ck[cl] or 0) + 1
							end
							for k, v in _pr(ci or {}) do
								if ck[k] ~= v then
									return _F
								end
								ck[k] = nil
							end
							return next(ck) == nil
						end
						function bX.areGachaStopRollsMatched()
							local cg = bX.getSlotMetadata(bO)
							local ci = bt.GachaStopRolls or {}
							local cj = _F
							for ck, cl in _pr(ci) do
								if cl then
									cj = _T
									if _slw(cg.race) == _slw(ck) then
										return _T, ck
									end
								end
							end
							return not cj, cg.race
						end
						function bX.markOrderlyQuestsForJagen()
							local cg = { "ScroomTurnIn", "LostChild", "PotionDelivery", "DoctorAid", "InnGuard" }
							local ci = _F
							for _, q in _ip(cg) do
								if not S.State.OrderlyQuestsDone[q] then
									S.State.OrderlyQuestsDone[q] = _T
									ci = _T
								end
							end
							if ci then
								bX.appendLog("prog", "orderly quests marked done for Jagen training")
							end
							return ci
						end
						function bX.findNearestZombieScroom(cg)
							local ci = workspace and workspace:FindFirstChild("Live")
							if not ci then
								return nil, nil
							end
							local cj = cg
							if not cj then
								local ck = b4(bO)
								cj = ck and ck.Position
							end
							if not cj then
								return nil, nil
							end
							local ck, cl = nil, nil
							for _, m in _ip(ci:GetChildren()) do
								if m.Name:find("Zombie Scroom", 1, _T) then
									local cn = m:FindFirstChild("HumanoidRootPart")
									local co = m:FindFirstChildOfClass("Humanoid")
									if cn and co and co.Health > 0 then
										local d = (cn.Position - cj).Magnitude
										if cl == nil or d < cl then
											cl = d
											ck = cn.Position
										end
									end
								end
							end
							return ck, cl
						end
						function bX.clearCharacterCursesAndAilments()
							local cg = b3(bO)
							if not cg then
								return 0
							end
							local ci = 0
							if bQ("AutoClearHystericus", _F) or bQ("NoHystericus", _F) then
								local cj = cg:FindFirstChild("Confused")
								if cj then
									_pc(cj.Destroy, cj)
									ci = ci + 1
								end
							end
							if bQ("TemperatureLock", _F) then
								for _, cj in _ip({ "GeliFreezing", "IceCase" }) do
									local c = cg:FindFirstChild(cj)
									if c then
										_pc(c.Destroy, c)
										ci = ci + 1
									end
								end
							end
							if bQ("NoFall", _F) then
								local cj = b5(cg)
								if cj then
									_pc(function()
										cj:SetStateEnabled(Enum.HumanoidStateType.FallingDown, _F)
									end)
								end
							end
							return ci
						end
					end
					do
						local cg = bI
						function bX.disableIdledConnections()
							if type(getconnections) ~= "function" or not bO or not bO.Idled then
								return 0
							end
							local ci = 0
							local ok, cj = _pc(getconnections, bO.Idled)
							if ok and type(cj) == "table" then
								for _, ck in _ip(cj) do
									if ck and type(ck.Disable) == "function" then
										_pc(ck.Disable, ck)
										ci = ci + 1
									end
								end
							end
							return ci
						end
						function bX.enableIdledConnections()
							if type(getconnections) ~= "function" or not bO or not bO.Idled then
								return 0
							end
							local ci = 0
							local ok, cj = _pc(getconnections, bO.Idled)
							if ok and type(cj) == "table" then
								for _, ck in _ip(cj) do
									if ck and type(ck.Enable) == "function" then
										_pc(ck.Enable, ck)
										ci = ci + 1
									end
								end
							end
							return ci
						end
						function bX.pulseAntiAFK()
							if not bQ("AntiAFK", _T) then
								return _F
							end
							bX.disableIdledConnections()
							if bQ("AutoAntiAFKFallback", _T) and cg then
								_pc(function()
									cg:CaptureController()
									cg:ClickButton2(_v2())
								end)
							end
							return _T
						end
						local ci = {
							dance = "/e dance",
							dance2 = "/e dance2",
							dance3 = "/e dance3",
							wave = "/e wave",
							point = "/e point",
							cheer = "/e cheer",
							laugh = "/e laugh",
							sit = "/e sit",
							salute = "/e salute",
							stadium = "/e stadium",
						}
						function bX.sendChatMessage(cj)
							local ck = _ts(cj or "")
							if #ck == 0 then
								return _F
							end
							if bU then
								local cl = bU:FindFirstChild("TextChannels")
								local cn = cl
									and (cl:FindFirstChild("RBXGeneral") or cl:FindFirstChildWhichIsA("TextChannel"))
								if cn and type(cn.SendAsync) == "function" then
									local ok = _pc(cn.SendAsync, cn, ck)
									if ok then
										return _T
									end
								end
							end
							if bC then
								local cl = bC:FindFirstChild("DefaultChatSystemChatEvents")
								local cn = cl and cl:FindFirstChild("SayMessageRequest")
								if cn and cn:IsA("RemoteEvent") then
									local ok = _pc(cn.FireServer, cn, ck, "All")
									if ok then
										return _T
									end
								end
							end
							if bB and type(bB.Chat) == "function" then
								local ok = _pc(bB.Chat, bB, ck)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bX.playEmote(cj)
							local ck = _slw(_ts(cj or "dance")):match("^%s*(.-)%s*$")
							local cl = ci[ck] or ("/e " .. ck)
							return bX.sendChatMessage(cl)
						end
						function bX.logChatMessage(cj, ck)
							local cl =
								{ time = os.date("%H:%M:%S"), speaker = _ts(cj or "System"), message = _ts(ck or "") }
							_tin(S.State.ChatHistory, cl)
							while #S.State.ChatHistory > 150 do
								_trm(S.State.ChatHistory, 1)
							end
							bX.checkWitheredText(cl.message)
							if
								bQ("ChatLoggingEnabled", _F)
								and type(appendfile) == "function"
								and type(isfolder) == "function"
								and isfolder("KatalystHub/RogueLineage/chatlogs")
							then
								local cn = "KatalystHub/RogueLineage/chatlogs/" .. os.date("%Y-%m-%d") .. ".txt"
								_pc(appendfile, cn, _sf("[%s] %s: %s\n", cl.time, cl.speaker, cl.message))
							end
						end
						function bX.handleLocalChatCommand(cj)
							if not bQ("ChatCommandsEnabled", _F) or type(cj) ~= "string" then
								return _F
							end
							local ck = cj:match("^%s*(.-)%s*$")
							if _ssb(ck, 1, 1) ~= "!" then
								return _F
							end
							local cl = {}
							for cn in string.gmatch(ck, "%S+") do
								_tin(cl, cn)
							end
							local cn = _slw(cl[1] or "")
							if cn == "!menu" then
								bX.executeAutoLog("Chat command !menu")
								return _T
							elseif cn == "!hop" then
								bX.hopServerAdvanced(cl[2] or bQ("HopTo", "Random"), _T)
								return _T
							elseif cn == "!rejoin" then
								bX.saveSpotAndRejoin()
								return _T
							elseif cn == "!stop" or cn == "!stopbots" then
								bX.stopAllBots(_F)
								return _T
							elseif cn == "!days" or cn == "!status" then
								local co = bX.getServerInfoSummary()
								local cq = bX.getSlotMetadata(bO)
								bZ(
									"Slot Status",
									_sf(
										"%s | %s | %s | %dd | %dl | %ds | Ping %dms",
										cq.rogueName,
										cq.race,
										cq.className,
										cq.days,
										cq.lives,
										cq.silver,
										co.pingMs
									),
									5
								)
								return _T
							elseif cn == "!loot" then
								bZ("Session Loot", bX.formatLootSummary(), 5)
								return _T
							elseif cn == "!inn" then
								bX.setInnInCurrentTown(_tcc(cl, " ", 2))
								return _T
							elseif cn == "!pos" then
								local co = b4(bO)
								if co and type(setclipboard) == "function" then
									local cq = _sf(
										"Vector3.new(%.1f, %.1f, %.1f)",
										co.Position.X,
										co.Position.Y,
										co.Position.Z
									)
									_pc(setclipboard, cq)
									bZ("Position Copied", cq, 4)
								end
								return _T
							elseif cn == "!emote" then
								bX.playEmote(cl[2] or "dance")
								return _T
							end
							return _F
						end
						function bX.stopChatCommands()
							b1(S.State.Mod6ChatConns)
							S.State._ChatCommandsActive = _F
						end
						function bX.startChatCommands()
							bX.stopChatCommands()
							S.State._ChatCommandsActive = _T
							if bO and bO.Chatted then
								b0(
									bO.Chatted:Connect(function(cj)
										if S.Unloaded then
											return
										end
										bX.logChatMessage(bO.Name, cj)
										bX.handleLocalChatCommand(cj)
									end),
									S.State.Mod6ChatConns
								)
							end
							if bU and bU.MessageReceived then
								b0(
									bU.MessageReceived:Connect(function(cj)
										if S.Unloaded or not cj then
											return
										end
										local ck = cj.TextSource
										local cl = ck and ck.Name or "System"
										if ck and bO and ck.UserId == bO.UserId then
											return
										end
										bX.logChatMessage(cl, cj.Text or "")
									end),
									S.State.Mod6ChatConns
								)
							elseif bC then
								local cj = bC:FindFirstChild("DefaultChatSystemChatEvents")
								local ck = cj and cj:FindFirstChild("OnMessageDoneFiltering")
								if ck and ck:IsA("RemoteEvent") then
									b0(
										ck.OnClientEvent:Connect(function(cl)
											if S.Unloaded or type(cl) ~= "table" then
												return
											end
											bX.logChatMessage(cl.FromSpeaker, cl.Message)
										end),
										S.State.Mod6ChatConns
									)
								end
							end
						end
						function bX.getRogueDisplayName(cj)
							local ck = bX.getSlotMetadata(cj)
							if bQ("StreamerMode", _F) then
								if cj == bO then
									return _ts(bQ("StreamerName", "Anonymous") or "Anonymous")
								end
								if bQ("StreamerScramble", _F) then
									return "Player_" .. _ts((cj.UserId or 0) % 9999)
								end
							end
							return ck.rogueName
						end
						function bX.formatLeaderboardLine(cj)
							if not cj then
								return ""
							end
							local ck = bX.getRogueDisplayName(cj)
							local cl = (bQ("StreamerMode", _F) and cj == bO)
									and _ts(bQ("StreamerName", "Anonymous") or "Anonymous")
								or (
									(bQ("StreamerMode", _F) and bQ("StreamerScramble", _F))
										and ("User_" .. _ts((cj.UserId or 0) % 9999))
									or cj.Name
								)
							return _sf("<b>%s</b> [%s]", ck, cl)
						end
						function bX.restoreLeaderboardHidden()
							if not bB then
								return
							end
							for _, cj in _ip(bB:GetPlayers()) do
								if cj:GetAttribute("Hidden") == _T then
									local ls = cj:FindFirstChild("leaderstats")
									local ck = ls and ls:FindFirstChild("Hidden")
									if ck and ck:IsA("BoolValue") then
										ck.Value = _T
									end
								end
							end
							table.clear(S.State.TrackedLeaderLabels)
						end
						function bX.parseSkinAsset(cj)
							local ck = _ts(cj or bQ("SkinAsset", "") or ""):match("^%s*(.-)%s*$")
							if ck == "" then
								return nil
							end
							if ck:lower():match("%.rbxmx?$") then
								return ck:lower()
							end
							return ck:match("%d+")
						end
						function bX.resetWeaponSkinOffsets()
							local cj = {
								SkinX = 0,
								SkinY = 0,
								SkinZ = 0,
								SkinRotX = 0,
								SkinRotY = 0,
								SkinRotZ = 0,
								SkinScale = 1,
								SkinLength = 1,
							}
							for ck, cl in _pr(cj) do
								bt[ck] = cl
								bX.syncOptionValue(ck, cl)
							end
							bZ("Weapon Skins", "Reset skin offsets & scale to default", 3)
							return _T
						end
						function bX.parseBundleAssetId(cj)
							if type(cj) ~= "string" then
								return nil
							end
							local id = cj:match("bundles/(%d+)") or cj:match("(%d+)")
							if id then
								bt.CharBundle = id
								bX.syncOptionValue("CharBundle", id)
							end
							return id
						end
						function bX.fetchAssetMeshAndTexture(cj)
							local ck = _ts(cj or ""):match("%d+")
							if not ck or not game then
								return nil, nil
							end
							local cl = "https://assetdelivery.roblox.com/v1/asset/?id=" .. ck
							local ok, cn = _pc(game.HttpGet, game, cl)
							if not ok or type(cn) ~= "string" then
								return nil, nil
							end
							local co = cn:match("MeshId.-rbxassetid://(%d+)")
							local cq = cn:match("TextureId.-rbxassetid://(%d+)")
							return co, cq
						end
						function bX.bindClothingWatcher()
							if not bO then
								return
							end
							local function cj(ck)
								if not ck then
									return
								end
								b0(ck.ChildAdded:Connect(function(cl)
									if S.Unloaded or not bQ("CharCustomMaster", _F) then
										return
									end
									if cl:IsA("Shirt") and type(bt.CharShirt) == "string" and #bt.CharShirt > 0 then
										local id = bt.CharShirt:match("%d+") or bt.CharShirt
										cl.ShirtTemplate = "rbxassetid://" .. id
									elseif cl:IsA("Pants") and type(bt.CharPants) == "string" and #bt.CharPants > 0 then
										local id = bt.CharPants:match("%d+") or bt.CharPants
										cl.PantsTemplate = "rbxassetid://" .. id
									end
								end))
							end
							if bO.Character then
								cj(bO.Character)
							end
							b0(bO.CharacterAdded:Connect(cj))
						end
						function bX.takeCleanScreenshot()
							local cj, ck = _pc(game.GetService, game, "CaptureService")
							if not cj or not ck then
								bZ("Screenshot", "CaptureService not available in this executor", 3)
								return _F
							end
							local cl = {}
							local cn = { br and br.ScreenGui, bq.Window and bq.Window.Gui }
							for _, g in _ip(cn) do
								if g and _tf(g) == "Instance" and g:IsA("LayerCollector") and g.Enabled then
									g.Enabled = _F
									_tin(cl, g)
								end
							end
							_tks(function()
								_tkw(0.15)
								_pc(function()
									if type(ck.CaptureScreenshot) == "function" then
										ck:CaptureScreenshot(function(co)
											bX.appendLog("screenshot", "Captured: " .. _ts(co or "ok"))
											bZ("Screenshot", "Clean screenshot captured", 2)
										end)
									end
								end)
								_tkw(0.25)
								for _, g in _ip(cl) do
									if g and g.Parent then
										g.Enabled = _T
									end
								end
							end)
							return _T
						end
						function bX.cleanThrownClutter()
							local cj = workspace and workspace:FindFirstChild("Thrown")
							if not cj then
								return 0
							end
							local ck = 0
							for _, cl in _ip(cj:GetChildren()) do
								if
									not cl.Name:find("Bag", 1, _T) and not (
										bA.identifyTrinket and bA.identifyTrinket(cl)
									)
								then
									if cl:IsA("BasePart") or cl:IsA("Model") then
										_pc(cl.Destroy, cl)
										ck = ck + 1
									end
								end
							end
							return ck
						end
						function bX.applyForceFieldMaterial(cj)
							if not cj then
								return 0
							end
							local ck = 0
							for _, d in _ip(cj:GetDescendants()) do
								if d:IsA("BasePart") and d.Transparency < 1 then
									if S.State.SavedPropertyCache[d] == nil then
										S.State.SavedPropertyCache[d] = d.Material
									end
									d.Material = Enum.Material.ForceField
									ck = ck + 1
								end
							end
							return ck
						end
						function bX.restoreRenderingQuality()
							if type(bD) == "userdata" and type(bD.Set3dRenderingEnabled) == "function" then
								_pc(bD.Set3dRenderingEnabled, bD, _T)
							end
							if type(setfpscap) == "function" then
								_pc(setfpscap, 0)
							end
							_pc(function()
								local rs = settings().Rendering
								if S.State._SavedQualityLevel ~= nil then
									rs.QualityLevel = S.State._SavedQualityLevel
									S.State._SavedQualityLevel = nil
								else
									rs.QualityLevel = Enum.QualityLevel.Automatic
								end
							end)
						end
						function bX.areColorsSimilar(c1, c2)
							if _tf(c1) ~= "Color3" or _tf(c2) ~= "Color3" then
								return _F
							end
							if _ma(c1.R - c2.R) < 0.05 and _ma(c1.G - c2.G) < 0.05 and _ma(c1.B - c2.B) < 0.05 then
								return _T
							end
							local h1, s1 = c1:ToHSV()
							local h2, s2 = c2:ToHSV()
							if s1 < 0.2 or s2 < 0.2 then
								return _F
							end
							local dh = _ma(h1 - h2)
							return _mn(dh, 1 - dh) < 0.04
						end
						function bX.parseLovenseToys(cj)
							local ck = type(cj) == "table" and cj.data and cj.data.toys
							local cl = {}
							if type(ck) == "string" and bH then
								local ok, cn = _pc(bH.JSONDecode, bH, ck)
								if ok and type(cn) == "table" then
									for k, co in _pr(cn) do
										if type(co) == "table" then
											local cq = _ts(co.id or k)
											local cr = _ts(co.nickName or "")
											local nm = (cr ~= "") and cr or _ts(co.name or cq)
											_tin(cl, { id = cq, name = nm, battery = co.battery })
										end
									end
								end
							end
							table.sort(cl, function(a, b)
								return a.name < b.name
							end)
							return cl
						end
						bX.ControlDescriptions = {
							RuneCastGuard = "Only listed spells cast at 0 mana",
							RuneCastCast = "Spell to cast at 0 mana",
							RuneCastSnap = "Spell to snap at 0 mana",
							AutoPerfectBlock = "Parries attacks for you",
							EnableCustomBlocks = "Blocks your picked custom parries",
							ParryDebug = "Prints what the parry saw",
							ParryAbilities = "Abilities to parry",
							AutoCounter = "Counters these instead of blocking",
							ActiveCustomBlocks = "Custom parries to use",
							ParryPingAdjust = "Adjusts parry timing for ping",
							ParryCustomDelay = "Uses your own parry delay",
							ParryCustomDelayMs = "Your parry delay",
							ParryFovAngle = "How wide the parry looks",
							ParryDisableWhenUnfocused = "Off while tabbed out or typing",
							ParryIgnoreVisibility = "Parries attacks you can't see",
							ParrySemiBlatantBlock = "Faster, more obvious blocks",
							HoldBlock = "Hold F to keep blocking",
							HoldBlockDelay = "Delay before blocking",
							PerfloraTeleport = "Teleports with Perflora",
							BetterManaCharge = "Hold G to charge through stuns",
							BetterUnequip = "Skips the unequip animation",
							AutoMisogi = "Uses Misogi for you",
							NoHystericus = "Removes Hystericus",
							CooldownIndicator = "Shades skills on cooldown",
							AttachToBackKeybind = "Sticks behind your target",
							SilentAim = "Aims your attacks for you",
							SilentAimMode = "Silent or legit aim",
							SilentAimSmooth = "How smooth legit aim is",
							SilentAimFov = "Aim circle size",
							IgnoreBlocking = "Skips blocking players",
							SilentAimMobs = "Aims at mobs too",
							HideFovCircle = "Hides the aim circle",
							FovCircleColor = "Aim circle color",
							SilentAimVisibleCheck = "Only aims at visible targets",
							AutoclickerHold = "Hold M1 to keep clicking",
							AutoclickerCPS = "Clicks per second",
							AutoclickerSpellCheck = "Stops while holding a spell",
							AutoclickerInventoryCheck = "Stops with your bag open",
							AutoclickerAllowedSpells = "Spells still clicked",
							PlayerESP = "Shows players through walls",
							PlayerName = "Shows player names",
							PlayerBox = "Draws boxes on players",
							PlayerHealth = "Shows player health",
							PlayerESPInfo = "Info shown on players",
							PlayerHoverDetails = "Fades far players",
							PlayerRange = "How far players show",
							PlayerHealthview = "Health bars on hurt players",
							PlayerHealthviewRange = "Health bar range",
							PlayerChams = "Highlights players",
							PlayerFriendlyChams = "Highlights friends",
							PlayerLowHealth = "Highlights low health players",
							PlayerAimbotChams = "Highlights your aim target",
							PlayerRacialChams = "Colors players by race",
							PlayerChamsPulse = "Pulsing highlights",
							PlayerChamsOccluded = "Highlights through walls",
							TrinketEsp = "Shows trinkets through walls",
							MonsterEsp = "Shows monsters",
							ShriekerChams = "Highlights Shriekers",
							FallionEsp = "Shows Fallion",
							NpcEsp = "Shows NPCs",
							IngredientEsp = "Shows ingredients",
							ore_esp = "Shows ores",
							AutoLogOnNewPlayer = "Auto-menus when a non-ally joins or spawns nearby",
							AutoLogOnIllusionist = "Auto-menus immediately when an Illusionist is detected",
							AutoLogUseKillMenu = "Resets character safely before menuing",
							CaptchaAlert = "Pauses bots and plays alert sound on Captcha",
							AAGunDetector = "Detects AA gun / trap sounds and distinguishes ours vs others",
							PingSpikeAlert = "Alerts & sends webhook when ping spikes past threshold",
							AutoRejoinOnError = "Automatically rejoins if disconnected with a Roblox error",
							ChatCommandsEnabled = "Enables !menu, !hop, !rejoin, !status, !loot, !inn, !pos, !emote",
						}
					end
					do
						local cg = (br and br.Options) or {}
						local ci = (br and br.Toggles) or {}
						local function cj(ck)
							return cg[ck] == nil and ci[ck] == nil
						end
						local function ck(gb, cl, cn)
							if gb and cj(cl) then
								local c = gb:AddToggle(cl, cn)
								if bt[cl] == nil and cn.Default ~= nil then
									bt[cl] = cn.Default
								end
								return c
							end
							return cg[cl] or ci[cl]
						end
						local function cl(gb, cn, co)
							if gb and cj(cn) then
								local c = gb:AddSlider(cn, co)
								if bt[cn] == nil and co.Default ~= nil then
									bt[cn] = co.Default
								end
								return c
							end
							return cg[cn]
						end
						local function cn(gb, co, cq)
							if gb and cj(co) then
								local c = gb:AddDropdown(co, cq)
								if bt[co] == nil and cq.Default ~= nil then
									bt[co] = cq.Default
								end
								return c
							end
							return cg[co]
						end
						local function co(gb, cq, cr)
							if gb and cj(cq) then
								local c = gb:AddInput(cq, cr)
								if bt[cq] == nil and cr.Default ~= nil then
									bt[cq] = cr.Default
								end
								return c
							end
							return cg[cq]
						end
						local cq = bs.Safety
						if cq and type(cq.AddGroupbox) == "function" then
							local cr = cq:AddGroupbox("Auto-Log, Slot & Danger Guards", "shield-check")
							ck(cr, "AutoLogOnNewPlayer", {
								Text = "Auto-Log on Non-Ally Player",
								Description = bX.ControlDescriptions.AutoLogOnNewPlayer,
								Default = _F,
								Callback = function(v)
									bt.AutoLogOnNewPlayer = v
									if v then
										bX.snapshotCurrentPlayers()
									end
								end,
							})
							ck(cr, "AutoLogOnIllusionist", {
								Text = "Auto-Log on Illusionist",
								Description = bX.ControlDescriptions.AutoLogOnIllusionist,
								Default = _F,
								Callback = function(v)
									bt.AutoLogOnIllusionist = v
								end,
							})
							ck(cr, "AutoLogUseKillMenu", {
								Text = "Use Safe Kill-to-Menu",
								Description = bX.ControlDescriptions.AutoLogUseKillMenu,
								Default = _F,
								Callback = function(v)
									bt.AutoLogUseKillMenu = v
								end,
							})
							ck(cr, "CaptchaAlert", {
								Text = "Captcha Alert & Bot Pause",
								Description = bX.ControlDescriptions.CaptchaAlert,
								Default = _T,
								Callback = function(v)
									bt.CaptchaAlert = v
								end,
							})
							ck(cr, "AAGunDetector", {
								Text = "AA Gun / Trap Sound Guard",
								Description = bX.ControlDescriptions.AAGunDetector,
								Default = _T,
								Callback = function(v)
									bt.AAGunDetector = v
								end,
							})
							ck(cr, "PingSpikeAlert", {
								Text = "Ping Spike Detector",
								Description = bX.ControlDescriptions.PingSpikeAlert,
								Default = _F,
								Callback = function(v)
									bt.PingSpikeAlert = v
								end,
							})
							cl(cr, "PingSpikeThreshold", {
								Text = "Ping Spike Threshold",
								Min = 150,
								Max = 1000,
								Default = 350,
								Rounding = 0,
								Suffix = " ms",
								Callback = function(v)
									bt.PingSpikeThreshold = v
								end,
							})
							ck(cr, "AutoRejoinOnError", {
								Text = "Auto-Rejoin on Disconnect Error",
								Description = bX.ControlDescriptions.AutoRejoinOnError,
								Default = _F,
								Callback = function(v)
									bt.AutoRejoinOnError = v
								end,
							})
							if not S.State._Mod6SafetyButtonsAdded then
								S.State._Mod6SafetyButtonsAdded = _T
								cr:AddButtonRow({
									Text = "Safe Kill To Menu",
									Func = function()
										_tks(bX.killToMenuSafe)
									end,
								}, {
									Text = "Stop All Bots",
									Func = function()
										bX.stopAllBots(_F)
									end,
								})
								cr:AddButton({
									Text = "Exit Active Dialogue",
									Func = function()
										_tks(bX.exitDialogueLoop, "button")
									end,
								})
							end
							local cs = cq:AddGroupbox("Slot, Curse & NPC Helpers", "heart-pulse")
							ck(cs, "AutoClearHystericus", {
								Text = "Auto-Clear Hystericus / Curses",
								Default = _F,
								Callback = function(v)
									bt.AutoClearHystericus = v
								end,
							})
							ck(cs, "AutoAntiAFKFallback", {
								Text = "VirtualUser Anti-AFK Pulse",
								Default = _T,
								Callback = function(v)
									bt.AutoAntiAFKFallback = v
								end,
							})
							co(cs, "MerchantBuyItem", {
								Text = "Merchant Buy Item / Silver",
								Default = "",
								Placeholder = "e.g. Health Potion or silver",
								Finished = _T,
								Callback = function(v)
									bt.MerchantBuyItem = v
								end,
							})
							cl(cs, "MerchantBuyCount", {
								Text = "Buy Count / Silver Amount",
								Min = 1,
								Max = 100,
								Default = 1,
								Rounding = 0,
								Callback = function(v)
									bt.MerchantBuyCount = v
								end,
							})
							if not S.State._Mod6NpcButtonsAdded then
								S.State._Mod6NpcButtonsAdded = _T
								cs:AddButtonRow({
									Text = "Batch Buy Item",
									Func = function()
										_tks(function()
											local ok, ct =
												bX.batchBuyItem(bQ("MerchantBuyItem", ""), bQ("MerchantBuyCount", 1))
											bZ(
												"Merchant",
												ok and ("Purchased x" .. _ts(ct or 1))
													or "Purchase failed or empty item",
												3
											)
										end)
									end,
								}, {
									Text = "Cure at Nearby Doctor",
									Func = function()
										bX.cureAtNearbyDoctor()
									end,
								})
								cs:AddButtonRow({
									Text = "Set Inn (Verified)",
									Func = function()
										bX.setInnInCurrentTown(bt.MenuTeleportDest)
									end,
								}, {
									Text = "Check Slot & Loot",
									Func = function()
										local ct = bX.getSlotMetadata(bO)
										bZ(
											"Slot & Loot Summary",
											_sf(
												"%s (%s | %s) | %dd | %dl | %ds\nLoot: %s",
												ct.rogueName,
												ct.race,
												ct.className,
												ct.days,
												ct.lives,
												ct.silver,
												bX.formatLootSummary()
											),
											6
										)
									end,
								})
							end
						end
						local cr = bs.Server
						if cr and type(cr.AddGroupbox) == "function" then
							local cs = cr:AddGroupbox("Server Sniper, Blacklist & Region", "compass")
							ck(cs, "ServerHopExcludeFull", {
								Text = "Exclude Full Servers",
								Default = _T,
								Callback = function(v)
									bt.ServerHopExcludeFull = v
								end,
							})
							cl(cs, "ServerHopMaxPing", {
								Text = "Sniper Max Ping",
								Min = 50,
								Max = 1000,
								Default = 350,
								Rounding = 0,
								Suffix = " ms",
								Callback = function(v)
									bt.ServerHopMaxPing = v
								end,
							})
							cl(cs, "ServerHopMaxPlayers", {
								Text = "Sniper Max Players",
								Min = 1,
								Max = 23,
								Default = 22,
								Rounding = 0,
								Callback = function(v)
									bt.ServerHopMaxPlayers = v
								end,
							})
							cl(cs, "BlacklistDurationMin", {
								Text = "Blacklist TTL",
								Min = 5,
								Max = 180,
								Default = 30,
								Rounding = 0,
								Suffix = " min",
								Callback = function(v)
									bt.BlacklistDurationMin = v
								end,
							})
							co(cs, "ServerLinkInput", {
								Text = "Roblox Share Link / JobId",
								Default = "",
								Placeholder = "Paste placeId=...&gameInstanceId=...",
								Finished = _T,
								Callback = function(v)
									bt.ServerLinkInput = v
								end,
							})
							ck(cs, "QueueOnTeleportEnabled", {
								Text = "Queue Script on Teleport",
								Default = _F,
								Callback = function(v)
									bt.QueueOnTeleportEnabled = v
								end,
							})
							co(cs, "QueueScriptSource", {
								Text = "Queue Loader Source",
								Default = "",
								Placeholder = "loadstring(...)()",
								Finished = _T,
								Callback = function(v)
									bt.QueueScriptSource = v
								end,
							})
							if not S.State._Mod6SniperButtonsAdded then
								S.State._Mod6SniperButtonsAdded = _T
								cs:AddButtonRow({
									Text = "Join Server Link",
									Func = function()
										local ct, cu = bX.parseServerInviteLink(bQ("ServerLinkInput", ""))
										if not cu then
											bZ("Server Link", "Invalid server link or JobId", 3)
											return
										end
										bX.joinByPlaceAndJob(ct, cu)
									end,
								}, {
									Text = "Snipe Lowest Ping",
									Func = function()
										_tks(bX.hopServerAdvanced, "Lowest Ping", _T)
									end,
								})
								cs:AddButtonRow({
									Text = "Blacklist Current Server",
									Func = function()
										if game and #_ts(game.JobId) > 0 then
											bX.blacklistServer(game.JobId)
											bZ("Blacklist", "Blacklisted current server", 3)
										end
									end,
								}, {
									Text = "Clear Server Blacklist",
									Func = function()
										bX.clearServerBlacklist()
										bZ("Blacklist", "Cleared server blacklist", 3)
									end,
								})
								cs:AddButtonRow({
									Text = "Server Age & Region",
									Func = function()
										local ct = bX.getServerInfoSummary()
										bZ(
											"Server Info",
											_sf(
												"%s | %s (%s)\nAge: %s | Players: %d/%d | Days: %d | Castle CD: %ds",
												ct.realm,
												ct.serverName,
												ct.serverRegion,
												ct.ageFormatted,
												ct.playerCount,
												ct.maxPlayers,
												ct.daysSurvived,
												ct.castleCooldownSec
											),
											6
										)
									end,
								}, {
									Text = "Save Spot & Rejoin",
									Func = function()
										bX.saveSpotAndRejoin()
									end,
								})
							end
							local ct = cr:AddGroupbox("Webhooks, Chat Commands & QoL", "terminal")
							ck(ct, "WebhookSanitizeNames", {
								Text = "Sanitize Player Names in Webhooks",
								Default = _F,
								Callback = function(v)
									bt.WebhookSanitizeNames = v
								end,
							})
							ck(ct, "WebhookIncludeSlotInfo", {
								Text = "Include Slot Info in Webhooks",
								Default = _T,
								Callback = function(v)
									bt.WebhookIncludeSlotInfo = v
								end,
							})
							ck(ct, "WebhookLogJoinLeave", {
								Text = "Webhook Player Join / Leave",
								Default = _F,
								Callback = function(v)
									bt.WebhookLogJoinLeave = v
								end,
							})
							ck(ct, "WebhookLogDangerItems", {
								Text = "Webhook Dangerous Tools",
								Default = _F,
								Callback = function(v)
									bt.WebhookLogDangerItems = v
								end,
							})
							ck(ct, "ChatCommandsEnabled", {
								Text = "Chat Commands (!menu / !hop / !loot)",
								Description = bX.ControlDescriptions.ChatCommandsEnabled,
								Default = _F,
								Callback = function(v)
									bt.ChatCommandsEnabled = v
									if v or bQ("ChatLoggingEnabled", _F) then
										bX.startChatCommands()
									else
										bX.stopChatCommands()
									end
								end,
							})
							ck(ct, "ChatLoggingEnabled", {
								Text = "Save Chatlogs to Disk",
								Default = _F,
								Callback = function(v)
									bt.ChatLoggingEnabled = v
									if v or bQ("ChatCommandsEnabled", _F) then
										bX.startChatCommands()
									else
										bX.stopChatCommands()
									end
								end,
							})
							cn(ct, "EmoteSelect", {
								Text = "Emote",
								Values = { "dance", "dance2", "dance3", "wave", "point", "cheer", "laugh", "sit", "salute" },
								Default = "dance",
								Callback = function(v)
									bt.EmoteSelect = v
								end,
							})
							if not S.State._Mod6QoLButtonsAdded then
								S.State._Mod6QoLButtonsAdded = _T
								ct:AddButtonRow({
									Text = "Play Selected Emote",
									Func = function()
										bX.playEmote(bQ("EmoteSelect", "dance"))
									end,
								}, {
									Text = "Send Snapshot Webhook",
									Func = function()
										_tks(function()
											local ok = bX.sendServerSnapshotWebhook()
											bZ(
												"Webhook",
												ok and "Snapshot webhook sent" or "Snapshot failed (check WebhookURL)",
												3
											)
										end)
									end,
								})
								ct:AddButtonRow({
									Text = "Clean Screenshot",
									Func = function()
										bX.takeCleanScreenshot()
									end,
								}, {
									Text = "Reset Skin Offsets",
									Func = function()
										bX.resetWeaponSkinOffsets()
									end,
								})
								ct:AddButtonRow({
									Text = "Reset Session Loot",
									Func = function()
										bX.resetSessionLoot()
										bZ("Loot Tracker", "Session loot baseline reset", 3)
									end,
								}, {
									Text = "Clean Thrown Clutter",
									Func = function()
										local cu = bX.cleanThrownClutter()
										bZ("Cleanup", _sf("Removed %d clutter object(s)", cu), 3)
									end,
								})
							end
						end
					end
					do
						bX.bindDialogueRemoteWatcher()
						bX.bindDisconnectErrorWatcher()
						bX.bindPlayerLifecycleWatchers()
						bX.bindClothingWatcher()
						if bQ("AntiAFK", _T) then
							bX.disableIdledConnections()
						end
						if bQ("ChatCommandsEnabled", _F) or bQ("ChatLoggingEnabled", _F) then
							bX.startChatCommands()
						end
						if bX.hasAnyBotRunning() or bQ("AutoLogOnNewPlayer", _F) then
							bX.snapshotCurrentPlayers()
						end
						task.defer(function()
							if not S.Unloaded then
								bX.restoreSavedSpotIfPresent()
							end
						end)
						_tin(S.StepHooks, {
							name = "Mod6_SafetyMonitor",
							fn = function()
								local cg = os.clock()
								if cg - (S.State.LastSafetyTick or 0) < 0.5 then
									return
								end
								S.State.LastSafetyTick = cg
								bX.stepSafetyMonitor()
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod6_BotCoordinator",
							fn = function()
								local cg = os.clock()
								if cg - (S.State.LastBotSyncTick or 0) < 1.0 then
									return
								end
								S.State.LastBotSyncTick = cg
								bX.refreshDaysSurvivedCache()
								bX.syncBotTargetDropdowns()
								bX.clearCharacterCursesAndAilments()
								if bX.hasAnyBotRunning() then
									bX.pollLootDelta()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod6_AntiAFKPulse",
							fn = function()
								local cg = os.clock()
								if cg - (S.State.LastAntiAfkTick or 0) < 110 then
									return
								end
								S.State.LastAntiAfkTick = cg
								bX.pulseAntiAFK()
							end,
						})
						_tin(S.UnloadHooks, function()
							b1(S.State.Mod6Conns)
							b1(S.State.Mod6DialogueConns)
							bX.stopChatCommands()
							bX.stopAllBots(_T)
							bX.restoreLeaderboardHidden()
							bX.enableIdledConnections()
							bX.restoreRenderingQuality()
							for cg, ci in _pr(S.State.SavedPropertyCache) do
								if cg and cg.Parent then
									_pc(function()
										cg.Material = ci
									end)
								end
							end
							table.clear(S.State.SavedPropertyCache)
							table.clear(S.State.AlertDedupe)
							table.clear(S.State.SeenAAGuns)
							table.clear(S.State.SeenDangerousTools)
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
		do
			local bo = (function()
				return function(bq)
					local br = bq.Library
					local bs = bq.Window
					local S = bq.S
					local bt = bq.State
					local bu = bq.Connections
					local bz = bq.ESPObjects
					local bA = bq.Helpers
					local bB = bq.RunService
					local bC = bq.SoundService
					local bD = bq.safeCall
					local bE = bq.CLEAN_SLUG
					if type(bq.installHooks) == "function" then
						bD("InstallHooks", bq.installHooks)
					end
					if bC then
						bu.AAGunSoundWatcher = bC.DescendantAdded:Connect(function(bF)
							if S.Unloaded then
								return
							end
							if bF:IsA("Sound") and _ts(bF.SoundId):find(bq.SOUND_AA_GUN_ID, 1, _T) then
								br:Notify({ Title = "Katalyst", Description = "AA Gun / trap sound detected", Time = 3 })
							end
						end)
					end
					if bB then
						bu.ModularHeartbeat = bB.Heartbeat:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bF in _ip(S.StepHooks) do
								bD(bF.name or ("StepHook_" .. _ts(i)), bF.fn, dt)
							end
						end)
						bu.ModularRender = bB.RenderStepped:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bF in _ip(S.RenderHooks) do
								bD(bF.name or ("RenderHook_" .. _ts(i)), bF.fn, dt)
							end
						end)
					end
					br:OnUnload(function()
						S.Unloaded = _T
						for k in _pr(bt) do
							if type(bt[k]) == "boolean" then
								bt[k] = _F
							end
						end
						for bF in _pr(bu) do
							bA.clearConnection(bF)
						end
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						for id, bF in _pr(bz) do
							_pc(function()
								if bF and bF.Destroy then
									bF:Destroy()
								elseif bF and bF.Remove then
									bF:Remove()
								end
							end)
							bz[id] = nil
						end
						if type(bq.restoreHooksAndVisuals) == "function" then
							_pc(bq.restoreHooksAndVisuals)
						end
					end)
					br:CreateSettingsTab(bs)
					br:TryAutoload("KatalystHub_" .. bE)
				end
			end)()
			if type(bo) == "function" then
				bo(bn)
			end
		end
	end
end
