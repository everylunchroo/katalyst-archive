return function()
	return function(CTX)
		local e = type(cloneref) == "function" and cloneref or function(j)
			return j
		end
		local j = e(game:GetService("Players"))
		local l = e(game:GetService("RunService"))
		local o = e(game:GetService("Lighting"))
		local q = e(game:GetService("UserInputService"))
		local u = e(game:GetService("TweenService"))
		local A = e(game:GetService("TeleportService"))
		local B = e(game:GetService("HttpService"))
		local C = e(game:GetService("ReplicatedStorage"))
		local D = e(game:GetService("TextChatService"))
		local E = e(game:GetService("VirtualUser"))
		local F = e(game:GetService("VirtualInputManager"))
		local G = e(game:GetService("Stats"))
		local H = e(game:GetService("CoreGui"))
		local I = j.LocalPlayer
		local J = CTX.ZeroUI()
		local K = "The_Strongest_Battlegrounds"
		local L = { 10449761463, 12360882630, 130818724007978, 131048399685555 }
		local M = "10479335397"
		local N = "10480796021"
		local O = "10480793962"
		local P = "10471478869"
		local Q = "12296113986"
		local R = "13294471966"
		local T = "10469643643"
		local U = {
			["rbxassetid://10469639222"] = _T,
			["rbxassetid://13532604085"] = _T,
			["rbxassetid://13295919399"] = _T,
			["rbxassetid://14001963401"] = _T,
			["rbxassetid://15240176873"] = _T,
			["rbxassetid://16515448089"] = _T,
			["rbxassetid://17889471098"] = _T,
			["rbxassetid://104895379416342"] = _T,
			["rbxassetid://10469643643"] = _T,
		}
		local V = {
			["rbxassetid://10469493270"] = _T,
			["rbxassetid://10469630950"] = _T,
			["rbxassetid://10469639222"] = _T,
			["rbxassetid://10469643643"] = _T,
			["rbxassetid://13532604085"] = _T,
			["rbxassetid://13295919399"] = _T,
			["rbxassetid://13294471966"] = _T,
			["rbxassetid://13379003796"] = _T,
			["rbxassetid://13380255751"] = _T,
			["rbxassetid://14001963401"] = _T,
			["rbxassetid://15240176873"] = _T,
			["rbxassetid://16515448089"] = _T,
			["rbxassetid://17889471098"] = _T,
			["rbxassetid://104895379416342"] = _T,
			["rbxassetid://10503381238"] = _T,
			["rbxassetid://12273188754"] = _T,
			["rbxassetid://12296113986"] = _T,
			["rbxassetid://12351854556"] = _T,
			["rbxassetid://15311685628"] = _T,
			["rbxassetid://15943915877"] = _T,
			["rbxassetid://15944317351"] = _T,
			["rbxassetid://15997042291"] = _T,
			["rbxassetid://16023456135"] = _T,
			["rbxassetid://18181589384"] = _T,
			["rbxassetid://131492147325921"] = _T,
			["rbxassetid://78521642007560"] = _T,
			["rbxassetid://93912665739148"] = _T,
			["rbxassetid://102608555927384"] = _T,
			["rbxassetid://12443244342"] = _T,
			["rbxassetid://131481965346967"] = _T,
			["rbxassetid://134775406437626"] = _T,
		}
		local W = {
			["rbxassetid://15311685628"] = _T,
			["rbxassetid://12351854556"] = _T,
			["rbxassetid://15943915877"] = _T,
			["rbxassetid://15944317351"] = _T,
			["rbxassetid://16023456135"] = _T,
			["rbxassetid://18181589384"] = _T,
		}
		local X = {
			["rbxassetid://10479335397"] = _T,
			["10479335397"] = _T,
			["rbxassetid://10503381238"] = _T,
			["10503381238"] = _T,
		}
		local Y =
			{ ["rbxassetid://10479335397"] = _T, ["rbxassetid://10480796021"] = _T, ["rbxassetid://10480793962"] = _T }
		local Z = {
			["rbxassetid://10469493270"] = _T,
			["rbxassetid://10469630950"] = _T,
			["rbxassetid://10469639222"] = _T,
			["rbxassetid://10469643643"] = _T,
			["rbxassetid://13532604085"] = _T,
			["rbxassetid://13295919399"] = _T,
		}
		local aa = {
			KJ = "rbxassetid://17140853847",
			Tech = "rbxassetid://113596928331434",
			Default = "rbxassetid://12252402662",
		}
		local ab = "rbxassetid://110204605000367"
		local ac = {
			["Middle of Map"] = _cf(148, 441, 26),
			["Middle"] = _cf(148, 441, 26),
			["Middle Mountain"] = _cf(150, 625, 25),
			["Left Mountain"] = _cf(-170, 625, -245),
			["Right Mountain"] = _cf(435, 625, 220),
			["Mountain1"] = _cf(-170, 625, -245),
			["Mountain3"] = _cf(435, 625, 220),
			["Atomic Room"] = _cf(1065, 135, 23000),
			["AtomicRoom"] = _cf(1065, 135, 23000),
			["DeathCounter"] = _cf(-65, 30, 20350),
			["Baseplate"] = _cf(0, 440, 0),
		}
		local ad = {
			["10ms (LAN)"] = 10,
			["40ms (Good)"] = 40,
			["60ms (Default)"] = 60,
			["100ms (High)"] = 100,
			["200ms (Very High)"] = 200,
		}
		local ae = {
			"EZ clap \240\159\146\128",
			"Bro countered the wind \240\159\146\128",
			"EZ like Sunday morning \226\152\128\239\184\143",
			"L + ratio + ez + git gud",
			"Mommy says POOKIE COUNTER!~",
			"Yeah, ez\226\128\166 effort carrying that ego",
			"counter if love men",
			"learn howtocounter",
			"mommy wants counter",
		}
		local af = {
			["JJS GOJO v3"] = "https://raw.githubusercontent.com/damir512/jjsgojov3/main/SaitamaToGojoV3_SOURCE-obfuscated_2.txt",
			["Kyra Gojo"] = "https://raw.githubusercontent.com/Onihub-sigma/OniHub-Gojo-Public/refs/heads/main/Gojo%20Onihub%20Public.txt",
			["Mahito"] = "https://raw.githubusercontent.com/Kenjihin69/Kenjihin69/refs/heads/main/Mahitotsbupdate",
			["TRASHCAN"] = "https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Trashcan%20Man",
			["ATOMIC SAMOURAI TO VERGIL"] = "https://raw.githubusercontent.com/Nova2ezz/vergilmoveset/refs/heads/main/Protected_9080797627073616.txt",
			["Instant Twisted"] = "https://raw.githubusercontent.com/Cyborg883/InstantTwistedRevamp/main/Protected_7455521176683315.lua",
			["MinosPrime"] = "https://raw.githubusercontent.com/S1gmaGuy/MinosPrimeFixed/refs/heads/main/ThefixIsSoSigma",
			["Todo"] = "https://raw.githubusercontent.com/Nova2ezz/Todo-moveset/refs/heads/main/Todo",
			["Beerus"] = "https://raw.githubusercontent.com/sparksnaps/Beerus-The-Destroyer/refs/heads/main/Lua",
			["SungJinWoo"] = "https://raw.githubusercontent.com/Nova2ezz/nova2ezz-SungjiWoo/refs/heads/main/Protected_7939201355282604.txt",
			["West"] = "https://raw.githubusercontent.com/Nova2ezz/west/refs/heads/main/Protected_4638864115822087.lua.txt",
			["ATOMIC TO YUTA"] = "https://raw.githubusercontent.com/damir512/AtomicToYuta/main/Protected_8122576078506000.txt",
			["Atomic To Sukuna"] = "https://raw.githubusercontent.com/zyrask/Nexus-Base/main/atomic-blademaster%20to%20sukuna",
			["GAROU TO KJ"] = "https://raw.githubusercontent.com/damir512/garoukjv1maybeidk/main/Protected_2460290213750059.txt",
			["GAROU TO V1"] = "https://raw.githubusercontent.com/Nova2ezz/GarouToV1/refs/heads/main/GarouToV1.txt",
			["Hakari"] = "https://raw.githubusercontent.com/damir512/hakari/main/Protected_5980408162046394.txt",
			["SG_DEMO"] = "https://raw.githubusercontent.com/Reapvitalized/TSB/main/SG_DEMO.lua",
			["APOPHENIA"] = "https://raw.githubusercontent.com/Reapvitalized/TSB/main/APOPHENIA.lua",
			["Shinji"] = "https://raw.githubusercontent.com/Kenjihin69/Kenjihin69/refs/heads/main/Shinji%20tp%20exploit",
			["Yuji"] = "https://raw.githubusercontent.com/Kenjihin69/Kenjihin69/refs/heads/main/Yuji%20early%20access",
			["Saitama Golden"] = "https://raw.githubusercontent.com/Kenjihin69/Kenjihin69/refs/heads/main/Saitama%20to%20golden%20sigma",
			["SONIC .EXE"] = "https://raw.githubusercontent.com/Nova2ezz/sonic-exe-moveset-3/refs/heads/main/3",
			["Goku V2"] = "https://rawscripts.net/raw/The-Strongest-Battlegrounds-Goku-Moveset-V2-17977",
			["DIO Beta"] = "https://raw.githubusercontent.com/ThanakritScript/StandUserCilent/refs/heads/main/DioBeta.lua",
			["Headless Korblox"] = "https://rawscripts.net/raw/Universal-Script-Headless-Korblox-47269",
		}
		local ag = {
			["Morning Shader"] = {
				Time = 7.5,
				Brightness = 2.6,
				Ambient = _cr(215, 225, 255),
				OutdoorAmbient = _cr(205, 215, 240),
				ColorShift_Top = _cr(255, 240, 210),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=458016532",
					SkyboxDn = "http://www.roblox.com/asset/?id=458016655",
					SkyboxFt = "http://www.roblox.com/asset/?id=458016711",
					SkyboxLf = "http://www.roblox.com/asset/?id=458016782",
					SkyboxRt = "http://www.roblox.com/asset/?id=458016792",
					SkyboxUp = "http://www.roblox.com/asset/?id=458016826",
				},
			},
			["Sunset Shader"] = {
				Time = 17.8,
				Brightness = 2.2,
				Ambient = _cr(255, 165, 110),
				OutdoorAmbient = _cr(230, 140, 100),
				ColorShift_Top = _cr(255, 120, 75),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=15983964246",
					SkyboxDn = "http://www.roblox.com/asset/?id=15983965025",
					SkyboxFt = "http://www.roblox.com/asset/?id=15983966246",
					SkyboxLf = "http://www.roblox.com/asset/?id=15983966825",
					SkyboxRt = "http://www.roblox.com/asset/?id=15983967420",
					SkyboxUp = "http://www.roblox.com/asset/?id=15983968922",
				},
			},
			["Galaxy Shader"] = {
				Time = 22.0,
				Brightness = 1.6,
				Ambient = _cr(130, 85, 220),
				OutdoorAmbient = _cr(110, 75, 190),
				ColorShift_Top = _cr(95, 50, 185),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=5260653793",
					SkyboxDn = "http://www.roblox.com/asset/?id=5260800833",
					SkyboxFt = "http://www.roblox.com/asset/?id=5260808177",
					SkyboxLf = "http://www.roblox.com/asset/?id=5260811073",
					SkyboxRt = "http://www.roblox.com/asset/?id=5260817288",
					SkyboxUp = "http://www.roblox.com/asset/?id=5260824661",
				},
			},
			["Nebula Shader"] = {
				Time = 21.5,
				Brightness = 1.7,
				Ambient = _cr(165, 95, 215),
				OutdoorAmbient = _cr(135, 80, 180),
				ColorShift_Top = _cr(145, 70, 210),
				Sky = {
					SkyboxBk = "rbxassetid://5559289158",
					SkyboxDn = "rbxassetid://5559290893",
					SkyboxFt = "rbxassetid://5559292825",
					SkyboxLf = "rbxassetid://5559300879",
					SkyboxRt = "rbxassetid://5559302033",
					SkyboxUp = "rbxassetid://5559302989",
				},
			},
			["Ocean Shader"] = {
				Time = 14.0,
				Brightness = 2.4,
				Ambient = _cr(150, 215, 255),
				OutdoorAmbient = _cr(135, 195, 240),
				ColorShift_Top = _cr(120, 200, 255),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=4495864450",
					SkyboxDn = "http://www.roblox.com/asset/?id=4495864887",
					SkyboxFt = "http://www.roblox.com/asset/?id=4495865458",
					SkyboxLf = "http://www.roblox.com/asset/?id=4495866035",
					SkyboxRt = "http://www.roblox.com/asset/?id=4495866584",
					SkyboxUp = "http://www.roblox.com/asset/?id=4495867486",
				},
			},
			["Stars Shader"] = {
				Time = 0.0,
				Brightness = 1.4,
				Ambient = _cr(95, 105, 155),
				OutdoorAmbient = _cr(75, 85, 130),
				ColorShift_Top = _cr(65, 75, 125),
				Sky = {
					SkyboxBk = "rbxassetid://2670643070",
					SkyboxDn = "rbxassetid://2670643214",
					SkyboxFt = "rbxassetid://2670643365",
					SkyboxLf = "rbxassetid://2670643994",
					SkyboxRt = "rbxassetid://2670644173",
					SkyboxUp = "rbxassetid://2670644331",
				},
			},
			["Warm Shader"] = {
				Time = 16.5,
				Brightness = 2.3,
				Ambient = _cr(255, 200, 145),
				OutdoorAmbient = _cr(240, 185, 130),
				ColorShift_Top = _cr(255, 175, 105),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=245972302",
					SkyboxDn = "http://www.roblox.com/asset/?id=245972325",
					SkyboxFt = "http://www.roblox.com/asset/?id=245972361",
					SkyboxLf = "http://www.roblox.com/asset/?id=245972389",
					SkyboxRt = "http://www.roblox.com/asset/?id=245972410",
					SkyboxUp = "http://www.roblox.com/asset/?id=245972441",
				},
			},
			["Dark Shader"] = {
				Time = 23.5,
				Brightness = 0.85,
				Ambient = _cr(55, 60, 80),
				OutdoorAmbient = _cr(45, 50, 70),
				ColorShift_Top = _cr(35, 40, 60),
				Sky = {
					SkyboxBk = "rbxassetid://1903387293",
					SkyboxDn = "rbxassetid://1903388369",
					SkyboxFt = "rbxassetid://1903389258",
					SkyboxLf = "rbxassetid://1903390348",
					SkyboxRt = "rbxassetid://1903391299",
					SkyboxUp = "rbxassetid://1903391981",
				},
			},
			["Night Shader"] = {
				Time = 1.0,
				Brightness = 1.0,
				Ambient = _cr(70, 85, 135),
				OutdoorAmbient = _cr(60, 75, 120),
				ColorShift_Top = _cr(45, 55, 95),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset/?id=12063984",
					SkyboxDn = "http://www.roblox.com/asset/?id=12064107",
					SkyboxFt = "http://www.roblox.com/asset/?id=12064115",
					SkyboxLf = "http://www.roblox.com/asset/?id=12064121",
					SkyboxRt = "http://www.roblox.com/asset/?id=12064131",
					SkyboxUp = "http://www.roblox.com/asset/?id=12064152",
				},
			},
			["Rain Shader"] = {
				Time = 15.0,
				Brightness = 1.5,
				Ambient = _cr(120, 135, 155),
				OutdoorAmbient = _cr(105, 120, 140),
				ColorShift_Top = _cr(100, 115, 135),
				Sky = {
					SkyboxBk = "http://www.roblox.com/asset?id=232707707",
					SkyboxDn = "http://www.roblox.com/asset?id=232707790",
					SkyboxFt = "http://www.roblox.com/asset?id=232707879",
					SkyboxLf = "http://www.roblox.com/asset?id=232707959",
					SkyboxRt = "http://www.roblox.com/asset?id=232707983",
					SkyboxUp = "http://www.roblox.com/asset?id=232708001",
				},
			},
			["Realistic Shader"] = {
				Time = 13.5,
				Brightness = 2.8,
				Ambient = _cr(190, 200, 220),
				OutdoorAmbient = _cr(175, 190, 210),
				ColorShift_Top = _cr(235, 240, 255),
				ExternalUrl = "https://raw.githubusercontent.com/warprbx/NightRewrite/refs/heads/main/Night/Games/Shader.lua",
			},
		}
		local ah = {
			PingPreset = "60ms (Default)",
			pingMs = 60,
			postDashWait = 0.12,
			loopRework = _F,
			loopReworkDebounce = _F,
			loopReworkBlocked = _F,
			loopReworkResponsiveness = 0.85,
			loopRadius = 6,
			loopDashInterval = 120,
			ForceJumpEnabled = _F,
			ForceJumpUpwardVelocity = 52,
			ForceJumpDebounceTime = 60,
			hookDash = _F,
			hookDashTarget = nil,
			hookDashToggled = _F,
			hookDashRange = 55,
			hookDashDistance = 6,
			hookDashDuration = 0.25,
			hookDashSpeedN = 120,
			hookDashDelay = 40,
			hookDashPrediction = 0.12,
			hookDashSilent = _F,
			sideDashEnabled = _F,
			sideDashMobileMode = _F,
			sideDashShow = _F,
			sideDashSilent = _F,
			sideDashRange = 45,
			sideDashSmoothness = 0.75,
			sideDashDuration = 0.22,
			sideDashDistance = 6,
			sideDashSpeedN = 110,
			sideDashDelay = 30,
			sideDashCooldown = 0.45,
			sideDashPrediction = 0.12,
			sideDashReach = 12,
			sideDashTargetColor = _cr(0, 210, 255),
			dashclipEnabled = _F,
			dashclipEnableDuration = 350,
			dashclipScanInterval = 0.25,
			noEndLag = _F,
			noDashCooldown = _F,
			fastDash = _F,
			mouseDash = _F,
			mouseDashDelay = 45,
			dashTimer = _F,
			kakyoAutoEnabled = _F,
			kakyoDistance = 12,
			kakyoStartDelay = 180,
			kakyoMoveDuration = 0.25,
			kakyoAutoRotateLockTime = 0.35,
			autoWhirlwindDunk = _F,
			lethalDashDelay = 120,
			autoTwisted = _F,
			autoTwistedDelayBeforeRemote = 0.08,
			autoTwistedStepBack = 4,
			autoTwistedUseRemote = _T,
			supa = _F,
			supaDelay = 80,
			supaSpeed = 80,
			supaBehindEnabled = _T,
			supaBehindOffset = 4,
			supaLockPercent = 85,
			supaRandomMovement = _F,
			supaV2 = _F,
			supaV2Delay = 80,
			supaV2Speed = 90,
			supaV2TeleportDistance = 5,
			supaV2RandomAngle = _F,
			upperGrasp = _F,
			upperGraspSearchRadius = 25,
			upperGraspAfterDelay = 80,
			upperGraspTweenTime = 0.18,
			upperGraspCooldownSeconds = 1.5,
			upperGraspCooldown = _F,
			autoSurf = _F,
			downSlam = _F,
			slideM1 = _F,
			yoyo = _F,
			yoyoDistanceLimit = 35,
			yoyoCooldown = 1.0,
			techHelper = _F,
			techHelperDelay = 90,
			techHelperLockPercent = 85,
			techHelperLookUp = _T,
			AutoBlock = _F,
			BlockDistance = 14,
			autoCounter = _F,
			autoCounterDistance = 14,
			m1Catch = _F,
			m1Range = 12,
			m1Hold = 60,
			m1Pred = 50,
			m1Block = _F,
			m2Block = _F,
			HitboxAbuse = _F,
			simpleShowHitbox = _F,
			hitboxColor = _cr(255, 85, 85),
			sigmaESP = _F,
			sigmaColor = _cr(255, 0, 0),
			counterToxic = _F,
			BlockIndicator = _F,
			arrowIndicator = _F,
			SpeedBoost = _F,
			SpeedValue = 36,
			JumpBoost = _F,
			JumpValue = 65,
			autoJump = _F,
			noStun = _F,
			noSlow = _F,
			noFatigue = _F,
			noClip = _F,
			onlyTorsoCollisions = _F,
			respawnAtDeath = _F,
			_LastDeathPosition = nil,
			FlingTarget = "-- None --",
			fling = _F,
			freeze = _F,
			spin = _F,
			spinSpeed = 20,
			sit = _F,
			invisible = _F,
			bighead = _F,
			scale = 1,
			SelectedLocation = "Middle of Map",
			ShaderPreset = "Default",
			vfxColorEnabled = _F,
			vfxColorChanger = _cr(0, 175, 255),
			AntiThrownParticles = _F,
			FOVChanger = _F,
			FOVValue = 70,
			StretchScreen = _F,
			stretchScreenValue = 100,
			fpsBoost = _F,
			FPSManager = _F,
			SelectedMoveset = "JJS GOJO v3",
			ShowCharacter = _F,
			ESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ESPFont = "JetBrains Mono",
			ShowLocalESP = _F,
			ESPTargetPlayer = "-- None --",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPHealthBar = _T,
			ESPArmorBar = _F,
			ESPGlow = _F,
			AvatarInput = "",
			EmotesSearchBar = _F,
			EmotesExtraSlots = _F,
			AntiKick = _F,
			AntiAFK = _F,
			HopTo = "Random",
			HopTimer = _F,
			HopTimerMinutes = 10,
			OrigLighting = nil,
			OrigTechnology = nil,
			OrigFOV = nil,
			NamecallHooked = _F,
			OrigNamecall = nil,
			NewIndexHooked = _F,
			OrigNewIndex = nil,
		}
		local ai = {}
		local aj = {}
		local ak = {}
		local al = {}
		local am = {}
		local an = {}
		local aq = {}
		local ar = {}
		local as = {}
		local at = {}
		local au = {}
		local av = {}
		local aw = {}
		local ax = nil
		local ay = nil
		local az = nil
		local aA = nil
		local aB = nil
		local aC = nil
		local aD = nil
		local aE = nil
		local aF = nil
		local aG = nil
		local aH = nil
		local function aI(aJ, fn, ...)
			if type(fn) ~= "function" then
				return _F, "not a function"
			end
			local ok, aK = _pc(fn, ...)
			if not ok and not aj[aJ] then
				aj[aJ] = _T
				warn("[KatalystHub:" .. K .. "] " .. _ts(aJ) .. ": " .. _ts(aK))
			end
			return ok, aK
		end
		local function aJ(aK)
			local aL = ai[aK]
			if aL then
				if _tf(aL) == "RBXScriptConnection" or (type(aL) == "table" and type(aL.Disconnect) == "function") then
					_pc(function()
						aL:Disconnect()
					end)
				end
				ai[aK] = nil
			end
		end
		local function aK(aL)
			if aL and _tf(aL) == "Instance" then
				_pc(function()
					aL:Destroy()
				end)
			end
		end
		local function aL(aM)
			local p = aM or I
			return p and p.Character or nil
		end
		local function aM(aN)
			local c = aN or aL()
			return c and c:FindFirstChildOfClass("Humanoid") or nil
		end
		local function aN(aO)
			local c = aO or aL()
			if not c then
				return nil
			end
			return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
		end
		local function aO(aP)
			local aQ = aM(aP)
			return aQ and aQ:FindFirstChildOfClass("Animator") or nil
		end
		local function aP(aQ)
			local c = aQ or aL()
			local aR = c and c:FindFirstChild("Communicate")
			if aR and _tf(aR.FireServer) == "function" then
				return aR
			end
			return nil
		end
		local function aQ(aR)
			local aS = aP()
			if aS then
				aI("Communicate", aS.FireServer, aS, aR)
				return _T
			end
			return _F
		end
		local function aR(aS, aT)
			if not F or type(F.SendKeyEvent) ~= "function" then
				return
			end
			aI("SendKey", function()
				F:SendKeyEvent(_T, aS, _F, game)
				if aT and aT > 0 then
					_tkw(aT / 1000)
				end
				F:SendKeyEvent(_F, aS, _F, game)
			end)
		end
		local function aS(aT)
			if type(aT) ~= "string" or #aT == 0 then
				return
			end
			aI("ChatMessage", function()
				if D then
					local aU = D:FindFirstChild("TextChannels")
					local aV = aU and aU:FindFirstChild("RBXGeneral")
					if aV and type(aV.SendAsync) == "function" then
						aV:SendAsync(aT)
						return
					end
				end
				if C then
					local aU = C:FindFirstChild("DefaultChatSystemChatEvents")
					local aV = aU and aU:FindFirstChild("SayMessageRequest")
					if aV and type(aV.FireServer) == "function" then
						aV:FireServer(aT, "All")
					end
				end
			end)
		end
		local function aT(aU)
			local p = _tn(aU) or 60
			return _mc(p / 500, 0.03, 0.45)
		end
		local function aU(aV)
			if not I then
				return nil
			end
			local bp = I:FindFirstChild("Backpack")
			if bp then
				local t = bp:FindFirstChild(aV)
				if t then
					return t
				end
			end
			local aW = aL()
			if aW then
				local t = aW:FindFirstChild(aV)
				if t then
					return t
				end
			end
			return nil
		end
		local function aV(aW, aX)
			local aY = aM()
			if not aY then
				return nil
			end
			local aZ = aY:FindFirstChildOfClass("Animator")
			if not aZ then
				aZ = _iw("Animator")
				aZ.Parent = aY
			end
			local a0 = _ts(aW)
			if not _sfi(a0, "rbxassetid://", 1, _T) then
				a0 = "rbxassetid://" .. a0
			end
			local a1 = at[a0]
			if not a1 then
				a1 = _iw("Animation")
				a1.AnimationId = a0
				at[a0] = a1
			end
			local ok, a2 = _pc(function()
				return aZ:LoadAnimation(a1)
			end)
			if ok and a2 then
				_pc(function()
					a2.Priority = Enum.AnimationPriority.Action
					a2:Play()
					a2:AdjustSpeed(aX or 1.1)
				end)
				return a2
			end
			return nil
		end
		local function aW()
			local aX = aO()
			if not aX then
				return
			end
			local ok, aY = _pc(function()
				return aX:GetPlayingAnimationTracks()
			end)
			if ok and type(aY) == "table" then
				for _, tr in _ip(aY) do
					_pc(function()
						tr:Stop()
					end)
				end
			end
		end
		local function aX()
			local aY = {}
			local aZ = {}
			local a0 = aL()
			local a1 = workspace:FindFirstChild("Live")
			if a1 then
				for _, m in _ip(a1:GetChildren()) do
					if m:IsA("Model") and m ~= a0 and not aZ[m] then
						local h = aM(m)
						local r = aN(m)
						if h and h.Health > 0 and r then
							aZ[m] = _T
							_tin(aY, m)
						end
					end
				end
			end
			for _, a2 in _ip(j:GetPlayers()) do
				if a2 ~= I and a2.Character and not aZ[a2.Character] then
					local h = aM(a2.Character)
					local r = aN(a2.Character)
					if h and h.Health > 0 and r then
						aZ[a2.Character] = _T
						_tin(aY, a2.Character)
					end
				end
			end
			return aY
		end
		local function aY(aZ)
			local a0 = aN()
			if not a0 then
				return nil, math.huge
			end
			local a1, a2 = nil, aZ or math.huge
			for _, a3 in _ip(aX()) do
				local r = aN(a3)
				if r then
					local d = (a0.Position - r.Position).Magnitude
					if d < a2 then
						a2 = d
						a1 = a3
					end
				end
			end
			return a1, a2
		end
		local function aZ()
			local a0 = workspace:FindFirstChild("Live")
			if a0 then
				return a0:FindFirstChild("Weakest Dummy")
			end
			return nil
		end
		local function a0(a1)
			local a2 = workspace.CurrentCamera
			local a3 = q and q.GetMouseLocation and q:GetMouseLocation() or _v2(0, 0)
			local a4, a5 = nil, math.huge
			local a6 = aN()
			if not a6 then
				return nil
			end
			for _, a7 in _ip(aX()) do
				local r = aN(a7)
				if r and (a6.Position - r.Position).Magnitude <= (a1 or 80) then
					if a2 and type(a2.WorldToViewportPoint) == "function" then
						local vp, a8 = a2:WorldToViewportPoint(r.Position)
						if a8 then
							local a9 = (_v2(vp.X, vp.Y) - a3).Magnitude
							if a9 < a5 then
								a5 = a9
								a4 = a7
							end
						end
					else
						local d = (a6.Position - r.Position).Magnitude
						if d < a5 then
							a5 = d
							a4 = a7
						end
					end
				end
			end
			return a4 or aY(a1)
		end
		local function a1()
			local a2 = { "-- None --" }
			for _, a3 in _ip(j:GetPlayers()) do
				if a3 ~= I then
					_tin(a2, a3.Name)
				end
			end
			return a2
		end
		local function a2(a3, a4, fn)
			aJ(a3)
			ah[a3] = _T
			_tks(function()
				while ah[a3] and not J.Unloaded do
					aI("Loop:" .. a3, fn)
					_tkw(a4)
				end
			end)
		end
		local function a3(a4, a5)
			if type(loadstring) ~= "function" then
				J:Notify({ Title = a4, Description = "Executor has no loadstring support", Type = "Error", Time = 3 })
				return
			end
			aI("LoadRemote:" .. a4, function()
				local a6 = nil
				if type(game.HttpGet) == "function" then
					local ok, a7 = _pc(game.HttpGet, game, a5)
					if ok and type(a7) == "string" then
						a6 = a7
					end
				end
				if not a6 then
					local a7 = (type(request) == "function" and request)
						or (type(http_request) == "function" and http_request)
					if a7 then
						local ok, a8 = _pc(a7, { Url = a5, Method = "GET" })
						if ok and type(a8) == "table" and type(a8.Body) == "string" then
							a6 = a8.Body
						end
					end
				end
				if type(a6) ~= "string" or #a6 == 0 then
					J:Notify({ Title = a4, Description = "Your executor has no HTTP support.", Type = "Error", Time = 3 })
					return
				end
				local fn, a7 = loadstring(a6)
				if type(fn) ~= "function" then
					J:Notify({ Title = a4, Description = "It errored: " .. _ts(a7), Type = "Error", Time = 3 })
					return
				end
				fn()
				J:Notify({ Title = a4, Description = "Animation Loaded", Type = "Success", Time = 3 })
			end)
		end
		local function a4()
			if ah.NamecallHooked then
				return
			end
			if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function" then
				if ah.AntiKick then
					J:Notify({ Title = "Anti Kick", Description = "Your executor can't block kicks", Type = "Error", Time = 3 })
				end
				return
			end
			aI("AntiKickHook", function()
				ah.NamecallHooked = _T
				local a5
				a5 = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						if
							ah.AntiKick
							and type(getnamecallmethod) == "function"
							and type(checkcaller) == "function"
						then
							local a6 = getnamecallmethod()
							if not checkcaller() and self == I and (a6 == "Kick" or a6 == "kick") then
								J:Notify({ Title = "Anti Kick", Description = "Blocked a kick", Type = "Info", Time = 2 })
								return nil
							end
						end
						return a5(self, ...)
					end)
				)
				ah.OrigNamecall = a5
			end)
		end
		local function a5()
			if ah.NewIndexHooked then
				return
			end
			if type(hookmetamethod) ~= "function" or type(newcclosure) ~= "function" then
				return
			end
			aI("ThrownNewIndexHook", function()
				ah.NewIndexHooked = _T
				local a6
				a6 = hookmetamethod(
					game,
					"__newindex",
					newcclosure(function(self, a7, a8)
						if
							ah.AntiThrownParticles
							and _tf(self) == "Instance"
							and a7 == "Parent"
							and _tf(a8) == "Instance"
						then
							local a9 = workspace:FindFirstChild("Thrown")
							if a9 and a8 == a9 and self:IsA("ParticleEmitter") then
								return
							end
						end
						return a6(self, a7, a8)
					end)
				)
				ah.OrigNewIndex = a6
			end)
		end
		local function a6(a7)
			aK(ax)
			ax = nil
			local a8 = a7
			if _tf(a7) == "Instance" and a7:IsA("Player") then
				a8 = a7.Character
			end
			if a8 and a8.Parent then
				local hl = _iw("Highlight")
				hl.Name = "_KH_HookDashTarget"
				hl.FillColor = ah.sideDashTargetColor
				hl.OutlineColor = _cn(1, 1, 1)
				hl.FillTransparency = 0.5
				hl.Adornee = a8
				hl.Parent = a8
				ax = hl
			end
		end
		local function a7()
			if ay then
				_pc(function()
					ay.VectorVelocity = _V3.zero
					ay:Destroy()
				end)
				ay = nil
			end
			if az then
				aK(az)
				az = nil
			end
		end
		local function a8(a9)
			if not a9 or not a9.Parent then
				return nil
			end
			if not az or az.Parent ~= a9 then
				a7()
				local a_ = _iw("Attachment")
				a_.Name = "_KH_HookDashAtt"
				a_.Parent = a9
				az = a_
				local lv = _iw("LinearVelocity")
				lv.Name = "_KH_HookDashLV"
				lv.Attachment0 = a_
				lv.MaxForce = math.huge
				lv.VectorVelocity = _V3.zero
				lv.Parent = a9
				ay = lv
			end
			return ay
		end
		local function a9()
			if aA then
				aK(aA)
				aA = nil
			end
			if aB then
				aK(aB)
				aB = nil
			end
			if aC then
				aK(aC)
				aC = nil
			end
		end
		local function a_(ba)
			a9()
			local bc = aN()
			local bd = ba and aN(ba)
			if not bc or not bd then
				return
			end
			local be = _iw("Attachment")
			be.Name = "_KH_YoyoAtt0"
			be.Parent = bc
			local bf = _iw("Part")
			bf.Name = "YOYOFollowPart"
			bf.Anchored = _T
			bf.CanCollide = _F
			bf.Transparency = 1
			bf.Size = _vn(1, 1, 1)
			bf.CFrame = bd.CFrame
			bf.Parent = workspace
			local bh = _iw("Attachment")
			bh.Parent = bf
			local ap = _iw("AlignPosition")
			ap.Attachment0 = be
			ap.Attachment1 = bh
			ap.Responsiveness = 45
			ap.Parent = bc
			local ao = _iw("AlignOrientation")
			ao.Attachment0 = be
			ao.Attachment1 = bh
			ao.Responsiveness = 45
			ao.Parent = bc
			aC = bf
			aA = ap
			aB = ao
		end
		local function ba()
			if not aQ({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }) then
				aR(Enum.KeyCode.Q, 35)
			end
		end
		local function bc(bd)
			local be = bd and Enum.KeyCode.D or Enum.KeyCode.A
			if not aQ({ Dash = be, Key = Enum.KeyCode.Q, Goal = "KeyPress" }) then
				aR(be, 20)
				aR(Enum.KeyCode.Q, 35)
			end
		end
		local function bd()
			if not aQ({ Goal = "LeftClick", Mobile = ah.sideDashMobileMode or nil }) then
				aI("M1Click", function()
					if E and type(E.CaptureController) == "function" then
						E:CaptureController()
						E:Button1Down(_v2(0, 0))
						_tkw(0.02)
						E:Button1Up(_v2(0, 0))
					end
				end)
			else
				_tkd(0.03, function()
					aQ({ Goal = "LeftClickRelease", Mobile = ah.sideDashMobileMode or nil })
				end)
			end
		end
		local function be(bf)
			local bh = aO(bf)
			if not bh then
				return _F
			end
			local ok, bi = _pc(function()
				return bh:GetPlayingAnimationTracks()
			end)
			if ok and type(bi) == "table" then
				for _, tr in _ip(bi) do
					if tr.Animation and _sfi(_ts(tr.Animation.AnimationId), P, 1, _T) then
						return _T
					end
				end
			end
			return _F
		end
		local function bf(bh)
			aJ("CharAnimPlayed")
			if not bh then
				return
			end
			local bi = aO(bh)
			if not bi then
				return
			end
			ai.CharAnimPlayed = bi.AnimationPlayed:Connect(function(bj)
				local bk = bj and bj.Animation
				local bl = bk and _ts(bk.AnimationId) or ""
				if bl == "" then
					return
				end
				if ah.dashclipEnabled and (_sfi(bl, M, 1, _T) or _sfi(bl, N, 1, _T) or _sfi(bl, O, 1, _T)) then
					_tks(function()
						local c = aL()
						if not c then
							return
						end
						local bm = {}
						for _, p in _ip(c:GetDescendants()) do
							if p:IsA("BasePart") then
								bm[p] = p.CanCollide
								p.CanCollide = _F
							end
						end
						_tkw((ah.dashclipEnableDuration or 350) / 1000)
						for p, bn in _pr(bm) do
							if p and p.Parent then
								p.CanCollide = bn
							end
						end
					end)
				end
				if ah.noEndLag and (_sfi(bl, O, 1, _T) or _sfi(bl, N, 1, _T)) then
					_tks(function()
						_tkw(0.18)
						if ah.noEndLag then
							ba()
						end
					end)
				end
				if ah.fastDash and (_sfi(bl, O, 1, _T) or _sfi(bl, N, 1, _T) or _sfi(bl, M, 1, _T)) then
					_pc(function()
						bj:AdjustSpeed(1.45)
					end)
				end
				if ah.mouseDash and _sfi(bl, M, 1, _T) then
					_tks(function()
						_tkw((ah.mouseDashDelay or 45) / 1000)
						local bm = workspace.CurrentCamera
						local r = aN()
						if bm and r then
							local bn = bm.CFrame.LookVector
							local bo = _vn(bn.X, 0, bn.Z)
							if bo.Magnitude > 0.01 then
								r.CFrame = _CF.lookAt(r.Position, r.Position + bo)
							end
						end
					end)
				end
				if ah.loopRework and not ah.loopReworkDebounce and _sfi(bl, M, 1, _T) then
					ah.loopReworkDebounce = _T
					_tks(function()
						if ah.ForceJumpEnabled then
							local bm = aM()
							local r = aN()
							if bm and r then
								bm.PlatformStand = _F
								bm.Jump = _T
								_pc(function()
									bm:ChangeState(Enum.HumanoidStateType.Jumping)
								end)
								r.AssemblyLinearVelocity = _vn(
									r.AssemblyLinearVelocity.X,
									ah.ForceJumpUpwardVelocity or 52,
									r.AssemblyLinearVelocity.Z
								)
							end
						end
						_tkw(ah.postDashWait or 0.12)
						local bm = aY(35)
						local bn = bm and aN(bm)
						local bo = aN()
						if bn and bo and not ah.loopReworkBlocked then
							local bq = 10
							for i = 1, bq do
								if not ah.loopRework or J.Unloaded then
									break
								end
								local br = (i / bq) * math.pi * 2
								local bs = bn.Position
									+ _vn(math.cos(br) * (ah.loopRadius or 6), 0, math.sin(br) * (ah.loopRadius or 6))
								bo.CFrame =
									bo.CFrame:Lerp(_CF.lookAt(bs, bn.Position), ah.loopReworkResponsiveness or 0.85)
								_tkw(0.02)
							end
						end
						_tkd((ah.ForceJumpDebounceTime or 60) / 100, function()
							ah.loopReworkDebounce = _F
						end)
					end)
				end
				if ah.autoWhirlwindDunk and _sfi(bl, Q, 1, _T) then
					_tks(function()
						_tkw((ah.lethalDashDelay or 120) / 1000)
						local r = aN()
						if r then
							r.AssemblyLinearVelocity = _vn(r.AssemblyLinearVelocity.X, 75, r.AssemblyLinearVelocity.Z)
							ba()
						end
					end)
				end
				if ah.autoTwisted and _sfi(bl, T, 1, _T) then
					_tks(function()
						_tkw(ah.autoTwistedDelayBeforeRemote or 0.08)
						ba()
					end)
				end
				if ah.downSlam and U[bl] then
					_tks(function()
						local r = aN()
						if r then
							r.AssemblyLinearVelocity = _vn(r.AssemblyLinearVelocity.X, 48, r.AssemblyLinearVelocity.Z)
						end
					end)
				end
				if ah.slideM1 and Z[bl] then
					_tks(function()
						local r = aN()
						if r then
							r.CFrame = r.CFrame * _ca(0, _mr(35), 0)
						end
					end)
				end
				if ah.yoyo and Y[bl] then
					_tks(function()
						local bm = aY(ah.yoyoDistanceLimit or 35)
						if bm then
							a_(bm)
							_tkd(0.35, a9)
						end
					end)
				end
				if ah.techHelper and _sfi(bl, M, 1, _T) then
					_tks(function()
						_tkw((ah.techHelperDelay or 90) / 1000)
						local bm = aY(35)
						local bn = bm and aN(bm)
						local bo = aN()
						if bn and bo then
							local bq = bn.Position + (ah.techHelperLookUp and _vn(0, 6, 0) or _vn(0, -4, 0))
							bo.CFrame =
								bo.CFrame:Lerp(_CF.lookAt(bo.Position, bq), (ah.techHelperLockPercent or 85) / 100)
						end
					end)
				end
				if ah.autoSurf and _sfi(bl, R, 1, _T) then
					_tks(function()
						local r = aN()
						if r and u then
							local bm = r.CFrame * _cf(0, 0, -22)
							local tw = u:Create(
								r,
								_tw(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
								{ CFrame = bm }
							)
							tw:Play()
						end
					end)
				end
				if ah.upperGrasp and not ah.upperGraspCooldown and (X[bl] or X[bl:match("%d+") or ""]) then
					ah.upperGraspCooldown = _T
					_tkd((ah.upperGraspAfterDelay or 80) / 100, function()
						local bm = aN()
						local bn = aY(ah.upperGraspSearchRadius or 25)
						local bo = bn and aN(bn)
						if bm and bo then
							local bq = _cf(bo.Position + _vn(0, 3, 0), bo.Position)
							if u and (ah.upperGraspTweenTime or 0) > 0 then
								u:Create(
									bm,
									_tw(ah.upperGraspTweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
									{ CFrame = bq }
								):Play()
							else
								bm.CFrame = bq
							end
						end
						_tkd(ah.upperGraspCooldownSeconds or 1.5, function()
							ah.upperGraspCooldown = _F
						end)
					end)
				end
				if (ah.supa or ah.supaV2) and _sfi(bl, M, 1, _T) then
					_tks(function()
						local bm = ah.supaV2 and (ah.supaV2Delay or 80) or (ah.supaDelay or 80)
						_tkw(bm / 1000)
						local bn = aY(50)
						local bo = bn and aN(bn)
						local bq = aN()
						if bo and bq then
							local br = ah.supaV2 and (ah.supaV2TeleportDistance or 5) or (ah.supaBehindOffset or 4)
							local bs = bo.CFrame * _cf(0, 0, br)
							local bt = _CF.lookAt(bs.Position, bo.Position)
							bq.CFrame = bq.CFrame:Lerp(bt, (ah.supaLockPercent or 85) / 100)
							bd()
						end
					end)
				end
				if ah.dashTimer and _sfi(bl, M, 1, _T) then
					if aF then
						local bm = aF:FindFirstChild("Fill", _T)
						if bm and bm:IsA("Frame") then
							bm.Size = _un(1, 0, 1, 0)
							if u then
								u:Create(bm, _tw(5.0, Enum.EasingStyle.Linear), { Size = _un(0, 0, 1, 0) }):Play()
							end
						end
					end
				end
			end)
		end
		local function bh(bi)
			if not ah.OrigLighting then
				ah.OrigLighting = {
					ClockTime = o.ClockTime,
					Brightness = o.Brightness,
					Ambient = o.Ambient,
					OutdoorAmbient = o.OutdoorAmbient,
					ColorShift_Top = o.ColorShift_Top,
				}
				if type(gethiddenproperty) == "function" then
					local ok, bj = _pc(gethiddenproperty, o, "Technology")
					if ok then
						ah.OrigTechnology = bj
					end
				end
			end
			aK(aD)
			aD = nil
			aK(aE)
			aE = nil
			if bi == "Default" then
				o.ClockTime = ah.OrigLighting.ClockTime
				o.Brightness = ah.OrigLighting.Brightness
				o.Ambient = ah.OrigLighting.Ambient
				o.OutdoorAmbient = ah.OrigLighting.OutdoorAmbient
				o.ColorShift_Top = ah.OrigLighting.ColorShift_Top
				if ah.OrigTechnology and type(sethiddenproperty) == "function" then
					_pc(sethiddenproperty, o, "Technology", ah.OrigTechnology)
				end
				J:Notify({ Title = "Shader Hub", Description = "Original lighting restored.", Time = 2 })
				return
			end
			local bj = ag[bi]
			if not bj then
				return
			end
			if bj.ExternalUrl then
				a3(bi, bj.ExternalUrl)
				return
			end
			o.ClockTime = bj.Time
			o.Brightness = bj.Brightness
			o.Ambient = bj.Ambient
			o.OutdoorAmbient = bj.OutdoorAmbient
			o.ColorShift_Top = bj.ColorShift_Top
			if type(sethiddenproperty) == "function" then
				_pc(sethiddenproperty, o, "Technology", "Future")
			end
			if bj.Sky then
				local bk = _iw("Sky")
				bk.Name = "_KH_ShaderSky"
				bk.SkyboxBk = bj.Sky.SkyboxBk
				bk.SkyboxDn = bj.Sky.SkyboxDn
				bk.SkyboxFt = bj.Sky.SkyboxFt
				bk.SkyboxLf = bj.Sky.SkyboxLf
				bk.SkyboxRt = bj.Sky.SkyboxRt
				bk.SkyboxUp = bj.Sky.SkyboxUp
				bk.Parent = o
				aD = bk
			end
			local cc = _iw("ColorCorrectionEffect")
			cc.Name = "_KH_ShaderCC"
			cc.Saturation = 0.15
			cc.Contrast = 0.08
			cc.Parent = o
			aE = cc
		end
		local function bi()
			for k, bj in _pr(ak) do
				aK(bj)
				ak[k] = nil
			end
		end
		local function bj()
			for k, bk in _pr(ar) do
				aK(bk)
				ar[k] = nil
			end
			for k, bk in _pr(as) do
				aK(bk)
				as[k] = nil
			end
			for k, bk in _pr(aq) do
				aK(bk)
				aq[k] = nil
			end
		end
		local function bk(bl)
			for k, c in _pr(bl) do
				if _tf(c) == "RBXScriptConnection" or (type(c) == "table" and type(c.Disconnect) == "function") then
					_pc(function()
						c:Disconnect()
					end)
				end
				bl[k] = nil
			end
		end
		local function bl()
			local bm = aL()
			local bn = aM(bm)
			local bo = aN(bm)
			if bn then
				bn.WalkSpeed = 16
				bn.JumpPower = 50
				bn.AutoRotate = _T
				bn.PlatformStand = _F
				bn.Sit = _F
			end
			if bo and bo:IsA("BasePart") then
				bo.Anchored = _F
			end
			local bq = workspace.CurrentCamera
			if bq and ah.OrigFOV then
				bq.FieldOfView = ah.OrigFOV
			end
			if ah.OrigLighting then
				bh("Default")
			end
			for br, bs in _pr(al) do
				if br and br.Parent then
					_pc(function()
						if
							br:IsA("ParticleEmitter")
							or br:IsA("Trail")
							or br:IsA("Fire")
							or br:IsA("Smoke")
							or br:IsA("Sparkles")
						then
							br.Enabled = bs
						end
					end)
				end
			end
			table.clear(al)
			for br, bs in _pr(am) do
				if br and br.Parent then
					_pc(function()
						br.CanCollide = bs
					end)
				end
			end
			table.clear(am)
			for br, bs in _pr(an) do
				if br and br.Parent then
					_pc(function()
						br.Transparency = bs
					end)
				end
			end
			table.clear(an)
			bi()
			bj()
			bk(au)
			bk(av)
			bk(aw)
			a6(nil)
			a7()
			a9()
			aK(aF)
			aF = nil
			aK(aG)
			aG = nil
			aK(aH)
			aH = nil
		end
		local bm = J:CreateWindow({
			Title = "KATALYST",
			SubTitle = "THE STRONGEST BATTLEGROUNDS",
			ConfigFolder = "KatalystHub_" .. K,
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		bm:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"1:1 Reconstructed Port for The Strongest Battlegrounds",
				"Combat & Counters: AutoBlock, AutoCounter, M1 Catch/Reset/Block, Counter ESP & Toxic",
				"Dashes & Techs: LoopDash v2, Hook Dash, Side Dash Assist, Kyoto, Twisted, Supa, Downslam, YOYO",
				"Movement, Teleports, Animations/Movesets, Shader Hub, VFX Color, Avatar & Server Hop",
			},
		})
		local bn = bm:AddCategory("Combat & Techs")
		local bo = bn:AddTab("Dashes", "zap")
		local bq = bn:AddTab("Character Techs", "sparkles")
		local br = bn:AddTab("Counters & Block", "shield")
		local bs = bm:AddCategory("Player & World")
		local bt = bs:AddTab("Movement & Troll", "wind")
		local bu = bs:AddTab("Teleports & Visuals", "mountain")
		local bv = bs:AddTab("Animations", "wand")
		local bw = bm:AddCategory("ESP & Options")
		local bx = bw:AddTab("ESP & Avatar", "eye")
		local by = bw:AddTab("Options & Server", "server")
		do
			local bz = bo:AddGroupbox("Loop Dash & Hook Dash", "zap")
			bz:AddDropdown("PingPreset", {
				Text = "Ping Preset",
				Description = "Sets the tech's timing for your ping",
				Values = { "10ms (LAN)", "40ms (Good)", "60ms (Default)", "100ms (High)", "200ms (Very High)" },
				Default = "60ms (Default)",
				Callback = function(v)
					ah.PingPreset = v
					ah.pingMs = ad[v] or 60
					ah.postDashWait = aT(ah.pingMs)
				end,
			})
			bz:AddSlider("PingMs", {
				Text = "Custom Ping (ms)",
				Description = "Your own ping, when no preset fits",
				Default = 60,
				Min = 5,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					ah.pingMs = _tn(v) or 60
					ah.postDashWait = aT(ah.pingMs)
				end,
			})
			local bA = bz:AddToggle("LoopDashv2", {
				Text = "Loop Dash v2 / Rework",
				Description = "Just better loop dash, can also be used for oreo tech !",
				Default = _F,
				Callback = function(bB)
					ah.loopRework = bB
					aJ("LoopBlockChecker")
					if bB then
						ai.LoopBlockChecker = l.Heartbeat:Connect(function()
							local bC = aY(35)
							ah.loopReworkBlocked = bC and be(bC) or _F
						end)
					else
						ah.loopReworkBlocked = _F
						ah.loopReworkDebounce = _F
					end
				end,
			})
			J:BindKeybind(bA, { Default = Enum.KeyCode.Z, Mode = "Toggle" })
			bz:AddSlider("LoopRadius", {
				Text = "Loop Radius",
				Default = 6,
				Min = 2,
				Max = 18,
				Decimals = 0,
				Callback = function(v)
					ah.loopRadius = _tn(v) or 6
				end,
			})
			bz:AddSlider("LoopResponsiveness", {
				Text = "Responsiveness",
				Default = 85,
				Min = 20,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					ah.loopReworkResponsiveness = (_tn(v) or 85) / 100
				end,
			})
			bz:AddToggle("ForceJumpEnabled", {
				Text = "Jump Assist",
				Description = "How high Jump Assist lifts you",
				Default = _F,
				Callback = function(v)
					ah.ForceJumpEnabled = v
				end,
			})
			bz:AddSlider("ForceJumpUpwardVelocity", {
				Text = "Jump Assist Velocity",
				Description = "How high Jump Assist lifts you",
				Default = 52,
				Min = 20,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					ah.ForceJumpUpwardVelocity = _tn(v) or 52
				end,
			})
			bz:AddToggle("HookDash", {
				Text = "Hook Dash [Beta]",
				Description = "Side dash that hooks onto your target: V picks, C dashes",
				Default = _F,
				Callback = function(bB)
					ah.hookDash = bB
					aJ("HookDashInput")
					aJ("HookDashWatcher")
					if not bB then
						ah.hookDashTarget = nil
						ah.hookDashToggled = _F
						a6(nil)
						a7()
						J:Notify({ Title = "Hook Dash", Description = "HookDash stopped and cleaned", Time = 2 })
						return
					end
					ai.HookDashWatcher = l.Heartbeat:Connect(function()
						local t = ah.hookDashTarget
						if t then
							local bC = _tf(t) == "Instance" and t:IsA("Player") and t.Character or t
							local h = aM(bC)
							if not bC or not bC.Parent or not h or h.Health <= 0 then
								a6(nil)
								ah.hookDashTarget = nil
								ah.hookDashToggled = _F
								J:Notify({ Title = "Hook Dash", Description = "Target died or removed - cleared", Time = 2 })
							end
						end
					end)
					ai.HookDashInput = q.InputBegan:Connect(function(bC, bD)
						if bD then
							return
						end
						if bC.KeyCode == Enum.KeyCode.V then
							local bE = a0(ah.hookDashRange)
							if bE then
								ah.hookDashTarget = bE
								ah.hookDashToggled = _T
								a6(bE)
								local bF = (bE:IsA("Player") and ("Selected player: " .. bE.Name))
									or "Selected model/dummy"
								J:Notify({ Title = "Hook Dash", Description = bF, Time = 2 })
							else
								J:Notify({ Title = "Hook Dash", Description = "SelectNearest: no target found", Time = 2 })
							end
						elseif bC.KeyCode == Enum.KeyCode.C then
							local bE = ah.hookDashTarget or aY(ah.hookDashRange)
							local bF = bE and aN(bE)
							local bG = aN()
							if bF and bG then
								local lv = a8(bG)
								if lv then
									lv.VectorVelocity = (bF.Position - bG.Position).Unit * (ah.hookDashSpeedN or 120)
									_tkd(ah.hookDashDuration or 0.25, a7)
								end
								bG.CFrame = bF.CFrame * _cf(0, 0, ah.hookDashDistance)
								bc(_F)
							else
								J:Notify({ Title = "Hook Dash", Description = "PerformFull failed: no target", Time = 2 })
							end
						end
					end)
					J:Notify({ Title = "Hook Dash", Description = "HookDash setup complete", Time = 2 })
				end,
			})
			bz:AddSlider("HookDashRange", {
				Text = "Hook Dash Range",
				Default = 55,
				Min = 15,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					ah.hookDashRange = _tn(v) or 55
				end,
			})
		end
		do
			local bz = bo:AddGroupbox("Side Dash & Mobile", "smartphone")
			bz:AddToggle("SideDashAssist", {
				Text = "Side Dash Assist",
				Description = "Side dash like a pro !(V to choose target C to do hook dash, if ur mobile double tap on someone)",
				Default = _F,
				Callback = function(bA)
					ah.sideDashEnabled = bA
					aJ("SideDashInput")
					if not bA then
						return
					end
					ai.SideDashInput = q.InputBegan:Connect(function(bB, bC)
						if bC then
							return
						end
						if ah.sideDashSilent and (bB.KeyCode == Enum.KeyCode.Q) then
							local bD = a0(ah.sideDashRange)
							local bE = bD and aN(bD)
							local bF = aN()
							if bE and bF then
								bF.CFrame = bF.CFrame:Lerp(_CF.lookAt(bF.Position, bE.Position), ah.sideDashSmoothness)
							end
						end
					end)
				end,
			})
			bz:AddSlider("SideDashRange", {
				Text = "Side Dash Range",
				Description = "How smoothly you turn through the dash",
				Default = 45,
				Min = 10,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					ah.sideDashRange = _tn(v) or 45
				end,
			})
			bz:AddToggle("SideDashSilent", {
				Text = "Silent Aim Dash",
				Default = _F,
				Callback = function(v)
					ah.sideDashSilent = v
				end,
			})
			local bA = bo:AddGroupbox("Mobile", "smartphone")
			bA:AddToggle("MobileMode", {
				Text = "Mobile Mode",
				Description = "Puts a dash button on screen for touch",
				Default = _F,
				Callback = function(bB)
					ah.sideDashMobileMode = bB
					aK(aG)
					aG = nil
					if bB then
						local bC = H or (I and I:FindFirstChild("PlayerGui"))
						if bC then
							local sg = _iw("ScreenGui")
							sg.Name = "MobileGui"
							sg.ResetOnSpawn = _F
							local bD = _iw("TextButton")
							bD.Name = "mobileDashGui"
							bD.Size = _uo(72, 72)
							bD.Position = _un(0.82, 0, 0.65, 0)
							bD.Text = "DASH"
							bD.BackgroundColor3 = _cr(30, 35, 50)
							bD.TextColor3 = _cn(1, 1, 1)
							bD.Parent = sg
							bD.MouseButton1Click:Connect(function()
								ba()
							end)
							sg.Parent = bC
							aG = sg
						end
					end
				end,
			})
			local bB = bo:AddGroupbox("Dash Modifiers", "gauge")
			bB:AddToggle("DashClip", {
				Text = "DashClip Enabled",
				Description = "Noclip when dashing",
				Default = _F,
				Callback = function(v)
					ah.dashclipEnabled = v
				end,
			})
			bB:AddSlider("DashClipDuration", {
				Text = "Duration (ms)",
				Description = "How long you pass through things after a dash, in ms",
				Default = 350,
				Min = 50,
				Max = 1000,
				Decimals = 0,
				Callback = function(v)
					ah.dashclipEnableDuration = _tn(v) or 350
				end,
			})
			bB:AddToggle("FastDash", {
				Text = "Fast Dash",
				Default = _F,
				Callback = function(v)
					ah.fastDash = v
				end,
			})
			bB:AddToggle("MouseDash", {
				Text = "Enable MouseDash",
				Description = "Your front dash follows your mouse",
				Default = _F,
				Callback = function(v)
					ah.mouseDash = v
				end,
			})
			bB:AddSlider("MouseDashDelay", {
				Text = "MouseDash Delay (ms)",
				Description = "How long the dash follows your mouse",
				Default = 45,
				Min = 5,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					ah.mouseDashDelay = _tn(v) or 45
				end,
			})
			bB:AddToggle("NoEndLag", {
				Text = "No End Lag",
				Description = "Cuts the end lag after a side dash",
				Default = _F,
				Callback = function(v)
					ah.noEndLag = v
				end,
			})
			bB:AddToggle("NoDashCooldown", {
				Text = "No Dash Cooldown",
				Description = "Dash again without waiting",
				Default = _F,
				Callback = function(bC)
					ah.noDashCooldown = bC
					aJ("NoDashCooldown")
					if bC then
						ai.NoDashCooldown = q.InputBegan:Connect(function(bD, bE)
							if not bE and bD.KeyCode == Enum.KeyCode.Q then
								local bF = aL()
								if bF and bF:GetAttribute("DashCooldown") then
									bF:SetAttribute("DashCooldown", _F)
								end
							end
						end)
					end
				end,
			})
			bB:AddToggle("DashTimer", {
				Text = "Dash Timer",
				Description = "Shows a bar for your dash cooldown",
				Default = _F,
				Callback = function(bC)
					ah.dashTimer = bC
					aK(aF)
					aF = nil
					if bC then
						local bD = H or (I and I:FindFirstChild("PlayerGui"))
						if bD then
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_DashTimer"
							sg.ResetOnSpawn = _F
							local bg = _iw("Frame")
							bg.Size = _uo(180, 12)
							bg.Position = _un(0.5, -90, 0.85, 0)
							bg.BackgroundColor3 = _cr(22, 24, 30)
							bg.Parent = sg
							local bE = _iw("Frame")
							bE.Name = "Fill"
							bE.Size = _un(0, 0, 1, 0)
							bE.BackgroundColor3 = _cr(0, 195, 255)
							bE.Parent = bg
							sg.Parent = bD
							aF = sg
						end
						J:Notify({ Title = "Dash Timer", Description = "Dash Timer enabled", Time = 2 })
					else
						J:Notify({ Title = "Dash Timer", Description = "Dash Timer disabled", Time = 2 })
					end
				end,
			})
		end
		do
			local bz = bq:AddGroupbox("Character Techs", "sparkles")
			bz:AddToggle("AutoKyoto", {
				Text = "Auto Kyoto",
				Description = "Does the Kyoto combo for you",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("kakyoAutoEnabled", 0.15, function()
							local bB, bC = aY(ah.kakyoDistance)
							local bD = bB and aN(bB)
							local bE = aN()
							if bD and bE and bC <= ah.kakyoDistance then
								bE.CFrame = _CF.lookAt(bE.Position, bD.Position)
							end
						end)
					else
						ah.kakyoAutoEnabled = _F
						aJ("kakyoAutoEnabled")
					end
				end,
			})
			bz:AddSlider("KyotoDelay", {
				Text = "Kyoto Delay (ms)",
				Default = 180,
				Min = 30,
				Max = 450,
				Decimals = 0,
				Callback = function(v)
					ah.kakyoStartDelay = _tn(v) or 180
				end,
			})
			bz:AddToggle("AutoWhirlwindDunk", {
				Text = "Auto Lethal Dunk",
				Description = "Lifts you up during Lethal Whirlwind Stream for the dunk",
				Default = _F,
				Callback = function(v)
					ah.autoWhirlwindDunk = v
				end,
			})
			bz:AddToggle("InstantTwisted", {
				Text = "Enable Instant Twisted",
				Description = "Dashes straight out of your 4th M1",
				Default = _F,
				Callback = function(v)
					ah.autoTwisted = v
				end,
			})
			bz:AddToggle("SupaTech", {
				Text = "Supa Tech",
				Description = "Does Supa tech when you dash at someone",
				Default = _F,
				Callback = function(v)
					ah.supa = v
				end,
			})
			bz:AddToggle("SupaV2", {
				Text = "Supa V2",
				Description = "Lethal water into a dash",
				Default = _F,
				Callback = function(v)
					ah.supaV2 = v
				end,
			})
			bz:AddSlider("SupaDelay", {
				Text = "Supa Delay (ms)",
				Default = 80,
				Min = 10,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					ah.supaDelay = _tn(v) or 80
					ah.supaV2Delay = ah.supaDelay
				end,
			})
			bz:AddSlider("SupaBehindOffset", {
				Text = "Supa Behind Offset",
				Default = 4,
				Min = 1,
				Max = 12,
				Decimals = 1,
				Callback = function(v)
					ah.supaBehindOffset = _tn(v) or 4
				end,
			})
			bz:AddToggle("UpperGrasp", {
				Text = "Upper Grasp",
				Description = "Enabled - Will trigger on dash animations",
				Default = _F,
				Callback = function(v)
					ah.upperGrasp = v
					ah.upperGraspCooldown = _F
					if v then
						J:Notify({ Title = "Upper Grasp", Description = "Enabled - Will trigger on dash animations", Time = 2 })
					end
				end,
			})
			bz:AddToggle("AutoSurf", {
				Text = "Auto Hunter Surf",
				Description = "Carries you forward during Hunter's surf",
				Default = _F,
				Callback = function(v)
					ah.autoSurf = v
				end,
			})
			bz:AddToggle("TrueDownSlam", {
				Text = "True Down Slam",
				Description = "Lifts you on the last M1 so it slams down",
				Default = _F,
				Callback = function(v)
					ah.downSlam = v
				end,
			})
			bz:AddToggle("SlideM1", {
				Text = "M1 Slide",
				Description = "Turns sideways during M1s for extra reach",
				Default = _F,
				Callback = function(v)
					ah.slideM1 = v
				end,
			})
			bz:AddToggle("YOYO", {
				Text = "YOYO",
				Description = "Attaches AlignPosition + AlignOrientation during dashes",
				Default = _F,
				Callback = function(v)
					ah.yoyo = v
					if not v then
						a9()
					end
				end,
			})
			bz:AddToggle("TechHelper", {
				Text = "Tech Helper",
				Description = "Tilts you after a front dash so techs land",
				Default = _F,
				Callback = function(v)
					ah.techHelper = v
				end,
			})
			bz:AddSlider("TechHelperLockPercent", {
				Text = "Tech Helper Lock %",
				Default = 85,
				Min = 10,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					ah.techHelperLockPercent = _tn(v) or 85
				end,
			})
		end
		do
			local bz = bq:AddGroupbox("Coming Soon", "clock")
			bz:AddButton({
				Text = "Backdash Cancel",
				Description = "[COMING SOON] Cancel backdash endlag",
				Func = function()
					J:Notify({ Title = "Backdash Cancel", Description = "Coming Soon", Time = 2 })
				end,
			})
			bz:AddButton({
				Text = "Supa REWORK",
				Description = "[COMING SOON] Next-gen Supa timing engine",
				Func = function()
					J:Notify({ Title = "Supa REWORK", Description = "Coming Soon", Time = 2 })
				end,
			})
			bz:AddButton({
				Text = "Uppercut Jump",
				Description = "[COMING SOON] Automatic uppercut jump extend",
				Func = function()
					J:Notify({ Title = "Uppercut Jump", Description = "Coming Soon", Time = 2 })
				end,
			})
			bz:AddButton({
				Text = "Wall Extend",
				Description = "[COMING SOON] Wall combo extender",
				Func = function()
					J:Notify({ Title = "Wall Extend", Description = "Coming Soon", Time = 2 })
				end,
			})
		end
		do
			local bz = br:AddGroupbox("Counters, Block & M1", "shield")
			bz:AddToggle("AutoBlock", {
				Text = "Enable AutoBlock",
				Description = "Blocks attacks from players near you",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("AutoBlock", 0.06, function()
							local bB, bC = aY(ah.BlockDistance)
							if bB and bC <= ah.BlockDistance then
								local bD = aO(bB)
								if bD then
									local ok, bE = _pc(function()
										return bD:GetPlayingAnimationTracks()
									end)
									if ok and type(bE) == "table" then
										for _, tr in _ip(bE) do
											local bF = tr.Animation and _ts(tr.Animation.AnimationId) or ""
											if V[bF] then
												if not aQ({ Goal = "KeyPress", Key = Enum.KeyCode.F }) then
													aR(Enum.KeyCode.F, 120)
												end
												break
											end
										end
									end
								end
							end
						end)
					else
						ah.AutoBlock = _F
						aJ("AutoBlock")
					end
				end,
			})
			bz:AddSlider("BlockDistance", {
				Text = "Block Distance (studs)",
				Default = 14,
				Min = 4,
				Max = 35,
				Decimals = 0,
				Callback = function(v)
					ah.BlockDistance = _tn(v) or 14
				end,
			})
			bz:AddToggle("AutoCounter", {
				Text = "Auto Counter",
				Description = "Automatically counter attacks",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("autoCounter", 0.06, function()
							local bB, bC = aY(ah.autoCounterDistance)
							if bB and bC <= ah.autoCounterDistance then
								local bD = aU("Prey's Peril") or aU("Saitama Death Counter")
								if bD then
									local bE = aO(bB)
									if bE then
										local ok, bF = _pc(function()
											return bE:GetPlayingAnimationTracks()
										end)
										if ok and type(bF) == "table" then
											for _, tr in _ip(bF) do
												local bG = tr.Animation and _ts(tr.Animation.AnimationId) or ""
												if V[bG] then
													if not aQ({ Tool = bD, Goal = "Console Move" }) then
														aR(Enum.KeyCode.Two, 45)
													end
													break
												end
											end
										end
									end
								end
							end
						end)
					else
						ah.autoCounter = _F
						aJ("autoCounter")
					end
				end,
			})
			bz:AddSlider("AutoCounterDistance", {
				Text = "Counter Distance",
				Default = 14,
				Min = 4,
				Max = 35,
				Decimals = 0,
				Callback = function(v)
					ah.autoCounterDistance = _tn(v) or 14
				end,
			})
			bz:AddToggle("M1Catch", {
				Text = "Enable M1 Catch",
				Description = "M1s for you during a side dash",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("m1Catch", 0.1, function()
							local bB, bC = aY(ah.m1Range)
							if bB and bC <= ah.m1Range then
								bd()
							end
						end)
					else
						ah.m1Catch = _F
						aJ("m1Catch")
					end
					J:Notify({ Title = "M1 Catch", Description = bA and "Enabled" or "Disabled", Time = 2 })
				end,
			})
			bz:AddSlider("M1Range", {
				Text = "M1 Catch Range (studs)",
				Default = 12,
				Min = 4,
				Max = 25,
				Decimals = 0,
				Callback = function(v)
					ah.m1Range = _tn(v) or 12
				end,
			})
			bz:AddSlider("M1Hold", {
				Text = "M1 Catch Hold (ms)",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					ah.m1Hold = _tn(v) or 60
				end,
			})
			bz:AddSlider("M1Pred", {
				Text = "M1 Catch Prediction %",
				Default = 50,
				Min = 0,
				Max = 100,
				Decimals = 0,
				Callback = function(v)
					ah.m1Pred = _tn(v) or 50
				end,
			})
			bz:AddToggle("M1Block", {
				Text = "M1 Block (Compatible with M2 Block)",
				Description = "Drops your block when you click so the M1 comes out",
				Default = _F,
				Callback = function(bA)
					ah.m1Block = bA
					aJ("M1Block")
					if bA then
						ai.M1Block = q.InputBegan:Connect(function(bB, bC)
							if not bC and bB.UserInputType == Enum.UserInputType.MouseButton1 then
								if F and type(F.SendKeyEvent) == "function" then
									aI("M1DropBlock", function()
										F:SendKeyEvent(_F, Enum.KeyCode.F, _F, game)
									end)
								end
							end
						end)
					end
				end,
			})
			bz:AddToggle("M2Block", {
				Text = "M2 Block",
				Description = "Hold right click to block",
				Default = _F,
				Callback = function(bA)
					ah.m2Block = bA
					aJ("M2BlockBegin")
					aJ("M2BlockEnd")
					if bA then
						ai.M2BlockBegin = q.InputBegan:Connect(function(bB, bC)
							if not bC and bB.UserInputType == Enum.UserInputType.MouseButton2 then
								if F and type(F.SendKeyEvent) == "function" then
									aI("M2BlockDown", F.SendKeyEvent, F, _T, Enum.KeyCode.F, _F, game)
								end
							end
						end)
						ai.M2BlockEnd = q.InputEnded:Connect(function(bB, bC)
							if not bC and bB.UserInputType == Enum.UserInputType.MouseButton2 then
								if F and type(F.SendKeyEvent) == "function" then
									aI("M2BlockUp", F.SendKeyEvent, F, _F, Enum.KeyCode.F, _F, game)
								end
							end
						end)
					end
				end,
			})
		end
		do
			local bz = br:AddGroupbox("Indicators & Hitbox", "crosshair")
			bz:AddToggle("CounterESP", {
				Text = "Counter ESP",
				Description = "Highlights players as they use a counter",
				Default = _F,
				Callback = function(bA)
					ah.sigmaESP = bA
					bk(av)
					if not bA then
						for _, ch in _ip(workspace:GetChildren()) do
							if ch:IsA("Highlight") and ch.Name == "CounterESP_Highlight" then
								aK(ch)
							end
						end
						return
					end
					local function bB(bC)
						local bD = aO(bC)
						if not bD then
							return
						end
						local c = bD.AnimationPlayed:Connect(function(tr)
							local bE = tr.Animation and _ts(tr.Animation.AnimationId) or ""
							if W[bE] then
								local hl = _iw("Highlight")
								hl.Name = "CounterESP_Highlight"
								hl.FillColor = ah.sigmaColor or _cr(255, 0, 0)
								hl.OutlineColor = _cr(80, 0, 0)
								hl.FillTransparency = 0.25
								hl.OutlineTransparency = 0
								hl.Adornee = bC
								hl.Parent = workspace
								_tkd(1.5, function()
									if hl and hl.Parent and u then
										local tw =
											u:Create(hl, _tw(0.4), { FillTransparency = 1, OutlineTransparency = 1 })
										tw:Play()
										tw.Completed:Once(function()
											aK(hl)
										end)
									else
										aK(hl)
									end
								end)
							end
						end)
						_tin(av, c)
					end
					for _, bC in _ip(j:GetPlayers()) do
						if bC ~= I and bC.Character then
							bB(bC.Character)
						end
						_tin(av, bC.CharacterAdded:Connect(bB))
					end
				end,
			})
			bz:AddColorPicker("SigmaColor", {
				Text = "Counter ESP Color",
				Default = _cr(255, 0, 0),
				Callback = function(bA)
					ah.sigmaColor = bA
				end,
			})
			bz:AddToggle("CounterToxic", {
				Text = "Counter Toxic",
				Description = "Taunts in chat when someone near you counters",
				Default = _F,
				Callback = function(bA)
					ah.counterToxic = bA
					bk(aw)
					if bA then
						local bB = 0
						local function bC(bD)
							local bE = aO(bD)
							if not bE then
								return
							end
							local c = bE.AnimationPlayed:Connect(function(tr)
								local bF = tr.Animation and _ts(tr.Animation.AnimationId) or ""
								if W[bF] and os.clock() - bB > 3 then
									local r = aN(bD)
									local bG = aN()
									if r and bG and (r.Position - bG.Position).Magnitude <= 14 then
										bB = os.clock()
										aS(ae[math.random(1, #ae)])
									end
								end
							end)
							_tin(aw, c)
						end
						for _, bD in _ip(j:GetPlayers()) do
							if bD ~= I and bD.Character then
								bC(bD.Character)
							end
							_tin(aw, bD.CharacterAdded:Connect(bC))
						end
						J:Notify({ Title = "Counter Toxic", Description = "Counter Toxic enabled", Time = 2 })
					else
						J:Notify({ Title = "Counter Toxic", Description = "Counter Toxic disabled", Time = 2 })
					end
				end,
			})
			bz:AddToggle("BlockIndicator", {
				Text = "Block Indicator",
				Description = "Highlights players when they hold block",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("BlockIndicator", 0.2, function()
							for _, bB in _ip(j:GetPlayers()) do
								if bB ~= I and bB.Character then
									local id = "BLK_" .. _ts(bB.UserId)
									if be(bB.Character) then
										if not ar[id] then
											local hl = _iw("Highlight")
											hl.Name = "_KH_BlockInd"
											hl.FillColor = _cr(255, 65, 65)
											hl.FillTransparency = 0.5
											hl.Adornee = bB.Character
											hl.Parent = bB.Character
											ar[id] = hl
										end
									elseif ar[id] then
										aK(ar[id])
										ar[id] = nil
									end
								end
							end
						end)
					else
						ah.BlockIndicator = _F
						aJ("BlockIndicator")
						for k, v in _pr(ar) do
							aK(v)
							ar[k] = nil
						end
					end
				end,
			})
			bz:AddToggle("ArrowIndicator", {
				Text = "Arrow Indicator",
				Description = "Marks players with a red arrow when they block",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("arrowIndicator", 0.2, function()
							for _, bB in _ip(j:GetPlayers()) do
								if bB ~= I and bB.Character then
									local bC = bB.Character:FindFirstChild("Head")
									local id = "ARR_" .. _ts(bB.UserId)
									if bC and be(bB.Character) then
										if not as[id] then
											local bb = _iw("BillboardGui")
											bb.Name = "ArrowBillboard"
											bb.Size = _uo(36, 36)
											bb.StudsOffset = _vn(0, 3, 0)
											bb.AlwaysOnTop = _T
											bb.Adornee = bC
											local bD = _iw("TextLabel")
											bD.Size = _us(1, 1)
											bD.BackgroundTransparency = 1
											bD.Text = "v"
											bD.TextScaled = _T
											bD.TextColor3 = _cr(255, 55, 55)
											bD.Parent = bb
											bb.Parent = bC
											as[id] = bb
										end
									elseif as[id] then
										aK(as[id])
										as[id] = nil
									end
								end
							end
						end)
					else
						ah.arrowIndicator = _F
						aJ("arrowIndicator")
						for k, v in _pr(as) do
							aK(v)
							as[k] = nil
						end
					end
				end,
			})
			bz:AddToggle("SimpleShowHitbox", {
				Text = "Simple Show Hitbox",
				Description = "Displays BoxHandleAdornment + Outline hitboxes",
				Default = _F,
				Callback = function(bA)
					if bA then
						a2("simpleShowHitbox", 0.25, function()
							for _, bB in _ip(aX()) do
								local r = aN(bB)
								if r and not aq[bB] then
									local bC = _iw("BoxHandleAdornment")
									bC.Name = "ScriptSimpleHitboxVisual_Outline"
									bC.Adornee = r
									bC.AlwaysOnTop = _T
									bC.ZIndex = 5
									bC.Size = _vn(2, 2, 1)
									bC.Color3 = ah.hitboxColor or _cr(255, 85, 85)
									bC.Transparency = 0.45
									bC.Parent = r
									aq[bB] = bC
								end
							end
						end)
					else
						ah.simpleShowHitbox = _F
						aJ("simpleShowHitbox")
						for k, v in _pr(aq) do
							aK(v)
							aq[k] = nil
						end
					end
				end,
			})
			bz:AddColorPicker("HitboxColor", {
				Text = "Hitbox Color",
				Default = _cr(255, 85, 85),
				Callback = function(bA)
					ah.hitboxColor = bA
					for _, bB in _pr(aq) do
						if bB and bB.Parent then
							bB.Color3 = bA
						end
					end
				end,
			})
			bz:AddToggle("HitboxAbuse", {
				Text = "HitboxAbuse (PC ONLY)",
				Description = "Expands target rootbox reach during combat",
				Default = _F,
				Callback = function(bA)
					ah.HitboxAbuse = bA
					if bA then
						a2("HitboxAbuse", 0.3, function()
							for _, bB in _ip(aX()) do
								local r = aN(bB)
								if r and r:IsA("BasePart") then
									r.Size = _vn(5, 5, 5)
									r.Transparency = 0.7
								end
							end
						end)
					else
						aJ("HitboxAbuse")
						for _, bB in _ip(aX()) do
							local r = aN(bB)
							if r and r:IsA("BasePart") then
								r.Size = _vn(2, 2, 1)
								r.Transparency = 1
							end
						end
					end
				end,
			})
		end
		do
			local bz = bt:AddGroupbox("Movement & Collisions", "wind")
			bz:AddToggle("SpeedBoost", {
				Text = "Speed Boost",
				Default = _F,
				Callback = function(bA)
					ah.SpeedBoost = bA
					aJ("SpeedBoost")
					if bA then
						ai.SpeedBoost = l.Heartbeat:Connect(function()
							local bB = aM()
							if bB then
								bB.WalkSpeed = ah.SpeedValue
							end
						end)
					else
						local bB = aM()
						if bB then
							bB.WalkSpeed = 16
						end
					end
				end,
			})
			bz:AddSlider("SpeedValue", {
				Text = "Speed Value",
				Default = 36,
				Min = 16,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					ah.SpeedValue = _tn(v) or 36
				end,
			})
			bz:AddToggle("JumpBoost", {
				Text = "Jump Boost",
				Description = "Makes you jump higher",
				Default = _F,
				Callback = function(bA)
					ah.JumpBoost = bA
					aJ("JumpBoost")
					if bA then
						ai.JumpBoost = l.Heartbeat:Connect(function()
							local bB = aM()
							if bB then
								bB.UseJumpPower = _T
								bB.JumpPower = ah.JumpValue
							end
						end)
					else
						local bB = aM()
						if bB then
							bB.JumpPower = 50
						end
					end
				end,
			})
			bz:AddSlider("JumpValue", {
				Text = "Jump Height",
				Description = "How high Jump Boost takes you",
				Default = 65,
				Min = 50,
				Max = 160,
				Decimals = 0,
				Callback = function(v)
					ah.JumpValue = _tn(v) or 65
				end,
			})
			bz:AddToggle("AutoJump", {
				Text = "Auto Jump",
				Description = "Keeps you jumping while you run",
				Default = _F,
				Callback = function(bA)
					ah.autoJump = bA
					aJ("AutoJump")
					if bA then
						ai.AutoJump = l.Heartbeat:Connect(function()
							local bB = aM()
							if bB and bB.MoveDirection.Magnitude > 0.1 then
								bB.Jump = _T
							end
						end)
					end
				end,
			})
			bz:AddToggle("NoStun", {
				Text = "No Stun",
				Description = "Stops you from getting stunned",
				Default = _F,
				Callback = function(bA)
					ah.noStun = bA
					aJ("NoStun")
					if bA then
						ai.NoStun = l.Heartbeat:Connect(function()
							local bB = aL()
							local bC = aM(bB)
							if bB then
								local bD = bB:FindFirstChild("Stunned")
								if bD then
									aK(bD)
								end
								if bB:GetAttribute("Stunned") then
									bB:SetAttribute("Stunned", _F)
								end
							end
							if bC then
								bC.PlatformStand = _F
								if bC.WalkSpeed == 0 or bC.WalkSpeed < 16 then
									bC.WalkSpeed = ah.SpeedBoost and ah.SpeedValue or 16
								end
							end
						end)
					end
				end,
			})
			bz:AddToggle("NoSlow", {
				Text = "No Slow",
				Description = "Stops moves from slowing you down",
				Default = _F,
				Callback = function(bA)
					ah.noSlow = bA
					aJ("NoSlow")
					if bA then
						ai.NoSlow = l.Heartbeat:Connect(function()
							local bB = aM()
							if bB and bB.WalkSpeed < 16 then
								bB.WalkSpeed = ah.SpeedBoost and ah.SpeedValue or 16
							end
						end)
					end
				end,
			})
			bz:AddToggle("NoFatigue", {
				Text = "No Fatigue",
				Description = "Turns off fatigue",
				Default = _F,
				Callback = function(bA)
					ah.noFatigue = bA
					aJ("NoFatigue")
					if bA then
						ai.NoFatigue = l.Heartbeat:Connect(function()
							local bB = aL()
							if bB and bB:GetAttribute("Fatigue") then
								bB:SetAttribute("Fatigue", _F)
							end
						end)
					end
				end,
			})
			bz:AddToggle("NoClipPlayers", {
				Text = "No Clip Players",
				Default = _F,
				Callback = function(bA)
					ah.noClip = bA
					aJ("NoClipPlayers")
					if bA then
						ai.NoClipPlayers = l.Stepped:Connect(function()
							for _, bB in _ip(j:GetPlayers()) do
								if bB ~= I and bB.Character then
									for _, p in _ip(bB.Character:GetDescendants()) do
										if p:IsA("BasePart") then
											if am[p] == nil then
												am[p] = p.CanCollide
											end
											p.CanCollide = _F
										end
									end
								end
							end
						end)
					else
						for p, bB in _pr(am) do
							if p and p.Parent then
								p.CanCollide = bB
							end
						end
						table.clear(am)
					end
				end,
			})
			bz:AddToggle("OnlyTorsoCollisions", {
				Text = "Only Torso Collisions",
				Description = "Other players only collide with their torso",
				Default = _F,
				Callback = function(bA)
					ah.onlyTorsoCollisions = bA
					bk(au)
					local function bB(bC)
						if not bC or bC == aL() then
							return
						end
						for _, p in _ip(bC:GetDescendants()) do
							if p:IsA("BasePart") then
								local bD = (
									p.Name == "Torso"
									or p.Name == "UpperTorso"
									or p.Name == "LowerTorso"
									or p.Name == "HumanoidRootPart"
								)
								if am[p] == nil then
									am[p] = p.CanCollide
								end
								p.CanCollide = bD
							end
						end
					end
					if bA then
						for _, bC in _ip(j:GetPlayers()) do
							if bC ~= I and bC.Character then
								bB(bC.Character)
							end
							_tin(au, bC.CharacterAdded:Connect(bB))
						end
						local bC = aZ()
						if bC then
							bB(bC)
						end
						J:Notify({ Title = "Only Torso Collisions", Description = "Only Torso Collisions enabled", Time = 2 })
					else
						for p, bC in _pr(am) do
							if p and p.Parent then
								p.CanCollide = bC
							end
						end
						table.clear(am)
						J:Notify({ Title = "Only Torso Collisions", Description = "Only Torso Collisions disabled", Time = 2 })
					end
				end,
			})
			bz:AddToggle("RespawnAtDeath", {
				Text = "Respawn at Death",
				Default = _F,
				Callback = function(bA)
					ah.respawnAtDeath = bA
					aJ("RespawnAtDeath")
					if bA and I then
						local function bB(bC)
							local bD = aM(bC)
							if bD then
								bD.Died:Connect(function()
									local r = aN(bC)
									if r then
										ah._LastDeathPosition = r.CFrame
									end
								end)
							end
							if ah._LastDeathPosition and ah.respawnAtDeath then
								_tkw(0.5)
								local r = aN(bC)
								if r then
									r.CFrame = ah._LastDeathPosition
								end
							end
						end
						if I.Character then
							bB(I.Character)
						end
						ai.RespawnAtDeath = I.CharacterAdded:Connect(bB)
					end
				end,
			})
		end
		do
			local bz = bt:AddGroupbox("Troll & Body", "flame")
			bz:AddToggle("Freeze", {
				Text = "Freeze",
				Default = _F,
				Callback = function(bA)
					ah.freeze = bA
					local r = aN()
					if r and r:IsA("BasePart") then
						r.Anchored = bA
					end
				end,
			})
			bz:AddToggle("Spin", {
				Text = "Spin",
				Default = _F,
				Callback = function(bA)
					ah.spin = bA
					aJ("SpinLoop")
					if bA then
						ai.SpinLoop = l.Heartbeat:Connect(function(dt)
							local r = aN()
							if r then
								r.CFrame = r.CFrame * _ca(0, _mr((ah.spinSpeed or 20) * 60 * (dt or 0.016)), 0)
							end
						end)
					end
				end,
			})
			bz:AddToggle("Sit", {
				Text = "Sit",
				Default = _F,
				Callback = function(bA)
					ah.sit = bA
					local bB = aM()
					if bB then
						bB.Sit = bA
					end
				end,
			})
			bz:AddToggle("Invisible", {
				Text = "Invisible",
				Default = _F,
				Callback = function(bA)
					ah.invisible = bA
					local bB = aL()
					if not bB then
						return
					end
					if bA then
						for _, p in _ip(bB:GetDescendants()) do
							if (p:IsA("BasePart") or p:IsA("Decal")) and p.Name ~= "HumanoidRootPart" then
								if an[p] == nil then
									an[p] = p.Transparency
								end
								p.Transparency = 1
							end
						end
					else
						for p, bC in _pr(an) do
							if p and p.Parent then
								p.Transparency = bC
							end
						end
						table.clear(an)
					end
				end,
			})
			bz:AddToggle("BigHead", {
				Text = "Big Head",
				Default = _F,
				Callback = function(bA)
					ah.bighead = bA
					local bB = aM()
					if not bB then
						return
					end
					local hs = bB:FindFirstChild("HeadScale")
					if hs and hs:IsA("NumberValue") then
						hs.Value = bA and 3 or 1
					elseif bA then
						J:Notify({ Title = "Big Head", Description = "no head scale (R6 avatar)", Time = 2 })
					end
				end,
			})
			bz:AddSlider("BodyScale", {
				Text = "Scale",
				Default = 1,
				Min = 0.3,
				Max = 5,
				Decimals = 1,
				Callback = function(v)
					local bA = _tn(v) or 1
					ah.scale = bA
					local bB = aM()
					if not bB then
						return
					end
					for _, bC in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
						local nv = bB:FindFirstChild(bC)
						if nv and nv:IsA("NumberValue") then
							nv.Value = bA
						end
					end
				end,
			})
			bz:AddToggle("Fling", {
				Text = "Fling",
				Default = _F,
				Callback = function(bA)
					ah.fling = bA
					aJ("FlingLoop")
					if bA then
						ai.FlingLoop = l.Heartbeat:Connect(function()
							local r = aN()
							local bB = aY(25)
							local bC = bB and aN(bB)
							if r and bC then
								r.CFrame = bC.CFrame
								r.AssemblyLinearVelocity = _vn(2500, 1500, 2500)
							end
						end)
					end
				end,
			})
		end
		do
			local bz = bu:AddGroupbox("Teleports", "mountain")
			local bA = {}
			for bB in _pr(ac) do
				_tin(bA, bB)
			end
			_tin(bA, "Weakest Dummy")
			table.sort(bA)
			bz:AddDropdown("LocationSelect", {
				Text = "Teleports",
				Values = bA,
				Default = "Middle of Map",
				Callback = function(v)
					ah.SelectedLocation = v
				end,
			})
			bz:AddButton({
				Text = "Teleport",
				Func = function()
					local r = aN()
					if not r then
						return
					end
					if ah.SelectedLocation == "Weakest Dummy" then
						local bB = aZ()
						local bC = bB and aN(bB)
						if bC then
							r.CFrame = bC.CFrame * _cf(0, 0, 4)
							r.AssemblyLinearVelocity = _V3.zero
						end
						return
					end
					local cf = ac[ah.SelectedLocation]
					if cf then
						r.CFrame = cf
						r.AssemblyLinearVelocity = _V3.zero
					end
				end,
			})
			bz:AddButton({
				Text = "Teleport Behind",
				Func = function()
					local r = aN()
					local bB = aY(120)
					local bC = bB and aN(bB)
					if r and bC then
						r.CFrame = bC.CFrame * _cf(0, 0, 4)
						r.AssemblyLinearVelocity = _V3.zero
					end
				end,
			})
		end
		do
			local bz = bu:AddGroupbox("Shader Hub & Visuals", "sparkles")
			local bA = { "Default" }
			for bB in _pr(ag) do
				_tin(bA, bB)
			end
			table.sort(bA)
			bz:AddDropdown("ShaderPreset", {
				Text = "Shader Hub",
				Values = bA,
				Default = "Default",
				Callback = function(v)
					ah.ShaderPreset = v
					bh(v)
					if v == "Default" then
						J:Notify({ Title = "Shader Hub", Description = "Shader Disabled", Time = 2 })
					else
						J:Notify({ Title = "Shader Hub", Description = "Shader Applied", Time = 2 })
					end
				end,
			})
			bz:AddColorPicker("VFXColor", {
				Text = "VFX Color",
				Description = "Pick a custom VFX color",
				Default = _cr(0, 175, 255),
				Callback = function(bB)
					ah.vfxColorChanger = bB
					local bC = aL()
					if bC then
						for _, d in _ip(bC:GetDescendants()) do
							if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
								_pc(function()
									d.Color = ColorSequence.new(bB)
								end)
							elseif d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then
								_pc(function()
									d.Color = bB
								end)
							end
						end
					end
				end,
			})
			bz:AddToggle("AntiThrownParticles", {
				Text = "Anti Thrown Particles",
				Description = "Hooks workspace Thrown VFX emitters",
				Default = _F,
				Callback = function(bB)
					ah.AntiThrownParticles = bB
					if bB then
						a5()
						local bC = workspace:FindFirstChild("Thrown")
						if bC then
							for _, bD in _ip(bC:GetDescendants()) do
								if bD:IsA("ParticleEmitter") then
									bD.Enabled = _F
								end
							end
						end
					end
				end,
			})
			bz:AddSlider("FOVValue", {
				Text = "Camera FOV",
				Default = 70,
				Min = 50,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					ah.FOVValue = _tn(v) or 70
					local bB = workspace.CurrentCamera
					if bB then
						if not ah.OrigFOV then
							ah.OrigFOV = bB.FieldOfView
						end
						bB.FieldOfView = ah.FOVValue
					end
				end,
			})
			bz:AddSlider("StretchScreen", {
				Text = "Stretch Screen",
				Description = "Stretches your screen; 100 is normal",
				Default = 100,
				Min = 50,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					ah.stretchScreenValue = _tn(v) or 100
					aJ("StretchScreen")
					if ah.stretchScreenValue ~= 100 then
						ah.StretchScreen = _T
						ai.StretchScreen = l.RenderStepped:Connect(function()
							local bB = workspace.CurrentCamera
							if bB then
								bB.CFrame = bB.CFrame * _cf(
									0,
									0,
									0,
									1,
									0,
									0,
									0,
									ah.stretchScreenValue / 100,
									0,
									0,
									0,
									1
								)
							end
						end)
					else
						ah.StretchScreen = _F
					end
				end,
			})
			bz:AddToggle("FPSBoost", {
				Text = "FPS Boost",
				Description = "Strips effects and detail for more FPS",
				Default = _F,
				Callback = function(bB)
					ah.fpsBoost = bB
					if bB then
						o.GlobalShadows = _F
						for _, bC in _ip(workspace:GetDescendants()) do
							if
								bC:IsA("ParticleEmitter")
								or bC:IsA("Trail")
								or bC:IsA("Fire")
								or bC:IsA("Smoke")
								or bC:IsA("Sparkles")
							then
								al[bC] = bC.Enabled
								bC.Enabled = _F
							elseif bC:IsA("MeshPart") or bC:IsA("Texture") then
								_pc(function()
									if bC:IsA("MeshPart") then
										bC.Material = Enum.Material.SmoothPlastic
										bC.CastShadow = _F
									end
								end)
							end
						end
						if type(setfpscap) == "function" then
							_pc(setfpscap, 240)
						end
					else
						o.GlobalShadows = _T
						for bC, bD in _pr(al) do
							if bC and bC.Parent then
								_pc(function()
									bC.Enabled = bD
								end)
							end
						end
						table.clear(al)
						J:Notify({ Title = "FPS Boost", Description = "FPS Boost disabled", Time = 2 })
					end
				end,
			})
			bz:AddToggle("FPSManager", {
				Text = "FPS Manager",
				Default = _F,
				Callback = function(bB)
					ah.FPSManager = bB
					if bB then
						local bC = 0
						_pc(function()
							local bD = G and G:FindFirstChild("Network")
							local bE = bD and bD:FindFirstChild("ServerStatsItem")
							local dp = bE and bE:FindFirstChild("Data Ping")
							if dp and type(dp.GetValue) == "function" then
								bC = _mf(dp:GetValue())
							end
						end)
						J:Notify({ Title = "FPS Manager", Description = "Estimated FPS: 60 | Ping: " .. _ts(bC) .. "ms", Time = 2 })
					end
				end,
			})
		end
		do
			local bz = bv:AddGroupbox("Animations", "wand")
			local bA = {}
			for bB in _pr(af) do
				_tin(bA, bB)
			end
			table.sort(bA)
			bz:AddDropdown("MovesetSelect", {
				Text = "Movesets",
				Values = bA,
				Default = "JJS GOJO v3",
				Callback = function(v)
					ah.SelectedMoveset = v
				end,
			})
			bz:AddButton({
				Text = "Load Moveset",
				Func = function()
					local bB = af[ah.SelectedMoveset]
					if bB then
						a3(ah.SelectedMoveset, bB)
					end
				end,
			})
			bz:AddButton({
				Text = "Stop Animations",
				Func = function()
					aW()
				end,
			})
			bz:AddToggle("ShowCharacterBadge", {
				Text = "Show Character Icon",
				Description = "Displays KJ / Tech / Default moveset icon badge",
				Default = _F,
				Callback = function(bB)
					ah.ShowCharacter = bB
					aK(aH)
					aH = nil
					if bB then
						local bC = aL()
						local bD = bC and bC:GetAttribute("Character") or "Default"
						local bE = aa[bD] or aa.Default
						local bF = H or (I and I:FindFirstChild("PlayerGui"))
						if bF then
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_CharBadge"
							sg.ResetOnSpawn = _F
							local bG = _iw("ImageLabel")
							bG.Size = _uo(48, 48)
							bG.Position = _un(0.02, 0, 0.85, 0)
							bG.BackgroundTransparency = 1
							bG.Image = bE
							bG.Parent = sg
							sg.Parent = bF
							aH = sg
						end
					end
				end,
			})
		end
		do
			local bz = bx:AddGroupbox("Filter", "eye")
			local function bA()
				bi()
				if not ah.ESPEnabled then
					return
				end
				local wl = {}
				for bB in _ts(ah.ESPWhitelist or ""):gmatch("[^,]+") do
					local bC = bB:match("^%s*(.-)%s*$"):lower()
					if bC ~= "" then
						wl[bC] = _T
					end
				end
				local bB, bC = nil, math.huge
				local bD = aN()
				if ah.ESPNearestOnly and bD then
					for _, bE in _ip(j:GetPlayers()) do
						if bE ~= I and bE.Character then
							local pr = aN(bE.Character)
							if pr then
								local d = (bD.Position - pr.Position).Magnitude
								if d < bC then
									bC = d
									bB = bE
								end
							end
						end
					end
				end
				for _, bE in _ip(j:GetPlayers()) do
					local bF = bE.Character ~= nil
					if bF and bE == I and not ah.ShowLocalESP then
						bF = _F
					end
					if bF and wl[bE.Name:lower()] then
						bF = _F
					end
					if bF and ah.ESPTargetOnly and bE.Name ~= ah.ESPTargetPlayer then
						bF = _F
					end
					if bF and ah.ESPNearestOnly and bE ~= bB then
						bF = _F
					end
					if bF then
						local hl = _iw("Highlight")
						hl.Name = "_KH_PlayerESP"
						hl.FillColor = ah.PlayerESPColor or _cr(0, 210, 255)
						hl.FillTransparency = 0.65
						hl.Adornee = bE.Character
						hl.Parent = bE.Character
						ak[bE] = hl
					end
				end
			end
			bz:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(v)
					ah.ESPEnabled = v
					bA()
				end,
			})
			bz:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(bB)
					ah.PlayerESPColor = bB
					if type(getgenv) == "function" then
						_pc(function()
							getgenv()._ZH_PlayerESPColor = bB
						end)
					end
					bA()
				end,
			})
			bz:AddToggle("ShowLocalESP", {
				Text = "Local Player ESP",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(v)
					ah.ShowLocalESP = v
					bA()
				end,
			})
			bz:AddDropdown("ESPTarget", {
				Text = "ESP Target",
				Values = a1(),
				Default = "-- None --",
				Callback = function(v)
					ah.ESPTargetPlayer = v
					bA()
				end,
			})
			bz:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(v)
					ah.ESPTargetOnly = v
					bA()
				end,
			})
			bz:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(v)
					ah.ESPNearestOnly = v
					bA()
				end,
			})
			bz:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Description = "Comma separated usernames to leave off",
				Default = "",
				Placeholder = "user1, user2",
				Callback = function(v)
					ah.ESPWhitelist = v
					bA()
				end,
			})
			bz:AddToggle("ESPGlow", {
				Text = "Box Glow",
				Description = "Uses box glow asset " .. ab,
				Default = _F,
				Callback = function(v)
					ah.ESPGlow = v
				end,
			})
			bz:AddToggle("ESPHealthBar", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					ah.ESPHealthBar = v
				end,
			})
			bz:AddToggle("ESPArmorBar", {
				Text = "Armor Bar",
				Default = _F,
				Callback = function(v)
					ah.ESPArmorBar = v
				end,
			})
		end
		do
			local bz = bx:AddGroupbox("Avatar Changer", "user")
			bz:AddInput("AvatarInput", {
				Text = "Avatar Changer",
				Description = "Change your avatar to someone else using username / id",
				Default = "",
				Placeholder = "UserId or Username",
				Callback = function(v)
					ah.AvatarInput = v
				end,
			})
			bz:AddButton({
				Text = "Force Avatar Change",
				Description = "Puts that player's avatar on you",
				Func = function()
					if #_ts(ah.AvatarInput) == 0 then
						J:Notify({
							Title = "Avatar Changer",
							Description = "Please enter a UserId or Username.",
							Type = "Error",
							Time = 3,
						})
						return
					end
					aI("AvatarChanger", function()
						local bA = _tn(ah.AvatarInput)
						if not bA then
							bA = j:GetUserIdFromNameAsync(ah.AvatarInput)
						end
						if not bA then
							J:Notify({
								Title = "Avatar Changer",
								Description = "Could not resolve UserId from input: " .. _ts(ah.AvatarInput),
								Type = "Error",
								Time = 3,
							})
							return
						end
						local bB = j:GetHumanoidDescriptionFromUserId(bA)
						local bC = aM()
						if bC and bB then
							bC:ApplyDescription(bB)
							J:Notify({
								Title = "Avatar Changer",
								Description = "Avatar successfully copied!",
								Type = "Success",
								Time = 3,
							})
						end
					end)
				end,
			})
			bz:AddButton({
				Text = "Headless Korblox",
				Description = "Gives you the Headless and Korblox look",
				Func = function()
					a3("Headless Korblox", af["Headless Korblox"])
				end,
			})
			bz:AddToggle("EmotesSearchBar", {
				Text = "Emotes Search Bar",
				Description = "Adds a search bar to the emote menu",
				Default = _F,
				Callback = function(v)
					ah.EmotesSearchBar = v
					J:Notify({ Title = "Emotes Search Bar", Description = v and "Enabled" or "Disabled", Time = 2 })
				end,
			})
			bz:AddToggle("EmotesExtraSlots", {
				Text = "Emotes Extra Slots",
				Description = "Gives you extra emote slots",
				Default = _F,
				Callback = function(v)
					ah.EmotesExtraSlots = v
					J:Notify({ Title = "Emotes Extra Slots", Description = v and "Enabled" or "Disabled", Time = 2 })
				end,
			})
		end
		do
			local bz = by:AddGroupbox("Options", "sliders-horizontal")
			bz:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(v)
					ah.AntiKick = v
					if v then
						a4()
					end
				end,
			})
			bz:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(bA)
					ah.AntiAFK = bA
					aJ("AntiAFK")
					if bA and I and I.Idled then
						ai.AntiAFK = I.Idled:Connect(function()
							aI("AntiAFK", function()
								if E and type(E.CaptureController) == "function" then
									E:CaptureController()
									E:ClickButton2(_v2(0, 0))
								end
							end)
						end)
					end
				end,
			})
			bz:AddButton({
				Text = "Trashcan / Prompts Trigger",
				Description = "Triggers nearby ProximityPrompts & ClickDetectors",
				Func = function()
					local bA = aN()
					if not bA then
						return
					end
					local bB = 0
					for _, bC in _ip(workspace:GetDescendants()) do
						if bC:IsA("ProximityPrompt") and bC.Enabled then
							if type(fireproximityprompt) == "function" then
								_pc(fireproximityprompt, bC)
								bB = bB + 1
							end
						elseif bC:IsA("ClickDetector") then
							if type(fireclickdetector) == "function" then
								_pc(fireclickdetector, bC)
								bB = bB + 1
							end
						end
					end
					J:Notify({ Title = "Prompts", Description = "Triggered " .. _ts(bB) .. " prompts", Time = 2 })
				end,
			})
			local bA = by:AddGroupbox("Server", "server")
			bA:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					ah.HopTo = v
				end,
			})
			local function bB()
				aI("ServerHop", function()
					local bC = (ah.HopTo == "Smallest") and "Asc" or "Desc"
					local bD = _sf(
						"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
						game.PlaceId,
						bC
					)
					local ok, bE = _pc(game.HttpGet, game, bD)
					if not ok or type(bE) ~= "string" then
						J:Notify({ Title = "Server Hop", Description = "No other servers", Time = 3 })
						return
					end
					local bF = B:JSONDecode(bE)
					local bG = type(bF) == "table" and bF.data or {}
					local bH = nil
					for _, bI in _ip(bG) do
						if bI.id ~= game.JobId and (bI.playing or 0) < (bI.maxPlayers or 100) then
							if ah.HopTo == "Lowest Ping" then
								if not bH or (bI.ping or 9999) < (bH.ping or 9999) then
									bH = bI
								end
							else
								bH = bI
								break
							end
						end
					end
					if bH then
						J:Notify({
							Title = "Server Hop",
							Description = _sf("Hopping to a server with %d players", bH.playing or 0),
							Time = 2,
						})
						A:TeleportToPlaceInstance(game.PlaceId, bH.id, I)
					else
						J:Notify({ Title = "Server Hop", Description = "No other server found, rejoining", Time = 2 })
						A:TeleportToPlaceInstance(game.PlaceId, game.JobId, I)
					end
				end)
			end
			bA:AddButton({
				Text = "Server hop",
				Description = "Hop To picks where Server Hop lands: smallest, fullest or lowest ping.",
				Func = function()
					J:Notify({ Title = "Server", Description = "Hopping servers", Time = 2 })
					bB()
				end,
			})
			bA:AddToggle("HopTimer", {
				Text = "Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(bC)
					ah.HopTimer = bC
					if bC then
						a2("HopTimer", 1.0, function()
							if not ah.HopTimer then
								return
							end
						end)
					else
						aJ("HopTimer")
						J:Notify({ Title = "Hop Timer", Description = "Timer is off", Time = 2 })
					end
				end,
			})
			bA:AddSlider("HopTimerMinutes", {
				Text = "Hop Timer (Minutes)",
				Description = "How long before it hops",
				Default = 10,
				Min = 1,
				Max = 60,
				Decimals = 0,
				Callback = function(v)
					ah.HopTimerMinutes = _tn(v) or 10
				end,
			})
			bA:AddButton({
				Text = "Copy Server Link",
				Func = function()
					local bC =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						local ok = _pc(setclipboard, bC)
						J:Notify({ Title = "Server", Description = ok and "Server link copied" or "Couldn't copy it", Time = 2 })
					else
						J:Notify({ Title = "Server", Description = "Couldn't copy it", Time = 2 })
					end
				end,
			})
			bA:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Func = function()
					local bC = aN()
					if bC and type(writefile) == "function" then
						local p = bC.Position
						_pc(
							writefile,
							"KatalystHub/rejoin_spot.json",
							B:JSONEncode({ x = p.X, y = p.Y, z = p.Z, placeId = game.PlaceId })
						)
					end
					local bD = (type(queueonteleport) == "function" and queueonteleport)
						or (type(queue_on_teleport) == "function" and queue_on_teleport)
					if bD and bC then
						local p = bC.Position
						_pc(
							bD,
							_sf(
								[[task.spawn(function() local lp = game:GetService("Players").LocalPlayer local c = lp.Character or lp.CharacterAdded:Wait() local hrp = c:WaitForChild("HumanoidRootPart", 10) if hrp then hrp.CFrame = CFrame.new(%f, %f, %f) end end)]],
								p.X,
								p.Y,
								p.Z
							)
						)
					end
					J:Notify({ Title = "Server", Description = "Rejoining this server", Time = 2 })
					aI("RejoinSameSpot", A.TeleportToPlaceInstance, A, game.PlaceId, game.JobId, I)
				end,
			})
			bA:AddButton({
				Text = "Copy Job ID",
				Func = function()
					if type(setclipboard) == "function" then
						local ok = _pc(setclipboard, game.JobId)
						J:Notify({ Title = "Server", Description = ok and "Job ID copied" or "Couldn't copy it", Time = 2 })
					else
						J:Notify({ Title = "Server", Description = "Couldn't copy it", Time = 2 })
					end
				end,
			})
		end
		local bz =
			{ Dashes = bo, Techs = bq, Combat = br, Movement = bt, World = bu, Animations = bv, ESP = bx, Options = by }
		local S = { Unloaded = _F, Connections = ai, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = ah }
		local bA = {
			safeCall = aI,
			clearConn = aJ,
			safeDestroy = aK,
			getCharacter = aL,
			getHumanoid = aM,
			getRoot = aN,
			getAnimator = aO,
			getCommunicate = aP,
			fireCommunicate = aQ,
			safeSendKey = aR,
			sendChatMessage = aS,
			computePostDashWait = aT,
			findToolByName = aU,
			playAnimation = aV,
			stopAllAnimations = aW,
			getValidTargets = aX,
			findNearestTarget = aY,
			findWeakestDummy = aZ,
			findMouseOrNearestTarget = a0,
			getOtherPlayerNames = a1,
			startWorkerLoop = a2,
			ensureAntiKickHook = a4,
			ensureThrownParticleHook = a5,
			performDashQW = ba,
			performSideDashQA = bc,
			performM1 = bd,
			modelHasBlockingAnim = be,
			hookCharacterAnimations = bf,
			applyShader = bh,
			clearPlayerESP = bi,
			clearBlockAndArrowVisuals = bj,
			restoreAllState = bl,
		}
		local function bB(bC, bD)
			if ah[bC] ~= nil then
				return ah[bC]
			end
			local bE = J and J.Flags or {}
			if bE[bC] ~= nil then
				return bE[bC]
			end
			local bF = J and J.Options and J.Options[bC]
			if type(bF) == "table" and bF.Value ~= nil then
				return bF.Value
			end
			return bD
		end
		local bC = {
			CLEAN_SLUG = K,
			Library = J,
			Window = bm,
			Tabs = bz,
			S = S,
			State = ah,
			Conns = ai,
			ESPObjects = ak,
			Helpers = bA,
			safeCall = aI,
			clearConn = aJ,
			getFlag = bB,
			DOWNSLAM_ANIMS = U,
			COMBAT_ATTACK_ANIMS = V,
			COUNTER_ANIMS = W,
			UPPER_GRASP_ANIMS = X,
			YOYO_ANIMS = Y,
			SLIDE_M1_ANIMS = Z,
			TELEPORTS = ac,
			MOVESET_SCRIPTS = af,
			SHADER_SKYBOXES = ag,
			Players = j,
			RunService = l,
			Lighting = o,
			UserInputService = q,
			TweenService = u,
			TeleportService = A,
			HttpService = B,
			ReplicatedStorage = C,
			TextChatService = D,
			VirtualUser = E,
			VirtualInputManager = F,
			LocalPlayer = I,
		}
		do
			local bD = (function()
				return function(bE)
					local bF = bE.Library
					local bG = bE.Window
					local bH = bE.Tabs or {}
					local S = bE.S
					local bI = bE.State
					local bJ = bE.Conns
					local bK = bE.ESPObjects
					local bL = bE.Helpers or {}
					local bM = bE.Exec or {}
					local bN = bE.safeCall
					local bO = bE.clearConn
					local bP = bE.getFlag
					local bQ = bE.DOWNSLAM_ANIMS or {}
					local bR = bE.COMBAT_ATTACK_ANIMS or {}
					local bS = bE.COUNTER_ANIMS or {}
					local bT = bE.UPPER_GRASP_ANIMS or {}
					local bU = bE.YOYO_ANIMS or {}
					local bV = bE.SLIDE_M1_ANIMS or {}
					local bW = bE.TELEPORTS or {}
					local bX = bE.MOVESET_SCRIPTS or {}
					local bY = bE.SHADER_SKYBOXES or {}
					local bZ = bE.Players
					local b0 = bE.RunService
					local b1 = bE.Lighting
					local b2 = bE.UserInputService
					local b3 = bE.TweenService
					local b4 = bE.TeleportService
					local b5 = bE.HttpService
					local b6 = bE.ReplicatedStorage
					local b7 = bE.TextChatService
					local b8 = bE.VirtualUser
					local b9 = bE.VirtualInputManager
					local b_ = bE.LocalPlayer
					local ca = bE.HooksExt or {}
					local ce = bE.Remotes or {}
					local cg = bE.UIExt or {}
					bE.HooksExt = ca
					bE.Hooks = bE.Hooks or ca
					bE.Remotes = ce
					bE.UIExt = cg
					bE.Helpers = bL
					local function ci()
						local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(gg) == "function" then
							local ok, cj = _pc(gg)
							if ok and type(cj) == "table" then
								return cj
							end
						end
						return bE.genv
					end
					local cj = ci()
					local function ck(cm)
						if type(bM) == "table" and _rg(bM, cm) ~= nil then
							return _rg(bM, cm)
						end
						if type(cj) == "table" then
							local gv = _rg(cj, cm)
							if gv ~= nil then
								return gv
							end
						end
						if type(_G) == "table" then
							local g = _rg(_G, cm)
							if g ~= nil then
								return g
							end
						end
						return nil
					end
					local cm = ck("hookmetamethod")
					local cn = ck("hookfunction")
					local co = ck("getgc")
					local cp = ck("filtergc")
					local cq = ck("getconnections")
					local cr = ck("newcclosure") or function(fn)
						return fn
					end
					local cs = ck("checkcaller") or function()
						return _F
					end
					local ct = ck("islclosure") or function()
						return _T
					end
					local cu = ck("getnamecallmethod")
					local cv = ck("getrenv")
					local cx = ck("getsenv")
					local cy = ck("cloneref") or ck("clonereference") or function(cz)
						return cz
					end
					local cz = ck("getrawmetatable")
					local cA = ck("setreadonly")
					local cB = ck("getnilinstances")
					local cC = ck("fireproximityprompt")
					local cD = ck("firetouchinterest")
					local cE = ck("fireclickdetector")
					local cF = ck("firesignal")
					local cG = ck("getthreadidentity") or ck("getidentity")
					local cH = ck("setthreadidentity") or ck("set_thread_identity") or ck("setthreadcontext")
					local cI = ck("getcallingscript")
					local cJ = ck("request") or ck("http_request")
					local cK = ck("queue_on_teleport") or ck("queueonteleport")
					local cL = ck("isfile")
					local cM = ck("readfile")
					local cN = ck("writefile")
					local cO = ck("delfile")
					local cP = ck("makefolder")
					local cQ = ck("listfiles")
					local cR = ck("getcustomasset")
					local cS = ck("gethui")
					local cT = ck("setclipboard")
					local cU = ck("setfpscap")
					local cV = (debug and type(debug.getconstants) == "function" and debug.getconstants)
						or ck("getconstants")
					local cW = (debug and type(debug.getinfo) == "function" and debug.getinfo) or ck("getinfo")
					local function cX(cY)
						if _tf(cY) ~= "Instance" then
							return cY
						end
						local ok, cZ = _pc(cy, cY)
						if ok and _tf(cZ) == "Instance" then
							return cZ
						end
						return cY
					end
					local function cY(cZ)
						if not game or type(game.GetService) ~= "function" then
							return nil
						end
						local ok, c0 = _pc(game.GetService, game, cZ)
						if ok and c0 ~= nil then
							return cX(c0)
						end
						return nil
					end
					local cZ = cY("CoreGui")
					local c0 = cY("GuiService")
					local c1 = cY("Stats")
					local c2 = cY("MarketplaceService")
					local c3 = cY("StarterGui")
					local c4 = cY("Debris")
					local function c5()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local function c6(c7, c8, c9, c_)
						if bF and type(bF.Notify) == "function" then
							_pc(
								bF.Notify,
								bF,
								{ Title = _ts(c7 or "Katalyst"), Description = _ts(c8 or ""), Time = _tn(c9) or 3, Type = c_ }
							)
						end
					end
					local function c7(c8, fn, ...)
						if type(fn) ~= "function" then
							return _F, "not_function"
						end
						local ok, c9 = _pc(fn, ...)
						if not ok then
							local c_ = _ts(c9)
							if not _sfi(c_, "zero script stopped", 1, _T) then
								if type(bN) == "function" then
									warn("[KatalystHub:TSB:" .. _ts(c8) .. "] " .. c_)
								end
							end
						end
						return ok, c9
					end
					S.Hooks = S.Hooks or {}
					local c8 = S.Hooks
					c8.Originals = c8.Originals or {}
					c8.Installed = c8.Installed or {}
					c8.DisabledConnections = c8.DisabledConnections or {}
					c8.BypassLogs = c8.BypassLogs or {}
					c8.RemoteTraffic = c8.RemoteTraffic or {}
					c8.BanRemotes = c8.BanRemotes or {}
					c8.ResetListeners = c8.ResetListeners or {}
					c8.ModuleConns = c8.ModuleConns or {}
					c8.AnimatorConns = c8.AnimatorConns or {}
					c8.ToolConns = c8.ToolConns or {}
					c8.DodgeVelocityConns = c8.DodgeVelocityConns or {}
					c8.OnlyTorsoConns = c8.OnlyTorsoConns or {}
					c8.DashClipConns = c8.DashClipConns or {}
					c8.DashClipHumanoids = c8.DashClipHumanoids or {}
					c8.OrigCollisionMap = c8.OrigCollisionMap or {}
					c8.OrigInvisibleMap = c8.OrigInvisibleMap or {}
					c8.PatchedGCTables = c8.PatchedGCTables or {}
					c8.CreatedTools = c8.CreatedTools or {}
					c8.CreatedGuis = c8.CreatedGuis or {}
					c8.AnimCache = c8.AnimCache or {}
					c8.CurrentTool = c8.CurrentTool or nil
					c8.ActiveWorkerCount = c8.ActiveWorkerCount or 0
					c8.LastDashAt = c8.LastDashAt or 0
					c8.LastMobileClickAt = c8.LastMobileClickAt or 0
					c8.LastResetRemoteAt = c8.LastResetRemoteAt or 0
					c8.NoEndLagUntil = c8.NoEndLagUntil or 0
					c8.NoEndLagArmed = c8.NoEndLagArmed or _F
					c8.MouseDashUntil = c8.MouseDashUntil or 0
					c8.LastDodgeVelocityAt = c8.LastDodgeVelocityAt or 0
					c8.LastM1AfterBlockAt = c8.LastM1AfterBlockAt or 0
					c8.LastGCScanAt = c8.LastGCScanAt or 0
					c8.LastLiveWatchAt = c8.LastLiveWatchAt or 0
					c8.DashClipAcc = c8.DashClipAcc or 0
					c8.HopTimerStartedAt = c8.HopTimerStartedAt or 0
					c8.HopTimerTriggered = c8.HopTimerTriggered or _F
					c8.OrigAutoRotate = c8.OrigAutoRotate
					c8.LastBanWatchStarted = c8.LastBanWatchStarted or _F
					c8.PendingNotifyStatus = c8.PendingNotifyStatus or {}
					c8.M1ResetOpen = c8.M1ResetOpen or _F
					c8.M1ResetCooldown = c8.M1ResetCooldown or _F
					c8.LastEmoteDashAt = c8.LastEmoteDashAt or 0
					c8.SupaRng = c8.SupaRng or nil
					local function c9(c_, da)
						if not da then
							return nil
						end
						local db = c8.ModuleConns[c_]
						if db then
							_pc(function()
								db:Disconnect()
							end)
						end
						c8.ModuleConns[c_] = da
						return da
					end
					local function c_(da)
						local db = c8.ModuleConns[da]
						if db then
							_pc(function()
								db:Disconnect()
							end)
							c8.ModuleConns[da] = nil
						end
					end
					local function da(db)
						if not db then
							return
						end
						if
							_tf(db) == "RBXScriptConnection" or (
								type(db) == "table" and type(db.Disconnect) == "function"
							)
						then
							_pc(function()
								db:Disconnect()
							end)
						end
					end
					local function db(dc)
						_tin(c8.BypassLogs, _sf("[%.2f] %s", c5(), _ts(dc)))
						if #c8.BypassLogs > 250 then
							_trm(c8.BypassLogs, 1)
						end
					end
					local function dc(dd)
						if not bF or type(dd) ~= "string" then
							return _F
						end
						if type(bF.Options) == "table" and bF.Options[dd] ~= nil then
							return _F
						end
						if type(bF.Toggles) == "table" and bF.Toggles[dd] ~= nil then
							return _F
						end
						return _T
					end
					local function dd(de, fn)
						if not bF or type(fn) ~= "function" then
							return _F
						end
						local df = (type(bF.Toggles) == "table" and bF.Toggles[de])
							or (type(bF.Options) == "table" and bF.Options[de])
						if type(df) ~= "table" then
							return _F
						end
						if type(df.OnChanged) == "function" then
							_pc(df.OnChanged, df, fn)
							return _T
						end
						if type(df.Callback) == "function" then
							local dg = df.Callback
							df.Callback = function(dh, ...)
								local di = dg(dh, ...)
								bN("HookFlag:" .. _ts(de), fn, dh)
								return di
							end
							return _T
						end
						return _F
					end
					ca.resolveExec = ck
					ca.clonerefSafe = cX
					ca.getServiceSafe = cY
					ca.nowTime = c5
					ca.notifySafe = c6
					ca.safeCallSilentStop = c7
					ca.trackModConn = c9
					ca.clearModConn = c_
					ca.safeDisconnect = da
					ca.logBypass = db
					ca.canAddFlag = dc
					ca.hookFlagChange = dd
					do
						function ca.createModuleLoader(de)
							local df = {}
							local dg = {}
							local dh = {}
							local di = {}
							local dj = {}
							local function dk(dl)
								local dm = df[dl]
								if dm ~= nil then
									if dm == dg or dm == dh then
										return nil
									end
									return dm
								end
								local dn = di[dl]
								if not dn then
									if type(de) == "function" then
										return de(dl)
									end
									local dq = type(dl) == "string" and ('"' .. dl .. '"') or _ts(dl)
									error("Tried to require " .. dq .. ", but no such module has been registered")
								end
								df[dl] = dg
								local dq = dn(dk, df, dj, di)
								if dq ~= nil then
									df[dl] = dq
								else
									df[dl] = dh
								end
								return dq
							end
							return dk, df, dj, di
						end
						function ca.createAsyncRequireBridge(de, df)
							local dg = 8
							if type(cG) == "function" then
								local dh, di = _pc(cG)
								if dh and type(di) == "number" then
									dg = di
								end
							end
							local dh = type(de) == "function" and de or require
							return {
								require = function(...)
									local di = table.pack(...)
									local dj = {}
									local dk = _F
									local dl = nil
									_tks(function()
										if type(cH) == "function" then
											_pc(cH, dg)
										end
										local dm = table.pack(_pc(dh, table.unpack(di, 1, di.n)))
										if dm[1] then
											for i = 2, dm.n do
												dj[i - 1] = dm[i]
											end
											dj.n = dm.n - 1
										else
											dl = dm[2]
										end
										dk = _T
									end)
									local t0 = c5()
									while not dk and (c5() - t0) < 15 do
										_tkw()
									end
									if dl ~= nil then
										return nil, dl
									end
									return table.unpack(dj, 1, dj.n or #dj)
								end,
								callback = function(...)
									if type(df) == "function" then
										local di = table.pack(...)
										_tks(function()
											if type(cH) == "function" then
												_pc(cH, dg)
											end
											_pc(df, table.unpack(di, 1, di.n))
										end)
									end
								end,
							}
						end
					end
					do
						local de = {
							KJ = "rbxassetid://17140853847",
							Tech = "rbxassetid://113596928331434",
							Default = "rbxassetid://12252402662",
						}
						function ca.getCharacter(df)
							local dg = df or b_
							if not dg then
								return nil
							end
							return dg.Character
						end
						function ca.getHumanoid(df)
							local c = df or ca.getCharacter()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function ca.getRoot(df)
							local c = df or ca.getCharacter()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Torso")
								or c:FindFirstChild("UpperTorso")
								or c.PrimaryPart
						end
						function ca.getCharHumRoot(df)
							local dg = ca.getCharacter(df)
							if not dg then
								return nil, nil, nil
							end
							local dh = dg:FindFirstChildOfClass("Humanoid")
							local di = dg:FindFirstChild("HumanoidRootPart")
							if dh and di then
								return dg, dh, di
							end
							return nil, nil, nil
						end
						function ca.getCharAlive(df)
							local dg, dh, di = ca.getCharHumRoot(df)
							if not dg or not dh or not di then
								return nil, nil, nil
							end
							if dh.Health <= 0 then
								return nil, nil, nil
							end
							if dg:GetAttribute("Ragdoll") == _T or dg:FindFirstChild("Ragdoll") then
								return nil, nil, nil
							end
							return dg, dh, di
						end
						function ca.getAnimator(df)
							local dg = ca.getHumanoid(df)
							if not dg then
								return nil
							end
							return dg:FindFirstChildOfClass("Animator")
						end
						function ca.getCurrentTool()
							return c8.CurrentTool
						end
						function ca.detachToolTracker()
							da(c8.ToolConns.ToolAdded)
							da(c8.ToolConns.ToolRemoved)
							c8.ToolConns.ToolAdded = nil
							c8.ToolConns.ToolRemoved = nil
						end
						function ca.attachToolTracker(df)
							ca.detachToolTracker()
							c8.CurrentTool = nil
							if not df or _tf(df) ~= "Instance" then
								return
							end
							for _, dg in _ip(df:GetChildren()) do
								if dg:IsA("Tool") then
									c8.CurrentTool = dg.Name
									break
								end
							end
							c8.ToolConns.ToolAdded = df.ChildAdded:Connect(function(dg)
								if S.Unloaded then
									return
								end
								if _tf(dg) == "Instance" and dg:IsA("Tool") then
									c8.CurrentTool = dg.Name
								end
							end)
							c8.ToolConns.ToolRemoved = df.ChildRemoved:Connect(function(dg)
								if S.Unloaded then
									return
								end
								if _tf(dg) == "Instance" and dg:IsA("Tool") then
									if c8.CurrentTool == dg.Name then
										c8.CurrentTool = nil
									end
									for _, dh in _ip(df:GetChildren()) do
										if dh:IsA("Tool") then
											c8.CurrentTool = dh.Name
											break
										end
									end
								end
							end)
						end
						function ca.findToolByName(df, dg)
							if type(df) ~= "string" or df == "" then
								return nil
							end
							local dh = _slw(df)
							local function di(dj)
								if not dj then
									return nil
								end
								local dk = dj:FindFirstChild(df)
								if dk and dk:IsA("Tool") then
									return dk
								end
								for _, dl in _ip(dj:GetChildren()) do
									if dl:IsA("Tool") then
										if dg then
											if _ssb(_slw(dl.Name), 1, #dh) == dh then
												return dl
											end
										elseif _slw(dl.Name) == dh then
											return dl
										end
									end
								end
								return nil
							end
							local dj = ca.getCharacter()
							local dk = di(dj)
							if dk then
								return dk
							end
							local bp = b_ and b_:FindFirstChild("Backpack")
							return di(bp)
						end
						function ca.createClientTool(df, dg, dh, di)
							if not b_ then
								return nil
							end
							local bp = b_:FindFirstChild("Backpack")
							if not bp then
								return nil
							end
							for _, dj in _ip(bp:GetChildren()) do
								if dj.Name == df then
									_pc(dj.Destroy, dj)
								end
							end
							local dj = ca.getCharacter()
							if dj then
								for _, dk in _ip(dj:GetChildren()) do
									if dk.Name == df and dk:IsA("Tool") then
										_pc(dk.Destroy, dk)
									end
								end
							end
							local dk = _iw("Tool")
							dk.Name = _ts(df or "ZeroTool")
							dk.ToolTip = _ts(dg or "")
							dk.RequiresHandle = _F
							dk.CanBeDropped = _F
							if type(dh) == "string" and dh ~= "" then
								dk.TextureId = dh
							end
							if type(di) == "function" then
								dk.Activated:Connect(function()
									if S.Unloaded then
										return
									end
									bN("ClientTool:" .. dk.Name, di, dk)
								end)
							end
							dk.Parent = bp
							_tin(c8.CreatedTools, dk)
							return dk
						end
						function ca.getCharacterIconAsset(df)
							if type(df) == "string" and de[df] then
								return de[df]
							end
							if b_ then
								local pg = b_:FindFirstChild("PlayerGui")
								if pg then
									local ok, dg = _pc(function()
										local dh = pg:FindFirstChild("TopbarPlus")
										local di = dh and dh:FindFirstChild("TopbarContainer")
										local dj = di and di:FindFirstChild("UnnamedIcon")
										local dk = dj and dj:FindFirstChild("DropdownContainer")
										local dl = dk and dk:FindFirstChild("DropdownFrame")
										local dm = dl and dl:FindFirstChild(_ts(df))
										local dn = dm and dm:FindFirstChild("IconImage", _T)
										if dn and dn:IsA("ImageLabel") then
											return dn.Image
										end
										return nil
									end)
									if ok and type(dg) == "string" and dg ~= "" then
										return dg
									end
								end
							end
							return de.Default
						end
						function ca.getPlayingTracksSafe(df)
							if not df or _tf(df) ~= "Instance" then
								return {}
							end
							local ok, dg = _pc(df.GetPlayingAnimationTracks, df)
							if ok and type(dg) == "table" then
								return dg
							end
							return {}
						end
						function ca.extractAnimNumericId(df)
							if type(df) ~= "string" then
								df = _ts(df or "")
							end
							return _smt(df, "%d+") or ""
						end
						function ca.modelHasPlayingAnim(df, dg)
							local dh = ca.getAnimator(df)
							if not dh or type(dg) ~= "table" then
								return _F, nil
							end
							for _, tr in _ip(ca.getPlayingTracksSafe(dh)) do
								local di = tr and tr.Animation
								local dj = di and _ts(di.AnimationId) or ""
								local dk = ca.extractAnimNumericId(dj)
								if dg[dj] or (dk ~= "" and (dg[dk] or dg["rbxassetid://" .. dk])) then
									return _T, dj
								end
							end
							return _F, nil
						end
						function ca.modelHasBlockingAnim(df)
							local dg = ca.getAnimator(df)
							if not dg then
								return _F
							end
							for _, tr in _ip(ca.getPlayingTracksSafe(dg)) do
								local dh = tr and tr.Animation
								local di = dh and _ts(dh.AnimationId) or ""
								if _sfi(di, "10471478869", 1, _T) then
									return _T
								end
							end
							return _F
						end
						function ca.modelHasCounterAnim(df)
							local dg, dh = ca.modelHasPlayingAnim(df, bS)
							if dg then
								return _T, dh
							end
							local di = ca.getAnimator(df)
							if not di then
								return _F, nil
							end
							for _, tr in _ip(ca.getPlayingTracksSafe(di)) do
								local dj = tr and tr.Animation
								local dk = ca.extractAnimNumericId(dj and dj.AnimationId or "")
								if dk == "12351854556" or dk == "15311685628" then
									return _T, dk
								end
							end
							return _F, nil
						end
						function ca.playAnimation(df, dg, dh)
							local di = ca.getHumanoid()
							if not di then
								return nil
							end
							local dj = di:FindFirstChildOfClass("Animator")
							if not dj then
								dj = _iw("Animator")
								dj.Parent = di
							end
							local dk = _ts(df)
							if not _sfi(dk, "rbxassetid://", 1, _T) then
								dk = "rbxassetid://" .. dk
							end
							local dl = c8.AnimCache[dk]
							if not dl then
								dl = _iw("Animation")
								dl.AnimationId = dk
								c8.AnimCache[dk] = dl
							end
							local ok, dm = _pc(dj.LoadAnimation, dj, dl)
							if ok and dm then
								_pc(function()
									dm.Priority = dh or Enum.AnimationPriority.Action
									dm:Play()
									dm:AdjustSpeed(dg or 1.1)
								end)
								return dm
							end
							return nil
						end
						function ca.stopAllAnimations(df)
							local dg = ca.getAnimator(df)
							if not dg then
								return 0
							end
							local dh = 0
							for _, tr in _ip(ca.getPlayingTracksSafe(dg)) do
								local ok = _pc(function()
									tr:Stop()
								end)
								if ok then
									dh = dh + 1
								end
							end
							return dh
						end
						function ca.connectAnimatorAnimationPlayed(df, dg, dh)
							if not dg or _tf(dg) ~= "Instance" or type(dh) ~= "function" then
								return nil
							end
							local di = c8.AnimatorConns[df]
							if di then
								da(di)
								c8.AnimatorConns[df] = nil
							end
							local dj = dg.AnimationPlayed:Connect(function(dk)
								if S.Unloaded then
									return
								end
								c7("AnimPlayed:" .. _ts(df), dh, dk)
							end)
							c8.AnimatorConns[df] = dj
							return dj
						end
						function ca.resolveWorldPosition(df)
							if _tf(df) == "Vector3" then
								return df
							elseif _tf(df) == "CFrame" then
								return df.Position
							end
							if type(df) == "string" then
								local x, y, z = _smt(df, "^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
								if x and y and z then
									return _vn(_tn(x), _tn(y), _tn(z))
								end
							end
							if _tf(df) == "Instance" then
								if df:IsA("Player") then
									local dg = ca.getRoot(df.Character)
									return dg and dg.Position or nil
								elseif df:IsA("BasePart") then
									return df.Position
								elseif df:IsA("Attachment") then
									return df.WorldPosition
								elseif df:IsA("Model") then
									local dg, dh = _pc(df.GetPivot, df)
									if dg and dh then
										return dh.Position
									end
									local di = df:FindFirstChildWhichIsA("BasePart", _T)
									if di then
										return di.Position
									end
								else
									local dg = df:FindFirstChildWhichIsA("BasePart", _T)
									if dg then
										return dg.Position
									end
								end
							end
							return nil
						end
						function ca.toObjectSpacePos(df, dg)
							if not df or _tf(df) ~= "Instance" then
								return nil
							end
							local dh = ca.resolveWorldPosition(df)
							if not dh then
								return nil
							end
							if dg and _tf(dg) == "Instance" and dg:IsA("BasePart") then
								return dg.CFrame:PointToObjectSpace(dh)
							end
							return dh
						end
						function ca.teleportTo(df, dg)
							local dh = ca.getRoot()
							local di = ca.resolveWorldPosition(df)
							if not dh or not di then
								return _F
							end
							local dj = _tf(dg) == "Vector3" and dg or _vn(0, 3, 0)
							dh.CFrame = _cf(di + dj) * dh.CFrame.Rotation
							dh.AssemblyLinearVelocity = _V3.zero
							return _T
						end
						function ca.freezeModelParts(df)
							if not df or _tf(df) ~= "Instance" then
								return 0
							end
							local dg = 0
							if df:IsA("BasePart") then
								df.Anchored = _T
								df.CanCollide = _F
								dg = dg + 1
							end
							for _, dh in _ip(df:GetDescendants()) do
								if
									dh:IsA("BodyMover")
									or dh:IsA("Constraint")
									or dh:IsA("LinearVelocity")
									or dh:IsA("AlignPosition")
									or dh:IsA("AlignOrientation")
								then
									_pc(dh.Destroy, dh)
								elseif dh:IsA("BasePart") then
									dh.Anchored = _T
									dh.CanCollide = _F
									dg = dg + 1
								end
							end
							return dg
						end
						function ca.getValidTargets()
							local df = {}
							local dg = {}
							local dh = ca.getCharacter()
							local di = workspace and workspace:FindFirstChild("Live")
							if di then
								for _, m in _ip(di:GetChildren()) do
									if m:IsA("Model") and m ~= dh and not dg[m] then
										local h = ca.getHumanoid(m)
										local r = ca.getRoot(m)
										if h and h.Health > 0 and r then
											dg[m] = _T
											_tin(df, m)
										end
									end
								end
							end
							if bZ then
								for _, dj in _ip(bZ:GetPlayers()) do
									if dj ~= b_ and dj.Character and not dg[dj.Character] then
										local h = ca.getHumanoid(dj.Character)
										local r = ca.getRoot(dj.Character)
										if h and h.Health > 0 and r then
											dg[dj.Character] = _T
											_tin(df, dj.Character)
										end
									end
								end
							end
							return df
						end
						function ca.findNearestLiveTarget(df, dg)
							local dh = df or ca.getCharacter()
							if not dh or _tf(dh) ~= "Instance" then
								return nil, math.huge
							end
							local di = dh:FindFirstChild("HumanoidRootPart")
							if not di then
								return nil, math.huge
							end
							local dj = workspace and workspace:FindFirstChild("Live")
							if not dj then
								return nil, math.huge
							end
							local dk = _tn(dg) or math.huge
							local dl = nil
							for _, dm in _ip(dj:GetChildren()) do
								if dm:IsA("Model") and dm ~= dh then
									local dn = dm:FindFirstChild("HumanoidRootPart")
									local dq = dm:FindFirstChildOfClass("Humanoid")
									if dn and (not dq or dq.Health > 0) then
										local d = (di.Position - dn.Position).Magnitude
										if d < dk then
											dk = d
											dl = dm
										end
									end
								end
							end
							return dl, dk
						end
						function ca.findNearestTarget(df)
							local dg = ca.getCharacter()
							local dh = ca.getRoot(dg)
							if not dh then
								return nil, math.huge
							end
							local di = _tn(df) or math.huge
							local dj = nil
							for _, m in _ip(ca.getValidTargets()) do
								local r = ca.getRoot(m)
								if r then
									local d = (dh.Position - r.Position).Magnitude
									if d < di then
										di = d
										dj = m
									end
								end
							end
							return dj, di
						end
						function ca.findWeakestDummy()
							local df = workspace and workspace:FindFirstChild("Live")
							if df then
								return df:FindFirstChild("Weakest Dummy")
							end
							return nil
						end
						function ca.findMouseOrNearestTarget(df)
							local dg = workspace and workspace.CurrentCamera
							local dh = _v2(0, 0)
							if b2 and type(b2.GetMouseLocation) == "function" then
								local ok, di = _pc(b2.GetMouseLocation, b2)
								if ok and _tf(di) == "Vector2" then
									dh = di
								end
							end
							local di = ca.getRoot()
							if not di then
								return nil
							end
							local dj = _tn(df) or 80
							local dk, dl = nil, math.huge
							for _, dm in _ip(ca.getValidTargets()) do
								local r = ca.getRoot(dm)
								if r and (di.Position - r.Position).Magnitude <= dj then
									if dg and type(dg.WorldToViewportPoint) == "function" then
										local vp, dn = dg:WorldToViewportPoint(r.Position)
										if dn then
											local dq = (_v2(vp.X, vp.Y) - dh).Magnitude
											if dq < dl then
												dl = dq
												dk = dm
											end
										end
									else
										local d = (di.Position - r.Position).Magnitude
										if d < dl then
											dl = d
											dk = dm
										end
									end
								end
							end
							return dk or ca.findNearestTarget(dj)
						end
						function ca.resolveTargetCharacter(df)
							if not df or _tf(df) ~= "Instance" then
								return nil
							end
							if df:IsA("Player") then
								return df.Character
							end
							if df:IsA("Model") then
								return df
							end
							return nil
						end
						function ca.tokenizeWhitelist(df)
							local dg = {}
							if type(df) ~= "string" then
								return dg
							end
							for dh in string.gmatch(df, "[^,%s]+") do
								local di = _slw(_smt(dh, "^%s*(.-)%s*$") or "")
								if di ~= "" then
									_tin(dg, di)
								end
							end
							return dg
						end
						function ca.normalizeSet(df)
							if type(df) ~= "table" then
								if df ~= nil then
									return { [df] = _T }
								end
								return {}
							end
							local dg = {}
							for k, v in _pr(df) do
								if type(k) == "number" then
									if v ~= nil then
										dg[v] = _T
									end
								elseif v then
									dg[k] = _T
								end
							end
							return dg
						end
						function ca.tablesEqualJSON(a, b)
							if a == b then
								return _T
							end
							if type(a) ~= "table" or type(b) ~= "table" or not b5 then
								return _F
							end
							local df, dg = _pc(b5.JSONEncode, b5, a)
							local dh, di = _pc(b5.JSONEncode, b5, b)
							return df and dh and dg == di
						end
						function ca.serializeConfigValue(df)
							if _tf(df) == "Color3" then
								return { __t = "Color3", r = df.R, g = df.G, b = df.B }
							elseif _tf(df) == "EnumItem" then
								return { __t = "Enum", v = _ts(df) }
							end
							return df
						end
						function ca.serializeColorMap(df)
							local dg = {}
							if type(df) ~= "table" then
								return dg
							end
							for k, v in _pr(df) do
								if _tf(v) == "Color3" then
									dg[k] = { v.R, v.G, v.B }
								end
							end
							return dg
						end
						function ca.createDeterministicRng(df)
							local dg = 1103515245
							local dh = 12345
							local di = 99999999
							local dj = (_tn(df) or os.time()) % 2147483648
							local dk = 1
							return function(dl, dm)
								local lo = _tn(dl) or 1
								local hi = _tn(dm) or 100
								if hi < lo then
									lo, hi = hi, lo
								end
								local dn = dg * dj + dh
								local dq = dn % di + dk
								dk = dk + 1
								dj = dq
								dh = (dn % 4859 * di) % 5781
								return lo + (dq % (hi - lo + 1))
							end
						end
						function ca.pointInRect(df, pt)
							if not df or _tf(df) ~= "Instance" or not df:IsA("GuiObject") then
								return _F
							end
							local dg = df.AbsolutePosition
							local sz = df.AbsoluteSize
							return pt.X >= dg.X and pt.X <= (dg.X + sz.X) and pt.Y >= dg.Y and pt.Y <= (dg.Y + sz.Y)
						end
						function ca.resolveChildrenOrList(df)
							if _tf(df) == "Instance" then
								return df:GetChildren()
							elseif type(df) == "table" then
								return df
							end
							return {}
						end
						bL.getCharHumRoot = ca.getCharHumRoot
						bL.getCharAlive = ca.getCharAlive
						bL.findNearestLiveTarget = ca.findNearestLiveTarget
						bL.resolveWorldPosition = ca.resolveWorldPosition
						bL.teleportTo = ca.teleportTo
						bL.modelHasCounterAnim = ca.modelHasCounterAnim
						bL.createClientTool = ca.createClientTool
						bL.tokenizeWhitelist = ca.tokenizeWhitelist
					end
					do
						local function de(df, dg, dh)
							local di = type(dh) == "table"
									and _sf(
										"Goal=%s Key=%s Dash=%s Tool=%s Mobile=%s",
										_ts(dh.Goal),
										_ts(dh.Key),
										_ts(dh.Dash),
										_ts(dh.Tool),
										_ts(dh.Mobile)
									)
								or _ts(dh)
							_tin(c8.RemoteTraffic, { t = c5(), dir = df, remote = _ts(dg), summary = di })
							if #c8.RemoteTraffic > 120 then
								_trm(c8.RemoteTraffic, 1)
							end
						end
						function ce.getCommunicate(df, dg)
							local c = df or ca.getCharacter()
							if not c or _tf(c) ~= "Instance" then
								return nil
							end
							local dh = c:FindFirstChild("Communicate")
							if not dh and type(dg) == "number" and dg > 0 then
								local di, dj = _pc(c.WaitForChild, c, "Communicate", dg)
								if di then
									dh = dj
								end
							end
							if
								dh
								and _tf(dh) == "Instance"
								and (dh:IsA("RemoteEvent") or _tf(dh.FireServer) == "function")
							then
								return dh
							end
							return nil
						end
						function ce.fireRaw(df, ...)
							if not df or _tf(df) ~= "Instance" then
								return _F
							end
							if _tf(df.FireServer) ~= "function" then
								return _F
							end
							local dg = table.pack(...)
							local ok, dh = _pc(function()
								df:FireServer(table.unpack(dg, 1, dg.n))
							end)
							if not ok then
								db("fireRaw failed (" .. _ts(df.Name) .. "): " .. _ts(dh))
								return _F
							end
							return _T
						end
						function ce.fireCommunicate(df, dg, dh)
							local di = ce.getCommunicate(dg, dh)
							if not di then
								return _F
							end
							de("OUT", di.Name, df)
							local ok, dj = _pc(di.FireServer, di, df)
							if not ok then
								db("Communicate:FireServer failed: " .. _ts(dj))
								return _F
							end
							return _T
						end
						function ce.safeSendKey(df, dg)
							if _tf(df) ~= "EnumItem" then
								return _F
							end
							local dh = (_tn(dg) or 35) / 1000
							if b9 and type(b9.SendKeyEvent) == "function" then
								local ok = _pc(function()
									b9:SendKeyEvent(_T, df, _F, game)
									if dh > 0 then
										_tkw(dh)
									end
									b9:SendKeyEvent(_F, df, _F, game)
								end)
								if ok then
									return _T
								end
							end
							local di = _rg(_G, "syn")
							if type(di) == "table" and type(di.virtual_input) == "function" then
								local ok = _pc(function()
									di.virtual_input(df, _T)
									if dh > 0 then
										_tkw(dh)
									end
									di.virtual_input(df, _F)
								end)
								if ok then
									return _T
								end
							end
							if b8 and type(b8.SetKeyDown) == "function" and type(b8.SetKeyUp) == "function" then
								local dj = _ts(df.Name or df)
								local ok = _pc(function()
									b8:SetKeyDown(dj)
									if dh > 0 then
										_tkw(dh)
									end
									b8:SetKeyUp(dj)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						function ce.dashForward(df)
							c8.LastDashAt = c5()
							if
								not ce.fireCommunicate(
									{ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" },
									df
								)
							then
								return ce.safeSendKey(Enum.KeyCode.Q, 35)
							end
							return _T
						end
						function ce.dashLeft(df)
							c8.LastDashAt = c5()
							if
								not ce.fireCommunicate(
									{ Dash = Enum.KeyCode.A, Key = Enum.KeyCode.Q, Goal = "KeyPress" },
									df
								)
							then
								ce.safeSendKey(Enum.KeyCode.A, 20)
								return ce.safeSendKey(Enum.KeyCode.Q, 35)
							end
							return _T
						end
						function ce.dashRight(df)
							c8.LastDashAt = c5()
							if
								not ce.fireCommunicate(
									{ Dash = Enum.KeyCode.D, Key = Enum.KeyCode.Q, Goal = "KeyPress" },
									df
								)
							then
								ce.safeSendKey(Enum.KeyCode.D, 20)
								return ce.safeSendKey(Enum.KeyCode.Q, 35)
							end
							return _T
						end
						function ce.dashBack(df)
							c8.LastDashAt = c5()
							if
								not ce.fireCommunicate(
									{ Dash = Enum.KeyCode.S, Key = Enum.KeyCode.Q, Goal = "KeyPress" },
									df
								)
							then
								ce.safeSendKey(Enum.KeyCode.S, 20)
								return ce.safeSendKey(Enum.KeyCode.Q, 35)
							end
							return _T
						end
						function ce.dashDir(df, dg)
							if df == Enum.KeyCode.A then
								return ce.dashLeft(dg)
							elseif df == Enum.KeyCode.D then
								return ce.dashRight(dg)
							elseif df == Enum.KeyCode.S then
								return ce.dashBack(dg)
							end
							return ce.dashForward(dg)
						end
						function ce.pressKey(df, dg)
							return ce.fireCommunicate({ Goal = "KeyPress", Key = df }, dg)
						end
						function ce.releaseKey(df, dg)
							return ce.fireCommunicate({ Goal = "KeyRelease", Key = df }, dg)
						end
						function ce.startBlock(df)
							if not ce.pressKey(Enum.KeyCode.F, df) then
								return ce.safeSendKey(Enum.KeyCode.F, 120)
							end
							return _T
						end
						function ce.releaseBlock(df)
							local dg = ce.releaseKey(Enum.KeyCode.F, df)
							if b9 and type(b9.SendKeyEvent) == "function" then
								_pc(b9.SendKeyEvent, b9, _F, Enum.KeyCode.F, _F, game)
							end
							return dg
						end
						function ce.leftClick(df, dg)
							local dh = { Goal = "LeftClick" }
							if df ~= nil then
								dh.Mobile = df
							elseif bI.sideDashMobileMode then
								dh.Mobile = _T
							end
							return ce.fireCommunicate(dh, dg)
						end
						function ce.leftClickRelease(df, dg)
							local dh = { Goal = "LeftClickRelease" }
							if df ~= nil then
								dh.Mobile = df
							elseif bI.sideDashMobileMode then
								dh.Mobile = _T
							end
							return ce.fireCommunicate(dh, dg)
						end
						function ce.performMobileM1Sequence(df, dg)
							if (c5() - c8.LastMobileClickAt) < 0.2 then
								return _F
							end
							c8.LastMobileClickAt = c5()
							local dh = ce.leftClick(_T, dg)
							if not dh then
								return _F
							end
							_tkd(_tn(df) or 0.3, function()
								if S.Unloaded then
									return
								end
								ce.leftClickRelease(_T, dg)
							end)
							return _T
						end
						function ce.performM1(df)
							if ce.leftClick(bI.sideDashMobileMode or nil) then
								_tkd((_tn(df) or 30) / 1000, function()
									if S.Unloaded then
										return
									end
									ce.leftClickRelease(bI.sideDashMobileMode or nil)
								end)
								return _T
							end
							local ok = _pc(function()
								if b8 and type(b8.CaptureController) == "function" then
									b8:CaptureController()
									b8:Button1Down(_v2(0, 0))
									_tkw((_tn(df) or 20) / 1000)
									b8:Button1Up(_v2(0, 0))
								end
							end)
							return ok
						end
						function ce.consoleMove(df, dg)
							if not df or _tf(df) ~= "Instance" then
								return _F
							end
							return ce.fireCommunicate({ Tool = df, Goal = "Console Move" }, dg)
						end
						function ce.triggerCounterMove()
							local df = _F
							local dg = { "Prey's Peril", "Split Second Counter", "Saitama Death Counter" }
							for _, dh in _ip(dg) do
								local di = ca.findToolByName(dh, _F)
								if di then
									if ce.consoleMove(di) then
										df = _T
									end
								end
							end
							if not df then
								return ce.safeSendKey(Enum.KeyCode.Two, 45)
							end
							return _T
						end
						function ce.fireReset(df)
							return ce.fireCommunicate({ Goal = "Reset" }, df)
						end
						function ce.sendChat(df)
							if type(df) ~= "string" or #df == 0 then
								return _F
							end
							if b7 then
								local dg = b7:FindFirstChild("TextChannels")
								local dh = dg and dg:FindFirstChild("RBXGeneral")
								if dh and type(dh.SendAsync) == "function" then
									local ok = _pc(dh.SendAsync, dh, df)
									if ok then
										return _T
									end
								end
							end
							if b6 then
								local dg = b6:FindFirstChild("DefaultChatSystemChatEvents")
								local dh = dg and dg:FindFirstChild("SayMessageRequest")
								if dh and (dh:IsA("RemoteEvent") or _tf(dh.FireServer) == "function") then
									local ok = _pc(dh.FireServer, dh, df, "All")
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function ce.triggerPrompt(df)
							if _tf(df) ~= "Instance" then
								return _F
							end
							local dg = df:IsA("ProximityPrompt") and df
								or df:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if dg and type(cC) == "function" then
								local ok = _pc(cC, dg)
								if ok then
									return _T
								end
							end
							local dh = df:IsA("ClickDetector") and df or df:FindFirstChildWhichIsA("ClickDetector", _T)
							if dh and type(cE) == "function" then
								local ok = _pc(cE, dh)
								if ok then
									return _T
								end
							end
							return _F
						end
						function ce.getTrafficLog()
							return c8.RemoteTraffic
						end
						bL.getCommunicate = ce.getCommunicate
						bL.fireCommunicate = function(df)
							return ce.fireCommunicate(df)
						end
						bL.performDashQW = function()
							ce.dashForward()
						end
						bL.performSideDashQA = function(df)
							if df then
								ce.dashRight()
							else
								ce.dashLeft()
							end
						end
						bL.performM1 = function()
							ce.performM1()
						end
						bL.safeSendKey = ce.safeSendKey
						bL.sendChatMessage = ce.sendChat
					end
					do
						local de = {
							"ban",
							"kick",
							"exploit",
							"anticheat",
							"anti_cheat",
							"violation",
							"integrity",
							"security",
							"flag",
							"detect",
							"report",
							"tamper",
							"logban",
							"punish",
							"accheck",
						}
						local df = {
							Stunned = _T,
							Stun = _T,
							LightStun = _T,
							HeavyStun = _T,
							Freeze = _T,
							Frozen = _T,
							Slowed = _T,
							NoAttack = _T,
							NoDash = _T,
							CombatStun = _T,
						}
						local dg = { Ragdoll = _T, RagdollTrigger = _T, Ragdolled = _T, Downed = _T }
						local dh = {
							["10ms (LAN)"] = 10,
							["40ms (Good)"] = 40,
							["60ms (Default)"] = 60,
							["100ms (High)"] = 100,
							["200ms (Very High)"] = 200,
						}
						local function di(dj)
							if _tf(dj) ~= "Instance" then
								return _F
							end
							if c8.BanRemotes[dj] then
								return _T
							end
							if
								not (
									dj:IsA("RemoteEvent")
									or dj:IsA("RemoteFunction")
									or dj:IsA("UnreliableRemoteEvent")
								)
							then
								return _F
							end
							local dk = _slw(dj.Name)
							for _, kw in _ip(de) do
								if _sfi(dk, kw, 1, _T) then
									c8.BanRemotes[dj] = _T
									return _T
								end
							end
							return _F
						end
						function ca.scanBanRemotes()
							local dj = 0
							local function dk(dl)
								if not dl then
									return
								end
								for _, dm in _ip(dl:GetDescendants()) do
									if di(dm) then
										dj = dj + 1
										if dm:IsA("RemoteEvent") and type(cq) == "function" then
											local dn, dq = _pc(cq, dm.OnClientEvent)
											if dn and type(dq) == "table" then
												for _, dr in _ip(dq) do
													if dr and type(dr.Disable) == "function" then
														_pc(dr.Disable, dr)
														_tin(c8.DisabledConnections, dr)
													end
												end
											end
										end
									end
								end
							end
							dk(b6)
							local ps = b_ and b_:FindFirstChild("PlayerScripts")
							dk(ps)
							return dj
						end
						function ca.disconnectLuaKick()
							local dj = 0
							if type(cq) ~= "function" then
								return 0
							end
							local dk = {}
							if c0 and c0.ErrorMessageChanged then
								_tin(dk, c0.ErrorMessageChanged)
							end
							if b_ and b_.OnTeleport then
								_tin(dk, b_.OnTeleport)
							end
							for _, dl in _ip(dk) do
								local dm, dn = _pc(cq, dl)
								if dm and type(dn) == "table" then
									for _, dq in _ip(dn) do
										if dq and type(dq.Disable) == "function" then
											_pc(dq.Disable, dq)
											_tin(c8.DisabledConnections, dq)
											dj = dj + 1
										end
									end
								end
							end
							dj = dj + ca.scanBanRemotes()
							db("disconnectLuaKick disabled=" .. _ts(dj))
							return dj
						end
						function ca.scanNilAnticheatModules()
							if type(cB) ~= "function" then
								return 0
							end
							local dj = 0
							local ok, dk = _pc(cB)
							if ok and type(dk) == "table" then
								for _, dl in _ip(dk) do
									if _tf(dl) == "Instance" and dl.Parent == nil and dl:IsA("ModuleScript") then
										local dm = _slw(dl.Name)
										if
											_sfi(dm, "anti", 1, _T)
											or _sfi(dm, "detect", 1, _T)
											or _sfi(dm, "kick", 1, _T)
											or _sfi(dm, "security", 1, _T)
										then
											_pc(dl.Destroy, dl)
											dj = dj + 1
										end
									end
								end
							end
							if dj > 0 then
								db("Removed nil anticheat modules: " .. _ts(dj))
							end
							return dj
						end
						function ca.registerResetListener(dj, fn)
							if type(fn) == "function" then
								c8.ResetListeners[dj] = fn
							else
								c8.ResetListeners[dj] = nil
							end
						end
						function ca.installNamecallHook()
							if c8.Installed.NamecallExt then
								return _T
							end
							if type(cu) ~= "function" then
								return _F
							end
							local function dj(dk, self, ...)
								if not S.Unloaded then
									local dl, dm = _pc(cs)
									if not (dl and dm) then
										local dn = _ts(cu() or "")
										local dq = _slw(dn)
										if bI.AntiKick and self == b_ and dq == "kick" then
											db("Blocked LocalPlayer:Kick via __namecall")
											task.defer(c6, "Anti Kick", "Blocked a kick", 2, "Info")
											return nil
										end
										if dn == "FireServer" or dn == "InvokeServer" then
											if bI.AntiKick and di(self) then
												db("Blocked suspected AC/ban remote: " .. _ts(self))
												return nil
											end
											if
												_tf(self) == "Instance"
												and self.Name == "Communicate"
												and dn == "FireServer"
											then
												local dr = _sl(1, ...)
												if type(dr) == "table" then
													if dr.Goal == "Reset" then
														c8.LastResetRemoteAt = c5()
														for _, cb in _pr(c8.ResetListeners) do
															_tks(c7, "ResetListener", cb, dr)
														end
													end
													if bI.RemoteTrafficSpy then
														_tin(
															c8.RemoteTraffic,
															{
																t = c5(),
																dir = "GAME",
																remote = "Communicate",
																summary = "Goal=" .. _ts(dr.Goal) .. " Key=" .. _ts(
																	dr.Key
																) .. " Dash=" .. _ts(dr.Dash),
															}
														)
														if #c8.RemoteTraffic > 120 then
															_trm(c8.RemoteTraffic, 1)
														end
													end
												end
											end
										end
									end
								end
								return dk(self, ...)
							end
							if type(cm) == "function" then
								local ok, dk = _pc(function()
									local dl
									dl = cm(
										game,
										"__namecall",
										cr(function(self, ...)
											return dj(dl, self, ...)
										end)
									)
									return dl
								end)
								if ok and dk then
									c8.Originals.Namecall = dk
									c8.Installed.NamecallExt = _T
									bI.NamecallHooked = _T
									bI.OrigNamecall = bI.OrigNamecall or dk
									db("Installed unified __namecall hook via hookmetamethod")
									return _T
								end
							end
							if type(cz) == "function" and type(cA) == "function" then
								local dk, mt = _pc(cz, game)
								if dk and type(mt) == "table" and type(mt.__namecall) == "function" then
									local dl = mt.__namecall
									local dm = _pc(function()
										cA(mt, _F)
										mt.__namecall = cr(function(self, ...)
											return dj(dl, self, ...)
										end)
										cA(mt, _T)
									end)
									if dm then
										c8.Originals.NamecallRaw = dl
										c8.Installed.NamecallExt = _T
										bI.NamecallHooked = _T
										bI.OrigNamecall = bI.OrigNamecall or dl
										db("Installed unified __namecall hook via getrawmetatable")
										return _T
									end
								end
							end
							return _F
						end
						function ca.installNewIndexHook()
							if c8.Installed.NewIndexExt then
								return _T
							end
							local function dj(dk, self, dl, dm)
								if not S.Unloaded and bI.AntiThrownParticles then
									local dn, dq = _pc(function()
										return dl
									end)
									if dn and dq == "Parent" and _tf(self) == "Instance" and _tf(dm) == "Instance" then
										local dr = workspace and workspace:FindFirstChild("Thrown")
										if dr and (dm == dr or dm:IsDescendantOf(dr)) then
											local ds, du = _pc(self.IsA, self, "ParticleEmitter")
											local dv, dw = _pc(self.IsA, self, "Trail")
											local dx, dy = _pc(self.IsA, self, "Beam")
											if (ds and du) or (dv and dw) or (dx and dy) then
												_pc(self.Destroy, self)
												return nil
											end
										end
									end
								end
								return dk(self, dl, dm)
							end
							if type(cm) == "function" then
								local ok, dk = _pc(function()
									local dl
									dl = cm(
										game,
										"__newindex",
										cr(function(self, dm, dn)
											return dj(dl, self, dm, dn)
										end)
									)
									return dl
								end)
								if ok and dk then
									c8.Originals.NewIndex = dk
									c8.Installed.NewIndexExt = _T
									bI.NewIndexHooked = _T
									bI.OrigNewIndex = bI.OrigNewIndex or dk
									db("Installed __newindex Thrown particle hook via hookmetamethod")
									return _T
								end
							end
							if type(cz) == "function" and type(cA) == "function" then
								local dk, mt = _pc(cz, game)
								if dk and type(mt) == "table" and type(mt.__newindex) == "function" then
									local dl = mt.__newindex
									local dm = _pc(function()
										cA(mt, _F)
										mt.__newindex = cr(function(self, dn, dq)
											return dj(dl, self, dn, dq)
										end)
										cA(mt, _T)
									end)
									if dm then
										c8.Originals.NewIndexRaw = dl
										c8.Installed.NewIndexExt = _T
										bI.NewIndexHooked = _T
										bI.OrigNewIndex = bI.OrigNewIndex or dl
										db("Installed __newindex Thrown particle hook via getrawmetatable")
										return _T
									end
								end
							end
							return _F
						end
						function ca.installKickHook()
							if c8.Installed.KickExt or type(cn) ~= "function" or not b_ then
								return c8.Installed.KickExt == _T
							end
							local ok, dj = _pc(function()
								local dk
								dk = cn(
									b_.Kick,
									cr(function(self, ...)
										if S.Unloaded then
											return dk(self, ...)
										end
										local dl, dm = _pc(cs)
										if dl and dm then
											return dk(self, ...)
										end
										if bI.AntiKick and self == b_ then
											db("Blocked direct LocalPlayer.Kick call")
											task.defer(c6, "Anti Kick", "Blocked a kick", 2, "Info")
											return nil
										end
										return dk(self, ...)
									end)
								)
								return dk
							end)
							if ok and dj then
								c8.Originals.Kick = dj
								c8.Installed.KickExt = _T
								db("Installed LocalPlayer.Kick hookfunction")
								return _T
							end
							return _F
						end
						function ca.computePostDashWait(dj)
							local p = _tn(dj) or 60
							return _mc(p / 500, 0.03, 0.45)
						end
						function ca.applyPingPreset(dj)
							bI.PingPreset = dj
							bI.pingMs = dh[dj] or 60
							bI.postDashWait = ca.computePostDashWait(bI.pingMs)
							return bI.pingMs, bI.postDashWait
						end
						function ca.applyCustomPing(dj)
							bI.pingMs = _mc(_tn(dj) or 60, 1, 1000)
							bI.postDashWait = ca.computePostDashWait(bI.pingMs)
							return bI.pingMs, bI.postDashWait
						end
						function ca.measureLivePingMs()
							local dj = nil
							if c1 then
								_pc(function()
									local dk = c1:FindFirstChild("Network")
									local dl = dk and dk:FindFirstChild("ServerStatsItem")
									local dp = dl and dl:FindFirstChild("Data Ping")
									if dp and type(dp.GetValue) == "function" then
										dj = _mf(dp:GetValue())
									end
								end)
							end
							if (not dj or dj <= 0) and b_ and type(b_.GetNetworkPing) == "function" then
								local ok, np = _pc(b_.GetNetworkPing, b_)
								if ok and type(np) == "number" then
									dj = _mf(np * 1000)
								end
							end
							return dj or _tn(bI.pingMs) or 60
						end
						function ca.clearDashCooldownAttributes(dj)
							local c = dj or ca.getCharacter()
							local dk = {
								"DashCooldown",
								"SideDashCooldown",
								"FrontDashCooldown",
								"BackDashCooldown",
								"DashCD",
							}
							if c then
								for _, dl in _ip(dk) do
									if c:GetAttribute(dl) then
										c:SetAttribute(dl, _F)
									end
								end
							end
							if b_ then
								for _, dl in _ip(dk) do
									if b_:GetAttribute(dl) then
										b_:SetAttribute(dl, _F)
									end
								end
							end
						end
						function ca.scanAndPatchGCCooldowns(dj)
							if not (bI.noDashCooldown or bI.CooldownGCHook or bI.noFatigue) then
								return 0
							end
							local dk = c5()
							if not dj and (dk - c8.LastGCScanAt) < 3.0 then
								return 0
							end
							c8.LastGCScanAt = dk
							local dl = {}
							if type(cp) == "function" then
								local dm, dn = _pc(cp, "table", { Keys = { "DashCooldown" } })
								if dm and type(dn) == "table" then
									for _, dq in _ip(dn) do
										_tin(dl, dq)
									end
								end
							end
							if #dl == 0 and type(co) == "function" then
								local dm, gc = _pc(co, _T)
								if dm and type(gc) == "table" then
									for _, dn in _ip(gc) do
										if type(dn) == "table" then
											if
												_rg(dn, "DashCooldown") ~= nil
												or _rg(dn, "SideDashCooldown") ~= nil
												or _rg(dn, "FrontDashCooldown") ~= nil
											then
												_tin(dl, dn)
											end
										end
									end
								end
							end
							local dm = 0
							local dn = { "DashCooldown", "SideDashCooldown", "FrontDashCooldown", "BackDashCooldown" }
							for _, dq in _ip(dl) do
								if type(dq) == "table" then
									local dr = c8.PatchedGCTables[dq]
									if not dr then
										dr = {}
										c8.PatchedGCTables[dq] = dr
									end
									for _, k in _ip(dn) do
										local ds = _rg(dq, k)
										if type(ds) == "number" and ds > 0 then
											if dr[k] == nil then
												dr[k] = ds
											end
											dq[k] = 0
											dm = dm + 1
										elseif ds == _T then
											if dr[k] == nil then
												dr[k] = ds
											end
											dq[k] = _F
											dm = dm + 1
										end
									end
								end
							end
							if dm > 0 then
								db("Patched GC dash cooldown fields: " .. _ts(dm))
							end
							return dm
						end
						function ca.restoreGCCooldowns()
							for dj, dk in _pr(c8.PatchedGCTables) do
								if type(dj) == "table" and type(dk) == "table" then
									for k, dl in _pr(dk) do
										_pc(function()
											dj[k] = dl
										end)
									end
								end
								c8.PatchedGCTables[dj] = nil
							end
						end
						function ca.attachNoEndLagWatcher(dj)
							c_("NoEndLagAnim")
							c_("NoEndLagInput")
							if not bI.noEndLag or not dj then
								c8.NoEndLagArmed = _F
								c8.NoEndLagUntil = 0
								return
							end
							local dk = ca.getAnimator(dj)
							if dk then
								c9(
									"NoEndLagAnim",
									dk.AnimationPlayed:Connect(function(dl)
										if S.Unloaded or not bI.noEndLag then
											return
										end
										local dm = dl and dl.Animation
										local dn = ca.extractAnimNumericId(dm and dm.AnimationId or "")
										if dn == "10480793962" or dn == "10480796021" then
											c8.NoEndLagArmed = _T
											c8.NoEndLagUntil = c5() + 0.85
											_tkd(0.85, function()
												if c5() >= c8.NoEndLagUntil then
													c8.NoEndLagArmed = _F
												end
											end)
										end
									end)
								)
							end
							if b2 then
								c9(
									"NoEndLagInput",
									b2.InputBegan:Connect(function(dl, dm)
										if S.Unloaded or dm or not bI.noEndLag then
											return
										end
										if
											dl.KeyCode == Enum.KeyCode.Q
											and c8.NoEndLagArmed
											and c5() <= c8.NoEndLagUntil
										then
											c8.NoEndLagArmed = _F
											ce.dashForward(ca.getCharacter())
										end
									end)
								)
							end
						end
						function ca.attachVelocityAndRagdollHooks(dj)
							for k, dk in _pr(c8.DodgeVelocityConns) do
								da(dk)
								c8.DodgeVelocityConns[k] = nil
							end
							if not dj or _tf(dj) ~= "Instance" then
								return
							end
							local dk = dj:FindFirstChild("HumanoidRootPart")
							if dk then
								c8.DodgeVelocityConns.HRPChildAdded = dk.ChildAdded:Connect(function(dl)
									if S.Unloaded or _tf(dl) ~= "Instance" then
										return
									end
									local dm = dl.Name
									if dm == "dodgevelocity" then
										c8.LastDodgeVelocityAt = c5()
										if
											bI.AutoDodgeVelocityBoost
											and (dl:IsA("BodyVelocity") or dl:IsA("LinearVelocity"))
										then
											local dn = _tn(bI.DodgeVelocityMult) or 1.15
											if dl:IsA("BodyVelocity") then
												dl.Velocity = dl.Velocity * dn
											elseif dl:IsA("LinearVelocity") then
												dl.VectorVelocity = dl.VectorVelocity * dn
											end
										end
										if bI.ForceJumpEnabled then
											task.defer(function()
												if dk and dk.Parent then
													local dn = dk.AssemblyLinearVelocity
													dk.AssemblyLinearVelocity =
														_vn(dn.X, _tn(bI.ForceJumpUpwardVelocity) or 52, dn.Z)
												end
											end)
										end
										return
									end
									if bI.noStun or bI.AntiRagdoll then
										local dn = _slw(dm)
										if
											(
												dl:IsA("BodyVelocity")
												or dl:IsA("BodyPosition")
												or dl:IsA("BodyGyro")
												or dl:IsA("LinearVelocity")
											)
											and not _sfi(dn, "zh_", 1, _T)
											and not _sfi(dn, "dash", 1, _T)
											and not _sfi(dn, "dodge", 1, _T)
										then
											if
												_sfi(dn, "stun", 1, _T)
												or _sfi(dn, "knock", 1, _T)
												or _sfi(dn, "ragdoll", 1, _T)
											then
												task.defer(function()
													if dl.Parent then
														_pc(dl.Destroy, dl)
													end
												end)
											end
										end
									end
								end)
							end
							c8.DodgeVelocityConns.CharDescAdded = dj.DescendantAdded:Connect(function(dl)
								if S.Unloaded or _tf(dl) ~= "Instance" then
									return
								end
								if bI.noStun and df[dl.Name] then
									task.defer(function()
										if dl.Parent then
											_pc(dl.Destroy, dl)
										end
									end)
									return
								end
								if bI.AntiRagdoll and dg[dl.Name] then
									task.defer(function()
										if dl.Parent then
											_pc(dl.Destroy, dl)
										end
									end)
									return
								end
								if bI.noFatigue and dl.Name == "Fatigue" then
									task.defer(function()
										if dl.Parent then
											_pc(dl.Destroy, dl)
										end
									end)
								end
							end)
						end
						function ca.setupM1BlockHook(dj)
							bI.m1Block = dj == _T
							c_("M1BlockExt")
							bO("M1Block")
							if not dj then
								return
							end
							if b2 then
								c9(
									"M1BlockExt",
									b2.InputBegan:Connect(function(dk, dl)
										if S.Unloaded or dl or not bI.m1Block then
											return
										end
										if dk.UserInputType == Enum.UserInputType.MouseButton1 then
											local dm = ca.getCharacter()
											if dm then
												ce.releaseBlock(dm)
											end
										end
									end)
								)
							end
						end
						function ca.dashclipConnectToHumanoid(dj)
							if not dj or _tf(dj) ~= "Instance" or S.Unloaded then
								return
							end
							if c8.DashClipHumanoids[dj] then
								return
							end
							c8.DashClipHumanoids[dj] = _T
							local dk = dj.AnimationPlayed:Connect(function(dl)
								if S.Unloaded or not bI.dashclipEnabled or not dl then
									return
								end
								local dm = nil
								_pc(function()
									if dl.Animation and dl.Animation.AnimationId then
										dm = _smt(_ts(dl.Animation.AnimationId), "%d+")
									end
								end)
								if dm == "10479335397" or dm == "10480796021" or dm == "10480793962" then
									local dn = ca.getCharacter()
									if dn and dj:IsDescendantOf(dn) then
										_tks(function()
											local dq = {}
											for _, p in _ip(dn:GetDescendants()) do
												if p:IsA("BasePart") then
													dq[p] = p.CanCollide
													p.CanCollide = _F
												end
											end
											_tkw((_tn(bI.dashclipEnableDuration) or 350) / 1000)
											for p, dr in _pr(dq) do
												if p and p.Parent then
													p.CanCollide = dr
												end
											end
										end)
									end
								end
							end)
							_tin(c8.DashClipConns, dk)
							local dl = dj.Died:Connect(function()
								c8.DashClipHumanoids[dj] = nil
							end)
							_tin(c8.DashClipConns, dl)
							local dm
							dm = dj.AncestryChanged:Connect(function(_, dn)
								if dn then
									return
								end
								c8.DashClipHumanoids[dj] = nil
								da(dm)
							end)
							_tin(c8.DashClipConns, dm)
						end
						function ca.dashclipWatchForNewHumanoids(dj)
							if not dj or _tf(dj) ~= "Instance" then
								return
							end
							local dk = dj:FindFirstChildOfClass("Humanoid")
							if dk then
								ca.dashclipConnectToHumanoid(dk)
								return
							end
							_tks(function()
								local ok, dl = _pc(dj.WaitForChild, dj, "Humanoid", 5)
								if ok and dl and not S.Unloaded then
									ca.dashclipConnectToHumanoid(dl)
								end
							end)
						end
						function ca.dashclipAggressiveScan()
							if S.Unloaded or not bI.dashclipEnabled then
								return
							end
							local dj = ca.getCharacter()
							if dj then
								ca.dashclipWatchForNewHumanoids(dj)
							end
						end
						function ca.setOnlyTorsoCollisionsOnModel(dj)
							if not dj or _tf(dj) ~= "Instance" or dj == ca.getCharacter() then
								return
							end
							for _, p in _ip(dj:GetDescendants()) do
								if p:IsA("BasePart") then
									local dk = (
										p.Name == "Torso"
										or p.Name == "UpperTorso"
										or p.Name == "LowerTorso"
										or p.Name == "HumanoidRootPart"
									)
									if c8.OrigCollisionMap[p] == nil then
										c8.OrigCollisionMap[p] = p.CanCollide
									end
									p.CanCollide = dk
								end
							end
						end
						function ca.watchOnlyTorsoCharacter(dj)
							if not dj or _tf(dj) ~= "Instance" then
								return
							end
							if not dj:FindFirstChild("HumanoidRootPart") and not dj:FindFirstChild("Torso") then
								return
							end
							ca.setOnlyTorsoCollisionsOnModel(dj)
							if c8.OnlyTorsoConns[dj] then
								da(c8.OnlyTorsoConns[dj])
							end
							local dk = dj.DescendantAdded:Connect(function(dl)
								if S.Unloaded or not bI.onlyTorsoCollisions then
									return
								end
								if dl:IsA("BasePart") then
									local dm = (
										dl.Name == "Torso"
										or dl.Name == "UpperTorso"
										or dl.Name == "LowerTorso"
										or dl.Name == "HumanoidRootPart"
									)
									if c8.OrigCollisionMap[dl] == nil then
										c8.OrigCollisionMap[dl] = dl.CanCollide
									end
									dl.CanCollide = dm
								end
							end)
							c8.OnlyTorsoConns[dj] = dk
							local dl
							dl = dj.AncestryChanged:Connect(function(_, dm)
								if dm then
									return
								end
								da(c8.OnlyTorsoConns[dj])
								c8.OnlyTorsoConns[dj] = nil
								da(dl)
							end)
							_tin(c8.OnlyTorsoConns, dl)
						end
						function ca.setupOnlyTorsoCollisions(dj)
							bI.onlyTorsoCollisions = dj == _T
							for k, dk in _pr(c8.OnlyTorsoConns) do
								da(dk)
								c8.OnlyTorsoConns[k] = nil
							end
							if not dj then
								for dk, dl in _pr(c8.OrigCollisionMap) do
									if _tf(dk) == "Instance" and dk.Parent then
										_pc(function()
											dk.CanCollide = dl
										end)
									end
								end
								table.clear(c8.OrigCollisionMap)
								return
							end
							if bZ then
								for _, dk in _ip(bZ:GetPlayers()) do
									if dk ~= b_ then
										if dk.Character then
											ca.watchOnlyTorsoCharacter(dk.Character)
										end
										_tin(
											c8.OnlyTorsoConns,
											dk.CharacterAdded:Connect(function(ch)
												if S.Unloaded or not bI.onlyTorsoCollisions then
													return
												end
												task.defer(ca.watchOnlyTorsoCharacter, ch)
											end)
										)
									end
								end
							end
							local dk = ca.findWeakestDummy()
							if dk then
								ca.watchOnlyTorsoCharacter(dk)
							end
						end
						function ca.setAttributeInvisibility(dj)
							local dk = ca.getCharacter()
							if not dk then
								return _F
							end
							local dl = dj ~= _F
							for _, dm in _ip(dk:GetDescendants()) do
								if (dm:IsA("BasePart") or dm:IsA("Decal")) and dm.Name ~= "HumanoidRootPart" then
									if dl then
										if dm:GetAttribute("Hmcevyd") == nil then
											dm:SetAttribute("Hmcevyd", dm.Transparency)
										end
										dm.Transparency = 1
									else
										local dn = dm:GetAttribute("Hmcevyd")
										if dn ~= nil then
											dm.Transparency = dn
											dm:SetAttribute("Hmcevyd", nil)
										end
									end
								end
							end
							bI.invisible = dl
							return _T
						end
						function ca.performEmoteDash()
							local dj = ca.getRoot()
							if not dj then
								return _F
							end
							if (c5() - c8.LastEmoteDashAt) < 0.35 then
								return _F
							end
							c8.LastEmoteDashAt = c5()
							local dk = _tn(bI.m1ResetDistance) or 14
							local dl = _tn(bI.m1ResetRotation) or 0
							if dl ~= 0 then
								dj.CFrame = dj.CFrame * _ca(0, _mr(dl), 0)
							end
							ce.fireReset()
							_tkd(0.06, function()
								if S.Unloaded then
									return
								end
								local dm = ca.getRoot()
								if dm and b3 then
									local dn = dm.CFrame * _cf(0, 0, -dk)
									_pc(function()
										b3:Create(
											dm,
											_tw(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
											{ CFrame = dn }
										):Play()
									end)
								end
								ce.dashForward()
							end)
							return _T
						end
						function ca.setM1ResetEnabled(dj)
							bI.m1Reset = dj == _T
							c8.M1ResetOpen = bI.m1Reset
							c_("M1ResetInput")
							if not bI.m1Reset then
								return
							end
							if b2 then
								c9(
									"M1ResetInput",
									b2.InputBegan:Connect(function(dk, dl)
										if S.Unloaded or dl or not bI.m1Reset then
											return
										end
										if dk.KeyCode == Enum.KeyCode.R then
											if not c8.M1ResetCooldown then
												c8.M1ResetCooldown = _T
												ce.fireReset()
												ce.performM1(45)
												_tkd(0.35, function()
													c8.M1ResetCooldown = _F
												end)
											end
										elseif dk.KeyCode == Enum.KeyCode.T then
											ca.performEmoteDash()
										end
									end)
								)
							end
						end
						function ca.stepFrame(dt)
							if S.Unloaded then
								return
							end
							local dj, dk, dl = ca.getCharHumRoot()
							if bI.noStun and dj then
								local dm = dj:FindFirstChild("Stunned") or dj:FindFirstChild("Stun")
								if dm then
									_pc(dm.Destroy, dm)
								end
								if dj:GetAttribute("Stunned") then
									dj:SetAttribute("Stunned", _F)
								end
								if dk then
									dk.PlatformStand = _F
									if dk.WalkSpeed == 0 or dk.WalkSpeed < 16 then
										dk.WalkSpeed = bI.SpeedBoost and (_tn(bI.SpeedValue) or 36) or 16
									end
								end
							end
							if bI.AntiRagdoll and dj then
								for _, dm in _ip({ "Ragdoll", "RagdollTrigger", "Ragdolled" }) do
									local ro = dj:FindFirstChild(dm)
									if ro then
										_pc(ro.Destroy, ro)
									end
								end
								if dj:GetAttribute("Ragdoll") then
									dj:SetAttribute("Ragdoll", _F)
								end
								if dk and dk.PlatformStand then
									dk.PlatformStand = _F
									_pc(dk.ChangeState, dk, Enum.HumanoidStateType.GettingUp)
								end
							end
							if bI.noSlow and dk and dk.WalkSpeed > 0 and dk.WalkSpeed < 16 then
								dk.WalkSpeed = bI.SpeedBoost and (_tn(bI.SpeedValue) or 36) or 16
							end
							if bI.noFatigue and dj and dj:GetAttribute("Fatigue") then
								dj:SetAttribute("Fatigue", _F)
							end
							if bI.noDashCooldown and dj then
								ca.clearDashCooldownAttributes(dj)
							end
							if dk then
								if bI.loopRework and not bI.loopReworkBlocked and bI.loopReworkDebounce then
									if c8.OrigAutoRotate == nil then
										c8.OrigAutoRotate = dk.AutoRotate
									end
									dk.AutoRotate = _F
								elseif c8.OrigAutoRotate ~= nil then
									dk.AutoRotate = c8.OrigAutoRotate
									c8.OrigAutoRotate = nil
								end
							end
							if bI.M1AfterBlock and dl and (c5() - c8.LastM1AfterBlockAt) >= 0.45 then
								local dm = ca.modelHasBlockingAnim(dj)
								if dm then
									local dn = _tn(bI.BlockDistance) or 14
									local dq, dr = ca.findNearestTarget(dn)
									if dq and dr <= dn and ca.modelHasPlayingAnim(dq, bR) then
										c8.LastM1AfterBlockAt = c5()
										_tkd(0.16, function()
											if S.Unloaded or not bI.M1AfterBlock then
												return
											end
											ce.releaseBlock(ca.getCharacter())
											_tkw(0.03)
											ce.performM1(45)
										end)
									end
								end
							end
							if bI.dashclipEnabled then
								c8.DashClipAcc = c8.DashClipAcc + (_tn(dt) or 0.016)
								local dm = _tn(bI.dashclipScanInterval) or 0.25
								if c8.DashClipAcc >= dm then
									c8.DashClipAcc = 0
									ca.dashclipAggressiveScan()
								end
							end
							if bI.HopTimer then
								if c8.HopTimerStartedAt == 0 then
									c8.HopTimerStartedAt = c5()
									c8.HopTimerTriggered = _F
								end
								local dm = _mx(1, _tn(bI.HopTimerMinutes) or 10) * 60
								local dn = c5() - c8.HopTimerStartedAt
								local dq = _mx(0, _mf(dm - dn))
								if c8.HopTimerLabel and type(c8.HopTimerLabel.SetText) == "function" then
									local dr = _mf(dq / 60)
									local ds = dq % 60
									_pc(c8.HopTimerLabel.SetText, c8.HopTimerLabel, _sf("Hopping in %d:%02d", dr, ds))
								end
								if dq <= 0 and not c8.HopTimerTriggered then
									c8.HopTimerTriggered = _T
									if type(ca.doServerHop) == "function" then
										_tks(ca.doServerHop)
									end
								end
							else
								c8.HopTimerStartedAt = 0
								c8.HopTimerTriggered = _F
							end
							if (c5() - c8.LastLiveWatchAt) >= 0.5 then
								c8.LastLiveWatchAt = c5()
								if bI.noDashCooldown or bI.CooldownGCHook or bI.noFatigue then
									ca.scanAndPatchGCCooldowns(_F)
								end
							end
						end
						function ca.onCharacterAdded(dj)
							if S.Unloaded or not dj then
								return
							end
							c8.OrigAutoRotate = nil
							ca.attachToolTracker(dj)
							ca.attachVelocityAndRagdollHooks(dj)
							ca.attachNoEndLagWatcher(dj)
							if bI.dashclipEnabled then
								ca.dashclipWatchForNewHumanoids(dj)
							end
						end
						function ca.installAllCoreHooks()
							if bI.AntiKick then
								ca.installNamecallHook()
								ca.installKickHook()
							end
							if bI.AntiThrownParticles then
								ca.installNewIndexHook()
							end
							local dj = ca.getCharacter()
							if dj then
								ca.onCharacterAdded(dj)
							end
							if b_ then
								c9(
									"HooksExt_CharAdded",
									b_.CharacterAdded:Connect(function(dk)
										if S.Unloaded then
											return
										end
										task.defer(ca.onCharacterAdded, dk)
									end)
								)
							end
						end
						function ca.restoreHooksOnly()
							for i = #c8.DisabledConnections, 1, -1 do
								local c = c8.DisabledConnections[i]
								c8.DisabledConnections[i] = nil
								if c and type(c.Enable) == "function" then
									_pc(c.Enable, c)
								end
							end
							ca.restoreGCCooldowns()
							if c8.Originals.NamecallRaw and type(cz) == "function" and type(cA) == "function" then
								local dj, mt = _pc(cz, game)
								if dj and type(mt) == "table" then
									_pc(function()
										cA(mt, _F)
										mt.__namecall = c8.Originals.NamecallRaw
										cA(mt, _T)
									end)
								end
								c8.Originals.NamecallRaw = nil
							end
							if c8.Originals.NewIndexRaw and type(cz) == "function" and type(cA) == "function" then
								local dj, mt = _pc(cz, game)
								if dj and type(mt) == "table" then
									_pc(function()
										cA(mt, _F)
										mt.__newindex = c8.Originals.NewIndexRaw
										cA(mt, _T)
									end)
								end
								c8.Originals.NewIndexRaw = nil
							end
							if c8.Originals.Kick and type(cn) == "function" and b_ then
								_pc(cn, b_.Kick, c8.Originals.Kick)
								c8.Originals.Kick = nil
							end
							c8.Installed.NamecallExt = nil
							c8.Installed.NewIndexExt = nil
							c8.Installed.KickExt = nil
							db("restoreHooksOnly completed")
						end
						function ca.restoreAll()
							ca.restoreHooksOnly()
							ca.detachToolTracker()
							ca.setupOnlyTorsoCollisions(_F)
							ca.setM1ResetEnabled(_F)
							ca.setupM1BlockHook(_F)
							for k in _pr(c8.ModuleConns) do
								c_(k)
							end
							for k, dj in _pr(c8.AnimatorConns) do
								da(dj)
								c8.AnimatorConns[k] = nil
							end
							for k, dj in _pr(c8.DodgeVelocityConns) do
								da(dj)
								c8.DodgeVelocityConns[k] = nil
							end
							for i = #c8.DashClipConns, 1, -1 do
								da(c8.DashClipConns[i])
								c8.DashClipConns[i] = nil
							end
							table.clear(c8.DashClipHumanoids)
							for i = #c8.CreatedTools, 1, -1 do
								local t = c8.CreatedTools[i]
								c8.CreatedTools[i] = nil
								if t and _tf(t) == "Instance" then
									_pc(t.Destroy, t)
								end
							end
							for i = #c8.CreatedGuis, 1, -1 do
								local g = c8.CreatedGuis[i]
								c8.CreatedGuis[i] = nil
								if g and _tf(g) == "Instance" then
									_pc(g.Destroy, g)
								end
							end
							for dj, dk in _pr(c8.AnimCache) do
								if _tf(dk) == "Instance" then
									_pc(dk.Destroy, dk)
								end
								c8.AnimCache[dj] = nil
							end
							table.clear(c8.ResetListeners)
							c8.CurrentTool = nil
							c8.OrigAutoRotate = nil
							c8.NoEndLagArmed = _F
							c8.NoEndLagUntil = 0
							db("HooksExt.restoreAll completed")
						end
						bL.ensureAntiKickHook = function()
							ca.installNamecallHook()
							ca.installKickHook()
						end
						bL.ensureThrownParticleHook = function()
							ca.installNewIndexHook()
						end
					end
					do
						local function de(df)
							local s = _ts(df or "Flag"):gsub("[^%w_]", "")
							if s == "" then
								return "ZeroFlag"
							end
							return s
						end
						local function df(dg, dh, di)
							local dj = { _tn(dg) or 0, _tn(dh) or 100, _tn(di) or 0 }
							for _, v in _ip(dj) do
								if _mf(v) ~= v then
									return 2
								end
							end
							return 0
						end
						function cg.createLazyGroupboxAdapter(dg, dh)
							local di = nil
							local function dj()
								if not di then
									di = dg()
								end
								return di
							end
							local dk
							dk = {
								Toggle = function(_, dl)
									dl = dl or {}
									local gb = dj()
									local dm = de(dl.Flag or dl.Title or "Toggle")
									return gb:AddToggle(
										dm,
										{
											Text = dl.Title or "Toggle",
											Description = dl.Desc,
											Default = dl.Value == _T,
											Callback = dl.Callback,
										}
									)
								end,
								Slider = function(_, dl)
									dl = dl or {}
									local dm = dl.Value or {}
									local dn = _tn(dm.Min) or 0
									local dq = _tn(dm.Max) or 100
									local dr = _tn(dm.Default) or dn
									local gb = dj()
									local ds = de(dl.Flag or dl.Title or "Slider")
									return gb:AddSlider(
										ds,
										{
											Text = dl.Title or "Slider",
											Description = dl.Desc,
											Min = dn,
											Max = dq,
											Default = dr,
											Decimals = dm.Decimals or df(dn, dq, dr),
											Suffix = dl.Suffix or "",
											Callback = dl.Callback,
										}
									)
								end,
								Dropdown = function(_, dl)
									dl = dl or {}
									local dm = de(dl.Flag or dl.Title or "Dropdown")
									local cb = dl.Callback
									if dl.Once and type(cb) == "function" then
										local dn = cb
										cb = function(dq, ...)
											if dq ~= dl.Value and bF and bF.Options and bF.Options[dm] then
												_pc(function()
													bF.Options[dm]:SetValue(dl.Value, _T)
													bF.Flags[dm] = dl.Value
												end)
											end
											return dn(dq, ...)
										end
									end
									local gb = dj()
									return gb:AddDropdown(
										dm,
										{
											Text = dl.Title or "Dropdown",
											Description = dl.Desc,
											Values = dl.Values or {},
											Default = dl.Value,
											Multi = dl.Multi == _T,
											Callback = cb,
										}
									)
								end,
								Button = function(_, dl)
									dl = dl or {}
									local gb = dj()
									gb:AddButton({ Text = dl.Title or "Button", Description = dl.Desc, Func = dl.Callback })
									return dk
								end,
								Input = function(_, dl)
									dl = dl or {}
									local gb = dj()
									local dm = de(dl.Flag or dl.Title or "Input")
									return gb:AddInput(
										dm,
										{
											Text = dl.Title or "Input",
											Description = dl.Desc,
											Default = dl.Value or "",
											Placeholder = dl.Placeholder or "",
											Callback = dl.Callback,
										}
									)
								end,
								Colorpicker = function(_, dl)
									dl = dl or {}
									local gb = dj()
									local dm = de(dl.Flag or ((dl.Title or "Color") .. "Color"))
									return gb:AddColorPicker(
										dm,
										{
											Text = dl.Title or "Color",
											Default = dl.Default or _cr(255, 255, 255),
											Callback = dl.Callback,
										}
									)
								end,
								Divider = function()
									local gb = dj()
									if gb and type(gb.AddDivider) == "function" then
										gb:AddDivider()
									end
									return dk
								end,
								Paragraph = function(_, dl)
									dl = dl or {}
									local dm = _ts(dl.Title or "")
									local dn = _ts(dl.Desc or "")
									local dq = dm
									if dn ~= "" then
										dq = (dq ~= "" and (dq .. "\n" .. dn)) or dn
									end
									local gb = dj()
									if gb and type(gb.AddLabel) == "function" then
										gb:AddLabel(dq)
									end
									return dk
								end,
								Section = function(_, dl)
									dl = dl or {}
									if not dh or type(dh.AddGroupbox) ~= "function" then
										return dk
									end
									local dm = dh:AddGroupbox(_ts(dl.Title or "Section"), dl.Image)
									return cg.createLazyGroupboxAdapter(function()
										return dm
									end, dh)
								end,
							}
							return dk
						end
						function cg.createOptionsTabRouter(dg)
							local dh = bH.Options
							if not dh then
								return nil
							end
							local di = cg.createLazyGroupboxAdapter(function()
								return dh:AddGroupbox("Options", "sliders-horizontal")
							end, dh)
							local dj = {}
							if type(dg) == "table" then
								for _, dk in _ip(dg) do
									local dl = bH[dk.TabKey] or dh
									local gb = dl:AddGroupbox(dk.Title, dk.Icon)
									local dm = cg.createLazyGroupboxAdapter(function()
										return gb
									end, dl)
									for _, dn in _ip(dk.ControlTitles or {}) do
										dj[dn] = dm
									end
								end
							end
							local dk = {}
							local dl = _F
							for _, dm in _ip({ "Toggle", "Slider", "Dropdown", "Button", "Input", "Colorpicker", "Paragraph" }) do
								dk[dm] = function(_, dn)
									local dq = dj[dn and dn.Title]
									if not dq then
										dl = _T
										dq = di
									end
									return dq[dm](dq, dn)
								end
							end
							dk.Divider = function()
								if dl then
									di:Divider()
								end
								dl = _F
								return dk
							end
							dk.Section = function(_, dm)
								local dn = dm and dm.Title
								if dn == "Avatar Changer" and bH.ESP then
									local dq = bH.ESP:AddGroupbox("Avatar Changer", dm.Image or "user")
									return cg.createLazyGroupboxAdapter(function()
										return dq
									end, bH.ESP)
								end
								return di:Section(dm)
							end
							return dk
						end
						function cg.bindKeybindSafe(dg, dh)
							if bF and type(bF.BindKeybind) == "function" and dg then
								return _pc(bF.BindKeybind, bF, dg, dh or {})
							end
							return _F
						end
						function cg.createSafeScreenGui(dg)
							local sg = _iw("ScreenGui")
							sg.Name = _ts(dg or "_KH_Gui")
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							local dh = nil
							if type(cS) == "function" then
								local ok, di = _pc(cS)
								if ok and _tf(di) == "Instance" then
									dh = di
								end
							end
							if not dh then
								dh = cZ or (b_ and b_:FindFirstChild("PlayerGui"))
							end
							if dh then
								sg.Parent = dh
							end
							_tin(c8.CreatedGuis, sg)
							return sg
						end
						function cg.applyLowQualityFPSPreset()
							_pc(function()
								settings().Rendering.QualityLevel = 1
							end)
							_pc(function()
								settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
							end)
							_pc(function()
								settings().Physics.ThrottleAdjustTime = 5
							end)
							if type(cU) == "function" then
								_pc(cU, 240)
							end
						end
						function cg.fetchPngCustomAsset(dg, dh)
							if type(cJ) ~= "function" or type(cN) ~= "function" or type(cR) ~= "function" then
								return nil
							end
							local di, dj = _pc(cJ, { Url = dg, Method = "GET" })
							if not di or type(dj) ~= "table" or dj.StatusCode ~= 200 or type(dj.Body) ~= "string" then
								return nil
							end
							if type(cP) == "function" then
								_pc(cP, "KatalystHub")
								_pc(cP, "KatalystHub/assets")
							end
							local dk = "KatalystHub/assets/" .. _ts(dh) .. ".png"
							local dl = _pc(cN, dk, dj.Body)
							if not dl then
								return nil
							end
							local dm, dn = _pc(cR, dk)
							if dm and type(dn) == "string" and dn ~= "" then
								return dn
							end
							return nil
						end
						function cg.getGameProductName()
							if not c2 then
								return "The Strongest Battlegrounds"
							end
							local ok, dg = _pc(c2.GetProductInfo, c2, game.PlaceId)
							if ok and type(dg) == "table" and type(dg.Name) == "string" then
								return dg.Name
							end
							return "The Strongest Battlegrounds"
						end
						function cg.listSavedConfigs(dg)
							local dh = {}
							if type(cQ) ~= "function" then
								return dh
							end
							local di = _ts(dg or "KatalystHub_The_Strongest_Battlegrounds") .. "/configs"
							local ok, dj = _pc(cQ, di)
							if not ok or type(dj) ~= "table" then
								return dh
							end
							for _, dk in _ip(dj) do
								local dl = _ts(dk):match("([^/\\]+)%.json$")
								if dl and dl ~= "_share" then
									_tin(dh, dl)
								end
							end
							table.sort(dh)
							return dh
						end
						function cg.setupQueueOnTeleport(dg)
							if type(dg) ~= "string" or #dg == 0 or type(cK) ~= "function" then
								return _F
							end
							if b4 and b4.TeleportInitFailed then
								c9(
									"TeleportFailed",
									b4.TeleportInitFailed:Connect(function()
										db("TeleportInitFailed observed")
									end)
								)
							end
							local ok = _pc(cK, dg)
							return ok
						end
						function cg.startBanWatch(dg)
							if c8.LastBanWatchStarted then
								return
							end
							c8.LastBanWatchStarted = _T
							local dh = _ts(dg or "KatalystHub_The_Strongest_Battlegrounds")
							local di = dh .. "/pending_events.json"
							local function dj(dk)
								if type(cN) ~= "function" or not b5 then
									return
								end
								local dl = {}
								if type(cL) == "function" and type(cM) == "function" then
									local dm, dn = _pc(cL, di)
									if dm and dn then
										local dq, dr = _pc(cM, di)
										if dq and type(dr) == "string" then
											local ds, du = _pc(b5.JSONDecode, b5, dr)
											if ds and type(du) == "table" then
												dl = du
											end
										end
									end
								end
								_tin(dl, dk)
								if type(cP) == "function" then
									_pc(cP, "KatalystHub")
									_pc(cP, dh)
								end
								_pc(cN, di, b5:JSONEncode(dl))
							end
							if c0 and c0.ErrorMessageChanged then
								c9(
									"BanWatch_ErrorMsg",
									c0.ErrorMessageChanged:Connect(function()
										if S.Unloaded then
											return
										end
										local dk = ""
										_pc(function()
											dk = c0:GetErrorMessage()
										end)
										if type(dk) == "string" and #dk > 0 then
											dj({ t = os.time(), placeId = game.PlaceId, message = dk })
										end
									end)
								)
							end
						end
						function ca.doServerHop()
							if not b5 or not b4 then
								return _F
							end
							local dg = (bI.HopTo == "Smallest") and "Asc" or "Desc"
							local dh = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								dg
							)
							local di, dj = _pc(game.HttpGet, game, dh)
							if not di or type(dj) ~= "string" then
								c6("Server Hop", "Could not fetch public servers", 3, "Error")
								return _F
							end
							local dk, dl = _pc(b5.JSONDecode, b5, dj)
							local dm = (dk and type(dl) == "table" and type(dl.data) == "table") and dl.data or {}
							local dn = nil
							for _, dq in _ip(dm) do
								if
									type(dq) == "table"
									and dq.id ~= game.JobId
									and (dq.playing or 0) < (dq.maxPlayers or 100)
								then
									if bI.HopTo == "Lowest Ping" then
										if not dn or (dq.ping or 9999) < (dn.ping or 9999) then
											dn = dq
										end
									else
										dn = dq
										break
									end
								end
							end
							if dn then
								c6("Server Hop", _sf("Hopping to server (%d players)", dn.playing or 0), 2, "Info")
								b4:TeleportToPlaceInstance(game.PlaceId, dn.id, b_)
								return _T
							end
							c6("Server Hop", "No other server found, rejoining", 2, "Info")
							b4:TeleportToPlaceInstance(game.PlaceId, game.JobId, b_)
							return _T
						end
						dd("AntiKick", function(v)
							bI.AntiKick = v == _T
							if bI.AntiKick then
								ca.installNamecallHook()
								ca.installKickHook()
							end
						end)
						dd("AntiThrownParticles", function(v)
							bI.AntiThrownParticles = v == _T
							if bI.AntiThrownParticles then
								ca.installNewIndexHook()
							end
						end)
						dd("NoEndLag", function(v)
							bI.noEndLag = v == _T
							ca.attachNoEndLagWatcher(ca.getCharacter())
						end)
						dd("M1Block", function(v)
							ca.setupM1BlockHook(v == _T)
						end)
						dd("OnlyTorsoCollisions", function(v)
							ca.setupOnlyTorsoCollisions(v == _T)
						end)
						dd("NoDashCooldown", function(v)
							bI.noDashCooldown = v == _T
							if bI.noDashCooldown then
								ca.clearDashCooldownAttributes(ca.getCharacter())
								ca.scanAndPatchGCCooldowns(_T)
							end
						end)
						dd("PingPreset", function(v)
							ca.applyPingPreset(v)
						end)
						dd("PingMs", function(v)
							ca.applyCustomPing(v)
						end)
						if bH.Combat and type(bH.Combat.AddGroupbox) == "function" then
							local dg = dc("M1AfterBlock") or dc("M1Reset") or dc("AutoDodgeVelocityBoost")
							if dg then
								local dh = bH.Combat:AddGroupbox("M1 & Velocity Hooks", "swords")
								if dc("M1AfterBlock") then
									dh:AddToggle("M1AfterBlock", {
										Text = "M1 After Block",
										Description = "Punches back right after blocking an attack",
										Default = _F,
										Callback = function(v)
											bI.M1AfterBlock = v == _T
										end,
									})
								end
								if dc("M1Reset") then
									dh:AddToggle("M1Reset", {
										Text = "M1 Reset",
										Description = "R resets M1s, T performs Communicate Reset dash",
										Default = _F,
										Callback = function(v)
											ca.setM1ResetEnabled(v == _T)
										end,
									})
								end
								if dc("M1ResetDistance") then
									dh:AddSlider("M1ResetDistance", {
										Text = "M1 Reset Distance",
										Default = 14,
										Min = 4,
										Max = 30,
										Decimals = 0,
										Callback = function(v)
											bI.m1ResetDistance = _tn(v) or 14
										end,
									})
								end
								if dc("AutoDodgeVelocityBoost") then
									dh:AddToggle("AutoDodgeVelocityBoost", {
										Text = "Dodge Velocity Guard",
										Description = "Intercepts HumanoidRootPart dodgevelocity dash movers",
										Default = _F,
										Callback = function(v)
											bI.AutoDodgeVelocityBoost = v == _T
										end,
									})
								end
							end
						end
						if bH.Options and type(bH.Options.AddGroupbox) == "function" then
							local dg = dc("DisconnectLuaKick")
								or dc("AntiRagdoll")
								or dc("CooldownGCHook")
								or dc("RemoteTrafficSpy")
							if dg then
								local dh = bH.Options:AddGroupbox("Hook & Bypass Engine", "shield-alert")
								if dc("DisconnectLuaKick") then
									dh:AddToggle("DisconnectLuaKick", {
										Text = "Disconnect Lua Kick",
										Description = "Disables ErrorMessageChanged & AC remote connections",
										Default = _F,
										Callback = function(v)
											bI.DisconnectLuaKick = v == _T
											if v then
												local n = ca.disconnectLuaKick()
												c6(
													"Lua Kick Bypass",
													"Disabled " .. _ts(n) .. " kick/AC connections",
													2,
													"Info"
												)
											end
										end,
									})
								end
								if dc("AntiRagdoll") then
									dh:AddToggle("AntiRagdoll", {
										Text = "Anti Ragdoll",
										Description = "Strips ragdoll triggers and PlatformStand locks",
										Default = _F,
										Callback = function(v)
											bI.AntiRagdoll = v == _T
										end,
									})
								end
								if dc("CooldownGCHook") then
									dh:AddToggle("CooldownGCHook", {
										Text = "GC Cooldown Patch",
										Description = "Patches client dash cooldown tables via getgc",
										Default = _F,
										Callback = function(v)
											bI.CooldownGCHook = v == _T
											if v then
												local di = ca.scanAndPatchGCCooldowns(_T)
												c6(
													"GC Cooldown Patch",
													"Patched " .. _ts(di) .. " cooldown fields",
													2,
													"Info"
												)
											else
												ca.restoreGCCooldowns()
											end
										end,
									})
								end
								if dc("RemoteTrafficSpy") then
									dh:AddToggle("RemoteTrafficSpy", {
										Text = "Communicate Spy",
										Description = "Logs non-spam Communicate payloads to hook buffer",
										Default = _F,
										Callback = function(v)
											bI.RemoteTrafficSpy = v == _T
										end,
									})
								end
								dh:AddButton({
									Text = "Hook & Ping Diagnostics",
									Description = "Checks metamethod hooks, live ping and traffic log",
									Func = function()
										local di = ca.measureLivePingMs()
										local dj = _sf(
											"Namecall=%s | NewIndex=%s | KickHook=%s | Ping=%dms | Traffic=%d",
											_ts(c8.Installed.NamecallExt == _T),
											_ts(c8.Installed.NewIndexExt == _T),
											_ts(c8.Installed.KickExt == _T),
											di,
											#c8.RemoteTraffic
										)
										c6("Hook Diagnostics", dj, 4, "Info")
									end,
								})
								dh:AddButton({
									Text = "Restore Hooked Remotes",
									Description = "Re-enables disabled connections & restores GC tables",
									Func = function()
										ca.restoreHooksOnly()
										c6("Hook Engine", "Restored hooks & GC tables", 2, "Info")
									end,
								})
							end
						end
					end
					ca.installAllCoreHooks()
					cg.startBanWatch("KatalystHub_" .. _ts(bE.CLEAN_SLUG or "The_Strongest_Battlegrounds"))
					if type(S.StepHooks) == "table" then
						_tin(S.StepHooks, { name = "Mod01_HooksExt_Step", fn = ca.stepFrame })
					end
					if type(S.UnloadHooks) == "table" then
						_tin(S.UnloadHooks, function()
							ca.restoreAll()
						end)
					end
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
		do
			local bD = (function()
				return function(bE)
					if type(bE) ~= "table" then
						return
					end
					local bF = bE.Library
					local bG = bE.Tabs or {}
					local S = bE.S or {}
					local bH = bE.State or (S and S.State) or {}
					local bI = bE.Conns or (S and S.Connections) or {}
					local bJ = bE.Helpers or {}
					local bK = bE.Players
					local bL = bE.RunService
					local bM = bE.UserInputService
					local bN = bE.TweenService
					local bO = bE.ReplicatedStorage
					local bP = bE.VirtualInputManager
					local bQ = bE.VirtualUser
					local bR = bE.LocalPlayer
					local bS = bE.safeCall
						or function(bT, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bU = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:TSB:M02] " .. _ts(bT) .. ": " .. _ts(bU))
							end
							return ok, bU
						end
					local bT = bE.clearConn
						or function(bU)
							local bV = bI[bU]
							if bV then
								if
									_tf(bV) == "RBXScriptConnection"
									or (type(bV) == "table" and type(bV.Disconnect) == "function")
								then
									_pc(function()
										bV:Disconnect()
									end)
								end
								bI[bU] = nil
							end
						end
					local bU = bE.getFlag
						or function(bV, bW)
							if bH[bV] ~= nil then
								return bH[bV]
							end
							local bX = bF and bF.Flags or {}
							if bX[bV] ~= nil then
								return bX[bV]
							end
							local bY = bF and bF.Options and bF.Options[bV]
							if type(bY) == "table" and bY.Value ~= nil then
								return bY.Value
							end
							return bW
						end
					local bV = nil
					_pc(function()
						local bW = type(cloneref) == "function" and cloneref or function(bX)
							return bX
						end
						bV = bW(game:GetService("CoreGui"))
					end)
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or bH
					bE.DashCombatExt = bE.DashCombatExt or {}
					local bW = bE.DashCombatExt
					local bX = {
						ModuleConns = {},
						HookDashConns = {},
						SideDashConns = {},
						DashClipConns = {},
						DashClipHumanoids = {},
						DashClipOrigCollide = {},
						DashClipToken = 0,
						UpperGraspConns = {},
						LoopReworkConns = {},
						AutoLockJumpConns = {},
						YoyoConns = {},
						AutoSurfConns = {},
						WhirlwindConns = {},
						TwistedConns = {},
						SlideM1Conns = {},
						DownslamConns = {},
						AnimOverrideConns = {},
						M1ResetConns = {},
						M1ResetGui = nil,
						DashTimerHudGui = nil,
						MobileDashClusterGui = nil,
						HookDashHighlight = nil,
						HookDashLV = nil,
						HookDashAtt = nil,
						SideDashHighlight = nil,
						SideDashLV = nil,
						SideDashAtt = nil,
						YoyoFollowPart = nil,
						YoyoOffsetPart = nil,
						YoyoAlignPos = nil,
						YoyoAlignOri = nil,
						YoyoMyAtt = nil,
						YoyoTargetAtt = nil,
						CurveExtendLV = nil,
						CurveExtendAtt = nil,
						HookDashLogs = {},
						ActiveLocks = {},
						AnimSpeedTrackOrig = _sm({}, { __mode = "k" }),
					}
					bW._Internal = bX
					local function bY()
						return type(os) == "table" and type(os.clock) == "function" and os.clock() or tick()
					end
					local function bZ(b0)
						if b0 and _tf(b0) == "Instance" then
							_pc(function()
								b0:Destroy()
							end)
						end
					end
					local function b0(b1, b2)
						local b3 = b1 and b1[b2]
						if b3 then
							if
								_tf(b3) == "RBXScriptConnection" or (
									type(b3) == "table" and type(b3.Disconnect) == "function"
								)
							then
								_pc(function()
									b3:Disconnect()
								end)
							end
							b1[b2] = nil
						end
					end
					local function b1(b2)
						if type(b2) ~= "table" then
							return
						end
						for k, b3 in _pr(b2) do
							if
								_tf(b3) == "RBXScriptConnection" or (
									type(b3) == "table" and type(b3.Disconnect) == "function"
								)
							then
								_pc(function()
									b3:Disconnect()
								end)
							elseif type(b3) == "table" then
								b1(b3)
							end
							b2[k] = nil
						end
					end
					local function b2(b3)
						local b4 = b3 or bR
						if not b4 or _tf(b4) ~= "Instance" then
							return nil
						end
						local ok, ch = _pc(function()
							return b4.Character
						end)
						if ok and _tf(ch) == "Instance" and ch.Parent then
							return ch
						end
						return nil
					end
					local function b3(b4)
						local c = b4 or b2()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function b4(b5)
						local c = b5 or b2()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart")
							or c:FindFirstChild("Torso")
							or c:FindFirstChild("UpperTorso")
					end
					local function b5(b6)
						local b7 = b3(b6)
						if not b7 then
							return nil
						end
						return b7:FindFirstChildOfClass("Animator")
					end
					local function b6()
						if bV then
							return bV
						end
						if bR then
							return bR:FindFirstChild("PlayerGui")
						end
						return nil
					end
					local function b7(b8)
						if not bF or type(bF.Options) ~= "table" then
							return _F
						end
						if bF.Options[b8] ~= nil then
							return _F
						end
						if type(bF.Toggles) == "table" and bF.Toggles[b8] ~= nil then
							return _F
						end
						return _T
					end
					local function b8(b9, fn)
						for _, b_ in _ip(S.StepHooks) do
							if b_.name == b9 then
								b_.fn = fn
								return
							end
						end
						_tin(S.StepHooks, { name = b9, fn = fn })
					end
					local function b9(b_, fn)
						for _, ca in _ip(S.RenderHooks) do
							if ca.name == b_ then
								ca.fn = fn
								return
							end
						end
						_tin(S.RenderHooks, { name = b_, fn = fn })
					end
					local function b_(fn)
						_tin(S.UnloadHooks, fn)
					end
					do
						local ca = {
							hookDashDistance = 6,
							hookDashDuration = 0.25,
							hookDashSpeedN = 120,
							hookDashDelay = 40,
							hookDashPrediction = 0.12,
							hookDashReach = 14,
							hookDashSilent = _F,
							hookDashAutoM1 = _T,
							hookDashDebugLogs = _F,
							sideDashSmoothness = 0.75,
							sideDashDuration = 0.22,
							sideDashDistance = 6,
							sideDashSpeedN = 110,
							sideDashDelay = 30,
							sideDashCooldown = 0.45,
							sideDashPrediction = 0.12,
							sideDashReach = 12,
							sideDashFakeMobile = _F,
							sideDashAutoM1 = _F,
							sideDashTargetColor = _cr(0, 210, 255),
							sideDashTargetColorR = 0,
							sideDashTargetColorG = 210,
							sideDashTargetColorB = 255,
							curveDashEnabled = _F,
							curveDashAngle = 38,
							curveDashStrength = 0.72,
							curveDashDuration = 0.24,
							extendDashEnabled = _F,
							extendDashBoost = 95,
							extendDashDuration = 0.22,
							fastDashSpeed = 1.45,
							frontSideDashM1 = _F,
							dashM1DelayMs = 110,
							instaDownslam = _F,
							instaDownslamDelayMs = 45,
							instaDownslamJumpVel = 54,
							m1Reset = _F,
							m1ResetDistance = 7,
							m1ResetRotation = 180,
							m1ResetPanelVisible = _F,
							m1AfterBlock = _F,
							m1AfterBlockDelayMs = 35,
							autoLockJump = _F,
							autoLockJumpTargetRadius = 35,
							autoLockJumpForceJumpHeight = 52,
							autoLockJumpResponsiveness = 0.85,
							autoLockJumpWaitRemote = 0,
							autoLockJumpDebounce = _F,
							autoLockJumpBlocked = _F,
							loopReworkWaitDetect = 0.08,
							loopReworkWaitRemote = 0.04,
							loopReworkLockDuration = 0.32,
							loopReworkTargetRadius = 35,
							loopSettleHold = 0.05,
							loopSettleTime = 0.08,
							loopMinTargetDist = 3,
							loopMaxHeight = 20,
							loopDashCount = 0,
							loopDelay = 0.05,
							techHelperHold = 120,
							autoTwistedCooldown = _F,
							kibaTechEnabled = _F,
							kittyTechEnabled = _F,
							kittyOrbitRadius = 6.5,
							kittyOrbitHeight = 2.0,
							yoyoCooldownActive = _F,
							AnimSpeedOverrideEnabled = _F,
							GlobalAnimSpeed = 1.0,
							DashAnimSpeed = 1.25,
							M1AnimSpeed = 1.15,
							AnimTargetCharacter = "Saitama",
							CharAnimSpeedOverride = 1.0,
							AnimRemapEnabled = _F,
							AnimRemapSourceId = "",
							AnimRemapTargetId = "",
						}
						for k, v in _pr(ca) do
							if bH[k] == nil then
								bH[k] = v
							end
						end
						local function ce(cg)
							if cg == nil then
								return nil
							end
							return _ts(cg):match("%d+")
						end
						local function cg(ci)
							local cj = ce(ci)
							if cj then
								return "rbxassetid://" .. cj
							end
							return _ts(ci or "")
						end
						local ci = {
							Common = {
								FrontDash = { "10479335397" },
								SideDashLeft = { "10480796021" },
								SideDashRight = { "10480793962" },
								Block = { "10471478869" },
								UpperGrasp = { "10479335397", "10503381238" },
								Dashes = { "10479335397", "10480796021", "10480793962" },
							},
							Saitama = {
								DisplayName = "The Strongest Hero (Saitama)",
								M1 = { "10469493270", "10469630950", "10469639222", "10469643643" },
								Downslam = { "10469639222", "10469643643" },
								SlideM1 = { "10469493270", "10469630950", "10469639222", "10469643643" },
								Skills = { "10468665991", "10466974800", "10471336737", "12510170988" },
								Counter = { "12351854556" },
								DefaultSpeed = 1.0,
							},
							Garou = {
								DisplayName = "Hero Hunter (Garou)",
								M1 = { "13532562418", "13532600125", "13532604085", "13294471966" },
								Downslam = { "13532604085" },
								SlideM1 = { "13532604085", "13295919399" },
								Skills = { "12273188754", "12296113986", "12351854556", "12443244342", "13294471966" },
								Counter = { "12351854556", "15311685628" },
								Whirlwind = "12296113986",
								Surf = "13294471966",
								DefaultSpeed = 1.0,
							},
							Genos = {
								DisplayName = "Destructive Cyborg (Genos)",
								M1 = { "13491635433", "13296577783", "13295919399", "13295936866" },
								Downslam = { "13295919399" },
								SlideM1 = { "13295919399" },
								Skills = { "12509505723", "12534735382", "12618292188", "12684185971" },
								Counter = {},
								DefaultSpeed = 1.0,
							},
							Sonic = {
								DisplayName = "Deadly Ninja (Sonic)",
								M1 = { "13370310513", "13390230973", "13378751717", "13378708199" },
								Downslam = { "13379003796", "13380255751" },
								SlideM1 = { "13379003796", "13380255751" },
								Skills = { "13379003796", "13380255751", "13309500827", "13365849295" },
								Counter = {},
								DefaultSpeed = 1.0,
							},
							MetalBat = {
								DisplayName = "Brutal Demon (Metal Bat)",
								M1 = { "14004222985", "13997092940", "14001963401", "14136436157" },
								Downslam = { "14001963401" },
								SlideM1 = { "14001963401" },
								Skills = { "14004235777", "14046756619", "14299135500", "14967219354" },
								Counter = {},
								DefaultSpeed = 1.0,
							},
							Atomic = {
								DisplayName = "Blade Master (Atomic Samurai)",
								M1 = { "15259161390", "15240216931", "15240176873", "15162694192" },
								Downslam = { "15240176873" },
								SlideM1 = { "15240176873" },
								Skills = { "15290930205", "15145462680", "15295895753", "15311685628" },
								Counter = { "15311685628" },
								DefaultSpeed = 1.0,
							},
							Tatsumaki = {
								DisplayName = "Wild Psychic (Tatsumaki)",
								M1 = { "16515503507", "16515520431", "16515448089", "16552234590" },
								Downslam = { "16515448089" },
								SlideM1 = { "16515448089" },
								Skills = { "15943915877", "15944317351", "15997042291", "16023456135" },
								Counter = { "15943915877", "15944317351", "16023456135" },
								DefaultSpeed = 1.0,
							},
							Suiryu = {
								DisplayName = "Martial Artist (Suiryu)",
								M1 = { "17889458563", "17889461810", "17889471098", "17889290569" },
								Downslam = { "17889471098" },
								SlideM1 = { "17889471098" },
								Skills = { "17799224866", "17838006839", "17857788598", "18181589384" },
								Counter = { "18181589384" },
								DefaultSpeed = 1.0,
							},
							ChildEmperor = {
								DisplayName = "Tech Prodigy (Child Emperor)",
								M1 = { "104895379416342", "131492147325921", "78521642007560", "93912665739148" },
								Downslam = { "104895379416342" },
								SlideM1 = { "104895379416342", "131492147325921" },
								Skills = { "102608555927384", "131481965346967", "134775406437626" },
								Counter = {},
								DefaultSpeed = 1.0,
							},
						}
						local cj = {
							Saitama = 1.0,
							Garou = 1.0,
							Genos = 1.0,
							Sonic = 1.0,
							MetalBat = 1.0,
							Atomic = 1.0,
							Tatsumaki = 1.0,
							Suiryu = 1.0,
							ChildEmperor = 1.0,
						}
						local ck = {}
						local cm = {}
						local cn = {
							["10479335397"] = "FrontDash",
							["10480796021"] = "SideDashLeft",
							["10480793962"] = "SideDashRight",
						}
						local co = {}
						local function cp(cq, cr)
							if type(bE[cq]) ~= "table" then
								bE[cq] = {}
							end
							local cs = bE[cq]
							for _, ct in _ip(cr) do
								local cu = cg(ct)
								if cu ~= "" then
									cs[cu] = _T
								end
							end
						end
						for cq, cr in _pr(ci) do
							if cq ~= "Common" then
								for _, cs in _ip({ "M1", "Downslam", "SlideM1", "Skills", "Counter" }) do
									local ct = cr[cs]
									if type(ct) == "table" then
										for _, cu in _ip(ct) do
											local d = ce(cu)
											if d then
												cm[d] = cq
												if cs == "M1" or cs == "Downslam" or cs == "SlideM1" then
													co[d] = _T
												end
											end
										end
									end
								end
								cp("COMBAT_ATTACK_ANIMS", cr.M1 or {})
								cp("COMBAT_ATTACK_ANIMS", cr.Skills or {})
								cp("DOWNSLAM_ANIMS", cr.Downslam or {})
								cp("SLIDE_M1_ANIMS", cr.SlideM1 or {})
								cp("COUNTER_ANIMS", cr.Counter or {})
							end
						end
						cp("YOYO_ANIMS", ci.Common.Dashes)
						cp("UPPER_GRASP_ANIMS", ci.Common.UpperGrasp)
						if type(bE.UPPER_GRASP_ANIMS) == "table" then
							bE.UPPER_GRASP_ANIMS["10479335397"] = _T
							bE.UPPER_GRASP_ANIMS["10503381238"] = _T
						end
						local function cq(cr)
							if not cr then
								return nil, nil
							end
							local ok, cs = _pc(function()
								if cr.Animation and cr.Animation.AnimationId then
									return cr.Animation.AnimationId
								end
								return cr.AnimationId
							end)
							if not ok or not cs then
								return nil, nil
							end
							local ct = _ts(cs)
							return ct, ce(ct)
						end
						local function cr(cs, ct)
							if not cs or type(ct) ~= "table" then
								return _F
							end
							local s = _ts(cs)
							if ct[s] then
								return _T
							end
							local cu = ce(s)
							if cu then
								if ct[cu] or ct["rbxassetid://" .. cu] then
									return _T
								end
							end
							return _F
						end
						local function cs(ct)
							local c = ct or b2()
							if not c then
								return "Saitama"
							end
							local cu = c:GetAttribute("Character")
							if type(cu) == "string" and #cu > 0 then
								local cv = _slw(cu)
								if
									_sfi(cv, "saitama", 1, _T)
									or _sfi(cv, "bald", 1, _T)
									or _sfi(cv, "strongest", 1, _T)
								then
									return "Saitama"
								elseif _sfi(cv, "garou", 1, _T) or _sfi(cv, "hunter", 1, _T) then
									return "Garou"
								elseif _sfi(cv, "genos", 1, _T) or _sfi(cv, "cyborg", 1, _T) then
									return "Genos"
								elseif _sfi(cv, "sonic", 1, _T) or _sfi(cv, "ninja", 1, _T) then
									return "Sonic"
								elseif
									_sfi(cv, "metal", 1, _T)
									or _sfi(cv, "bat", 1, _T)
									or _sfi(cv, "batter", 1, _T)
								then
									return "MetalBat"
								elseif _sfi(cv, "atomic", 1, _T) or _sfi(cv, "blade", 1, _T) then
									return "Atomic"
								elseif
									_sfi(cv, "tatsu", 1, _T)
									or _sfi(cv, "psychic", 1, _T)
									or _sfi(cv, "esper", 1, _T)
								then
									return "Tatsumaki"
								elseif _sfi(cv, "suiryu", 1, _T) or _sfi(cv, "martial", 1, _T) then
									return "Suiryu"
								elseif
									_sfi(cv, "child", 1, _T)
									or _sfi(cv, "emperor", 1, _T)
									or _sfi(cv, "tech", 1, _T)
								then
									return "ChildEmperor"
								end
							end
							local bp = bR and bR:FindFirstChild("Backpack")
							local cv = ""
							if bp then
								for _, cx in _ip(bp:GetChildren()) do
									if cx:IsA("Tool") then
										cv = cv .. " " .. _slw(cx.Name)
									end
								end
							end
							for _, cx in _ip(c:GetChildren()) do
								if cx:IsA("Tool") then
									cv = cv .. " " .. _slw(cx.Name)
								end
							end
							if _sfi(cv, "flowing water", 1, _T) or _sfi(cv, "whirlwind", 1, _T) then
								return "Garou"
							elseif _sfi(cv, "machine gun", 1, _T) or _sfi(cv, "ignition", 1, _T) then
								return "Genos"
							elseif _sfi(cv, "flash strike", 1, _T) or _sfi(cv, "scatter", 1, _T) then
								return "Sonic"
							elseif _sfi(cv, "homerun", 1, _T) or _sfi(cv, "foul ball", 1, _T) then
								return "MetalBat"
							elseif _sfi(cv, "quick slice", 1, _T) or _sfi(cv, "atmos cleave", 1, _T) then
								return "Atomic"
							elseif _sfi(cv, "crushing pull", 1, _T) or _sfi(cv, "windstorm", 1, _T) then
								return "Tatsumaki"
							elseif _sfi(cv, "bullet barrage", 1, _T) or _sfi(cv, "vanishing kick", 1, _T) then
								return "Suiryu"
							elseif _sfi(cv, "twinblade", 1, _T) or _sfi(cv, "weasel", 1, _T) then
								return "ChildEmperor"
							end
							return "Saitama"
						end
						local function ct(cu, cv)
							if not cu then
								return
							end
							local cx, cy = cq(cu)
							if not cy then
								return
							end
							if bH.AnimRemapEnabled and ck[cy] then
								local cz = ck[cy]
								if cz and cz ~= cy then
									_pc(function()
										cu:Stop(0)
									end)
									if type(bJ.playAnimation) == "function" then
										bJ.playAnimation(cz, bH.GlobalAnimSpeed or 1.0)
									end
									return
								end
							end
							if not bH.AnimSpeedOverrideEnabled then
								return
							end
							local cz = _tn(bH.GlobalAnimSpeed) or 1.0
							local cA = cm[cy] or cs(cv)
							if cA and cj[cA] then
								cz = cz * (_tn(cj[cA]) or 1.0)
							end
							if cn[cy] then
								local cB = bH.fastDash and (_tn(bH.fastDashSpeed) or 1.45)
									or (_tn(bH.DashAnimSpeed) or 1.0)
								cz = cz * cB
							elseif co[cy] then
								cz = cz * (_tn(bH.M1AnimSpeed) or 1.0)
							end
							cz = _mc(cz, 0.1, 8.0)
							if bX.AnimSpeedTrackOrig[cu] == nil then
								local cB, cC = _pc(function()
									return cu.Speed
								end)
								bX.AnimSpeedTrackOrig[cu] = cB and _tn(cC) or 1.0
							end
							_pc(function()
								cu:AdjustSpeed(cz)
							end)
						end
						local function cu(cv)
							b0(bX.AnimOverrideConns, "animPlayed")
							local c = cv or b2()
							if not c then
								return
							end
							local cx = b5(c)
							if not cx then
								local cy = c:WaitForChild("Humanoid", 4)
								cx = cy and (cy:FindFirstChildOfClass("Animator") or cy:WaitForChild("Animator", 3))
							end
							if not cx then
								return
							end
							bX.AnimOverrideConns.animPlayed = cx.AnimationPlayed:Connect(function(cy)
								if bH.AnimSpeedOverrideEnabled or bH.AnimRemapEnabled then
									ct(cy, c)
								end
							end)
						end
						local function cv()
							b0(bX.AnimOverrideConns, "charAdded")
							if b2() then
								cu(b2())
							end
							if bR then
								bX.AnimOverrideConns.charAdded = bR.CharacterAdded:Connect(function(cx)
									_tkw(0.25)
									cu(cx)
								end)
							end
						end
						bW.CharacterAnims = ci
						bW.CharacterSpeedOverrides = cj
						bW.CustomAnimRemaps = ck
						bW.AnimToArchetype = cm
						bW.AllDashAnimDigits = cn
						bW.AllM1AnimDigits = co
						bW.extractAnimDigits = ce
						bW.toAssetUri = cg
						bW.resolveTrackAnimId = cq
						bW.matchAnimId = cr
						bW.detectCharacterArchetype = cs
						bW.applyAnimSpeedOverride = ct
						bW.setupAnimOverrideHooks = cu
						bW.bindAnimOverrideWatcher = cv
						cv()
					end
					do
						local function ca(ce)
							local c = ce or b2()
							if not c then
								return nil
							end
							local cg = c:FindFirstChild("Communicate")
							if cg and _tf(cg.FireServer) == "function" then
								return cg
							end
							return nil
						end
						local function ce(cg, ci)
							local cj = ca(ci)
							if not cj then
								return _F
							end
							local ok = bS("ExtCommunicate", function()
								cj:FireServer(cg)
							end)
							return ok
						end
						local function cg(ci)
							local cj = ci or Enum.KeyCode.W
							if ce({ Dash = cj, Key = Enum.KeyCode.Q, Goal = "KeyPress" }) then
								return _T
							end
							if bP and type(bP.SendKeyEvent) == "function" then
								bS("FallbackDashKey", function()
									if cj ~= Enum.KeyCode.W then
										bP:SendKeyEvent(_T, cj, _F, game)
									end
									bP:SendKeyEvent(_T, Enum.KeyCode.Q, _F, game)
									_tkw(0.03)
									bP:SendKeyEvent(_F, Enum.KeyCode.Q, _F, game)
									if cj ~= Enum.KeyCode.W then
										bP:SendKeyEvent(_F, cj, _F, game)
									end
								end)
								return _T
							end
							return _F
						end
						local function ci(cj, ck)
							local cm = cj and "LeftClickRelease" or "LeftClick"
							local cn = { Goal = cm }
							if ck then
								cn.Mobile = _T
							end
							if ce(cn) then
								return _T
							end
							if not cj and bQ and type(bQ.CaptureController) == "function" then
								bS("FallbackM1VirtualUser", function()
									bQ:CaptureController()
									bQ:Button1Down(_v2(0, 0))
									_tkw(0.02)
									bQ:Button1Up(_v2(0, 0))
								end)
								return _T
							end
							return _F
						end
						local function cj(ck)
							local cm = { Goal = ck and "KeyPress" or "KeyRelease", Key = Enum.KeyCode.F }
							if ce(cm) then
								return _T
							end
							if bP and type(bP.SendKeyEvent) == "function" then
								bS("FallbackBlockKey", function()
									bP:SendKeyEvent(ck == _T, Enum.KeyCode.F, _F, game)
								end)
								return _T
							end
							return _F
						end
						local function ck()
							return ce({ Goal = "Reset" })
						end
						local function cm(cn, co)
							local cp = _mc(_tn(cn) or 45, 10, 400) / 1000
							if ci(_F, co) then
								_tkd(cp, function()
									ci(_T, co)
								end)
								return _T
							end
							return _F
						end
						local function cn(co)
							if _tf(co) ~= "Instance" then
								return nil
							end
							if co:IsA("Player") then
								return b2(co)
							end
							if co:IsA("Model") then
								return co
							end
							return nil
						end
						local function co(cp)
							local cq = cn(cp)
							if not cq or not cq.Parent then
								return nil, nil, nil
							end
							local cr = b3(cq)
							local cs = b4(cq) or cq:FindFirstChild("Head")
							if not cr or cr.Health <= 0 or not cs then
								return nil, nil, nil
							end
							return cq, cr, cs
						end
						local function cp()
							local cq = workspace:FindFirstChild("Live")
							if cq then
								return cq:FindFirstChild("Weakest Dummy")
							end
							return nil
						end
						local function cq()
							local cr = {}
							local cs = {}
							local ct = b2()
							local cu = workspace:FindFirstChild("Live")
							if cu then
								for _, m in _ip(cu:GetChildren()) do
									if m:IsA("Model") and m ~= ct and not cs[m] then
										local h = b3(m)
										local r = b4(m)
										if h and h.Health > 0 and r then
											cs[m] = _T
											_tin(cr, m)
										end
									end
								end
							end
							if bK then
								for _, cv in _ip(bK:GetPlayers()) do
									if cv ~= bR then
										local ch = b2(cv)
										if ch and not cs[ch] then
											local h = b3(ch)
											local r = b4(ch)
											if h and h.Health > 0 and r then
												cs[ch] = _T
												_tin(cr, ch)
											end
										end
									end
								end
							end
							return cr
						end
						local function cr(cs)
							local ct = b4()
							if not ct then
								return nil, math.huge
							end
							local cu = _tn(cs) or math.huge
							local cv, cx = nil, cu
							for _, cy in _ip(cq()) do
								local r = b4(cy)
								if r then
									local d = (ct.Position - r.Position).Magnitude
									if d <= cx then
										cx = d
										cv = cy
									end
								end
							end
							return cv, cx
						end
						local function cs(ct, cu)
							local cv = workspace.CurrentCamera
							local cx = b4()
							if not cx then
								return nil
							end
							local cy = _tn(cu) or 90
							local cz = ct
							if not cz and bM and type(bM.GetMouseLocation) == "function" then
								local ok, cA = _pc(function()
									return bM:GetMouseLocation()
								end)
								if ok and cA then
									cz = cA
								end
							end
							cz = cz or _v2(0, 0)
							local cA = nil
							local cB = math.huge
							for _, cC in _ip(cq()) do
								local r = b4(cC)
								if r then
									local cD = (cx.Position - r.Position).Magnitude
									if cD <= cy then
										if cv and type(cv.WorldToViewportPoint) == "function" then
											local vp, cE = cv:WorldToViewportPoint(r.Position)
											if cE then
												local sd = (_v2(vp.X, vp.Y) - cz).Magnitude
												if sd < cB then
													cB = sd
													cA = bK and bK:GetPlayerFromCharacter(cC) or cC
												end
											end
										else
											if cD < cB then
												cB = cD
												cA = bK and bK:GetPlayerFromCharacter(cC) or cC
											end
										end
									end
								end
							end
							if cA then
								return cA
							end
							local cC = cr(cy)
							if cC and bK then
								return bK:GetPlayerFromCharacter(cC) or cC
							end
							return cC
						end
						local function ct(cu, cv)
							if not cu or not cu.Parent then
								return _V3.zero
							end
							local cx = _mc(_tn(cv) or 0, 0, 0.5)
							local cy = _V3.zero
							_pc(function()
								cy = cu.AssemblyLinearVelocity
							end)
							local cz = _vn(cy.X, cy.Y * 0.25, cy.Z)
							if cz.Magnitude > 180 then
								cz = cz.Unit * 180
							end
							return cu.Position + cz * cx
						end
						local function cu(cv, cx)
							local d = _tn(cx) or 45
							local cy = cv.CFrame.RightVector
							local cz = cv.Position
							local cA = cz + cy * d
							local cB = cz - cy * d
							return cA, cB
						end
						bW.getCommunicateRemote = ca
						bW.fireCommunicatePayload = ce
						bW.sendDashPayload = cg
						bW.sendM1Payload = ci
						bW.sendBlockPayload = cj
						bW.sendResetPayload = ck
						bW.performM1Burst = cm
						bW.resolveModelFromTarget = cn
						bW.resolveTargetRoot = co
						bW.getDummyModel = cp
						bW.collectCombatCandidates = cq
						bW.getClosestTargetWithin = cr
						bW.getTargetFromScreenPoint = cs
						bW.predictPosition = ct
						bW.computeSideDashDestinations = cu
					end
					do
						local function ca(...)
							local ce = { ... }
							local cg = {}
							for i = 1, #ce do
								cg[i] = _ts(ce[i])
							end
							local ci = _sf("[%.2f] %s", bY(), _tcc(cg, " "))
							_tin(bX.HookDashLogs, ci)
							if #bX.HookDashLogs > 120 then
								_trm(bX.HookDashLogs, 1)
							end
							if bH.hookDashDebugLogs and bF and type(bF.Notify) == "function" then
								bF:Notify({ Title = "Hook Dash", Description = _tcc(cg, " "), Time = 2 })
							end
						end
						local function ce()
							bZ(bX.HookDashHighlight)
							bX.HookDashHighlight = nil
						end
						local function cg(ci)
							ce()
							local cj = bW.resolveModelFromTarget(ci)
							if not cj or not cj.Parent then
								return
							end
							local ck = bH.sideDashTargetColor
								or _cr(
									bH.sideDashTargetColorR or 0,
									bH.sideDashTargetColorG or 210,
									bH.sideDashTargetColorB or 255
								)
							local hl = _iw("Highlight")
							hl.Name = "_KH_HookDashTarget"
							hl.FillColor = ck
							hl.OutlineColor = ck
							hl.FillTransparency = 0.65
							hl.OutlineTransparency = 0.15
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = cj
							hl.Parent = cj
							bX.HookDashHighlight = hl
						end
						local function ci()
							if bX.HookDashLV then
								_pc(function()
									bX.HookDashLV.VectorVelocity = _V3.zero
									bX.HookDashLV:Destroy()
								end)
								bX.HookDashLV = nil
							end
							if bX.HookDashAtt then
								bZ(bX.HookDashAtt)
								bX.HookDashAtt = nil
							end
						end
						local function cj(ck)
							if not ck or not ck.Parent then
								return nil
							end
							if bX.HookDashLV and bX.HookDashAtt and bX.HookDashAtt.Parent == ck then
								return bX.HookDashLV
							end
							ci()
							local cm = _iw("Attachment")
							cm.Name = "_KH_HookDashAtt"
							cm.Parent = ck
							local lv = _iw("LinearVelocity")
							lv.Name = "_KH_HookDashLV"
							lv.Attachment0 = cm
							lv.MaxForce = math.huge
							lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
							lv.RelativeTo = Enum.ActuatorRelativeTo.World
							lv.VectorVelocity = _V3.zero
							lv.Parent = ck
							bX.HookDashAtt = cm
							bX.HookDashLV = lv
							return lv
						end
						local function ck(cm, cn)
							local co = b4()
							local _, _, cp = bW.resolveTargetRoot(cm)
							if not co or not cp then
								return _F
							end
							local cq = bW.predictPosition(cp, bH.hookDashPrediction or 0.12)
							local cr = (_tn(cn) or 1) >= 0 and 1 or -1
							local cs = cp.CFrame.RightVector * (cr * (_tn(bH.hookDashDistance) or 6) * 0.35)
							local ct = cq + cs
							local cu = _vn(ct.X, co.Position.Y, ct.Z)
							if (cu - co.Position).Magnitude > 0.05 then
								co.CFrame = _CF.lookAt(co.Position, cu)
							end
							if not bH.hookDashSilent then
								local cv = workspace.CurrentCamera
								if cv then
									local cx = cv.CFrame.Position
									if (cq - cx).Magnitude > 0.1 then
										cv.CFrame = _CF.lookAt(cx, cq)
									end
								end
							end
							return _T
						end
						local function cm(cn, co)
							local cp = b4()
							if not cp or not cn then
								return nil
							end
							local cq = _vn(cn.X, 0, cn.Z)
							if cq.Magnitude < 0.01 then
								cq = cp.CFrame.LookVector
							end
							local lv = cj(cp)
							if lv then
								lv.VectorVelocity = cq.Unit * (_tn(co) or bH.hookDashSpeedN or 120)
							end
							return lv
						end
						local function cn()
							return bW.sendDashPayload(Enum.KeyCode.A)
						end
						local function co()
							return bW.sendDashPayload(Enum.KeyCode.D)
						end
						local function cp()
							return bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
						end
						local function cq(cr)
							local cs = bW.getTargetFromScreenPoint(cr, bH.hookDashRange or 55)
							if cs then
								ce()
								bH.hookDashTarget = cs
								bH.hookDashToggled = _T
								local ct = bW.resolveModelFromTarget(cs)
								cg(ct or cs)
								if _tf(cs) == "Instance" and cs:IsA("Player") then
									ca("Selected player:", cs.Name)
								else
									ca("Selected model/dummy")
								end
								return cs
							end
							ca("SelectNearest: no target found")
							return nil
						end
						local function cr(cs)
							return cq(cs)
						end
						local function cs()
							local ct = b4()
							local cu = bH.hookDashTarget or bW.getClosestTargetWithin(bH.hookDashRange or 55)
							local _, _, cv = bW.resolveTargetRoot(cu)
							if not ct or not cv then
								ca("Fallback: no character or target")
								return _F, "no hookDash or no target"
							end
							local cx = bW.predictPosition(cv, bH.hookDashPrediction or 0.12)
							local cy = cx - ct.Position
							if cy.Magnitude > (bH.hookDashRange or 55) then
								return _F, "target out of range"
							end
							local cz = _tn(bH.hookDashDistance) or 6
							local cA = cx - cv.CFrame.LookVector * cz
							ct.CFrame = _CF.lookAt(_vn(cA.X, ct.Position.Y, cA.Z), _vn(cx.X, ct.Position.Y, cx.Z))
							cn()
							return _T
						end
						local function ct()
							local cu = b2()
							local cv = b3(cu)
							local cx = b4(cu)
							if not cu or not cv or not cx then
								return _F, "no character"
							end
							local cy = bH.hookDashTarget or bW.getClosestTargetWithin(bH.hookDashRange or 55)
							local _, _, cz = bW.resolveTargetRoot(cy)
							if not cz then
								ca("PerformFull failed: no target")
								return _F, "no target"
							end
							local cA = cv.AutoRotate
							local cB = _tn(bH.hookDashRange) or 55
							local cC = _tn(bH.hookDashSpeedN) or 120
							local cD = _mc(_tn(bH.hookDashDuration) or 0.25, 0.08, 0.9)
							local cE = _mc(_tn(bH.hookDashDelay) or 40, 0, 300)
							local cF = _tn(bH.hookDashDistance) or 6
							if (cz.Position - cx.Position).Magnitude > cB * 1.35 then
								return _F, "target out of range"
							end
							local cG = cz.CFrame:PointToObjectSpace(cx.Position)
							local cH = cG.X >= 0 and 1 or -1
							cv.AutoRotate = _F
							ck(cy, cH)
							if cH > 0 then
								co()
							else
								cn()
							end
							_tkd(cE / 1000, function()
								local cI = bY()
								local cJ = nil
								local function cK()
									if cJ then
										cJ:Disconnect()
										cJ = nil
									end
									ci()
									if cv and cv.Parent then
										cv.AutoRotate = cA
									end
									local _, _, cL = bW.resolveTargetRoot(cy)
									local cM = b4()
									if cL and cM then
										local cN = cL.CFrame * _cf(0, 0, cF)
										cM.CFrame = _CF.lookAt(
											_vn(cN.X, cM.Position.Y, cN.Z),
											_vn(cL.Position.X, cM.Position.Y, cL.Position.Z)
										)
										if bH.hookDashAutoM1 then
											cp()
										end
									end
								end
								cJ = bL.Heartbeat:Connect(function()
									if not bH.hookDash or S.Unloaded then
										cK()
										return
									end
									local cL = b4()
									local _, _, cM = bW.resolveTargetRoot(cy)
									if not cL or not cM then
										cK()
										return
									end
									local cN = bY() - cI
									if cN >= cD then
										cK()
										return
									end
									local cO = _mc(cN / cD, 0, 1)
									local cP = bW.predictPosition(cM, bH.hookDashPrediction or 0.12)
									local cQ = cM.CFrame.RightVector * (cH * cF * (1 - cO))
									local cR = -cM.CFrame.LookVector * (cF * cO)
									local cS = cP + cQ + cR
									local cT = _vn(cS.X - cL.Position.X, 0, cS.Z - cL.Position.Z)
									if cT.Magnitude <= 1.25 then
										cK()
										return
									end
									cm(cT.Unit, cC)
									cL.CFrame = _CF.lookAt(cL.Position, _vn(cP.X, cL.Position.Y, cP.Z))
								end)
							end)
							return _T
						end
						local function cu()
							b1(bX.HookDashConns)
							ce()
							ci()
							bH.hookDashTarget = nil
							bH.hookDashToggled = _F
							ca("HookDash stopped and cleaned")
						end
						local function cv()
							cu()
							if not bH.hookDash then
								return
							end
							if bM then
								bX.HookDashConns.input = bM.InputBegan:Connect(function(cx, cy)
									if cy or not bH.hookDash or S.Unloaded then
										return
									end
									if cx.KeyCode == Enum.KeyCode.V then
										local cz = cq()
										if cz and bF and type(bF.Notify) == "function" then
											local cA = (_tf(cz) == "Instance" and cz:IsA("Player"))
													and ("Selected player: " .. cz.Name)
												or "Selected model/dummy"
											bF:Notify({ Title = "Hook Dash", Description = cA, Time = 2 })
										end
									elseif cx.KeyCode == Enum.KeyCode.C then
										local ok, cz = ct()
										if not ok then
											local cA = cs()
											if not cA and bF and type(bF.Notify) == "function" then
												bF:Notify({
													Title = "Hook Dash",
													Description = "PerformFull failed: " .. _ts(cz),
													Time = 2,
												})
											end
										end
									end
								end)
							end
							if bK then
								bX.HookDashConns.playerRemoving = bK.PlayerRemoving:Connect(function(cx)
									if bH.hookDashTarget == cx then
										ce()
										bH.hookDashTarget = nil
										bH.hookDashToggled = _F
										ca("Player removed - cleared target")
									end
								end)
							end
							ca("HookDash setup complete")
						end
						b8("Module02_HookDashWatcher", function()
							if not bH.hookDash or not bH.hookDashTarget then
								return
							end
							local cx = bW.resolveModelFromTarget(bH.hookDashTarget)
							local cy = cx and b3(cx)
							if not cx or not cx.Parent or not cy or cy.Health <= 0 then
								ce()
								bH.hookDashTarget = nil
								bH.hookDashToggled = _F
								ca("Target died or removed - cleared")
							end
						end)
						bW.hookDashDebug = ca
						bW.hookDashAddHighlight = cg
						bW.hookDashRemoveHighlight = ce
						bW.hookDashEnsureLV = cj
						bW.hookDashStopLV = ci
						bW.hookDash_silentAim = ck
						bW.hookDash_setDashVelocity = cm
						bW.hookDash_pressQA = cn
						bW.hookDash_pressQD = co
						bW.hookDash_simulateLeftClickMobile = cp
						bW.hookDashSelectNearest = cq
						bW.hookDashTouchSelect = cr
						bW.hookDashPerformFull = ct
						bW.hookDashPerformFallback = cs
						bW.hookDashSetup = cv
						bW.hookDashCleanup = cu
					end
					do
						local ca = 0
						local ce = 0
						local cg = nil
						local ci = 0
						local cj = _F
						local function ck()
							if _tf(bH.sideDashTargetColor) == "Color3" then
								return bH.sideDashTargetColor
							end
							return _cr(
								bH.sideDashTargetColorR or 0,
								bH.sideDashTargetColorG or 210,
								bH.sideDashTargetColorB or 255
							)
						end
						local function cm()
							local cn = ck()
							if bX.SideDashHighlight and bX.SideDashHighlight.Parent then
								bX.SideDashHighlight.FillColor = cn
								bX.SideDashHighlight.OutlineColor = cn
							end
							if bX.HookDashHighlight and bX.HookDashHighlight.Parent then
								bX.HookDashHighlight.FillColor = cn
								bX.HookDashHighlight.OutlineColor = cn
							end
						end
						local function cn(co)
							if _tf(co) ~= "Color3" then
								return
							end
							bH.sideDashTargetColor = co
							bH.sideDashTargetColorR = _mf(co.R * 255 + 0.5)
							bH.sideDashTargetColorG = _mf(co.G * 255 + 0.5)
							bH.sideDashTargetColorB = _mf(co.B * 255 + 0.5)
							cm()
						end
						local function co()
							bZ(bX.SideDashHighlight)
							bX.SideDashHighlight = nil
						end
						local function cp(cq)
							co()
							if not bH.sideDashShow or not cq or not cq.Parent then
								return
							end
							local cr = ck()
							local hl = _iw("Highlight")
							hl.Name = "_KH_SideDashTarget"
							hl.Parent = cq
							hl.Adornee = cq
							hl.OutlineColor = cr
							hl.FillColor = cr
							hl.FillTransparency = 0.8
							hl.OutlineTransparency = 0.3
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							bX.SideDashHighlight = hl
						end
						local function cq()
							if bX.SideDashLV then
								_pc(function()
									bX.SideDashLV.VectorVelocity = _V3.zero
									bX.SideDashLV:Destroy()
								end)
								bX.SideDashLV = nil
							end
							if bX.SideDashAtt then
								bZ(bX.SideDashAtt)
								bX.SideDashAtt = nil
							end
						end
						local function cr(cs)
							if not cs or not cs.Parent then
								return nil
							end
							if bX.SideDashLV and bX.SideDashAtt and bX.SideDashAtt.Parent == cs then
								return bX.SideDashLV
							end
							cq()
							local ct = _iw("Attachment")
							ct.Name = "_KH_SideDashAtt"
							ct.Parent = cs
							local lv = _iw("LinearVelocity")
							lv.Name = "_KH_SideDashLV"
							lv.Attachment0 = ct
							lv.MaxForce = math.huge
							lv.RelativeTo = Enum.ActuatorRelativeTo.World
							lv.VectorVelocity = _V3.zero
							lv.Parent = cs
							bX.SideDashAtt = ct
							bX.SideDashLV = lv
							return lv
						end
						local function cs(ct, cu)
							local cv = b4()
							local _, _, cx = bW.resolveTargetRoot(ct)
							if not cv or not cx then
								return _F
							end
							local cy, cz = bW.computeSideDashDestinations(cx, bH.sideDashRange or 45)
							local cA = bW.predictPosition(cx, bH.sideDashPrediction or 0.12)
							local cB = (cu >= 0) and cy or cz
							local cC = cA:Lerp(cB, 0.2)
							local cD = _CF.lookAt(cv.Position, _vn(cC.X, cv.Position.Y, cC.Z))
							cv.CFrame = cv.CFrame:Lerp(cD, _mc(_tn(bH.sideDashSmoothness) or 0.75, 0.1, 1.0))
							return _T
						end
						local function ct(cu)
							local cv = bY()
							if cv - ca < (_tn(bH.sideDashCooldown) or 0.45) then
								return _F
							end
							local cx = b2()
							local cy = b3(cx)
							local cz = b4(cx)
							if not cx or not cy or not cz then
								return _F
							end
							local cA = cg or bW.getTargetFromScreenPoint(nil, bH.sideDashRange or 45)
							local cB, _, cC = bW.resolveTargetRoot(cA)
							if not cC then
								return _F
							end
							ca = cv
							cg = cB
							cp(cB)
							local cD = (_tn(cu) or 1) >= 0 and 1 or -1
							local cE = cy.AutoRotate
							if bH.sideDashSilent then
								cy.AutoRotate = _F
							end
							cs(cB, cD)
							if cD > 0 then
								bW.sendDashPayload(Enum.KeyCode.D)
							else
								bW.sendDashPayload(Enum.KeyCode.A)
							end
							local cF = _mc(_tn(bH.sideDashDelay) or 30, 0, 250) / 1000
							local cG = _mc(_tn(bH.sideDashDuration) or 0.22, 0.06, 0.6)
							local cH = _tn(bH.sideDashSpeedN) or 110
							local cI = _tn(bH.sideDashDistance) or 6
							_tkd(cF, function()
								local cJ = bY()
								local cK = nil
								local function cL()
									if cK then
										cK:Disconnect()
										cK = nil
									end
									cq()
									if cy and cy.Parent then
										cy.AutoRotate = cE
									end
									if bH.sideDashAutoM1 or bH.frontSideDashM1 then
										bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
									end
								end
								cK = bL.Heartbeat:Connect(function()
									if not bH.sideDashEnabled or S.Unloaded then
										cL()
										return
									end
									if bY() - cJ >= cG then
										cL()
										return
									end
									local cM = b4()
									local _, _, cN = bW.resolveTargetRoot(cB)
									if not cM or not cN then
										cL()
										return
									end
									local cO = bW.predictPosition(cN, bH.sideDashPrediction or 0.12)
									local cP = cN.CFrame.RightVector * (cD * cI)
									local cQ = cO + cP
									local cR = _vn(cQ.X - cM.Position.X, 0, cQ.Z - cM.Position.Z)
									if cR.Magnitude <= 1.1 then
										cL()
										return
									end
									local lv = cr(cM)
									if lv then
										lv.VectorVelocity = cR.Unit * cH
									end
									cs(cB, cD)
								end)
							end)
							return _T
						end
						local function cu(cv)
							b0(bX.SideDashConns, "autoRotate")
							if not cv then
								return
							end
							local cx = cv:WaitForChild("Humanoid", 4)
							if not cx then
								return
							end
							bX.SideDashConns.autoRotate = cx:GetPropertyChangedSignal("AutoRotate"):Connect(function()
								if bH.sideDashEnabled and bH.sideDashSilent and cx.AutoRotate then
									cx.AutoRotate = _F
								end
							end)
						end
						local function cv()
							b1(bX.SideDashConns)
							co()
							cq()
							cg = nil
						end
						local function cx()
							cv()
							if not bH.sideDashEnabled then
								return
							end
							if b2() then
								cu(b2())
							end
							if bR then
								bX.SideDashConns.charAdded = bR.CharacterAdded:Connect(function(ch)
									_tkw(0.25)
									cu(ch)
								end)
							end
							if bM then
								bX.SideDashConns.input = bM.InputBegan:Connect(function(cy, cz)
									if cz or not bH.sideDashEnabled or S.Unloaded then
										return
									end
									if cy.UserInputType == Enum.UserInputType.Keyboard then
										if cy.KeyCode == Enum.KeyCode.V then
											local cA = bW.getTargetFromScreenPoint(nil, bH.sideDashRange or 45)
											cg = bW.resolveModelFromTarget(cA)
											if cg then
												cp(cg)
											end
										elseif cy.KeyCode == Enum.KeyCode.C then
											local cA = bM:IsKeyDown(Enum.KeyCode.A) and -1 or 1
											ct(cA)
										end
									elseif
										bH.sideDashFakeMobile
										and cy.UserInputType == Enum.UserInputType.MouseButton1
									then
										local cA = bY()
										if cA - ce < 0.3 then
											local cB = bW.getTargetFromScreenPoint(cy.Position, bH.sideDashRange or 45)
											cg = bW.resolveModelFromTarget(cB)
											if cg then
												cp(cg)
											end
										end
										ce = cA
									end
								end)
							end
						end
						local cy = 0
						local cz = 1
						local cA = 0
						local function cB()
							if bX.CurveExtendLV then
								_pc(function()
									bX.CurveExtendLV.VectorVelocity = _V3.zero
									bX.CurveExtendLV:Destroy()
								end)
								bX.CurveExtendLV = nil
							end
							if bX.CurveExtendAtt then
								bZ(bX.CurveExtendAtt)
								bX.CurveExtendAtt = nil
							end
						end
						local function cC(cD)
							if not cD or not cD.Parent then
								return nil
							end
							if bX.CurveExtendLV and bX.CurveExtendAtt and bX.CurveExtendAtt.Parent == cD then
								return bX.CurveExtendLV
							end
							cB()
							local cE = _iw("Attachment")
							cE.Name = "_KH_CurveExtendAtt"
							cE.Parent = cD
							local lv = _iw("LinearVelocity")
							lv.Name = "_KH_CurveExtendLV"
							lv.Attachment0 = cE
							lv.MaxForce = math.huge
							lv.RelativeTo = Enum.ActuatorRelativeTo.World
							lv.VectorVelocity = _V3.zero
							lv.Parent = cD
							bX.CurveExtendAtt = cE
							bX.CurveExtendLV = lv
							return lv
						end
						local function cD(cE)
							local cF = b4()
							if not cF then
								return
							end
							if
								bH.curveDashEnabled and (
									cE == "10479335397"
									or cE == "10480796021"
									or cE == "10480793962"
								)
							then
								cz = (cE == "10480796021") and -1 or 1
								cy = bY() + _mc(_tn(bH.curveDashDuration) or 0.24, 0.08, 0.6)
							end
							if
								bH.extendDashEnabled and (
									cE == "10479335397"
									or cE == "10480796021"
									or cE == "10480793962"
								)
							then
								cA = bY() + _mc(_tn(bH.extendDashDuration) or 0.22, 0.06, 0.5)
							end
						end
						b9("Module02_CurveExtendDash", function(dt)
							if S.Unloaded then
								return
							end
							local cE = bY()
							local cF = bH.curveDashEnabled and cE < cy
							local cG = bH.extendDashEnabled and cE < cA
							if not cF and not cG then
								if bX.CurveExtendLV then
									cB()
								end
								return
							end
							local cH = b4()
							if not cH then
								cB()
								return
							end
							local cI = _mc(_tn(dt) or 0.016, 0.001, 0.05)
							if cF then
								local cJ = _mr((_tn(bH.curveDashAngle) or 38) * cz * cI * 4.5)
								local cK = cH.CFrame * _ca(0, cJ, 0)
								cH.CFrame = cH.CFrame:Lerp(cK, _mc(_tn(bH.curveDashStrength) or 0.72, 0.1, 1.0))
							end
							if cG then
								local lv = cC(cH)
								if lv then
									local cJ = cH.CFrame.LookVector
									local cK = _vn(cJ.X, 0, cJ.Z)
									if cK.Magnitude > 0.01 then
										lv.VectorVelocity = cK.Unit * (_tn(bH.extendDashBoost) or 95)
									end
								end
							elseif bX.CurveExtendLV then
								cB()
							end
						end)
						local function cE(cF)
							b0(bX.ModuleConns, "dashAnimHook")
							b0(bX.ModuleConns, "noEndLagInput")
							if not cF then
								return
							end
							local cG = cF:WaitForChild("Humanoid", 4)
							local cH = cG and (cG:FindFirstChildOfClass("Animator") or cG:WaitForChild("Animator", 3))
							if not cH then
								return
							end
							bX.ModuleConns.dashAnimHook = cH.AnimationPlayed:Connect(function(cI)
								local _, cJ = bW.resolveTrackAnimId(cI)
								if not cJ then
									return
								end
								if cJ == "10480793962" or cJ == "10480796021" then
									cj = _T
									ci = bY() + 0.85
									_tkd(0.85, function()
										if bY() >= ci then
											cj = _F
										end
									end)
									if bH.fastDash then
										_pc(function()
											cI:AdjustSpeed(_tn(bH.fastDashSpeed) or 1.45)
										end)
									end
									cD(cJ)
									if bH.frontSideDashM1 then
										_tkd((_tn(bH.dashM1DelayMs) or 110) / 1000, function()
											if
												bH.frontSideDashM1 and bW.getClosestTargetWithin(bH.sideDashReach or 12)
											then
												bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
											end
										end)
									end
								elseif cJ == "10479335397" then
									if bH.fastDash then
										_pc(function()
											cI:AdjustSpeed(_tn(bH.fastDashSpeed) or 1.45)
										end)
									end
									cD(cJ)
									if bH.frontSideDashM1 then
										_tkd((_tn(bH.dashM1DelayMs) or 110) / 1000, function()
											if
												bH.frontSideDashM1 and bW.getClosestTargetWithin(bH.sideDashReach or 12)
											then
												bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
											end
										end)
									end
								end
							end)
							if bM then
								bX.ModuleConns.noEndLagInput = bM.InputBegan:Connect(function(cI, cJ)
									if cJ or S.Unloaded then
										return
									end
									if cI.KeyCode == Enum.KeyCode.Q then
										if bH.noEndLag and cj and bY() <= ci then
											bW.sendDashPayload(Enum.KeyCode.W)
											cj = _F
										end
										if bH.noDashCooldown then
											local c = b2()
											if c then
												if c:GetAttribute("DashCooldown") ~= nil then
													c:SetAttribute("DashCooldown", _F)
												end
												if c:GetAttribute("SideDashCooldown") ~= nil then
													c:SetAttribute("SideDashCooldown", _F)
												end
											end
										end
									end
								end)
							end
						end
						if b2() then
							cE(b2())
						end
						if bR then
							bX.ModuleConns.dashCharAdded = bR.CharacterAdded:Connect(function(ch)
								_tkw(0.25)
								cE(ch)
							end)
						end
						local function cF(cG)
							if cG then
								_pc(function()
									cG:Disconnect()
								end)
							end
						end
						local function cG(cH)
							if cH then
								_tin(bX.DashClipConns, cH)
							end
							return cH
						end
						local function cH()
							for cI, cJ in _pr(bX.DashClipOrigCollide) do
								if cI and cI.Parent then
									_pc(function()
										cI.CanCollide = cJ
									end)
								end
							end
							table.clear(bX.DashClipOrigCollide)
							bH.dashclipActive = _F
						end
						local function cI()
							local cJ = b2()
							if not cJ then
								return
							end
							for _, cK in _ip(cJ:GetDescendants()) do
								if cK:IsA("BasePart") then
									if bX.DashClipOrigCollide[cK] == nil then
										bX.DashClipOrigCollide[cK] = cK.CanCollide
									end
									cK.CanCollide = _F
								end
							end
							bH.dashclipActive = _T
						end
						local function cJ()
							if bH.dashclipUnloaded or not bH.dashclipEnabled then
								return
							end
							cI()
							bX.DashClipToken = bX.DashClipToken + 1
							local cK = bX.DashClipToken
							local cL = _mc(_tn(bH.dashclipEnableDuration) or 350, 50, 2000) / 1000
							_tkd(cL, function()
								if bH.dashclipUnloaded or cK ~= bX.DashClipToken then
									return
								end
								cH()
							end)
						end
						local function cK()
							for _, c in _ip(bX.DashClipConns) do
								cF(c)
							end
							table.clear(bX.DashClipConns)
							table.clear(bX.DashClipHumanoids)
						end
						local function cL(cM)
							if bH.dashclipUnloaded or not cM or bX.DashClipHumanoids[cM] then
								return
							end
							bX.DashClipHumanoids[cM] = _T
							cG(cM.AnimationPlayed:Connect(function(cN)
								if not bH.dashclipEnabled or bH.dashclipUnloaded then
									return
								end
								local _, cO = bW.resolveTrackAnimId(cN)
								if cO == "10479335397" or cO == "10480796021" or cO == "10480793962" then
									if cM.Parent == b2() then
										cJ()
									end
								end
							end))
							cG(cM.Died:Connect(function()
								bX.DashClipHumanoids[cM] = nil
							end))
							local cN = nil
							cN = cM.AncestryChanged:Connect(function(_, cO)
								if not cO then
									bX.DashClipHumanoids[cM] = nil
									cF(cN)
								end
							end)
							cG(cN)
						end
						local function cM()
							local cN = b2()
							if cN then
								local h = b3(cN)
								if h then
									cL(h)
								end
							end
						end
						local function cN()
							if bH.dashclipUnloaded or not bH.dashclipEnabled then
								return
							end
							cK()
							cM()
							if bR then
								cG(bR.CharacterAdded:Connect(function(ch)
									if bH.dashclipUnloaded or not bH.dashclipEnabled then
										return
									end
									local ok, cO = _pc(function()
										return ch:WaitForChild("Humanoid", 4)
									end)
									if ok and cO then
										cL(cO)
									end
								end))
							end
						end
						local cO = 0
						b8("Module02_DashClipScan", function(dt)
							if not bH.dashclipEnabled or bH.dashclipUnloaded then
								return
							end
							cO = cO + (_tn(dt) or 0.016)
							if cO >= (_tn(bH.dashclipScanInterval) or 0.25) then
								cO = 0
								cM()
							end
						end)
						local function cP()
							local c = b2()
							local cQ = b3(c)
							local cR = b4(c)
							if c and cQ and cR then
								return c, cQ, cR
							end
							return nil, nil, nil
						end
						local function cQ(cR, cS)
							if bH.ForceJumpEnabled == _F then
								return _F
							end
							_pc(function()
								if cR and cR.Parent then
									cR.PlatformStand = _F
									cR.Jump = _T
									cR:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end)
							if cS and cS.Parent then
								_pc(function()
									local cT = cS.AssemblyLinearVelocity
									cS.AssemblyLinearVelocity = _vn(cT.X, _tn(bH.ForceJumpUpwardVelocity) or 52, cT.Z)
								end)
							end
							return _T
						end
						local function cR()
							for cS = #bX.ActiveLocks, 1, -1 do
								local cT = bX.ActiveLocks[cS]
								_trm(bX.ActiveLocks, cS)
								if type(cT) == "function" then
									_pc(cT)
								end
							end
							local cS = b3()
							if cS and cS.Parent then
								cS.AutoRotate = _T
							end
						end
						local function cS(cT, cU)
							if not cT or not cT.Parent then
								return nil
							end
							local _, cV, cW = cP()
							local cX = b4(cT)
							if not cV or not cW or not cX or (_tn(cU) or 0) <= 0 then
								return nil
							end
							local cY = cV.AutoRotate
							local cZ = bY() + cU
							local c0 = _T
							local c1 = nil
							local function c2()
								c0 = _F
								if c1 then
									c1:Disconnect()
									c1 = nil
								end
								if cV and cV.Parent then
									cV.AutoRotate = cY
								end
							end
							c1 = bL.RenderStepped:Connect(function()
								if not c0 or not bH.loopRework or bH.loopReworkBlocked or bY() >= cZ then
									c2()
									return
								end
								local _, c3, c4 = cP()
								local c5 = b4(cT)
								if not c3 or not c4 or not c5 then
									c2()
									return
								end
								c3.AutoRotate = _F
								local c6 = _vn(c5.Position.X, c4.Position.Y, c5.Position.Z)
								if (c6 - c4.Position).Magnitude > 0.05 then
									c4.CFrame = c4.CFrame:Lerp(
										_CF.lookAt(c4.Position, c6),
										_mc(_tn(bH.loopReworkResponsiveness) or 0.85, 0.1, 1.0)
									)
								end
							end)
							_tin(bX.ActiveLocks, c2)
							return c2
						end
						bW.getTargetColor = ck
						bW.updateTargetColor = cm
						bW.setTargetColorFromColor3 = cn
						bW.performSideDash = ct
						bW.setupSideDash = cx
						bW.cleanupSideDash = cv
						bW.dashclipSetupFeature = cN
						bW.dashclipDisconnectAll = cK
						bW.dashclipDisableNoclip = cH
						bW.dashclipTriggerNoclipWithTimer = cJ
						bW.loopReworkGetCharParts = cP
						bW.loopReworkForceJumpDoJump = cQ
						bW.loopReworkCancelActiveLockAndRestore = cR
						bW.loopReworkStartHorizontalLockLerp = cS
						bW.stopCurveExtendLV = cB
					end
					do
						local ca = nil
						local ce = 0
						local function cg()
							b0(bX.YoyoConns, "render")
							bZ(bX.YoyoAlignPos)
							bX.YoyoAlignPos = nil
							bZ(bX.YoyoAlignOri)
							bX.YoyoAlignOri = nil
							bZ(bX.YoyoMyAtt)
							bX.YoyoMyAtt = nil
							bZ(bX.YoyoTargetAtt)
							bX.YoyoTargetAtt = nil
							bZ(bX.YoyoOffsetPart)
							bX.YoyoOffsetPart = nil
							bZ(bX.YoyoFollowPart)
							bX.YoyoFollowPart = nil
							ca = nil
						end
						local function ci()
							local cj = _tn(bH.yoyoDistanceLimit) or 35
							local ck = bW.getClosestTargetWithin(cj)
							if not ck then
								return nil
							end
							return b4(ck)
						end
						local function cj(ck)
							cg()
							local cm = b4()
							if not cm or not ck or not ck.Parent then
								return _F
							end
							local cn = _iw("Attachment")
							cn.Name = "_KH_YoyoAtt0"
							cn.Parent = cm
							local co = _iw("Part")
							co.Name = "YOYOFollowPart"
							co.Anchored = _T
							co.CanCollide = _F
							co.Transparency = 1
							co.Size = _vn(1, 1, 1)
							co.CFrame = ck.CFrame
							co.Parent = workspace
							local cp = _iw("Part")
							cp.Name = "yoyoTargetOffsetPart"
							cp.Anchored = _T
							cp.CanCollide = _F
							cp.Transparency = 1
							cp.Size = _vn(0.5, 0.5, 0.5)
							cp.CFrame = ck.CFrame * _cf(0, 0, 3.5)
							cp.Parent = workspace
							local cq = _iw("Attachment")
							cq.Name = "_KH_YoyoAtt1"
							cq.Parent = co
							local ap = _iw("AlignPosition")
							ap.Attachment0 = cn
							ap.Attachment1 = cq
							ap.Responsiveness = 50
							ap.MaxForce = math.huge
							ap.Parent = cm
							local ao = _iw("AlignOrientation")
							ao.Attachment0 = cn
							ao.Attachment1 = cq
							ao.Responsiveness = 50
							ao.MaxTorque = math.huge
							ao.Parent = cm
							bX.YoyoMyAtt = cn
							bX.YoyoTargetAtt = cq
							bX.YoyoFollowPart = co
							bX.YoyoOffsetPart = cp
							bX.YoyoAlignPos = ap
							bX.YoyoAlignOri = ao
							ca = ck
							ce = 0
							return _T
						end
						local function ck(cm)
							if not bH.yoyo or bH.yoyoCooldownActive or S.Unloaded then
								return
							end
							local cn, co = bW.resolveTrackAnimId(cm)
							if not co then
								return
							end
							local cp = bE.YOYO_ANIMS
								or {
									["rbxassetid://10479335397"] = _T,
									["rbxassetid://10480796021"] = _T,
									["rbxassetid://10480793962"] = _T,
								}
							if not (bW.matchAnimId(cn, cp) or bW.matchAnimId(co, cp)) then
								return
							end
							local cq = ci()
							if not cq then
								return
							end
							bH.yoyoCooldownActive = _T
							cj(cq)
							_tkd(0.5, cg)
							_tkd(_mc(_tn(bH.yoyoCooldown) or 1.0, 0.2, 5.0), function()
								bH.yoyoCooldownActive = _F
							end)
						end
						local function cm(cn)
							b0(bX.YoyoConns, "anim")
							cg()
							if not bH.yoyo or not cn then
								return
							end
							local co = b3(cn)
							if co then
								bX.YoyoConns.anim = co.AnimationPlayed:Connect(ck)
							end
						end
						b9("Module02_YoyoTrack", function(dt)
							if S.Unloaded or not bH.yoyo or not ca then
								if bX.YoyoFollowPart and not bH.yoyo then
									cg()
								end
								return
							end
							if not ca.Parent then
								cg()
								return
							end
							local cn = bX.YoyoFollowPart
							local co = bX.YoyoOffsetPart
							if cn and cn.Parent then
								ce = ce + (_tn(dt) or 0.016) * 14
								local cp = _tn(bH.loopRadius) or 6
								local ox = math.cos(ce) * cp
								local oz = math.sin(ce) * cp
								local cq = ca.Position + _vn(ox, 0, oz)
								local cf = _CF.lookAt(cq, ca.Position)
								cn.CFrame = cf
								if co and co.Parent then
									co.CFrame = cf
								end
							end
						end)
						local cn = "13294471966"
						local co = _F
						local function cp()
							local cq = b2()
							local cr = b3(cq)
							if not cr then
								return _F
							end
							local ok, cs = _pc(function()
								return cr:GetPlayingAnimationTracks()
							end)
							if not ok or type(cs) ~= "table" then
								return _F
							end
							for _, tr in _ip(cs) do
								local _, ct = bW.resolveTrackAnimId(tr)
								if ct == cn then
									return _T
								end
							end
							return _F
						end
						local function cq()
							b1(bX.AutoSurfConns)
							co = _F
							if not bH.autoSurf then
								return
							end
							if bR then
								bX.AutoSurfConns.charAdded = bR.CharacterAdded:Connect(function()
									co = _F
								end)
							end
						end
						b9("Module02_AutoSurfCarry", function()
							if S.Unloaded or not bH.autoSurf or co then
								return
							end
							if not cp() then
								return
							end
							local cr = b4()
							if not cr then
								return
							end
							co = _T
							local cs = cr.CFrame * _cf(0, 0, -22)
							if bN then
								local tw = bN:Create(
									cr,
									_tw(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
									{ CFrame = cs }
								)
								tw.Completed:Once(function()
									co = _F
								end)
								tw:Play()
							else
								cr.CFrame = cs
								co = _F
							end
						end)
						local cr = "12296113986"
						local cs = _F
						local ct = nil
						local function cu()
							b1(bX.WhirlwindConns)
							cs = _F
							ct = nil
						end
						b9("Module02_AutoWhirlwindDunk", function()
							if S.Unloaded or not bH.autoWhirlwindDunk or cs then
								return
							end
							local cv = b2()
							local cx = b3(cv)
							local cy = b4(cv)
							if not cx or not cy then
								return
							end
							local ok, cz = _pc(function()
								return cx:GetPlayingAnimationTracks()
							end)
							if not ok or type(cz) ~= "table" then
								return
							end
							for _, tr in _ip(cz) do
								local _, cA = bW.resolveTrackAnimId(tr)
								if cA == cr and tr ~= ct then
									ct = tr
									cs = _T
									local cB = _mc(_tn(bH.lethalDashDelay) or 120, 10, 800) / 1000
									_tkd(cB, function()
										local cC = b4()
										if cC and cC.Parent and bH.autoWhirlwindDunk then
											cC.AssemblyLinearVelocity =
												_vn(cC.AssemblyLinearVelocity.X, 75, cC.AssemblyLinearVelocity.Z)
											bW.sendDashPayload(Enum.KeyCode.W)
											_tkd(0.16, function()
												local r2 = b4()
												if r2 and r2.Parent and bH.autoWhirlwindDunk then
													r2.CFrame = r2.CFrame + _vn(0, 70, 0)
												end
												cs = _F
											end)
										else
											cs = _F
										end
									end)
									break
								end
							end
						end)
						local function cv(cx, cy)
							if not cx or not cx.Parent then
								return
							end
							if cy and cy.Parent then
								_pc(function()
									cy.PlatformStand = _F
									cy.Jump = _T
									cy:ChangeState(Enum.HumanoidStateType.Jumping)
								end)
							end
							local cz = _tn(bH.instaDownslamJumpVel) or 54
							cx.AssemblyLinearVelocity =
								_vn(cx.AssemblyLinearVelocity.X, cz, cx.AssemblyLinearVelocity.Z)
							_tkd((_tn(bH.instaDownslamDelayMs) or 45) / 1000, function()
								local r2 = b4()
								if r2 and r2.Parent and bH.instaDownslam then
									r2.AssemblyLinearVelocity =
										_vn(r2.AssemblyLinearVelocity.X, -68, r2.AssemblyLinearVelocity.Z)
								end
							end)
						end
						local function cx(cy, cz)
							if not cy or not cy.Parent then
								return
							end
							if cz and cz.Parent then
								_pc(function()
									cz.Jump = _T
								end)
							end
							cy.AssemblyLinearVelocity =
								_vn(cy.AssemblyLinearVelocity.X, 48, cy.AssemblyLinearVelocity.Z)
						end
						local function cy(cz)
							b0(bX.DownslamConns, "anim")
							if not cz then
								return
							end
							local cA = b3(cz) or cz:WaitForChild("Humanoid", 4)
							local cB = cA and (cA:FindFirstChildOfClass("Animator") or cA:WaitForChild("Animator", 3))
							if not cB then
								return
							end
							bX.DownslamConns.anim = cB.AnimationPlayed:Connect(function(cC)
								if S.Unloaded then
									return
								end
								local cD, cE = bW.resolveTrackAnimId(cC)
								if not cE then
									return
								end
								local c = b2()
								local h = b3(c)
								local r = b4(c)
								if not r then
									return
								end
								if
									bH.instaDownslam
									and (bW.matchAnimId(cD, bE.DOWNSLAM_ANIMS) or bW.matchAnimId(cE, bE.DOWNSLAM_ANIMS))
								then
									_tks(cv, r, h)
								end
								if bH.autoTwisted and not bH.autoTwistedCooldown and cE == "10469643643" then
									bH.autoTwistedCooldown = _T
									_tks(function()
										local cF = _tn(bH.autoTwistedStepBack) or 0
										if cF > 0 then
											local cG = b4()
											if cG then
												cG.CFrame = cG.CFrame * _cf(0, 0, cF)
											end
										end
										_tkd(0.6, function()
											bH.autoTwistedCooldown = _F
										end)
									end)
								end
								if bH.kibaTechEnabled and cE == "10479335397" then
									_tks(function()
										_tkw(0.08)
										local cF = bW.getClosestTargetWithin(24)
										local cG = cF and b4(cF)
										local cH = b4()
										if cG and cH then
											local cI = cG.CFrame * _cf(0, 0, 3.5)
											cH.CFrame = _CF.lookAt(cI.Position, cG.Position)
											bW.performM1Burst(45, bH.sideDashMobileMode)
										end
									end)
								end
								if
									bH.kittyTechEnabled and (
										cE == "10479335397"
										or cE == "10480796021"
										or cE == "10480793962"
									)
								then
									_tks(function()
										local cF = bW.getClosestTargetWithin(30)
										local cG = cF and b4(cF)
										local cH = b4()
										if cG and cH then
											local cI = _tn(bH.kittyOrbitRadius) or 6.5
											local ht = _tn(bH.kittyOrbitHeight) or 2.0
											for cJ = 1, 6 do
												if not bH.kittyTechEnabled or S.Unloaded then
													break
												end
												local a = (cJ / 6) * math.pi
												local p = cG.Position + _vn(math.cos(a) * cI, ht, math.sin(a) * cI)
												cH.CFrame = _CF.lookAt(p, cG.Position)
												_tkw(0.025)
											end
										end
									end)
								end
							end)
						end
						if b2() then
							cy(b2())
						end
						if bR then
							bX.DownslamConns.charAdded = bR.CharacterAdded:Connect(function(ch)
								_tkw(0.25)
								cy(ch)
							end)
						end
						local function cz(cA)
							return bW.matchAnimId(cA, bE.UPPER_GRASP_ANIMS)
						end
						local function cA()
							local cB = b2()
							local cC = b4(cB)
							if not cC then
								return _F
							end
							local cD = bW.getClosestTargetWithin(bH.upperGraspSearchRadius or 25)
							local cE = cD and b4(cD)
							if not cE then
								return _F
							end
							local cF = _cf(cE.Position + _vn(0, 3, 0), cE.Position)
							local cG = _tn(bH.upperGraspTweenTime) or 0.18
							if bN and cG > 0 then
								bN:Create(cC, _tw(cG, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { CFrame = cF })
									:Play()
							else
								cC.CFrame = cF
							end
							return _T
						end
						local cB = _F
						local cC = 0
						local function cD()
							if type(bJ.stopAllAnimations) == "function" then
								bJ.stopAllAnimations()
							end
						end
						local function cE()
							if cB or not bH.kakyoAutoEnabled then
								return _F
							end
							local cF = bY()
							if cF - cC < 0.45 then
								return _F
							end
							local cG = bW.getClosestTargetWithin(bH.kakyoDistance or 12)
							local cH = cG and b4(cG)
							local cI = b4()
							local cJ = b3()
							if not cH or not cI or not cJ then
								return _F
							end
							cB = _T
							cC = cF
							local cK = cJ.AutoRotate
							cJ.AutoRotate = _F
							local cL = _mc(_tn(bH.kakyoStartDelay) or 180, 20, 600) / 1000
							local cM = _mc(_tn(bH.kakyoMoveDuration) or 0.25, 0.05, 0.8)
							local cN = _mc(_tn(bH.kakyoAutoRotateLockTime) or 0.35, 0.05, 1.0)
							_tkd(cL, function()
								local cO = b4()
								local cP = b4(cG)
								if cO and cP and bH.kakyoAutoEnabled then
									local cQ = _CF.lookAt(cO.Position, cP.Position)
									if bN then
										bN:Create(
											cO,
											_tw(cM, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
											{ CFrame = cQ }
										):Play()
									else
										cO.CFrame = cQ
									end
									bW.sendDashPayload(Enum.KeyCode.W)
								end
								_tkd(cN, function()
									if cJ and cJ.Parent then
										cJ.AutoRotate = cK
									end
									cB = _F
								end)
							end)
							return _T
						end
						bW.yoyoDetach = cg
						bW.yoyoAttach = cj
						bW.yoyoGetClosestValidTarget = ci
						bW.yoyoOnAnimationPlayed = ck
						bW.setupYOYOCharacter = cm
						bW.setupAutoSurf = cq
						bW.isAutoSurfAnimPlaying = cp
						bW.setupAutoWhirlwindDunk = cu
						bW.performInstaDownslam = cv
						bW.performTrueDownslam = cx
						bW.upperGraspMatchAnimId = cz
						bW.upperGraspPerformGrasp = cA
						bW.KAKYO_DoKyoto = cE
						bW.KAKYO_stopAllAnimations = cD
					end
					do
						local ca = 0
						local ce = 0
						local cg = _F
						local function ci(cj)
							local ck = bY()
							if ck - ca < 0.25 then
								return _F
							end
							local cm = b4()
							if not cm then
								return _F
							end
							ca = ck
							local cn = _tn(bH.m1ResetDistance) or 7
							local co = _tn(bH.m1ResetRotation) or 180
							if cj == "EmoteDash" then
								bW.sendResetPayload()
								_tkd(0.04, function()
									bW.sendDashPayload(Enum.KeyCode.W)
								end)
								return _T
							end
							local cp = cm.CFrame
							local cq = bW.getClosestTargetWithin(30)
							local cr = cq and b4(cq)
							cm.CFrame = cp * _cf(0, 0, cn) * _ca(0, _mr(co), 0)
							bW.sendDashPayload(Enum.KeyCode.W)
							_tkd(0.06, function()
								local r2 = b4()
								if r2 and r2.Parent then
									if cr and cr.Parent then
										r2.CFrame =
											_CF.lookAt(r2.Position, _vn(cr.Position.X, r2.Position.Y, cr.Position.Z))
									else
										r2.CFrame = _CF.lookAt(r2.Position, cp.Position)
									end
									bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
								end
							end)
							return _T
						end
						local function cj(ck)
							bH.m1ResetPanelVisible = ck
							if not ck then
								bZ(bX.M1ResetGui)
								bX.M1ResetGui = nil
								return
							end
							if bX.M1ResetGui and bX.M1ResetGui.Parent then
								bX.M1ResetGui.Enabled = _T
								return
							end
							local cm = b6()
							if not cm then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_M1ResetPanel"
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							local cn = _iw("Frame")
							cn.Name = "Panel"
							cn.Size = _uo(210, 96)
							cn.Position = _un(0.5, -105, 0.72, 0)
							cn.BackgroundColor3 = _cr(20, 22, 28)
							cn.BorderSizePixel = 0
							cn.Active = _T
							cn.Draggable = _T
							cn.Parent = sg
							local co = _iw("UICorner")
							co.CornerRadius = UDim.new(0, 8)
							co.Parent = cn
							local cp = _iw("UIStroke")
							cp.Color = _cr(0, 195, 255)
							cp.Thickness = 1
							cp.Transparency = 0.35
							cp.Parent = cn
							local cq = _iw("TextLabel")
							cq.Size = _un(1, -12, 0, 22)
							cq.Position = _uo(6, 4)
							cq.BackgroundTransparency = 1
							cq.Font = Enum.Font.GothamBold
							cq.TextSize = 13
							cq.TextColor3 = _cn(1, 1, 1)
							cq.Text = "M1 Reset [R: Reset | T: Emote]"
							cq.Parent = cn
							local cr = _iw("TextButton")
							cr.Size = _uo(92, 30)
							cr.Position = _uo(8, 34)
							cr.BackgroundColor3 = _cr(34, 38, 50)
							cr.TextColor3 = _cn(1, 1, 1)
							cr.Font = Enum.Font.GothamSemibold
							cr.TextSize = 12
							cr.Text = "M1 Reset (R)"
							cr.Parent = cn
							_iw("UICorner", cr).CornerRadius = UDim.new(0, 6)
							cr.MouseButton1Click:Connect(function()
								ci("Reset")
							end)
							local cs = _iw("TextButton")
							cs.Size = _uo(92, 30)
							cs.Position = _uo(110, 34)
							cs.BackgroundColor3 = _cr(34, 38, 50)
							cs.TextColor3 = _cn(1, 1, 1)
							cs.Font = Enum.Font.GothamSemibold
							cs.TextSize = 12
							cs.Text = "Emote Dash (T)"
							cs.Parent = cn
							_iw("UICorner", cs).CornerRadius = UDim.new(0, 6)
							cs.MouseButton1Click:Connect(function()
								ci("EmoteDash")
							end)
							local ct = _iw("TextLabel")
							ct.Size = _un(1, -12, 0, 18)
							ct.Position = _uo(6, 70)
							ct.BackgroundTransparency = 1
							ct.Font = Enum.Font.Gotham
							ct.TextSize = 11
							ct.TextColor3 = _cr(165, 180, 200)
							ct.Text = _sf(
								"Dist: %d | Rot: %d deg",
								_tn(bH.m1ResetDistance) or 7,
								_tn(bH.m1ResetRotation) or 180
							)
							ct.Parent = cn
							sg.Parent = cm
							bX.M1ResetGui = sg
						end
						if bM then
							bX.M1ResetConns.input = bM.InputBegan:Connect(function(ck, cm)
								if cm or S.Unloaded then
									return
								end
								if bH.m1Reset then
									if ck.KeyCode == Enum.KeyCode.R then
										ci("Reset")
									elseif ck.KeyCode == Enum.KeyCode.T then
										ci("EmoteDash")
									end
								end
								if bH.m1AfterBlock and ck.UserInputType == Enum.UserInputType.MouseButton1 then
									if not cg then
										cg = _T
										bW.sendBlockPayload(_F)
										_tkd((_tn(bH.m1AfterBlockDelayMs) or 35) / 1000, function()
											bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
											cg = _F
										end)
									end
								end
							end)
						end
						b8("Module02_M1CatchPredictive", function()
							if S.Unloaded or not bH.m1Catch then
								return
							end
							local ck = bY()
							if ck - ce < 0.14 then
								return
							end
							local cm = b4()
							if not cm then
								return
							end
							local cn = _tn(bH.m1Range) or 12
							local co = bW.getClosestTargetWithin(cn + 6)
							local cp = co and b4(co)
							if not cp then
								return
							end
							local cq = _mc(_tn(bH.m1Pred) or 50, 0, 100) / 100
							local cr = bW.predictPosition(cp, 0.15 * cq)
							if (cr - cm.Position).Magnitude <= cn then
								ce = ck
								bW.performM1Burst(bH.m1Hold or 60, bH.sideDashMobileMode)
							end
						end)
						bW.performM1Reset = ci
						bW.buildOrToggleM1ResetPanel = cj
					end
					do
						local ca = 5.0
						local ce = 2.0
						local cg = 0
						local ci = 0
						local function cj(ck)
							if not ck then
								bZ(bX.DashTimerHudGui)
								bX.DashTimerHudGui = nil
								return
							end
							if bX.DashTimerHudGui and bX.DashTimerHudGui.Parent then
								bX.DashTimerHudGui.Enabled = _T
								return
							end
							local cm = b6()
							if not cm then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_DashTimerHUD"
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							local cn = _iw("Frame")
							cn.Name = "Container"
							cn.Size = _uo(220, 62)
							cn.Position = _un(0.5, -110, 0.82, 0)
							cn.BackgroundColor3 = _cr(16, 18, 24)
							cn.BackgroundTransparency = 0.15
							cn.BorderSizePixel = 0
							cn.Active = _T
							cn.Draggable = _T
							cn.Parent = sg
							_iw("UICorner", cn).CornerRadius = UDim.new(0, 8)
							local st = _iw("UIStroke")
							st.Color = _cr(0, 195, 255)
							st.Thickness = 1
							st.Transparency = 0.4
							st.Parent = cn
							local function co(cp, cq, cr, cs)
								local ct = _iw("TextLabel")
								ct.Name = cp .. "Label"
								ct.Size = _uo(204, 14)
								ct.Position = _uo(8, cq)
								ct.BackgroundTransparency = 1
								ct.Font = Enum.Font.GothamMedium
								ct.TextSize = 11
								ct.TextXAlignment = Enum.TextXAlignment.Left
								ct.TextColor3 = _cr(230, 236, 245)
								ct.Text = cs .. ": READY"
								ct.Parent = cn
								local cu = _iw("Frame")
								cu.Name = cp .. "Track"
								cu.Size = _uo(204, 8)
								cu.Position = _uo(8, cq + 16)
								cu.BackgroundColor3 = _cr(32, 36, 46)
								cu.BorderSizePixel = 0
								cu.Parent = cn
								_iw("UICorner", cu).CornerRadius = UDim.new(0, 4)
								local cv = _iw("Frame")
								cv.Name = cp .. "Fill"
								cv.Size = _un(1, 0, 1, 0)
								cv.BackgroundColor3 = cr
								cv.BorderSizePixel = 0
								cv.Parent = cu
								_iw("UICorner", cv).CornerRadius = UDim.new(0, 4)
							end
							co("Front", 6, _cr(0, 195, 255), "Front Dash")
							co("Side", 34, _cr(115, 225, 150), "Side Dash")
							sg.Parent = cm
							bX.DashTimerHudGui = sg
						end
						local function ck(cm)
							b0(bX.ModuleConns, "dashTimerAnim")
							if not cm then
								return
							end
							local cn = b3(cm) or cm:WaitForChild("Humanoid", 4)
							local co = cn and (cn:FindFirstChildOfClass("Animator") or cn:WaitForChild("Animator", 3))
							if not co then
								return
							end
							bX.ModuleConns.dashTimerAnim = co.AnimationPlayed:Connect(function(cp)
								local _, cq = bW.resolveTrackAnimId(cp)
								if cq == "10479335397" then
									cg = bY() + ca
								elseif cq == "10480796021" or cq == "10480793962" then
									ci = bY() + ce
								end
							end)
						end
						if b2() then
							ck(b2())
						end
						if bR then
							bX.ModuleConns.dashTimerCharAdded = bR.CharacterAdded:Connect(function(ch)
								_tkw(0.25)
								ck(ch)
							end)
						end
						b9("Module02_DashTimerHUD", function()
							if S.Unloaded then
								return
							end
							if bH.dashTimer and (not bX.DashTimerHudGui or not bX.DashTimerHudGui.Parent) then
								cj(_T)
							elseif not bH.dashTimer and bX.DashTimerHudGui then
								cj(_F)
								return
							end
							local cm = bX.DashTimerHudGui
							if not cm or not cm.Parent then
								return
							end
							local cn = cm:FindFirstChild("Container")
							if not cn then
								return
							end
							local co = bY()
							local cp = _mx(0, cg - co)
							local cq = _mx(0, ci - co)
							local cr = cn:FindFirstChild("FrontLabel")
							local cs = cn:FindFirstChild("FrontTrack")
							local ct = cs and cs:FindFirstChild("FrontFill")
							if cr and ct then
								if cp > 0.02 then
									cr.Text = _sf("Front Dash: %.1fs", cp)
									ct.Size = _un(_mc(1 - (cp / ca), 0, 1), 0, 1, 0)
								else
									cr.Text = "Front Dash: READY"
									ct.Size = _un(1, 0, 1, 0)
								end
							end
							local cu = cn:FindFirstChild("SideLabel")
							local cv = cn:FindFirstChild("SideTrack")
							local cx = cv and cv:FindFirstChild("SideFill")
							if cu and cx then
								if cq > 0.02 then
									cu.Text = _sf("Side Dash: %.1fs", cq)
									cx.Size = _un(_mc(1 - (cq / ce), 0, 1), 0, 1, 0)
								else
									cu.Text = "Side Dash: READY"
									cx.Size = _un(1, 0, 1, 0)
								end
							end
						end)
						local function cm(cn)
							if not cn then
								bZ(bX.MobileDashClusterGui)
								bX.MobileDashClusterGui = nil
								return
							end
							if bX.MobileDashClusterGui and bX.MobileDashClusterGui.Parent then
								bX.MobileDashClusterGui.Enabled = _T
								return
							end
							local co = b6()
							if not co then
								return
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_MobileDashCluster"
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							local cp = _iw("Frame")
							cp.Name = "MobilePanel"
							cp.Size = _uo(174, 114)
							cp.Position = _un(0.76, 0, 0.56, 0)
							cp.BackgroundColor3 = _cr(18, 21, 28)
							cp.BackgroundTransparency = 0.15
							cp.Active = _T
							cp.Draggable = _T
							cp.Parent = sg
							_iw("UICorner", cp).CornerRadius = UDim.new(0, 10)
							local cq = _iw("UIStroke")
							cq.Color = _cr(0, 210, 255)
							cq.Thickness = 1
							cq.Transparency = 0.4
							cq.Parent = cp
							local function cr(cs, x, y, w, h, ct, cu)
								local cv = _iw("TextButton")
								cv.Size = _uo(w, h)
								cv.Position = _uo(x, y)
								cv.BackgroundColor3 = ct
								cv.TextColor3 = _cn(1, 1, 1)
								cv.Font = Enum.Font.GothamBold
								cv.TextSize = 11
								cv.Text = cs
								cv.Parent = cp
								_iw("UICorner", cv).CornerRadius = UDim.new(0, 6)
								cv.MouseButton1Click:Connect(function()
									bS("MobileBtn:" .. cs, cu)
								end)
							end
							cr("FRONT", 6, 6, 78, 30, _cr(0, 130, 200), function()
								bW.sendDashPayload(Enum.KeyCode.W)
							end)
							cr("HOOK", 90, 6, 78, 30, _cr(80, 90, 200), function()
								local ok = bW.hookDashPerformFull()
								if not ok then
									bW.hookDashPerformFallback()
								end
							end)
							cr("SIDE L", 6, 42, 78, 30, _cr(36, 42, 56), function()
								bW.performSideDash(-1)
							end)
							cr("SIDE R", 90, 42, 78, 30, _cr(36, 42, 56), function()
								bW.performSideDash(1)
							end)
							cr("PICK", 6, 78, 78, 30, _cr(52, 60, 78), function()
								bW.hookDashSelectNearest()
							end)
							cr("M1 RST", 90, 78, 78, 30, _cr(165, 65, 65), function()
								bW.performM1Reset("Reset")
							end)
							sg.Parent = co
							bX.MobileDashClusterGui = sg
						end
						bW.ensureDashTimerHud = cj
						bW.ensureMobileDashCluster = cm
					end
					do
						local ca = bG.Dashes
						local ce = bG.Animations
						if ca and type(ca.AddGroupbox) == "function" then
							local cg = ca:AddGroupbox("Dash Extensions & M1", "zap")
							if b7("CurveDashEnabled") then
								cg:AddToggle("CurveDashEnabled", {
									Text = "Curve Dash",
									Description = "Arcs your dash trajectory smoothly around your target",
									Default = bH.curveDashEnabled == _T,
									Callback = function(v)
										bH.curveDashEnabled = v
									end,
								})
							end
							if b7("CurveDashAngle") then
								cg:AddSlider("CurveDashAngle", {
									Text = "Curve Dash Angle",
									Default = bH.curveDashAngle or 38,
									Min = 10,
									Max = 90,
									Decimals = 0,
									Callback = function(v)
										bH.curveDashAngle = _tn(v) or 38
									end,
								})
							end
							if b7("CurveDashStrength") then
								cg:AddSlider("CurveDashStrength", {
									Text = "Curve Dash Strength",
									Default = _mf((bH.curveDashStrength or 0.72) * 100),
									Min = 15,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										bH.curveDashStrength = (_tn(v) or 72) / 100
									end,
								})
							end
							if b7("ExtendDashEnabled") then
								cg:AddToggle("ExtendDashEnabled", {
									Text = "Extend Dash",
									Description = "Extends forward dash impulse using LinearVelocity",
									Default = bH.extendDashEnabled == _T,
									Callback = function(v)
										bH.extendDashEnabled = v
										if not v then
											bW.stopCurveExtendLV()
										end
									end,
								})
							end
							if b7("ExtendDashBoost") then
								cg:AddSlider("ExtendDashBoost", {
									Text = "Extend Dash Boost",
									Default = bH.extendDashBoost or 95,
									Min = 40,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										bH.extendDashBoost = _tn(v) or 95
									end,
								})
							end
							if b7("ExtendDashDuration") then
								cg:AddSlider("ExtendDashDuration", {
									Text = "Extend Dash Duration (ms)",
									Default = _mf((bH.extendDashDuration or 0.22) * 1000),
									Min = 60,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										bH.extendDashDuration = (_tn(v) or 220) / 1000
									end,
								})
							end
							if b7("FrontSideDashM1") then
								cg:AddToggle("FrontSideDashM1", {
									Text = "Front / Side Dash M1",
									Description = "Automatically weaves an M1 out of front and side dashes",
									Default = bH.frontSideDashM1 == _T,
									Callback = function(v)
										bH.frontSideDashM1 = v
									end,
								})
							end
							if b7("DashM1DelayMs") then
								cg:AddSlider("DashM1DelayMs", {
									Text = "Dash M1 Delay (ms)",
									Default = bH.dashM1DelayMs or 110,
									Min = 20,
									Max = 350,
									Decimals = 0,
									Callback = function(v)
										bH.dashM1DelayMs = _tn(v) or 110
									end,
								})
							end
							if b7("InstaDownslam") then
								cg:AddToggle("InstaDownslam", {
									Text = "Insta Downslam",
									Description = "Snaps jump and downward slam on 4th M1 across all characters",
									Default = bH.instaDownslam == _T,
									Callback = function(v)
										bH.instaDownslam = v
									end,
								})
							end
							if b7("InstaDownslamDelayMs") then
								cg:AddSlider("InstaDownslamDelayMs", {
									Text = "Insta Downslam Delay (ms)",
									Default = bH.instaDownslamDelayMs or 45,
									Min = 15,
									Max = 180,
									Decimals = 0,
									Callback = function(v)
										bH.instaDownslamDelayMs = _tn(v) or 45
									end,
								})
							end
							if b7("M1ResetEnabled") then
								cg:AddToggle("M1ResetEnabled", {
									Text = "M1 Reset (R / T)",
									Description = "R resets M1s with front dash, T triggers emote dash reset",
									Default = bH.m1Reset == _T,
									Callback = function(v)
										bH.m1Reset = v
									end,
								})
							end
							if b7("M1ResetPanelVisible") then
								cg:AddToggle("M1ResetPanelVisible", {
									Text = "M1 Reset Panel",
									Description = "Opens the M1 Reset panel: R resets, T emote dashes",
									Default = bH.m1ResetPanelVisible == _T,
									Callback = function(v)
										bW.buildOrToggleM1ResetPanel(v)
									end,
								})
							end
							if b7("M1ResetDistance") then
								cg:AddSlider("M1ResetDistance", {
									Text = "M1 Reset Distance",
									Default = bH.m1ResetDistance or 7,
									Min = 2,
									Max = 18,
									Decimals = 0,
									Callback = function(v)
										bH.m1ResetDistance = _tn(v) or 7
									end,
								})
							end
							if b7("M1ResetRotation") then
								cg:AddSlider("M1ResetRotation", {
									Text = "M1 Reset Rotation",
									Default = bH.m1ResetRotation or 180,
									Min = 0,
									Max = 360,
									Decimals = 0,
									Callback = function(v)
										bH.m1ResetRotation = _tn(v) or 180
									end,
								})
							end
							if b7("M1AfterBlock") then
								cg:AddToggle("M1AfterBlock", {
									Text = "M1 After Block",
									Description = "Drops block and queues immediate M1 burst on click",
									Default = bH.m1AfterBlock == _T,
									Callback = function(v)
										bH.m1AfterBlock = v
									end,
								})
							end
							if b7("HookDashDistance") then
								cg:AddSlider("HookDashDistance", {
									Text = "Hook Dash Distance",
									Default = bH.hookDashDistance or 6,
									Min = 2,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										bH.hookDashDistance = _tn(v) or 6
									end,
								})
							end
							if b7("HookDashSpeedN") then
								cg:AddSlider("HookDashSpeedN", {
									Text = "Hook Dash Speed",
									Default = bH.hookDashSpeedN or 120,
									Min = 40,
									Max = 240,
									Decimals = 0,
									Callback = function(v)
										bH.hookDashSpeedN = _tn(v) or 120
									end,
								})
							end
							if b7("HookDashSilent") then
								cg:AddToggle("HookDashSilent", {
									Text = "Hook Dash Silent",
									Description = "Locks character without snapping camera during Hook Dash",
									Default = bH.hookDashSilent == _T,
									Callback = function(v)
										bH.hookDashSilent = v
									end,
								})
							end
							if b7("SideDashFakeMobile") then
								cg:AddToggle("SideDashFakeMobile", {
									Text = "Side Dash Double-Tap Select",
									Description = "Double tap click to lock target on screen",
									Default = bH.sideDashFakeMobile == _T,
									Callback = function(v)
										bH.sideDashFakeMobile = v
									end,
								})
							end
							if b7("SideDashShow") then
								cg:AddToggle("SideDashShow", {
									Text = "Side Dash Target Highlight",
									Default = bH.sideDashShow == _T,
									Callback = function(v)
										bH.sideDashShow = v
										bW.updateTargetColor()
									end,
								})
							end
							if b7("SideDashTargetColor") then
								cg:AddColorPicker("SideDashTargetColor", {
									Text = "Dash Target Color",
									Default = bW.getTargetColor(),
									Callback = function(ci)
										bW.setTargetColorFromColor3(ci)
									end,
								})
							end
							if b7("MobileDashCluster") then
								cg:AddToggle("MobileDashCluster", {
									Text = "Mobile Dash Cluster HUD",
									Description = "Touch cluster for Front, Side L/R, Hook, Pick & M1 Reset",
									Default = _F,
									Callback = function(v)
										bW.ensureMobileDashCluster(v)
									end,
								})
							end
							if b7("KibaTechEnabled") then
								cg:AddToggle("KibaTechEnabled", {
									Text = "Kiba Tech",
									Description = "Does Kiba tech for you when you dash",
									Default = bH.kibaTechEnabled == _T,
									Callback = function(v)
										bH.kibaTechEnabled = v
									end,
								})
							end
							if b7("KittyTechEnabled") then
								cg:AddToggle("KittyTechEnabled", {
									Text = "Kitty Tech",
									Description = "Arcs overhead around target during dash",
									Default = bH.kittyTechEnabled == _T,
									Callback = function(v)
										bH.kittyTechEnabled = v
									end,
								})
							end
						end
						if ce and type(ce.AddGroupbox) == "function" then
							local cg = ce:AddGroupbox("Animation Speeds & Remaps", "gauge")
							if b7("AnimSpeedOverrideEnabled") then
								cg:AddToggle("AnimSpeedOverrideEnabled", {
									Text = "Enable Animation Speed Overrides",
									Description = "Applies global, dash, M1 and per-character animation speed multipliers",
									Default = bH.AnimSpeedOverrideEnabled == _T,
									Callback = function(v)
										bH.AnimSpeedOverrideEnabled = v
									end,
								})
							end
							if b7("GlobalAnimSpeed") then
								cg:AddSlider("GlobalAnimSpeed", {
									Text = "Global Anim Speed (x)",
									Default = bH.GlobalAnimSpeed or 1.0,
									Min = 0.3,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										bH.GlobalAnimSpeed = _tn(v) or 1.0
									end,
								})
							end
							if b7("DashAnimSpeed") then
								cg:AddSlider("DashAnimSpeed", {
									Text = "Dash Anim Speed (x)",
									Default = bH.DashAnimSpeed or 1.25,
									Min = 0.5,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										bH.DashAnimSpeed = _tn(v) or 1.25
									end,
								})
							end
							if b7("M1AnimSpeed") then
								cg:AddSlider("M1AnimSpeed", {
									Text = "M1 Anim Speed (x)",
									Default = bH.M1AnimSpeed or 1.15,
									Min = 0.5,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										bH.M1AnimSpeed = _tn(v) or 1.15
									end,
								})
							end
							if b7("AnimTargetCharacter") then
								cg:AddDropdown("AnimTargetCharacter", {
									Text = "Character Speed Profile",
									Values = {
										"Saitama",
										"Garou",
										"Genos",
										"Sonic",
										"MetalBat",
										"Atomic",
										"Tatsumaki",
										"Suiryu",
										"ChildEmperor",
									},
									Default = bH.AnimTargetCharacter or "Saitama",
									Callback = function(v)
										bH.AnimTargetCharacter = v
									end,
								})
							end
							if b7("CharAnimSpeedOverride") then
								cg:AddSlider("CharAnimSpeedOverride", {
									Text = "Selected Character Speed (x)",
									Default = bH.CharAnimSpeedOverride or 1.0,
									Min = 0.4,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										local ci = _tn(v) or 1.0
										bH.CharAnimSpeedOverride = ci
										local cj = bH.AnimTargetCharacter or "Saitama"
										if bW.CharacterSpeedOverrides then
											bW.CharacterSpeedOverrides[cj] = ci
										end
									end,
								})
							end
							cg:AddButton({
								Text = "Reset Character Speed Overrides",
								Func = function()
									if bW.CharacterSpeedOverrides then
										for k in _pr(bW.CharacterSpeedOverrides) do
											bW.CharacterSpeedOverrides[k] = 1.0
										end
									end
									bH.GlobalAnimSpeed = 1.0
									bH.DashAnimSpeed = 1.0
									bH.M1AnimSpeed = 1.0
									bH.CharAnimSpeedOverride = 1.0
									if bF and type(bF.Notify) == "function" then
										bF:Notify({
											Title = "Animations",
											Description = "All character animation speeds reset to 1.0x",
											Time = 2,
										})
									end
								end,
							})
							if b7("AnimRemapEnabled") then
								cg:AddToggle("AnimRemapEnabled", {
									Text = "Enable Custom Anim ID Remap",
									Description = "Replaces source animation IDs with target animation IDs on play",
									Default = bH.AnimRemapEnabled == _T,
									Callback = function(v)
										bH.AnimRemapEnabled = v
									end,
								})
							end
							if b7("AnimRemapSourceId") then
								cg:AddInput("AnimRemapSourceId", {
									Text = "Source Anim ID",
									Default = "",
									Placeholder = "e.g. 10469493270",
									Callback = function(v)
										bH.AnimRemapSourceId = _ts(v or "")
									end,
								})
							end
							if b7("AnimRemapTargetId") then
								cg:AddInput("AnimRemapTargetId", {
									Text = "Target Anim ID",
									Default = "",
									Placeholder = "e.g. 13532604085",
									Callback = function(v)
										bH.AnimRemapTargetId = _ts(v or "")
									end,
								})
							end
							cg:AddButton({
								Text = "Apply Anim ID Remap",
								Func = function()
									local ci = bW.extractAnimDigits(bH.AnimRemapSourceId)
									local cj = bW.extractAnimDigits(bH.AnimRemapTargetId)
									if ci and cj and bW.CustomAnimRemaps then
										bW.CustomAnimRemaps[ci] = cj
										if bF and type(bF.Notify) == "function" then
											bF:Notify({
												Title = "Animations",
												Description = "Remapped " .. ci .. " -> " .. cj,
												Time = 2,
											})
										end
									elseif bF and type(bF.Notify) == "function" then
										bF:Notify({
											Title = "Animations",
											Description = "Enter valid numeric source and target animation IDs",
											Type = "Error",
											Time = 2,
										})
									end
								end,
							})
							cg:AddButton({
								Text = "Clear Anim ID Remaps",
								Func = function()
									if bW.CustomAnimRemaps then
										table.clear(bW.CustomAnimRemaps)
									end
									if bF and type(bF.Notify) == "function" then
										bF:Notify({
											Title = "Animations",
											Description = "Cleared all custom animation remaps",
											Time = 2,
										})
									end
								end,
							})
						end
						b_(function()
							bH.dashclipUnloaded = _T
							bH.hookDash = _F
							bH.sideDashEnabled = _F
							bH.yoyo = _F
							bH.autoSurf = _F
							bH.autoWhirlwindDunk = _F
							bH.curveDashEnabled = _F
							bH.extendDashEnabled = _F
							bH.AnimSpeedOverrideEnabled = _F
							bH.AnimRemapEnabled = _F
							bW.hookDashCleanup()
							bW.cleanupSideDash()
							bW.stopCurveExtendLV()
							bW.yoyoDetach()
							bW.dashclipDisableNoclip()
							bW.dashclipDisconnectAll()
							bW.loopReworkCancelActiveLockAndRestore()
							bW.ensureDashTimerHud(_F)
							bW.ensureMobileDashCluster(_F)
							bW.buildOrToggleM1ResetPanel(_F)
							b1(bX.ModuleConns)
							b1(bX.HookDashConns)
							b1(bX.SideDashConns)
							b1(bX.UpperGraspConns)
							b1(bX.LoopReworkConns)
							b1(bX.AutoLockJumpConns)
							b1(bX.YoyoConns)
							b1(bX.AutoSurfConns)
							b1(bX.WhirlwindConns)
							b1(bX.TwistedConns)
							b1(bX.SlideM1Conns)
							b1(bX.DownslamConns)
							b1(bX.AnimOverrideConns)
							b1(bX.M1ResetConns)
						end)
					end
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
		do
			local bD = (function()
				return function(bE)
					if type(bE) ~= "table" then
						return
					end
					local bF = bE.Library
					local bG = bE.Tabs or {}
					local S = bE.S or {
							Unloaded = _F,
							Connections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local bH = bE.State or S.State or {}
					local bI = bE.Conns or S.Connections or {}
					local bJ = bE.Helpers or {}
					local bK = bE.Players or game:GetService("Players")
					local bL = bE.RunService or game:GetService("RunService")
					local bM = bE.UserInputService or game:GetService("UserInputService")
					local bN = bE.TweenService or game:GetService("TweenService")
					local bO = game:GetService("Stats")
					local bP = bE.VirtualInputManager
					local bQ = bE.VirtualUser
					local bR = game:GetService("CoreGui")
					local bS = bE.LocalPlayer or (bK and bK.LocalPlayer)
					local bT = bE.safeCall
						or function(bU, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bV = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:TSB:Techs] " .. _ts(bU) .. ": " .. _ts(bV))
							end
							return ok, bV
						end
					local bU = bE.getFlag
						or function(bV, bW)
							if bH[bV] ~= nil then
								return bH[bV]
							end
							if bF and bF.Flags and bF.Flags[bV] ~= nil then
								return bF.Flags[bV]
							end
							if
								bF
								and bF.Options
								and type(bF.Options[bV]) == "table"
								and bF.Options[bV].Value ~= nil
							then
								return bF.Options[bV].Value
							end
							return bW
						end
					local bV = {}
					bE.TechsExt = bV
					bV.Version = "3.2.0-TSB"
					bV.Connections = {}
					bV.TempConnections = {}
					bV.DynamicConnections = {
						AutoLockJump = {},
						LoopRework = {},
						UpperGrasp = {},
						DashClip = {},
						DashClipHumanoids = {},
						SideDash = {},
						HookDash = {},
						Yoyo = {},
						Kitty = {},
						Kiba = {},
						Kyoto = {},
						AutoTwisted = {},
						AutoSurf = {},
						DownSlam = {},
						SlideM1 = {},
						TechHelper = {},
						Supa = {},
						SupaV2 = {},
						AutoCombo = {},
						WallCombo = {},
					}
					bV.Runtime = {
						ActiveLockCleanup = nil,
						LoopReworkLockCleanup = nil,
						ForceJumpReady = _T,
						HookDashHighlight = nil,
						HookDashLV = nil,
						HookDashAtt = nil,
						SideDashHighlight = nil,
						SideDashLastTap = 0,
						SideDashLastTrigger = 0,
						DashClipNoclipToken = 0,
						DashClipSavedCollide = {},
						DashClipAccumulator = 0,
						NoEndLagWindowUntil = 0,
						NoEndLagArmed = _F,
						MouseDashTargetTime = 0,
						KyotoRunning = _F,
						KyotoLastAutoRotate = _T,
						WhirlwindTeleporting = _F,
						WhirlwindLastTrack = nil,
						AutoSurfActive = _F,
						AutoSurfTweening = _F,
						SlideM1ToggleState = _F,
						YoyoCooldownActive = _F,
						YoyoFollowPart = nil,
						YoyoAlignPos = nil,
						YoyoAlignOri = nil,
						KittyFollowPart = nil,
						KittyAlignPos = nil,
						KittyAlignOri = nil,
						SupaDetectBusy = _F,
						SupaV2DetectBusy = _F,
						AutoTwistedCooldown = _F,
						AutoComboRunning = _F,
						AutoComboLastRun = 0,
						AutoUltLastTrigger = 0,
						LastSafeGroundCF = nil,
						LastVoidRescueAt = 0,
						BackdashCancelArmed = _F,
						OreoRunning = _F,
					}
					do
						local bW = {
							PingPreset = "60ms (Default)",
							pingMs = 60,
							postDashWait = 0.12,
							detectBuffer = 0.04,
							extraDelay = 0.03,
							comboStepCooldown = 0.35,
							autoLockJump = _F,
							autoLockJumpDebounce = _F,
							autoLockJumpBlocked = _F,
							autoLockJumpTargetRadius = 35,
							autoLockJumpResponsiveness = 0.85,
							autoLockJumpForceJumpHeight = 52,
							autoLockJumpLockDuration = 0.28,
							autoLockJumpWaitDetect = 0.08,
							autoLockJumpWaitJump = 0.04,
							autoLockJumpWaitRemote = 0.06,
							loopRework = _F,
							loopReworkDebounce = _F,
							loopReworkBlocked = _F,
							loopReworkResponsiveness = 0.85,
							loopReworkTargetRadius = 35,
							loopReworkLockDuration = 0.32,
							loopReworkCooldown = 0.65,
							loopReworkWaitDetect = 0.06,
							loopReworkWaitJump = 0.03,
							loopReworkWaitRemote = 0.05,
							loopRadius = 6,
							loopDashInterval = 120,
							loopSteps = 12,
							loopDelay = 0.02,
							loopMaxHeight = 28,
							loopMinTargetDist = 2.5,
							loopSettleTime = 0.12,
							loopSettleHold = 0.08,
							loopDashCount = 1,
							ForceJumpEnabled = _F,
							ForceJumpUpwardVelocity = 52,
							ForceJumpDebounceTime = 60,
							hookDash = _F,
							hookDashTarget = nil,
							hookDashToggled = _F,
							hookDashRange = 55,
							hookDashDistance = 6,
							hookDashDuration = 0.25,
							hookDashSpeedN = 120,
							hookDashDelay = 40,
							hookDashPrediction = 0.12,
							hookDashSilent = _F,
							sideDashEnabled = _F,
							sideDashMobileMode = _F,
							sideDashShow = _F,
							sideDashSilent = _F,
							sideDashRange = 45,
							sideDashSmoothness = 0.75,
							sideDashDuration = 0.22,
							sideDashDistance = 6,
							sideDashSpeedN = 110,
							sideDashDelay = 30,
							sideDashCooldown = 0.45,
							sideDashPrediction = 0.12,
							sideDashReach = 12,
							sideDashTargetColor = _cr(0, 210, 255),
							sideDashTargetColorR = 0,
							sideDashTargetColorG = 210,
							sideDashTargetColorB = 255,
							dashclipEnabled = _F,
							dashclipUnloaded = _F,
							dashclipActive = _F,
							dashclipEnableDuration = 350,
							dashclipScanInterval = 0.25,
							dashclipTargetAnimationId = "10479335397",
							noEndLag = _F,
							noDashCooldown = _F,
							fastDash = _F,
							mouseDash = _F,
							mouseDashDelay = 45,
							dashTimer = _F,
							kakyoAutoEnabled = _F,
							kakyoDistance = 14,
							kakyoStartDelay = 180,
							kakyoMoveDuration = 0.25,
							kakyoAutoRotateLockTime = 0.35,
							autoWhirlwindDunk = _F,
							lethalDashDelay = 120,
							lethalDashLiftHeight = 70,
							autoTwisted = _F,
							instantTwisted = _F,
							autoTwistedDelayBeforeRemote = 0.08,
							autoTwistedStepBack = 4,
							autoTwistedUseRemote = _T,
							supa = _F,
							supaDelay = 80,
							supaSpeed = 80,
							supaBehindEnabled = _T,
							supaBehindOffset = 4,
							supaLockPercent = 85,
							supaRandomMovement = _F,
							supaV2 = _F,
							supaV2Delay = 80,
							supaV2Speed = 90,
							supaV2TeleportDistance = 5,
							supaV2RandomAngle = _F,
							upperGrasp = _F,
							upperGraspSearchRadius = 25,
							upperGraspAfterDelay = 80,
							upperGraspTweenTime = 0.18,
							upperGraspCooldownSeconds = 1.5,
							upperGraspCooldown = _F,
							autoSurf = _F,
							downSlam = _F,
							slideM1 = _F,
							m1Reset = _F,
							m1ResetDistance = 12,
							m1ResetRotation = 35,
							yoyo = _F,
							yoyoDistanceLimit = 35,
							yoyoCooldown = 1.0,
							kittyTech = _F,
							kittyDistanceLimit = 35,
							kittyHeightOffset = 2.5,
							kibaTech = _F,
							kibaDelayMs = 85,
							kibaDistance = 24,
							techHelper = _F,
							techHelperDelay = 90,
							techHelperHold = 120,
							techHelperLockPercent = 85,
							techHelperLookUp = _T,
							backdashCancel = _F,
							backdashCancelDelay = 140,
							oreoTech = _F,
							oreoStepDelay = 110,
							autoComboEnabled = _F,
							autoComboCharacter = "Auto Detect",
							autoComboRange = 18,
							autoComboIncludeM1 = _T,
							autoComboDashExtend = _T,
							autoUltEnabled = _F,
							autoUltHealthThreshold = 45,
							autoUltRequireTarget = _T,
							wallComboEnabled = _F,
							wallComboCheckDist = 14,
							voidSaveEnabled = _F,
							voidMinY = 320,
							trashcanAutoThrow = _F,
						}
						for k, v in _pr(bW) do
							if bH[k] == nil then
								bH[k] = v
							end
						end
						bV.PING_PRESETS = {
							["10ms (LAN)"] = 10,
							["40ms (Good)"] = 40,
							["60ms (Default)"] = 60,
							["100ms (High)"] = 100,
							["200ms (Very High)"] = 200,
						}
						bV.TIMING_CONSTANTS = {
							BASE_POST_DASH_WAIT = 0.12,
							MIN_POST_DASH_WAIT = 0.03,
							MAX_POST_DASH_WAIT = 0.45,
							BLOCK_SCAN_INTERVAL = 0.12,
							NO_END_LAG_WINDOW = 0.85,
							DOUBLE_TAP_WINDOW = 0.30,
							MOBILE_CLICK_HOLD = 0.30,
							MOBILE_CLICK_RELEASE_WAIT = 0.55,
							M1_RESET_STEP_DURATION = 0.24,
							DASH_COOLDOWN_BAR_SECONDS = 5.0,
							VOID_RESCUE_COOLDOWN = 2.0,
							ULT_TRIGGER_COOLDOWN = 4.0,
						}
						function bV:ComputePostDashWait(bX)
							if type(bJ.computePostDashWait) == "function" then
								return bJ.computePostDashWait(bX)
							end
							local p = _tn(bX) or 60
							return _mc(p / 500, 0.03, 0.45)
						end
						function bV:GetLivePingMs()
							local bX = _tn(bH.pingMs) or 60
							if bO then
								local bY = bO:FindFirstChild("Network")
								local bZ = bY and bY:FindFirstChild("ServerStatsItem")
								local dp = bZ and bZ:FindFirstChild("Data Ping")
								if dp and type(dp.GetValue) == "function" then
									local ok, b0 = _pc(dp.GetValue, dp)
									if ok and type(b0) == "number" and b0 > 0 then
										bX = b0
									end
								end
							end
							if bS and type(bS.GetNetworkPing) == "function" then
								local ok, bY = _pc(bS.GetNetworkPing, bS)
								if ok and type(bY) == "number" and bY > 0 then
									local ms = bY * 1000
									if ms > 0 and ms < 2000 then
										bX = ms
									end
								end
							end
							return bX
						end
						function bV:ApplyPingPreset(bX)
							local bY = self.PING_PRESETS and self.PING_PRESETS[bX]
							if not bY then
								bY = 60
							end
							bH.PingPreset = bX
							bH.pingMs = bY
							bH.postDashWait = self:ComputePostDashWait(bY)
							bH.detectBuffer = _mc(bY / 1500, 0.02, 0.16)
							bH.extraDelay = _mc(bY / 2000, 0.015, 0.12)
							return bH.postDashWait
						end
						function bV:GetPingCompensatedSeconds(bX, bY)
							local bZ = _tn(bX) or 0.08
							local w = _tn(bY) or 0.5
							local b0 = _tn(bH.pingMs) or 60
							local b1 = ((b0 - 60) / 1000) * w
							return _mc(bZ + b1, 0.015, 1.5)
						end
					end
					do
						function bV:TrackConn(bW, bX, bY)
							if not bY then
								return nil
							end
							local bZ = self.DynamicConnections[bW]
							if not bZ then
								bZ = {}
								self.DynamicConnections[bW] = bZ
							end
							if bX ~= nil then
								if bZ[bX] then
									_pc(function()
										bZ[bX]:Disconnect()
									end)
								end
								bZ[bX] = bY
							else
								_tin(bZ, bY)
							end
							return bY
						end
						function bV:ClearConnGroup(bW)
							local bX = self.DynamicConnections[bW]
							if not bX then
								return
							end
							for k, bY in _pr(bX) do
								if
									_tf(bY) == "RBXScriptConnection"
									or (type(bY) == "table" and type(bY.Disconnect) == "function")
								then
									_pc(function()
										bY:Disconnect()
									end)
								end
								bX[k] = nil
							end
						end
						function bV:SafeDisconnect(bW)
							if not bW then
								return
							end
							_pc(function()
								if type(bW.Disconnect) == "function" then
									bW:Disconnect()
								elseif type(bW.disconnect) == "function" then
									bW:disconnect()
								end
							end)
						end
						function bV:SafeDestroy(bW)
							if bW and _tf(bW) == "Instance" then
								_pc(function()
									bW:Destroy()
								end)
							end
						end
						function bV:GetCharacter(bW)
							local p = bW or bS
							if not p then
								return nil
							end
							local bX = p.Character
							if bX and bX.Parent then
								return bX
							end
							return nil
						end
						function bV:GetCharParts(bW)
							local c = bW or self:GetCharacter()
							if not c then
								return nil, nil, nil, nil
							end
							local bX = c:FindFirstChildOfClass("Humanoid")
							local bY = c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Torso")
								or c:FindFirstChild("UpperTorso")
							local bZ = bX and bX:FindFirstChildOfClass("Animator") or nil
							return c, bX, bY, bZ
						end
						function bV:GetTargetRoot(bW)
							if not bW or _tf(bW) ~= "Instance" then
								return nil
							end
							local bX = bW
							if bW:IsA("Player") then
								bX = bW.Character
							end
							if not bX or not bX.Parent then
								return nil
							end
							return bX:FindFirstChild("HumanoidRootPart")
								or bX:FindFirstChild("Torso")
								or bX:FindFirstChild("UpperTorso")
								or bX:FindFirstChild("Head")
						end
						function bV:GetTargetHumanoid(bW)
							if not bW or _tf(bW) ~= "Instance" then
								return nil
							end
							local bX = bW:IsA("Player") and bW.Character or bW
							if not bX or not bX.Parent then
								return nil
							end
							return bX:FindFirstChildOfClass("Humanoid")
						end
						function bV:IsTargetAlive(bW)
							local bX = self:GetTargetHumanoid(bW)
							local bY = self:GetTargetRoot(bW)
							return bX ~= nil and bX.Health > 0 and bY ~= nil and bY.Parent ~= nil
						end
						function bV:GetCommunicate(bW)
							local c = bW or self:GetCharacter()
							if not c then
								return nil
							end
							local bX = c:FindFirstChild("Communicate")
							if bX and _tf(bX.FireServer) == "function" then
								return bX
							end
							return nil
						end
						function bV:FireCommunicate(bW)
							if type(bW) ~= "table" then
								return _F
							end
							local bX = self:GetCommunicate()
							if bX then
								local ok = bT("TechCommunicate", bX.FireServer, bX, bW)
								return ok
							end
							return _F
						end
						bV.PAYLOADS = {
							FrontDash = function()
								return { Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
							end,
							BackDash = function()
								return { Dash = Enum.KeyCode.S, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
							end,
							LeftDash = function()
								return { Dash = Enum.KeyCode.A, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
							end,
							RightDash = function()
								return { Dash = Enum.KeyCode.D, Key = Enum.KeyCode.Q, Goal = "KeyPress" }
							end,
							BlockPress = function()
								return { Goal = "KeyPress", Key = Enum.KeyCode.F }
							end,
							BlockRelease = function()
								return { Goal = "KeyRelease", Key = Enum.KeyCode.F }
							end,
							ConsoleMove = function(bW)
								return { Tool = bW, Goal = "Console Move" }
							end,
							LeftClick = function(bW)
								return { Goal = "LeftClick", Mobile = bW and _T or nil }
							end,
							LeftClickRelease = function(bW)
								return { Goal = "LeftClickRelease", Mobile = bW and _T or nil }
							end,
							Awakening = function()
								return { Goal = "KeyPress", Key = Enum.KeyCode.G }
							end,
							Reset = function()
								return { Goal = "Reset" }
							end,
						}
						function bV:SafeSendKey(bW, bX)
							if not bP or type(bP.SendKeyEvent) ~= "function" then
								return _F
							end
							return bT("TechSendKey", function()
								bP:SendKeyEvent(_T, bW, _F, game)
								if bX and bX > 0 then
									_tkw(bX / 1000)
								end
								bP:SendKeyEvent(_F, bW, _F, game)
							end)
						end
						function bV:FireDashQW()
							if not self:FireCommunicate(self.PAYLOADS.FrontDash()) then
								self:SafeSendKey(Enum.KeyCode.Q, 35)
							end
						end
						function bV:FireSideDash(bW)
							local bX = bW and self.PAYLOADS.RightDash() or self.PAYLOADS.LeftDash()
							if not self:FireCommunicate(bX) then
								local bY = bW and Enum.KeyCode.D or Enum.KeyCode.A
								self:SafeSendKey(bY, 20)
								self:SafeSendKey(Enum.KeyCode.Q, 35)
							end
						end
						function bV:FireBackDash()
							if not self:FireCommunicate(self.PAYLOADS.BackDash()) then
								self:SafeSendKey(Enum.KeyCode.S, 20)
								self:SafeSendKey(Enum.KeyCode.Q, 35)
							end
						end
						function bV:SimulateLeftClickMobile()
							local bW = self:GetCommunicate()
							if not bW then
								return _F
							end
							bT("MobileM1", function()
								bW:FireServer(self.PAYLOADS.LeftClick(_T))
								_tkw(bV.TIMING_CONSTANTS.MOBILE_CLICK_HOLD)
								bW:FireServer(self.PAYLOADS.LeftClickRelease(_T))
								_tkw(bV.TIMING_CONSTANTS.MOBILE_CLICK_RELEASE_WAIT)
							end)
							return _T
						end
						function bV:FireM1(bW)
							local bX = bH.sideDashMobileMode == _T
							if not self:FireCommunicate(self.PAYLOADS.LeftClick(bX)) then
								if bQ and type(bQ.CaptureController) == "function" then
									bT("VirtualUserM1", function()
										bQ:CaptureController()
										bQ:Button1Down(_v2(0, 0))
										_tkw((bW or 30) / 1000)
										bQ:Button1Up(_v2(0, 0))
									end)
								end
								return
							end
							_tkd((bW or 30) / 1000, function()
								self:FireCommunicate(self.PAYLOADS.LeftClickRelease(bX))
							end)
						end
						function bV:FindToolByName(bW)
							if not bS or type(bW) ~= "string" then
								return nil
							end
							local bp = bS:FindFirstChild("Backpack")
							if bp then
								local bX = bp:FindFirstChild(bW)
								if bX then
									return bX
								end
								local bY = _slw(bW)
								for _, bZ in _ip(bp:GetChildren()) do
									if bZ:IsA("Tool") and _sfi(_slw(bZ.Name), bY, 1, _T) then
										return bZ
									end
								end
							end
							local bX = self:GetCharacter()
							if bX then
								local bY = bX:FindFirstChild(bW)
								if bY then
									return bY
								end
								local bZ = _slw(bW)
								for _, b0 in _ip(bX:GetChildren()) do
									if b0:IsA("Tool") and _sfi(_slw(b0.Name), bZ, 1, _T) then
										return b0
									end
								end
							end
							return nil
						end
						function bV:FireMoveTool(bW)
							if type(bW) == "number" then
								local bX = {
									[1] = Enum.KeyCode.One,
									[2] = Enum.KeyCode.Two,
									[3] = Enum.KeyCode.Three,
									[4] = Enum.KeyCode.Four,
								}
								local kc = bX[bW]
								if kc then
									self:SafeSendKey(kc, 40)
									return _T
								end
								return _F
							end
							local bX = _tf(bW) == "Instance" and bW or self:FindToolByName(_ts(bW))
							if bX then
								if self:FireCommunicate(self.PAYLOADS.ConsoleMove(bX)) then
									return _T
								end
							end
							return _F
						end
						function bV:GetValidTargets()
							if type(bJ.getValidTargets) == "function" then
								return bJ.getValidTargets()
							end
							local bW = {}
							local bX = {}
							local bY = self:GetCharacter()
							local bZ = workspace:FindFirstChild("Live")
							if bZ then
								for _, m in _ip(bZ:GetChildren()) do
									if m:IsA("Model") and m ~= bY and not bX[m] then
										if self:IsTargetAlive(m) then
											bX[m] = _T
											_tin(bW, m)
										end
									end
								end
							end
							if bK then
								for _, b0 in _ip(bK:GetPlayers()) do
									if b0 ~= bS and b0.Character and not bX[b0.Character] then
										if self:IsTargetAlive(b0.Character) then
											bX[b0.Character] = _T
											_tin(bW, b0.Character)
										end
									end
								end
							end
							return bW
						end
						function bV:FindBestTarget(bW)
							local _, _, bX = self:GetCharParts()
							if not bX then
								return nil, math.huge
							end
							local bY, bZ = nil, _tn(bW) or math.huge
							for _, b0 in _ip(self:GetValidTargets()) do
								local b1 = self:GetTargetRoot(b0)
								if b1 then
									local d = (bX.Position - b1.Position).Magnitude
									if d <= bZ then
										bZ = d
										bY = b0
									end
								end
							end
							return bY, bZ
						end
						function bV:FindTargetFromMouseOrTouch(bW, bX)
							local bY = workspace.CurrentCamera
							local _, _, bZ = self:GetCharParts()
							if not bY or not bZ then
								return self:FindBestTarget(bX)
							end
							local b0 = bW
							if not b0 and bM and type(bM.GetMouseLocation) == "function" then
								b0 = bM:GetMouseLocation()
							end
							b0 = b0 or _v2(0, 0)
							local b1 = _tn(bX) or 80
							local b2, b3 = nil, math.huge
							for _, b4 in _ip(self:GetValidTargets()) do
								local b5 = self:GetTargetRoot(b4)
								if b5 and (bZ.Position - b5.Position).Magnitude <= b1 then
									local vp, b6 = bY:WorldToViewportPoint(b5.Position)
									if b6 then
										local b7 = (_v2(vp.X, vp.Y) - b0).Magnitude
										if b7 < b3 then
											b3 = b7
											b2 = b4
										end
									end
								end
							end
							return b2 or (self:FindBestTarget(b1))
						end
						function bV:GetGroundY(bW, bX)
							if not bW then
								return 0
							end
							local bY = _RP.new()
							bY.FilterType = Enum.RaycastFilterType.Blacklist
							bY.FilterDescendantsInstances = bX or {}
							local bZ = bW + _vn(0, 80, 0)
							local b0 = workspace:Raycast(bZ, _vn(0, -300, 0), bY)
							if b0 and b0.Position then
								return b0.Position.Y
							end
							return bW.Y
						end
						function bV:IsPositionInFrontBox(bW, bX, bY)
							if not bW or not bX or not bY then
								return _F
							end
							local bZ = bW:PointToObjectSpace(bX)
							if bZ.Z >= 0 then
								return _F
							end
							if _ma(bZ.X) > (bY.X / 2) then
								return _F
							end
							if _ma(bZ.Y) > (bY.Y / 2) then
								return _F
							end
							return _ma(bZ.Z) <= (bY.Z / 2)
						end
						function bV:ProjectHorizontalVelocity(bW, bX, bY)
							if not bW or not bW.Parent or not bX then
								return nil
							end
							local bZ = self.Runtime.HookDashAtt
							local lv = self.Runtime.HookDashLV
							if not bZ or bZ.Parent ~= bW or not lv or lv.Parent ~= bW then
								self:StopHookDashLV()
								bZ = _iw("Attachment")
								bZ.Name = "_KH_DashProjAtt"
								bZ.Parent = bW
								lv = _iw("LinearVelocity")
								lv.Name = "_KH_DashProjLV"
								lv.Attachment0 = bZ
								lv.MaxForce = math.huge
								lv.VectorVelocity = _V3.zero
								lv.Parent = bW
								self.Runtime.HookDashAtt = bZ
								self.Runtime.HookDashLV = lv
							end
							local b0 = _vn(bX.X, bW.Position.Y, bX.Z)
							local b1 = b0 - bW.Position
							local b2 = b1 / _mx(bY or 0.2, 0.01)
							lv.VectorVelocity = _vn(b2.X, 0, b2.Z)
							return lv
						end
						function bV:StopHookDashLV()
							if self.Runtime.HookDashLV then
								_pc(function()
									self.Runtime.HookDashLV.VectorVelocity = _V3.zero
									self.Runtime.HookDashLV:Destroy()
								end)
								self.Runtime.HookDashLV = nil
							end
							if self.Runtime.HookDashAtt then
								self:SafeDestroy(self.Runtime.HookDashAtt)
								self.Runtime.HookDashAtt = nil
							end
						end
						function bV:ModelHasBlockingAnim(bW)
							if type(bJ.modelHasBlockingAnim) == "function" then
								return bJ.modelHasBlockingAnim(bW)
							end
							local _, _, _, bX = self:GetCharParts(bW)
							if not bX then
								return _F
							end
							local ok, bY = _pc(bX.GetPlayingAnimationTracks, bX)
							if ok and type(bY) == "table" then
								for _, tr in _ip(bY) do
									local bZ = tr.Animation and _ts(tr.Animation.AnimationId) or ""
									if _sfi(bZ, "10471478869", 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function bV:ScanLiveForBlockingModel()
							local bW = self:GetCharacter()
							local bX = workspace:FindFirstChild("Live")
							if not bX then
								return _F, nil
							end
							for _, bY in _ip(bX:GetChildren()) do
								if bY:IsA("Model") and bY ~= bW then
									local bZ = bY:FindFirstChildOfClass("Humanoid")
									if bZ and bZ.Health > 0 and self:ModelHasBlockingAnim(bY) then
										return _T, bY
									end
								end
							end
							return _F, nil
						end
					end
					do
						bV.ANIM_IDS = {
							FrontDash = "10479335397",
							SideDashLeft = "10480796021",
							SideDashRight = "10480793962",
							Block = "10471478869",
							M1First = "10469493270",
							M1Second = "10469630950",
							M1Third = "10469639222",
							M1Fourth = "10469643643",
							UpperGrasp = "10503381238",
							FlowingWater = "12273188754",
							LethalWhirlwind = "12296113986",
							HuntersSurf = "13294471966",
							PreysPeril = "15311685628",
							SplitSecondCounter = "12351854556",
							GenosM1 = "13532604085",
							SonicM1 = "13295919399",
							MetalBatM1 = "14001963401",
							AtomicM1 = "15240176873",
							TatsumakiM1 = "16515448089",
							SuiryuM1 = "17889471098",
							ChildEmperorM1 = "104895379416342",
							CounterAltA = "15943915877",
							CounterAltB = "15944317351",
							CounterAltC = "15997042291",
							CounterAltD = "16023456135",
							CounterAltE = "18181589384",
						}
						bV.DOWNSLAM_SET = bE.DOWNSLAM_ANIMS
							or {
								["rbxassetid://10469639222"] = _T,
								["rbxassetid://13532604085"] = _T,
								["rbxassetid://13295919399"] = _T,
								["rbxassetid://14001963401"] = _T,
								["rbxassetid://15240176873"] = _T,
								["rbxassetid://16515448089"] = _T,
								["rbxassetid://17889471098"] = _T,
								["rbxassetid://104895379416342"] = _T,
								["rbxassetid://10469643643"] = _T,
							}
						bV.SLIDE_M1_SET = bE.SLIDE_M1_ANIMS
							or {
								["rbxassetid://10469493270"] = _T,
								["rbxassetid://10469630950"] = _T,
								["rbxassetid://10469639222"] = _T,
								["rbxassetid://10469643643"] = _T,
								["rbxassetid://13532604085"] = _T,
								["rbxassetid://13295919399"] = _T,
							}
						bV.YOYO_SET = bE.YOYO_ANIMS
							or {
								["rbxassetid://10479335397"] = _T,
								["rbxassetid://10480796021"] = _T,
								["rbxassetid://10480793962"] = _T,
							}
						bV.UPPER_GRASP_SET = bE.UPPER_GRASP_ANIMS
							or {
								["rbxassetid://10479335397"] = _T,
								["10479335397"] = _T,
								["rbxassetid://10503381238"] = _T,
								["10503381238"] = _T,
							}
						bV.CHARACTER_CATALOG = {
							Saitama = {
								DisplayName = "The Strongest Hero (Saitama)",
								AttributeNames = { "Bald", "Saitama", "Strongest Hero" },
								M1Animations = {
									"rbxassetid://10469493270",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Normal Punch", Slot = 1, Range = 14, CastTime = 0.45, Cooldown = 12, Finisher = _T },
									[2] = {
										Name = "Consecutive Punches",
										Slot = 2,
										Range = 12,
										CastTime = 1.05,
										Cooldown = 14,
										StunExtend = _T,
									},
									[3] = { Name = "Shove", Slot = 3, Range = 10, CastTime = 0.35, Cooldown = 10, Ragdoll = _T },
									[4] = { Name = "Uppercut", Slot = 4, Range = 11, CastTime = 0.45, Cooldown = 15, Launcher = _T },
								},
								Awakening = {
									[1] = { Name = "Death Counter", Slot = 1, Counter = _T, AnimId = "rbxassetid://12351854556" },
									[2] = { Name = "Table Flip", Slot = 2, Range = 45, CastTime = 1.2 },
									[3] = { Name = "Serious Punch", Slot = 3, Range = 60, CastTime = 1.4 },
									[4] = { Name = "Omni Directional Punch", Slot = 4, Range = 50, CastTime = 1.8 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 2, Delay = 1.05 },
									{ Kind = "DashExtend", Delay = 0.25 },
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 4, Delay = 0.48 },
									{ Kind = "Skill", Slot = 1, Delay = 0.55 },
								},
							},
							Garou = {
								DisplayName = "Hero Hunter (Garou)",
								AttributeNames = { "Hunter", "Garou", "Hero Hunter" },
								M1Animations = {
									"rbxassetid://10469493270",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = {
										Name = "Flowing Water",
										Slot = 1,
										Range = 15,
										CastTime = 0.85,
										Cooldown = 14,
										AnimId = "rbxassetid://12273188754",
									},
									[2] = {
										Name = "Lethal Whirlwind Stream",
										Slot = 2,
										Range = 14,
										CastTime = 0.90,
										Cooldown = 16,
										AnimId = "rbxassetid://12296113986",
									},
									[3] = {
										Name = "Hunter's Grasp",
										Slot = 3,
										Range = 16,
										CastTime = 0.70,
										Cooldown = 15,
										AnimId = "rbxassetid://13294471966",
									},
									[4] = {
										Name = "Prey's Peril",
										Slot = 4,
										Range = 14,
										CastTime = 0.55,
										Cooldown = 18,
										Counter = _T,
										AnimId = "rbxassetid://15311685628",
									},
								},
								Awakening = {
									[1] = { Name = "Water Stream Cutting Fist", Slot = 1, Range = 18, CastTime = 1.1 },
									[2] = { Name = "The Final Hunt", Slot = 2, Range = 22, CastTime = 1.3 },
									[3] = { Name = "Rock Splitting Fist", Slot = 3, Range = 25, CastTime = 1.4 },
									[4] = { Name = "Crushed Rock", Slot = 4, Range = 20, CastTime = 1.2 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 1, Delay = 0.45 },
									{ Kind = "Tech", TechName = "Kyoto", Delay = 0.45 },
									{ Kind = "Skill", Slot = 2, Delay = 0.75 },
									{ Kind = "Skill", Slot = 3, Delay = 0.72 },
								},
							},
							Genos = {
								DisplayName = "Destructive Cyborg (Genos)",
								AttributeNames = { "Cyborg", "Genos", "Destructive Cyborg" },
								M1Animations = {
									"rbxassetid://13532604085",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Machine Gun Blows", Slot = 1, Range = 13, CastTime = 0.95, Cooldown = 13 },
									[2] = { Name = "Ignition Burst", Slot = 2, Range = 16, CastTime = 0.55, Cooldown = 14 },
									[3] = { Name = "Blitz Shot", Slot = 3, Range = 40, CastTime = 0.55, Cooldown = 15, Ranged = _T },
									[4] = { Name = "Jet Dive", Slot = 4, Range = 28, CastTime = 0.65, Cooldown = 16, GapCloser = _T },
								},
								Awakening = {
									[1] = { Name = "Thunder Kick", Slot = 1, Range = 24, CastTime = 0.95 },
									[2] = { Name = "Speedblitz Dropkick", Slot = 2, Range = 35, CastTime = 1.1 },
									[3] = { Name = "Flamewave Cannon", Slot = 3, Range = 55, CastTime = 1.3 },
									[4] = { Name = "Incinerate", Slot = 4, Range = 60, CastTime = 1.8 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 1, Delay = 0.95 },
									{ Kind = "DashExtend", Delay = 0.25 },
									{ Kind = "Skill", Slot = 2, Delay = 0.58 },
									{ Kind = "Skill", Slot = 4, Delay = 0.65 },
									{ Kind = "Skill", Slot = 3, Delay = 0.55 },
								},
							},
							Sonic = {
								DisplayName = "Deadly Ninja (Sonic)",
								AttributeNames = { "Ninja", "Sonic", "Deadly Ninja" },
								M1Animations = {
									"rbxassetid://13295919399",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Flash Strike", Slot = 1, Range = 22, CastTime = 0.45, Cooldown = 11, GapCloser = _T },
									[2] = {
										Name = "Whirlwind Kick",
										Slot = 2,
										Range = 13,
										CastTime = 0.60,
										Cooldown = 13,
										Launcher = _T,
									},
									[3] = { Name = "Scatter", Slot = 3, Range = 20, CastTime = 0.85, Cooldown = 16 },
									[4] = {
										Name = "Explosive Shuriken",
										Slot = 4,
										Range = 35,
										CastTime = 0.45,
										Cooldown = 14,
										Ranged = _T,
									},
								},
								Awakening = {
									[1] = { Name = "Twinblade Rush", Slot = 1, Range = 25, CastTime = 1.1 },
									[2] = { Name = "Straight On", Slot = 2, Range = 35, CastTime = 0.95 },
									[3] = { Name = "Carnage", Slot = 3, Range = 28, CastTime = 1.3 },
									[4] = { Name = "Fourfold Flashstrike", Slot = 4, Range = 30, CastTime = 1.4 },
								},
								ComboSequence = {
									{ Kind = "Skill", Slot = 1, Delay = 0.48 },
									{ Kind = "M1", Count = 3, Delay = 0.21 },
									{ Kind = "Skill", Slot = 2, Delay = 0.62 },
									{ Kind = "DashExtend", Delay = 0.24 },
									{ Kind = "Skill", Slot = 3, Delay = 0.85 },
									{ Kind = "Skill", Slot = 4, Delay = 0.45 },
								},
							},
							MetalBat = {
								DisplayName = "Brutal Demon (Metal Bat)",
								AttributeNames = { "Batter", "MetalBat", "Metal Bat", "Brutal Demon" },
								M1Animations = {
									"rbxassetid://14001963401",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Homerun", Slot = 1, Range = 13, CastTime = 0.55, Cooldown = 13, Finisher = _T },
									[2] = { Name = "Beatdown", Slot = 2, Range = 12, CastTime = 0.95, Cooldown = 15, StunExtend = _T },
									[3] = { Name = "Grand Slam", Slot = 3, Range = 14, CastTime = 0.65, Cooldown = 14, Launcher = _T },
									[4] = { Name = "Foul Ball", Slot = 4, Range = 36, CastTime = 0.55, Cooldown = 13, Ranged = _T },
								},
								Awakening = {
									[1] = { Name = "Savage Tornado", Slot = 1, Range = 18, CastTime = 1.2 },
									[2] = { Name = "Brutal Beatdown", Slot = 2, Range = 18, CastTime = 1.4 },
									[3] = { Name = "Strength Difference", Slot = 3, Range = 20, CastTime = 1.1 },
									[4] = { Name = "Death Blow", Slot = 4, Range = 22, CastTime = 1.5 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.23 },
									{ Kind = "Skill", Slot = 2, Delay = 0.95 },
									{ Kind = "DashExtend", Delay = 0.26 },
									{ Kind = "Skill", Slot = 3, Delay = 0.65 },
									{ Kind = "Skill", Slot = 1, Delay = 0.58 },
								},
							},
							Atomic = {
								DisplayName = "Blade Master (Atomic Samurai)",
								AttributeNames = { "Blade", "Atomic", "Blade Master", "Atomic Samurai" },
								M1Animations = {
									"rbxassetid://15240176873",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Quick Slice", Slot = 1, Range = 16, CastTime = 0.42, Cooldown = 11, GapCloser = _T },
									[2] = { Name = "Atmos Cleave", Slot = 2, Range = 14, CastTime = 0.65, Cooldown = 14, Launcher = _T },
									[3] = { Name = "Pinpoint Cut", Slot = 3, Range = 15, CastTime = 0.60, Cooldown = 13 },
									[4] = {
										Name = "Split Second Counter",
										Slot = 4,
										Range = 14,
										CastTime = 0.50,
										Cooldown = 17,
										Counter = _T,
										AnimId = "rbxassetid://12351854556",
									},
								},
								Awakening = {
									[1] = { Name = "Sunset", Slot = 1, Range = 22, CastTime = 1.1 },
									[2] = { Name = "Solar Cleave", Slot = 2, Range = 26, CastTime = 1.2 },
									[3] = { Name = "Sunrise", Slot = 3, Range = 24, CastTime = 1.3 },
									[4] = { Name = "Atomic Slash", Slot = 4, Range = 28, CastTime = 1.6 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.21 },
									{ Kind = "Skill", Slot = 1, Delay = 0.45 },
									{ Kind = "Skill", Slot = 2, Delay = 0.68 },
									{ Kind = "DashExtend", Delay = 0.24 },
									{ Kind = "Skill", Slot = 3, Delay = 0.62 },
								},
							},
							Tatsumaki = {
								DisplayName = "Wild Psychic (Tatsumaki)",
								AttributeNames = { "Esper", "Tatsumaki", "Wild Psychic" },
								M1Animations = {
									"rbxassetid://16515448089",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Crushing Pull", Slot = 1, Range = 28, CastTime = 0.65, Cooldown = 13 },
									[2] = { Name = "Windstorm Fury", Slot = 2, Range = 16, CastTime = 0.85, Cooldown = 15 },
									[3] = { Name = "Stone Coffin", Slot = 3, Range = 22, CastTime = 0.70, Cooldown = 16 },
									[4] = { Name = "Expulsive Push", Slot = 4, Range = 16, CastTime = 0.45, Cooldown = 14 },
								},
								Awakening = {
									[1] = { Name = "Cosmic Strike", Slot = 1, Range = 40, CastTime = 1.3 },
									[2] = { Name = "Psychic Ricochet", Slot = 2, Range = 35, CastTime = 1.2 },
									[3] = { Name = "Terrible Tornado", Slot = 3, Range = 38, CastTime = 1.5 },
									[4] = { Name = "Sky Snatcher", Slot = 4, Range = 45, CastTime = 1.6 },
								},
								ComboSequence = {
									{ Kind = "Skill", Slot = 1, Delay = 0.68 },
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 2, Delay = 0.85 },
									{ Kind = "Skill", Slot = 3, Delay = 0.72 },
									{ Kind = "Skill", Slot = 4, Delay = 0.48 },
								},
							},
							Suiryu = {
								DisplayName = "Martial Artist (Suiryu)",
								AttributeNames = { "Purple", "Suiryu", "Martial Artist" },
								M1Animations = {
									"rbxassetid://17889471098",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Bullet Barrage", Slot = 1, Range = 14, CastTime = 0.85, Cooldown = 13 },
									[2] = {
										Name = "Vanishing Kick",
										Slot = 2,
										Range = 16,
										CastTime = 0.55,
										Cooldown = 14,
										GapCloser = _T,
									},
									[3] = {
										Name = "Whirlwind Drop",
										Slot = 3,
										Range = 13,
										CastTime = 0.65,
										Cooldown = 15,
										Launcher = _T,
									},
									[4] = { Name = "Head First", Slot = 4, Range = 18, CastTime = 0.50, Cooldown = 14 },
								},
								Awakening = {
									[1] = { Name = "Grand Fissure", Slot = 1, Range = 26, CastTime = 1.2 },
									[2] = { Name = "Twin Fangs", Slot = 2, Range = 20, CastTime = 1.1 },
									[3] = { Name = "Earth Splitting Strike", Slot = 3, Range = 32, CastTime = 1.4 },
									[4] = { Name = "Rising Dragon", Slot = 4, Range = 25, CastTime = 1.5 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 1, Delay = 0.85 },
									{ Kind = "DashExtend", Delay = 0.25 },
									{ Kind = "Skill", Slot = 3, Delay = 0.68 },
									{ Kind = "Skill", Slot = 2, Delay = 0.58 },
									{ Kind = "Skill", Slot = 4, Delay = 0.52 },
								},
							},
							ChildEmperor = {
								DisplayName = "Tech Prodigy (Child Emperor)",
								AttributeNames = { "Tech", "ChildEmperor", "Child Emperor", "Tech Prodigy" },
								M1Animations = {
									"rbxassetid://104895379416342",
									"rbxassetid://10469630950",
									"rbxassetid://10469639222",
									"rbxassetid://10469643643",
								},
								Skills = {
									[1] = { Name = "Weboom", Slot = 1, Range = 18, CastTime = 0.55, Cooldown = 12 },
									[2] = { Name = "Trinity Tear", Slot = 2, Range = 15, CastTime = 0.70, Cooldown = 14 },
									[3] = { Name = "Plasma Cannon", Slot = 3, Range = 38, CastTime = 0.65, Cooldown = 16, Ranged = _T },
									[4] = { Name = "Twinfangs", Slot = 4, Range = 16, CastTime = 0.60, Cooldown = 15 },
								},
								Awakening = {
									[1] = { Name = "Brave Giant", Slot = 1, Range = 28, CastTime = 1.2 },
									[2] = { Name = "Photon Ray", Slot = 2, Range = 45, CastTime = 1.3 },
									[3] = { Name = "Gigavolt Smash", Slot = 3, Range = 30, CastTime = 1.4 },
									[4] = { Name = "Plasma Barrage", Slot = 4, Range = 42, CastTime = 1.5 },
								},
								ComboSequence = {
									{ Kind = "M1", Count = 3, Delay = 0.22 },
									{ Kind = "Skill", Slot = 2, Delay = 0.72 },
									{ Kind = "DashExtend", Delay = 0.25 },
									{ Kind = "Skill", Slot = 4, Delay = 0.62 },
									{ Kind = "Skill", Slot = 1, Delay = 0.55 },
									{ Kind = "Skill", Slot = 3, Delay = 0.65 },
								},
							},
						}
						function bV:DetectEquippedCharacter()
							local bW = self:GetCharacter()
							if bW then
								local bX = bW:GetAttribute("Character")
								if type(bX) == "string" and #bX > 0 then
									local bY = _slw(bX)
									for bZ, b0 in _pr(self.CHARACTER_CATALOG) do
										if _slw(bZ) == bY then
											return bZ, b0
										end
										for _, b1 in _ip(b0.AttributeNames) do
											if _slw(b1) == bY then
												return bZ, b0
											end
										end
									end
								end
							end
							for bX, bY in _pr(self.CHARACTER_CATALOG) do
								for _, bZ in _ip(bY.Skills) do
									if self:FindToolByName(bZ.Name) then
										return bX, bY
									end
								end
							end
							return "Garou", self.CHARACTER_CATALOG.Garou
						end
					end
					do
						local function bW()
							local fn = bV.Runtime.ActiveLockCleanup
							if type(fn) == "function" then
								_pc(fn)
								bV.Runtime.ActiveLockCleanup = nil
							end
							local _, bX = bV:GetCharParts()
							if bX then
								_pc(function()
									bX.AutoRotate = _T
								end)
							end
						end
						local function bX()
							local fn = bV.Runtime.LoopReworkLockCleanup
							if type(fn) == "function" then
								_pc(fn)
								bV.Runtime.LoopReworkLockCleanup = nil
							end
							local _, bY = bV:GetCharParts()
							if bY then
								_pc(function()
									bY.AutoRotate = _T
								end)
							end
						end
						function bV:ForceJumpDoJump(bY, bZ)
							if bH.ForceJumpEnabled == _F then
								return _F
							end
							if not self.Runtime.ForceJumpReady then
								return _F
							end
							self.Runtime.ForceJumpReady = _F
							_pc(function()
								if bY and bY.Parent then
									bY.PlatformStand = _F
									bY.Jump = _T
									bY:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end)
							if bZ and bZ.Parent then
								_pc(function()
									local b0 = bZ.AssemblyLinearVelocity
									bZ.AssemblyLinearVelocity = _vn(b0.X, _tn(bH.ForceJumpUpwardVelocity) or 52, b0.Z)
								end)
							end
							local b0 = (_tn(bH.ForceJumpDebounceTime) or 60) / 100
							_tkd(b0, function()
								self.Runtime.ForceJumpReady = _T
							end)
							return _T
						end
						function bV:StartHorizontalLockLerp(bY, bZ, b0, b1, b2)
							if not bY or not bY.Parent then
								return nil
							end
							local _, b3, b4 = self:GetCharParts()
							if not b3 or not b4 then
								return nil
							end
							if (bZ or 0) <= 0 then
								return nil
							end
							local b5 = b3.AutoRotate
							local b6 = tick()
							local b7 = b6 + bZ
							local r = _tn(b1) or 6
							local b8 = _mc(_tn(b0) or 0.85, 0.05, 1)
							local b9 = nil
							local function b_()
								if b9 then
									bV:SafeDisconnect(b9)
									b9 = nil
								end
								if b3 and b3.Parent and b5 ~= nil then
									_pc(function()
										b3.AutoRotate = b5
									end)
								end
							end
							b9 = bL.RenderStepped:Connect(function()
								local ca = tick()
								local ce = b2 and bH.autoLockJump or bH.loopRework
								local cg = b2 and bH.autoLockJumpBlocked or bH.loopReworkBlocked
								if S.Unloaded or not ce or cg or ca >= b7 then
									b_()
									return
								end
								local ci = bV:GetTargetRoot(bY)
								local _, cj, ck = bV:GetCharParts()
								if not ci or not cj or not ck then
									b_()
									return
								end
								cj.AutoRotate = _F
								local cm = _mc((ca - b6) / _mx(bZ, 0.01), 0, 1)
								local cn = cm * math.pi * 2
								local co = _vn(math.cos(cn) * r, 0, math.sin(cn) * r)
								local cp = ci.Position + co
								local cq = _vn(ci.Position.X, cp.Y, ci.Position.Z)
								if (cq - cp).Magnitude > 0.05 then
									local cr = _CF.lookAt(cp, cq)
									ck.CFrame = ck.CFrame:Lerp(cr, b8)
								end
							end)
							return b_
						end
						function bV:RunLoopReworkSequence()
							if bH.loopReworkDebounce or bH.loopReworkBlocked or not bH.loopRework then
								return
							end
							bH.loopReworkDebounce = _T
							_tks(function()
								local _, bY, bZ = self:GetCharParts()
								if bY and bZ and bH.ForceJumpEnabled then
									self:ForceJumpDoJump(bY, bZ)
									_tkw(_tn(bH.loopReworkWaitJump) or 0.03)
								end
								local b0 = self:GetPingCompensatedSeconds(bH.postDashWait or 0.12, 0.8)
								_tkw(b0)
								if bH.loopRework and not bH.loopReworkBlocked and not S.Unloaded then
									local b1 = self:FindBestTarget(_tn(bH.loopReworkTargetRadius) or 35)
									if b1 then
										bX()
										local b2 = self:StartHorizontalLockLerp(
											b1,
											_tn(bH.loopReworkLockDuration) or 0.32,
											_tn(bH.loopReworkResponsiveness) or 0.85,
											_tn(bH.loopRadius) or 6,
											_F
										)
										self.Runtime.LoopReworkLockCleanup = b2
									end
								end
								_tkd(_tn(bH.loopReworkCooldown) or 0.65, function()
									bH.loopReworkDebounce = _F
								end)
							end)
						end
						function bV:RunAutoLockJumpSequence()
							if bH.autoLockJumpDebounce or bH.autoLockJumpBlocked or not bH.autoLockJump then
								return
							end
							bH.autoLockJumpDebounce = _T
							_tks(function()
								local _, bY, bZ = self:GetCharParts()
								if bY and bZ then
									_pc(function()
										bY.Jump = _T
										bY:ChangeState(Enum.HumanoidStateType.Jumping)
									end)
									_pc(function()
										local v = bZ.AssemblyLinearVelocity
										bZ.AssemblyLinearVelocity =
											_vn(v.X, _tn(bH.autoLockJumpForceJumpHeight) or 52, v.Z)
									end)
								end
								_tkw(self:GetPingCompensatedSeconds(_tn(bH.autoLockJumpWaitJump) or 0.04, 0.6))
								local b0 = self:FindBestTarget(_tn(bH.autoLockJumpTargetRadius) or 35)
								if b0 and bH.autoLockJump and not bH.autoLockJumpBlocked and not S.Unloaded then
									bW()
									local b1 = self:StartHorizontalLockLerp(
										b0,
										_tn(bH.autoLockJumpLockDuration) or 0.28,
										_tn(bH.autoLockJumpResponsiveness) or 0.85,
										_tn(bH.loopRadius) or 6,
										_T
									)
									self.Runtime.ActiveLockCleanup = b1
								end
								_tkd(0.65, function()
									bH.autoLockJumpDebounce = _F
								end)
							end)
						end
						function bV:HookLoopReworkCharacter(bY)
							local c = bY or self:GetCharacter()
							if not c then
								return
							end
							local _, _, _, bZ = self:GetCharParts(c)
							if not bZ then
								return
							end
							self:TrackConn(
								"LoopRework",
								"anim",
								bZ.AnimationPlayed:Connect(function(b0)
									if not bH.loopRework or bH.loopReworkDebounce or bH.loopReworkBlocked then
										return
									end
									local b1 = b0 and b0.Animation and _ts(b0.Animation.AnimationId) or ""
									if _sfi(b1, self.ANIM_IDS.FrontDash, 1, _T) then
										self:RunLoopReworkSequence()
									end
								end)
							)
						end
						function bV:HookAutoLockJumpCharacter(bY)
							local c = bY or self:GetCharacter()
							if not c then
								return
							end
							local _, _, _, bZ = self:GetCharParts(c)
							if not bZ then
								return
							end
							self:TrackConn(
								"AutoLockJump",
								"anim",
								bZ.AnimationPlayed:Connect(function(b0)
									if not bH.autoLockJump or bH.autoLockJumpDebounce or bH.autoLockJumpBlocked then
										return
									end
									local b1 = b0 and b0.Animation and _ts(b0.Animation.AnimationId) or ""
									if _sfi(b1, self.ANIM_IDS.FrontDash, 1, _T) then
										self:RunAutoLockJumpSequence()
									end
								end)
							)
						end
						function bV:SetLoopReworkEnabled(bY)
							bH.loopRework = bY == _T
							self:ClearConnGroup("LoopRework")
							bX()
							bH.loopReworkDebounce = _F
							bH.loopReworkBlocked = _F
							if not bH.loopRework then
								return
							end
							if bS then
								if bS.Character then
									self:HookLoopReworkCharacter(bS.Character)
								end
								self:TrackConn(
									"LoopRework",
									"charAdded",
									bS.CharacterAdded:Connect(function(bZ)
										_tkw(0.35)
										if bH.loopRework then
											self:HookLoopReworkCharacter(bZ)
										end
									end)
								)
							end
							local bZ = 0
							self:TrackConn(
								"LoopRework",
								"blockChecker",
								bL.Heartbeat:Connect(function(dt)
									if not bH.loopRework or S.Unloaded then
										return
									end
									bZ = bZ + (dt or 0)
									if bZ < 0.12 then
										return
									end
									bZ = 0
									local b0 = self:ScanLiveForBlockingModel()
									if b0 then
										if not bH.loopReworkBlocked then
											bH.loopReworkBlocked = _T
											bX()
										end
									elseif bH.loopReworkBlocked then
										bH.loopReworkBlocked = _F
										self:HookLoopReworkCharacter()
									end
								end)
							)
						end
						function bV:SetAutoLockJumpEnabled(bY)
							bH.autoLockJump = bY == _T
							self:ClearConnGroup("AutoLockJump")
							bW()
							bH.autoLockJumpDebounce = _F
							bH.autoLockJumpBlocked = _F
							if not bH.autoLockJump then
								return
							end
							if bS then
								if bS.Character then
									self:HookAutoLockJumpCharacter(bS.Character)
								end
								self:TrackConn(
									"AutoLockJump",
									"charAdded",
									bS.CharacterAdded:Connect(function(bZ)
										_tkw(0.35)
										if bH.autoLockJump then
											self:HookAutoLockJumpCharacter(bZ)
										end
									end)
								)
							end
							local bZ = 0
							self:TrackConn(
								"AutoLockJump",
								"blockChecker",
								bL.Heartbeat:Connect(function(dt)
									if not bH.autoLockJump or S.Unloaded then
										return
									end
									bZ = bZ + (dt or 0)
									if bZ < 0.12 then
										return
									end
									bZ = 0
									local b0 = self:ScanLiveForBlockingModel()
									if b0 then
										if not bH.autoLockJumpBlocked then
											bH.autoLockJumpBlocked = _T
											bW()
										end
									elseif bH.autoLockJumpBlocked then
										bH.autoLockJumpBlocked = _F
										self:HookAutoLockJumpCharacter()
									end
								end)
							)
						end
					end
					do
						function bV:RemoveHookDashHighlight()
							if self.Runtime.HookDashHighlight then
								self:SafeDestroy(self.Runtime.HookDashHighlight)
								self.Runtime.HookDashHighlight = nil
							end
						end
						function bV:AddHookDashHighlight(bW)
							self:RemoveHookDashHighlight()
							local bX = bW
							if _tf(bW) == "Instance" and bW:IsA("Player") then
								bX = bW.Character
							end
							if not bX or not bX.Parent then
								return
							end
							local hl = _iw("Highlight")
							hl.Name = "_KH_HookDashTarget"
							hl.FillColor = bH.sideDashTargetColor or _cr(0, 210, 255)
							hl.OutlineColor = _cn(1, 1, 1)
							hl.FillTransparency = 0.65
							hl.OutlineTransparency = 0.25
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = bX
							hl.Parent = bX
							self.Runtime.HookDashHighlight = hl
						end
						function bV:HookDashSilentAim(bW, bX)
							local _, bY, bZ = self:GetCharParts()
							local b0 = self:GetTargetRoot(bW)
							if not bY or not bZ or not b0 then
								return _F
							end
							local b1 = (bX == -1) and -1 or 1
							local b2 = _tn(bH.hookDashPrediction) or 0.12
							local b3 = b0.Position + (b0.AssemblyLinearVelocity * b2)
							local b4 = b0.CFrame.RightVector * ((_tn(bH.hookDashDistance) or 6) * b1)
							local b5 = b3 + b4
							self:ProjectHorizontalVelocity(bZ, b5, _tn(bH.hookDashDuration) or 0.25)
							if not bH.hookDashSilent then
								local b6 = _CF.lookAt(bZ.Position, _vn(b3.X, bZ.Position.Y, b3.Z))
								bZ.CFrame = bZ.CFrame:Lerp(b6, 0.85)
							end
							_tkd(_tn(bH.hookDashDuration) or 0.25, function()
								self:StopHookDashLV()
							end)
							return _T
						end
						function bV:PerformHookDashFull()
							local bW = bH.hookDashTarget or self:FindBestTarget(_tn(bH.hookDashRange) or 55)
							if not bW or not self:IsTargetAlive(bW) then
								if bF then
									bF:Notify({ Title = "Hook Dash", Description = "PerformFull failed: no target", Time = 2 })
								end
								return _F
							end
							local bX = self:GetTargetRoot(bW)
							local _, _, bY = self:GetCharParts()
							if not bX or not bY then
								return _F
							end
							local bZ = bY.CFrame:PointToObjectSpace(bX.Position).X >= 0 and 1 or -1
							self:FireSideDash(bZ == 1)
							_tkd((_tn(bH.hookDashDelay) or 40) / 1000, function()
								if bH.hookDash and not S.Unloaded then
									self:HookDashSilentAim(bW, bZ)
								end
							end)
							return _T
						end
						function bV:SetHookDashExtended(bW)
							bH.hookDash = bW == _T
							self:ClearConnGroup("HookDash")
							self:StopHookDashLV()
							if not bH.hookDash then
								bH.hookDashTarget = nil
								bH.hookDashToggled = _F
								self:RemoveHookDashHighlight()
								return
							end
							self:TrackConn(
								"HookDash",
								"playerRemoving",
								bK.PlayerRemoving:Connect(function(bX)
									if bH.hookDashTarget == bX then
										self:RemoveHookDashHighlight()
										bH.hookDashTarget = nil
										bH.hookDashToggled = _F
									end
								end)
							)
							self:TrackConn(
								"HookDash",
								"watcher",
								bL.Heartbeat:Connect(function()
									local t = bH.hookDashTarget
									if t and not self:IsTargetAlive(t) then
										self:RemoveHookDashHighlight()
										bH.hookDashTarget = nil
										bH.hookDashToggled = _F
									end
								end)
							)
							self:TrackConn(
								"HookDash",
								"input",
								bM.InputBegan:Connect(function(bX, bY)
									if bY or not bH.hookDash then
										return
									end
									if bX.KeyCode == Enum.KeyCode.V then
										local bZ = self:FindTargetFromMouseOrTouch(nil, _tn(bH.hookDashRange) or 55)
										if bZ then
											bH.hookDashTarget = bZ
											bH.hookDashToggled = _T
											self:AddHookDashHighlight(bZ)
										end
									elseif bX.KeyCode == Enum.KeyCode.C then
										self:PerformHookDashFull()
									end
								end)
							)
						end
						function bV:UpdateSideDashColor(bW)
							if _tf(bW) == "Color3" then
								bH.sideDashTargetColor = bW
								bH.sideDashTargetColorR = _mf(bW.R * 255)
								bH.sideDashTargetColorG = _mf(bW.G * 255)
								bH.sideDashTargetColorB = _mf(bW.B * 255)
							end
							if self.Runtime.SideDashHighlight and self.Runtime.SideDashHighlight.Parent then
								local c = _cr(
									bH.sideDashTargetColorR or 0,
									bH.sideDashTargetColorG or 210,
									bH.sideDashTargetColorB or 255
								)
								self.Runtime.SideDashHighlight.FillColor = c
								self.Runtime.SideDashHighlight.OutlineColor = c
							end
						end
						function bV:ShowSideDashHighlight(bW)
							if self.Runtime.SideDashHighlight then
								self:SafeDestroy(self.Runtime.SideDashHighlight)
								self.Runtime.SideDashHighlight = nil
							end
							if not bH.sideDashShow or not bW then
								return
							end
							local bX = bW:IsA("Player") and bW.Character or bW
							if not bX or not bX.Parent then
								return
							end
							local c = _cr(
								bH.sideDashTargetColorR or 0,
								bH.sideDashTargetColorG or 210,
								bH.sideDashTargetColorB or 255
							)
							local hl = _iw("Highlight")
							hl.Name = "_KH_SideDashTarget"
							hl.FillColor = c
							hl.OutlineColor = c
							hl.FillTransparency = 0.8
							hl.OutlineTransparency = 0.3
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = bX
							hl.Parent = bX
							self.Runtime.SideDashHighlight = hl
						end
						function bV:ExecuteSideDashAssist(bW)
							local bX = os.clock()
							if bX - (self.Runtime.SideDashLastTrigger or 0) < (_tn(bH.sideDashCooldown) or 0.45) then
								return _F
							end
							local bY = bW or self:FindTargetFromMouseOrTouch(nil, _tn(bH.sideDashRange) or 45)
							local bZ = self:GetTargetRoot(bY)
							local _, b0, b1 = self:GetCharParts()
							if not bZ or not b0 or not b1 then
								return _F
							end
							self.Runtime.SideDashLastTrigger = bX
							self:ShowSideDashHighlight(bY)
							local b2 = _tn(bH.sideDashPrediction) or 0.12
							local b3 = bZ.Position + (bZ.AssemblyLinearVelocity * b2)
							local b4 = b1.CFrame:PointToObjectSpace(b3)
							local b5 = b4.X >= 0
							self:FireSideDash(b5)
							local b6 = b5 and 1 or -1
							local b7 = b3 + (bZ.CFrame.RightVector * ((_tn(bH.sideDashDistance) or 6) * b6))
							_tkd((_tn(bH.sideDashDelay) or 30) / 1000, function()
								if not bH.sideDashEnabled or S.Unloaded then
									return
								end
								local _, b8, b9 = self:GetCharParts()
								if not b8 or not b9 then
									return
								end
								if bH.sideDashSilent then
									b8.AutoRotate = _F
								end
								local b_ = _CF.lookAt(b9.Position, _vn(b3.X, b9.Position.Y, b3.Z))
								b9.CFrame = b9.CFrame:Lerp(b_, _mc(_tn(bH.sideDashSmoothness) or 0.75, 0.1, 1))
								self:ProjectHorizontalVelocity(b9, b7, _tn(bH.sideDashDuration) or 0.22)
								_tkd(_tn(bH.sideDashDuration) or 0.22, function()
									self:StopHookDashLV()
									if b8 and b8.Parent then
										b8.AutoRotate = _T
									end
								end)
							end)
							return _T
						end
						function bV:SetSideDashExtended(bW)
							bH.sideDashEnabled = bW == _T
							self:ClearConnGroup("SideDash")
							if self.Runtime.SideDashHighlight then
								self:SafeDestroy(self.Runtime.SideDashHighlight)
								self.Runtime.SideDashHighlight = nil
							end
							if not bH.sideDashEnabled then
								return
							end
							self:TrackConn(
								"SideDash",
								"touchDoubleTap",
								bM.InputBegan:Connect(function(bX, bY)
									if bY or not bH.sideDashEnabled then
										return
									end
									if bX.UserInputType == Enum.UserInputType.Touch then
										local bZ = os.clock()
										if
											bZ - (self.Runtime.SideDashLastTap or 0)
											< self.TIMING_CONSTANTS.DOUBLE_TAP_WINDOW
										then
											local t = self:FindTargetFromMouseOrTouch(
												_v2(bX.Position.X, bX.Position.Y),
												_tn(bH.sideDashRange) or 45
											)
											if t then
												self:ExecuteSideDashAssist(t)
											end
										end
										self.Runtime.SideDashLastTap = bZ
									elseif
										bX.UserInputType == Enum.UserInputType.Keyboard
										and bX.KeyCode == Enum.KeyCode.Q
									then
										local t = self:FindTargetFromMouseOrTouch(nil, _tn(bH.sideDashRange) or 45)
										if t then
											self:ExecuteSideDashAssist(t)
										end
									end
								end)
							)
						end
						function bV:DashClipDisableNoclip()
							for bW, bX in _pr(self.Runtime.DashClipSavedCollide) do
								if bW and bW.Parent then
									_pc(function()
										bW.CanCollide = bX
									end)
								end
							end
							table.clear(self.Runtime.DashClipSavedCollide)
							bH.dashclipActive = _F
						end
						function bV:DashClipEnableNoclip()
							local bW = self:GetCharacter()
							if not bW then
								return
							end
							for _, bX in _ip(bW:GetDescendants()) do
								if bX:IsA("BasePart") then
									if self.Runtime.DashClipSavedCollide[bX] == nil then
										self.Runtime.DashClipSavedCollide[bX] = bX.CanCollide
									end
									bX.CanCollide = _F
								end
							end
							bH.dashclipActive = _T
						end
						function bV:DashClipTriggerWithTimer()
							if bH.dashclipUnloaded or not bH.dashclipEnabled then
								return
							end
							self:DashClipEnableNoclip()
							self.Runtime.DashClipNoclipToken = (self.Runtime.DashClipNoclipToken or 0) + 1
							local bW = self.Runtime.DashClipNoclipToken
							local bX = (_tn(bH.dashclipEnableDuration) or 350) / 1000
							_tkd(bX, function()
								if bH.dashclipUnloaded or bW ~= self.Runtime.DashClipNoclipToken then
									return
								end
								self:DashClipDisableNoclip()
							end)
						end
						function bV:DashClipConnectHumanoid(bW)
							if bH.dashclipUnloaded or not bW or not bW.Parent then
								return
							end
							if self.DynamicConnections.DashClipHumanoids[bW] then
								return
							end
							self.DynamicConnections.DashClipHumanoids[bW] = _T
							local bX = self:GetCharacter()
							if bX and bW.Parent == bX then
								self:TrackConn(
									"DashClip",
									"localAnim",
									bW.AnimationPlayed:Connect(function(bY)
										local bZ = bY and bY.Animation and _ts(bY.Animation.AnimationId):match("%d+")
											or ""
										if bZ == (bH.dashclipTargetAnimationId or self.ANIM_IDS.FrontDash) then
											self:DashClipTriggerWithTimer()
										end
									end)
								)
							end
							self:TrackConn(
								"DashClip",
								"died_" .. _ts(bW),
								bW.Died:Connect(function()
									self.DynamicConnections.DashClipHumanoids[bW] = nil
								end)
							)
						end
						function bV:SetDashClipExtended(bW)
							bH.dashclipEnabled = bW == _T
							bH.dashclipUnloaded = not bH.dashclipEnabled
							self:ClearConnGroup("DashClip")
							table.clear(self.DynamicConnections.DashClipHumanoids)
							self:DashClipDisableNoclip()
							if not bH.dashclipEnabled then
								return
							end
							local bX = self:GetCharacter()
							if bX then
								local bY = bX:FindFirstChildOfClass("Humanoid")
								if bY then
									self:DashClipConnectHumanoid(bY)
								end
							end
							if bS then
								self:TrackConn(
									"DashClip",
									"charAdded",
									bS.CharacterAdded:Connect(function(bY)
										_tkw(0.2)
										if bH.dashclipEnabled and not bH.dashclipUnloaded then
											local h = bY:FindFirstChildOfClass("Humanoid")
												or bY:WaitForChild("Humanoid", 3)
											if h then
												self:DashClipConnectHumanoid(h)
											end
										end
									end)
								)
							end
						end
						function bV:SetNoEndLagExtended(bW)
							bH.noEndLag = bW == _T
							self:ClearConnGroup("NoEndLag")
							self.Runtime.NoEndLagArmed = _F
							self.Runtime.NoEndLagWindowUntil = 0
							if not bH.noEndLag then
								return
							end
							local function bX(c)
								local _, _, _, bY = self:GetCharParts(c)
								if not bY then
									return
								end
								self:TrackConn(
									"NoEndLag",
									"anim",
									bY.AnimationPlayed:Connect(function(tr)
										local bZ = tr and tr.Animation and _ts(tr.Animation.AnimationId):match("%d+")
											or ""
										if bZ == self.ANIM_IDS.SideDashRight or bZ == self.ANIM_IDS.SideDashLeft then
											self.Runtime.NoEndLagArmed = _T
											self.Runtime.NoEndLagWindowUntil = os.clock()
												+ self.TIMING_CONSTANTS.NO_END_LAG_WINDOW
											_tkd(self.TIMING_CONSTANTS.NO_END_LAG_WINDOW, function()
												self.Runtime.NoEndLagArmed = _F
											end)
										end
									end)
								)
							end
							if bS then
								if bS.Character then
									bX(bS.Character)
								end
								self:TrackConn(
									"NoEndLag",
									"charAdded",
									bS.CharacterAdded:Connect(function(c)
										_tkw(0.25)
										if bH.noEndLag then
											bX(c)
										end
									end)
								)
							end
							self:TrackConn(
								"NoEndLag",
								"input",
								bM.InputBegan:Connect(function(bY, bZ)
									if bZ or not bH.noEndLag then
										return
									end
									if
										bY.KeyCode == Enum.KeyCode.Q
										and self.Runtime.NoEndLagArmed
										and os.clock() <= self.Runtime.NoEndLagWindowUntil
									then
										self:FireDashQW()
										self.Runtime.NoEndLagArmed = _F
									end
								end)
							)
						end
						function bV:RunDashTimerBar(bW, bX, bY)
							if not bW or not bX then
								return
							end
							if bW:GetAttribute("Active") then
								return
							end
							bW:SetAttribute("Active", _T)
							bW.Visible = _T
							local bZ = tick()
							local b0 = _mx(_tn(bY) or self.TIMING_CONSTANTS.DASH_COOLDOWN_BAR_SECONDS, 0.1)
							_tks(function()
								while bW.Parent and not S.Unloaded do
									local b1 = tick() - bZ
									if b1 >= b0 then
										break
									end
									local b2 = _mc(1 - (b1 / b0), 0, 1)
									bX.Size = _un(b2, 0, 1, 0)
									bX.BackgroundColor3 = _cn(b2, 1 - b2, 0)
									_tkw(0.03)
								end
								if bW.Parent then
									bW.Visible = _F
									bW:SetAttribute("Active", _F)
								end
							end)
						end
					end
					do
						function bV:DoKyotoCombo()
							if self.Runtime.KyotoRunning then
								return _F
							end
							local _, bW, bX = self:GetCharParts()
							if not bW or not bX then
								return _F
							end
							local bY, bZ = self:FindBestTarget(_tn(bH.kakyoDistance) or 14)
							local b0 = self:GetTargetRoot(bY)
							if not b0 or bZ > (_tn(bH.kakyoDistance) or 14) then
								return _F
							end
							self.Runtime.KyotoRunning = _T
							self.Runtime.KyotoLastAutoRotate = bW.AutoRotate
							bW.AutoRotate = _F
							local b1 = _CF.lookAt(bX.Position, _vn(b0.Position.X, bX.Position.Y, b0.Position.Z))
							bX.CFrame = b1
							local b2 = self:FindToolByName("Lethal Whirlwind Stream")
							if b2 then
								self:FireMoveTool(b2)
							else
								self:SafeSendKey(Enum.KeyCode.Two, 35)
							end
							local b3 = self:GetPingCompensatedSeconds((_tn(bH.kakyoStartDelay) or 180) / 1000, 0.7)
							_tkw(b3)
							local b4 = _tn(bH.kakyoAutoRotateLockTime) or 0.35
							local b5 = _tn(bH.kakyoMoveDuration) or 0.25
							local b6 = tick() + b4
							local b7 = nil
							b7 = bL.Heartbeat:Connect(function()
								if tick() >= b6 or not bH.kakyoAutoEnabled or S.Unloaded then
									if b7 then
										bV:SafeDisconnect(b7)
										b7 = nil
									end
									if bW and bW.Parent then
										bW.AutoRotate = self.Runtime.KyotoLastAutoRotate
									end
									return
								end
								local b8 = self:GetTargetRoot(bY)
								local _, b9, b_ = self:GetCharParts()
								if b8 and b9 and b_ then
									b9.AutoRotate = _F
									local ca = _CF.lookAt(b_.Position, b8.Position + _vn(0, 2, 0))
									b_.CFrame = b_.CFrame:Lerp(ca, 0.75)
								end
							end)
							self:TrackConn("Kyoto", "watcher", b7)
							self:FireDashQW()
							_tkw(b5)
							self.Runtime.KyotoRunning = _F
							return _T
						end
						function bV:SetKyotoExtended(bW)
							bH.kakyoAutoEnabled = bW == _T
							self:ClearConnGroup("Kyoto")
							if not bH.kakyoAutoEnabled then
								self.Runtime.KyotoRunning = _F
								local _, bX = self:GetCharParts()
								if bX then
									bX.AutoRotate = _T
								end
								return
							end
							local function bX(c)
								local _, _, _, bY = self:GetCharParts(c)
								if not bY then
									return
								end
								self:TrackConn(
									"Kyoto",
									"anim",
									bY.AnimationPlayed:Connect(function(tr)
										if not bH.kakyoAutoEnabled or self.Runtime.KyotoRunning then
											return
										end
										local bZ = tr and tr.Animation and _ts(tr.Animation.AnimationId) or ""
										if _sfi(bZ, self.ANIM_IDS.FlowingWater, 1, _T) then
											_tks(function()
												self:DoKyotoCombo()
											end)
										end
									end)
								)
							end
							if bS then
								if bS.Character then
									bX(bS.Character)
								end
								self:TrackConn(
									"Kyoto",
									"charAdded",
									bS.CharacterAdded:Connect(function(c)
										_tkw(0.25)
										if bH.kakyoAutoEnabled then
											bX(c)
										end
									end)
								)
							end
						end
						function bV:PerformLethalWhirlwindDunk()
							if self.Runtime.WhirlwindTeleporting then
								return _F
							end
							local _, _, bW = self:GetCharParts()
							if not bW then
								return _F
							end
							self.Runtime.WhirlwindTeleporting = _T
							local bX = self:GetPingCompensatedSeconds((_tn(bH.lethalDashDelay) or 120) / 1000, 0.75)
							_tkw(bX)
							local _, _, bY = self:GetCharParts()
							if bY and bY.Parent and (bH.autoWhirlwindDunk or bH.lethalDashEnabled) then
								local bZ = _tn(bH.lethalDashLiftHeight) or 70
								bY.CFrame = bY.CFrame + _vn(0, _mn(bZ * 0.1, 10), 0)
								bY.AssemblyLinearVelocity =
									_vn(bY.AssemblyLinearVelocity.X, bZ, bY.AssemblyLinearVelocity.Z)
								self:FireDashQW()
							end
							_tkd(0.6, function()
								self.Runtime.WhirlwindTeleporting = _F
							end)
							return _T
						end
						function bV:AutoTwistedStepBack()
							local _, _, bW = self:GetCharParts()
							if not bW then
								return _F
							end
							local bX = _tn(bH.autoTwistedStepBack) or 4
							bW.CFrame = bW.CFrame * _cf(0, 0, bX)
							return _T
						end
						function bV:AutoTwistedUseRemote()
							local bW = self:GetPingCompensatedSeconds(_tn(bH.autoTwistedDelayBeforeRemote) or 0.08, 0.6)
							_tkw(bW)
							if bH.autoTwistedUseRemote ~= _F then
								self:FireDashQW()
							else
								self:SafeSendKey(Enum.KeyCode.Q, 35)
							end
						end
						function bV:RunInstantTwisted()
							if self.Runtime.AutoTwistedCooldown then
								return _F
							end
							self.Runtime.AutoTwistedCooldown = _T
							_tks(function()
								self:AutoTwistedStepBack()
								self:AutoTwistedUseRemote()
								_tkd(0.6, function()
									self.Runtime.AutoTwistedCooldown = _F
								end)
							end)
							return _T
						end
						function bV:ExecuteSupaTech(bW, bX)
							local _, _, bY = self:GetCharParts()
							local bZ = self:GetTargetRoot(bW)
							if not bY or not bZ then
								return _F
							end
							local b0 = bX and (_tn(bH.supaV2TeleportDistance) or 5) or (_tn(bH.supaBehindOffset) or 4)
							local b1 = 0
							if (bX and bH.supaV2RandomAngle) or (not bX and bH.supaRandomMovement) then
								b1 = _mr(math.random(-35, 35))
							end
							local b2 = bZ.CFrame * _ca(0, b1, 0) * _cf(0, 0, bH.supaBehindEnabled ~= _F and b0 or -b0)
							local b3 = _CF.lookAt(b2.Position, bZ.Position)
							local b4 = _mc((_tn(bH.supaLockPercent) or 85) / 100, 0.1, 1)
							bY.CFrame = bY.CFrame:Lerp(b3, b4)
							local b5 = bX and (_tn(bH.supaV2Speed) or 90) or (_tn(bH.supaSpeed) or 80)
							bY.AssemblyLinearVelocity = b3.LookVector * b5
							self:FireM1(45)
							return _T
						end
						function bV:OnSupaTriggered(bW)
							local bX = bW and "SupaV2DetectBusy" or "SupaDetectBusy"
							if self.Runtime[bX] then
								return
							end
							self.Runtime[bX] = _T
							_tks(function()
								local bY = bW and (_tn(bH.supaV2Delay) or 80) or (_tn(bH.supaDelay) or 80)
								local bZ =
									self:GetPingCompensatedSeconds((bY / 1000) + (_tn(bH.detectBuffer) or 0.04), 0.7)
								_tkw(bZ)
								local b0 = self:FindBestTarget(50)
								if b0 and ((bW and bH.supaV2) or (not bW and bH.supa)) and not S.Unloaded then
									self:ExecuteSupaTech(b0, bW)
								end
								_tkd(_tn(bH.comboStepCooldown) or 0.35, function()
									self.Runtime[bX] = _F
								end)
							end)
						end
						function bV:UpperGraspMatchAnimId(bW)
							if not bW then
								return _F
							end
							local s = _ts(bW)
							if self.UPPER_GRASP_SET[s] then
								return _T
							end
							local bX = _smt(s, "%d+")
							if bX and (self.UPPER_GRASP_SET[bX] or self.UPPER_GRASP_SET["rbxassetid://" .. bX]) then
								return _T
							end
							return _F
						end
						function bV:UpperGraspFindClosestTarget(bW, bX)
							local bY = _tn(bH.upperGraspSearchRadius) or 25
							local bZ = workspace:FindFirstChild("Live")
							if not bZ or not bX then
								return nil
							end
							local b0, b1 = nil, bY
							for _, b2 in _ip(bZ:GetChildren()) do
								if b2:IsA("Model") and b2 ~= bW then
									local b3 = b2:FindFirstChild("Torso")
										or b2:FindFirstChild("UpperTorso")
										or b2:FindFirstChild("HumanoidRootPart")
										or b2:FindFirstChild("Head")
									if b3 and b3:IsA("BasePart") then
										local d = (bX.Position - b3.Position).Magnitude
										if d <= b1 then
											b1 = d
											b0 = b3
										end
									end
								end
							end
							return b0
						end
						function bV:UpperGraspPerformGrasp()
							local bW, _, bX = self:GetCharParts()
							if not bW or not bX then
								return _F
							end
							local bY = self:UpperGraspFindClosestTarget(bW, bX)
							if not bY then
								return _F
							end
							local bZ = _cf(bY.Position + _vn(0, 3.2, 0), bY.Position)
							local b0 = _tn(bH.upperGraspTweenTime) or 0.18
							if bN and b0 > 0 then
								bN:Create(bX, _tw(b0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { CFrame = bZ })
									:Play()
							else
								bX.CFrame = bZ
							end
							return _T
						end
						function bV:SetUpperGraspExtended(bW)
							bH.upperGrasp = bW == _T
							self:ClearConnGroup("UpperGrasp")
							bH.upperGraspCooldown = _F
							if not bH.upperGrasp then
								return
							end
							local function bX(c)
								local _, _, _, bY = self:GetCharParts(c)
								if not bY then
									return
								end
								self:TrackConn(
									"UpperGrasp",
									"anim",
									bY.AnimationPlayed:Connect(function(tr)
										if not bH.upperGrasp or bH.upperGraspCooldown then
											return
										end
										if
											tr
											and tr.Animation
											and self:UpperGraspMatchAnimId(tr.Animation.AnimationId)
										then
											bH.upperGraspCooldown = _T
											local bZ = self:GetPingCompensatedSeconds(
												(_tn(bH.upperGraspAfterDelay) or 80) / 100,
												0.5
											)
											_tkd(bZ, function()
												if bH.upperGrasp and not S.Unloaded then
													self:UpperGraspPerformGrasp()
												end
												_tkd((_tn(bH.upperGraspCooldownSeconds) or 1.5) / 10, function()
													bH.upperGraspCooldown = _F
												end)
											end)
										end
									end)
								)
							end
							if bS then
								if bS.Character then
									bX(bS.Character)
								end
								self:TrackConn(
									"UpperGrasp",
									"charAdded",
									bS.CharacterAdded:Connect(function(c)
										_tkw(0.35)
										if bH.upperGrasp then
											bX(c)
										end
									end)
								)
							end
						end
						function bV:SetAutoSurfExtended(bW)
							bH.autoSurf = bW == _T
							self:ClearConnGroup("AutoSurf")
							self.Runtime.AutoSurfActive = _F
							self.Runtime.AutoSurfTweening = _F
							if not bH.autoSurf then
								return
							end
							local function bX()
								local _, _, _, bY = self:GetCharParts()
								if not bY then
									return _F
								end
								local ok, bZ = _pc(bY.GetPlayingAnimationTracks, bY)
								if ok and type(bZ) == "table" then
									for _, tr in _ip(bZ) do
										local b0 = tr.Animation and _ts(tr.Animation.AnimationId) or ""
										if _sfi(b0, self.ANIM_IDS.HuntersSurf, 1, _T) then
											return _T
										end
									end
								end
								return _F
							end
							self:TrackConn(
								"AutoSurf",
								"render",
								bL.RenderStepped:Connect(function()
									if not bH.autoSurf or S.Unloaded or self.Runtime.AutoSurfTweening then
										return
									end
									if bX() then
										local _, _, bY = self:GetCharParts()
										if bY and bN then
											self.Runtime.AutoSurfTweening = _T
											local bZ = bY.CFrame * _cf(0, 0, -22)
											local tw = bN:Create(
												bY,
												_tw(0.32, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
												{ CFrame = bZ }
											)
											tw:Play()
											tw.Completed:Once(function()
												self.Runtime.AutoSurfTweening = _F
											end)
										end
									end
								end)
							)
						end
						function bV:ExecuteTrueDownSlam()
							local _, _, bW = self:GetCharParts()
							if not bW then
								return _F
							end
							local bX = bW.AssemblyLinearVelocity
							bW.AssemblyLinearVelocity = _vn(bX.X, 48, bX.Z)
							return _T
						end
						function bV:PerformM1ResetMacro()
							local _, _, bW = self:GetCharParts()
							local bX = self:FindBestTarget(_tn(bH.m1ResetDistance) or 12)
							local bY = self:GetTargetRoot(bX)
							if not bW or not bY then
								return _F
							end
							local bZ = _tn(bH.m1ResetRotation) or 35
							local b0 = (math.random(1, 2) == 1) and 1 or -1
							bW.CFrame = bW.CFrame * _ca(0, _mr(bZ * b0), 0)
							self:FireSideDash(b0 == 1)
							_tkd(self.TIMING_CONSTANTS.M1_RESET_STEP_DURATION, function()
								if not S.Unloaded then
									local _, _, b1 = self:GetCharParts()
									local b2 = self:GetTargetRoot(bX)
									if b1 and b2 then
										b1.CFrame =
											_CF.lookAt(b1.Position, _vn(b2.Position.X, b1.Position.Y, b2.Position.Z))
									end
									self:FireM1(45)
								end
							end)
							return _T
						end
						function bV:YoyoDetach()
							self:ClearConnGroup("Yoyo")
							self:SafeDestroy(self.Runtime.YoyoAlignPos)
							self:SafeDestroy(self.Runtime.YoyoAlignOri)
							self:SafeDestroy(self.Runtime.YoyoFollowPart)
							self.Runtime.YoyoAlignPos = nil
							self.Runtime.YoyoAlignOri = nil
							self.Runtime.YoyoFollowPart = nil
						end
						function bV:YoyoAttach(bW)
							self:YoyoDetach()
							local _, _, bX = self:GetCharParts()
							local bY = self:GetTargetRoot(bW)
							if not bX or not bY then
								return _F
							end
							local bZ = _iw("Attachment")
							bZ.Name = "_KH_YoyoAtt0"
							bZ.Parent = bX
							local b0 = _iw("Part")
							b0.Name = "YOYOFollowPart"
							b0.Anchored = _T
							b0.CanCollide = _F
							b0.Transparency = 1
							b0.Size = _vn(1, 1, 1)
							b0.CFrame = bY.CFrame
							b0.Parent = workspace
							local b1 = _iw("Attachment")
							b1.Parent = b0
							local ap = _iw("AlignPosition")
							ap.Attachment0 = bZ
							ap.Attachment1 = b1
							ap.Responsiveness = 45
							ap.Parent = bX
							local ao = _iw("AlignOrientation")
							ao.Attachment0 = bZ
							ao.Attachment1 = b1
							ao.Responsiveness = 45
							ao.Parent = bX
							self.Runtime.YoyoFollowPart = b0
							self.Runtime.YoyoAlignPos = ap
							self.Runtime.YoyoAlignOri = ao
							self:TrackConn(
								"Yoyo",
								"follow",
								bL.RenderStepped:Connect(function()
									if not b0.Parent or not bY.Parent or not bH.yoyo or S.Unloaded then
										self:YoyoDetach()
										return
									end
									b0.CFrame = bY.CFrame * _cf(0, 0, 3.5)
								end)
							)
							return _T
						end
						function bV:KittyDetach()
							self:ClearConnGroup("Kitty")
							self:SafeDestroy(self.Runtime.KittyAlignPos)
							self:SafeDestroy(self.Runtime.KittyAlignOri)
							self:SafeDestroy(self.Runtime.KittyFollowPart)
							self.Runtime.KittyAlignPos = nil
							self.Runtime.KittyAlignOri = nil
							self.Runtime.KittyFollowPart = nil
						end
						function bV:KittyAttach(bW)
							self:KittyDetach()
							local _, _, bX = self:GetCharParts()
							local bY = self:GetTargetRoot(bW)
							if not bX or not bY then
								return _F
							end
							local bZ = _iw("Attachment")
							bZ.Name = "_KH_KittyAtt0"
							bZ.Parent = bX
							local b0 = _iw("Part")
							b0.Name = "KittyFollowPart"
							b0.Anchored = _T
							b0.CanCollide = _F
							b0.Transparency = 1
							b0.Size = _vn(1, 1, 1)
							b0.CFrame = bY.CFrame * _cf(0, _tn(bH.kittyHeightOffset) or 2.5, 3)
							b0.Parent = workspace
							local b1 = _iw("Attachment")
							b1.Parent = b0
							local ap = _iw("AlignPosition")
							ap.Attachment0 = bZ
							ap.Attachment1 = b1
							ap.Responsiveness = 55
							ap.Parent = bX
							local ao = _iw("AlignOrientation")
							ao.Attachment0 = bZ
							ao.Attachment1 = b1
							ao.Responsiveness = 55
							ao.Parent = bX
							self.Runtime.KittyFollowPart = b0
							self.Runtime.KittyAlignPos = ap
							self.Runtime.KittyAlignOri = ao
							self:TrackConn(
								"Kitty",
								"follow",
								bL.RenderStepped:Connect(function()
									if not b0.Parent or not bY.Parent or not bH.kittyTech or S.Unloaded then
										self:KittyDetach()
										return
									end
									b0.CFrame = _CF.lookAt(
										bY.Position + _vn(0, _tn(bH.kittyHeightOffset) or 2.5, 0),
										bY.Position
									)
								end)
							)
							return _T
						end
						function bV:PerformKibaTech()
							local _, _, bW = self:GetCharParts()
							local bX = self:FindBestTarget(_tn(bH.kibaDistance) or 24)
							local bY = self:GetTargetRoot(bX)
							if not bW or not bY then
								return _F
							end
							local bZ = self:GetPingCompensatedSeconds((_tn(bH.kibaDelayMs) or 85) / 1000, 0.7)
							_tkw(bZ)
							if not bH.kibaTech or S.Unloaded then
								return _F
							end
							local b0 = bY.CFrame * _cf(0, 1.5, 4)
							bW.CFrame = _CF.lookAt(b0.Position, bY.Position)
							self:FireM1(45)
							return _T
						end
						function bV:PerformTechHelper()
							local _, _, bW = self:GetCharParts()
							local bX = self:FindBestTarget(35)
							local bY = self:GetTargetRoot(bX)
							if not bW or not bY then
								return _F
							end
							local bZ = self:GetPingCompensatedSeconds((_tn(bH.techHelperDelay) or 90) / 1000, 0.65)
							_tkw(bZ)
							if not bH.techHelper or S.Unloaded then
								return _F
							end
							local b0 = bH.techHelperLookUp and 6 or -4
							local b1 = bY.Position + _vn(0, b0, 0)
							local b2 = _mc((_tn(bH.techHelperLockPercent) or 85) / 100, 0.1, 1)
							bW.CFrame = bW.CFrame:Lerp(_CF.lookAt(bW.Position, b1), b2)
							return _T
						end
						function bV:PerformBackdashCancel()
							local _, bW, bX = self:GetCharParts()
							if not bW or not bX then
								return _F
							end
							local bY = self:GetPingCompensatedSeconds((_tn(bH.backdashCancelDelay) or 140) / 1000, 0.65)
							_tkw(bY)
							if not bH.backdashCancel or S.Unloaded then
								return _F
							end
							_pc(function()
								bW.Jump = _T
								bW:ChangeState(Enum.HumanoidStateType.Jumping)
							end)
							self:FireM1(35)
							return _T
						end
						function bV:RunOreoTechMacro()
							if self.Runtime.OreoRunning then
								return _F
							end
							local bW = self:FindBestTarget(28)
							local bX = self:GetTargetRoot(bW)
							local _, _, bY = self:GetCharParts()
							if not bX or not bY then
								return _F
							end
							self.Runtime.OreoRunning = _T
							_tks(function()
								local bZ = self:GetPingCompensatedSeconds((_tn(bH.oreoStepDelay) or 110) / 1000, 0.6)
								for _ = 1, 3 do
									if not bH.oreoTech or S.Unloaded or not self:IsTargetAlive(bW) then
										break
									end
									self:FireM1(35)
									_tkw(0.21)
								end
								if bH.oreoTech and self:IsTargetAlive(bW) then
									self:FireDashQW()
									local b0 = self:StartHorizontalLockLerp(bW, 0.28, 0.9, _tn(bH.loopRadius) or 6, _F)
									_tkw(bZ)
									if b0 then
										_pc(b0)
									end
									self:ExecuteTrueDownSlam()
									self:FireM1(45)
								end
								_tkd(0.45, function()
									self.Runtime.OreoRunning = _F
								end)
							end)
							return _T
						end
						function bV:HookExtendedTechAnimations(bW)
							local c = bW or self:GetCharacter()
							if not c then
								return
							end
							local _, _, _, bX = self:GetCharParts(c)
							if not bX then
								return
							end
							self:TrackConn(
								"TechHelper",
								"anim",
								bX.AnimationPlayed:Connect(function(bY)
									if S.Unloaded or not bY or not bY.Animation then
										return
									end
									local bZ = _ts(bY.Animation.AnimationId)
									if bH.supa and _sfi(bZ, self.ANIM_IDS.FrontDash, 1, _T) then
										self:OnSupaTriggered(_F)
									end
									if bH.supaV2 and _sfi(bZ, self.ANIM_IDS.LethalWhirlwind, 1, _T) then
										self:OnSupaTriggered(_T)
									end
									if
										(bH.autoTwisted or bH.instantTwisted) and _sfi(
											bZ,
											self.ANIM_IDS.M1Fourth,
											1,
											_T
										)
									then
										self:RunInstantTwisted()
									end
									if bH.autoWhirlwindDunk and _sfi(bZ, self.ANIM_IDS.LethalWhirlwind, 1, _T) then
										_tks(function()
											self:PerformLethalWhirlwindDunk()
										end)
									end
									if bH.kibaTech and _sfi(bZ, self.ANIM_IDS.FrontDash, 1, _T) then
										_tks(function()
											self:PerformKibaTech()
										end)
									end
									if bH.kittyTech and self.YOYO_SET[bZ] then
										local b0 = self:FindBestTarget(_tn(bH.kittyDistanceLimit) or 35)
										if b0 then
											self:KittyAttach(b0)
											_tkd(0.4, function()
												self:KittyDetach()
											end)
										end
									end
									if bH.yoyo and self.YOYO_SET[bZ] and not self.Runtime.YoyoCooldownActive then
										local b0 = self:FindBestTarget(_tn(bH.yoyoDistanceLimit) or 35)
										if b0 then
											self.Runtime.YoyoCooldownActive = _T
											self:YoyoAttach(b0)
											_tkd(0.45, function()
												self:YoyoDetach()
											end)
											_tkd(_tn(bH.yoyoCooldown) or 1.0, function()
												self.Runtime.YoyoCooldownActive = _F
											end)
										end
									end
									if bH.backdashCancel and _sfi(bZ, self.ANIM_IDS.SideDashLeft, 1, _T) then
										_tks(function()
											self:PerformBackdashCancel()
										end)
									end
								end)
							)
						end
					end
					do
						function bV:GetCharacterAwakeningReady()
							local bW = self:GetCharacter()
							if not bW then
								return _F
							end
							for _, bX in _ip({ "Ultimate", "Awakening", "UltCharge", "Mode" }) do
								local bY = bW:GetAttribute(bX)
								if type(bY) == "number" and bY >= 100 then
									return _T
								elseif bY == _T then
									return _T
								end
							end
							local bX = bS and bS:FindFirstChild("PlayerGui")
							if bX then
								local bY = bX:FindFirstChild("Bar", _T) or bX:FindFirstChild("MagicHealth", _T)
								if bY and bY:IsA("GuiObject") then
									local bZ = bY:FindFirstChild("Fill", _T) or bY:FindFirstChild("Bar", _T)
									if bZ and bZ:IsA("GuiObject") and bZ.Size.X.Scale >= 0.99 then
										return _T
									end
								end
							end
							return _F
						end
						function bV:TryAutoUlt()
							if not bH.autoUltEnabled or S.Unloaded then
								return _F
							end
							local bW = os.clock()
							if
								bW - (self.Runtime.AutoUltLastTrigger or 0) < self.TIMING_CONSTANTS.ULT_TRIGGER_COOLDOWN
							then
								return _F
							end
							local _, bX = self:GetCharParts()
							if not bX or bX.Health <= 0 or bX.MaxHealth <= 0 then
								return _F
							end
							local bY = (bX.Health / bX.MaxHealth) * 100
							if bY > (_tn(bH.autoUltHealthThreshold) or 45) then
								return _F
							end
							if bH.autoUltRequireTarget then
								local bZ = self:FindBestTarget(35)
								if not bZ then
									return _F
								end
							end
							if not self:GetCharacterAwakeningReady() then
								return _F
							end
							self.Runtime.AutoUltLastTrigger = bW
							if not self:FireCommunicate(self.PAYLOADS.Awakening()) then
								self:SafeSendKey(Enum.KeyCode.G, 45)
							end
							return _T
						end
						function bV:FindNearbyWallForTarget(bW, bX)
							local bY = self:GetTargetRoot(bW)
							if not bY then
								return nil, nil
							end
							local bZ = self:GetCharacter()
							local b0 = bW:IsA("Player") and bW.Character or bW
							local b1 = _RP.new()
							b1.FilterType = Enum.RaycastFilterType.Blacklist
							local b2 = {}
							if bZ then
								_tin(b2, bZ)
							end
							if b0 then
								_tin(b2, b0)
							end
							b1.FilterDescendantsInstances = b2
							local b3 = _tn(bX) or 14
							local b4 = { _vn(1, 0, 0), _vn(-1, 0, 0), _vn(0, 0, 1), _vn(0, 0, -1) }
							local b5, b6 = nil, b3
							for _, d in _ip(b4) do
								local b7 = workspace:Raycast(bY.Position, d * b3, b1)
								if b7 and b7.Instance and b7.Instance.CanCollide then
									local b8 = (b7.Position - bY.Position).Magnitude
									if b8 < b6 then
										b6 = b8
										b5 = b7
									end
								end
							end
							return b5, b6
						end
						function bV:ExecuteWallCombo()
							local bW = self:FindBestTarget(22)
							local bX = self:GetTargetRoot(bW)
							local _, _, bY = self:GetCharParts()
							if not bX or not bY then
								return _F
							end
							local bZ = self:FindNearbyWallForTarget(bW, _tn(bH.wallComboCheckDist) or 14)
							if not bZ then
								return _F
							end
							local b0 = (bZ.Position - bX.Position).Unit
							local b1 = bX.Position - (b0 * 3.5)
							bY.CFrame = _CF.lookAt(b1, bZ.Position)
							self:FireM1(45)
							return _T
						end
						function bV:RunAutoCombo()
							if self.Runtime.AutoComboRunning or not bH.autoComboEnabled or S.Unloaded then
								return _F
							end
							local bW = os.clock()
							if bW - (self.Runtime.AutoComboLastRun or 0) < 0.8 then
								return _F
							end
							local bX = self:FindBestTarget(_tn(bH.autoComboRange) or 18)
							if not bX or not self:IsTargetAlive(bX) then
								return _F
							end
							self.Runtime.AutoComboRunning = _T
							self.Runtime.AutoComboLastRun = bW
							_tks(function()
								local bY = bH.autoComboCharacter
								local bZ, b0
								if bY and bY ~= "Auto Detect" and self.CHARACTER_CATALOG[bY] then
									bZ = bY
									b0 = self.CHARACTER_CATALOG[bY]
								else
									bZ, b0 = self:DetectEquippedCharacter()
								end
								for _, b1 in _ip(b0.ComboSequence) do
									if not bH.autoComboEnabled or S.Unloaded or not self:IsTargetAlive(bX) then
										break
									end
									local _, _, b2 = self:GetCharParts()
									local b3 = self:GetTargetRoot(bX)
									if not b2 or not b3 then
										break
									end
									b2.CFrame =
										_CF.lookAt(b2.Position, _vn(b3.Position.X, b2.Position.Y, b3.Position.Z))
									if b1.Kind == "M1" and bH.autoComboIncludeM1 then
										for _ = 1, (b1.Count or 3) do
											if not bH.autoComboEnabled or not self:IsTargetAlive(bX) then
												break
											end
											self:FireM1(35)
											_tkw(self:GetPingCompensatedSeconds(b1.Delay or 0.22, 0.4))
										end
									elseif b1.Kind == "Skill" then
										local b4 = b0.Skills[b1.Slot]
										if b4 then
											if not self:FireMoveTool(b4.Name) then
												self:FireMoveTool(b4.Slot)
											end
											_tkw(self:GetPingCompensatedSeconds(b1.Delay or 0.6, 0.5))
										end
									elseif b1.Kind == "DashExtend" and bH.autoComboDashExtend then
										self:FireDashQW()
										_tkw(self:GetPingCompensatedSeconds(b1.Delay or 0.25, 0.6))
									elseif b1.Kind == "Tech" and b1.TechName == "Kyoto" and bZ == "Garou" then
										self:DoKyotoCombo()
										_tkw(b1.Delay or 0.45)
									end
								end
								self.Runtime.AutoComboRunning = _F
							end)
							return _T
						end
						function bV:FindNearestEnvironmentalInteractable(bW)
							local _, _, bX = self:GetCharParts()
							if not bX then
								return nil, math.huge
							end
							local bY, bZ = nil, _tn(bW) or 25
							local b0 = workspace:FindFirstChild("Map") or workspace
							for _, b1 in _ip(b0:GetDescendants()) do
								if (b1:IsA("ProximityPrompt") and b1.Enabled) or b1:IsA("ClickDetector") then
									local b2 = b1.Parent
									if b2 and b2:IsA("BasePart") then
										local d = (bX.Position - b2.Position).Magnitude
										if d < bZ then
											bZ = d
											bY = b1
										end
									elseif b2 and b2:IsA("Model") then
										local pp = b2.PrimaryPart or b2:FindFirstChildWhichIsA("BasePart")
										if pp then
											local d = (bX.Position - pp.Position).Magnitude
											if d < bZ then
												bZ = d
												bY = b1
											end
										end
									end
								end
							end
							return bY, bZ
						end
						function bV:TriggerEnvironmentalInteractable(bW)
							if not bW or _tf(bW) ~= "Instance" then
								return _F
							end
							if bW:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then
								return _pc(fireproximityprompt, bW)
							elseif bW:IsA("ClickDetector") and type(fireclickdetector) == "function" then
								return _pc(fireclickdetector, bW)
							end
							local bX = bW:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bX and type(fireproximityprompt) == "function" then
								return _pc(fireproximityprompt, bX)
							end
							local bY = bW:FindFirstChildWhichIsA("ClickDetector", _T)
							if bY and type(fireclickdetector) == "function" then
								return _pc(fireclickdetector, bY)
							end
							return _F
						end
						function bV:UpdateVoidSafetyCheck()
							local _, bW, bX = self:GetCharParts()
							if not bW or not bX or bW.Health <= 0 then
								return
							end
							local bY = _tn(bH.voidMinY) or 320
							if bX.Position.Y >= bY and bW.FloorMaterial ~= Enum.Material.Air then
								self.Runtime.LastSafeGroundCF = bX.CFrame
								return
							end
							if not bH.voidSaveEnabled then
								return
							end
							if bX.Position.Y < bY then
								local bZ = os.clock()
								if
									bZ - (self.Runtime.LastVoidRescueAt or 0)
									< self.TIMING_CONSTANTS.VOID_RESCUE_COOLDOWN
								then
									return
								end
								self.Runtime.LastVoidRescueAt = bZ
								local b0 = self.Runtime.LastSafeGroundCF
									or (bE.TELEPORTS and (bE.TELEPORTS["Middle of Map"] or bE.TELEPORTS.Baseplate))
									or _cf(148, 441, 26)
								bX.AssemblyLinearVelocity = _V3.zero
								bX.CFrame = b0 + _vn(0, 4, 0)
								if bF then
									bF:Notify({
										Title = "Void Recovery",
										Description = "Returned safely above void threshold",
										Time = 2,
									})
								end
							end
						end
					end
					do
						local function bW(bX)
							if not bF then
								return _F
							end
							if bF.Options and bF.Options[bX] ~= nil then
								return _F
							end
							if bF.Toggles and bF.Toggles[bX] ~= nil then
								return _F
							end
							return _T
						end
						local bX = bG.Dashes
						local bY = bG.Techs
						if bX and type(bX.AddGroupbox) == "function" then
							local bZ = bX:AddGroupbox("AutoLock & Extended Dash", "target")
							if bW("AutoLockJump") then
								local b0 = bZ:AddToggle("AutoLockJump", {
									Text = "Auto Lock Jump",
									Description = "Jump + horizontal orbit lock during front dashes",
									Default = _F,
									Callback = function(v)
										bV:SetAutoLockJumpEnabled(v)
									end,
								})
								if type(bF.BindKeybind) == "function" then
									bF:BindKeybind(b0, { Default = Enum.KeyCode.X, Mode = "Toggle" })
								end
							end
							if bW("AutoLockJumpRadius") then
								bZ:AddSlider("AutoLockJumpRadius", {
									Text = "AutoLock Search Radius",
									Default = 35,
									Min = 10,
									Max = 80,
									Decimals = 0,
									Callback = function(v)
										bH.autoLockJumpTargetRadius = _tn(v) or 35
										bH.loopReworkTargetRadius = bH.autoLockJumpTargetRadius
									end,
								})
							end
							if bW("AutoLockJumpHeight") then
								bZ:AddSlider("AutoLockJumpHeight", {
									Text = "AutoLock Jump Height",
									Default = 52,
									Min = 20,
									Max = 110,
									Decimals = 0,
									Callback = function(v)
										bH.autoLockJumpForceJumpHeight = _tn(v) or 52
									end,
								})
							end
							if bW("HookDashSilent") then
								bZ:AddToggle("HookDashSilent", {
									Text = "Hook Dash Silent Aim",
									Description = "Projects dash velocity without snapping camera",
									Default = _F,
									Callback = function(v)
										bH.hookDashSilent = v
									end,
								})
							end
							if bW("HookDashDistance") then
								bZ:AddSlider("HookDashDistance", {
									Text = "Hook Dash Side Offset",
									Default = 6,
									Min = 2,
									Max = 16,
									Decimals = 1,
									Callback = function(v)
										bH.hookDashDistance = _tn(v) or 6
									end,
								})
							end
							if bW("SideDashShow") then
								bZ:AddToggle("SideDashShow", {
									Text = "Side Dash Highlight",
									Description = "Highlights active Side Dash target",
									Default = _F,
									Callback = function(v)
										bH.sideDashShow = v
										if not v and bV.Runtime.SideDashHighlight then
											bV:SafeDestroy(bV.Runtime.SideDashHighlight)
											bV.Runtime.SideDashHighlight = nil
										end
									end,
								})
							end
							if bW("SideDashTargetColor") then
								bZ:AddColorPicker("SideDashTargetColor", {
									Text = "Side Dash Target Color",
									Default = _cr(0, 210, 255),
									Callback = function(b0)
										bV:UpdateSideDashColor(b0)
									end,
								})
							end
						end
						if bY and type(bY.AddGroupbox) == "function" then
							local bZ = bY:AddGroupbox("Extended Techs & Macros", "cpu")
							if bW("KibaTech") then
								bZ:AddToggle("KibaTech", {
									Text = "Enable Kiba Tech",
									Description = "Does Kiba tech for you when you dash",
									Default = _F,
									Callback = function(v)
										bH.kibaTech = v
									end,
								})
							end
							if bW("KittyTech") then
								bZ:AddToggle("KittyTech", {
									Text = "Enable Kitty Tech",
									Description = "Vertical AlignPosition + AlignOrientation lock on dash",
									Default = _F,
									Callback = function(v)
										bH.kittyTech = v
										if not v then
											bV:KittyDetach()
										end
									end,
								})
							end
							if bW("M1Reset") then
								local b0 = bZ:AddToggle("M1Reset", {
									Text = "M1 Reset Macro",
									Description = "Side-step dash reset into instant M1 chain",
									Default = _F,
									Callback = function(v)
										bH.m1Reset = v
										if v then
											bV:PerformM1ResetMacro()
										end
									end,
								})
								if type(bF.BindKeybind) == "function" then
									bF:BindKeybind(b0, { Default = Enum.KeyCode.R, Mode = "Toggle" })
								end
							end
							if bW("BackdashCancel") then
								bZ:AddToggle("BackdashCancel", {
									Text = "Backdash Cancel",
									Description = "Cancels side/back dash endlag with jump + M1",
									Default = _F,
									Callback = function(v)
										bH.backdashCancel = v
									end,
								})
							end
							if bW("OreoTech") then
								local b0 = bZ:AddToggle("OreoTech", {
									Text = "Oreo Tech Macro",
									Description = "Chains M1 x3 + Loop Orbit + True Downslam",
									Default = _F,
									Callback = function(v)
										bH.oreoTech = v
										if v then
											bV:RunOreoTechMacro()
										end
									end,
								})
								if type(bF.BindKeybind) == "function" then
									bF:BindKeybind(b0, { Default = Enum.KeyCode.T, Mode = "Toggle" })
								end
							end
							if bW("SupaSpeed") then
								bZ:AddSlider("SupaSpeed", {
									Text = "Supa Speed (x10)",
									Default = 80,
									Min = 20,
									Max = 180,
									Decimals = 0,
									Callback = function(v)
										bH.supaSpeed = _tn(v) or 80
									end,
								})
							end
							if bW("UpperGraspRadius") then
								bZ:AddSlider("UpperGraspRadius", {
									Text = "Upper Grasp Radius",
									Default = 25,
									Min = 8,
									Max = 60,
									Decimals = 0,
									Callback = function(v)
										bH.upperGraspSearchRadius = _tn(v) or 25
									end,
								})
							end
							local b0 = bY:AddGroupbox("Character Auto Combo & Ult", "swords")
							if bW("AutoComboCharacter") then
								b0:AddDropdown("AutoComboCharacter", {
									Text = "Combo Character",
									Description = "Character moveset used by Auto Combo",
									Values = {
										"Auto Detect",
										"Saitama",
										"Garou",
										"Genos",
										"Sonic",
										"MetalBat",
										"Atomic",
										"Tatsumaki",
										"Suiryu",
										"ChildEmperor",
									},
									Default = "Auto Detect",
									Callback = function(v)
										bH.autoComboCharacter = v
									end,
								})
							end
							if bW("AutoComboEnabled") then
								local b1 = b0:AddToggle("AutoComboEnabled", {
									Text = "Auto Combo",
									Description = "Executes full M1 + skill + dash extend chains",
									Default = _F,
									Callback = function(v)
										bH.autoComboEnabled = v
										if v then
											bV:RunAutoCombo()
										end
									end,
								})
								if type(bF.BindKeybind) == "function" then
									bF:BindKeybind(b1, { Default = Enum.KeyCode.B, Mode = "Toggle" })
								end
							end
							if bW("AutoUltEnabled") then
								b0:AddToggle("AutoUltEnabled", {
									Text = "Auto Ult / Awakening",
									Description = "Activates Awakening when HP drops below threshold",
									Default = _F,
									Callback = function(v)
										bH.autoUltEnabled = v
									end,
								})
							end
							if bW("AutoUltThreshold") then
								b0:AddSlider("AutoUltThreshold", {
									Text = "Auto Ult HP %",
									Default = 45,
									Min = 10,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										bH.autoUltHealthThreshold = _tn(v) or 45
									end,
								})
							end
							if bW("WallComboEnabled") then
								b0:AddToggle("WallComboEnabled", {
									Text = "Wall Combo Assist",
									Description = "Snaps behind target facing nearest wall for extenders",
									Default = _F,
									Callback = function(v)
										bH.wallComboEnabled = v
										if v then
											bV:ExecuteWallCombo()
										end
									end,
								})
							end
							if bW("VoidRecoveryEnabled") then
								b0:AddToggle("VoidRecoveryEnabled", {
									Text = "Anti-Void Recovery",
									Description = "Teleports back above the arena if knocked under Y threshold",
									Default = _F,
									Callback = function(v)
										bH.voidSaveEnabled = v
									end,
								})
							end
							b0:AddButton({
								Text = "Use Nearest Trashcan / Prompt",
								Description = "Triggers nearest map ProximityPrompt or ClickDetector",
								Func = function()
									local b1 = bV:FindNearestEnvironmentalInteractable(35)
									if b1 and bV:TriggerEnvironmentalInteractable(b1) then
										if bF then
											bF:Notify({ Title = "Environment", Description = "Triggered " .. b1.Name, Time = 2 })
										end
									elseif bF then
										bF:Notify({
											Title = "Environment",
											Description = "No nearby prompt/trashcan found",
											Time = 2,
										})
									end
								end,
							})
						end
						if bS then
							if bS.Character then
								bT("InitTechExtChar", function()
									bV:HookExtendedTechAnimations(bS.Character)
								end)
							end
							bV:TrackConn(
								"TechHelper",
								"charAdded",
								bS.CharacterAdded:Connect(function(bZ)
									_tkw(0.35)
									if not S.Unloaded then
										bV:HookExtendedTechAnimations(bZ)
									end
								end)
							)
						end
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "TechsExtMaintenance",
							fn = function()
								if S.Unloaded then
									return
								end
								if bH.autoUltEnabled then
									bV:TryAutoUlt()
								end
								if bH.voidSaveEnabled then
									bV:UpdateVoidSafetyCheck()
								end
								if bH.autoComboEnabled and not bV.Runtime.AutoComboRunning then
									bV:RunAutoCombo()
								end
								if bH.wallComboEnabled then
									bV:ExecuteWallCombo()
								end
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							bH.dashclipUnloaded = _T
							bH.autoLockJump = _F
							bH.loopRework = _F
							bH.autoComboEnabled = _F
							bH.autoUltEnabled = _F
							bH.wallComboEnabled = _F
							bH.voidSaveEnabled = _F
							bV:YoyoDetach()
							bV:KittyDetach()
							bV:StopHookDashLV()
							bV:RemoveHookDashHighlight()
							bV:SafeDestroy(bV.Runtime.SideDashHighlight)
							bV.Runtime.SideDashHighlight = nil
							bV:DashClipDisableNoclip()
							for bZ in _pr(bV.DynamicConnections) do
								bV:ClearConnGroup(bZ)
							end
							local _, bZ = bV:GetCharParts()
							if bZ then
								_pc(function()
									bZ.AutoRotate = _T
									bZ.PlatformStand = _F
								end)
							end
						end)
					end
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
		do
			local bD = (function()
				return function(bE)
					local bF = bE.Players or game:GetService("Players")
					local bG = bE.RunService or game:GetService("RunService")
					local bH = bE.TweenService or game:GetService("TweenService")
					local bI = bE.UserInputService or game:GetService("UserInputService")
					local bJ = bE.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bK = bE.TextChatService or game:GetService("TextChatService")
					local bL = bE.VirtualInputManager or game:GetService("VirtualInputManager")
					local bM = bE.VirtualUser or game:GetService("VirtualUser")
					local bN = game:GetService("Workspace")
					local bO = game:GetService("Debris")
					local bP = bE.LocalPlayer or bF.LocalPlayer
					local S = bE.S
					local bQ = bE.State or S.State
					local bR = bE.Conns or S.Connections
					local bS = bE.Helpers
					local bT = bE.Library
					local bU = bE.Tabs
					local bV = bE.safeCall or bS.safeCall
					local bW = bE.clearConn or bS.clearConn
					local bX = bE.DefenseExt or {}
					bE.DefenseExt = bX
					local bY = {}
					local bZ = {}
					local b0 =
						{ highlights = {}, blockIndicators = {}, arrowIndicators = {}, hitboxAdornments = {}, yoyoParts = {} }
					local b1 = {}
					local b2 = {}
					local b3 = nil
					do
						local b4 = {
							AutoBlock = _F,
							BlockDistance = 14,
							m1AfterBlock = _F,
							m1AfterBlockDelay = 0.04,
							m1AfterBlockCooldown = 0.45,
							autoCounter = _F,
							autoCounterDistance = 14,
							counterCooldown = 1.25,
							m1Catch = _F,
							m1Range = 12,
							m1Hold = 60,
							m1Pred = 50,
							m1Block = _F,
							m2Block = _F,
							m1Reset = _F,
							m1ResetDistance = 8,
							m1ResetRotation = 180,
							HitboxAbuse = _F,
							hitboxAngle = 90,
							hitboxDelay = 20,
							hitboxDuration = 140,
							hitboxSilentLock = _F,
							simpleShowHitbox = _F,
							hitboxColor = _cr(255, 85, 85),
							sigmaESP = _F,
							sigmaColor = _cr(255, 0, 0),
							counterToxic = _F,
							counterToxicRange = 14,
							counterToxicCooldown = 2.5,
							BlockIndicator = _F,
							arrowIndicator = _F,
							autoDodge = _F,
							autoDodgeDistance = 14,
							autoDodgeDelay = 30,
							autoDodgeCooldown = 0.85,
							antiRagdoll = _F,
							ragdoll = _F,
							ragdollLoop = _F,
							noStun = _F,
							noSlow = _F,
							noFatigue = _F,
							noEndLag = _F,
							autoJump = _F,
							forceJumpEnabled = _F,
							forceJumpVelocity = 55,
							forceJumpDebounceTime = 0.35,
							fastDash = _F,
							dashclipEnabled = _F,
							noClip = _F,
							onlyTorsoCollisions = _F,
							respawnAtDeath = _F,
							upperGrasp = _F,
							upperGraspSearchRadius = 25,
							upperGraspAfterDelay = 80,
							upperGraspTweenTime = 0.18,
							upperGraspCooldownSeconds = 1.5,
							upperGraspCooldown = _F,
							autoWhirlwindDunk = _F,
							lethalDashDelay = 120,
							autoSurf = _F,
							yoyo = _F,
							yoyoDistanceLimit = 35,
							yoyoCooldown = 1.0,
							techHelper = _F,
							techHelperDelay = 90,
							techHelperHold = 120,
							techHelperLockPercent = 85,
							techHelperLookUp = _T,
							autoLockJump = _F,
							autoLockJumpTargetRadius = 28,
							autoLockJumpForceJumpHeight = 55,
							autoLockJumpLockDuration = 350,
							autoLockJumpResponsiveness = 85,
							autoLockJumpWaitDetect = 40,
							autoLockJumpWaitJump = 50,
							autoLockJumpWaitRemote = 30,
							autoLockJumpBlockAnimId = "10471478869",
							autoLockJumpBlocked = _F,
							autoLockJumpDebounce = _F,
							loopRework = _F,
							loopReworkBlocked = _F,
							loopReworkDebounce = _F,
							orbitEnabled = _F,
							orbitRadius = 8,
							orbitHeight = 2,
							orbitSpeed = 4,
							aimlock = _F,
							aimlockSmoothness = 0.35,
						}
						for k, v in _pr(b4) do
							if bQ[k] == nil then
								bQ[k] = v
							end
						end
					end
					local b4 = {
						["10470389827"] = _T,
						["10471478869"] = _T,
						["104703898270"] = _T,
						["15099756132"] = _T,
						["12534735382"] = _T,
					}
					local b5 = {
						["12351854556"] = _T,
						["15311685628"] = _T,
						["15943915877"] = _T,
						["15944317351"] = _T,
						["16023456135"] = _T,
						["18181589384"] = _T,
						["13630786846"] = _T,
						["13797458730"] = _T,
					}
					local b6 = {
						["10469493270"] = _T,
						["10469630950"] = _T,
						["10469639222"] = _T,
						["10469643643"] = _T,
						["13532562418"] = _T,
						["13532600125"] = _T,
						["13532604085"] = _T,
						["13294471966"] = _T,
						["13491635433"] = _T,
						["13296577783"] = _T,
						["13295919399"] = _T,
						["13295936866"] = _T,
						["13370310513"] = _T,
						["13390230973"] = _T,
						["13378751717"] = _T,
						["13378708199"] = _T,
						["14004222985"] = _T,
						["13997092940"] = _T,
						["14001963401"] = _T,
						["14136436157"] = _T,
						["15259161390"] = _T,
						["15240216931"] = _T,
						["15240176873"] = _T,
						["15162694192"] = _T,
						["16515503507"] = _T,
						["16515520431"] = _T,
						["16515448089"] = _T,
						["16552234590"] = _T,
						["17889458563"] = _T,
						["17889461810"] = _T,
						["17889471098"] = _T,
						["17889290569"] = _T,
						["10468665991"] = _T,
						["10466974800"] = _T,
						["10471336737"] = _T,
						["12510170988"] = _T,
						["12272894215"] = _T,
						["12296113986"] = _T,
						["12309835105"] = _T,
						["12509505723"] = _T,
						["12534735382"] = _T,
						["12618271998"] = _T,
						["12684185971"] = _T,
						["13376869471"] = _T,
						["13376962659"] = _T,
						["13365849295"] = _T,
						["13294790250"] = _T,
						["13379003796"] = _T,
						["13380255751"] = _T,
						["13501296372"] = _T,
						["14003607057"] = _T,
						["14046756619"] = _T,
						["14048349132"] = _T,
						["14299135500"] = _T,
						["14351441234"] = _T,
						["14701242661"] = _T,
						["15290930205"] = _T,
						["15145462680"] = _T,
						["15295895753"] = _T,
						["16139108718"] = _T,
						["16310343179"] = _T,
						["17799224866"] = _T,
						["17838006839"] = _T,
						["17857788598"] = _T,
						["18179181663"] = _T,
					}
					local b7 = { ["10480793962"] = _T, ["10480796021"] = _T }
					local b8 = { ["10479335397"] = _T, ["13380255751"] = _T }
					local b9 = { ["12296113986"] = _T }
					local b_ = { ["12309835105"] = _T, ["12272894215"] = _T }
					local ca = { ["10503381238"] = _T, ["12309835105"] = _T, ["12272894215"] = _T }
					local ce = { ["10470104242"] = _T, ["10468665991"] = _T, ["12296113986"] = _T }
					local cg = { ["10470104242"] = _T, ["14701242661"] = _T }
					local ci = {
						["10468665991"] = _T,
						["12272894215"] = _T,
						["12309835105"] = _T,
						["14003607057"] = _T,
						["14048349132"] = _T,
						["14299135500"] = _T,
						["15290930205"] = _T,
						["16139108718"] = _T,
						["17857788598"] = _T,
					}
					local cj = { "Prey's Peril", "Split Second Counter", "Saitama Death Counter", "Death Counter" }
					local ck = {
						"EZ clap \240\159\146\128",
						"Bro countered the wind \240\159\146\128",
						"EZ like Sunday morning \226\152\128\239\184\143",
						"L + ratio + ez + git gud",
						"Mommy says POOKIE COUNTER!~",
						"Yeah, ez\226\128\166 effort carrying that ego",
						"counter if love men",
						"learn howtocounter",
						"mommy wants counter",
						"nice whiff on that counter",
						"who taught you to press counter on air",
					}
					local cm =
						{ Stunned = _T, Stun = _T, Freeze = _T, Ragdoll = _T, NoMove = _T, HitStun = _T, AttackStun = _T }
					local cn = { "Stunned", "Stun", "NoJump", "CantMove", "Attacking" }
					local co = { "Slowed", "Slow", "Blocking" }
					local cp = { Ragdoll = _T, RagdollCancel = _T, RagdollTrigger = _T, Knocked = _T }
					local function cq(cr, cs)
						if type(cr) ~= "table" then
							return
						end
						for id, ct in _pr(cs) do
							if cr[id] == nil then
								cr[id] = ct
							end
						end
					end
					bE.COUNTER_ANIMS = bE.COUNTER_ANIMS or {}
					bE.COMBAT_ATTACK_ANIMS = bE.COMBAT_ATTACK_ANIMS or {}
					bE.UPPER_GRASP_ANIMS = bE.UPPER_GRASP_ANIMS or {}
					bE.YOYO_ANIMS = bE.YOYO_ANIMS or {}
					bE.DOWNSLAM_ANIMS = bE.DOWNSLAM_ANIMS or {}
					cq(bE.COUNTER_ANIMS, b5)
					cq(bE.COMBAT_ATTACK_ANIMS, b6)
					cq(bE.UPPER_GRASP_ANIMS, ca)
					cq(bE.YOYO_ANIMS, ce)
					cq(bE.DOWNSLAM_ANIMS, cg)
					local function cr(cs)
						if not cs then
							return nil
						end
						local ct = cs
						if _tf(cs) == "Instance" and cs:IsA("AnimationTrack") then
							ct = cs.Animation
						elseif type(cs) == "userdata" then
							local ok, cu = _pc(function()
								return cs.Animation
							end)
							if ok and cu then
								ct = cu
							end
						end
						local cu = nil
						if _tf(ct) == "Instance" then
							local ok, cv = _pc(function()
								return ct.AnimationId
							end)
							if ok then
								cu = cv
							end
						elseif type(cs) == "string" then
							cu = cs
						end
						if type(cu) ~= "string" then
							return nil
						end
						return cu:match("%d+")
					end
					local function cs(ct, cu)
						local cv = cr(ct)
						if not cv then
							return _F, nil
						end
						if cu[cv] then
							return _T, cv
						end
						local cx = "rbxassetid://" .. cv
						if cu[cx] then
							return _T, cv
						end
						return _F, cv
					end
					local ct
					local cu
					local cv
					local cx
					local cy
					local cz
					local cA
					local cB
					local cC
					local cD
					local cE
					local cF
					local cG
					local cH
					local cI
					local cJ
					local cK
					local cL
					local cM
					do
						ct = function(cN)
							local cO = cN or bP
							if not cO then
								return nil
							end
							return cO.Character
						end
						cu = function(cN)
							local cO = cN or ct()
							if not cO or not cO.Parent then
								return nil
							end
							return cO:FindFirstChildOfClass("Humanoid")
						end
						cv = function(cN)
							local cO = cN or ct()
							if not cO or not cO.Parent then
								return nil
							end
							return cO:FindFirstChild("HumanoidRootPart")
								or cO.PrimaryPart
								or cO:FindFirstChild("Torso")
								or cO:FindFirstChild("UpperTorso")
						end
						cx = function(cN)
							local cO = cu(cN)
							if not cO then
								return nil
							end
							return cO:FindFirstChildOfClass("Animator") or cO
						end
						cy = function(cN)
							local cO = cN or ct()
							if not cO or not cO.Parent then
								return nil
							end
							return cO:FindFirstChild("Communicate")
						end
						cC = function()
							return bN:FindFirstChild("Live")
						end
						cz = function(cN, cO)
							local cP = cu()
							if cO then
								if b3 == nil and cP then
									b3 = cP.AutoRotate
								end
								b2[cN] = _T
								if cP and cP.Parent then
									cP.AutoRotate = _F
								end
							else
								b2[cN] = nil
								if next(b2) == nil then
									if cP and cP.Parent and b3 ~= nil then
										cP.AutoRotate = b3
									end
									b3 = nil
								end
							end
						end
						cA = function(cN)
							cz(cN, _F)
						end
						cB = function()
							table.clear(b2)
							local cN = cu()
							if cN and cN.Parent then
								if b3 ~= nil then
									cN.AutoRotate = b3
								else
									cN.AutoRotate = _T
								end
							end
							b3 = nil
						end
						cF = function(cN, cO)
							if not cN or not cN.Parent then
								return _F, nil, nil
							end
							local cP = cN:FindFirstChildOfClass("Humanoid")
							if not cP then
								return _F, nil, nil
							end
							local cQ = cP:FindFirstChildOfClass("Animator") or cP
							local ok, cR = _pc(function()
								return cQ:GetPlayingAnimationTracks()
							end)
							if not ok or type(cR) ~= "table" then
								return _F, nil, nil
							end
							for _, cS in _ip(cR) do
								local cT, id = cs(cS, cO)
								if cT then
									return _T, id, cS
								end
							end
							return _F, nil, nil
						end
						cG = function(cN)
							if not cN or not cN.Parent then
								return _F
							end
							if cN:GetAttribute("Blocking") == _T then
								return _T
							end
							if cN:FindFirstChild("Blocking") then
								return _T
							end
							return cF(cN, b4)
						end
						cH = function(cN)
							if not cN or not cN.Parent then
								return _F
							end
							if cN:GetAttribute("Countering") == _T then
								return _T
							end
							return cF(cN, bE.COUNTER_ANIMS)
						end
						cI = function(cN)
							if not cN or not cN.Parent then
								return _F, nil, nil
							end
							return cF(cN, bE.COMBAT_ATTACK_ANIMS)
						end
						cD = function(cN, cO)
							local cP = ct()
							local cQ = cv(cP)
							if not cQ then
								return {}
							end
							local cR = {}
							local cS = {}
							local function cT(cU, cV)
								if not cU or cR[cU] or cU == cP then
									return
								end
								cR[cU] = _T
								if not cU.Parent then
									return
								end
								local cW = cU:FindFirstChildOfClass("Humanoid")
								local cX = cU:FindFirstChild("HumanoidRootPart")
									or cU.PrimaryPart
									or cU:FindFirstChild("Torso")
									or cU:FindFirstChild("UpperTorso")
								if not cW or not cX or cW.Health <= 0 then
									return
								end
								local cY = (cX.Position - cQ.Position).Magnitude
								if cN and cY > cN then
									return
								end
								_tin(cS, { model = cU, humanoid = cW, root = cX, distance = cY, isPlayer = cV })
							end
							for _, cU in _ip(bF:GetPlayers()) do
								if cU ~= bP and cU.Character then
									cT(cU.Character, _T)
								end
							end
							local cU = cC()
							if cU and cO ~= _F then
								for _, cV in _ip(cU:GetChildren()) do
									if cV:IsA("Model") and not cR[cV] then
										cT(cV, bF:GetPlayerFromCharacter(cV) ~= nil)
									end
								end
							end
							table.sort(cS, function(a, b)
								return a.distance < b.distance
							end)
							return cS
						end
						cE = function(cN, cO, cP)
							local cQ = ct()
							local cR = cv(cQ)
							if not cR then
								return nil
							end
							local cS = cD(cN, cP)
							if #cS == 0 then
								return nil
							end
							if not cO then
								return cS[1]
							end
							local cT = nil
							local cU = math.huge
							local cV = cR.CFrame.LookVector
							for _, cW in _ip(cS) do
								local cX = cW.root.Position - cR.Position
								local cY = cX.Magnitude
								local cZ = cY > 0.01 and cV:Dot(cX / cY) or 1
								local c0 = (1 - cZ) * 4.5
								local c1 = cW.distance + c0
								if c1 < cU then
									cU = c1
									cT = cW
								end
							end
							return cT
						end
						cJ = function(cN)
							local cO = cy()
							if not cO or type(cN) ~= "table" then
								return _F
							end
							local ok = _pc(function()
								cO:FireServer(cN)
							end)
							return ok
						end
						cL = function(cN, cO)
							if bS and bS.safeSendKey and not cO then
							end
							local ok = _pc(function()
								bL:SendKeyEvent(cO == _T, cN, _F, game)
							end)
							return ok
						end
						cK = function(cN, cO)
							cL(cN, _T)
							_tkd(cO or 0.04, function()
								if not S.Unloaded then
									cL(cN, _F)
								end
							end)
						end
						cM = function(cN)
							if type(cN) ~= "string" or cN == "" then
								return _F
							end
							if bS and bS.sendChatMessage then
								local ok = _pc(bS.sendChatMessage, cN)
								if ok then
									return _T
								end
							end
							local cO = _pc(function()
								local cP = bK:FindFirstChild("TextChannels")
								local cQ = cP and cP:FindFirstChild("RBXGeneral")
								if cQ then
									cQ:SendAsync(cN)
									return _T
								end
								error("No RBXGeneral")
							end)
							if cO then
								return _T
							end
							local cP = _pc(function()
								local cQ = bJ:FindFirstChild("DefaultChatSystemChatEvents")
								local cR = cQ and cQ:FindFirstChild("SayMessageRequest")
								if cR then
									cR:FireServer(cN, "All")
								end
							end)
							return cP
						end
					end
					bX.getChar = ct
					bX.getHum = cu
					bX.getRoot = cv
					bX.getAnimator = cx
					bX.getLiveFolder = cC
					bX.setAutoRotateLock = cz
					bX.releaseAutoRotateLock = cA
					bX.forceRestoreAutoRotate = cB
					bX.getValidDefenseTargets = cD
					bX.findBestDefenseTarget = cE
					bX.isModelBlocking = cG
					bX.isModelCountering = cH
					bX.isModelAttacking = cI
					local cN = {
						isBlocking = _F,
						holdUntil = 0,
						lastBlockedAt = 0,
						lastM1AfterAt = 0,
						lastThreatModel = nil,
						m1ComboActive = _F,
						lastM1SwingAt = 0,
						m1ResetCooldownUntil = 0,
						m1CatchCooldownUntil = 0,
						hitboxSwingActive = _F,
					}
					local function cO()
						if cN.isBlocking then
							cN.isBlocking = _F
							cN.holdUntil = 0
							cL(Enum.KeyCode.F, _F)
							cJ({ Goal = "KeyRelease", Key = Enum.KeyCode.F })
						end
						cA("AutoBlock")
					end
					local function cP(cQ, cR)
						local cS = cv()
						if cS and cR then
							local cT = _vn(cR.Position.X, cS.Position.Y, cR.Position.Z)
							if (cT - cS.Position).Magnitude > 0.1 then
								cz("AutoBlock", _T)
								cS.CFrame = _CF.lookAt(cS.Position, cT)
							end
						end
						if not cN.isBlocking then
							cN.isBlocking = _T
							cN.lastBlockedAt = os.clock()
							cL(Enum.KeyCode.F, _T)
							cJ({ Goal = "KeyPress", Key = Enum.KeyCode.F })
						end
						local cT = os.clock() + (cQ or 0.28)
						if cT > cN.holdUntil then
							cN.holdUntil = cT
						end
					end
					local function cQ()
						local cR = os.clock()
						if cR - cN.lastM1AfterAt < (bQ.m1AfterBlockCooldown or 0.45) then
							return
						end
						cN.lastM1AfterAt = cR
						if bS and bS.performM1 then
							_pc(bS.performM1)
						else
							cJ({ Goal = "LeftClick" })
							_tkd(0.06, function()
								if not S.Unloaded then
									cJ({ Goal = "LeftClickRelease" })
								end
							end)
						end
					end
					local function cR()
						if not bQ.AutoBlock then
							if cN.isBlocking then
								cO()
							end
							return
						end
						local cS = ct()
						local cT = cv(cS)
						local cU = cu(cS)
						if not cT or not cU or cU.Health <= 0 then
							cO()
							return
						end
						local cV = _tn(bQ.BlockDistance) or 14
						local cW = cD(cV, _T)
						local cX = nil
						for _, cY in _ip(cW) do
							if not cH(cY.model) then
								local cZ, c0 = cI(cY.model)
								if cZ then
									local c1 = cT.Position - cY.root.Position
									local c2 = c1.Magnitude
									local c3 = c2 < 3.5 or (c2 > 0.01 and cY.root.CFrame.LookVector:Dot(c1 / c2) > 0.15)
									if c3 then
										cX = cY
										cX.animId = c0
										break
									end
								end
							end
						end
						local cY = os.clock()
						if cX then
							cN.lastThreatModel = cX.model
							local cZ = ci[cX.animId] and 0.42 or 0.28
							cP(cZ, cX.root)
						elseif cN.isBlocking and cY >= cN.holdUntil then
							local cZ = cN.lastThreatModel
							cO()
							cN.lastThreatModel = nil
							if bQ.m1AfterBlock and cZ and cZ.Parent then
								local c0 = cZ:FindFirstChild("HumanoidRootPart")
								if c0 and (c0.Position - cT.Position).Magnitude <= (cV + 2) then
									_tkd(_mx(0.01, bQ.m1AfterBlockDelay or 0.04), function()
										if not S.Unloaded and bQ.AutoBlock and bQ.m1AfterBlock then
											cQ()
										end
									end)
								end
							end
						elseif cN.isBlocking and cN.lastThreatModel and cN.lastThreatModel.Parent then
							local cZ = cN.lastThreatModel:FindFirstChild("HumanoidRootPart")
							if cZ then
								local c0 = _vn(cZ.Position.X, cT.Position.Y, cZ.Position.Z)
								if (c0 - cT.Position).Magnitude > 0.1 then
									cT.CFrame = _CF.lookAt(cT.Position, c0)
								end
							end
						end
					end
					local function cS()
						if not bQ.m1Catch then
							return
						end
						local cT = os.clock()
						if cT < cN.m1CatchCooldownUntil then
							return
						end
						local cU = ct()
						local cV = cv(cU)
						local cW = cu(cU)
						if not cV or not cW or cW.Health <= 0 then
							return
						end
						local cX = _tn(bQ.m1Range) or 12
						local cY = _tn(bQ.m1Hold) or 60
						local cZ = (_tn(bQ.m1Pred) or 50) / 1000
						local c0 = cE(cX, _T, _T)
						if not c0 then
							return
						end
						if cG(c0.model) or cH(c0.model) then
							return
						end
						local c1 = c0.root.Position + (c0.root.AssemblyLinearVelocity * cZ)
						local c2 = c1 - cV.Position
						if c2.Magnitude > cX then
							return
						end
						cN.m1CatchCooldownUntil = cT + _mx(0.18, cY / 1000 + 0.14)
						local c3 = _vn(c1.X, cV.Position.Y, c1.Z)
						if (c3 - cV.Position).Magnitude > 0.1 then
							cV.CFrame = _CF.lookAt(cV.Position, c3)
						end
						cJ({ Goal = "LeftClick" })
						_tkd(_mc(cY / 1000, 0.03, 0.25), function()
							if not S.Unloaded then
								cJ({ Goal = "LeftClickRelease" })
							end
						end)
					end
					local function cT()
						bW("TSB_Mod04_M1M2InputBegan")
						bW("TSB_Mod04_M1M2InputEnded")
						bY.InputBegan = bI.InputBegan:Connect(function(cU, cV)
							if S.Unloaded or cV then
								return
							end
							if cU.UserInputType == Enum.UserInputType.MouseButton1 then
								cN.lastM1SwingAt = os.clock()
								if bQ.m1Block then
									if cN.isBlocking then
										cO()
									else
										cL(Enum.KeyCode.F, _F)
										cJ({ Goal = "KeyRelease", Key = Enum.KeyCode.F })
									end
								end
								if bQ.HitboxAbuse and not cN.hitboxSwingActive then
									cN.hitboxSwingActive = _T
									_tks(function()
										local cW = _mc((_tn(bQ.hitboxDelay) or 20) / 1000, 0, 0.5)
										local cX = _mc((_tn(bQ.hitboxDuration) or 140) / 1000, 0.02, 0.8)
										local cY = _tn(bQ.hitboxAngle) or 90
										if cW > 0 then
											_tkw(cW)
										end
										if S.Unloaded or not bQ.HitboxAbuse then
											cN.hitboxSwingActive = _F
											return
										end
										local cZ = cv()
										if not cZ then
											cN.hitboxSwingActive = _F
											return
										end
										local c0 = cE(18, _T, _T)
										if bQ.hitboxSilentLock and c0 then
											cz("HitboxAbuse", _T)
											local c1 = cZ.CFrame
											local c2 = _vn(c0.root.Position.X, cZ.Position.Y, c0.root.Position.Z)
											if (c2 - cZ.Position).Magnitude > 0.1 then
												cZ.CFrame = _CF.lookAt(cZ.Position, c2)
											end
											_tkw(cX)
											if cZ and cZ.Parent then
												local c3 = cZ.Position
												cZ.CFrame = _cf(c3) * c1.Rotation
											end
											cA("HitboxAbuse")
										else
											cz("HitboxAbuse", _T)
											local c1 = _ca(0, _mr(cY), 0)
											cZ.CFrame = cZ.CFrame * c1
											_tkw(cX)
											if cZ and cZ.Parent then
												cZ.CFrame = cZ.CFrame * _ca(0, _mr(-cY), 0)
											end
											cA("HitboxAbuse")
										end
										cN.hitboxSwingActive = _F
									end)
								end
								if bQ.m1Reset and os.clock() >= cN.m1ResetCooldownUntil then
									local cW = cE(_tn(bQ.m1ResetDistance) or 8, _T, _T)
									if cW then
										cN.m1ResetCooldownUntil = os.clock() + 0.32
										_tkd(0.11, function()
											if S.Unloaded or not bQ.m1Reset then
												return
											end
											local cX = cv()
											if not cX or not cW.root or not cW.root.Parent then
												return
											end
											local cY = _tn(bQ.m1ResetRotation) or 180
											cz("M1Reset", _T)
											local cZ = cX.CFrame
											cX.CFrame = cZ * _ca(0, _mr(cY), 0)
											_tkd(0.08, function()
												if cX and cX.Parent then
													local c0 =
														_vn(cW.root.Position.X, cX.Position.Y, cW.root.Position.Z)
													if (c0 - cX.Position).Magnitude > 0.1 then
														cX.CFrame = _CF.lookAt(cX.Position, c0)
													end
												end
												cA("M1Reset")
											end)
										end)
									end
								end
							elseif cU.UserInputType == Enum.UserInputType.MouseButton2 then
								if bQ.m2Block then
									cL(Enum.KeyCode.F, _T)
									cJ({ Goal = "KeyPress", Key = Enum.KeyCode.F })
								end
							end
						end)
						bY.InputEnded = bI.InputEnded:Connect(function(cU)
							if S.Unloaded then
								return
							end
							if cU.UserInputType == Enum.UserInputType.MouseButton2 and bQ.m2Block then
								cL(Enum.KeyCode.F, _F)
								cJ({ Goal = "KeyRelease", Key = Enum.KeyCode.F })
							end
						end)
					end
					cT()
					bX.stopAutoBlockHold = cO
					bX.startAutoBlockHold = cP
					bX.performCounterM1Punch = cQ
					local cU = { lastFiredAt = 0 }
					local cV = {}
					local cW = 0
					local function cX()
						local cY = bP and bP:FindFirstChild("Backpack")
						local cZ = ct()
						for _, c0 in _ip(cj) do
							if cZ then
								local c1 = cZ:FindFirstChild(c0)
								if c1 and c1:IsA("Tool") then
									return c1, c0
								end
							end
							if cY then
								local c1 = cY:FindFirstChild(c0)
								if c1 and c1:IsA("Tool") then
									return c1, c0
								end
							end
						end
						return nil, nil
					end
					local function cY()
						if not bQ.autoCounter then
							return
						end
						local cZ = os.clock()
						if cZ - cU.lastFiredAt < (_tn(bQ.counterCooldown) or 1.25) then
							return
						end
						local c0 = ct()
						local c1 = cv(c0)
						local c2 = cu(c0)
						if not c1 or not c2 or c2.Health <= 0 then
							return
						end
						local c3 = cX()
						if not c3 then
							return
						end
						local c4 = _tn(bQ.autoCounterDistance) or 14
						local c5 = cD(c4, _T)
						for _, c6 in _ip(c5) do
							if not cH(c6.model) then
								local c7 = cI(c6.model)
								if c7 then
									local c8 = c1.Position - c6.root.Position
									local c9 = c8.Magnitude
									local c_ = c9 < 4 or (c9 > 0.01 and c6.root.CFrame.LookVector:Dot(c8 / c9) > 0.05)
									if c_ then
										cU.lastFiredAt = cZ
										if cN.isBlocking then
											cO()
										end
										cJ({ Tool = c3, Goal = "Console Move" })
										return
									end
								end
							end
						end
					end
					local function cZ(c0)
						if not bQ.sigmaESP or not c0 or not c0.Parent then
							return
						end
						if c0 == ct() then
							return
						end
						local c1 = b0.highlights[c0]
						if c1 and c1.Parent then
							c1.FillColor = bQ.sigmaColor or _cr(255, 0, 0)
							c1.FillTransparency = 0
							return
						end
						local hl = _iw("Highlight")
						hl.Name = "CounterESP_Highlight"
						hl.Adornee = c0
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.FillColor = bQ.sigmaColor or _cr(255, 0, 0)
						hl.OutlineColor = _cr(80, 0, 0)
						hl.FillTransparency = 0
						hl.OutlineTransparency = 0.5
						hl.Parent = bN
						b0.highlights[c0] = hl
						_tkd(1.15, function()
							if hl and hl.Parent then
								local ok, c2 = _pc(function()
									return bH:Create(
										hl,
										_tw(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
										{ FillTransparency = 1, OutlineTransparency = 1 }
									)
								end)
								if ok and c2 then
									c2:Play()
									c2.Completed:Wait()
								end
							end
							if b0.highlights[c0] == hl then
								b0.highlights[c0] = nil
							end
							if hl and hl.Parent then
								hl:Destroy()
							end
						end)
					end
					local function c0(c1)
						if not c1 or not c1.Parent or c1 == ct() then
							return
						end
						local c2 = c1:FindFirstChild("Head") or cv(c1)
						if not c2 then
							return
						end
						local c3 = b0.blockIndicators[c1]
						if c3 and c3.Parent then
							return
						end
						local bb = _iw("BillboardGui")
						bb.Name = "_KH_BlockInd"
						bb.Adornee = c2
						bb.Size = _uo(88, 24)
						bb.StudsOffset = _vn(0, 2.75, 0)
						bb.AlwaysOnTop = _T
						local c4 = _iw("TextLabel")
						c4.Size = _us(1, 1)
						c4.BackgroundColor3 = _cr(20, 20, 24)
						c4.BackgroundTransparency = 0.25
						c4.TextColor3 = _cr(255, 195, 70)
						c4.TextStrokeTransparency = 0.2
						c4.Font = Enum.Font.GothamBold
						c4.TextSize = 12
						c4.Text = "BLOCKING"
						c4.Parent = bb
						local c5 = _iw("UICorner")
						c5.CornerRadius = UDim.new(0, 6)
						c5.Parent = c4
						bb.Parent = c2
						b0.blockIndicators[c1] = bb
					end
					local function c1(c2)
						local bb = b0.blockIndicators[c2]
						b0.blockIndicators[c2] = nil
						if bb and bb.Parent then
							bb:Destroy()
						end
					end
					local function c2(c3)
						if not c3 or not c3.Parent or c3 == ct() then
							return
						end
						local c4 = cv(c3)
						if not c4 then
							return
						end
						local c5 = b0.arrowIndicators[c3]
						if c5 and c5.billboard and c5.billboard.Parent then
							return
						end
						local bb = _iw("BillboardGui")
						bb.Name = "ArrowBillboard"
						bb.Adornee = c4
						bb.Size = _uo(36, 36)
						bb.StudsOffset = _vn(0, 4.2, 0)
						bb.AlwaysOnTop = _T
						local c6 = _iw("TextLabel")
						c6.Name = "ArrowGlyph"
						c6.Size = _us(1, 1)
						c6.BackgroundTransparency = 1
						c6.Text = "\226\150\188"
						c6.TextColor3 = _cn(1, 0, 0)
						c6.TextStrokeTransparency = 0.1
						c6.Font = Enum.Font.GothamBlack
						c6.TextScaled = _T
						c6.Parent = bb
						bb.Parent = c4
						b0.arrowIndicators[c3] = { billboard = bb, label = c6, startedAt = os.clock() }
					end
					local function c3(c4)
						local c5 = b0.arrowIndicators[c4]
						b0.arrowIndicators[c4] = nil
						if c5 and c5.billboard and c5.billboard.Parent then
							c5.billboard:Destroy()
						end
					end
					local function c4(c5)
						if not c5 or not c5.Parent or c5 == ct() then
							return
						end
						local c6 = cv(c5)
						if not c6 then
							return
						end
						local c7 = b0.hitboxAdornments[c5]
						if c7 and c7.Parent then
							c7.Color3 = bQ.hitboxColor or _cr(255, 85, 85)
							return
						end
						local c8 = _iw("BoxHandleAdornment")
						c8.Name = "_KH_SimpleHitbox"
						c8.Adornee = c6
						c8.AlwaysOnTop = _T
						c8.ZIndex = 5
						c8.Size = _vn(2.6, 4.8, 2.2)
						c8.Color3 = bQ.hitboxColor or _cr(255, 85, 85)
						c8.Transparency = 0.55
						c8.Parent = c6
						b0.hitboxAdornments[c5] = c8
					end
					local function c5(c6)
						local c7 = b0.hitboxAdornments[c6]
						b0.hitboxAdornments[c6] = nil
						if c7 and c7.Parent then
							c7:Destroy()
						end
					end
					local function c6()
						local c7 = bQ.BlockIndicator == _T
						local c8 = bQ.arrowIndicator == _T
						local c9 = bQ.simpleShowHitbox == _T
						if not c7 and next(b0.blockIndicators) ~= nil then
							for c_ in _pr(b0.blockIndicators) do
								c1(c_)
							end
						end
						if not c8 and next(b0.arrowIndicators) ~= nil then
							for c_ in _pr(b0.arrowIndicators) do
								c3(c_)
							end
						end
						if not c9 and next(b0.hitboxAdornments) ~= nil then
							for c_ in _pr(b0.hitboxAdornments) do
								c5(c_)
							end
						end
						if not c7 and not c8 and not c9 then
							return
						end
						local c_ = {}
						local da = cD(180, _T)
						for _, db in _ip(da) do
							local dc = db.model
							c_[dc] = _T
							local dd = cG(dc)
							if c7 then
								if dd then
									c0(dc)
								else
									c1(dc)
								end
							end
							if c8 then
								if dd then
									c2(dc)
								else
									c3(dc)
								end
							end
							if c9 then
								c4(dc)
							end
						end
						local t = os.clock()
						local db = 0.5 + 0.5 * math.sin(t * math.pi * 2)
						local dc = _cn(1, 0, 0):Lerp(_cn(0.5, 0, 0), db)
						for dd, de in _pr(b0.arrowIndicators) do
							if not c_[dd] or not de.billboard or not de.billboard.Parent then
								c3(dd)
							elseif de.label then
								de.label.TextColor3 = dc
							end
						end
						for dd in _pr(b0.blockIndicators) do
							if not c_[dd] then
								c1(dd)
							end
						end
						for dd in _pr(b0.hitboxAdornments) do
							if not c_[dd] then
								c5(dd)
							end
						end
					end
					local function c7(c8, c9)
						if not c8 or c8 == ct() then
							return
						end
						if bQ.sigmaESP then
							cZ(c8)
						end
						if bQ.counterToxic and c9 and c9 ~= bP then
							local c_ = os.clock()
							if c_ - cW < 1.25 then
								return
							end
							local da = cV[c9] or 0
							if c_ - da < (_tn(bQ.counterToxicCooldown) or 2.5) then
								return
							end
							local db = cv()
							local dc = cv(c8)
							local dd = _tn(bQ.counterToxicRange) or 14
							if db and dc and (db.Position - dc.Position).Magnitude <= dd then
								cV[c9] = c_
								cW = c_
								local de = ck[math.random(1, #ck)]
								cM(de)
							end
						end
					end
					bX.attachCounterESP = cZ
					bX.handleEnemyCounterTriggered = c7
					bX.findCounterTool = cX
					local c8 = {
						lastDodgeAt = 0,
						sideDashCancelUntil = 0,
						lastDodgeVelocityAt = 0,
						lastForceJumpAt = 0,
						deathCFrame = nil,
						lastDeathChar = nil,
					}
					local function c9(c_, da)
						local db = da.CFrame.RightVector
						local dc = (c_.Position - da.Position)
						local dd = not bN:Raycast(da.Position, db * 10)
						local de = not bN:Raycast(da.Position, -db * 10)
						local df = db:Dot(dc) >= 0 and -1 or 1
						if df > 0 and dd then
							return Enum.KeyCode.D
						elseif df < 0 and de then
							return Enum.KeyCode.A
						elseif dd then
							return Enum.KeyCode.D
						elseif de then
							return Enum.KeyCode.A
						end
						return Enum.KeyCode.S
					end
					local function c_()
						if not bQ.autoDodge then
							return
						end
						local da = os.clock()
						if da - c8.lastDodgeAt < (_tn(bQ.autoDodgeCooldown) or 0.85) then
							return
						end
						local db = ct()
						local dc = cv(db)
						local dd = cu(db)
						if not dc or not dd or dd.Health <= 0 then
							return
						end
						local de = _tn(bQ.autoDodgeDistance) or 14
						local df = cD(de, _T)
						for _, dg in _ip(df) do
							local dh, di = cI(dg.model)
							if dh and ci[di] then
								local dj = dc.Position - dg.root.Position
								local dk = dj.Magnitude
								local dl = dk < 4 or (dk > 0.01 and dg.root.CFrame.LookVector:Dot(dj / dk) > 0.1)
								if dl then
									c8.lastDodgeAt = da
									local dm = c9(dg.root, dc)
									_tkd(_mc((_tn(bQ.autoDodgeDelay) or 30) / 1000, 0, 0.35), function()
										if S.Unloaded or not bQ.autoDodge then
											return
										end
										if cN.isBlocking then
											cO()
										end
										cJ({ Dash = dm, Key = Enum.KeyCode.Q, Goal = "KeyPress" })
									end)
									return
								end
							end
						end
					end
					local function da()
						local db = os.clock()
						local dc = _tn(bQ.forceJumpDebounceTime) or 0.35
						if db - c8.lastForceJumpAt < dc then
							return _F
						end
						local dd = ct()
						local de = cu(dd)
						local df = cv(dd)
						if not de or not df or de.Health <= 0 then
							return _F
						end
						c8.lastForceJumpAt = db
						de.PlatformStand = _F
						de.Jump = _T
						_pc(function()
							de:ChangeState(Enum.HumanoidStateType.Jumping)
						end)
						local dg = _tn(bQ.forceJumpVelocity) or _tn(bQ.autoLockJumpForceJumpHeight) or 55
						local dh = df.AssemblyLinearVelocity
						df.AssemblyLinearVelocity = _vn(dh.X, _mx(dh.Y, dg), dh.Z)
						return _T
					end
					local function db()
						local dc = ct()
						local dd = cu(dc)
						local de = cv(dc)
						if not dc or not dd or not de then
							return
						end
						if bQ.antiRagdoll and not bQ.ragdoll then
							for _, df in _ip(dc:GetChildren()) do
								if cp[df.Name] then
									_pc(function()
										df:Destroy()
									end)
								end
							end
							if dc:GetAttribute("Ragdolled") then
								dc:SetAttribute("Ragdolled", _F)
							end
							if dd.PlatformStand then
								dd.PlatformStand = _F
							end
							local st = dd:GetState()
							if
								st == Enum.HumanoidStateType.Ragdoll
								or st == Enum.HumanoidStateType.FallingDown
								or st == Enum.HumanoidStateType.Physics
							then
								_pc(function()
									dd:ChangeState(Enum.HumanoidStateType.GettingUp)
								end)
							end
						end
						if bQ.ragdoll then
							if not dd.PlatformStand then
								dd.PlatformStand = _T
							end
						elseif bQ.ragdollLoop and not bQ.antiRagdoll then
							dd.PlatformStand = _F
							bQ.ragdollLoop = _F
						end
						if bQ.noStun then
							for _, df in _ip(dc:GetChildren()) do
								if cm[df.Name] then
									_pc(function()
										df:Destroy()
									end)
								end
							end
							for _, df in _ip(cn) do
								if dc:GetAttribute(df) then
									dc:SetAttribute(df, _F)
								end
							end
							if dd.PlatformStand and not bQ.ragdoll then
								dd.PlatformStand = _F
							end
							local df = bQ.SpeedBoost and (_tn(bQ.SpeedValue) or 36) or 16
							if dd.WalkSpeed < df then
								dd.WalkSpeed = df
							end
						end
						if bQ.noSlow then
							for _, df in _ip(co) do
								if dc:GetAttribute(df) then
									dc:SetAttribute(df, _F)
								end
							end
							local df = bQ.SpeedBoost and (_tn(bQ.SpeedValue) or 36) or 16
							if dd.WalkSpeed < df then
								dd.WalkSpeed = df
							end
						end
						if bQ.noFatigue then
							if dc:GetAttribute("Fatigue") then
								dc:SetAttribute("Fatigue", _F)
							end
							local df = dc:FindFirstChild("Fatigue")
							if df then
								_pc(function()
									df:Destroy()
								end)
							end
						end
						if bQ.autoJump then
							if dd.MoveDirection.Magnitude > 0.1 and dd:GetState() == Enum.HumanoidStateType.Running then
								dd.Jump = _T
								_pc(function()
									dd:ChangeState(Enum.HumanoidStateType.Jumping)
								end)
							end
						end
						if bQ.respawnAtDeath and dd.Health <= 0 then
							if c8.lastDeathChar ~= dc then
								c8.lastDeathChar = dc
								c8.deathCFrame = de.CFrame
							end
						end
					end
					local function dc()
						for dd, de in _pr(b1) do
							if dd and dd.Parent then
								_pc(function()
									dd.CanCollide = de
								end)
							end
						end
						table.clear(b1)
					end
					local function dd()
						local de = ct()
						if bQ.dashclipEnabled and de then
							for _, df in _ip(de:GetDescendants()) do
								if df:IsA("BasePart") then
									if b1[df] == nil then
										b1[df] = df.CanCollide
									end
									df.CanCollide = _F
								end
							end
						end
						if bQ.noClip or bQ.onlyTorsoCollisions then
							for _, df in _ip(bF:GetPlayers()) do
								if df ~= bP and df.Character then
									for _, dg in _ip(df.Character:GetDescendants()) do
										if dg:IsA("BasePart") then
											if b1[dg] == nil then
												b1[dg] = dg.CanCollide
											end
											if bQ.noClip then
												dg.CanCollide = _F
											elseif bQ.onlyTorsoCollisions then
												local dh = dg.Name == "Torso"
													or dg.Name == "UpperTorso"
													or dg.Name == "LowerTorso"
													or dg.Name == "HumanoidRootPart"
												dg.CanCollide = dh
											end
										end
									end
								end
							end
						elseif not bQ.dashclipEnabled and next(b1) ~= nil then
							dc()
						end
					end
					local function de()
						bW("TSB_Mod04_NoEndLag")
						bY.NoEndLag = bI.InputBegan:Connect(function(df, dg)
							if S.Unloaded or dg then
								return
							end
							if df.KeyCode == Enum.KeyCode.Q then
								if bQ.noEndLag and os.clock() <= c8.sideDashCancelUntil then
									c8.sideDashCancelUntil = 0
									cJ({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" })
								end
							elseif df.KeyCode == Enum.KeyCode.Space and bQ.forceJumpEnabled then
								da()
							end
						end)
					end
					de()
					bX.triggerForceJump = da
					bX.restoreOriginalCollisions = dc
					do
						local df = { active = _F, lastTriggeredAt = 0 }
						local dg = { isTeleporting = _F, lastTrack = nil }
						local dh = { activeUntil = 0, targetModel = nil }
						local di = { lastTriggeredAt = 0, activeDetaches = {} }
						local dj = {
							lockUntil = 0,
							targetModel = nil,
							lastAnimTrack = nil,
							techHelperUntil = 0,
							techHelperTarget = nil,
							orbitAngle = 0,
							orbitTarget = nil,
						}
						local function dk(dl)
							if not dl or not dl.Parent then
								return nil
							end
							return dl:FindFirstChild("Torso")
								or dl:FindFirstChild("UpperTorso")
								or dl:FindFirstChild("HumanoidRootPart")
								or dl:FindFirstChild("Head")
						end
						local function dl()
							if not bQ.upperGrasp or bQ.upperGraspCooldown or df.active then
								return
							end
							local dm = os.clock()
							local cd = _tn(bQ.upperGraspCooldownSeconds) or 1.5
							if dm - df.lastTriggeredAt < cd then
								return
							end
							local dn = ct()
							local dq = cv(dn)
							local dr = cu(dn)
							if not dq or not dr or dr.Health <= 0 then
								return
							end
							local ds = _tn(bQ.upperGraspSearchRadius) or 25
							local du = cE(ds, _T, _T)
							if not du then
								return
							end
							local dv = dk(du.model)
							if not dv then
								return
							end
							df.active = _T
							bQ.upperGraspCooldown = _T
							df.lastTriggeredAt = dm
							_tks(function()
								local dw = _tn(bQ.upperGraspAfterDelay) or 80
								if dw > 0 then
									_tkw(_mc(dw / 1000, 0, 0.5))
								end
								if S.Unloaded or not bQ.upperGrasp then
									df.active = _F
									bQ.upperGraspCooldown = _F
									return
								end
								local dx = cv()
								if dx and dx.Parent and dv and dv.Parent then
									local dy = _mc(_tn(bQ.upperGraspTweenTime) or 0.18, 0.03, 0.65)
									local dz = dv.Position - dv.CFrame.LookVector * 2.2
									local dA = _CF.lookAt(dz, _vn(dv.Position.X, dz.Y, dv.Position.Z))
									cz("UpperGrasp", _T)
									if dy <= 0.05 then
										dx.CFrame = dA
									else
										local dB = bH:Create(
											dx,
											_tw(dy, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
											{ CFrame = dA }
										)
										dB:Play()
										local dC = _F
										local dD = dB.Completed:Connect(function()
											dC = _T
										end)
										local dE = os.clock()
										while not dC and os.clock() - dE < (dy + 0.15) do
											if S.Unloaded or not dx.Parent then
												_pc(function()
													dB:Cancel()
												end)
												break
											end
											bG.Heartbeat:Wait()
										end
										if dD then
											dD:Disconnect()
										end
									end
									cA("UpperGrasp")
								end
								df.active = _F
								_tkd(cd, function()
									bQ.upperGraspCooldown = _F
								end)
							end)
						end
						local function dm(dn)
							if not bQ.autoWhirlwindDunk or dg.isTeleporting then
								return
							end
							if dn and dg.lastTrack == dn then
								return
							end
							dg.lastTrack = dn
							dg.isTeleporting = _T
							_tks(function()
								local dq = _tn(bQ.lethalDashDelay) or 120
								if dq > 0 then
									_tkw(_mc(dq / 1000, 0, 0.5))
								end
								if S.Unloaded or not bQ.autoWhirlwindDunk then
									dg.isTeleporting = _F
									return
								end
								local dr = cv()
								local ds = cE(32, _T, _T)
								if dr and ds and ds.root and ds.root.Parent then
									local du = ds.root.Position + _vn(0, 6.5, 0) - ds.root.CFrame.LookVector * 2.5
									local dv = _CF.lookAt(du, ds.root.Position)
									cz("WhirlwindDunk", _T)
									dr.CFrame = dv
									dr.AssemblyLinearVelocity = _V3.zero
									_tkd(0.18, function()
										cA("WhirlwindDunk")
									end)
								end
								_tkd(0.35, function()
									dg.isTeleporting = _F
								end)
							end)
						end
						local function dn()
							if not bQ.autoSurf then
								return
							end
							local dq = cE(30, _T, _T)
							if not dq then
								return
							end
							dh.targetModel = dq.model
							dh.activeUntil = os.clock() + 0.55
						end
						local function dq()
							if not bQ.autoSurf or os.clock() > dh.activeUntil then
								dh.targetModel = nil
								return
							end
							local dr = cv()
							local ds = dh.targetModel
							if not dr or not ds or not ds.Parent then
								dh.activeUntil = 0
								return
							end
							local du = cv(ds)
							if not du then
								dh.activeUntil = 0
								return
							end
							local dv = _vn(du.Position.X, dr.Position.Y, du.Position.Z)
							if (dv - dr.Position).Magnitude > 0.25 then
								local dw = _CF.lookAt(dr.Position, dv)
								dr.CFrame = dr.CFrame:Lerp(dw, 0.45)
							end
						end
						local function dr(ds)
							if not ds then
								return
							end
							b0.yoyoParts[ds] = nil
							for _, du in _ip(ds) do
								if du and du.Parent then
									_pc(function()
										du:Destroy()
									end)
								end
							end
						end
						local function ds()
							local du = {}
							for dv in _pr(b0.yoyoParts) do
								_tin(du, dv)
							end
							for _, dv in _ip(du) do
								dr(dv)
							end
						end
						local function du()
							if not bQ.yoyo then
								return
							end
							local dv = os.clock()
							local cd = _tn(bQ.yoyoCooldown) or 1.0
							if dv - di.lastTriggeredAt < cd then
								return
							end
							local dw = cv()
							if not dw then
								return
							end
							local dx = _tn(bQ.yoyoDistanceLimit) or 35
							local dy = cE(dx, _T, _T)
							if not dy or not dy.root or not dy.root.Parent then
								return
							end
							di.lastTriggeredAt = dv
							local dz = _iw("Part")
							dz.Name = "YOYOFollowPart"
							dz.Size = _vn(1, 1, 1)
							dz.Transparency = 1
							dz.CanCollide = _F
							dz.CanTouch = _F
							dz.CanQuery = _F
							dz.Anchored = _T
							dz.CFrame = _cf(dy.root.Position + _vn(0, 2, 0))
							dz.Parent = bN
							local dA = _iw("Attachment")
							dA.Name = "_KH_YoyoRootAtt"
							dA.Parent = dw
							local dB = _iw("Attachment")
							dB.Name = "_KH_YoyoFollowAtt"
							dB.Parent = dz
							local dC = _iw("AlignPosition")
							dC.Name = "_KH_YoyoAlignPos"
							dC.Attachment0 = dA
							dC.Attachment1 = dB
							dC.MaxForce = 120000
							dC.MaxVelocity = 180
							dC.Responsiveness = 95
							dC.Parent = dw
							local dD = _iw("AlignOrientation")
							dD.Name = "_KH_YoyoAlignOri"
							dD.Attachment0 = dA
							dD.Attachment1 = dB
							dD.MaxTorque = 120000
							dD.Responsiveness = 95
							dD.Parent = dw
							local dE = { dz, dA, dB, dC, dD }
							b0.yoyoParts[dE] = _T
							local dF
							local dG = os.clock()
							dF = bG.Heartbeat:Connect(function()
								if S.Unloaded or not bQ.yoyo or os.clock() - dG > 0.5 then
									if dF then
										dF:Disconnect()
									end
									dr(dE)
									return
								end
								if dy.root and dy.root.Parent and dz.Parent and dw.Parent then
									local dH = dy.root.Position - dy.root.CFrame.LookVector * 3.0 + _vn(0, 1.5, 0)
									dz.CFrame = _CF.lookAt(dH, dy.root.Position)
								else
									if dF then
										dF:Disconnect()
									end
									dr(dE)
								end
							end)
							bO:AddItem(dz, 0.65)
						end
						local function dv()
							if not bQ.techHelper then
								return
							end
							local dw = _tn(bQ.techHelperDelay) or 90
							local dx = _tn(bQ.techHelperHold) or 120
							_tkd(_mc(dw / 1000, 0, 0.45), function()
								if S.Unloaded or not bQ.techHelper then
									return
								end
								local dy = cE(30, _T, _T)
								if not dy then
									return
								end
								dj.techHelperTarget = dy.model
								dj.techHelperUntil = os.clock() + _mc(dx / 1000, 0.04, 0.6)
							end)
						end
						local function dw()
							if not bQ.autoLockJump and not bQ.loopRework then
								bQ.autoLockJumpBlocked = _F
								bQ.loopReworkBlocked = _F
								return
							end
							local dx = _tn(bQ.autoLockJumpTargetRadius) or 28
							local dy = cD(dx, _T)
							local dz = _F
							for _, dA in _ip(dy) do
								if cG(dA.model) then
									dz = _T
									break
								end
							end
							bQ.autoLockJumpBlocked = dz
							bQ.loopReworkBlocked = dz
						end
						local function dx(dy)
							if not bQ.autoLockJump and not bQ.loopRework then
								return
							end
							if bQ.autoLockJumpDebounce or bQ.autoLockJumpBlocked or bQ.loopReworkBlocked then
								return
							end
							if dy and dj.lastAnimTrack == dy then
								return
							end
							dj.lastAnimTrack = dy
							local dz = _tn(bQ.autoLockJumpTargetRadius) or 28
							local dA = cE(dz, _T, _T)
							if not dA then
								return
							end
							bQ.autoLockJumpDebounce = _T
							bQ.loopReworkDebounce = _T
							dj.targetModel = dA.model
							_tks(function()
								local dB = _mc((_tn(bQ.autoLockJumpWaitDetect) or 40) / 1000, 0, 0.3)
								if dB > 0 then
									_tkw(dB)
								end
								if S.Unloaded or (not bQ.autoLockJump and not bQ.loopRework) then
									bQ.autoLockJumpDebounce = _F
									bQ.loopReworkDebounce = _F
									return
								end
								dw()
								if bQ.autoLockJumpBlocked then
									bQ.autoLockJumpDebounce = _F
									bQ.loopReworkDebounce = _F
									return
								end
								local dC = _mc((_tn(bQ.autoLockJumpWaitJump) or 50) / 1000, 0, 0.3)
								if dC > 0 then
									_tkw(dC)
								end
								if bQ.forceJumpEnabled or bQ.autoLockJump then
									da()
								end
								local dD = _tn(bQ.autoLockJumpLockDuration) or 350
								dj.lockUntil = os.clock() + _mc(dD / 1000, 0.05, 1.2)
								cz("AutoLockJump", _T)
								local dE = _mc((_tn(bQ.autoLockJumpWaitRemote) or 30) / 1000, 0, 0.3)
								if dE > 0 then
									_tkw(dE)
								end
								if
									not S.Unloaded
									and (bQ.autoLockJump or bQ.loopRework)
									and not bQ.autoLockJumpBlocked
								then
									cJ({ Goal = "LeftClick" })
									_tkd(0.05, function()
										if not S.Unloaded then
											cJ({ Goal = "LeftClickRelease" })
										end
									end)
								end
								_tkd(_mc(dD / 1000 + 0.15, 0.2, 1.5), function()
									bQ.autoLockJumpDebounce = _F
									bQ.loopReworkDebounce = _F
								end)
							end)
						end
						local function dy(dt)
							local dz = cv()
							local dA = cu()
							if not dz or not dA or dA.Health <= 0 then
								cA("AutoLockJump")
								cA("TechHelper")
								cA("Orbit")
								return
							end
							local dB = os.clock()
							if
								(bQ.autoLockJump or bQ.loopRework)
								and dB < dj.lockUntil
								and not bQ.autoLockJumpBlocked
							then
								local dC = dj.targetModel and dj.targetModel.Parent and cv(dj.targetModel)
								if dC then
									cz("AutoLockJump", _T)
									local dD = _vn(dC.Position.X, dz.Position.Y, dC.Position.Z)
									if (dD - dz.Position).Magnitude > 0.2 then
										local dE = _mc((_tn(bQ.autoLockJumpResponsiveness) or 85) / 100, 0.1, 1)
										local dF = _CF.lookAt(dz.Position, dD)
										dz.CFrame = dz.CFrame:Lerp(dF, dE)
									end
								else
									dj.lockUntil = 0
									cA("AutoLockJump")
								end
							else
								if b2.AutoLockJump then
									cA("AutoLockJump")
								end
							end
							if bQ.techHelper and dB < dj.techHelperUntil then
								local dC = dj.techHelperTarget
								local dD = dC and dC.Parent and cv(dC)
								if dD then
									cz("TechHelper", _T)
									local dE = bQ.techHelperLookUp and (dD.Position.Y + 2.0) or dz.Position.Y
									local dF = _vn(dD.Position.X, dE, dD.Position.Z)
									if (dF - dz.Position).Magnitude > 0.2 then
										local dG = _mc((_tn(bQ.techHelperLockPercent) or 85) / 100, 0.05, 1)
										local dH = _CF.lookAt(dz.Position, dF)
										dz.CFrame = dz.CFrame:Lerp(dH, dG)
									end
								else
									dj.techHelperUntil = 0
									cA("TechHelper")
								end
							else
								if b2.TechHelper then
									cA("TechHelper")
								end
							end
							if bQ.orbitEnabled then
								local dC = nil
								if dj.orbitTarget and dj.orbitTarget.Parent then
									local dD = cu(dj.orbitTarget)
									local dE = cv(dj.orbitTarget)
									if dD and dD.Health > 0 and dE and (dE.Position - dz.Position).Magnitude <= 65 then
										dC = { model = dj.orbitTarget, root = dE }
									end
								end
								if not dC then
									dC = cE(45, _T, _T)
									dj.orbitTarget = dC and dC.model or nil
								end
								if dC and dC.root then
									cz("Orbit", _T)
									local dD = _tn(bQ.orbitSpeed) or 4
									local dE = _tn(bQ.orbitRadius) or 8
									local dF = _tn(bQ.orbitHeight) or 2
									dj.orbitAngle = (dj.orbitAngle + (dt or 0.016) * dD) % (math.pi * 2)
									local dG = _vn(math.cos(dj.orbitAngle) * dE, dF, math.sin(dj.orbitAngle) * dE)
									local dH = dC.root.Position + dG
									local dI = bN:Raycast(dC.root.Position, dG)
									if
										dI
										and dI.Instance
										and not dI.Instance:IsDescendantOf(dC.model)
										and not dI.Instance:IsDescendantOf(dz.Parent)
									then
										dH = dI.Position - dG.Unit * 1.5
									end
									dz.CFrame = _CF.lookAt(dH, dC.root.Position)
									dz.AssemblyLinearVelocity = _V3.zero
								else
									cA("Orbit")
								end
							else
								dj.orbitTarget = nil
								if b2.Orbit then
									cA("Orbit")
								end
							end
							if bQ.aimlock then
								local dC = cE(36, _T, _T)
								if dC and dC.root then
									local dD = _vn(dC.root.Position.X, dz.Position.Y, dC.root.Position.Z)
									if (dD - dz.Position).Magnitude > 0.25 then
										local dE = _mc(_tn(bQ.aimlockSmoothness) or 0.35, 0.05, 1)
										dz.CFrame = dz.CFrame:Lerp(_CF.lookAt(dz.Position, dD), dE)
									end
								end
							end
						end
						bX.runUpperGraspRoutine = dl
						bX.runWhirlwindDunkRoutine = dm
						bX.startHunterSurfAssist = dn
						bX.stepHunterSurf = dq
						bX.runYoyoAlignRoutine = du
						bX.cleanupAllYoyoParts = ds
						bX.runTechHelperRoutine = dv
						bX.scanAutoLockJumpBlockers = dw
						bX.triggerAutoLockJumpSequence = dx
						bX.stepHorizontalLockAndTechHelper = dy
					end
					do
						local df = _sm({}, { __mode = "k" })
						local dg = {}
						local function dh(di)
							if S.Unloaded or not di then
								return
							end
							local id = cr(di)
							if not id then
								return
							end
							if b7[id] and bQ.noEndLag then
								c8.sideDashCancelUntil = os.clock() + 0.85
							end
							if (bE.UPPER_GRASP_ANIMS[id] or ca[id]) and bQ.upperGrasp then
								bX.runUpperGraspRoutine()
							end
							if b9[id] and bQ.autoWhirlwindDunk then
								bX.runWhirlwindDunkRoutine(di)
							end
							if b_[id] and bQ.autoSurf then
								bX.startHunterSurfAssist()
							end
							if (bE.YOYO_ANIMS[id] or ce[id]) and bQ.yoyo then
								bX.runYoyoAlignRoutine()
							end
							if (b8[id] or b7[id]) and bQ.techHelper then
								bX.runTechHelperRoutine()
							end
							if (b8[id] or bE.COMBAT_ATTACK_ANIMS[id]) and (bQ.autoLockJump or bQ.loopRework) then
								bX.triggerAutoLockJumpSequence(di)
							end
						end
						local function di(dj)
							if S.Unloaded or not dj or not dj.Parent then
								return
							end
							if bQ.respawnAtDeath and c8.deathCFrame then
								local dk = c8.deathCFrame
								c8.deathCFrame = nil
								task.defer(function()
									_tkw(0.15)
									local dl = cv(dj)
									if dl and dl.Parent then
										dl.CFrame = dk
										dl.AssemblyLinearVelocity = _V3.zero
									end
								end)
							end
							_tks(function()
								local dk = dj:WaitForChild("Humanoid", 5)
								local dl = dj:WaitForChild("HumanoidRootPart", 5)
								if not dk or not dk.Parent or S.Unloaded then
									return
								end
								local dm = dk:FindFirstChildOfClass("Animator") or dk:WaitForChild("Animator", 3) or dk
								if dm and not df[dm] then
									df[dm] = _T
									local dn = dm.AnimationPlayed:Connect(dh)
									_tin(bZ, dn)
								end
								if dl and dl.Parent and not df[dl] then
									df[dl] = _T
									local dn = dl.ChildAdded:Connect(function(dq)
										if S.Unloaded or not dq then
											return
										end
										if dq.Name == "dodgevelocity" then
											c8.lastDodgeVelocityAt = os.clock()
											if bQ.fastDash and dq:IsA("BodyVelocity") then
												_pc(function()
													dq.Velocity = dq.Velocity * 1.18
												end)
											end
										end
									end)
									_tin(bZ, dn)
								end
							end)
						end
						local function dj(dk, dl)
							if S.Unloaded or not dk or not dk.Parent or dk == ct() then
								return
							end
							_tks(function()
								local dm = dk:WaitForChild("Humanoid", 5)
								if not dm or not dm.Parent or S.Unloaded then
									return
								end
								local dn = dm:FindFirstChildOfClass("Animator") or dm:WaitForChild("Animator", 3) or dm
								if dn and not df[dn] then
									df[dn] = _T
									local dq = dn.AnimationPlayed:Connect(function(dr)
										if S.Unloaded or not dr then
											return
										end
										local ds = cs(dr, bE.COUNTER_ANIMS)
										if ds then
											c7(dk, dl)
										end
									end)
									_tin(bZ, dq)
								end
							end)
						end
						local function dk(dl)
							if not dl or dg[dl] then
								return
							end
							dg[dl] = _T
							if dl == bP then
								if dl.Character then
									di(dl.Character)
								end
								return
							end
							if dl.Character then
								dj(dl.Character, dl)
							end
							local dm = dl.CharacterAdded:Connect(function(dn)
								dj(dn, dl)
							end)
							_tin(bZ, dm)
						end
						local dl = bS and bS.hookCharacterAnimations
						if bS then
							bS.hookCharacterAnimations = function(dm)
								if type(dl) == "function" then
									bV("BootstrapHookCharacterAnimations", dl, dm)
								end
								if dm == bP.Character then
									di(dm)
								else
									local dn = bF:GetPlayerFromCharacter(dm)
									dj(dm, dn)
								end
							end
						end
						for _, dm in _ip(bF:GetPlayers()) do
							dk(dm)
						end
						bY.PlayerAdded = bF.PlayerAdded:Connect(dk)
						bY.PlayerRemoving = bF.PlayerRemoving:Connect(function(dm)
							dg[dm] = nil
							cV[dm] = nil
							if dm and dm.Character then
								c1(dm.Character)
								c3(dm.Character)
								c5(dm.Character)
								local hl = b0.highlights[dm.Character]
								if hl and hl.Parent then
									hl:Destroy()
								end
								b0.highlights[dm.Character] = nil
							end
						end)
						local dm = cC()
						if dm then
							for _, dn in _ip(dm:GetChildren()) do
								if dn:IsA("Model") and dn ~= ct() and not bF:GetPlayerFromCharacter(dn) then
									dj(dn, nil)
								end
							end
							bY.LiveAdded = dm.ChildAdded:Connect(function(dn)
								if
									not S.Unloaded
									and dn:IsA("Model")
									and dn ~= ct()
									and not bF:GetPlayerFromCharacter(dn)
								then
									dj(dn, nil)
								end
							end)
						end
						bX.attachLocalCharacterHooks = di
						bX.attachEnemyCharacterHooks = dj
					end
					do
						local function df(dg)
							if not bT then
								return _F
							end
							local dh = (not bT.Options) or (bT.Options[dg] == nil)
							local di = (not bT.Toggles) or (bT.Toggles[dg] == nil)
							return dh and di
						end
						local function dg(dh, di)
							if not dh then
								return nil
							end
							local ok, dj = _pc(function()
								if dh.AddRightGroupbox then
									return dh:AddRightGroupbox(di)
								elseif dh.AddLeftGroupbox then
									return dh:AddLeftGroupbox(di)
								end
								return nil
							end)
							if ok then
								return dj
							end
							return nil
						end
						local function dh(di, dj, dk)
							if not di or not di.AddToggle or not df(dj) then
								return nil
							end
							local ok, dl = _pc(function()
								return di:AddToggle(dj, dk)
							end)
							return ok and dl or nil
						end
						local function di(dj, dk, dl)
							if not dj or not dj.AddSlider or not df(dk) then
								return nil
							end
							local ok, dm = _pc(function()
								return dj:AddSlider(dk, dl)
							end)
							return ok and dm or nil
						end
						if bU then
							local dj = dg(bU.Combat, "Defense, Counter & Reset Tuning")
							if dj then
								dh(dj, "M1AfterBlock", {
									Text = "M1 After Block",
									Default = bQ.m1AfterBlock,
									Callback = function(dk)
										bQ.m1AfterBlock = dk
									end,
								})
								dh(dj, "M1Reset", {
									Text = "M1 Reset",
									Default = bQ.m1Reset,
									Callback = function(dk)
										bQ.m1Reset = dk
									end,
								})
								di(dj, "M1ResetDistance", {
									Text = "M1 Reset Distance",
									Default = bQ.m1ResetDistance,
									Min = 2,
									Max = 20,
									Rounding = 1,
									Callback = function(dk)
										bQ.m1ResetDistance = _tn(dk) or 8
									end,
								})
								di(dj, "M1ResetRotation", {
									Text = "M1 Reset Rotation",
									Default = bQ.m1ResetRotation,
									Min = 0,
									Max = 360,
									Rounding = 0,
									Callback = function(dk)
										bQ.m1ResetRotation = _tn(dk) or 180
									end,
								})
								di(dj, "HitboxAbuseAngle", {
									Text = "Hitbox Angle (deg)",
									Default = bQ.hitboxAngle,
									Min = -180,
									Max = 180,
									Rounding = 0,
									Callback = function(dk)
										bQ.hitboxAngle = _tn(dk) or 90
									end,
								})
								di(dj, "HitboxAbuseDelay", {
									Text = "Hitbox Delay (ms)",
									Default = bQ.hitboxDelay,
									Min = 0,
									Max = 300,
									Rounding = 0,
									Callback = function(dk)
										bQ.hitboxDelay = _tn(dk) or 20
									end,
								})
								di(dj, "HitboxAbuseDuration", {
									Text = "Hitbox Duration (ms)",
									Default = bQ.hitboxDuration,
									Min = 20,
									Max = 500,
									Rounding = 0,
									Callback = function(dk)
										bQ.hitboxDuration = _tn(dk) or 140
									end,
								})
								dh(dj, "HitboxSilentLock", {
									Text = "Hitbox Silent Lock",
									Default = bQ.hitboxSilentLock,
									Callback = function(dk)
										bQ.hitboxSilentLock = dk
									end,
								})
								dh(dj, "AutoDodge", {
									Text = "Auto Dodge / Evade",
									Default = bQ.autoDodge,
									Callback = function(dk)
										bQ.autoDodge = dk
									end,
								})
								di(dj, "AutoDodgeDistance", {
									Text = "Auto Dodge Range",
									Default = bQ.autoDodgeDistance,
									Min = 4,
									Max = 28,
									Rounding = 1,
									Callback = function(dk)
										bQ.autoDodgeDistance = _tn(dk) or 14
									end,
								})
								di(dj, "AutoDodgeDelay", {
									Text = "Auto Dodge Delay (ms)",
									Default = bQ.autoDodgeDelay,
									Min = 0,
									Max = 250,
									Rounding = 0,
									Callback = function(dk)
										bQ.autoDodgeDelay = _tn(dk) or 30
									end,
								})
								di(dj, "CounterCooldown", {
									Text = "Counter Cooldown (s)",
									Default = bQ.counterCooldown,
									Min = 0.2,
									Max = 5.0,
									Rounding = 2,
									Callback = function(dk)
										bQ.counterCooldown = _tn(dk) or 1.25
									end,
								})
								di(dj, "CounterToxicRange", {
									Text = "Taunt Distance",
									Default = bQ.counterToxicRange,
									Min = 4,
									Max = 40,
									Rounding = 0,
									Callback = function(dk)
										bQ.counterToxicRange = _tn(dk) or 14
									end,
								})
							end
							local dk = dg(bU.Techs, "Grasp, YOYO & Lock Tuning")
							if dk then
								di(dk, "UpperGraspSearchRadius", {
									Text = "Upper Grasp Radius",
									Default = bQ.upperGraspSearchRadius,
									Min = 8,
									Max = 50,
									Rounding = 0,
									Callback = function(dl)
										bQ.upperGraspSearchRadius = _tn(dl) or 25
									end,
								})
								di(dk, "UpperGraspAfterDelay", {
									Text = "Upper Grasp Delay (ms)",
									Default = bQ.upperGraspAfterDelay,
									Min = 0,
									Max = 250,
									Rounding = 0,
									Callback = function(dl)
										bQ.upperGraspAfterDelay = _tn(dl) or 80
									end,
								})
								di(dk, "UpperGraspTweenTime", {
									Text = "Upper Grasp Tween (s)",
									Default = bQ.upperGraspTweenTime,
									Min = 0.04,
									Max = 0.6,
									Rounding = 2,
									Callback = function(dl)
										bQ.upperGraspTweenTime = _tn(dl) or 0.18
									end,
								})
								di(dk, "UpperGraspCooldownSeconds", {
									Text = "Upper Grasp Cooldown (s)",
									Default = bQ.upperGraspCooldownSeconds,
									Min = 0.3,
									Max = 5.0,
									Rounding = 2,
									Callback = function(dl)
										bQ.upperGraspCooldownSeconds = _tn(dl) or 1.5
									end,
								})
								di(dk, "LethalDashDelay", {
									Text = "Whirlwind Dunk Delay (ms)",
									Default = bQ.lethalDashDelay,
									Min = 0,
									Max = 350,
									Rounding = 0,
									Callback = function(dl)
										bQ.lethalDashDelay = _tn(dl) or 120
									end,
								})
								di(dk, "YOYODistanceLimit", {
									Text = "YOYO Max Distance",
									Default = bQ.yoyoDistanceLimit,
									Min = 10,
									Max = 80,
									Rounding = 0,
									Callback = function(dl)
										bQ.yoyoDistanceLimit = _tn(dl) or 35
									end,
								})
								di(dk, "YOYOCooldown", {
									Text = "YOYO Cooldown (s)",
									Default = bQ.yoyoCooldown,
									Min = 0.2,
									Max = 4.0,
									Rounding = 2,
									Callback = function(dl)
										bQ.yoyoCooldown = _tn(dl) or 1.0
									end,
								})
								di(dk, "TechHelperDelay", {
									Text = "Tech Helper Delay (ms)",
									Default = bQ.techHelperDelay,
									Min = 0,
									Max = 300,
									Rounding = 0,
									Callback = function(dl)
										bQ.techHelperDelay = _tn(dl) or 90
									end,
								})
								di(dk, "TechHelperHold", {
									Text = "Tech Helper Hold (ms)",
									Default = bQ.techHelperHold,
									Min = 0,
									Max = 400,
									Rounding = 0,
									Callback = function(dl)
										bQ.techHelperHold = _tn(dl) or 120
									end,
								})
								dh(dk, "TechHelperLookUp", {
									Text = "Tech Helper Look Up",
									Default = bQ.techHelperLookUp,
									Callback = function(dl)
										bQ.techHelperLookUp = dl
									end,
								})
								dh(dk, "AutoLockJump", {
									Text = "Loop Dash / Auto Lock Jump",
									Default = bQ.autoLockJump,
									Callback = function(dl)
										bQ.autoLockJump = dl
										bQ.loopRework = dl
										if not dl then
											cA("AutoLockJump")
										end
									end,
								})
								di(dk, "AutoLockJumpRadius", {
									Text = "Loop Dash Radius",
									Default = bQ.autoLockJumpTargetRadius,
									Min = 8,
									Max = 60,
									Rounding = 0,
									Callback = function(dl)
										bQ.autoLockJumpTargetRadius = _tn(dl) or 28
									end,
								})
								di(dk, "AutoLockJumpDuration", {
									Text = "Loop Dash Lock (ms)",
									Default = bQ.autoLockJumpLockDuration,
									Min = 50,
									Max = 1000,
									Rounding = 0,
									Callback = function(dl)
										bQ.autoLockJumpLockDuration = _tn(dl) or 350
									end,
								})
								di(dk, "AutoLockJumpResponsiveness", {
									Text = "Loop Dash Responsiveness",
									Default = bQ.autoLockJumpResponsiveness,
									Min = 10,
									Max = 100,
									Rounding = 0,
									Callback = function(dl)
										bQ.autoLockJumpResponsiveness = _tn(dl) or 85
									end,
								})
								dh(dk, "ForceJumpEnabled", {
									Text = "Force Jump Assist",
									Default = bQ.forceJumpEnabled,
									Callback = function(dl)
										bQ.forceJumpEnabled = dl
									end,
								})
								di(dk, "ForceJumpHeight", {
									Text = "Force Jump Velocity",
									Default = bQ.forceJumpVelocity,
									Min = 20,
									Max = 120,
									Rounding = 0,
									Callback = function(dl)
										bQ.forceJumpVelocity = _tn(dl) or 55
										bQ.autoLockJumpForceJumpHeight = bQ.forceJumpVelocity
									end,
								})
								dh(dk, "OrbitLock", {
									Text = "Orbit Lock-On",
									Default = bQ.orbitEnabled,
									Callback = function(dl)
										bQ.orbitEnabled = dl
										if not dl then
											cA("Orbit")
										end
									end,
								})
								di(dk, "OrbitRadius", {
									Text = "Orbit Radius",
									Default = bQ.orbitRadius,
									Min = 3,
									Max = 25,
									Rounding = 1,
									Callback = function(dl)
										bQ.orbitRadius = _tn(dl) or 8
									end,
								})
								di(dk, "OrbitHeight", {
									Text = "Orbit Height",
									Default = bQ.orbitHeight,
									Min = -5,
									Max = 15,
									Rounding = 1,
									Callback = function(dl)
										bQ.orbitHeight = _tn(dl) or 2
									end,
								})
								di(dk, "OrbitSpeed", {
									Text = "Orbit Speed",
									Default = bQ.orbitSpeed,
									Min = 0.5,
									Max = 12,
									Rounding = 1,
									Callback = function(dl)
										bQ.orbitSpeed = _tn(dl) or 4
									end,
								})
								dh(dk, "Aimlock", {
									Text = "Soft Aimlock",
									Default = bQ.aimlock,
									Callback = function(dl)
										bQ.aimlock = dl
									end,
								})
							end
							local dl = dg(bU.Movement, "Character Protection & State")
							if dl then
								dh(dl, "AntiRagdoll", {
									Text = "Anti Ragdoll",
									Default = bQ.antiRagdoll,
									Callback = function(dm)
										bQ.antiRagdoll = dm
									end,
								})
								dh(dl, "ForceRagdoll", {
									Text = "Force Ragdoll (PlatformStand)",
									Default = bQ.ragdoll,
									Callback = function(dm)
										bQ.ragdoll = dm
										bQ.ragdollLoop = dm
										local dn = cu()
										if dn and dn.Parent then
											dn.PlatformStand = dm
										end
									end,
								})
								dh(dl, "RespawnAtDeath", {
									Text = "Respawn At Death",
									Default = bQ.respawnAtDeath,
									Callback = function(dm)
										bQ.respawnAtDeath = dm
									end,
								})
								dh(dl, "DashClip", {
									Text = "Dash Clip Bypass",
									Default = bQ.dashclipEnabled,
									Callback = function(dm)
										bQ.dashclipEnabled = dm
										if not dm and not bQ.noClip and not bQ.onlyTorsoCollisions then
											dc()
										end
									end,
								})
								dh(dl, "FastDash", {
									Text = "Fast Dash Velocity",
									Default = bQ.fastDash,
									Callback = function(dm)
										bQ.fastDash = dm
									end,
								})
							end
						end
						_tin(S.StepHooks, {
							name = "Mod04_DefenseAndCounterStep",
							fn = function(dt)
								cY()
								cR()
								cS()
								c_()
								db()
								dd()
								bX.scanAutoLockJumpBlockers()
								bX.stepHunterSurf()
								bX.stepHorizontalLockAndTechHelper(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod04_DefenseVisualIndicators",
							fn = function()
								c6()
							end,
						})
						_tin(S.UnloadHooks, function()
							bQ.AutoBlock = _F
							bQ.autoCounter = _F
							bQ.autoDodge = _F
							bQ.orbitEnabled = _F
							bQ.autoLockJump = _F
							bQ.loopRework = _F
							bQ.techHelper = _F
							bQ.yoyo = _F
							bQ.ragdoll = _F
							bQ.dashclipEnabled = _F
							cO()
							cB()
							dc()
							bX.cleanupAllYoyoParts()
							for _, dj in _pr(bY) do
								if dj then
									_pc(function()
										dj:Disconnect()
									end)
								end
							end
							table.clear(bY)
							for _, dj in _ip(bZ) do
								if dj then
									_pc(function()
										dj:Disconnect()
									end)
								end
							end
							table.clear(bZ)
							for dj, hl in _pr(b0.highlights) do
								if hl and hl.Parent then
									_pc(function()
										hl:Destroy()
									end)
								end
								b0.highlights[dj] = nil
							end
							for dj in _pr(b0.blockIndicators) do
								c1(dj)
							end
							for dj in _pr(b0.arrowIndicators) do
								c3(dj)
							end
							for dj in _pr(b0.hitboxAdornments) do
								c5(dj)
							end
							local dj = cu()
							if dj and dj.Parent then
								dj.PlatformStand = _F
							end
						end)
					end
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
		do
			local bD = (function()
				return function(bE)
					if type(bE) ~= "table" then
						return
					end
					local bF = bE.Library
					local bG = bE.Window
					local bH = bE.Tabs or {}
					local S = bE.S or {}
					local bI = bE.State or {}
					local bJ = bE.Conns or {}
					local bK = bE.ESPObjects or {}
					local bL = bE.Helpers or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or bI
					local bM = type(cloneref) == "function" and cloneref or function(bN)
						return bN
					end
					local function bN(bO)
						if game and type(game.GetService) == "function" then
							local ok, bP = _pc(game.GetService, game, bO)
							if ok and bP then
								return bM(bP)
							end
						end
						return nil
					end
					local bO = bE.Players or bN("Players")
					local bP = bE.RunService or bN("RunService")
					local bQ = bE.Lighting or bN("Lighting")
					local bR = bE.UserInputService or bN("UserInputService")
					local bS = bE.TweenService or bN("TweenService")
					local bT = bE.TeleportService or bN("TeleportService")
					local bU = bE.HttpService or bN("HttpService")
					local bV = bE.ReplicatedStorage or bN("ReplicatedStorage")
					local bW = bE.TextChatService or bN("TextChatService")
					local bX = bE.VirtualUser or bN("VirtualUser")
					local bY = bE.VirtualInputManager or bN("VirtualInputManager")
					local bZ = bN("Stats")
					local b0 = bN("CoreGui")
					local b1 = bN("TextService")
					local b2 = bN("StarterGui")
					local b3 = bN("MarketplaceService")
					local b4 = bN("CollectionService")
					local b5 = bE.LocalPlayer or (bO and bO.LocalPlayer)
					local b6 = bE.CLEAN_SLUG or "The_Strongest_Battlegrounds"
					local b7 = bE.TELEPORTS or {}
					local b8 = bE.MOVESET_SCRIPTS or {}
					local b9 = bE.SHADER_SKYBOXES or {}
					local b_ = bE.COUNTER_ANIMS or {}
					local ca = {
						KJ = "rbxassetid://17140853847",
						Tech = "rbxassetid://113596928331434",
						Default = "rbxassetid://12252402662",
					}
					local ce = "rbxassetid://110204605000367"
					local cg = bE.safeCall
						or function(ci, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, cj, ck = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(b6) .. ":M05:" .. _ts(ci) .. "] " .. _ts(cj))
							end
							return ok, cj, ck
						end
					local ci = bE.clearConn
						or function(cj)
							local ck = bJ[cj]
							if
								ck
								and (
									_tf(ck) == "RBXScriptConnection"
									or (type(ck) == "table" and type(ck.Disconnect) == "function")
								)
							then
								_pc(function()
									ck:Disconnect()
								end)
							end
							bJ[cj] = nil
						end
					local cj = bE.getFlag
						or function(ck, cm)
							if bI[ck] ~= nil then
								return bI[ck]
							end
							if bF and bF.Flags and bF.Flags[ck] ~= nil then
								return bF.Flags[ck]
							end
							if bF and bF.Options and bF.Options[ck] and bF.Options[ck].Value ~= nil then
								return bF.Options[ck].Value
							end
							return cm
						end
					local function ck(cm, cn, co, cp)
						if bF and type(bF.Notify) == "function" then
							_pc(function()
								bF:Notify({ Title = _ts(cm or "Katalyst"), Description = _ts(cn or ""), Time = co or 3, Type = cp })
							end)
						end
					end
					local function cm(cn)
						if not bF then
							return _F
						end
						local co = bF.Options
						local cp = bF.Toggles
						return (not co or co[cn] == nil) and (not cp or cp[cn] == nil)
					end
					local function cn()
						if workspace ~= nil then
							return workspace
						end
						return bN("Workspace")
					end
					local function co()
						local ws = cn()
						return ws and ws.CurrentCamera or nil
					end
					local function cp(cq)
						local p = cq or b5
						if not p then
							return nil
						end
						return p.Character
					end
					local function cq(cr)
						local c = cr or cp()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function cr(cs)
						local c = cs or cp()
						if not c or _tf(c) ~= "Instance" then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart")
							or c:FindFirstChild("Torso")
							or c:FindFirstChild("UpperTorso")
					end
					local function cs(ct)
						local cu = cq(ct)
						if not cu then
							return nil
						end
						return cu:FindFirstChildOfClass("Animator")
					end
					local function ct(cu)
						if cu and _tf(cu) == "Instance" then
							_pc(function()
								cu:Destroy()
							end)
						end
					end
					local function cu()
						if type(gethui) == "function" then
							local ok, cv = _pc(gethui)
							if ok and cv then
								return cv
							end
						end
						if b0 then
							local ok = _pc(function()
								local cv = _iw("Folder")
								cv.Parent = b0
								cv:Destroy()
							end)
							if ok then
								return b0
							end
						end
						if b5 then
							local pg = b5:FindFirstChildOfClass("PlayerGui")
							if pg then
								return pg
							end
						end
						return b0
					end
					local function cv()
						return type(Drawing) == "table" and type(Drawing.new) == "function"
					end
					local function cx(cy, cz)
						if not cv() then
							return nil
						end
						local ok, cA = _pc(Drawing.new, cy)
						if not ok or not cA then
							return nil
						end
						if type(cz) == "table" then
							for k, v in _pr(cz) do
								_pc(function()
									cA[k] = v
								end)
							end
						end
						return cA
					end
					local function cy(cz)
						if not cz then
							return
						end
						if type(cz.Remove) == "function" then
							_pc(cz.Remove, cz)
						elseif type(cz.Destroy) == "function" then
							_pc(cz.Destroy, cz)
						end
					end
					local cz = {}
					local cA = {}
					local cB = {}
					local function cC(cD)
						if cD then
							_tin(cz, cD)
						end
						return cD
					end
					local function cD(cE)
						if cE then
							_tin(cA, cE)
						end
						return cE
					end
					local function cE(cF)
						if cF then
							_tin(cB, cF)
						end
						return cF
					end
					local function cF()
						if type(bL.getOtherPlayerNames) == "function" then
							return bL.getOtherPlayerNames()
						end
						local cG = { "-- None --" }
						if bO then
							for _, cH in _ip(bO:GetPlayers()) do
								if cH ~= b5 then
									_tin(cG, cH.Name)
								end
							end
						end
						return cG
					end
					local function cG(cH)
						if not bO or type(cH) ~= "string" or cH == "" or cH == "-- None --" then
							return nil
						end
						local cI = bO:FindFirstChild(cH)
						if cI and cI:IsA("Player") then
							return cI
						end
						local cJ = cH:lower()
						for _, cK in _ip(bO:GetPlayers()) do
							if cK.Name:lower() == cJ or cK.DisplayName:lower() == cJ then
								return cK
							end
						end
						return nil
					end
					local function cH(cI, cJ)
						local cK = _mx(0, _mf(_tn(cI) or 0))
						local cL = _mf(cK / 3600)
						local cM = _mf((cK % 3600) / 60)
						local cN = cK % 60
						if cJ then
							if cL > 0 then
								return _sf("%dh %02dm", cL, cM)
							end
							return _sf("%dm %02ds", cM, cN)
						end
						if cK < 60 then
							return _ts(cK) .. "s up"
						elseif cL > 0 then
							return _sf("%dh %02dm up", cL, cM)
						end
						return _sf("%dm %02ds up", cM, cN)
					end
					local cI = {
						Red = _cr(255, 65, 65),
						Blue = _cr(66, 133, 255),
						Cyan = _cr(0, 210, 255),
						Green = _cr(80, 220, 120),
						Purple = _cr(170, 95, 255),
						Orange = _cr(255, 140, 40),
						Pink = _cr(255, 110, 180),
						White = _cr(255, 255, 255),
						Gold = _cr(255, 210, 60),
					}
					local function cJ(cK)
						if _tf(cK) == "Color3" then
							return cK
						end
						if type(cK) == "table" and _tf(cK.Color) == "Color3" then
							return cK.Color
						end
						if type(cK) == "string" then
							if cI[cK] then
								return cI[cK]
							end
							local cL = cK:gsub("#", "")
							if #cL == 6 then
								local r = _tn(cL:sub(1, 2), 16)
								local g = _tn(cL:sub(3, 4), 16)
								local b = _tn(cL:sub(5, 6), 16)
								if r and g and b then
									return _cr(r, g, b)
								end
							end
						end
						return nil
					end
					local function cK(cL)
						local cM = {}
						for cN in _ts(cL or ""):gmatch("[^,]+") do
							local cO = cN:match("^%s*(.-)%s*$"):lower()
							if cO ~= "" then
								cM[cO] = _T
							end
						end
						return cM
					end
					local function cL()
						local cM = 0
						if bZ then
							_pc(function()
								local cN = bZ:FindFirstChild("Network")
								local cO = cN and cN:FindFirstChild("ServerStatsItem")
								local dp = cO and cO:FindFirstChild("Data Ping")
								if dp and type(dp.GetValue) == "function" then
									cM = _mf(dp:GetValue())
								end
							end)
						end
						return cM
					end
					local cM = {}
					local cN = {}
					bE.MoveExt = cM
					bE.VisualsExt = cN
					bI.Mod05 = bI.Mod05
						or {
							FlyEnabled = _F,
							FlySpeed = 75,
							SelfNoClip = _F,
							InfiniteJump = _F,
							CharacterRotation = _F,
							RotationSpeed = 180,
							SelectedPlayerTP = "-- None --",
							TPBehindOffset = 4,
							VoidBoundaryGuard = _F,
							VoidFloorY = -120,
							LastSafeCFrame = nil,
							SavedSpotCFrame = nil,
							LightingBrightness = 2,
							LightingClockTime = 14,
							UseCustomLightingTime = _F,
							ColorCorrectionEnabled = _F,
							CCSaturation = 0.15,
							CCContrast = 0.08,
							CCBrightness = 0,
							CCTintColor = _cr(255, 255, 255),
							FullBright = _F,
							SceneryParticleFilter = _F,
							MapGeometryCleaner = _F,
							ClearDecals = _F,
							RemoveFoliage = _F,
							FrameRatePreset = "Default",
							ESPBoxes = _T,
							ESPBoxStyle = "Corner",
							ESPChams = _T,
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPHealthText = _T,
							ESPShowWeapon = _F,
							ESPShowFlags = _T,
							ESPMaxDistance = 1500,
							ESPDummy = _F,
							ESPOutline = _T,
							ESPFilled = _F,
							SkillCooldownHUD = _F,
							AwakeningHUD = _F,
							ShowCharacterOverhead = _F,
							AvatarCardHUD = _F,
							CustomBadges = _F,
							CustomBadgeText = "KATALYST",
							CustomBadgeColor = _cr(0, 210, 255),
							AnimPreviewId = "",
							AnimPreviewSpeed = 1.1,
							IdleKeepAlive = _F,
							StaffChecker = _F,
							StaffAutoHop = _F,
							HopTimerRemaining = 0,
							LastHopAnnounceMinute = -1,
							ServerListCache = {},
							ServerListLabels = { "-- Click Refresh Servers --" },
							SelectedServerId = nil,
							EstimatedFPS = 60,
						}
					local M5 = bI.Mod05
					do
						local cO = nil
						local cP = nil
						local cQ = {}
						local cR = {}
						local cS = {}
						local cT = {}
						local cU = {}
						local cV = nil
						local cW = 0
						local function cX(cY)
							if not bR or not cY then
								return _V3.zero
							end
							local cf = cY.CFrame
							local cZ = _V3.zero
							if bR:IsKeyDown(Enum.KeyCode.W) then
								cZ += cf.LookVector
							end
							if bR:IsKeyDown(Enum.KeyCode.S) then
								cZ -= cf.LookVector
							end
							if bR:IsKeyDown(Enum.KeyCode.D) then
								cZ += cf.RightVector
							end
							if bR:IsKeyDown(Enum.KeyCode.A) then
								cZ -= cf.RightVector
							end
							if bR:IsKeyDown(Enum.KeyCode.Space) then
								cZ += _vn(0, 1, 0)
							end
							if bR:IsKeyDown(Enum.KeyCode.LeftControl) or bR:IsKeyDown(Enum.KeyCode.C) then
								cZ -= _vn(0, 1, 0)
							end
							if cZ.Magnitude > 0.001 then
								return cZ.Unit
							end
							return _V3.zero
						end
						function cM.cleanupFlight()
							if cP then
								_pc(function()
									cP.VectorVelocity = _V3.zero
									cP:Destroy()
								end)
								cP = nil
							end
							if cO then
								ct(cO)
								cO = nil
							end
							local cY = cq()
							if cY and cY.PlatformStand then
								cY.PlatformStand = _F
							end
						end
						function cM.setFlyEnabled(cY)
							M5.FlyEnabled = cY and _T or _F
							if not M5.FlyEnabled then
								cM.cleanupFlight()
							end
						end
						function cM.stepFlight(dt)
							if not M5.FlyEnabled then
								if cP or cO then
									cM.cleanupFlight()
								end
								return
							end
							local cY = cp()
							local cZ = cq(cY)
							local c0 = cr(cY)
							local c1 = co()
							if not cY or not cZ or not c0 or cZ.Health <= 0 or not c1 then
								cM.cleanupFlight()
								return
							end
							if not cO or cO.Parent ~= c0 then
								cM.cleanupFlight()
								cO = _iw("Attachment")
								cO.Name = "_KH_FlyAttachment"
								cO.Parent = c0
								cP = _iw("LinearVelocity")
								cP.Name = "_KH_FlyVelocity"
								cP.Attachment0 = cO
								cP.MaxForce = math.huge
								cP.RelativeTo = Enum.ActuatorRelativeTo.World
								cP.VectorVelocity = _V3.zero
								cP.Parent = c0
							end
							cZ.PlatformStand = _T
							local c2 = _tn(M5.FlySpeed) or 75
							if bR and bR:IsKeyDown(Enum.KeyCode.LeftShift) then
								c2 = c2 * 1.65
							end
							local c3 = cX(c1)
							cP.VectorVelocity = c3 * c2
							local c4 = _vn(c1.CFrame.LookVector.X, 0, c1.CFrame.LookVector.Z)
							if c4.Magnitude > 0.01 then
								local c5 = _CF.lookAt(c0.Position, c0.Position + c4)
								c0.CFrame = c0.CFrame:Lerp(c5, _mc((dt or 0.016) * 14, 0, 1))
							end
						end
						function cM.restoreSelfCollisions()
							for cY, cZ in _pr(cQ) do
								if cY and cY.Parent then
									_pc(function()
										cY.CanCollide = cZ
									end)
								end
							end
							table.clear(cQ)
						end
						function cM.stepSelfNoClip()
							if not M5.SelfNoClip then
								if next(cQ) ~= nil then
									cM.restoreSelfCollisions()
								end
								return
							end
							local cY = cp()
							if not cY then
								return
							end
							for _, cZ in _ip(cY:GetDescendants()) do
								if cZ:IsA("BasePart") then
									if cQ[cZ] == nil then
										cQ[cZ] = cZ.CanCollide
									end
									cZ.CanCollide = _F
								end
							end
						end
						local function cY(cZ)
							local n = cZ.Name
							return n == "Torso" or n == "UpperTorso" or n == "LowerTorso" or n == "HumanoidRootPart"
						end
						function cM.setOnlyTorsoCollisions(cZ)
							if not bI.onlyTorsoCollisions then
								return
							end
							if not cZ or not cZ.Parent or cZ == cp() then
								return
							end
							for _, c0 in _ip(cZ:GetDescendants()) do
								if c0:IsA("BasePart") then
									if cR[c0] == nil then
										cR[c0] = c0.CanCollide
									end
									c0.CanCollide = cY(c0)
								end
							end
						end
						local function cZ()
							for c0, c1 in _pr(cS) do
								if c1 and type(c1.Disconnect) == "function" then
									_pc(c1.Disconnect, c1)
								end
								cS[c0] = nil
							end
							for c0, c1 in _pr(cT) do
								if c1 and type(c1.Disconnect) == "function" then
									_pc(c1.Disconnect, c1)
								end
								cT[c0] = nil
							end
						end
						local function c0(c1, c2)
							if not c1 or not c1.Parent then
								return
							end
							if not c1:FindFirstChild("HumanoidRootPart") and not c1:FindFirstChild("Humanoid") then
								return
							end
							cM.setOnlyTorsoCollisions(c1)
							local c3 = c2 and cT or cS
							if c3[c1] then
								return
							end
							local c4 = c1.DescendantAdded:Connect(function(c5)
								if bI.onlyTorsoCollisions and c5:IsA("BasePart") then
									if cR[c5] == nil then
										cR[c5] = c5.CanCollide
									end
									c5.CanCollide = cY(c5)
								end
							end)
							local c5
							c5 = c1.AncestryChanged:Connect(function(_, c6)
								if not c6 then
									_pc(c4.Disconnect, c4)
									_pc(c5.Disconnect, c5)
									c3[c1] = nil
								end
							end)
							c3[c1] = c4
							cC(c4)
							cC(c5)
						end
						function cM.syncOnlyTorsoCollisions(c1)
							bI.onlyTorsoCollisions = c1 and _T or _F
							cZ()
							if not bI.onlyTorsoCollisions then
								for c2, c3 in _pr(cR) do
									if c2 and c2.Parent then
										_pc(function()
											c2.CanCollide = c3
										end)
									end
								end
								table.clear(cR)
								return
							end
							if bO then
								for _, c2 in _ip(bO:GetPlayers()) do
									if c2 ~= b5 then
										if c2.Character then
											c0(c2.Character, _F)
										end
										local c3 = c2.CharacterAdded:Connect(function(ch)
											_tkw(0.25)
											if bI.onlyTorsoCollisions then
												c0(ch, _F)
											end
										end)
										cS[c2] = c3
										cC(c3)
									end
								end
							end
							local ws = cn()
							if ws then
								local c2 = ws:FindFirstChild("Live")
								local c3 = c2 or ws
								for _, c4 in _ip(c3:GetChildren()) do
									if c4:IsA("Model") and c4.Name == "Weakest Dummy" then
										c0(c4, _T)
									end
								end
							end
						end
						function cM.stepWalkAndJump()
							local c1 = cp()
							local c2 = cq(c1)
							if not c1 or not c2 then
								return
							end
							if bI.SpeedBoost then
								c2.WalkSpeed = _tn(bI.SpeedValue) or 36
							end
							if bI.JumpBoost then
								c2.UseJumpPower = _T
								c2.JumpPower = _tn(bI.JumpValue) or 65
							end
							if bI.autoJump and c2.MoveDirection.Magnitude > 0.1 then
								c2.Jump = _T
							end
							if bI.noStun then
								local c3 = c1:FindFirstChild("Stunned")
								if c3 then
									ct(c3)
								end
								if c1:GetAttribute("Stunned") then
									c1:SetAttribute("Stunned", _F)
								end
								if not M5.FlyEnabled then
									c2.PlatformStand = _F
								end
								if c2.WalkSpeed < 16 then
									c2.WalkSpeed = bI.SpeedBoost and (_tn(bI.SpeedValue) or 36) or 16
								end
							end
							if bI.noSlow and c2.WalkSpeed < 16 then
								c2.WalkSpeed = bI.SpeedBoost and (_tn(bI.SpeedValue) or 36) or 16
							end
							if bI.noFatigue and c1:GetAttribute("Fatigue") then
								c1:SetAttribute("Fatigue", _F)
							end
						end
						function cM.stepRotation(dt)
							local c1 = cr()
							local c2 = cq()
							if not c1 or not c2 then
								return
							end
							if M5.CharacterRotation then
								c2.AutoRotate = _F
								local c3 = _tn(M5.RotationSpeed) or 180
								cW = (cW + _mr(c3) * (dt or 0.016)) % (math.pi * 2)
								c1.CFrame = _cf(c1.Position) * _ca(0, cW, 0)
							elseif not bI.spin and not c2.AutoRotate then
								c2.AutoRotate = _T
							end
						end
						function cM.setInvisible(c1)
							bI.invisible = c1 and _T or _F
							local c2 = cp()
							if not c2 then
								return
							end
							if bI.invisible then
								for _, p in _ip(c2:GetDescendants()) do
									if (p:IsA("BasePart") or p:IsA("Decal")) and p.Name ~= "HumanoidRootPart" then
										if cU[p] == nil then
											cU[p] = p.Transparency
										end
										p.Transparency = 1
									end
								end
							else
								for p, c3 in _pr(cU) do
									if p and p.Parent then
										_pc(function()
											p.Transparency = c3
										end)
									end
								end
								table.clear(cU)
							end
						end
						function cM.setBodyScale(c1)
							local c2 = _tn(c1) or 1
							bI.scale = c2
							local c3 = cq()
							if not c3 then
								return
							end
							local c4 = _F
							for _, c5 in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
								local nv = c3:FindFirstChild(c5)
								if nv and nv:IsA("NumberValue") then
									nv.Value = c2
									c4 = _T
								end
							end
							if not c4 and c2 ~= 1 then
								ck("Scale", "no scale (R6 avatar)", 2)
							end
						end
						function cM.stepFling()
							if not bI.fling then
								if cV then
									local r = cr()
									if r then
										r.AssemblyLinearVelocity = _V3.zero
										r.AssemblyAngularVelocity = _V3.zero
										r.CFrame = cV
									end
									cV = nil
								end
								return
							end
							local c1 = cr()
							if not c1 then
								return
							end
							if not cV then
								cV = c1.CFrame
							end
							local c2 = nil
							local c3 = cG(bI.FlingTarget)
							if c3 and c3.Character then
								c2 = c3.Character
							elseif type(bL.findNearestTarget) == "function" then
								c2 = bL.findNearestTarget(45)
							end
							local c4 = c2 and cr(c2)
							if c4 then
								c1.CFrame = c4.CFrame * _cf(math.random(-2, 2) * 0.25, 0, math.random(-2, 2) * 0.25)
								c1.AssemblyLinearVelocity = _vn(2500, 1500, 2500)
								c1.AssemblyAngularVelocity = _vn(9000, 9000, 9000)
							end
						end
						function cM.teleportToCFrame(cf)
							local c1 = cr()
							if not c1 or _tf(cf) ~= "CFrame" then
								return _F
							end
							c1.AssemblyLinearVelocity = _V3.zero
							c1.AssemblyAngularVelocity = _V3.zero
							c1.CFrame = cf
							return _T
						end
						function cM.teleportToPreset(c1)
							local c2 = c1 or bI.SelectedLocation
							if c2 == "Weakest Dummy" then
								local c3 = type(bL.findWeakestDummy) == "function" and bL.findWeakestDummy() or nil
								local c4 = c3 and cr(c3)
								if c4 then
									return cM.teleportToCFrame(c4.CFrame * _cf(0, 0, 4))
								end
								ck("Teleports", "Weakest Dummy not found", 2, "Error")
								return _F
							end
							local cf = b7[c2]
							if cf then
								return cM.teleportToCFrame(cf)
							end
							ck("Teleports", "Preset not found: " .. _ts(c2), 2, "Error")
							return _F
						end
						function cM.teleportToPlayer(c1, c2)
							local c3 = cG(c1 or M5.SelectedPlayerTP)
							if not c3 then
								ck("Teleports", "Pick a valid player first", 2, "Error")
								return _F
							end
							local c4 = c3.Character and cr(c3.Character)
							if not c4 then
								ck("Teleports", "Player character not found.", 2, "Error")
								return _F
							end
							local c5 = c2 and _cf(0, 0, _tn(M5.TPBehindOffset) or 4) or _cf(0, 3, 0)
							return cM.teleportToCFrame(c4.CFrame * c5)
						end
						function cM.saveSpot()
							local c1 = cr()
							if not c1 then
								ck("SaveSpot", "You don't have a character right now", 2, "Error")
								return _F
							end
							M5.SavedSpotCFrame = c1.CFrame
							ck("SaveSpot", "Saved your current position", 2, "Success")
							return _T
						end
						function cM.returnToSavedSpot()
							if not M5.SavedSpotCFrame then
								ck("SaveSpot", "Save a spot first", 2, "Error")
								return _F
							end
							if cM.teleportToCFrame(M5.SavedSpotCFrame) then
								ck("SaveSpot", "Back where you were", 2, "Success")
								return _T
							end
							return _F
						end
						function cM.stepVoidBoundaryGuard()
							local c1 = cr()
							local c2 = cq()
							if not c1 or not c2 or c2.Health <= 0 then
								return
							end
							local c3 = _tn(M5.VoidFloorY) or -120
							local y = c1.Position.Y
							if y > c3 + 25 then
								local c4 = c2:GetState()
								if
									c4 ~= Enum.HumanoidStateType.Freefall
									and c4 ~= Enum.HumanoidStateType.FallingDown
								then
									M5.LastSafeCFrame = c1.CFrame
								end
							end
							if M5.VoidBoundaryGuard and y < c3 then
								local c4 = M5.LastSafeCFrame or b7["Middle of Map"] or _cf(148, 441, 26)
								cM.teleportToCFrame(c4 + _vn(0, 4, 0))
								ck("Void Guard", "Recovered from map void boundary", 2, "Info")
							end
						end
						if bR then
							cC(bR.JumpRequest:Connect(function()
								if S.Unloaded or not M5.InfiniteJump then
									return
								end
								local c1 = cp()
								local c2 = cq(c1)
								local c3 = cr(c1)
								if c2 and c3 and c2.Health > 0 then
									c2:ChangeState(Enum.HumanoidStateType.Jumping)
									local v = c3.AssemblyLinearVelocity
									c3.AssemblyLinearVelocity = _vn(v.X, _tn(bI.JumpValue) or 55, v.Z)
								end
							end))
						end
						function cM.cleanupAll()
							cM.cleanupFlight()
							cM.restoreSelfCollisions()
							cM.syncOnlyTorsoCollisions(_F)
							cM.setInvisible(_F)
							if cV then
								local r = cr()
								if r then
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
								end
								cV = nil
							end
							local c1 = cq()
							if c1 then
								c1.AutoRotate = _T
								c1.PlatformStand = _F
								c1.WalkSpeed = 16
								c1.JumpPower = 50
							end
						end
					end
					local cO = {}
					cN.World = cO
					do
						local cP = nil
						local cQ = {}
						local cR = {}
						local cS = {}
						local cT = nil
						local cU = nil
						local cV = nil
						local cW = { CharAdded = nil, DescAdded = nil }
						local cX = nil
						local cY = 0
						local cZ = 0
						local function c0()
							if cP or not bQ then
								return
							end
							cP = {
								ClockTime = bQ.ClockTime,
								Brightness = bQ.Brightness,
								Ambient = bQ.Ambient,
								OutdoorAmbient = bQ.OutdoorAmbient,
								ColorShift_Top = bQ.ColorShift_Top,
								ColorShift_Bottom = bQ.ColorShift_Bottom,
								GlobalShadows = bQ.GlobalShadows,
								FogStart = bQ.FogStart,
								FogEnd = bQ.FogEnd,
								FogColor = bQ.FogColor,
								ExposureCompensation = bQ.ExposureCompensation,
							}
							if type(gethiddenproperty) == "function" then
								local ok, c1 = _pc(gethiddenproperty, bQ, "Technology")
								if ok then
									cP.Technology = c1
								end
							end
							bI.OrigLighting = bI.OrigLighting or cP
						end
						function cO.applySkyboxTheme(c1)
							if not bQ then
								return
							end
							c0()
							ct(cT)
							cT = nil
							ct(cU)
							cU = nil
							if c1 == "Default" or not c1 then
								if cP then
									bQ.ClockTime = cP.ClockTime
									bQ.Brightness = cP.Brightness
									bQ.Ambient = cP.Ambient
									bQ.OutdoorAmbient = cP.OutdoorAmbient
									bQ.ColorShift_Top = cP.ColorShift_Top
									bQ.ColorShift_Bottom = cP.ColorShift_Bottom
									bQ.GlobalShadows = cP.GlobalShadows
									bQ.FogStart = cP.FogStart
									bQ.FogEnd = cP.FogEnd
									bQ.FogColor = cP.FogColor
									bQ.ExposureCompensation = cP.ExposureCompensation
									if cP.Technology and type(sethiddenproperty) == "function" then
										_pc(sethiddenproperty, bQ, "Technology", cP.Technology)
									end
								end
								return
							end
							local c2 = b9[c1]
							if not c2 then
								return
							end
							if c2.ExternalUrl then
								if type(loadstring) == "function" and type(game.HttpGet) == "function" then
									local ok, c3 = _pc(game.HttpGet, game, c2.ExternalUrl)
									if ok and type(c3) == "string" and #c3 > 0 then
										local fn = loadstring(c3)
										if type(fn) == "function" then
											cg("ExternalShader:" .. _ts(c1), fn)
										end
									end
								end
								return
							end
							bQ.ClockTime = c2.Time
							bQ.Brightness = c2.Brightness
							bQ.Ambient = c2.Ambient
							bQ.OutdoorAmbient = c2.OutdoorAmbient
							bQ.ColorShift_Top = c2.ColorShift_Top
							if type(sethiddenproperty) == "function" then
								_pc(sethiddenproperty, bQ, "Technology", "Future")
							end
							if c2.Sky then
								local c3 = _iw("Sky")
								c3.Name = "_KH_Mod05ShaderSky"
								c3.SkyboxBk = c2.Sky.SkyboxBk
								c3.SkyboxDn = c2.Sky.SkyboxDn
								c3.SkyboxFt = c2.Sky.SkyboxFt
								c3.SkyboxLf = c2.Sky.SkyboxLf
								c3.SkyboxRt = c2.Sky.SkyboxRt
								c3.SkyboxUp = c2.Sky.SkyboxUp
								c3.Parent = bQ
								cT = cD(c3)
							end
							local cc = _iw("ColorCorrectionEffect")
							cc.Name = "_KH_Mod05ShaderCC"
							cc.Saturation = 0.15
							cc.Contrast = 0.08
							cc.Parent = bQ
							cU = cD(cc)
						end
						function cO.syncColorCorrection()
							if not bQ then
								return
							end
							if not M5.ColorCorrectionEnabled then
								ct(cV)
								cV = nil
								return
							end
							if not cV or not cV.Parent then
								ct(cV)
								cV = _iw("ColorCorrectionEffect")
								cV.Name = "_KH_Mod05CustomCC"
								cV.Parent = bQ
								cD(cV)
							end
							cV.Enabled = _T
							cV.Saturation = _tn(M5.CCSaturation) or 0.15
							cV.Contrast = _tn(M5.CCContrast) or 0.08
							cV.Brightness = _tn(M5.CCBrightness) or 0
							cV.TintColor = M5.CCTintColor or _cr(255, 255, 255)
						end
						function cO.syncLightingOverrides()
							if not bQ then
								return
							end
							c0()
							if M5.FullBright then
								bQ.Brightness = 3.2
								bQ.Ambient = _cr(235, 235, 235)
								bQ.OutdoorAmbient = _cr(220, 220, 220)
								bQ.GlobalShadows = _F
								bQ.FogEnd = 100000
							elseif M5.UseCustomLightingTime then
								bQ.Brightness = _tn(M5.LightingBrightness) or 2
								bQ.ClockTime = _tn(M5.LightingClockTime) or 14
							end
						end
						local function c1(c2, c3)
							if not c2 or not c3 then
								return
							end
							if c2:IsA("BillboardGui") or c2:IsA("Frame") or c2:IsA("TextLabel") then
								return
							end
							if c2:IsA("ParticleEmitter") or c2:IsA("Trail") or c2:IsA("Beam") then
								_pc(function()
									c2.Color = ColorSequence.new(c3)
								end)
							elseif c2:IsA("PointLight") or c2:IsA("SpotLight") or c2:IsA("SurfaceLight") then
								_pc(function()
									c2.Color = c3
								end)
							end
						end
						local function c2(c3, c4)
							if not c3 or not c4 then
								return
							end
							if cW.DescAdded then
								_pc(cW.DescAdded.Disconnect, cW.DescAdded)
								cW.DescAdded = nil
							end
							for _, c5 in _ip(c3:GetDescendants()) do
								c1(c5, c4)
							end
							cW.DescAdded = c3.DescendantAdded:Connect(function(c5)
								if not S.Unloaded and bI.vfxColorEnabled then
									local c6 = cJ(bI.vfxColorChanger)
									if c6 then
										c1(c5, c6)
									end
								end
							end)
							cC(cW.DescAdded)
						end
						function cO.syncVfxColorChanger(c3)
							if c3 ~= nil then
								bI.vfxColorEnabled = c3 and _T or _F
							end
							if cW.CharAdded then
								_pc(cW.CharAdded.Disconnect, cW.CharAdded)
								cW.CharAdded = nil
							end
							if cW.DescAdded then
								_pc(cW.DescAdded.Disconnect, cW.DescAdded)
								cW.DescAdded = nil
							end
							if not bI.vfxColorEnabled then
								return
							end
							local c4 = cJ(bI.vfxColorChanger)
							if not c4 then
								return
							end
							if b5 then
								if b5.Character then
									c2(b5.Character, c4)
								end
								cW.CharAdded = b5.CharacterAdded:Connect(function(ch)
									if bI.vfxColorEnabled and not S.Unloaded then
										_tkw(0.15)
										local c = cJ(bI.vfxColorChanger)
										if c then
											c2(ch, c)
										end
									end
								end)
								cC(cW.CharAdded)
							end
						end
						function cO.syncThrownParticleFilter(c3)
							bI.AntiThrownParticles = c3 and _T or _F
							if cX then
								_pc(cX.Disconnect, cX)
								cX = nil
							end
							local ws = cn()
							if not ws then
								return
							end
							local c4 = ws:FindFirstChild("Thrown")
							if not bI.AntiThrownParticles then
								for c5, c6 in _pr(cQ) do
									if c5 and c5.Parent then
										_pc(function()
											c5.Enabled = c6
										end)
									end
								end
								table.clear(cQ)
								return
							end
							if type(bL.ensureThrownParticleHook) == "function" then
								bL.ensureThrownParticleHook()
							end
							if c4 then
								for _, c5 in _ip(c4:GetDescendants()) do
									if c5:IsA("ParticleEmitter") or c5:IsA("Trail") or c5:IsA("Beam") then
										if cQ[c5] == nil then
											cQ[c5] = c5.Enabled
										end
										c5.Enabled = _F
									end
								end
								cX = c4.DescendantAdded:Connect(function(c5)
									if
										bI.AntiThrownParticles
										and (c5:IsA("ParticleEmitter") or c5:IsA("Trail") or c5:IsA("Beam"))
									then
										if cQ[c5] == nil then
											cQ[c5] = c5.Enabled
										end
										c5.Enabled = _F
									end
								end)
								cC(cX)
							end
						end
						function cO.syncSceneryParticleFilter(c3)
							M5.SceneryParticleFilter = c3 and _T or _F
							local ws = cn()
							if not ws then
								return
							end
							if M5.SceneryParticleFilter then
								for _, c4 in _ip(ws:GetDescendants()) do
									if
										c4:IsA("ParticleEmitter")
										or c4:IsA("Trail")
										or c4:IsA("Fire")
										or c4:IsA("Smoke")
										or c4:IsA("Sparkles")
									then
										if cQ[c4] == nil then
											cQ[c4] = c4.Enabled
										end
										c4.Enabled = _F
									end
								end
							else
								for c4, c5 in _pr(cQ) do
									if c4 and c4.Parent then
										_pc(function()
											c4.Enabled = c5
										end)
									end
								end
								table.clear(cQ)
							end
						end
						function cO.syncMapGeometryCleaner()
							local ws = cn()
							if not ws then
								return
							end
							local c3 = ws:FindFirstChild("Map") or ws
							local c4 = M5.MapGeometryCleaner
							local c5 = M5.ClearDecals
							local c6 = M5.RemoveFoliage
							if not c4 and not c5 and not c6 then
								for c7, c8 in _pr(cR) do
									if c7 and c7.Parent then
										_pc(function()
											c7.Material = c8.Material
											c7.CastShadow = c8.CastShadow
											c7.Transparency = c8.Transparency
											c7.CanCollide = c8.CanCollide
										end)
									end
								end
								table.clear(cR)
								for c7, c8 in _pr(cS) do
									if c7 and c7.Parent then
										_pc(function()
											c7.Transparency = c8
										end)
									end
								end
								table.clear(cS)
								return
							end
							for _, c7 in _ip(c3:GetDescendants()) do
								if c7:IsA("BasePart") then
									local c8 = c7.Name:lower()
									local c9 = c8:find("leaf")
										or c8:find("leaves")
										or c8:find("tree")
										or c8:find("bush")
										or c8:find("grass")
										or c8:find("foliage")
									if c4 or (c6 and c9) then
										if not cR[c7] then
											cR[c7] = {
												Material = c7.Material,
												CastShadow = c7.CastShadow,
												Transparency = c7.Transparency,
												CanCollide = c7.CanCollide,
											}
										end
										if c4 then
											c7.Material = Enum.Material.SmoothPlastic
											c7.CastShadow = _F
										end
										if c6 and c9 then
											c7.Transparency = 1
											c7.CanCollide = _F
										end
									end
								elseif c5 and (c7:IsA("Decal") or c7:IsA("Texture")) then
									if cS[c7] == nil then
										cS[c7] = c7.Transparency
									end
									c7.Transparency = 1
								end
							end
						end
						function cO.applyFpsPreset(c3)
							M5.FrameRatePreset = c3 or "Default"
							local c4 = {
								["30 FPS"] = 30,
								["60 FPS"] = 60,
								["120 FPS"] = 120,
								["144 FPS"] = 144,
								["240 FPS"] = 240,
								["Unlimited"] = 9999,
							}
							local c5 = c4[M5.FrameRatePreset]
							if c5 and type(setfpscap) == "function" then
								local ok = _pc(setfpscap, c5)
								if ok then
									ck("FPS Preset", "Frame rate cap set to " .. _ts(M5.FrameRatePreset), 2, "Success")
								end
							elseif M5.FrameRatePreset ~= "Default" then
								ck("FPS Preset", "Executor has no setfpscap support", 2, "Info")
							end
						end
						function cO.stepCameraAndStretch()
							local c3 = co()
							if not c3 then
								return
							end
							if bI.FOVChanger then
								if not bI.OrigFOV then
									bI.OrigFOV = c3.FieldOfView
								end
								c3.FieldOfView = _tn(bI.FOVValue) or 70
							end
							if bI.StretchScreen and (_tn(bI.stretchScreenValue) or 100) ~= 100 then
								local c4 = (_tn(bI.stretchScreenValue) or 100) / 100
								c3.CFrame = c3.CFrame * _cf(0, 0, 0, 1, 0, 0, 0, c4, 0, 0, 0, 1)
							end
						end
						function cO.stepFpsMonitor(dt)
							cZ += 1
							cY += (_tn(dt) or 0)
							if cY >= 0.5 then
								M5.EstimatedFPS = _mx(1, _mf(cZ / cY + 0.5))
								cZ = 0
								cY = 0
							end
						end
						function cO.cleanupAll()
							cO.applySkyboxTheme("Default")
							M5.ColorCorrectionEnabled = _F
							M5.FullBright = _F
							M5.UseCustomLightingTime = _F
							cO.syncColorCorrection()
							cO.syncVfxColorChanger(_F)
							cO.syncThrownParticleFilter(_F)
							cO.syncSceneryParticleFilter(_F)
							M5.MapGeometryCleaner = _F
							M5.ClearDecals = _F
							M5.RemoveFoliage = _F
							cO.syncMapGeometryCleaner()
							local c3 = co()
							if c3 and bI.OrigFOV then
								c3.FieldOfView = bI.OrigFOV
							end
							if type(setfpscap) == "function" and M5.FrameRatePreset ~= "Default" then
								_pc(setfpscap, 60)
							end
						end
					end
					local cP = {
						Cache = {},
						Connections = {},
						Holder = nil,
						ShowLocalPlayer = _F,
						DefaultFont = nil,
						EspFont = Font.fromEnum(Enum.Font.RobotoMono),
						Whitelist = {},
						FontCache = {},
						StaticSignal = {
							Connect = function()
								return {
									Disconnect = function()
										return _T
									end,
								}
							end,
						},
					}
					cN.ESP = cP
					do
						local cQ = {
							["Health Bar"] = { Top = _cr(115, 255, 130), Mid = _cr(255, 220, 80), Bot = _cr(
								255,
								70,
								70
							) },
							["Armor Bar"] = { Top = _cr(90, 200, 255), Mid = _cr(60, 145, 255), Bot = _cr(45, 95, 220) },
						}
						local cR = {
							Name = { Color = _cr(245, 245, 250) },
							Distance = { Color = _cr(190, 200, 215) },
							Weapon = { Color = _cr(150, 225, 255) },
						}
						local cS = {
							Walking = { Text = "WALK", Color = _cr(160, 240, 180) },
							Jumping = { Text = "JUMP", Color = _cr(255, 225, 120) },
							Swimming = { Text = "SWIM", Color = _cr(110, 205, 255) },
						}
						local cT = {
							["JetBrains Mono"] = "rbxasset://fonts/families/RobotoMono.json",
							["Roboto"] = "rbxasset://fonts/families/Roboto.json",
							["Ubuntu Mono"] = "rbxasset://fonts/families/Ubuntu.json",
							["Space Mono"] = "rbxasset://fonts/families/Inconsolata.json",
							["Gotham"] = "rbxasset://fonts/families/GothamSSm.json",
							["Builder Sans"] = "rbxasset://fonts/families/BuilderSans.json",
						}
						local function cU()
							if
								type(isfile) == "function"
								and type(writefile) == "function"
								and type(getcustomasset) == "function"
								and bU
							then
								local cV, cW = _pc(isfile, "KatalystHub/assets/JetBrainsMono-Medium.ttf")
								if cV and cW then
									local cX, cY = _pc(function()
										return bU:JSONEncode({
											name = "JetBrains Mono",
											faces = {
												{
													name = "Medium",
													weight = 500,
													style = "normal",
													assetId = getcustomasset(
														"KatalystHub/assets/JetBrainsMono-Medium.ttf"
													),
												},
											},
										})
									end)
									if cX and cY then
										_pc(writefile, "KatalystHub/assets/JetBrainsMono.font", cY)
										local cZ, c0 = _pc(function()
											return Font.new(
												getcustomasset("KatalystHub/assets/JetBrainsMono.font"),
												Enum.FontWeight.Medium,
												Enum.FontStyle.Normal
											)
										end)
										if cZ and c0 then
											return c0
										end
									end
								end
							end
							return Font.fromEnum(Enum.Font.RobotoMono)
						end
						cP.DefaultFont = cU()
						cP.EspFont = cP.DefaultFont
						function cP:SetFont(cV)
							if not cV then
								return
							end
							self.EspFont = cV
							if self.Holder then
								for _, cW in _ip(self.Holder:GetDescendants()) do
									if cW:IsA("TextLabel") then
										_pc(function()
											cW.FontFace = cV
										end)
									end
								end
							end
						end
						function cP:SetFontByName(cV)
							local cW = _ts(cV or "JetBrains Mono")
							bI.ESPFont = cW
							if cW == "JetBrains Mono" then
								self:SetFont(self.DefaultFont or cU())
								return
							end
							if self.FontCache[cW] then
								self:SetFont(self.FontCache[cW])
								return
							end
							if bF and type(bF.FontFace) == "function" then
								local ok, cX = _pc(bF.FontFace, bF, cW, Enum.FontWeight.Medium)
								if ok and cX then
									self.FontCache[cW] = cX
									self:SetFont(cX)
									return
								end
							end
							local cX = cT[cW] or cT["Roboto"]
							local ok, f = _pc(Font.new, cX, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
							if ok and f then
								self.FontCache[cW] = f
								self:SetFont(f)
							end
						end
						function cP:CreateObjects(cV, cW)
							local cX = _iw(cV)
							for k, v in _pr(cW or {}) do
								if k ~= "Parent" then
									cX[k] = v
								end
							end
							if cW and cW.Parent then
								cX.Parent = cW.Parent
							end
							return cX
						end
						function cP:EnsureHolder()
							if self.Holder and self.Holder.Parent then
								return self.Holder
							end
							local cV = cu()
							if not cV then
								return nil
							end
							local cW = cV:FindFirstChild("_KH_EspLib")
							if cW then
								ct(cW)
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_EspLib"
							sg.IgnoreGuiInset = _T
							sg.ResetOnSpawn = _F
							sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
							sg.Parent = cV
							self.Holder = cD(sg)
							return sg
						end
						function cP:InitEsp(cV)
							local cW = self:EnsureHolder()
							if not cW then
								return
							end
							local cX = cV.Objects
							cX.TargetHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cW,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
									BorderColor3 = _cr(0, 0, 0),
									BackgroundColor3 = _cr(255, 255, 255),
								}
							)
							cX.TopHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.BottomHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.LeftHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(1, 0),
									Position = _un(0, -5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							cX.RightHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.TargetHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							cX.TopTextHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.BottomTextHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BottomHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.LeftTextHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.RightTextHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.RightHolder,
									LayoutOrder = 2,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							cX.LeftBarHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.LeftHolder,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							cX.BottomBarHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BottomHolder,
									LayoutOrder = 0,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.LeftTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.RightTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 0),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.LeftBarHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Right,
									Padding = UDim.new(0, 5),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.BottomBarHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 5),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.TopHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{ Parent = cX.BottomHolder, Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.LeftHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIListLayout",
								{
									Parent = cX.RightHolder,
									FillDirection = Enum.FillDirection.Horizontal,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							self:CreateObjects(
								"UIPadding",
								{ Parent = cX.BottomTextHolder, PaddingTop = UDim.new(0, -1) }
							)
							self:CreateObjects(
								"UIPadding",
								{ Parent = cX.LeftTextHolder, PaddingTop = UDim.new(0, -3) }
							)
							self:CreateObjects(
								"UIPadding",
								{ Parent = cX.RightTextHolder, PaddingTop = UDim.new(0, -3) }
							)
							self:CreateObjects(
								"UIPadding",
								{ Parent = cX.BottomBarHolder, PaddingTop = UDim.new(0, 2) }
							)
							self:CreateObjects("UIPadding", { Parent = cX.LeftHolder, PaddingRight = UDim.new(0, 1) })
							cX.BoxGlow = self:CreateObjects(
								"ImageLabel",
								{
									Parent = cX.TargetHolder,
									Image = ce,
									ScaleType = Enum.ScaleType.Slice,
									SliceCenter = Rect.new(_v2(21, 21), _v2(79, 79)),
									AutomaticSize = Enum.AutomaticSize.XY,
									ImageTransparency = 0.65,
									ResampleMode = Enum.ResamplerMode.Pixelated,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -21, 0, -21),
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							local cY = cV.CustomGradTop or bI.PlayerESPColor or _cr(0, 210, 255)
							cX.BoxGlowGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.BoxGlow,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, cY),
										ColorSequenceKeypoint.new(1, cY),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, 0),
										NumberSequenceKeypoint.new(1, 0),
									}),
								}
							)
							self:CreateObjects(
								"UIPadding",
								{
									Parent = cX.BoxGlow,
									PaddingTop = UDim.new(0, 21),
									PaddingBottom = UDim.new(0, 20),
									PaddingLeft = UDim.new(0, 21),
									PaddingRight = UDim.new(0, 20),
								}
							)
							cX.BoxOutlineHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BoxGlow,
									Visible = _F,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 1, 0),
									BorderSizePixel = 0,
								}
							)
							cX.BoxOutline = self:CreateObjects(
								"UIStroke",
								{
									Parent = cX.BoxOutlineHolder,
									Thickness = 3,
									Color = _cr(0, 0, 0),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							cX.BoxOutlineGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.BoxOutline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, _cr(0, 0, 0)),
										ColorSequenceKeypoint.new(1, _cr(0, 0, 0)),
									}),
								}
							)
							cX.BoxInlineHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BoxGlow,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _un(0, -1, 0, -1),
									Size = _un(1, 2, 1, 2),
									BorderSizePixel = 0,
								}
							)
							cX.BoxInline = self:CreateObjects(
								"UIStroke",
								{
									Parent = cX.BoxInlineHolder,
									Thickness = 1,
									Color = _cr(255, 255, 255),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							cX.BoxInlineGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.BoxInline,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, cY),
										ColorSequenceKeypoint.new(1, cY),
									}),
								}
							)
							cX.BoxFill = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BoxGlow,
									Visible = _F,
									BackgroundTransparency = 0,
									Size = _un(1, 0, 1, 0),
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(255, 255, 255),
								}
							)
							cX.BoxFillGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.BoxFill,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, cY),
										ColorSequenceKeypoint.new(1, cY),
									}),
									Transparency = NumberSequence.new({
										NumberSequenceKeypoint.new(0, 0.85),
										NumberSequenceKeypoint.new(1, 0.72),
									}),
								}
							)
							cX.CornerHolder = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BoxGlow,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _un(0, -1, 0, -1),
									Size = _un(1, 2, 1, 2),
									BorderSizePixel = 0,
								}
							)
							for i = 1, 8 do
								local cZ = self:CreateObjects(
									"Frame",
									{
										Parent = cX.CornerHolder,
										Visible = _T,
										BackgroundTransparency = 0,
										Position = _uo(0, 0),
										Size = _uo(0, 0),
										BorderSizePixel = 0,
										BackgroundColor3 = cY,
									}
								)
								self:CreateObjects(
									"UIStroke",
									{ Parent = cZ, Thickness = 1, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
								)
								cX["Line_" .. i] = cZ
							end
							cX.HealthBarOutline = self:CreateObjects(
								"Frame",
								{
									Parent = cX.LeftBarHolder,
									ZIndex = 5,
									LayoutOrder = 0,
									Visible = _F,
									BackgroundTransparency = 0,
									Size = _un(0, 4, 1, 0),
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(0, 0, 0),
									ClipsDescendants = _F,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{
									Parent = cX.HealthBarOutline,
									Thickness = 1,
									Color = _cr(0, 0, 0),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							cX.HealthBar = self:CreateObjects(
								"Frame",
								{
									Parent = cX.HealthBarOutline,
									ZIndex = 6,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, 0, 1, 0),
									Size = _un(1, 0, 1, 0),
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(255, 255, 255),
									ClipsDescendants = _T,
								}
							)
							cX.HealthBarGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.HealthBar,
									Rotation = 90,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, cQ["Health Bar"].Top),
										ColorSequenceKeypoint.new(0.5, cQ["Health Bar"].Mid),
										ColorSequenceKeypoint.new(1, cQ["Health Bar"].Bot),
									}),
								}
							)
							cX.HealthBarText = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.HealthBarOutline,
									FontFace = self.EspFont,
									TextSize = 11,
									ZIndex = 10,
									TextColor3 = _cr(255, 255, 255),
									Text = "",
									TextXAlignment = Enum.TextXAlignment.Center,
									TextYAlignment = Enum.TextYAlignment.Center,
									AnchorPoint = _v2(0.5, 0.5),
									Position = _un(0.5, 0, 1, 0),
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.HealthBarText, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.ArmorBarOutline = self:CreateObjects(
								"Frame",
								{
									Parent = cX.BottomBarHolder,
									ZIndex = 5,
									LayoutOrder = 0,
									Visible = _F,
									BackgroundTransparency = 0,
									Size = _un(1, 0, 0, 4),
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(0, 0, 0),
									ClipsDescendants = _T,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{
									Parent = cX.ArmorBarOutline,
									Thickness = 1,
									Color = _cr(0, 0, 0),
									LineJoinMode = Enum.LineJoinMode.Miter,
								}
							)
							cX.ArmorBar = self:CreateObjects(
								"Frame",
								{
									Parent = cX.ArmorBarOutline,
									ZIndex = 6,
									AnchorPoint = _v2(0, 0),
									Size = _un(1, 0, 1, 0),
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(255, 255, 255),
								}
							)
							cX.ArmorBarGradient = self:CreateObjects(
								"UIGradient",
								{
									Parent = cX.ArmorBar,
									Rotation = 0,
									Color = ColorSequence.new({
										ColorSequenceKeypoint.new(0, cQ["Armor Bar"].Top),
										ColorSequenceKeypoint.new(0.5, cQ["Armor Bar"].Mid),
										ColorSequenceKeypoint.new(1, cQ["Armor Bar"].Bot),
									}),
								}
							)
							cX.ArmorBarText = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.ArmorBar,
									FontFace = self.EspFont,
									TextSize = 11,
									ZIndex = 10,
									TextColor3 = _cr(255, 255, 255),
									Text = "",
									TextXAlignment = Enum.TextXAlignment.Center,
									AnchorPoint = _v2(0.5, 0.5),
									Position = _un(0.5, 0, 0.5, 0),
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.ArmorBarText, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.TargetName = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.TopTextHolder,
									FontFace = self.EspFont,
									TextSize = 13,
									LayoutOrder = 2,
									TextColor3 = cR.Name.Color,
									Text = "",
									TextXAlignment = Enum.TextXAlignment.Center,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.TargetName, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.Distance = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.BottomTextHolder,
									FontFace = self.EspFont,
									TextSize = 12,
									LayoutOrder = 2,
									TextColor3 = cR.Distance.Color,
									Text = "",
									TextXAlignment = Enum.TextXAlignment.Center,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.Distance, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.WalkFlag = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.RightTextHolder,
									FontFace = self.EspFont,
									TextSize = 11,
									LayoutOrder = 1,
									TextColor3 = cS.Walking.Color,
									Text = cS.Walking.Text,
									TextXAlignment = Enum.TextXAlignment.Left,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.WalkFlag, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.JumpFlag = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.RightTextHolder,
									FontFace = self.EspFont,
									TextSize = 11,
									LayoutOrder = 2,
									TextColor3 = cS.Jumping.Color,
									Text = cS.Jumping.Text,
									TextXAlignment = Enum.TextXAlignment.Left,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.JumpFlag, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.SwimmingFlag = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.RightTextHolder,
									FontFace = self.EspFont,
									TextSize = 11,
									LayoutOrder = 4,
									TextColor3 = cS.Swimming.Color,
									Text = cS.Swimming.Text,
									TextXAlignment = Enum.TextXAlignment.Left,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.SwimmingFlag, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							cX.Weapon = self:CreateObjects(
								"TextLabel",
								{
									Parent = cX.BottomTextHolder,
									FontFace = self.EspFont,
									TextSize = 11,
									LayoutOrder = 3,
									TextColor3 = cR.Weapon.Color,
									Text = "none",
									TextXAlignment = Enum.TextXAlignment.Center,
									BorderSizePixel = 0,
									Visible = _F,
									BackgroundTransparency = 1,
									ZIndex = 5,
									AutomaticSize = Enum.AutomaticSize.XY,
								}
							)
							self:CreateObjects(
								"UIStroke",
								{ Parent = cX.Weapon, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
							)
							for cZ, c0 in _ip({ "Blood", "Chakra" }) do
								local c1 = self:CreateObjects(
									"Frame",
									{
										Parent = cX.BottomBarHolder,
										ZIndex = 5,
										LayoutOrder = cZ,
										Visible = _F,
										BackgroundTransparency = 0,
										Size = _un(1, 0, 0, 4),
										BorderSizePixel = 0,
										BackgroundColor3 = _cr(0, 0, 0),
										ClipsDescendants = _T,
									}
								)
								self:CreateObjects(
									"UIStroke",
									{ Parent = c1, Thickness = 1, LineJoinMode = Enum.LineJoinMode.Miter }
								)
								cX[c0 .. "BarOutline"] = c1
								cX[c0 .. "Bar"] = self:CreateObjects(
									"Frame",
									{
										Parent = c1,
										ZIndex = 6,
										Size = _un(1, 0, 1, 0),
										BorderSizePixel = 0,
										BackgroundColor3 = _cr(255, 255, 255),
									}
								)
							end
							for i = 1, 8 do
								local cZ = self:CreateObjects(
									"TextLabel",
									{
										Parent = cX.BottomTextHolder,
										FontFace = self.EspFont,
										TextSize = 11,
										LayoutOrder = 10 + i,
										TextColor3 = _cr(255, 255, 255),
										Text = "",
										TextXAlignment = Enum.TextXAlignment.Center,
										BorderSizePixel = 0,
										Visible = _F,
										BackgroundTransparency = 1,
										ZIndex = 5,
										AutomaticSize = Enum.AutomaticSize.XY,
									}
								)
								self:CreateObjects(
									"UIStroke",
									{ Parent = cZ, Color = _cr(0, 0, 0), LineJoinMode = Enum.LineJoinMode.Miter }
								)
								cX["Extra" .. i] = cZ
							end
							cX.Highlight = self:CreateObjects(
								"Highlight",
								{
									Parent = cW,
									FillColor = cY,
									OutlineColor = _cr(0, 0, 0),
									FillTransparency = 0.65,
									OutlineTransparency = 0,
									DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
									Enabled = _F,
								}
							)
						end
						function cP:BindHealth(cV, cW)
							if cV.Conns.HealthChanged then
								_pc(cV.Conns.HealthChanged.Disconnect, cV.Conns.HealthChanged)
								cV.Conns.HealthChanged = nil
							end
							if not cW then
								cV.Health = 0
								cV.MaxHealth = 100
								cV.Alive = _F
								return
							end
							cV.Health = cW.Health
							cV.MaxHealth = _mx(1, cW.MaxHealth)
							cV.Alive = cW.Health > 0
							cV.Conns.HealthChanged = cW.HealthChanged:Connect(function(hp)
								cV.Health = hp
								cV.MaxHealth = _mx(1, cW.MaxHealth)
								cV.Alive = hp > 0
							end)
						end
						function cP:BindTool(cV, cW)
							if cV.Conns.ToolAdded then
								_pc(cV.Conns.ToolAdded.Disconnect, cV.Conns.ToolAdded)
								cV.Conns.ToolAdded = nil
							end
							if cV.Conns.ToolRemoved then
								_pc(cV.Conns.ToolRemoved.Disconnect, cV.Conns.ToolRemoved)
								cV.Conns.ToolRemoved = nil
							end
							cV.CurrentTool = nil
							if not cW then
								return
							end
							if cV.Children then
								for _, ch in _ip(cV.Children) do
									if ch:IsA("Tool") then
										cV.CurrentTool = ch.Name
										break
									end
								end
							end
							cV.Conns.ToolAdded = cW.ChildAdded:Connect(function(ch)
								if ch:IsA("Tool") then
									cV.CurrentTool = ch.Name
								end
							end)
							cV.Conns.ToolRemoved = cW.ChildRemoved:Connect(function(ch)
								if ch:IsA("Tool") and cV.CurrentTool == ch.Name then
									cV.CurrentTool = nil
								end
							end)
						end
						function cP:BindChildren(cV, cW)
							if cV.Conns.ChildAdded then
								_pc(cV.Conns.ChildAdded.Disconnect, cV.Conns.ChildAdded)
								cV.Conns.ChildAdded = nil
							end
							if cV.Conns.ChildRemoved then
								_pc(cV.Conns.ChildRemoved.Disconnect, cV.Conns.ChildRemoved)
								cV.Conns.ChildRemoved = nil
							end
							if not cW then
								cV.Children = nil
								self:BindTool(cV, nil)
								return
							end
							local cX = cW:GetChildren()
							cV.Children = cX
							cV.Conns.ChildAdded = cW.ChildAdded:Connect(function(ch)
								_tin(cX, ch)
							end)
							cV.Conns.ChildRemoved = cW.ChildRemoved:Connect(function(ch)
								for i = #cX, 1, -1 do
									if cX[i] == ch then
										_trm(cX, i)
										return
									end
								end
							end)
							self:BindTool(cV, cW)
						end
						function cP:BindFlags(cV, cW)
							if cV.Conns.StateChanged then
								_pc(cV.Conns.StateChanged.Disconnect, cV.Conns.StateChanged)
								cV.Conns.StateChanged = nil
							end
							cV.WalkActive = _F
							cV.JumpActive = _F
							cV.FallingActive = _F
							cV.SwimmingActive = _F
							if not cW then
								return
							end
							local function cX(st)
								cV.JumpActive = st == Enum.HumanoidStateType.Jumping
								cV.FallingActive = st == Enum.HumanoidStateType.Freefall
								cV.SwimmingActive = st == Enum.HumanoidStateType.Swimming
								cV.WalkActive = (
									not cV.JumpActive
									and not cV.FallingActive
									and not cV.SwimmingActive
									and cW.MoveDirection.Magnitude > 0.05
								)
							end
							cX(cW:GetState())
							cV.Conns.StateChanged = cW.StateChanged:Connect(function(_, cY)
								cX(cY)
							end)
						end
						function cP:AddTarget(cV)
							if not cV then
								return nil
							end
							if cV == b5 and not self.ShowLocalPlayer then
								return nil
							end
							if self.Cache[cV] then
								return self.Cache[cV]
							end
							local cW = (type(getgenv) == "function" and getgenv()._ZH_PlayerESPColor)
								or bI.PlayerESPColor
								or _cr(0, 210, 255)
							local cX = {
								Player = cV,
								Objects = {},
								Conns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Children = nil,
								Health = 0,
								MaxHealth = 100,
								Armor = 100,
								MaxArmor = 100,
								CurrentTool = nil,
								Alive = _F,
								CustomGradTop = cW,
								CustomGradBot = cW,
								DisplayName = cV.DisplayName or cV.Name,
								Cfg = nil,
							}
							self:InitEsp(cX)
							self.Cache[cV] = cX
							local function cY(cZ)
								cX.Character = cZ
								cX.RootPart = cZ
										and (cZ:FindFirstChild("HumanoidRootPart") or cZ:WaitForChild(
											"HumanoidRootPart",
											5
										))
									or nil
								cX.Humanoid = cZ
										and (cZ:FindFirstChildOfClass("Humanoid") or cZ:WaitForChild("Humanoid", 5))
									or nil
								self:BindHealth(cX, cX.Humanoid)
								self:BindChildren(cX, cZ)
								self:BindFlags(cX, cX.Humanoid)
							end
							cX.OnCharacter = cY
							if cV.CharacterAdded and type(cV.CharacterAdded.Connect) == "function" then
								cX.Conns.CharAdded = cV.CharacterAdded:Connect(cY)
							end
							if cV.Character then
								task.defer(cY, cV.Character)
							end
							return cX
						end
						function cP:AddBox(cV, cW, cX, cY, cZ)
							if not cV or _tf(cV) ~= "Instance" then
								return nil, nil
							end
							local c0 = {
								Character = cV,
								CharacterAdded = self.StaticSignal,
								DisplayName = cW or cV.Name,
								Name = cW or cV.Name,
								Static = cY == _T,
							}
							local c1 = self:AddTarget(c0)
							if c1 then
								c1.DisplayName = cW or cV.Name
								c1.Cfg = cX
								c1.CustomGradTop = cZ or c1.CustomGradTop
								c1.CustomGradBot = cZ or c1.CustomGradBot
								c1.BoxModel = cV
							end
							return c0, c1
						end
						function cP:RemoveTarget(cV)
							local cW = self.Cache[cV]
							if not cW then
								return
							end
							for _, cX in _pr(cW.Conns) do
								if cX and type(cX.Disconnect) == "function" then
									_pc(cX.Disconnect, cX)
								end
							end
							table.clear(cW.Conns)
							if cW.Objects.Highlight then
								ct(cW.Objects.Highlight)
							end
							if cW.Objects.TargetHolder then
								ct(cW.Objects.TargetHolder)
							end
							table.clear(cW.Objects)
							self.Cache[cV] = nil
						end
						function cP:SetPlayerColor(cV)
							if _tf(cV) ~= "Color3" then
								return
							end
							bI.PlayerESPColor = cV
							if type(getgenv) == "function" then
								_pc(function()
									getgenv()._ZH_PlayerESPColor = cV
								end)
							end
							for cW, cX in _pr(self.Cache) do
								if _tf(cW) == "Instance" then
									cX.CustomGradTop = cV
									cX.CustomGradBot = cV
									cX.LastGradTop = nil
									cX.LastGradBot = nil
									cX.LastGlowTop = nil
									cX.LastGlowBot = nil
									cX.LastFillTop = nil
									cX.LastFillBot = nil
								end
							end
						end
						function cP:SetShowLocalPlayer(cV)
							self.ShowLocalPlayer = cV and _T or _F
							bI.ShowLocalESP = self.ShowLocalPlayer
							if not b5 then
								return
							end
							if self.ShowLocalPlayer then
								if bI.ESPEnabled and not self.Cache[b5] then
									self:AddTarget(b5)
								end
							else
								self:RemoveTarget(b5)
							end
						end
						function cP:SetWhitelist(cV)
							bI.ESPWhitelist = _ts(cV or "")
							self.Whitelist = cK(bI.ESPWhitelist)
						end
						function cP:SyncDummyBox(cV)
							M5.ESPDummy = cV and _T or _F
							for cW in _pr(self.Cache) do
								if type(cW) == "table" and cW.Static then
									self:RemoveTarget(cW)
								end
							end
							if M5.ESPDummy then
								local cW = type(bL.findWeakestDummy) == "function" and bL.findWeakestDummy() or nil
								if cW then
									self:AddBox(cW, "Weakest Dummy", { Enabled = _T }, _T, _cr(255, 190, 65))
								end
							end
						end
						local function cV(cW, cX)
							if not cW or not cW.Parent or not cX then
								return nil
							end
							local cY = cr(cW)
							if not cY then
								return nil
							end
							local cZ = cW:FindFirstChild("Head")
							local c0 = cZ and (cZ.Position + _vn(0, 1.1, 0)) or (cY.Position + _vn(0, 2.8, 0))
							local c1 = cY.Position - _vn(0, 3.1, 0)
							local c2, c3 = cX:WorldToViewportPoint(c0)
							local c4, c5 = cX:WorldToViewportPoint(c1)
							if (not c3 and not c5) or c2.Z <= 0 or c4.Z <= 0 then
								return nil
							end
							local h = _mx(14, _ma(c4.Y - c2.Y))
							local w = _mx(10, h * 0.58)
							local x = c2.X - w * 0.5
							local y = _mn(c2.Y, c4.Y)
							return x, y, w, h, (cX.CFrame.Position - cY.Position).Magnitude
						end
						local function cW(cX)
							local cY = cX and cX.Objects
							if not cY then
								return
							end
							if cY.TargetHolder and cY.TargetHolder.Visible then
								cY.TargetHolder.Visible = _F
							end
							if cY.Highlight and cY.Highlight.Enabled then
								cY.Highlight.Enabled = _F
							end
						end
						function cP:RefreshPlayers()
							self.Whitelist = cK(bI.ESPWhitelist)
							if not bI.ESPEnabled then
								for cX in _pr(self.Cache) do
									if _tf(cX) == "Instance" then
										self:RemoveTarget(cX)
									end
								end
								return
							end
							if bO then
								for _, cX in _ip(bO:GetPlayers()) do
									if cX ~= b5 or self.ShowLocalPlayer then
										if not self.Cache[cX] then
											self:AddTarget(cX)
										end
									end
								end
							end
						end
						function cP:StepRender()
							local cX = co()
							if not cX or (not bI.ESPEnabled and not M5.ESPDummy) then
								for _, cY in _pr(self.Cache) do
									cW(cY)
								end
								return
							end
							local cY = nil
							local cZ = math.huge
							local c0 = cr()
							if bI.ESPNearestOnly and c0 and bO then
								for _, c1 in _ip(bO:GetPlayers()) do
									if c1 ~= b5 and c1.Character then
										local pr = cr(c1.Character)
										if pr then
											local d = (c0.Position - pr.Position).Magnitude
											if d < cZ then
												cZ = d
												cY = c1
											end
										end
									end
								end
							end
							local c1 = _tn(M5.ESPMaxDistance) or 1500
							for c2, c3 in _pr(self.Cache) do
								local c4 = _tf(c2) == "Instance" and c2:IsA("Player")
								local c5 = _F
								if c4 then
									c5 = bI.ESPEnabled and c3.Character ~= nil and c3.Character.Parent ~= nil
									if c5 and c2 == b5 and not self.ShowLocalPlayer then
										c5 = _F
									end
									if c5 and self.Whitelist[c2.Name:lower()] then
										c5 = _F
									end
									if c5 and bI.ESPTargetOnly and c2.Name ~= bI.ESPTargetPlayer then
										c5 = _F
									end
									if c5 and bI.ESPNearestOnly and c2 ~= cY then
										c5 = _F
									end
									if c5 and c3.Humanoid and c3.Humanoid.Health <= 0 then
										c5 = _F
									end
								else
									c5 = M5.ESPDummy and c3.Character ~= nil and c3.Character.Parent ~= nil
								end
								if not c5 then
									cW(c3)
								else
									local x, y, w, h, c6 = cV(c3.Character, cX)
									if not x or c6 > c1 then
										cW(c3)
									else
										local c7 = c3.Objects
										local c8 = c3.CustomGradTop or bI.PlayerESPColor or _cr(0, 210, 255)
										local th = c7.TargetHolder
										th.Visible = _T
										th.Position = _uo(_mf(x), _mf(y))
										th.Size = _uo(_mf(w), _mf(h))
										c7.BoxGlow.Visible = M5.ESPBoxes or bI.ESPGlow
										c7.BoxGlow.ImageTransparency = bI.ESPGlow and 0.45 or 1
										if c7.BoxGlowGradient then
											c7.BoxGlowGradient.Color = ColorSequence.new(c8, c8)
										end
										c7.BoxOutlineHolder.Visible = M5.ESPBoxes
											and M5.ESPOutline
											and M5.ESPBoxStyle == "2D"
										c7.BoxInlineHolder.Visible = M5.ESPBoxes and M5.ESPBoxStyle == "2D"
										if c7.BoxInline then
											c7.BoxInline.Color = c8
										end
										c7.BoxFill.Visible = M5.ESPBoxes and M5.ESPFilled
										if c7.BoxFillGradient then
											c7.BoxFillGradient.Color = ColorSequence.new(c8, c8)
										end
										local c9 = M5.ESPBoxes and M5.ESPBoxStyle == "Corner"
										c7.CornerHolder.Visible = c9
										if c9 then
											local cl = _mx(4, _mf(_mn(w, h) * 0.25))
											local cw = _mf(w)
											local ch = _mf(h)
											local c_ = {
												{ 0, 0, cl, 1 },
												{ 0, 0, 1, cl },
												{ cw - cl + 2, 0, cl, 1 },
												{ cw + 1, 0, 1, cl },
												{ 0, ch + 1, cl, 1 },
												{ 0, ch - cl + 2, 1, cl },
												{ cw - cl + 2, ch + 1, cl, 1 },
												{ cw + 1, ch - cl + 2, 1, cl },
											}
											for i = 1, 8 do
												local ln = c7["Line_" .. i]
												local c = c_[i]
												if ln then
													ln.BackgroundColor3 = c8
													ln.Position = _uo(c[1], c[2])
													ln.Size = _uo(c[3], c[4])
												end
											end
										end
										local c_ = _mc((c3.Health or 0) / _mx(1, c3.MaxHealth or 100), 0, 1)
										c7.HealthBarOutline.Visible = bI.ESPHealthBar == _T
										c7.HealthBar.Size = _un(1, 0, c_, 0)
										c7.HealthBarText.Visible = bI.ESPHealthBar and M5.ESPHealthText and c_ < 0.99
										if c7.HealthBarText.Visible then
											c7.HealthBarText.Text = _ts(_mf(c3.Health or 0))
											c7.HealthBarText.Position = _un(0.5, 0, 1 - c_, 0)
										end
										c7.BottomBarHolder.Visible = bI.ESPArmorBar == _T
										c7.ArmorBarOutline.Visible = bI.ESPArmorBar == _T
										if bI.ESPArmorBar then
											local da = _mc((c3.Armor or 100) / _mx(1, c3.MaxArmor or 100), 0, 1)
											c7.ArmorBar.Size = _un(da, 0, 1, 0)
										end
										c7.TargetName.Visible = M5.ESPShowName
										if M5.ESPShowName then
											c7.TargetName.Text = _ts(c3.DisplayName or (c4 and c2.Name) or "Target")
										end
										c7.Distance.Visible = M5.ESPShowDist
										if M5.ESPShowDist then
											c7.Distance.Text = _sf("[%dm]", _mf(c6))
										end
										c7.Weapon.Visible = M5.ESPShowWeapon and c3.CurrentTool ~= nil
										if c7.Weapon.Visible then
											c7.Weapon.Text = _ts(c3.CurrentTool)
										end
										if M5.ESPShowFlags and c3.Humanoid then
											local st = c3.Humanoid:GetState()
											c7.JumpFlag.Visible = (
												st == Enum.HumanoidStateType.Jumping
												or st == Enum.HumanoidStateType.Freefall
											)
											c7.SwimmingFlag.Visible = (st == Enum.HumanoidStateType.Swimming)
											c7.WalkFlag.Visible = (
												not c7.JumpFlag.Visible
												and not c7.SwimmingFlag.Visible
												and c3.Humanoid.MoveDirection.Magnitude > 0.05
											)
										else
											c7.WalkFlag.Visible = _F
											c7.JumpFlag.Visible = _F
											c7.SwimmingFlag.Visible = _F
										end
										if c7.Highlight then
											c7.Highlight.Enabled = M5.ESPChams
											if M5.ESPChams then
												c7.Highlight.Adornee = c3.Character
												c7.Highlight.FillColor = c8
											end
										end
									end
								end
							end
						end
						function cP:ClearAll()
							local cX = {}
							for k in _pr(self.Cache) do
								_tin(cX, k)
							end
							for _, k in _ip(cX) do
								self:RemoveTarget(k)
							end
							for i = #self.Connections, 1, -1 do
								local c = self.Connections[i]
								self.Connections[i] = nil
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
							if self.Holder then
								ct(self.Holder)
								self.Holder = nil
							end
						end
						if bO then
							cC(bO.PlayerAdded:Connect(function(cX)
								if not S.Unloaded and bI.ESPEnabled then
									cP:AddTarget(cX)
								end
							end))
							cC(bO.PlayerRemoving:Connect(function(cX)
								cP:RemoveTarget(cX)
							end))
						end
					end
					local cQ = {}
					cN.Indicators = cQ
					do
						local cR = {}
						local cS = {}
						local cT = {}
						local cU = {}
						local cV = {}
						local function cW(cX)
							for k, c in _pr(cX) do
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
								cX[k] = nil
							end
						end
						function cQ.hookCounterCharacter(cX)
							if not cX or not bI.sigmaESP then
								return
							end
							local cY = cX:FindFirstChildOfClass("Humanoid") or cX:WaitForChild("Humanoid", 5)
							local cZ = cY and cY:FindFirstChildOfClass("Animator")
							if not cZ then
								return
							end
							local c = cZ.AnimationPlayed:Connect(function(tr)
								if not bI.sigmaESP or S.Unloaded then
									return
								end
								local c0 = tr.Animation and _ts(tr.Animation.AnimationId) or ""
								if b_[c0] then
									local ws = cn()
									if not ws then
										return
									end
									local hl = _iw("Highlight")
									hl.Name = "CounterESP_Highlight"
									hl.FillColor = bI.sigmaColor or _cr(255, 0, 0)
									hl.OutlineColor = _cr(80, 0, 0)
									hl.FillTransparency = 0.25
									hl.OutlineTransparency = 0
									hl.Adornee = cX
									hl.Parent = ws
									_tkd(1.5, function()
										if hl and hl.Parent and bS then
											local tw = bS:Create(
												hl,
												_tw(0.4),
												{ FillTransparency = 1, OutlineTransparency = 1 }
											)
											tw:Play()
											tw.Completed:Once(function()
												ct(hl)
											end)
										else
											ct(hl)
										end
									end)
								end
							end)
							_tin(cR, c)
							cC(c)
						end
						function cQ.syncCounterESP(cX)
							bI.sigmaESP = cX and _T or _F
							cW(cR)
							if not bI.sigmaESP then
								local ws = cn()
								if ws then
									for _, ch in _ip(ws:GetChildren()) do
										if ch:IsA("Highlight") and ch.Name == "CounterESP_Highlight" then
											ct(ch)
										end
									end
								end
								return
							end
							if bO then
								for _, cY in _ip(bO:GetPlayers()) do
									if cY ~= b5 then
										if cY.Character then
											cQ.hookCounterCharacter(cY.Character)
										end
										_tin(cR, cC(cY.CharacterAdded:Connect(cQ.hookCounterCharacter)))
									end
								end
							end
						end
						function cQ.addSimpleHitbox(cX, cY)
							if cY == b5 or cV[cY] or not cX then
								return
							end
							local cZ = cX:FindFirstChild("HumanoidRootPart")
							if not cZ then
								return
							end
							local c0 = _iw("BoxHandleAdornment")
							c0.Name = "ScriptSimpleHitboxVisual_Outline"
							c0.Adornee = cZ
							c0.AlwaysOnTop = _T
							c0.ZIndex = 5
							c0.Size = _vn(2, 2, 1)
							c0.Color3 = bI.hitboxColor or _cr(255, 85, 85)
							c0.Transparency = 0.45
							c0.Parent = cZ
							cV[cY] = cD(c0)
						end
						function cQ.removeSimpleHitbox(cX)
							if cV[cX] then
								ct(cV[cX])
								cV[cX] = nil
							end
						end
						function cQ.stepIndicators()
							if not bO then
								return
							end
							local cX = bL.modelHasBlockingAnim
							for _, cY in _ip(bO:GetPlayers()) do
								if cY ~= b5 and cY.Character then
									local cZ = cY.Character
									local c0 = type(cX) == "function" and cX(cZ) or _F
									if bI.BlockIndicator then
										if c0 and not cT[cY] then
											local hl = _iw("Highlight")
											hl.Name = "_KH_BlockInd"
											hl.FillTransparency = 1
											hl.OutlineTransparency = 0
											hl.OutlineColor = _cr(255, 80, 80)
											hl.Adornee = cZ
											hl.Parent = cZ
											cT[cY] = cD(hl)
										elseif not c0 and cT[cY] then
											ct(cT[cY])
											cT[cY] = nil
										end
									elseif cT[cY] then
										ct(cT[cY])
										cT[cY] = nil
									end
									if bI.arrowIndicator then
										local c1 = cZ:FindFirstChild("Head")
										if c1 and c0 and not cU[cY] then
											local bb = _iw("BillboardGui")
											bb.Name = "ArrowBillboard"
											bb.Size = _uo(36, 36)
											bb.StudsOffset = _vn(0, 3, 0)
											bb.AlwaysOnTop = _T
											bb.Adornee = c1
											local c2 = _iw("TextLabel")
											c2.Size = _us(1, 1)
											c2.BackgroundTransparency = 1
											c2.Text = "v"
											c2.TextScaled = _T
											c2.TextColor3 = _cr(255, 55, 55)
											c2.Parent = bb
											bb.Parent = c1
											cU[cY] = cD(bb)
										elseif (not c0 or not c1) and cU[cY] then
											ct(cU[cY])
											cU[cY] = nil
										end
									elseif cU[cY] then
										ct(cU[cY])
										cU[cY] = nil
									end
									if bI.simpleShowHitbox then
										cQ.addSimpleHitbox(cZ, cY)
									elseif cV[cY] then
										cQ.removeSimpleHitbox(cY)
									end
								end
							end
						end
						function cQ.cleanupAll()
							cW(cR)
							cW(cS)
							for k, v in _pr(cT) do
								ct(v)
								cT[k] = nil
							end
							for k, v in _pr(cU) do
								ct(v)
								cU[k] = nil
							end
							for k, v in _pr(cV) do
								ct(v)
								cV[k] = nil
							end
						end
					end
					local cR = {}
					cN.HUD = cR
					do
						local cS = {}
						local cT = {}
						local cU = nil
						local cV = {}
						local cW = nil
						local cX = nil
						local cY = nil
						local cZ = nil
						local c0 = {}
						local c1 = {}
						local c2 = nil
						local c3 = nil
						local c4 = _F
						local function c5(c6)
							if not c6 then
								return ca.Default, "Default"
							end
							local c7 = c6:GetAttribute("Character") or c6:GetAttribute("Moveset")
							if type(c7) == "string" then
								if ca[c7] then
									return ca[c7], c7
								end
								if c7:lower():find("kj") then
									return ca.KJ, "KJ"
								elseif
									c7:lower():find("tech")
									or c7:lower():find("cyborg")
									or c7:lower():find("genos")
								then
									return ca.Tech, "Tech"
								end
							end
							return ca.Default, "Default"
						end
						function cR.syncOverheadCharacterIcons()
							if not M5.ShowCharacterOverhead or not bO then
								for c6, bb in _pr(cS) do
									ct(bb)
									cS[c6] = nil
								end
								return
							end
							for _, c6 in _ip(bO:GetPlayers()) do
								if c6 ~= b5 and c6.Character then
									local c7 = c6.Character:FindFirstChild("Head")
									if c7 then
										local bb = cS[c6]
										if not bb or bb.Parent ~= c7 then
											ct(bb)
											bb = _iw("BillboardGui")
											bb.Name = "_KH_CharOverhead"
											bb.Size = _uo(36, 36)
											bb.StudsOffset = _vn(0, 3.2, 0)
											bb.AlwaysOnTop = _T
											bb.Adornee = c7
											local c8 = _iw("ImageLabel")
											c8.Name = "Icon"
											c8.Size = _us(1, 1)
											c8.BackgroundTransparency = 1
											c8.Parent = bb
											bb.Parent = c7
											cS[c6] = cD(bb)
										end
										local c8 = bb:FindFirstChild("Icon")
										if c8 and c8:IsA("ImageLabel") then
											local c9 = c5(c6.Character)
											c8.Image = c9
										end
									end
								elseif cS[c6] then
									ct(cS[c6])
									cS[c6] = nil
								end
							end
						end
						function cR.syncCustomBadges()
							if not M5.CustomBadges then
								for c6, bb in _pr(cT) do
									ct(bb)
									cT[c6] = nil
								end
								return
							end
							local c6 = cp()
							local c7 = c6 and c6:FindFirstChild("Head")
							if not c7 then
								return
							end
							local bb = cT[b5]
							if not bb or bb.Parent ~= c7 then
								ct(bb)
								bb = _iw("BillboardGui")
								bb.Name = "_KH_CustomBadge"
								bb.Size = _uo(140, 26)
								bb.StudsOffset = _vn(0, 2.8, 0)
								bb.AlwaysOnTop = _T
								bb.Adornee = c7
								local bg = _iw("Frame")
								bg.Name = "Bg"
								bg.Size = _us(1, 1)
								bg.BackgroundColor3 = _cr(16, 18, 24)
								bg.BackgroundTransparency = 0.2
								bg.Parent = bb
								local c8 = _iw("UICorner")
								c8.CornerRadius = UDim.new(0, 6)
								c8.Parent = bg
								local c9 = _iw("UIStroke")
								c9.Name = "Stroke"
								c9.Thickness = 1.2
								c9.Color = M5.CustomBadgeColor or _cr(0, 210, 255)
								c9.Parent = bg
								local c_ = _iw("TextLabel")
								c_.Name = "BadgeText"
								c_.Size = _us(1, 1)
								c_.BackgroundTransparency = 1
								c_.Font = Enum.Font.GothamBold
								c_.TextSize = 12
								c_.TextColor3 = M5.CustomBadgeColor or _cr(0, 210, 255)
								c_.Text = _ts(M5.CustomBadgeText or "KATALYST")
								c_.Parent = bg
								bb.Parent = c7
								cT[b5] = cD(bb)
							else
								local bg = bb:FindFirstChild("Bg")
								local c8 = bg and bg:FindFirstChild("Stroke")
								local c9 = bg and bg:FindFirstChild("BadgeText")
								local c_ = M5.CustomBadgeColor or _cr(0, 210, 255)
								if c8 and c8:IsA("UIStroke") then
									c8.Color = c_
								end
								if c9 and c9:IsA("TextLabel") then
									c9.TextColor3 = c_
									c9.Text = _ts(M5.CustomBadgeText or "KATALYST")
								end
							end
						end
						local function c6()
							if cU and cU.Parent then
								return cU
							end
							local c7 = cu()
							if not c7 then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_SkillCooldownHUD"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							local c8 = _iw("Frame")
							c8.Name = "Container"
							c8.Size = _uo(220, 128)
							c8.Position = _un(0.015, 0, 0.52, 0)
							c8.BackgroundColor3 = _cr(16, 17, 22)
							c8.BackgroundTransparency = 0.15
							c8.Parent = sg
							local c9 = _iw("UICorner")
							c9.CornerRadius = UDim.new(0, 8)
							c9.Parent = c8
							local c_ = _iw("UIStroke")
							c_.Color = _cr(48, 52, 66)
							c_.Thickness = 1
							c_.Parent = c8
							local da = _iw("TextLabel")
							da.Size = _un(1, -16, 0, 20)
							da.Position = _uo(8, 4)
							da.BackgroundTransparency = 1
							da.Font = Enum.Font.GothamBold
							da.TextSize = 12
							da.TextXAlignment = Enum.TextXAlignment.Left
							da.TextColor3 = _cr(235, 238, 245)
							da.Text = "SKILL COOLDOWNS"
							da.Parent = c8
							table.clear(cV)
							for i = 1, 4 do
								local db = _iw("Frame")
								db.Size = _un(1, -16, 0, 22)
								db.Position = _uo(8, 24 + (i - 1) * 25)
								db.BackgroundColor3 = _cr(26, 28, 36)
								db.BorderSizePixel = 0
								db.Parent = c8
								local rc = _iw("UICorner")
								rc.CornerRadius = UDim.new(0, 5)
								rc.Parent = db
								local dc = _iw("Frame")
								dc.Name = "Fill"
								dc.Size = _us(1, 1)
								dc.BackgroundColor3 = _cr(0, 185, 255)
								dc.BackgroundTransparency = 0.72
								dc.BorderSizePixel = 0
								dc.Parent = db
								local fc = _iw("UICorner")
								fc.CornerRadius = UDim.new(0, 5)
								fc.Parent = dc
								local dd = _iw("TextLabel")
								dd.Size = _un(0.68, -6, 1, 0)
								dd.Position = _uo(6, 0)
								dd.BackgroundTransparency = 1
								dd.Font = Enum.Font.GothamMedium
								dd.TextSize = 11
								dd.TextXAlignment = Enum.TextXAlignment.Left
								dd.TextTruncate = Enum.TextTruncate.AtEnd
								dd.TextColor3 = _cr(230, 235, 245)
								dd.Text = _ts(i) .. ". --"
								dd.Parent = db
								local de = _iw("TextLabel")
								de.Size = _un(0.32, -6, 1, 0)
								de.Position = _un(0.68, 0, 0, 0)
								de.BackgroundTransparency = 1
								de.Font = Enum.Font.RobotoMono
								de.TextSize = 11
								de.TextXAlignment = Enum.TextXAlignment.Right
								de.TextColor3 = _cr(130, 235, 165)
								de.Text = "READY"
								de.Parent = db
								cV[i] = { Row = db, Fill = dc, Name = dd, Timer = de }
							end
							sg.Parent = c7
							cU = cD(sg)
							return sg
						end
						local function c7()
							local c8 = {}
							if not b5 then
								return c8
							end
							local bp = b5:FindFirstChild("Backpack")
							if bp then
								for _, ch in _ip(bp:GetChildren()) do
									if ch:IsA("Tool") then
										_tin(c8, ch)
									end
								end
							end
							local c9 = cp()
							if c9 then
								for _, ch in _ip(c9:GetChildren()) do
									if ch:IsA("Tool") then
										_tin(c8, ch)
									end
								end
							end
							return c8
						end
						local function c8(c9)
							if not c9 then
								return 0, 1
							end
							local c_ = c9:GetAttribute("Cooldown") or c9:GetAttribute("CooldownTime")
							if type(c_) == "number" and c_ > 0 then
								return c_, _mx(c_, _tn(c9:GetAttribute("MaxCooldown")) or c_)
							end
							local da = c9:FindFirstChild("Cooldown") or c9:FindFirstChild("cooldown")
							if da and da:IsA("NumberValue") then
								return _mx(0, da.Value), _mx(1, da.Value)
							end
							if b5 then
								local pg = b5:FindFirstChildOfClass("PlayerGui")
								local db = pg and pg:FindFirstChild("Hotbar")
								local dc = db and db:FindFirstChild("Backpack")
								local dd = dc and dc:FindFirstChild("Hotbar")
								if dd then
									for _, de in _ip(dd:GetChildren()) do
										local df = de:FindFirstChild("Base")
										local dg = df and df:FindFirstChild("ToolName")
										if dg and dg:IsA("TextLabel") and dg.Text == c9.Name then
											local dh = df:FindFirstChild("Reuse")
											if dh and dh:IsA("GuiObject") and dh.Visible then
												local di = _mc(1 - (dh.Size.Y.Scale or 0), 0, 1)
												return di * 10, 10
											end
										end
									end
								end
							end
							return 0, 1
						end
						function cR.stepSkillCooldownHUD()
							if not M5.SkillCooldownHUD then
								if cU then
									ct(cU)
									cU = nil
									table.clear(cV)
								end
								return
							end
							c6()
							local c9 = c7()
							for i = 1, 4 do
								local c_ = cV[i]
								if c_ then
									local da = c9[i]
									if da then
										c_.Name.Text = _sf("%d. %s", i, da.Name)
										local db, dc = c8(da)
										if db > 0.05 then
											local dd = _mc(1 - (db / _mx(0.1, dc)), 0.05, 1)
											c_.Fill.Size = _us(dd, 1)
											c_.Fill.BackgroundColor3 = _cr(255, 145, 55)
											c_.Timer.TextColor3 = _cr(255, 200, 120)
											c_.Timer.Text = _sf("%.1fs", db)
										else
											c_.Fill.Size = _us(1, 1)
											c_.Fill.BackgroundColor3 = _cr(0, 195, 255)
											c_.Timer.TextColor3 = _cr(130, 235, 165)
											c_.Timer.Text = "READY"
										end
									else
										c_.Name.Text = _sf("%d. --", i)
										c_.Fill.Size = _us(0, 1)
										c_.Timer.Text = "--"
										c_.Timer.TextColor3 = _cr(150, 155, 170)
									end
								end
							end
						end
						local function c9()
							if cW and cW.Parent then
								return cW
							end
							local c_ = cu()
							if not c_ then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_AwakeningHUD"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							local bg = _iw("Frame")
							bg.Size = _uo(220, 32)
							bg.Position = _un(0.5, -110, 0.78, 0)
							bg.BackgroundColor3 = _cr(16, 17, 22)
							bg.BackgroundTransparency = 0.15
							bg.Parent = sg
							local da = _iw("UICorner")
							da.CornerRadius = UDim.new(0, 8)
							da.Parent = bg
							local db = _iw("UIStroke")
							db.Color = _cr(55, 60, 75)
							db.Thickness = 1
							db.Parent = bg
							local dc = _iw("Frame")
							dc.Size = _us(0, 1)
							dc.BackgroundColor3 = _cr(255, 170, 45)
							dc.BackgroundTransparency = 0.45
							dc.BorderSizePixel = 0
							dc.Parent = bg
							local fc = _iw("UICorner")
							fc.CornerRadius = UDim.new(0, 8)
							fc.Parent = dc
							local dd = _iw("TextLabel")
							dd.Size = _us(1, 1)
							dd.BackgroundTransparency = 1
							dd.Font = Enum.Font.GothamBold
							dd.TextSize = 12
							dd.TextColor3 = _cr(245, 245, 250)
							dd.Text = "AWAKENING: 0%"
							dd.Parent = bg
							sg.Parent = c_
							cX = dc
							cY = dd
							cW = cD(sg)
							return sg
						end
						function cR.stepAwakeningHUD()
							if not M5.AwakeningHUD then
								if cW then
									ct(cW)
									cW = nil
									cX = nil
									cY = nil
								end
								return
							end
							c9()
							local c_ = cp()
							local da = 0
							local db = _F
							if c_ then
								if c_:GetAttribute("UltimateActive") or c_:GetAttribute("Awakened") then
									db = _T
									da = 100
								end
								local dc = c_:GetAttribute("Ultimate")
									or c_:GetAttribute("Awakening")
									or c_:GetAttribute("AwakeningCharge")
								if type(dc) == "number" then
									da = _mc(dc <= 1 and dc * 100 or dc, 0, 100)
								end
							end
							if da == 0 and b5 then
								local pg = b5:FindFirstChildOfClass("PlayerGui")
								local dc = pg and pg:FindFirstChild("Bar")
								local mh = dc and dc:FindFirstChild("MagicHealth")
								local dd = mh and mh:FindFirstChild("Bar") and mh.Bar:FindFirstChild("Bar")
								if dd and dd:IsA("GuiObject") then
									da = _mc((dd.Size.X.Scale or 0) * 100, 0, 100)
								end
							end
							if cX and cY then
								cX.Size = _us(_mc(da / 100, 0, 1), 1)
								if db then
									cX.BackgroundColor3 = _cr(255, 75, 95)
									cY.Text = "AWAKENING ACTIVE"
								elseif da >= 99 then
									cX.BackgroundColor3 = _cr(95, 235, 145)
									cY.Text = "AWAKENING READY (G)"
								else
									cX.BackgroundColor3 = _cr(255, 175, 50)
									cY.Text = _sf("AWAKENING: %d%%", _mf(da))
								end
							end
						end
						local function c_()
							if cZ and cZ.Parent then
								return cZ
							end
							local da = cu()
							if not da then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "_KH_AvatarCardHUD"
							sg.ResetOnSpawn = _F
							sg.IgnoreGuiInset = _T
							local db = _iw("Frame")
							db.Size = _uo(250, 74)
							db.Position = _un(0.015, 0, 0.72, 0)
							db.BackgroundColor3 = _cr(16, 17, 22)
							db.BackgroundTransparency = 0.12
							db.Parent = sg
							local dc = _iw("UICorner")
							dc.CornerRadius = UDim.new(0, 8)
							dc.Parent = db
							local dd = _iw("UIStroke")
							dd.Color = _cr(52, 56, 72)
							dd.Thickness = 1
							dd.Parent = db
							local de = _iw("ImageLabel")
							de.Size = _uo(54, 54)
							de.Position = _uo(10, 10)
							de.BackgroundColor3 = _cr(26, 28, 36)
							de.Parent = db
							local tc = _iw("UICorner")
							tc.CornerRadius = UDim.new(0, 8)
							tc.Parent = de
							local df = _iw("TextLabel")
							df.Size = _un(1, -78, 0, 18)
							df.Position = _uo(72, 10)
							df.BackgroundTransparency = 1
							df.Font = Enum.Font.GothamBold
							df.TextSize = 13
							df.TextXAlignment = Enum.TextXAlignment.Left
							df.TextTruncate = Enum.TextTruncate.AtEnd
							df.TextColor3 = _cr(242, 244, 250)
							df.Parent = db
							local dg = _iw("TextLabel")
							dg.Size = _un(1, -78, 0, 16)
							dg.Position = _uo(72, 30)
							dg.BackgroundTransparency = 1
							dg.Font = Enum.Font.RobotoMono
							dg.TextSize = 11
							dg.TextXAlignment = Enum.TextXAlignment.Left
							dg.TextColor3 = _cr(170, 220, 255)
							dg.Parent = db
							local dh = _iw("TextLabel")
							dh.Size = _un(1, -78, 0, 16)
							dh.Position = _uo(72, 48)
							dh.BackgroundTransparency = 1
							dh.Font = Enum.Font.RobotoMono
							dh.TextSize = 11
							dh.TextXAlignment = Enum.TextXAlignment.Left
							dh.TextColor3 = _cr(160, 165, 180)
							dh.Parent = db
							sg.Parent = da
							c0 = { Thumb = de, Name = df, Stat = dg, Net = dh }
							cZ = cD(sg)
							return sg
						end
						function cR.stepAvatarCardHUD()
							if not M5.AvatarCardHUD then
								if cZ then
									ct(cZ)
									cZ = nil
									table.clear(c0)
								end
								return
							end
							c_()
							local da = cG(bI.ESPTargetPlayer) or b5
							if not da then
								return
							end
							local db = da.Character
							local dc = cq(db)
							local hp = dc and _mf(dc.Health) or 0
							local dd = dc and _mf(dc.MaxHealth) or 100
							local ws = dc and _mf(dc.WalkSpeed) or 16
							c0.Thumb.Image = _sf("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", da.UserId)
							c0.Name.Text = _sf("%s (@%s)", da.DisplayName, da.Name)
							c0.Stat.Text = _sf("HP %d/%d | WS %d", hp, dd, ws)
							c0.Net.Text = _sf(
								"%d fps | %dms | %s",
								M5.EstimatedFPS or 60,
								cL(),
								cH(os.clock() - (bF and bF.Started or os.clock()), _T)
							)
						end
						function cR.playAnimationById(da, db)
							local dc = _ts(da or ""):gsub("rbxassetid://", ""):match("%d+")
							if not dc then
								ck("Animations", "Enter a valid numeric Animation ID", 2, "Error")
								return nil
							end
							local dd = cq()
							if not dd then
								ck("Animations", "You don't have a character right now", 2, "Error")
								return nil
							end
							local de = dd:FindFirstChildOfClass("Animator")
							if not de then
								de = _iw("Animator")
								de.Parent = dd
							end
							local df = c1[dc]
							if not df then
								df = _iw("Animation")
								df.AnimationId = "rbxassetid://" .. dc
								c1[dc] = df
							end
							cR.stopPreviewAnimation()
							local ok, dg = _pc(function()
								return de:LoadAnimation(df)
							end)
							if ok and dg then
								c2 = dg
								_pc(function()
									dg.Priority = Enum.AnimationPriority.Action
									dg:Play()
									dg:AdjustSpeed(_tn(db) or _tn(M5.AnimPreviewSpeed) or 1.1)
								end)
								return dg
							end
							return nil
						end
						function cR.stopPreviewAnimation()
							if c2 then
								_pc(function()
									c2:Stop()
								end)
								c2 = nil
							end
						end
						function cR.stopAllPlayingAnimations()
							cR.stopPreviewAnimation()
							local da = cs()
							if not da then
								return
							end
							local ok, db = _pc(function()
								return da:GetPlayingAnimationTracks()
							end)
							if ok and type(db) == "table" then
								for _, tr in _ip(db) do
									_pc(function()
										tr:Stop()
									end)
								end
							end
						end
						function cR.createBackpackTool(da, db, dc, dd)
							if not b5 then
								return nil
							end
							local bp = b5:FindFirstChild("Backpack")
							if not bp then
								return nil
							end
							for _, de in _ip(bp:GetChildren()) do
								if de.Name == da then
									ct(de)
								end
							end
							local de = _iw("Tool")
							de.Name = _ts(da)
							de.ToolTip = _ts(db or "")
							de.RequiresHandle = _F
							de.CanBeDropped = _F
							if dc then
								de.TextureId = _ts(dc)
							end
							if type(dd) == "function" then
								cC(de.Activated:Connect(dd))
							end
							de.Parent = bp
							return cD(de)
						end
						local function da()
							if not b5 then
								return nil, nil
							end
							local pg = b5:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return nil, nil
							end
							local db = pg:FindFirstChild("Emotes") or pg:FindFirstChild("EmoteWheel")
							if not db then
								return nil, nil
							end
							local dc = db:FindFirstChildWhichIsA("ScrollingFrame", _T)
							return db, dc
						end
						function cR.syncEmotesSearchBar(db)
							bI.EmotesSearchBar = db and _T or _F
							if not bI.EmotesSearchBar then
								ct(c3)
								c3 = nil
								local _, dc = da()
								if dc then
									for _, dd in _ip(dc:GetChildren()) do
										if dd:IsA("GuiObject") then
											dd.Visible = _T
										end
									end
								end
								return
							end
							local dc, dd = da()
							if not dc or not dd or not dd.Parent then
								return
							end
							if c3 and c3.Parent == dd.Parent then
								return
							end
							ct(c3)
							local de = _iw("TextBox")
							de.Name = "_KH_EmoteSearchBar"
							de.Size = _un(0.85, 0, 0, 26)
							de.Position = _un(0.075, 0, 0, -30)
							de.BackgroundColor3 = _cr(20, 22, 28)
							de.TextColor3 = _cr(240, 240, 245)
							de.PlaceholderText = "Search emotes..."
							de.PlaceholderColor3 = _cr(140, 145, 160)
							de.Font = Enum.Font.GothamMedium
							de.TextSize = 12
							de.ClearTextOnFocus = _F
							de.Text = ""
							local df = _iw("UICorner")
							df.CornerRadius = UDim.new(0, 6)
							df.Parent = de
							de.Parent = dd.Parent
							c3 = cD(de)
							cC(de:GetPropertyChangedSignal("Text"):Connect(function()
								local dg = de.Text:lower()
								for _, dh in _ip(dd:GetChildren()) do
									if dh:IsA("GuiObject") then
										if dg == "" then
											dh.Visible = _T
										else
											local di = dh:FindFirstChildWhichIsA("TextLabel", _T)
											local dj = di and di.Text:lower() or dh.Name:lower()
											dh.Visible = dj:find(dg, 1, _T) ~= nil
										end
									end
								end
							end))
						end
						function cR.syncEmotesExtraSlots(db)
							bI.EmotesExtraSlots = db and _T or _F
							local dc = _sl(1, da())
							if not dc then
								return
							end
							if bI.EmotesExtraSlots and not c4 then
								c4 = _T
								for _, dd in _ip(dc:GetDescendants()) do
									if dd:IsA("GuiObject") and dd.Name:lower():find("lock") then
										dd.Visible = _F
									end
								end
							elseif not bI.EmotesExtraSlots and c4 then
								c4 = _F
							end
						end
						function cR.cleanupAll()
							M5.ShowCharacterOverhead = _F
							M5.CustomBadges = _F
							M5.SkillCooldownHUD = _F
							M5.AwakeningHUD = _F
							M5.AvatarCardHUD = _F
							cR.syncOverheadCharacterIcons()
							cR.syncCustomBadges()
							cR.stepSkillCooldownHUD()
							cR.stepAwakeningHUD()
							cR.stepAvatarCardHUD()
							cR.stopPreviewAnimation()
							cR.syncEmotesSearchBar(_F)
							cR.syncEmotesExtraSlots(_F)
						end
					end
					local cS = {}
					cN.Server = cS
					do
						local cT = {}
						local cU = 0
						local cV = 15165529
						local cW = {
							"owner",
							"dev",
							"developer",
							"admin",
							"administrator",
							"mod",
							"moderator",
							"staff",
							"tester",
							"qa",
							"head",
						}
						local function cX(cY)
							if type(cY) ~= "string" then
								return _F
							end
							local cZ = cY:lower()
							for _, kw in _ip(cW) do
								if cZ:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function cS.copyText(cY, cZ)
							local c0 = _ts(cY or "")
							if #c0 == 0 then
								ck("Clipboard", "Nothing to copy", 2, "Error")
								return _F
							end
							if type(setclipboard) == "function" then
								local ok = _pc(setclipboard, c0)
								ck(
									"Server",
									ok and (_ts(cZ or "Value") .. " copied") or "Couldn't copy it",
									2,
									ok and "Success" or "Error"
								)
								return ok
							end
							ck("Server", "Couldn't copy it (no setclipboard)", 2, "Error")
							return _F
						end
						function cS.copyJobId()
							return cS.copyText(game.JobId, "Job ID")
						end
						function cS.copyPlaceId()
							return cS.copyText(_ts(game.PlaceId), "Place ID")
						end
						function cS.copyServerLink()
							local cY = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								game.JobId
							)
							return cS.copyText(cY, "Server link")
						end
						function cS.fetchServerList(cY)
							if not bU or type(game.HttpGet) ~= "function" then
								ck("Server Browser", "Your executor has no HTTP support.", 3, "Error")
								return {}
							end
							local cZ = (cY == "Asc" or bI.HopTo == "Smallest") and "Asc" or "Desc"
							local c0 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								cZ
							)
							local ok, c1 = _pc(game.HttpGet, game, c0)
							if not ok or type(c1) ~= "string" or #c1 == 0 then
								ck("Server Browser", "Failed to fetch servers", 3, "Error")
								return {}
							end
							local c2, c3 = _pc(bU.JSONDecode, bU, c1)
							if not c2 or type(c3) ~= "table" or type(c3.data) ~= "table" then
								return {}
							end
							local c4 = {}
							local c5 = {}
							for c6, c7 in _ip(c3.data) do
								if
									type(c7) == "table"
									and c7.id
									and c7.id ~= game.JobId
									and (c7.playing or 0) < (c7.maxPlayers or 100)
								then
									local c8 = c7.ping and (_ts(_mf(c7.ping)) .. "ms") or "?ms"
									local c9 =
										_sf("#%d  %d/%d players  %s", c6, c7.playing or 0, c7.maxPlayers or 0, c8)
									_tin(
										c4,
										{
											id = c7.id,
											playing = c7.playing or 0,
											maxPlayers = c7.maxPlayers or 0,
											ping = c7.ping or 9999,
											label = c9,
										}
									)
									_tin(c5, c9)
								end
							end
							if #c5 == 0 then
								_tin(c5, "-- No other servers found --")
							end
							M5.ServerListCache = c4
							M5.ServerListLabels = c5
							if c4[1] then
								M5.SelectedServerId = c4[1].id
							end
							return c4
						end
						function cS.doServerHop(cY)
							if not bT then
								return _F
							end
							local cZ = cY or bI.HopTo or "Random"
							if bF and type(bF.HopServer) == "function" and cZ == "Random" then
								local ok = _pc(bF.HopServer)
								if ok then
									return _T
								end
							end
							local c0 = (cZ == "Smallest") and "Asc" or "Desc"
							local c1 = cS.fetchServerList(c0)
							local c2 = nil
							if #c1 > 0 then
								if cZ == "Random" then
									c2 = c1[math.random(1, #c1)]
								elseif cZ == "Lowest Ping" then
									for _, c3 in _ip(c1) do
										if not c2 or c3.ping < c2.ping then
											c2 = c3
										end
									end
								else
									c2 = c1[1]
								end
							end
							if c2 and c2.id then
								ck("Server Hop", _sf("Hopping to a server with %d players", c2.playing), 2, "Info")
								local c3 = _pc(bT.TeleportToPlaceInstance, bT, game.PlaceId, c2.id, b5)
								return c3
							end
							ck("Server Hop", "No other server found, rejoining", 2, "Info")
							_pc(bT.TeleportToPlaceInstance, bT, game.PlaceId, game.JobId, b5)
							return _F
						end
						function cS.joinSelectedServer(cY)
							if not bT then
								return _F
							end
							local cZ = M5.SelectedServerId
							for _, c0 in _ip(M5.ServerListCache or {}) do
								if c0.label == cY then
									cZ = c0.id
									break
								end
							end
							if not cZ then
								ck("Server Browser", "Refresh servers and pick one first", 2, "Error")
								return _F
							end
							ck("Server Browser", "Joining selected server...", 2, "Info")
							_pc(bT.TeleportToPlaceInstance, bT, game.PlaceId, cZ, b5)
							return _T
						end
						function cS.rejoinCurrentServer()
							if not bT then
								return _F
							end
							ck("Server", "Rejoining this server", 2, "Info")
							local ok = _pc(bT.TeleportToPlaceInstance, bT, game.PlaceId, game.JobId, b5)
							if not ok then
								_pc(bT.Teleport, bT, game.PlaceId, b5)
							end
							return _T
						end
						function cS.rejoinSameSpot()
							local cY = cr()
							if cY and type(writefile) == "function" and bU then
								local p = cY.Position
								_pc(makefolder, "KatalystHub")
								_pc(
									writefile,
									"KatalystHub/rejoin_spot.json",
									bU:JSONEncode({ x = p.X, y = p.Y, z = p.Z, placeId = game.PlaceId })
								)
							end
							local cZ = (type(queueonteleport) == "function" and queueonteleport)
								or (type(queue_on_teleport) == "function" and queue_on_teleport)
							if cZ and cY then
								local p = cY.Position
								_pc(
									cZ,
									_sf(
										[[task.spawn(function() local lp = game:GetService("Players").LocalPlayer local c = lp.Character or lp.CharacterAdded:Wait() local hrp = c:WaitForChild("HumanoidRootPart", 10) if hrp then hrp.CFrame = CFrame.new(%f, %f, %f) end end)]],
										p.X,
										p.Y,
										p.Z
									)
								)
							end
							return cS.rejoinCurrentServer()
						end
						function cS.resetHopTimer()
							local cY = _tn(bI.HopTimerMinutes) or 10
							M5.HopTimerRemaining = _mx(10, _mf(cY * 60))
							M5.LastHopAnnounceMinute = -1
						end
						function cS.stepHopTimer(dt)
							if not bI.HopTimer then
								M5.HopTimerRemaining = 0
								M5.LastHopAnnounceMinute = -1
								return
							end
							if M5.HopTimerRemaining <= 0 then
								cS.resetHopTimer()
							end
							M5.HopTimerRemaining -= (_tn(dt) or 0)
							if M5.HopTimerRemaining <= 0 then
								bI.HopTimer = _F
								M5.HopTimerRemaining = 0
								ck("Server Hop Timer", "Time's up, hopping servers", 2, "Info")
								cS.doServerHop()
								return
							end
							local cY = _mf(M5.HopTimerRemaining)
							local cZ = _mf(cY / 60)
							if cY % 60 == 0 and cZ ~= M5.LastHopAnnounceMinute and cZ > 0 then
								M5.LastHopAnnounceMinute = cZ
								ck("Server Hop Timer", _sf("Hopping in %d:%02d", cZ, cY % 60), 2, "Info")
							end
						end
						function cS.pulseIdleKeepAlive()
							cg("IdleKeepAlive", function()
								if bX and type(bX.CaptureController) == "function" then
									bX:CaptureController()
									bX:ClickButton2(_v2(0, 0))
								end
							end)
						end
						function cS.stepIdleKeepAlive()
							if not M5.IdleKeepAlive and not bI.AntiAFK then
								return
							end
							local cY = os.clock()
							if cY - cU >= 240 then
								cU = cY
								cS.pulseIdleKeepAlive()
							end
						end
						function cS.checkPlayerStaff(cY)
							if not M5.StaffChecker or not cY or cY == b5 then
								return _F, nil
							end
							if cT[cY.UserId] then
								return _T, cT[cY.UserId]
							end
							local cZ = nil
							if game and game.CreatorType == Enum.CreatorType.User and cY.UserId == game.CreatorId then
								cZ = "Game Creator"
							end
							if
								not cZ
								and game
								and game.CreatorType == Enum.CreatorType.Group
								and game.CreatorId > 0
							then
								local c0, c1 = _pc(cY.GetRankInGroup, cY, game.CreatorId)
								local c2, c3 = _pc(cY.GetRoleInGroup, cY, game.CreatorId)
								if c0 and type(c1) == "number" and c1 >= 200 then
									cZ = "Group Rank " .. _ts(c1) .. (c2 and (" (" .. _ts(c3) .. ")") or "")
								elseif c2 and cX(c3) then
									cZ = "Group Role: " .. _ts(c3)
								end
							end
							if not cZ then
								local c0, c1 = _pc(cY.GetRoleInGroup, cY, cV)
								if c0 and cX(c1) then
									cZ = "TSB Role: " .. _ts(c1)
								end
							end
							if not cZ then
								local ls = cY:FindFirstChild("leaderstats")
								local c0 = ls and (ls:FindFirstChild("Rank") or ls:FindFirstChild("Role"))
								if c0 and c0:IsA("StringValue") and cX(c0.Value) then
									cZ = "Tag: " .. c0.Value
								end
							end
							if cZ then
								cT[cY.UserId] = cZ
								ck("Staff Checker", _sf("Staff detected: %s (%s)", cY.Name, cZ), 6, "Error")
								if M5.StaffAutoHop then
									task.defer(function()
										cS.doServerHop()
									end)
								end
								return _T, cZ
							end
							return _F, nil
						end
						function cS.scanAllPlayersForStaff()
							if not M5.StaffChecker or not bO then
								return 0
							end
							local cY = 0
							for _, cZ in _ip(bO:GetPlayers()) do
								if cS.checkPlayerStaff(cZ) then
									cY += 1
								end
							end
							return cY
						end
						if bO then
							cC(bO.PlayerAdded:Connect(function(cY)
								if not S.Unloaded and M5.StaffChecker then
									task.defer(cS.checkPlayerStaff, cY)
								end
							end))
							cC(bO.PlayerRemoving:Connect(function(cY)
								cT[cY.UserId] = nil
							end))
						end
						function cS.cleanupAll()
							table.clear(cT)
							bI.HopTimer = _F
							M5.HopTimerRemaining = 0
						end
					end
					do
						local function cT(cU, fn)
							if not bF or not bF.Options then
								return
							end
							local cV = bF.Options[cU]
							if type(cV) == "table" and type(cV.OnChanged) == "function" then
								cV:OnChanged(fn)
							end
						end
						cT("OnlyTorsoCollisions", function(v)
							cM.syncOnlyTorsoCollisions(v)
						end)
						cT("Invisible", function(v)
							cM.setInvisible(v)
						end)
						cT("BodyScale", function(v)
							cM.setBodyScale(v)
						end)
						cT("ShaderPreset", function(v)
							cO.applySkyboxTheme(v)
						end)
						cT("VFXColor", function(cU)
							bI.vfxColorChanger = cU
							if bI.vfxColorEnabled then
								cO.syncVfxColorChanger(_T)
							end
						end)
						cT("AntiThrownParticles", function(v)
							cO.syncThrownParticleFilter(v)
						end)
						cT("PlayerESP", function(v)
							bI.ESPEnabled = v
							cP:RefreshPlayers()
						end)
						cT("PlayerESPColor", function(cU)
							cP:SetPlayerColor(cU)
						end)
						cT("ShowLocalESP", function(v)
							cP:SetShowLocalPlayer(v)
						end)
						cT("ESPWhitelist", function(v)
							cP:SetWhitelist(v)
						end)
						cT("CounterESP", function(v)
							cQ.syncCounterESP(v)
						end)
						cT("EmotesSearchBar", function(v)
							cR.syncEmotesSearchBar(v)
						end)
						cT("EmotesExtraSlots", function(v)
							cR.syncEmotesExtraSlots(v)
						end)
						cT("HopTimer", function(v)
							if v then
								cS.resetHopTimer()
							else
								M5.HopTimerRemaining = 0
							end
						end)
						cT("HopTimerMinutes", function()
							if bI.HopTimer then
								cS.resetHopTimer()
							end
						end)
						local function cU(gb, cV, cW)
							if gb and cm(cV) and type(gb.AddToggle) == "function" then
								return gb:AddToggle(cV, cW)
							end
							return nil
						end
						local function cV(gb, cW, cX)
							if gb and cm(cW) and type(gb.AddSlider) == "function" then
								return gb:AddSlider(cW, cX)
							end
							return nil
						end
						local function cW(gb, cX, cY)
							if gb and cm(cX) and type(gb.AddDropdown) == "function" then
								return gb:AddDropdown(cX, cY)
							end
							return nil
						end
						local function cX(gb, cY, cZ)
							if gb and cm(cY) and type(gb.AddInput) == "function" then
								return gb:AddInput(cY, cZ)
							end
							return nil
						end
						local function cY(gb, cZ, c0)
							if gb and cm(cZ) and type(gb.AddColorPicker) == "function" then
								return gb:AddColorPicker(cZ, c0)
							end
							return nil
						end
						if bH.Movement and type(bH.Movement.AddGroupbox) == "function" then
							local cZ = bH.Movement:AddGroupbox("Flight, Rotation & Player TP", "navigation")
							cU(cZ, "FlyEnabled", {
								Text = "Flight Velocity",
								Description = "Camera-relative flight (WASD + Space/Ctrl + Shift)",
								Default = _F,
								Callback = function(v)
									cM.setFlyEnabled(v)
								end,
							})
							cV(cZ, "FlySpeed", {
								Text = "Fly Speed",
								Default = 75,
								Min = 20,
								Max = 250,
								Decimals = 0,
								Callback = function(v)
									M5.FlySpeed = _tn(v) or 75
								end,
							})
							cU(cZ, "SelfNoClip", {
								Text = "Self Noclip",
								Description = "Walk through walls and map geometry",
								Default = _F,
								Callback = function(v)
									M5.SelfNoClip = v
									if not v then
										cM.restoreSelfCollisions()
									end
								end,
							})
							cU(cZ, "InfiniteJump", {
								Text = "Infinite Jump",
								Default = _F,
								Callback = function(v)
									M5.InfiniteJump = v
								end,
							})
							cV(cZ, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 20,
								Min = 1,
								Max = 100,
								Decimals = 0,
								Callback = function(v)
									bI.spinSpeed = _tn(v) or 20
								end,
							})
							cU(cZ, "CharacterRotation", {
								Text = "Character Rotation",
								Description = "Turns your character without moving the camera",
								Default = _F,
								Callback = function(v)
									M5.CharacterRotation = v
								end,
							})
							cV(cZ, "RotationSpeed", {
								Text = "Rotation Speed (deg/s)",
								Default = 180,
								Min = 30,
								Max = 720,
								Decimals = 0,
								Callback = function(v)
									M5.RotationSpeed = _tn(v) or 180
								end,
							})
							local c0 = cW(cZ, "FlingTarget", {
								Text = "Fling Target",
								Values = cF(),
								Default = "-- None --",
								Callback = function(v)
									bI.FlingTarget = v
								end,
							})
							local c1 = cW(cZ, "PlayerTeleportTarget", {
								Text = "Target Player",
								Values = cF(),
								Default = "-- None --",
								Callback = function(v)
									M5.SelectedPlayerTP = v
								end,
							})
							cZ:AddButton({
								Text = "Refresh Player Lists",
								Func = function()
									local c2 = cF()
									if c0 and type(c0.SetValues) == "function" then
										c0:SetValues(c2)
									end
									if c1 and type(c1.SetValues) == "function" then
										c1:SetValues(c2)
									end
									ck("Players", "Refreshed player lists", 2, "Info")
								end,
							})
							cZ:AddButton({
								Text = "Teleport to Player",
								Func = function()
									cM.teleportToPlayer(M5.SelectedPlayerTP, _F)
								end,
							})
							cZ:AddButton({
								Text = "Teleport Behind Player",
								Func = function()
									cM.teleportToPlayer(M5.SelectedPlayerTP, _T)
								end,
							})
						end
						if bH.World and type(bH.World.AddGroupbox) == "function" then
							local cZ = bH.World:AddGroupbox("World Filters, Lighting & Guard", "sun")
							cU(cZ, "VFXColorEnabled", {
								Text = "Enable VFX Color Changer",
								Description = "Applies custom VFX color to character abilities",
								Default = _F,
								Callback = function(v)
									cO.syncVfxColorChanger(v)
								end,
							})
							cU(cZ, "FOVChanger", {
								Text = "Enable FOV Changer",
								Default = _F,
								Callback = function(v)
									bI.FOVChanger = v
									if not v then
										local c0 = co()
										if c0 and bI.OrigFOV then
											c0.FieldOfView = bI.OrigFOV
										end
									end
								end,
							})
							cU(cZ, "FullBright", {
								Text = "FullBright",
								Default = _F,
								Callback = function(v)
									M5.FullBright = v
									if v then
										cO.syncLightingOverrides()
									else
										cO.applySkyboxTheme(bI.ShaderPreset or "Default")
									end
								end,
							})
							cU(cZ, "UseCustomLightingTime", {
								Text = "Override Brightness & Time",
								Default = _F,
								Callback = function(v)
									M5.UseCustomLightingTime = v
									if v then
										cO.syncLightingOverrides()
									else
										cO.applySkyboxTheme(bI.ShaderPreset or "Default")
									end
								end,
							})
							cV(cZ, "LightingBrightness", {
								Text = "Lighting Brightness",
								Default = 2,
								Min = 0,
								Max = 8,
								Decimals = 1,
								Callback = function(v)
									M5.LightingBrightness = _tn(v) or 2
									if M5.UseCustomLightingTime then
										cO.syncLightingOverrides()
									end
								end,
							})
							cV(cZ, "LightingClockTime", {
								Text = "Clock Time",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									M5.LightingClockTime = _tn(v) or 14
									if M5.UseCustomLightingTime then
										cO.syncLightingOverrides()
									end
								end,
							})
							cU(cZ, "ColorCorrectionEnabled", {
								Text = "Custom ColorCorrection",
								Default = _F,
								Callback = function(v)
									M5.ColorCorrectionEnabled = v
									cO.syncColorCorrection()
								end,
							})
							cV(cZ, "CCSaturation", {
								Text = "CC Saturation",
								Default = 0.15,
								Min = -1,
								Max = 2,
								Decimals = 2,
								Callback = function(v)
									M5.CCSaturation = _tn(v) or 0.15
									cO.syncColorCorrection()
								end,
							})
							cV(cZ, "CCContrast", {
								Text = "CC Contrast",
								Default = 0.08,
								Min = -1,
								Max = 2,
								Decimals = 2,
								Callback = function(v)
									M5.CCContrast = _tn(v) or 0.08
									cO.syncColorCorrection()
								end,
							})
							cY(cZ, "CCTintColor", {
								Text = "CC Tint Color",
								Default = _cr(255, 255, 255),
								Callback = function(c)
									M5.CCTintColor = c
									cO.syncColorCorrection()
								end,
							})
							cU(cZ, "SceneryParticleFilter", {
								Text = "Scenery Particle Filter",
								Description = "Hides workspace ParticleEmitters, Trails, Fire & Smoke",
								Default = _F,
								Callback = function(v)
									cO.syncSceneryParticleFilter(v)
								end,
							})
							cU(cZ, "MapGeometryCleaner", {
								Text = "Map Geometry Cleaner",
								Description = "Forces SmoothPlastic and disables shadows on map geometry",
								Default = _F,
								Callback = function(v)
									M5.MapGeometryCleaner = v
									cO.syncMapGeometryCleaner()
								end,
							})
							cU(cZ, "ClearDecals", {
								Text = "Clear Decals & Textures",
								Default = _F,
								Callback = function(v)
									M5.ClearDecals = v
									cO.syncMapGeometryCleaner()
								end,
							})
							cU(cZ, "RemoveFoliage", {
								Text = "Remove Foliage",
								Default = _F,
								Callback = function(v)
									M5.RemoveFoliage = v
									cO.syncMapGeometryCleaner()
								end,
							})
							cU(cZ, "VoidBoundaryGuard", {
								Text = "Void Boundary Guard",
								Description = "Teleports back to last safe spot if falling below map void",
								Default = _F,
								Callback = function(v)
									M5.VoidBoundaryGuard = v
								end,
							})
							cV(cZ, "VoidFloorY", {
								Text = "Void Floor Y",
								Default = -120,
								Min = -500,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									M5.VoidFloorY = _tn(v) or -120
								end,
							})
							cW(cZ, "FrameRatePreset", {
								Text = "Frame-Rate Preset",
								Values = { "Default", "30 FPS", "60 FPS", "120 FPS", "144 FPS", "240 FPS", "Unlimited" },
								Default = "Default",
								Callback = function(v)
									cO.applyFpsPreset(v)
								end,
							})
							cZ:AddButton({
								Text = "Save Current Spot",
								Func = function()
									cM.saveSpot()
								end,
							})
							cZ:AddButton({
								Text = "Return to Saved Spot",
								Func = function()
									cM.returnToSavedSpot()
								end,
							})
						end
						if bH.Animations and type(bH.Animations.AddGroupbox) == "function" then
							local cZ = bH.Animations:AddGroupbox("Animation Previewer & Overhead", "play")
							cX(cZ, "AnimPreviewId", {
								Text = "Preview Animation ID",
								Default = "",
								Placeholder = "e.g. 10479335397",
								Callback = function(v)
									M5.AnimPreviewId = v
								end,
							})
							cV(cZ, "AnimPreviewSpeed", {
								Text = "Preview Speed",
								Default = 1.1,
								Min = 0.2,
								Max = 3.0,
								Decimals = 1,
								Callback = function(v)
									M5.AnimPreviewSpeed = _tn(v) or 1.1
								end,
							})
							cZ:AddButton({
								Text = "Play Preview Animation",
								Func = function()
									cR.playAnimationById(M5.AnimPreviewId, M5.AnimPreviewSpeed)
								end,
							})
							cZ:AddButton({
								Text = "Stop All Animations (Clean)",
								Func = function()
									cR.stopAllPlayingAnimations()
								end,
							})
							cU(cZ, "ShowCharacterOverhead", {
								Text = "Show Character Over Head",
								Description = "Shows each player's character over their head",
								Default = _F,
								Callback = function(v)
									M5.ShowCharacterOverhead = v
									cR.syncOverheadCharacterIcons()
									ck("Show Character", v and "Show Character enabled" or "Show Character disabled", 2)
								end,
							})
						end
						if bH.ESP and type(bH.ESP.AddGroupbox) == "function" then
							local cZ = bH.ESP:AddGroupbox("ESP Details & HUD Displays", "layers")
							cU(cZ, "ESPBoxes", {
								Text = "ESP Boxes",
								Default = _T,
								Callback = function(v)
									M5.ESPBoxes = v
								end,
							})
							cW(cZ, "ESPBoxStyle", {
								Text = "Box Style",
								Values = { "Corner", "2D" },
								Default = "Corner",
								Callback = function(v)
									M5.ESPBoxStyle = v
								end,
							})
							cU(cZ, "ESPFilled", {
								Text = "Filled Box",
								Default = _F,
								Callback = function(v)
									M5.ESPFilled = v
								end,
							})
							cU(cZ, "ESPChams", {
								Text = "ESP Chams",
								Default = _T,
								Callback = function(v)
									M5.ESPChams = v
								end,
							})
							cU(cZ, "ESPShowName", {
								Text = "Show Name",
								Default = _T,
								Callback = function(v)
									M5.ESPShowName = v
								end,
							})
							cU(cZ, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									M5.ESPShowDist = v
								end,
							})
							cU(cZ, "ESPHealthText", {
								Text = "Numeric Health",
								Default = _T,
								Callback = function(v)
									M5.ESPHealthText = v
								end,
							})
							cU(cZ, "ESPShowWeapon", {
								Text = "Show Held Tool",
								Default = _F,
								Callback = function(v)
									M5.ESPShowWeapon = v
								end,
							})
							cU(cZ, "ESPShowFlags", {
								Text = "Show State Flags",
								Default = _T,
								Callback = function(v)
									M5.ESPShowFlags = v
								end,
							})
							cU(cZ, "ESPDummy", {
								Text = "Weakest Dummy ESP",
								Default = _F,
								Callback = function(v)
									cP:SyncDummyBox(v)
								end,
							})
							cV(cZ, "ESPMaxDistance", {
								Text = "ESP Max Distance",
								Description = "How far ESP shows",
								Default = 1500,
								Min = 100,
								Max = 5000,
								Decimals = 0,
								Callback = function(v)
									M5.ESPMaxDistance = _tn(v) or 1500
								end,
							})
							cW(cZ, "EspFont", {
								Text = "ESP Font",
								Description = "The font ESP text is written in",
								Values = {
									"JetBrains Mono",
									"Roboto",
									"Ubuntu Mono",
									"Space Mono",
									"Gotham",
									"Builder Sans",
								},
								Default = "JetBrains Mono",
								Callback = function(v)
									cP:SetFontByName(v)
								end,
							})
							cU(cZ, "SkillCooldownHUD", {
								Text = "Skill Cooldown Display",
								Default = _F,
								Callback = function(v)
									M5.SkillCooldownHUD = v
									cR.stepSkillCooldownHUD()
								end,
							})
							cU(cZ, "AwakeningHUD", {
								Text = "Awakening Indicator",
								Default = _F,
								Callback = function(v)
									M5.AwakeningHUD = v
									cR.stepAwakeningHUD()
								end,
							})
							cU(cZ, "AvatarCardHUD", {
								Text = "Avatar Card Overlay",
								Default = _F,
								Callback = function(v)
									M5.AvatarCardHUD = v
									cR.stepAvatarCardHUD()
								end,
							})
							cU(cZ, "CustomBadges", {
								Text = "Custom Overhead Badge",
								Default = _F,
								Callback = function(v)
									M5.CustomBadges = v
									cR.syncCustomBadges()
								end,
							})
							cX(cZ, "CustomBadgeText", {
								Text = "Badge Text",
								Default = "KATALYST",
								Placeholder = "Badge label...",
								Callback = function(v)
									M5.CustomBadgeText = v
									cR.syncCustomBadges()
								end,
							})
							cY(cZ, "CustomBadgeColor", {
								Text = "Badge Color",
								Default = _cr(0, 210, 255),
								Callback = function(c)
									M5.CustomBadgeColor = c
									cR.syncCustomBadges()
								end,
							})
							cZ:AddButton({
								Text = "Refresh ESP Players",
								Func = function()
									cP:RefreshPlayers()
									if
										bF
										and bF.Options
										and bF.Options.ESPTarget
										and type(bF.Options.ESPTarget.SetValues) == "function"
									then
										bF.Options.ESPTarget:SetValues(cF())
									end
									ck("ESP", "Refreshed player list", 2, "Info")
								end,
							})
						end
						if bH.Options and type(bH.Options.AddGroupbox) == "function" then
							local cZ = bH.Options:AddGroupbox("Staff Checker & Server Browser", "shield-alert")
							cU(cZ, "IdleKeepAlive", {
								Text = "Idle Keep-Alive",
								Description = "Periodic anti-idle VirtualUser pulse every 4 minutes",
								Default = _F,
								Callback = function(v)
									M5.IdleKeepAlive = v
									if v then
										cS.pulseIdleKeepAlive()
									end
								end,
							})
							cU(cZ, "StaffChecker", {
								Text = "Staff Checker",
								Description = "Alerts when a developer, admin, or moderator is in your server",
								Default = _F,
								Callback = function(v)
									M5.StaffChecker = v
									if v then
										local c0 = cS.scanAllPlayersForStaff()
										if c0 == 0 then
											ck("Staff Checker", "No staff detected in current server", 2, "Success")
										end
									end
								end,
							})
							cU(cZ, "StaffAutoHop", {
								Text = "Auto Hop on Staff",
								Default = _F,
								Callback = function(v)
									M5.StaffAutoHop = v
								end,
							})
							local c0 = cW(cZ, "ServerBrowserList", {
								Text = "Public Servers",
								Values = M5.ServerListLabels,
								Default = M5.ServerListLabels[1],
								Callback = function(v)
									for _, c1 in _ip(M5.ServerListCache or {}) do
										if c1.label == v then
											M5.SelectedServerId = c1.id
											break
										end
									end
								end,
							})
							cZ:AddButton({
								Text = "Refresh Servers",
								Func = function()
									cS.fetchServerList()
									if c0 and type(c0.SetValues) == "function" then
										c0:SetValues(M5.ServerListLabels)
									end
									ck(
										"Server Browser",
										"Fetched " .. _ts(#(M5.ServerListCache or {})) .. " servers",
										2,
										"Info"
									)
								end,
							})
							cZ:AddButton({
								Text = "Join Selected Server",
								Func = function()
									local c1 = bF
										and bF.Options
										and bF.Options.ServerBrowserList
										and bF.Options.ServerBrowserList.Value
									cS.joinSelectedServer(c1)
								end,
							})
							cZ:AddButton({
								Text = "Rejoin Server",
								Func = function()
									cS.rejoinCurrentServer()
								end,
							})
							cZ:AddButton({
								Text = "Copy Place ID",
								Func = function()
									cS.copyPlaceId()
								end,
							})
						end
						_tin(S.StepHooks, {
							name = "Module05:MovementStep",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								cM.stepFlight(dt)
								cM.stepSelfNoClip()
								cM.stepWalkAndJump()
								cM.stepRotation(dt)
								cM.stepFling()
								cM.stepVoidBoundaryGuard()
							end,
						})
						do
							local cZ = 0
							_tin(S.StepHooks, {
								name = "Module05:WorldHudServerStep",
								fn = function(dt)
									if S.Unloaded then
										return
									end
									cO.stepFpsMonitor(dt)
									cS.stepHopTimer(dt)
									cS.stepIdleKeepAlive()
									cZ += (_tn(dt) or 0)
									if cZ >= 0.2 then
										cZ = 0
										cQ.stepIndicators()
										cR.syncOverheadCharacterIcons()
										cR.syncCustomBadges()
										cR.stepSkillCooldownHUD()
										cR.stepAwakeningHUD()
										cR.stepAvatarCardHUD()
									end
								end,
							})
						end
						_tin(S.RenderHooks, {
							name = "Module05:EspRender",
							fn = function()
								if S.Unloaded then
									return
								end
								cP:StepRender()
							end,
						})
						_tin(S.RenderHooks, {
							name = "Module05:CameraAndStretchRender",
							fn = function()
								if S.Unloaded then
									return
								end
								cO.stepCameraAndStretch()
							end,
						})
						_tin(S.UnloadHooks, function()
							cM.cleanupAll()
							cO.cleanupAll()
							cP:ClearAll()
							cQ.cleanupAll()
							cR.cleanupAll()
							cS.cleanupAll()
							for i = #cz, 1, -1 do
								local c = cz[i]
								cz[i] = nil
								if c and type(c.Disconnect) == "function" then
									_pc(c.Disconnect, c)
								end
							end
							for i = #cB, 1, -1 do
								local d = cB[i]
								cB[i] = nil
								cy(d)
							end
							for i = #cA, 1, -1 do
								local cZ = cA[i]
								cA[i] = nil
								ct(cZ)
							end
						end)
					end
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
		do
			local bD = (function()
				return function(bE)
					local bF = bE.Library
					local bG = bE.Window
					local S = bE.S
					local bH = bE.State
					local bI = bE.Conns
					local bJ = bE.Helpers
					local bK = bE.RunService
					local bL = bE.LocalPlayer
					local bM = bE.safeCall
					local bN = bE.clearConn
					local bO = bE.CLEAN_SLUG
					if bL then
						if bL.Character then
							bM("InitCharHook", bJ.hookCharacterAnimations, bL.Character)
						end
						bI.CharAddedAnim = bL.CharacterAdded:Connect(function(ch)
							bM("CharAddedAnim", bJ.hookCharacterAnimations, ch)
						end)
					end
					if bK then
						bI.ModularHeartbeat = bK.Heartbeat:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bP in _ip(S.StepHooks) do
								bM(bP.name or ("StepHook_" .. _ts(i)), bP.fn, dt)
							end
						end)
						bI.ModularRender = bK.RenderStepped:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bP in _ip(S.RenderHooks) do
								bM(bP.name or ("RenderHook_" .. _ts(i)), bP.fn, dt)
							end
						end)
					end
					bF:OnUnload(function()
						S.Unloaded = _T
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						for k in _pr(bH) do
							if type(bH[k]) == "boolean" and k ~= "NamecallHooked" and k ~= "NewIndexHooked" then
								bH[k] = _F
							end
						end
						for bP in _pr(bI) do
							bN(bP)
						end
						bJ.restoreAllState()
					end)
					bF:CreateSettingsTab(bG)
					bF:TryAutoload("KatalystHub_" .. bO)
				end
			end)()
			if type(bD) == "function" then
				bD(bC)
			end
		end
	end
end
