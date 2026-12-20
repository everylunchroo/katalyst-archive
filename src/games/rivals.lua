return function()
	return function(CTX)
		local z = {
			Players = game:GetService("Players"),
			ReplicatedStorage = game:GetService("ReplicatedStorage"),
			RunService = game:GetService("RunService"),
			UserInputService = game:GetService("UserInputService"),
			Lighting = game:GetService("Lighting"),
			SoundService = game:GetService("SoundService"),
			Workspace = game:GetService("Workspace"),
			TweenService = game:GetService("TweenService"),
			TeleportService = game:GetService("TeleportService"),
			HttpService = game:GetService("HttpService"),
			TextService = game:GetService("TextService"),
			CoreGui = game:GetService("CoreGui"),
			VirtualUser = game:GetService("VirtualUser"),
			StarterGui = game:GetService("StarterGui"),
			Stats = game:GetService("Stats"),
		}
		local A = z.Players.LocalPlayer
		local B = CTX.ZeroUI()
		local C = {
			Unloaded = _F,
			Connections = {},
			Threads = {},
			WarnedTags = {},
			Drawings = {},
			InjectedInstances = {},
			Hooks = {},
			OrigWeaponFields = {},
			OrigPartProps = {},
			OrigChams = {},
			OrigLighting = nil,
			OrigCameraFov = nil,
			OrigVisualCleaners = {},
			OrigIdledConnections = {},
			HitboxNames = { "Head", "UpperTorso", "HumanoidRootPart", "LowerTorso" },
			DetectedHackers = {},
			DetectedMods = {},
			PlayerLastHealth = {},
			PlayerLastPos = {},
			SelectedTarget = nil,
			TargetLockPlayer = nil,
			Recorder = { Recording = _F, Playing = _F, Frames = {}, PlayIndex = 1, Routes = {} },
			SpoofMap = {},
			LastShotAt = 0,
			LastFlickAt = 0,
			LastRageReposition = 0,
			LastTriggerAt = 0,
			LastAutoQueueAt = 0,
			LastAutoVoteAt = 0,
			LastAutoLoadoutAt = 0,
			LastHopTimerAt = os.clock(),
			SpinAngle = 0,
			RageFrameCounter = 0,
		}
		local function D(E, fn, ...)
			if type(fn) ~= "function" then
				return _F, "not a function"
			end
			local F = table.pack(_pc(fn, ...))
			if not F[1] then
				if not C.WarnedTags[E] then
					C.WarnedTags[E] = _T
					warn(("[KatalystHub:RIVALS] %s failed: %s"):format(_ts(E), _ts(F[2])))
				end
				return _F, F[2]
			end
			return _T, table.unpack(F, 2, F.n)
		end
		local function E(F)
			if F then
				_tin(C.Connections, F)
			end
			return F
		end
		local function F(G)
			if G then
				_tin(C.InjectedInstances, G)
			end
			return G
		end
		local G = {}
		do
			local H = (type(getgenv) == "function" and getgenv()) or _G
			local I = type(debug) == "table" and debug or {}
			G.HookMeta = type(hookmetamethod) == "function" and hookmetamethod or nil
			G.HookFunc = type(hookfunction) == "function" and hookfunction
				or (type(replaceclosure) == "function" and replaceclosure or nil)
			G.GetRawMT = type(getrawmetatable) == "function" and getrawmetatable or I.getmetatable
			G.SetReadonly = type(setreadonly) == "function" and setreadonly or nil
			G.IsReadonly = type(isreadonly) == "function" and isreadonly or nil
			G.NewCClosure = type(newcclosure) == "function" and newcclosure or function(f)
				return f
			end
			G.GetNamecall = type(getnamecallmethod) == "function" and getnamecallmethod or nil
			G.CheckCaller = type(checkcaller) == "function" and checkcaller or function()
				return _F
			end
			G.GetGC = type(getgc) == "function" and getgc or nil
			G.FilterGC = type(filtergc) == "function" and filtergc or nil
			G.GetConnections = type(getconnections) == "function" and getconnections or nil
			G.GetConstants = type(getconstants) == "function" and getconstants or I.getconstants
			G.SetConstant = type(setconstant) == "function" and setconstant or I.setconstant
			G.GetUpvalues = type(getupvalues) == "function" and getupvalues or I.getupvalues
			G.SetupValue = type(setupvalue) == "function" and setupvalue or I.setupvalue
			G.Drawing = type(Drawing) == "table" and Drawing or (type(H.Drawing) == "table" and H.Drawing or nil)
			G.FireSignal = type(firesignal) == "function" and firesignal or nil
			G.FireTouch = type(firetouchinterest) == "function" and firetouchinterest or nil
			G.SetHidden = type(sethiddenproperty) == "function" and sethiddenproperty or nil
			G.GetHui = type(gethui) == "function" and gethui or nil
			G.SetClipboard = type(setclipboard) == "function" and setclipboard
				or (type(toclipboard) == "function" and toclipboard or nil)
			G.Request = type(request) == "function" and request
				or (type(http_request) == "function" and http_request)
				or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
				or nil
			G.IsFile = type(isfile) == "function" and isfile or nil
			G.ReadFile = type(readfile) == "function" and readfile or nil
			G.WriteFile = type(writefile) == "function" and writefile or nil
			G.MakeFolder = type(makefolder) == "function" and makefolder or nil
			G.IsFolder = type(isfolder) == "function" and isfolder or nil
			G.DelFile = type(delfile) == "function" and delfile or nil
			G.ListFiles = type(listfiles) == "function" and listfiles or nil
			G.Mouse1Press = type(mouse1press) == "function" and mouse1press or nil
			G.Mouse1Release = type(mouse1release) == "function" and mouse1release or nil
			G.Mouse1Click = type(mouse1click) == "function" and mouse1click or nil
			G.MouseMoveRel = type(mousemoverel) == "function" and mousemoverel or nil
			G.QueueOnTeleport = type(queue_on_teleport) == "function" and queue_on_teleport
				or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
				or nil
		end
		local H = {
			MenuIcon = "rbxassetid://106205298246017",
			SettingsIcon = "rbxassetid://106205298246017",
			MenuAuditToken = "10620529824601",
			PixelFontId = "rbxassetid://12187365364",
			ReticleIcon = "rbxassetid://14543275895",
			DefaultCrosshair = "rbxassetid://89204837120267",
			BulletTracers = {
				Plain = "",
				Beam = "rbxassetid://12781852245",
				Lightning = "rbxassetid://446111271",
				Trail = "rbxassetid://1274380363",
				Heartrate = "rbxassetid://1274380363",
				Chain = "rbxassetid://12781852245",
				Glitch = "rbxassetid://8089467613",
				Swirl = "rbxassetid://5638168605",
			},
			HitSounds = {
				["Quake Hitsound"] = "rbxassetid://187712111",
				["Bell"] = "rbxassetid://160432334",
				["Rust"] = "rbxassetid://5043539486",
				["Skeet"] = "rbxassetid://5447626464",
				["Neverlose"] = "rbxassetid://8726881116",
			},
			WeatherTextures = {
				Smoke = "rbxasset://textures/particles/smoke_main.dds",
				Sparkles = "rbxasset://textures/particles/sparkles_main.dds",
				Moon = "rbxasset://sky/moon.jpg",
			},
			Skyboxes = {
				Default = nil,
				PurpleSpace = {
					SkyboxBk = "rbxassetid://11333964303",
					SkyboxDn = "rbxassetid://11333967970",
					SkyboxFt = "rbxassetid://11333969768",
					SkyboxLf = "rbxassetid://11333971332",
					SkyboxRt = "rbxassetid://11333973069",
					SkyboxUp = "rbxassetid://11333982864",
				},
				BlueSpace = {
					SkyboxBk = "rbxassetid://11427769401",
					SkyboxDn = "rbxassetid://11427770685",
					SkyboxFt = "rbxassetid://11427771954",
					SkyboxLf = "rbxassetid://11427769401",
					SkyboxRt = "rbxassetid://11427770685",
					SkyboxUp = "rbxassetid://11427771954",
				},
			},
			UiBadges = {
				Tab = "rbxassetid://104400530594543",
				Combat = "rbxassetid://104560113223878",
				Visuals = "rbxassetid://107604297971776",
				Misc = "rbxassetid://108406529909981",
			},
		}
		do
			local I, J = _pc(function()
				return Font.new(H.PixelFontId, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
			end)
			H.CustomFont = I and J or nil
		end
		local I = {
			Aimbot = {
				Enabled = _F,
				Mode = "Hold",
				FOV = 160,
				ShowFOV = _T,
				FOVColor = _cr(160, 140, 255),
				AimSpeed = 35,
				LookAlignSpeed = 50,
				Prediction = _F,
				PredictionFactor = 0.14,
				Hitbox = "Head",
				HeadChance = 70,
				TeamCheck = _T,
				VisibleCheck = _T,
				WithinFov = _T,
				NotShielded = _T,
				NotDeflecting = _T,
				NotReloading = _F,
				ScopedIn = _F,
				PrioritizeHackers = _T,
			},
			TargetLock = { Enabled = _F, AutoLock = _F, ShowIndicator = _T, Color = _cr(255, 85, 85) },
			SilentAim = {
				Enabled = _F,
				ActivationChance = 100,
				FOV = 220,
				ShowFOV = _F,
				FOVColor = _cr(255, 105, 180),
				Hitbox = "Head",
				HeadChance = 80,
				TeamCheck = _T,
				VisibleCheck = _T,
				NotShielded = _T,
				NotDeflecting = _T,
				Wallbang = _F,
				Manipulate = "Off",
				ShowIndicator = _T,
				PrioritizeHackers = _T,
			},
			Triggerbot = { Enabled = _F, ShotDelay = 20, Cooldown = 75, TeamCheck = _T, VisibleCheck = _T, HeadOnly = _F },
			Flickbot = {
				Enabled = _F,
				AutoShoot = _T,
				ShotDelay = 0,
				Cooldown = 250,
				FlickDuration = 110,
				Curvature = 12,
				Humanness = 30,
				FOV = 300,
				TeamCheck = _T,
				VisibleCheck = _T,
			},
			Ragebot = {
				Enabled = _F,
				Stability = 0.15,
				ShootFrames = 1,
				PrioritizeHackers = _T,
				UtilizeHealthLead = _T,
				AntiKatana = _T,
				PrimaryEnabled = _T,
				SecondaryEnabled = _T,
				MeleeEnabled = _F,
				WeaponPriority = "Primary > Secondary > Melee",
				OnEmpty = "SwapOrReload",
				EvasionMode = "Off",
				AnchorFromCharacter = _T,
				BaseRadius = 100,
				RadiusRandomFactor = 0.5,
				DepthForward = 0,
				DepthUp = 18,
				RepositionInterval = 0.3,
				TranslocateOffset = 12,
			},
			ItemModifiers = {
				NoSpread = _F,
				RecoilEnabled = _F,
				RecoilReduction = 75,
				FireCooldownEnabled = _F,
				FireCooldown = 25,
				AimCooldownEnabled = _F,
				AimCooldown = 25,
				AimSpeedEnabled = _F,
				AimSpeed = 300,
				MeleeCooldownEnabled = _F,
				MeleeCooldown = 25,
				DashCooldownEnabled = _F,
				DashCooldown = 25,
				ExtendMeleeRange = _F,
				MeleeRange = 2.0,
				AutomaticWeapon = _F,
				AlwaysBackstab = _F,
				InfiniteDoubleJumps = _F,
				GrenadeImpact = _F,
				RemoveGrenadeFuse = _F,
				NoMotion = _F,
				NoCameraShake = _F,
				NoCameraSway = _F,
				NoShootAnimation = _F,
				NoSprintAnimation = _F,
				NoEquipAnimation = _F,
				NoReloadAnimation = _F,
			},
			PlayerHit = {
				SoundEnabled = _F,
				DisableGameSound = _F,
				SoundPreset = "Quake Hitsound",
				CustomSoundId = "",
				Volume = 1.0,
				Pitch = 1.0,
				NotifyEnabled = _F,
				NotifyTemplate = "Hit %DNAME% (%NAME%) for %DMG% in %PART%",
				ChamsEnabled = _F,
				ChamsColor = _cr(255, 80, 80),
				ChamsTransparency = 0.35,
				ChamsDuration = 0.6,
				FlashEnabled = _F,
				FlashColor = _cr(255, 255, 255),
				FlashDuration = 0.18,
			},
			PlayerElimination = {
				SoundEnabled = _F,
				SoundPreset = "Bell",
				Volume = 1.0,
				NotifyEnabled = _F,
				NotifyTemplate = "Eliminated %DNAME% (%NAME%)",
				ChamsEnabled = _F,
				ChamsColor = _cr(255, 215, 0),
				ChamsDuration = 1.2,
				KillFlashEnabled = _F,
				KillFlashColor = _cr(160, 120, 255),
				KillFlashDuration = 0.25,
			},
			Esp = {
				EnemyEnabled = _F,
				TeamEnabled = _F,
				Box = _T,
				Name = _T,
				DisplayedName = _T,
				Health = _T,
				Distance = _T,
				Weapon = _T,
				Skeleton = _F,
				HeadMarker = _F,
				Tracer = _F,
				MaxDistance = 1200,
				TextSize = 14,
				Font = "KatalystHub Pixel",
				EnemyColor = _cr(255, 75, 95),
				TeamColor = _cr(85, 195, 255),
			},
			Chams = {
				CharacterEnabled = _F,
				CharacterMaterial = "Ghost",
				CharacterColor = _cr(140, 120, 255),
				CharacterTransparency = 0.35,
				StripTextures = _F,
				ArmsEnabled = _F,
				ArmsMaterial = "Ghost",
				ArmsColor = _cr(140, 120, 255),
				ItemEnabled = _F,
				ItemMaterial = "Flat",
				ItemColor = _cr(255, 175, 90),
				ViewModelOffsetEnabled = _F,
				OffsetX = 0,
				OffsetY = 0,
				OffsetZ = 0,
				OffsetPitch = 0,
				OffsetYaw = 0,
				OffsetRoll = 0,
				ArmsHighlight = _F,
				ArmsHighlightColor = _cr(140, 120, 255),
				ItemHighlight = _F,
				ItemHighlightColor = _cr(255, 175, 90),
				ArmsWireframe = _F,
				ItemWireframe = _F,
				WireframeWidth = 0.03,
			},
			VisualCleaners = {
				HideADSVignette = _F,
				HideScopeOverlay = _F,
				HideScopeReticle = _F,
				HideMuzzleFlash = _F,
				HideHitmarker = _F,
				HideGameTracers = _F,
			},
			BulletTracers = {
				Enabled = _F,
				Style = "Beam",
				Color = _cr(155, 125, 255),
				Width = 0.35,
				Lifetime = 1.1,
				FadeTime = 0.4,
				TextureLength = 2.0,
				TextureSpeed = 2.5,
				Emission = 1.0,
				Glow = _T,
			},
			SoundVisualizer = {
				Enabled = _F,
				Filter = "Enemy",
				Footsteps = _T,
				Other = _T,
				MinVolume = 0.05,
				Range = 220,
				Color = _cr(255, 210, 90),
			},
			Camera = {
				FovEnabled = _F,
				Fov = 90,
				ThirdPerson = _F,
				ThirdPersonDistance = 10,
				StretchedEnabled = _F,
				StretchedY = 0.78,
				MotionBlurEnabled = _F,
				MotionBlurSize = 12,
			},
			CustomCrosshair = {
				Enabled = _F,
				Style = "Lines",
				Outline = _T,
				Color = _cr(255, 255, 255),
				Length = 10,
				Thickness = 2,
				Gap = 5,
				DynamicSpread = _F,
				RotationEnabled = _F,
				RotationSpeed = 90,
				Animation = "None",
				ImagePreset = "Default",
				CustomImageUrl = "",
				TextContent = "+",
			},
			Lighting = {
				Override = _F,
				Ambient = _cr(125, 115, 165),
				OutdoorAmbient = _cr(125, 125, 150),
				ColorShiftTop = _cr(200, 180, 255),
				ColorShiftBottom = _cr(70, 60, 100),
				GlobalShadows = _T,
				ClockTime = 14,
				Exposure = 0,
				CCEnabled = _F,
				Saturation = 0,
				Brightness = 0,
				SunRaysEnabled = _F,
				SunIntensity = 0.12,
				SunSpread = 0.6,
				AtmosphereEnabled = _F,
				AtmoDensity = 0.35,
				AtmoOffset = 0.25,
				AtmoGlare = 0,
				AtmoHaze = 1.2,
			},
			SkyWeather = {
				Skybox = "Default",
				AmbientSoundEnabled = _F,
				AmbientVolume = 0.35,
				Weather = "None",
				LightningEnabled = _F,
				LightningColor = _cr(185, 165, 255),
				LightningThickness = 2.2,
				ThunderVolume = 0.7,
			},
			Movement = {
				WalkSpeedEnabled = _F,
				WalkSpeed = 16,
				JumpPowerEnabled = _F,
				JumpPower = 50,
				HighJumpEnabled = _F,
				HighJumpBoost = 120,
				FlyEnabled = _F,
				FlySpeed = 75,
				NoclipEnabled = _F,
				SpinBotEnabled = _F,
				SpinSpeed = 24,
				SpinPitch = "Off",
				AntiVoid = _F,
			},
			Recorder = { RouteName = "ArenaRoute", SelectedRoute = "", Loop = _F },
			Cosmetics = {
				UnlockAll = _F,
				WrapPreset = "Default",
				InvertedWrap = _F,
				FinisherPreset = "Default",
				RankCharm = "None",
				EmoteName = "Default",
			},
			Automation = {
				AutoQueue = _F,
				QueueMode = "1v1",
				AutoVote = _F,
				PreferredMap = "Arena",
				AutoBan = _F,
				BanWeapon = "Katana",
				AutoLoadout = _F,
				PrimaryWeapon = "Assault Rifle",
				SecondaryWeapon = "Revolver",
				MeleeWeapon = "Scythe",
				UtilityWeapon = "Molotov",
				AutoRespawn = _F,
				AutoPickupDrops = _F,
				SubspaceTripmines = _F,
				AntiAfk = _T,
				AntiKick = _F,
			},
			Detectors = { HackerDetector = _F, ModDetector = _T, ModAction = "Notify" },
			Spoofer = {
				PlayerSpoof = _F,
				SpoofLocalName = "ZeroPlayer",
				SpoofLocalDisplay = "KatalystHub",
				SpoofOthers = _F,
				DeviceSpoof = _F,
				DeviceType = "PC",
			},
			ServerHop = { Mode = "Random", MinPlayers = 1, MaxPlayers = 12, AutoHopMinutes = 0 },
		}
		local J = { Remotes = {}, Modules = {}, AttemptedRequire = {} }
		do
			local function K(M, N)
				if not M then
					return nil
				end
				local O = M:FindFirstChild(N)
				if O then
					return O
				end
				for _, P in _ip(M:GetDescendants()) do
					if P.Name == N then
						return P
					end
				end
				return nil
			end
			local function M(N)
				if not N or not N:IsA("ModuleScript") then
					return nil
				end
				if J.Modules[N.Name] ~= nil then
					return J.Modules[N.Name]
				end
				if J.AttemptedRequire[N] then
					return nil
				end
				J.AttemptedRequire[N] = _T
				local ok, O = _pc(require, N)
				if ok and O ~= nil then
					J.Modules[N.Name] = O
					return O
				end
				return nil
			end
			local N = {
				"UseItemRemote",
				"PickWeaponsRemote",
				"RespawnNowRemote",
				"UpdateStateRemote",
				"UpdateCameraRotationRemote",
				"VoteEvent",
				"DoubleJumpRequest",
				"ShootingRangeTrashItemsEvent",
				"RequestBinding",
				"RequestProfileFunction",
				"QuickAttackFunction",
				"UseEmote",
				"EquipEmote",
			}
			local O = {
				"FighterController",
				"MechanicsController",
				"CameraController",
				"DuelController",
				"EmoteController",
				"CosmeticLibrary",
				"DuelLibrary",
				"SeasonLibrary",
				"EnumLibrary",
				"ClientFighter",
				"ClientFighterCharacter",
				"ClientFighterCharacterJoints",
				"ClientFighterCharacterVisibility",
				"ClientItem",
				"ClientViewModel",
				"ItemBehaviors",
				"JumpPads",
				"WrapTextures",
			}
			function J:Refresh()
				local rs = z.ReplicatedStorage
				local P = rs:FindFirstChild("Remotes")
				local Q = rs:FindFirstChild("Misc")
				local R = Q and Q:FindFirstChild("Remotes") or nil
				for _, T in _ip(N) do
					if not self.Remotes[T] or not self.Remotes[T].Parent then
						self.Remotes[T] = (P and K(P, T)) or (R and K(R, T)) or K(rs, T)
					end
				end
				local T = A and A:FindFirstChild("PlayerScripts")
				local U = {
					rs:FindFirstChild("Controllers"),
					rs:FindFirstChild("Modules"),
					T and T:FindFirstChild("Modules") or nil,
					T and T:FindFirstChild("Controllers") or nil,
					T and T:FindFirstChild("Assets") or nil,
				}
				for _, V in _ip(O) do
					if not self.Modules[V] then
						for _, W in _ip(U) do
							if W then
								local X = K(W, V)
								if X and X:IsA("ModuleScript") then
									local Y = M(X)
									if Y then
										break
									end
								end
							end
						end
					end
				end
			end
			function J:GetRemote(P)
				local r = self.Remotes[P]
				if r and r.Parent then
					return r
				end
				self:Refresh()
				return self.Remotes[P]
			end
			function J:GetModule(P)
				if self.Modules[P] then
					return self.Modules[P]
				end
				self:Refresh()
				return self.Modules[P]
			end
			function J:IsEnemy(P)
				if not P or P == A then
					return _F
				end
				local Q = A and A:GetAttribute("TeamID")
				local R = P:GetAttribute("TeamID")
				if Q ~= nil and R ~= nil then
					return Q ~= R
				end
				local T = P:GetAttribute("Enemy")
				if T ~= nil then
					return T == _T
				end
				if A and A.Team ~= nil and P.Team ~= nil then
					return A.Team ~= P.Team
				end
				return _T
			end
			function J:IsPlayerAlive(P)
				if not P then
					return _F
				end
				local Q = P.Character
				if not Q or not Q.Parent then
					return _F
				end
				local R = Q:FindFirstChildOfClass("Humanoid")
				if not R or R.Health <= 0 then
					return _F
				end
				local T = P:GetAttribute("AliveState") or Q:GetAttribute("AliveState")
				if T == _F or T == "Dead" then
					return _F
				end
				return _T
			end
			function J:IsShielded(P, Q)
				if not Q then
					return _F
				end
				if Q:FindFirstChildOfClass("ForceField") then
					return _T
				end
				if P and (P:GetAttribute("Shielded") or P:GetAttribute("Invulnerable")) then
					return _T
				end
				return _F
			end
			function J:IsDeflecting(P, Q)
				if P and P:GetAttribute("Deflecting") then
					return _T
				end
				if Q and Q:GetAttribute("Deflecting") then
					return _T
				end
				return _F
			end
			function J:IsReloadingLocal()
				if A and A:GetAttribute("Reloading") then
					return _T
				end
				local P = A and A.Character
				if P and P:GetAttribute("Reloading") then
					return _T
				end
				return _F
			end
			function J:IsScopedLocal()
				if A and (A:GetAttribute("ScopedIn") or A:GetAttribute("Aiming")) then
					return _T
				end
				local P = z.Workspace.CurrentCamera
				if P and P.FieldOfView < 55 then
					return _T
				end
				return _F
			end
			function J:GetCharacterRoot(P)
				if not P then
					return nil
				end
				return P:FindFirstChild("HumanoidRootPart")
					or P.PrimaryPart
					or P:FindFirstChild("Torso")
					or P:FindFirstChild("UpperTorso")
			end
			function J:IsVisible(P, Q, R)
				if not P or not Q then
					return _F
				end
				local T = _RP.new()
				T.FilterType = Enum.RaycastFilterType.Exclude
				T.IgnoreWater = _T
				local U = {}
				if A and A.Character then
					_tin(U, A.Character)
				end
				local vm = z.Workspace:FindFirstChild("ViewModels")
				if vm then
					_tin(U, vm)
				end
				T.FilterDescendantsInstances = U
				local V = Q.Position - P
				local W = z.Workspace:Raycast(P, V, T)
				if not W then
					return _T
				end
				if R and W.Instance and W.Instance:IsDescendantOf(R) then
					return _T
				end
				return _F
			end
			function J:SelectAimPart(P, Q, R)
				if not P then
					return nil
				end
				if Q == "Head" then
					return P:FindFirstChild("Head") or self:GetCharacterRoot(P)
				elseif Q == "UpperTorso" then
					return P:FindFirstChild("UpperTorso") or P:FindFirstChild("Torso") or self:GetCharacterRoot(P)
				elseif Q == "Weighted Random" then
					local T = math.random(1, 100)
					if T <= (_tn(R) or 70) then
						return P:FindFirstChild("Head") or self:GetCharacterRoot(P)
					end
					return P:FindFirstChild("UpperTorso") or self:GetCharacterRoot(P)
				elseif Q == "Closest" then
					local T = z.Workspace.CurrentCamera
					local U = z.UserInputService:GetMouseLocation()
					local V, W = nil, math.huge
					for _, X in _ip(C.HitboxNames) do
						local Y = P:FindFirstChild(X)
						if Y and Y:IsA("BasePart") and T then
							local vp, Z = T:WorldToViewportPoint(Y.Position)
							if Z then
								local d = (_v2(vp.X, vp.Y) - U).Magnitude
								if d < W then
									W = d
									V = Y
								end
							end
						end
					end
					return V or P:FindFirstChild("Head") or self:GetCharacterRoot(P)
				end
				return P:FindFirstChild("Head") or self:GetCharacterRoot(P)
			end
			function J:SelectBestTarget(P)
				P = P or {}
				local Q = z.Workspace.CurrentCamera
				if not Q then
					return nil, nil, nil
				end
				local R = z.UserInputService:GetMouseLocation()
				local T = P.FOV or 9999
				if I.TargetLock.Enabled and C.TargetLockPlayer then
					local U = C.TargetLockPlayer
					if self:IsPlayerAlive(U) and (not P.TeamCheck or self:IsEnemy(U)) then
						local V = U.Character
						local W = self:SelectAimPart(V, P.Hitbox, P.HeadChance)
						if W then
							local X = (not P.VisibleCheck) or P.Wallbang or self:IsVisible(Q.CFrame.Position, W, V)
							if X then
								return U, W, V
							end
						end
					end
				end
				local U, V, W = nil, nil, nil
				local X = math.huge
				for _, Y in _ip(z.Players:GetPlayers()) do
					if Y ~= A and self:IsPlayerAlive(Y) then
						if P.TeamCheck and not self:IsEnemy(Y) then
							continue
						end
						local Z = Y.Character
						if P.NotShielded and self:IsShielded(Y, Z) then
							continue
						end
						if P.NotDeflecting and self:IsDeflecting(Y, Z) then
							continue
						end
						local aa = self:SelectAimPart(Z, P.Hitbox, P.HeadChance)
						if not aa then
							continue
						end
						local vp, ab = Q:WorldToViewportPoint(aa.Position)
						if not ab then
							continue
						end
						local ac = (_v2(vp.X, vp.Y) - R).Magnitude
						if P.WithinFov ~= _F and ac > T then
							continue
						end
						if P.VisibleCheck and not P.Wallbang and not self:IsVisible(Q.CFrame.Position, aa, Z) then
							continue
						end
						local ad = ac
						if P.PrioritizeHackers and C.DetectedHackers[Y] then
							ad = ad * 0.25
						end
						if P.UtilizeHealthLead then
							local ae = Z:FindFirstChildOfClass("Humanoid")
							if ae then
								ad = ad + ae.Health * 0.35
							end
						end
						if ad < X then
							X = ad
							U = Y
							V = aa
							W = Z
						end
					end
				end
				if I.TargetLock.Enabled and I.TargetLock.AutoLock and U and not C.TargetLockPlayer then
					C.TargetLockPlayer = U
				end
				return U, V, W
			end
			function J:GetEquippedWeaponInfo()
				local P = A and A.Character
				if P then
					local Q = P:FindFirstChildOfClass("Tool")
					if Q then
						return Q.Name, Q
					end
					local eq = P:GetAttribute("EquippedItem") or P:GetAttribute("EquippedWeapon")
					if eq then
						return _ts(eq), nil
					end
				end
				local Q = z.Workspace:FindFirstChild("ViewModels")
				if Q then
					local R = Q:FindFirstChildOfClass("Model")
					if R then
						return R.Name, R
					end
				end
				return "None", nil
			end
			D("Env:Refresh", function()
				J:Refresh()
			end)
		end
		local K = {}
		do
			local function M(N, O, P)
				if type(N) ~= "table" then
					return
				end
				if C.OrigWeaponFields[N] == nil then
					C.OrigWeaponFields[N] = {}
				end
				if C.OrigWeaponFields[N][O] == nil then
					C.OrigWeaponFields[N][O] = N[O]
				end
				N[O] = P
			end
			local function N(O, P)
				local Q = O.Position
				if I.Aimbot.Prediction then
					local R = J:GetCharacterRoot(P)
					if R then
						Q = Q + (R.AssemblyLinearVelocity * (I.Aimbot.PredictionFactor or 0.14))
					end
				end
				return Q
			end
			local function O(P, Q)
				if _tf(P) == "CFrame" then
					return _CF.lookAt(P.Position, Q)
				elseif _tf(P) == "Vector3" then
					local R = z.Workspace.CurrentCamera
					if R and (P - R.CFrame.Position).Magnitude > 2.5 then
						return Q
					end
				elseif type(P) == "table" then
					local R = table.clone(P)
					for k, v in _pr(R) do
						if _tf(v) == "CFrame" then
							R[k] = _CF.lookAt(v.Position, Q)
						elseif _tf(v) == "Vector3" then
							local lk = _slw(_ts(k))
							if lk:find("hit") or lk:find("pos") or lk:find("target") or lk:find("origin") == nil then
								if lk:find("dir") then
									local T = z.Workspace.CurrentCamera
									if T then
										R[k] = (Q - T.CFrame.Position).Unit
									end
								elseif lk:find("hit") or lk:find("target") or lk:find("end") then
									R[k] = Q
								end
							end
						end
					end
					return R
				end
				return P
			end
			function K:InstallNamecallHook()
				if C.Hooks.NamecallInstalled or not G.HookMeta or not G.GetNamecall then
					return
				end
				C.Hooks.NamecallInstalled = _T
				local P
				P = G.HookMeta(
					game,
					"__namecall",
					G.NewCClosure(function(self, ...)
						if C.Unloaded then
							return P(self, ...)
						end
						local Q = G.GetNamecall()
						local R = G.CheckCaller()
						if I.Automation.AntiKick and self == A and (Q == "Kick" or Q == "kick") then
							return nil
						end
						if not R then
							if
								(I.SilentAim.Enabled or I.Ragebot.Enabled)
								and self == z.Workspace
								and Q == "Raycast"
							then
								local T = table.pack(...)
								local U = T[1]
								local V = T[2]
								if _tf(U) == "Vector3" and _tf(V) == "Vector3" and V.Magnitude > 0 then
									local W = I.Ragebot.Enabled
										or (math.random(1, 100) <= (I.SilentAim.ActivationChance or 100))
									if W then
										local _, X, Y = J:SelectBestTarget({
											FOV = I.Ragebot.Enabled and 9999 or I.SilentAim.FOV,
											Hitbox = I.SilentAim.Hitbox,
											HeadChance = I.SilentAim.HeadChance,
											TeamCheck = I.SilentAim.TeamCheck,
											VisibleCheck = I.SilentAim.VisibleCheck,
											NotShielded = I.SilentAim.NotShielded,
											NotDeflecting = I.SilentAim.NotDeflecting,
											Wallbang = I.SilentAim.Wallbang,
											PrioritizeHackers = I.SilentAim.PrioritizeHackers,
										})
										if X then
											local Z = _mx(V.Magnitude, (X.Position - U).Magnitude + 5)
											T[2] = (N(X, Y) - U).Unit * Z
											if I.SilentAim.Wallbang and _tf(T[3]) == "RaycastParams" then
												local rp = _RP.new()
												rp.FilterType = Enum.RaycastFilterType.Include
												rp.FilterDescendantsInstances = { Y }
												T[3] = rp
											end
											return P(self, table.unpack(T, 1, T.n))
										end
									end
								end
							end
							if Q == "FireServer" or Q == "InvokeServer" then
								local T = self and self.Name or ""
								if T == "UseItemRemote" and (I.SilentAim.Enabled or I.Ragebot.Enabled) then
									local U = I.Ragebot.Enabled
										or (math.random(1, 100) <= (I.SilentAim.ActivationChance or 100))
									if U then
										local _, V, W = J:SelectBestTarget({
											FOV = I.Ragebot.Enabled and 9999 or I.SilentAim.FOV,
											Hitbox = I.SilentAim.Hitbox,
											HeadChance = I.SilentAim.HeadChance,
											TeamCheck = I.SilentAim.TeamCheck,
											VisibleCheck = I.SilentAim.VisibleCheck,
											NotShielded = I.SilentAim.NotShielded,
											NotDeflecting = I.SilentAim.NotDeflecting,
											Wallbang = I.SilentAim.Wallbang,
											PrioritizeHackers = I.SilentAim.PrioritizeHackers,
										})
										if V then
											local X = N(V, W)
											local Y = table.pack(...)
											for i = 1, Y.n do
												Y[i] = O(Y[i], X)
											end
											return P(self, table.unpack(Y, 1, Y.n))
										end
									end
								elseif T == "UpdateCameraRotationRemote" then
									if
										I.Movement.SpinBotEnabled
										or (I.SilentAim.Enabled and I.SilentAim.Manipulate == "OnBestTarget")
									then
										local U = table.pack(...)
										local V = z.Workspace.CurrentCamera
										if I.SilentAim.Enabled and I.SilentAim.Manipulate == "OnBestTarget" then
											local _, W = J:SelectBestTarget({
												FOV = I.SilentAim.FOV,
												Hitbox = I.SilentAim.Hitbox,
												TeamCheck = I.SilentAim.TeamCheck,
												VisibleCheck = I.SilentAim.VisibleCheck,
											})
											if W and V then
												local X = _CF.lookAt(V.CFrame.Position, W.Position)
												local rx, ry = X:ToEulerAnglesYXZ()
												for i = 1, U.n do
													if type(U[i]) == "number" then
														U[i] = (i == 1 and rx or ry)
													elseif _tf(U[i]) == "Vector2" then
														U[i] = _v2(rx, ry)
													end
												end
												return P(self, table.unpack(U, 1, U.n))
											end
										elseif I.Movement.SpinBotEnabled then
											local W = 0
											if I.Movement.SpinPitch == "Down" then
												W = -1.45
											elseif I.Movement.SpinPitch == "Up" then
												W = 1.45
											elseif I.Movement.SpinPitch == "Jitter" then
												W = (math.random(0, 1) == 0 and -1.2 or 1.2)
											end
											local X = _mr(C.SpinAngle % 360)
											for i = 1, U.n do
												if _tf(U[i]) == "Vector2" then
													U[i] = _v2(W, X)
												end
											end
											return P(self, table.unpack(U, 1, U.n))
										end
									end
								end
							end
						end
						return P(self, ...)
					end)
				)
				C.Hooks.OrigNamecall = P
			end
			function K:ApplyItemModifiers()
				local m = I.ItemModifiers
				if G.GetGC then
					D("Hooks:GetGCWeaponMods", function()
						for _, P in _ip(G.GetGC(_T)) do
							if type(P) == "table" then
								local Q = _rg(P, "_shoot_cooldown") ~= nil
									or _rg(P, "_reload_cooldown") ~= nil
									or _rg(P, "_attack_cooldown") ~= nil
									or _rg(P, "_recoil_spring") ~= nil
									or _rg(P, "_noSpread") ~= nil
									or _rg(P, "ShootCooldown") ~= nil
									or _rg(P, "Spread") ~= nil
									or _rg(P, "Recoil") ~= nil
								if Q then
									if m.NoSpread then
										if _rg(P, "_noSpread") ~= nil then
											M(P, "_noSpread", _T)
										end
										if _rg(P, "Spread") ~= nil then
											M(P, "Spread", 0)
										end
										if _rg(P, "HipfireSpread") ~= nil then
											M(P, "HipfireSpread", 0)
										end
									end
									if m.RecoilEnabled then
										local R = _mc(1 - (m.RecoilReduction / 100), 0, 1)
										if type(_rg(P, "Recoil")) == "number" then
											M(
												P,
												"Recoil",
												(C.OrigWeaponFields[P] and C.OrigWeaponFields[P].Recoil or P.Recoil) * R
											)
										end
										if type(_rg(P, "RecoilMultiplier")) == "number" then
											M(P, "RecoilMultiplier", R)
										end
									end
									if m.FireCooldownEnabled and type(_rg(P, "_shoot_cooldown")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P]._shoot_cooldown)
											or P._shoot_cooldown
										M(P, "_shoot_cooldown", R * _mc(m.FireCooldown / 100, 0.05, 1))
									end
									if m.FireCooldownEnabled and type(_rg(P, "ShootCooldown")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P].ShootCooldown)
											or P.ShootCooldown
										M(P, "ShootCooldown", R * _mc(m.FireCooldown / 100, 0.05, 1))
									end
									if m.AimCooldownEnabled and type(_rg(P, "_aim_cooldown")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P]._aim_cooldown)
											or P._aim_cooldown
										M(P, "_aim_cooldown", R * _mc(m.AimCooldown / 100, 0.05, 1))
									end
									if m.AimSpeedEnabled and type(_rg(P, "AimSpeed")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P].AimSpeed)
											or P.AimSpeed
										M(P, "AimSpeed", R * (m.AimSpeed / 100))
									end
									if m.MeleeCooldownEnabled and type(_rg(P, "_attack_cooldown")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P]._attack_cooldown)
											or P._attack_cooldown
										M(P, "_attack_cooldown", R * _mc(m.MeleeCooldown / 100, 0.05, 1))
									end
									if m.DashCooldownEnabled and type(_rg(P, "_deflect_cooldown")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P]._deflect_cooldown)
											or P._deflect_cooldown
										M(P, "_deflect_cooldown", R * _mc(m.DashCooldown / 100, 0.05, 1))
									end
									if m.AutomaticWeapon and _rg(P, "Automatic") ~= nil then
										M(P, "Automatic", _T)
									end
									if
										(m.GrenadeImpact or m.RemoveGrenadeFuse)
										and type(_rg(P, "_cook_detonate_delay")) == "number"
									then
										M(P, "_cook_detonate_delay", m.RemoveGrenadeFuse and 0.01 or 0.05)
									end
									if m.ExtendMeleeRange and type(_rg(P, "MeleeRange")) == "number" then
										local R = (C.OrigWeaponFields[P] and C.OrigWeaponFields[P].MeleeRange)
											or P.MeleeRange
										M(P, "MeleeRange", R * (m.MeleeRange or 2.0))
									end
								end
							end
						end
					end)
				end
				if G.HookFunc then
					local P = J:GetModule("CameraController")
					if type(P) == "table" and type(P.GetCameraSway) == "function" and not C.Hooks.GetCameraSway then
						local Q
						Q = G.HookFunc(
							P.GetCameraSway,
							G.NewCClosure(function(...)
								if not C.Unloaded and I.ItemModifiers.NoCameraSway then
									return _CF.identity
								end
								return Q(...)
							end)
						)
						C.Hooks.GetCameraSway = { Target = P.GetCameraSway, Orig = Q }
					end
					local Q = J:GetModule("ClientViewModel")
					if type(Q) == "table" and type(Q.MuzzleFlash) == "function" and not C.Hooks.MuzzleFlash then
						local R
						R = G.HookFunc(
							Q.MuzzleFlash,
							G.NewCClosure(function(...)
								if not C.Unloaded and I.VisualCleaners.HideMuzzleFlash then
									return nil
								end
								return R(...)
							end)
						)
						C.Hooks.MuzzleFlash = { Target = Q.MuzzleFlash, Orig = R }
					end
					local R = J:GetModule("SeasonLibrary")
					if
						type(R) == "table"
						and type(R.GetHighestELOLeaderboardRanking) == "function"
						and not C.Hooks.SeasonRank
					then
						local T
						T = G.HookFunc(
							R.GetHighestELOLeaderboardRanking,
							G.NewCClosure(function(...)
								if not C.Unloaded and I.Cosmetics.RankCharm ~= "None" then
									return I.Cosmetics.RankCharm
								end
								return T(...)
							end)
						)
						C.Hooks.SeasonRank = { Target = R.GetHighestELOLeaderboardRanking, Orig = T }
					end
					local T = J:GetModule("ClientItem")
					if
						type(T) == "table"
						and type(T.CreateSpectatorSound) == "function"
						and not C.Hooks.SpectatorSound
					then
						local U
						U = G.HookFunc(
							T.CreateSpectatorSound,
							G.NewCClosure(function(...)
								if not C.Unloaded and I.PlayerHit.DisableGameSound then
									return nil
								end
								return U(...)
							end)
						)
						C.Hooks.SpectatorSound = { Target = T.CreateSpectatorSound, Orig = U }
					end
				end
				if m.NoCameraShake and G.GetGC and G.GetConstants and G.SetConstant then
					D("Hooks:NoCameraShake", function()
						for _, fn in _ip(G.GetGC(_F)) do
							if type(fn) == "function" then
								local P, Q = _pc(G.GetConstants, fn)
								if P and type(Q) == "table" then
									for R, c in _pr(Q) do
										if c == "_camera_shaker" then
											G.SetConstant(fn, R, "_camera_shaker\0mrrp")
											C.Hooks.ShakePatched = C.Hooks.ShakePatched or {}
											_tin(C.Hooks.ShakePatched, { fn = fn, idx = R })
										end
									end
								end
							end
						end
					end)
				end
			end
			function K:StepAnimations()
				local m = I.ItemModifiers
				if
					not (
						m.NoMotion
						or m.NoShootAnimation
						or m.NoSprintAnimation
						or m.NoEquipAnimation
						or m.NoReloadAnimation
					)
				then
					return
				end
				local P = A and A.Character
				local Q = P and P:FindFirstChildOfClass("Humanoid")
				local R = Q and Q:FindFirstChildOfClass("Animator")
				if R then
					for _, T in _ip(R:GetPlayingAnimationTracks()) do
						local U = (T.Animation and T.Animation.Name) or T.Name or ""
						local V = m.NoMotion
							or (m.NoShootAnimation and (U:find("Shoot", 1, _T) ~= nil or U == "QuickShot"))
							or (m.NoSprintAnimation and U:lower():find("sprint") ~= nil)
							or (m.NoEquipAnimation and U:lower():find("equip") ~= nil)
							or (m.NoReloadAnimation and U:find("Reload", 1, _T) ~= nil)
						if V then
							T:Stop(0)
						end
					end
				end
			end
			function K:RestoreWeaponFields()
				for P, Q in _pr(C.OrigWeaponFields) do
					if type(P) == "table" then
						for k, v in _pr(Q) do
							P[k] = v
						end
					end
				end
				table.clear(C.OrigWeaponFields)
			end
			function K:RestoreAll()
				self:RestoreWeaponFields()
				if G.SetConstant and C.Hooks.ShakePatched then
					for _, P in _ip(C.Hooks.ShakePatched) do
						_pc(G.SetConstant, P.fn, P.idx, "_camera_shaker")
					end
				end
				if G.HookMeta and C.Hooks.OrigNamecall then
					D("Hooks:RestoreNamecall", function()
						G.HookMeta(game, "__namecall", C.Hooks.OrigNamecall)
					end)
					C.Hooks.OrigNamecall = nil
					C.Hooks.NamecallInstalled = _F
				end
				if G.HookFunc then
					for _, P in _pr(C.Hooks) do
						if type(P) == "table" and type(P.Target) == "function" and type(P.Orig) == "function" then
							D("Hooks:RestoreFunc", function()
								G.HookFunc(P.Target, P.Orig)
							end)
						end
					end
				end
				table.clear(C.Hooks)
			end
		end
		local M = {}
		do
			local N = nil
			local O = nil
			local P = nil
			local Q = nil
			local function R(T, U)
				if not G.Drawing or type(G.Drawing.new) ~= "function" then
					return nil
				end
				local ok, V = _pc(G.Drawing.new, T)
				if not ok or not V then
					return nil
				end
				for k, v in _pr(U) do
					V[k] = v
				end
				_tin(C.Drawings, V)
				return V
			end
			function M:InitDrawings()
				if not N then
					N = R(
						"Circle",
						{ Visible = _F, Thickness = 1.5, NumSides = 64, Filled = _F, Color = I.Aimbot.FOVColor }
					)
				end
				if not O then
					O = R(
						"Circle",
						{ Visible = _F, Thickness = 1.2, NumSides = 64, Filled = _F, Color = I.SilentAim.FOVColor }
					)
				end
				if not P then
					P = R("Line", { Visible = _F, Thickness = 1.5, Color = I.TargetLock.Color })
				end
				if not Q then
					Q = R(
						"Circle",
						{ Visible = _F, Radius = 5, NumSides = 24, Filled = _T, Color = I.TargetLock.Color }
					)
				end
			end
			local function T()
				if G.Mouse1Click then
					G.Mouse1Click()
					return
				end
				local U = J:GetRemote("UseItemRemote")
				if U and U:IsA("RemoteEvent") then
					local V = z.Workspace.CurrentCamera
					if V then
						U:FireServer(V.CFrame)
					end
				end
			end
			local function U(V, W)
				local pg = A and A:FindFirstChildOfClass("PlayerGui")
				if not pg then
					return
				end
				local X = pg:FindFirstChild("KatalystHubFlashGui") or F(_iw("ScreenGui"))
				X.Name = "KatalystHubFlashGui"
				X.IgnoreGuiInset = _T
				X.ResetOnSpawn = _F
				X.Parent = pg
				local Y = X:FindFirstChild("Flash") or _iw("Frame")
				Y.Name = "Flash"
				Y.Size = _us(1, 1)
				Y.BorderSizePixel = 0
				Y.BackgroundColor3 = V
				Y.BackgroundTransparency = 0.65
				Y.Parent = X
				z.TweenService:Create(Y, _tw(_mx(0.08, W or 0.2)), { BackgroundTransparency = 1 }):Play()
			end
			local function V(W, X, Y, Z)
				if not W then
					return
				end
				local hl = _iw("Highlight")
				hl.Name = "KatalystHubTempCham"
				hl.FillColor = X
				hl.OutlineColor = _cn(1, 1, 1)
				hl.FillTransparency = Y or 0.35
				hl.OutlineTransparency = 0.2
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Parent = W
				z.TweenService
					:Create(hl, _tw(_mx(0.15, Z or 0.6)), { FillTransparency = 1, OutlineTransparency = 1 })
					:Play()
				_tkd((Z or 0.6) + 0.05, function()
					if hl and hl.Parent then
						hl:Destroy()
					end
				end)
			end
			local function W(X, Y, Z, aa)
				local id = (Y and Y ~= "" and Y) or H.HitSounds[X] or H.HitSounds["Quake Hitsound"]
				if not id then
					return
				end
				local s = _iw("Sound")
				s.SoundId = id
				s.Volume = Z or 1
				s.PlaybackSpeed = aa or 1
				s.Parent = z.SoundService
				s:Play()
				_tkd(3, function()
					if s and s.Parent then
						s:Destroy()
					end
				end)
			end
			local function X(Y, Z, aa, ab)
				local ac = Z and Z.Name or "Unknown"
				local ad = (Z and Z.DisplayName) or ac
				return _ts(Y)
					:gsub("%%DNAME%%", ad)
					:gsub("%%NAME%%", ac)
					:gsub("%%DMG%%", _ts(_mf((aa or 0) + 0.5)))
					:gsub("%%PART%%", _ts(ab or "Body"))
			end
			function M:OnDamageObserved(Y, Z, aa)
				local ab = I.PlayerHit
				if ab.SoundEnabled then
					W(ab.SoundPreset, ab.CustomSoundId, ab.Volume, ab.Pitch)
				end
				if ab.NotifyEnabled then
					B:Notify({ Title = "Hit", Description = X(ab.NotifyTemplate, Y, Z, aa), Type = "Info", Time = 2 })
				end
				if ab.ChamsEnabled and Y and Y.Character then
					V(Y.Character, ab.ChamsColor, ab.ChamsTransparency, ab.ChamsDuration)
				end
				if ab.FlashEnabled then
					U(ab.FlashColor, ab.FlashDuration)
				end
			end
			function M:OnEliminationObserved(Y)
				local Z = I.PlayerElimination
				if Z.SoundEnabled then
					W(Z.SoundPreset, nil, Z.Volume, 1)
				end
				if Z.NotifyEnabled then
					B:Notify({ Title = "Eliminated", Description = X(Z.NotifyTemplate, Y, 0, "Kill"), Type = "Success", Time = 2.5 })
				end
				if Z.ChamsEnabled and Y and Y.Character then
					V(Y.Character, Z.ChamsColor, 0.25, Z.ChamsDuration)
				end
				if Z.KillFlashEnabled then
					U(Z.KillFlashColor, Z.KillFlashDuration)
				end
			end
			function M:Step(dt)
				self:InitDrawings()
				local Y = z.Workspace.CurrentCamera
				local Z = z.UserInputService:GetMouseLocation()
				if N then
					N.Visible = I.Aimbot.Enabled and I.Aimbot.ShowFOV
					N.Position = Z
					N.Radius = I.Aimbot.FOV
					N.Color = I.Aimbot.FOVColor
				end
				if O then
					O.Visible = I.SilentAim.Enabled and I.SilentAim.ShowFOV
					O.Position = Z
					O.Radius = I.SilentAim.FOV
					O.Color = I.SilentAim.FOVColor
				end
				if not Y then
					return
				end
				local aa = I.Aimbot.Enabled
				if aa and I.Aimbot.Mode == "Hold" then
					aa = z.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
				end
				if aa and I.Aimbot.NotReloading and J:IsReloadingLocal() then
					aa = _F
				end
				if aa and I.Aimbot.ScopedIn and not J:IsScopedLocal() then
					aa = _F
				end
				if aa then
					local ab, ac, ad = J:SelectBestTarget({
						FOV = I.Aimbot.FOV,
						Hitbox = I.Aimbot.Hitbox,
						HeadChance = I.Aimbot.HeadChance,
						TeamCheck = I.Aimbot.TeamCheck,
						VisibleCheck = I.Aimbot.VisibleCheck,
						WithinFov = I.Aimbot.WithinFov,
						NotShielded = I.Aimbot.NotShielded,
						NotDeflecting = I.Aimbot.NotDeflecting,
						PrioritizeHackers = I.Aimbot.PrioritizeHackers,
					})
					C.SelectedTarget = ab
					if ac then
						local ae = ac.Position
						if I.Aimbot.Prediction then
							local af = J:GetCharacterRoot(ad)
							if af then
								ae = ae + af.AssemblyLinearVelocity * (I.Aimbot.PredictionFactor or 0.14)
							end
						end
						local af = _mc((I.Aimbot.AimSpeed / 100) * _mn(dt * 14, 1), 0.02, 1)
						Y.CFrame = Y.CFrame:Lerp(_CF.lookAt(Y.CFrame.Position, ae), af)
					end
				end
				local ab = I.TargetLock.Enabled and C.TargetLockPlayer or C.SelectedTarget
				if I.TargetLock.ShowIndicator and ab and J:IsPlayerAlive(ab) then
					local ac = J:SelectAimPart(ab.Character, I.Aimbot.Hitbox, I.Aimbot.HeadChance)
					if ac then
						local vp, ad = Y:WorldToViewportPoint(ac.Position)
						if ad then
							if P then
								P.Visible = _T
								P.From = Z
								P.To = _v2(vp.X, vp.Y)
								P.Color = I.TargetLock.Color
							end
							if Q then
								Q.Visible = _T
								Q.Position = _v2(vp.X, vp.Y)
								Q.Color = I.TargetLock.Color
							end
						else
							if P then
								P.Visible = _F
							end
							if Q then
								Q.Visible = _F
							end
						end
					end
				else
					if P then
						P.Visible = _F
					end
					if Q then
						Q.Visible = _F
					end
				end
				local ac = os.clock()
				if I.Triggerbot.Enabled and (ac - C.LastTriggerAt) >= ((I.Triggerbot.Cooldown or 75) / 1000) then
					local ad = Y:ViewportPointToRay(Z.X, Z.Y)
					local ae = _RP.new()
					ae.FilterType = Enum.RaycastFilterType.Exclude
					local af = {}
					if A and A.Character then
						_tin(af, A.Character)
					end
					local vm = z.Workspace:FindFirstChild("ViewModels")
					if vm then
						_tin(af, vm)
					end
					ae.FilterDescendantsInstances = af
					local ag = z.Workspace:Raycast(ad.Origin, ad.Direction * 1200, ae)
					if ag and ag.Instance then
						local ah = ag.Instance:FindFirstAncestorOfClass("Model")
						local ai = ah and z.Players:GetPlayerFromCharacter(ah) or nil
						if ai and J:IsPlayerAlive(ai) and (not I.Triggerbot.TeamCheck or J:IsEnemy(ai)) then
							if (not I.Triggerbot.HeadOnly) or ag.Instance.Name == "Head" then
								C.LastTriggerAt = ac
								_tkd((I.Triggerbot.ShotDelay or 0) / 1000, function()
									if I.Triggerbot.Enabled and not C.Unloaded then
										T()
									end
								end)
							end
						end
					end
				end
				if I.Flickbot.Enabled and (ac - C.LastFlickAt) >= ((I.Flickbot.Cooldown or 250) / 1000) then
					local _, ad = J:SelectBestTarget({
						FOV = I.Flickbot.FOV,
						Hitbox = I.Aimbot.Hitbox,
						TeamCheck = I.Flickbot.TeamCheck,
						VisibleCheck = I.Flickbot.VisibleCheck,
						NotShielded = _T,
						NotDeflecting = _T,
					})
					if ad then
						C.LastFlickAt = ac
						local ae = Y.CFrame
						local af = (I.Flickbot.Humanness or 30) / 100
						local ag = _vn(
							(math.random() - 0.5) * af * 0.6,
							(math.random() - 0.5) * af * 0.6,
							(math.random() - 0.5) * af * 0.6
						)
						Y.CFrame = _CF.lookAt(ae.Position, ad.Position + ag)
						if I.Flickbot.AutoShoot then
							_tkd((I.Flickbot.ShotDelay or 0) / 1000, function()
								if not C.Unloaded then
									T()
								end
							end)
						end
						_tkd((I.Flickbot.FlickDuration or 110) / 1000, function()
							if Y and not C.Unloaded then
								Y.CFrame = ae
							end
						end)
					end
				end
				if I.Ragebot.Enabled then
					C.RageFrameCounter += 1
					local ad, ae, af = J:SelectBestTarget({
						FOV = 9999,
						Hitbox = I.SilentAim.Hitbox,
						HeadChance = 100,
						TeamCheck = _T,
						VisibleCheck = not I.SilentAim.Wallbang,
						Wallbang = I.SilentAim.Wallbang,
						NotShielded = _T,
						NotDeflecting = not I.Ragebot.AntiKatana,
						PrioritizeHackers = I.Ragebot.PrioritizeHackers,
						UtilizeHealthLead = I.Ragebot.UtilizeHealthLead,
					})
					if ad and ae then
						if I.Ragebot.AntiKatana and J:IsDeflecting(ad, af) then
							return
						end
						if
							C.RageFrameCounter >= (I.Ragebot.ShootFrames or 1)
							and (ac - C.LastShotAt) >= (I.Ragebot.Stability or 0.15)
						then
							C.RageFrameCounter = 0
							C.LastShotAt = ac
							local ag = J:GetRemote("UseItemRemote")
							if ag and ag:IsA("RemoteEvent") then
								ag:FireServer(_CF.lookAt(Y.CFrame.Position, ae.Position))
							else
								T()
							end
						end
					end
					if
						I.Ragebot.EvasionMode ~= "Off"
						and (ac - C.LastRageReposition) >= (I.Ragebot.RepositionInterval or 0.3)
					then
						local ag = A.Character and J:GetCharacterRoot(A.Character)
						if ag and ae then
							C.LastRageReposition = ac
							local ah = I.Ragebot.EvasionMode
							if ah == "Random" or ah == "ProjectileBreaker" then
								local ai = math.random() * math.pi * 2
								local r = (I.Ragebot.BaseRadius or 100)
									* (1 - (I.Ragebot.RadiusRandomFactor or 0.5) * math.random())
									* 0.2
								local aj = I.Ragebot.AnchorFromCharacter and ag.Position or ae.Position
								local ak = _vn(math.cos(ai) * r, I.Ragebot.DepthUp or 18, math.sin(ai) * r)
								ag.CFrame = _cf(aj + ak)
							elseif ah == "Translocate" then
								local ai = I.Ragebot.TranslocateOffset or 12
								ag.CFrame = ag.CFrame * _cf((math.random() - 0.5) * ai, 0, (math.random() - 0.5) * ai)
							end
						end
					end
				end
				for _, ad in _ip(z.Players:GetPlayers()) do
					if ad ~= A and J:IsEnemy(ad) then
						local ae = ad.Character
						local af = ae and ae:FindFirstChildOfClass("Humanoid")
						local ag = af and af.Health or 0
						local ah = C.PlayerLastHealth[ad]
						if ah ~= nil and ag < ah then
							local ai = ah - ag
							if ai >= 1 then
								self:OnDamageObserved(ad, ai, "Target")
							end
							if ag <= 0 and ah > 0 then
								self:OnEliminationObserved(ad)
							end
						end
						C.PlayerLastHealth[ad] = ag
					end
				end
			end
			function M:ClearDrawings()
				for _, d in _ip(C.Drawings) do
					_pc(function()
						d.Visible = _F
						d:Remove()
					end)
				end
				table.clear(C.Drawings)
				N, O, P, Q = nil, nil, nil, nil
			end
		end
		local N = {}
		do
			local O = {}
			local P = {}
			local Q = nil
			local R = nil
			local T = nil
			local U = 0
			local V = {
				Original = nil,
				Ghost = Enum.Material.ForceField,
				Flat = Enum.Material.Neon,
				Foil = Enum.Material.Foil,
				Glass = Enum.Material.Glass,
			}
			local function W(X)
				if O[X] or not G.Drawing or type(G.Drawing.new) ~= "function" then
					return O[X]
				end
				local function Y(Z, aa)
					local ok, ab = _pc(G.Drawing.new, Z)
					if not ok or not ab then
						return nil
					end
					for k, v in _pr(aa) do
						ab[k] = v
					end
					return ab
				end
				local Z = {
					Box = Y("Square", { Visible = _F, Thickness = 1.5, Filled = _F }),
					BoxOutline = Y("Square", { Visible = _F, Thickness = 3, Filled = _F, Color = _cn(0, 0, 0) }),
					Name = Y("Text", { Visible = _F, Center = _T, Outline = _T, Size = 14 }),
					Weapon = Y("Text", { Visible = _F, Center = _T, Outline = _T, Size = 12 }),
					Distance = Y("Text", { Visible = _F, Center = _T, Outline = _T, Size = 12 }),
					HealthBg = Y("Line", { Visible = _F, Thickness = 4, Color = _cn(0, 0, 0) }),
					HealthBar = Y("Line", { Visible = _F, Thickness = 2, Color = _cr(70, 255, 115) }),
					Tracer = Y("Line", { Visible = _F, Thickness = 1.2 }),
					HeadDot = Y("Circle", { Visible = _F, Radius = 4, NumSides = 16, Filled = _F, Thickness = 1.5 }),
					SkelLines = {},
				}
				for i = 1, 6 do
					Z.SkelLines[i] = Y("Line", { Visible = _F, Thickness = 1.2 })
				end
				O[X] = Z
				return Z
			end
			local function X(Y)
				if not Y then
					return
				end
				for k, Z in _pr(Y) do
					if k == "SkelLines" then
						for _, l in _ip(Z) do
							l.Visible = _F
						end
					elseif Z then
						Z.Visible = _F
					end
				end
			end
			function N:CleanupPlayerEsp(Y)
				local Z = O[Y]
				if not Z then
					return
				end
				for k, aa in _pr(Z) do
					if k == "SkelLines" then
						for _, l in _ip(aa) do
							_pc(function()
								l:Remove()
							end)
						end
					elseif aa then
						_pc(function()
							aa:Remove()
						end)
					end
				end
				O[Y] = nil
			end
			function N:StepEsp()
				local Y = z.Workspace.CurrentCamera
				if not Y then
					return
				end
				local Z = Y.CFrame.Position
				local aa = Y.ViewportSize
				for _, ab in _ip(z.Players:GetPlayers()) do
					if ab ~= A then
						local ac = W(ab)
						if ac then
							local ad = J:IsEnemy(ab)
							local ae = (ad and I.Esp.EnemyEnabled) or ((not ad) and I.Esp.TeamEnabled)
							if not ae or not J:IsPlayerAlive(ab) then
								X(ac)
							else
								local af = ab.Character
								local ag = J:GetCharacterRoot(af)
								local ah = af and af:FindFirstChildOfClass("Humanoid")
								local ai = af and af:FindFirstChild("Head")
								if not ag or not ah or not ai then
									X(ac)
								else
									local aj = (ag.Position - Z).Magnitude
									if aj > (I.Esp.MaxDistance or 1200) then
										X(ac)
									else
										local ak, al = Y:WorldToViewportPoint(ai.Position + _vn(0, 0.8, 0))
										local am, an = Y:WorldToViewportPoint(ag.Position - _vn(0, 2.8, 0))
										if not al and not an then
											X(ac)
										else
											local h = _mx(12, _ma(am.Y - ak.Y))
											local w = h * 0.62
											local cx = (ak.X + am.X) * 0.5
											local ap = _mn(ak.Y, am.Y)
											local aq = ad and I.Esp.EnemyColor or I.Esp.TeamColor
											if ac.Box and ac.BoxOutline then
												local ar = I.Esp.Box
												ac.Box.Visible = ar
												ac.BoxOutline.Visible = ar
												if ar then
													ac.Box.Size = _v2(w, h)
													ac.Box.Position = _v2(cx - w * 0.5, ap)
													ac.Box.Color = aq
													ac.BoxOutline.Size = ac.Box.Size
													ac.BoxOutline.Position = ac.Box.Position
												end
											end
											if ac.Name then
												ac.Name.Visible = I.Esp.Name
												if I.Esp.Name then
													local ar = I.Esp.DisplayedName
															and (ab:GetAttribute("DisplayedName") or ab.DisplayName)
														or ab.Name
													if C.DetectedHackers[ab] then
														ar = "[HACKER] " .. ar
													elseif C.DetectedMods[ab] then
														ar = "[MOD] " .. ar
													end
													ac.Name.Text = ar
													ac.Name.Size = I.Esp.TextSize or 14
													ac.Name.Color = aq
													ac.Name.Position = _v2(cx, ap - 16)
												end
											end
											if ac.HealthBg and ac.HealthBar then
												ac.HealthBg.Visible = I.Esp.Health
												ac.HealthBar.Visible = I.Esp.Health
												if I.Esp.Health then
													local ar = _mc(ah.Health / _mx(ah.MaxHealth, 1), 0, 1)
													local as = cx - w * 0.5 - 5
													ac.HealthBg.From = _v2(as, ap)
													ac.HealthBg.To = _v2(as, ap + h)
													ac.HealthBar.From = _v2(as, ap + h)
													ac.HealthBar.To = _v2(as, ap + h - h * ar)
													ac.HealthBar.Color = _cr(_mf(255 * (1 - ar)), _mf(255 * ar), 60)
												end
											end
											if ac.Distance then
												ac.Distance.Visible = I.Esp.Distance
												if I.Esp.Distance then
													ac.Distance.Text = _sf("[%dm]", _mf(aj))
													ac.Distance.Position = _v2(cx, ap + h + 2)
													ac.Distance.Color = _cn(1, 1, 1)
												end
											end
											if ac.Weapon then
												local eq = af:GetAttribute("EquippedItem")
													or (af:FindFirstChildOfClass("Tool") and af:FindFirstChildOfClass(
														"Tool"
													).Name)
													or ""
												ac.Weapon.Visible = I.Esp.Weapon and eq ~= ""
												if ac.Weapon.Visible then
													ac.Weapon.Text = _ts(eq)
													ac.Weapon.Position = _v2(cx, ap + h + (I.Esp.Distance and 15 or 2))
													ac.Weapon.Color = _cr(220, 220, 255)
												end
											end
											if ac.Tracer then
												ac.Tracer.Visible = I.Esp.Tracer
												if I.Esp.Tracer then
													ac.Tracer.From = _v2(aa.X * 0.5, aa.Y)
													ac.Tracer.To = _v2(cx, ap + h)
													ac.Tracer.Color = aq
												end
											end
											if ac.HeadDot then
												ac.HeadDot.Visible = I.Esp.HeadMarker and al
												if ac.HeadDot.Visible then
													ac.HeadDot.Position = _v2(ak.X, ak.Y)
													ac.HeadDot.Color = aq
												end
											end
											local ar = {
												{ "Head", "UpperTorso" },
												{ "UpperTorso", "LowerTorso" },
												{ "UpperTorso", "LeftUpperArm" },
												{ "UpperTorso", "RightUpperArm" },
												{ "LowerTorso", "LeftUpperLeg" },
												{ "LowerTorso", "RightUpperLeg" },
											}
											for as, at in _ip(ar) do
												local au = ac.SkelLines[as]
												if au then
													local pA = af:FindFirstChild(at[1])
													local pB = af:FindFirstChild(at[2])
													if I.Esp.Skeleton and pA and pB then
														local vA, oA = Y:WorldToViewportPoint(pA.Position)
														local vB, oB = Y:WorldToViewportPoint(pB.Position)
														if oA and oB then
															au.Visible = _T
															au.From = _v2(vA.X, vA.Y)
															au.To = _v2(vB.X, vB.Y)
															au.Color = aq
														else
															au.Visible = _F
														end
													else
														au.Visible = _F
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end
			local function Y(Z, aa, ab, ac, ad)
				if not Z or not Z:IsA("BasePart") then
					return
				end
				if aa then
					if not C.OrigChams[Z] then
						C.OrigChams[Z] = { Material = Z.Material, Color = Z.Color, Transparency = Z.Transparency }
					end
					local ae = V[ab]
					if ae then
						Z.Material = ae
					end
					Z.Color = ac
					if ad then
						Z.Transparency = ad
					end
				elseif C.OrigChams[Z] then
					local ae = C.OrigChams[Z]
					Z.Material = ae.Material
					Z.Color = ae.Color
					Z.Transparency = ae.Transparency
					C.OrigChams[Z] = nil
				end
			end
			function N:StepChamsAndViewModel()
				for _, Z in _ip(z.Players:GetPlayers()) do
					if Z ~= A and Z.Character then
						local aa = Z.Character
						local ab = I.Chams.CharacterEnabled and J:IsEnemy(Z)
						local hl = aa:FindFirstChild("KatalystHubCharacterCham")
						if ab then
							if not hl then
								hl = _iw("Highlight")
								hl.Name = "KatalystHubCharacterCham"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = aa
							end
							hl.FillColor = I.Chams.CharacterColor
							hl.OutlineColor = I.Chams.CharacterColor
							hl.FillTransparency = I.Chams.CharacterTransparency
							for _, ac in _ip(aa:GetDescendants()) do
								if ac:IsA("BasePart") and ac.Name ~= "HumanoidRootPart" then
									Y(
										ac,
										_T,
										I.Chams.CharacterMaterial,
										I.Chams.CharacterColor,
										I.Chams.CharacterTransparency
									)
								elseif
									I.Chams.StripTextures and (
										ac:IsA("Shirt")
										or ac:IsA("Pants")
										or ac:IsA("ShirtGraphic")
									)
								then
									ac.Parent = nil
								end
							end
						else
							if hl then
								hl:Destroy()
							end
							for _, ac in _ip(aa:GetDescendants()) do
								if ac:IsA("BasePart") and C.OrigChams[ac] then
									Y(ac, _F)
								end
							end
						end
					end
				end
				local Z = z.Workspace:FindFirstChild("ViewModels")
				if Z then
					for _, vm in _ip(Z:GetChildren()) do
						if vm:IsA("Model") then
							if I.Chams.ViewModelOffsetEnabled and vm.PrimaryPart then
								local aa =
									_ca(_mr(I.Chams.OffsetPitch), _mr(I.Chams.OffsetYaw), _mr(I.Chams.OffsetRoll))
								local ab = _vn(I.Chams.OffsetX, I.Chams.OffsetY, I.Chams.OffsetZ)
								vm:PivotTo(vm:GetPivot() * _cf(ab) * aa)
							end
							for _, aa in _ip(vm:GetDescendants()) do
								if aa:IsA("BasePart") then
									local ab = aa.Name:lower():find("arm")
										or aa.Name:lower():find("hand")
										or aa.Name:lower():find("glove")
									if ab then
										Y(aa, I.Chams.ArmsEnabled, I.Chams.ArmsMaterial, I.Chams.ArmsColor)
									else
										Y(aa, I.Chams.ItemEnabled, I.Chams.ItemMaterial, I.Chams.ItemColor)
									end
									local ac = (ab and I.Chams.ArmsHighlight) or ((not ab) and I.Chams.ItemHighlight)
									local ad = aa:FindFirstChild("KatalystHubVMHighlight")
									if ac then
										if not ad then
											ad = _iw("Highlight")
											ad.Name = "KatalystHubVMHighlight"
											ad.Adornee = aa
											ad.Parent = aa
										end
										ad.FillColor = ab and I.Chams.ArmsHighlightColor or I.Chams.ItemHighlightColor
										ad.OutlineColor = ad.FillColor
									elseif ad then
										ad:Destroy()
									end
									local ae = (ab and I.Chams.ArmsWireframe) or ((not ab) and I.Chams.ItemWireframe)
									local sb = aa:FindFirstChild("KatalystHubWireframe")
									if ae then
										if not sb then
											sb = _iw("SelectionBox")
											sb.Name = "KatalystHubWireframe"
											sb.Adornee = aa
											sb.SurfaceTransparency = 1
											sb.Parent = aa
										end
										sb.LineThickness = I.Chams.WireframeWidth or 0.03
										sb.Color3 = ab and I.Chams.ArmsColor or I.Chams.ItemColor
									elseif sb then
										sb:Destroy()
									end
								elseif I.Cosmetics.InvertedWrap and aa:IsA("Texture") then
									aa.StudsPerTileU = -_ma(aa.StudsPerTileU)
								end
							end
						end
					end
				end
			end
			function N:StepVisualCleaners()
				local pg = A and A:FindFirstChildOfClass("PlayerGui")
				local Z = pg and pg:FindFirstChild("MainGui")
				local c = I.VisualCleaners
				if Z then
					for _, aa in _ip(Z:GetDescendants()) do
						if aa:IsA("GuiObject") then
							local n = aa.Name:lower()
							local ab = (c.HideADSVignette and n:find("vignette"))
								or (c.HideScopeOverlay and n:find("scope"))
								or (c.HideScopeReticle and n:find("reticle"))
								or (c.HideHitmarker and n:find("hitmarker"))
							if ab then
								if C.OrigVisualCleaners[aa] == nil then
									C.OrigVisualCleaners[aa] = aa.Visible
								end
								aa.Visible = _F
							elseif C.OrigVisualCleaners[aa] ~= nil then
								aa.Visible = C.OrigVisualCleaners[aa]
								C.OrigVisualCleaners[aa] = nil
							end
						end
					end
				end
				if c.HideGameTracers then
					for _, aa in _ip(z.Workspace:GetDescendants()) do
						if
							(aa:IsA("Beam") or aa:IsA("Trail"))
							and not (aa.Parent and aa.Parent.Name == "KatalystHubTracer")
						then
							aa.Enabled = _F
						end
					end
				end
			end
			function N:SpawnBulletTracer(Z, aa)
				if not I.BulletTracers.Enabled or not Z or not aa then
					return
				end
				local ab = I.BulletTracers
				local ac = F(_iw("Part"))
				ac.Name = "KatalystHubTracer"
				ac.Anchored = _T
				ac.CanCollide = _F
				ac.CanQuery = _F
				ac.CanTouch = _F
				ac.Transparency = 1
				ac.Size = _vn(0.1, 0.1, 0.1)
				ac.CFrame = _cf(Z)
				ac.Parent = z.Workspace
				local a0 = _iw("Attachment", ac)
				a0.WorldPosition = Z
				local a1 = _iw("Attachment", ac)
				a1.WorldPosition = aa
				local ad = _iw("Beam")
				ad.Attachment0 = a0
				ad.Attachment1 = a1
				ad.FaceCamera = _T
				ad.Color = ColorSequence.new(ab.Color)
				ad.Width0 = ab.Width or 0.35
				ad.Width1 = ab.Width or 0.35
				ad.LightEmission = ab.Glow and (ab.Emission or 1) or 0
				ad.Texture = H.BulletTracers[ab.Style] or ""
				ad.TextureLength = ab.TextureLength or 2
				ad.TextureSpeed = ab.TextureSpeed or 2.5
				ad.Parent = ac
				_tkd(_mx(0.05, (ab.Lifetime or 1.1) - (ab.FadeTime or 0.4)), function()
					if ad and ad.Parent then
						ad.Transparency = NumberSequence.new(1)
					end
				end)
				_tkd(ab.Lifetime or 1.1, function()
					if ac and ac.Parent then
						ac:Destroy()
					end
				end)
			end
			function N:StepCameraAndCrosshair(dt)
				local Z = z.Workspace.CurrentCamera
				if Z then
					if I.Camera.FovEnabled then
						if not C.OrigCameraFov then
							C.OrigCameraFov = Z.FieldOfView
						end
						Z.FieldOfView = I.Camera.Fov
					elseif C.OrigCameraFov then
						Z.FieldOfView = C.OrigCameraFov
						C.OrigCameraFov = nil
					end
					if I.Camera.ThirdPerson and A and A.Character then
						local aa = A.Character:FindFirstChild("Head")
						if aa then
							Z.CFrame = Z.CFrame * _cf(0, 1.5, I.Camera.ThirdPersonDistance or 10)
						end
					end
					if I.Camera.StretchedEnabled then
						local sy = _mc(I.Camera.StretchedY or 0.78, 0.4, 1.5)
						Z.CFrame = Z.CFrame * _cf(0, 0, 0, 1, 0, 0, 0, sy, 0, 0, 0, 1)
					end
				end
				local mb = z.Lighting:FindFirstChild("KatalystHubMotionBlur")
				if I.Camera.MotionBlurEnabled then
					if not mb then
						mb = F(_iw("BlurEffect"))
						mb.Name = "KatalystHubMotionBlur"
						mb.Parent = z.Lighting
					end
					mb.Size = I.Camera.MotionBlurSize or 12
				elseif mb then
					mb:Destroy()
				end
				local pg = A and A:FindFirstChildOfClass("PlayerGui")
				if I.CustomCrosshair.Enabled and pg then
					if not Q or not Q.Parent then
						Q = F(_iw("ScreenGui"))
						Q.Name = "KatalystHubCrosshair"
						Q.IgnoreGuiInset = _T
						Q.ResetOnSpawn = _F
						Q.Parent = pg
						R = _iw("Frame")
						R.AnchorPoint = _v2(0.5, 0.5)
						R.Position = _us(0.5, 0.5)
						R.Size = _uo(64, 64)
						R.BackgroundTransparency = 1
						R.Parent = Q
						local aa = _iw("ImageLabel")
						aa.Name = "Img"
						aa.AnchorPoint = _v2(0.5, 0.5)
						aa.Position = _us(0.5, 0.5)
						aa.Size = _uo(26, 26)
						aa.BackgroundTransparency = 1
						aa.Image = H.DefaultCrosshair
						aa.Parent = R
						local ab = _iw("TextLabel")
						ab.Name = "Txt"
						ab.AnchorPoint = _v2(0.5, 0.5)
						ab.Position = _us(0.5, 0.5)
						ab.Size = _uo(40, 40)
						ab.BackgroundTransparency = 1
						ab.TextScaled = _T
						ab.Font = Enum.Font.Code
						ab.Parent = R
						for _, ac in _ip({ "Top", "Bottom", "Left", "Right" }) do
							local ad = _iw("Frame")
							ad.Name = ac
							ad.AnchorPoint = _v2(0.5, 0.5)
							ad.BorderSizePixel = 0
							ad.Parent = R
						end
					end
					local cc = I.CustomCrosshair
					if cc.RotationEnabled then
						R.Rotation = (R.Rotation + (cc.RotationSpeed or 90) * dt) % 360
					else
						R.Rotation = 0
					end
					local aa = R:FindFirstChild("Img")
					local ab = R:FindFirstChild("Txt")
					if aa then
						aa.Visible = (cc.Style == "Image")
						aa.Image = (cc.CustomImageUrl ~= "" and cc.CustomImageUrl) or H.DefaultCrosshair
						aa.ImageColor3 = cc.Color
					end
					if ab then
						ab.Visible = (cc.Style == "Text")
						ab.Text = cc.TextContent or "+"
						ab.TextColor3 = cc.Color
					end
					local g = cc.Gap or 5
					local ac = cc.Length or 10
					local th = cc.Thickness or 2
					local ad = (cc.Style == "Lines")
					local ae = {
						Top = { pos = _un(0.5, 0, 0.5, -(g + ac * 0.5)), size = _uo(th, ac) },
						Bottom = { pos = _un(0.5, 0, 0.5, (g + ac * 0.5)), size = _uo(th, ac) },
						Left = { pos = _un(0.5, -(g + ac * 0.5), 0.5, 0), size = _uo(ac, th) },
						Right = { pos = _un(0.5, (g + ac * 0.5), 0.5, 0), size = _uo(ac, th) },
					}
					for af, ag in _pr(ae) do
						local ah = R:FindFirstChild(af)
						if ah then
							ah.Visible = ad
							ah.Position = ag.pos
							ah.Size = ag.size
							ah.BackgroundColor3 = cc.Color
						end
					end
				elseif Q then
					Q:Destroy()
					Q, R = nil, nil
				end
			end
			function N:StepLightingAndWeather()
				local L = z.Lighting
				if I.Lighting.Override then
					if not C.OrigLighting then
						C.OrigLighting = {
							Ambient = L.Ambient,
							OutdoorAmbient = L.OutdoorAmbient,
							ColorShift_Top = L.ColorShift_Top,
							ColorShift_Bottom = L.ColorShift_Bottom,
							GlobalShadows = L.GlobalShadows,
							ClockTime = L.ClockTime,
							ExposureCompensation = L.ExposureCompensation,
						}
					end
					L.Ambient = I.Lighting.Ambient
					L.OutdoorAmbient = I.Lighting.OutdoorAmbient
					L.ColorShift_Top = I.Lighting.ColorShiftTop
					L.ColorShift_Bottom = I.Lighting.ColorShiftBottom
					L.GlobalShadows = I.Lighting.GlobalShadows
					L.ClockTime = I.Lighting.ClockTime
					L.ExposureCompensation = I.Lighting.Exposure
				elseif C.OrigLighting then
					for k, v in _pr(C.OrigLighting) do
						L[k] = v
					end
					C.OrigLighting = nil
				end
				local cc = L:FindFirstChild("KatalystHubColorCorrection")
				if I.Lighting.CCEnabled then
					if not cc then
						cc = F(_iw("ColorCorrectionEffect"))
						cc.Name = "KatalystHubColorCorrection"
						cc.Parent = L
					end
					cc.Saturation = I.Lighting.Saturation
					cc.Brightness = I.Lighting.Brightness
				elseif cc then
					cc:Destroy()
				end
				local sr = L:FindFirstChild("KatalystHubSunRays")
				if I.Lighting.SunRaysEnabled then
					if not sr then
						sr = F(_iw("SunRaysEffect"))
						sr.Name = "KatalystHubSunRays"
						sr.Parent = L
					end
					sr.Intensity = I.Lighting.SunIntensity
					sr.Spread = I.Lighting.SunSpread
				elseif sr then
					sr:Destroy()
				end
				local Z = L:FindFirstChild("KatalystHubAtmosphere")
				if I.Lighting.AtmosphereEnabled then
					if not Z then
						Z = F(_iw("Atmosphere"))
						Z.Name = "KatalystHubAtmosphere"
						Z.Parent = L
					end
					Z.Density = I.Lighting.AtmoDensity
					Z.Offset = I.Lighting.AtmoOffset
					Z.Glare = I.Lighting.AtmoGlare
					Z.Haze = I.Lighting.AtmoHaze
				elseif Z then
					Z:Destroy()
				end
				local aa = L:FindFirstChild("KatalystHubSky")
				local ab = H.Skyboxes[I.SkyWeather.Skybox]
				if ab then
					if not aa then
						aa = F(_iw("Sky"))
						aa.Name = "KatalystHubSky"
						aa.Parent = L
					end
					for ac, id in _pr(ab) do
						aa[ac] = id
					end
				elseif aa then
					aa:Destroy()
				end
				local ac = I.SkyWeather.Weather
				local ad = z.Workspace.CurrentCamera
				if ac ~= "None" and ad then
					if not T or not T.Parent then
						T = F(_iw("Part"))
						T.Name = "KatalystHubWeatherEmitter"
						T.Anchored = _T
						T.CanCollide = _F
						T.CanQuery = _F
						T.Transparency = 1
						T.Size = _vn(90, 1, 90)
						T.Parent = z.Workspace
						local pe = _iw("ParticleEmitter")
						pe.Name = "Emitter"
						pe.Parent = T
					end
					T.CFrame = _cf(ad.CFrame.Position + _vn(0, 35, 0))
					local pe = T:FindFirstChild("Emitter")
					if pe then
						if ac == "Rain" then
							pe.Texture = H.WeatherTextures.Sparkles
							pe.Rate = 280
							pe.Speed = _NR.new(60, 85)
							pe.Lifetime = _NR.new(0.8, 1.3)
							pe.Size = NumberSequence.new(0.25)
							pe.Color = ColorSequence.new(_cr(165, 200, 255))
						elseif ac == "Snow" or ac == "Blizzard" then
							pe.Texture = H.WeatherTextures.Smoke
							pe.Rate = (ac == "Blizzard") and 320 or 140
							pe.Speed = _NR.new(12, 24)
							pe.Lifetime = _NR.new(2, 3.5)
							pe.Size = NumberSequence.new(0.55)
							pe.Color = ColorSequence.new(_cn(1, 1, 1))
						end
					end
					if
						I.SkyWeather.LightningEnabled
						and (ac == "Rain" or ac == "Blizzard")
						and (os.clock() - U) > 6.5
					then
						U = os.clock()
						local ae = ad.CFrame.Position + _vn(math.random(-140, 140), -10, math.random(-140, 140))
						local af = _iw("Part")
						af.Anchored = _T
						af.CanCollide = _F
						af.CanQuery = _F
						af.Material = Enum.Material.Neon
						af.Color = I.SkyWeather.LightningColor
						af.Size =
							_vn(I.SkyWeather.LightningThickness or 2.2, 160, I.SkyWeather.LightningThickness or 2.2)
						af.CFrame = _cf(ae + _vn(0, 75, 0))
						af.Parent = z.Workspace
						_tkd(0.14, function()
							if af and af.Parent then
								af:Destroy()
							end
						end)
					end
				elseif T then
					T:Destroy()
					T = nil
				end
			end
			local Z = {}
			function N:RecordSound(aa)
				if not I.SoundVisualizer.Enabled or not aa or not aa:IsA("Sound") then
					return
				end
				if (aa.Volume or 0) < (I.SoundVisualizer.MinVolume or 0.05) then
					return
				end
				local ab = aa.Name:lower()
				local ac = ab:find("foot") or ab:find("step")
				if ac and not I.SoundVisualizer.Footsteps then
					return
				end
				if (not ac) and not I.SoundVisualizer.Other then
					return
				end
				local ad = nil
				local ae = nil
				local p = aa.Parent
				while p and p ~= z.Workspace do
					if not ae and p:IsA("Model") then
						ae = z.Players:GetPlayerFromCharacter(p)
					end
					if not ad and p:IsA("BasePart") then
						ad = p.Position
					elseif not ad and p:IsA("Attachment") then
						ad = p.WorldPosition
					end
					p = p.Parent
				end
				local af = I.SoundVisualizer.Filter
				if af == "Self" and ae ~= A then
					return
				end
				if af == "Enemy" and (not ae or not J:IsEnemy(ae)) then
					return
				end
				if af == "Team" and (not ae or J:IsEnemy(ae) or ae == A) then
					return
				end
				if ad then
					_tin(P, { Pos = ad, Expires = os.clock() + 1.1, Label = ac and "Step" or aa.Name })
				end
			end
			function N:StepSoundVisualizer()
				local aa = z.Workspace.CurrentCamera
				local ab = os.clock()
				local ac = 0
				if I.SoundVisualizer.Enabled and aa and G.Drawing and type(G.Drawing.new) == "function" then
					local ad = aa.CFrame.Position
					for i = #P, 1, -1 do
						local ev = P[i]
						if ab > ev.Expires then
							_trm(P, i)
						elseif (ev.Pos - ad).Magnitude <= (I.SoundVisualizer.Range or 220) then
							local vp, ae = aa:WorldToViewportPoint(ev.Pos)
							if ae then
								ac += 1
								if not Z[ac] then
									local af, ag = _pc(G.Drawing.new, "Circle")
									local ah, ai = _pc(G.Drawing.new, "Text")
									if af and ah and ag and ai then
										ag.NumSides = 24
										ag.Filled = _F
										ag.Thickness = 1.5
										ai.Center = _T
										ai.Outline = _T
										ai.Size = 12
										Z[ac] = { Circle = ag, Text = ai }
									end
								end
								local af = Z[ac]
								if af then
									af.Circle.Visible = _T
									af.Circle.Position = _v2(vp.X, vp.Y)
									af.Circle.Radius = 10 + (1.1 - (ev.Expires - ab)) * 18
									af.Circle.Color = I.SoundVisualizer.Color
									af.Text.Visible = _T
									af.Text.Position = _v2(vp.X, vp.Y - 16)
									af.Text.Text = ev.Label
									af.Text.Color = I.SoundVisualizer.Color
								end
							end
						end
					end
				end
				for ad = ac + 1, #Z do
					local ae = Z[ad]
					if ae then
						ae.Circle.Visible = _F
						ae.Text.Visible = _F
					end
				end
			end
			function N:CleanupAll()
				for _, aa in _ip(Z) do
					_pc(function()
						aa.Circle:Remove()
					end)
					_pc(function()
						aa.Text:Remove()
					end)
				end
				table.clear(Z)
				table.clear(P)
				for aa in _pr(O) do
					self:CleanupPlayerEsp(aa)
				end
				for aa, ab in _pr(C.OrigChams) do
					if aa and aa.Parent then
						aa.Material = ab.Material
						aa.Color = ab.Color
						aa.Transparency = ab.Transparency
					end
				end
				table.clear(C.OrigChams)
				for aa, ab in _pr(C.OrigVisualCleaners) do
					if aa and aa.Parent then
						aa.Visible = ab
					end
				end
				table.clear(C.OrigVisualCleaners)
				if C.OrigLighting then
					for k, v in _pr(C.OrigLighting) do
						z.Lighting[k] = v
					end
					C.OrigLighting = nil
				end
				if C.OrigCameraFov and z.Workspace.CurrentCamera then
					z.Workspace.CurrentCamera.FieldOfView = C.OrigCameraFov
					C.OrigCameraFov = nil
				end
				for _, p in _ip(z.Players:GetPlayers()) do
					if p.Character then
						local hl = p.Character:FindFirstChild("KatalystHubCharacterCham")
						if hl then
							hl:Destroy()
						end
					end
				end
				if Q then
					Q:Destroy()
					Q, R = nil, nil
				end
				if T then
					T:Destroy()
					T = nil
				end
			end
		end
		local O = {}
		do
			local P = nil
			local Q = nil
			function O:RestoreMovement()
				for R, T in _pr(C.OrigPartProps) do
					if R and R.Parent then
						R.CanCollide = T
					end
				end
				table.clear(C.OrigPartProps)
				if P then
					P:Destroy()
					P = nil
				end
				if Q then
					Q:Destroy()
					Q = nil
				end
				local R = A and A.Character
				local T = R and R:FindFirstChildOfClass("Humanoid")
				if T then
					T.WalkSpeed = 16
					T.JumpPower = 50
					T.AutoRotate = _T
				end
			end
			function O:StepMovement(dt)
				local R = A and A.Character
				if not R then
					return
				end
				local T = R:FindFirstChildOfClass("Humanoid")
				local U = J:GetCharacterRoot(R)
				if not T or not U then
					return
				end
				if I.Movement.WalkSpeedEnabled then
					T.WalkSpeed = _mc(_tn(I.Movement.WalkSpeed) or 16, 0, 500)
				end
				if I.Movement.JumpPowerEnabled then
					T.UseJumpPower = _T
					T.JumpPower = _mc(_tn(I.Movement.JumpPower) or 50, 10, 300)
				end
				if I.Movement.NoclipEnabled then
					for _, V in _ip(R:GetDescendants()) do
						if V:IsA("BasePart") then
							if C.OrigPartProps[V] == nil then
								C.OrigPartProps[V] = V.CanCollide
							end
							V.CanCollide = _F
						end
					end
				elseif next(C.OrigPartProps) ~= nil then
					for V, W in _pr(C.OrigPartProps) do
						if V and V.Parent then
							V.CanCollide = W
						end
					end
					table.clear(C.OrigPartProps)
				end
				if I.Movement.FlyEnabled then
					local V = z.Workspace.CurrentCamera
					if not P or P.Parent ~= U then
						P = _iw("BodyVelocity")
						P.MaxForce = _vn(1e5, 1e5, 1e5)
						P.Parent = U
					end
					if not Q or Q.Parent ~= U then
						Q = _iw("BodyGyro")
						Q.MaxTorque = _vn(1e5, 1e5, 1e5)
						Q.P = 1e4
						Q.Parent = U
					end
					if V then
						local W = _V3.zero
						if z.UserInputService:IsKeyDown(Enum.KeyCode.W) then
							W += V.CFrame.LookVector
						end
						if z.UserInputService:IsKeyDown(Enum.KeyCode.S) then
							W -= V.CFrame.LookVector
						end
						if z.UserInputService:IsKeyDown(Enum.KeyCode.A) then
							W -= V.CFrame.RightVector
						end
						if z.UserInputService:IsKeyDown(Enum.KeyCode.D) then
							W += V.CFrame.RightVector
						end
						if z.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
							W += _V3.yAxis
						end
						if z.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
							W -= _V3.yAxis
						end
						P.Velocity = (W.Magnitude > 0 and W.Unit * (I.Movement.FlySpeed or 75)) or _V3.zero
						Q.CFrame = V.CFrame
					end
				else
					if P then
						P:Destroy()
						P = nil
					end
					if Q then
						Q:Destroy()
						Q = nil
					end
				end
				if I.Movement.SpinBotEnabled then
					C.SpinAngle = (C.SpinAngle + (I.Movement.SpinSpeed or 24) * dt * 30) % 360
					T.AutoRotate = _F
					U.CFrame = _cf(U.Position) * _ca(0, _mr(C.SpinAngle), 0)
				else
					T.AutoRotate = _T
				end
				if I.Movement.AntiVoid and U.Position.Y < -110 then
					U.AssemblyLinearVelocity = _vn(0, 75, 0)
					U.CFrame = _cf(U.Position.X, 40, U.Position.Z)
				end
				if C.Recorder.Recording then
					_tin(
						C.Recorder.Frames,
						{
							pos = { U.Position.X, U.Position.Y, U.Position.Z },
							look = { U.CFrame.LookVector.X, U.CFrame.LookVector.Y, U.CFrame.LookVector.Z },
						}
					)
				elseif C.Recorder.Playing and #C.Recorder.Frames > 0 then
					local V = C.Recorder.Frames[C.Recorder.PlayIndex]
					if V then
						local p = _vn(V.pos[1], V.pos[2], V.pos[3])
						local lv = _vn(V.look[1], V.look[2], V.look[3])
						U.CFrame = _CF.lookAt(p, p + lv)
						C.Recorder.PlayIndex += 1
						if C.Recorder.PlayIndex > #C.Recorder.Frames then
							if I.Recorder.Loop then
								C.Recorder.PlayIndex = 1
							else
								C.Recorder.Playing = _F
							end
						end
					end
				end
			end
			function O:ApplyCosmetics()
				local R = z.Workspace:FindFirstChild("ViewModels")
				if I.Cosmetics.UnlockAll then
					local T = J:GetModule("CosmeticLibrary")
					if type(T) == "table" and type(T.GetAll) == "function" then
						D("Cosmetics:UnlockProbe", function()
							T.GetAll()
						end)
					end
				end
				if R and I.Cosmetics.WrapPreset ~= "Default" then
					local T = I.Cosmetics.WrapPreset == "Neon" and Enum.Material.Neon
						or (I.Cosmetics.WrapPreset == "ForceField" and Enum.Material.ForceField)
						or Enum.Material.Glass
					for _, U in _ip(R:GetDescendants()) do
						if U:IsA("BasePart") and not U.Name:lower():find("arm") then
							U.Material = T
						end
					end
				end
			end
			function O:PlayEmote(R)
				local T = J:GetRemote("UseEmote")
				if T and T:IsA("RemoteEvent") then
					T:FireServer(R or I.Cosmetics.EmoteName or "Default")
				end
				local U = J:GetModule("MechanicsController")
				if type(U) == "table" and type(U.RecordEmote) == "function" then
					D("Cosmetics:RecordEmote", function()
						U:RecordEmote(R or I.Cosmetics.EmoteName)
					end)
				end
			end
			function O:StepSpoofer()
				if not I.Spoofer.PlayerSpoof or not A then
					return
				end
				local pg = A:FindFirstChildOfClass("PlayerGui")
				local R = { pg and pg:FindFirstChild("MainGui") or nil, z.CoreGui:FindFirstChild("RobloxGui") }
				for _, r in _ip(R) do
					if r then
						for _, T in _ip(r:GetDescendants()) do
							if (T:IsA("TextLabel") or T:IsA("TextBox")) and type(T.Text) == "string" then
								if T.Text:find(A.Name, 1, _T) then
									T.Text = T.Text:gsub(A.Name, I.Spoofer.SpoofLocalName or "ZeroPlayer")
								end
								if A.DisplayName ~= "" and T.Text:find(A.DisplayName, 1, _T) then
									T.Text = T.Text:gsub(A.DisplayName, I.Spoofer.SpoofLocalDisplay or "KatalystHub")
								end
							end
						end
					end
				end
			end
		end
		local P = {}
		do
			local Q = 3461453
			function P:SyncAntiAfk()
				if I.Automation.AntiAfk and A then
					if G.GetConnections then
						D("Misc:DisableIdledConns", function()
							for _, R in _ip(G.GetConnections(A.Idled)) do
								if R.Disable then
									R:Disable()
									_tin(C.OrigIdledConnections, R)
								end
							end
						end)
					end
				else
					for _, R in _ip(C.OrigIdledConnections) do
						if R and R.Enable then
							_pc(function()
								R:Enable()
							end)
						end
					end
					table.clear(C.OrigIdledConnections)
				end
			end
			function P:CheckPlayerForMod(R)
				if not I.Detectors.ModDetector or not R or R == A then
					return
				end
				if C.DetectedMods[R] ~= nil then
					return
				end
				D("Misc:CheckMod", function()
					local T = R:IsInGroup(Q) or R:IsInGroup(33302274)
					C.DetectedMods[R] = T
					if T then
						B:Notify({
							Title = "Moderator Detected",
							Description = ("%s is in Nosniy Games Team!"):format(R.Name),
							Type = "Warning",
							Time = 6,
						})
						if I.Detectors.ModAction == "Leave" then
							A:Kick("[KatalystHub] Moderator detected in server: " .. R.Name)
						end
					end
				end)
			end
			function P:StepAutomation(dt)
				local R = os.clock()
				if I.Detectors.HackerDetector then
					for _, T in _ip(z.Players:GetPlayers()) do
						if T ~= A and J:IsPlayerAlive(T) then
							local U = J:GetCharacterRoot(T.Character)
							if U then
								local V = C.PlayerLastPos[T]
								if V and (R - V.t) > 0.05 then
									local W = (U.Position - V.p).Magnitude / (R - V.t)
									if W > 140 and not C.DetectedHackers[T] then
										C.DetectedHackers[T] = _T
										B:Notify({
											Title = "Hacker Detected",
											Description = ("%s flagged (speed %.0f)"):format(T.Name, W),
											Type = "Warning",
											Time = 4,
										})
									end
								end
								C.PlayerLastPos[T] = { p = U.Position, t = R }
							end
						end
					end
				end
				if I.Automation.AutoQueue and (R - C.LastAutoQueueAt) > 4.0 then
					C.LastAutoQueueAt = R
					local T = J:GetModule("DuelController")
					if type(T) == "table" and type(T.JoinQueue) == "function" then
						D("Misc:AutoQueue", function()
							T:JoinQueue(I.Automation.QueueMode or "1v1")
						end)
					end
				end
				if I.Automation.AutoRespawn and A then
					local T = A.Character
					local U = T and T:FindFirstChildOfClass("Humanoid")
					if U and U.Health <= 0 then
						local r = J:GetRemote("RespawnNowRemote")
						if r and r:IsA("RemoteEvent") then
							r:FireServer()
						end
					end
				end
				if I.Automation.AutoVote and (R - C.LastAutoVoteAt) > 2.5 then
					local r = J:GetRemote("VoteEvent")
					if r and r:IsA("RemoteEvent") then
						C.LastAutoVoteAt = R
						r:FireServer(I.Automation.PreferredMap or "Arena")
					end
				end
				if I.Automation.AutoLoadout and (R - C.LastAutoLoadoutAt) > 3.5 then
					local r = J:GetRemote("PickWeaponsRemote")
					if r and r:IsA("RemoteEvent") then
						C.LastAutoLoadoutAt = R
						r:FireServer({
							I.Automation.PrimaryWeapon,
							I.Automation.SecondaryWeapon,
							I.Automation.MeleeWeapon,
							I.Automation.UtilityWeapon,
						})
					end
				end
				if (I.Automation.AutoPickupDrops or I.Automation.SubspaceTripmines) and A and A.Character then
					local T = J:GetCharacterRoot(A.Character)
					if T and G.FireTouch then
						for _, U in _ip(z.Workspace:GetDescendants()) do
							if U:IsA("BasePart") then
								local n = U.Name:lower()
								if
									I.Automation.AutoPickupDrops and (
										n:find("drop")
										or n:find("health")
										or n:find("ammo")
									)
								then
									if (U.Position - T.Position).Magnitude < 45 then
										G.FireTouch(T, U, 0)
										G.FireTouch(T, U, 1)
									end
								elseif I.Automation.SubspaceTripmines and n:find("subspace") then
									if (U.Position - T.Position).Magnitude < 35 then
										G.FireTouch(T, U, 0)
										G.FireTouch(T, U, 1)
									end
								end
							end
						end
					end
				end
				if I.ServerHop.AutoHopMinutes and I.ServerHop.AutoHopMinutes > 0 then
					if (R - C.LastHopTimerAt) >= (I.ServerHop.AutoHopMinutes * 60) then
						C.LastHopTimerAt = R
						self:HopServer()
					end
				end
			end
			function P:HopServer(R)
				local T = R or I.ServerHop.Mode or "Random"
				if not G.Request then
					z.TeleportService:Teleport(game.PlaceId, A)
					return
				end
				D("Misc:HopServer", function()
					local U = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(
						game.PlaceId
					)
					local V = G.Request({ Url = U, Method = "GET" })
					local W = V and (V.Body or V.body)
					local X = W and z.HttpService:JSONDecode(W)
					local Y = {}
					if X and type(X.data) == "table" then
						for _, Z in _ip(X.data) do
							local aa = _tn(Z.playing) or 0
							local ab = _tn(Z.maxPlayers) or 12
							if
								Z.id ~= game.JobId
								and aa < ab
								and aa >= (I.ServerHop.MinPlayers or 1)
								and aa <= (I.ServerHop.MaxPlayers or 12)
							then
								_tin(Y, Z)
							end
						end
					end
					if #Y == 0 then
						z.TeleportService:Teleport(game.PlaceId, A)
						return
					end
					if T == "Smallest" then
						table.sort(Y, function(a, b)
							return (a.playing or 0) < (b.playing or 0)
						end)
						z.TeleportService:TeleportToPlaceInstance(game.PlaceId, Y[1].id, A)
					elseif T == "Fullest" then
						table.sort(Y, function(a, b)
							return (a.playing or 0) > (b.playing or 0)
						end)
						z.TeleportService:TeleportToPlaceInstance(game.PlaceId, Y[1].id, A)
					elseif T == "Lowest Ping" then
						table.sort(Y, function(a, b)
							return (a.ping or 999) < (b.ping or 999)
						end)
						z.TeleportService:TeleportToPlaceInstance(game.PlaceId, Y[1].id, A)
					else
						local Z = Y[math.random(1, #Y)]
						z.TeleportService:TeleportToPlaceInstance(game.PlaceId, Z.id, A)
					end
				end)
			end
		end
		local Q = B:CreateWindow({
			Title = "Katalyst",
			SubTitle = "RIVALS",
			ConfigFolder = "KatalystHub/Rivals/configs",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightShift,
		})
		Q:AddHomeTab({
			DiscordInvite = "github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"RIVALS 1:1 Direct Port: Silent Aim, Aimbot, Triggerbot, Flickbot & Ragebot",
				"Full ItemModifiers (NoSpread, Recoil, Cooldowns, Sway/Shake/Anim disablers)",
				"Complete ESP, World/ViewModel Chams, Bullet Tracers, Sound Visualizer & Sky/Weather",
				"Movement Recorder, Cosmetics, Hacker/Mod Detector & Hop To server browser",
			},
		})
		local R = {}
		local T = Q:AddCategory("Combat")
		do
			local U = T:AddTab("Aimbot", "crosshair")
			R.TabAim = U
			local V = U:AddGroupbox("Activation", "target")
			local W = V:AddToggle("AimbotEnabled", {
				Text = "Enable Aimbot",
				Default = _F,
				Callback = function(v)
					I.Aimbot.Enabled = v
				end,
			})
			B:BindKeybind(W, { Default = Enum.UserInputType.MouseButton2, Mode = "Hold" })
			V:AddDropdown("AimbotMode", {
				Text = "Mode",
				Values = { "Hold", "Toggle", "Always" },
				Default = "Hold",
				Callback = function(v)
					I.Aimbot.Mode = v
				end,
			})
			V:AddSlider("AimbotFOV", {
				Text = "FOV",
				Min = 10,
				Max = 500,
				Default = 160,
				Suffix = "px",
				Callback = function(v)
					I.Aimbot.FOV = v
				end,
			})
			V:AddToggle("AimbotShowFOV", {
				Text = "Show FOV Circle",
				Default = _T,
				Callback = function(v)
					I.Aimbot.ShowFOV = v
				end,
			})
			V:AddColorPicker("AimbotFOVColor", {
				Text = "FOV Color",
				Default = I.Aimbot.FOVColor,
				Callback = function(c)
					I.Aimbot.FOVColor = c
				end,
			})
			V:AddToggle("AimbotTeamCheck", {
				Text = "Team Check",
				Default = _T,
				Callback = function(v)
					I.Aimbot.TeamCheck = v
				end,
			})
			V:AddToggle("AimbotVisCheck", {
				Text = "Visible Check",
				Default = _T,
				Callback = function(v)
					I.Aimbot.VisibleCheck = v
				end,
			})
			V:AddToggle("AimbotNotShielded", {
				Text = "Ignore Shielded",
				Default = _T,
				Callback = function(v)
					I.Aimbot.NotShielded = v
				end,
			})
			V:AddToggle("AimbotNotDeflect", {
				Text = "Ignore Deflecting",
				Default = _T,
				Callback = function(v)
					I.Aimbot.NotDeflecting = v
				end,
			})
			V:AddToggle("AimbotNotReload", {
				Text = "Pause While Reloading",
				Default = _F,
				Callback = function(v)
					I.Aimbot.NotReloading = v
				end,
			})
			V:AddToggle("AimbotScopedOnly", {
				Text = "Scoped In Only",
				Default = _F,
				Callback = function(v)
					I.Aimbot.ScopedIn = v
				end,
			})
			local X = U:AddGroupbox("Targeting & Lock", "sliders")
			X:AddSlider("AimSpeed", {
				Text = "Aim Speed",
				Min = 1,
				Max = 100,
				Default = 35,
				Suffix = "%",
				Callback = function(v)
					I.Aimbot.AimSpeed = v
				end,
			})
			X:AddDropdown("AimHitbox", {
				Text = "Hitbox",
				Values = { "Head", "UpperTorso", "Closest", "Weighted Random" },
				Default = "Head",
				Callback = function(v)
					I.Aimbot.Hitbox = v
				end,
			})
			X:AddSlider("AimHeadChance", {
				Text = "Head Chance",
				Min = 0,
				Max = 100,
				Default = 70,
				Suffix = "%",
				Callback = function(v)
					I.Aimbot.HeadChance = v
				end,
			})
			X:AddToggle("AimPrediction", {
				Text = "Velocity Prediction",
				Default = _F,
				Callback = function(v)
					I.Aimbot.Prediction = v
				end,
			})
			X:AddSlider("AimPredFactor", {
				Text = "Prediction Factor",
				Min = 0.01,
				Max = 0.5,
				Decimals = 2,
				Default = 0.14,
				Callback = function(v)
					I.Aimbot.PredictionFactor = v
				end,
			})
			X:AddToggle("AimPrioHackers", {
				Text = "Prioritize Hackers",
				Default = _T,
				Callback = function(v)
					I.Aimbot.PrioritizeHackers = v
				end,
			})
			X:AddDivider()
			local Y = X:AddToggle("TargetLock", {
				Text = "Target Lock",
				Default = _F,
				Callback = function(v)
					I.TargetLock.Enabled = v
					if v then
						C.TargetLockPlayer =
							J:SelectBestTarget({ FOV = 9999, TeamCheck = I.Aimbot.TeamCheck, VisibleCheck = _F })
					else
						C.TargetLockPlayer = nil
					end
				end,
			})
			B:BindKeybind(Y, { Default = Enum.KeyCode.Y, Mode = "Toggle" })
			X:AddToggle("TargetLockAuto", {
				Text = "Auto Lock Best",
				Default = _F,
				Callback = function(v)
					I.TargetLock.AutoLock = v
				end,
			})
			X:AddToggle("TargetLockInd", {
				Text = "Show Lock Indicator",
				Default = _T,
				Callback = function(v)
					I.TargetLock.ShowIndicator = v
				end,
			})
		end
		do
			local U = T:AddTab("Silent Aim", "zap")
			R.TabSilent = U
			local V = U:AddGroupbox("Activation", "zap")
			local W = V:AddToggle("SilentEnabled", {
				Text = "Enable Silent Aim",
				Default = _F,
				Callback = function(v)
					I.SilentAim.Enabled = v
					if v then
						K:InstallNamecallHook()
					end
				end,
			})
			B:BindKeybind(W, { Default = Enum.KeyCode.T, Mode = "Toggle" })
			V:AddSlider("SilentChance", {
				Text = "Activation Chance",
				Min = 0,
				Max = 100,
				Default = 100,
				Suffix = "%",
				Callback = function(v)
					I.SilentAim.ActivationChance = v
				end,
			})
			V:AddSlider("SilentFOV", {
				Text = "Silent FOV",
				Min = 10,
				Max = 700,
				Default = 220,
				Suffix = "px",
				Callback = function(v)
					I.SilentAim.FOV = v
				end,
			})
			V:AddToggle("SilentShowFOV", {
				Text = "Show Silent FOV",
				Default = _F,
				Callback = function(v)
					I.SilentAim.ShowFOV = v
				end,
			})
			V:AddColorPicker("SilentFOVColor", {
				Text = "Silent FOV Color",
				Default = I.SilentAim.FOVColor,
				Callback = function(c)
					I.SilentAim.FOVColor = c
				end,
			})
			V:AddToggle("SilentTeam", {
				Text = "Team Check",
				Default = _T,
				Callback = function(v)
					I.SilentAim.TeamCheck = v
				end,
			})
			V:AddToggle("SilentVis", {
				Text = "Visible Check",
				Default = _T,
				Callback = function(v)
					I.SilentAim.VisibleCheck = v
				end,
			})
			V:AddToggle("SilentWallbang", {
				Text = "Wallbang (Bypass Ray Filter)",
				Default = _F,
				Callback = function(v)
					I.SilentAim.Wallbang = v
				end,
			})
			local X = U:AddGroupbox("Targeting & Manipulation", "crosshair")
			X:AddDropdown("SilentHitbox", {
				Text = "Hitbox",
				Values = { "Head", "UpperTorso", "Closest", "Weighted Random" },
				Default = "Head",
				Callback = function(v)
					I.SilentAim.Hitbox = v
				end,
			})
			X:AddSlider("SilentHeadChance", {
				Text = "Head Chance",
				Min = 0,
				Max = 100,
				Default = 80,
				Suffix = "%",
				Callback = function(v)
					I.SilentAim.HeadChance = v
				end,
			})
			X:AddDropdown("SilentManip", {
				Text = "Manipulate",
				Values = { "Off", "OnBestTarget" },
				Default = "Off",
				Callback = function(v)
					I.SilentAim.Manipulate = v
				end,
			})
			X:AddToggle("SilentPrioHackers", {
				Text = "Prioritize Hackers",
				Default = _T,
				Callback = function(v)
					I.SilentAim.PrioritizeHackers = v
				end,
			})
		end
		do
			local U = T:AddTab("Trigger & Flick", "mouse-pointer")
			R.TabTF = U
			local V = U:AddGroupbox("Triggerbot", "crosshair")
			local W = V:AddToggle("TriggerEnabled", {
				Text = "Enable Triggerbot",
				Default = _F,
				Callback = function(v)
					I.Triggerbot.Enabled = v
				end,
			})
			B:BindKeybind(W, { Default = Enum.KeyCode.Unknown, Mode = "Toggle" })
			V:AddSlider("TriggerDelay", {
				Text = "Shot Delay",
				Min = 0,
				Max = 500,
				Default = 20,
				Suffix = "ms",
				Callback = function(v)
					I.Triggerbot.ShotDelay = v
				end,
			})
			V:AddSlider("TriggerCooldown", {
				Text = "Cooldown",
				Min = 10,
				Max = 1000,
				Default = 75,
				Suffix = "ms",
				Callback = function(v)
					I.Triggerbot.Cooldown = v
				end,
			})
			V:AddToggle("TriggerTeam", {
				Text = "Team Check",
				Default = _T,
				Callback = function(v)
					I.Triggerbot.TeamCheck = v
				end,
			})
			V:AddToggle("TriggerHeadOnly", {
				Text = "Head Only",
				Default = _F,
				Callback = function(v)
					I.Triggerbot.HeadOnly = v
				end,
			})
			local X = U:AddGroupbox("Flickbot", "zap")
			local Y = X:AddToggle("FlickEnabled", {
				Text = "Enable Flickbot",
				Default = _F,
				Callback = function(v)
					I.Flickbot.Enabled = v
				end,
			})
			B:BindKeybind(Y, { Default = Enum.KeyCode.F, Mode = "Toggle" })
			X:AddToggle("FlickShoot", {
				Text = "Auto Shoot",
				Default = _T,
				Callback = function(v)
					I.Flickbot.AutoShoot = v
				end,
			})
			X:AddSlider("FlickCooldown", {
				Text = "Cooldown",
				Min = 25,
				Max = 2000,
				Default = 250,
				Suffix = "ms",
				Callback = function(v)
					I.Flickbot.Cooldown = v
				end,
			})
			X:AddSlider("FlickDuration", {
				Text = "Flick Duration",
				Min = 20,
				Max = 500,
				Default = 110,
				Suffix = "ms",
				Callback = function(v)
					I.Flickbot.FlickDuration = v
				end,
			})
			X:AddSlider("FlickCurvature", {
				Text = "Curvature",
				Min = 0,
				Max = 100,
				Default = 12,
				Callback = function(v)
					I.Flickbot.Curvature = v
				end,
			})
			X:AddSlider("FlickHumanness", {
				Text = "Humanness",
				Min = 0,
				Max = 100,
				Default = 30,
				Callback = function(v)
					I.Flickbot.Humanness = v
				end,
			})
			X:AddSlider("FlickFOV", {
				Text = "Flick FOV",
				Min = 30,
				Max = 700,
				Default = 300,
				Suffix = "px",
				Callback = function(v)
					I.Flickbot.FOV = v
				end,
			})
		end
		do
			local U = T:AddTab("Ragebot", "flame")
			R.TabRage = U
			local V = U:AddGroupbox("Ragebot Core", "flame")
			local W = V:AddToggle("RageEnabled", {
				Text = "Enable Ragebot",
				Default = _F,
				Callback = function(v)
					I.Ragebot.Enabled = v
					if v then
						K:InstallNamecallHook()
					end
				end,
			})
			B:BindKeybind(W, { Default = Enum.KeyCode.Unknown, Mode = "Toggle" })
			V:AddSlider("RageStability", {
				Text = "Stability",
				Min = 0,
				Max = 1,
				Decimals = 2,
				Default = 0.15,
				Suffix = "s",
				Callback = function(v)
					I.Ragebot.Stability = v
				end,
			})
			V:AddSlider("RageFrames", {
				Text = "Shoot Frames",
				Min = 1,
				Max = 10,
				Default = 1,
				Callback = function(v)
					I.Ragebot.ShootFrames = v
				end,
			})
			V:AddToggle("RagePrioHackers", {
				Text = "Prioritize Hackers",
				Default = _T,
				Callback = function(v)
					I.Ragebot.PrioritizeHackers = v
				end,
			})
			V:AddToggle("RageHealthLead", {
				Text = "Utilize Health Lead",
				Default = _T,
				Callback = function(v)
					I.Ragebot.UtilizeHealthLead = v
				end,
			})
			V:AddToggle("RageAntiKatana", {
				Text = "Anti Katana",
				Default = _T,
				Callback = function(v)
					I.Ragebot.AntiKatana = v
				end,
			})
			V:AddDropdown("RageOnEmpty", {
				Text = "On Empty",
				Values = { "SwapOrReload", "Reload", "Swap" },
				Default = "SwapOrReload",
				Callback = function(v)
					I.Ragebot.OnEmpty = v
				end,
			})
			local X = U:AddGroupbox("Evasion", "wind")
			X:AddDropdown("RageEvasion", {
				Text = "Evasion Mode",
				Values = { "Off", "Random", "ProjectileBreaker", "Translocate" },
				Default = "Off",
				Callback = function(v)
					I.Ragebot.EvasionMode = v
				end,
			})
			X:AddToggle("RageAnchorChar", {
				Text = "Anchor From Character",
				Default = _T,
				Callback = function(v)
					I.Ragebot.AnchorFromCharacter = v
				end,
			})
			X:AddSlider("RageRadius", {
				Text = "Base Radius",
				Min = 10,
				Max = 300,
				Default = 100,
				Callback = function(v)
					I.Ragebot.BaseRadius = v
				end,
			})
			X:AddSlider("RageRandFactor", {
				Text = "Radius Random Factor",
				Min = 0,
				Max = 1,
				Decimals = 2,
				Default = 0.5,
				Callback = function(v)
					I.Ragebot.RadiusRandomFactor = v
				end,
			})
			X:AddSlider("RageDepthUp", {
				Text = "Depth Up",
				Min = -30,
				Max = 80,
				Default = 18,
				Callback = function(v)
					I.Ragebot.DepthUp = v
				end,
			})
			X:AddSlider("RageInterval", {
				Text = "Reposition Interval",
				Min = 0.05,
				Max = 2,
				Decimals = 2,
				Default = 0.3,
				Suffix = "s",
				Callback = function(v)
					I.Ragebot.RepositionInterval = v
				end,
			})
		end
		do
			local U = T:AddTab("Item Modifiers", "wrench")
			R.TabMods = U
			local V = U:AddGroupbox("Weapon Stats", "sliders")
			V:AddToggle("ModNoSpread", {
				Text = "No Spread",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoSpread = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddToggle("ModRecoil", {
				Text = "Reduce Recoil",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.RecoilEnabled = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddSlider("ModRecoilVal", {
				Text = "Recoil Reduction",
				Min = 0,
				Max = 100,
				Default = 75,
				Suffix = "%",
				Callback = function(v)
					I.ItemModifiers.RecoilReduction = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddToggle("ModFireCD", {
				Text = "Modify Fire Cooldown",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.FireCooldownEnabled = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddSlider("ModFireCDVal", {
				Text = "Fire Cooldown",
				Min = 5,
				Max = 100,
				Default = 25,
				Suffix = "%",
				Callback = function(v)
					I.ItemModifiers.FireCooldown = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddToggle("ModAimCD", {
				Text = "Modify Aim Cooldown",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.AimCooldownEnabled = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddSlider("ModAimCDVal", {
				Text = "Aim Cooldown",
				Min = 5,
				Max = 100,
				Default = 25,
				Suffix = "%",
				Callback = function(v)
					I.ItemModifiers.AimCooldown = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddToggle("ModAuto", {
				Text = "Automatic Weapon",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.AutomaticWeapon = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddToggle("ModMeleeRange", {
				Text = "Extend Melee Range",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.ExtendMeleeRange = v
					K:ApplyItemModifiers()
				end,
			})
			V:AddSlider("ModMeleeRangeVal", {
				Text = "Melee Range Mult",
				Min = 1,
				Max = 5,
				Decimals = 1,
				Default = 2,
				Suffix = "x",
				Callback = function(v)
					I.ItemModifiers.MeleeRange = v
					K:ApplyItemModifiers()
				end,
			})
			local W = U:AddGroupbox("Camera & Animation Disablers", "eye-off")
			W:AddToggle("ModNoMotion", {
				Text = "No Motion",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoMotion = v
				end,
			})
			W:AddToggle("ModNoShake", {
				Text = "No Camera Shake",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoCameraShake = v
				end,
			})
			W:AddToggle("ModNoSway", {
				Text = "No Camera Sway",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoCameraSway = v
					K:ApplyItemModifiers()
				end,
			})
			W:AddToggle("ModNoShootAnim", {
				Text = "No Shoot Animation",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoShootAnimation = v
				end,
			})
			W:AddToggle("ModNoSprintAnim", {
				Text = "No Sprint Animation",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoSprintAnimation = v
				end,
			})
			W:AddToggle("ModNoEquipAnim", {
				Text = "No Equip Animation",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoEquipAnimation = v
				end,
			})
			W:AddToggle("ModNoReloadAnim", {
				Text = "No Reload Animation",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.NoReloadAnimation = v
				end,
			})
			W:AddToggle("ModInfDoubleJump", {
				Text = "Infinite Double Jumps",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.InfiniteDoubleJumps = v
				end,
			})
			W:AddToggle("ModGrenadeFuse", {
				Text = "Grenade Explode On Impact",
				Default = _F,
				Callback = function(v)
					I.ItemModifiers.GrenadeImpact = v
					K:ApplyItemModifiers()
				end,
			})
			W:AddButton({
				Text = "Restore Weapon Defaults",
				Func = function()
					K:RestoreWeaponFields()
				end,
			})
		end
		do
			local U = T:AddTab("Hit & Elimination", "bell")
			R.TabFb = U
			local V = U:AddGroupbox("Player Hit", "volume-2")
			V:AddToggle("HitSoundEn", {
				Text = "Headshot / Hit Sound",
				Default = _F,
				Callback = function(v)
					I.PlayerHit.SoundEnabled = v
				end,
			})
			V:AddDropdown("HitSoundPreset", {
				Text = "Hit Sound Preset",
				Values = { "Quake Hitsound", "Bell", "Rust", "Skeet", "Neverlose" },
				Default = "Quake Hitsound",
				Callback = function(v)
					I.PlayerHit.SoundPreset = v
				end,
			})
			V:AddInput("HitCustomId", {
				Text = "Custom Asset ID",
				Default = "",
				Placeholder = "rbxassetid://...",
				Callback = function(v)
					I.PlayerHit.CustomSoundId = v
				end,
			})
			V:AddSlider("HitVol", {
				Text = "Volume",
				Min = 0.1,
				Max = 3,
				Decimals = 1,
				Default = 1,
				Callback = function(v)
					I.PlayerHit.Volume = v
				end,
			})
			V:AddSlider("HitPitch", {
				Text = "Pitch",
				Min = 0.5,
				Max = 2,
				Decimals = 1,
				Default = 1,
				Callback = function(v)
					I.PlayerHit.Pitch = v
				end,
			})
			V:AddToggle("HitNotify", {
				Text = "Hit Notification",
				Default = _F,
				Callback = function(v)
					I.PlayerHit.NotifyEnabled = v
				end,
			})
			V:AddToggle("HitChams", {
				Text = "Hit Chams",
				Default = _F,
				Callback = function(v)
					I.PlayerHit.ChamsEnabled = v
				end,
			})
			V:AddColorPicker("HitChamsCol", {
				Text = "Hit Chams Color",
				Default = I.PlayerHit.ChamsColor,
				Callback = function(c)
					I.PlayerHit.ChamsColor = c
				end,
			})
			V:AddToggle("HitFlash", {
				Text = "Hit Flash",
				Default = _F,
				Callback = function(v)
					I.PlayerHit.FlashEnabled = v
				end,
			})
			local W = U:AddGroupbox("Player Elimination", "skull")
			W:AddToggle("ElimSoundEn", {
				Text = "Elimination Sound",
				Default = _F,
				Callback = function(v)
					I.PlayerElimination.SoundEnabled = v
				end,
			})
			W:AddToggle("ElimNotify", {
				Text = "Elimination Notification",
				Default = _F,
				Callback = function(v)
					I.PlayerElimination.NotifyEnabled = v
				end,
			})
			W:AddToggle("ElimChams", {
				Text = "Elimination Chams",
				Default = _F,
				Callback = function(v)
					I.PlayerElimination.ChamsEnabled = v
				end,
			})
			W:AddColorPicker("ElimChamsCol", {
				Text = "Elimination Chams Color",
				Default = I.PlayerElimination.ChamsColor,
				Callback = function(c)
					I.PlayerElimination.ChamsColor = c
				end,
			})
			W:AddToggle("KillFlash", {
				Text = "Kill Flash",
				Default = _F,
				Callback = function(v)
					I.PlayerElimination.KillFlashEnabled = v
				end,
			})
		end
		local U = Q:AddCategory("Visuals")
		do
			local V = U:AddTab("Player ESP", "eye")
			R.TabEsp = V
			local W = V:AddGroupbox("Enemy & Team ESP", "users")
			W:AddToggle("EspEnemy", {
				Text = "Enemy ESP",
				Default = _F,
				Callback = function(v)
					I.Esp.EnemyEnabled = v
				end,
			})
			W:AddColorPicker("EspEnemyCol", {
				Text = "Enemy Color",
				Default = I.Esp.EnemyColor,
				Callback = function(c)
					I.Esp.EnemyColor = c
				end,
			})
			W:AddToggle("EspTeam", {
				Text = "Team ESP",
				Default = _F,
				Callback = function(v)
					I.Esp.TeamEnabled = v
				end,
			})
			W:AddColorPicker("EspTeamCol", {
				Text = "Team Color",
				Default = I.Esp.TeamColor,
				Callback = function(c)
					I.Esp.TeamColor = c
				end,
			})
			W:AddToggle("EspBox", {
				Text = "Box",
				Default = _T,
				Callback = function(v)
					I.Esp.Box = v
				end,
			})
			W:AddToggle("EspName", {
				Text = "Name",
				Default = _T,
				Callback = function(v)
					I.Esp.Name = v
				end,
			})
			W:AddToggle("EspDispName", {
				Text = "Use DisplayedName",
				Default = _T,
				Callback = function(v)
					I.Esp.DisplayedName = v
				end,
			})
			W:AddToggle("EspHealth", {
				Text = "Health Bar",
				Default = _T,
				Callback = function(v)
					I.Esp.Health = v
				end,
			})
			W:AddToggle("EspDist", {
				Text = "Distance",
				Default = _T,
				Callback = function(v)
					I.Esp.Distance = v
				end,
			})
			W:AddToggle("EspWeapon", {
				Text = "Equipped Weapon",
				Default = _T,
				Callback = function(v)
					I.Esp.Weapon = v
				end,
			})
			W:AddToggle("EspSkel", {
				Text = "Skeleton",
				Default = _F,
				Callback = function(v)
					I.Esp.Skeleton = v
				end,
			})
			W:AddToggle("EspHeadDot", {
				Text = "Head Marker",
				Default = _F,
				Callback = function(v)
					I.Esp.HeadMarker = v
				end,
			})
			W:AddToggle("EspTracer", {
				Text = "Screen Tracers",
				Default = _F,
				Callback = function(v)
					I.Esp.Tracer = v
				end,
			})
			W:AddSlider("EspMaxDist", {
				Text = "Max Distance",
				Min = 100,
				Max = 2500,
				Default = 1200,
				Suffix = "m",
				Callback = function(v)
					I.Esp.MaxDistance = v
				end,
			})
			W:AddSlider("EspTextSize", {
				Text = "Text Size",
				Min = 10,
				Max = 24,
				Default = 14,
				Callback = function(v)
					I.Esp.TextSize = v
				end,
			})
		end
		do
			local V = U:AddTab("Chams & ViewModel", "layers")
			R.TabChams = V
			local W = V:AddGroupbox("Chams", "sparkles")
			W:AddToggle("CharChams", {
				Text = "Character Chams",
				Default = _F,
				Callback = function(v)
					I.Chams.CharacterEnabled = v
				end,
			})
			W:AddDropdown("CharChamMat", {
				Text = "Material",
				Values = { "Ghost", "Flat", "Foil", "Glass", "Original" },
				Default = "Ghost",
				Callback = function(v)
					I.Chams.CharacterMaterial = v
				end,
			})
			W:AddColorPicker("CharChamCol", {
				Text = "Character Color",
				Default = I.Chams.CharacterColor,
				Callback = function(c)
					I.Chams.CharacterColor = c
				end,
			})
			W:AddSlider("CharChamTrans", {
				Text = "Transparency",
				Min = 0,
				Max = 1,
				Decimals = 2,
				Default = 0.35,
				Callback = function(v)
					I.Chams.CharacterTransparency = v
				end,
			})
			W:AddToggle("CharStripTex", {
				Text = "Strip Textures / Clothing",
				Default = _F,
				Callback = function(v)
					I.Chams.StripTextures = v
				end,
			})
			W:AddToggle("ArmsChams", {
				Text = "Arms Chams",
				Default = _F,
				Callback = function(v)
					I.Chams.ArmsEnabled = v
				end,
			})
			W:AddColorPicker("ArmsChamCol", {
				Text = "Arms Color",
				Default = I.Chams.ArmsColor,
				Callback = function(c)
					I.Chams.ArmsColor = c
				end,
			})
			W:AddToggle("ItemChams", {
				Text = "Item Chams",
				Default = _F,
				Callback = function(v)
					I.Chams.ItemEnabled = v
				end,
			})
			W:AddColorPicker("ItemChamCol", {
				Text = "Item Color",
				Default = I.Chams.ItemColor,
				Callback = function(c)
					I.Chams.ItemColor = c
				end,
			})
			W:AddToggle("ArmsWire", {
				Text = "Arms Wireframe",
				Default = _F,
				Callback = function(v)
					I.Chams.ArmsWireframe = v
				end,
			})
			W:AddToggle("ItemWire", {
				Text = "Item Wireframe",
				Default = _F,
				Callback = function(v)
					I.Chams.ItemWireframe = v
				end,
			})
			local X = V:AddGroupbox("ViewModel & Cleaners", "sliders")
			X:AddToggle("VMOffsetEn", {
				Text = "ViewModel Offset",
				Default = _F,
				Callback = function(v)
					I.Chams.ViewModelOffsetEnabled = v
				end,
			})
			X:AddSlider("VMX", {
				Text = "Offset X",
				Min = -4,
				Max = 4,
				Decimals = 2,
				Default = 0,
				Callback = function(v)
					I.Chams.OffsetX = v
				end,
			})
			X:AddSlider("VMY", {
				Text = "Offset Y",
				Min = -4,
				Max = 4,
				Decimals = 2,
				Default = 0,
				Callback = function(v)
					I.Chams.OffsetY = v
				end,
			})
			X:AddSlider("VMZ", {
				Text = "Offset Z",
				Min = -4,
				Max = 4,
				Decimals = 2,
				Default = 0,
				Callback = function(v)
					I.Chams.OffsetZ = v
				end,
			})
			X:AddDivider()
			X:AddToggle("CleanADS", {
				Text = "Hide ADS Vignette",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideADSVignette = v
				end,
			})
			X:AddToggle("CleanScope", {
				Text = "Hide Scope Overlay",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideScopeOverlay = v
				end,
			})
			X:AddToggle("CleanReticle", {
				Text = "Hide Scope Reticle",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideScopeReticle = v
				end,
			})
			X:AddToggle("CleanMuzzle", {
				Text = "Hide Muzzle Flash",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideMuzzleFlash = v
					K:ApplyItemModifiers()
				end,
			})
			X:AddToggle("CleanHitmarker", {
				Text = "Hide Hitmarker",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideHitmarker = v
				end,
			})
			X:AddToggle("CleanTracers", {
				Text = "Hide Game Tracers",
				Default = _F,
				Callback = function(v)
					I.VisualCleaners.HideGameTracers = v
				end,
			})
		end
		do
			local V = U:AddTab("Tracers & Sound", "activity")
			R.TabTS = V
			local W = V:AddGroupbox("Bullet Tracers", "zap")
			W:AddToggle("TracersEn", {
				Text = "Enable Bullet Tracers",
				Default = _F,
				Callback = function(v)
					I.BulletTracers.Enabled = v
				end,
			})
			W:AddDropdown("TracerStyle", {
				Text = "Style",
				Values = { "Plain", "Beam", "Lightning", "Trail", "Heartrate", "Chain", "Glitch", "Swirl" },
				Default = "Beam",
				Callback = function(v)
					I.BulletTracers.Style = v
				end,
			})
			W:AddColorPicker("TracerCol", {
				Text = "Color",
				Default = I.BulletTracers.Color,
				Callback = function(c)
					I.BulletTracers.Color = c
				end,
			})
			W:AddSlider("TracerWidth", {
				Text = "Width",
				Min = 0.05,
				Max = 2,
				Decimals = 2,
				Default = 0.35,
				Callback = function(v)
					I.BulletTracers.Width = v
				end,
			})
			W:AddSlider("TracerLife", {
				Text = "Lifetime",
				Min = 0.1,
				Max = 5,
				Decimals = 1,
				Default = 1.1,
				Suffix = "s",
				Callback = function(v)
					I.BulletTracers.Lifetime = v
				end,
			})
			W:AddToggle("TracerGlow", {
				Text = "Glow",
				Default = _T,
				Callback = function(v)
					I.BulletTracers.Glow = v
				end,
			})
			local X = V:AddGroupbox("Sound Visualizer", "volume-2")
			X:AddToggle("SoundVisEn", {
				Text = "Enable Sound Visualizer",
				Default = _F,
				Callback = function(v)
					I.SoundVisualizer.Enabled = v
				end,
			})
			X:AddDropdown("SoundVisFilter", {
				Text = "Filter",
				Values = { "All", "Enemy", "Team", "Self" },
				Default = "Enemy",
				Callback = function(v)
					I.SoundVisualizer.Filter = v
				end,
			})
			X:AddToggle("SoundVisSteps", {
				Text = "Footsteps",
				Default = _T,
				Callback = function(v)
					I.SoundVisualizer.Footsteps = v
				end,
			})
			X:AddToggle("SoundVisOther", {
				Text = "Other Sounds",
				Default = _T,
				Callback = function(v)
					I.SoundVisualizer.Other = v
				end,
			})
			X:AddSlider("SoundVisMinVol", {
				Text = "Min Volume",
				Min = 0,
				Max = 1,
				Decimals = 2,
				Default = 0.05,
				Callback = function(v)
					I.SoundVisualizer.MinVolume = v
				end,
			})
		end
		do
			local V = U:AddTab("Camera & World", "sun")
			R.TabCam = V
			local W = V:AddGroupbox("Camera & Crosshair", "camera")
			W:AddToggle("CamFovEn", {
				Text = "Camera FOV",
				Default = _F,
				Callback = function(v)
					I.Camera.FovEnabled = v
				end,
			})
			W:AddSlider("CamFovVal", {
				Text = "FOV",
				Min = 30,
				Max = 120,
				Default = 90,
				Callback = function(v)
					I.Camera.Fov = v
				end,
			})
			W:AddToggle("CamThirdP", {
				Text = "Third Person",
				Default = _F,
				Callback = function(v)
					I.Camera.ThirdPerson = v
				end,
			})
			W:AddToggle("CamStretched", {
				Text = "Stretched Resolution",
				Default = _F,
				Callback = function(v)
					I.Camera.StretchedEnabled = v
				end,
			})
			W:AddSlider("CamStretchedY", {
				Text = "Vertical Scale",
				Min = 0.5,
				Max = 1.3,
				Decimals = 2,
				Default = 0.78,
				Callback = function(v)
					I.Camera.StretchedY = v
				end,
			})
			W:AddToggle("CamBlur", {
				Text = "Motion Blur",
				Default = _F,
				Callback = function(v)
					I.Camera.MotionBlurEnabled = v
				end,
			})
			W:AddDivider()
			W:AddToggle("CrosshairEn", {
				Text = "Custom Crosshair",
				Default = _F,
				Callback = function(v)
					I.CustomCrosshair.Enabled = v
				end,
			})
			W:AddDropdown("CrosshairStyle", {
				Text = "Style",
				Values = { "Lines", "Image", "Text" },
				Default = "Lines",
				Callback = function(v)
					I.CustomCrosshair.Style = v
				end,
			})
			W:AddColorPicker("CrosshairCol", {
				Text = "Crosshair Color",
				Default = I.CustomCrosshair.Color,
				Callback = function(c)
					I.CustomCrosshair.Color = c
				end,
			})
			W:AddSlider("CrosshairLen", {
				Text = "Line Length",
				Min = 2,
				Max = 30,
				Default = 10,
				Callback = function(v)
					I.CustomCrosshair.Length = v
				end,
			})
			W:AddSlider("CrosshairGap", {
				Text = "Gap",
				Min = 0,
				Max = 20,
				Default = 5,
				Callback = function(v)
					I.CustomCrosshair.Gap = v
				end,
			})
			W:AddToggle("CrosshairRot", {
				Text = "Spin Crosshair",
				Default = _F,
				Callback = function(v)
					I.CustomCrosshair.RotationEnabled = v
				end,
			})
			local X = V:AddGroupbox("Lighting, Sky & Weather", "cloud-lightning")
			X:AddToggle("LightOverride", {
				Text = "Override Lighting",
				Default = _F,
				Callback = function(v)
					I.Lighting.Override = v
				end,
			})
			X:AddColorPicker("LightAmbient", {
				Text = "Ambient",
				Default = I.Lighting.Ambient,
				Callback = function(c)
					I.Lighting.Ambient = c
				end,
			})
			X:AddSlider("LightTime", {
				Text = "Clock Time",
				Min = 0,
				Max = 24,
				Decimals = 1,
				Default = 14,
				Callback = function(v)
					I.Lighting.ClockTime = v
				end,
			})
			X:AddToggle("CCEnabled", {
				Text = "Color Correction",
				Default = _F,
				Callback = function(v)
					I.Lighting.CCEnabled = v
				end,
			})
			X:AddSlider("CCSat", {
				Text = "Saturation",
				Min = -1,
				Max = 1,
				Decimals = 2,
				Default = 0,
				Callback = function(v)
					I.Lighting.Saturation = v
				end,
			})
			X:AddSlider("CCBright", {
				Text = "Brightness",
				Min = -1,
				Max = 1,
				Decimals = 2,
				Default = 0,
				Callback = function(v)
					I.Lighting.Brightness = v
				end,
			})
			X:AddToggle("SunRaysEn", {
				Text = "Sun Rays",
				Default = _F,
				Callback = function(v)
					I.Lighting.SunRaysEnabled = v
				end,
			})
			X:AddToggle("AtmoEn", {
				Text = "Atmosphere",
				Default = _F,
				Callback = function(v)
					I.Lighting.AtmosphereEnabled = v
				end,
			})
			X:AddDropdown("SkyboxPreset", {
				Text = "Skybox",
				Values = { "Default", "PurpleSpace", "BlueSpace" },
				Default = "Default",
				Callback = function(v)
					I.SkyWeather.Skybox = v
				end,
			})
			X:AddDropdown("WeatherType", {
				Text = "Weather",
				Values = { "None", "Rain", "Snow", "Blizzard" },
				Default = "None",
				Callback = function(v)
					I.SkyWeather.Weather = v
				end,
			})
			X:AddToggle("WeatherLightning", {
				Text = "Enable Lightning",
				Default = _F,
				Callback = function(v)
					I.SkyWeather.LightningEnabled = v
				end,
			})
		end
		local V = Q:AddCategory("Player")
		do
			local W = V:AddTab("Movement", "wind")
			R.TabMove = W
			local X = W:AddGroupbox("Speed, Jump & Physics", "activity")
			X:AddToggle("WalkSpeedEn", {
				Text = "WalkSpeed",
				Default = _F,
				Callback = function(v)
					I.Movement.WalkSpeedEnabled = v
					if not v then
						O:RestoreMovement()
					end
				end,
			})
			X:AddSlider("WalkSpeedVal", {
				Text = "WalkSpeed Value",
				Min = 0,
				Max = 500,
				Default = 16,
				Callback = function(v)
					I.Movement.WalkSpeed = v
				end,
			})
			X:AddToggle("JumpPowerEn", {
				Text = "JumpPower",
				Default = _F,
				Callback = function(v)
					I.Movement.JumpPowerEnabled = v
					if not v then
						O:RestoreMovement()
					end
				end,
			})
			X:AddSlider("JumpPowerVal", {
				Text = "JumpPower Value",
				Min = 20,
				Max = 250,
				Default = 50,
				Callback = function(v)
					I.Movement.JumpPower = v
				end,
			})
			X:AddToggle("HighJumpEn", {
				Text = "High Jump Boost",
				Default = _F,
				Callback = function(v)
					I.Movement.HighJumpEnabled = v
				end,
			})
			local Y = X:AddToggle("FlyEn", {
				Text = "Fly",
				Default = _F,
				Callback = function(v)
					I.Movement.FlyEnabled = v
				end,
			})
			B:BindKeybind(Y, { Default = Enum.KeyCode.G, Mode = "Toggle" })
			X:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Min = 15,
				Max = 300,
				Default = 75,
				Callback = function(v)
					I.Movement.FlySpeed = v
				end,
			})
			local Z = X:AddToggle("NoclipEn", {
				Text = "Noclip",
				Default = _F,
				Callback = function(v)
					I.Movement.NoclipEnabled = v
				end,
			})
			B:BindKeybind(Z, { Default = Enum.KeyCode.N, Mode = "Toggle" })
			X:AddToggle("SpinEn", {
				Text = "SpinBot",
				Default = _F,
				Callback = function(v)
					I.Movement.SpinBotEnabled = v
					if v then
						K:InstallNamecallHook()
					end
				end,
			})
			X:AddSlider("SpinSpeed", {
				Text = "Spin Speed",
				Min = 1,
				Max = 60,
				Default = 24,
				Callback = function(v)
					I.Movement.SpinSpeed = v
				end,
			})
			X:AddDropdown("SpinPitch", {
				Text = "Anti-Aim Pitch",
				Values = { "Off", "Down", "Up", "Jitter" },
				Default = "Off",
				Callback = function(v)
					I.Movement.SpinPitch = v
				end,
			})
			X:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(v)
					I.Movement.AntiVoid = v
				end,
			})
			local aa = W:AddGroupbox("Movement Recorder", "disc")
			aa:AddInput("RecName", {
				Text = "Route Name",
				Default = "ArenaRoute",
				Callback = function(v)
					I.Recorder.RouteName = v
				end,
			})
			aa:AddButton({
				Text = "Start Recording",
				Func = function()
					C.Recorder.Frames = {}
					C.Recorder.Recording = _T
					C.Recorder.Playing = _F
					B:Notify({ Title = "Recorder", Description = "Recording movement...", Time = 2 })
				end,
			})
			aa:AddButton({
				Text = "Stop & Save Route",
				Func = function()
					C.Recorder.Recording = _F
					local ab = (I.Recorder.RouteName ~= "" and I.Recorder.RouteName) or "Route"
					C.Recorder.Routes[ab] = table.clone(C.Recorder.Frames)
					if G.WriteFile and G.MakeFolder then
						D("Recorder:SaveFile", function()
							if not G.IsFolder("KatalystHub/Rivals/movement_recorder") then
								G.MakeFolder("KatalystHub")
								G.MakeFolder("KatalystHub/Rivals")
								G.MakeFolder("KatalystHub/Rivals/movement_recorder")
							end
							G.WriteFile(
								"KatalystHub/Rivals/movement_recorder/" .. ab .. ".json",
								z.HttpService:JSONEncode(C.Recorder.Frames)
							)
						end)
					end
					B:Notify({
						Title = "Recorder",
						Description = ("Saved %d frames as %s"):format(#C.Recorder.Frames, ab),
						Type = "Success",
						Time = 2,
					})
				end,
			})
			aa:AddButton({
				Text = "Play / Stop Route",
				Func = function()
					C.Recorder.Recording = _F
					C.Recorder.PlayIndex = 1
					C.Recorder.Playing = not C.Recorder.Playing
				end,
			})
			aa:AddToggle("RecLoop", {
				Text = "Loop Playback",
				Default = _F,
				Callback = function(v)
					I.Recorder.Loop = v
				end,
			})
		end
		do
			local W = V:AddTab("Cosmetics", "star")
			R.TabCos = W
			local X = W:AddGroupbox("Skin Changer & Emotes", "crown")
			X:AddToggle("CosUnlockAll", {
				Text = "Unlock All Cosmetics (Client)",
				Default = _F,
				Callback = function(v)
					I.Cosmetics.UnlockAll = v
					O:ApplyCosmetics()
				end,
			})
			X:AddDropdown("CosWrap", {
				Text = "ViewModel Wrap Override",
				Values = { "Default", "Neon", "ForceField", "Glass" },
				Default = "Default",
				Callback = function(v)
					I.Cosmetics.WrapPreset = v
					O:ApplyCosmetics()
				end,
			})
			X:AddDropdown("CosRankCharm", {
				Text = "Rank Charm Override",
				Values = { "None", "Onyx", "Nemesis", "Archangel", "Radiant" },
				Default = "None",
				Callback = function(v)
					I.Cosmetics.RankCharm = v
					K:ApplyItemModifiers()
				end,
			})
			X:AddInput("CosEmote", {
				Text = "Emote Name",
				Default = "Default",
				Callback = function(v)
					I.Cosmetics.EmoteName = v
				end,
			})
			X:AddButton({
				Text = "Play Emote",
				Func = function()
					O:PlayEmote(I.Cosmetics.EmoteName)
				end,
			})
		end
		local W = Q:AddCategory("Misc")
		do
			local X = W:AddTab("Automation", "bot")
			R.TabAuto = X
			local Y = X:AddGroupbox("Match & Helpers", "cpu")
			Y:AddToggle("AutoQueue", {
				Text = "Auto Queue",
				Default = _F,
				Callback = function(v)
					I.Automation.AutoQueue = v
				end,
			})
			Y:AddDropdown("QueueMode", {
				Text = "Queue Mode",
				Values = { "1v1", "2v2", "3v3", "4v4", "5v5", "Arcade" },
				Default = "1v1",
				Callback = function(v)
					I.Automation.QueueMode = v
				end,
			})
			Y:AddToggle("AutoVote", {
				Text = "Auto Map Vote",
				Default = _F,
				Callback = function(v)
					I.Automation.AutoVote = v
				end,
			})
			Y:AddInput("PrefMap", {
				Text = "Preferred Map",
				Default = "Arena",
				Callback = function(v)
					I.Automation.PreferredMap = v
				end,
			})
			Y:AddToggle("AutoLoadout", {
				Text = "Auto Loadout",
				Default = _F,
				Callback = function(v)
					I.Automation.AutoLoadout = v
				end,
			})
			Y:AddInput("LoadoutPri", {
				Text = "Primary",
				Default = "Assault Rifle",
				Callback = function(v)
					I.Automation.PrimaryWeapon = v
				end,
			})
			Y:AddInput("LoadoutSec", {
				Text = "Secondary",
				Default = "Revolver",
				Callback = function(v)
					I.Automation.SecondaryWeapon = v
				end,
			})
			Y:AddInput("LoadoutMel", {
				Text = "Melee",
				Default = "Scythe",
				Callback = function(v)
					I.Automation.MeleeWeapon = v
				end,
			})
			Y:AddInput("LoadoutUtl", {
				Text = "Utility",
				Default = "Molotov",
				Callback = function(v)
					I.Automation.UtilityWeapon = v
				end,
			})
			Y:AddToggle("AutoRespawn", {
				Text = "Auto Respawn",
				Default = _F,
				Callback = function(v)
					I.Automation.AutoRespawn = v
				end,
			})
			Y:AddToggle("AutoDrops", {
				Text = "Auto Pickup Drops",
				Default = _F,
				Callback = function(v)
					I.Automation.AutoPickupDrops = v
				end,
			})
			Y:AddToggle("Subspace", {
				Text = "Auto Subspace Tripmines",
				Default = _F,
				Callback = function(v)
					I.Automation.SubspaceTripmines = v
				end,
			})
			Y:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _T,
				Callback = function(v)
					I.Automation.AntiAfk = v
					P:SyncAntiAfk()
				end,
			})
			Y:AddToggle("AntiKick", {
				Text = "Anti Client Kick",
				Default = _F,
				Callback = function(v)
					I.Automation.AntiKick = v
					if v then
						K:InstallNamecallHook()
					end
				end,
			})
			local Z = X:AddGroupbox("Detectors & Spoofer", "shield")
			Z:AddToggle("DetHackers", {
				Text = "Hacker Detector",
				Default = _F,
				Callback = function(v)
					I.Detectors.HackerDetector = v
				end,
			})
			Z:AddToggle("DetMods", {
				Text = "Mod Detector",
				Default = _T,
				Callback = function(v)
					I.Detectors.ModDetector = v
				end,
			})
			Z:AddDropdown("DetModAct", {
				Text = "Mod Action",
				Values = { "Notify", "Leave" },
				Default = "Notify",
				Callback = function(v)
					I.Detectors.ModAction = v
				end,
			})
			Z:AddToggle("SpoofPlayer", {
				Text = "Player Spoofer",
				Default = _F,
				Callback = function(v)
					I.Spoofer.PlayerSpoof = v
				end,
			})
			Z:AddInput("SpoofLocalName", {
				Text = "Spoof Name",
				Default = "ZeroPlayer",
				Callback = function(v)
					I.Spoofer.SpoofLocalName = v
				end,
			})
			Z:AddInput("SpoofLocalDisp", {
				Text = "Spoof Display",
				Default = "KatalystHub",
				Callback = function(v)
					I.Spoofer.SpoofLocalDisplay = v
				end,
			})
			Z:AddToggle("DeviceSpoof", {
				Text = "Device Spoofer",
				Default = _F,
				Callback = function(v)
					I.Spoofer.DeviceSpoof = v
				end,
			})
			Z:AddDropdown("DeviceType", {
				Text = "Spoof Type",
				Values = { "PC", "Mobile", "Console" },
				Default = "PC",
				Callback = function(v)
					I.Spoofer.DeviceType = v
				end,
			})
		end
		do
			local X = W:AddTab("Server", "server")
			R.TabSrv = X
			local Y = X:AddGroupbox("Hop To", "globe")
			Y:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					I.ServerHop.Mode = v
				end,
			})
			Y:AddSlider("HopMinP", {
				Text = "Min Players",
				Min = 0,
				Max = 16,
				Default = 1,
				Callback = function(v)
					I.ServerHop.MinPlayers = v
				end,
			})
			Y:AddSlider("HopMaxP", {
				Text = "Max Players",
				Min = 1,
				Max = 24,
				Default = 12,
				Callback = function(v)
					I.ServerHop.MaxPlayers = v
				end,
			})
			Y:AddSlider("HopTimer", {
				Text = "Auto Hop (Minutes, 0 = Off)",
				Min = 0,
				Max = 60,
				Default = 0,
				Callback = function(v)
					I.ServerHop.AutoHopMinutes = v
					C.LastHopTimerAt = os.clock()
				end,
			})
			Y:AddButton({
				Text = "Hop Server",
				Func = function()
					P:HopServer()
				end,
			})
			Y:AddButton({
				Text = "Rejoin Server",
				Func = function()
					if #z.Players:GetPlayers() <= 1 then
						z.TeleportService:Teleport(game.PlaceId, A)
					else
						z.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, A)
					end
				end,
			})
			Y:AddButton({
				Text = "Copy Server Join Link",
				Func = function()
					local Z = ("roblox://placeId=%d&gameInstanceId=%s"):format(game.PlaceId, game.JobId)
					if G.SetClipboard then
						G.SetClipboard(Z)
						B:Notify({ Title = "Server", Description = "Copied server link to clipboard.", Time = 2 })
					end
				end,
			})
		end
		local S = C
		S.StepHooks = {}
		S.RenderHooks = {}
		S.UnloadHooks = {}
		local function X(Y, Z)
			local aa = B and B.Flags or {}
			if aa[Y] ~= nil then
				return aa[Y]
			end
			local ab = B and B.Options or {}
			local ac = ab[Y]
			if type(ac) == "table" and ac.Value ~= nil then
				return ac.Value
			end
			return Z
		end
		local Y = {
			CLEAN_SLUG = "RIVALS",
			Library = B,
			Window = Q,
			Tabs = R,
			S = S,
			Runtime = C,
			State = I,
			Services = z,
			LocalPlayer = A,
			Exec = G,
			Assets = H,
			Env = J,
			Hooks = K,
			Combat = M,
			Visuals = N,
			PlayerSys = O,
			MiscSys = P,
			safeCall = D,
			trackConn = E,
			trackInstance = F,
			getFlag = X,
			Players = z.Players,
			ReplicatedStorage = z.ReplicatedStorage,
			RunService = z.RunService,
			UserInputService = z.UserInputService,
			Lighting = z.Lighting,
			TweenService = z.TweenService,
			TeleportService = z.TeleportService,
			HttpService = z.HttpService,
			VirtualInputManager = z.VirtualInputManager,
		}
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Services or {}
					local ac = aa.Runtime or aa.S or {}
					local S = aa.S or ac
					local ad = aa.State or {}
					local ae = aa.Exec or {}
					local af = aa.Env or {}
					local ag = aa.Hooks or {}
					local ah = aa.Combat or {}
					local ai = aa.Visuals or {}
					local aj = aa.Library
					local ak = aa.Tabs or {}
					local al = aa.LocalPlayer
					local am = aa.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local an = aa.getFlag
						or function(ap, aq)
							if aj then
								local ar = aj.Toggles
								if type(ar) == "table" and ar[ap] ~= nil then
									return ar[ap].Value
								end
								local as = aj.Options
								if type(as) == "table" and as[ap] ~= nil then
									return as[ap].Value
								end
							end
							return aq
						end
					local ap = aa.HooksExt or {}
					local aq = aa.SilentExt or {}
					aa.HooksExt = ap
					aa.SilentExt = aq
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Hooks = S.Hooks or {}
					S.HooksExtState = S.HooksExtState
						or {
							MetamethodsInstalled = _F,
							FunctionsInstalled = _F,
							LastScanTime = 0,
							ScanInterval = 4.0,
							Restoring = _F,
							OrigNamecall = nil,
							OrigIndex = nil,
							HookedFuncs = {},
							RestoreRecords = {},
							ConstantPatches = {},
							UpvaluePatches = {},
							DisabledConnections = {},
							RemoteCache = {},
							ControllerCache = {},
							WeaponTableCache = {},
							Diagnostics = {},
							MaxDiagnostics = 220,
							RedirectedCount = 0,
							BlockedRemoteCount = 0,
							BlockedKickCount = 0,
							WallbangCount = 0,
							OriginManipCount = 0,
						}
					local ar = S.HooksExtState
					do
						local as = {}
						ap.Safe = as
						local at = nil
						do
							local au, av = _pc(function()
								if type(getgenv) == "function" then
									return getgenv()
								end
								return _G
							end)
							at = (au and type(av) == "table") and av or _G
						end
						local function au(...)
							for i = 1, _sl("#", ...) do
								local av = _sl(i, ...)
								if type(av) == "function" then
									return av
								end
							end
							return nil
						end
						as.cloneref = au(cloneref, at.cloneref)
						as.hookmetamethod = au(ae.HookMeta, hookmetamethod, at.hookmetamethod)
						as.hookfunction =
							au(ae.HookFunc, hookfunction, at.hookfunction, replaceclosure, at.replaceclosure)
						as.getrawmetatable =
							au(ae.GetRawMT, getrawmetatable, at.getrawmetatable, debug and debug.getmetatable)
						as.setreadonly = au(ae.SetReadonly, setreadonly, at.setreadonly)
						as.isreadonly = au(ae.IsReadonly, isreadonly, at.isreadonly)
						as.newcclosure = au(ae.NewCClosure, newcclosure, at.newcclosure)
						as.getnamecallmethod = au(ae.GetNamecall, getnamecallmethod, at.getnamecallmethod)
						as.checkcaller = au(ae.CheckCaller, checkcaller, at.checkcaller)
						as.getcallingscript = au(getcallingscript, at.getcallingscript)
						as.isexecutorclosure = au(
							at.isexecutorclosure,
							_rg(_G, "isexecutorclosure"),
							at.is_synapse_function,
							_rg(_G, "is_synapse_function"),
							at.isourclosure,
							_rg(_G, "isourclosure")
						)
						as.getgc = au(ae.GetGC, getgc, at.getgc)
						as.filtergc = au(ae.FilterGC, filtergc, at.filtergc)
						as.getconnections = au(ae.GetConnections, getconnections, at.getconnections)
						as.firesignal = au(ae.FireSignal, firesignal, at.firesignal)
						as.getconstants =
							au(ae.GetConstants, debug and debug.getconstants, getconstants, at.getconstants)
						as.setconstant = au(ae.SetConstant, debug and debug.setconstant, setconstant, at.setconstant)
						as.getupvalues = au(ae.GetUpvalues, debug and debug.getupvalues, getupvalues, at.getupvalues)
						as.setupvalue = au(ae.SetupValue, debug and debug.setupvalue, setupvalue, at.setupvalue)
						as.getinfo = au(debug and debug.getinfo, getinfo, at.getinfo)
						function as.CloneRef(av)
							if av == nil then
								return nil
							end
							if type(as.cloneref) == "function" then
								local ok, aw = _pc(as.cloneref, av)
								if ok and aw ~= nil then
									return aw
								end
							end
							return av
						end
						function as.GetService(av)
							if type(av) ~= "string" then
								return nil
							end
							if ab[av] ~= nil then
								return ab[av]
							end
							if aa[av] ~= nil and _tf(aa[av]) == "Instance" then
								ab[av] = aa[av]
								return aa[av]
							end
							local ok, aw = _pc(function()
								return game:GetService(av)
							end)
							if ok and aw ~= nil then
								local ax = as.CloneRef(aw)
								ab[av] = ax
								return ax
							end
							return nil
						end
						function as.GetLocalPlayer()
							if al ~= nil then
								return al
							end
							local av = as.GetService("Players")
							if av then
								local ok, lp = _pc(function()
									return av.LocalPlayer
								end)
								if ok and lp ~= nil then
									al = lp
									return lp
								end
							end
							return nil
						end
						function as.GetWorkspace()
							local ws = as.GetService("Workspace")
							if ws ~= nil then
								return ws
							end
							return workspace
						end
						function as.GetCamera()
							local ws = as.GetWorkspace()
							if ws == nil then
								return nil
							end
							local ok, av = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and av ~= nil then
								return av
							end
							return nil
						end
						function as.CheckCaller()
							if type(as.checkcaller) == "function" then
								local ok, av = _pc(as.checkcaller)
								if ok then
									return av == _T
								end
							end
							return _F
						end
						function as.GetNamecallMethod()
							if type(as.getnamecallmethod) == "function" then
								local ok, av = _pc(as.getnamecallmethod)
								if ok and type(av) == "string" then
									return av
								end
							end
							return ""
						end
						function as.GetCallingScriptName()
							if type(as.getcallingscript) == "function" then
								local ok, av = _pc(as.getcallingscript)
								if ok and _tf(av) == "Instance" then
									local aw, ax = _pc(function()
										return av:GetFullName()
									end)
									if aw and type(ax) == "string" then
										return ax
									end
									return _ts(av.Name)
								end
							end
							return "<unknown>"
						end
						function as.WrapCClosure(fn)
							if type(fn) ~= "function" then
								return fn
							end
							if type(as.newcclosure) == "function" then
								local ok, av = _pc(as.newcclosure, fn)
								if ok and type(av) == "function" then
									return av
								end
							end
							return fn
						end
						function as.SetReadonly(av, ro)
							if type(av) ~= "table" then
								return _F
							end
							if type(as.setreadonly) == "function" then
								local ok = _pc(as.setreadonly, av, ro)
								if ok then
									return _T
								end
							end
							if type(make_writeable) == "function" and not ro then
								local ok = _pc(make_writeable, av)
								if ok then
									return _T
								end
							end
							if type(make_readonly) == "function" and ro then
								local ok = _pc(make_readonly, av)
								if ok then
									return _T
								end
							end
							return _F
						end
						function as.FindChild(av, aw)
							if av == nil or type(aw) ~= "string" then
								return nil
							end
							local ok, ax = _pc(function()
								return av:FindFirstChild(aw)
							end)
							if ok then
								return ax
							end
							return nil
						end
						function as.FindChildOfClass(av, aw)
							if av == nil or type(aw) ~= "string" then
								return nil
							end
							local ok, ax = _pc(function()
								return av:FindFirstChildOfClass(aw)
							end)
							if ok then
								return ax
							end
							return nil
						end
						function as.GetCharacter(av)
							if _tf(av) ~= "Instance" then
								return nil
							end
							local ok, aw = _pc(function()
								return av.Character
							end)
							if ok and _tf(aw) == "Instance" then
								return aw
							end
							return nil
						end
						function as.GetCapabilities()
							return {
								hookmetamethod = type(as.hookmetamethod) == "function",
								hookfunction = type(as.hookfunction) == "function",
								getrawmetatable = type(as.getrawmetatable) == "function",
								setreadonly = type(as.setreadonly) == "function",
								newcclosure = type(as.newcclosure) == "function",
								getnamecallmethod = type(as.getnamecallmethod) == "function",
								checkcaller = type(as.checkcaller) == "function",
								getgc = type(as.getgc) == "function",
								filtergc = type(as.filtergc) == "function",
								getconnections = type(as.getconnections) == "function",
								getconstants = type(as.getconstants) == "function",
								setconstant = type(as.setconstant) == "function",
								getupvalues = type(as.getupvalues) == "function",
								setupvalue = type(as.setupvalue) == "function",
								drawing = type(ae.Drawing) == "table" or type(Drawing) == "table",
							}
						end
						local av = {}
						ap.Diagnostics = av
						function av.Push(aw, ax, ay)
							local az = ar.Diagnostics
							if #az >= (ar.MaxDiagnostics or 220) then
								_trm(az, 1)
							end
							_tin(
								az,
								{
									t = os.clock(),
									category = _ts(aw or "INFO"),
									message = _ts(ax or ""),
									detail = ay ~= nil and _ts(ay) or nil,
								}
							)
						end
						function av.GetSummary()
							local aw = as.GetCapabilities()
							local ax = 0
							for _ in _pr(ar.RemoteCache) do
								ax += 1
							end
							local ay = 0
							for _ in _pr(ar.ControllerCache) do
								ay += 1
							end
							local az = 0
							for _ in _pr(ar.WeaponTableCache) do
								az += 1
							end
							return {
								MetamethodsInstalled = ar.MetamethodsInstalled == _T,
								FunctionsInstalled = ar.FunctionsInstalled == _T,
								RedirectedShots = ar.RedirectedCount or 0,
								BlockedRemotes = ar.BlockedRemoteCount or 0,
								BlockedKicks = ar.BlockedKickCount or 0,
								Wallbangs = ar.WallbangCount or 0,
								OriginManips = ar.OriginManipCount or 0,
								CachedRemotes = ax,
								CachedControllers = ay,
								CachedWeapons = az,
								PatchedFunctions = #ar.HookedFuncs,
								ConstantPatches = #ar.ConstantPatches,
								UpvaluePatches = #ar.UpvaluePatches,
								DisabledConnections = #ar.DisabledConnections,
								Capabilities = aw,
							}
						end
						function av.FormatText(aw)
							local ax = av.GetSummary()
							local ay = {
								"=== KatalystHub RIVALS Hook Diagnostics ===",
								_sf(
									"MM Installed: %s | Fn Installed: %s | Remotes: %d | Controllers: %d | Weapons: %d",
									_ts(ax.MetamethodsInstalled),
									_ts(ax.FunctionsInstalled),
									ax.CachedRemotes,
									ax.CachedControllers,
									ax.CachedWeapons
								),
								_sf(
									"Redirects: %d | Wallbangs: %d | OriginManip: %d | BlockedRemotes: %d | BlockedKicks: %d",
									ax.RedirectedShots,
									ax.Wallbangs,
									ax.OriginManips,
									ax.BlockedRemotes,
									ax.BlockedKicks
								),
								_sf(
									"Patches -> Funcs: %d | Constants: %d | Upvalues: %d | DisabledConns: %d",
									ax.PatchedFunctions,
									ax.ConstantPatches,
									ax.UpvaluePatches,
									ax.DisabledConnections
								),
								"--- Recent Events ---",
							}
							local az = ar.Diagnostics
							local aA = #az
							local aB = _tn(aw) or 25
							local aC = _mx(1, aA - aB + 1)
							for i = aC, aA do
								local e = az[i]
								if e then
									local aD = e.detail and (" (" .. e.detail .. ")") or ""
									_tin(ay, _sf("[%.2f][%s] %s%s", e.t, e.category, e.message, aD))
								end
							end
							return _tcc(ay, "\n")
						end
					end
					do
						local as = ap.Safe
						local at = ap.Diagnostics
						local au = {}
						ap.Scanner = au
						au.KnownRemoteNames = {
							UseItemRemote = _T,
							QuickAttackFunction = _T,
							UpdateCameraRotationRemote = _T,
							UpdateStateRemote = _T,
							DoubleJumpRequest = _T,
							RequestProfileFunction = _T,
							ReplicateLocation = _T,
							EquipItemRemote = _T,
							ReloadItemRemote = _T,
							ShootRemote = _T,
							MeleeRemote = _T,
							DamageRemote = _T,
						}
						au.BanTelemetryPatterns = {
							"kick",
							"ban",
							"anticheat",
							"anti_cheat",
							"cheat",
							"exploit",
							"detect",
							"telemetry",
							"analytics",
							"reporterror",
							"errorreport",
							"violation",
							"flagplayer",
							"tamper",
							"integrity",
							"blacklist",
							"punish",
							"honeypot",
							"trap",
						}
						au.CombatRemotePatterns = {
							"useitem",
							"quickattack",
							"fire",
							"shoot",
							"bullet",
							"projectile",
							"hit",
							"damage",
							"attack",
							"throw",
							"cast",
							"ray",
						}
						au.RotationRemotePatterns = {
							"updatecamerarotation",
							"camerarotation",
							"viewangle",
							"aimangle",
							"lookvector",
							"rotation",
						}
						au.StateRemotePatterns = { "updatestate", "fighterstate", "replicatestate", "replication" }
						function au.MatchesAnyPattern(av, aw)
							if type(av) ~= "string" then
								return _F
							end
							local ax = _slw(av)
							for i = 1, #aw do
								if _sfi(ax, aw[i], 1, _T) ~= nil then
									return _T
								end
							end
							return _F
						end
						function au.IsBanOrTelemetryRemote(av)
							if type(av) ~= "string" then
								return _F
							end
							if au.KnownRemoteNames[av] then
								return _F
							end
							return au.MatchesAnyPattern(av, au.BanTelemetryPatterns)
						end
						function au.IsCombatRemote(av)
							if type(av) ~= "string" then
								return _F
							end
							if av == "UseItemRemote" or av == "QuickAttackFunction" then
								return _T
							end
							return au.MatchesAnyPattern(av, au.CombatRemotePatterns)
						end
						function au.IsRotationRemote(av)
							if type(av) ~= "string" then
								return _F
							end
							if av == "UpdateCameraRotationRemote" then
								return _T
							end
							return au.MatchesAnyPattern(av, au.RotationRemotePatterns)
						end
						function au.IsStateRemote(av)
							if type(av) ~= "string" then
								return _F
							end
							if av == "UpdateStateRemote" then
								return _T
							end
							return au.MatchesAnyPattern(av, au.StateRemotePatterns)
						end
						function au.ScanRemotes()
							local av = as.GetService("ReplicatedStorage")
							if av == nil then
								return 0
							end
							local aw = 0
							local ax, ay = _pc(function()
								return av:GetDescendants()
							end)
							if not ax or type(ay) ~= "table" then
								return 0
							end
							for i = 1, #ay do
								local az = ay[i]
								if _tf(az) == "Instance" then
									local aA = az:IsA("RemoteEvent")
										or az:IsA("RemoteFunction")
										or az:IsA("UnreliableRemoteEvent")
									if aA then
										local aB = az.Name
										if ar.RemoteCache[aB] == nil then
											ar.RemoteCache[aB] = az
											aw += 1
										elseif type(ar.RemoteCache[aB]) ~= "table" and ar.RemoteCache[aB] ~= az then
											ar.RemoteCache[az:GetFullName()] = az
										end
									end
								end
							end
							return aw
						end
						local function av(aw)
							if type(aw) ~= "table" then
								return _F
							end
							return _rg(aw, "_shoot_cooldown") ~= nil
								or _rg(aw, "_reload_cooldown") ~= nil
								or _rg(aw, "_attack_cooldown") ~= nil
								or _rg(aw, "_recoil_spring") ~= nil
								or _rg(aw, "_cook_detonate_delay") ~= nil
								or _rg(aw, "_outstandingAmmoSpend") ~= nil
								or _rg(aw, "_expectedAmmoRaw") ~= nil
								or _rg(aw, "GetEquippedAmmoState") ~= nil
								or _rg(aw, "GetWeaponData") ~= nil
						end
						local function aw(ax)
							if type(ax) ~= "table" then
								return nil
							end
							if
								type(_rg(ax, "GetServerOriginAnchor")) == "function"
								or type(_rg(ax, "SendViewAngles")) == "function"
								or type(_rg(ax, "SuppressCameraReplication")) == "function"
							then
								return "ReplicationController"
							end
							if
								type(_rg(ax, "SetRotation")) == "function"
								and (type(_rg(ax, "GetCameraSway")) == "function" or _rg(ax, "_camera_shaker") ~= nil)
							then
								return "CameraController"
							end
							if type(_rg(ax, "SetClientCheckDisabled")) == "function" then
								return "OutOfBoundsMachine"
							end
							if type(_rg(ax, "MuzzleFlash")) == "function" and type(_rg(ax, "Render")) == "function" then
								return "ClientViewModel"
							end
							if type(_rg(ax, "CreateSpectatorSound")) == "function" or _rg(ax, "__type") == "Gun" then
								return "ClientItem"
							end
							if type(_rg(ax, "GetHighestELOLeaderboardRanking")) == "function" then
								return "SeasonLibrary"
							end
							if
								type(_rg(ax, "ResolveHitboxes")) == "function"
								or type(_rg(ax, "GetServerHeadOrigin")) == "function"
							then
								return "FighterReplication"
							end
							if _rg(ax, "_identityByPlayer") ~= nil or _rg(ax, "_measurementByFighterState") ~= nil then
								return "FighterRegistry"
							end
							if
								_rg(ax, "_lastBreakSurface") ~= nil
								or type(_rg(ax, "_HasProjectileThreat")) == "function"
							then
								return "ProjectileBreaker"
							end
							if
								_rg(ax, "_requestBindings") ~= nil
								and type(_rg(ax, "_HookEquipCooldown")) == "function"
							then
								return "MechanicsController"
							end
							return nil
						end
						function au.ScanGC(ax)
							local ay = os.clock()
							if not ax and (ay - (ar.LastScanTime or 0)) < (ar.ScanInterval or 4.0) then
								return _F
							end
							ar.LastScanTime = ay
							au.ScanRemotes()
							if type(as.getgc) ~= "function" then
								return _F
							end
							local az, aA = _pc(as.getgc, _T)
							if not az or type(aA) ~= "table" then
								return _F
							end
							local aB = 0
							local aC = 0
							local aD = #aA
							for i = 1, aD do
								local aE = aA[i]
								if type(aE) == "table" then
									local aF, aG = _pc(aw, aE)
									if aF and type(aG) == "string" then
										if ar.ControllerCache[aG] == nil then
											ar.ControllerCache[aG] = aE
											aB += 1
										elseif aG == "ClientItem" then
											ar.ControllerCache.ClientItemList = ar.ControllerCache.ClientItemList or {}
											local aH = ar.ControllerCache.ClientItemList
											if #aH < 32 then
												local aI = _F
												for j = 1, #aH do
													if aH[j] == aE then
														aI = _T
														break
													end
												end
												if not aI then
													_tin(aH, aE)
												end
											end
										end
									end
									local aH, aI = _pc(av, aE)
									if aH and aI then
										local aJ = ar.WeaponTableCache
										if #aJ < 64 then
											local aK = _F
											for j = 1, #aJ do
												if aJ[j] == aE then
													aK = _T
													break
												end
											end
											if not aK then
												_tin(aJ, aE)
												aC += 1
											end
										end
									end
								end
							end
							if aB > 0 or aC > 0 then
								at.Push("SCAN", _sf("GC scan discovered %d controllers, %d weapon tables", aB, aC))
							end
							return _T
						end
						function au.GetLocalFighterState()
							local lp = as.GetLocalPlayer()
							if lp == nil then
								return nil
							end
							local ax = ar.ControllerCache.FighterRegistry
							if type(ax) == "table" and type(ax._identityByPlayer) == "table" then
								local ay = ax._identityByPlayer[lp]
								if type(ay) == "table" then
									return ay.FighterState or ay
								end
							end
							return nil
						end
						function au.GetPlayerFighterIdentity(ax)
							if ax == nil then
								return nil
							end
							local ay = ar.ControllerCache.FighterRegistry
							if type(ay) == "table" and type(ay._identityByPlayer) == "table" then
								return ay._identityByPlayer[ax]
							end
							return nil
						end
						function au.GetEquippedWeaponName()
							local lp = as.GetLocalPlayer()
							local ax = lp and as.GetCharacter(lp) or nil
							if ax ~= nil then
								local ay = as.FindChildOfClass(ax, "Tool")
								if ay ~= nil then
									return ay.Name
								end
								local az, aA = _pc(function()
									return ax:GetAttribute("EquippedItem") or ax:GetAttribute("EquippedWeapon")
								end)
								if az and type(aA) == "string" and #aA > 0 then
									return aA
								end
							end
							if lp ~= nil then
								local ay, az = _pc(function()
									return lp:GetAttribute("EquippedItem") or lp:GetAttribute("EquippedWeapon")
								end)
								if ay and type(az) == "string" and #az > 0 then
									return az
								end
							end
							local ay = ar.WeaponTableCache
							for i = 1, #ay do
								local wt = ay[i]
								if type(wt) == "table" then
									local az, aA = _pc(function()
										if type(wt.IsEquipped) == "function" then
											return wt:IsEquipped()
										end
										return wt._equipped == _T
									end)
									if az and aA then
										return _ts(wt.Name or wt._name or wt.__type or "Gun")
									end
								end
							end
							return "Assault Rifle"
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = {}
						aq.Ballistics = au
						au.Weapons = {
							["Assault Rifle"] = { projectile = _F, speed = 1200, gravity = 0, drag = 0, pen = 12 },
							["Burst Rifle"] = { projectile = _F, speed = 1200, gravity = 0, drag = 0, pen = 12 },
							["Paintball Gun"] = { projectile = _T, speed = 210, gravity = 32, drag = 0.02, pen = 4 },
							["Sniper"] = { projectile = _F, speed = 2500, gravity = 0, drag = 0, pen = 24 },
							["Crossbow"] = { projectile = _T, speed = 310, gravity = 28, drag = 0.01, pen = 10 },
							["Bow"] = { projectile = _T, speed = 245, gravity = 38, drag = 0.015, pen = 8 },
							["Gunblade"] = { projectile = _F, speed = 1100, gravity = 0, drag = 0, pen = 8 },
							["Energy Rifle"] = { projectile = _F, speed = 1400, gravity = 0, drag = 0, pen = 14 },
							["Flamethrower"] = { projectile = _T, speed = 115, gravity = 10, drag = 0.08, pen = 2 },
							["Grenade Launcher"] = { projectile = _T, speed = 135, gravity = 72, drag = 0.01, pen = 0 },
							["RPG"] = { projectile = _T, speed = 145, gravity = 6, drag = 0, pen = 0 },
							["Minigun"] = { projectile = _F, speed = 1100, gravity = 0, drag = 0, pen = 16 },
							["Shotgun"] = { projectile = _F, speed = 950, gravity = 0, drag = 0, pen = 6 },
							["Handgun"] = { projectile = _F, speed = 1100, gravity = 0, drag = 0, pen = 8 },
							["Revolver"] = { projectile = _F, speed = 1300, gravity = 0, drag = 0, pen = 14 },
							["Uzi"] = { projectile = _F, speed = 1000, gravity = 0, drag = 0, pen = 6 },
							["Shorty"] = { projectile = _F, speed = 850, gravity = 0, drag = 0, pen = 4 },
							["Flare Gun"] = { projectile = _T, speed = 175, gravity = 26, drag = 0.02, pen = 0 },
							["Slingshot"] = { projectile = _T, speed = 225, gravity = 22, drag = 0.01, pen = 6 },
							["Spray"] = { projectile = _F, speed = 950, gravity = 0, drag = 0, pen = 5 },
							["Daggers"] = { projectile = _T, speed = 260, gravity = 18, drag = 0.01, pen = 5 },
							["Exogun"] = { projectile = _T, speed = 285, gravity = 14, drag = 0, pen = 10 },
							["Freeze Ray"] = { projectile = _T, speed = 240, gravity = 8, drag = 0, pen = 4 },
							["Subspace Tripmine"] = { projectile = _T, speed = 90, gravity = 75, drag = 0.02, pen = 0 },
							["Grenade"] = { projectile = _T, speed = 110, gravity = 75, drag = 0.02, pen = 0 },
							["Molotov"] = { projectile = _T, speed = 105, gravity = 75, drag = 0.02, pen = 0 },
							["Flashbang"] = { projectile = _T, speed = 115, gravity = 75, drag = 0.02, pen = 0 },
							["Smoke Grenade"] = { projectile = _T, speed = 110, gravity = 75, drag = 0.02, pen = 0 },
							["Satchel"] = { projectile = _T, speed = 95, gravity = 78, drag = 0.02, pen = 0 },
							["Knife"] = { projectile = _F, speed = 600, gravity = 0, drag = 0, pen = 0 },
							["Scythe"] = { projectile = _F, speed = 650, gravity = 0, drag = 0, pen = 0 },
							["Katana"] = { projectile = _F, speed = 650, gravity = 0, drag = 0, pen = 0 },
							["Fists"] = { projectile = _F, speed = 500, gravity = 0, drag = 0, pen = 0 },
							["Trowel"] = { projectile = _F, speed = 500, gravity = 0, drag = 0, pen = 0 },
							["Chainsaw"] = { projectile = _F, speed = 550, gravity = 0, drag = 0, pen = 0 },
							["Battle Axe"] = { projectile = _F, speed = 600, gravity = 0, drag = 0, pen = 0 },
							["Riot Shield"] = { projectile = _F, speed = 500, gravity = 0, drag = 0, pen = 0 },
						}
						function au.GetWeaponProfile(av)
							local aw = av or at.GetEquippedWeaponName()
							local ax = au.Weapons[aw]
							if not ax and type(aw) == "string" then
								local ay = _slw(aw)
								for k, v in _pr(au.Weapons) do
									if _sfi(ay, _slw(k), 1, _T) ~= nil then
										ax = v
										break
									end
								end
							end
							if not ax then
								ax = au.Weapons["Assault Rifle"]
							end
							local ay = _tn(an("SilentCustomProjSpeed", 0)) or 0
							if ay > 20 then
								return {
									name = _ts(aw),
									projectile = _T,
									speed = ay,
									gravity = ax.gravity > 0 and ax.gravity or 28,
									drag = ax.drag,
									pen = ax.pen,
								}
							end
							return {
								name = _ts(aw),
								projectile = ax.projectile,
								speed = ax.speed,
								gravity = ax.gravity,
								drag = ax.drag,
								pen = ax.pen,
							}
						end
						local av = {}
						aq.Prediction = av
						av.History = {}
						local aw = 12
						function av.RecordSample(ax, ay, az)
							if ax == nil or _tf(ay) ~= "Instance" then
								return nil
							end
							local aA = az or os.clock()
							local aB = ay.Position
							local aC = ay.AssemblyLinearVelocity
							local aD = av.History[ax]
							if not aD then
								aD = { samples = {}, smoothVel = aC, accel = _V3.zero, lastUpdate = aA, grounded = _T }
								av.History[ax] = aD
							end
							local aE = #aD.samples
							local aF = aD.samples[aE]
							if aF ~= nil then
								local dt = aA - aF.t
								if dt >= 0.004 then
									local aG = (aB - aF.pos) / dt
									local aH = aC:Lerp(aG, 0.35)
									if (aH - aD.smoothVel).Magnitude > 140 then
										aD.smoothVel = aC
										aD.accel = _V3.zero
									else
										local aI = (aH - aD.smoothVel) / _mx(dt, 0.008)
										aD.accel = aD.accel:Lerp(aI, 0.25)
										aD.smoothVel = aD.smoothVel:Lerp(aH, 0.45)
									end
									aD.grounded = _ma(aD.smoothVel.Y) < 2.2
									aD.lastUpdate = aA
									_tin(aD.samples, { t = aA, pos = aB, vel = aD.smoothVel })
									if #aD.samples > aw then
										_trm(aD.samples, 1)
									end
								end
							else
								_tin(aD.samples, { t = aA, pos = aB, vel = aC })
								aD.smoothVel = aC
								aD.lastUpdate = aA
							end
							return aD
						end
						function av.PruneDisconnected(ax)
							for ay in _pr(av.History) do
								if not ax[ay] then
									av.History[ay] = nil
								end
							end
						end
						function av.GetPingSeconds()
							if not an("SilentPingComp", _T) then
								return 0
							end
							local ax = 0.045
							local lp = as.GetLocalPlayer()
							if lp ~= nil then
								local ay, az = _pc(function()
									return lp:GetNetworkPing()
								end)
								if ay and type(az) == "number" and az > 0 and az < 1.5 then
									ax = az
								end
							end
							local ay = as.GetService("Stats")
							if ay ~= nil then
								local az, aA = _pc(function()
									local aB = ay:FindFirstChild("Network")
									local aC = aB and aB:FindFirstChild("ServerStatsItem")
									local aD = aC and aC:FindFirstChild("Data Ping")
									if aD then
										return aD:GetValue()
									end
									return nil
								end)
								if az and type(aA) == "number" and aA > 0 and aA < 1500 then
									ax = _mx(ax, (aA / 1000) * 0.5)
								end
							end
							return _mc(ax, 0.005, 0.45)
						end
						function av.PredictPosition(ax, ay, az, aA, aB)
							if not an("SilentPredEnabled", _T) then
								return aA, 0
							end
							local aC = aB or au.GetWeaponProfile()
							local aD = av.RecordSample(ax, ay, os.clock())
							local aE = (aD and aD.smoothVel)
								or (_tf(ay) == "Instance" and ay.AssemblyLinearVelocity)
								or _V3.zero
							local aF = (aD and aD.accel) or _V3.zero
							local aG = 95
							if aF.Magnitude > aG then
								aF = aF.Unit * aG
							end
							local aH = av.GetPingSeconds()
							local aI = _tn(an("SilentPredLeadScale", 1.0)) or 1.0
							local aJ = (aA - az).Magnitude
							local aK = 0
							if aC.projectile and aC.speed > 1 then
								aK = aJ / aC.speed
								for _ = 1, 4 do
									local aL = (aK + aH) * aI
									local aM = aA + aE * aL + aF * (0.5 * aL * aL * 0.35)
									if aD and aD.grounded and aM.Y < aA.Y - 1.5 then
										aM = _vn(aM.X, aA.Y, aM.Z)
									end
									aK = (aM - az).Magnitude / aC.speed
								end
							end
							local aL = (aK + aH) * aI
							if aL <= 0.001 then
								return aA, 0
							end
							local aM = aA + aE * aL
							if aD and not aD.grounded then
								aM = aM + _vn(0, 0.5 * (aF.Y * 0.5) * aL * aL, 0)
							elseif aD and aD.grounded and _ma(aE.Y) < 2 then
								aM = _vn(aM.X, aA.Y, aM.Z)
							end
							if an("SilentGravityComp", _T) and aC.projectile and aC.gravity > 0 and aK > 0 then
								local aN = 0.5 * aC.gravity * (aK * aK)
								local aO = 1 + (aC.drag or 0) * aK
								aM = aM + _vn(0, aN * aO, 0)
							end
							return aM, aL
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = {}
						aq.Resolver = au
						au.Entries = {}
						local av = {}
						aq.HackerTracker = av
						av.Records = {}
						local function aw(ax)
							local a = (ax + 180) % 360 - 180
							if a < -180 then
								a += 360
							end
							return a
						end
						local function ax(cf)
							local ay = cf.LookVector
							local az = math.deg(math.atan2(-ay.X, -ay.Z))
							local aA = math.deg(math.asin(_mc(ay.Y, -1, 1)))
							return az, aA
						end
						function au.UpdatePlayer(ay, az, aA)
							if ay == nil or _tf(az) ~= "Instance" then
								return nil
							end
							local aB = as.FindChild(az, "HumanoidRootPart")
							local aC = as.FindChild(az, "Head")
							if aB == nil and aC == nil then
								return nil
							end
							local aD = aA or os.clock()
							local aE = aC or aB
							local aF, aG = ax(aE.CFrame)
							local aH = (aB or aE).Position
							local aI = (aB or aE).AssemblyLinearVelocity
							local aJ = au.Entries[ay]
							if not aJ then
								aJ = {
									lastT = aD,
									lastYaw = aF,
									lastPitch = aG,
									lastPos = aH,
									yawDeltaAvg = 0,
									spinCount = 0,
									jitterFlipCount = 0,
									lastDeltaSign = 0,
									isSpinning = _F,
									isJittering = _F,
									resolvedYaw = aF,
									resolvedPitch = aG,
									crouchRatio = 0,
									defensiveViewAngles = nil,
									bruteIndex = 1,
								}
								au.Entries[ay] = aJ
								return aJ
							end
							local dt = _mx(aD - aJ.lastT, 0.001)
							local aK = aw(aF - aJ.lastYaw)
							local aL = _ma(aK)
							local aM = aK > 5 and 1 or (aK < -5 and -1 or 0)
							aJ.yawDeltaAvg = aJ.yawDeltaAvg * 0.7 + aL * 0.3
							if aL > 42 then
								aJ.spinCount = _mn(aJ.spinCount + 1, 20)
							else
								aJ.spinCount = _mx(aJ.spinCount - 1, 0)
							end
							if aM ~= 0 and aJ.lastDeltaSign ~= 0 and aM ~= aJ.lastDeltaSign and aL > 28 then
								aJ.jitterFlipCount = _mn(aJ.jitterFlipCount + 1, 20)
							else
								aJ.jitterFlipCount = _mx(aJ.jitterFlipCount - 0.5, 0)
							end
							if aM ~= 0 then
								aJ.lastDeltaSign = aM
							end
							aJ.isSpinning = aJ.spinCount >= 3 or aJ.yawDeltaAvg > 55
							aJ.isJittering = aJ.jitterFlipCount >= 3
							local aN = _vn(aI.X, 0, aI.Z)
							if aN.Magnitude > 3.5 then
								aJ.resolvedYaw = math.deg(math.atan2(-aN.X, -aN.Z))
							elseif not aJ.isSpinning then
								aJ.resolvedYaw = aF
							else
								local aO = as.GetCamera()
								if aO then
									local aP = (aO.CFrame.Position - aH)
									aJ.resolvedYaw = math.deg(math.atan2(-aP.X, -aP.Z))
								end
							end
							if aC and aB then
								local aO = aC.Position.Y - aB.Position.Y
								aJ.crouchRatio = _mc((1.5 - aO) / 1.5, 0, 1)
							end
							if _ma(aG) > 78 then
								aJ.resolvedPitch = 0
							else
								aJ.resolvedPitch = aG
							end
							local aO = av.Records[ay]
							if not aO then
								aO = { speedStrikes = 0, spinStrikes = 0, isHacker = _F, lastPos = aH, lastT = aD }
								av.Records[ay] = aO
							end
							local aP = (aH - aO.lastPos).Magnitude
							local aQ = aP / dt
							if aQ > 68 or aN.Magnitude > 64 then
								aO.speedStrikes = _mn(aO.speedStrikes + 1, 30)
							else
								aO.speedStrikes = _mx(aO.speedStrikes - 0.25, 0)
							end
							if aJ.isSpinning then
								aO.spinStrikes = _mn(aO.spinStrikes + 1, 30)
							else
								aO.spinStrikes = _mx(aO.spinStrikes - 0.25, 0)
							end
							aO.lastPos = aH
							aO.lastT = aD
							aO.isHacker = (aO.speedStrikes >= 6) or (aO.spinStrikes >= 6)
							local aR = at.GetPlayerFighterIdentity(ay)
							if type(aR) == "table" and (aR.Hacker == _T or aR.IsHacker == _T) then
								aO.isHacker = _T
							end
							aJ.lastT = aD
							aJ.lastYaw = aF
							aJ.lastPitch = aG
							aJ.lastPos = aH
							return aJ
						end
						function au.IsPriorityHacker(ay)
							local az = av.Records[ay]
							if az and az.isHacker then
								return _T
							end
							local aA = at.GetPlayerFighterIdentity(ay)
							return type(aA) == "table" and (aA.Hacker == _T or aA.IsHacker == _T)
						end
						function au.ResolveAimPoint(ay, az, aA, aB)
							if not an("SilentResolverEnabled", _T) then
								return aB
							end
							local aC = au.UpdatePlayer(ay, az, os.clock())
							if not aC then
								return aB
							end
							local aD = an("SilentResolverMode", "Auto")
							local aE = as.FindChild(az, "HumanoidRootPart")
							local aF = as.FindChild(az, "Head")
							if aD == "ZeroPitch" or (aD == "Auto" and aC.isSpinning) then
								if aF and aE and aA == aF then
									local aG = aE.Position.Y + 1.45 - (aC.crouchRatio * 0.55)
									local aH = _mr(aC.resolvedYaw)
									local aI = _vn(-math.sin(aH), 0, -math.cos(aH))
									local aJ = _vn(aE.Position.X, aG, aE.Position.Z)
									return aJ + aI * 0.08
								end
							elseif aD == "Jitter" or (aD == "Auto" and aC.isJittering) then
								if aE and aF and aA == aF then
									return aE.Position:Lerp(aF.Position, 0.85)
								end
							elseif aD == "Brute" then
								aC.bruteIndex = (aC.bruteIndex % 3) + 1
								if aE and aF and aA == aF then
									local aG = { _V3.zero, _vn(0, -0.2, 0), _vn(0, 0.15, 0) }
									return aB + aG[aC.bruteIndex]
								end
							elseif aD == "Velocity" then
								if aE then
									local aG = aE.AssemblyLinearVelocity
									if _vn(aG.X, 0, aG.Z).Magnitude > 18 then
										return aB + aG.Unit * 0.15
									end
								end
							end
							return aB
						end
						function au.PruneDisconnected(ay)
							for az in _pr(au.Entries) do
								if not ay[az] then
									au.Entries[az] = nil
								end
							end
							for az in _pr(av.Records) do
								if not ay[az] then
									av.Records[az] = nil
								end
							end
						end
					end
					do
						local as = ap.Safe
						local at = {}
						aq.FOV = at
						local au = {}
						aq.SurfaceMath = au
						local av = {}
						aq.Wallbang = av
						function at.GetReferencePoint(aw)
							local ax = an("SilentFOVMode", "Mouse")
							local vp = aw.ViewportSize
							local ay = _v2(vp.X * 0.5, vp.Y * 0.5)
							if ax == "Crosshair" or ax == "3D Angle" then
								return ay, ax
							end
							local az = as.GetService("UserInputService")
							if az then
								local aA, aB = _pc(function()
									return az:GetMouseLocation()
								end)
								if aA and _tf(aB) == "Vector2" then
									return aB, "Mouse"
								end
							end
							return ay, "Mouse"
						end
						function at.Measure(aw, ax, ay, az)
							if aw == nil then
								return { onScreen = _F, distancePx = math.huge, angleDeg = 180, inFov = _F }
							end
							local aA, aB = at.GetReferencePoint(aw)
							if type(az) == "string" then
								aB = az
							end
							local aC, aD, aE = _pc(function()
								return aw:WorldToViewportPoint(ax)
							end)
							if not aC or _tf(aD) ~= "Vector3" then
								return { onScreen = _F, distancePx = math.huge, angleDeg = 180, inFov = _F }
							end
							local aF = _v2(aD.X, aD.Y)
							local aG = (aF - aA).Magnitude
							local aH = aw.CFrame
							local aI = ax - aH.Position
							local aJ = 180
							if aI.Magnitude > 0.001 then
								local aK = _mc(aH.LookVector:Dot(aI.Unit), -1, 1)
								aJ = math.deg(math.acos(aK))
							end
							local aK = _tn(ay) or _tn(an("SilentFOV", 180)) or 180
							local aL = _F
							if aB == "3D Angle" then
								local aM = _mc(aK * 0.1, 1, 180)
								aL = aJ <= aM
							else
								aL = aE and aD.Z > 0 and aG <= aK
							end
							return {
								onScreen = aE and aD.Z > 0,
								screenPos = aF,
								refPoint = aA,
								distancePx = aG,
								angleDeg = aJ,
								inFov = aL,
								mode = aB,
							}
						end
						function au.ComputeAimPoint(aw, ax, ay, az, aA)
							if _tf(aw) ~= "Instance" or not aw:IsA("BasePart") then
								return _V3.zero
							end
							local cf = aw.CFrame
							if not ay then
								return cf.Position
							end
							local aB = aw.Size * 0.5
							local aC = _mc((_tn(az) or 12) / 100, 0, 0.9)
							local aD = 1 - aC
							local aE = cf:PointToObjectSpace(ax)
							local aF = _mc(aE.X, -aB.X * aD, aB.X * aD)
							local aG = _mc(aE.Y, -aB.Y * aD, aB.Y * aD)
							local aH = _mc(aE.Z, -aB.Z * aD, aB.Z * aD)
							if aA then
								aH = 0
							end
							return cf:PointToWorldSpace(_vn(aF, aG, aH))
						end
						function av.BuildExcludeParams(aw, ax, ay)
							local az = _RP.new()
							az.FilterType = Enum.RaycastFilterType.Exclude
							az.IgnoreWater = _T
							local aA = {}
							if _tf(aw) == "Instance" then
								_tin(aA, aw)
							end
							if _tf(ax) == "Instance" then
								_tin(aA, ax)
							end
							local ws = as.GetWorkspace()
							if ws then
								local aB = as.GetCamera()
								if aB then
									_tin(aA, aB)
								end
								for _, aC in _ip({ "Effects", "Debris", "ViewModels", "Projectiles", "Tracers" }) do
									local aD = as.FindChild(ws, aC)
									if aD then
										_tin(aA, aD)
									end
								end
							end
							if type(ay) == "table" then
								for i = 1, #ay do
									_tin(aA, ay[i])
								end
							end
							az.FilterDescendantsInstances = aA
							return az
						end
						local function aw(ax)
							if _tf(ax) ~= "Instance" or not ax:IsA("BasePart") then
								return _T
							end
							if ax.CanCollide == _F and ax.Transparency >= 0.35 then
								return _T
							end
							if ax.Transparency >= 0.75 then
								return _T
							end
							if ax.Material == Enum.Material.Glass and ax.Transparency >= 0.4 then
								return _T
							end
							return _F
						end
						function av.TraceVisibility(ax, ay, az, aA, aB, aC)
							local ws = as.GetWorkspace()
							if ws == nil then
								return { visible = _T, wallbanged = _F, wallCount = 0, totalThickness = 0 }
							end
							local aD = ay - ax
							local aE = aD.Magnitude
							if aE < 0.05 then
								return { visible = _T, wallbanged = _F, wallCount = 0, totalThickness = 0 }
							end
							local aF = aD.Unit
							local aG = {}
							local aH = av.BuildExcludeParams(az, aA, aG)
							local aI = 0
							local aJ = 0
							local aK = _tn(aB) or _tn(an("SilentMaxWallbang", 18)) or 18
							local aL = _tn(aC) or _tn(an("SilentWallbangSteps", 4)) or 4
							local aM = ax
							local aN = aE
							local aO = nil
							local aP = (ar.HookedFuncs and ar.HookedFuncs.OrigWorkspaceRaycast)
							local function aQ(o, d, p)
								if type(aP) == "function" then
									return aP(ws, o, d, p)
								end
								return ws:Raycast(o, d, p)
							end
							for _ = 1, aL + 2 do
								if aN <= 0.15 then
									break
								end
								local aR = aQ(aM, aF * aN, aH)
								if not aR or not aR.Instance then
									return {
										visible = aI == 0,
										wallbanged = aI > 0 and aJ <= aK,
										wallCount = aI,
										totalThickness = aJ,
										entryNormal = aO,
									}
								end
								local aS = aR.Instance
								local aT = aR.Position
								if aO == nil then
									aO = aR.Normal
								end
								if not aw(aS) then
									local aU = _mn(aK + 2, aN)
									local aV = _RP.new()
									aV.FilterType = Enum.RaycastFilterType.Include
									aV.FilterDescendantsInstances = { aS }
									local aW = aT + aF * aU
									local aX = aQ(aW, -aF * aU, aV)
									local aY = 0.5
									if aX and aX.Instance == aS then
										aY = _mx(0.05, (aX.Position - aT).Magnitude)
									else
										local aZ = _mn(aS.Size.X, aS.Size.Y, aS.Size.Z)
										aY = _mx(0.25, aZ)
									end
									aI += 1
									aJ += aY
									if aJ > aK or aI > aL then
										return {
											visible = _F,
											wallbanged = _F,
											wallCount = aI,
											totalThickness = aJ,
											blockedPart = aS,
											entryNormal = aO,
										}
									end
								end
								_tin(aG, aS)
								aH = av.BuildExcludeParams(az, aA, aG)
								local aU = (aT - aM).Magnitude + 0.05
								aM = aM + aF * aU
								aN = (ay - aM).Magnitude
							end
							return {
								visible = aI == 0,
								wallbanged = aI > 0 and aJ <= aK,
								wallCount = aI,
								totalThickness = aJ,
								entryNormal = aO,
							}
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = aq.Ballistics
						local av = aq.Prediction
						local aw = aq.Resolver
						local ax = aq.FOV
						local ay = aq.SurfaceMath
						local az = aq.Wallbang
						local aA = ap.Diagnostics
						local aB = {}
						aq.OriginManip = aB
						local aC = {}
						aq.TargetSelector = aC
						aC.LockedPlayer = nil
						aC.LastBest = nil
						aC.LastLockToggleTime = 0
						aC.LastShotRoll = _T
						local aD = { "Head", "UpperTorso", "Torso", "HumanoidRootPart", "LowerTorso" }
						function aC.IsEnemy(aE, aF)
							if aF == nil or aF == aE then
								return _F
							end
							local aG = at.GetPlayerFighterIdentity(aE)
							local aH = at.GetPlayerFighterIdentity(aF)
							if type(aG) == "table" and type(aH) == "table" then
								local aI = aG.EnvironmentId
								local aJ = aH.EnvironmentId
								if aI ~= nil and aJ ~= nil and aI ~= aJ then
									return _F
								end
								local aK = aG.TeamID
								local aL = aH.TeamID
								if aK ~= nil and aL ~= nil and aK == aL then
									return _F
								end
							end
							if an("SilentTeam", _T) then
								local aI, aJ = _pc(function()
									if aE.Team ~= nil and aF.Team ~= nil then
										return aE.Team == aF.Team
									end
									if aE.TeamColor ~= nil and aF.TeamColor ~= nil and not aF.Neutral then
										return aE.TeamColor == aF.TeamColor
									end
									return _F
								end)
								if aI and aJ then
									return _F
								end
							end
							return _T
						end
						function aC.CheckDefenseBlockers(aE, aF, aG)
							if not an("SilentAntiKatana", _T) and not an("SilentAntiShield", _T) then
								return _T, nil
							end
							local aH = at.GetPlayerFighterIdentity(aE)
							local aI = nil
							local aJ = as.FindChildOfClass(aF, "Tool")
							if aJ then
								aI = aJ.Name
							end
							local aK, aL = _pc(function()
								return aF:GetAttribute("EquippedItem") or aF:GetAttribute("EquippedWeapon")
							end)
							if aK and type(aL) == "string" and #aL > 0 then
								aI = aL
							end
							if an("SilentAntiKatana", _T) then
								local aM = _F
								if type(aH) == "table" and aH.IsDeflecting == _T then
									aM = _T
								end
								local aN, aO = _pc(function()
									return aF:GetAttribute("IsDeflecting") == _T or aF:GetAttribute("Deflecting") == _T
								end)
								if aN and aO then
									aM = _T
								end
								if aM and (aI == nil or _sfi(_slw(aI), "katana", 1, _T) ~= nil) then
									return _F, "katana_deflect"
								end
							end
							if an("SilentAntiShield", _T) and aI ~= nil then
								if _sfi(_slw(aI), "riot shield", 1, _T) ~= nil then
									local aM = as.FindChild(aF, "HumanoidRootPart")
									if aM then
										local aN = aG - aM.Position
										if aN.Magnitude > 0.1 then
											local aO = aM.CFrame.LookVector:Dot(aN.Unit)
											if aO > 0.45 then
												return _F, "riot_shield_front"
											end
										end
									end
								end
							end
							return _T, nil
						end
						function aC.ResolveHitboxes(aE, aF, aG)
							local aH = an("SilentHitbox", "Head")
							local aI = an("SilentSurfaceAim", _T)
							local aJ = _tn(an("SilentSurfaceReduce", 12)) or 12
							local aK = _tn(an("SilentFOV", 180)) or 180
							local aL = {}
							if aH == "Closest" or aH == "Closest Part" then
								for i = 1, #aD do
									local aM = as.FindChild(aE, aD[i])
									if _tf(aM) == "Instance" and aM:IsA("BasePart") then
										_tin(aL, aM)
									end
								end
							elseif aH == "Random" or aH == "Weighted" then
								local aM = _mc(_tn(an("SilentHeadChance", 70)) or 70, 0, 100)
								local aN = (_mf(os.clock() * 100) % 100)
								local aO = (aN < aM) and "Head" or "UpperTorso"
								local aP = as.FindChild(aE, aO)
									or as.FindChild(aE, "Torso")
									or as.FindChild(aE, "HumanoidRootPart")
								if aP and aP:IsA("BasePart") then
									_tin(aL, aP)
								end
							else
								local aM = as.FindChild(aE, aH)
									or (aH == "UpperTorso" and as.FindChild(aE, "Torso"))
									or as.FindChild(aE, "Head")
									or as.FindChild(aE, "HumanoidRootPart")
								if aM and aM:IsA("BasePart") then
									_tin(aL, aM)
								end
							end
							local aM = nil
							local aN = nil
							local aO = nil
							local aP = math.huge
							for i = 1, #aL do
								local aQ = aL[i]
								local aR = ay.ComputeAimPoint(aQ, aG, aI, aJ, _F)
								local m = ax.Measure(aF, aR, aK)
								local aS = m.mode == "3D Angle" and m.angleDeg or m.distancePx
								if aS < aP then
									aP = aS
									aM = aQ
									aN = aR
									aO = m
								end
							end
							return aM, aN, aO
						end
						function aB.FindBestAnchor(aE, aF, aG, aH, aI)
							local aJ = an("SilentManipMode", "Off")
							if not an("SilentOriginManip", _F) and (aJ == "Off" or aJ == nil) then
								if not an("SilentManip", _F) then
									return aE, _F, nil
								end
							end
							local aK = _mc(_tn(an("SilentManipRadius", 4.5)) or 4.5, 0.5, 10)
							local aL = az.TraceVisibility(aE, aF, aG, aH, aI, 4)
							if aL.visible then
								return aE, _F, aL
							end
							local aM = _vn(1, 0, 0)
							local aN = _vn(0, 1, 0)
							local aO = _vn(0, 0, 1)
							local aP = as.GetCamera()
							if aP then
								aM = aP.CFrame.RightVector
								aN = aP.CFrame.UpVector
								aO = aP.CFrame.LookVector
							end
							local aQ = {
								aN * aK,
								aM * aK,
								-aM * aK,
								aN * (aK * 0.65) + aM * (aK * 0.65),
								aN * (aK * 0.65) - aM * (aK * 0.65),
								aO * (aK * 0.5),
								-aO * (aK * 0.5),
								aN * (aK * 0.5) + aO * (aK * 0.5),
							}
							local aR = nil
							local aS = nil
							local aT = math.huge
							for i = 1, #aQ do
								local aU = aE + aQ[i]
								local aV = az.TraceVisibility(aE, aU, aG, aH, 0.25, 1)
								if aV.visible then
									local tr = az.TraceVisibility(aU, aF, aG, aH, aI, 4)
									if tr.visible then
										ar.OriginManipCount = (ar.OriginManipCount or 0) + 1
										return aU, _T, tr
									elseif tr.wallbanged and tr.totalThickness < aT then
										aT = tr.totalThickness
										aR = aU
										aS = tr
									end
								end
							end
							if aR ~= nil then
								ar.OriginManipCount = (ar.OriginManipCount or 0) + 1
								return aR, _T, aS
							end
							return aE, _F, aL
						end
						function aC.RollChance()
							local aE = _mc(_tn(an("SilentChance", 100)) or 100, 0, 100)
							if aE >= 100 then
								aC.LastShotRoll = _T
								return _T
							elseif aE <= 0 then
								aC.LastShotRoll = _F
								return _F
							end
							aC.LastShotRoll = (math.random(1, 100) <= aE)
							return aC.LastShotRoll
						end
						function aC.SelectBestTarget(aE, aF)
							local lp = as.GetLocalPlayer()
							local aG = as.GetCamera()
							local aH = as.GetService("Players")
							if lp == nil or aG == nil or aH == nil then
								aC.LastBest = nil
								return nil
							end
							local aI = as.GetCharacter(lp)
							local aJ = aE or aG.CFrame.Position
							local aK = _tn(an("SilentFOV", 180)) or 180
							local aL = an("SilentVis", _T)
							local aM = an("SilentWallbang", _F)
							local aN = _tn(an("SilentMaxWallbang", 18)) or 18
							local aO = an("SilentPrioHackers", _T)
							local aP = an("SilentManipMode", "Off")
							local aQ = au.GetWeaponProfile()
							local aR, aS = _pc(function()
								return aH:GetPlayers()
							end)
							if not aR or type(aS) ~= "table" then
								aC.LastBest = nil
								return nil
							end
							local aT = nil
							local aU = math.huge
							local aV = {}
							for i = 1, #aS do
								local aW = aS[i]
								aV[aW] = _T
								if aC.IsEnemy(lp, aW) then
									local aX = as.GetCharacter(aW)
									local aY = aX and as.FindChildOfClass(aX, "Humanoid") or nil
									local aZ = aX ~= nil and aY ~= nil and aY.Health > 0
									if aZ and as.FindChildOfClass(aX, "ForceField") == nil then
										local a2, _ = aC.CheckDefenseBlockers(aW, aX, aJ)
										if a2 then
											local a3, a4, a5 = aC.ResolveHitboxes(aX, aG, aJ)
											if a3 ~= nil and a4 ~= nil and a5 ~= nil then
												local a6 = aF == _T or a5.inFov or (aC.LockedPlayer == aW)
												if a6 then
													local a7 = aw.ResolveAimPoint(aW, aX, a3, a4)
													local a8, a9 = av.PredictPosition(aW, a3, aJ, a7, aQ)
													local a_ = aJ
													local ba = _F
													local bb = nil
													local bc = (aP == "OnAllTargets")
													if bc then
														a_, ba, bb = aB.FindBestAnchor(aJ, a8, aI, aX, aN)
													else
														bb = az.TraceVisibility(aJ, a8, aI, aX, aN, 4)
													end
													local bd = (not aL) or bb.visible or (aM and bb.wallbanged) or ba
													if bd then
														local be = a5.mode == "3D Angle" and (a5.angleDeg * 10)
															or a5.distancePx
														local bf = be
														if aC.LockedPlayer == aW then
															bf = bf - 5000
														elseif aO and aw.IsPriorityHacker(aW) then
															bf = bf - 1200
														end
														if not bb.visible then
															bf = bf + 85
														end
														if bf < aU then
															aU = bf
															aT = {
																player = aW,
																character = aX,
																humanoid = aY,
																part = a3,
																rawPoint = a4,
																aimPoint = a8,
																origin = a_,
																usedManip = ba,
																wallbanged = (not bb.visible) and (bb.wallbanged == _T),
																wallThickness = bb.totalThickness or 0,
																flightTime = a9 or 0,
																measure = a5,
																weapon = aQ,
																score = bf,
															}
														end
													end
												end
											end
										end
									end
								end
							end
							if aT ~= nil and aP == "OnBestTarget" and aT.usedManip == _F then
								local aW, aX, aY = aB.FindBestAnchor(aJ, aT.aimPoint, aI, aT.character, aN)
								if aX then
									aT.origin = aW
									aT.usedManip = _T
									if aY then
										aT.wallbanged = (not aY.visible) and (aY.wallbanged == _T)
										aT.wallThickness = aY.totalThickness or 0
									end
								end
							end
							av.PruneDisconnected(aV)
							aw.PruneDisconnected(aV)
							aC.LastBest = aT
							return aT
						end
						function aC.ToggleLockOnBest()
							local aE = os.clock()
							if aE - (aC.LastLockToggleTime or 0) < 0.2 then
								return aC.LockedPlayer
							end
							aC.LastLockToggleTime = aE
							if aC.LockedPlayer ~= nil then
								aA.Push("TARGETLOCK", "Unlocked target", aC.LockedPlayer.Name)
								aC.LockedPlayer = nil
								return nil
							end
							local aF = aC.SelectBestTarget(nil, _F)
							if aF and aF.player then
								aC.LockedPlayer = aF.player
								aA.Push("TARGETLOCK", "Locked target", aF.player.Name)
								return aF.player
							end
							return nil
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = ap.Diagnostics
						local av = aq.TargetSelector
						local aw = aq.Wallbang
						local ax = {}
						ap.Metamethods = ax
						local function ay()
							if an("SilentEnabled", _F) or an("RageEnabled", _F) then
								return _T
							end
							return _F
						end
						local function az()
							return an("RageEnabled", _F) or an("SpinEn", _F)
						end
						local function aA(aB, aC)
							local aD = aC - aB
							if aD.Magnitude < 0.001 then
								return nil, nil, nil
							end
							local aE = aD.Unit
							local aF = _CF.lookAt(aB, aC)
							local aG = math.atan2(-aE.X, -aE.Z)
							local aH = math.asin(_mc(aE.Y, -1, 1))
							return aF, aG, aH
						end
						local function aB(aC, aD, aE, aF, aG, aH, aI, aJ, aK)
							if aK > 4 then
								return aC, _F
							end
							local aL = _tf(aC)
							local aM = type(aD) == "string" and _slw(aD) or ""
							if aL == "Vector3" then
								if aM == "direction" or aM == "dir" or aM == "lookvector" or aM == "unit" then
									local aN = aF - aE
									if aN.Magnitude > 0.001 then
										return aN.Unit * _mx(aC.Magnitude, 1), _T
									end
								elseif aM == "origin" or aM == "muzzle" or aM == "start" then
									return aE, _T
								elseif
									aM == "hit"
									or aM == "hitpos"
									or aM == "position"
									or aM == "pos"
									or aM == "targetpos"
									or aM == "end"
								then
									return aF, _T
								elseif aM == "normal" then
									local aN = aE - aF
									if aN.Magnitude > 0.001 then
										return aN.Unit, _T
									end
								else
									local aN = aC.Magnitude
									if aN > 0.95 and aN < 1.05 then
										local aO = aF - aE
										if aO.Magnitude > 0.001 then
											return aO.Unit, _T
										end
									elseif (aC - aE).Magnitude > 3 and (aC - aF).Magnitude < 450 then
										return aF, _T
									end
								end
								return aC, _F
							elseif aL == "CFrame" then
								if aM == "origin" or aM == "muzzle" or aM == "start" then
									return _CF.lookAt(aE, aF), _T
								elseif aM == "hit" or aM == "target" then
									return _CF.lookAt(aF, aF + aH.LookVector), _T
								elseif aM == "cframe" or aM == "camera" or aM == "look" or aM == "rotation" then
									return aH, _T
								else
									if (aC.Position - aE).Magnitude < 16 then
										return _CF.lookAt(aE, aF), _T
									else
										return aH, _T
									end
								end
							elseif aL == "Ray" then
								local aN = aF - aE
								if aN.Magnitude > 0.001 then
									return Ray.new(aE, aN.Unit * _mx(aC.Direction.Magnitude, 1)), _T
								end
								return aC, _F
							elseif aL == "Instance" and aG ~= nil then
								if
									aM == "part"
									or aM == "hitpart"
									or aM == "instance"
									or aM == "target"
									or aM == "hit"
								then
									if aC:IsA("BasePart") then
										return aG, _T
									end
								end
								return aC, _F
							elseif aL == "table" then
								local aN = _F
								local aO = {}
								for k, aP in _pr(aC) do
									local aQ, aR = aB(aP, k, aE, aF, aG, aH, aI, aJ, aK + 1)
									aO[k] = aQ
									if aR then
										aN = _T
									end
								end
								if aN then
									return aO, _T
								end
								return aC, _F
							end
							return aC, _F
						end
						local function aC(aD, aE, aF)
							local aG = aF.origin
							local aH = aF.aimPoint
							local aI = aF.part
							local aJ, aK, aL = aA(aG, aH)
							if not aJ then
								return _F
							end
							local aM = _F
							for i = 1, aE do
								local a = aD[i]
								local aN, aO = aB(a, nil, aG, aH, aI, aJ, aK, aL, 1)
								if aO then
									aD[i] = aN
									aM = _T
								end
							end
							return aM
						end
						local function aD(aE, aF)
							local aG = az()
							local aH = av.LastBest
							local aI = as.GetCamera()
							if not aG and not (ay() and aH ~= nil) then
								return _F
							end
							local aJ, aK, aL
							if aG then
								local aM = _tn(an("SpinSpd", 25)) or 25
								local aN = an("RagePitch", "Down")
								local t = os.clock()
								aJ = (t * aM * 12) % (math.pi * 2) - math.pi
								if aN == "Down" then
									aK = -1.48
								elseif aN == "Up" then
									aK = 1.48
								elseif aN == "Jitter" then
									aK = (_mf(t * 20) % 2 == 0) and -1.42 or 1.42
								else
									aK = 0
								end
								if aI then
									aL = _cf(aI.CFrame.Position) * _ca(0, aJ, 0) * _ca(aK, 0, 0)
								end
							elseif aH ~= nil and aI ~= nil then
								aL, aJ, aK = aA(aH.origin, aH.aimPoint)
							end
							if aJ == nil then
								return _F
							end
							local aM = _F
							for i = 1, aF do
								local a = aE[i]
								local t = _tf(a)
								if t == "Vector2" then
									aE[i] = _v2(aK, aJ)
									aM = _T
								elseif t == "Vector3" then
									if aL then
										aE[i] = aL.LookVector
										aM = _T
									end
								elseif t == "CFrame" then
									if aL then
										aE[i] = aL
										aM = _T
									end
								elseif t == "table" then
									local aN = table.clone(a)
									local aO = _F
									if aN.Pitch ~= nil then
										aN.Pitch = aK
										aO = _T
									end
									if aN.Yaw ~= nil then
										aN.Yaw = aJ
										aO = _T
									end
									if aN.LookVector ~= nil and aL then
										aN.LookVector = aL.LookVector
										aO = _T
									end
									if aN.CFrame ~= nil and aL then
										aN.CFrame = aL
										aO = _T
									end
									if aO then
										aE[i] = aN
										aM = _T
									end
								end
							end
							return aM
						end
						local function aE(aF, aG, aH)
							if _tf(aF) ~= "Vector3" or _tf(aG) ~= "Vector3" then
								return _F
							end
							local aI = aG.Magnitude
							if aI < 15 then
								return _F
							end
							if aH ~= nil then
								local aJ = aH.CFrame.Position
								if (aF - aJ).Magnitude <= 14 then
									return _T
								end
							end
							local lp = as.GetLocalPlayer()
							local aJ = lp and as.GetCharacter(lp) or nil
							local aK = aJ and as.FindChild(aJ, "Head") or nil
							if aK and (aF - aK.Position).Magnitude <= 12 then
								return _T
							end
							return _F
						end
						function ax.BuildWallbangIncludeParams(aF)
							local p = _RP.new()
							p.FilterType = Enum.RaycastFilterType.Include
							p.FilterDescendantsInstances = { aF }
							p.IgnoreWater = _T
							return p
						end
						function ax.Install()
							if ar.MetamethodsInstalled then
								return _T
							end
							local lp = as.GetLocalPlayer()
							local aF = type(as.hookmetamethod) == "function"
							local aG = type(as.getrawmetatable) == "function" and type(as.setreadonly) == "function"
							if not aF and not aG then
								au.Push("WARN", "No metamethod hook API available in executor")
								return _F
							end
							local aH = nil
							local aI = nil
							local function aJ(self, ...)
								local aK = as.GetNamecallMethod()
								local aL = as.CheckCaller()
								if not aL and _tf(self) == "Instance" then
									if (aK == "Kick" or aK == "kick") and self == lp then
										if an("AntiKick", _T) or an("ExtAntiKick", _T) then
											ar.BlockedKickCount = (ar.BlockedKickCount or 0) + 1
											au.Push("BYPASS", "Blocked LocalPlayer:Kick", as.GetCallingScriptName())
											return nil
										end
									end
									if aK == "FireServer" or aK == "InvokeServer" then
										local aM = self.Name
										if
											(an("AntiKick", _T) or an("ExtBlockTelemetry", _T))
											and at.IsBanOrTelemetryRemote(aM)
										then
											ar.BlockedRemoteCount = (ar.BlockedRemoteCount or 0) + 1
											au.Push(
												"BYPASS",
												"Blocked telemetry/ban remote: " .. aM,
												as.GetCallingScriptName()
											)
											if aK == "InvokeServer" then
												return _T
											end
											return nil
										end
										if at.IsRotationRemote(aM) then
											local aN = table.pack(...)
											if aD(aN, aN.n) then
												return aH(self, table.unpack(aN, 1, aN.n))
											end
										elseif at.IsCombatRemote(aM) and ay() then
											if av.RollChance() then
												local aN = av.SelectBestTarget(nil, _F)
												if aN ~= nil then
													local aO = table.pack(...)
													if aC(aO, aO.n, aN) then
														ar.RedirectedCount = (ar.RedirectedCount or 0) + 1
														if aN.wallbanged then
															ar.WallbangCount = (ar.WallbangCount or 0) + 1
														end
														if aq.TracerBridge then
															aq.TracerBridge.OnShotRedirected(aN)
														end
														return aH(self, table.unpack(aO, 1, aO.n))
													end
												end
											end
										elseif at.IsStateRemote(aM) and an("RageEnabled", _F) then
											local aN = table.pack(...)
											for aO = 1, aN.n do
												local aP = aN[aO]
												if type(aP) == "table" and aP.StartShooting ~= nil then
													local aQ = table.clone(aP)
													aQ.StartShooting = 0
													aQ.StartReloading = 0
													aN[aO] = aQ
													return aH(self, table.unpack(aN, 1, aN.n))
												end
											end
										end
									end
									if aK == "Raycast" and self == workspace and ay() then
										local aM, aN, aO = ...
										local aP = as.GetCamera()
										if aE(aM, aN, aP) and av.RollChance() then
											local aQ = av.SelectBestTarget(aM, _F)
											if aQ ~= nil then
												local aR = aQ.usedManip and aQ.origin or aM
												local aS = aQ.aimPoint - aR
												if aS.Magnitude > 0.001 then
													local aT = _mx(aN.Magnitude, aS.Magnitude + 4)
													local aU = aS.Unit * aT
													local aV = aO
													if an("SilentWallbang", _F) or aQ.wallbanged then
														aV = ax.BuildWallbangIncludeParams(aQ.character)
														ar.WallbangCount = (ar.WallbangCount or 0) + 1
													end
													ar.RedirectedCount = (ar.RedirectedCount or 0) + 1
													if aq.TracerBridge then
														aq.TracerBridge.OnShotRedirected(aQ)
													end
													return aH(self, aR, aU, aV)
												end
											end
										end
									end
									if
										(
											aK == "FindPartOnRay"
											or aK == "FindPartOnRayWithIgnoreList"
											or aK == "FindPartOnRayWithWhitelist"
										)
										and self == workspace
										and ay()
									then
										local aM = table.pack(...)
										local aN = aM[1]
										local aO = as.GetCamera()
										if _tf(aN) == "Ray" and aE(aN.Origin, aN.Direction, aO) then
											if av.RollChance() then
												local aP = av.SelectBestTarget(aN.Origin, _F)
												if aP ~= nil then
													local aQ = aP.usedManip and aP.origin or aN.Origin
													local aR = aP.aimPoint - aQ
													if aR.Magnitude > 0.001 then
														local aS = _mx(aN.Direction.Magnitude, aR.Magnitude + 4)
														aM[1] = Ray.new(aQ, aR.Unit * aS)
														ar.RedirectedCount = (ar.RedirectedCount or 0) + 1
														if aq.TracerBridge then
															aq.TracerBridge.OnShotRedirected(aP)
														end
														return aH(self, table.unpack(aM, 1, aM.n))
													end
												end
											end
										end
									end
									if (aK == "Spherecast" or aK == "Blockcast") and self == workspace and ay() then
										local aM = table.pack(...)
										local aN = as.GetCamera()
										local aO = _tf(aM[1]) == "Vector3" and aM[1]
											or (_tf(aM[1]) == "CFrame" and aM[1].Position or nil)
										local aP = (aK == "Spherecast") and 3 or 3
										local aQ = aM[aP]
										if aO and _tf(aQ) == "Vector3" and aE(aO, aQ, aN) then
											if av.RollChance() then
												local aR = av.SelectBestTarget(aO, _F)
												if aR ~= nil then
													local aS = aR.usedManip and aR.origin or aO
													local aT = aR.aimPoint - aS
													if aT.Magnitude > 0.001 then
														if _tf(aM[1]) == "Vector3" then
															aM[1] = aS
														elseif _tf(aM[1]) == "CFrame" then
															aM[1] = _CF.lookAt(aS, aR.aimPoint)
														end
														aM[aP] = aT.Unit * _mx(aQ.Magnitude, aT.Magnitude + 4)
														if
															(an("SilentWallbang", _F) or aR.wallbanged)
															and _tf(aM[4]) ~= "nil"
														then
															aM[4] = ax.BuildWallbangIncludeParams(aR.character)
														end
														ar.RedirectedCount = (ar.RedirectedCount or 0) + 1
														return aH(self, table.unpack(aM, 1, aM.n))
													end
												end
											end
										end
									end
									if (aK == "ViewportPointToRay" or aK == "ScreenPointToRay") and ay() then
										local aM = as.GetCamera()
										if aM ~= nil and self == aM then
											local aN = aH(self, ...)
											if _tf(aN) == "Ray" and av.RollChance() then
												local aO = av.SelectBestTarget(aN.Origin, _F)
												if aO ~= nil then
													local aP = aO.usedManip and aO.origin or aN.Origin
													local aQ = aO.aimPoint - aP
													if aQ.Magnitude > 0.001 then
														ar.RedirectedCount = (ar.RedirectedCount or 0) + 1
														return Ray.new(aP, aQ.Unit)
													end
												end
											end
											return aN
										end
									end
								end
								return aH(self, ...)
							end
							local function aK(self, aL)
								if not as.CheckCaller() and _tf(self) == "Instance" and type(aL) == "string" then
									if
										(aL == "Hit" or aL == "Target" or aL == "UnitRay" or aL == "Origin") and ay()
									then
										local aM, aN = _pc(function()
											return self:IsA("Mouse")
										end)
										if aM and aN then
											local aO = av.LastBest
											if aO == nil then
												aO = av.SelectBestTarget(nil, _F)
											end
											if aO ~= nil and av.LastShotRoll ~= _F then
												if aL == "Target" then
													return aO.part
												elseif aL == "Hit" then
													return _CF.lookAt(
														aO.aimPoint,
														aO.aimPoint + (aO.aimPoint - aO.origin).Unit
													)
												elseif aL == "Origin" then
													return _CF.lookAt(aO.origin, aO.aimPoint)
												elseif aL == "UnitRay" then
													local aP = aO.aimPoint - aO.origin
													if aP.Magnitude > 0.001 then
														return Ray.new(aO.origin, aP.Unit)
													end
												end
											end
										end
									end
									if (aL == "WalkSpeed" or aL == "JumpPower") and an("ExtSpoofHumanoid", _T) then
										local aM, aN = _pc(function()
											return self:IsA("Humanoid")
										end)
										if aM and aN then
											local aO = as.GetLocalPlayer()
											local aP = aO and as.GetCharacter(aO) or nil
											if aP and self.Parent == aP then
												if aL == "WalkSpeed" then
													return 16
												else
													return 50
												end
											end
										end
									end
								end
								return aI(self, aL)
							end
							local aL = as.WrapCClosure(aJ)
							local aM = as.WrapCClosure(aK)
							if aF then
								local aN, aO = _pc(as.hookmetamethod, game, "__namecall", aL)
								if aN and type(aO) == "function" then
									aH = aO
									ar.OrigNamecall = aO
									ac.Hooks.OrigNamecall = aO
									ac.Hooks.NamecallInstalled = _T
								end
								local aP, aQ = _pc(as.hookmetamethod, game, "__index", aM)
								if aP and type(aQ) == "function" then
									aI = aQ
									ar.OrigIndex = aQ
								end
							elseif aG then
								local aN, mt = _pc(as.getrawmetatable, game)
								if aN and type(mt) == "table" then
									local aO = type(as.isreadonly) == "function" and as.isreadonly(mt) or _T
									as.SetReadonly(mt, _F)
									if type(mt.__namecall) == "function" then
										aH = mt.__namecall
										ar.OrigNamecall = aH
										ac.Hooks.OrigNamecall = aH
										ac.Hooks.NamecallInstalled = _T
										mt.__namecall = aL
									end
									if type(mt.__index) == "function" then
										aI = mt.__index
										ar.OrigIndex = aI
										mt.__index = aM
									end
									if aO then
										as.SetReadonly(mt, _T)
									end
								end
							end
							ar.MetamethodsInstalled = (aH ~= nil or aI ~= nil)
							au.Push(
								"HOOK",
								"Metamethod engine installed",
								_sf("namecall=%s index=%s", _ts(aH ~= nil), _ts(aI ~= nil))
							)
							return ar.MetamethodsInstalled
						end
						function ax.Restore()
							local aF = _F
							local aG = type(as.hookmetamethod) == "function"
							if ar.OrigNamecall ~= nil then
								if aG then
									_pc(as.hookmetamethod, game, "__namecall", ar.OrigNamecall)
									aF = _T
								elseif type(as.getrawmetatable) == "function" then
									local aH, mt = _pc(as.getrawmetatable, game)
									if aH and type(mt) == "table" then
										as.SetReadonly(mt, _F)
										mt.__namecall = ar.OrigNamecall
										as.SetReadonly(mt, _T)
										aF = _T
									end
								end
								ar.OrigNamecall = nil
								ac.Hooks.OrigNamecall = nil
								ac.Hooks.NamecallInstalled = _F
							end
							if ar.OrigIndex ~= nil then
								if aG then
									_pc(as.hookmetamethod, game, "__index", ar.OrigIndex)
									aF = _T
								elseif type(as.getrawmetatable) == "function" then
									local aH, mt = _pc(as.getrawmetatable, game)
									if aH and type(mt) == "table" then
										as.SetReadonly(mt, _F)
										mt.__index = ar.OrigIndex
										as.SetReadonly(mt, _T)
										aF = _T
									end
								end
								ar.OrigIndex = nil
							end
							ar.MetamethodsInstalled = _F
							if aF then
								au.Push("RESTORE", "Metamethod hooks restored")
							end
							return aF
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = ap.Diagnostics
						local av = {}
						ap.PatchedFuncs = av
						function av.HookTableMethod(aw, ax, ay, az)
							if type(aw) ~= "table" or type(aw[ax]) ~= "function" then
								return _F
							end
							for i = 1, #ar.RestoreRecords do
								local r = ar.RestoreRecords[i]
								if r.tbl == aw and r.key == ax then
									return _T
								end
							end
							local aA = aw[ax]
							_tin(
								ar.RestoreRecords,
								{ kind = "table_method", name = az or _ts(ax), tbl = aw, key = ax, orig = aA }
							)
							aw[ax] = function(...)
								return ay(aA, ...)
							end
							return _T
						end
						function av.SafeHookFunction(aw, ax, ay)
							if type(as.hookfunction) ~= "function" or type(aw) ~= "function" then
								return _F, nil
							end
							if ar.HookedFuncs[ay] ~= nil then
								return _T, ar.HookedFuncs[ay].orig
							end
							local az = nil
							local aA = as.WrapCClosure(function(...)
								return ax(az, ...)
							end)
							local ok, aB = _pc(as.hookfunction, aw, aA)
							if ok and type(aB) == "function" then
								az = aB
								ar.HookedFuncs[ay] = { target = aw, orig = aB }
								return _T, aB
							end
							return _F, nil
						end
						function av.PatchConstant(fn, aw, ax, ay, az)
							if type(as.setconstant) ~= "function" or type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(as.setconstant, fn, aw, ax)
							if ok then
								_tin(ar.ConstantPatches, { fn = fn, index = aw, orig = ay, tag = az })
								return _T
							end
							return _F
						end
						function av.InstallPingSpoofer()
							local lp = as.GetLocalPlayer()
							if lp == nil or type(as.hookfunction) ~= "function" then
								return _F
							end
							local aw = "PlayerGetNetworkPing"
							if ar.HookedFuncs[aw] ~= nil then
								return _T
							end
							local ax, fn = _pc(function()
								return lp.GetNetworkPing
							end)
							if not ax or type(fn) ~= "function" then
								return _F
							end
							return av.SafeHookFunction(fn, function(ay, self, ...)
								if an("ExtSpoofPingEnabled", _F) and self == lp then
									local az = an("ExtSpoofPingMode", "Real")
									local aA = _tn(an("ExtSpoofPingMin", 35)) or 35
									local aB = _tn(an("ExtSpoofPingMax", 65)) or 65
									if aB < aA then
										aB = aA
									end
									if az == "Fixed" then
										return aA / 1000
									elseif az == "Jitter" then
										local ms = aA + math.random() * (aB - aA)
										return ms / 1000
									elseif az == "Sine" then
										local aC = (math.sin(os.clock() * 2.4) + 1) * 0.5
										return (aA + aC * (aB - aA)) / 1000
									end
								end
								return ay(self, ...)
							end, aw)
						end
						function av.InstallAntiAFK()
							if not an("ExtAntiAFK", _T) then
								return 0
							end
							local lp = as.GetLocalPlayer()
							if lp == nil or type(as.getconnections) ~= "function" then
								return 0
							end
							local aw, ax = _pc(function()
								return lp.Idled
							end)
							if not aw or ax == nil then
								return 0
							end
							local ay, az = _pc(as.getconnections, ax)
							if not ay or type(az) ~= "table" then
								return 0
							end
							local aA = 0
							for i = 1, #az do
								local aB = az[i]
								if aB ~= nil then
									local aC = _F
									for j = 1, #ar.DisabledConnections do
										if ar.DisabledConnections[j] == aB then
											aC = _T
											break
										end
									end
									if not aC then
										local aD = _pc(function()
											if type(aB.Disable) == "function" then
												aB:Disable()
												_tin(ar.DisabledConnections, aB)
												aA += 1
											end
										end)
										if not aD then
										end
									end
								end
							end
							if aA > 0 then
								au.Push("BYPASS", _sf("Disabled %d LocalPlayer.Idled connections", aA))
							end
							return aA
						end
						function av.ApplyRivalsControllerHooks()
							local aw = 0
							if an("ExtOOBBypass", _T) then
								local ax = ar.ControllerCache.OutOfBoundsMachine
								if type(ax) == "table" then
									if type(ax.SetClientCheckDisabled) == "function" then
										_pc(ax.SetClientCheckDisabled, ax, _T)
										aw += 1
									end
									if type(ax._CheckOutOfBounds) == "function" then
										if
											av.HookTableMethod(ax, "_CheckOutOfBounds", function()
												return _F
											end, "OOB._CheckOutOfBounds")
										then
											aw += 1
										end
									end
								end
							end
							local ax = ar.ControllerCache.CameraController
							if type(ax) == "table" then
								if an("ExtCamSwayDisable", _T) and type(ax.GetCameraSway) == "function" then
									if
										av.HookTableMethod(ax, "GetCameraSway", function(ay, self, ...)
											if an("ExtCamSwayDisable", _T) then
												return _CF.identity
											end
											return ay(self, ...)
										end, "CameraController.GetCameraSway")
									then
										aw += 1
									end
								end
								if an("ExtCamShakeDisable", _T) and type(ax.Shake) == "function" then
									if
										av.HookTableMethod(ax, "Shake", function(ay, self, ...)
											if an("ExtCamShakeDisable", _T) then
												return nil
											end
											return ay(self, ...)
										end, "CameraController.Shake")
									then
										aw += 1
									end
								end
							end
							if
								an("ExtCamShakeDisable", _T)
								and type(as.getgc) == "function"
								and type(as.getconstants) == "function"
							then
								local ay, az = _pc(as.getgc, _F)
								if ay and type(az) == "table" then
									for i = 1, #az do
										local fn = az[i]
										if type(fn) == "function" then
											local aA = type(as.isexecutorclosure) == "function"
												and as.isexecutorclosure(fn)
											if not aA then
												local aB, aC = _pc(as.getconstants, fn)
												if aB and type(aC) == "table" then
													for aD, aE in _pr(aC) do
														if aE == "_camera_shaker" then
															if
																av.PatchConstant(
																	fn,
																	aD,
																	"_camera_shaker_disabled",
																	aE,
																	"CameraShakerTag"
																)
															then
																aw += 1
															end
														end
													end
												end
											end
										end
									end
								end
							end
							if
								an("ExtNoSpreadHook", _F)
								or an("NoRecoil", _F)
								or an("NoSpread", _F)
								or an("RapidFire", _F)
							then
								local ay = ar.WeaponTableCache
								for i = 1, #ay do
									local wt = ay[i]
									if type(wt) == "table" then
										if an("ExtNoSpreadHook", _F) or an("NoSpread", _F) then
											if type(wt.Spread) == "number" and wt.Spread > 0 then
												_tin(
													ar.RestoreRecords,
													{ kind = "table_field", tbl = wt, key = "Spread", orig = wt.Spread }
												)
												wt.Spread = 0
												aw += 1
											end
										end
										if an("NoRecoil", _F) and type(wt._recoil_spring) == "table" then
											if type(wt._recoil_spring.Shove) == "function" then
												if
													av.HookTableMethod(
														wt._recoil_spring,
														"Shove",
														function(az, self, ...)
															if an("NoRecoil", _F) then
																return nil
															end
															return az(self, ...)
														end,
														"WeaponRecoilSpring.Shove"
													)
												then
													aw += 1
												end
											end
										end
									end
								end
							end
							local ay = ar.ControllerCache.FighterReplication
							if type(ay) == "table" and type(ay._VerifyVisibility) == "function" then
								if
									av.HookTableMethod(ay, "_VerifyVisibility", function(az, self, ...)
										local aA = an("SilentEnabled", _F) or an("RageEnabled", _F)
										if aA and (an("SilentManip", _F) or an("SilentManipMode", "Off") ~= "Off") then
											return _T
										end
										return az(self, ...)
									end, "FighterReplication._VerifyVisibility")
								then
									aw += 1
								end
							end
							local az = ar.ControllerCache.MechanicsController
							if type(az) == "table" and type(az._HookEquipCooldown) == "function" then
								if
									av.HookTableMethod(az, "_HookEquipCooldown", function(aA, self, ...)
										if an("RapidFire", _F) then
											return 0
										end
										return aA(self, ...)
									end, "MechanicsController._HookEquipCooldown")
								then
									aw += 1
								end
							end
							if type(ax) == "table" and type(ax.SetRotation) == "function" then
								if
									av.HookTableMethod(ax, "SetRotation", function(aA, self, ...)
										local aB = ar.ControllerCache.ReplicationController
										if (an("RageEnabled", _F) or an("SpinEn", _F)) and type(aB) == "table" then
											if type(aB.SuppressCameraReplication) == "function" then
												_pc(aB.SuppressCameraReplication, aB, _T)
											end
										end
										return aA(self, ...)
									end, "CameraController.SetRotation")
								then
									aw += 1
								end
							end
							local aA = ar.ControllerCache.ClientViewModel
							if type(aA) == "table" and type(aA.MuzzleFlash) == "function" then
								if
									av.HookTableMethod(aA, "MuzzleFlash", function(aB, self, ...)
										if an("ExtCamShakeDisable", _T) and an("NoRecoil", _F) then
											return nil
										end
										return aB(self, ...)
									end, "ClientViewModel.MuzzleFlash")
								then
									aw += 1
								end
							end
							if
								type(az) == "table"
								and type(as.getupvalues) == "function"
								and type(as.setupvalue) == "function"
							then
								local aB = _F
								for i = 1, #ar.UpvaluePatches do
									if ar.UpvaluePatches[i].tag == "MechanicsBaseJumpPower" then
										aB = _T
										break
									end
								end
								if not aB then
									for _, aC in _pr(az) do
										if type(aC) == "function" then
											local aD, aE = _pc(as.getupvalues, aC)
											if aD and type(aE) == "table" then
												for aF, aG in _pr(aE) do
													if
														type(aG) == "table"
														and type(_rg(aG, "BASE_JUMPPOWER")) == "number"
													then
														local aH = _sm({}, {
															__index = function(_, k)
																if
																	k == "BASE_JUMPPOWER" and an("ExtSpoofHumanoid", _T)
																then
																	return _rg(aG, "BASE_JUMPPOWER")
																end
																return aG[k]
															end,
															__newindex = function(_, k, v)
																aG[k] = v
															end,
														})
														if _pc(as.setupvalue, aC, aF, aH) then
															_tin(
																ar.UpvaluePatches,
																{ fn = aC, index = aF, orig = aG, tag = "MechanicsBaseJumpPower" }
															)
															aw += 1
														end
														break
													end
												end
											end
										end
									end
								end
							end
							local aB = ar.ControllerCache.SeasonLibrary
							if type(aB) == "table" and type(aB.GetHighestELOLeaderboardRanking) == "function" then
								if
									av.HookTableMethod(aB, "GetHighestELOLeaderboardRanking", function(aC, self, ...)
										local aD, aE = _pc(aC, self, ...)
										if aD then
											return aE
										end
										return nil
									end, "SeasonLibrary.GetHighestELOLeaderboardRanking")
								then
									aw += 1
								end
							end
							return aw
						end
						function av.SilenceScriptErrorTelemetry()
							if not an("ExtBlockTelemetry", _T) or type(as.getconnections) ~= "function" then
								return 0
							end
							local sc = as.GetService("ScriptContext")
							if sc == nil then
								return 0
							end
							local aw, ax = _pc(function()
								return sc.Error
							end)
							if not aw or ax == nil then
								return 0
							end
							local ay, az = _pc(as.getconnections, ax)
							if not ay or type(az) ~= "table" then
								return 0
							end
							local aA = 0
							for i = 1, #az do
								local aB = az[i]
								if aB ~= nil and type(aB.Function) == "function" then
									local aC = type(as.isexecutorclosure) == "function"
										and as.isexecutorclosure(aB.Function)
									if not aC then
										local aD = _F
										for j = 1, #ar.DisabledConnections do
											if ar.DisabledConnections[j] == aB then
												aD = _T
												break
											end
										end
										if not aD then
											local aE = _pc(function()
												if type(aB.Disable) == "function" then
													aB:Disable()
													_tin(ar.DisabledConnections, aB)
													aA += 1
												end
											end)
											if not aE then
											end
										end
									end
								end
							end
							if aA > 0 then
								au.Push("BYPASS", _sf("Silenced %d ScriptContext.Error telemetry listeners", aA))
							end
							return aA
						end
						function av.InstallAll()
							av.InstallPingSpoofer()
							av.InstallAntiAFK()
							av.SilenceScriptErrorTelemetry()
							local aw = av.ApplyRivalsControllerHooks()
							ar.FunctionsInstalled = _T
							if aw > 0 then
								au.Push("HOOK", _sf("Applied %d RIVALS controller/function patches", aw))
							end
							return _T
						end
						function av.RestoreAll()
							for i = #ar.RestoreRecords, 1, -1 do
								local aw = ar.RestoreRecords[i]
								if type(aw) == "table" and type(aw.tbl) == "table" then
									_pc(function()
										aw.tbl[aw.key] = aw.orig
									end)
								end
								ar.RestoreRecords[i] = nil
							end
							if type(as.hookfunction) == "function" then
								for aw, ax in _pr(ar.HookedFuncs) do
									if
										type(ax) == "table"
										and type(ax.target) == "function"
										and type(ax.orig) == "function"
									then
										_pc(as.hookfunction, ax.target, ax.orig)
									end
									ar.HookedFuncs[aw] = nil
								end
							else
								ar.HookedFuncs = {}
							end
							if type(as.setconstant) == "function" then
								for i = #ar.ConstantPatches, 1, -1 do
									local cp = ar.ConstantPatches[i]
									if type(cp) == "table" and type(cp.fn) == "function" then
										_pc(as.setconstant, cp.fn, cp.index, cp.orig)
									end
									ar.ConstantPatches[i] = nil
								end
							end
							if type(as.setupvalue) == "function" then
								for i = #ar.UpvaluePatches, 1, -1 do
									local up = ar.UpvaluePatches[i]
									if type(up) == "table" and type(up.fn) == "function" then
										_pc(as.setupvalue, up.fn, up.index, up.orig)
									end
									ar.UpvaluePatches[i] = nil
								end
							else
								ar.UpvaluePatches = {}
							end
							for i = #ar.DisabledConnections, 1, -1 do
								local aw = ar.DisabledConnections[i]
								if aw ~= nil then
									_pc(function()
										if type(aw.Enable) == "function" then
											aw:Enable()
										end
									end)
								end
								ar.DisabledConnections[i] = nil
							end
							local aw = ar.ControllerCache.OutOfBoundsMachine
							if type(aw) == "table" and type(aw.SetClientCheckDisabled) == "function" then
								_pc(aw.SetClientCheckDisabled, aw, _F)
							end
							ar.FunctionsInstalled = _F
							au.Push("RESTORE", "Restored all extended function/constant/upvalue/connection patches")
							return _T
						end
					end
					do
						local as = ap.Safe
						local at = aq.TargetSelector
						local au = aq.FOV
						local av = {}
						aq.AmmoTracker = av
						av.ExpectedAmmoRaw = nil
						av.OutstandingSpend = 0
						av.OutstandingDeadline = nil
						av.NextLikelyShotAt = 0
						function av.Sync(aw)
							local ax = aw or os.clock()
							local ay = ar.WeaponTableCache
							for i = 1, #ay do
								local wt = ay[i]
								if type(wt) == "table" and type(wt.GetAmmo) == "function" then
									local az, aA = _pc(wt.GetAmmo, wt)
									if az and type(aA) == "number" then
										local aB = wt._expectedAmmoRaw
										if type(aB) == "number" then
											if aA > aB then
												av.OutstandingSpend = 0
												av.OutstandingDeadline = nil
											elseif aA < aB then
												local aC = _mx((wt._outstandingAmmoSpend or 0) - (aB - aA), 0)
												av.OutstandingSpend = aC
												av.ExpectedAmmoRaw = aA
											end
										end
										if
											type(wt._outstandingAmmoSpendDeadline) == "number"
											and ax >= wt._outstandingAmmoSpendDeadline
										then
											av.OutstandingSpend = 0
											av.NextLikelyShotAt = 0
											av.OutstandingDeadline = nil
										end
									end
								end
							end
						end
						local aw = {}
						aq.TracerBridge = aw
						aw.LastShot = nil
						aw.CooldownMap = {}
						function aw.OnShotRedirected(ax)
							if ax == nil then
								return
							end
							local ay = os.clock()
							aw.LastShot = {
								t = ay,
								origin = ax.origin,
								hitPos = ax.aimPoint,
								player = ax.player,
								partName = ax.part and ax.part.Name or "Head",
								wallbanged = ax.wallbanged == _T,
								manip = ax.usedManip == _T,
							}
							if an("SilentTracerBridge", _T) and type(ai) == "table" then
								local az = aw.CooldownMap.lastTracer or 0
								if ay - az >= 0.03 then
									aw.CooldownMap.lastTracer = ay
									if type(ai.SpawnBulletTracer) == "function" then
										_pc(ai.SpawnBulletTracer, ai, ax.origin, ax.aimPoint)
									end
								end
							end
						end
						local ax = {}
						aq.Overlay = ax
						ax.Objects = nil
						local function ay(az)
							local aA = (type(ae.Drawing) == "table" and ae.Drawing)
								or (type(Drawing) == "table" and Drawing)
							if not aA or type(aA.new) ~= "function" then
								return nil
							end
							local ok, aB = _pc(aA.new, az)
							if ok then
								return aB
							end
							return nil
						end
						function ax.EnsureInit()
							if ax.Objects ~= nil then
								return ax.Objects
							end
							local az = ay("Line")
							local aA = ay("Circle")
							local aB = ay("Text")
							local aC = ay("Circle")
							if az then
								az.Visible = _F
								az.Thickness = 1.5
								az.Color = _cr(255, 95, 110)
							end
							if aA then
								aA.Visible = _F
								aA.Radius = 4
								aA.Filled = _T
								aA.Color = _cr(255, 220, 90)
							end
							if aB then
								aB.Visible = _F
								aB.Size = 14
								aB.Center = _T
								aB.Outline = _T
								aB.Color = _cr(235, 240, 255)
							end
							if aC then
								aC.Visible = _F
								aC.Radius = 3
								aC.Filled = _F
								aC.Thickness = 1.5
								aC.Color = _cr(110, 230, 255)
							end
							ax.Objects = { snapLine = az, targetDot = aA, statusText = aB, manipDot = aC }
							return ax.Objects
						end
						function ax.HideAll()
							local az = ax.Objects
							if not az then
								return
							end
							for _, aA in _pr(az) do
								if aA ~= nil then
									_pc(function()
										aA.Visible = _F
									end)
								end
							end
						end
						function ax.Update()
							local az = an("SilentDebugLine", _F)
							local aA = an("SilentWallbangInfo", _F)
							local aB = an("SilentEnabled", _F) or an("RageEnabled", _F)
							if not aB or (not az and not aA) then
								ax.HideAll()
								return
							end
							local aC = as.GetCamera()
							if aC == nil then
								ax.HideAll()
								return
							end
							local aD = ax.EnsureInit()
							local aE = at.LastBest
							if aE == nil then
								ax.HideAll()
								return
							end
							local aF, aG, aH = _pc(function()
								return aC:WorldToViewportPoint(aE.aimPoint)
							end)
							if not aF or not aH or aG.Z <= 0 then
								ax.HideAll()
								return
							end
							local aI = au.GetReferencePoint(aC)
							local aJ = _v2(aG.X, aG.Y)
							if aD.snapLine then
								aD.snapLine.Visible = az
								if az then
									aD.snapLine.From = aI
									aD.snapLine.To = aJ
									aD.snapLine.Color = aE.wallbanged and _cr(255, 165, 65) or _cr(255, 95, 110)
								end
							end
							if aD.targetDot then
								aD.targetDot.Visible = az
								if az then
									aD.targetDot.Position = aJ
									aD.targetDot.Color = at.LockedPlayer == aE.player and _cr(110, 255, 140)
										or _cr(255, 220, 90)
								end
							end
							if aD.manipDot then
								local aK = az and aE.usedManip
								aD.manipDot.Visible = _F
								if aK then
									local aL, aM, aN = _pc(function()
										return aC:WorldToViewportPoint(aE.origin)
									end)
									if aL and aN and aM.Z > 0 then
										aD.manipDot.Position = _v2(aM.X, aM.Y)
										aD.manipDot.Visible = _T
									end
								end
							end
							if aD.statusText then
								aD.statusText.Visible = aA
								if aA then
									local aK = aE.wallbanged and _sf(" [WB %.1fst]", aE.wallThickness or 0) or ""
									local aL = aE.usedManip and " [MB]" or ""
									local aM = (at.LockedPlayer == aE.player) and " [LOCK]" or ""
									aD.statusText.Text = _sf("%s (%s)%s%s%s", aE.player.Name, aE.part.Name, aK, aL, aM)
									aD.statusText.Position = _v2(aJ.X, aJ.Y + 14)
								end
							end
						end
						function ax.Destroy()
							local az = ax.Objects
							if not az then
								return
							end
							for k, aA in _pr(az) do
								if aA ~= nil then
									_pc(function()
										aA.Visible = _F
										if type(aA.Remove) == "function" then
											aA:Remove()
										elseif type(aA.Destroy) == "function" then
											aA:Destroy()
										end
									end)
								end
								az[k] = nil
							end
							ax.Objects = nil
						end
					end
					do
						local as = ap.Safe
						local at = ap.Diagnostics
						local au = aq.TargetSelector
						local function av(aw)
							if not aj then
								return _F
							end
							local ax = aj.Options
							local ay = aj.Toggles
							return (not ax or ax[aw] == nil) and (not ay or ay[aw] == nil)
						end
						local function aw(ax, ay)
							if aj and type(aj.Notify) == "function" then
								_pc(aj.Notify, aj, ax, ay or 3)
							end
						end
						local ax = ak.TabSilent
						if ax ~= nil then
							local ay, az = _pc(function()
								return ax:AddLeftGroupbox("Prediction & Ballistics")
							end)
							if ay and az ~= nil then
								if av("SilentPredEnabled") then
									az:AddToggle(
										"SilentPredEnabled",
										{
											Text = "Projectile Prediction",
											Default = _T,
											Tooltip = "Compensate velocity & travel time for ballistic RIVALS weapons",
										}
									)
								end
								if av("SilentGravityComp") then
									az:AddToggle(
										"SilentGravityComp",
										{ Text = "Gravity Drop Compensation", Default = _T }
									)
								end
								if av("SilentPingComp") then
									az:AddToggle("SilentPingComp", { Text = "Ping Compensation", Default = _T })
								end
								if av("SilentPredLeadScale") then
									az:AddSlider(
										"SilentPredLeadScale",
										{ Text = "Prediction Lead Scale", Default = 1.0, Min = 0.5, Max = 1.5, Rounding = 2 }
									)
								end
								if av("SilentCustomProjSpeed") then
									az:AddSlider(
										"SilentCustomProjSpeed",
										{ Text = "Custom Proj Speed (0=Auto)", Default = 0, Min = 0, Max = 1200, Rounding = 0 }
									)
								end
								if av("SilentFOVMode") then
									az:AddDropdown(
										"SilentFOVMode",
										{
											Text = "FOV Origin Mode",
											Default = "Mouse",
											Values = { "Mouse", "Crosshair", "3D Angle" },
										}
									)
								end
								if av("SilentTracerBridge") then
									az:AddToggle("SilentTracerBridge", { Text = "Show Redirect Tracers", Default = _T })
								end
							end
							local aA, aB = _pc(function()
								return ax:AddRightGroupbox("Wallbang, Magic Bullet & Resolver")
							end)
							if aA and aB ~= nil then
								if av("SilentSurfaceAim") then
									aB:AddToggle(
										"SilentSurfaceAim",
										{
											Text = "Surface Hitbox Clamping",
											Default = _T,
											Tooltip = "Clamp target point to visible hitbox surface edge",
										}
									)
								end
								if av("SilentSurfaceReduce") then
									aB:AddSlider(
										"SilentSurfaceReduce",
										{ Text = "Surface Edge Inset %", Default = 12, Min = 0, Max = 65, Rounding = 0 }
									)
								end
								if av("SilentMaxWallbang") then
									aB:AddSlider(
										"SilentMaxWallbang",
										{ Text = "Max Wallbang Studs", Default = 18, Min = 2, Max = 60, Rounding = 0 }
									)
								end
								if av("SilentWallbangSteps") then
									aB:AddSlider(
										"SilentWallbangSteps",
										{ Text = "Max Wallbang Layers", Default = 4, Min = 1, Max = 8, Rounding = 0 }
									)
								end
								if av("SilentOriginManip") then
									aB:AddToggle(
										"SilentOriginManip",
										{
											Text = "Enable Origin Manipulation",
											Default = _F,
											Tooltip = "Probe legal peek offsets around head origin when occluded",
										}
									)
								end
								if av("SilentManipMode") then
									aB:AddDropdown(
										"SilentManipMode",
										{
											Text = "Magic Bullet Mode",
											Default = "Off",
											Values = { "Off", "OnBestTarget", "OnAllTargets" },
										}
									)
								end
								if av("SilentManipRadius") then
									aB:AddSlider(
										"SilentManipRadius",
										{ Text = "Origin Manip Radius", Default = 4.5, Min = 0.5, Max = 10.0, Rounding = 1 }
									)
								end
								if av("SilentAntiKatana") then
									aB:AddToggle("SilentAntiKatana", { Text = "Skip Deflecting Katana", Default = _T })
								end
								if av("SilentAntiShield") then
									aB:AddToggle(
										"SilentAntiShield",
										{ Text = "Skip Frontal Riot Shield", Default = _T }
									)
								end
								if av("SilentResolverEnabled") then
									aB:AddToggle("SilentResolverEnabled", { Text = "Anti-Aim Resolver", Default = _T })
								end
								if av("SilentResolverMode") then
									aB:AddDropdown(
										"SilentResolverMode",
										{
											Text = "Resolver Mode",
											Default = "Auto",
											Values = { "Auto", "Velocity", "Jitter", "Brute", "ZeroPitch" },
										}
									)
								end
								if av("SilentTargetLockBind") then
									local aC = aB:AddToggle("SilentTargetLockBind", {
										Text = "Target Lock Active",
										Default = _F,
										Callback = function(v)
											if v then
												au.ToggleLockOnBest()
											else
												au.LockedPlayer = nil
											end
										end,
									})
									if av("SilentTargetLockKey") and aC and type(aC.AddKeyPicker) == "function" then
										aC:AddKeyPicker("SilentTargetLockKey", {
											Default = "Y",
											Mode = "Toggle",
											Text = "Target Lock",
											Callback = function()
												au.ToggleLockOnBest()
											end,
										})
									end
								end
								if av("SilentDebugLine") then
									aB:AddToggle("SilentDebugLine", { Text = "Target Snap Line HUD", Default = _F })
								end
								if av("SilentWallbangInfo") then
									aB:AddToggle(
										"SilentWallbangInfo",
										{ Text = "Wallbang / Manip Badge", Default = _F }
									)
								end
							end
						end
						local ay = ak.TabSrv
						if ay ~= nil then
							local az, aA = _pc(function()
								return ay:AddRightGroupbox("Anticheat Bypass & Hook Engine")
							end)
							if az and aA ~= nil then
								if av("ExtAntiKick") then
									aA:AddToggle("ExtAntiKick", { Text = "Extended Anti-Kick Guard", Default = _T })
								end
								if av("ExtBlockTelemetry") then
									aA:AddToggle(
										"ExtBlockTelemetry",
										{ Text = "Block Telemetry / Ban Remotes", Default = _T }
									)
								end
								if av("ExtOOBBypass") then
									aA:AddToggle("ExtOOBBypass", {
										Text = "Disable OutOfBounds Check",
										Default = _T,
										Callback = function()
											if ap.PatchedFuncs then
												ap.PatchedFuncs.ApplyRivalsControllerHooks()
											end
										end,
									})
								end
								if av("ExtAntiAFK") then
									aA:AddToggle("ExtAntiAFK", {
										Text = "Anti-AFK (Disable Idled)",
										Default = _T,
										Callback = function(v)
											if v and ap.PatchedFuncs then
												ap.PatchedFuncs.InstallAntiAFK()
											end
										end,
									})
								end
								if av("ExtSpoofHumanoid") then
									aA:AddToggle(
										"ExtSpoofHumanoid",
										{ Text = "Spoof WalkSpeed / JumpPower", Default = _T }
									)
								end
								if av("ExtCamShakeDisable") then
									aA:AddToggle("ExtCamShakeDisable", {
										Text = "Disable Camera Shake Hook",
										Default = _T,
										Callback = function()
											if ap.PatchedFuncs then
												ap.PatchedFuncs.ApplyRivalsControllerHooks()
											end
										end,
									})
								end
								if av("ExtCamSwayDisable") then
									aA:AddToggle("ExtCamSwayDisable", {
										Text = "Disable Camera Sway Hook",
										Default = _T,
										Callback = function()
											if ap.PatchedFuncs then
												ap.PatchedFuncs.ApplyRivalsControllerHooks()
											end
										end,
									})
								end
								if av("ExtNoSpreadHook") then
									aA:AddToggle("ExtNoSpreadHook", {
										Text = "GC Weapon No-Spread Patch",
										Default = _F,
										Callback = function()
											if ap.PatchedFuncs then
												ap.PatchedFuncs.ApplyRivalsControllerHooks()
											end
										end,
									})
								end
								if av("ExtSpoofPingEnabled") then
									aA:AddToggle("ExtSpoofPingEnabled", { Text = "Spoof Network Ping", Default = _F })
								end
								if av("ExtSpoofPingMode") then
									aA:AddDropdown(
										"ExtSpoofPingMode",
										{
											Text = "Ping Spoof Mode",
											Default = "Real",
											Values = { "Real", "Fixed", "Jitter", "Sine" },
										}
									)
								end
								if av("ExtSpoofPingMin") then
									aA:AddSlider(
										"ExtSpoofPingMin",
										{ Text = "Spoof Ping Min (ms)", Default = 35, Min = 5, Max = 400, Rounding = 0 }
									)
								end
								if av("ExtSpoofPingMax") then
									aA:AddSlider(
										"ExtSpoofPingMax",
										{ Text = "Spoof Ping Max (ms)", Default = 65, Min = 5, Max = 450, Rounding = 0 }
									)
								end
								aA:AddButton({
									Text = "Rescan GC & Install Hooks",
									Func = function()
										ap.Scanner.ScanGC(_T)
										ap:InstallAll()
										local aB = at.GetSummary()
										aw(
											_sf(
												"Hooks active (Remotes: %d, Ctrls: %d, Weps: %d)",
												aB.CachedRemotes,
												aB.CachedControllers,
												aB.CachedWeapons
											),
											4
										)
									end,
								})
								aA:AddButton({
									Text = "Copy Hook Diagnostics",
									Func = function()
										local aB = at.FormatText(30)
										local aC = ae.SetClipboard or setclipboard or toclipboard
										if type(aC) == "function" then
											_pc(aC, aB)
											aw("Copied hook diagnostics to clipboard", 3)
										else
											aw(
												_sf(
													"Redirects: %d | Blocked: %d",
													ar.RedirectedCount,
													ar.BlockedRemoteCount
												),
												4
											)
										end
									end,
								})
								aA:AddButton({
									Text = "Restore Extended Hooks",
									Func = function()
										ap:RestoreAll()
										aw("Extended hooks restored", 3)
									end,
								})
							end
						end
					end
					do
						local as = ap.Safe
						local at = ap.Scanner
						local au = ap.Metamethods
						local av = ap.PatchedFuncs
						local aw = ap.Diagnostics
						local ax = aq.TargetSelector
						local ay = aq.AmmoTracker
						local az = aq.Overlay
						function ap:InstallAll()
							if ar.Restoring then
								return _F
							end
							local aA = au.Install()
							local aB = av.InstallAll()
							return aA or aB
						end
						function ap:RestoreAll()
							if ar.Restoring then
								return
							end
							ar.Restoring = _T
							_pc(az.Destroy)
							_pc(av.RestoreAll)
							_pc(au.Restore)
							ax.LockedPlayer = nil
							ax.LastBest = nil
							ar.Restoring = _F
						end
						if type(ag) == "table" then
							local aA = ag.InstallNamecallHook
							ag.InstallNamecallHook = function(self, ...)
								local aB = au.Install()
								av.InstallAll()
								if not aB and type(aA) == "function" then
									return aA(self, ...)
								end
								return aB
							end
						end
						function aq.GetCurrentTarget(aA, aB)
							return ax.SelectBestTarget(aA, aB)
						end
						function aq.GetLockedPlayer()
							return ax.LockedPlayer
						end
						function aq.ClearLockedPlayer()
							ax.LockedPlayer = nil
						end
						am("HooksExt:BootScan", function()
							at.ScanRemotes()
						end)
						am("HooksExt:BootInstall", function()
							ap:InstallAll()
						end)
						local aA = 0
						_tin(S.StepHooks, {
							name = "HooksExt:Heartbeat",
							fn = function(aB)
								if ar.Restoring then
									return
								end
								local aC = os.clock()
								at.ScanGC(_F)
								ay.Sync(aC)
								if aC - aA >= 0.015 then
									aA = aC
									local aD = an("SilentEnabled", _F) or an("RageEnabled", _F)
									if aD then
										local aE = as.GetCamera()
										if aE ~= nil then
											ax.SelectBestTarget(nil, _F)
										end
									else
										ax.LastBest = nil
									end
								end
								if ax.LockedPlayer ~= nil then
									local aD = as.GetCharacter(ax.LockedPlayer)
									local aE = aD and as.FindChildOfClass(aD, "Humanoid") or nil
									if not ax.LockedPlayer.Parent or not aD or not aE or aE.Health <= 0 then
										ax.LockedPlayer = nil
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "SilentExt:RenderStep",
							fn = function(aB)
								if ar.Restoring then
									return
								end
								az.Update()
							end,
						})
						_tin(S.UnloadHooks, function()
							aw.Push("UNLOAD", "Executing HooksExt unload cleanup")
							ap:RestoreAll()
						end)
					end
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Services or {}
					local ac = aa.Players or ab.Players
					local ad = ab.Workspace or game:FindFirstChildOfClass("Workspace")
					local ae = aa.RunService or ab.RunService
					local af = aa.UserInputService or ab.UserInputService
					local ag = aa.ReplicatedStorage or ab.ReplicatedStorage
					local ah = aa.VirtualInputManager or ab.VirtualInputManager
					local ai = ab.GuiService
					local aj = aa.HttpService or ab.HttpService
					local ak = ab.Stats
					local al = aa.LocalPlayer or (ac and ac.LocalPlayer)
					local am = aa.Exec or {}
					local an = aa.Env or {}
					local ap = aa.Hooks or {}
					local aq = aa.State or {}
					local S = aa.S or aa.Runtime or {}
					local ar = aa.Combat or {}
					local as = aa.Library
					local at = aa.Tabs or {}
					local au = aa.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F
							end
							return _pc(fn, ...)
						end
					local av = aa.trackConn
						or function(aw, ax)
							if type(ax) == "table" and aw ~= nil then
								_tin(ax, aw)
							end
							return aw
						end
					local aw = aa.getFlag
						or function(ax, ay)
							if as and as.Options and as.Options[ax] ~= nil then
								local az = as.Options[ax]
								if type(az) == "table" and az.Value ~= nil then
									return az.Value
								end
								return az
							end
							if as and as.Toggles and as.Toggles[ax] ~= nil then
								local az = as.Toggles[ax]
								if type(az) == "table" and az.Value ~= nil then
									return az.Value
								end
								return az
							end
							return ay
						end
					local function ax()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						if type(tick) == "function" then
							return tick()
						end
						return 0
					end
					local function ay()
						if not ad then
							return nil
						end
						local ok, az = _pc(function()
							return ad.CurrentCamera
						end)
						if ok and az then
							return az
						end
						return ad:FindFirstChildOfClass("Camera")
					end
					local function az(aA, aB, aC)
						if not aA or type(aB) ~= "string" then
							return nil
						end
						local fn = aA.FindFirstChild
						if type(fn) ~= "function" then
							return nil
						end
						local ok, aD = _pc(fn, aA, aB, aC == _T)
						if ok then
							return aD
						end
						return nil
					end
					local function aA(aB, aC)
						if not aB or type(aC) ~= "string" then
							return nil
						end
						local fn = aB.FindFirstChildOfClass
						if type(fn) ~= "function" then
							return nil
						end
						local ok, aD = _pc(fn, aB, aC)
						if ok then
							return aD
						end
						return nil
					end
					local function aB()
						if not al then
							return nil
						end
						local ok, ch = _pc(function()
							return al.Character
						end)
						if ok then
							return ch
						end
						return nil
					end
					local aC = aa.CombatExt or {}
					aa.CombatExt = aC
					S.RenderHooks = S.RenderHooks or {}
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Module02Conns = S.Module02Conns or {}
					local aD = {}
					local aE = {
						Unloaded = _F,
						InitializedAt = ax(),
						CurrentAimTarget = nil,
						CurrentAimPart = nil,
						CurrentAimPos = nil,
						CurrentSilentTarget = nil,
						CurrentSilentPart = nil,
						CurrentSilentPos = nil,
						MouseAccumX = 0,
						MouseAccumY = 0,
						VirtualM1Held = _F,
						LastHealthMap = {},
						Conns = S.Module02Conns,
					}
					aC.Config = aD
					aC.State = aE
					do
						local function aF(aG)
							if type(aG) ~= "table" then
								return aG
							end
							local aH = {}
							for k, v in _pr(aG) do
								if type(v) == "table" then
									aH[k] = aF(v)
								else
									aH[k] = v
								end
							end
							return aH
						end
						local function aG(aH, aI)
							if type(aH) ~= "table" or type(aI) ~= "table" then
								return aH
							end
							for k, v in _pr(aI) do
								if type(v) == "table" then
									if type(aH[k]) ~= "table" then
										aH[k] = aF(v)
									else
										aG(aH[k], v)
									end
								elseif aH[k] == nil then
									aH[k] = v
								end
							end
							return aH
						end
						local aH = {
							Aimbot = {
								Enabled = _F,
								Mode = "Camera",
								SmoothingMode = "Spring",
								Speed = 0.25,
								SpringStiffness = 18.0,
								SpringDamper = 1.0,
								SigmaGain = 0.72,
								SigmaJitter = 0.14,
								BezierCurvature = 0.18,
								HumanizedScale = 0.35,
								FOV = 180,
								FOVDynamic = _F,
								ShowFOV = _F,
								FOVColor = _cr(162, 118, 255),
								FOVFill = _F,
								FOVFillColor1 = _cr(140, 96, 255),
								FOVFillColor2 = _cr(64, 185, 255),
								FOVFillAlpha = 0.16,
								FOVAnimated = _T,
								FOVSpinSpeed = 1.4,
								FollowTarget = { Enabled = _T, Speed = 20, Damper = 1.0, SnapDistance = 5 },
								TeamCheck = _T,
								VisibleCheck = _T,
								IgnoreShielded = _T,
								IgnoreDeflecting = _T,
								IgnoreRiotShield = _T,
								RiotShieldCheckBack = _T,
								NotReloading = _F,
								ScopedInOnly = _F,
								ActivationChance = 100,
								Prediction = _T,
								PredictionFactor = 0.135,
								PingCompensation = _T,
								GravityCompensation = _F,
								GravityValue = 196.2,
								ProjectileSpeed = 950,
								HitboxClass = "Standard",
								HitboxGroundMode = "Head",
								HitboxAirMode = "UpperTorso",
								HitboxHeadChance = 80,
								HitboxPointType = "Center",
								SurfaceReductionPercentage = 50,
								SurfacePreserveDepth = _F,
								StickyLock = _F,
								PrioritizeHackers = _T,
								AutoFireOnLock = _F,
							},
							TargetLock = {
								Enabled = _F,
								Mode = "ToggleLock",
								SwitchDelay = 0.12,
								ReactionTime = 0.04,
								StickyBias = 0.22,
								ShowIndicator = _T,
								IndicatorColor = _cr(255, 198, 92),
								BreakOnDeath = _T,
								BreakOutOfFOV = _F,
							},
							SilentAim = {
								Enabled = _F,
								ActivationChance = 100,
								FOV = 220,
								ShowFOV = _F,
								FOVColor = _cr(245, 92, 130),
								TeamCheck = _T,
								VisibleCheck = _T,
								Wallbang = _F,
								IgnoreShielded = _T,
								IgnoreDeflecting = _T,
								IgnoreRiotShield = _T,
								Hitbox = "Head",
								HeadChance = 80,
								HitboxClass = "Standard",
								HitboxPointType = "Center",
								SurfaceReductionPercentage = 45,
								SurfacePreserveDepth = _F,
								Manipulate = "Off",
								ManipulateMaxOffset = 3.5,
								PrioritizeHackers = _T,
								AntiDeflectHold = _T,
							},
							Triggerbot = {
								Enabled = _F,
								ShotDelay = 20,
								Cooldown = 75,
								ReactionTime = 15,
								ReleaseTime = 18,
								TeamCheck = _T,
								VisibleCheck = _T,
								HeadOnly = _F,
								IgnoreShielded = _T,
								IgnoreDeflecting = _T,
								NotReloading = _T,
								ScopedInOnly = _F,
								ViewportFallback = _F,
								FallbackRadiusPx = 14,
								AutoHoldFire = _F,
							},
							Flickbot = {
								Enabled = _F,
								AutoShoot = _T,
								ShotDelay = 12,
								Cooldown = 250,
								FlickDuration = 110,
								Curvature = 12,
								Humanness = 30,
								FOV = 300,
								MinFlickDistPx = 6,
								TeamCheck = _T,
								VisibleCheck = _T,
								HeadOnly = _F,
								IgnoreShielded = _T,
								IgnoreDeflecting = _T,
								ReturnToOrigin = _T,
								ReturnDuration = 95,
							},
							Ragebot = {
								Enabled = _F,
								AutoFire = _T,
								Stability = 0.15,
								ShootFrames = 1,
								PrioritizeHackers = _T,
								UtilizeHealthLead = _T,
								AntiKatana = _T,
								AntiRiotShield = _T,
								MaxTargetRange = 1800,
								TeamCheck = _T,
								VisibleCheck = _T,
								Wallbang = _F,
								HitboxClass = "Standard",
								HitboxPointType = "Center",
								WeaponPriority = { "Primary", "Secondary", "Melee" },
								WeaponEnabled = { Primary = _T, Secondary = _T, Melee = _F },
								OnEmpty = "SwapOrReload",
								PeekShootEnabled = _F,
								PeekOffset = 4.5,
								PeekDuration = 0.14,
								Evasion = {
									Mode = "Off",
									AnchorFromCharacter = _T,
									BaseRadius = 100,
									RadiusRandomFactor = 0.5,
									DepthForwardMin = 0,
									DepthForwardMax = 4.0,
									DepthForwardFrequency = 5.0,
									DepthUpMin = 0,
									DepthUpMax = 5.5,
									DepthUpFrequency = 5.0,
									RepositionInterval = 0.3,
									FallbackBaseRadius = 42,
									FallbackRadiusRandom = 0.35,
									TranslocateOffset = 14,
								},
							},
							Counters = {
								AutoDeflect = _F,
								DeflectWeapon = "Auto",
								DeflectThreatRadius = 38,
								DeflectReactionWindow = 0.22,
								DeflectCooldown = 0.45,
								DeflectLookDotThreshold = -0.35,
								AutoCounterShoot = _F,
								CounterShootWindow = 0.35,
								QuickMeleeEnabled = _F,
								QuickMeleeRange = 11.5,
								QuickMeleeCooldown = 0.65,
								QuickMeleeAutoReturn = _T,
								QuickUtilityEnabled = _F,
								QuickUtilitySlot = "Utility",
								QuickUtilityCooldown = 1.0,
							},
						}
						aG(aD, aH)
						local function aI(aJ)
							if type(aJ) ~= "table" then
								return
							end
							if type(aJ.Aimbot) == "table" then
								if type(aJ.Aimbot.Hitbox) == "string" then
									aD.Aimbot.HitboxGroundMode = aJ.Aimbot.Hitbox
								end
								if type(aJ.Aimbot.Hitboxes) == "table" then
									if type(aJ.Aimbot.Hitboxes.Class) == "string" then
										aD.Aimbot.HitboxClass = aJ.Aimbot.Hitboxes.Class
									end
									if type(aJ.Aimbot.Hitboxes.Mode) == "string" then
										aD.Aimbot.HitboxGroundMode = aJ.Aimbot.Hitboxes.Mode
									end
									if type(aJ.Aimbot.Hitboxes.AirMode) == "string" then
										aD.Aimbot.HitboxAirMode = aJ.Aimbot.Hitboxes.AirMode
									end
								end
								if type(aJ.Aimbot.HitboxPoint) == "table" then
									if type(aJ.Aimbot.HitboxPoint.Type) == "string" then
										aD.Aimbot.HitboxPointType = aJ.Aimbot.HitboxPoint.Type
									end
									if type(aJ.Aimbot.HitboxPoint.Surface) == "table" then
										local aK = aJ.Aimbot.HitboxPoint.Surface
										if type(aK.SizeReductionPercentage) == "number" then
											aD.Aimbot.SurfaceReductionPercentage = aK.SizeReductionPercentage
										end
										if type(aK.PreserveDepth) == "boolean" then
											aD.Aimbot.SurfacePreserveDepth = aK.PreserveDepth
										end
									end
								end
							end
						end
						local function aJ()
							if type(aq.Aimbot) == "table" then
								local sa = aq.Aimbot
								local ca = aD.Aimbot
								ca.Enabled = aw("AimbotEnabled", sa.Enabled == _T)
								ca.Mode = aw("AimbotMode", sa.Mode or ca.Mode)
								ca.FOV = _tn(aw("AimbotFOV", sa.FOV)) or ca.FOV
								ca.ShowFOV = aw("AimbotShowFOV", sa.ShowFOV == _T)
								ca.FOVColor = aw("AimbotFOVColor", sa.FOVColor or ca.FOVColor)
								ca.TeamCheck = aw("AimbotTeamCheck", sa.TeamCheck ~= _F)
								ca.VisibleCheck = aw("AimbotVisCheck", sa.VisibleCheck ~= _F)
								ca.IgnoreShielded = aw("AimbotNotShielded", sa.IgnoreShielded ~= _F)
								ca.IgnoreDeflecting = aw("AimbotNotDeflect", sa.IgnoreDeflecting ~= _F)
								ca.NotReloading = aw("AimbotNotReload", sa.NotReloading == _T)
								ca.ScopedInOnly = aw("AimbotScopedOnly", sa.ScopedOnly == _T)
								ca.Speed = _tn(aw("AimSpeed", sa.Speed)) or ca.Speed
								ca.HitboxGroundMode = aw("AimHitbox", sa.Hitbox or ca.HitboxGroundMode)
								ca.HitboxHeadChance = _tn(aw("AimHeadChance", sa.HeadChance)) or ca.HitboxHeadChance
								ca.Prediction = aw("AimPrediction", sa.Prediction ~= _F)
								ca.PredictionFactor = _tn(aw("AimPredFactor", sa.PredictionFactor))
									or ca.PredictionFactor
								ca.PrioritizeHackers = aw("AimPrioHackers", sa.PrioritizeHackers ~= _F)
								ca.SmoothingMode = aw("AimSmoothingMode", ca.SmoothingMode)
								ca.SpringStiffness = _tn(aw("AimSpringStiffness", ca.SpringStiffness))
									or ca.SpringStiffness
								ca.SpringDamper = _tn(aw("AimSpringDamper", ca.SpringDamper)) or ca.SpringDamper
								ca.SigmaJitter = _tn(aw("AimSigmaJitter", ca.SigmaJitter)) or ca.SigmaJitter
								ca.FOVDynamic = aw("AimFOVDynamic", ca.FOVDynamic)
								ca.FOVFill = aw("AimFOVFill", ca.FOVFill)
								ca.FOVAnimated = aw("AimFOVAnimated", ca.FOVAnimated)
								ca.FollowTarget.Enabled = aw("AimFOVFollowTarget", ca.FollowTarget.Enabled)
								ca.HitboxClass = aw("AimHitboxClass", ca.HitboxClass)
								ca.HitboxPointType = aw("AimHitboxPointType", ca.HitboxPointType)
								ca.SurfaceReductionPercentage = _tn(
									aw("AimSurfaceReduction", ca.SurfaceReductionPercentage)
								) or ca.SurfaceReductionPercentage
								ca.IgnoreRiotShield = aw("AimIgnoreRiotShield", ca.IgnoreRiotShield)
								ca.ActivationChance = _tn(aw("AimActivationChance", ca.ActivationChance))
									or ca.ActivationChance
								ca.GravityCompensation = aw("AimGravityComp", ca.GravityCompensation)
							end
							if type(aq.TargetLock) == "table" then
								local aK = aq.TargetLock
								local aL = aD.TargetLock
								aL.Enabled = aw("TargetLock", aK.Enabled == _T)
								aL.Mode =
									aw("TargetLockMode", (aw("TargetLockAuto", aK.AutoLock) and "AutoLock") or aL.Mode)
								aL.ShowIndicator = aw("TargetLockInd", aK.ShowIndicator ~= _F)
								aL.SwitchDelay = _tn(aw("TargetLockSwitchDelay", aL.SwitchDelay)) or aL.SwitchDelay
								aL.ReactionTime = _tn(aw("TargetLockReactionTime", aL.ReactionTime)) or aL.ReactionTime
								aL.StickyBias = _tn(aw("TargetLockStickyBias", aL.StickyBias)) or aL.StickyBias
							end
							if type(aq.SilentAim) == "table" then
								local ss = aq.SilentAim
								local cs = aD.SilentAim
								cs.Enabled = aw("SilentEnabled", ss.Enabled == _T)
								cs.ActivationChance = _tn(aw("SilentChance", ss.ActivationChance))
									or cs.ActivationChance
								cs.FOV = _tn(aw("SilentFOV", ss.FOV)) or cs.FOV
								cs.ShowFOV = aw("SilentShowFOV", ss.ShowFOV == _T)
								cs.FOVColor = aw("SilentFOVColor", ss.FOVColor or cs.FOVColor)
								cs.TeamCheck = aw("SilentTeam", ss.TeamCheck ~= _F)
								cs.VisibleCheck = aw("SilentVis", ss.VisibleCheck ~= _F)
								cs.Wallbang = aw("SilentWallbang", ss.Wallbang == _T)
								cs.Hitbox = aw("SilentHitbox", ss.Hitbox or cs.Hitbox)
								cs.HeadChance = _tn(aw("SilentHeadChance", ss.HeadChance)) or cs.HeadChance
								cs.Manipulate = aw("SilentManip", ss.Manipulate or cs.Manipulate)
								cs.PrioritizeHackers = aw("SilentPrioHackers", ss.PrioritizeHackers ~= _F)
								cs.IgnoreDeflecting = aw("SilentIgnoreDeflect", cs.IgnoreDeflecting)
								cs.HitboxPointType = aw("SilentHitboxPointType", cs.HitboxPointType)
								cs.SurfaceReductionPercentage = _tn(
									aw("SilentSurfaceReduction", cs.SurfaceReductionPercentage)
								) or cs.SurfaceReductionPercentage
								cs.ManipulateMaxOffset = _tn(aw("SilentManipOffset", cs.ManipulateMaxOffset))
									or cs.ManipulateMaxOffset
							end
							if type(aq.Triggerbot) == "table" then
								local st = aq.Triggerbot
								local ct = aD.Triggerbot
								ct.Enabled = aw("TriggerEnabled", st.Enabled == _T)
								ct.ShotDelay = _tn(aw("TriggerDelay", st.ShotDelay)) or ct.ShotDelay
								ct.Cooldown = _tn(aw("TriggerCooldown", st.Cooldown)) or ct.Cooldown
								ct.TeamCheck = aw("TriggerTeam", st.TeamCheck ~= _F)
								ct.HeadOnly = aw("TriggerHeadOnly", st.HeadOnly == _T)
								ct.VisibleCheck = aw("TriggerVisCheck", ct.VisibleCheck)
								ct.ReactionTime = _tn(aw("TriggerReactionTime", ct.ReactionTime)) or ct.ReactionTime
								ct.ReleaseTime = _tn(aw("TriggerReleaseTime", ct.ReleaseTime)) or ct.ReleaseTime
								ct.ViewportFallback = aw("TriggerViewportFallback", ct.ViewportFallback)
								ct.FallbackRadiusPx = _tn(aw("TriggerFallbackRadius", ct.FallbackRadiusPx))
									or ct.FallbackRadiusPx
								ct.IgnoreShielded = aw("TriggerIgnoreShield", ct.IgnoreShielded)
								ct.IgnoreDeflecting = aw("TriggerIgnoreDeflect", ct.IgnoreDeflecting)
							end
							if type(aq.Flickbot) == "table" then
								local sf = aq.Flickbot
								local cf = aD.Flickbot
								cf.Enabled = aw("FlickEnabled", sf.Enabled == _T)
								cf.AutoShoot = aw("FlickShoot", sf.AutoShoot ~= _F)
								cf.Cooldown = _tn(aw("FlickCooldown", sf.Cooldown)) or cf.Cooldown
								cf.FlickDuration = _tn(aw("FlickDuration", sf.FlickDuration)) or cf.FlickDuration
								cf.Curvature = _tn(aw("FlickCurvature", sf.Curvature)) or cf.Curvature
								cf.Humanness = _tn(aw("FlickHumanness", sf.Humanness)) or cf.Humanness
								cf.FOV = _tn(aw("FlickFOV", sf.FOV)) or cf.FOV
								cf.ReturnToOrigin = aw("FlickReturnOrigin", cf.ReturnToOrigin)
								cf.ReturnDuration = _tn(aw("FlickReturnDuration", cf.ReturnDuration))
									or cf.ReturnDuration
								cf.HeadOnly = aw("FlickHeadOnly", cf.HeadOnly)
								cf.VisibleCheck = aw("FlickVisCheck", cf.VisibleCheck)
							end
							if type(aq.Ragebot) == "table" then
								local sr = aq.Ragebot
								local cr = aD.Ragebot
								cr.Enabled = aw("RageEnabled", sr.Enabled == _T)
								cr.Stability = _tn(aw("RageStability", sr.Stability)) or cr.Stability
								cr.ShootFrames = _tn(aw("RageFrames", sr.ShootFrames)) or cr.ShootFrames
								cr.PrioritizeHackers = aw("RagePrioHackers", sr.PrioritizeHackers ~= _F)
								cr.UtilizeHealthLead = aw("RageHealthLead", sr.UtilizeHealthLead ~= _F)
								cr.AntiKatana = aw("RageAntiKatana", sr.AntiKatana ~= _F)
								cr.OnEmpty = aw("RageOnEmpty", sr.OnEmpty or cr.OnEmpty)
								cr.AutoFire = aw("RageAutoFire", cr.AutoFire)
								cr.AntiRiotShield = aw("RageAntiRiotShield", cr.AntiRiotShield)
								cr.PeekShootEnabled = aw("RagePeekShoot", cr.PeekShootEnabled)
								cr.PeekOffset = _tn(aw("RagePeekOffset", cr.PeekOffset)) or cr.PeekOffset
								local ev = cr.Evasion
								ev.Mode = aw("RageEvasion", sr.EvasionMode or ev.Mode)
								ev.AnchorFromCharacter = aw("RageAnchorChar", sr.AnchorFromCharacter ~= _F)
								ev.BaseRadius = _tn(aw("RageRadius", sr.BaseRadius)) or ev.BaseRadius
								ev.RadiusRandomFactor = _tn(aw("RageRandFactor", sr.RadiusRandomFactor))
									or ev.RadiusRandomFactor
								ev.DepthUpMax = _tn(aw("RageDepthUp", sr.DepthUp)) or ev.DepthUpMax
								ev.RepositionInterval = _tn(aw("RageInterval", sr.RepositionInterval))
									or ev.RepositionInterval
								ev.DepthForwardMax = _tn(aw("RageDepthForwardMax", ev.DepthForwardMax))
									or ev.DepthForwardMax
								ev.DepthUpFrequency = _tn(aw("RageDepthUpFreq", ev.DepthUpFrequency))
									or ev.DepthUpFrequency
							end
							local cc = aD.Counters
							cc.AutoDeflect = aw("AutoDeflectEn", cc.AutoDeflect)
							cc.DeflectWeapon = aw("AutoDeflectWeapon", cc.DeflectWeapon)
							cc.DeflectThreatRadius = _tn(aw("AutoDeflectRadius", cc.DeflectThreatRadius))
								or cc.DeflectThreatRadius
							cc.AutoCounterShoot = aw("AutoCounterShoot", cc.AutoCounterShoot)
							cc.QuickMeleeEnabled = aw("QuickMeleeEn", cc.QuickMeleeEnabled)
							cc.QuickMeleeRange = _tn(aw("QuickMeleeRange", cc.QuickMeleeRange)) or cc.QuickMeleeRange
							cc.QuickUtilityEnabled = aw("QuickUtilityEn", cc.QuickUtilityEnabled)
						end
						aC.MigrateConfig = aI
						aC.SyncConfig = aJ
						aI(aq)
						aJ()
					end
					local aF = {}
					local aG = {}
					aG.__index = aG
					local aH = {}
					local aI = {}
					local aJ = {}
					do
						function aF.clamp(v, lo, hi)
							if v < lo then
								return lo
							end
							if v > hi then
								return hi
							end
							return v
						end
						function aF.lerp(a, b, t)
							return a + (b - a) * t
						end
						function aF.inverseLerp(a, b, v)
							local d = b - a
							if _ma(d) < 1e-6 then
								return 0
							end
							return aF.clamp((v - a) / d, 0, 1)
						end
						function aF.smoothstep(t)
							local x = aF.clamp(t, 0, 1)
							return x * x * (3 - 2 * x)
						end
						function aF.easeOutCubic(t)
							local x = aF.clamp(t, 0, 1)
							local aK = 1 - x
							return 1 - aK * aK * aK
						end
						function aF.safeUnit(aK, aL)
							if _tf(aK) ~= "Vector3" then
								return aL or _vn(0, 0, -1)
							end
							local aM = aK.Magnitude
							if aM < 1e-5 then
								return aL or _vn(0, 0, -1)
							end
							return aK / aM
						end
						function aF.safeUnit2D(aK, aL)
							if _tf(aK) ~= "Vector2" then
								return aL or _v2(0, 0)
							end
							local aM = aK.Magnitude
							if aM < 1e-5 then
								return aL or _v2(0, 0)
							end
							return aK / aM
						end
						function aF.worldToScreen(aK)
							local aL = ay()
							if not aL or _tf(aK) ~= "Vector3" then
								return nil, _F, math.huge
							end
							local ok, aM, aN = _pc(function()
								return aL:WorldToViewportPoint(aK)
							end)
							if not ok or not aM then
								return nil, _F, math.huge
							end
							if aM.Z <= 0 then
								return _v2(aM.X, aM.Y), _F, math.huge
							end
							return _v2(aM.X, aM.Y), aN == _T, aM.Z
						end
						function aF.getViewportCenter()
							local aK = ay()
							if aK then
								local ok, sz = _pc(function()
									return aK.ViewportSize
								end)
								if ok and sz and sz.X > 0 and sz.Y > 0 then
									return _v2(sz.X * 0.5, sz.Y * 0.5), sz
								end
							end
							return _v2(960, 540), _v2(1920, 1080)
						end
						function aF.getCursorScreenPos()
							local aK = aF.getViewportCenter()
							if af then
								local ok, aL = _pc(function()
									return af:GetMouseLocation()
								end)
								if ok and _tf(aL) == "Vector2" then
									if af.MouseBehavior == Enum.MouseBehavior.LockCenter then
										return aK
									end
									return aL
								end
							end
							return aK
						end
						function aF.getAimOriginScreenPos()
							if af then
								local ok, mb = _pc(function()
									return af.MouseBehavior
								end)
								if ok and mb == Enum.MouseBehavior.LockCenter then
									return aF.getViewportCenter()
								end
							end
							return aF.getCursorScreenPos()
						end
						function aG.new(aK, aL, aM)
							local self = _sm({}, aG)
							self.Position = aK or _v2(0, 0)
							self.Target = self.Position
							self.Velocity = _tf(self.Position) == "Vector3" and _vn(0, 0, 0)
								or (_tf(self.Position) == "Vector2" and _v2(0, 0) or 0)
							self.Speed = aL or 20
							self.Damper = aM or 1
							return self
						end
						function aG:SetTarget(aK)
							self.Target = aK
						end
						function aG:Snap(aK)
							self.Position = aK
							self.Target = aK
							if _tf(aK) == "Vector3" then
								self.Velocity = _vn(0, 0, 0)
							elseif _tf(aK) == "Vector2" then
								self.Velocity = _v2(0, 0)
							else
								self.Velocity = 0
							end
						end
						function aG:Step(dt)
							local aK = _mc(_tn(dt) or 0, 0, 0.1)
							if aK <= 0 then
								return self.Position
							end
							local aL = _mx(0.05, self.Speed or 20)
							local aM = aF.clamp(self.Damper or 1, 0.1, 4.0)
							local aN = aL * aM
							local d = aN * aK
							local aO = 1 / (1 + d + 0.48 * d * d + 0.235 * d * d * d)
							local aP = self.Position - self.Target
							local aQ = (self.Velocity + aP * aN) * aK
							self.Velocity = (self.Velocity - aQ * aN) * aO
							self.Position = self.Target + (aP + aQ) * aO
							return self.Position
						end
						function aH.evalQuadratic(p0, p1, p2, t)
							local u = 1 - t
							return p0 * (u * u) + p1 * (2 * u * t) + p2 * (t * t)
						end
						function aH.evalCubic(p0, p1, p2, p3, t)
							local u = 1 - t
							local u2 = u * u
							local t2 = t * t
							return p0 * (u2 * u) + p1 * (3 * u2 * t) + p2 * (3 * u * t2) + p3 * (t2 * t)
						end
						function aH.computeControlPoint2D(p0, p2, aK, aL, aM)
							local aN = p2 - p0
							local aO = aN.Magnitude
							if aO < 1 then
								return (p0 + p2) * 0.5
							end
							local aP = _v2(-aN.Y, aN.X) / aO
							local aQ = ((math.sin((aM or 1) * 12.9898) >= 0) and 1 or -1)
							local aR = (_tn(aK) or 12) * 0.01
							local aS = (_tn(aL) or 30) * 0.0025 * math.cos((aM or 1) * 78.233)
							local aT = aO * (aR + aS) * aQ
							return p0 + aN * 0.5 + aP * aT
						end
						function aH.computeControlPoint3D(p0, p2, aK, aL)
							local aM = p2 - p0
							local aN = aM.Magnitude
							if aN < 0.01 then
								return (p0 + p2) * 0.5
							end
							local aO = aM / aN
							local up = _ma(aO.Y) > 0.92 and _vn(1, 0, 0) or _vn(0, 1, 0)
							local aP = aO:Cross(up)
							if aP.Magnitude < 1e-4 then
								aP = _vn(1, 0, 0)
							else
								aP = aP.Unit
							end
							local aQ = up * (aN * aK * 0.45)
							local aR = aP * (aN * aK * math.sin((aL or 1) * 19.31))
							return p0 + aM * 0.5 + aQ + aR
						end
						local aK = {
							PrevDeltaX = 0,
							PrevDeltaY = 0,
							JitterPhase = 0,
							FeatureMean = { 0, 0, 120, 0, 0, 0, 0, 0.016, 0, 1, 0, 0.5 },
							FeatureStd = { 180, 180, 160, 40, 40, 250, 250, 0.01, 0.7, 0.7, 1.0, 0.35 },
						}
						local function aL(x)
							if x <= 0 then
								return 0
							end
							if x >= 6 then
								return 6
							end
							return x
						end
						function aI.computeDelta(dx, dy, aM, dt, aN, aO, aP)
							local aQ = _mc(_tn(dt) or 0.016, 0.001, 0.05)
							local aR = _mq(dx * dx + dy * dy)
							if aR < 0.15 then
								aK.PrevDeltaX = aK.PrevDeltaX * 0.5
								aK.PrevDeltaY = aK.PrevDeltaY * 0.5
								return 0, 0
							end
							aK.JitterPhase = (aK.JitterPhase + aQ * 18.5) % (math.pi * 2)
							local aS = 1 / _mx(aR, 1e-4)
							local aT = dx * aS
							local aU = dy * aS
							local aV = aM and aM.X or 0
							local aW = aM and aM.Y or 0
							local aX = {
								dx,
								dy,
								aR,
								aK.PrevDeltaX,
								aK.PrevDeltaY,
								aV,
								aW,
								aQ,
								aU,
								aT,
								math.sin(aK.JitterPhase),
								aF.clamp(aP or (1 - aF.clamp(aR / 320, 0, 1)), 0, 1),
							}
							local aY = {}
							for i = 1, 12 do
								aY[i] = (aX[i] - aK.FeatureMean[i]) / aK.FeatureStd[i]
							end
							local aZ = aL(1.15 - aY[3] * 0.22 + aY[12] * 0.35)
							local a2 = aF.clamp(0.45 + aZ * 0.25, 0.15, 0.95)
							local a3 = aF.clamp((aN or 0.72) * (aQ / 0.016667), 0.08, 1.0)
							local a4 =
								aF.clamp(a3 * a2 * (0.85 + 0.30 * aF.easeOutCubic(aF.clamp(aR / 90, 0, 1))), 0.06, 0.98)
							local a5 = dx * a4 + aK.PrevDeltaX * 0.18 + aV * aQ * 0.22
							local a6 = dy * a4 + aK.PrevDeltaY * 0.18 + aW * aQ * 0.22
							local a7 = (_tn(aO) or 0.14) * aF.clamp(aR / 45, 0.05, 1.0)
							if a7 > 0.001 then
								a5 = a5 + -aU * math.sin(aK.JitterPhase * 1.7) * a7 * 1.6
								a6 = a6 + aT * math.cos(aK.JitterPhase * 1.3) * a7 * 1.6
							end
							if _ma(a5) > _ma(dx) then
								a5 = dx
							end
							if _ma(a6) > _ma(dy) then
								a6 = dy
							end
							aK.PrevDeltaX = a5
							aK.PrevDeltaY = a6
							return a5, a6
						end
						function aI.reset()
							aK.PrevDeltaX = 0
							aK.PrevDeltaY = 0
						end
						aJ.FrontBlockDot = -0.3778
						aJ.BackBlockDot = 0.70355
						aJ.DeflectBlockDot = -0.713655845
						function aJ.buildLookVector(aM, aN, aO)
							if _tf(aM) ~= "Vector3" or _tf(aN) ~= "Vector3" then
								return nil
							end
							local aP = aM - aN
							if aO then
								aP = _vn(aP.X, 0, aP.Z)
							end
							if aP.Magnitude < 1e-4 then
								return nil
							end
							return aP.Unit
						end
						function aJ.computeLookDot(aM, aN, aO)
							if _tf(aM) ~= "CFrame" or _tf(aN) ~= "Vector3" then
								return 0
							end
							local aP = aJ.buildLookVector(aM.Position, aN, aO)
							if not aP then
								return 0
							end
							local aQ = aM.LookVector
							if aO then
								aQ = _vn(aQ.X, 0, aQ.Z)
								if aQ.Magnitude < 1e-4 then
									return 0
								end
								aQ = aQ.Unit
							end
							return aQ:Dot(aP)
						end
						function aJ.computeBoundsMargin(aM, aN, aO)
							if _tf(aM) ~= "Vector3" or _tf(aN) ~= "Vector3" or _tf(aO) ~= "Vector3" then
								return math.huge
							end
							local mx = _mn(aM.X - aN.X, aO.X - aM.X)
							local my = _mn(aM.Y - aN.Y, aO.Y - aM.Y)
							local mz = _mn(aM.Z - aN.Z, aO.Z - aM.Z)
							return _mn(mx, _mn(my, mz))
						end
						function aJ.isSafeForBounds(aM, aN, aO, aP)
							local aQ = aJ.computeBoundsMargin(aM, aN, aO)
							return aQ >= (_tn(aP) or 2.0), aQ
						end
					end
					aC.Math = aF
					aC.Spring = aG
					aC.Bezier = aH
					aC.NeuralMouse = aI
					aC.Geometry = aJ
					local aK = {}
					do
						local aL = {}
						local function aM(aN)
							if aL[aN] ~= nil then
								return aL[aN]
							end
							if type(an.GetModule) == "function" then
								local ok, aO = _pc(an.GetModule, an, aN)
								if ok and aO then
									aL[aN] = aO
									return aO
								end
							end
							if an.Modules and an.Modules[aN] then
								aL[aN] = an.Modules[aN]
								return an.Modules[aN]
							end
							return nil
						end
						function aK.getRemote(aN)
							if type(an.GetRemote) == "function" then
								local ok, aO = _pc(an.GetRemote, an, aN)
								if ok and aO then
									return aO
								end
							end
							if an.Remotes and an.Remotes[aN] then
								return an.Remotes[aN]
							end
							return nil
						end
						function aK.getPingSeconds()
							if ak then
								local ok, aN = _pc(function()
									return ak.Network.ServerStatsItem["Data Ping"]:GetValue()
								end)
								if ok and type(aN) == "number" and aN == aN then
									return aF.clamp(aN * 0.001, 0, 0.65)
								end
							end
							if al then
								local ok, p = _pc(function()
									return al:GetNetworkPing()
								end)
								if ok and type(p) == "number" and p == p then
									return aF.clamp(p, 0, 0.65)
								end
							end
							return 0.05
						end
						function aK.isEnemy(aN)
							if not aN or aN == al then
								return _F
							end
							if type(an.IsEnemy) == "function" then
								local ok, aO = _pc(an.IsEnemy, an, aN)
								if ok then
									return aO == _T
								end
							end
							if al and aN.Team ~= nil and al.Team ~= nil then
								return aN.Team ~= al.Team
							end
							return _T
						end
						function aK.getCharacterRoot(aN)
							if not aN then
								return nil
							end
							if type(an.GetCharacterRoot) == "function" then
								local ok, aO = _pc(an.GetCharacterRoot, an, aN)
								if ok and aO then
									return aO
								end
							end
							return az(aN, "HumanoidRootPart") or az(aN, "Torso") or az(aN, "UpperTorso")
						end
						function aK.isPlayerAlive(aN, aO)
							if not aN then
								return _F
							end
							if aO and not aK.isEnemy(aN) then
								return _F
							end
							if not aO and aN == al then
								return _F
							end
							if type(an.IsPlayerAlive) == "function" then
								local ok, aP = _pc(an.IsPlayerAlive, an, aN)
								if ok and not aP then
									return _F
								end
							end
							local aP, aQ = _pc(function()
								return aN.Character
							end)
							if not aP or not aQ or not aQ.Parent then
								return _F
							end
							local aR = aA(aQ, "Humanoid")
							if not aR or aR.Health <= 0 then
								return _F
							end
							local ff = aA(aQ, "ForceField")
							if ff then
								return _F
							end
							return _T, aQ, aR
						end
						function aK.isLocalAlive()
							local aN = aB()
							if not aN or not aN.Parent then
								return _F, nil, nil, nil
							end
							local aO = aA(aN, "Humanoid")
							local aP = aK.getCharacterRoot(aN)
							if not aO or not aP or aO.Health <= 0 then
								return _F, aN, aO, aP
							end
							return _T, aN, aO, aP
						end
						function aK.isAirborne(aN, aO)
							if aO then
								local aP, st = _pc(function()
									return aO:GetState()
								end)
								if
									aP and (
										st == Enum.HumanoidStateType.Freefall
										or st == Enum.HumanoidStateType.Jumping
									)
								then
									return _T
								end
								local aQ, fm = _pc(function()
									return aO.FloorMaterial
								end)
								if aQ and fm == Enum.Material.Air then
									return _T
								end
							end
							if aN then
								local aP = aK.getCharacterRoot(aN)
								if aP then
									local aQ, aR = _pc(function()
										return aP.AssemblyLinearVelocity
									end)
									if aQ and aR and _ma(aR.Y) > 4.5 then
										return _T
									end
								end
							end
							return _F
						end
						function aK.getFighterState(aN)
							if not aN then
								return nil
							end
							local aO = aM("FighterController")
							if type(aO) == "table" then
								if type(aO.GetFighter) == "function" then
									local ok, fs = _pc(aO.GetFighter, aO, aN)
									if ok and type(fs) == "table" then
										return fs
									end
								end
								if aN == al and type(aO.LocalFighter) == "table" then
									return aO.LocalFighter
								end
							end
							if aN == al then
								local cf = aM("ClientFighter")
								if type(cf) == "table" then
									if type(cf.LocalFighter) == "table" then
										return cf.LocalFighter
									end
									if type(cf.Get) == "function" then
										local ok, fs = _pc(cf.Get, cf, aN)
										if ok and type(fs) == "table" then
											return fs
										end
									end
								end
							end
							return nil
						end
						function aK.getEquippedItem(aN)
							local fs = aK.getFighterState(aN)
							if fs then
								if type(fs.GetEquippedItem) == "function" then
									local ok, aO = _pc(fs.GetEquippedItem, fs)
									if ok and aO then
										return aO
									end
								end
								if type(fs.EquippedItem) == "table" then
									return fs.EquippedItem
								end
							end
							local aO, aP = _pc(function()
								return aN and aN.Character
							end)
							if aO and aP then
								local aQ = aA(aP, "Tool")
								if aQ then
									return aQ
								end
							end
							return nil
						end
						function aK.getItemName(aN)
							if _tf(aN) == "Instance" then
								return aN.Name
							elseif type(aN) == "table" then
								return _ts(aN.Name or aN.ItemName or aN.Id or "")
							end
							return ""
						end
						function aK.getEquippedGunName(aN)
							local aO = aM("ItemBehaviors")
							if type(aO) == "table" and type(aO.GetEquippedGunName) == "function" then
								local ok, aP = _pc(aO.GetEquippedGunName, aO, aN or al)
								if ok and type(aP) == "string" and aP ~= "" then
									return aP
								end
							end
							local aP = aK.getEquippedItem(aN or al)
							if type(aP) == "table" and (aP.__type == "Gun" or aP.Type == "Gun" or aP.IsGun) then
								return aK.getItemName(aP)
							end
							if aN == al and type(an.GetEquippedWeaponInfo) == "function" then
								local ok, aQ = _pc(an.GetEquippedWeaponInfo, an)
								if ok and type(aQ) == "table" and type(aQ.Name) == "string" then
									return aQ.Name
								end
							end
							return aK.getItemName(aP)
						end
						function aK.getEquippedMeleeName(aN)
							local fs = aK.getFighterState(aN)
							if fs and type(fs.EquippedItemAsMelee) == "function" then
								local ok, aO = _pc(fs.EquippedItemAsMelee, fs)
								if ok and aO then
									return aK.getItemName(aO), aO
								end
							end
							local aO = aK.getEquippedItem(aN)
							local aP = aK.getItemName(aO)
							if
								aP == "Katana"
								or aP == "Riot Shield"
								or aP == "RiotShield"
								or aP == "Scythe"
								or aP == "Battle Axe"
								or aP == "Chainsaw"
								or aP == "Fists"
								or aP == "Daggers"
								or aP == "Trowel"
							then
								return aP, aO
							end
							return nil, nil
						end
						function aK.getEquippedAmmoState()
							local fs = aK.getFighterState(al)
							local aN = aK.getEquippedItem(al)
							local aO = aB()
							local aP, aQ, aR, aS = nil, nil, _F, _F
							if type(aN) == "table" then
								aP = _tn(aN.Ammo or aN.CurrentAmmo or aN.Clip or aN.Magazine)
								aQ = _tn(aN.MaxAmmo or aN.ClipSize or aN.MaxClip)
								aR = aN.Reloading == _T or aN.IsReloading == _T
								if type(aN.GetAmmo) == "function" then
									local ok, a, m = _pc(aN.GetAmmo, aN)
									if ok and type(a) == "number" then
										aP = a
										if type(m) == "number" then
											aQ = m
										end
									end
								end
							elseif _tf(aN) == "Instance" then
								local aT, a = _pc(aN.GetAttribute, aN, "Ammo")
								if aT and type(a) == "number" then
									aP = a
								end
								local aU, m = _pc(aN.GetAttribute, aN, "MaxAmmo")
								if aU and type(m) == "number" then
									aQ = m
								end
								local aV, r = _pc(aN.GetAttribute, aN, "Reloading")
								if aV then
									aR = r == _T
								end
							end
							if fs then
								if fs.Reloading == _T or fs.IsReloading == _T then
									aR = _T
								end
								if type(fs.GetEquippedAmmoState) == "function" then
									local ok, st = _pc(fs.GetEquippedAmmoState, fs)
									if ok and st == _F then
										aS = _T
									elseif ok and type(st) == "table" then
										aP = _tn(st.Ammo or st.Current) or aP
										aQ = _tn(st.Max or st.ClipSize) or aQ
									end
								end
							end
							if aO then
								local aT, r = _pc(aO.GetAttribute, aO, "Reloading")
								if aT and r == _T then
									aR = _T
								end
							end
							if aP ~= nil and aP <= 0 then
								aS = _T
							end
							return { Ammo = aP, MaxAmmo = aQ, Reloading = aR, Empty = aS, HasAmmo = not aS and not aR }
						end
						function aK.isReloadingLocal()
							if type(an.IsReloadingLocal) == "function" then
								local ok, aN = _pc(an.IsReloadingLocal, an)
								if ok and aN == _T then
									return _T
								end
							end
							local st = aK.getEquippedAmmoState()
							return st.Reloading == _T
						end
						function aK.isScopedLocal()
							if type(an.IsScopedLocal) == "function" then
								local ok, aN = _pc(an.IsScopedLocal, an)
								if ok and aN == _T then
									return _T
								end
							end
							local fs = aK.getFighterState(al)
							if fs and (fs.Aiming == _T or fs.IsAiming == _T or fs.Scoped == _T) then
								return _T
							end
							local aN = aB()
							if aN then
								local aO, a = _pc(aN.GetAttribute, aN, "Aiming")
								if aO and a == _T then
									return _T
								end
								local aP, s = _pc(aN.GetAttribute, aN, "Scoped")
								if aP and s == _T then
									return _T
								end
							end
							local aO = ay()
							if aO then
								local aP, aQ = _pc(function()
									return aO.FieldOfView
								end)
								if aP and type(aQ) == "number" and aQ < 56 then
									return _T
								end
							end
							return _F
						end
						function aK.isShielded(aN, aO)
							if type(an.IsShielded) == "function" then
								local ok, aP = _pc(an.IsShielded, an, aN, aO)
								if ok and aP == _T then
									return _T
								end
							end
							if aO then
								for _, aP in _ip({ "Shielded", "IsShielded", "Invulnerable", "SpawnProtected" }) do
									local ok, v = _pc(aO.GetAttribute, aO, aP)
									if ok and v == _T then
										return _T
									end
								end
							end
							return _F
						end
						function aK.isDeflecting(aN, aO)
							if type(an.IsDeflecting) == "function" then
								local ok, aP = _pc(an.IsDeflecting, an, aN, aO)
								if ok and aP == _T then
									return _T
								end
							end
							local aP, aQ = aK.getEquippedMeleeName(aN)
							if type(aQ) == "table" and type(aQ.IsDeflecting) == "function" then
								local ok, aR = _pc(aQ.IsDeflecting, aQ)
								if ok and aR == _T then
									return _T
								end
							end
							local fs = aK.getFighterState(aN)
							if fs then
								if fs.Deflecting == _T or fs.IsDeflecting == _T then
									return _T
								end
								if type(fs.IsDeflecting) == "function" then
									local ok, aR = _pc(fs.IsDeflecting, fs)
									if ok and aR == _T then
										return _T
									end
								end
							end
							if aO then
								for _, aR in _ip({ "Deflecting", "IsDeflecting", "KatanaDeflecting", "Parrying" }) do
									local ok, v = _pc(aO.GetAttribute, aO, aR)
									if ok and v == _T then
										return _T
									end
								end
								local aR = az(aO, "Katana")
								if aR then
									local aS, d = _pc(aR.GetAttribute, aR, "Deflecting")
									if aS and d == _T then
										return _T
									end
								end
							end
							return _F, aP
						end
						function aK.isAttacking(aN, aO)
							local _, aP = aK.getEquippedMeleeName(aN)
							if type(aP) == "table" and type(aP.IsAttacking) == "function" then
								local ok, aQ = _pc(aP.IsAttacking, aP)
								if ok and aQ == _T then
									return _T
								end
							end
							if aO then
								for _, aQ in _ip({ "Attacking", "IsAttacking", "Swinging" }) do
									local ok, v = _pc(aO.GetAttribute, aO, aQ)
									if ok and v == _T then
										return _T
									end
								end
							end
							return _F
						end
						function aK.isRiotShieldProtected(aN, aO, aP, aQ, aR)
							local aS = aK.getEquippedMeleeName(aN)
							local aT = (aS == "Riot Shield" or aS == "RiotShield")
							if not aT and aO then
								aT = (az(aO, "Riot Shield", _T) ~= nil) or (az(aO, "RiotShield", _T) ~= nil)
							end
							if not aT then
								return _F, 0
							end
							local aU = aK.getCharacterRoot(aO)
							if not aU then
								return _T, 0
							end
							local aV, aW = _pc(function()
								return aU.CFrame
							end)
							if not aV or _tf(aW) ~= "CFrame" then
								return _T, 0
							end
							local aX = aJ.computeLookDot(aW, aP, _T)
							local aY = aX <= aJ.FrontBlockDot
							if aY then
								return _T, aX
							end
							if aR and aX >= aJ.BackBlockDot then
								local aZ = (aS == "Riot Shield" or aS == "RiotShield")
								if not aZ then
									return _T, aX
								end
							end
							if _tf(aQ) == "Vector3" and aQ.Y <= (aW.Position.Y + 1.15) and aX < 0.25 then
								return _T, aX
							end
							return _F, aX
						end
						function aK.shouldHoldFireAgainstGuard(aN, aO, aP, aQ, aR)
							aR = aR or {}
							if aR.IgnoreShielded and aK.isShielded(aN, aO) then
								return _T, "Shielded"
							end
							if aR.IgnoreDeflecting then
								local aS = aK.isDeflecting(aN, aO)
								if aS then
									local aT = aK.getCharacterRoot(aO)
									if aT and _tf(aP) == "Vector3" then
										local aU = aJ.computeLookDot(aT.CFrame, aP, _F)
										if aU <= aJ.DeflectBlockDot or aU <= 0.15 then
											return _T, "Deflecting"
										end
									else
										return _T, "Deflecting"
									end
								end
							end
							if aR.IgnoreRiotShield then
								local aS = aK.isRiotShieldProtected(aN, aO, aP, aQ, aR.RiotShieldCheckBack)
								if aS then
									return _T, "RiotShield"
								end
							end
							return _F, nil
						end
						function aK.isHackerFlagged(aN)
							if not aN then
								return _F
							end
							if type(S.DetectedHackers) == "table" and S.DetectedHackers[aN] then
								return _T
							end
							local aO, h = _pc(aN.GetAttribute, aN, "FlaggedHacker")
							if aO and h == _T then
								return _T
							end
							local aP = aN.Character
							local aQ = aP and aK.getCharacterRoot(aP)
							if aQ then
								local aR, aS = _pc(function()
									return aQ.AssemblyLinearVelocity
								end)
								if aR and aS and _vn(aS.X, 0, aS.Z).Magnitude > 105 then
									return _T
								end
							end
							return _F
						end
						function aK.sendFighterInput(aN, ...)
							local fs = aK.getFighterState(al)
							if fs and type(fs.Input) == "function" then
								local ok = _pc(fs.Input, fs, aN, ...)
								if ok then
									return _T
								end
							end
							return _F
						end
						function aK.fireMouseClick(aN)
							local aO = _mc(_tn(aN) or 0.018, 0.005, 0.25)
							if aK.sendFighterInput("StartShooting") then
								aE.VirtualM1Held = _T
								_tkd(aO, function()
									aE.VirtualM1Held = _F
									if not aE.Unloaded then
										aK.sendFighterInput("FinishShooting")
									end
								end)
								return _T
							end
							if type(am.Mouse1Click) == "function" then
								local ok = _pc(am.Mouse1Click)
								if ok then
									return _T
								end
							end
							if type(am.Mouse1Press) == "function" and type(am.Mouse1Release) == "function" then
								local ok = _pc(am.Mouse1Press)
								if ok then
									aE.VirtualM1Held = _T
									_tkd(aO, function()
										aE.VirtualM1Held = _F
										_pc(am.Mouse1Release)
									end)
									return _T
								end
							end
							if ah and type(ah.SendMouseButtonEvent) == "function" then
								local aP = aF.getCursorScreenPos()
								local ok = _pc(function()
									ah:SendMouseButtonEvent(aP.X, aP.Y, 0, _T, game, 1)
								end)
								if ok then
									aE.VirtualM1Held = _T
									_tkd(aO, function()
										aE.VirtualM1Held = _F
										_pc(function()
											ah:SendMouseButtonEvent(aP.X, aP.Y, 0, _F, game, 1)
										end)
									end)
									return _T
								end
							end
							return _F
						end
						function aK.releaseMouseIfHeld()
							if not aE.VirtualM1Held then
								return
							end
							aE.VirtualM1Held = _F
							aK.sendFighterInput("FinishShooting")
							if type(am.Mouse1Release) == "function" then
								_pc(am.Mouse1Release)
							end
							if ah and type(ah.SendMouseButtonEvent) == "function" then
								local aN = aF.getCursorScreenPos()
								_pc(function()
									ah:SendMouseButtonEvent(aN.X, aN.Y, 0, _F, game, 1)
								end)
							end
						end
					end
					aC.Fighter = aK
					local aL = {}
					do
						local aM = {
							Standard = {
								Head = { "HitboxHead", "Head" },
								Body = { "HitboxBody", "UpperTorso", "HumanoidRootPart", "Torso", "LowerTorso" },
								All = {
									"HitboxHead",
									"Head",
									"HitboxBody",
									"UpperTorso",
									"HumanoidRootPart",
									"LowerTorso",
									"Torso",
									"LeftUpperArm",
									"RightUpperArm",
									"LeftUpperLeg",
									"RightUpperLeg",
								},
							},
							Small = {
								Head = { "HitboxHeadSmall", "HitboxHead", "Head" },
								Body = {
									"HitboxBodySmall",
									"HitboxBody",
									"UpperTorso",
									"HumanoidRootPart",
									"LowerTorso",
									"Torso",
								},
								All = {
									"HitboxHeadSmall",
									"HitboxHead",
									"Head",
									"HitboxBodySmall",
									"HitboxBody",
									"UpperTorso",
									"HumanoidRootPart",
									"LowerTorso",
								},
							},
						}
						local aN = {}
						local function aO(aP, aQ)
							if not aP or type(aQ) ~= "table" then
								return nil
							end
							for _, aR in _ip(aQ) do
								local aS = az(aP, aR)
								if aS and aS:IsA("BasePart") then
									return aS
								end
							end
							return nil
						end
						local function aP(aQ, aR)
							local aS = {}
							if not aQ or type(aR) ~= "table" then
								return aS
							end
							for _, aT in _ip(aR) do
								local aU = az(aQ, aT)
								if aU and aU:IsA("BasePart") then
									_tin(aS, aU)
								end
							end
							return aS
						end
						function aL.getProfile(aQ)
							return aM[aQ] or aM.Standard
						end
						function aL.selectPart(aQ, aR, aS, aT)
							aT = aT or {}
							if not aR then
								return nil
							end
							local aU = aL.getProfile(aT.HitboxClass or "Standard")
							local aV = aK.isAirborne(aR, aS)
							local aW = (aV and aT.AirMode) or aT.GroundMode or aT.Mode or "Head"
							local aX = aF.clamp(_tn(aT.HeadChance) or 80, 0, 100)
							if aW == "Head" then
								return aO(aR, aU.Head) or aO(aR, aU.Body)
							elseif aW == "UpperTorso" or aW == "Body" or aW == "HumanoidRootPart" then
								if aW == "HumanoidRootPart" then
									return az(aR, "HumanoidRootPart") or aO(aR, aU.Body)
								end
								return aO(aR, aU.Body) or aO(aR, aU.Head)
							elseif aW == "Closest" or aW == "ClosestToCrosshair" then
								local aY = aT.ScreenOrigin or aF.getAimOriginScreenPos()
								local aZ = nil
								local a2 = math.huge
								local a3 = aP(aR, aU.All)
								for _, p in _ip(a3) do
									local sp, a4 = aF.worldToScreen(p.Position)
									if sp and (a4 or aW == "Closest") then
										local d = (sp - aY).Magnitude
										if d < a2 then
											a2 = d
											aZ = p
										end
									end
								end
								return aZ or aO(aR, aU.Head) or aO(aR, aU.Body)
							elseif aW == "Weighted Random" or aW == "Random" then
								local aY = ax()
								local aZ = aN[aQ]
								if not aZ then
									aZ = { RollSeed = math.random() * 100, RollAt = aY }
									aN[aQ] = aZ
								elseif (aY - (aZ.RollAt or 0)) >= 0.35 then
									aZ.RollSeed = math.random() * 100
									aZ.RollAt = aY
								end
								if aZ.RollSeed <= aX then
									return aO(aR, aU.Head) or aO(aR, aU.Body)
								end
								return aO(aR, aU.Body) or aO(aR, aU.Head)
							end
							return aO(aR, aU.Head) or aK.getCharacterRoot(aR)
						end
						function aL.computeAimPoint(aQ, aR, aS, aT, aU)
							if not aQ or not aQ:IsA("BasePart") then
								return nil
							end
							local cf = aQ.CFrame
							local aV = cf.Position
							if aS ~= "Surface" or _tf(aR) ~= "Vector3" then
								return aV
							end
							local aW = aF.clamp(_tn(aT) or 50, 0, 95) / 100
							local aX = aQ.Size * (0.5 * (1 - aW))
							local aY = cf:PointToObjectSpace(aR)
							local aZ = aF.clamp(aY.X, -aX.X, aX.X)
							local a2 = aF.clamp(aY.Y, -aX.Y, aX.Y)
							local a3 = aF.clamp(aY.Z, -aX.Z, aX.Z)
							local a4 = _vn(aZ, a2, a3)
							if aU then
								local a5 = aF.safeUnit(aR - aV)
								local a6 = cf:PointToWorldSpace(a4)
								local a7 = a6 - aV
								local a8 = a5 * a7:Dot(a5)
								local a9 = (a6 - a8) + (a5 * 0.05)
								return a9
							end
							local a5 = aF.safeUnit(aR - aV)
							local a6 = _ma(a5.Y) > 0.92 and _vn(1, 0, 0) or _vn(0, 1, 0)
							local a7 = aF.safeUnit(a6:Cross(a5))
							local up = aF.safeUnit(a5:Cross(a7))
							local a8 = _CF.fromMatrix(aV, a7, up, a5)
							local a9 = cf:PointToWorldSpace(a4)
							local a_ = a8:PointToObjectSpace(a9)
							return a8:PointToWorldSpace(_vn(a_.X, a_.Y, _mx(0, a_.Z)))
						end
						function aL.updateKinematics(aQ, aR, aS, aT)
							if not aQ or not aS then
								return _vn(0, 0, 0), _vn(0, 0, 0)
							end
							local aU = aS.Position
							local aV, aW = _pc(function()
								return aS.AssemblyLinearVelocity
							end)
							local aX = (aV and _tf(aW) == "Vector3") and aW or _vn(0, 0, 0)
							local aY = aN[aQ]
							if not aY then
								aY = {
									LastPos = aU,
									LastTime = aT,
									VelEMA = aX,
									AccelEMA = _vn(0, 0, 0),
									RollSeed = math.random() * 100,
									RollAt = aT,
								}
								aN[aQ] = aY
								return aX, _vn(0, 0, 0)
							end
							local dt = aT - (aY.LastTime or aT)
							if dt >= 0.002 and dt <= 0.45 then
								local aZ = (aU - aY.LastPos) / dt
								local a2 = (aX.Magnitude > 0.1) and (aX * 0.65 + aZ * 0.35) or aZ
								local a3 = aY.VelEMA or a2
								local a4 = aF.clamp(dt * 14, 0.15, 0.75)
								aY.VelEMA = a3:Lerp(a2, a4)
								local a5 = (aY.VelEMA - a3) / dt
								aY.AccelEMA = (aY.AccelEMA or _vn(0, 0, 0)):Lerp(a5, a4 * 0.5)
								aY.LastPos = aU
								aY.LastTime = aT
							elseif dt > 0.45 then
								aY.LastPos = aU
								aY.LastTime = aT
								aY.VelEMA = aX
								aY.AccelEMA = _vn(0, 0, 0)
							end
							return aY.VelEMA or aX, aY.AccelEMA or _vn(0, 0, 0)
						end
						function aL.predictAimPoint(aQ, aR, aS, aT, aU, aV)
							if _tf(aT) ~= "Vector3" then
								return aT
							end
							aV = aV or {}
							if not aV.Prediction then
								return aT
							end
							local aW = aV.Now or ax()
							local aX, aY = aL.updateKinematics(aQ, aR, aS, aW)
							local aZ = _tn(aV.PredictionFactor) or 0.135
							if aV.PingCompensation then
								aZ = aZ + aK.getPingSeconds() * 0.55
							end
							if aV.ProjectileSpeed and aV.ProjectileSpeed > 10 and _tf(aU) == "Vector3" then
								local a2 = (aT - aU).Magnitude / aV.ProjectileSpeed
								aZ = aZ + a2 * 0.5
							end
							aZ = aF.clamp(aZ, 0, 0.45)
							local a2 = aX * aZ + aY * (0.5 * aZ * aZ * 0.35)
							if aV.GravityCompensation and _tf(aU) == "Vector3" then
								local a3 = _mx(50, _tn(aV.ProjectileSpeed) or 950)
								local a4 = (aT - aU).Magnitude
								local a5 = a4 / a3
								local a6 = _tn(aV.GravityValue) or 196.2
								a2 = a2 + _vn(0, 0.5 * a6 * a5 * a5, 0)
							end
							return aT + a2
						end
						function aL.clearPlayer(aQ)
							aN[aQ] = nil
						end
						function aL.clearAll()
							table.clear(aN)
						end
						function aL.isPointVisible(aQ, aR, aS, aT, aU)
							if aT then
								return _T, nil
							end
							if not ad or _tf(aQ) ~= "Vector3" or _tf(aR) ~= "Vector3" then
								return _F, nil
							end
							if type(an.IsVisible) == "function" and aS and not aU then
								local ok, aV = _pc(an.IsVisible, an, aQ, nil, aS)
								if ok and aV == _F then
								end
							end
							local aV = aR - aQ
							if aV.Magnitude < 0.05 then
								return _T, nil
							end
							local aW = {}
							local aX = aB()
							if aX then
								_tin(aW, aX)
							end
							local aY = ay()
							if aY then
								_tin(aW, aY)
							end
							if type(aU) == "table" then
								for _, aZ in _ip(aU) do
									_tin(aW, aZ)
								end
							end
							local aZ = _RP.new()
							aZ.FilterType = Enum.RaycastFilterType.Exclude
							aZ.IgnoreWater = _T
							aZ.FilterDescendantsInstances = aW
							local a2 = aQ
							local a3 = aV
							for _ = 1, 4 do
								local a4, a5 = _pc(function()
									return ad:Raycast(a2, a3, aZ)
								end)
								if not a4 then
									return _F, nil
								end
								if not a5 then
									return _T, nil
								end
								local a6 = a5.Instance
								if not a6 then
									return _T, nil
								end
								if aS and a6:IsDescendantOf(aS) then
									return _T, a5
								end
								if not a6.CanCollide or a6.Transparency >= 0.85 then
									_tin(aW, a6)
									aZ.FilterDescendantsInstances = aW
									local a7 = a5.Position + aF.safeUnit(a3) * 0.05
									a3 = aR - a7
									if a3.Magnitude < 0.1 then
										return _T, a5
									end
									a2 = a7
								else
									return _F, a5
								end
							end
							return _F, nil
						end
					end
					aC.Hitbox = aL
					local aM = {}
					local aN = {}
					do
						local aO = {
							LockedPlayer = nil,
							CandidatePlayer = nil,
							CandidateSince = 0,
							LastSwitchAt = 0,
							ReactionReadyAt = 0,
							LockRequested = _F,
						}
						function aM.getLockedPlayer()
							return aO.LockedPlayer
						end
						function aM.clearLock()
							aO.LockedPlayer = nil
							aO.CandidatePlayer = nil
							aO.CandidateSince = 0
							aO.LockRequested = _F
							S.TargetLockPlayer = nil
						end
						function aM.toggleManualLock(aP)
							local aQ = aD.TargetLock
							if aO.LockedPlayer then
								aM.clearLock()
								return nil
							end
							local aR = aP
							if not aR then
								aR = aN.selectBest({
									FOV = 9999,
									TeamCheck = aD.Aimbot.TeamCheck,
									VisibleCheck = _F,
									PrioritizeHackers = aD.Aimbot.PrioritizeHackers,
								})
							end
							if aR then
								local aS = ax()
								aO.LockedPlayer = aR
								aO.LastSwitchAt = aS
								aO.ReactionReadyAt = aS + (_tn(aQ.ReactionTime) or 0)
								aO.LockRequested = _T
								S.TargetLockPlayer = aR
							end
							return aO.LockedPlayer
						end
						function aM.isReactionReady(aP)
							return (aP or ax()) >= (aO.ReactionReadyAt or 0)
						end
						function aM.stepAndValidate(aP, aQ, aR)
							local aS = aD.TargetLock
							local t = aR or ax()
							local aT = aO.LockedPlayer
							if aT then
								local aU = aK.isPlayerAlive(aT, aQ.TeamCheck)
								if not aU and aS.BreakOnDeath then
									aO.LockedPlayer = nil
									S.TargetLockPlayer = nil
									aT = nil
								elseif aS.BreakOutOfFOV and aQ.FOV and aQ.FOV < 9000 then
									local aV = aT.Character
									local aW = aK.getCharacterRoot(aV)
									if aW then
										local sp, aX = aF.worldToScreen(aW.Position)
										local aY = aQ.ScreenOrigin or aF.getAimOriginScreenPos()
										if not aX or not sp or (sp - aY).Magnitude > (aQ.FOV * 1.35) then
											aO.LockedPlayer = nil
											S.TargetLockPlayer = nil
											aT = nil
										end
									end
								end
							end
							if not aS.Enabled then
								if aO.LockedPlayer then
									S.TargetLockPlayer = aO.LockedPlayer
								end
								return aO.LockedPlayer
							end
							local aU = aS.Mode or "ToggleLock"
							if aU == "ManualOnly" then
								S.TargetLockPlayer = aO.LockedPlayer
								return aO.LockedPlayer
							elseif aU == "AutoLock" then
								if not aT and aP then
									aO.LockedPlayer = aP
									aO.LastSwitchAt = t
									aO.ReactionReadyAt = t + (_tn(aS.ReactionTime) or 0)
									aO.CandidatePlayer = nil
								elseif aT and aP and aP ~= aT then
									local aV = _tn(aS.SwitchDelay) or 0.12
									if aO.CandidatePlayer ~= aP then
										aO.CandidatePlayer = aP
										aO.CandidateSince = t
									elseif (t - aO.CandidateSince) >= aV and (t - aO.LastSwitchAt) >= aV then
										aO.LockedPlayer = aP
										aO.LastSwitchAt = t
										aO.ReactionReadyAt = t + (_tn(aS.ReactionTime) or 0)
										aO.CandidatePlayer = nil
									end
								else
									aO.CandidatePlayer = nil
								end
							else
								if not aT and aO.LockRequested and aP then
									aO.LockedPlayer = aP
									aO.LastSwitchAt = t
									aO.ReactionReadyAt = t + (_tn(aS.ReactionTime) or 0)
								end
							end
							S.TargetLockPlayer = aO.LockedPlayer
							return aO.LockedPlayer
						end
						function aN.evaluatePlayer(aP, aQ, aR, aS)
							local aT, aU, aV = aK.isPlayerAlive(aP, aS.TeamCheck ~= _F)
							if not aT or not aU then
								return nil
							end
							local aW = aK.getCharacterRoot(aU)
							if not aW then
								return nil
							end
							local aX = (aW.Position - aQ).Magnitude
							if aS.MaxDistance and aX > aS.MaxDistance then
								return nil
							end
							local aY = aL.selectPart(
								aP,
								aU,
								aV,
								{
									HitboxClass = aS.HitboxClass or "Standard",
									GroundMode = aS.Hitbox or aS.GroundMode or "Head",
									AirMode = aS.AirMode or aS.Hitbox or "UpperTorso",
									HeadChance = aS.HeadChance or 80,
									ScreenOrigin = aR,
								}
							)
							if not aY then
								return nil
							end
							local aZ = aL.computeAimPoint(
								aY,
								aQ,
								aS.HitboxPointType or "Center",
								aS.SurfaceReductionPercentage or 50,
								aS.SurfacePreserveDepth == _T
							)
							local a2 = aL.predictAimPoint(
								aP,
								aU,
								aY,
								aZ,
								aQ,
								{
									Prediction = aS.Prediction == _T,
									PredictionFactor = aS.PredictionFactor or 0.135,
									PingCompensation = aS.PingCompensation ~= _F,
									GravityCompensation = aS.GravityCompensation == _T,
									GravityValue = aS.GravityValue or 196.2,
									ProjectileSpeed = aS.ProjectileSpeed or 950,
									Now = aS.Now,
								}
							)
							local sp, a3 = aF.worldToScreen(a2)
							local a4 = _tn(aS.FOV) or 180
							local a5 = math.huge
							if sp then
								a5 = (sp - aR).Magnitude
							end
							if a4 < 9000 then
								if not a3 or not sp or a5 > a4 then
									return nil
								end
							end
							if aS.VisibleCheck then
								local a6 = aL.isPointVisible(aQ, a2, aU, aS.Wallbang == _T)
								if not a6 then
									return nil
								end
							end
							local a6, a7 = aK.shouldHoldFireAgainstGuard(
								aP,
								aU,
								aQ,
								a2,
								{
									IgnoreShielded = aS.IgnoreShielded ~= _F,
									IgnoreDeflecting = aS.IgnoreDeflecting ~= _F,
									IgnoreRiotShield = aS.IgnoreRiotShield == _T,
									RiotShieldCheckBack = aS.RiotShieldCheckBack == _T,
								}
							)
							if a6 and not aS.AllowGuarded then
								return nil
							end
							local a8 = (a4 < 9000) and a5 or (aX * 0.65)
							if aS.PrioritizeHackers and aK.isHackerFlagged(aP) then
								a8 = a8 * 0.35 - 120
							end
							if aS.UtilizeHealthLead and aV then
								local a9 = aF.clamp(aV.Health / _mx(1, aV.MaxHealth), 0, 1)
								a8 = a8 * (0.65 + 0.35 * a9) - (1 - a9) * 45
							end
							if aS.StickyPlayer == aP then
								local a9 = aF.clamp(_tn(aS.StickyBias) or 0.22, 0, 0.75)
								a8 = a8 * (1 - a9) - 35
							end
							return {
								Player = aP,
								Character = aU,
								Humanoid = aV,
								Part = aY,
								AimPos = a2,
								ScreenPos = sp,
								OnScreen = a3,
								ScreenDist = a5,
								WorldDist = aX,
								Guarded = a6,
								GuardReason = a7,
								Score = a8,
							}
						end
						function aN.selectBest(aP)
							aP = aP or {}
							if not ac then
								return nil, nil
							end
							local aQ = ay()
							local aR = aK.getCharacterRoot(aB())
							local aS = (aQ and aQ.CFrame.Position) or (aR and aR.Position)
							if not aS then
								return nil, nil
							end
							local aT = aP.ScreenOrigin or aF.getAimOriginScreenPos()
							aP.Now = aP.Now or ax()
							local aU = aM.getLockedPlayer()
							if aP.RespectLock and aU then
								local aV = aN.evaluatePlayer(
									aU,
									aS,
									aT,
									{
										TeamCheck = aP.TeamCheck,
										VisibleCheck = aP.VisibleCheck,
										Wallbang = aP.Wallbang,
										IgnoreShielded = aP.IgnoreShielded,
										IgnoreDeflecting = aP.IgnoreDeflecting,
										IgnoreRiotShield = aP.IgnoreRiotShield,
										RiotShieldCheckBack = aP.RiotShieldCheckBack,
										AllowGuarded = aP.AllowGuarded,
										FOV = (aD.TargetLock.BreakOutOfFOV and aP.FOV) or 9999,
										MaxDistance = aP.MaxDistance,
										HitboxClass = aP.HitboxClass,
										Hitbox = aP.Hitbox,
										AirMode = aP.AirMode,
										HeadChance = aP.HeadChance,
										HitboxPointType = aP.HitboxPointType,
										SurfaceReductionPercentage = aP.SurfaceReductionPercentage,
										SurfacePreserveDepth = aP.SurfacePreserveDepth,
										Prediction = aP.Prediction,
										PredictionFactor = aP.PredictionFactor,
										PingCompensation = aP.PingCompensation,
										GravityCompensation = aP.GravityCompensation,
										GravityValue = aP.GravityValue,
										ProjectileSpeed = aP.ProjectileSpeed,
										ScreenOrigin = aT,
										Now = aP.Now,
									}
								)
								if aV then
									return aV.Player, aV
								end
							end
							local aV = nil
							local aW = ac:GetPlayers()
							for _, aX in _ip(aW) do
								if aX ~= al then
									local aY = aN.evaluatePlayer(aX, aS, aT, aP)
									if aY and (not aV or aY.Score < aV.Score) then
										aV = aY
									end
								end
							end
							if aV then
								return aV.Player, aV
							end
							return nil, nil
						end
					end
					aC.TargetLock = aM
					aC.Selector = aN
					aC.SelectBestTarget = function(_, aO)
						return aN.selectBest(aO)
					end
					local aO = {}
					local aP = {}
					do
						local aQ = type(am.Drawing) == "function" or type(Drawing) == "table"
						local function aR(aS, aT)
							if not aQ then
								return nil
							end
							local aU = am.Drawing or (Drawing and Drawing.new)
							if type(aU) ~= "function" then
								return nil
							end
							local ok, aV = _pc(aU, aS)
							if not ok or not aV then
								return nil
							end
							if type(aT) == "table" then
								for k, v in _pr(aT) do
									_pc(function()
										aV[k] = v
									end)
								end
							end
							return aV
						end
						local aS = aG.new(_v2(960, 540), 20, 1)
						local aT = aG.new(0, 18, 1)
						local aU = aG.new(0, 18, 1)
						local aV = _F
						local aW = {
							LastTarget = nil,
							ChanceRollTarget = nil,
							ChancePassed = _T,
							BezierStartCF = nil,
							BezierStartScreen = nil,
							BezierTarget = nil,
							BezierElapsed = 0,
							BezierCtrlScreen = nil,
							FovAnimPhase = 0,
						}
						local aX = nil
						local aY = nil
						local aZ = {}
						local a2 = nil
						local a3 = nil
						local a4 = nil
						local a5 = nil
						local a6 = nil
						local a7 = nil
						local function a8()
							if not aQ then
								return
							end
							if not aX then
								aX = aR(
									"Circle",
									{
										Visible = _F,
										Thickness = 1.6,
										NumSides = 64,
										Filled = _F,
										Radius = 180,
										Color = _cr(162, 118, 255),
										Transparency = 0.85,
									}
								)
								aY = aR(
									"Circle",
									{
										Visible = _F,
										Thickness = 1,
										NumSides = 48,
										Filled = _T,
										Radius = 180,
										Color = _cr(140, 96, 255),
										Transparency = 0.14,
									}
								)
								for i = 1, 4 do
									aZ[i] = aR(
										"Line",
										{ Visible = _F, Thickness = 1.6, Color = _cr(255, 255, 255), Transparency = 0.85 }
									)
								end
								a2 = aR(
									"Circle",
									{
										Visible = _F,
										Thickness = 1.4,
										NumSides = 64,
										Filled = _F,
										Radius = 220,
										Color = _cr(245, 92, 130),
										Transparency = 0.82,
									}
								)
								a3 = aR(
									"Circle",
									{
										Visible = _F,
										Thickness = 1,
										NumSides = 48,
										Filled = _T,
										Radius = 220,
										Color = _cr(245, 92, 130),
										Transparency = 0.08,
									}
								)
								a4 = aR(
									"Circle",
									{
										Visible = _F,
										Thickness = 2,
										NumSides = 24,
										Filled = _F,
										Radius = 12,
										Color = _cr(255, 198, 92),
										Transparency = 0.95,
									}
								)
								a5 = aR(
									"Line",
									{ Visible = _F, Thickness = 1.4, Color = _cr(255, 198, 92), Transparency = 0.78 }
								)
								a6 = aR(
									"Text",
									{ Visible = _F, Size = 14, Center = _T, Outline = _T, Color = _cr(255, 224, 140), Text = "LOCKED" }
								)
								a7 = aR(
									"Line",
									{ Visible = _F, Thickness = 1.5, Color = _cr(110, 235, 255), Transparency = 0.75 }
								)
							end
						end
						function aO.clear()
							local a9 = { aX, aY, a2, a3, a4, a5, a6, a7 }
							for _, ln in _ip(aZ) do
								_tin(a9, ln)
							end
							for _, a_ in _ip(a9) do
								if a_ then
									_pc(function()
										a_.Visible = _F
										if a_.Remove then
											a_:Remove()
										elseif a_.Destroy then
											a_:Destroy()
										end
									end)
								end
							end
							aX = nil
							aY = nil
							table.clear(aZ)
							a2 = nil
							a3 = nil
							a4 = nil
							a5 = nil
							a6 = nil
							a7 = nil
						end
						function aO.hideAll()
							local a9 = { aX, aY, a2, a3, a4, a5, a6, a7 }
							for _, ln in _ip(aZ) do
								_tin(a9, ln)
							end
							for _, a_ in _ip(a9) do
								if a_ then
									_pc(function()
										a_.Visible = _F
									end)
								end
							end
						end
						function aO.updateVisuals(dt, a9, a_)
							if aE.Unloaded then
								aO.hideAll()
								return
							end
							a8()
							if not aX then
								return
							end
							local ca = aD.Aimbot
							local cs = aD.SilentAim
							local ba = aD.TargetLock
							local bb = aF.getAimOriginScreenPos()
							local bc = ay()
							local bd = ca.FOV
							if ca.FOVDynamic and bc then
								local be, bf = _pc(function()
									return bc.FieldOfView
								end)
								if be and type(bf) == "number" and bf > 5 then
									bd = bd * (70 / bf)
								end
							end
							local be = bb
							if ca.FollowTarget and ca.FollowTarget.Enabled and a9 and a9.ScreenPos and a9.OnScreen then
								be = a9.ScreenPos
							end
							aS.Speed = (ca.FollowTarget and ca.FollowTarget.Speed) or 20
							aS.Damper = (ca.FollowTarget and ca.FollowTarget.Damper) or 1.0
							aS:SetTarget(be)
							local bf = (ca.FollowTarget and ca.FollowTarget.SnapDistance) or 5
							if (aS.Position - be).Magnitude <= bf then
								aS:Snap(be)
							else
								aS:Step(dt)
							end
							aW.FovAnimPhase = (aW.FovAnimPhase + dt * (ca.FOVSpinSpeed or 1.4)) % (math.pi * 2)
							local bh = ca.ShowFOV and (ca.Enabled or aw("AimbotShowFOV", _F))
							_pc(function()
								aX.Visible = bh
								if bh then
									aX.Position = aS.Position
									aX.Radius = bd
									if ca.FOVAnimated then
										local t = 0.5 + 0.5 * math.sin(aW.FovAnimPhase)
										local c1 = ca.FOVColor or _cr(162, 118, 255)
										local c2 = ca.FOVFillColor2 or _cr(64, 185, 255)
										aX.Color = c1:Lerp(c2, t * 0.45)
									else
										aX.Color = ca.FOVColor or _cr(162, 118, 255)
									end
								end
								aY.Visible = bh and ca.FOVFill == _T
								if aY.Visible then
									aY.Position = aS.Position
									aY.Radius = _mx(1, bd - 1)
									aY.Color = ca.FOVFillColor1 or ca.FOVColor
									aY.Transparency = aF.clamp(_tn(ca.FOVFillAlpha) or 0.16, 0.02, 0.65)
								end
								for i, bi in _ip(aZ) do
									bi.Visible = bh and ca.FOVAnimated == _T
									if bi.Visible then
										local bj = aW.FovAnimPhase + (i - 1) * (math.pi * 0.5)
										local bk = _v2(math.cos(bj), math.sin(bj))
										bi.From = aS.Position + bk * _mx(4, bd - 6)
										bi.To = aS.Position + bk * (bd + 6)
										bi.Color = aX.Color
									end
								end
							end)
							local bi = cs.ShowFOV and (cs.Enabled or aw("SilentShowFOV", _F))
							_pc(function()
								a2.Visible = bi
								a3.Visible = bi and ca.FOVFill == _T
								if bi then
									a2.Position = bb
									a2.Radius = cs.FOV
									a2.Color = cs.FOVColor or _cr(245, 92, 130)
									if a3.Visible then
										a3.Position = bb
										a3.Radius = _mx(1, cs.FOV - 1)
										a3.Color = a2.Color
									end
								end
							end)
							local bj = aM.getLockedPlayer()
							local bk = ba.ShowIndicator and bj ~= nil
							_pc(function()
								if bk and bj and bj.Character then
									local bl = az(bj.Character, "Head") or aK.getCharacterRoot(bj.Character)
									local sp, bm = bl and aF.worldToScreen(bl.Position)
									if sp and bm then
										local bn = ba.IndicatorColor or _cr(255, 198, 92)
										a4.Visible = _T
										a4.Position = sp
										a4.Color = bn
										a5.Visible = _T
										a5.From = bb
										a5.To = sp
										a5.Color = bn
										a6.Visible = _T
										a6.Position = sp + _v2(0, -24)
										a6.Text = "LOCKED: " .. _ts(bj.DisplayName or bj.Name)
										a6.Color = bn
										return
									end
								end
								a4.Visible = _F
								a5.Visible = _F
								a6.Visible = _F
							end)
							if a7 and not (aD.Flickbot.Enabled and S.FlickPreviewActive) then
								_pc(function()
									a7.Visible = _F
								end)
							end
						end
						function aO.setFlickPreview(a9, a_, ba)
							if not a7 then
								return
							end
							_pc(function()
								a7.Visible = ba == _T
								if ba and a9 and a_ then
									a7.From = a9
									a7.To = a_
								end
							end)
						end
						local function a9(dx, dy)
							local a_ = am.MouseMoveRel or mousemoverel
							if type(a_) ~= "function" then
								return _F
							end
							aE.MouseAccumX = aE.MouseAccumX + dx
							aE.MouseAccumY = aE.MouseAccumY + dy
							local ba = (aE.MouseAccumX >= 0) and _mf(aE.MouseAccumX) or math.ceil(aE.MouseAccumX)
							local bb = (aE.MouseAccumY >= 0) and _mf(aE.MouseAccumY) or math.ceil(aE.MouseAccumY)
							if ba ~= 0 or bb ~= 0 then
								aE.MouseAccumX = aE.MouseAccumX - ba
								aE.MouseAccumY = aE.MouseAccumY - bb
								local ok = _pc(a_, ba, bb)
								return ok
							end
							return _T
						end
						local function a_()
							local ca = aD.Aimbot
							if not ca.Enabled then
								return _F
							end
							if ca.NotReloading and aK.isReloadingLocal() then
								return _F
							end
							if ca.ScopedInOnly and not aK.isScopedLocal() then
								return _F
							end
							return _T
						end
						local function ba(bb, bc)
							local bd = aF.clamp(_tn(bc) or 100, 0, 100)
							if bd >= 100 then
								return _T
							end
							if bd <= 0 then
								return _F
							end
							if aW.ChanceRollTarget ~= bb then
								aW.ChanceRollTarget = bb
								aW.ChancePassed = (math.random() * 100) <= bd
							end
							return aW.ChancePassed
						end
						function aP.step(dt, bb)
							local ca = aD.Aimbot
							local bc = aF.getAimOriginScreenPos()
							local bd, be = aN.selectBest({
								FOV = ca.FOV,
								TeamCheck = ca.TeamCheck,
								VisibleCheck = ca.VisibleCheck,
								IgnoreShielded = ca.IgnoreShielded,
								IgnoreDeflecting = ca.IgnoreDeflecting,
								IgnoreRiotShield = ca.IgnoreRiotShield,
								RiotShieldCheckBack = ca.RiotShieldCheckBack,
								HitboxClass = ca.HitboxClass,
								Hitbox = ca.HitboxGroundMode,
								AirMode = ca.HitboxAirMode,
								HeadChance = ca.HitboxHeadChance,
								HitboxPointType = ca.HitboxPointType,
								SurfaceReductionPercentage = ca.SurfaceReductionPercentage,
								SurfacePreserveDepth = ca.SurfacePreserveDepth,
								Prediction = ca.Prediction,
								PredictionFactor = ca.PredictionFactor,
								PingCompensation = ca.PingCompensation,
								GravityCompensation = ca.GravityCompensation,
								GravityValue = ca.GravityValue,
								ProjectileSpeed = ca.ProjectileSpeed,
								PrioritizeHackers = ca.PrioritizeHackers,
								StickyPlayer = aM.getLockedPlayer() or aW.LastTarget,
								StickyBias = aD.TargetLock.StickyBias,
								RespectLock = aD.TargetLock.Enabled or (aM.getLockedPlayer() ~= nil),
								ScreenOrigin = bc,
								Now = bb,
							})
							aM.stepAndValidate(bd, { TeamCheck = ca.TeamCheck, FOV = ca.FOV, ScreenOrigin = bc }, bb)
							aE.CurrentAimTarget = bd
							aE.CurrentAimPart = be and be.Part or nil
							aE.CurrentAimPos = be and be.AimPos or nil
							S.CurrentTarget = bd
							S.ActiveAimPart = aE.CurrentAimPart
							aO.updateVisuals(dt, be, nil)
							if not a_() or not be or not bd then
								aW.LastTarget = nil
								aW.ChanceRollTarget = nil
								aV = _F
								aI.reset()
								return nil
							end
							if not aM.isReactionReady(bb) then
								return be
							end
							if not ba(bd, ca.ActivationChance) then
								return be
							end
							local bf = ay()
							if not bf then
								return be
							end
							local bh = ca.Mode or "Camera"
							local bi = ca.SmoothingMode or "Spring"
							if bh == "Lock" then
								bi = "Lock"
							elseif bh == "Bezier" then
								bi = "Bezier"
							elseif bh == "Humanized" or bh == "Ai" then
								bi = "Ai"
							end
							if bh == "Mouse" or bi == "SigmaMouse" or bi == "Ai" then
								local sp = be.ScreenPos
								if not sp or not be.OnScreen then
									return be
								end
								local dx = sp.X - bc.X
								local dy = sp.Y - bc.Y
								local bj, bk = 0, 0
								if bi == "Lock" then
									bj, bk = dx, dy
								elseif bi == "Spring" then
									if not aV or aW.LastTarget ~= bd then
										aT:Snap(bc.X)
										aU:Snap(bc.Y)
										aV = _T
									end
									aT.Speed = ca.SpringStiffness or 18
									aT.Damper = ca.SpringDamper or 1
									aU.Speed = ca.SpringStiffness or 18
									aU.Damper = ca.SpringDamper or 1
									aT:SetTarget(sp.X)
									aU:SetTarget(sp.Y)
									local nx = aT:Step(dt)
									local ny = aU:Step(dt)
									bj = nx - bc.X
									bk = ny - bc.Y
								elseif bi == "Bezier" then
									if aW.BezierTarget ~= bd or not aW.BezierStartScreen then
										aW.BezierTarget = bd
										aW.BezierStartScreen = bc
										aW.BezierElapsed = 0
										aW.BezierCtrlScreen = aH.computeControlPoint2D(
											bc,
											sp,
											ca.BezierCurvature * 100,
											ca.HumanizedScale * 100,
											bb
										)
									end
									local bl = _mx(0.05, (1 - aF.clamp(ca.Speed or 0.25, 0.02, 0.98)) * 0.25)
									aW.BezierElapsed = _mn(bl, aW.BezierElapsed + dt)
									local t = aF.easeOutCubic(aW.BezierElapsed / bl)
									local pt = aH.evalQuadratic(aW.BezierStartScreen, aW.BezierCtrlScreen, sp, t)
									bj = pt.X - bc.X
									bk = pt.Y - bc.Y
								else
									local bl = _vn(0, 0, 0)
									if be.Part then
										_pc(function()
											bl = be.Part.AssemblyLinearVelocity
										end)
									end
									local bm = aF.worldToScreen(be.AimPos + bl * 0.05)
									local bn = bm and ((bm - sp) / 0.05) or _v2(0, 0)
									local bo = aF.clamp(_tn(ca.SigmaGain) or (_tn(ca.Speed) or 0.35) * 2.2, 0.08, 1.0)
									bj, bk = aI.computeDelta(dx, dy, bn, dt, bo, ca.SigmaJitter or 0.14)
								end
								a9(bj, bk)
								aW.LastTarget = bd
								return be
							end
							local bj = bf.CFrame.Position
							local bk = _CF.lookAt(bj, be.AimPos)
							local bl = aF.clamp(_tn(ca.Speed) or 0.25, 0.01, 1.0)
							if bi == "Lock" then
								bf.CFrame = bk
							elseif bi == "Bezier" then
								if aW.BezierTarget ~= bd or not aW.BezierStartCF then
									aW.BezierTarget = bd
									aW.BezierStartCF = bf.CFrame
									aW.BezierElapsed = 0
								end
								local bm = _mx(0.03, (1 - bl) * 0.22)
								aW.BezierElapsed = _mn(bm, aW.BezierElapsed + dt)
								local t = aF.smoothstep(aW.BezierElapsed / bm)
								local bn = bj + aW.BezierStartCF.LookVector * (be.AimPos - bj).Magnitude
								local bo = aH.computeControlPoint3D(bn, be.AimPos, ca.BezierCurvature or 0.18, bb)
								local bp = aH.evalQuadratic(bn, bo, be.AimPos, t)
								bf.CFrame = _CF.lookAt(bj, bp)
							elseif bi == "Spring" then
								local bm = 1 - math.exp(-(ca.SpringStiffness or 18) * _mc(dt, 0, 0.05) * (0.4 + bl))
								bf.CFrame = bf.CFrame:Lerp(bk, aF.clamp(bm, 0.04, 1.0))
							else
								local bm = aF.clamp(bl * (_mc(dt, 0.001, 0.05) * 60), 0.02, 1.0)
								bf.CFrame = bf.CFrame:Lerp(bk, bm)
							end
							aW.LastTarget = bd
							if ca.AutoFireOnLock and be.ScreenPos and be.ScreenDist <= 14 then
								aK.fireMouseClick(0.015)
							end
							return be
						end
					end
					aC.Drawings = aO
					aC.Aimbot = aP
					local aQ = {}
					do
						local aR = { LastRollTarget = nil, LastRollPassed = _T, LastManipTime = 0 }
						local function aS(aT)
							local aU = aF.clamp(_tn(aD.SilentAim.ActivationChance) or 100, 0, 100)
							if aU >= 100 then
								return _T
							end
							if aU <= 0 then
								return _F
							end
							if aR.LastRollTarget ~= aT then
								aR.LastRollTarget = aT
								aR.LastRollPassed = (math.random() * 100) <= aU
							end
							return aR.LastRollPassed
						end
						function aQ.step(aT)
							local cs = aD.SilentAim
							if not cs.Enabled then
								aE.CurrentSilentTarget = nil
								aE.CurrentSilentPart = nil
								aE.CurrentSilentPos = nil
								S.SilentTarget = nil
								S.SilentAimPos = nil
								return nil
							end
							if
								ap
								and not (S.Hooks and S.Hooks.NamecallInstalled)
								and type(ap.InstallNamecallHook) == "function"
							then
								au("M02:InstallSilentNamecall", ap.InstallNamecallHook, ap)
							end
							local aU, aV = aN.selectBest({
								FOV = cs.FOV,
								TeamCheck = cs.TeamCheck,
								VisibleCheck = cs.VisibleCheck,
								Wallbang = cs.Wallbang,
								IgnoreShielded = cs.IgnoreShielded,
								IgnoreDeflecting = cs.IgnoreDeflecting or cs.AntiDeflectHold,
								IgnoreRiotShield = cs.IgnoreRiotShield,
								HitboxClass = cs.HitboxClass,
								Hitbox = cs.Hitbox,
								HeadChance = cs.HeadChance,
								HitboxPointType = cs.HitboxPointType,
								SurfaceReductionPercentage = cs.SurfaceReductionPercentage,
								SurfacePreserveDepth = cs.SurfacePreserveDepth,
								Prediction = aD.Aimbot.Prediction,
								PredictionFactor = aD.Aimbot.PredictionFactor,
								PingCompensation = aD.Aimbot.PingCompensation,
								PrioritizeHackers = cs.PrioritizeHackers,
								Now = aT,
							})
							if aU and aV and aS(aU) then
								aE.CurrentSilentTarget = aU
								aE.CurrentSilentPart = aV.Part
								aE.CurrentSilentPos = aV.AimPos
								S.SilentTarget = aU
								S.SilentAimPos = aV.AimPos
								if cs.Manipulate == "OnBestTarget" then
									local aW = ay()
									if aW then
										local aX = aW.CFrame.Position
										local aY = aL.isPointVisible(aX, aV.AimPos, aV.Character, _F)
										if not aY then
											local aZ = aF.clamp(_tn(cs.ManipulateMaxOffset) or 3.5, 0.5, 8.0)
											local a2 = aW.CFrame.RightVector
											local up = aW.CFrame.UpVector
											local a3 =
												{ a2 * aZ, -a2 * aZ, up * (aZ * 0.8), (a2 + up) * (aZ * 0.7), (-a2 + up) * (aZ * 0.7) }
											for _, a4 in _ip(a3) do
												local a5 = aX + a4
												if aL.isPointVisible(a5, aV.AimPos, aV.Character, _F) then
													S.SilentManipOrigin = a5
													aR.LastManipTime = aT
													break
												end
											end
										else
											S.SilentManipOrigin = nil
										end
									end
								else
									S.SilentManipOrigin = nil
								end
								return aV
							end
							aE.CurrentSilentTarget = nil
							aE.CurrentSilentPart = nil
							aE.CurrentSilentPos = nil
							S.SilentTarget = nil
							S.SilentAimPos = nil
							S.SilentManipOrigin = nil
							return nil
						end
						function aQ.getActiveSample()
							if not aD.SilentAim.Enabled or not aE.CurrentSilentTarget then
								return nil
							end
							return {
								Player = aE.CurrentSilentTarget,
								Part = aE.CurrentSilentPart,
								Position = aE.CurrentSilentPos,
								ManipulatedOrigin = S.SilentManipOrigin,
							}
						end
					end
					aC.SilentAim = aQ
					aC.GetSilentAimSample = aQ.getActiveSample
					local aR = {}
					do
						local aS = {
							Phase = "Idle",
							TargetPlayer = nil,
							FirstSeenAt = 0,
							DelayUntil = 0,
							FireUntil = 0,
							CooldownUntil = 0,
						}
						local function aT(aU)
							local aV = ay()
							if not aV or not ad then
								return nil, nil
							end
							local aW = aV.CFrame
							local aX = aW.Position
							local aY = aW.LookVector * 1200
							local aZ = {}
							local a2 = aB()
							if a2 then
								_tin(aZ, a2)
							end
							_tin(aZ, aV)
							local a3 = _RP.new()
							a3.FilterType = Enum.RaycastFilterType.Exclude
							a3.IgnoreWater = _T
							a3.FilterDescendantsInstances = aZ
							local a4, a5 = _pc(function()
								return ad:Raycast(aX, aY, a3)
							end)
							if a4 and a5 and a5.Instance then
								local a6 = a5.Instance
								if ac then
									for _, a7 in _ip(ac:GetPlayers()) do
										if a7 ~= al then
											local a8, a9 = aK.isPlayerAlive(a7, aU.TeamCheck)
											if a8 and a9 and a6:IsDescendantOf(a9) then
												if
													aU.HeadOnly
													and a6.Name ~= "Head"
													and a6.Name ~= "HitboxHead"
													and a6.Name ~= "HitboxHeadSmall"
												then
													return nil, nil
												end
												local a_ = aK.shouldHoldFireAgainstGuard(
													a7,
													a9,
													aX,
													a5.Position,
													{
														IgnoreShielded = aU.IgnoreShielded,
														IgnoreDeflecting = aU.IgnoreDeflecting,
														IgnoreRiotShield = _T,
													}
												)
												if not a_ then
													return a7, a6
												end
												return nil, nil
											end
										end
									end
								end
							end
							if aU.ViewportFallback and ac then
								local a6 = aF.getAimOriginScreenPos()
								local a7 = _tn(aU.FallbackRadiusPx) or 14
								local a8, a9 = aN.selectBest({
									FOV = a7,
									TeamCheck = aU.TeamCheck,
									VisibleCheck = aU.VisibleCheck,
									IgnoreShielded = aU.IgnoreShielded,
									IgnoreDeflecting = aU.IgnoreDeflecting,
									IgnoreRiotShield = _T,
									Hitbox = aU.HeadOnly and "Head" or "ClosestToCrosshair",
									Prediction = _F,
									ScreenOrigin = a6,
								})
								if a8 and a9 then
									return a8, a9.Part
								end
							end
							return nil, nil
						end
						function aR.reset()
							aS.Phase = "Idle"
							aS.TargetPlayer = nil
							aK.releaseMouseIfHeld()
						end
						function aR.step(_, aU)
							local aV = aD.Triggerbot
							if not aV.Enabled then
								if aS.Phase ~= "Idle" then
									aR.reset()
								end
								return
							end
							if aV.NotReloading and aK.isReloadingLocal() then
								aS.Phase = "Idle"
								return
							end
							if aV.ScopedInOnly and not aK.isScopedLocal() then
								aS.Phase = "Idle"
								return
							end
							if aU < aS.CooldownUntil then
								return
							end
							local aW = aT(aV)
							if not aW then
								if aS.Phase == "Reacting" or aS.Phase == "Delaying" then
									aS.Phase = "Idle"
									aS.TargetPlayer = nil
								elseif aS.Phase == "Firing" and aU >= aS.FireUntil then
									aK.releaseMouseIfHeld()
									aS.Phase = "Cooldown"
									aS.CooldownUntil = aU + (_tn(aV.Cooldown) or 75) * 0.001
								end
								return
							end
							if aS.Phase == "Idle" or aS.TargetPlayer ~= aW then
								aS.TargetPlayer = aW
								aS.FirstSeenAt = aU
								aS.Phase = "Reacting"
								return
							end
							local aX = (_tn(aV.ReactionTime) or 15) * 0.001
							local aY = (_tn(aV.ShotDelay) or 20) * 0.001
							local aZ = _mx(0.008, (_tn(aV.ReleaseTime) or 18) * 0.001)
							local a2 = (_tn(aV.Cooldown) or 75) * 0.001
							if aS.Phase == "Reacting" then
								if (aU - aS.FirstSeenAt) >= aX then
									aS.Phase = "Delaying"
									aS.DelayUntil = aU + aY
								end
							elseif aS.Phase == "Delaying" then
								if aU >= aS.DelayUntil then
									aK.fireMouseClick(aZ)
									aS.Phase = "Firing"
									aS.FireUntil = aU + aZ
								end
							elseif aS.Phase == "Firing" then
								if aU >= aS.FireUntil then
									if not aV.AutoHoldFire then
										aS.Phase = "Cooldown"
										aS.CooldownUntil = aU + a2
									else
										aK.fireMouseClick(aZ)
										aS.FireUntil = aU + aZ
									end
								end
							end
						end
					end
					aC.Triggerbot = aR
					local aS = {}
					do
						local aT = {
							Phase = "Ready",
							TargetPlayer = nil,
							TargetPart = nil,
							OriginCFrame = nil,
							StartLookPos = nil,
							CtrlWorldPos = nil,
							GoalWorldPos = nil,
							StartAt = 0,
							DwellUntil = 0,
							ReturnStartCF = nil,
							ReturnStartAt = 0,
							CooldownUntil = 0,
							Seed = 1,
						}
						function aS.reset()
							aT.Phase = "Ready"
							aT.TargetPlayer = nil
							aT.TargetPart = nil
							S.FlickPreviewActive = _F
							aO.setFlickPreview(nil, nil, _F)
						end
						function aS.step(_, aU)
							local aV = aD.Flickbot
							if not aV.Enabled then
								if aT.Phase ~= "Ready" then
									aS.reset()
								end
								return
							end
							local aW = ay()
							if not aW then
								return
							end
							if aT.Phase == "Cooldown" then
								if aU < aT.CooldownUntil then
									return
								end
								aT.Phase = "Ready"
							end
							if aT.Phase == "Ready" then
								local aX = aF.getAimOriginScreenPos()
								local aY, aZ = aN.selectBest({
									FOV = aV.FOV,
									TeamCheck = aV.TeamCheck,
									VisibleCheck = aV.VisibleCheck,
									IgnoreShielded = aV.IgnoreShielded,
									IgnoreDeflecting = aV.IgnoreDeflecting,
									IgnoreRiotShield = _T,
									Hitbox = aV.HeadOnly and "Head" or "ClosestToCrosshair",
									Prediction = aD.Aimbot.Prediction,
									PredictionFactor = aD.Aimbot.PredictionFactor,
									PingCompensation = aD.Aimbot.PingCompensation,
									ScreenOrigin = aX,
									Now = aU,
								})
								if not aY or not aZ then
									aO.setFlickPreview(nil, nil, _F)
									return
								end
								if aZ.ScreenDist < (_tn(aV.MinFlickDistPx) or 6) then
									return
								end
								local a2 = aW.CFrame.Position
								local a3 = _mx(10, (aZ.AimPos - a2).Magnitude)
								local a4 = a2 + aW.CFrame.LookVector * a3
								aT.Seed = (aT.Seed % 997) + 1
								local a5 = ((_tn(aV.Curvature) or 12) + (_tn(aV.Humanness) or 30) * 0.25) * 0.008
								aT.OriginCFrame = aW.CFrame
								aT.StartLookPos = a4
								aT.GoalWorldPos = aZ.AimPos
								aT.CtrlWorldPos = aH.computeControlPoint3D(a4, aZ.AimPos, a5, aT.Seed + aU)
								aT.TargetPlayer = aY
								aT.TargetPart = aZ.Part
								aT.StartAt = aU
								aT.Phase = "Flicking"
								S.FlickPreviewActive = _T
								return
							end
							local aX = aW.CFrame.Position
							if aT.Phase == "Flicking" then
								local aY = _mx(0.02, (_tn(aV.FlickDuration) or 110) * 0.001)
								local t = aF.clamp((aU - aT.StartAt) / aY, 0, 1)
								local aZ = aF.easeOutCubic(t)
								if aT.TargetPlayer and aT.TargetPart and aT.TargetPart.Parent then
									local a2 = aL.predictAimPoint(
										aT.TargetPlayer,
										aT.TargetPlayer.Character,
										aT.TargetPart,
										aT.TargetPart.Position,
										aX,
										{
											Prediction = aD.Aimbot.Prediction,
											PredictionFactor = aD.Aimbot.PredictionFactor,
											PingCompensation = aD.Aimbot.PingCompensation,
											Now = aU,
										}
									)
									aT.GoalWorldPos = a2
								end
								local a2 = aH.evalQuadratic(aT.StartLookPos, aT.CtrlWorldPos, aT.GoalWorldPos, aZ)
								aW.CFrame = _CF.lookAt(aX, a2)
								local a3 = aF.worldToScreen(a2)
								local a4 = aF.worldToScreen(aT.GoalWorldPos)
								aO.setFlickPreview(a3, a4, a3 ~= nil and a4 ~= nil)
								if t >= 1 then
									aT.Phase = "Dwell"
									aT.DwellUntil = aU + _mx(0, (_tn(aV.ShotDelay) or 12) * 0.001)
								end
								return
							end
							if aT.Phase == "Dwell" then
								aW.CFrame = _CF.lookAt(aX, aT.GoalWorldPos)
								if aU >= aT.DwellUntil then
									if aV.AutoShoot then
										local aY = aT.TargetPlayer and aT.TargetPlayer.Character
										local aZ = aY
											and aK.shouldHoldFireAgainstGuard(
												aT.TargetPlayer,
												aY,
												aX,
												aT.GoalWorldPos,
												{
													IgnoreShielded = aV.IgnoreShielded,
													IgnoreDeflecting = aV.IgnoreDeflecting,
													IgnoreRiotShield = _T,
												}
											)
										if not aZ then
											aK.fireMouseClick(0.018)
										end
									end
									if aV.ReturnToOrigin and aT.OriginCFrame then
										aT.ReturnStartCF = aW.CFrame
										aT.ReturnStartAt = aU
										aT.Phase = "Returning"
									else
										aT.Phase = "Cooldown"
										aT.CooldownUntil = aU + (_tn(aV.Cooldown) or 250) * 0.001
										S.FlickPreviewActive = _F
										aO.setFlickPreview(nil, nil, _F)
									end
								end
								return
							end
							if aT.Phase == "Returning" then
								local aY = _mx(0.025, (_tn(aV.ReturnDuration) or 95) * 0.001)
								local t = aF.clamp((aU - aT.ReturnStartAt) / aY, 0, 1)
								local aZ = aF.smoothstep(t)
								local a2 = _CF.lookAt(aX, aX + aT.OriginCFrame.LookVector * 20)
								aW.CFrame = aT.ReturnStartCF:Lerp(a2, aZ)
								if t >= 1 then
									aT.Phase = "Cooldown"
									aT.CooldownUntil = aU + (_tn(aV.Cooldown) or 250) * 0.001
									S.FlickPreviewActive = _F
									aO.setFlickPreview(nil, nil, _F)
								end
							end
						end
					end
					aC.Flickbot = aS
					local aT = {}
					local aU = {}
					do
						local aV = _sm({}, { __mode = "k" })
						local aW = table.create(64)
						local aX = {
							LastShotAt = 0,
							ShootFrameCounter = 0,
							ReloadTriggeredAt = 0,
							SwapTriggeredAt = 0,
							CurrentSlotIndex = 1,
							PeekActive = _F,
							PrePeekCFrame = nil,
							PeekUntil = 0,
							LastEvasionAt = 0,
							EvasionPhase = 0,
							CurrentRageTarget = nil,
							CounterShootUntil = 0,
							WasEnemyDeflecting = {},
						}
						local function aY(fs)
							if not fs then
								return nil
							end
							local m = aV[fs]
							if not m then
								m = {
									LastShotAt = 0,
									ObservedInterval = 0.14,
									ExpectedDuration = 0.15,
									ShotRequestCount = 0,
									NextLikelyShotRequestAt = 0,
								}
								aV[fs] = m
							end
							return m
						end
						function aT.recordShotCadence(aZ)
							local fs = aK.getFighterState(al)
							local m = aY(fs)
							if not m then
								return
							end
							local t = aZ or ax()
							if m.LastShotAt > 0 then
								local a2 = t - m.LastShotAt
								if a2 > 0.02 and a2 < 2.0 then
									m.ObservedInterval = m.ObservedInterval * 0.65 + a2 * 0.35
									m.ExpectedDuration = _mx(m.ObservedInterval, _tn(aD.Ragebot.Stability) or 0.15)
								end
							end
							m.LastShotAt = t
							m.ShotRequestCount = (m.ShotRequestCount or 0) + 1
							m.NextLikelyShotRequestAt = t + m.ExpectedDuration
						end
						function aT.getExpectedShotDuration()
							local fs = aK.getFighterState(al)
							local m = fs and aV[fs]
							local aZ = _tn(aD.Ragebot.Stability) or 0.15
							if m and m.ExpectedDuration then
								return _mx(aZ, _mn(0.6, m.ExpectedDuration * 0.9))
							end
							return aZ
						end
						local aZ = {
							Primary = Enum and Enum.KeyCode and Enum.KeyCode.One,
							Secondary = Enum and Enum.KeyCode and Enum.KeyCode.Two,
							Melee = Enum and Enum.KeyCode and Enum.KeyCode.Three,
						}
						local function a2(a3)
							if not a3 or not ah or type(ah.SendKeyEvent) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								ah:SendKeyEvent(_T, a3, _F, game)
								_tkd(0.03, function()
									_pc(function()
										ah:SendKeyEvent(_F, a3, _F, game)
									end)
								end)
							end)
							return ok
						end
						local function a3(a4)
							local fs = aK.getFighterState(al)
							if fs then
								if type(fs.EquipSlot) == "function" then
									local ok = _pc(fs.EquipSlot, fs, a4)
									if ok then
										return _T
									end
								elseif type(fs.Equip) == "function" then
									local ok = _pc(fs.Equip, fs, a4)
									if ok then
										return _T
									end
								end
							end
							local kc = aZ[a4]
							if kc then
								return a2(kc)
							end
							return _F
						end
						local function a4(a5)
							if (a5 - aX.ReloadTriggeredAt) < 0.75 then
								return _F
							end
							aX.ReloadTriggeredAt = a5
							if aK.sendFighterInput("Reload") then
								return _T
							end
							local kc = Enum and Enum.KeyCode and Enum.KeyCode.R
							return a2(kc)
						end
						local function a5(a6)
							local a7 = aD.Ragebot
							local a8 = aK.getEquippedAmmoState()
							if a8.HasAmmo then
								return _T
							end
							if a8.Reloading then
								return _F
							end
							local a9 = a7.OnEmpty or "SwapOrReload"
							if a9 == "Reload" then
								a4(a6)
								return _F
							end
							if (a9 == "Swap" or a9 == "SwapOrReload") and (a6 - aX.SwapTriggeredAt) >= 0.45 then
								local a_ = a7.WeaponPriority or { "Primary", "Secondary", "Melee" }
								local ba = a7.WeaponEnabled or { Primary = _T, Secondary = _T, Melee = _F }
								for _ = 1, #a_ do
									aX.CurrentSlotIndex = (aX.CurrentSlotIndex % #a_) + 1
									local bb = a_[aX.CurrentSlotIndex]
									if ba[bb] then
										aX.SwapTriggeredAt = a6
										if a3(bb) then
											return _F
										end
									end
								end
							end
							if a9 == "SwapOrReload" then
								a4(a6)
							end
							return _F
						end
						local function a6(a7, a8)
							if not ad or _tf(a7) ~= "Vector3" then
								return _F
							end
							local a9 = _RP.new()
							a9.FilterType = Enum.RaycastFilterType.Exclude
							a9.IgnoreWater = _T
							a9.FilterDescendantsInstances = a8 and { a8 } or {}
							local a_, ba = _pc(function()
								return ad:Raycast(a7 + _vn(0, 2, 0), _vn(0, -18, 0), a9)
							end)
							if not a_ or not ba then
								return _F
							end
							local bb, bc = _pc(function()
								return ad:Raycast(a7, _vn(0, 4.5, 0), a9)
							end)
							if bb and bc then
								return _F
							end
							return _T
						end
						function aU.computeProjectileBreakerPos(a7, a8, a9, a_, ba)
							table.clear(aW)
							local bb = ba * (_tn(a_.DepthForwardFrequency) or 5.0)
							local bc = ba * (_tn(a_.DepthUpFrequency) or 5.0)
							local bd = aF.lerp(
								_tn(a_.DepthForwardMin) or 0,
								_tn(a_.DepthForwardMax) or 4,
								0.5 + 0.5 * math.sin(bb)
							)
							local be =
								aF.lerp(_tn(a_.DepthUpMin) or 0, _tn(a_.DepthUpMax) or 5.5, 0.5 + 0.5 * math.cos(bc))
							local bf = aF.clamp(_tn(a_.BaseRadius) or 100, 6, 300)
							local bh = _mn(bf * 0.25, 28)
								* (1 + ((math.random() * 2 - 1) * (_tn(a_.RadiusRandomFactor) or 0.5)))
							local bi = a8 and aF.safeUnit(_vn(a8.X - a7.X, 0, a8.Z - a7.Z)) or _vn(0, 0, -1)
							local bj = _vn(-bi.Z, 0, bi.X)
							for i = 1, 12 do
								local bk = ((i - 1) / 12) * (math.pi * 2) + (ba * 1.9)
								local bl = (bj * math.cos(bk) + bi * math.sin(bk)) * bh
								local bm = a7 + bl + bi * bd + _vn(0, be, 0)
								_tin(aW, bm)
							end
							for _, bk in _ip(aW) do
								if a6(bk, a9) then
									if not a8 or aL.isPointVisible(bk + _vn(0, 2.2, 0), a8, nil, _F, { a9 }) then
										return bk
									end
								end
							end
							local bk = aF.clamp(_tn(a_.FallbackBaseRadius) or 42, 4, 150) * 0.22
							for i = 1, 8 do
								local bl = ((i - 1) / 8) * (math.pi * 2) + ba
								local bm = a7 + _vn(math.cos(bl) * bk, be * 0.5, math.sin(bl) * bk)
								if a6(bm, a9) then
									return bm
								end
							end
							return nil
						end
						function aU.step(a7, a8)
							local a9 = aD.Ragebot.Evasion
							if not a9 or a9.Mode == "Off" then
								return
							end
							local a_, ba, _, bb = aK.isLocalAlive()
							if not a_ or not bb then
								return
							end
							local bc = _mx(0.04, _tn(a9.RepositionInterval) or 0.3)
							if (a7 - aX.LastEvasionAt) < bc then
								return
							end
							aX.LastEvasionAt = a7
							local bd = a8 and a8.AimPos or nil
							local be = bb.Position
							if not a9.AnchorFromCharacter and bd then
								be = bd
							end
							local bf = a9.Mode
							local bh = nil
							if bf == "ProjectileBreaker" then
								bh = aU.computeProjectileBreakerPos(be, bd, ba, a9, a7)
							elseif bf == "Translocate" then
								local bi = _tn(a9.TranslocateOffset) or 14
								local bj = (a7 * 4.5) % (math.pi * 2)
								local bk = be + _vn(math.cos(bj) * bi, 2.5, math.sin(bj) * bi)
								if a6(bk, ba) then
									bh = bk
								end
							elseif bf == "Random" then
								local bi = _mn(35, (_tn(a9.BaseRadius) or 100) * 0.25)
								local bj = 1 + ((math.random() * 2 - 1) * (_tn(a9.RadiusRandomFactor) or 0.5))
								local bk = math.random() * math.pi * 2
								local up = _tn(a9.DepthUpMax) or 4
								local bl = be
									+ _vn(
										math.cos(bk) * bi * bj,
										math.random() * _mn(6, _ma(up)),
										math.sin(bk) * bi * bj
									)
								if a6(bl, ba) then
									bh = bl
								end
							end
							if bh then
								local bi = bd and _vn(bd.X, bh.Y, bd.Z) or (bh + bb.CFrame.LookVector)
								_pc(function()
									bb.CFrame = _CF.lookAt(bh, bi)
								end)
							end
						end
						function aT.restorePeekIfActive()
							if not aX.PeekActive then
								return
							end
							aX.PeekActive = _F
							local _, _, _, a7 = aK.isLocalAlive()
							if a7 and aX.PrePeekCFrame then
								_pc(function()
									a7.CFrame = aX.PrePeekCFrame
								end)
							end
							aX.PrePeekCFrame = nil
						end
						function aT.grantCounterWindow(a7)
							aX.CounterShootUntil = _mx(aX.CounterShootUntil, ax() + (_tn(a7) or 0.35))
						end
						function aT.step(a7)
							local a8 = aD.Ragebot
							local a9 = aD.Counters.AutoCounterShoot and (a7 <= aX.CounterShootUntil)
							if not a8.Enabled and not a9 then
								aT.restorePeekIfActive()
								aX.CurrentRageTarget = nil
								return
							end
							if
								a8.Enabled
								and ap
								and not (S.Hooks and S.Hooks.NamecallInstalled)
								and type(ap.InstallNamecallHook) == "function"
							then
								au("M02:InstallRageNamecall", ap.InstallNamecallHook, ap)
							end
							if aD.Counters.AutoCounterShoot and ac then
								for _, a_ in _ip(ac:GetPlayers()) do
									if a_ ~= al then
										local ba, bb = aK.isPlayerAlive(a_, a8.TeamCheck)
										local bc = ba and aK.isDeflecting(a_, bb) or _F
										if aX.WasEnemyDeflecting[a_] and not bc and ba then
											aT.grantCounterWindow(aD.Counters.CounterShootWindow)
										end
										aX.WasEnemyDeflecting[a_] = bc
									end
								end
							end
							if aX.PeekActive and a7 >= aX.PeekUntil then
								aT.restorePeekIfActive()
							end
							local a_ = aF.getAimOriginScreenPos()
							local ba, bb = aN.selectBest({
								FOV = 9999,
								MaxDistance = a8.MaxTargetRange or 1800,
								TeamCheck = a8.TeamCheck,
								VisibleCheck = a8.VisibleCheck and not a8.PeekShootEnabled,
								Wallbang = a8.Wallbang,
								IgnoreShielded = _T,
								IgnoreDeflecting = a8.AntiKatana,
								IgnoreRiotShield = a8.AntiRiotShield,
								RiotShieldCheckBack = _T,
								HitboxClass = a8.HitboxClass,
								Hitbox = "Head",
								HitboxPointType = a8.HitboxPointType,
								Prediction = _T,
								PredictionFactor = aD.Aimbot.PredictionFactor,
								PingCompensation = _T,
								PrioritizeHackers = a8.PrioritizeHackers,
								UtilizeHealthLead = a8.UtilizeHealthLead,
								ScreenOrigin = a_,
								Now = a7,
							})
							aX.CurrentRageTarget = ba
							if a8.Enabled then
								aU.step(a7, bb)
							end
							if not ba or not bb then
								aT.restorePeekIfActive()
								return
							end
							aE.CurrentSilentTarget = ba
							aE.CurrentSilentPart = bb.Part
							aE.CurrentSilentPos = bb.AimPos
							S.SilentTarget = ba
							S.SilentAimPos = bb.AimPos
							local bc = ay()
							local bd, be, _, bf = aK.isLocalAlive()
							if not bd or not bf then
								return
							end
							if a8.Enabled and a8.PeekShootEnabled and not aX.PeekActive then
								local bh = bc and bc.CFrame.Position or (bf.Position + _vn(0, 1.8, 0))
								local bi = aL.isPointVisible(bh, bb.AimPos, bb.Character, a8.Wallbang)
								if not bi then
									local bj = (bc and bc.CFrame.RightVector) or bf.CFrame.RightVector
									local bk = _tn(a8.PeekOffset) or 4.5
									local bl = bf.Position + bj * bk
									local bm = bf.Position - bj * bk
									local bn = nil
									if
										a6(bl, be)
										and aL.isPointVisible(bl + _vn(0, 2, 0), bb.AimPos, bb.Character, a8.Wallbang)
									then
										bn = bl
									elseif
										a6(bm, be)
										and aL.isPointVisible(bm + _vn(0, 2, 0), bb.AimPos, bb.Character, a8.Wallbang)
									then
										bn = bm
									end
									if bn then
										aX.PrePeekCFrame = bf.CFrame
										aX.PeekActive = _T
										aX.PeekUntil = a7 + _mx(0.05, _tn(a8.PeekDuration) or 0.14)
										_pc(function()
											bf.CFrame = _CF.lookAt(bn, _vn(bb.AimPos.X, bn.Y, bb.AimPos.Z))
										end)
									end
								end
							end
							if a8.Enabled and not a5(a7) then
								return
							end
							if bc then
								bc.CFrame = _CF.lookAt(bc.CFrame.Position, bb.AimPos)
							end
							local bh = aK.getRemote("UpdateCameraRotationRemote")
							if bh and type(bh.FireServer) == "function" and bc then
								local bi = _CF.lookAt(bc.CFrame.Position, bb.AimPos)
								local bj, bk = bi:ToEulerAnglesYXZ()
								_pc(bh.FireServer, bh, bj, bk)
							end
							if not a8.AutoFire and not a9 then
								return
							end
							local bi = aT.getExpectedShotDuration()
							if (a7 - aX.LastShotAt) >= bi then
								aX.LastShotAt = a7
								aX.ShootFrameCounter = _mx(1, _mf(_tn(a8.ShootFrames) or 1))
							end
							if aX.ShootFrameCounter > 0 then
								aX.ShootFrameCounter = aX.ShootFrameCounter - 1
								aK.fireMouseClick(0.02)
								aT.recordShotCadence(a7)
							end
						end
						function aT.clearPlayer(a7)
							aX.WasEnemyDeflecting[a7] = nil
						end
					end
					aC.Ragebot = aT
					aC.Evasion = aU
					local aV = {}
					do
						local aW =
							{ LastDeflectAt = 0, LastQuickMeleeAt = 0, LastQuickUtilAt = 0, LastWeaponSlot = nil }
						local function aX(aY, aZ)
							if not ad or not aY then
								return _F
							end
							local a2 = aY.Position
							local a3 = az(ad, "Projectiles") or az(ad, "Debris")
							local a4 = a3 and { a3 } or {}
							if #a4 == 0 then
								for _, ch in _ip(ad:GetChildren()) do
									if ch:IsA("BasePart") or ch:IsA("Model") then
										local a5 = _slw(ch.Name)
										if
											_sfi(a5, "arrow")
											or _sfi(a5, "rpg")
											or _sfi(a5, "rocket")
											or _sfi(a5, "projectile")
											or _sfi(a5, "grenade")
											or _sfi(a5, "knife")
										then
											_tin(a4, ch)
										end
									end
								end
							else
								local a5 = {}
								for _, a6 in _ip(a4) do
									for _, a7 in _ip(a6:GetChildren()) do
										_tin(a5, a7)
									end
								end
								a4 = a5
							end
							for _, a5 in _ip(a4) do
								local a6 = a5:IsA("BasePart") and a5
									or (a5:IsA("Model") and (a5.PrimaryPart or aA(a5, "BasePart")))
								if a6 and a6.Parent then
									local a7 = a2 - a6.Position
									local a8 = a7.Magnitude
									if a8 <= aZ and a8 > 0.2 then
										local a9 = a6.AssemblyLinearVelocity
										if a9.Magnitude > 12 and a9.Unit:Dot(a7.Unit) > 0.65 then
											return _T, a5
										end
									end
								end
							end
							return _F, nil
						end
						local function aY(aZ, a2)
							if not ac or not aZ then
								return _F, nil
							end
							local a3 = aZ.Position
							local a4 = _tn(a2.DeflectThreatRadius) or 38
							local a5 = _tn(a2.DeflectLookDotThreshold) or -0.35
							for _, a6 in _ip(ac:GetPlayers()) do
								if a6 ~= al then
									local a7, a8 = aK.isPlayerAlive(a6, _T)
									if a7 and a8 then
										local a9 = aK.getCharacterRoot(a8)
										if a9 then
											local a_ = (a9.Position - a3).Magnitude
											if a_ <= a4 then
												local ba = aJ.computeLookDot(a9.CFrame, a3, _F)
												local bb = aF.safeUnit(a3 - a9.Position)
												local bc = a9.CFrame.LookVector:Dot(bb)
												if bc >= _ma(a5) then
													local bd = aK.isAttacking(a6, a8)
													local be = aK.getEquippedGunName(a6)
													if
														bd
														or (a_ <= 18 and aK.getEquippedMeleeName(a6) ~= nil)
														or (be ~= "" and a_ <= 28)
													then
														return _T, a6, ba
													end
												end
											end
										end
									end
								end
							end
							return _F, nil
						end
						function aV.triggerDeflect(aZ)
							local a2 = aD.Counters
							local cd = _tn(a2.DeflectCooldown) or 0.45
							if (aZ - aW.LastDeflectAt) < cd then
								return _F
							end
							local a3, a4 = aK.getEquippedMeleeName(al)
							local a5 = a2.DeflectWeapon or "Auto"
							local a6 = (a3 == "Katana" or a3 == "Riot Shield" or a3 == "RiotShield")
							if not a6 and a5 ~= "None" then
								local kc = Enum and Enum.KeyCode and Enum.KeyCode.Three
								if kc and ah and type(ah.SendKeyEvent) == "function" then
									_pc(function()
										ah:SendKeyEvent(_T, kc, _F, game)
										_tkd(0.03, function()
											_pc(function()
												ah:SendKeyEvent(_F, kc, _F, game)
											end)
										end)
									end)
								end
							end
							aW.LastDeflectAt = aZ
							if type(a4) == "table" and type(a4.Deflect) == "function" then
								local ok = _pc(a4.Deflect, a4)
								if ok then
									return _T
								end
							end
							if aK.sendFighterInput("Deflect") then
								return _T
							end
							if ah and type(ah.SendMouseButtonEvent) == "function" then
								local a7 = aF.getCursorScreenPos()
								local a8 = _mc(_tn(a2.DeflectReactionWindow) or 0.22, 0.08, 0.5)
								_pc(function()
									ah:SendMouseButtonEvent(a7.X, a7.Y, 1, _T, game, 1)
									_tkd(a8, function()
										_pc(function()
											ah:SendMouseButtonEvent(a7.X, a7.Y, 1, _F, game, 1)
										end)
									end)
								end)
								return _T
							end
							return _F
						end
						function aV.triggerQuickMelee(aZ)
							local a2 = aD.Counters
							local t = aZ or ax()
							if (t - aW.LastQuickMeleeAt) < (_tn(a2.QuickMeleeCooldown) or 0.65) then
								return _F
							end
							aW.LastQuickMeleeAt = t
							local a3 = aK.getRemote("QuickAttackFunction")
							if a3 then
								if type(a3.InvokeServer) == "function" then
									local ok = _pc(a3.InvokeServer, a3)
									if ok then
										return _T
									end
								elseif type(a3.FireServer) == "function" then
									local ok = _pc(a3.FireServer, a3)
									if ok then
										return _T
									end
								end
							end
							if aK.sendFighterInput("QuickAttack") then
								return _T
							end
							local kc = Enum and Enum.KeyCode and Enum.KeyCode.F
							if kc and ah and type(ah.SendKeyEvent) == "function" then
								_pc(function()
									ah:SendKeyEvent(_T, kc, _F, game)
									_tkd(0.03, function()
										_pc(function()
											ah:SendKeyEvent(_F, kc, _F, game)
										end)
									end)
								end)
								return _T
							end
							return _F
						end
						function aV.triggerQuickUtility(aZ)
							local a2 = aD.Counters
							local t = aZ or ax()
							if (t - aW.LastQuickUtilAt) < (_tn(a2.QuickUtilityCooldown) or 1.0) then
								return _F
							end
							local fs = aK.getFighterState(al)
							if fs and type(fs.GetItemBySlot) == "function" then
								local a3, a4 = _pc(fs.GetItemBySlot, fs, a2.QuickUtilitySlot or "Utility")
								if a3 and type(a4) == "table" then
									if type(a4.IsOnCooldown) == "function" then
										local a5, a6 = _pc(a4.IsOnCooldown, a4)
										if a5 and a6 == _T then
											return _F
										end
									end
									if type(a4.Equip) == "function" then
										_pc(a4.Equip, a4)
									end
									if type(a4.Throw) == "function" then
										aW.LastQuickUtilAt = t
										local a5 = _pc(a4.Throw, a4)
										if a5 then
											return _T
										end
									end
								end
							end
							local a3 = aK.getRemote("UseItemRemote")
							if a3 and type(a3.FireServer) == "function" then
								aW.LastQuickUtilAt = t
								local ok = _pc(a3.FireServer, a3, a2.QuickUtilitySlot or "Utility")
								if ok then
									return _T
								end
							end
							local kc = Enum and Enum.KeyCode and Enum.KeyCode.Four
							if kc and ah and type(ah.SendKeyEvent) == "function" then
								aW.LastQuickUtilAt = t
								_pc(function()
									ah:SendKeyEvent(_T, kc, _F, game)
									_tkd(0.04, function()
										_pc(function()
											ah:SendKeyEvent(_F, kc, _F, game)
										end)
									end)
								end)
								_tkd(0.08, function()
									if not aE.Unloaded then
										aK.fireMouseClick(0.025)
									end
								end)
								return _T
							end
							return _F
						end
						function aV.step(aZ)
							local a2 = aD.Counters
							local a3, _, _, a4 = aK.isLocalAlive()
							if not a3 or not a4 then
								return
							end
							if a2.AutoDeflect then
								local a5 = aX(a4, _tn(a2.DeflectThreatRadius) or 38)
								local a6 = _F
								if not a5 then
									a6 = aY(a4, a2)
								end
								if a5 or a6 then
									aV.triggerDeflect(aZ)
								end
							end
							if a2.QuickMeleeEnabled and ac then
								local a5 = _tn(a2.QuickMeleeRange) or 11.5
								for _, a6 in _ip(ac:GetPlayers()) do
									if a6 ~= al then
										local a7, a8 = aK.isPlayerAlive(a6, _T)
										local a9 = a7 and aK.getCharacterRoot(a8)
										if a9 and (a9.Position - a4.Position).Magnitude <= a5 then
											aV.triggerQuickMelee(aZ)
											break
										end
									end
								end
							end
							if a2.QuickUtilityEnabled then
								aV.triggerQuickUtility(aZ)
							end
						end
					end
					aC.Counters = aV
					aC.TriggerQuickMelee = aV.triggerQuickMelee
					aC.TriggerQuickUtility = aV.triggerQuickUtility
					do
						local function aW(aX)
							if not as or type(as.Options) ~= "table" then
								return _F
							end
							return as.Options[aX] == nil and (not as.Toggles or as.Toggles[aX] == nil)
						end
						local function aX(gb, aY, aZ, a2, a3)
							if not gb or type(gb.AddToggle) ~= "function" or not aW(aY) then
								return nil
							end
							local a4 = a3.Callback
							a3.Callback = function(a5)
								if type(aZ) == "table" and a2 ~= nil then
									aZ[a2] = a5 == _T
								end
								if type(a4) == "function" then
									a4(a5)
								end
							end
							return gb:AddToggle(aY, a3)
						end
						local function aY(gb, aZ, a2, a3, a4)
							if not gb or type(gb.AddSlider) ~= "function" or not aW(aZ) then
								return nil
							end
							local a5 = a4.Callback
							a4.Callback = function(a6)
								if type(a2) == "table" and a3 ~= nil then
									a2[a3] = _tn(a6) or a4.Default
								end
								if type(a5) == "function" then
									a5(a6)
								end
							end
							return gb:AddSlider(aZ, a4)
						end
						local function aZ(gb, a2, a3, a4, a5)
							if not gb or type(gb.AddDropdown) ~= "function" or not aW(a2) then
								return nil
							end
							local a6 = a5.Callback
							a5.Callback = function(a7)
								if type(a3) == "table" and a4 ~= nil then
									a3[a4] = a7
								end
								if type(a6) == "function" then
									a6(a7)
								end
							end
							return gb:AddDropdown(a2, a5)
						end
						local a2 = at.TabAim
						if a2 and type(a2.AddGroupbox) == "function" then
							local a3 = a2:AddGroupbox("Aimbot & Hitbox Engine", "sliders")
							if a3 then
								local ca = aD.Aimbot
								local a4 = aD.TargetLock
								aZ(
									a3,
									"AimSmoothingMode",
									ca,
									"SmoothingMode",
									{
										Text = "Smoothing Curve",
										Values = { "Linear", "Spring", "Bezier", "SigmaMouse", "Ai", "Lock" },
										Default = ca.SmoothingMode,
									}
								)
								aY(
									a3,
									"AimSpringStiffness",
									ca,
									"SpringStiffness",
									{ Text = "Spring Stiffness", Min = 4, Max = 45, Decimals = 1, Default = ca.SpringStiffness }
								)
								aY(
									a3,
									"AimSpringDamper",
									ca,
									"SpringDamper",
									{ Text = "Spring Damper", Min = 0.2, Max = 2.5, Decimals = 2, Default = ca.SpringDamper }
								)
								aY(
									a3,
									"AimSigmaJitter",
									ca,
									"SigmaJitter",
									{ Text = "Human Micro-Jitter", Min = 0, Max = 1, Decimals = 2, Default = ca.SigmaJitter }
								)
								aY(
									a3,
									"AimActivationChance",
									ca,
									"ActivationChance",
									{ Text = "Activation Chance", Min = 0, Max = 100, Default = ca.ActivationChance, Suffix = "%" }
								)
								aZ(
									a3,
									"AimHitboxClass",
									ca,
									"HitboxClass",
									{ Text = "Hitbox Class", Values = { "Standard", "Small" }, Default = ca.HitboxClass }
								)
								aZ(
									a3,
									"AimHitboxPointType",
									ca,
									"HitboxPointType",
									{ Text = "Hitbox Point Mode", Values = { "Center", "Surface" }, Default = ca.HitboxPointType }
								)
								aY(
									a3,
									"AimSurfaceReduction",
									ca,
									"SurfaceReductionPercentage",
									{
										Text = "Surface Inset",
										Min = 0,
										Max = 90,
										Default = ca.SurfaceReductionPercentage,
										Suffix = "%",
									}
								)
								aX(
									a3,
									"AimIgnoreRiotShield",
									ca,
									"IgnoreRiotShield",
									{ Text = "Check Riot Shield Angles", Default = ca.IgnoreRiotShield }
								)
								aX(
									a3,
									"AimGravityComp",
									ca,
									"GravityCompensation",
									{ Text = "Ballistic Gravity Comp", Default = ca.GravityCompensation }
								)
								aX(
									a3,
									"AimFOVDynamic",
									ca,
									"FOVDynamic",
									{ Text = "Dynamic Zoom FOV Scale", Default = ca.FOVDynamic }
								)
								aX(
									a3,
									"AimFOVFollowTarget",
									ca.FollowTarget,
									"Enabled",
									{ Text = "FOV Circle Follow Target", Default = ca.FollowTarget.Enabled }
								)
								aX(a3, "AimFOVFill", ca, "FOVFill", { Text = "FOV Circle Fill", Default = ca.FOVFill })
								aX(
									a3,
									"AimFOVAnimated",
									ca,
									"FOVAnimated",
									{ Text = "Animated FOV Ticks", Default = ca.FOVAnimated }
								)
								aZ(
									a3,
									"TargetLockMode",
									a4,
									"Mode",
									{
										Text = "Target Lock Mode",
										Values = { "ToggleLock", "AutoLock", "ManualOnly" },
										Default = a4.Mode,
									}
								)
								aY(
									a3,
									"TargetLockSwitchDelay",
									a4,
									"SwitchDelay",
									{
										Text = "Lock Switch Delay",
										Min = 0,
										Max = 1.0,
										Decimals = 2,
										Default = a4.SwitchDelay,
										Suffix = "s",
									}
								)
								aY(
									a3,
									"TargetLockReactionTime",
									a4,
									"ReactionTime",
									{
										Text = "Lock Reaction Time",
										Min = 0,
										Max = 0.5,
										Decimals = 2,
										Default = a4.ReactionTime,
										Suffix = "s",
									}
								)
								aY(
									a3,
									"TargetLockStickyBias",
									a4,
									"StickyBias",
									{ Text = "Sticky Target Bias", Min = 0, Max = 0.75, Decimals = 2, Default = a4.StickyBias }
								)
							end
						end
						local a3 = at.TabSilent
						if a3 and type(a3.AddGroupbox) == "function" then
							local a4 = a3:AddGroupbox("Silent Aim Extensions", "shield")
							if a4 then
								local cs = aD.SilentAim
								aX(
									a4,
									"SilentIgnoreDeflect",
									cs,
									"IgnoreDeflecting",
									{ Text = "Hold On Katana Deflect", Default = cs.IgnoreDeflecting }
								)
								aZ(
									a4,
									"SilentHitboxPointType",
									cs,
									"HitboxPointType",
									{ Text = "Silent Point Mode", Values = { "Center", "Surface" }, Default = cs.HitboxPointType }
								)
								aY(
									a4,
									"SilentSurfaceReduction",
									cs,
									"SurfaceReductionPercentage",
									{
										Text = "Silent Surface Inset",
										Min = 0,
										Max = 90,
										Default = cs.SurfaceReductionPercentage,
										Suffix = "%",
									}
								)
								aY(
									a4,
									"SilentManipOffset",
									cs,
									"ManipulateMaxOffset",
									{
										Text = "Manipulate Max Offset",
										Min = 0.5,
										Max = 8.0,
										Decimals = 1,
										Default = cs.ManipulateMaxOffset,
										Suffix = "st",
									}
								)
							end
						end
						local a4 = at.TabTF
						if a4 and type(a4.AddGroupbox) == "function" then
							local a5 = a4:AddGroupbox("Trigger & Flick Precision", "crosshair")
							if a5 then
								local ct = aD.Triggerbot
								local cf = aD.Flickbot
								aX(
									a5,
									"TriggerVisCheck",
									ct,
									"VisibleCheck",
									{ Text = "Trigger Visible Check", Default = ct.VisibleCheck }
								)
								aY(
									a5,
									"TriggerReactionTime",
									ct,
									"ReactionTime",
									{ Text = "Trigger Reaction Time", Min = 0, Max = 250, Default = ct.ReactionTime, Suffix = "ms" }
								)
								aY(
									a5,
									"TriggerReleaseTime",
									ct,
									"ReleaseTime",
									{ Text = "Trigger Click Hold", Min = 8, Max = 120, Default = ct.ReleaseTime, Suffix = "ms" }
								)
								aX(
									a5,
									"TriggerViewportFallback",
									ct,
									"ViewportFallback",
									{ Text = "Viewport Proximity Fallback", Default = ct.ViewportFallback }
								)
								aY(
									a5,
									"TriggerFallbackRadius",
									ct,
									"FallbackRadiusPx",
									{
										Text = "Fallback Pixel Radius",
										Min = 4,
										Max = 45,
										Default = ct.FallbackRadiusPx,
										Suffix = "px",
									}
								)
								aX(
									a5,
									"TriggerIgnoreShield",
									ct,
									"IgnoreShielded",
									{ Text = "Trigger Ignore Shielded", Default = ct.IgnoreShielded }
								)
								aX(
									a5,
									"TriggerIgnoreDeflect",
									ct,
									"IgnoreDeflecting",
									{ Text = "Trigger Ignore Deflect", Default = ct.IgnoreDeflecting }
								)
								aX(
									a5,
									"FlickReturnOrigin",
									cf,
									"ReturnToOrigin",
									{ Text = "Flick Return To Origin", Default = cf.ReturnToOrigin }
								)
								aY(
									a5,
									"FlickReturnDuration",
									cf,
									"ReturnDuration",
									{
										Text = "Flick Return Duration",
										Min = 25,
										Max = 350,
										Default = cf.ReturnDuration,
										Suffix = "ms",
									}
								)
								aX(
									a5,
									"FlickHeadOnly",
									cf,
									"HeadOnly",
									{ Text = "Flick Head Only", Default = cf.HeadOnly }
								)
								aX(
									a5,
									"FlickVisCheck",
									cf,
									"VisibleCheck",
									{ Text = "Flick Visible Check", Default = cf.VisibleCheck }
								)
							end
						end
						local a5 = at.TabRage
						if a5 and type(a5.AddGroupbox) == "function" then
							local a6 = a5:AddGroupbox("Ragebot Weapons & Peek", "flame")
							if a6 then
								local cr = aD.Ragebot
								aX(a6, "RageAutoFire", cr, "AutoFire", { Text = "Auto Fire", Default = cr.AutoFire })
								aX(
									a6,
									"RageAntiRiotShield",
									cr,
									"AntiRiotShield",
									{ Text = "Anti Riot Shield Angles", Default = cr.AntiRiotShield }
								)
								aX(
									a6,
									"RagePeekShoot",
									cr,
									"PeekShootEnabled",
									{ Text = "Peek-Shoot Teleport", Default = cr.PeekShootEnabled }
								)
								aY(
									a6,
									"RagePeekOffset",
									cr,
									"PeekOffset",
									{
										Text = "Peek Lateral Offset",
										Min = 1.5,
										Max = 12,
										Decimals = 1,
										Default = cr.PeekOffset,
										Suffix = "st",
									}
								)
								aY(
									a6,
									"RageDepthForwardMax",
									cr.Evasion,
									"DepthForwardMax",
									{
										Text = "Breaker Depth Forward",
										Min = 0,
										Max = 14,
										Decimals = 1,
										Default = cr.Evasion.DepthForwardMax,
										Suffix = "st",
									}
								)
								aY(
									a6,
									"RageDepthUpFreq",
									cr.Evasion,
									"DepthUpFrequency",
									{
										Text = "Breaker Vertical Frequency",
										Min = 1,
										Max = 15,
										Decimals = 1,
										Default = cr.Evasion.DepthUpFrequency,
									}
								)
							end
							local a7 = a5:AddGroupbox("Deflect & Quick Counters", "shield")
							if a7 then
								local cc = aD.Counters
								local a8 = aX(
									a7,
									"AutoDeflectEn",
									cc,
									"AutoDeflect",
									{ Text = "Katana / Shield Auto-Deflect", Default = cc.AutoDeflect }
								)
								if a8 and as and type(as.BindKeybind) == "function" and Enum and Enum.KeyCode then
									as:BindKeybind(a8, { Default = Enum.KeyCode.Unknown, Mode = "Toggle" })
								end
								aZ(
									a7,
									"AutoDeflectWeapon",
									cc,
									"DeflectWeapon",
									{
										Text = "Deflect Weapon Preference",
										Values = { "Auto", "Katana", "Riot Shield", "None" },
										Default = cc.DeflectWeapon,
									}
								)
								aY(
									a7,
									"AutoDeflectRadius",
									cc,
									"DeflectThreatRadius",
									{
										Text = "Deflect Threat Radius",
										Min = 12,
										Max = 80,
										Default = cc.DeflectThreatRadius,
										Suffix = "st",
									}
								)
								aX(
									a7,
									"AutoCounterShoot",
									cc,
									"AutoCounterShoot",
									{ Text = "Auto Counter-Shoot Post Deflect", Default = cc.AutoCounterShoot }
								)
								aX(
									a7,
									"QuickMeleeEn",
									cc,
									"QuickMeleeEnabled",
									{ Text = "Auto Quick-Melee", Default = cc.QuickMeleeEnabled }
								)
								aY(
									a7,
									"QuickMeleeRange",
									cc,
									"QuickMeleeRange",
									{
										Text = "Quick-Melee Range",
										Min = 4,
										Max = 24,
										Decimals = 1,
										Default = cc.QuickMeleeRange,
										Suffix = "st",
									}
								)
								aX(
									a7,
									"QuickUtilityEn",
									cc,
									"QuickUtilityEnabled",
									{ Text = "Auto Quick-Utility", Default = cc.QuickUtilityEnabled }
								)
								if type(a7.AddButton) == "function" then
									a7:AddButton({
										Text = "Trigger Quick-Melee Now",
										Func = function()
											aV.triggerQuickMelee(ax())
										end,
									})
									a7:AddButton({
										Text = "Throw Quick-Utility Now",
										Func = function()
											aV.triggerQuickUtility(ax())
										end,
									})
								end
							end
						end
					end
					do
						local function aW()
							if not ac or aE.Unloaded then
								return
							end
							for _, aX in _ip(ac:GetPlayers()) do
								if aX ~= al then
									local aY, aZ = _pc(function()
										return aX.Character
									end)
									local a2 = aY and aZ and aA(aZ, "Humanoid")
									if a2 then
										local hp = a2.Health
										local a3 = aE.LastHealthMap[aX]
										if type(a3) == "number" and hp < a3 - 0.1 then
											local a4 = a3 - hp
											if type(ar.OnDamageObserved) == "function" then
												au(
													"M02:OnDamageObserved",
													ar.OnDamageObserved,
													ar,
													aX,
													a4,
													"UpperTorso"
												)
											end
											if a3 > 0 and hp <= 0 and type(ar.OnEliminationObserved) == "function" then
												au("M02:OnEliminationObserved", ar.OnEliminationObserved, ar, aX)
											end
										end
										aE.LastHealthMap[aX] = hp
									else
										aE.LastHealthMap[aX] = nil
									end
								end
							end
						end
						if type(ar.Step) == "function" and not ar._Module02WrappedStep then
							ar._OriginalBootstrapStep = ar.Step
							ar._Module02WrappedStep = _T
							ar.Step = function(_, _)
								aW()
							end
						end
						if type(ar.ClearDrawings) == "function" and not ar._Module02WrappedClear then
							local aX = ar.ClearDrawings
							ar._Module02WrappedClear = _T
							ar.ClearDrawings = function(self)
								_pc(aX, self)
								aO.clear()
							end
						end
						local function aX(dt)
							if aE.Unloaded or S.Unloaded then
								return
							end
							aC.SyncConfig()
							aP.step(dt, ax())
							local aY = ax()
							if not aD.Ragebot.Enabled then
								aQ.step(aY)
							end
							aR.step(dt, aY)
							aS.step(dt, aY)
						end
						local function aY(_)
							if aE.Unloaded or S.Unloaded then
								return
							end
							local aZ = ax()
							aT.step(aZ)
							aV.step(aZ)
						end
						local function aZ()
							if aE.Unloaded then
								return
							end
							aE.Unloaded = _T
							aK.releaseMouseIfHeld()
							aT.restorePeekIfActive()
							aR.reset()
							aS.reset()
							aM.clearLock()
							aO.clear()
							aL.clearAll()
							table.clear(aE.LastHealthMap)
							if ar._Module02WrappedStep and type(ar._OriginalBootstrapStep) == "function" then
								ar.Step = ar._OriginalBootstrapStep
								ar._Module02WrappedStep = nil
							end
							for i = #aE.Conns, 1, -1 do
								local a2 = aE.Conns[i]
								aE.Conns[i] = nil
								if a2 and type(a2.Disconnect) == "function" then
									_pc(a2.Disconnect, a2)
								end
							end
						end
						if ac then
							av(
								ac.PlayerRemoving:Connect(function(a2)
									aE.LastHealthMap[a2] = nil
									aL.clearPlayer(a2)
									aT.clearPlayer(a2)
									if aM.getLockedPlayer() == a2 then
										aM.clearLock()
									end
								end),
								aE.Conns
							)
						end
						if af and Enum and Enum.KeyCode then
							av(
								af.InputBegan:Connect(function(a2, a3)
									if a3 or aE.Unloaded then
										return
									end
									if a2.KeyCode == Enum.KeyCode.Y and aD.TargetLock.Enabled then
										aM.toggleManualLock(aE.CurrentAimTarget)
									end
								end),
								aE.Conns
							)
						end
						_tin(S.RenderHooks, { name = "RIVALS_AimbotTriggerFlick_M02", fn = aX })
						_tin(S.StepHooks, { name = "RIVALS_RageEvasionCounters_M02", fn = aY })
						_tin(S.UnloadHooks, aZ)
						aC.ShouldHoldFireAgainstGuard = aK.shouldHoldFireAgainstGuard
						aC.StepRender = aX
						aC.StepPhysics = aY
						aC.ForceUnload = aZ
					end
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Services or {}
					local ac = aa.Players or ab.Players or game:GetService("Players")
					local ad = aa.ReplicatedStorage or ab.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ae = aa.RunService or ab.RunService or game:GetService("RunService")
					local af = aa.UserInputService or ab.UserInputService or game:GetService("UserInputService")
					local ag = aa.Lighting or ab.Lighting or game:GetService("Lighting")
					local ah = aa.TweenService or ab.TweenService or game:GetService("TweenService")
					local ai = aa.HttpService or ab.HttpService or game:GetService("HttpService")
					local aj = ab.Workspace or game:GetService("Workspace")
					local ak = ab.SoundService or game:GetService("SoundService")
					local al = ab.CollectionService or game:GetService("CollectionService")
					local am = aa.LocalPlayer or ac.LocalPlayer
					local an = aa.Library
					local ap = aa.Tabs or {}
					local S = aa.S or aa.Runtime
					local aq = aa.Runtime or S
					local ar = aa.State
					local as = aa.Exec or {}
					local at = aa.Assets or {}
					local au = aa.Env
					local av = aa.Hooks
					local aw = aa.Combat
					local ax = aa.safeCall
					local ay = aa.trackConn
					local az = aa.trackInstance
					local aA = aa.getFlag
					local aB = {}
					local aC = {}
					local aD = {}
					local aE = {}
					local aF = {}
					local aG = {}
					local aH = {}
					local aI = {}
					local aJ = {}
					local UI = {}
					aa.WeaponModsExt = aB
					aB.Version = "3.0.0-RIVALS"
					aB.Backup = aC
					aB.Catalog = aD
					aB.Scanner = aE
					aB.GunMods = aF
					aB.MeleeMods = aG
					aB.SpecialHandlers = aH
					aB.Disablers = aI
					aB.HitFeedback = aJ
					aB.UI = UI
					do
						if type(ar.ItemModifiers) ~= "table" then
							ar.ItemModifiers = {}
						end
						local im = ar.ItemModifiers
						if im.InstantReload == nil then
							im.InstantReload = _F
						end
						if im.ReloadSpeed == nil then
							im.ReloadSpeed = 10
						end
						if im.AutoReloadOnEmpty == nil then
							im.AutoReloadOnEmpty = _F
						end
						if im.InstantEquip == nil then
							im.InstantEquip = _F
						end
						if im.EquipSpeed == nil then
							im.EquipSpeed = 10
						end
						if im.InfiniteAmmo == nil then
							im.InfiniteAmmo = _F
						end
						if im.AutoFireSemi == nil then
							im.AutoFireSemi = _F
						end
						if im.IgnoreWeaponSlowdown == nil then
							im.IgnoreWeaponSlowdown = _F
						end
						if im.MaxDoubleJumps == nil then
							im.MaxDoubleJumps = 50
						end
						if im.GrenadeExplodeOn == nil then
							im.GrenadeExplodeOn = "Default"
						end
						if im.ProjectileSpeedEnabled == nil then
							im.ProjectileSpeedEnabled = _F
						end
						if im.ProjectileSpeedMult == nil then
							im.ProjectileSpeedMult = 2.5
						end
						if im.ProjectileGravityEnabled == nil then
							im.ProjectileGravityEnabled = _F
						end
						if im.ProjectileGravityScale == nil then
							im.ProjectileGravityScale = 0.0
						end
						if im.NoFlashbang == nil then
							im.NoFlashbang = _F
						end
						if im.ClearSmokeClouds == nil then
							im.ClearSmokeClouds = _F
						end
						if im.SmokeTransparency == nil then
							im.SmokeTransparency = 0.85
						end
						if im.CleanMolotovFire == nil then
							im.CleanMolotovFire = _F
						end
						if im.FastMedkit == nil then
							im.FastMedkit = _F
						end
						if im.NoSpinupDelay == nil then
							im.NoSpinupDelay = _F
						end
						if im.SubspaceAutoTrigger == nil then
							im.SubspaceAutoTrigger = _F
						end
						if im.SubspaceTeamTrigger == nil then
							im.SubspaceTeamTrigger = _F
						end
						if im.SubspaceEsp == nil then
							im.SubspaceEsp = _F
						end
						if im.NoGunTracers == nil then
							im.NoGunTracers = _F
						end
						if im.PerWeaponPinEnabled == nil then
							im.PerWeaponPinEnabled = _F
						end
						if type(ar.PlayerHit) ~= "table" then
							ar.PlayerHit = {}
						end
						local ph = ar.PlayerHit
						if ph.SeparateHeadBody == nil then
							ph.SeparateHeadBody = _F
						end
						if ph.HeadSoundPreset == nil then
							ph.HeadSoundPreset = "Quake Hitsound"
						end
						if ph.HeadCustomId == nil then
							ph.HeadCustomId = ""
						end
						if ph.HeadVolume == nil then
							ph.HeadVolume = 1.0
						end
						if ph.HeadPitch == nil then
							ph.HeadPitch = 1.0
						end
						if ph.BodySoundPreset == nil then
							ph.BodySoundPreset = "Rust"
						end
						if ph.BodyCustomId == nil then
							ph.BodyCustomId = ""
						end
						if ph.BodyVolume == nil then
							ph.BodyVolume = 0.85
						end
						if ph.BodyPitch == nil then
							ph.BodyPitch = 1.0
						end
						if ph.ChamsMaterial == nil then
							ph.ChamsMaterial = "Ghost"
						end
						if type(ar.PlayerElimination) ~= "table" then
							ar.PlayerElimination = {}
						end
						local pe = ar.PlayerElimination
						if pe.CustomSoundId == nil then
							pe.CustomSoundId = ""
						end
						if pe.Pitch == nil then
							pe.Pitch = 1.0
						end
						if pe.ChamsMaterial == nil then
							pe.ChamsMaterial = "Ghost"
						end
						if pe.ChamsTransparency == nil then
							pe.ChamsTransparency = 0.25
						end
						aB.PerWeaponOverrides = aB.PerWeaponOverrides or {}
						aB.CustomSounds = aB.CustomSounds or {}
						aB.ActiveConnections = {}
						aB.Stats = {
							WeaponTablesFound = 0,
							FieldsPatched = 0,
							SpringsClamped = 0,
							ProjectilesModified = 0,
							TripminesTriggered = 0,
							FlashbangsCleared = 0,
							HitsObserved = 0,
							EliminationsObserved = 0,
							LastScanAt = 0,
						}
					end
					do
						local function aK(aL, fn, ...)
							if type(ax) == "function" then
								return ax(aL, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a, b, c = _pc(fn, ...)
							if not ok then
								warn(("[KatalystHub:RIVALS:WeaponMods] %s: %s"):format(_ts(aL), _ts(a)))
								return _F, a
							end
							return _T, a, b, c
						end
						local function aL(aM)
							if type(ay) == "function" then
								return ay(aM)
							end
							if aM then
								_tin(aB.ActiveConnections, aM)
							end
							return aM
						end
						local function aM(aN)
							if type(az) == "function" then
								return az(aN)
							end
							return aN
						end
						local function aN(aO, aP)
							local v = as and as[aO]
							if type(v) == "function" then
								return v
							end
							if type(aP) == "function" then
								return aP
							end
							return nil
						end
						aB.CallSafe = aK
						aB.AddConn = aL
						aB.AddInst = aM
						aB.HasGetGC = aN("GetGC", type(getgc) == "function" and getgc or nil)
						aB.HasFilterGC = aN("FilterGC", type(filtergc) == "function" and filtergc or nil)
						aB.HasHookFunc = aN(
							"HookFunc",
							type(hookfunction) == "function" and hookfunction
								or (type(replaceclosure) == "function" and replaceclosure or nil)
						)
						aB.HasNewCClosure =
							aN("NewCClosure", type(newcclosure) == "function" and newcclosure or function(f)
								return f
							end)
						aB.HasGetConstants = aN(
							"GetConstants",
							type(getconstants) == "function" and getconstants
								or (type(debug) == "table" and debug.getconstants or nil)
						)
						aB.HasSetConstant = aN(
							"SetConstant",
							type(setconstant) == "function" and setconstant
								or (type(debug) == "table" and debug.setconstant or nil)
						)
						aB.HasGetUpvalues = aN(
							"GetUpvalues",
							type(getupvalues) == "function" and getupvalues
								or (type(debug) == "table" and debug.getupvalues or nil)
						)
						aB.HasSetupValue = aN(
							"SetupValue",
							type(setupvalue) == "function" and setupvalue
								or (type(debug) == "table" and debug.setupvalue or nil)
						)
						aB.HasGetRawMT = aN(
							"GetRawMT",
							type(getrawmetatable) == "function" and getrawmetatable
								or (type(debug) == "table" and debug.getmetatable or nil)
						)
						aB.HasSetReadonly = aN("SetReadonly", type(setreadonly) == "function" and setreadonly or nil)
						aB.HasFireTouch =
							aN("FireTouch", type(firetouchinterest) == "function" and firetouchinterest or nil)
						aB.HasMouse1Click = aN("Mouse1Click", type(mouse1click) == "function" and mouse1click or nil)
						aB.HasReadFile = aN("ReadFile", type(readfile) == "function" and readfile or nil)
						aB.HasWriteFile = aN("WriteFile", type(writefile) == "function" and writefile or nil)
						aB.HasIsFile = aN("IsFile", type(isfile) == "function" and isfile or nil)
						aB.HasIsFolder = aN("IsFolder", type(isfolder) == "function" and isfolder or nil)
						aB.HasMakeFolder = aN("MakeFolder", type(makefolder) == "function" and makefolder or nil)
						function aB:SafeRequire(aO)
							if _tf(aO) ~= "Instance" or not aO:IsA("ModuleScript") then
								return nil
							end
							if type(require) ~= "function" then
								return nil
							end
							local ok, aP = _pc(require, aO)
							if ok then
								return aP
							end
							return nil
						end
						function aB:GetLocalCharacter()
							if not am then
								return nil, nil, nil
							end
							local aO = am.Character
							if not aO or not aO.Parent then
								return nil, nil, nil
							end
							local aP = aO:FindFirstChildOfClass("Humanoid")
							local aQ = aO:FindFirstChild("HumanoidRootPart")
								or aO.PrimaryPart
								or aO:FindFirstChild("UpperTorso")
							return aO, aP, aQ
						end
					end
					do
						aC.Fields = _sm({}, { __mode = "k" })
						aC.Constants = {}
						aC.Upvalues = {}
						aC.FuncHooks = {}
						aC.Springs = _sm({}, { __mode = "k" })
						aC.PartProps = _sm({}, { __mode = "k" })
						aC.GuiVis = _sm({}, { __mode = "k" })
						local aK = newproxy(_F)
						function aC:SetField(aL, aM, aN)
							if type(aL) ~= "table" then
								return _F
							end
							local aO = self.Fields[aL]
							if not aO then
								aO = {}
								self.Fields[aL] = aO
							end
							if aO[aM] == nil then
								local aP = _rg(aL, aM)
								if aP == nil then
									aO[aM] = aK
								else
									aO[aM] = aP
								end
							end
							local ok = _pc(function()
								_rs(aL, aM, aN)
							end)
							if ok then
								aB.Stats.FieldsPatched += 1
							end
							return ok
						end
						function aC:GetOriginalField(aL, aM)
							if type(aL) ~= "table" then
								return nil
							end
							local aN = self.Fields[aL]
							if aN and aN[aM] ~= nil then
								if aN[aM] == aK then
									return nil
								end
								return aN[aM]
							end
							return _rg(aL, aM)
						end
						function aC:RestoreField(aL, aM)
							if type(aL) ~= "table" then
								return
							end
							local aN = self.Fields[aL]
							if not aN or aN[aM] == nil then
								return
							end
							local aO = aN[aM]
							_pc(function()
								if aO == aK then
									_rs(aL, aM, nil)
								else
									_rs(aL, aM, aO)
								end
							end)
							aN[aM] = nil
						end
						function aC:RestoreAllFields()
							for aL, aM in _pr(self.Fields) do
								if type(aL) == "table" and type(aM) == "table" then
									for aN, aO in _pr(aM) do
										_pc(function()
											if aO == aK then
												_rs(aL, aN, nil)
											else
												_rs(aL, aN, aO)
											end
										end)
									end
								end
							end
							table.clear(self.Fields)
						end
						function aC:SetSpring(aL, aM, aN)
							if type(aL) ~= "table" then
								return
							end
							local aO = self.Springs[aL]
							if not aO then
								aO = {
									Speed = _rg(aL, "Speed") or _rg(aL, "_speed"),
									Damper = _rg(aL, "Damper") or _rg(aL, "_damper"),
								}
								self.Springs[aL] = aO
							end
							if aM ~= nil and _rg(aL, "Speed") ~= nil then
								aL.Speed = aM
							elseif aM ~= nil and _rg(aL, "_speed") ~= nil then
								aL._speed = aM
							end
							if aN ~= nil and _rg(aL, "Damper") ~= nil then
								aL.Damper = aN
							elseif aN ~= nil and _rg(aL, "_damper") ~= nil then
								aL._damper = aN
							end
							aB.Stats.SpringsClamped += 1
						end
						function aC:RestoreAllSprings()
							for aL, aM in _pr(self.Springs) do
								if type(aL) == "table" then
									_pc(function()
										if aM.Speed ~= nil then
											if _rg(aL, "Speed") ~= nil then
												aL.Speed = aM.Speed
											end
											if _rg(aL, "_speed") ~= nil then
												aL._speed = aM.Speed
											end
										end
										if aM.Damper ~= nil then
											if _rg(aL, "Damper") ~= nil then
												aL.Damper = aM.Damper
											end
											if _rg(aL, "_damper") ~= nil then
												aL._damper = aM.Damper
											end
										end
									end)
								end
							end
							table.clear(self.Springs)
						end
						function aC:PatchConstant(fn, aL, aM, aN)
							if not aB.HasSetConstant or type(fn) ~= "function" then
								return _F
							end
							for _, aO in _ip(self.Constants) do
								if aO.Fn == fn and aO.Idx == aL then
									_pc(aB.HasSetConstant, fn, aL, aN)
									return _T
								end
							end
							local ok = _pc(aB.HasSetConstant, fn, aL, aN)
							if ok then
								_tin(self.Constants, { Fn = fn, Idx = aL, Orig = aM })
							end
							return ok
						end
						function aC:RestoreConstants(aL)
							if not aB.HasSetConstant then
								return
							end
							for i = #self.Constants, 1, -1 do
								local aM = self.Constants[i]
								if aL == nil or aM.Orig == aL then
									_pc(aB.HasSetConstant, aM.Fn, aM.Idx, aM.Orig)
									_trm(self.Constants, i)
								end
							end
						end
						function aC:PatchUpvalue(fn, aL, aM, aN)
							if not aB.HasSetupValue or type(fn) ~= "function" then
								return _F
							end
							for _, aO in _ip(self.Upvalues) do
								if aO.Fn == fn and aO.Idx == aL then
									_pc(aB.HasSetupValue, fn, aL, aN)
									return _T
								end
							end
							local ok = _pc(aB.HasSetupValue, fn, aL, aN)
							if ok then
								_tin(self.Upvalues, { Fn = fn, Idx = aL, Orig = aM })
							end
							return ok
						end
						function aC:RestoreUpvalues()
							if not aB.HasSetupValue then
								return
							end
							for i = #self.Upvalues, 1, -1 do
								local aL = self.Upvalues[i]
								_pc(aB.HasSetupValue, aL.Fn, aL.Idx, aL.Orig)
							end
							table.clear(self.Upvalues)
						end
						function aC:HookFunction(aL, aM, aN, aO)
							if self.FuncHooks[aL] then
								return _T
							end
							if type(aM) ~= "table" then
								return _F
							end
							local aP = _rg(aM, aN)
							if type(aP) ~= "function" then
								return _F
							end
							if aB.HasHookFunc then
								local aQ
								local aR = aO(function(...)
									return aQ(...)
								end)
								local ok, aS = _pc(aB.HasHookFunc, aP, aB.HasNewCClosure(aR))
								if ok and type(aS) == "function" then
									aQ = aS
									self.FuncHooks[aL] =
										{ Kind = "HookFunc", Target = aP, Orig = aS, Holder = aM, Key = aN }
									return _T
								end
							end
							local mt = aB.HasGetRawMT and aB.HasGetRawMT(aM) or getmetatable(aM)
							local aQ = _F
							if mt and aB.HasSetReadonly and type(isreadonly) == "function" and isreadonly(aM) then
								aQ = _T
								_pc(aB.HasSetReadonly, aM, _F)
							end
							local aR = aO(aP)
							local aS = _pc(function()
								_rs(aM, aN, aR)
							end)
							if aQ and aB.HasSetReadonly then
								_pc(aB.HasSetReadonly, aM, _T)
							end
							if aS then
								self.FuncHooks[aL] = { Kind = "TableSwap", Orig = aP, Holder = aM, Key = aN }
								return _T
							end
							return _F
						end
						function aC:RestoreHooks()
							for aL, aM in _pr(self.FuncHooks) do
								if
									aM.Kind == "HookFunc"
									and aB.HasHookFunc
									and type(aM.Target) == "function"
									and type(aM.Orig) == "function"
								then
									_pc(aB.HasHookFunc, aM.Target, aM.Orig)
								elseif
									aM.Kind == "TableSwap"
									and type(aM.Holder) == "table"
									and type(aM.Orig) == "function"
								then
									_pc(rawset, aM.Holder, aM.Key, aM.Orig)
								end
								self.FuncHooks[aL] = nil
							end
						end
						function aC:RestoreAll()
							self:RestoreAllFields()
							self:RestoreAllSprings()
							self:RestoreConstants(nil)
							self:RestoreUpvalues()
							self:RestoreHooks()
							for aL, aM in _pr(self.PartProps) do
								if aL and aL.Parent then
									_pc(function()
										for aN, aO in _pr(aM) do
											aL[aN] = aO
										end
									end)
								end
							end
							table.clear(self.PartProps)
							for aL, aM in _pr(self.GuiVis) do
								if aL and aL.Parent then
									_pc(function()
										aL.Visible = aM
									end)
								end
							end
							table.clear(self.GuiVis)
						end
					end
					do
						aD.Weapons = {
							["Assault Rifle"] = { Slot = "Primary", Kind = "Gun", Projectile = _F, Automatic = _T, Deflectable = _T },
							["Burst Rifle"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								Burst = _T,
								Deflectable = _T,
							},
							["Sniper"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								Scoped = _T,
								Deflectable = _T,
							},
							["Shotgun"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								Pellets = _T,
								Deflectable = _T,
							},
							["Minigun"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _T,
								SpinUp = _T,
								Slowdown = _T,
								Deflectable = _T,
							},
							["Bow"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Charge = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["Crossbow"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Scoped = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["Paintball Gun"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["Flamethrower"] = { Slot = "Primary", Kind = "Gun", Projectile = _T, Automatic = _T, Deflectable = _F },
							["Grenade Launcher"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Explosive = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["RPG"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Explosive = _T,
								Deflectable = _T,
							},
							["Gunblade"] = {
								Slot = "Primary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								HybridMelee = _T,
								Deflectable = _T,
							},
							["Energy Rifle"] = { Slot = "Primary", Kind = "Gun", Projectile = _F, Automatic = _T, Deflectable = _T },
							["Handgun"] = { Slot = "Secondary", Kind = "Gun", Projectile = _F, Automatic = _F, Deflectable = _T },
							["Revolver"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								FanFire = _T,
								Deflectable = _T,
							},
							["Shorty"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								Pellets = _T,
								Deflectable = _T,
							},
							["Uzi"] = { Slot = "Secondary", Kind = "Gun", Projectile = _F, Automatic = _T, Deflectable = _T },
							["Daggers"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								DoubleJumpBonus = _T,
								Deflectable = _T,
							},
							["Flare Gun"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Incendiary = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["Exogun"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Explosive = _T,
								Deflectable = _T,
							},
							["Slingshot"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _T,
								Automatic = _F,
								Ricochet = _T,
								Gravity = _T,
								Deflectable = _T,
							},
							["Spray"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _F,
								Burst = _T,
								Deflectable = _T,
							},
							["Energy Pistols"] = {
								Slot = "Secondary",
								Kind = "Gun",
								Projectile = _F,
								Automatic = _T,
								Deflectable = _T,
							},
							["Fists"] = { Slot = "Melee", Kind = "Melee", DoubleJumpBonus = _T },
							["Knife"] = { Slot = "Melee", Kind = "Melee", Backstab = _T },
							["Katana"] = { Slot = "Melee", Kind = "Melee", Deflect = _T },
							["Scythe"] = { Slot = "Melee", Kind = "Melee", Dash = _T },
							["Riot Shield"] = { Slot = "Melee", Kind = "Melee", Shield = _T },
							["Chainsaw"] = { Slot = "Melee", Kind = "Melee", Dash = _T, HoldAttack = _T },
							["Battle Axe"] = { Slot = "Melee", Kind = "Melee", HeavySwing = _T },
							["Trowel"] = { Slot = "Melee", Kind = "Melee", Builder = _T },
							["Grenade"] = { Slot = "Utility", Kind = "Throwable", Explosive = _T, Cookable = _T, Gravity = _T },
							["Flashbang"] = { Slot = "Utility", Kind = "Throwable", Blind = _T, Gravity = _T },
							["Smoke Grenade"] = { Slot = "Utility", Kind = "Throwable", Smoke = _T, Gravity = _T },
							["Molotov"] = { Slot = "Utility", Kind = "Throwable", Incendiary = _T, Gravity = _T },
							["Satchel"] = { Slot = "Utility", Kind = "Throwable", Explosive = _T, RemoteDetonate = _T },
							["Subspace Tripmine"] = { Slot = "Utility", Kind = "Throwable", Tripmine = _T },
							["Medkit"] = { Slot = "Utility", Kind = "Custom", Heal = _T },
							["Freeze Ray"] = { Slot = "Utility", Kind = "Custom", Projectile = _T, Freeze = _T },
							["War Horn"] = { Slot = "Utility", Kind = "Custom", SpeedBuff = _T },
							["Jump Pad"] = { Slot = "Utility", Kind = "Custom", Deployable = _T },
						}
						aD.ShieldBypassWeapons = {
							["Exogun"] = _T,
							["Flare Gun"] = _T,
							["Flamethrower"] = _T,
							["Grenade Launcher"] = _T,
							["RPG"] = _T,
							["Freeze Ray"] = _T,
							["Molotov"] = _T,
							["Grenade"] = _T,
							["Satchel"] = _T,
						}
						aD.DeflectBypassWeapons = {
							["Flamethrower"] = _T,
							["Freeze Ray"] = _T,
							["Exogun"] = _T,
							["Energy Rifle"] = _T,
							["Energy Pistols"] = _T,
						}
						function aD:GetWeaponSpec(aK)
							if type(aK) ~= "string" then
								return nil
							end
							if self.Weapons[aK] then
								return self.Weapons[aK]
							end
							local aL = _slw(aK)
							for aM, aN in _pr(self.Weapons) do
								if _slw(aM) == aL then
									return aN, aM
								end
							end
							return nil
						end
						function aD:GetEquippedName()
							if au and type(au.GetEquippedWeaponInfo) == "function" then
								local aK, aL = au:GetEquippedWeaponInfo()
								if aK and aK ~= "None" then
									return aK, aL
								end
							end
							local aK = aB:GetLocalCharacter()
							if aK then
								local aL = aK:GetAttribute("EquippedItem")
									or aK:GetAttribute("EquippedWeapon")
									or aK:GetAttribute("Item")
								if aL and _ts(aL) ~= "" then
									return _ts(aL), nil
								end
								local aM = aK:FindFirstChildOfClass("Tool")
								if aM then
									return aM.Name, aM
								end
							end
							local aL = aj:FindFirstChild("ViewModels")
							if aL then
								for _, m in _ip(aL:GetChildren()) do
									if m:IsA("Model") then
										return m.Name, m
									end
								end
							end
							return "None", nil
						end
						function aD:SetPinOverride(aK, aL, aM)
							if not aK or aK == "" or aK == "None" then
								return _F
							end
							local ov = aB.PerWeaponOverrides[aK]
							if not ov then
								ov = {}
								aB.PerWeaponOverrides[aK] = ov
							end
							ov[aL] = aM
							return _T
						end
						function aD:ClearPinOverride(aK)
							if not aK then
								table.clear(aB.PerWeaponOverrides)
								return
							end
							aB.PerWeaponOverrides[aK] = nil
						end
						function aD:ResolveSetting(aK, aL, aM)
							if ar.ItemModifiers.PerWeaponPinEnabled and aK and aK ~= "None" then
								local ov = aB.PerWeaponOverrides[aK]
								if ov and ov[aL] ~= nil then
									return ov[aL]
								end
							end
							return aM
						end
					end
					do
						aE.WeaponTables = _sm({}, { __mode = "k" })
						aE.FighterStates = _sm({}, { __mode = "k" })
						aE.SpringTables = _sm({}, { __mode = "k" })
						aE.WeaponDataModules = {}
						aE.ClientItemProto = nil
						aE.ClientViewModelProto = nil
						aE.ItemBehaviorsProto = nil
						aE.MechanicsProto = nil
						aE.SmokeCloudProto = nil
						aE.FireHitboxRegistry = nil
						aE.SubspaceRegistry = nil
						local aK = {
							"_shoot_cooldown",
							"_shoot_cooldown_no_ammo",
							"_aim_cooldown",
							"_reload_cooldown",
							"_reload_cancel_cooldown",
							"_attack_cooldown",
							"_attackCooldown",
							"_deflect_cooldown",
							"_equip_cooldown",
							"_throw_cooldown",
							"_cook_detonate_delay",
							"_recoil_spring",
							"_unrecoil_spring",
							"_noSpread",
							"_spread",
							"ShootCooldown",
							"ShootBurstCooldown",
							"AimCooldown",
							"AimSpeed",
							"MeleeCooldown",
							"DashCooldown",
							"DeflectCooldown",
							"EquipCooldown",
							"MeleeRange",
							"BaseSpread",
							"Spread",
							"HipfireSpread",
							"Recoil",
							"ShootRecoil",
							"RecoilMultiplier",
							"AmmoReserve",
							"MaxAmmo",
							"BoltVelocityScale",
							"CustomGravity",
							"UpwardVelocity",
							"BlankVelocity",
							"always_backstab",
							"AlwaysBackstab",
						}
						local aL = {
							"_recoil_spring",
							"_unrecoil_spring",
							"_bobbing_speed_spring",
							"_equip_spring",
							"_jump_spring",
							"_tilt_spring",
						}
						local function aM(aN)
							if type(aN) ~= "table" then
								return _F
							end
							for _, aO in _ip(aK) do
								if _rg(aN, aO) ~= nil then
									return _T
								end
							end
							if
								_rg(aN, "__type") == "Gun"
								or _rg(aN, "__type") == "Melee"
								or _rg(aN, "__type") == "Throwable"
								or _rg(aN, "__type") == "Custom"
							then
								return _T
							end
							return _F
						end
						local function aN(aO)
							if type(aO) ~= "table" then
								return _F
							end
							if
								_rg(aO, "MaxDoubleJumps") ~= nil
								or _rg(aO, "ItemObserver") ~= nil
								or _rg(aO, "ItemBehaviors") ~= nil
							then
								return _T
							end
							if _rg(aO, "BASE_WALKSPEED") ~= nil or _rg(aO, "BASE_JUMPPOWER") ~= nil then
								return _T
							end
							return _F
						end
						local function aO(aP)
							if not aM(aP) then
								return _F
							end
							local aQ = (aE.WeaponTables[aP] == nil)
							local aR = _rg(aP, "Name") or _rg(aP, "ItemName") or _rg(aP, "_name")
							local aS = _rg(aP, "_data")
							if not aR and type(aS) == "table" then
								aR = _rg(aS, "Name") or _rg(aS, "DisplayName")
							end
							aE.WeaponTables[aP] = {
								Name = aR and _ts(aR) or "Unknown",
								Type = _rg(aP, "__type") or "Item",
								SeenAt = os.clock(),
							}
							if type(aS) == "table" and not aE.WeaponTables[aS] then
								aE.WeaponTables[aS] =
									{ Name = aR and _ts(aR) or "WeaponData", Type = "Data", SeenAt = os.clock() }
							end
							for _, sk in _ip(aL) do
								local sp = _rg(aP, sk)
								if type(sp) == "table" then
									aE.SpringTables[sp] = sk
								end
							end
							if aQ then
								aB.Stats.WeaponTablesFound += 1
							end
							return _T
						end
						function aE:ScanModules()
							local aP = {
								ad:FindFirstChild("Modules"),
								ad:FindFirstChild("Controllers"),
								ad:FindFirstChild("Assets"),
							}
							local ps = am and am:FindFirstChild("PlayerScripts")
							if ps then
								_tin(aP, ps:FindFirstChild("Modules"))
								_tin(aP, ps:FindFirstChild("Controllers"))
								_tin(aP, ps:FindFirstChild("Assets"))
							end
							local aQ = {
								ClientItem = _T,
								ClientViewModel = _T,
								ItemBehaviors = _T,
								ItemLibrary = _T,
								WeaponLibrary = _T,
								MechanicsController = _T,
								CameraController = _T,
								SmokeCloud = _T,
								JumpPads = _T,
							}
							for _, aR in _ip(aP) do
								if aR then
									for _, aS in _ip(aR:GetDescendants()) do
										if aS:IsA("ModuleScript") then
											local aT = aS.Name
											local aU = aQ[aT]
												or aT:find("Item", 1, _T) ~= nil
												or aT:find("Weapon", 1, _T) ~= nil
												or aT:find("Gun", 1, _T) ~= nil
												or aT:find("Throwable", 1, _T) ~= nil
											if aU and not self.WeaponDataModules[aS] then
												local aV = aB:SafeRequire(aS)
												self.WeaponDataModules[aS] = aV or _F
												if type(aV) == "table" then
													aO(aV)
													for _, v in _pr(aV) do
														if type(v) == "table" then
															aO(v)
														end
													end
													if aT == "ClientItem" then
														self.ClientItemProto = aV
													elseif aT == "ClientViewModel" then
														self.ClientViewModelProto = aV
													elseif aT == "ItemBehaviors" then
														self.ItemBehaviorsProto = aV
													elseif aT == "MechanicsController" then
														self.MechanicsProto = aV
													elseif aT == "SmokeCloud" then
														self.SmokeCloudProto = aV
													end
												end
											end
										end
									end
								end
							end
						end
						function aE:ScanGC(aP)
							local aQ = os.clock()
							if not aP and (aQ - (aB.Stats.LastScanAt or 0)) < 0.25 then
								return
							end
							aB.Stats.LastScanAt = aQ
							if aB.HasFilterGC then
								local aR, aS = _pc(aB.HasFilterGC, "table", { Keys = { "_shoot_cooldown" } }, _F)
								if aR and type(aS) == "table" then
									for _, aT in _ip(aS) do
										aO(aT)
									end
								end
								local aT, aU = _pc(aB.HasFilterGC, "table", { Keys = { "ShootCooldown" } }, _F)
								if aT and type(aU) == "table" then
									for _, aV in _ip(aU) do
										aO(aV)
									end
								end
								local aV, aW = _pc(aB.HasFilterGC, "table", { Keys = { "MaxDoubleJumps" } }, _F)
								if aV and type(aW) == "table" then
									for _, aX in _ip(aW) do
										self.FighterStates[aX] = _T
									end
								end
							end
							if aB.HasGetGC then
								local aR, aS = _pc(aB.HasGetGC, _T)
								if aR and type(aS) == "table" then
									for _, aT in _ip(aS) do
										if type(aT) == "table" then
											aO(aT)
											if aN(aT) then
												self.FighterStates[aT] = _T
											end
											if
												_rg(aT, "CreateSpectatorSound") ~= nil
												and _rg(aT, "GetWeaponData") ~= nil
											then
												self.ClientItemProto = aT
											elseif _rg(aT, "MuzzleFlash") ~= nil and _rg(aT, "GetEquipped") ~= nil then
												self.ClientViewModelProto = aT
											elseif _rg(aT, "_tripmineDataByHitbox") ~= nil then
												self.SubspaceRegistry = aT
											elseif _rg(aT, "_fire_hitboxes") ~= nil then
												self.FireHitboxRegistry = aT
											end
										end
									end
								end
							end
						end
						function aE:GetActiveWeaponTables()
							local aP = {}
							for aQ, aR in _pr(self.WeaponTables) do
								if type(aQ) == "table" then
									_tin(aP, { Table = aQ, Meta = aR })
								end
							end
							return aP
						end
					end
					do
						local aK = 0
						local aL = 0
						local function aM(aN, aO)
							if type(aN) ~= "table" then
								return
							end
							aO = aO or 0
							_pc(function()
								if type(_rg(aN, "Target")) == "number" then
									aN.Target = aN.Target * aO
								elseif _tf(_rg(aN, "Target")) == "Vector3" then
									aN.Target = aN.Target * aO
								end
								if type(_rg(aN, "t")) == "number" then
									aN.t = aN.t * aO
								elseif _tf(_rg(aN, "t")) == "Vector3" then
									aN.t = aN.t * aO
								end
								if type(_rg(aN, "Velocity")) == "number" then
									aN.Velocity = aN.Velocity * aO
								elseif _tf(_rg(aN, "Velocity")) == "Vector3" then
									aN.Velocity = aN.Velocity * aO
								end
								if type(_rg(aN, "v")) == "number" then
									aN.v = aN.v * aO
								elseif _tf(_rg(aN, "v")) == "Vector3" then
									aN.v = aN.v * aO
								end
								if aO == 0 then
									if type(_rg(aN, "Position")) == "number" then
										aN.Position = 0
									elseif _tf(_rg(aN, "Position")) == "Vector3" then
										aN.Position = _V3.zero
									end
									if type(_rg(aN, "p")) == "number" then
										aN.p = 0
									elseif _tf(_rg(aN, "p")) == "Vector3" then
										aN.p = _V3.zero
									end
								end
							end)
							aB.Stats.SpringsClamped += 1
						end
						function aF:PatchWeaponTable(aN, aO)
							if type(aN) ~= "table" then
								return
							end
							local im = ar.ItemModifiers
							local aP = (aO and aO.Name) or _rg(aN, "Name") or aD:GetEquippedName()
							local aQ = aD:ResolveSetting(aP, "NoSpread", im.NoSpread)
							local aR = aD:ResolveSetting(aP, "RecoilEnabled", im.RecoilEnabled)
							local aS = aD:ResolveSetting(aP, "RecoilReduction", im.RecoilReduction)
							local aT = aD:ResolveSetting(aP, "FireCooldownEnabled", im.FireCooldownEnabled)
							local aU = aD:ResolveSetting(aP, "FireCooldown", im.FireCooldown)
							local aV = aD:ResolveSetting(aP, "AimCooldownEnabled", im.AimCooldownEnabled)
							local aW = aD:ResolveSetting(aP, "AimCooldown", im.AimCooldown)
							local aX = aD:ResolveSetting(aP, "AimSpeedEnabled", im.AimSpeedEnabled)
							local aY = aD:ResolveSetting(aP, "AimSpeed", im.AimSpeed)
							local aZ = aD:ResolveSetting(aP, "AutomaticWeapon", im.AutomaticWeapon)
							local a2 = aD:ResolveSetting(aP, "InstantReload", im.InstantReload)
							local a3 = aD:ResolveSetting(aP, "ReloadSpeed", im.ReloadSpeed)
							local a4 = aD:ResolveSetting(aP, "InstantEquip", im.InstantEquip)
							local a5 = aD:ResolveSetting(aP, "EquipSpeed", im.EquipSpeed)
							local a6 = aD:ResolveSetting(aP, "InfiniteAmmo", im.InfiniteAmmo)
							local a7 = aD:ResolveSetting(aP, "NoSpinupDelay", im.NoSpinupDelay)
							if aQ then
								if _rg(aN, "_noSpread") ~= nil then
									aC:SetField(aN, "_noSpread", _T)
								end
								if _rg(aN, "_spread") ~= nil then
									aC:SetField(aN, "_spread", 0)
								end
								if _rg(aN, "Spread") ~= nil then
									aC:SetField(aN, "Spread", 0)
								end
								if _rg(aN, "BaseSpread") ~= nil then
									aC:SetField(aN, "BaseSpread", 0)
								end
								if _rg(aN, "HipfireSpread") ~= nil then
									aC:SetField(aN, "HipfireSpread", 0)
								end
								if _rg(aN, "ADSSpread") ~= nil then
									aC:SetField(aN, "ADSSpread", 0)
								end
								if _rg(aN, "MoveSpread") ~= nil then
									aC:SetField(aN, "MoveSpread", 0)
								end
								if _rg(aN, "JumpSpread") ~= nil then
									aC:SetField(aN, "JumpSpread", 0)
								end
							else
								aC:RestoreField(aN, "_noSpread")
								aC:RestoreField(aN, "_spread")
								aC:RestoreField(aN, "Spread")
								aC:RestoreField(aN, "BaseSpread")
								aC:RestoreField(aN, "HipfireSpread")
								aC:RestoreField(aN, "ADSSpread")
								aC:RestoreField(aN, "MoveSpread")
								aC:RestoreField(aN, "JumpSpread")
							end
							if aR then
								local a8 = _mc(1 - ((_tn(aS) or 75) / 100), 0, 1)
								for _, a9 in _ip({ "Recoil", "ShootRecoil", "CameraRecoil", "ViewModelRecoil" }) do
									local a_ = _rg(aN, a9)
									if type(a_) == "number" then
										local ba = aC:GetOriginalField(aN, a9)
										if type(ba) == "number" then
											aC:SetField(aN, a9, ba * a8)
										end
									elseif type(a_) == "table" then
										for ba, bb in _pr(a_) do
											if type(bb) == "number" then
												local bc = aC:GetOriginalField(a_, ba)
												if type(bc) == "number" then
													aC:SetField(a_, ba, bc * a8)
												end
											end
										end
									end
								end
								if type(_rg(aN, "RecoilMultiplier")) == "number" then
									local a9 = aC:GetOriginalField(aN, "RecoilMultiplier")
									aC:SetField(aN, "RecoilMultiplier", (type(a9) == "number" and a9 or 1) * a8)
								end
								if a8 <= 0.05 then
									aM(_rg(aN, "_recoil_spring"), 0)
									aM(_rg(aN, "_unrecoil_spring"), 0)
								else
									aM(_rg(aN, "_recoil_spring"), a8)
								end
							else
								aC:RestoreField(aN, "Recoil")
								aC:RestoreField(aN, "ShootRecoil")
								aC:RestoreField(aN, "CameraRecoil")
								aC:RestoreField(aN, "ViewModelRecoil")
								aC:RestoreField(aN, "RecoilMultiplier")
							end
							if aT then
								local a8 = _mc((_tn(aU) or 25) / 100, 0.02, 1)
								for _, a9 in _ip({
									"_shoot_cooldown",
									"ShootCooldown",
									"ShootBurstCooldown",
									"FireCooldown",
									"BurstCooldown",
								}) do
									local a_ = _rg(aN, a9)
									if type(a_) == "number" then
										local ba = aC:GetOriginalField(aN, a9)
										if type(ba) == "number" and ba < 1e6 then
											aC:SetField(aN, a9, ba * a8)
										end
									end
								end
								if _rg(aN, "_shootLock") == _T and a8 <= 0.15 then
									aN._shootLock = _F
								end
							else
								aC:RestoreField(aN, "_shoot_cooldown")
								aC:RestoreField(aN, "ShootCooldown")
								aC:RestoreField(aN, "ShootBurstCooldown")
								aC:RestoreField(aN, "FireCooldown")
								aC:RestoreField(aN, "BurstCooldown")
							end
							if a7 then
								for _, a8 in _ip({ "SpinUpTime", "WindupTime", "_windup_time", "_spinup_cooldown" }) do
									if type(_rg(aN, a8)) == "number" then
										aC:SetField(aN, a8, 0.01)
									end
								end
							else
								aC:RestoreField(aN, "SpinUpTime")
								aC:RestoreField(aN, "WindupTime")
								aC:RestoreField(aN, "_windup_time")
								aC:RestoreField(aN, "_spinup_cooldown")
							end
							if aV then
								local a8 = _mc((_tn(aW) or 25) / 100, 0.01, 1)
								for _, a9 in _ip({ "_aim_cooldown", "AimCooldown" }) do
									if type(_rg(aN, a9)) == "number" then
										local a_ = aC:GetOriginalField(aN, a9)
										if type(a_) == "number" and a_ < 1e6 then
											aC:SetField(aN, a9, a_ * a8)
										end
									end
								end
							else
								aC:RestoreField(aN, "_aim_cooldown")
								aC:RestoreField(aN, "AimCooldown")
							end
							if aX then
								local a8 = _mc((_tn(aY) or 300) / 100, 0.1, 10)
								if type(_rg(aN, "AimSpeed")) == "number" then
									local a9 = aC:GetOriginalField(aN, "AimSpeed")
									if type(a9) == "number" then
										aC:SetField(aN, "AimSpeed", a9 * a8)
									end
								end
							else
								aC:RestoreField(aN, "AimSpeed")
							end
							if aZ then
								if _rg(aN, "Automatic") ~= nil then
									aC:SetField(aN, "Automatic", _T)
								end
								if _rg(aN, "SemiAutomatic") ~= nil then
									aC:SetField(aN, "SemiAutomatic", _F)
								end
								if _rg(aN, "FireMode") == "Semi" or _rg(aN, "FireMode") == "Burst" then
									aC:SetField(aN, "FireMode", "Auto")
								end
							else
								aC:RestoreField(aN, "Automatic")
								aC:RestoreField(aN, "SemiAutomatic")
								aC:RestoreField(aN, "FireMode")
							end
							if a2 then
								local a8 = _mc((_tn(a3) or 10) / 100, 0.01, 1)
								for _, a9 in _ip({ "ReloadTime", "EmptyReloadTime", "_reload_cancel_cooldown" }) do
									if type(_rg(aN, a9)) == "number" then
										local a_ = aC:GetOriginalField(aN, a9)
										if type(a_) == "number" and a_ < 1e6 then
											aC:SetField(aN, a9, a_ * a8)
										end
									end
								end
								local a9 = tick()
								if type(_rg(aN, "_reload_cooldown")) == "number" and aN._reload_cooldown > a9 then
									aN._reload_cooldown = a9
								end
								if type(_rg(aN, "_reloadReadyAt")) == "number" and aN._reloadReadyAt > a9 then
									aN._reloadReadyAt = a9
								end
								if
									type(_rg(aN, "_reload_cancel_expiration")) == "number"
									and aN._reload_cancel_expiration > a9
								then
									aN._reload_cancel_expiration = a9
								end
							else
								aC:RestoreField(aN, "ReloadTime")
								aC:RestoreField(aN, "EmptyReloadTime")
								aC:RestoreField(aN, "_reload_cancel_cooldown")
							end
							if a4 then
								local a8 = _mc((_tn(a5) or 10) / 100, 0.01, 1)
								for _, a9 in _ip({ "EquipCooldown", "_equip_cooldown", "StartEquipCooldown" }) do
									if type(_rg(aN, a9)) == "number" then
										local a_ = aC:GetOriginalField(aN, a9)
										if type(a_) == "number" and a_ < 1e6 then
											aC:SetField(aN, a9, a_ * a8)
										end
									end
								end
								if _rg(aN, "_equipRequestedAt") ~= nil then
									aN._equipRequestedAt = 0
								end
								aM(_rg(aN, "_equip_spring"), 0)
							else
								aC:RestoreField(aN, "EquipCooldown")
								aC:RestoreField(aN, "_equip_cooldown")
								aC:RestoreField(aN, "StartEquipCooldown")
							end
							if a6 then
								if type(_rg(aN, "AmmoReserve")) == "number" then
									aC:SetField(aN, "AmmoReserve", math.huge)
								end
								if type(_rg(aN, "MaxAmmo")) == "number" then
									local a8 = aC:GetOriginalField(aN, "MaxAmmo")
									if type(a8) == "number" then
										aC:SetField(aN, "Ammo", a8)
										aC:SetField(aN, "_expectedAmmoRaw", a8)
									end
								end
								if type(_rg(aN, "_outstandingAmmoSpend")) == "number" then
									aN._outstandingAmmoSpend = 0
								end
								if type(_rg(aN, "_pendingDepletionAmmo")) == "number" then
									aN._pendingDepletionAmmo = 0
								end
								if type(_rg(aN, "_shoot_cooldown_no_ammo")) == "number" then
									aC:SetField(aN, "_shoot_cooldown_no_ammo", 0)
								end
							else
								aC:RestoreField(aN, "AmmoReserve")
								aC:RestoreField(aN, "Ammo")
								aC:RestoreField(aN, "_expectedAmmoRaw")
								aC:RestoreField(aN, "_shoot_cooldown_no_ammo")
							end
						end
						function aF:InstallHooks()
							local ci = aE.ClientItemProto or (au and au:GetModule("ClientItem"))
							if type(ci) == "table" and type(_rg(ci, "GetWeaponData")) == "function" then
								aC:HookFunction("ClientItem_GetWeaponData", ci, "GetWeaponData", function(aN)
									return function(aO, ...)
										local aP = aN(aO, ...)
										if not aq.Unloaded and type(aP) == "table" then
											self:PatchWeaponTable(
												aP,
												{ Name = _rg(aP, "Name") or aD:GetEquippedName(), Type = "WeaponData" }
											)
										end
										return aP
									end
								end)
							end
						end
						function aF:Step(dt)
							local im = ar.ItemModifiers
							if im.RecoilEnabled then
								local aN = _mc(1 - ((_tn(im.RecoilReduction) or 75) / 100), 0, 1)
								for aO, aP in _pr(aE.SpringTables) do
									if aP == "_recoil_spring" or aP == "_unrecoil_spring" then
										aM(aO, aN)
									end
								end
							end
							if im.AutoFireSemi and not aq.Unloaded then
								local aN = af:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
								if aN and not af:GetFocusedTextBox() then
									local aO = aD:GetEquippedName()
									local aP = aD:GetWeaponSpec(aO)
									if aP and aP.Kind == "Gun" and not aP.Automatic then
										local aQ = im.FireCooldownEnabled
												and _mc((im.FireCooldown or 25) / 1000, 0.02, 0.25)
											or 0.08
										local aR = os.clock()
										if (aR - aK) >= aQ then
											aK = aR
											if aB.HasMouse1Click then
												_pc(aB.HasMouse1Click)
											end
										end
									end
								end
							end
							if im.AutoReloadOnEmpty and not aq.Unloaded then
								local aN = os.clock()
								if (aN - aL) >= 0.35 then
									for aO in _pr(aE.WeaponTables) do
										if type(aO) == "table" and _rg(aO, "__type") == "Gun" then
											local aP = type(_rg(aO, "IsEquipped")) == "function"
												and _sl(2, _pc(aO.IsEquipped, aO))
											if aP then
												local aQ = type(_rg(aO, "GetAmmo")) == "function"
													and _sl(2, _pc(aO.GetAmmo, aO))
												local aR = type(_rg(aO, "IsReloading")) == "function"
													and _sl(2, _pc(aO.IsReloading, aO))
												if type(aQ) == "number" and aQ <= 0 and not aR then
													aL = aN
													if type(_rg(aO, "Reload")) == "function" then
														_pc(aO.Reload, aO)
													end
												end
											end
										end
									end
								end
							end
						end
					end
					do
						local aK = 0
						function aG:PatchTable(aL, aM)
							if type(aL) ~= "table" then
								return
							end
							local im = ar.ItemModifiers
							local aN = (aM and aM.Name) or _rg(aL, "Name") or aD:GetEquippedName()
							local aO = aD:ResolveSetting(aN, "MeleeCooldownEnabled", im.MeleeCooldownEnabled)
							local aP = aD:ResolveSetting(aN, "MeleeCooldown", im.MeleeCooldown)
							local aQ = aD:ResolveSetting(aN, "DashCooldownEnabled", im.DashCooldownEnabled)
							local aR = aD:ResolveSetting(aN, "DashCooldown", im.DashCooldown)
							local aS = aD:ResolveSetting(aN, "ExtendMeleeRange", im.ExtendMeleeRange)
							local aT = aD:ResolveSetting(aN, "MeleeRange", im.MeleeRange)
							local aU = aD:ResolveSetting(aN, "AlwaysBackstab", im.AlwaysBackstab)
							if aO then
								local aV = _mc((_tn(aP) or 25) / 100, 0.02, 1)
								for _, aW in _ip({
									"_attack_cooldown",
									"_attackCooldown",
									"MeleeCooldown",
									"SwingCooldown",
								}) do
									if type(_rg(aL, aW)) == "number" then
										local aX = aC:GetOriginalField(aL, aW)
										if type(aX) == "number" and aX < 1e6 then
											aC:SetField(aL, aW, aX * aV)
										end
									end
								end
							else
								aC:RestoreField(aL, "_attack_cooldown")
								aC:RestoreField(aL, "_attackCooldown")
								aC:RestoreField(aL, "MeleeCooldown")
								aC:RestoreField(aL, "SwingCooldown")
							end
							if aQ then
								local aV = _mc((_tn(aR) or 25) / 100, 0.02, 1)
								for _, aW in _ip({
									"_deflect_cooldown",
									"DashCooldown",
									"DeflectCooldown",
									"ScytheDashCooldown",
								}) do
									if type(_rg(aL, aW)) == "number" then
										local aX = aC:GetOriginalField(aL, aW)
										if type(aX) == "number" and aX < 1e6 then
											aC:SetField(aL, aW, aX * aV)
										end
									end
								end
							else
								aC:RestoreField(aL, "_deflect_cooldown")
								aC:RestoreField(aL, "DashCooldown")
								aC:RestoreField(aL, "DeflectCooldown")
								aC:RestoreField(aL, "ScytheDashCooldown")
							end
							if aS then
								local aV = _mc(_tn(aT) or 2.0, 1, 10)
								for _, aW in _ip({ "MeleeRange", "AttackRange", "Range" }) do
									if type(_rg(aL, aW)) == "number" then
										local aX = aC:GetOriginalField(aL, aW)
										if type(aX) == "number" then
											aC:SetField(aL, aW, aX * aV)
										end
									end
								end
							else
								aC:RestoreField(aL, "MeleeRange")
								aC:RestoreField(aL, "AttackRange")
								aC:RestoreField(aL, "Range")
							end
							if aU then
								if _rg(aL, "always_backstab") ~= nil then
									aC:SetField(aL, "always_backstab", _T)
								end
								if _rg(aL, "AlwaysBackstab") ~= nil then
									aC:SetField(aL, "AlwaysBackstab", _T)
								end
								if _rg(aL, "BackstabAngle") ~= nil then
									aC:SetField(aL, "BackstabAngle", 360)
								end
							else
								aC:RestoreField(aL, "always_backstab")
								aC:RestoreField(aL, "AlwaysBackstab")
								aC:RestoreField(aL, "BackstabAngle")
							end
						end
						function aG:PatchFighterStates()
							local im = ar.ItemModifiers
							for aL in _pr(aE.FighterStates) do
								if type(aL) == "table" then
									if im.InfiniteDoubleJumps then
										if _rg(aL, "MaxDoubleJumps") ~= nil then
											aC:SetField(aL, "MaxDoubleJumps", _mx(50, _tn(im.MaxDoubleJumps) or 50))
										end
										if _rg(aL, "DoubleJumpsLeft") ~= nil then
											aL.DoubleJumpsLeft = _mx(50, _tn(im.MaxDoubleJumps) or 50)
										end
									else
										aC:RestoreField(aL, "MaxDoubleJumps")
									end
								end
							end
							if am then
								if im.InfiniteDoubleJumps then
									if am:GetAttribute("MaxDoubleJumps") ~= nil then
										am:SetAttribute("MaxDoubleJumps", _mx(50, _tn(im.MaxDoubleJumps) or 50))
									end
								end
							end
						end
						function aG:TryAlwaysBackstabAlign()
							if not ar.ItemModifiers.AlwaysBackstab then
								return
							end
							local aL = aD:GetEquippedName()
							local aM = aD:GetWeaponSpec(aL)
							if not aM or (aM.Kind ~= "Melee" and not aM.HybridMelee) then
								return
							end
							local _, _, aN = aB:GetLocalCharacter()
							if not aN then
								return
							end
							local aO, aP = nil, 24
							for _, aQ in _ip(ac:GetPlayers()) do
								if aQ ~= am and (not au or au:IsEnemy(aQ)) and (not au or au:IsPlayerAlive(aQ)) then
									local aR = aQ.Character
									local aS = aR and (aR:FindFirstChild("HumanoidRootPart") or aR.PrimaryPart)
									if aS then
										local d = (aS.Position - aN.Position).Magnitude
										if d < aP then
											aP = d
											aO = aS
										end
									end
								end
							end
							if aO and af:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
								local aQ = os.clock()
								if (aQ - aK) >= 0.08 then
									aK = aQ
									local aR = aO.Position - (aO.CFrame.LookVector * 3.2)
									if (aR - aN.Position).Magnitude <= 14 then
										aN.CFrame =
											_CF.lookAt(aN.Position, _vn(aO.Position.X, aN.Position.Y, aO.Position.Z))
									end
								end
							end
						end
						function aG:Step(dt)
							self:PatchFighterStates()
							self:TryAlwaysBackstabAlign()
						end
					end
					do
						local aK = _sm({}, { __mode = "k" })
						local aL = _sm({}, { __mode = "k" })
						local aM = 0
						local aN = {
							"rocket",
							"rpg",
							"arrow",
							"bolt",
							"crossbow",
							"slingshot",
							"pellet",
							"grenade",
							"flare",
							"plasma",
							"exo",
							"dart",
							"dagger",
							"paint",
						}
						local function aO(aP)
							if not aP or not aP:IsA("BasePart") then
								return _F
							end
							local aQ = _slw(aP.Name)
							for _, kw in _ip(aN) do
								if _sfi(aQ, kw, 1, _T) ~= nil then
									return _T
								end
							end
							if aP.Parent and aP.Parent:IsA("Model") then
								local aR = _slw(aP.Parent.Name)
								for _, kw in _ip(aN) do
									if _sfi(aR, kw, 1, _T) ~= nil then
										return _T
									end
								end
							end
							return _F
						end
						function aH:PatchWeaponTable(aP, aQ)
							if type(aP) ~= "table" then
								return
							end
							local im = ar.ItemModifiers
							local aR = (aQ and aQ.Name) or _rg(aP, "Name") or aD:GetEquippedName()
							local aS = im.GrenadeExplodeOn
							if im.GrenadeImpact and aS == "Default" then
								aS = "Impact"
							end
							if im.RemoveGrenadeFuse then
								if type(_rg(aP, "_cook_detonate_delay")) == "number" then
									aC:SetField(aP, "_cook_detonate_delay", 0.001)
								end
								if type(_rg(aP, "FuseTime")) == "number" then
									aC:SetField(aP, "FuseTime", 0.01)
								end
								if type(_rg(aP, "DetonateDelay")) == "number" then
									aC:SetField(aP, "DetonateDelay", 0.01)
								end
								if type(_rg(aP, "_throw_cooldown")) == "number" then
									aC:SetField(aP, "_throw_cooldown", 0.05)
								end
							elseif aS == "Impact" then
								if type(_rg(aP, "_cook_detonate_delay")) == "number" then
									aC:SetField(aP, "_cook_detonate_delay", 0.05)
								end
								if type(_rg(aP, "ExplodeOnImpact")) ~= nil then
									aC:SetField(aP, "ExplodeOnImpact", _T)
								end
							else
								aC:RestoreField(aP, "_cook_detonate_delay")
								aC:RestoreField(aP, "FuseTime")
								aC:RestoreField(aP, "DetonateDelay")
								aC:RestoreField(aP, "_throw_cooldown")
								aC:RestoreField(aP, "ExplodeOnImpact")
							end
							if im.ProjectileSpeedEnabled then
								local aT = _mc(_tn(im.ProjectileSpeedMult) or 2.5, 0.25, 10)
								for _, aU in _ip({
									"BoltVelocityScale",
									"ProjectileSpeed",
									"PlasmaBaseSpeed",
									"Speed",
									"Velocity",
									"LaunchSpeed",
								}) do
									if type(_rg(aP, aU)) == "number" then
										local aV = aC:GetOriginalField(aP, aU)
										if type(aV) == "number" then
											aC:SetField(aP, aU, aV * aT)
										end
									end
								end
							else
								aC:RestoreField(aP, "BoltVelocityScale")
								aC:RestoreField(aP, "ProjectileSpeed")
								aC:RestoreField(aP, "PlasmaBaseSpeed")
								aC:RestoreField(aP, "Speed")
								aC:RestoreField(aP, "Velocity")
								aC:RestoreField(aP, "LaunchSpeed")
							end
							if im.ProjectileGravityEnabled then
								local aT = _mc(_tn(im.ProjectileGravityScale) or 0.0, 0, 2)
								for _, aU in _ip({ "CustomGravity", "Gravity", "Drop", "GravityScale", "BulletDrop" }) do
									if type(_rg(aP, aU)) == "number" then
										local aV = aC:GetOriginalField(aP, aU)
										if type(aV) == "number" then
											aC:SetField(aP, aU, aV * aT)
										end
									end
								end
								if aT <= 0.05 and type(_rg(aP, "UpwardVelocity")) == "number" then
									aC:SetField(aP, "UpwardVelocity", 0)
								end
							else
								aC:RestoreField(aP, "CustomGravity")
								aC:RestoreField(aP, "Gravity")
								aC:RestoreField(aP, "Drop")
								aC:RestoreField(aP, "GravityScale")
								aC:RestoreField(aP, "BulletDrop")
								aC:RestoreField(aP, "UpwardVelocity")
							end
							if im.FastMedkit and (aR == "Medkit" or _rg(aP, "__type") == "Custom") then
								for _, aT in _ip({ "_use_cooldown", "UseCooldown", "HealDuration", "ChannelTime" }) do
									if type(_rg(aP, aT)) == "number" then
										local aU = aC:GetOriginalField(aP, aT)
										if type(aU) == "number" then
											aC:SetField(aP, aT, aU * 0.15)
										end
									end
								end
							else
								aC:RestoreField(aP, "_use_cooldown")
								aC:RestoreField(aP, "UseCooldown")
								aC:RestoreField(aP, "HealDuration")
								aC:RestoreField(aP, "ChannelTime")
							end
							if im.IgnoreWeaponSlowdown then
								for _, aT in _ip({
									"WalkSpeedMultiplier",
									"MoveSpeedMultiplier",
									"Slowdown",
									"AimWalkSpeedMultiplier",
								}) do
									if type(_rg(aP, aT)) == "number" then
										local aU = aC:GetOriginalField(aP, aT)
										if type(aU) == "number" and aU < 1 then
											aC:SetField(aP, aT, 1)
										end
									end
								end
							else
								aC:RestoreField(aP, "WalkSpeedMultiplier")
								aC:RestoreField(aP, "MoveSpeedMultiplier")
								aC:RestoreField(aP, "Slowdown")
								aC:RestoreField(aP, "AimWalkSpeedMultiplier")
							end
						end
						function aH:HandleFlashbangEffects()
							if not ar.ItemModifiers.NoFlashbang then
								return
							end
							local aP = 0
							for _, aQ in _ip(ag:GetChildren()) do
								local aR = _slw(aQ.Name)
								if aQ:IsA("ColorCorrectionEffect") and (aR:find("blind") or aR:find("flash")) then
									if aQ.Enabled then
										aQ.Enabled = _F
										aP += 1
									end
								elseif aQ:IsA("BlurEffect") and (aR:find("blind") or aR:find("flash")) then
									if aQ.Enabled then
										aQ.Enabled = _F
										aP += 1
									end
								end
							end
							local pg = am and am:FindFirstChildOfClass("PlayerGui")
							if pg then
								for _, aQ in _ip(pg:GetDescendants()) do
									if aQ:IsA("GuiObject") and aQ.Name ~= "Flash" then
										local aR = _slw(aQ.Name)
										if aR:find("flashbang") or aR:find("blindeffect") or aR:find("whiteout") then
											if aQ.Visible then
												aC.GuiVis[aQ] = _T
												aQ.Visible = _F
												aP += 1
											end
										end
									end
								end
							end
							for _, aQ in _ip(ak:GetDescendants()) do
								if aQ:IsA("Sound") then
									local aR = _slw(aQ.Name)
									if
										(aR:find("flashbang") or aR:find("tinnitus") or aR:find("ring"))
										and aQ.IsPlaying
									then
										aQ:Stop()
										aP += 1
									end
								end
							end
							if aP > 0 then
								aB.Stats.FlashbangsCleared += aP
							end
						end
						function aH:HandleSmokeAndMolotov()
							local im = ar.ItemModifiers
							if not im.ClearSmokeClouds and not im.CleanMolotovFire then
								return
							end
							for _, aP in _ip(aj:GetDescendants()) do
								if im.ClearSmokeClouds then
									local aQ = _slw(aP.Name)
									if
										aQ:find("smokecloud")
										or aQ == "smoke"
										or (aP.Parent and _slw(aP.Parent.Name):find("smoke"))
									then
										if aP:IsA("ParticleEmitter") then
											aP.Enabled = _F
											aP.Rate = 0
										elseif aP:IsA("BasePart") then
											if not aC.PartProps[aP] then
												aC.PartProps[aP] = { Transparency = aP.Transparency }
											end
											aP.Transparency = _mc(im.SmokeTransparency or 0.85, 0, 1)
										end
									end
								end
								if im.CleanMolotovFire then
									local aQ = _slw(aP.Name)
									if aQ:find("firehitbox") or aQ:find("molotov") then
										if aP:IsA("ParticleEmitter") then
											if aP.Name == "Fire" then
												aP.Acceleration = _vn(0, 10, 0)
											end
											aP.Rate = _mn(aP.Rate, 8)
										elseif aP:IsA("PointLight") or aP:IsA("SurfaceLight") then
											aP.Enabled = _F
										end
									end
								end
							end
						end
						function aH:HandleLiveProjectile(aP)
							local im = ar.ItemModifiers
							if not (im.ProjectileSpeedEnabled or im.ProjectileGravityEnabled) then
								return
							end
							if aK[aP] or not aO(aP) then
								return
							end
							local _, _, aQ = aB:GetLocalCharacter()
							local aR = aj.CurrentCamera
							local aS = (aR and aR.CFrame.Position) or (aQ and aQ.Position)
							if not aS or (aP.Position - aS).Magnitude > 45 then
								return
							end
							aK[aP] = _T
							aB.Stats.ProjectilesModified += 1
							if im.ProjectileSpeedEnabled then
								local aT = _mc(_tn(im.ProjectileSpeedMult) or 2.5, 0.25, 10)
								if aP.AssemblyLinearVelocity.Magnitude > 5 then
									aP.AssemblyLinearVelocity = aP.AssemblyLinearVelocity * aT
								end
								local lv = aP:FindFirstChildOfClass("LinearVelocity")
								if lv then
									lv.VectorVelocity = lv.VectorVelocity * aT
								end
								local bv = aP:FindFirstChildOfClass("BodyVelocity")
								if bv then
									bv.Velocity = bv.Velocity * aT
								end
							end
							if im.ProjectileGravityEnabled then
								local aT = _mc(_tn(im.ProjectileGravityScale) or 0, 0, 2)
								if aT < 1 then
									local aU = aP:FindFirstChildOfClass("Attachment") or _iw("Attachment", aP)
									local aV = aP:FindFirstChild("KatalystHubAntiGravity") or _iw("VectorForce")
									aV.Name = "KatalystHubAntiGravity"
									aV.Attachment0 = aU
									aV.RelativeTo = Enum.ActuatorRelativeTo.World
									aV.ApplyAtCenterOfMass = _T
									aV.Force = _vn(0, aP:GetMass() * aj.Gravity * (1 - aT), 0)
									aV.Parent = aP
								end
							end
						end
						function aH:UpdateSubspaceTripmines()
							local im = ar.ItemModifiers
							local aP = im.SubspaceAutoTrigger or (ar.Automation and ar.Automation.SubspaceTripmines)
							local aQ = im.SubspaceEsp
							if not aP and not aQ then
								for aR, hl in _pr(aL) do
									if hl and hl.Parent then
										hl:Destroy()
									end
									aL[aR] = nil
								end
								return
							end
							local aR = {}
							_pc(function()
								for _, aS in _ip(al:GetTagged("SubspaceTripmine")) do
									_tin(aR, aS)
								end
							end)
							for _, aS in _ip(aj:GetDescendants()) do
								if aS.Name:lower():find("subspace") and (aS:IsA("BasePart") or aS:IsA("Model")) then
									_tin(aR, aS)
								end
							end
							local _, _, aS = aB:GetLocalCharacter()
							local aT = os.clock()
							for _, aU in _ip(aR) do
								local aV = aU:IsA("BasePart") and aU
									or (aU:IsA("Model") and (aU.PrimaryPart or aU:FindFirstChildWhichIsA("BasePart")))
								if aV and aV.Parent then
									if aQ then
										if not aL[aU] or not aL[aU].Parent then
											local hl = _iw("Highlight")
											hl.Name = "KatalystHubTripmineESP"
											hl.FillColor = _cr(255, 65, 210)
											hl.OutlineColor = _cn(1, 1, 1)
											hl.FillTransparency = 0.35
											hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
											hl.Parent = aU
											aL[aU] = hl
										end
									elseif aL[aU] then
										aL[aU]:Destroy()
										aL[aU] = nil
									end
									if aP and aS and aB.HasFireTouch and (aT - aM) >= 0.12 then
										local aW = (aV.Position - aS.Position).Magnitude
										if aW <= 40 then
											aM = aT
											_pc(aB.HasFireTouch, aS, aV, 0)
											_pc(aB.HasFireTouch, aS, aV, 1)
											aB.Stats.TripminesTriggered += 1
										end
									end
								end
							end
						end
						function aH:IsEnemyProtected(aP)
							if not aP then
								return _F, _F
							end
							local aQ = aP.Character
							local aR = au and au:IsShielded(aP, aQ) or _F
							local aS = au and au:IsDeflecting(aP, aQ) or _F
							if not aR and aQ then
								for _, ch in _ip(aQ:GetChildren()) do
									if ch.Name == "Riot Shield" or ch:GetAttribute("RiotShield") then
										aR = _T
										break
									end
								end
							end
							local aT = aD:GetEquippedName()
							if aR and aD.ShieldBypassWeapons[aT] then
								aR = _F
							end
							if aS and aD.DeflectBypassWeapons[aT] then
								aS = _F
							end
							return aR, aS
						end
						function aH:StepSlow()
							self:HandleFlashbangEffects()
							self:HandleSmokeAndMolotov()
							self:UpdateSubspaceTripmines()
						end
					end
					do
						aI.ShakePatched = _F
						function aI:ApplyCameraShakeDisabler()
							local aK = ar.ItemModifiers.NoCameraShake
							if aK and not self.ShakePatched then
								self.ShakePatched = _T
								if aB.HasGetGC and aB.HasGetConstants and aB.HasSetConstant then
									local aL, aM = _pc(aB.HasGetGC, _F)
									if aL and type(aM) == "table" then
										for _, fn in _ip(aM) do
											if type(fn) == "function" then
												local aN, aO = _pc(aB.HasGetConstants, fn)
												if aN and type(aO) == "table" then
													for aP, c in _pr(aO) do
														if c == "_camera_shaker" then
															aC:PatchConstant(
																fn,
																aP,
																"_camera_shaker",
																"_camera_shaker\0mrrp"
															)
														end
													end
												end
											end
										end
									end
								end
								local aL = au and au:GetModule("CameraController")
								if type(aL) == "table" then
									for _, aM in _ip({ "Shake", "ShakeOnce" }) do
										if type(_rg(aL, aM)) == "function" then
											aC:HookFunction("Cam_" .. aM, aL, aM, function(aN)
												return function(...)
													if not aq.Unloaded and ar.ItemModifiers.NoCameraShake then
														return nil
													end
													return aN(...)
												end
											end)
										end
									end
								end
							elseif not aK and self.ShakePatched then
								self.ShakePatched = _F
								aC:RestoreConstants("_camera_shaker")
							end
						end
						function aI:ApplyCameraSwayAndTracers()
							local aK = au and au:GetModule("CameraController")
							if type(aK) == "table" and type(_rg(aK, "GetCameraSway")) == "function" then
								aC:HookFunction("Cam_GetCameraSway", aK, "GetCameraSway", function(aL)
									return function(...)
										if not aq.Unloaded and ar.ItemModifiers.NoCameraSway then
											return _CF.identity
										end
										return aL(...)
									end
								end)
							end
							local aL = aE.ClientViewModelProto or (au and au:GetModule("ClientViewModel"))
							if type(aL) == "table" and type(_rg(aL, "MuzzleFlash")) == "function" then
								aC:HookFunction("VM_MuzzleFlash", aL, "MuzzleFlash", function(aM)
									return function(...)
										if
											not aq.Unloaded
											and ar.VisualCleaners
											and ar.VisualCleaners.HideMuzzleFlash
										then
											return nil
										end
										return aM(...)
									end
								end)
							end
							if
								ar.ItemModifiers.NoGunTracers
								and aB.HasGetGC
								and aB.HasGetConstants
								and aB.HasSetConstant
							then
								local aM, aN = _pc(aB.HasGetGC, _F)
								if aM and type(aN) == "table" then
									for _, fn in _ip(aN) do
										if type(fn) == "function" then
											local aO, aP = _pc(aB.HasGetConstants, fn)
											if aO and type(aP) == "table" then
												for aQ, c in _pr(aP) do
													if c == "_Tracers" then
														aC:PatchConstant(fn, aQ, "_Tracers", "_Tracers\0NoGunTracers")
													end
												end
											end
										end
									end
								end
							elseif not ar.ItemModifiers.NoGunTracers then
								aC:RestoreConstants("_Tracers")
							end
						end
						function aI:StepMotionAndAnimations()
							local im = ar.ItemModifiers
							if im.NoMotion then
								for aK, aL in _pr(aE.SpringTables) do
									if
										aL == "_bobbing_speed_spring"
										or aL == "_equip_spring"
										or aL == "_jump_spring"
										or aL == "_tilt_spring"
									then
										_pc(function()
											if type(_rg(aK, "Target")) == "number" then
												aK.Target = 0
											end
											if type(_rg(aK, "t")) == "number" then
												aK.t = 0
											end
											if type(_rg(aK, "Velocity")) == "number" then
												aK.Velocity = 0
											end
											if type(_rg(aK, "v")) == "number" then
												aK.v = 0
											end
											if type(_rg(aK, "Position")) == "number" then
												aK.Position = 0
											end
											if type(_rg(aK, "p")) == "number" then
												aK.p = 0
											end
										end)
									end
								end
							end
							if
								im.NoMotion
								or im.NoShootAnimation
								or im.NoSprintAnimation
								or im.NoEquipAnimation
								or im.NoReloadAnimation
							then
								local _, aK = aB:GetLocalCharacter()
								local aL = aK and aK:FindFirstChildOfClass("Animator")
								if aL then
									for _, aM in _ip(aL:GetPlayingAnimationTracks()) do
										local aN = (aM.Animation and aM.Animation.Name) or aM.Name or ""
										local aO = _slw(aN)
										local aP = im.NoMotion
											or (im.NoShootAnimation and (_sfi(aN, "Shoot", 1, _T) ~= nil or aN == "QuickShot"))
											or (im.NoSprintAnimation and _sfi(aO, "sprint", 1, _T) ~= nil)
											or (im.NoEquipAnimation and _sfi(aO, "equip", 1, _T) ~= nil)
											or (im.NoReloadAnimation and _sfi(aN, "Reload", 1, _T) ~= nil)
										if aP then
											_pc(function()
												aM:Stop(0)
											end)
										end
									end
								end
							end
						end
					end
					do
						local aK = {
							["Quake Hitsound"] = "rbxassetid://187712111",
							["Bell"] = "rbxassetid://160432334",
							["Rust"] = "rbxassetid://5043539486",
							["Skeet"] = "rbxassetid://5447626464",
							["Neverlose"] = "rbxassetid://8726881116",
							["Fatality Original"] = "rbxassetid://6534948092",
							["Bameware"] = "rbxassetid://3124331820",
							["Gamesense"] = "rbxassetid://4817809188",
						}
						local aL = {
							Ghost = Enum.Material.ForceField,
							Flat = Enum.Material.Neon,
							Foil = Enum.Material.Foil,
							Glass = Enum.Material.Glass,
							SmoothPlastic = Enum.Material.SmoothPlastic,
						}
						local aM = _sm({}, { __mode = "k" })
						local aN = _sm({}, { __mode = "k" })
						local aO = _sm({}, { __mode = "k" })
						local aP = "KatalystHub/Rivals/sfx_sounds.json"
						function aJ:GetPresetNames()
							local aQ = {}
							for k in _pr(aK) do
								_tin(aQ, k)
							end
							for k in _pr(aB.CustomSounds) do
								if not aK[k] then
									_tin(aQ, k)
								end
							end
							table.sort(aQ)
							return aQ
						end
						function aJ:NormalizeSoundId(aQ)
							if type(aQ) ~= "string" then
								return nil
							end
							local aR = aQ:match("^%s*(.-)%s*$") or ""
							if aR == "" then
								return nil
							end
							if aR:match("^%d+$") then
								return "rbxassetid://" .. aR
							end
							if aR:match("^rbxassetid://") or aR:match("^rbxasset://") then
								return aR
							end
							if aB.CustomSounds[aR] then
								return aB.CustomSounds[aR]
							end
							return aR
						end
						function aJ:LoadCustomSounds()
							if not (aB.HasIsFile and aB.HasReadFile) then
								return
							end
							local aQ, aR = _pc(aB.HasIsFile, aP)
							if not aQ or not aR then
								return
							end
							local aS, aT = _pc(aB.HasReadFile, aP)
							if aS and type(aT) == "string" and aT ~= "" then
								local aU, aV = _pc(ai.JSONDecode, ai, aT)
								if aU and type(aV) == "table" then
									for aW, id in _pr(aV) do
										if type(aW) == "string" and type(id) == "string" then
											aB.CustomSounds[aW] = id
										end
									end
								end
							end
						end
						function aJ:SaveCustomSounds()
							if not aB.HasWriteFile then
								return
							end
							_pc(function()
								if aB.HasIsFolder and aB.HasMakeFolder then
									if not aB.HasIsFolder("KatalystHub") then
										aB.HasMakeFolder("KatalystHub")
									end
									if not aB.HasIsFolder("KatalystHub/Rivals") then
										aB.HasMakeFolder("KatalystHub/Rivals")
									end
								end
								aB.HasWriteFile(aP, ai:JSONEncode(aB.CustomSounds))
							end)
						end
						function aJ:AddCustomSound(aQ, aR)
							local aS = type(aQ) == "string" and (aQ:match("^%s*(.-)%s*$") or "") or ""
							if aS == "" then
								if an then
									an:Notify({
										Title = "Custom Sound",
										Description = "Sound name cannot be empty.",
										Type = "Warning",
										Time = 2.5,
									})
								end
								return _F
							end
							local aT = self:NormalizeSoundId(aR)
							if not aT then
								if an then
									an:Notify({
										Title = "Custom Sound",
										Description = "Enter a valid asset ID or rbxassetid:// URL.",
										Type = "Warning",
										Time = 2.5,
									})
								end
								return _F
							end
							aB.CustomSounds[aS] = aT
							self:SaveCustomSounds()
							if an then
								an:Notify({
									Title = "Custom Sound",
									Description = ("Saved '%s'"):format(aS),
									Type = "Success",
									Time = 2.5,
								})
							end
							return _T
						end
						function aJ:RemoveCustomSound(aQ)
							if type(aQ) ~= "string" or aQ == "" then
								return _F
							end
							if aB.CustomSounds[aQ] then
								aB.CustomSounds[aQ] = nil
								self:SaveCustomSounds()
								if an then
									an:Notify({
										Title = "Custom Sound",
										Description = ("Removed '%s'"):format(aQ),
										Type = "Info",
										Time = 2,
									})
								end
								return _T
							end
							return _F
						end
						function aJ:ResolveSoundId(aQ, aR)
							local aS = self:NormalizeSoundId(aR)
							if aS then
								return aS
							end
							if type(aQ) == "string" then
								if aB.CustomSounds[aQ] then
									return aB.CustomSounds[aQ]
								end
								if aK[aQ] then
									return aK[aQ]
								end
								if at.HitSounds and at.HitSounds[aQ] then
									return at.HitSounds[aQ]
								end
							end
							return aK["Quake Hitsound"]
						end
						function aJ:PlaySound(aQ, aR, aS)
							if not aQ or aQ == "" then
								return
							end
							_pc(function()
								local s = _iw("Sound")
								s.SoundId = aQ
								s.Volume = _mc(_tn(aR) or 1, 0, 5)
								s.PlaybackSpeed = _mc(_tn(aS) or 1, 0.25, 3)
								s.Parent = ak
								s:Play()
								_tkd(3.5, function()
									if s and s.Parent then
										s:Destroy()
									end
								end)
							end)
						end
						function aJ:FormatTemplate(aQ, aR, aS, aT)
							local aU = (aR and aR.Name) or "Target"
							local aV = (aR and (aR:GetAttribute("DisplayedName") or aR.DisplayName)) or aU
							return _ts(aQ or "")
								:gsub("%%DNAME%%", aV)
								:gsub("%%NAME%%", aU)
								:gsub("%%DMG%%", _ts(_mf((_tn(aS) or 0) + 0.5)))
								:gsub("%%PART%%", _ts(aT or "Body"))
						end
						function aJ:ApplyChams(aQ, aR, aS, aT, aU)
							if not aQ or not aQ.Parent then
								return
							end
							local aV = _mx(0.15, _tn(aT) or 0.6)
							local aW = _mc(_tn(aS) or 0.35, 0, 1)
							local aX = aR or _cr(255, 80, 80)
							local hl = _iw("Highlight")
							hl.Name = "KatalystHubExtFeedbackCham"
							hl.FillColor = aX
							hl.OutlineColor = _cn(1, 1, 1)
							hl.FillTransparency = aW
							hl.OutlineTransparency = 0.2
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.Parent = aQ
							ah:Create(hl, _tw(aV), { FillTransparency = 1, OutlineTransparency = 1 }):Play()
							local aY = aL[aU]
							local aZ = {}
							if aY then
								for _, a2 in _ip(aQ:GetDescendants()) do
									if a2:IsA("BasePart") and a2.Name ~= "HumanoidRootPart" then
										aZ[a2] = { Material = a2.Material, Color = a2.Color }
										a2.Material = aY
										a2.Color = aX
									end
								end
							end
							_tkd(aV + 0.05, function()
								if hl and hl.Parent then
									hl:Destroy()
								end
								for a2, a3 in _pr(aZ) do
									if a2 and a2.Parent then
										_pc(function()
											a2.Material = a3.Material
											a2.Color = a3.Color
										end)
									end
								end
							end)
						end
						function aJ:TriggerFlash(aQ, aR)
							local pg = am and am:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return
							end
							local aS = pg:FindFirstChild("KatalystHubExtFlashGui")
							if not aS then
								aS = aB.AddInst(_iw("ScreenGui"))
								aS.Name = "KatalystHubExtFlashGui"
								aS.IgnoreGuiInset = _T
								aS.ResetOnSpawn = _F
								aS.DisplayOrder = 100
								aS.Parent = pg
							end
							local aT = aS:FindFirstChild("Flash") or _iw("Frame")
							aT.Name = "Flash"
							aT.Size = _us(1, 1)
							aT.BorderSizePixel = 0
							aT.BackgroundColor3 = aQ or _cn(1, 1, 1)
							aT.BackgroundTransparency = 0.62
							aT.Parent = aS
							ah:Create(aT, _tw(_mx(0.08, _tn(aR) or 0.2)), { BackgroundTransparency = 1 }):Play()
						end
						function aJ:OnHit(aQ, aR, aS, aT)
							local aU = os.clock()
							if aQ then
								local aV = aM[aQ]
								if aV and (aU - aV) < 0.06 then
									return
								end
								aM[aQ] = aU
							end
							aB.Stats.HitsObserved += 1
							local ph = ar.PlayerHit
							if ph.SoundEnabled then
								if ph.SeparateHeadBody then
									if aT or aS == "Head" then
										local id = self:ResolveSoundId(ph.HeadSoundPreset, ph.HeadCustomId)
										self:PlaySound(id, ph.HeadVolume, ph.HeadPitch)
									else
										local id = self:ResolveSoundId(ph.BodySoundPreset, ph.BodyCustomId)
										self:PlaySound(id, ph.BodyVolume, ph.BodyPitch)
									end
								else
									local id = self:ResolveSoundId(ph.SoundPreset, ph.CustomSoundId)
									self:PlaySound(id, ph.Volume, ph.Pitch)
								end
							end
							if ph.NotifyEnabled and an then
								an:Notify({
									Title = aT and "Headshot" or "Hit",
									Description = self:FormatTemplate(ph.NotifyTemplate, aQ, aR, aS),
									Type = "Info",
									Time = 2,
								})
							end
							if ph.ChamsEnabled and aQ and aQ.Character then
								self:ApplyChams(
									aQ.Character,
									ph.ChamsColor,
									ph.ChamsTransparency,
									ph.ChamsDuration,
									ph.ChamsMaterial
								)
							end
							if ph.FlashEnabled then
								self:TriggerFlash(ph.FlashColor, ph.FlashDuration)
							end
						end
						function aJ:OnElimination(aQ, aR)
							local aS = os.clock()
							if aQ then
								local aT = aN[aQ]
								if aT and (aS - aT) < 0.25 then
									return
								end
								aN[aQ] = aS
							end
							aB.Stats.EliminationsObserved += 1
							local pe = ar.PlayerElimination
							if pe.SoundEnabled then
								local id = self:ResolveSoundId(pe.SoundPreset, pe.CustomSoundId)
								self:PlaySound(id, pe.Volume, pe.Pitch)
							end
							if pe.NotifyEnabled and an then
								an:Notify({
									Title = aR and "Finisher" or "Eliminated",
									Description = self:FormatTemplate(
										pe.NotifyTemplate,
										aQ,
										0,
										aR and "Finisher" or "Elim"
									),
									Type = "Success",
									Time = 2.5,
								})
							end
							if pe.ChamsEnabled and aQ and aQ.Character then
								self:ApplyChams(
									aQ.Character,
									pe.ChamsColor,
									pe.ChamsTransparency,
									pe.ChamsDuration,
									pe.ChamsMaterial
								)
							end
							if pe.KillFlashEnabled then
								self:TriggerFlash(pe.KillFlashColor, pe.KillFlashDuration)
							end
						end
						function aJ:SyncHooks()
							local ci = aE.ClientItemProto or (au and au:GetModule("ClientItem"))
							if type(ci) == "table" then
								if type(_rg(ci, "CreateSpectatorSound")) == "function" then
									aC:HookFunction(
										"ClientItem_CreateSpectatorSound",
										ci,
										"CreateSpectatorSound",
										function(aQ)
											return function(...)
												if not aq.Unloaded and ar.PlayerHit.DisableGameSound then
													return nil
												end
												return aQ(...)
											end
										end
									)
								end
								if type(_rg(ci, "PlayHitmarkerSound")) == "function" then
									aC:HookFunction(
										"ClientItem_PlayHitmarkerSound",
										ci,
										"PlayHitmarkerSound",
										function(aQ)
											return function(...)
												if not aq.Unloaded and ar.PlayerHit.DisableGameSound then
													return nil
												end
												return aQ(...)
											end
										end
									)
								end
							end
							if type(aw) == "table" then
								if type(_rg(aw, "OnDamageObserved")) == "function" then
									aC:HookFunction("Combat_OnDamageObserved", aw, "OnDamageObserved", function(aQ)
										return function(aR, aS, aT, aU)
											if not aq.Unloaded then
												aJ:OnHit(aS, aT, aU, aU == "Head")
												return
											end
											return aQ(aR, aS, aT, aU)
										end
									end)
								end
								if type(_rg(aw, "OnEliminationObserved")) == "function" then
									aC:HookFunction(
										"Combat_OnEliminationObserved",
										aw,
										"OnEliminationObserved",
										function(aQ)
											return function(aR, aS)
												if not aq.Unloaded then
													aJ:OnElimination(aS, _F)
													return
												end
												return aQ(aR, aS)
											end
										end
									)
								end
							end
							local aQ = ad:FindFirstChild("Remotes")
							if aQ then
								for _, aR in _ip(aQ:GetDescendants()) do
									if aR:IsA("RemoteEvent") and not aO[aR] then
										local aS = _slw(aR.Name)
										if
											aS:find("effect")
											or aS:find("replicate")
											or aS:find("damage")
											or aS:find("eliminat")
											or aS:find("finisher")
										then
											aO[aR] = _T
											aB.AddConn(aR.OnClientEvent:Connect(function(aT, ...)
												if aq.Unloaded or type(aT) ~= "table" then
													return
												end
												local aU = _rg(aT, "EnumName")
												local aV = _rg(aT, "Args")
												if aU == "DamageNumberEffect" and type(aV) == "table" then
													local aW = aV[1]
													local aX = _tn(aV[2]) or 0
													local aY = aV[3] == _T
													local aZ = _tf(aW) == "Instance"
														and (aW:FindFirstAncestorOfClass("Model") or aW.Parent)
													local a2 = aZ and ac:GetPlayerFromCharacter(aZ)
													if a2 and a2 ~= am then
														aJ:OnHit(a2, aX, aY and "Head" or "Body", aY)
													end
												elseif
													(aU == "EliminationEffect" or aU == "FinisherEffect")
													and type(aV) == "table"
												then
													local aW = aV[1] or aV[3]
													local aX = nil
													if _tf(aW) == "Instance" then
														if aW:IsA("Player") then
															aX = aW
														elseif aW:IsA("Model") then
															aX = ac:GetPlayerFromCharacter(aW)
														end
													end
													if aX and aX ~= am then
														aJ:OnElimination(aX, aU == "FinisherEffect")
													end
												end
											end))
										end
									end
								end
							end
						end
					end
					do
						function aB:ApplyAll()
							if aq.Unloaded then
								return
							end
							aE:ScanModules()
							aE:ScanGC(_F)
							for aK, aL in _pr(aE.WeaponTables) do
								if type(aK) == "table" then
									aF:PatchWeaponTable(aK, aL)
									aG:PatchTable(aK, aL)
									aH:PatchWeaponTable(aK, aL)
								end
							end
							aF:InstallHooks()
							aG:PatchFighterStates()
							aI:ApplyCameraShakeDisabler()
							aI:ApplyCameraSwayAndTracers()
							aJ:SyncHooks()
							if av and type(av.ApplyItemModifiers) == "function" then
								aB.CallSafe("Bootstrap:ApplyItemModifiers", function()
									av:ApplyItemModifiers()
								end)
							end
						end
						function aB:RestoreAll()
							aC:RestoreAll()
							if av and type(av.RestoreWeaponFields) == "function" then
								_pc(function()
									av:RestoreWeaponFields()
								end)
							end
							local pg = am and am:FindFirstChildOfClass("PlayerGui")
							local aK = pg and pg:FindFirstChild("KatalystHubExtFlashGui")
							if aK then
								_pc(function()
									aK:Destroy()
								end)
							end
							for _, aL in _ip(aj:GetDescendants()) do
								if
									aL.Name == "KatalystHubTripmineESP"
									or aL.Name == "KatalystHubAntiGravity"
									or aL.Name == "KatalystHubExtFeedbackCham"
								then
									_pc(function()
										aL:Destroy()
									end)
								end
							end
							for _, aL in _ip(aB.ActiveConnections) do
								if aL and aL.Disconnect then
									_pc(function()
										aL:Disconnect()
									end)
								end
							end
							table.clear(aB.ActiveConnections)
						end
						function aB:DumpEquippedStats()
							aE:ScanGC(_T)
							local aK, aL = aD:GetEquippedName()
							local aM = aD:GetWeaponSpec(aK)
							local aN = 0
							for _, aO in _pr(aE.WeaponTables) do
								if aO and aO.Name == aK then
									aN += 1
								end
							end
							local aO = _sf(
								"Equipped: %s (%s) | GC Tables: %d (Matched: %d) | Patched: %d",
								_ts(aK),
								aM and aM.Kind or (aL and aL.ClassName or "Unknown"),
								aB.Stats.WeaponTablesFound,
								aN,
								aB.Stats.FieldsPatched
							)
							if an then
								an:Notify({ Title = "Weapon Diagnostics", Description = aO, Type = "Info", Time = 5 })
							end
							return {
								Equipped = aK,
								Spec = aM,
								WeaponTablesFound = aB.Stats.WeaponTablesFound,
								MatchedTables = aN,
								FieldsPatched = aB.Stats.FieldsPatched,
								SpringsClamped = aB.Stats.SpringsClamped,
								ProjectilesModified = aB.Stats.ProjectilesModified,
								TripminesTriggered = aB.Stats.TripminesTriggered,
								FlashbangsCleared = aB.Stats.FlashbangsCleared,
							}
						end
					end
					do
						local function aK(aL)
							if not an then
								return _F
							end
							local aM = an.Options
							local aN = an.Toggles
							return (aM == nil or aM[aL] == nil) and (aN == nil or aN[aL] == nil)
						end
						local function aL(gb, aM, aN)
							if gb and aK(aM) then
								return gb:AddToggle(aM, aN)
							end
							return an and an.Options and an.Options[aM]
						end
						local function aM(gb, aN, aO)
							if gb and aK(aN) then
								return gb:AddSlider(aN, aO)
							end
							return an and an.Options and an.Options[aN]
						end
						local function aN(gb, aO, aP)
							if gb and aK(aO) then
								return gb:AddDropdown(aO, aP)
							end
							return an and an.Options and an.Options[aO]
						end
						local function aO(gb, aP, aQ)
							if gb and aK(aP) then
								return gb:AddInput(aP, aQ)
							end
							return an and an.Options and an.Options[aP]
						end
						local function aP(gb, aQ, aR)
							if gb and aK(aQ) then
								return gb:AddColorPicker(aQ, aR)
							end
							return an and an.Options and an.Options[aQ]
						end
						local function aQ(aR, aS)
							local aT = an and an.Options and an.Options[aR]
							if type(aT) == "table" and type(aT.OnChanged) == "function" then
								aT:OnChanged(aS)
							end
						end
						function UI:BuildAndBind()
							if not an then
								return
							end
							local aR = {
								"ModNoSpread",
								"ModRecoil",
								"ModRecoilVal",
								"ModFireCD",
								"ModFireCDVal",
								"ModAimCD",
								"ModAimCDVal",
								"ModAuto",
								"ModMeleeRange",
								"ModMeleeRangeVal",
								"ModNoMotion",
								"ModNoShake",
								"ModNoSway",
								"ModNoShootAnim",
								"ModNoSprintAnim",
								"ModNoEquipAnim",
								"ModNoReloadAnim",
								"ModInfDoubleJump",
								"ModGrenadeFuse",
							}
							for _, aS in _ip(aR) do
								aQ(aS, function()
									aB:ApplyAll()
								end)
							end
							local aS = ap.TabMods
							if aS and type(aS.AddGroupbox) == "function" then
								local aT = aS:AddGroupbox("Reload, Equip & Ammo", "repeat")
								aL(aT, "ModInstReload", {
									Text = "Instant Reload",
									Default = ar.ItemModifiers.InstantReload,
									Callback = function(v)
										ar.ItemModifiers.InstantReload = v
										aB:ApplyAll()
									end,
								})
								aM(aT, "ModReloadSpd", {
									Text = "Reload Cooldown",
									Min = 1,
									Max = 100,
									Default = ar.ItemModifiers.ReloadSpeed,
									Suffix = "%",
									Callback = function(v)
										ar.ItemModifiers.ReloadSpeed = v
										aB:ApplyAll()
									end,
								})
								aL(aT, "ModAutoReload", {
									Text = "Auto Reload On Empty",
									Default = ar.ItemModifiers.AutoReloadOnEmpty,
									Callback = function(v)
										ar.ItemModifiers.AutoReloadOnEmpty = v
									end,
								})
								aL(aT, "ModInstEquip", {
									Text = "Instant Equip",
									Default = ar.ItemModifiers.InstantEquip,
									Callback = function(v)
										ar.ItemModifiers.InstantEquip = v
										aB:ApplyAll()
									end,
								})
								aM(aT, "ModEquipSpd", {
									Text = "Equip Cooldown",
									Min = 1,
									Max = 100,
									Default = ar.ItemModifiers.EquipSpeed,
									Suffix = "%",
									Callback = function(v)
										ar.ItemModifiers.EquipSpeed = v
										aB:ApplyAll()
									end,
								})
								aL(aT, "ModInfAmmo", {
									Text = "Infinite Ammo (Client)",
									Default = ar.ItemModifiers.InfiniteAmmo,
									Callback = function(v)
										ar.ItemModifiers.InfiniteAmmo = v
										aB:ApplyAll()
									end,
								})
								aL(aT, "ModAutoFireSemi", {
									Text = "Auto-Fire Semi Weapons",
									Default = ar.ItemModifiers.AutoFireSemi,
									Callback = function(v)
										ar.ItemModifiers.AutoFireSemi = v
									end,
								})
								aL(aT, "ModNoSpinup", {
									Text = "No Minigun Spinup Delay",
									Default = ar.ItemModifiers.NoSpinupDelay,
									Callback = function(v)
										ar.ItemModifiers.NoSpinupDelay = v
										aB:ApplyAll()
									end,
								})
								aL(aT, "ModNoSlowdown", {
									Text = "Ignore Weapon Slowdown",
									Default = ar.ItemModifiers.IgnoreWeaponSlowdown,
									Callback = function(v)
										ar.ItemModifiers.IgnoreWeaponSlowdown = v
										aB:ApplyAll()
									end,
								})
								aL(aT, "ModNoGunTracers", {
									Text = "Disable Game Gun Tracers",
									Default = ar.ItemModifiers.NoGunTracers,
									Callback = function(v)
										ar.ItemModifiers.NoGunTracers = v
										aI:ApplyCameraSwayAndTracers()
									end,
								})
								local aU = aS:AddGroupbox("Melee, Dash & Mobility", "swords")
								aL(aU, "ModMeleeCD", {
									Text = "Modify Melee Cooldown",
									Default = ar.ItemModifiers.MeleeCooldownEnabled,
									Callback = function(v)
										ar.ItemModifiers.MeleeCooldownEnabled = v
										aB:ApplyAll()
									end,
								})
								aM(aU, "ModMeleeCDVal", {
									Text = "Melee Cooldown",
									Min = 5,
									Max = 100,
									Default = ar.ItemModifiers.MeleeCooldown,
									Suffix = "%",
									Callback = function(v)
										ar.ItemModifiers.MeleeCooldown = v
										aB:ApplyAll()
									end,
								})
								aL(aU, "ModDashCD", {
									Text = "Modify Dash / Deflect Cooldown",
									Default = ar.ItemModifiers.DashCooldownEnabled,
									Callback = function(v)
										ar.ItemModifiers.DashCooldownEnabled = v
										aB:ApplyAll()
									end,
								})
								aM(aU, "ModDashCDVal", {
									Text = "Dash Cooldown",
									Min = 5,
									Max = 100,
									Default = ar.ItemModifiers.DashCooldown,
									Suffix = "%",
									Callback = function(v)
										ar.ItemModifiers.DashCooldown = v
										aB:ApplyAll()
									end,
								})
								aL(aU, "ModAlwaysBackstab", {
									Text = "Always Backstab",
									Default = ar.ItemModifiers.AlwaysBackstab,
									Callback = function(v)
										ar.ItemModifiers.AlwaysBackstab = v
										aB:ApplyAll()
									end,
								})
								aL(aU, "ModAimSpeedEn", {
									Text = "Aim Speed Override",
									Default = ar.ItemModifiers.AimSpeedEnabled,
									Callback = function(v)
										ar.ItemModifiers.AimSpeedEnabled = v
										aB:ApplyAll()
									end,
								})
								aM(aU, "ModAimSpeedVal", {
									Text = "Aim Speed",
									Min = 50,
									Max = 500,
									Default = ar.ItemModifiers.AimSpeed,
									Suffix = "%",
									Callback = function(v)
										ar.ItemModifiers.AimSpeed = v
										aB:ApplyAll()
									end,
								})
								aM(aU, "ModMaxDoubleJumps", {
									Text = "Max Double Jumps",
									Min = 2,
									Max = 200,
									Default = ar.ItemModifiers.MaxDoubleJumps,
									Callback = function(v)
										ar.ItemModifiers.MaxDoubleJumps = v
										aG:PatchFighterStates()
									end,
								})
								local aV = aS:AddGroupbox("Grenades, Projectiles & Utilities", "flame")
								aN(aV, "ModGrenadeMode", {
									Text = "Grenade Explode Mode",
									Values = { "Default", "Impact", "Instant" },
									Default = ar.ItemModifiers.GrenadeExplodeOn,
									Callback = function(v)
										ar.ItemModifiers.GrenadeExplodeOn = v
										ar.ItemModifiers.GrenadeImpact = (v == "Impact")
										aB:ApplyAll()
									end,
								})
								aL(aV, "ModRemoveFuse", {
									Text = "Remove Grenade Fuse",
									Default = ar.ItemModifiers.RemoveGrenadeFuse,
									Callback = function(v)
										ar.ItemModifiers.RemoveGrenadeFuse = v
										aB:ApplyAll()
									end,
								})
								aL(aV, "ModProjSpeedEn", {
									Text = "Projectile Speed Override",
									Default = ar.ItemModifiers.ProjectileSpeedEnabled,
									Callback = function(v)
										ar.ItemModifiers.ProjectileSpeedEnabled = v
										aB:ApplyAll()
									end,
								})
								aM(aV, "ModProjSpeedMult", {
									Text = "Projectile Speed Mult",
									Min = 0.5,
									Max = 6,
									Decimals = 1,
									Default = ar.ItemModifiers.ProjectileSpeedMult,
									Suffix = "x",
									Callback = function(v)
										ar.ItemModifiers.ProjectileSpeedMult = v
										aB:ApplyAll()
									end,
								})
								aL(aV, "ModProjGravEn", {
									Text = "Projectile Drop / Gravity Scale",
									Default = ar.ItemModifiers.ProjectileGravityEnabled,
									Callback = function(v)
										ar.ItemModifiers.ProjectileGravityEnabled = v
										aB:ApplyAll()
									end,
								})
								aM(aV, "ModProjGravScale", {
									Text = "Gravity Scale (0 = No Drop)",
									Min = 0,
									Max = 2,
									Decimals = 2,
									Default = ar.ItemModifiers.ProjectileGravityScale,
									Suffix = "x",
									Callback = function(v)
										ar.ItemModifiers.ProjectileGravityScale = v
										aB:ApplyAll()
									end,
								})
								aL(aV, "ModNoFlashbang", {
									Text = "No Flashbang Blindness",
									Default = ar.ItemModifiers.NoFlashbang,
									Callback = function(v)
										ar.ItemModifiers.NoFlashbang = v
										aH:HandleFlashbangEffects()
									end,
								})
								aL(aV, "ModClearSmoke", {
									Text = "Clear Smoke Clouds",
									Default = ar.ItemModifiers.ClearSmokeClouds,
									Callback = function(v)
										ar.ItemModifiers.ClearSmokeClouds = v
										aH:HandleSmokeAndMolotov()
									end,
								})
								aM(aV, "ModSmokeTrans", {
									Text = "Smoke Transparency",
									Min = 0,
									Max = 1,
									Decimals = 2,
									Default = ar.ItemModifiers.SmokeTransparency,
									Callback = function(v)
										ar.ItemModifiers.SmokeTransparency = v
									end,
								})
								aL(aV, "ModCleanMolotov", {
									Text = "Clean Molotov Fire",
									Default = ar.ItemModifiers.CleanMolotovFire,
									Callback = function(v)
										ar.ItemModifiers.CleanMolotovFire = v
										aH:HandleSmokeAndMolotov()
									end,
								})
								aL(aV, "ModFastMedkit", {
									Text = "Fast Medkit / Utility",
									Default = ar.ItemModifiers.FastMedkit,
									Callback = function(v)
										ar.ItemModifiers.FastMedkit = v
										aB:ApplyAll()
									end,
								})
								aL(aV, "ModSubspaceAuto", {
									Text = "Subspace Tripmine Auto-Trigger",
									Default = ar.ItemModifiers.SubspaceAutoTrigger,
									Callback = function(v)
										ar.ItemModifiers.SubspaceAutoTrigger = v
									end,
								})
								aL(aV, "ModSubspaceEsp", {
									Text = "Subspace Tripmine ESP",
									Default = ar.ItemModifiers.SubspaceEsp,
									Callback = function(v)
										ar.ItemModifiers.SubspaceEsp = v
										aH:UpdateSubspaceTripmines()
									end,
								})
								local aW = aS:AddGroupbox("Per-Weapon Profiles & Diagnostics", "pin")
								UI.EquippedLabel = aW:AddLabel("Equipped: None")
								aL(aW, "ModPerWeaponPin", {
									Text = "Enable Per-Weapon Pins",
									Default = ar.ItemModifiers.PerWeaponPinEnabled,
									Description = "Hold a weapon and pin current gun/melee settings exclusively to it.",
									Callback = function(v)
										ar.ItemModifiers.PerWeaponPinEnabled = v
										aB:ApplyAll()
									end,
								})
								aW:AddButton({
									Text = "Pin Current Settings To Equipped",
									Func = function()
										local aX = aD:GetEquippedName()
										if aX == "None" then
											an:Notify({
												Title = "Weapon Pin",
												Description = "Hold a weapon first.",
												Type = "Warning",
												Time = 2,
											})
											return
										end
										local im = ar.ItemModifiers
										for _, aY in _ip({
											"NoSpread",
											"RecoilEnabled",
											"RecoilReduction",
											"FireCooldownEnabled",
											"FireCooldown",
											"AimCooldownEnabled",
											"AimCooldown",
											"AimSpeedEnabled",
											"AimSpeed",
											"MeleeCooldownEnabled",
											"MeleeCooldown",
											"DashCooldownEnabled",
											"DashCooldown",
											"ExtendMeleeRange",
											"MeleeRange",
											"AutomaticWeapon",
											"AlwaysBackstab",
											"InstantReload",
											"ReloadSpeed",
											"InstantEquip",
											"EquipSpeed",
											"InfiniteAmmo",
										}) do
											aD:SetPinOverride(aX, aY, im[aY])
										end
										ar.ItemModifiers.PerWeaponPinEnabled = _T
										if an.Options.ModPerWeaponPin then
											an.Options.ModPerWeaponPin:SetValue(_T)
										end
										aB:ApplyAll()
										an:Notify({
											Title = "Weapon Pin",
											Description = ("Pinned settings to %s"):format(aX),
											Type = "Success",
											Time = 2.5,
										})
									end,
								})
								aW:AddButton({
									Text = "Clear Equipped Weapon Pin",
									Func = function()
										local aX = aD:GetEquippedName()
										aD:ClearPinOverride(aX)
										aB:ApplyAll()
										an:Notify({
											Title = "Weapon Pin",
											Description = ("Cleared pin for %s"):format(aX),
											Type = "Info",
											Time = 2,
										})
									end,
								})
								aW:AddButton({
									Text = "Rescan Weapon GC Tables",
									Func = function()
										aE:ScanGC(_T)
										aB:ApplyAll()
										an:Notify({
											Title = "Weapon Scanner",
											Description = ("Scanned %d weapon tables (%d fields patched)"):format(
												aB.Stats.WeaponTablesFound,
												aB.Stats.FieldsPatched
											),
											Type = "Success",
											Time = 3,
										})
									end,
								})
								aW:AddButton({
									Text = "Dump Equipped Weapon Diagnostics",
									Func = function()
										aB:DumpEquippedStats()
									end,
								})
							end
							local aT = ap.TabFb
							if aT and type(aT.AddGroupbox) == "function" then
								local aU = aT:AddGroupbox("Hit Feedback (Extended)", "crosshair")
								aL(aU, "HitDisableGameSound", {
									Text = "Mute Game Hit Sound",
									Default = ar.PlayerHit.DisableGameSound,
									Callback = function(v)
										ar.PlayerHit.DisableGameSound = v
										aJ:SyncHooks()
									end,
								})
								aL(aU, "HitSepHeadBody", {
									Text = "Separate Head / Body Sounds",
									Default = ar.PlayerHit.SeparateHeadBody,
									Callback = function(v)
										ar.PlayerHit.SeparateHeadBody = v
									end,
								})
								aN(aU, "HitHeadPreset", {
									Text = "Headshot Sound Preset",
									Values = aJ:GetPresetNames(),
									Default = ar.PlayerHit.HeadSoundPreset,
									Callback = function(v)
										ar.PlayerHit.HeadSoundPreset = v
									end,
								})
								aO(aU, "HitHeadCustomId", {
									Text = "Headshot Custom ID",
									Default = ar.PlayerHit.HeadCustomId,
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										ar.PlayerHit.HeadCustomId = v
									end,
								})
								aM(aU, "HitHeadVol", {
									Text = "Headshot Volume",
									Min = 0,
									Max = 3,
									Decimals = 1,
									Default = ar.PlayerHit.HeadVolume,
									Callback = function(v)
										ar.PlayerHit.HeadVolume = v
									end,
								})
								aM(aU, "HitHeadPitch", {
									Text = "Headshot Pitch",
									Min = 0.5,
									Max = 2,
									Decimals = 1,
									Default = ar.PlayerHit.HeadPitch,
									Callback = function(v)
										ar.PlayerHit.HeadPitch = v
									end,
								})
								aN(aU, "HitBodyPreset", {
									Text = "Body Hit Sound Preset",
									Values = aJ:GetPresetNames(),
									Default = ar.PlayerHit.BodySoundPreset,
									Callback = function(v)
										ar.PlayerHit.BodySoundPreset = v
									end,
								})
								aO(aU, "HitBodyCustomId", {
									Text = "Body Hit Custom ID",
									Default = ar.PlayerHit.BodyCustomId,
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										ar.PlayerHit.BodyCustomId = v
									end,
								})
								aM(aU, "HitBodyVol", {
									Text = "Body Hit Volume",
									Min = 0,
									Max = 3,
									Decimals = 1,
									Default = ar.PlayerHit.BodyVolume,
									Callback = function(v)
										ar.PlayerHit.BodyVolume = v
									end,
								})
								aM(aU, "HitBodyPitch", {
									Text = "Body Hit Pitch",
									Min = 0.5,
									Max = 2,
									Decimals = 1,
									Default = ar.PlayerHit.BodyPitch,
									Callback = function(v)
										ar.PlayerHit.BodyPitch = v
									end,
								})
								aO(aU, "HitNotifyTpl", {
									Text = "Hit Notification Text",
									Default = ar.PlayerHit.NotifyTemplate,
									Callback = function(v)
										ar.PlayerHit.NotifyTemplate = v
									end,
								})
								aN(aU, "HitChamsMat", {
									Text = "Hit Chams Material",
									Values = { "Ghost", "Flat", "Foil", "Glass", "SmoothPlastic" },
									Default = ar.PlayerHit.ChamsMaterial,
									Callback = function(v)
										ar.PlayerHit.ChamsMaterial = v
									end,
								})
								aM(aU, "HitChamsTrans", {
									Text = "Hit Chams Transparency",
									Min = 0,
									Max = 1,
									Decimals = 2,
									Default = ar.PlayerHit.ChamsTransparency,
									Callback = function(v)
										ar.PlayerHit.ChamsTransparency = v
									end,
								})
								aM(aU, "HitChamsDur", {
									Text = "Hit Chams Duration",
									Min = 0.1,
									Max = 3,
									Decimals = 1,
									Default = ar.PlayerHit.ChamsDuration,
									Suffix = "s",
									Callback = function(v)
										ar.PlayerHit.ChamsDuration = v
									end,
								})
								aP(aU, "HitFlashCol", {
									Text = "Hit Flash Color",
									Default = ar.PlayerHit.FlashColor,
									Callback = function(c)
										ar.PlayerHit.FlashColor = c
									end,
								})
								aM(aU, "HitFlashDur", {
									Text = "Hit Flash Duration",
									Min = 0.05,
									Max = 1.5,
									Decimals = 2,
									Default = ar.PlayerHit.FlashDuration,
									Suffix = "s",
									Callback = function(v)
										ar.PlayerHit.FlashDuration = v
									end,
								})
								aU:AddButton({
									Text = "Test Hit Sound & Flash",
									Func = function()
										aJ:OnHit(am, 35, "Head", _T)
									end,
								})
								local aV = aT:AddGroupbox("Elimination & Custom Sounds", "music")
								aN(aV, "ElimSoundPreset", {
									Text = "Elimination Sound Preset",
									Values = aJ:GetPresetNames(),
									Default = ar.PlayerElimination.SoundPreset,
									Callback = function(v)
										ar.PlayerElimination.SoundPreset = v
									end,
								})
								aO(aV, "ElimCustomId", {
									Text = "Elimination Custom ID",
									Default = ar.PlayerElimination.CustomSoundId,
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										ar.PlayerElimination.CustomSoundId = v
									end,
								})
								aM(aV, "ElimVol", {
									Text = "Elimination Volume",
									Min = 0,
									Max = 3,
									Decimals = 1,
									Default = ar.PlayerElimination.Volume,
									Callback = function(v)
										ar.PlayerElimination.Volume = v
									end,
								})
								aM(aV, "ElimPitch", {
									Text = "Elimination Pitch",
									Min = 0.5,
									Max = 2,
									Decimals = 1,
									Default = ar.PlayerElimination.Pitch,
									Callback = function(v)
										ar.PlayerElimination.Pitch = v
									end,
								})
								aO(aV, "ElimNotifyTpl", {
									Text = "Elimination Notification Text",
									Default = ar.PlayerElimination.NotifyTemplate,
									Callback = function(v)
										ar.PlayerElimination.NotifyTemplate = v
									end,
								})
								aN(aV, "ElimChamsMat", {
									Text = "Elimination Chams Material",
									Values = { "Ghost", "Flat", "Foil", "Glass", "SmoothPlastic" },
									Default = ar.PlayerElimination.ChamsMaterial,
									Callback = function(v)
										ar.PlayerElimination.ChamsMaterial = v
									end,
								})
								aM(aV, "ElimChamsDur", {
									Text = "Elimination Chams Duration",
									Min = 0.2,
									Max = 4,
									Decimals = 1,
									Default = ar.PlayerElimination.ChamsDuration,
									Suffix = "s",
									Callback = function(v)
										ar.PlayerElimination.ChamsDuration = v
									end,
								})
								aP(aV, "KillFlashCol", {
									Text = "Kill Flash Color",
									Default = ar.PlayerElimination.KillFlashColor,
									Callback = function(c)
										ar.PlayerElimination.KillFlashColor = c
									end,
								})
								aM(aV, "KillFlashDur", {
									Text = "Kill Flash Duration",
									Min = 0.05,
									Max = 1.5,
									Decimals = 2,
									Default = ar.PlayerElimination.KillFlashDuration,
									Suffix = "s",
									Callback = function(v)
										ar.PlayerElimination.KillFlashDuration = v
									end,
								})
								aV:AddDivider()
								local aW = ""
								local aX = ""
								aO(aV, "SfxAddName", {
									Text = "Custom Sound Name",
									Default = "",
									Placeholder = "MyHitsound",
									Callback = function(v)
										aW = v
									end,
								})
								aO(aV, "SfxAddId", {
									Text = "Custom Sound Asset ID",
									Default = "",
									Placeholder = "rbxassetid://...",
									Callback = function(v)
										aX = v
									end,
								})
								aV:AddButtonRow({
									Text = "Add Custom Sound",
									Func = function()
										local aY = (an.Options.SfxAddName and an.Options.SfxAddName.Value) or aW
										local aZ = (an.Options.SfxAddId and an.Options.SfxAddId.Value) or aX
										if aJ:AddCustomSound(aY, aZ) then
											local a2 = aJ:GetPresetNames()
											for _, a3 in _ip({
												"HitSoundPreset",
												"HitHeadPreset",
												"HitBodyPreset",
												"ElimSoundPreset",
											}) do
												local dd = an.Options[a3]
												if dd and type(dd.SetValues) == "function" then
													dd:SetValues(a2)
												end
											end
										end
									end,
								}, {
									Text = "Remove Custom Sound",
									Color = "Risky",
									Func = function()
										local aY = (an.Options.SfxAddName and an.Options.SfxAddName.Value) or aW
										if aJ:RemoveCustomSound(aY) then
											local aZ = aJ:GetPresetNames()
											for _, a2 in _ip({
												"HitSoundPreset",
												"HitHeadPreset",
												"HitBodyPreset",
												"ElimSoundPreset",
											}) do
												local dd = an.Options[a2]
												if dd and type(dd.SetValues) == "function" then
													dd:SetValues(aZ)
												end
											end
										end
									end,
								})
								aV:AddButton({
									Text = "Test Elimination Sound & Flash",
									Func = function()
										aJ:OnElimination(am, _T)
									end,
								})
							end
						end
					end
					do
						aJ:LoadCustomSounds()
						UI:BuildAndBind()
						aB.CallSafe("WeaponModsExt:InitialApply", function()
							aE:ScanModules()
							aE:ScanGC(_T)
							aB:ApplyAll()
						end)
						aB.AddConn(aj.DescendantAdded:Connect(function(aK)
							if aq.Unloaded then
								return
							end
							if aK:IsA("BasePart") then
								task.defer(function()
									if not aq.Unloaded and aK.Parent then
										aH:HandleLiveProjectile(aK)
									end
								end)
							elseif ar.ItemModifiers.ClearSmokeClouds or ar.ItemModifiers.CleanMolotovFire then
								if aK:IsA("ParticleEmitter") or aK:IsA("PointLight") then
									task.defer(function()
										if not aq.Unloaded and aK.Parent then
											aH:HandleSmokeAndMolotov()
										end
									end)
								end
							end
						end))
						if am then
							aB.AddConn(am.CharacterAdded:Connect(function()
								_tkd(0.5, function()
									if not aq.Unloaded then
										aE:ScanGC(_T)
										aB:ApplyAll()
									end
								end)
							end))
						end
						local aK = 0
						local aL = ""
						if S and type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "WeaponModsExt_Step",
								fn = function(dt)
									if aq.Unloaded then
										return
									end
									aF:Step(dt)
									aG:Step(dt)
									aI:StepMotionAndAnimations()
									aH:HandleFlashbangEffects()
									local aM = os.clock()
									if (aM - aK) >= 0.25 then
										aK = aM
										aB:ApplyAll()
										aH:StepSlow()
										if UI.EquippedLabel then
											local eq = aD:GetEquippedName()
											if eq ~= aL then
												aL = eq
												UI.EquippedLabel:SetText("Equipped: " .. _ts(eq))
											end
										end
									end
								end,
							})
						end
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								aB:RestoreAll()
							end)
						end
					end
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Library
					local ac = aa.Tabs
					local S = aa.S
					local ad = aa.Runtime
					local ae = aa.State
					local af = aa.Services or {}
					local ag = aa.Env
					local ah = aa.Hooks
					local ai = aa.PlayerSys
					local aj = aa.Players or af.Players or game:GetService("Players")
					local ak = af.Workspace or game:GetService("Workspace")
					local al = aa.RunService or af.RunService or game:GetService("RunService")
					local am = aa.UserInputService or af.UserInputService or game:GetService("UserInputService")
					local an = aa.ReplicatedStorage or af.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ap = aa.HttpService or af.HttpService or game:GetService("HttpService")
					local aq = af.Stats or game:GetService("Stats")
					local ar = aa.LocalPlayer or aj.LocalPlayer
					local as = aa.safeCall
						or function(_, fn, ...)
							local ok, at = _pc(fn, ...)
							if ok then
								return at
							end
							return nil
						end
					local at = aa.trackConn
						or function(au)
							if ad and ad.Connections and au then
								_tin(ad.Connections, au)
							end
							return au
						end
					local au = aa.trackInstance
						or function(av)
							if ad and ad.InjectedInstances and av then
								_tin(ad.InjectedInstances, av)
							end
							return av
						end
					local av = aa.getFlag
						or function(aw, ax)
							if ab and ab.Flags and ab.Flags[aw] ~= nil then
								return ab.Flags[aw]
							end
							if ab and ab.Options and ab.Options[aw] ~= nil and ab.Options[aw].Value ~= nil then
								return ab.Options[aw].Value
							end
							if ab and ab.Toggles and ab.Toggles[aw] ~= nil and ab.Toggles[aw].Value ~= nil then
								return ab.Toggles[aw].Value
							end
							return ax
						end
					local aw = aa.MoveExt or {}
					aa.MoveExt = aw
					aw.Version = "4.0.0"
					aw.Connections = aw.Connections or {}
					aw.CleanupTasks = aw.CleanupTasks or {}
					local function ax(ay)
						if ay then
							_tin(aw.Connections, ay)
							at(ay)
						end
						return ay
					end
					local function ay(az, aA, aB)
						if type(az[aA]) ~= "table" then
							az[aA] = {}
						end
						local aC = az[aA]
						for k, v in _pr(aB) do
							if aC[k] == nil then
								if type(v) == "table" then
									local aD = {}
									for ck, cv in _pr(v) do
										aD[ck] = cv
									end
									aC[k] = aD
								else
									aC[k] = v
								end
							end
						end
						return aC
					end
					ae.Movement = ay(
						ae,
						"Movement",
						{
							WalkSpeedEnabled = _F,
							WalkSpeed = 24,
							JumpPowerEnabled = _F,
							JumpPower = 50,
							HighJumpEnabled = _F,
							HighJumpBoost = 1.4,
							FlyEnabled = _F,
							FlySpeed = 48,
							NoclipEnabled = _F,
							SpinBotEnabled = _F,
							SpinSpeed = 25,
							SpinPitch = 0,
							AntiVoid = _T,
						}
					)
					ae.Recorder = ay(ae, "Recorder", { RouteName = "route_1", SelectedRoute = "", Loop = _F })
					ae.Camera = ay(ae, "Camera", { ThirdPerson = _F, ThirdPersonDistance = 12 })
					ae.Spoofer = ay(
						ae,
						"Spoofer",
						{
							PlayerSpoof = _F,
							SpoofLocalName = "ZeroPlayer",
							SpoofLocalDisplay = "KatalystHub",
							SpoofOthers = _F,
							DeviceSpoof = _F,
							DeviceType = "PC",
						}
					)
					ae.ItemModifiers = ay(
						ae,
						"ItemModifiers",
						{ InfiniteDoubleJumps = _F, DashCooldownEnabled = _F, DashCooldown = 0.05 }
					)
					local az = ay(
						ae,
						"MoveExt",
						{
							WalkMode = "Native",
							CFrameSpeed = 32,
							SprintMultiplier = 1.25,
							WallCheckOnCFrame = _T,
							FlyMode = "Mover",
							FlyVerticalSpeed = 1.0,
							FlyHoverStabilize = _T,
							NoclipMode = "CharacterParts",
							NoclipPreserveGround = _F,
							BhopEnabled = _F,
							BhopSpeed = 34,
							BhopAutoJump = _T,
							AirStrafeEnabled = _F,
							AirStrafeAccel = 18,
							AirStrafeMaxSpeed = 46,
							InfiniteJumpEnabled = _F,
							InfiniteJumpPower = 54,
							MaxDoubleJumpsOverride = 999,
							HighJumpMultiplier = 1.4,
							SlideBoostEnabled = _F,
							SlideBoostMultiplier = 1.35,
							SlideBoostMaxSpeed = 68,
							DashCooldownBypass = _F,
							DashCooldownValue = 0.05,
							RagdollEnabled = _F,
							FlingEnabled = _F,
							FlingPower = 4500,
							FlingMode = "Spin",
							AntiVoidMode = "ReturnLastSafe",
							AntiVoidY = -120,
							UndergroundGuardEnabled = _F,
							UndergroundMaxDepth = 14,
						}
					)
					local aA = ay(
						ae,
						"RecorderExt",
						{
							SampleRateHz = 60,
							PlaybackSpeed = 1.0,
							PlayCamera = _T,
							PlayEmulateKeys = _T,
							SnapDistance = 3.5,
							ShowPathPreview = _F,
							PathColor = _cr(90, 210, 255),
							AutoReturnStart = _F,
						}
					)
					local aB = ay(
						ae,
						"AntiAim",
						{
							Enabled = _F,
							YawMode = "Spin",
							YawOffset = 180,
							JitterAngle = 65,
							JitterRate = 18,
							SpinSpeed = 25,
							PitchMode = "Down",
							PitchAngle = -85,
							PitchJitterMin = -89,
							PitchJitterMax = 89,
							ApplyToCharacter = _T,
							ApplyToRemote = _T,
							RemoteThrottleHz = 20,
							CharJitterEnabled = _F,
							CharJitterRadius = 0.45,
							CharJitterVertical = 0.15,
						}
					)
					local aC = ay(
						ae,
						"Desync",
						{
							RootDesyncEnabled = _F,
							Mode = "Orbit",
							OffsetX = 0,
							OffsetY = -4,
							OffsetZ = 0,
							OrbitRadius = 5.5,
							OrbitSpeed = 12,
							JitterRadius = 4.0,
							FakeLagEnabled = _F,
							FakeLagChokeTicks = 8,
							FakeLagAdaptive = _F,
							VisualizerEnabled = _F,
							VisualizerColor = _cr(145, 95, 255),
							VisualizerTransparency = 0.55,
						}
					)
					local aD = ay(
						ae,
						"HitboxExpander",
						{
							Enabled = _F,
							TargetPart = "Head",
							UniformScale = _T,
							SizeMultiplier = 2.4,
							SizeX = 4.5,
							SizeY = 4.5,
							SizeZ = 4.5,
							HeadScaleEnabled = _F,
							HeadScaleFactor = 3.0,
							TeamCheck = _T,
							Transparency = 0.65,
							CanCollide = _F,
							ShowOutline = _T,
							OutlineColor = _cr(255, 85, 110),
						}
					)
					local aE = ay(
						ae,
						"CameraExt",
						{
							ThirdPersonMode = "Native",
							Distance = 12,
							OffsetX = 1.75,
							OffsetY = 0.85,
							OffsetZ = 0,
							CollisionCheck = _T,
							FOVEnabled = _F,
							FOVValue = 90,
							SpringSmoothness = 16,
							HideHeadReplica = _F,
						}
					)
					local aF = ay(
						ae,
						"SpooferExt",
						{
							NameEnabled = _F,
							LocalName = "ZeroPlayer",
							LocalDisplayName = "KatalystHub",
							SpoofOthers = _F,
							OtherPrefix = "Agent_",
							AvatarSpoofEnabled = _F,
							AvatarUserId = 1,
							PingSpoofEnabled = _F,
							PingMinMs = 28,
							PingMaxMs = 46,
							PingJitterHz = 4,
							DeviceSpoofEnabled = _F,
							DeviceType = "PC",
							HideUiNames = _T,
						}
					)
					local aG = math.pi * 2
					local function aH()
						return ak.CurrentCamera
					end
					local function aI(aJ)
						local aK = aJ or ar
						if not aK then
							return nil
						end
						return aK.Character
					end
					local function aJ(aK)
						local aL = aK or aI(ar)
						if not aL then
							return nil
						end
						local aM = aL:FindFirstChildOfClass("Humanoid")
						if aM then
							return aM
						end
						return aL:FindFirstChild("Humanoid")
					end
					local function aK(aL)
						local aM = aL or aI(ar)
						if not aM then
							return nil
						end
						if ag and ag.GetCharacterRoot then
							local ok, aN = _pc(ag.GetCharacterRoot, ag, aM)
							if ok and aN and aN:IsA("BasePart") then
								return aN
							end
						end
						local aN = aM:FindFirstChild("HumanoidRootPart")
						if aN and aN:IsA("BasePart") then
							return aN
						end
						local aO = aM:FindFirstChild("UpperTorso") or aM:FindFirstChild("Torso")
						if aO and aO:IsA("BasePart") then
							return aO
						end
						return aM.PrimaryPart
					end
					local function aL()
						local aM = aI(ar)
						if not aM or not aM.Parent then
							return _F, nil, nil, nil
						end
						local aN = aJ(aM)
						local aO = aK(aM)
						if not aN or not aO or aN.Health <= 0 then
							return _F, aM, aN, aO
						end
						return _T, aM, aN, aO
					end
					local function aM(aN)
						local aO = (aN + 180) % 360 - 180
						return aO
					end
					local function aN(aO)
						return _mc(aO, -89.5, 89.5)
					end
					local function aO(aP, aQ)
						local aR = aN(math.deg(aP or 0))
						local aS = aM(math.deg(aQ or 0))
						return { Kind = "Normalized", Pitch = aR, Yaw = aS }
					end
					local function aP()
						local aQ = aH()
						local aR = aI(ar)
						local aS = aJ(aR)
						local aT = _V3.zero
						local aU = 0
						local aV = 0
						local up = 0
						if am:IsKeyDown(Enum.KeyCode.W) then
							aU += 1
						end
						if am:IsKeyDown(Enum.KeyCode.S) then
							aU -= 1
						end
						if am:IsKeyDown(Enum.KeyCode.D) then
							aV += 1
						end
						if am:IsKeyDown(Enum.KeyCode.A) then
							aV -= 1
						end
						if am:IsKeyDown(Enum.KeyCode.Space) or am:IsKeyDown(Enum.KeyCode.E) then
							up += 1
						end
						if am:IsKeyDown(Enum.KeyCode.LeftControl) or am:IsKeyDown(Enum.KeyCode.Q) then
							up -= 1
						end
						if aQ then
							local aW = aQ.CFrame.LookVector
							local aX = aQ.CFrame.RightVector
							local aY = _vn(aW.X, 0, aW.Z)
							local aZ = _vn(aX.X, 0, aX.Z)
							if aY.Magnitude > 1e-4 then
								aY = aY.Unit
							else
								aY = _vn(0, 0, -1)
							end
							if aZ.Magnitude > 1e-4 then
								aZ = aZ.Unit
							else
								aZ = _vn(1, 0, 0)
							end
							aT = aY * aU + aZ * aV + _vn(0, up, 0)
						elseif aS and aS.MoveDirection.Magnitude > 1e-4 then
							aT = aS.MoveDirection + _vn(0, up, 0)
						end
						if aT.Magnitude == 0 and aS and aS.MoveDirection.Magnitude > 1e-4 then
							aT = aS.MoveDirection
						end
						if aT.Magnitude > 1 then
							aT = aT.Unit
						end
						return aT, aU, aV, up
					end
					local aQ = {}
					aQ.__index = aQ
					function aQ.new(aR, aS)
						local self = _sm({}, aQ)
						local aT = aR or 0
						self._clock = aS or os.clock
						self._t0 = self._clock()
						self._p0 = aT
						self._v0 = (_tf(aT) == "Vector3" and _V3.zero) or 0
						self._target = aT
						self._damper = 1
						self._speed = 12
						return self
					end
					function aQ:_positionVelocity(aR)
						local t = aR or self._clock()
						local dt = _mx(0, t - self._t0)
						local s = self._speed
						local d = self._damper
						local c = d * d
						local p0 = self._p0
						local v0 = self._v0
						local aS = self._target
						local aT = p0 - aS
						if s <= 0 then
							return aS, (_tf(aS) == "Vector3" and _V3.zero) or 0
						end
						local aU = s * dt
						if c < 1 then
							local aV = _mq(1 - c)
							local aW = math.exp(-d * aU)
							local aX = math.cos(aV * aU)
							local aY = math.sin(aV * aU)
							local u = aW * aX
							local v = aW * aY
							local aZ = (d * aT + v0 / s) / aV
							local a2 = aS + aT * u + aZ * v
							local a3 = v0 * (u - (d / aV) * v) - aT * (s / aV) * v
							return a2, a3
						elseif c == 1 then
							local aV = math.exp(-aU)
							local aW = aT + (v0 + s * aT) * dt
							local aX = aS + aV * aW
							local aY = aV * (v0 * (1 - aU) - aT * (s * s * dt))
							return aX, aY
						else
							local aV = _mq(c - 1)
							local r1 = -s * (d - aV)
							local r2 = -s * (d + aV)
							local c2 = (v0 - r1 * aT) / (r2 - r1)
							local c1 = aT - c2
							local e1 = math.exp(r1 * dt)
							local e2 = math.exp(r2 * dt)
							local aW = aS + c1 * e1 + c2 * e2
							local aX = c1 * r1 * e1 + c2 * r2 * e2
							return aW, aX
						end
					end
					function aQ:SetTarget(aR, aS)
						local aT = self._clock()
						local aU, aV = self:_positionVelocity(aT)
						self._p0 = aU
						self._v0 = aV
						self._t0 = aT
						self._target = aR
						if aS == _F then
							self._p0 = aR
							self._v0 = (_tf(aR) == "Vector3" and _V3.zero) or 0
						end
					end
					function aQ:SetSpeed(aR)
						local aS = self._clock()
						local aT, aU = self:_positionVelocity(aS)
						self._p0 = aT
						self._v0 = aU
						self._t0 = aS
						self._speed = _mx(0.01, aR or 12)
					end
					function aQ:SetDamper(aR)
						local aS = self._clock()
						local aT, aU = self:_positionVelocity(aS)
						self._p0 = aT
						self._v0 = aU
						self._t0 = aS
						self._damper = _mx(0.01, aR or 1)
					end
					function aQ:GetPosition()
						local aR = self:_positionVelocity(self._clock())
						return aR
					end
					function aQ:GetVelocity()
						local _, aR = self:_positionVelocity(self._clock())
						return aR
					end
					function aQ:Impulse(aR)
						local aS = self._clock()
						local aT, aU = self:_positionVelocity(aS)
						self._p0 = aT
						self._v0 = aU + aR
						self._t0 = aS
					end
					aw.Spring = aQ
					aw.Math = {
						NormalizeAngleDeg = aM,
						ClampPitchDeg = aN,
						NormalizeViewAngles = aO,
						GetCameraRelativeMoveDir = aP,
					}
					local aR = {
						BaseDir = "KatalystHub",
						GameDir = "KatalystHub/Rivals",
						RecorderDir = "KatalystHub/Rivals/movement_recorder",
						MemoryRoutes = {},
					}
					local function aS()
						return type(writefile) == "function" and type(readfile) == "function"
					end
					function aR:EnsureDirs()
						if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
							return _F
						end
						local aT = { self.BaseDir, self.GameDir, self.RecorderDir }
						for _, aU in _ip(aT) do
							local aV, aW = _pc(isfolder, aU)
							if not aV or not aW then
								_pc(makefolder, aU)
							end
						end
						return _T
					end
					function aR:SanitizeName(aT)
						local aU = _ts(aT or "route_1")
						aU = aU:gsub("[^%w%-%_%. ]", "_")
						aU = aU:gsub("^%s+", ""):gsub("%s+$", "")
						if aU == "" then
							aU = "route_1"
						end
						return aU
					end
					function aR:GetRoutePath(aT)
						local aU = self:SanitizeName(aT)
						if aU:sub(-5) ~= ".json" then
							aU = aU .. ".json"
						end
						return self.RecorderDir .. "/" .. aU, aU:sub(1, -6)
					end
					function aR:SaveRoute(aT, aU)
						local aV, aW = self:GetRoutePath(aT)
						local aX, aY = _pc(ap.JSONEncode, ap, aU)
						if not aX or type(aY) ~= "string" then
							return _F, "JSONEncode failed"
						end
						self.MemoryRoutes[aW] = aU
						if aS() then
							self:EnsureDirs()
							local aZ, a2 = _pc(writefile, aV, aY)
							if not aZ then
								return _F, _ts(a2)
							end
						end
						return _T, aW
					end
					function aR:LoadRoute(aT)
						local aU, aV = self:GetRoutePath(aT)
						if aS() and (type(isfile) ~= "function" or _pc(isfile, aU)) then
							local aW = _T
							if type(isfile) == "function" then
								local aX, aY = _pc(isfile, aU)
								aW = aX and aY == _T
							end
							if aW then
								local aX, aY = _pc(readfile, aU)
								if aX and type(aY) == "string" and #aY > 0 then
									local aZ, a2 = _pc(ap.JSONDecode, ap, aY)
									if aZ and type(a2) == "table" then
										self.MemoryRoutes[aV] = a2
										return a2, aV
									end
								end
							end
						end
						if self.MemoryRoutes[aV] then
							return self.MemoryRoutes[aV], aV
						end
						return nil, aV
					end
					function aR:DeleteRoute(aT)
						local aU, aV = self:GetRoutePath(aT)
						self.MemoryRoutes[aV] = nil
						if type(delfile) == "function" and type(isfile) == "function" then
							local aW, aX = _pc(isfile, aU)
							if aW and aX then
								_pc(delfile, aU)
							end
						end
						return _T
					end
					function aR:ListRoutes()
						local aT = {}
						for k in _pr(self.MemoryRoutes) do
							aT[k] = _T
						end
						if type(listfiles) == "function" then
							self:EnsureDirs()
							local aU, aV = _pc(listfiles, self.RecorderDir)
							if aU and type(aV) == "table" then
								for _, aW in _ip(aV) do
									local aX = _ts(aW):match("([^/\\]+)$") or ""
									if aX:sub(-5) == ".json" then
										local aY = aX:sub(1, -6)
										if aY ~= "" then
											aT[aY] = _T
										end
									end
								end
							end
						end
						local aU = {}
						for k in _pr(aT) do
							_tin(aU, k)
						end
						table.sort(aU)
						return aU
					end
					aR:EnsureDirs()
					aw.Storage = aR
					do
						local aT = { _baseWalkSpeed = nil, _lastApplied = _F, _lastHumanoid = nil }
						aw.Speed = aT
						function aT:Restore()
							local aU = aJ(aI(ar))
							if aU and self._baseWalkSpeed ~= nil then
								_pc(function()
									aU.WalkSpeed = self._baseWalkSpeed
								end)
							elseif self._lastHumanoid and self._lastHumanoid.Parent and self._baseWalkSpeed ~= nil then
								_pc(function()
									self._lastHumanoid.WalkSpeed = self._baseWalkSpeed
								end)
							end
							self._lastApplied = _F
						end
						function aT:Step(dt)
							local aU, aV, aW, aX = aL()
							if not aU or not aW or not aX then
								self._lastHumanoid = nil
								self._baseWalkSpeed = nil
								return
							end
							if self._lastHumanoid ~= aW then
								self._lastHumanoid = aW
								self._baseWalkSpeed = aW.WalkSpeed
							end
							local aY = ae.Movement.WalkSpeedEnabled or av("WalkSpeedEn", _F)
							if not aY then
								if self._lastApplied then
									self:Restore()
								end
								return
							end
							local aZ = az.WalkMode or "Native"
							local a2 = _mc(_tn(ae.Movement.WalkSpeed) or _tn(av("WalkSpeedVal", 24)) or 24, 0, 500)
							if am:IsKeyDown(Enum.KeyCode.LeftShift) and (az.SprintMultiplier or 1) > 1 then
								a2 = _mc(a2 * (az.SprintMultiplier or 1), 0, 500)
							end
							if aZ == "Native" or aZ == "Hybrid" then
								if _ma(aW.WalkSpeed - a2) > 0.05 then
									aW.WalkSpeed = a2
								end
								self._lastApplied = _T
							elseif self._lastApplied then
								self:Restore()
							end
							if aZ == "CFrame" or aZ == "Hybrid" then
								local a3, _, _ = aP()
								local a4 = _vn(a3.X, 0, a3.Z)
								if a4.Magnitude > 1e-4 then
									a4 = a4.Unit
									local a5 = _tn(az.CFrameSpeed) or a2
									if aZ == "Hybrid" then
										a5 = _mx(0, a5 - aW.WalkSpeed)
									end
									local a6 = a5 * dt
									if a6 > 0 then
										local a7 = _T
										if az.WallCheckOnCFrame and not ae.Movement.NoclipEnabled then
											local a8 = _RP.new()
											a8.FilterType = Enum.RaycastFilterType.Exclude
											a8.FilterDescendantsInstances = { aV }
											local a9 = ak:Raycast(aX.Position, a4 * (a6 + 1.5), a8)
											if a9 and a9.Instance and a9.Instance.CanCollide then
												local a_ = a4 - a9.Normal * a4:Dot(a9.Normal)
												local ba = _vn(a_.X, 0, a_.Z)
												if ba.Magnitude > 0.15 then
													a4 = ba.Unit
													a6 = a6 * 0.65
												else
													a7 = _F
												end
											end
										end
										if a7 then
											aX.CFrame = aX.CFrame + a4 * a6
										end
									end
								end
							elseif aZ == "Velocity" then
								local a3 = aP()
								local a4 = _vn(a3.X, 0, a3.Z)
								if a4.Magnitude > 1e-4 then
									a4 = a4.Unit
									local a5 = aX.AssemblyLinearVelocity
									aX.AssemblyLinearVelocity = _vn(a4.X * a2, a5.Y, a4.Z * a2)
								end
							end
						end
						local aU = {
							_attachment = nil,
							_linearVel = nil,
							_alignOrient = nil,
							_moverRoot = nil,
							_wasEnabled = _F,
							_savedPlatformStand = nil,
						}
						aw.Fly = aU
						function aU:ClearMover()
							if self._linearVel then
								_pc(function()
									self._linearVel:Destroy()
								end)
								self._linearVel = nil
							end
							if self._alignOrient then
								_pc(function()
									self._alignOrient:Destroy()
								end)
								self._alignOrient = nil
							end
							if self._attachment then
								_pc(function()
									self._attachment:Destroy()
								end)
								self._attachment = nil
							end
							if self._moverRoot and self._moverRoot.Parent then
								local bv = self._moverRoot:FindFirstChild("KatalystHub_FlyBV")
								if bv then
									bv:Destroy()
								end
								local bg = self._moverRoot:FindFirstChild("KatalystHub_FlyBG")
								if bg then
									bg:Destroy()
								end
							end
							self._moverRoot = nil
							local aV = aJ(aI(ar))
							if aV and self._savedPlatformStand ~= nil then
								_pc(function()
									aV.PlatformStand = self._savedPlatformStand
								end)
							end
							self._savedPlatformStand = nil
							self._wasEnabled = _F
						end
						function aU:_EnsureMover(aV)
							if self._moverRoot ~= aV then
								self:ClearMover()
								self._moverRoot = aV
							end
							if not self._attachment or not self._attachment.Parent then
								local aW = _iw("Attachment")
								aW.Name = "KatalystHub_FlyAtt"
								aW.Parent = aV
								self._attachment = au(aW)
							end
							if not self._linearVel or not self._linearVel.Parent then
								local lv = _iw("LinearVelocity")
								lv.Name = "KatalystHub_FlyLV"
								lv.Attachment0 = self._attachment
								lv.MaxForce = math.huge
								lv.RelativeTo = Enum.ActuatorRelativeTo.World
								lv.VectorVelocity = _V3.zero
								lv.Parent = aV
								self._linearVel = au(lv)
							end
							if not self._alignOrient or not self._alignOrient.Parent then
								local ao = _iw("AlignOrientation")
								ao.Name = "KatalystHub_FlyAO"
								ao.Attachment0 = self._attachment
								ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
								ao.RigidityEnabled = _T
								ao.MaxTorque = 1e6
								ao.Parent = aV
								self._alignOrient = au(ao)
							end
						end
						function aU:Step(dt)
							local aV, _, aW, aX = aL()
							if not aV or not aW or not aX then
								self._moverRoot = nil
								self:ClearMover()
								return
							end
							local aY = ae.Movement.FlyEnabled or av("FlyEn", _F)
							if not aY then
								if self._wasEnabled then
									self:ClearMover()
									aX.AssemblyLinearVelocity =
										_vn(aX.AssemblyLinearVelocity.X, 0, aX.AssemblyLinearVelocity.Z)
								end
								return
							end
							self._wasEnabled = _T
							local aZ = _mc(_tn(ae.Movement.FlySpeed) or _tn(av("FlySpeed", 48)) or 48, 1, 500)
							local a2 = az.FlyMode or "Mover"
							local a3, a4, a5, up = aP()
							local a6 = aH()
							if a2 == "LookVector" and a6 then
								local a7 = a6.CFrame.LookVector * a4 + a6.CFrame.RightVector * a5 + _vn(0, up, 0)
								if a7.Magnitude > 1 then
									a7 = a7.Unit
								end
								a3 = a7
							end
							local a7 = _tn(az.FlyVerticalSpeed) or 1.0
							local a8 = _vn(a3.X * aZ, a3.Y * aZ * a7, a3.Z * aZ)
							if a2 == "CFrame" then
								if self._linearVel or self._alignOrient then
									self:ClearMover()
									self._wasEnabled = _T
								end
								if self._savedPlatformStand == nil then
									self._savedPlatformStand = aW.PlatformStand
								end
								aW.PlatformStand = _T
								aX.AssemblyLinearVelocity = _V3.zero
								aX.AssemblyAngularVelocity = _V3.zero
								if a6 then
									local a9 = _vn(a6.CFrame.LookVector.X, 0, a6.CFrame.LookVector.Z)
									local a_ = aX.Position + a8 * dt
									if a9.Magnitude > 1e-4 then
										aX.CFrame = _CF.lookAt(a_, a_ + a9.Unit)
									else
										aX.CFrame = _cf(a_) * (aX.CFrame - aX.CFrame.Position)
									end
								else
									aX.CFrame = aX.CFrame + a8 * dt
								end
							else
								self:_EnsureMover(aX)
								if self._savedPlatformStand == nil then
									self._savedPlatformStand = aW.PlatformStand
								end
								aW.PlatformStand = _T
								if self._linearVel then
									if a8.Magnitude > 0 then
										self._linearVel.VectorVelocity = a8
									elseif az.FlyHoverStabilize then
										self._linearVel.VectorVelocity = _V3.zero
									end
								end
								if self._alignOrient and a6 then
									local a9 = _vn(a6.CFrame.LookVector.X, 0, a6.CFrame.LookVector.Z)
									if a9.Magnitude > 1e-4 then
										self._alignOrient.CFrame = _CF.lookAt(_V3.zero, a9.Unit)
									end
								end
								aX.AssemblyAngularVelocity = _V3.zero
							end
						end
						local aV = { _boundCharacter = nil, _collidablePartSet = {}, _charConns = {}, _wasEnabled = _F }
						aw.Noclip = aV
						function aV:_ClearCharacter()
							for _, aW in _ip(self._charConns) do
								_pc(function()
									aW:Disconnect()
								end)
							end
							table.clear(self._charConns)
							for aW, aX in _pr(self._collidablePartSet) do
								if aW and aW.Parent and aW:IsA("BasePart") then
									_pc(function()
										aW.CanCollide = aX
									end)
								end
							end
							table.clear(self._collidablePartSet)
							self._boundCharacter = nil
						end
						function aV:_AddPart(aW)
							if aW and aW:IsA("BasePart") then
								if self._collidablePartSet[aW] == nil then
									self._collidablePartSet[aW] = aW.CanCollide
								end
							end
						end
						function aV:_RemovePart(aW)
							local aX = self._collidablePartSet[aW]
							if aX ~= nil then
								if aW and aW.Parent and aW:IsA("BasePart") then
									_pc(function()
										aW.CanCollide = aX
									end)
								end
								self._collidablePartSet[aW] = nil
							end
						end
						function aV:_BindCharacter(aW)
							if self._boundCharacter == aW then
								return
							end
							self:_ClearCharacter()
							if not aW then
								return
							end
							self._boundCharacter = aW
							for _, aX in _ip(aW:GetDescendants()) do
								self:_AddPart(aX)
							end
							_tin(
								self._charConns,
								ax(aW.DescendantAdded:Connect(function(aX)
									self:_AddPart(aX)
								end))
							)
							_tin(
								self._charConns,
								ax(aW.DescendantRemoving:Connect(function(aX)
									self:_RemovePart(aX)
								end))
							)
						end
						function aV:Restore()
							self:_ClearCharacter()
							self._wasEnabled = _F
						end
						function aV:Step()
							local aW = aI(ar)
							local aX = ae.Movement.NoclipEnabled or av("NoclipEn", _F)
							if not aW then
								if self._boundCharacter then
									self:_ClearCharacter()
								end
								self._wasEnabled = _F
								return
							end
							if not aX then
								if self._wasEnabled or self._boundCharacter then
									self:Restore()
								end
								return
							end
							self._wasEnabled = _T
							self:_BindCharacter(aW)
							local aY = az.NoclipPreserveGround and not ae.Movement.FlyEnabled
							local aZ = aK(aW)
							local a2 = aZ and (aZ.Position.Y - aZ.Size.Y * 0.5) or -math.huge
							for a3 in _pr(self._collidablePartSet) do
								if a3 and a3.Parent and a3:IsA("BasePart") then
									local a4 = _F
									if aY and a3.Position.Y <= a2 + 0.15 and a3.Name:find("Foot") then
										a4 = _T
									end
									if not a4 and a3.CanCollide then
										a3.CanCollide = _F
									end
								end
							end
						end
						local aW = { _lastJumpAt = 0 }
						aw.Bhop = aW
						function aW:Step(dt)
							local aX, _, aY, aZ = aL()
							if not aX or not aY or not aZ then
								return
							end
							if ae.Movement.FlyEnabled then
								return
							end
							local a2 = aY.FloorMaterial ~= Enum.Material.Air
							local a3 = aP()
							local a4 = _vn(a3.X, 0, a3.Z)
							if a4.Magnitude > 1e-4 then
								a4 = a4.Unit
							end
							local a5 = az.BhopEnabled and (not am:GetFocusedTextBox())
							if a5 then
								local a6 = am:IsKeyDown(Enum.KeyCode.Space)
								if a2 and (az.BhopAutoJump or a6) and a4.Magnitude > 1e-4 then
									local a7 = os.clock()
									if a7 - self._lastJumpAt >= 0.08 then
										self._lastJumpAt = a7
										aY:ChangeState(Enum.HumanoidStateType.Jumping)
										aY.Jump = _T
									end
								end
								if not a2 and a4.Magnitude > 1e-4 then
									local a7 = _mc(_tn(az.BhopSpeed) or 34, 16, 200)
									local a8 = aZ.AssemblyLinearVelocity
									local a9 = _vn(a8.X, 0, a8.Z)
									local a_ = _mx(a9.Magnitude, a7)
									local ba = a9:Lerp(a4 * a_, _mc(dt * 12, 0, 1))
									aZ.AssemblyLinearVelocity = _vn(ba.X, a8.Y, ba.Z)
								end
							end
							if az.AirStrafeEnabled and not a2 and a4.Magnitude > 1e-4 then
								local a6 = aZ.AssemblyLinearVelocity
								local a7 = _vn(a6.X, 0, a6.Z)
								local a8 = _mc(_tn(az.AirStrafeMaxSpeed) or 46, 16, 250)
								local a9 = _mc(_tn(az.AirStrafeAccel) or 18, 1, 100)
								local a_ = a7:Dot(a4)
								local ba = a8 - a_
								if ba > 0 then
									local bb = _mn(a9 * dt * a8 * 0.15, ba)
									local bc = a7 + a4 * bb
									if bc.Magnitude > a8 then
										bc = bc.Unit * a8
									end
									aZ.AssemblyLinearVelocity = _vn(bc.X, a6.Y, bc.Z)
								end
							end
						end
						local aX = {
							_baseJumpPower = nil,
							_baseJumpHeight = nil,
							_lastHumanoid = nil,
							_origMaxDoubleJumps = nil,
							_origDoubleJumpsAttrChar = nil,
							_wasSliding = _F,
							_lastJumpBoostAt = 0,
							_origDashCooldown = nil,
							_jumpConn = nil,
						}
						aw.Jump = aX
						function aX:Restore()
							local aY = aI(ar)
							local aZ = aJ(aY)
							if aZ then
								if self._baseJumpPower ~= nil then
									_pc(function()
										aZ.JumpPower = self._baseJumpPower
									end)
								end
								if self._baseJumpHeight ~= nil then
									_pc(function()
										aZ.JumpHeight = self._baseJumpHeight
									end)
								end
							end
							if aY and self._origDoubleJumpsAttrChar == aY and self._origMaxDoubleJumps ~= nil then
								_pc(function()
									aY:SetAttribute("MaxDoubleJumps", self._origMaxDoubleJumps)
								end)
							end
							self._origDoubleJumpsAttrChar = nil
							self._origMaxDoubleJumps = nil
						end
						function aX:BindJumpRequest()
							if self._jumpConn then
								return
							end
							self._jumpConn = ax(am.JumpRequest:Connect(function()
								if ad and ad.Unloaded then
									return
								end
								local aY, _, aZ, a2 = aL()
								if not aY or not aZ or not a2 then
									return
								end
								local a3 = az.InfiniteJumpEnabled
								local a4 = ae.Movement.HighJumpEnabled or av("HighJumpEn", _F)
								local a5 =
									_mc(_tn(az.HighJumpMultiplier) or _tn(ae.Movement.HighJumpBoost) or 1.4, 1, 5)
								if a3 then
									local a6 = _mc(_tn(az.InfiniteJumpPower) or 54, 20, 250)
									if a4 then
										a6 = a6 * a5
									end
									aZ:ChangeState(Enum.HumanoidStateType.Jumping)
									local a7 = a2.AssemblyLinearVelocity
									a2.AssemblyLinearVelocity = _vn(a7.X, _mx(a7.Y, a6), a7.Z)
									return
								end
								if a4 and aZ.FloorMaterial ~= Enum.Material.Air then
									local a6 = os.clock()
									if a6 - self._lastJumpBoostAt >= 0.12 then
										self._lastJumpBoostAt = a6
										task.defer(function()
											if a2 and a2.Parent then
												local a7 = a2.AssemblyLinearVelocity
												if a7.Y > 5 then
													a2.AssemblyLinearVelocity = _vn(a7.X, a7.Y * a5, a7.Z)
												end
											end
										end)
									end
								end
							end))
						end
						function aX:Step()
							self:BindJumpRequest()
							local aY, aZ, a2, a3 = aL()
							if not aY or not aZ or not a2 or not a3 then
								self._lastHumanoid = nil
								self._wasSliding = _F
								return
							end
							if self._lastHumanoid ~= a2 then
								self._lastHumanoid = a2
								self._baseJumpPower = a2.JumpPower
								self._baseJumpHeight = a2.JumpHeight
							end
							local a4 = ae.Movement.JumpPowerEnabled or av("JumpPowerEn", _F)
							if a4 then
								local a5 = _mc(_tn(ae.Movement.JumpPower) or _tn(av("JumpPowerVal", 50)) or 50, 10, 400)
								a2.UseJumpPower = _T
								a2.JumpPower = a5
							elseif self._baseJumpPower ~= nil and a2.JumpPower ~= self._baseJumpPower then
								a2.JumpPower = self._baseJumpPower
							end
							local a5 = ae.ItemModifiers.InfiniteDoubleJumps or av("InfDoubleJump", _F)
							if a5 then
								if self._origDoubleJumpsAttrChar ~= aZ then
									self._origDoubleJumpsAttrChar = aZ
									self._origMaxDoubleJumps = aZ:GetAttribute("MaxDoubleJumps")
								end
								local a6 = _mc(_tn(az.MaxDoubleJumpsOverride) or 999, 1, 9999)
								if aZ:GetAttribute("MaxDoubleJumps") ~= a6 then
									_pc(function()
										aZ:SetAttribute("MaxDoubleJumps", a6)
									end)
								end
								local a7 = { "DoubleJumpsLeft", "RemainingDoubleJumps", "MaxDoubleJumps" }
								for _, a8 in _ip(a7) do
									if aZ:GetAttribute(a8) ~= nil and a8 ~= "MaxDoubleJumps" then
										_pc(function()
											aZ:SetAttribute(a8, a6)
										end)
									end
								end
							elseif self._origDoubleJumpsAttrChar == aZ then
								if self._origMaxDoubleJumps ~= nil then
									_pc(function()
										aZ:SetAttribute("MaxDoubleJumps", self._origMaxDoubleJumps)
									end)
								end
								self._origDoubleJumpsAttrChar = nil
								self._origMaxDoubleJumps = nil
							end
							local a6 = aZ:GetAttribute("IsSliding") == _T
							if az.SlideBoostEnabled and a6 then
								local a7 = a3.AssemblyLinearVelocity
								local a8 = _vn(a7.X, 0, a7.Z)
								local a9 = _mc(_tn(az.SlideBoostMultiplier) or 1.35, 1.0, 4.0)
								local a_ = _mc(_tn(az.SlideBoostMaxSpeed) or 68, 25, 250)
								if not self._wasSliding and a8.Magnitude > 5 then
									local ba = a8 * a9
									if ba.Magnitude > a_ then
										ba = ba.Unit * a_
									end
									a3.AssemblyLinearVelocity = _vn(ba.X, a7.Y, ba.Z)
								elseif a8.Magnitude > 5 and a8.Magnitude < a_ then
									local ba = a8.Unit
									local bb = _mn(a_, a8.Magnitude + a9 * 2.5)
									a3.AssemblyLinearVelocity = _vn(ba.X * bb, a7.Y, ba.Z * bb)
								end
							end
							self._wasSliding = a6
							if az.DashCooldownBypass then
								ae.ItemModifiers.DashCooldownEnabled = _T
								ae.ItemModifiers.DashCooldown = _mc(_tn(az.DashCooldownValue) or 0.05, 0, 5)
								if aZ:GetAttribute("DashCooldown") ~= nil then
									_pc(function()
										aZ:SetAttribute("DashCooldown", ae.ItemModifiers.DashCooldown)
									end)
								end
								if aZ:GetAttribute("NextDashAt") ~= nil then
									_pc(function()
										aZ:SetAttribute("NextDashAt", 0)
									end)
								end
							end
						end
						local aY = { _wasRagdoll = _F, _wasFling = _F }
						aw.Physics = aY
						function aY:Restore()
							local aZ, _, a2, a3 = aL()
							if a2 and self._wasRagdoll then
								_pc(function()
									a2.PlatformStand = _F
								end)
							end
							if a3 and self._wasFling then
								_pc(function()
									a3.AssemblyAngularVelocity = _V3.zero
								end)
							end
							self._wasRagdoll = _F
							self._wasFling = _F
						end
						function aY:Step()
							local aZ, a2, a3, a4 = aL()
							if not aZ or not a3 or not a4 then
								self._wasRagdoll = _F
								self._wasFling = _F
								return
							end
							if az.RagdollEnabled then
								a3.PlatformStand = _T
								self._wasRagdoll = _T
							elseif self._wasRagdoll then
								a3.PlatformStand = _F
								self._wasRagdoll = _F
							end
							if az.FlingEnabled then
								self._wasFling = _T
								local a5 = _mc(_tn(az.FlingPower) or 4500, 100, 50000)
								local a6 = az.FlingMode or "Spin"
								if a6 == "Spin" then
									a4.AssemblyAngularVelocity = _vn(0, a5 * 0.08, 0)
								elseif a6 == "Touch" then
									local a7 = nil
									local a8 = 14
									for _, a9 in _ip(aj:GetPlayers()) do
										if a9 ~= ar and (not ag or not ag.IsEnemy or ag:IsEnemy(a9)) then
											local tr = aK(a9.Character)
											if tr then
												local d = (tr.Position - a4.Position).Magnitude
												if d < a8 then
													a8 = d
													a7 = tr
												end
											end
										end
									end
									if a7 then
										local a9 = (a7.Position - a4.Position)
										if a9.Magnitude > 1e-3 then
											a4.AssemblyLinearVelocity = a9.Unit * _mn(a5 * 0.05, 220)
										end
										a4.AssemblyAngularVelocity = _vn(a5 * 0.05, a5 * 0.08, a5 * 0.05)
									else
										a4.AssemblyAngularVelocity = _vn(0, a5 * 0.06, 0)
									end
								elseif a6 == "Impulse" then
									local a7 = aH()
									local a8 = a7 and a7.CFrame.LookVector or a4.CFrame.LookVector
									a4.AssemblyLinearVelocity = a8 * _mn(a5 * 0.06, 260)
									a4.AssemblyAngularVelocity = _vn(a5 * 0.03, a5 * 0.09, a5 * 0.03)
								end
								if a2 then
									for _, p in _ip(a2:GetChildren()) do
										if p:IsA("BasePart") and not ae.Movement.NoclipEnabled then
											p.CanTouch = _T
										end
									end
								end
							elseif self._wasFling then
								a4.AssemblyAngularVelocity = _V3.zero
								self._wasFling = _F
							end
						end
						local aZ = { _lastSafeCFrame = nil, _rescuePart = nil, _lastRecoveryAt = 0 }
						aw.VoidGuard = aZ
						function aZ:Cleanup()
							if self._rescuePart then
								_pc(function()
									self._rescuePart:Destroy()
								end)
								self._rescuePart = nil
							end
							self._lastSafeCFrame = nil
						end
						function aZ:Step()
							local a2, a3, a4, a5 = aL()
							if not a2 or not a3 or not a4 or not a5 then
								return
							end
							local a6 = ae.Movement.AntiVoid ~= _F
							local a7 = _tn(az.AntiVoidY) or -120
							if a4.FloorMaterial ~= Enum.Material.Air and a5.Position.Y > a7 + 12 then
								local a8 = _RP.new()
								a8.FilterType = Enum.RaycastFilterType.Exclude
								a8.FilterDescendantsInstances = { a3 }
								local a9 = ak:Raycast(a5.Position, _vn(0, -10, 0), a8)
								if a9 and a9.Instance and a9.Instance ~= self._rescuePart then
									self._lastSafeCFrame = a5.CFrame
								end
							end
							if a6 and a5.Position.Y < a7 then
								local a8 = os.clock()
								if a8 - self._lastRecoveryAt < 0.2 then
									return
								end
								self._lastRecoveryAt = a8
								local a9 = az.AntiVoidMode or "ReturnLastSafe"
								if a9 == "BounceUp" then
									local a_ = a5.AssemblyLinearVelocity
									a5.AssemblyLinearVelocity = _vn(a_.X, 165, a_.Z)
									a5.CFrame = _cf(a5.Position.X, a7 + 18, a5.Position.Z)
										* (a5.CFrame - a5.CFrame.Position)
								elseif a9 == "Platform" then
									if not self._rescuePart or not self._rescuePart.Parent then
										local p = _iw("Part")
										p.Name = "KatalystHub_VoidPlatform"
										p.Size = _vn(28, 2, 28)
										p.Anchored = _T
										p.CanCollide = _T
										p.Transparency = 0.5
										p.Material = Enum.Material.ForceField
										p.Color = _cr(90, 210, 255)
										p.Parent = ak
										self._rescuePart = au(p)
									end
									self._rescuePart.CFrame = _cf(a5.Position.X, a7 + 4, a5.Position.Z)
									a5.AssemblyLinearVelocity =
										_vn(a5.AssemblyLinearVelocity.X, 0, a5.AssemblyLinearVelocity.Z)
									a5.CFrame = _cf(a5.Position.X, a7 + 9, a5.Position.Z)
										* (a5.CFrame - a5.CFrame.Position)
								else
									a5.AssemblyLinearVelocity = _V3.zero
									if self._lastSafeCFrame then
										a5.CFrame = self._lastSafeCFrame + _vn(0, 3.5, 0)
									else
										a5.CFrame = _cf(a5.Position.X, 60, a5.Position.Z)
									end
								end
							end
							if
								az.UndergroundGuardEnabled
								and not ae.Movement.NoclipEnabled
								and not ae.Movement.FlyEnabled
							then
								local a8 = _mc(_tn(az.UndergroundMaxDepth) or 14, 2, 100)
								local a9 = _RP.new()
								a9.FilterType = Enum.RaycastFilterType.Exclude
								a9.FilterDescendantsInstances = { a3 }
								local a_ = ak:Raycast(a5.Position, _vn(0, a8, 0), a9)
								local ba = ak:Raycast(a5.Position, _vn(0, -12, 0), a9)
								if a_ and a_.Instance and a_.Instance.CanCollide and not ba then
									local bb = ak:Raycast(a5.Position + _vn(0, a8 + 4, 0), _vn(0, -a8 - 2, 0), a9)
									if bb then
										a5.AssemblyLinearVelocity =
											_vn(a5.AssemblyLinearVelocity.X, 0, a5.AssemblyLinearVelocity.Z)
										a5.CFrame = _cf(bb.Position + _vn(0, 3.5, 0)) * (a5.CFrame - a5.CFrame.Position)
									end
								end
							end
						end
					end
					do
						local aT = {
							IsRecording = _F,
							IsPlaying = _F,
							IsPaused = _F,
							ActiveFrames = {},
							RecordStartTime = 0,
							LastSampleTime = 0,
							PlayStartTime = 0,
							PlayIndex = 1,
							CurrentRouteName = "",
							PathVisuals = {},
							LastPlayCrouch = _F,
						}
						aw.Recorder = aT
						local function aU(v)
							return { X = v.X, Y = v.Y, Z = v.Z }
						end
						local function aV(t)
							if type(t) ~= "table" then
								return _V3.zero
							end
							return _vn(_tn(t.X) or 0, _tn(t.Y) or 0, _tn(t.Z) or 0)
						end
						local function aW(cf)
							local aX = cf.LookVector
							return { P = aU(cf.Position), L = aU(aX) }
						end
						local function aX(aY)
							local aZ = aV(aY and aY.P)
							local a2 = aV(aY and aY.L)
							if a2.Magnitude < 1e-4 then
								a2 = _vn(0, 0, -1)
							else
								a2 = a2.Unit
							end
							return _CF.lookAt(aZ, aZ + a2)
						end
						function aT:ClearPathVisuals()
							for _, aY in _ip(self.PathVisuals) do
								_pc(function()
									aY:Destroy()
								end)
							end
							table.clear(self.PathVisuals)
						end
						function aT:BuildPathVisuals(aY)
							self:ClearPathVisuals()
							if not aA.ShowPathPreview or type(aY) ~= "table" or #aY < 2 then
								return
							end
							local aZ = _iw("Folder")
							aZ.Name = "KatalystHub_RecorderPath"
							aZ.Parent = ak
							_tin(self.PathVisuals, au(aZ))
							local a2 = _mx(1, _mf(#aY / 80))
							local a3 = nil
							local a4 = aA.PathColor or _cr(90, 210, 255)
							for i = 1, #aY, a2 do
								local a5 = aY[i]
								local a6 = aV(a5.Position)
								if a3 then
									local a7 = (a6 - a3).Magnitude
									if a7 > 0.15 then
										local a8 = _iw("Part")
										a8.Name = "Seg_" .. _ts(i)
										a8.Anchored = _T
										a8.CanCollide = _F
										a8.CanQuery = _F
										a8.CanTouch = _F
										a8.Material = Enum.Material.Neon
										a8.Color = a4
										a8.Transparency = 0.35
										a8.Size = _vn(0.18, 0.18, a7)
										a8.CFrame = _CF.lookAt((a3 + a6) * 0.5, a6)
										a8.Parent = aZ
									end
								end
								a3 = a6
							end
						end
						function aT:_SetCrouching(aY)
							local aZ = aI(ar)
							if aZ then
								if aZ:GetAttribute("IsCrouching") ~= nil then
									_pc(function()
										aZ:SetAttribute("IsCrouching", aY)
									end)
								end
							end
							self.LastPlayCrouch = aY
						end
						function aT:StartRecording()
							if self.IsPlaying then
								self:StopPlayback()
							end
							table.clear(self.ActiveFrames)
							self.IsRecording = _T
							self.RecordStartTime = os.clock()
							self.LastSampleTime = 0
							self:ClearPathVisuals()
							if ab and ab.Notify then
								as("NotifyRecStart", ab.Notify, ab, "Movement Recorder: recording started", 2.5)
							end
						end
						function aT:StopAndSave(aY)
							self.IsRecording = _F
							local aZ = aR:SanitizeName(aY or ae.Recorder.RouteName or "route_1")
							if #self.ActiveFrames == 0 then
								if ab and ab.Notify then
									as("NotifyRecEmpty", ab.Notify, ab, "Movement Recorder: no frames captured", 2.5)
								end
								return _F
							end
							local a2 = self.ActiveFrames[#self.ActiveFrames].T or 0
							local a3 = {
								Version = 2,
								Name = aZ,
								Duration = a2,
								SampleRateHz = aA.SampleRateHz,
								FrameCount = #self.ActiveFrames,
								Frames = self.ActiveFrames,
							}
							local ok, a4 = aR:SaveRoute(aZ, a3)
							if ok then
								ae.Recorder.SelectedRoute = a4
								self.CurrentRouteName = a4
								if aA.ShowPathPreview then
									self:BuildPathVisuals(self.ActiveFrames)
								end
								if ab and ab.Notify then
									as(
										"NotifyRecSaved",
										ab.Notify,
										ab,
										_sf("Saved route '%s' (%d frames, %.1fs)", a4, #self.ActiveFrames, a2),
										3
									)
								end
								return _T, a4
							end
							return _F
						end
						function aT:LoadRoute(aY)
							local aZ = aY or ae.Recorder.SelectedRoute
							if not aZ or aZ == "" then
								aZ = ae.Recorder.RouteName
							end
							local a2, a3 = aR:LoadRoute(aZ)
							if a2 and type(a2.Frames) == "table" and #a2.Frames > 0 then
								self.ActiveFrames = a2.Frames
								self.CurrentRouteName = a3
								ae.Recorder.SelectedRoute = a3
								if aA.ShowPathPreview then
									self:BuildPathVisuals(self.ActiveFrames)
								end
								return _T, a2
							end
							return _F, nil
						end
						function aT:StartPlayback(aY)
							if self.IsRecording then
								self.IsRecording = _F
							end
							if aY and aY ~= "" then
								self:LoadRoute(aY)
							elseif #self.ActiveFrames == 0 then
								self:LoadRoute(ae.Recorder.SelectedRoute)
							end
							if #self.ActiveFrames < 2 then
								if ab and ab.Notify then
									as(
										"NotifyPlayEmpty",
										ab.Notify,
										ab,
										"Movement Recorder: no valid route loaded",
										2.5
									)
								end
								return _F
							end
							local aZ, _, _, a2 = aL()
							if aZ and a2 then
								local a3 = aV(self.ActiveFrames[1].Position)
								local a4 = _tn(aA.SnapDistance) or 3.5
								if (a2.Position - a3).Magnitude > a4 then
									a2.AssemblyLinearVelocity = _V3.zero
									a2.CFrame = aX({ P = self.ActiveFrames[1].Position, L = self.ActiveFrames[1].Look })
								end
							end
							self.IsPlaying = _T
							self.IsPaused = _F
							self.PlayStartTime = os.clock()
							self.PlayIndex = 1
							if aA.ShowPathPreview then
								self:BuildPathVisuals(self.ActiveFrames)
							end
							return _T
						end
						function aT:StopPlayback()
							if not self.IsPlaying then
								return
							end
							self.IsPlaying = _F
							self.IsPaused = _F
							self:_SetCrouching(_F)
							local _, _, aY = aL()
							if aY then
								_pc(function()
									aY:Move(_V3.zero, _F)
								end)
							end
						end
						function aT:TogglePlayback(aY)
							if self.IsPlaying then
								self:StopPlayback()
								if ab and ab.Notify then
									as("NotifyPlayStop", ab.Notify, ab, "Movement Recorder: playback stopped", 2)
								end
								return _F
							end
							local aZ = self:StartPlayback(aY)
							if aZ and ab and ab.Notify then
								as(
									"NotifyPlayStart",
									ab.Notify,
									ab,
									"Movement Recorder: playing route '" .. _ts(self.CurrentRouteName) .. "'",
									2.5
								)
							end
							return aZ
						end
						function aT:_SampleCurrentFrame(aY)
							local aZ, a2, a3, a4 = aL()
							if not aZ or not a2 or not a3 or not a4 then
								return nil
							end
							local a5 = aH()
							local a6 = a3.MoveDirection
							local a7 = a2:GetAttribute("IsCrouching") == _T
								or am:IsKeyDown(Enum.KeyCode.C)
								or am:IsKeyDown(Enum.KeyCode.LeftControl)
							local a8 = a2:GetAttribute("IsSliding") == _T
							local a9 = a3:GetState() == Enum.HumanoidStateType.Jumping
								or (a3.FloorMaterial == Enum.Material.Air and a4.AssemblyLinearVelocity.Y > 4)
							local a_ = ""
							if ag and ag.GetEquippedWeaponInfo then
								local ba, bb = _pc(ag.GetEquippedWeaponInfo, ag)
								if ba and type(bb) == "table" and bb.Name then
									a_ = _ts(bb.Name)
								end
							end
							return {
								T = aY - self.RecordStartTime,
								Position = aU(a4.Position),
								Look = aU(a4.CFrame.LookVector),
								Velocity = aU(a4.AssemblyLinearVelocity),
								MoveVector = aU(a6),
								Camera = a5 and aW(a5.CFrame) or nil,
								Crouch = a7,
								Slide = a8,
								Jump = a9,
								Equipped = a_,
							}
						end
						function aT:Step()
							local aY = os.clock()
							if self.IsRecording then
								local hz = _mc(_tn(aA.SampleRateHz) or 60, 15, 120)
								if aY - self.LastSampleTime >= (1 / hz) then
									local aZ = self:_SampleCurrentFrame(aY)
									if aZ then
										_tin(self.ActiveFrames, aZ)
										self.LastSampleTime = aY
									end
								end
								return
							end
							if not self.IsPlaying or self.IsPaused then
								return
							end
							local aZ = self.ActiveFrames
							local a2 = #aZ
							if a2 < 2 then
								self:StopPlayback()
								return
							end
							local a3, a4, a5, a6 = aL()
							if not a3 or not a4 or not a5 or not a6 then
								return
							end
							local a7 = _mc(_tn(aA.PlaybackSpeed) or 1.0, 0.2, 4.0)
							local a8 = (aY - self.PlayStartTime) * a7
							local a9 = aZ[a2].T or 0
							if a8 >= a9 then
								local a_ = ae.Recorder.Loop or av("RecLoop", _F)
								if a_ then
									self.PlayStartTime = aY
									self.PlayIndex = 1
									a8 = 0
									if aA.AutoReturnStart then
										a6.AssemblyLinearVelocity = _V3.zero
										a6.CFrame = aX({ P = aZ[1].Position, L = aZ[1].Look })
									end
								else
									self:StopPlayback()
									return
								end
							end
							local a_ = self.PlayIndex
							if a_ < 1 or a_ >= a2 or (aZ[a_].T or 0) > a8 then
								a_ = 1
							end
							while a_ < a2 - 1 and (aZ[a_ + 1].T or 0) <= a8 do
								a_ += 1
							end
							self.PlayIndex = a_
							local fA = aZ[a_]
							local fB = aZ[_mn(a2, a_ + 1)]
							local ba = _mx(1e-4, (fB.T or 0) - (fA.T or 0))
							local bb = _mc((a8 - (fA.T or 0)) / ba, 0, 1)
							local bc = aV(fA.Position)
							local bd = aV(fB.Position)
							local be = bc:Lerp(bd, bb)
							local bf = aV(fA.Look)
							local bh = aV(fB.Look)
							local bi = bf:Lerp(bh, bb)
							if bi.Magnitude < 1e-4 then
								bi = a6.CFrame.LookVector
							else
								bi = bi.Unit
							end
							local bj = aV(fA.Velocity)
							local bk = aV(fB.Velocity)
							local bl = bj:Lerp(bk, bb)
							a6.CFrame = _CF.lookAt(be, be + bi)
							a6.AssemblyLinearVelocity = bl
							if aA.PlayEmulateKeys then
								local mv = aV(fA.MoveVector)
								if mv.Magnitude > 1e-3 then
									a5:Move(mv, _F)
								else
									a5:Move(_V3.zero, _F)
								end
								if fA.Crouch ~= self.LastPlayCrouch then
									self:_SetCrouching(fA.Crouch == _T)
								end
								if fA.Jump and not (a_ > 1 and aZ[a_ - 1].Jump) then
									a5:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end
							if aA.PlayCamera and fA.Camera then
								local bm = aH()
								if bm and not ae.Camera.ThirdPerson then
									local bn = aX(fA.Camera)
									local bo = fB.Camera and aX(fB.Camera) or bn
									bm.CFrame = bn:Lerp(bo, bb)
								end
							end
						end
					end
					do
						local aT = {}
						aT.__index = aT
						function aT.new(aU)
							local self = _sm({}, aT)
							self._rootPart = aU
							self._serverCFrame = aU and aU.CFrame or _cf()
							self._clientCFrame = aU and aU.CFrame or _cf()
							self._active = _F
							self._phase = 0
							self._jitterTick = 0
							return self
						end
						function aT:SetServerCFrame(cf)
							self._serverCFrame = cf
						end
						function aT:GetServerCFrame()
							return self._serverCFrame
						end
						function aT:GetClientCFrame()
							return self._clientCFrame
						end
						function aT:_RenderStepUpdate()
							if not self._active then
								return
							end
							local aU = self._rootPart
							if aU and aU.Parent and self._clientCFrame then
								aU.CFrame = self._clientCFrame
							end
						end
						function aT:HeartbeatUpdate(dt)
							local aU = self._rootPart
							if not aU or not aU.Parent then
								self._active = _F
								return
							end
							self._clientCFrame = aU.CFrame
							if not aC.RootDesyncEnabled then
								self._serverCFrame = self._clientCFrame
								self._active = _F
								return
							end
							self._active = _T
							self._phase += (dt or 0.016) * (_tn(aC.OrbitSpeed) or 12)
							local aV = aC.Mode or "Orbit"
							local aW = self._clientCFrame
							local aX = aW
							if aV == "Orbit" then
								local aY = _tn(aC.OrbitRadius) or 5.5
								local ox = math.cos(self._phase) * aY
								local oz = math.sin(self._phase) * aY
								local oy = _tn(aC.OffsetY) or 0
								aX = aW * _cf(ox, oy, oz) * _ca(0, self._phase, 0)
							elseif aV == "RandomJitter" then
								local jr = _tn(aC.JitterRadius) or 4.0
								local rx = (math.random() * 2 - 1) * jr
								local rz = (math.random() * 2 - 1) * jr
								local ry = (_tn(aC.OffsetY) or 0)
								aX = aW + _vn(rx, ry, rz)
							elseif aV == "Offset" then
								local ox = _tn(aC.OffsetX) or 0
								local oy = _tn(aC.OffsetY) or -4
								local oz = _tn(aC.OffsetZ) or 0
								aX = aW * _cf(ox, oy, oz)
							elseif aV == "Flip" then
								self._jitterTick = (self._jitterTick + 1) % 2
								local aY = _tn(aC.OrbitRadius) or 5.5
								local aZ = (self._jitterTick == 0) and 1 or -1
								aX = aW * _cf(aZ * aY, _tn(aC.OffsetY) or 0, 0) * _ca(0, math.pi, 0)
							elseif aV == "ServerFreeze" then
								if (self._serverCFrame.Position - aW.Position).Magnitude > 120 then
									self._serverCFrame = aW
								end
								aX = self._serverCFrame
							elseif aV == "VelocityPulse" then
								local aY = math.sin(self._phase * 2) * (_tn(aC.OrbitRadius) or 5.5)
								aX = aW + aW.LookVector * aY + _vn(0, _tn(aC.OffsetY) or 0, 0)
							end
							self._serverCFrame = aX
							aU.CFrame = aX
						end
						function aT:Destroy()
							if self._active and self._rootPart and self._rootPart.Parent and self._clientCFrame then
								_pc(function()
									self._rootPart.CFrame = self._clientCFrame
								end)
							end
							self._active = _F
							self._rootPart = nil
						end
						local aU = {
							_spinAngle = 0,
							_jitterFlip = _F,
							_lastJitterAt = 0,
							_lastRemoteAt = 0,
							_rootDesync = nil,
							_visualizerModel = nil,
							_visualizerPart = nil,
							_savedAutoRotate = nil,
							_lastDesyncRoot = nil,
							_chokeCounter = 0,
							_isChoking = _F,
							_lastFakeLagApplied = _F,
							_viewAngles = { Kind = "Normalized", Pitch = 0, Yaw = 0 },
						}
						aw.AntiAim = aU
						aw.RootDesync = aT
						function aU:GetRootDesync()
							return self._rootDesync
						end
						function aU:GetViewAngles()
							return self._viewAngles
						end
						function aU:_DestroyVisualizer()
							if self._visualizerModel then
								_pc(function()
									self._visualizerModel:Destroy()
								end)
								self._visualizerModel = nil
							end
							self._visualizerPart = nil
						end
						function aU:_UpdateVisualizer(aV)
							if not aC.VisualizerEnabled or not (aC.RootDesyncEnabled or aB.Enabled) then
								self:_DestroyVisualizer()
								return
							end
							if not self._visualizerModel or not self._visualizerModel.Parent then
								local aW = _iw("Model")
								aW.Name = "KatalystHub_DesyncGhost"
								aW.Archivable = _F
								local aX = _iw("Part")
								aX.Name = "TorsoProxy"
								aX.Anchored = _T
								aX.CanCollide = _F
								aX.CanQuery = _F
								aX.CanTouch = _F
								aX.Size = _vn(2.2, 4.8, 1.4)
								aX.Material = Enum.Material.ForceField
								aX.Color = aC.VisualizerColor or _cr(145, 95, 255)
								aX.Transparency = _mc(_tn(aC.VisualizerTransparency) or 0.55, 0.1, 0.95)
								aX.Parent = aW
								local aY = _iw("Part")
								aY.Name = "HeadProxy"
								aY.Anchored = _T
								aY.CanCollide = _F
								aY.CanQuery = _F
								aY.CanTouch = _F
								aY.Shape = Enum.PartType.Ball
								aY.Size = _vn(1.3, 1.3, 1.3)
								aY.Material = Enum.Material.Neon
								aY.Color = aC.VisualizerColor or _cr(145, 95, 255)
								aY.Transparency = _mc(_tn(aC.VisualizerTransparency) or 0.55, 0.1, 0.95)
								aY.Parent = aW
								local hl = _iw("Highlight")
								hl.FillColor = aC.VisualizerColor or _cr(145, 95, 255)
								hl.OutlineColor = _cn(1, 1, 1)
								hl.FillTransparency = 0.6
								hl.OutlineTransparency = 0.1
								hl.Parent = aW
								aW.Parent = ak
								self._visualizerModel = au(aW)
								self._visualizerPart = aX
							end
							local aW = aC.VisualizerColor or _cr(145, 95, 255)
							local aX = _mc(_tn(aC.VisualizerTransparency) or 0.55, 0.1, 0.95)
							local aY = self._visualizerModel:FindFirstChild("TorsoProxy")
							local aZ = self._visualizerModel:FindFirstChild("HeadProxy")
							if aY and aY:IsA("BasePart") then
								aY.CFrame = aV
								aY.Color = aW
								aY.Transparency = aX
							end
							if aZ and aZ:IsA("BasePart") then
								aZ.CFrame = aV * _cf(0, 2.6, 0)
								aZ.Color = aW
								aZ.Transparency = aX
							end
						end
						function aU:_ApplyNetworkSleep(aV, aW)
							if type(sethiddenproperty) == "function" then
								_pc(sethiddenproperty, aV, "NetworkIsSleeping", aW)
							end
							self._isChoking = aW
						end
						function aU:Restore()
							if self._rootDesync then
								self._rootDesync:Destroy()
								self._rootDesync = nil
							end
							self._lastDesyncRoot = nil
							self:_DestroyVisualizer()
							local _, _, aV, aW = aL()
							if aV and self._savedAutoRotate ~= nil then
								_pc(function()
									aV.AutoRotate = self._savedAutoRotate
								end)
							elseif aV then
								_pc(function()
									aV.AutoRotate = _T
								end)
							end
							self._savedAutoRotate = nil
							if aW and self._lastFakeLagApplied then
								self:_ApplyNetworkSleep(aW, _F)
							end
							self._lastFakeLagApplied = _F
							self._chokeCounter = 0
						end
						function aU:_ComputeTargetYawPitch(dt, aV)
							local aW = os.clock()
							local aX = aH()
							local aY = 0
							if aX then
								local _, y = aX.CFrame:ToEulerAnglesYXZ()
								aY = math.deg(y)
							elseif aV then
								local _, y = aV.CFrame:ToEulerAnglesYXZ()
								aY = math.deg(y)
							end
							local aZ = aB.YawMode or "Spin"
							local a2 = ae.Movement.SpinBotEnabled or av("SpinEn", _F)
							local a3 = _tn(aB.SpinSpeed) or _tn(ae.Movement.SpinSpeed) or _tn(av("SpinSpeed", 25)) or 25
							local a4 = aY
							if aZ == "Spin" or (a2 and not aB.Enabled) then
								self._spinAngle = (self._spinAngle + a3 * 36 * (dt or 0.016)) % 360
								a4 = aM(self._spinAngle)
							elseif aZ == "Jitter" then
								local a5 = _mx(1, _tn(aB.JitterRate) or 18)
								if aW - self._lastJitterAt >= (1 / a5) then
									self._lastJitterAt = aW
									self._jitterFlip = not self._jitterFlip
								end
								local a6 = _tn(aB.JitterAngle) or 65
								local a7 = self._jitterFlip and 1 or -1
								a4 = aM(aY + (_tn(aB.YawOffset) or 180) + a7 * a6)
							elseif aZ == "Random" then
								a4 = aM(math.random() * 360 - 180)
							elseif aZ == "Backward" then
								a4 = aM(aY + 180)
							elseif aZ == "Target" then
								local a5 = nil
								if ag and ag.SelectBestTarget then
									local a6, a7 =
										_pc(ag.SelectBestTarget, ag, { Fov = 180, MaxDistance = 500, VisibleOnly = _F })
									if a6 and a7 then
										a5 = a7
									end
								end
								local a6 = a5 and aK(a5.Character)
								if a6 and aV then
									local a7 = a6.Position - aV.Position
									local a8 = _vn(a7.X, 0, a7.Z)
									if a8.Magnitude > 1e-3 then
										local a9 = _CF.lookAt(_V3.zero, a8.Unit)
										local _, ty = a9:ToEulerAnglesYXZ()
										a4 = aM(math.deg(ty) + (_tn(aB.YawOffset) or 180))
									end
								else
									a4 = aM(aY + (_tn(aB.YawOffset) or 180))
								end
							elseif aZ == "Manual" then
								a4 = aM(aY + (_tn(aB.YawOffset) or 0))
							end
							local a5 = aB.PitchMode or "Down"
							local a6 = _tn(ae.Movement.SpinPitch) or _tn(av("SpinPitch", 0)) or 0
							if aB.Enabled then
								if a5 == "Down" then
									a6 = -89
								elseif a5 == "Up" then
									a6 = 89
								elseif a5 == "Zero" then
									a6 = 0
								elseif a5 == "Jitter" then
									local a7 = _tn(aB.PitchJitterMin) or -89
									local a8 = _tn(aB.PitchJitterMax) or 89
									a6 = self._jitterFlip and a7 or a8
								elseif a5 == "Sine" then
									a6 = math.sin(aW * 10) * 85
								elseif a5 == "Manual" then
									a6 = _tn(aB.PitchAngle) or -85
								end
							end
							self._viewAngles = aO(_mr(a6), _mr(a4))
							return self._viewAngles.Pitch, self._viewAngles.Yaw
						end
						function aU:StepRender(dt)
							if self._rootDesync then
								self._rootDesync:_RenderStepUpdate(dt)
							end
						end
						function aU:StepHeartbeat(dt)
							local aV, _, aW, aX = aL()
							if not aV or not aW or not aX then
								if self._rootDesync then
									self._rootDesync:Destroy()
									self._rootDesync = nil
								end
								self._lastDesyncRoot = nil
								self:_DestroyVisualizer()
								return
							end
							local aY = ae.Movement.SpinBotEnabled or av("SpinEn", _F)
							local aZ = aB.Enabled or aY
							local a2 = aC.RootDesyncEnabled
							local a3 = aB.CharJitterEnabled
							if a2 or aC.VisualizerEnabled then
								if self._lastDesyncRoot ~= aX or not self._rootDesync then
									if self._rootDesync then
										self._rootDesync:Destroy()
									end
									self._rootDesync = aT.new(aX)
									self._lastDesyncRoot = aX
								end
							elseif self._rootDesync then
								self._rootDesync:Destroy()
								self._rootDesync = nil
								self._lastDesyncRoot = nil
							end
							if aC.FakeLagEnabled then
								self._lastFakeLagApplied = _T
								local a4 = _mc(_mf(_tn(aC.FakeLagChokeTicks) or 8), 1, 32)
								if aC.FakeLagAdaptive then
									local a5 = aX.AssemblyLinearVelocity.Magnitude
									a4 = _mc(_mf(14 - a5 * 0.15), 2, 24)
								end
								self._chokeCounter = (self._chokeCounter + 1) % (a4 + 1)
								self:_ApplyNetworkSleep(aX, self._chokeCounter ~= 0)
							elseif self._lastFakeLagApplied then
								self:_ApplyNetworkSleep(aX, _F)
								self._lastFakeLagApplied = _F
								self._chokeCounter = 0
							end
							if aZ then
								local a4, a5 = self:_ComputeTargetYawPitch(dt, aX)
								if aB.ApplyToCharacter then
									if self._savedAutoRotate == nil then
										self._savedAutoRotate = aW.AutoRotate
									end
									aW.AutoRotate = _F
									local a6 = aX.Position
									aX.CFrame = _cf(a6) * _ca(0, _mr(a5), 0)
								end
								if aB.ApplyToRemote and ag and ag.GetRemote then
									local a6 = os.clock()
									local hz = _mc(_tn(aB.RemoteThrottleHz) or 20, 1, 60)
									if a6 - self._lastRemoteAt >= (1 / hz) then
										self._lastRemoteAt = a6
										local a7 = ag:GetRemote("UpdateCameraRotationRemote")
										if a7 and a7:IsA("RemoteEvent") then
											_pc(function()
												a7:FireServer(_mr(a4), _mr(a5))
											end)
										end
									end
								end
							elseif self._savedAutoRotate ~= nil then
								aW.AutoRotate = self._savedAutoRotate
								self._savedAutoRotate = nil
							end
							if a3 then
								local jr = _tn(aB.CharJitterRadius) or 0.45
								local jy = _tn(aB.CharJitterVertical) or 0.15
								local rx = (math.random() * 2 - 1) * jr
								local rz = (math.random() * 2 - 1) * jr
								local ry = (math.random() * 2 - 1) * jy
								if self._rootDesync and a2 then
									aX.CFrame = aX.CFrame + _vn(rx, ry, rz)
								else
									aX.CFrame = aX.CFrame + _vn(rx, ry, rz)
								end
							end
							if self._rootDesync then
								self._rootDesync:HeartbeatUpdate(dt)
								self:_UpdateVisualizer(self._rootDesync:GetServerCFrame())
							else
								self:_DestroyVisualizer()
							end
						end
					end
					do
						local aT =
							{ _originals = {}, _outlines = {}, _headScaleOriginals = {}, _wasEnabled = _F, _wasHeadScale = _F }
						aw.Hitbox = aT
						local aU = {
							Head = { "Head", "HitboxHead", "HitboxHeadSmall" },
							HitboxHead = { "HitboxHead", "HitboxHeadSmall" },
							UpperTorso = { "UpperTorso", "Torso", "HitboxBody" },
							HumanoidRootPart = { "HumanoidRootPart" },
							All = { "Head", "HitboxHead", "HitboxBody", "UpperTorso", "Torso", "HumanoidRootPart" },
						}
						function aT:_RestorePart(aV)
							local aW = self._originals[aV]
							if aW and aV and aV.Parent and aV:IsA("BasePart") then
								_pc(function()
									aV.Size = aW.Size
									aV.Transparency = aW.Transparency
									aV.CanCollide = aW.CanCollide
									aV.Massless = aW.Massless
								end)
							end
							self._originals[aV] = nil
							local aX = self._outlines[aV]
							if aX then
								_pc(function()
									aX:Destroy()
								end)
								self._outlines[aV] = nil
							end
						end
						function aT:RestoreAll()
							for aV in _pr(self._originals) do
								self:_RestorePart(aV)
							end
							table.clear(self._originals)
							for aV, aW in _pr(self._outlines) do
								_pc(function()
									aW:Destroy()
								end)
								self._outlines[aV] = nil
							end
							for nv, aV in _pr(self._headScaleOriginals) do
								if nv and nv.Parent and nv:IsA("NumberValue") then
									_pc(function()
										nv.Value = aV
									end)
								end
							end
							table.clear(self._headScaleOriginals)
							self._wasEnabled = _F
							self._wasHeadScale = _F
						end
						function aT:Step()
							for aV in _pr(self._originals) do
								if not aV or not aV.Parent then
									self:_RestorePart(aV)
								end
							end
							if aD.HeadScaleEnabled then
								self._wasHeadScale = _T
								local aV = _mc(_tn(aD.HeadScaleFactor) or 3.0, 0.5, 10)
								for _, aW in _ip(aj:GetPlayers()) do
									if aW ~= ar and aW.Character then
										local aX = (not aD.TeamCheck) or (not ag or not ag.IsEnemy or ag:IsEnemy(aW))
										local hs = aW.Character:FindFirstChild("HeadScale")
										if hs and hs:IsA("NumberValue") then
											if aX then
												if self._headScaleOriginals[hs] == nil then
													self._headScaleOriginals[hs] = hs.Value
												end
												if _ma(hs.Value - aV) > 0.01 then
													hs.Value = aV
												end
											elseif self._headScaleOriginals[hs] ~= nil then
												hs.Value = self._headScaleOriginals[hs]
												self._headScaleOriginals[hs] = nil
											end
										end
									end
								end
							elseif self._wasHeadScale then
								for nv, aV in _pr(self._headScaleOriginals) do
									if nv and nv.Parent and nv:IsA("NumberValue") then
										_pc(function()
											nv.Value = aV
										end)
									end
								end
								table.clear(self._headScaleOriginals)
								self._wasHeadScale = _F
							end
							if not aD.Enabled then
								if self._wasEnabled then
									for aV in _pr(self._originals) do
										self:_RestorePart(aV)
									end
									self._wasEnabled = _F
								end
								return
							end
							self._wasEnabled = _T
							local aV = aU[aD.TargetPart or "Head"] or aU.Head
							local aW = {}
							for _, n in _ip(aV) do
								aW[n] = _T
							end
							local aX = {}
							local aY = aD.UniformScale ~= _F
							local aZ = _mc(_tn(aD.SizeMultiplier) or 2.4, 1.0, 12.0)
							local a2 = _vn(
								_mc(_tn(aD.SizeX) or 4.5, 1, 25),
								_mc(_tn(aD.SizeY) or 4.5, 1, 25),
								_mc(_tn(aD.SizeZ) or 4.5, 1, 25)
							)
							local a3 = _mc(_tn(aD.Transparency) or 0.65, 0, 1)
							local a4 = aD.CanCollide == _T
							local a5 = aD.ShowOutline == _T
							local a6 = aD.OutlineColor or _cr(255, 85, 110)
							for _, a7 in _ip(aj:GetPlayers()) do
								if a7 ~= ar then
									local a8 = a7.Character
									local a9 = (not aD.TeamCheck) or (not ag or not ag.IsEnemy or ag:IsEnemy(a7))
									local a_ = (not ag or not ag.IsPlayerAlive or ag:IsPlayerAlive(a7))
									if a8 and a9 and a_ then
										for _, ba in _ip(a8:GetChildren()) do
											if ba:IsA("BasePart") and aW[ba.Name] then
												aX[ba] = _T
												if not self._originals[ba] then
													self._originals[ba] = {
														Size = ba.Size,
														Transparency = ba.Transparency,
														CanCollide = ba.CanCollide,
														Massless = ba.Massless,
													}
												end
												local bb = self._originals[ba]
												local bc = aY and (bb.Size * aZ) or a2
												if (ba.Size - bc).Magnitude > 0.05 then
													ba.Size = bc
												end
												ba.Transparency = a3
												ba.CanCollide = a4
												ba.Massless = _T
												if a5 then
													local bd = self._outlines[ba]
													if not bd or not bd.Parent then
														bd = _iw("SelectionBox")
														bd.Name = "KatalystHub_HitboxOutline"
														bd.LineThickness = 0.03
														bd.SurfaceTransparency = 0.85
														bd.Adornee = ba
														bd.Parent = ba
														self._outlines[ba] = au(bd)
													end
													bd.Color3 = a6
													bd.SurfaceColor3 = a6
												elseif self._outlines[ba] then
													_pc(function()
														self._outlines[ba]:Destroy()
													end)
													self._outlines[ba] = nil
												end
											end
										end
									end
								end
							end
							for a7 in _pr(self._originals) do
								if not aX[a7] then
									self:_RestorePart(a7)
								end
							end
						end
						local aV = {
							_saved = nil,
							_savedZoom = nil,
							_distSpring = aQ.new(12),
							_wasThirdPerson = _F,
							_wasFOV = _F,
							_localTransparencyParts = {},
						}
						aw.Camera = aV
						function aV:_CaptureDefaults()
							if not self._savedZoom and ar then
								self._savedZoom = {
									CameraMode = ar.CameraMode,
									MinZoom = ar.CameraMinZoomDistance,
									MaxZoom = ar.CameraMaxZoomDistance,
								}
							end
							local aW = aH()
							if aW and not self._saved then
								self._saved = { FOV = aW.FieldOfView }
							end
						end
						function aV:Restore()
							local aW = aI(ar)
							local aX = aJ(aW)
							if aX then
								_pc(function()
									aX.CameraOffset = _V3.zero
								end)
							end
							for aY, aZ in _pr(self._localTransparencyParts) do
								if aY and aY.Parent and aY:IsA("BasePart") then
									_pc(function()
										aY.LocalTransparencyModifier = aZ
									end)
								end
							end
							table.clear(self._localTransparencyParts)
							if ar and self._savedZoom then
								_pc(function()
									ar.CameraMode = self._savedZoom.CameraMode
									ar.CameraMinZoomDistance = self._savedZoom.MinZoom
									ar.CameraMaxZoomDistance = self._savedZoom.MaxZoom
								end)
								self._savedZoom = nil
							end
							local aY = aH()
							if aY and self._saved and self._wasFOV then
								_pc(function()
									aY.FieldOfView = self._saved.FOV
								end)
							end
							self._saved = nil
							self._wasThirdPerson = _F
							self._wasFOV = _F
						end
						function aV:StepRender(dt)
							local aW = aH()
							if not aW then
								return
							end
							self:_CaptureDefaults()
							if aE.FOVEnabled then
								self._wasFOV = _T
								local aX = _mc(_tn(aE.FOVValue) or 90, 30, 120)
								if _ma(aW.FieldOfView - aX) > 0.05 then
									aW.FieldOfView = aX
								end
							elseif self._wasFOV and self._saved then
								aW.FieldOfView = self._saved.FOV
								self._wasFOV = _F
							end
							local aX = ae.Camera.ThirdPerson == _T
							if not aX then
								if self._wasThirdPerson then
									local aY = aI(ar)
									local aZ = aJ(aY)
									if aZ then
										aZ.CameraOffset = _V3.zero
									end
									for a2, a3 in _pr(self._localTransparencyParts) do
										if a2 and a2.Parent and a2:IsA("BasePart") then
											a2.LocalTransparencyModifier = a3
										end
									end
									table.clear(self._localTransparencyParts)
									if ar and self._savedZoom then
										ar.CameraMode = self._savedZoom.CameraMode
										ar.CameraMinZoomDistance = self._savedZoom.MinZoom
										ar.CameraMaxZoomDistance = self._savedZoom.MaxZoom
									end
									self._wasThirdPerson = _F
								end
								return
							end
							self._wasThirdPerson = _T
							local aY = aI(ar)
							local aZ = aJ(aY)
							local a2 = aK(aY)
							local a3 = _mc(_tn(aE.Distance) or _tn(ae.Camera.ThirdPersonDistance) or 12, 3, 40)
							ae.Camera.ThirdPersonDistance = a3
							self._distSpring:SetSpeed(_mc(_tn(aE.SpringSmoothness) or 16, 2, 60))
							self._distSpring:SetTarget(a3, _T)
							local a4 = _mx(2, self._distSpring:GetPosition())
							local a5 = aE.ThirdPersonMode or "Native"
							if ar then
								ar.CameraMode = Enum.CameraMode.Classic
								if a5 == "Native" then
									ar.CameraMinZoomDistance = a4
									ar.CameraMaxZoomDistance = a4
								end
							end
							if aY then
								for _, a6 in _ip(aY:GetDescendants()) do
									if a6:IsA("BasePart") and a6.Name ~= "HumanoidRootPart" then
										if self._localTransparencyParts[a6] == nil then
											self._localTransparencyParts[a6] = a6.LocalTransparencyModifier
										end
										if aE.HideHeadReplica and (a6.Name == "Head" or a6.Name:find("Head")) then
											a6.LocalTransparencyModifier = 1
										else
											a6.LocalTransparencyModifier = 0
										end
									end
								end
							end
							local ox = _tn(aE.OffsetX) or 1.75
							local oy = _tn(aE.OffsetY) or 0.85
							local oz = _tn(aE.OffsetZ) or 0
							if a5 == "CameraOffset" or a5 == "Replica" then
								if a2 and aY then
									local a6 = a2.Position + _vn(0, 1.5, 0)
									local a7 = aW.CFrame - aW.CFrame.Position
									local a8 = a7:VectorToWorldSpace(_vn(ox, oy, a4 + oz))
									if aE.CollisionCheck then
										local a9 = _RP.new()
										a9.FilterType = Enum.RaycastFilterType.Exclude
										a9.FilterDescendantsInstances = { aY }
										local a_ = ak:Raycast(a6, a8, a9)
										if a_ then
											a8 = a8.Unit * _mx(1.2, (a_.Position - a6).Magnitude - 0.5)
										end
									end
									aW.CFrame = _cf(a6 + a8) * a7
								end
							elseif aZ then
								aZ.CameraOffset = _vn(ox, oy, oz)
							end
						end
					end
					do
						local aT = {
							_originalUiTexts = {},
							_descriptionByUserId = {},
							_originalLocalDescription = nil,
							_appliedAvatarUserId = nil,
							_lastUiScanAt = 0,
							_lastPingTickAt = 0,
							_currentSpoofPing = 35,
							_lastDeviceSent = nil,
							_wasNameActive = _F,
							_wasDeviceActive = _F,
						}
						aw.Spoofer = aT
						local function aU()
							return aF.NameEnabled or ae.Spoofer.PlayerSpoof == _T
						end
						local function aV()
							local v = aF.LocalName
							if type(v) == "string" and #v > 0 then
								return v
							end
							return _ts(ae.Spoofer.SpoofLocalName or "ZeroPlayer")
						end
						local function aW()
							local v = aF.LocalDisplayName
							if type(v) == "string" and #v > 0 then
								return v
							end
							return _ts(ae.Spoofer.SpoofLocalDisplay or "KatalystHub")
						end
						function aT:GetSpoofedDescription(aX)
							if self._descriptionByUserId[aX] then
								return self._descriptionByUserId[aX]
							end
							local ok, aY = _pc(aj.GetHumanoidDescriptionFromUserIdAsync, aj, aX)
							if ok and aY then
								self._descriptionByUserId[aX] = aY
								return aY
							end
							return nil
						end
						function aT:ApplyAvatarSpoof(aX)
							local aY = aI(ar)
							local aZ = aJ(aY)
							if not aZ then
								return _F
							end
							local a2 = _mf(_tn(aX or aF.AvatarUserId) or 1)
							if self._appliedAvatarUserId == a2 then
								return _T
							end
							if not self._originalLocalDescription then
								local a3, a4 = _pc(function()
									return aZ:GetAppliedDescription()
								end)
								if a3 and a4 then
									self._originalLocalDescription = a4
								end
							end
							local a3 = self:GetSpoofedDescription(a2)
							if a3 then
								local a4 = _pc(function()
									aZ:ApplyDescription(a3)
								end)
								if a4 then
									self._appliedAvatarUserId = a2
									return _T
								end
							end
							return _F
						end
						function aT:RestoreAvatar()
							if not self._appliedAvatarUserId then
								return
							end
							local aX = aJ(aI(ar))
							if aX and self._originalLocalDescription then
								_pc(function()
									aX:ApplyDescription(self._originalLocalDescription)
								end)
							end
							self._appliedAvatarUserId = nil
						end
						function aT:GetCurrentPingMs()
							if aF.PingSpoofEnabled then
								return self._currentSpoofPing
							end
							local ok, aX = _pc(function()
								return _mf(aq.Network.ServerStatsItem["Data Ping"]:GetValue())
							end)
							if ok and type(aX) == "number" then
								return aX
							end
							return 0
						end
						function aT:_RewriteGuiTexts()
							if not ar then
								return
							end
							local pg = ar:FindFirstChildOfClass("PlayerGui")
							if not pg then
								return
							end
							local aX = ar.Name
							local aY = ar.DisplayName
							local aZ = aV()
							local a2 = aW()
							local a3 = aF.SpoofOthers or ae.Spoofer.SpoofOthers == _T
							local a4 = _ts(aF.OtherPrefix or "Agent_")
							local a5 = {}
							if a3 then
								local a6 = 1
								for _, a7 in _ip(aj:GetPlayers()) do
									if a7 ~= ar then
										a5[a7.Name] = a4 .. _ts(a6)
										if a7.DisplayName ~= "" and a7.DisplayName ~= a7.Name then
											a5[a7.DisplayName] = a4 .. _ts(a6)
										end
										a6 += 1
									end
								end
							end
							local a6 = { pg }
							for _, a7 in _ip(aj:GetPlayers()) do
								if a7.Character then
									_tin(a6, a7.Character)
								end
							end
							local function a7(s)
								return (s:gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
							end
							local function a8(s)
								return (s:gsub("%%", "%%%%"))
							end
							local a9 = pg:FindFirstChild("KatalystHub")
							for _, a_ in _ip(a6) do
								for _, ba in _ip(a_:GetDescendants()) do
									if
										(ba:IsA("TextLabel") or ba:IsA("TextButton"))
										and (not a9 or not ba:IsDescendantOf(a9))
									then
										local bb, bc = _pc(function()
											return ba:FindFirstAncestorOfClass("ScreenGui")
										end)
										local bd = bb
											and bc
											and (
												bc.Name:find("Zero")
												or bc.Name:find("Obsidian")
												or bc.Name:find("Linoria")
											)
										if not bd then
											local be = ba.Text
											if type(be) == "string" and #be > 0 then
												local bf = be
												if aU() then
													if aX ~= "" and aX ~= aZ and bf:find(aX, 1, _T) then
														bf = bf:gsub(a7(aX), a8(aZ))
													end
													if aY ~= "" and aY ~= a2 and bf:find(aY, 1, _T) then
														bf = bf:gsub(a7(aY), a8(a2))
													end
												end
												if a3 then
													for bh, bi in _pr(a5) do
														if bh ~= "" and bf:find(bh, 1, _T) then
															bf = bf:gsub(a7(bh), a8(bi))
														end
													end
												end
												if bf ~= be then
													if self._originalUiTexts[ba] == nil then
														self._originalUiTexts[ba] = be
													end
													ba.Text = bf
												end
											end
										end
									end
								end
							end
						end
						function aT:RestoreTexts()
							for aX, aY in _pr(self._originalUiTexts) do
								if aX and aX.Parent then
									_pc(function()
										aX.Text = aY
									end)
								end
							end
							table.clear(self._originalUiTexts)
							self._wasNameActive = _F
						end
						function aT:ApplyDeviceSpoof()
							local aX = aF.DeviceSpoofEnabled or ae.Spoofer.DeviceSpoof == _T
							if not aX then
								if self._wasDeviceActive then
									if ar then
										_pc(function()
											ar:SetAttribute("DeviceType", nil)
											ar:SetAttribute("SpoofedDevice", nil)
										end)
									end
									self._lastDeviceSent = nil
									self._wasDeviceActive = _F
								end
								return
							end
							self._wasDeviceActive = _T
							local aY = _ts(aF.DeviceType or ae.Spoofer.DeviceType or "PC")
							ae.Spoofer.DeviceSpoof = _T
							ae.Spoofer.DeviceType = aY
							if ar then
								_pc(function()
									ar:SetAttribute("SpoofedDevice", aY)
								end)
							end
							if self._lastDeviceSent ~= aY then
								self._lastDeviceSent = aY
								if ag and ag.GetRemote then
									local aZ = ag:GetRemote("SetDeviceRemote") or ag:GetRemote("UpdateDeviceRemote")
									if aZ and aZ:IsA("RemoteEvent") then
										_pc(function()
											aZ:FireServer(aY)
										end)
									end
								end
							end
						end
						function aT:Restore()
							self:RestoreTexts()
							self:RestoreAvatar()
							if self._wasDeviceActive and ar then
								_pc(function()
									ar:SetAttribute("SpoofedDevice", nil)
								end)
							end
							self._wasDeviceActive = _F
							self._lastDeviceSent = nil
						end
						function aT:Step()
							local aX = os.clock()
							if aF.PingSpoofEnabled then
								local hz = _mc(_tn(aF.PingJitterHz) or 4, 0.5, 30)
								if aX - self._lastPingTickAt >= (1 / hz) then
									self._lastPingTickAt = aX
									local aY = _mc(_mf(_tn(aF.PingMinMs) or 28), 0, 2000)
									local aZ = _mc(_mf(_tn(aF.PingMaxMs) or 46), aY, 2000)
									self._currentSpoofPing = math.random(aY, aZ)
									if ar then
										_pc(function()
											ar:SetAttribute("SpoofedPing", self._currentSpoofPing)
										end)
									end
									if ag and ag.GetRemote then
										local a2 = ag:GetRemote("UpdatePingRemote")
										if a2 and a2:IsA("RemoteEvent") then
											_pc(function()
												a2:FireServer(self._currentSpoofPing)
											end)
										end
									end
								end
							end
							if aU() or aF.SpoofOthers then
								self._wasNameActive = _T
								ae.Spoofer.PlayerSpoof = aF.NameEnabled or ae.Spoofer.PlayerSpoof
								ae.Spoofer.SpoofLocalName = aV()
								ae.Spoofer.SpoofLocalDisplay = aW()
								ae.Spoofer.SpoofOthers = aF.SpoofOthers or ae.Spoofer.SpoofOthers
								if aX - self._lastUiScanAt >= 0.35 then
									self._lastUiScanAt = aX
									self:_RewriteGuiTexts()
								end
							elseif self._wasNameActive then
								self:RestoreTexts()
							end
							if aF.AvatarSpoofEnabled then
								local aY = _tn(aF.AvatarUserId) or 1
								if self._appliedAvatarUserId ~= aY then
									_tks(function()
										self:ApplyAvatarSpoof(aY)
									end)
								end
							elseif self._appliedAvatarUserId ~= nil then
								self:RestoreAvatar()
							end
							self:ApplyDeviceSpoof()
						end
					end
					do
						local function aT(aU)
							if not ab then
								return _F
							end
							local aV = (not ab.Options) or (ab.Options[aU] == nil)
							local aW = (not ab.Toggles) or (ab.Toggles[aU] == nil)
							return aV and aW
						end
						local function aU(gb, aV, aW)
							if not gb or not gb.AddToggle or not aT(aV) then
								return nil
							end
							return gb:AddToggle(aV, aW)
						end
						local function aV(gb, aW, aX)
							if not gb or not gb.AddSlider or not aT(aW) then
								return nil
							end
							return gb:AddSlider(aW, aX)
						end
						local function aW(gb, aX, aY)
							if not gb or not gb.AddDropdown or not aT(aX) then
								return nil
							end
							return gb:AddDropdown(aX, aY)
						end
						local function aX(gb, aY, aZ)
							if not gb or not gb.AddInput or not aT(aY) then
								return nil
							end
							return gb:AddInput(aY, aZ)
						end
						local aY = ac and ac.TabMove
						if aY and aY.AddGroupbox then
							local aZ = aY:AddGroupbox("Advanced Movement & Physics", "wind")
							if aZ then
								aW(aZ, "MoveWalkMode", {
									Text = "Speed Mode",
									Values = { "Native", "CFrame", "Velocity", "Hybrid" },
									Default = az.WalkMode,
									Callback = function(v)
										az.WalkMode = v
									end,
								})
								aV(aZ, "MoveCFrameSpeed", {
									Text = "CFrame Walk Speed",
									Min = 8,
									Max = 200,
									Default = az.CFrameSpeed,
									Suffix = " st/s",
									Callback = function(v)
										az.CFrameSpeed = v
									end,
								})
								aV(aZ, "MoveSprintMult", {
									Text = "Shift Sprint Multiplier",
									Min = 1.0,
									Max = 3.0,
									Decimals = 2,
									Default = az.SprintMultiplier,
									Suffix = "x",
									Callback = function(v)
										az.SprintMultiplier = v
									end,
								})
								aW(aZ, "MoveFlyMode", {
									Text = "Flight Mode",
									Values = { "Mover", "CFrame", "LookVector" },
									Default = az.FlyMode,
									Callback = function(v)
										az.FlyMode = v
									end,
								})
								aU(aZ, "MoveNoclipGround", {
									Text = "Noclip Preserve Ground",
									Default = az.NoclipPreserveGround,
									Callback = function(v)
										az.NoclipPreserveGround = v
									end,
								})
								if aZ.AddDivider then
									aZ:AddDivider()
								end
								aU(aZ, "MoveBhopEn", {
									Text = "Auto Bunnyhop",
									Default = az.BhopEnabled,
									Callback = function(v)
										az.BhopEnabled = v
									end,
								})
								aV(aZ, "MoveBhopSpeed", {
									Text = "Bhop Target Speed",
									Min = 16,
									Max = 140,
									Default = az.BhopSpeed,
									Suffix = " st/s",
									Callback = function(v)
										az.BhopSpeed = v
									end,
								})
								aU(aZ, "MoveAirStrafeEn", {
									Text = "Air Strafe Acceleration",
									Default = az.AirStrafeEnabled,
									Callback = function(v)
										az.AirStrafeEnabled = v
									end,
								})
								aV(aZ, "MoveAirStrafeAccel", {
									Text = "Air Strafe Accel",
									Min = 1,
									Max = 80,
									Default = az.AirStrafeAccel,
									Callback = function(v)
										az.AirStrafeAccel = v
									end,
								})
								aV(aZ, "MoveAirStrafeMax", {
									Text = "Air Strafe Max Speed",
									Min = 20,
									Max = 160,
									Default = az.AirStrafeMaxSpeed,
									Suffix = " st/s",
									Callback = function(v)
										az.AirStrafeMaxSpeed = v
									end,
								})
								if aZ.AddDivider then
									aZ:AddDivider()
								end
								aU(aZ, "MoveInfJumpEn", {
									Text = "Infinite Air Jump",
									Default = az.InfiniteJumpEnabled,
									Callback = function(v)
										az.InfiniteJumpEnabled = v
									end,
								})
								aV(aZ, "MoveInfJumpPower", {
									Text = "Infinite Jump Power",
									Min = 25,
									Max = 180,
									Default = az.InfiniteJumpPower,
									Callback = function(v)
										az.InfiniteJumpPower = v
									end,
								})
								aV(aZ, "MoveHighJumpMult", {
									Text = "High Jump Multiplier",
									Min = 1.0,
									Max = 4.0,
									Decimals = 2,
									Default = az.HighJumpMultiplier,
									Suffix = "x",
									Callback = function(v)
										az.HighJumpMultiplier = v
										ae.Movement.HighJumpBoost = v
									end,
								})
								aU(aZ, "MoveSlideBoostEn", {
									Text = "Slide Momentum Boost",
									Default = az.SlideBoostEnabled,
									Callback = function(v)
										az.SlideBoostEnabled = v
									end,
								})
								aV(aZ, "MoveSlideBoostMult", {
									Text = "Slide Boost Multiplier",
									Min = 1.0,
									Max = 3.5,
									Decimals = 2,
									Default = az.SlideBoostMultiplier,
									Suffix = "x",
									Callback = function(v)
										az.SlideBoostMultiplier = v
									end,
								})
								aU(aZ, "MoveDashBypassEn", {
									Text = "Dash Cooldown Override",
									Default = az.DashCooldownBypass,
									Callback = function(v)
										az.DashCooldownBypass = v
										ae.ItemModifiers.DashCooldownEnabled = v
									end,
								})
								aV(aZ, "MoveDashCooldownVal", {
									Text = "Dash Cooldown (s)",
									Min = 0,
									Max = 3,
									Decimals = 2,
									Default = az.DashCooldownValue,
									Suffix = "s",
									Callback = function(v)
										az.DashCooldownValue = v
										ae.ItemModifiers.DashCooldown = v
									end,
								})
								if aZ.AddDivider then
									aZ:AddDivider()
								end
								aU(aZ, "MoveRagdollEn", {
									Text = "Self Ragdoll / PlatformStand",
									Default = az.RagdollEnabled,
									Callback = function(v)
										az.RagdollEnabled = v
									end,
								})
								aU(aZ, "MoveFlingEn", {
									Text = "Velocity Fling",
									Default = az.FlingEnabled,
									Callback = function(v)
										az.FlingEnabled = v
									end,
								})
								aW(aZ, "MoveFlingMode", {
									Text = "Fling Mode",
									Values = { "Spin", "Touch", "Impulse" },
									Default = az.FlingMode,
									Callback = function(v)
										az.FlingMode = v
									end,
								})
								aV(aZ, "MoveFlingPower", {
									Text = "Fling Angular Power",
									Min = 500,
									Max = 25000,
									Default = az.FlingPower,
									Callback = function(v)
										az.FlingPower = v
									end,
								})
								aW(aZ, "MoveAntiVoidMode", {
									Text = "Anti-Void Recovery Mode",
									Values = { "ReturnLastSafe", "BounceUp", "Platform" },
									Default = az.AntiVoidMode,
									Callback = function(v)
										az.AntiVoidMode = v
									end,
								})
								aV(aZ, "MoveAntiVoidY", {
									Text = "Void Recovery Threshold Y",
									Min = -500,
									Max = 0,
									Default = az.AntiVoidY,
									Callback = function(v)
										az.AntiVoidY = v
									end,
								})
								aU(aZ, "MoveUndergroundGuard", {
									Text = "Underground Geometry Guard",
									Default = az.UndergroundGuardEnabled,
									Callback = function(v)
										az.UndergroundGuardEnabled = v
									end,
								})
							end
							local a2 = aY:AddGroupbox("Recorder Routes & Tuning", "film")
							if a2 then
								local a3 = aR:ListRoutes()
								if #a3 == 0 then
									a3 = { "route_1" }
								end
								local a4 = aW(a2, "RecExtRouteSelect", {
									Text = "Saved Route",
									Values = a3,
									Default = a3[1],
									Callback = function(v)
										ae.Recorder.SelectedRoute = v
										aw.Recorder:LoadRoute(v)
									end,
								})
								aV(a2, "RecExtPlaySpeed", {
									Text = "Playback Speed",
									Min = 0.25,
									Max = 3.0,
									Decimals = 2,
									Default = aA.PlaybackSpeed,
									Suffix = "x",
									Callback = function(v)
										aA.PlaybackSpeed = v
									end,
								})
								aU(a2, "RecExtPlayCam", {
									Text = "Playback Camera Angles",
									Default = aA.PlayCamera,
									Callback = function(v)
										aA.PlayCamera = v
									end,
								})
								aU(a2, "RecExtShowPath", {
									Text = "3D Waypoint Path Preview",
									Default = aA.ShowPathPreview,
									Callback = function(v)
										aA.ShowPathPreview = v
										if v then
											aw.Recorder:BuildPathVisuals(aw.Recorder.ActiveFrames)
										else
											aw.Recorder:ClearPathVisuals()
										end
									end,
								})
								if a2.AddButton then
									a2:AddButton({
										Text = "Ext: Record Route",
										Func = function()
											aw.Recorder:StartRecording()
										end,
									})
									a2:AddButton({
										Text = "Ext: Stop & Save Route",
										Func = function()
											local a5 = av("RecName", ae.Recorder.RouteName)
											local ok, a6 = aw.Recorder:StopAndSave(a5)
											if ok and a4 and a4.SetValues then
												a4:SetValues(aR:ListRoutes())
												if a6 and a4.SetValue then
													a4:SetValue(a6)
												end
											end
										end,
									})
									a2:AddButton({
										Text = "Ext: Play / Stop Route",
										Func = function()
											local a5 = av("RecExtRouteSelect", ae.Recorder.SelectedRoute)
											aw.Recorder:TogglePlayback(a5)
										end,
									})
									a2:AddButton({
										Text = "Refresh Saved Routes",
										Func = function()
											local a5 = aR:ListRoutes()
											if #a5 == 0 then
												a5 = { "route_1" }
											end
											if a4 and a4.SetValues then
												a4:SetValues(a5)
											end
										end,
									})
									a2:AddButton({
										Text = "Delete Selected Route",
										Func = function()
											local a5 = av("RecExtRouteSelect", ae.Recorder.SelectedRoute)
											if a5 and a5 ~= "" then
												aR:DeleteRoute(a5)
												aw.Recorder:ClearPathVisuals()
												local a6 = aR:ListRoutes()
												if #a6 == 0 then
													a6 = { "route_1" }
												end
												if a4 and a4.SetValues then
													a4:SetValues(a6)
												end
											end
										end,
									})
								end
							end
							local a3 = aY:AddGroupbox("Anti-Aim, Desync & Fake Lag", "shield-alert")
							if a3 then
								aU(a3, "AAEnabled", {
									Text = "Anti-Aim Enabled",
									Default = aB.Enabled,
									Callback = function(v)
										aB.Enabled = v
									end,
								})
								aW(a3, "AAYawMode", {
									Text = "Yaw Mode",
									Values = { "Spin", "Jitter", "Random", "Backward", "Target", "Manual" },
									Default = aB.YawMode,
									Callback = function(v)
										aB.YawMode = v
									end,
								})
								aV(a3, "AAYawOffset", {
									Text = "Yaw Offset",
									Min = -180,
									Max = 180,
									Default = aB.YawOffset,
									Suffix = " deg",
									Callback = function(v)
										aB.YawOffset = v
									end,
								})
								aV(a3, "AAJitterAngle", {
									Text = "Jitter Angle",
									Min = 5,
									Max = 180,
									Default = aB.JitterAngle,
									Suffix = " deg",
									Callback = function(v)
										aB.JitterAngle = v
									end,
								})
								aV(a3, "AAJitterRate", {
									Text = "Jitter Rate (Hz)",
									Min = 1,
									Max = 60,
									Default = aB.JitterRate,
									Callback = function(v)
										aB.JitterRate = v
									end,
								})
								aW(a3, "AAPitchMode", {
									Text = "Pitch Mode",
									Values = { "Down", "Up", "Zero", "Jitter", "Sine", "Manual" },
									Default = aB.PitchMode,
									Callback = function(v)
										aB.PitchMode = v
									end,
								})
								aV(a3, "AAPitchAngle", {
									Text = "Manual Pitch Angle",
									Min = -89,
									Max = 89,
									Default = aB.PitchAngle,
									Suffix = " deg",
									Callback = function(v)
										aB.PitchAngle = v
									end,
								})
								aU(a3, "AACharJitterEn", {
									Text = "Character Micro Jitter",
									Default = aB.CharJitterEnabled,
									Callback = function(v)
										aB.CharJitterEnabled = v
									end,
								})
								aV(a3, "AACharJitterRadius", {
									Text = "Character Jitter Radius",
									Min = 0.05,
									Max = 3.0,
									Decimals = 2,
									Default = aB.CharJitterRadius,
									Callback = function(v)
										aB.CharJitterRadius = v
									end,
								})
								if a3.AddDivider then
									a3:AddDivider()
								end
								aU(a3, "DesyncRootEn", {
									Text = "CFrame Root Desync",
									Default = aC.RootDesyncEnabled,
									Callback = function(v)
										aC.RootDesyncEnabled = v
									end,
								})
								aW(a3, "DesyncMode", {
									Text = "Desync Mode",
									Values = { "Orbit", "RandomJitter", "Offset", "Flip", "ServerFreeze", "VelocityPulse" },
									Default = aC.Mode,
									Callback = function(v)
										aC.Mode = v
									end,
								})
								aV(a3, "DesyncOrbitRadius", {
									Text = "Desync Radius",
									Min = 0.5,
									Max = 25,
									Decimals = 1,
									Default = aC.OrbitRadius,
									Callback = function(v)
										aC.OrbitRadius = v
									end,
								})
								aV(a3, "DesyncOrbitSpeed", {
									Text = "Desync Orbit Speed",
									Min = 1,
									Max = 40,
									Default = aC.OrbitSpeed,
									Callback = function(v)
										aC.OrbitSpeed = v
									end,
								})
								aV(a3, "DesyncOffsetY", {
									Text = "Desync Vertical Offset",
									Min = -18,
									Max = 18,
									Decimals = 1,
									Default = aC.OffsetY,
									Callback = function(v)
										aC.OffsetY = v
									end,
								})
								aU(a3, "DesyncFakeLagEn", {
									Text = "Fake Lag / Choke",
									Default = aC.FakeLagEnabled,
									Callback = function(v)
										aC.FakeLagEnabled = v
									end,
								})
								aV(a3, "DesyncFakeLagTicks", {
									Text = "Choke Ticks",
									Min = 1,
									Max = 28,
									Default = aC.FakeLagChokeTicks,
									Callback = function(v)
										aC.FakeLagChokeTicks = v
									end,
								})
								aU(a3, "DesyncVisEn", {
									Text = "Server Ghost Visualizer",
									Default = aC.VisualizerEnabled,
									Callback = function(v)
										aC.VisualizerEnabled = v
									end,
								})
							end
							local a4 = aY:AddGroupbox("Hitbox Expander & Third-Person", "box")
							if a4 then
								aU(a4, "HBExpandEn", {
									Text = "Hitbox Expander",
									Default = aD.Enabled,
									Callback = function(v)
										aD.Enabled = v
									end,
								})
								aW(a4, "HBTargetPart", {
									Text = "Target Hitbox Part",
									Values = { "Head", "HitboxHead", "UpperTorso", "HumanoidRootPart", "All" },
									Default = aD.TargetPart,
									Callback = function(v)
										aD.TargetPart = v
									end,
								})
								aU(a4, "HBUniformScale", {
									Text = "Uniform Size Multiplier",
									Default = aD.UniformScale,
									Callback = function(v)
										aD.UniformScale = v
									end,
								})
								aV(a4, "HBSizeMult", {
									Text = "Hitbox Multiplier",
									Min = 1.0,
									Max = 8.0,
									Decimals = 2,
									Default = aD.SizeMultiplier,
									Suffix = "x",
									Callback = function(v)
										aD.SizeMultiplier = v
									end,
								})
								aV(a4, "HBTransparency", {
									Text = "Hitbox Transparency",
									Min = 0.0,
									Max = 1.0,
									Decimals = 2,
									Default = aD.Transparency,
									Callback = function(v)
										aD.Transparency = v
									end,
								})
								aU(a4, "HBTeamCheck", {
									Text = "Hitbox Team Check",
									Default = aD.TeamCheck,
									Callback = function(v)
										aD.TeamCheck = v
									end,
								})
								aU(a4, "HBOutlineEn", {
									Text = "Hitbox Outline Adornee",
									Default = aD.ShowOutline,
									Callback = function(v)
										aD.ShowOutline = v
									end,
								})
								aU(a4, "HBHeadScaleEn", {
									Text = "HeadScale Value Boost",
									Default = aD.HeadScaleEnabled,
									Callback = function(v)
										aD.HeadScaleEnabled = v
									end,
								})
								aV(a4, "HBHeadScaleFactor", {
									Text = "HeadScale Factor",
									Min = 1.0,
									Max = 8.0,
									Decimals = 2,
									Default = aD.HeadScaleFactor,
									Suffix = "x",
									Callback = function(v)
										aD.HeadScaleFactor = v
									end,
								})
								if a4.AddDivider then
									a4:AddDivider()
								end
								aU(a4, "Cam3PEn", {
									Text = "Third-Person Camera",
									Default = ae.Camera.ThirdPerson,
									Callback = function(v)
										ae.Camera.ThirdPerson = v
									end,
								})
								aW(a4, "Cam3PMode", {
									Text = "Third-Person Mode",
									Values = { "Native", "Replica", "CameraOffset" },
									Default = aE.ThirdPersonMode,
									Callback = function(v)
										aE.ThirdPersonMode = v
									end,
								})
								aV(a4, "Cam3PDist", {
									Text = "Third-Person Distance",
									Min = 4,
									Max = 35,
									Decimals = 1,
									Default = aE.Distance,
									Callback = function(v)
										aE.Distance = v
										ae.Camera.ThirdPersonDistance = v
									end,
								})
								aV(a4, "Cam3POffsetX", {
									Text = "Camera Offset X",
									Min = -8,
									Max = 8,
									Decimals = 2,
									Default = aE.OffsetX,
									Callback = function(v)
										aE.OffsetX = v
									end,
								})
								aV(a4, "Cam3POffsetY", {
									Text = "Camera Offset Y",
									Min = -6,
									Max = 6,
									Decimals = 2,
									Default = aE.OffsetY,
									Callback = function(v)
										aE.OffsetY = v
									end,
								})
								aU(a4, "CamFOVEn", {
									Text = "Custom Camera FOV",
									Default = aE.FOVEnabled,
									Callback = function(v)
										aE.FOVEnabled = v
									end,
								})
								aV(a4, "CamFOVVal", {
									Text = "Camera FOV",
									Min = 50,
									Max = 120,
									Default = aE.FOVValue,
									Callback = function(v)
										aE.FOVValue = v
									end,
								})
							end
							local a5 = aY:AddGroupbox("Identity, Ping & Device Spoofer", "user-check")
							if a5 then
								aU(a5, "SpoofNameEn", {
									Text = "Spoof Local Name / UI",
									Default = aF.NameEnabled,
									Callback = function(v)
										aF.NameEnabled = v
										ae.Spoofer.PlayerSpoof = v
									end,
								})
								aX(a5, "SpoofLocalNameIn", {
									Text = "Spoofed Username",
									Default = aF.LocalName,
									Placeholder = "ZeroPlayer",
									Callback = function(v)
										aF.LocalName = v
										ae.Spoofer.SpoofLocalName = v
									end,
								})
								aX(a5, "SpoofLocalDisplayIn", {
									Text = "Spoofed DisplayName",
									Default = aF.LocalDisplayName,
									Placeholder = "KatalystHub",
									Callback = function(v)
										aF.LocalDisplayName = v
										ae.Spoofer.SpoofLocalDisplay = v
									end,
								})
								aU(a5, "SpoofOthersEn", {
									Text = "Anonymize Other Players",
									Default = aF.SpoofOthers,
									Callback = function(v)
										aF.SpoofOthers = v
										ae.Spoofer.SpoofOthers = v
									end,
								})
								aU(a5, "SpoofAvatarEn", {
									Text = "Spoof Local Avatar",
									Default = aF.AvatarSpoofEnabled,
									Callback = function(v)
										aF.AvatarSpoofEnabled = v
									end,
								})
								aX(a5, "SpoofAvatarUidIn", {
									Text = "Avatar UserId",
									Default = _ts(aF.AvatarUserId),
									Placeholder = "1",
									Callback = function(v)
										local n = _tn(v)
										if n and n > 0 then
											aF.AvatarUserId = _mf(n)
										end
									end,
								})
								aU(a5, "SpoofPingEn", {
									Text = "Spoof Ping Readout",
									Default = aF.PingSpoofEnabled,
									Callback = function(v)
										aF.PingSpoofEnabled = v
									end,
								})
								aV(a5, "SpoofPingMin", {
									Text = "Ping Min (ms)",
									Min = 5,
									Max = 500,
									Default = aF.PingMinMs,
									Suffix = " ms",
									Callback = function(v)
										aF.PingMinMs = v
									end,
								})
								aV(a5, "SpoofPingMax", {
									Text = "Ping Max (ms)",
									Min = 5,
									Max = 500,
									Default = aF.PingMaxMs,
									Suffix = " ms",
									Callback = function(v)
										aF.PingMaxMs = v
									end,
								})
								aU(a5, "SpoofDeviceEn", {
									Text = "Spoof Client Device",
									Default = aF.DeviceSpoofEnabled,
									Callback = function(v)
										aF.DeviceSpoofEnabled = v
										ae.Spoofer.DeviceSpoof = v
									end,
								})
								aW(a5, "SpoofDeviceType", {
									Text = "Spoofed Device",
									Values = { "PC", "Mobile", "Console", "VR" },
									Default = aF.DeviceType,
									Callback = function(v)
										aF.DeviceType = v
										ae.Spoofer.DeviceType = v
									end,
								})
							end
						end
					end
					function aw:StepHeartbeat(dt)
						if ad and ad.Unloaded then
							return
						end
						as("MoveExt_Speed", function()
							aw.Speed:Step(dt)
						end)
						as("MoveExt_Fly", function()
							aw.Fly:Step(dt)
						end)
						as("MoveExt_Noclip", function()
							aw.Noclip:Step()
						end)
						as("MoveExt_Bhop", function()
							aw.Bhop:Step(dt)
						end)
						as("MoveExt_Jump", function()
							aw.Jump:Step()
						end)
						as("MoveExt_Physics", function()
							aw.Physics:Step()
						end)
						as("MoveExt_VoidGuard", function()
							aw.VoidGuard:Step()
						end)
						as("MoveExt_Recorder", function()
							aw.Recorder:Step()
						end)
						as("MoveExt_Hitbox", function()
							aw.Hitbox:Step()
						end)
						as("MoveExt_Spoofer", function()
							aw.Spoofer:Step()
						end)
						as("MoveExt_AntiAim", function()
							aw.AntiAim:StepHeartbeat(dt)
						end)
					end
					function aw:StepRender(dt)
						if ad and ad.Unloaded then
							return
						end
						as("MoveExt_DesyncRender", function()
							aw.AntiAim:StepRender(dt)
						end)
						as("MoveExt_CameraRender", function()
							aw.Camera:StepRender(dt)
						end)
					end
					function aw:Unload()
						as("Unload_Recorder", function()
							aw.Recorder.IsRecording = _F
							aw.Recorder:StopPlayback()
							aw.Recorder:ClearPathVisuals()
						end)
						as("Unload_AntiAim", function()
							aw.AntiAim:Restore()
						end)
						as("Unload_Fly", function()
							aw.Fly:ClearMover()
						end)
						as("Unload_Noclip", function()
							aw.Noclip:Restore()
						end)
						as("Unload_Speed", function()
							aw.Speed:Restore()
						end)
						as("Unload_Jump", function()
							aw.Jump:Restore()
						end)
						as("Unload_Physics", function()
							aw.Physics:Restore()
						end)
						as("Unload_VoidGuard", function()
							aw.VoidGuard:Cleanup()
						end)
						as("Unload_Hitbox", function()
							aw.Hitbox:RestoreAll()
						end)
						as("Unload_Camera", function()
							aw.Camera:Restore()
						end)
						as("Unload_Spoofer", function()
							aw.Spoofer:Restore()
						end)
						for _, aT in _ip(aw.Connections) do
							_pc(function()
								aT:Disconnect()
							end)
						end
						table.clear(aw.Connections)
					end
					if ar then
						ax(ar.CharacterRemoving:Connect(function()
							as("CharRemoving_Fly", function()
								aw.Fly:ClearMover()
							end)
							as("CharRemoving_Noclip", function()
								aw.Noclip:Restore()
							end)
							as("CharRemoving_AntiAim", function()
								aw.AntiAim:Restore()
							end)
							as("CharRemoving_Recorder", function()
								if aw.Recorder.IsPlaying then
									aw.Recorder:StopPlayback()
								end
							end)
						end))
					end
					if S then
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "MoveExt_Step",
								fn = function(dt)
									aw:StepHeartbeat(dt)
								end,
							})
						end
						if type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, {
								name = "MoveExt_Render",
								fn = function(dt)
									aw:StepRender(dt)
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								aw:Unload()
							end)
						end
					end
					if ai and type(ai.RestoreMovement) == "function" then
						local aT = ai.RestoreMovement
						ai.RestoreMovement = function(aU, ...)
							aT(aU, ...)
							aw.Fly:ClearMover()
							aw.Noclip:Restore()
							aw.Speed:Restore()
							aw.Jump:Restore()
							aw.Physics:Restore()
						end
					end
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Library
					local ac = aa.Tabs or {}
					local S = aa.S or aa.Runtime or {}
					local ad = aa.Runtime or S
					local ae = aa.State or {}
					local af = aa.Services or {}
					local ag = aa.Exec or {}
					local ah = aa.Assets or {}
					local ai = aa.Env or {}
					local aj = aa.Visuals or {}
					local ak = aa.Combat or {}
					local al = aa.LocalPlayer
					S.RenderHooks = S.RenderHooks or {}
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local am = af.Players or aa.Players or game:GetService("Players")
					local an = af.Workspace or game:GetService("Workspace")
					local ap = af.Lighting or aa.Lighting or game:GetService("Lighting")
					local aq = af.RunService or aa.RunService or game:GetService("RunService")
					local ar = af.UserInputService or aa.UserInputService or game:GetService("UserInputService")
					local as = af.TweenService or aa.TweenService or game:GetService("TweenService")
					local at = af.SoundService or game:GetService("SoundService")
					local au = af.CoreGui or game:GetService("CoreGui")
					local av = aa.safeCall
						or function(aw, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, ax, ay = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:RIVALS][Module05:" .. _ts(aw) .. "] " .. _ts(ax))
							end
							return ok, ax, ay
						end
					local aw = aa.getFlag
						or function(ax, ay)
							if ab and ab.Flags and ab.Flags[ax] ~= nil then
								return ab.Flags[ax]
							end
							if ab and ab.Options and ab.Options[ax] and ab.Options[ax].Value ~= nil then
								return ab.Options[ax].Value
							end
							return ay
						end
					local ax = aa.trackConn
						or function(ay)
							if ay and ad.Connections then
								_tin(ad.Connections, ay)
							end
							return ay
						end
					local ay = aa.trackInstance
						or function(az)
							if az and ad.InjectedInstances then
								_tin(ad.InjectedInstances, az)
							end
							return az
						end
					local az = {}
					aa.VisualsExt = az
					local aA = {}
					local aB = {}
					local aC = {}
					local function aD(aE)
						if aE then
							_tin(aA, aE)
						end
						return ax(aE)
					end
					local function aE(aF)
						if aF then
							_tin(aC, aF)
						end
						return ay(aF)
					end
					local function aF()
						if ag and type(ag.Drawing) == "table" and type(ag.Drawing.new) == "function" then
							return ag.Drawing
						end
						if type(Drawing) == "table" and type(Drawing.new) == "function" then
							return Drawing
						end
						return nil
					end
					local function aG(aH, aI)
						local aJ = aF()
						if not aJ then
							return nil
						end
						local ok, aK = _pc(aJ.new, aH)
						if not ok or not aK then
							return nil
						end
						if type(aI) == "table" then
							for k, v in _pr(aI) do
								_pc(function()
									aK[k] = v
								end)
							end
						end
						_tin(aB, aK)
						return aK
					end
					local function aH(aI)
						if not aI then
							return
						end
						_pc(function()
							aI.Visible = _F
						end)
						if type(aI.Remove) == "function" then
							_pc(aI.Remove, aI)
						elseif type(aI.Destroy) == "function" then
							_pc(aI.Destroy, aI)
						end
					end
					local function aI()
						if not an then
							return nil
						end
						local aJ = an.CurrentCamera
						if aJ and aJ.Parent then
							return aJ
						end
						return nil
					end
					local function aJ()
						if not al then
							return nil, nil, nil
						end
						local aK = al.Character
						if not aK or not aK.Parent then
							return nil, nil, nil
						end
						local aL = aK:FindFirstChild("HumanoidRootPart")
							or aK.PrimaryPart
							or aK:FindFirstChild("UpperTorso")
							or aK:FindFirstChild("Torso")
						local aM = aK:FindFirstChildOfClass("Humanoid")
						return aK, aL, aM
					end
					local function aK()
						if ag and type(ag.GetHui) == "function" then
							local ok, aL = _pc(ag.GetHui)
							if ok and aL then
								return aL
							end
						end
						if au then
							local aL = _pc(function()
								local aM = _iw("Folder")
								aM.Parent = au
								aM:Destroy()
							end)
							if aL then
								return au
							end
						end
						if al then
							return al:FindFirstChildOfClass("PlayerGui")
						end
						return nil
					end
					ae.Esp = ae.Esp or {}
					ae.Chams = ae.Chams or {}
					ae.BulletTracers = ae.BulletTracers or {}
					ae.SoundVisualizer = ae.SoundVisualizer or {}
					ae.CustomCrosshair = ae.CustomCrosshair or {}
					ae.Lighting = ae.Lighting or {}
					ae.SkyWeather = ae.SkyWeather or {}
					ae.VisualCleaners = ae.VisualCleaners or {}
					ae.Camera = ae.Camera or {}
					ae.PlayerHit = ae.PlayerHit or {}
					ae.PlayerElimination = ae.PlayerElimination or {}
					ae.EspExt = ae.EspExt
						or {
							BoxStyle = "2D",
							BoxOutline = _T,
							BoxThickness = 1.5,
							BoxFilled = _F,
							BoxFillAlpha = 0.16,
							Rainbow = _F,
							RainbowSpeed = 1.0,
							ArmorBar = _T,
							ArmorColor = _cr(95, 195, 255),
							HealthText = _T,
							Ammo = _T,
							StateFlags = _T,
							SkeletonThickness = 1.4,
							HeadRadius = 4,
							HeadFilled = _F,
							LookDirection = _F,
							LookDirLength = 6,
							TracerOrigin = "Bottom",
							OffscreenArrows = _F,
							ArrowRadius = 210,
							ArrowSize = 14,
							ArrowFilled = _T,
							ArrowColor = _cr(255, 90, 110),
							DistanceScaling = _T,
							VisCheckColor = _F,
							VisibleColor = _cr(85, 255, 130),
							OccludedColor = _cr(255, 75, 95),
						}
					ae.ChamsExt = ae.ChamsExt
						or {
							CharacterMode = "Both",
							CharacterDepthMode = "AlwaysOnTop",
							CharacterOutlineColor = _cr(255, 255, 255),
							CharacterOutlineTrans = 0.15,
							CharacterRainbow = _F,
							TeamChams = _F,
							TeamChamsColor = _cr(85, 195, 255),
							ArmsMaterial = "Ghost",
							ArmsTransparency = 0,
							ArmsStripTextures = _T,
							ArmsRainbow = _F,
							ItemMaterial = "Flat",
							ItemTransparency = 0,
							ItemStripTextures = _F,
							ItemRainbow = _F,
							ArmsHighlightAlwaysOnTop = _F,
							ArmsHighlightFillTrans = 0.5,
							ArmsHighlightOutlineColor = _cr(255, 255, 255),
							ArmsHighlightOutlineTrans = 0,
							ItemHighlightAlwaysOnTop = _F,
							ItemHighlightFillTrans = 0.5,
							ItemHighlightOutlineColor = _cr(255, 255, 255),
							ItemHighlightOutlineTrans = 0,
							ArmsWireColor = _cr(255, 255, 140),
							ItemWireColor = _cr(255, 255, 255),
							ColorAnimMode = "Static",
							ColorAnimSpeed = 1.0,
						}
					ae.TracersExt = ae.TracersExt
						or {
							Expand = _T,
							ExpandSpeed = 18,
							ExpandDamper = 0.7,
							Rainbow = _F,
							Draw2DFallback = _T,
							ImpactSparks = _F,
							SparksCount = 6,
							SparksColor = _cr(238, 246, 255),
						}
					ae.SoundVisExt = ae.SoundVisExt
						or { MaxRings = 24, Lifetime = 1.15, RingThickness = 1.6, PulseSecondRing = _T, OffscreenBlip = _T }
					ae.CrosshairExt = ae.CrosshairExt
						or {
							OutlineColor = _cr(0, 0, 0),
							OutlineThickness = 1,
							Thickness = 2,
							ImagePreset = "Default",
							ImageSize = 32,
							ImageTransparency = 0,
							TextSize = 18,
							AnimEnabled = _F,
							AnimKind = "Shimmer",
							AnimSpeed = 1.4,
							ShimmerColor = _cr(40, 40, 40),
							TopEnabled = _T,
							SpreadMin = 4,
							SpreadMax = 16,
							SpreadSpeed = 3,
							AimFovRingDraw = _T,
							SilentFovRingDraw = _T,
							FovRainbow = _F,
							FovSides = 64,
							FovThickness = 1.5,
							FovFilled = _F,
							FovFillAlpha = 0.08,
							FovCenterMode = "Mouse",
						}
					ae.HudExt = ae.HudExt
						or {
							HitmarkerEnabled = _F,
							HitmarkerColor = _cr(255, 255, 255),
							HitmarkerHeadColor = _cr(255, 70, 70),
							HitmarkerSize = 9,
							HitmarkerGap = 4,
							HitmarkerThickness = 2,
							HitmarkerDuration = 0.28,
							DamageNumbersEnabled = _F,
							DamageNumberColor = _cr(255, 230, 120),
							DamageNumberDuration = 0.9,
							HitlogsEnabled = _F,
							HitlogSide = "TopLeft",
							HitlogMaxLines = 6,
							HitlogDuration = 4.0,
							SideGradientFx = _F,
							TargetHudEnabled = _F,
							WatermarkHud = _F,
						}
					ae.WorldExt = ae.WorldExt
						or {
							FogEnabled = _F,
							FogStart = 60,
							FogEnd = 450,
							FogColor = _cr(165, 160, 195),
							CCTintColor = _cr(255, 255, 255),
							CCContrast = 0,
							AtmoColor = _cr(199, 199, 215),
							AtmoDecay = _cr(106, 112, 125),
							WeatherRate = 1.0,
							NoFlash = _F,
							NoSmoke = _F,
							NoFog = _F,
							FpsBoost = _F,
							FpsDisableShadows = _T,
							FpsLowMaterials = _T,
							FpsDisableParticles = _T,
							FpsHideDecals = _T,
						}
					local aL = {
						Default = nil,
						PurpleSpace = ah.Skyboxes and ah.Skyboxes.PurpleSpace or {
							SkyboxBk = "rbxassetid://11333964303",
							SkyboxDn = "rbxassetid://11333967970",
							SkyboxFt = "rbxassetid://11333969768",
							SkyboxLf = "rbxassetid://11333971332",
							SkyboxRt = "rbxassetid://11333973069",
							SkyboxUp = "rbxassetid://11333982864",
						},
						BlueSpace = ah.Skyboxes and ah.Skyboxes.BlueSpace or {
							SkyboxBk = "rbxassetid://11427769401",
							SkyboxDn = "rbxassetid://11427770685",
							SkyboxFt = "rbxassetid://11427771954",
							SkyboxLf = "rbxassetid://11427769401",
							SkyboxRt = "rbxassetid://11427770685",
							SkyboxUp = "rbxassetid://11427771954",
						},
						PurpleClouds = {
							SkyboxBk = "rbxassetid://570557514",
							SkyboxDn = "rbxassetid://570557775",
							SkyboxFt = "rbxassetid://570557514",
							SkyboxLf = "rbxassetid://570557514",
							SkyboxRt = "rbxassetid://570557514",
							SkyboxUp = "rbxassetid://570557644",
						},
						NightSky = {
							SkyboxBk = "rbxassetid://12064107",
							SkyboxDn = "rbxassetid://12064152",
							SkyboxFt = "rbxassetid://12064121",
							SkyboxLf = "rbxassetid://12063984",
							SkyboxRt = "rbxassetid://12064115",
							SkyboxUp = "rbxassetid://12064131",
						},
						PinkSunset = {
							SkyboxBk = "rbxassetid://271042516",
							SkyboxDn = "rbxassetid://271077243",
							SkyboxFt = "rbxassetid://271042556",
							SkyboxLf = "rbxassetid://271042310",
							SkyboxRt = "rbxassetid://271042467",
							SkyboxUp = "rbxassetid://271077958",
						},
					}
					local function aM(aN)
						local aO = aF()
						local aP = aO and aO.Fonts or nil
						if type(aP) ~= "table" then
							return 0
						end
						local aQ = _slw(_ts(aN or ""))
						if aQ:find("proggy") or aQ:find("pixel") or aQ:find("minecraft") or aQ:find("mono") then
							return aP.Plex or aP.Monospace or 2
						elseif aQ:find("arial") or aQ:find("roboto") or aQ:find("ubuntu") then
							return aP.UI or 0
						elseif aQ:find("inconsolata") then
							return aP.Monospace or aP.Plex or 3
						end
						return aP.Plex or aP.UI or 0
					end
					local aN = {}
					do
						local function aO(t, aP)
							local h = (t * 0.25 + (aP or 0)) % 1
							return _C3.fromHSV(h, 0.88, 1)
						end
						function aN.Evaluate(aP, aQ, aR, aS)
							local aT = _tf(aP) == "Color3" and aP or _cr(255, 255, 255)
							local aU = _tn(aR) or 1.0
							local t = os.clock() * aU
							local aV = _tn(aS) or 0
							local m = _slw(_ts(aQ or "static"))
							if m == "rainbow" then
								return aO(t, aV)
							elseif m == "breathing" then
								local aW = 0.5 + 0.5 * math.sin(t * 2.4 + aV * 6.28318)
								local h, s, v = aT:ToHSV()
								return _C3.fromHSV(h, s, _mc(0.35 + 0.65 * aW * v, 0.15, 1))
							elseif m == "strobe" then
								local aW = _mf((t * 6.0 + aV * 4) % 2) == 0
								return aW and aT or _cn(1, 1, 1)
							elseif m == "opposite" then
								local h, s, v = aT:ToHSV()
								local aW = _C3.fromHSV((h + 0.5) % 1, s, v)
								local aX = 0.5 + 0.5 * math.sin(t * 2.0 + aV * 3.14159)
								return aT:Lerp(aW, aX)
							elseif m == "linear" then
								local h, s, v = aT:ToHSV()
								local aW = _C3.fromHSV((h + ((t * 0.18 + aV) % 1)) % 1, _mx(s, 0.65), _mx(v, 0.85))
								return aW
							end
							return aT
						end
					end
					az.ColorAnim = aN
					local aO = {}
					do
						local aP = {}
						local aQ = {
							{ "Head", "UpperTorso" },
							{ "UpperTorso", "LowerTorso" },
							{ "UpperTorso", "LeftUpperArm" },
							{ "LeftUpperArm", "LeftLowerArm" },
							{ "LeftLowerArm", "LeftHand" },
							{ "UpperTorso", "RightUpperArm" },
							{ "RightUpperArm", "RightLowerArm" },
							{ "RightLowerArm", "RightHand" },
							{ "LowerTorso", "LeftUpperLeg" },
							{ "LeftUpperLeg", "LeftLowerLeg" },
							{ "LeftLowerLeg", "LeftFoot" },
							{ "LowerTorso", "RightUpperLeg" },
							{ "RightUpperLeg", "RightLowerLeg" },
							{ "RightLowerLeg", "RightFoot" },
						}
						local aR = {
							{ "Head", "Torso" },
							{ "Torso", "Left Arm" },
							{ "Torso", "Right Arm" },
							{ "Torso", "Left Leg" },
							{ "Torso", "Right Leg" },
						}
						local aS = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 }, {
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
						local function aT()
							return 80
						end
						local function aU(aV)
							if aP[aV] then
								return aP[aV]
							end
							if not aF() then
								return nil
							end
							local aW = aT()
							local aX = {
								BoxFill = aG(
									"Square",
									{ Visible = _F, Filled = _T, Transparency = 0.16, ZIndex = aW - 2 }
								),
								BoxOutline = aG(
									"Square",
									{ Visible = _F, Filled = _F, Thickness = 3, Color = _cn(0, 0, 0), ZIndex = aW - 1 }
								),
								BoxRect = aG("Square", { Visible = _F, Filled = _F, Thickness = 1.5, ZIndex = aW }),
								CornerOutlines = {},
								CornerLines = {},
								CubeLines = {},
								HealthBg = aG(
									"Line",
									{ Visible = _F, Thickness = 4, Color = _cn(0, 0, 0), ZIndex = aW }
								),
								HealthBar = aG("Line", { Visible = _F, Thickness = 2, ZIndex = aW + 1 }),
								HealthText = aG(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 11, ZIndex = aW + 2 }
								),
								ArmorBg = aG(
									"Line",
									{ Visible = _F, Thickness = 4, Color = _cn(0, 0, 0), ZIndex = aW }
								),
								ArmorBar = aG("Line", { Visible = _F, Thickness = 2, ZIndex = aW + 1 }),
								NameLabel = aG(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 14, ZIndex = aW + 2 }
								),
								FlagsLabel = aG(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 11, ZIndex = aW + 2 }
								),
								WeaponLabel = aG(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, ZIndex = aW + 2 }
								),
								DistLabel = aG(
									"Text",
									{ Visible = _F, Center = _T, Outline = _T, Size = 12, ZIndex = aW + 2 }
								),
								TracerLine = aG("Line", { Visible = _F, Thickness = 1.2, ZIndex = aW }),
								HeadDot = aG(
									"Circle",
									{ Visible = _F, Radius = 4, NumSides = 18, Filled = _F, Thickness = 1.5, ZIndex = aW
										+ 1 }
								),
								LookDirLine = aG("Line", { Visible = _F, Thickness = 1.5, ZIndex = aW + 1 }),
								ArrowOutline = aG(
									"Triangle",
									{ Visible = _F, Filled = _F, Thickness = 2, Color = _cn(0, 0, 0), ZIndex = aW + 2 }
								),
								ArrowTri = aG(
									"Triangle",
									{ Visible = _F, Filled = _T, Thickness = 1.5, ZIndex = aW + 3 }
								),
								SkelLines = {},
							}
							for i = 1, 8 do
								aX.CornerOutlines[i] =
									aG("Line", { Visible = _F, Thickness = 3, Color = _cn(0, 0, 0), ZIndex = aW - 1 })
								aX.CornerLines[i] = aG("Line", { Visible = _F, Thickness = 1.5, ZIndex = aW })
							end
							for i = 1, 12 do
								aX.CubeLines[i] = aG("Line", { Visible = _F, Thickness = 1.4, ZIndex = aW })
							end
							for i = 1, #aQ do
								aX.SkelLines[i] = aG("Line", { Visible = _F, Thickness = 1.4, ZIndex = aW })
							end
							aP[aV] = aX
							return aX
						end
						local function aV(aW, aX)
							if type(aW) ~= "table" then
								return
							end
							for _, aY in _ip(aW) do
								if aY then
									aY.Visible = aX
								end
							end
						end
						local function aW(aX)
							if not aX then
								return
							end
							local aY = {
								"BoxFill",
								"BoxOutline",
								"BoxRect",
								"HealthBg",
								"HealthBar",
								"HealthText",
								"ArmorBg",
								"ArmorBar",
								"NameLabel",
								"FlagsLabel",
								"WeaponLabel",
								"DistLabel",
								"TracerLine",
								"HeadDot",
								"LookDirLine",
								"ArrowOutline",
								"ArrowTri",
							}
							for _, k in _ip(aY) do
								if aX[k] then
									aX[k].Visible = _F
								end
							end
							aV(aX.CornerOutlines, _F)
							aV(aX.CornerLines, _F)
							aV(aX.CubeLines, _F)
							aV(aX.SkelLines, _F)
						end
						local function aX(aY)
							if not aY then
								return
							end
							local aZ = {
								"BoxFill",
								"BoxOutline",
								"BoxRect",
								"HealthBg",
								"HealthBar",
								"HealthText",
								"ArmorBg",
								"ArmorBar",
								"NameLabel",
								"FlagsLabel",
								"WeaponLabel",
								"DistLabel",
								"TracerLine",
								"HeadDot",
								"LookDirLine",
							}
							for _, k in _ip(aZ) do
								if aY[k] then
									aY[k].Visible = _F
								end
							end
							aV(aY.CornerOutlines, _F)
							aV(aY.CornerLines, _F)
							aV(aY.CubeLines, _F)
							aV(aY.SkelLines, _F)
						end
						function aO:RemovePlayer(aY)
							local aZ = aP[aY]
							if not aZ then
								return
							end
							for _, v in _pr(aZ) do
								if type(v) == "table" then
									for _, a2 in _ip(v) do
										aH(a2)
									end
								else
									aH(v)
								end
							end
							aP[aY] = nil
						end
						function aO:ClearAll()
							local aY = {}
							for aZ in _pr(aP) do
								_tin(aY, aZ)
							end
							for _, aZ in _ip(aY) do
								self:RemovePlayer(aZ)
							end
						end
						local function aY(aZ, a2)
							local a3 = a2:FindFirstChildOfClass("Tool")
							local a4 = a2:GetAttribute("EquippedItem")
								or a2:GetAttribute("EquippedWeapon")
								or (aZ and aZ:GetAttribute("EquippedItem"))
								or (a3 and a3.Name)
								or ""
							a4 = _ts(a4 or "")
							if ae.EspExt.Ammo and a4 ~= "" then
								local a5 = a2:GetAttribute("Ammo")
									or (a3 and a3:GetAttribute("Ammo"))
									or (aZ and aZ:GetAttribute("Ammo"))
								local a6 = a2:GetAttribute("MaxAmmo")
									or (a3 and a3:GetAttribute("MaxAmmo"))
									or (aZ and aZ:GetAttribute("MaxAmmo"))
								if type(a5) == "number" and type(a6) == "number" and a6 > 0 then
									return _sf("%s [%d/%d]", a4, _mf(a5), _mf(a6))
								elseif type(a5) == "number" then
									return _sf("%s [%d]", a4, _mf(a5))
								end
							end
							return a4
						end
						local function aZ(a2, a3)
							local a4 = a3:GetAttribute("Armor")
								or a3:GetAttribute("Shield")
								or (a2 and (a2:GetAttribute("Armor") or a2:GetAttribute("Shield")))
							local a5 = a3:GetAttribute("MaxArmor")
								or a3:GetAttribute("MaxShield")
								or (a2 and (a2:GetAttribute("MaxArmor") or a2:GetAttribute("MaxShield")))
								or 100
							if type(a4) == "number" and a4 > 0 then
								return _mc(a4 / _mx(_tn(a5) or 100, 1), 0, 1), a4
							end
							local ff = a3:FindFirstChildOfClass("ForceField")
							if ff then
								return 1, 100
							end
							return 0, 0
						end
						local function a2(a3, a4)
							local a5 = {}
							if ad.DetectedHackers and ad.DetectedHackers[a3] then
								_tin(a5, "HACKER")
							end
							if ad.DetectedMods and ad.DetectedMods[a3] then
								_tin(a5, "MOD")
							end
							if ai.IsShielded and ai:IsShielded(a3, a4) then
								_tin(a5, "SHIELD")
							end
							if ai.IsDeflecting and ai:IsDeflecting(a3, a4) then
								_tin(a5, "DEFLECT")
							end
							if (a3 and a3:GetAttribute("Reloading")) or a4:GetAttribute("Reloading") then
								_tin(a5, "RELOAD")
							end
							if (a3 and a3:GetAttribute("ScopedIn")) or a4:GetAttribute("ScopedIn") then
								_tin(a5, "SCOPED")
							end
							if (a3 and a3:GetAttribute("Crouching")) or a4:GetAttribute("Crouching") then
								_tin(a5, "CROUCH")
							end
							if #a5 == 0 then
								return ""
							end
							return "[" .. _tcc(a5, " | ") .. "]"
						end
						local function a3(a4, a5, a6, a7)
							local a8, a9, a_ = _pc(a5.GetBoundingBox, a5)
							local ba, bb, bc
							if
								a8
								and _tf(a9) == "CFrame"
								and _tf(a_) == "Vector3"
								and a_.Magnitude > 0.1
								and a_.Magnitude < 60
							then
								ba = _mc(_mx(a_.X, a_.Z) * 0.55, 1.4, 5.5)
								bb = _mc(a_.Y * 0.55, 2.2, 5.5)
								bc = _mc(a_.Y * 0.52, 2.4, 5.5)
							else
								ba = 2.1
								bb = 2.8
								bc = 3.0
							end
							local bd = (a7 and (a7.Position + _vn(0, 0.9, 0))) or (a6.Position + _vn(0, bb, 0))
							local be = a6.Position - _vn(0, bc, 0)
							local bf, bh = a4:WorldToViewportPoint(bd)
							local bi, bj = a4:WorldToViewportPoint(be)
							if bf.Z <= 0 and bi.Z <= 0 then
								return _F, nil
							end
							if not bh and not bj then
								return _F, nil
							end
							local bk = _mx(12, _ma(bi.Y - bf.Y))
							local bl = _mx(8, bk * 0.58)
							local bm = (bf.X + bi.X) * 0.5
							local bn = _mn(bf.Y, bi.Y)
							return _T,
								{
									x = bm - bl * 0.5,
									y = bn,
									w = bl,
									h = bk,
									cx = bm,
									cy = bn + bk * 0.5,
									topScreen = bf,
									botScreen = bi,
									halfW = ba,
									topOffset = bb,
									botOffset = bc,
								}
						end
						local function a4(a5, b, a6)
							local a7 = ae.Esp.Box and ae.EspExt.BoxStyle == "2D"
							if a5.BoxFill then
								a5.BoxFill.Visible = ae.Esp.Box and ae.EspExt.BoxFilled
								if a5.BoxFill.Visible then
									a5.BoxFill.Position = _v2(b.x, b.y)
									a5.BoxFill.Size = _v2(b.w, b.h)
									a5.BoxFill.Color = a6
									a5.BoxFill.Transparency = _mc(_tn(ae.EspExt.BoxFillAlpha) or 0.16, 0.02, 0.85)
								end
							end
							if a5.BoxRect then
								a5.BoxRect.Visible = a7
								if a7 then
									a5.BoxRect.Position = _v2(b.x, b.y)
									a5.BoxRect.Size = _v2(b.w, b.h)
									a5.BoxRect.Color = a6
									a5.BoxRect.Thickness = _tn(ae.EspExt.BoxThickness) or 1.5
								end
							end
							if a5.BoxOutline then
								a5.BoxOutline.Visible = a7 and ae.EspExt.BoxOutline
								if a5.BoxOutline.Visible then
									a5.BoxOutline.Position = _v2(b.x, b.y)
									a5.BoxOutline.Size = _v2(b.w, b.h)
									a5.BoxOutline.Thickness = (_tn(ae.EspExt.BoxThickness) or 1.5) + 1.5
								end
							end
						end
						local function a5(a6, b, a7)
							local a8 = ae.Esp.Box and ae.EspExt.BoxStyle == "Corner"
							if not a8 then
								aV(a6.CornerLines, _F)
								aV(a6.CornerOutlines, _F)
								return
							end
							local cw = _mx(4, b.w * 0.28)
							local ch = _mx(4, b.h * 0.25)
							local x1, y1 = b.x, b.y
							local x2, y2 = b.x + b.w, b.y + b.h
							local a9 = {
								{ _v2(x1, y1), _v2(x1 + cw, y1) },
								{ _v2(x1, y1), _v2(x1, y1 + ch) },
								{ _v2(x2, y1), _v2(x2 - cw, y1) },
								{ _v2(x2, y1), _v2(x2, y1 + ch) },
								{ _v2(x1, y2), _v2(x1 + cw, y2) },
								{ _v2(x1, y2), _v2(x1, y2 - ch) },
								{ _v2(x2, y2), _v2(x2 - cw, y2) },
								{ _v2(x2, y2), _v2(x2, y2 - ch) },
							}
							local a_ = _tn(ae.EspExt.BoxThickness) or 1.5
							local ba = ae.EspExt.BoxOutline
							for i = 1, 8 do
								local bb = a9[i]
								local bc = a6.CornerLines[i]
								local bd = a6.CornerOutlines[i]
								if bd then
									bd.Visible = ba
									if ba then
										bd.From = bb[1]
										bd.To = bb[2]
										bd.Thickness = a_ + 1.5
									end
								end
								if bc then
									bc.Visible = _T
									bc.From = bb[1]
									bc.To = bb[2]
									bc.Color = a7
									bc.Thickness = a_
								end
							end
						end
						local function a6(a7, a8, a9, b, a_)
							local ba = ae.Esp.Box and ae.EspExt.BoxStyle == "3D"
							if not ba then
								aV(a7.CubeLines, _F)
								return
							end
							local cf = a9.CFrame
							local hw = b.halfW or 2.0
							local up = b.topOffset or 2.7
							local dn = b.botOffset or 3.0
							local bb = {
								cf:PointToWorldSpace(_vn(-hw, up, -hw)),
								cf:PointToWorldSpace(_vn(hw, up, -hw)),
								cf:PointToWorldSpace(_vn(hw, up, hw)),
								cf:PointToWorldSpace(_vn(-hw, up, hw)),
								cf:PointToWorldSpace(_vn(-hw, -dn, -hw)),
								cf:PointToWorldSpace(_vn(hw, -dn, -hw)),
								cf:PointToWorldSpace(_vn(hw, -dn, hw)),
								cf:PointToWorldSpace(_vn(-hw, -dn, hw)),
							}
							local bc = {}
							for i = 1, 8 do
								local vp, on = a8:WorldToViewportPoint(bb[i])
								if vp.Z <= 0 then
									aV(a7.CubeLines, _F)
									return
								end
								bc[i] = { vec = _v2(vp.X, vp.Y), on = on }
							end
							local bd = _tn(ae.EspExt.BoxThickness) or 1.4
							for i, be in _ip(aS) do
								local bf = a7.CubeLines[i]
								if bf then
									local p1 = bc[be[1]]
									local p2 = bc[be[2]]
									if p1 and p2 and (p1.on or p2.on) then
										bf.Visible = _T
										bf.From = p1.vec
										bf.To = p2.vec
										bf.Color = a_
										bf.Thickness = bd
									else
										bf.Visible = _F
									end
								end
							end
						end
						local function a7(a8, a9, a_, ba)
							if not ae.Esp.Skeleton then
								aV(a8.SkelLines, _F)
								return
							end
							local bb = a_:FindFirstChild("UpperTorso") ~= nil
							local bc = bb and aQ or aR
							local bd = _tn(ae.EspExt.SkeletonThickness) or 1.4
							for i = 1, #aQ do
								local be = a8.SkelLines[i]
								local bf = bc[i]
								if be and bf then
									local bh = a_:FindFirstChild(bf[1])
									local bi = a_:FindFirstChild(bf[2])
									if bh and bi and bh:IsA("BasePart") and bi:IsA("BasePart") then
										local vA, oA = a9:WorldToViewportPoint(bh.Position)
										local vB, oB = a9:WorldToViewportPoint(bi.Position)
										if (oA or oB) and vA.Z > 0 and vB.Z > 0 then
											be.Visible = _T
											be.From = _v2(vA.X, vA.Y)
											be.To = _v2(vB.X, vB.Y)
											be.Color = ba
											be.Thickness = bd
										else
											be.Visible = _F
										end
									else
										be.Visible = _F
									end
								elseif be then
									be.Visible = _F
								end
							end
						end
						local function a8(a9, a_, ba, bb)
							if not ae.EspExt.OffscreenArrows or not a9.ArrowTri then
								if a9.ArrowTri then
									a9.ArrowTri.Visible = _F
								end
								if a9.ArrowOutline then
									a9.ArrowOutline.Visible = _F
								end
								return
							end
							local vp = a_.ViewportSize
							local bc = _v2(vp.X * 0.5, vp.Y * 0.5)
							local bd = a_.CFrame:PointToObjectSpace(ba)
							local be = math.atan2(bd.Y, bd.X)
							local bf = _v2(math.cos(be), -math.sin(be))
							if bf.Magnitude < 0.001 then
								bf = _v2(0, -1)
							else
								bf = bf.Unit
							end
							local bh = _mc(_tn(ae.EspExt.ArrowRadius) or 210, 60, _mn(vp.X, vp.Y) * 0.46)
							local bi = _mc(_tn(ae.EspExt.ArrowSize) or 14, 6, 36)
							local bj = bc + bf * bh
							local bk = _v2(-bf.Y, bf.X)
							local bl = bj - bf * bi
							local bm = bl + bk * (bi * 0.62)
							local bn = bl - bk * (bi * 0.62)
							a9.ArrowTri.Visible = _T
							a9.ArrowTri.PointA = bj
							a9.ArrowTri.PointB = bm
							a9.ArrowTri.PointC = bn
							a9.ArrowTri.Color = ae.EspExt.ArrowColor or bb
							a9.ArrowTri.Filled = ae.EspExt.ArrowFilled ~= _F
							if a9.ArrowOutline then
								a9.ArrowOutline.Visible = _T
								a9.ArrowOutline.PointA = bj
								a9.ArrowOutline.PointB = bm
								a9.ArrowOutline.PointC = bn
							end
						end
						function aO:Step(dt)
							local a9 = aI()
							if not a9 then
								return
							end
							local a_ = a9.CFrame.Position
							local vp = a9.ViewportSize
							local ba = ar:GetMouseLocation()
							local bb = aM(ae.Esp.Font)
							local bc = _tn(ae.Esp.MaxDistance) or 1200
							local bd = _mc(_tn(ae.Esp.TextSize) or 14, 9, 28)
							for _, be in _ip(am:GetPlayers()) do
								if be ~= al then
									local bf = aU(be)
									if bf then
										local bh = (ai.IsEnemy and ai:IsEnemy(be)) or _F
										local bi = (bh and ae.Esp.EnemyEnabled) or ((not bh) and ae.Esp.TeamEnabled)
										local bj = (ai.IsPlayerAlive and ai:IsPlayerAlive(be)) or _F
										if not bi or not bj then
											aW(bf)
										else
											local bk = be.Character
											local bl = (ai.GetCharacterRoot and ai:GetCharacterRoot(bk))
												or (bk and bk:FindFirstChild("HumanoidRootPart"))
											local bm = bk and bk:FindFirstChildOfClass("Humanoid")
											local bn = bk and bk:FindFirstChild("Head")
											if not bk or not bl or not bm then
												aW(bf)
											else
												local bo = (bl.Position - a_).Magnitude
												if bo > bc then
													aW(bf)
												else
													local bp = bh and (ae.Esp.EnemyColor or _cr(255, 75, 95))
														or (ae.Esp.TeamColor or _cr(85, 195, 255))
													if ae.EspExt.VisCheckColor and bh and ai.IsVisible then
														local bq = bn or bl
														local br = ai:IsVisible(a_, bq, bk)
														bp = br and ae.EspExt.VisibleColor or ae.EspExt.OccludedColor
													end
													if ae.EspExt.Rainbow then
														bp = aN.Evaluate(
															bp,
															"Rainbow",
															ae.EspExt.RainbowSpeed,
															(be.UserId % 17) * 0.05
														)
													end
													local bq, b = a3(a9, bk, bl, bn)
													if not bq or not b then
														aX(bf)
														a8(bf, a9, bl.Position, bp)
													else
														if bf.ArrowTri then
															bf.ArrowTri.Visible = _F
														end
														if bf.ArrowOutline then
															bf.ArrowOutline.Visible = _F
														end
														local br = bd
														if ae.EspExt.DistanceScaling then
															br = _mc(_mf(bd - (bo / _mx(bc, 1)) * 3 + 0.5), 10, 26)
														end
														a4(bf, b, bp)
														a5(bf, b, bp)
														a6(bf, a9, bl, b, bp)
														a7(bf, a9, bk, bp)
														if bf.NameLabel then
															bf.NameLabel.Visible = ae.Esp.Name == _T
															if bf.NameLabel.Visible then
																local bs = ae.Esp.DisplayedName
																		and (be:GetAttribute("DisplayedName") or be.DisplayName)
																	or be.Name
																bf.NameLabel.Text = _ts(bs)
																bf.NameLabel.Size = br
																bf.NameLabel.Font = bb
																bf.NameLabel.Color = bp
																bf.NameLabel.Position = _v2(b.cx, b.y - br - 3)
															end
														end
														if bf.FlagsLabel then
															local bs = ae.EspExt.StateFlags and a2(be, bk) or ""
															bf.FlagsLabel.Visible = bs ~= ""
															if bf.FlagsLabel.Visible then
																bf.FlagsLabel.Text = bs
																bf.FlagsLabel.Size = _mx(10, br - 3)
																bf.FlagsLabel.Font = bb
																bf.FlagsLabel.Color = _cr(255, 215, 110)
																bf.FlagsLabel.Position = _v2(
																	b.cx,
																	b.y - (ae.Esp.Name and (br * 2 + 2) or (br + 2))
																)
															end
														end
														local bs = _mc(bm.Health / _mx(bm.MaxHealth, 1), 0, 1)
														if bf.HealthBg and bf.HealthBar then
															bf.HealthBg.Visible = ae.Esp.Health == _T
															bf.HealthBar.Visible = ae.Esp.Health == _T
															if ae.Esp.Health then
																local bt = b.x - 5
																bf.HealthBg.From = _v2(bt, b.y - 1)
																bf.HealthBg.To = _v2(bt, b.y + b.h + 1)
																bf.HealthBar.From = _v2(bt, b.y + b.h)
																bf.HealthBar.To = _v2(bt, b.y + b.h - b.h * bs)
																bf.HealthBar.Color =
																	_cr(_mf(255 * (1 - bs)), _mf(255 * bs), 70)
															end
														end
														if bf.HealthText then
															bf.HealthText.Visible = ae.Esp.Health == _T
																and ae.EspExt.HealthText == _T
																and bm.Health < bm.MaxHealth
															if bf.HealthText.Visible then
																bf.HealthText.Text = _ts(_mf(bm.Health + 0.5))
																bf.HealthText.Size = 10
																bf.HealthText.Font = bb
																bf.HealthText.Color = _cn(1, 1, 1)
																bf.HealthText.Position =
																	_v2(b.x - 16, b.y + b.h - b.h * bs - 5)
															end
														end
														local bt = aZ(be, bk)
														if bf.ArmorBg and bf.ArmorBar then
															local bu = ae.EspExt.ArmorBar and bt > 0
															bf.ArmorBg.Visible = bu
															bf.ArmorBar.Visible = bu
															if bu then
																local bw = b.y + b.h + 4
																bf.ArmorBg.From = _v2(b.x - 1, bw)
																bf.ArmorBg.To = _v2(b.x + b.w + 1, bw)
																bf.ArmorBar.From = _v2(b.x, bw)
																bf.ArmorBar.To = _v2(b.x + b.w * bt, bw)
																bf.ArmorBar.Color = ae.EspExt.ArmorColor
															end
														end
														local bu = b.y
															+ b.h
															+ ((ae.EspExt.ArmorBar and bt > 0) and 8 or 3)
														if bf.DistLabel then
															bf.DistLabel.Visible = ae.Esp.Distance == _T
															if bf.DistLabel.Visible then
																bf.DistLabel.Text = _sf("[%dm]", _mf(bo + 0.5))
																bf.DistLabel.Size = _mx(10, br - 2)
																bf.DistLabel.Font = bb
																bf.DistLabel.Color = _cn(1, 1, 1)
																bf.DistLabel.Position = _v2(b.cx, bu)
																bu = bu + _mx(11, br - 1)
															end
														end
														if bf.WeaponLabel then
															local bw = ae.Esp.Weapon and aY(be, bk) or ""
															bf.WeaponLabel.Visible = ae.Esp.Weapon == _T and bw ~= ""
															if bf.WeaponLabel.Visible then
																bf.WeaponLabel.Text = bw
																bf.WeaponLabel.Size = _mx(10, br - 2)
																bf.WeaponLabel.Font = bb
																bf.WeaponLabel.Color = _cr(220, 220, 255)
																bf.WeaponLabel.Position = _v2(b.cx, bu)
															end
														end
														if bf.TracerLine then
															bf.TracerLine.Visible = ae.Esp.Tracer == _T
															if bf.TracerLine.Visible then
																local bw = ae.EspExt.TracerOrigin or "Bottom"
																local bx
																if bw == "Center" then
																	bx = _v2(vp.X * 0.5, vp.Y * 0.5)
																elseif bw == "Mouse" then
																	bx = ba
																elseif bw == "Top" then
																	bx = _v2(vp.X * 0.5, 0)
																else
																	bx = _v2(vp.X * 0.5, vp.Y)
																end
																bf.TracerLine.From = bx
																bf.TracerLine.To = _v2(b.cx, b.y + b.h)
																bf.TracerLine.Color = bp
															end
														end
														if bf.HeadDot then
															if ae.Esp.HeadMarker and bn then
																local hp, bw = a9:WorldToViewportPoint(bn.Position)
																bf.HeadDot.Visible = bw and hp.Z > 0
																if bf.HeadDot.Visible then
																	bf.HeadDot.Position = _v2(hp.X, hp.Y)
																	bf.HeadDot.Radius =
																		_mc(_tn(ae.EspExt.HeadRadius) or 4, 2, 16)
																	bf.HeadDot.Filled = ae.EspExt.HeadFilled == _T
																	bf.HeadDot.Color = bp
																end
															else
																bf.HeadDot.Visible = _F
															end
														end
														if bf.LookDirLine then
															if ae.EspExt.LookDirection and bn then
																local p0, v0 = a9:WorldToViewportPoint(bn.Position)
																local p1, v1 = a9:WorldToViewportPoint(
																	bn.Position
																		+ bn.CFrame.LookVector
																			* (_tn(ae.EspExt.LookDirLength) or 6)
																)
																if (v0 or v1) and p0.Z > 0 and p1.Z > 0 then
																	bf.LookDirLine.Visible = _T
																	bf.LookDirLine.From = _v2(p0.X, p0.Y)
																	bf.LookDirLine.To = _v2(p1.X, p1.Y)
																	bf.LookDirLine.Color = _cr(255, 240, 120)
																else
																	bf.LookDirLine.Visible = _F
																end
															else
																bf.LookDirLine.Visible = _F
															end
														end
													end
												end
											end
										end
									end
								end
							end
							for be in _pr(aP) do
								if not be or not be.Parent then
									self:RemovePlayer(be)
								end
							end
						end
					end
					az.Esp = aO
					local aP = {}
					do
						local aQ = {
							Original = nil,
							Ghost = Enum.Material.ForceField,
							Flat = Enum.Material.Neon,
							Foil = Enum.Material.Foil,
							Glass = Enum.Material.Glass,
							Neon = Enum.Material.Neon,
							SmoothPlastic = Enum.Material.SmoothPlastic,
							Plastic = Enum.Material.Plastic,
							Metal = Enum.Material.Metal,
							DiamondPlate = Enum.Material.DiamondPlate,
							Ice = Enum.Material.Ice,
							ForceField = Enum.Material.ForceField,
						}
						local aR = {}
						local aS = {}
						local aT = {}
						local aU = {}
						local aV = {}
						local aW = {}
						local aX = {}
						local aY = {}
						local aZ = {}
						local function a2(a3, a4, a5, a6, a7)
							if not a3 or not a3:IsA("BasePart") or not a3.Parent then
								return
							end
							if a4 then
								if not aR[a3] then
									aR[a3] = {
										Material = a3.Material,
										Color = a3.Color,
										Transparency = a3.Transparency,
										Reflectance = a3.Reflectance,
										CastShadow = a3.CastShadow,
									}
								end
								local a8 = aQ[a5]
								if a8 then
									a3.Material = a8
								elseif aR[a3] then
									a3.Material = aR[a3].Material
								end
								if _tf(a6) == "Color3" then
									a3.Color = a6
								end
								if type(a7) == "number" then
									a3.Transparency = _mc(a7, 0, 0.98)
								end
							elseif aR[a3] then
								local a8 = aR[a3]
								_pc(function()
									a3.Material = a8.Material
									a3.Color = a8.Color
									a3.Transparency = a8.Transparency
									a3.Reflectance = a8.Reflectance
									a3.CastShadow = a8.CastShadow
								end)
								aR[a3] = nil
							end
						end
						local function a3(a4, a5)
							if not a4 or not a4.Parent then
								return
							end
							if a5 then
								for _, a6 in _ip(a4:GetDescendants()) do
									if a6:IsA("Shirt") or a6:IsA("Pants") or a6:IsA("ShirtGraphic") then
										if not aS[a6] and a6.Parent then
											aS[a6] = a6.Parent
											a6.Parent = nil
										end
									elseif a6:IsA("Decal") or a6:IsA("Texture") then
										if aT[a6] == nil then
											aT[a6] = a6.Transparency
										end
										a6.Transparency = 1
									elseif a6:IsA("SurfaceAppearance") then
										if not aU[a6] and a6.Parent then
											aU[a6] = a6.Parent
											a6.Parent = nil
										end
									end
								end
							else
								for a6, a7 in _pr(aS) do
									if a6 and (a6:IsDescendantOf(a4) or a6.Parent == nil) and a7 and a7.Parent then
										if a7 == a4 or a7:IsDescendantOf(a4) then
											_pc(function()
												a6.Parent = a7
											end)
											aS[a6] = nil
										end
									end
								end
								for a6, a7 in _pr(aT) do
									if a6 and a6.Parent and a6:IsDescendantOf(a4) then
										_pc(function()
											a6.Transparency = a7
										end)
										aT[a6] = nil
									end
								end
								for a6, a7 in _pr(aU) do
									if a6 and a6.Parent == nil and a7 and a7.Parent then
										if a7 == a4 or a7:IsDescendantOf(a4) then
											_pc(function()
												a6.Parent = a7
											end)
											aU[a6] = nil
										end
									end
								end
							end
						end
						local function a4(a5)
							local ln = _slw(a5.Name)
							if
								ln:find("arm")
								or ln:find("hand")
								or ln:find("glove")
								or ln:find("sleeve")
								or ln:find("wrist")
							then
								return _T
							end
							local p = a5.Parent
							while p and p ~= an do
								local pn = _slw(p.Name)
								if
									pn:find("arm")
									or pn:find("hand")
									or pn:find("glove")
									or pn:find("left")
									or pn:find("right")
								then
									if pn:find("arm") or pn:find("hand") or pn:find("glove") then
										return _T
									end
								end
								p = p.Parent
							end
							return _F
						end
						function aP:TriggerTempCham(a5, a6, a7, a8, a9)
							if not a5 or not a5.Parent then
								return
							end
							aZ[a5] = {
								color = a6 or _cr(255, 80, 80),
								transparency = _tn(a7) or 0.3,
								expires = os.clock() + (_tn(a8) or 0.75),
								material = a9 or "Ghost",
							}
						end
						function aP:StepCharacters()
							local a5 = os.clock()
							local a6 = ae.Chams.CharacterEnabled == _T
							local a7 = ae.ChamsExt.CharacterMode or "Both"
							local a8 = a6 and (a7 == "Highlight" or a7 == "Both")
							local a9 = a6 and (a7 == "Material" or a7 == "Both")
							local a_ = (ae.ChamsExt.CharacterDepthMode == "Occluded") and Enum.HighlightDepthMode.Occluded
								or Enum.HighlightDepthMode.AlwaysOnTop
							local ba = ae.ChamsExt.CharacterRainbow and "Rainbow"
								or (ae.ChamsExt.ColorAnimMode or "Static")
							local bb = ae.ChamsExt.ColorAnimSpeed or 1.0
							for _, bc in _ip(am:GetPlayers()) do
								if bc ~= al and bc.Character and bc.Character.Parent then
									local bd = bc.Character
									local be = (ai.IsEnemy and ai:IsEnemy(bc)) or _F
									local bf = aZ[bd]
									if bf and a5 > bf.expires then
										aZ[bd] = nil
										bf = nil
									end
									local bh = a6 and (be or ae.ChamsExt.TeamChams)
									if bf then
										local hl = aV[bd]
										if not hl or not hl.Parent then
											hl = bd:FindFirstChild("KatalystHubCharacterCham") or _iw("Highlight")
											hl.Name = "KatalystHubCharacterCham"
											hl.Parent = bd
											aV[bd] = hl
										end
										hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
										hl.FillColor = bf.color
										hl.OutlineColor = _cn(1, 1, 1)
										hl.FillTransparency = _mc(bf.transparency, 0, 0.95)
										hl.OutlineTransparency = 0.1
									elseif bh then
										local bi = be and ae.Chams.CharacterColor or ae.ChamsExt.TeamChamsColor
										local bj = aN.Evaluate(bi, ba, bb, (bc.UserId % 13) * 0.04)
										if a8 then
											local hl = aV[bd]
											if not hl or not hl.Parent then
												hl = bd:FindFirstChild("KatalystHubCharacterCham") or _iw("Highlight")
												hl.Name = "KatalystHubCharacterCham"
												hl.Parent = bd
												aV[bd] = hl
											end
											hl.DepthMode = a_
											hl.FillColor = bj
											hl.OutlineColor = ae.ChamsExt.CharacterOutlineColor or bj
											hl.FillTransparency = _mc(_tn(ae.Chams.CharacterTransparency) or 0.35, 0, 1)
											hl.OutlineTransparency =
												_mc(_tn(ae.ChamsExt.CharacterOutlineTrans) or 0.15, 0, 1)
										elseif aV[bd] then
											if aV[bd].Parent then
												aV[bd]:Destroy()
											end
											aV[bd] = nil
										end
										if a9 then
											for _, bk in _ip(bd:GetDescendants()) do
												if bk:IsA("BasePart") and bk.Name ~= "HumanoidRootPart" then
													a2(
														bk,
														_T,
														ae.Chams.CharacterMaterial,
														bj,
														ae.Chams.CharacterTransparency
													)
												end
											end
										else
											for _, bk in _ip(bd:GetDescendants()) do
												if bk:IsA("BasePart") and aR[bk] then
													a2(bk, _F)
												end
											end
										end
										a3(bd, ae.Chams.StripTextures == _T)
									else
										local hl = aV[bd] or bd:FindFirstChild("KatalystHubCharacterCham")
										if hl then
											hl:Destroy()
										end
										aV[bd] = nil
										for _, bi in _ip(bd:GetDescendants()) do
											if bi:IsA("BasePart") and aR[bi] then
												a2(bi, _F)
											end
										end
										a3(bd, _F)
									end
								end
							end
						end
						function aP:StepViewModels(dt)
							local a5 = an and an:FindFirstChild("ViewModels")
							if not a5 then
								return
							end
							local a6 = ae.ChamsExt.ColorAnimSpeed or 1.0
							local a7 = ae.ChamsExt.ColorAnimMode or "Static"
							for _, vm in _ip(a5:GetChildren()) do
								if vm:IsA("Model") then
									if ae.Chams.ViewModelOffsetEnabled then
										local a8 = _cf(
											_tn(ae.Chams.OffsetX) or 0,
											_tn(ae.Chams.OffsetY) or 0,
											_tn(ae.Chams.OffsetZ) or 0
										) * _ca(
											_mr(_tn(ae.Chams.OffsetPitch) or 0),
											_mr(_tn(ae.Chams.OffsetYaw) or 0),
											_mr(_tn(ae.Chams.OffsetRoll) or 0)
										)
										local a9, a_ = _pc(vm.GetPivot, vm)
										if a9 and _tf(a_) == "CFrame" then
											local ba = aY[vm]
											local bb = ba and (a_ * ba:Inverse()) or a_
											_pc(vm.PivotTo, vm, bb * a8)
											aY[vm] = a8
										end
									elseif aY[vm] then
										local a8, a9 = _pc(vm.GetPivot, vm)
										if a8 and _tf(a9) == "CFrame" then
											_pc(vm.PivotTo, vm, a9 * aY[vm]:Inverse())
										end
										aY[vm] = nil
									end
									for _, a8 in _ip(vm:GetDescendants()) do
										if a8:IsA("BasePart") then
											local a9 = a4(a8)
											if a9 then
												local a_ = aN.Evaluate(
													ae.Chams.ArmsColor,
													ae.ChamsExt.ArmsRainbow and "Rainbow" or a7,
													a6,
													0.1
												)
												a2(
													a8,
													ae.Chams.ArmsEnabled == _T,
													ae.ChamsExt.ArmsMaterial or ae.Chams.ArmsMaterial,
													a_,
													ae.ChamsExt.ArmsTransparency
												)
											else
												local a_ = aN.Evaluate(
													ae.Chams.ItemColor,
													ae.ChamsExt.ItemRainbow and "Rainbow" or a7,
													a6,
													0.35
												)
												a2(
													a8,
													ae.Chams.ItemEnabled == _T,
													ae.ChamsExt.ItemMaterial or ae.Chams.ItemMaterial,
													a_,
													ae.ChamsExt.ItemTransparency
												)
											end
											local a_ = (a9 and ae.Chams.ArmsHighlight)
												or ((not a9) and ae.Chams.ItemHighlight)
											local hl = aW[a8] or a8:FindFirstChild("KatalystHubVMHighlight")
											if a_ then
												if not hl or not hl.Parent then
													hl = _iw("Highlight")
													hl.Name = "KatalystHubVMHighlight"
													hl.Adornee = a8
													hl.Parent = a8
													aW[a8] = hl
												end
												if a9 then
													hl.DepthMode = ae.ChamsExt.ArmsHighlightAlwaysOnTop
															and Enum.HighlightDepthMode.AlwaysOnTop
														or Enum.HighlightDepthMode.Occluded
													hl.FillColor = ae.Chams.ArmsHighlightColor or ae.Chams.ArmsColor
													hl.OutlineColor = ae.ChamsExt.ArmsHighlightOutlineColor
														or hl.FillColor
													hl.FillTransparency = _tn(ae.ChamsExt.ArmsHighlightFillTrans) or 0.5
													hl.OutlineTransparency = _tn(ae.ChamsExt.ArmsHighlightOutlineTrans)
														or 0
												else
													hl.DepthMode = ae.ChamsExt.ItemHighlightAlwaysOnTop
															and Enum.HighlightDepthMode.AlwaysOnTop
														or Enum.HighlightDepthMode.Occluded
													hl.FillColor = ae.Chams.ItemHighlightColor or ae.Chams.ItemColor
													hl.OutlineColor = ae.ChamsExt.ItemHighlightOutlineColor
														or hl.FillColor
													hl.FillTransparency = _tn(ae.ChamsExt.ItemHighlightFillTrans) or 0.5
													hl.OutlineTransparency = _tn(ae.ChamsExt.ItemHighlightOutlineTrans)
														or 0
												end
											elseif hl then
												hl:Destroy()
												aW[a8] = nil
											end
											local ba = (a9 and ae.Chams.ArmsWireframe)
												or ((not a9) and ae.Chams.ItemWireframe)
											local sb = aX[a8] or a8:FindFirstChild("KatalystHubWireframe")
											if ba then
												if not sb or not sb.Parent then
													sb = _iw("SelectionBox")
													sb.Name = "KatalystHubWireframe"
													sb.Adornee = a8
													sb.SurfaceTransparency = 1
													sb.Parent = a8
													aX[a8] = sb
												end
												sb.LineThickness =
													_mc(_tn(ae.Chams.WireframeWidth) or 0.03, 0.001, 0.25)
												local bb = a9 and (ae.ChamsExt.ArmsWireColor or ae.Chams.ArmsColor)
													or (ae.ChamsExt.ItemWireColor or ae.Chams.ItemColor)
												sb.Color3 = aN.Evaluate(bb, a7, a6, a9 and 0.1 or 0.35)
											elseif sb then
												sb:Destroy()
												aX[a8] = nil
											end
										elseif a8:IsA("Texture") and ae.Cosmetics and ae.Cosmetics.InvertedWrap then
											a8.StudsPerTileU = -_ma(a8.StudsPerTileU)
										end
									end
									if ae.Chams.ArmsEnabled and ae.ChamsExt.ArmsStripTextures then
										a3(vm, _T)
									elseif ae.Chams.ItemEnabled and ae.ChamsExt.ItemStripTextures then
										a3(vm, _T)
									else
										a3(vm, _F)
									end
								end
							end
						end
						function aP:Step(dt)
							self:StepCharacters()
							self:StepViewModels(dt)
						end
						function aP:CleanupAll()
							for _, hl in _pr(aV) do
								if hl and hl.Parent then
									_pc(hl.Destroy, hl)
								end
							end
							table.clear(aV)
							for _, hl in _pr(aW) do
								if hl and hl.Parent then
									_pc(hl.Destroy, hl)
								end
							end
							table.clear(aW)
							for _, sb in _pr(aX) do
								if sb and sb.Parent then
									_pc(sb.Destroy, sb)
								end
							end
							table.clear(aX)
							for a5, a6 in _pr(aR) do
								if a5 and a5.Parent then
									_pc(function()
										a5.Material = a6.Material
										a5.Color = a6.Color
										a5.Transparency = a6.Transparency
										a5.Reflectance = a6.Reflectance
										a5.CastShadow = a6.CastShadow
									end)
								end
							end
							table.clear(aR)
							for a5, a6 in _pr(aS) do
								if a5 and a6 and a6.Parent then
									_pc(function()
										a5.Parent = a6
									end)
								end
							end
							table.clear(aS)
							for a5, a6 in _pr(aT) do
								if a5 and a5.Parent then
									_pc(function()
										a5.Transparency = a6
									end)
								end
							end
							table.clear(aT)
							for a5, a6 in _pr(aU) do
								if a5 and a6 and a6.Parent then
									_pc(function()
										a5.Parent = a6
									end)
								end
							end
							table.clear(aU)
							table.clear(aY)
							table.clear(aZ)
						end
					end
					az.Chams = aP
					local aQ = {}
					do
						local aR = (ah and ah.BulletTracers)
							or {
								Plain = "",
								Beam = "rbxassetid://12781852245",
								Lightning = "rbxassetid://446111271",
								Trail = "rbxassetid://1274380363",
								Heartrate = "rbxassetid://1274380363",
								Chain = "rbxassetid://12781852245",
								Glitch = "rbxassetid://8089467613",
								Swirl = "rbxassetid://5638168605",
							}
						local aS = {}
						local aT = {}
						local aU = {}
						local aV = {}
						local aW = {}
						local aX = {}
						local aY = {}
						local function aZ()
							local p = _trm(aS)
							if p and p.Parent then
								return p
							end
							p = aE(_iw("Part"))
							p.Name = "KatalystHubTracerPart"
							p.Anchored = _T
							p.CanCollide = _F
							p.CanQuery = _F
							p.CanTouch = _F
							p.CastShadow = _F
							p.Transparency = 1
							p.Size = _vn(0.1, 0.1, 0.1)
							p.Parent = an
							return p
						end
						local function a2(p)
							if not p or not p.Parent then
								return
							end
							for _, a3 in _ip(p:GetChildren()) do
								a3:Destroy()
							end
							p.Transparency = 1
							p.Size = _vn(0.1, 0.1, 0.1)
							p.CFrame = _cf(0, 1e6, 0)
							if #aS < 48 then
								_tin(aS, p)
							else
								p:Destroy()
							end
						end
						function aQ:SpawnImpactSparks(a3, a4)
							if not ae.TracersExt.ImpactSparks or not a3 then
								return
							end
							local a5 = _mc(_mf(_tn(ae.TracersExt.SparksCount) or 6), 2, 16)
							local a6 = a4 or ae.TracersExt.SparksColor or _cr(238, 246, 255)
							local a7 = os.clock()
							for i = 1, a5 do
								local p = aZ()
								p.Material = Enum.Material.Neon
								p.Color = a6
								p.Transparency = 0
								local a8 =
									_vn(math.random(-100, 100), math.random(20, 120), math.random(-100, 100)).Unit
								local a9 = math.random(12, 26) * 0.1
								p.Size = _vn(0.08, 0.08, a9)
								p.CFrame = _CF.lookAt(a3, a3 + a8)
								_tin(
									aV,
									{ part = p, pos = a3, vel = a8 * math.random(10, 22), born = a7, life = 0.28
										+ math.random() * 0.2 }
								)
							end
						end
						function aQ:SpawnTracer(a3, a4, a5)
							if not ae.BulletTracers.Enabled or not a3 or not a4 then
								return
							end
							if (a4 - a3).Magnitude < 0.5 then
								return
							end
							local a6 = ae.BulletTracers
							local a7 = os.clock()
							local a8 = a5 or a6.Color or _cr(155, 125, 255)
							local a9 = ae.TracersExt.Rainbow and aN.Evaluate(a8, "Rainbow", 1.5, 0) or a8
							local a_ = _mc(_tn(a6.Lifetime) or 1.1, 0.1, 6.0)
							local ba = _mc(_tn(a6.FadeTime) or 0.4, 0.05, a_)
							local bb = _mc(_tn(a6.Width) or 0.35, 0.02, 2.5)
							local bc = aZ()
							bc.Name = "KatalystHubTracer"
							bc.CFrame = _cf(a3)
							local a0 = _iw("Attachment")
							a0.WorldPosition = a3
							a0.Parent = bc
							local a1 = _iw("Attachment")
							a1.WorldPosition = ae.TracersExt.Expand and a3:Lerp(a4, 0.12) or a4
							a1.Parent = bc
							local bd = _iw("Beam")
							bd.Attachment0 = a0
							bd.Attachment1 = a1
							bd.FaceCamera = _T
							bd.Color = ColorSequence.new(a9)
							bd.Width0 = bb
							bd.Width1 = bb * 0.65
							bd.LightEmission = a6.Glow and (_tn(a6.Emission) or 1) or 0
							bd.LightInfluence = a6.Glow and 0 or 1
							bd.Texture = aR[a6.Style] or ""
							bd.TextureLength = _tn(a6.TextureLength) or 2.0
							bd.TextureSpeed = _tn(a6.TextureSpeed) or 2.5
							bd.Transparency = NumberSequence.new(0)
							bd.Parent = bc
							local be = nil
							if a6.Glow then
								be = _iw("PointLight")
								be.Color = a9
								be.Brightness = 1.6
								be.Range = 8
								be.Parent = a1
							end
							_tin(
								aT,
								{
									holder = bc,
									a0 = a0,
									a1 = a1,
									beam = bd,
									light = be,
									startPos = a3,
									endPos = a4,
									born = a7,
									life = a_,
									fadeStart = a_ - ba,
									fadeTime = ba,
									width = bb,
									expandProgress = ae.TracersExt.Expand and 0.12 or 1,
								}
							)
							if ae.TracersExt.Draw2DFallback and aF() then
								local bf = aG(
									"Line",
									{ Visible = _F, Thickness = _mc(bb * 4.5, 1, 4), Color = a9, ZIndex = 79 }
								)
								if bf then
									_tin(
										aU,
										{ line = bf, startPos = a3, endPos = a4, born = a7, life = a_, color = a9 }
									)
								end
							end
							self:SpawnImpactSparks(a4, a9)
						end
						function aQ:StepRender(dt)
							local a3 = aI()
							local a4 = os.clock()
							local a5 = _tn(ae.TracersExt.ExpandSpeed) or 18
							for i = #aT, 1, -1 do
								local tr = aT[i]
								local a6 = a4 - tr.born
								if a6 >= tr.life or not tr.holder or not tr.holder.Parent then
									if tr.holder then
										a2(tr.holder)
									end
									_trm(aT, i)
								else
									if tr.expandProgress < 1 then
										tr.expandProgress = _mn(1, tr.expandProgress + dt * a5)
										if tr.a1 and tr.a1.Parent then
											tr.a1.WorldPosition = tr.startPos:Lerp(tr.endPos, tr.expandProgress)
										end
									end
									if a6 >= tr.fadeStart and tr.beam and tr.beam.Parent then
										local a7 = _mc((a6 - tr.fadeStart) / _mx(tr.fadeTime, 0.01), 0, 1)
										tr.beam.Transparency = NumberSequence.new(a7)
										tr.beam.Width0 = tr.width * (1 - a7 * 0.8)
										tr.beam.Width1 = tr.width * 0.65 * (1 - a7 * 0.8)
										if tr.light then
											tr.light.Brightness = 1.6 * (1 - a7)
										end
									end
								end
							end
							for i = #aV, 1, -1 do
								local sp = aV[i]
								local a6 = a4 - sp.born
								if a6 >= sp.life or not sp.part or not sp.part.Parent then
									if sp.part then
										a2(sp.part)
									end
									_trm(aV, i)
								else
									sp.vel = sp.vel + _vn(0, -35 * dt, 0)
									sp.pos = sp.pos + sp.vel * dt
									sp.part.CFrame = _CF.lookAt(sp.pos, sp.pos + sp.vel)
									sp.part.Transparency = _mc(a6 / sp.life, 0, 1)
								end
							end
							for i = #aU, 1, -1 do
								local tr = aU[i]
								local a6 = a4 - tr.born
								if a6 >= tr.life then
									aH(tr.line)
									_trm(aU, i)
								elseif a3 then
									local v0, o0 = a3:WorldToViewportPoint(tr.startPos)
									local v1, o1 = a3:WorldToViewportPoint(tr.endPos)
									if (o0 or o1) and v0.Z > 0 and v1.Z > 0 then
										tr.line.Visible = _T
										tr.line.From = _v2(v0.X, v0.Y)
										tr.line.To = _v2(v1.X, v1.Y)
										tr.line.Transparency = _mc(1 - (a6 / tr.life), 0.05, 1)
										tr.line.Color = tr.color
									else
										tr.line.Visible = _F
									end
								else
									tr.line.Visible = _F
								end
							end
						end
						function aQ:StepVisualCleaners()
							local vc = ae.VisualCleaners
							local a3 = ae.WorldExt.NoFlash == _T
							local a4 = ae.WorldExt.NoSmoke == _T
							local pg = al and al:FindFirstChildOfClass("PlayerGui")
							local a5 = pg and pg:FindFirstChild("MainGui")
							if a5 then
								for _, a6 in _ip(a5:GetDescendants()) do
									if a6:IsA("GuiObject") then
										local ln = _slw(a6.Name)
										local a7 = (vc.HideADSVignette and ln:find("vignette"))
											or (vc.HideScopeOverlay and ln:find("scope"))
											or (vc.HideScopeReticle and ln:find("reticle"))
											or (vc.HideHitmarker and ln:find("hitmarker"))
											or (a3 and (ln:find("blind") or ln:find("flash")))
										if a7 then
											if aW[a6] == nil then
												aW[a6] = a6.Visible
											end
											a6.Visible = _F
										elseif aW[a6] ~= nil then
											a6.Visible = aW[a6]
											aW[a6] = nil
										end
									end
								end
							end
							if a3 and ap then
								for _, a6 in _ip(ap:GetChildren()) do
									if
										a6.Name ~= "KatalystHubColorCorrection"
										and a6.Name ~= "KatalystHubMotionBlur"
									then
										local ln = _slw(a6.Name)
										if
											(a6:IsA("ColorCorrectionEffect") or a6:IsA("BlurEffect"))
											and (ln:find("blind") or ln:find("flash"))
										then
											if aX[a6] == nil then
												aX[a6] = a6.Enabled
											end
											a6.Enabled = _F
										end
									end
								end
							else
								for a6, a7 in _pr(aX) do
									if a6 and a6.Parent then
										_pc(function()
											a6.Enabled = a7
										end)
									end
									aX[a6] = nil
								end
							end
							if a4 or vc.HideGameTracers then
								for _, a6 in _ip(an:GetDescendants()) do
									if vc.HideGameTracers and (a6:IsA("Beam") or a6:IsA("Trail")) then
										if
											not (
												a6.Parent
												and (
													a6.Parent.Name == "KatalystHubTracer"
													or a6.Parent.Name == "KatalystHubTracerPart"
												)
											)
										then
											a6.Enabled = _F
										end
									elseif a4 and (a6:IsA("ParticleEmitter") or a6:IsA("Smoke")) then
										local ln = _slw(a6.Name)
										local pn = a6.Parent and _slw(a6.Parent.Name) or ""
										if
											(ln:find("smoke") or pn:find("smoke"))
											and not (a6.Parent and a6.Parent.Name == "KatalystHubWeatherEmitter")
										then
											if aY[a6] == nil then
												aY[a6] = a6.Enabled
											end
											a6.Enabled = _F
										end
									end
								end
							else
								for a6, a7 in _pr(aY) do
									if a6 and a6.Parent then
										_pc(function()
											a6.Enabled = a7
										end)
									end
									aY[a6] = nil
								end
							end
						end
						function aQ:CleanupAll()
							for _, tr in _ip(aT) do
								if tr.holder and tr.holder.Parent then
									_pc(tr.holder.Destroy, tr.holder)
								end
							end
							table.clear(aT)
							for _, sp in _ip(aV) do
								if sp.part and sp.part.Parent then
									_pc(sp.part.Destroy, sp.part)
								end
							end
							table.clear(aV)
							for _, tr in _ip(aU) do
								aH(tr.line)
							end
							table.clear(aU)
							for _, p in _ip(aS) do
								if p and p.Parent then
									_pc(p.Destroy, p)
								end
							end
							table.clear(aS)
							for a3, a4 in _pr(aW) do
								if a3 and a3.Parent then
									_pc(function()
										a3.Visible = a4
									end)
								end
							end
							table.clear(aW)
							for a3, en in _pr(aX) do
								if a3 and a3.Parent then
									_pc(function()
										a3.Enabled = en
									end)
								end
							end
							table.clear(aX)
							for a3, en in _pr(aY) do
								if a3 and a3.Parent then
									_pc(function()
										a3.Enabled = en
									end)
								end
							end
							table.clear(aY)
						end
					end
					az.Tracers = aQ
					local aR = {}
					do
						local aS = {}
						local aT = {}
						local function aU(aV)
							local ln = _slw(_ts(aV or ""))
							if ln:find("foot") or ln:find("step") or ln:find("walk") or ln:find("run") then
								return "Step", _T
							elseif ln:find("shot") or ln:find("fire") or ln:find("shoot") or ln:find("gun") then
								return "Shot", _F
							elseif ln:find("reload") then
								return "Reload", _F
							elseif ln:find("dash") or ln:find("slide") or ln:find("jump") then
								return "Move", _F
							end
							return _ts(aV or "Sound"), _F
						end
						function aR:Record(aV)
							if not ae.SoundVisualizer.Enabled or not aV or not aV:IsA("Sound") then
								return
							end
							if (aV.Volume or 0) < (_tn(ae.SoundVisualizer.MinVolume) or 0.05) then
								return
							end
							local aW, aX = aU(aV.Name)
							if aX and not ae.SoundVisualizer.Footsteps then
								return
							end
							if (not aX) and not ae.SoundVisualizer.Other then
								return
							end
							local aY = nil
							local aZ = nil
							local a2 = aV.Parent
							while a2 and a2 ~= an do
								if not aZ and a2:IsA("Model") then
									aZ = am:GetPlayerFromCharacter(a2)
								end
								if not aY and a2:IsA("BasePart") then
									aY = a2.Position
								elseif not aY and a2:IsA("Attachment") then
									aY = a2.WorldPosition
								end
								a2 = a2.Parent
							end
							local a3 = ae.SoundVisualizer.Filter or "Enemy"
							if a3 == "Self" and aZ ~= al then
								return
							elseif a3 == "Enemy" and (not aZ or not (ai.IsEnemy and ai:IsEnemy(aZ))) then
								return
							elseif a3 == "Team" and (not aZ or aZ == al or (ai.IsEnemy and ai:IsEnemy(aZ))) then
								return
							end
							if not aY then
								return
							end
							local a4 = _mc(_tn(ae.SoundVisExt.MaxRings) or 24, 4, 64)
							if #aS >= a4 then
								_trm(aS, 1)
							end
							local a5 = _mc(_tn(ae.SoundVisExt.Lifetime) or 1.15, 0.3, 3.0)
							_tin(aS, { Pos = aY, Born = os.clock(), Life = a5, Label = aW, Volume = aV.Volume or 0.5 })
						end
						function aR:Step()
							local aV = aI()
							local aW = os.clock()
							local aX = 0
							local aY = aF() ~= nil
							if ae.SoundVisualizer.Enabled and aV and aY then
								local aZ = aV.CFrame.Position
								local vp = aV.ViewportSize
								local a2 = _v2(vp.X * 0.5, vp.Y * 0.5)
								local a3 = _tn(ae.SoundVisualizer.Range) or 220
								local a4 = ae.SoundVisualizer.Color or _cr(255, 210, 90)
								local a5 = _tn(ae.SoundVisExt.RingThickness) or 1.6
								for i = #aS, 1, -1 do
									local ev = aS[i]
									local a6 = aW - ev.Born
									if a6 > ev.Life then
										_trm(aS, i)
									elseif (ev.Pos - aZ).Magnitude <= a3 then
										local a7 = _mc(a6 / ev.Life, 0, 1)
										local a8 = _mc(1 - a7, 0.05, 1)
										local a9, a_ = aV:WorldToViewportPoint(ev.Pos)
										aX = aX + 1
										local ba = aT[aX]
										if not ba then
											ba = {
												Ring = aG(
													"Circle",
													{ Visible = _F, NumSides = 28, Filled = _F, Thickness = a5, ZIndex = 82 }
												),
												InnerRing = aG(
													"Circle",
													{ Visible = _F, NumSides = 28, Filled = _F, Thickness = 1, ZIndex = 82 }
												),
												Label = aG(
													"Text",
													{ Visible = _F, Center = _T, Outline = _T, Size = 12, ZIndex = 83 }
												),
												Blip = aG(
													"Circle",
													{ Visible = _F, NumSides = 12, Filled = _T, Radius = 4, ZIndex = 83 }
												),
											}
											aT[aX] = ba
										end
										if a_ and a9.Z > 0 then
											local bb = _v2(a9.X, a9.Y)
											if ba.Ring then
												ba.Ring.Visible = _T
												ba.Ring.Position = bb
												ba.Ring.Radius = 8 + a7 * 24
												ba.Ring.Color = a4
												ba.Ring.Transparency = a8
												ba.Ring.Thickness = a5
											end
											if ba.InnerRing then
												ba.InnerRing.Visible = ae.SoundVisExt.PulseSecondRing == _T
												if ba.InnerRing.Visible then
													ba.InnerRing.Position = bb
													ba.InnerRing.Radius = 4 + a7 * 14
													ba.InnerRing.Color = a4
													ba.InnerRing.Transparency = a8 * 0.7
												end
											end
											if ba.Label then
												ba.Label.Visible = _T
												ba.Label.Position = _v2(bb.X, bb.Y - (14 + a7 * 8))
												ba.Label.Text = ev.Label
												ba.Label.Color = a4
												ba.Label.Transparency = a8
											end
											if ba.Blip then
												ba.Blip.Visible = _F
											end
										else
											if ba.Ring then
												ba.Ring.Visible = _F
											end
											if ba.InnerRing then
												ba.InnerRing.Visible = _F
											end
											if ba.Label then
												ba.Label.Visible = _F
											end
											if ba.Blip and ae.SoundVisExt.OffscreenBlip then
												local bb = aV.CFrame:PointToObjectSpace(ev.Pos)
												local bc = math.atan2(bb.Y, bb.X)
												local bd = _v2(math.cos(bc), -math.sin(bc))
												if bd.Magnitude > 0.001 then
													bd = bd.Unit
													ba.Blip.Visible = _T
													ba.Blip.Position = a2 + bd * _mn(vp.X, vp.Y) * 0.36
													ba.Blip.Color = a4
													ba.Blip.Transparency = a8
												else
													ba.Blip.Visible = _F
												end
											elseif ba.Blip then
												ba.Blip.Visible = _F
											end
										end
									end
								end
							end
							for aZ = aX + 1, #aT do
								local a2 = aT[aZ]
								if a2 then
									if a2.Ring then
										a2.Ring.Visible = _F
									end
									if a2.InnerRing then
										a2.InnerRing.Visible = _F
									end
									if a2.Label then
										a2.Label.Visible = _F
									end
									if a2.Blip then
										a2.Blip.Visible = _F
									end
								end
							end
						end
						function aR:CleanupAll()
							for _, aV in _ip(aT) do
								aH(aV.Ring)
								aH(aV.InnerRing)
								aH(aV.Label)
								aH(aV.Blip)
							end
							table.clear(aT)
							table.clear(aS)
						end
					end
					az.SoundVis = aR
					local aS = {}
					do
						local aT = nil
						local aU = nil
						local aV = {}
						local aW = {}
						local aX = nil
						local aY = nil
						local aZ = nil
						local a2 = nil
						local a3 = 0
						local a4 = nil
						local a5 = nil
						local a6 = {}
						local a7 = 0
						local a8 = _F
						local a9 = {}
						local a_ = {}
						local ba = {}
						local bb = nil
						local bc = nil
						local bd = nil
						local be = nil
						local bf = nil
						local function bh(bi, bj)
							local bk = ae.CrosshairExt
							if not bk.AnimEnabled then
								return bi
							end
							local bl = bk.AnimKind or "Shimmer"
							local bm = _tn(bk.AnimSpeed) or 1.4
							local t = os.clock() * bm
							if bl == "Rainbow" then
								return aN.Evaluate(bi, "Rainbow", bm, (bj or 0) * 0.12)
							elseif bl == "Shimmer" then
								local bn = 0.5 + 0.5 * math.sin(t * 3.0 + (bj or 0) * 0.8)
								return bi:Lerp(bk.ShimmerColor or _cr(40, 40, 40), bn * 0.65)
							elseif bl == "Perimeter" then
								return aN.Evaluate(bi, "Linear", bm, (bj or 0) * 0.25)
							elseif bl == "PingPong" then
								local bn = _ma((t % 2) - 1)
								return bi:Lerp(_cn(1, 1, 1), bn * 0.6)
							elseif bl == "Pulse" then
								return aN.Evaluate(bi, "Breathing", bm, 0)
							end
							return bi
						end
						local function bi()
							local bj = _tn(ae.CustomCrosshair.Gap) or 5
							if not ae.CustomCrosshair.DynamicSpread then
								return bj
							end
							local bk = _tn(ae.CrosshairExt.SpreadMin) or 4
							local bl = _tn(ae.CrosshairExt.SpreadMax) or 16
							local bm = _tn(ae.CrosshairExt.SpreadSpeed) or 3
							local _, bn = aJ()
							local bo = 0
							if bn then
								bo = _mc(bn.AssemblyLinearVelocity.Magnitude / 30, 0, 1)
							end
							local bp = os.clock() - (_tn(ad.LastShotAt) or 0)
							local bq = (bp < 0.25) and (1 - bp / 0.25) or 0
							local br = 0.5 + 0.5 * math.sin(os.clock() * bm)
							local bs = _mc(_mx(bo, bq) + br * 0.15, 0, 1)
							return bj + bk + (bl - bk) * bs
						end
						local function bj()
							local bk = aK()
							if not bk then
								return _F
							end
							if aT and aT.Parent then
								return _T
							end
							aT = aE(_iw("ScreenGui"))
							aT.Name = "KatalystHubCrosshairExt"
							aT.IgnoreGuiInset = _T
							aT.ResetOnSpawn = _F
							aT.DisplayOrder = 85
							aT.Parent = bk
							aU = _iw("Frame")
							aU.Name = "Root"
							aU.AnchorPoint = _v2(0.5, 0.5)
							aU.Position = _us(0.5, 0.5)
							aU.Size = _uo(96, 96)
							aU.BackgroundTransparency = 1
							aU.Parent = aT
							aX = _iw("ImageLabel")
							aX.Name = "Img"
							aX.AnchorPoint = _v2(0.5, 0.5)
							aX.Position = _us(0.5, 0.5)
							aX.Size = _uo(32, 32)
							aX.BackgroundTransparency = 1
							aX.Visible = _F
							aX.Parent = aU
							aY = _iw("TextLabel")
							aY.Name = "Txt"
							aY.AnchorPoint = _v2(0.5, 0.5)
							aY.Position = _us(0.5, 0.5)
							aY.Size = _uo(48, 48)
							aY.BackgroundTransparency = 1
							aY.Font = Enum.Font.Code
							aY.TextStrokeTransparency = 0.25
							aY.Visible = _F
							aY.Parent = aU
							aZ = _iw("Frame")
							aZ.Name = "Dot"
							aZ.AnchorPoint = _v2(0.5, 0.5)
							aZ.Position = _us(0.5, 0.5)
							aZ.Size = _uo(4, 4)
							aZ.BorderSizePixel = 0
							aZ.Visible = _F
							aZ.Parent = aU
							local bl = _iw("UICorner")
							bl.CornerRadius = UDim.new(1, 0)
							bl.Parent = aZ
							a2 = _iw("Frame")
							a2.Name = "Circle"
							a2.AnchorPoint = _v2(0.5, 0.5)
							a2.Position = _us(0.5, 0.5)
							a2.Size = _uo(22, 22)
							a2.BackgroundTransparency = 1
							a2.Visible = _F
							a2.Parent = aU
							local bm = _iw("UICorner")
							bm.CornerRadius = UDim.new(1, 0)
							bm.Parent = a2
							local bn = _iw("UIStroke")
							bn.Name = "Stroke"
							bn.Thickness = 1.5
							bn.Parent = a2
							for _, bo in _ip({ "Top", "Bottom", "Left", "Right" }) do
								local bp = _iw("Frame")
								bp.Name = bo
								bp.AnchorPoint = _v2(0.5, 0.5)
								bp.BorderSizePixel = 0
								bp.ZIndex = 2
								bp.Parent = aU
								local bq = _iw("UIStroke")
								bq.Name = "Outline"
								bq.Thickness = 1
								bq.Color = _cn(0, 0, 0)
								bq.Parent = bp
								aV[bo] = bp
								aW[bo] = bq
							end
							return _T
						end
						function aS:StepCrosshair(dt)
							local cc = ae.CustomCrosshair
							local bk = ae.CrosshairExt
							if not cc.Enabled then
								if aT then
									aT.Enabled = _F
								end
								return
							end
							if not bj() then
								return
							end
							aT.Enabled = _T
							if cc.RotationEnabled then
								a3 = (a3 + (_tn(cc.RotationSpeed) or 90) * dt) % 360
								aU.Rotation = a3
							else
								a3 = 0
								aU.Rotation = 0
							end
							local bl = cc.Style or "Lines"
							local bm = cc.Color or _cn(1, 1, 1)
							if aX then
								aX.Visible = (bl == "Image")
								if aX.Visible then
									local bn = _ts(cc.CustomImageUrl or "")
									if bn == "" then
										bn = (bk.ImagePreset == "Reticle" and ah.ReticleIcon)
											or ah.DefaultCrosshair
											or "rbxassetid://89204837120267"
									end
									local sz = _mc(_tn(bk.ImageSize) or 32, 8, 128)
									aX.Size = _uo(sz, sz)
									aX.Image = bn
									aX.ImageColor3 = bh(bm, 1)
									aX.ImageTransparency = _mc(_tn(bk.ImageTransparency) or 0, 0, 0.95)
								end
							end
							if aY then
								aY.Visible = (bl == "Text")
								if aY.Visible then
									aY.Text = _ts(cc.TextContent or "+")
									aY.TextSize = _mc(_tn(bk.TextSize) or 18, 10, 48)
									aY.TextColor3 = bh(bm, 1)
									aY.TextStrokeTransparency = cc.Outline and 0.15 or 1
								end
							end
							if aZ then
								aZ.Visible = (bl == "Dot")
								if aZ.Visible then
									local th = _mc(_tn(bk.Thickness or cc.Thickness) or 2, 2, 16)
									aZ.Size = _uo(th * 2, th * 2)
									aZ.BackgroundColor3 = bh(bm, 1)
								end
							end
							if a2 then
								a2.Visible = (bl == "Circle")
								if a2.Visible then
									local bn = bi()
									local bo = _mc(bn * 2 + (_tn(cc.Length) or 10), 8, 96)
									a2.Size = _uo(bo, bo)
									local st = a2:FindFirstChild("Stroke")
									if st then
										st.Color = bh(bm, 1)
										st.Thickness = _mc(_tn(bk.Thickness or cc.Thickness) or 2, 1, 6)
									end
								end
							end
							local bn = (bl == "Lines")
							local bo = bi()
							local bp = _mc(_tn(cc.Length) or 10, 2, 48)
							local th = _mc(_tn(bk.Thickness or cc.Thickness) or 2, 1, 10)
							local bq = {
								Top = { pos = _un(0.5, 0, 0.5, -(bo + bp * 0.5)), size = _uo(th, bp), idx = 1, show = bk.TopEnabled
									~= _F },
								Bottom = { pos = _un(0.5, 0, 0.5, (bo + bp * 0.5)), size = _uo(th, bp), idx = 2, show = _T },
								Left = { pos = _un(0.5, -(bo + bp * 0.5), 0.5, 0), size = _uo(bp, th), idx = 3, show = _T },
								Right = { pos = _un(0.5, (bo + bp * 0.5), 0.5, 0), size = _uo(bp, th), idx = 4, show = _T },
							}
							for br, bs in _pr(bq) do
								local bt = aV[br]
								local bu = aW[br]
								if bt then
									bt.Visible = bn and bs.show
									if bt.Visible then
										bt.Position = bs.pos
										bt.Size = bs.size
										bt.BackgroundColor3 = bh(bm, bs.idx)
									end
								end
								if bu then
									bu.Enabled = bn and bs.show and (cc.Outline ~= _F)
									bu.Color = bk.OutlineColor or _cn(0, 0, 0)
									bu.Thickness = _mc(_tn(bk.OutlineThickness) or 1, 0.5, 4)
								end
							end
						end
						function aS:StepFovRings()
							if not aF() then
								return
							end
							local bk = aI()
							local vp = bk and bk.ViewportSize or _v2(1920, 1080)
							local bl = (ae.CrosshairExt.FovCenterMode == "Center") and _v2(vp.X * 0.5, vp.Y * 0.5)
								or ar:GetMouseLocation()
							local bm = _mc(_mf(_tn(ae.CrosshairExt.FovSides) or 64), 16, 128)
							local bn = _mc(_tn(ae.CrosshairExt.FovThickness) or 1.5, 0.5, 5)
							local bo = ae.CrosshairExt.FovFilled == _T
							if not a4 then
								a4 = aG("Circle", { Visible = _F, NumSides = bm, Thickness = bn, ZIndex = 70 })
							end
							if not a5 then
								a5 = aG("Circle", { Visible = _F, NumSides = bm, Thickness = bn, ZIndex = 70 })
							end
							if a4 then
								local bp = ae.CrosshairExt.AimFovRingDraw
									and ae.Aimbot
									and ae.Aimbot.Enabled
									and ae.Aimbot.ShowFOV
								a4.Visible = bp == _T
								if a4.Visible then
									local bq = ae.Aimbot.FOVColor or _cr(160, 140, 255)
									if ae.CrosshairExt.FovRainbow then
										bq = aN.Evaluate(bq, "Rainbow", 1.2, 0)
									end
									a4.Position = bl
									a4.Radius = _tn(ae.Aimbot.FOV) or 160
									a4.Color = bq
									a4.NumSides = bm
									a4.Thickness = bn
									a4.Filled = bo
									a4.Transparency = bo and (_tn(ae.CrosshairExt.FovFillAlpha) or 0.08) or 1
								end
							end
							if a5 then
								local bp = ae.CrosshairExt.SilentFovRingDraw
									and ae.SilentAim
									and ae.SilentAim.Enabled
									and ae.SilentAim.ShowFOV
								a5.Visible = bp == _T
								if a5.Visible then
									local bq = ae.SilentAim.FOVColor or _cr(255, 105, 180)
									if ae.CrosshairExt.FovRainbow then
										bq = aN.Evaluate(bq, "Rainbow", 1.2, 0.35)
									end
									a5.Position = bl
									a5.Radius = _tn(ae.SilentAim.FOV) or 220
									a5.Color = bq
									a5.NumSides = bm
									a5.Thickness = bn
									a5.Filled = bo
									a5.Transparency = bo and (_tn(ae.CrosshairExt.FovFillAlpha) or 0.08) or 1
								end
							end
						end
						function aS:TriggerHitmarker(bk)
							if not ae.HudExt.HitmarkerEnabled then
								return
							end
							a8 = bk == _T
							a7 = os.clock() + (_tn(ae.HudExt.HitmarkerDuration) or 0.28)
						end
						function aS:AddDamagePopup(bk, bl, bm)
							if not ae.HudExt.DamageNumbersEnabled or not bk or not aF() then
								return
							end
							local bn = aG(
								"Text",
								{
									Visible = _F,
									Center = _T,
									Outline = _T,
									Size = bm and 18 or 15,
									Color = bm and (ae.HudExt.HitmarkerHeadColor or _cr(255, 70, 70))
										or (ae.HudExt.DamageNumberColor or _cr(255, 230, 120)),
									Text = "-" .. _ts(_mf((bl or 0) + 0.5)),
									ZIndex = 89,
								}
							)
							if bn then
								_tin(
									a9,
									{
										obj = bn,
										worldPos = bk + _vn(
											math.random(-10, 10) * 0.08,
											1.5,
											math.random(-10, 10) * 0.08
										),
										born = os.clock(),
										life = _tn(ae.HudExt.DamageNumberDuration) or 0.9,
									}
								)
							end
						end
						function aS:PushHitlog(bk, bl)
							if not ae.HudExt.HitlogsEnabled then
								return
							end
							local bm = _cr(235, 235, 245)
							if bl == "elim" then
								bm = _cr(72, 199, 142)
							elseif bl == "head" then
								bm = _cr(255, 95, 95)
							elseif bl == "warn" then
								bm = _cr(255, 183, 77)
							end
							_tin(
								a_,
								1,
								{ text = _ts(bk), color = bm, born = os.clock(), life = _tn(ae.HudExt.HitlogDuration)
									or 4.0 }
							)
							local bn = _mc(_mf(_tn(ae.HudExt.HitlogMaxLines) or 6), 1, 14)
							while #a_ > bn do
								_trm(a_)
							end
						end
						function aS:TriggerSideGradient(bk, bl)
							if not ae.HudExt.SideGradientFx then
								return
							end
							local bm = aK()
							if not bm then
								return
							end
							if not bb or not bb.Parent then
								bb = aE(_iw("ScreenGui"))
								bb.Name = "KatalystHubSideGradientFx"
								bb.IgnoreGuiInset = _T
								bb.ResetOnSpawn = _F
								bb.DisplayOrder = 89
								bb.Parent = bm
								bc = _iw("Frame")
								bc.Size = _us(1, 1)
								bc.BackgroundTransparency = 1
								bc.BorderSizePixel = 0
								bc.Parent = bb
								local bn = _iw("UIStroke")
								bn.Name = "EdgeGlow"
								bn.Thickness = 6
								bn.Transparency = 1
								bn.Parent = bc
							end
							local bn = bc and bc:FindFirstChild("EdgeGlow")
							if bn then
								bn.Color = bk or _cr(160, 120, 255)
								bn.Transparency = 0.25
								as:Create(bn, _tw(_mx(0.12, _tn(bl) or 0.35)), { Transparency = 1 }):Play()
							end
						end
						function aS:StepHitmarkersAndPopups(dt)
							local bk = aI()
							local bl = os.clock()
							local vp = bk and bk.ViewportSize or _v2(1920, 1080)
							local bm = _v2(vp.X * 0.5, vp.Y * 0.5)
							if aF() then
								if #a6 == 0 then
									for i = 1, 4 do
										a6[i] = aG("Line", { Visible = _F, Thickness = 2, ZIndex = 89 })
									end
								end
								if ae.HudExt.HitmarkerEnabled and bl < a7 then
									local bn = _mx(0.05, _tn(ae.HudExt.HitmarkerDuration) or 0.28)
									local bo = _mc((a7 - bl) / bn, 0, 1)
									local bp = (_tn(ae.HudExt.HitmarkerGap) or 4) + (1 - bo) * 3
									local sz = _tn(ae.HudExt.HitmarkerSize) or 9
									local bq = a8 and (ae.HudExt.HitmarkerHeadColor or _cr(255, 70, 70))
										or (ae.HudExt.HitmarkerColor or _cn(1, 1, 1))
									local br = { _v2(-1, -1), _v2(1, -1), _v2(-1, 1), _v2(1, 1) }
									for i = 1, 4 do
										local bs = a6[i]
										if bs then
											local d = br[i].Unit
											bs.Visible = _T
											bs.From = bm + d * bp
											bs.To = bm + d * (bp + sz)
											bs.Color = bq
											bs.Thickness = _tn(ae.HudExt.HitmarkerThickness) or 2
											bs.Transparency = bo
										end
									end
								else
									for i = 1, 4 do
										if a6[i] then
											a6[i].Visible = _F
										end
									end
								end
							end
							for i = #a9, 1, -1 do
								local dp = a9[i]
								local bn = bl - dp.born
								if bn >= dp.life then
									aH(dp.obj)
									_trm(a9, i)
								elseif bk then
									local bo = dp.worldPos + _vn(0, bn * 3.2, 0)
									local v, on = bk:WorldToViewportPoint(bo)
									if on and v.Z > 0 then
										dp.obj.Visible = _T
										dp.obj.Position = _v2(v.X, v.Y)
										dp.obj.Transparency = _mc(1 - (bn / dp.life), 0.05, 1)
									else
										dp.obj.Visible = _F
									end
								else
									dp.obj.Visible = _F
								end
							end
							if aF() then
								for i = #a_, 1, -1 do
									if (bl - a_[i].born) > a_[i].life then
										_trm(a_, i)
									end
								end
								local bn = _mc(_mf(_tn(ae.HudExt.HitlogMaxLines) or 6), 1, 14)
								local bo = ae.HudExt.HitlogSide or "TopLeft"
								local bp, bq, br, bs = 18, 86, 16, _F
								if bo == "TopRight" then
									bp, bq, br = _mx(120, vp.X - 240), 86, 16
								elseif bo == "BottomLeft" then
									bp, bq, br = 18, _mx(120, vp.Y - 40), -16
								elseif bo == "BottomRight" then
									bp, bq, br = _mx(120, vp.X - 240), _mx(120, vp.Y - 40), -16
								elseif bo == "Center" then
									bp, bq, br, bs = vp.X * 0.5, 90, 16, _T
								elseif bo == "Crosshair" then
									bp, bq, br, bs = vp.X * 0.5, vp.Y * 0.5 + 34, 16, _T
								end
								for i = 1, bn do
									local bt = a_[i]
									local bu = ba[i]
									if bt and ae.HudExt.HitlogsEnabled then
										if not bu then
											bu = aG("Text", { Visible = _F, Outline = _T, Size = 13, ZIndex = 88 })
											ba[i] = bu
										end
										if bu then
											local bw = _mc(1 - ((bl - bt.born) / bt.life), 0, 1)
											bu.Visible = _T
											bu.Center = bs
											bu.Position = _v2(bp, bq + (i - 1) * br)
											bu.Text = bt.text
											bu.Color = bt.color
											bu.Transparency = _mc(bw * 1.4, 0.05, 1)
										end
									elseif bu then
										bu.Visible = _F
									end
								end
								for i = bn + 1, #ba do
									if ba[i] then
										ba[i].Visible = _F
									end
								end
							end
							if aF() then
								if ae.HudExt.WatermarkHud then
									if not bd then
										bd = aG(
											"Text",
											{ Visible = _F, Outline = _T, Size = 13, Color = _cr(205, 190, 255), ZIndex = 88 }
										)
									end
									if bd then
										local bn = _mc(_mf(1 / _mx(_tn(dt) or 0.016, 0.001) + 0.5), 1, 999)
										bd.Visible = _T
										bd.Position = _v2(14, 12)
										bd.Text =
											_sf("KatalystHub | RIVALS | %s | %d FPS", al and al.Name or "Player", bn)
									end
								elseif bd then
									bd.Visible = _F
								end
							end
							if ae.HudExt.TargetHudEnabled then
								local bn = (ae.TargetLock and ae.TargetLock.Enabled and ad.TargetLockPlayer)
									or ad.SelectedTarget
								if bn and bn.Parent and ai.IsPlayerAlive and ai:IsPlayerAlive(bn) then
									local bo = aK()
									if bo and (not bf or not bf.Parent) then
										bf = aE(_iw("ScreenGui"))
										bf.Name = "KatalystHubTargetHud"
										bf.IgnoreGuiInset = _T
										bf.ResetOnSpawn = _F
										bf.DisplayOrder = 88
										bf.Parent = bo
										be = _iw("Frame")
										be.AnchorPoint = _v2(0.5, 0)
										be.Position = _un(0.5, 0, 0.62, 0)
										be.Size = _uo(220, 48)
										be.BackgroundColor3 = _cr(18, 18, 24)
										be.BackgroundTransparency = 0.2
										be.BorderSizePixel = 0
										be.Parent = bf
										local cr = _iw("UICorner")
										cr.CornerRadius = UDim.new(0, 6)
										cr.Parent = be
										local st = _iw("UIStroke")
										st.Thickness = 1
										st.Color = _cr(140, 120, 255)
										st.Parent = be
										local bp = _iw("TextLabel")
										bp.Name = "TName"
										bp.Position = _uo(10, 4)
										bp.Size = _un(1, -20, 0, 18)
										bp.BackgroundTransparency = 1
										bp.Font = Enum.Font.GothamSemibold
										bp.TextSize = 13
										bp.TextXAlignment = Enum.TextXAlignment.Left
										bp.TextColor3 = _cn(1, 1, 1)
										bp.Parent = be
										local bq = _iw("Frame")
										bq.Name = "BgBar"
										bq.Position = _uo(10, 28)
										bq.Size = _un(1, -20, 0, 10)
										bq.BackgroundColor3 = _cr(35, 35, 45)
										bq.BorderSizePixel = 0
										bq.Parent = be
										local br = _iw("Frame")
										br.Name = "Fill"
										br.Size = _us(1, 1)
										br.BackgroundColor3 = _cr(85, 255, 130)
										br.BorderSizePixel = 0
										br.Parent = bq
									end
									if bf and be then
										bf.Enabled = _T
										local bp = bn.Character and bn.Character:FindFirstChildOfClass("Humanoid")
										local hp = bp and bp.Health or 0
										local bq = bp and _mx(bp.MaxHealth, 1) or 100
										local br = _mc(hp / bq, 0, 1)
										local bs = be:FindFirstChild("TName")
										local bg = be:FindFirstChild("BgBar")
										local bt = bg and bg:FindFirstChild("Fill")
										if bs then
											bs.Text = _sf(
												"%s  (%d/%d HP)",
												bn.DisplayName or bn.Name,
												_mf(hp + 0.5),
												_mf(bq + 0.5)
											)
										end
										if bt then
											bt.Size = _us(br, 1)
											bt.BackgroundColor3 = _cr(_mf(255 * (1 - br)), _mf(255 * br), 75)
										end
									end
								elseif bf then
									bf.Enabled = _F
								end
							elseif bf then
								bf.Enabled = _F
							end
						end
						function aS:OnHitObserved(bk, bl, bm)
							local bn = _slw(_ts(bm or "")):find("head") ~= nil
							self:TriggerHitmarker(bn)
							if bk and bk.Character then
								local bo = bk.Character:FindFirstChild("Head")
									or bk.Character:FindFirstChild("HumanoidRootPart")
								if bo then
									self:AddDamagePopup(bo.Position, bl, bn)
								end
								if ae.PlayerHit and ae.PlayerHit.ChamsEnabled then
									aP:TriggerTempCham(
										bk.Character,
										ae.PlayerHit.ChamsColor,
										ae.PlayerHit.ChamsTransparency,
										ae.PlayerHit.ChamsDuration
									)
								end
							end
							local bo = bk and bk.DisplayName or "Target"
							self:PushHitlog(
								_sf("Hit %s for %d (%s)", bo, _mf((bl or 0) + 0.5), _ts(bm or "Body")),
								bn and "head" or "hit"
							)
							if ae.PlayerHit and ae.PlayerHit.FlashEnabled then
								self:TriggerSideGradient(ae.PlayerHit.FlashColor, ae.PlayerHit.FlashDuration)
							end
						end
						function aS:OnElimObserved(bk)
							if bk and bk.Character and ae.PlayerElimination and ae.PlayerElimination.ChamsEnabled then
								aP:TriggerTempCham(
									bk.Character,
									ae.PlayerElimination.ChamsColor,
									0.2,
									ae.PlayerElimination.ChamsDuration
								)
							end
							local bl = bk and bk.DisplayName or "Target"
							self:PushHitlog("Eliminated " .. bl, "elim")
							if ae.PlayerElimination and ae.PlayerElimination.KillFlashEnabled then
								self:TriggerSideGradient(
									ae.PlayerElimination.KillFlashColor,
									ae.PlayerElimination.KillFlashDuration
								)
							end
						end
						function aS:CleanupAll()
							if aT and aT.Parent then
								_pc(aT.Destroy, aT)
							end
							aT, aU, aX, aY, aZ, a2 = nil, nil, nil, nil, nil, nil
							table.clear(aV)
							table.clear(aW)
							if bb and bb.Parent then
								_pc(bb.Destroy, bb)
							end
							bb, bc = nil, nil
							if bf and bf.Parent then
								_pc(bf.Destroy, bf)
							end
							bf, be = nil, nil
							aH(a4)
							aH(a5)
							aH(bd)
							a4, a5, bd = nil, nil, nil
							for _, l in _ip(a6) do
								aH(l)
							end
							table.clear(a6)
							for _, dp in _ip(a9) do
								aH(dp.obj)
							end
							table.clear(a9)
							for _, l in _ip(ba) do
								aH(l)
							end
							table.clear(ba)
							table.clear(a_)
						end
					end
					az.Hud = aS
					local aT = {}
					do
						local aU = nil
						local aV = nil
						local aW = nil
						local aX = nil
						local aY = 0
						local aZ = _F
						local a2 = {}
						local a3 = {}
						local a4 = {}
						local a5 = nil
						local a6 = nil
						function aT:StepCamera()
							local a7 = aI()
							if a7 then
								if ae.Camera.FovEnabled then
									if ad.OrigCameraFov == nil then
										ad.OrigCameraFov = a7.FieldOfView
									end
									a7.FieldOfView = _mc(_tn(ae.Camera.Fov) or 90, 30, 120)
								elseif ad.OrigCameraFov ~= nil then
									a7.FieldOfView = ad.OrigCameraFov
									ad.OrigCameraFov = nil
								end
								if ae.Camera.ThirdPerson then
									local a8, a9 = aJ()
									local a_ = a8 and a8:FindFirstChild("Head")
									if a_ or a9 then
										local ba = _mc(_tn(ae.Camera.ThirdPersonDistance) or 10, 3, 28)
										a7.CFrame = a7.CFrame * _cf(0, 1.5, ba)
									end
								end
								if ae.Camera.StretchedEnabled then
									local sy = _mc(_tn(ae.Camera.StretchedY) or 0.78, 0.4, 1.5)
									a7.CFrame = a7.CFrame * _cf(0, 0, 0, 1, 0, 0, 0, sy, 0, 0, 0, 1)
								end
							end
							if ap then
								local mb = ap:FindFirstChild("KatalystHubMotionBlur")
								if ae.Camera.MotionBlurEnabled then
									if not mb then
										mb = aE(_iw("BlurEffect"))
										mb.Name = "KatalystHubMotionBlur"
										mb.Parent = ap
									end
									mb.Size = _mc(_tn(ae.Camera.MotionBlurSize) or 12, 1, 56)
								elseif mb then
									mb:Destroy()
								end
							end
						end
						local function a7(a8)
							local a9 = a8.CFrame.Position + _vn(math.random(-150, 150), 90, math.random(-150, 150))
							local a_ = _mc(_tn(ae.SkyWeather.LightningThickness) or 2.2, 0.5, 6)
							local ba = ae.SkyWeather.LightningColor or _cr(185, 165, 255)
							local bb = math.random(4, 7)
							local bc = a9
							local bd = a9
							for i = 1, bb do
								local be = bc + _vn(math.random(-18, 18), -16, math.random(-18, 18))
								local bf = (be - bc).Magnitude
								local bh = _iw("Part")
								bh.Name = "KatalystHubLightningBolt"
								bh.Anchored = _T
								bh.CanCollide = _F
								bh.CanQuery = _F
								bh.CanTouch = _F
								bh.Material = Enum.Material.Neon
								bh.Color = ba
								bh.Size = _vn(a_ * (1 - i * 0.08), a_ * (1 - i * 0.08), bf)
								bh.CFrame = _CF.lookAt(bc:Lerp(be, 0.5), be)
								bh.Parent = an
								_tkd(0.14, function()
									if bh and bh.Parent then
										bh:Destroy()
									end
								end)
								bc = be
								bd = be
							end
							local be = (bd - a8.CFrame.Position).Magnitude
							local bf = _tn(ae.SkyWeather.ThunderVolume) or 0.7
							if bf > 0.01 then
								local bh = _mc(be / 340, 0.05, 1.5)
								local bi = _mc(1 - (be / 450), 0.15, 1) * bf
								_tkd(bh, function()
									if ad.Unloaded or not at then
										return
									end
									local bj = _iw("Sound")
									bj.SoundId = "rbxassetid://130818250"
									bj.Volume = _mc(bi, 0.05, 2)
									bj.PlaybackSpeed = 0.85 + math.random() * 0.25
									bj.Parent = at
									bj:Play()
									_tkd(4, function()
										if bj and bj.Parent then
											bj:Destroy()
										end
									end)
								end)
							end
						end
						function aT:StepLightingAndWeather()
							if not ap then
								return
							end
							if ae.Lighting.Override then
								if not aU then
									aU = {
										Ambient = ap.Ambient,
										OutdoorAmbient = ap.OutdoorAmbient,
										ColorShift_Top = ap.ColorShift_Top,
										ColorShift_Bottom = ap.ColorShift_Bottom,
										GlobalShadows = ap.GlobalShadows,
										ClockTime = ap.ClockTime,
										ExposureCompensation = ap.ExposureCompensation,
									}
								end
								ap.Ambient = ae.Lighting.Ambient
								ap.OutdoorAmbient = ae.Lighting.OutdoorAmbient
								ap.ColorShift_Top = ae.Lighting.ColorShiftTop
								ap.ColorShift_Bottom = ae.Lighting.ColorShiftBottom
								if not (ae.WorldExt.FpsBoost and ae.WorldExt.FpsDisableShadows) then
									ap.GlobalShadows = ae.Lighting.GlobalShadows
								end
								ap.ClockTime = ae.Lighting.ClockTime
								ap.ExposureCompensation = ae.Lighting.Exposure
							elseif aU then
								for k, v in _pr(aU) do
									_pc(function()
										ap[k] = v
									end)
								end
								aU = nil
							end
							if ae.WorldExt.NoFog or ae.WorldExt.FogEnabled then
								if not aV then
									aV = { FogStart = ap.FogStart, FogEnd = ap.FogEnd, FogColor = ap.FogColor }
								end
								if ae.WorldExt.NoFog then
									ap.FogStart = 1e6
									ap.FogEnd = 1e7
								else
									ap.FogStart = _tn(ae.WorldExt.FogStart) or 60
									ap.FogEnd = _tn(ae.WorldExt.FogEnd) or 450
									ap.FogColor = ae.WorldExt.FogColor or _cr(165, 160, 195)
								end
							elseif aV then
								ap.FogStart = aV.FogStart
								ap.FogEnd = aV.FogEnd
								ap.FogColor = aV.FogColor
								aV = nil
							end
							local cc = ap:FindFirstChild("KatalystHubColorCorrection")
							if ae.Lighting.CCEnabled then
								if not cc then
									cc = aE(_iw("ColorCorrectionEffect"))
									cc.Name = "KatalystHubColorCorrection"
									cc.Parent = ap
								end
								cc.Saturation = ae.Lighting.Saturation
								cc.Brightness = ae.Lighting.Brightness
								cc.Contrast = _tn(ae.WorldExt.CCContrast) or 0
								cc.TintColor = ae.WorldExt.CCTintColor or _cn(1, 1, 1)
							elseif cc then
								cc:Destroy()
							end
							local sr = ap:FindFirstChild("KatalystHubSunRays")
							if ae.Lighting.SunRaysEnabled then
								if not sr then
									sr = aE(_iw("SunRaysEffect"))
									sr.Name = "KatalystHubSunRays"
									sr.Parent = ap
								end
								sr.Intensity = ae.Lighting.SunIntensity
								sr.Spread = ae.Lighting.SunSpread
							elseif sr then
								sr:Destroy()
							end
							local a8 = ap:FindFirstChild("KatalystHubAtmosphere")
							if ae.Lighting.AtmosphereEnabled and not ae.WorldExt.NoFog then
								if not a8 then
									a8 = aE(_iw("Atmosphere"))
									a8.Name = "KatalystHubAtmosphere"
									a8.Parent = ap
								end
								a8.Density = ae.Lighting.AtmoDensity
								a8.Offset = ae.Lighting.AtmoOffset
								a8.Glare = ae.Lighting.AtmoGlare
								a8.Haze = ae.Lighting.AtmoHaze
								a8.Color = ae.WorldExt.AtmoColor or _cr(199, 199, 215)
								a8.Decay = ae.WorldExt.AtmoDecay or _cr(106, 112, 125)
							elseif a8 then
								a8:Destroy()
							end
							local a9 = ap:FindFirstChild("KatalystHubSky")
							local a_ = aL[ae.SkyWeather.Skybox]
							if a_ then
								if not a9 then
									a9 = aE(_iw("Sky"))
									a9.Name = "KatalystHubSky"
									a9.Parent = ap
								end
								for ba, bb in _pr(a_) do
									a9[ba] = bb
								end
							elseif a9 then
								a9:Destroy()
							end
							local ba = ae.SkyWeather.Weather or "None"
							local bb = aI()
							local bc = _mc(_tn(ae.WorldExt.WeatherRate) or 1.0, 0.25, 2.5)
							if ba ~= "None" and bb then
								if not aW or not aW.Parent then
									aW = aE(_iw("Part"))
									aW.Name = "KatalystHubWeatherEmitter"
									aW.Anchored = _T
									aW.CanCollide = _F
									aW.CanQuery = _F
									aW.CanTouch = _F
									aW.Transparency = 1
									aW.Size = _vn(100, 1, 100)
									aW.Parent = an
									local pe = _iw("ParticleEmitter")
									pe.Name = "Emitter"
									pe.Parent = aW
								end
								aW.CFrame = _cf(bb.CFrame.Position + _vn(0, 36, 0))
								local pe = aW:FindFirstChild("Emitter")
								if pe then
									if ba == "Rain" then
										pe.Texture = (ah.WeatherTextures and ah.WeatherTextures.Sparkles)
											or "rbxasset://textures/particles/sparkles_main.dds"
										pe.Rate = 280 * bc
										pe.Speed = _NR.new(60, 88)
										pe.Lifetime = _NR.new(0.8, 1.3)
										pe.Size = NumberSequence.new(0.24)
										pe.Color = ColorSequence.new(_cr(165, 200, 255))
									elseif ba == "Snow" or ba == "Blizzard" then
										pe.Texture = (ah.WeatherTextures and ah.WeatherTextures.Smoke)
											or "rbxasset://textures/particles/smoke_main.dds"
										pe.Rate = ((ba == "Blizzard") and 320 or 140) * bc
										pe.Speed = _NR.new(12, ba == "Blizzard" and 34 or 22)
										pe.Lifetime = _NR.new(2, 3.6)
										pe.Size = NumberSequence.new(0.55)
										pe.Color = ColorSequence.new(_cn(1, 1, 1))
									end
								end
								if ae.SkyWeather.AmbientSoundEnabled and at then
									if not aX or not aX.Parent then
										aX = aE(_iw("Sound"))
										aX.Name = "KatalystHubAmbientRain"
										aX.SoundId = "rbxassetid://236148387"
										aX.Looped = _T
										aX.Parent = at
										aX:Play()
									end
									aX.Volume = _mc(_tn(ae.SkyWeather.AmbientVolume) or 0.35, 0, 1.5)
								elseif aX then
									aX:Stop()
									aX:Destroy()
									aX = nil
								end
								if
									ae.SkyWeather.LightningEnabled
									and (ba == "Rain" or ba == "Blizzard")
									and (os.clock() - aY) > 6.5
								then
									aY = os.clock()
									a7(bb)
								end
							else
								if aW then
									aW:Destroy()
									aW = nil
								end
								if aX then
									aX:Stop()
									aX:Destroy()
									aX = nil
								end
							end
						end
						function aT:ApplyFpsBoost(a8)
							if a8 then
								if aZ then
									return
								end
								aZ = _T
								if ap and ae.WorldExt.FpsDisableShadows then
									if a6 == nil then
										a6 = ap.GlobalShadows
									end
									ap.GlobalShadows = _F
								end
								local a9 = an and an:FindFirstChildOfClass("Terrain")
								if a9 and _pc(function()
									return a9.Decoration
								end) then
									if a5 == nil then
										_pc(function()
											a5 = a9.Decoration
										end)
									end
									_pc(function()
										a9.Decoration = _F
									end)
								end
								for _, a_ in _ip(an:GetDescendants()) do
									if a_:IsA("BasePart") then
										if not a2[a_] then
											a2[a_] = { Material = a_.Material, CastShadow = a_.CastShadow }
										end
										if ae.WorldExt.FpsDisableShadows then
											a_.CastShadow = _F
										end
										if
											ae.WorldExt.FpsLowMaterials
											and a_.Material ~= Enum.Material.ForceField
											and a_.Material ~= Enum.Material.Neon
										then
											a_.Material = Enum.Material.SmoothPlastic
										end
									elseif
										ae.WorldExt.FpsDisableParticles
										and (
											a_:IsA("ParticleEmitter")
											or a_:IsA("Trail")
											or a_:IsA("Smoke")
											or a_:IsA("Fire")
											or a_:IsA("Sparkles")
										)
									then
										if
											not (
												a_.Parent
												and (
													a_.Parent.Name == "KatalystHubWeatherEmitter"
													or a_.Parent.Name == "KatalystHubTracer"
													or a_.Parent.Name == "KatalystHubTracerPart"
												)
											)
										then
											if a3[a_] == nil then
												a3[a_] = a_.Enabled
											end
											a_.Enabled = _F
										end
									elseif ae.WorldExt.FpsHideDecals and (a_:IsA("Decal") or a_:IsA("Texture")) then
										if a4[a_] == nil then
											a4[a_] = a_.Transparency
										end
										a_.Transparency = 1
									end
								end
							elseif aZ then
								aZ = _F
								if ap and a6 ~= nil then
									_pc(function()
										ap.GlobalShadows = a6
									end)
									a6 = nil
								end
								local a9 = an and an:FindFirstChildOfClass("Terrain")
								if a9 and a5 ~= nil then
									_pc(function()
										a9.Decoration = a5
									end)
									a5 = nil
								end
								for a_, ba in _pr(a2) do
									if a_ and a_.Parent then
										_pc(function()
											a_.Material = ba.Material
											a_.CastShadow = ba.CastShadow
										end)
									end
								end
								table.clear(a2)
								for a_, en in _pr(a3) do
									if a_ and a_.Parent then
										_pc(function()
											a_.Enabled = en
										end)
									end
								end
								table.clear(a3)
								for a_, tr in _pr(a4) do
									if a_ and a_.Parent then
										_pc(function()
											a_.Transparency = tr
										end)
									end
								end
								table.clear(a4)
							end
						end
						function aT:Step()
							self:StepLightingAndWeather()
							self:ApplyFpsBoost(ae.WorldExt.FpsBoost == _T)
						end
						function aT:CleanupAll()
							self:ApplyFpsBoost(_F)
							if aU and ap then
								for k, v in _pr(aU) do
									_pc(function()
										ap[k] = v
									end)
								end
								aU = nil
							end
							if aV and ap then
								_pc(function()
									ap.FogStart = aV.FogStart
									ap.FogEnd = aV.FogEnd
									ap.FogColor = aV.FogColor
								end)
								aV = nil
							end
							if ad.OrigCameraFov ~= nil then
								local a8 = aI()
								if a8 then
									a8.FieldOfView = ad.OrigCameraFov
								end
								ad.OrigCameraFov = nil
							end
							if aW then
								aW:Destroy()
								aW = nil
							end
							if aX then
								aX:Stop()
								aX:Destroy()
								aX = nil
							end
							if ap then
								for _, n in _ip({
									"KatalystHubMotionBlur",
									"KatalystHubColorCorrection",
									"KatalystHubSunRays",
									"KatalystHubAtmosphere",
									"KatalystHubSky",
								}) do
									local a8 = ap:FindFirstChild(n)
									if a8 then
										a8:Destroy()
									end
								end
							end
						end
					end
					az.World = aT
					do
						local function aU(aV)
							if not ab then
								return _F
							end
							local aW = ab.Options
							local aX = ab.Toggles
							return (not aW or aW[aV] == nil) and (not aX or aX[aV] == nil)
						end
						local function aV(gb, aW, aX, aY, cb)
							if gb and aU(aW) and type(gb.AddToggle) == "function" then
								gb:AddToggle(aW, { Text = aX, Default = aY, Callback = cb })
							end
						end
						local function aW(gb, aX, aY, aZ, a2, a3, a4, a5, cb)
							if gb and aU(aX) and type(gb.AddSlider) == "function" then
								gb:AddSlider(
									aX,
									{ Text = aY, Min = aZ, Max = a2, Default = a3, Decimals = a4 or 0, Suffix = a5 or "", Callback = cb }
								)
							end
						end
						local function aX(gb, aY, aZ, a2, a3, cb)
							if gb and aU(aY) and type(gb.AddDropdown) == "function" then
								gb:AddDropdown(aY, { Text = aZ, Values = a2, Default = a3, Callback = cb })
							end
						end
						local function aY(gb, aZ, a2, a3, cb)
							if gb and aU(aZ) and type(gb.AddColorPicker) == "function" then
								gb:AddColorPicker(aZ, { Text = a2, Default = a3, Callback = cb })
							end
						end
						local function aZ(gb, a2, a3, a4, a5, cb)
							if gb and aU(a2) and type(gb.AddInput) == "function" then
								gb:AddInput(a2, { Text = a3, Default = a4, Placeholder = a5 or "", Callback = cb })
							end
						end
						if ac.TabEsp and type(ac.TabEsp.AddGroupbox) == "function" then
							local a2 = ac.TabEsp:AddGroupbox("ESP Style, Bars & Offscreen", "box")
							aX(a2, "EspBoxStyle", "Box Style", { "2D", "Corner", "3D" }, ae.EspExt.BoxStyle, function(v)
								ae.EspExt.BoxStyle = v
							end)
							aV(a2, "EspBoxOutline", "Box Outline", ae.EspExt.BoxOutline, function(v)
								ae.EspExt.BoxOutline = v
							end)
							aV(a2, "EspBoxFilled", "Filled Box", ae.EspExt.BoxFilled, function(v)
								ae.EspExt.BoxFilled = v
							end)
							aW(
								a2,
								"EspBoxFillAlpha",
								"Box Fill Alpha",
								0.05,
								0.8,
								ae.EspExt.BoxFillAlpha,
								2,
								"",
								function(v)
									ae.EspExt.BoxFillAlpha = v
								end
							)
							aW(a2, "EspBoxThick", "Box Thickness", 1, 4, ae.EspExt.BoxThickness, 1, "px", function(v)
								ae.EspExt.BoxThickness = v
							end)
							aV(a2, "EspRainbow", "Rainbow ESP", ae.EspExt.Rainbow, function(v)
								ae.EspExt.Rainbow = v
							end)
							aW(a2, "EspRainbowSpd", "Rainbow Speed", 0.2, 4, ae.EspExt.RainbowSpeed, 1, "x", function(v)
								ae.EspExt.RainbowSpeed = v
							end)
							aV(a2, "EspArmorBar", "Armor / Shield Bar", ae.EspExt.ArmorBar, function(v)
								ae.EspExt.ArmorBar = v
							end)
							aY(a2, "EspArmorCol", "Armor Bar Color", ae.EspExt.ArmorColor, function(c)
								ae.EspExt.ArmorColor = c
							end)
							aV(a2, "EspHealthText", "Numeric Health", ae.EspExt.HealthText, function(v)
								ae.EspExt.HealthText = v
							end)
							aV(a2, "EspAmmo", "Weapon Ammo", ae.EspExt.Ammo, function(v)
								ae.EspExt.Ammo = v
							end)
							aV(a2, "EspStateFlags", "State Flags", ae.EspExt.StateFlags, function(v)
								ae.EspExt.StateFlags = v
							end)
							aV(a2, "EspDistScale", "Distance Text Scaling", ae.EspExt.DistanceScaling, function(v)
								ae.EspExt.DistanceScaling = v
							end)
							aX(
								a2,
								"EspFont",
								"ESP Font",
								{ "KatalystHub Pixel", "Proggy Clean", "Roboto", "Inconsolata" },
								ae.Esp.Font or "KatalystHub Pixel",
								function(v)
									ae.Esp.Font = v
								end
							)
							aX(
								a2,
								"EspTracerOrigin",
								"Tracer Origin",
								{ "Bottom", "Center", "Mouse", "Top" },
								ae.EspExt.TracerOrigin,
								function(v)
									ae.EspExt.TracerOrigin = v
								end
							)
							aV(a2, "EspLookDir", "Look Direction", ae.EspExt.LookDirection, function(v)
								ae.EspExt.LookDirection = v
							end)
							aV(a2, "EspVisCheckCol", "Visibility Color Override", ae.EspExt.VisCheckColor, function(v)
								ae.EspExt.VisCheckColor = v
							end)
							aY(a2, "EspVisCol", "Visible Color", ae.EspExt.VisibleColor, function(c)
								ae.EspExt.VisibleColor = c
							end)
							aY(a2, "EspOccCol", "Occluded Color", ae.EspExt.OccludedColor, function(c)
								ae.EspExt.OccludedColor = c
							end)
							aV(a2, "EspArrows", "Offscreen Arrows", ae.EspExt.OffscreenArrows, function(v)
								ae.EspExt.OffscreenArrows = v
							end)
							aW(a2, "EspArrowRad", "Arrow Radius", 80, 420, ae.EspExt.ArrowRadius, 0, "px", function(v)
								ae.EspExt.ArrowRadius = v
							end)
							aW(a2, "EspArrowSize", "Arrow Size", 8, 28, ae.EspExt.ArrowSize, 0, "px", function(v)
								ae.EspExt.ArrowSize = v
							end)
							aY(a2, "EspArrowCol", "Arrow Color", ae.EspExt.ArrowColor, function(c)
								ae.EspExt.ArrowColor = c
							end)
						end
						if ac.TabChams and type(ac.TabChams.AddGroupbox) == "function" then
							local a2 = ac.TabChams:AddGroupbox("Chams Modes, Highlights & Clean", "sparkles")
							aX(
								a2,
								"CharChamMode",
								"Character Chams Mode",
								{ "Both", "Highlight", "Material" },
								ae.ChamsExt.CharacterMode,
								function(v)
									ae.ChamsExt.CharacterMode = v
								end
							)
							aX(
								a2,
								"CharDepthMode",
								"Highlight DepthMode",
								{ "AlwaysOnTop", "Occluded" },
								ae.ChamsExt.CharacterDepthMode,
								function(v)
									ae.ChamsExt.CharacterDepthMode = v
								end
							)
							aY(
								a2,
								"CharOutlineCol",
								"Character Outline Color",
								ae.ChamsExt.CharacterOutlineColor,
								function(c)
									ae.ChamsExt.CharacterOutlineColor = c
								end
							)
							aV(a2, "CharRainbow", "Character Rainbow", ae.ChamsExt.CharacterRainbow, function(v)
								ae.ChamsExt.CharacterRainbow = v
							end)
							aV(a2, "TeamChams", "Team Chams", ae.ChamsExt.TeamChams, function(v)
								ae.ChamsExt.TeamChams = v
							end)
							aY(a2, "TeamChamsCol", "Team Chams Color", ae.ChamsExt.TeamChamsColor, function(c)
								ae.ChamsExt.TeamChamsColor = c
							end)
							aX(
								a2,
								"ArmsChamMat",
								"Arms Material",
								{ "Ghost", "Flat", "Foil", "Glass", "Neon", "Original" },
								ae.ChamsExt.ArmsMaterial,
								function(v)
									ae.ChamsExt.ArmsMaterial = v
								end
							)
							aX(
								a2,
								"ItemChamMat",
								"Item Material",
								{ "Flat", "Ghost", "Foil", "Glass", "Neon", "Original" },
								ae.ChamsExt.ItemMaterial,
								function(v)
									ae.ChamsExt.ItemMaterial = v
								end
							)
							aV(a2, "ArmsHighlight", "Arms Highlight", ae.Chams.ArmsHighlight, function(v)
								ae.Chams.ArmsHighlight = v
							end)
							aY(a2, "ArmsHLCol", "Arms Highlight Color", ae.Chams.ArmsHighlightColor, function(c)
								ae.Chams.ArmsHighlightColor = c
							end)
							aV(a2, "ItemHighlight", "Item Highlight", ae.Chams.ItemHighlight, function(v)
								ae.Chams.ItemHighlight = v
							end)
							aY(a2, "ItemHLCol", "Item Highlight Color", ae.Chams.ItemHighlightColor, function(c)
								ae.Chams.ItemHighlightColor = c
							end)
							aW(
								a2,
								"WireWidth",
								"Wireframe Width",
								0.005,
								0.15,
								ae.Chams.WireframeWidth or 0.03,
								3,
								"",
								function(v)
									ae.Chams.WireframeWidth = v
								end
							)
							aX(
								a2,
								"ChamsColorAnim",
								"Color Animation",
								{ "Static", "Rainbow", "Breathing", "Strobe", "Opposite", "Linear" },
								ae.ChamsExt.ColorAnimMode,
								function(v)
									ae.ChamsExt.ColorAnimMode = v
								end
							)
							aW(
								a2,
								"VMPitch",
								"ViewModel Pitch",
								-45,
								45,
								ae.Chams.OffsetPitch or 0,
								1,
								"deg",
								function(v)
									ae.Chams.OffsetPitch = v
								end
							)
							aW(a2, "VMYaw", "ViewModel Yaw", -45, 45, ae.Chams.OffsetYaw or 0, 1, "deg", function(v)
								ae.Chams.OffsetYaw = v
							end)
							aW(a2, "VMRoll", "ViewModel Roll", -45, 45, ae.Chams.OffsetRoll or 0, 1, "deg", function(v)
								ae.Chams.OffsetRoll = v
							end)
							aV(a2, "NoFlashEn", "No Flash (BlindEffect)", ae.WorldExt.NoFlash, function(v)
								ae.WorldExt.NoFlash = v
							end)
							aV(a2, "NoSmokeEn", "No Smoke (SmokeCloud)", ae.WorldExt.NoSmoke, function(v)
								ae.WorldExt.NoSmoke = v
							end)
						end
						if ac.TabTS and type(ac.TabTS.AddGroupbox) == "function" then
							local a2 = ac.TabTS:AddGroupbox("Tracer FX, Hitmarkers & Hitlogs", "zap")
							aW(
								a2,
								"TracerFade",
								"Tracer Fade Time",
								0.05,
								3,
								ae.BulletTracers.FadeTime or 0.4,
								2,
								"s",
								function(v)
									ae.BulletTracers.FadeTime = v
								end
							)
							aW(
								a2,
								"TracerTexLen",
								"Texture Length",
								0.5,
								8,
								ae.BulletTracers.TextureLength or 2,
								1,
								"",
								function(v)
									ae.BulletTracers.TextureLength = v
								end
							)
							aW(
								a2,
								"TracerTexSpd",
								"Texture Speed",
								0,
								10,
								ae.BulletTracers.TextureSpeed or 2.5,
								1,
								"",
								function(v)
									ae.BulletTracers.TextureSpeed = v
								end
							)
							aV(a2, "TracerExpand", "Expand Animation", ae.TracersExt.Expand, function(v)
								ae.TracersExt.Expand = v
							end)
							aV(a2, "TracerRainbow", "Rainbow Tracers", ae.TracersExt.Rainbow, function(v)
								ae.TracersExt.Rainbow = v
							end)
							aV(a2, "TracerSparks", "Impact Sparks", ae.TracersExt.ImpactSparks, function(v)
								ae.TracersExt.ImpactSparks = v
							end)
							aW(
								a2,
								"SoundVisRange",
								"Sound Range",
								40,
								500,
								ae.SoundVisualizer.Range or 220,
								0,
								"m",
								function(v)
									ae.SoundVisualizer.Range = v
								end
							)
							aY(a2, "SoundVisCol", "Sound Ring Color", ae.SoundVisualizer.Color, function(c)
								ae.SoundVisualizer.Color = c
							end)
							aV(a2, "HitmarkerEn", "Screen Hitmarker X", ae.HudExt.HitmarkerEnabled, function(v)
								ae.HudExt.HitmarkerEnabled = v
							end)
							aY(a2, "HitmarkerCol", "Hitmarker Color", ae.HudExt.HitmarkerColor, function(c)
								ae.HudExt.HitmarkerColor = c
							end)
							aY(a2, "HitmarkerHeadCol", "Headshot Color", ae.HudExt.HitmarkerHeadColor, function(c)
								ae.HudExt.HitmarkerHeadColor = c
							end)
							aV(
								a2,
								"DamageNumbersEn",
								"Floating Damage Numbers",
								ae.HudExt.DamageNumbersEnabled,
								function(v)
									ae.HudExt.DamageNumbersEnabled = v
								end
							)
							aV(a2, "HitlogsEn", "On-Screen Hitlogs", ae.HudExt.HitlogsEnabled, function(v)
								ae.HudExt.HitlogsEnabled = v
							end)
							aX(
								a2,
								"HitlogSide",
								"Hitlog Position",
								{ "TopLeft", "TopRight", "BottomLeft", "BottomRight", "Center", "Crosshair" },
								ae.HudExt.HitlogSide,
								function(v)
									ae.HudExt.HitlogSide = v
								end
							)
							aV(a2, "SideGradFx", "Side Gradient Hit FX", ae.HudExt.SideGradientFx, function(v)
								ae.HudExt.SideGradientFx = v
							end)
							aV(a2, "TargetHudEn", "Target Info HUD", ae.HudExt.TargetHudEnabled, function(v)
								ae.HudExt.TargetHudEnabled = v
							end)
							aV(a2, "WatermarkHudEn", "Watermark HUD", ae.HudExt.WatermarkHud, function(v)
								ae.HudExt.WatermarkHud = v
							end)
						end
						if ac.TabCam and type(ac.TabCam.AddGroupbox) == "function" then
							local a2 = ac.TabCam:AddGroupbox("Crosshair, Fog & FPS Boost", "sliders")
							aX(
								a2,
								"CrosshairStyleExt",
								"Crosshair Style Ext",
								{ "Lines", "Image", "Text", "Dot", "Circle" },
								ae.CustomCrosshair.Style,
								function(v)
									ae.CustomCrosshair.Style = v
								end
							)
							aV(a2, "CrosshairDynSpread", "Dynamic Spread", ae.CustomCrosshair.DynamicSpread, function(v)
								ae.CustomCrosshair.DynamicSpread = v
							end)
							aV(a2, "CrosshairAnimEn", "Animate Crosshair", ae.CrosshairExt.AnimEnabled, function(v)
								ae.CrosshairExt.AnimEnabled = v
							end)
							aX(
								a2,
								"CrosshairAnimKind",
								"Animation Style",
								{ "Shimmer", "Perimeter", "PingPong", "Rainbow", "Pulse" },
								ae.CrosshairExt.AnimKind,
								function(v)
									ae.CrosshairExt.AnimKind = v
								end
							)
							aZ(
								a2,
								"CrosshairImgUrl",
								"Crosshair Image URL",
								ae.CustomCrosshair.CustomImageUrl or "",
								"rbxassetid://...",
								function(v)
									ae.CustomCrosshair.CustomImageUrl = v
								end
							)
							aZ(
								a2,
								"CrosshairTxt",
								"Crosshair Text",
								ae.CustomCrosshair.TextContent or "+",
								"+",
								function(v)
									ae.CustomCrosshair.TextContent = v
								end
							)
							aW(
								a2,
								"CamThirdPDist",
								"Third Person Distance",
								3,
								25,
								ae.Camera.ThirdPersonDistance or 10,
								1,
								"m",
								function(v)
									ae.Camera.ThirdPersonDistance = v
								end
							)
							aW(
								a2,
								"CamBlurSize",
								"Motion Blur Size",
								1,
								50,
								ae.Camera.MotionBlurSize or 12,
								0,
								"",
								function(v)
									ae.Camera.MotionBlurSize = v
								end
							)
							aV(a2, "FovRainbow", "Rainbow FOV Rings", ae.CrosshairExt.FovRainbow, function(v)
								ae.CrosshairExt.FovRainbow = v
							end)
							aV(a2, "FovFilled", "Filled FOV Rings", ae.CrosshairExt.FovFilled, function(v)
								ae.CrosshairExt.FovFilled = v
							end)
							aV(a2, "FogOverride", "Override Fog", ae.WorldExt.FogEnabled, function(v)
								ae.WorldExt.FogEnabled = v
							end)
							aV(a2, "NoFogEn", "No Fog", ae.WorldExt.NoFog, function(v)
								ae.WorldExt.NoFog = v
							end)
							aW(a2, "FogStart", "Fog Start", 0, 500, ae.WorldExt.FogStart, 0, "", function(v)
								ae.WorldExt.FogStart = v
							end)
							aW(a2, "FogEnd", "Fog End", 50, 2500, ae.WorldExt.FogEnd, 0, "", function(v)
								ae.WorldExt.FogEnd = v
							end)
							aY(a2, "FogCol", "Fog Color", ae.WorldExt.FogColor, function(c)
								ae.WorldExt.FogColor = c
							end)
							aX(
								a2,
								"SkyboxExt",
								"Extended Skybox",
								{ "Default", "PurpleSpace", "BlueSpace", "PurpleClouds", "NightSky", "PinkSunset" },
								ae.SkyWeather.Skybox,
								function(v)
									ae.SkyWeather.Skybox = v
								end
							)
							aV(
								a2,
								"WeatherAmbSnd",
								"Weather Ambient Sound",
								ae.SkyWeather.AmbientSoundEnabled,
								function(v)
									ae.SkyWeather.AmbientSoundEnabled = v
								end
							)
							aW(
								a2,
								"ThunderVol",
								"Thunder Volume",
								0,
								1.5,
								ae.SkyWeather.ThunderVolume or 0.7,
								2,
								"",
								function(v)
									ae.SkyWeather.ThunderVolume = v
								end
							)
							aV(a2, "FpsBoostEn", "FPS Boost", ae.WorldExt.FpsBoost, function(v)
								ae.WorldExt.FpsBoost = v
								aT:ApplyFpsBoost(v)
							end)
							aV(a2, "FpsNoShadows", "Disable Shadows (FPS)", ae.WorldExt.FpsDisableShadows, function(v)
								ae.WorldExt.FpsDisableShadows = v
							end)
							aV(a2, "FpsLowMat", "Low Quality Materials (FPS)", ae.WorldExt.FpsLowMaterials, function(v)
								ae.WorldExt.FpsLowMaterials = v
							end)
						end
					end
					do
						if type(aj.CleanupAll) == "function" then
							_pc(function()
								aj:CleanupAll()
							end)
						end
						aj.StepEsp = function()
							return _F
						end
						aj.StepSoundVisualizer = function()
							return _F
						end
						aj.StepCameraAndCrosshair = function()
							return _F
						end
						aj.StepChamsAndViewModel = function()
							return _F
						end
						aj.StepVisualCleaners = function()
							return _F
						end
						aj.StepLightingAndWeather = function()
							return _F
						end
						aj.CleanupPlayerEsp = function(_, aU)
							aO:RemovePlayer(aU)
						end
						aj.SpawnBulletTracer = function(_, aU, aV, aW)
							aQ:SpawnTracer(aU, aV, aW)
						end
						aj.RecordSound = function(_, aU)
							aR:Record(aU)
						end
						aj.CleanupAll = function()
							aO:ClearAll()
							aP:CleanupAll()
							aQ:CleanupAll()
							aR:CleanupAll()
							aS:CleanupAll()
							aT:CleanupAll()
						end
						if type(ak.OnDamageObserved) == "function" then
							local aU = ak.OnDamageObserved
							ak.OnDamageObserved = function(self, aV, aW, aX)
								aU(self, aV, aW, aX)
								av("VisualsExt:OnHit", function()
									aS:OnHitObserved(aV, aW, aX)
								end)
							end
						end
						if type(ak.OnEliminationObserved) == "function" then
							local aU = ak.OnEliminationObserved
							ak.OnEliminationObserved = function(self, aV)
								aU(self, aV)
								av("VisualsExt:OnElim", function()
									aS:OnElimObserved(aV)
								end)
							end
						end
					end
					_tin(S.RenderHooks, {
						name = "Module05:EspAndArrows",
						fn = function(dt)
							aO:Step(dt)
						end,
					})
					_tin(S.RenderHooks, {
						name = "Module05:SoundVisualizer",
						fn = function()
							aR:Step()
						end,
					})
					_tin(S.RenderHooks, {
						name = "Module05:CrosshairAndFov",
						fn = function(dt)
							aS:StepCrosshair(dt)
							aS:StepFovRings()
							aS:StepHitmarkersAndPopups(dt)
						end,
					})
					_tin(S.RenderHooks, {
						name = "Module05:TracersAndCamera",
						fn = function(dt)
							aQ:StepRender(dt)
							aT:StepCamera()
						end,
					})
					do
						local aU = 0
						_tin(S.StepHooks, {
							name = "Module05:ChamsCleanersWorld",
							fn = function(dt)
								aU = aU + (_tn(dt) or 0)
								if aU < 0.15 then
									return
								end
								aU = 0
								aP:Step(0.15)
								aQ:StepVisualCleaners()
								aT:Step()
							end,
						})
					end
					_tin(S.UnloadHooks, function()
						for i = #aA, 1, -1 do
							local aU = aA[i]
							aA[i] = nil
							if aU and type(aU.Disconnect) == "function" then
								_pc(aU.Disconnect, aU)
							end
						end
						aO:ClearAll()
						aP:CleanupAll()
						aQ:CleanupAll()
						aR:CleanupAll()
						aS:CleanupAll()
						aT:CleanupAll()
						for i = #aB, 1, -1 do
							local d = aB[i]
							aB[i] = nil
							aH(d)
						end
						for i = #aC, 1, -1 do
							local aU = aC[i]
							aC[i] = nil
							if aU and aU.Parent then
								_pc(aU.Destroy, aU)
							end
						end
					end)
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					if type(aa) ~= "table" then
						return
					end
					local ab = aa.Library
					local ac = aa.Window
					local ad = aa.Tabs or {}
					local S = aa.S or aa.Runtime or {}
					local ae = aa.Runtime or S
					local af = aa.State or {}
					local ag = aa.Services or {}
					local ah = aa.Exec or {}
					local ai = aa.Assets or {}
					local aj = aa.Env or {}
					local ak = aa.Hooks or {}
					local al = aa.PlayerSys or {}
					local am = aa.MiscSys or {}
					local an = aa.LocalPlayer
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					ae.Connections = ae.Connections or {}
					ae.InjectedInstances = ae.InjectedInstances or {}
					ae.DetectedHackers = ae.DetectedHackers or {}
					ae.DetectedMods = ae.DetectedMods or {}
					ae.PlayerLastPos = ae.PlayerLastPos or {}
					local ap = ag.Players or aa.Players or game:GetService("Players")
					local aq = ag.ReplicatedStorage or aa.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local ar = ag.Workspace or game:GetService("Workspace")
					local as = ag.RunService or aa.RunService or game:GetService("RunService")
					local at = ag.UserInputService or aa.UserInputService or game:GetService("UserInputService")
					local au = ag.TweenService or aa.TweenService or game:GetService("TweenService")
					local av = ag.TeleportService or aa.TeleportService or game:GetService("TeleportService")
					local aw = ag.HttpService or aa.HttpService or game:GetService("HttpService")
					local ax = ag.CollectionService or game:GetService("CollectionService")
					local ay = ag.CoreGui or game:GetService("CoreGui")
					local az = ag.VirtualUser or game:GetService("VirtualUser")
					local aA = ag.SoundService or game:GetService("SoundService")
					if not an and ap then
						an = ap.LocalPlayer
					end
					local aB = aa.safeCall
						or function(aC, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a, b, c, d = _pc(fn, ...)
							if not ok then
								if not (ae.WarnedTags and ae.WarnedTags[aC]) then
									if ae.WarnedTags then
										ae.WarnedTags[aC] = _T
									end
									warn(("[KatalystHub:RIVALS][Module06:%s] %s"):format(_ts(aC), _ts(a)))
								end
								return _F, a
							end
							return _T, a, b, c, d
						end
					local aC = aa.trackConn
						or function(aD)
							if aD and ae.Connections then
								_tin(ae.Connections, aD)
							end
							return aD
						end
					local aD = aa.trackInstance
						or function(aE)
							if aE and ae.InjectedInstances then
								_tin(ae.InjectedInstances, aE)
							end
							return aE
						end
					local aE = aa.getFlag
						or function(aF, aG)
							if ab and ab.Flags and ab.Flags[aF] ~= nil then
								return ab.Flags[aF]
							end
							if ab and ab.Options and ab.Options[aF] and ab.Options[aF].Value ~= nil then
								return ab.Options[aF].Value
							end
							if ab and ab.Toggles and ab.Toggles[aF] ~= nil and ab.Toggles[aF].Value ~= nil then
								return ab.Toggles[aF].Value
							end
							return aG
						end
					local aF = aa.MiscExt or {}
					aa.MiscExt = aF
					aF.Version = "6.0.0"
					aF.Connections = aF.Connections or {}
					aF.CleanupCallbacks = aF.CleanupCallbacks or {}
					local function aG(aH)
						if aH then
							_tin(aF.Connections, aH)
							aC(aH)
						end
						return aH
					end
					local function aH(aI, aJ, aK, aL)
						if ab and type(ab.Notify) == "function" then
							aB("Module06:Notify", function()
								ab:Notify({
									Title = _ts(aI or "KatalystHub"),
									Description = _ts(aJ or ""),
									Type = aK or "Info",
									Time = aL or 4,
								})
							end)
						end
					end
					local function aI(aJ, aK, aL)
						if type(aJ[aK]) ~= "table" then
							aJ[aK] = {}
						end
						local aM = aJ[aK]
						for k, v in _pr(aL) do
							if aM[k] == nil then
								if type(v) == "table" then
									local aN = {}
									for ck, cv in _pr(v) do
										aN[ck] = cv
									end
									aM[k] = aN
								else
									aM[k] = v
								end
							end
						end
						return aM
					end
					af.Cosmetics = aI(
						af,
						"Cosmetics",
						{
							UnlockAll = _F,
							WrapPreset = "Default",
							InvertedWrap = _F,
							FinisherPreset = "Default",
							RankCharm = "None",
							EmoteName = "Default",
						}
					)
					af.Automation = aI(
						af,
						"Automation",
						{
							AutoQueue = _F,
							QueueMode = "1v1",
							AutoVote = _F,
							PreferredMap = "Arena",
							AutoBan = _F,
							BanWeapon = "Katana",
							AutoLoadout = _F,
							PrimaryWeapon = "Assault Rifle",
							SecondaryWeapon = "Revolver",
							MeleeWeapon = "Scythe",
							UtilityWeapon = "Molotov",
							AutoRespawn = _F,
							AutoPickupDrops = _F,
							SubspaceTripmines = _F,
							AntiAfk = _T,
							AntiKick = _F,
						}
					)
					af.Detectors = aI(af, "Detectors", { HackerDetector = _F, ModDetector = _T, ModAction = "Notify" })
					af.Spoofer = aI(
						af,
						"Spoofer",
						{
							PlayerSpoof = _F,
							SpoofLocalName = "ZeroPlayer",
							SpoofLocalDisplay = "KatalystHub",
							SpoofOthers = _F,
							DeviceSpoof = _F,
							DeviceType = "PC",
						}
					)
					af.ServerHop =
						aI(af, "ServerHop", { Mode = "Random", MinPlayers = 1, MaxPlayers = 12, AutoHopMinutes = 0 })
					local aJ = aI(
						af,
						"CosmeticsExt",
						{
							TargetWeapon = "Assault Rifle",
							SelectedSkin = "Default",
							WrapMaterial = "Default",
							WrapColor = _cr(160, 125, 255),
							WrapTransparency = 0,
							WrapReflectance = 0,
							InvertedWrap = _F,
							FinisherPreset = "Default",
							KillEffect = "None",
							RankSeason = "Current",
							RankCharm = "None",
							UnlockFavorites = _F,
							UnlockRarities = _T,
							EmoteOverrideEnabled = _F,
							EmoteName = "Floss Dance",
							SpoofLeaderboardSerials = _F,
							PresetName = "ZeroDefault",
							WeaponOverrides = {},
						}
					)
					local aK = aI(
						af,
						"AutomationExt",
						{
							AutoBanEnabled = _F,
							BanFirstWeapons = { "Katana", "Riot Shield" },
							BanSecondWeapons = { "RPG", "Exogun" },
							VoteMapPriority = { "Arena", "Station", "Construction", "Docks", "Crossroads" },
							AutoRematch = _F,
							LoadoutPerMap = _F,
							PerMapLoadouts = {},
							DropTypes = { Health = _T, Ammo = _T, Weapon = _T, Orb = _T },
							DropRange = 55,
							SubspaceTeamTrigger = _F,
							SubspaceRange = 40,
							AntiKickNotify = _T,
							QueueCooldown = 4.0,
							VoteCooldown = 2.0,
							LoadoutCooldown = 3.0,
						}
					)
					local aL = aI(
						af,
						"DetectorsExt",
						{
							DetectModerators = _T,
							DetectModFriends = _F,
							ModNotify = _T,
							ModKick = _F,
							ModToLobby = _F,
							ModColor = _cr(250, 170, 70),
							HackerNotify = _T,
							HackerSpeedThreshold = 140,
							HackerVerticalThreshold = 135,
							HackerTeleportDelta = 95,
							HackerColor = _cr(255, 90, 90),
						}
					)
					local aM = aI(
						af,
						"SpooferExt",
						{
							OtherPrefix = "Player_",
							SpoofThumbnails = _F,
							SpoofAvatarUserId = "",
							SpoofStatsEnabled = _F,
							SpoofWinStreak = 15,
							SpoofLevel = 120,
							SpoofElo = 2500,
							SpoofNametagStatus = "None",
							SpoofInfluencer = _F,
							SpoofRobloxEmployee = _F,
							SpoofGroupRank = 0,
							PingSpoofEnabled = _F,
							PingSpoofValue = 38,
						}
					)
					local aN = aI(
						af,
						"ServerHopExt",
						{
							TargetJobId = "",
							SnipeUsername = "",
							SortOrder = "Asc",
							ExcludeVisited = _T,
							QueueOnTeleport = _F,
							VisitedJobIds = {},
							CachedServers = {},
							LastFetchAt = 0,
							SnipeScanning = _F,
						}
					)
					aF.States = { Cosmetics = aJ, Automation = aK, Detectors = aL, Spoofer = aM, ServerHop = aN }
					local aO = {}
					aO.__index = aO
					local aP = {}
					aP.__index = aP
					local aQ = {}
					aQ.__index = aQ
					aQ.Status =
						{ Started = "Started", Resolved = "Resolved", Rejected = "Rejected", Cancelled = "Cancelled" }
					do
						function aO.new()
							return _sm({ _handlers = {}, _destroyed = _F }, aO)
						end
						function aO:Connect(fn)
							if self._destroyed or type(fn) ~= "function" then
								return {
									Connected = _F,
									Disconnect = function(aR)
										aR.Connected = _F
									end,
								}
							end
							local aR = { fn = fn, connected = _T }
							_tin(self._handlers, aR)
							local aS = { Connected = _T }
							function aS:Disconnect()
								if not aS.Connected then
									return
								end
								aS.Connected = _F
								aR.connected = _F
							end
							return aS
						end
						function aO:Once(fn)
							local aR
							aR = self:Connect(function(...)
								if aR then
									aR:Disconnect()
								end
								if type(fn) == "function" then
									fn(...)
								end
							end)
							return aR
						end
						function aO:Fire(...)
							if self._destroyed then
								return
							end
							local aR = table.clone(self._handlers)
							local aS = 0
							for _, aT in _ip(aR) do
								if aT.connected then
									aS += 1
									self._handlers[aS] = aT
									local ok, aU = _pc(aT.fn, ...)
									if not ok then
										warn("[KatalystHub:RIVALS][Signal] callback error: " .. _ts(aU))
									end
								end
							end
							for i = #self._handlers, aS + 1, -1 do
								self._handlers[i] = nil
							end
						end
						function aO:DisconnectAll()
							for _, aR in _ip(self._handlers) do
								aR.connected = _F
							end
							table.clear(self._handlers)
						end
						function aO:Destroy()
							self._destroyed = _T
							self:DisconnectAll()
						end
					end
					do
						local function aR(aS, aT)
							if aS == nil then
								return
							end
							if type(aT) == "string" and type(aS) == "table" and type(aS[aT]) == "function" then
								_pc(aS[aT], aS)
								return
							end
							local t = _tf(aS)
							if t == "RBXScriptConnection" then
								if aS.Connected then
									_pc(function()
										aS:Disconnect()
									end)
								end
							elseif t == "Instance" then
								_pc(function()
									aS:Destroy()
								end)
							elseif t == "thread" then
								_pc(coroutine.close, aS)
							elseif type(aS) == "function" then
								_pc(aS)
							elseif type(aS) == "table" then
								if type(aS.Disconnect) == "function" then
									_pc(aS.Disconnect, aS)
								elseif type(aS.Destroy) == "function" then
									_pc(aS.Destroy, aS)
								elseif type(aS.Clean) == "function" then
									_pc(aS.Clean, aS)
								elseif type(aS.cancel) == "function" then
									_pc(aS.cancel, aS)
								end
							end
						end
						function aP.new(aS)
							return _sm({ _label = aS or "trove", _objects = {}, _cleaning = _F }, aP)
						end
						function aP:Add(aS, aT)
							if aS ~= nil then
								_tin(self._objects, { obj = aS, method = aT })
							end
							return aS
						end
						function aP:Connect(aS, fn)
							if not aS or type(fn) ~= "function" then
								return nil
							end
							local ok, aT = _pc(function()
								return aS:Connect(fn)
							end)
							if ok and aT then
								self:Add(aT)
								return aT
							end
							return nil
						end
						function aP:AddPromise(aS)
							if aS and type(aS.cancel) == "function" then
								self:Add(aS, "cancel")
							end
							return aS
						end
						function aP:Extend(aS)
							local aT = aP.new(aS or (self._label .. ".child"))
							self:Add(aT, "Destroy")
							return aT
						end
						function aP:Clean()
							if self._cleaning then
								return
							end
							self._cleaning = _T
							for i = #self._objects, 1, -1 do
								local aS = self._objects[i]
								self._objects[i] = nil
								aR(aS.obj, aS.method)
							end
							self._cleaning = _F
						end
						function aP:Destroy()
							self:Clean()
						end
					end
					do
						function aQ.is(aR)
							return type(aR) == "table" and getmetatable(aR) == aQ
						end
						function aQ._new(aR)
							local self = _sm(
								{
									_status = aQ.Status.Started,
									_values = {},
									_valuesLength = 0,
									_queuedResolve = {},
									_queuedReject = {},
									_queuedFinally = {},
									_consumers = {},
									_cancellationHook = nil,
									_thread = nil,
								},
								aQ
							)
							local function aS(...)
								if self._status ~= aQ.Status.Started then
									return
								end
								local n = _sl("#", ...)
								self._values = { ... }
								self._valuesLength = n
								self._status = aQ.Status.Resolved
								local q = self._queuedResolve
								self._queuedResolve = {}
								self._queuedReject = {}
								for _, cb in _ip(q) do
									_tks(cb, table.unpack(self._values, 1, self._valuesLength))
								end
								local qf = self._queuedFinally
								self._queuedFinally = {}
								for _, cb in _ip(qf) do
									_tks(cb, self._status)
								end
							end
							local function aT(...)
								if self._status ~= aQ.Status.Started then
									return
								end
								local n = _sl("#", ...)
								self._values = { ... }
								self._valuesLength = n
								self._status = aQ.Status.Rejected
								local q = self._queuedReject
								self._queuedResolve = {}
								self._queuedReject = {}
								for _, cb in _ip(q) do
									_tks(cb, table.unpack(self._values, 1, self._valuesLength))
								end
								local qf = self._queuedFinally
								self._queuedFinally = {}
								for _, cb in _ip(qf) do
									_tks(cb, self._status)
								end
							end
							local function aU(aV)
								self._cancellationHook = aV
								return self._status == aQ.Status.Cancelled
							end
							if type(aR) == "function" then
								self._thread = _tks(function()
									local ok, aV = _pc(aR, aS, aT, aU)
									if not ok and self._status == aQ.Status.Started then
										aT(aV)
									end
								end)
							end
							return self
						end
						function aQ.new(aR)
							return aQ._new(aR)
						end
						function aQ.resolve(...)
							local aR = table.pack(...)
							local p = _sm(
								{
									_status = aQ.Status.Resolved,
									_values = aR,
									_valuesLength = aR.n,
									_queuedResolve = {},
									_queuedReject = {},
									_queuedFinally = {},
									_consumers = {},
									_cancellationHook = nil,
									_thread = nil,
								},
								aQ
							)
							return p
						end
						function aQ.reject(...)
							local aR = table.pack(...)
							local p = _sm(
								{
									_status = aQ.Status.Rejected,
									_values = aR,
									_valuesLength = aR.n,
									_queuedResolve = {},
									_queuedReject = {},
									_queuedFinally = {},
									_consumers = {},
									_cancellationHook = nil,
									_thread = nil,
								},
								aQ
							)
							return p
						end
						function aQ:getStatus()
							return self._status
						end
						function aQ:cancel()
							if self._status ~= aQ.Status.Started then
								return
							end
							self._status = aQ.Status.Cancelled
							if type(self._cancellationHook) == "function" then
								_pc(self._cancellationHook)
							end
							if self._thread then
								_pc(coroutine.close, self._thread)
							end
							for aR in _pr(self._consumers) do
								aR:cancel()
							end
							local qf = self._queuedFinally
							self._queuedFinally = {}
							self._queuedResolve = {}
							self._queuedReject = {}
							for _, cb in _ip(qf) do
								_tks(cb, self._status)
							end
						end
						function aQ:andThen(aR, aS)
							if self._status == aQ.Status.Cancelled then
								local p = aQ._new(nil)
								p:cancel()
								return p
							end
							return aQ._new(function(aT, aU)
								local function aV(...)
									if type(aR) ~= "function" then
										aT(...)
										return
									end
									local aW = table.pack(_pc(aR, ...))
									if not aW[1] then
										aU(aW[2])
										return
									end
									if aQ.is(aW[2]) then
										aW[2]:andThen(aT, aU)
									else
										aT(table.unpack(aW, 2, aW.n))
									end
								end
								local function aW(...)
									if type(aS) ~= "function" then
										aU(...)
										return
									end
									local aX = table.pack(_pc(aS, ...))
									if not aX[1] then
										aU(aX[2])
										return
									end
									if aQ.is(aX[2]) then
										aX[2]:andThen(aT, aU)
									else
										aT(table.unpack(aX, 2, aX.n))
									end
								end
								if self._status == aQ.Status.Resolved then
									aV(table.unpack(self._values, 1, self._valuesLength))
								elseif self._status == aQ.Status.Rejected then
									aW(table.unpack(self._values, 1, self._valuesLength))
								else
									_tin(self._queuedResolve, aV)
									_tin(self._queuedReject, aW)
								end
							end)
						end
						function aQ:catch(aR)
							return self:andThen(nil, aR)
						end
						function aQ:finally(cb)
							return aQ._new(function(aR, aS)
								local function aT()
									if type(cb) == "function" then
										_pc(cb, self._status)
									end
									if self._status == aQ.Status.Resolved then
										aR(table.unpack(self._values, 1, self._valuesLength))
									else
										aS(table.unpack(self._values, 1, self._valuesLength))
									end
								end
								if self._status ~= aQ.Status.Started then
									aT()
								else
									_tin(self._queuedFinally, aT)
								end
							end)
						end
						function aQ:timeout(aR, aS)
							if self._status ~= aQ.Status.Started then
								return self
							end
							return aQ._new(function(aT, aU)
								local aV = _F
								local aW = _tkd(aR or 10, function()
									if not aV then
										aV = _T
										self:cancel()
										aU(aS or "TimedOut")
									end
								end)
								self:andThen(function(...)
									if not aV then
										aV = _T
										_pc(task.cancel, aW)
										aT(...)
									end
								end, function(...)
									if not aV then
										aV = _T
										_pc(task.cancel, aW)
										aU(...)
									end
								end)
							end)
						end
					end
					local aR = {}
					do
						function aR.pathToKey(aS)
							if type(aS) == "string" then
								return aS
							end
							if type(aS) ~= "table" then
								return _ts(aS)
							end
							local aT = table.create(#aS)
							for i, aU in _ip(aS) do
								aT[i] = _ts(aU)
							end
							return _tcc(aT, ".")
						end
						function aR.appendPath(aS, aT)
							if type(aS) == "string" then
								return aS == "" and _ts(aT) or (aS .. "." .. _ts(aT))
							end
							local aU = type(aS) == "table" and table.clone(aS) or {}
							_tin(aU, aT)
							return aU
						end
						function aR.navigateTo(aS, aT, aU)
							if type(aS) ~= "table" or type(aT) ~= "table" then
								return nil
							end
							local aV = aS
							local aW = aU and (#aT - 1) or #aT
							for i = 1, aW do
								if type(aV) ~= "table" then
									return nil
								end
								aV = aV[aT[i]]
							end
							return aV
						end
						function aR.setAtPath(aS, aT, aU)
							if type(aS) ~= "table" or type(aT) ~= "table" or #aT == 0 then
								return _F
							end
							local aV = aS
							for i = 1, #aT - 1 do
								local aW = aT[i]
								if type(aV[aW]) ~= "table" then
									aV[aW] = {}
								end
								aV = aV[aW]
							end
							aV[aT[#aT]] = aU
							return _T
						end
						function aR.deepClone(aS)
							if type(aS) ~= "table" then
								return aS
							end
							local aT = {}
							for k, v in _pr(aS) do
								aT[aR.deepClone(k)] = aR.deepClone(v)
							end
							return aT
						end
						function aR.deepEqual(a, b)
							if type(a) ~= type(b) then
								return _F
							end
							if type(a) ~= "table" then
								return a == b
							end
							for k, v in _pr(a) do
								if not aR.deepEqual(v, b[k]) then
									return _F
								end
							end
							for k in _pr(b) do
								if a[k] == nil then
									return _F
								end
							end
							return _T
						end
						function aR.mergeTables(aS, aT)
							if type(aS) ~= "table" or type(aT) ~= "table" then
								return aS
							end
							for k, v in _pr(aT) do
								if type(v) == "table" and type(aS[k]) == "table" then
									aR.mergeTables(aS[k], v)
								else
									aS[k] = aR.deepClone(v)
								end
							end
							return aS
						end
						function aR.reorderList(aS, aT)
							local aU = {}
							if type(aT) == "table" then
								for _, aV in _ip(aT) do
									if type(aV) == "string" and _tfd(aS, aV) ~= nil and _tfd(aU, aV) == nil then
										_tin(aU, aV)
									end
								end
							end
							for _, aV in _ip(aS) do
								if _tfd(aU, aV) == nil then
									_tin(aU, aV)
								end
							end
							return aU
						end
						function aR.moveOrderedItem(aS, aT, aU)
							local aV = _tfd(aS, aT)
							if aV == nil then
								return _F
							end
							local aW = _mc(aV + aU, 1, #aS)
							if aW == aV then
								return _F
							end
							_trm(aS, aV)
							_tin(aS, aW, aT)
							return _T
						end
						function aR.encodeColor3(c)
							if _tf(c) == "Color3" then
								return { __type = "Color3", R = c.R, G = c.G, B = c.B }
							end
							return c
						end
						function aR.decodeColor3(aS)
							if _tf(aS) == "Color3" then
								return aS
							end
							if type(aS) == "table" and aS.R ~= nil and aS.G ~= nil and aS.B ~= nil then
								local r, g, b = _tn(aS.R) or 1, _tn(aS.G) or 1, _tn(aS.B) or 1
								if r > 1 or g > 1 or b > 1 then
									return _cr(r, g, b)
								end
								return _cn(r, g, b)
							end
							return _cn(1, 1, 1)
						end
						function aR.normalizeRangeMinMax(aS)
							if type(aS) ~= "table" then
								return
							end
							if aS.Min == nil and aS.min ~= nil then
								aS.Min = _tn(aS.min)
							end
							if aS.Max == nil and aS.max ~= nil then
								aS.Max = _tn(aS.max)
							end
							aS.min = nil
							aS.max = nil
						end
						function aR.normalizeColorEntry(aS)
							if type(aS) ~= "table" then
								return
							end
							local aT = aS.StartColor
							local aU = aS.EndColor
							local aV = aS.Gradient
							if type(aV) == "table" and aV.Enabled == _T and type(aV.Color) == "table" then
								aS.Color = aV.Color
								aS.ColorMode = "Gradient"
							elseif type(aT) == "table" and type(aU) == "table" then
								aS.Color = {
									__type = "ColorSequence",
									Keypoints = { { Time = 0, R = aT.R, G = aT.G, B = aT.B }, {
										Time = 1,
										R = aU.R,
										G = aU.G,
										B = aU.B,
									} },
								}
								local aW = aT.R == aU.R and aT.G == aU.G and aT.B == aU.B
								aS.ColorMode = aW and "Solid" or "Reactive"
							end
							aS.StartColor = nil
							aS.EndColor = nil
							aS.Gradient = nil
						end
						function aR.normalizeAutoBanConfig(aS)
							if type(aS) ~= "table" then
								return
							end
							local aT = aS.Weapons
							if type(aT) ~= "table" then
								return
							end
							if aS.FirstWeapons == nil then
								aS.FirstWeapons = aT
							end
							if aS.SecondWeapons == nil then
								aS.SecondWeapons = {}
							end
							aS.Weapons = nil
						end
						function aR.normalizeModDetectorConfig(aS)
							if type(aS) ~= "table" then
								return
							end
							if aS.Actions ~= nil then
								aS.Moderators = aS.Actions
								aS.ModFriends = aS.ModFriends or {}
								aS.Actions = nil
							end
						end
						function aR.normalizeCosmeticPreset(aS)
							local aT = { Skin = nil, Wrap = nil, Charm = nil, Finisher = nil }
							if type(aS) ~= "table" then
								return aT
							end
							aT.Skin = aS.Skin
							if type(aS.Wrap) == "table" and aS.Wrap.Name then
								aT.Wrap = aS.Wrap.Name
							elseif type(aS.Wrap) == "string" then
								aT.Wrap = aS.Wrap
							end
							aT.Charm = aS.Charm
							aT.Finisher = aS.Finisher
							return aT
						end
					end
					aF.Signal = aO
					aF.Trove = aP
					aF.MiniPromise = aQ
					aF.Util = aR
					local aS = {}
					aS.__index = aS
					local aT = {}
					aT.__index = aT
					local aU = {}
					aU.__index = aU
					local aV = { Hacker = _T, Moderator = _T, ModFriend = _T }
					do
						function aS.new()
							local t = aP.new("registry")
							local self = _sm(
								{ _trove = t, _playerSet = {}, PlayerAdded = t:Add(aO.new()), PlayerRemoved = t:Add(
									aO.new()
								) },
								aS
							)
							self:_Initialize()
							return self
						end
						function aS:_Initialize()
							if not ap then
								return
							end
							for _, aW in _ip(ap:GetPlayers()) do
								self._playerSet[aW] = _T
							end
							self._trove:Connect(ap.PlayerAdded, function(aW)
								if not self._playerSet[aW] then
									self._playerSet[aW] = _T
									self.PlayerAdded:Fire(aW)
								end
							end)
							self._trove:Connect(ap.PlayerRemoving, function(aW)
								if self._playerSet[aW] then
									self._playerSet[aW] = nil
									self.PlayerRemoved:Fire(aW)
								end
							end)
						end
						function aS:GetPlayers()
							local aW = {}
							for aX in _pr(self._playerSet) do
								_tin(aW, aX)
							end
							return aW
						end
						function aS:ObservePlayers(aW, aX)
							local aY = aP.new("registry.ObservePlayers")
							for aZ in _pr(self._playerSet) do
								if type(aW) == "function" then
									aB("Registry:ObserveInit", aW, aZ)
								end
							end
							if type(aW) == "function" then
								aY:Connect(self.PlayerAdded, aW)
							end
							if type(aX) == "function" then
								aY:Connect(self.PlayerRemoved, aX)
							end
							return aY
						end
						function aS:Destroy()
							self._trove:Destroy()
							table.clear(self._playerSet)
						end
					end
					do
						function aT.new(aW)
							local t = aP.new("identities")
							local self = _sm(
								{
									_trove = t,
									_registry = aW,
									_identityByPlayer = {},
									IdentityRegistered = t:Add(aO.new()),
									IdentityChanged = t:Add(aO.new()),
									IdentityRemoved = t:Add(aO.new()),
								},
								aT
							)
							self:_Initialize(aW)
							return self
						end
						function aT:_Initialize(aW)
							local aX = aW:ObservePlayers(function(aY)
								if not self._identityByPlayer[aY] then
									self._identityByPlayer[aY] = {
										Name = aY.Name,
										DisplayName = aY.DisplayName,
										UserId = aY.UserId,
										PresentedName = nil,
										PresentedDisplayName = nil,
									}
									self.IdentityRegistered:Fire(aY, self._identityByPlayer[aY])
								end
							end, function(aY)
								local aZ = self._identityByPlayer[aY]
								if aZ then
									self._identityByPlayer[aY] = nil
									self.IdentityRemoved:Fire(aY, aZ)
								end
							end)
							self._trove:Add(aX)
						end
						function aT:SetPresented(aW, aX)
							local id = self._identityByPlayer[aW]
							if not id then
								return
							end
							if id.PresentedName ~= aX then
								id.PresentedName = aX
								self.IdentityChanged:Fire(aW, id)
							end
						end
						function aT:ClearPresented(aW)
							self:SetPresented(aW, nil)
						end
						function aT:SetPresentedDisplay(aW, aX)
							local id = self._identityByPlayer[aW]
							if not id then
								return
							end
							if id.PresentedDisplayName ~= aX then
								id.PresentedDisplayName = aX
								self.IdentityChanged:Fire(aW, id)
							end
						end
						function aT:ClearPresentedDisplay(aW)
							self:SetPresentedDisplay(aW, nil)
						end
						function aT:GetPresented(aW)
							local id = self._identityByPlayer[aW]
							if id ~= nil then
								return id.PresentedName or id.Name or (aW and aW.Name) or ""
							end
							return aW and aW.Name or ""
						end
						function aT:GetPresentedDisplay(aW)
							local id = self._identityByPlayer[aW]
							if id ~= nil then
								return id.PresentedDisplayName or id.DisplayName or (aW and aW.DisplayName) or ""
							end
							return aW and aW.DisplayName or ""
						end
						function aT:Destroy()
							self._trove:Destroy()
							table.clear(self._identityByPlayer)
						end
					end
					do
						function aU.new(aW)
							local t = aP.new("tags")
							local aX = {}
							for aY in _pr(aV) do
								aX[aY] = {}
							end
							local self = _sm(
								{
									_trove = t,
									_tagSetByPlayer = {},
									_playersByTag = aX,
									TagAdded = t:Add(aO.new()),
									TagRemoved = t:Add(aO.new()),
								},
								aU
							)
							self:_Initialize(aW)
							return self
						end
						function aU:_Initialize(aW)
							self._trove:Connect(aW.PlayerRemoved, function(aX)
								local aY = self._tagSetByPlayer[aX]
								if aY ~= nil then
									for aZ in _pr(aY) do
										self:_RemoveFromTagBucket(aX, aZ)
										self.TagRemoved:Fire(aX, aZ)
									end
									self._tagSetByPlayer[aX] = nil
								end
							end)
						end
						function aU:_RemoveFromTagBucket(aW, aX)
							local aY = self._playersByTag[aX]
							if type(aY) ~= "table" then
								return
							end
							for aZ, p in _ip(aY) do
								if p == aW then
									local a2 = #aY
									aY[aZ] = aY[a2]
									aY[a2] = nil
									return
								end
							end
						end
						function aU:Add(aW, aX)
							if not aW or not aV[aX] then
								return _F
							end
							local aY = self._tagSetByPlayer[aW]
							if aY == nil then
								aY = {}
								self._tagSetByPlayer[aW] = aY
							end
							if aY[aX] then
								return _F
							end
							_tin(self._playersByTag[aX], aW)
							aY[aX] = _T
							self.TagAdded:Fire(aW, aX)
							return _T
						end
						function aU:Remove(aW, aX)
							local aY = self._tagSetByPlayer[aW]
							if aY == nil or not aY[aX] then
								return _F
							end
							self:_RemoveFromTagBucket(aW, aX)
							aY[aX] = nil
							self.TagRemoved:Fire(aW, aX)
							return _T
						end
						function aU:Has(aW, aX)
							local aY = self._tagSetByPlayer[aW]
							return aY ~= nil and aY[aX] ~= nil
						end
						function aU:GetPlayersWith(aW)
							return self._playersByTag[aW] or {}
						end
						function aU:GetTags(aW)
							local aX = self._tagSetByPlayer[aW]
							if aX == nil then
								return {}
							end
							local aY = {}
							for aZ in _pr(aX) do
								_tin(aY, aZ)
							end
							return aY
						end
						function aU:Destroy()
							self._trove:Destroy()
							table.clear(self._tagSetByPlayer)
							for _, aW in _pr(self._playersByTag) do
								table.clear(aW)
							end
						end
					end
					local aW = aS.new()
					local aX = aT.new(aW)
					local aY = aU.new(aW)
					aF.PlayerRegistry = aW
					aF.PlayerIdentities = aX
					aF.PlayerTags = aY
					local aZ = {
						CosmeticTypes = {
							All = { "Skin", "Wrap", "Charm", "Finisher", "Emote" },
							Item = { "Skin", "Wrap", "Charm", "Finisher" },
							Sentinels = { NoneCosmetic = "NONE_COSMETIC", RandomCosmetic = "RANDOM_COSMETIC" },
							SlotKeys = { Skin = "Skin", Wrap = "Wrap", Charm = "Charm", Finisher = "Finisher", Emote = "Emote" },
						},
						WeaponCatalog = {
							Primary = {
								"Assault Rifle",
								"Burst Rifle",
								"Sniper",
								"Shotgun",
								"Minigun",
								"Crossbow",
								"Bow",
								"RPG",
								"Paintball Gun",
								"Flamethrower",
								"Grenade Launcher",
								"Energy Rifle",
								"Gunblade",
							},
							Secondary = {
								"Revolver",
								"Handgun",
								"Uzi",
								"Shorty",
								"Daggers",
								"Exogun",
								"Slingshot",
								"Flare Gun",
								"Spray",
								"Energy Pistols",
							},
							Melee = {
								"Fists",
								"Knife",
								"Scythe",
								"Katana",
								"Chainsaw",
								"Trowel",
								"Riot Shield",
								"Battle Axe",
							},
							Utility = {
								"Grenade",
								"Flashbang",
								"Smoke Grenade",
								"Molotov",
								"Subspace Tripmine",
								"Satchel",
								"Freeze Ray",
								"Medkit",
								"War Horn",
								"Jump Pad",
							},
						},
						WrapPresets = {
							Default = { Material = nil, Color = nil, Transparency = 0, Reflectance = 0, Texture = nil },
							Neon = {
								Material = Enum.Material.Neon,
								Color = _cr(165, 130, 255),
								Transparency = 0,
								Reflectance = 0.15,
							},
							ForceField = {
								Material = Enum.Material.ForceField,
								Color = _cr(120, 200, 255),
								Transparency = 0.15,
								Reflectance = 0.3,
							},
							Glass = {
								Material = Enum.Material.Glass,
								Color = _cr(220, 240, 255),
								Transparency = 0.25,
								Reflectance = 0.65,
							},
							Gold = { Material = Enum.Material.Metal, Color = _cr(255, 210, 75), Transparency = 0, Reflectance = 0.7 },
							Crimson = {
								Material = Enum.Material.SmoothPlastic,
								Color = _cr(235, 55, 85),
								Transparency = 0,
								Reflectance = 0.2,
							},
							Obsidian = {
								Material = Enum.Material.Granite,
								Color = _cr(32, 30, 44),
								Transparency = 0,
								Reflectance = 0.1,
							},
							Emerald = {
								Material = Enum.Material.Neon,
								Color = _cr(65, 240, 145),
								Transparency = 0.05,
								Reflectance = 0.2,
							},
							Ice = {
								Material = Enum.Material.Ice,
								Color = _cr(150, 230, 255),
								Transparency = 0.1,
								Reflectance = 0.45,
							},
						},
						FinisherPresets = {
							"Default",
							"Lightning Strike",
							"Void Collapse",
							"Pixel Dissolve",
							"Golden Shatter",
							"Fireworks",
							"Frostburst",
							"Shadow Rift",
							"Crystal Tomb",
						},
						RankNames = {
							"None",
							"Bronze 1",
							"Bronze 2",
							"Bronze 3",
							"Silver 1",
							"Silver 2",
							"Silver 3",
							"Gold 1",
							"Gold 2",
							"Gold 3",
							"Platinum 1",
							"Platinum 2",
							"Platinum 3",
							"Diamond 1",
							"Diamond 2",
							"Diamond 3",
							"Onyx",
							"Nemesis",
							"Archangel",
							"Radiant",
						},
						RankColors = {
							None = _cr(200, 200, 200),
							Bronze = _cr(184, 115, 51),
							Silver = _cr(198, 208, 220),
							Gold = _cr(255, 208, 64),
							Platinum = _cr(70, 220, 210),
							Diamond = _cr(95, 170, 255),
							Onyx = _cr(90, 80, 130),
							Nemesis = _cr(235, 65, 95),
							Archangel = _cr(255, 240, 175),
							Radiant = _cr(175, 130, 255),
						},
						EmoteCatalog = {
							"Default",
							"Floss Dance",
							"Gangnam Style",
							"Sit",
							"Wave",
							"Salute",
							"Victory Spin",
							"Point",
							"Clap",
						},
						_origPartProps = {},
						_origSurfaceProps = {},
						_origDecalProps = {},
						_origCosmeticLibHooks = {},
						_origSerials = nil,
						_origAttrSnapshot = {},
						_finisherCache = {},
						_wrapTextures = {},
						_discoveredSkinsByWeapon = {},
						_discoveredWraps = {},
						_discoveredCharms = {},
						_discoveredFinishers = {},
						_emoteHooked = _F,
						_origUseEmoteFn = nil,
						_trove = aP.new("cosmetics"),
					}
					do
						function aZ:GetAllWeaponNames()
							local a2 = {}
							for _, a3 in _ip({ "Primary", "Secondary", "Melee", "Utility" }) do
								for _, w in _ip(self.WeaponCatalog[a3] or {}) do
									_tin(a2, w)
								end
							end
							return a2
						end
						function aZ:IsItemCosmeticType(a2)
							return _tfd(self.CosmeticTypes.Item, a2) ~= nil
						end
						function aZ:ScanGameLibraries()
							if an then
								local ps = an:FindFirstChild("PlayerScripts")
								local a2 = ps and ps:FindFirstChild("Assets")
								local a3 = a2 and a2:FindFirstChild("WrapTextures")
								if a3 then
									for _, a4 in _ip(a3:GetDescendants()) do
										if a4:IsA("Texture") or a4:IsA("Decal") then
											self._wrapTextures[a4.Name] = a4.Texture
											if _tfd(self._discoveredWraps, a4.Name) == nil then
												_tin(self._discoveredWraps, a4.Name)
											end
										elseif a4:IsA("StringValue") and a4.Value ~= "" then
											self._wrapTextures[a4.Name] = a4.Value
											if _tfd(self._discoveredWraps, a4.Name) == nil then
												_tin(self._discoveredWraps, a4.Name)
											end
										end
									end
								end
							end
							local a2 = aj and aj.GetModule and aj:GetModule("CosmeticLibrary")
							if type(a2) == "table" then
								local a3 = nil
								if type(a2.GetAll) == "function" then
									local ok, a4 = aB("Cosmetics:GetAll", a2.GetAll)
									if ok and type(a4) == "table" then
										a3 = a4
									end
								elseif type(a2.Cosmetics) == "table" then
									a3 = a2.Cosmetics
								end
								if type(a3) == "table" then
									for a4, a5 in _pr(a3) do
										if type(a5) == "table" then
											local a6 = a5.Type or a5.CosmeticType or a5.Category
											local a7 = a5.Name or _ts(a4)
											if a6 == "Skin" then
												local a8 = a5.Item or a5.Weapon or "Global"
												self._discoveredSkinsByWeapon[a8] = self._discoveredSkinsByWeapon[a8]
													or {}
												if _tfd(self._discoveredSkinsByWeapon[a8], a7) == nil then
													_tin(self._discoveredSkinsByWeapon[a8], a7)
												end
											elseif a6 == "Wrap" and _tfd(self._discoveredWraps, a7) == nil then
												_tin(self._discoveredWraps, a7)
											elseif a6 == "Charm" and _tfd(self._discoveredCharms, a7) == nil then
												_tin(self._discoveredCharms, a7)
											elseif a6 == "Finisher" and _tfd(self._discoveredFinishers, a7) == nil then
												_tin(self._discoveredFinishers, a7)
											end
										end
									end
								end
							end
							local a3 = aj and aj.GetModule and aj:GetModule("SeasonLibrary")
							if type(a3) == "table" then
								if type(a3.SeasonCharms) == "table" then
									for a4 in _pr(a3.SeasonCharms) do
										if _tfd(self._discoveredCharms, _ts(a4)) == nil then
											_tin(self._discoveredCharms, _ts(a4))
										end
									end
								end
							end
						end
						function aZ:ResolveRankColor(a2)
							if type(a2) ~= "string" then
								return self.RankColors.None
							end
							local a3 = a2:match("^(%a+)") or a2
							return self.RankColors[a3] or self.RankColors.None
						end
						function aZ:BuildRankCharmMetadata(a2, a3)
							local a4 = a2 or af.Cosmetics.RankCharm or "None"
							local a5 = a3 or aJ.RankSeason or "Current"
							if a4 == "None" or a4 == "" then
								return nil
							end
							return {
								Name = a4 .. " Charm",
								Rank = a4,
								Season = a5,
								CosmeticType = "Charm",
								IsSeasonRankCharm = _T,
								Color = self:ResolveRankColor(a4),
								Serial = aJ.SpoofLeaderboardSerials and math.random(1, 50) or nil,
							}
						end
						function aZ:GetWeaponOverride(a2)
							if type(a2) ~= "string" or a2 == "" then
								return aR.normalizeCosmeticPreset(nil)
							end
							local a3 = aJ.WeaponOverrides[a2]
							if type(a3) ~= "table" then
								return aR.normalizeCosmeticPreset(nil)
							end
							return aR.normalizeCosmeticPreset(a3)
						end
						function aZ:SetWeaponOverride(a2, a3, a4)
							if type(a2) ~= "string" or a2 == "" then
								return
							end
							local a5 = aJ.WeaponOverrides[a2]
							if type(a5) ~= "table" then
								a5 = aR.normalizeCosmeticPreset(nil)
								aJ.WeaponOverrides[a2] = a5
							end
							if a3 == "Wrap" and type(a4) == "table" then
								a5.Wrap = a4.Name
							else
								a5[a3] = a4
							end
							self:ApplyAll()
						end
						function aZ:ClearWeaponOverride(a2)
							if type(a2) == "string" then
								aJ.WeaponOverrides[a2] = nil
							end
							self:RestoreViewModels()
							self:ApplyAll()
						end
						function aZ:ExportCosmeticState()
							return {
								UnlockAll = af.Cosmetics.UnlockAll == _T,
								WrapPreset = af.Cosmetics.WrapPreset or "Default",
								InvertedWrap = af.Cosmetics.InvertedWrap == _T,
								FinisherPreset = af.Cosmetics.FinisherPreset or "Default",
								RankCharm = af.Cosmetics.RankCharm or "None",
								EmoteName = af.Cosmetics.EmoteName or "Default",
								WrapMaterial = aJ.WrapMaterial or "Default",
								WrapColor = aR.encodeColor3(aJ.WrapColor),
								WrapTransparency = aJ.WrapTransparency or 0,
								WrapReflectance = aJ.WrapReflectance or 0,
								RankSeason = aJ.RankSeason or "Current",
								WeaponOverrides = aR.deepClone(aJ.WeaponOverrides),
							}
						end
						function aZ:ImportCosmeticState(a2)
							if type(a2) ~= "table" then
								return _F
							end
							if a2.UnlockAll ~= nil then
								af.Cosmetics.UnlockAll = a2.UnlockAll == _T
							end
							if type(a2.WrapPreset) == "string" then
								af.Cosmetics.WrapPreset = a2.WrapPreset
							end
							if a2.InvertedWrap ~= nil then
								af.Cosmetics.InvertedWrap = a2.InvertedWrap == _T
								aJ.InvertedWrap = af.Cosmetics.InvertedWrap
							end
							if type(a2.FinisherPreset) == "string" then
								af.Cosmetics.FinisherPreset = a2.FinisherPreset
								aJ.FinisherPreset = a2.FinisherPreset
							end
							if type(a2.RankCharm) == "string" then
								af.Cosmetics.RankCharm = a2.RankCharm
								aJ.RankCharm = a2.RankCharm
							end
							if type(a2.EmoteName) == "string" then
								af.Cosmetics.EmoteName = a2.EmoteName
							end
							if type(a2.WrapMaterial) == "string" then
								aJ.WrapMaterial = a2.WrapMaterial
							end
							if a2.WrapColor ~= nil then
								aJ.WrapColor = aR.decodeColor3(a2.WrapColor)
							end
							if a2.WrapTransparency ~= nil then
								aJ.WrapTransparency = _tn(a2.WrapTransparency) or 0
							end
							if a2.WrapReflectance ~= nil then
								aJ.WrapReflectance = _tn(a2.WrapReflectance) or 0
							end
							if type(a2.RankSeason) == "string" then
								aJ.RankSeason = a2.RankSeason
							end
							if type(a2.WeaponOverrides) == "table" then
								aJ.WeaponOverrides = {}
								for a3, a4 in _pr(a2.WeaponOverrides) do
									aJ.WeaponOverrides[a3] = aR.normalizeCosmeticPreset(a4)
								end
							end
							self:ApplyAll()
							return _T
						end
						function aZ:SavePreset(a2)
							local a3 = _ts(a2 or aJ.PresetName or "ZeroDefault"):gsub("[^%w_%-]", "_")
							if a3 == "" then
								a3 = "ZeroDefault"
							end
							local a4 = self:ExportCosmeticState()
							if not (ah and ah.WriteFile and ah.MakeFolder and aw) then
								aH("Cosmetics", "Executor file API unavailable; kept preset in memory.", "Warning", 3)
								return _F
							end
							local ok = aB("Cosmetics:SavePreset", function()
								if ah.IsFolder then
									if not ah.IsFolder("KatalystHub") then
										ah.MakeFolder("KatalystHub")
									end
									if not ah.IsFolder("KatalystHub/Rivals") then
										ah.MakeFolder("KatalystHub/Rivals")
									end
									if not ah.IsFolder("KatalystHub/Rivals/cosmetics") then
										ah.MakeFolder("KatalystHub/Rivals/cosmetics")
									end
									if not ah.IsFolder("KatalystHub/Rivals/cosmetics/states") then
										ah.MakeFolder("KatalystHub/Rivals/cosmetics/states")
									end
								else
									ah.MakeFolder("KatalystHub/Rivals/cosmetics/states")
								end
								local a5 = ("KatalystHub/Rivals/cosmetics/states/%s.json"):format(a3)
								ah.WriteFile(a5, aw:JSONEncode(a4))
							end)
							if ok then
								aH("Cosmetics", ("Saved cosmetic preset '%s'"):format(a3), "Success", 3)
							end
							return ok
						end
						function aZ:LoadPreset(a2)
							local a3 = _ts(a2 or aJ.PresetName or "ZeroDefault"):gsub("[^%w_%-]", "_")
							if not (ah and ah.ReadFile and ah.IsFile and aw) then
								aH("Cosmetics", "Executor file API unavailable.", "Warning", 3)
								return _F
							end
							local a4 = ("KatalystHub/Rivals/cosmetics/states/%s.json"):format(a3)
							if not ah.IsFile(a4) then
								aH("Cosmetics", ("Preset '%s' not found"):format(a3), "Warning", 3)
								return _F
							end
							local ok, a5 = aB("Cosmetics:LoadPreset", function()
								return aw:JSONDecode(ah.ReadFile(a4))
							end)
							if ok and type(a5) == "table" then
								self:ImportCosmeticState(a5)
								aH("Cosmetics", ("Loaded cosmetic preset '%s'"):format(a3), "Success", 3)
								return _T
							end
							return _F
						end
						function aZ:RecordOriginalPart(a2)
							if not a2 or not a2:IsA("BasePart") then
								return
							end
							if self._origPartProps[a2] == nil then
								local a3 = nil
								if a2:IsA("MeshPart") then
									a3 = a2.TextureID
								end
								self._origPartProps[a2] = {
									Material = a2.Material,
									Color = a2.Color,
									Transparency = a2.Transparency,
									Reflectance = a2.Reflectance,
									TextureID = a3,
								}
							end
							for _, a3 in _ip(a2:GetChildren()) do
								if a3:IsA("SurfaceAppearance") and self._origSurfaceProps[a3] == nil then
									self._origSurfaceProps[a3] = { ColorMap = a3.ColorMap, Parent = a3.Parent }
								elseif (a3:IsA("Texture") or a3:IsA("Decal")) and self._origDecalProps[a3] == nil then
									self._origDecalProps[a3] =
										{ Color3 = a3.Color3, Transparency = a3.Transparency, Texture = a3.Texture }
								elseif a3:IsA("SpecialMesh") and self._origDecalProps[a3] == nil then
									self._origDecalProps[a3] =
										{ TextureId = a3.TextureId, VertexColor = a3.VertexColor }
								end
							end
						end
						local function a2(a3)
							return _cn(1 - a3.R, 1 - a3.G, 1 - a3.B)
						end
						function aZ:ResetWrapOnModel(a3)
							if not a3 then
								return
							end
							for _, a4 in _ip(a3:GetDescendants()) do
								if a4:IsA("BasePart") then
									local a5 = self._origPartProps[a4]
									if a5 then
										a4.Material = a5.Material
										a4.Color = a5.Color
										a4.Transparency = a5.Transparency
										a4.Reflectance = a5.Reflectance
										if a4:IsA("MeshPart") and a5.TextureID ~= nil then
											_pc(function()
												a4.TextureID = a5.TextureID
											end)
										end
										self._origPartProps[a4] = nil
									end
								elseif a4:IsA("SurfaceAppearance") then
									local a5 = self._origSurfaceProps[a4]
									if a5 then
										_pc(function()
											a4.ColorMap = a5.ColorMap
										end)
										self._origSurfaceProps[a4] = nil
									end
								elseif a4:IsA("Texture") or a4:IsA("Decal") then
									local a5 = self._origDecalProps[a4]
									if a5 then
										a4.Color3 = a5.Color3
										a4.Transparency = a5.Transparency
										a4.Texture = a5.Texture
										self._origDecalProps[a4] = nil
									end
								elseif a4:IsA("SpecialMesh") then
									local a5 = self._origDecalProps[a4]
									if a5 then
										a4.TextureId = a5.TextureId
										a4.VertexColor = a5.VertexColor
										self._origDecalProps[a4] = nil
									end
								end
							end
						end
						function aZ:RestoreViewModels()
							for a3, a4 in _pr(self._origPartProps) do
								if a3 and a3.Parent then
									a3.Material = a4.Material
									a3.Color = a4.Color
									a3.Transparency = a4.Transparency
									a3.Reflectance = a4.Reflectance
									if a3:IsA("MeshPart") and a4.TextureID ~= nil then
										_pc(function()
											a3.TextureID = a4.TextureID
										end)
									end
								end
							end
							table.clear(self._origPartProps)
							for sa, a3 in _pr(self._origSurfaceProps) do
								if sa and sa.Parent then
									_pc(function()
										sa.ColorMap = a3.ColorMap
									end)
								end
							end
							table.clear(self._origSurfaceProps)
							for a3, a4 in _pr(self._origDecalProps) do
								if a3 and a3.Parent then
									if a3:IsA("SpecialMesh") then
										a3.TextureId = a4.TextureId
										a3.VertexColor = a4.VertexColor
									else
										a3.Color3 = a4.Color3
										a3.Transparency = a4.Transparency
										a3.Texture = a4.Texture
									end
								end
							end
							table.clear(self._origDecalProps)
						end
						local function a3(a4)
							local n = a4.Name:lower()
							if
								n:find("arm")
								or n:find("hand")
								or n:find("sleeve")
								or n:find("glove")
								or n:find("torso")
								or n:find("shoulder")
							then
								return _T
							end
							local p = a4.Parent
							if p and p:IsA("Model") then
								local pn = p.Name:lower()
								if pn:find("arm") or pn:find("rig") or pn:find("hands") then
									return _T
								end
							end
							return _F
						end
						function aZ:ResolveEffectiveWrapSpec(a4)
							local a5 = af.Cosmetics.WrapPreset or "Default"
							local a6 = a4 and self:GetWeaponOverride(a4) or nil
							if a6 and a6.Wrap and a6.Wrap ~= "" and a6.Wrap ~= "Default" then
								a5 = a6.Wrap
							end
							local a7 = aJ.WrapMaterial
							if a7 and a7 ~= "Default" and self.WrapPresets[a7] then
								a5 = a7
							end
							local a8 = self.WrapPresets[a5]
							local a9 = af.Cosmetics.InvertedWrap == _T or aJ.InvertedWrap == _T
							if (not a8 or a5 == "Default") and not a9 then
								return nil
							end
							local a_ = {
								Material = a8 and a8.Material or nil,
								Color = a8 and a8.Color or nil,
								Transparency = a8 and a8.Transparency or nil,
								Reflectance = a8 and a8.Reflectance or nil,
								Texture = self._wrapTextures[a5],
								Inverted = a9,
							}
							if aJ.WrapMaterial ~= "Default" and _tf(aJ.WrapColor) == "Color3" then
								a_.Color = aJ.WrapColor
							end
							if (aJ.WrapTransparency or 0) > 0 then
								a_.Transparency = aJ.WrapTransparency
							end
							if (aJ.WrapReflectance or 0) > 0 then
								a_.Reflectance = aJ.WrapReflectance
							end
							if a_.Inverted and a_.Color then
								a_.Color = a2(a_.Color)
							end
							return a_
						end
						function aZ:ApplyWrapToModel(a4, a5)
							if not a4 then
								return
							end
							local a6 = self:ResolveEffectiveWrapSpec(a5)
							if not a6 then
								return
							end
							for _, a7 in _ip(a4:GetDescendants()) do
								if a7:IsA("BasePart") and not a3(a7) then
									self:RecordOriginalPart(a7)
									local a8 = self._origPartProps[a7]
									if a6.Material then
										a7.Material = a6.Material
									end
									if a6.Color then
										a7.Color = a6.Color
									elseif a6.Inverted and a8 then
										a7.Color = a2(a8.Color)
									end
									if a6.Transparency ~= nil and a6.Transparency > 0 then
										a7.Transparency = _mc(a6.Transparency, 0, 0.95)
									end
									if a6.Reflectance ~= nil then
										a7.Reflectance = _mc(a6.Reflectance, 0, 1)
									end
									if a6.Texture and a7:IsA("MeshPart") then
										_pc(function()
											a7.TextureID = a6.Texture
										end)
									end
									for _, a9 in _ip(a7:GetChildren()) do
										if (a9:IsA("Texture") or a9:IsA("Decal")) and a6.Color then
											a9.Color3 = a6.Color
											if a6.Texture then
												a9.Texture = a6.Texture
											end
										elseif a9:IsA("SpecialMesh") and a6.Color then
											a9.VertexColor = _vn(a6.Color.R, a6.Color.G, a6.Color.B)
										end
									end
								end
							end
						end
						function aZ:GetEquippedWeaponName()
							if not an then
								return aJ.TargetWeapon
							end
							local a4 = an:GetAttribute("EquippedWeapon") or an:GetAttribute("EquippedItem")
							if type(a4) == "string" and a4 ~= "" then
								return a4
							end
							local a5 = ar and ar:FindFirstChild("ViewModels")
							if a5 then
								for _, a6 in _ip(a5:GetChildren()) do
									if a6:IsA("Model") and a6.Name ~= "Camera" then
										return a6.Name
									end
								end
							end
							return aJ.TargetWeapon
						end
						function aZ:ApplyUnlockAllClient()
							local a4 = af.Cosmetics.UnlockAll == _T
							if not an then
								return
							end
							if a4 then
								if self._origAttrSnapshot.UnlockAll == nil then
									self._origAttrSnapshot.UnlockAll = {
										FavoritedCosmetics = an:GetAttribute("FavoritedCosmetics"),
										AllCosmeticsUnlocked = an:GetAttribute("AllCosmeticsUnlocked"),
									}
								end
								aB("Cosmetics:UnlockAttrs", function()
									an:SetAttribute("AllCosmeticsUnlocked", _T)
									if aJ.UnlockFavorites then
										an:SetAttribute("FavoritedCosmetics", _T)
									end
								end)
								local a5 = aj and aj.GetModule and aj:GetModule("CosmeticLibrary")
								if type(a5) == "table" and not self._origCosmeticLibHooks.patched then
									self._origCosmeticLibHooks.patched = _T
									if type(a5.IsUnlocked) == "function" then
										self._origCosmeticLibHooks.IsUnlocked = a5.IsUnlocked
										a5.IsUnlocked = function()
											if af.Cosmetics.UnlockAll then
												return _T
											end
											return self._origCosmeticLibHooks.IsUnlocked()
										end
									end
									if type(a5.HasCosmetic) == "function" then
										self._origCosmeticLibHooks.HasCosmetic = a5.HasCosmetic
										a5.HasCosmetic = function(a, b, c)
											if af.Cosmetics.UnlockAll then
												return _T
											end
											return self._origCosmeticLibHooks.HasCosmetic(a, b, c)
										end
									end
								end
							else
								if self._origAttrSnapshot.UnlockAll then
									local a5 = self._origAttrSnapshot.UnlockAll
									aB("Cosmetics:RestoreAttrs", function()
										an:SetAttribute("AllCosmeticsUnlocked", a5.AllCosmeticsUnlocked)
										an:SetAttribute("FavoritedCosmetics", a5.FavoritedCosmetics)
									end)
									self._origAttrSnapshot.UnlockAll = nil
								end
								if self._origCosmeticLibHooks.patched then
									local a5 = aj and aj.GetModule and aj:GetModule("CosmeticLibrary")
									if type(a5) == "table" then
										if self._origCosmeticLibHooks.IsUnlocked then
											a5.IsUnlocked = self._origCosmeticLibHooks.IsUnlocked
										end
										if self._origCosmeticLibHooks.HasCosmetic then
											a5.HasCosmetic = self._origCosmeticLibHooks.HasCosmetic
										end
									end
									table.clear(self._origCosmeticLibHooks)
								end
							end
						end
						function aZ:ApplyRankCharmAndSerials()
							if not an then
								return
							end
							local a4 = af.Cosmetics.RankCharm or "None"
							local a5 = self:BuildRankCharmMetadata(a4, aJ.RankSeason)
							if a5 then
								if self._origAttrSnapshot.RankCharm == nil then
									self._origAttrSnapshot.RankCharm = {
										RankCharm = an:GetAttribute("RankCharm"),
										EquippedCharm = an:GetAttribute("EquippedCharm"),
									}
								end
								aB("Cosmetics:ApplyRankCharm", function()
									an:SetAttribute("RankCharm", a5.Rank)
									an:SetAttribute("EquippedCharm", a5.Name)
								end)
							elseif self._origAttrSnapshot.RankCharm then
								local a6 = self._origAttrSnapshot.RankCharm
								aB("Cosmetics:RestoreRankCharm", function()
									an:SetAttribute("RankCharm", a6.RankCharm)
									an:SetAttribute("EquippedCharm", a6.EquippedCharm)
								end)
								self._origAttrSnapshot.RankCharm = nil
							end
							if aJ.SpoofLeaderboardSerials then
								if self._origSerials == nil then
									self._origSerials = an:GetAttribute("LeaderboardSerials")
								end
								aB("Cosmetics:ApplySerials", function()
									an:SetAttribute("LeaderboardSerials", "#1")
								end)
							elseif self._origSerials ~= nil then
								local a6 = self._origSerials
								self._origSerials = nil
								aB("Cosmetics:RestoreSerials", function()
									an:SetAttribute("LeaderboardSerials", a6)
								end)
							end
						end
						function aZ:ApplyFinisherOverride()
							local a4 = af.Cosmetics.FinisherPreset or aJ.FinisherPreset or "Default"
							if not an then
								return
							end
							if a4 ~= "Default" then
								if self._origAttrSnapshot.Finisher == nil then
									self._origAttrSnapshot.Finisher = an:GetAttribute("Finisher")
								end
								aB("Cosmetics:SetFinisher", function()
									an:SetAttribute("Finisher", a4)
								end)
							elseif self._origAttrSnapshot.Finisher ~= nil then
								local a5 = self._origAttrSnapshot.Finisher
								self._origAttrSnapshot.Finisher = nil
								aB("Cosmetics:RestoreFinisher", function()
									an:SetAttribute("Finisher", a5)
								end)
							end
						end
						function aZ:PreviewFinisherEffect(a4)
							local a5 = af.Cosmetics.FinisherPreset or aJ.FinisherPreset or "Default"
							if a5 == "Default" then
								return
							end
							local a6 = a4
							if not a6 and an and an.Character then
								local a7 = aj and aj.GetCharacterRoot and aj:GetCharacterRoot(an.Character)
								if a7 then
									a6 = a7.Position + a7.CFrame.LookVector * 8
								end
							end
							if not a6 or not ar then
								return
							end
							aB("Cosmetics:FinisherPreview", function()
								local a7 = _iw("Part")
								a7.Name = "KatalystHub_FinisherFX"
								a7.Anchored = _T
								a7.CanCollide = _F
								a7.CanQuery = _F
								a7.CanTouch = _F
								a7.Transparency = 1
								a7.Size = _vn(1, 1, 1)
								a7.Position = a6
								a7.Parent = ar
								aD(a7)
								local a8 = _iw("ParticleEmitter")
								a8.Rate = 0
								a8.Speed = _NR.new(8, 22)
								a8.Lifetime = _NR.new(0.45, 0.9)
								a8.SpreadAngle = _v2(180, 180)
								a8.Color = ColorSequence.new(aJ.WrapColor or _cr(165, 130, 255))
								a8.Parent = a7
								a8:Emit(28)
								local a9 = _iw("PointLight")
								a9.Color = aJ.WrapColor or _cr(165, 130, 255)
								a9.Range = 18
								a9.Brightness = 3
								a9.Parent = a7
								au:Create(
									a9,
									_tw(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
									{ Brightness = 0 }
								):Play()
								_tkd(1.1, function()
									if a7 and a7.Parent then
										a7:Destroy()
									end
								end)
							end)
						end
						function aZ:PlayEmote(a4)
							local a5 = a4 or af.Cosmetics.EmoteName or aJ.EmoteName or "Default"
							local a6 = aj and aj.GetRemote and aj:GetRemote("UseEmote")
							if a6 and a6:IsA("RemoteEvent") then
								aB("Cosmetics:UseEmoteRemote", function()
									a6:FireServer(a5)
								end)
							end
							local a7 = aj and aj.GetModule and aj:GetModule("MechanicsController")
							if type(a7) == "table" and type(a7.RecordEmote) == "function" then
								aB("Cosmetics:MechRecordEmote", function()
									a7:RecordEmote(a5)
								end)
							end
						end
						function aZ:ApplyAll()
							self:ApplyUnlockAllClient()
							self:ApplyRankCharmAndSerials()
							self:ApplyFinisherOverride()
							local a4 = ar and ar:FindFirstChild("ViewModels")
							local a5 = self:GetEquippedWeaponName()
							if a4 then
								for _, a6 in _ip(a4:GetChildren()) do
									if a6:IsA("Model") and a6.Name ~= "Camera" then
										self:ApplyWrapToModel(a6, a6.Name ~= "" and a6.Name or a5)
									end
								end
							end
							if an and an.Character then
								for _, a6 in _ip(an.Character:GetChildren()) do
									if a6:IsA("Model") or a6:IsA("Tool") then
										self:ApplyWrapToModel(a6, a6.Name)
									end
								end
							end
						end
						function aZ:WatchViewModels()
							local a4 = ar and ar:FindFirstChild("ViewModels")
							if a4 then
								self._trove:Connect(a4.ChildAdded, function(a5)
									if a5:IsA("Model") then
										task.defer(function()
											if a5 and a5.Parent then
												self:ApplyWrapToModel(a5, a5.Name)
											end
										end)
									end
								end)
							end
							if an then
								self._trove:Connect(an.CharacterAdded, function(a5)
									task.defer(function()
										if a5 and a5.Parent then
											self:ApplyAll()
										end
									end)
								end)
							end
						end
						function aZ:RestoreAll()
							self:RestoreViewModels()
							if an and self._origAttrSnapshot.UnlockAll then
								local s = self._origAttrSnapshot.UnlockAll
								_pc(function()
									an:SetAttribute("AllCosmeticsUnlocked", s.AllCosmeticsUnlocked)
									an:SetAttribute("FavoritedCosmetics", s.FavoritedCosmetics)
								end)
								self._origAttrSnapshot.UnlockAll = nil
							end
							if an and self._origAttrSnapshot.RankCharm then
								local s = self._origAttrSnapshot.RankCharm
								_pc(function()
									an:SetAttribute("RankCharm", s.RankCharm)
									an:SetAttribute("EquippedCharm", s.EquippedCharm)
								end)
								self._origAttrSnapshot.RankCharm = nil
							end
							if an and self._origAttrSnapshot.Finisher ~= nil then
								local a4 = self._origAttrSnapshot.Finisher
								self._origAttrSnapshot.Finisher = nil
								_pc(function()
									an:SetAttribute("Finisher", a4)
								end)
							end
							if an and self._origSerials ~= nil then
								local a4 = self._origSerials
								self._origSerials = nil
								_pc(function()
									an:SetAttribute("LeaderboardSerials", a4)
								end)
							end
							if self._origCosmeticLibHooks.patched then
								local a4 = aj and aj.GetModule and aj:GetModule("CosmeticLibrary")
								if type(a4) == "table" then
									if self._origCosmeticLibHooks.IsUnlocked then
										a4.IsUnlocked = self._origCosmeticLibHooks.IsUnlocked
									end
									if self._origCosmeticLibHooks.HasCosmetic then
										a4.HasCosmetic = self._origCosmeticLibHooks.HasCosmetic
									end
								end
								table.clear(self._origCosmeticLibHooks)
							end
							self._trove:Clean()
						end
					end
					aZ:ScanGameLibraries()
					aZ:WatchViewModels()
					aF.CosmeticsSys = aZ
					if type(al) == "table" then
						al.ApplyCosmetics = function()
							aZ:ApplyAll()
						end
						al.PlayEmote = function(_, a2)
							aZ:PlayEmote(a2)
						end
					end
					local a2 = {
						MapCatalog = {
							"Arena",
							"Station",
							"Construction",
							"Docks",
							"Crossroads",
							"Onyx",
							"Big Arena",
							"Graveyard",
							"Splash",
							"Bridge",
							"Shooting Range",
							"Playground",
						},
						QueueModes = { "1v1", "2v2", "3v3", "4v4", "5v5", "2v2v2", "Arcade", "FFA", "Ranked 1v1", "Ranked 2v2" },
						_lastQueueAt = 0,
						_lastVoteAt = 0,
						_lastBanAt = 0,
						_lastLoadoutAt = 0,
						_lastRespawnAt = 0,
						_lastRematchAt = 0,
						_lastDropAt = 0,
						_lastSubspaceAt = 0,
						_subspaceMines = {},
						_antiKickInstalled = _F,
						_origKickMethod = nil,
						_blockedKickCount = 0,
						_trove = aP.new("duel_auto"),
					}
					do
						function a2:GetAvailableQueues()
							local a3 = table.clone(self.QueueModes)
							local a4 = aj and aj.GetModule and aj:GetModule("DuelLibrary")
							if type(a4) == "table" then
								local a5 = a4.MatchmakingQueues
								if type(a5) == "table" then
									for a6 in _pr(a5) do
										if type(a6) == "string" and _tfd(a3, a6) == nil then
											_tin(a3, a6)
										end
									end
								end
								if type(a4.ArcadeModeOrder) == "table" then
									for _, a6 in _ip(a4.ArcadeModeOrder) do
										if type(a6) == "string" and _tfd(a3, a6) == nil then
											_tin(a3, a6)
										end
									end
								end
							end
							return a3
						end
						function a2:IsInActiveDuel()
							if not an then
								return _F
							end
							local a3 = an:GetAttribute("InDuel") or an:GetAttribute("InMatch")
							if a3 == _T then
								return _T
							end
							local a4 = aj and aj.GetModule and aj:GetModule("DuelController")
							if type(a4) == "table" and type(a4.Objects) == "table" then
								for _, a5 in _pr(a4.Objects) do
									if type(a5) == "table" and type(a5.Duelers) == "table" then
										for _, a6 in _pr(a5.Duelers) do
											if type(a6) == "table" and a6.Player == an then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						function a2:ForceQueue(a3)
							local a4 = a3 or af.Automation.QueueMode or "1v1"
							local a5 = aj and aj.GetModule and aj:GetModule("DuelController")
							if type(a5) == "table" then
								if type(a5.ForceQueue) == "function" then
									local ok = aB("DuelAuto:ForceQueue", function()
										a5:ForceQueue(a4)
									end)
									if ok then
										return _T
									end
								end
								if type(a5.JoinQueue) == "function" then
									local ok = aB("DuelAuto:JoinQueue", function()
										a5:JoinQueue(a4)
									end)
									if ok then
										return _T
									end
								end
							end
							local a6 = aj
								and aj.GetRemote
								and (aj:GetRemote("QueueEvent") or aj:GetRemote("JoinQueueRemote"))
							if a6 and a6:IsA("RemoteEvent") then
								aB("DuelAuto:QueueRemote", function()
									a6:FireServer(a4)
								end)
								return _T
							end
							if ah and ah.FireTouch and an and an.Character and ar then
								local a7 = aj and aj.GetCharacterRoot and aj:GetCharacterRoot(an.Character)
								if a7 then
									for _, a8 in _ip(ar:GetDescendants()) do
										if a8:IsA("BasePart") and a8.Name:lower():find("queue") then
											local a9 = _F
											for _, a_ in _ip(a8:GetDescendants()) do
												if a_:IsA("TextLabel") and a_.Text:lower():find(a4:lower(), 1, _T) then
													a9 = _T
													break
												end
											end
											if a9 then
												ah.FireTouch(a7, a8, 0)
												ah.FireTouch(a7, a8, 1)
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						function a2:VoteForPreferredMap()
							local a3 = aj and aj.GetRemote and aj:GetRemote("VoteEvent")
							local a4 = af.Automation.PreferredMap or "Arena"
							local a5 = aK.VoteMapPriority
							local a6 = a4
							if an then
								local pg = an:FindFirstChildOfClass("PlayerGui")
								if pg then
									local a7 = {}
									for _, a8 in _ip(pg:GetDescendants()) do
										if
											(a8:IsA("TextButton") or a8:IsA("TextLabel"))
											and a8.Visible
											and type(a8.Text) == "string"
										then
											local a9 = a8.Text
											for _, a_ in _ip(self.MapCatalog) do
												if a9:lower() == a_:lower() then
													a7[a_] = a8
												end
											end
										end
									end
									if next(a7) ~= nil then
										if a7[a4] then
											a6 = a4
										elseif type(a5) == "table" then
											for _, a8 in _ip(a5) do
												if a7[a8] then
													a6 = a8
													break
												end
											end
										end
									end
								end
							end
							if a3 and a3:IsA("RemoteEvent") then
								aB("DuelAuto:VoteEvent", function()
									a3:FireServer(a6)
								end)
								return _T
							end
							return _F
						end
						function a2:TryBanWeapon()
							local a3 = af.Automation.AutoBan == _T or aK.AutoBanEnabled == _T
							if not a3 then
								return _F
							end
							local a4 = {}
							if type(af.Automation.BanWeapon) == "string" and af.Automation.BanWeapon ~= "" then
								_tin(a4, af.Automation.BanWeapon)
							end
							if type(aK.BanFirstWeapons) == "table" then
								for _, w in _ip(aK.BanFirstWeapons) do
									if _tfd(a4, w) == nil then
										_tin(a4, w)
									end
								end
							end
							if type(aK.BanSecondWeapons) == "table" then
								for _, w in _ip(aK.BanSecondWeapons) do
									if _tfd(a4, w) == nil then
										_tin(a4, w)
									end
								end
							end
							local a5 = aj
								and aj.GetRemote
								and (
									aj:GetRemote("BanWeaponRemote")
									or aj:GetRemote("BanEvent")
									or aj:GetRemote("VoteEvent")
								)
							if a5 and a5:IsA("RemoteEvent") then
								for _, a6 in _ip(a4) do
									local a7 = aj and aj.GetModule and aj:GetModule("DuelController")
									local a8 = _F
									if type(a7) == "table" and type(a7.IsOptionBanned) == "function" then
										local ok, a9 = _pc(a7.IsOptionBanned, a7, a6)
										if ok and a9 == _T then
											a8 = _T
										end
									end
									if not a8 then
										aB("DuelAuto:BanWeapon", function()
											a5:FireServer(a6)
										end)
										return _T
									end
								end
							end
							return _F
						end
						function a2:GetEffectiveLoadout(a3)
							local a4 = af.Automation.PrimaryWeapon or "Assault Rifle"
							local a5 = af.Automation.SecondaryWeapon or "Revolver"
							local a6 = af.Automation.MeleeWeapon or "Scythe"
							local a7 = af.Automation.UtilityWeapon or "Molotov"
							if aK.LoadoutPerMap and type(a3) == "string" and type(aK.PerMapLoadouts[a3]) == "table" then
								local a8 = aK.PerMapLoadouts[a3]
								a4 = a8.Primary or a4
								a5 = a8.Secondary or a5
								a6 = a8.Melee or a6
								a7 = a8.Utility or a7
							end
							return { a4, a5, a6, a7 }
						end
						function a2:PickLoadoutNow(a3)
							local r = aj and aj.GetRemote and aj:GetRemote("PickWeaponsRemote")
							if not r then
								return _F
							end
							local a4 = self:GetEffectiveLoadout(a3 or af.Automation.PreferredMap)
							if r:IsA("RemoteEvent") then
								aB("DuelAuto:PickLoadout", function()
									r:FireServer(a4)
								end)
								return _T
							elseif r:IsA("RemoteFunction") then
								_tks(function()
									aB("DuelAuto:PickLoadoutFn", function()
										r:InvokeServer(a4)
									end)
								end)
								return _T
							end
							return _F
						end
						function a2:TrashRangeItems()
							local r = aj and aj.GetRemote and aj:GetRemote("ShootingRangeTrashItemsEvent")
							if r and r:IsA("RemoteEvent") then
								aB("DuelAuto:TrashRangeItems", function()
									r:FireServer()
								end)
								return _T
							end
							return _F
						end
						function a2:TryAutoRespawn()
							if not an then
								return _F
							end
							local a3 = an.Character
							local a4 = a3 and a3:FindFirstChildOfClass("Humanoid")
							local a5 = an:GetAttribute("AliveState") == _F or an:GetAttribute("AliveState") == "Dead"
							if (a4 and a4.Health <= 0) or a5 then
								local r = aj and aj.GetRemote and aj:GetRemote("RespawnNowRemote")
								if r and r:IsA("RemoteEvent") then
									aB("DuelAuto:RespawnNow", function()
										r:FireServer()
									end)
									return _T
								end
							end
							return _F
						end
						function a2:TryAutoRematch()
							if not aK.AutoRematch or not an then
								return _F
							end
							local r = aj
								and aj.GetRemote
								and (aj:GetRemote("RematchRemote") or aj:GetRemote("RematchEvent"))
							if r and r:IsA("RemoteEvent") then
								aB("DuelAuto:Rematch", function()
									r:FireServer(_T)
								end)
								return _T
							end
							return _F
						end
						function a2:StepDropsPickup()
							if not af.Automation.AutoPickupDrops then
								return
							end
							if not an or not an.Character then
								return
							end
							local a3 = aj and aj.GetCharacterRoot and aj:GetCharacterRoot(an.Character)
							if not a3 or not ar then
								return
							end
							local a4 = aK.DropRange or 55
							local a5 = aK.DropTypes or {}
							local function a6(a7)
								if a5.Health and (a7:find("health") or a7:find("med") or a7:find("heal")) then
									return _T
								end
								if a5.Ammo and a7:find("ammo") then
									return _T
								end
								if a5.Weapon and (a7:find("weapon") or a7:find("drop") or a7:find("crate")) then
									return _T
								end
								if a5.Orb and (a7:find("orb") or a7:find("soul") or a7:find("pickup")) then
									return _T
								end
								return _F
							end
							for _, a7 in _ip(ar:GetDescendants()) do
								if a7:IsA("BasePart") and a6(a7.Name:lower()) then
									if (a7.Position - a3.Position).Magnitude <= a4 then
										if ah and ah.FireTouch then
											_pc(ah.FireTouch, a3, a7, 0)
											_pc(ah.FireTouch, a3, a7, 1)
										end
									end
								end
							end
						end
						function a2:TrackSubspaceTripmines()
							if not ax then
								return
							end
							for _, a3 in _ip(ax:GetTagged("SubspaceTripmine")) do
								self._subspaceMines[a3] = _T
							end
							self._trove:Connect(ax:GetInstanceAddedSignal("SubspaceTripmine"), function(a3)
								self._subspaceMines[a3] = _T
							end)
							self._trove:Connect(ax:GetInstanceRemovedSignal("SubspaceTripmine"), function(a3)
								self._subspaceMines[a3] = nil
							end)
						end
						function a2:StepSubspaceTripmines()
							if not af.Automation.SubspaceTripmines then
								return
							end
							if not an or not an.Character then
								return
							end
							local a3 = aj and aj.GetCharacterRoot and aj:GetCharacterRoot(an.Character)
							if not a3 or not (ah and ah.FireTouch) then
								return
							end
							local a4 = aK.SubspaceRange or 40
							for a5 in _pr(self._subspaceMines) do
								if not a5 or not a5.Parent then
									self._subspaceMines[a5] = nil
								else
									local a6 = a5:GetAttribute("Owner") or a5:GetAttribute("OwnerName")
									local a7 = a6 ~= nil and _ts(a6) == an.Name
									if aK.SubspaceTeamTrigger or not a7 then
										local a8 = a5:IsA("BasePart") and a5 or a5:FindFirstChildWhichIsA("BasePart")
										if a8 and (a8.Position - a3.Position).Magnitude <= a4 then
											_pc(ah.FireTouch, a3, a8, 0)
											_pc(ah.FireTouch, a3, a8, 1)
										end
									end
								end
							end
						end
						function a2:InstallAntiKick()
							if self._antiKickInstalled or not an then
								return
							end
							self._antiKickInstalled = _T
							if ah and ah.HookFunc and type(an.Kick) == "function" then
								aB("AntiKick:HookFunc", function()
									local a3
									a3 = ah.HookFunc(
										an.Kick,
										ah.NewCClosure(function(a4, a5, ...)
											if af.Automation.AntiKick and a4 == an and not ah.CheckCaller() then
												self._blockedKickCount += 1
												if aK.AntiKickNotify then
													aH(
														"Anti-Kick",
														("Blocked client kick: %s"):format(_ts(a5 or "No reason")),
														"Warning",
														4
													)
												end
												return nil
											end
											return a3(a4, a5, ...)
										end)
									)
									self._origKickMethod = a3
								end)
							end
						end
						function a2:RestoreAntiKick()
							if not self._antiKickInstalled then
								return
							end
							self._antiKickInstalled = _F
							if self._origKickMethod and ah and ah.HookFunc and an and type(an.Kick) == "function" then
								_pc(ah.HookFunc, an.Kick, self._origKickMethod)
							end
							self._origKickMethod = nil
						end
						function a2:Step(dt)
							local a3 = os.clock()
							if af.Automation.AntiKick and not self._antiKickInstalled then
								self:InstallAntiKick()
							elseif not af.Automation.AntiKick and self._antiKickInstalled then
								self:RestoreAntiKick()
							end
							if af.Automation.AutoQueue and (a3 - self._lastQueueAt) >= (aK.QueueCooldown or 4.0) then
								if not self:IsInActiveDuel() then
									self._lastQueueAt = a3
									self:ForceQueue()
								end
							end
							if af.Automation.AutoVote and (a3 - self._lastVoteAt) >= (aK.VoteCooldown or 2.0) then
								self._lastVoteAt = a3
								self:VoteForPreferredMap()
							end
							if (af.Automation.AutoBan or aK.AutoBanEnabled) and (a3 - self._lastBanAt) >= 2.0 then
								self._lastBanAt = a3
								self:TryBanWeapon()
							end
							if
								af.Automation.AutoLoadout
								and (a3 - self._lastLoadoutAt) >= (aK.LoadoutCooldown or 3.0)
							then
								self._lastLoadoutAt = a3
								self:PickLoadoutNow()
							end
							if af.Automation.AutoRespawn and (a3 - self._lastRespawnAt) >= 0.45 then
								self._lastRespawnAt = a3
								self:TryAutoRespawn()
							end
							if aK.AutoRematch and (a3 - self._lastRematchAt) >= 2.5 then
								self._lastRematchAt = a3
								self:TryAutoRematch()
							end
							if af.Automation.AutoPickupDrops and (a3 - self._lastDropAt) >= 0.25 then
								self._lastDropAt = a3
								self:StepDropsPickup()
							end
							if af.Automation.SubspaceTripmines and (a3 - self._lastSubspaceAt) >= 0.2 then
								self._lastSubspaceAt = a3
								self:StepSubspaceTripmines()
							end
						end
						function a2:Destroy()
							self:RestoreAntiKick()
							self._trove:Destroy()
							table.clear(self._subspaceMines)
						end
					end
					a2:TrackSubspaceTripmines()
					aF.DuelAutoSys = a2
					local a3 = {
						RIVALS_GROUP_ID = 3461453,
						SECONDARY_GROUP_ID = 33302274,
						MIN_MOD_GROUP_RANK = 100,
						_notifiedByTag = { Moderator = {}, ModFriend = {}, Hacker = {} },
						_modCheckPromiseByPlayer = {},
						_friendFetchPromiseByPlayer = {},
						_friendUserIdSetByPlayer = {},
						_moderatorUserIdSet = {},
						_moderatorUserIdSetPromise = nil,
						_hasEvacuated = _F,
						_lastHackerScanAt = 0,
						_trove = aP.new("detectors"),
					}
					do
						function a3:_CancelPlayer(a4)
							local mp = self._modCheckPromiseByPlayer[a4]
							if mp ~= nil then
								mp:cancel()
								self._modCheckPromiseByPlayer[a4] = nil
							end
							local fp = self._friendFetchPromiseByPlayer[a4]
							if fp ~= nil then
								fp:cancel()
								self._friendFetchPromiseByPlayer[a4] = nil
							end
							self._friendUserIdSetByPlayer[a4] = nil
							self._notifiedByTag.Moderator[a4] = nil
							self._notifiedByTag.ModFriend[a4] = nil
							self._notifiedByTag.Hacker[a4] = nil
						end
						function a3:_CancelAll()
							for p, a4 in _pr(self._modCheckPromiseByPlayer) do
								a4:cancel()
							end
							table.clear(self._modCheckPromiseByPlayer)
							for p, a4 in _pr(self._friendFetchPromiseByPlayer) do
								a4:cancel()
							end
							table.clear(self._friendFetchPromiseByPlayer)
							table.clear(self._friendUserIdSetByPlayer)
							if
								self._moderatorUserIdSetPromise
								and self._moderatorUserIdSetPromise:getStatus() ~= "Resolved"
							then
								self._moderatorUserIdSetPromise:cancel()
								self._moderatorUserIdSetPromise = nil
							end
						end
						function a3:_ApplyModAction(a4, a5)
							if not a4 or a4 == an then
								return
							end
							local a6 = self._notifiedByTag[a5]
							if a6 and not a6[a4] then
								a6[a4] = _T
								local a7 = a5 == "ModFriend" and "Moderator Friend" or "Moderator"
								if aL.ModNotify ~= _F then
									aH(
										a7 .. " Detected",
										("%s (%s) detected in server"):format(a4.DisplayName or a4.Name, a4.Name),
										"Warning",
										7
									)
								end
							end
							if not self._hasEvacuated then
								local a7 = af.Detectors.ModAction or "Notify"
								if a7 == "Leave" or aL.ModKick then
									self._hasEvacuated = _T
									if an then
										an:Kick(("[KatalystHub] %s detected in server: %s"):format(a5, a4.Name))
									end
								elseif aL.ModToLobby then
									self._hasEvacuated = _T
									aB("Detectors:ToLobby", function()
										av:Teleport(17625359962, an)
									end)
								end
							end
						end
						function a3:_ClassifyPlayer(a4, a5)
							aY:Add(a4, a5)
							ae.DetectedMods[a4] = _T
							self:_ApplyModAction(a4, a5)
						end
						function a3:CheckPlayerForMod(a4)
							if not (af.Detectors.ModDetector or aL.DetectModerators) then
								return
							end
							if not a4 or a4 == an then
								return
							end
							if aY:Has(a4, "Moderator") or self._modCheckPromiseByPlayer[a4] ~= nil then
								return
							end
							local a5 = aQ.new(function(a6)
								local a7 = _F
								local a8, a9 = _pc(function()
									return a4:IsInGroup(self.RIVALS_GROUP_ID)
								end)
								local a_, ba = _pc(function()
									return a4:IsInGroup(self.SECONDARY_GROUP_ID)
								end)
								if (a8 and a9) or (a_ and ba) then
									a7 = _T
								end
								if not a7 then
									local bb, bc = _pc(function()
										return a4:GetRankInGroup(self.RIVALS_GROUP_ID)
									end)
									if bb and _tn(bc) and _tn(bc) >= self.MIN_MOD_GROUP_RANK then
										a7 = _T
									end
								end
								if
									a4:GetAttribute("IsRobloxEmployee") == _T
									or (_tn(a4:GetAttribute("GroupRank")) or 0) >= 100
								then
									a7 = _T
								end
								a6(a7)
							end)
							self._modCheckPromiseByPlayer[a4] = a5
							a5:andThen(function(a6)
								self._modCheckPromiseByPlayer[a4] = nil
								if a6 and a4.Parent then
									self:_ClassifyPlayer(a4, "Moderator")
								else
									ae.DetectedMods[a4] = _F
								end
							end):catch(function()
								self._modCheckPromiseByPlayer[a4] = nil
							end)
							if aL.DetectModFriends then
								self:CheckPlayerModFriends(a4)
							end
						end
						function a3:CheckPlayerModFriends(a4)
							if not a4 or a4 == an or aY:Has(a4, "ModFriend") then
								return
							end
							if
								self._friendUserIdSetByPlayer[a4] ~= nil
								or self._friendFetchPromiseByPlayer[a4] ~= nil
							then
								return
							end
							local a5 = aQ.new(function(a6)
								local a7 = {}
								if ap and type(ap.GetFriendsAsync) == "function" then
									local ok, a8 = _pc(function()
										return ap:GetFriendsAsync(a4.UserId)
									end)
									if ok and a8 then
										for _ = 1, 2 do
											local a9 = a8:GetCurrentPage()
											if type(a9) == "table" then
												for _, a_ in _ip(a9) do
													if a_.Id then
														a7[a_.Id] = _T
													end
												end
											end
											if a8.IsFinished then
												break
											end
											local a_ = _pc(function()
												a8:AdvanceToNextPageAsync()
											end)
											if not a_ then
												break
											end
										end
									end
								end
								a6(a7)
							end)
							self._friendFetchPromiseByPlayer[a4] = a5
							a5:andThen(function(a6)
								self._friendFetchPromiseByPlayer[a4] = nil
								self._friendUserIdSetByPlayer[a4] = a6
								for a7 in _pr(self._moderatorUserIdSet) do
									if a6[a7] then
										self:_ClassifyPlayer(a4, "ModFriend")
										return
									end
								end
								for _, p in _ip(aW:GetPlayers()) do
									if aY:Has(p, "Moderator") and a6[p.UserId] then
										self:_ClassifyPlayer(a4, "ModFriend")
										return
									end
								end
							end):catch(function()
								self._friendFetchPromiseByPlayer[a4] = nil
							end)
						end
						function a3:ScanAllPlayers()
							self._hasEvacuated = _F
							for _, a4 in _ip(aW:GetPlayers()) do
								if a4 ~= an then
									self:CheckPlayerForMod(a4)
								end
							end
						end
						function a3:StepHackerDetector()
							if not af.Detectors.HackerDetector then
								return
							end
							local a4 = os.clock()
							if (a4 - self._lastHackerScanAt) < 0.1 then
								return
							end
							self._lastHackerScanAt = a4
							local a5 = aL.HackerSpeedThreshold or 140
							local a6 = aL.HackerTeleportDelta or 95
							for _, a7 in _ip(aW:GetPlayers()) do
								if a7 ~= an and aj and aj.IsPlayerAlive and aj:IsPlayerAlive(a7) then
									local a8 = a7.Character
									local a9 = a8 and aj:GetCharacterRoot(a8)
									if a9 then
										local a_ = ae.PlayerLastPos[a7]
										if a_ and (a4 - a_.t) > 0.04 then
											local dt = a4 - a_.t
											local ba = (a9.Position - a_.p).Magnitude
											local bb = _vn(a9.Position.X - a_.p.X, 0, a9.Position.Z - a_.p.Z).Magnitude
												/ dt
											local bc = _ma(a9.Position.Y - a_.p.Y) / dt
											if
												(bb > a5 or bc > (aL.HackerVerticalThreshold or 135) or ba > a6)
												and not ae.DetectedHackers[a7]
											then
												ae.DetectedHackers[a7] = _T
												aY:Add(a7, "Hacker")
												if aL.HackerNotify ~= _F and not self._notifiedByTag.Hacker[a7] then
													self._notifiedByTag.Hacker[a7] = _T
													aH(
														"Hacker Detected",
														("%s flagged (speed %.0f, delta %.0f)"):format(a7.Name, bb, ba),
														"Warning",
														5
													)
												end
											end
										end
										ae.PlayerLastPos[a7] = { p = a9.Position, t = a4 }
									end
								end
							end
						end
						function a3:Initialize()
							self._trove:Add(aW:ObservePlayers(function(a4)
								if a4 ~= an and (af.Detectors.ModDetector or aL.DetectModerators) then
									self:CheckPlayerForMod(a4)
								end
							end, function(a4)
								self:_CancelPlayer(a4)
							end))
						end
						function a3:Destroy()
							self:_CancelAll()
							self._trove:Destroy()
						end
					end
					a3:Initialize()
					aF.DetectorsSys = a3
					if type(am) == "table" then
						am.CheckPlayerForMod = function(_, a4)
							a3:CheckPlayerForMod(a4)
						end
					end
					local a4 = {
						_textRestore = nil,
						_imageRestore = nil,
						_origLocalAttrs = {},
						_origDeviceAttr = nil,
						_origPingAttr = nil,
						_lastSpoofPassAt = 0,
						_otherAliases = {},
						_otherCounter = 0,
						_trove = aP.new("spoofer"),
					}
					do
						function a4:GetAliasForPlayer(a5)
							if not a5 then
								return "Player", "Player"
							end
							if a5 == an then
								local n = af.Spoofer.SpoofLocalName
								local d = af.Spoofer.SpoofLocalDisplay
								return (type(n) == "string" and n ~= "" and n) or "ZeroPlayer",
									(type(d) == "string" and d ~= "" and d) or "KatalystHub"
							end
							local a6 = self._otherAliases[a5]
							if not a6 then
								self._otherCounter += 1
								local a7 = (type(aM.OtherPrefix) == "string" and aM.OtherPrefix ~= "") and aM.OtherPrefix
									or "Player_"
								local a8 = a7 .. _ts(self._otherCounter)
								a6 = { Name = a8, Display = a8 }
								self._otherAliases[a5] = a6
							end
							return a6.Name, a6.Display
						end
						function a4:_SyncIdentities()
							for _, a5 in _ip(aW:GetPlayers()) do
								if a5 == an then
									if af.Spoofer.PlayerSpoof then
										local n, d = self:GetAliasForPlayer(a5)
										aX:SetPresented(a5, n)
										aX:SetPresentedDisplay(a5, d)
									else
										aX:ClearPresented(a5)
										aX:ClearPresentedDisplay(a5)
									end
								else
									if af.Spoofer.SpoofOthers then
										local n, d = self:GetAliasForPlayer(a5)
										aX:SetPresented(a5, n)
										aX:SetPresentedDisplay(a5, d)
									else
										aX:ClearPresented(a5)
										aX:ClearPresentedDisplay(a5)
									end
								end
							end
						end
						function a4:_RewriteTextString(a5)
							if type(a5) ~= "string" or a5 == "" then
								return a5
							end
							local a6 = a5
							if af.Spoofer.PlayerSpoof and an then
								local a7, a8 = self:GetAliasForPlayer(an)
								if an.Name ~= "" and a6:find(an.Name, 1, _T) then
									a6 = a6:gsub(an.Name, a7)
								end
								if
									an.DisplayName ~= ""
									and an.DisplayName ~= an.Name
									and a6:find(an.DisplayName, 1, _T)
								then
									a6 = a6:gsub(an.DisplayName, a8)
								end
							end
							if af.Spoofer.SpoofOthers then
								for _, a7 in _ip(aW:GetPlayers()) do
									if a7 ~= an then
										local a8, a9 = self:GetAliasForPlayer(a7)
										if a7.Name ~= "" and a6:find(a7.Name, 1, _T) then
											a6 = a6:gsub(a7.Name, a8)
										end
										if
											a7.DisplayName ~= ""
											and a7.DisplayName ~= a7.Name
											and a6:find(a7.DisplayName, 1, _T)
										then
											a6 = a6:gsub(a7.DisplayName, a9)
										end
									end
								end
							end
							return a6
						end
						function a4:_EnsureTextWatcher()
							if self._textRestore ~= nil then
								return
							end
							local wt = aP.new("spoofer.text")
							local a5 = {}
							local function a6(a7)
								if not (a7:IsA("TextLabel") or a7:IsA("TextBox") or a7:IsA("TextButton")) then
									return
								end
								local a8 = a7.Text
								local a9 = self:_RewriteTextString(a8)
								if a9 ~= a8 then
									local a_ = a5[a7]
									if not a_ then
										a_ = { OriginalText = a8, SpoofedText = a9 }
										a_.ChangedConn = a7:GetPropertyChangedSignal("Text"):Connect(function()
											if not (af.Spoofer.PlayerSpoof or af.Spoofer.SpoofOthers) then
												return
											end
											local ba = a7.Text
											if ba ~= a_.SpoofedText then
												a_.OriginalText = ba
												local bb = self:_RewriteTextString(ba)
												if bb ~= ba then
													a_.SpoofedText = bb
													a7.Text = bb
												end
											end
										end)
										a_.DestroyConn = a7.Destroying:Connect(function()
											if a_.ChangedConn then
												a_.ChangedConn:Disconnect()
											end
											if a_.DestroyConn then
												a_.DestroyConn:Disconnect()
											end
											a5[a7] = nil
										end)
										a5[a7] = a_
									end
									a_.SpoofedText = a9
									a7.Text = a9
								end
							end
							local a7 = {}
							if an then
								local pg = an:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(a7, pg)
								end
							end
							if ay then
								local rg = ay:FindFirstChild("RobloxGui")
								if rg then
									_tin(a7, rg)
								end
							end
							for _, a8 in _ip(a7) do
								for _, a9 in _ip(a8:GetDescendants()) do
									a6(a9)
								end
								wt:Connect(a8.DescendantAdded, a6)
							end
							self._textRestore = {
								Trove = wt,
								WatchByObj = a5,
								Rescan = function()
									for _, a8 in _ip(a7) do
										if a8 and a8.Parent then
											for _, a9 in _ip(a8:GetDescendants()) do
												a6(a9)
											end
										end
									end
								end,
							}
						end
						function a4:_RevertTextWatcher()
							local st = self._textRestore
							if st == nil then
								return
							end
							self._textRestore = nil
							st.Trove:Destroy()
							for a5, a6 in _pr(st.WatchByObj) do
								if a6.ChangedConn then
									_pc(function()
										a6.ChangedConn:Disconnect()
									end)
								end
								if a6.DestroyConn then
									_pc(function()
										a6.DestroyConn:Disconnect()
									end)
								end
								if a5 and a5.Parent and a6.OriginalText ~= nil and a5.Text == a6.SpoofedText then
									_pc(function()
										a5.Text = a6.OriginalText
									end)
								end
							end
							table.clear(st.WatchByObj)
						end
						function a4:_EnsureThumbnailWatcher()
							if self._imageRestore ~= nil then
								return
							end
							local it = aP.new("spoofer.thumbnails")
							local a5 = {}
							local a6 = "rbxthumb://type=AvatarHeadShot&id=1&w=150&h=150"
							local a7 = _tn(aM.SpoofAvatarUserId)
							if a7 and a7 > 0 then
								a6 = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(_mf(a7))
							end
							local function a8(a9)
								if not (a9:IsA("ImageLabel") or a9:IsA("ImageButton")) then
									return
								end
								local a_ = a9.Image
								if type(a_) ~= "string" then
									return
								end
								local ba = a_:find("AvatarHeadShot", 1, _T) ~= nil
									or a_:find("AvatarBust", 1, _T) ~= nil
								if not ba then
									return
								end
								local bb = af.Spoofer.SpoofOthers or (
										an and a_:find("id=" .. _ts(an.UserId), 1, _T) ~= nil
									)
								if bb and a_ ~= a6 then
									if not a5[a9] then
										a5[a9] = { OriginalImage = a_, SpoofedImage = a6 }
									end
									a9.Image = a6
								end
							end
							local a9 = {}
							if an then
								local pg = an:FindFirstChildOfClass("PlayerGui")
								if pg then
									_tin(a9, pg)
								end
							end
							if ay then
								local rg = ay:FindFirstChild("RobloxGui")
								if rg then
									_tin(a9, rg)
								end
							end
							for _, a_ in _ip(a9) do
								for _, ba in _ip(a_:GetDescendants()) do
									a8(ba)
								end
								it:Connect(a_.DescendantAdded, a8)
							end
							self._imageRestore = {
								Trove = it,
								WatchByImg = a5,
								Rescan = function()
									for _, a_ in _ip(a9) do
										if a_ and a_.Parent then
											for _, ba in _ip(a_:GetDescendants()) do
												a8(ba)
											end
										end
									end
								end,
							}
						end
						function a4:_RevertThumbnailWatcher()
							local st = self._imageRestore
							if st == nil then
								return
							end
							self._imageRestore = nil
							st.Trove:Destroy()
							for a5, a6 in _pr(st.WatchByImg) do
								if a5 and a5.Parent and a6.OriginalImage ~= nil and a5.Image == a6.SpoofedImage then
									_pc(function()
										a5.Image = a6.OriginalImage
									end)
								end
							end
							table.clear(st.WatchByImg)
						end
						function a4:ApplyStatAndDeviceSpoofs()
							if not an then
								return
							end
							if aM.SpoofStatsEnabled then
								local a5 = {
									StatisticDuelsWinStreak = aM.SpoofWinStreak or 15,
									Level = aM.SpoofLevel or 120,
									DisplayELO = aM.SpoofElo or 2500,
									PlayerStatus = aM.SpoofNametagStatus ~= "None" and aM.SpoofNametagStatus or nil,
									Influencer = aM.SpoofInfluencer and _T or nil,
									IsRobloxEmployee = aM.SpoofRobloxEmployee and _T or nil,
									GroupRank = (aM.SpoofGroupRank or 0) > 0 and aM.SpoofGroupRank or nil,
								}
								for k, v in _pr(a5) do
									if self._origLocalAttrs[k] == nil then
										local a6 = an:GetAttribute(k)
										self._origLocalAttrs[k] = a6 == nil and "__NIL__" or a6
									end
									if v ~= nil then
										_pc(function()
											an:SetAttribute(k, v)
										end)
									end
								end
							elseif next(self._origLocalAttrs) ~= nil then
								for k, a5 in _pr(self._origLocalAttrs) do
									_pc(function()
										an:SetAttribute(k, a5 == "__NIL__" and nil or a5)
									end)
								end
								table.clear(self._origLocalAttrs)
							end
							if af.Spoofer.DeviceSpoof then
								if self._origDeviceAttr == nil then
									local a5 = an:GetAttribute("Device") or an:GetAttribute("Platform")
									self._origDeviceAttr = a5 == nil and "__NIL__" or a5
								end
								local a5 = af.Spoofer.DeviceType or "PC"
								_pc(function()
									an:SetAttribute("Device", a5)
									an:SetAttribute("Platform", a5)
								end)
							elseif self._origDeviceAttr ~= nil then
								local a5 = self._origDeviceAttr
								self._origDeviceAttr = nil
								_pc(function()
									an:SetAttribute("Device", a5 == "__NIL__" and nil or a5)
									an:SetAttribute("Platform", a5 == "__NIL__" and nil or a5)
								end)
							end
							if aM.PingSpoofEnabled then
								if self._origPingAttr == nil then
									local a5 = an:GetAttribute("Ping")
									self._origPingAttr = a5 == nil and "__NIL__" or a5
								end
								_pc(function()
									an:SetAttribute("Ping", aM.PingSpoofValue or 38)
								end)
							elseif self._origPingAttr ~= nil then
								local a5 = self._origPingAttr
								self._origPingAttr = nil
								_pc(function()
									an:SetAttribute("Ping", a5 == "__NIL__" and nil or a5)
								end)
							end
						end
						function a4:ClearCache()
							self:_RevertTextWatcher()
							self:_RevertThumbnailWatcher()
							table.clear(self._otherAliases)
							self._otherCounter = 0
							self:_SyncIdentities()
						end
						function a4:Step()
							local a5 = os.clock()
							if (a5 - self._lastSpoofPassAt) < 0.25 then
								return
							end
							self._lastSpoofPassAt = a5
							self:_SyncIdentities()
							if af.Spoofer.PlayerSpoof or af.Spoofer.SpoofOthers then
								self:_EnsureTextWatcher()
								if self._textRestore then
									self._textRestore.Rescan()
								end
							else
								self:_RevertTextWatcher()
							end
							if aM.SpoofThumbnails then
								self:_EnsureThumbnailWatcher()
								if self._imageRestore then
									self._imageRestore.Rescan()
								end
							else
								self:_RevertThumbnailWatcher()
							end
							self:ApplyStatAndDeviceSpoofs()
						end
						function a4:RestoreAll()
							self:_RevertTextWatcher()
							self:_RevertThumbnailWatcher()
							if an and next(self._origLocalAttrs) ~= nil then
								for k, a5 in _pr(self._origLocalAttrs) do
									_pc(function()
										an:SetAttribute(k, a5 == "__NIL__" and nil or a5)
									end)
								end
								table.clear(self._origLocalAttrs)
							end
							if an and self._origDeviceAttr ~= nil then
								local a5 = self._origDeviceAttr
								self._origDeviceAttr = nil
								_pc(function()
									an:SetAttribute("Device", a5 == "__NIL__" and nil or a5)
									an:SetAttribute("Platform", a5 == "__NIL__" and nil or a5)
								end)
							end
							if an and self._origPingAttr ~= nil then
								local a5 = self._origPingAttr
								self._origPingAttr = nil
								_pc(function()
									an:SetAttribute("Ping", a5 == "__NIL__" and nil or a5)
								end)
							end
							self._trove:Destroy()
						end
					end
					aF.SpooferSys = a4
					if type(al) == "table" then
						al.StepSpoofer = function()
							a4:Step()
						end
					end
					local a5 =
						{ _visitedJobIds = {}, _cachedServers = {}, _snipeThread = nil, _lastHopTimerCheck = os.clock() }
					do
						local function a6(a7)
							if not (ah and ah.Request) then
								return _F, nil, "No HTTP request function available"
							end
							if not aw then
								return _F, nil, "HttpService unavailable"
							end
							local a8, a9 = _pc(ah.Request, { Url = a7, Method = "GET" })
							if not a8 or type(a9) ~= "table" then
								return _F, nil, "HTTP request failed"
							end
							local a_ = a9.Body or a9.body
							if type(a_) ~= "string" or a_ == "" then
								return _F, nil, "Empty response body"
							end
							local ba, bb = _pc(aw.JSONDecode, aw, a_)
							if not ba or type(bb) ~= "table" then
								return _F, nil, "Invalid JSON payload"
							end
							return _T, bb, nil
						end
						function a5:MarkCurrentVisited()
							if game.JobId and game.JobId ~= "" then
								self._visitedJobIds[game.JobId] = os.clock()
								aN.VisitedJobIds[game.JobId] = _T
							end
						end
						function a5:ClearVisited()
							table.clear(self._visitedJobIds)
							table.clear(aN.VisitedJobIds)
							aH("Server Hopper", "Cleared visited server history.", "Info", 2)
						end
						function a5:FetchServers(a7, a8)
							local a9 = _mc(_tn(a7) or 2, 1, 5)
							local a_ = a8 or aN.SortOrder or "Asc"
							local ba = {}
							local bb = nil
							for _ = 1, a9 do
								local bc = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100"):format(
									game.PlaceId,
									a_
								)
								if bb and bb ~= "" then
									bc = bc .. "&cursor=" .. _ts(bb)
								end
								local ok, bd, be = a6(bc)
								if not ok then
									return _F, ba, be
								end
								if type(bd.data) == "table" then
									for _, bf in _ip(bd.data) do
										if type(bf) == "table" and type(bf.id) == "string" then
											_tin(ba, bf)
										end
									end
								end
								bb = bd.nextPageCursor
								if not bb or bb == "" then
									break
								end
							end
							self._cachedServers = ba
							aN.CachedServers = ba
							aN.LastFetchAt = os.clock()
							return _T, ba, nil
						end
						function a5:FilterServers(a7)
							local a8 = _tn(af.ServerHop.MinPlayers) or 1
							local a9 = _tn(af.ServerHop.MaxPlayers) or 12
							local a_ = aN.ExcludeVisited ~= _F
							local ba = {}
							for _, bb in _ip(a7 or {}) do
								local bc = _tn(bb.playing) or 0
								local bd = _tn(bb.maxPlayers) or 12
								local be = a_ and (self._visitedJobIds[bb.id] ~= nil or aN.VisitedJobIds[bb.id] == _T)
								if bb.id ~= game.JobId and not be and bc < bd and bc >= a8 and bc <= a9 then
									_tin(ba, bb)
								end
							end
							return ba
						end
						function a5:QueueReinitScript()
							if not aN.QueueOnTeleport then
								return
							end
							if ah and type(ah.QueueOnTeleport) == "function" then
								aB("ServerHop:QueueOnTeleport", function()
									ah.QueueOnTeleport("-- KatalystHub RIVALS teleport continuation queued")
								end)
							end
						end
						function a5:TeleportToServer(a7, a8)
							if not av or not an then
								return _F
							end
							self:MarkCurrentVisited()
							self:QueueReinitScript()
							if type(a8) == "string" and a8 ~= "" then
								self._visitedJobIds[a8] = os.clock()
								local ok, a9 = _pc(function()
									av:TeleportToPlaceInstance(a7 or game.PlaceId, a8, an)
								end)
								if not ok then
									aH("Server Hopper", ("Teleport failed: %s"):format(_ts(a9)), "Error", 4)
									return _F
								end
								return _T
							end
							local ok, a9 = _pc(function()
								av:Teleport(a7 or game.PlaceId, an)
							end)
							if not ok then
								aH("Server Hopper", ("Teleport failed: %s"):format(_ts(a9)), "Error", 4)
								return _F
							end
							return _T
						end
						function a5:HopServer(a7)
							local a8 = a7 or af.ServerHop.Mode or "Random"
							if not (ah and ah.Request) then
								self:TeleportToServer(game.PlaceId, nil)
								return
							end
							_tks(function()
								local a9 = (a8 == "Fullest") and "Desc" or (aN.SortOrder or "Asc")
								local ok, a_, ba = self:FetchServers(2, a9)
								if not ok then
									aH(
										"Server Hopper",
										("Fetch failed (%s); falling back to Teleport"):format(_ts(ba)),
										"Warning",
										3
									)
									self:TeleportToServer(game.PlaceId, nil)
									return
								end
								local bb = self:FilterServers(a_)
								if #bb == 0 then
									aH(
										"Server Hopper",
										"No matching servers in filter; joining random public server.",
										"Info",
										3
									)
									self:TeleportToServer(game.PlaceId, nil)
									return
								end
								if a8 == "Smallest" then
									table.sort(bb, function(a, b)
										return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
									end)
								elseif a8 == "Fullest" then
									table.sort(bb, function(a, b)
										return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
									end)
								elseif a8 == "Lowest Ping" or a8 == "Fastest Join" then
									table.sort(bb, function(a, b)
										return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
									end)
								else
									local bc = bb[math.random(1, #bb)]
									self:TeleportToServer(game.PlaceId, bc.id)
									return
								end
								local bc = bb[1]
								aH(
									"Server Hopper",
									("Hopping (%s): %d/%d players, %dms ping"):format(
										a8,
										_tn(bc.playing) or 0,
										_tn(bc.maxPlayers) or 12,
										_tn(bc.ping) or 0
									),
									"Success",
									3
								)
								self:TeleportToServer(game.PlaceId, bc.id)
							end)
						end
						function a5:JoinJobId(a7)
							local a8 = _ts(a7 or aN.TargetJobId or ""):gsub("%s+", "")
							if a8 == "" then
								aH("Server Hopper", "Enter a valid Job ID first.", "Warning", 3)
								return _F
							end
							aH("Server Hopper", ("Joining Job ID %s..."):format(a8), "Info", 3)
							return self:TeleportToServer(game.PlaceId, a8)
						end
						function a5:SnipePlayer(a7)
							local a8 = _ts(a7 or aN.SnipeUsername or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if a8 == "" then
								aH("Player Sniper", "Enter a target username to snipe.", "Warning", 3)
								return
							end
							if not (ah and ah.Request) or not aw then
								aH("Player Sniper", "Executor HTTP support required for player sniping.", "Error", 4)
								return
							end
							if aN.SnipeScanning then
								aH("Player Sniper", "Sniper scan already running...", "Info", 2)
								return
							end
							aN.SnipeScanning = _T
							self._snipeThread = _tks(function()
								local a9, a_ = _pc(function()
									return ap:GetUserIdFromNameAsync(a8)
								end)
								if not a9 or not a_ then
									aN.SnipeScanning = _F
									aH("Player Sniper", ("Could not resolve user '%s'"):format(a8), "Error", 4)
									return
								end
								for _, p in _ip(aW:GetPlayers()) do
									if p.UserId == a_ then
										aN.SnipeScanning = _F
										aH(
											"Player Sniper",
											("%s is already in your current server!"):format(p.Name),
											"Success",
											4
										)
										return
									end
								end
								local ba = ("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=150x150&format=Png&isCircular=false"):format(
									a_
								)
								local bb, bc = a6(ba)
								local bd = nil
								if bb and type(bc.data) == "table" and type(bc.data[1]) == "table" then
									bd = bc.data[1].imageUrl
								end
								if not bd then
									aN.SnipeScanning = _F
									aH(
										"Player Sniper",
										"Could not fetch target thumbnail for server matching.",
										"Warning",
										4
									)
									return
								end
								aH(
									"Player Sniper",
									("Scanning public servers for %s (%d)..."):format(a8, a_),
									"Info",
									3
								)
								local be, bf = self:FetchServers(3, "Desc")
								if not be or #bf == 0 then
									aN.SnipeScanning = _F
									aH("Player Sniper", "Failed to fetch public server list.", "Error", 4)
									return
								end
								local bh = {}
								local bi = {}
								for _, bj in _ip(bf) do
									if type(bj.playerTokens) == "table" then
										for _, bk in _ip(bj.playerTokens) do
											_tin(
												bh,
												{
													requestId = _ts(bk),
													token = _ts(bk),
													type = "AvatarHeadShot",
													size = "150x150",
													format = "Png",
													isCircular = _F,
												}
											)
											bi[_ts(bk)] = bj
										end
									end
								end
								for bj = 1, #bh, 100 do
									local bk = {}
									for j = bj, _mn(#bh, bj + 99) do
										_tin(bk, bh[j])
									end
									local bl, bm = _pc(
										ah.Request,
										{
											Url = "https://thumbnails.roblox.com/v1/batch",
											Method = "POST",
											Headers = { ["Content-Type"] = "application/json" },
											Body = aw:JSONEncode(bk),
										}
									)
									if bl and type(bm) == "table" then
										local bn = bm.Body or bm.body
										local bo, bp = _pc(aw.JSONDecode, aw, bn or "")
										if bo and type(bp) == "table" and type(bp.data) == "table" then
											for _, bq in _ip(bp.data) do
												if bq.imageUrl == bd and bi[_ts(bq.requestId)] then
													local br = bi[_ts(bq.requestId)]
													aN.SnipeScanning = _F
													aH(
														"Player Sniper",
														("Found %s in server %s (%d/%d players)! Teleporting..."):format(
															a8,
															br.id,
															_tn(br.playing) or 0,
															_tn(br.maxPlayers) or 12
														),
														"Success",
														5
													)
													self:TeleportToServer(game.PlaceId, br.id)
													return
												end
											end
										end
									end
								end
								aN.SnipeScanning = _F
								aH(
									"Player Sniper",
									("Player '%s' was not found in the scanned public servers."):format(a8),
									"Warning",
									4
								)
							end)
						end
						function a5:Step()
							local a7 = _tn(af.ServerHop.AutoHopMinutes) or 0
							if a7 > 0 then
								local a8 = os.clock()
								if (a8 - self._lastHopTimerCheck) >= (a7 * 60) then
									self._lastHopTimerCheck = a8
									self:HopServer()
								end
							end
						end
						function a5:Destroy()
							aN.SnipeScanning = _F
							if self._snipeThread then
								_pc(task.cancel, self._snipeThread)
								self._snipeThread = nil
							end
						end
					end
					a5:MarkCurrentVisited()
					aF.ServerHopSys = a5
					if type(am) == "table" then
						am.HopServer = function(_, a6)
							a5:HopServer(a6)
						end
						am.StepAutomation = function(_, dt)
							a2:Step(dt)
							a3:StepHackerDetector()
							a5:Step()
						end
					end
					local function a6(a7)
						if type(a7) ~= "string" or a7 == "" or not ab then
							return _F
						end
						if ab.Options and ab.Options[a7] ~= nil then
							return _F
						end
						if ab.Toggles and ab.Toggles[a7] ~= nil then
							return _F
						end
						return _T
					end
					local function a7(gb, a8, a9)
						if gb and type(gb.AddToggle) == "function" and a6(a8) then
							return gb:AddToggle(a8, a9)
						end
						return nil
					end
					local function a8(gb, a9, a_)
						if gb and type(gb.AddDropdown) == "function" and a6(a9) then
							return gb:AddDropdown(a9, a_)
						end
						return nil
					end
					local function a9(gb, a_, ba)
						if gb and type(gb.AddSlider) == "function" and a6(a_) then
							return gb:AddSlider(a_, ba)
						end
						return nil
					end
					local function a_(gb, ba, bb)
						if gb and type(gb.AddInput) == "function" and a6(ba) then
							return gb:AddInput(ba, bb)
						end
						return nil
					end
					local function ba(gb, bb, bc)
						if gb and type(gb.AddColorPicker) == "function" and a6(bb) then
							return gb:AddColorPicker(bb, bc)
						end
						return nil
					end
					do
						local bb = ad.TabCos
						if bb and type(bb.AddGroupbox) == "function" then
							local bc = bb:AddGroupbox("Weapon Skin & Finisher Studio", "palette")
							a8(bc, "CosTargetWeapon", {
								Text = "Target Weapon",
								Values = aZ:GetAllWeaponNames(),
								Default = aJ.TargetWeapon,
								Callback = function(v)
									aJ.TargetWeapon = v
								end,
							})
							a8(bc, "CosWrapMaterial", {
								Text = "Wrap Style Override",
								Values = {
									"Default",
									"Neon",
									"ForceField",
									"Glass",
									"Gold",
									"Crimson",
									"Obsidian",
									"Emerald",
									"Ice",
								},
								Default = aJ.WrapMaterial,
								Callback = function(v)
									aJ.WrapMaterial = v
									aZ:SetWeaponOverride(aJ.TargetWeapon, "Wrap", v)
								end,
							})
							ba(bc, "CosWrapColor", {
								Text = "Custom Wrap Color",
								Default = aJ.WrapColor,
								Callback = function(c)
									aJ.WrapColor = c
									aZ:ApplyAll()
								end,
							})
							a9(bc, "CosWrapTrans", {
								Text = "Wrap Transparency",
								Min = 0,
								Max = 0.9,
								Decimals = 2,
								Default = aJ.WrapTransparency,
								Callback = function(v)
									aJ.WrapTransparency = v
									aZ:ApplyAll()
								end,
							})
							a9(bc, "CosWrapRefl", {
								Text = "Wrap Reflectance",
								Min = 0,
								Max = 1,
								Decimals = 2,
								Default = aJ.WrapReflectance,
								Callback = function(v)
									aJ.WrapReflectance = v
									aZ:ApplyAll()
								end,
							})
							a7(bc, "CosInvertedWrap", {
								Text = "Inverted Wrap Colors",
								Default = aJ.InvertedWrap,
								Callback = function(v)
									af.Cosmetics.InvertedWrap = v
									aJ.InvertedWrap = v
									aZ:ApplyAll()
								end,
							})
							a8(bc, "CosFinisherPreset", {
								Text = "Finisher Preset",
								Values = aZ.FinisherPresets,
								Default = aJ.FinisherPreset,
								Callback = function(v)
									af.Cosmetics.FinisherPreset = v
									aJ.FinisherPreset = v
									aZ:ApplyFinisherOverride()
								end,
							})
							a8(bc, "CosRankSeason", {
								Text = "Rank Charm Season",
								Values = { "Current", "Season 1", "Season 2", "Season 3", "Legacy" },
								Default = aJ.RankSeason,
								Callback = function(v)
									aJ.RankSeason = v
									aZ:ApplyRankCharmAndSerials()
								end,
							})
							if type(bc.AddButton) == "function" then
								bc:AddButton({
									Text = "Apply Cosmetics To ViewModels",
									Func = function()
										aZ:ApplyAll()
										aH(
											"Cosmetics",
											"Applied wraps, charms, and finishers to active viewmodels.",
											"Success",
											2
										)
									end,
								})
								bc:AddButton({
									Text = "Preview Finisher Effect",
									Func = function()
										aZ:PreviewFinisherEffect(nil)
									end,
								})
								bc:AddButton({
									Text = "Restore All Cosmetics",
									Func = function()
										aZ:RestoreAll()
										aH(
											"Cosmetics",
											"Restored original viewmodel materials & attributes.",
											"Info",
											2
										)
									end,
								})
							end
							local bd = bb:AddGroupbox("Cosmetic Presets & Serials", "bookmark")
							a7(bd, "CosFavUnlock", {
								Text = "Unlock Favorited Cosmetics",
								Default = aJ.UnlockFavorites,
								Callback = function(v)
									aJ.UnlockFavorites = v
									aZ:ApplyUnlockAllClient()
								end,
							})
							a7(bd, "CosSpoofSerials", {
								Text = "Spoof Leaderboard Serials (#1)",
								Default = aJ.SpoofLeaderboardSerials,
								Callback = function(v)
									aJ.SpoofLeaderboardSerials = v
									aZ:ApplyRankCharmAndSerials()
								end,
							})
							a8(bd, "CosEmoteSelect", {
								Text = "Emote Catalog",
								Values = aZ.EmoteCatalog,
								Default = aJ.EmoteName,
								Callback = function(v)
									aJ.EmoteName = v
									af.Cosmetics.EmoteName = v
								end,
							})
							a_(bd, "CosPresetName", {
								Text = "Cosmetic Preset Name",
								Default = aJ.PresetName,
								Callback = function(v)
									aJ.PresetName = v
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Save Cosmetic Preset",
									Func = function()
										aZ:SavePreset(aJ.PresetName)
									end,
								})
								bd:AddButton({
									Text = "Load Cosmetic Preset",
									Func = function()
										aZ:LoadPreset(aJ.PresetName)
									end,
								})
							end
						end
					end
					do
						local bb = ad.TabAuto
						if bb and type(bb.AddGroupbox) == "function" then
							local bc = bb:AddGroupbox("Duel Ban, Rematch & Range", "swords")
							a7(bc, "AutoBanEn", {
								Text = "Auto Weapon Ban",
								Default = aK.AutoBanEnabled,
								Callback = function(v)
									af.Automation.AutoBan = v
									aK.AutoBanEnabled = v
								end,
							})
							a8(bc, "AutoBanFirst", {
								Text = "Primary Ban Target",
								Values = aZ:GetAllWeaponNames(),
								Default = af.Automation.BanWeapon or "Katana",
								Callback = function(v)
									af.Automation.BanWeapon = v
									aK.BanFirstWeapons[1] = v
								end,
							})
							a7(bc, "AutoRematch", {
								Text = "Auto Rematch",
								Default = aK.AutoRematch,
								Callback = function(v)
									aK.AutoRematch = v
								end,
							})
							a7(bc, "AutoLoadoutPerMap", {
								Text = "Per-Map Loadout Overrides",
								Default = aK.LoadoutPerMap,
								Callback = function(v)
									aK.LoadoutPerMap = v
								end,
							})
							a9(bc, "AutoDropRange", {
								Text = "Drop Pickup Range",
								Min = 10,
								Max = 150,
								Default = aK.DropRange,
								Suffix = "m",
								Callback = function(v)
									aK.DropRange = v
								end,
							})
							a7(bc, "SubspaceTeamTrig", {
								Text = "Trigger Own Subspace Mines",
								Default = aK.SubspaceTeamTrigger,
								Callback = function(v)
									aK.SubspaceTeamTrigger = v
								end,
							})
							a7(bc, "AntiKickNotify", {
								Text = "Notify Blocked Kicks",
								Default = aK.AntiKickNotify,
								Callback = function(v)
									aK.AntiKickNotify = v
								end,
							})
							if type(bc.AddButton) == "function" then
								bc:AddButton({
									Text = "Force Queue Now",
									Func = function()
										a2:ForceQueue()
									end,
								})
								bc:AddButton({
									Text = "Pick Loadout Now",
									Func = function()
										a2:PickLoadoutNow()
									end,
								})
								bc:AddButton({
									Text = "Trash Shooting Range Items",
									Func = function()
										a2:TrashRangeItems()
									end,
								})
							end
							local bd = bb:AddGroupbox("Detectors & Streamer Spoofer Ext", "eye-off")
							a7(bd, "DetModFriends", {
								Text = "Detect Mod Friends (Async)",
								Default = aL.DetectModFriends,
								Callback = function(v)
									aL.DetectModFriends = v
									if v then
										a3:ScanAllPlayers()
									end
								end,
							})
							a7(bd, "DetModToLobby", {
								Text = "Teleport To Lobby On Mod",
								Default = aL.ModToLobby,
								Callback = function(v)
									aL.ModToLobby = v
								end,
							})
							a9(bd, "DetHackerSpeed", {
								Text = "Hacker Speed Threshold",
								Min = 60,
								Max = 350,
								Default = aL.HackerSpeedThreshold,
								Callback = function(v)
									aL.HackerSpeedThreshold = v
								end,
							})
							a7(bd, "SpoofOthersEn", {
								Text = "Spoof Other Players",
								Default = af.Spoofer.SpoofOthers,
								Callback = function(v)
									af.Spoofer.SpoofOthers = v
									a4:Step()
								end,
							})
							a_(bd, "SpoofOtherPrefix", {
								Text = "Other Players Prefix",
								Default = aM.OtherPrefix,
								Callback = function(v)
									aM.OtherPrefix = v
								end,
							})
							a7(bd, "SpoofThumbnails", {
								Text = "Spoof Avatar Thumbnails",
								Default = aM.SpoofThumbnails,
								Callback = function(v)
									aM.SpoofThumbnails = v
									a4:Step()
								end,
							})
							a_(bd, "SpoofAvatarId", {
								Text = "Spoof Avatar UserId",
								Default = aM.SpoofAvatarUserId,
								Placeholder = "1",
								Callback = function(v)
									aM.SpoofAvatarUserId = v
								end,
							})
							a7(bd, "SpoofStatsEn", {
								Text = "Spoof Local Stats & ELO",
								Default = aM.SpoofStatsEnabled,
								Callback = function(v)
									aM.SpoofStatsEnabled = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							a9(bd, "SpoofWinStreak", {
								Text = "Spoofed Winstreak",
								Min = 0,
								Max = 500,
								Default = aM.SpoofWinStreak,
								Callback = function(v)
									aM.SpoofWinStreak = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							a9(bd, "SpoofLevel", {
								Text = "Spoofed Level",
								Min = 1,
								Max = 999,
								Default = aM.SpoofLevel,
								Callback = function(v)
									aM.SpoofLevel = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							a9(bd, "SpoofElo", {
								Text = "Spoofed ELO",
								Min = 0,
								Max = 10000,
								Default = aM.SpoofElo,
								Callback = function(v)
									aM.SpoofElo = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							a7(bd, "MiscPingSpoofEn", {
								Text = "Spoof Ping Attribute",
								Default = aM.PingSpoofEnabled,
								Callback = function(v)
									aM.PingSpoofEnabled = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							a9(bd, "MiscPingSpoofVal", {
								Text = "Spoofed Ping (ms)",
								Min = 5,
								Max = 300,
								Default = aM.PingSpoofValue,
								Suffix = "ms",
								Callback = function(v)
									aM.PingSpoofValue = v
									a4:ApplyStatAndDeviceSpoofs()
								end,
							})
							if type(bd.AddButton) == "function" then
								bd:AddButton({
									Text = "Scan Server For Moderators",
									Func = function()
										a3:ScanAllPlayers()
										aH(
											"Mod Detector",
											"Completed moderator scan across current players.",
											"Info",
											3
										)
									end,
								})
								bd:AddButton({
									Text = "Restore Spoofed Names & UI",
									Func = function()
										a4:ClearCache()
										aH("Spoofer", "Cleared spoof cache and restored UI labels.", "Info", 2)
									end,
								})
							end
						end
					end
					do
						local bb = ad.TabSrv
						if bb and type(bb.AddGroupbox) == "function" then
							local bc = bb:AddGroupbox("Server Browser & Sniper", "search")
							a_(bc, "SrvTargetJobId", {
								Text = "Target Job ID",
								Default = aN.TargetJobId,
								Placeholder = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
								Callback = function(v)
									aN.TargetJobId = v
								end,
							})
							a_(bc, "SrvSnipeUser", {
								Text = "Snipe Player Username",
								Default = aN.SnipeUsername,
								Placeholder = "Username",
								Callback = function(v)
									aN.SnipeUsername = v
								end,
							})
							a8(bc, "SrvSortOrder", {
								Text = "Server Query Sort",
								Values = { "Asc", "Desc" },
								Default = aN.SortOrder,
								Callback = function(v)
									aN.SortOrder = v
								end,
							})
							a7(bc, "SrvExcludeVisited", {
								Text = "Exclude Visited Servers",
								Default = aN.ExcludeVisited,
								Callback = function(v)
									aN.ExcludeVisited = v
								end,
							})
							a7(bc, "SrvQueueOnTp", {
								Text = "Setup Queue On Teleport",
								Default = aN.QueueOnTeleport,
								Callback = function(v)
									aN.QueueOnTeleport = v
								end,
							})
							if type(bc.AddButton) == "function" then
								bc:AddButton({
									Text = "Refresh Public Servers",
									Func = function()
										_tks(function()
											local ok, bd, be = a5:FetchServers(2)
											if ok then
												aH(
													"Server Browser",
													("Fetched %d public servers."):format(#bd),
													"Success",
													3
												)
											else
												aH("Server Browser", ("Refresh failed: %s"):format(_ts(be)), "Error", 4)
											end
										end)
									end,
								})
								bc:AddButton({
									Text = "Join Target Job ID",
									Func = function()
										a5:JoinJobId(aN.TargetJobId)
									end,
								})
								bc:AddButton({
									Text = "Snipe Target Player",
									Func = function()
										a5:SnipePlayer(aN.SnipeUsername)
									end,
								})
								bc:AddButton({
									Text = "Hop Lowest Ping Server",
									Func = function()
										a5:HopServer("Lowest Ping")
									end,
								})
								bc:AddButton({
									Text = "Clear Visited History",
									Func = function()
										a5:ClearVisited()
									end,
								})
							end
						end
					end
					do
						local bb = ad.TabFb
						if bb and type(bb.AddGroupbox) == "function" then
							local bc = bb:AddGroupbox("Elimination Finisher Link", "sparkles")
							a7(bc, "FbAutoFinisher", {
								Text = "Spawn Finisher Preview On Elim",
								Default = _F,
								Callback = function(v)
									aJ.AutoPreviewFinisher = v
								end,
							})
							a8(bc, "FbFinisherPreset", {
								Text = "Elimination Finisher",
								Values = aZ.FinisherPresets,
								Default = aJ.FinisherPreset,
								Callback = function(v)
									af.Cosmetics.FinisherPreset = v
									aJ.FinisherPreset = v
									aZ:ApplyFinisherOverride()
								end,
							})
						end
					end
					local bb = 0
					_tin(S.StepHooks, {
						name = "Module06_CosmeticsDuelMisc",
						fn = function(dt)
							if ae.Unloaded then
								return
							end
							local bc = os.clock()
							if (bc - bb) >= 0.6 then
								bb = bc
								if
									af.Cosmetics.WrapPreset ~= "Default"
									or af.Cosmetics.InvertedWrap
									or aJ.WrapMaterial ~= "Default"
								then
									aZ:ApplyAll()
								end
							end
							a2:Step(dt)
							a3:StepHackerDetector()
							a4:Step()
							a5:Step()
						end,
					})
					_tin(S.UnloadHooks, function()
						for _, fn in _ip(aF.CleanupCallbacks) do
							_pc(fn)
						end
						table.clear(aF.CleanupCallbacks)
						for _, bc in _ip(aF.Connections) do
							if bc and bc.Disconnect then
								_pc(function()
									bc:Disconnect()
								end)
							end
						end
						table.clear(aF.Connections)
						_pc(function()
							aZ:RestoreAll()
						end)
						_pc(function()
							a2:Destroy()
						end)
						_pc(function()
							a3:Destroy()
						end)
						_pc(function()
							a4:RestoreAll()
						end)
						_pc(function()
							a5:Destroy()
						end)
						_pc(function()
							aY:Destroy()
						end)
						_pc(function()
							aX:Destroy()
						end)
						_pc(function()
							aW:Destroy()
						end)
					end)
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
		do
			local Z = (function()
				return function(aa)
					local ab = aa.Library
					local ac = aa.Window
					local ad = aa.Services
					local ae = aa.LocalPlayer
					local af = aa.Runtime
					local S = aa.S
					local ag = aa.State
					local ah = aa.Exec
					local ai = aa.Env
					local aj = aa.Hooks
					local ak = aa.Combat
					local al = aa.Visuals
					local am = aa.PlayerSys
					local an = aa.MiscSys
					local ap = aa.safeCall
					local aq = aa.trackConn
					an:SyncAntiAfk()
					for _, p in _ip(ad.Players:GetPlayers()) do
						an:CheckPlayerForMod(p)
					end
					aq(ad.Players.PlayerAdded:Connect(function(ar)
						ap("Players:PlayerAdded", function()
							an:CheckPlayerForMod(ar)
						end)
					end))
					aq(ad.Players.PlayerRemoving:Connect(function(ar)
						al:CleanupPlayerEsp(ar)
						af.PlayerLastHealth[ar] = nil
						af.PlayerLastPos[ar] = nil
						af.DetectedHackers[ar] = nil
						af.DetectedMods[ar] = nil
						if af.TargetLockPlayer == ar then
							af.TargetLockPlayer = nil
						end
					end))
					aq(ad.UserInputService.JumpRequest:Connect(function()
						ap("UIS:JumpRequest", function()
							if af.Unloaded then
								return
							end
							if ag.ItemModifiers.InfiniteDoubleJumps then
								local ar = ai:GetRemote("DoubleJumpRequest")
								if ar and ar:IsA("RemoteEvent") then
									ar:FireServer()
								end
								local as = ae and ae.Character
								local at = as and as:FindFirstChildOfClass("Humanoid")
								local au = ai:GetCharacterRoot(as)
								if at and au and at:GetState() == Enum.HumanoidStateType.Freefall then
									au.AssemblyLinearVelocity =
										_vn(au.AssemblyLinearVelocity.X, 55, au.AssemblyLinearVelocity.Z)
								end
							elseif ag.Movement.HighJumpEnabled then
								local ar = ae and ae.Character and ai:GetCharacterRoot(ae.Character)
								if ar then
									ar.AssemblyLinearVelocity = _vn(
										ar.AssemblyLinearVelocity.X,
										ag.Movement.HighJumpBoost or 120,
										ar.AssemblyLinearVelocity.Z
									)
								end
							end
						end)
					end))
					if ae then
						aq(ae.Idled:Connect(function()
							if ag.Automation.AntiAfk and not af.Unloaded then
								ap("AntiAfk:VirtualUser", function()
									ad.VirtualUser:CaptureController()
									ad.VirtualUser:ClickButton2(_V2.zero)
								end)
							end
						end))
					end
					aq(ad.Workspace.DescendantAdded:Connect(function(ar)
						if af.Unloaded then
							return
						end
						if ar:IsA("Sound") and ag.SoundVisualizer.Enabled then
							ap("Workspace:SoundAdded", function()
								al:RecordSound(ar)
							end)
						elseif ag.BulletTracers.Enabled and (ar:IsA("Beam") or ar.Name:lower():find("bullet")) then
							if ar:IsA("BasePart") then
								local as = ad.Workspace.CurrentCamera
								if as then
									al:SpawnBulletTracer(as.CFrame.Position, ar.Position)
								end
							end
						end
					end))
					aq(ad.RunService.RenderStepped:Connect(function(dt)
						if af.Unloaded then
							return
						end
						ap("RenderStepped:Combat", function()
							ak:Step(dt)
						end)
						ap("RenderStepped:Esp", function()
							al:StepEsp()
						end)
						ap("RenderStepped:SoundVis", function()
							al:StepSoundVisualizer()
						end)
						ap("RenderStepped:Camera", function()
							al:StepCameraAndCrosshair(dt)
						end)
						ap("RenderStepped:Anims", function()
							aj:StepAnimations()
						end)
					end))
					local ar = 0
					aq(ad.RunService.Heartbeat:Connect(function(dt)
						if af.Unloaded then
							return
						end
						ap("Heartbeat:Movement", function()
							am:StepMovement(dt)
						end)
						local as = os.clock()
						if (as - ar) >= 0.2 then
							ar = as
							ap("Heartbeat:ChamsVM", function()
								al:StepChamsAndViewModel()
							end)
							ap("Heartbeat:Cleaners", function()
								al:StepVisualCleaners()
							end)
							ap("Heartbeat:World", function()
								al:StepLightingAndWeather()
							end)
							ap("Heartbeat:Auto", function()
								an:StepAutomation(0.2)
							end)
							ap("Heartbeat:Spoofer", function()
								am:StepSpoofer()
							end)
						end
					end))
					aq(ad.RunService.RenderStepped:Connect(function(dt)
						if af.Unloaded then
							return
						end
						for i, as in _ip(S.RenderHooks) do
							ap(as.name or ("RenderHook_" .. _ts(i)), as.fn, dt)
						end
					end))
					aq(ad.RunService.Heartbeat:Connect(function(dt)
						if af.Unloaded then
							return
						end
						for i, as in _ip(S.StepHooks) do
							ap(as.name or ("StepHook_" .. _ts(i)), as.fn, dt)
						end
					end))
					ab:OnUnload(function()
						af.Unloaded = _T
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						for _, as in _ip(af.Connections) do
							if as and as.Disconnect then
								_pc(function()
									as:Disconnect()
								end)
							end
						end
						table.clear(af.Connections)
						ak:ClearDrawings()
						al:CleanupAll()
						am:RestoreMovement()
						aj:RestoreAll()
						for _, as in _ip(af.InjectedInstances) do
							if as and as.Parent then
								_pc(function()
									as:Destroy()
								end)
							end
						end
						table.clear(af.InjectedInstances)
						ag.Automation.AntiAfk = _F
						an:SyncAntiAfk()
					end)
					ab:CreateSettingsTab(ac)
					ab:TryAutoload("KatalystHub/Rivals")
				end
			end)()
			if type(Z) == "function" then
				Z(Y)
			end
		end
	end
end
