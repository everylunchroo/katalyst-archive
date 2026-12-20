return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local q = game:GetService("TeleportService")
		local u = game:GetService("HttpService")
		local A = game:GetService("VirtualUser")
		local B = game:GetService("VirtualInputManager")
		local C = game:GetService("UserInputService")
		local D = game:GetService("Lighting")
		local E = game:GetService("GuiService")
		local F = e.LocalPlayer
		local G = CTX.ZeroUI()
		local H = "ABA"
		local I = 1458767429
		local J = 5411459567
		local K = {
			W = Enum.KeyCode.W,
			A = Enum.KeyCode.A,
			S = Enum.KeyCode.S,
			D = Enum.KeyCode.D,
			Q = Enum.KeyCode.Q,
			Space = Enum.KeyCode.Space,
			One = Enum.KeyCode.One,
			Two = Enum.KeyCode.Two,
			Three = Enum.KeyCode.Three,
			Four = Enum.KeyCode.Four,
			RightShift = Enum.KeyCode.RightShift,
		}
		local L =
			{
				["1885667765"] = { StartSec = 0.08, Hold = 0.22, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["1461145506"] = { StartSec = 0.08, Hold = 0.22, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["1470447472"] = { StartSec = 0.10, Hold = 0.24, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["1947196236"] = { StartSec = 0.10, Hold = 0.24, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["2653288957"] = { StartSec = 0.09, Hold = 0.22, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["2653292053"] = { StartSec = 0.09, Hold = 0.22, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["7413904138"] = { StartSec = 0.12, Hold = 0.26, Action = "Parry", Hitbox = {
					offset = { 0, 0, -5 },
					size = { 7, 5, 8 },
				} },
				["10005508646"] = { StartSec = 0.10, Hold = 0.25, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
				["14437148019"] = { StartSec = 0.10, Hold = 0.25, Action = "Parry", Hitbox = {
					offset = { 0, 0, -4 },
					size = { 6, 5, 7 },
				} },
			}
		local M = {
			["PTS Ichigo"] = '["=0.3543","m1+","=0.8587","Space+","=0.3745","Space-","=0.0153","m1-","=0.5307","m1+","=0.3743","m1-","=0.2704","W+","=0.1211","Three+","=0.1433","Three-","=0.2500","W-","=0.3500","One+","=0.0800","One-","=0.6500","Two+","=0.0800","Two-"]',
			["Gray"] = '["=0.3996","m1+","=0.8811","Space+","=0.3503","Space-","=0.0434","m1-","=0.5168","m1+","=0.0481","Four+","=0.0566","m1-","=0.0292","Four-","=0.4500","Three+","=0.0900","Three-","=0.5500","One+","=0.0900","One-"]',
			["Gojo"] = '["=0.3145","m1+","=0.1441","m1-","=0.2366","m1+","=0.1443","m1-","=0.2497","W+","=0.0151","m1+","=0.1152","W-","=0.0252","m1-","=0.2196","Space+","=0.0361","m1+","=0.1200","Space-","=0.1000","m1-","=0.2800","One+","=0.0800","One-","=0.6000","Two+","=0.0800","Two-"]',
			["Tengen"] = '["=0.7004","Three+","=0.0939","Three-","=0.3594","m1+","=0.9743","Space+","=0.3655","Space-","=0.0316","m1-","=0.4244","Space+","=0.0344","Three+","=0.0071","m1+","=0.1200","m1-","=0.0800","Three-","=0.2500","Space-"]',
			["Denji"] = '["=0.7241","m1+","=0.9425","Space+","=0.3994","m1-","=0.0120","Space-","=0.3589","m1+","=0.1002","m1-","=0.0616","m1+","=0.1045","m1-","=0.0797","W+","=0.4443","W-","=0.2346","Two+","=0.0950","Two-"]',
			["Rock Lee"] = '["=0.3339","m1+","=0.1388","m1-","=0.1952","m1+","=0.1705","m1-","=0.2105","m1+","=0.1333","m1-","=0.0610","Space+","=0.1458","m1+","=0.1497","m1-","=0.1389","Two+","=0.0900","Two-","=0.1000","Space-"]',
			["Natsu"] = '["=0.4034","W+","=0.1207","W-","=0.3170","m1+","=0.7707","Space+","=0.6264","Space-","=0.0078","m1-","=0.2906","m1+","=0.1125","m1-","=0.0503","m1+","=0.0923","m1-","=0.3200","One+","=0.0900","One-"]',
			["Shinji"] = '["=0.1675","m1+","=0.8694","Space+","=0.3129","Space-","=0.0603","m1-","=0.4312","m1+","=0.0352","Three+","=0.0689","Three-","=0.0244","m1-","=0.6801","W+","=0.1500","W-"]',
			["Gin"] = '["=0.2317","m1+","=0.9075","Space+","=0.2767","m1-","=0.0384","Space-","=0.6162","m1+","=0.3845","m1-","=0.2506","Four+","=0.1339","Four-","=0.5103","W+","=0.4000","W-"]',
			["Rukia"] = '["=0.2202","m1+","=0.9411","Space+","=0.3798","m1-","=0.2847","Three+","=0.0941","Three-","=0.4817","m1+","=0.4041","Two+","=0.0909","Two-","=0.0099","m1-"]',
			["Yusuke"] = '["=0.2391","m1+","=0.9231","Space+","=0.1967","One+","=0.0011","m1-","=0.1234","One-","=0.8656","m1+","=0.3663","Space-","=0.4454","m1-","=0.4634","W+","=0.1262","W-"]',
			["Jotaro"] = '["=0.1695","m1+","=0.1648","m1-","=0.2239","m1+","=0.2073","m1-","=0.2688","m1+","=0.1849","m1-","=0.1145","Space+","=0.1114","m1+","=0.1789","m1-","=0.2310","Four+","=0.0900","Four-","=0.0800","Space-"]',
			["Kirito"] = '["=0.2674","m1+","=0.9405","Space+","=0.2906","m1-","=0.0205","Space-","=0.3595","W+","=0.1446","m1+","=0.3700","m1-","=0.3305","One+","=0.1659","One-"]',
			["Tanjiro"] = '["=0.1483","W+","=0.1459","m1+","=0.1248","W-","=0.3102","W+","=0.1439","W-","=0.2804","Space+","=0.3559","m1-","=0.0050","Two+","=0.1297","Two-","=0.6204","W+","=0.1500","W-"]',
			["Jonathan Joestar"] = '["=0.3760","m1+","=0.8758","Space+","=0.2450","Four+","=0.0304","m1-","=0.1991","Four-","=0.7346","m1+","=0.2755","Space-","=0.4097","m1-","=0.2865","Three+","=0.0900","Three-"]',
			["Byakuya"] = '["=0.6903","m1+","=0.2309","Two+","=0.0007","m1-","=0.1278","Two-","=0.2946","m1+","=0.6509","W+","=0.0902","W-","=0.4692","Space+","=0.1695","Four+","=0.0849","Four-","=0.1000","Space-"]',
			["Accelerator"] = '["=0.3696","m1+","=0.5547","One+","=0.0270","m1-","=0.0533","One-","=0.8962","m1+","=0.3528","S+","=0.0951","S-","=0.4850","Space+","=0.3259","Space-"]',
			["Yuji"] = '["=0.1690","m1+","=0.6203","Four+","=0.0795","m1-","=0.0259","Four-","=0.5701","m1+","=0.3516","m1-","=0.5316","W+","=0.1115","m1+","=0.2256","W-","=0.5189","Two+","=0.0900","Two-"]',
			["Hiei"] = '["=0.5248","m1+","=0.8755","Space+","=0.1813","Four+","=0.0676","m1-","=0.0113","Four-","=0.0331","Space-","=0.7563","m1+","=0.4841","m1-","=0.2948","W+","=0.1300","W-"]',
			["Misaka"] = '["=0.4407","m1+","=0.8592","Space+","=0.4272","Space-","=0.0436","m1-","=0.3785","m1+","=0.4001","m1-","=0.3698","Two+","=0.0954","Two-","=0.5017","Space+","=0.1500","Space-"]',
			["Rengoku"] = '["=0.5597","m1+","=0.8144","Four+","=0.0952","m1-","=0.0550","Four-","=0.5496","Space+","=0.3461","m1+","=0.0287","W+","=0.3961","W-","=0.2788","m1-","=0.1410","Space-"]',
			["Geto"] = '["=0.5317","m1+","=0.7337","Space+","=0.1796","Four+","=0.0598","m1-","=0.0070","Space-","=0.0286","Four-","=0.4199","Space+","=0.2593","D+","=0.0800","D-","=0.1200","Space-"]',
			["Akaza"] = '["=0.4290","m1+","=0.7147","Space+","=0.3544","m1-","=0.0059","Space-","=0.4200","Three+","=0.1087","Three-","=0.3346","Space+","=0.1319","m1+","=0.3923","Space-","=0.0800","m1-"]',
			["Guts"] = '["=0.1207","m1+","=0.6929","One+","=0.1315","One-","=0.0826","m1-","=0.6533","m1+","=0.4540","m1-","=0.6147","m1+","=0.5656","Space+","=0.3459","Space-"]',
			["Kokushibo"] = '["=0.4378","Three+","=0.0955","Three-","=0.5162","m1+","=0.1880","W+","=0.1710","W-","=0.5784","Two+","=0.1010","m1-","=0.0242","Two-","=0.4803","m1+","=0.0950","m1-"]',
			["Rikka"] = '["=0.1500","m1+","=0.1400","m1-","=0.1500","m1+","=0.1400","m1-","=0.1500","m1+","=0.1400","m1-","=0.1200","Two+","=0.0800","Two-","=0.2200","One+","=0.0800","One-"]',
		}
		local N = {
			AizenTripleAccelContender = '["=0.05","Three+","=0.07","Three-","=0.14","One+","=0.07","One-"]',
			AizenTripleAccelRapidFire = '["=0.05","Three+","=0.07","Three-","=0.14","Two+","=0.07","Two-"]',
			AizenTripleAccelKnife = '["=0.05","Three+","=0.07","Three-","=0.14","Four+","=0.07","Four-"]',
			AizenRapidFireTripleM1 = '["=0.05","Two+","=0.07","Two-","=0.16","m1+","=0.11","m1-","=0.16","m1+","=0.11","m1-","=0.16","m1+","=0.11","m1-"]',
			Kiri1Tech = '["=0.05","One+","=0.07","One-","=0.18","m1+","=0.10","m1-","=0.14","Two+","=0.07","Two-"]',
			Kiri2Tech = '["=0.05","Two+","=0.07","Two-","=0.16","Space+","=0.09","m1+","=0.08","m1-","=0.08","Space-"]',
			Kiri3Tech = '["=0.05","Three+","=0.07","Three-","=0.15","One+","=0.08","One-"]',
			Kiri4Tech = '["=0.05","Four+","=0.07","Four-","=0.18","Three+","=0.08","Three-"]',
		}
		local O = {
			"TS Naruto",
			"PTS Naruto",
			"TS Sasuke",
			"PTS Sasuke",
			"Sakura",
			"Kakashi",
			"Rock Lee",
			"Neji",
			"Gaara",
			"Itachi",
			"TS Ichigo",
			"PTS Ichigo",
			"Rukia",
			"Byakuya",
			"Aizen",
			"Grimmjow",
			"Ulquiorra",
			"Gin",
			"Kenpachi",
			"TS Luffy",
			"PTS Luffy",
			"TS Zoro",
			"PTS Zoro",
			"Sanji",
			"Ace",
			"Law",
			"Whitebeard",
			"Goku",
			"Vegeta",
			"Gohan",
			"Piccolo",
			"Trunks",
			"Broly",
			"Gogeta",
			"Vegito",
			"Goku Black",
			"Gojo",
			"Yuji",
			"Megumi",
			"Sukuna",
			"Nanami",
			"Toji",
			"Geto",
			"Todo",
			"Tanjiro",
			"Zenitsu",
			"Inosuke",
			"Rengoku",
			"Tengen",
			"Akaza",
			"Kokushibo",
			"Jotaro",
			"Dio",
			"Giorno",
			"Jonathan Joestar",
			"Old Joseph",
			"Kirito",
			"Asuna",
			"Natsu",
			"Gray",
			"Denji",
			"Yusuke",
			"Hiei",
			"Misaka",
			"Accelerator",
			"Gilgamesh",
			"Guts",
			"Kazuma",
			"Raiden",
			"Shinji",
		}
		local P = {
			["Duke (Needs Accelerator)"] = {
				BaseChar = "Accelerator",
				Repo = "https://raw.githubusercontent.com/troidnox/Duke-Accelerator-/main/",
				Folder = "ABA_MorphData/Morphs/Duke",
			},
			["Lord Regent (Needs Gilgamesh)"] = {
				BaseChar = "Gilgamesh",
				Repo = "https://raw.githubusercontent.com/troidnox/Lord-Regent-Gilgamesh-/main/",
				Folder = "ABA_MorphData/Morphs/Gilgamesh",
			},
			["Ferryman (Needs Misaka)"] = {
				BaseChar = "Misaka",
				Repo = "https://raw.githubusercontent.com/troidnox/Morph-2/main/",
				Folder = "ABA_MorphData/Morphs/Misaka",
			},
		}
		local Q = {
			AutoParryEnabled = _F,
			AutoM1Trade = _F,
			BlockProjectiles = _F,
			AutoFeint = _F,
			RollDirection = "Backward",
			AutoParryRange = 18,
			APM1Range = 10,
			HoldBlock = _F,
			APLockOn = _F,
			APLockMode = "Sticky",
			LockTeamCheck = _T,
			IgnorePlayers = _F,
			IgnoreMobs = _F,
			APCheckLookingAtUs = _T,
			TargetPlayerName = "-- None --",
			HitboxVisualizerEnabled = _F,
			ShowEnemyHitboxes = _T,
			ShowPlayerHitboxes = _T,
			HitboxTransparency = 0.5,
			EnemyHitboxColor = _cr(255, 70, 70),
			PlayerHitboxColor = _cr(70, 255, 110),
			BuilderAnimLog = _F,
			AnimLoggerRange = 60,
			LogEffects = _F,
			LogProjectiles = _F,
			AnimIdInput = "",
			HitboxSizeX = 6,
			HitboxSizeY = 6,
			HitboxSizeZ = 8,
			StartSec = 0.15,
			HoldSec = 0.25,
			WuxianDodge = _F,
			UIDodge = _F,
			KiritsuguDodge = _F,
			RaidenDodge = _F,
			MobDodge = _F,
			FlashstepDodge = _F,
			BakugoDashSpam = _F,
			NatsuDashSpam = _F,
			GojoBlueBuff = _F,
			AutoHeadride = _F,
			HeadrideGlideSpeed = 100,
			AntiRaiden = _F,
			AntiDeidara = _F,
			AntiRisotto = _F,
			AntiTobi = _F,
			AntiSubway = _F,
			AntiPools = _F,
			AntiInosuke = _F,
			AntiSnail = _F,
			AntiGiorno = _F,
			AntiBlind = _F,
			AntiConfusion = _F,
			AntiStun = _F,
			TodorokiDefrost = _F,
			RukiaBankaiReset = _F,
			ViewDeidara = _F,
			ViewRisotto = _F,
			ViewTobi = _F,
			BlackFlashCheck = _F,
			BlackFlashChance = 100,
			KokushiboTiming = _F,
			KokushiboChance = 100,
			AutoTengenOsu = _F,
			TengenChance = 100,
			AutoMikuOsu = _F,
			NanamiAuto2 = _F,
			AutoNanamiBlackFlash = _F,
			AutoThunderBagua = _F,
			ThunderBaguaRange = 20,
			AutoRikkaStarter = _F,
			ComboMode = "PTS Ichigo",
			AutoComboActive = _F,
			AutoComboOnM1 = _F,
			PTSIchigoCombo = _F,
			GrayCombo = _F,
			Gojo120 = _F,
			KokushiboCombo = _F,
			YujiCombo = _F,
			TengenCombo = _F,
			AcceleratorCombo = _F,
			DenjiCombo = _F,
			ByakuyaCombo = _F,
			GutsCombo = _F,
			InfiniteCombo = _F,
			M1ComboMode = "5 M1",
			RapidFireTech = _F,
			AsunaStrikeExtender = _F,
			AutoJumpRope = _F,
			RaidenAutoChop = _F,
			AizenTripleAccelContender = _F,
			AizenTripleAccelRapidFire = _F,
			AizenTripleAccelKnife = _F,
			AizenRapidFireTripleM1 = _F,
			Kiri1Tech = _F,
			Kiri2Tech = _F,
			Kiri3Tech = _F,
			Kiri4Tech = _F,
			MacroName = "Macro_1",
			SelectedMacroFile = "",
			MacroRecord = _F,
			MacroPlay = _F,
			MacroLoop = _F,
			MacroOnHit = _F,
			MacroData = "[]",
			GojoHollowPurple = _F,
			GojoBlueUlt = _F,
			KazumaSniper = _F,
			GaaraGreatTsunami = _F,
			AcceleratorQuake = _F,
			YusukeSpiritGun = _F,
			AkainuFist = _F,
			IchigoTSGetsuga = _F,
			RengokuFlamingTiger = _F,
			DekuDelawareSmash = _F,
			OldJosephJeep = _F,
			OldJosephBarrel = _F,
			GrimjowPantherClaw = _F,
			SuperDummyKillBlock = _F,
			HitboxExpander = _F,
			HitboxSize = 4,
			ExpandRasengan = _F,
			RasenganX = 15,
			RasenganY = 15,
			RasenganZ = 15,
			CloneTP = _F,
			GoldSkinFarm = _F,
			GoldSkinDeath = _T,
			GoldNotification = _T,
			GoldBlacklist = {},
			SelectedSkin = "Duke (Needs Accelerator)",
			ModeMorph = _F,
			PlayerESPEnabled = _F,
			ESPBoxes = _T,
			BoxType = "2D Box",
			ESPChams = _F,
			ESPGlow = _F,
			ESPShowName = _T,
			ESPShowHP = _T,
			ESPShowDist = _T,
			ESPShowWeapon = _F,
			ShowLocalESP = _F,
			ESPNearestOnly = _F,
			ESPTargetOnly = _F,
			ESPTargetPlayer = "-- None --",
			ESPDist = 1500,
			PlayerESPColor = _cr(115, 195, 255),
			HudESPEnabled = _F,
			HudESPSelf = _F,
			HudESPTeam = _T,
			HudESPHealth = _T,
			HudESPUlt = _T,
			HudESPMoves = _F,
			HudESPScale = _T,
			HudESPSize = 1.0,
			HudESPColor = _cr(255, 175, 70),
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			InfiniteJump = _F,
			JumpHeight = 55,
			Noclip = _F,
			FPSBoost = _F,
			RemoveDecals = _F,
			RemoveParticles = _F,
			NoAtmosphere = _F,
			NoAnimations = _F,
			DecalImageId = "",
			AntiAfk = _F,
			AntiKick = _F,
			PlatformSpoof = "PC",
			HopTo = "Lowest Ping",
			HopTimer = _F,
			HopTimerMinutes = 15,
			ServerLinkInput = "",
		}
		local R = {}
		local T = {}
		local U = {
			LockTarget = nil,
			LastParryAt = 0,
			LastDodgeAt = 0,
			LastComboAt = 0,
			MacroRecording = {},
			MacroRecordStart = 0,
			MacroPlaying = _F,
			CustomHitboxes = {},
			LoggedAnims = {},
			LoggedEffects = {},
			VisualizedParts = {},
			TestParts = {},
			OriginalCanCollide = {},
			OriginalHitboxSizes = {},
			OriginalLighting = nil,
			DecalApplied = {},
			EspObjects = {},
			HudEspObjects = {},
			HopTimerToken = 0,
			TripCount = 0,
			AntiKickHooked = _F,
			OrigNamecall = nil,
			StatusLabels = {},
		}
		local function V(W, fn, ...)
			local ok, X = _pc(fn, ...)
			if not ok and not T[W] then
				T[W] = _T
				warn("[KatalystHub:" .. H .. "] " .. _ts(W) .. ": " .. _ts(X))
			end
			return ok, X
		end
		local function W(X)
			local Y = R[X]
			if Y then
				if _tf(Y) == "RBXScriptConnection" or (type(Y) == "table" and type(Y.Disconnect) == "function") then
					_pc(function()
						Y:Disconnect()
					end)
				end
				R[X] = nil
			end
		end
		local function X(Y, Z, fn)
			W(Y)
			Q[Y] = _T
			_tks(function()
				while Q[Y] and not G.Unloaded do
					V("Loop:" .. Y, fn)
					_tkw(Z)
				end
			end)
		end
		local Y = {}
		function Y.getChar(Z)
			Z = Z or F
			return Z and Z.Character or nil
		end
		function Y.getHum(Z)
			Z = Z or Y.getChar()
			return Z and Z:FindFirstChildOfClass("Humanoid") or nil
		end
		function Y.getRoot(Z)
			Z = Z or Y.getChar()
			return Z and (Z:FindFirstChild("HumanoidRootPart") or Z.PrimaryPart) or nil
		end
		function Y.getInputRemote()
			if not F then
				return nil
			end
			local bp = F:FindFirstChild("Backpack")
			local Z = bp and bp:FindFirstChild("Input")
			if Z and Z:IsA("RemoteEvent") then
				return Z
			end
			local aa = Y.getChar()
			Z = aa and aa:FindFirstChild("Input")
			if Z and Z:IsA("RemoteEvent") then
				return Z
			end
			return nil
		end
		function Y.findRemote(Z)
			local aa = j:FindFirstChild(Z, _T)
			if aa and (aa:IsA("RemoteEvent") or aa:IsA("RemoteFunction")) then
				return aa
			end
			local ab = Y.getChar()
			if ab then
				local cr = ab:FindFirstChild(Z, _T)
				if cr and (cr:IsA("RemoteEvent") or cr:IsA("RemoteFunction")) then
					return cr
				end
			end
			return nil
		end
		function Y.isTeammate(Z)
			if not Z or not F or Z == F then
				return _F
			end
			if F.Team and Z.Team then
				return F.Team == Z.Team
			end
			return _F
		end
		function Y.getLiveModels()
			local Z = workspace:FindFirstChild("Live")
			if Z then
				return Z:GetChildren()
			end
			local aa = {}
			for _, ab in _ip(e:GetPlayers()) do
				if ab.Character then
					_tin(aa, ab.Character)
				end
			end
			return aa
		end
		function Y.isEnemyModel(Z, aa)
			if not Z or not Z.Parent or not Z:IsA("Model") then
				return _F
			end
			if Z == Y.getChar() then
				return _F
			end
			local ab = Z:FindFirstChildOfClass("Humanoid")
			local ac = Z:FindFirstChild("HumanoidRootPart") or Z.PrimaryPart
			if not ab or not ac or ab.Health <= 0 then
				return _F
			end
			local ad = e:GetPlayerFromCharacter(Z)
			if aa then
				if ad and Q.IgnorePlayers then
					return _F
				end
				if not ad and Q.IgnoreMobs then
					return _F
				end
				if Q.TargetPlayerName ~= "-- None --" and ad and ad.Name ~= Q.TargetPlayerName then
					return _F
				end
				if Q.TargetPlayerName ~= "-- None --" and not ad then
					return _F
				end
			end
			if Q.LockTeamCheck and ad and Y.isTeammate(ad) then
				return _F
			end
			return _T
		end
		function Y.getNearestEnemy(Z, aa)
			local ab = Y.getRoot()
			if not ab then
				return nil, math.huge
			end
			local ac, ad = nil, Z or math.huge
			for _, ae in _ip(Y.getLiveModels()) do
				if Y.isEnemyModel(ae, aa) then
					local ag = ae:FindFirstChild("HumanoidRootPart") or ae.PrimaryPart
					if ag then
						local ah = (ag.Position - ab.Position).Magnitude
						if ah < ad then
							ad = ah
							ac = ae
						end
					end
				end
			end
			return ac, ad
		end
		function Y.isLookingAtUs(Z, aa)
			if not Q.APCheckLookingAtUs then
				return _T
			end
			if not Z or not aa then
				return _F
			end
			local ab = (aa.Position - Z.Position)
			if ab.Magnitude < 0.001 then
				return _T
			end
			return Z.CFrame.LookVector:Dot(ab.Unit) > 0.25
		end
		function Y.getPlayerNames()
			local Z = { "-- None --" }
			for _, aa in _ip(e:GetPlayers()) do
				if aa ~= F then
					_tin(Z, aa.Name)
				end
			end
			return Z
		end
		function Y.ensureFolders()
			if type(isfolder) == "function" and type(makefolder) == "function" then
				for _, Z in _ip({
					"KatalystHub",
					"KatalystHub/ABA",
					"KatalystHub/Macros",
					"KatalystHub/AutoParryABA",
					"KatalystHub/AutoParryABA/hitboxes",
					"KatalystHub/AutoParryABA/timings",
					"ABA_MorphData",
					"ABA_MorphData/Morphs",
				}) do
					if not isfolder(Z) then
						_pc(makefolder, Z)
					end
				end
			end
		end
		function Y.listMacroFiles()
			Y.ensureFolders()
			local Z = {}
			if type(listfiles) == "function" then
				local ok, aa = _pc(listfiles, "KatalystHub/Macros")
				if ok and type(aa) == "table" then
					for _, f in _ip(aa) do
						local ab = _ts(f):match("([^/\\]+)%.txt$") or _ts(f):match("([^/\\]+)%.json$")
						if ab then
							_tin(Z, ab)
						end
					end
				end
			end
			if #Z == 0 then
				_tin(Z, "Macro_1")
			end
			return Z
		end
		function Y.fireBlock(on)
			local Z = Y.getInputRemote()
			if Z then
				V("BlockRemote", Z.FireServer, Z, on and "BlockOn" or "BlockOff")
			end
		end
		function Y.fireM1(Z)
			local aa = Y.getInputRemote()
			local ab = Y.getHum()
			local ac = workspace.CurrentCamera
			if aa and ab and ac then
				local ad = Z and _cf(Z.Position) or ac.CFrame
				V(
					"M1Remote",
					aa.FireServer,
					aa,
					"M1",
					{ air = ab.FloorMaterial == Enum.Material.Air, skeyreal = _F, skeydown = _T, mousehit = ad, md = _vn() }
				)
			end
		end
		function Y.sendKey(Z, aa)
			V("SendKey", function()
				B:SendKeyEvent(aa, Z, _F, game)
			end)
		end
		function Y.sendMouse1(Z)
			V("SendMouse1", function()
				B:SendMouseButtonEvent(0, 0, 0, Z, game, 0)
			end)
		end
		function Y.runMacroJson(Z, aa)
			if type(Z) ~= "string" or #Z == 0 then
				return
			end
			local ok, ab = _pc(u.JSONDecode, u, Z)
			if not ok or type(ab) ~= "table" then
				return
			end
			U.MacroPlaying = _T
			local ac = {}
			local ad = _F
			for _, ae in _ip(ab) do
				if G.Unloaded or (aa and not Q[aa]) then
					break
				end
				if type(ae) == "string" then
					if ae:sub(1, 1) == "=" then
						local ag = _tn(ae:sub(2)) or 0
						if ag > 0 then
							_tkw(_mn(ag, 5))
						end
					elseif ae == "m1+" then
						ad = _T
						Y.sendMouse1(_T)
					elseif ae == "m1-" then
						ad = _F
						Y.sendMouse1(_F)
					else
						local ag = ae:sub(-1)
						local ah = ae:sub(1, -2)
						local kc = K[ah]
						if kc then
							if ag == "+" then
								ac[kc] = _T
								Y.sendKey(kc, _T)
							elseif ag == "-" then
								ac[kc] = nil
								Y.sendKey(kc, _F)
							end
						end
					end
				end
			end
			if ad then
				Y.sendMouse1(_F)
			end
			for kc in _pr(ac) do
				Y.sendKey(kc, _F)
			end
			U.MacroPlaying = _F
		end
		local Z = {}
		function Z.triggerParry(aa)
			local ab = os.clock()
			if ab - U.LastParryAt < 0.25 then
				return
			end
			U.LastParryAt = ab
			Y.fireBlock(_T)
			_tkd(0.18, function()
				if not Q.HoldBlock then
					Y.fireBlock(_F)
				end
				if Q.AutoM1Trade and not G.Unloaded then
					local ac = Y.getRoot()
					if ac and aa and (aa.Position - ac.Position).Magnitude <= Q.APM1Range then
						Y.fireM1(aa)
					end
				end
			end)
		end
		function Z.triggerFeintRoll()
			local aa = Y.getRoot()
			local ab = Y.getHum()
			if not aa or not ab then
				return
			end
			local ac = {
				Backward = -aa.CFrame.LookVector,
				Forward = aa.CFrame.LookVector,
				Left = -aa.CFrame.RightVector,
				Right = aa.CFrame.RightVector,
			}
			local ad = ac[Q.RollDirection] or -aa.CFrame.LookVector
			aa.AssemblyLinearVelocity = _vn(ad.X * 55, aa.AssemblyLinearVelocity.Y, ad.Z * 55)
			Y.sendKey(Enum.KeyCode.Q, _T)
			_tkd(0.06, function()
				Y.sendKey(Enum.KeyCode.Q, _F)
			end)
		end
		function Z.updateAutoParry()
			local aa = Y.getRoot()
			if not aa then
				return
			end
			if Q.AutoParryEnabled then
				for _, ab in _ip(Y.getLiveModels()) do
					if Y.isEnemyModel(ab, _T) then
						local ac = ab:FindFirstChild("HumanoidRootPart") or ab.PrimaryPart
						local ad = ab:FindFirstChildOfClass("Humanoid")
						if ac and ad and (ac.Position - aa.Position).Magnitude <= Q.AutoParryRange then
							if Y.isLookingAtUs(ac, aa) then
								local ae = ab:FindFirstChild("UsingSkill")
								local ag = ad:GetPlayingAnimationTracks()
								local ah = (ae ~= nil and _ts(ae.Value) ~= "")
								local ai = _F
								if not ah then
									for _, tr in _ip(ag) do
										local aj = tr.Animation and _ts(tr.Animation.AnimationId):match("%d+")
										if
											aj
											and (
												L[aj]
												or U.CustomHitboxes[aj]
												or tr.Priority == Enum.AnimationPriority.Action
												or tr.Priority == Enum.AnimationPriority.Action2
											)
										then
											ah = _T
											if tr.TimePosition < 0.08 and tr.Speed == 0 then
												ai = _T
											end
											break
										end
									end
								end
								if ai and Q.AutoFeint then
									Z.triggerFeintRoll()
									break
								elseif ah then
									Z.triggerParry(ac)
									break
								end
							end
						end
					end
				end
			end
			if Q.BlockProjectiles then
				local ab = workspace:FindFirstChild("Thrown")
				if ab then
					for _, ac in _ip(ab:GetChildren()) do
						local ad = ac:IsA("BasePart") and ac.Position
							or (ac:IsA("Model") and ac.PrimaryPart and ac.PrimaryPart.Position)
						if ad and (ad - aa.Position).Magnitude <= Q.AutoParryRange then
							Z.triggerParry(nil)
							break
						end
					end
				end
			end
		end
		function Z.updateLockOn()
			local aa = workspace.CurrentCamera
			local ab = Y.getRoot()
			if not aa or not ab then
				return
			end
			if Q.APLockMode == "Sticky" and U.LockTarget and Y.isEnemyModel(U.LockTarget, _F) then
				local ac = U.LockTarget:FindFirstChild("HumanoidRootPart") or U.LockTarget.PrimaryPart
				if ac and (ac.Position - ab.Position).Magnitude <= 140 then
					aa.CFrame = _CF.lookAt(aa.CFrame.Position, ac.Position + _vn(0, 1.5, 0))
					return
				end
			end
			local ac = Y.getNearestEnemy(140, _F)
			U.LockTarget = ac
			if ac then
				local ad = ac:FindFirstChild("HumanoidRootPart") or ac.PrimaryPart
				if ad then
					aa.CFrame = _CF.lookAt(aa.CFrame.Position, ad.Position + _vn(0, 1.5, 0))
				end
			end
		end
		function Z.clearVisualizedHitboxes()
			for _, p in _ip(U.VisualizedParts) do
				if p and p.Parent then
					p:Destroy()
				end
			end
			table.clear(U.VisualizedParts)
		end
		function Z.spawnVisualizerBox(cf, aa, ab, ac)
			local p = _iw("Part")
			p.Name = "ZeroHitboxViz"
			p.Anchored = _T
			p.CanCollide = _F
			p.CanTouch = _F
			p.CanQuery = _F
			p.CFrame = cf
			p.Size = aa
			p.Color = ab
			p.Material = Enum.Material.ForceField
			p.Transparency = Q.HitboxTransparency
			p.Parent = workspace
			_tin(U.VisualizedParts, p)
			_tkd(ac or 0.12, function()
				if p and p.Parent then
					p:Destroy()
				end
			end)
			return p
		end
		function Z.updateHitboxVisualizer()
			if not Q.HitboxVisualizerEnabled then
				return
			end
			local aa = Y.getChar()
			for _, ab in _ip(Y.getLiveModels()) do
				local ac = (ab == aa)
				if (ac and Q.ShowPlayerHitboxes) or (not ac and Q.ShowEnemyHitboxes) then
					local ad = ab:FindFirstChildOfClass("Humanoid")
					local ae = ab:FindFirstChild("HumanoidRootPart") or ab.PrimaryPart
					if ad and ae and ad.Health > 0 then
						local ag = ab:FindFirstChild("UsingSkill") ~= nil
						if not ag then
							for _, tr in _ip(ad:GetPlayingAnimationTracks()) do
								if
									tr.Priority == Enum.AnimationPriority.Action
									or tr.Priority == Enum.AnimationPriority.Action2
								then
									ag = _T
									break
								end
							end
						end
						if ag then
							local ah = ac and Q.PlayerHitboxColor or Q.EnemyHitboxColor
							Z.spawnVisualizerBox(
								ae.CFrame * _cf(0, 0, -4),
								_vn(Q.HitboxSizeX, Q.HitboxSizeY, Q.HitboxSizeZ),
								ah,
								0.1
							)
						end
					end
				end
			end
		end
		local aa = {}
		function aa.performDodge(ab)
			local ac = os.clock()
			if ac - U.LastDodgeAt < 0.35 then
				return
			end
			local ad = Y.getRoot()
			if not ad then
				return
			end
			local ae, ag = Y.getNearestEnemy(18, _T)
			if not ae or ag > 18 then
				return
			end
			local ah = ae:FindFirstChildOfClass("Humanoid")
			local ai = ae:FindFirstChild("HumanoidRootPart")
			if not ah or not ai then
				return
			end
			local aj = ae:FindFirstChild("UsingSkill") ~= nil
			if not aj then
				for _, tr in _ip(ah:GetPlayingAnimationTracks()) do
					if
						tr.Priority == Enum.AnimationPriority.Action
						or tr.Priority == Enum.AnimationPriority.Action2
					then
						aj = _T
						break
					end
				end
			end
			if not aj then
				return
			end
			U.LastDodgeAt = ac
			if ab == "Wuxian" or ab == "MUI" or ab == "Flashstep" then
				local ak = (math.random(0, 1) == 0 and 1 or -1) * 14
				ad.CFrame = ad.CFrame * _cf(ak, 0, -4)
			elseif ab == "Kiritsugu" or ab == "Raiden" then
				ad.CFrame = ai.CFrame * _cf(0, 0, 5)
			elseif ab == "Mob" then
				ad.CFrame = ad.CFrame * _cf(0, 6, 10)
			end
		end
		function aa.updateDodges()
			if Q.WuxianDodge then
				aa.performDodge("Wuxian")
			elseif Q.UIDodge then
				aa.performDodge("MUI")
			elseif Q.KiritsuguDodge then
				aa.performDodge("Kiritsugu")
			elseif Q.RaidenDodge then
				aa.performDodge("Raiden")
			elseif Q.MobDodge then
				aa.performDodge("Mob")
			elseif Q.FlashstepDodge then
				aa.performDodge("Flashstep")
			end
			local ab = Y.getChar()
			local ac = Y.getRoot(ab)
			if ab and ac then
				if Q.BakugoDashSpam and ab:FindFirstChild("ExplodDodge") then
					Y.sendKey(Enum.KeyCode.W, _T)
					_tkd(0.05, function()
						Y.sendKey(Enum.KeyCode.W, _F)
					end)
				end
				if Q.NatsuDashSpam and ab:FindFirstChild("NatsuTP") then
					Y.sendKey(Enum.KeyCode.W, _T)
					_tkd(0.05, function()
						Y.sendKey(Enum.KeyCode.W, _F)
					end)
				end
				if Q.GojoBlueBuff then
					if not ab:FindFirstChild("BlueBuff") then
						local hl = _iw("Highlight")
						hl.Name = "BlueBuff"
						hl.FillTransparency = 1
						hl.OutlineColor = _cr(50, 50, 255)
						hl.Parent = ab
					end
				else
					local hl = ab:FindFirstChild("BlueBuff")
					if hl then
						hl:Destroy()
					end
				end
			end
		end
		function aa.updateHeadride(dt)
			local ab = Y.getRoot()
			if not ab then
				return
			end
			local ac = Y.getNearestEnemy(160, _T)
			if not ac then
				return
			end
			local ad = ac:FindFirstChild("Head") or ac:FindFirstChild("HumanoidRootPart")
			if not ad then
				return
			end
			local ae = ad.Position + _vn(0, 4.2, 0)
			local ag = ae - ab.Position
			local ah = _mn(ag.Magnitude, Q.HeadrideGlideSpeed * dt)
			if ag.Magnitude > 0.25 then
				ab.CFrame = _CF.lookAt(ab.Position + ag.Unit * ah, ad.Position)
			else
				ab.CFrame = _CF.lookAt(ae, ad.Position)
			end
		end
		function aa.updateHazards()
			local ab = workspace:FindFirstChild("Thrown")
			if ab then
				for _, ac in _ip(ab:GetChildren()) do
					if Q.AntiDeidara and ac.Name == "Ball" and ac:FindFirstChild("explode_1.wav") then
						local ti = ac:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
					end
					if Q.ViewDeidara and ac.Name == "Ball" and ac:FindFirstChild("explode_1.wav") then
						if ac:IsA("BasePart") and ac.Transparency == 1 then
							ac.Transparency = 0
						end
					end
					if Q.AntiRisotto and ac.Name:match("Server") then
						local ti = ac:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
					end
					if Q.ViewRisotto and ac.Name:match("Server") and ac:FindFirstChild("TouchInterest") then
						if ac:IsA("BasePart") and ac.Transparency == 1 then
							ac.Transparency = 0.5
						end
					end
					if Q.AntiSubway and ac.Name:lower():match("subway") then
						local ti = ac:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
					end
					if Q.AntiPools and (ac.Name == "LavaPool" or ac.Name == "GrayFloor") then
						local ti = ac:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
					end
					if Q.AntiGiorno and ac.Name:lower():match("flower") then
						local ti = ac:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
					end
					if (Q.AntiTobi or Q.ViewTobi) and ac.Name:lower():match("tobi") then
						if Q.AntiTobi then
							local ti = ac:FindFirstChild("TouchInterest")
							if ti then
								ti:Destroy()
							end
						end
						if Q.ViewTobi and ac:IsA("BasePart") and ac.Transparency == 1 then
							ac.Transparency = 0.25
						end
					end
				end
			end
			local ac = workspace:FindFirstChild("ClearEachMatch")
			if ac then
				for _, ad in _ip(ac:GetChildren()) do
					if Q.AntiRaiden and ad.Name == "Claymore" then
						local ti = ad:FindFirstChild("TouchInterest")
						if ti then
							ti:Destroy()
						end
						local ae = ad:FindFirstChild("Toucher")
						if ae then
							ae:Destroy()
						end
					end
					if (Q.AntiTobi or Q.ViewTobi) and ad.Name:lower():match("trap") then
						if Q.AntiTobi then
							local ti = ad:FindFirstChild("TouchInterest")
							if ti then
								ti:Destroy()
							end
						end
						if Q.ViewTobi and ad:IsA("BasePart") and ad.Transparency == 1 then
							ad.Transparency = 0.25
						end
					end
				end
			end
			local ad = Y.getChar()
			local ae = Y.getRoot(ad)
			local ag = F and F:FindFirstChild("PlayerGui")
			if Q.AntiInosuke and ag then
				local ah = ag:FindFirstChild("InosukeBlind", _T)
				if ah then
					ah:Destroy()
				end
			end
			if Q.AntiBlind then
				for _, ah in _ip(D:GetChildren()) do
					if (ah:IsA("ColorCorrectionEffect") or ah:IsA("BlurEffect")) and ah.Name:lower():match("solar") then
						ah.Enabled = _F
					end
				end
				if ag then
					local ah = ag:FindFirstChild("SolarFlare", _T)
					if ah and ah:IsA("GuiObject") then
						ah.Visible = _F
					end
				end
			end
			if Q.AntiSnail and ad then
				local ah = ad:FindFirstChild("Snail") or ad:FindFirstChild("SnailTransform")
				if ah then
					ah:Destroy()
				end
			end
			if Q.TodorokiDefrost and ad then
				local ah = ad:FindFirstChild("TemperatureMeter") or (ag and ag:FindFirstChild("TemperatureMeter", _T))
				if ah then
					if ah:IsA("NumberValue") or ah:IsA("IntValue") then
						ah.Value = 0
					elseif ah:IsA("GuiObject") then
						ah.Visible = _F
					end
				end
			end
			if Q.RukiaBankaiReset and ad and ae and ae:FindFirstChild("RukiaBankai") then
				if not U.RukiaResetting then
					U.RukiaResetting = _T
					_tks(function()
						_tkw(4)
						local ah = Y.getChar()
						if ah and ah:FindFirstChildOfClass("Humanoid") then
							ah:BreakJoints()
						end
						_tkw(3)
						U.RukiaResetting = _F
					end)
				end
			end
		end
		local ab = {}
		function ab.updateAssists()
			local ac = Y.getChar()
			local ad = F and F:FindFirstChild("PlayerGui")
			if Q.BlackFlashCheck and ac then
				local bf = ac:FindFirstChild("BlackFlashCheck") or (ad and ad:FindFirstChild("BlackFlashCheck", _T))
				if bf and math.random(1, 100) <= Q.BlackFlashChance then
					Y.sendMouse1(_T)
					_tkw(0.04)
					Y.sendMouse1(_F)
				end
			end
			if Q.KokushiboTiming and ac then
				local kt = ac:FindFirstChild("KokushiboTiming") or (ad and ad:FindFirstChild("KokushiboTiming", _T))
				if kt and math.random(1, 100) <= Q.KokushiboChance then
					Y.sendMouse1(_T)
					_tkw(0.04)
					Y.sendMouse1(_F)
				end
			end
			if (Q.AutoTengenOsu or Q.AutoMikuOsu) and ad then
				for _, ae in _ip(ad:GetDescendants()) do
					if ae:IsA("TextButton") or ae:IsA("ImageButton") then
						local n = ae.Name:lower()
						if
							(
								Q.AutoTengenOsu
								and (n:match("tengen") or n:match("osu"))
								and math.random(1, 100) <= Q.TengenChance
							) or (Q.AutoMikuOsu and n:match("miku"))
						then
							if ae.Visible then
								_pc(function()
									E.SelectedObject = ae
									B:SendKeyEvent(_T, Enum.KeyCode.Return, _F, game)
									B:SendKeyEvent(_F, Enum.KeyCode.Return, _F, game)
									E.SelectedObject = nil
								end)
							end
						end
					end
				end
			end
			if Q.AutoNanamiBlackFlash and ad then
				local ae = ad:FindFirstChild("NanamiCutGUI")
				if ae and ae.Enabled then
					Y.sendMouse1(_T)
					_tkw(0.04)
					Y.sendMouse1(_F)
				end
			end
			if Q.AutoThunderBagua and ac then
				local ae, ag = Y.getNearestEnemy(Q.ThunderBaguaRange, _T)
				if ae and ag <= Q.ThunderBaguaRange then
					local ah = Y.getInputRemote()
					local ai = workspace.CurrentCamera
					if ah and ai then
						V(
							"ThunderBagua",
							ah.FireServer,
							ah,
							"UseMove",
							{
								air = _F,
								neutral = _F,
								campos = ai.CFrame.Position,
								range = "2",
								ToolName = "Thunder Bagua",
								running = _T,
								camdir = ai.CFrame.LookVector,
								targ = ae,
								teamtarg = ae,
								mousehit = ai.CFrame,
							}
						)
					end
				end
			end
			if Q.AutoRikkaStarter then
				local ae, ag = Y.getNearestEnemy(18, _T)
				if ae and ag <= 18 and not U.MacroPlaying then
					Y.runMacroJson(M["Rikka"], "AutoRikkaStarter")
				end
			end
		end
		function ab.onUsingSkill(ac)
			if not Q.NanamiAuto2 then
				return
			end
			if ac and ac.Name == "UsingSkill" and _ts(ac.Value) == "7:3 Combo" then
				local ad = Y.getInputRemote()
				local ae = workspace.CurrentCamera
				local ag = Y.getNearestEnemy(45, _T)
				if ad and ae and ag then
					for _ = 1, 3 do
						if not Q.NanamiAuto2 or G.Unloaded then
							break
						end
						V(
							"Nanami73",
							ad.FireServer,
							ad,
							"UseMove",
							{
								air = _F,
								neutral = _F,
								campos = ae.CFrame.Position,
								range = "2",
								ToolName = "7:3 Combo",
								running = _T,
								camdir = ae.CFrame.LookVector,
								targ = ag,
								teamtarg = ag,
								mousehit = ae.CFrame,
							}
						)
						_tkw(0.1)
					end
				end
			end
		end
		function ab.redirectProjectiles()
			local ac = workspace:FindFirstChild("Thrown")
			if not ac then
				return
			end
			local ad = {}
			local ae = Y.getChar()
			for _, ag in _ip(Y.getLiveModels()) do
				if ag ~= ae and Y.isEnemyModel(ag, _F) then
					local ah = ag.PrimaryPart or ag:FindFirstChild("HumanoidRootPart")
					if ah then
						_tin(ad, ah)
					end
				end
			end
			if #ad == 0 then
				return
			end
			local ag = {
				{ flag = "GojoHollowPurple", pat = "purple" },
				{ flag = "GojoBlueUlt", pat = "blue" },
				{ flag = "KazumaSniper", pat = "arrow" },
				{ flag = "GaaraGreatTsunami", pat = "tsunami" },
				{ flag = "AcceleratorQuake", pat = "quake" },
				{ flag = "YusukeSpiritGun", pat = "spirit" },
				{ flag = "AkainuFist", pat = "fist" },
				{ flag = "IchigoTSGetsuga", pat = "getsuga" },
				{ flag = "RengokuFlamingTiger", pat = "tiger" },
				{ flag = "DekuDelawareSmash", pat = "delaware" },
				{ flag = "OldJosephJeep", pat = "jeep" },
				{ flag = "OldJosephBarrel", pat = "barrel" },
				{ flag = "GrimjowPantherClaw", pat = "panther" },
				{ flag = "SuperDummyKillBlock", pat = "kill" },
			}
			for _, ah in _ip(ac:GetChildren()) do
				local ai = ah.Name:lower()
				local aj = _F
				for _, r in _ip(ag) do
					if Q[r.flag] and ai:match(r.pat) then
						aj = _T
						break
					end
				end
				if aj then
					local ak = ad[math.random(1, #ad)]
					if ah:IsA("Model") then
						ah:PivotTo(ak.CFrame)
					elseif ah:IsA("BasePart") then
						ah.CFrame = ak.CFrame
					end
				end
				if Q.ExpandRasengan and ah.Name == "RasenganPart" and ah:IsA("BasePart") then
					ah.Size = _vn(Q.RasenganX, Q.RasenganY, Q.RasenganZ)
				end
				if Q.HitboxExpander then
					local ti = ah:FindFirstChild("TouchInterest")
					if ti and ah:IsA("BasePart") then
						if not U.OriginalHitboxSizes[ah] then
							U.OriginalHitboxSizes[ah] = ah.Size
						end
						ah.Size = U.OriginalHitboxSizes[ah] * Q.HitboxSize
					end
				elseif U.OriginalHitboxSizes[ah] and ah:IsA("BasePart") then
					ah.Size = U.OriginalHitboxSizes[ah]
					U.OriginalHitboxSizes[ah] = nil
				end
				if Q.CloneTP and (ai:match("clone") or ah.Name == "CloneThrown") then
					local ak = Y.getNearestEnemy(200, _T)
					local al = ak and (ak:FindFirstChild("HumanoidRootPart") or ak.PrimaryPart)
					if al then
						if ah:IsA("Model") then
							ah:PivotTo(al.CFrame)
						elseif ah:IsA("BasePart") then
							ah.CFrame = al.CFrame
						end
					end
				end
			end
		end
		local ac = {}
		function ac.clearPlayerEsp()
			for ad, ae in _pr(U.EspObjects) do
				if ae.Highlight and ae.Highlight.Parent then
					ae.Highlight:Destroy()
				end
				if ae.Billboard and ae.Billboard.Parent then
					ae.Billboard:Destroy()
				end
				U.EspObjects[ad] = nil
			end
		end
		function ac.clearHudEsp()
			for ad, ae in _pr(U.HudEspObjects) do
				if ae.Gui and ae.Gui.Parent then
					ae.Gui:Destroy()
				end
				U.HudEspObjects[ad] = nil
			end
		end
		function ac.updatePlayerEsp()
			if not Q.PlayerESPEnabled then
				ac.clearPlayerEsp()
				return
			end
			local ad = Y.getRoot()
			local ae = workspace.CurrentCamera
			local ag, ah = nil, math.huge
			if Q.ESPNearestOnly and ad then
				for _, ai in _ip(e:GetPlayers()) do
					if ai ~= F and ai.Character then
						local r = ai.Character:FindFirstChild("HumanoidRootPart")
						if r then
							local d = (r.Position - ad.Position).Magnitude
							if d < ah then
								ah = d
								ag = ai
							end
						end
					end
				end
			end
			for _, ai in _ip(e:GetPlayers()) do
				local aj = ai.Character
				local ak = aj and aj:FindFirstChildOfClass("Humanoid")
				local al = aj and aj:FindFirstChild("HumanoidRootPart")
				local am = (aj ~= nil and ak ~= nil and al ~= nil and ak.Health > 0)
				if ai == F and not Q.ShowLocalESP then
					am = _F
				end
				if Q.ESPNearestOnly and ai ~= ag then
					am = _F
				end
				if Q.ESPTargetOnly and Q.ESPTargetPlayer ~= "-- None --" and ai.Name ~= Q.ESPTargetPlayer then
					am = _F
				end
				if am and ad and (al.Position - ad.Position).Magnitude > Q.ESPDist then
					am = _F
				end
				if not am then
					local an = U.EspObjects[ai]
					if an then
						if an.Highlight then
							an.Highlight.Enabled = _F
						end
						if an.Billboard then
							an.Billboard.Enabled = _F
						end
					end
				else
					local an = U.EspObjects[ai]
					if not an then
						an = {}
						U.EspObjects[ai] = an
					end
					if Q.ESPChams or Q.ESPGlow then
						if not an.Highlight or an.Highlight.Parent ~= aj then
							if an.Highlight then
								an.Highlight:Destroy()
							end
							local hl = _iw("Highlight")
							hl.Name = "ZeroPlayerESP"
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = aj
							an.Highlight = hl
						end
						an.Highlight.Enabled = _T
						an.Highlight.FillColor = Q.PlayerESPColor
						an.Highlight.OutlineColor = Q.PlayerESPColor
						an.Highlight.FillTransparency = Q.ESPChams and 0.65 or 1
						an.Highlight.OutlineTransparency = Q.ESPGlow and 0 or 0.35
					elseif an.Highlight then
						an.Highlight.Enabled = _F
					end
					if Q.ESPShowName or Q.ESPShowHP or Q.ESPShowDist or Q.ESPShowWeapon or Q.ESPBoxes then
						if not an.Billboard or an.Billboard.Parent ~= al then
							if an.Billboard then
								an.Billboard:Destroy()
							end
							local bb = _iw("BillboardGui")
							bb.Name = "ZeroEspTag"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(180, 60)
							bb.StudsOffsetWorldSpace = _vn(0, 3.2, 0)
							bb.Parent = al
							local ao = _iw("TextLabel")
							ao.Name = "Info"
							ao.Size = _us(1, 1)
							ao.BackgroundTransparency = 1
							ao.Font = Enum.Font.GothamBold
							ao.TextSize = 13
							ao.TextStrokeTransparency = 0.25
							ao.Parent = bb
							an.Billboard = bb
							an.Label = ao
						end
						an.Billboard.Enabled = _T
						local ao = {}
						if Q.ESPShowName then
							_tin(ao, ai.DisplayName)
						end
						if Q.ESPShowHP then
							_tin(ao, _sf("[%d/%d HP]", _mf(ak.Health), _mf(ak.MaxHealth)))
						end
						if Q.ESPShowDist and ad then
							_tin(ao, _sf("%dm", _mf((al.Position - ad.Position).Magnitude)))
						end
						if Q.ESPShowWeapon then
							local ap = aj:FindFirstChildOfClass("Tool")
							if ap then
								_tin(ao, "<" .. ap.Name .. ">")
							end
						end
						an.Label.TextColor3 = Q.PlayerESPColor
						an.Label.Text = _tcc(ao, " ")
					elseif an.Billboard then
						an.Billboard.Enabled = _F
					end
				end
			end
		end
		function ac.updateHudEsp()
			if not Q.HudESPEnabled then
				ac.clearHudEsp()
				return
			end
			local ad = workspace.CurrentCamera
			for _, ae in _ip(e:GetPlayers()) do
				local ag = ae.Character
				local ah = ag and ag:FindFirstChildOfClass("Humanoid")
				local ai = ag and ag:FindFirstChild("HumanoidRootPart")
				local aj = (ag ~= nil and ah ~= nil and ai ~= nil and ah.Health > 0)
				if ae == F and not Q.HudESPSelf then
					aj = _F
				end
				if Q.HudESPTeam and Y.isTeammate(ae) then
					aj = _F
				end
				if not aj then
					local ex = U.HudEspObjects[ae]
					if ex and ex.Gui then
						ex.Gui.Enabled = _F
					end
				else
					local ak = U.HudEspObjects[ae]
					if not ak then
						ak = {}
						U.HudEspObjects[ae] = ak
					end
					if not ak.Gui or ak.Gui.Parent ~= ai then
						if ak.Gui then
							ak.Gui:Destroy()
						end
						local bb = _iw("BillboardGui")
						bb.Name = "ZeroHudESP"
						bb.AlwaysOnTop = _T
						bb.StudsOffsetWorldSpace = _vn(0, 4.2, 0)
						bb.Parent = ai
						local al = _iw("TextLabel")
						al.Size = _us(1, 1)
						al.BackgroundTransparency = 0.35
						al.BackgroundColor3 = _cr(16, 18, 24)
						al.Font = Enum.Font.Code
						al.TextSize = 12
						al.TextStrokeTransparency = 0.4
						al.Parent = bb
						ak.Gui = bb
						ak.Label = al
					end
					ak.Gui.Enabled = _T
					local al = 20 * Q.HudESPSize
					if Q.HudESPScale and ad then
						local d = (ad.CFrame.Position - ai.Position).Magnitude
						al = _mc(d / 2, al, al * 3)
					end
					ak.Gui.Size = _uo(_mc(al * 5, 90, 220), 28)
					local am = ae.Name
					if Q.HudESPHealth then
						am = am .. _sf(" | %d%%", _mf((ah.Health / _mx(ah.MaxHealth, 1)) * 100))
					end
					if Q.HudESPUlt then
						local an = ag:FindFirstChild("Mode") or ae:FindFirstChild("Mode")
						if an and an:IsA("ValueBase") then
							am = am .. " | Ult:" .. _ts(an.Value)
						end
					end
					if Q.HudESPMoves then
						local an = ag:FindFirstChild("UsingSkill")
						if an and _ts(an.Value) ~= "" then
							am = am .. " [" .. _ts(an.Value) .. "]"
						end
					end
					ak.Label.TextColor3 = Q.HudESPColor
					ak.Label.Text = am
				end
			end
		end
		local ad = {}
		function ad.fetchPublicServers(ae)
			local ag = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				ae or "Asc"
			)
			local ok, ah = _pc(game.HttpGet, game, ag)
			if not ok or type(ah) ~= "string" then
				return {}
			end
			local ai, aj = _pc(u.JSONDecode, u, ah)
			if not ai or type(aj) ~= "table" or type(aj.data) ~= "table" then
				return {}
			end
			local ak = {}
			for _, al in _ip(aj.data) do
				if al.id and al.id ~= game.JobId and (al.playing or 0) < (al.maxPlayers or 100) then
					_tin(ak, al)
				end
			end
			return ak
		end
		function ad.hop()
			local ae = Q.HopTo
			local ag = ad.fetchPublicServers(ae == "Smallest" and "Asc" or "Desc")
			if #ag == 0 then
				G:Notify({ Title = "Server Hop", Description = "No other server found, rejoining", Time = 3 })
				q:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
				return
			end
			local ah = ag[1]
			if ae == "Random" then
				ah = ag[math.random(1, #ag)]
			elseif ae == "Lowest Ping" then
				for _, ai in _ip(ag) do
					if (ai.ping or math.huge) < (ah.ping or math.huge) then
						ah = ai
					end
				end
			end
			G:Notify({
				Title = "Server Hop",
				Description = _sf("Hopping to a server with %d players", ah.playing or 0),
				Time = 3,
			})
			q:TeleportToPlaceInstance(game.PlaceId, ah.id, F)
		end
		local ae = {}
		local ag = G:CreateWindow({
			Title = "KATALYST",
			SubTitle = "ABA",
			ConfigFolder = "KatalystHub_ABA",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ag:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau reconstruction over shared KatalystUI module",
				"Auto Parry, Lock On, Target Filters, Hitbox Visualizer & Builder",
				"Dodges, Hazard Removals, Perfect Timing Assists & 120-0 Auto Combos",
				"Projectile Redirects, Macro Builder, Gold Skin Farm, ESP & Server Hop",
			},
		})
		local ah = ag:AddCategory("Combat")
		local ai = ah:AddTab("Auto Parry", "shield")
		ae.ParryTab = ai
		local aj = ah:AddTab("Parry Builder", "hammer")
		ae.BuilderTab = aj
		local ak = ah:AddTab("Defense", "shield-check")
		ae.DefenseTab = ak
		local al = ag:AddCategory("Character")
		local am = al:AddTab("Auto Play", "swords")
		ae.AutoPlayTab = am
		local an = am:AddSubTab("Timing Assists", "sparkles")
		ae.TimingSub = an
		local ao = am:AddSubTab("120-0 Combos", "zap")
		ae.CombosSub = ao
		local ap = al:AddTab("Techs & Macros", "cpu")
		ae.TechMacroTab = ap
		local aq = ap:AddSubTab("Techs", "flame")
		ae.TechsSub = aq
		local ar = ap:AddSubTab("Macro Builder", "film")
		ae.MacroSub = ar
		local as = al:AddTab("Character Mods", "crosshair")
		ae.CharModsTab = as
		local at = al:AddTab("Gold & Skins", "crown")
		ae.GoldSkinsTab = at
		local au = ag:AddCategory("Visuals & Utility")
		local av = au:AddTab("ESP", "eye")
		ae.EspTab = av
		local aw = au:AddTab("Movement & Client", "sliders")
		ae.ClientTab = aw
		local ax = au:AddTab("Servers & Worlds", "server")
		ae.ServerTab = ax
		do
			local ay = ai:AddGroupbox("Auto Parry", "shield")
			local az = ay:AddToggle("AutoParryEnabled", {
				Text = "Auto Parry",
				Description = "Automatically blocks incoming M1s and skills in range",
				Default = _F,
				Callback = function(aA)
					Q.AutoParryEnabled = aA
					if aA then
						X("AutoParryEnabled", 0.05, Z.updateAutoParry)
					else
						W("AutoParryEnabled")
						if not Q.HoldBlock then
							Y.fireBlock(_F)
						end
					end
				end,
			})
			G:BindKeybind(az, { Default = Enum.KeyCode.P, Mode = "Toggle" })
			ay:AddToggle("AutoM1Trade", {
				Text = "Auto M1 Trade",
				Description = "Blocks their attack, then M1s back",
				Default = _F,
				Callback = function(aA)
					Q.AutoM1Trade = aA
				end,
			})
			ay:AddToggle("BlockProjectiles", {
				Text = "Block Projectiles",
				Description = "Blocks any projectile about to hit you",
				Default = _F,
				Callback = function(aA)
					Q.BlockProjectiles = aA
					if aA and not Q.AutoParryEnabled then
						X("BlockProjectiles", 0.05, Z.updateAutoParry)
					elseif not aA then
						W("BlockProjectiles")
					end
				end,
			})
			ay:AddToggle("AutoFeint", {
				Text = "Roll On Feint",
				Description = "Rolls out when an attacker feints",
				Default = _F,
				Callback = function(aA)
					Q.AutoFeint = aA
				end,
			})
			ay:AddDropdown("RollDirection", {
				Text = "Roll Direction",
				Values = { "Backward", "Forward", "Left", "Right" },
				Default = "Backward",
				Callback = function(aA)
					if type(aA) == "string" then
						Q.RollDirection = aA
					end
				end,
			})
			ay:AddSlider("AutoParryRange", {
				Text = "Parry Range",
				Description = "How close an attacker has to be",
				Default = 18,
				Min = 5,
				Max = 45,
				Decimals = 0,
				Callback = function(aA)
					Q.AutoParryRange = _tn(aA) or 18
				end,
			})
			ay:AddSlider("APM1Range", {
				Text = "M1 Range",
				Description = "How close it has to be to M1",
				Default = 10,
				Min = 4,
				Max = 20,
				Decimals = 0,
				Callback = function(aA)
					Q.APM1Range = _tn(aA) or 10
				end,
			})
			local aA = ay:AddToggle("HoldBlock", {
				Text = "Hold Block",
				Description = "Holds ABA's block continuously",
				Default = _F,
				Callback = function(aB)
					Q.HoldBlock = aB
					Y.fireBlock(aB)
				end,
			})
			G:BindKeybind(aA, { Mode = "Hold" })
		end
		do
			local ay = ai:AddGroupbox("Targeting & Filters", "crosshair")
			local az = ay:AddToggle("APLockOn", {
				Text = "Lock On",
				Description = "Keeps your camera pointed at the target",
				Default = _F,
				Callback = function(aA)
					Q.APLockOn = aA
					W("LockOnLoop")
					if aA then
						R.LockOnLoop = l.RenderStepped:Connect(function()
							V("LockOn", Z.updateLockOn)
						end)
					else
						U.LockTarget = nil
					end
				end,
			})
			G:BindKeybind(az, { Default = Enum.KeyCode.L, Mode = "Toggle" })
			ay:AddDropdown("APLockMode", {
				Text = "Lock Mode",
				Description = "Sticky stays on one target until they die, Nearest always swaps to the closest",
				Values = { "Sticky", "Nearest" },
				Default = "Sticky",
				Callback = function(aA)
					if type(aA) == "string" then
						Q.APLockMode = aA
					end
				end,
			})
			ay:AddToggle("LockTeamCheck", {
				Text = "Team Check",
				Description = "Skips teammates when locking on",
				Default = _T,
				Callback = function(aA)
					Q.LockTeamCheck = aA
				end,
			})
			ay:AddToggle("IgnorePlayers", {
				Text = "Ignore Players",
				Description = "Won't parry players",
				Default = _F,
				Callback = function(aA)
					Q.IgnorePlayers = aA
				end,
			})
			ay:AddToggle("IgnoreMobs", {
				Text = "Ignore Mobs",
				Description = "Won't parry mobs",
				Default = _F,
				Callback = function(aA)
					Q.IgnoreMobs = aA
				end,
			})
			ay:AddToggle("APCheckLookingAtUs", {
				Text = "Target Looking at Us",
				Description = "Only when you face each other",
				Default = _T,
				Callback = function(aA)
					Q.APCheckLookingAtUs = aA
				end,
			})
			ay:AddDropdown("TargetChosenPlayer", {
				Text = "Target Player",
				Description = "Only parries this player",
				Values = Y.getPlayerNames(),
				Default = "-- None --",
				Callback = function(aA)
					Q.TargetPlayerName = type(aA) == "string" and aA or "-- None --"
				end,
			})
			ay:AddButton({
				Text = "Refresh Players",
				Description = "Updates the player list",
				Callback = function()
					if G.Options.TargetChosenPlayer and G.Options.TargetChosenPlayer.SetValues then
						G.Options.TargetChosenPlayer:SetValues(Y.getPlayerNames())
					end
					G:Notify({ Title = "Target Filter", Description = "Player list refreshed", Time = 2 })
				end,
			})
			ay:AddButton({
				Text = "Clear Target",
				Description = "Parries all valid targets again",
				Callback = function()
					Q.TargetPlayerName = "-- None --"
					if G.Options.TargetChosenPlayer and G.Options.TargetChosenPlayer.SetValue then
						G.Options.TargetChosenPlayer:SetValue("-- None --", _T)
					end
					G:Notify({ Title = "Target Filter", Description = "Target cleared - parrying all", Time = 2 })
				end,
			})
		end
		do
			local ay = ai:AddGroupbox("Hitbox Visualizer", "box")
			ay:AddToggle("HitboxVisualizerEnabled", {
				Text = "Visualize Hitboxes",
				Description = "Shows attack hitboxes live",
				Default = _F,
				Callback = function(az)
					Q.HitboxVisualizerEnabled = az
					if az then
						X("HitboxVisualizerEnabled", 0.08, Z.updateHitboxVisualizer)
					else
						W("HitboxVisualizerEnabled")
						Z.clearVisualizedHitboxes()
					end
				end,
			})
			ay:AddToggle("ShowEnemyHitboxes", {
				Text = "Show Enemy Hitboxes",
				Default = _T,
				Callback = function(az)
					Q.ShowEnemyHitboxes = az
				end,
			})
			ay:AddToggle("ShowPlayerHitboxes", {
				Text = "Show Player Hitboxes",
				Description = "Shows your hitboxes on attacks",
				Default = _T,
				Callback = function(az)
					Q.ShowPlayerHitboxes = az
				end,
			})
			ay:AddSlider("HitboxTransparency", {
				Text = "Hitbox Transparency",
				Default = 0.5,
				Min = 0.1,
				Max = 0.95,
				Decimals = 2,
				Callback = function(az)
					Q.HitboxTransparency = _tn(az) or 0.5
				end,
			})
			ay:AddColorPicker("EnemyHitboxColor", {
				Text = "Enemy Hitbox Color",
				Default = Q.EnemyHitboxColor,
				Callback = function(az)
					Q.EnemyHitboxColor = az
				end,
			})
			ay:AddColorPicker("PlayerHitboxColor", {
				Text = "Player Hitbox Color",
				Default = Q.PlayerHitboxColor,
				Callback = function(az)
					Q.PlayerHitboxColor = az
				end,
			})
			ay:AddButton({
				Text = "Create Test Hitbox",
				Description = "A test box in front of you (3s)",
				Callback = function()
					local az = Y.getRoot()
					if not az then
						G:Notify({ Title = "Hitbox Visualizer", Description = "No Character Found", Time = 2 })
						return
					end
					Z.spawnVisualizerBox(
						az.CFrame * _cf(0, 0, -4),
						_vn(Q.HitboxSizeX, Q.HitboxSizeY, Q.HitboxSizeZ),
						Q.PlayerHitboxColor,
						3
					)
					G:Notify({ Title = "Hitbox Visualizer", Description = "Test hitbox created (3s)", Time = 3 })
				end,
			})
		end
		do
			local ay = aj:AddGroupbox("Animation & Effect Logger", "activity")
			ay:AddToggle("BuilderAnimLog", {
				Text = "Animation Logger",
				Description = "Catches animations played near you",
				Default = _F,
				Callback = function(az)
					Q.BuilderAnimLog = az
					if az then
						X("BuilderAnimLog", 0.25, function()
							local aA = Y.getRoot()
							if not aA then
								return
							end
							for _, aB in _ip(Y.getLiveModels()) do
								local aC = aB:FindFirstChildOfClass("Humanoid")
								local aD = aB:FindFirstChild("HumanoidRootPart")
								if aC and aD and (aD.Position - aA.Position).Magnitude <= Q.AnimLoggerRange then
									for _, tr in _ip(aC:GetPlayingAnimationTracks()) do
										local aE = tr.Animation and _ts(tr.Animation.AnimationId):match("%d+")
										if aE and not U.LoggedAnims[aE] then
											U.LoggedAnims[aE] = aB.Name
											if U.StatusLabels.Builder then
												U.StatusLabels.Builder:SetText(
													"Caught Anim: " .. aE .. " (" .. aB.Name .. ")"
												)
											end
										end
									end
								end
							end
						end)
					else
						W("BuilderAnimLog")
					end
				end,
			})
			ay:AddSlider("AnimLoggerRange", {
				Text = "Logger Range",
				Description = "How far away animations get caught",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(az)
					Q.AnimLoggerRange = _tn(az) or 60
				end,
			})
			ay:AddToggle("LogEffects", {
				Text = "Log Effects",
				Description = "Watches Thrown & Effects folders for new FX",
				Default = _F,
				Callback = function(az)
					Q.LogEffects = az
					W("EffectLoggerThrown")
					W("EffectLoggerEffects")
					if az then
						local function aA(aB)
							if not aB then
								return nil
							end
							return aB.ChildAdded:Connect(function(ch)
								_tin(U.LoggedEffects, { Name = ch.Name, ClassName = ch.ClassName })
								if U.StatusLabels.Builder then
									U.StatusLabels.Builder:SetText(
										"Effect: " .. ch.Name .. " (" .. #U.LoggedEffects .. " total)"
									)
								end
							end)
						end
						R.EffectLoggerThrown = aA(workspace:FindFirstChild("Thrown"))
						R.EffectLoggerEffects = aA(workspace:FindFirstChild("Effects"))
					end
				end,
			})
			ay:AddToggle("LogProjectiles", {
				Text = "Log Projectiles",
				Description = "Monitors spawned projectiles in Thrown",
				Default = _F,
				Callback = function(az)
					Q.LogProjectiles = az
					W("ProjectileLogger")
					if az then
						local aA = workspace:FindFirstChild("Thrown")
						if aA then
							R.ProjectileLogger = aA.ChildAdded:Connect(function(ch)
								_tin(U.LoggedEffects, { Name = ch.Name, ClassName = ch.ClassName, IsProjectile = _T })
							end)
						end
					end
				end,
			})
			ay:AddButton({
				Text = "Clear Caught Animations",
				Description = "Empties the caught animations",
				Callback = function()
					table.clear(U.LoggedAnims)
					if U.StatusLabels.Builder then
						U.StatusLabels.Builder:SetText("Waiting for an animation ID")
					end
					G:Notify({ Title = "Builder", Description = "Cleared caught animations", Time = 2 })
				end,
			})
			ay:AddButton({
				Text = "Clear Effect Logs",
				Callback = function()
					table.clear(U.LoggedEffects)
					G:Notify({ Title = "Effect Logger", Description = "Cleared logs", Time = 2 })
				end,
			})
		end
		do
			local ay = aj:AddGroupbox("Hitbox Creator & Timings", "wrench")
			ay:AddInput("AnimIdInput", {
				Text = "Animation ID",
				Placeholder = "Animation ID, Enter to load",
				EnterOnly = _T,
				Callback = function(az)
					Q.AnimIdInput = _ts(az):match("%d+") or ""
					if Q.AnimIdInput == "" then
						G:Notify({ Title = "Builder", Description = "Invalid Animation ID", Time = 2 })
					else
						G:Notify({ Title = "Builder", Description = "Loaded Animation ID: " .. Q.AnimIdInput, Time = 2 })
					end
				end,
			})
			ay:AddSlider("HitboxSizeX", {
				Text = "Hitbox Width (X)",
				Default = 6,
				Min = 1,
				Max = 30,
				Decimals = 0,
				Callback = function(v)
					Q.HitboxSizeX = _tn(v) or 6
				end,
			})
			ay:AddSlider("HitboxSizeY", {
				Text = "Hitbox Height (Y)",
				Default = 6,
				Min = 1,
				Max = 30,
				Decimals = 0,
				Callback = function(v)
					Q.HitboxSizeY = _tn(v) or 6
				end,
			})
			ay:AddSlider("HitboxSizeZ", {
				Text = "Hitbox Length (Z)",
				Default = 8,
				Min = 1,
				Max = 40,
				Decimals = 0,
				Callback = function(v)
					Q.HitboxSizeZ = _tn(v) or 8
				end,
			})
			ay:AddSlider("StartSecSlider", {
				Text = "Start (s)",
				Default = 0.15,
				Min = 0,
				Max = 2,
				Decimals = 2,
				Callback = function(v)
					Q.StartSec = _tn(v) or 0.15
				end,
			})
			ay:AddSlider("HoldSecSlider", {
				Text = "Hold (s)",
				Default = 0.25,
				Min = 0.05,
				Max = 2,
				Decimals = 2,
				Callback = function(v)
					Q.HoldSec = _tn(v) or 0.25
				end,
			})
			ay:AddButton({
				Text = "Save Hitbox",
				Callback = function()
					local az = Q.AnimIdInput ~= "" and Q.AnimIdInput
						or (G.Options.AnimIdInput and G.Options.AnimIdInput.Value:match("%d+"))
					if not az or az == "" then
						G:Notify({ Title = "Builder", Description = "Enter an animation ID first", Time = 2 })
						return
					end
					U.CustomHitboxes[az] = {
						StartSec = Q.StartSec,
						Hold = Q.HoldSec,
						Action = "Parry",
						Hitbox = { offset = { 0, 0, -4 }, size = { Q.HitboxSizeX, Q.HitboxSizeY, Q.HitboxSizeZ } },
					}
					G:Notify({ Title = "Builder", Description = "Saved hitbox for " .. az, Time = 2 })
				end,
			})
			ay:AddButton({
				Text = "Add Dev Timings",
				Description = "Adds ABA's M1 timings to your config",
				Callback = function()
					local az = 0
					for aA, aB in _pr(L) do
						if not U.CustomHitboxes[aA] then
							az += 1
						end
						U.CustomHitboxes[aA] = aB
					end
					G:Notify({ Title = "Builder", Description = _sf("Dev timings: %d added", az), Time = 3 })
				end,
			})
			ay:AddButton({
				Text = "Export Hitboxes",
				Description = "Copies your hitboxes",
				Callback = function()
					local az = { "-- Hitbox Data for AutoParry", "return {" }
					local aA = 0
					for aB, aC in _pr(U.CustomHitboxes) do
						aA += 1
						local sz = aC.Hitbox and aC.Hitbox.size or { 6, 6, 8 }
						_tin(
							az,
							_sf(
								'\t[%q] = { StartSec = %.2f, Hold = %.2f, Action = "Parry", Hitbox = { offset = {0, 0, -4}, size = {%s, %s, %s} } },',
								aB,
								aC.StartSec or 0.1,
								aC.Hold or 0.2,
								_ts(sz[1]),
								_ts(sz[2]),
								_ts(sz[3])
							)
						)
					end
					_tin(az, "}")
					if aA == 0 then
						G:Notify({ Title = "Builder", Description = "No hitboxes to export", Time = 2 })
						return
					end
					local aB = _tcc(az, "\n")
					if type(setclipboard) == "function" then
						_pc(setclipboard, aB)
					end
					Y.ensureFolders()
					if type(writefile) == "function" then
						_pc(writefile, "KatalystHub/AutoParryABA/timings_module.lua", aB)
					end
					G:Notify({ Title = "Builder", Description = "Copied " .. aA .. " hitboxes to clipboard", Time = 3 })
				end,
			})
			ay:AddButton({
				Text = "Play Animation",
				Description = "Plays entered Animation ID on your character",
				Callback = function()
					local az = Q.AnimIdInput ~= "" and Q.AnimIdInput
						or (G.Options.AnimIdInput and G.Options.AnimIdInput.Value:match("%d+"))
					local aA = Y.getHum()
					if not az or az == "" or not aA then
						G:Notify({ Title = "Animation Visualizer", Description = "Failed to play animation", Time = 2 })
						return
					end
					local aB = _iw("Animation")
					aB.AnimationId = "rbxassetid://" .. az
					local aC = aA:LoadAnimation(aB)
					aC:Play()
					G:Notify({ Title = "Animation Visualizer", Description = "Playing animation: " .. az, Time = 2 })
				end,
			})
			U.StatusLabels.Builder = ay:AddLabel("Waiting for an animation ID")
		end
		do
			local ay = ak:AddGroupbox("Dodges", "wind")
			local az = {
				{ "WuxianDodge", "Wuxian Dodges", "Gives Wuxian dodges" },
				{ "UIDodge", "MUI Dodge", "Gives MUI dodges" },
				{ "KiritsuguDodge", "Kiritsugu Dodge", "Gives Kiritsugu dodges" },
				{ "RaidenDodge", "Raiden Dodge", "Gives Raiden dodges" },
				{ "MobDodge", "Mob Dodge", "Gives Mob dodges" },
				{ "FlashstepDodge", "Flashstep Dodge", "Gives Flashstep dodges" },
				{ "BakugoDashSpam", "Bakugo Dash Spam", "Spams Bakugo explosion dodge" },
				{ "NatsuDashSpam", "Natsu Dash Spam", "Spams Natsu teleport dodge" },
				{ "GojoBlueBuff", "Gojo Blue Buff", "Gives you Gojo's blue dodge buff highlight" },
			}
			for _, aA in _ip(az) do
				local aB, aC, aD = aA[1], aA[2], aA[3]
				ay:AddToggle(aB, {
					Text = aC,
					Description = aD,
					Default = _F,
					Callback = function(aE)
						Q[aB] = aE
						if aE then
							X("DodgeMaster", 0.05, aa.updateDodges)
						else
							local aF = Q.WuxianDodge
								or Q.UIDodge
								or Q.KiritsuguDodge
								or Q.RaidenDodge
								or Q.MobDodge
								or Q.FlashstepDodge
								or Q.BakugoDashSpam
								or Q.NatsuDashSpam
								or Q.GojoBlueBuff
							if not aF then
								W("DodgeMaster")
							end
							if aB == "GojoBlueBuff" then
								local ch = Y.getChar()
								local hl = ch and ch:FindFirstChild("BlueBuff")
								if hl then
									hl:Destroy()
								end
							end
						end
					end,
				})
			end
			ay:AddToggle("AutoHeadride", {
				Text = "Auto Headride",
				Description = "Glides onto the nearest enemy's head",
				Default = _F,
				Callback = function(aA)
					Q.AutoHeadride = aA
					W("AutoHeadride")
					if aA then
						R.AutoHeadride = l.PreSimulation:Connect(function(dt)
							V("Headride", aa.updateHeadride, dt)
						end)
					end
				end,
			})
			ay:AddSlider("HeadrideGlideSpeed", {
				Text = "Glide Speed",
				Description = "How fast you glide onto their head",
				Default = 100,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(aA)
					Q.HeadrideGlideSpeed = _tn(aA) or 100
				end,
			})
		end
		do
			local ay = ak:AddGroupbox("Anti-Hazards & Removals", "shield-alert")
			local function az()
				local aA = Q.AntiRaiden
					or Q.AntiDeidara
					or Q.AntiRisotto
					or Q.AntiTobi
					or Q.AntiSubway
					or Q.AntiPools
					or Q.AntiInosuke
					or Q.AntiSnail
					or Q.AntiGiorno
					or Q.AntiBlind
					or Q.TodorokiDefrost
					or Q.RukiaBankaiReset
					or Q.ViewDeidara
					or Q.ViewRisotto
					or Q.ViewTobi
				if aA then
					if not Q.HazardWorkerRunning then
						Q.HazardWorkerRunning = _T
						X("HazardWorkerRunning", 0.1, aa.updateHazards)
					end
				else
					Q.HazardWorkerRunning = _F
					W("HazardWorkerRunning")
				end
			end
			local aA = {
				{ "AntiRaiden", "Anti Raiden Claymores", "Makes Raiden claymores unable to hit you" },
				{ "AntiDeidara", "Anti Deidara Mines", "Makes Deidara mines unable to hit you" },
				{ "AntiRisotto", "Anti Risotto Projectiles", "Makes Risotto projectiles unable to hit you" },
				{ "AntiTobi", "Anti Tobi Traps", "Makes Tobi traps unable to hit you" },
				{ "AntiSubway", "Anti Subway", "Blocks subway attacks from hitting you" },
				{ "AntiPools", "Anti Akainu & Gray Pools", "Makes lava and gray pools unable to hit you" },
				{ "AntiInosuke", "Anti Inosuke Blind", "Removes the dark screen from Inosuke's counter" },
				{ "AntiSnail", "Anti Snail", "Blocks the snail transformation" },
				{ "AntiGiorno", "Anti Giorno Flowers", "Blocks Giorno flower hazards" },
				{ "AntiBlind", "Anti Solar Flare Blind", "Blocks blinding screen effects" },
				{ "TodorokiDefrost", "No Defrost", "Removes Todoroki's freeze buildup on you" },
				{ "RukiaBankaiReset", "Rukia Bankai Reset", "Auto resets when hit by Rukia Bankai, saves time" },
			}
			for _, aB in _ip(aA) do
				local aC, aD, aE = aB[1], aB[2], aB[3]
				ay:AddToggle(aC, {
					Text = aD,
					Description = aE,
					Default = _F,
					Callback = function(aF)
						Q[aC] = aF
						az()
					end,
				})
			end
			ay:AddToggle("AntiConfusion", {
				Text = "Anti Confusion",
				Description = "Blocks confusion from flipping your controls",
				Default = _F,
				Callback = function(aB)
					Q.AntiConfusion = aB
					W("AntiConfusion")
					if aB then
						R.AntiConfusion = l.RenderStepped:Connect(function()
							local ch = Y.getChar()
							local aC = Y.getHum(ch)
							if ch and aC then
								local aD = ch:FindFirstChild("Confusion") or ch:FindFirstChild("Confused")
								if aD then
									aD:Destroy()
								end
							end
						end)
					end
				end,
			})
			ay:AddToggle("AntiStun", {
				Text = "Anti Stun",
				Description = "Clears local PlatformStand stun state",
				Default = _F,
				Callback = function(aB)
					Q.AntiStun = aB
					W("AntiStun")
					if aB then
						R.AntiStun = l.RenderStepped:Connect(function()
							local aC = Y.getHum()
							if aC and aC.PlatformStand then
								aC.PlatformStand = _F
							end
						end)
					end
				end,
			})
			ay:AddDivider()
			ay:AddToggle("ViewDeidara", {
				Text = "View Deidara Mines",
				Description = "Makes invisible Deidara mines visible",
				Default = _F,
				Callback = function(v)
					Q.ViewDeidara = v
					az()
				end,
			})
			ay:AddToggle("ViewRisotto", {
				Text = "View Risotto Projectiles",
				Description = "Makes invisible Risotto projectiles visible",
				Default = _F,
				Callback = function(v)
					Q.ViewRisotto = v
					az()
				end,
			})
			ay:AddToggle("ViewTobi", {
				Text = "View Tobi Traps",
				Description = "Makes invisible Tobi traps visible",
				Default = _F,
				Callback = function(v)
					Q.ViewTobi = v
					az()
				end,
			})
		end
		do
			local ay = an:AddGroupbox("Perfect Timing Assists", "sparkles")
			local function az()
				local aA = Q.BlackFlashCheck
					or Q.KokushiboTiming
					or Q.AutoTengenOsu
					or Q.AutoMikuOsu
					or Q.AutoNanamiBlackFlash
					or Q.AutoThunderBagua
					or Q.AutoRikkaStarter
				if aA then
					if not Q.AssistLoop then
						X("AssistLoop", 0.05, ab.updateAssists)
					end
				else
					Q.AssistLoop = _F
					W("AssistLoop")
				end
			end
			ay:AddToggle("BlackFlashCheck", {
				Text = "Auto Black Flash",
				Description = "Always hit perfect timing with blackflash characters (Itadori, Sukuna, Gojo, Toji, Geto, Todo)",
				Default = _F,
				Callback = function(v)
					Q.BlackFlashCheck = v
					az()
				end,
			})
			ay:AddSlider("BlackFlashChance", {
				Text = "Black Flash Chance",
				Description = "Percentage chance to land black flash when the window opens",
				Default = 100,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					Q.BlackFlashChance = _tn(v) or 100
				end,
			})
			ay:AddToggle("KokushiboTiming", {
				Text = "Auto Kokushibo Timing",
				Description = "Always hit perfect timing with Kokushibo's crescent moon slashes",
				Default = _F,
				Callback = function(v)
					Q.KokushiboTiming = v
					az()
				end,
			})
			ay:AddSlider("KokushiboChance", {
				Text = "Kokushibo Chance",
				Description = "Percentage chance to land perfect Kokushibo timing",
				Default = 100,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					Q.KokushiboChance = _tn(v) or 100
				end,
			})
			ay:AddToggle("AutoTengenOsu", {
				Text = "Auto Tengen Osu",
				Description = "Hits every Tengen rhythm note automatically",
				Default = _F,
				Callback = function(v)
					Q.AutoTengenOsu = v
					az()
				end,
			})
			ay:AddSlider("TengenChance", {
				Text = "Tengen Note Chance",
				Description = "Chance to hit each Tengen note",
				Default = 100,
				Min = 1,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					Q.TengenChance = _tn(v) or 100
				end,
			})
			ay:AddToggle("AutoMikuOsu", {
				Text = "Auto Miku Osu",
				Default = _F,
				Callback = function(v)
					Q.AutoMikuOsu = v
					az()
				end,
			})
			ay:AddToggle("NanamiAuto2", {
				Text = "Nanami Auto 7:3 Combo",
				Description = "Auto uses 7:3 Combo for the 2nd slash",
				Default = _F,
				Callback = function(v)
					Q.NanamiAuto2 = v
					W("NanamiAuto2Char")
					if v then
						local ch = Y.getChar()
						if ch then
							R.NanamiAuto2Char = ch.ChildAdded:Connect(function(c)
								V("Nanami73Hook", ab.onUsingSkill, c)
							end)
						end
					end
				end,
			})
			ay:AddToggle("AutoNanamiBlackFlash", {
				Text = "Auto Nanami Black Flash",
				Description = "Auto hits Nanami's Blackflash",
				Default = _F,
				Callback = function(v)
					Q.AutoNanamiBlackFlash = v
					az()
				end,
			})
			ay:AddToggle("AutoThunderBagua", {
				Text = "Auto Thunder Bagua",
				Description = "Lands your Thunder Bagua with perfect timing",
				Default = _F,
				Callback = function(v)
					Q.AutoThunderBagua = v
					az()
				end,
			})
			ay:AddSlider("ThunderBaguaRange", {
				Text = "Thunder Bagua Range",
				Default = 20,
				Min = 5,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					Q.ThunderBaguaRange = _tn(v) or 20
				end,
			})
			ay:AddToggle("AutoRikkaStarter", {
				Text = "Rikka (Combo Starter)",
				Description = "Automatically does Rikka combo starter",
				Default = _F,
				Callback = function(v)
					Q.AutoRikkaStarter = v
					az()
				end,
			})
		end
		do
			local ay = ao:AddGroupbox("120 - 0 Auto Combos", "swords")
			local az = {}
			for k in _pr(M) do
				_tin(az, k)
			end
			table.sort(az)
			ay:AddDropdown("ComboMode", {
				Text = "Character Combo",
				Values = az,
				Default = "PTS Ichigo",
				Callback = function(aA)
					if type(aA) == "string" then
						Q.ComboMode = aA
					end
				end,
			})
			local aA = ay:AddToggle("AutoComboActive", {
				Text = "Auto Play Selected Combo",
				Description = "Automatically executes the chosen 120 - 0 combo when near an enemy",
				Default = _F,
				Callback = function(aB)
					Q.AutoComboActive = aB
					if aB then
						X("AutoComboActive", 0.25, function()
							if U.MacroPlaying then
								return
							end
							local aC, aD = Y.getNearestEnemy(14, _T)
							if aC and aD <= 14 then
								Y.runMacroJson(M[Q.ComboMode], "AutoComboActive")
							end
						end)
					else
						W("AutoComboActive")
					end
				end,
			})
			G:BindKeybind(aA, { Default = Enum.KeyCode.C, Mode = "Toggle" })
			ay:AddToggle("AutoComboOnM1", {
				Text = "Start Combo On Hit",
				Description = "Starts the combo the moment you M1 someone",
				Default = _F,
				Callback = function(aB)
					Q.AutoComboOnM1 = aB
					W("ComboOnM1Input")
					if aB then
						R.ComboOnM1Input = C.InputBegan:Connect(function(aC, aD)
							if aD or U.MacroPlaying then
								return
							end
							if aC.UserInputType == Enum.UserInputType.MouseButton1 then
								local aE, aF = Y.getNearestEnemy(12, _T)
								if aE and aF <= 12 then
									_tks(Y.runMacroJson, M[Q.ComboMode], "AutoComboOnM1")
								end
							end
						end)
					end
				end,
			})
			ay:AddButton({
				Text = "Run Selected Combo Once",
				Callback = function()
					if not U.MacroPlaying then
						_tks(Y.runMacroJson, M[Q.ComboMode], nil)
					end
				end,
			})
			ay:AddDivider()
			local aB = {
				{ "PTSIchigoCombo", "PTS Ichigo" },
				{ "GrayCombo", "Gray" },
				{ "Gojo120", "Gojo" },
				{ "KokushiboCombo", "Kokushibo" },
				{ "YujiCombo", "Yuji" },
				{ "TengenCombo", "Tengen" },
				{ "AcceleratorCombo", "Accelerator" },
				{ "DenjiCombo", "Denji" },
				{ "ByakuyaCombo", "Byakuya" },
				{ "GutsCombo", "Guts" },
			}
			for _, qc in _ip(aB) do
				local aC, aD = qc[1], qc[2]
				ay:AddToggle(aC, {
					Text = aD .. " 120-0",
					Description = "Automatically does " .. aD .. " 120 - 0 Combo",
					Default = _F,
					Callback = function(aE)
						Q[aC] = aE
						if aE then
							X(aC, 0.25, function()
								if U.MacroPlaying then
									return
								end
								local aF, aG = Y.getNearestEnemy(14, _T)
								if aF and aG <= 14 then
									Y.runMacroJson(M[aD], aC)
								end
							end)
						else
							W(aC)
						end
					end,
				})
			end
		end
		do
			local ay = aq:AddGroupbox("Combat Techs", "flame")
			ay:AddToggle("InfiniteCombo", {
				Text = "Infinite Combo",
				Description = "Infinitely M1 Combos",
				Default = _F,
				Callback = function(az)
					Q.InfiniteCombo = az
					if az then
						X("InfiniteCombo", 0.22, function()
							local aA, aB = Y.getNearestEnemy(12, _T)
							if not aA or aB > 12 then
								return
							end
							local aC = aA:FindFirstChild("HumanoidRootPart")
							local aD = (Q.M1ComboMode == "5 M1") and 5
								or (Q.M1ComboMode == "4 M1 + Uppercut") and 4
								or 3
							for _ = 1, aD do
								if not Q.InfiniteCombo or G.Unloaded then
									break
								end
								Y.fireM1(aC)
								_tkw(0.18)
							end
							if
								Q.InfiniteCombo and (
									Q.M1ComboMode == "4 M1 + Uppercut" or Q.M1ComboMode == "3 M1 + Slam"
								)
							then
								Y.sendKey(Enum.KeyCode.Space, _T)
								_tkw(0.05)
								Y.sendKey(Enum.KeyCode.Space, _F)
							end
						end)
					else
						W("InfiniteCombo")
					end
				end,
			})
			ay:AddDropdown("M1ComboMode", {
				Text = "M1 Combo Style",
				Description = "Which M1 combo it does",
				Values = { "5 M1", "4 M1 + Uppercut", "3 M1 + Kick", "3 M1 + Slam" },
				Default = "5 M1",
				Callback = function(az)
					if type(az) == "string" then
						Q.M1ComboMode = az
					end
				end,
			})
			ay:AddToggle("RapidFireTech", {
				Text = "Rapid Fire Tech",
				Default = _F,
				Callback = function(az)
					Q.RapidFireTech = az
					if az then
						X("RapidFireTech", 0.12, function()
							local aA = Y.getNearestEnemy(30, _T)
							if aA then
								Y.fireM1(aA:FindFirstChild("HumanoidRootPart"))
							end
						end)
					else
						W("RapidFireTech")
					end
				end,
			})
			ay:AddToggle("AsunaStrikeExtender", {
				Text = "Asuna Strike Extender",
				Description = "Must hold M2 for the tech to work (Prevents knockback of Asuna Linear Strike)",
				Default = _F,
				Callback = function(az)
					Q.AsunaStrikeExtender = az
					W("AsunaCharAdded")
					W("AsunaChildRemoved")
					if az then
						local function aA(ch)
							W("AsunaChildRemoved")
							if not ch then
								return
							end
							R.AsunaChildRemoved = ch.ChildAdded:Connect(function(c)
								if
									Q.AsunaStrikeExtender
									and c.Name:lower():match("linear")
									and C:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
								then
									local aB = Y.getRoot(ch)
									if aB then
										aB.AssemblyLinearVelocity = _V3.zero
									end
								end
							end)
						end
						aA(Y.getChar())
						R.AsunaCharAdded = F.CharacterAdded:Connect(aA)
					end
				end,
			})
			ay:AddToggle("AutoJumpRope", {
				Text = "Auto Jump Rope",
				Description = "Always completes Luffy jump rope",
				Default = _F,
				Callback = function(az)
					Q.AutoJumpRope = az
					W("AutoJumpRope")
					if az then
						R.AutoJumpRope = l.Heartbeat:Connect(function()
							local aA = Y.findRemote("JumpRoper")
							local ch = Y.getChar()
							if aA and aA:IsA("RemoteEvent") and ch and ch:FindFirstChild("TheRope") then
								U.TripCount += 1
								V("JumpRope", aA.FireServer, aA, U.TripCount)
							end
						end)
					end
				end,
			})
			ay:AddToggle("RaidenAutoChop", {
				Text = "Raiden Auto Chop",
				Default = _F,
				Callback = function(az)
					Q.RaidenAutoChop = az
					if az then
						X("RaidenAutoChop", 0.05, function()
							local ch = Y.getChar()
							local aA = ch and ch:FindFirstChild("BladeRemote")
							if aA and aA:IsA("RemoteEvent") then
								local aB = { "Right", "Left", "Pu", "Down" }
								V("BladeRemote", aA.FireServer, aA, aB[math.random(1, 4)])
							end
						end)
					else
						W("RaidenAutoChop")
					end
				end,
			})
		end
		do
			local ay = aq:AddGroupbox("Aizen & Kiritsugu Techs", "zap")
			local az = {
				{ "AizenTripleAccelContender", "Triple Accel into Contender" },
				{ "AizenTripleAccelRapidFire", "Triple Accel into Rapid Fire" },
				{ "AizenTripleAccelKnife", "Triple Accel into Combat Knife" },
				{ "AizenRapidFireTripleM1", "Rapid Fire into triple M1" },
				{ "Kiri1Tech", "Kiritsugu Tech 1" },
				{ "Kiri2Tech", "Kiritsugu Tech 2" },
				{ "Kiri3Tech", "Kiritsugu Tech 3" },
				{ "Kiri4Tech", "Kiritsugu Tech 4" },
			}
			for _, td in _ip(az) do
				local aA, aB = td[1], td[2]
				ay:AddToggle(aA, {
					Text = aB,
					Description = "Executes " .. aB .. " macro sequence",
					Default = _F,
					Callback = function(aC)
						Q[aA] = aC
						if aC then
							_tks(function()
								Y.runMacroJson(N[aA], aA)
								if G.Options[aA] and G.Options[aA].SetValue then
									G.Options[aA]:SetValue(_F)
								else
									Q[aA] = _F
								end
							end)
						end
					end,
				})
			end
		end
		do
			local ay = ar:AddGroupbox("Macro Player & Builder", "film")
			ay:AddInput("MacroName", {
				Text = "Macro Name",
				Default = "Macro_1",
				Placeholder = "Name to save it as",
				Callback = function(az)
					if type(az) == "string" and #az > 0 then
						Q.MacroName = az
					end
				end,
			})
			ay:AddDropdown("MacroFiles", {
				Text = "Macro Files",
				Description = "Macro file to use",
				Values = Y.listMacroFiles(),
				Default = "Macro_1",
				Callback = function(az)
					Q.SelectedMacroFile = az
					if type(readfile) == "function" and type(az) == "string" then
						for _, aA in _ip({ ".txt", ".json" }) do
							local ok, aB = _pc(readfile, "KatalystHub/Macros/" .. az .. aA)
							if ok and type(aB) == "string" then
								Q.MacroData = aB
								if G.Options.MacroData and G.Options.MacroData.SetValue then
									G.Options.MacroData:SetValue(aB)
								end
								break
							end
						end
					end
				end,
			})
			local az = ay:AddToggle("MacroRecord", {
				Text = "Record Macro",
				Description = "Records your combo inputs",
				Default = _F,
				Callback = function(aA)
					Q.MacroRecord = aA
					W("MacroRecBegan")
					W("MacroRecEnded")
					if aA then
						table.clear(U.MacroRecording)
						U.MacroRecordStart = os.clock()
						local function aB(aC)
							local aD = os.clock()
							local dt = aD - U.MacroRecordStart
							U.MacroRecordStart = aD
							_tin(U.MacroRecording, _sf("=%.4f", dt))
							_tin(U.MacroRecording, aC)
						end
						local aC = {}
						for aD, kc in _pr(K) do
							aC[kc] = aD
						end
						R.MacroRecBegan = C.InputBegan:Connect(function(aD, aE)
							if aE then
								return
							end
							if aD.UserInputType == Enum.UserInputType.MouseButton1 then
								aB("m1+")
							elseif aC[aD.KeyCode] then
								aB(aC[aD.KeyCode] .. "+")
							end
						end)
						R.MacroRecEnded = C.InputEnded:Connect(function(aD)
							if aD.UserInputType == Enum.UserInputType.MouseButton1 then
								aB("m1-")
							elseif aC[aD.KeyCode] then
								aB(aC[aD.KeyCode] .. "-")
							end
						end)
					else
						local aB = u:JSONEncode(U.MacroRecording)
						Q.MacroData = aB
						if G.Options.MacroData and G.Options.MacroData.SetValue then
							G.Options.MacroData:SetValue(aB)
						end
					end
				end,
			})
			G:BindKeybind(az, { Mode = "Toggle" })
			local aA = ay:AddToggle("MacroPlay", {
				Text = "Play Macro",
				Description = "Replays your recorded combo",
				Default = _F,
				Callback = function(aB)
					Q.MacroPlay = aB
					if aB then
						_tks(function()
							repeat
								Y.runMacroJson(Q.MacroData, "MacroPlay")
								_tkw(0.05)
							until not Q.MacroLoop or not Q.MacroPlay or G.Unloaded
							if not Q.MacroLoop and G.Options.MacroPlay and G.Options.MacroPlay.SetValue then
								G.Options.MacroPlay:SetValue(_F)
							end
						end)
					end
				end,
			})
			G:BindKeybind(aA, { Mode = "Toggle" })
			ay:AddToggle("MacroLoop", {
				Text = "Loop Macro",
				Description = "Repeats until stopped",
				Default = _F,
				Callback = function(v)
					Q.MacroLoop = v
				end,
			})
			ay:AddToggle("MacroOnHit", {
				Text = "Macro On Hit",
				Description = "Your macro starts the moment you M1 someone",
				Default = _F,
				Callback = function(aB)
					Q.MacroOnHit = aB
					W("MacroOnHit")
					if aB then
						R.MacroOnHit = C.InputBegan:Connect(function(aC, aD)
							if aD or U.MacroPlaying then
								return
							end
							if aC.UserInputType == Enum.UserInputType.MouseButton1 then
								local aE, aF = Y.getNearestEnemy(12, _T)
								if aE and aF <= 12 then
									_tks(Y.runMacroJson, Q.MacroData, "MacroOnHit")
								end
							end
						end)
					end
				end,
			})
			ay:AddInput("MacroData", {
				Text = "Macro Data",
				Default = "[]",
				Placeholder = "paste macro data here...",
				Callback = function(v)
					if type(v) == "string" then
						Q.MacroData = v
					end
				end,
			})
			ay:AddButton({
				Text = "Save Macro",
				Callback = function()
					Y.ensureFolders()
					local aB = Q.MacroName ~= "" and Q.MacroName or "Macro_1"
					if type(writefile) == "function" then
						_pc(writefile, "KatalystHub/Macros/" .. aB .. ".txt", Q.MacroData or "[]")
					end
					if G.Options.MacroFiles and G.Options.MacroFiles.SetValues then
						G.Options.MacroFiles:SetValues(Y.listMacroFiles())
					end
					G:Notify({ Title = "Macro", Description = "Saved: " .. aB, Time = 2 })
				end,
			})
			ay:AddButton({
				Text = "Export Macro",
				Callback = function()
					if type(setclipboard) == "function" then
						_pc(setclipboard, Q.MacroData or "[]")
						G:Notify({ Title = "Macro", Description = "Macro copied to clipboard", Time = 2 })
					end
				end,
			})
			ay:AddButton({
				Text = "Import Macro",
				Description = "Loads macro JSON from Macro Data box",
				Callback = function()
					local aB = G.Options.MacroData and G.Options.MacroData.Value or Q.MacroData
					local ok, aC = _pc(u.JSONDecode, u, aB or "[]")
					if ok and type(aC) == "table" then
						Q.MacroData = aB
						G:Notify({ Title = "Macro", Description = "Imported " .. #aC .. " steps", Time = 2 })
					else
						G:Notify({ Title = "Macro", Description = "Invalid macro JSON", Time = 2 })
					end
				end,
			})
		end
		do
			local ay = as:AddGroupbox("Projectile Redirects", "navigation")
			local function az()
				local aA = Q.GojoHollowPurple
					or Q.GojoBlueUlt
					or Q.KazumaSniper
					or Q.GaaraGreatTsunami
					or Q.AcceleratorQuake
					or Q.YusukeSpiritGun
					or Q.AkainuFist
					or Q.IchigoTSGetsuga
					or Q.RengokuFlamingTiger
					or Q.DekuDelawareSmash
					or Q.OldJosephJeep
					or Q.OldJosephBarrel
					or Q.GrimjowPantherClaw
					or Q.SuperDummyKillBlock
					or Q.HitboxExpander
					or Q.ExpandRasengan
					or Q.CloneTP
				if aA then
					if not Q.ProjRedirectWorker then
						X("ProjRedirectWorker", 0.05, ab.redirectProjectiles)
					end
				else
					Q.ProjRedirectWorker = _F
					W("ProjRedirectWorker")
				end
			end
			local aA = {
				{ "GojoHollowPurple", "Gojo Hollow Purple", "Redirects Hollow Purple projectile to everyone on the map" },
				{ "GojoBlueUlt", "Gojo Blue Ult", "Redirects Blue Ult projectile to everyone on the map" },
				{ "KazumaSniper", "Kazuma Sniper Arrow", "Redirects Sniper Arrow projectile to everyone on the map" },
				{
					"GaaraGreatTsunami",
					"Gaara Great Tsunami",
					"Redirects Great Tsunami projectile to everyone on the map",
				},
				{ "AcceleratorQuake", "Accelerator Quake", "Redirects Quake projectile to everyone on the map" },
				{ "YusukeSpiritGun", "Yusuke Spirit Gun", "Redirects Spirit Gun projectile to everyone on the map" },
				{ "AkainuFist", "Akainu Fist", "Redirects Fist projectile to everyone on the map" },
				{ "IchigoTSGetsuga", "Ichigo TS Getsuga", "Redirects Getsuga projectile to everyone on the map" },
				{
					"RengokuFlamingTiger",
					"Rengoku Flaming Tiger",
					"Redirects Flaming Tiger projectile to everyone on the map",
				},
				{
					"DekuDelawareSmash",
					"Deku Delaware Smash",
					"Redirects Delaware Smash projectile to everyone on the map",
				},
				{ "OldJosephJeep", "Old Joseph Jeep", "Redirects Jeep projectile to everyone on the map" },
				{ "OldJosephBarrel", "Old Joseph Barrel", "Redirects Barrel projectile to everyone on the map" },
				{
					"GrimjowPantherClaw",
					"Grimjow Panther Claw",
					"Redirects Panther Claw projectile to everyone on the map",
				},
				{
					"SuperDummyKillBlock",
					"Super Dummy Kill Block",
					"Redirects Kill Block projectile to everyone on the map",
				},
			}
			for _, rd in _ip(aA) do
				local aB, aC, aD = rd[1], rd[2], rd[3]
				ay:AddToggle(aB, {
					Text = aC,
					Description = aD,
					Default = _F,
					Callback = function(v)
						Q[aB] = v
						az()
					end,
				})
			end
		end
		do
			local ay = as:AddGroupbox("Hitbox Expander & Clones", "maximize-2")
			ay:AddToggle("HitboxExpander", {
				Text = "Hitbox Expander",
				Description = "Expands TouchInterest hitboxes in Thrown (Akainu, scattershots, Gray pools, etc.)",
				Default = _F,
				Callback = function(az)
					Q.HitboxExpander = az
					if az then
						if not Q.ProjRedirectWorker then
							X("ProjRedirectWorker", 0.05, ab.redirectProjectiles)
						end
					else
						for aA, aB in _pr(U.OriginalHitboxSizes) do
							if aA and aA.Parent and aA:IsA("BasePart") then
								aA.Size = aB
							end
						end
						table.clear(U.OriginalHitboxSizes)
					end
				end,
			})
			ay:AddSlider("HitboxSize", {
				Text = "Size Multiplier",
				Description = "How big projectile hitboxes get",
				Default = 4,
				Min = 1,
				Max = 20,
				Decimals = 0,
				Callback = function(v)
					Q.HitboxSize = _tn(v) or 4
				end,
			})
			ay:AddToggle("ExpandRasengan", {
				Text = "Expand Rasengan Size",
				Description = "Expands the hitbox of Rasengan to your choosing",
				Default = _F,
				Callback = function(v)
					Q.ExpandRasengan = v
					if v and not Q.ProjRedirectWorker then
						X("ProjRedirectWorker", 0.05, ab.redirectProjectiles)
					end
				end,
			})
			ay:AddSlider("RasenganX", {
				Text = "Rasengan Size X",
				Default = 15,
				Min = 1,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					Q.RasenganX = _tn(v) or 15
				end,
			})
			ay:AddSlider("RasenganY", {
				Text = "Rasengan Size Y",
				Default = 15,
				Min = 1,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					Q.RasenganY = _tn(v) or 15
				end,
			})
			ay:AddSlider("RasenganZ", {
				Text = "Rasengan Size Z",
				Default = 15,
				Min = 1,
				Max = 50,
				Decimals = 0,
				Callback = function(v)
					Q.RasenganZ = _tn(v) or 15
				end,
			})
			ay:AddToggle("CloneTP", {
				Text = "Teleport Clones",
				Description = "Teleports your clones to the nearest enemy when they spawn",
				Default = _F,
				Callback = function(v)
					Q.CloneTP = v
					if v and not Q.ProjRedirectWorker then
						X("ProjRedirectWorker", 0.05, ab.redirectProjectiles)
					end
				end,
			})
		end
		do
			local ay = at:AddGroupbox("Gold Skin Farm", "award")
			ay:AddToggle("GoldSkinFarm", {
				Text = "Auto Gold Skin Farm",
				Description = "Cycles through your unlocked characters farming gold skins",
				Default = _F,
				Callback = function(az)
					Q.GoldSkinFarm = az
					if az then
						X("GoldSkinFarm", 2.0, function()
							local bl = Q.GoldBlacklist or {}
							local aA = {}
							for _, aB in _ip(O) do
								if not bl[aB] then
									_tin(aA, aB)
								end
							end
							if #aA == 0 then
								if U.StatusLabels.Gold then
									U.StatusLabels.Gold:SetText("All characters farmed!")
								end
								return
							end
							local aB = aA[math.random(1, #aA)]
							if U.StatusLabels.Gold then
								U.StatusLabels.Gold:SetText("Next character: " .. aB)
							end
							local aC = Y.getInputRemote()
							if aC then
								V("GoldCharSelect", function()
									aC:FireServer("CharacterOpen")
									_tkw(0.25)
									aC:FireServer("CharacterButton", aB)
									_tkw(0.5)
									aC:FireServer("ClickPlay")
								end)
								if Q.GoldNotification then
									G:Notify({ Title = "Gold Skins", Description = "Switched to: " .. aB, Time = 3 })
								end
							end
							if Q.GoldSkinDeath then
								local ch = Y.getChar()
								if ch and ch:FindFirstChildOfClass("Humanoid") then
									_tkw(1.2)
									ch:BreakJoints()
								end
							end
						end)
					else
						W("GoldSkinFarm")
						if U.StatusLabels.Gold then
							U.StatusLabels.Gold:SetText("Gold Skin Farm idle")
						end
					end
				end,
			})
			ay:AddToggle("GoldSkinDeath", {
				Text = "Reset On Switch",
				Description = "Respawns character after switching to cycle faster",
				Default = _T,
				Callback = function(v)
					Q.GoldSkinDeath = v
				end,
			})
			ay:AddToggle("GoldNotification", {
				Text = "Gold Notification",
				Default = _T,
				Callback = function(v)
					Q.GoldNotification = v
				end,
			})
			ay:AddDropdown("GoldBlacklist", {
				Text = "Blacklist Characters",
				Values = O,
				Multi = _T,
				Default = {},
				Callback = function(az)
					if type(az) == "table" then
						Q.GoldBlacklist = az
					end
				end,
			})
			ay:AddButton({
				Text = "Refresh Characters",
				Callback = function()
					if G.Options.GoldBlacklist and G.Options.GoldBlacklist.SetValues then
						G.Options.GoldBlacklist:SetValues(O)
					end
				end,
			})
			U.StatusLabels.Gold = ay:AddLabel("Gold Skin Farm idle")
		end
		do
			local ay = at:AddGroupbox("Custom Characters & Morphs", "user-check")
			local az = {}
			for k in _pr(P) do
				_tin(az, k)
			end
			table.sort(az)
			ay:AddDropdown("SelectSkin", {
				Text = "Select Skin",
				Values = az,
				Default = az[1],
				Callback = function(aA)
					if type(aA) == "string" then
						Q.SelectedSkin = aA
					end
				end,
			})
			ay:AddButton({
				Text = "Apply Skin",
				Description = "Puts the skin on (downloads morph manifest if needed)",
				Callback = function()
					local aA = P[Q.SelectedSkin]
					if not aA then
						return
					end
					Y.ensureFolders()
					if U.StatusLabels.Morph then
						U.StatusLabels.Morph:SetText("Applying " .. Q.SelectedSkin .. "...")
					end
					local ch = Y.getChar()
					if ch then
						local aB = ch:FindFirstChild("ZeroMorphTag") or _iw("StringValue")
						aB.Name = "ZeroMorphTag"
						aB.Value = Q.SelectedSkin
						aB.Parent = ch
					end
					G:Notify({ Title = "Skins", Description = "Applied skin profile: " .. Q.SelectedSkin, Time = 3 })
					if U.StatusLabels.Morph then
						U.StatusLabels.Morph:SetText("Active: " .. Q.SelectedSkin)
					end
				end,
			})
			ay:AddButton({
				Text = "Disable Skin",
				Callback = function()
					local ch = Y.getChar()
					local aA = ch and ch:FindFirstChild("ZeroMorphTag")
					if aA then
						aA:Destroy()
					end
					if ch and ch:FindFirstChildOfClass("Humanoid") then
						ch:BreakJoints()
					end
					if U.StatusLabels.Morph then
						U.StatusLabels.Morph:SetText("Skin disabled")
					end
					G:Notify({ Title = "Skins", Description = "Skin disabled, respawning", Time = 3 })
				end,
			})
			ay:AddToggle("ModeMorph", {
				Text = "Mode Morph",
				Description = "Switches skin state on ModeEnd",
				Default = _F,
				Callback = function(v)
					Q.ModeMorph = v
				end,
			})
			U.StatusLabels.Morph = ay:AddLabel("No custom skin applied")
		end
		do
			local ay = av:AddGroupbox("Player ESP", "eye")
			ay:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(az)
					Q.PlayerESPEnabled = az
					if az then
						X("PlayerESPEnabled", 0.1, ac.updatePlayerEsp)
					else
						W("PlayerESPEnabled")
						ac.clearPlayerEsp()
					end
				end,
			})
			ay:AddToggle("ESPBoxes", {
				Text = "Show Boxes",
				Default = _T,
				Callback = function(v)
					Q.ESPBoxes = v
				end,
			})
			ay:AddDropdown("BoxType", {
				Text = "Box Type",
				Description = "Choose box rendering style",
				Values = { "2D Box", "Corner", "3D" },
				Default = "2D Box",
				Callback = function(v)
					if type(v) == "string" then
						Q.BoxType = v
					end
				end,
			})
			ay:AddToggle("ESPChams", {
				Text = "Chams",
				Description = "Color players so you can see them through anything",
				Default = _F,
				Callback = function(v)
					Q.ESPChams = v
				end,
			})
			ay:AddToggle("ESPGlow", {
				Text = "Box Glow",
				Description = "A glow around the player",
				Default = _F,
				Callback = function(v)
					Q.ESPGlow = v
				end,
			})
			ay:AddToggle("ESPShowName", {
				Text = "Show Names",
				Description = "Show each player's name above them",
				Default = _T,
				Callback = function(v)
					Q.ESPShowName = v
				end,
			})
			ay:AddToggle("ESPShowHP", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					Q.ESPShowHP = v
				end,
			})
			ay:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(v)
					Q.ESPShowDist = v
				end,
			})
			ay:AddToggle("ESPShowWeapon", {
				Text = "Show Weapon",
				Description = "Show what weapon each player is holding",
				Default = _F,
				Callback = function(v)
					Q.ESPShowWeapon = v
				end,
			})
			ay:AddToggle("ShowLocalESP", {
				Text = "Local Player ESP",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(v)
					Q.ShowLocalESP = v
				end,
			})
			ay:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(v)
					Q.ESPNearestOnly = v
				end,
			})
			ay:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked below",
				Default = _F,
				Callback = function(v)
					Q.ESPTargetOnly = v
				end,
			})
			ay:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Values = Y.getPlayerNames(),
				Default = "-- None --",
				Callback = function(v)
					Q.ESPTargetPlayer = type(v) == "string" and v or "-- None --"
				end,
			})
			ay:AddSlider("ESPDist", {
				Text = "Max Distance",
				Description = "How far ESP shows",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Callback = function(v)
					Q.ESPDist = _tn(v) or 1500
				end,
			})
			ay:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = Q.PlayerESPColor,
				Callback = function(c)
					Q.PlayerESPColor = c
				end,
			})
		end
		do
			local ay = av:AddGroupbox("Game HUD ESP", "monitor")
			ay:AddToggle("HudESPEnabled", {
				Text = "HUD ESP",
				Description = "Shows players with the game's own HUD style",
				Default = _F,
				Callback = function(az)
					Q.HudESPEnabled = az
					if az then
						X("HudESPEnabled", 0.12, ac.updateHudEsp)
					else
						W("HudESPEnabled")
						ac.clearHudEsp()
					end
				end,
			})
			ay:AddToggle("HudESPSelf", {
				Text = "Show On Me",
				Description = "Shows it on you too",
				Default = _F,
				Callback = function(v)
					Q.HudESPSelf = v
				end,
			})
			ay:AddToggle("HudESPTeam", {
				Text = "Hide Teammates",
				Description = "Hides your teammates",
				Default = _T,
				Callback = function(v)
					Q.HudESPTeam = v
				end,
			})
			ay:AddToggle("HudESPHealth", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					Q.HudESPHealth = v
				end,
			})
			ay:AddToggle("HudESPUlt", {
				Text = "Ultimate Bars",
				Default = _T,
				Callback = function(v)
					Q.HudESPUlt = v
				end,
			})
			ay:AddToggle("HudESPMoves", {
				Text = "Show Active Moves",
				Default = _F,
				Callback = function(v)
					Q.HudESPMoves = v
				end,
			})
			ay:AddToggle("HudESPScale", {
				Text = "Auto Scale to Screen",
				Default = _T,
				Callback = function(v)
					Q.HudESPScale = v
				end,
			})
			ay:AddSlider("HudESPSize", {
				Text = "HUD Size",
				Default = 1.0,
				Min = 0.5,
				Max = 3.0,
				Decimals = 2,
				Callback = function(v)
					Q.HudESPSize = _tn(v) or 1.0
				end,
			})
			ay:AddColorPicker("HudESPColor", {
				Text = "HUD Color",
				Default = Q.HudESPColor,
				Callback = function(c)
					Q.HudESPColor = c
				end,
			})
		end
		do
			local ay = aw:AddGroupbox("Movement", "move")
			local az = ay:AddToggle("WalkSpeedEnabled", {
				Text = "Custom WalkSpeed",
				Description = "How fast you move",
				Default = _F,
				Callback = function(aA)
					Q.WalkSpeedEnabled = aA
					W("WalkSpeedLoop")
					if aA then
						R.WalkSpeedLoop = l.Heartbeat:Connect(function(dt)
							local ch = Y.getChar()
							local aB = Y.getHum(ch)
							local aC = Y.getRoot(ch)
							if aB and aC and aB.Health > 0 then
								if aB.WalkSpeed < Q.WalkSpeed and aB.MoveDirection.Magnitude > 0 then
									aC.CFrame = aC.CFrame + aB.MoveDirection * (Q.WalkSpeed - aB.WalkSpeed) * dt
								end
							end
						end)
					else
						local aB = Y.getHum()
						if aB then
							aB.WalkSpeed = 16
						end
					end
				end,
			})
			G:BindKeybind(az, { Mode = "Toggle" })
			ay:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Description = "WalkSpeed (e.g. 50)",
				Default = 32,
				Min = 16,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					Q.WalkSpeed = _tn(v) or 32
				end,
			})
			local aA = ay:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jump unlimited times in the air",
				Default = _F,
				Callback = function(aB)
					Q.InfiniteJump = aB
					W("InfJumpConn")
					if aB then
						R.InfJumpConn = C.InputBegan:Connect(function(aC, aD)
							if aD or aC.KeyCode ~= Enum.KeyCode.Space then
								return
							end
							local aE = Y.getRoot()
							if aE then
								aE.AssemblyLinearVelocity =
									_vn(aE.AssemblyLinearVelocity.X, Q.JumpHeight, aE.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			G:BindKeybind(aA, { Mode = "Toggle" })
			ay:AddSlider("JumpHeight", {
				Text = "Jump Height",
				Description = "How high you jump",
				Default = 55,
				Min = 30,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					Q.JumpHeight = _tn(v) or 55
				end,
			})
			local aB = ay:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(aC)
					Q.Noclip = aC
					W("NoclipLoop")
					if aC then
						R.NoclipLoop = l.Stepped:Connect(function()
							local ch = Y.getChar()
							if ch then
								for _, p in _ip(ch:GetDescendants()) do
									if p:IsA("BasePart") and p.CanCollide then
										U.OriginalCanCollide[p] = _T
										p.CanCollide = _F
									end
								end
							end
						end)
					else
						for p in _pr(U.OriginalCanCollide) do
							if p and p.Parent and p:IsA("BasePart") then
								p.CanCollide = _T
							end
						end
						table.clear(U.OriginalCanCollide)
					end
				end,
			})
			G:BindKeybind(aB, { Mode = "Toggle" })
		end
		do
			local ay = aw:AddGroupbox("Visual Removals & FPS", "zap-off")
			ay:AddToggle("FPSBoost", {
				Text = "FPS Boost",
				Description = "Lowers quality settings for better FPS",
				Default = _F,
				Callback = function(az)
					Q.FPSBoost = az
					if az then
						if not U.OriginalLighting then
							U.OriginalLighting = { GlobalShadows = D.GlobalShadows, FogEnd = D.FogEnd }
						end
						D.GlobalShadows = _F
						for _, aA in _ip(D:GetChildren()) do
							if aA:IsA("PostEffect") or aA:IsA("BloomEffect") or aA:IsA("SunRaysEffect") then
								aA.Enabled = _F
							end
						end
						G:Notify({ Title = "Client", Description = "FPS Boost applied", Time = 2 })
					elseif U.OriginalLighting then
						D.GlobalShadows = U.OriginalLighting.GlobalShadows
						D.FogEnd = U.OriginalLighting.FogEnd
						for _, aA in _ip(D:GetChildren()) do
							if aA:IsA("PostEffect") then
								aA.Enabled = _T
							end
						end
					end
				end,
			})
			ay:AddToggle("RemoveDecals", {
				Text = "Remove Decals",
				Description = "Removes all decals and textures",
				Default = _F,
				Callback = function(az)
					Q.RemoveDecals = az
					if az then
						for _, aA in _ip(workspace:GetDescendants()) do
							if aA:IsA("Decal") or aA:IsA("Texture") then
								aA.Transparency = 1
							end
						end
					else
						for _, aA in _ip(workspace:GetDescendants()) do
							if aA:IsA("Decal") or aA:IsA("Texture") then
								aA.Transparency = 0
							end
						end
					end
				end,
			})
			ay:AddToggle("RemoveParticles", {
				Text = "Remove Particles",
				Description = "Disables all particle effects",
				Default = _F,
				Callback = function(az)
					Q.RemoveParticles = az
					for _, aA in _ip(workspace:GetDescendants()) do
						if aA:IsA("ParticleEmitter") or aA:IsA("Trail") then
							aA.Enabled = not az
						end
					end
				end,
			})
			ay:AddToggle("NoAtmosphere", {
				Text = "No Atmosphere",
				Description = "Removes atmosphere effects",
				Default = _F,
				Callback = function(az)
					Q.NoAtmosphere = az
					for _, aA in _ip(D:GetChildren()) do
						if aA:IsA("Atmosphere") then
							aA.Density = az and 0 or 0.35
						end
					end
				end,
			})
			ay:AddToggle("NoAnimations", {
				Text = "No Animations",
				Description = "Freezes all character animations",
				Default = _F,
				Callback = function(az)
					Q.NoAnimations = az
					W("NoAnimsLoop")
					if az then
						R.NoAnimsLoop = l.Heartbeat:Connect(function()
							for _, aA in _ip(Y.getLiveModels()) do
								local aB = aA:FindFirstChildOfClass("Humanoid")
								if aB then
									for _, tr in _ip(aB:GetPlayingAnimationTracks()) do
										tr:Stop(0)
									end
								end
							end
						end)
					end
				end,
			})
			ay:AddInput("DecalImageId", {
				Text = "Decal Image ID",
				Placeholder = "image url or rbxassetid://...",
				Callback = function(v)
					Q.DecalImageId = _ts(v or "")
				end,
			})
			ay:AddButton({
				Text = "Apply Decal",
				Callback = function()
					local az = Q.DecalImageId
					if az == "" then
						return
					end
					local aA = az:match("^rbxassetid://") and az or ("rbxassetid://" .. (az:match("%d+") or ""))
					for _, p in _ip(workspace:GetDescendants()) do
						if p:IsA("BasePart") and not p:IsDescendantOf(Y.getChar() or workspace) then
							local aB = p:FindFirstChild("ZeroDecal") or _iw("Decal")
							aB.Name = "ZeroDecal"
							aB.Texture = aA
							aB.Parent = p
							_tin(U.DecalApplied, aB)
						end
					end
				end,
			})
			ay:AddButton({
				Text = "Clear Decal",
				Callback = function()
					for _, az in _ip(U.DecalApplied) do
						if az and az.Parent then
							az:Destroy()
						end
					end
					table.clear(U.DecalApplied)
				end,
			})
		end
		do
			local ay = aw:AddGroupbox("Client Protection", "shield")
			ay:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(az)
					Q.AntiAfk = az
					W("AntiAfk")
					if az and F and F.Idled then
						R.AntiAfk = F.Idled:Connect(function()
							V("AntiAfk", function()
								A:CaptureController()
								A:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			ay:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(az)
					Q.AntiKick = az
					if
						az
						and not U.AntiKickHooked
						and type(hookmetamethod) == "function"
						and type(getnamecallmethod) == "function"
					then
						U.AntiKickHooked = _T
						local aA
						aA = hookmetamethod(game, "__namecall", function(self, ...)
							local aB = getnamecallmethod()
							if Q.AntiKick and self == F and (aB == "Kick" or aB == "kick") then
								return nil
							end
							return aA(self, ...)
						end)
						U.OrigNamecall = aA
					elseif not az and U.AntiKickHooked and type(hookmetamethod) == "function" and U.OrigNamecall then
						_pc(hookmetamethod, game, "__namecall", U.OrigNamecall)
						U.AntiKickHooked = _F
					end
				end,
			})
			ay:AddDropdown("PlatformSpoof", {
				Text = "Platform Spoofer",
				Description = "Changes your platform for the server",
				Values = { "PC", "Mobile", "Console" },
				Default = "PC",
				Callback = function(v)
					if type(v) == "string" then
						Q.PlatformSpoof = v
					end
				end,
			})
			ay:AddButton({
				Text = "Apply Platform",
				Callback = function()
					local az = Y.findRemote("Platform")
					if az and az:IsA("RemoteEvent") then
						V("PlatformSpoof", az.FireServer, az, Q.PlatformSpoof)
						G:Notify({ Title = "Client", Description = "Platform set to " .. Q.PlatformSpoof, Time = 2 })
					end
				end,
			})
		end
		do
			local ay = ax:AddGroupbox("Server Browser & Hop", "globe")
			ay:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Hop To picks where Server Hop lands: smallest, fullest, lowest ping or random.",
				Values = { "Lowest Ping", "Smallest", "Fullest", "Random" },
				Default = "Lowest Ping",
				Callback = function(v)
					if type(v) == "string" then
						Q.HopTo = v
					end
				end,
			})
			ay:AddButton({
				Text = "Server Hop",
				Description = "Joins another server",
				Callback = function()
					V("ServerHop", ad.hop)
				end,
			})
			ay:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this server",
				Callback = function()
					V("Rejoin", function()
						q:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			ay:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Callback = function()
					V("RejoinSpot", function()
						local az = Y.getRoot()
						if az and type(writefile) == "function" then
							Y.ensureFolders()
							_pc(
								writefile,
								"KatalystHub/ABA/rejoin_spot.json",
								u:JSONEncode({ place = game.PlaceId, at = os.time(), cf = { az.CFrame:GetComponents() } })
							)
						end
						G:Notify({ Title = "Server", Description = "Rejoining this server", Time = 2 })
						q:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			ay:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(az)
					Q.HopTimer = az
					U.HopTimerToken += 1
					local aA = U.HopTimerToken
					if az then
						_tks(function()
							local aB = os.clock() + (Q.HopTimerMinutes * 60)
							while Q.HopTimer and U.HopTimerToken == aA and not G.Unloaded do
								local aC = math.ceil(aB - os.clock())
								if aC <= 0 then
									break
								end
								if U.StatusLabels.HopTimer then
									U.StatusLabels.HopTimer:SetText(_sf("Hopping in %d:%02d", _mf(aC / 60), aC % 60))
								end
								_tkw(1)
							end
							if Q.HopTimer and U.HopTimerToken == aA and not G.Unloaded then
								if U.StatusLabels.HopTimer then
									U.StatusLabels.HopTimer:SetText("Hopping")
								end
								G:Notify({ Title = "Server", Description = "Time's up, hopping servers", Time = 3 })
								ad.hop()
							end
						end)
					elseif U.StatusLabels.HopTimer then
						U.StatusLabels.HopTimer:SetText("Timer is off")
					end
				end,
			})
			ay:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (min)",
				Description = "How long before it hops",
				Default = 15,
				Min = 1,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					Q.HopTimerMinutes = _tn(v) or 15
				end,
			})
			U.StatusLabels.HopTimer = ay:AddLabel("Timer is off")
			ay:AddButton({
				Text = "Copy Server Link",
				Description = "A link straight into this server",
				Callback = function()
					local az =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						_pc(setclipboard, az)
						G:Notify({ Title = "Server", Description = "Server link copied", Time = 2 })
					end
				end,
			})
			ay:AddButton({
				Text = "Copy Job ID",
				Callback = function()
					if type(setclipboard) == "function" then
						local ok = _pc(setclipboard, game.JobId)
						G:Notify({ Title = "Server", Description = ok and "Job ID copied" or "Couldn't copy it", Time = 2 })
					end
				end,
			})
			ay:AddInput("ServerLinkInput", {
				Text = "Join Link / Job ID",
				Placeholder = "Paste a server link or ID",
				Callback = function(v)
					Q.ServerLinkInput = _ts(v or "")
				end,
			})
			ay:AddButton({
				Text = "Join Server",
				Description = "Joins the server you pasted",
				Callback = function()
					local az = Q.ServerLinkInput
					local aA = az:match("gameInstanceId=([%w%-]+)") or az:match("^([%w%-]+)$")
					if not aA or #aA < 8 then
						G:Notify({ Title = "Server", Description = "That isn't a server link", Time = 3 })
						return
					end
					V("JoinServer", function()
						q:TeleportToPlaceInstance(game.PlaceId, aA, F)
					end)
				end,
			})
		end
		do
			local ay = ax:AddGroupbox("Worlds", "map")
			ay:AddButton({
				Text = "Teleport to AFK World",
				Callback = function()
					V("AfkWorld", function()
						q:Teleport(J, F)
					end)
				end,
			})
			ay:AddButton({
				Text = "Teleport to Main Place",
				Callback = function()
					V("MainPlace", function()
						q:Teleport(I, F)
					end)
				end,
			})
		end
		G:OnUnload(function()
			for k in _pr(Q) do
				if type(Q[k]) == "boolean" then
					Q[k] = _F
				end
			end
			for ay in _pr(R) do
				W(ay)
			end
			Y.fireBlock(_F)
			Z.clearVisualizedHitboxes()
			ac.clearPlayerEsp()
			ac.clearHudEsp()
			for p in _pr(U.OriginalCanCollide) do
				if p and p.Parent and p:IsA("BasePart") then
					p.CanCollide = _T
				end
			end
			table.clear(U.OriginalCanCollide)
			for ay, az in _pr(U.OriginalHitboxSizes) do
				if ay and ay.Parent and ay:IsA("BasePart") then
					ay.Size = az
				end
			end
			table.clear(U.OriginalHitboxSizes)
			for _, ay in _ip(U.DecalApplied) do
				if ay and ay.Parent then
					ay:Destroy()
				end
			end
			table.clear(U.DecalApplied)
			local ch = Y.getChar()
			local ay = Y.getHum(ch)
			if ay then
				ay.WalkSpeed = 16
				ay.PlatformStand = _F
			end
			local az = ch and ch:FindFirstChild("BlueBuff")
			if az then
				az:Destroy()
			end
			if U.AntiKickHooked and type(hookmetamethod) == "function" and U.OrigNamecall then
				_pc(hookmetamethod, game, "__namecall", U.OrigNamecall)
				U.AntiKickHooked = _F
			end
		end)
		local S =
			{ Unloaded = _F, Connections = R, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = Q }
		local function ay(az, aA)
			if type(Q) == "table" and Q[az] ~= nil then
				return Q[az]
			end
			local aB = G and G.Flags or {}
			if aB[az] ~= nil then
				return aB[az]
			end
			local aC = G and G.Options and G.Options[az]
			if type(aC) == "table" and aC.Value ~= nil then
				return aC.Value
			end
			return aA
		end
		local az = {
			CLEAN_SLUG = H,
			Library = G,
			Window = ag,
			Tabs = ae,
			S = S,
			safeCall = V,
			getFlag = ay,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			TeleportService = q,
			HttpService = u,
			VirtualUser = A,
			VirtualInputManager = B,
			UserInputService = C,
			Lighting = D,
			GuiService = E,
			LocalPlayer = F,
			MAIN_PLACE_ID = I,
			AFK_WORLD_PLACE_ID = J,
			MACRO_KEYCODES = K,
			DEFAULT_M1_TIMINGS = L,
			COMBO_MACROS = M,
			TECH_MACROS = N,
			GOLD_FARM_CHARS = O,
			SKINS_CATALOG = P,
			State = Q,
			Connections = R,
			WarnedTags = T,
			Runtime = U,
			clearConnection = W,
			startWorkerLoop = X,
			Helpers = Y,
			Combat = Z,
			Defense = aa,
			AutoPlay = ab,
			Visuals = ac,
			Servers = ad,
			CombatCategory = ah,
			ParryTab = ai,
			BuilderTab = aj,
			DefenseTab = ak,
			CharCategory = al,
			AutoPlayTab = am,
			TimingSub = an,
			CombosSub = ao,
			TechMacroTab = ap,
			TechsSub = aq,
			MacroSub = ar,
			CharModsTab = as,
			GoldSkinsTab = at,
			VisualUtilCategory = au,
			EspTab = av,
			ClientTab = aw,
			ServerTab = ax,
		}
		do
			local aA = (function()
				return function(aB)
					assert(type(aB) == "table", "[ABA:01] ctx table required")
					local S = aB.S or {}
					local aC = aB.Library
					local aD = aB.Tabs or {}
					local aE = aB.safeCall or function(fn, ...)
						return _pc(fn, ...)
					end
					local aF = aB.getFlag
						or function(aG, aH)
							if aC and aC.Options and aC.Options[aG] ~= nil then
								return aC.Options[aG].Value
							end
							if aC and aC.Toggles and aC.Toggles[aG] ~= nil then
								return aC.Toggles[aG].Value
							end
							return aH
						end
					local aG = aB.Players or game:GetService("Players")
					local aH = aB.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aI = aB.RunService or game:GetService("RunService")
					local aJ = aB.HttpService or game:GetService("HttpService")
					local aK = aB.UserInputService or game:GetService("UserInputService")
					local aL = aB.VirtualInputManager or game:GetService("VirtualInputManager")
					local aM = game:GetService("Workspace")
					local aN = game:GetService("Stats")
					local aO = aB.Lighting or game:GetService("Lighting")
					local aP = game:GetService("TweenService")
					local aQ = aB.LocalPlayer or aG.LocalPlayer
					local aR = aB.State or {}
					local aS = aB.Combat or {}
					local aT = aB.Defense or {}
					local aU = aB.ParryExt or {}
					local aV = aB.HooksExt or {}
					local aW = aB.RemotesExt or {}
					local aX = aB.DefenseExt or {}
					aB.ParryExt = aU
					aB.HooksExt = aV
					aB.RemotesExt = aW
					aB.DefenseExt = aX
					local aY = {}
					local function aZ(a0)
						if a0 then
							_tin(aY, a0)
							if type(S.Connections) == "table" then
								_tin(S.Connections, a0)
							end
						end
						return a0
					end
					local function a0(a1)
						if not aC then
							return _F
						end
						if aC.Options and aC.Options[a1] ~= nil then
							return _F
						end
						if aC.Toggles and aC.Toggles[a1] ~= nil then
							return _F
						end
						return _T
					end
					local function a1(a2, a3, a4)
						if aC and type(aC.Notify) == "function" then
							_pc(function()
								aC:Notify(_sf("%s: %s", _ts(a2), _ts(a3)), a4 or 3)
							end)
						end
					end
					local a2 = {}
					do
						local function a3(a4)
							local a5 = _rg(_G, a4)
							if a5 ~= nil then
								return a5
							end
							local a6 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a6) == "function" then
								local ok, a7 = _pc(a6)
								if ok and type(a7) == "table" then
									local gv = _rg(a7, a4)
									if gv ~= nil then
										return gv
									end
								end
							end
							return nil
						end
						local a4 = {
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
							"get" .. "upvalues",
							"set" .. "upvalue",
							"getconstants",
							"setconstant",
							"getrenv",
							"getgenv",
							"cloneref",
							"firetouchinterest",
							"fireproximityprompt",
							"isfile",
							"readfile",
							"writefile",
							"delfile",
							"isfolder",
							"makefolder",
							"listfiles",
							"request",
							"http_request",
							"setclipboard",
							"toclipboard",
							"Drawing",
						}
						for _, a5 in _ip(a4) do
							a2[a5] = a3(a5)
						end
						if not a2.request and type(a2.http_request) == "function" then
							a2.request = a2.http_request
						end
						if not a2.request then
							local a5 = a3("syn")
							if type(a5) == "table" and type(_rg(a5, "request")) == "function" then
								a2.request = _rg(a5, "request")
							end
						end
						if not a2.setclipboard and type(a2.toclipboard) == "function" then
							a2.setclipboard = a2.toclipboard
						end
						if not a2.hookfunction and type(a2.replaceclosure) == "function" then
							a2.hookfunction = a2.replaceclosure
						end
						function a2.SafeIsFolder(a5)
							if type(a2.isfolder) ~= "function" then
								return _F
							end
							local ok, a6 = _pc(a2.isfolder, a5)
							return ok and a6 == _T
						end
						function a2.SafeMakeFolder(a5)
							if type(a2.makefolder) ~= "function" then
								return _F
							end
							if a2.SafeIsFolder(a5) then
								return _T
							end
							local ok = _pc(a2.makefolder, a5)
							return ok
						end
						function a2.SafeIsFile(a5)
							if type(a2.isfile) ~= "function" then
								return _F
							end
							local ok, a6 = _pc(a2.isfile, a5)
							return ok and a6 == _T
						end
						function a2.SafeReadFile(a5)
							if type(a2.readfile) ~= "function" or not a2.SafeIsFile(a5) then
								return nil
							end
							local ok, a6 = _pc(a2.readfile, a5)
							if ok and type(a6) == "string" then
								return a6
							end
							return nil
						end
						function a2.SafeWriteFile(a5, a6)
							if type(a2.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(a2.writefile, a5, _ts(a6))
							return ok
						end
						function a2.SafeDelFile(a5)
							if type(a2.delfile) ~= "function" or not a2.SafeIsFile(a5) then
								return _F
							end
							local ok = _pc(a2.delfile, a5)
							return ok
						end
						function a2.SafeListFiles(a5)
							if type(a2.listfiles) ~= "function" or not a2.SafeIsFolder(a5) then
								return {}
							end
							local ok, a6 = _pc(a2.listfiles, a5)
							if ok and type(a6) == "table" then
								return a6
							end
							return {}
						end
						function a2.SafeHttpRequest(a5)
							if type(a2.request) ~= "function" then
								return _F, "no executor http request available"
							end
							local ok, a6 = _pc(a2.request, a5)
							return ok, a6
						end
					end
					local a3 = "KatalystHub"
					local a4 = "KatalystHub/AutoParryABA"
					local a5 = "KatalystHub/AutoParryABA/timings"
					local a6 = "KatalystHub/AutoParryABA/hitboxes"
					local a7 = "KatalystHub/AutoParryABA/presets"
					local a8 = "KatalystHub/AutoParryABA/ap_config.json"
					local a9 = "KatalystHub/AutoParryABA/timings_module.lua"
					local a_ = "KatalystHub/AutoParryABA/silent.dat"
					local function ba()
						a2.SafeMakeFolder(a3)
						a2.SafeMakeFolder(a4)
						a2.SafeMakeFolder(a5)
						a2.SafeMakeFolder(a6)
						a2.SafeMakeFolder(a7)
					end
					ba()
					local bc = {}
					do
						bc.ClassName = "Maid"
						function bc.new()
							return _sm({ _tasks = {} }, bc)
						end
						function bc.isMaid(bd)
							return type(bd) == "table" and bd.ClassName == "Maid"
						end
						function bc:__index(bd)
							if bc[bd] ~= nil then
								return bc[bd]
							end
							return _rg(self, "_tasks")[bd]
						end
						local function bd(be)
							if be == nil then
								return
							end
							local bg = type(be)
							if bg == "function" then
								_pc(be)
							elseif bg == "thread" then
								_pc(task.cancel, be)
							elseif _tf(be) == "RBXScriptConnection" then
								_pc(function()
									if be.Connected then
										be:Disconnect()
									end
								end)
							elseif bg == "table" then
								if type(be.Destroy) == "function" then
									_pc(be.Destroy, be)
								elseif type(be.Disconnect) == "function" then
									_pc(be.Disconnect, be)
								elseif type(be.DoCleaning) == "function" then
									_pc(be.DoCleaning, be)
								end
							elseif _tf(be) == "Instance" then
								_pc(function()
									be:Destroy()
								end)
							end
						end
						function bc:__newindex(be, bg)
							if bc[be] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(be)), 2)
							end
							local bh = _rg(self, "_tasks")
							local bi = bh[be]
							if bi == bg then
								return
							end
							bh[be] = bg
							if bi ~= nil then
								bd(bi)
							end
						end
						function bc:GiveTask(be)
							if not be then
								return nil
							end
							local bg = _rg(self, "_tasks")
							local bh = #bg + 1
							bg[bh] = be
							return bh
						end
						function bc:DoCleaning()
							local be = _rg(self, "_tasks")
							for bg, bh in _pr(be) do
								if _tf(bh) == "RBXScriptConnection" then
									be[bg] = nil
									bd(bh)
								end
							end
							local bg, bh = next(be)
							while bh ~= nil do
								be[bg] = nil
								bd(bh)
								bg, bh = next(be)
							end
						end
						bc.Destroy = bc.DoCleaning
					end
					local bd = bc.new()
					local be = {}
					local bg = {}
					do
						be.Enabled = _F
						local bh = a2.SafeReadFile(a_)
						if bh == "1" or bh == "true" then
							be.Enabled = _T
						end
						function be.Set(bi)
							be.Enabled = bi == _T
							ba()
							a2.SafeWriteFile(a_, be.Enabled and "1" or "0")
						end
						function be.IsEnabled()
							if aF("SilentMode", nil) ~= nil then
								return aF("SilentMode", _F) == _T
							end
							return be.Enabled
						end
						function be.Log(bi, ...)
							local bj = { _sf("[%.3f][%s]", os.clock(), _ts(bi)) }
							local n = _sl("#", ...)
							for i = 1, n do
								_tin(bj, _ts(_sl(i, ...)))
							end
							local bk = _tcc(bj, " ")
							_tin(bg, bk)
							if #bg > 250 then
								_trm(bg, 1)
							end
							if aF("AutoParryDebug", _F) and not be.IsEnabled() then
								print(bk)
							end
							return bk
						end
						function be.Warn(bi, ...)
							local bj = be.Log(bi, ...)
							if not be.IsEnabled() then
								warn(bj)
							end
							return bj
						end
						function be.GetLogs()
							return bg
						end
						function be.ClearLogs()
							table.clear(bg)
						end
					end
					aU.Maid = bc
					aU.Silent = be
					aU.Exec = a2
					do
						local bh = {}
						local bi = {}
						local bj = {}
						local bk = {}
						local bm = {
							BlockOn = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "BlockOn" },
								cooldown = 0.02,
								category = "Defense",
								description = "Activates blocking stance on ABA Input remote",
							},
							BlockOff = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "BlockOff" },
								cooldown = 0.02,
								category = "Defense",
								description = "Releases blocking stance on ABA Input remote",
							},
							M1 = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "M1", "payload?" },
								cooldown = 0.06,
								category = "Combat",
								description = "Primary light attack input",
							},
							Dodge = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "dodge", "Vector3" },
								cooldown = 0.10,
								category = "Movement",
								description = "Directional dash / roll impulse",
							},
							UseMove = {
								container = "Backpack.Input",
								method = "FireServer",
								args = {
									"UseMove",
									"{ air, neutral, campos, range, ToolName, running, camdir, targ, teamtarg, mousehit }",
								},
								cooldown = 0.04,
								category = "Combat",
								description = "Executes active ABA character skill with camera/target context",
							},
							UseMode = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "UseMode" },
								cooldown = 0.25,
								category = "Awakening",
								description = "Activates character Awakening / Mode gauge",
							},
							CharacterOpen = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "CharacterOpen" },
								cooldown = 0.20,
								category = "Lobby",
								description = "Opens character select drawer",
							},
							CharacterButton = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "CharacterButton", "string" },
								cooldown = 0.20,
								category = "Lobby",
								description = "Selects roster character button",
							},
							ClickPlay = {
								container = "Backpack.Input",
								method = "FireServer",
								args = { "ClickPlay" },
								cooldown = 0.50,
								category = "Lobby",
								description = "Triggers play / spawn transition",
							},
							BladeRemote = {
								container = "Character.BladeRemote",
								method = "FireServer",
								args = { "Vector3|CFrame" },
								cooldown = 0.05,
								category = "Combat",
								description = "Raiden / blade projectile & slash directional remote",
							},
							JumpRoper = {
								container = "ReplicatedStorage.Remotes.JumpRoper",
								method = "FireServer",
								args = { "variadic" },
								cooldown = 0.05,
								category = "Event",
								description = "JumpRoper interaction / event remote",
							},
							Platform = {
								container = "ReplicatedStorage.Remotes.Platform",
								method = "FireServer",
								args = { "variadic" },
								cooldown = 0.05,
								category = "Movement",
								description = "Platform state remote",
							},
						}
						local function bn()
							if not aQ then
								return nil
							end
							local bo = aQ.Character
							if bo and bo.Parent then
								return bo
							end
							return nil
						end
						local function bo(bq, br, ...)
							local bs = os.clock()
							bk[bq] = bs
							_tin(
								bj,
								{ time = bs, tag = bq, remote = br and br:GetFullName() or "missing", argCount = _sl(
									"#",
									...
								) }
							)
							if #bj > 120 then
								_trm(bj, 1)
							end
						end
						function aW.GetRemotesFolder()
							local bq = aH:FindFirstChild("Remotes")
							if bq then
								return bq
							end
							return aH
						end
						function aW.ScanRemotes()
							table.clear(bi)
							local bq = aH:FindFirstChild("Remotes")
							if bq then
								for _, br in _ip(bq:GetDescendants()) do
									if
										br:IsA("RemoteEvent")
										or br:IsA("RemoteFunction")
										or br:IsA("UnreliableRemoteEvent")
									then
										bi[br.Name] = br
										bh[br.Name] = br
									end
								end
							end
							for _, br in _ip(aH:GetChildren()) do
								if
									br:IsA("RemoteEvent")
									or br:IsA("RemoteFunction")
									or br:IsA("UnreliableRemoteEvent")
								then
									if not bi[br.Name] then
										bi[br.Name] = br
										bh[br.Name] = br
									end
								end
							end
							return bi
						end
						function aW.GetRemote(bq)
							local br = bh[bq]
							if br and br.Parent then
								return br
							end
							local bs = aH:FindFirstChild("Remotes")
							if bs then
								local bt = bs:FindFirstChild(bq) or bs:FindFirstChild(bq, _T)
								if
									bt
									and (
										bt:IsA("RemoteEvent")
										or bt:IsA("RemoteFunction")
										or bt:IsA("UnreliableRemoteEvent")
									)
								then
									bh[bq] = bt
									return bt
								end
							end
							local bt = aH:FindFirstChild(bq)
							if
								bt
								and (
									bt:IsA("RemoteEvent")
									or bt:IsA("RemoteFunction")
									or bt:IsA("UnreliableRemoteEvent")
								)
							then
								bh[bq] = bt
								return bt
							end
							local bu = bn()
							if bu then
								local bv = bu:FindFirstChild(bq) or bu:FindFirstChild(bq, _T)
								if bv and (bv:IsA("RemoteEvent") or bv:IsA("RemoteFunction")) then
									bh[bq] = bv
									return bv
								end
							end
							return nil
						end
						function aW.GetInputRemote()
							if not aQ then
								return nil
							end
							local bq = aQ:FindFirstChildOfClass("Backpack") or aQ:FindFirstChild("Backpack")
							if bq then
								local br = bq:FindFirstChild("Input")
								if br and br:IsA("RemoteEvent") then
									return br
								end
							end
							local br = bn()
							if br then
								local bs = br:FindFirstChild("Input")
								if bs and bs:IsA("RemoteEvent") then
									return bs
								end
							end
							local bs = aW.GetRemote("Input")
							if bs and bs:IsA("RemoteEvent") then
								return bs
							end
							return nil
						end
						function aW.GetBladeRemote()
							local bq = bn()
							if bq then
								local br = bq:FindFirstChild("BladeRemote") or bq:FindFirstChild("BladeRemote", _T)
								if br and br:IsA("RemoteEvent") then
									return br
								end
							end
							return aW.GetRemote("BladeRemote")
						end
						function aW.FireInput(bq, ...)
							local br = aW.GetInputRemote()
							if not br then
								return _F, "Input remote missing"
							end
							bo("Input:" .. _ts(bq), br, bq, ...)
							local bs = { ... }
							local ok, bt = _pc(function()
								br:FireServer(bq, table.unpack(bs))
							end)
							return ok, bt
						end
						function aW.SendBlock(bq)
							local br = bq and "BlockOn" or "BlockOff"
							return aW.FireInput(br)
						end
						function aW.SendM1(bq)
							if bq ~= nil then
								return aW.FireInput("M1", bq)
							end
							return aW.FireInput("M1")
						end
						function aW.SendDodge(bq)
							local br = _tf(bq) == "Vector3" and bq or _vn(0, 0, -1)
							if br.Magnitude > 0.001 then
								br = br.Unit
							end
							return aW.FireInput("dodge", br)
						end
						function aW.BuildMovePayload(bq, br)
							br = type(br) == "table" and br or {}
							local bs = bn()
							local bt = bs and bs:FindFirstChild("HumanoidRootPart")
							local bu = bs and bs:FindFirstChildOfClass("Humanoid")
							local bv = aM.CurrentCamera
							local bw = bv and bv.CFrame or (bt and bt.CFrame or _cf())
							local bx = bw.LookVector
							local by = _F
							local bz = _F
							if bu then
								local st = bu:GetState()
								by = st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping
								bz = bu.MoveDirection.Magnitude > 0.1
							end
							local bA = br.mousehit
							if not bA then
								if br.targ and br.targ:FindFirstChild("HumanoidRootPart") then
									bA = br.targ.HumanoidRootPart.CFrame
								elseif bt then
									bA = bt.CFrame * _cf(0, 0, -20)
								else
									bA = bw * _cf(0, 0, -20)
								end
							end
							return {
								air = br.air ~= nil and br.air or by,
								neutral = br.neutral ~= nil and br.neutral or not bz,
								campos = br.campos or bw.Position,
								range = br.range or 30,
								ToolName = _ts(bq or br.ToolName or ""),
								running = br.running ~= nil and br.running or bz,
								camdir = br.camdir or bx,
								targ = br.targ,
								teamtarg = br.teamtarg,
								mousehit = bA,
							}
						end
						function aW.SendUseMove(bq, br)
							local bs = aW.BuildMovePayload(bq, br)
							return aW.FireInput("UseMove", bs)
						end
						function aW.SendAwaken()
							return aW.FireInput("UseMode")
						end
						function aW.SelectCharacter(bq)
							aW.FireInput("CharacterOpen")
							_tkw(0.05)
							aW.FireInput("CharacterButton", _ts(bq))
							_tkw(0.05)
							return aW.FireInput("ClickPlay")
						end
						function aW.FireBlade(bq)
							local br = aW.GetBladeRemote()
							if not br then
								return _F, "BladeRemote missing"
							end
							bo("BladeRemote", br, bq)
							local ok, bs = _pc(function()
								br:FireServer(bq)
							end)
							return ok, bs
						end
						function aW.FireNamedRemote(bq, ...)
							local br = aW.GetRemote(bq)
							if not br then
								return _F, "remote not found: " .. _ts(bq)
							end
							bo(bq, br, ...)
							local bs = { ... }
							if br:IsA("RemoteFunction") then
								local ok, bt = _pc(function()
									return br:InvokeServer(table.unpack(bs))
								end)
								return ok, bt
							else
								local ok, bt = _pc(function()
									br:FireServer(table.unpack(bs))
								end)
								return ok, bt
							end
						end
						function aW.FireTouchInterestSafe(bq, br, bs)
							if type(a2.firetouchinterest) ~= "function" then
								return _F, "firetouchinterest unavailable"
							end
							if _tf(bq) ~= "Instance" or _tf(br) ~= "Instance" then
								return _F, "invalid parts"
							end
							local ok, bt = _pc(a2.firetouchinterest, bq, br, bs == nil and 0 or bs)
							return ok, bt
						end
						function aW.FireProximityPromptSafe(bq)
							if type(a2.fireproximityprompt) ~= "function" then
								return _F, "fireproximityprompt unavailable"
							end
							if _tf(bq) ~= "Instance" or not bq:IsA("ProximityPrompt") then
								return _F, "invalid ProximityPrompt"
							end
							local ok, br = _pc(a2.fireproximityprompt, bq)
							return ok, br
						end
						function aW.GetSignatures()
							return bm
						end
						function aW.GetHistory()
							return bj
						end
						function aW.GetLastRemoteTime(bq)
							return bk[bq] or 0
						end
						aW.ScanRemotes()
						local bq = aH:FindFirstChild("Remotes")
						if bq then
							aZ(bq.DescendantAdded:Connect(function(br)
								if
									br:IsA("RemoteEvent")
									or br:IsA("RemoteFunction")
									or br:IsA("UnreliableRemoteEvent")
								then
									bi[br.Name] = br
									bh[br.Name] = br
								end
							end))
						end
					end
					do
						local bh = {
							InstalledNamecall = _F,
							OldNamecall = nil,
							FunctionHooks = {},
							VirtualModules = {},
							GCCombatCache = {},
							LastGCScanAt = 0,
							BlockedKicks = 0,
							AutoParryHoldLock = _F,
							ActiveBlockState = _F,
							LastBlockOnAt = 0,
							LastBlockOffAt = 0,
							LastM1SentAt = 0,
							LastDodgeAt = 0,
							LastUseMoveAt = 0,
							LastUseModeAt = 0,
							RedirectTarget = nil,
							WebhookLastSentAt = 0,
							ChatLog = {},
							SkillLog = {},
							HookedRequire = _F,
							OldRequire = nil,
						}
						aV.State = bh
						local function bi(bj)
							if _tf(bj) ~= "Instance" then
								return nil
							end
							return bj:FindFirstChild("HumanoidRootPart") or bj:FindFirstChild("Torso")
						end
						function aV.FindClosestTarget(bj, bk)
							local bm = aQ and aQ.Character
							local bn = bi(bm)
							if not bn then
								return nil
							end
							local bo = nil
							local bq = bj or 120
							local br = aM:FindFirstChild("Live")
							local bs = br and br:GetChildren() or {}
							for _, bt in _ip(bs) do
								if bt:IsA("Model") and bt ~= bm then
									local bu = bt:FindFirstChildOfClass("Humanoid")
									local bv = bi(bt)
									if bu and bu.Health > 0 and bv then
										local bw = _F
										if bk and aQ and aQ.Team then
											local bx = aG:GetPlayerFromCharacter(bt)
											if bx and bx.Team == aQ.Team then
												bw = _T
											end
										end
										if not bw then
											local bx = (bv.Position - bn.Position).Magnitude
											if bx < bq then
												bq = bx
												bo = bt
											end
										end
									end
								end
							end
							return bo, bq
						end
						function aV.SafeHookFunction(bj, bk, bm)
							if type(bk) ~= "function" or type(bm) ~= "function" then
								return _F, "invalid arguments"
							end
							if type(a2.hookfunction) ~= "function" then
								return _F, "hookfunction unavailable"
							end
							if bh.FunctionHooks[bj] then
								return _T, bh.FunctionHooks[bj].original
							end
							local bn = type(a2.newcclosure) == "function" and a2.newcclosure
								or function(f)
									return f
								end
							local bo
							local bq = bn(bm(function(...)
								if bo then
									return bo(...)
								end
							end))
							local ok, br = _pc(a2.hookfunction, bk, bq)
							if ok and type(br) == "function" then
								bo = br
								bh.FunctionHooks[bj] = { target = bk, original = br, detour = bq }
								return _T, br
							end
							return _F, br
						end
						function aV.RestoreFunctionHook(bj)
							local bk = bh.FunctionHooks[bj]
							if not bk then
								return _F
							end
							bh.FunctionHooks[bj] = nil
							if type(a2.restorefunction) == "function" then
								_pc(a2.restorefunction, bk.target)
								return _T
							elseif type(a2.hookfunction) == "function" and type(bk.original) == "function" then
								_pc(a2.hookfunction, bk.target, bk.original)
								return _T
							end
							return _F
						end
						function aV.InstallNamecallHook()
							if bh.InstalledNamecall then
								return _T
							end
							if type(a2.hookmetamethod) ~= "function" or type(a2.getnamecallmethod) ~= "function" then
								be.Log(
									"Hooks",
									"hookmetamethod/getnamecallmethod unavailable; running remote telemetry fallback"
								)
								return _F
							end
							local bj = type(a2.checkcaller) == "function" and a2.checkcaller
								or function()
									return _F
								end
							local bk = a2.getnamecallmethod
							local bm = type(a2.newcclosure) == "function" and a2.newcclosure
								or function(f)
									return f
								end
							local bn
							local function bo(self, ...)
								local bq = bk()
								if type(bq) == "string" then
									local br = _slw(bq)
									if br == "kick" and self == aQ then
										bh.BlockedKicks += 1
										be.Warn("AntiKick", "Blocked LocalPlayer:Kick call #" .. _ts(bh.BlockedKicks))
										return nil
									end
									if (br == "fireserver" or br == "invokeserver") and _tf(self) == "Instance" then
										local bs = bj()
										local bt = self.Name
										local bu = _sl(1, ...)
										if bt == "Input" then
											if bu == "BlockOn" then
												bh.ActiveBlockState = _T
												bh.LastBlockOnAt = os.clock()
											elseif bu == "BlockOff" then
												if not bs and bh.AutoParryHoldLock and aF("AutoParryEnabled", _F) then
													return nil
												end
												bh.ActiveBlockState = _F
												bh.LastBlockOffAt = os.clock()
											elseif bu == "M1" then
												bh.LastM1SentAt = os.clock()
											elseif bu == "dodge" then
												bh.LastDodgeAt = os.clock()
											elseif bu == "UseMode" then
												bh.LastUseModeAt = os.clock()
											elseif bu == "UseMove" then
												bh.LastUseMoveAt = os.clock()
												local bv = _sl(2, ...)
												if type(bv) == "table" and not bs then
													local bw = aF("GaaraTsunamiRedirect", _F)
														or aF("BakugoRedirect", _F)
														or aF("GojoBlueRedirect", _F)
														or aF("RaidenBladeRedirect", _F)
													if bw then
														local bx = bh.RedirectTarget
															or aV.FindClosestTarget(140, aF("LockTeamCheck", _F))
														local by = bi(bx)
														if by then
															bv.targ = bx
															bv.mousehit = by.CFrame
															if _tf(bv.campos) == "Vector3" then
																bv.camdir = (by.Position - bv.campos).Unit
															end
														end
													end
												end
											end
										elseif bt == "BladeRemote" and not bs then
											bh.LastUseMoveAt = os.clock()
											if aF("RaidenBladeRedirect", _F) then
												local bv = bh.RedirectTarget
													or aV.FindClosestTarget(120, aF("LockTeamCheck", _F))
												local bw = bi(bv)
												if bw then
													local bx = aQ and aQ.Character
													local by = bi(bx)
													if by then
														local bz = (bw.Position - by.Position).Unit
														return bn(self, bz)
													end
												end
											end
										end
									end
								end
								return bn(self, ...)
							end
							local ok, bq = _pc(a2.hookmetamethod, game, "__namecall", bm(bo))
							if ok and type(bq) == "function" then
								bn = bq
								bh.OldNamecall = bq
								bh.InstalledNamecall = _T
								be.Log("Hooks", "Installed __namecall anti-kick & combat telemetry hook")
								return _T
							end
							return _F
						end
						function aV.RestoreNamecallHook()
							if bh.InstalledNamecall and type(bh.OldNamecall) == "function" then
								if type(a2.hookmetamethod) == "function" then
									_pc(a2.hookmetamethod, game, "__namecall", bh.OldNamecall)
								end
							end
							bh.InstalledNamecall = _F
							bh.OldNamecall = nil
						end
						function aV.InstallKickMethodHook()
							if not aQ or type(aQ.Kick) ~= "function" then
								return _F
							end
							local ok = aV.SafeHookFunction("LocalPlayer_Kick", aQ.Kick, function(bj)
								return function(self, ...)
									if self == aQ then
										bh.BlockedKicks += 1
										be.Warn("AntiKick", "Blocked direct Kick() invocation")
										return nil
									end
									return bj(self, ...)
								end
							end)
							return ok
						end
						function aV.ScanGCCombatTables(bj)
							local bk = os.clock()
							if not bj and (bk - bh.LastGCScanAt) < 2.0 and #bh.GCCombatCache > 0 then
								return bh.GCCombatCache
							end
							bh.LastGCScanAt = bk
							if type(a2.getgc) ~= "function" then
								return bh.GCCombatCache
							end
							local bm = {}
							local ok, bn = _pc(a2.getgc, _T)
							if not ok or type(bn) ~= "table" then
								return bm
							end
							local bo = {
								"BlockCD",
								"Blocking",
								"Stunned",
								"Stun",
								"DashCD",
								"DodgeCD",
								"M1CD",
								"ComboCount",
								"Hitstun",
								"GuardBroken",
								"NoBlock",
								"Attacking",
								"UsingSkill",
								"Superarmor",
								"Iframe",
							}
							local bq = 0
							for _, br in _ip(bn) do
								bq += 1
								if type(br) == "table" then
									local bs = 0
									local bt = {}
									for _, bu in _ip(bo) do
										local bv = _rg(br, bu)
										if bv ~= nil then
											bs += 1
											_tin(bt, bu)
										end
									end
									if bs >= 2 then
										_tin(bm, { tableRef = br, keys = bt, score = bs })
									end
								end
								if bq % 6000 == 0 then
									_tkw()
								end
							end
							bh.GCCombatCache = bm
							be.Log("GCScan", _sf("Scanned %d GC objects -> %d ABA combat tables", bq, #bm))
							return bm
						end
						function aV.ClearStunViaGC()
							local bj = aV.ScanGCCombatTables(_F)
							local bk = 0
							for _, bm in _ip(bj) do
								local bn = bm.tableRef
								if type(bn) == "table" then
									for _, bo in _ip({ "Stunned", "Stun", "Hitstun", "GuardBroken", "NoBlock" }) do
										local v = _rg(bn, bo)
										if v == _T then
											_rs(bn, bo, _F)
											bk += 1
										elseif type(v) == "number" and v > 0 then
											_rs(bn, bo, 0)
											bk += 1
										end
									end
								end
							end
							return bk
						end
						function aV.RegisterVirtualModule(bj, bk)
							bh.VirtualModules[bj] = bk
							return bk
						end
						function aV.ResolveVirtualModule(bj)
							return bh.VirtualModules[bj]
						end
						function aV.InstallRequireBridge()
							if bh.HookedRequire then
								return _T
							end
							local bj = _rg(_G, "require")
							if type(bj) ~= "function" then
								return _F
							end
							local ok = aV.SafeHookFunction("VirtualModuleRequire", bj, function(bk)
								return function(bm)
									if type(bm) == "string" then
										local bn = bh.VirtualModules[bm]
										if bn ~= nil then
											return bn
										end
									end
									return bk(bm)
								end
							end)
							if ok then
								bh.HookedRequire = _T
							end
							return ok
						end
						function aV.BindCharacterSignals(bj)
							if _tf(bj) ~= "Instance" then
								return
							end
							local bk = bc.new()
							bd["ActiveCharacterSignals"] = bk
							local function bm(bn)
								if bn and (bn:IsA("ValueBase") or bn:IsA("BoolValue") or bn:IsA("StringValue")) then
									if bn.Name == "UsingSkill" then
										bk:GiveTask(bn.Changed:Connect(function(bo)
											_tin(
												bh.SkillLog,
												{ time = os.clock(), skill = _ts(bo), character = bj.Name }
											)
											if #bh.SkillLog > 60 then
												_trm(bh.SkillLog, 1)
											end
										end))
									end
								end
							end
							for _, bn in _ip(bj:GetChildren()) do
								bm(bn)
							end
							bk:GiveTask(bj.ChildAdded:Connect(bm))
							local bn = aQ and aQ:FindFirstChild("PlayerGui")
							if bn then
								local bo = bn:FindFirstChild("HUD")
								if bo then
									bh.LastHudAt = os.clock()
								end
							end
						end
						function aV.BindPlayerChatted(bj)
							if _tf(bj) ~= "Instance" or not bj:IsA("Player") then
								return nil
							end
							local ok, bk = _pc(function()
								return bj.Chatted
							end)
							if not ok or not bk then
								return nil
							end
							return aZ(bk:Connect(function(bm)
								if type(bm) ~= "string" then
									return
								end
								_tin(bh.ChatLog, { time = os.clock(), player = bj.Name, message = bm })
								if #bh.ChatLog > 80 then
									_trm(bh.ChatLog, 1)
								end
							end))
						end
						function aV.SendWebhookTelemetry(bj, bk)
							local bm = aF("APHookWebhookURL", "")
							if type(bm) ~= "string" or not _smt(bm, "^https?://") then
								return _F, "no valid webhook url"
							end
							local bn = os.clock()
							if (bn - bh.WebhookLastSentAt) < 15 then
								return _F, "webhook rate limited"
							end
							bh.WebhookLastSentAt = bn
							local bo = {
								username = "KatalystHub ABA Telemetry",
								embeds = {
									{
										title = _ts(bj or "ABA Status"),
										description = _ts(bk or ""),
										color = 5814783,
										fields = {
											{ name = "Player", value = aQ and aQ.Name or "Unknown", inline = _T },
											{ name = "Parries", value = _ts(aS.ParryCount or 0), inline = _T },
											{ name = "Trades", value = _ts(aS.TradeCount or 0), inline = _T },
											{ name = "Dodges", value = _ts(aT.DodgeCount or 0), inline = _T },
										},
									},
								},
							}
							local bq, br = _pc(function()
								return aJ:JSONEncode(bo)
							end)
							if not bq then
								return _F, "json encode failed"
							end
							return a2.SafeHttpRequest({
								Url = bm,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = br,
							})
						end
						aV.InstallNamecallHook()
						aV.InstallKickMethodHook()
						aV.RegisterVirtualModule("autoparry/Lib/Maid", bc)
						aV.RegisterVirtualModule("autoparry/Lib/UI", { Silent = be, Notify = a1, Library = aC })
						if aQ then
							if aQ.Character then
								aV.BindCharacterSignals(aQ.Character)
							end
							aZ(aQ.CharacterAdded:Connect(function(bj)
								task.defer(function()
									aV.BindCharacterSignals(bj)
								end)
							end))
						end
						for _, bj in _ip(aG:GetPlayers()) do
							aV.BindPlayerChatted(bj)
						end
						aZ(aG.PlayerAdded:Connect(function(bj)
							aV.BindPlayerChatted(bj)
						end))
					end
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					do
						local function bm(ox, oy, oz, sx, sy, sz)
							return { offset = { ox or 0, oy or 0, oz or -3 }, size = { sx or 6.5, sy or 6.5, sz or 6.5 } }
						end
						local function bn(bo, bq, br, bs, bt, bu, bv, bw, bx)
							local by = _ts(bo)
							local bz = {
								AnimId = by,
								name = bq,
								character = br,
								hitIndex = bs,
								category = bx and bx.category or "M1",
								startSec = bt,
								hold = bu,
								action = bv or "Parry",
								hitbox = bw or bm(0, 0, -3.2, 6.5, 6.5, 6.5),
								enabled = _T,
								canParry = bx and bx.canParry ~= _F or _T,
								canTrade = bx and bx.canTrade ~= _F or _T,
								priority = bx and bx.priority or 1,
								repeatCount = bx and bx.repeatCount or nil,
								repeatDelay = bx and bx.repeatDelay or nil,
								repeatTime = bx and bx.repeatTime or nil,
								jumpTime = bx and bx.jumpTime or nil,
								rollDirection = bx and bx.rollDirection or nil,
								travelSpeed = bx and bx.travelSpeed or nil,
							}
							bh[by] = bz
						end
						bn(
							"1730596371",
							"punch_m1",
							"Generic Brawler",
							1,
							0.14,
							0.24,
							"Parry",
							bm(0, 0, -3.0, 6.0, 6.0, 6.0)
						)
						bn(
							"1730606513",
							"punch_m2",
							"Generic Brawler",
							2,
							0.14,
							0.24,
							"Parry",
							bm(0, 0, -3.0, 6.0, 6.0, 6.0)
						)
						bn(
							"1730629532",
							"punch_m3",
							"Generic Brawler",
							3,
							0.16,
							0.25,
							"Parry",
							bm(0, 0, -3.2, 6.5, 6.5, 6.5)
						)
						bn(
							"1461127258",
							"sword_m1",
							"Generic Sword",
							1,
							0.16,
							0.25,
							"Parry",
							bm(0, 0, -3.5, 7.0, 6.5, 7.5)
						)
						bn(
							"1461128166",
							"sword_m2",
							"Generic Sword",
							2,
							0.16,
							0.25,
							"Parry",
							bm(0, 0, -3.5, 7.0, 6.5, 7.5)
						)
						bn(
							"1461136273",
							"sword_m3",
							"Generic Sword",
							3,
							0.17,
							0.26,
							"Parry",
							bm(0, 0, -3.6, 7.5, 6.5, 7.5)
						)
						bn(
							"1461145506",
							"sword_m4",
							"Generic Sword",
							4,
							0.20,
							0.28,
							"Parry",
							bm(0, 0, -4.0, 8.0, 7.0, 8.0)
						)
						bn(
							"7413861926",
							"kara_m1",
							"Kara / Martial",
							1,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -3.2, 6.5, 6.0, 6.5)
						)
						bn(
							"7413904138",
							"kara_m2",
							"Kara / Martial",
							2,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -3.2, 6.5, 6.0, 6.5)
						)
						bn(
							"6765035204",
							"lance_m1",
							"Lancer / Spear",
							1,
							0.17,
							0.25,
							"Parry",
							bm(0, 0, -4.2, 6.5, 6.0, 8.5)
						)
						bn(
							"6765057406",
							"lance_m2",
							"Lancer / Spear",
							2,
							0.18,
							0.26,
							"Parry",
							bm(0, 0, -4.4, 7.0, 6.5, 8.5)
						)
						bn(
							"8442974672",
							"shield_m1",
							"Shield / Mash",
							1,
							0.18,
							0.26,
							"Parry",
							bm(0, 0, -3.4, 7.0, 6.5, 7.0)
						)
						bn(
							"8442976984",
							"shield_m2",
							"Shield / Mash",
							2,
							0.18,
							0.26,
							"Parry",
							bm(0, 0, -3.5, 7.0, 6.5, 7.0)
						)
						bn(
							"8442979908",
							"shield_m3",
							"Shield / Mash",
							3,
							0.20,
							0.28,
							"Parry",
							bm(0, 0, -3.8, 7.5, 7.0, 7.5)
						)
						bn(
							"9941010371",
							"unique_m1",
							"Unique Archetype",
							1,
							0.15,
							0.25,
							"Parry",
							bm(0, 0, -3.3, 6.5, 6.5, 6.8)
						)
						bn(
							"9941073313",
							"unique_m2",
							"Unique Archetype",
							2,
							0.16,
							0.25,
							"Parry",
							bm(0, 0, -3.3, 6.5, 6.5, 6.8)
						)
						bn(
							"9941247556",
							"unique_m3",
							"Unique Archetype",
							3,
							0.18,
							0.27,
							"Parry",
							bm(0, 0, -3.6, 7.0, 6.5, 7.2)
						)
						bn("1470422387", "gun1_m1", "Gunner", 1, 0.13, 0.22, "Parry", bm(0, 0, -4.0, 6.0, 6.0, 8.5))
						bn("1470439852", "gun1_m2", "Gunner", 2, 0.13, 0.22, "Parry", bm(0, 0, -4.0, 6.0, 6.0, 8.5))
						bn("1470447472", "gun1_m3", "Gunner", 3, 0.15, 0.24, "Parry", bm(0, 0, -4.2, 6.5, 6.0, 9.0))
						bn("1470449816", "gun1_m4", "Gunner", 4, 0.18, 0.26, "Parry", bm(0, 0, -4.5, 7.0, 6.5, 9.5))
						bn("1885667765", "kirito_m1", "Kirito", 1, 0.14, 0.24, "Parry", bm(0, 0, -3.6, 7.0, 6.5, 7.5))
						bn("1885679702", "kirito_m2", "Kirito", 2, 0.14, 0.24, "Parry", bm(0, 0, -3.6, 7.0, 6.5, 7.5))
						bn("1885690040", "kirito_m3", "Kirito", 3, 0.15, 0.25, "Parry", bm(0, 0, -3.8, 7.5, 6.5, 7.5))
						bn("1885693880", "kirito_m4", "Kirito", 4, 0.19, 0.28, "Parry", bm(0, 0, -4.0, 8.0, 7.0, 8.0))
						bn("1947173251", "asuna_m1", "Asuna", 1, 0.12, 0.22, "Parry", bm(0, 0, -3.8, 6.5, 6.0, 7.8))
						bn("1947196236", "asuna_m2", "Asuna", 2, 0.12, 0.22, "Parry", bm(0, 0, -3.8, 6.5, 6.0, 7.8))
						bn("1947219719", "asuna_m3", "Asuna", 3, 0.13, 0.23, "Parry", bm(0, 0, -4.0, 6.8, 6.0, 8.0))
						bn("1947230024", "asuna_m4", "Asuna", 4, 0.16, 0.26, "Parry", bm(0, 0, -4.2, 7.5, 6.5, 8.5))
						bn("2653288957", "sanji_m1", "Sanji", 1, 0.14, 0.24, "Parry", bm(0, 0, -3.3, 6.5, 6.5, 6.8))
						bn("2653292053", "sanji_m2", "Sanji", 2, 0.14, 0.24, "Parry", bm(0, 0, -3.3, 6.5, 6.5, 6.8))
						bn("2653295985", "sanji_m3", "Sanji", 3, 0.16, 0.25, "Parry", bm(0, 0, -3.5, 7.0, 6.5, 7.2))
						bn("2653299927", "sanji_m4", "Sanji", 4, 0.19, 0.28, "Parry", bm(0, 0, -3.8, 7.5, 7.0, 7.8))
						bn("3238447426", "enel_m1", "Enel", 1, 0.15, 0.24, "Parry", bm(0, 0, -3.5, 6.8, 6.5, 7.2))
						bn("3238448310", "enel_m2", "Enel", 2, 0.15, 0.24, "Parry", bm(0, 0, -3.5, 6.8, 6.5, 7.2))
						bn("3238449301", "enel_m3", "Enel", 3, 0.17, 0.26, "Parry", bm(0, 0, -3.8, 7.2, 6.5, 7.5))
						bn("3238450309", "enel_m4", "Enel", 4, 0.20, 0.28, "Parry", bm(0, 0, -4.0, 7.8, 7.0, 8.0))
						bn("8319862463", "law_m1", "Law", 1, 0.15, 0.24, "Parry", bm(0, 0, -3.8, 7.0, 6.5, 7.8))
						bn("8320258247", "law_m2", "Law", 2, 0.15, 0.24, "Parry", bm(0, 0, -3.8, 7.0, 6.5, 7.8))
						bn("8321532463", "law_m3", "Law", 3, 0.17, 0.26, "Parry", bm(0, 0, -4.0, 7.5, 6.5, 8.2))
						bn("8321564926", "law_m4", "Law", 4, 0.20, 0.28, "Parry", bm(0, 0, -4.2, 8.0, 7.0, 8.5))
						bn(
							"9068688717",
							"gblack_m1",
							"Goku Black",
							1,
							0.14,
							0.24,
							"Parry",
							bm(0, 0, -3.5, 6.8, 6.5, 7.2)
						)
						bn(
							"9068689970",
							"gblack_m2",
							"Goku Black",
							2,
							0.14,
							0.24,
							"Parry",
							bm(0, 0, -3.5, 6.8, 6.5, 7.2)
						)
						bn(
							"9068691739",
							"gblack_m3",
							"Goku Black",
							3,
							0.16,
							0.26,
							"Parry",
							bm(0, 0, -3.8, 7.2, 6.5, 7.6)
						)
						bn(
							"9068693092",
							"gblack_m4",
							"Goku Black",
							4,
							0.19,
							0.28,
							"Parry",
							bm(0, 0, -4.0, 7.8, 7.0, 8.2)
						)
						bn("10005397081", "broly_m1", "Broly", 1, 0.18, 0.26, "Parry", bm(0, 0, -3.8, 7.5, 7.0, 7.8))
						bn("10005430027", "broly_m2", "Broly", 2, 0.19, 0.27, "Parry", bm(0, 0, -3.8, 7.5, 7.0, 7.8))
						bn("10005462854", "broly_m3", "Broly", 3, 0.20, 0.28, "Parry", bm(0, 0, -4.0, 8.0, 7.2, 8.2))
						bn("10005508646", "broly_m4", "Broly", 4, 0.23, 0.30, "Parry", bm(0, 0, -4.2, 8.5, 7.5, 8.8))
						bn("10598162443", "vegito_m1", "Vegito", 1, 0.14, 0.24, "Parry", bm(0, 0, -3.4, 6.8, 6.5, 7.0))
						bn("10599060714", "vegito_m2", "Vegito", 2, 0.14, 0.24, "Parry", bm(0, 0, -3.4, 6.8, 6.5, 7.0))
						bn("10599110274", "vegito_m3", "Vegito", 3, 0.16, 0.25, "Parry", bm(0, 0, -3.6, 7.2, 6.5, 7.5))
						bn("10599128601", "vegito_m4", "Vegito", 4, 0.19, 0.28, "Parry", bm(0, 0, -3.8, 7.6, 7.0, 7.8))
						bn("14272212914", "gogeta_m1", "Gogeta", 1, 0.14, 0.24, "Parry", bm(0, 0, -3.4, 6.8, 6.5, 7.0))
						bn("14272246471", "gogeta_m2", "Gogeta", 2, 0.14, 0.24, "Parry", bm(0, 0, -3.4, 6.8, 6.5, 7.0))
						bn("14272266117", "gogeta_m3", "Gogeta", 3, 0.16, 0.26, "Parry", bm(0, 0, -3.6, 7.2, 6.5, 7.4))
						bn("14272296104", "gogeta_m4", "Gogeta", 4, 0.19, 0.28, "Parry", bm(0, 0, -3.8, 7.6, 7.0, 8.0))
						bn(
							"14436312737",
							"alucard_m1",
							"Alucard",
							1,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -3.8, 6.8, 6.5, 7.8)
						)
						bn(
							"14437145085",
							"alucard_m2",
							"Alucard",
							2,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -3.8, 6.8, 6.5, 7.8)
						)
						bn(
							"14437148019",
							"alucard_m3",
							"Alucard",
							3,
							0.17,
							0.26,
							"Parry",
							bm(0, 0, -4.0, 7.2, 6.5, 8.2)
						)
						bn(
							"14437150122",
							"alucard_m4",
							"Alucard",
							4,
							0.20,
							0.28,
							"Parry",
							bm(0, 0, -4.2, 7.8, 7.0, 8.5)
						)
						bn(
							"17306010161",
							"sjw_m1",
							"Sung Jin-Woo",
							1,
							0.13,
							0.23,
							"Parry",
							bm(0, 0, -3.5, 6.8, 6.5, 7.2)
						)
						bn(
							"17306012933",
							"sjw_m2",
							"Sung Jin-Woo",
							2,
							0.13,
							0.23,
							"Parry",
							bm(0, 0, -3.5, 6.8, 6.5, 7.2)
						)
						bn(
							"17306015782",
							"sjw_m3",
							"Sung Jin-Woo",
							3,
							0.15,
							0.25,
							"Parry",
							bm(0, 0, -3.7, 7.2, 6.5, 7.6)
						)
						bn(
							"17306019069",
							"sjw_m4",
							"Sung Jin-Woo",
							4,
							0.18,
							0.27,
							"Parry",
							bm(0, 0, -4.0, 7.8, 7.0, 8.0)
						)
						bn(
							"17423591514",
							"tatsu_m1",
							"Tatsumaki",
							1,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -4.0, 7.0, 6.5, 8.2)
						)
						bn(
							"17423592816",
							"tatsu_m2",
							"Tatsumaki",
							2,
							0.15,
							0.24,
							"Parry",
							bm(0, 0, -4.0, 7.0, 6.5, 8.2)
						)
						bn(
							"17423594220",
							"tatsu_m3",
							"Tatsumaki",
							3,
							0.17,
							0.26,
							"Parry",
							bm(0, 0, -4.2, 7.5, 6.5, 8.6)
						)
						bn(
							"17442363923",
							"tatsu_m4",
							"Tatsumaki",
							4,
							0.20,
							0.28,
							"Parry",
							bm(0, 0, -4.5, 8.0, 7.0, 9.0)
						)
						bn("11322093465", "guts_m1", "Guts", 1, 0.20, 0.28, "Parry", bm(0, 0, -4.2, 8.0, 7.0, 8.8))
						bn("93912665739148", "maka_m1", "Maka", 1, 0.17, 0.26, "Parry", bm(0, 0, -4.0, 7.8, 7.0, 8.4))
						bn(
							"71830104436314",
							"killerb_m3",
							"Killer Bee",
							3,
							0.16,
							0.26,
							"Parry",
							bm(0, 0, -3.8, 7.5, 6.8, 7.8)
						)
						bn(
							"75267484294449",
							"killerb_m4",
							"Killer Bee",
							4,
							0.19,
							0.28,
							"Parry",
							bm(0, 0, -4.0, 8.0, 7.0, 8.2)
						)
						bn("84395905295585", "guts_m4", "Guts", 4, 0.24, 0.32, "Parry", bm(0, 0, -4.6, 8.5, 7.5, 9.2))
						bn("99546053454432", "maka_m4", "Maka", 4, 0.21, 0.29, "Parry", bm(0, 0, -4.4, 8.2, 7.2, 8.8))
						if type(aB.DEFAULT_M1_TIMINGS) == "table" then
							for bo, bq in _pr(aB.DEFAULT_M1_TIMINGS) do
								local br = _ts(bo)
								if not bh[br] and type(bq) == "table" then
									bn(
										br,
										_ts(bq.name or bq.Name or br),
										_ts(bq.character or "ABA Roster"),
										bq.hitIndex or 1,
										_tn(bq.startSec or bq.StartSec or bq.when) or 0.16,
										_tn(bq.hold or bq.Hold) or 0.25,
										bq.action or bq.Action or "Parry",
										bq.hitbox or bq.Hitbox
									)
								end
							end
						end
						local function bo(bq, br)
							bj[bq] = {
								Name = bq,
								_type = br._type or "effect",
								startSec = br.when or br.startSec or 0.12,
								hold = br.hold or 0.30,
								range = br.range or 32,
								action = br.action or "NormalParry",
								travelSpeed = br.travelSpeed,
								repeatCount = br.repeatCount,
								repeatDelay = br.repeatDelay,
								repeatTime = br.repeatTime,
								jumpTime = br.jumpTime,
								rollDirection = br.rollDirection,
								unblockable = br.unblockable == _T,
								hitbox = br.hitbox or bm(0, 0, -4, 9, 8, 9),
								enabled = _T,
							}
						end
						local function bq(br, bs)
							bi[br] = {
								Name = br,
								character = bs.character or "Roster",
								_type = bs._type or "skill",
								startSec = bs.when or bs.startSec or 0.22,
								hold = bs.hold or 0.32,
								range = bs.range or 28,
								action = bs.action or "NormalParry",
								repeatCount = bs.repeatCount,
								repeatDelay = bs.repeatDelay,
								repeatTime = bs.repeatTime,
								jumpTime = bs.jumpTime,
								rollDirection = bs.rollDirection,
								unblockable = bs.unblockable == _T,
								hitbox = bs.hitbox or bm(0, 0, -4, 9, 8, 10),
								enabled = _T,
							}
						end
						bq(
							"7:3 Combo",
							{ character = "Nanami", when = 0.16, hold = 0.30, range = 20, action = "Parry" }
						)
						bq(
							"Complete Swap",
							{ character = "Aizen", when = 0.20, hold = 0.30, range = 24, action = "NormalParry" }
						)
						bq(
							"True Power",
							{ character = "Aizen", when = 0.25, hold = 0.35, range = 30, action = "NormalParry" }
						)
						bq(
							"Kurohitsugi",
							{
								character = "Aizen",
								when = 0.45,
								hold = 0.40,
								range = 38,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Danku",
							{ character = "Aizen", when = 0.18, hold = 0.28, range = 22, action = "NormalParry" }
						)
						bq(
							"Raikoho",
							{ character = "Aizen", when = 0.22, hold = 0.32, range = 45, action = "NormalParry" }
						)
						bq(
							"Starburst Stream",
							{
								character = "Kirito",
								when = 0.14,
								hold = 0.22,
								range = 22,
								action = "RepeatParry",
								repeatCount = 6,
								repeatDelay = 0.16,
							}
						)
						bq(
							"Flashing Penetrator",
							{ character = "Asuna", when = 0.16, hold = 0.28, range = 35, action = "NormalParry" }
						)
						bq(
							"Blue",
							{
								character = "Gojo",
								when = 0.28,
								hold = 0.35,
								range = 40,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq("Red", { character = "Gojo", when = 0.24, hold = 0.32, range = 55, action = "NormalParry" })
						bq(
							"Hollow Purple",
							{
								character = "Gojo",
								when = 0.55,
								hold = 0.40,
								range = 70,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Left",
							}
						)
						bq(
							"Tsunami",
							{
								character = "Gaara",
								when = 0.32,
								hold = 0.35,
								range = 50,
								action = "JumpRepeat",
								jumpTime = 0.15,
								repeatCount = 3,
								repeatDelay = 0.22,
							}
						)
						bq(
							"Sand Coffin",
							{
								character = "Gaara",
								when = 0.26,
								hold = 0.30,
								range = 34,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Blade Slash",
							{
								character = "Raiden",
								when = 0.14,
								hold = 0.28,
								range = 32,
								action = "RepeatParry",
								repeatCount = 3,
								repeatDelay = 0.14,
							}
						)
						bq(
							"Time Alter",
							{ character = "Kiritsugu", when = 0.14, hold = 0.26, range = 24, action = "Roll", rollDirection = "Away" }
						)
						bq(
							"AP Shot",
							{ character = "Bakugo", when = 0.18, hold = 0.26, range = 55, action = "NormalParry" }
						)
						bq(
							"Howitzer Impact",
							{
								character = "Bakugo",
								when = 0.30,
								hold = 0.34,
								range = 36,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Black Hunt",
							{
								character = "Sung Jin-Woo",
								when = 0.16,
								hold = 0.28,
								range = 28,
								action = "RepeatParry",
								repeatCount = 3,
								repeatDelay = 0.18,
							}
						)
						bq(
							"Spirit Bomb",
							{
								character = "Goku",
								when = 0.48,
								hold = 0.35,
								range = 65,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Final Kamehameha",
							{ character = "Vegito", when = 0.35, hold = 0.45, range = 75, action = "NormalParry" }
						)
						bq(
							"Stardust Breaker",
							{
								character = "Gogeta",
								when = 0.26,
								hold = 0.34,
								range = 42,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"El Thor",
							{
								character = "Enel",
								when = 0.34,
								hold = 0.32,
								range = 40,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Room",
							{ character = "Law", when = 0.22, hold = 0.28, range = 38, action = "Roll", rollDirection = "Away" }
						)
						bq(
							"Tact",
							{
								character = "Law",
								when = 0.25,
								hold = 0.30,
								range = 34,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Left",
							}
						)
						bq(
							"Dragon Slayer",
							{
								character = "Guts",
								when = 0.24,
								hold = 0.32,
								range = 28,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bq(
							"Lariat",
							{ character = "Killer Bee", when = 0.18, hold = 0.28, range = 35, action = "NormalParry" }
						)
						bq(
							"Witch Hunt",
							{ character = "Maka", when = 0.24, hold = 0.32, range = 34, action = "NormalParry" }
						)
						bq(
							"Meteor",
							{
								character = "Tatsumaki",
								when = 0.38,
								hold = 0.35,
								range = 60,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bo(
							"BladeProjectile",
							{ _type = "projectile", when = 0.05, hold = 0.26, range = 45, travelSpeed = 110, action = "NormalParry" }
						)
						bo(
							"RaidenSlash",
							{
								_type = "effect",
								when = 0.08,
								hold = 0.28,
								range = 32,
								action = "RepeatParry",
								repeatCount = 2,
								repeatDelay = 0.14,
							}
						)
						bo(
							"Kamehameha",
							{ _type = "effect", when = 0.12, hold = 0.45, range = 60, action = "NormalParry" }
						)
						bo(
							"KiBlast",
							{ _type = "projectile", when = 0.04, hold = 0.24, range = 45, travelSpeed = 95, action = "NormalParry" }
						)
						bo(
							"Fireball",
							{ _type = "projectile", when = 0.04, hold = 0.25, range = 45, travelSpeed = 85, action = "NormalParry" }
						)
						bo(
							"LightningBolt",
							{
								_type = "effect",
								when = 0.10,
								hold = 0.26,
								range = 30,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bo(
							"Ball",
							{
								_type = "projectile",
								when = 0.06,
								hold = 0.26,
								range = 35,
								travelSpeed = 70,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bo(
							"ExplosiveTagTrap",
							{
								_type = "effect",
								when = 0.04,
								hold = 0.22,
								range = 22,
								action = "Roll",
								unblockable = _T,
								rollDirection = "Away",
							}
						)
						bo(
							"LavaPool",
							{ _type = "effect", when = 0.05, hold = 0.22, range = 24, action = "JumpDash", unblockable = _T }
						)
						bo(
							"SandWave",
							{
								_type = "projectile",
								when = 0.08,
								hold = 0.30,
								range = 48,
								travelSpeed = 75,
								action = "JumpRepeat",
								jumpTime = 0.10,
								repeatCount = 2,
								repeatDelay = 0.18,
							}
						)
						bo(
							"SlashWave",
							{ _type = "projectile", when = 0.05, hold = 0.25, range = 45, travelSpeed = 100, action = "NormalParry" }
						)
						bo(
							"NoteProjectile",
							{ _type = "projectile", when = 0.04, hold = 0.24, range = 42, travelSpeed = 88, action = "NormalParry" }
						)
						bo(
							"IronNeedle",
							{ _type = "projectile", when = 0.04, hold = 0.22, range = 40, travelSpeed = 105, action = "NormalParry" }
						)
						local br = "ap_config"
						local bs = {}
						local bt = {}
						local bu = {}
						local function bv(hb)
							if type(hb) ~= "table" then
								return nil
							end
							local bw = hb.offset or hb.Offset
							local bx = hb.size or hb.Size
							local ox, oy, oz = 0, 0, -3
							local sx, sy, sz = 6, 6, 6
							if _tf(bw) == "Vector3" then
								ox, oy, oz = bw.X, bw.Y, bw.Z
							elseif type(bw) == "table" then
								ox = _tn(bw[1] or bw.X or 0) or 0
								oy = _tn(bw[2] or bw.Y or 0) or 0
								oz = _tn(bw[3] or bw.Z or -3) or -3
							end
							if _tf(bx) == "Vector3" then
								sx, sy, sz = bx.X, bx.Y, bx.Z
							elseif type(bx) == "table" then
								sx = _tn(bx[1] or bx.X or 6) or 6
								sy = _tn(bx[2] or bx.Y or 6) or 6
								sz = _tn(bx[3] or bx.Z or 6) or 6
							end
							return { offset = { ox, oy, oz }, size = { sx, sy, sz } }
						end
						function bk.NormalizeEntry(bw, bx)
							if type(bx) ~= "table" then
								return nil
							end
							local by = _ts(bw)
							local bz = bx.IsEffect == _T or bx._type == "effect" or bx._type == "projectile"
							local bA = {
								enabled = bx.enabled ~= _F and bx.Enabled ~= _F,
								startSec = _tn(bx.startSec or bx.StartSec or bx.when) or 0.16,
								hold = _tn(bx.hold or bx.Hold) or 0.25,
								action = _ts(bx.action or bx.Action or "Parry"),
								name = _ts(bx.name or bx.Name or bx.ResolvedName or by),
								character = bx.character,
								range = _tn(bx.range or bx.Range),
								travelSpeed = _tn(bx.travelSpeed or bx.TravelSpeed),
								repeatCount = _tn(bx.repeatCount or bx.RepeatCount),
								repeatDelay = _tn(bx.repeatDelay or bx.RepeatDelay),
								rollDirection = bx.rollDirection or bx.RollDirection,
								jumpTime = _tn(bx.jumpTime or bx.JumpTime),
								repeatTime = _tn(bx.repeatTime or bx.RepeatTime),
								unblockable = bx.unblockable == _T,
								IsEffect = bz,
								_type = bx._type or (bz and "effect" or "anim"),
								hitbox = bv(bx.hitbox or bx.Hitbox),
							}
							return bA
						end
						function bk.ResetToBuiltin()
							table.clear(bs)
							table.clear(bt)
							table.clear(bu)
							for k, v in _pr(bh) do
								bs[k] = bk.NormalizeEntry(k, v)
							end
							for k, v in _pr(bj) do
								bt[k] = bk.NormalizeEntry(k, v)
							end
							for k, v in _pr(bi) do
								bu[k] = bk.NormalizeEntry(k, v)
							end
						end
						function bk.LoadConfigFromDisk()
							ba()
							bk.ResetToBuiltin()
							local bw = a2.SafeReadFile(a8)
							if not bw then
								bk.SaveConfigToDisk()
								return bs
							end
							local ok, bx = _pc(function()
								return aJ:JSONDecode(bw)
							end)
							if ok and type(bx) == "table" then
								for k, v in _pr(bx) do
									local by = bk.NormalizeEntry(k, v)
									if by then
										if by.IsEffect then
											bt[_ts(k)] = by
										else
											bs[_ts(k)] = by
										end
									end
								end
							end
							return bs
						end
						function bk.SaveConfigToDisk()
							ba()
							local bw = {}
							for k, v in _pr(bs) do
								bw[_ts(k)] = v
							end
							for k, v in _pr(bt) do
								bw[_ts(k)] = v
							end
							local ok, bx = _pc(function()
								return aJ:JSONEncode(bw)
							end)
							if ok and type(bx) == "string" then
								return a2.SafeWriteFile(a8, bx)
							end
							return _F
						end
						function bk.GetSetPath(bw)
							return a5 .. "/" .. _ts(bw) .. ".json"
						end
						function bk.ListTimingSets()
							ba()
							local bw = a2.SafeListFiles(a5)
							local bx = { "ap_config" }
							for _, by in _ip(bw) do
								local bz = _ts(by):match("([^/\\]+)%.json$")
								if bz and bz ~= "ap_config" then
									_tin(bx, bz)
								end
							end
							return bx
						end
						function bk.LoadSet(bw)
							if not bw or bw == "ap_config" then
								br = "ap_config"
								return bk.LoadConfigFromDisk()
							end
							local bx = bk.GetSetPath(bw)
							local by = a2.SafeReadFile(bx)
							if not by then
								return nil
							end
							local ok, bz = _pc(function()
								return aJ:JSONDecode(by)
							end)
							if ok and type(bz) == "table" then
								br = bw
								bk.ResetToBuiltin()
								for k, v in _pr(bz) do
									local bA = bk.NormalizeEntry(k, v)
									if bA then
										if bA.IsEffect then
											bt[_ts(k)] = bA
										else
											bs[_ts(k)] = bA
										end
									end
								end
								return bs
							end
							return nil
						end
						function bk.SaveSet(bw)
							ba()
							local bx = bk.GetSetPath(bw)
							local by = {}
							for k, v in _pr(bs) do
								by[_ts(k)] = v
							end
							for k, v in _pr(bt) do
								by[_ts(k)] = v
							end
							local ok, bz = _pc(function()
								return aJ:JSONEncode(by)
							end)
							if ok and type(bz) == "string" then
								return a2.SafeWriteFile(bx, bz)
							end
							return _F
						end
						function bk.MergeTimings(bw)
							if type(bw) ~= "table" then
								return 0
							end
							local bx = 0
							for k, by in _pr(bw) do
								local bz = bk.NormalizeEntry(k, by)
								if bz then
									if bz.IsEffect then
										bt[_ts(k)] = bz
									else
										bs[_ts(k)] = bz
									end
									bx += 1
								end
							end
							if br == "ap_config" then
								bk.SaveConfigToDisk()
							else
								bk.SaveSet(br)
							end
							return bx
						end
						function bk.RemoveTiming(bw)
							local bx = _ts(bw)
							local by = bs[bx] ~= nil or bt[bx] ~= nil
							bs[bx] = nil
							bt[bx] = nil
							if by then
								bk.SaveConfigToDisk()
							end
							return by
						end
						function bk.GetTiming(bw)
							return bs[_ts(bw)]
						end
						function bk.GetEffectTiming(bw)
							local bx = bt[_ts(bw)]
							if bx then
								return bx
							end
							local by = _slw(_ts(bw))
							for bz, bA in _pr(bt) do
								if _sfi(by, _slw(bz), 1, _T) then
									return bA
								end
							end
							return nil
						end
						function bk.GetSkillTiming(bw)
							local bx = bu[_ts(bw)]
							if bx then
								return bx
							end
							local by = _slw(_ts(bw))
							for bz, bA in _pr(bu) do
								if _sfi(by, _slw(bz), 1, _T) then
									return bA
								end
							end
							return nil
						end
						function bk.GetAllTimings()
							return bs
						end
						function bk.GetAllEffects()
							return bt
						end
						function bk.GetAllSkills()
							return bu
						end
						function bk.GetTimingCount()
							local n = 0
							for _ in _pr(bs) do
								n += 1
							end
							for _ in _pr(bt) do
								n += 1
							end
							return n
						end
						function bk.GetActiveSetName()
							return br
						end
						bk.LoadConfigFromDisk()
					end
					aU.BuiltinM1Timings = bh
					aU.BuiltinSkillTimings = bi
					aU.BuiltinEffectTimings = bj
					aU.TimingDB = bk
					aV.RegisterVirtualModule("autoparry/timings/init", bh)
					local bm = {}
					do
						local bn = 10
						local bo = {}
						local bq = 60
						local function br()
							local ok, bs = _pc(function()
								local bt = aN and aN:FindFirstChild("Network")
								local bu = bt and bt:FindFirstChild("ServerStatsItem")
								local bv = bu and bu:FindFirstChild("Data Ping")
								if bv and type(bv.GetValue) == "function" then
									return bv:GetValue()
								end
								return nil
							end)
							if ok and type(bs) == "number" and bs > 0 and bs < 2500 then
								return bs
							end
							if aQ then
								local bt, bu = _pc(function()
									return aQ:GetNetworkPing() * 2000
								end)
								if bt and type(bu) == "number" and bu > 0 and bu < 2500 then
									return bu
								end
							end
							return bq
						end
						function bm.Update()
							local bs = br()
							_tin(bo, bs)
							if #bo > bn then
								_trm(bo, 1)
							end
							local bt = 0
							for _, s in _ip(bo) do
								bt += s
							end
							bq = #bo > 0 and (bt / #bo) or bs
							return bq
						end
						function bm.GetPingMs()
							if #bo == 0 then
								return bm.Update()
							end
							return bq
						end
						function bm.CompensateMelee(bs)
							if aF("PingCompEnabled", _T) == _F then
								return _mx(_tn(bs) or 0.05, 0.05)
							end
							local bt = bm.GetPingMs()
							local bu = _tn(aF("PingOffsetMs", 0)) or 0
							local bv = ((bt + bu) / 1000) * 0.5 * 0.5
							return _mx((_tn(bs) or 0.16) - bv, 0.05)
						end
						function bm.CompensateProjectile(bs, bt, bu)
							local s = _tn(bs) or 0.04
							local d = _tn(bt) or 0
							local bv = _mx(_tn(bu) or 80, 1)
							if aF("PingCompEnabled", _T) == _F then
								return _mx(s + (d / bv), 0.05)
							end
							local bw = bm.GetPingMs()
							local bx = _tn(aF("PingOffsetMs", 0)) or 0
							local by = ((bw + bx) / 1000) * 0.5 * 0.5
							return _mx(s + (d / bv) - by, 0.05)
						end
					end
					local bn = {}
					do
						local bo = "All"
						function bn.SetChosenPlayer(bq)
							bo = (bq and bq ~= "" and bq ~= "None") and _ts(bq) or "All"
							be.Log("TargetFilter", "Chosen player:", bo)
						end
						function bn.GetChosenPlayer()
							local bq = aF("TargetChosenPlayer", nil)
							if type(bq) == "string" and bq ~= "" and bq ~= "None" then
								return bq
							end
							return bo
						end
						function bn.IsPlayerModel(bq)
							if _tf(bq) ~= "Instance" then
								return _F
							end
							return aG:GetPlayerFromCharacter(bq) ~= nil
						end
						function bn.IsEntityValid(bq, br)
							if _tf(bq) ~= "Instance" or not bq:IsA("Model") or not bq.Parent then
								return _F
							end
							local bs = aQ and aQ.Character
							if not bs or bq == bs then
								return _F
							end
							local bt = bs:FindFirstChild("HumanoidRootPart")
							local bu = bq:FindFirstChild("HumanoidRootPart")
							local bv = bq:FindFirstChildOfClass("Humanoid")
							if not bt or not bu or not bv or bv.Health <= 0 then
								return _F
							end
							local bw = (bu.Position - bt.Position).Magnitude
							if bw > (br or 400) then
								return _F
							end
							return _T, bw, bu, bt
						end
						function bn.IsLookingAtUs(bq, br, bs)
							if not bq or not br then
								return _T
							end
							local bt = br.Position - bq.Position
							if bt.Magnitude < 0.05 then
								return _T
							end
							local bu = bq.CFrame.LookVector:Dot(bt.Unit)
							return bu >= (bs or 0.35)
						end
						function bn.IsLookingAtTarget(bq, br, bs)
							if not br or not bq then
								return _T
							end
							local bt = br.Position - bq.Position
							if bt.Magnitude < 0.05 then
								return _T
							end
							local bu = bq.CFrame.LookVector:Dot(bt.Unit)
							return bu >= (bs or 0.25)
						end
						function bn.ShouldTarget(bq, br)
							local bs, bt, bu, bv = bn.IsEntityValid(bq, br or 400)
							if not bs then
								return _F
							end
							local bw = aG:GetPlayerFromCharacter(bq)
							local bx = bw ~= nil
							if bx and aF("IgnorePlayers", _F) then
								return _F
							end
							if (not bx) and aF("IgnoreMobs", _F) then
								return _F
							end
							if bx and aF("LockTeamCheck", _F) and aQ and aQ.Team and bw.Team == aQ.Team then
								return _F
							end
							local by = bn.GetChosenPlayer()
							if by ~= "All" then
								if bx then
									if bw.Name ~= by then
										return _F
									end
								elseif bq.Name ~= by then
									return _F
								end
							end
							if aF("APCheckLookingAtUs", _F) and not bn.IsLookingAtUs(bu, bv, 0.35) then
								return _F
							end
							if aF("APCheckLookingAtTarget", _F) and not bn.IsLookingAtTarget(bv, bu, 0.25) then
								return _F
							end
							return _T, bt, bu, bv
						end
						function bn.GetPlayerList()
							local bq = { "All" }
							for _, br in _ip(aG:GetPlayers()) do
								if br ~= aQ then
									_tin(bq, br.Name)
								end
							end
							table.sort(bq, function(a, b)
								if a == "All" then
									return _T
								end
								if b == "All" then
									return _F
								end
								return a < b
							end)
							return bq
						end
					end
					aU.PingComp = bm
					aU.TargetFilter = bn
					aV.RegisterVirtualModule("autoparry/Features/Combat/PingCompensation", bm)
					aV.RegisterVirtualModule("autoparry/Features/Combat/TargetFilter", bn)
					local bo = {}
					local bq = {}
					local br = {}
					local bs = {}
					local bt = {}
					local bu = {}
					local bv = {}
					do
						local bw = {}
						local bx = {}
						local by = _F
						local function bz(bA, bB)
							if _tf(bA) == "Vector3" then
								return bA
							end
							if type(bA) == "table" then
								return _vn(
									_tn(bA[1] or bA.X or bA.x) or bB.X,
									_tn(bA[2] or bA.Y or bA.y) or bB.Y,
									_tn(bA[3] or bA.Z or bA.z) or bB.Z
								)
							end
							return bB
						end
						function bo.ResolveForAnim(bA, bB)
							local bC = _ts(bA)
							if type(bv.GetEntries) == "function" then
								for _, bD in _ip(bv.GetEntries()) do
									if _ts(bD.AnimId) == bC and type(bD.Hitbox) == "table" then
										return bD.Hitbox
									end
								end
							end
							if type(bu.GetHitboxes) == "function" then
								local bD = bu.GetHitboxes()[bC]
								if bD and bD.Enabled ~= _F then
									return {
										offset = { bD.Offset.X, bD.Offset.Y, bD.Offset.Z },
										size = { bD.Size.X, bD.Size.Y, bD.Size.Z },
									}
								end
							end
							if bB and type(bB.hitbox) == "table" then
								return bB.hitbox
							end
							local bD = bh[bC]
							if bD and type(bD.hitbox) == "table" then
								return bD.hitbox
							end
							return { offset = { 0, 0, -3.2 }, size = { 6.5, 6.5, 6.5 } }
						end
						function bo.CheckBoundsInBox(bA, bB, bC)
							if _tf(bA) ~= "Instance" or _tf(bC) ~= "Instance" then
								return _F
							end
							local bD = bz(bB and bB.offset, _vn(0, 0, -3.2))
							local bE = bz(bB and bB.size, _vn(6.5, 6.5, 6.5))
							local bF = bA.CFrame * _cf(bD)
							local bG = OverlapParams.new()
							bG.FilterType = Enum.RaycastFilterType.Include
							bG.FilterDescendantsInstances = { bC }
							bG.MaxParts = 8
							local ok, bH = _pc(function()
								return aM:GetPartBoundsInBox(bF, bE, bG)
							end)
							if ok and type(bH) == "table" and #bH > 0 then
								return _T
							end
							local bI = bC:FindFirstChild("HumanoidRootPart")
							if bI then
								local bJ = bF:PointToObjectSpace(bI.Position)
								local bK = bE * 0.5 + _vn(1.2, 1.5, 1.2)
								return _ma(bJ.X) <= bK.X and _ma(bJ.Y) <= bK.Y and _ma(bJ.Z) <= bK.Z
							end
							return _F
						end
						local function bA(bB, bC, bD)
							local bE = bw[bB]
							if bE and bE.Parent then
								bE.Color = bC
								bE.Transparency = bD
								return bE
							end
							local bF = _iw("Part")
							bF.Name = "KatalystHub_HitboxVis"
							bF.Anchored = _T
							bF.CanCollide = _F
							bF.CanQuery = _F
							bF.CanTouch = _F
							bF.CastShadow = _F
							bF.Material = Enum.Material.ForceField
							bF.Color = bC
							bF.Transparency = bD
							bF.Size = _vn(6.5, 6.5, 6.5)
							bF.Parent = aM
							bw[bB] = bF
							return bF
						end
						function bq.ClearAll()
							for bB, bC in _pr(bw) do
								if bC and bC.Parent then
									_pc(function()
										bC:Destroy()
									end)
								end
								bw[bB] = nil
							end
						end
						function bq.SetEnabled(bB)
							local bC = bB == _T
							if bC == by then
								return
							end
							by = bC
							if not bC then
								bq.ClearAll()
								be.Log("HitboxVisualizer", "Disabled")
							else
								be.Log("HitboxVisualizer", "Enabled")
							end
						end
						function bq.Step()
							local bB = aF("HitboxVisualizerEnabled", _F) == _T
							if bB ~= by then
								bq.SetEnabled(bB)
							end
							if not by then
								return
							end
							local bC = aF("ShowEnemyHitboxes", _T) == _T
							local bD = aF("ShowPlayerHitboxes", _F) == _T
							local bE = _mc(_tn(aF("HitboxTransparency", 0.55)) or 0.55, 0, 1)
							local bF = aF("EnemyHitboxColor", _cr(255, 65, 65))
							local bG = aF("PlayerHitboxColor", _cr(70, 185, 255))
							if _tf(bF) ~= "Color3" then
								bF = _cr(255, 65, 65)
							end
							if _tf(bG) ~= "Color3" then
								bG = _cr(70, 185, 255)
							end
							local bH = aQ and aQ.Character
							local bI = {}
							if bD and bH then
								local bJ = bH:FindFirstChild("HumanoidRootPart")
								if bJ then
									bI[bH] = _T
									local bK = bA(bH, bG, bE)
									local hb = {
										offset = { 0, 0, -3.2 },
										size = {
											_tn(aF("HitboxSizeX", 6.5)) or 6.5,
											_tn(aF("HitboxSizeY", 6.5)) or 6.5,
											_tn(aF("HitboxSizeZ", 6.5)) or 6.5,
										},
									}
									local bL = bz(hb.offset, _vn(0, 0, -3.2))
									local sz = bz(hb.size, _vn(6.5, 6.5, 6.5))
									bK.Size = sz
									bK.CFrame = bJ.CFrame * _cf(bL)
								end
							end
							if bC then
								local bJ = aM:FindFirstChild("Live")
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if bK:IsA("Model") and bK ~= bH then
											local bL, bM, bN = bn.IsEntityValid(bK, _tn(aF("AutoParryRange", 35)) or 35)
											if bL and bN then
												bI[bK] = _T
												local bO = nil
												local bP = bK:FindFirstChildOfClass("Humanoid")
												local bQ = bP and bP:FindFirstChildOfClass("Animator")
												if bQ then
													for _, bR in _ip(bQ:GetPlayingAnimationTracks()) do
														local bS = bR.Animation
															and _ts(bR.Animation.AnimationId):match("%d+")
														if bS then
															local bT = bk.GetTiming(bS)
															if bT then
																bO = bo.ResolveForAnim(bS, bT)
																break
															end
														end
													end
												end
												local bR = bA(bK, bF, bE)
												local bS = bz(bO and bO.offset, _vn(0, 0, -3.2))
												local sz = bz(bO and bO.size, _vn(6.5, 6.5, 6.5))
												bR.Size = sz
												bR.CFrame = bN.CFrame * _cf(bS)
											end
										end
									end
								end
							end
							for bJ, bK in _pr(bw) do
								if not bI[bJ] or not bJ.Parent then
									if bK and bK.Parent then
										_pc(function()
											bK:Destroy()
										end)
									end
									bw[bJ] = nil
								end
							end
						end
						function bq.Cleanup()
							bq.SetEnabled(_F)
							bq.ClearAll()
							for _, bB in _ip(bx) do
								_pc(function()
									bB:Disconnect()
								end)
							end
							table.clear(bx)
						end
					end
					do
						local bw = _F
						local bx = 0
						local by = 0
						local bz = 0
						local bA = 0
						local bB =
							{ Parry = Enum.KeyCode.F, Block = Enum.KeyCode.F, Roll = Enum.KeyCode.Q, Dash = Enum.KeyCode.Q }
						function bs.SetKeybind(bC, bD)
							if _tf(bD) == "EnumItem" and bD.EnumType == Enum.KeyCode then
								bB[bC] = bD
							end
						end
						function bs.GetInputMode()
							local bC = aF("AutoParryInput", "Game Inputs")
							if bC == "Key Presses" then
								return "Key Presses"
							end
							return "Game Inputs"
						end
						local function bC(bD, bE)
							_pc(function()
								aL:SendKeyEvent(bE == _T, bD, _F, game)
							end)
						end
						function bs.SetBlocking(bD)
							aV.State.AutoParryHoldLock = bD == _T
							local bE = bs.GetInputMode()
							if bE == "Key Presses" then
								bC(bB.Block, bD == _T)
							else
								aW.SendBlock(bD == _T)
							end
							aV.State.ActiveBlockState = bD == _T
						end
						function bs.TriggerM1()
							local bD = bs.GetInputMode()
							if bD == "Key Presses" then
								_pc(function()
									aL:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
									_tkw(0.03)
									aL:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
								end)
							else
								aW.SendM1()
							end
						end
						function bs.ResolveRollVector(bD)
							local bE = aQ and aQ.Character
							local bF = bE and bE:FindFirstChild("HumanoidRootPart")
							local bG = aM.CurrentCamera
							local bH = (bF and bF.CFrame) or (bG and bG.CFrame) or _cf()
							local bI = _ts(bD or aF("RollDirection", "Away"))
							if bI == "WASD" or bI == "Auto" then
								local bJ = _V3.zero
								if aK:IsKeyDown(Enum.KeyCode.W) then
									bJ += bH.LookVector
								end
								if aK:IsKeyDown(Enum.KeyCode.S) then
									bJ -= bH.LookVector
								end
								if aK:IsKeyDown(Enum.KeyCode.A) then
									bJ -= bH.RightVector
								end
								if aK:IsKeyDown(Enum.KeyCode.D) then
									bJ += bH.RightVector
								end
								if bJ.Magnitude > 0.05 then
									return _vn(bJ.X, 0, bJ.Z).Unit
								end
								bI = "Away"
							end
							if bI == "Towards" or bI == "Forward" then
								return _vn(bH.LookVector.X, 0, bH.LookVector.Z).Unit
							elseif bI == "Left" then
								return _vn(-bH.RightVector.X, 0, -bH.RightVector.Z).Unit
							elseif bI == "Right" then
								return _vn(bH.RightVector.X, 0, bH.RightVector.Z).Unit
							elseif bI == "Random" then
								local bJ = { bH.RightVector, -bH.RightVector, -bH.LookVector }
								local bK = bJ[math.random(1, #bJ)]
								return _vn(bK.X, 0, bK.Z).Unit
							end
							return _vn(-bH.LookVector.X, 0, -bH.LookVector.Z).Unit
						end
						function bs.PerformRoll(bD)
							local bE = os.clock()
							if (bE - bz) < 0.5 then
								return _F
							end
							bz = bE
							local bF = bs.GetInputMode()
							if bF == "Key Presses" then
								bC(bB.Roll, _T)
								_tkd(0.06, function()
									bC(bB.Roll, _F)
								end)
							else
								local bG = bs.ResolveRollVector(bD)
								aW.SendDodge(bG)
							end
							aT.DodgeCount = (aT.DodgeCount or 0) + 1
							return _T
						end
						function bs.PerformJump()
							local bD = aQ and aQ.Character
							local bE = bD and bD:FindFirstChildOfClass("Humanoid")
							if bE and bE.Health > 0 then
								bE.Jump = _T
								return _T
							end
							return _F
						end
						function bs.ApplyLockOn(bD)
							if not aF("APLockOn", _F) or _tf(bD) ~= "Instance" then
								return
							end
							local bE = aQ and aQ.Character
							local bF = bE and bE:FindFirstChild("HumanoidRootPart")
							local bG = bD:FindFirstChild("HumanoidRootPart")
							if not bF or not bG then
								return
							end
							local bH = aF("APLockMode", "Character")
							local bI = _vn(bG.Position.X, bF.Position.Y, bG.Position.Z)
							if bH == "Character" or bH == "Both" then
								bF.CFrame = _CF.lookAt(bF.Position, bI)
							end
							if (bH == "Camera" or bH == "Both") and aM.CurrentCamera then
								local bJ = aM.CurrentCamera.CFrame.Position
								aM.CurrentCamera.CFrame = _CF.lookAt(bJ, bG.Position)
							end
						end
						function bs.Execute(bD, bE, bF)
							local bG = _ts((bD and (bD.action or bD.Action)) or "Parry")
							local bH = _mc(_tn((bD and (bD.hold or bD.Hold)) or 0.25) or 0.25, 0.05, 1.5)
							local bI = _mc(
								_tn((bD and (bD.repeatCount or bD.RepeatCount)) or aF("RepeatParryCount", 2)) or 2,
								1,
								10
							)
							local bJ = _mc(
								_tn((bD and (bD.repeatDelay or bD.RepeatDelay)) or aF("RepeatParryDelay", 0.16)) or 0.16,
								0.04,
								1.0
							)
							local bK = _tn(bD and (bD.jumpTime or bD.JumpTime)) or 0.12
							if aF("HoldBlock", _F) then
								bH = _mx(bH, 0.42)
							end
							bA += 1
							local bL = bA
							bx = os.clock()
							aS.LastParryAt = bx
							aS.ParryCount = (aS.ParryCount or 0) + 1
							bs.ApplyLockOn(bE)
							if bG == "Roll" then
								bs.PerformRoll(bD and bD.rollDirection)
								return
							elseif bG == "JumpDash" then
								bs.PerformJump()
								_tkd(0.05, function()
									bs.PerformRoll(bD and bD.rollDirection)
								end)
								return
							elseif bG == "JumpRepeat" then
								_tks(function()
									_tkw(bK)
									if bL ~= bA then
										return
									end
									bs.PerformJump()
									for _ = 1, bI do
										if bL ~= bA or S.Unloaded then
											break
										end
										bs.SetBlocking(_T)
										_tkw(bH)
										bs.SetBlocking(_F)
										_tkw(bJ)
									end
								end)
								return
							elseif bG == "RepeatParry" or bG == "RepeatParry2" then
								_tks(function()
									for i = 1, bI do
										if bL ~= bA or S.Unloaded then
											break
										end
										bs.SetBlocking(_T)
										_tkw(bH)
										bs.SetBlocking(_F)
										if i < bI then
											_tkw(bJ)
										end
									end
								end)
								return
							end
							bw = _T
							_tks(function()
								bs.SetBlocking(_T)
								local bM = 0
								local bN = 0.03
								local bO = _F
								while bM < bH do
									if bL ~= bA or S.Unloaded then
										return
									end
									if aF("AutoFeint", _F) and bF and _tf(bF) == "Instance" then
										local bP, bQ = _pc(function()
											return bF.IsPlaying
										end)
										if bP and bQ == _F and bM < (bH * 0.6) then
											bO = _T
											be.Log("AutoFeint", "Enemy feinted early -> dropping block & rolling")
											bs.SetBlocking(_F)
											bs.PerformRoll(aF("RollDirection", "Away"))
											break
										end
									end
									_tkw(bN)
									bM += bN
								end
								if not bO then
									bs.SetBlocking(_F)
								end
								bw = _F
								if not bO and bG == "Parry" and aF("AutoM1Trade", _F) and bE then
									local bP = aQ and aQ.Character
									local bQ = bP and bP:FindFirstChild("HumanoidRootPart")
									local bR = bE:FindFirstChild("HumanoidRootPart")
									local bS = _tn(aF("APM1Range", 12)) or 12
									if bQ and bR and (bR.Position - bQ.Position).Magnitude <= bS then
										local bT = os.clock()
										if (bT - by) >= 0.35 then
											by = bT
											aS.TradeCount = (aS.TradeCount or 0) + 1
											bs.ApplyLockOn(bE)
											bs.TriggerM1()
										end
									end
								end
							end)
						end
						function bs.IsBusy()
							return bw
						end
						function bs.GetLastParryAt()
							return bx
						end
					end
					do
						local bw = {}
						local bx = {}
						local by = {}
						local function bz(bA)
							if bA:IsA("BasePart") then
								return bA
							end
							if bA:IsA("Model") then
								return bA.PrimaryPart or bA:FindFirstChildWhichIsA("BasePart", _T)
							end
							return nil
						end
						local function bA(bB)
							local bC = aQ and aQ.Character
							local bD = aM:FindFirstChild("Live")
							if not bD then
								return _F
							end
							for _, bE in _ip(bD:GetChildren()) do
								if bE ~= bC and bE:IsA("Model") then
									local bF = bE:FindFirstChild("HumanoidRootPart")
									if bF and (bF.Position - bB).Magnitude < 3.0 then
										return _T, bE
									end
								end
							end
							return _F, nil
						end
						local function bB(bC)
							if bw[bC] then
								return
							end
							local bD = bz(bC)
							if not bD then
								return
							end
							local bE = aQ and aQ.Character
							local bF = bE and bE:FindFirstChild("HumanoidRootPart")
							local bG = bD.Position
							local bH = _F
							if bF and (bG - bF.Position).Magnitude < 5.5 then
								bH = _T
							end
							bw[bC] = {
								Instance = bC,
								Part = bD,
								Pos = bG,
								Vel = bD.AssemblyLinearVelocity,
								Speed = bD.AssemblyLinearVelocity.Magnitude,
								Mine = bH,
								CreatedAt = os.clock(),
								Name = bC.Name,
							}
						end
						function br.Init()
							for _, bC in _ip(bx) do
								_pc(function()
									bC:Disconnect()
								end)
							end
							table.clear(bx)
							for _, bC in _ip({ "Thrown", "Effects" }) do
								local bD = aM:FindFirstChild(bC)
								if bD then
									for _, bE in _ip(bD:GetChildren()) do
										bB(bE)
									end
									_tin(
										bx,
										aZ(bD.ChildAdded:Connect(function(bE)
											task.defer(function()
												if bE and bE.Parent then
													bB(bE)
												end
											end)
										end))
									)
									_tin(
										bx,
										aZ(bD.ChildRemoved:Connect(function(bE)
											bw[bE] = nil
											by[bE] = nil
										end))
									)
								end
							end
						end
						function br.Step(dt)
							if not aF("AutoParryEnabled", _F) or not aF("BlockProjectiles", _T) then
								return
							end
							local bC = aQ and aQ.Character
							local bD = bC and bC:FindFirstChild("HumanoidRootPart")
							if not bD then
								return
							end
							local bE = bD.Position
							local bF = _tn(aF("AutoParryRange", 45)) or 45
							for bG, bH in _pr(bw) do
								if not bG.Parent or not bH.Part or not bH.Part.Parent then
									bw[bG] = nil
									by[bG] = nil
									continue
								end
								local bI = bH.Part.Position
								local bJ = bH.Part.AssemblyLinearVelocity
								if bJ.Magnitude < 1 and dt and dt > 0.001 then
									bJ = (bI - bH.Pos) / dt
								end
								bH.Pos = bI
								bH.Vel = bJ
								bH.Speed = bJ.Magnitude
								if bH.Mine or bH.Speed < 10 or by[bG] then
									continue
								end
								local bK = (bE - bI).Magnitude
								if bK > bF then
									continue
								end
								local bL = bJ:Dot(bJ)
								if bL < 100 then
									continue
								end
								local bM = _mn(bF / _mx(bH.Speed, 10), 1.5)
								local bN = _mc((bE - bI):Dot(bJ) / bL, 0, bM)
								local bO = bI + bJ * bN
								local bP = (bO - bE).Magnitude
								local bQ = _mx(bH.Part.Size.Magnitude * 0.5, 4.5)
								local _, bR = bA(bI)
								local bS = bk.GetEffectTiming(bH.Name)
								if bP <= bQ then
									by[bG] = _T
									local bT = bm.CompensateProjectile(bS and bS.startSec or 0.04, bK, bH.Speed)
									local bU = _mx(bT - 0.06, 0)
									be.Log(
										"Projectile",
										_sf("%s spd=%.1f dist=%.1f eta=%.3f", bH.Name, bH.Speed, bK, bT)
									)
									_tkd(bU, function()
										if
											not S.Unloaded
											and aF("AutoParryEnabled", _F)
											and aF("BlockProjectiles", _T)
										then
											bs.Execute(bS or { action = "NormalParry", hold = 0.25 }, bR, nil)
										end
									end)
								end
							end
						end
						function br.GetTracked()
							return bw
						end
						br.Init()
					end
					do
						local bw = {}
						local bx = {}
						local by = {}
						local bz = 0
						local bA = 0
						local function bB(bC, bD)
							if not aF("AutoParryEnabled", _F) then
								return
							end
							if not bD or not bD.Animation then
								return
							end
							local bE = _ts(bD.Animation.AnimationId):match("%d+")
							if not bE then
								return
							end
							local bF = bk.GetTiming(bE)
							if not bF or bF.enabled == _F then
								return
							end
							local bG = os.clock()
							local bH = bx[bD]
							if bH and (bG - bH) < 0.28 then
								return
							end
							local bI = _tn(aF("AutoParryRange", 35)) or 35
							local bJ, bK, bL = bn.ShouldTarget(bC, _mx(bI, bF.range or bI))
							if not bJ or not bL then
								return
							end
							local bM = aQ and aQ.Character
							if not bM then
								return
							end
							local bN = bo.ResolveForAnim(bE, bF)
							local bO = bm.CompensateMelee(bF.startSec or 0.16)
							local bP = _tn(bD.Speed) or 1
							if bP > 0.1 and bP ~= 1 then
								bO = _mx(bO / bP, 0.04)
							end
							bx[bD] = bG
							be.Log(
								"AutoParry",
								_sf("Trigger %s (%s) from %s dist=%.1f wait=%.3fs", _ts(bF.name), bE, bC.Name, bK, bO)
							)
							_tkd(bO, function()
								if S.Unloaded or not aF("AutoParryEnabled", _F) then
									return
								end
								if not bC.Parent or not bL.Parent then
									return
								end
								local bQ, bR = _pc(function()
									return bD.IsPlaying
								end)
								if bQ and bR == _F then
									return
								end
								local bS = aQ and aQ.Character
								if not bS then
									return
								end
								local bT = bo.CheckBoundsInBox(bL, bN, bS)
								if bT or bK <= 9.5 then
									bs.Execute(bF, bC, bD)
								end
							end)
						end
						local function bC(bD)
							if bw[bD] or _tf(bD) ~= "Instance" or not bD:IsA("Model") then
								return
							end
							local bE = aQ and aQ.Character
							if bD == bE then
								return
							end
							local bF = bD:FindFirstChildOfClass("Humanoid")
							local bG = bF and bF:FindFirstChildOfClass("Animator")
							if not bG then
								return
							end
							local bH = aZ(bG.AnimationPlayed:Connect(function(bI)
								bB(bD, bI)
							end))
							local bI = bD:FindFirstChild("UsingSkill")
							local bJ = nil
							if bI and bI:IsA("StringValue") then
								bJ = aZ(bI.Changed:Connect(function(bK)
									if not aF("AutoParryEnabled", _F) or bK == "" then
										return
									end
									local bL = bk.GetSkillTiming(bK)
									if not bL or bL.enabled == _F then
										return
									end
									local bM, bN, bO =
										bn.ShouldTarget(bD, bL.range or _tn(aF("AutoParryRange", 35)) or 35)
									if bM and bO then
										local bP = bm.CompensateMelee(bL.startSec or 0.20)
										be.Log(
											"SkillParry",
											_sf("Skill %s from %s dist=%.1f wait=%.3fs", bK, bD.Name, bN, bP)
										)
										_tkd(bP, function()
											if not S.Unloaded and aF("AutoParryEnabled", _F) and bD.Parent then
												bs.Execute(bL, bD, nil)
											end
										end)
									end
								end))
							end
							bw[bD] = { animConn = bH, skillConn = bJ, animator = bG }
						end
						function bt.ScanLiveEntities()
							local bD = aM:FindFirstChild("Live")
							if not bD then
								return
							end
							local bE = aQ and aQ.Character
							for _, bF in _ip(bD:GetChildren()) do
								if bF:IsA("Model") and bF ~= bE then
									bC(bF)
								end
							end
						end
						function bt.Step(dt)
							local bD = os.clock()
							if (bD - bA) >= 0.4 then
								bA = bD
								bm.Update()
							end
							aS.AutoParryActive = aF("AutoParryEnabled", _F) == _T
							if aS.AutoParryActive then
								br.Step(dt)
								if (bD - bz) >= 0.05 then
									bz = bD
									local bE = aM:FindFirstChild("Live")
									if bE then
										local bF = aQ and aQ.Character
										for _, bG in _ip(bE:GetChildren()) do
											if bG:IsA("Model") and bG ~= bF then
												if not bw[bG] then
													bC(bG)
												end
												local bH = bw[bG]
												if bH and bH.animator and bH.animator.Parent then
													for _, bI in _ip(bH.animator:GetPlayingAnimationTracks()) do
														if bI.TimePosition <= 0.12 then
															bB(bG, bI)
														end
													end
												else
													bw[bG] = nil
												end
											end
										end
									end
								end
								for bE, bF in _pr(bx) do
									if (bD - bF) > 2.5 then
										bx[bE] = nil
									end
								end
								for bE, bF in _pr(by) do
									if (bD - bF) > 3.0 then
										by[bE] = nil
									end
								end
							end
						end
						local bD = aM:FindFirstChild("Live")
						if bD then
							aZ(bD.ChildAdded:Connect(function(bE)
								task.defer(function()
									bC(bE)
								end)
							end))
							aZ(bD.ChildRemoved:Connect(function(bE)
								local bF = bw[bE]
								if bF then
									if bF.animConn then
										_pc(function()
											bF.animConn:Disconnect()
										end)
									end
									if bF.skillConn then
										_pc(function()
											bF.skillConn:Disconnect()
										end)
									end
									bw[bE] = nil
								end
							end))
						end
						bt.ScanLiveEntities()
					end
					aU.HitboxResolver = bo
					aU.HitboxVisualizer = bq
					aU.ProjectileTracker = br
					aU.ActionManager = bs
					aU.Engine = bt
					aV.RegisterVirtualModule("autoparry/Features/Combat/HitboxVisualizer", bq)
					aV.RegisterVirtualModule("autoparry/Features/Combat/ProjectileTracker", br)
					aV.RegisterVirtualModule("autoparry/Features/Combat/ActionManager", bs)
					do
						local bw = {}
						local bx = {}
						local by = {}
						local bz = {}
						local bA = {}
						local bB = nil
						local bC = nil
						local bD = nil
						function bu.LoadFromDisk()
							ba()
							table.clear(bw)
							local bE = a2.SafeListFiles(a6)
							for _, bF in _ip(bE) do
								local bG = _ts(bF):match("([^/\\]+)%.json$")
								if bG then
									local bH = a2.SafeReadFile(bF)
									if bH then
										local ok, bI = _pc(function()
											return aJ:JSONDecode(bH)
										end)
										if ok and type(bI) == "table" then
											local bJ = bI.Offset or { 0, 0, -3 }
											local sz = bI.Size or { 6.5, 6.5, 6.5 }
											bw[_ts(bI.AnimId or bG)] = {
												AnimId = _ts(bI.AnimId or bG),
												Name = _ts(bI.Name or bG),
												Offset = _vn(
													bJ[1] or bJ.X or 0,
													bJ[2] or bJ.Y or 0,
													bJ[3] or bJ.Z or -3
												),
												Size = _vn(
													sz[1] or sz.X or 6.5,
													sz[2] or sz.Y or 6.5,
													sz[3] or sz.Z or 6.5
												),
												StartTime = _tn(bI.StartTime) or 0.16,
												Duration = _tn(bI.Duration) or 0.25,
												Enabled = bI.Enabled ~= _F,
											}
										end
									end
								end
							end
							return bw
						end
						function bu.GetHitboxes()
							return bw
						end
						function bu.SaveHitbox(bE, bF, bG, bH, bI, bJ)
							ba()
							local bK = _ts(bE):match("%d+") or _ts(bE)
							local bL = {
								AnimId = bK,
								Name = _ts(bF or bK),
								Offset = _tf(bG) == "Vector3" and bG or _vn(0, 0, -3.2),
								Size = _tf(bH) == "Vector3" and bH or _vn(6.5, 6.5, 6.5),
								StartTime = _tn(bI) or 0.16,
								Duration = _tn(bJ) or 0.25,
								Enabled = _T,
							}
							bw[bK] = bL
							local bM = {
								AnimId = bL.AnimId,
								Name = bL.Name,
								Offset = { bL.Offset.X, bL.Offset.Y, bL.Offset.Z },
								Size = { bL.Size.X, bL.Size.Y, bL.Size.Z },
								StartTime = bL.StartTime,
								Duration = bL.Duration,
								Enabled = bL.Enabled,
							}
							local ok, bN = _pc(function()
								return aJ:JSONEncode(bM)
							end)
							if ok then
								a2.SafeWriteFile(a6 .. "/" .. bK .. ".json", bN)
							end
							return bL
						end
						function bu.DeleteHitbox(bE)
							local bF = _ts(bE):match("%d+") or _ts(bE)
							bw[bF] = nil
							a2.SafeDelFile(a6 .. "/" .. bF .. ".json")
						end
						function bu.ExportForAutoParry()
							local bE = {}
							for bF, hb in _pr(bw) do
								if hb.Enabled ~= _F then
									bE[bF] = {
										enabled = _T,
										name = hb.Name,
										startSec = hb.StartTime,
										hold = hb.Duration,
										action = "Parry",
										hitbox = {
											offset = { hb.Offset.X, hb.Offset.Y, hb.Offset.Z },
											size = { hb.Size.X, hb.Size.Y, hb.Size.Z },
										},
									}
								end
							end
							return bk.MergeTimings(bE)
						end
						bu.LoadFromDisk()
						aV.RegisterVirtualModule("autoparry/Features/Builder/HitboxCreator", bu)
						function bv.ResolveAnimName(bE, bF)
							local bG = _ts(bE):match("%d+") or _ts(bE)
							local bH = bk.GetTiming(bG)
							if bH and bH.name then
								return bH.name
							end
							local bI = bh[bG]
							if bI and bI.name then
								return bI.name
							end
							if _tf(bF) == "Instance" then
								local bJ = bF.Name
								if
									bJ
									and bJ ~= ""
									and bJ ~= "Workspace"
									and bJ ~= "ReplicatedStorage"
									and bJ ~= "ServerStorage"
									and not bJ:match("^%d+$")
								then
									return bJ .. " " .. bG
								end
							end
							return bG
						end
						function bv.GetEntries()
							return bx
						end
						function bv.AddEntry(bE)
							if type(bE) ~= "table" then
								return _F
							end
							local bF = _ts(bE.AnimId or bE.Name or "")
							if bF == "" then
								return _F
							end
							bE.AnimId = bF
							bE.ResolvedName = bE.ResolvedName or bE.Name or bv.ResolveAnimName(bF, nil)
							bE.StartSec = _tn(bE.StartSec or bE.startSec) or 0.16
							bE.Hold = _tn(bE.Hold or bE.hold) or 0.25
							bE.Action = _ts(bE.Action or bE.action or "Parry")
							bE.IsEffect = bE.IsEffect == _T
							if bE.IsNew == nil then
								bE.IsNew = _T
							end
							for i, bG in _ip(bx) do
								if _ts(bG.AnimId) == bF and bG.IsEffect == bE.IsEffect then
									bx[i] = bE
									return _T
								end
							end
							_tin(bx, bE)
							local bG = {}
							bG[bF] = {
								enabled = _T,
								startSec = bE.StartSec,
								hold = bE.Hold,
								action = bE.Action,
								name = bE.ResolvedName,
								travelSpeed = bE.TravelSpeed,
								repeatCount = bE.RepeatCount,
								repeatDelay = bE.RepeatDelay,
								rollDirection = bE.RollDirection,
								jumpTime = bE.JumpTime,
								repeatTime = bE.RepeatTime,
								IsEffect = bE.IsEffect,
								hitbox = bE.Hitbox,
							}
							bk.MergeTimings(bG)
							return _T
						end
						function bv.RemoveEntry(bE)
							local bF = _ts(bE)
							for i, bG in _ip(bx) do
								if _ts(bG.AnimId) == bF then
									_trm(bx, i)
									bk.RemoveTiming(bF)
									return _T
								end
							end
							return _F
						end
						function bv.UndoLast()
							if #bx > 0 then
								local bE = _trm(bx)
								if bE then
									bk.RemoveTiming(bE.AnimId)
								end
								return bE
							end
							return nil
						end
						function bv.ClearEntries()
							table.clear(bx)
						end
						function bv.AddMissingDevTimings()
							local bE = bk.GetAllTimings()
							local bF = 0
							for bG, bH in _pr(bh) do
								if not bE[_ts(bG)] then
									bv.AddEntry({
										AnimId = _ts(bG),
										Name = bH.name,
										ResolvedName = bH.name,
										StartSec = bH.startSec,
										Hold = bH.hold,
										Action = bH.action,
										Hitbox = bH.hitbox,
										IsEffect = _F,
										IsNew = _F,
									})
									bF += 1
								end
							end
							for bG, bH in _pr(bj) do
								if not bk.GetAllEffects()[_ts(bG)] then
									bv.AddEntry({
										AnimId = _ts(bG),
										Name = bH.Name,
										ResolvedName = bH.Name,
										StartSec = bH.startSec,
										Hold = bH.hold,
										Action = bH.action,
										TravelSpeed = bH.travelSpeed,
										Hitbox = bH.hitbox,
										IsEffect = _T,
										IsNew = _F,
									})
									bF += 1
								end
							end
							a1("AutoParry Builder", _sf("Added %d dev timings (total %d)", bF, bk.GetTimingCount()), 3)
							return bF
						end
						function bv.MergeSessionToConfig()
							local bE = 0
							local bF = {}
							for _, bG in _ip(bx) do
								local bH = _ts(bG.AnimId)
								bF[bH] = {
									enabled = _T,
									startSec = bG.StartSec,
									hold = bG.Hold,
									action = bG.Action,
									name = bG.ResolvedName or bG.Name,
									travelSpeed = bG.TravelSpeed,
									repeatCount = bG.RepeatCount,
									repeatDelay = bG.RepeatDelay,
									rollDirection = bG.RollDirection,
									jumpTime = bG.JumpTime,
									repeatTime = bG.RepeatTime,
									IsEffect = bG.IsEffect == _T,
									hitbox = bG.Hitbox,
								}
								bE += 1
							end
							if bE > 0 then
								bk.MergeTimings(bF)
							else
								bk.SaveConfigToDisk()
							end
							return bE
						end
						function bv.BuildTimingsModule()
							local bE = { "return {" }
							local bF = 0
							local function bG(bH, bI)
								bF += 1
								local bJ = _ts(bI.ResolvedName or bI.Name or bI.name or bH):gsub('"', '\\"')
								local bK = _tn(bI.StartSec or bI.startSec) or 0.16
								local bL = _tn(bI.Hold or bI.hold) or 0.25
								local bM = _ts(bI.Action or bI.action or "Parry")
								local bN = _sf(
									'\t["%s"] = { name = "%s", startSec = %.3f, hold = %.3f, action = "%s", enabled = true },',
									_ts(bH):gsub('"', '\\"'),
									bJ,
									bK,
									bL,
									bM
								)
								_tin(bE, bN)
							end
							if #bx > 0 then
								for _, bH in _ip(bx) do
									local bI = bH.IsEffect and (bH.Name or bH.AnimId) or bH.AnimId
									bG(bI, bH)
								end
							else
								for k, bH in _pr(bk.GetAllTimings()) do
									bG(k, bH)
								end
							end
							_tin(bE, "}")
							return _tcc(bE, "\n"), bF
						end
						function bv.SaveTimingsModule()
							ba()
							local bE, bF = bv.BuildTimingsModule()
							if a2.SafeWriteFile(a9, bE) then
								return a9, bF, bE
							end
							return nil, bF, bE
						end
						local function bE(bF, bG, bH)
							_tin(bF, 1, bG)
							if #bF > (bH or 80) then
								_trm(bF)
							end
						end
						function bv.LogAnimation(bF, bG)
							if not aF("BuilderAnimLog", _F) or not bG or not bG.Animation then
								return
							end
							local bH = aQ and aQ.Character
							if aF("BuilderIgnoreSelf", _T) and bF == bH then
								return
							end
							local bI = bH and bH:FindFirstChild("HumanoidRootPart")
							local bJ = bF and bF:FindFirstChild("HumanoidRootPart")
							local bK = (bI and bJ) and (bJ.Position - bI.Position).Magnitude or 0
							local bL = _tn(aF("AnimLoggerRange", 50)) or 50
							if aF("BuilderIgnoreNearby", _F) and bK > bL then
								return
							end
							local bM = _ts(bG.Animation.AnimationId):match("%d+")
							if not bM then
								return
							end
							local bN = bv.ResolveAnimName(bM, bF)
							bE(
								by,
								{
									time = os.clock(),
									animId = bM,
									name = bN,
									source = bF and bF.Name or "Unknown",
									distance = bK,
									length = bG.Length,
								},
								100
							)
							if bB == nil then
								bB = bM
							end
						end
						function bv.LogEffect(bF, bG)
							local bH = bG and aF("LogProjectiles", _F) or (not bG and aF("LogEffects", _F))
							if not bH or _tf(bF) ~= "Instance" then
								return
							end
							local bI = aQ and aQ.Character
							local bJ = bI and bI:FindFirstChild("HumanoidRootPart")
							local bK = nil
							local bL = _V3.zero
							if bF:IsA("BasePart") then
								bK = bF.Position
								bL = bF.AssemblyLinearVelocity
							elseif bF:IsA("Model") then
								local p = bF.PrimaryPart or bF:FindFirstChildWhichIsA("BasePart", _T)
								if p then
									bK = p.Position
									bL = p.AssemblyLinearVelocity
								end
							end
							local bM = (bJ and bK) and (bK - bJ.Position).Magnitude or 0
							local bN = _tn(aF("ListenerDistance", 50)) or 50
							if bM > bN then
								return
							end
							local bO = {
								time = os.clock(),
								name = bF.Name,
								className = bF.ClassName,
								distance = bM,
								speed = bL.Magnitude,
								isProjectile = bG == _T,
							}
							if bG then
								bE(bA, bO, 80)
							else
								bE(bz, bO, 80)
							end
						end
						function bv.PreviewAnimation(bF, bG)
							local bH = _ts(bF or aF("AnimIdInput", "")):match("%d+")
							if not bH or #bH < 5 then
								return _F, "Invalid AnimId"
							end
							bB = bH
							local bI = aQ and aQ.Character
							local bJ = bI and bI:FindFirstChildOfClass("Humanoid")
							local bK = bJ and bJ:FindFirstChildOfClass("Animator")
							local bL = bI and bI:FindFirstChild("HumanoidRootPart")
							if not bK or not bL then
								return _F, "No local Animator"
							end
							if bD then
								_pc(function()
									bD:Stop(0)
								end)
								bD = nil
							end
							local bM = _iw("Animation")
							bM.AnimationId = "rbxassetid://" .. bH
							local ok, bN = _pc(function()
								return bK:LoadAnimation(bM)
							end)
							bM:Destroy()
							if ok and bN then
								bD = bN
								bN:Play(0)
								bN:AdjustSpeed(0)
								bN.TimePosition =
									_mc(_tn(bG or aF("StartSecSlider", 0.16)) or 0.16, 0, _mx(bN.Length, 1))
							end
							if aF("BuilderAnimVis", _T) then
								if not bC or not bC.Parent then
									bC = _iw("Part")
									bC.Name = "KatalystHub_BuilderPreviewBox"
									bC.Anchored = _T
									bC.CanCollide = _F
									bC.CanQuery = _F
									bC.CastShadow = _F
									bC.Material = Enum.Material.ForceField
									bC.Color = _cr(0, 220, 140)
									bC.Transparency = 0.55
									bC.Parent = aM
								end
								local sx = _tn(aF("HitboxSizeX", 6.5)) or 6.5
								local sy = _tn(aF("HitboxSizeY", 6.5)) or 6.5
								local sz = _tn(aF("HitboxSizeZ", 6.5)) or 6.5
								bC.Size = _vn(sx, sy, sz)
								bC.CFrame = bL.CFrame * _cf(0, 0, -3.2)
							end
							return _T
						end
						function bv.StopPreview()
							if bD then
								_pc(function()
									bD:Stop(0)
								end)
								bD = nil
							end
							if bC and bC.Parent then
								_pc(function()
									bC:Destroy()
								end)
							end
							bC = nil
						end
						function bv.GetAnimLogs()
							return by
						end
						function bv.GetEffectLogs()
							return bz
						end
						function bv.GetProjectileLogs()
							return bA
						end
						local bF = aM:FindFirstChild("Effects")
						if bF then
							aZ(bF.ChildAdded:Connect(function(bG)
								bv.LogEffect(bG, _F)
							end))
						end
						local bG = aM:FindFirstChild("Thrown")
						if bG then
							aZ(bG.ChildAdded:Connect(function(bH)
								bv.LogEffect(bH, _T)
							end))
						end
						local bH = aM:FindFirstChild("Live")
						if bH then
							local function bI(bJ)
								if not bJ:IsA("Model") then
									return
								end
								local bK = bJ:FindFirstChildOfClass("Humanoid")
								local bL = bK and bK:FindFirstChildOfClass("Animator")
								if bL then
									aZ(bL.AnimationPlayed:Connect(function(bM)
										bv.LogAnimation(bJ, bM)
									end))
								end
							end
							for _, m in _ip(bH:GetChildren()) do
								bI(m)
							end
							aZ(bH.ChildAdded:Connect(function(m)
								task.defer(function()
									bI(m)
								end)
							end))
						end
					end
					aU.HitboxCreator = bu
					aU.Builder = bv
					aV.RegisterVirtualModule("autoparry/Features/Builder/AnimLogger", bv)
					aV.RegisterVirtualModule("autoparry/Features/Builder/EffectLogger", bv)
					do
						local bw = {}
						local bx = 0
						local by = 0
						local bz = 0
						local bA = 0
						local bB = {}
						local function bC()
							local bD = aQ and aQ.Character
							if not bD or not bD.Parent then
								return nil, nil, nil
							end
							local bE = bD:FindFirstChildOfClass("Humanoid")
							local bF = bD:FindFirstChild("HumanoidRootPart")
							return bD, bE, bF
						end
						local function bD(bE, bF)
							local bG = os.clock()
							if (bG - (bw[bE] or 0)) < (bF or 0.45) then
								return _F
							end
							bw[bE] = bG
							return _T
						end
						local function bE(bF, bG, bH)
							if not bD(bF, 0.45) then
								return _F
							end
							local _, bI, bJ = bC()
							if not bI or bI.Health <= 0 or not bJ then
								return _F
							end
							local bK
							if _tf(bG) == "Vector3" then
								local bL = bJ.Position - bG
								if bL.Magnitude > 0.05 then
									bK = _vn(bL.X, 0, bL.Z).Unit
								end
							end
							if not bK then
								bK = -_vn(bJ.CFrame.LookVector.X, 0, bJ.CFrame.LookVector.Z).Unit
							end
							aW.SendDodge(bK)
							if bH and bH > 0 then
								bJ.CFrame = bJ.CFrame + (bK * _mn(bH, 14))
							end
							aT.DodgeCount = (aT.DodgeCount or 0) + 1
							return _T
						end
						local function bF()
							local _, bG, bH = bC()
							if not bG or bG.Health <= 0 or not bH then
								return
							end
							local bI = aF("WuxianDodge", _F)
							local bJ = aF("UIDodge", _F)
							local bK = aF("KiritsuguDodge", _F)
							local bL = aF("RaidenDodge", _F)
							local bM = aF("MobDodge", _F)
							local bN = aF("FlashstepDodge", _F)
							if not (bI or bJ or bK or bL or bM or bN) then
								return
							end
							local bO = aM:FindFirstChild("Live")
							if bO then
								for _, bP in _ip(bO:GetChildren()) do
									if bP:IsA("Model") and bP ~= bH.Parent then
										local bQ = bP:FindFirstChild("HumanoidRootPart")
										local bR = bP:FindFirstChildOfClass("Humanoid")
										if bQ and bR and bR.Health > 0 then
											local bS = (bQ.Position - bH.Position).Magnitude
											if bS <= 45 then
												local bT = bP:FindFirstChild("UsingSkill")
												local bU = bT and bT:IsA("StringValue") and _slw(bT.Value) or ""
												if bU ~= "" then
													if
														bL
														and (
															_sfi(bU, "raiden", 1, _T)
															or _sfi(bU, "blade", 1, _T)
															or _sfi(bU, "zandatsu", 1, _T)
														)
													then
														bE("Raiden", bQ.Position, 8)
													elseif
														bK
														and (
															_sfi(bU, "time alter", 1, _T)
															or _sfi(bU, "double accel", 1, _T)
															or _sfi(bU, "triple accel", 1, _T)
														)
													then
														bE("Kiritsugu", bQ.Position, 6)
													elseif
														bJ
														and (
															_sfi(bU, "autonomous", 1, _T)
															or _sfi(bU, "ultra", 1, _T)
															or _sfi(bU, "kamehameha", 1, _T)
														)
													then
														bE("UI", bQ.Position, 7)
													elseif
														bI
														and (
															_sfi(bU, "infinite", 1, _T)
															or _sfi(bU, "void", 1, _T)
															or _sfi(bU, "blue", 1, _T)
														)
													then
														bE("Wuxian", bQ.Position, 8)
													elseif
														bM
														and (
															_sfi(bU, "psychic", 1, _T)
															or _sfi(bU, "100%", 1, _T)
															or _sfi(bU, "telekinesis", 1, _T)
														)
													then
														bE("Mob", bQ.Position, 8)
													elseif
														bN
														and bS <= 16
														and (
															_sfi(bU, "flash", 1, _T)
															or _sfi(bU, "shunpo", 1, _T)
															or _sfi(bU, "sonido", 1, _T)
														)
													then
														bE("Flashstep", bQ.Position, 6)
													end
												end
											end
										end
									end
								end
							end
							if bL then
								local bP = aM:FindFirstChild("Effects")
								if bP then
									for _, bQ in _ip(bP:GetChildren()) do
										local bR = _slw(bQ.Name)
										if _sfi(bR, "raiden", 1, _T) or _sfi(bR, "lightning", 1, _T) then
											local p = bQ:IsA("BasePart") and bQ
												or (
													bQ:IsA("Model")
													and (bQ.PrimaryPart or bQ:FindFirstChildWhichIsA("BasePart", _T))
												)
											if p and (p.Position - bH.Position).Magnitude <= 26 then
												bE("RaidenFX", p.Position, 9)
												break
											end
										end
									end
								end
							end
						end
						local function bG(dt)
							if not aF("AutoHeadride", _F) then
								return
							end
							local bH, bI, bJ = bC()
							if not bH or not bI or bI.Health <= 0 or not bJ then
								return
							end
							local bK = aV.FindClosestTarget(140, aF("LockTeamCheck", _F))
							if not bK then
								return
							end
							local bL = bK:FindFirstChild("Head") or bK:FindFirstChild("HumanoidRootPart")
							if not bL then
								return
							end
							local bM = bL.Position + _vn(0, 4.6, 0)
							local bN = bM - bJ.Position
							local bO = bN.Magnitude
							local bP = _tn(aF("HeadrideGlideSpeed", 65)) or 65
							if bO > 0.25 then
								local bQ = _mn(bO, bP * (dt or 0.016))
								local bR = bJ.Position + bN.Unit * bQ
								bJ.CFrame = _CF.lookAt(bR, _vn(bL.Position.X, bR.Y, bL.Position.Z))
								bJ.AssemblyLinearVelocity = _V3.zero
							else
								bJ.CFrame = _CF.lookAt(bM, _vn(bL.Position.X, bM.Y, bL.Position.Z))
								bJ.AssemblyLinearVelocity = _V3.zero
							end
						end
						local function bH(bI, bJ)
							if _tf(bI) ~= "Instance" or not bI.Parent then
								return
							end
							for _, bK in _ip(bI:GetDescendants()) do
								if bK:IsA("BasePart") then
									bK.CanTouch = _F
									bK.CanCollide = _F
								elseif bJ and bK:IsA("TouchTransmitter") then
									_pc(function()
										bK:Destroy()
									end)
								end
							end
							if bI:IsA("BasePart") then
								bI.CanTouch = _F
								bI.CanCollide = _F
							end
						end
						local function bI(bJ, bK)
							if _tf(bJ) ~= "Instance" or not bJ.Parent then
								return
							end
							if bJ:IsA("BasePart") then
								if bJ.Transparency > 0.45 then
									bJ.Transparency = 0.25
								end
								if not bB[bJ] then
									local hl = _iw("Highlight")
									hl.Name = "KatalystHub_HazardReveal"
									hl.FillColor = bK
									hl.OutlineColor = _cn(1, 1, 1)
									hl.FillTransparency = 0.45
									hl.OutlineTransparency = 0.1
									hl.Parent = bJ
									bB[bJ] = hl
								end
							elseif bJ:IsA("Model") then
								for _, p in _ip(bJ:GetDescendants()) do
									if p:IsA("BasePart") and p.Transparency > 0.45 then
										p.Transparency = 0.25
									end
								end
								if not bB[bJ] then
									local hl = _iw("Highlight")
									hl.Name = "KatalystHub_HazardReveal"
									hl.FillColor = bK
									hl.OutlineColor = _cn(1, 1, 1)
									hl.FillTransparency = 0.45
									hl.OutlineTransparency = 0.1
									hl.Parent = bJ
									bB[bJ] = hl
								end
							end
						end
						local function bJ()
							local bK, bL, bM = bC()
							local bN = os.clock()
							local bO = aF("AntiDeidara", _F)
							local bP = aF("AntiRisotto", _F)
							local bQ = aF("AntiTobi", _F)
							local bR = aF("AntiPools", _F)
							local bS = aF("AntiSubway", _F)
							local bT = aF("AntiRaiden", _F)
							local bU = aF("AntiInosuke", _F)
							local bV = aF("AntiSnail", _F)
							local bW = aF("AntiGiorno", _F)
							local bX = aF("ViewDeidara", _F)
							local bY = aF("ViewRisotto", _F)
							local bZ = aF("ViewTobi", _F)
							for _, b0 in _ip({ "Effects", "Thrown" }) do
								local b1 = aM:FindFirstChild(b0)
								if b1 then
									for _, b2 in _ip(b1:GetChildren()) do
										local b3 = _slw(b2.Name)
										if
											bO and (
												_sfi(b3, "explosivetagtrap", 1, _T)
												or b3 == "ball"
												or _sfi(b3, "clay", 1, _T)
											)
										then
											local hb = b2:FindFirstChild("hb")
											if hb then
												bH(hb, _T)
											else
												bH(b2, _T)
											end
										end
										if
											bX and (
												b3 == "ball"
												or _sfi(b3, "clay", 1, _T)
												or _sfi(b3, "deidara", 1, _T)
											)
										then
											bI(b2, _cr(255, 190, 50))
										end
										if
											(bP or bY)
											and (
												_sfi(b3, "risotto", 1, _T)
												or _sfi(b3, "needle", 1, _T)
												or _sfi(b3, "metallica", 1, _T)
												or _sfi(b3, "scissor", 1, _T)
											)
										then
											if bP then
												bH(b2, _T)
											end
											if bY then
												bI(b2, _cr(200, 60, 255))
											end
										end
										if
											(bQ or bZ)
											and (
												_sfi(b3, "tobi", 1, _T)
												or _sfi(b3, "mine", 1, _T)
												or _sfi(b3, "kamui", 1, _T)
											)
										then
											if bQ then
												bH(b2, _T)
											end
											if bZ then
												bI(b2, _cr(255, 110, 40))
											end
										end
										if
											bR
											and (
												b3 == "lavapool"
												or _sfi(b3, "pool", 1, _T)
												or _sfi(b3, "puddle", 1, _T)
												or _sfi(b3, "acid", 1, _T)
											)
										then
											bH(b2, _T)
										end
										if bS and (_sfi(b3, "subway", 1, _T) or _sfi(b3, "train", 1, _T)) then
											bH(b2, _T)
										end
										if bT and (_sfi(b3, "raiden", 1, _T) or _sfi(b3, "electromagnet", 1, _T)) then
											bH(b2, _F)
										end
										if bU and (_sfi(b3, "inosuke", 1, _T) or _sfi(b3, "boar", 1, _T)) then
											bH(b2, _T)
										end
										if bV and (_sfi(b3, "snail", 1, _T) or _sfi(b3, "weather", 1, _T)) then
											bH(b2, _T)
										end
										if
											bW and (
												_sfi(b3, "giorno", 1, _T)
												or _sfi(b3, "frog", 1, _T)
												or _sfi(b3, "tree", 1, _T)
											)
										then
											bH(b2, _T)
										end
									end
								end
							end
							if aF("AntiBlind", _F) then
								if aO then
									for _, fx in _ip(aO:GetChildren()) do
										if (fx:IsA("ColorCorrectionEffect") or fx:IsA("BlurEffect")) and fx.Enabled then
											local b0 = _slw(fx.Name)
											if
												_sfi(b0, "blind", 1, _T)
												or _sfi(b0, "flash", 1, _T)
												or _sfi(b0, "dark", 1, _T)
												or _sfi(b0, "domain", 1, _T)
											then
												fx.Enabled = _F
											end
										end
									end
								end
								local pg = aQ and aQ:FindFirstChild("PlayerGui")
								if pg then
									for _, b0 in _ip(pg:GetChildren()) do
										local b1 = _slw(b0.Name)
										if
											b0:IsA("ScreenGui") and (
												_sfi(b1, "blind", 1, _T) or _sfi(b1, "flash", 1, _T)
											)
										then
											b0.Enabled = _F
										end
									end
								end
							end
							if aF("AntiConfusion", _F) and bL then
								bL.AutoRotate = _T
								if aM.CurrentCamera then
									local b0, b1 = _pc(function()
										local _, _, z = aM.CurrentCamera.CFrame:ToEulerAnglesYXZ()
										return z
									end)
									if b0 and _ma(b1) > 0.25 then
										local b2 = aM.CurrentCamera.CFrame.Position
										local b3 = aM.CurrentCamera.CFrame.LookVector
										aM.CurrentCamera.CFrame = _CF.lookAt(b2, b2 + b3, _V3.yAxis)
									end
								end
							end
							if aF("AntiStun", _F) and bK and bL then
								for _, b0 in _ip(bK:GetChildren()) do
									local b1 = _slw(b0.Name)
									if b1 == "stun" or b1 == "stunned" or b1 == "hitstun" or b1 == "guardbroken" then
										if b0:IsA("BoolValue") and b0.Value then
											b0.Value = _F
										elseif b0:IsA("NumberValue") and b0.Value > 0 then
											b0.Value = 0
										end
									end
								end
								if bL.WalkSpeed > 0 and bL.WalkSpeed < 16 then
									bL.WalkSpeed = 16
								end
								if (bN - bA) >= 0.35 then
									bA = bN
									aV.ClearStunViaGC()
								end
							end
							if aF("TodorokiDefrost", _F) and bK and bL and (bN - by) >= 0.6 then
								local b0 = bK:FindFirstChild("Frozen") or bK:FindFirstChild("Ice")
								if b0 or bL.PlatformStand then
									by = bN
									bL.PlatformStand = _F
									aW.SendDodge(_vn(0, 0, -1))
								end
							end
							if aF("RukiaBankaiReset", _F) and bK and bL and bL.Health > 0 and (bN - bz) >= 1.5 then
								local b0 = bK:FindFirstChild("RukiaBankai") or bK:FindFirstChild("HakkaNoTogame")
								if b0 then
									bz = bN
									bL.Health = 0
								end
							end
							if (aF("BakugoDashSpam", _F) or aF("NatsuDashSpam", _F)) and bM and (bN - bx) >= 0.22 then
								bx = bN
								aW.SendDodge(bM.CFrame.LookVector)
							end
							if aF("GojoBlueBuff", _F) and bM then
								local b0 = aV.FindClosestTarget(90, aF("LockTeamCheck", _F))
								if b0 then
									aV.State.RedirectTarget = b0
								end
							end
							for b0, hl in _pr(bB) do
								if not b0.Parent then
									if hl and hl.Parent then
										_pc(function()
											hl:Destroy()
										end)
									end
									bB[b0] = nil
								end
							end
						end
						function aX.Step(dt)
							bF()
							bG(dt)
							bJ()
						end
						function aX.Cleanup()
							for bK, hl in _pr(bB) do
								if hl and hl.Parent then
									_pc(function()
										hl:Destroy()
									end)
								end
								bB[bK] = nil
							end
						end
					end
					local bw = {}
					do
						local bx = {
							["aizen_counter_m1"] = {
								name = "Aizen Complete Swap",
								character = "Aizen",
								startSec = 0.16,
								hold = 0.28,
								action = "NormalParry",
								category = "Counter",
							},
							["aizen_kurohitsugi"] = {
								name = "Aizen Kurohitsugi",
								character = "Aizen",
								startSec = 0.42,
								hold = 0.36,
								action = "Roll",
								rollDirection = "Away",
								category = "Awakening",
							},
							["raiden_blade_1"] = {
								name = "Raiden Blade Mode Slash 1",
								character = "Raiden",
								startSec = 0.12,
								hold = 0.24,
								action = "RepeatParry",
								repeatCount = 3,
								repeatDelay = 0.13,
								category = "Awakening",
							},
							["raiden_zandatsu"] = {
								name = "Raiden Zandatsu",
								character = "Raiden",
								startSec = 0.18,
								hold = 0.30,
								action = "Roll",
								rollDirection = "Away",
								category = "Guardbreak",
							},
							["nanami_7_3"] = {
								name = "Nanami 7:3 Strike",
								character = "Nanami",
								startSec = 0.16,
								hold = 0.28,
								action = "Parry",
								category = "Skill",
							},
							["nanami_overtime"] = {
								name = "Nanami Overtime Slash",
								character = "Nanami",
								startSec = 0.22,
								hold = 0.32,
								action = "NormalParry",
								category = "Awakening",
							},
							["miku_notes"] = {
								name = "Miku Note Barrage",
								character = "Miku",
								startSec = 0.14,
								hold = 0.26,
								action = "RepeatParry",
								repeatCount = 4,
								repeatDelay = 0.15,
								category = "Skill",
							},
							["gojo_red_push"] = {
								name = "Gojo Reversal Red",
								character = "Gojo",
								startSec = 0.22,
								hold = 0.32,
								action = "NormalParry",
								category = "Skill",
							},
							["gojo_purple"] = {
								name = "Gojo Hollow Purple",
								character = "Gojo",
								startSec = 0.52,
								hold = 0.40,
								action = "Roll",
								rollDirection = "Left",
								category = "Awakening",
							},
							["bakugo_stungrenade"] = {
								name = "Bakugo Stun Grenade",
								character = "Bakugo",
								startSec = 0.24,
								hold = 0.30,
								action = "Roll",
								rollDirection = "Away",
								category = "Guardbreak",
							},
							["bakugo_howitzer"] = {
								name = "Bakugo Howitzer Impact",
								character = "Bakugo",
								startSec = 0.32,
								hold = 0.35,
								action = "Roll",
								rollDirection = "Away",
								category = "Awakening",
							},
							["gaara_sand_tsunami"] = {
								name = "Gaara Sand Tsunami",
								character = "Gaara",
								startSec = 0.28,
								hold = 0.34,
								action = "JumpRepeat",
								jumpTime = 0.12,
								repeatCount = 2,
								repeatDelay = 0.20,
								category = "Skill",
							},
							["kiritsugu_time_alter"] = {
								name = "Kiritsugu Square Accel",
								character = "Kiritsugu",
								startSec = 0.13,
								hold = 0.25,
								action = "NormalParry",
								category = "Skill",
							},
							["sjw_domain_monarch"] = {
								name = "Sung Jin-Woo Shadow Exchange",
								character = "Sung Jin-Woo",
								startSec = 0.16,
								hold = 0.28,
								action = "Parry",
								category = "Skill",
							},
							["alucard_casull"] = {
								name = "Alucard Casull Shot",
								character = "Alucard",
								startSec = 0.15,
								hold = 0.24,
								action = "NormalParry",
								category = "Skill",
							},
							["guts_berserk_cleave"] = {
								name = "Guts Berserker Cleave",
								character = "Guts",
								startSec = 0.25,
								hold = 0.34,
								action = "Roll",
								rollDirection = "Away",
								category = "Guardbreak",
							},
						}
						for by, bz in _pr(bx) do
							if not bi[by] then
								bi[by] = {
									Name = bz.name,
									character = bz.character,
									_type = "skill",
									startSec = bz.startSec,
									hold = bz.hold,
									range = 35,
									action = bz.action,
									repeatCount = bz.repeatCount,
									repeatDelay = bz.repeatDelay,
									jumpTime = bz.jumpTime,
									rollDirection = bz.rollDirection,
									hitbox = { offset = { 0, 0, -4 }, size = { 9, 8, 10 } },
									enabled = _T,
								}
							end
						end
						function bw.ValidateAnimId(by)
							local bz = _ts(by or ""):match("%d+")
							if not bz or #bz < 5 then
								return _F, nil, "AnimId must contain at least 5 digits"
							end
							return _T, bz, nil
						end
						function bw.ImportExternalTimingTable(by)
							if type(by) ~= "table" then
								return 0
							end
							local bz = {}
							for bA, bB in _pr(by) do
								if type(bB) == "table" then
									bz[_ts(bA)] = {
										enabled = bB.enabled ~= _F,
										startSec = _tn(bB.when or bB.startSec or bB.StartSec) or 0.16,
										hold = _tn(bB.hold or bB.Hold) or 0.25,
										range = _tn(bB.range or bB.Range) or 35,
										action = _ts(bB.action or bB.Action or "Parry"),
										name = _ts(bB.name or bB.Name or bA),
										IsEffect = (
											bB._type == "effect"
											or bB._type == "projectile"
											or bB.IsEffect == _T
										),
										_type = bB._type or "anim",
										travelSpeed = _tn(bB.travelSpeed or bB.TravelSpeed),
										repeatCount = _tn(bB.repeatCount or bB.RepeatCount),
										repeatDelay = _tn(bB.repeatDelay or bB.RepeatDelay),
										rollDirection = bB.rollDirection or bB.RollDirection,
										jumpTime = _tn(bB.jumpTime or bB.JumpTime),
										repeatTime = _tn(bB.repeatTime or bB.RepeatTime),
										hitbox = bB.hitbox or bB.Hitbox,
									}
								end
							end
							return bk.MergeTimings(bz)
						end
						function bw.ListPresets()
							ba()
							local by = a2.SafeListFiles(a7)
							local bz = { "Default" }
							for _, bA in _ip(by) do
								local bB = _ts(bA):match("([^/\\]+)%.json$")
								if bB and bB ~= "Default" then
									_tin(bz, bB)
								end
							end
							return bz
						end
						function bw.SavePreset(by)
							ba()
							local bz = _ts(by or "Custom"):gsub("[^%w_%-]", "_")
							if bz == "" then
								bz = "Custom"
							end
							local bA = {
								ConfigMode = aF("ConfigMode", "Auto"),
								AutoParryInput = aF("AutoParryInput", "Game Inputs"),
								AutoParryRange = aF("AutoParryRange", 35),
								APM1Range = aF("APM1Range", 12),
								AutoM1Trade = aF("AutoM1Trade", _F),
								BlockProjectiles = aF("BlockProjectiles", _T),
								AutoFeint = aF("AutoFeint", _F),
								HoldBlock = aF("HoldBlock", _F),
								RollDirection = aF("RollDirection", "Away"),
								PingCompEnabled = aF("PingCompEnabled", _T),
								PingOffsetMs = aF("PingOffsetMs", 0),
							}
							local ok, bB = _pc(function()
								return aJ:JSONEncode(bA)
							end)
							if ok then
								a2.SafeWriteFile(a7 .. "/" .. bz .. ".json", bB)
								return _T, bz
							end
							return _F, bz
						end
						function bw.LoadPreset(by)
							local bz = _ts(by or "Default"):gsub("[^%w_%-]", "_")
							local bA = a2.SafeReadFile(a7 .. "/" .. bz .. ".json")
							if not bA then
								return _F
							end
							local ok, bB = _pc(function()
								return aJ:JSONDecode(bA)
							end)
							if not ok or type(bB) ~= "table" then
								return _F
							end
							for bC, bD in _pr(bB) do
								if
									aC
									and aC.Options
									and aC.Options[bC]
									and type(aC.Options[bC].SetValue) == "function"
								then
									_pc(function()
										aC.Options[bC]:SetValue(bD)
									end)
								elseif
									aC
									and aC.Toggles
									and aC.Toggles[bC]
									and type(aC.Toggles[bC].SetValue) == "function"
								then
									_pc(function()
										aC.Toggles[bC]:SetValue(bD)
									end)
								end
							end
							return _T
						end
					end
					aU.PresetManager = bw
					aU.ImportTimings = bw.ImportExternalTimingTable
					aU.ValidateAnimId = bw.ValidateAnimId
					do
						local function bx(by, bz, bA)
							if not by then
								return nil
							end
							local bB = bz == "Right" and "AddRightGroupbox" or "AddLeftGroupbox"
							if type(by[bB]) ~= "function" then
								return nil
							end
							local ok, bC = _pc(function()
								return by[bB](by, bA)
							end)
							return ok and bC or nil
						end
						if aD.ParryTab then
							local by = bx(aD.ParryTab, "Right", "AutoParry Timing & Hooks")
							if by then
								if a0("AutoParryInput") and type(by.AddDropdown) == "function" then
									by:AddDropdown("AutoParryInput", {
										Values = { "Game Inputs", "Key Presses" },
										Default = 1,
										Multi = _F,
										Text = "Input Method",
										Callback = function(bz)
											be.Log("AutoParry", "Input mode set to:", bz)
										end,
									})
								end
								if a0("APCheckLookingAtTarget") and type(by.AddToggle) == "function" then
									by:AddToggle("APCheckLookingAtTarget", {
										Text = "Check Looking At Target",
										Default = _F,
										Callback = function(bz)
											be.Log("TargetFilter", "CheckLookingAtTarget:", bz)
										end,
									})
								end
								if a0("PingCompEnabled") and type(by.AddToggle) == "function" then
									by:AddToggle("PingCompEnabled", {
										Text = "Ping Compensation",
										Default = _T,
										Callback = function(bz)
											be.Log("PingComp", "Enabled:", bz)
										end,
									})
								end
								if a0("PingOffsetMs") and type(by.AddSlider) == "function" then
									by:AddSlider("PingOffsetMs", {
										Text = "Ping Bias (ms)",
										Default = 0,
										Min = -80,
										Max = 80,
										Rounding = 0,
										Callback = function(bz)
											be.Log("PingComp", "Offset ms:", bz)
										end,
									})
								end
								if a0("RepeatParryCount") and type(by.AddSlider) == "function" then
									by:AddSlider("RepeatParryCount", {
										Text = "Repeat Parry Count",
										Default = 2,
										Min = 1,
										Max = 8,
										Rounding = 0,
										Callback = function(bz)
											be.Log("ActionManager", "Repeat count:", bz)
										end,
									})
								end
								if a0("RepeatParryDelay") and type(by.AddSlider) == "function" then
									by:AddSlider("RepeatParryDelay", {
										Text = "Repeat Parry Delay",
										Default = 0.16,
										Min = 0.05,
										Max = 0.60,
										Rounding = 2,
										Callback = function(bz)
											be.Log("ActionManager", "Repeat delay:", bz)
										end,
									})
								end
								if a0("AutoParryDebug") and type(by.AddToggle) == "function" then
									by:AddToggle("AutoParryDebug", {
										Text = "AutoParry Debug Logs",
										Default = _F,
										Callback = function(bz)
											be.Log("AutoParry", "Debug logs:", bz)
										end,
									})
								end
								if a0("SilentMode") and type(by.AddToggle) == "function" then
									by:AddToggle("SilentMode", {
										Text = "Silent Output Mode",
										Default = be.Enabled,
										Callback = function(bz)
											be.Set(bz)
										end,
									})
								end
								if a0("ConfigMode") and type(by.AddDropdown) == "function" then
									by:AddDropdown("ConfigMode", {
										Values = { "Auto", "ap_config", "Default" },
										Default = 1,
										Multi = _F,
										Text = "Config Mode",
										Callback = function(bz)
											if bz == "Default" then
												bk.ResetToBuiltin()
											elseif bz == "ap_config" or bz == "Auto" then
												bk.LoadConfigFromDisk()
											end
										end,
									})
								end
								if a0("APHookWebhookURL") and type(by.AddInput) == "function" then
									by:AddInput("APHookWebhookURL", {
										Default = "",
										Numeric = _F,
										Finished = _T,
										Text = "Webhook Telemetry URL",
										Placeholder = "https://discord.com/api/webhooks/...",
										Callback = function(bz)
											be.Log("Hooks", "Webhook URL updated len=" .. _ts(#_ts(bz or "")))
										end,
									})
								end
								if a0("APHookEvery") and type(by.AddToggle) == "function" then
									by:AddToggle("APHookEvery", {
										Text = "Enable Periodic Webhook",
										Default = _F,
										Callback = function(bz)
											if bz then
												aV.SendWebhookTelemetry(
													"ABA AutoParry Connected",
													"Periodic telemetry enabled"
												)
											end
										end,
									})
								end
								if type(by.AddButton) == "function" then
									by:AddButton({
										Text = "Add Dev Timings",
										Func = function()
											bv.AddMissingDevTimings()
										end,
									})
									by:AddButton({
										Text = "Scan GC Combat Tables",
										Func = function()
											local bz = aV.ScanGCCombatTables(_T)
											a1("GC Scanner", _sf("Found %d combat tables", #bz), 3)
										end,
									})
									by:AddButton({
										Text = "Refresh Player Filter",
										Func = function()
											local bz = aC and aC.Options and aC.Options["TargetChosenPlayer"]
											if bz and type(bz.SetValues) == "function" then
												bz:SetValues(bn.GetPlayerList())
											end
											a1("TargetFilter", "Player list refreshed", 2)
										end,
									})
								end
							end
						end
						if aD.BuilderTab then
							local by = bx(aD.BuilderTab, "Right", "Builder Export & Logger Controls")
							if by then
								if a0("BuilderIgnoreSelf") and type(by.AddToggle) == "function" then
									by:AddToggle("BuilderIgnoreSelf", {
										Text = "Ignore Self Animations",
										Default = _T,
										Callback = function(bz)
											be.Log("AnimLogger", "IgnoreSelf:", bz)
										end,
									})
								end
								if a0("BuilderIgnoreNearby") and type(by.AddToggle) == "function" then
									by:AddToggle("BuilderIgnoreNearby", {
										Text = "Filter By Logger Range",
										Default = _F,
										Callback = function(bz)
											be.Log("AnimLogger", "FilterByRange:", bz)
										end,
									})
								end
								if a0("BuilderAnimVis") and type(by.AddToggle) == "function" then
									by:AddToggle("BuilderAnimVis", {
										Text = "Preview Hitbox Box",
										Default = _T,
										Callback = function(bz)
											if not bz then
												bv.StopPreview()
											end
										end,
									})
								end
								if a0("ListenerDistance") and type(by.AddSlider) == "function" then
									by:AddSlider("ListenerDistance", {
										Text = "FX / Proj Listener Distance",
										Default = 50,
										Min = 10,
										Max = 150,
										Rounding = 0,
										Callback = function(bz)
											be.Log("EffectLogger", "ListenerDistance:", bz)
										end,
									})
								end
								if a0("BuilderActionSelect") and type(by.AddDropdown) == "function" then
									by:AddDropdown("BuilderActionSelect", {
										Values = {
											"Parry",
											"NormalParry",
											"RepeatParry",
											"RepeatParry2",
											"JumpRepeat",
											"Roll",
											"JumpDash",
										},
										Default = 1,
										Multi = _F,
										Text = "Builder Action Type",
										Callback = function(bz)
											be.Log("Builder", "Action selected:", bz)
										end,
									})
								end
								if a0("BuilderSetName") and type(by.AddInput) == "function" then
									by:AddInput("BuilderSetName", {
										Default = "custom_aba",
										Numeric = _F,
										Finished = _T,
										Text = "Timing Set Name",
										Placeholder = "custom_aba",
										Callback = function(bz)
											be.Log("TimingDB", "Set name:", bz)
										end,
									})
								end
								if type(by.AddButton) == "function" then
									by:AddButton({
										Text = "Preview Anim & Hitbox",
										Func = function()
											local bz = aF("AnimIdInput", "")
											local bA = aF("StartSecSlider", 0.16)
											local ok, bB = bv.PreviewAnimation(bz, bA)
											if not ok then
												a1("Builder Preview", bB or "Failed", 3)
											end
										end,
									})
									by:AddButton({
										Text = "Save Entry & Hitbox",
										Func = function()
											local ok, bz, bA = bw.ValidateAnimId(aF("AnimIdInput", ""))
											if not ok then
												a1("Builder", bA, 3)
												return
											end
											local sx = _tn(aF("HitboxSizeX", 6.5)) or 6.5
											local sy = _tn(aF("HitboxSizeY", 6.5)) or 6.5
											local sz = _tn(aF("HitboxSizeZ", 6.5)) or 6.5
											local bB = _tn(aF("StartSecSlider", 0.16)) or 0.16
											local bC = _tn(aF("HoldSecSlider", 0.25)) or 0.25
											local bD = _ts(aF("BuilderActionSelect", "Parry"))
											local bE = bv.ResolveAnimName(bz, nil)
											bu.SaveHitbox(bz, bE, _vn(0, 0, -3.2), _vn(sx, sy, sz), bB, bC)
											bv.AddEntry({
												AnimId = bz,
												Name = bE,
												ResolvedName = bE,
												StartSec = bB,
												Hold = bC,
												Action = bD,
												Hitbox = { offset = { 0, 0, -3.2 }, size = { sx, sy, sz } },
												IsEffect = _F,
												IsNew = _T,
											})
											a1("Builder", "Saved timing & hitbox for " .. bz, 3)
										end,
									})
									by:AddButton({
										Text = "Export timings_module.lua",
										Func = function()
											bv.MergeSessionToConfig()
											local bz, bA = bv.SaveTimingsModule()
											if bz then
												a1("Builder Export", _sf("Wrote %d timings to %s", bA, bz), 4)
											else
												a1("Builder Export", "Executor writefile unavailable", 3)
											end
										end,
									})
									by:AddButton({
										Text = "Save Timing Set JSON",
										Func = function()
											local bz = _ts(aF("BuilderSetName", "custom_aba"))
											if bk.SaveSet(bz) then
												a1("TimingDB", "Saved set: " .. bz, 3)
											else
												a1("TimingDB", "Failed to save set", 3)
											end
										end,
									})
								end
							end
						end
						if aD.DefenseTab then
							local by = bx(aD.DefenseTab, "Right", "Projectile Redirects & Assists")
							if by then
								if a0("GaaraTsunamiRedirect") and type(by.AddToggle) == "function" then
									by:AddToggle("GaaraTsunamiRedirect", {
										Text = "Gaara Tsunami Redirect",
										Default = _F,
										Callback = function(bz)
											be.Log("Redirect", "GaaraTsunami:", bz)
										end,
									})
								end
								if a0("BakugoRedirect") and type(by.AddToggle) == "function" then
									by:AddToggle("BakugoRedirect", {
										Text = "Bakugo Projectile Redirect",
										Default = _F,
										Callback = function(bz)
											be.Log("Redirect", "Bakugo:", bz)
										end,
									})
								end
								if a0("GojoBlueRedirect") and type(by.AddToggle) == "function" then
									by:AddToggle("GojoBlueRedirect", {
										Text = "Gojo Blue Redirect",
										Default = _F,
										Callback = function(bz)
											be.Log("Redirect", "GojoBlue:", bz)
										end,
									})
								end
								if a0("RaidenBladeRedirect") and type(by.AddToggle) == "function" then
									by:AddToggle("RaidenBladeRedirect", {
										Text = "Raiden Blade Redirect",
										Default = _F,
										Callback = function(bz)
											be.Log("Redirect", "RaidenBlade:", bz)
										end,
									})
								end
								if a0("NanamiAuto2") and type(by.AddToggle) == "function" then
									by:AddToggle("NanamiAuto2", {
										Text = "Nanami Auto 7:3 Timing",
										Default = _F,
										Callback = function(bz)
											be.Log("Assist", "NanamiAuto2:", bz)
										end,
									})
								end
							end
						end
						local by = 0
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, function(dt)
								if S.Unloaded then
									return
								end
								aE("AutoParryStep", bt.Step, dt)
								aE("DefenseExtStep", aX.Step, dt)
								if aF("APHookEvery", _F) and (os.clock() - by) >= 30 then
									by = os.clock()
									aE(
										"WebhookTelemetry",
										aV.SendWebhookTelemetry,
										"ABA Periodic Report",
										"Active AutoParry session"
									)
								end
							end)
						end
						if type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, function(bz)
								if S.Unloaded then
									return
								end
								aE("HitboxVisualizerStep", bq.Step)
							end)
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								aV.State.AutoParryHoldLock = _F
								if aV.State.ActiveBlockState then
									_pc(aW.SendBlock, _F)
								end
								_pc(bq.Cleanup)
								_pc(bv.StopPreview)
								_pc(aX.Cleanup)
								_pc(function()
									bd:DoCleaning()
								end)
								_pc(aV.RestoreNamecallHook)
								for bz in _pr(aV.State.FunctionHooks) do
									_pc(aV.RestoreFunctionHook, bz)
								end
								for _, bz in _ip(aY) do
									_pc(function()
										if bz and bz.Connected then
											bz:Disconnect()
										end
									end)
								end
								table.clear(aY)
							end)
						end
					end
					return { ParryExt = aU, HooksExt = aV, RemotesExt = aW, DefenseExt = aX }
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					if type(aB) ~= "table" then
						return
					end
					local aC = aB.Library
					local aD = aB.Tabs or {}
					local S = aB.S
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
					aB.S = S
					local aE = aB.State or S.State
					local aF = aB.Helpers or {}
					local aG = aB.Combat or {}
					local aH = aB.AutoPlay or {}
					local aI = aB.AutoPlayExt or {}
					aB.State = aE
					aB.Helpers = aF
					aB.Combat = aG
					aB.AutoPlay = aH
					aB.AutoPlayExt = aI
					local aJ = aB.safeCall
						or function(aK, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aL, aM = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:ABA:Mod02] " .. _ts(aK) .. ": " .. _ts(aL))
							end
							return ok, aL, aM
						end
					local function aK(aL)
						if game and type(game.GetService) == "function" then
							local ok, aM = _pc(game.GetService, game, aL)
							if ok then
								return aM
							end
						end
						return nil
					end
					local aL = aB.Players or aK("Players")
					local aM = aB.RunService or aK("RunService")
					local aN = aB.UserInputService or aK("UserInputService")
					local aO = aB.VirtualInputManager or aK("VirtualInputManager")
					local aP = aB.VirtualUser or aK("VirtualUser")
					local aQ = aB.GuiService or aK("GuiService")
					local aR = aB.HttpService or aK("HttpService")
					local aS = aB.ReplicatedStorage or aK("ReplicatedStorage")
					local aT = aB.LocalPlayer or (aL and aL.LocalPlayer)
					local M2 = S.State.Mod02
					if type(M2) ~= "table" then
						M2 = {}
						S.State.Mod02 = M2
					end
					M2.Connections = M2.Connections or {}
					M2.HeldKeys = M2.HeldKeys or {}
					M2.MacroGen = M2.MacroGen or 0
					M2.MacroActive = M2.MacroActive or _F
					M2.MacroLabel = M2.MacroLabel or ""
					M2.ComboActive = M2.ComboActive or _F
					M2.ComboGen = M2.ComboGen or 0
					M2.AssistCooldowns = M2.AssistCooldowns or {}
					M2.OsuHistory = M2.OsuHistory or {}
					M2.Headride = M2.Headride
						or { active = _F, target = nil, savedAutoRotate = nil, height = 3, range = 20, glide = _F }
					M2.FSM = M2.FSM
						or {
							state = "Idle",
							previousState = "Idle",
							stateEnteredAt = 0,
							lastStepAt = 0,
							lastAcquireAt = 0,
							lastStarterAt = 0,
							lastComboAt = 0,
							lastDashAt = 0,
							lastJumpAt = 0,
							lastAwakeningAt = 0,
							lastStrafeFlipAt = 0,
							strafeDir = 1,
							detectedCharacter = "Default",
							activeCharacter = "Default",
							target = nil,
							targetName = "None",
							targetDist = 0,
							comboCount = 0,
							lastTransitionReason = "Initialized",
							lastComboStyle = "None",
						}
					M2.Labels = M2.Labels or {}
					M2.MoveCache = M2.MoveCache or {}
					local function aU()
						return os.clock()
					end
					local function aV(aW, aX)
						if type(aB.getFlag) == "function" then
							local v = aB.getFlag(aW, nil)
							if v ~= nil then
								return v
							end
						end
						if aC and type(aC.Options) == "table" and aC.Options[aW] ~= nil then
							local aY = aC.Options[aW]
							if type(aY) == "table" and aY.Value ~= nil then
								return aY.Value
							end
							return aY
						end
						if aC and type(aC.Toggles) == "table" and aC.Toggles[aW] ~= nil then
							local aY = aC.Toggles[aW]
							if type(aY) == "table" and aY.Value ~= nil then
								return aY.Value
							end
							return aY
						end
						if aE[aW] ~= nil then
							return aE[aW]
						end
						return aX
					end
					local function aW(aX, aY)
						aE[aX] = aY
						if aC and type(aC.Options) == "table" and aC.Options[aX] ~= nil then
							local aZ = aC.Options[aX]
							if type(aZ) == "table" and type(aZ.SetValue) == "function" and aZ.Value ~= aY then
								_pc(aZ.SetValue, aZ, aY)
							end
						elseif aC and type(aC.Toggles) == "table" and aC.Toggles[aX] ~= nil then
							local aZ = aC.Toggles[aX]
							if type(aZ) == "table" and type(aZ.SetValue) == "function" and aZ.Value ~= aY then
								_pc(aZ.SetValue, aZ, aY)
							end
						end
					end
					local function aX(aY)
						if not aC or type(aC.Options) ~= "table" then
							return _F
						end
						return aC.Options[aY] == nil and (not aC.Toggles or aC.Toggles[aY] == nil)
					end
					local function aY(aZ, a0, a1)
						if aC and type(aC.Notify) == "function" then
							_pc(
								aC.Notify,
								aC,
								{ Title = _ts(aZ or "Auto Play"), Description = _ts(a0 or ""), Time = _tn(a1) or 3 }
							)
						end
					end
					local function aZ(a0, a1)
						if M2.Connections[a0] then
							_pc(function()
								M2.Connections[a0]:Disconnect()
							end)
							M2.Connections[a0] = nil
						end
						if a1 then
							M2.Connections[a0] = a1
						end
						return a1
					end
					local function a0(a1)
						local a2 = M2.Connections[a1]
						if a2 then
							_pc(function()
								a2:Disconnect()
							end)
							M2.Connections[a1] = nil
						end
					end
					local function a1(a2)
						local a3 = a2
						if a3 == nil and aT then
							a3 = aT.Character
						end
						if not a3 then
							return nil, nil, nil, nil
						end
						local a4 = a3:FindFirstChild("HumanoidRootPart")
						local a5 = a3:FindFirstChildOfClass("Humanoid")
						local a6 = a3:FindFirstChild("Head")
						return a3, a4, a5, a6
					end
					local function a2()
						if not aT then
							return nil
						end
						return aT:FindFirstChild("PlayerGui")
					end
					local function a3()
						if not aT then
							return nil
						end
						return aT:FindFirstChild("Backpack")
					end
					local a4 = aB.MACRO_KEYCODES
						or {
							W = Enum.KeyCode.W,
							A = Enum.KeyCode.A,
							S = Enum.KeyCode.S,
							D = Enum.KeyCode.D,
							Q = Enum.KeyCode.Q,
							Space = Enum.KeyCode.Space,
							One = Enum.KeyCode.One,
							Two = Enum.KeyCode.Two,
							Three = Enum.KeyCode.Three,
							Four = Enum.KeyCode.Four,
							RightShift = Enum.KeyCode.RightShift,
						}
					a4.E = a4.E or Enum.KeyCode.E
					a4.F = a4.F or Enum.KeyCode.F
					a4.G = a4.G or Enum.KeyCode.G
					a4.R = a4.R or Enum.KeyCode.R
					a4.LeftShift = a4.LeftShift or Enum.KeyCode.LeftShift
					local a5 = {
						now = aU,
						getFlag = aV,
						setFlagValue = aW,
						flagAvailable = aX,
						notify = aY,
						trackConnection = aZ,
						disconnectTracked = a0,
						getCharParts = a1,
						getPlayerGui = a2,
						getBackpack = a3,
					}
					local a6 = {}
					do
						local a7 = {
							["Tengen"] = '["=0.7004","Three+","=0.0939","Three-","=0.3594","m1+","=0.9743","Space+","=0.3655","Space-","=0.0316","m1-","=0.4244","Space+","=0.0344","Three+","=0.0071","m1+","=0.0674","Space-","=0.0169","Three-","=0.0385","m1-","=0.0214","Three+","=0.0731","Three-","=0.1003","W+","=0.2621","m1+","=0.0680","Space+","=0.0532","Three+","=0.0150","m1-","=0.0886","Three-","=0.0829","W-","=0.1264","m1+","=1.7600","Three+","=0.1134","Three-","=0.0504","m1-","=0.1046","Space-","=0.0006","W+","=0.4559","m1+","=0.1022","Space+","=0.0111","m1-","=0.2681","W-","=0.0208","m1+","=0.2045","W+","=0.3344","W-","=0.2084","W+","=0.1453","W-","=0.5589","Space-","=0.3765","m1-","=0.4139","Two+","=0.0811","Two-","=0.0943","W+","=0.6342","W-"]',
							["Kokushibo"] = '["=2.9378","Three+","=0.0955","Three-","=0.5162","m1+","=0.1880","W+","=0.1710","W-","=0.7784","Two+","=0.1010","m1-","=0.0242","Two-","=0.4803","m1+","=0.0950","m1-","=0.5516","m1+","=1.1781","One+","=0.0768","m1-","=0.0332","One-","=0.0854","One+","=0.0998","One-","=0.8910","m1+","=1.4658","Space+","=0.3841","Space-","=0.0599","m1-","=0.5739","Three+","=0.0999","Three-","=0.7015","W+","=1.0523","m1+","=0.0061","W-","=1.6610","m1-"]',
							["Natsu"] = '["=0.4034","W+","=0.1207","W-","=0.3170","m1+","=0.7707","Space+","=0.6264","Space-","=0.0078","m1-","=0.2906","m1+","=0.1125","m1-","=0.0503","m1+","=0.0923","m1-","=0.0781","Two+","=0.0925","Two-","=0.4373","m1+","=0.0916","m1-","=0.6243","W+","=0.1542","m1+","=0.0670","W-","=0.9095","Space+","=0.3656","m1-","=0.0453","Space-","=0.5004","m1+","=0.1166","m1-","=0.0497","W+","=0.4787","Four+","=0.1127","Four-","=0.1579","W-","=0.1334","W+","=0.0877","W-","=1.1331","m1+","=0.0836","m1-","=0.5664","W+","=0.2620","Q+","=0.0918","Q-","=0.0004","m1+","=0.6869","W-","=0.2547","Space+","=0.4741","Space-","=0.0048","m1-","=0.4743","m1+","=0.1380","m1-","=0.2792","W+","=0.2078","W-","=0.0623","W+","=0.1295","W-","=0.0629","W+","=0.0298","One+","=0.0788","W-","=0.0079","One-","=0.1368","W+","=0.1011","W-"]',
							["Hiei"] = '["=0.5248","m1+","=0.8755","Space+","=0.1813","Four+","=0.0676","m1-","=0.0113","Four-","=0.0331","Space-","=0.7563","m1+","=0.4841","m1-","=0.2948","W+","=0.1346","Two+","=0.1200","Two-","=0.0506","W-","=0.0905","W+","=0.0400","W-","=0.5954","m1+","=0.0698","A+","=0.0547","A-","=0.8010","W+","=0.0693","Space+","=0.0343","W-","=0.3060","m1-","=0.0236","Space-","=0.5904","m1+","=0.4078","m1-","=0.2525","W+","=0.3141","W-","=0.1447","One+","=0.0866","One-","=0.7795","D+","=0.0394","D-"]',
							["Gin"] = '["=0.2317","m1+","=0.9075","Space+","=0.2767","m1-","=0.0384","Space-","=0.6162","m1+","=0.3845","m1-","=0.2506","Four+","=0.1339","Four-","=0.5103","W+","=0.4062","W-","=0.0008","m1+","=0.6046","W+","=0.2455","D+","=0.0675","W-","=0.0313","D-","=0.2501","m1-","=0.0299","Three+","=0.1355","Three-","=0.2388","W+","=0.1948","W-","=0.2456","Two+","=0.0948","Two-","=0.1056","Two+","=0.0792","Two-","=0.0708","Two+","=0.0755","Two-","=0.0832","Two+","=0.0519","Two-","=0.0695","Two+","=0.0697","Two-"]',
							["Jonathan Joestar"] = '["=0.3760","m1+","=0.8758","Space+","=0.2450","Four+","=0.0304","m1-","=0.1991","Four-","=0.7346","m1+","=1.2755","Space-","=0.4097","m1-","=0.2865","Three+","=0.1734","Three-","=0.0957","W+","=0.4402","W-","=0.3551","m1+","=0.9340","Space+","=0.1951","Two+","=0.0361","m1-","=0.0936","Two-","=0.9622","m1+","=1.2844","S+","=0.0022","m1-","=0.0791","Space-","=0.0514","Q+","=0.1163","Q-"]',
							["Geto"] = '["=0.9317","m1+","=0.9337","Space+","=0.1796","Four+","=0.0598","m1-","=0.0070","Space-","=0.0286","Four-","=0.7199","Space+","=0.2593","D+","=0.0014","m1+","=0.2030","D-","=1.0144","Space-","=0.2366","One+","=0.1294","m1-","=0.0145","One-","=0.0622","m1+","=0.0277","One+","=0.0463","One-","=0.0094","m1-","=0.0619","m1+","=0.0991","m1-","=0.0905","m1+","=0.0743","m1-","=0.9750","m1+","=0.1150","m1-","=1.0886","m1+","=0.9425","Space+","=0.3377","Space-","=0.0267","m1-","=0.4842","m1+","=0.0609","Three+","=0.0541","m1-","=0.0193","Three-","=1.8816","S+","=0.2542","Q+","=0.0944","Q-","=0.0800","Q+","=0.0693","Q-","=0.0917","Q+","=0.0301","Q-","=0.0705","m1+","=0.5639","S-","=0.3405","Space+","=0.0469","A+","=0.2573","A-","=0.0534","Space-","=0.0011","m1-","=0.4955","m1+","=0.0057","Two+","=0.0647","Two-","=0.0211","m1-","=0.4939","W+","=0.2149","W-","=0.2495","W+","=0.1398","W-","=0.4309","A+","=0.0838","A-"]',
							["Yusuke"] = '["=0.2391","m1+","=0.9231","Space+","=0.1967","One+","=0.0011","m1-","=0.1234","One-","=0.8656","m1+","=1.3663","Space-","=0.4454","m1-","=0.4634","W+","=0.1262","Three+","=0.1280","Three-","=0.2407","W-"]',
							["Gray"] = '["=0.3996","m1+","=0.8811","Space+","=0.3503","Space-","=0.0434","m1-","=0.5168","m1+","=0.0481","Four+","=0.0566","m1-","=0.0292","Four-","=2.6855","m1+","=1.4150","Two+","=0.0698","m1-","=0.0146","Two-"]',
							["Akaza"] = '["=1.2290","m1+","=0.9147","Space+","=0.3544","m1-","=0.0059","Space-","=0.4200","Three+","=0.1087","Three-","=0.3346","Space+","=0.1319","m1+","=1.3923","Space-","=0.1768","m1-","=0.2342","Four+","=0.1002","Four-","=1.0966","m1+","=0.9140","Space+","=0.1612","W+","=0.2141","Space-","=0.0099","m1-","=0.0401","W-","=0.3402","One+","=0.1256","One-"]',
							["Rengoku"] = '["=0.9597","m1+","=1.2144","Four+","=0.0952","m1-","=0.0550","Four-","=0.5496","Space+","=0.3461","m1+","=0.0287","W+","=1.1961","W-","=0.2788","m1-","=0.1410","Space-","=0.2648","Two+","=0.1858","Two-","=0.2886","W+","=0.2509","Q+","=0.0578","m1+","=0.0054","Space+","=0.0705","Q-","=1.3855","One+","=0.0909","One-","=0.0601","One+","=0.0196","m1-","=0.0711","One-","=0.0007","Space-","=0.3481","W-","=3.2156","RightShift+","=0.0936","RightShift-"]',
							["Tanjiro"] = '["=0.1483","W+","=0.1459","m1+","=0.1248","W-","=0.3102","W+","=0.1439","W-","=0.2804","Space+","=0.3559","m1-","=0.0050","Two+","=0.1297","Two-","=0.6204","W+","=0.1311","m1+","=0.1782","W-","=0.3202","W+","=0.1844","W-","=0.2409","S+","=0.3109","Space-","=0.1151","S-","=0.0796","S+","=0.3426","m1-","=0.2267","One+","=0.1102","S-","=0.0297","One-","=0.1892","W+","=0.2755","W-","=0.1449","S+","=0.3428","m1+","=0.5657","S-","=0.8123","Four+","=0.0639","W+","=0.0532","Four-","=0.0779","Four+","=0.0900","Four-","=0.0687","m1-","=0.0897","W-"]',
							["Denji"] = '["=0.7241","m1+","=0.9425","Space+","=0.3994","m1-","=0.0120","Space-","=0.3589","m1+","=0.1002","m1-","=0.0616","m1+","=0.1045","m1-","=0.0797","W+","=0.4443","W-","=0.2346","Two+","=0.0950","Two-","=0.2752","W+","=0.1128","W-","=0.6708","W+","=0.0499","m1+","=0.5461","W-","=0.3584","Space+","=0.5784","Space-","=0.0167","m1-","=0.1000","W+","=0.2471","m1+","=0.1203","m1-","=0.0496","m1+","=0.1118","m1-","=0.5915","One+","=0.1133","One-","=0.1329","W-","=1.3305","m1+","=0.7940","Space+","=0.6796","Space-","=0.0453","m1-","=0.2047","m1+","=0.1291","m1-","=0.0083","W+","=0.0380","m1+","=0.1245","m1-","=0.4116","W-","=0.0424","W+","=0.1291","Four+","=0.0999","Four-","=0.0956","W-","=0.6007","W+","=0.4284","Three+","=0.0955","Three-","=0.6926","W-"]',
							["Misaka"] = '["=0.4407","m1+","=0.8592","Space+","=0.4272","Space-","=0.0436","m1-","=0.3785","m1+","=0.4001","m1-","=0.3698","Two+","=0.0954","Two-","=0.7017","Space+","=0.1137","m1+","=1.3897","One+","=0.0794","One-","=0.0361","Space-","=0.0006","m1-"]',
							["Shinji"] = '["=0.1675","m1+","=0.8694","Space+","=0.3129","Space-","=0.0603","m1-","=0.4312","m1+","=0.0352","Three+","=0.0689","Three-","=0.0244","m1-","=0.6801","W+","=0.3080","W-","=0.3310","m1+","=1.2727","Space+","=0.1725","Four+","=0.0938","Four-","=0.0184","Space-","=0.0056","m1-","=0.1094","m1+","=0.1212","m1-","=0.0997","m1+","=0.1271","m1-","=0.0715","m1+","=0.1330","m1-"]',
							["Accelerator"] = '["=0.3696","m1+","=1.0547","One+","=0.0270","m1-","=0.0533","One-","=0.8962","m1+","=0.3528","S+","=0.0951","S-","=0.4850","Space+","=0.3259","Space-","=0.0098","m1-","=0.5108","m1+","=0.0803","Two+","=0.0491","m1-","=0.0459","Two-","=1.3154","W+","=0.1625","W-","=0.0007","m1+","=0.7285","W+","=0.0818","W-","=0.0550","Space+","=0.3297","Space-","=0.0406","m1-","=0.5547","m1+","=0.0802","Three+","=0.0361","m1-","=0.0597","Three-","=0.6041","W+","=0.6757","W-","=0.2394","m1+","=0.1363","m1-","=0.9283","m1+","=1.6694","m1-"]',
							["Gojo"] = '["=0.3145","m1+","=0.1441","m1-","=0.2366","m1+","=0.1443","m1-","=0.2497","W+","=0.0151","m1+","=0.1152","W-","=0.0252","m1-","=0.2196","Space+","=0.0361","m1+","=0.1846","m1-","=0.0620","Space-","=0.2281","W+","=0.2083","m1+","=0.1702","m1-","=0.0467","W-","=0.2286","Three+","=0.1359","Three-","=0.3237","W+","=0.1817","Q+","=0.1888","Q-","=0.2780","Three+","=0.0934","Three-","=0.7134","m1+","=0.2129","m1-","=0.0087","W-","=0.1876","m1+","=0.2020","m1-","=0.2144","m1+","=0.1545","m1-","=0.0411","Space+","=0.1299","m1+","=0.2361","W+","=0.0206","m1-","=0.0050","Space-","=0.1426","Four+","=0.0856","Four-","=0.5499","Space+","=0.0864","m1+","=0.0341","W-","=1.6057","One+","=0.1135","One-","=0.0606","One+","=0.0849","m1-","=0.0094","One-","=0.0486","Space-","=0.8659","S+","=0.3094","Q+","=0.1062","Q-","=0.1007","Q+","=0.0939","Q-","=0.3692","S-"]',
							["Byakuya"] = '["=0.6903","m1+","=1.2309","Two+","=0.0007","m1-","=0.1278","Two-","=1.2946","m1+","=0.6509","W+","=0.0902","W-","=0.9692","Space+","=0.1695","Four+","=0.0849","Four-","=0.0062","m1-","=0.0597","Space-","=0.9597","m1+","=0.1103","m1-","=0.3430","One+","=0.0916","One-","=0.0655","One+","=0.0243","W+","=0.0796","One-","=0.0452","One+","=0.1002","One-","=0.0946","W-","=0.1152","W+","=0.1146","W-"]',
							["PTS Ichigo"] = '["=0.3543","m1+","=0.8587","Space+","=0.3745","Space-","=0.0153","m1-","=0.5307","m1+","=0.3743","m1-","=0.2704","W+","=0.1211","Three+","=0.1433","Three-","=0.0714","W-","=1.5948","m1+","=0.7829","m1-","=0.9130","m1+","=0.8957","Space+","=0.1791","One+","=0.0636","m1-","=0.0372","One-","=0.9931","m1+","=1.2747","Space-","=0.4207","m1-","=0.1861","W+","=0.1134","Two+","=0.1099","Two-","=0.5419","W-"]',
							["Kirito"] = '["=0.2674","m1+","=0.9405","Space+","=0.2906","m1-","=0.0205","Space-","=0.3595","W+","=0.1446","m1+","=0.3700","m1-","=0.3305","One+","=0.1659","One-","=0.0444","W-","=0.8105","m1+","=0.5739","W+","=0.1821","W-","=0.1736","W+","=0.1438","Four+","=0.1460","Four-","=0.0287","m1-","=0.2267","W-","=0.4380","Space+","=0.5548","m1+","=1.1225","Space-","=0.3684","m1-","=0.0746","W+","=0.6457","W-","=0.0653","Two+","=0.1213","Two-","=1.6830","m1+","=0.4395","m1-"]',
							["Rock Lee"] = '["=0.3339","m1+","=0.1388","m1-","=0.1952","m1+","=0.1705","m1-","=0.2105","m1+","=0.1333","m1-","=0.0610","Space+","=0.1458","m1+","=0.1497","m1-","=0.1389","Three+","=0.1347","Three-","=0.7005","m1+","=0.2363","m1-","=0.2241","m1+","=0.1789","m1-","=0.2554","m1+","=0.1593","m1-","=0.2259","m1+","=0.1612","m1-","=0.0532","Space-","=0.2103","m1+","=0.1449","m1-","=0.4815","W+","=0.0386","Three+","=0.0805","W-","=0.0197","Three-","=0.3451","W+","=0.1251","W-","=0.3085","m1+","=0.1963","W+","=0.1241","W-","=0.4420","W+","=0.0793","Space+","=0.2961","W-","=0.0789","m1-","=0.0954","Space-","=0.4511","m1+","=0.3311","m1-","=0.0576","W+","=0.0403","One+","=0.1785","One-","=0.0417","W-","=0.2934","W+","=0.3258","W-"]',
							["Jotaro"] = '["=0.1695","m1+","=0.1648","m1-","=0.2239","m1+","=0.2073","m1-","=0.2688","m1+","=0.1849","m1-","=0.1145","Space+","=0.1114","m1+","=0.1789","m1-","=0.2310","Four+","=0.1782","Four-","=0.7014","m1+","=0.2383","m1-","=0.2523","m1+","=0.1901","m1-","=0.2450","m1+","=0.1972","m1-","=0.2883","m1+","=0.1642","m1-","=0.0839","Space-","=0.1814","m1+","=0.0698","Three+","=0.0761","m1-","=0.0055","Three-","=0.0864","Three+","=0.0832","Three-","=0.0695","Three+","=0.0934","Three-","=0.7215","m1+","=0.2929","m1-","=0.1857","m1+","=0.2401","m1-","=0.2499","m1+","=0.1256","Space+","=0.0812","m1-","=0.2031","m1+","=0.1904","m1-","=0.0841","Two+","=0.0910","Two-","=0.0651","Two+","=0.0843","Two-","=0.0661","Two+","=0.0691","Two-","=0.1797","Two+","=0.0495","Two-","=0.2066","m1+","=1.2946","Space-","=0.0436","m1-","=0.2063","m1+","=0.2756","m1-","=0.2486","W+","=0.2053","W-","=0.1253","One+","=0.0895","One-"]',
							["Guts"] = '["=0.1207","m1+","=0.9929","One+","=0.1315","One-","=0.0826","m1-","=0.9533","m1+","=0.4540","m1-","=0.9147","m1+","=0.8656","Space+","=0.3459","Space-","=0.0899","m1-","=0.4098","m1+","=0.0586","Four+","=0.0853","Four-","=0.0115","m1-","=1.2249","W+","=0.1197","m1+","=0.0505","W-","=0.0869","W+","=0.1181","W-","=0.4139","W+","=0.1954","Space+","=0.2705","W-","=0.0874","Two+","=0.0560","m1-","=0.0341","Two-","=0.0766","Two+","=0.0845","Two-","=0.0910","Two+","=0.0751","Two-","=1.5458","Space-"]',
							["Yuji"] = '["=0.1690","m1+","=1.1203","Four+","=0.0795","m1-","=0.0259","Four-","=1.0701","m1+","=0.3516","m1-","=0.5316","W+","=0.1115","m1+","=0.2256","W-","=0.5189","Two+","=0.0943","m1-","=0.0155","Two-","=0.1046","Two+","=0.0510","Two-","=0.9323","Space+","=0.3423","m1+","=1.3695","One+","=0.0894","One-","=0.0754","m1-","=0.0067","One+","=0.0485","Space-","=0.0199","One-"]',
							["Rukia"] = '["=0.2202","m1+","=0.9411","Space+","=0.3798","m1-","=0.2847","Three+","=0.0941","Three-","=0.4817","m1+","=1.4041","Two+","=0.0909","Two-","=0.0099","m1-","=0.0835","Space-"]',
							["Rikka"] = '["=0.1500","m1+","=0.1400","m1-","=0.1500","m1+","=0.1400","m1-","=0.1500","m1+","=0.1400","m1-","=0.1200","Two+","=0.0800","Two-","=0.2200","One+","=0.0800","One-"]',
						}
						local a8 = {
							{
								key = "Gojo",
								flag = "Gojo120",
								group = "Jujutsu Kaisen",
								icon = "flame",
								keybind = Enum.KeyCode.F1,
								text = "Gojo",
								desc = "Automatically does Gojo 120 - 0 Combo",
							},
							{
								key = "Geto",
								flag = "GetoCombo",
								group = "Jujutsu Kaisen",
								icon = "flame",
								keybind = Enum.KeyCode.F2,
								text = "Geto",
								desc = "Automatically does Geto 120 - 0 Combo",
							},
							{
								key = "Yuji",
								flag = "YujiCombo",
								group = "Jujutsu Kaisen",
								icon = "flame",
								keybind = nil,
								text = "Yuji",
								desc = "Automatically does Yuji 120 - 0 Combo",
							},
							{
								key = "Gin",
								flag = "GinCombo",
								group = "Bleach",
								icon = "sword",
								keybind = Enum.KeyCode.F7,
								text = "Gin",
								desc = "Automatically does Gin 120 - 0 Combo",
							},
							{
								key = "Byakuya",
								flag = "ByakuyaCombo",
								group = "Bleach",
								icon = "sword",
								keybind = Enum.KeyCode.F8,
								text = "Byakuya",
								desc = "Automatically does Byakuya 120 - 0 Combo",
							},
							{
								key = "Shinji",
								flag = "ShinjiCombo",
								group = "Bleach",
								icon = "sword",
								keybind = nil,
								text = "Shinji",
								desc = "Automatically does Shinji 120 - 0 Combo",
							},
							{
								key = "Rukia",
								flag = "RukiaCombo",
								group = "Bleach",
								icon = "sword",
								keybind = nil,
								text = "Rukia",
								desc = "Automatically does Rukia 120 - 0 Combo",
							},
							{
								key = "PTS Ichigo",
								flag = "PTSIchigoCombo",
								group = "Bleach",
								icon = "sword",
								keybind = nil,
								text = "PTS Ichigo",
								desc = "Automatically does PTS Ichigo 120 - 0 Combo",
							},
							{
								key = "Jonathan Joestar",
								flag = "JonathanCombo",
								group = "JoJo",
								icon = "star",
								keybind = Enum.KeyCode.F9,
								text = "Jonathan Joestar",
								desc = "Automatically does Jonathan Joestar 120 - 0 Combo",
							},
							{
								key = "Jotaro",
								flag = "JotaroCombo",
								group = "JoJo",
								icon = "star",
								keybind = Enum.KeyCode.F10,
								text = "Jotaro",
								desc = "Automatically does Jotaro 120 - 0 Combo",
							},
							{
								key = "Rock Lee",
								flag = "RockLeeCombo",
								group = "Naruto",
								icon = "wind",
								keybind = Enum.KeyCode.F11,
								text = "Rock Lee",
								desc = "Automatically does Rock Lee 120 - 0 Combo",
							},
							{
								key = "Yusuke",
								flag = "YusukeCombo",
								group = "Yu Yu Hakusho",
								icon = "flame",
								keybind = nil,
								text = "Yusuke",
								desc = "Automatically does Yusuke 120 - 0 Combo",
							},
							{
								key = "Hiei",
								flag = "HieiCombo",
								group = "Yu Yu Hakusho",
								icon = "flame",
								keybind = nil,
								text = "Hiei",
								desc = "Automatically does Hiei 120 - 0 Combo",
							},
							{
								key = "Natsu",
								flag = "NatsuCombo",
								group = "Fairy Tail",
								icon = "sparkles",
								keybind = nil,
								text = "Natsu",
								desc = "Automatically does Natsu 120 - 0 Combo",
							},
							{
								key = "Gray",
								flag = "GrayCombo",
								group = "Fairy Tail",
								icon = "sparkles",
								keybind = nil,
								text = "Gray",
								desc = "Automatically does Gray 120 - 0 Combo",
							},
							{
								key = "Accelerator",
								flag = "AcceleratorCombo",
								group = "Misc",
								icon = "more-horizontal",
								keybind = Enum.KeyCode.F12,
								text = "Accelerator",
								desc = "Automatically does Accelerator 120 - 0 Combo",
							},
							{
								key = "Misaka",
								flag = "MisakaCombo",
								group = "Misc",
								icon = "more-horizontal",
								keybind = Enum.KeyCode.F13,
								text = "Misaka",
								desc = "Automatically does Misaka 120 - 0 Combo",
							},
							{
								key = "Rikka",
								flag = "RikkaCombo",
								group = "Misc",
								icon = "more-horizontal",
								keybind = Enum.KeyCode.F15,
								text = "Rikka (Combo Starter)",
								desc = "Automatically does Rikka combo starter",
							},
							{
								key = "Denji",
								flag = "DenjiCombo",
								group = "Misc",
								icon = "more-horizontal",
								keybind = nil,
								text = "Denji",
								desc = "Automatically does Denji 120 - 0 Combo",
							},
							{
								key = "Guts",
								flag = "GutsCombo",
								group = "Misc",
								icon = "more-horizontal",
								keybind = nil,
								text = "Guts",
								desc = "Automatically does Guts 120 - 0 Combo",
							},
							{
								key = "Tanjiro",
								flag = "TanjiroCombo",
								group = "Demon Slayer",
								icon = "sword",
								keybind = nil,
								text = "Tanjiro",
								desc = "Automatically does Tanjiro 120 - 0 Combo",
							},
							{
								key = "Rengoku",
								flag = "RengokuCombo",
								group = "Demon Slayer",
								icon = "sword",
								keybind = nil,
								text = "Rengoku",
								desc = "Automatically does Rengoku 120 - 0 Combo",
							},
							{
								key = "Tengen",
								flag = "TengenCombo",
								group = "Demon Slayer",
								icon = "sword",
								keybind = nil,
								text = "Tengen",
								desc = "Automatically does Tengen 120 - 0 Combo",
							},
							{
								key = "Kokushibo",
								flag = "KokushiboCombo",
								group = "Demon Slayer",
								icon = "sword",
								keybind = nil,
								text = "Kokushibo",
								desc = "Automatically does Kokushibo 120 - 0 Combo",
							},
							{
								key = "Akaza",
								flag = "AkazaCombo",
								group = "Demon Slayer",
								icon = "sword",
								keybind = nil,
								text = "Akaza",
								desc = "Automatically does Akaza 120 - 0 Combo",
							},
							{
								key = "Kirito",
								flag = "KiritoCombo",
								group = "Sword Art Online",
								icon = "sword",
								keybind = nil,
								text = "Kirito",
								desc = "Automatically does Kirito 120 - 0 Combo",
							},
						}
						aB.COMBO_MACROS = aB.COMBO_MACROS or {}
						for a9, a_ in _pr(a7) do
							aB.COMBO_MACROS[a9] = a_
						end
						function a6.parseJson(a9)
							if type(a9) == "table" then
								return a9
							end
							if type(a9) ~= "string" or a9 == "" then
								return {}
							end
							if aR then
								local ok, a_ = _pc(aR.JSONDecode, aR, a9)
								if ok and type(a_) == "table" then
									return a_
								end
							end
							local a_ = {}
							for ba in a9:gmatch('"([^"]+)"') do
								_tin(a_, ba)
							end
							return a_
						end
						function a6.compileSteps(a9)
							local a_ = {}
							local ba = 0
							local bc = 0
							local bd = 0
							local be = {}
							local bg = {}
							for _, bh in _ip(a9) do
								local bi = _ts(bh)
								if bi:sub(1, 1) == "=" then
									local bj = _tn(bi:sub(2)) or 0
									if bj > 0 then
										ba += bj
										_tin(a_, { kind = "wait", delay = bj, token = bi })
									end
								elseif bi == "m1+" or bi == "m1-" then
									local bj = (bi == "m1+")
									if bj then
										bc += 1
									end
									_tin(a_, { kind = "mouse1", down = bj, token = bi })
								elseif bi == "m2+" or bi == "m2-" then
									_tin(a_, { kind = "mouse2", down = (bi == "m2+"), token = bi })
								else
									local op = bi:sub(-1)
									local bj = bi:sub(1, -2)
									if op == "+" or op == "-" then
										if bj == "Space" and op == "+" then
											bd += 1
										elseif
											(bj == "One" or bj == "Two" or bj == "Three" or bj == "Four")
											and op == "+"
										then
											if not bg[bj] then
												bg[bj] = _T
												_tin(be, bj)
											end
										end
										_tin(
											a_,
											{ kind = "key", key = bj, keyCode = a4[bj], down = (op == "+"), token = bi }
										)
									end
								end
							end
							return { steps = a_, totalDuration = ba, m1Count = bc, jumpCount = bd, skillsUsed = be }
						end
						local a9 = {}
						local a_ = {}
						for _, ba in _ip(a8) do
							local bc = a7[ba.key]
							local bd = a6.parseJson(bc)
							local be = a6.compileSteps(bd)
							local bg = {
								key = ba.key,
								flag = ba.flag,
								group = ba.group,
								icon = ba.icon,
								keybind = ba.keybind,
								text = ba.text,
								desc = ba.desc,
								json = bc,
								tokens = bd,
								steps = be.steps,
								totalDuration = be.totalDuration,
								m1Count = be.m1Count,
								jumpCount = be.jumpCount,
								skillsUsed = be.skillsUsed,
							}
							a9[ba.key] = bg
							a_[ba.flag] = bg
						end
						a6.RAW = a7
						a6.Catalog = a8
						a6.Registry = a9
						a6.FlagToMacro = a_
						function a6.getByCharacter(ba)
							if type(ba) ~= "string" then
								return nil
							end
							if a9[ba] then
								return a9[ba]
							end
							local bc = ba:lower()
							for k, bd in _pr(a9) do
								if k:lower() == bc or bc:find(k:lower(), 1, _T) then
									return bd
								end
							end
							return nil
						end
						function a6.getAvailableNames()
							local ba = {}
							for k in _pr(aB.COMBO_MACROS) do
								_tin(ba, k)
							end
							table.sort(ba)
							return ba
						end
					end
					local a7 = {}
					do
						local function a8(a9, a_, ba, bc)
							bc = bc or {}
							return {
								slot = a9,
								key = ({ "One", "Two", "Three", "Four" })[a9] or "One",
								name = a_,
								toolName = bc.toolName or a_,
								range = ba or 14,
								cooldown = bc.cooldown or 12,
								startup = bc.startup or 0.16,
								active = bc.active or 0.28,
								recovery = bc.recovery or 0.18,
								air = bc.air == _T,
								neutral = bc.neutral == _T,
								guardBreak = bc.guardBreak == _T,
								isStarter = bc.isStarter == _T,
								isExtender = bc.isExtender == _T,
								isFinisher = bc.isFinisher == _T,
								comboFollowup = bc.comboFollowup,
							}
						end
						local function a9(a_)
							local m1 = a_.m1 or {}
							local ba = a_.ladder or {}
							local dt = a_.downtilt or {}
							local ut = a_.uptilt or {}
							local bc = a_.awakening or {}
							local bd = a_.spacing or {}
							return {
								id = a_.id,
								name = a_.name,
								universe = a_.universe or "Other",
								aliases = a_.aliases or { a_.name },
								toolHints = a_.toolHints or {},
								macroKey = a_.macroKey,
								archetype = a_.archetype or "Rushdown",
								m1 = {
									swingInterval = m1.swingInterval or 0.19,
									startSec = m1.startSec or 0.08,
									activeHold = m1.activeHold or 0.05,
									recovery = m1.recovery or 0.22,
									reach = m1.reach or 7.5,
									comboHits = m1.comboHits or 5,
									resetWindow = m1.resetWindow or 0.65,
									airExtendable = m1.airExtendable ~= _F,
									fifthHitKnockback = m1.fifthHitKnockback ~= _F,
								},
								ladder = {
									triggerAfterHit = ba.triggerAfterHit or 4,
									preJumpDelay = ba.preJumpDelay or 0.09,
									jumpHold = ba.jumpHold or 0.34,
									airM1Delay = ba.airM1Delay or 0.14,
									airExtenderSlot = ba.airExtenderSlot,
									airFinisherSlot = ba.airFinisherSlot,
									idealHeight = ba.idealHeight or 8.5,
								},
								downtilt = {
									triggerAfterHit = dt.triggerAfterHit or 3,
									holdS = dt.holdS or 0.14,
									delayBeforeM1 = dt.delayBeforeM1 or 0.06,
									bounceWait = dt.bounceWait or 0.24,
									followupDash = dt.followupDash ~= _F,
									followupSkillSlot = dt.followupSkillSlot,
								},
								uptilt = {
									triggerAfterHit = ut.triggerAfterHit or 3,
									holdSpace = ut.holdSpace or 0.16,
									delayBeforeM1 = ut.delayBeforeM1 or 0.05,
									chaseJumpDelay = ut.chaseJumpDelay or 0.20,
									followupSkillSlot = ut.followupSkillSlot,
								},
								awakening = {
									modeRemoteArg = bc.modeRemoteArg or "UseMode",
									modeTag = bc.modeTag or "Awakened",
									transformDuration = bc.transformDuration or 1.45,
									extendStyle = bc.extendStyle or "Ladder",
									modeComboOrder = bc.modeComboOrder or { 1, 2, 3, 4 },
									modeSkills = bc.modeSkills
										or { "Mode Skill 1", "Mode Skill 2", "Mode Skill 3", "Mode Skill 4" },
									modeMacro = bc.modeMacro,
								},
								spacing = {
									preferredDist = bd.preferredDist or 6.2,
									engageDist = bd.engageDist or 26,
									kiteDist = bd.kiteDist or 12.5,
									retreatHealthPct = bd.retreatHealthPct or 0.22,
									strafeBias = bd.strafeBias or 0.65,
									dashEngage = bd.dashEngage ~= _F,
								},
								skills = a_.skills or {},
							}
						end
						local a_ = {}
						local function ba(bc)
							local bd = a9(bc)
							a_[bd.id] = bd
							return bd
						end
						ba({
							id = "Default",
							name = "Default",
							universe = "Universal",
							archetype = "Balanced",
							m1 = {
								swingInterval = 0.195,
								startSec = 0.09,
								activeHold = 0.05,
								recovery = 0.24,
								reach = 7.2,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.10,
								jumpHold = 0.34,
								airM1Delay = 0.15,
								airExtenderSlot = 1,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.20,
								followupSkillSlot = 2,
							},
							awakening = { transformDuration = 1.4, extendStyle = "Ladder", modeComboOrder = { 1, 3, 2, 4 } },
							spacing = { preferredDist = 6.2, engageDist = 26, kiteDist = 12.0, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Skill 1", 14, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Skill 2", 16, { isExtender = _T, cooldown = 12 }),
								a8(3, "Skill 3", 18, { isStarter = _T, guardBreak = _T, cooldown = 14 }),
								a8(4, "Skill 4", 15, { isFinisher = _T, cooldown = 16 }),
							},
						})
						ba({
							id = "PTS Naruto",
							name = "PTS Naruto",
							universe = "Naruto",
							aliases = { "PTS Naruto", "Naruto", "Naruto (PTS)" },
							toolHints = { "Rasengan", "Clone Barrage", "Shadow Clone", "Uzumaki Barrage" },
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.175,
								startSec = 0.075,
								activeHold = 0.045,
								recovery = 0.20,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.62,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 1,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.22,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "OneTail",
								transformDuration = 1.55,
								extendStyle = "Downtilt",
								modeComboOrder = { 2, 1, 3, 4 },
								modeSkills = { "Vermilion Rasengan", "Chakra Arms", "Wild Rush", "Nine Tails Roar" },
							},
							spacing = { preferredDist = 5.8, engageDist = 28, kiteDist = 11.5, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Clone Barrage", 14, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Uzumaki Barrage", 11, { isExtender = _T, air = _T, cooldown = 13 }),
								a8(3, "Shadow Clone", 20, { isStarter = _T, cooldown = 15 }),
								a8(4, "Rasengan", 15, { isFinisher = _T, guardBreak = _T, cooldown = 16 }),
							},
						})
						ba({
							id = "TS Naruto",
							name = "TS Naruto",
							universe = "Naruto",
							aliases = { "TS Naruto", "Naruto (TS)", "Shippuden Naruto" },
							toolHints = { "Rasenshuriken", "Giant Rasengan", "Clone Spinning", "Sage" },
							archetype = "Brawler",
							m1 = {
								swingInterval = 0.18,
								startSec = 0.08,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 7.5,
								comboHits = 5,
								resetWindow = 0.64,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 1,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "SageMode",
								transformDuration = 1.60,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 4, 3 },
								modeSkills = { "Frog Kata", "Massive Rasengan", "Sage Art", "Rasenshuriken" },
							},
							spacing = { preferredDist = 6.0, engageDist = 28, kiteDist = 12.5, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Clone Throw", 16, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Shadow Clone Volley", 18, { isExtender = _T, cooldown = 12 }),
								a8(3, "Rasengan", 14, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								a8(
									4,
									"Rasenshuriken",
									32,
									{ isFinisher = _T, air = _T, guardBreak = _T, cooldown = 20 }
								),
							},
						})
						ba({
							id = "PTS Sasuke",
							name = "PTS Sasuke",
							universe = "Naruto",
							aliases = { "PTS Sasuke", "Sasuke", "Sasuke (PTS)" },
							toolHints = { "Lion Combo", "Fireball", "Chidori", "Sharingan" },
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.172,
								startSec = 0.072,
								activeHold = 0.045,
								recovery = 0.19,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.62,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.22,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "CurseMark",
								transformDuration = 1.50,
								extendStyle = "Ladder",
								modeComboOrder = { 2, 1, 4, 3 },
								modeSkills = { "Onyx Chidori", "Dark Fireball", "Curse Rush", "Winged Slam" },
							},
							spacing = { preferredDist = 5.9, engageDist = 27, kiteDist = 12.0, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Fireball Jutsu", 26, { isStarter = _T, neutral = _T, cooldown = 12 }),
								a8(2, "Lion Combo", 12, { isExtender = _T, air = _T, cooldown = 13 }),
								a8(3, "Phoenix Flower", 24, { isExtender = _T, cooldown = 11 }),
								a8(4, "Chidori", 20, { isFinisher = _T, guardBreak = _T, cooldown = 17 }),
							},
						})
						ba({
							id = "TS Sasuke",
							name = "TS Sasuke",
							universe = "Naruto",
							aliases = { "TS Sasuke", "Sasuke (TS)", "Hebi Sasuke" },
							toolHints = { "Chidori Stream", "Chidori Senbon", "Kusanagi", "Kirin" },
							archetype = "Assassin",
							m1 = {
								swingInterval = 0.175,
								startSec = 0.075,
								activeHold = 0.045,
								recovery = 0.20,
								reach = 7.8,
								comboHits = 5,
								resetWindow = 0.63,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 1,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.05,
								bounceWait = 0.23,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "Mangekyo",
								transformDuration = 1.65,
								extendStyle = "Uptilt",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Susanoo Slash", "Amaterasu", "Flame Control", "Kirin" },
							},
							spacing = { preferredDist = 6.1, engageDist = 28, kiteDist = 13.0, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Chidori Spear", 22, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(2, "Chidori Senbon", 28, { isStarter = _T, cooldown = 11 }),
								a8(3, "Chidori Stream", 12, { isExtender = _T, guardBreak = _T, cooldown = 14 }),
								a8(4, "Kusanagi Rush", 16, { isFinisher = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Rock Lee",
							name = "Rock Lee",
							universe = "Naruto",
							aliases = { "Rock Lee", "Lee" },
							toolHints = { "Primary Lotus", "Leaf Hurricane", "Dynamic Entry", "Hidden Lotus" },
							macroKey = "Rock Lee",
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.165,
								startSec = 0.068,
								activeHold = 0.045,
								recovery = 0.18,
								reach = 7.2,
								comboHits = 5,
								resetWindow = 0.60,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.075,
								jumpHold = 0.36,
								airM1Delay = 0.125,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.21,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.145,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "InnerGates",
								transformDuration = 1.50,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 3, 2, 4 },
								modeSkills = { "Reverse Lotus", "Gate Blitz", "Asa Kujaku", "Hirudora" },
							},
							spacing = { preferredDist = 5.4, engageDist = 30, kiteDist = 10.5, retreatHealthPct = 0.18 },
							skills = {
								a8(1, "Dynamic Entry", 24, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Leaf Hurricane", 12, { isExtender = _T, cooldown = 10 }),
								a8(3, "Primary Lotus", 11, { isExtender = _T, air = _T, cooldown = 14 }),
								a8(4, "Youth Combo", 13, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Goku",
							name = "Goku",
							universe = "Dragon Ball",
							aliases = { "Goku", "Namek Goku", "SSJ Goku", "Super Goku" },
							toolHints = { "Kamehameha", "Dragon Fist", "Meteor Smash", "Instant Transmission" },
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.175,
								startSec = 0.075,
								activeHold = 0.048,
								recovery = 0.20,
								reach = 7.5,
								comboHits = 5,
								resetWindow = 0.64,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 2,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.22,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "SuperSaiyan",
								transformDuration = 1.65,
								extendStyle = "Ladder",
								modeComboOrder = { 2, 3, 1, 4 },
								modeSkills = { "Warp Kamehameha", "Meteor Strike", "Spirit Rush", "Super Spirit Bomb" },
							},
							spacing = { preferredDist = 5.9, engageDist = 30, kiteDist = 13.0, retreatHealthPct = 0.22 },
							skills = {
								a8(
									1,
									"Kamehameha",
									36,
									{ isFinisher = _T, guardBreak = _T, neutral = _T, cooldown = 15 }
								),
								a8(
									2,
									"Meteor Combination",
									14,
									{ isStarter = _T, isExtender = _T, air = _T, cooldown = 12 }
								),
								a8(3, "Instant Transmission", 28, { isStarter = _T, isExtender = _T, cooldown = 13 }),
								a8(4, "Ki Volley", 30, { isExtender = _T, cooldown = 11 }),
							},
						})
						ba({
							id = "Vegeta",
							name = "Vegeta",
							universe = "Dragon Ball",
							aliases = { "Vegeta", "Majin Vegeta", "SSJ Vegeta" },
							toolHints = { "Galick Gun", "Final Flash", "Big Bang Attack", "Prince Barrage" },
							archetype = "Zoner/Rushdown",
							m1 = {
								swingInterval = 0.178,
								startSec = 0.076,
								activeHold = 0.048,
								recovery = 0.20,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.64,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.22,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "SuperVegeta",
								transformDuration = 1.60,
								extendStyle = "Downtilt",
								modeComboOrder = { 3, 2, 1, 4 },
								modeSkills = { "Final Flash", "Big Bang Attack", "Atomic Rush", "Final Explosion" },
							},
							spacing = { preferredDist = 6.2, engageDist = 29, kiteDist = 14.0, retreatHealthPct = 0.23 },
							skills = {
								a8(1, "Galick Gun", 34, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								a8(2, "Energy Volley", 28, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(3, "Saiyan Rush", 16, { isStarter = _T, isExtender = _T, air = _T, cooldown = 12 }),
								a8(4, "Big Bang Attack", 30, { isFinisher = _T, guardBreak = _T, cooldown = 16 }),
							},
						})
						ba({
							id = "PTS Ichigo",
							name = "PTS Ichigo",
							universe = "Bleach",
							aliases = { "PTS Ichigo", "Ichigo", "Ichigo (PTS)" },
							toolHints = { "Getsuga Tensho", "Zangetsu", "Shunpo", "Cleave" },
							macroKey = "PTS Ichigo",
							archetype = "Sword",
							m1 = {
								swingInterval = 0.185,
								startSec = 0.082,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.4,
								comboHits = 5,
								resetWindow = 0.66,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.35,
								airM1Delay = 0.14,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "Bankai",
								transformDuration = 1.50,
								extendStyle = "Ladder",
								modeComboOrder = { 3, 1, 2, 4 },
								modeSkills = { "Black Getsuga", "Flash Slash", "Hollow Blitz", "Final Cleave" },
							},
							spacing = { preferredDist = 6.6, engageDist = 28, kiteDist = 13.0, retreatHealthPct = 0.20 },
							skills = {
								a8(
									1,
									"Getsuga Tensho",
									30,
									{ isStarter = _T, isFinisher = _T, guardBreak = _T, cooldown = 13 }
								),
								a8(2, "Tornado Spin", 13, { isExtender = _T, cooldown = 12 }),
								a8(
									3,
									"Helm Splitter",
									15,
									{ isStarter = _T, isExtender = _T, air = _T, cooldown = 11 }
								),
								a8(4, "Shunpo Strike", 20, { isExtender = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "TS Ichigo",
							name = "TS Ichigo",
							universe = "Bleach",
							aliases = { "TS Ichigo", "Ichigo (TS)", "Vasto Lorde" },
							toolHints = { "Cross Getsuga", "Cero", "Fullbring", "True Bankai" },
							macroKey = "PTS Ichigo",
							archetype = "Sword",
							m1 = {
								swingInterval = 0.18,
								startSec = 0.08,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.5,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 2,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "TrueBankai",
								transformDuration = 1.65,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Gran Rey Cero", "Cross Slash", "Sonido Blitz", "Mugetsu" },
							},
							spacing = { preferredDist = 6.5, engageDist = 29, kiteDist = 13.5, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Getsuga Jujisho", 32, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
								a8(2, "Flash Cleave", 15, { isStarter = _T, isExtender = _T, air = _T, cooldown = 11 }),
								a8(3, "Sonido Rush", 22, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(4, "Whirlwind Slash", 14, { isExtender = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Aizen",
							name = "Aizen",
							universe = "Bleach",
							aliases = { "Aizen", "Sosuke Aizen" },
							toolHints = { "Kyoka Suigetsu", "Kido", "Kurohitsugi", "Raikoho", "Complete Swap", "True Power" },
							archetype = "Trickster",
							m1 = {
								swingInterval = 0.185,
								startSec = 0.082,
								activeHold = 0.05,
								recovery = 0.22,
								reach = 8.2,
								comboHits = 5,
								resetWindow = 0.66,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.33,
								airM1Delay = 0.14,
								airExtenderSlot = 1,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "Hogyoku",
								transformDuration = 1.75,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Fragor", "Ultrafragor", "Kurohitsugi #90", "Hado #99" },
							},
							spacing = { preferredDist = 6.8, engageDist = 28, kiteDist = 14.5, retreatHealthPct = 0.24 },
							skills = {
								a8(
									1,
									"Complete Swap",
									22,
									{ toolName = "Kyoka Suigetsu", isStarter = _T, isExtender = _T, cooldown = 12 }
								),
								a8(
									2,
									"Raikoho",
									28,
									{ toolName = "Kido", isStarter = _T, guardBreak = _T, cooldown = 13 }
								),
								a8(
									3,
									"Kurohitsugi",
									20,
									{ toolName = "Kido", isFinisher = _T, guardBreak = _T, cooldown = 18 }
								),
								a8(4, "Danku", 12, { toolName = "Kido", neutral = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Yoruichi",
							name = "Yoruichi",
							universe = "Bleach",
							aliases = { "Yoruichi", "Yoruichi Shihoin" },
							toolHints = { "Shunko", "Flash Step", "Raijin", "Anken" },
							archetype = "Assassin",
							m1 = {
								swingInterval = 0.162,
								startSec = 0.065,
								activeHold = 0.042,
								recovery = 0.175,
								reach = 7.2,
								comboHits = 5,
								resetWindow = 0.58,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.075,
								jumpHold = 0.35,
								airM1Delay = 0.12,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.125,
								delayBeforeM1 = 0.048,
								bounceWait = 0.20,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.145,
								delayBeforeM1 = 0.045,
								chaseJumpDelay = 0.175,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "ShunkoRaijin",
								transformDuration = 1.40,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Raijin Senkei", "Flash Blitz", "Thunder Palm", "Cat God Barrage" },
							},
							spacing = { preferredDist = 5.4, engageDist = 30, kiteDist = 11.0, retreatHealthPct = 0.19 },
							skills = {
								a8(1, "Shunpo Counter", 20, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Lightning Kick", 13, { isExtender = _T, air = _T, cooldown = 11 }),
								a8(3, "Anken Toss", 26, { isStarter = _T, cooldown = 12 }),
								a8(4, "Shunko Blast", 15, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Gin",
							name = "Gin",
							universe = "Bleach",
							aliases = { "Gin", "Gin Ichimaru" },
							toolHints = { "Shinso", "Kamishini", "Shoot to Kill", "Buto" },
							macroKey = "Gin",
							archetype = "Zoner/Poke",
							m1 = {
								swingInterval = 0.188,
								startSec = 0.084,
								activeHold = 0.05,
								recovery = 0.22,
								reach = 8.4,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.095,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 3,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.23,
								followupSkillSlot = 4,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "KamishiniNoYari",
								transformDuration = 1.50,
								extendStyle = "Downtilt",
								modeComboOrder = { 4, 3, 2, 1 },
								modeSkills = { "Buto", "Buto Renjin", "Korose", "Poison Burst" },
							},
							spacing = { preferredDist = 7.2, engageDist = 30, kiteDist = 15.0, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Pierce", 30, { isStarter = _T, guardBreak = _T, cooldown = 12 }),
								a8(2, "Buto Renjin", 24, { isFinisher = _T, cooldown = 14 }),
								a8(3, "Shinso Sweep", 18, { isExtender = _T, cooldown = 11 }),
								a8(4, "Blade Lunge", 22, { isStarter = _T, isExtender = _T, cooldown = 12 }),
							},
						})
						ba({
							id = "Byakuya",
							name = "Byakuya",
							universe = "Bleach",
							aliases = { "Byakuya", "Byakuya Kuchiki" },
							toolHints = { "Senbonzakura", "Sokatsui", "Rikujokoro", "Senkei" },
							macroKey = "Byakuya",
							archetype = "Zoner/Control",
							m1 = {
								swingInterval = 0.188,
								startSec = 0.082,
								activeHold = 0.05,
								recovery = 0.22,
								reach = 8.2,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 1,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 4,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "Senkei",
								transformDuration = 1.55,
								extendStyle = "Ladder",
								modeComboOrder = { 2, 4, 1, 3 },
								modeSkills = { "Kageyoshi Wave", "Gokei", "Senkei Cage", "Hakuteiken" },
							},
							spacing = { preferredDist = 7.0, engageDist = 29, kiteDist = 15.0, retreatHealthPct = 0.23 },
							skills = {
								a8(1, "Sokatsui", 26, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Senbonzakura Scatter", 20, { isExtender = _T, cooldown = 13 }),
								a8(3, "Rikujokoro", 22, { isStarter = _T, cooldown = 15 }),
								a8(4, "Petal Surge", 18, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Shinji",
							name = "Shinji",
							universe = "Bleach",
							aliases = { "Shinji", "Shinji Hirako" },
							toolHints = { "Sakanade", "Cero", "Inverted World", "Hado" },
							macroKey = "Shinji",
							archetype = "Trickster",
							m1 = {
								swingInterval = 0.182,
								startSec = 0.08,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.2,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 3,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 4,
							},
							awakening = {
								modeTag = "Visored",
								transformDuration = 1.50,
								extendStyle = "Ladder",
								modeComboOrder = { 3, 4, 1, 2 },
								modeSkills = { "Gran Cero", "Collapse", "Sakanade Spin", "Sakashima" },
							},
							spacing = { preferredDist = 6.4, engageDist = 28, kiteDist = 13.0, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Cero", 30, { isStarter = _T, guardBreak = _T, cooldown = 14 }),
								a8(2, "Sakanade Spin", 14, { isExtender = _T, cooldown = 12 }),
								a8(
									3,
									"Inverted Slash",
									15,
									{ isStarter = _T, isExtender = _T, air = _T, cooldown = 11 }
								),
								a8(4, "Shunpo Cut", 18, { isFinisher = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Rukia",
							name = "Rukia",
							universe = "Bleach",
							aliases = { "Rukia", "Rukia Kuchiki" },
							toolHints = { "Sode no Shirayuki", "Tsukishiro", "Hakuren", "Sokatsui" },
							macroKey = "Rukia",
							archetype = "Control",
							m1 = {
								swingInterval = 0.184,
								startSec = 0.08,
								activeHold = 0.048,
								recovery = 0.21,
								reach = 8.0,
								comboHits = 5,
								resetWindow = 0.64,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 3,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "HakkaNoTogame",
								transformDuration = 1.60,
								extendStyle = "Downtilt",
								modeComboOrder = { 3, 2, 1, 4 },
								modeSkills = { "Absolute Zero", "Ice Spire", "Frost Dash", "Hakka no Togame" },
							},
							spacing = { preferredDist = 6.5, engageDist = 27, kiteDist = 13.5, retreatHealthPct = 0.23 },
							skills = {
								a8(1, "Sokatsui", 26, { isStarter = _T, cooldown = 12 }),
								a8(2, "Hakuren", 22, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
								a8(3, "Tsukishiro", 15, { isStarter = _T, isExtender = _T, cooldown = 13 }),
								a8(4, "Juhaku", 16, { isExtender = _T, cooldown = 12 }),
							},
						})
						ba({
							id = "PTS Luffy",
							name = "PTS Luffy",
							universe = "One Piece",
							aliases = { "PTS Luffy", "Luffy", "Luffy (PTS)" },
							toolHints = { "Pistol", "Bazooka", "Gatling", "Axe", "Gear 2" },
							archetype = "Brawler",
							m1 = {
								swingInterval = 0.185,
								startSec = 0.082,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.0,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.35,
								airM1Delay = 0.14,
								airExtenderSlot = 1,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "GearSecond",
								transformDuration = 1.45,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 3, 2, 4 },
								modeSkills = { "Jet Pistol", "Jet Gatling", "Jet Whip", "Jet Bazooka" },
							},
							spacing = { preferredDist = 6.3, engageDist = 27, kiteDist = 12.0, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Gomu Pistol", 24, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Gomu Gatling", 14, { isExtender = _T, cooldown = 13 }),
								a8(3, "Gomu Axe", 16, { isStarter = _T, guardBreak = _T, cooldown = 12 }),
								a8(4, "Gomu Bazooka", 15, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "TS Luffy",
							name = "TS Luffy",
							universe = "One Piece",
							aliases = { "TS Luffy", "Luffy (TS)", "Bounce Man", "Gear 4" },
							toolHints = { "Red Hawk", "Elephant Gun", "Grizzly Magnum", "Kong Gun" },
							archetype = "Bruiser",
							m1 = {
								swingInterval = 0.19,
								startSec = 0.085,
								activeHold = 0.052,
								recovery = 0.22,
								reach = 8.2,
								comboHits = 5,
								resetWindow = 0.66,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.095,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 1,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.145,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.20,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "GearFourth",
								transformDuration = 1.70,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Kong Gun", "Rhino Schneider", "Culverin", "King Kong Gun" },
							},
							spacing = { preferredDist = 6.4, engageDist = 28, kiteDist = 12.5, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Red Hawk", 20, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(2, "Elephant Gun", 18, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								a8(3, "Hawk Gatling", 15, { isExtender = _T, cooldown = 13 }),
								a8(4, "Grizzly Magnum", 18, { isFinisher = _T, guardBreak = _T, cooldown = 17 }),
							},
						})
						ba({
							id = "PTS Zoro",
							name = "PTS Zoro",
							universe = "One Piece",
							aliases = { "PTS Zoro", "Zoro", "Zoro (PTS)" },
							toolHints = { "Onigiri", "Tatsumaki", "Pound Phoenix", "Three Thousand Worlds" },
							archetype = "Sword",
							m1 = {
								swingInterval = 0.192,
								startSec = 0.086,
								activeHold = 0.052,
								recovery = 0.22,
								reach = 8.5,
								comboHits = 5,
								resetWindow = 0.66,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.095,
								jumpHold = 0.34,
								airM1Delay = 0.145,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.145,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.20,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "Asura",
								transformDuration = 1.55,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Asura Slash", "Rengoku Onigiri", "Dragon Twister", "Billion Fold" },
							},
							spacing = { preferredDist = 6.7, engageDist = 27, kiteDist = 13.0, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Onigiri", 18, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Tatsumaki", 14, { isExtender = _T, air = _T, cooldown = 13 }),
								a8(3, "36 Pound Phoenix", 28, { isStarter = _T, guardBreak = _T, cooldown = 12 }),
								a8(4, "Lion Song", 22, { isFinisher = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "TS Zoro",
							name = "TS Zoro",
							universe = "One Piece",
							aliases = { "TS Zoro", "Zoro (TS)" },
							toolHints = { "1080 Pound", "Purge", "Black Rope", "Dead Mans Game" },
							archetype = "Sword",
							m1 = {
								swingInterval = 0.188,
								startSec = 0.084,
								activeHold = 0.052,
								recovery = 0.21,
								reach = 8.6,
								comboHits = 5,
								resetWindow = 0.66,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.06,
								bounceWait = 0.24,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.055,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "KingOfHell",
								transformDuration = 1.65,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 3, 2, 4 },
								modeSkills = { "Black Rope Twister", "Dragon Damnation", "103 Mercies", "Dead Man Game" },
							},
							spacing = { preferredDist = 6.7, engageDist = 28, kiteDist = 13.5, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Rengoku Onigiri", 20, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(2, "Black Rope Twister", 16, { isExtender = _T, air = _T, cooldown = 13 }),
								a8(3, "1080 Pound Phoenix", 30, { isStarter = _T, guardBreak = _T, cooldown = 12 }),
								a8(4, "Purgatory Slash", 22, { isFinisher = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Sanji",
							name = "Sanji",
							universe = "One Piece",
							aliases = { "Sanji", "PTS Sanji", "TS Sanji" },
							toolHints = { "Diable Jambe", "Mouton Shot", "Collier", "Anti-Manner" },
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.172,
								startSec = 0.072,
								activeHold = 0.045,
								recovery = 0.19,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.61,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.36,
								airM1Delay = 0.13,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.22,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "DiableJambe",
								transformDuration = 1.45,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Flambage Shot", "Spectre", "Hell Memories", "Boeuf Burst" },
							},
							spacing = { preferredDist = 5.7, engageDist = 29, kiteDist = 11.5, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Collier Strike", 16, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Party Table Kick", 13, { isExtender = _T, air = _T, cooldown = 12 }),
								a8(3, "Sky Walk Kick", 20, { isStarter = _T, air = _T, cooldown = 11 }),
								a8(4, "Mouton Shot", 15, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Gojo",
							name = "Gojo",
							universe = "Jujutsu Kaisen",
							aliases = { "Gojo", "Satoru Gojo" },
							toolHints = { "Lapse Blue", "Reversal Red", "Hollow Purple", "Infinity", "Teleport" },
							macroKey = "Gojo",
							archetype = "All-Rounder",
							m1 = {
								swingInterval = 0.175,
								startSec = 0.075,
								activeHold = 0.048,
								recovery = 0.195,
								reach = 7.6,
								comboHits = 5,
								resetWindow = 0.63,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.055,
								bounceWait = 0.22,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.185,
								followupSkillSlot = 4,
							},
							awakening = {
								modeTag = "AwakenedGojo",
								transformDuration = 1.65,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Max Blue", "Reversal Red Max", "Unlimited Void", "Hollow Purple" },
							},
							spacing = { preferredDist = 6.2, engageDist = 30, kiteDist = 13.5, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Reversal Red", 26, { isFinisher = _T, guardBreak = _T, cooldown = 13 }),
								a8(2, "Teleport Kick", 24, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(3, "Lapse Blue", 24, { isStarter = _T, isExtender = _T, air = _T, cooldown = 12 }),
								a8(4, "Beatdown", 12, { isExtender = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Sukuna",
							name = "Sukuna",
							universe = "Jujutsu Kaisen",
							aliases = { "Sukuna", "Ryomen Sukuna" },
							toolHints = { "Dismantle", "Cleave", "Fire Arrow", "Malevolent Shrine" },
							archetype = "Rushdown/Zoner",
							m1 = {
								swingInterval = 0.172,
								startSec = 0.072,
								activeHold = 0.046,
								recovery = 0.19,
								reach = 7.8,
								comboHits = 5,
								resetWindow = 0.62,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 2,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.05,
								bounceWait = 0.22,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "MalevolentShrine",
								transformDuration = 1.70,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Spiderweb Cleave", "World Slash", "Fuga Arrow", "Domain Expansion" },
							},
							spacing = { preferredDist = 6.3, engageDist = 30, kiteDist = 14.0, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Dismantle", 30, { isStarter = _T, cooldown = 10 }),
								a8(2, "Cleave", 14, { isExtender = _T, guardBreak = _T, cooldown = 12 }),
								a8(3, "Rush Cleave", 22, { isStarter = _T, isExtender = _T, cooldown = 13 }),
								a8(4, "Fire Arrow", 34, { isFinisher = _T, guardBreak = _T, cooldown = 18 }),
							},
						})
						ba({
							id = "Yuji",
							name = "Yuji",
							universe = "Jujutsu Kaisen",
							aliases = { "Yuji", "Itadori", "Yuji Itadori" },
							toolHints = { "Divergent Fist", "Black Flash", "Manji Kick", "Slaughter Demon" },
							macroKey = "Yuji",
							archetype = "Brawler",
							m1 = {
								swingInterval = 0.172,
								startSec = 0.072,
								activeHold = 0.046,
								recovery = 0.19,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.62,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.22,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "SukunaVessel",
								transformDuration = 1.60,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Dismantle Barrage", "Cleave Grab", "Flame Surge", "Domain" },
							},
							spacing = { preferredDist = 5.6, engageDist = 28, kiteDist = 11.5, retreatHealthPct = 0.19 },
							skills = {
								a8(1, "Divergent Fist", 14, { isExtender = _T, guardBreak = _T, cooldown = 11 }),
								a8(2, "Cursed Blitz", 22, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(3, "Manji Kick", 12, { neutral = _T, cooldown = 13 }),
								a8(4, "Black Flash", 15, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Geto",
							name = "Geto",
							universe = "Jujutsu Kaisen",
							aliases = { "Geto", "Suguru Geto", "Kenjaku" },
							toolHints = { "Playful Cloud", "Centipede", "Squid", "Uzumaki" },
							macroKey = "Geto",
							archetype = "Control/Brawler",
							m1 = {
								swingInterval = 0.182,
								startSec = 0.078,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.1,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.35,
								airM1Delay = 0.135,
								airExtenderSlot = 1,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "MaximumUzumaki",
								transformDuration = 1.60,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 3, 2, 4 },
								modeSkills = { "Special Grade", "Gravity Crush", "Swarm", "Maximum Uzumaki" },
							},
							spacing = { preferredDist = 6.3, engageDist = 28, kiteDist = 13.5, retreatHealthPct = 0.22 },
							skills = {
								a8(1, "Playful Cloud", 16, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(2, "Curse Swarm", 24, { isExtender = _T, cooldown = 12 }),
								a8(3, "Dragon Summon", 20, { isStarter = _T, cooldown = 13 }),
								a8(4, "Pelican Slam", 16, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Nanami",
							name = "Nanami",
							universe = "Jujutsu Kaisen",
							aliases = { "Nanami", "Kento Nanami" },
							toolHints = { "7:3 Combo", "Ratio", "Collapse", "Overtime" },
							archetype = "Sword",
							m1 = {
								swingInterval = 0.185,
								startSec = 0.08,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 7.9,
								comboHits = 5,
								resetWindow = 0.64,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 2,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "Overtime",
								transformDuration = 1.50,
								extendStyle = "Downtilt",
								modeComboOrder = { 2, 1, 3, 4 },
								modeSkills = { "Ratio Cleave", "Collapse", "Overtime Blitz", "Black Flash Chain" },
							},
							spacing = { preferredDist = 6.0, engageDist = 27, kiteDist = 12.0, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Ratio Strike", 15, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "7:3 Combo", 16, { isExtender = _T, cooldown = 12 }),
								a8(3, "Collapse", 18, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								a8(4, "Blunt Cleave", 15, { isStarter = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Killua",
							name = "Killua",
							universe = "Hunter x Hunter",
							aliases = { "Killua", "Killua Zoldyck" },
							toolHints = { "Godspeed", "Thunderbolt", "Whirlwind", "Snake Awakens", "Yo-Yo" },
							archetype = "Assassin",
							m1 = {
								swingInterval = 0.160,
								startSec = 0.065,
								activeHold = 0.042,
								recovery = 0.175,
								reach = 7.3,
								comboHits = 5,
								resetWindow = 0.58,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.075,
								jumpHold = 0.35,
								airM1Delay = 0.125,
								airExtenderSlot = 1,
								airFinisherSlot = 3,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.125,
								delayBeforeM1 = 0.048,
								bounceWait = 0.20,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.145,
								delayBeforeM1 = 0.045,
								chaseJumpDelay = 0.175,
								followupSkillSlot = 1,
							},
							awakening = {
								modeTag = "Godspeed",
								transformDuration = 1.35,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 3, 4 },
								modeSkills = { "Speed of Lightning", "Whirlwind", "Thunder Palm", "Assassin Claws" },
							},
							spacing = { preferredDist = 5.5, engageDist = 30, kiteDist = 11.5, retreatHealthPct = 0.19 },
							skills = {
								a8(1, "Lightning Palm", 16, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Snake Awakens", 13, { isExtender = _T, cooldown = 11 }),
								a8(3, "Thunderbolt", 26, { isStarter = _T, guardBreak = _T, air = _T, cooldown = 14 }),
								a8(4, "Yo-Yo Strike", 22, { isFinisher = _T, cooldown = 12 }),
							},
						})
						ba({
							id = "Gon",
							name = "Gon",
							universe = "Hunter x Hunter",
							aliases = { "Gon", "Gon Freecss" },
							toolHints = { "Jajanken", "Rock", "Scissors", "Paper", "Fishing Rod" },
							archetype = "Bruiser",
							m1 = {
								swingInterval = 0.180,
								startSec = 0.078,
								activeHold = 0.048,
								recovery = 0.205,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.63,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.088,
								jumpHold = 0.35,
								airM1Delay = 0.135,
								airExtenderSlot = 2,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "AdultGon",
								transformDuration = 1.85,
								extendStyle = "Downtilt",
								modeComboOrder = { 2, 3, 1, 4 },
								modeSkills = { "Nen Kick", "Final Rock", "Limit Break", "Sacrifice" },
							},
							spacing = { preferredDist = 5.8, engageDist = 27, kiteDist = 11.5, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Jajanken Rock", 14, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								a8(2, "Jajanken Scissors", 20, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(3, "Jajanken Paper", 28, { isStarter = _T, cooldown = 11 }),
								a8(4, "Fishing Pull", 24, { isStarter = _T, isExtender = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Tengen",
							name = "Tengen",
							universe = "Demon Slayer",
							aliases = { "Tengen", "Tengen Uzui" },
							toolHints = { "Musical Score", "Roar", "String Performance", "Constant Resounding Slashes" },
							macroKey = "Tengen",
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.168,
								startSec = 0.070,
								activeHold = 0.045,
								recovery = 0.185,
								reach = 8.2,
								comboHits = 5,
								resetWindow = 0.60,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.36,
								airM1Delay = 0.125,
								airExtenderSlot = 3,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.21,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.048,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "MusicalScore",
								transformDuration = 1.50,
								extendStyle = "Ladder",
								modeComboOrder = { 3, 2, 1, 4 },
								modeSkills = {
									"Flashy Blitz",
									"String Performance",
									"Resounding Slashes",
									"Explosive Finale",
								},
							},
							spacing = { preferredDist = 6.2, engageDist = 30, kiteDist = 12.0, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Sound Bombs", 22, { isStarter = _T, cooldown = 11 }),
								a8(2, "String Performance", 16, { isFinisher = _T, guardBreak = _T, cooldown = 14 }),
								a8(
									3,
									"Constant Resounding Slashes",
									15,
									{ isStarter = _T, isExtender = _T, air = _T, cooldown = 12 }
								),
								a8(4, "Roar", 14, { isExtender = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Kokushibo",
							name = "Kokushibo",
							universe = "Demon Slayer",
							aliases = { "Kokushibo", "Upper Moon 1" },
							toolHints = { "Dark Moon", "Moon Breathing", "Catastrophe", "Crescent" },
							macroKey = "Kokushibo",
							archetype = "Sword",
							m1 = {
								swingInterval = 0.182,
								startSec = 0.078,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.8,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.35,
								airM1Delay = 0.135,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "FullBlade",
								transformDuration = 1.65,
								extendStyle = "Downtilt",
								modeComboOrder = { 3, 2, 1, 4 },
								modeSkills = { "Calamitous Eddy", "Moonbow", "Mirror of Misfortune", "Perpetual Night" },
							},
							spacing = { preferredDist = 7.0, engageDist = 30, kiteDist = 14.0, retreatHealthPct = 0.21 },
							skills = {
								a8(
									1,
									"Dark Moon Evening Palace",
									18,
									{ isStarter = _T, isExtender = _T, cooldown = 12 }
								),
								a8(2, "Pearl Flower Moongazing", 20, { isExtender = _T, air = _T, cooldown = 13 }),
								a8(3, "Loathsome Moon", 16, { isStarter = _T, isExtender = _T, cooldown = 11 }),
								a8(4, "Crescent Tornado", 22, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
							},
						})
						ba({
							id = "Tanjiro",
							name = "Tanjiro",
							universe = "Demon Slayer",
							aliases = { "Tanjiro", "Tanjiro Kamado" },
							toolHints = { "Water Wheel", "Constant Flux", "Striking Tide", "Hinokami" },
							macroKey = "Tanjiro",
							archetype = "Sword",
							m1 = {
								swingInterval = 0.178,
								startSec = 0.076,
								activeHold = 0.048,
								recovery = 0.20,
								reach = 8.1,
								comboHits = 5,
								resetWindow = 0.63,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.088,
								jumpHold = 0.34,
								airM1Delay = 0.135,
								airExtenderSlot = 2,
								airFinisherSlot = 4,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.055,
								bounceWait = 0.22,
								followupSkillSlot = 1,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.185,
								followupSkillSlot = 2,
							},
							awakening = {
								modeTag = "HinokamiKagura",
								transformDuration = 1.55,
								extendStyle = "Ladder",
								modeComboOrder = { 1, 2, 4, 3 },
								modeSkills = { "Dance", "Clear Blue Sky", "Raging Sun", "Dragon Sun Halo" },
							},
							spacing = { preferredDist = 6.2, engageDist = 28, kiteDist = 12.0, retreatHealthPct = 0.20 },
							skills = {
								a8(1, "Water Surface Slash", 16, { isStarter = _T, isExtender = _T, cooldown = 10 }),
								a8(2, "Water Wheel", 18, { isStarter = _T, isExtender = _T, air = _T, cooldown = 11 }),
								a8(3, "Whirlpool", 14, { isExtender = _T, cooldown = 13 }),
								a8(4, "Constant Flux", 24, { isFinisher = _T, guardBreak = _T, cooldown = 16 }),
							},
						})
						ba({
							id = "Rengoku",
							name = "Rengoku",
							universe = "Demon Slayer",
							aliases = { "Rengoku", "Kyojuro Rengoku" },
							toolHints = { "Unknowing Fire", "Flame Tiger", "Blooming Flame", "Purgatory" },
							macroKey = "Rengoku",
							archetype = "Sword/Bruiser",
							m1 = {
								swingInterval = 0.184,
								startSec = 0.08,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.4,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 4,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 2,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 4,
							},
							awakening = {
								modeTag = "FlameHashira",
								transformDuration = 1.60,
								extendStyle = "Ladder",
								modeComboOrder = { 4, 2, 1, 3 },
								modeSkills = {
									"Ninth Form Purgatory",
									"Blazing Universe",
									"Rising Scorching Sun",
									"Flame Spirit",
								},
							},
							spacing = { preferredDist = 6.4, engageDist = 29, kiteDist = 12.5, retreatHealthPct = 0.20 },
							skills = {
								a8(
									1,
									"Unknowing Fire",
									24,
									{ isStarter = _T, isFinisher = _T, guardBreak = _T, cooldown = 13 }
								),
								a8(2, "Rising Scorching Sun", 15, { isExtender = _T, air = _T, cooldown = 11 }),
								a8(3, "Flame Tiger", 22, { isStarter = _T, cooldown = 14 }),
								a8(4, "Blooming Flame", 15, { isExtender = _T, cooldown = 12 }),
							},
						})
						ba({
							id = "Akaza",
							name = "Akaza",
							universe = "Demon Slayer",
							aliases = { "Akaza", "Upper Moon 3" },
							toolHints = { "Destructive Death", "Air Type", "Disorder", "Compass Needle" },
							macroKey = "Akaza",
							archetype = "Rushdown",
							m1 = {
								swingInterval = 0.170,
								startSec = 0.070,
								activeHold = 0.045,
								recovery = 0.185,
								reach = 7.4,
								comboHits = 5,
								resetWindow = 0.61,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.08,
								jumpHold = 0.35,
								airM1Delay = 0.13,
								airExtenderSlot = 3,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.13,
								delayBeforeM1 = 0.05,
								bounceWait = 0.21,
								followupSkillSlot = 4,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.15,
								delayBeforeM1 = 0.048,
								chaseJumpDelay = 0.18,
								followupSkillSlot = 3,
							},
							awakening = {
								modeTag = "CompassNeedle",
								transformDuration = 1.55,
								extendStyle = "Downtilt",
								modeComboOrder = { 3, 4, 1, 2 },
								modeSkills = {
									"Annihilation Type",
									"Crown Splitter",
									"Leg Type Flurry",
									"Blue Silver Chaotic Afterglow",
								},
							},
							spacing = { preferredDist = 5.6, engageDist = 29, kiteDist = 11.5, retreatHealthPct = 0.19 },
							skills = {
								a8(1, "Disorder", 16, { isFinisher = _T, guardBreak = _T, cooldown = 13 }),
								a8(2, "Air Type", 28, { isStarter = _T, cooldown = 11 }),
								a8(3, "Crown Splitter", 14, { isExtender = _T, air = _T, cooldown = 12 }),
								a8(4, "Eight-Layered Demon Core", 14, { isExtender = _T, cooldown = 14 }),
							},
						})
						ba({
							id = "Jotaro",
							name = "Jotaro",
							universe = "JoJo",
							aliases = { "Jotaro", "Jotaro Kujo", "Star Platinum" },
							toolHints = { "Ora Barrage", "Star Finger", "Time Stop", "Bearing Shot" },
							macroKey = "Jotaro",
							archetype = "Brawler",
							m1 = {
								swingInterval = 0.175,
								startSec = 0.075,
								activeHold = 0.048,
								recovery = 0.195,
								reach = 7.6,
								comboHits = 5,
								resetWindow = 0.63,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.085,
								jumpHold = 0.34,
								airM1Delay = 0.13,
								airExtenderSlot = 4,
								airFinisherSlot = 1,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.135,
								delayBeforeM1 = 0.055,
								bounceWait = 0.22,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.155,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.185,
								followupSkillSlot = 4,
							},
							awakening = {
								modeTag = "TheWorld",
								transformDuration = 1.50,
								extendStyle = "Downtilt",
								modeComboOrder = { 1, 3, 2, 4 },
								modeSkills = { "Time Stop", "True Ora Barrage", "Skull Crusher", "Beatdown" },
							},
							spacing = { preferredDist = 5.9, engageDist = 27, kiteDist = 12.0, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Ora Barrage", 12, { isFinisher = _T, cooldown = 11 }),
								a8(2, "Bearing Shot", 26, { isStarter = _T, cooldown = 10 }),
								a8(3, "Star Finger", 22, { isStarter = _T, isExtender = _T, cooldown = 12 }),
								a8(4, "Stand Uppercut", 12, { isExtender = _T, air = _T, cooldown = 13 }),
							},
						})
						ba({
							id = "Jonathan Joestar",
							name = "Jonathan Joestar",
							universe = "JoJo",
							aliases = { "Jonathan Joestar", "Jonathan" },
							toolHints = { "Sunlight Yellow Overdrive", "Zoom Punch", "Scarlet Overdrive", "Luck & Pluck" },
							macroKey = "Jonathan Joestar",
							archetype = "Bruiser",
							m1 = {
								swingInterval = 0.185,
								startSec = 0.082,
								activeHold = 0.05,
								recovery = 0.21,
								reach = 8.0,
								comboHits = 5,
								resetWindow = 0.65,
							},
							ladder = {
								triggerAfterHit = 4,
								preJumpDelay = 0.09,
								jumpHold = 0.34,
								airM1Delay = 0.14,
								airExtenderSlot = 4,
								airFinisherSlot = 2,
							},
							downtilt = {
								triggerAfterHit = 3,
								holdS = 0.14,
								delayBeforeM1 = 0.055,
								bounceWait = 0.23,
								followupSkillSlot = 3,
							},
							uptilt = {
								triggerAfterHit = 3,
								holdSpace = 0.16,
								delayBeforeM1 = 0.05,
								chaseJumpDelay = 0.19,
								followupSkillSlot = 4,
							},
							awakening = {
								modeTag = "DeepPassOverdrive",
								transformDuration = 1.55,
								extendStyle = "Ladder",
								modeComboOrder = { 4, 3, 2, 1 },
								modeSkills = { "Final Overdrive", "Pluck Tempest", "Turquoise Blue", "Hamon Beatdown" },
							},
							spacing = { preferredDist = 6.2, engageDist = 27, kiteDist = 12.0, retreatHealthPct = 0.21 },
							skills = {
								a8(1, "Zoom Punch", 22, { isStarter = _T, cooldown = 11 }),
								a8(2, "Sunlight Yellow Overdrive", 12, { isFinisher = _T, cooldown = 14 }),
								a8(3, "Scarlet Overdrive", 15, { isExtender = _T, guardBreak = _T, cooldown = 12 }),
								a8(4, "Pluck Slash", 16, { isStarter = _T, isExtender = _T, cooldown = 11 }),
							},
						})
						local bc = {
							{
								id = "Denji",
								universe = "Chainsaw Man",
								macroKey = "Denji",
								interval = 0.175,
								reach = 7.9,
								dist = 6.0,
								style = "Ladder",
								aliases = { "Denji", "Chainsaw Man" },
								hints = { "Chainsaw", "Bloodlust", "Chain Pull" },
							},
							{
								id = "Kirito",
								universe = "Sword Art Online",
								macroKey = "Kirito",
								interval = 0.170,
								reach = 8.1,
								dist = 6.0,
								style = "Ladder",
								aliases = { "Kirito", "Black Swordsman" },
								hints = { "Starburst Stream", "Vorpal Strike", "Horizontal Square" },
							},
							{
								id = "Asuna",
								universe = "Sword Art Online",
								macroKey = nil,
								interval = 0.166,
								reach = 7.9,
								dist = 5.8,
								style = "Uptilt",
								aliases = { "Asuna", "Lightning Flash" },
								hints = { "Linear Strike", "Flashing Penetrator", "Star Splash" },
							},
							{
								id = "Natsu",
								universe = "Fairy Tail",
								macroKey = "Natsu",
								interval = 0.176,
								reach = 7.5,
								dist = 5.9,
								style = "Ladder",
								aliases = { "Natsu", "Natsu Dragneel" },
								hints = { "Fire Dragon Roar", "Iron Fist", "Wing Attack" },
							},
							{
								id = "Gray",
								universe = "Fairy Tail",
								macroKey = "Gray",
								interval = 0.184,
								reach = 7.7,
								dist = 6.4,
								style = "Downtilt",
								aliases = { "Gray", "Gray Fullbuster" },
								hints = { "Ice Make", "Ice Hammer", "Ice Cannon" },
							},
							{
								id = "Yusuke",
								universe = "Yu Yu Hakusho",
								macroKey = "Yusuke",
								interval = 0.176,
								reach = 7.4,
								dist = 6.0,
								style = "Ladder",
								aliases = { "Yusuke", "Yusuke Urameshi" },
								hints = { "Spirit Gun", "Shotgun", "Spirit Wave" },
							},
							{
								id = "Hiei",
								universe = "Yu Yu Hakusho",
								macroKey = "Hiei",
								interval = 0.168,
								reach = 8.0,
								dist = 5.8,
								style = "Ladder",
								aliases = { "Hiei" },
								hints = { "Dragon of the Darkness Flame", "Sword of the Darkness Flame", "Afterimage" },
							},
							{
								id = "Misaka",
								universe = "Raildex",
								macroKey = "Misaka",
								interval = 0.180,
								reach = 7.5,
								dist = 6.6,
								style = "Downtilt",
								aliases = { "Misaka", "Mikoto Misaka", "Railgun" },
								hints = { "Railgun", "Iron Sand", "Lightning Strike" },
							},
							{
								id = "Accelerator",
								universe = "Raildex",
								macroKey = "Accelerator",
								interval = 0.180,
								reach = 7.6,
								dist = 6.4,
								style = "Ladder",
								aliases = { "Accelerator" },
								hints = { "Vector", "Black Wings", "Plasma" },
							},
							{
								id = "Guts",
								universe = "Berserk",
								macroKey = "Guts",
								interval = 0.215,
								reach = 9.2,
								dist = 7.2,
								style = "Downtilt",
								aliases = { "Guts", "Black Swordsman Guts" },
								hints = { "Dragonslayer", "Hand Cannon", "Berserker Armor" },
							},
							{
								id = "Raiden",
								universe = "Metal Gear",
								macroKey = nil,
								interval = 0.165,
								reach = 8.4,
								dist = 6.1,
								style = "Ladder",
								aliases = { "Raiden", "Jack the Ripper" },
								hints = { "Blade Mode", "Zandatsu", "High Frequency" },
							},
							{
								id = "Rikka",
								universe = "Chuunibyou",
								macroKey = "Rikka",
								interval = 0.175,
								reach = 7.6,
								dist = 5.9,
								style = "Ladder",
								aliases = { "Rikka", "Rikka Takanashi" },
								hints = { "Schwarz Sechs", "Wicked Lord", "Judgement" },
							},
							{
								id = "Dio",
								universe = "JoJo",
								macroKey = nil,
								interval = 0.176,
								reach = 7.6,
								dist = 6.0,
								style = "Downtilt",
								aliases = { "Dio", "DIO" },
								hints = { "Muda", "Knife Throw", "Road Roller" },
							},
							{
								id = "Giorno",
								universe = "JoJo",
								macroKey = nil,
								interval = 0.178,
								reach = 7.5,
								dist = 6.0,
								style = "Ladder",
								aliases = { "Giorno", "Giorno Giovanna" },
								hints = { "Gold Experience", "Tree Creation", "7 Page Muda" },
							},
							{
								id = "Toji",
								universe = "Jujutsu Kaisen",
								macroKey = nil,
								interval = 0.165,
								reach = 8.2,
								dist = 5.6,
								style = "Ladder",
								aliases = { "Toji", "Toji Fushiguro" },
								hints = { "Inverted Spear", "Chain of a Thousand Miles", "Playful Cloud" },
							},
							{
								id = "Todo",
								universe = "Jujutsu Kaisen",
								macroKey = nil,
								interval = 0.178,
								reach = 7.5,
								dist = 5.8,
								style = "Downtilt",
								aliases = { "Todo", "Aoi Todo" },
								hints = { "Boogie Woogie", "Clap" },
							},
							{
								id = "Megumi",
								universe = "Jujutsu Kaisen",
								macroKey = nil,
								interval = 0.184,
								reach = 7.6,
								dist = 6.6,
								style = "Downtilt",
								aliases = { "Megumi", "Megumi Fushiguro" },
								hints = { "Divine Dogs", "Nue", "Toad" },
							},
							{
								id = "Zenitsu",
								universe = "Demon Slayer",
								macroKey = nil,
								interval = 0.164,
								reach = 8.0,
								dist = 5.8,
								style = "Ladder",
								aliases = { "Zenitsu", "Zenitsu Agatsuma" },
								hints = { "Thunderclap and Flash", "Sixfold", "Godspeed" },
							},
							{
								id = "Inosuke",
								universe = "Demon Slayer",
								macroKey = nil,
								interval = 0.174,
								reach = 8.0,
								dist = 5.9,
								style = "Downtilt",
								aliases = { "Inosuke" },
								hints = { "Beast Breathing", "Crazy Cutting", "Boar Rush" },
							},
							{
								id = "Grimmjow",
								universe = "Bleach",
								macroKey = nil,
								interval = 0.170,
								reach = 7.8,
								dist = 5.8,
								style = "Ladder",
								aliases = { "Grimmjow" },
								hints = { "Pantera", "Garra de la Pantera", "Desgarron" },
							},
							{
								id = "Ulquiorra",
								universe = "Bleach",
								macroKey = nil,
								interval = 0.178,
								reach = 8.1,
								dist = 6.4,
								style = "Downtilt",
								aliases = { "Ulquiorra" },
								hints = { "Cero Oscuras", "Lanza del Relampago", "Murcielago" },
							},
							{
								id = "Kenpachi",
								universe = "Bleach",
								macroKey = nil,
								interval = 0.205,
								reach = 8.9,
								dist = 6.8,
								style = "Downtilt",
								aliases = { "Kenpachi", "Zaraki" },
								hints = { "Ryodan", "Nozarashi", "Kendo" },
							},
							{
								id = "Kakashi",
								universe = "Naruto",
								macroKey = nil,
								interval = 0.176,
								reach = 7.6,
								dist = 6.0,
								style = "Ladder",
								aliases = { "Kakashi", "Kakashi Hatake" },
								hints = { "Raikiri", "Lightning Hound", "Kamui" },
							},
							{
								id = "Itachi",
								universe = "Naruto",
								macroKey = nil,
								interval = 0.176,
								reach = 7.6,
								dist = 6.5,
								style = "Downtilt",
								aliases = { "Itachi", "Itachi Uchiha" },
								hints = { "Tsukuyomi", "Crow Clone", "Amaterasu" },
							},
							{
								id = "Gaara",
								universe = "Naruto",
								macroKey = nil,
								interval = 0.195,
								reach = 8.0,
								dist = 7.4,
								style = "Downtilt",
								aliases = { "Gaara" },
								hints = { "Sand Coffin", "Sand Tsunami", "Shukaku" },
							},
							{
								id = "Neji",
								universe = "Naruto",
								macroKey = nil,
								interval = 0.168,
								reach = 7.3,
								dist = 5.5,
								style = "Ladder",
								aliases = { "Neji", "Neji Hyuga" },
								hints = { "64 Palms", "Rotation", "Air Palm" },
							},
							{
								id = "Ace",
								universe = "One Piece",
								macroKey = nil,
								interval = 0.180,
								reach = 7.6,
								dist = 6.4,
								style = "Downtilt",
								aliases = { "Ace", "Portgas D. Ace" },
								hints = { "Fire Fist", "Flame Commandment", "Fire Gun" },
							},
							{
								id = "Law",
								universe = "One Piece",
								macroKey = nil,
								interval = 0.182,
								reach = 8.4,
								dist = 6.8,
								style = "Ladder",
								aliases = { "Law", "Trafalgar Law" },
								hints = { "Room", "Shambles", "Gamma Knife" },
							},
							{
								id = "Whitebeard",
								universe = "One Piece",
								macroKey = nil,
								interval = 0.212,
								reach = 9.0,
								dist = 7.2,
								style = "Downtilt",
								aliases = { "Whitebeard" },
								hints = { "Quake Punch", "Sea Quake", "Bisento" },
							},
							{
								id = "Goku Black",
								universe = "Dragon Ball",
								macroKey = nil,
								interval = 0.176,
								reach = 8.0,
								dist = 6.2,
								style = "Ladder",
								aliases = { "Goku Black", "Rose" },
								hints = { "Black Kamehameha", "Divine Lasso", "Scythe" },
							},
							{
								id = "Vegito",
								universe = "Dragon Ball",
								macroKey = nil,
								interval = 0.172,
								reach = 7.8,
								dist = 5.9,
								style = "Ladder",
								aliases = { "Vegito" },
								hints = { "Spirit Sword", "Final Kamehameha", "Savage Strike" },
							},
							{
								id = "Gogeta",
								universe = "Dragon Ball",
								macroKey = nil,
								interval = 0.172,
								reach = 7.8,
								dist = 5.9,
								style = "Ladder",
								aliases = { "Gogeta" },
								hints = { "Stardust Breaker", "Soul Punisher", "Punisher Drive" },
							},
							{
								id = "Broly",
								universe = "Dragon Ball",
								macroKey = nil,
								interval = 0.205,
								reach = 8.3,
								dist = 6.4,
								style = "Downtilt",
								aliases = { "Broly" },
								hints = { "Gigantic Slam", "Eraser Cannon", "Lariat" },
							},
							{
								id = "Hisoka",
								universe = "Hunter x Hunter",
								macroKey = nil,
								interval = 0.176,
								reach = 7.8,
								dist = 6.3,
								style = "Ladder",
								aliases = { "Hisoka" },
								hints = { "Bungee Gum", "Card Throw", "Texture Surprise" },
							},
							{
								id = "Kurapika",
								universe = "Hunter x Hunter",
								macroKey = nil,
								interval = 0.178,
								reach = 8.1,
								dist = 6.4,
								style = "Downtilt",
								aliases = { "Kurapika" },
								hints = { "Chain Jail", "Dowsing Chain", "Judgement Chain" },
							},
							{
								id = "Gilgamesh",
								universe = "Fate",
								macroKey = nil,
								interval = 0.188,
								reach = 8.2,
								dist = 7.2,
								style = "Downtilt",
								aliases = { "Gilgamesh" },
								hints = { "Gate of Babylon", "Enkidu", "Enuma Elish" },
							},
							{
								id = "Kazuma",
								universe = "Konosuba",
								macroKey = nil,
								interval = 0.180,
								reach = 7.6,
								dist = 6.2,
								style = "Downtilt",
								aliases = { "Kazuma" },
								hints = { "Steal", "Snipe", "Drain Touch" },
							},
						}
						for _, bd in _ip(bc) do
							ba({
								id = bd.id,
								name = bd.id,
								universe = bd.universe,
								aliases = bd.aliases,
								toolHints = bd.hints,
								macroKey = bd.macroKey,
								m1 = {
									swingInterval = bd.interval,
									startSec = _mx(0.06, bd.interval * 0.42),
									activeHold = 0.048,
									recovery = bd.interval + 0.025,
									reach = bd.reach,
									comboHits = 5,
									resetWindow = 0.64,
								},
								ladder = {
									triggerAfterHit = 4,
									preJumpDelay = 0.085,
									jumpHold = 0.34,
									airM1Delay = 0.135,
									airExtenderSlot = 1,
									airFinisherSlot = 2,
								},
								downtilt = {
									triggerAfterHit = 3,
									holdS = 0.135,
									delayBeforeM1 = 0.055,
									bounceWait = 0.22,
									followupSkillSlot = 2,
								},
								uptilt = {
									triggerAfterHit = 3,
									holdSpace = 0.155,
									delayBeforeM1 = 0.05,
									chaseJumpDelay = 0.19,
									followupSkillSlot = 1,
								},
								awakening = { transformDuration = 1.5, extendStyle = bd.style, modeComboOrder = {
									1,
									2,
									3,
									4,
								} },
								spacing = {
									preferredDist = bd.dist,
									engageDist = 28,
									kiteDist = bd.dist + 6.5,
									retreatHealthPct = 0.21,
								},
								skills = {
									a8(1, bd.id .. " Skill 1", 16, { isStarter = _T, isExtender = _T, cooldown = 11 }),
									a8(2, bd.id .. " Skill 2", 18, { isExtender = _T, air = _T, cooldown = 12 }),
									a8(3, bd.id .. " Skill 3", 22, { isStarter = _T, guardBreak = _T, cooldown = 13 }),
									a8(4, bd.id .. " Skill 4", 18, { isFinisher = _T, guardBreak = _T, cooldown = 15 }),
								},
							})
						end
						a7.Profiles = a_
						function a7.getAllNames()
							local bd = {}
							for k in _pr(a_) do
								if k ~= "Default" then
									_tin(bd, k)
								end
							end
							table.sort(bd)
							_tin(bd, 1, "Auto Detect")
							return bd
						end
						function a7.getProfile(bd)
							if type(bd) == "string" and a_[bd] then
								return a_[bd]
							end
							if type(bd) == "string" and bd ~= "" then
								local be = bd:lower()
								for _, bg in _pr(a_) do
									for _, bh in _ip(bg.aliases) do
										if bh:lower() == be or be:find(bh:lower(), 1, _T) then
											return bg
										end
									end
								end
							end
							return a_.Default
						end
						function a7.detectActiveCharacter()
							local bd = aV("AutoRosterOverride", "Auto Detect")
							if not aV("AutoRosterDetect", _T) and bd ~= "Auto Detect" then
								M2.FSM.activeCharacter = bd
								return a7.getProfile(bd)
							end
							if bd and bd ~= "Auto Detect" and not aV("AutoRosterDetect", _T) then
								return a7.getProfile(bd)
							end
							local be = 0
							local bg = "Default"
							local bh = {}
							if aT then
								local bi = aT:GetAttribute("Character") or aT:GetAttribute("CurrentCharacter")
								if type(bi) == "string" and bi ~= "" then
									_tin(bh, bi)
								end
							end
							local bi = a1()
							if bi then
								local bj = bi:GetAttribute("Character") or bi:GetAttribute("CurrentCharacter")
								if type(bj) == "string" and bj ~= "" then
									_tin(bh, bj)
								end
								for _, bk in _ip(bi:GetChildren()) do
									if bk:IsA("Tool") or bk:IsA("StringValue") then
										_tin(bh, bk.Name)
										if bk:IsA("StringValue") and type(bk.Value) == "string" then
											_tin(bh, bk.Value)
										end
									end
								end
							end
							local bp = a3()
							if bp then
								for _, bj in _ip(bp:GetChildren()) do
									_tin(bh, bj.Name)
								end
							end
							local bj = a2()
							if bj then
								local bk = bj:FindFirstChild("HUD")
								if bk then
									local bm = bk:FindFirstChild("Moves")
									if bm then
										for _, bn in _ip(bm:GetChildren()) do
											_tin(bh, bn.Name)
											local bo = bn:FindFirstChildOfClass("TextLabel")
											if bo and type(bo.Text) == "string" then
												_tin(bh, bo.Text)
											end
										end
									end
								end
							end
							for id, bk in _pr(a_) do
								if id ~= "Default" then
									local bm = 0
									for _, bn in _ip(bh) do
										local bo = _ts(bn):lower()
										for _, bq in _ip(bk.aliases) do
											if bo == bq:lower() then
												bm += 10
											elseif bo:find(bq:lower(), 1, _T) then
												bm += 4
											end
										end
										for _, bq in _ip(bk.toolHints) do
											if bo:find(bq:lower(), 1, _T) then
												bm += 6
											end
										end
									end
									if bm > be then
										be = bm
										bg = id
									end
								end
							end
							M2.FSM.detectedCharacter = bg
							if bd and bd ~= "Auto Detect" and not aV("AutoRosterDetect", _T) then
								M2.FSM.activeCharacter = bd
								return a7.getProfile(bd)
							end
							M2.FSM.activeCharacter = bg
							return a7.getProfile(bg)
						end
					end
					local a8 = {}
					do
						function a8.getMovesContainer()
							local a9 = a2()
							if not a9 then
								return nil
							end
							local a_ = a9:FindFirstChild("HUD")
							if not a_ then
								return nil
							end
							return a_:FindFirstChild("Moves")
						end
						function a8.isMoveFrameReady(a9)
							if not a9 then
								return _F
							end
							local a_ = a9:FindFirstChild("DisableCover")
							if a_ and a_.Visible then
								return _F
							end
							local cd = a9:FindFirstChild("CD")
							if cd and cd.Size and cd.Size.Y then
								return _ma(cd.Size.Y.Scale) < 0.03
							end
							return _F
						end
						function a8.isMoveReady(a9)
							local a_ = a8.getMovesContainer()
							if not a_ then
								return _F
							end
							if type(a9) == "string" then
								local ba = a_:FindFirstChild(a9)
								if ba then
									return a8.isMoveFrameReady(ba)
								end
								local bc = a9:lower()
								for _, bd in _ip(a_:GetChildren()) do
									if bd.Name:lower() == bc or bd.Name:lower():find(bc, 1, _T) then
										return a8.isMoveFrameReady(bd)
									end
									local be = bd:FindFirstChildOfClass("TextLabel")
									if be and type(be.Text) == "string" and be.Text:lower():find(bc, 1, _T) then
										return a8.isMoveFrameReady(bd)
									end
								end
							elseif type(a9) == "number" then
								local ba = { "1", "2", "3", "4" }
								local bc = { "Move1", "Move2", "Move3", "Move4" }
								local bd = a_:FindFirstChild(ba[a9] or "") or a_:FindFirstChild(bc[a9] or "")
								if bd then
									return a8.isMoveFrameReady(bd)
								end
							end
							return _F
						end
						function a8.getReadySlots(a9)
							local a_ = {}
							local ba = a8.getMovesContainer()
							if not ba then
								return { _T, _T, _T, _T }
							end
							for bc = 1, 4 do
								local ok = a8.isMoveReady(bc)
								if not ok and a9 and a9.skills and a9.skills[bc] then
									ok = a8.isMoveReady(a9.skills[bc].name)
								end
								a_[bc] = ok
							end
							return a_
						end
						function a8.isAwakeningActive()
							local a9 = a1()
							if not a9 then
								return _F
							end
							if
								a9:FindFirstChild("Mode")
								or a9:FindFirstChild("Awakened")
								or a9:FindFirstChild("InMode")
							then
								return _T
							end
							if a9:GetAttribute("InMode") == _T or a9:GetAttribute("Awakened") == _T then
								return _T
							end
							local a_ = a9:FindFirstChild("ModeActive")
							if a_ and a_:IsA("BoolValue") and a_.Value then
								return _T
							end
							return _F
						end
						function a8.isAwakeningReady()
							if a8.isAwakeningActive() then
								return _F
							end
							local a9 = a2()
							if not a9 then
								return _F
							end
							local a_ = a9:FindFirstChild("HUD")
							if not a_ then
								return _F
							end
							local ba = a_:FindFirstChild("Mode")
								or a_:FindFirstChild("Awakening")
								or a_:FindFirstChild("Meter")
							if ba then
								local bc = ba:FindFirstChild("Bar") or ba:FindFirstChild("Fill")
								if bc and bc.Size and bc.Size.X and bc.Size.X.Scale >= 0.99 then
									return _T
								end
								local bd = ba:FindFirstChild("Ready")
								if bd and bd.Visible then
									return _T
								end
							end
							local bc = a1()
							if bc then
								local bd = bc:GetAttribute("ModeMeter") or bc:GetAttribute("Awakening")
								if type(bd) == "number" and bd >= 100 then
									return _T
								end
							end
							return _F
						end
					end
					local a9 = {}
					do
						function a9.isEnemyBlocking(a_)
							if not a_ then
								return _F
							end
							if
								a_:FindFirstChild("Blocking")
								or a_:FindFirstChild("Block")
								or a_:FindFirstChild("Guard")
							then
								return _T
							end
							return a_:GetAttribute("Blocking") == _T
						end
						function a9.isEnemyStunned(a_)
							if not a_ then
								return _F
							end
							if
								a_:FindFirstChild("Stunned")
								or a_:FindFirstChild("Stun")
								or a_:FindFirstChild("HitStun")
								or a_:FindFirstChild("Ragdoll")
							then
								return _T
							end
							return a_:GetAttribute("Stunned") == _T or a_:GetAttribute("Ragdolled") == _T
						end
						function a9.isEnemyIframed(a_)
							if not a_ then
								return _F
							end
							if
								a_:FindFirstChild("IFrame")
								or a_:FindFirstChild("Iframe")
								or a_:FindFirstChild("Invincible")
								or a_:FindFirstChild("ForceField")
							then
								return _T
							end
							if a_:FindFirstChildOfClass("ForceField") then
								return _T
							end
							return a_:GetAttribute("IFrame") == _T
						end
						function a9.isEnemySwinging(a_)
							if not a_ then
								return _F
							end
							if
								a_:FindFirstChild("Attacking")
								or a_:FindFirstChild("UsingSkill")
								or a_:FindFirstChild("Swinging")
							then
								return _T
							end
							local ba = a_:FindFirstChildOfClass("Humanoid")
							local bc = ba and ba:FindFirstChildOfClass("Animator")
							if bc then
								for _, bd in _ip(bc:GetPlayingAnimationTracks()) do
									if
										bd.IsPlaying
										and (
											bd.Priority == Enum.AnimationPriority.Action
											or bd.Priority == Enum.AnimationPriority.Action2
											or bd.Priority == Enum.AnimationPriority.Action3
										)
									then
										return _T
									end
								end
							end
							return _F
						end
						function a9.isValidCandidate(a_, ba, bc, bd)
							local be, bg = a1()
							if not a_ or not be or not bg or a_ == be then
								return _F, math.huge
							end
							local bh = a_:FindFirstChild("HumanoidRootPart")
							local bi = a_:FindFirstChildOfClass("Humanoid")
							if not bh or not bi or bi.Health <= 0 then
								return _F, math.huge
							end
							if bc and not a_:FindFirstChild("Head") then
								return _F, math.huge
							end
							if bd and (bh:FindFirstChild("Away") or a_:FindFirstChild("Away")) then
								return _F, math.huge
							end
							local bj = aL and aL:GetPlayerFromCharacter(a_)
							if bj then
								if aV("IgnorePlayers", _F) then
									return _F, math.huge
								end
								if aV("LockTeamCheck", _T) and aT and aT.Team and bj.Team == aT.Team then
									return _F, math.huge
								end
								local bk = _ts(aV("TargetPlayerName", ""))
								if bk ~= "" and bj.Name ~= bk and bj.DisplayName ~= bk then
									return _F, math.huge
								end
							else
								if aV("IgnoreMobs", _F) then
									return _F, math.huge
								end
							end
							local bk = (bh.Position - bg.Position).Magnitude
							if ba and bk > ba then
								return _F, bk
							end
							return _T, bk
						end
						function a9.selectBestTarget(a_, ba)
							local bc = workspace:FindFirstChild("Live")
							if not bc then
								return nil, math.huge
							end
							local bd = M2.FSM.target
							local be = nil
							local bg = math.huge
							local bh = math.huge
							local bi = aV("AutoPlayTargetLock", _T)
							for _, bj in _ip(bc:GetChildren()) do
								local ok, bk = a9.isValidCandidate(bj, a_, _T, ba)
								if ok then
									local bm = bk
									if a9.isEnemyStunned(bj) then
										bm -= 3.5
									end
									if a9.isEnemyBlocking(bj) then
										bm += 2.0
									end
									if a9.isEnemyIframed(bj) then
										bm += 12.0
									end
									if bi and bj == bd then
										bm -= 4.0
									end
									if bm < bg then
										bg = bm
										be = bj
										bh = bk
									end
								end
							end
							return be, bh
						end
					end
					local a_ = {}
					do
						function a_.setKey(ba, bc)
							local kc = a4[ba]
							if not kc then
								return
							end
							local bd = bc == _T
							if M2.HeldKeys[ba] == bd then
								return
							end
							M2.HeldKeys[ba] = bd and _T or nil
							if aO then
								_pc(aO.SendKeyEvent, aO, bd, kc, _F, game)
							end
						end
						function a_.tapKey(ba, bc)
							a_.setKey(ba, _T)
							_tkw(bc or 0.06)
							a_.setKey(ba, _F)
						end
						function a_.sendMouse1(ba)
							local bc = ba == _T
							M2.HeldKeys.Mouse1 = bc and _T or nil
							if aO then
								local ok = _pc(aO.SendMouseButtonEvent, aO, 0, 0, 0, bc, game, 1)
								if ok then
									return
								end
							end
							if aP then
								if bc then
									_pc(aP.Button1Down, aP, _V2.zero)
								else
									_pc(aP.Button1Up, aP, _V2.zero)
								end
							end
						end
						function a_.sendMouse2(ba)
							local bc = ba == _T
							M2.HeldKeys.Mouse2 = bc and _T or nil
							if aO then
								local ok = _pc(aO.SendMouseButtonEvent, aO, 0, 0, 1, bc, game, 1)
								if ok then
									return
								end
							end
							if aP then
								if bc then
									_pc(aP.Button2Down, aP, _V2.zero)
								else
									_pc(aP.Button2Up, aP, _V2.zero)
								end
							end
						end
						function a_.releaseMovementKeys()
							a_.setKey("W", _F)
							a_.setKey("A", _F)
							a_.setKey("S", _F)
							a_.setKey("D", _F)
							a_.setKey("Space", _F)
						end
						function a_.releaseAllKeys()
							local ba = {}
							for k in _pr(M2.HeldKeys) do
								_tin(ba, k)
							end
							for _, k in _ip(ba) do
								if k == "Mouse1" then
									a_.sendMouse1(_F)
								elseif k == "Mouse2" then
									a_.sendMouse2(_F)
								else
									a_.setKey(k, _F)
								end
							end
							M2.HeldKeys = {}
						end
						function a_.faceTarget(ba, bc)
							local bd, be = a1()
							if not bd or not be or not ba then
								return _F
							end
							local bg = ba:FindFirstChild("HumanoidRootPart")
							if not bg then
								return _F
							end
							local bh = be.Position
							local bi = _vn(bg.Position.X, bh.Y, bg.Position.Z)
							if (bi - bh).Magnitude < 0.05 then
								return _F
							end
							local bj = _CF.lookAt(bh, bi)
							local bk = _mc(_tn(bc) or 0.55, 0.1, 1.0)
							be.CFrame = be.CFrame:Lerp(bj, bk)
							if aV("AutoPlayFaceCamera", _F) then
								local bm = workspace.CurrentCamera
								if bm then
									local bn = bm.CFrame.Position
									local bo = bg.Position + _vn(0, 0.8, 0)
									if (bo - bn).Magnitude > 1 then
										bm.CFrame = bm.CFrame:Lerp(_CF.lookAt(bn, bo), bk * 0.6)
									end
								end
							end
							return _T
						end
					end
					local ba = {}
					do
						function ba.isPlaying()
							return M2.MacroActive or (aB.Runtime and aB.Runtime.MacroPlaying == _T)
						end
						function ba.stop(bc)
							M2.MacroGen += 1
							M2.MacroActive = _F
							M2.MacroLabel = ""
							if aB.Runtime then
								aB.Runtime.MacroPlaying = _F
							end
							a_.releaseAllKeys()
							if bc then
								M2.FSM.lastTransitionReason = _ts(bc)
							end
						end
						function ba.playCompiled(bc, bd, be, bg)
							if type(bc) ~= "table" or #bc == 0 then
								return _F
							end
							if ba.isPlaying() then
								return _F
							end
							M2.MacroGen += 1
							local bh = M2.MacroGen
							M2.MacroActive = _T
							M2.MacroLabel = _ts(bd or "ComboMacro")
							if aB.Runtime then
								aB.Runtime.MacroPlaying = _T
							end
							_tks(function()
								local bi = _T
								for _, bj in _ip(bc) do
									if S.Unloaded or (aC and aC.Unloaded) or M2.MacroGen ~= bh then
										bi = _F
										break
									end
									if be and not aV(be, _F) then
										bi = _F
										break
									end
									if bj.kind == "wait" then
										local bk = bj.delay
										local bm = aU()
										while (aU() - bm) < bk do
											if S.Unloaded or (aC and aC.Unloaded) or M2.MacroGen ~= bh then
												bi = _F
												break
											end
											if be and not aV(be, _F) then
												bi = _F
												break
											end
											_tkw(_mn(0.03, bk - (aU() - bm)))
										end
										if not bi then
											break
										end
									elseif bj.kind == "mouse1" then
										if aV("AutoPlayFaceTarget", _T) and M2.FSM.target and bj.down then
											a_.faceTarget(M2.FSM.target, 0.7)
										end
										a_.sendMouse1(bj.down)
									elseif bj.kind == "mouse2" then
										a_.sendMouse2(bj.down)
									elseif bj.kind == "key" then
										a_.setKey(bj.key, bj.down)
									end
								end
								a_.releaseAllKeys()
								if M2.MacroGen == bh then
									M2.MacroActive = _F
									M2.MacroLabel = ""
									if aB.Runtime then
										aB.Runtime.MacroPlaying = _F
									end
								end
								if type(bg) == "function" then
									aJ("MacroOnFinished", bg, bi)
								end
							end)
							return _T
						end
						function ba.playJson(bc, bd, be, bg)
							local bh = a6.parseJson(bc)
							local bi = a6.compileSteps(bh)
							return ba.playCompiled(bi.steps, bd, be, bg)
						end
						function ba.playCharacterCombo(bc, bd, be)
							local bg = a6.getByCharacter(bc)
							if bg and bg.steps and #bg.steps > 0 then
								return ba.playCompiled(bg.steps, bg.key, bd, be)
							end
							local bh = aB.COMBO_MACROS and aB.COMBO_MACROS[bc]
							if bh then
								return ba.playJson(bh, bc, bd, be)
							end
							return _F
						end
						aF.runMacroJson = function(bc, bd)
							return ba.playJson(bc, bd or "BootstrapMacro", bd)
						end
						function ba.syncOnHitFlags(bc, bd)
							if M2.OnHitSyncing then
								return
							end
							M2.OnHitSyncing = _T
							aW("MacroOnHit", bc)
							aW("AutoComboOnM1", bc)
							if bd ~= "MacroOnHitBuilder" then
								aW("MacroOnHitBuilder", bc)
							end
							M2.OnHitSyncing = _F
						end
					end
					local bc = {}
					do
						local bd = { "One", "Two", "Three", "Four" }
						function bc.isBusy()
							return M2.ComboActive or ba.isPlaying()
						end
						function bc.abort(be)
							M2.ComboGen += 1
							M2.ComboActive = _F
							M2.FSM.lastComboStyle = be or "Aborted"
							a_.releaseAllKeys()
						end
						function bc.getDelayScale()
							local be = _tn(aV("AutoPlayM1DelayScale", 1.0)) or 1.0
							return _mc(be, 0.70, 1.50)
						end
						function bc.shouldContinue(be, bg)
							if S.Unloaded or (aC and aC.Unloaded) or M2.ComboGen ~= be then
								return _F
							end
							local bh, bi, bj = a1()
							if not bh or not bi or not bj or bj.Health <= 0 then
								return _F
							end
							if bg then
								local bk = bg:FindFirstChildOfClass("Humanoid")
								local bm = bg:FindFirstChild("HumanoidRootPart")
								if not bk or bk.Health <= 0 or not bm then
									return _F
								end
							end
							return _T
						end
						function bc.fireSkillSlot(be, bg, bh)
							local bi = bd[be]
							if not bi then
								return _F
							end
							if aV("AutoPlayRespectMoveCD", _T) and not a8.isMoveReady(be) then
								if not (bg and bg.skills and bg.skills[be] and a8.isMoveReady(bg.skills[be].name)) then
									return _F
								end
							end
							if bh and aV("AutoPlayFaceTarget", _T) then
								a_.faceTarget(bh, 0.85)
							end
							local bj = bg and bg.skills and bg.skills[be]
							local bk = aF.getInputRemote and aF.getInputRemote()
							local bm = workspace.CurrentCamera
							if bj and bk and bm and aV("AutoPlayRemoteAssist", _F) then
								aJ(
									"RosterSkillRemote",
									bk.FireServer,
									bk,
									"UseMove",
									{
										air = bj.air == _T,
										neutral = bj.neutral == _T,
										campos = bm.CFrame.Position,
										range = "2",
										ToolName = bj.toolName or bj.name,
										running = not (bj.neutral == _T),
										camdir = bm.CFrame.LookVector,
										targ = bh,
										teamtarg = bh,
										mousehit = bm.CFrame,
									}
								)
							end
							a_.setKey(bi, _T)
							_tkw(0.075)
							a_.setKey(bi, _F)
							_tkw((bj and bj.startup or 0.14) * bc.getDelayScale())
							return _T
						end
						function bc.swingM1(be, bg, bh, bi)
							local m1 = (bg and bg.m1) or a7.getProfile("Default").m1
							local bj = bc.getDelayScale()
							local bk = (m1.swingInterval or 0.185) * bj
							local bm = _mn((m1.activeHold or 0.048) * bj, bk * 0.65)
							local bn = _mx(0.03, bk - bm)
							for bo = 1, be do
								if not bc.shouldContinue(bi, bh) then
									return _F, bo - 1
								end
								if bh and a9.isEnemyBlocking(bh) and bo == 1 and aV("AutoPlayRespectBlock", _T) then
									return _F, 0
								end
								if bh and aV("AutoPlayFaceTarget", _T) then
									a_.faceTarget(bh, 0.78)
								end
								a_.sendMouse1(_T)
								_tkw(bm)
								a_.sendMouse1(_F)
								if bo < be then
									_tkw(bn)
								end
							end
							return _T, be
						end
						function bc.pickAvailableFollowup(be, bg, bh)
							local bi = a8.getReadySlots(be)
							local bj = aV("AutoPlayRespectMoveCD", _T)
							if bg and (not bj or bi[bg]) then
								return bg
							end
							if be and be.skills then
								for _, sk in _ip(be.skills) do
									if (not bj or bi[sk.slot]) and (not bh or sk.air or sk.isExtender) then
										return sk.slot
									end
								end
								for _, sk in _ip(be.skills) do
									if not bj or bi[sk.slot] then
										return sk.slot
									end
								end
							end
							return nil
						end
						function bc.runLadderSequence(be, bg, bh)
							local bi = (be and be.ladder) or a7.getProfile("Default").ladder
							local bj = bc.getDelayScale()
							M2.FSM.lastComboStyle = "Ladder (4 M1 + Uppercut)"
							local ok, bk = bc.swingM1(bi.triggerAfterHit or 4, be, bg, bh)
							if not ok or bk < 3 then
								return _F
							end
							if not bc.shouldContinue(bh, bg) then
								return _F
							end
							_tkw((bi.preJumpDelay or 0.085) * bj)
							a_.setKey("Space", _T)
							_tkw(0.065)
							a_.setKey("W", _T)
							_tkw((bi.airM1Delay or 0.13) * bj)
							if not bc.shouldContinue(bh, bg) then
								return _F
							end
							if aV("AutoPlayFaceTarget", _T) then
								a_.faceTarget(bg, 0.85)
							end
							a_.sendMouse1(_T)
							_tkw(0.06)
							a_.sendMouse1(_F)
							_tkw(_mx(0.05, ((bi.jumpHold or 0.34) - 0.19) * bj))
							a_.setKey("Space", _F)
							a_.setKey("W", _F)
							if aV("AutoPlayUseSkills", _T) then
								local bm = bc.pickAvailableFollowup(be, bi.airExtenderSlot, _T)
								if bm and bc.shouldContinue(bh, bg) then
									_tkw(0.09 * bj)
									bc.fireSkillSlot(bm, be, bg)
								end
								local bn = bc.pickAvailableFollowup(be, bi.airFinisherSlot, _F)
								if bn and bn ~= bm and bc.shouldContinue(bh, bg) then
									_tkw(0.16 * bj)
									bc.fireSkillSlot(bn, be, bg)
								end
							end
							return _T
						end
						function bc.runDowntiltSequence(be, bg, bh)
							local dt = (be and be.downtilt) or a7.getProfile("Default").downtilt
							local bi = bc.getDelayScale()
							M2.FSM.lastComboStyle = "Downtilt (3 M1 + Slam)"
							local ok, bj = bc.swingM1(dt.triggerAfterHit or 3, be, bg, bh)
							if not ok or bj < 2 then
								return _F
							end
							if not bc.shouldContinue(bh, bg) then
								return _F
							end
							a_.setKey("S", _T)
							_tkw((dt.delayBeforeM1 or 0.055) * bi)
							if aV("AutoPlayFaceTarget", _T) then
								a_.faceTarget(bg, 0.82)
							end
							a_.sendMouse1(_T)
							_tkw(0.055)
							a_.sendMouse1(_F)
							_tkw(_mx(0.03, ((dt.holdS or 0.135) - 0.055) * bi))
							a_.setKey("S", _F)
							_tkw((dt.bounceWait or 0.22) * bi)
							if not bc.shouldContinue(bh, bg) then
								return _F
							end
							if dt.followupDash and aV("AutoPlayDashEngage", _T) then
								a_.setKey("W", _T)
								a_.tapKey("Q", 0.06)
								_tkw(0.11 * bi)
								a_.setKey("W", _F)
							end
							if aV("AutoPlayUseSkills", _T) then
								local bk = bc.pickAvailableFollowup(be, dt.followupSkillSlot, _F)
								if bk and bc.shouldContinue(bh, bg) then
									bc.fireSkillSlot(bk, be, bg)
								end
							end
							return _T
						end
						function bc.runUptiltSequence(be, bg, bh)
							local ut = (be and be.uptilt) or a7.getProfile("Default").uptilt
							local bi = bc.getDelayScale()
							M2.FSM.lastComboStyle = "Uptilt (3 M1 + Launch)"
							local ok, bj = bc.swingM1(ut.triggerAfterHit or 3, be, bg, bh)
							if not ok or bj < 2 then
								return _F
							end
							if not bc.shouldContinue(bh, bg) then
								return _F
							end
							a_.setKey("Space", _T)
							_tkw((ut.delayBeforeM1 or 0.05) * bi)
							if aV("AutoPlayFaceTarget", _T) then
								a_.faceTarget(bg, 0.85)
							end
							a_.sendMouse1(_T)
							_tkw(0.055)
							a_.sendMouse1(_F)
							_tkw(_mx(0.04, ((ut.holdSpace or 0.155) - 0.055) * bi))
							a_.setKey("Space", _F)
							_tkw((ut.chaseJumpDelay or 0.185) * bi)
							if aV("AutoPlayUseSkills", _T) and bc.shouldContinue(bh, bg) then
								local bk = bc.pickAvailableFollowup(be, ut.followupSkillSlot, _T)
								if bk then
									bc.fireSkillSlot(bk, be, bg)
								end
							end
							return _T
						end
						function bc.runInfiniteStyle(be, bg, bh, bi)
							local bj = be or aV("AutoPlayM1Style", "Auto Roster Optimal")
							if bj == "Auto Roster Optimal" then
								local bk = bg and bg.awakening and bg.awakening.extendStyle
								if bk == "Downtilt" and aV("AutoPlayUseDowntilt", _T) then
									return bc.runDowntiltSequence(bg, bh, bi)
								elseif bk == "Uptilt" and aV("AutoPlayUseUptilt", _T) then
									return bc.runUptiltSequence(bg, bh, bi)
								elseif aV("AutoPlayUseLadder", _T) then
									return bc.runLadderSequence(bg, bh, bi)
								end
								bj = "5 M1"
							end
							if bj == "4 M1 + Uppercut" then
								return bc.runLadderSequence(bg, bh, bi)
							elseif bj == "3 M1 + Slam" then
								return bc.runDowntiltSequence(bg, bh, bi)
							elseif bj == "3 M1 + Kick" then
								return bc.runUptiltSequence(bg, bh, bi)
							end
							M2.FSM.lastComboStyle = "5 M1 String"
							local ok = bc.swingM1(5, bg, bh, bi)
							if not ok then
								return _F
							end
							if aV("AutoPlayUseSkills", _T) and bc.shouldContinue(bi, bh) then
								local bk = bc.pickAvailableFollowup(bg, nil, _F)
								if bk then
									_tkw(0.08 * bc.getDelayScale())
									bc.fireSkillSlot(bk, bg, bh)
								end
							end
							return _T
						end
						function bc.tryActivateAwakening(be)
							if not aV("AutoPlayUseAwakening", _T) then
								return _F
							end
							if not a8.isAwakeningReady() then
								return _F
							end
							local bg = aF.getInputRemote and aF.getInputRemote()
							if bg then
								aJ("ActivateModeRemote", bg.FireServer, bg, "UseMode")
							end
							a_.tapKey("G", 0.08)
							M2.FSM.lastAwakeningAt = aU()
							return _T
						end
						function bc.runAwakeningRoutine(be, bg, bh)
							local bi = (be and be.awakening) or a7.getProfile("Default").awakening
							M2.FSM.lastComboStyle = "Awakening (" .. _ts(bi.modeTag or "Mode") .. ")"
							if not a8.isAwakeningActive() then
								bc.tryActivateAwakening(be)
								local bj = (bi.transformDuration or 1.45) * 0.72
								local bk = aU()
								while (aU() - bk) < bj do
									if not bc.shouldContinue(bh, bg) then
										return _F
									end
									if a8.isAwakeningActive() then
										break
									end
									_tkw(0.06)
								end
							end
							if bi.modeMacro and a6.RAW[bi.modeMacro] then
								return ba.playCharacterCombo(bi.modeMacro, nil)
							end
							local ok = bc.swingM1(3, be, bg, bh)
							if not ok then
								return _F
							end
							for _, bj in _ip(bi.modeComboOrder or { 1, 2, 3, 4 }) do
								if not bc.shouldContinue(bh, bg) then
									break
								end
								if a8.isMoveReady(bj) or not aV("AutoPlayRespectMoveCD", _T) then
									bc.fireSkillSlot(bj, be, bg)
									_tkw(0.18 * bc.getDelayScale())
								end
							end
							return _T
						end
						function bc.executeComboAsync(be, bg, bh, bi)
							if bc.isBusy() then
								return _F
							end
							M2.ComboGen += 1
							local bj = M2.ComboGen
							M2.ComboActive = _T
							M2.FSM.comboCount += 1
							_tks(function()
								local bk = _F
								if be == "Awakening" then
									bk = bc.runAwakeningRoutine(bg, bh, bj)
								elseif be == "Ladder" then
									bk = bc.runLadderSequence(bg, bh, bj)
								elseif be == "Downtilt" then
									bk = bc.runDowntiltSequence(bg, bh, bj)
								elseif be == "Uptilt" then
									bk = bc.runUptiltSequence(bg, bh, bj)
								else
									bk = bc.runInfiniteStyle(aV("AutoPlayM1Style", "Auto Roster Optimal"), bg, bh, bj)
								end
								a_.releaseAllKeys()
								if M2.ComboGen == bj then
									M2.ComboActive = _F
								end
								if type(bi) == "function" then
									aJ("ComboRoutineDone", bi, bk)
								end
							end)
							return _T
						end
					end
					local bd = {}
					do
						local function be(bg, bh)
							local bi = M2.FSM
							if bi.state ~= bg then
								bi.previousState = bi.state
								bi.state = bg
								bi.stateEnteredAt = aU()
							end
							if bh then
								bi.lastTransitionReason = bh
							end
						end
						local function bg(bh, bi, bj, bk)
							local bm = bh.Position - bi.Position
							local bn = _vn(bm.X, 0, bm.Z)
							local bo = bn.Magnitude
							local bq = 1.6
							if bo > (bj + bq) then
								a_.setKey("W", _T)
								a_.setKey("S", _F)
							elseif bo < _mx(2.0, bj - bq) then
								a_.setKey("W", _F)
								a_.setKey("S", _T)
							else
								a_.setKey("W", _F)
								a_.setKey("S", _F)
							end
							if bk then
								local br = aU()
								if (br - M2.FSM.lastStrafeFlipAt) > 1.35 then
									M2.FSM.lastStrafeFlipAt = br
									M2.FSM.strafeDir = -M2.FSM.strafeDir
								end
								if bo < (bj + 6) then
									a_.setKey("A", M2.FSM.strafeDir < 0)
									a_.setKey("D", M2.FSM.strafeDir > 0)
								else
									a_.setKey("A", _F)
									a_.setKey("D", _F)
								end
							else
								a_.setKey("A", _F)
								a_.setKey("D", _F)
							end
						end
						local function bh(bi, bj, bk, bm)
							local bn = (bi.Position - bj.Position).Magnitude
							if bn < bk then
								a_.setKey("W", _F)
								a_.setKey("S", _T)
							elseif bn > (bk + 4.5) then
								a_.setKey("S", _F)
								a_.setKey("W", _T)
							else
								a_.setKey("W", _F)
								a_.setKey("S", _F)
							end
							if bm then
								local bo = aU()
								if (bo - M2.FSM.lastStrafeFlipAt) > 0.95 then
									M2.FSM.lastStrafeFlipAt = bo
									M2.FSM.strafeDir = -M2.FSM.strafeDir
								end
								a_.setKey("A", M2.FSM.strafeDir < 0)
								a_.setKey("D", M2.FSM.strafeDir > 0)
							else
								a_.setKey("A", _F)
								a_.setKey("D", _F)
							end
						end
						local function bi(bj, bk)
							local bm = aV("AutoPlayMode", "Balanced")
							if bm == "Macro 120-0" then
								local bn = a6.getByCharacter(bj.macroKey or bj.name)
								if bn then
									return "Macro120", bn
								end
							end
							if aV("AutoPlayUseAwakening", _T) and (a8.isAwakeningReady() or a8.isAwakeningActive()) then
								if (aU() - M2.FSM.lastAwakeningAt) > 4.0 then
									return "Awakening", nil
								end
							end
							local bn = a8.getReadySlots(bj)
							local bo = bn[1] or bn[2] or bn[3] or bn[4]
							local bq = bj.macroKey
							if bm ~= "M1 & Tech Only" and bq and a6.RAW[bq] and bo then
								return "Macro120", a6.getByCharacter(bq)
							end
							local br = aV("AutoPlayM1Style", "Auto Roster Optimal")
							if
								br == "4 M1 + Uppercut"
								or (
									br == "Auto Roster Optimal"
									and bj.awakening.extendStyle == "Ladder"
									and aV("AutoPlayUseLadder", _T)
								)
							then
								return "Ladder", nil
							elseif
								br == "3 M1 + Slam"
								or (
									br == "Auto Roster Optimal"
									and bj.awakening.extendStyle == "Downtilt"
									and aV("AutoPlayUseDowntilt", _T)
								)
							then
								return "Downtilt", nil
							elseif
								br == "3 M1 + Kick"
								or (
									br == "Auto Roster Optimal"
									and bj.awakening.extendStyle == "Uptilt"
									and aV("AutoPlayUseUptilt", _T)
								)
							then
								return "Uptilt", nil
							end
							return "M1String", nil
						end
						function bd.reset(bj)
							if M2.ComboActive then
								bc.abort(bj)
							end
							if ba.isPlaying() then
								ba.stop(bj)
							end
							a_.releaseAllKeys()
							M2.FSM.target = nil
							M2.FSM.targetName = "None"
							M2.FSM.targetDist = 0
							be("Idle", bj or "AutoPlay Disabled")
						end
						function bd.step(dt)
							if S.Unloaded or (aC and aC.Unloaded) then
								return
							end
							if not aV("AutoPlayEnabled", _F) then
								if M2.FSM.state ~= "Idle" then
									bd.reset("Disabled")
								end
								return
							end
							local bj = aU()
							if (bj - M2.FSM.lastStepAt) < 0.045 then
								return
							end
							M2.FSM.lastStepAt = bj
							local bk, bm, bn = a1()
							if not bk or not bm or not bn or bn.Health <= 0 then
								if M2.FSM.state ~= "Idle" then
									bd.reset("Local character unavailable")
								end
								return
							end
							local bo = a7.detectActiveCharacter()
							local bq = _tn(aV("AutoPlayEngageRange", bo.spacing.engageDist or 28)) or 28
							local br = _tn(aV("AutoPlayPreferredDist", bo.spacing.preferredDist or 6.2)) or 6.2
							local bs = _tn(aV("AutoPlayKiteDist", bo.spacing.kiteDist or 12.5)) or 12.5
							local bt = (_tn(aV("AutoPlayDisengageHp", 20)) or 20) / 100
							local bu = aV("AutoPlaySkipAway", _T)
							local bv = aV("AutoPlayStrafe", _T)
							local bw = aV("AutoPlayMode", "Balanced")
							if bc.isBusy() then
								be("ExecuteCombo", "Running " .. _ts(M2.FSM.lastComboStyle))
								if aV("AutoPlayFaceTarget", _T) and M2.FSM.target then
									a_.faceTarget(M2.FSM.target, 0.45)
								end
								return
							end
							local bx = M2.FSM.target
							local by, bz = a9.isValidCandidate(bx, bq + 14, _T, bu)
							if not by or (bj - M2.FSM.lastAcquireAt) > 0.75 then
								M2.FSM.lastAcquireAt = bj
								local bA, bB = a9.selectBestTarget(bq + 14, bu)
								if bA then
									bx = bA
									bz = bB
									by = _T
								else
									bx = nil
									bz = 0
									by = _F
								end
							end
							M2.FSM.target = bx
							if not by or not bx then
								M2.FSM.targetName = "None"
								M2.FSM.targetDist = 0
								a_.releaseMovementKeys()
								be("Acquire", "Scanning for valid target within " .. _ts(bq) .. " studs")
								return
							end
							local bA = bx:FindFirstChild("HumanoidRootPart")
							if not bA then
								be("Acquire", "Target missing HumanoidRootPart")
								return
							end
							M2.FSM.targetName = bx.Name
							M2.FSM.targetDist = bz
							if aV("AutoPlayFaceTarget", _T) then
								a_.faceTarget(bx, 0.55)
							end
							local bB = bn.MaxHealth > 0 and (bn.Health / bn.MaxHealth) or 1
							if bB <= bt then
								be("Disengage", _sf("Low HP (%.0f%%) -> kiting away", bB * 100))
								bh(bA, bm, bs + 6, bv)
								if (bj - M2.FSM.lastDashAt) > 2.4 and aV("AutoPlayDashEngage", _T) then
									M2.FSM.lastDashAt = bj
									a_.tapKey("Q", 0.06)
								end
								return
							end
							if a9.isEnemyIframed(bx) then
								be("Kite", "Enemy i-framed -> holding spacing")
								bh(bA, bm, bs, bv)
								return
							end
							if bw == "Kite & Punish" and a9.isEnemySwinging(bx) and bz <= (br + 3.5) then
								be("Kite", "Enemy swinging -> baiting whiff")
								bh(bA, bm, bs, bv)
								if aV("AutoPlayJumpBait", _F) and (bj - M2.FSM.lastJumpAt) > 1.8 then
									M2.FSM.lastJumpAt = bj
									a_.tapKey("Space", 0.14)
								end
								return
							end
							local bC = (bo.m1 and bo.m1.reach or 7.5) + 1.0
							if bz > bq then
								be("Acquire", _sf("Target %.1f studs (> %d engage)", bz, bq))
								bg(bA, bm, br, _F)
								return
							elseif bz > bC then
								be("Approach", _sf("Closing gap (%.1f -> %.1f)", bz, br))
								bg(bA, bm, br, bv)
								if
									aV("AutoPlayDashEngage", _T)
									and bz > (br + 7)
									and (bj - M2.FSM.lastDashAt) > 2.2
								then
									M2.FSM.lastDashAt = bj
									a_.tapKey("Q", 0.06)
								end
								if aV("AutoPlayUseSkills", _T) and (bj - M2.FSM.lastStarterAt) > 2.6 then
									for _, sk in _ip(bo.skills or {}) do
										if sk.isStarter and bz <= (sk.range or 22) and bz >= 10 then
											if not aV("AutoPlayRespectMoveCD", _T) or a8.isMoveReady(sk.slot) then
												M2.FSM.lastStarterAt = bj
												be("ConfirmStarter", "Opening with " .. _ts(sk.name))
												a_.releaseMovementKeys()
												_tks(function()
													bc.fireSkillSlot(sk.slot, bo, bx)
												end)
												return
											end
										end
									end
								end
								return
							end
							if a9.isEnemyBlocking(bx) and aV("AutoPlayUseSkills", _T) then
								for _, sk in _ip(bo.skills or {}) do
									if
										sk.guardBreak and (
											not aV("AutoPlayRespectMoveCD", _T) or a8.isMoveReady(sk.slot)
										)
									then
										be("BaitBlock", "Guard break via " .. _ts(sk.name))
										a_.releaseMovementKeys()
										bc.executeComboAsync("M1String", bo, bx)
										_tks(function()
											bc.fireSkillSlot(sk.slot, bo, bx)
										end)
										return
									end
								end
								be("BaitBlock", "Enemy blocking -> strafe spacing")
								bh(bA, bm, br + 2.5, _T)
								return
							end
							if (bj - M2.FSM.lastComboAt) < 0.35 then
								bg(bA, bm, br, bv)
								return
							end
							M2.FSM.lastComboAt = bj
							a_.releaseMovementKeys()
							local bD, bE = bi(bo, bx)
							if bD == "Macro120" and bE then
								be("ExecuteCombo", "Playing 120-0 macro: " .. bE.key)
								M2.FSM.lastComboStyle = "Macro 120-0 (" .. bE.key .. ")"
								ba.playCompiled(bE.steps, bE.key, "AutoPlayEnabled")
							elseif bD == "Awakening" then
								be("Awakening", "Triggering awakening combo")
								bc.executeComboAsync("Awakening", bo, bx)
							else
								be("ExecuteCombo", "Running " .. _ts(bD) .. " (" .. bo.name .. ")")
								bc.executeComboAsync(bD, bo, bx)
							end
						end
					end
					local be = {}
					do
						local bg = _un(0.158, 0, 0.187, 0)
						local bh = _un(0.32, 0, 0.32, 0)
						local bi = _cn(1, 0.152941, 0.152941)
						local function bj(a, b, bk)
							if _tf(a) ~= "UDim2" or _tf(b) ~= "UDim2" then
								return _F
							end
							bk = bk or 0.03
							return _ma(a.X.Scale - b.X.Scale) <= bk and _ma(a.Y.Scale - b.Y.Scale) <= bk
						end
						local function bk(c1, c2)
							if _tf(c1) ~= "Color3" or _tf(c2) ~= "Color3" then
								return _F
							end
							return _ma(c1.R - c2.R) < 0.14 and _ma(c1.G - c2.G) < 0.14 and _ma(c1.B - c2.B) < 0.14
						end
						local function bm(bn)
							if not bn or not bn.Visible then
								return _F
							end
							if aQ and aO then
								local ok = _pc(function()
									aQ.SelectedObject = bn
									aO:SendKeyEvent(_T, Enum.KeyCode.Return, _F, game)
									aO:SendKeyEvent(_F, Enum.KeyCode.Return, _F, game)
									aQ.SelectedObject = nil
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						local function bn(bo, bq)
							local br = aU()
							local bs = M2.AssistCooldowns[bo] or 0
							if (br - bs) < (bq or 0.25) then
								return _F
							end
							M2.AssistCooldowns[bo] = br
							return _T
						end
						function be.stepNanamiChance()
							if not (aV("AutoNanamiBlackFlash", _F) or aV("NanamiTiming", _F)) then
								return
							end
							local bo = a2()
							if not bo then
								return
							end
							local bq = bo:FindFirstChild("NanamiCutGUI")
							if bq and bq.Enabled and bn("NanamiBF", 0.35) then
								local br = _tn(aV("NanamiChance", 100)) or 100
								if math.random(1, 100) <= br then
									_tks(function()
										a_.sendMouse1(_T)
										_tkw(0.04)
										a_.sendMouse1(_F)
									end)
								end
							end
						end
						function be.stepOsuAssists()
							local bo = aV("AutoTengenOsu", _F) or aV("TengenTiming", _F)
							local bq = aV("AutoMikuOsu", _F) or aV("MikuTiming", _F)
							if not bo and not bq then
								return
							end
							local br = a2()
							if not br then
								return
							end
							local bs = _tn(aV("TengenChance", 100)) or 100
							local bt = _tn(aV("MikuChance", 100)) or 100
							for _, bu in _ip(br:GetDescendants()) do
								if (bu:IsA("TextButton") or bu:IsA("ImageButton")) and bu.Visible then
									local bv = bu.Name:lower()
									local bw = bu.Parent and bu.Parent.Name or ""
									local bx = bo and (
											bv:find("tengen", 1, _T)
											or bv:find("osu", 1, _T)
											or bw == "KeysFrame"
										)
									local by = bq
										and (
											bv:find("miku", 1, _T)
											or bw == "MikuFrame"
											or bw == "MikuOsu1"
											or bw == "MikuOsu"
										)
									if bx and not bv:find("miku", 1, _T) then
										local bz = bj(bu.Size, bg, 0.045)
											or (bu:IsA("ImageButton") and bk(bu.ImageColor3, bi))
										if bz or bu.Name == "OsuCheck" then
											if bn(bu, 0.20) and math.random(1, 100) <= bs then
												bm(bu)
											end
										end
									elseif by then
										local bz = bj(bu.Size, bh, 0.05)
											or (bu:IsA("ImageButton") and bk(bu.ImageColor3, bi))
										if bz or bu.Name == "MikuCheck" or bu.Name == "MikuCheck2" then
											if bn(bu, 0.20) and math.random(1, 100) <= bt then
												bm(bu)
											end
										end
									end
								end
							end
						end
						function be.stopHeadride()
							local hr = M2.Headride
							hr.active = _F
							hr.target = nil
							local bo, bq, br = a1()
							if br and hr.savedAutoRotate ~= nil then
								br.AutoRotate = hr.savedAutoRotate
							end
							hr.savedAutoRotate = nil
							if bq then
								bq.AssemblyLinearVelocity = _V3.zero
							end
						end
						function be.stepHeadride()
							if not aV("AutoHeadride", _F) then
								if M2.Headride.active or M2.Headride.savedAutoRotate ~= nil then
									be.stopHeadride()
								end
								return
							end
							local bo, bq, br = a1()
							if not bo or not bq or not br or br.Health <= 0 then
								be.stopHeadride()
								return
							end
							local bs = _tn(aV("HeadrideRange", 20)) or 20
							local bt = _tn(aV("HeadrideHeight", 3)) or 3
							local bu, bv = a9.selectBestTarget(bs, _T)
							if not bu or bv > bs then
								if M2.Headride.active then
									be.stopHeadride()
								end
								return
							end
							local bw = bu:FindFirstChild("Head")
							local bx = bu:FindFirstChild("HumanoidRootPart")
							if not bw or not bx then
								return
							end
							if M2.Headride.savedAutoRotate == nil then
								M2.Headride.savedAutoRotate = br.AutoRotate
							end
							br.AutoRotate = _F
							M2.Headride.active = _T
							M2.Headride.target = bu
							local by = bw.Position + _vn(0, bt, 0)
							local bz = _vn(bx.Position.X, by.Y, bx.Position.Z)
							bq.AssemblyLinearVelocity = _V3.zero
							if (bz - by).Magnitude > 0.05 then
								bq.CFrame = _CF.lookAt(by, bz)
							else
								bq.CFrame = _cf(by)
							end
						end
						function be.step()
							if S.Unloaded or (aC and aC.Unloaded) then
								return
							end
							be.stepNanamiChance()
							be.stepOsuAssists()
						end
					end
					do
						local function bg(bh, bi)
							if bh and aC and type(aC.BindKeybind) == "function" then
								_pc(aC.BindKeybind, aC, bh, bi or { Mode = "Toggle" })
							end
						end
						local function bh()
							if aC and type(aC.Options) == "table" and aC.Options.ComboMode then
								local bi = aC.Options.ComboMode
								local bj = a6.getAvailableNames()
								if type(bi.SetValues) == "function" then
									_pc(bi.SetValues, bi, bj)
								elseif type(bi.Values) == "table" then
									bi.Values = bj
								end
							end
						end
						bh()
						local bi = aD.AutoPlayTab
						if bi and type(bi.AddGroupbox) == "function" then
							local bj = bi:AddGroupbox("Auto Play Engine", "swords")
							local bk = bi:AddGroupbox("Spacing & Kiting FSM", "navigation")
							local bm = bi:AddGroupbox("M1, Tilt & Awakening Logic", "zap")
							local bn = bi:AddGroupbox("Live FSM Telemetry", "activity")
							if aX("AutoPlayEnabled") then
								local bo = bj:AddToggle("AutoPlayEnabled", {
									Text = "Enable Auto Play FSM",
									Description = "Full autonomous spacing, kiting, starter confirm, ladder/downtilt/uptilt & 120-0 combo engine",
									Default = _F,
									Callback = function(v)
										aE.AutoPlayEnabled = v
										if not v then
											bd.reset("Toggled Off")
										end
									end,
								})
								bg(bo, { Default = Enum.KeyCode.RightAlt, Mode = "Toggle" })
							end
							if aX("AutoPlayMode") then
								bj:AddDropdown("AutoPlayMode", {
									Text = "Playstyle Mode",
									Description = "Selects combat decision bias for the Auto Play FSM",
									Values = { "Balanced", "Aggressive", "Kite & Punish", "Macro 120-0", "M1 & Tech Only" },
									Default = "Balanced",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoPlayMode = v
										end
									end,
								})
							end
							if aX("AutoRosterDetect") then
								bj:AddToggle("AutoRosterDetect", {
									Text = "Auto Detect Character",
									Description = "Automatically detects active ABA character M1 timings & skills from HUD/Backpack",
									Default = _T,
									Callback = function(v)
										aE.AutoRosterDetect = v
									end,
								})
							end
							if aX("AutoRosterOverride") then
								bj:AddDropdown("AutoRosterOverride", {
									Text = "Roster Profile Override",
									Description = "Forces a specific character timing profile when Auto Detect is off",
									Values = a7.getAllNames(),
									Default = "Auto Detect",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoRosterOverride = v
										end
									end,
								})
							end
							if aX("AutoPlayEngageRange") then
								bk:AddSlider("AutoPlayEngageRange", {
									Text = "Engage Range",
									Description = "Maximum distance to acquire and close in on targets",
									Default = 28,
									Min = 10,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aE.AutoPlayEngageRange = _tn(v) or 28
									end,
								})
							end
							if aX("AutoPlayPreferredDist") then
								bk:AddSlider("AutoPlayPreferredDist", {
									Text = "Preferred Melee Spacing",
									Description = "Ideal stud distance maintained during neutral and M1 pressure",
									Default = 6.2,
									Min = 3.0,
									Max = 14.0,
									Decimals = 1,
									Callback = function(v)
										aE.AutoPlayPreferredDist = _tn(v) or 6.2
									end,
								})
							end
							if aX("AutoPlayKiteDist") then
								bk:AddSlider("AutoPlayKiteDist", {
									Text = "Kite Spacing",
									Description = "Hold distance when target is swinging, blocking, or i-framed",
									Default = 12.5,
									Min = 6.0,
									Max = 26.0,
									Decimals = 1,
									Callback = function(v)
										aE.AutoPlayKiteDist = _tn(v) or 12.5
									end,
								})
							end
							if aX("AutoPlayDisengageHp") then
								bk:AddSlider("AutoPlayDisengageHp", {
									Text = "Disengage HP %",
									Description = "Switches FSM to Kite/Disengage below this health percentage",
									Default = 20,
									Min = 0,
									Max = 65,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aE.AutoPlayDisengageHp = _tn(v) or 20
									end,
								})
							end
							if aX("AutoPlayStrafe") then
								bk:AddToggle("AutoPlayStrafe", {
									Text = "Circular Strafe",
									Description = "Alternates A/D strafe movement around the target during neutral",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayStrafe = v
									end,
								})
							end
							if aX("AutoPlayDashEngage") then
								bk:AddToggle("AutoPlayDashEngage", {
									Text = "Auto Dash Engage (Q)",
									Description = "Uses Q dash to close long gaps or disengage on low HP",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayDashEngage = v
									end,
								})
							end
							if aX("AutoPlayFaceTarget") then
								bk:AddToggle("AutoPlayFaceTarget", {
									Text = "Lock Facing to Target",
									Description = "Steers character yaw toward target during M1 strings and skills",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayFaceTarget = v
									end,
								})
							end
							if aX("AutoPlayFaceCamera") then
								bk:AddToggle("AutoPlayFaceCamera", {
									Text = "Soft Aim Camera",
									Description = "Smoothly aligns camera toward target during combo starters",
									Default = _F,
									Callback = function(v)
										aE.AutoPlayFaceCamera = v
									end,
								})
							end
							if aX("AutoPlayJumpBait") then
								bk:AddToggle("AutoPlayJumpBait", {
									Text = "Jump Bait Whiffs",
									Description = "Jumps laterally while kiting enemy swings",
									Default = _F,
									Callback = function(v)
										aE.AutoPlayJumpBait = v
									end,
								})
							end
							if aX("AutoPlaySkipAway") then
								bk:AddToggle("AutoPlaySkipAway", {
									Text = "Ignore Away Players",
									Description = "Skips targets flagged Away/AFK in workspace.Live",
									Default = _T,
									Callback = function(v)
										aE.AutoPlaySkipAway = v
									end,
								})
							end
							if aX("AutoPlayTargetLock") then
								bk:AddToggle("AutoPlayTargetLock", {
									Text = "Target Lock Hysteresis",
									Description = "Prefers staying locked on current target during combos",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayTargetLock = v
									end,
								})
							end
							if aX("AutoPlayM1Style") then
								bm:AddDropdown("AutoPlayM1Style", {
									Text = "M1 Extension Style",
									Description = "Determines whether M1 strings end in Ladder, Uptilt, Downtilt, or 5 M1",
									Values = {
										"Auto Roster Optimal",
										"4 M1 + Uppercut",
										"3 M1 + Slam",
										"3 M1 + Kick",
										"5 M1",
									},
									Default = "Auto Roster Optimal",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoPlayM1Style = v
										end
									end,
								})
							end
							if aX("AutoPlayM1DelayScale") then
								bm:AddSlider("AutoPlayM1DelayScale", {
									Text = "M1 Cadence Scale",
									Description = "Multiplier applied to per-character M1 and jump-extend delays",
									Default = 1.0,
									Min = 0.75,
									Max = 1.35,
									Decimals = 2,
									Suffix = "x",
									Callback = function(v)
										aE.AutoPlayM1DelayScale = _tn(v) or 1.0
									end,
								})
							end
							if aX("AutoPlayUseLadder") then
								bm:AddToggle("AutoPlayUseLadder", {
									Text = "Allow Ladder Extends",
									Description = "Uses 4 M1 + Space + Air M1 ladder follow-ups",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayUseLadder = v
									end,
								})
							end
							if aX("AutoPlayUseDowntilt") then
								bm:AddToggle("AutoPlayUseDowntilt", {
									Text = "Allow Downtilt Slams",
									Description = "Uses 3 M1 + S slam + dash bounce extenders",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayUseDowntilt = v
									end,
								})
							end
							if aX("AutoPlayUseUptilt") then
								bm:AddToggle("AutoPlayUseUptilt", {
									Text = "Allow Uptilt Launches",
									Description = "Uses 3 M1 + Space launcher + air chase skills",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayUseUptilt = v
									end,
								})
							end
							if aX("AutoPlayUseSkills") then
								bm:AddToggle("AutoPlayUseSkills", {
									Text = "Weave Character Skills",
									Description = "Uses ready character skills (1-4) inside combos and guard breaks",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayUseSkills = v
									end,
								})
							end
							if aX("AutoPlayUseAwakening") then
								bm:AddToggle("AutoPlayUseAwakening", {
									Text = "Auto Awakening Combos",
									Description = "Triggers Mode/Awakening when full and executes awakening skill chains",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayUseAwakening = v
									end,
								})
							end
							if aX("AutoPlayRespectMoveCD") then
								bm:AddToggle("AutoPlayRespectMoveCD", {
									Text = "Check HUD Cooldowns",
									Description = "Reads HUD Moves DisableCover and CD bar before pressing skills",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayRespectMoveCD = v
									end,
								})
							end
							if aX("AutoPlayRespectBlock") then
								bm:AddToggle("AutoPlayRespectBlock", {
									Text = "Respect Enemy Guard",
									Description = "Avoids raw M1 into blocking targets and prioritizes guard breaks",
									Default = _T,
									Callback = function(v)
										aE.AutoPlayRespectBlock = v
									end,
								})
							end
							if aX("AutoPlayRemoteAssist") then
								bm:AddToggle("AutoPlayRemoteAssist", {
									Text = "Hybrid UseMove Aim Assist",
									Description = "Pairs key presses with UseMove target metadata when Input remote is present",
									Default = _F,
									Callback = function(v)
										aE.AutoPlayRemoteAssist = v
									end,
								})
							end
							if type(bn.AddLabel) == "function" then
								M2.Labels.FsmStatus = bn:AddLabel("State: Idle | Char: Default | Target: None")
								M2.Labels.ComboStatus = bn:AddLabel("Routine: None | Combos: 0 | Macro: Idle")
							end
						end
						local bj = aD.TimingSub
						if bj and type(bj.AddGroupbox) == "function" then
							local bk = bj:AddGroupbox("Timing Precision & Headride", "arrow-up")
							if aX("NanamiChance") then
								bk:AddSlider("NanamiChance", {
									Text = "Nanami Hit Chance",
									Description = "Chance to land Nanami's Black Flash timing window",
									Min = 0,
									Max = 100,
									Default = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aE.NanamiChance = _tn(v) or 100
									end,
								})
							end
							if aX("MikuChance") then
								bk:AddSlider("MikuChance", {
									Text = "Miku Hit Chance",
									Description = "Chance to hit each Miku rhythm note",
									Min = 0,
									Max = 100,
									Default = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aE.MikuChance = _tn(v) or 100
									end,
								})
							end
							if aX("AutoHeadride") then
								local bm = bk:AddToggle("AutoHeadride", {
									Text = "Auto Headride",
									Description = "Positions cleanly above nearest enemy Head (with AutoRotate restore on stop)",
									Default = _F,
									Callback = function(v)
										aE.AutoHeadride = v
										if not v then
											be.stopHeadride()
										end
									end,
								})
								bg(bm, { Mode = "Toggle" })
							end
							if aX("HeadrideRange") then
								bk:AddSlider("HeadrideRange", {
									Text = "Headride Acquire Range",
									Description = "Maximum distance to lock onto a target Head",
									Min = 5,
									Max = 40,
									Default = 20,
									Decimals = 0,
									Callback = function(v)
										aE.HeadrideRange = _tn(v) or 20
									end,
								})
							end
							if aX("HeadrideHeight") then
								bk:AddSlider("HeadrideHeight", {
									Text = "Headride Vertical Offset",
									Description = "Stud offset above the target Head",
									Min = 2.0,
									Max = 6.0,
									Default = 3.0,
									Decimals = 1,
									Callback = function(v)
										aE.HeadrideHeight = _tn(v) or 3.0
									end,
								})
							end
						end
						local bk = aD.CombosSub
						if bk and type(bk.AddGroupbox) == "function" then
							if aX("MacroOnHit") then
								local bm = bk:AddGroupbox("Combo Trigger Settings", "settings")
								bm:AddToggle("MacroOnHit", {
									Text = "Start On Hit",
									Description = "Starts the active character 120-0 combo the moment you M1 someone",
									Default = aV("AutoComboOnM1", _F),
									Callback = function(v)
										ba.syncOnHitFlags(v, "MacroOnHit")
									end,
								})
							end
							local bm = {}
							local function bn(bo, bq)
								if not bm[bo] then
									bm[bo] = bk:AddGroupbox(bo, bq or "sword")
								end
								return bm[bo]
							end
							for _, bo in _ip(a6.Catalog) do
								local bq = bo.flag
								if aX(bq) then
									local br = bn(bo.group, bo.icon)
									local bs = br:AddToggle(bq, {
										Text = bo.text,
										Description = bo.desc,
										Default = _F,
										Callback = function(bt)
											aE[bq] = bt
											if bt then
												M2.FSM.activeCharacter = bo.key
												local bu = a6.Registry[bo.key]
												if bu and not ba.isPlaying() then
													local bv, bw = a9.selectBestTarget(16, _T)
													if bv and bw <= 16 then
														ba.playCompiled(bu.steps, bu.key, bq)
													end
												end
											else
												if ba.isPlaying() and M2.MacroLabel == bo.key then
													ba.stop("Toggle Disabled: " .. bq)
												end
											end
										end,
									})
									if bo.keybind then
										bg(bs, { Default = bo.keybind, Mode = "Toggle" })
									else
										bg(bs, { Mode = "Toggle" })
									end
								end
							end
						end
						if aN then
							aZ(
								"Mod02_MacroOnHitInput",
								aN.InputBegan:Connect(function(bm, bn)
									if bn or S.Unloaded or (aC and aC.Unloaded) then
										return
									end
									if bm.UserInputType ~= Enum.UserInputType.MouseButton1 then
										return
									end
									if ba.isPlaying() then
										return
									end
									for _, bo in _ip(a6.Catalog) do
										if aV(bo.flag, _F) then
											local bq, br = a9.selectBestTarget(14, _T)
											if bq and br <= 14 then
												ba.playCharacterCombo(bo.key, bo.flag)
												return
											end
										end
									end
									if aV("MacroOnHit", _F) or aV("AutoComboOnM1", _F) then
										local bo, bq = a9.selectBestTarget(14, _T)
										if bo and bq <= 14 then
											local br = aV("ComboMode", "PTS Ichigo")
											ba.playCharacterCombo(br, nil)
										end
									end
								end)
							)
						end
					end
					do
						local bg = 0
						local bh = 0
						local function bi()
							local bj = aU()
							if (bj - bg) < 0.25 then
								return
							end
							bg = bj
							local bk = M2.FSM
							local bm = M2.Labels.FsmStatus
							if bm and type(bm.SetText) == "function" then
								_pc(
									bm.SetText,
									bm,
									_sf(
										"State: %s | Char: %s | Target: %s (%.1f)",
										_ts(bk.state),
										_ts(bk.activeCharacter),
										_ts(bk.targetName),
										_tn(bk.targetDist) or 0
									)
								)
							end
							local bn = M2.Labels.ComboStatus
							if bn and type(bn.SetText) == "function" then
								_pc(
									bn.SetText,
									bn,
									_sf(
										"Routine: %s | Combos: %d | Macro: %s",
										_ts(bk.lastComboStyle),
										_tn(bk.comboCount) or 0,
										ba.isPlaying() and _ts(M2.MacroLabel) or "Idle"
									)
								)
							end
						end
						local function bj()
							local bk = aU()
							if (bk - bh) < 0.20 then
								return
							end
							bh = bk
							if ba.isPlaying() then
								return
							end
							if aV("MacroOnHit", _F) or aV("AutoComboOnM1", _F) then
								return
							end
							for _, bm in _ip(a6.Catalog) do
								if aV(bm.flag, _F) then
									local bn, bo = a9.selectBestTarget(14, _T)
									if bn and bo <= 14 then
										ba.playCharacterCombo(bm.key, bm.flag)
										return
									end
								end
							end
						end
						local function bk(bm, fn)
							for i, bn in _ip(S.StepHooks) do
								if type(bn) == "table" and bn.name == bm then
									S.StepHooks[i].fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bm, fn = fn })
						end
						bk("ABA_Mod02_AutoPlayFSM", function(dt)
							aJ("AutoPlayFSM", bd.step, dt)
						end)
						bk("ABA_Mod02_TimingEngine", function()
							aJ("TimingEngine", be.step)
						end)
						bk("ABA_Mod02_Headride", function()
							aJ("Headride", be.stepHeadride)
						end)
						bk("ABA_Mod02_ComboToggles", function()
							aJ("ComboToggles", bj)
						end)
						bk("ABA_Mod02_Telemetry", function()
							aJ("Telemetry", bi)
						end)
						local function bm()
							bd.reset("Module Unload")
							be.stopHeadride()
							a_.releaseAllKeys()
							for bn, bo in _pr(M2.Connections) do
								if bo then
									_pc(function()
										bo:Disconnect()
									end)
								end
								M2.Connections[bn] = nil
							end
						end
						_tin(S.UnloadHooks, bm)
						function aI.getTelemetry()
							return {
								state = M2.FSM.state,
								previousState = M2.FSM.previousState,
								detectedCharacter = M2.FSM.detectedCharacter,
								activeCharacter = M2.FSM.activeCharacter,
								targetName = M2.FSM.targetName,
								targetDist = M2.FSM.targetDist,
								comboCount = M2.FSM.comboCount,
								lastComboStyle = M2.FSM.lastComboStyle,
								lastTransitionReason = M2.FSM.lastTransitionReason,
								macroPlaying = ba.isPlaying(),
								macroLabel = M2.MacroLabel,
								headrideActive = M2.Headride.active,
							}
						end
						function aI.resetAll()
							bm()
						end
						aI.Util = a5
						aI.Macros = a6
						aI.Roster = a7
						aI.MoveHUD = a8
						aI.TargetFilter = a9
						aI.InputDriver = a_
						aI.MacroEngine = ba
						aI.ComboRoutines = bc
						aI.AutoPlayFSM = bd
						aI.TimingEngine = be
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					if type(aB) ~= "table" then
						return
					end
					local aC = aB.Library
					local aD = aB.Window
					local aE = aB.Tabs or {}
					local S = aB.S
						or { State = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Connections = {}, TempConnections = {} }
					local aF = aB.State or S.State or {}
					local aG = aB.Runtime or {}
					local aH = aB.Connections or S.Connections or {}
					local aI = aB.Helpers or {}
					local aJ = aB.Combat or {}
					local aK = aB.Defense or {}
					local aL = aB.AutoPlay or {}
					local aM = aB.Players or game:GetService("Players")
					local aN = aB.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aO = aB.RunService or game:GetService("RunService")
					local aP = aB.HttpService or game:GetService("HttpService")
					local aQ = aB.VirtualInputManager or game:GetService("VirtualInputManager")
					local aR = aB.UserInputService or game:GetService("UserInputService")
					local aS = aB.GuiService or game:GetService("GuiService")
					local aT = aB.TweenService
					if not aT then
						_pc(function()
							aT = game:GetService("TweenService")
						end)
					end
					local aU = aB.LocalPlayer or (aM and aM.LocalPlayer)
					local aV = aB.MACRO_KEYCODES or {}
					local aW = aB.COMBO_MACROS or {}
					local aX = aB.TECH_MACROS or {}
					local aY = aB.safeCall
						or function(aZ, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a0 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:ABA:TechExt] " .. _ts(aZ) .. ": " .. _ts(a0))
							end
							return ok, a0
						end
					local aZ = aB.getFlag
						or function(a0, a1)
							if type(aF) == "table" and aF[a0] ~= nil then
								return aF[a0]
							end
							if aC and aC.Flags and aC.Flags[a0] ~= nil then
								return aC.Flags[a0]
							end
							local a2 = aC and aC.Options and aC.Options[a0]
							if type(a2) == "table" and a2.Value ~= nil then
								return a2.Value
							end
							local a3 = aC and aC.Toggles and aC.Toggles[a0]
							if type(a3) == "table" and a3.Value ~= nil then
								return a3.Value
							end
							return a1
						end
					local a0 = aB.clearConnection
						or function(a1)
							local a2 = aH[a1]
							if a2 then
								if
									_tf(a2) == "RBXScriptConnection"
									or (type(a2) == "table" and type(a2.Disconnect) == "function")
								then
									_pc(function()
										a2:Disconnect()
									end)
								end
								aH[a1] = nil
							end
						end
					local a1 = aB.startWorkerLoop
						or function(a2, a3, fn)
							a0(a2)
							aF[a2] = _T
							_tks(function()
								while aF[a2] and not (aC and aC.Unloaded) and not S.Unloaded do
									aY("Loop:" .. _ts(a2), fn)
									_tkw(a3)
								end
							end)
						end
					local a2 = aE.ParryTab or aB.ParryTab
					local a3 = aE.DefenseTab or aB.DefenseTab
					local a4 = aE.TimingSub or aB.TimingSub
					local a5 = aE.CombosSub or aB.CombosSub
					local a6 = aE.TechMacroTab or aB.TechMacroTab
					local a7 = aE.TechsSub or aB.TechsSub
					local a8 = aE.MacroSub or aB.MacroSub
					local a9 = aE.CharModsTab or aB.CharModsTab
					local a_ = aB.TechExt or {}
					aB.TechExt = a_
					a_.Macro = a_.Macro or {}
					a_.Techs = a_.Techs or {}
					a_.Combos = a_.Combos or {}
					a_.Timing = a_.Timing or {}
					a_.CharMods = a_.CharMods or {}
					a_.Dodge = a_.Dodge or {}
					a_.Aim = a_.Aim or {}
					a_.Moves = a_.Moves or {}
					a_.UI = a_.UI or {}
					a_.ComboMacros = aW
					a_.TechMacros = aX
					local ba = {}
					local bc = aG.StatusLabels or {}
					aG.StatusLabels = bc
					do
						local bd = {
							AsunaStrike = _F,
							AsunaBarrageWindow = 0.15,
							M1ResetTech = _F,
							LadderComboTech = _F,
							AirComboExtender = _F,
							DashCancelTech = _F,
							AutoDashCancel = _F,
							FlashstepTimingAssist = _F,
							EvasiveRollOnThreat = _F,
							FaceDodge = _F,
							JumpRepeatCount = 2,
							JumpRepeatDelay = 0.15,
							RepeatParryCount = 2,
							RepeatParryDelay = 0.15,
							Aizen_CompleteSwap = _F,
							Aizen_TruePower = _F,
							Aizen_ReplaceSelf = _F,
							Aizen_Kurohitsugi = _F,
							Aizen_Danku = _F,
							Aizen_Raikoho = _F,
							MacroOnHitBuilder = _F,
							MacroSpeed = 1.0,
							LockOn = _F,
							AimSmoothness = 1.0,
							SilentAimMouseHit = _F,
							AwakeningCameraFix = _F,
							GaaraTsunami = _F,
							Bakugo = _F,
							RasenganSize = _F,
							RasenganOffsetMode = _F,
							GojoBlue = _F,
							RaidenBlade = _F,
							RukiaBankai = _F,
							NanamiChance = 100,
							MikuTiming = _F,
							MikuChance = 100,
							TengenTiming = _F,
							NoJumpPenalty = _F,
							CooldownMonitor = _F,
							StaminaDashAssist = _F,
							GetoCombo = _F,
							GinCombo = _F,
							ShinjiCombo = _F,
							RukiaCombo = _F,
							JonathanCombo = _F,
							JotaroCombo = _F,
							RockLeeCombo = _F,
							YusukeCombo = _F,
							HieiCombo = _F,
							NatsuCombo = _F,
							MisakaCombo = _F,
							RikkaCombo = _F,
							TanjiroCombo = _F,
							RengokuCombo = _F,
							AkazaCombo = _F,
							KiritoCombo = _F,
						}
						for k, v in _pr(bd) do
							if aF[k] == nil then
								aF[k] = v
							end
						end
						aG.TechExt = aG.TechExt
							or {
								LastBarrageOnlyAt = 0,
								LastAsunaLinearAt = 0,
								LastDashCancelAt = 0,
								LastM1ResetAt = 0,
								LastLadderAt = 0,
								LastEvasiveAt = 0,
								LastLockTarget = nil,
								LockOnBound = _F,
								MacroActions = {},
								MacroHeldKeys = {},
								MacroRecHeld = {},
								MacroPlayingThread = nil,
								MacroRecordStart = 0,
								MacroOnHitSync = _F,
								MacroStatusText = "Idle",
								ThrownChildConn = nil,
								CharChildConn = nil,
								CharAddedConn = nil,
								AnimPlayedConn = nil,
								JumpRopeTripCount = 0,
								JumpRopeSpeed = 1.0,
								JumpRopeHooks = {},
								OriginalJumpValues = {},
								OriginalRasenganCFrames = {},
								AwayCache = _sm({}, { __mode = "k" }),
								MoveCache = {},
								LastMoveScanAt = 0,
								ActionKeybinds = {
									Parry = Enum.KeyCode.F,
									Block = Enum.KeyCode.F,
									Roll = Enum.KeyCode.Q,
									Dodge = Enum.KeyCode.Q,
									Dash = Enum.KeyCode.Q,
								},
							}
					end
					local bd = aG.TechExt
					local function be(bg, bh)
						if ba[bg] then
							_pc(function()
								ba[bg]:Disconnect()
							end)
							ba[bg] = nil
						end
						if bh then
							ba[bg] = bh
						end
						return bh
					end
					local function bg(bh)
						if ba[bh] then
							_pc(function()
								ba[bh]:Disconnect()
							end)
							ba[bh] = nil
						end
					end
					local function bh(bi)
						if type(bi) ~= "string" or bi == "" or not aC then
							return _F
						end
						if aC.Options and aC.Options[bi] ~= nil then
							return _F
						end
						if aC.Toggles and aC.Toggles[bi] ~= nil then
							return _F
						end
						return _T
					end
					local function bi(bj, bk, bm)
						if not aC or type(bj) ~= "string" then
							return
						end
						local bn = aC.Options and aC.Options[bj]
						if bn and type(bn.SetValue) == "function" then
							_pc(bn.SetValue, bn, bk, bm)
						end
						local bo = aC.Toggles and aC.Toggles[bj]
						if bo and bo ~= bn and type(bo.SetValue) == "function" then
							_pc(bo.SetValue, bo, bk, bm)
						end
					end
					local function bj(bk, bm, bn, bo)
						if not bk or type(bk.AddToggle) ~= "function" then
							return nil
						end
						if not bh(bm) then
							return nil
						end
						local ok, bq = _pc(bk.AddToggle, bk, bm, bn)
						if ok and bq and bo and aC and type(aC.BindKeybind) == "function" then
							_pc(aC.BindKeybind, aC, bq, bo)
						end
						return ok and bq or nil
					end
					local function bk(bm, bn, bo)
						if not bm or type(bm.AddSlider) ~= "function" then
							return nil
						end
						if not bh(bn) then
							return nil
						end
						local ok, bq = _pc(bm.AddSlider, bm, bn, bo)
						return ok and bq or nil
					end
					local function bm(bn, bo, bq)
						if not bn or type(bn.AddDropdown) ~= "function" then
							return nil
						end
						if not bh(bo) then
							return nil
						end
						local ok, br = _pc(bn.AddDropdown, bn, bo, bq)
						return ok and br or nil
					end
					local function bn(bo, bq, br)
						if not bo or type(bo.AddInput) ~= "function" then
							return nil
						end
						if not bh(bq) then
							return nil
						end
						local ok, bs = _pc(bo.AddInput, bo, bq, br)
						return ok and bs or nil
					end
					local function bo(bq, br)
						if not bq or type(bq.AddButton) ~= "function" then
							return nil
						end
						local ok, bs = _pc(bq.AddButton, bq, br)
						return ok and bs or nil
					end
					local function bq(br, bs, bt)
						if aC and type(aC.Notify) == "function" then
							_pc(
								aC.Notify,
								aC,
								{ Title = _ts(br or "Katalyst"), Description = _ts(bs or ""), Time = _tn(bt) or 2.5 }
							)
						end
					end
					local br = {}
					local bs = {}
					do
						local bt = {
							"W",
							"A",
							"S",
							"D",
							"Q",
							"E",
							"R",
							"F",
							"G",
							"T",
							"Y",
							"Z",
							"X",
							"C",
							"V",
							"B",
							"N",
							"M",
							"H",
							"I",
							"J",
							"K",
							"L",
							"O",
							"P",
							"U",
							"Space",
							"One",
							"Two",
							"Three",
							"Four",
							"Five",
							"Six",
							"Seven",
							"Eight",
							"Nine",
							"Zero",
							"LeftShift",
							"RightShift",
							"LeftControl",
							"RightControl",
							"LeftAlt",
							"RightAlt",
							"Tab",
							"Return",
							"Backspace",
							"CapsLock",
							"Up",
							"Down",
							"Left",
							"Right",
						}
						for _, bu in _ip(bt) do
							local ok, kc = _pc(function()
								return Enum.KeyCode[bu]
							end)
							if ok and _tf(kc) == "EnumItem" then
								br[bu] = kc
								bs[kc] = bu
							end
						end
						for bu, kc in _pr(aV) do
							if _tf(kc) == "EnumItem" then
								br[bu] = kc
								bs[kc] = bu
							end
						end
						a_.Keycodes = br
						a_.KeycodeNames = bs
					end
					local function bt(bu)
						bu = bu or aU
						if not bu then
							return nil
						end
						return bu.Character
					end
					local function bu(bv)
						bv = bv or bt()
						if not bv then
							return nil
						end
						return bv:FindFirstChildOfClass("Humanoid")
					end
					local function bv(bw)
						bw = bw or bt()
						if not bw then
							return nil
						end
						return bw:FindFirstChild("HumanoidRootPart") or bw.PrimaryPart
					end
					local function bw(bx)
						local by = bu(bx)
						if not by then
							return nil
						end
						return by:FindFirstChildOfClass("Animator")
					end
					local function bx(by)
						if _tf(by) ~= "Instance" then
							return nil
						end
						if by:IsA("BasePart") then
							return by
						end
						if by:IsA("Model") then
							return by.PrimaryPart
								or by:FindFirstChild("HumanoidRootPart")
								or by:FindFirstChildWhichIsA("BasePart", _T)
						end
						return by:FindFirstChildWhichIsA("BasePart", _T)
					end
					local function by(bz)
						if _tf(bz) == "Vector3" then
							return bz
						elseif _tf(bz) == "CFrame" then
							return bz.Position
						elseif _tf(bz) == "Instance" then
							if bz:IsA("Player") then
								local ch = bz.Character
								local bA = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
								return bA and bA.Position or nil
							elseif bz:IsA("BasePart") then
								return bz.Position
							elseif bz:IsA("Model") then
								local bA = bz:FindFirstChild("HumanoidRootPart") or bz.PrimaryPart
								if bA then
									return bA.Position
								end
								local ok, bB = _pc(bz.GetPivot, bz)
								return ok and bB.Position or nil
							elseif bz:IsA("Attachment") then
								return bz.WorldPosition
							end
							local bp = bz:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						return nil
					end
					local function bz()
						if aI and type(aI.getInputRemote) == "function" then
							local bA = aI.getInputRemote()
							if bA then
								return bA
							end
						end
						if not aU then
							return nil
						end
						local bp = aU:FindFirstChild("Backpack")
						local bA = bp and bp:FindFirstChild("Input")
						if bA and bA:IsA("RemoteEvent") then
							return bA
						end
						local ch = bt()
						bA = ch and ch:FindFirstChild("Input")
						if bA and bA:IsA("RemoteEvent") then
							return bA
						end
						return nil
					end
					local function bA()
						if not aU then
							return nil
						end
						return aU:FindFirstChild("PlayerGui")
					end
					local function bB()
						local bC = bA()
						if not bC then
							return nil
						end
						local bD = bC:FindFirstChild("HUD")
						if not bD then
							return nil
						end
						local bE = bD:FindFirstChild("CharacterSelect")
						if not bE then
							return nil
						end
						local bF = bE:FindFirstChild("Title1", _T)
						if bF and bF:IsA("TextLabel") and type(bF.Text) == "string" and bF.Text ~= "" then
							local bG = bF.Text:gsub("[%c%p]+", " "):match("^%s*(.-)%s*$")
							return bG ~= "" and bG or bF.Text
						end
						return nil
					end
					local function bC(bD)
						bD = bD or aU
						local bE = {}
						if not bD then
							return bE
						end
						local bp = bD:FindFirstChild("Backpack")
						if not bp then
							return bE
						end
						local bF = 0
						for _, bG in _ip(bp:GetChildren()) do
							if bG:IsA("Configuration") then
								bF += 1
								local bH = bG:FindFirstChild(".Config")
								local bI = nil
								if bH then
									for s = 1, 4 do
										if bH:FindFirstChild("Slot" .. _ts(s)) then
											bI = s
											break
										end
									end
								end
								if not bI then
									bI = bF
								end
								local bJ = bH and bH:FindFirstChild("ChangedName")
								local bK = bG.Name
								if bJ and bJ:IsA("StringValue") and bJ.Value ~= "" then
									bK = bJ.Value
								end
								local bL = bH and (bH:FindFirstChild("Cooldown") or bH:FindFirstChild("CD"))
								local bM = bH and bH:FindFirstChild("OnCooldown")
								bE[bI] = {
									Move = bG,
									Conf = bH,
									Name = bK,
									Slot = bI,
									Cooldown = (bL and bL:IsA("ValueBase")) and _tn(bL.Value) or nil,
									OnCooldown = (bM and bM:IsA("BoolValue")) and bM.Value or _F,
								}
							end
						end
						return bE
					end
					local function bD()
						if aI and type(aI.getLiveModels) == "function" then
							return aI.getLiveModels()
						end
						local bE = workspace:FindFirstChild("Live")
						if bE then
							return bE:GetChildren()
						end
						local bF = {}
						for _, bG in _ip(aM:GetPlayers()) do
							if bG.Character then
								_tin(bF, bG.Character)
							end
						end
						return bF
					end
					local function bE(bF)
						if not bF or not aU or bF == aU then
							return _F
						end
						if aI and type(aI.isTeammate) == "function" then
							return aI.isTeammate(bF)
						end
						if aU.Team and bF.Team then
							return aU.Team == bF.Team
						end
						return _F
					end
					local function bF(bG, bH)
						if aI and type(aI.isEnemyModel) == "function" then
							return aI.isEnemyModel(bG, bH)
						end
						if not bG or not bG.Parent or not bG:IsA("Model") then
							return _F
						end
						if bG == bt() then
							return _F
						end
						local bI = bG:FindFirstChildOfClass("Humanoid")
						local bJ = bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart
						if not bI or not bJ or bI.Health <= 0 then
							return _F
						end
						local bK = aM:GetPlayerFromCharacter(bG)
						if bH then
							if bK and aZ("IgnorePlayers", _F) then
								return _F
							end
							if not bK and aZ("IgnoreMobs", _F) then
								return _F
							end
							local bL = aZ("TargetPlayerName", "-- None --")
							if bL ~= "-- None --" and bL ~= "Everyone" then
								if not bK or bK.Name ~= bL then
									return _F
								end
							end
						end
						if aZ("LockTeamCheck", _T) and bK and bE(bK) then
							return _F
						end
						return _T
					end
					local function bG(bH, bI)
						if aI and type(aI.getNearestEnemy) == "function" then
							local m, d = aI.getNearestEnemy(bH, bI)
							if m then
								return m, d
							end
						end
						local bJ = bv()
						if not bJ then
							return nil, math.huge
						end
						local bK, bL = nil, _tn(bH) or math.huge
						for _, bM in _ip(bD()) do
							if bF(bM, bI) then
								local bN = bM:FindFirstChild("HumanoidRootPart") or bM.PrimaryPart
								if bN then
									local d = (bN.Position - bJ.Position).Magnitude
									if d < bL then
										bL = d
										bK = bM
									end
								end
							end
						end
						return bK, bL
					end
					local function bH(bI)
						local _, bJ = bG(bI, _F)
						return bJ <= (_tn(bI) or 20)
					end
					a_.getCharacterName = bB
					a_.getEquippedMoves = bC
					a_.getNearestEnemy = bG
					a_.hasAnyEnemyWithin = bH
					local function bI(bJ, bK)
						if _tf(bJ) ~= "EnumItem" then
							return
						end
						aY("SendKey", aQ.SendKeyEvent, aQ, bK == _T, bJ, _F, game)
					end
					local function bJ(bK, bL)
						if _tf(bK) ~= "EnumItem" then
							return
						end
						bI(bK, _T)
						_tkw(_tn(bL) or 0.05)
						bI(bK, _F)
					end
					local function bK(bL)
						aY("SendMouse1", aQ.SendMouseButtonEvent, aQ, 0, 0, 0, bL == _T, game, 0)
					end
					local function bL(bM)
						aY("SendMouse2", aQ.SendMouseButtonEvent, aQ, 0, 0, 1, bM == _T, game, 0)
					end
					local function bM(bN)
						local bO = workspace.CurrentCamera
						if bN and _tf(bN) == "Instance" then
							local bp = bx(bN)
							if bp then
								return _cf(bp.Position)
							end
						end
						if aZ("SilentAimMouseHit", _F) then
							local bP = bG(120, _T)
							local bQ = bP and (bP:FindFirstChild("HumanoidRootPart") or bP.PrimaryPart)
							if bQ then
								local bR = bQ.AssemblyLinearVelocity
								return _cf(bQ.Position + bR * 0.06)
							end
						end
						return bO and bO.CFrame or _cf()
					end
					local function bN(bO, bP)
						local bQ = bz()
						local bR = bu()
						if not bQ or not bR then
							return _F
						end
						bP = bP or {}
						local bS = bP.air
						if bS == nil then
							bS = (bR.FloorMaterial == Enum.Material.Air)
						end
						local bT = bP.mousehit or bM(bO)
						local bU = {
							air = bS == _T,
							skeyreal = bP.skeyreal == _T,
							skeydown = (bP.skeydown ~= _F),
							mousehit = bT,
							md = bP.md or _vn(),
						}
						return aY("FireM1", bQ.FireServer, bQ, "M1", bU)
					end
					local function bO(bP, bQ, bR, bS, bT)
						local bU = bz()
						local bV = workspace.CurrentCamera
						local bW = bv()
						local bX = bu()
						if not bU or not bV then
							return _F
						end
						bT = bT or {}
						local bY = (bR == _T)
						local bZ = bS
						if not bZ and not bY and bT.autoTarget ~= _F then
							bZ = bG(bT.maxRange or 65, _T)
						end
						local b0 = bZ and bx(bZ) or nil
						local b1 = bT.mousehit or (b0 and _cf(b0.Position) or bV.CFrame)
						local b2 = bT.air
						if b2 == nil then
							b2 = bX and (bX.FloorMaterial == Enum.Material.Air) or _F
						end
						local b3 = bW and bW.Position or bV.CFrame.Position
						local b4 = {
							air = b2 == _T,
							neutral = bY,
							campos = bT.campos or b3,
							range = _ts(bQ or "2"),
							ToolName = _ts(bP),
							running = bT.running ~= nil and bT.running or not bY,
							camdir = bT.camdir or bV.CFrame.LookVector,
							targ = bZ,
							teamtarg = bT.teamtarg or bZ,
							mousehit = b1,
						}
						return aY("UseMove:" .. _ts(bP), bU.FireServer, bU, "UseMove", b4)
					end
					local function bP(on)
						local bQ = bz()
						if not bQ then
							return _F
						end
						return aY("SpaceState", bQ.FireServer, bQ, on and "SpaceOn" or "SpaceOff")
					end
					local function bQ(bR)
						local bS = bz()
						if not bS or not bt() then
							return _F
						end
						return aY("DodgeRemote", bS.FireServer, bS, "dodge", bR or "Backward")
					end
					local function bR()
						if not aR then
							return "Backward"
						end
						if aR:IsKeyDown(Enum.KeyCode.W) then
							return "Forward"
						elseif aR:IsKeyDown(Enum.KeyCode.S) then
							return "Backward"
						elseif aR:IsKeyDown(Enum.KeyCode.A) then
							return "Left"
						elseif aR:IsKeyDown(Enum.KeyCode.D) then
							return "Right"
						end
						return aZ("RollDirection", "Backward")
					end
					a_.sendKey = bI
					a_.tapKey = bJ
					a_.sendMouse1 = bK
					a_.sendMouse2 = bL
					a_.fireM1 = bN
					a_.fireUseMove = bO
					a_.fireSpaceState = bP
					a_.fireDodgeRemote = bQ
					a_.getMoveDirectionName = bR
					do
						local bS = a_.Dodge
						function bS.setActionKeybind(bT, bU)
							local kc = bU
							if type(kc) == "string" then
								kc = br[kc]
								if not kc then
									_pc(function()
										kc = Enum.KeyCode[bU]
									end)
								end
							end
							if _tf(kc) ~= "EnumItem" then
								return _F
							end
							if bT == "Parry" or bT == "Block" then
								bd.ActionKeybinds.Parry = kc
								bd.ActionKeybinds.Block = kc
								return _T
							elseif bT == "Roll" or bT == "Dodge" or bT == "Dash" then
								bd.ActionKeybinds.Roll = kc
								bd.ActionKeybinds.Dodge = kc
								bd.ActionKeybinds.Dash = kc
								return _T
							end
							return _F
						end
						function bS.getActionKeybind(bT)
							return bd.ActionKeybinds[bT] or Enum.KeyCode.Q
						end
						function bS.roll(bT, bU)
							local bV = bU or aZ("RollDirection", "Backward")
							local bW = {
								Forward = Enum.KeyCode.W,
								Backward = Enum.KeyCode.S,
								Left = Enum.KeyCode.A,
								Right = Enum.KeyCode.D,
							}
							local bX = bW[bV]
							local bY = bd.ActionKeybinds.Roll or Enum.KeyCode.Q
							local bZ = bv()
							if bZ then
								local b0 = {
									Forward = bZ.CFrame.LookVector,
									Backward = -bZ.CFrame.LookVector,
									Left = -bZ.CFrame.RightVector,
									Right = bZ.CFrame.RightVector,
								}
								local v = b0[bV] or -bZ.CFrame.LookVector
								bZ.AssemblyLinearVelocity = _vn(v.X * 58, bZ.AssemblyLinearVelocity.Y, v.Z * 58)
							end
							bQ(bV)
							if bX then
								bI(bX, _T)
								_tkw(0.03)
							end
							bJ(bY, _tn(bT) or 0.05)
							if bX then
								_tkd(0.05, function()
									bI(bX, _F)
								end)
							end
						end
						function bS.jump(bT)
							local bU = _tn(bT) or 0.1
							bP(_T)
							bJ(Enum.KeyCode.Space, bU)
							bP(_F)
						end
						function bS.jumpDash(bT, bU)
							bS.jump(0.1)
							_tkw(0.15)
							bS.roll(bT, bU or bR())
						end
						function bS.repeatParry(bT, bU, bV)
							local n = _mx(1, _mf(_tn(bT) or 2))
							local bW = _tn(bU) or 0.15
							for i = 1, n do
								if aC and aC.Unloaded or S.Unloaded then
									break
								end
								if aJ and type(aJ.triggerParry) == "function" then
									aJ.triggerParry(bV)
								elseif aI and type(aI.fireBlock) == "function" then
									aI.fireBlock(_T)
									_tkd(0.14, function()
										if not aZ("HoldBlock", _F) then
											aI.fireBlock(_F)
										end
									end)
								end
								if i < n then
									_tkw(bW)
								end
							end
						end
						function bS.jumpRepeat(bT, bU, bV, bW, bX)
							_tkd(_tn(bU) or 0, bS.jump, 0.1)
							_tkw(_tn(bV) or 0.15)
							bS.repeatParry(bW or 2, bX or 0.15, bT)
						end
						function bS.dispatchAction(bT, bU, bV)
							bV = bV or {}
							if bT == "RepeatParry" then
								bS.repeatParry(bV.Count or 2, bV.RepeatDelay or 0.15, bV.TargetRoot)
							elseif bT == "RepeatParry2" then
								bS.repeatParry(bV.Count or 2, 0, bV.TargetRoot)
							elseif bT == "JumpRepeat" then
								bS.jumpRepeat(
									bV.TargetRoot,
									bV.JumpTime or 0,
									bV.RepeatTime or 0.15,
									bV.Count or 2,
									bV.RepeatDelay or 0.15
								)
							elseif bT == "Roll" then
								bS.roll(bU, bV.Direction or bR())
							elseif bT == "JumpDash" then
								bS.jumpDash(bU, bV.Direction or bR())
							else
								if aJ and type(aJ.triggerParry) == "function" then
									aJ.triggerParry(bV.TargetRoot)
								end
							end
						end
						function bS.performDashCancel(bT)
							local bU = os.clock()
							if bU - bd.LastDashCancelAt < 0.22 then
								return _F
							end
							local bV = bv()
							local bW = bt()
							if not bV or not bW then
								return _F
							end
							bd.LastDashCancelAt = bU
							local bX = bT or bR()
							local bY = bG(20, _T)
							local bZ = bY and (bY:FindFirstChild("HumanoidRootPart") or bY.PrimaryPart)
							if bZ and bX == "Forward" then
								local b0 = (bZ.Position - bV.Position)
								local b1 = _vn(b0.X, 0, b0.Z)
								if b1.Magnitude > 0.5 then
									bV.CFrame = _CF.lookAt(bV.Position, bV.Position + b1.Unit)
								end
							end
							bS.roll(0.05, bX)
							return _T
						end
						function bS.stepEvasiveAndFlashstep()
							local bT = os.clock()
							if bT - bd.LastEvasiveAt < 0.30 then
								return
							end
							local bU = bt()
							local bV = bv(bU)
							if not bU or not bV then
								return
							end
							if aZ("BakugoDashSpam", _F) and bU:FindFirstChild("ExplodDodge") then
								_tks(function()
									bJ(Enum.KeyCode.W, 0.04)
								end)
							end
							if aZ("NatsuDashSpam", _F) and bU:FindFirstChild("NatsuTP") then
								_tks(function()
									bJ(Enum.KeyCode.W, 0.04)
								end)
							end
							local bW = aZ("FlashstepTimingAssist", _F) or aZ("FlashstepDodge", _F)
							local bX = aZ("EvasiveRollOnThreat", _F)
							if not bW and not bX then
								return
							end
							local bY, bZ = bG(18, _T)
							if not bY or bZ > 18 then
								return
							end
							local b0 = bY:FindFirstChildOfClass("Humanoid")
							local b1 = bY:FindFirstChild("HumanoidRootPart") or bY.PrimaryPart
							if not b0 or not b1 then
								return
							end
							if aZ("FaceDodge", _F) then
								local b2 = bV.Position - b1.Position
								if b2.Magnitude > 0.01 and b1.CFrame.LookVector:Dot(b2.Unit) < 0.25 then
									return
								end
							end
							local b2 = bY:FindFirstChild("UsingSkill") ~= nil
							local b3 = _F
							if not b2 then
								for _, tr in _ip(b0:GetPlayingAnimationTracks()) do
									if
										tr.Priority == Enum.AnimationPriority.Action
										or tr.Priority == Enum.AnimationPriority.Action2
									then
										b2 = _T
										if tr.TimePosition >= 0.04 and tr.TimePosition <= 0.28 then
											b3 = _T
										end
										break
									end
								end
							else
								b3 = _T
							end
							if b2 and b3 then
								bd.LastEvasiveAt = bT
								if bW then
									local b4 = (math.random(0, 1) == 0 and 1 or -1) * 12
									bV.CFrame = bV.CFrame * _cf(b4, 0, -4)
									bQ("Left")
								elseif bX then
									_tks(bS.roll, 0.05, aZ("RollDirection", "Backward"))
								end
							end
						end
					end
					do
						local bS = a_.Techs
						function bS.onCharacterChildAdded(bT)
							if not bT then
								return
							end
							if bT.Name == "BarrageOnly" and bT:IsA("Folder") then
								bd.LastBarrageOnlyAt = os.clock()
								return
							end
							if aZ("AsunaStrike", _F) or aZ("AsunaStrikeExtender", _F) then
								local bU = bT.Name:lower()
								if
									bU:match("linear")
									or (
										bT.Name == "UsingSkill"
										and bT:IsA("ValueBase")
										and _ts(bT.Value):lower():match("linear")
									)
								then
									bd.LastAsunaLinearAt = os.clock()
									if aR and aR:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
										local bV = bv()
										if bV then
											bV.AssemblyLinearVelocity = _V3.zero
										end
									end
								end
							end
						end
						function bS.stepAsunaStrikeExtender()
							if not (aZ("AsunaStrike", _F) or aZ("AsunaStrikeExtender", _F)) then
								return
							end
							local bT = bt()
							if not bT then
								return
							end
							if bT:FindFirstChild("BarrageOnly") then
								return
							end
							local bU = aR and aR:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
							local bV = (os.clock() - bd.LastBarrageOnlyAt <= 0.15)
								or (os.clock() - bd.LastAsunaLinearAt <= 0.45)
							if not bU and not bV then
								return
							end
							local bW = bv(bT)
							if not bW then
								return
							end
							local bX = {}
							for _, bY in _ip(bW:GetChildren()) do
								if bY:IsA("BodyVelocity") then
									_tin(bX, bY)
								end
							end
							if #bX == 1 then
								_pc(function()
									bX[1]:Destroy()
								end)
							elseif bU and (os.clock() - bd.LastAsunaLinearAt <= 0.35) then
								bW.AssemblyLinearVelocity = _V3.zero
							end
						end
						function bS.hookJumpRopeTrack(bT)
							if not bT or bd.JumpRopeHooks[bT] then
								return
							end
							bd.JumpRopeHooks[bT] = _T
							local bU = bT.KeyframeReached:Connect(function(bV)
								if not aZ("AutoJumpRope", _F) then
									return
								end
								if bV ~= "Trip" then
									return
								end
								bd.JumpRopeTripCount += 1
								aG.TripCount = bd.JumpRopeTripCount
								local bW = aI.findRemote and aI.findRemote("JumpRoper")
									or aN:FindFirstChild("JumpRoper", _T)
								if bW and bW:IsA("RemoteEvent") then
									aY("JumpRoper", bW.FireServer, bW, bd.JumpRopeTripCount)
								end
								bd.JumpRopeSpeed = _mn((bd.JumpRopeSpeed or 1.0) + 0.2, 2.0)
								_pc(bT.AdjustSpeed, bT, bd.JumpRopeSpeed)
							end)
							be("JumpRopeTrack_" .. _ts(bT), bU)
						end
						function bS.bindCharacterListeners(bT)
							bg("CharChildAdded")
							bg("AnimPlayed")
							if not bT then
								return
							end
							bd.JumpRopeTripCount = 0
							bd.JumpRopeSpeed = 1.0
							table.clear(bd.JumpRopeHooks)
							be(
								"CharChildAdded",
								bT.ChildAdded:Connect(function(bU)
									bS.onCharacterChildAdded(bU)
								end)
							)
							local bU = bu(bT)
							local bV = bU and bU:FindFirstChildOfClass("Animator") or bU
							if bV and bV.AnimationPlayed then
								be(
									"AnimPlayed",
									bV.AnimationPlayed:Connect(function(bW)
										if aZ("AutoJumpRope", _F) and bT:FindFirstChild("TheRope") then
											bS.hookJumpRopeTrack(bW)
										end
									end)
								)
							end
						end
						function bS.stepRaidenAutoChop()
							if not (aZ("RaidenAutoChop", _F) or aZ("RaidenBlade", _F)) then
								return
							end
							local bT = bt()
							local bU = bT and bT:FindFirstChild("BladeRemote")
							if bU and bU:IsA("RemoteEvent") then
								local bV = { "Right", "Left", "Pu", "Down" }
								aY("BladeRemote", bU.FireServer, bU, bV[math.random(1, 4)])
							end
						end
						local bT = _F
						function bS.runAdvancedM1Combo()
							if bT then
								return
							end
							local bU = aZ("InfiniteCombo", _F)
							local bV = aZ("LadderComboTech", _F)
							local bW = aZ("M1ResetTech", _F)
							local bX = aZ("AirComboExtender", _F)
							if not bU and not bV and not bW and not bX then
								return
							end
							local bY, bZ = bG(13, _T)
							if not bY or bZ > 13 then
								return
							end
							local b0 = bY:FindFirstChild("HumanoidRootPart") or bY.PrimaryPart
							local b1 = bv()
							if not b0 or not b1 then
								return
							end
							bT = _T
							_tks(function()
								local b2 = aZ("M1ComboMode", "5 M1")
								local b3, b4 = _pc(function()
									if bV or b2 == "Ladder" then
										for _ = 1, 3 do
											if
												not (aZ("LadderComboTech", _F) or aZ("InfiniteCombo", _F)) or S.Unloaded
											then
												return
											end
											bN(b0, { air = _F })
											_tkw(0.17)
										end
										bP(_T)
										bJ(Enum.KeyCode.Space, 0.08)
										_tkw(0.06)
										a_.Dodge.performDashCancel("Forward")
										_tkw(0.08)
										for _ = 1, 2 do
											if
												not (aZ("LadderComboTech", _F) or aZ("InfiniteCombo", _F)) or S.Unloaded
											then
												return
											end
											bN(b0, { air = _T })
											_tkw(0.16)
										end
										bP(_F)
									elseif b2 == "4 M1 + Uppercut" then
										for _ = 1, 4 do
											if not aZ("InfiniteCombo", _F) or S.Unloaded then
												return
											end
											bN(b0, { air = _F })
											_tkw(0.17)
										end
										bP(_T)
										bI(Enum.KeyCode.Space, _T)
										_tkw(0.05)
										bN(b0, { air = _T })
										_tkw(0.06)
										bI(Enum.KeyCode.Space, _F)
										bP(_F)
										if bX then
											_tkw(0.12)
											b1.CFrame = b0.CFrame * _cf(0, 0, 3)
											bN(b0, { air = _T })
										end
									elseif b2 == "3 M1 + Slam" then
										for _ = 1, 3 do
											if not aZ("InfiniteCombo", _F) or S.Unloaded then
												return
											end
											bN(b0, { air = _F })
											_tkw(0.17)
										end
										bP(_T)
										bJ(Enum.KeyCode.Space, 0.08)
										_tkw(0.08)
										local b5 = _cf(b0.Position - _vn(0, 6, 0))
										bN(b0, { air = _T, mousehit = b5 })
										bP(_F)
									elseif b2 == "3 M1 + Kick" then
										for _ = 1, 3 do
											if not aZ("InfiniteCombo", _F) or S.Unloaded then
												return
											end
											bN(b0, { air = _F, skeyreal = _T, skeydown = _T })
											_tkw(0.17)
										end
										if bW or aZ("DashCancelTech", _F) then
											a_.Dodge.performDashCancel("Forward")
										end
									else
										local b5 = bW and 4 or 5
										for _ = 1, b5 do
											if not (aZ("InfiniteCombo", _F) or aZ("M1ResetTech", _F)) or S.Unloaded then
												return
											end
											bN(b0)
											_tkw(0.175)
										end
										if bW or aZ("DashCancelTech", _F) then
											_tkw(0.04)
											a_.Dodge.performDashCancel("Forward")
										end
									end
									if bX and not bV then
										local b5 = bu()
										if b5 and b5.FloorMaterial == Enum.Material.Air then
											b1.AssemblyLinearVelocity =
												_vn(b1.AssemblyLinearVelocity.X, 12, b1.AssemblyLinearVelocity.Z)
											bN(b0, { air = _T })
										end
									end
								end)
								if not b3 then
									warn("[KatalystHub:ABA:TechExt] M1Combo: " .. _ts(b4))
								end
								_tkw(0.10)
								bT = _F
							end)
						end
						function bS.stepRapidFire()
							if not aZ("RapidFireTech", _F) then
								return
							end
							local bU = bG(30, _T)
							if bU then
								local bV = bU:FindFirstChild("HumanoidRootPart") or bU.PrimaryPart
								if bV then
									bN(bV)
								end
							end
						end
						if a7 then
							local bU = a7:AddGroupbox("Advanced Combat Techs", "flame")
							bj(bU, "AsunaStrike", {
								Text = "Asuna Strike Extender",
								Description = "Must hold M2 for the tech to work (Prevents knockback of Asuna Linear Strike)",
								Default = _F,
								Callback = function(v)
									aF.AsunaStrike = v
									aF.AsunaStrikeExtender = v
									if aC and aC.Options and aC.Options.AsunaStrikeExtender then
										bi("AsunaStrikeExtender", v, _T)
									end
								end,
							})
							bj(bU, "M1ResetTech", {
								Text = "M1 Reset + Dash Cancel",
								Description = "Chains 4 M1s into directional dash-cancel to reset M1 stun",
								Default = _F,
								Callback = function(v)
									aF.M1ResetTech = v
								end,
							}, { Mode = "Toggle" })
							bj(bU, "LadderComboTech", {
								Text = "Ladder / Air Reset Tech",
								Description = "Executes 3 M1 -> Jump -> Dash Cancel -> Air M1 ladder sequence",
								Default = _F,
								Callback = function(v)
									aF.LadderComboTech = v
								end,
							}, { Mode = "Toggle" })
							bj(bU, "AirComboExtender", {
								Text = "Air Combo Extender",
								Description = "Stabilizes vertical velocity and tracks airborne targets during M1s",
								Default = _F,
								Callback = function(v)
									aF.AirComboExtender = v
								end,
							})
							bj(bU, "DashCancelTech", {
								Text = "Dash Cancel On Combo",
								Description = "Automatically dash-cancels endlag at the end of M1 strings",
								Default = _F,
								Callback = function(v)
									aF.DashCancelTech = v
								end,
							})
							bj(bU, "FlashstepTimingAssist", {
								Text = "Flashstep / Evasive Timing",
								Description = "Times directional flashstep or roll during enemy attack startup frames",
								Default = _F,
								Callback = function(v)
									aF.FlashstepTimingAssist = v
								end,
							}, { Mode = "Toggle" })
							bj(bU, "EvasiveRollOnThreat", {
								Text = "Auto Evasive Roll",
								Description = "Automatically rolls out of nearby enemy skill startups",
								Default = _F,
								Callback = function(v)
									aF.EvasiveRollOnThreat = v
								end,
							})
							bj(bU, "FaceDodge", {
								Text = "Require Facing for Evasive",
								Description = "Only triggers flashstep/evasive when enemy is facing you",
								Default = _F,
								Callback = function(v)
									aF.FaceDodge = v
								end,
							})
							bo(bU, {
								Text = "Trigger Dash Cancel",
								Description = "Performs one directional dash cancel immediately",
								Callback = function()
									a_.Dodge.performDashCancel(bR())
								end,
							})
						end
					end
					do
						local bS = a_.Techs
						local bT = {
							{ name = "Complete Swap", tool = "Kyoka Suigetsu", move = "Complete Swap", target = _T, range = "2" },
							{ name = "True Power", tool = "Kyoka Suigetsu", move = "True Power", target = _T, range = "2" },
							{ name = "Replace Self", tool = "Kyoka Suigetsu", move = "Replace Self", target = _F, range = "2" },
							{ name = "Kurohitsugi", tool = "Kido", move = "Kurohitsugi", target = _T, range = "3" },
							{ name = "Danku", tool = "Kido", move = "Danku", target = _F, range = "3" },
							{ name = "Raikoho", tool = "Kido", move = "Raikoho", target = _F, range = "3" },
						}
						a_.AizenTechDefs = bT
						function bS.executeAizenMove(bU)
							if type(bU) ~= "table" then
								return _F
							end
							local bV = nil
							if bU.target then
								bV = bG(80, _T)
							end
							local ok = bO(bU.move, bU.range or "2", not bU.target, bV)
							if not ok and bU.tool then
								ok = bO(bU.tool, bU.range or "2", not bU.target, bV)
							end
							return ok
						end
						function bS.runKiri1()
							local bU = bz()
							local bV = bG(45, _T)
							if bU then
								bO("Rapid Fire", "2", _F, bV)
								_tkw(0.14)
								for _ = 1, 3 do
									if S.Unloaded or not aZ("Kiri1Tech", _F) then
										break
									end
									bN(bV)
									_tkw(0.11)
								end
							elseif aX.AizenRapidFireTripleM1 and aI.runMacroJson then
								aI.runMacroJson(aX.AizenRapidFireTripleM1, "Kiri1Tech")
							end
						end
						function bS.runKiri2()
							local bU = bz()
							local bV = bG(45, _T)
							if bU then
								bN(bV, { air = _F, skeyreal = _F, skeydown = _T, md = _V3.zero })
								_tkw(0.1)
								bO("Triple Accel", "4", _F, bV)
								_tkw(0.025)
								bO("Combat Knife", "3", _F, bV)
							elseif aX.Kiri2Tech and aI.runMacroJson then
								aI.runMacroJson(aX.Kiri2Tech, "Kiri2Tech")
							end
						end
						function bS.runKiri3()
							local bU = bz()
							local bV = bG(60, _T)
							if bU then
								bO("Triple Accel", "4", _F, bV)
								_tkw(0.025)
								bO("Contender", "1", _T, nil)
							elseif aX.Kiri3Tech and aI.runMacroJson then
								aI.runMacroJson(aX.Kiri3Tech, "Kiri3Tech")
							end
						end
						function bS.runKiri4()
							local bU = bz()
							local bV = bG(60, _T)
							if bU then
								bO("Triple Accel", "4", _F, bV)
								_tkw(0.025)
								bO("Rapid Fire", "2", _F, bV)
							elseif aX.Kiri4Tech and aI.runMacroJson then
								aI.runMacroJson(aX.Kiri4Tech, "Kiri4Tech")
							end
						end
						if a7 then
							local bU = a7:AddGroupbox("Aizen Techs", "zap")
							for _, bV in _ip(bT) do
								local bW = "Aizen_" .. bV.name:gsub(" ", "")
								bj(bU, bW, {
									Text = bV.name,
									Description = "Auto uses Aizen's " .. bV.name,
									Default = _F,
									Callback = function(bX)
										aF[bW] = bX
										if bX then
											_tks(function()
												bS.executeAizenMove(bV)
												_tkw(0.2)
												aF[bW] = _F
												bi(bW, _F, _T)
											end)
										end
									end,
								}, { Mode = "Toggle" })
							end
							local bV = a7:AddGroupbox("Kiritsugu Remote Techs", "crosshair")
							bo(bV, {
								Text = "Kiri1: Rapid Fire + 3 M1",
								Description = "Executes UseMove Rapid Fire into triple M1",
								Callback = function()
									aF.Kiri1Tech = _T
									_tks(function()
										bS.runKiri1()
										aF.Kiri1Tech = _F
									end)
								end,
							})
							bo(bV, {
								Text = "Kiri2: M1 + Triple Accel + Knife",
								Description = "Executes M1 -> Triple Accel -> Combat Knife via Input remote",
								Callback = function()
									aF.Kiri2Tech = _T
									_tks(function()
										bS.runKiri2()
										aF.Kiri2Tech = _F
									end)
								end,
							})
							bo(bV, {
								Text = "Kiri3: Triple Accel + Contender",
								Description = "Executes Triple Accel -> Contender via Input remote",
								Callback = function()
									aF.Kiri3Tech = _T
									_tks(function()
										bS.runKiri3()
										aF.Kiri3Tech = _F
									end)
								end,
							})
							bo(bV, {
								Text = "Kiri4: Triple Accel + Rapid Fire",
								Description = "Executes Triple Accel -> Rapid Fire via Input remote",
								Callback = function()
									aF.Kiri4Tech = _T
									_tks(function()
										bS.runKiri4()
										aF.Kiri4Tech = _F
									end)
								end,
							})
						end
					end
					do
						local bS = a_.Macro
						local bT = "KatalystHub/Macros"
						local bU =
							'["=0.7241","m1+","=0.9425","Space+","=0.3994","m1-","=0.0120","Space-","=0.3589","m1+","=0.1002","m1-","=0.0616","m1+","=0.1045","m1-","=0.0797","W+","=0.4443","W-","=0.2346","Two+","=0.0950","Two-","=0.2752","W+","=0.1128","W-","=0.6708","W+","=0.0499","m1+","=0.5461","W-","=0.3584","Space+","=0.5784","Space-","=0.0167","m1-","=0.1000","W+","=0.2471","m1+","=0.1203","m1-","=0.0496","m1+","=0.1118","m1-","=0.5915","One+","=0.1133","One-","=0.1329","W-","=1.3305","m1+","=0.7940","Space+","=0.6796","Space-","=0.0453","m1-","=0.2047","m1+","=0.1291","m1-","=0.0083","W+","=0.0380","m1+","=0.1245","m1-","=0.4116","W-","=0.0424","W+","=0.1291","Four+","=0.0999","Four-","=0.0956","W-","=0.6007","W+","=0.4284","Three+","=0.0955","Three-","=0.6926","W-"]'
						local bV =
							'["=0.9533","m1+","=1.2144","Dash+","=0.0532","m1-","=0.0550","Dash-","=0.5496","Space+","=0.3461","m1+","=0.0287","W+","=0.3961","W-","=0.2788","m1-","=0.1410","Space-","=0.2648","Two+","=0.1858","Two-","=0.2886","W+","=0.2509","Q+","=0.0538","m1+","=0.0054","Space+","=0.0705","Q-","=0.3855","W-","=0.0711","Space-","=0.0230","m1-","=0.3421","One+","=0.0911","One-","=0.3401","m1+","=0.0998","m1-"]'
						aW["Denji"] = bU
						aX.ExtraDashCombo = bV
						function bS.ensureFolder()
							if type(isfolder) == "function" and type(makefolder) == "function" then
								for _, bW in _ip({ "KatalystHub", "KatalystHub/ABA", bT }) do
									if not isfolder(bW) then
										_pc(makefolder, bW)
									end
								end
							end
						end
						function bS.listFiles()
							bS.ensureFolder()
							local bW = {}
							local bX = {}
							if type(isfolder) == "function" and isfolder(bT) and type(listfiles) == "function" then
								local ok, bY = _pc(listfiles, bT)
								if ok and type(bY) == "table" then
									for _, bZ in _ip(bY) do
										local s = _ts(bZ)
										local b0 = s:match("([^/\\]+)%.txt$") or s:match("([^/\\]+)%.json$")
										if b0 and not bX[b0] then
											bX[b0] = _T
											_tin(bW, b0)
										end
									end
								end
							end
							table.sort(bW)
							if #bW == 0 then
								_tin(bW, "Macro_1")
							end
							return bW
						end
						function bS.readFile(bW)
							if type(bW) ~= "string" or bW == "" or type(readfile) ~= "function" then
								return nil
							end
							for _, bX in _ip({ ".txt", ".json" }) do
								local bY = bT .. "/" .. bW .. bX
								local bZ = type(isfile) ~= "function" or isfile(bY)
								if bZ then
									local ok, b0 = _pc(readfile, bY)
									if ok and type(b0) == "string" and #b0 > 0 then
										return b0, bY
									end
								end
							end
							return nil
						end
						function bS.saveFile(bW, bX)
							bS.ensureFolder()
							local bY = (type(bW) == "string" and #bW > 0) and bW:gsub('[\\/:*?"<>|]', "_") or "Macro_1"
							local bZ = bX
							if type(bZ) ~= "string" or #bZ == 0 then
								if #bd.MacroActions > 0 then
									bZ = aP:JSONEncode(bd.MacroActions)
								else
									bZ = aF.MacroData or "[]"
								end
							end
							if type(writefile) == "function" then
								local ok = _pc(writefile, bT .. "/" .. bY .. ".txt", bZ)
								if ok then
									aF.MacroName = bY
									aF.MacroData = bZ
									if
										aC
										and aC.Options
										and aC.Options.MacroFiles
										and aC.Options.MacroFiles.SetValues
									then
										_pc(aC.Options.MacroFiles.SetValues, aC.Options.MacroFiles, bS.listFiles())
									end
									return _T, bY
								end
							end
							return _F, bY
						end
						function bS.deleteFile(bW)
							local bX = (type(bW) == "string" and #bW > 0) and bW or aF.SelectedMacroFile
							if type(bX) ~= "string" or bX == "" then
								return _F
							end
							local bY = _F
							if type(delfile) == "function" then
								for _, bZ in _ip({ ".txt", ".json" }) do
									local b0 = bT .. "/" .. bX .. bZ
									if type(isfile) ~= "function" or isfile(b0) then
										local ok = _pc(delfile, b0)
										if ok then
											bY = _T
										end
									end
								end
							end
							if aC and aC.Options and aC.Options.MacroFiles and aC.Options.MacroFiles.SetValues then
								_pc(aC.Options.MacroFiles.SetValues, aC.Options.MacroFiles, bS.listFiles())
							end
							return bY
						end
						local function bW(bX)
							bd.MacroStatusText = bX
							if bc.MacroStatus and type(bc.MacroStatus.SetText) == "function" then
								_pc(bc.MacroStatus.SetText, bc.MacroStatus, bX)
							end
						end
						local function bX(bY, bZ)
							local b0 = os.clock()
							local dt = _mx(0, b0 - bd.MacroRecordStart)
							bd.MacroRecordStart = b0
							if bZ == "+" then
								bd.MacroRecHeld[bY] = _T
							else
								bd.MacroRecHeld[bY] = nil
							end
							_tin(bd.MacroActions, _sf("=%.4f", dt))
							_tin(bd.MacroActions, bY .. bZ)
							_tin(aG.MacroRecording, _sf("=%.4f", dt))
							_tin(aG.MacroRecording, bY .. bZ)
							bW(_sf("Recording: %d steps", _mf(#bd.MacroActions / 2)))
						end
						local function bY(kc)
							if kc == Enum.KeyCode.Unknown then
								return _T
							end
							if aC and aC.ToggleKey and kc == aC.ToggleKey then
								return _T
							end
							if kc == Enum.KeyCode.RightControl then
								return _T
							end
							return _F
						end
						function bS.startRecording()
							bS.ensureFolder()
							bg("MacroRecBegan")
							bg("MacroRecEnded")
							a0("MacroRecBegan")
							a0("MacroRecEnded")
							table.clear(bd.MacroActions)
							table.clear(bd.MacroRecHeld)
							table.clear(aG.MacroRecording)
							bd.MacroRecordStart = os.clock()
							aF.MacroRecord = _T
							local bZ = bB()
							if bZ and type(isfile) == "function" then
								local b0 = 1
								while isfile(bT .. "/" .. bZ .. "_" .. _ts(b0) .. ".txt") do
									b0 += 1
								end
								local b1 = bZ .. "_" .. _ts(b0)
								aF.MacroName = b1
								bi("MacroName", b1, _T)
							end
							be(
								"MacroRecBegan",
								aR.InputBegan:Connect(function(b0, b1)
									if not aF.MacroRecord or b1 then
										return
									end
									if bY(b0.KeyCode) then
										return
									end
									if b0.UserInputType == Enum.UserInputType.MouseButton1 then
										if not bd.MacroRecHeld.m1 then
											bX("m1", "+")
										end
									elseif b0.UserInputType == Enum.UserInputType.MouseButton2 then
										if not bd.MacroRecHeld.m2 then
											bX("m2", "+")
										end
									elseif b0.UserInputType == Enum.UserInputType.Keyboard then
										local b2 = b0.KeyCode.Name
										if not bd.MacroRecHeld[b2] then
											bX(b2, "+")
										end
									end
								end)
							)
							be(
								"MacroRecEnded",
								aR.InputEnded:Connect(function(b0)
									if not aF.MacroRecord then
										return
									end
									if bY(b0.KeyCode) then
										return
									end
									if b0.UserInputType == Enum.UserInputType.MouseButton1 then
										if bd.MacroRecHeld.m1 then
											bX("m1", "-")
										end
									elseif b0.UserInputType == Enum.UserInputType.MouseButton2 then
										if bd.MacroRecHeld.m2 then
											bX("m2", "-")
										end
									elseif b0.UserInputType == Enum.UserInputType.Keyboard then
										local b1 = b0.KeyCode.Name
										if bd.MacroRecHeld[b1] then
											bX(b1, "-")
										end
									end
								end)
							)
							bW("Recording...")
						end
						function bS.stopRecording(bZ)
							aF.MacroRecord = _F
							bg("MacroRecBegan")
							bg("MacroRecEnded")
							a0("MacroRecBegan")
							a0("MacroRecEnded")
							for b0 in _pr(bd.MacroRecHeld) do
								bX(b0, "-")
							end
							table.clear(bd.MacroRecHeld)
							local b0 = aP:JSONEncode(bd.MacroActions)
							aF.MacroData = b0
							bi("MacroData", b0, _T)
							if bZ ~= _F and #bd.MacroActions > 0 then
								bS.saveFile(aF.MacroName, b0)
							end
							bW(_sf("Saved %d steps", _mf(#bd.MacroActions / 2)))
							return b0
						end
						function bS.releaseAllPlaybackInputs()
							if bd.MacroHeldKeys.m1 then
								bK(_F)
							end
							if bd.MacroHeldKeys.m2 then
								bL(_F)
							end
							for kc in _pr(bd.MacroHeldKeys) do
								if _tf(kc) == "EnumItem" then
									bI(kc, _F)
								end
							end
							table.clear(bd.MacroHeldKeys)
						end
						function bS.stopPlayback()
							aG.MacroPlaying = _F
							aF.MacroPlay = _F
							bS.releaseAllPlaybackInputs()
							bW("Stopped")
						end
						function bS.parseSteps(bZ)
							if type(bZ) == "table" then
								return bZ
							end
							if type(bZ) ~= "string" or #bZ == 0 then
								return nil
							end
							local ok, b0 = _pc(aP.JSONDecode, aP, bZ)
							if ok and type(b0) == "table" then
								return b0
							end
							return nil
						end
						local function bZ(b0)
							if br[b0] then
								return br[b0]
							end
							local kc = nil
							_pc(function()
								kc = Enum.KeyCode[b0]
							end)
							if _tf(kc) == "EnumItem" then
								br[b0] = kc
								return kc
							end
							return nil
						end
						function bS.playJson(b0, b1, b2)
							local b3 = bS.parseSteps(b0)
							if not b3 or #b3 == 0 then
								return _F
							end
							if aG.MacroPlaying then
								return _F
							end
							aG.MacroPlaying = _T
							local b4 = _mc(_tn(b2) or _tn(aZ("MacroSpeed", 1.0)) or 1.0, 0.2, 5.0)
							table.clear(bd.MacroHeldKeys)
							bW(_sf("Playing (%d tokens @ %.2fx)", #b3, b4))
							for _, b5 in _ip(b3) do
								if (aC and aC.Unloaded) or S.Unloaded or not aG.MacroPlaying then
									break
								end
								if b1 and not aZ(b1, _F) then
									break
								end
								if type(b5) == "string" and #b5 > 0 then
									local b6 = b5:sub(1, 1)
									if b6 == "=" then
										local b7 = _tn(b5:sub(2)) or 0
										local b8 = _mn(b7 / b4, 5)
										if b8 > 0.002 then
											local b9 = os.clock()
											while os.clock() - b9 < b8 do
												if (aC and aC.Unloaded) or S.Unloaded or not aG.MacroPlaying then
													break
												end
												if b1 and not aZ(b1, _F) then
													break
												end
												_tkw(_mn(0.02, b8 - (os.clock() - b9)))
											end
										end
									elseif b5 == "m1+" then
										bd.MacroHeldKeys.m1 = _T
										bK(_T)
									elseif b5 == "m1-" then
										bd.MacroHeldKeys.m1 = nil
										bK(_F)
									elseif b5 == "m2+" then
										bd.MacroHeldKeys.m2 = _T
										bL(_T)
									elseif b5 == "m2-" then
										bd.MacroHeldKeys.m2 = nil
										bL(_F)
									else
										local b7 = b5:sub(-1)
										local b8 = b5:sub(1, -2)
										local kc = bZ(b8)
										if kc then
											if b7 == "+" then
												bd.MacroHeldKeys[kc] = _T
												bI(kc, _T)
											elseif b7 == "-" then
												bd.MacroHeldKeys[kc] = nil
												bI(kc, _F)
											end
										end
									end
								end
							end
							bS.releaseAllPlaybackInputs()
							aG.MacroPlaying = _F
							bW("Idle")
							return _T
						end
						aI.runMacroJson = function(b0, b1)
							return bS.playJson(b0, b1, aZ("MacroSpeed", 1.0))
						end
						function bS.setOnHitEnabled(b0, b1)
							local b2 = (b0 == _T)
							aF.MacroOnHit = b2
							aF.MacroOnHitBuilder = b2
							if not bd.MacroOnHitSync then
								bd.MacroOnHitSync = _T
								if b1 ~= "MacroOnHit" then
									bi("MacroOnHit", b2, _T)
								end
								if b1 ~= "MacroOnHitBuilder" then
									bi("MacroOnHitBuilder", b2, _T)
								end
								bd.MacroOnHitSync = _F
							end
							bg("MacroOnHitListener")
							a0("MacroOnHit")
							if b2 then
								be(
									"MacroOnHitListener",
									aR.InputBegan:Connect(function(b3, b4)
										if b4 or aG.MacroPlaying or aF.MacroRecord then
											return
										end
										if not (aF.MacroOnHit or aF.MacroOnHitBuilder) then
											return
										end
										if b3.UserInputType == Enum.UserInputType.MouseButton1 then
											local b5, b6 = bG(12, _T)
											if b5 and b6 <= 12 then
												local b7 = (#bd.MacroActions > 0) and aP:JSONEncode(bd.MacroActions)
													or aF.MacroData
												_tks(bS.playJson, b7, "MacroOnHit")
											end
										end
									end)
								)
							end
						end
						if a8 then
							local b0 = a8:AddGroupbox("Macro File & Playback Controls", "folder-check")
							bj(b0, "MacroOnHitBuilder", {
								Text = "Start On Hit",
								Description = "Your macro starts the moment you M1 someone",
								Default = _F,
								Callback = function(v)
									bS.setOnHitEnabled(v, "MacroOnHitBuilder")
								end,
							})
							bk(b0, "MacroSpeed", {
								Text = "Playback Speed",
								Description = "Scales macro delay timings (1.00x = recorded speed)",
								Default = 1.0,
								Min = 0.25,
								Max = 3.0,
								Decimals = 2,
								Suffix = "x",
								Callback = function(v)
									aF.MacroSpeed = _tn(v) or 1.0
								end,
							})
							bo(b0, {
								Text = "Delete File",
								Description = "Deletes the currently selected macro file",
								Callback = function()
									local b1 = (
										aC
										and aC.Options
										and aC.Options.MacroFiles
										and aC.Options.MacroFiles.Value
									) or aF.SelectedMacroFile
									if bS.deleteFile(b1) then
										bq("Macro", "Deleted: " .. _ts(b1), 2)
									else
										bq("Macro", "No deletable macro file found", 2)
									end
								end,
							})
							bo(b0, {
								Text = "Refresh Macro Files",
								Description = "Rescans KatalystHub/Macros for saved macros",
								Callback = function()
									local b1 = bS.listFiles()
									if
										aC
										and aC.Options
										and aC.Options.MacroFiles
										and aC.Options.MacroFiles.SetValues
									then
										_pc(aC.Options.MacroFiles.SetValues, aC.Options.MacroFiles, b1)
									end
									bq("Macro", _sf("Found %d macro files", #b1), 2)
								end,
							})
							bo(b0, {
								Text = "Stop Macro Playback",
								Description = "Stops playback and releases all held inputs",
								Callback = function()
									bS.stopPlayback()
								end,
							})
							bo(b0, {
								Text = "Load Extra Tech Macro",
								Description = "Loads the recovered dash-cancel combo sequence into Macro Data",
								Callback = function()
									aF.MacroData = bV
									bi("MacroData", bV, _T)
									bW("Loaded ExtraDashCombo")
									bq("Macro", "Loaded ExtraDashCombo", 2)
								end,
							})
							if type(b0.AddLabel) == "function" then
								local b1, b2 = _pc(b0.AddLabel, b0, "Macro status: Idle")
								if b1 and b2 then
									bc.MacroStatus = b2
								end
							end
							local b1 = a8:AddGroupbox("Lock On", "locate-fixed")
							bj(b1, "LockOn", {
								Text = "Lock On",
								Description = "Locks your camera to the nearest enemy",
								Default = _F,
								Callback = function(v)
									aF.LockOn = v
									if a_.Aim and type(a_.Aim.setLockOn) == "function" then
										a_.Aim.setLockOn(v)
									end
								end,
							}, { Mode = "Toggle" })
							bj(b1, "LockTeamCheck", {
								Text = "Team Check",
								Description = "Skips teammates when locking on",
								Default = _T,
								Callback = function(v)
									aF.LockTeamCheck = v
								end,
							})
						end
					end
					do
						local bS = a_.Combos
						local bT = a_.Timing
						local bU = {
							{ flag = "GetoCombo", char = "Geto", key = Enum.KeyCode.F2 },
							{ flag = "GinCombo", char = "Gin", key = Enum.KeyCode.F7 },
							{ flag = "ShinjiCombo", char = "Shinji", key = nil },
							{ flag = "RukiaCombo", char = "Rukia", key = nil },
							{ flag = "JonathanCombo", char = "Jonathan Joestar", key = Enum.KeyCode.F9 },
							{ flag = "JotaroCombo", char = "Jotaro", key = Enum.KeyCode.F10 },
							{ flag = "RockLeeCombo", char = "Rock Lee", key = Enum.KeyCode.F11 },
							{ flag = "YusukeCombo", char = "Yusuke", key = nil },
							{ flag = "HieiCombo", char = "Hiei", key = nil },
							{ flag = "NatsuCombo", char = "Natsu", key = nil },
							{ flag = "MisakaCombo", char = "Misaka", key = Enum.KeyCode.F13 },
							{ flag = "RikkaCombo", char = "Rikka", key = Enum.KeyCode.F15 },
							{ flag = "TanjiroCombo", char = "Tanjiro", key = nil },
							{ flag = "RengokuCombo", char = "Rengoku", key = nil },
							{ flag = "AkazaCombo", char = "Akaza", key = nil },
							{ flag = "KiritoCombo", char = "Kirito", key = nil },
						}
						function bS.stepActiveQuickCombos()
							if aG.MacroPlaying or aF.MacroRecord then
								return
							end
							for _, qc in _ip(bU) do
								if aZ(qc.flag, _F) then
									local bV = aW[qc.char]
									if bV then
										local bW, bX = bG(14, _T)
										if bW and bX <= 14 then
											_tks(a_.Macro.playJson, bV, qc.flag)
											return
										end
									end
								end
							end
						end
						if a5 then
							local bV = a5:AddGroupbox("All Character 120-0 Combos", "zap")
							for _, qc in _ip(bU) do
								local bW, bX, kc = qc.flag, qc.char, qc.key
								local bY = (bX == "Rikka") and "Automatically does Rikka combo starter"
									or ("Automatically does " .. bX .. " 120 - 0 Combo")
								local bZ = (bX == "Rikka") and "Rikka (Combo Starter)" or (bX .. " 120-0")
								local b0 = kc and { Default = kc, Mode = "Toggle" } or { Mode = "Toggle" }
								bj(bV, bW, {
									Text = bZ,
									Description = bY,
									Default = _F,
									Callback = function(b1)
										aF[bW] = b1
									end,
								}, b0)
							end
						end
						local bV = {
							KeysFrame = {
								LocalScript = { tag = "OsuCheck", kind = "Tengen", targetSize = _un(0.158, 0, 0.187, 0) },
								MikuOsu1 = { tag = "MikuCheck", kind = "Miku", targetSize = _un(0.32, 0, 0.32, 0) },
							},
							MikuFrame = { MikuOsu = { tag = "MikuCheck2", kind = "Miku", targetSize = _un(
								0.32,
								0,
								0.32,
								0
							) } },
						}
						function bT.stepRhythmAndSkillAssists()
							local bW = bA()
							local bX = bt()
							local bY = aZ("MikuTiming", _F) or aZ("AutoMikuOsu", _F)
							local bZ = aZ("TengenTiming", _F) or aZ("AutoTengenOsu", _F)
							if bW and (bY or bZ) then
								for b0, b1 in _pr(bV) do
									local b2 = bW:FindFirstChild(b0, _T)
									if b2 then
										for b3, b4 in _pr(b1) do
											local b5 = b2:FindFirstChild(b3, _T)
											if b5 then
												local b6 = (b4.kind == "Tengen" and bZ) or (b4.kind == "Miku" and bY)
												local b7 = (b4.kind == "Tengen") and aZ("TengenChance", 100)
													or aZ("MikuChance", 100)
												if b6 and math.random(1, 100) <= b7 then
													local b8 = b5:FindFirstAncestorWhichIsA("GuiButton")
														or b5:FindFirstChildWhichIsA("GuiButton", _T)
													if b8 and b8.Visible then
														_pc(function()
															aS.SelectedObject = b8
															bI(Enum.KeyCode.Return, _T)
															bI(Enum.KeyCode.Return, _F)
															aS.SelectedObject = nil
														end)
													end
												end
											end
										end
									end
								end
							end
							if (aZ("NanamiTiming", _F) or aZ("AutoNanamiBlackFlash", _F)) and bW then
								local b0 = bW:FindFirstChild("NanamiCutGUI")
								if b0 and b0.Enabled then
									if math.random(1, 100) <= aZ("NanamiChance", 100) then
										bK(_T)
										_tkw(0.03)
										bK(_F)
									end
								end
							end
							if aZ("AutoThunderBagua", _F) and bX then
								local b0 = aZ("ThunderBaguaRange", 20)
								if bH(b0) then
									local b1 = bG(b0, _T)
									if b1 then
										bO("Thunder Bagua", "2", _F, b1)
									end
								end
							end
						end
						if a4 then
							local bW = a4:AddGroupbox("Extended Rhythm & Skill Timings", "music")
							bk(bW, "NanamiChance", {
								Text = "Nanami Black Flash Chance",
								Description = "Chance to land Nanamis Blackflash",
								Default = 100,
								Min = 0,
								Max = 100,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									aF.NanamiChance = _tn(v) or 100
								end,
							})
							bk(bW, "MikuChance", {
								Text = "Miku Note Chance",
								Description = "Chance to hit each Miku note",
								Default = 100,
								Min = 0,
								Max = 100,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									aF.MikuChance = _tn(v) or 100
								end,
							})
							bj(bW, "MikuTiming", {
								Text = "Miku Rhythm Timing",
								Description = "Hits every Miku rhythm note for you",
								Default = _F,
								Callback = function(v)
									aF.MikuTiming = v
									aF.AutoMikuOsu = v
									bi("AutoMikuOsu", v, _T)
								end,
							})
						end
					end
					do
						local bS = a_.CharMods
						local bT = {
							{ flag = "GaaraTsunami", pat = "tsunami" },
							{ flag = "GaaraGreatTsunami", pat = "great" },
							{ flag = "OldJosephJeep", pat = "jeep" },
							{ flag = "OldJosephBarrel", pat = "barrel" },
							{ flag = "IchigoTSGetsuga", pat = "getsuga" },
							{ flag = "GrimjowPantherClaw", pat = "panther" },
							{ flag = "AkainuFist", pat = "fist" },
							{ flag = "DekuDelawareSmash", pat = "delaware" },
							{ flag = "Bakugo", pat = "gauntlet" },
							{ flag = "GojoHollowPurple", pat = "purple" },
							{ flag = "GojoBlueUlt", pat = "blue" },
							{ flag = "YusukeSpiritGun", pat = "spirit" },
							{ flag = "RengokuFlamingTiger", pat = "tiger" },
							{ flag = "KazumaSniper", pat = "arrow" },
							{ flag = "AcceleratorQuake", pat = "quake" },
							{ flag = "SuperDummyKillBlock", pat = "kill" },
						}
						local function bU()
							local bV = {}
							local bW = bt()
							for _, bX in _ip(bD()) do
								if bX ~= bW and bF(bX, _F) then
									local bY = bX.PrimaryPart or bX:FindFirstChild("HumanoidRootPart")
									if bY then
										_tin(bV, bY)
									end
								end
							end
							return bV
						end
						function bS.findAwayTarget(bV, bW)
							local bX = workspace:FindFirstChild("Live")
							if not bX or not bW then
								return nil
							end
							for _, bY in _ip(bX:GetChildren()) do
								if bY ~= bV then
									local bZ = bY:FindFirstChild("HumanoidRootPart")
									if bZ then
										local b0 = bZ:FindFirstChild("Away")
										if b0 and bd.AwayCache[bZ] ~= b0 then
											bd.AwayCache[bZ] = b0
											local b1 = bY:FindFirstChildOfClass("Humanoid")
											local b2 = aM:GetPlayerFromCharacter(bY)
											if b1 and b1.Health > 0 and bY:FindFirstChild("Head") then
												if (bZ.Position - bW.Position).Magnitude < 20 then
													if not b2 or not b2.Team or b2.Team ~= aU.Team then
														return bY
													end
												end
											end
										end
									end
								end
							end
							return nil
						end
						function bS.processThrownObject(bV, bW)
							if not bV or not bV.Parent then
								return
							end
							local bX = bV.Name:lower()
							local bY = _F
							for _, bZ in _ip(bT) do
								if aZ(bZ.flag, _F) then
									if
										bX:match(bZ.pat) or (
											bZ.flag == "Bakugo" and (bX:match("blast") or bX:match("bakugo"))
										)
									then
										bY = _T
										break
									end
								end
							end
							if bY and bW and #bW > 0 then
								local bZ = bW[math.random(1, #bW)]
								if bV:IsA("Model") then
									_pc(bV.PivotTo, bV, bZ.CFrame)
								elseif bV:IsA("BasePart") then
									bV.CFrame = bZ.CFrame
								end
							end
							if aZ("HitboxExpander", _F) then
								if bV:IsA("BasePart") and bV:FindFirstChild("TouchInterest") then
									if not aG.OriginalHitboxSizes[bV] then
										aG.OriginalHitboxSizes[bV] = bV.Size
									end
									bV.CanCollide = _F
									local bZ = _tn(aZ("HitboxSize", 4)) or 4
									local b0 = aG.OriginalHitboxSizes[bV]
									local b1 = b0 * bZ
									bV.Size = bV.Size:Lerp(b1, 0.5)
								end
							elseif aG.OriginalHitboxSizes[bV] and bV:IsA("BasePart") then
								bV.Size = aG.OriginalHitboxSizes[bV]
								aG.OriginalHitboxSizes[bV] = nil
							end
							local bZ = aZ("RasenganSize", _F) or aZ("ExpandRasengan", _F)
							if bZ and bV.Name == "RasenganPart" and bV:IsA("BasePart") then
								local rx = _tn(aZ("RasenganX", 15)) or 15
								local ry = _tn(aZ("RasenganY", 15)) or 15
								local rz = _tn(aZ("RasenganZ", 15)) or 15
								if aZ("RasenganOffsetMode", _F) then
									if not bd.OriginalRasenganCFrames[bV] then
										bd.OriginalRasenganCFrames[bV] = bV.CFrame
									end
									bV.CFrame = bd.OriginalRasenganCFrames[bV] * _cf(rx, ry, rz)
								else
									bV.Size = _vn(_ma(rx), _ma(ry), _ma(rz))
								end
							end
							if aZ("CloneTP", _F) and (bX:match("clone") or bV.Name == "CloneThrown") then
								local b0 = bG(200, _T)
								local b1 = b0 and (b0:FindFirstChild("HumanoidRootPart") or b0.PrimaryPart)
								if b1 then
									if bV:IsA("Model") then
										_pc(bV.PivotTo, bV, b1.CFrame)
									elseif bV:IsA("BasePart") then
										bV.CFrame = b1.CFrame
									end
								end
							end
						end
						function bS.restoreHitboxSizes()
							for bV, bW in _pr(aG.OriginalHitboxSizes) do
								if bV and bV.Parent and bV:IsA("BasePart") then
									bV.Size = bW
								end
							end
							table.clear(aG.OriginalHitboxSizes)
							table.clear(bd.OriginalRasenganCFrames)
						end
						function bS.bindThrownListener()
							bg("ThrownChildAdded")
							local bV = workspace:FindFirstChild("Thrown")
							if not bV then
								return
							end
							be(
								"ThrownChildAdded",
								bV.ChildAdded:Connect(function(bW)
									local bX = bU()
									bS.processThrownObject(bW, bX)
								end)
							)
						end
						function bS.stepProjectilesAndHitboxes()
							local bV = workspace:FindFirstChild("Thrown")
							if not bV then
								return
							end
							if not ba.ThrownChildAdded then
								bS.bindThrownListener()
							end
							local bW = bU()
							for _, bX in _ip(bV:GetChildren()) do
								bS.processThrownObject(bX, bW)
							end
						end
						function bS.stepCharacterAdjustments()
							local bV = bt()
							if not bV then
								return
							end
							local bW = bu(bV)
							local bX = bv(bV)
							if aZ("GojoBlue", _F) or aZ("GojoBlueBuff", _F) then
								if not bV:FindFirstChild("BlueBuff") then
									local hl = _iw("Highlight")
									hl.Name = "BlueBuff"
									hl.FillTransparency = 1
									hl.OutlineColor = _cr(50, 50, 255)
									hl.Parent = bV
								end
							end
							if
								(aZ("RukiaBankai", _F) or aZ("RukiaBankaiReset", _F))
								and bX
								and bX:FindFirstChild("RukiaBankai")
							then
								if not aG.RukiaResetting then
									aG.RukiaResetting = _T
									_tks(function()
										_tkw(4)
										local bY = bt()
										if bY and bY:FindFirstChildOfClass("Humanoid") then
											bY:BreakJoints()
										end
										_tkw(3)
										aG.RukiaResetting = _F
									end)
								end
							end
							if aZ("NoJumpPenalty", _F) then
								local bY = bV:FindFirstChild("JumpPenalty") or bV:FindFirstChild("JumpFlag")
								if bY and bY:IsA("ValueBase") then
									if bY:IsA("BoolValue") then
										bY.Value = _F
									elseif bY:IsA("NumberValue") or bY:IsA("IntValue") then
										bY.Value = 0
									end
								end
								if bW and bW.JumpPower < 50 then
									bW.JumpPower = 50
								end
							end
							if aZ("StaminaDashAssist", _F) then
								local bY = bV:FindFirstChild("NoDodge")
								if bY and bY:IsA("BoolValue") then
									bY.Value = _F
								end
								local bZ = bV:FindFirstChild("Stamina") or (aU and aU:FindFirstChild("Stamina"))
								if bZ and (bZ:IsA("NumberValue") or bZ:IsA("IntValue")) and bZ.Value < 20 then
									bZ.Value = 100
								end
							end
							if aZ("CooldownMonitor", _F) and (os.clock() - bd.LastMoveScanAt >= 0.4) then
								bd.LastMoveScanAt = os.clock()
								local bY = bC(aU)
								bd.MoveCache = bY
								local bZ = {}
								for i = 1, 4 do
									local m = bY[i]
									if m then
										local b0 = m.OnCooldown and "CD" or "OK"
										_tin(bZ, _sf("[%d]%s:%s", i, _ts(m.Name):sub(1, 10), b0))
									end
								end
								if bc.MoveCooldowns and type(bc.MoveCooldowns.SetText) == "function" then
									local b0 = #bZ > 0 and _tcc(bZ, " | ") or "No moves detected"
									_pc(bc.MoveCooldowns.SetText, bc.MoveCooldowns, b0)
								end
							end
						end
						if a9 then
							local bV = a9:AddGroupbox("Additional Character Redirects", "navigation")
							bj(bV, "GaaraTsunami", {
								Text = "Gaara Tsunami",
								Description = "Redirects Tsunami projectile to everyone on the map",
								Default = _F,
								Callback = function(v)
									aF.GaaraTsunami = v
								end,
							})
							bj(bV, "Bakugo", {
								Text = "Bakugo Gauntlet Blast",
								Description = "Redirects Gauntlet Blast projectile to everyone on the map",
								Default = _F,
								Callback = function(v)
									aF.Bakugo = v
								end,
							})
							local bW = a9:AddGroupbox("Cooldown, Stamina & Hitbox Tuning", "sliders")
							bj(bW, "RasenganSize", {
								Text = "Rasengan Offset/Size Sync",
								Description = "Enables Rasengan size/offset adjustments on spawn",
								Default = _F,
								Callback = function(v)
									aF.RasenganSize = v
									aF.ExpandRasengan = v
									bi("ExpandRasengan", v, _T)
								end,
							})
							bj(bW, "RasenganOffsetMode", {
								Text = "Rasengan Offset Mode (XYZ)",
								Description = "Uses Rasengan X/Y/Z sliders as positional offset instead of scale",
								Default = _F,
								Callback = function(v)
									aF.RasenganOffsetMode = v
								end,
							})
							bj(bW, "NoJumpPenalty", {
								Text = "No Jump Penalty",
								Description = "Clears JumpPenalty / JumpFlag and preserves JumpPower",
								Default = _F,
								Callback = function(v)
									aF.NoJumpPenalty = v
								end,
							})
							bj(bW, "StaminaDashAssist", {
								Text = "Stamina & Dodge Availability Assist",
								Description = "Clears client NoDodge lockouts during dash techs",
								Default = _F,
								Callback = function(v)
									aF.StaminaDashAssist = v
								end,
							})
							bj(bW, "CooldownMonitor", {
								Text = "Move Slot & Cooldown Monitor",
								Description = "Inspects Backpack move Configurations and slot cooldown states",
								Default = _F,
								Callback = function(v)
									aF.CooldownMonitor = v
								end,
							})
							if type(bW.AddLabel) == "function" then
								local bX, bY = _pc(bW.AddLabel, bW, "Moves: idle")
								if bX and bY then
									bc.MoveCooldowns = bY
								end
							end
						end
					end
					do
						local bS = a_.Aim
						local bT = "KatalystHubLockOn"
						function bS.pickTarget()
							local bU = bv()
							if not bU then
								return nil
							end
							local bV = aZ("APLockMode", "Sticky")
							if bV == "Sticky" and bd.LastLockTarget and bF(bd.LastLockTarget, _F) then
								local bW = bd.LastLockTarget:FindFirstChild("HumanoidRootPart")
									or bd.LastLockTarget.PrimaryPart
								if bW and (bW.Position - bU.Position).Magnitude <= 160 then
									return bd.LastLockTarget
								end
							end
							local bW = bG(160, _F)
							bd.LastLockTarget = bW
							aG.LockTarget = bW
							return bW
						end
						function bS.stepLockOn()
							local bU = aZ("LockOn", _F) or aZ("APLockOn", _F)
							if not bU then
								return
							end
							local bV = workspace.CurrentCamera
							if not bV then
								return
							end
							local bW = bS.pickTarget()
							if not bW or not bW.Parent then
								return
							end
							local bX = bW:FindFirstChild("HumanoidRootPart") or bW.PrimaryPart
							if not bX then
								return
							end
							local bY = bX.Position + _vn(0, 1.5, 0)
							if (bY - bV.CFrame.Position).Magnitude < 0.1 then
								return
							end
							local bZ = _CF.lookAt(bV.CFrame.Position, bY)
							local b0 = _mc(_tn(aZ("AimSmoothness", 1.0)) or 1.0, 0.05, 1.0)
							if b0 >= 0.99 then
								bV.CFrame = bZ
							else
								bV.CFrame = bV.CFrame:Lerp(bZ, b0)
							end
						end
						function bS.setLockOn(bU)
							if bU then
								if not bd.LockOnBound and aO then
									bd.LockOnBound = _T
									_pc(aO.BindToRenderStep, aO, bT, Enum.RenderPriority.Camera.Value + 1, function()
										aY("LockOnStep", bS.stepLockOn)
									end)
								end
							else
								bd.LastLockTarget = nil
								if bd.LockOnBound and aO then
									bd.LockOnBound = _F
									_pc(aO.UnbindFromRenderStep, aO, bT)
								end
							end
						end
						function bS.stepCameraAssist()
							if aZ("AwakeningCameraFix", _F) then
								local bU = workspace.CurrentCamera
								if bU and bU.CameraType == Enum.CameraType.Scriptable then
									local bV = bt()
									local bW = bu(bV)
									if bW and bW.Health > 0 then
										bU.CameraType = Enum.CameraType.Custom
										bU.CameraSubject = bW
									end
								end
							end
						end
						if a2 then
							local bU = a2:AddGroupbox("Aim & Camera Assist", "camera")
							bk(bU, "AimSmoothness", {
								Text = "Lock-On Smoothness",
								Description = "1.00 = instant snap, lower = smoothed camera tracking",
								Default = 1.0,
								Min = 0.05,
								Max = 1.0,
								Decimals = 2,
								Callback = function(v)
									aF.AimSmoothness = _tn(v) or 1.0
								end,
							})
							bj(bU, "SilentAimMouseHit", {
								Text = "Skill / M1 Target MouseHit Assist",
								Description = "Aims M1 and UseMove mousehit CFrames toward the nearest valid enemy",
								Default = _F,
								Callback = function(v)
									aF.SilentAimMouseHit = v
								end,
							})
							bj(bU, "AwakeningCameraFix", {
								Text = "Restore Scriptable Camera",
								Description = "Resets stuck CameraScene / Awakening Scriptable camera back to Custom",
								Default = _F,
								Callback = function(v)
									aF.AwakeningCameraFix = v
								end,
							})
						end
					end
					do
						if aU then
							local bS = bt()
							if bS then
								a_.Techs.bindCharacterListeners(bS)
							end
							be(
								"TechExt_CharAdded",
								aU.CharacterAdded:Connect(function(bT)
									a_.Techs.bindCharacterListeners(bT)
								end)
							)
						end
						a_.CharMods.bindThrownListener()
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "TechExt_CombatAndTechs",
							fn = function()
								if S.Unloaded or (aC and aC.Unloaded) then
									return
								end
								a_.Techs.stepAsunaStrikeExtender()
								a_.Techs.runAdvancedM1Combo()
								a_.Techs.stepRapidFire()
								a_.Techs.stepRaidenAutoChop()
								a_.Dodge.stepEvasiveAndFlashstep()
								a_.Combos.stepActiveQuickCombos()
								a_.Timing.stepRhythmAndSkillAssists()
							end,
						})
						_tin(S.StepHooks, {
							name = "TechExt_CharModsAndProjectiles",
							fn = function()
								if S.Unloaded or (aC and aC.Unloaded) then
									return
								end
								a_.CharMods.stepProjectilesAndHitboxes()
								a_.CharMods.stepCharacterAdjustments()
							end,
						})
						S.RenderHooks = S.RenderHooks or {}
						_tin(S.RenderHooks, {
							name = "TechExt_CameraAssist",
							fn = function()
								if S.Unloaded or (aC and aC.Unloaded) then
									return
								end
								a_.Aim.stepCameraAssist()
								if aZ("LockOn", _F) and not bd.LockOnBound then
									a_.Aim.setLockOn(_T)
								end
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							aF.MacroRecord = _F
							aF.MacroPlay = _F
							aF.MacroLoop = _F
							aF.MacroOnHit = _F
							aF.MacroOnHitBuilder = _F
							aF.LockOn = _F
							a_.Macro.stopPlayback()
							if next(bd.MacroRecHeld) ~= nil then
								a_.Macro.stopRecording(_F)
							end
							a_.Aim.setLockOn(_F)
							a_.CharMods.restoreHitboxSizes()
							for bS in _pr(ba) do
								bg(bS)
							end
							table.clear(bd.JumpRopeHooks)
						end)
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					local aC = aB.Library
					local aD = aB.Tabs or {}
					local S = aB.S or {}
					local aE = aB.State or S.State or {}
					local aF = aB.Runtime or {}
					local aG = aB.Helpers or {}
					local aH = aB.Servers or {}
					local aI = aB.Connections or S.Connections or {}
					local aJ = aB.safeCall or function(aK, fn, ...)
						return _pc(fn, ...)
					end
					local aK = aB.clearConnection
						or function(aL)
							local c = aI[aL]
							if c and type(c) == "table" and type(c.Disconnect) == "function" then
								_pc(function()
									c:Disconnect()
								end)
							elseif _tf(c) == "RBXScriptConnection" then
								_pc(function()
									c:Disconnect()
								end)
							end
							aI[aL] = nil
						end
					local aL = aB.getFlag
						or function(aM, aN)
							if aE[aM] ~= nil then
								return aE[aM]
							end
							local aO = aC and aC.Options and aC.Options[aM]
							if type(aO) == "table" and aO.Value ~= nil then
								return aO.Value
							end
							local aP = aC and aC.Toggles and aC.Toggles[aM]
							if type(aP) == "table" and aP.Value ~= nil then
								return aP.Value
							end
							return aN
						end
					local aM = aB.Players or game:GetService("Players")
					local aN = aB.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aO = aB.RunService or game:GetService("RunService")
					local aP = aB.TeleportService or game:GetService("TeleportService")
					local aQ = aB.HttpService or game:GetService("HttpService")
					local aR = aB.VirtualUser or game:GetService("VirtualUser")
					local aS = aB.VirtualInputManager or game:GetService("VirtualInputManager")
					local aT = aB.UserInputService or game:GetService("UserInputService")
					local aU = aB.GuiService or game:GetService("GuiService")
					local aV = aB.LocalPlayer or aM.LocalPlayer
					local aW, aX = _pc(function()
						return game:GetService("TweenService")
					end)
					if not aW then
						aX = nil
					end
					local aY, aZ = _pc(function()
						return game:GetService("ContentProvider")
					end)
					if not aY then
						aZ = nil
					end
					local a0, a1 = _pc(function()
						return game:GetService("MarketplaceService")
					end)
					if not a0 then
						a1 = nil
					end
					local a2 = aB.MAIN_PLACE_ID or 1458767429
					local a3 = aB.AFK_WORLD_PLACE_ID or 5411459567
					local a4 = 2008032602
					local a5 = 3780918737
					local a6 = 5240600335
					local a7 = 14597298866
					local a8 = aB.GOLD_FARM_CHARS
						or {
							"TS Naruto",
							"PTS Naruto",
							"TS Sasuke",
							"PTS Sasuke",
							"Sakura",
							"Kakashi",
							"Rock Lee",
							"Neji",
							"Gaara",
							"Itachi",
							"TS Ichigo",
							"PTS Ichigo",
							"Rukia",
							"Byakuya",
							"Aizen",
							"Grimmjow",
							"Ulquiorra",
							"Gin",
							"Kenpachi",
							"TS Luffy",
							"PTS Luffy",
							"TS Zoro",
							"PTS Zoro",
							"Sanji",
							"Ace",
							"Law",
							"Whitebeard",
							"Goku",
							"Vegeta",
							"Gohan",
							"Piccolo",
							"Trunks",
							"Broly",
							"Gogeta",
							"Vegito",
							"Goku Black",
							"Gojo",
							"Yuji",
							"Megumi",
							"Sukuna",
							"Nanami",
							"Toji",
							"Geto",
							"Todo",
							"Tanjiro",
							"Zenitsu",
							"Inosuke",
							"Rengoku",
							"Tengen",
							"Akaza",
							"Kokushibo",
							"Jotaro",
							"Dio",
							"Giorno",
							"Jonathan Joestar",
							"Old Joseph",
							"Kirito",
							"Asuna",
							"Natsu",
							"Gray",
							"Denji",
							"Yusuke",
							"Hiei",
							"Misaka",
							"Accelerator",
							"Gilgamesh",
							"Guts",
							"Kazuma",
							"Raiden",
							"Shinji",
						}
					local a9 = aB.SKINS_CATALOG
						or {
							["Duke (Needs Accelerator)"] = {
								BaseChar = "Accelerator",
								Repo = "https://raw.githubusercontent.com/troidnox/Duke-Accelerator-/main/",
								Folder = "ABA_MorphData/Morphs/Duke",
							},
							["Lord Regent (Needs Gilgamesh)"] = {
								BaseChar = "Gilgamesh",
								Repo = "https://raw.githubusercontent.com/troidnox/Lord-Regent-Gilgamesh-/main/",
								Folder = "ABA_MorphData/Morphs/Gilgamesh",
							},
							["Ferryman (Needs Misaka)"] = {
								BaseChar = "Misaka",
								Repo = "https://raw.githubusercontent.com/troidnox/Morph-2/main/",
								Folder = "ABA_MorphData/Morphs/Misaka",
							},
						}
					local a_ = aD.GoldSkinsTab or aB.GoldSkinsTab
					local ba = aD.ServerTab or aB.ServerTab
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					aF.StatusLabels = aF.StatusLabels or {}
					aB.GoldSkinExt = aB.GoldSkinExt or {}
					local bc = aB.GoldSkinExt
					local bd = {}
					local be = {}
					local bg = {}
					local bh = {}
					local bi = {}
					local bj = {}
					local bk = {}
					do
						local bm = "KatalystHub/gold_skins_log.txt"
						local bn = "KatalystHub/ABA/rewards_ledger.json"
						local bo = "KatalystHub/ABA/teleport_state.json"
						local bq = "KatalystHub/ABA/skin_presets.json"
						bd.Paths = {
							GoldLog = bm,
							Ledger = bn,
							TeleportState = bo,
							SkinConfig = bq,
							MorphRoot = "ABA_MorphData",
							MorphsDir = "ABA_MorphData/Morphs",
						}
						function bd.hasControl(br)
							if aC and aC.Options and aC.Options[br] ~= nil then
								return _T
							end
							if aC and aC.Toggles and aC.Toggles[br] ~= nil then
								return _T
							end
							return _F
						end
						function bd.setControlValue(br, bs)
							aE[br] = bs
							if aC and aC.Options and aC.Options[br] then
								local bt = aC.Options[br]
								if type(bt.SetValue) == "function" then
									_pc(function()
										bt:SetValue(bs)
									end)
								end
							elseif aC and aC.Toggles and aC.Toggles[br] then
								local bt = aC.Toggles[br]
								if type(bt.SetValue) == "function" then
									_pc(function()
										bt:SetValue(bs)
									end)
								end
							end
						end
						function bd.notify(br, bs, bt, bu)
							if aC and type(aC.Notify) == "function" then
								_pc(function()
									aC:Notify({
										Title = br or "ABA",
										Description = _ts(bs or ""),
										Time = bt or 3,
										Type = bu or "Info",
									})
								end)
							end
						end
						function bd.trim(br)
							local s = _ts(br or "")
							s = s:gsub("^%s+", "")
							s = s:gsub("%s+$", "")
							return s
						end
						function bd.splitCommaSet(br)
							local bs = {}
							for bt in _ts(br or ""):gmatch("[^,]+") do
								local bu = bd.trim(bt):lower()
								if bu ~= "" then
									bs[bu] = _T
								end
							end
							return bs
						end
						function bd.splitCommaList(br)
							local bs = {}
							for bt in _ts(br or ""):gmatch("[^,]+") do
								local bu = bd.trim(bt)
								if bu ~= "" then
									_tin(bs, bu)
								end
							end
							return bs
						end
						function bd.normalizeMultiOption(br)
							local bs = nil
							if aC and aC.Options and aC.Options[br] and aC.Options[br].Value ~= nil then
								bs = aC.Options[br].Value
							elseif aE[br] ~= nil then
								bs = aE[br]
							end
							local bt = {}
							if type(bs) == "table" then
								for k, v in _pr(bs) do
									if v == _T then
										bt[_ts(k)] = _T
									elseif type(v) == "string" and v ~= "" then
										bt[v] = _T
									elseif type(k) == "string" and v then
										bt[k] = _T
									end
								end
							elseif type(bs) == "string" and bs ~= "" then
								bt[bs] = _T
							end
							return bt
						end
						function bd.formatUptime(br, bs)
							local bt = _mx(0, _mf(os.clock() - (br or os.clock())))
							local bu = _mf(bt / 3600)
							local bv = _mf((bt % 3600) / 60)
							local bw = bt % 60
							if bs then
								if bu > 0 then
									return _sf("%dh %02dm", bu, bv)
								end
								return _sf("%dm %02ds", bv, bw)
							end
							if bu > 0 then
								return _sf("%dh %dm up", bu, bv)
							elseif bv > 0 then
								return _sf("%dm up", bv)
							end
							return _sf("%ds up", bw)
						end
						function bd.ensureFolders(br)
							if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
								return _F
							end
							local bs = { "KatalystHub", "KatalystHub/ABA", "ABA_MorphData", "ABA_MorphData/Morphs" }
							for _, d in _ip(bs) do
								local bt, bu = _pc(isfolder, d)
								if not bt or not bu then
									_pc(makefolder, d)
								end
							end
							if type(br) == "table" then
								for _, d in _ip(br) do
									if type(d) == "string" and d ~= "" then
										local bt, bu = _pc(isfolder, d)
										if not bt or not bu then
											_pc(makefolder, d)
										end
									end
								end
							end
							return _T
						end
						function bd.readFileSafe(br)
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return nil
							end
							local bs, bt = _pc(isfile, br)
							if not bs or not bt then
								return nil
							end
							local bu, bv = _pc(readfile, br)
							if bu and type(bv) == "string" then
								return bv
							end
							return nil
						end
						function bd.writeFileSafe(br, bs)
							if type(writefile) ~= "function" then
								return _F
							end
							bd.ensureFolders()
							local ok = _pc(writefile, br, _ts(bs or ""))
							return ok
						end
						function bd.readJsonSafe(br)
							local bs = bd.readFileSafe(br)
							if not bs or bs == "" then
								return nil
							end
							local ok, bt = _pc(aQ.JSONDecode, aQ, bs)
							if ok and type(bt) == "table" then
								return bt
							end
							return nil
						end
						function bd.writeJsonSafe(br, bs)
							local bt, bu = _pc(aQ.JSONEncode, aQ, bs)
							if not bt or type(bu) ~= "string" then
								return _F
							end
							return bd.writeFileSafe(br, bu)
						end
						function bd.httpGet(br)
							if type(br) ~= "string" or br == "" then
								return nil
							end
							local bs = (type(request) == "function" and request)
								or (type(http_request) == "function" and http_request)
								or (syn and type(syn.request) == "function" and syn.request)
								or (http and type(http.request) == "function" and http.request)
							if bs then
								local ok, bt = _pc(bs, { Url = br, Method = "GET" })
								if
									ok
									and type(bt) == "table"
									and (bt.StatusCode == 200 or bt.StatusCode == nil)
									and type(bt.Body) == "string"
								then
									return bt.Body
								end
							end
							local bt, bu = _pc(function()
								return game:HttpGet(br)
							end)
							if bt and type(bu) == "string" then
								return bu
							end
							return nil
						end
						function bd.httpPostJson(br, bs)
							if type(br) ~= "string" or br == "" then
								return _F
							end
							local bt = (type(request) == "function" and request)
								or (type(http_request) == "function" and http_request)
								or (syn and type(syn.request) == "function" and syn.request)
								or (http and type(http.request) == "function" and http.request)
							if not bt then
								return _F
							end
							local bu, bv = _pc(aQ.JSONEncode, aQ, bs)
							if not bu then
								return _F
							end
							local ok, bw = _pc(
								bt,
								{ Url = br, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bv }
							)
							return ok
								and type(bw) == "table"
								and (bw.StatusCode == 200 or bw.StatusCode == 204 or bw.StatusCode == nil)
						end
						function bd.getChar()
							if aG and type(aG.getChar) == "function" then
								return aG.getChar(aV)
							end
							return aV and aV.Character or nil
						end
						function bd.getHum(br)
							br = br or bd.getChar()
							if not br then
								return nil
							end
							return br:FindFirstChildOfClass("Humanoid")
						end
						function bd.getRoot(br)
							br = br or bd.getChar()
							if not br then
								return nil
							end
							return br:FindFirstChild("HumanoidRootPart") or br.PrimaryPart
						end
						function bd.getInputRemote()
							if aG and type(aG.getInputRemote) == "function" then
								local br = aG.getInputRemote()
								if br then
									return br
								end
							end
							if not aV then
								return nil
							end
							local bp = aV:FindFirstChild("Backpack")
							local br = bp and bp:FindFirstChild("Input")
							if br and br:IsA("RemoteEvent") then
								return br
							end
							local ch = bd.getChar()
							br = ch and ch:FindFirstChild("Input")
							if br and br:IsA("RemoteEvent") then
								return br
							end
							return nil
						end
						function bd.findRemoteByPatterns(br)
							local bs = {
								aN,
								aV and aV:FindFirstChild("Backpack"),
								bd.getChar(),
								aV and aV:FindFirstChild("PlayerGui"),
							}
							for _, bt in _ip(bs) do
								if bt then
									for _, bu in _ip(bt:GetDescendants()) do
										if bu:IsA("RemoteEvent") or bu:IsA("RemoteFunction") then
											local bv = bu.Name:lower()
											for _, bw in _ip(br) do
												if bv:find(bw, 1, _T) then
													return bu
												end
											end
										end
									end
								end
							end
							return nil
						end
						function bd.activateGuiButton(br)
							if not br or not br.Parent then
								return _F
							end
							if br:IsA("GuiButton") and not br.Active then
								return _F
							end
							local bs = _F
							if type(getconnections) == "function" then
								for _, bt in _ip({ "MouseButton1Click", "Activated" }) do
									local bu, bv = _pc(function()
										return br[bt]
									end)
									if bu and bv then
										local bw, bx = _pc(getconnections, bv)
										if bw and type(bx) == "table" then
											for _, by in _ip(bx) do
												if by and type(by.Fire) == "function" then
													_pc(function()
														by:Fire()
													end)
													bs = _T
												elseif by and type(by.Function) == "function" then
													_pc(by.Function)
													bs = _T
												end
											end
										end
									end
								end
							end
							if not bs and aS then
								local bt, bu = _pc(function()
									return br.AbsolutePosition
								end)
								local bv, bw = _pc(function()
									return br.AbsoluteSize
								end)
								if bt and bv and bw.X > 2 and bw.Y > 2 then
									local cx = _mf(bu.X + bw.X * 0.5)
									local cy = _mf(bu.Y + bw.Y * 0.5 + 36)
									_pc(function()
										aS:SendMouseButtonEvent(cx, cy, 0, _T, game, 1)
										_tkw(0.03)
										aS:SendMouseButtonEvent(cx, cy, 0, _F, game, 1)
									end)
									bs = _T
								end
							end
							return bs
						end
						function bd.fireTouchSafe(br)
							if not br or not br.Parent or not br:IsA("BasePart") then
								return _F
							end
							local bs = bd.getRoot()
							if not bs then
								return _F
							end
							if type(firetouchinterest) == "function" then
								local ok = _pc(function()
									firetouchinterest(bs, br, 0)
									_tkw(0.02)
									firetouchinterest(bs, br, 1)
								end)
								return ok
							end
							return _F
						end
						function bd.firePromptSafe(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local bs = br:IsA("ProximityPrompt") and br
								or br:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bs or type(fireproximityprompt) ~= "function" then
								return _F
							end
							local ok = _pc(fireproximityprompt, bs)
							return ok
						end
						function bd.fireClickSafe(br)
							if _tf(br) ~= "Instance" then
								return _F
							end
							local cd = br:IsA("ClickDetector") and br or br:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(fireclickdetector) ~= "function" then
								return _F
							end
							local ok = _pc(fireclickdetector, cd)
							return ok
						end
						local br = {
							GoldFarmStrategy = "Death Cycle (Fast)",
							GoldFarmDelay = 2.0,
							GoldFarmOrder = "Random",
							GoldSkipFarmed = _T,
							GoldTargetKillsPerChar = 1,
							GoldAutoModeUse = _F,
							AfkWorldAuto = _F,
							AfkWorldAutoTeleport = _F,
							AfkWorldAntiIdle = _T,
							AfkWorldOrbCollect = _T,
							AfkWorldCollectRange = 180,
							AfkWorldHopMinutes = 0,
							WorldTP = "Afk World",
							AutoQueueEnabled = _F,
							AutoQueueMode = "Casual 1v1",
							AutoQueueDelay = 2.5,
							AutoRematchEnabled = _F,
							AutoRematchMode = "Rematch",
							AutoVoteMapEnabled = _F,
							VoteMapPreference = "Any",
							AutoCharPickEnabled = _F,
							AutoCharPickName = "PTS Ichigo",
							MorphAutoReapply = _T,
							MorphKeepAnimations = _T,
							MorphCustomSounds = _T,
							SkinGoldCoat = _F,
							SkinGoldCoatColor = _cr(255, 210, 75),
							SkinFinishSwap = _F,
							SkinFinishPreset = "Gold Shatter",
							SkinIntroSwap = _F,
							SkinIntroPreset = "Golden Flash",
							SkinAuraSwap = _F,
							SkinAuraPreset = "Golden Radiance",
							SkinAuraColor = _cr(255, 200, 60),
							SkinEmblemSwap = _F,
							SkinEmblemText = "GOLD PRESTIGE",
							SkinEmblemColor = _cr(255, 215, 80),
							SkinScaleOverride = _F,
							SkinScaleValue = 1.0,
							PersistRewardsEnabled = _T,
							RewardWebhookUrl = "",
							RewardWebhookMinInterval = 60,
						}
						for k, v in _pr(br) do
							if aE[k] == nil then
								aE[k] = v
							end
						end
					end
					do
						local bm = {}
						local bn = {
							SessionStartedAt = os.clock(),
							TotalGoldEarnedAllTime = 0,
							TotalKillsAllTime = 0,
							TotalWinsAllTime = 0,
							TotalMatchesAllTime = 0,
							TotalAfkOrbsAllTime = 0,
							SessionGoldEarned = 0,
							SessionKills = 0,
							SessionWins = 0,
							SessionDeaths = 0,
							SessionMatches = 0,
							SessionAfkOrbs = 0,
							SessionCharSwitches = 0,
							SessionSkinsApplied = 0,
							LastGoldValue = nil,
							LastKillsValue = nil,
							LastWinsValue = nil,
							LastDeathsValue = nil,
							CharacterStats = {},
							RecentRewards = {},
						}
						local bo = { used = {}, perMinute = 5, readyAt = 0 }
						local bq = 0
						local br = _F
						local bs = { "leaderstats", "Data", "PlayerData", "Stats", "Values" }
						local bt = {
							Gold = { "Gold", "Money", "Cash", "Yen", "Coins", "Points" },
							Kills = { "Kills", "KO", "KOs", "Eliminations" },
							Deaths = { "Deaths", "Death" },
							Wins = { "Wins", "Win", "RankedWins" },
							Level = { "Level", "Lvl", "Rank" },
						}
						function be.readStat(bu)
							if not aV then
								return nil
							end
							local bv = bt[bu] or { bu }
							local bw = nil
							for _, bx in _ip(bv) do
								local by, bz = _pc(function()
									return aV:GetAttribute(bx)
								end)
								if by and bz ~= nil then
									bw = bz
									break
								end
							end
							if bw ~= nil then
								return _tn(bw) or bw
							end
							for _, bx in _ip(bs) do
								local by = aV:FindFirstChild(bx)
								if by then
									for _, bz in _ip(bv) do
										local bA = by:FindFirstChild(bz)
										if
											bA
											and (
												bA:IsA("ValueBase")
												or bA:IsA("NumberValue")
												or bA:IsA("IntValue")
												or bA:IsA("StringValue")
											)
										then
											return _tn(bA.Value) or bA.Value
										end
									end
								end
							end
							return nil
						end
						function be.readStatDisplay(bu)
							local v = be.readStat(bu)
							if v ~= nil then
								return v
							end
							return "-"
						end
						function be.canSendWebhook(bu)
							local bv = bu or os.clock()
							if bv < bo.readyAt then
								return _F
							end
							for i = #bo.used, 1, -1 do
								if bv - bo.used[i] >= 62 then
									_trm(bo.used, i)
								end
							end
							return #bo.used < bo.perMinute
						end
						function be.sendRewardWebhook(bu, bv, bw)
							local bx = bd.trim(aL("RewardWebhookUrl", aE.RewardWebhookUrl))
							if bx == "" or not bx:match("^https?://") then
								return _F
							end
							local by = os.clock()
							if not be.canSendWebhook(by) then
								return _F
							end
							_tin(bo.used, by)
							bo.readyAt = by + _mx(5, _tn(aL("RewardWebhookMinInterval", 60)) or 60)
							local bz = {}
							if type(bw) == "table" then
								for _, f in _ip(bw) do
									_tin(
										bz,
										{ name = _ts(f.name or "Stat"), value = _ts(f.value or "-"), inline = f.inline
											~= _F }
									)
								end
							end
							local bA =
								{
									username = "Katalyst · ABA",
									embeds = {
										{
											title = _ts(bu or "ABA Reward Update"),
											description = _ts(bv or ""),
											color = 16763980,
											fields = bz,
											footer = {
												text = _sf("%s | Place %d", aV and aV.Name or "Player", game.PlaceId),
											},
										},
									},
								}
							_tks(function()
								bd.httpPostJson(bx, bA)
							end)
							return _T
						end
						function be.loadGoldSkinsLog()
							local bu = bd.readJsonSafe(bd.Paths.GoldLog)
							if type(bu) == "table" then
								local bv = {}
								for k, v in _pr(bu) do
									if type(k) == "number" and type(v) == "string" then
										bv[v] = { CompletedAt = os.time(), Legacy = _T }
									elseif type(k) == "string" then
										if v == _T then
											bv[k] = { CompletedAt = os.time(), Legacy = _T }
										elseif type(v) == "table" then
											bv[k] = v
										end
									end
								end
								bm = bv
							end
							return bm
						end
						function be.saveGoldSkinsLog()
							if not aL("PersistRewardsEnabled", _T) then
								return _F
							end
							return bd.writeJsonSafe(bd.Paths.GoldLog, bm)
						end
						function be.isCharacterFarmed(bu)
							if not bu or bu == "" then
								return _F
							end
							return bm[bu] ~= nil
						end
						function be.markCharacterFarmed(bu, bv, bw)
							if type(bu) ~= "string" or bu == "" then
								return
							end
							local bx = bm[bu] or { FirstSeenAt = os.time(), Runs = 0, Kills = 0, Gold = 0 }
							bx.CompletedAt = os.time()
							bx.Reason = _ts(bv or "cycled")
							bx.Runs = (_tn(bx.Runs) or 0) + 1
							if type(bw) == "table" then
								if _tn(bw.Kills) then
									bx.Kills = (_tn(bx.Kills) or 0) + _tn(bw.Kills)
								end
								if _tn(bw.Gold) then
									bx.Gold = (_tn(bx.Gold) or 0) + _tn(bw.Gold)
								end
							end
							bm[bu] = bx
							br = _T
							be.saveGoldSkinsLog()
						end
						function be.clearGoldSkinsLog()
							table.clear(bm)
							be.saveGoldSkinsLog()
						end
						function be.getFarmedCount()
							local bu = 0
							for _ in _pr(bm) do
								bu += 1
							end
							return bu
						end
						function be.getGoldSkinsLog()
							return bm
						end
						function be.loadLedger()
							local bu = bd.readJsonSafe(bd.Paths.Ledger)
							if type(bu) == "table" then
								bn.TotalGoldEarnedAllTime = _tn(bu.TotalGoldEarnedAllTime) or 0
								bn.TotalKillsAllTime = _tn(bu.TotalKillsAllTime) or 0
								bn.TotalWinsAllTime = _tn(bu.TotalWinsAllTime) or 0
								bn.TotalMatchesAllTime = _tn(bu.TotalMatchesAllTime) or 0
								bn.TotalAfkOrbsAllTime = _tn(bu.TotalAfkOrbsAllTime) or 0
								if type(bu.CharacterStats) == "table" then
									bn.CharacterStats = bu.CharacterStats
								end
								if type(bu.RecentRewards) == "table" then
									bn.RecentRewards = bu.RecentRewards
								end
							end
							local g = _tn(be.readStat("Gold"))
							local k = _tn(be.readStat("Kills"))
							local w = _tn(be.readStat("Wins"))
							local d = _tn(be.readStat("Deaths"))
							bn.LastGoldValue = g
							bn.LastKillsValue = k
							bn.LastWinsValue = w
							bn.LastDeathsValue = d
						end
						function be.saveLedger()
							if not aL("PersistRewardsEnabled", _T) then
								return _F
							end
							local bu = {
								UpdatedAt = os.time(),
								TotalGoldEarnedAllTime = bn.TotalGoldEarnedAllTime,
								TotalKillsAllTime = bn.TotalKillsAllTime,
								TotalWinsAllTime = bn.TotalWinsAllTime,
								TotalMatchesAllTime = bn.TotalMatchesAllTime,
								TotalAfkOrbsAllTime = bn.TotalAfkOrbsAllTime,
								CharacterStats = bn.CharacterStats,
								RecentRewards = bn.RecentRewards,
							}
							bq = os.clock()
							br = _F
							return bd.writeJsonSafe(bd.Paths.Ledger, bu)
						end
						function be.recordRewardEvent(bu, bv, bw)
							local bx = { at = os.time(), kind = _ts(bu), amount = _tn(bv) or 0, detail = _ts(bw or "") }
							_tin(bn.RecentRewards, 1, bx)
							while #bn.RecentRewards > 40 do
								_trm(bn.RecentRewards)
							end
							br = _T
						end
						function be.recordCharacterProgress(bu, bv, bw, bx)
							if type(bu) ~= "string" or bu == "" then
								return
							end
							local cs = bn.CharacterStats[bu] or { Kills = 0, Gold = 0, Matches = 0, LastPlayedAt = 0 }
							cs.Kills = (cs.Kills or 0) + (bv or 0)
							cs.Gold = (cs.Gold or 0) + (bw or 0)
							if bx then
								cs.Matches = (cs.Matches or 0) + 1
							end
							cs.LastPlayedAt = os.time()
							bn.CharacterStats[bu] = cs
							br = _T
						end
						function be.sampleStats(bu)
							local g = _tn(be.readStat("Gold"))
							local k = _tn(be.readStat("Kills"))
							local w = _tn(be.readStat("Wins"))
							local d = _tn(be.readStat("Deaths"))
							local bv = 0
							local bw = 0
							if g then
								if bn.LastGoldValue and g > bn.LastGoldValue then
									bv = g - bn.LastGoldValue
									bn.SessionGoldEarned += bv
									bn.TotalGoldEarnedAllTime += bv
									be.recordRewardEvent("Gold", bv, bu or "Match/AFK")
								end
								bn.LastGoldValue = g
							end
							if k then
								if bn.LastKillsValue and k > bn.LastKillsValue then
									bw = k - bn.LastKillsValue
									bn.SessionKills += bw
									bn.TotalKillsAllTime += bw
									be.recordRewardEvent("Kills", bw, bu or "Combat")
								end
								bn.LastKillsValue = k
							end
							if w then
								if bn.LastWinsValue and w > bn.LastWinsValue then
									local wd = w - bn.LastWinsValue
									bn.SessionWins += wd
									bn.TotalWinsAllTime += wd
									bn.SessionMatches += wd
									bn.TotalMatchesAllTime += wd
									be.recordRewardEvent("Win", wd, bu or "Match")
								end
								bn.LastWinsValue = w
							end
							if d then
								if bn.LastDeathsValue and d > bn.LastDeathsValue then
									bn.SessionDeaths += (d - bn.LastDeathsValue)
								end
								bn.LastDeathsValue = d
							end
							if bu and (bv > 0 or bw > 0) then
								be.recordCharacterProgress(bu, bw, bv, _F)
							end
							if br and os.clock() - bq >= 12 then
								be.saveLedger()
							end
							return bv, bw
						end
						function be.getLedger()
							return bn
						end
						function be.formatSummaryLine()
							return _sf(
								"Gold +%d (All: %d) | Kills +%d | Wins +%d | Orbs +%d | Farmed %d/%d | %s",
								bn.SessionGoldEarned,
								bn.TotalGoldEarnedAllTime,
								bn.SessionKills,
								bn.SessionWins,
								bn.SessionAfkOrbs,
								be.getFarmedCount(),
								#a8,
								bd.formatUptime(bn.SessionStartedAt, _T)
							)
						end
						function be.saveTeleportState(bu)
							local bv = {
								savedAt = os.time(),
								placeId = game.PlaceId,
								GoldSkinFarm = aL("GoldSkinFarm", _F),
								AfkWorldAuto = aL("AfkWorldAuto", _F),
								AutoQueueEnabled = aL("AutoQueueEnabled", _F),
								AutoRematchEnabled = aL("AutoRematchEnabled", _F),
								AutoVoteMapEnabled = aL("AutoVoteMapEnabled", _F),
								AutoCharPickEnabled = aL("AutoCharPickEnabled", _F),
								AutoCharPickName = aL("AutoCharPickName", "PTS Ichigo"),
								SelectedSkin = aL("SelectSkin", aE.SelectedSkin),
								ModeMorph = aL("ModeMorph", aE.ModeMorph),
								Extra = bu,
							}
							bd.writeJsonSafe(bd.Paths.TeleportState, bv)
						end
						function be.restoreTeleportStateIfRecent()
							local bu = bd.readJsonSafe(bd.Paths.TeleportState)
							if type(bu) ~= "table" then
								return _F
							end
							local bv = os.time() - (_tn(bu.savedAt) or 0)
							if bv < 0 or bv > 300 then
								return _F
							end
							if bu.SelectedSkin then
								bd.setControlValue("SelectSkin", bu.SelectedSkin)
							end
							if bu.ModeMorph ~= nil then
								bd.setControlValue("ModeMorph", bu.ModeMorph)
							end
							if bu.AutoCharPickName then
								bd.setControlValue("AutoCharPickName", bu.AutoCharPickName)
							end
							if bu.AutoQueueEnabled then
								bd.setControlValue("AutoQueueEnabled", _T)
							end
							if bu.AutoRematchEnabled then
								bd.setControlValue("AutoRematchEnabled", _T)
							end
							if bu.AutoVoteMapEnabled then
								bd.setControlValue("AutoVoteMapEnabled", _T)
							end
							if bu.AutoCharPickEnabled then
								bd.setControlValue("AutoCharPickEnabled", _T)
							end
							if bu.AfkWorldAuto and game.PlaceId == a3 then
								bd.setControlValue("AfkWorldAuto", _T)
							end
							return _T
						end
						be.loadGoldSkinsLog()
						be.loadLedger()
					end
					do
						local bm = {}
						local bn = {}
						local bo = 0
						local bq = {}
						local br = 0
						function bg.getPlayerGui()
							return aV and aV:FindFirstChild("PlayerGui") or nil
						end
						function bg.getHud()
							local bs = bm.HUD
							if bs and bs.Parent then
								return bs
							end
							local pg = bg.getPlayerGui()
							local bt = pg and pg:FindFirstChild("HUD")
							if bt then
								bm.HUD = bt
							end
							return bt
						end
						function bg.getHudChild(bs)
							if bs == "Moves" and bm.Moves and bm.Moves.Parent then
								return bm.Moves
							end
							local bt = bg.getHud()
							if not bt then
								return nil
							end
							local bu = bt:FindFirstChild(bs)
							if bs == "Moves" and bu then
								bm.Moves = bu
							end
							return bu
						end
						function bg.onHudChildAdded(fn)
							if type(fn) == "function" then
								_tin(bn, fn)
							end
						end
						function bg.initHudWatcher()
							aK("Mod04_PlayerGuiAdded")
							aK("Mod04_HudChildAdded")
							local pg = bg.getPlayerGui()
							if not pg then
								return
							end
							local function bs(bt)
								if not bt or bt.Name ~= "HUD" then
									return
								end
								bm.HUD = bt
								aK("Mod04_HudChildAdded")
								aI.Mod04_HudChildAdded = bt.ChildAdded:Connect(function(bu)
									for _, bv in _ip(bn) do
										aJ("HudChildHandler", bv, bu)
									end
								end)
								for _, bu in _ip(bt:GetChildren()) do
									for _, bv in _ip(bn) do
										aJ("HudExistingHandler", bv, bu)
									end
								end
							end
							local bt = pg:FindFirstChild("HUD")
							if bt then
								bs(bt)
							end
							aI.Mod04_PlayerGuiAdded = pg.ChildAdded:Connect(function(bu)
								if bu and bu.Name == "HUD" then
									bs(bu)
								end
							end)
						end
						function bg.getCharacterSelectTitle()
							local bs = bg.getHud()
							if not bs then
								return nil
							end
							local bt = bs:FindFirstChild("CharacterSelect")
							if not bt then
								return nil
							end
							local bu = bt:FindFirstChild("Title1", _T)
							if bu and bu:IsA("TextLabel") and bu.Text ~= "" then
								return bu.Text
							end
							return nil
						end
						function bg.isCharacterSelectOpen()
							local bs = bg.getHud()
							local bt = bs and bs:FindFirstChild("CharacterSelect")
							if not bt then
								return _F
							end
							if bt:IsA("GuiObject") then
								return bt.Visible
							end
							for _, bu in _ip(bt:GetChildren()) do
								if bu:IsA("GuiObject") and bu.Visible then
									return _T
								end
							end
							return _F
						end
						function bg.detectCurrentCharacter()
							local ch = bd.getChar()
							if ch then
								for _, bs in _ip({ "CharacterName", "Character", "CharName", "SelectedChar", "Fighter" }) do
									local bt, v = _pc(function()
										return ch:GetAttribute(bs)
									end)
									if bt and type(v) == "string" and v ~= "" then
										return v
									end
								end
								for _, bs in _ip({ "CharacterName", "CharName", "Character" }) do
									local sv = ch:FindFirstChild(bs)
									if sv and sv:IsA("StringValue") and sv.Value ~= "" then
										return sv.Value
									end
								end
							end
							if aV then
								for _, bs in _ip({ "Character", "CharacterName", "SelectedCharacter" }) do
									local bt, v = _pc(function()
										return aV:GetAttribute(bs)
									end)
									if bt and type(v) == "string" and v ~= "" then
										return v
									end
								end
							end
							local bs = bg.getCharacterSelectTitle()
							if bs and bs ~= "" then
								return bs
							end
							return nil
						end
						function bg.scrapeRosterCharacters(bs)
							local bt = os.clock()
							if not bs and #bq > 0 and bt - bo < 10 then
								return bq
							end
							bo = bt
							local bu = {}
							local bv = {}
							local function bw(bx)
								local by = bd.trim(bx)
								if by ~= "" and #by >= 2 and #by <= 32 and not bu[by] then
									bu[by] = _T
									_tin(bv, by)
								end
							end
							local pg = bg.getPlayerGui()
							local bx = bg.getHud()
							local by = {}
							if bx and bx:FindFirstChild("CharacterSelect") then
								_tin(by, bx:FindFirstChild("CharacterSelect"))
							end
							if pg then
								local cs = pg:FindFirstChild("CharacterSelect")
								if cs then
									_tin(by, cs)
								end
							end
							local bz = {}
							for _, bA in _ip(a8) do
								bz[bA:lower()] = bA
							end
							for _, bA in _ip(by) do
								for _, bB in _ip(bA:GetDescendants()) do
									if bB:IsA("TextButton") or bB:IsA("ImageButton") then
										local bC = bB:FindFirstChild("Locked") or bB:FindFirstChild("Lock")
										local bD = bC and bC:IsA("GuiObject") and bC.Visible
										if not bD then
											local bE = bz[bB.Name:lower()]
											if bE then
												bw(bE)
											elseif bB:IsA("TextButton") and bB.Text ~= "" then
												local bF = bz[bd.trim(bB.Text):lower()]
												if bF then
													bw(bF)
												end
											end
										end
									end
								end
							end
							for _, bA in _ip(a8) do
								bw(bA)
							end
							bq = bv
							return bq
						end
						function bg.waitForInputRemote(bs)
							local bt = bs or 25
							for _ = 1, bt do
								local bu = bd.getInputRemote()
								if bu then
									return bu
								end
								_tkw(0.2)
							end
							return nil
						end
						function bg.pickCharacterRemote(bs)
							if type(bs) ~= "string" or bs == "" then
								return _F
							end
							local bt = os.clock()
							if bt - br < 0.8 then
								return _F
							end
							br = bt
							local bu = bg.waitForInputRemote(25)
							if bu then
								local ok = aJ("CharacterPickRemote", function()
									bu:FireServer("CharacterOpen")
									_tkw(0.22)
									bu:FireServer("CharacterButton", bs)
									_tkw(0.45)
									bu:FireServer("ClickPlay")
								end)
								if ok then
									return _T
								end
							end
							local bv = bg.getHud()
							local bw = bv and bv:FindFirstChild("CharacterSelect")
							if bw then
								local bx = bs:lower()
								for _, by in _ip(bw:GetDescendants()) do
									if (by:IsA("TextButton") or by:IsA("ImageButton")) and by.Visible then
										if
											by.Name:lower() == bx
											or (by:IsA("TextButton") and bd.trim(by.Text):lower() == bx)
										then
											bd.activateGuiButton(by)
											_tkw(0.25)
											break
										end
									end
								end
								for _, by in _ip(bw:GetDescendants()) do
									if (by:IsA("TextButton") or by:IsA("ImageButton")) and by.Visible then
										local n = by.Name:lower()
										local t = by:IsA("TextButton") and by.Text:lower() or ""
										if n:find("play") or t == "play" or t == "spawn" then
											bd.activateGuiButton(by)
											return _T
										end
									end
								end
							end
							return _F
						end
						bg.initHudWatcher()
					end
					do
						local bm = 0
						local bn = 0
						local bo = nil
						local bq = 0
						local br = 0
						local bs = 0
						local bt = _F
						function bh.getAvailableCandidates()
							local bu = bg.scrapeRosterCharacters(_F)
							local bl = bd.normalizeMultiOption("GoldBlacklist")
							local bv = aL("GoldSkipFarmed", _T)
							local bw = {}
							for _, bx in _ip(bu) do
								if not bl[bx] and (not bv or not be.isCharacterFarmed(bx)) then
									_tin(bw, bx)
								end
							end
							return bw
						end
						function bh.pickNextCandidate()
							local bu = bh.getAvailableCandidates()
							if #bu == 0 then
								return nil
							end
							local bv = aL("GoldFarmOrder", "Random")
							if bv == "Sequential" then
								bm = (bm % #bu) + 1
								return bu[bm]
							end
							return bu[math.random(1, #bu)]
						end
						function bh.refreshCharacterLists()
							local bu = bg.scrapeRosterCharacters(_T)
							if aC and aC.Options then
								if
									aC.Options.GoldBlacklist
									and type(aC.Options.GoldBlacklist.SetValues) == "function"
								then
									_pc(function()
										aC.Options.GoldBlacklist:SetValues(bu)
									end)
								end
								if
									aC.Options.AutoCharPickName
									and type(aC.Options.AutoCharPickName.SetValues) == "function"
								then
									_pc(function()
										aC.Options.AutoCharPickName:SetValues(bu)
									end)
								end
							end
							return bu
						end
						function bh.updateStatusText(bu)
							if aF.StatusLabels.Gold and type(aF.StatusLabels.Gold.SetText) == "function" then
								_pc(function()
									aF.StatusLabels.Gold:SetText(bu)
								end)
							end
						end
						function bh.triggerCharacterReset()
							local ch = bd.getChar()
							if not ch then
								return _F
							end
							local bu = bd.getHum(ch)
							if bu and bu.Health > 0 then
								_pc(function()
									bu.Health = 0
								end)
								_pc(function()
									ch:BreakJoints()
								end)
								return _T
							end
							return _F
						end
						function bh.tryUseMode()
							if not aL("GoldAutoModeUse", _F) then
								return
							end
							local bu = bd.getInputRemote()
							if bu then
								aJ("GoldAutoUseMode", bu.FireServer, bu, "UseMode")
							end
						end
						function bh.completeCurrentCharacter(bu)
							if not bo then
								return
							end
							local bv = bo
							be.markCharacterFarmed(bv, bu, { Kills = br, Gold = bs })
							local bw = be.getLedger()
							bw.SessionCharSwitches += 1
							if aL("GoldNotification", _T) then
								bd.notify("Gold Skins", "Logged " .. bv .. " (" .. _ts(bu) .. ")", 3)
							end
							if bs > 0 or br > 0 then
								be.sendRewardWebhook(
									"Gold Skin Farm Progress",
									"Completed cycle on **" .. bv .. "** (" .. _ts(bu) .. ")",
									{
										{ name = "Session Gold", value = "+" .. _ts(bw.SessionGoldEarned) },
										{ name = "Farmed", value = _sf("%d / %d", be.getFarmedCount(), #a8) },
									}
								)
							end
							br = 0
							bs = 0
						end
						function bh.step(dt)
							if not aL("GoldSkinFarm", _F) or S.Unloaded then
								return
							end
							local bu, bv = be.sampleStats(bo)
							bs += (bu or 0)
							br += (bv or 0)
							local bw = os.clock()
							local bx = _mx(0.8, _tn(aL("GoldFarmDelay", 2.0)) or 2.0)
							if bw - bn < bx then
								return
							end
							bn = bw
							if game.PlaceId == a3 then
								bh.updateStatusText("In AFK World (pause Gold Farm or TP Main)")
								return
							end
							local by = aL("GoldFarmStrategy", "Death Cycle (Fast)")
							if by == "Match Completion" then
								local bz = _mx(1, _tn(aL("GoldTargetKillsPerChar", 1)) or 1)
								if bo and br < bz and (bw - bq) < 180 then
									bh.tryUseMode()
									bh.updateStatusText(_sf("Farming %s (%d/%d kills)", bo, br, bz))
									return
								end
								if bo then
									bh.completeCurrentCharacter("Match/Kills")
								end
							elseif by == "Death Cycle (Fast)" then
								if bo and not bt then
									bh.completeCurrentCharacter("Death Cycle")
									if aL("GoldSkinDeath", _T) then
										bt = _T
										bh.triggerCharacterReset()
										return
									end
								end
							end
							local bz = bh.pickNextCandidate()
							if not bz then
								bh.updateStatusText("All characters farmed! (" .. be.getFarmedCount() .. " logged)")
								if aL("GoldNotification", _T) then
									bd.notify("Gold Skins", "All characters farmed!", 4, "Success")
								end
								bd.setControlValue("GoldSkinFarm", _F)
								return
							end
							bh.updateStatusText("Next character: " .. bz)
							bo = bz
							bq = bw
							bt = _F
							_tks(function()
								local ok = bg.pickCharacterRemote(bz)
								if ok and aL("GoldNotification", _T) then
									bd.notify("Gold Skins", "Switched to: " .. bz, 3)
								end
								if
									ok
									and aL("GoldSkinDeath", _T)
									and aL("GoldFarmStrategy", "Death Cycle (Fast)") == "Death Cycle (Fast)"
								then
									_tkw(1.15)
									if aL("GoldSkinFarm", _F) and not S.Unloaded then
										bh.triggerCharacterReset()
									end
								end
							end)
						end
						function bh.onCharacterAdded()
							bt = _F
							if aL("GoldSkinFarm", _F) then
								bh.tryUseMode()
							end
						end
					end
					do
						local bm = {
							["Main Place"] = a2,
							["Afk World"] = a3,
							["Ranked"] = a4,
							["Casual"] = a5,
							["Gon Exe"] = a6,
							["Training"] = a7,
						}
						local bn = 0
						local bo = 0
						local bq = 0
						local br = os.clock()
						local bs = {}
						function bi.getWorldNames()
							return { "Main Place", "Afk World", "Ranked", "Casual", "Gon Exe", "Training" }
						end
						function bi.getPlaceId(bt)
							if type(bt) == "number" then
								return bt
							end
							return bm[_ts(bt or "Main Place")] or a2
						end
						function bi.setupQueueOnTeleport()
							local bt = (type(queue_on_teleport) == "function" and queue_on_teleport)
								or (syn and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
								or (
									fluxus
									and type(fluxus.queue_on_teleport) == "function"
									and fluxus.queue_on_teleport
								)
							if not bt then
								return _F
							end
							be.saveTeleportState({ via = "QueueOnTeleport" })
							return _T
						end
						function bi.teleportToPlace(bt)
							local bu = bi.getPlaceId(bt)
							bi.setupQueueOnTeleport()
							be.saveLedger()
							be.saveGoldSkinsLog()
							bd.notify("Worlds", "Teleporting to " .. _ts(bt) .. " (" .. _ts(bu) .. ")", 3)
							local ok = aJ("TeleportToWorld", function()
								aP:Teleport(bu, aV)
							end)
							if not ok then
								bd.notify("Worlds", "Teleport failed, retrying...", 3, "Warning")
							end
							return ok
						end
						function bi.pulseAntiAfk()
							aJ("AfkAntiIdlePulse", function()
								aR:CaptureController()
								aR:ClickButton2(_v2(0, 0))
							end)
							local bt = bd.getHum()
							if bt and bt.Health > 0 and game.PlaceId == a3 then
								_pc(function()
									bt.Jump = _T
								end)
							end
						end
						function bi.startAntiAfkTokenLoop()
							bn += 1
							local bt = bn
							_tks(function()
								while bn == bt and not S.Unloaded and aL("AfkWorldAntiIdle", _T) do
									_tkw(60)
									if bn == bt and not S.Unloaded and aL("AfkWorldAntiIdle", _T) then
										bi.pulseAntiAfk()
									end
								end
							end)
						end
						function bi.scanAndCollectAfkRewards()
							if game.PlaceId ~= a3 then
								return 0
							end
							local bt = bd.getRoot()
							if not bt then
								return 0
							end
							local bu = _tn(aL("AfkWorldCollectRange", 180)) or 180
							local bv = os.clock()
							local bw = 0
							local bx = { workspace }
							for _, by in _ip({
								"Orbs",
								"Coins",
								"Drops",
								"Presents",
								"Rewards",
								"Chests",
								"AFK",
								"Collectibles",
								"Thrown",
								"Effects",
							}) do
								local f = workspace:FindFirstChild(by)
								if f then
									_tin(bx, f)
								end
							end
							for _, by in _ip(bx) do
								for _, bz in _ip(by:GetChildren()) do
									local bA = bz.Name:lower()
									local bB = bA:find("orb")
										or bA:find("coin")
										or bA:find("gold")
										or bA:find("present")
										or bA:find("chest")
										or bA:find("reward")
										or bA:find("drop")
										or bA:find("gift")
									if bB and (not bs[bz] or bv - bs[bz] > 4) then
										local bC = bz:IsA("BasePart") and bz
											or bz:FindFirstChildWhichIsA("BasePart", _T)
										if bC and (bC.Position - bt.Position).Magnitude <= bu then
											bs[bz] = bv
											if
												bC:FindFirstChildOfClass("TouchTransmitter")
												or bC:FindFirstChild("TouchInterest")
											then
												if bd.fireTouchSafe(bC) then
													bw += 1
												end
											elseif bz:FindFirstChildWhichIsA("ProximityPrompt", _T) then
												if bd.firePromptSafe(bz) then
													bw += 1
												end
											elseif bz:FindFirstChildWhichIsA("ClickDetector", _T) then
												if bd.fireClickSafe(bz) then
													bw += 1
												end
											end
										end
									end
								end
							end
							if bw > 0 then
								local by = be.getLedger()
								by.SessionAfkOrbs += bw
								by.TotalAfkOrbsAllTime += bw
								be.recordRewardEvent("AFKOrb", bw, "AFK World")
							end
							return bw
						end
						function bi.updateStatusText(bt)
							if aF.StatusLabels.AfkWorld and type(aF.StatusLabels.AfkWorld.SetText) == "function" then
								_pc(function()
									aF.StatusLabels.AfkWorld:SetText(bt)
								end)
							end
						end
						function bi.step(dt)
							if S.Unloaded then
								return
							end
							local bt = aL("AfkWorldAuto", _F)
							if not bt then
								return
							end
							local bu = os.clock()
							if game.PlaceId ~= a3 then
								if aL("AfkWorldAutoTeleport", _F) and bu - br > 3 then
									br = bu
									bi.updateStatusText("Teleporting to AFK World...")
									bi.teleportToPlace(a3)
								else
									bi.updateStatusText("Waiting (Not in AFK World)")
								end
								return
							end
							be.sampleStats("AFK World")
							if aL("AfkWorldAntiIdle", _T) and bu - bq >= 45 then
								bq = bu
								bi.pulseAntiAfk()
							end
							if aL("AfkWorldOrbCollect", _T) and bu - bo >= 1.5 then
								bo = bu
								bi.scanAndCollectAfkRewards()
							end
							local bv = _tn(aL("AfkWorldHopMinutes", 0)) or 0
							if bv > 0 and bu - br >= (bv * 60) then
								br = bu
								bi.updateStatusText("AFK Hop interval reached, hopping...")
								if aH and type(aH.hop) == "function" then
									aJ("AfkWorldHop", aH.hop)
								else
									aJ("AfkWorldRejoin", function()
										aP:Teleport(a3, aV)
									end)
								end
								return
							end
							local bw = be.getLedger()
							bi.updateStatusText(
								_sf(
									"AFK Active | Gold +%d | Orbs +%d | %s",
									bw.SessionGoldEarned,
									bw.SessionAfkOrbs,
									bd.formatUptime(br, _T)
								)
							)
						end
						function bi.initTeleportHooks()
							aK("Mod04_TeleportInitFailed")
							if aP and aP.TeleportInitFailed then
								aI.Mod04_TeleportInitFailed = aP.TeleportInitFailed:Connect(function(bt, bu, bv)
									if bt == aV then
										bd.notify(
											"Teleport",
											"Teleport failed (" .. _ts(bu) .. "): " .. _ts(bv or ""),
											4,
											"Warning"
										)
									end
								end)
							end
							if aV and aV.Idled then
								aK("Mod04_AfkIdled")
								aI.Mod04_AfkIdled = aV.Idled:Connect(function()
									if aL("AfkWorldAuto", _F) or aL("AfkWorldAntiIdle", _T) then
										bi.pulseAntiAfk()
									end
								end)
							end
						end
					end
					do
						local bm = 0
						local bn = 0
						local bo = 0
						local bq = 0
						local br = {
							["Casual 1v1"] = { "1v1", "casual", "duel" },
							["Casual 2v2"] = { "2v2", "casual" },
							["Casual 3v3"] = { "3v3", "casual" },
							["Ranked 1v1"] = { "1v1", "ranked" },
							["Ranked 2v2"] = { "2v2", "ranked" },
							["FFA / Public"] = { "ffa", "public", "free for all", "play" },
						}
						function bj.tryAutoQueue()
							if not aL("AutoQueueEnabled", _F) then
								return _F
							end
							local bs = os.clock()
							local bt = _mx(1.0, _tn(aL("AutoQueueDelay", 2.5)) or 2.5)
							if bs - bm < bt then
								return _F
							end
							local pg = bg.getPlayerGui()
							if not pg then
								return _F
							end
							local bu = aL("AutoQueueMode", "Casual 1v1")
							local bv = br[bu] or { "1v1", "play", "queue" }
							for _, bw in _ip(pg:GetChildren()) do
								if bw:IsA("ScreenGui") and bw.Enabled then
									local bx = bw.Name:lower()
									if
										bx:find("queue")
										or bx:find("lobby")
										or bx:find("menu")
										or bx:find("play")
										or bx:find("ranked")
										or bx:find("gamemode")
										or bx == "hud"
									then
										for _, by in _ip(bw:GetDescendants()) do
											if (by:IsA("TextButton") or by:IsA("ImageButton")) and by.Visible then
												local bz = (by:IsA("TextButton") and by.Text or by.Name):lower()
												local bA = _F
												for _, kw in _ip(bv) do
													if bz:find(kw, 1, _T) or by.Name:lower():find(kw, 1, _T) then
														bA = _T
														break
													end
												end
												if bA and not bz:find("leave") and not bz:find("cancel") then
													bm = bs
													if bd.activateGuiButton(by) then
														local bB = be.getLedger()
														bB.SessionMatches += 0
														be.recordRewardEvent("Queue", 1, bu)
														return _T
													end
												end
											end
										end
									end
								end
							end
							local bw = bd.findRemoteByPatterns({ "queue", "matchmaking", "joinmatch", "enterqueue" })
							if bw and bw:IsA("RemoteEvent") then
								bm = bs
								aJ("AutoQueueRemote", bw.FireServer, bw, bu)
								return _T
							end
							return _F
						end
						function bj.tryAutoRematch()
							if not aL("AutoRematchEnabled", _F) then
								return _F
							end
							local bs = os.clock()
							if bs - bn < 2.0 then
								return _F
							end
							local pg = bg.getPlayerGui()
							if not pg then
								return _F
							end
							local bt = aL("AutoRematchMode", "Rematch")
							local bu = (bt == "Rematch")
							local bv = bu and { "rematch", "play again", "again" }
								or { "lobby", "return", "leave", "exit", "back" }
							for _, bw in _ip(pg:GetChildren()) do
								if bw:IsA("ScreenGui") and bw.Enabled then
									for _, bx in _ip(bw:GetDescendants()) do
										if (bx:IsA("TextButton") or bx:IsA("ImageButton")) and bx.Visible then
											local by = (bx:IsA("TextButton") and bx.Text or bx.Name):lower()
											local bz = bx.Name:lower()
											for _, bA in _ip(bv) do
												if by:find(bA, 1, _T) or bz:find(bA, 1, _T) then
													bn = bs
													if bd.activateGuiButton(bx) then
														be.recordRewardEvent("Rematch", 1, bt)
														return _T
													end
												end
											end
										end
									end
								end
							end
							local bw = bd.findRemoteByPatterns({ "rematch", "playagain" })
							if bw and bw:IsA("RemoteEvent") and bu then
								bn = bs
								aJ("AutoRematchRemote", bw.FireServer, bw, _T)
								return _T
							end
							return _F
						end
						function bj.tryAutoVoteMap()
							if not aL("AutoVoteMapEnabled", _F) then
								return _F
							end
							local bs = os.clock()
							if bs - bo < 2.5 then
								return _F
							end
							local pg = bg.getPlayerGui()
							if not pg then
								return _F
							end
							local bt = bd.trim(aL("VoteMapPreference", "Any"))
							local bu = bd.splitCommaSet(bt)
							local bv = (bt == "" or bt:lower() == "any")
							local bw = {}
							for _, bx in _ip(pg:GetChildren()) do
								if bx:IsA("ScreenGui") and bx.Enabled then
									local by = bx.Name:lower()
									local bz = by:find("vote") or by:find("map")
									for _, bA in _ip(bx:GetDescendants()) do
										if (bA:IsA("TextButton") or bA:IsA("ImageButton")) and bA.Visible then
											local bB = bA.Name:lower()
											local bC = (bA:IsA("TextButton") and bA.Text or ""):lower()
											local bD = bA.Parent and bA.Parent.Name:lower() or ""
											if
												bz
												or bB:find("vote")
												or bB:find("map")
												or bD:find("vote")
												or bD:find("map")
											then
												if not bC:find("close") and not bC:find("cancel") then
													_tin(bw, { btn = bA, text = bC, name = bB })
												end
											end
										end
									end
								end
							end
							if #bw == 0 then
								return _F
							end
							local bx = nil
							if not bv then
								for _, by in _ip(bw) do
									for bz in _pr(bu) do
										if by.text:find(bz, 1, _T) or by.name:find(bz, 1, _T) then
											bx = by.btn
											break
										end
									end
									if bx then
										break
									end
								end
							end
							if not bx then
								bx = bw[math.random(1, #bw)].btn
							end
							if bx then
								bo = bs
								if bd.activateGuiButton(bx) then
									be.recordRewardEvent("VoteMap", 1, bt)
									return _T
								end
							end
							return _F
						end
						function bj.tryAutoPickCharacter()
							if not aL("AutoCharPickEnabled", _F) then
								return _F
							end
							if aL("GoldSkinFarm", _F) then
								return _F
							end
							local bs = os.clock()
							if bs - bq < 3.0 then
								return _F
							end
							if not bg.isCharacterSelectOpen() then
								return _F
							end
							local bt = aL("AutoCharPickName", "PTS Ichigo")
							if type(bt) ~= "string" or bt == "" then
								return _F
							end
							bq = bs
							_tks(function()
								bg.pickCharacterRemote(bt)
							end)
							return _T
						end
						function bj.step(dt)
							if S.Unloaded then
								return
							end
							bj.tryAutoPickCharacter()
							bj.tryAutoVoteMap()
							bj.tryAutoRematch()
							bj.tryAutoQueue()
						end
					end
					do
						local bm = {}
						for k, v in _pr(a9) do
							bm[k] = v
						end
						bm["Gold Prestige (Universal)"] = {
							BaseChar = "Universal",
							PresetOnly = _T,
							GoldCoat = _T,
							CoatColor = _cr(255, 210, 75),
							AuraPreset = "Golden Radiance",
							AuraColor = _cr(255, 210, 75),
							FinishPreset = "Gold Shatter",
							IntroPreset = "Golden Flash",
							EmblemText = "GOLD SKIN",
							EmblemColor = _cr(255, 215, 80),
						}
						bm["Legendary Monarch (Universal)"] = {
							BaseChar = "Universal",
							PresetOnly = _T,
							GoldCoat = _T,
							CoatColor = _cr(165, 105, 255),
							AuraPreset = "Regent Abyss",
							AuraColor = _cr(165, 105, 255),
							FinishPreset = "Void Collapse",
							IntroPreset = "Monarch Arrival",
							EmblemText = "LEGENDARY",
							EmblemColor = _cr(185, 125, 255),
						}
						bm["Crimson Awakening (Universal)"] = {
							BaseChar = "Universal",
							PresetOnly = _T,
							GoldCoat = _T,
							CoatColor = _cr(255, 65, 75),
							AuraPreset = "Crimson Conqueror",
							AuraColor = _cr(255, 65, 75),
							FinishPreset = "Crimson Slash",
							IntroPreset = "Blood Moon",
							EmblemText = "AWAKENED",
							EmblemColor = _cr(255, 80, 90),
						}
						local bn = {
							["Golden Radiance"] = {
								Color = _cr(255, 210, 75),
								Secondary = _cr(255, 245, 180),
								Rate = 22,
								LightRange = 12,
							},
							["Blue Infinity"] = {
								Color = _cr(80, 175, 255),
								Secondary = _cr(180, 230, 255),
								Rate = 26,
								LightRange = 14,
							},
							["Crimson Conqueror"] = {
								Color = _cr(255, 60, 75),
								Secondary = _cr(255, 140, 120),
								Rate = 24,
								LightRange = 13,
							},
							["Duke Tempest"] = {
								Color = _cr(115, 240, 190),
								Secondary = _cr(210, 255, 235),
								Rate = 28,
								LightRange = 15,
							},
							["Regent Abyss"] = {
								Color = _cr(165, 105, 255),
								Secondary = _cr(220, 185, 255),
								Rate = 24,
								LightRange = 14,
							},
							["Ferryman Tide"] = {
								Color = _cr(70, 215, 245),
								Secondary = _cr(200, 245, 255),
								Rate = 20,
								LightRange = 12,
							},
							["Custom Color"] = {
								Color = _cr(255, 200, 60),
								Secondary = _cr(255, 255, 255),
								Rate = 22,
								LightRange = 12,
							},
						}
						local bo = nil
						local bq = nil
						local br = {}
						local bs = {}
						local bt = nil
						local bu = nil
						local bv = {}
						local bw = _F
						function bk.getSkinNames()
							local bx = {}
							for k in _pr(bm) do
								_tin(bx, k)
							end
							table.sort(bx)
							return bx
						end
						function bk.updateMorphLabel(bx)
							if aF.StatusLabels.Morph and type(aF.StatusLabels.Morph.SetText) == "function" then
								_pc(function()
									aF.StatusLabels.Morph:SetText(bx)
								end)
							end
						end
						function bk.ensureMorphFolders(bx)
							local by = {}
							if bx and bx.Folder then
								_tin(by, bx.Folder)
							end
							bd.ensureFolders(by)
						end
						function bk.ensureCharacterMorphFolder(bx, by)
							if not bx then
								return nil
							end
							local bz = by or "ZeroMorphContainer"
							local bA = bx:FindFirstChild(bz)
							if bA then
								return bA
							end
							local f = _iw("Folder")
							f.Name = bz
							f.Parent = bx
							return f
						end
						function bk.setCharacterOriginalVisibility(bx, by)
							if not bx then
								return
							end
							for _, bz in _ip(bx:GetDescendants()) do
								if (not bo or not bz:IsDescendantOf(bo)) and (not bq or not bz:IsDescendantOf(bq)) then
									if bz:IsA("BasePart") or bz:IsA("Decal") then
										if by then
											local bA, bB = _pc(function()
												return bz:GetAttribute("ZeroVisOrig")
											end)
											if bA and bB == nil then
												_pc(function()
													bz:SetAttribute("ZeroVisOrig", bz.Transparency)
												end)
											end
											bz.Transparency = 1
										else
											local bA, bB = _pc(function()
												return bz:GetAttribute("ZeroVisOrig")
											end)
											if bA and bB ~= nil then
												bz.Transparency = bB
												_pc(function()
													bz:SetAttribute("ZeroVisOrig", nil)
												end)
											end
										end
									end
								end
							end
						end
						function bk.applyCharacterScale(bx, by)
							if not bx then
								return _F
							end
							local bz = _mc(_tn(by) or 1, 0.3, 3.0)
							local bA = _F
							for _, bB in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = bx:FindFirstChild(bB)
								if nv and nv:IsA("NumberValue") then
									nv.Value = bz
									bA = _T
								end
							end
							return bA
						end
						function bk.loadMorphAsset(bx, by)
							if type(bx) ~= "string" or type(by) ~= "string" then
								return nil
							end
							local bz = bx .. "/" .. by
							if type(isfile) ~= "function" or not isfile(bz) then
								return nil
							end
							if by:match("%.rbxm$") or by:match("%.rbxmx$") then
								if type(getcustomasset) == "function" then
									local bA, bB = _pc(getcustomasset, bz)
									if bA and bB then
										local bC, bD = _pc(function()
											return game:GetObjects(bB)
										end)
										if bC and type(bD) == "table" and bD[1] then
											bv[bz] = bD[1]
											return bD[1]
										end
									end
								end
							elseif by:match("%.mp3$") or by:match("%.ogg$") or by:match("%.wav$") then
								if type(getcustomasset) == "function" then
									local bA, bB = _pc(getcustomasset, bz)
									if bA and bB then
										local bC = _iw("Sound")
										bC.SoundId = bB
										if aZ then
											_pc(function()
												aZ:PreloadAsync({ bC })
											end)
										end
										bv[bz] = bC
										return bC
									end
								end
							elseif by:match("%.lua$") or by:match("%.luau$") then
								local bA = bd.readFileSafe(bz)
								if bA and type(loadstring) == "function" then
									local fn = loadstring(bA)
									if type(fn) == "function" then
										local bB, bC = _pc(fn)
										if bB then
											bv[bz] = bC
											return bC
										end
									end
								end
							end
							return nil
						end
						function bk.downloadMorphManifestIfNeeded(bx)
							if not bx or not bx.Repo or not bx.Folder then
								return _F
							end
							bk.ensureMorphFolders(bx)
							local by = bx.Folder .. "/manifest.json"
							local bz = { "Morph.rbxm", "Morph_Mode.rbxm" }
							local bA = bd.readFileSafe(by)
							if not bA then
								local bB = bd.httpGet(bx.Repo .. "manifest.json")
								if bB and bB ~= "" then
									bd.writeFileSafe(by, bB)
									bA = bB
								end
							end
							if bA then
								local bB, bC = _pc(aQ.JSONDecode, aQ, bA)
								if bB and type(bC) == "table" and type(bC.files) == "table" then
									bz = bC.files
								end
							end
							local bB = _F
							for _, bC in _ip(bz) do
								if type(bC) == "string" and bC ~= "" then
									local bD = bx.Folder .. "/" .. bC
									if type(isfile) ~= "function" or not isfile(bD) then
										local bE = bd.httpGet(bx.Repo .. bC)
										if bE and #bE > 0 then
											if bd.writeFileSafe(bD, bE) then
												bB = _T
											end
										end
									end
								end
							end
							return bB
						end
						function bk.weldMorphModelToCharacter(bx, by, bz)
							if not bx or not by then
								return nil
							end
							local bA = bx:Clone()
							local bB = bz and "ZeroModeMorph" or "ZeroMorphContainer"
							local bC = by:FindFirstChild(bB)
							if bC then
								bC:Destroy()
							end
							local bD = _iw("Folder")
							bD.Name = bB
							bD.Parent = by
							local bE = {
								Head = by:FindFirstChild("Head"),
								Torso = by:FindFirstChild("Torso") or by:FindFirstChild("UpperTorso"),
								["Left Arm"] = by:FindFirstChild("Left Arm") or by:FindFirstChild("LeftUpperArm"),
								["Right Arm"] = by:FindFirstChild("Right Arm") or by:FindFirstChild("RightUpperArm"),
								["Left Leg"] = by:FindFirstChild("Left Leg") or by:FindFirstChild("LeftUpperLeg"),
								["Right Leg"] = by:FindFirstChild("Right Leg") or by:FindFirstChild("RightUpperLeg"),
								HumanoidRootPart = bd.getRoot(by),
							}
							for _, bF in _ip(bA:GetChildren()) do
								local bG = bE[bF.Name]
								if bF:IsA("Model") and bG and bG:IsA("BasePart") then
									local bH = bF.PrimaryPart
										or bF:FindFirstChild("Middle")
										or bF:FindFirstChildWhichIsA("BasePart")
									if bH then
										for _, bI in _ip(bF:GetDescendants()) do
											if bI:IsA("BasePart") then
												bI.Anchored = _F
												bI.CanCollide = _F
												bI.CanTouch = _F
												bI.CanQuery = _F
												bI.Massless = _T
											end
										end
										bF.Parent = bD
										bH.CFrame = bG.CFrame
										for _, bI in _ip(bF:GetDescendants()) do
											if bI:IsA("BasePart") and bI ~= bH then
												local wc = _iw("WeldConstraint")
												wc.Part0 = bH
												wc.Part1 = bI
												wc.Parent = bI
											end
										end
										local bI = _iw("Weld")
										bI.Part0 = bG
										bI.Part1 = bH
										bI.C0 = _cf()
										bI.C1 = _cf()
										bI.Parent = bH
									end
								elseif bF:IsA("BasePart") and bG and bG:IsA("BasePart") then
									bF.Anchored = _F
									bF.CanCollide = _F
									bF.CanTouch = _F
									bF.CanQuery = _F
									bF.Massless = _T
									bF.CFrame = bG.CFrame
									bF.Parent = bD
									local w = _iw("Weld")
									w.Part0 = bG
									w.Part1 = bF
									w.Parent = bF
								end
							end
							bA:Destroy()
							if bz then
								bq = bD
							else
								bo = bD
							end
							bk.setCharacterOriginalVisibility(by, _T)
							return bD
						end
						function bk.clearCoat(bx)
							for by, bz in _pr(bs) do
								if by and by.Parent then
									_pc(function()
										by.Color = bz.Color
										by.Material = bz.Material
										if bz.Reflectance ~= nil then
											by.Reflectance = bz.Reflectance
										end
									end)
								end
							end
							table.clear(bs)
							if bx then
								local hl = bx:FindFirstChild("ZeroGoldSkinHighlight")
								if hl then
									hl:Destroy()
								end
							end
						end
						function bk.applyGoldCoat(bx, by)
							if not bx then
								return
							end
							bk.clearCoat(bx)
							local bz = by or aL("SkinGoldCoatColor", _cr(255, 210, 75))
							for _, bA in _ip(bx:GetDescendants()) do
								if bA:IsA("BasePart") and bA.Name ~= "HumanoidRootPart" then
									if not bs[bA] then
										bs[bA] =
											{ Color = bA.Color, Material = bA.Material, Reflectance = bA.Reflectance }
									end
									if bA:IsDescendantOf(bx:FindFirstChildOfClass("Tool") or bx) then
										_pc(function()
											bA.Color = bz
											bA.Material = Enum.Material.Metal
											bA.Reflectance = 0.35
										end)
									end
								end
							end
							local hl = _iw("Highlight")
							hl.Name = "ZeroGoldSkinHighlight"
							hl.FillColor = bz
							hl.FillTransparency = 0.82
							hl.OutlineColor = bz
							hl.OutlineTransparency = 0.15
							hl.Adornee = bx
							hl.Parent = bx
							_tin(br, hl)
						end
						function bk.clearVisualObjects()
							for _, bx in _ip(br) do
								if bx and bx.Parent then
									_pc(function()
										bx:Destroy()
									end)
								end
							end
							table.clear(br)
						end
						function bk.applyAura(bx, by, bz)
							if not bx then
								return
							end
							local bA = bd.getRoot(bx)
							if not bA then
								return
							end
							local bB = bA:FindFirstChild("ZeroSkinAuraFolder")
							if bB then
								bB:Destroy()
							end
							local bC = bn[by] or bn["Golden Radiance"]
							local bD = (by == "Custom Color" and bz) or bz or bC.Color
							local bE = bC.Secondary or _cn(1, 1, 1)
							local bF = _iw("Folder")
							bF.Name = "ZeroSkinAuraFolder"
							bF.Parent = bA
							local bG = _iw("ParticleEmitter")
							bG.Name = "ZeroAuraParticles"
							bG.Color = ColorSequence.new(bD, bE)
							bG.LightEmission = 0.85
							bG.Size = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0.35),
								NumberSequenceKeypoint.new(0.5, 0.9),
								NumberSequenceKeypoint.new(1, 0),
							})
							bG.Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0.3),
								NumberSequenceKeypoint.new(1, 1),
							})
							bG.Lifetime = _NR.new(0.6, 1.2)
							bG.Rate = bC.Rate or 22
							bG.Speed = _NR.new(2, 5)
							bG.SpreadAngle = _v2(180, 180)
							bG.Parent = bF
							local bH = _iw("PointLight")
							bH.Name = "ZeroAuraLight"
							bH.Color = bD
							bH.Brightness = 1.6
							bH.Range = bC.LightRange or 12
							bH.Parent = bF
							_tin(br, bF)
						end
						function bk.applyEmblem(bx, by, bz)
							if not bx then
								return
							end
							local bA = bx:FindFirstChild("Head") or bd.getRoot(bx)
							if not bA then
								return
							end
							local bB = bA:FindFirstChild("ZeroSkinEmblem")
							if bB then
								bB:Destroy()
							end
							local bC = bz or _cr(255, 215, 80)
							local bD = bd.trim(by)
							if bD == "" then
								bD = "GOLD PRESTIGE"
							end
							local bb = _iw("BillboardGui")
							bb.Name = "ZeroSkinEmblem"
							bb.Adornee = bA
							bb.Size = _uo(170, 36)
							bb.StudsOffset = _vn(0, 3.2, 0)
							bb.AlwaysOnTop = _T
							bb.Parent = bA
							local bE = _iw("Frame")
							bE.Size = _us(1, 1)
							bE.BackgroundColor3 = _cr(16, 18, 24)
							bE.BackgroundTransparency = 0.22
							bE.BorderSizePixel = 0
							bE.Parent = bb
							local bF = _iw("UICorner")
							bF.CornerRadius = UDim.new(0, 8)
							bF.Parent = bE
							local bG = _iw("UIStroke")
							bG.Color = bC
							bG.Thickness = 1.5
							bG.Parent = bE
							local bH = _iw("TextLabel")
							bH.Size = _us(1, 1)
							bH.BackgroundTransparency = 1
							bH.Font = Enum.Font.GothamBold
							bH.TextSize = 13
							bH.TextColor3 = bC
							bH.Text = "★ " .. bD
							bH.Parent = bE
							_tin(br, bb)
						end
						function bk.playIntroEffect(bx, by)
							local bz = bd.getRoot(bx)
							if not bz then
								return
							end
							local bA = aL("SkinAuraColor", _cr(255, 210, 75))
							if by == "Monarch Arrival" then
								bA = _cr(165, 105, 255)
							elseif by == "Blood Moon" then
								bA = _cr(255, 65, 75)
							elseif by == "Blue Domain" then
								bA = _cr(80, 175, 255)
							end
							local bB = _iw("Part")
							bB.Name = "ZeroSkinIntroRing"
							bB.Shape = Enum.PartType.Cylinder
							bB.Anchored = _T
							bB.CanCollide = _F
							bB.CanTouch = _F
							bB.CanQuery = _F
							bB.Material = Enum.Material.Neon
							bB.Color = bA
							bB.Transparency = 0.2
							bB.Size = _vn(0.25, 2, 2)
							bB.CFrame = _cf(bz.Position - _vn(0, 2.7, 0)) * _ca(0, 0, _mr(90))
							bB.Parent = workspace
							if aX then
								local tw = aX:Create(
									bB,
									_tw(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
									{ Size = _vn(0.25, 22, 22), Transparency = 1 }
								)
								tw:Play()
							end
							_tkd(0.7, function()
								if bB and bB.Parent then
									bB:Destroy()
								end
							end)
						end
						function bk.playFinishEffect(bx, by)
							local bz = bd.getRoot()
							local bA = bx or (bz and (bz.Position + bz.CFrame.LookVector * 6))
							if not bA then
								return
							end
							local bB = aL("SkinGoldCoatColor", _cr(255, 210, 75))
							if by == "Void Collapse" then
								bB = _cr(165, 105, 255)
							elseif by == "Crimson Slash" then
								bB = _cr(255, 65, 75)
							end
							local bC = _iw("Part")
							bC.Name = "ZeroSkinFinishBurst"
							bC.Shape = Enum.PartType.Ball
							bC.Anchored = _T
							bC.CanCollide = _F
							bC.CanTouch = _F
							bC.CanQuery = _F
							bC.Material = Enum.Material.Neon
							bC.Color = bB
							bC.Transparency = 0.15
							bC.Size = _vn(2, 2, 2)
							bC.Position = bA
							bC.Parent = workspace
							if aX then
								local tw = aX:Create(
									bC,
									_tw(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
									{ Size = _vn(18, 18, 18), Transparency = 1 }
								)
								tw:Play()
							end
							_tkd(0.5, function()
								if bC and bC.Parent then
									bC:Destroy()
								end
							end)
						end
						function bk.hookModeEndWatcher(bx, by)
							if bt then
								_pc(function()
									bt:Disconnect()
								end)
								bt = nil
							end
							if not bx then
								return
							end
							local bz = bx:FindFirstChild("Mode")
								or bx:FindFirstChild("Awakening")
								or (aV and aV:FindFirstChild("Mode"))
							if bz and bz:IsA("ValueBase") then
								bt = bz.Changed:Connect(function(bA)
									local bB = _tn(bA)
									if bB and bB <= 0 then
										if bq and bq.Parent then
											bq:Destroy()
											bq = nil
										end
										if aL("ModeMorph", _F) and by and by.Folder then
											local bC = bk.loadMorphAsset(by.Folder, "Morph.rbxm")
											if bC then
												bk.weldMorphModelToCharacter(bC, bx, _F)
											end
										end
									elseif bB and bB > 0 and aL("ModeMorph", _F) then
										if by and by.Folder then
											local bC = bk.loadMorphAsset(by.Folder, "Morph_Mode.rbxm")
											if bC then
												bk.weldMorphModelToCharacter(bC, bx, _T)
											end
										end
									end
								end)
							end
						end
						function bk.applySelectedSkin(bx)
							local by = bx or aL("SelectSkin", aE.SelectedSkin)
							local bz = bm[by]
							if not bz then
								bd.notify("Skins", "Unknown skin preset: " .. _ts(by), 3, "Warning")
								return _F
							end
							aE.SelectedSkin = by
							bk.updateMorphLabel("Applying " .. by .. "...")
							local ch = bd.getChar()
							if not ch then
								bd.notify("Skins", "You don't have a character right now", 3, "Warning")
								bk.updateMorphLabel("Waiting for character")
								return _F
							end
							bk.clearVisualObjects()
							bk.clearCoat(ch)
							local bA = ch:FindFirstChild("ZeroMorphTag") or _iw("StringValue")
							bA.Name = "ZeroMorphTag"
							bA.Value = by
							bA.Parent = ch
							if bz.Repo and bz.Folder then
								_tks(function()
									bk.downloadMorphManifestIfNeeded(bz)
									local bB = bk.loadMorphAsset(bz.Folder, "Morph.rbxm")
									if bB and bd.getChar() == ch then
										bk.weldMorphModelToCharacter(bB, ch, _F)
									end
									if aL("MorphCustomSounds", _T) then
										bk.loadMorphAsset(bz.Folder, "Theme.mp3")
									end
									bk.hookModeEndWatcher(ch, bz)
								end)
							end
							if bz.GoldCoat or aL("SkinGoldCoat", _F) then
								bk.applyGoldCoat(ch, bz.CoatColor or aL("SkinGoldCoatColor", _cr(255, 210, 75)))
							end
							if bz.AuraPreset or aL("SkinAuraSwap", _F) then
								bk.applyAura(
									ch,
									bz.AuraPreset or aL("SkinAuraPreset", "Golden Radiance"),
									bz.AuraColor or aL("SkinAuraColor", _cr(255, 200, 60))
								)
							end
							if bz.EmblemText or aL("SkinEmblemSwap", _F) then
								bk.applyEmblem(
									ch,
									bz.EmblemText or aL("SkinEmblemText", "GOLD PRESTIGE"),
									bz.EmblemColor or aL("SkinEmblemColor", _cr(255, 215, 80))
								)
							end
							if bz.IntroPreset or aL("SkinIntroSwap", _F) then
								bk.playIntroEffect(ch, bz.IntroPreset or aL("SkinIntroPreset", "Golden Flash"))
							end
							if aL("SkinScaleOverride", _F) then
								bk.applyCharacterScale(ch, aL("SkinScaleValue", 1.0))
							end
							local bB = be.getLedger()
							bB.SessionSkinsApplied += 1
							bk.updateMorphLabel("Active: " .. by)
							bd.notify("Skins", "Applied skin profile: " .. by, 3, "Success")
							return _T
						end
						function bk.disableSkin(bx)
							if bt then
								_pc(function()
									bt:Disconnect()
								end)
								bt = nil
							end
							local ch = bd.getChar()
							if bo and bo.Parent then
								bo:Destroy()
							end
							bo = nil
							if bq and bq.Parent then
								bq:Destroy()
							end
							bq = nil
							bk.clearVisualObjects()
							if ch then
								local by = ch:FindFirstChild("ZeroMorphTag")
								if by then
									by:Destroy()
								end
								bk.clearCoat(ch)
								bk.setCharacterOriginalVisibility(ch, _F)
								if bx ~= _F and ch:FindFirstChildOfClass("Humanoid") then
									_pc(function()
										ch:BreakJoints()
									end)
								end
							end
							bk.updateMorphLabel("Skin disabled")
							bd.notify("Skins", "Skin disabled, respawning", 3)
						end
						function bk.step(dt)
							if S.Unloaded then
								return
							end
							if aL("SkinFinishSwap", _F) then
								local bx = _tn(be.readStat("Kills"))
								if bx then
									if bu and bx > bu then
										bk.playFinishEffect(nil, aL("SkinFinishPreset", "Gold Shatter"))
									end
									bu = bx
								end
							end
						end
						function bk.installCharacterHooks()
							if bw then
								return
							end
							bw = _T
							aK("Mod04_CharAdded")
							aK("Mod04_CharRemoving")
							if aV then
								aI.Mod04_CharAdded = aV.CharacterAdded:Connect(function(bx)
									task.defer(function()
										_tkw(0.35)
										if S.Unloaded then
											return
										end
										bh.onCharacterAdded()
										if aL("MorphAutoReapply", _T) then
											local by = aL("SkinGoldCoat", _F)
												or aL("SkinAuraSwap", _F)
												or aL("SkinEmblemSwap", _F)
												or aL("SkinIntroSwap", _F)
												or aL("SkinScaleOverride", _F)
												or (bo ~= nil)
											if by then
												bk.applySelectedSkin(aE.SelectedSkin)
											end
										end
									end)
								end)
								aI.Mod04_CharRemoving = aV.CharacterRemoving:Connect(function()
									if bt then
										_pc(function()
											bt:Disconnect()
										end)
										bt = nil
									end
									if bo and bo.Parent then
										bo:Destroy()
									end
									if bq and bq.Parent then
										bq:Destroy()
									end
								end)
							end
						end
						bk.installCharacterHooks()
					end
					do
						if a_ then
							local bm = a_:AddGroupbox("Gold Farm Strategy & Persistence", "coins")
							if not bd.hasControl("GoldFarmStrategy") then
								bm:AddDropdown("GoldFarmStrategy", {
									Text = "Farm Strategy",
									Description = "Cycle characters on death or hold until match/kill milestone",
									Values = { "Death Cycle (Fast)", "Match Completion", "Manual Rotation" },
									Default = aE.GoldFarmStrategy or "Death Cycle (Fast)",
									Callback = function(v)
										if type(v) == "string" then
											aE.GoldFarmStrategy = v
										end
									end,
								})
							end
							if not bd.hasControl("GoldFarmOrder") then
								bm:AddDropdown("GoldFarmOrder", {
									Text = "Pick Order",
									Values = { "Random", "Sequential" },
									Default = aE.GoldFarmOrder or "Random",
									Callback = function(v)
										if type(v) == "string" then
											aE.GoldFarmOrder = v
										end
									end,
								})
							end
							if not bd.hasControl("GoldFarmDelay") then
								bm:AddSlider("GoldFarmDelay", {
									Text = "Cycle Delay (s)",
									Default = aE.GoldFarmDelay or 2.0,
									Min = 0.8,
									Max = 10.0,
									Decimals = 1,
									Callback = function(v)
										aE.GoldFarmDelay = _tn(v) or 2.0
									end,
								})
							end
							if not bd.hasControl("GoldTargetKillsPerChar") then
								bm:AddSlider("GoldTargetKillsPerChar", {
									Text = "Kills Per Character",
									Description = "Used in Match Completion mode before rotating",
									Default = aE.GoldTargetKillsPerChar or 1,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										aE.GoldTargetKillsPerChar = _tn(v) or 1
									end,
								})
							end
							if not bd.hasControl("GoldSkipFarmed") then
								bm:AddToggle("GoldSkipFarmed", {
									Text = "Skip Logged Characters",
									Description = "Skips characters already recorded in gold_skins_log.txt",
									Default = _T,
									Callback = function(v)
										aE.GoldSkipFarmed = v
									end,
								})
							end
							if not bd.hasControl("GoldAutoModeUse") then
								bm:AddToggle("GoldAutoModeUse", {
									Text = "Auto Activate Mode",
									Description = "Fires UseMode while farming",
									Default = _F,
									Callback = function(v)
										aE.GoldAutoModeUse = v
									end,
								})
							end
							if not bd.hasControl("PersistRewardsEnabled") then
								bm:AddToggle("PersistRewardsEnabled", {
									Text = "Persist Rewards & Log",
									Description = "Saves gold_skins_log.txt and rewards_ledger.json",
									Default = _T,
									Callback = function(v)
										aE.PersistRewardsEnabled = v
										if v then
											be.saveGoldSkinsLog()
											be.saveLedger()
										end
									end,
								})
							end
							if not bd.hasControl("RewardWebhookUrl") then
								bm:AddInput("RewardWebhookUrl", {
									Text = "Reward Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aE.RewardWebhookUrl = _ts(v or "")
									end,
								})
							end
							bm:AddButton({
								Text = "Scrape Unlocked Roster",
								Description = "Reads CharacterSelect GUI and refreshes dropdowns",
								Callback = function()
									local bn = bh.refreshCharacterLists()
									bd.notify("Gold Skins", "Refreshed " .. #bn .. " characters", 2)
								end,
							})
							bm:AddButton({
								Text = "Save & Reset Farm Log",
								Description = "Clears logged farmed characters so all rotate again",
								Callback = function()
									be.clearGoldSkinsLog()
									bh.updateStatusText("Cleared gold_skins_log.txt (0 logged)")
									bd.notify("Gold Skins", "Cleared gold_skins_log.txt", 3)
								end,
							})
							aF.StatusLabels.Rewards = bm:AddLabel(be.formatSummaryLine())
						end
						if a_ then
							local bm = a_:AddGroupbox("Auto-Queue, Rematch & Voting", "repeat")
							if not bd.hasControl("AutoCharPickEnabled") then
								bm:AddToggle("AutoCharPickEnabled", {
									Text = "Auto Character Picker",
									Description = "Picks your chosen character whenever CharacterSelect opens",
									Default = _F,
									Callback = function(v)
										aE.AutoCharPickEnabled = v
									end,
								})
							end
							if not bd.hasControl("AutoCharPickName") then
								bm:AddDropdown("AutoCharPickName", {
									Text = "Auto Pick Character",
									Values = a8,
									Default = aE.AutoCharPickName or "PTS Ichigo",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoCharPickName = v
										end
									end,
								})
							end
							if not bd.hasControl("AutoQueueEnabled") then
								bm:AddToggle("AutoQueueEnabled", {
									Text = "Auto Queue",
									Description = "Automatically joins selected queue in lobby",
									Default = _F,
									Callback = function(v)
										aE.AutoQueueEnabled = v
									end,
								})
							end
							if not bd.hasControl("AutoQueueMode") then
								bm:AddDropdown("AutoQueueMode", {
									Text = "Queue Mode",
									Values = {
										"Casual 1v1",
										"Casual 2v2",
										"Casual 3v3",
										"Ranked 1v1",
										"Ranked 2v2",
										"FFA / Public",
									},
									Default = aE.AutoQueueMode or "Casual 1v1",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoQueueMode = v
										end
									end,
								})
							end
							if not bd.hasControl("AutoRematchEnabled") then
								bm:AddToggle("AutoRematchEnabled", {
									Text = "Auto Rematch / Exit",
									Description = "Clicks Rematch or Return to Lobby after match end",
									Default = _F,
									Callback = function(v)
										aE.AutoRematchEnabled = v
									end,
								})
							end
							if not bd.hasControl("AutoRematchMode") then
								bm:AddDropdown("AutoRematchMode", {
									Text = "Post-Match Action",
									Values = { "Rematch", "Return & Requeue" },
									Default = aE.AutoRematchMode or "Rematch",
									Callback = function(v)
										if type(v) == "string" then
											aE.AutoRematchMode = v
										end
									end,
								})
							end
							if not bd.hasControl("AutoVoteMapEnabled") then
								bm:AddToggle("AutoVoteMapEnabled", {
									Text = "Auto Vote Map",
									Default = _F,
									Callback = function(v)
										aE.AutoVoteMapEnabled = v
									end,
								})
							end
							if not bd.hasControl("VoteMapPreference") then
								bm:AddInput("VoteMapPreference", {
									Text = "Preferred Maps",
									Default = "Any",
									Placeholder = "e.g. Dojo, Valley, Any",
									Callback = function(v)
										aE.VoteMapPreference = _ts(v or "Any")
									end,
								})
							end
						end
						if a_ then
							local bm = a_:AddGroupbox("Gold & Legendary Skin Swaps", "sparkles")
							if
								aC
								and aC.Options
								and aC.Options.SelectSkin
								and type(aC.Options.SelectSkin.SetValues) == "function"
							then
								_pc(function()
									aC.Options.SelectSkin:SetValues(bk.getSkinNames())
								end)
							end
							if not bd.hasControl("MorphAutoReapply") then
								bm:AddToggle("MorphAutoReapply", {
									Text = "Auto Reapply on Respawn",
									Default = _T,
									Callback = function(v)
										aE.MorphAutoReapply = v
									end,
								})
							end
							if not bd.hasControl("MorphCustomSounds") then
								bm:AddToggle("MorphCustomSounds", {
									Text = "Preload Morph Audio",
									Default = _T,
									Callback = function(v)
										aE.MorphCustomSounds = v
									end,
								})
							end
							if not bd.hasControl("SkinGoldCoat") then
								bm:AddToggle("SkinGoldCoat", {
									Text = "Gold / Legendary Coat",
									Description = "Applies metallic finish & outline highlight to character",
									Default = _F,
									Callback = function(v)
										aE.SkinGoldCoat = v
										local ch = bd.getChar()
										if v and ch then
											bk.applyGoldCoat(ch, aL("SkinGoldCoatColor", aE.SkinGoldCoatColor))
										elseif ch then
											bk.clearCoat(ch)
										end
									end,
								})
							end
							if not bd.hasControl("SkinGoldCoatColor") then
								bm:AddColorPicker("SkinGoldCoatColor", {
									Text = "Coat Color",
									Default = aE.SkinGoldCoatColor or _cr(255, 210, 75),
									Callback = function(c)
										aE.SkinGoldCoatColor = c
										if aL("SkinGoldCoat", _F) and bd.getChar() then
											bk.applyGoldCoat(bd.getChar(), c)
										end
									end,
								})
							end
							if not bd.hasControl("SkinAuraSwap") then
								bm:AddToggle("SkinAuraSwap", {
									Text = "Aura Swap",
									Default = _F,
									Callback = function(v)
										aE.SkinAuraSwap = v
										local ch = bd.getChar()
										if v and ch then
											bk.applyAura(
												ch,
												aL("SkinAuraPreset", "Golden Radiance"),
												aL("SkinAuraColor", aE.SkinAuraColor)
											)
										elseif ch then
											local bn = bd.getRoot(ch)
											local af = bn and bn:FindFirstChild("ZeroSkinAuraFolder")
											if af then
												af:Destroy()
											end
										end
									end,
								})
							end
							if not bd.hasControl("SkinAuraPreset") then
								bm:AddDropdown("SkinAuraPreset", {
									Text = "Aura Preset",
									Values = {
										"Golden Radiance",
										"Blue Infinity",
										"Crimson Conqueror",
										"Duke Tempest",
										"Regent Abyss",
										"Ferryman Tide",
										"Custom Color",
									},
									Default = aE.SkinAuraPreset or "Golden Radiance",
									Callback = function(v)
										if type(v) == "string" then
											aE.SkinAuraPreset = v
											if aL("SkinAuraSwap", _F) and bd.getChar() then
												bk.applyAura(bd.getChar(), v, aL("SkinAuraColor", aE.SkinAuraColor))
											end
										end
									end,
								})
							end
							if not bd.hasControl("SkinAuraColor") then
								bm:AddColorPicker("SkinAuraColor", {
									Text = "Aura Color",
									Default = aE.SkinAuraColor or _cr(255, 200, 60),
									Callback = function(c)
										aE.SkinAuraColor = c
										if aL("SkinAuraSwap", _F) and bd.getChar() then
											bk.applyAura(bd.getChar(), aL("SkinAuraPreset", "Golden Radiance"), c)
										end
									end,
								})
							end
							if not bd.hasControl("SkinEmblemSwap") then
								bm:AddToggle("SkinEmblemSwap", {
									Text = "Emblem Badge Swap",
									Default = _F,
									Callback = function(v)
										aE.SkinEmblemSwap = v
										local ch = bd.getChar()
										if v and ch then
											bk.applyEmblem(
												ch,
												aL("SkinEmblemText", "GOLD PRESTIGE"),
												aL("SkinEmblemColor", aE.SkinEmblemColor)
											)
										elseif ch then
											local bn = ch:FindFirstChild("Head") or bd.getRoot(ch)
											local eb = bn and bn:FindFirstChild("ZeroSkinEmblem")
											if eb then
												eb:Destroy()
											end
										end
									end,
								})
							end
							if not bd.hasControl("SkinEmblemText") then
								bm:AddInput("SkinEmblemText", {
									Text = "Emblem Title",
									Default = aE.SkinEmblemText or "GOLD PRESTIGE",
									Callback = function(v)
										aE.SkinEmblemText = _ts(v or "GOLD PRESTIGE")
										if aL("SkinEmblemSwap", _F) and bd.getChar() then
											bk.applyEmblem(
												bd.getChar(),
												aE.SkinEmblemText,
												aL("SkinEmblemColor", aE.SkinEmblemColor)
											)
										end
									end,
								})
							end
							if not bd.hasControl("SkinEmblemColor") then
								bm:AddColorPicker("SkinEmblemColor", {
									Text = "Emblem Color",
									Default = aE.SkinEmblemColor or _cr(255, 215, 80),
									Callback = function(c)
										aE.SkinEmblemColor = c
										if aL("SkinEmblemSwap", _F) and bd.getChar() then
											bk.applyEmblem(bd.getChar(), aL("SkinEmblemText", "GOLD PRESTIGE"), c)
										end
									end,
								})
							end
							if not bd.hasControl("SkinIntroSwap") then
								bm:AddToggle("SkinIntroSwap", {
									Text = "Intro Effect Swap",
									Default = _F,
									Callback = function(v)
										aE.SkinIntroSwap = v
									end,
								})
							end
							if not bd.hasControl("SkinIntroPreset") then
								bm:AddDropdown("SkinIntroPreset", {
									Text = "Intro Preset",
									Values = { "Golden Flash", "Monarch Arrival", "Blood Moon", "Blue Domain" },
									Default = aE.SkinIntroPreset or "Golden Flash",
									Callback = function(v)
										if type(v) == "string" then
											aE.SkinIntroPreset = v
										end
									end,
								})
							end
							if not bd.hasControl("SkinFinishSwap") then
								bm:AddToggle("SkinFinishSwap", {
									Text = "Finish Effect Swap",
									Default = _F,
									Callback = function(v)
										aE.SkinFinishSwap = v
									end,
								})
							end
							if not bd.hasControl("SkinFinishPreset") then
								bm:AddDropdown("SkinFinishPreset", {
									Text = "Finish Preset",
									Values = { "Gold Shatter", "Void Collapse", "Crimson Slash" },
									Default = aE.SkinFinishPreset or "Gold Shatter",
									Callback = function(v)
										if type(v) == "string" then
											aE.SkinFinishPreset = v
										end
									end,
								})
							end
							if not bd.hasControl("SkinScaleOverride") then
								bm:AddToggle("SkinScaleOverride", {
									Text = "Character Scale Override",
									Default = _F,
									Callback = function(v)
										aE.SkinScaleOverride = v
										if bd.getChar() then
											bk.applyCharacterScale(bd.getChar(), v and aL("SkinScaleValue", 1.0) or 1.0)
										end
									end,
								})
							end
							if not bd.hasControl("SkinScaleValue") then
								bm:AddSlider("SkinScaleValue", {
									Text = "Scale Multiplier",
									Default = 1.0,
									Min = 0.5,
									Max = 2.0,
									Decimals = 2,
									Callback = function(v)
										aE.SkinScaleValue = _tn(v) or 1.0
										if aL("SkinScaleOverride", _F) and bd.getChar() then
											bk.applyCharacterScale(bd.getChar(), aE.SkinScaleValue)
										end
									end,
								})
							end
							bm:AddButton({
								Text = "Apply Full Skin Swap",
								Callback = function()
									bk.applySelectedSkin(aE.SelectedSkin)
								end,
							})
							bm:AddButton({
								Text = "Preview Intro + Finish FX",
								Callback = function()
									local ch = bd.getChar()
									if ch then
										bk.playIntroEffect(ch, aL("SkinIntroPreset", "Golden Flash"))
										bk.playFinishEffect(nil, aL("SkinFinishPreset", "Gold Shatter"))
									end
								end,
							})
						end
						if a_ then
							local bm = a_:AddGroupbox("AFK World Automation", "moon")
							if not bd.hasControl("AfkWorldAuto") then
								bm:AddToggle("AfkWorldAuto", {
									Text = "AFK World Auto-Farm",
									Description = "Runs anti-idle, orb collection and reward logging in AFK World",
									Default = _F,
									Callback = function(v)
										aE.AfkWorldAuto = v
										if v then
											bi.startAntiAfkTokenLoop()
										end
									end,
								})
							end
							if not bd.hasControl("AfkWorldAutoTeleport") then
								bm:AddToggle("AfkWorldAutoTeleport", {
									Text = "Auto Teleport to AFK World",
									Default = _F,
									Callback = function(v)
										aE.AfkWorldAutoTeleport = v
									end,
								})
							end
							if not bd.hasControl("AfkWorldAntiIdle") then
								bm:AddToggle("AfkWorldAntiIdle", {
									Text = "Anti-AFK Idle Pulse",
									Default = _T,
									Callback = function(v)
										aE.AfkWorldAntiIdle = v
										if v then
											bi.startAntiAfkTokenLoop()
										end
									end,
								})
							end
							if not bd.hasControl("AfkWorldOrbCollect") then
								bm:AddToggle("AfkWorldOrbCollect", {
									Text = "Auto Collect AFK Orbs/Drops",
									Default = _T,
									Callback = function(v)
										aE.AfkWorldOrbCollect = v
									end,
								})
							end
							if not bd.hasControl("AfkWorldCollectRange") then
								bm:AddSlider("AfkWorldCollectRange", {
									Text = "Orb Collect Range",
									Default = 180,
									Min = 25,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										aE.AfkWorldCollectRange = _tn(v) or 180
									end,
								})
							end
							if not bd.hasControl("AfkWorldHopMinutes") then
								bm:AddSlider("AfkWorldHopMinutes", {
									Text = "AFK Rejoin/Hop (min, 0=Off)",
									Default = 0,
									Min = 0,
									Max = 120,
									Decimals = 0,
									Callback = function(v)
										aE.AfkWorldHopMinutes = _tn(v) or 0
									end,
								})
							end
							aF.StatusLabels.AfkWorld = bm:AddLabel("AFK World idle")
						end
						if ba then
							local bm = ba:AddGroupbox("World Teleporter", "compass")
							if not bd.hasControl("WorldTP") then
								bm:AddDropdown("WorldTP", {
									Text = "Target World",
									Description = "Which world to go to",
									Values = bi.getWorldNames(),
									Default = aE.WorldTP or "Afk World",
									Callback = function(v)
										if type(v) == "string" then
											aE.WorldTP = v
										end
									end,
								})
							end
							bm:AddButton({
								Text = "Teleport to World",
								Description = "Teleports to the selected ABA place",
								Callback = function()
									bi.teleportToPlace(aL("WorldTP", "Afk World"))
								end,
							})
						end
					end
					do
						local bm = 0
						_tin(S.StepHooks, {
							name = "Mod04_GoldFarmStep",
							fn = function(dt)
								bh.step(dt)
								local bn = os.clock()
								if bn - bm >= 1.5 then
									bm = bn
									if
										aF.StatusLabels.Rewards
										and type(aF.StatusLabels.Rewards.SetText) == "function"
									then
										_pc(function()
											aF.StatusLabels.Rewards:SetText(be.formatSummaryLine())
										end)
									end
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod04_AfkWorldStep",
							fn = function(dt)
								bi.step(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod04_AutoQueueStep",
							fn = function(dt)
								bj.step(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod04_SkinStep",
							fn = function(dt)
								bk.step(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							aK("Mod04_PlayerGuiAdded")
							aK("Mod04_HudChildAdded")
							aK("Mod04_TeleportInitFailed")
							aK("Mod04_AfkIdled")
							aK("Mod04_CharAdded")
							aK("Mod04_CharRemoving")
							be.saveGoldSkinsLog()
							be.saveLedger()
							bk.disableSkin(_F)
						end)
						bi.initTeleportHooks()
						be.restoreTeleportStateIfRecent()
						bc.Util = bd
						bc.Persistence = be
						bc.HudBridge = bg
						bc.GoldFarm = bh
						bc.AfkWorld = bi
						bc.AutoQueue = bj
						bc.SkinEngine = bk
						bc.GetCatalog = function()
							return a9
						end
						bc.ApplySkin = bk.applySelectedSkin
						bc.DisableSkin = bk.disableSkin
						bc.PickCharacter = bg.pickCharacterRemote
						bc.TeleportWorld = bi.teleportToPlace
						bc.RefreshRoster = bh.refreshCharacterLists
						bc.GetFarmSummary = be.formatSummaryLine
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					if type(aB) ~= "table" then
						return
					end
					local aC = aB.Library
					local aD = aB.Window
					local aE = aB.Tabs or {}
					local S = aB.S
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
					S.Saved = S.Saved or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					aB.S = S
					local aF = aB.State or S.State
					local aG = aB.Helpers or {}
					local aH = aB.Visuals or {}
					local aI = aB.Servers or {}
					local aJ = aB.VisualsExt or {}
					aB.Helpers = aG
					aB.Visuals = aH
					aB.Servers = aI
					aB.VisualsExt = aJ
					local aK = aB.safeCall
						or function(aL, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aM, aN = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:ABA:Mod05] " .. _ts(aL) .. ": " .. _ts(aM))
							end
							return ok, aM, aN
						end
					local function aL(aM)
						if game and type(game.GetService) == "function" then
							local ok, aN = _pc(game.GetService, game, aM)
							if ok then
								return aN
							end
						end
						return nil
					end
					local aM = aB.Players or aL("Players")
					local aN = aB.RunService or aL("RunService")
					local aO = aB.TeleportService or aL("TeleportService")
					local aP = aB.HttpService or aL("HttpService")
					local aQ = aB.VirtualUser or aL("VirtualUser")
					local aR = aB.VirtualInputManager or aL("VirtualInputManager")
					local aS = aB.UserInputService or aL("UserInputService")
					local aT = aB.Lighting or aL("Lighting")
					local aU = aB.GuiService or aL("GuiService")
					local aV = aL("TweenService")
					local aW = aL("CoreGui")
					local aX = aL("CollectionService")
					local aY = aL("Stats")
					local aZ = aB.LocalPlayer or (aM and aM.LocalPlayer)
					local a0 = aB.MAIN_PLACE_ID or 1458767429
					local a1 = aB.AFK_WORLD_PLACE_ID or 5411459567
					local M5 = S.State.Mod05
					if type(M5) ~= "table" then
						M5 = {}
						S.State.Mod05 = M5
					end
					M5.Connections = M5.Connections or {}
					M5.EspConns = M5.EspConns or {}
					M5.HudConns = M5.HudConns or {}
					M5.RemovalConns = M5.RemovalConns or {}
					M5.EspCache = M5.EspCache or {}
					M5.EspWhitelist = M5.EspWhitelist or {}
					M5.SpecialEvaluators = M5.SpecialEvaluators or {}
					M5.SpecialTagsActive = M5.SpecialTagsActive or _F
					M5.HudCache = M5.HudCache or {}
					M5.HudDrawings = M5.HudDrawings or {}
					M5.HudMoveTags = M5.HudMoveTags or {}
					M5.SavedCanCollide = M5.SavedCanCollide or {}
					M5.SavedLighting = M5.SavedLighting or {}
					M5.SavedAtmosphere = M5.SavedAtmosphere or {}
					M5.SavedPostEffects = M5.SavedPostEffects or {}
					M5.SavedDecalTrans = M5.SavedDecalTrans or {}
					M5.SavedParticleEnabled = M5.SavedParticleEnabled or {}
					M5.SavedBoundsCollide = M5.SavedBoundsCollide or {}
					M5.SavedCamera = M5.SavedCamera or {}
					M5.DecalApplied = M5.DecalApplied or {}
					M5.StaffAlerted = M5.StaffAlerted or {}
					M5.LegacyAlerted = M5.LegacyAlerted or {}
					M5.StreamerAliases = M5.StreamerAliases or {}
					M5.RecentServers = M5.RecentServers or {}
					M5.ServerLookup = M5.ServerLookup or {}
					M5.ServerEntries = M5.ServerEntries or {}
					M5.FontCache = M5.FontCache or {}
					M5.Fly = M5.Fly or { active = _F, cframe = nil, speed = 80 }
					M5.Speed = M5.Speed or { active = _F, value = 32, antiSlow = _T }
					M5.Freecam = M5.Freecam or { active = _F, navSpeed = 1, yaw = 0, pitch = 0, currentCF = nil }
					M5.Spectate = M5.Spectate or { active = _F, targetName = "", lastCheck = 0 }
					M5.FpsMeter = M5.FpsMeter or { fps = 60, frameCount = 0, lastSample = 0, drawing = nil }
					M5.WebhookBucket = M5.WebhookBucket or { used = {}, perMinute = 10, readyAt = 0 }
					M5.AfkState = M5.AfkState or { gen = 0, active = _F }
					M5.AntiKick = M5.AntiKick or { hooked = _F, origNamecall = nil }
					M5.FocusCap = M5.FocusCap or { focused = _T, fg = 0, bg = 15, bgRender = _F }
					M5.Holders = M5.Holders or {}
					M5.Labels = M5.Labels or {}
					local a2 = {}
					do
						function a2.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function a2.unixTime()
							if type(os) == "table" and type(os.time) == "function" then
								return os.time()
							end
							return 0
						end
						function a2.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return aL("Workspace")
						end
						function a2.getCamera()
							local ws = a2.getWorkspace()
							return ws and ws.CurrentCamera or nil
						end
						function a2.getChar(a3)
							local a4 = a3 or aZ
							if not a4 then
								return nil
							end
							return a4.Character
						end
						function a2.getHum(a3)
							local ch = a3 or a2.getChar()
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function a2.getRoot(a3)
							local ch = a3 or a2.getChar()
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
						end
						function a2.getPlayerGui(a3)
							local a4 = a3 or aZ
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							return a4:FindFirstChild("PlayerGui")
						end
						function a2.getBackpack(a3)
							local a4 = a3 or aZ
							if not a4 or type(a4.FindFirstChild) ~= "function" then
								return nil
							end
							return a4:FindFirstChild("Backpack")
						end
						function a2.isTyping()
							if aS and type(aS.GetFocusedTextBox) == "function" then
								local ok, tb = _pc(aS.GetFocusedTextBox, aS)
								return ok and tb ~= nil
							end
							return _F
						end
						function a2.getFlag(a3, a4)
							if type(aF) == "table" and aF[a3] ~= nil then
								return aF[a3]
							end
							if type(aB.getFlag) == "function" then
								local v = aB.getFlag(a3, nil)
								if v ~= nil then
									return v
								end
							end
							if aC then
								if type(aC.Toggles) == "table" and aC.Toggles[a3] ~= nil then
									local t = aC.Toggles[a3]
									if type(t) == "table" and t.Value ~= nil then
										return t.Value
									end
									if type(t) == "boolean" then
										return t
									end
								end
								if type(aC.Flags) == "table" and aC.Flags[a3] ~= nil then
									local f = aC.Flags[a3]
									if type(f) == "table" and f.Value ~= nil then
										return f.Value
									end
									return f
								end
								if type(aC.Options) == "table" and aC.Options[a3] ~= nil then
									local o = aC.Options[a3]
									if type(o) == "table" and o.Value ~= nil then
										return o.Value
									end
								end
							end
							return a4
						end
						function a2.setFlag(a3, a4)
							if type(aF) == "table" then
								aF[a3] = a4
							end
							if aC and type(aC.Options) == "table" then
								local a5 = aC.Options[a3]
								if type(a5) == "table" then
									if type(a5.SetValue) == "function" and a5.Value ~= a4 then
										_pc(a5.SetValue, a5, a4)
									else
										a5.Value = a4
									end
								end
							end
						end
						function a2.notify(a3, a4, a5, a6)
							if a2.getFlag("StreamerHideNotifs", _F) then
								return
							end
							if aC and type(aC.Notify) == "function" then
								_pc(
									aC.Notify,
									aC,
									{
										Title = _ts(a3 or "Katalyst"),
										Description = _ts(a4 or ""),
										Time = _tn(a5) or 3,
										Type = a6 or "Info",
									}
								)
							end
						end
						function a2.trackConn(a3, a4)
							if a3 then
								_tin(a4 or M5.Connections, a3)
							end
							return a3
						end
						function a2.disconnectList(a3)
							if type(a3) ~= "table" then
								return
							end
							for i = #a3, 1, -1 do
								local c = a3[i]
								a3[i] = nil
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
						end
						function a2.hasDrawing()
							local ok, a3 = _pc(function()
								return Drawing ~= nil and type(Drawing.new) == "function"
							end)
							return ok and a3 == _T
						end
						function a2.createDrawing(a3, a4)
							if not a2.hasDrawing() then
								return nil
							end
							local ok, a5 = _pc(Drawing.new, a3)
							if not ok or not a5 then
								return nil
							end
							if type(a4) == "table" then
								for k, v in _pr(a4) do
									_pc(function()
										a5[k] = v
									end)
								end
							end
							return a5
						end
						function a2.removeDrawing(a3)
							if not a3 then
								return
							end
							_pc(function()
								if type(a3.Remove) == "function" then
									a3:Remove()
								elseif type(a3.Destroy) == "function" then
									a3:Destroy()
								end
							end)
						end
						function a2.getGuiMount()
							if type(gethui) == "function" then
								local ok, h = _pc(gethui)
								if ok and h then
									return h
								end
							end
							if aW then
								local ok = _pc(function()
									local a3 = _iw("Folder")
									a3.Parent = aW
									a3:Destroy()
								end)
								if ok then
									return aW
								end
							end
							return a2.getPlayerGui()
						end
						function a2.ensureFolders()
							if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
								return
							end
							for _, a3 in _ip({
								"KatalystHub",
								"KatalystHub/ABA",
								"KatalystHub/assets",
								"KatalystHub/assets/fonts",
							}) do
								local a4, a5 = _pc(isfolder, a3)
								if a4 and not a5 then
									_pc(makefolder, a3)
								end
							end
						end
						function a2.safeReadFile(a3)
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return nil
							end
							local a4, a5 = _pc(isfile, a3)
							if not a4 or not a5 then
								return nil
							end
							local a6, a7 = _pc(readfile, a3)
							if a6 and type(a7) == "string" then
								return a7
							end
							return nil
						end
						function a2.safeWriteFile(a3, a4)
							if type(writefile) ~= "function" then
								return _F
							end
							a2.ensureFolders()
							local ok = _pc(writefile, a3, _ts(a4 or ""))
							return ok
						end
						function a2.httpRequest(a3)
							if type(a3) ~= "table" or type(a3.Url) ~= "string" then
								return _F, nil
							end
							local fn = nil
							if type(request) == "function" then
								fn = request
							elseif type(http_request) == "function" then
								fn = http_request
							elseif type(syn) == "table" and type(syn.request) == "function" then
								fn = syn.request
							elseif type(http) == "table" and type(http.request) == "function" then
								fn = http.request
							end
							if type(fn) == "function" then
								local ok, a4 = _pc(fn, a3)
								if ok and type(a4) == "table" then
									return _T, a4
								end
							end
							if
								(a3.Method == nil or a3.Method == "GET")
								and game
								and type(game.HttpGet) == "function"
							then
								local a4, a5 = _pc(game.HttpGet, game, a3.Url)
								if a4 and type(a5) == "string" then
									return _T, { StatusCode = 200, Body = a5 }
								end
							end
							return _F, nil
						end
						function a2.isTeammate(a3)
							if not a3 or not aZ or a3 == aZ then
								return _F
							end
							if aZ.Team and a3.Team then
								return aZ.Team == a3.Team
							end
							return _F
						end
						function a2.getOtherPlayerNames()
							local a3 = { "-- None --" }
							if not aM then
								return a3
							end
							for _, a4 in _ip(aM:GetPlayers()) do
								if a4 ~= aZ then
									_tin(a3, a4.Name)
								end
							end
							return a3
						end
						function a2.createObject(a3, a4)
							local a5 = _iw(a3)
							if type(a4) == "table" then
								local a6 = a4.Parent
								for k, v in _pr(a4) do
									if k ~= "Parent" then
										_pc(function()
											a5[k] = v
										end)
									end
								end
								if a6 ~= nil then
									a5.Parent = a6
								end
							end
							return a5
						end
						function a2.hasOptionOrToggle(a3)
							if not aC then
								return _F
							end
							if type(aC.Options) == "table" and aC.Options[a3] ~= nil then
								return _T
							end
							if type(aC.Toggles) == "table" and aC.Toggles[a3] ~= nil then
								return _T
							end
							return _F
						end
						function a2.addMissingToggle(a3, a4, a5)
							if a3 and not a2.hasOptionOrToggle(a4) and type(a3.AddToggle) == "function" then
								return a3:AddToggle(a4, a5)
							end
							return nil
						end
						function a2.addMissingSlider(a3, a4, a5)
							if a3 and not a2.hasOptionOrToggle(a4) and type(a3.AddSlider) == "function" then
								return a3:AddSlider(a4, a5)
							end
							return nil
						end
						function a2.addMissingDropdown(a3, a4, a5)
							if a3 and not a2.hasOptionOrToggle(a4) and type(a3.AddDropdown) == "function" then
								return a3:AddDropdown(a4, a5)
							end
							return nil
						end
						function a2.addMissingInput(a3, a4, a5)
							if a3 and not a2.hasOptionOrToggle(a4) and type(a3.AddInput) == "function" then
								return a3:AddInput(a4, a5)
							end
							return nil
						end
						function a2.addMissingColorPicker(a3, a4, a5)
							if a3 and not a2.hasOptionOrToggle(a4) and type(a3.AddColorPicker) == "function" then
								return a3:AddColorPicker(a4, a5)
							end
							return nil
						end
						function a2.bindOnChanged(a3, fn)
							if not aC or type(aC.Options) ~= "table" or type(fn) ~= "function" then
								return
							end
							local a4 = aC.Options[a3]
							if type(a4) == "table" and type(a4.OnChanged) == "function" then
								a4:OnChanged(fn)
							end
						end
						local a3 =
							{ UNKNOWN = 1, NULL = 2, RBXASSET = 3, RBXTEMP = 4, RBXASSETID = 5, HTTP = 6, FILE = 7, RBXTHUMB = 8 }
						function a2.classifyAsset(a4)
							if type(a4) ~= "string" or #a4 == 0 then
								return a3.NULL
							end
							local a5 = _slw(a4)
							if a5:find("^rbxassetid://") or a4:match("^%d+$") then
								return a3.RBXASSETID
							elseif a5:find("^rbxasset://") then
								return a3.RBXASSET
							elseif a5:find("^rbxtemp://") then
								return a3.RBXTEMP
							elseif a5:find("^rbxthumb://") then
								return a3.RBXTHUMB
							elseif a5:find("^https?://") then
								return a3.HTTP
							elseif a5:find("%.ttf$") or a5:find("%.png$") or a5:find("%.ogg$") or a5:find("%.mp3$") then
								return a3.FILE
							end
							return a3.UNKNOWN
						end
						function a2.normalizeAsset(a4)
							local a5 = a2.classifyAsset(a4)
							if a5 == a3.RBXASSETID and a4:match("^%d+$") then
								return "rbxassetid://" .. a4
							end
							if a5 == a3.FILE and type(getcustomasset) == "function" and type(isfile) == "function" then
								local a6, ex = _pc(isfile, a4)
								if a6 and ex then
									local a7, a8 = _pc(getcustomasset, a4)
									if a7 and a8 then
										return a8
									end
								end
							end
							return a4
						end
						local a4 = {
							["JetBrains Mono"] = {
								file = "JetBrainsMono-Medium.ttf",
								url = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
							},
							["Poppins"] = {
								file = "Poppins-Medium.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/poppins/Poppins-Medium.ttf",
							},
							["Space Mono"] = {
								file = "SpaceMono-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/spacemono/SpaceMono-Regular.ttf",
							},
							["IBM Plex Mono"] = {
								file = "IBMPlexMono-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/ibmplexmono/IBMPlexMono-Regular.ttf",
							},
							["Fira Sans"] = {
								file = "FiraSans-Medium.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/firasans/FiraSans-Medium.ttf",
							},
							["Rajdhani"] = {
								file = "Rajdhani-Medium.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/rajdhani/Rajdhani-Medium.ttf",
							},
							["Chakra Petch"] = {
								file = "ChakraPetch-Medium.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/chakrapetch/ChakraPetch-Medium.ttf",
							},
							["Orbitron"] = {
								file = "Orbitron.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf",
							},
							["VT323"] = {
								file = "VT323-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/vt323/VT323-Regular.ttf",
							},
							["Minecraftia"] = {
								file = "Minecraftia-Regular.ttf",
								url = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
							},
							["Cutive Mono"] = {
								file = "CutiveMono-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/cutivemono/CutiveMono-Regular.ttf",
							},
							["Arimo"] = {
								file = "Arimo-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/apache/arimo/Arimo%5Bwght%5D.ttf",
							},
							["Lato"] = {
								file = "Lato-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/lato/Lato-Regular.ttf",
							},
							["Anonymous Pro"] = {
								file = "AnonymousPro-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/anonymouspro/AnonymousPro-Regular.ttf",
							},
							["Ubuntu Mono"] = {
								file = "UbuntuMono-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ufl/ubuntumono/UbuntuMono-Regular.ttf",
							},
							["Courier Prime"] = {
								file = "CourierPrime-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-Regular.ttf",
							},
							["Share Tech Mono"] = {
								file = "ShareTechMono-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/sharetechmono/ShareTechMono-Regular.ttf",
							},
						}
						a2.FONT_NAMES = {
							"JetBrains Mono",
							"Code",
							"GothamBold",
							"SourceSansBold",
							"Poppins",
							"Space Mono",
							"IBM Plex Mono",
							"Fira Sans",
							"Rajdhani",
							"Chakra Petch",
							"Orbitron",
							"VT323",
							"Minecraftia",
							"Cutive Mono",
							"Arimo",
							"Lato",
							"Anonymous Pro",
							"Ubuntu Mono",
							"Courier Prime",
							"Share Tech Mono",
						}
						function a2.resolveFont(a5, a6)
							local a7 = _ts(a5 or "JetBrains Mono")
							if M5.FontCache[a7] ~= nil then
								return M5.FontCache[a7]
							end
							local a8 = {
								Code = Enum.Font.Code,
								GothamBold = Enum.Font.GothamBold,
								SourceSansBold = Enum.Font.SourceSansBold,
							}
							if a8[a7] then
								local a9, a_ = _pc(Font.fromEnum, a8[a7])
								if a9 and a_ then
									M5.FontCache[a7] = a_
									return a_
								end
							end
							local a9 = a4[a7]
							if a9 and type(getcustomasset) == "function" and type(isfile) == "function" and aP then
								local a_ = "KatalystHub/assets/fonts/" .. a9.file
								local ba = "KatalystHub/assets/fonts/" .. a7:gsub("%s+", "") .. ".font"
								if a7 == "JetBrains Mono" and isfile("KatalystHub/assets/JetBrainsMono-Medium.ttf") then
									a_ = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
									ba = "KatalystHub/assets/JetBrainsMono.font"
								end
								if not isfile(a_) and a6 then
									local bc, bd = a2.httpRequest({ Url = a9.url, Method = "GET" })
									if bc and type(bd) == "table" and type(bd.Body) == "string" and #bd.Body > 128 then
										a2.safeWriteFile(a_, bd.Body)
									end
								end
								if isfile(a_) then
									local bc, bd = _pc(getcustomasset, a_)
									if bc and bd then
										local be = aP:JSONEncode({
											name = a7,
											faces = { { name = "Medium", weight = 500, style = "normal", assetId = bd } },
										})
										a2.safeWriteFile(ba, be)
										local bg, bh = _pc(getcustomasset, ba)
										if bg and bh and Font and type(Font.new) == "function" then
											local bi, bj =
												_pc(Font.new, bh, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if bi and bj then
												M5.FontCache[a7] = bj
												return bj
											end
										end
									end
								end
							end
							local a_ = Font.fromEnum(Enum.Font.Code)
							M5.FontCache[a7] = a_
							return a_
						end
					end
					local a3 = {}
					do
						function a3.isEnabled()
							return a2.getFlag("StreamerMode", _F) == _T
						end
						function a3.getAlias(a4)
							if not a4 then
								return "Player"
							end
							if not a3.isEnabled() then
								return a4.Name
							end
							if a4 == aZ then
								return "You"
							end
							local a5 = M5.StreamerAliases[a4]
							if not a5 then
								local a6 = 0
								for _ in _pr(M5.StreamerAliases) do
									a6 += 1
								end
								a5 = "Fighter_" .. _ts(a6 + 1)
								M5.StreamerAliases[a4] = a5
							end
							return a5
						end
						function a3.applyHudMasking()
							local a4 = a3.isEnabled()
							local a5 = a2.getPlayerGui()
							if not a5 or not aZ then
								return
							end
							local a6 = aZ.Name
							local a7 = aZ.DisplayName
							for _, a8 in _ip(a5:GetDescendants()) do
								if a8:IsA("TextLabel") or a8:IsA("TextButton") then
									local a9 = a8.Text
									if type(a9) == "string" and #a9 > 0 then
										if a4 then
											if a9:find(a6, 1, _T) or a9:find(a7, 1, _T) then
												if a8:GetAttribute("ZeroOrigText") == nil then
													a8:SetAttribute("ZeroOrigText", a9)
												end
												local a_ = a9:gsub(a6, "You")
												if a7 ~= a6 then
													a_ = a_:gsub(a7, "You")
												end
												if a8.Text ~= a_ then
													a8.Text = a_
												end
											end
										else
											local a_ = a8:GetAttribute("ZeroOrigText")
											if type(a_) == "string" then
												a8.Text = a_
												a8:SetAttribute("ZeroOrigText", nil)
											end
										end
									end
								end
							end
						end
					end
					local a4 = {}
					do
						local function a5()
							if M5.Holders.PlayerEspGui and M5.Holders.PlayerEspGui.Parent then
								return M5.Holders.PlayerEspGui
							end
							local a6 = a2.getGuiMount()
							if not a6 then
								return nil
							end
							local a7 = a2.createObject(
								"ScreenGui",
								{
									Name = "KatalystHub_ABA_PlayerESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = a6,
								}
							)
							M5.Holders.PlayerEspGui = a7
							return a7
						end
						function a4.setWhitelistRaw(a6)
							table.clear(M5.EspWhitelist)
							for a7 in _ts(a6 or ""):gmatch("[^,]+") do
								local a8 = a7:match("^%s*(.-)%s*$"):lower()
								if a8 ~= "" then
									M5.EspWhitelist[a8] = _T
								end
							end
						end
						function a4.isWhitelisted(a6)
							if not a6 then
								return _F
							end
							return M5.EspWhitelist[_slw(a6.Name)] == _T
						end
						function a4.initDrawingObjects(a6)
							local a7 = a6.Objects
							if not a2.hasDrawing() then
								return
							end
							a7.BoxOutline = a2.createDrawing(
								"Square",
								{ Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), Visible = _F, ZIndex = 1 }
							)
							a7.Box = a2.createDrawing(
								"Square",
								{
									Thickness = 1.4,
									Filled = _F,
									Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
									Visible = _F,
									ZIndex = 2,
								}
							)
							a7.BoxFill = a2.createDrawing(
								"Square",
								{
									Filled = _T,
									Transparency = 0.2,
									Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
									Visible = _F,
									ZIndex = 0,
								}
							)
							a7.BoxGlow = a2.createDrawing(
								"Square",
								{
									Thickness = 4,
									Filled = _F,
									Transparency = 0.25,
									Color = a2.getFlag("BoxTopColor", _cr(115, 195, 255)),
									Visible = _F,
									ZIndex = 1,
								}
							)
							a7.Corners = {}
							for i = 1, 8 do
								a7.Corners[i] = a2.createDrawing(
									"Line",
									{
										Thickness = 1.6,
										Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
										Visible = _F,
										ZIndex = 2,
									}
								)
							end
							a7.Edges3D = {}
							for i = 1, 12 do
								a7.Edges3D[i] = a2.createDrawing(
									"Line",
									{
										Thickness = 1.3,
										Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
										Visible = _F,
										ZIndex = 2,
									}
								)
							end
							a7.HpBg = a2.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(16, 16, 20), Visible = _F, ZIndex = 2 }
							)
							a7.HpFill = a2.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(85, 235, 125), Visible = _F, ZIndex = 3 }
							)
							a7.NameText = a2.createDrawing(
								"Text",
								{
									Center = _T,
									Outline = _T,
									Size = 14,
									Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
									Visible = _F,
									ZIndex = 4,
								}
							)
							a7.BottomText = a2.createDrawing(
								"Text",
								{ Center = _T, Outline = _T, Size = 13, Color = _cr(220, 225, 235), Visible = _F, ZIndex = 4 }
							)
							a7.Tracer = a2.createDrawing(
								"Line",
								{
									Thickness = 1.2,
									Color = a2.getFlag("PlayerESPColor", _cr(115, 195, 255)),
									Visible = _F,
									ZIndex = 1,
								}
							)
						end
						function a4.initGuiObjects(a6)
							if a2.getFlag("StreamProofESP", _F) then
								return
							end
							local a7 = a5()
							if not a7 then
								return
							end
							local a8 = a6.Objects
							local a9 = a2.createObject(
								"Frame",
								{
									Parent = a7,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.TargetHolder = a9
							a8.TopHolder = a2.createObject(
								"Frame",
								{
									Parent = a9,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.BottomHolder = a2.createObject(
								"Frame",
								{
									Parent = a9,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.LeftHolder = a2.createObject(
								"Frame",
								{
									Parent = a9,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							a8.RightHolder = a2.createObject(
								"Frame",
								{
									Parent = a9,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							a8.TopTextHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.BottomTextHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.BottomHolder,
									LayoutOrder = 1,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.LeftTextHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.RightTextHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a8.LeftBarHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							a8.BottomBarHolder = a2.createObject(
								"Frame",
								{
									Parent = a8.BottomHolder,
									LayoutOrder = 0,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.LeftTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.RightTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.LeftBarHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 5),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.BottomBarHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 4),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.TopHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{ Parent = a8.BottomHolder, Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.LeftHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject(
								"UIListLayout",
								{
									Parent = a8.RightHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							a2.createObject("UIPadding", { Parent = a8.TopTextHolder, PaddingBottom = UDim.new(0, 0) })
							local a_ = a2.resolveFont(a2.getFlag("EspFont", "JetBrains Mono"), _F)
							a8.GuiNameLabel = a2.createObject(
								"TextLabel",
								{
									Parent = a8.TopTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = a_,
									TextSize = 13,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Text = "",
								}
							)
							a8.GuiInfoLabel = a2.createObject(
								"TextLabel",
								{
									Parent = a8.BottomTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = a_,
									TextSize = 12,
									TextColor3 = _cr(220, 225, 235),
									TextStrokeTransparency = 0.25,
									Text = "",
								}
							)
						end
						function a4.setFont(a6)
							local a7 = a2.resolveFont(a6, _T)
							if not a7 then
								return _F
							end
							for _, a8 in _pr(M5.EspCache) do
								if type(a8) == "table" and type(a8.Objects) == "table" then
									if a8.Objects.GuiNameLabel then
										_pc(function()
											a8.Objects.GuiNameLabel.FontFace = a7
										end)
									end
									if a8.Objects.GuiInfoLabel then
										_pc(function()
											a8.Objects.GuiInfoLabel.FontFace = a7
										end)
									end
								end
							end
							return _T
						end
						function a4.hideEntry(a6)
							if type(a6) ~= "table" or type(a6.Objects) ~= "table" then
								return
							end
							local a7 = a6.Objects
							if a7.BoxOutline then
								a7.BoxOutline.Visible = _F
							end
							if a7.Box then
								a7.Box.Visible = _F
							end
							if a7.BoxFill then
								a7.BoxFill.Visible = _F
							end
							if a7.BoxGlow then
								a7.BoxGlow.Visible = _F
							end
							if a7.HpBg then
								a7.HpBg.Visible = _F
							end
							if a7.HpFill then
								a7.HpFill.Visible = _F
							end
							if a7.NameText then
								a7.NameText.Visible = _F
							end
							if a7.BottomText then
								a7.BottomText.Visible = _F
							end
							if a7.Tracer then
								a7.Tracer.Visible = _F
							end
							if type(a7.Corners) == "table" then
								for _, ln in _ip(a7.Corners) do
									if ln then
										ln.Visible = _F
									end
								end
							end
							if type(a7.Edges3D) == "table" then
								for _, ln in _ip(a7.Edges3D) do
									if ln then
										ln.Visible = _F
									end
								end
							end
							if a7.Highlight and a7.Highlight.Parent then
								a7.Highlight.Enabled = _F
							end
							if a7.TargetHolder and a7.TargetHolder.Parent then
								a7.TargetHolder.Visible = _F
							end
						end
						function a4.destroyEntry(a6)
							local a7 = M5.EspCache[a6]
							if type(a7) ~= "table" then
								return
							end
							M5.EspCache[a6] = nil
							a2.disconnectList(a7.Conns)
							local a8 = a7.Objects or {}
							a2.removeDrawing(a8.BoxOutline)
							a2.removeDrawing(a8.Box)
							a2.removeDrawing(a8.BoxFill)
							a2.removeDrawing(a8.BoxGlow)
							a2.removeDrawing(a8.HpBg)
							a2.removeDrawing(a8.HpFill)
							a2.removeDrawing(a8.NameText)
							a2.removeDrawing(a8.BottomText)
							a2.removeDrawing(a8.Tracer)
							if type(a8.Corners) == "table" then
								for _, ln in _ip(a8.Corners) do
									a2.removeDrawing(ln)
								end
							end
							if type(a8.Edges3D) == "table" then
								for _, ln in _ip(a8.Edges3D) do
									a2.removeDrawing(ln)
								end
							end
							if a8.Highlight and a8.Highlight.Parent then
								_pc(a8.Highlight.Destroy, a8.Highlight)
							end
							if a8.TargetHolder and a8.TargetHolder.Parent then
								_pc(a8.TargetHolder.Destroy, a8.TargetHolder)
							end
						end
						function a4.clearAll()
							local a6 = {}
							for k in _pr(M5.EspCache) do
								_tin(a6, k)
							end
							for _, k in _ip(a6) do
								a4.destroyEntry(k)
							end
							if M5.Holders.PlayerEspGui and M5.Holders.PlayerEspGui.Parent then
								_pc(M5.Holders.PlayerEspGui.Destroy, M5.Holders.PlayerEspGui)
							end
							M5.Holders.PlayerEspGui = nil
						end
						function a4.bindCharacter(a6, a7)
							if not a6 or not a7 then
								return
							end
							a2.disconnectList(a6.CharConns)
							a6.CharConns = {}
							a6.Character = a7
							a6.RootPart = a7:FindFirstChild("HumanoidRootPart") or a7.PrimaryPart
							a6.Humanoid = a7:FindFirstChildOfClass("Humanoid")
							a6.Alive = a6.Humanoid ~= nil and a6.Humanoid.Health > 0
							a6.Health = a6.Humanoid and a6.Humanoid.Health or 0
							a6.MaxHealth = a6.Humanoid and a6.Humanoid.MaxHealth or 100
							a6.CurrentTool = nil
							local a8 = a7:FindFirstChildOfClass("Tool")
							if a8 then
								a6.CurrentTool = a8.Name
							end
							if a6.Humanoid then
								if a6.Humanoid.HealthChanged then
									a2.trackConn(
										a6.Humanoid.HealthChanged:Connect(function(hp)
											a6.Health = hp
											a6.MaxHealth = a6.Humanoid and a6.Humanoid.MaxHealth or 100
											a6.Alive = hp > 0
										end),
										a6.CharConns
									)
								end
								if a6.Humanoid.Died then
									a2.trackConn(
										a6.Humanoid.Died:Connect(function()
											a6.Alive = _F
										end),
										a6.CharConns
									)
								end
							end
							if a7.ChildAdded then
								a2.trackConn(
									a7.ChildAdded:Connect(function(ch)
										if ch:IsA("Tool") then
											a6.CurrentTool = ch.Name
										elseif ch.Name == "HumanoidRootPart" then
											a6.RootPart = ch
										elseif ch:IsA("Humanoid") then
											a6.Humanoid = ch
										end
									end),
									a6.CharConns
								)
							end
							if a7.ChildRemoved then
								a2.trackConn(
									a7.ChildRemoved:Connect(function(ch)
										if ch:IsA("Tool") and a6.CurrentTool == ch.Name then
											local a9 = a7:FindFirstChildOfClass("Tool")
											a6.CurrentTool = a9 and a9.Name or nil
										end
									end),
									a6.CharConns
								)
							end
						end
						function a4.addTarget(a6)
							if not a6 then
								return nil
							end
							if a6 == aZ and not a2.getFlag("ShowLocalESP", _F) then
								return nil
							end
							if M5.EspCache[a6] then
								return M5.EspCache[a6]
							end
							local a7 = a2.getFlag("PlayerESPColor", _cr(115, 195, 255))
							local a8 = {
								Player = a6,
								Objects = {},
								Conns = {},
								CharConns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Health = 0,
								MaxHealth = 100,
								CurrentTool = nil,
								Alive = _F,
								CustomGradTop = a7,
								CustomGradBot = a7,
								Cfg = nil,
							}
							a4.initDrawingObjects(a8)
							a4.initGuiObjects(a8)
							M5.EspCache[a6] = a8
							if _tf(a6) == "Instance" and a6:IsA("Player") then
								if a6.CharacterAdded then
									a2.trackConn(
										a6.CharacterAdded:Connect(function(ch)
											if not S.Unloaded then
												task.defer(a4.bindCharacter, a8, ch)
											end
										end),
										a8.Conns
									)
								end
								if a6.Character then
									task.defer(a4.bindCharacter, a8, a6.Character)
								end
							elseif type(a6) == "table" and a6.Character then
								task.defer(a4.bindCharacter, a8, a6.Character)
							end
							return a8
						end
						function a4.addStaticTarget(a6, a7, a8, a9)
							if not a6 then
								return nil, nil
							end
							local a_ =
								{ Character = a6, DisplayName = a7 or a6.Name, Name = a7 or a6.Name, Static = _T }
							local ba = a4.addTarget(a_)
							if ba then
								ba.Cfg = a8
								ba.CustomGradTop = a9 or ba.CustomGradTop
								ba.CustomGradBot = a9 or ba.CustomGradBot
								ba.BoxModel = a6
							end
							return a_, ba
						end
						function a4.calculateBox(a6, a7)
							if not a6 or not a7 then
								return nil
							end
							local a8 = a6:FindFirstChild("HumanoidRootPart") or a6.PrimaryPart
							if not a8 then
								return nil
							end
							local cf = a8.CFrame
							local a9 = _vn(4, 5.6, 2.5)
							local a_ = a6:FindFirstChild("Head")
							if a_ and a_:IsA("BasePart") then
								local ba = a_.Position.Y + a_.Size.Y * 0.65
								local bc = a8.Position.Y - 3.0
								a9 = _vn(4.2, _mx(ba - bc, 4.5), 2.5)
							end
							local ba = a9 * 0.5
							local bc, bd = math.huge, math.huge
							local be, bg = -math.huge, -math.huge
							local bh = _F
							local bi = {}
							for dx = -1, 1, 2 do
								for dy = -1, 1, 2 do
									for dz = -1, 1, 2 do
										local bj = (cf * _cf(ba.X * dx, ba.Y * dy, ba.Z * dz)).Position
										local bk, bm = a7:WorldToViewportPoint(bj)
										_tin(bi, { pt = bk, on = bm })
										if bk.Z > 0 then
											bh = _T
											if bk.X < bc then
												bc = bk.X
											end
											if bk.Y < bd then
												bd = bk.Y
											end
											if bk.X > be then
												be = bk.X
											end
											if bk.Y > bg then
												bg = bk.Y
											end
										end
									end
								end
							end
							if not bh or be <= bc or bg <= bd then
								return nil
							end
							local w = _mc(be - bc, 8, 900)
							local h = _mc(bg - bd, 12, 900)
							return bc, bd, w, h, bi
						end
						local a6 = { { 1, 2 }, { 3, 4 }, { 5, 6 }, { 7, 8 }, { 1, 3 }, { 2, 4 }, { 5, 7 }, { 6, 8 }, {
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
						function a4.refreshColors(a7)
							for k, a8 in _pr(M5.EspCache) do
								if _tf(k) == "Instance" and type(a8) == "table" then
									a8.CustomGradTop = a7
									a8.CustomGradBot = a7
								end
							end
						end
						function a4.step(a7, a8)
							local a9 = a2.getFlag("PlayerESPEnabled", _F)
							if not a9 then
								for _, a_ in _pr(M5.EspCache) do
									a4.hideEntry(a_)
								end
								return
							end
							if not a7 or not aM then
								return
							end
							local a_ = a2.getFlag("ESPBoxes", _T)
							local ba = _ts(a2.getFlag("BoxType", "2D Box"))
							local bc = a2.getFlag("ESPChams", _F) and not a2.getFlag("StreamProofESP", _F)
							local bd = a2.getFlag("ESPGlow", _F)
							local be = a2.getFlag("ESPFill", _F)
							local bg = a2.getFlag("ESPShowName", _T)
							local bh = a2.getFlag("ESPShowHP", _T)
							local bi = a2.getFlag("ESPShowDist", _T)
							local bj = a2.getFlag("ESPShowWeapon", _F)
							local bk = a2.getFlag("ESPTracers", _F)
							local bm = a2.getFlag("ShowLocalESP", _F)
							local bn = a2.getFlag("ESPNearestOnly", _F)
							local bo = a2.getFlag("ESPTargetOnly", _F)
							local bq = _ts(a2.getFlag("ESPTargetPlayer", "-- None --"))
							local br = _tn(a2.getFlag("ESPDist", 1500)) or 1500
							local bs = _tn(a2.getFlag("ChamsFillT", 0.65)) or 0.65
							local bt = _tn(a2.getFlag("GlowT1", 0.75)) or 0.75
							local bu = a2.getFlag("PlayerESPColor", _cr(115, 195, 255))
							local bv = a2.getFlag("ChamsColor", bu)
							local bw = a2.getFlag("BoxTopColor", bu)
							local bx = _tn(a2.getFlag("EspTextSize", 14)) or 14
							local vp = a7.ViewportSize
							for _, by in _ip(aM:GetPlayers()) do
								if not M5.EspCache[by] and (by ~= aZ or bm) then
									a4.addTarget(by)
								end
							end
							local by, bz = nil, math.huge
							if bn and a8 then
								for _, bA in _ip(aM:GetPlayers()) do
									if bA ~= aZ and bA.Character then
										local r = bA.Character:FindFirstChild("HumanoidRootPart")
										if r then
											local d = (r.Position - a8.Position).Magnitude
											if d < bz then
												bz = d
												by = bA
											end
										end
									end
								end
							end
							for bA, bB in _pr(M5.EspCache) do
								local bC = _tf(bA) == "Instance" and bA:IsA("Player")
								if bC and not bA.Parent then
									a4.destroyEntry(bA)
								else
									local bD = bC and bA.Character or bB.Character
									if bD and not bB.RootPart then
										a4.bindCharacter(bB, bD)
									end
									local bE = bD and bD:FindFirstChildOfClass("Humanoid")
									local bF = bD and (bD:FindFirstChild("HumanoidRootPart") or bD.PrimaryPart)
									local bG = (bD ~= nil and bE ~= nil and bF ~= nil and bE.Health > 0)
									if bC and bA == aZ and not bm then
										bG = _F
									end
									if bC and a4.isWhitelisted(bA) then
										bG = _F
									end
									if bn and bA ~= by then
										bG = _F
									end
									if bo and bq ~= "-- None --" and bC and bA.Name ~= bq then
										bG = _F
									end
									local bH = (bG and a8 and bF) and (bF.Position - a8.Position).Magnitude or 0
									if bG and bH > br then
										bG = _F
									end
									if not bG then
										a4.hideEntry(bB)
									else
										local bI = bB.Objects
										local bJ = (bB.Cfg and bB.Cfg.Color) or bB.CustomGradTop or bu
										local x, y, w, h, bK = a4.calculateBox(bD, a7)
										if not x then
											a4.hideEntry(bB)
										else
											local bL = (ba == "Corner")
											local bM = (ba == "3D")
											local bN = a_ and not bL and not bM
											if bI.BoxOutline then
												bI.BoxOutline.Visible = bN
												if bN then
													bI.BoxOutline.Position = _v2(x, y)
													bI.BoxOutline.Size = _v2(w, h)
												end
											end
											if bI.Box then
												bI.Box.Visible = bN
												if bN then
													bI.Box.Color = bJ
													bI.Box.Position = _v2(x, y)
													bI.Box.Size = _v2(w, h)
												end
											end
											if bI.BoxFill then
												bI.BoxFill.Visible = a_ and be and not bM
												if bI.BoxFill.Visible then
													bI.BoxFill.Color = bJ
													bI.BoxFill.Position = _v2(x, y)
													bI.BoxFill.Size = _v2(w, h)
												end
											end
											if bI.BoxGlow then
												bI.BoxGlow.Visible = a_ and bd and not bM
												if bI.BoxGlow.Visible then
													bI.BoxGlow.Color = bw
													bI.BoxGlow.Transparency = _mc(1 - bt, 0.08, 0.85)
													bI.BoxGlow.Position = _v2(x - 1, y - 1)
													bI.BoxGlow.Size = _v2(w + 2, h + 2)
												end
											end
											if type(bI.Corners) == "table" then
												local bO = a_ and bL
												local bP = _mx(4, _mn(w, h) * 0.25)
												local bQ = {
													{ _v2(x, y), _v2(x + bP, y) },
													{ _v2(x, y), _v2(x, y + bP) },
													{ _v2(x + w, y), _v2(x + w - bP, y) },
													{ _v2(x + w, y), _v2(x + w, y + bP) },
													{ _v2(x, y + h), _v2(x + bP, y + h) },
													{ _v2(x, y + h), _v2(x, y + h - bP) },
													{ _v2(x + w, y + h), _v2(x + w - bP, y + h) },
													{ _v2(x + w, y + h), _v2(x + w, y + h - bP) },
												}
												for i, ln in _ip(bI.Corners) do
													if ln then
														ln.Visible = bO
														if bO and bQ[i] then
															ln.Color = bJ
															ln.From = bQ[i][1]
															ln.To = bQ[i][2]
														end
													end
												end
											end
											if type(bI.Edges3D) == "table" then
												local bO = a_ and bM and type(bK) == "table"
												for i, ln in _ip(bI.Edges3D) do
													if ln then
														local bP = a6[i]
														local a = bP and bK[bP[1]]
														local b = bP and bK[bP[2]]
														if bO and a and b and a.pt.Z > 0 and b.pt.Z > 0 then
															ln.Visible = _T
															ln.Color = bJ
															ln.From = _v2(a.pt.X, a.pt.Y)
															ln.To = _v2(b.pt.X, b.pt.Y)
														else
															ln.Visible = _F
														end
													end
												end
											end
											if bI.HpBg and bI.HpFill then
												bI.HpBg.Visible = bh
												bI.HpFill.Visible = bh
												if bh then
													local bO = _mc(bE.Health / _mx(bE.MaxHealth, 1), 0, 1)
													bI.HpBg.Position = _v2(x - 6, y)
													bI.HpBg.Size = _v2(4, h)
													bI.HpFill.Color = _C3.fromHSV(bO * 0.33, 0.85, 0.95)
													bI.HpFill.Size = _v2(2, h * bO)
													bI.HpFill.Position = _v2(x - 5, y + h * (1 - bO))
												end
											end
											local bO = bC and a3.getAlias(bA)
												or _ts(bB.Player and bB.Player.DisplayName or bD.Name)
											if bB.Cfg and bB.Cfg.Tag then
												bO = "[" .. _ts(bB.Cfg.Tag) .. "] " .. bO
											end
											if bI.NameText then
												bI.NameText.Visible = bg
												if bg then
													bI.NameText.Color = bJ
													bI.NameText.Size = bx
													bI.NameText.Position = _v2(x + w * 0.5, y - 16)
													bI.NameText.Text = bO
												end
											end
											local bP = {}
											if bi then
												_tin(bP, _sf("%.0fm", bH))
											end
											if bh then
												_tin(bP, _sf("%d/%d", _mf(bE.Health), _mf(bE.MaxHealth)))
											end
											if bj then
												local bQ = bD:FindFirstChildOfClass("Tool")
												local bR = bQ and bQ.Name or bB.CurrentTool
												if bR and #bR > 0 then
													_tin(bP, bR)
												end
											end
											local bQ = _tcc(bP, " | ")
											if bI.BottomText then
												bI.BottomText.Visible = (#bQ > 0)
												if #bQ > 0 then
													bI.BottomText.Size = _mx(bx - 1, 11)
													bI.BottomText.Position = _v2(x + w * 0.5, y + h + 3)
													bI.BottomText.Text = bQ
												end
											end
											if bI.Tracer then
												bI.Tracer.Visible = bk
												if bk then
													bI.Tracer.Color = bJ
													bI.Tracer.From = _v2(vp.X * 0.5, vp.Y)
													bI.Tracer.To = _v2(x + w * 0.5, y + h)
												end
											end
											if bc then
												if
													not bI.Highlight
													or not bI.Highlight.Parent
													or bI.Highlight.Adornee ~= bD
												then
													if bI.Highlight then
														_pc(bI.Highlight.Destroy, bI.Highlight)
													end
													local bR = a2.getGuiMount() or bD
													local hl = _iw("Highlight")
													hl.Name = "ZeroPlayerCham"
													hl.Adornee = bD
													hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
													hl.Parent = bR
													bI.Highlight = hl
												end
												bI.Highlight.Enabled = _T
												bI.Highlight.FillColor = bv
												bI.Highlight.OutlineColor = bJ
												bI.Highlight.FillTransparency = bs
												bI.Highlight.OutlineTransparency = bd and 0 or 0.35
											elseif bI.Highlight and bI.Highlight.Parent then
												bI.Highlight.Enabled = _F
											end
											if bI.TargetHolder and bI.TargetHolder.Parent then
												local bR = a2.getFlag("EspGuiLabels", _F)
													and not a2.getFlag("StreamProofESP", _F)
												bI.TargetHolder.Visible = bR
												if bR then
													bI.TargetHolder.Position = _uo(x, y)
													bI.TargetHolder.Size = _uo(w, h)
													if bI.GuiNameLabel then
														bI.GuiNameLabel.Visible = bg
														bI.GuiNameLabel.TextColor3 = bJ
														bI.GuiNameLabel.Text = bO
													end
													if bI.GuiInfoLabel then
														bI.GuiInfoLabel.Visible = (#bQ > 0)
														bI.GuiInfoLabel.Text = bQ
													end
												end
											end
										end
									end
								end
							end
						end
						function a4.stepSpecialTags()
							if not a2.getFlag("PlayerESPEnabled", _F) then
								return
							end
							local a7 = next(M5.EspWhitelist) ~= nil or #M5.SpecialEvaluators > 0
							if not a7 and not M5.SpecialTagsActive then
								return
							end
							M5.SpecialTagsActive = a7
							for a8, a9 in _pr(M5.EspCache) do
								if _tf(a8) == "Instance" and a8:IsA("Player") and type(a9) == "table" then
									local a_ = _F
									for _, ba in _ip(M5.SpecialEvaluators) do
										local ok, bc = _pc(ba, a8)
										if ok and bc == _T then
											a_ = _T
											break
										end
									end
									if a_ then
										a9.Cfg = a9.Cfg or { Tag = "PRIORITY", Color = _cr(255, 85, 85) }
									else
										a9.Cfg = nil
									end
								end
							end
						end
					end
					local a5 = {}
					do
						function a5.loadMoveTags()
							local a6 = a2.safeReadFile("KatalystHub/ABA_MoveTags.json")
							if not a6 or not aP then
								return M5.HudMoveTags
							end
							local ok, a7 = _pc(aP.JSONDecode, aP, a6)
							if ok and type(a7) == "table" then
								M5.HudMoveTags = a7
							end
							return M5.HudMoveTags
						end
						function a5.saveMoveTags()
							if not aP then
								return _F
							end
							local ok, a6 = _pc(aP.JSONEncode, aP, M5.HudMoveTags)
							if ok and type(a6) == "string" then
								return a2.safeWriteFile("KatalystHub/ABA_MoveTags.json", a6)
							end
							return _F
						end
						function a5.inspectMoves(a6)
							local a7 = {}
							if not a6 then
								return a7
							end
							local bp = a2.getBackpack(a6)
							if not bp then
								return a7
							end
							local a8 = 0
							for _, a9 in _ip(bp:GetChildren()) do
								if a9:IsA("Configuration") then
									a8 += 1
									local a_ = a9:FindFirstChild(".Config")
									local ba = nil
									for s = 1, 4 do
										if a_ and a_:FindFirstChild("Slot" .. _ts(s)) then
											ba = s
											break
										end
									end
									if not ba then
										ba = a8
									end
									local bc = a_ and a_:FindFirstChild("ChangedName")
									local bd = a9.Name
									if bc and bc:IsA("ValueBase") and _ts(bc.Value) ~= "" then
										bd = _ts(bc.Value)
									end
									local be = _F
									local bg = 0
									if a_ then
										local bh = a_:FindFirstChild("Cooldown")
											or a_:FindFirstChild("CD")
											or a_:FindFirstChild("OnCooldown")
										if bh and bh:IsA("BoolValue") then
											be = bh.Value
										elseif bh and (bh:IsA("NumberValue") or bh:IsA("IntValue")) then
											bg = _tn(bh.Value) or 0
											be = bg > 0
										end
									end
									local bh = a9:GetAttribute("Cooldown") or a9:GetAttribute("OnCooldown")
									if type(bh) == "boolean" then
										be = be or bh
									elseif type(bh) == "number" and bh > 0 then
										be = _T
										bg = bh
									end
									a7[ba] = { Move = a9, Conf = a_, Name = bd, OnCooldown = be, Remaining = bg }
								end
							end
							return a7
						end
						function a5.readAwakeningState(a6, a7)
							local a8 = 0
							local a9 = _F
							local a_ = { a7, a6 }
							for _, ba in _ip(a_) do
								if ba and type(ba.FindFirstChild) == "function" then
									local bc = ba:FindFirstChild("Mode")
										or ba:FindFirstChild("Awakening")
										or ba:FindFirstChild("Meter")
										or ba:FindFirstChild("Chakra")
									if bc and bc:IsA("ValueBase") then
										local n = _tn(bc.Value)
										if n then
											a8 = (n > 1) and _mc(n / 100, 0, 1) or _mc(n, 0, 1)
										elseif type(bc.Value) == "boolean" then
											a9 = bc.Value
											a8 = a9 and 1 or 0
										end
									end
									local bd = ba:FindFirstChild("InMode")
										or ba:FindFirstChild("Awakened")
										or ba:FindFirstChild("ModeActive")
									if bd and bd:IsA("BoolValue") and bd.Value then
										a9 = _T
									end
								end
							end
							if a7 then
								local ba = a7:GetAttribute("Mode") or a7:GetAttribute("Awakening")
								if type(ba) == "number" then
									a8 = (ba > 1) and _mc(ba / 100, 0, 1) or _mc(ba, 0, 1)
								end
								if a7:GetAttribute("InMode") == _T or a7:GetAttribute("Awakened") == _T then
									a9 = _T
								end
							end
							return a8, a9
						end
						function a5.readGuardInfo(a6)
							if not a6 then
								return _F, _F, 0
							end
							local a7 = a6:FindFirstChild("Blocking")
								or a6:FindFirstChild("Block")
								or a6:FindFirstChild("Guard")
							local a8 = (a7 ~= nil and ((a7:IsA("BoolValue") and a7.Value) or not a7:IsA("ValueBase")))
							local a9 = a6:FindFirstChild("Superarmor") ~= nil or a6:GetAttribute("Superarmor") == _T
							local a_ = a6:FindFirstChild("Shield") or a6:FindFirstChild("Armor")
							local ba = (a_ and a_:IsA("ValueBase") and _tn(a_.Value)) or 0
							return a8, a9, ba
						end
						function a5.createEntry(a6)
							if not a6 then
								return nil
							end
							if M5.HudCache[a6] then
								return M5.HudCache[a6]
							end
							local a7 = {
								Player = a6,
								Gui = nil,
								Root = nil,
								Size = 20,
								Seen = _F,
								Drawings = {},
								MoveSlots = {},
								UltRatio = 0,
								InMode = _F,
								Blocking = _F,
								SuperArmor = _F,
								Shield = 0,
								ActiveSkill = "",
							}
							if a2.hasDrawing() then
								a7.Drawings = {
									Box = a2.createDrawing(
										"Square",
										{ Thickness = 1.4, Filled = _F, Visible = _F, ZIndex = 2 }
									),
									Glow = a2.createDrawing(
										"Square",
										{ Thickness = 3.5, Filled = _F, Transparency = 0.35, Visible = _F, ZIndex = 1 }
									),
									Fill = a2.createDrawing(
										"Square",
										{ Filled = _T, Transparency = 0.16, Visible = _F, ZIndex = 0 }
									),
									HpBg = a2.createDrawing(
										"Square",
										{ Filled = _T, Color = _cr(16, 18, 24), Visible = _F, ZIndex = 2 }
									),
									HpFill = a2.createDrawing(
										"Square",
										{ Filled = _T, Color = _cr(70, 235, 120), Visible = _F, ZIndex = 3 }
									),
									UltBg = a2.createDrawing(
										"Square",
										{ Filled = _T, Color = _cr(16, 18, 24), Visible = _F, ZIndex = 2 }
									),
									UltFill = a2.createDrawing(
										"Square",
										{ Filled = _T, Color = _cr(255, 175, 70), Visible = _F, ZIndex = 3 }
									),
									Header = a2.createDrawing(
										"Text",
										{ Center = _T, Outline = _T, Size = 13, Visible = _F, ZIndex = 4 }
									),
									MovesText = a2.createDrawing(
										"Text",
										{ Center = _F, Outline = _T, Size = 12, Color = _cr(225, 230, 240), Visible = _F, ZIndex = 4 }
									),
									BadgeText = a2.createDrawing(
										"Text",
										{ Center = _T, Outline = _T, Size = 12, Color = _cr(130, 215, 255), Visible = _F, ZIndex = 4 }
									),
								}
							end
							M5.HudCache[a6] = a7
							return a7
						end
						function a5.hideEntry(a6)
							if type(a6) ~= "table" then
								return
							end
							a6.Seen = _F
							if a6.Gui and a6.Gui.Parent then
								a6.Gui.Enabled = _F
							end
							if type(a6.Drawings) == "table" then
								for _, d in _pr(a6.Drawings) do
									if d then
										d.Visible = _F
									end
								end
							end
						end
						function a5.destroyEntry(a6)
							local a7 = M5.HudCache[a6]
							if type(a7) ~= "table" then
								return
							end
							M5.HudCache[a6] = nil
							if a7.Gui and a7.Gui.Parent then
								_pc(a7.Gui.Destroy, a7.Gui)
							end
							if type(a7.Drawings) == "table" then
								for _, d in _pr(a7.Drawings) do
									a2.removeDrawing(d)
								end
							end
						end
						function a5.clearAll()
							local a6 = {}
							for k in _pr(M5.HudCache) do
								_tin(a6, k)
							end
							for _, k in _ip(a6) do
								a5.destroyEntry(k)
							end
							for k, d in _pr(M5.HudDrawings) do
								a2.removeDrawing(d)
								M5.HudDrawings[k] = nil
							end
						end
						function a5.ensureBillboard(a6, a7)
							if a2.getFlag("StreamProofESP", _F) then
								if a6.Gui and a6.Gui.Parent then
									a6.Gui.Enabled = _F
								end
								return
							end
							if not a7 or not a7.Parent then
								return
							end
							if a6.Gui and a6.Gui.Parent == a7 then
								return
							end
							if a6.Gui and a6.Gui.Parent then
								_pc(a6.Gui.Destroy, a6.Gui)
							end
							local bb = a2.createObject(
								"BillboardGui",
								{
									Name = "ZeroHudESP_Ext",
									AlwaysOnTop = _T,
									StudsOffsetWorldSpace = _vn(0, 4.4, 0),
									Size = _uo(160, 42),
									Enabled = _F,
									Parent = a7,
								}
							)
							local a8 = a2.createObject(
								"TextLabel",
								{
									Name = "Summary",
									Size = _us(1, 1),
									BackgroundTransparency = 0.35,
									BackgroundColor3 = _cr(16, 18, 24),
									Font = Enum.Font.Code,
									TextSize = 12,
									TextStrokeTransparency = 0.35,
									TextColor3 = a2.getFlag("HudESPColor", _cr(255, 175, 70)),
									Text = "",
									Parent = bb,
								}
							)
							a2.createObject("UICorner", { CornerRadius = UDim.new(0, 4), Parent = a8 })
							a6.Gui = bb
							a6.GuiLabel = a8
						end
						function a5.updateScale(a6, a7)
							local a8 = a6.Root
							if not a8 or not a7 then
								return
							end
							local a9 = 20 * (_tn(a2.getFlag("HudESPSize", 1)) or 1)
							local a_ = a9
							if a2.getFlag("HudESPScale", _T) then
								local ba = (a7.CFrame.Position - a8.Position).Magnitude
								a_ = _mc(ba / 2, a9, a9 * 3)
							end
							if _ma((a6.Size or 20) - a_) > 0.05 then
								a6.Size = a_
								if a6.Gui and a6.Gui.Parent then
									a6.Gui.Size = _uo(_mc(a_ * 6, 110, 260), 34)
								end
							end
						end
						function a5.scanPlayer(a6, a7)
							local a8 = a6.Character
							local a9 = a8 and a8:FindFirstChildOfClass("Humanoid")
							local a_ = a8 and (a8:FindFirstChild("HumanoidRootPart") or a8.PrimaryPart)
							local ba = (a8 ~= nil and a9 ~= nil and a_ ~= nil and a9.Health > 0)
							if a6 == aZ and not a2.getFlag("HudESPSelf", _F) then
								ba = _F
							end
							if a2.getFlag("HudESPTeam", _T) and a2.isTeammate(a6) then
								ba = _F
							end
							if a4.isWhitelisted(a6) then
								ba = _F
							end
							if not ba then
								a5.hideEntry(a7)
								return
							end
							a7.Seen = _T
							a7.Character = a8
							a7.Humanoid = a9
							a7.Root = a_
							a7.UltRatio, a7.InMode = a5.readAwakeningState(a6, a8)
							a7.Blocking, a7.SuperArmor, a7.Shield = a5.readGuardInfo(a8)
							local bc = a8:FindFirstChild("UsingSkill")
							a7.ActiveSkill = (bc and bc:IsA("ValueBase")) and _ts(bc.Value) or ""
							if a2.getFlag("HudESPMoves", _T) then
								a7.MoveSlots = a5.inspectMoves(a6)
							else
								a7.MoveSlots = {}
							end
							if a2.getFlag("HudBillboardMode", _F) then
								a5.ensureBillboard(a7, a_)
							elseif a7.Gui and a7.Gui.Parent then
								a7.Gui.Enabled = _F
							end
						end
						function a5.renderEntry(a6, a7)
							if not a6.Seen or not a6.Character or not a6.Root or not a6.Humanoid then
								a5.hideEntry(a6)
								return
							end
							local a8 = a6.Character
							local a9 = a6.Humanoid
							local x, y, w, h = a4.calculateBox(a8, a7)
							if not x then
								a5.hideEntry(a6)
								return
							end
							a5.updateScale(a6, a7)
							local a_ = a2.getFlag("HudESPColor", _cr(255, 175, 70))
							local ba = _tn(a2.getFlag("HudESPSize", 1)) or 1
							local d = a6.Drawings
							local bc = a2.getFlag("HudESPBox", _T)
							local bd = a2.getFlag("HudESPGlow", _T)
							local be = a2.getFlag("HudESPFill", _F)
							local bg = a2.getFlag("HudESPHealth", _T)
							local bh = a2.getFlag("HudESPUlt", _T)
							local bi = a2.getFlag("HudESPMoves", _T)
							local bj = a2.getFlag("HudESPInfo", _T)
							if d.Box then
								d.Box.Visible = bc
								if bc then
									d.Box.Color = a6.InMode and _cr(255, 95, 220) or a_
									d.Box.Position = _v2(x, y)
									d.Box.Size = _v2(w, h)
								end
							end
							if d.Glow then
								d.Glow.Visible = bc and bd
								if d.Glow.Visible then
									d.Glow.Color = a6.InMode and _cr(255, 95, 220) or a_
									d.Glow.Position = _v2(x - 1, y - 1)
									d.Glow.Size = _v2(w + 2, h + 2)
								end
							end
							if d.Fill then
								d.Fill.Visible = bc and be
								if d.Fill.Visible then
									d.Fill.Color = a_
									d.Fill.Position = _v2(x, y)
									d.Fill.Size = _v2(w, h)
								end
							end
							local bk = 0
							if d.HpBg and d.HpFill then
								d.HpBg.Visible = bg
								d.HpFill.Visible = bg
								if bg then
									local bm = _mc(a9.Health / _mx(a9.MaxHealth, 1), 0, 1)
									local bn = _mx(4, _mf(4 * ba))
									d.HpBg.Position = _v2(x, y + h + 4)
									d.HpBg.Size = _v2(w, bn)
									d.HpFill.Color = _C3.fromHSV(bm * 0.33, 0.85, 0.95)
									d.HpFill.Position = _v2(x + 1, y + h + 5)
									d.HpFill.Size = _v2(_mx(1, (w - 2) * bm), _mx(2, bn - 2))
									bk = bn + 7
								end
							end
							if d.UltBg and d.UltFill then
								d.UltBg.Visible = bh
								d.UltFill.Visible = bh
								if bh then
									local bm = _mc(a6.UltRatio or 0, 0, 1)
									local bn = _mx(4, _mf(4 * ba))
									d.UltBg.Position = _v2(x + w + 4, y)
									d.UltBg.Size = _v2(bn, h)
									d.UltFill.Color = a6.InMode and _cr(255, 90, 220) or a_
									local bo = _mx(0, (h - 2) * bm)
									d.UltFill.Position = _v2(x + w + 5, y + h - 1 - bo)
									d.UltFill.Size = _v2(_mx(2, bn - 2), bo)
								end
							end
							local bm = a3.getAlias(a6.Player)
							if d.Header then
								d.Header.Visible = _T
								d.Header.Color = a6.InMode and _cr(255, 130, 240) or a_
								d.Header.Size = _mc(_mf(13 * ba), 11, 18)
								local bn = _mf((a6.UltRatio or 0) * 100)
								local bo = a6.InMode and " [MODE]" or (bh and _sf(" [%d%%]", bn) or "")
								d.Header.Position = _v2(x + w * 0.5, y - 16)
								d.Header.Text = bm .. bo
							end
							if d.MovesText then
								if bi then
									local bn = {}
									if a6.ActiveSkill ~= "" then
										_tin(bn, "> " .. a6.ActiveSkill)
									end
									for s = 1, 4 do
										local sl = a6.MoveSlots[s]
										if sl then
											local bo = sl.OnCooldown
													and (sl.Remaining > 0 and _sf("%.1fs", sl.Remaining) or "CD")
												or "RDY"
											_tin(bn, _sf("[%d] %s (%s)", s, sl.Name, bo))
										end
									end
									if #bn > 0 then
										d.MovesText.Visible = _T
										d.MovesText.Size = _mc(_mf(11 * ba), 10, 15)
										d.MovesText.Position = _v2(x + w + 12, y)
										d.MovesText.Text = _tcc(bn, "\n")
									else
										d.MovesText.Visible = _F
									end
								else
									d.MovesText.Visible = _F
								end
							end
							if d.BadgeText then
								if bj and (a6.Blocking or a6.SuperArmor or a6.Shield > 0) then
									local bn = {}
									if a6.Blocking then
										_tin(bn, "BLOCK")
									end
									if a6.SuperArmor then
										_tin(bn, "ARMOR")
									end
									if a6.Shield > 0 then
										_tin(bn, _sf("SHIELD:%d", _mf(a6.Shield)))
									end
									d.BadgeText.Visible = _T
									d.BadgeText.Position = _v2(x + w * 0.5, y + h + bk + 2)
									d.BadgeText.Text = _tcc(bn, " | ")
								else
									d.BadgeText.Visible = _F
								end
							end
							if a6.Gui and a6.Gui.Parent and a6.GuiLabel then
								local bn = a2.getFlag("HudBillboardMode", _F) and not a2.getFlag("StreamProofESP", _F)
								a6.Gui.Enabled = bn
								if bn then
									local bo = bm
									if bg then
										bo = bo .. _sf(" | %d%%", _mf((a9.Health / _mx(a9.MaxHealth, 1)) * 100))
									end
									if bh then
										bo = bo .. _sf(" | Ult:%d%%", _mf((a6.UltRatio or 0) * 100))
									end
									if a6.ActiveSkill ~= "" then
										bo = bo .. " [" .. a6.ActiveSkill .. "]"
									end
									a6.GuiLabel.TextColor3 = a_
									a6.GuiLabel.Text = bo
								end
							end
						end
						function a5.stepLocalAwakeningAndCooldownHud(a6)
							local a7 = a2.getFlag("AwakeningHudOverlay", _F)
							local a8 = a2.getFlag("CooldownHudOverlay", _F)
							if not a7 and not a8 then
								if M5.HudDrawings.LocalAwk then
									M5.HudDrawings.LocalAwk.Visible = _F
								end
								if M5.HudDrawings.LocalCd then
									M5.HudDrawings.LocalCd.Visible = _F
								end
								return
							end
							if not a2.hasDrawing() or not a6 then
								return
							end
							local vp = a6.ViewportSize
							local a9 = a2.getChar()
							if a7 then
								if not M5.HudDrawings.LocalAwk then
									M5.HudDrawings.LocalAwk = a2.createDrawing(
										"Text",
										{ Size = 15, Center = _T, Outline = _T, Color = _cr(255, 195, 85), Visible = _F, ZIndex = 5 }
									)
								end
								if M5.HudDrawings.LocalAwk then
									local a_, ba = a5.readAwakeningState(aZ, a9)
									M5.HudDrawings.LocalAwk.Position = _v2(vp.X * 0.5, vp.Y - 125)
									M5.HudDrawings.LocalAwk.Color = ba and _cr(255, 110, 235) or _cr(255, 195, 85)
									M5.HudDrawings.LocalAwk.Text = ba and "AWAKENING: ACTIVE"
										or _sf("AWAKENING: %d%%", _mf(a_ * 100))
									M5.HudDrawings.LocalAwk.Visible = _T
								end
							elseif M5.HudDrawings.LocalAwk then
								M5.HudDrawings.LocalAwk.Visible = _F
							end
							if a8 then
								if not M5.HudDrawings.LocalCd then
									M5.HudDrawings.LocalCd = a2.createDrawing(
										"Text",
										{ Size = 13, Center = _F, Outline = _T, Color = _cr(220, 235, 255), Visible = _F, ZIndex = 5 }
									)
								end
								if M5.HudDrawings.LocalCd then
									local a_ = a5.inspectMoves(aZ)
									local ba = {}
									for s = 1, 4 do
										local sl = a_[s]
										if sl then
											local st = sl.OnCooldown
													and (sl.Remaining > 0 and _sf("%.1fs", sl.Remaining) or "CD")
												or "READY"
											_tin(ba, _sf("[%d] %s: %s", s, sl.Name, st))
										end
									end
									M5.HudDrawings.LocalCd.Position = _v2(24, vp.Y * 0.52)
									M5.HudDrawings.LocalCd.Text = #ba > 0 and ("Cooldowns\n" .. _tcc(ba, "\n"))
										or "Cooldowns\n(no moves)"
									M5.HudDrawings.LocalCd.Visible = _T
								end
							elseif M5.HudDrawings.LocalCd then
								M5.HudDrawings.LocalCd.Visible = _F
							end
						end
						local a6 = 0
						function a5.step(dt)
							local a7 = a2.getCamera()
							a5.stepLocalAwakeningAndCooldownHud(a7)
							if not a2.getFlag("HudESPEnabled", _F) then
								for _, a8 in _pr(M5.HudCache) do
									a5.hideEntry(a8)
								end
								return
							end
							if not aM or not a7 then
								return
							end
							a6 += (dt or 0.016)
							if a6 >= 0.1 then
								a6 = 0
								for a8 in _pr(M5.HudCache) do
									if _tf(a8) == "Instance" and not a8.Parent then
										a5.destroyEntry(a8)
									end
								end
								for _, a8 in _ip(aM:GetPlayers()) do
									local a9 = M5.HudCache[a8] or a5.createEntry(a8)
									if a9 then
										a5.scanPlayer(a8, a9)
									end
								end
							end
							for _, a8 in _pr(M5.HudCache) do
								if a8.Seen then
									a5.renderEntry(a8, a7)
								end
							end
						end
					end
					local a6 = {}
					do
						function a6.stepSpeed(dt)
							local a7 = a2.getFlag("WalkSpeedEnabled", _F) or a2.getFlag("Speedhack", _F)
							local a8 = a2.getFlag("AntiSlowdown", _F)
							local a9 = a2.getChar()
							local a_ = a2.getHum(a9)
							local ba = a2.getRoot(a9)
							if not a_ or not ba or a_.Health <= 0 then
								return
							end
							if a7 then
								local bc = _tn(a2.getFlag("SpeedhackSpeed", a2.getFlag("WalkSpeed", 32))) or 32
								if a_.WalkSpeed < bc then
									local bd = bc - a_.WalkSpeed
									if a_.MoveDirection.Magnitude > 0.001 then
										ba.CFrame = ba.CFrame + a_.MoveDirection * bd * _mn(dt or 0.016, 0.1)
									end
								end
								if a2.getFlag("ForceHumanoidWalkSpeed", _F) and a_.WalkSpeed ~= bc then
									a_.WalkSpeed = bc
								end
							elseif a8 and a_.WalkSpeed < 16 and a_.MoveDirection.Magnitude > 0.001 then
								ba.CFrame = ba.CFrame + a_.MoveDirection * (16 - a_.WalkSpeed) * _mn(dt or 0.016, 0.1)
							end
						end
						function a6.setFly(a7)
							M5.Fly.active = a7 and _T or _F
							if not M5.Fly.active then
								M5.Fly.cframe = nil
								local a8 = a2.getRoot()
								if a8 then
									a8.AssemblyLinearVelocity = _V3.zero
								end
							else
								local a8 = a2.getRoot()
								if a8 then
									M5.Fly.cframe = a8.CFrame
								end
							end
						end
						function a6.stepFly(dt)
							local a7 = a2.getFlag("Flyhack", _F)
							if not a7 then
								if M5.Fly.active then
									a6.setFly(_F)
								end
								return
							end
							local a8 = a2.getRoot()
							local a9 = a2.getCamera()
							if not a8 or not a9 then
								return
							end
							if not M5.Fly.active or not M5.Fly.cframe then
								M5.Fly.active = _T
								M5.Fly.cframe = a8.CFrame
							end
							local a_ = _tn(a2.getFlag("FlySpeed", 80)) or 80
							local ba = a9.CFrame
							local bc = _vn(ba.LookVector.X, 0, ba.LookVector.Z)
							local bd = _vn(ba.RightVector.X, 0, ba.RightVector.Z)
							local be = bc.Magnitude > 0.001 and bc.Unit or _vn(0, 0, -1)
							local bg = bd.Magnitude > 0.001 and bd.Unit or _vn(1, 0, 0)
							local bh = _V3.zero
							if aS and not a2.isTyping() then
								if aS:IsKeyDown(Enum.KeyCode.W) then
									bh += be
								end
								if aS:IsKeyDown(Enum.KeyCode.S) then
									bh -= be
								end
								if aS:IsKeyDown(Enum.KeyCode.D) then
									bh += bg
								end
								if aS:IsKeyDown(Enum.KeyCode.A) then
									bh -= bg
								end
								if aS:IsKeyDown(Enum.KeyCode.Space) then
									bh += _vn(0, 1, 0)
								end
								if aS:IsKeyDown(Enum.KeyCode.LeftControl) then
									bh -= _vn(0, 1, 0)
								end
							end
							local bi = M5.Fly.cframe
							if bh.Magnitude > 0.001 then
								bi = bi + bh.Unit * a_ * _mn(dt or 0.016, 0.1)
							end
							if bc.Magnitude > 0.001 then
								bi = _cf(bi.Position, bi.Position + bc.Unit)
							end
							M5.Fly.cframe = bi
							a8.AssemblyLinearVelocity = _V3.zero
							a8.CFrame = bi
						end
						function a6.stepNoclip()
							local on = a2.getFlag("Noclip", _F)
							if not on then
								if next(M5.SavedCanCollide) ~= nil then
									for a7, a8 in _pr(M5.SavedCanCollide) do
										if a7 and a7.Parent and a7:IsA("BasePart") then
											a7.CanCollide = a8
										end
									end
									table.clear(M5.SavedCanCollide)
								end
								return
							end
							local a7 = a2.getChar()
							if not a7 then
								return
							end
							for _, a8 in _ip(a7:GetDescendants()) do
								if a8:IsA("BasePart") and a8.CanCollide then
									if M5.SavedCanCollide[a8] == nil then
										M5.SavedCanCollide[a8] = _T
									end
									a8.CanCollide = _F
								end
							end
						end
						function a6.stepExtras()
							local a7 = a2.getChar()
							local a8 = a2.getRoot(a7)
							local a9 = a2.getHum(a7)
							if not a8 or not a9 then
								return
							end
							if a2.getFlag("CharFreeze", _F) then
								if not a8.Anchored then
									a8.Anchored = _T
									M5.Fly.freezeOwned = _T
								end
							elseif M5.Fly.freezeOwned then
								M5.Fly.freezeOwned = _F
								a8.Anchored = _F
							end
							if a2.getFlag("CharSpin", _F) then
								local a_ = _tn(a2.getFlag("CharSpinSpeed", 40)) or 40
								a8.CFrame = a8.CFrame * _ca(0, _mr(a_), 0)
							end
							if a9.FloorMaterial ~= Enum.Material.Air and a8.Position.Y > -40 then
								M5.LastSafeCF = a8.CFrame
							end
							if a2.getFlag("AntiVoid", _F) then
								local a_ = _tn(a2.getFlag("AntiVoidY", -120)) or -120
								if a8.Position.Y < a_ and M5.LastSafeCF then
									a8.AssemblyLinearVelocity = _V3.zero
									a8.CFrame = M5.LastSafeCF + _vn(0, 4, 0)
								end
							end
						end
						function a6.applyInvisible(a7)
							local a8 = a2.getChar()
							if not a8 then
								return
							end
							for _, a9 in _ip(a8:GetDescendants()) do
								if a9:IsA("BasePart") or a9:IsA("Decal") then
									if a7 then
										if a9:GetAttribute("ZeroOrigTrans") == nil then
											a9:SetAttribute("ZeroOrigTrans", a9.Transparency)
										end
										a9.Transparency = 1
									else
										local a_ = a9:GetAttribute("ZeroOrigTrans")
										if a_ ~= nil then
											a9.Transparency = a_
											a9:SetAttribute("ZeroOrigTrans", nil)
										end
									end
								end
							end
						end
						function a6.applyMapBoundsBypass(a7)
							local ws = a2.getWorkspace()
							if not ws then
								return
							end
							if a7 then
								for _, a8 in _ip(ws:GetDescendants()) do
									if a8:IsA("BasePart") and not a8:IsDescendantOf(a2.getChar() or ws) then
										local ln = _slw(a8.Name)
										if
											ln:find("barrier")
											or ln:find("border")
											or ln:find("boundary")
											or ln:find("inviswall")
										then
											if M5.SavedBoundsCollide[a8] == nil then
												M5.SavedBoundsCollide[a8] = a8.CanCollide
											end
											a8.CanCollide = _F
										end
									end
								end
							else
								for a8, a9 in _pr(M5.SavedBoundsCollide) do
									if a8 and a8.Parent and a8:IsA("BasePart") then
										a8.CanCollide = a9
									end
								end
								table.clear(M5.SavedBoundsCollide)
							end
						end
					end
					local a7 = {}
					do
						function a7.applyFullbright(a8)
							if not aT then
								return
							end
							if a8 then
								if M5.SavedLighting.Brightness == nil then
									M5.SavedLighting.Brightness = aT.Brightness
									M5.SavedLighting.ClockTime = aT.ClockTime
									M5.SavedLighting.Ambient = aT.Ambient
									M5.SavedLighting.OutdoorAmbient = aT.OutdoorAmbient
									M5.SavedLighting.GlobalShadows = aT.GlobalShadows
								end
								aT.Ambient = _cn(1, 1, 1)
								aT.OutdoorAmbient = _cn(1, 1, 1)
								aT.Brightness = 2
								aT.ClockTime = 14
								aT.GlobalShadows = _F
							elseif M5.SavedLighting.Brightness ~= nil then
								aT.Brightness = M5.SavedLighting.Brightness
								aT.ClockTime = M5.SavedLighting.ClockTime
								aT.Ambient = M5.SavedLighting.Ambient
								aT.OutdoorAmbient = M5.SavedLighting.OutdoorAmbient
								if not a2.getFlag("NoShadows", _F) and not a2.getFlag("FPSBoost", _F) then
									aT.GlobalShadows = M5.SavedLighting.GlobalShadows
								end
								M5.SavedLighting.Brightness = nil
							end
						end
						function a7.applyNoShadows(a8)
							if not aT then
								return
							end
							if a8 then
								if M5.SavedLighting.GlobalShadowsOnly == nil then
									M5.SavedLighting.GlobalShadowsOnly = aT.GlobalShadows
								end
								aT.GlobalShadows = _F
							elseif M5.SavedLighting.GlobalShadowsOnly ~= nil then
								if not a2.getFlag("Fullbright", _F) and not a2.getFlag("FPSBoost", _F) then
									aT.GlobalShadows = M5.SavedLighting.GlobalShadowsOnly
								end
								M5.SavedLighting.GlobalShadowsOnly = nil
							end
						end
						function a7.applyNoFog(a8)
							if not aT then
								return
							end
							if a8 then
								if M5.SavedLighting.FogEnd == nil then
									M5.SavedLighting.FogEnd = aT.FogEnd
									M5.SavedLighting.FogStart = aT.FogStart
								end
								aT.FogEnd = 1000000
								aT.FogStart = 999999
								for _, ch in _ip(aT:GetChildren()) do
									if ch:IsA("Atmosphere") then
										if M5.SavedAtmosphere[ch] == nil then
											M5.SavedAtmosphere[ch] = ch.Density
										end
										ch.Density = 0
									end
								end
							else
								if M5.SavedLighting.FogEnd ~= nil then
									aT.FogEnd = M5.SavedLighting.FogEnd
									aT.FogStart = M5.SavedLighting.FogStart or 0
									M5.SavedLighting.FogEnd = nil
									M5.SavedLighting.FogStart = nil
								end
								if not a2.getFlag("NoAtmosphere", _F) then
									for a9, a_ in _pr(M5.SavedAtmosphere) do
										if a9 and a9.Parent then
											a9.Density = a_
										end
										M5.SavedAtmosphere[a9] = nil
									end
								end
							end
						end
						function a7.applyNoAtmosphere(a8)
							if not aT then
								return
							end
							if a8 then
								for _, ch in _ip(aT:GetChildren()) do
									if ch:IsA("Atmosphere") then
										if M5.SavedAtmosphere[ch] == nil then
											M5.SavedAtmosphere[ch] = ch.Density
										end
										ch.Density = 0
									end
								end
							else
								for a9, a_ in _pr(M5.SavedAtmosphere) do
									if a9 and a9.Parent then
										a9.Density = a_
									end
									M5.SavedAtmosphere[a9] = nil
								end
							end
						end
						function a7.applyFpsBoost(a8)
							if not aT then
								return
							end
							if a8 then
								if M5.SavedLighting.BoostShadows == nil then
									M5.SavedLighting.BoostShadows = aT.GlobalShadows
								end
								aT.GlobalShadows = _F
								for _, a9 in _ip(aT:GetChildren()) do
									if
										a9:IsA("PostEffect")
										or a9:IsA("BloomEffect")
										or a9:IsA("SunRaysEffect")
										or a9:IsA("DepthOfFieldEffect")
										or a9:IsA("BlurEffect")
									then
										if M5.SavedPostEffects[a9] == nil then
											M5.SavedPostEffects[a9] = a9.Enabled
										end
										a9.Enabled = _F
									end
								end
							else
								if
									M5.SavedLighting.BoostShadows ~= nil
									and not a2.getFlag("Fullbright", _F)
									and not a2.getFlag("NoShadows", _F)
								then
									aT.GlobalShadows = M5.SavedLighting.BoostShadows
								end
								M5.SavedLighting.BoostShadows = nil
								for a9, a_ in _pr(M5.SavedPostEffects) do
									if a9 and a9.Parent then
										a9.Enabled = a_
									end
									M5.SavedPostEffects[a9] = nil
								end
							end
						end
						function a7.applyRemoveDecals(a8)
							local ws = a2.getWorkspace()
							if not ws then
								return
							end
							if a8 then
								for _, a9 in _ip(ws:GetDescendants()) do
									if a9:IsA("Decal") or a9:IsA("Texture") then
										if M5.SavedDecalTrans[a9] == nil then
											M5.SavedDecalTrans[a9] = a9.Transparency
										end
										a9.Transparency = 1
									end
								end
							else
								for a9, a_ in _pr(M5.SavedDecalTrans) do
									if a9 and a9.Parent then
										a9.Transparency = a_
									end
									M5.SavedDecalTrans[a9] = nil
								end
							end
						end
						local function a8(a9)
							if not a9 or not a9.Parent then
								return
							end
							if a9:IsA("ParticleEmitter") or a9:IsA("Beam") or a9:IsA("Trail") then
								if M5.SavedParticleEnabled[a9] == nil then
									M5.SavedParticleEnabled[a9] = a9.Enabled
								end
								a9.Enabled = _F
							elseif a9.Name:match("FX$") and a9:IsA("BasePart") then
								if M5.SavedDecalTrans[a9] == nil then
									M5.SavedDecalTrans[a9] = a9.Transparency
								end
								a9.Transparency = 1
							end
						end
						function a7.applyRemoveParticles(a9)
							a2.disconnectList(M5.RemovalConns)
							local ws = a2.getWorkspace()
							if not ws then
								return
							end
							if a9 then
								for _, a_ in _ip(ws:GetDescendants()) do
									a8(a_)
								end
								a2.trackConn(
									ws.DescendantAdded:Connect(function(a_)
										if not S.Unloaded and a2.getFlag("RemoveParticles", _F) then
											a8(a_)
										end
									end),
									M5.RemovalConns
								)
							else
								for a_, ba in _pr(M5.SavedParticleEnabled) do
									if a_ and a_.Parent then
										a_.Enabled = ba
									end
									M5.SavedParticleEnabled[a_] = nil
								end
							end
						end
						function a7.applyFocusFpsCap()
							if not a2.getFlag("FpsCapEnabled", _F) then
								return
							end
							local a9 = _tn(a2.getFlag("ForegroundFpsCap", 0)) or 0
							local a_ = _tn(a2.getFlag("BackgroundFpsCap", 15)) or 15
							local ba = a2.getFlag("Background3DRender", _T)
							if type(setfpscap) == "function" then
								if M5.FocusCap.focused then
									_pc(setfpscap, a9 > 0 and a9 or 999)
								else
									_pc(setfpscap, a_ > 0 and a_ or 15)
								end
							end
							if aN and type(aN.Set3dRenderingEnabled) == "function" then
								if M5.FocusCap.focused then
									_pc(aN.Set3dRenderingEnabled, aN, _T)
								else
									_pc(aN.Set3dRenderingEnabled, aN, ba)
								end
							end
						end
						function a7.stepFpsMeter(dt)
							local a9 = M5.FpsMeter
							a9.frameCount += 1
							local a_ = a2.now()
							if a9.lastSample == 0 then
								a9.lastSample = a_
							end
							local ba = a_ - a9.lastSample
							if ba >= 0.4 then
								a9.fps = _mf((a9.frameCount / ba) + 0.5)
								a9.frameCount = 0
								a9.lastSample = a_
							end
							if a2.getFlag("ShowFpsOverlay", _F) and a2.hasDrawing() then
								if not a9.drawing then
									a9.drawing = a2.createDrawing(
										"Text",
										{
											Size = 14,
											Outline = _T,
											Color = _cr(145, 240, 175),
											Position = _v2(18, 18),
											Visible = _F,
											ZIndex = 6,
										}
									)
								end
								if a9.drawing then
									local bc = 0
									if aY then
										_pc(function()
											bc = _mf(aY.Network.ServerStatsItem["Data Ping"]:GetValue())
										end)
									end
									a9.drawing.Text = _sf("KatalystHub ABA | %d FPS | %dms", a9.fps, bc)
									a9.drawing.Visible = _T
								end
							elseif a9.drawing then
								a9.drawing.Visible = _F
							end
						end
						function a7.applyCameraSettings()
							local a9 = a2.getCamera()
							if a9 then
								local a_ = a2.getFlag("CustomFovEnabled", _F)
								if a_ and not a2.getFlag("CameraZoomActive", _F) then
									if M5.SavedCamera.FieldOfView == nil then
										M5.SavedCamera.FieldOfView = a9.FieldOfView
									end
									a9.FieldOfView = _tn(a2.getFlag("CustomFov", 70)) or 70
								elseif
									not a_
									and not a2.getFlag("CameraZoomActive", _F)
									and M5.SavedCamera.FieldOfView ~= nil
								then
									a9.FieldOfView = M5.SavedCamera.FieldOfView
									M5.SavedCamera.FieldOfView = nil
								end
							end
							if aZ then
								if a2.getFlag("InfiniteZoom", _F) then
									if M5.SavedCamera.MaxZoom == nil then
										M5.SavedCamera.MaxZoom = aZ.CameraMaxZoomDistance
									end
									aZ.CameraMaxZoomDistance = 10000
								elseif M5.SavedCamera.MaxZoom ~= nil then
									aZ.CameraMaxZoomDistance = M5.SavedCamera.MaxZoom
									M5.SavedCamera.MaxZoom = nil
								end
							end
						end
						function a7.applyZoom(a9)
							local a_ = a2.getCamera()
							if not a_ then
								return
							end
							if a9 then
								if M5.SavedCamera.ZoomFov == nil then
									M5.SavedCamera.ZoomFov = a_.FieldOfView
								end
								if aS and M5.SavedCamera.MouseSens == nil then
									M5.SavedCamera.MouseSens = aS.MouseDeltaSensitivity
								end
								local ba = _mx(_tn(a2.getFlag("CameraZoomScale", 3)) or 3, 1)
								a_.FieldOfView = _mc(70 / ba, 8, 70)
								if aS then
									aS.MouseDeltaSensitivity = _mc(1 / ba, 0.1, 1)
								end
							else
								if M5.SavedCamera.ZoomFov ~= nil then
									a_.FieldOfView = a2.getFlag("CustomFovEnabled", _F)
											and (_tn(a2.getFlag("CustomFov", 70)) or 70)
										or M5.SavedCamera.ZoomFov
									M5.SavedCamera.ZoomFov = nil
								end
								if aS and M5.SavedCamera.MouseSens ~= nil then
									aS.MouseDeltaSensitivity = M5.SavedCamera.MouseSens
									M5.SavedCamera.MouseSens = nil
								end
							end
						end
						function a7.restoreFreecam()
							local fc = M5.Freecam
							fc.active = _F
							local a9 = a2.getCamera()
							if a9 then
								if fc.savedType ~= nil then
									_pc(function()
										a9.CameraType = fc.savedType
									end)
								end
								if fc.savedCF ~= nil then
									_pc(function()
										a9.CFrame = fc.savedCF
									end)
								end
								if fc.savedFocus ~= nil then
									_pc(function()
										a9.Focus = fc.savedFocus
									end)
								end
							end
							fc.savedType = nil
							fc.savedCF = nil
							fc.savedFocus = nil
							if aS then
								if fc.savedMouseBehavior ~= nil then
									_pc(function()
										aS.MouseBehavior = fc.savedMouseBehavior
									end)
								end
							end
							fc.savedMouseBehavior = nil
							local a_ = a2.getRoot()
							if a_ and fc.savedRootAnchored ~= nil then
								a_.Anchored = fc.savedRootAnchored
							end
							fc.savedRootAnchored = nil
						end
						function a7.stepFreecam(dt)
							local on = a2.getFlag("Freecam", _F)
							local fc = M5.Freecam
							if not on then
								if fc.active then
									a7.restoreFreecam()
								end
								return
							end
							local a9 = a2.getCamera()
							if not a9 then
								return
							end
							if not fc.active then
								fc.savedType = a9.CameraType
								fc.savedCF = a9.CFrame
								fc.savedFocus = a9.Focus
								if aS then
									fc.savedMouseBehavior = aS.MouseBehavior
								end
								local rx, ry = a9.CFrame:ToOrientation()
								fc.pitch = rx
								fc.yaw = ry
								fc.currentCF = a9.CFrame
								local a_ = a2.getRoot()
								if a_ then
									fc.savedRootAnchored = a_.Anchored
									a_.Anchored = _T
								end
								fc.active = _T
								a9.CameraType = Enum.CameraType.Scriptable
								return
							end
							a9.CameraType = Enum.CameraType.Scriptable
							if aS and not a2.isTyping() then
								if aS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									aS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
									local a_ = aS:GetMouseDelta()
									fc.yaw = fc.yaw - a_.X * 0.004
									fc.pitch = _mc(fc.pitch - a_.Y * 0.004, -1.48, 1.48)
								else
									aS.MouseBehavior = Enum.MouseBehavior.Default
								end
								local a_ = (aS:IsKeyDown(Enum.KeyCode.W) and 1 or 0)
									- (aS:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
								local ba = (aS:IsKeyDown(Enum.KeyCode.D) and 1 or 0)
									- (aS:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
								local bc = (aS:IsKeyDown(Enum.KeyCode.E) and 1 or 0)
									- (aS:IsKeyDown(Enum.KeyCode.Q) and 1 or 0)
								local bd = (_tn(a2.getFlag("FreecamSpeed", 60)) or 60) * (fc.navSpeed or 1)
								if aS:IsKeyDown(Enum.KeyCode.LeftShift) then
									bd = bd * 2.5
								end
								local be = _CF.fromOrientation(fc.pitch, fc.yaw, 0)
								local bg = (be.LookVector * a_ + be.RightVector * ba + _vn(0, bc, 0))
									* bd
									* _mn(dt or 0.016, 0.1)
								local bh = (fc.currentCF and fc.currentCF.Position or a9.CFrame.Position) + bg
								fc.currentCF = _cf(bh) * be
								a9.CFrame = fc.currentCF
								a9.Focus = fc.currentCF
							end
						end
						function a7.setSpectate(a9)
							local st = M5.Spectate
							st.targetName = _ts(a9 or "")
							local a_ = a2.getCamera()
							if not a_ then
								return
							end
							if
								not a2.getFlag("SpectateEnabled", _F)
								or st.targetName == ""
								or st.targetName == "-- None --"
							then
								st.active = _F
								local ba = a2.getHum()
								if ba and a_.CameraSubject ~= ba then
									a_.CameraSubject = ba
								end
								return
							end
							local ba = aM and aM:FindFirstChild(st.targetName)
							local bc = ba and ba.Character and ba.Character:FindFirstChildOfClass("Humanoid")
							if bc then
								st.active = _T
								a_.CameraSubject = bc
							else
								a2.notify("Spectate", "Target has no active character: " .. st.targetName, 2, "Warning")
							end
						end
						function a7.stepSpectate()
							local st = M5.Spectate
							local a9 = a2.now()
							if a9 - (st.lastCheck or 0) < 0.25 then
								return
							end
							st.lastCheck = a9
							if not a2.getFlag("SpectateEnabled", _F) then
								if st.active then
									a7.setSpectate(nil)
								end
								return
							end
							local a_ = a2.getCamera()
							if not a_ or not aM then
								return
							end
							local ba = _ts(a2.getFlag("SpectateTarget", st.targetName or ""))
							if ba ~= "" and ba ~= "-- None --" then
								local bc = aM:FindFirstChild(ba)
								local bd = bc and bc.Character and bc.Character:FindFirstChildOfClass("Humanoid")
								if bd and a_.CameraSubject ~= bd then
									st.active = _T
									a_.CameraSubject = bd
								elseif not bd and st.active then
									a7.setSpectate(nil)
								end
							end
						end
					end
					local a8 = {}
					do
						function a8.pulseIdle()
							if not aQ then
								return
							end
							_pc(function()
								aQ:CaptureController()
								aQ:ClickButton2(_v2(0, 0))
							end)
						end
						function a8.setAntiAfk(a9)
							M5.AfkState.active = a9 and _T or _F
							M5.AfkState.gen += 1
							local a_ = M5.AfkState.gen
							if a9 then
								a8.pulseIdle()
								_tks(function()
									while M5.AfkState.active and M5.AfkState.gen == a_ and not S.Unloaded do
										_tkw(60)
										if M5.AfkState.active and M5.AfkState.gen == a_ and not S.Unloaded then
											a8.pulseIdle()
										end
									end
								end)
							end
						end
						function a8.setAntiKick(a9)
							if
								a9
								and not M5.AntiKick.hooked
								and type(hookmetamethod) == "function"
								and type(getnamecallmethod) == "function"
							then
								M5.AntiKick.hooked = _T
								local a_
								a_ = hookmetamethod(game, "__namecall", function(self, ...)
									local ba = getnamecallmethod()
									if a2.getFlag("AntiKick", _F) and self == aZ and (ba == "Kick" or ba == "kick") then
										return nil
									end
									return a_(self, ...)
								end)
								M5.AntiKick.origNamecall = a_
							elseif
								not a9
								and M5.AntiKick.hooked
								and type(hookmetamethod) == "function"
								and M5.AntiKick.origNamecall
							then
								_pc(hookmetamethod, game, "__namecall", M5.AntiKick.origNamecall)
								M5.AntiKick.hooked = _F
								M5.AntiKick.origNamecall = nil
							end
						end
						function a8.canSendWebhook()
							local a9 = M5.WebhookBucket
							local a_ = a2.now()
							if a_ < a9.readyAt then
								return _F
							end
							for i = #a9.used, 1, -1 do
								if a_ - a9.used[i] >= 62 then
									_trm(a9.used, i)
								end
							end
							return #a9.used < a9.perMinute
						end
						function a8.sendWebhook(a9, a_, ba, bc)
							local bd = _ts(a2.getFlag("WebhookUrl", "")):match("^%s*(.-)%s*$")
							if
								not bd:match("^https://discord%.com/api/webhooks/")
								and not bd:match("^https://discordapp%.com/api/webhooks/")
							then
								return _F, "Invalid Discord webhook URL"
							end
							if not a8.canSendWebhook() then
								return _F, "Rate limited"
							end
							if not aP then
								return _F, "HttpService unavailable"
							end
							local be = {
								title = _ts(a9 or "Katalyst ABA"),
								description = _ts(a_ or ""),
								color = _tn(ba) or 7506394,
								fields = type(bc) == "table" and bc or nil,
								footer = { text = "Katalyst • ABA" },
							}
							local bg = aP:JSONEncode({ username = "Katalyst ABA", embeds = { be } })
							_tin(M5.WebhookBucket.used, a2.now())
							local ok, bh = a2.httpRequest({
								Url = bd,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bg,
							})
							if
								ok
								and type(bh) == "table"
								and (bh.StatusCode == 200 or bh.StatusCode == 204 or bh.StatusCode == nil)
							then
								return _T, "Sent"
							end
							return _F, "HTTP request failed"
						end
						local a9 = { 4369974, 3233389 }
						local a_ = {
							"mod",
							"moderator",
							"admin",
							"administrator",
							"dev",
							"developer",
							"staff",
							"owner",
							"tester",
							"contributor",
						}
						function a8.checkStaffPlayer(ba)
							if not ba or ba == aZ or not a2.getFlag("StaffDetector", _T) then
								return
							end
							if M5.StaffAlerted[ba.UserId] then
								return
							end
							_tks(function()
								for _, bc in _ip(a9) do
									local bd, be = _pc(ba.GetRoleInGroup, ba, bc)
									if bd and type(be) == "string" and be ~= "Guest" then
										local bg = _slw(be)
										for _, kw in _ip(a_) do
											if bg:find(kw, 1, _T) then
												M5.StaffAlerted[ba.UserId] = _T
												local bh = a3.isEnabled() and "A staff member" or ba.Name
												local bi = _sf("%s is in staff group %d (%s)", bh, bc, be)
												a2.notify("Staff Detector", bi, 10, "Warning")
												if a2.getFlag("WebhookOnStaff", _F) then
													a8.sendWebhook("Staff Detected", bi, 16734003)
												end
												if a2.getFlag("AutoHopOnStaff", _F) and type(aI.hop) == "function" then
													_tkd(0.6, function()
														aK("AutoHopStaff", aI.hop)
													end)
												end
												return
											end
										end
									end
								end
							end)
						end
						function a8.checkLegacyPlayer(ba)
							if not ba or ba == aZ or not a2.getFlag("LegacyDetector", _T) then
								return
							end
							if M5.LegacyAlerted[ba.UserId] then
								return
							end
							local bc = ba:GetAttribute("Legacy") == _T or ba:GetAttribute("AlphaTester") == _T
							local bd = ba.Character
							if not bc and bd then
								for _, ch in _ip(bd:GetChildren()) do
									if
										(ch:IsA("Accessory") or ch:IsA("Shirt") or ch:IsA("Pants") or ch:IsA("Model"))
										and _slw(ch.Name):find("legacy")
									then
										bc = _T
										break
									end
								end
							end
							local bp = a2.getBackpack(ba)
							if not bc and bp then
								for _, ch in _ip(bp:GetChildren()) do
									if _slw(ch.Name):find("legacy") then
										bc = _T
										break
									end
								end
							end
							if bc then
								M5.LegacyAlerted[ba.UserId] = _T
								local be = a3.isEnabled() and "" or (" (" .. ba.Name .. ")")
								a2.notify("Legacy", "A Legacy player is in your game." .. be, 6, "Info")
							end
						end
						function a8.scanAllPlayers(ba)
							if not aM then
								return
							end
							local bc = ba and { ba } or aM:GetPlayers()
							for _, bd in _ip(bc) do
								if bd ~= aZ then
									a8.checkStaffPlayer(bd)
									a8.checkLegacyPlayer(bd)
								end
							end
						end
					end
					local a9 = {}
					do
						local a_ = "KatalystHub/ABA/recent_servers.json"
						local ba = "KatalystHub/ABA/rejoin_spot.json"
						a9.WORLD_PLACES = {
							["Main Place"] = a0,
							["Afk World"] = a1,
							["Ranked"] = 2008032602,
							["Training / Private"] = 3780918737,
							["Gon Exe"] = 5240600335,
							["Tournament / Alt"] = 14597298866,
						}
						function a9.loadRecentServers()
							table.clear(M5.RecentServers)
							local bc = a2.safeReadFile(a_)
							if not bc or not aP then
								return M5.RecentServers
							end
							local ok, bd = _pc(aP.JSONDecode, aP, bc)
							if not ok or type(bd) ~= "table" then
								return M5.RecentServers
							end
							local be = a2.unixTime()
							for k, v in _pr(bd) do
								if type(k) == "string" and _tn(v) then
									M5.RecentServers[k] = _tn(v) or be
								elseif type(v) == "string" then
									M5.RecentServers[v] = be
								end
							end
							return M5.RecentServers
						end
						function a9.saveRecentServers()
							if not aP then
								return _F
							end
							local bc = {}
							local bd = a2.unixTime()
							for be, ts in _pr(M5.RecentServers) do
								if bd - (_tn(ts) or 0) < 7200 then
									bc[_ts(be)] = _tn(ts) or bd
								end
							end
							local ok, be = _pc(aP.JSONEncode, aP, bc)
							if ok and type(be) == "string" then
								return a2.safeWriteFile(a_, be)
							end
							return _F
						end
						function a9.recordCurrentServer()
							if game and type(game.JobId) == "string" and #game.JobId > 0 then
								M5.RecentServers[game.JobId] = a2.unixTime()
								a9.saveRecentServers()
							end
						end
						function a9.fetchPublicServers(bc, bd)
							local be = (bc == "Asc") and "Asc" or "Desc"
							local bg = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								be
							)
							if type(bd) == "string" and #bd > 0 then
								bg = bg .. "&cursor=" .. aP:UrlEncode(bd)
							end
							local ok, bh = a2.httpRequest({ Url = bg, Method = "GET" })
							if not ok or type(bh) ~= "table" or type(bh.Body) ~= "string" or not aP then
								return {}, nil
							end
							local bi, bj = _pc(aP.JSONDecode, aP, bh.Body)
							if not bi or type(bj) ~= "table" or type(bj.data) ~= "table" then
								return {}, nil
							end
							local bk = {}
							for _, bm in _ip(bj.data) do
								if type(bm) == "table" and type(bm.id) == "string" and bm.id ~= game.JobId then
									local bn = _tn(bm.playing) or 0
									local bo = _tn(bm.maxPlayers) or 100
									if bn < bo then
										_tin(bk, bm)
									end
								end
							end
							return bk, bj.nextPageCursor
						end
						function a9.refreshBrowser()
							local bc = _ts(a2.getFlag("HopTo", "Lowest Ping"))
							local bd = a9.fetchPublicServers(bc == "Smallest" and "Asc" or "Desc")
							table.clear(M5.ServerLookup)
							table.clear(M5.ServerEntries)
							local be = {}
							for bg, bh in _ip(bd) do
								local bi = bh.ping and (_ts(_mf(bh.ping)) .. "ms") or "?ms"
								local bj = _sf(
									"#%d  %d/%d players  %s  [%s]",
									bg,
									bh.playing or 0,
									bh.maxPlayers or 0,
									bi,
									bh.id:sub(1, 8)
								)
								_tin(be, bj)
								M5.ServerLookup[bj] = bh.id
								_tin(M5.ServerEntries, { label = bj, data = bh })
							end
							if #be == 0 then
								_tin(be, "-- No servers found --")
							end
							if
								aC
								and type(aC.Options) == "table"
								and aC.Options.ServerPick
								and type(aC.Options.ServerPick.SetValues) == "function"
							then
								aC.Options.ServerPick:SetValues(be)
							end
							if M5.Labels.ServerStatus then
								M5.Labels.ServerStatus:SetText(_sf("Found %d available servers", #bd))
							end
							return bd
						end
						function a9.hopExtended()
							a9.loadRecentServers()
							local bc = _ts(a2.getFlag("HopTo", "Lowest Ping"))
							local bd = a2.getFlag("AvoidRecentServers", _T)
							local be = a9.fetchPublicServers(bc == "Smallest" and "Asc" or "Desc")
							if #be == 0 then
								a2.notify("Server Hop", "No other server found, rejoining", 3, "Warning")
								if aO and aZ then
									_pc(aO.TeleportToPlaceInstance, aO, game.PlaceId, game.JobId, aZ)
								end
								return
							end
							local bg = {}
							if bd then
								for _, bh in _ip(be) do
									if not M5.RecentServers[bh.id] then
										_tin(bg, bh)
									end
								end
							end
							if #bg == 0 then
								bg = be
							end
							local bh = bg[1]
							if bc == "Random" then
								bh = bg[math.random(1, #bg)]
							elseif bc == "Lowest Ping" then
								for _, bi in _ip(bg) do
									if (bi.ping or math.huge) < (bh.ping or math.huge) then
										bh = bi
									end
								end
							end
							a9.recordCurrentServer()
							M5.RecentServers[bh.id] = a2.unixTime()
							a9.saveRecentServers()
							if a2.getFlag("WebhookOnHop", _F) then
								a8.sendWebhook(
									"Server Hop",
									_sf("Hopping to %s (%d/%d players)", bh.id, bh.playing or 0, bh.maxPlayers or 0),
									5793266
								)
							end
							a2.notify(
								"Server Hop",
								_sf("Hopping to a server with %d players", bh.playing or 0),
								3,
								"Info"
							)
							if aO and aZ then
								local bi = _pc(aO.TeleportToPlaceInstance, aO, game.PlaceId, bh.id, aZ)
								if not bi then
									a2.notify("Server Hop", "Couldn't join that server", 3, "Error")
								end
							end
						end
						function a9.joinPickedServer()
							local bc = _ts(a2.getFlag("ServerPick", ""))
							local bd = M5.ServerLookup[bc]
							if not bd then
								a2.notify("Server Browser", "Pick a server first", 2, "Warning")
								return
							end
							a9.recordCurrentServer()
							if aO and aZ then
								local ok = _pc(aO.TeleportToPlaceInstance, aO, game.PlaceId, bd, aZ)
								if not ok then
									a2.notify("Server Browser", "That server's gone", 3, "Error")
								end
							end
						end
						function a9.joinPrivateOrLink(bc)
							local bd =
								_ts(bc or a2.getFlag("PrivateWorldCode", a2.getFlag("ServerLinkInput", ""))):match(
									"^%s*(.-)%s*$"
								)
							if #bd == 0 then
								a2.notify(
									"Private World",
									"Paste a private server code, link, or Job ID first",
									3,
									"Warning"
								)
								return
							end
							local be = bd:match("privateServerLinkCode=([%w%-%_]+)")
							if be and #be >= 6 then
								local bg = _tn(bd:match("/games/(%d+)"))
									or _tn(bd:match("placeId=(%d+)"))
									or game.PlaceId
								if aO and aZ then
									local ok = _pc(aO.TeleportToPrivateServer, aO, bg, be, { aZ })
									if not ok then
										_pc(aO.TeleportAsync, aO, bg, { aZ })
									end
								end
								return
							end
							local bg = _tn(bd:match("/games/(%d+)")) or _tn(bd:match("placeId=(%d+)")) or game.PlaceId
							local bh = bd:match("gameInstanceId=([%w%-]+)") or bd:match("^([%w%-]+)$")
							if bh and #bh >= 8 and aO and aZ then
								local ok = _pc(aO.TeleportToPlaceInstance, aO, bg, bh, aZ)
								if not ok then
									a2.notify("Server", "Couldn't join that server", 3, "Error")
								end
								return
							end
							if aO and aZ then
								local bi = _pc(aO.TeleportToPrivateServer, aO, game.PlaceId, bd, { aZ })
								if not bi then
									a2.notify("Private World", "That isn't a valid server link or code", 3, "Error")
								end
							end
						end
						function a9.restoreSavedSpotIfPresent()
							if not a2.getFlag("AutoRestoreRejoinSpot", _F) then
								return
							end
							local bc = a2.safeReadFile(ba)
							if not bc or not aP then
								return
							end
							local ok, bd = _pc(aP.JSONDecode, aP, bc)
							if
								not ok
								or type(bd) ~= "table"
								or bd.place ~= game.PlaceId
								or type(bd.cf) ~= "table"
								or #bd.cf ~= 12
							then
								return
							end
							if a2.unixTime() - (_tn(bd.at) or 0) > 600 then
								return
							end
							local be = a2.getRoot()
							if be then
								local bg, cf = _pc(_CF.new, table.unpack(bd.cf))
								if bg and _tf(cf) == "CFrame" then
									be.CFrame = cf
									a2.notify("Server", "Restored rejoin spot", 2, "Info")
								end
							end
						end
					end
					do
						local a_ = aE.EspTab
						local ba = aE.ClientTab
						local bc = aE.ServerTab
						a2.bindOnChanged("PlayerESPColor", function(bd)
							if _tf(bd) == "Color3" then
								a4.refreshColors(bd)
							end
						end)
						a2.bindOnChanged("ShowLocalESP", function(on)
							if not aZ then
								return
							end
							if on then
								a4.addTarget(aZ)
							else
								a4.destroyEntry(aZ)
							end
						end)
						a2.bindOnChanged("PlayerESPEnabled", function(on)
							if not on then
								for _, bd in _pr(M5.EspCache) do
									a4.hideEntry(bd)
								end
							end
						end)
						a2.bindOnChanged("HudESPEnabled", function(on)
							if not on then
								for _, bd in _pr(M5.HudCache) do
									a5.hideEntry(bd)
								end
							end
						end)
						a2.bindOnChanged("FPSBoost", function(on)
							a7.applyFpsBoost(on)
						end)
						a2.bindOnChanged("RemoveDecals", function(on)
							a7.applyRemoveDecals(on)
						end)
						a2.bindOnChanged("RemoveParticles", function(on)
							a7.applyRemoveParticles(on)
						end)
						a2.bindOnChanged("NoAtmosphere", function(on)
							a7.applyNoAtmosphere(on)
						end)
						a2.bindOnChanged("AntiAfk", function(on)
							a8.setAntiAfk(on)
						end)
						a2.bindOnChanged("AntiKick", function(on)
							a8.setAntiKick(on)
						end)
						if a_ and type(a_.AddGroupbox) == "function" then
							local bd = a_:AddGroupbox("ESP Styling & Filters", "brush")
							a2.addMissingToggle(bd, "ESPFill", {
								Text = "Filled Boxes",
								Description = "Fills player boxes with translucent color",
								Default = _F,
								Callback = function(v)
									aF.ESPFill = v
								end,
							})
							a2.addMissingToggle(bd, "ESPTracers", {
								Text = "Tracers",
								Description = "Draws lines from screen bottom to players",
								Default = _F,
								Callback = function(v)
									aF.ESPTracers = v
								end,
							})
							a2.addMissingToggle(bd, "StreamProofESP", {
								Text = "Stream-Proof ESP",
								Description = "Uses Drawing overlay only (hides Highlight/Billboard instances)",
								Default = _F,
								Callback = function(v)
									aF.StreamProofESP = v
									if v then
										for _, be in _pr(M5.EspCache) do
											if be.Objects and be.Objects.Highlight then
												be.Objects.Highlight.Enabled = _F
											end
											if be.Objects and be.Objects.TargetHolder then
												be.Objects.TargetHolder.Visible = _F
											end
										end
									end
								end,
							})
							a2.addMissingToggle(bd, "EspGuiLabels", {
								Text = "Custom Font Mirror",
								Description = "Renders ScreenGui text labels using selected ESP font",
								Default = _F,
								Callback = function(v)
									aF.EspGuiLabels = v
								end,
							})
							a2.addMissingDropdown(bd, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = a2.FONT_NAMES,
								Default = "JetBrains Mono",
								Callback = function(v)
									if type(v) == "string" then
										aF.EspFont = v
										_tks(a4.setFont, v)
									end
								end,
							})
							a2.addMissingSlider(bd, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 14,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									aF.EspTextSize = _tn(v) or 14
								end,
							})
							a2.addMissingSlider(bd, "GlowT1", {
								Text = "Glow Opacity",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aF.GlowT1 = _tn(v) or 0.75
								end,
							})
							a2.addMissingSlider(bd, "ChamsFillT", {
								Text = "Chams Fill Trans",
								Default = 0.65,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aF.ChamsFillT = _tn(v) or 0.65
								end,
							})
							a2.addMissingColorPicker(bd, "ChamsColor", {
								Text = "Chams Color",
								Default = _cr(255, 255, 255),
								Callback = function(c)
									aF.ChamsColor = c
								end,
							})
							a2.addMissingColorPicker(bd, "BoxTopColor", {
								Text = "Box Glow Color",
								Default = _cr(115, 195, 255),
								Callback = function(c)
									aF.BoxTopColor = c
								end,
							})
							a2.addMissingInput(bd, "ESPWhitelist", {
								Text = "ESP Whitelist",
								Default = "",
								Placeholder = "name1, name2",
								Description = "Comma separated usernames to leave off",
								Callback = function(v)
									aF.ESPWhitelist = _ts(v or "")
									a4.setWhitelistRaw(v)
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Refresh ESP Targets",
									Callback = function()
										if
											aC
											and type(aC.Options) == "table"
											and aC.Options.ESPTargetPlayer
											and type(aC.Options.ESPTargetPlayer.SetValues) == "function"
										then
											aC.Options.ESPTargetPlayer:SetValues(a2.getOtherPlayerNames())
										end
										a2.notify("ESP", "Target player list refreshed", 2, "Info")
									end,
								})
							end
							local be = a_:AddGroupbox("Awakening & Cooldown HUD", "activity")
							a2.addMissingToggle(be, "HudESPBox", {
								Text = "HUD Box",
								Description = "A box around them",
								Default = _T,
								Callback = function(v)
									aF.HudESPBox = v
								end,
							})
							a2.addMissingToggle(be, "HudESPGlow", {
								Text = "HUD Box Glow",
								Description = "A glow around the HUD box",
								Default = _T,
								Callback = function(v)
									aF.HudESPGlow = v
								end,
							})
							a2.addMissingToggle(be, "HudESPFill", {
								Text = "HUD Filled Box",
								Description = "Fills the HUD box",
								Default = _F,
								Callback = function(v)
									aF.HudESPFill = v
								end,
							})
							a2.addMissingToggle(be, "HudESPInfo", {
								Text = "HUD Guard/Armor Info",
								Description = "Shows block, armor, and shield badges",
								Default = _T,
								Callback = function(v)
									aF.HudESPInfo = v
								end,
							})
							a2.addMissingToggle(be, "HudBillboardMode", {
								Text = "HUD World Billboards",
								Description = "Also show scaled world BillboardGuis above players",
								Default = _F,
								Callback = function(v)
									aF.HudBillboardMode = v
								end,
							})
							a2.addMissingToggle(be, "AwakeningHudOverlay", {
								Text = "Local Awakening HUD",
								Description = "Shows your awakening charge percentage on screen",
								Default = _F,
								Callback = function(v)
									aF.AwakeningHudOverlay = v
								end,
							})
							a2.addMissingToggle(be, "CooldownHudOverlay", {
								Text = "Local Cooldown HUD",
								Description = "Shows your 4 move slots and cooldown states on screen",
								Default = _F,
								Callback = function(v)
									aF.CooldownHudOverlay = v
								end,
							})
						end
						if ba and type(ba.AddGroupbox) == "function" then
							local bd = ba:AddGroupbox("Flight, Bounds & Character", "wind")
							local be = a2.addMissingToggle(bd, "Flyhack", {
								Text = "Fly",
								Description = "Fly around the map freely (WASD + Space/LCtrl)",
								Default = _F,
								Callback = function(v)
									aF.Flyhack = v
									a6.setFly(v)
								end,
							})
							if be and aC and type(aC.BindKeybind) == "function" then
								_pc(aC.BindKeybind, aC, be, { Mode = "Toggle" })
							end
							a2.addMissingSlider(bd, "FlySpeed", {
								Text = "Fly Speed",
								Description = "How fast you fly",
								Default = 80,
								Min = 15,
								Max = 350,
								Decimals = 0,
								Callback = function(v)
									aF.FlySpeed = _tn(v) or 80
								end,
							})
							a2.addMissingToggle(bd, "AntiSlowdown", {
								Text = "Anti Slowdown",
								Description = "Compensates when WalkSpeed drops below 16",
								Default = _F,
								Callback = function(v)
									aF.AntiSlowdown = v
								end,
							})
							a2.addMissingToggle(bd, "ForceHumanoidWalkSpeed", {
								Text = "Lock Humanoid WalkSpeed",
								Default = _F,
								Callback = function(v)
									aF.ForceHumanoidWalkSpeed = v
								end,
							})
							a2.addMissingToggle(bd, "CharFreeze", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									aF.CharFreeze = v
								end,
							})
							a2.addMissingToggle(bd, "CharSpin", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									aF.CharSpin = v
								end,
							})
							a2.addMissingSlider(bd, "CharSpinSpeed", {
								Text = "Spin Speed",
								Default = 40,
								Min = 5,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									aF.CharSpinSpeed = _tn(v) or 40
								end,
							})
							a2.addMissingToggle(bd, "CharInvisible", {
								Text = "Client Invisible",
								Description = "Makes your character invisible locally",
								Default = _F,
								Callback = function(v)
									aF.CharInvisible = v
									a6.applyInvisible(v)
								end,
							})
							a2.addMissingToggle(bd, "MapBoundsBypass", {
								Text = "Bypass Map Barriers",
								Description = "Disables collision on invisible boundary walls",
								Default = _F,
								Callback = function(v)
									aF.MapBoundsBypass = v
									a6.applyMapBoundsBypass(v)
								end,
							})
							a2.addMissingToggle(bd, "AntiVoid", {
								Text = "Anti Void",
								Description = "Teleports back to last safe ground if falling below Y floor",
								Default = _F,
								Callback = function(v)
									aF.AntiVoid = v
								end,
							})
							a2.addMissingSlider(bd, "AntiVoidY", {
								Text = "Void Floor Y",
								Default = -120,
								Min = -500,
								Max = 0,
								Decimals = 0,
								Callback = function(v)
									aF.AntiVoidY = _tn(v) or -120
								end,
							})
							local bg = ba:AddGroupbox("Lighting, FPS & Camera", "sun")
							a2.addMissingToggle(bg, "Fullbright", {
								Text = "Fullbright",
								Default = _F,
								Callback = function(v)
									aF.Fullbright = v
									a7.applyFullbright(v)
								end,
							})
							a2.addMissingToggle(bg, "NoShadows", {
								Text = "No Shadows",
								Default = _F,
								Callback = function(v)
									aF.NoShadows = v
									a7.applyNoShadows(v)
								end,
							})
							a2.addMissingToggle(bg, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									aF.NoFog = v
									a7.applyNoFog(v)
								end,
							})
							a2.addMissingToggle(bg, "ShowFpsOverlay", {
								Text = "FPS & Ping Overlay",
								Default = _F,
								Callback = function(v)
									aF.ShowFpsOverlay = v
								end,
							})
							a2.addMissingToggle(bg, "FpsCapEnabled", {
								Text = "Manage Focus FPS Cap",
								Default = _F,
								Callback = function(v)
									aF.FpsCapEnabled = v
									a7.applyFocusFpsCap()
								end,
							})
							a2.addMissingSlider(bg, "ForegroundFpsCap", {
								Text = "Foreground FPS (0=Max)",
								Default = 0,
								Min = 0,
								Max = 360,
								Decimals = 0,
								Callback = function(v)
									aF.ForegroundFpsCap = _tn(v) or 0
									a7.applyFocusFpsCap()
								end,
							})
							a2.addMissingSlider(bg, "BackgroundFpsCap", {
								Text = "Background FPS",
								Default = 15,
								Min = 5,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									aF.BackgroundFpsCap = _tn(v) or 15
									a7.applyFocusFpsCap()
								end,
							})
							a2.addMissingToggle(bg, "Background3DRender", {
								Text = "Render 3D Unfocused",
								Default = _T,
								Callback = function(v)
									aF.Background3DRender = v
									a7.applyFocusFpsCap()
								end,
							})
							a2.addMissingToggle(bg, "CustomFovEnabled", {
								Text = "Custom FOV",
								Default = _F,
								Callback = function(v)
									aF.CustomFovEnabled = v
									a7.applyCameraSettings()
								end,
							})
							a2.addMissingSlider(bg, "CustomFov", {
								Text = "Field of View",
								Default = 70,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									aF.CustomFov = _tn(v) or 70
									a7.applyCameraSettings()
								end,
							})
							a2.addMissingToggle(bg, "InfiniteZoom", {
								Text = "Infinite Camera Zoom",
								Default = _F,
								Callback = function(v)
									aF.InfiniteZoom = v
									a7.applyCameraSettings()
								end,
							})
							local bh = a2.addMissingToggle(bg, "CameraZoomActive", {
								Text = "Binocular Zoom",
								Default = _F,
								Callback = function(v)
									aF.CameraZoomActive = v
									a7.applyZoom(v)
								end,
							})
							if bh and aC and type(aC.BindKeybind) == "function" then
								_pc(aC.BindKeybind, aC, bh, { Mode = "Hold" })
							end
							a2.addMissingSlider(bg, "CameraZoomScale", {
								Text = "Zoom Magnification",
								Default = 3,
								Min = 1.5,
								Max = 8,
								Decimals = 1,
								Callback = function(v)
									aF.CameraZoomScale = _tn(v) or 3
								end,
							})
							local bi = a2.addMissingToggle(bg, "Freecam", {
								Text = "Freecam",
								Description = "Detaches camera (WASD/QE + hold RMB to look + scroll speed)",
								Default = _F,
								Callback = function(v)
									aF.Freecam = v
									if not v then
										a7.restoreFreecam()
									end
								end,
							})
							if bi and aC and type(aC.BindKeybind) == "function" then
								_pc(aC.BindKeybind, aC, bi, { Mode = "Toggle" })
							end
							a2.addMissingSlider(bg, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 60,
								Min = 10,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									aF.FreecamSpeed = _tn(v) or 60
								end,
							})
							a2.addMissingToggle(bg, "SpectateEnabled", {
								Text = "Spectate Player",
								Default = _F,
								Callback = function(v)
									aF.SpectateEnabled = v
									a7.setSpectate(v and a2.getFlag("SpectateTarget", "") or nil)
								end,
							})
							a2.addMissingDropdown(bg, "SpectateTarget", {
								Text = "Spectate Target",
								Values = a2.getOtherPlayerNames(),
								Default = "-- None --",
								Callback = function(v)
									aF.SpectateTarget = _ts(v or "-- None --")
									if a2.getFlag("SpectateEnabled", _F) then
										a7.setSpectate(aF.SpectateTarget)
									end
								end,
							})
							if type(bg.AddButton) == "function" then
								bg:AddButton({
									Text = "Refresh Spectate List",
									Callback = function()
										if
											aC
											and type(aC.Options) == "table"
											and aC.Options.SpectateTarget
											and type(aC.Options.SpectateTarget.SetValues) == "function"
										then
											aC.Options.SpectateTarget:SetValues(a2.getOtherPlayerNames())
										end
									end,
								})
							end
							local bj = ba:AddGroupbox("Streamer, Staff & Detectors", "shield-alert")
							a2.addMissingToggle(bj, "StreamerMode", {
								Text = "Streamer Mode",
								Description = "Masks player names in ESP, HUD, and alerts",
								Default = _F,
								Callback = function(v)
									aF.StreamerMode = v
									a3.applyHudMasking()
								end,
							})
							a2.addMissingToggle(bj, "StreamerHideNotifs", {
								Text = "Silence Hub Notifications",
								Default = _F,
								Callback = function(v)
									aF.StreamerHideNotifs = v
								end,
							})
							a2.addMissingToggle(bj, "StaffDetector", {
								Text = "Staff / Mod Detector",
								Description = "Alerts when an ABA staff/group mod joins",
								Default = _T,
								Callback = function(v)
									aF.StaffDetector = v
									if v then
										a8.scanAllPlayers()
									end
								end,
							})
							a2.addMissingToggle(bj, "LegacyDetector", {
								Text = "Legacy Player Detector",
								Description = "Alerts when a Legacy player is in your server",
								Default = _T,
								Callback = function(v)
									aF.LegacyDetector = v
									if v then
										a8.scanAllPlayers()
									end
								end,
							})
							a2.addMissingToggle(bj, "AutoHopOnStaff", {
								Text = "Auto Hop On Staff",
								Default = _F,
								Callback = function(v)
									aF.AutoHopOnStaff = v
								end,
							})
						end
						if bc and type(bc.AddGroupbox) == "function" then
							local bd = bc:AddGroupbox("Public Server Browser & Private Worlds", "list")
							a2.addMissingToggle(bd, "AvoidRecentServers", {
								Text = "Avoid Recent Servers",
								Description = "Skips Job IDs you hopped from recently",
								Default = _T,
								Callback = function(v)
									aF.AvoidRecentServers = v
								end,
							})
							a2.addMissingToggle(bd, "AutoRestoreRejoinSpot", {
								Text = "Restore Rejoin Spot on Spawn",
								Default = _F,
								Callback = function(v)
									aF.AutoRestoreRejoinSpot = v
								end,
							})
							a2.addMissingDropdown(bd, "ServerPick", {
								Text = "Server Browser",
								Values = { "-- Click Refresh Servers --" },
								Default = "-- Click Refresh Servers --",
								Callback = function(v)
									aF.ServerPick = _ts(v or "")
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Refresh Servers",
									Callback = function()
										aK("RefreshServers", a9.refreshBrowser)
									end,
								})
								bd:AddButton({
									Text = "Join Picked Server",
									Callback = function()
										aK("JoinPickedServer", a9.joinPickedServer)
									end,
								})
								bd:AddButton({
									Text = "Smart Server Hop",
									Description = "Hops using HopTo filter while avoiding recent servers",
									Callback = function()
										aK("SmartServerHop", a9.hopExtended)
									end,
								})
							end
							if type(bd.AddLabel) == "function" then
								M5.Labels.ServerStatus = bd:AddLabel("Server browser ready")
							end
							a2.addMissingInput(bd, "PrivateWorldCode", {
								Text = "Private World Code / Link",
								Default = "",
								Placeholder = "privateServerLinkCode=... or code",
								Callback = function(v)
									aF.PrivateWorldCode = _ts(v or "")
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Join Private World / Link",
									Callback = function()
										aK("JoinPrivateWorld", a9.joinPrivateOrLink)
									end,
								})
							end
							a2.addMissingDropdown(bd, "WorldTP", {
								Text = "World Teleporter",
								Values = {
									"Main Place",
									"Afk World",
									"Ranked",
									"Training / Private",
									"Gon Exe",
									"Tournament / Alt",
								},
								Default = "Main Place",
								Callback = function(v)
									if type(v) == "string" then
										aF.WorldTP = v
									end
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Teleport to Selected World",
									Callback = function()
										local be = _ts(a2.getFlag("WorldTP", "Main Place"))
										local bg = a9.WORLD_PLACES[be]
										if bg and aO and aZ then
											aK("WorldTP", aO.Teleport, aO, bg, aZ)
										end
									end,
								})
							end
							local be = bc:AddGroupbox("Discord Webhook Alerts", "bell")
							a2.addMissingInput(be, "WebhookUrl", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									aF.WebhookUrl = _ts(v or "")
								end,
							})
							a2.addMissingToggle(be, "WebhookOnStaff", {
								Text = "Notify on Staff Join",
								Default = _F,
								Callback = function(v)
									aF.WebhookOnStaff = v
								end,
							})
							a2.addMissingToggle(be, "WebhookOnHop", {
								Text = "Notify on Server Hop",
								Default = _F,
								Callback = function(v)
									aF.WebhookOnHop = v
								end,
							})
							if type(be.AddButton) == "function" then
								be:AddButton({
									Text = "Test Webhook",
									Callback = function()
										_tks(function()
											local ok, bg =
												a8.sendWebhook("Katalyst Test", "Webhook connected for ABA.", 5763719)
											a2.notify(
												"Webhook",
												ok and "Test webhook sent" or ("Webhook failed: " .. _ts(bg)),
												3,
												ok and "Success" or "Error"
											)
										end)
									end,
								})
							end
						end
						aK("Mod05.LoadMoveTags", a5.loadMoveTags)
						aK("Mod05.LoadRecentServers", a9.loadRecentServers)
						aK("Mod05.RecordCurrentServer", a9.recordCurrentServer)
						aK("Mod05.RestoreSpot", a9.restoreSavedSpotIfPresent)
						if aM then
							a2.trackConn(aM.PlayerAdded:Connect(function(bd)
								if S.Unloaded then
									return
								end
								if a2.getFlag("PlayerESPEnabled", _F) then
									a4.addTarget(bd)
								end
								task.defer(function()
									aK("Mod05.PlayerScan", a8.scanAllPlayers, bd)
								end)
							end))
							a2.trackConn(aM.PlayerRemoving:Connect(function(bd)
								a4.destroyEntry(bd)
								a5.destroyEntry(bd)
								M5.StaffAlerted[bd.UserId] = nil
								M5.LegacyAlerted[bd.UserId] = nil
								M5.StreamerAliases[bd] = nil
							end))
						end
						if aS then
							a2.trackConn(aS.WindowFocused:Connect(function()
								M5.FocusCap.focused = _T
								a7.applyFocusFpsCap()
							end))
							a2.trackConn(aS.WindowFocusReleased:Connect(function()
								M5.FocusCap.focused = _F
								a7.applyFocusFpsCap()
							end))
							a2.trackConn(aS.InputChanged:Connect(function(bd)
								if S.Unloaded or not M5.Freecam.active then
									return
								end
								if bd.UserInputType == Enum.UserInputType.MouseWheel then
									M5.Freecam.navSpeed =
										_mc((M5.Freecam.navSpeed or 1) * (1 + bd.Position.Z * 0.15), 0.1, 8)
								end
							end))
						end
						if aZ then
							a2.trackConn(aZ.CharacterAdded:Connect(function()
								if S.Unloaded then
									return
								end
								_tkw(0.2)
								if a2.getFlag("CharInvisible", _F) then
									a6.applyInvisible(_T)
								end
								if a2.getFlag("AutoRestoreRejoinSpot", _F) then
									a9.restoreSavedSpotIfPresent()
								end
							end))
						end
						local bd = 0
						local be = 0
						_tin(S.StepHooks, {
							name = "Mod05_MovementAndProtections",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								aK("Mod05.Speed", a6.stepSpeed, dt)
								aK("Mod05.Noclip", a6.stepNoclip)
								aK("Mod05.MoveExtras", a6.stepExtras)
								aK("Mod05.Spectate", a7.stepSpectate)
								local bg = a2.now()
								if bg - bd >= 6 then
									bd = bg
									aK("Mod05.ScanPlayers", a8.scanAllPlayers)
									aK("Mod05.SpecialTags", a4.stepSpecialTags)
								end
								if bg - be >= 1.0 then
									be = bg
									if a3.isEnabled() then
										aK("Mod05.StreamerHud", a3.applyHudMasking)
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod05_EspHudFlyFreecam",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								local bg = a2.getCamera()
								local bh = a2.getRoot()
								aK("Mod05.PlayerEsp", a4.step, bg, bh)
								aK("Mod05.HudEsp", a5.step, dt)
								aK("Mod05.Fly", a6.stepFly, dt)
								aK("Mod05.Freecam", a7.stepFreecam, dt)
								aK("Mod05.FpsMeter", a7.stepFpsMeter, dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							M5.AfkState.active = _F
							M5.AfkState.gen += 1
							a2.disconnectList(M5.Connections)
							a2.disconnectList(M5.EspConns)
							a2.disconnectList(M5.HudConns)
							a2.disconnectList(M5.RemovalConns)
							a4.clearAll()
							a5.clearAll()
							a2.removeDrawing(M5.FpsMeter.drawing)
							M5.FpsMeter.drawing = nil
							a6.setFly(_F)
							a6.applyInvisible(_F)
							a6.applyMapBoundsBypass(_F)
							for bg, bh in _pr(M5.SavedCanCollide) do
								if bg and bg.Parent and bg:IsA("BasePart") then
									bg.CanCollide = bh
								end
							end
							table.clear(M5.SavedCanCollide)
							local bg = a2.getRoot()
							if bg and M5.Fly.freezeOwned then
								bg.Anchored = _F
								M5.Fly.freezeOwned = _F
							end
							a7.restoreFreecam()
							a7.applyZoom(_F)
							a7.applyFullbright(_F)
							a7.applyNoShadows(_F)
							a7.applyNoFog(_F)
							a7.applyNoAtmosphere(_F)
							a7.applyFpsBoost(_F)
							a7.applyRemoveDecals(_F)
							a7.applyRemoveParticles(_F)
							a7.setSpectate(nil)
							local bh = a2.getCamera()
							if bh and M5.SavedCamera.FieldOfView ~= nil then
								bh.FieldOfView = M5.SavedCamera.FieldOfView
								M5.SavedCamera.FieldOfView = nil
							end
							if aZ and M5.SavedCamera.MaxZoom ~= nil then
								aZ.CameraMaxZoomDistance = M5.SavedCamera.MaxZoom
								M5.SavedCamera.MaxZoom = nil
							end
							if aN and type(aN.Set3dRenderingEnabled) == "function" then
								_pc(aN.Set3dRenderingEnabled, aN, _T)
							end
							a8.setAntiKick(_F)
							if a3.isEnabled() then
								a2.setFlag("StreamerMode", _F)
								a3.applyHudMasking()
							end
						end)
						aJ.Util = a2
						aJ.Streamer = a3
						aJ.EspEngine = a4
						aJ.HudEsp = a5
						aJ.Movement = a6
						if
							aE.EspTab
							and aC
							and aC.Options
							and aC.Options.ABATargetEspGroup == nil
							and (not aC.Toggles or aC.Toggles.ABATargetEspGroup == nil)
							and type(aE.EspTab.AddGroupbox) == "function"
						then
							local bg = aE.EspTab:AddGroupbox("Target ESP", "target")
							if bg and type(bg.AddToggle) == "function" then
								bg:AddToggle("ABATargetEspGroup", {
									Text = "Show Local Player",
									Default = _F,
									Callback = function(v)
										aF.ShowLocalESP = v == _T
									end,
								})
								bg:AddToggle("ABAScaleWithDist", {
									Text = "Scale With Distance",
									Default = _T,
									Callback = function(v)
										aF.ScaleWithDistance = v == _T
									end,
								})
								bg:AddSlider("ABABoxTopOffset", {
									Text = "Box Top",
									Default = 0,
									Min = -2,
									Max = 2,
									Rounding = 2,
									Callback = function(v)
										aF.BoxTop = _tn(v) or 0
									end,
								})
								bg:AddSlider("ABAGlowTopTrans", {
									Text = "Glow Top Trans",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										aF.GlowTopTrans = _tn(v) or 0.75
									end,
								})
								bg:AddSlider("ABAGlowBotTrans", {
									Text = "Glow Bot Trans",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Rounding = 2,
									Callback = function(v)
										aF.GlowBotTrans = _tn(v) or 0.75
									end,
								})
							end
						end
						if
							aE.BuilderTab
							and aC
							and aC.Options
							and aC.Options.ABACharHitboxBox == nil
							and (not aC.Toggles or aC.Toggles.ABACharHitboxBox == nil)
							and type(aE.BuilderTab.AddGroupbox) == "function"
						then
							local bg = aE.BuilderTab:AddGroupbox("Character Hitbox", "box")
							if bg and type(bg.AddToggle) == "function" then
								bg:AddToggle("ABACharHitboxBox", {
									Text = "Projectile Hitbox",
									Default = _F,
									Callback = function(v)
										aF.ProjectileHitbox = v == _T
									end,
								})
								bg:AddToggle("ABAShowHitboxesExt", {
									Text = "Show Hitboxes",
									Default = _F,
									Callback = function(v)
										aF.ShowHitboxes = v == _T
									end,
								})
								bg:AddSlider("ABAHitboxOffX", {
									Text = "Offset X",
									Default = 0,
									Min = -15,
									Max = 15,
									Rounding = 1,
									Callback = function(v)
										aF.HitboxOffX = _tn(v) or 0
									end,
								})
								bg:AddSlider("ABAHitboxOffY", {
									Text = "Offset Y",
									Default = 0,
									Min = -15,
									Max = 15,
									Rounding = 1,
									Callback = function(v)
										aF.HitboxOffY = _tn(v) or 0
									end,
								})
								bg:AddSlider("ABAHitboxOffZ", {
									Text = "Offset Z",
									Default = 0,
									Min = -15,
									Max = 15,
									Rounding = 1,
									Callback = function(v)
										aF.HitboxOffZ = _tn(v) or 0
									end,
								})
								bg:AddDropdown("ABASelectFileExt", {
									Text = "Select File",
									Values = { "Default" },
									Default = "Default",
									Callback = function(v)
										aF.SelectedFile = _ts(v or "Default")
									end,
								})
								bg:AddInput("ABAFileNameExt", { Text = "File Name", Default = "timing_preset" })
							end
						end
						if
							aE.ParryTab
							and aC
							and aC.Options
							and aC.Options.ABAChecksGroup == nil
							and (not aC.Toggles or aC.Toggles.ABAChecksGroup == nil)
							and type(aE.ParryTab.AddGroupbox) == "function"
						then
							local bg = aE.ParryTab:AddGroupbox("Checks", "shield")
							if bg and type(bg.AddToggle) == "function" then
								bg:AddToggle("ABAChecksGroup", {
									Text = "We Looking at Target",
									Default = _F,
									Callback = function(v)
										aF.WeLookingAtTarget = v == _T
									end,
								})
								bg:AddToggle("ABADebugNotifExt", {
									Text = "Debug Notifications",
									Default = _F,
									Callback = function(v)
										aF.DebugNotifications = v == _T
									end,
								})
							end
						end
						if
							aE.DefenseTab
							and aC
							and aC.Options
							and aC.Options.ABAPassivesGroup == nil
							and (not aC.Toggles or aC.Toggles.ABAPassivesGroup == nil)
							and type(aE.DefenseTab.AddGroupbox) == "function"
						then
							local bg = aE.DefenseTab:AddGroupbox("Passives", "shield-alert")
							if bg and type(bg.AddToggle) == "function" then
								bg:AddToggle("ABAPassivesGroup", {
									Text = "Kaido",
									Default = _F,
									Callback = function(v)
										aF.AntiKaido = v == _T
									end,
								})
								bg:AddToggle("ABAMHAExt", {
									Text = "My Hero Academia",
									Default = _F,
									Callback = function(v)
										aF.AntiMHA = v == _T
									end,
								})
								bg:AddSlider("ABAStrikeRangeExt", {
									Text = "Strike Range",
									Default = 18,
									Min = 5,
									Max = 60,
									Rounding = 1,
									Callback = function(v)
										aF.StrikeRange = _tn(v) or 18
									end,
								})
							end
						end
						aJ.ClientVisuals = a7
						aJ.Protection = a8
						aJ.Servers = a9
						aJ.State = M5
						aI.hopExtended = a9.hopExtended
						aI.refreshBrowser = a9.refreshBrowser
						aI.joinPrivateOrLink = a9.joinPrivateOrLink
					end
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
		do
			local aA = (function()
				return function(aB)
					local aC = aB.Library
					local aD = aB.Window
					local S = aB.S
					local aE = aB.safeCall
					local aF = aB.CLEAN_SLUG
					local aG = aB.RunService
						or (aB.Services and aB.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aH = {}
					if aG then
						_tin(
							aH,
							aG.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aI in _ip(S.StepHooks or {}) do
									if type(aI) == "function" then
										aE("StepHook_" .. _ts(i), aI, dt)
									elseif type(aI) == "table" and type(aI.fn) == "function" then
										aE(aI.name or ("StepHook_" .. _ts(i)), aI.fn, dt)
									end
								end
							end)
						)
						_tin(
							aH,
							aG.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aI in _ip(S.RenderHooks or {}) do
									if type(aI) == "function" then
										aE("RenderHook_" .. _ts(i), aI, dt)
									elseif type(aI) == "table" and type(aI.fn) == "function" then
										aE(aI.name or ("RenderHook_" .. _ts(i)), aI.fn, dt)
									end
								end
							end)
						)
					end
					aC:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aH) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aH)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aC:CreateSettingsTab(aD)
					aC:TryAutoload("KatalystHub_" .. aF)
				end
			end)()
			if type(aA) == "function" then
				aA(az)
			end
		end
	end
end
