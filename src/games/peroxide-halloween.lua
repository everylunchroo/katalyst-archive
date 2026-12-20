return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local o = game:GetService("RunService")
		local q = game:GetService("UserInputService")
		local u = game:GetService("TweenService")
		local A = game:GetService("Lighting")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = game:GetService("MarketplaceService")
		local G = game:GetService("TextChatService")
		local H = j.LocalPlayer
		local I = CTX.ZeroUI()
		local J = "Peroxide_Halloween"
		local K = 3419284255
		local L = {
			PlaceNames = { [9096881148] = "Karakura", [10550161545] = "Hueco Mundo", [13346964290] = "Hellverse: The Depths" },
			WorldBosses = {
				"Orochi",
				"Yuuki Terumi",
				"Hollow Prince",
				"Byakuya",
				"Yamamoto",
				"Kenpachi",
				"Nnoitra",
				"Starrk",
				"Ulquiorra",
			},
			SoulGourdStats = { "Strength", "Vitality", "Spirit", "Agility" },
			GymMachines = { "Nearest Machine", "Benchpress", "Treadmill", "Squat", "Pullup" },
			TravelWorlds = {
				"Karakura",
				"Soul Society",
				"Hueco Mundo",
				"Wandenreich",
				"Menos Forest",
				"Hellverse: The Depths",
			},
			InvasionNpcs = { "Xavier", "Captain Tojo", "General Alberich" },
			Slots = { "Off", "A", "B", "C", "D", "E", "F", "G", "H" },
		}
		local M = {
			PXKillAura = _F,
			PXKillAuraRange = 18,
			PXAutoSkills = _F,
			PXAutoSkillsPick = {},
			PXAutoSkillsEquip = _T,
			PXAutoSkillsNear = _T,
			PXAutoSkillsRange = 45,
			PXAutoSkillsGap = 2.0,
			SkillIndex = 0,
			NextSkillAt = 0,
			PXSkillAim = _F,
			PXSkillAimTarget = "Closest",
			PXSkillAimFov = 180,
			PXSkillAimLead = 0.15,
			PXAutoEat = _F,
			PXMobEatRange = 60,
			PXAcBypass = _F,
			PXNoSlow = _F,
			PXMobFarm = _F,
			PXMobPicks = {},
			PXMobAutoEat = _F,
			PXMob = "Teleport",
			PXInvasionSpeed = 140,
			PXMobRadius = "Behind",
			PXMobDistance = 4.0,
			PXMobRecover = _T,
			PXMobBackOff = 20,
			PXMobResume = 65,
			MobResting = _F,
			PXAutoWorldBoss = _F,
			PXWorldBossPicks = {},
			PXWorldBossRadius = 2000,
			PXAutoInvasions = _F,
			PXCollectOrbs = _F,
			PXShikai = _F,
			PXAutoMastery = _F,
			UraharaQuest = _F,
			PXAutoGym = _F,
			GymMachine = "Nearest Machine",
			PXLostSoulFarm = _F,
			PXMoneyFarm = _F,
			PXDebtCollector = _F,
			RomanianSteal = _F,
			PXSoulGourd = _F,
			PXSoulGourdStat = "Strength",
			PXWalkspeed = _F,
			PXWalkspeedValue = 45,
			PXAutoSprint = _F,
			PXFly = _F,
			PXFlySpeed = 80,
			PXInfiniteJump = _F,
			PXJumpUnlock = _F,
			PXBunnyHop = _F,
			PXNoclip = _F,
			PXTravelWorld = "Karakura",
			PXNpc = "-- None --",
			SelectedArea = "-- None --",
			PXTravelPlayer = "-- None --",
			PXSpectate = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ShowLocalESP = _F,
			ESPTargetPlayer = "-- None --",
			ESPTargetOnly = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPBoxes = _T,
			ESPChams = _F,
			ESPShowName = _T,
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPDist = 5000,
			PXMobESP = _F,
			PXMobESPColor = _cr(255, 95, 95),
			PXMobESPBoxes = _T,
			PXMobESPBoxType = "Full",
			PXMobESPGlow = _F,
			PXMobESPChams = _F,
			PXMobESPDistance = _T,
			PXMobESPMaxDist = 3000,
			PXObjESP = _F,
			PXObjESPName = _T,
			PXObjESPDistance = _T,
			PXObjESPBoxes = _T,
			PXObjESPBoxLegendary = _F,
			PXObjESPBoxGodly = _F,
			PXObjESPBoxProduct = _F,
			PXObjESPMaxDist = 4000,
			PXNearbyRange = 350,
			PXFov = _F,
			PXFovValue = 85,
			InfiniteZoom = _F,
			Force3rdPerson = _F,
			PXFreecam = _F,
			PXFreecamSpeed = 60,
			PXFreecamSens = 0.4,
			Fullbright = _F,
			PXBrightness = 2.5,
			PXNoFog = _F,
			PXNoAtmosphere = _F,
			PXForceTime = _F,
			PXTimeHour = 14,
			PXAmbient = _F,
			PXAmbientColor = _cr(160, 160, 160),
			PXNoShadows = _F,
			PXXray = _F,
			PXHideMap = _F,
			PXPotato = _F,
			PXYhwachSword = _F,
			PXNoQuincyWings = _F,
			PXNoHeart = _F,
			PXNoGlacierBlades = _F,
			PXCleanBlack = _F,
			PXCleanWhite = _F,
			PXFlashstepsColor = _F,
			FlashstepColour = _cr(140, 90, 255),
			PXGravityDomain = _F,
			GravityDomainColour = _cr(120, 70, 255),
			PXQuincyBow = _F,
			QuincyBowColour = _cr(70, 170, 255),
			SwordColour = _cr(255, 90, 90),
			PXAntiAfk = _F,
			AntiKick = _F,
			PXChatLogger = _F,
			NearbyAlert = _F,
			NearbyAlertRange = 100,
			AutoSelectSlot = _F,
			CharacterSlot = "Off",
			PXSlot = "Off",
			PXAutoRejoin = _F,
			HopTo = "Random",
			ServerPick = "-- None --",
			JobIdInput = "",
			HopTimer = _F,
			PXKickMinutes = 30,
			OrigWalkSpeed = nil,
			OrigFOV = nil,
			OrigMaxZoom = nil,
			OrigMinZoom = nil,
			OrigCameraMode = nil,
			OrigLighting = nil,
			OrigQuality = nil,
			FreeCamCF = nil,
			KickHooked = _F,
		}
		local N = {}
		local O = {}
		local P = {
			NoclipParts = {},
			XrayParts = {},
			HiddenMapParts = {},
			AtmosphereEffects = {},
			HiddenStorms = {},
			HiddenStormParts = {},
			HiddenCosmetics = {},
			CleanCharParts = {},
			ServerIds = {},
			NpcObjects = {},
			AreaPositions = {},
			NearbyAlerted = {},
			ESP = { Players = {}, Mobs = {}, Objects = {} },
			ActiveTween = nil,
			ChatGui = nil,
			ChatLogLines = {},
			ChatLabel = nil,
			SprintCtrl = nil,
			SprintChar = nil,
			SprintScanAt = 0,
			LastWeaponPressAt = 0,
			DialogueConn = nil,
			LastDialogue = nil,
			OrigGetMouseInvoke = nil,
			GetMouseHooked = nil,
			OrigNamecall = nil,
		}
		local function Q(R, fn, ...)
			local ok, T = _pc(fn, ...)
			if not ok and not O[R] then
				O[R] = _T
				warn("[KatalystHub:" .. J .. "] " .. _ts(R) .. ": " .. _ts(T))
			end
			return ok, T
		end
		local function R(T)
			local V = N[T]
			if V then
				if _tf(V) == "RBXScriptConnection" or (type(V) == "table" and type(V.Disconnect) == "function") then
					_pc(function()
						V:Disconnect()
					end)
				end
				N[T] = nil
			end
		end
		local function T(V, W, fn)
			R(V)
			M[V] = _T
			_tks(function()
				while M[V] and not I.Unloaded do
					Q("Loop:" .. V, fn)
					_tkw(W)
				end
			end)
		end
		local function V(W)
			local p = W or H
			return p and p.Character or nil
		end
		local function W(X)
			local Y = X
			if _tf(X) == "Instance" and X:IsA("Player") then
				Y = X.Character
			elseif X == nil then
				Y = V()
			end
			if _tf(Y) ~= "Instance" then
				return nil
			end
			return Y:FindFirstChild("HumanoidRootPart") or Y:FindFirstChildWhichIsA("BasePart")
		end
		local function X(Y)
			local Z = Y
			if _tf(Y) == "Instance" and Y:IsA("Player") then
				Z = Y.Character
			elseif Y == nil then
				Z = V()
			end
			if _tf(Z) ~= "Instance" then
				return nil
			end
			return Z:FindFirstChildOfClass("Humanoid")
		end
		local function Y()
			local Z = V()
			local aa = W(Z)
			local ab = X(Z)
			return Z ~= nil and aa ~= nil and ab ~= nil and ab.Health > 0
		end
		local function Z()
			local aa = L.PlaceNames[game.PlaceId]
			if aa then
				return aa
			end
			local ok, ab = _pc(function()
				return F:GetProductInfo(game.PlaceId)
			end)
			if ok and type(ab) == "table" and type(ab.Name) == "string" then
				return ab.Name
			end
			return "Place " .. _ts(game.PlaceId)
		end
		local function aa(ab)
			if type(ab) ~= "string" or #ab == 0 then
				return nil
			end
			local ac = l:FindFirstChild("Remotes")
			if ac then
				local ad = ac:FindFirstChild(ab)
				if ad and (ad:IsA("RemoteEvent") or ad:IsA("RemoteFunction")) then
					return ad
				end
				local r = ac:FindFirstChild(ab, _T)
				if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
					return r
				end
			end
			local ad = l:FindFirstChild("Events")
			if ad then
				local r = ad:FindFirstChild(ab, _T)
				if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
					return r
				end
			end
			local ae = l:FindFirstChild(ab, _T)
			if ae and (ae:IsA("RemoteEvent") or ae:IsA("RemoteFunction")) then
				return ae
			end
			return nil
		end
		local function ab(ac, ...)
			local ad = aa(ac)
			if ad and ad:IsA("RemoteEvent") then
				Q("Remote:" .. ac, ad.FireServer, ad, ...)
				return _T
			elseif ad and ad:IsA("RemoteFunction") then
				local ae = { ... }
				local ok, ag = Q("RemoteFn:" .. ac, function()
					return ad:InvokeServer(table.unpack(ae))
				end)
				return ok, ag
			end
			return _F
		end
		local function ac(ad, ae)
			local ag = l:FindFirstChild("Remotes")
			local ah = ag and ag:FindFirstChild("Input")
			if ah and ah:IsA("RemoteEvent") then
				local ai = ae and Enum.UserInputState.Begin or Enum.UserInputState.End
				Q("Remote:Input", ah.FireServer, ah, { InputState = ai, Pressing = ae == _T, Key = ad })
				return _T
			end
			return _F
		end
		local function ad()
			if P.DialogueConn then
				return
			end
			local ae = aa("Dialogue") or aa("NpcDialogue")
			if ae and ae:IsA("RemoteEvent") and ae.OnClientEvent then
				P.DialogueConn = ae.OnClientEvent:Connect(function(ag)
					if type(ag) ~= "table" then
						return
					end
					P.LastDialogue = { npc = ag.Npc, responses = ag.rESPONSES or ag.Responses or {}, at = os.clock() }
				end)
			end
		end
		local function ae(ag)
			if _tf(ag) == "Instance" then
				local ah = ag:GetAttribute("NPCID") or ag:GetAttribute("npcId") or ag:GetAttribute("NpcName")
				if ah ~= nil then
					return ah
				end
				return ag.Name
			end
			return ag
		end
		local function ag(ah, ai)
			local aj = aa("Dialogue") or aa("NpcDialogue")
			if aj and aj:IsA("RemoteEvent") then
				Q("Remote:Dialogue", aj.FireServer, aj, { Npc = ae(ah), rESPONSE = ai })
				return _T
			end
			return _F
		end
		local function ah(ai, aj, ak)
			ad()
			local al = os.clock() + (ak or 2.5)
			repeat
				local dlg = P.LastDialogue
				if dlg and type(dlg.responses) == "table" and (os.clock() - dlg.at) <= 6 then
					for _, am in _ip(dlg.responses) do
						if type(am) == "string" then
							local an = _slw(am)
							for _, kw in _ip(aj) do
								if _sfi(an, _slw(kw), 1, _T) then
									ag(dlg.npc or ai, am)
									return am
								end
							end
						end
					end
				end
				_tkw(0.15)
			until os.clock() >= al or I.Unloaded
			return nil
		end
		local function ai(aj, ak)
			local al = aa("Events") or aa("Action") or aa("Gym")
			if al and al:IsA("RemoteEvent") then
				Q("Remote:Baller", al.FireServer, al, aj, ak, "Baller")
				return _T
			end
			return _F
		end
		local function aj()
			local ak = V()
			if not ak then
				return nil
			end
			if P.SprintCtrl and P.SprintChar == ak then
				return P.SprintCtrl
			end
			if (os.clock() - P.SprintScanAt) < 3 then
				return nil
			end
			P.SprintScanAt = os.clock()
			if type(getgc) ~= "function" then
				return nil
			end
			local al, am = _pc(getgc, _T)
			if not al or type(am) ~= "table" then
				return nil
			end
			for _, an in _ip(am) do
				if type(an) == "table" then
					local ao = _rg(an, "RequestRun")
					local aq = _rg(an, "IsRunning")
					if type(ao) == "function" and type(aq) == "function" then
						local ar = _F
						if type(debug) == "table" and type(debug.getupvalues) == "function" then
							local at, au = _pc(debug.getupvalues, ao)
							if at and type(au) == "table" then
								for _, uv in _pr(au) do
									if uv == ak then
										ar = _T
										break
									end
								end
							end
						else
							ar = _T
						end
						if ar then
							P.SprintCtrl = an
							P.SprintChar = ak
							return an
						end
					end
				end
			end
			return nil
		end
		local function ak()
			return workspace:FindFirstChild("Live")
				or workspace:FindFirstChild("Entities")
				or workspace:FindFirstChild("Mobs")
				or workspace
		end
		local function al()
			local am = W()
			local an = workspace:FindFirstChild("SpiritRealms")
			if not am or not an or not H then
				return _F
			end
			local ao = an:FindFirstChild(H.Name)
			if not ao then
				return _F
			end
			local cf = nil
			if ao:IsA("BasePart") then
				cf = ao.CFrame
			elseif ao:IsA("Model") then
				local aq = ao.PrimaryPart
					or ao:FindFirstChild("HumanoidRootPart")
					or ao:FindFirstChildWhichIsA("BasePart", _T)
				cf = aq and aq.CFrame or nil
			end
			return cf ~= nil and (cf.Position - am.Position).Magnitude < 600
		end
		local function am(an)
			local ao = W()
			if not ao then
				return nil
			end
			local aq, ar = nil, an or 300
			for _, at in _ip({ workspace:FindFirstChild("NPCs"), workspace:FindFirstChild("SpiritRealms") }) do
				if at then
					for _, au in _ip(at:GetDescendants()) do
						if
							au:IsA("Model")
							and au:FindFirstChildOfClass("Humanoid")
							and not j:GetPlayerFromCharacter(au)
						then
							local aw = au:FindFirstChildOfClass("Humanoid")
							local r = W(au)
							if aw and aw.Health > 0 and r then
								local d = (r.Position - ao.Position).Magnitude
								if d < ar then
									ar = d
									aq = au
								end
							end
						end
					end
				end
			end
			return aq
		end
		local function an(ao)
			local ok, aq = _pc(function()
				local ar = type(getrenv) == "function" and getrenv() or _G
				local at = ar and ar._G and ar._G.Data and ar._G.Data.Stats
				if at and at[ao .. "Stat"] and at[ao .. "Snf"] then
					return at[ao .. "Stat"].Value * 1000000 + at[ao .. "Snf"].Value
				end
				return nil
			end)
			return ok and aq or nil
		end
		local function ao()
			local aq = {}
			local ar = {}
			if not H then
				return aq
			end
			for _, at in _ip({ H:FindFirstChild("Backpack"), V() }) do
				if at then
					for _, au in _ip(at:GetChildren()) do
						if au:IsA("Tool") and au:GetAttribute("AbilityIcon") and not ar[au.Name] then
							ar[au.Name] = _T
							_tin(aq, au.Name)
						end
					end
				end
			end
			table.sort(aq)
			return aq
		end
		local function aq()
			local ar = V()
			local at = X(ar)
			if not ar or not at or not H then
				return
			end
			if ar:GetAttribute("WeaponOut") then
				return
			end
			if ar:FindFirstChildOfClass("Tool") then
				return
			end
			if (os.clock() - P.LastWeaponPressAt) >= 2.5 then
				P.LastWeaponPressAt = os.clock()
				ac("Sheath", _T)
				_tkd(0.15, ac, "Sheath", _F)
			end
			local au = H:FindFirstChild("Backpack")
			if not au then
				return
			end
			for _, aw in _ip(au:GetChildren()) do
				if aw:IsA("Tool") and not aw:GetAttribute("AbilityIcon") then
					_pc(function()
						at:EquipTool(aw)
					end)
					return
				end
			end
		end
		local function ar()
			aq()
			local at = V()
			local au = at and at:FindFirstChildOfClass("Tool")
			if au then
				_pc(function()
					au:Activate()
				end)
			end
			if ac(Enum.UserInputType.MouseButton1, _T) then
				_tkd(0.08, ac, Enum.UserInputType.MouseButton1, _F)
				return
			end
			local aw = aa("LightAttack") or aa("M1") or aa("Combat") or aa("Attack")
			if aw and aw:IsA("RemoteEvent") then
				Q("CombatSwing", aw.FireServer, aw)
				return
			end
			Q("VirtualSwing", function()
				D:CaptureController()
				D:Button1Down(_v2(0, 0))
				_tkw(0.02)
				D:Button1Up(_v2(0, 0))
			end)
		end
		local function at(au)
			if type(au) ~= "string" or #au == 0 or not H then
				return
			end
			local aw = V()
			local ax = X(aw)
			local ay = H:FindFirstChild("Backpack")
			local az = (aw and aw:FindFirstChild(au)) or (ay and ay:FindFirstChild(au))
			if az and az:IsA("Tool") and ax and ax.Health > 0 then
				if az.Parent ~= aw then
					_pc(function()
						ax:EquipTool(az)
					end)
				end
				_pc(function()
					az:Activate()
				end)
				return
			end
			ac(au, _T)
			_tkd(0.15, ac, au, _F)
		end
		local function au(aw)
			local ax = _ts(aw):gsub("%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x$", "")
			ax = ax:match("^(.-)_{") or ax
			ax = ax:gsub("^%s+", ""):gsub("%s+$", "")
			return ax
		end
		local function aw()
			local ax = {}
			local ay = ak()
			for _, az in _ip(ay:GetChildren()) do
				if az:IsA("Model") and az ~= V() and not j:GetPlayerFromCharacter(az) then
					local aA = az:FindFirstChildOfClass("Humanoid")
					local aB = W(az)
					if aA and aB and aA.Health > 0 then
						_tin(ax, az)
					end
				end
			end
			return ax
		end
		local function ax()
			local ay = {}
			local az = {}
			for _, m in _ip(aw()) do
				local aA = au(m.Name)
				if #aA > 0 and not ay[aA] then
					ay[aA] = _T
					_tin(az, aA)
				end
			end
			table.sort(az)
			return az
		end
		local function ay(az, aA)
			local aB = W()
			if not aB then
				return nil, math.huge
			end
			local aC = type(aA) == "table" and next(aA) ~= nil
			local aD, aE = nil, az or math.huge
			for _, m in _ip(aw()) do
				local aF = au(m.Name)
				local aG = not aC or aA[aF] == _T
				if not aG and aC then
					for aH, on in _pr(aA) do
						if on and _sfi(_slw(aF), _slw(aH), 1, _T) then
							aG = _T
							break
						end
					end
				end
				if aG then
					local r = W(m)
					if r then
						local d = (r.Position - aB.Position).Magnitude
						if d < aE then
							aE = d
							aD = m
						end
					end
				end
			end
			return aD, aE
		end
		local function az(aA, aB, aC)
			local d = aC or 4
			if aB == "Above" then
				return _cf(aA.Position + _vn(0, d, 0), aA.Position)
			elseif aB == "Below" then
				return _cf(aA.Position - _vn(0, d, 0), aA.Position)
			elseif aB == "In Front" then
				return _cf((aA.CFrame * _cf(0, 0, -d)).Position, aA.Position)
			end
			return _cf((aA.CFrame * _cf(0, 0, d)).Position, aA.Position)
		end
		local function aA()
			if P.ActiveTween then
				_pc(function()
					P.ActiveTween:Cancel()
				end)
				P.ActiveTween = nil
			end
		end
		local function aB(aC, aD, aE)
			local aF = W()
			if not aF or _tf(aC) ~= "CFrame" then
				return
			end
			if M.PXAcBypass then
				_pc(function()
					aF.AssemblyLinearVelocity = _V3.zero
				end)
			end
			if aD == "Tween" then
				aA()
				local aG = (aF.Position - aC.Position).Magnitude
				local aH = _mx(10, aE or M.PXInvasionSpeed or 140)
				if aG < 6 then
					aF.CFrame = aC
					return
				end
				local aI = _mc(aG / aH, 0.05, 12)
				local tw = u:Create(aF, _tw(aI, Enum.EasingStyle.Linear), { CFrame = aC })
				P.ActiveTween = tw
				tw:Play()
			else
				aF.CFrame = aC
			end
		end
		local function aC(aD)
			if not aD then
				return nil
			end
			if aD:IsA("BasePart") then
				return aD.CFrame
			elseif aD:IsA("Model") then
				local aE = aD.PrimaryPart
					or aD:FindFirstChild("HumanoidRootPart")
					or aD:FindFirstChildWhichIsA("BasePart", _T)
				return aE and aE.CFrame or nil
			end
			local aE = aD:FindFirstChildWhichIsA("BasePart", _T)
			return aE and aE.CFrame or nil
		end
		local function aD(aE)
			if not aE then
				return _F
			end
			local aF = aE:IsA("ProximityPrompt") and aE or aE:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if aF and type(fireproximityprompt) == "function" then
				Q("Prompt", fireproximityprompt, aF)
				return _T
			end
			local aG = aE:IsA("ClickDetector") and aE or aE:FindFirstChildWhichIsA("ClickDetector", _T)
			if aG and type(fireclickdetector) == "function" then
				Q("Click", fireclickdetector, aG)
				return _T
			end
			return _F
		end
		local function aE()
			local aF = {}
			local aG = {}
			for _, aH in _ip({ "Effects", "Bodies", "Corpses", "Live" }) do
				local aI = workspace:FindFirstChild(aH)
				if aI then
					for _, aJ in _ip(aI:GetChildren()) do
						if
							aJ:IsA("Model")
							and not aG[aJ]
							and not aJ:FindFirstChild("IllynHsnos")
							and not aJ:GetAttribute("Eating")
						then
							local aK = (aH == "Bodies" or aH == "Corpses")
							if not aK then
								local aL = aJ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if
									aL
									and (
										_sfi(_slw(aL.ActionText or ""), "eat", 1, _T)
										or _sfi(_slw(aJ.Name), "hollow", 1, _T)
										or _sfi(_slw(aJ.Name), "body", 1, _T)
										or _sfi(_slw(aJ.Name), "corpse", 1, _T)
									)
								then
									aK = _T
								end
							end
							if aK then
								aG[aJ] = _T
								_tin(aF, aJ)
							end
						end
					end
				end
			end
			return aF
		end
		local function aF(aG, aH, aI)
			local aJ = W()
			if not aJ then
				return _F
			end
			for _, aK in _ip(aE()) do
				local cf = aC(aK)
				if cf and (cf.Position - aJ.Position).Magnitude <= (aG or M.PXMobEatRange) then
					if aH == "Tween" then
						aB(cf * _cf(0, 2, 0), aH, aI)
					else
						aJ.CFrame = cf
					end
					_tkw(0.5)
					local aL = aK:FindFirstChildWhichIsA("ProximityPrompt", _T)
					if aL and type(fireproximityprompt) == "function" then
						Q("EatPrompt", fireproximityprompt, aL)
						_tkw(0.5)
						return _T
					elseif aD(aK) then
						_tkw(0.5)
						return _T
					end
				end
			end
			return _F
		end
		local function aG()
			table.clear(P.NpcObjects)
			local aH = {}
			local aI = {}
			for _, aJ in _ip({ "NPCs", "NPCS", "Npcs", "Interactables", "SpiritRealms" }) do
				local aK = workspace:FindFirstChild(aJ)
				if aK then
					local aL = (aJ == "SpiritRealms") and aK:GetDescendants() or aK:GetChildren()
					for _, aM in _ip(aL) do
						if aM:IsA("Model") or aM:IsA("BasePart") then
							if not aI[aM.Name] and aC(aM) then
								aI[aM.Name] = _T
								P.NpcObjects[aM.Name] = aM
								_tin(aH, aM.Name)
							end
						end
					end
				end
			end
			table.sort(aH)
			if #aH == 0 then
				_tin(aH, "-- None --")
			end
			return aH
		end
		local function aH()
			table.clear(P.AreaPositions)
			local aI = {}
			local aJ = {}
			for _, aK in _ip({ "Areas", "Regions", "Locations", "Places", "Spawns" }) do
				local aL = workspace:FindFirstChild(aK)
				if aL then
					for _, aM in _ip(aL:GetChildren()) do
						local cf = aC(aM)
						if cf and not aJ[aM.Name] then
							aJ[aM.Name] = _T
							P.AreaPositions[aM.Name] = cf
							_tin(aI, aM.Name)
						end
					end
				end
			end
			table.sort(aI)
			if #aI == 0 then
				_tin(aI, "-- None --")
			end
			return aI
		end
		local function aI(aJ)
			local aK = {}
			for _, aL in _ip(j:GetPlayers()) do
				if aJ or aL ~= H then
					_tin(aK, aL.Name)
				end
			end
			table.sort(aK)
			if #aK == 0 then
				_tin(aK, "-- None --")
			end
			return aK
		end
		local function aJ(aK)
			if type(aK) ~= "string" or #aK == 0 or aK == "-- None --" then
				return nil
			end
			local aL = _slw(aK)
			for _, aM in _ip(j:GetPlayers()) do
				if _slw(aM.Name) == aL or _slw(aM.DisplayName) == aL then
					return aM
				end
			end
			return nil
		end
		local function aK(aL)
			local aM = P.ESP[aL]
			if type(aM) == "table" then
				for _, aN in _pr(aM) do
					if _tf(aN) == "Instance" and aN.Parent then
						_pc(function()
							aN:Destroy()
						end)
					end
				end
				table.clear(aM)
			end
		end
		local function aL()
			local aM = {}
			for aN in string.gmatch(M.ESPWhitelist or "", "[^,]+") do
				local aO = _slw((aN:gsub("^%s+", ""):gsub("%s+$", "")))
				if #aO > 0 then
					aM[aO] = _T
				end
			end
			return aM
		end
		local function aM(aN, aO, aP, aQ, aR, aS, aT, aU)
			if not aO or not aP then
				return
			end
			local aV = P.ESP[aN]
			local aW = aQ .. "_HL"
			if aT or aU then
				local hl = aO:FindFirstChild(aW)
				if not hl then
					hl = _iw("Highlight")
					hl.Name = aW
					hl.Adornee = aO
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = aO
					_tin(aV, hl)
				end
				hl.FillColor = aR
				hl.OutlineColor = aR
				hl.FillTransparency = aT and 0.55 or 1
				hl.OutlineTransparency = aU and 0.1 or 1
			else
				local aX = aO:FindFirstChild(aW)
				if aX then
					aX:Destroy()
				end
			end
			local aX = aQ .. "_BB"
			local bb = aP:FindFirstChild(aX)
			if #aS > 0 then
				if not bb then
					bb = _iw("BillboardGui")
					bb.Name = aX
					bb.Adornee = aP
					bb.AlwaysOnTop = _T
					bb.Size = _uo(200, 40)
					bb.StudsOffset = _vn(0, 3.2, 0)
					local aY = _iw("TextLabel")
					aY.Name = "Info"
					aY.BackgroundTransparency = 1
					aY.Size = _us(1, 1)
					aY.Font = Enum.Font.RobotoMono
					aY.TextSize = 13
					aY.TextStrokeTransparency = 0.25
					aY.Parent = bb
					bb.Parent = aP
					_tin(aV, bb)
				end
				local aY = bb:FindFirstChild("Info")
				if aY and aY:IsA("TextLabel") then
					aY.TextColor3 = aR
					aY.Text = aS
				end
			elseif bb then
				bb:Destroy()
			end
		end
		local function aN()
			if not M.PlayerESPEnabled then
				return
			end
			local aO = W()
			local wl = aL()
			local aP, aQ = nil, math.huge
			if M.ESPNearestOnly and aO then
				for _, aR in _ip(j:GetPlayers()) do
					if aR ~= H then
						local r = W(aR)
						if r then
							local d = (r.Position - aO.Position).Magnitude
							if d < aQ then
								aQ = d
								aP = aR
							end
						end
					end
				end
			end
			for _, aR in _ip(j:GetPlayers()) do
				local aS = aR.Character
				local aT = W(aS)
				local aU = X(aS)
				if aS and aT then
					local aV = _T
					if aR == H and not M.ShowLocalESP then
						aV = _F
					elseif M.ESPTargetOnly and M.ESPTargetPlayer ~= "-- None --" and aR.Name ~= M.ESPTargetPlayer then
						aV = _F
					elseif M.ESPNearestOnly and aR ~= aP then
						aV = _F
					end
					local aW = aO and (aT.Position - aO.Position).Magnitude or 0
					if aW > M.ESPDist then
						aV = _F
					end
					if aV then
						local aX = M.PlayerESPColor
						if wl[_slw(aR.Name)] or wl[_slw(aR.DisplayName)] then
							aX = _cr(255, 220, 70)
						end
						local aY = {}
						if M.ESPShowName then
							_tin(aY, aR.DisplayName)
						end
						if M.ESPShowHP and aU then
							_tin(aY, _sf("[%d/%d]", _mf(aU.Health), _mf(_mx(1, aU.MaxHealth))))
						end
						if M.ESPShowDist then
							_tin(aY, _sf("%.0fm", aW))
						end
						if M.ESPShowWeapon then
							local aZ = aS:FindFirstChildOfClass("Tool")
							if aZ then
								_tin(aY, "(" .. aZ.Name .. ")")
							end
						end
						aM("Players", aS, aT, "_KH_PX_P", aX, _tcc(aY, " "), M.ESPChams, M.ESPBoxes)
					else
						local aX = aS:FindFirstChild("_KH_PX_P_HL")
						if aX then
							aX:Destroy()
						end
						local aY = aT:FindFirstChild("_KH_PX_P_BB")
						if aY then
							aY:Destroy()
						end
					end
				end
			end
		end
		local function aO()
			if not M.PXMobESP then
				return
			end
			local aP = W()
			for _, aQ in _ip(aw()) do
				local aR = W(aQ)
				local aS = X(aQ)
				if aR and aS then
					local aT = aP and (aR.Position - aP.Position).Magnitude or 0
					if aT <= M.PXMobESPMaxDist then
						local aU = au(aQ.Name)
						if M.PXMobESPDistance then
							aU = _sf("%s [%d/%d] %.0fm", aU, _mf(aS.Health), _mf(_mx(1, aS.MaxHealth)), aT)
						end
						aM(
							"Mobs",
							aQ,
							aR,
							"_KH_PX_M",
							M.PXMobESPColor,
							aU,
							M.PXMobESPChams or M.PXMobESPGlow,
							M.PXMobESPBoxes
						)
					else
						local aU = aQ:FindFirstChild("_KH_PX_M_HL")
						if aU then
							aU:Destroy()
						end
						local aV = aR:FindFirstChild("_KH_PX_M_BB")
						if aV then
							aV:Destroy()
						end
					end
				end
			end
		end
		local function aP(aQ)
			local aR = _tn(aQ:GetAttribute("Itemcount")) or 0
			local aS, aT, aU = _F, _F, _F
			local aV = nil
			for i = 1, aR do
				local aW = aQ:GetAttribute("Item" .. _ts(i))
				local aX = aQ:GetAttribute("Rarity" .. _ts(i))
				if type(aW) == "string" then
					local aY = _slw(aW)
					if _sfi(aY, "product", 1, _T) or _sfi(aY, "essence", 1, _T) then
						aS = _T
						aV = aV or aW
					end
					if aX == "Legendary" then
						aT = _T
						aV = aV or aW
					elseif aX == "Godly" then
						aU = _T
						aV = aW
					end
				end
			end
			local aW = _slw(aQ.Name)
			if not aT and _sfi(aW, "legendary", 1, _T) then
				aT = _T
			end
			if not aU and _sfi(aW, "godly", 1, _T) then
				aU = _T
			end
			if not aS and _sfi(aW, "product", 1, _T) then
				aS = _T
			end
			return aS, aT, aU, aV
		end
		local function aQ()
			if not M.PXObjESP then
				return
			end
			local aR = W()
			for _, aS in _ip({ "Effects", "RewardBoxes", "Chests", "Drops", "Items", "Orbs" }) do
				local aT = workspace:FindFirstChild(aS)
				if aT then
					for _, aU in _ip(aT:GetChildren()) do
						local aV = (aS ~= "Effects")
							or (_ssb(aU.Name, 1, 10) == "RewardBox_")
							or (aU:IsA("Model") and aU:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil)
						if aV then
							local cf = aC(aU)
							local aW = aU:IsA("BasePart") and aU or aU:FindFirstChildWhichIsA("BasePart", _T)
							if cf and aW then
								local aX = aR and (cf.Position - aR.Position).Magnitude or 0
								local aY, aZ, a0, a1 = aP(aU)
								local a2 = _T
								if M.PXObjESPBoxLegendary or M.PXObjESPBoxGodly or M.PXObjESPBoxProduct then
									a2 = (M.PXObjESPBoxLegendary and aZ)
										or (M.PXObjESPBoxGodly and a0)
										or (M.PXObjESPBoxProduct and aY)
								end
								if aX <= M.PXObjESPMaxDist and a2 then
									local a3 = a0 and _cr(255, 85, 220) or (
											aZ and _cr(255, 200, 60) or _cr(100, 235, 195)
										)
									local a4 = {}
									if M.PXObjESPName then
										_tin(a4, a1 or aU.Name)
									end
									if M.PXObjESPDistance then
										_tin(a4, _sf("%.0fm", aX))
									end
									aM("Objects", aU, aW, "_KH_PX_O", a3, _tcc(a4, " "), _F, M.PXObjESPBoxes)
								else
									local a3 = aU:FindFirstChild("_KH_PX_O_HL")
									if a3 then
										a3:Destroy()
									end
									local a4 = aW:FindFirstChild("_KH_PX_O_BB")
									if a4 then
										a4:Destroy()
									end
								end
							end
						end
					end
				end
			end
		end
		local function aR()
			M.PXFly = _F
			R("FlyLoop")
			local aS = W()
			if aS then
				local bv = aS:FindFirstChild("_KH_PX_FlyBV")
				if bv then
					bv:Destroy()
				end
				local bg = aS:FindFirstChild("_KH_PX_FlyBG")
				if bg then
					bg:Destroy()
				end
			end
			local aT = X()
			if aT then
				aT.PlatformStand = _F
			end
		end
		local function aS()
			M.PXFreecam = _F
			R("FreecamLoop")
			M.FreeCamCF = nil
			local aT = workspace.CurrentCamera
			local aU = X()
			if aT then
				aT.CameraType = Enum.CameraType.Custom
				if aU then
					aT.CameraSubject = aU
				end
			end
			local aV = W()
			if aV then
				aV.Anchored = _F
			end
		end
		local function aT(aU)
			for aV, aW in _pr(aU) do
				if _tf(aV) == "Instance" and aV.Parent and aV:IsA("BasePart") then
					_pc(function()
						aV.LocalTransparencyModifier = aW
					end)
				end
			end
			table.clear(aU)
		end
		local function aU()
			for aV, aW in _pr(P.NoclipParts) do
				if _tf(aV) == "Instance" and aV.Parent and aV:IsA("BasePart") then
					_pc(function()
						aV.CanCollide = aW
					end)
				end
			end
			table.clear(P.NoclipParts)
		end
		local function aV()
			if M.OrigLighting then
				A.Brightness = M.OrigLighting.Brightness
				A.FogStart = M.OrigLighting.FogStart
				A.FogEnd = M.OrigLighting.FogEnd
				A.ClockTime = M.OrigLighting.ClockTime
				A.Ambient = M.OrigLighting.Ambient
				A.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
				A.GlobalShadows = M.OrigLighting.GlobalShadows
			end
			for fx, aW in _pr(P.AtmosphereEffects) do
				if _tf(fx) == "Instance" and fx.Parent then
					_pc(function()
						if fx:IsA("Atmosphere") then
							fx.Density = aW
						else
							fx.Enabled = aW
						end
					end)
				end
			end
			table.clear(P.AtmosphereEffects)
		end
		local function aW(aX)
			local aY = V()
			if not aY then
				return
			end
			local aZ = aX == "Black" and _cn(0, 0, 0) or _cn(1, 1, 1)
			for _, a0 in _ip(aY:GetDescendants()) do
				if a0:IsA("BasePart") then
					if P.CleanCharParts[a0] == nil then
						P.CleanCharParts[a0] = { Color = a0.Color, Material = a0.Material }
					end
					a0.Color = aZ
					a0.Material = Enum.Material.SmoothPlastic
				end
			end
		end
		local function aX()
			for aY, aZ in _pr(P.CleanCharParts) do
				if _tf(aY) == "Instance" and aY.Parent and aY:IsA("BasePart") then
					_pc(function()
						aY.Color = aZ.Color
						aY.Material = aZ.Material
					end)
				end
			end
			table.clear(P.CleanCharParts)
		end
		local function aY(aZ, a0)
			local a1 = V()
			if not a1 then
				return
			end
			local a2 = _slw(aZ)
			for _, a3 in _ip(a1:GetDescendants()) do
				if _sfi(_slw(a3.Name), a2, 1, _T) then
					if a3:IsA("BasePart") or a3:IsA("Decal") then
						if a0 then
							if P.HiddenCosmetics[a3] == nil then
								P.HiddenCosmetics[a3] = a3.Transparency
							end
							a3.Transparency = 1
						elseif P.HiddenCosmetics[a3] ~= nil then
							a3.Transparency = P.HiddenCosmetics[a3]
							P.HiddenCosmetics[a3] = nil
						end
					elseif a3:IsA("ParticleEmitter") or a3:IsA("Beam") or a3:IsA("Trail") then
						if a0 then
							if P.HiddenCosmetics[a3] == nil then
								P.HiddenCosmetics[a3] = a3.Enabled
							end
							a3.Enabled = _F
						elseif P.HiddenCosmetics[a3] ~= nil then
							a3.Enabled = P.HiddenCosmetics[a3]
							P.HiddenCosmetics[a3] = nil
						end
					end
				end
			end
		end
		local function aZ(a0)
			local a1 = (a0 == "Smallest") and "Asc" or "Desc"
			local a2 = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				a1
			)
			local ok, a3 = _pc(game.HttpGet, game, a2)
			if not ok or type(a3) ~= "string" then
				I:Notify({ Title = "Server Hop", Description = "HTTP request failed", Time = 4 })
				return
			end
			local a4, a5 = _pc(C.JSONDecode, C, a3)
			local a6 = a4 and type(a5) == "table" and a5.data or {}
			local a7 = {}
			for _, a8 in _ip(a6) do
				if
					type(a8) == "table"
					and a8.id
					and a8.id ~= game.JobId
					and (a8.playing or 0) < (a8.maxPlayers or 100)
				then
					_tin(a7, a8)
				end
			end
			if #a7 == 0 then
				I:Notify({ Title = "Server Hop", Description = "No other server found", Time = 4 })
				return
			end
			local a8 = a7[1]
			if a0 == "Random" then
				a8 = a7[math.random(1, #a7)]
			elseif a0 == "Lowest Ping" then
				table.sort(a7, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
				a8 = a7[1]
			elseif a0 == "Smallest" then
				table.sort(a7, function(a, b)
					return (a.playing or 0) < (b.playing or 0)
				end)
				a8 = a7[1]
			elseif a0 == "Fullest" then
				table.sort(a7, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
				a8 = a7[1]
			end
			I:Notify({
				Title = "Server Hop",
				Description = _sf("Hopping to a server with %d players", a8.playing or 0),
				Time = 3,
			})
			B:TeleportToPlaceInstance(game.PlaceId, a8.id, H)
		end
		local function a0()
			table.clear(P.ServerIds)
			local a1 = {}
			local a2 = _sf("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100", game.PlaceId)
			local ok, a3 = _pc(game.HttpGet, game, a2)
			if ok and type(a3) == "string" then
				local a4, a5 = _pc(C.JSONDecode, C, a3)
				if a4 and type(a5) == "table" and type(a5.data) == "table" then
					for a6, a7 in _ip(a5.data) do
						if type(a7) == "table" and a7.id then
							local a8 = a7.ping and (_ts(a7.ping) .. " ms") or ""
							local a9 = _sf("#%d  %d/%d players  %s", a6, a7.playing or 0, a7.maxPlayers or 0, a8)
							_tin(a1, a9)
							P.ServerIds[a9] = a7.id
						end
					end
				end
			end
			if #a1 == 0 then
				_tin(a1, "No other servers")
			end
			return a1
		end
		local function a1(a2)
			_tin(P.ChatLogLines, a2)
			if #P.ChatLogLines > 40 then
				_trm(P.ChatLogLines, 1)
			end
			if P.ChatLabel and P.ChatLabel.Parent then
				P.ChatLabel.Text = _tcc(P.ChatLogLines, "\n")
			end
		end
		local function a2(a3)
			if a3 then
				if not P.ChatGui or not P.ChatGui.Parent then
					local a4 = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
					local a5 = _iw("ScreenGui")
					a5.Name = "_KH_PeroxideChatLog"
					a5.ResetOnSpawn = _F
					a5.Parent = a4
					local a6 = _iw("Frame")
					a6.Size = _uo(360, 190)
					a6.Position = _un(0, 16, 1, -210)
					a6.BackgroundColor3 = _cr(18, 18, 24)
					a6.BackgroundTransparency = 0.2
					a6.Parent = a5
					_iw("UICorner", a6).CornerRadius = UDim.new(0, 8)
					local a7 = _iw("TextLabel")
					a7.Size = _un(1, -16, 1, -16)
					a7.Position = _uo(8, 8)
					a7.BackgroundTransparency = 1
					a7.TextXAlignment = Enum.TextXAlignment.Left
					a7.TextYAlignment = Enum.TextYAlignment.Bottom
					a7.TextWrapped = _T
					a7.TextColor3 = _cr(230, 235, 245)
					a7.Font = Enum.Font.RobotoMono
					a7.TextSize = 12
					a7.Text = _tcc(P.ChatLogLines, "\n")
					a7.Parent = a6
					P.ChatGui = a5
					P.ChatLabel = a7
				end
				R("ChatLogger")
				if G and G.MessageReceived then
					N.ChatLogger = G.MessageReceived:Connect(function(a4)
						local a5 = a4.TextSource and a4.TextSource.Name or "System"
						a1(_sf("[%s]: %s", a5, _ts(a4.Text or "")))
					end)
				end
			else
				R("ChatLogger")
				if P.ChatGui then
					_pc(function()
						P.ChatGui:Destroy()
					end)
					P.ChatGui = nil
					P.ChatLabel = nil
				end
			end
		end
		local function a3()
			if P.GetMouseHooked and P.OrigGetMouseInvoke then
				local a4 = P.GetMouseHooked
				_pc(function()
					a4.OnClientInvoke = P.OrigGetMouseInvoke
				end)
			end
			P.GetMouseHooked = nil
		end
		local function a4()
			for k, v in _pr(M) do
				if type(v) == "boolean" then
					M[k] = _F
				end
			end
			for a5 in _pr(N) do
				R(a5)
			end
			if P.DialogueConn then
				_pc(function()
					P.DialogueConn:Disconnect()
				end)
				P.DialogueConn = nil
			end
			_pc(o.UnbindFromRenderStep, o, "KH_BLFov")
			a3()
			aA()
			aR()
			aS()
			aU()
			aT(P.XrayParts)
			aT(P.HiddenMapParts)
			for a5, a6 in _pr(P.HiddenStormParts) do
				if _tf(a5) == "Instance" and a5.Parent then
					a5.Transparency = a6
					_pc(a5.SetAttribute, a5, "_ztrans", nil)
				end
			end
			table.clear(P.HiddenStormParts)
			aV()
			aX()
			a2(_F)
			aK("Players")
			aK("Mobs")
			aK("Objects")
			local a5 = X()
			if a5 then
				a5.WalkSpeed = M.OrigWalkSpeed or 16
				a5.PlatformStand = _F
			end
			local a6 = workspace.CurrentCamera
			if a6 and M.OrigFOV then
				a6.FieldOfView = M.OrigFOV
			end
			if H then
				if M.OrigMaxZoom then
					H.CameraMaxZoomDistance = M.OrigMaxZoom
				end
				if M.OrigMinZoom then
					H.CameraMinZoomDistance = M.OrigMinZoom
				end
				if M.OrigCameraMode then
					H.CameraMode = M.OrigCameraMode
				end
			end
			if M.OrigQuality then
				_pc(function()
					settings().Rendering.QualityLevel = M.OrigQuality
				end)
			end
		end
		local a5 = I:CreateWindow({
			Title = "KATALYST",
			SubTitle = "PEROXIDE [HALLOWEEN]",
			ConfigFolder = "KatalystHub_" .. J,
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		a5:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Combat: Kill Aura, Auto Skills, Skill Aimbot, Auto Eat & Anticheat Bypass",
				"Farms: Mob Farm, World Bosses, Invasions, Shikai/Mastery, Urahara, Gym & Soul Gourds",
				"Travel, Player/Mob/Object ESP, World Visuals, Cosmetics & Server Browser",
			},
		})
		local a6 = a5:AddCategory("Combat & Farms")
		local a7 = a6:AddTab("Combat", "swords")
		local a8 = a6:AddTab("Farms", "target")
		local a9 = a6:AddTab("Quests & Misc Farms", "scroll")
		local a_ = a5:AddCategory("Player & Travel")
		local ba = a_:AddTab("Movement", "wind")
		local bc = a_:AddTab("Travel & Players", "map-pin")
		local bd = a5:AddCategory("Visuals")
		local be = bd:AddTab("ESP", "eye")
		local bf = bd:AddTab("World & Cosmetics", "sparkles")
		local bh = a5:AddCategory("Misc")
		local bi = bh:AddTab("Utility & Server", "server")
		do
			local bj = a7:AddGroupbox("Kill Aura & Skills", "swords")
			local bk = bj:AddToggle("PXKillAura", {
				Text = "Kill Aura",
				Description = "Hits the mobs around you",
				Default = _F,
				Callback = function(bl)
					if bl then
						T("PXKillAura", 0.1, function()
							if not Y() then
								return
							end
							local bm = W()
							local bo = ay(M.PXKillAuraRange)
							if bo and bm then
								local bq = W(bo)
								if bq then
									local br = bq.Position
									bm.CFrame = _CF.lookAt(bm.Position, _vn(br.X, bm.Position.Y, br.Z))
									ar()
								end
							end
						end)
					else
						M.PXKillAura = _F
						R("PXKillAura")
						ac(Enum.UserInputType.MouseButton1, _F)
					end
				end,
			})
			I:BindKeybind(bk, { Default = Enum.KeyCode.K, Mode = "Toggle" })
			bj:AddSlider("PXKillAuraRange", {
				Text = "Kill Aura Range",
				Description = "How close a mob must be",
				Default = 18,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Suffix = "m",
				Callback = function(v)
					M.PXKillAuraRange = _tn(v) or 18
				end,
			})
			bj:AddToggle("PXAutoSkills", {
				Text = "Use Skills",
				Description = "Uses your skills on their own",
				Default = _F,
				Callback = function(bl)
					if bl then
						T("PXAutoSkills", 0.2, function()
							if os.clock() < M.NextSkillAt or not Y() then
								return
							end
							local bm = {}
							for bo, on in _pr(M.PXAutoSkillsPick) do
								if on then
									_tin(bm, bo)
								end
							end
							if #bm == 0 then
								return
							end
							if M.PXAutoSkillsNear and not ay(M.PXAutoSkillsRange) then
								return
							end
							if M.PXAutoSkillsEquip then
								aq()
							end
							M.SkillIndex = (M.SkillIndex % #bm) + 1
							at(bm[M.SkillIndex])
							M.NextSkillAt = os.clock() + (M.PXAutoSkillsGap or 2)
						end)
					else
						M.PXAutoSkills = _F
						R("PXAutoSkills")
					end
				end,
			})
			bj:AddDropdown("PXAutoSkillsPick", {
				Text = "Skills",
				Description = "Your skills it uses while fighting",
				Values = ao(),
				Default = {},
				Multi = _T,
				Callback = function(bl)
					if type(bl) == "table" then
						M.PXAutoSkillsPick = bl
					end
				end,
			})
			bj:AddButton({
				Text = "Refresh Skills",
				Description = "Lists your skills again",
				Callback = function()
					local bl = ao()
					if I.Options.PXAutoSkillsPick and I.Options.PXAutoSkillsPick.SetValues then
						I.Options.PXAutoSkillsPick:SetValues(bl)
					end
					I:Notify({ Title = "Skills", Description = "Found " .. _ts(#bl) .. " skills", Time = 3 })
				end,
			})
			bj:AddToggle("PXAutoSkillsEquip", {
				Text = "Auto Equip",
				Description = "Draws your weapon first",
				Default = _T,
				Callback = function(v)
					M.PXAutoSkillsEquip = v
				end,
			})
			bj:AddToggle("PXAutoSkillsNear", {
				Text = "Only Near Mobs",
				Description = "Only casts when a mob is in range",
				Default = _T,
				Callback = function(v)
					M.PXAutoSkillsNear = v
				end,
			})
			bj:AddSlider("PXAutoSkillsRange", {
				Text = "Skill Range",
				Default = 45,
				Min = 10,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					M.PXAutoSkillsRange = _tn(v) or 45
				end,
			})
			bj:AddSlider("PXAutoSkillsGap", {
				Text = "Seconds Between Skills",
				Description = "Wait between skills",
				Default = 2.0,
				Min = 0.2,
				Max = 10.0,
				Decimals = 1,
				Suffix = "s",
				Callback = function(v)
					M.PXAutoSkillsGap = _tn(v) or 2.0
				end,
			})
		end
		do
			local bj = a7:AddGroupbox("Skill Aimbot", "crosshair")
			local function bk()
				local bl = workspace.CurrentCamera
				local bm = W()
				if not bl or not bm then
					return nil
				end
				local bo = q:GetMouseLocation()
				local bq, br = nil, math.huge
				local bt = M.PXSkillAimTarget
				local bu = bt == "Closest" or bt == "Mouse" or bt == "Players Only" or bt == "Players" or bt == "Both"
				local bw = bt == "Closest" or bt == "Mouse" or bt == "Mobs Only" or bt == "Mobs" or bt == "Both"
				local bx = (bt == "Mouse" or bt == "Both" or bt == "Mobs" or bt == "Players")
				if bu then
					for _, by in _ip(j:GetPlayers()) do
						if by ~= H then
							local r = W(by)
							local h = X(by)
							if r and h and h.Health > 0 then
								local vp, bz = bl:WorldToViewportPoint(r.Position)
								local bA = bx and (bz and (_v2(vp.X, vp.Y) - bo).Magnitude or math.huge)
									or (r.Position - bm.Position).Magnitude
								if (not bx or bA <= M.PXSkillAimFov) and bA < br then
									br = bA
									bq = r
								end
							end
						end
					end
				end
				if bw then
					for _, by in _ip(aw()) do
						local r = W(by)
						if r then
							local vp, bz = bl:WorldToViewportPoint(r.Position)
							local bA = bx and (bz and (_v2(vp.X, vp.Y) - bo).Magnitude or math.huge)
								or (r.Position - bm.Position).Magnitude
							if (not bx or bA <= M.PXSkillAimFov) and bA < br then
								br = bA
								bq = r
							end
						end
					end
				end
				return bq
			end
			bj:AddToggle("PXSkillAim", {
				Text = "Skill Aimbot",
				Description = "Aims Cero and your other skills",
				Default = _F,
				Callback = function(bl)
					M.PXSkillAim = bl
					R("SkillAim")
					if bl then
						local bm = l:FindFirstChild("Remotes")
						local bo = bm and bm:FindFirstChild("GetMouse")
						local bq = _rg(getfenv(0), "getcallbackvalue")
							or (type(getgenv) == "function" and _rg(getgenv(), "getcallbackvalue"))
						if bo and type(bq) == "function" then
							if not P.OrigGetMouseInvoke then
								local ok, br = _pc(bq, bo, "OnClientInvoke")
								if ok and type(br) == "function" then
									P.OrigGetMouseInvoke = br
								end
							end
							if P.OrigGetMouseInvoke then
								P.GetMouseHooked = bo
								_pc(function()
									bo.OnClientInvoke = function(...)
										local br = P.OrigGetMouseInvoke(...)
										local bt = M.PXSkillAim and bk() or nil
										if bt and type(br) == "table" then
											local bu = bt.Position
												+ (bt.AssemblyLinearVelocity * (M.PXSkillAimLead or 0.15))
											return { Position = bu, Instance = bt, Material = br.Material, Normal = br.Normal }
										end
										return br
									end
								end)
							end
						end
						N.SkillAim = o.RenderStepped:Connect(function()
							local br = workspace.CurrentCamera
							if not br then
								return
							end
							if M.PXAutoSkills or q:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local bt = bk()
								if bt then
									local bu = bt.Position + (bt.AssemblyLinearVelocity * (M.PXSkillAimLead or 0.15))
									br.CFrame = br.CFrame:Lerp(_CF.lookAt(br.CFrame.Position, bu), 0.45)
								end
							end
						end)
					else
						a3()
					end
				end,
			})
			bj:AddDropdown("PXSkillAimTarget", {
				Text = "Aim Target",
				Values = { "Closest", "Mouse", "Mobs", "Players", "Both", "Players Only", "Mobs Only" },
				Default = "Closest",
				Callback = function(v)
					M.PXSkillAimTarget = v
				end,
			})
			bj:AddSlider("PXSkillAimFov", {
				Text = "Aim Radius",
				Description = "How close to your cursor",
				Default = 180,
				Min = 30,
				Max = 600,
				Decimals = 0,
				Callback = function(v)
					M.PXSkillAimFov = _tn(v) or 180
				end,
			})
			bj:AddSlider("PXSkillAimLead", {
				Text = "Aim Lead",
				Description = "How far ahead it aims",
				Default = 0.15,
				Min = 0,
				Max = 1.0,
				Decimals = 2,
				Callback = function(v)
					M.PXSkillAimLead = _tn(v) or 0.15
				end,
			})
		end
		do
			local bj = a7:AddGroupbox("Hollow & Protections", "shield")
			bj:AddToggle("PXAutoEat", {
				Text = "Auto Eat",
				Description = "Eats Hollow bodies",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXAutoEat", 0.35, function()
							aF(M.PXMobEatRange, "Teleport", M.PXInvasionSpeed)
						end)
					else
						M.PXAutoEat = _F
						R("PXAutoEat")
					end
				end,
			})
			bj:AddSlider("PXMobEatRange", {
				Text = "Eat Range",
				Description = "How far it goes for remains",
				Default = 60,
				Min = 10,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					M.PXMobEatRange = _tn(v) or 60
				end,
			})
			bj:AddToggle("PXAcBypass", {
				Text = "Movement Anticheat Bypass",
				Description = "Clears the movement anticheat",
				Default = _F,
				Callback = function(bk)
					M.PXAcBypass = bk
					if bk then
						aj()
						I:Notify({ Title = "Bypass", Description = "Movement anticheat guard active", Time = 3 })
					end
				end,
			})
			bj:AddToggle("PXNoSlow", {
				Text = "No Slow",
				Description = "Keep moving at full speed when slowed",
				Default = _F,
				Callback = function(bk)
					M.PXNoSlow = bk
					R("NoSlow")
					if bk then
						N.NoSlow = o.Heartbeat:Connect(function(dt)
							local bl = X()
							local bm = W()
							if bl then
								local bo = M.PXWalkspeed and M.PXWalkspeedValue or 16
								if bl.WalkSpeed < 16 and bm and bl.MoveDirection.Magnitude > 0 then
									local bq = _mx(0, bo - bl.WalkSpeed) * _mn(dt or 0.016, 0.05)
									bm.CFrame = bm.CFrame + (bl.MoveDirection * bq)
								end
								if bl.WalkSpeed < 16 then
									bl.WalkSpeed = bo
								end
							end
						end)
					end
				end,
			})
		end
		do
			local bj = a8:AddGroupbox("Mob Farm", "skull")
			bj:AddLabel("Turn on Movement Anticheat Bypass before using the farms")
			bj:AddToggle("PXMobFarm", {
				Text = "Mob Farm",
				Description = "Fights the mobs you pick",
				Default = _F,
				Callback = function(bk)
					if bk then
						M.MobResting = _F
						T("PXMobFarm", 0.1, function()
							local bl = X()
							local bm = W()
							if not bl or not bm or bl.Health <= 0 then
								return
							end
							local bo = (bl.Health / _mx(1, bl.MaxHealth)) * 100
							if M.PXMobRecover then
								if bo <= M.PXMobBackOff then
									M.MobResting = _T
								elseif M.MobResting and bo >= M.PXMobResume then
									M.MobResting = _F
								end
							else
								M.MobResting = _F
							end
							if M.MobResting then
								aB(bm.CFrame + _vn(0, 60, 0), "Teleport", M.PXInvasionSpeed)
								return
							end
							if M.PXMobAutoEat and aF(M.PXMobEatRange, M.PXMob, M.PXInvasionSpeed) then
								return
							end
							local bq = ay(5000, M.PXMobPicks)
							if bq then
								local br = W(bq)
								if br then
									local bt = az(br, M.PXMobRadius, M.PXMobDistance)
									aB(bt, M.PXMob, M.PXInvasionSpeed)
									ar()
								end
							end
						end)
					else
						M.PXMobFarm = _F
						M.MobResting = _F
						aA()
						R("PXMobFarm")
					end
				end,
			})
			bj:AddDropdown("PXMobPicks", {
				Text = "Target Mobs",
				Description = "Which mobs it fights (none = any)",
				Values = ax(),
				Default = {},
				Multi = _T,
				Callback = function(bk)
					if type(bk) == "table" then
						M.PXMobPicks = bk
					end
				end,
			})
			bj:AddButton({
				Text = "Refresh Mobs",
				Description = "Lists the mobs around you",
				Callback = function()
					local bk = ax()
					if I.Options.PXMobPicks and I.Options.PXMobPicks.SetValues then
						I.Options.PXMobPicks:SetValues(bk)
					end
					I:Notify({ Title = "Mob Farm", Description = "Found " .. _ts(#bk) .. " mob types", Time = 3 })
				end,
			})
			bj:AddToggle("PXMobAutoEat", {
				Text = "Auto Eat Bodies",
				Description = "Eats remains between kills as a Hollow",
				Default = _F,
				Callback = function(v)
					M.PXMobAutoEat = v
				end,
			})
		end
		do
			local bj = a8:AddGroupbox("Mob Farm Settings", "sliders")
			bj:AddDropdown("PXMob", {
				Text = "Move Method",
				Values = { "Teleport", "Tween" },
				Default = "Teleport",
				Callback = function(v)
					M.PXMob = v
				end,
			})
			bj:AddSlider("PXInvasionSpeed", {
				Text = "Tween Speed",
				Description = "How fast the tween moves",
				Default = 140,
				Min = 30,
				Max = 400,
				Decimals = 0,
				Callback = function(v)
					M.PXInvasionSpeed = _tn(v) or 140
				end,
			})
			bj:AddDropdown("PXMobRadius", {
				Text = "Farm Position",
				Description = "Where you stand on them",
				Values = { "Behind", "Above", "Below", "In Front" },
				Default = "Behind",
				Callback = function(v)
					M.PXMobRadius = v
				end,
			})
			bj:AddSlider("PXMobDistance", {
				Text = "Distance",
				Description = "How far from them",
				Default = 4.0,
				Min = 1.0,
				Max = 20.0,
				Decimals = 1,
				Callback = function(v)
					M.PXMobDistance = _tn(v) or 4.0
				end,
			})
			bj:AddToggle("PXMobRecover", {
				Text = "Back Off When Low",
				Description = "Rests when your HP drops",
				Default = _T,
				Callback = function(v)
					M.PXMobRecover = v
				end,
			})
			bj:AddSlider("PXMobBackOff", {
				Text = "Back Off At HP",
				Description = "Stops fighting below this HP",
				Default = 20,
				Min = 0,
				Max = 90,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					M.PXMobBackOff = _tn(v) or 20
				end,
			})
			bj:AddSlider("PXMobResume", {
				Text = "Resume At HP",
				Description = "Fights again from this HP",
				Default = 65,
				Min = 10,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					M.PXMobResume = _tn(v) or 65
				end,
			})
		end
		do
			local bj = a8:AddGroupbox("World Bosses & Invasions", "crown")
			bj:AddToggle("PXAutoWorldBoss", {
				Text = "Auto World Boss",
				Description = "Fights world bosses when they're up",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXAutoWorldBoss", 0.14, function()
							if not Y() then
								return
							end
							local bl = M.PXWorldBossPicks
							local bm = {}
							local bo = _F
							for bq, on in _pr(bl) do
								if on then
									bm[bq] = _T
									bo = _T
								end
							end
							if not bo then
								for _, b in _ip(L.WorldBosses) do
									bm[b] = _T
								end
							end
							local bq = ay(M.PXWorldBossRadius, bm)
							if bq then
								local br = W(bq)
								if br then
									aB(az(br, M.PXMobRadius, M.PXMobDistance), M.PXMob, M.PXInvasionSpeed)
									ar()
								end
							end
						end)
					else
						M.PXAutoWorldBoss = _F
						aA()
						R("PXAutoWorldBoss")
					end
				end,
			})
			bj:AddDropdown("PXWorldBossPicks", {
				Text = "Bosses",
				Description = "Which bosses it fights (none = all)",
				Values = L.WorldBosses,
				Default = {},
				Multi = _T,
				Callback = function(bk)
					if type(bk) == "table" then
						M.PXWorldBossPicks = bk
					end
				end,
			})
			bj:AddSlider("PXWorldBossRadius", {
				Text = "Boss Search Radius",
				Description = "How far it looks for them",
				Default = 2000,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Callback = function(v)
					M.PXWorldBossRadius = _tn(v) or 2000
				end,
			})
			bj:AddToggle("PXAutoInvasions", {
				Text = "Auto Invasions",
				Description = "Takes Killing Spree invasions and clears them",
				Default = _F,
				Callback = function(bk)
					if type(writefile) == "function" then
						_pc(function()
							if
								type(isfolder) == "function"
								and type(makefolder) == "function"
								and not isfolder("KatalystHub/Peroxide")
							then
								makefolder("KatalystHub")
								makefolder("KatalystHub/Peroxide")
							end
							writefile("KatalystHub/Peroxide/invasion.txt", bk and "on" or "")
						end)
					end
					if bk then
						ad()
						T("PXAutoInvasions", 0.2, function()
							if not Y() then
								return
							end
							local bl = H and H:GetAttribute("Invasion") ~= nil
							local bm = ay(4000)
							if
								bm
								and (
									bl
									or not P.NpcObjects["Xavier"]
										and not P.NpcObjects["Captain Tojo"]
										and not P.NpcObjects["General Alberich"]
								)
							then
								local bo = W(bm)
								if bo then
									aB(az(bo, M.PXMobRadius, M.PXMobDistance), M.PXMob, M.PXInvasionSpeed)
									ar()
								end
								return
							end
							aG()
							local bo = _F
							for _, bq in _ip(L.InvasionNpcs) do
								local br = P.NpcObjects[bq]
								if br then
									bo = _T
									local cf = aC(br)
									if cf then
										aB(cf * _cf(0, 0, 3), M.PXMob, M.PXInvasionSpeed)
										aD(br)
										ah(br, { "killing spree", "invasion", "accept", "yes", "start" }, 1.2)
										return
									end
								end
							end
							if bm then
								local bq = W(bm)
								if bq then
									aB(az(bq, M.PXMobRadius, M.PXMobDistance), M.PXMob, M.PXInvasionSpeed)
									ar()
								end
							elseif not bo and not bl then
								return
							end
						end)
					else
						M.PXAutoInvasions = _F
						aA()
						R("PXAutoInvasions")
					end
				end,
			})
			bj:AddToggle("PXCollectOrbs", {
				Text = "Auto Collect Storm Delve Orbs",
				Description = "Grabs Storm Delve orbs",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXCollectOrbs", 0.25, function()
							local bl = W()
							if not bl then
								return
							end
							for _, bm in _ip(workspace:GetDescendants()) do
								if (bm:IsA("BasePart") or bm:IsA("Model")) and _sfi(_slw(bm.Name), "orb", 1, _T) then
									local cf = aC(bm)
									if cf then
										aB(cf, M.PXMob, M.PXInvasionSpeed)
										aD(bm)
										if type(firetouchinterest) == "function" then
											local bo = bm:IsA("BasePart") and bm
												or bm:FindFirstChildWhichIsA("BasePart", _T)
											if bo then
												_pc(firetouchinterest, bl, bo, 0)
												_pc(firetouchinterest, bl, bo, 1)
											end
										end
										return
									end
								end
							end
						end)
					else
						M.PXCollectOrbs = _F
						R("PXCollectOrbs")
					end
				end,
			})
		end
		do
			local bj = a9:AddGroupbox("Quests & Mastery", "award")
			bj:AddToggle("PXShikai", {
				Text = "Auto Unlock Shikai",
				Description = "Meditates and beats your Vessel for Shikai",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXShikai", 0.2, function()
							if not Y() then
								return
							end
							local bl = al()
							local bm = am(600) or ay(2500, { ["Vessel"] = _T, ["Inner Spirit"] = _T, ["Shikai"] = _T })
							if bm then
								local bo = W(bm)
								if bo then
									aB(az(bo, "Behind", 4), M.PXMob, M.PXInvasionSpeed)
									ar()
								end
							elseif not bl then
								ac(Enum.KeyCode.N, _T)
								_tkd(0.15, ac, Enum.KeyCode.N, _F)
								ab("Meditate")
							end
						end)
					else
						M.PXShikai = _F
						R("PXShikai")
					end
				end,
			})
			bj:AddToggle("PXAutoMastery", {
				Text = "Auto Mastery",
				Description = "Spars your inner spirit for mastery",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXAutoMastery", 0.18, function()
							if not Y() then
								return
							end
							local bl = al()
							local bm = am(600) or ay(2500)
							if bm then
								local bo = W(bm)
								if bo then
									aB(az(bo, "Behind", 4), M.PXMob, M.PXInvasionSpeed)
									ar()
								end
							elseif not bl then
								ac(Enum.KeyCode.N, _T)
								_tkd(0.15, ac, Enum.KeyCode.N, _F)
								ab("Meditate")
							end
						end)
					else
						M.PXAutoMastery = _F
						R("PXAutoMastery")
					end
				end,
			})
			bj:AddToggle("UraharaQuest", {
				Text = "Auto Urahara Quest",
				Description = "Does Urahara's quest",
				Default = _F,
				Callback = function(bk)
					if bk then
						ad()
						aG()
						if
							not P.NpcObjects["Kisuke Urahara"]
							and not P.NpcObjects["Urahara"]
							and game.PlaceId ~= 9096881148
						then
							I:Notify({
								Title = "Urahara Quest",
								Description = "Kisuke Urahara isn't in this map. He's in Karakura",
								Time = 4,
							})
						end
						T("UraharaQuest", 0.35, function()
							aG()
							local bl = P.NpcObjects["Kisuke Urahara"] or P.NpcObjects["Urahara"]
							if bl then
								local cf = aC(bl)
								if cf then
									aB(cf * _cf(0, 0, 3), M.PXMob, M.PXInvasionSpeed)
									aD(bl)
									ah(bl, { "quest", "help", "accept", "yes", "train" }, 1.2)
								end
							end
							ab("UraharaQuest")
						end)
					else
						M.UraharaQuest = _F
						R("UraharaQuest")
					end
				end,
			})
			bj:AddToggle("PXAutoGym", {
				Text = "Auto Gym",
				Description = "Start training at a gym machine, it plays the training for you",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXAutoGym", 0.2, function()
							local pg = H and H:FindFirstChild("PlayerGui")
							local bl = pg and pg:FindFirstChild("BillboardGui")
							if bl then
								for _, bm in _ip(bl:GetDescendants()) do
									if bm:IsA("TextLabel") and bm.Visible and #bm.Text == 1 then
										local bo = Enum.KeyCode[string.upper(bm.Text)]
										if bo then
											ac(bo, _T)
											_tkd(0.08, ac, bo, _F)
										end
									elseif
										(bm:IsA("TextButton") or bm:IsA("ImageButton"))
										and bm.Visible
										and type(getconnections) == "function"
									then
										local ok, bo = _pc(getconnections, bm.MouseButton1Click)
										if ok and type(bo) == "table" then
											for _, c in _ip(bo) do
												_pc(c.Fire, c)
											end
										end
									end
								end
								ai(M.GymMachine, "Gym")
								return
							end
							local bm = W()
							if not bm then
								return
							end
							local bo, bq = nil, 400
							for _, br in _ip(workspace:GetDescendants()) do
								if br:IsA("Model") or br:IsA("BasePart") then
									local bt = (
										M.GymMachine == "Nearest Machine"
										and (
											_sfi(br.Name, "Bench", 1, _T)
											or _sfi(br.Name, "Treadmill", 1, _T)
											or _sfi(br.Name, "Squat", 1, _T)
											or _sfi(br.Name, "Pullup", 1, _T)
										)
									) or _sfi(_slw(br.Name), _slw(M.GymMachine), 1, _T)
									if bt and br:FindFirstChildWhichIsA("ProximityPrompt", _T) then
										local cf = aC(br)
										if cf then
											local d = (cf.Position - bm.Position).Magnitude
											if d < bq then
												bq = d
												bo = br
											end
										end
									end
								end
							end
							if bo then
								local cf = aC(bo)
								if cf and bq > 6 then
									aB(cf * _cf(0, 2, 0), M.PXMob, M.PXInvasionSpeed)
								end
								aD(bo)
							end
						end)
					else
						M.PXAutoGym = _F
						R("PXAutoGym")
					end
				end,
			})
			bj:AddDropdown("GymMachine", {
				Text = "Gym Machine",
				Description = "Which machine",
				Values = L.GymMachines,
				Default = "Nearest Machine",
				Callback = function(v)
					M.GymMachine = v
				end,
			})
		end
		do
			local bj = a9:AddGroupbox("Utility Farms", "coins")
			bj:AddToggle("PXLostSoulFarm", {
				Text = "Lost Soul XP Farm",
				Description = "Sends lost souls on for XP",
				Default = _F,
				Callback = function(bk)
					if bk then
						local bl = workspace:FindFirstChild("Live")
						local bm = _F
						if bl then
							for _, bo in _ip(bl:GetChildren()) do
								if _ssb(bo.Name, 1, 9) == "HumanSoul" then
									bm = _T
									break
								end
							end
						end
						if not bm then
							I:Notify({
								Title = "Lost Soul Farm",
								Description = "No lost souls around right now. It sends them on as they show up",
								Time = 3,
							})
						end
						T("PXLostSoulFarm", 0.35, function()
							local bo = W()
							if not bo then
								return
							end
							local bq = workspace:FindFirstChild("Live") or ak()
							for _, br in _ip(bq:GetChildren()) do
								if _ssb(br.Name, 1, 9) == "HumanSoul" or _sfi(_slw(br.Name), "lost soul", 1, _T) then
									local bt = br:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local cf = aC(br)
									if bt and cf then
										aB(cf * _cf(0, 0, 3), M.PXMob, M.PXInvasionSpeed)
										aD(bt)
										return
									end
								end
							end
						end)
					else
						M.PXLostSoulFarm = _F
						R("PXLostSoulFarm")
					end
				end,
			})
			bj:AddToggle("PXMoneyFarm", {
				Text = "Infinite Money Farm",
				Description = "Runs delivery jobs for yen",
				Default = _F,
				Callback = function(bk)
					if bk then
						ad()
						local bl = workspace:FindFirstChild("JobBoards")
						if not bl or #bl:GetChildren() == 0 then
							I:Notify({
								Title = "Money Farm",
								Description = "No job boards in this map, so there are no deliveries to run",
								Time = 4,
							})
						end
						T("PXMoneyFarm", 0.4, function()
							local bm = workspace:FindFirstChild("JobBoards")
							if not bm then
								return
							end
							local bo = W()
							local bq, br = nil, math.huge
							for _, b in _ip(bm:GetChildren()) do
								local cf = aC(b)
								if cf then
									local d = bo and (cf.Position - bo.Position).Magnitude or 0
									if d < br then
										br = d
										bq = b
									end
								end
							end
							local cf = bq and aC(bq)
							if cf then
								aB(cf * _cf(0, 0, 3), M.PXMob, M.PXInvasionSpeed)
								aD(bq)
								ah(bq, { "deliver", "job", "accept", "yes" }, 1.2)
							end
						end)
					else
						M.PXMoneyFarm = _F
						R("PXMoneyFarm")
					end
				end,
			})
			bj:AddButton({
				Text = "Nearest Job Board",
				Description = "Takes you to the closest board",
				Callback = function()
					local bk = W()
					local bl = workspace:FindFirstChild("JobBoards")
					if not bk or not bl then
						I:Notify({ Title = "Job Boards", Description = "No job boards in this map", Time = 3 })
						return
					end
					local bm, bo = nil, math.huge
					for _, bq in _ip(bl:GetChildren()) do
						local cf = aC(bq)
						if cf then
							local d = (cf.Position - bk.Position).Magnitude
							if d < bo then
								bo = d
								bm = cf
							end
						end
					end
					if bm then
						aB(bm * _cf(0, 2, 3), "Teleport", M.PXInvasionSpeed)
					end
				end,
			})
			bj:AddToggle("PXDebtCollector", {
				Text = "Debt Collector",
				Description = "Picks up dropped money",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXDebtCollector", 0.25, function()
							local bl = W()
							if not bl then
								return
							end
							for _, bm in _ip({ "Drops", "Money", "Yen", "Items" }) do
								local bo = workspace:FindFirstChild(bm)
								if bo then
									for _, bq in _ip(bo:GetChildren()) do
										local cf = aC(bq)
										if cf then
											aB(cf, M.PXMob, M.PXInvasionSpeed)
											aD(bq)
											return
										end
									end
								end
							end
						end)
					else
						M.PXDebtCollector = _F
						R("PXDebtCollector")
					end
				end,
			})
			bj:AddToggle("RomanianSteal", {
				Text = "Romanian Item Steal",
				Description = "Grabs nearby dropped chests and items",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("RomanianSteal", 0.25, function()
							local bl = W()
							if not bl then
								return
							end
							for _, bm in _ip({ "RewardBoxes", "Chests", "Drops", "Items" }) do
								local bo = workspace:FindFirstChild(bm)
								if bo then
									for _, bq in _ip(bo:GetChildren()) do
										local cf = aC(bq)
										if cf and (cf.Position - bl.Position).Magnitude <= 350 then
											aB(cf * _cf(0, 2, 0), M.PXMob, M.PXInvasionSpeed)
											aD(bq)
											return
										end
									end
								end
							end
						end)
					else
						M.RomanianSteal = _F
						R("RomanianSteal")
					end
				end,
			})
			bj:AddToggle("PXSoulGourd", {
				Text = "Auto Soul Gourd",
				Description = "Gets and uses Soul Gourds",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXSoulGourd", 0.5, function()
							local bl = V()
							local bm = X(bl)
							local bp = H and H:FindFirstChild("Backpack")
							if bp and bm then
								for _, bo in _ip(bp:GetChildren()) do
									if bo:IsA("Tool") and _sfi(_slw(bo.Name), "gourd", 1, _T) then
										_pc(function()
											bm:EquipTool(bo)
										end)
										_pc(function()
											bo:Activate()
										end)
										break
									end
								end
							end
							ab("UseSoulGourd", M.PXSoulGourdStat)
						end)
					else
						M.PXSoulGourd = _F
						R("PXSoulGourd")
					end
				end,
			})
			bj:AddDropdown("PXSoulGourdStat", {
				Text = "Soul Gourd Stat",
				Description = "The stat the gourds raise",
				Values = L.SoulGourdStats,
				Default = "Strength",
				Callback = function(v)
					M.PXSoulGourdStat = v
				end,
			})
		end
		do
			local bj = ba:AddGroupbox("Movement", "gauge")
			bj:AddToggle("PXWalkspeed", {
				Text = "Walkspeed",
				Description = "Walks faster",
				Default = _F,
				Callback = function(bk)
					M.PXWalkspeed = bk
					R("Walkspeed")
					local bl = X()
					if bk then
						if bl and M.OrigWalkSpeed == nil then
							M.OrigWalkSpeed = bl.WalkSpeed
						end
						N.Walkspeed = o.Heartbeat:Connect(function()
							local h = X()
							if h then
								h.WalkSpeed = M.PXWalkspeedValue
							end
						end)
					else
						if bl then
							bl.WalkSpeed = M.OrigWalkSpeed or 16
						end
					end
				end,
			})
			bj:AddSlider("PXWalkspeedValue", {
				Text = "WalkSpeed",
				Description = "How fast you walk",
				Default = 45,
				Min = 16,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					M.PXWalkspeedValue = _tn(v) or 45
				end,
			})
			bj:AddToggle("PXAutoSprint", {
				Text = "Auto Sprint",
				Description = "Sprints without double tapping W",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXAutoSprint", 0.15, function()
							local bl = X()
							if not bl or bl.Health <= 0 or bl.MoveDirection.Magnitude < 0.05 then
								return
							end
							local bm = aj()
							if bm and type(bm.IsRunning) == "function" and type(bm.RequestRun) == "function" then
								local ok, bo = _pc(bm.IsRunning)
								if ok and not bo then
									_pc(bm.RequestRun)
								end
							end
						end)
					else
						M.PXAutoSprint = _F
						R("PXAutoSprint")
					end
				end,
			})
			local bk = bj:AddToggle("PXFly", {
				Text = "Fly",
				Description = "Fly around the map in any direction",
				Default = _F,
				Callback = function(bl)
					if not bl then
						aR()
						return
					end
					M.PXFly = _T
					R("FlyLoop")
					N.FlyLoop = o.RenderStepped:Connect(function()
						local bm = W()
						local bo = X()
						local bq = workspace.CurrentCamera
						if not bm or not bo or not bq then
							return
						end
						bo.PlatformStand = _T
						local bv = bm:FindFirstChild("_KH_PX_FlyBV")
						if not bv then
							bv = _iw("BodyVelocity")
							bv.Name = "_KH_PX_FlyBV"
							bv.MaxForce = _vn(1e9, 1e9, 1e9)
							bv.Parent = bm
						end
						local bg = bm:FindFirstChild("_KH_PX_FlyBG")
						if not bg then
							bg = _iw("BodyGyro")
							bg.Name = "_KH_PX_FlyBG"
							bg.MaxTorque = _vn(1e9, 1e9, 1e9)
							bg.P = 1e4
							bg.Parent = bm
						end
						local br = _V3.zero
						if not q:GetFocusedTextBox() then
							if q:IsKeyDown(Enum.KeyCode.W) then
								br = br + bq.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.S) then
								br = br - bq.CFrame.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.A) then
								br = br - bq.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.D) then
								br = br + bq.CFrame.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.Space) then
								br = br + _V3.yAxis
							end
							if q:IsKeyDown(Enum.KeyCode.LeftControl) then
								br = br - _V3.yAxis
							end
						end
						bv.Velocity = (br.Magnitude > 0 and br.Unit or _V3.zero) * M.PXFlySpeed
						bg.CFrame = bq.CFrame
					end)
				end,
			})
			I:BindKeybind(bk, { Default = Enum.KeyCode.F, Mode = "Toggle" })
			bj:AddSlider("PXFlySpeed", {
				Text = "Fly Speed",
				Description = "How fast you fly",
				Default = 80,
				Min = 15,
				Max = 300,
				Decimals = 0,
				Callback = function(v)
					M.PXFlySpeed = _tn(v) or 80
				end,
			})
			bj:AddToggle("PXInfiniteJump", {
				Text = "Infinite Jump",
				Description = "Jumps again in midair",
				Default = _F,
				Callback = function(bl)
					M.PXInfiniteJump = bl
					R("InfiniteJump")
					if bl then
						N.InfiniteJump = q.JumpRequest:Connect(function()
							local bm = X()
							if bm then
								bm:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end)
					end
				end,
			})
			bj:AddToggle("PXJumpUnlock", {
				Text = "Ignore Jump Lock",
				Description = "Jump even when the game stops you",
				Default = _F,
				Callback = function(bl)
					M.PXJumpUnlock = bl
					R("JumpUnlock")
					R("JumpUnlockChar")
					if bl then
						local function bm()
							local bo = X()
							if bo then
								bo:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								bo:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
								bo:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
							end
						end
						bm()
						N.JumpUnlock = o.Heartbeat:Connect(bm)
						if H and H.CharacterAdded then
							N.JumpUnlockChar = H.CharacterAdded:Connect(function()
								_tkw(0.2)
								if M.PXJumpUnlock then
									bm()
								end
							end)
						end
					end
				end,
			})
			bj:AddToggle("PXBunnyHop", {
				Text = "Bunny Hop",
				Description = "Jump again the instant you land",
				Default = _F,
				Callback = function(bl)
					M.PXBunnyHop = bl
					R("BunnyHop")
					if bl then
						N.BunnyHop = o.Heartbeat:Connect(function()
							local bm = X()
							if bm and bm.MoveDirection.Magnitude > 0.1 and bm.FloorMaterial ~= Enum.Material.Air then
								bm:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end)
					end
				end,
			})
			bj:AddToggle("PXNoclip", {
				Text = "Noclip",
				Description = "Walks through walls",
				Default = _F,
				Callback = function(bl)
					M.PXNoclip = bl
					R("Noclip")
					if bl then
						N.Noclip = o.Stepped:Connect(function()
							local bm = V()
							if bm then
								for _, bo in _ip(bm:GetDescendants()) do
									if bo:IsA("BasePart") then
										if P.NoclipParts[bo] == nil then
											P.NoclipParts[bo] = bo.CanCollide
										end
										bo.CanCollide = _F
									end
								end
							end
						end)
					else
						aU()
					end
				end,
			})
		end
		do
			local bj = bc:AddGroupbox("World & NPC Travel", "compass")
			bj:AddDropdown("PXTravelWorld", {
				Text = "Worlds",
				Description = "Where to go",
				Values = L.TravelWorlds,
				Default = "Karakura",
				Callback = function(v)
					M.PXTravelWorld = v
				end,
			})
			bj:AddButton({
				Text = "Open Garganta / Travel",
				Description = "Opens the way there and steps in",
				Callback = function()
					ab("Garganta", M.PXTravelWorld)
					ab("Travel", M.PXTravelWorld)
					I:Notify({ Title = "Travel", Description = "Opening route to " .. _ts(M.PXTravelWorld), Time = 3 })
				end,
			})
			bj:AddDropdown("PXNpc", {
				Text = "NPCs",
				Description = "Who to go to",
				Values = aG(),
				Default = "-- None --",
				Callback = function(v)
					M.PXNpc = v
				end,
			})
			bj:AddButton({
				Text = "Teleport to NPC",
				Description = "Takes you there",
				Callback = function()
					local bk = P.NpcObjects[M.PXNpc]
					local cf = aC(bk)
					if cf then
						aB(cf * _cf(0, 2, 3), "Teleport", M.PXInvasionSpeed)
					else
						I:Notify({ Title = "NPCs", Description = "Pick an NPC or press Refresh NPCs", Time = 3 })
					end
				end,
			})
			bj:AddButton({
				Text = "Refresh NPCs",
				Description = "Lists the NPCs again",
				Callback = function()
					local bk = aG()
					if I.Options.PXNpc and I.Options.PXNpc.SetValues then
						I.Options.PXNpc:SetValues(bk)
					end
				end,
			})
			bj:AddDropdown("AreaSelect", {
				Text = "Areas",
				Description = "Lists this map's areas",
				Values = aH(),
				Default = "-- None --",
				Callback = function(v)
					M.SelectedArea = v
				end,
			})
			bj:AddButton({
				Text = "Teleport to Area",
				Description = "Takes you there",
				Callback = function()
					local cf = P.AreaPositions[M.SelectedArea]
					if cf then
						aB(cf + _vn(0, 3, 0), "Teleport", M.PXInvasionSpeed)
					else
						I:Notify({ Title = "Areas", Description = "Pick an area or press Refresh Areas", Time = 3 })
					end
				end,
			})
			bj:AddButton({
				Text = "Refresh Areas",
				Description = "Lists this map's areas",
				Callback = function()
					local bk = aH()
					if I.Options.AreaSelect and I.Options.AreaSelect.SetValues then
						I.Options.AreaSelect:SetValues(bk)
					end
				end,
			})
		end
		do
			local bj = bc:AddGroupbox("Player Actions", "users")
			bj:AddDropdown("PXTravelPlayer", {
				Text = "Player",
				Description = "Who to watch",
				Values = aI(_F),
				Default = "-- None --",
				Callback = function(v)
					M.PXTravelPlayer = v
				end,
			})
			bj:AddButton({
				Text = "Refresh Players",
				Description = "Refreshes the player list",
				Callback = function()
					local bk = aI(_F)
					if I.Options.PXTravelPlayer and I.Options.PXTravelPlayer.SetValues then
						I.Options.PXTravelPlayer:SetValues(bk)
					end
					if I.Options.ESPTargetPlayer and I.Options.ESPTargetPlayer.SetValues then
						I.Options.ESPTargetPlayer:SetValues(aI(_T))
					end
				end,
			})
			bj:AddButton({
				Text = "Teleport to Player",
				Description = "Takes you there",
				Callback = function()
					local bk = aJ(M.PXTravelPlayer)
					local bl = bk and W(bk)
					if bl then
						aB(bl.CFrame * _cf(0, 0, 4), "Teleport", M.PXInvasionSpeed)
					else
						I:Notify({ Title = "Player", Description = "Pick a player first", Time = 3 })
					end
				end,
			})
			bj:AddToggle("PXSpectate", {
				Text = "Spectate Player",
				Description = "Watches them, or comes back to you",
				Default = _F,
				Callback = function(bk)
					M.PXSpectate = bk
					R("Spectate")
					local bl = workspace.CurrentCamera
					if bk then
						local bm = aJ(M.PXTravelPlayer)
						if not bm then
							I:Notify({ Title = "Spectate", Description = "Pick a player first", Time = 3 })
							return
						end
						N.Spectate = o.RenderStepped:Connect(function()
							local c = workspace.CurrentCamera
							local bo = X(bm)
							if c and bo then
								c.CameraSubject = bo
							end
						end)
					else
						local bm = X()
						if bl and bm then
							bl.CameraSubject = bm
						end
					end
				end,
			})
		end
		do
			local bj = be:AddGroupbox("Player ESP", "users")
			bj:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PlayerESPEnabled", 0.15, aN)
					else
						M.PlayerESPEnabled = _F
						R("PlayerESPEnabled")
						aK("Players")
					end
				end,
			})
			bj:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = M.PlayerESPColor,
				Callback = function(c)
					M.PlayerESPColor = c
				end,
			})
			bj:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(v)
					M.ShowLocalESP = v
				end,
			})
			bj:AddDropdown("ESPTargetPlayer", {
				Text = "ESP Target",
				Description = "Only show ESP on this player",
				Values = aI(_T),
				Default = "-- None --",
				Callback = function(v)
					M.ESPTargetPlayer = v
				end,
			})
			bj:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(v)
					M.ESPTargetOnly = v
				end,
			})
			bj:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(v)
					M.ESPNearestOnly = v
				end,
			})
			bj:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Description = "Comma separated usernames to leave off",
				Placeholder = "name1, name2",
				Default = "",
				Callback = function(v)
					M.ESPWhitelist = v
				end,
			})
			bj:AddToggle("ESPBoxes", {
				Text = "Boxes",
				Description = "Draw boxes around players",
				Default = _T,
				Callback = function(v)
					M.ESPBoxes = v
				end,
			})
			bj:AddToggle("ESPChams", {
				Text = "Chams",
				Description = "Color players so you can see them through anything",
				Default = _F,
				Callback = function(v)
					M.ESPChams = v
				end,
			})
			bj:AddToggle("ESPShowName", {
				Text = "Show Name",
				Description = "Show each player's name above them",
				Default = _T,
				Callback = function(v)
					M.ESPShowName = v
				end,
			})
			bj:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Description = "Show how far away each player is",
				Default = _T,
				Callback = function(v)
					M.ESPShowDist = v
				end,
			})
			bj:AddToggle("ESPShowHP", {
				Text = "Show Health",
				Description = "Show how much health each player has",
				Default = _T,
				Callback = function(v)
					M.ESPShowHP = v
				end,
			})
			bj:AddToggle("ESPShowWeapon", {
				Text = "Show Weapon",
				Description = "Show what weapon each player is holding",
				Default = _T,
				Callback = function(v)
					M.ESPShowWeapon = v
				end,
			})
			bj:AddSlider("ESPDist", {
				Text = "Max Distance",
				Description = "How far ESP shows",
				Default = 5000,
				Min = 100,
				Max = 10000,
				Decimals = 0,
				Callback = function(v)
					M.ESPDist = _tn(v) or 5000
				end,
			})
		end
		do
			local bj = be:AddGroupbox("Mob & Object ESP", "radar")
			bj:AddToggle("PXMobESP", {
				Text = "Mob ESP",
				Description = "See mobs through walls",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXMobESP", 0.25, aO)
					else
						M.PXMobESP = _F
						R("PXMobESP")
						aK("Mobs")
					end
				end,
			})
			bj:AddColorPicker("PXMobESPColor", {
				Text = "Mob ESP Color",
				Default = M.PXMobESPColor,
				Callback = function(c)
					M.PXMobESPColor = c
				end,
			})
			bj:AddToggle("PXMobESPBoxes", {
				Text = "Mob Boxes",
				Description = "A box around each mob",
				Default = _T,
				Callback = function(v)
					M.PXMobESPBoxes = v
				end,
			})
			bj:AddDropdown("PXMobESPBoxType", {
				Text = "Box Style",
				Description = "Choose box rendering style",
				Values = { "Full", "Corner" },
				Default = "Full",
				Callback = function(v)
					M.PXMobESPBoxType = v
				end,
			})
			bj:AddToggle("PXMobESPGlow", {
				Text = "Box Glow",
				Description = "Add a glow around the boxes",
				Default = _F,
				Callback = function(v)
					M.PXMobESPGlow = v
				end,
			})
			bj:AddToggle("PXMobESPChams", {
				Text = "Mob Chams",
				Description = "Colours mobs through anything",
				Default = _F,
				Callback = function(v)
					M.PXMobESPChams = v
				end,
			})
			bj:AddToggle("PXMobESPDistance", {
				Text = "Show Distance",
				Description = "How far away they are",
				Default = _T,
				Callback = function(v)
					M.PXMobESPDistance = v
				end,
			})
			bj:AddSlider("PXMobESPMaxDist", {
				Text = "Mob Max Distance",
				Description = "How far ESP reaches",
				Default = 3000,
				Min = 100,
				Max = 10000,
				Decimals = 0,
				Callback = function(v)
					M.PXMobESPMaxDist = _tn(v) or 3000
				end,
			})
			bj:AddDivider()
			bj:AddToggle("PXObjESP", {
				Text = "Object ESP",
				Description = "Chests and what's in them",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("PXObjESP", 0.35, aQ)
					else
						M.PXObjESP = _F
						R("PXObjESP")
						aK("Objects")
					end
				end,
			})
			bj:AddToggle("PXObjESPName", {
				Text = "Show Object Name",
				Default = _T,
				Callback = function(v)
					M.PXObjESPName = v
				end,
			})
			bj:AddToggle("PXObjESPDistance", {
				Text = "Show Object Distance",
				Default = _T,
				Callback = function(v)
					M.PXObjESPDistance = v
				end,
			})
			bj:AddToggle("PXObjESPBoxes", {
				Text = "Object Boxes",
				Default = _T,
				Callback = function(v)
					M.PXObjESPBoxes = v
				end,
			})
			bj:AddToggle("PXObjESPBoxLegendary", {
				Text = "Only Legendary",
				Description = "Only boxes with a Legendary",
				Default = _F,
				Callback = function(v)
					M.PXObjESPBoxLegendary = v
				end,
			})
			bj:AddToggle("PXObjESPBoxGodly", {
				Text = "Only Godly",
				Description = "Only boxes with a Godly",
				Default = _F,
				Callback = function(v)
					M.PXObjESPBoxGodly = v
				end,
			})
			bj:AddToggle("PXObjESPBoxProduct", {
				Text = "Product Essence",
				Description = "Highlights Product Essence boxes",
				Default = _F,
				Callback = function(v)
					M.PXObjESPBoxProduct = v
				end,
			})
			bj:AddSlider("PXObjESPMaxDist", {
				Text = "Object Max Distance",
				Default = 4000,
				Min = 100,
				Max = 10000,
				Decimals = 0,
				Callback = function(v)
					M.PXObjESPMaxDist = _tn(v) or 4000
				end,
			})
			bj:AddSlider("PXNearbyRange", {
				Text = "Hollow Bodies Range",
				Description = "Hollow corpses you can eat",
				Default = 350,
				Min = 50,
				Max = 2000,
				Decimals = 0,
				Callback = function(v)
					M.PXNearbyRange = _tn(v) or 350
				end,
			})
		end
		do
			local bj = bf:AddGroupbox("Camera & Lighting", "sun")
			bj:AddToggle("PXFov", {
				Text = "Custom FOV",
				Description = "Widens how much you see",
				Default = _F,
				Callback = function(bk)
					M.PXFov = bk
					R("FovLoop")
					_pc(o.UnbindFromRenderStep, o, "KH_BLFov")
					local bl = workspace.CurrentCamera
					if bk then
						if bl and M.OrigFOV == nil then
							M.OrigFOV = bl.FieldOfView
						end
						o:BindToRenderStep("KH_BLFov", Enum.RenderPriority.Camera.Value + 1, function()
							local c = workspace.CurrentCamera
							if c and M.PXFov then
								c.FieldOfView = M.PXFovValue
							end
						end)
					elseif bl and M.OrigFOV then
						bl.FieldOfView = M.OrigFOV
					end
				end,
			})
			bj:AddSlider("PXFovValue", {
				Text = "FOV Value",
				Description = "How wide the view is",
				Default = 85,
				Min = 50,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					M.PXFovValue = _tn(v) or 85
				end,
			})
			bj:AddToggle("InfiniteZoom", {
				Text = "Infinite Zoom",
				Description = "Zoom out as far as you want",
				Default = _F,
				Callback = function(bk)
					M.InfiniteZoom = bk
					if H then
						if bk then
							if M.OrigMaxZoom == nil then
								M.OrigMaxZoom = H.CameraMaxZoomDistance
							end
							H.CameraMaxZoomDistance = 5000
						elseif M.OrigMaxZoom then
							H.CameraMaxZoomDistance = M.OrigMaxZoom
						end
					end
				end,
			})
			bj:AddToggle("Force3rdPerson", {
				Text = "Force 3rd Person",
				Description = "Stays zoomed out when the game forces first person",
				Default = _F,
				Callback = function(bk)
					M.Force3rdPerson = bk
					R("Force3rd")
					if H then
						if bk then
							if M.OrigCameraMode == nil then
								M.OrigCameraMode = H.CameraMode
							end
							if M.OrigMinZoom == nil then
								M.OrigMinZoom = H.CameraMinZoomDistance
							end
							N.Force3rd = o.RenderStepped:Connect(function()
								H.CameraMode = Enum.CameraMode.Classic
								H.CameraMinZoomDistance = 4
							end)
						else
							if M.OrigCameraMode then
								H.CameraMode = M.OrigCameraMode
							end
							if M.OrigMinZoom then
								H.CameraMinZoomDistance = M.OrigMinZoom
							end
						end
					end
				end,
			})
			bj:AddToggle("PXFreecam", {
				Text = "Free Cam",
				Description = "Detach and fly your camera",
				Default = _F,
				Callback = function(bk)
					if not bk then
						aS()
						return
					end
					local bl = workspace.CurrentCamera
					local bm = W()
					if not bl then
						return
					end
					M.PXFreecam = _T
					M.FreeCamCF = bl.CFrame
					if bm then
						bm.Anchored = _T
					end
					bl.CameraType = Enum.CameraType.Scriptable
					R("FreecamLoop")
					N.FreecamLoop = o.RenderStepped:Connect(function(dt)
						local c = workspace.CurrentCamera
						if not c or not M.FreeCamCF then
							return
						end
						if q:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
							local bo = q:GetMouseDelta()
							local bq = -bo.X * 0.004 * M.PXFreecamSens
							local br = -bo.Y * 0.004 * M.PXFreecamSens
							M.FreeCamCF = _cf(M.FreeCamCF.Position)
								* _ca(0, bq, 0)
								* (M.FreeCamCF - M.FreeCamCF.Position)
								* _ca(br, 0, 0)
						end
						local bo = _V3.zero
						if not q:GetFocusedTextBox() then
							if q:IsKeyDown(Enum.KeyCode.W) then
								bo = bo + M.FreeCamCF.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.S) then
								bo = bo - M.FreeCamCF.LookVector
							end
							if q:IsKeyDown(Enum.KeyCode.A) then
								bo = bo - M.FreeCamCF.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.D) then
								bo = bo + M.FreeCamCF.RightVector
							end
							if q:IsKeyDown(Enum.KeyCode.E) or q:IsKeyDown(Enum.KeyCode.Space) then
								bo = bo + _V3.yAxis
							end
							if q:IsKeyDown(Enum.KeyCode.Q) or q:IsKeyDown(Enum.KeyCode.LeftControl) then
								bo = bo - _V3.yAxis
							end
						end
						if bo.Magnitude > 0 then
							M.FreeCamCF = M.FreeCamCF + (bo.Unit * M.PXFreecamSpeed * dt)
						end
						c.CFrame = M.FreeCamCF
					end)
				end,
			})
			bj:AddSlider("PXFreecamSpeed", {
				Text = "Freecam Speed",
				Description = "How fast the camera moves",
				Default = 60,
				Min = 10,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					M.PXFreecamSpeed = _tn(v) or 60
				end,
			})
			bj:AddSlider("PXFreecamSens", {
				Text = "Freecam Sensitivity",
				Default = 0.4,
				Min = 0.1,
				Max = 2.0,
				Decimals = 2,
				Callback = function(v)
					M.PXFreecamSens = _tn(v) or 0.4
				end,
			})
			local function bk()
				if not M.OrigLighting then
					M.OrigLighting = {
						Brightness = A.Brightness,
						FogStart = A.FogStart,
						FogEnd = A.FogEnd,
						ClockTime = A.ClockTime,
						Ambient = A.Ambient,
						OutdoorAmbient = A.OutdoorAmbient,
						GlobalShadows = A.GlobalShadows,
					}
				end
			end
			local function bl()
				R("LightingLoop")
				if M.Fullbright or M.PXNoFog or M.PXForceTime or M.PXAmbient or M.PXNoShadows then
					N.LightingLoop = o.RenderStepped:Connect(function()
						if M.Fullbright then
							A.Brightness = M.PXBrightness
						end
						if M.PXNoFog then
							A.FogStart = 1e6
							A.FogEnd = 1e6
						end
						if M.PXForceTime then
							A.ClockTime = M.PXTimeHour
						end
						if M.PXAmbient then
							A.Ambient = M.PXAmbientColor
							A.OutdoorAmbient = M.PXAmbientColor
						end
						if M.PXNoShadows then
							A.GlobalShadows = _F
						end
					end)
				else
					aV()
				end
			end
			bj:AddToggle("Fullbright", {
				Text = "Fullbright",
				Description = "How bright Fullbright gets",
				Default = _F,
				Callback = function(bm)
					bk()
					M.Fullbright = bm
					if not bm and M.OrigLighting then
						A.Brightness = M.OrigLighting.Brightness
					end
					bl()
				end,
			})
			bj:AddSlider("PXBrightness", {
				Text = "Brightness",
				Default = 2.5,
				Min = 1.0,
				Max = 10.0,
				Decimals = 1,
				Callback = function(v)
					M.PXBrightness = _tn(v) or 2.5
				end,
			})
			bj:AddToggle("PXNoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(bm)
					bk()
					M.PXNoFog = bm
					if not bm and M.OrigLighting then
						A.FogStart = M.OrigLighting.FogStart
						A.FogEnd = M.OrigLighting.FogEnd
					end
					bl()
				end,
			})
			bj:AddToggle("PXNoAtmosphere", {
				Text = "No Atmosphere",
				Description = "Removes bloom, blur and sun rays",
				Default = _F,
				Callback = function(bm)
					M.PXNoAtmosphere = bm
					if bm then
						for _, fx in _ip(A:GetChildren()) do
							if fx:IsA("Atmosphere") then
								if P.AtmosphereEffects[fx] == nil then
									P.AtmosphereEffects[fx] = fx.Density
								end
								fx.Density = 0
							elseif
								fx:IsA("BloomEffect")
								or fx:IsA("BlurEffect")
								or fx:IsA("SunRaysEffect")
								or fx:IsA("DepthOfFieldEffect")
							then
								if P.AtmosphereEffects[fx] == nil then
									P.AtmosphereEffects[fx] = fx.Enabled
								end
								fx.Enabled = _F
							end
						end
					else
						for fx, bo in _pr(P.AtmosphereEffects) do
							if _tf(fx) == "Instance" and fx.Parent then
								if fx:IsA("Atmosphere") then
									fx.Density = bo
								else
									fx.Enabled = bo
								end
							end
						end
						table.clear(P.AtmosphereEffects)
					end
				end,
			})
			bj:AddToggle("PXForceTime", {
				Text = "Fixed Time Of Day",
				Description = "The hour it stays at",
				Default = _F,
				Callback = function(bm)
					bk()
					M.PXForceTime = bm
					if not bm and M.OrigLighting then
						A.ClockTime = M.OrigLighting.ClockTime
					end
					bl()
				end,
			})
			bj:AddSlider("PXTimeHour", {
				Text = "Time Hour",
				Default = 14,
				Min = 0,
				Max = 24,
				Decimals = 1,
				Callback = function(v)
					M.PXTimeHour = _tn(v) or 14
				end,
			})
			bj:AddToggle("PXAmbient", {
				Text = "World Ambient",
				Description = "The tint World Ambient uses",
				Default = _F,
				Callback = function(bm)
					bk()
					M.PXAmbient = bm
					if not bm and M.OrigLighting then
						A.Ambient = M.OrigLighting.Ambient
						A.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
					end
					bl()
				end,
			})
			bj:AddColorPicker("PXAmbientColor", {
				Text = "Ambient Colour",
				Default = M.PXAmbientColor,
				Callback = function(c)
					M.PXAmbientColor = c
				end,
			})
			bj:AddToggle("PXNoShadows", {
				Text = "Kill Shadows",
				Description = "Turns off shadows",
				Default = _F,
				Callback = function(bm)
					bk()
					M.PXNoShadows = bm
					if not bm and M.OrigLighting then
						A.GlobalShadows = M.OrigLighting.GlobalShadows
					end
					bl()
				end,
			})
			bj:AddToggle("PXXray", {
				Text = "X-Ray",
				Description = "See through map walls",
				Default = _F,
				Callback = function(bm)
					M.PXXray = bm
					if bm then
						for _, bo in _ip(workspace:GetDescendants()) do
							if bo:IsA("BasePart") and (not H.Character or not bo:IsDescendantOf(H.Character)) then
								if P.XrayParts[bo] == nil then
									P.XrayParts[bo] = bo.LocalTransparencyModifier
								end
								bo.LocalTransparencyModifier = 0.65
							end
						end
					else
						aT(P.XrayParts)
					end
				end,
			})
			bj:AddToggle("PXHideMap", {
				Text = "Hide Map",
				Description = "Makes the map invisible",
				Default = _F,
				Callback = function(bm)
					M.PXHideMap = bm
					if bm then
						for _, bo in _ip(workspace:GetDescendants()) do
							if bo:IsA("BasePart") and (not H.Character or not bo:IsDescendantOf(H.Character)) then
								if P.HiddenMapParts[bo] == nil then
									P.HiddenMapParts[bo] = bo.LocalTransparencyModifier
								end
								bo.LocalTransparencyModifier = 1
							end
						end
					else
						aT(P.HiddenMapParts)
					end
				end,
			})
			bj:AddToggle("PXPotato", {
				Text = "Potato Mode",
				Description = "Bare minimum graphics for the most FPS",
				Default = _F,
				Callback = function(bm)
					M.PXPotato = bm
					Q("PotatoMode", function()
						if bm then
							if M.OrigQuality == nil then
								M.OrigQuality = settings().Rendering.QualityLevel
							end
							settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
						elseif M.OrigQuality then
							settings().Rendering.QualityLevel = M.OrigQuality
						end
					end)
				end,
			})
			bj:AddButton({
				Text = "Nuke Effects",
				Description = "Switches off every effect right now",
				Callback = function()
					local bm = 0
					for _, bo in _ip(workspace:GetDescendants()) do
						if bo:IsA("ParticleEmitter") or bo:IsA("Trail") or bo:IsA("Beam") then
							if bo.Enabled then
								bo.Enabled = _F
								bm = bm + 1
							end
						end
					end
					I:Notify({ Title = "Effects", Description = "Disabled " .. _ts(bm) .. " effects", Time = 3 })
				end,
			})
			bj:AddButton({
				Text = "Clear Weather",
				Description = "Hides snow and sand storms",
				Callback = function()
					local bm = 0
					for _, bo in _ip({ "Snowstorms", "Sandstorms", "Weather" }) do
						local bq = workspace:FindFirstChild(bo)
						if bq then
							for _, br in _ip(bq:GetDescendants()) do
								if br:IsA("BasePart") then
									if br:GetAttribute("_ztrans") == nil then
										br:SetAttribute("_ztrans", br.Transparency)
										P.HiddenStormParts[br] = br.Transparency
									end
									br.Transparency = 1
									bm = bm + 1
								elseif br:IsA("ParticleEmitter") or br:IsA("Beam") then
									if br.Enabled then
										br.Enabled = _F
										bm = bm + 1
									end
								end
							end
						end
					end
					local bo = bm > 0 and ("Cleared " .. _ts(bm) .. " storm effects") or "No storms to hide right now"
					I:Notify({ Title = "Weather", Description = bo, Time = 3 })
				end,
			})
		end
		do
			local bj = bf:AddGroupbox("Cosmetics", "palette")
			bj:AddToggle("PXYhwachSword", {
				Text = "Yhwach Sword",
				Description = "Gives your sword Yhwach's look",
				Default = _F,
				Callback = function(bk)
					M.PXYhwachSword = bk
					ab("YhwachSword", bk)
				end,
			})
			bj:AddToggle("PXNoQuincyWings", {
				Text = "Remove Quincy Wings",
				Description = "Hides your Quincy wings",
				Default = _F,
				Callback = function(bk)
					M.PXNoQuincyWings = bk
					aY("wing", bk)
				end,
			})
			bj:AddToggle("PXNoHeart", {
				Text = "No Heart",
				Description = "Hides your heart",
				Default = _F,
				Callback = function(bk)
					M.PXNoHeart = bk
					aY("heart", bk)
				end,
			})
			bj:AddToggle("PXNoGlacierBlades", {
				Text = "No Glacier Blades",
				Description = "Hides Glacier blades",
				Default = _F,
				Callback = function(bk)
					M.PXNoGlacierBlades = bk
					aY("glacier", bk)
				end,
			})
			bj:AddToggle("PXCleanBlack", {
				Text = "Clean Black Character",
				Description = "Turns your look all black",
				Default = _F,
				Callback = function(bk)
					M.PXCleanBlack = bk
					if bk then
						M.PXCleanWhite = _F
						aW("Black")
					else
						aX()
					end
				end,
			})
			bj:AddToggle("PXCleanWhite", {
				Text = "Clean White Character",
				Description = "Turns your look all white",
				Default = _F,
				Callback = function(bk)
					M.PXCleanWhite = bk
					if bk then
						M.PXCleanBlack = _F
						aW("White")
					else
						aX()
					end
				end,
			})
			bj:AddToggle("PXFlashstepsColor", {
				Text = "Coloured Flashsteps",
				Description = "Recolours Fullbring dashes",
				Default = _F,
				Callback = function(bk)
					M.PXFlashstepsColor = bk
					if H then
						H:SetAttribute("FlashstepColor", bk and M.FlashstepColour or nil)
					end
				end,
			})
			bj:AddColorPicker("FlashstepColour", {
				Text = "Flashstep Colour",
				Default = M.FlashstepColour,
				Callback = function(c)
					M.FlashstepColour = c
					if M.PXFlashstepsColor and H then
						H:SetAttribute("FlashstepColor", c)
					end
				end,
			})
			bj:AddToggle("PXGravityDomain", {
				Text = "Gravity Domain Colour",
				Description = "Recolours Gravity Domain",
				Default = _F,
				Callback = function(bk)
					M.PXGravityDomain = bk
					if H then
						H:SetAttribute("GravityDomainColor", bk and M.GravityDomainColour or nil)
					end
				end,
			})
			bj:AddColorPicker("GravityDomainColour", {
				Text = "Domain Colour",
				Default = M.GravityDomainColour,
				Callback = function(c)
					M.GravityDomainColour = c
					if M.PXGravityDomain and H then
						H:SetAttribute("GravityDomainColor", c)
					end
				end,
			})
			bj:AddToggle("PXQuincyBow", {
				Text = "Quincy Bow Colour",
				Description = "Recolours your Quincy bow",
				Default = _F,
				Callback = function(bk)
					M.PXQuincyBow = bk
					if H then
						H:SetAttribute("QuincyBowColor", bk and M.QuincyBowColour or nil)
					end
				end,
			})
			bj:AddColorPicker("QuincyBowColour", {
				Text = "Quincy Bow Colour",
				Default = M.QuincyBowColour,
				Callback = function(c)
					M.QuincyBowColour = c
					if M.PXQuincyBow and H then
						H:SetAttribute("QuincyBowColor", c)
					end
				end,
			})
			bj:AddColorPicker("SwordColour", {
				Text = "Sword Colour",
				Default = M.SwordColour,
				Callback = function(c)
					M.SwordColour = c
					local bk = V()
					if bk then
						for _, bl in _ip(bk:GetDescendants()) do
							if
								bl:IsA("BasePart")
								and (_sfi(_slw(bl.Name), "blade", 1, _T) or _sfi(_slw(bl.Name), "sword", 1, _T))
							then
								bl.Color = c
							end
						end
					end
				end,
			})
		end
		do
			local bj = bi:AddGroupbox("Utility & Character", "sliders")
			bj:AddToggle("PXAntiAfk", {
				Text = "Anti AFK",
				Description = "Stops the idle kick",
				Default = _F,
				Callback = function(bk)
					M.PXAntiAfk = bk
					R("AntiAfk")
					if bk and H and H.Idled then
						N.AntiAfk = H.Idled:Connect(function()
							Q("AntiAfk", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			bj:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(bk)
					M.AntiKick = bk
					if bk and not M.KickHooked then
						if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
							I:Notify({ Title = "Anti Kick", Description = "Your executor can't block kicks", Time = 3 })
							return
						end
						M.KickHooked = _T
						local function bl(self, ...)
							if M.AntiKick and self == H and _ts(getnamecallmethod()):lower() == "kick" then
								I:Notify({ Title = "Anti Kick", Description = "Blocked a kick", Time = 3 })
								return
							end
							return P.OrigNamecall(self, ...)
						end
						local bm = type(newcclosure) == "function" and newcclosure(bl) or bl
						P.OrigNamecall = hookmetamethod(game, "__namecall", bm)
					end
				end,
			})
			bj:AddToggle("PXChatLogger", {
				Text = "Chat Logger",
				Description = "Shows everyone's chat in its own window",
				Default = _F,
				Callback = function(bk)
					M.PXChatLogger = bk
					a2(bk)
				end,
			})
			bj:AddToggle("NearbyAlert", {
				Text = "Nearby Alert",
				Description = "Alerts when another player gets close",
				Default = _F,
				Callback = function(bk)
					if bk then
						table.clear(P.NearbyAlerted)
						T("NearbyAlert", 0.5, function()
							local bl = W()
							if not bl then
								return
							end
							for _, bm in _ip(j:GetPlayers()) do
								if bm ~= H then
									local r = W(bm)
									if r then
										local d = (r.Position - bl.Position).Magnitude
										if d <= M.NearbyAlertRange then
											if not P.NearbyAlerted[bm] then
												P.NearbyAlerted[bm] = _T
												I:Notify({
													Title = "Nearby Alert",
													Description = _sf("%s is %.0fm away", bm.DisplayName, d),
													Time = 3,
												})
											end
										else
											P.NearbyAlerted[bm] = nil
										end
									end
								end
							end
						end)
					else
						M.NearbyAlert = _F
						R("NearbyAlert")
						table.clear(P.NearbyAlerted)
					end
				end,
			})
			bj:AddSlider("NearbyAlertRange", {
				Text = "Alert Range",
				Default = 100,
				Min = 20,
				Max = 500,
				Decimals = 0,
				Callback = function(v)
					M.NearbyAlertRange = _tn(v) or 100
				end,
			})
			bj:AddToggle("AutoSelectSlot", {
				Text = "Auto Select Slot",
				Description = "Picks this slot at the title screen",
				Default = _F,
				Callback = function(bk)
					if bk then
						T("AutoSelectSlot", 0.75, function()
							local bl = M.CharacterSlot
							if not bl or bl == "Off" then
								return
							end
							local pg = H and H:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							local bm = pg:FindFirstChild("MenuScreen") or pg:FindFirstChild("Menu")
							if not bm then
								return
							end
							local bo = nil
							for _, bq in _ip(bm:GetDescendants()) do
								if bq:IsA("TextButton") or bq:IsA("ImageButton") then
									local br = bq:GetAttribute("Slot")
									if br and _ts(br) == bl then
										bo = bq
										break
									elseif bq.Name == "Continue" and not bo then
										bo = bq
									end
								end
							end
							if bo and type(getconnections) == "function" then
								local ok, bq = _pc(getconnections, bo.MouseButton1Click)
								if ok and type(bq) == "table" then
									for _, c in _ip(bq) do
										_pc(c.Fire, c)
									end
								end
							end
						end)
					else
						M.AutoSelectSlot = _F
						R("AutoSelectSlot")
					end
				end,
			})
			bj:AddDropdown("CharacterSlot", {
				Text = "Character Slot",
				Values = L.Slots,
				Default = "Off",
				Callback = function(v)
					M.CharacterSlot = v
					M.PXSlot = v
					if type(writefile) == "function" then
						_pc(function()
							if
								type(isfolder) == "function"
								and type(makefolder) == "function"
								and not isfolder("KatalystHub/Peroxide")
							then
								makefolder("KatalystHub")
								makefolder("KatalystHub/Peroxide")
							end
							writefile("KatalystHub/Peroxide/slot.txt", v ~= "Off" and _ts(v) or "")
						end)
					end
				end,
			})
			bj:AddButton({
				Text = "Reset Stats",
				Description = "Re-orients your combat stats (¥800)",
				Callback = function()
					ab("ResetStats")
				end,
			})
		end
		do
			local bj = bi:AddGroupbox("Server & Hop", "globe")
			bj:AddToggle("PXAutoRejoin", {
				Text = "Auto Rejoin",
				Description = "Rejoins automatically if disconnected",
				Default = _F,
				Callback = function(bk)
					M.PXAutoRejoin = bk
					R("AutoRejoin")
					if bk then
						local bl = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
						local bm = bl and bl:FindFirstChild("promptOverlay")
						if bm then
							N.AutoRejoin = bm.ChildAdded:Connect(function(bo)
								if M.PXAutoRejoin and bo.Name == "ErrorPrompt" then
									_tkw(1)
									B:TeleportToPlaceInstance(game.PlaceId, game.JobId, H)
								end
							end)
						end
					end
				end,
			})
			bj:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					M.HopTo = v
				end,
			})
			bj:AddButton({
				Text = "Server Hop",
				Description = "Moves to a less full server",
				Callback = function()
					Q("ServerHop", aZ, M.HopTo)
				end,
			})
			bj:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoins this server",
				Callback = function()
					Q("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, H)
					end)
				end,
			})
			bj:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Callback = function()
					Q("RejoinSameSpot", function()
						local bk = W()
						if bk and type(writefile) == "function" then
							if
								type(isfolder) == "function"
								and type(makefolder) == "function"
								and not isfolder("KatalystHub/Peroxide")
							then
								makefolder("KatalystHub")
								makefolder("KatalystHub/Peroxide")
							end
							writefile(
								"KatalystHub/Peroxide/hop_resume.json",
								C:JSONEncode({ place = game.PlaceId, at = os.time(), cf = { bk.CFrame:GetComponents() } })
							)
						end
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, H)
					end)
				end,
			})
			bj:AddButton({
				Text = "Copy Server Link",
				Description = "Copies the server invite",
				Callback = function()
					if type(setclipboard) == "function" then
						setclipboard(
							_sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								game.JobId
							)
						)
						I:Notify({ Title = "Server", Description = "Server link copied", Time = 3 })
					end
				end,
			})
			bj:AddButton({
				Text = "Copy Job ID",
				Description = "Copies this server's Job ID",
				Callback = function()
					if type(setclipboard) == "function" then
						setclipboard(game.JobId)
						I:Notify({ Title = "Server", Description = "Job ID copied", Time = 3 })
					end
				end,
			})
			bj:AddDropdown("ServerPick", {
				Text = "Server Browser",
				Description = "Lists the servers with room",
				Values = { "-- None --" },
				Default = "-- None --",
				Callback = function(v)
					M.ServerPick = v
				end,
			})
			bj:AddButton({
				Text = "Refresh Servers",
				Description = "Lists the servers with room",
				Callback = function()
					local bk = a0()
					if I.Options.ServerPick and I.Options.ServerPick.SetValues then
						I.Options.ServerPick:SetValues(bk)
					end
					I:Notify({ Title = "Servers", Description = _ts(#bk) .. " servers found", Time = 3 })
				end,
			})
			bj:AddButton({
				Text = "Join Selected Server",
				Description = "Joins the one you picked",
				Callback = function()
					local id = P.ServerIds[M.ServerPick]
					if id then
						B:TeleportToPlaceInstance(game.PlaceId, id, H)
					else
						I:Notify({ Title = "Servers", Description = "Pick a server first", Time = 3 })
					end
				end,
			})
			bj:AddInput("JobIdInput", {
				Text = "Job ID",
				Placeholder = "Paste a server link or ID",
				Default = "",
				Callback = function(v)
					M.JobIdInput = v
				end,
			})
			bj:AddButton({
				Text = "Join Job ID",
				Description = "Joins the server you pasted",
				Callback = function()
					local bk = _ts(M.JobIdInput or "")
					local id = _smt(bk, "gameInstanceId=([%w%-]+)") or _smt(bk, "^%s*([%w%-]+)%s*$")
					if id and #id > 8 then
						B:TeleportToPlaceInstance(game.PlaceId, id, H)
					else
						I:Notify({ Title = "Servers", Description = "Paste a Job ID first", Time = 3 })
					end
				end,
			})
			bj:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(bk)
					if bk then
						local bl = os.clock()
						T("HopTimer", 1.0, function()
							if os.clock() - bl >= (M.PXKickMinutes * 60) then
								M.HopTimer = _F
								R("HopTimer")
								I:Notify({ Title = "Server", Description = "Time's up, hopping servers", Time = 3 })
								_tkw(1)
								aZ(M.HopTo)
							end
						end)
					else
						M.HopTimer = _F
						R("HopTimer")
					end
				end,
			})
			bj:AddSlider("PXKickMinutes", {
				Text = "Hop Timer Minutes",
				Description = "How long before it hops",
				Default = 30,
				Min = 1,
				Max = 180,
				Decimals = 0,
				Suffix = "m",
				Callback = function(v)
					M.PXKickMinutes = _tn(v) or 30
				end,
			})
		end
		local bj =
			{ Combat = a7, Farm = a8, Quest = a9, Movement = ba, Travel = bc, Esp = be, World = bf, Utility = bi }
		local S = { Unloaded = _F, Connections = N, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local bk = {
			safeCall = Q,
			clearConnection = R,
			startWorkerLoop = T,
			getCharacter = V,
			getRoot = W,
			getHumanoid = X,
			isPlayerAlive = Y,
			getWorldName = Z,
			findRemote = aa,
			fireRemote = ab,
			sendPeroxideInput = ac,
			sendDialogueChoice = ag,
			chooseDialogueOption = ah,
			sendBallerAction = ai,
			getSprintController = aj,
			getLiveContainer = ak,
			isInsideSpiritRealm = al,
			findSpiritOrNpcMob = am,
			getPeroxideStat = an,
			getSkillNames = ao,
			equipWeaponTool = aq,
			performAttackSwing = ar,
			castSkillByName = at,
			getMobModels = aw,
			findNearestMob = ay,
			computeFarmCFrame = az,
			moveToCFrame = aB,
			triggerPrompt = aD,
			eatNearbyBodies = aF,
			applyHighlightAndLabel = aM,
			restoreAllState = a4,
		}
		local function bl(bm, bo)
			if M[bm] ~= nil then
				return M[bm]
			end
			local bq = I and I.Flags or {}
			if bq[bm] ~= nil then
				return bq[bm]
			end
			local br = I and I.Options and I.Options[bm]
			if type(br) == "table" and br.Value ~= nil then
				return br.Value
			end
			return bo
		end
		local bm = {
			CLEAN_SLUG = J,
			GAME_ID = K,
			GAME_DATA = L,
			Library = I,
			Window = a5,
			Tabs = bj,
			S = S,
			State = M,
			Connections = N,
			Cache = P,
			Helpers = bk,
			safeCall = Q,
			getFlag = bl,
			getWorldName = Z,
			getRoot = W,
			restoreAllState = a4,
			Players = j,
			ReplicatedStorage = l,
			RunService = o,
			UserInputService = q,
			TweenService = u,
			Lighting = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			MarketplaceService = F,
			TextChatService = G,
			LocalPlayer = H,
		}
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bt = bq.Tabs or {}
					local S = bq.S
					local bu = bq.State or (S and S.State) or {}
					local bw = bq.Connections or (S and S.Connections) or {}
					local bx = bq.Cache or {}
					local by = bq.GAME_DATA or {}
					local bz = bq.Helpers or {}
					local bA = bq.safeCall
					local bB = bq.getFlag
					local bC = bq.Players
					local bD = bq.ReplicatedStorage
					local bE = bq.RunService
					local bF = bq.UserInputService
					local bG = bq.HttpService
					local bH = bq.VirtualUser
					local bI = bq.VirtualInputManager
					local bJ = bq.LocalPlayer
					local bK = bq.CombatExt or {}
					local bL = bq.HooksExt or {}
					local bM = bq.Remotes or {}
					local bN = bK.Parry or bq.Parry or {}
					bq.CombatExt = bK
					bq.HooksExt = bL
					bq.Remotes = bM
					bq.Parry = bN
					bK.Parry = bN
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
					do
						local function cc()
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, cd = _pc(gg)
								if ok and type(cd) == "table" then
									return cd
								end
							end
							return nil
						end
						local cd = cc()
						bO = function(ce)
							if type(cd) == "table" then
								local gv = _rg(cd, ce)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, ce)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local ce = bO("cloneref") or bO("clonereference")
						bP = function(cg)
							if _tf(cg) ~= "Instance" then
								return cg
							end
							if type(ce) == "function" then
								local ok, ci = _pc(ce, cg)
								if ok and _tf(ci) == "Instance" then
									return ci
								end
							end
							return cg
						end
						bQ = function(cg)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, ci = _pc(game.GetService, game, cg)
							if ok and ci ~= nil then
								return bP(ci)
							end
							return nil
						end
						b8 = bQ("Stats")
						b9 = bQ("GuiService")
						b_ = bQ("LogService")
						ca = bQ("CoreGui")
						cb = bQ("ProximityPromptService")
						bR = function()
							if type(tick) == "function" then
								return tick()
							end
							return os.clock()
						end
						bS = function()
							if b8 then
								local ok, ms = _pc(function()
									local cg = b8:FindFirstChild("Network")
									local ci = cg and cg:FindFirstChild("ServerStatsItem")
									local cj = ci and ci:FindFirstChild("Data Ping")
									if cj and type(cj.GetValue) == "function" then
										return _tn(cj:GetValue())
									end
									return nil
								end)
								if ok and type(ms) == "number" and ms >= 0 then
									return ms
								end
							end
							if bJ and type(bJ.GetNetworkPing) == "function" then
								local cg, ci = _pc(bJ.GetNetworkPing, bJ)
								if cg and type(ci) == "number" and ci >= 0 then
									return ci * 1000
								end
							end
							return 60
						end
						bT = function()
							return _mc(bS() / 1000, 0, 0.6)
						end
						bU = function(cg, ci, cj)
							if br and type(br.Notify) == "function" then
								_pc(
									br.Notify,
									br,
									{ Title = _ts(cg or "Peroxide"), Description = _ts(ci or ""), Time = _tn(cj) or 3 }
								)
							end
						end
						bV = function(cg)
							if type(cg) ~= "string" or #cg == 0 then
								return _F
							end
							local ci = br and br.Options
							local cj = br and br.Toggles
							if type(ci) == "table" and ci[cg] ~= nil then
								return _F
							end
							if type(cj) == "table" and cj[cg] ~= nil then
								return _F
							end
							return _T
						end
						b6 = bL._State
							or {
								Conns = {},
								DisabledConnections = {},
								RemoteCache = {},
								BanRemotes = {},
								HookLogs = {},
								RemoteLog = {},
								Originals = { Namecall = nil, NamecallRaw = nil, GetMouseInvoke = nil },
								Installed = {
									Namecall = _F,
									ActorBypass = _F,
									KickConnDisabled = _F,
									DialogueListener = _F,
									NotifListener = _F,
									GetMouseHooked = _F,
								},
								LastDialogue = nil,
								SprintCtrl = nil,
								SprintChar = nil,
								SprintScanAt = 0,
								CombatTables = {},
								PatchedCooldowns = {},
								LastGCScanAt = 0,
								ActorHookedChars = {},
								Scheduler = nil,
							}
						bL._State = b6
						b7 = bK._State
							or {
								Conns = {},
								ActiveTracks = {},
								EntityAnimConns = {},
								TimingLog = {},
								Holders = {},
								HoldDown = _F,
								LastHoldChangeAt = 0,
								LastWeaponPressAt = 0,
								LastParryAt = 0,
								LastBlockAt = 0,
								LastDodgeAt = 0,
								LastCounterAt = 0,
								LastDashAt = 0,
								LastReiatsuToggleAt = 0,
								IsMeditating = _F,
								IsBlocking = _F,
								LockedTarget = nil,
								LockActive = _F,
								LastM1HoldAt = 0,
								LastBypassTpAt = 0,
								AntiCheatStarting = _F,
								ErelanderConn = nil,
								ErelanderRunning = _F,
							}
						bK._State = b7
						bW = function(cg, ci, cj)
							if not cj then
								return nil
							end
							if ci ~= nil and cg[ci] then
								local ck = cg[ci]
								if
									_tf(ck) == "RBXScriptConnection"
									or (type(ck) == "table" and type(ck.Disconnect) == "function")
								then
									_pc(ck.Disconnect, ck)
								end
							end
							if ci ~= nil then
								cg[ci] = cj
							else
								_tin(cg, cj)
							end
							return cj
						end
						bX = function(cg, ci)
							local cj = cg[ci]
							if cj then
								if
									_tf(cj) == "RBXScriptConnection"
									or (type(cj) == "table" and type(cj.Disconnect) == "function")
								then
									_pc(cj.Disconnect, cj)
								end
								cg[ci] = nil
							end
						end
						bY = function(cg)
							for k, ci in _pr(cg) do
								if
									_tf(ci) == "RBXScriptConnection"
									or (type(ci) == "table" and type(ci.Disconnect) == "function")
								then
									_pc(ci.Disconnect, ci)
								end
								cg[k] = nil
							end
						end
						bZ = function()
							local cg = bO("isfolder")
							local ci = bO("makefolder")
							if type(ci) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								if type(cg) == "function" then
									if not cg("KatalystHub") then
										ci("KatalystHub")
									end
									if not cg("KatalystHub/Peroxide") then
										ci("KatalystHub/Peroxide")
									end
								else
									ci("KatalystHub")
									ci("KatalystHub/Peroxide")
								end
							end)
							return ok
						end
						b0 = function(cg)
							local ci = cg or bJ
							if _tf(ci) == "Instance" and ci:IsA("Player") then
								return ci.Character
							end
							if _tf(cg) == "Instance" and cg:IsA("Model") then
								return cg
							end
							return nil
						end
						b1 = function(cg)
							local ci = b0(cg)
							if _tf(ci) ~= "Instance" then
								return nil
							end
							return ci:FindFirstChildOfClass("Humanoid")
						end
						b2 = function(cg)
							local ci = b0(cg)
							if _tf(ci) ~= "Instance" then
								return nil
							end
							return ci:FindFirstChild("HumanoidRootPart")
								or ci.PrimaryPart
								or ci:FindFirstChildWhichIsA("BasePart")
						end
						b3 = function(cg)
							local ci = b0(cg)
							local cj = b2(ci)
							local ck = b1(ci)
							return ci ~= nil and cj ~= nil and ck ~= nil and ck.Health > 0
						end
						b4 = function()
							if not bF or type(bF.GetFocusedTextBox) ~= "function" then
								return _F
							end
							local ok, tb = _pc(bF.GetFocusedTextBox, bF)
							return ok and tb ~= nil
						end
						b5 = function(cg, ci)
							local cj = _sf("[%.2f][%s] %s", bR(), _ts(cg), _ts(ci))
							_tin(b6.HookLogs, cj)
							if #b6.HookLogs > 200 then
								_trm(b6.HookLogs, 1)
							end
						end
						local cg = {
							PXAutoParry = _F,
							PXParryMode = "Smart (Anim + Effect)",
							PXParryRange = 22,
							PXParryDelayMs = 0,
							PXParryChance = 100,
							PXAutoBlock = _F,
							PXBlockDuration = 0.25,
							PXAutoDodge = _F,
							PXDodgeKey = "Q",
							PXTimedCounter = _F,
							PXFeintDetection = _T,
							PXParryPlayers = _T,
							PXParryMobs = _T,
							PXParryDebug = _F,
							PXParryLogger = _F,
							PXAutoReiatsu = _F,
							PXReiatsuThreshold = 35,
							PXAutoWeaponDraw = _F,
							PXCombatM1Hold = _F,
							PXCombatShiftlock = _F,
							PXCombatPingComp = _T,
							PXTargetLock = _F,
							PXTargetLockMode = "Closest",
							PXTargetLockPart = "HumanoidRootPart",
							PXTargetLockRange = 120,
							PXTargetLockSmooth = 0.45,
							PXCameraLock = _F,
							PXTargetFace = _F,
							PXAutoDash = _F,
							PXDashInterval = 1.6,
							PXDashCooldownBypass = _F,
							PXNoPlatformStand = _F,
							PXCFrameBypass = _F,
							PXActorBypass = _T,
							PXAntiKickHook = _T,
							PXRemotesSpyLog = _F,
						}
						for k, v in _pr(cg) do
							if bu[k] == nil then
								bu[k] = v
							end
						end
					end
					do
						function bL.createModuleLoader(cc)
							local cd = {}
							local ce = {}
							local cg = {}
							local ci = {}
							local function cj(ck, fn)
								if cg[ck] ~= nil then
									return _F
								end
								cg[ck] = fn
								return _T
							end
							local function ck(cm)
								local cn = ci[cm]
								if cn ~= nil then
									if cn == cd or cn == ce then
										return nil
									end
									return cn
								end
								local co = cg[cm]
								if not co then
									if type(cc) == "function" then
										return cc(cm)
									end
									local cp = type(cm) == "string" and ('"' .. cm .. '"') or _ts(cm)
									error("Tried to require " .. cp .. ", but no such module has been registered")
								end
								ci[cm] = cd
								local cp = co(ck, ci, cj, cg)
								ci[cm] = cp ~= nil and cp or ce
								return cp
							end
							return ck, ci, cj, cg
						end
						function bL.createIdentityRequire(cc)
							local cd = bO("setthreadidentity") or bO("set_thread_identity")
							local ce = bO("getthreadidentity") or bO("getidentity")
							local cg = cc or _rg(_G, "require")
							local ci = 8
							if type(ce) == "function" then
								local cj, ck = _pc(ce)
								if cj and type(ck) == "number" then
									ci = ck
								end
							end
							local function cj(ck)
								if _tf(ck) == "Instance" then
									return ck
								end
								local cm = game
								for cn in string.gmatch(_ts(ck), "[^%.%/]+") do
									if not cm then
										break
									end
									cm = cm:FindFirstChild(cn)
								end
								return cm
							end
							local function ck(...)
								local cm = table.pack(...)
								local cn = {}
								local co = _F
								_tks(function()
									if type(cd) == "function" then
										_pc(cd, 8)
									end
									for i = 1, cm.n do
										local cp = cj(cm[i])
										if cp and type(cg) == "function" then
											local cq, cr = _pc(cg, cp)
											if cq then
												cn[i] = cr
											end
										end
									end
									co = _T
								end)
								local cp = os.clock() + 15
								while not co and os.clock() < cp do
									_tkw()
								end
								return table.unpack(cn, 1, cm.n)
							end
							local function cm(fn)
								return function(...)
									_tks(function(...)
										if type(cd) == "function" then
											_pc(cd, ci)
										end
										fn(...)
									end, ...)
								end
							end
							return { require = ck, callback = cm, resolve = cj }
						end
						function bL.createScheduler()
							local cc = { jobs = {} }
							function cc.every(cd, ce, fn, cg)
								if type(cd) ~= "string" or type(fn) ~= "function" then
									return
								end
								cc.jobs[cd] =
									{ every = _tn(ce) or 0, due = os.clock() + (_tn(cg) or 0), fn = fn, busy = _F, warned = _F }
							end
							function cc.stop(cd)
								cc.jobs[cd] = nil
							end
							function cc.has(cd)
								return cc.jobs[cd] ~= nil
							end
							function cc.step(dt)
								local cd = os.clock()
								for ce, cg in _pr(cc.jobs) do
									if cg and cg.due <= cd and not cg.busy then
										cg.due = cd + cg.every
										cg.busy = _T
										local ok, ci = _pc(cg.fn, dt)
										cg.busy = _F
										if not ok and not cg.warned then
											cg.warned = _T
											warn("[KatalystHub:Peroxide:Scheduler] " .. _ts(ce) .. ": " .. _ts(ci))
										end
									end
								end
							end
							function cc.shutdown()
								table.clear(cc.jobs)
							end
							return cc
						end
						b6.Scheduler = b6.Scheduler or bL.createScheduler()
						bL.Scheduler = b6.Scheduler
					end
					do
						local cc = {
							"ban",
							"exploit",
							"cheat",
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
							"kickplayer",
						}
						function bM.isRemoteInstance(cd)
							return _tf(cd) == "Instance"
								and (
									cd:IsA("RemoteEvent")
									or cd:IsA("RemoteFunction")
									or cd:IsA("UnreliableRemoteEvent")
								)
						end
						function bM.isBanRemoteName(cd)
							if type(cd) ~= "string" then
								return _F
							end
							local ce = _slw(cd)
							for _, cg in _ip(cc) do
								if _sfi(ce, cg, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bM.getRemotesFolder()
							if not bD then
								return nil
							end
							return bD:FindFirstChild("Remotes")
						end
						function bM.getCharacterHandler()
							local cd = b0()
							if cd then
								local ch = cd:FindFirstChild("CharacterHandler")
								if ch then
									return ch
								end
							end
							if bJ then
								local ps = bJ:FindFirstChild("PlayerScripts")
								if ps then
									local ch = ps:FindFirstChild("CharacterHandler") or ps:FindFirstChild("Client")
									if ch then
										return ch
									end
								end
							end
							return nil
						end
						function bM.scanContainers()
							table.clear(b6.RemoteCache)
							local cd = 0
							local function ce(cg)
								if not cg then
									return
								end
								for _, ci in _ip(cg:GetDescendants()) do
									if bM.isRemoteInstance(ci) then
										if not b6.RemoteCache[ci.Name] then
											b6.RemoteCache[ci.Name] = ci
											cd += 1
										end
										if bM.isBanRemoteName(ci.Name) then
											b6.BanRemotes[ci] = _T
										end
									end
								end
							end
							ce(bM.getRemotesFolder())
							if bD then
								ce(bD:FindFirstChild("Events"))
								ce(bD:FindFirstChild("Requests"))
								ce(bD)
							end
							ce(bM.getCharacterHandler())
							return cd
						end
						function bM.findRemote(cd)
							if type(cd) ~= "string" or #cd == 0 then
								return nil
							end
							local ce = b6.RemoteCache[cd]
							if ce and _tf(ce) == "Instance" and ce.Parent then
								return ce
							end
							local cg = bM.getRemotesFolder()
							if cg then
								local ci = cg:FindFirstChild(cd) or cg:FindFirstChild(cd, _T)
								if bM.isRemoteInstance(ci) then
									b6.RemoteCache[cd] = ci
									return ci
								end
							end
							local ch = bM.getCharacterHandler()
							if ch then
								local ci = ch:FindFirstChild(cd, _T)
								if bM.isRemoteInstance(ci) then
									b6.RemoteCache[cd] = ci
									return ci
								end
							end
							if bD then
								for _, ci in _ip({ "Events", "Requests" }) do
									local cj = bD:FindFirstChild(ci)
									local ck = cj and cj:FindFirstChild(cd, _T)
									if bM.isRemoteInstance(ck) then
										b6.RemoteCache[cd] = ck
										return ck
									end
								end
								local ci = bD:FindFirstChild(cd, _T)
								if bM.isRemoteInstance(ci) then
									b6.RemoteCache[cd] = ci
									return ci
								end
							end
							if type(bz.findRemote) == "function" then
								local ci = bz.findRemote(cd)
								if bM.isRemoteInstance(ci) then
									b6.RemoteCache[cd] = ci
									return ci
								end
							end
							return nil
						end
						function bM.fireRemote(cd, ...)
							local ce = bM.findRemote(cd)
							if not ce then
								return _F, "missing_remote"
							end
							if ce:IsA("RemoteEvent") or ce:IsA("UnreliableRemoteEvent") then
								local ok, cg = _pc(ce.FireServer, ce, ...)
								return ok, cg
							elseif ce:IsA("RemoteFunction") then
								local cg = table.pack(...)
								local ok, ci = _pc(function()
									return ce:InvokeServer(table.unpack(cg, 1, cg.n))
								end)
								return ok, ci
							end
							return _F, "unsupported_type"
						end
						function bM.sendInput(cd, ce)
							local cg = bM.findRemote("Input")
							if cg and cg:IsA("RemoteEvent") then
								local ci = ce and Enum.UserInputState.Begin or Enum.UserInputState.End
								local ok = _pc(cg.FireServer, cg, { InputState = ci, Pressing = ce == _T, Key = cd })
								return ok
							end
							if type(bz.sendPeroxideInput) == "function" then
								return bz.sendPeroxideInput(cd, ce)
							end
							return _F
						end
						function bM.sendLegacyLeftClick(cd)
							local ce = bM.findRemote("Input")
							local cg = bJ and bJ.Name or "Player"
							if ce and ce:IsA("RemoteEvent") then
								local ci =
									{ [cg] = " " .. cg .. " loves", InputState = "LeftClick", Pressing = cd == _T }
								local ok = _pc(ce.FireServer, ce, ci)
								return ok
							end
							return bM.sendInput(Enum.UserInputType.MouseButton1, cd)
						end
						function bM.pressKeyInput(cd, ce)
							local cg = _mc(_tn(ce) or 0.08, 0.02, 3.0)
							local ci = _tf(cd) == "EnumItem" and cd or nil
							if not ci and type(cd) == "string" then
								local cj, ck = _pc(function()
									return Enum.KeyCode[cd]
								end)
								if cj and _tf(ck) == "EnumItem" then
									ci = ck
								end
							end
							local cj = bM.sendInput(ci or cd, _T)
							_tkd(cg, function()
								bM.sendInput(ci or cd, _F)
							end)
							if ci and bI then
								_pc(function()
									bI:SendKeyEvent(_T, ci, _F, game)
									_tkd(cg, function()
										_pc(bI.SendKeyEvent, bI, _F, ci, _F, game)
									end)
								end)
								cj = _T
							end
							local ck = bO("firesignal")
							if ci and type(ck) == "function" and bF then
								_pc(
									ck,
									bF.InputBegan,
									{
										KeyCode = ci,
										UserInputType = Enum.UserInputType.Keyboard,
										UserInputState = Enum.UserInputState.Begin,
									},
									_F
								)
								_tkd(cg, function()
									_pc(
										ck,
										bF.InputEnded,
										{
											KeyCode = ci,
											UserInputType = Enum.UserInputType.Keyboard,
											UserInputState = Enum.UserInputState.End,
										},
										_F
									)
								end)
								cj = _T
							end
							return cj
						end
						function bM.resolveNpcIdentifier(cd)
							if _tf(cd) == "Instance" then
								local ce = cd:GetAttribute("NPCID")
									or cd:GetAttribute("npcId")
									or cd:GetAttribute("NpcName")
								if ce ~= nil then
									return ce
								end
								return cd.Name
							end
							return cd
						end
						function bM.ensureDialogueListener()
							if b6.Installed.DialogueListener then
								return
							end
							local cd = bM.findRemote("Dialogue") or bM.findRemote("NpcDialogue")
							if cd and cd:IsA("RemoteEvent") and cd.OnClientEvent then
								b6.Installed.DialogueListener = _T
								bW(
									b6.Conns,
									"DialogueClientEvent",
									cd.OnClientEvent:Connect(function(ce)
										if S.Unloaded or type(ce) ~= "table" then
											return
										end
										b6.LastDialogue = {
											npc = ce.Npc,
											responses = ce.rESPONSES or ce.Responses or {},
											at = os.clock(),
										}
										if bx then
											bx.LastDialogue = b6.LastDialogue
										end
									end)
								)
							end
						end
						function bM.sendDialogueChoice(cd, ce)
							local cg = bM.findRemote("Dialogue") or bM.findRemote("NpcDialogue")
							if cg and cg:IsA("RemoteEvent") then
								local ok = _pc(cg.FireServer, cg, { Npc = bM.resolveNpcIdentifier(cd), rESPONSE = ce })
								return ok
							end
							return _F
						end
						function bM.chooseDialogueOption(cd, ce, cg)
							bM.ensureDialogueListener()
							local ci = type(ce) == "table" and ce or { _ts(ce or "") }
							local cj = os.clock() + (_tn(cg) or 2.5)
							repeat
								local dlg = b6.LastDialogue or (bx and bx.LastDialogue)
								if dlg and type(dlg.responses) == "table" and (os.clock() - (dlg.at or 0)) <= 6 then
									for _, ck in _ip(dlg.responses) do
										if type(ck) == "string" then
											local cm = _slw(ck)
											for _, kw in _ip(ci) do
												if #kw > 0 and _sfi(cm, _slw(kw), 1, _T) then
													bM.sendDialogueChoice(dlg.npc or cd, ck)
													return ck
												end
											end
										end
									end
								end
								_tkw(0.15)
							until os.clock() >= cj or S.Unloaded
							return nil
						end
						function bM.sendBallerAction(cd, ce)
							local cg = bM.findRemote("Events") or bM.findRemote("Action") or bM.findRemote("Gym")
							if cg and cg:IsA("RemoteEvent") then
								local ok = _pc(cg.FireServer, cg, cd, ce, "Baller")
								return ok
							end
							return _F
						end
						function bM.firePromptSafe(cd, ce)
							local cg = bO("fireproximityprompt")
							if _tf(cd) ~= "Instance" or type(cg) ~= "function" then
								return _F
							end
							bM.ensureDialogueListener()
							local ci = _tn(ce) or 0
							local cj = os.clock() + ci
							repeat
								local prompt = cd:IsA("ProximityPrompt") and cd
									or cd:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if prompt then
									local ok = _pc(cg, prompt)
									return ok
								end
								if ci <= 0 then
									break
								end
								_tkw(0.2)
							until os.clock() >= cj or S.Unloaded
							return _F
						end
						function bM.fireClickSafe(cd)
							local ce = bO("fireclickdetector")
							if _tf(cd) ~= "Instance" or type(ce) ~= "function" then
								return _F
							end
							local cg = cd:IsA("ClickDetector") and cd or cd:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cg then
								return _F
							end
							return _pc(ce, cg)
						end
						function bM.fireTouchSafe(cd, ce)
							local cg = bO("firetouchinterest")
							if _tf(cd) ~= "Instance" or _tf(ce) ~= "Instance" or type(cg) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								cg(cd, ce, 0)
								cg(cd, ce, 1)
							end)
							return ok
						end
						function bM.fireGuiButtonConnections(cd)
							local ce = bO("getconnections")
							if _tf(cd) ~= "Instance" or type(ce) ~= "function" then
								return _F
							end
							local cg, ci = _pc(ce, cd.MouseButton1Click)
							if not cg or type(ci) ~= "table" then
								return _F
							end
							local cj = _F
							for _, ck in _ip(ci) do
								local cm = _pc(function()
									ck:Fire()
								end)
								if cm then
									cj = _T
								elseif ck and type(ck.Function) == "function" then
									local cn = _pc(ck.Function)
									if cn then
										cj = _T
									end
								end
							end
							return cj
						end
						function bM.tryContinueMenuSlot()
							if not bJ then
								return _F
							end
							local pg = bJ:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local cd = pg:FindFirstChild("MenuScreen") or pg:FindFirstChild("Menu")
							if not cd then
								return _F
							end
							local ce = _T
							if cd:IsA("LayerCollector") then
								ce = cd.Enabled ~= _F
							elseif cd:IsA("GuiObject") then
								ce = cd.Visible ~= _F
							end
							if not ce then
								return _F
							end
							local cg = cd:FindFirstChild("Menu") or cd
							local ci = cg and cg:FindFirstChild("Continue")
							if ci then
								return bM.fireGuiButtonConnections(ci)
							end
							return _F
						end
						function bM.bindNotificationListener()
							if b6.Installed.NotifListener then
								return
							end
							local cd = bM.findRemote("CreateNotification")
							if cd and cd:IsA("RemoteEvent") and cd.OnClientEvent then
								b6.Installed.NotifListener = _T
								bW(
									b6.Conns,
									"CreateNotification",
									cd.OnClientEvent:Connect(function(ce)
										if S.Unloaded or type(ce) ~= "table" then
											return
										end
										if bB("PXParryDebug", _F) and ce.Message then
											b5("GameNotif", _ts(ce.Message))
										end
									end)
								)
							end
						end
						_pc(bM.scanContainers)
						_pc(bM.ensureDialogueListener)
						_pc(bM.bindNotificationListener)
					end
					do
						local function cc(cd)
							local ce = {}
							local cg = _mn(cd.n or 0, 4)
							for i = 1, cg do
								local v = cd[i]
								if _tf(v) == "Instance" then
									_tin(ce, v.Name)
								elseif type(v) == "table" then
									local ci = {}
									for k in _pr(v) do
										_tin(ci, _ts(k))
										if #ci >= 4 then
											break
										end
									end
									_tin(ce, "{" .. _tcc(ci, ",") .. "}")
								else
									_tin(ce, _ts(v))
								end
							end
							return _tcc(ce, ", ")
						end
						local function cd(ce, cg, ...)
							if not bu.PXRemotesSpyLog then
								return
							end
							local ci = table.pack(...)
							local cj = _sf("[%.2f] %s:%s(%s)", bR(), _ts(ce and ce.Name or "?"), _ts(cg), cc(ci))
							_tin(b6.RemoteLog, cj)
							if #b6.RemoteLog > 150 then
								_trm(b6.RemoteLog, 1)
							end
						end
						function bL.installNamecallHook()
							if b6.Installed.Namecall then
								return _T
							end
							local ce = bO("hookmetamethod")
							local cg = bO("newcclosure") or function(fn)
								return fn
							end
							local ci = bO("checkcaller") or function()
								return _F
							end
							local cj = bO("getnamecallmethod")
							if type(cj) ~= "function" then
								return _F
							end
							local function ck(cm, self, ...)
								if S.Unloaded then
									return cm(self, ...)
								end
								local cn = _ts(cj() or "")
								local co = _slw(cn)
								local cp = _F
								_pc(function()
									cp = ci() == _T
								end)
								if not cp then
									if (bu.PXAntiKickHook or bu.AntiKick) and self == bJ and co == "kick" then
										b5("AntiKick", "Blocked client-side Kick() call")
										if bB("PXParryDebug", _F) then
											bU("Anti-Kick", "Blocked a kick attempt", 3)
										end
										return nil
									end
									if cn == "FireServer" or cn == "InvokeServer" then
										if (bu.PXAntiKickHook or bu.AntiKick) and b6.BanRemotes[self] then
											b5("BanGuard", "Blocked suspected ban remote: " .. _ts(self))
											return nil
										end
										if bu.PXRemotesSpyLog and _tf(self) == "Instance" then
											cd(self, cn, ...)
										end
									end
								end
								return cm(self, ...)
							end
							if type(ce) == "function" then
								local ok, cm = _pc(function()
									local cn
									cn = ce(
										game,
										"__namecall",
										cg(function(self, ...)
											return ck(cn, self, ...)
										end)
									)
									return cn
								end)
								if ok and type(cm) == "function" then
									b6.Originals.Namecall = cm
									bx.OrigNamecall = cm
									b6.Installed.Namecall = _T
									b5("Namecall", "Installed __namecall hook via hookmetamethod")
									return _T
								end
							end
							local cm = bO("getrawmetatable")
							local cn = bO("setreadonly")
							if type(cm) == "function" and type(cn) == "function" then
								local co, mt = _pc(cm, game)
								if co and type(mt) == "table" and type(mt.__namecall) == "function" then
									local cp = mt.__namecall
									local cq = _pc(function()
										cn(mt, _F)
										mt.__namecall = cg(function(self, ...)
											return ck(cp, self, ...)
										end)
										cn(mt, _T)
									end)
									if cq then
										b6.Originals.NamecallRaw = cp
										bx.OrigNamecall = cp
										b6.Installed.Namecall = _T
										b5("Namecall", "Installed __namecall hook via raw metatable")
										return _T
									end
								end
							end
							return _F
						end
						function bL.disableKickConnections()
							local ce = bO("getconnections")
							if type(ce) ~= "function" then
								return 0
							end
							local cg = 0
							local ci = {}
							if b9 and b9.ErrorMessageChanged then
								_tin(ci, b9.ErrorMessageChanged)
							end
							if b_ and b_.MessageOut then
							end
							for _, cj in _ip(ci) do
								local ck, cm = _pc(ce, cj)
								if ck and type(cm) == "table" then
									for _, cn in _ip(cm) do
										local fn = cn and cn.Function
										if type(fn) == "function" then
											local co = _T
											if type(cn.Disable) == "function" and co then
												local cp = _pc(cn.Disable, cn)
												if cp then
													_tin(b6.DisabledConnections, cn)
													cg += 1
												end
											end
										end
									end
								end
							end
							b6.Installed.KickConnDisabled = _T
							return cg
						end
						function bL.installGetMouseHook()
							if b6.Installed.GetMouseHooked then
								return _T
							end
							local ce = bM.findRemote("GetMouse")
							local cg = bO("getcallbackvalue")
							if not ce or not ce:IsA("RemoteFunction") or type(cg) ~= "function" then
								return _F
							end
							if not b6.Originals.GetMouseInvoke then
								local ci, cj = _pc(cg, ce, "OnClientInvoke")
								if ci and type(cj) == "function" then
									b6.Originals.GetMouseInvoke = cj
									bx.OrigGetMouseInvoke = cj
								end
							end
							if type(b6.Originals.GetMouseInvoke) ~= "function" then
								return _F
							end
							local ci = b6.Originals.GetMouseInvoke
							local cj = _pc(function()
								ce.OnClientInvoke = function(...)
									local ck = ci(...)
									local cm = (bu.PXSkillAim or bu.PXTargetLock) and not S.Unloaded
									if cm and type(bK.resolveAimTarget) == "function" then
										local cn = bK.resolveAimTarget()
										if cn and type(ck) == "table" then
											local co = _tn(bu.PXSkillAimLead) or 0.15
											local cp = cn.Position + (cn.AssemblyLinearVelocity * co)
											return { Position = cp, Instance = cn, Material = ck.Material, Normal = ck.Normal }
										end
									end
									return ck
								end
							end)
							if cj then
								b6.Installed.GetMouseHooked = _T
								bx.GetMouseHooked = ce
								b5("GetMouse", "Hooked GetMouse.OnClientInvoke")
							end
							return cj
						end
						function bL.restoreGetMouseHook()
							local ce = bx.GetMouseHooked or bM.findRemote("GetMouse")
							local cg = b6.Originals.GetMouseInvoke or bx.OrigGetMouseInvoke
							if ce and type(cg) == "function" then
								_pc(function()
									ce.OnClientInvoke = cg
								end)
							end
							b6.Installed.GetMouseHooked = _F
							bx.GetMouseHooked = nil
						end
						function bL.hookAntiCheatActors(ce)
							if not bu.PXActorBypass then
								return 0
							end
							local cg = ce or b0()
							if cg and b6.ActorHookedChars[cg] then
								return 0
							end
							local ci = bO("getactors")
							local cj = bO("run_on_actor")
							local ck = 0
							if type(ci) == "function" and type(cj) == "function" then
								local cm, cn = _pc(ci)
								if cm and type(cn) == "table" then
									local co = [[
						local Players = game:GetService("Players")
						local lp = Players and Players.LocalPlayer
						local char = lp and lp.Character
						if not char then return end
						local gcFn = getconnections
						if type(gcFn) ~= "function" then return end
						local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 4)
						if hum then
							for _, conn in ipairs(gcFn(hum:GetPropertyChangedSignal("PlatformStand"))) do
								if conn and type(conn.Disable) == "function" then
									pcall(conn.Disable, conn)
								end
							end
						end
						local hrp = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 4)
						if hrp then
							for _, conn in ipairs(gcFn(hrp:GetPropertyChangedSignal("CFrame"))) do
								if conn and type(conn.Disable) == "function" then
									pcall(conn.Disable, conn)
								end
							end
						end
					]]
									for _, cp in _ip(cn) do
										local cq = _pc(cj, cp, co)
										if cq then
											ck += 1
										end
									end
								end
							end
							local cm = bO("getconnections")
							if cg and type(cm) == "function" then
								local cn = cg:FindFirstChildOfClass("Humanoid")
								local co = cg:FindFirstChild("HumanoidRootPart")
								if cn then
									local cp, cq = _pc(cm, cn:GetPropertyChangedSignal("PlatformStand"))
									if cp and type(cq) == "table" then
										for _, c in _ip(cq) do
											if c and type(c.Disable) == "function" then
												_pc(c.Disable, c)
												_tin(b6.DisabledConnections, c)
											end
										end
									end
								end
								if co then
									local cp, cq = _pc(cm, co:GetPropertyChangedSignal("CFrame"))
									if cp and type(cq) == "table" then
										for _, c in _ip(cq) do
											if c and type(c.Disable) == "function" then
												_pc(c.Disable, c)
												_tin(b6.DisabledConnections, c)
											end
										end
									end
								end
							end
							if ca then
								_pc(function()
									local cn = ca:FindFirstChild("RobloxGui")
									local co = cn and cn:FindFirstChild("CoreScripts/NetworkPause")
									if co then
										co:Destroy()
									end
								end)
							end
							if cg then
								b6.ActorHookedChars[cg] = _T
							end
							b6.Installed.ActorBypass = _T
							b5("ActorBypass", "Executed actor bypass (" .. _ts(ck) .. " actor VMs)")
							return ck
						end
						function bL.scanSprintController(ce)
							local cg = b0()
							if not cg then
								return nil
							end
							if not ce and b6.SprintCtrl and b6.SprintChar == cg then
								return b6.SprintCtrl
							end
							if not ce and (os.clock() - (b6.SprintScanAt or 0)) < 3 then
								return b6.SprintCtrl
							end
							b6.SprintScanAt = os.clock()
							local ci = bO("getgc")
							if type(ci) ~= "function" then
								if type(bz.getSprintController) == "function" then
									return bz.getSprintController()
								end
								return nil
							end
							local cj, ck = _pc(ci, _T)
							if not cj or type(ck) ~= "table" then
								return nil
							end
							for _, cm in _ip(ck) do
								if type(cm) == "table" then
									local cn = _rg(cm, "RequestRun")
									local co = _rg(cm, "IsRunning")
									if type(cn) == "function" and type(co) == "function" then
										local cp = _F
										if type(debug) == "table" and type(debug.getupvalues) == "function" then
											local cq, cr = _pc(debug.getupvalues, cn)
											if cq and type(cr) == "table" then
												for _, uv in _pr(cr) do
													if uv == cg then
														cp = _T
														break
													end
												end
											end
										else
											cp = _T
										end
										if cp then
											b6.SprintCtrl = cm
											b6.SprintChar = cg
											if bx then
												bx.SprintCtrl = cm
												bx.SprintChar = cg
											end
											return cm
										end
									end
								end
							end
							return nil
						end
						function bL.scanCombatGCTables(ce)
							local cg = os.clock()
							if not ce and (cg - (b6.LastGCScanAt or 0)) < 2.5 then
								return #b6.CombatTables
							end
							b6.LastGCScanAt = cg
							local ci = bO("getgc")
							if type(ci) ~= "function" then
								return 0
							end
							local cj, ck = _pc(ci, _T)
							if not cj or type(ck) ~= "table" then
								return 0
							end
							local cm = 0
							table.clear(b6.CombatTables)
							local cn = { "DashCooldown", "FlashstepCooldown", "RollCooldown", "dashCooldown", "DashCD" }
							for _, co in _ip(ck) do
								if type(co) == "table" then
									local cp = type(_rg(co, "RequestRun")) == "function"
										and type(_rg(co, "IsRunning")) == "function"
									local cq = _F
									for _, dk in _ip(cn) do
										if _rg(co, dk) ~= nil then
											cq = _T
											if ce then
												local cr = _rg(co, dk)
												if type(cr) == "number" and cr > 0 then
													if not b6.PatchedCooldowns[co] then
														b6.PatchedCooldowns[co] = {}
													end
													if b6.PatchedCooldowns[co][dk] == nil then
														b6.PatchedCooldowns[co][dk] = cr
													end
													_rs(co, dk, 0)
												elseif type(cr) == "boolean" and cr == _T then
													if not b6.PatchedCooldowns[co] then
														b6.PatchedCooldowns[co] = {}
													end
													if b6.PatchedCooldowns[co][dk] == nil then
														b6.PatchedCooldowns[co][dk] = cr
													end
													_rs(co, dk, _F)
												end
											end
										end
									end
									if cp or cq or _rg(co, "Reiatsu") ~= nil or _rg(co, "Blocking") ~= nil then
										_tin(b6.CombatTables, co)
										cm += 1
									end
								end
							end
							return cm
						end
						function bL.restoreGCCooldowns()
							for ce, cg in _pr(b6.PatchedCooldowns) do
								if type(ce) == "table" and type(cg) == "table" then
									for k, ci in _pr(cg) do
										_pc(rawset, ce, k, ci)
									end
								end
							end
							table.clear(b6.PatchedCooldowns)
						end
						function bL.installAllHooks()
							if bu.PXAntiKickHook or bu.AntiKick then
								bL.installNamecallHook()
								bL.disableKickConnections()
							end
							if bu.PXActorBypass then
								bL.hookAntiCheatActors()
							end
							if bu.PXSkillAim or bu.PXTargetLock then
								bL.installGetMouseHook()
							end
							bL.scanSprintController(_T)
						end
						function bL.restoreAllHooks()
							if b6.Scheduler then
								b6.Scheduler.shutdown()
							end
							bL.restoreGetMouseHook()
							bL.restoreGCCooldowns()
							for i = #b6.DisabledConnections, 1, -1 do
								local ce = b6.DisabledConnections[i]
								b6.DisabledConnections[i] = nil
								if ce and type(ce.Enable) == "function" then
									_pc(ce.Enable, ce)
								end
							end
							local ce = bO("hookmetamethod")
							if b6.Originals.Namecall and type(ce) == "function" then
								_pc(ce, game, "__namecall", b6.Originals.Namecall)
							end
							local cg = bO("getrawmetatable")
							local ci = bO("setreadonly")
							if b6.Originals.NamecallRaw and type(cg) == "function" and type(ci) == "function" then
								local cj, mt = _pc(cg, game)
								if cj and type(mt) == "table" then
									_pc(function()
										ci(mt, _F)
										mt.__namecall = b6.Originals.NamecallRaw
										ci(mt, _T)
									end)
								end
							end
							b6.Installed.Namecall = _F
							b6.Installed.ActorBypass = _F
							b6.Installed.KickConnDisabled = _F
							b6.Installed.DialogueListener = _F
							b6.Installed.NotifListener = _F
							b6.Installed.GetMouseHooked = _F
							table.clear(b6.ActorHookedChars)
							bY(b6.Conns)
						end
					end
					do
						local cc = "KatalystHub/Peroxide/parry_timings.json"
						bN.TIMINGS = bN.TIMINGS or {}
						bN.BY_ID = bN.BY_ID or {}
						bN.BY_NAME = bN.BY_NAME or {}
						local cd = {}
						if type(by.WorldBosses) == "table" then
							for _, ce in _ip(by.WorldBosses) do
								cd[_slw(_ts(ce))] = _T
							end
						end
						local ce = {
							{
								faction = "Boss",
								words = {
									"orochi",
									"yuuki",
									"terumi",
									"hollow prince",
									"byakuya",
									"yamamoto",
									"kenpachi",
									"nnoitra",
									"starrk",
									"ulquiorra",
									"boss",
									"raider",
								},
							},
							{
								faction = "Arrancar",
								words = { "arrancar", "espada", "vastocar", "adjucar", "menosc", "fraktion", "cero" },
							},
							{ faction = "Hollow", words = {
								"hollow",
								"menos",
								"adjuchas",
								"vasto",
								"redeye",
								"normalhollow",
							} },
							{
								faction = "Quincy",
								words = { "quincy", "sternritter", "soldat", "wandenreich", "vollstandig", "yhwach" },
							},
							{ faction = "Fullbringer", words = { "fullbring", "fullbringer", "xcution", "twin souls" } },
							{
								faction = "SoulReaper",
								words = {
									"shinigami",
									"soul reaper",
									"soulreaper",
									"captain",
									"lieutenant",
									"vessel",
									"inner spirit",
									"bankai",
									"shikai",
								},
							},
						}
						local cg = {
							{ pattern = "critical", kind = "Critical", action = "Parry", when = 0.28, range = 18 },
							{ pattern = "heavy", kind = "Critical", action = "Parry", when = 0.30, range = 18 },
							{ pattern = "crit", kind = "Critical", action = "Parry", when = 0.26, range = 18 },
							{ pattern = "guardbreak", kind = "Critical", action = "Dodge", when = 0.24, range = 20 },
							{ pattern = "cero", kind = "Skill", action = "Dodge", when = 0.32, range = 45 },
							{ pattern = "bala", kind = "Skill", action = "Parry", when = 0.22, range = 38 },
							{ pattern = "getsuga", kind = "Skill", action = "Dodge", when = 0.28, range = 42 },
							{ pattern = "grab", kind = "Skill", action = "Dodge", when = 0.22, range = 16 },
							{ pattern = "roar", kind = "Skill", action = "Dodge", when = 0.30, range = 30 },
							{ pattern = "stomp", kind = "Skill", action = "Dodge", when = 0.28, range = 24 },
							{ pattern = "slam", kind = "Skill", action = "Dodge", when = 0.28, range = 24 },
							{ pattern = "barrage", kind = "Skill", action = "Block", when = 0.16, range = 18 },
							{ pattern = "lunge", kind = "Skill", action = "Parry", when = 0.22, range = 24 },
							{ pattern = "slash", kind = "M1", action = "Parry", when = 0.18, range = 16 },
							{ pattern = "swing", kind = "M1", action = "Parry", when = 0.18, range = 16 },
							{ pattern = "punch", kind = "M1", action = "Parry", when = 0.17, range = 15 },
							{ pattern = "kick", kind = "M1", action = "Parry", when = 0.18, range = 15 },
							{ pattern = "m1", kind = "M1", action = "Parry", when = 0.16, range = 15 },
							{ pattern = "attack", kind = "M1", action = "Parry", when = 0.18, range = 16 },
							{ pattern = "combo", kind = "M1", action = "Parry", when = 0.17, range = 16 },
						}
						local ci = {
							"idle",
							"walk",
							"run",
							"sprint",
							"jump",
							"fall",
							"climb",
							"sit",
							"meditate",
							"eat",
							"emote",
							"dance",
							"equip",
							"unequip",
							"sheath",
						}
						function bN.extractAssetId(cj)
							local ck = _ts(cj or "")
							local cm = _smt(ck, "(%d+)$")
							return cm or ck
						end
						function bK.classifyEntity(cj)
							if _tf(cj) ~= "Instance" then
								return "Unknown"
							end
							if bC and bC:GetPlayerFromCharacter(cj) then
								return "Player"
							end
							local ck = cj:GetAttribute("Race") or cj:GetAttribute("Faction")
							if type(ck) == "string" and #ck > 0 then
								return ck
							end
							local cm = _slw(cj.Name)
							if cd[cm] then
								return "Boss"
							end
							for _, cn in _ip(ce) do
								for _, co in _ip(cn.words) do
									if _sfi(cm, co, 1, _T) then
										return cn.faction
									end
								end
							end
							return "Mob"
						end
						function bN.rebuildIndex()
							table.clear(bN.BY_ID)
							table.clear(bN.BY_NAME)
							for _, cj in _ip(bN.TIMINGS) do
								if type(cj) == "table" then
									if cj.id then
										bN.BY_ID[bN.extractAssetId(cj.id)] = cj
									end
									if cj.name then
										bN.BY_NAME[_slw(_ts(cj.name))] = cj
									end
								end
							end
						end
						function bN.registerTiming(cj)
							if type(cj) ~= "table" or (not cj.id and not cj.name) then
								return _F
							end
							local ck = cj.id and bN.extractAssetId(cj.id) or nil
							local cm = {
								id = ck,
								name = _ts(cj.name or ck or "Custom"),
								faction = _ts(cj.faction or "Any"),
								kind = _ts(cj.kind or "M1"),
								action = _ts(cj.action or "Parry"),
								when = _tn(cj.when) or 0.2,
								duration = _tn(cj.duration) or 0.22,
								range = _tn(cj.range) or 20,
								ignore_feints = cj.ignore_feints == _T,
							}
							for i, cn in _ip(bN.TIMINGS) do
								if (cm.id and cn.id == cm.id) or (cn.name == cm.name) then
									bN.TIMINGS[i] = cm
									bN.rebuildIndex()
									return _T
								end
							end
							_tin(bN.TIMINGS, cm)
							bN.rebuildIndex()
							return _T
						end
						function bN.saveTimings()
							local cj = bO("writefile")
							if type(cj) ~= "function" or not bG then
								return _F
							end
							bZ()
							local ck, cm = _pc(bG.JSONEncode, bG, bN.TIMINGS)
							if ck and type(cm) == "string" then
								return _pc(cj, cc, cm)
							end
							return _F
						end
						function bN.loadTimings()
							local cj = bO("isfile")
							local ck = bO("readfile")
							if type(cj) ~= "function" or type(ck) ~= "function" or not bG then
								return 0
							end
							if not cj(cc) then
								return 0
							end
							local cm, cn = _pc(ck, cc)
							if not cm or type(cn) ~= "string" or #cn < 2 then
								return 0
							end
							local co, cp = _pc(bG.JSONDecode, bG, cn)
							if co and type(cp) == "table" then
								local cq = 0
								for _, cr in _ip(cp) do
									if bN.registerTiming(cr) then
										cq += 1
									end
								end
								return cq
							end
							return 0
						end
						function bN.clearTimings()
							table.clear(bN.TIMINGS)
							bN.rebuildIndex()
							bN.saveTimings()
						end
						function bN.isNonCombatTrack(cj)
							local ck = _slw(_ts(cj or ""))
							if #ck == 0 then
								return _F
							end
							for _, cm in _ip(ci) do
								if ck == cm or _sfi(ck, cm, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bN.classifyTrackAndState(cj, ck)
							local cm = ""
							local cn = ""
							local co = 0
							local cp = 1
							if ck then
								cn = _ts(ck.Name or "")
								co = _tn(ck.Length) or 0
								cp = _mx(0.1, _tn(ck.Speed) or 1)
								if ck.Animation then
									cm = bN.extractAssetId(ck.Animation.AnimationId)
								end
							end
							if #cm > 0 and bN.BY_ID[cm] then
								return bN.BY_ID[cm], cm, cn, co, cp
							end
							local cq = _slw(cn)
							if #cq > 0 and bN.BY_NAME[cq] then
								return bN.BY_NAME[cq], cm, cn, co, cp
							end
							if #cq > 0 and not bN.isNonCombatTrack(cq) then
								for _, cr in _ip(cg) do
									if _sfi(cq, cr.pattern, 1, _T) then
										local cs = cr.when / cp
										if co > 0.15 and co < 1.8 then
											cs = _mc((co * 0.42) / cp, 0.08, 0.65)
										end
										return {
											id = cm,
											name = cn,
											kind = cr.kind,
											action = cr.action,
											when = cs,
											duration = 0.22,
											range = cr.range,
											heuristic = _T,
										},
											cm,
											cn,
											co,
											cp
									end
								end
							end
							if _tf(cj) == "Instance" then
								if
									cj:GetAttribute("Critical")
									or cj:GetAttribute("Heavy")
									or cj:GetAttribute("Cero")
								then
									return {
										id = cm,
										name = cj:GetAttribute("Cero") and "Cero" or "Heavy",
										kind = "Critical",
										action = "Dodge",
										when = 0.22,
										duration = 0.25,
										range = 32,
										heuristic = _T,
									},
										cm,
										cn,
										co,
										cp
								end
								if
									cj:GetAttribute("Attacking")
									or cj:GetAttribute("Swing")
									or cj:GetAttribute("UsingSkill")
								then
									if not bN.isNonCombatTrack(cq) then
										return {
											id = cm,
											name = #cn > 0 and cn or "Swing",
											kind = "M1",
											action = "Parry",
											when = 0.16,
											duration = 0.22,
											range = 18,
											heuristic = _T,
										},
											cm,
											cn,
											co,
											cp
									end
								end
							end
							return nil, cm, cn, co, cp
						end
						function bN.recordTimingLog(cj, ck, cm, cn, co, cp)
							if not bu.PXParryLogger then
								return
							end
							_tin(
								b7.TimingLog,
								{
									entity = cj and cj.Name or "Unknown",
									faction = bK.classifyEntity(cj),
									animId = _ts(ck or ""),
									trackName = _ts(cm or ""),
									speed = _mf((_tn(cn) or 1) * 100) / 100,
									length = _mf((_tn(co) or 0) * 1000) / 1000,
									dist = _mf((_tn(cp) or 0) * 10) / 10,
									ts = bR(),
								}
							)
							if #b7.TimingLog > 100 then
								_trm(b7.TimingLog, 1)
							end
						end
						function bN.exportTimingLogText()
							local cj = {}
							for i = #b7.TimingLog, _mx(1, #b7.TimingLog - 24), -1 do
								local e = b7.TimingLog[i]
								_tin(
									cj,
									_sf(
										"[%s] %s | anim=%s | track=%s | spd=%.2f len=%.2fs dist=%.1fm",
										e.faction,
										e.entity,
										e.animId,
										e.trackName,
										e.speed,
										e.length,
										e.dist
									)
								)
							end
							return #cj > 0 and _tcc(cj, "\n") or "No enemy attack animations captured yet."
						end
						_pc(bN.loadTimings)
					end
					do
						local function cc(cd)
							local ce = b7.ActiveTracks[cd]
							if not ce then
								return
							end
							b7.ActiveTracks[cd] = nil
							ce.cancelled = _T
							if ce.thread and coroutine.status(ce.thread) ~= "dead" then
								_pc(task.cancel, ce.thread)
							end
							if type(ce.cleanups) == "table" then
								for _, fn in _ip(ce.cleanups) do
									_pc(fn)
								end
							end
						end
						function bN.inCombatHitbox(cd, ce, cg, ci)
							if not cd or not ce then
								return _F, math.huge
							end
							local cj = ce.Position - cd.Position
							local ck = cj.Magnitude
							local cm = _tn(cg) or _tn(bu.PXParryRange) or 22
							if ck > cm then
								return _F, ck
							end
							if ci and _tf(ci) == "Vector3" then
								local cn = cd.CFrame:PointToObjectSpace(ce.Position)
								local co = ci * 0.5
								local cp = _ma(cn.X) <= co.X and _ma(cn.Y) <= co.Y and _ma(cn.Z) <= co.Z
								return cp or ck <= (cm * 0.65), ck
							end
							return _T, ck
						end
						function bN.canEntityHarmMe(cd)
							if _tf(cd) ~= "Instance" or not cd.Parent then
								return _F
							end
							local ce = b0()
							if not ce or cd == ce then
								return _F
							end
							local cg = cd:FindFirstChildOfClass("Humanoid")
							local ci = b2(cd)
							if not cg or not ci or cg.Health <= 0 then
								return _F
							end
							local cj = bC and bC:GetPlayerFromCharacter(cd)
							if cj then
								return bu.PXParryPlayers == _T
							end
							return bu.PXParryMobs == _T
						end
						function bN.canDefendNow()
							if not b3() then
								return _F
							end
							local cd = b0()
							if not cd then
								return _F
							end
							if
								cd:GetAttribute("Stunned")
								or cd:GetAttribute("Ragdolled")
								or cd:GetAttribute("Downed")
							then
								return _F
							end
							if cd:FindFirstChild("Stunned") or cd:FindFirstChild("Ragdoll") then
								return _F
							end
							return _T
						end
						function bN.setBlockState(cd)
							local ce = cd == _T
							if ce == b7.IsBlocking then
								return
							end
							b7.IsBlocking = ce
							bM.sendInput(Enum.KeyCode.F, ce)
							bM.sendInput("Block", ce)
							if bI then
								_pc(bI.SendKeyEvent, bI, ce, Enum.KeyCode.F, _F, game)
							end
						end
						function bN.performDefense(cd, ce, cg, ci)
							if S.Unloaded or not bN.canDefendNow() then
								return _F
							end
							local cj = bR()
							local ck = _ts(bu.PXParryMode or "Smart (Anim + Effect)")
							local cm = cd
							if ck == "Dodge Only" then
								cm = "Dodge"
							elseif ck == "Block Only" then
								cm = "Block"
							elseif ck == "Parry Only" then
								cm = "Parry"
							elseif ck == "Timed Counter" then
								cm = "Counter"
							end
							if cm == "Dodge" and bu.PXAutoDodge then
								if (cj - b7.LastDodgeAt) < 0.35 then
									return _F
								end
								b7.LastDodgeAt = cj
								local cn = _ts(bu.PXDodgeKey or "Q")
								bM.pressKeyInput(cn, 0.07)
								if bu.PXParryDebug then
									bU("Auto Dodge", _sf("Dodged %s", _ts(ce or "Attack")), 1.2)
								end
								return _T
							elseif cm == "Block" or (cm == "Parry" and bu.PXAutoBlock and not bu.PXAutoParry) then
								if (cj - b7.LastBlockAt) < 0.25 then
									return _F
								end
								b7.LastBlockAt = cj
								local cn = _mc(_tn(ci) or _tn(bu.PXBlockDuration) or 0.25, 0.1, 1.2)
								bN.setBlockState(_T)
								_tkd(cn, function()
									if not S.Unloaded then
										bN.setBlockState(_F)
									end
								end)
								if bu.PXParryDebug then
									bU("Auto Block", _sf("Blocked %s (%.2fs)", _ts(ce or "Attack"), cn), 1.2)
								end
								return _T
							elseif cm == "Counter" or bu.PXTimedCounter then
								if (cj - b7.LastCounterAt) < 0.35 then
									return _F
								end
								b7.LastCounterAt = cj
								b7.LastParryAt = cj
								bN.setBlockState(_T)
								_tkd(0.14, function()
									if S.Unloaded then
										return
									end
									bN.setBlockState(_F)
									_tkw(0.03)
									local cn = b2()
									local co = cg and b2(cg)
									if cn and co then
										local cp = co.Position
										cn.CFrame = _CF.lookAt(cn.Position, _vn(cp.X, cn.Position.Y, cp.Z))
									end
									if type(bK.performAttackSwing) == "function" then
										bK.performAttackSwing()
									else
										bM.sendLegacyLeftClick(_T)
										_tkd(0.06, bM.sendLegacyLeftClick, _F)
									end
								end)
								if bu.PXParryDebug then
									bU("Timed Counter", _sf("Countered %s", _ts(ce or "Attack")), 1.2)
								end
								return _T
							else
								if (cj - b7.LastParryAt) < 0.22 then
									return _F
								end
								b7.LastParryAt = cj
								local cn = _mc(_tn(ci) or 0.16, 0.08, 0.45)
								bN.setBlockState(_T)
								_tkd(cn, function()
									if not S.Unloaded then
										bN.setBlockState(_F)
									end
								end)
								if bu.PXParryDebug then
									bU("Auto Parry", _sf("Parried %s", _ts(ce or "Attack")), 1.2)
								end
								return _T
							end
						end
						function bN.onAnimationPlayed(cd, ce)
							if S.Unloaded or not ce then
								return
							end
							if
								not (
									bu.PXAutoParry
									or bu.PXAutoBlock
									or bu.PXAutoDodge
									or bu.PXTimedCounter
									or bu.PXParryLogger
								)
							then
								return
							end
							if not bN.canEntityHarmMe(cd) then
								return
							end
							local cg = b2()
							local ci = b2(cd)
							if not cg or not ci then
								return
							end
							local cj = (cg.Position - ci.Position).Magnitude
							local ck = _tn(bu.PXParryRange) or 22
							if cj > _mx(ck, 45) then
								return
							end
							local cm, cn, co, cp, cq = bN.classifyTrackAndState(cd, ce)
							if not bN.isNonCombatTrack(co) then
								bN.recordTimingLog(cd, cn, co, cq, cp, cj)
							end
							if not (bu.PXAutoParry or bu.PXAutoBlock or bu.PXAutoDodge or bu.PXTimedCounter) then
								return
							end
							if not cm then
								return
							end
							if cq > 5 or (cp > 0 and cp < 0.06) then
								return
							end
							local cr = _mc(_tn(bu.PXParryChance) or 100, 0, 100)
							if cr < 100 and math.random(1, 100) > cr then
								return
							end
							local cs = _mx(ck, _tn(cm.range) or ck)
							if cj > cs then
								return
							end
							local ct = (_tn(bu.PXParryDelayMs) or 0) / 1000
							local cu = bu.PXCombatPingComp and (bT() * 0.5) or 0
							local cv = (_tn(cm.when) or 0.18) + ct - cu
							local cw = _mc(cv, 0.01, 1.5)
							cc(ce)
							local cx = { cleanups = {}, thread = nil, cancelled = _F }
							b7.ActiveTracks[ce] = cx
							if bu.PXFeintDetection and not cm.ignore_feints and ce.Stopped then
								local cy = ce.Stopped:Once(function()
									if (_tn(ce.TimePosition) or 0) < ((_tn(cm.when) or 0.18) * 0.62) then
										cc(ce)
									end
								end)
								_tin(cx.cleanups, function()
									if cy and cy.Disconnect then
										cy:Disconnect()
									end
								end)
							end
							cx.thread = _tkd(cw, function()
								if cx.cancelled or S.Unloaded then
									return
								end
								b7.ActiveTracks[ce] = nil
								local cy = b2()
								local cz = b2(cd)
								if not cy or not cz then
									return
								end
								local cA = bN.inCombatHitbox(cz, cy, cs)
								if cA then
									local cB = cm.action or "Parry"
									if bu.PXTimedCounter then
										cB = "Counter"
									elseif bu.PXAutoDodge and cm.kind == "Critical" then
										cB = "Dodge"
									elseif bu.PXAutoBlock and not bu.PXAutoParry then
										cB = "Block"
									end
									bN.performDefense(cB, cm.name or co, cd, cm.duration)
								end
							end)
						end
						function bN.bindEntityAnimations(cd)
							if S.Unloaded or _tf(cd) ~= "Instance" then
								return
							end
							local ce = b0()
							if cd == ce or b7.EntityAnimConns[cd] then
								return
							end
							if not cd:IsA("Model") then
								return
							end
							local cg = cd:FindFirstChildOfClass("Humanoid")
							if not cg then
								return
							end
							local ci = cg:FindFirstChildOfClass("Animator") or cg
							if not ci or not ci.AnimationPlayed then
								return
							end
							local cj = {}
							_tin(
								cj,
								ci.AnimationPlayed:Connect(function(ck)
									if not S.Unloaded then
										_pc(bN.onAnimationPlayed, cd, ck)
									end
								end)
							)
							_tin(
								cj,
								cd.AncestryChanged:Connect(function(_, ck)
									if not ck then
										local cm = b7.EntityAnimConns[cd]
										b7.EntityAnimConns[cd] = nil
										if type(cm) == "table" then
											for _, c in _ip(cm) do
												_pc(c.Disconnect, c)
											end
										end
									end
								end)
							)
							b7.EntityAnimConns[cd] = cj
						end
						function bN.unbindAllEntities()
							for cd, ce in _pr(b7.EntityAnimConns) do
								if type(ce) == "table" then
									for _, c in _ip(ce) do
										_pc(c.Disconnect, c)
									end
								end
								b7.EntityAnimConns[cd] = nil
							end
							for cd in _pr(b7.ActiveTracks) do
								cc(cd)
							end
						end
						function bN.attachWorldWatchers()
							local function cd(ce)
								if not ce then
									return
								end
								for _, cg in _ip(ce:GetChildren()) do
									bN.bindEntityAnimations(cg)
								end
								bW(
									b7.Conns,
									"Watch_" .. ce.Name,
									ce.ChildAdded:Connect(function(cg)
										if S.Unloaded then
											return
										end
										task.defer(function()
											if not S.Unloaded and cg.Parent then
												bN.bindEntityAnimations(cg)
											end
										end)
									end)
								)
							end
							cd(workspace:FindFirstChild("Live"))
							cd(workspace:FindFirstChild("NPCs"))
							local ce = workspace:FindFirstChild("Effects")
							if ce then
								bW(
									b7.Conns,
									"WatchEffects",
									ce.ChildAdded:Connect(function(cg)
										if S.Unloaded then
											return
										end
										if
											not (
												bu.PXAutoParry
												or bu.PXAutoBlock
												or bu.PXAutoDodge
												or bu.PXTimedCounter
											)
										then
											return
										end
										if _ts(bu.PXParryMode) == "Anim Only" then
											return
										end
										local ci = _slw(cg.Name)
										local cj = _sfi(ci, "cero", 1, _T)
											or _sfi(ci, "bala", 1, _T)
											or _sfi(ci, "getsuga", 1, _T)
											or _sfi(ci, "slash", 1, _T)
											or _sfi(ci, "warning", 1, _T)
											or _sfi(ci, "indicator", 1, _T)
										if not cj then
											return
										end
										local ck = b2()
										local cm = cg:IsA("BasePart") and cg.Position
											or (cg:IsA("Model") and cg:GetPivot().Position)
										if
											ck
											and cm
											and (ck.Position - cm).Magnitude <= (_tn(bu.PXParryRange) or 22) + 12
										then
											local cn = (_sfi(ci, "cero", 1, _T) or _sfi(ci, "getsuga", 1, _T)) and "Dodge"
												or "Parry"
											bN.performDefense(cn, cg.Name, nil, 0.2)
										end
									end)
								)
							end
						end
					end
					do
						function bK.holdAttack(cc, cd)
							local ce = _ts(cc or "manual")
							b7.Holders[ce] = cd and _T or nil
							local cg = next(b7.Holders) ~= nil
							if cg ~= b7.HoldDown then
								b7.HoldDown = cg
								b7.LastHoldChangeAt = os.clock()
								bM.sendLegacyLeftClick(cg)
							end
						end
						function bK.refreshAttackHold()
							if b7.HoldDown and (os.clock() - b7.LastHoldChangeAt) >= 0.35 then
								b7.LastHoldChangeAt = os.clock()
								bM.sendLegacyLeftClick(_T)
							end
						end
						function bK.releaseAllHolds()
							table.clear(b7.Holders)
							if b7.HoldDown then
								b7.HoldDown = _F
								bM.sendLegacyLeftClick(_F)
							end
							if b7.IsBlocking then
								bN.setBlockState(_F)
							end
							if b7.IsMeditating then
								b7.IsMeditating = _F
								bM.sendInput(Enum.KeyCode.N, _F)
							end
						end
						function bK.equipWeapon()
							local cc = b0()
							local cd = b1(cc)
							if not cc or not cd or not bJ then
								return _F
							end
							if cc:GetAttribute("WeaponOut") then
								return _T
							end
							if cc:FindFirstChildOfClass("Tool") then
								return _T
							end
							if (os.clock() - (b7.LastWeaponPressAt or 0)) >= 2.5 then
								b7.LastWeaponPressAt = os.clock()
								bM.sendInput("Sheath", _T)
								_tkd(0.15, bM.sendInput, "Sheath", _F)
							end
							local bp = bJ:FindFirstChild("Backpack")
							if bp then
								for _, ce in _ip(bp:GetChildren()) do
									if ce:IsA("Tool") and not ce:GetAttribute("AbilityIcon") then
										_pc(cd.EquipTool, cd, ce)
										return _T
									end
								end
							end
							return _F
						end
						function bK.performAttackSwing()
							if bu.PXAutoWeaponDraw or bu.PXAutoSkillsEquip then
								bK.equipWeapon()
							end
							local cc = b0()
							local cd = cc and cc:FindFirstChildOfClass("Tool")
							if cd then
								_pc(cd.Activate, cd)
							end
							if bM.sendInput(Enum.UserInputType.MouseButton1, _T) then
								_tkd(0.08, bM.sendInput, Enum.UserInputType.MouseButton1, _F)
								return _T
							end
							local ce = bO("mouse1press")
							local cg = bO("mouse1release")
							local ci = bO("mouse1click")
							if type(ce) == "function" and type(cg) == "function" then
								_pc(ce)
								_tkd(0.02, function()
									_pc(cg)
								end)
								return _T
							elseif type(ci) == "function" then
								_pc(ci)
								return _T
							end
							if bH then
								_pc(function()
									bH:CaptureController()
									bH:Button1Down(_v2(0, 0))
									_tkw(0.02)
									bH:Button1Up(_v2(0, 0))
								end)
								return _T
							end
							return _F
						end
						function bK.getReiatsuInfo()
							local cc = b0()
							local cd, ce = nil, nil
							if cc then
								cd = _tn(
									cc:GetAttribute("Reiatsu")
										or cc:GetAttribute("SpiritEnergy")
										or cc:GetAttribute("Energy")
								)
								ce = _tn(
									cc:GetAttribute("MaxReiatsu")
										or cc:GetAttribute("MaxSpiritEnergy")
										or cc:GetAttribute("MaxEnergy")
								)
								if not cd then
									local cg = cc:FindFirstChild("Reiatsu") or cc:FindFirstChild("SpiritEnergy")
									if cg and (cg:IsA("NumberValue") or cg:IsA("IntValue")) then
										cd = _tn(cg.Value)
										local ci = cg:FindFirstChild("Max") or cc:FindFirstChild("MaxReiatsu")
										if ci and (ci:IsA("NumberValue") or ci:IsA("IntValue")) then
											ce = _tn(ci.Value)
										end
									end
								end
							end
							if not cd and bJ then
								cd = _tn(bJ:GetAttribute("Reiatsu"))
								ce = ce or _tn(bJ:GetAttribute("MaxReiatsu"))
							end
							local cg = (cd and ce and ce > 0) and ((cd / ce) * 100) or nil
							return {
								current = cd,
								max = ce,
								percent = cg,
								statTotal = type(bz.getPeroxideStat) == "function" and bz.getPeroxideStat("Reiatsu")
									or nil,
							}
						end
						function bK.stepReiatsuCharge()
							if not bu.PXAutoReiatsu or not b3() then
								if b7.IsMeditating then
									b7.IsMeditating = _F
									bM.sendInput(Enum.KeyCode.N, _F)
								end
								return
							end
							local cc = bK.getReiatsuInfo()
							if not cc.percent then
								return
							end
							local cd = _tn(bu.PXReiatsuThreshold) or 35
							local ce = b2()
							local cg = _F
							if ce and type(bz.findNearestMob) == "function" then
								local ci = bz.findNearestMob(28)
								if ci then
									cg = _T
								end
							end
							if cg or cc.percent >= 96 then
								if b7.IsMeditating then
									b7.IsMeditating = _F
									bM.sendInput(Enum.KeyCode.N, _F)
								end
								return
							end
							if cc.percent <= cd and (bR() - b7.LastReiatsuToggleAt) >= 1.8 then
								b7.LastReiatsuToggleAt = bR()
								b7.IsMeditating = _T
								bM.pressKeyInput(Enum.KeyCode.N, 0.25)
								bM.fireRemote("Meditate")
							end
						end
						function bK.ensureSprint()
							local cc = b1()
							if not cc or cc.Health <= 0 or cc.MoveDirection.Magnitude < 0.05 then
								return _F
							end
							local cd = bL.scanSprintController(_F)
							if cd and type(cd.IsRunning) == "function" and type(cd.RequestRun) == "function" then
								local ok, ce = _pc(cd.IsRunning)
								if ok and not ce then
									return _pc(cd.RequestRun)
								end
							end
							return _F
						end
						function bK.performDash()
							if not b3() then
								return _F
							end
							local cc = bR()
							local cd = _mx(0.25, _tn(bu.PXDashInterval) or 1.6)
							if (cc - b7.LastDashAt) < cd then
								return _F
							end
							b7.LastDashAt = cc
							if bu.PXDashCooldownBypass then
								bL.scanCombatGCTables(_T)
							end
							local ce = _ts(bu.PXDodgeKey or "Q")
							bM.pressKeyInput(ce, 0.07)
							return _T
						end
						function bK.resolveAimTarget(cc)
							local cd = type(cc) == "table" and cc or {}
							local ce = workspace.CurrentCamera
							local cg = b2()
							if not ce or not cg then
								return nil, nil
							end
							local ci = cd.mode
								or (bu.PXTargetLock and bu.PXTargetLockMode)
								or bu.PXSkillAimTarget
								or "Closest"
							local cj = cd.partName or bu.PXTargetLockPart or "HumanoidRootPart"
							local ck = _tn(cd.maxDist) or (bu.PXTargetLock and _tn(bu.PXTargetLockRange)) or 500
							local cm = _tn(cd.fov) or _tn(bu.PXSkillAimFov) or 180
							local cn = (ci == "Mouse" or ci == "Both" or ci == "Mobs" or ci == "Players")
							local co = bF and bF:GetMouseLocation() or _v2(0, 0)
							local cp = (
								ci == "Closest"
								or ci == "Mouse"
								or ci == "Players Only"
								or ci == "Players"
								or ci == "Both"
							)
							local cq = (
								ci == "Closest"
								or ci == "Mouse"
								or ci == "Mobs Only"
								or ci == "Mobs"
								or ci == "Both"
							)
							local cr, cs, ct = nil, nil, math.huge
							local function cu(cv)
								local cw = cv and cv:FindFirstChildOfClass("Humanoid")
								if not cw or cw.Health <= 0 then
									return
								end
								local cx = cv:FindFirstChild(cj)
									or cv:FindFirstChild("HumanoidRootPart")
									or cv:FindFirstChild("Head")
									or cv.PrimaryPart
								if not cx or not cx:IsA("BasePart") then
									return
								end
								local cy = (cx.Position - cg.Position).Magnitude
								if cy > ck then
									return
								end
								local cz = cy
								if cn then
									local vp, cA = ce:WorldToViewportPoint(cx.Position)
									if not cA then
										return
									end
									cz = (_v2(vp.X, vp.Y) - co).Magnitude
									if cz > cm then
										return
									end
								end
								if cz < ct then
									ct = cz
									cr = cx
									cs = cv
								end
							end
							if cp and bC then
								for _, cv in _ip(bC:GetPlayers()) do
									if cv ~= bJ and cv.Character then
										cu(cv.Character)
									end
								end
							end
							if cq and type(bz.getMobModels) == "function" then
								for _, cv in _ip(bz.getMobModels()) do
									cu(cv)
								end
							end
							return cr, cs
						end
						function bK.stepTargetLock()
							if not bu.PXTargetLock then
								b7.LockedTarget = nil
								return
							end
							if not b3() then
								return
							end
							local cc = workspace.CurrentCamera
							local cd = b2()
							if not cc or not cd then
								return
							end
							local ce, cg = b7.LockedTarget, nil
							if ce and (not ce.Parent or not b3(ce.Parent)) then
								ce = nil
								b7.LockedTarget = nil
							end
							if not ce then
								ce, cg = bK.resolveAimTarget()
								b7.LockedTarget = ce
							end
							if not ce then
								return
							end
							local ci = _tn(bu.PXSkillAimLead) or 0.15
							local cj = ce.Position + (ce.AssemblyLinearVelocity * ci)
							if bu.PXCameraLock then
								local ck = _mc(_tn(bu.PXTargetLockSmooth) or 0.45, 0.05, 1)
								cc.CFrame = cc.CFrame:Lerp(_CF.lookAt(cc.CFrame.Position, cj), ck)
							end
							if bu.PXTargetFace then
								cd.CFrame = _CF.lookAt(cd.Position, _vn(cj.X, cd.Position.Y, cj.Z))
							end
							if cg and cg.Parent then
								b7.LockedTarget = ce
							end
						end
						function bK.setErelanderBypass(cc)
							bu.PXCFrameBypass = cc == _T
							b7.ErelanderRunning = bu.PXCFrameBypass
							bX(b7.Conns, "ErelanderError")
							if not bu.PXCFrameBypass then
								return
							end
							if b9 and b9.ErrorMessageChanged then
								local cd = bq.TeleportService
								bW(
									b7.Conns,
									"ErelanderError",
									b9.ErrorMessageChanged:Connect(function()
										if S.Unloaded or not b7.ErelanderRunning or not cd or not bJ then
											return
										end
										_pc(function()
											if bC and #bC:GetPlayers() <= 1 then
												bJ:Kick("\nRejoining...")
												_tkw()
												cd:Teleport(game.PlaceId, bJ)
											else
												cd:TeleportToPlaceInstance(game.PlaceId, game.JobId, bJ)
											end
										end)
									end)
								)
							end
							_tks(function()
								local cd = workspace:FindFirstChild("NPCs")
								local ce = cd and cd:FindFirstChild("Erelander Lathrix")
								if not ce then
									bX(b7.Conns, "ErelanderError")
									b7.ErelanderRunning = _F
									return
								end
								while b7.ErelanderRunning and not S.Unloaded do
									local cg = b2()
									if cg and ce.Parent then
										_pc(function()
											cg.CFrame = ce:GetPivot() + _vn(0, 3, 0)
										end)
									end
									_tkw(0.5)
								end
								bX(b7.Conns, "ErelanderError")
							end)
						end
						function bK.stepHeartbeat(dt)
							if S.Unloaded then
								return
							end
							if b6.Scheduler then
								b6.Scheduler.step(dt)
							end
							local cc = b0()
							local cd = b1(cc)
							local ce = workspace:FindFirstChild("Live")
							local cg = ce and bJ and ce:FindFirstChild(bJ.Name)
							b7.AntiCheatStarting = cg ~= nil and cg:GetAttribute("AntiCheatStarting") ~= nil
							if bu.PXNoPlatformStand and cd and cd.PlatformStand then
								cd.PlatformStand = _F
							end
							if bu.PXCombatShiftlock and bJ then
								_pc(function()
									bJ.DevEnableMouseLock = _T
								end)
							end
							if bu.PXAutoWeaponDraw and b3() then
								bK.equipWeapon()
							end
							if bu.PXCombatM1Hold and b3() and not b4() then
								if (bR() - b7.LastM1HoldAt) >= 0.16 then
									b7.LastM1HoldAt = bR()
									bK.performAttackSwing()
								end
							end
							if bu.PXAutoSprint then
								bK.ensureSprint()
							end
							if bu.PXAutoDash and cd and cd.MoveDirection.Magnitude > 0.1 then
								bK.performDash()
							end
							if bu.PXDashCooldownBypass then
								bL.scanCombatGCTables(_T)
							end
							bK.refreshAttackHold()
							bK.stepReiatsuCharge()
						end
						function bK.stepRender(cc)
							if S.Unloaded then
								return
							end
							bK.stepTargetLock()
						end
						function bK.bindLocalLifecycle()
							if not bJ then
								return
							end
							local function cc(cd)
								if S.Unloaded then
									return
								end
								b7.IsMeditating = _F
								b7.IsBlocking = _F
								_tkd(1.2, function()
									if not S.Unloaded and cd and cd.Parent then
										if bu.PXActorBypass then
											bL.hookAntiCheatActors(cd)
										end
										bL.scanSprintController(_T)
									end
								end)
							end
							if bJ.Character then
								task.defer(cc, bJ.Character)
							end
							bW(b7.Conns, "LocalCharAdded", bJ.CharacterAdded:Connect(cc))
							bN.attachWorldWatchers()
						end
						function bK.unload()
							bK.releaseAllHolds()
							b7.ErelanderRunning = _F
							b7.LockedTarget = nil
							bN.unbindAllEntities()
							bY(b7.Conns)
						end
					end
					do
						local cc = bt.Combat
						if cc and type(cc.AddGroupbox) == "function" then
							local cd = cc:AddGroupbox("Auto Parry & Defense", "shield")
							if bV("PXAutoParry") then
								local ce = cd:AddToggle("PXAutoParry", {
									Text = "Auto Parry",
									Description = "Parries incoming Hollow, Arrancar, Shinigami & Quincy attacks",
									Default = bu.PXAutoParry,
									Callback = function(v)
										bu.PXAutoParry = v == _T
										if v then
											bN.attachWorldWatchers()
										end
									end,
								})
								if br and type(br.BindKeybind) == "function" then
									_pc(br.BindKeybind, br, ce, { Default = Enum.KeyCode.P, Mode = "Toggle" })
								end
							end
							if bV("PXParryMode") then
								cd:AddDropdown("PXParryMode", {
									Text = "Defense Mode",
									Description = "How incoming attacks are answered",
									Values = {
										"Smart (Anim + Effect)",
										"Parry Only",
										"Block Only",
										"Dodge Only",
										"Timed Counter",
										"Anim Only",
									},
									Default = bu.PXParryMode,
									Callback = function(v)
										bu.PXParryMode = _ts(v)
									end,
								})
							end
							if bV("PXParryRange") then
								cd:AddSlider("PXParryRange", {
									Text = "Parry Range",
									Description = "Maximum distance to react to attacks",
									Default = bu.PXParryRange,
									Min = 6,
									Max = 65,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										bu.PXParryRange = _tn(v) or 22
									end,
								})
							end
							if bV("PXParryDelayMs") then
								cd:AddSlider("PXParryDelayMs", {
									Text = "Timing Offset",
									Description = "Fine-tune reaction delay in milliseconds",
									Default = bu.PXParryDelayMs,
									Min = -150,
									Max = 250,
									Decimals = 0,
									Suffix = "ms",
									Callback = function(v)
										bu.PXParryDelayMs = _tn(v) or 0
									end,
								})
							end
							if bV("PXParryChance") then
								cd:AddSlider("PXParryChance", {
									Text = "Parry Chance",
									Description = "Probability of executing defensive action",
									Default = bu.PXParryChance,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										bu.PXParryChance = _tn(v) or 100
									end,
								})
							end
							if bV("PXAutoBlock") then
								cd:AddToggle("PXAutoBlock", {
									Text = "Auto Block",
									Description = "Holds block against incoming multi-hit barrages",
									Default = bu.PXAutoBlock,
									Callback = function(v)
										bu.PXAutoBlock = v == _T
										if not v and b7.IsBlocking then
											bN.setBlockState(_F)
										end
									end,
								})
							end
							if bV("PXBlockDuration") then
								cd:AddSlider("PXBlockDuration", {
									Text = "Block Hold Duration",
									Default = bu.PXBlockDuration,
									Min = 0.10,
									Max = 1.00,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										bu.PXBlockDuration = _tn(v) or 0.25
									end,
								})
							end
							if bV("PXAutoDodge") then
								cd:AddToggle("PXAutoDodge", {
									Text = "Auto Dodge",
									Description = "Dashes out of heavy criticals, Cero & guardbreaks",
									Default = bu.PXAutoDodge,
									Callback = function(v)
										bu.PXAutoDodge = v == _T
									end,
								})
							end
							if bV("PXTimedCounter") then
								cd:AddToggle("PXTimedCounter", {
									Text = "Timed Counter",
									Description = "Parries and immediately counter-swings at the attacker",
									Default = bu.PXTimedCounter,
									Callback = function(v)
										bu.PXTimedCounter = v == _T
									end,
								})
							end
							if bV("PXFeintDetection") then
								cd:AddToggle("PXFeintDetection", {
									Text = "Feint Detection",
									Description = "Cancels parry when enemy animation stops early",
									Default = bu.PXFeintDetection,
									Callback = function(v)
										bu.PXFeintDetection = v == _T
									end,
								})
							end
							if bV("PXParryPlayers") then
								cd:AddToggle("PXParryPlayers", {
									Text = "React to Players",
									Default = bu.PXParryPlayers,
									Callback = function(v)
										bu.PXParryPlayers = v == _T
									end,
								})
							end
							if bV("PXParryMobs") then
								cd:AddToggle("PXParryMobs", {
									Text = "React to Mobs & Bosses",
									Default = bu.PXParryMobs,
									Callback = function(v)
										bu.PXParryMobs = v == _T
									end,
								})
							end
							if bV("PXParryLogger") then
								cd:AddToggle("PXParryLogger", {
									Text = "Record Enemy Animations",
									Description = "Logs AnimationId, track name & speed for custom timings",
									Default = bu.PXParryLogger,
									Callback = function(v)
										bu.PXParryLogger = v == _T
										if v then
											bN.attachWorldWatchers()
										end
									end,
								})
							end
							if bV("PXParryDebug") then
								cd:AddToggle("PXParryDebug", {
									Text = "Parry Debug Notifications",
									Default = bu.PXParryDebug,
									Callback = function(v)
										bu.PXParryDebug = v == _T
									end,
								})
							end
							cd:AddButton({
								Text = "Copy Captured Anim Log",
								Description = "Copies recent captured enemy attack IDs to clipboard",
								Callback = function()
									local ce = bN.exportTimingLogText()
									local cg = bO("setclipboard")
									if type(cg) == "function" then
										_pc(cg, ce)
									end
									bU("Timing Log", "Captured " .. _ts(#b7.TimingLog) .. " animation events", 3)
								end,
							})
							cd:AddButton({
								Text = "Save / Reload Timings",
								Description = "Saves custom parry timings to KatalystHub/Peroxide/parry_timings.json",
								Callback = function()
									bN.saveTimings()
									local n = bN.loadTimings()
									bU("Timings", "Saved & loaded " .. _ts(n) .. " custom entries", 3)
								end,
							})
							local ce = cc:AddGroupbox("Reiatsu, Dash & Target Lock", "zap")
							if bV("PXAutoReiatsu") then
								ce:AddToggle("PXAutoReiatsu", {
									Text = "Auto Charge Reiatsu",
									Description = "Meditates when Reiatsu is low and no enemies are close",
									Default = bu.PXAutoReiatsu,
									Callback = function(v)
										bu.PXAutoReiatsu = v == _T
										if not v and b7.IsMeditating then
											b7.IsMeditating = _F
											bM.sendInput(Enum.KeyCode.N, _F)
										end
									end,
								})
							end
							if bV("PXReiatsuThreshold") then
								ce:AddSlider("PXReiatsuThreshold", {
									Text = "Charge Below Reiatsu",
									Default = bu.PXReiatsuThreshold,
									Min = 5,
									Max = 90,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										bu.PXReiatsuThreshold = _tn(v) or 35
									end,
								})
							end
							if bV("PXAutoWeaponDraw") then
								ce:AddToggle("PXAutoWeaponDraw", {
									Text = "Auto Draw Weapon",
									Description = "Keeps your Zanpakuto / weapon drawn in combat",
									Default = bu.PXAutoWeaponDraw,
									Callback = function(v)
										bu.PXAutoWeaponDraw = v == _T
									end,
								})
							end
							if bV("PXCombatM1Hold") then
								ce:AddToggle("PXCombatM1Hold", {
									Text = "Auto M1 Swing",
									Description = "Continuously performs light attacks",
									Default = bu.PXCombatM1Hold,
									Callback = function(v)
										bu.PXCombatM1Hold = v == _T
									end,
								})
							end
							if bV("PXCombatShiftlock") then
								ce:AddToggle("PXCombatShiftlock", {
									Text = "Force Shiftlock",
									Default = bu.PXCombatShiftlock,
									Callback = function(v)
										bu.PXCombatShiftlock = v == _T
									end,
								})
							end
							if bV("PXCombatPingComp") then
								ce:AddToggle("PXCombatPingComp", {
									Text = "Ping Compensation",
									Default = bu.PXCombatPingComp,
									Callback = function(v)
										bu.PXCombatPingComp = v == _T
									end,
								})
							end
							if bV("PXAutoDash") then
								ce:AddToggle("PXAutoDash", {
									Text = "Auto Dash / Flashstep",
									Description = "Triggers dash periodically while moving",
									Default = bu.PXAutoDash,
									Callback = function(v)
										bu.PXAutoDash = v == _T
									end,
								})
							end
							if bV("PXDashInterval") then
								ce:AddSlider("PXDashInterval", {
									Text = "Dash Interval",
									Default = bu.PXDashInterval,
									Min = 0.3,
									Max = 5.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										bu.PXDashInterval = _tn(v) or 1.6
									end,
								})
							end
							if bV("PXDashCooldownBypass") then
								ce:AddToggle("PXDashCooldownBypass", {
									Text = "Dash Cooldown Patch (GC)",
									Description = "Zeroes exposed client dash cooldown fields in GC",
									Default = bu.PXDashCooldownBypass,
									Callback = function(v)
										bu.PXDashCooldownBypass = v == _T
										if not v then
											bL.restoreGCCooldowns()
										else
											bL.scanCombatGCTables(_T)
										end
									end,
								})
							end
							if bV("PXTargetLock") then
								local cg = ce:AddToggle("PXTargetLock", {
									Text = "Target Aim / Lock",
									Description = "Locks GetMouse skills and optional camera onto target",
									Default = bu.PXTargetLock,
									Callback = function(v)
										bu.PXTargetLock = v == _T
										if v then
											bL.installGetMouseHook()
										elseif not bu.PXSkillAim then
											bL.restoreGetMouseHook()
										end
									end,
								})
								if br and type(br.BindKeybind) == "function" then
									_pc(br.BindKeybind, br, cg, { Default = Enum.KeyCode.T, Mode = "Toggle" })
								end
							end
							if bV("PXTargetLockMode") then
								ce:AddDropdown("PXTargetLockMode", {
									Text = "Lock Filter",
									Values = { "Closest", "Mouse", "Mobs", "Players", "Both" },
									Default = bu.PXTargetLockMode,
									Callback = function(v)
										bu.PXTargetLockMode = _ts(v)
									end,
								})
							end
							if bV("PXTargetLockPart") then
								ce:AddDropdown("PXTargetLockPart", {
									Text = "Lock Aim Part",
									Values = { "HumanoidRootPart", "Head", "UpperTorso", "Torso" },
									Default = bu.PXTargetLockPart,
									Callback = function(v)
										bu.PXTargetLockPart = _ts(v)
									end,
								})
							end
							if bV("PXTargetLockRange") then
								ce:AddSlider("PXTargetLockRange", {
									Text = "Target Lock Range",
									Default = bu.PXTargetLockRange,
									Min = 20,
									Max = 500,
									Decimals = 0,
									Suffix = "m",
									Callback = function(v)
										bu.PXTargetLockRange = _tn(v) or 120
									end,
								})
							end
							if bV("PXTargetLockSmooth") then
								ce:AddSlider("PXTargetLockSmooth", {
									Text = "Camera Lock Smooth",
									Default = bu.PXTargetLockSmooth,
									Min = 0.05,
									Max = 1.00,
									Decimals = 2,
									Callback = function(v)
										bu.PXTargetLockSmooth = _tn(v) or 0.45
									end,
								})
							end
							if bV("PXCameraLock") then
								ce:AddToggle("PXCameraLock", {
									Text = "Lock Camera to Target",
									Default = bu.PXCameraLock,
									Callback = function(v)
										bu.PXCameraLock = v == _T
									end,
								})
							end
							if bV("PXTargetFace") then
								ce:AddToggle("PXTargetFace", {
									Text = "Face Locked Target",
									Default = bu.PXTargetFace,
									Callback = function(v)
										bu.PXTargetFace = v == _T
									end,
								})
							end
							local cg = cc:AddGroupbox("Hooks & Anticheat Guards", "cpu")
							if bV("PXActorBypass") then
								cg:AddToggle("PXActorBypass", {
									Text = "Actor Property Trap Bypass",
									Description = "Disables PlatformStand/CFrame traps on actor VMs",
									Default = bu.PXActorBypass,
									Callback = function(v)
										bu.PXActorBypass = v == _T
										if v then
											bL.hookAntiCheatActors()
										end
									end,
								})
							end
							if bV("PXNoPlatformStand") then
								cg:AddToggle("PXNoPlatformStand", {
									Text = "Clear PlatformStand",
									Default = bu.PXNoPlatformStand,
									Callback = function(v)
										bu.PXNoPlatformStand = v == _T
									end,
								})
							end
							if bV("PXCFrameBypass") then
								cg:AddToggle("PXCFrameBypass", {
									Text = "Erelander Lathrix Bypass",
									Description = "Anchors bypass state near Erelander Lathrix NPC",
									Default = bu.PXCFrameBypass,
									Callback = function(v)
										bK.setErelanderBypass(v == _T)
									end,
								})
							end
							if bV("PXAntiKickHook") then
								cg:AddToggle("PXAntiKickHook", {
									Text = "Namecall Kick & Ban Guard",
									Description = "Blocks client Kick() and suspected telemetry remotes",
									Default = bu.PXAntiKickHook,
									Callback = function(v)
										bu.PXAntiKickHook = v == _T
										if v then
											bL.installNamecallHook()
										end
									end,
								})
							end
							if bV("PXRemotesSpyLog") then
								cg:AddToggle("PXRemotesSpyLog", {
									Text = "Log Outgoing Remotes",
									Description = "Records FireServer/InvokeServer calls in memory",
									Default = bu.PXRemotesSpyLog,
									Callback = function(v)
										bu.PXRemotesSpyLog = v == _T
									end,
								})
							end
							cg:AddButton({
								Text = "Refresh Hooks & GC Scan",
								Description = "Re-scans Remotes, Actor traps, Sprint & Combat GC tables",
								Callback = function()
									local ci = bM.scanContainers()
									local cj = bL.hookAntiCheatActors()
									local ck = bL.scanCombatGCTables(bu.PXDashCooldownBypass)
									bU("Hooks", _sf("Remotes=%d, Actors=%d, GC=%d", ci, cj, ck), 3)
								end,
							})
							cg:AddButton({
								Text = "Restore All Hooks",
								Description = "Restores original metamethods, GetMouse & connections",
								Callback = function()
									bL.restoreAllHooks()
									bK.releaseAllHolds()
									bU("Hooks", "All module hooks restored", 3)
								end,
							})
						end
						if S and type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "PeroxideCombatParryStep",
								fn = function(dt)
									bK.stepHeartbeat(dt)
								end,
							})
						end
						if S and type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, {
								name = "PeroxideCombatParryRender",
								fn = function(dt)
									bK.stepRender(dt)
								end,
							})
						end
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bK.unload()
								bL.restoreAllHooks()
							end)
						end
						if type(bA) == "function" then
							bA("Peroxide.InstallHooks", bL.installAllHooks)
							bA("Peroxide.BindLifecycle", bK.bindLocalLifecycle)
						else
							_pc(bL.installAllHooks)
							_pc(bK.bindLocalLifecycle)
						end
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bm)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bt = bq.Tabs or {}
					local S = bq.S or {
							Unloaded = _F,
							Connections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local bu = bq.State or S.State or {}
					local bw = bq.Connections or S.Connections or {}
					local bx = bq.Cache or {}
					local by = bq.Helpers or {}
					local bz = bq.GAME_DATA or {}
					local bA = bq.Players or game:GetService("Players")
					local bB = bq.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bC = bq.RunService or game:GetService("RunService")
					local bD = bq.TweenService or game:GetService("TweenService")
					local bE = bq.UserInputService or game:GetService("UserInputService")
					local bF = bq.TeleportService or game:GetService("TeleportService")
					local bG = bq.HttpService or game:GetService("HttpService")
					local bH = bq.VirtualUser or game:GetService("VirtualUser")
					local bI = bq.LocalPlayer or (bA and bA.LocalPlayer)
					local bJ = bq.safeCall
						or function(bK, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback: " .. _ts(bK)
							end
							return _pc(fn, ...)
						end
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					bx.DialogueConn = bx.DialogueConn or nil
					bq.FarmExt = bq.FarmExt or {}
					local bK = bq.FarmExt
					bK.Active = bK.Active or {}
					bK.Timers = bK.Timers or {}
					bK.FSM = bK.FSM
						or {
							Invasion = {
								Phase = "IDLE",
								LastPhaseAt = 0,
								LastNpcAt = 0,
								LastDialogueAt = 0,
								DialogueAttempts = 0,
								ActiveObjective = nil,
								VisitedObjectives = {},
								StallCount = 0,
								LastProgress = nil,
							},
							TimeGate = { Phase = "IDLE", LastQueueAt = 0, LastDodgeAt = 0, SafeOrigin = nil, InMatch = _F },
							Dungeon = { Phase = "IDLE", LastInteractAt = 0, WaveCount = 0, VisitedPortals = {} },
							Halloween = { Phase = "IDLE", VisitedNodes = {}, LastNodeAt = 0, CollectedCount = 0 },
							Money = { Phase = "IDLE", LastBoardAt = 0, DropoffWaitUntil = 0 },
							SoulGourd = { StatIndex = 1, LastStatVal = nil, LastCheckAt = 0 },
						}
					local function bL()
						if S.Unloaded then
							return _T
						end
						if br and br.Unloaded then
							return _T
						end
						return _F
					end
					local function bM()
						return os.clock()
					end
					local function bN(bO)
						if not br then
							return _F
						end
						if br.Options and br.Options[bO] ~= nil then
							return _F
						end
						if br.Toggles and br.Toggles[bO] ~= nil then
							return _F
						end
						return _T
					end
					local function bO(bP, bQ)
						if bK.Active[bP] ~= nil then
							return bK.Active[bP]
						end
						local bR = br and br.Flags
						if type(bR) == "table" and bR[bP] ~= nil then
							return bR[bP]
						end
						local bS = br and br.Options
						if type(bS) == "table" and type(bS[bP]) == "table" and bS[bP].Value ~= nil then
							return bS[bP].Value
						end
						if bu[bP] ~= nil then
							return bu[bP]
						end
						return bQ
					end
					local function bP(bQ, bR, bS)
						if br and type(br.Notify) == "function" then
							bJ(
								"Notify:" .. _ts(bQ),
								br.Notify,
								br,
								{ Title = _ts(bQ or "Peroxide"), Description = _ts(bR or ""), Time = _tn(bS) or 3 }
							)
						end
					end
					local function bQ(bR, bS)
						if bu[bR] == nil then
							bu[bR] = bS
						end
					end
					bQ("PXInvasionAutoObjective", _T)
					bQ("PXInvasionAutoLoot", _T)
					bQ("PXInvasionAutoRequeue", _T)
					bQ("PXInvasionAutoHop", _F)
					bQ("PXFactionTarget", {})
					bQ("PXFactionFarm", _F)
					bQ("PXTimeGateQueue", _F)
					bQ("PXTimeGateAuto", _F)
					bQ("PXTimeGateDodge", _T)
					bQ("PXTimeGateFightPlayers", _F)
					bQ("PXDungeonAuto", _F)
					bQ("PXRaidAuto", _F)
					bQ("PXDungeonLootRarity", "All")
					bQ("PXMenosFarm", _F)
					bQ("PXStormArrancar", _F)
					bQ("PXTimeBubbleFarm", _F)
					bQ("PXHalloweenPumpkin", _F)
					bQ("PXHalloweenCandy", _F)
					bQ("PXHalloweenTrickTreat", _F)
					bQ("PXHalloweenBoss", _F)
					bQ("PXAutoSelectSlotContinue", _F)
					bQ("PXSoulGourdCycleAll", _F)
					bQ("PXAutoEatInterval", 0.35)
					bQ("PXSpinCharacter", _F)
					local bR = {}
					do
						function bR.char(bS)
							local bT = bS or bI
							if _tf(bT) ~= "Instance" then
								return nil
							end
							return bT.Character
						end
						function bR.hum(bS)
							local bT = bS
							if bS == nil then
								bT = bR.char()
							elseif _tf(bS) == "Instance" and bS:IsA("Player") then
								bT = bS.Character
							end
							if _tf(bT) ~= "Instance" then
								return nil
							end
							return bT:FindFirstChildOfClass("Humanoid")
						end
						function bR.root(bS)
							local bT = bS
							if bS == nil then
								bT = bR.char()
							elseif _tf(bS) == "Instance" and bS:IsA("Player") then
								bT = bS.Character
							end
							if _tf(bT) ~= "Instance" then
								return nil
							end
							if bT:IsA("BasePart") then
								return bT
							end
							return bT:FindFirstChild("HumanoidRootPart")
								or bT:FindFirstChild("Torso")
								or bT:FindFirstChild("UpperTorso")
								or bT:FindFirstChildWhichIsA("BasePart")
						end
						function bR.alive(bS)
							local h = bR.hum(bS)
							if not h or h.Health <= 0 then
								return _F
							end
							return bR.root(bS) ~= nil
						end
						function bR.pos(bS)
							local r = bR.root(bS)
							return r and r.Position or nil
						end
						function bR.hpPercent(bS)
							local h = bR.hum(bS)
							if not h or h.MaxHealth <= 0 then
								return 0
							end
							return (h.Health / h.MaxHealth) * 100
						end
						function bR.rootOf(bS)
							if _tf(bS) ~= "Instance" then
								return nil
							end
							if bS:IsA("BasePart") then
								return bS
							end
							if bS:IsA("Model") then
								local bT = bS:FindFirstChild("HumanoidRootPart")
								if bT and bT:IsA("BasePart") then
									return bT
								end
								if bS.PrimaryPart then
									return bS.PrimaryPart
								end
								return bS:FindFirstChildWhichIsA("BasePart", _T)
							end
							if bS:IsA("Attachment") then
								return bS
							end
							return bS:FindFirstChildWhichIsA("BasePart", _T)
						end
						function bR.posOf(bS)
							if _tf(bS) ~= "Instance" then
								return nil
							end
							if bS:IsA("BasePart") then
								return bS.Position
							end
							if bS:IsA("Attachment") then
								return bS.WorldPosition
							end
							if bS:IsA("Model") then
								local bT = bS:FindFirstChild("HumanoidRootPart")
								if bT and bT:IsA("BasePart") then
									return bT.Position
								end
								if bS.PrimaryPart then
									return bS.PrimaryPart.Position
								end
								local ok, bU = _pc(bS.GetPivot, bS)
								if ok and _tf(bU) == "CFrame" then
									return bU.Position
								end
							end
							local bT = bS:FindFirstChildWhichIsA("BasePart", _T)
							return bT and bT.Position or nil
						end
						function bR.cframeOf(bS)
							if _tf(bS) ~= "Instance" then
								return nil
							end
							if bS:IsA("BasePart") then
								return bS.CFrame
							end
							if bS:IsA("Attachment") then
								return bS.WorldCFrame
							end
							if bS:IsA("Model") then
								local bT = bS:FindFirstChild("HumanoidRootPart")
								if bT and bT:IsA("BasePart") then
									return bT.CFrame
								end
								if bS.PrimaryPart then
									return bS.PrimaryPart.CFrame
								end
								local ok, bU = _pc(bS.GetPivot, bS)
								if ok and _tf(bU) == "CFrame" then
									return bU
								end
							end
							local bT = bS:FindFirstChildWhichIsA("BasePart", _T)
							return bT and bT.CFrame or nil
						end
						function bR.dist(a, b)
							return (a - b).Magnitude
						end
						function bR.flatDist(a, b)
							return _vn(a.X - b.X, 0, a.Z - b.Z).Magnitude
						end
						function bR.away(bS, bT, bU)
							if not bS or not bT then
								return _F
							end
							return (bS - bT).Magnitude > (bU or 0)
						end
						function bR.nearest(bS, bT, bU, bV)
							local bW = bU or bR.pos()
							if not bW then
								return nil, math.huge
							end
							local bX = bT or bR.posOf
							local bY = bV or math.huge
							local bZ = nil
							for _, b0 in _ip(bS or {}) do
								local p = bX(b0)
								if p then
									local d = (p - bW).Magnitude
									if d < bY then
										bY = d
										bZ = b0
									end
								end
							end
							return bZ, bY
						end
						function bR.byDistance(bS, bT, bU)
							local bV = bU or bR.pos()
							if not bV then
								return {}
							end
							local bW = bT or bR.posOf
							local bX = {}
							for _, bY in _ip(bS or {}) do
								local p = bW(bY)
								if p then
									bX[#bX + 1] = { item = bY, d = (p - bV).Magnitude }
								end
							end
							table.sort(bX, function(a, b)
								return a.d < b.d
							end)
							local bY = {}
							for bZ, b0 in _ip(bX) do
								bY[bZ] = b0.item
							end
							return bY
						end
						function bR.commas(bS)
							local n = _mf(_tn(bS) or 0)
							local bT = n < 0 and "-" or ""
							local bU = _ts(_ma(n))
							local bV = bU:reverse():gsub("(%d%d%d)", "%1,"):reverse()
							if bV:sub(1, 1) == "," then
								bV = bV:sub(2)
							end
							return bT .. bV
						end
						function bR.duration(bS)
							local bT = _mx(0, _mf(_tn(bS) or 0))
							local bU = _mf(bT / 3600)
							local bV = bT % 3600
							local bW = _mf(bV / 60)
							local bX = bT % 60
							if bU > 0 then
								return _sf("%dh %02dm", bU, bW)
							elseif bW > 0 then
								return _sf("%dm %02ds", bW, bX)
							end
							return _sf("%ds", bX)
						end
						function bR.studs(d)
							if d == nil or d == math.huge then
								return "-"
							end
							return _sf("%dm", _mf(d + 0.5))
						end
						function bR.hpText(h)
							if not h then
								return "-"
							end
							return _sf("%d/%d", _mf(h.Health + 0.5), _mf(h.MaxHealth + 0.5))
						end
						function bR.trim(bS)
							return (_ts(bS or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function bR.keys(bS, bT)
							local bU = {}
							for k in _pr(bS or {}) do
								bU[#bU + 1] = k
							end
							if not bT then
								table.sort(bU, function(a, b)
									return _ts(a) < _ts(b)
								end)
							end
							return bU
						end
						function bR.contains(bS, bT)
							for _, v in _ip(bS or {}) do
								if v == bT then
									return _T
								end
							end
							return _F
						end
						function bR.asSet(bS)
							local bT = {}
							if type(bS) ~= "table" then
								if bS ~= nil then
									bT[bS] = _T
								end
								return bT
							end
							for k, v in _pr(bS) do
								if type(k) == "number" then
									if v ~= nil then
										bT[v] = _T
									end
								elseif v then
									bT[k] = _T
								end
							end
							return bT
						end
						function bR.count(bS)
							local n = 0
							for _ in _pr(bS or {}) do
								n = n + 1
							end
							return n
						end
						function bR.waitUntil(bS, bT, bU, bV)
							local bW = bM()
							local bX = bT or 5
							local bY = bU or 0.1
							while (bM() - bW) < bX and not bL() do
								if bV and not bV() then
									return nil
								end
								local ok, bZ = _pc(bS)
								if ok and bZ then
									return bZ
								end
								_tkw(bY)
							end
							return nil
						end
						function bR.boundingTopCFrame(bS, bT)
							if _tf(bS) ~= "Instance" or not bS:IsA("Model") then
								return bR.cframeOf(bS)
							end
							local ok, cf, bU = _pc(bS.GetBoundingBox, bS)
							if ok and _tf(cf) == "CFrame" and _tf(bU) == "Vector3" then
								return _cf(cf.Position + _vn(0, (bU.Y * 0.5) + (bT or 3), 0))
							end
							return bR.cframeOf(bS)
						end
						function bR.parseVectorOrResolve(bS, bT)
							local s = _ts(bS or "")
							local x, y, z = s:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
							if x and y and z then
								return _vn(_tn(x), _tn(y), _tn(z))
							end
							local bU = _tf(bS) == "Instance" and bS or (type(bT) == "function" and bT(bS) or nil)
							if _tf(bU) == "Instance" then
								return bR.posOf(bU)
							end
							return nil
						end
						function bR.freezeModel(bS)
							if _tf(bS) ~= "Instance" then
								return
							end
							if bS:IsA("BasePart") then
								bS.Anchored = _T
								bS.CanCollide = _F
							end
							for _, bT in _ip(bS:GetDescendants()) do
								if bT:IsA("BasePart") then
									bT.Anchored = _T
									bT.CanCollide = _F
								end
							end
						end
						function bR.isHumanoidAncestorValid(bS)
							if _tf(bS) ~= "Instance" then
								return _F
							end
							local bT = bS.Parent
							if not bT then
								return _T
							end
							if bT:FindFirstChildOfClass("Humanoid") then
								return _T
							end
							local bU = bT.Parent
							if bU and bU ~= workspace then
								return bU:FindFirstChildOfClass("Humanoid") ~= nil
							end
							return _F
						end
						function bR.collectFolderChildren(bS, bT)
							local bU = workspace:FindFirstChild(bS)
							local bV = {}
							if not bU then
								return bV
							end
							for _, bW in _ip(bU:GetChildren()) do
								if not bT or bT(bW) then
									bV[#bV + 1] = bW
								end
							end
							return bV
						end
						function bR.waitForSpawnNear(bS, bT, bU, bV, bW)
							local bX = workspace:FindFirstChild(bS)
							if not bX or not bU then
								return nil, nil
							end
							local bY = bT or {}
							local bZ = bW or 6
							local b0 = bV or 60
							local b1 = bM()
							while bX.Parent and (bM() - b1) < bZ and not bL() do
								for _, b2 in _ip(bX:GetChildren()) do
									if not bY[b2] then
										local b3 = b2:FindFirstChildWhichIsA("ProximityPrompt", _T)
										local cf = bR.cframeOf(b3 and b3.Parent or b2)
										if cf and (cf.Position - bU).Magnitude < b0 then
											return cf, b3 or b2
										end
									end
								end
								_tkw(0.2)
							end
							return nil, nil
						end
						function bR.readAttributeStats(bS, bT, bU)
							if _tf(bS) ~= "Instance" then
								return 0
							end
							if bT ~= "All Stats" then
								return _tn(bS:GetAttribute(bT)) or 0
							end
							local bV = 0
							for _, bW in _ip(bU or { "Strength", "Vitality", "Spirit", "Agility" }) do
								bV = bV + (_tn(bS:GetAttribute(bW)) or 0)
							end
							return bV
						end
						function bR.findAccessoriesFolder()
							if bx.AccessoriesFolder and bx.AccessoriesFolder.Parent then
								return bx.AccessoriesFolder
							end
							for _, bS in _ip(bB:GetDescendants()) do
								if bS:IsA("Folder") and bS.Name == "Accessories" then
									local bT = bS:GetChildren()[1]
									if bT and bT:GetAttribute("Slot") ~= nil then
										bx.AccessoriesFolder = bS
										return bS
									end
								end
							end
							return nil
						end
						function bR.getLandmarkNames(bS, bT)
							local bU = {}
							local bV = {}
							local bW = bT or {}
							local bX = workspace:FindFirstChild(bS) or workspace
							for _, bY in _ip(bX:GetDescendants()) do
								if bY:IsA("BasePart") and not bU[bY.Name] and not bW[bY.Name] then
									bU[bY.Name] = _T
									bV[#bV + 1] = bY.Name
								end
							end
							table.sort(bV)
							return bV
						end
						function bR.nearestModelByPivot(bS, bT)
							local bU = bT or bR.pos()
							if not bU then
								return nil, math.huge
							end
							local bV = math.huge
							local bW = nil
							for _, bX in _ip(bS or {}) do
								local ok, bY = _pc(bX.GetPivot, bX)
								if ok and _tf(bY) == "CFrame" then
									local d = (bY.Position - bU).Magnitude
									if d < bV then
										bV = d
										bW = bX
									end
								end
							end
							return bW, bV
						end
					end
					bK.EntityUtil = bR
					local bS = {}
					local bT = {}
					local bU = {}
					local bV = {
						["Hollow"] = { "hollow", "fishbone", "acidwire", "shrieker", "demi" },
						["Menos"] = { "menos", "menos grande" },
						["Adjuchas"] = { "adjuchas", "gillians" },
						["Vasto Lorde"] = { "vasto", "vastolorde", "vasto lorde" },
						["Arrancar"] = { "arrancar", "fraccion", "espada", "hollow guard", "hollowguard", "car" },
						["Storm Arrancar"] = { "stormvastocar", "storm vastocar", "storm arrancar", "stormarrancar" },
						["Soul Reaper"] = {
							"soul reaper",
							"soulreaper",
							"shinigami",
							"rogue shinigami",
							"officer",
							"captain",
							"lieutenant",
							"gotei",
							"division",
						},
						["Quincy"] = { "quincy", "soldat", "sternritter", "wandenreich", "jager" },
						["Boss"] = {
							"orochi",
							"yuuki",
							"terumi",
							"hollow prince",
							"byakuya",
							"yamamoto",
							"kenpachi",
							"nnoitra",
							"starrk",
							"ulquiorra",
							"vanguard",
							"leader",
						},
						["Haunted"] = {
							"haunted",
							"headless",
							"pumpkin",
							"jack",
							"grim",
							"wraith",
							"phantom",
							"halloween",
							"vampire",
							"witch",
						},
					}
					do
						function bS.kind(bW)
							if _tf(bW) ~= "Instance" then
								return ""
							end
							local bX = _ts(bW.Name):gsub(
								"%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x$",
								""
							)
							bX = bX:match("^(.-)_{") or bX
							return bR.trim(bX)
						end
						function bS.isMob(bW)
							if _tf(bW) ~= "Instance" or not bW:IsA("Model") then
								return _F
							end
							local bX = bR.char()
							if bW == bX then
								return _F
							end
							if bI and bW.Name == bI.Name then
								return _F
							end
							if bA and bA:GetPlayerFromCharacter(bW) then
								return _F
							end
							return _T
						end
						function bS.alive(bW)
							if _tf(bW) ~= "Instance" then
								return _F
							end
							local h = bW:FindFirstChildOfClass("Humanoid")
							if not h or h.Health <= 0 then
								return _F
							end
							return bR.rootOf(bW) ~= nil
						end
						function bS.getLiveContainers()
							local bW = {}
							for _, bX in _ip({ "Live", "Entities", "Mobs", "Bosses" }) do
								local bY = workspace:FindFirstChild(bX)
								if bY then
									bW[#bW + 1] = bY
								end
							end
							if #bW == 0 then
								bW[1] = workspace
							end
							return bW
						end
						function bS.mobs(bW)
							local bX = {}
							local bY = {}
							for _, bZ in _ip(bS.getLiveContainers()) do
								for _, b0 in _ip(bZ:GetChildren()) do
									if not bY[b0] and bS.isMob(b0) then
										if not bW or bS.alive(b0) then
											bY[b0] = _T
											bX[#bX + 1] = b0
										end
									end
								end
							end
							return bX
						end
						function bS.kinds()
							local bW = {}
							local bX = {}
							for _, bY in _ip(bS.mobs(_F)) do
								local k = bS.kind(bY)
								if #k > 0 and not bW[k] then
									bW[k] = _T
									bX[#bX + 1] = k
								end
							end
							table.sort(bX)
							return bX
						end
						function bS.matchesFilter(bW, bX)
							if type(bX) ~= "table" or next(bX) == nil then
								return _T
							end
							local k = bS.kind(bW)
							if bX[k] == _T then
								return _T
							end
							local bY = _slw(k)
							for bZ, on in _pr(bX) do
								if on and _sfi(bY, _slw(_ts(bZ)), 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bS.nearest(bW, bX, bY)
							local bZ = bY or bR.pos()
							if not bZ then
								return nil, math.huge
							end
							local b0 = bX or math.huge
							local b1 = nil
							for _, b2 in _ip(bS.mobs(_T)) do
								if bS.matchesFilter(b2, bW) then
									local b3 = bR.posOf(b2)
									if b3 then
										local d = (b3 - bZ).Magnitude
										if d < b0 then
											b0 = d
											b1 = b2
										end
									end
								end
							end
							return b1, b0
						end
						function bS.findByPattern(bW, bX, bY)
							local bZ = bY or bR.pos()
							if not bZ then
								return nil, math.huge
							end
							local b0 = bX or math.huge
							local b1 = nil
							for _, b2 in _ip(bS.mobs(_T)) do
								local b3 = _slw(bS.kind(b2))
								local b4 = _slw(b2.Name)
								local b5 = _F
								for _, b6 in _ip(bW or {}) do
									local lp = _slw(b6)
									if _sfi(b3, lp, 1, _T) or _sfi(b4, lp, 1, _T) then
										b5 = _T
										break
									end
								end
								if b5 then
									local b6 = bR.posOf(b2)
									if b6 then
										local d = (b6 - bZ).Magnitude
										if d < b0 then
											b0 = d
											b1 = b2
										end
									end
								end
							end
							return b1, b0
						end
						function bS.matchesFaction(bW, bX)
							if type(bX) ~= "table" or next(bX) == nil then
								return _F
							end
							local bY = _slw(bS.kind(bW))
							if _sfi(bY, "humansoul", 1, _T) or _sfi(bY, "lost soul", 1, _T) then
								return _F
							end
							for bZ, on in _pr(bX) do
								if on then
									local b0 = bV[bZ]
									if b0 then
										for _, kw in _ip(b0) do
											if _sfi(bY, kw, 1, _T) then
												return _T
											end
										end
									elseif _sfi(bY, _slw(_ts(bZ)), 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function bS.nearestByFaction(bW, bX)
							local bY = bR.pos()
							if not bY then
								return nil, math.huge
							end
							local bZ = bX or math.huge
							local b0 = nil
							for _, b1 in _ip(bS.mobs(_T)) do
								if bS.matchesFaction(b1, bW) then
									local b2 = bR.posOf(b1)
									if b2 then
										local d = (b2 - bY).Magnitude
										if d < bZ then
											bZ = d
											b0 = b1
										end
									end
								end
							end
							return b0, bZ
						end
						function bS.npc(bW)
							if type(bW) ~= "string" or #bW == 0 then
								return nil
							end
							local bX = _slw(bW)
							for _, bY in _ip({ "NPCs", "NPCS", "Npcs", "Interactables", "SpiritRealms" }) do
								local bZ = workspace:FindFirstChild(bY)
								if bZ then
									local b0 = bZ:FindFirstChild(bW)
									if b0 then
										return b0
									end
									local b1 = (bY == "SpiritRealms") and bZ:GetDescendants() or bZ:GetChildren()
									for _, b2 in _ip(b1) do
										if _slw(b2.Name) == bX or _sfi(_slw(b2.Name), bX, 1, _T) then
											return b2
										end
									end
								end
							end
							return nil
						end
						function bS.npcNames()
							local bW = {}
							local bX = {}
							for _, bY in _ip({ "NPCs", "NPCS", "Npcs", "Interactables" }) do
								local bZ = workspace:FindFirstChild(bY)
								if bZ then
									for _, b0 in _ip(bZ:GetChildren()) do
										if (b0:IsA("Model") or b0:IsA("BasePart")) and not bW[b0.Name] then
											bW[b0.Name] = _T
											bX[#bX + 1] = b0.Name
										end
									end
								end
							end
							table.sort(bX)
							return bX
						end
						function bS.bodies()
							local bW = {}
							local bX = {}
							for _, bY in _ip({ "Effects", "Bodies", "Corpses", "Live" }) do
								local bZ = workspace:FindFirstChild(bY)
								if bZ then
									for _, b0 in _ip(bZ:GetChildren()) do
										if (b0:IsA("Model") or b0:IsA("BasePart")) and not bX[b0] then
											local b1 = b0:FindFirstChild("IllynHsnos") or b0:GetAttribute("Eating")
											if not b1 then
												local b2 = (bY == "Bodies" or bY == "Corpses")
												if not b2 then
													local b3 = b0:FindFirstChildWhichIsA("ProximityPrompt", _T)
													if b3 then
														local b4 = _slw(b3.ActionText or "")
														local b5 = _slw(b0.Name)
														if
															_sfi(b4, "eat", 1, _T)
															or _sfi(b5, "hollow", 1, _T)
															or _sfi(b5, "body", 1, _T)
															or _sfi(b5, "corpse", 1, _T)
															or _sfi(b5, "menos", 1, _T)
														then
															b2 = _T
														end
													end
												end
												if b2 then
													bX[b0] = _T
													bW[#bW + 1] = b0
												end
											end
										end
									end
								end
							end
							return bW
						end
					end
					bK.Mobs = bS
					do
						local bW = 0
						local bX = 0
						local bY = 0
						function bT.sendInput(bZ, b0)
							if type(by.sendPeroxideInput) == "function" then
								return by.sendPeroxideInput(bZ, b0)
							end
							local b1 = bB:FindFirstChild("Remotes")
							local b2 = b1 and b1:FindFirstChild("Input")
							if b2 and b2:IsA("RemoteEvent") then
								bJ(
									"CombatInput",
									b2.FireServer,
									b2,
									{
										InputState = b0 and Enum.UserInputState.Begin or Enum.UserInputState.End,
										Pressing = b0 == _T,
										Key = bZ,
									}
								)
								return _T
							end
							return _F
						end
						function bT.press(bZ, b0)
							bT.sendInput(bZ, _T)
							_tkd(b0 or 0.15, bT.sendInput, bZ, _F)
						end
						function bT.ensureWeaponOut()
							local bZ = bR.char()
							local b0 = bR.hum(bZ)
							if not bZ or not b0 or b0.Health <= 0 or not bI then
								return
							end
							if bZ:GetAttribute("WeaponOut") then
								return
							end
							if bZ:FindFirstChildOfClass("Tool") then
								return
							end
							if (bM() - bW) >= 2.5 then
								bW = bM()
								bT.press("Sheath", 0.15)
							end
							local b1 = bI:FindFirstChild("Backpack")
							if not b1 then
								return
							end
							for _, b2 in _ip(b1:GetChildren()) do
								if b2:IsA("Tool") and not b2:GetAttribute("AbilityIcon") then
									_pc(b0.EquipTool, b0, b2)
									return
								end
							end
						end
						function bT.swing()
							if type(by.performAttackSwing) == "function" then
								by.performAttackSwing()
								return
							end
							bT.ensureWeaponOut()
							local bZ = bR.char()
							local b0 = bZ and bZ:FindFirstChildOfClass("Tool")
							if b0 then
								_pc(b0.Activate, b0)
							end
							if bT.sendInput(Enum.UserInputType.MouseButton1, _T) then
								_tkd(0.08, bT.sendInput, Enum.UserInputType.MouseButton1, _F)
								return
							end
							if bH then
								bJ("VirtualSwing", function()
									bH:CaptureController()
									bH:Button1Down(_v2(0, 0))
									_tkw(0.02)
									bH:Button1Up(_v2(0, 0))
								end)
							end
						end
						function bT.castSkill(bZ)
							if type(bZ) ~= "string" or #bZ == 0 or not bI then
								return
							end
							local b0 = bR.char()
							local b1 = bR.hum(b0)
							local b2 = bI:FindFirstChild("Backpack")
							local b3 = (b0 and b0:FindFirstChild(bZ)) or (b2 and b2:FindFirstChild(bZ))
							if b3 and b3:IsA("Tool") and b1 and b1.Health > 0 then
								if b3.Parent ~= b0 then
									_pc(b1.EquipTool, b1, b3)
								end
								_pc(b3.Activate, b3)
								return
							end
							bT.press(bZ, 0.15)
						end
						function bT.stepAutoSkills()
							if not bO("PXAutoSkills", _F) then
								return
							end
							local bZ = bM()
							if bZ < bX then
								return
							end
							local b0 = bO("PXAutoSkillsPick", {})
							local b1 = {}
							if type(b0) == "table" then
								for b2, on in _pr(b0) do
									if on then
										b1[#b1 + 1] = b2
									end
								end
							end
							if #b1 == 0 then
								return
							end
							local b2 = _tn(bO("PXAutoSkillsRange", 45)) or 45
							if bO("PXAutoSkillsNear", _T) and not bS.nearest(nil, b2) then
								return
							end
							if bO("PXAutoSkillsEquip", _T) then
								bT.ensureWeaponOut()
							end
							bY = (bY % #b1) + 1
							bT.castSkill(b1[bY])
							local b3 = _tn(bO("PXAutoSkillsGap", 2.0)) or 2.0
							bX = bZ + _mx(0.2, b3)
						end
						function bT.buildTweenOpts(bZ)
							return { method = bO("PXMob", "Teleport"), speed = bZ
								or _tn(bO("PXInvasionSpeed", 140))
								or 140 }
						end
						function bT.computeFarmCFrame(bZ, b0, b1)
							if type(by.computeFarmCFrame) == "function" then
								return by.computeFarmCFrame(bZ, b0, b1)
							end
							local d = b1 or 4
							if b0 == "Above" then
								return _cf(bZ.Position + _vn(0, d, 0), bZ.Position)
							elseif b0 == "Below" then
								return _cf(bZ.Position - _vn(0, d, 0), bZ.Position)
							elseif b0 == "In Front" then
								return _cf((bZ.CFrame * _cf(0, 0, -d)).Position, bZ.Position)
							end
							return _cf((bZ.CFrame * _cf(0, 0, d)).Position, bZ.Position)
						end
						function bT.cancelTween()
							if bx.ActiveTween then
								_pc(function()
									bx.ActiveTween:Cancel()
								end)
								bx.ActiveTween = nil
							end
						end
						function bT.moveTo(bZ, b0, b1)
							local b2 = bR.root()
							if not b2 or _tf(bZ) ~= "CFrame" then
								return
							end
							if bO("PXAcBypass", _F) then
								_pc(function()
									b2.AssemblyLinearVelocity = _V3.zero
									b2.AssemblyAngularVelocity = _V3.zero
								end)
							end
							local b3 = b0 or bO("PXMob", "Teleport")
							local b4 = b1 or _tn(bO("PXInvasionSpeed", 140)) or 140
							if b3 == "Tween" and bD then
								bT.cancelTween()
								local b5 = (b2.Position - bZ.Position).Magnitude
								if b5 < 6 then
									b2.CFrame = bZ
									return
								end
								local b6 = _mc(b5 / _mx(10, b4), 0.05, 12)
								local tw = bD:Create(b2, _tw(b6, Enum.EasingStyle.Linear), { CFrame = bZ })
								bx.ActiveTween = tw
								tw:Play()
							else
								b2.CFrame = bZ
							end
						end
						function bT.stepSpin()
							if not bO("PXSpinCharacter", _F) then
								return
							end
							local bZ = bR.root()
							if bZ then
								bZ.CFrame = bZ.CFrame * _ca(0, 0.69813170079773179, 0)
							end
						end
						function bT.stepBunnyHop()
							if not bO("PXBunnyHop", _F) then
								return
							end
							local bZ = bR.hum()
							if
								bZ
								and bZ.Health > 0
								and bZ.MoveDirection.Magnitude > 0
								and bZ.FloorMaterial ~= Enum.Material.Air
							then
								bZ:ChangeState(Enum.HumanoidStateType.Jumping)
							end
						end
						function bT.stepJumpUnlock()
							if not bO("PXJumpUnlock", _F) then
								return
							end
							local bZ = bR.hum()
							if not bZ then
								return
							end
							_pc(function()
								bZ:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
								bZ:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
								bZ:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
								if bZ.UseJumpPower and bZ.JumpPower <= 0 then
									bZ.JumpPower = 50
								elseif not bZ.UseJumpPower and bZ.JumpHeight <= 0 then
									bZ.JumpHeight = 7.2
								end
							end)
						end
						function bT.stepNoSlow(dt)
							if not bO("PXNoSlow", _F) then
								return
							end
							local bZ = bR.hum()
							local b0 = bR.root()
							if bZ and b0 and bZ.Health > 0 then
								if bZ.WalkSpeed < 16 and bZ.MoveDirection.Magnitude > 0 then
									local b1 = (16 - bZ.WalkSpeed) * _mn(dt or 0.016, 0.05)
									b0.CFrame = b0.CFrame + (bZ.MoveDirection * b1)
								end
							end
						end
						function bT.engageTarget(bZ, b0, b1)
							if not bS.alive(bZ) then
								return _F
							end
							local b2 = bR.rootOf(bZ)
							if not b2 then
								return _F
							end
							local b3 = b0 or bO("PXMobRadius", "Behind")
							local b4 = b1 or _tn(bO("PXMobDistance", 4.0)) or 4.0
							local b5 = bT.computeFarmCFrame(b2, b3, b4)
							bT.moveTo(b5)
							bT.swing()
							bT.stepAutoSkills()
							return _T
						end
					end
					bK.Combat = bT
					do
						function bU.ensureListener()
							if bx.DialogueConn then
								return
							end
							local bW = bB:FindFirstChild("Remotes")
							local bX = (bW and (bW:FindFirstChild("Dialogue") or bW:FindFirstChild("NpcDialogue")))
								or bB:FindFirstChild("Dialogue", _T)
							if bX and bX:IsA("RemoteEvent") and bX.OnClientEvent then
								bx.DialogueConn = bX.OnClientEvent:Connect(function(bY)
									if type(bY) ~= "table" then
										return
									end
									bx.LastDialogue = {
										npc = bY.Npc,
										text = bY.Text or bY.Dialogue or bY.Message,
										responses = bY.rESPONSES or bY.Responses or {},
										at = bM(),
									}
								end)
							end
						end
						function bU.getRecentResponses(bW, bX)
							local bY = bx.LastDialogue
							if not bY or (bM() - (bY.at or 0)) > (bX or 6) then
								return {}
							end
							if bW ~= nil and bY.npc ~= nil and bY.npc ~= bW then
								return {}
							end
							return type(bY.responses) == "table" and bY.responses or {}
						end
						function bU.resolveNpcId(bW)
							if _tf(bW) == "Instance" then
								return bW:GetAttribute("NPCID")
									or bW:GetAttribute("npcId")
									or bW:GetAttribute("NpcName")
									or bW.Name
							end
							return bW
						end
						function bU.sendChoice(bW, bX)
							local bY = bB:FindFirstChild("Remotes")
							local bZ = (bY and (bY:FindFirstChild("Dialogue") or bY:FindFirstChild("NpcDialogue")))
								or bB:FindFirstChild("Dialogue", _T)
							if bZ and bZ:IsA("RemoteEvent") then
								bJ("DialogueChoice", bZ.FireServer, bZ, { Npc = bU.resolveNpcId(bW), rESPONSE = bX })
								return _T
							end
							return _F
						end
						function bU.chooseKeywords(bW, bX, bY)
							bU.ensureListener()
							local bZ = bM() + (bY or 2.0)
							while bM() < bZ and not bL() do
								local b0 = bU.getRecentResponses(nil, 6)
								for _, b1 in _ip(b0) do
									if type(b1) == "string" then
										local b2 = _slw(b1)
										for _, kw in _ip(bX) do
											if _sfi(b2, _slw(kw), 1, _T) then
												local b3 = bx.LastDialogue
												bU.sendChoice((b3 and b3.npc) or bW, b1)
												return b1
											end
										end
									end
								end
								_tkw(0.15)
							end
							return nil
						end
						function bU.triggerPrompt(bW, bX)
							if _tf(bW) ~= "Instance" then
								return _F
							end
							bU.ensureListener()
							if bW:IsA("ProximityPrompt") then
								if type(fireproximityprompt) == "function" then
									return (_pc(fireproximityprompt, bW))
								end
								return _F
							end
							if bW:IsA("ClickDetector") then
								if type(fireclickdetector) == "function" then
									return (_pc(fireclickdetector, bW))
								end
								return _F
							end
							local bY = bM() + (bX or 1.2)
							while bM() <= bY and not bL() do
								local bZ = bW:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bZ and type(fireproximityprompt) == "function" then
									local ok = _pc(fireproximityprompt, bZ)
									if ok then
										return _T
									end
								end
								local b0 = bW:FindFirstChildWhichIsA("ClickDetector", _T)
								if b0 and type(fireclickdetector) == "function" then
									local ok = _pc(fireclickdetector, b0)
									if ok then
										return _T
									end
								end
								if bX == nil or bX <= 0 then
									break
								end
								_tkw(0.15)
							end
							return _F
						end
						function bU.touchObject(bW)
							local bX = bR.root()
							if not bX or _tf(bW) ~= "Instance" then
								return _F
							end
							local bY = bW:IsA("BasePart") and bW or bW:FindFirstChildWhichIsA("BasePart", _T)
							if not bY then
								return _F
							end
							if type(firetouchinterest) == "function" then
								_pc(firetouchinterest, bX, bY, 0)
								_pc(firetouchinterest, bX, bY, 1)
								return _T
							end
							return _F
						end
						function bU.readJobStats()
							if not bI then
								return "", 0
							end
							local bW = bI:FindFirstChild("Stats")
							if not bW then
								return "", 0
							end
							local bX = bW:FindFirstChild("Job")
							if not bX then
								return "", 0
							end
							local bY = bX:FindFirstChild("JobName")
							local bZ = bX:FindFirstChild("Progress")
							local b0 = (bY and bY.Value) or ""
							local b1 = (bZ and bZ.Value) or 0
							return _ts(b0), _tn(b1) or 0
						end
					end
					bK.Dialogue = bU
					local bW = {}
					do
						local bX = "KatalystHub"
						local bY = "KatalystHub/Peroxide"
						local bZ = "KatalystHub/Peroxide/slot.txt"
						local b0 = "KatalystHub/Peroxide/invasion.txt"
						local function b1()
							if type(isfolder) == "function" and type(makefolder) == "function" then
								_pc(function()
									if not isfolder(bX) then
										makefolder(bX)
									end
									if not isfolder(bY) then
										makefolder(bY)
									end
								end)
							end
						end
						function bW.writeSlot(b2)
							if type(writefile) ~= "function" then
								return _F
							end
							b1()
							local b3 = (b2 and b2 ~= "Off") and _ts(b2) or ""
							return (_pc(writefile, bZ, b3))
						end
						function bW.readSlot()
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return ""
							end
							if not isfile(bZ) then
								return ""
							end
							local ok, b2 = _pc(readfile, bZ)
							if not ok or type(b2) ~= "string" then
								return ""
							end
							return bR.trim(b2)
						end
						function bW.writeInvasion(b2)
							if type(writefile) ~= "function" then
								return _F
							end
							b1()
							return (_pc(writefile, b0, b2 and "on" or ""))
						end
						function bW.readInvasion()
							if type(isfile) ~= "function" or type(readfile) ~= "function" then
								return _F
							end
							if not isfile(b0) then
								return _F
							end
							local ok, b2 = _pc(readfile, b0)
							if not ok or type(b2) ~= "string" then
								return _F
							end
							return bR.trim(b2) == "on"
						end
						function bW.fireButtonConnections(b2)
							if _tf(b2) ~= "Instance" or type(getconnections) ~= "function" then
								return _F
							end
							local b3 = _F
							for _, b4 in _ip({ "MouseButton1Click", "Activated" }) do
								local b5, b6 = _pc(function()
									return b2[b4]
								end)
								if b5 and b6 then
									local b7, b8 = _pc(getconnections, b6)
									if b7 and type(b8) == "table" then
										for _, b9 in _ip(b8) do
											local b_ = _pc(function()
												b9:Fire()
											end)
											if not b_ and b9.Function then
												_pc(b9.Function)
											end
											b3 = _T
										end
									end
								end
							end
							return b3
						end
						function bW.stepAutoSelectSlot()
							if not bO("PXAutoSelectSlotContinue", _F) and not bO("AutoSelectSlot", _F) then
								return
							end
							local b2 = bO("CharacterSlot", bu.CharacterSlot or "Off")
							if b2 == "Off" or b2 == "" then
								b2 = bW.readSlot()
							end
							local pg = bI and bI:FindFirstChild("PlayerGui")
							if not pg then
								return
							end
							for _, b3 in _ip(pg:GetChildren()) do
								if b3:IsA("ScreenGui") and b3.Enabled then
									local b4 = b3:FindFirstChild("Menu", _T)
									if b4 and b4:IsA("GuiObject") and b4.Visible then
										if #b2 == 1 then
											local b5 = b4:FindFirstChild(b2, _T) or b4:FindFirstChild("Slot" .. b2, _T)
											if
												b5
												and (b5:IsA("TextButton") or b5:IsA("ImageButton"))
												and b5.Visible
											then
												bW.fireButtonConnections(b5)
											end
										end
										local b5 = b4:FindFirstChild("Continue", _T)
										if b5 and (b5:IsA("TextButton") or b5:IsA("ImageButton")) and b5.Visible then
											bW.fireButtonConnections(b5)
											return
										end
									end
								end
							end
						end
					end
					bK.Persistence = bW
					local bX = {}
					do
						local bY = bz.InvasionNpcs or { "Xavier", "Captain Tojo", "General Alberich" }
						local bZ = {
							"killing spree",
							"invasion",
							"solo",
							"accept",
							"yes",
							"ready",
							"start",
							"begin",
							"enter",
							"confirm",
						}
						local function b0()
							local pg = bI and bI:FindFirstChild("PlayerGui")
							if not pg then
								return ""
							end
							local b1 = {}
							for _, b2 in _ip(pg:GetDescendants()) do
								if b2:IsA("TextLabel") and b2.Visible and #b2.Text > 0 then
									local b3 = _slw(b2.Name)
									local b4 = _slw(b2.Text)
									if
										_sfi(b3, "invasion", 1, _T)
										or _sfi(b3, "objective", 1, _T)
										or _sfi(b3, "quest", 1, _T)
										or _sfi(b3, "mission", 1, _T)
										or _sfi(b4, "invasion", 1, _T)
										or _sfi(b4, "killing spree", 1, _T)
										or _sfi(b4, "crystal", 1, _T)
										or _sfi(b4, "rescue", 1, _T)
										or _sfi(b4, "eliminate", 1, _T)
										or _sfi(b4, "defeat", 1, _T)
										or _sfi(b4, "extract", 1, _T)
									then
										b1[#b1 + 1] = b2.Text
									end
								end
							end
							return _tcc(b1, " | ")
						end
						function bX.isInsideInvasion()
							if not bI then
								return _F
							end
							if bI:GetAttribute("Invasion") ~= nil then
								return _T
							end
							local b1 = bU.readJobStats()
							local lj = _slw(b1)
							if
								_sfi(lj, "invasion", 1, _T)
								or _sfi(lj, "spree", 1, _T)
								or _sfi(lj, "vanguard", 1, _T)
								or _sfi(lj, "crystal", 1, _T)
								or _sfi(lj, "rescue", 1, _T)
							then
								return _T
							end
							for _, b2 in _ip({ "Invasion", "InvasionObjectives", "Objectives" }) do
								local f = workspace:FindFirstChild(b2)
								if f and #f:GetChildren() > 0 then
									return _T
								end
							end
							return _F
						end
						function bX.inspectRewardBox(b1)
							if _tf(b1) ~= "Instance" then
								return _F, _F, _F, nil
							end
							local b2 = _tn(b1:GetAttribute("Itemcount")) or 0
							local b3, b4, b5 = _F, _F, _F
							local b6 = nil
							for i = 1, b2 do
								local b7 = b1:GetAttribute("Item" .. _ts(i))
								local b8 = b1:GetAttribute("Rarity" .. _ts(i))
								if type(b7) == "string" then
									local li = _slw(b7)
									if
										_sfi(li, "product", 1, _T)
										or _sfi(li, "essence", 1, _T)
										or _sfi(li, "hog", 1, _T)
									then
										b3 = _T
										b6 = b6 or b7
									end
									if b8 == "Legendary" then
										b4 = _T
										b6 = b6 or b7
									elseif b8 == "Godly" then
										b5 = _T
										b6 = b7
									end
								end
							end
							local ln = _slw(b1.Name)
							if not b4 and _sfi(ln, "legendary", 1, _T) then
								b4 = _T
							end
							if not b5 and _sfi(ln, "godly", 1, _T) then
								b5 = _T
							end
							if not b3 and _sfi(ln, "product", 1, _T) then
								b3 = _T
							end
							return b3, b4, b5, b6
						end
						function bX.findLootBox(b1)
							local b2 = bR.pos()
							if not b2 then
								return nil
							end
							local b3, b4 = nil, 450
							local b5 = b1 or bO("PXDungeonLootRarity", "All")
							for _, b6 in _ip({ "Effects", "RewardBoxes", "Chests", "Drops" }) do
								local b7 = workspace:FindFirstChild(b6)
								if b7 then
									for _, b8 in _ip(b7:GetChildren()) do
										local b9 = _ssb(b8.Name, 1, 10) == "RewardBox_"
											or b6 == "RewardBoxes"
											or b6 == "Chests"
										if b9 then
											local b_ = b8:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if b_ then
												local ca, cb, cc = bX.inspectRewardBox(b8)
												local cd = _T
												if b5 == "Godly Only" then
													cd = cc
												elseif b5 == "Legendary+" then
													cd = cb or cc
												elseif b5 == "Products & Essences" then
													cd = ca or cc
												end
												if cd then
													local p = bR.posOf(b8)
													if p then
														local d = (p - b2).Magnitude
														if d < b4 then
															b4 = d
															b3 = b8
														end
													end
												end
											end
										end
									end
								end
							end
							return b3
						end
						function bX.findObjectiveNode()
							local b1 = bR.pos()
							if not b1 then
								return nil, nil
							end
							local b2 = bK.FSM.Invasion
							for _, b3 in _ip({ "InvasionObjectives", "Objectives", "Invasion", "Interactables", "Effects" }) do
								local b4 = workspace:FindFirstChild(b3)
								if b4 then
									local b5, b6, b7 = nil, nil, math.huge
									for _, b8 in _ip(b4:GetChildren()) do
										if not b2.VisitedObjectives[b8] then
											local b9 = _slw(b8.Name)
											local b_ = b8:FindFirstChildWhichIsA("ProximityPrompt", _T)
											local ca = b8:FindFirstChildOfClass("Humanoid")
											local cb = nil
											if
												_sfi(b9, "crystal", 1, _T)
												or _sfi(b9, "pillar", 1, _T)
												or _sfi(b9, "core", 1, _T)
											then
												cb = (ca and ca.Health > 0) and "DESTROY" or (b_ and "INTERACT" or nil)
											elseif
												_sfi(b9, "portal", 1, _T)
												or _sfi(b9, "extract", 1, _T)
												or _sfi(b9, "exit", 1, _T)
											then
												if b_ then
													cb = "EXTRACT"
												end
											elseif
												_sfi(b9, "prisoner", 1, _T)
												or _sfi(b9, "hostage", 1, _T)
												or _sfi(b9, "rescue", 1, _T)
												or _sfi(b9, "supply", 1, _T)
											then
												if b_ then
													cb = "INTERACT"
												end
											elseif b3 == "InvasionObjectives" or b3 == "Objectives" then
												if ca and ca.Health > 0 then
													cb = "DESTROY"
												elseif b_ then
													cb = "INTERACT"
												end
											end
											if cb then
												local p = bR.posOf(b8)
												if p then
													local d = (p - b1).Magnitude
													if d < b7 then
														b7 = d
														b5 = b8
														b6 = cb
													end
												end
											end
										end
									end
									if b5 then
										return b5, b6
									end
								end
							end
							return nil, nil
						end
						function bX.findInvasionNpc()
							for _, b1 in _ip(bY) do
								local b2 = bS.npc(b1)
								if b2 then
									return b2, b1
								end
							end
							return nil, nil
						end
						function bX.shouldRestForRecovery()
							if not bO("PXMobRecover", _T) then
								return _F
							end
							local b1 = bR.hpPercent()
							local b2 = _tn(bO("PXMobBackOff", 20)) or 20
							local b3 = _tn(bO("PXMobResume", 65)) or 65
							if b1 <= b2 then
								bu.MobResting = _T
							elseif bu.MobResting and b1 >= b3 then
								bu.MobResting = _F
							end
							return bu.MobResting == _T
						end
						function bX.step()
							if not bO("PXAutoInvasions", _F) or not bR.alive() then
								return
							end
							local b1 = bK.FSM.Invasion
							local b2 = bM()
							local b3 = bR.root()
							if not b3 then
								return
							end
							if bX.shouldRestForRecovery() then
								b1.Phase = "RECOVER_HP"
								bT.moveTo(b3.CFrame + _vn(0, 65, 0), "Teleport")
								return
							end
							if bO("PXInvasionAutoLoot", _T) then
								local b4 = bX.findLootBox()
								if b4 then
									b1.Phase = "LOOT_REWARDS"
									local cf = bR.cframeOf(b4)
									if cf then
										bT.moveTo(cf * _cf(0, 2, 0))
										bU.triggerPrompt(b4, 0.4)
										return
									end
								end
							end
							local b4 = bX.isInsideInvasion()
							local b5, b6 = bX.findInvasionNpc()
							if b4 or not b5 then
								local b7, b8 = bU.readJobStats()
								local b9 = b0()
								if b1.LastProgress ~= b8 then
									b1.LastProgress = b8
									b1.StallCount = 0
								end
								if bO("PXInvasionAutoObjective", _T) then
									local b_, ca = bX.findObjectiveNode()
									if b_ then
										b1.Phase = "EXECUTE_OBJECTIVE_" .. _ts(ca)
										b1.ActiveObjective = b_
										local cf = bR.cframeOf(b_)
										if cf then
											if ca == "DESTROY" then
												local cb = bR.rootOf(b_)
												if cb then
													bT.moveTo(
														bT.computeFarmCFrame(
															cb,
															bO("PXMobRadius", "Behind"),
															bO("PXMobDistance", 4.0)
														)
													)
													bT.swing()
													bT.stepAutoSkills()
													return
												end
											elseif ca == "INTERACT" or ca == "EXTRACT" then
												bT.moveTo(cf * _cf(0, 1.5, 3))
												if bU.triggerPrompt(b_, 0.5) then
													b1.VisitedObjectives[b_] = _T
												end
												return
											end
										end
									end
								end
								local b_ = bS.findByPattern(
									{ "vanguard", "leader", "commander", "boss", "captain", "adjuchas", "vasto" },
									4000
								)
								local ca = b_ or bS.nearest(nil, 4000)
								if ca then
									b1.Phase = "FIGHT_MOBS"
									bT.engageTarget(ca)
									return
								end
								if _sfi(_slw(b9 .. " " .. b7), "extract", 1, _T) then
									b1.Phase = "WAIT_EXTRACT"
								else
									b1.Phase = "WAIT_SPAWN"
								end
								return
							end
							b1.Phase = "APPROACH_NPC"
							table.clear(b1.VisitedObjectives)
							local b7 = bR.cframeOf(b5)
							if not b7 then
								return
							end
							local b8 = (b7.Position - b3.Position).Magnitude
							if b8 > 8 then
								bT.moveTo(b7 * _cf(0, 0, 3))
								b1.LastNpcAt = b2
								return
							end
							if (b2 - b1.LastDialogueAt) >= 0.45 then
								b1.LastDialogueAt = b2
								bU.ensureListener()
								bU.triggerPrompt(b5, 0.4)
								local b9 = bU.chooseKeywords(b5, bZ, 0.5)
								if b9 then
									b1.Phase = "DIALOGUE_CHAIN"
									b1.DialogueAttempts = b1.DialogueAttempts + 1
								else
									bU.sendChoice(b6, "Killing Spree")
								end
							end
						end
						function bX.resetFSM()
							local b1 = bK.FSM.Invasion
							b1.Phase = "IDLE"
							b1.ActiveObjective = nil
							b1.DialogueAttempts = 0
							b1.StallCount = 0
							b1.LastProgress = nil
							table.clear(b1.VisitedObjectives)
						end
					end
					bK.Invasions = bX
					local bY = {}
					do
						local bZ = {
							"telegraph",
							"indicator",
							"warning",
							"danger",
							"aoe",
							"cero",
							"blast",
							"slash",
							"strike",
							"meteor",
							"pillar",
							"eruption",
							"shockwave",
						}
						function bY.isDangerInstance(b0)
							if _tf(b0) ~= "Instance" then
								return _F
							end
							local b1 = _slw(b0.Name)
							for _, kw in _ip(bZ) do
								if _sfi(b1, kw, 1, _T) then
									if b0:IsA("BasePart") then
										if b0.Color.R > 0.65 and b0.Color.G < 0.45 then
											return _T
										end
										return b0.Size.Magnitude >= 4
									elseif b0:IsA("Model") then
										return _T
									end
								end
							end
							return _F
						end
						function bY.stepDodge()
							if not bO("PXTimeGateDodge", _T) then
								return _F
							end
							local b0 = bK.FSM.TimeGate
							local b1 = bM()
							if (b1 - b0.LastDodgeAt) < 0.35 then
								return _F
							end
							local b2 = bR.root()
							if not b2 then
								return _F
							end
							local fx = workspace:FindFirstChild("Effects")
							if not fx then
								return _F
							end
							for _, b3 in _ip(fx:GetChildren()) do
								if bY.isDangerInstance(b3) then
									local b4 = bR.posOf(b3)
									if b4 then
										local b5 = b2.Position - b4
										local b6 = b5.Magnitude
										if b6 < 26 then
											b0.LastDodgeAt = b1
											local b7 = b5.Magnitude > 0.5 and _vn(b5.X, 0, b5.Z).Unit
												or b2.CFrame.RightVector
											local b8 = _cf(b2.Position + b7 * 24 + _vn(0, 8, 0))
											bT.press("Flashstep", 0.1)
											bT.moveTo(b8, "Teleport")
											return _T
										end
									end
								end
							end
							return _F
						end
						function bY.isInTimeGateMatch()
							if not bI then
								return _F
							end
							if bI:GetAttribute("TimeGate") ~= nil or bI:GetAttribute("TimeGateTeam") ~= nil then
								return _T
							end
							local pg = bI:FindFirstChild("PlayerGui")
							if pg then
								for _, b0 in _ip(pg:GetDescendants()) do
									if b0:IsA("TextLabel") and b0.Visible then
										local lt = _slw(b0.Text)
										if
											_sfi(lt, "time gate", 1, _T)
											or _sfi(lt, "timegate", 1, _T)
											or _sfi(lt, "capture", 1, _T)
										then
											if
												_sfi(lt, "score", 1, _T)
												or _sfi(lt, "team", 1, _T)
												or _sfi(lt, "wave", 1, _T)
											then
												return _T
											end
										end
									end
								end
							end
							return _F
						end
						function bY.findQueuePortalOrNpc()
							local b0 = bR.pos()
							if not b0 then
								return nil
							end
							local b1, b2 = nil, math.huge
							for _, b3 in _ip({ "NPCs", "Interactables", "Portals", "Effects" }) do
								local b4 = workspace:FindFirstChild(b3)
								if b4 then
									for _, b5 in _ip(b4:GetChildren()) do
										local ln = _slw(b5.Name)
										if
											_sfi(ln, "timegate", 1, _T)
											or _sfi(ln, "time gate", 1, _T)
											or _sfi(ln, "timeportal", 1, _T)
											or _sfi(ln, "gatekeeper", 1, _T)
										then
											local p = bR.posOf(b5)
											if p then
												local d = (p - b0).Magnitude
												if d < b2 then
													b2 = d
													b1 = b5
												end
											end
										end
									end
								end
							end
							return b1
						end
						function bY.findEnemyPlayerTarget()
							if not bO("PXTimeGateFightPlayers", _F) or not bI or not bA then
								return nil
							end
							local b0 = bR.pos()
							if not b0 then
								return nil
							end
							local b1 = bI:GetAttribute("TimeGateTeam") or bI.Team
							local b2, b3 = nil, 1500
							for _, b4 in _ip(bA:GetPlayers()) do
								if b4 ~= bI then
									local b5 = b4:GetAttribute("TimeGateTeam") or b4.Team
									if b1 == nil or b5 ~= b1 then
										if bR.alive(b4) then
											local p = bR.pos(b4)
											if p then
												local d = (p - b0).Magnitude
												if d < b3 then
													b3 = d
													b2 = b4.Character
												end
											end
										end
									end
								end
							end
							return b2
						end
						function bY.step()
							local b0 = bO("PXTimeGateQueue", _F)
							local b1 = bO("PXTimeGateAuto", _F)
							if not b0 and not b1 then
								return
							end
							if not bR.alive() then
								return
							end
							local b2 = bK.FSM.TimeGate
							local b3 = bY.isInTimeGateMatch()
							b2.InMatch = b3
							if b3 and b1 then
								if bY.stepDodge() then
									return
								end
								if bX.shouldRestForRecovery() then
									local b4 = bR.root()
									if b4 then
										bT.moveTo(b4.CFrame + _vn(0, 60, 0), "Teleport")
									end
									return
								end
								local b4 = bS.findByPattern({ "orb", "crystal", "relic" }, 600)
								if b4 then
									local cf = bR.cframeOf(b4)
									if cf then
										bT.moveTo(cf * _cf(0, 1.5, 0))
										bU.triggerPrompt(b4, 0.3)
										bU.touchObject(b4)
										return
									end
								end
								local b5 = bS.nearest(nil, 2500)
								if b5 then
									b2.Phase = "FIGHT_TG_MOB"
									bT.engageTarget(b5)
									return
								end
								local b6 = bY.findEnemyPlayerTarget()
								if b6 then
									b2.Phase = "ENGAGE_OPPONENT"
									local b7 = bR.rootOf(b6)
									if b7 then
										bT.moveTo(
											bT.computeFarmCFrame(
												b7,
												bO("PXMobRadius", "Behind"),
												bO("PXMobDistance", 4.0)
											)
										)
										bT.swing()
										bT.stepAutoSkills()
										return
									end
								end
							elseif b0 and not b3 then
								local b4 = bM()
								if (b4 - b2.LastQueueAt) < 1.0 then
									return
								end
								b2.LastQueueAt = b4
								b2.Phase = "QUEUEING"
								local b5 = bY.findQueuePortalOrNpc()
								if b5 then
									local cf = bR.cframeOf(b5)
									if cf then
										bT.moveTo(cf * _cf(0, 0, 3))
										bU.triggerPrompt(b5, 0.4)
										bU.chooseKeywords(
											b5,
											{ "time gate", "timegate", "join", "queue", "enter", "yes" },
											0.6
										)
									end
								end
								if type(by.fireRemote) == "function" then
									by.fireRemote("TimeGate", "Queue")
									by.fireRemote("JoinTimeGate")
								end
							end
						end
					end
					bK.TimeGate = bY
					local bZ = {}
					do
						local b0 = bz.WorldBosses
							or {
								"Orochi",
								"Yuuki Terumi",
								"Hollow Prince",
								"Byakuya",
								"Yamamoto",
								"Kenpachi",
								"Nnoitra",
								"Starrk",
								"Ulquiorra",
							}
						function bZ.stepWorldBoss()
							if not bO("PXAutoWorldBoss", _F) or not bR.alive() then
								return
							end
							if bX.shouldRestForRecovery() then
								local b1 = bR.root()
								if b1 then
									bT.moveTo(b1.CFrame + _vn(0, 65, 0), "Teleport")
								end
								return
							end
							local b1 = bO("PXWorldBossPicks", {})
							local b2 = {}
							local b3 = _F
							if type(b1) == "table" then
								for b4, on in _pr(b1) do
									if on then
										b2[b4] = _T
										b3 = _T
									end
								end
							end
							if not b3 then
								for _, b4 in _ip(b0) do
									b2[b4] = _T
								end
								b2["Storm Vastocar"] = _T
							end
							local b4 = _tn(bO("PXWorldBossRadius", 2000)) or 2000
							local b5 = bS.nearest(b2, b4)
							if b5 then
								bT.engageTarget(b5)
								return
							end
							local b6 = bX.findLootBox()
							if b6 then
								local cf = bR.cframeOf(b6)
								if cf then
									bT.moveTo(cf * _cf(0, 2, 0))
									bU.triggerPrompt(b6, 0.4)
								end
							end
						end
						function bZ.stepDungeonAndRaid()
							local b1 = bO("PXDungeonAuto", _F)
							local b2 = bO("PXRaidAuto", _F)
							if not b1 and not b2 then
								return
							end
							if not bR.alive() then
								return
							end
							local b3 = bK.FSM.Dungeon
							if bY.stepDodge() then
								return
							end
							if bX.shouldRestForRecovery() then
								local b4 = bR.root()
								if b4 then
									bT.moveTo(b4.CFrame + _vn(0, 65, 0), "Teleport")
								end
								return
							end
							local b4 = bX.findLootBox(bO("PXDungeonLootRarity", "All"))
							if b4 then
								b3.Phase = "LOOTING_CHEST"
								local cf = bR.cframeOf(b4)
								if cf then
									bT.moveTo(cf * _cf(0, 2, 0))
									bU.triggerPrompt(b4, 0.4)
									return
								end
							end
							local b5 = bS.findByPattern(
								{ "boss", "prince", "lord", "king", "captain", "espada", "vanguard", "warden" },
								3500
							)
							local b6 = b5 or bS.nearest(nil, 3500)
							if b6 then
								b3.Phase = b5 and "FIGHT_BOSS" or "CLEAR_WAVE"
								bT.engageTarget(b6)
								return
							end
							local b7 = bM()
							if (b7 - b3.LastInteractAt) >= 0.8 then
								b3.LastInteractAt = b7
								for _, b8 in _ip({ "Interactables", "Portals", "Dungeon", "Raid", "Effects" }) do
									local b9 = workspace:FindFirstChild(b8)
									if b9 then
										for _, b_ in _ip(b9:GetChildren()) do
											if not b3.VisitedPortals[b_] then
												local ln = _slw(b_.Name)
												if
													_sfi(ln, "portal", 1, _T)
													or _sfi(ln, "pedestal", 1, _T)
													or _sfi(ln, "gate", 1, _T)
													or _sfi(ln, "start", 1, _T)
													or _sfi(ln, "next", 1, _T)
													or _sfi(ln, "door", 1, _T)
												then
													local ca = b_:FindFirstChildWhichIsA("ProximityPrompt", _T)
													local cf = bR.cframeOf(b_)
													if ca and cf then
														b3.Phase = "ADVANCE_STAGE"
														bT.moveTo(cf * _cf(0, 1.5, 3))
														if bU.triggerPrompt(ca, 0.4) then
															b3.VisitedPortals[b_] = _T
														end
														return
													end
												end
											end
										end
									end
								end
							end
						end
						function bZ.stepMenosAndStorm()
							local b1 = bO("PXMenosFarm", _F)
							local b2 = bO("PXStormArrancar", _F)
							if not b1 and not b2 then
								return
							end
							if not bR.alive() then
								return
							end
							if bX.shouldRestForRecovery() then
								local b3 = bR.root()
								if b3 then
									bT.moveTo(b3.CFrame + _vn(0, 65, 0), "Teleport")
								end
								return
							end
							if b2 then
								local b3 = bS.findByPattern(
									{ "stormvastocar", "storm vastocar", "storm arrancar", "stormarrancar" },
									5000
								)
								if b3 then
									bT.engageTarget(b3, "Above", 6)
									return
								end
							end
							if b1 then
								local b3 = bS.findByPattern({ "vasto", "adjuchas", "menos" }, 5000)
								if b3 then
									local lk = _slw(bS.kind(b3))
									if _sfi(lk, "menos", 1, _T) then
										local b4 = bR.boundingTopCFrame(b3, 4)
										if b4 then
											bT.moveTo(b4)
											bT.swing()
											bT.stepAutoSkills()
											return
										end
									else
										bT.engageTarget(b3)
										return
									end
								end
							end
						end
						function bZ.stepOrbsAndTimeBubbles()
							local b1 = bO("PXCollectOrbs", _F)
							local b2 = bO("PXTimeBubbleFarm", _F)
							if not b1 and not b2 then
								return
							end
							local b3 = bR.root()
							if not b3 then
								return
							end
							local b4 = {}
							for _, b5 in _ip({ "Orbs", "TimeBubbles", "Effects", "Drops", "Items", "Delve" }) do
								local f = workspace:FindFirstChild(b5)
								if f then
									b4[#b4 + 1] = f
								end
							end
							if #b4 == 0 then
								b4[1] = workspace
							end
							local b5, b6 = nil, 4000
							for _, b7 in _ip(b4) do
								local b8 = (b7 == workspace) and b7:GetDescendants() or b7:GetChildren()
								for _, b9 in _ip(b8) do
									if b9:IsA("BasePart") or b9:IsA("Model") then
										local ln = _slw(b9.Name)
										local b_ = b1 and (_sfi(ln, "orb", 1, _T) or _sfi(ln, "delve", 1, _T))
										local ca = b2
											and (
												_sfi(ln, "timebubble", 1, _T)
												or _sfi(ln, "time bubble", 1, _T)
												or _sfi(ln, "bubble", 1, _T)
											)
										if b_ or ca then
											local p = bR.posOf(b9)
											if p then
												local d = (p - b3.Position).Magnitude
												if d < b6 then
													b6 = d
													b5 = b9
												end
											end
										end
									end
								end
							end
							if b5 then
								local cf = bR.cframeOf(b5)
								if cf then
									bT.moveTo(cf)
									bU.triggerPrompt(b5, 0.3)
									bU.touchObject(b5)
								end
							end
						end
						function bZ.stepFactionAndMobFarm()
							local b1 = bO("PXMobFarm", _F)
							local b2 = bO("PXFactionFarm", _F)
							if not b1 and not b2 then
								return
							end
							if not bR.alive() then
								return
							end
							if bX.shouldRestForRecovery() then
								local b3 = bR.root()
								if b3 then
									bT.moveTo(b3.CFrame + _vn(0, 60, 0), "Teleport")
								end
								return
							end
							if bO("PXMobAutoEat", _F) and bK.Progression and bK.Progression.tryEatNearbyBody() then
								return
							end
							local b3 = nil
							if b2 then
								local b4 = bO("PXFactionTarget", {})
								b3 = bS.nearestByFaction(b4, 5000)
							end
							if not b3 and b1 then
								local b4 = bO("PXMobPicks", {})
								b3 = bS.nearest(b4, 5000)
							end
							if b3 then
								bT.engageTarget(b3)
							end
						end
					end
					bK.RaidsAndBosses = bZ
					local b0 = {}
					do
						local b1 = 18
						local function b2(b3)
							local b4 = {}
							local b5 = {}
							for _, b6 in _ip({
								"Halloween",
								"Pumpkins",
								"Candy",
								"TrickOrTreat",
								"Event",
								"Effects",
								"Drops",
								"Interactables",
								"NPCs",
							}) do
								local b7 = workspace:FindFirstChild(b6)
								if b7 then
									for _, b8 in _ip(b7:GetDescendants()) do
										if (b8:IsA("Model") or b8:IsA("BasePart")) and not b5[b8] then
											local ln = _slw(b8.Name)
											for _, kw in _ip(b3) do
												if _sfi(ln, kw, 1, _T) then
													b5[b8] = _T
													b4[#b4 + 1] = b8
													break
												end
											end
										end
									end
								end
							end
							return b4
						end
						function b0.stepPumpkins()
							if not bO("PXHalloweenPumpkin", _F) or not bR.alive() then
								return _F
							end
							local b3 = bK.FSM.Halloween
							local b4 = b2({ "pumpkin", "jackolantern", "jack-o-lantern", "lantern" })
							local b5 = bR.byDistance(b4)
							local b6 = bM()
							for _, b7 in _ip(b5) do
								local b8 = b3.VisitedNodes[b7] or 0
								if b6 >= b8 then
									local b9 = b7:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local b_ = b7:FindFirstChildWhichIsA("ClickDetector", _T)
									if b9 or b_ or b7:IsA("BasePart") then
										local cf = bR.cframeOf(b7)
										if cf then
											b3.Phase = "PUMPKIN_HARVEST"
											bT.moveTo(cf * _cf(0, 1.5, 2))
											bU.triggerPrompt(b7, 0.35)
											bU.touchObject(b7)
											b3.VisitedNodes[b7] = b6 + b1
											b3.CollectedCount = b3.CollectedCount + 1
											return _T
										end
									end
								end
							end
							return _F
						end
						function b0.stepCandy()
							if not bO("PXHalloweenCandy", _F) or not bR.alive() then
								return _F
							end
							local b3 = bK.FSM.Halloween
							local b4 = b2({ "candy", "treat", "spooky", "sweet", "lollipop", "halloweentoken" })
							local b5 = bR.nearest(b4)
							if b5 then
								local cf = bR.cframeOf(b5)
								if cf then
									b3.Phase = "COLLECT_CANDY"
									bT.moveTo(cf)
									bU.triggerPrompt(b5, 0.25)
									bU.touchObject(b5)
									return _T
								end
							end
							return _F
						end
						function b0.stepTrickOrTreat()
							if not bO("PXHalloweenTrickTreat", _F) or not bR.alive() then
								return _F
							end
							local b3 = bK.FSM.Halloween
							local b4 = bM()
							local b5 = b2({ "trick", "door", "house", "halloween", "pumpkin", "ghost", "witch" })
							local b6 = bR.byDistance(b5)
							for _, b7 in _ip(b6) do
								local b8 = b3.VisitedNodes[b7] or 0
								if b4 >= b8 and b7:FindFirstChildWhichIsA("ProximityPrompt", _T) then
									local cf = bR.cframeOf(b7)
									if cf then
										b3.Phase = "TRICK_OR_TREAT"
										bT.moveTo(cf * _cf(0, 0, 3))
										bU.triggerPrompt(b7, 0.4)
										bU.chooseKeywords(
											b7,
											{ "trick", "treat", "candy", "halloween", "yes", "accept" },
											0.7
										)
										b3.VisitedNodes[b7] = b4 + b1
										return _T
									end
								end
							end
							return _F
						end
						function b0.stepHauntedBoss()
							if not bO("PXHalloweenBoss", _F) or not bR.alive() then
								return _F
							end
							if bX.shouldRestForRecovery() then
								local b3 = bR.root()
								if b3 then
									bT.moveTo(b3.CFrame + _vn(0, 65, 0), "Teleport")
								end
								return _T
							end
							local b3 = bS.findByPattern(bV["Haunted"], 5000)
							if b3 then
								bK.FSM.Halloween.Phase = "HAUNTED_BOSS"
								bT.engageTarget(b3)
								return _T
							end
							local b4 = bX.findLootBox()
							if b4 then
								local cf = bR.cframeOf(b4)
								if cf then
									bT.moveTo(cf * _cf(0, 2, 0))
									bU.triggerPrompt(b4, 0.4)
									return _T
								end
							end
							return _F
						end
						function b0.step()
							if b0.stepHauntedBoss() then
								return
							end
							if b0.stepCandy() then
								return
							end
							if b0.stepPumpkins() then
								return
							end
							b0.stepTrickOrTreat()
						end
					end
					bK.Halloween = b0
					local b1 = {}
					do
						local b2 = 0
						function b1.tryEatNearbyBody()
							local b3 = _tn(bO("PXAutoEatInterval", 0.35)) or 0.35
							if (bM() - b2) < b3 then
								return _F
							end
							local b4 = bR.pos()
							if not b4 then
								return _F
							end
							local b5 = _tn(bO("PXMobEatRange", 60)) or 60
							local b6 = bR.byDistance(bS.bodies(), bR.posOf, b4)
							for _, b7 in _ip(b6) do
								local cf = bR.cframeOf(b7)
								if cf and (cf.Position - b4).Magnitude <= b5 then
									b2 = bM()
									bT.moveTo(cf * _cf(0, 2, 0))
									bU.triggerPrompt(b7, 0.5)
									return _T
								end
							end
							return _F
						end
						function b1.stepAutoEat()
							if not bO("PXAutoEat", _F) or not bR.alive() then
								return
							end
							b1.tryEatNearbyBody()
						end
						function b1.stepLostSoulFarm()
							if not bO("PXLostSoulFarm", _F) or not bR.alive() then
								return
							end
							local b3 = bR.pos()
							if not b3 then
								return
							end
							local b4 = workspace:FindFirstChild("Live") or workspace
							local b5, b6 = nil, 4000
							for _, b7 in _ip(b4:GetChildren()) do
								if _ssb(b7.Name, 1, 9) == "HumanSoul" or _sfi(_slw(b7.Name), "lost soul", 1, _T) then
									if b7:FindFirstChildWhichIsA("ProximityPrompt", _T) then
										local p = bR.posOf(b7)
										if p then
											local d = (p - b3).Magnitude
											if d < b6 then
												b6 = d
												b5 = b7
											end
										end
									end
								end
							end
							if b5 then
								local cf = bR.cframeOf(b5)
								if cf then
									bT.moveTo(cf * _cf(0, 0, 3))
									bU.triggerPrompt(b5, 0.4)
								end
							end
						end
						function b1.isInsideSpiritRealm()
							local b3 = bR.pos()
							local b4 = workspace:FindFirstChild("SpiritRealms")
							if not b3 or not b4 or not bI then
								return _F
							end
							local b5 = b4:FindFirstChild(bI.Name)
							if not b5 then
								return _F
							end
							local b6 = bR.posOf(b5)
							return b6 ~= nil and (b6 - b3).Magnitude < 600
						end
						function b1.findSpiritTarget()
							local b3 = bR.pos()
							if not b3 then
								return nil
							end
							local b4, b5 = nil, 300
							for _, b6 in _ip({
								workspace:FindFirstChild("NPCs"),
								workspace:FindFirstChild("SpiritRealms"),
							}) do
								if b6 then
									for _, b7 in _ip(b6:GetDescendants()) do
										if b7:IsA("Model") and bS.isMob(b7) and bS.alive(b7) then
											local p = bR.posOf(b7)
											if p then
												local d = (p - b3).Magnitude
												if d < b5 then
													b5 = d
													b4 = b7
												end
											end
										end
									end
								end
							end
							return b4
						end
						function b1.stepShikaiAndMastery()
							local b3 = bO("PXShikai", _F)
							local b4 = bO("PXAutoMastery", _F)
							if not b3 and not b4 then
								return
							end
							if not bR.alive() then
								return
							end
							local b5 = b1.isInsideSpiritRealm()
							local b6 = b1.findSpiritTarget()
							if not b6 and b3 then
								b6 = bS.findByPattern({ "vessel", "inner spirit", "shikai" }, 2500)
							elseif not b6 and b4 then
								b6 = bS.nearest(nil, 2500)
							end
							if b6 then
								bT.engageTarget(b6, "Behind", 4)
							elseif not b5 then
								bT.press(Enum.KeyCode.N, 0.15)
								bT.press("Meditate", 1.5)
								if type(by.fireRemote) == "function" then
									by.fireRemote("Meditate")
								end
							end
						end
						function b1.stepUraharaQuest()
							if not bO("UraharaQuest", _F) or not bR.alive() then
								return
							end
							local b3 = bS.npc("Kisuke Urahara") or bS.npc("Urahara")
							if b3 then
								local cf = bR.cframeOf(b3)
								if cf then
									bT.moveTo(cf * _cf(0, 0, 3))
									bU.triggerPrompt(b3, 0.4)
									bU.chooseKeywords(b3, { "quest", "help", "accept", "yes", "train" }, 0.6)
								end
							end
							if type(by.fireRemote) == "function" then
								by.fireRemote("UraharaQuest")
							end
						end
						function b1.stepAutoGym()
							if not bO("PXAutoGym", _F) or not bR.alive() then
								return
							end
							local pg = bI and bI:FindFirstChild("PlayerGui")
							local b3 = pg and pg:FindFirstChild("BillboardGui")
							if b3 then
								for _, b4 in _ip(b3:GetDescendants()) do
									if b4:IsA("TextLabel") and b4.Visible and #b4.Text == 1 then
										local kc = Enum.KeyCode[string.upper(b4.Text)]
										if kc then
											bT.press(kc, 0.08)
										end
									elseif (b4:IsA("TextButton") or b4:IsA("ImageButton")) and b4.Visible then
										bW.fireButtonConnections(b4)
									end
								end
								if type(by.sendBallerAction) == "function" then
									by.sendBallerAction(bO("GymMachine", "Nearest Machine"), "Gym")
								end
								return
							end
							local b4 = bR.pos()
							if not b4 then
								return
							end
							local b5 = _ts(bO("GymMachine", "Nearest Machine"))
							local b6 = _slw(b5)
							local b7, b8 = nil, 400
							for _, b9 in _ip(workspace:GetDescendants()) do
								if
									(b9:IsA("Model") or b9:IsA("BasePart"))
									and b9:FindFirstChildWhichIsA("ProximityPrompt", _T)
								then
									local ln = _slw(b9.Name)
									local b_ = (
										b5 == "Nearest Machine"
										and (
											_sfi(ln, "bench", 1, _T)
											or _sfi(ln, "treadmill", 1, _T)
											or _sfi(ln, "squat", 1, _T)
											or _sfi(ln, "pullup", 1, _T)
										)
									) or _sfi(ln, b6, 1, _T)
									if b_ then
										local p = bR.posOf(b9)
										if p then
											local d = (p - b4).Magnitude
											if d < b8 then
												b8 = d
												b7 = b9
											end
										end
									end
								end
							end
							if b7 then
								local cf = bR.cframeOf(b7)
								if cf and b8 > 6 then
									bT.moveTo(cf * _cf(0, 2, 0))
								end
								bU.triggerPrompt(b7, 0.35)
							end
						end
						function b1.stepMoneyFarm()
							if not bO("PXMoneyFarm", _F) or not bR.alive() then
								return
							end
							local b3, b4 = bU.readJobStats()
							local b5 = bR.pos()
							if not b5 then
								return
							end
							if #b3 > 0 and _sfi(_slw(b3), "deliver", 1, _T) then
								local b6 = bS.findByPattern({ "dropoff", "delivery", "recipient", "customer" }, 4000)
								if b6 then
									local cf = bR.cframeOf(b6)
									if cf then
										bT.moveTo(cf * _cf(0, 0, 3))
										bU.triggerPrompt(b6, 0.4)
										return
									end
								end
							end
							local b6 = workspace:FindFirstChild("JobBoards")
							if not b6 then
								return
							end
							local b7, b8 = nil, math.huge
							for _, b9 in _ip(b6:GetChildren()) do
								local p = bR.posOf(b9)
								if p then
									local d = (p - b5).Magnitude
									if d < b8 then
										b8 = d
										b7 = b9
									end
								end
							end
							if b7 then
								local cf = bR.cframeOf(b7)
								if cf then
									bT.moveTo(cf * _cf(0, 0, 3))
									bU.triggerPrompt(b7, 0.4)
									bU.chooseKeywords(b7, { "deliver", "job", "accept", "yes" }, 0.7)
								end
							end
							if b4 > 0 then
								bK.FSM.Money.Phase = "ACTIVE_JOB"
							end
						end
						function b1.stepDebtAndRomanian()
							local b3 = bR.pos()
							if not b3 then
								return
							end
							if bO("PXDebtCollector", _F) then
								for _, b4 in _ip({ "Drops", "Money", "Yen", "Items" }) do
									local b5 = workspace:FindFirstChild(b4)
									if b5 then
										local b6 = bR.nearest(b5:GetChildren(), bR.posOf, b3, 400)
										if b6 then
											local cf = bR.cframeOf(b6)
											if cf then
												bT.moveTo(cf)
												bU.triggerPrompt(b6, 0.25)
												bU.touchObject(b6)
												return
											end
										end
									end
								end
							end
							if bO("RomanianSteal", _F) then
								local b4 = _tn(bO("PXNearbyRange", 350)) or 350
								for _, b5 in _ip({ "RewardBoxes", "Chests", "Drops", "Items" }) do
									local b6 = workspace:FindFirstChild(b5)
									if b6 then
										local b7 = bR.nearest(b6:GetChildren(), bR.posOf, b3, b4)
										if b7 then
											local cf = bR.cframeOf(b7)
											if cf then
												bT.moveTo(cf * _cf(0, 2, 0))
												bU.triggerPrompt(b7, 0.3)
												return
											end
										end
									end
								end
							end
						end
						function b1.stepSoulGourd()
							if not bO("PXSoulGourd", _F) or not bR.alive() then
								return
							end
							local b3 = bK.FSM.SoulGourd
							local b4 = bz.SoulGourdStats or { "Strength", "Vitality", "Spirit", "Agility" }
							local b5 = _ts(bO("PXSoulGourdStat", "Strength"))
							if bO("PXSoulGourdCycleAll", _F) or b5 == "All Stats" then
								local b6 = b4[b3.StatIndex] or "Strength"
								local b7 = type(by.getPeroxideStat) == "function" and by.getPeroxideStat(b6) or nil
								if b7 ~= nil and b3.LastStatVal ~= nil and b7 > b3.LastStatVal then
									b3.StatIndex = (b3.StatIndex % #b4) + 1
									b6 = b4[b3.StatIndex]
									b3.LastStatVal = type(by.getPeroxideStat) == "function" and by.getPeroxideStat(b6)
										or nil
								elseif b7 ~= nil and b3.LastStatVal == nil then
									b3.LastStatVal = b7
								end
								b5 = b6
							end
							local b6 = bR.char()
							local b7 = bR.hum(b6)
							local bp = bI and bI:FindFirstChild("Backpack")
							if bp and b7 then
								for _, b8 in _ip(bp:GetChildren()) do
									if b8:IsA("Tool") and _sfi(_slw(b8.Name), "gourd", 1, _T) then
										_pc(b7.EquipTool, b7, b8)
										_pc(b8.Activate, b8)
										break
									end
								end
							end
							if type(by.fireRemote) == "function" then
								by.fireRemote("UseSoulGourd", b5)
							end
						end
					end
					bK.Progression = b1
					do
						local b2 = {
							"PXAutoInvasions",
							"PXMobFarm",
							"PXAutoWorldBoss",
							"PXCollectOrbs",
							"PXShikai",
							"PXAutoMastery",
							"UraharaQuest",
							"PXAutoGym",
							"PXLostSoulFarm",
							"PXMoneyFarm",
							"PXDebtCollector",
							"RomanianSteal",
							"PXSoulGourd",
							"PXAutoEat",
						}
						local b3 = br and br.Options or {}
						for _, b4 in _ip(b2) do
							local b5 = b3[b4]
							if type(b5) == "table" and type(b5.OnChanged) == "function" then
								bK.Active[b4] = b5.Value == _T
								b5:OnChanged(function(b6)
									bK.Active[b4] = b6 == _T
									bu[b4] = _F
									if not b6 then
										bT.cancelTween()
										if b4 == "PXAutoInvasions" then
											bX.resetFSM()
											bu.MobResting = _F
										elseif b4 == "PXMobFarm" then
											bu.MobResting = _F
										end
									end
								end)
								if b5.Value == _T then
									bu[b4] = _F
								end
							end
						end
						if type(b3.CharacterSlot) == "table" and type(b3.CharacterSlot.OnChanged) == "function" then
							b3.CharacterSlot:OnChanged(function(b4)
								bW.writeSlot(b4)
							end)
						end
						local b4 = bt.Farm
						if b4 and type(b4.AddGroupbox) == "function" then
							local b5 = b4:AddGroupbox("Invasion & Faction Extensions", "swords")
							if bN("PXInvasionAutoObjective") then
								b5:AddToggle("PXInvasionAutoObjective", {
									Text = "Auto Clear Objectives",
									Description = "Handles crystal, rescue, escort & extraction nodes",
									Default = _T,
									Callback = function(v)
										bu.PXInvasionAutoObjective = v
										bK.Active.PXInvasionAutoObjective = v
									end,
								})
							end
							if bN("PXInvasionAutoLoot") then
								b5:AddToggle("PXInvasionAutoLoot", {
									Text = "Auto Loot Invasion Chests",
									Description = "Opens RewardBoxes after clearing waves",
									Default = _T,
									Callback = function(v)
										bu.PXInvasionAutoLoot = v
										bK.Active.PXInvasionAutoLoot = v
									end,
								})
							end
							if bN("PXInvasionAutoRequeue") then
								b5:AddToggle("PXInvasionAutoRequeue", {
									Text = "Auto Requeue Invasions",
									Description = "Re-takes Killing Spree NPC dialogue after completion",
									Default = _T,
									Callback = function(v)
										bu.PXInvasionAutoRequeue = v
										bK.Active.PXInvasionAutoRequeue = v
									end,
								})
							end
							if bN("PXFactionTarget") then
								b5:AddDropdown("PXFactionTarget", {
									Text = "Faction / Race Filter",
									Description = "Targets specific races or tiers",
									Values = {
										"Hollow",
										"Menos",
										"Adjuchas",
										"Vasto Lorde",
										"Arrancar",
										"Storm Arrancar",
										"Soul Reaper",
										"Quincy",
									},
									Default = {},
									Multi = _T,
									Callback = function(b6)
										if type(b6) == "table" then
											bu.PXFactionTarget = b6
											bK.Active.PXFactionTarget = b6
										end
									end,
								})
							end
							if bN("PXFactionFarm") then
								b5:AddToggle("PXFactionFarm", {
									Text = "Faction Mob Farm",
									Description = "Farms mobs matching your selected Faction / Race Filter",
									Default = _F,
									Callback = function(v)
										bu.PXFactionFarm = v
										bK.Active.PXFactionFarm = v
										if not v then
											bT.cancelTween()
										end
									end,
								})
							end
							b5:AddButton({
								Text = "Reset Invasion FSM",
								Description = "Clears visited objectives and dialogue state",
								Callback = function()
									bX.resetFSM()
									bP("Invasions", "Invasion objective state reset", 2)
								end,
							})
							local b6 = b4:AddGroupbox("TimeGate, Raids & Dungeons", "timer")
							if bN("PXTimeGateQueue") then
								b6:AddToggle("PXTimeGateQueue", {
									Text = "Auto Queue TimeGate",
									Description = "Joins TimeGate portals & queue NPCs automatically",
									Default = _F,
									Callback = function(v)
										bu.PXTimeGateQueue = v
										bK.Active.PXTimeGateQueue = v
									end,
								})
							end
							if bN("PXTimeGateAuto") then
								b6:AddToggle("PXTimeGateAuto", {
									Text = "Auto Farm TimeGate",
									Description = "Fights TimeGate objectives, mobs and grabs orbs",
									Default = _F,
									Callback = function(v)
										bu.PXTimeGateAuto = v
										bK.Active.PXTimeGateAuto = v
										if not v then
											bT.cancelTween()
										end
									end,
								})
							end
							if bN("PXTimeGateDodge") then
								b6:AddToggle("PXTimeGateDodge", {
									Text = "Auto Dodge AoE Telegraphs",
									Description = "Flashsteps away from danger indicators in TimeGate & Raids",
									Default = _T,
									Callback = function(v)
										bu.PXTimeGateDodge = v
										bK.Active.PXTimeGateDodge = v
									end,
								})
							end
							if bN("PXTimeGateFightPlayers") then
								b6:AddToggle("PXTimeGateFightPlayers", {
									Text = "Target Enemy TimeGate Players",
									Description = "Engages opposing team players when no mobs are up",
									Default = _F,
									Callback = function(v)
										bu.PXTimeGateFightPlayers = v
										bK.Active.PXTimeGateFightPlayers = v
									end,
								})
							end
							if bN("PXDungeonAuto") then
								b6:AddToggle("PXDungeonAuto", {
									Text = "Auto Dungeons",
									Description = "Clears dungeon waves, stage portals, bosses & chests",
									Default = _F,
									Callback = function(v)
										bu.PXDungeonAuto = v
										bK.Active.PXDungeonAuto = v
										if not v then
											table.clear(bK.FSM.Dungeon.VisitedPortals)
											bT.cancelTween()
										end
									end,
								})
							end
							if bN("PXRaidAuto") then
								b6:AddToggle("PXRaidAuto", {
									Text = "Auto Raids",
									Description = "Fights raid bosses and opens end RewardBoxes",
									Default = _F,
									Callback = function(v)
										bu.PXRaidAuto = v
										bK.Active.PXRaidAuto = v
										if not v then
											bT.cancelTween()
										end
									end,
								})
							end
							if bN("PXDungeonLootRarity") then
								b6:AddDropdown("PXDungeonLootRarity", {
									Text = "Chest Rarity Filter",
									Description = "Which RewardBoxes to open in dungeons and raids",
									Values = { "All", "Legendary+", "Godly Only", "Products & Essences" },
									Default = "All",
									Callback = function(v)
										bu.PXDungeonLootRarity = v
										bK.Active.PXDungeonLootRarity = v
									end,
								})
							end
							if bN("PXMenosFarm") then
								b6:AddToggle("PXMenosFarm", {
									Text = "Auto Menos / Adjuchas / Vasto",
									Description = "Prioritizes Menos, Adjuchas and Vasto Lorde progression",
									Default = _F,
									Callback = function(v)
										bu.PXMenosFarm = v
										bK.Active.PXMenosFarm = v
									end,
								})
							end
							if bN("PXStormArrancar") then
								b6:AddToggle("PXStormArrancar", {
									Text = "Auto Storm Arrancar",
									Description = "Hunts Storm Vastocars and Storm Arrancars",
									Default = _F,
									Callback = function(v)
										bu.PXStormArrancar = v
										bK.Active.PXStormArrancar = v
									end,
								})
							end
							if bN("PXTimeBubbleFarm") then
								b6:AddToggle("PXTimeBubbleFarm", {
									Text = "Auto Collect Time Bubbles",
									Description = "Moves to and collects Time Bubbles on the map",
									Default = _F,
									Callback = function(v)
										bu.PXTimeBubbleFarm = v
										bK.Active.PXTimeBubbleFarm = v
									end,
								})
							end
							local b7 = b4:AddGroupbox("Halloween Event", "sparkles")
							if bN("PXHalloweenPumpkin") then
								b7:AddToggle("PXHalloweenPumpkin", {
									Text = "Auto Farm Pumpkins",
									Description = "Collects Halloween pumpkins around the map",
									Default = _F,
									Callback = function(v)
										bu.PXHalloweenPumpkin = v
										bK.Active.PXHalloweenPumpkin = v
									end,
								})
							end
							if bN("PXHalloweenCandy") then
								b7:AddToggle("PXHalloweenCandy", {
									Text = "Auto Collect Candy",
									Description = "Picks up dropped Halloween candy and event tokens",
									Default = _F,
									Callback = function(v)
										bu.PXHalloweenCandy = v
										bK.Active.PXHalloweenCandy = v
									end,
								})
							end
							if bN("PXHalloweenTrickTreat") then
								b7:AddToggle("PXHalloweenTrickTreat", {
									Text = "Auto Trick-or-Treat",
									Description = "Visits Halloween doors & NPCs and picks treat dialogue",
									Default = _F,
									Callback = function(v)
										bu.PXHalloweenTrickTreat = v
										bK.Active.PXHalloweenTrickTreat = v
									end,
								})
							end
							if bN("PXHalloweenBoss") then
								b7:AddToggle("PXHalloweenBoss", {
									Text = "Auto Haunted Boss",
									Description = "Fights Haunted / Halloween event bosses & loots drops",
									Default = _F,
									Callback = function(v)
										bu.PXHalloweenBoss = v
										bK.Active.PXHalloweenBoss = v
										if not v then
											bT.cancelTween()
										end
									end,
								})
							end
						end
						local b5 = bt.Quest
						if b5 and type(b5.AddGroupbox) == "function" then
							local b6 = b5:AddGroupbox("Progression & Slot Extras", "award")
							if bN("PXAutoSelectSlotContinue") then
								b6:AddToggle("PXAutoSelectSlotContinue", {
									Text = "Auto Click Title Slot & Continue",
									Description = "Uses saved slot.txt at the title menu",
									Default = _F,
									Callback = function(v)
										bu.PXAutoSelectSlotContinue = v
										bK.Active.PXAutoSelectSlotContinue = v
									end,
								})
							end
							if bN("PXSoulGourdCycleAll") then
								b6:AddToggle("PXSoulGourdCycleAll", {
									Text = "Cycle All Soul Gourd Stats",
									Description = "Rotates Strength -> Vitality -> Spirit -> Agility on gain",
									Default = _F,
									Callback = function(v)
										bu.PXSoulGourdCycleAll = v
										bK.Active.PXSoulGourdCycleAll = v
									end,
								})
							end
							if bN("PXAutoEatInterval") then
								b6:AddSlider("PXAutoEatInterval", {
									Text = "Body Eat Interval",
									Description = "Delay between Hollow corpse checks",
									Default = 0.35,
									Min = 0.15,
									Max = 2.0,
									Decimals = 2,
									Suffix = "s",
									Callback = function(v)
										local b7 = _tn(v) or 0.35
										bu.PXAutoEatInterval = b7
										bK.Active.PXAutoEatInterval = b7
									end,
								})
							end
						end
						local b6 = bK.Timers
						local function b7(b8, b9)
							local b_ = bM()
							if (b_ - (b6[b8] or 0)) < b9 then
								return _F
							end
							b6[b8] = b_
							return _T
						end
						_tin(S.StepHooks, {
							name = "FarmExt_MovementAssist",
							fn = function(dt)
								if bL() then
									return
								end
								bT.stepNoSlow(dt)
								bT.stepBunnyHop()
								bT.stepJumpUnlock()
								bT.stepSpin()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmExt_InvasionsAndMobs",
							fn = function()
								if bL() or not b7("Invasions", 0.16) then
									return
								end
								bX.step()
								bZ.stepFactionAndMobFarm()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmExt_TimeGateAndDungeons",
							fn = function()
								if bL() or not b7("TimeGate", 0.14) then
									return
								end
								bY.step()
								bZ.stepDungeonAndRaid()
								bZ.stepWorldBoss()
								bZ.stepMenosAndStorm()
								bZ.stepOrbsAndTimeBubbles()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmExt_HalloweenEvents",
							fn = function()
								if bL() or not b7("Halloween", 0.22) then
									return
								end
								b0.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmExt_QuestsAndSlot",
							fn = function()
								if bL() or not b7("Progression", 0.25) then
									return
								end
								bW.stepAutoSelectSlot()
								b1.stepAutoEat()
								b1.stepLostSoulFarm()
								b1.stepShikaiAndMastery()
								b1.stepUraharaQuest()
								b1.stepAutoGym()
								b1.stepMoneyFarm()
								b1.stepDebtAndRomanian()
								b1.stepSoulGourd()
							end,
						})
						_tin(S.UnloadHooks, function()
							for k in _pr(bK.Active) do
								bK.Active[k] = _F
							end
							for _, b8 in _ip(b2) do
								bu[b8] = _F
							end
							bu.MobResting = _F
							bT.cancelTween()
							bX.resetFSM()
							table.clear(bK.FSM.Dungeon.VisitedPortals)
							table.clear(bK.FSM.Halloween.VisitedNodes)
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bm)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bt = bq.Tabs or {}
					local S = bq.S or {}
					local bu = bq.State or S.State or {}
					local bw = bq.Connections or S.Connections or {}
					local bx = bq.Cache or {}
					local by = bq.Helpers or {}
					local bz = bq.GAME_DATA or {}
					S.State = bu
					S.Connections = bw
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bA = bq.Players or game:GetService("Players")
					local bB = bq.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bC = bq.RunService or game:GetService("RunService")
					local bD = bq.UserInputService or game:GetService("UserInputService")
					local bE = bq.TweenService or game:GetService("TweenService")
					local bF = bq.TeleportService or game:GetService("TeleportService")
					local bG = bq.HttpService or game:GetService("HttpService")
					local bH = bq.VirtualUser or game:GetService("VirtualUser")
					local bI = bq.LocalPlayer or (bA and bA.LocalPlayer)
					local bJ = bq.safeCall
						or function(bK, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bL = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Peroxide:Module03] " .. _ts(bK) .. ": " .. _ts(bL))
							end
							return ok, bL
						end
					local bK = bq.getFlag
						or function(bL, bM)
							if bu[bL] ~= nil then
								return bu[bL]
							end
							local bN = br and br.Flags or {}
							if bN[bL] ~= nil then
								return bN[bL]
							end
							local bO = br and br.Options and br.Options[bL]
							if type(bO) == "table" and bO.Value ~= nil then
								return bO.Value
							end
							local bP = br and br.Toggles and br.Toggles[bL]
							if type(bP) == "table" and bP.Value ~= nil then
								return bP.Value
							end
							return bM
						end
					local function bL(bM, bN, bO)
						if br and type(br.Notify) == "function" then
							_pc(
								br.Notify,
								br,
								{ Title = _ts(bM or "Peroxide"), Description = _ts(bN or ""), Time = bO or 3 }
							)
						end
					end
					bq.ProgressionExt = bq.ProgressionExt or {}
					local bM = bq.ProgressionExt
					local bN = {
						PXAutoBankai = _F,
						PXAutoSegunda = _F,
						PXAutoVollstandig = _F,
						PXAutoTwinSoul = _F,
						PXAutoVizard = _F,
						PXAutoResurreccion = _F,
						PXAutoSchrift = _F,
						PXMasteryMode = "Unlock & Mastery",
						PXBossSafeHP = 25,
						PXBossAutoSkills = _T,
						PXAutoLimiter = _F,
						PXAutoHollowEvo = _F,
						PXAutoStats = _F,
						PXAutoStatFocus = "Balanced",
						PXStatCapStrength = 500,
						PXStatCapVitality = 500,
						PXStatCapSpirit = 500,
						PXStatCapAgility = 500,
						PXAutoHospital = _F,
						PXAutoDojo = _F,
						PXAutoKisukeTrain = _F,
						PXMinigameSolver = _F,
						PXAutoMissionBoard = _F,
						PXMissionBoardRegion = "Auto (Current World)",
						PXAutoQuestTurnIn = _T,
						PXAutoRewardLoot = _F,
						PXSpotResumeEnabled = _T,
						PXSpotAutoRestore = _T,
						PXAutoBossPriority = "Bosses First",
					}
					for k, v in _pr(bN) do
						if bu[k] == nil then
							bu[k] = v
						end
					end
					local bO = {
						Unloaded = _F,
						ActiveLockOwner = nil,
						ActiveTween = nil,
						LastStreamAt = 0,
						LastMeditateAt = 0,
						LastSkillAt = 0,
						SkillCycleIdx = 0,
						SkillCooldowns = {},
						BossPhase = {},
						BossResting = {},
						LastDialogueAt = 0,
						DialogueHistory = {},
						LastGourdStatIdx = 1,
						LastGourdStatSnapshot = nil,
						LastStatAllocAt = 0,
						LastQuestAcceptAt = 0,
						LastQuestTurnInAt = 0,
						LastMinigameActAt = 0,
						LastVizardCastAt = 0,
						LastLimiterCheckAt = 0,
						LastHollowEatAt = 0,
						LastRewardCheckAt = 0,
						SpotRestoredOnce = _F,
						VisitedServers = {},
						HookIntervals = { Boss = 0, Minigame = 0, Quest = 0, Stats = 0, Spot = 0 },
						Conns = {},
					}
					bM.Runtime = bO
					bM.Data = bM.Data or {}
					bM.Bosses = bM.Bosses or {}
					bM.Limiters = bM.Limiters or {}
					bM.Minigames = bM.Minigames or {}
					bM.Quests = bM.Quests or {}
					bM.Stats = bM.Stats or {}
					bM.Spot = bM.Spot or {}
					do
						local function bP()
							return os.clock()
						end
						local function bQ(bR)
							local bS = bR or bI
							if _tf(bS) ~= "Instance" then
								return nil
							end
							return bS.Character
						end
						local function bR(bS)
							local bT = bS
							if _tf(bS) == "Instance" and bS:IsA("Player") then
								bT = bS.Character
							elseif bS == nil then
								bT = bQ()
							end
							if _tf(bT) ~= "Instance" then
								return nil
							end
							return bT:FindFirstChild("HumanoidRootPart") or bT:FindFirstChildWhichIsA("BasePart")
						end
						local function bS(bT)
							local bU = bT
							if _tf(bT) == "Instance" and bT:IsA("Player") then
								bU = bT.Character
							elseif bT == nil then
								bU = bQ()
							end
							if _tf(bU) ~= "Instance" then
								return nil
							end
							return bU:FindFirstChildOfClass("Humanoid")
						end
						local function bT(bU)
							local bV = bU
							if _tf(bU) == "Instance" and bU:IsA("Player") then
								bV = bU.Character
							elseif bU == nil then
								bV = bQ()
							end
							if _tf(bV) ~= "Instance" then
								return _F
							end
							local bW = bS(bV)
							local bX = bR(bV)
							return bW ~= nil and bX ~= nil and bW.Health > 0
						end
						local function bU(bV)
							local bW = bS(bV)
							if not bW or bW.MaxHealth <= 0 then
								return 0
							end
							return (bW.Health / bW.MaxHealth) * 100
						end
						local function bV(bW, bX)
							if not bK("PXMobRecover", _T) then
								bO.BossResting[bW] = _F
								return _F
							end
							local bY = bU()
							local bZ = _tn(bX or bK("PXBossSafeHP", 25)) or 25
							local b0 = _tn(bK("PXMobResume", 65)) or 65
							if b0 <= bZ then
								b0 = _mn(95, bZ + 25)
							end
							if bY <= bZ then
								bO.BossResting[bW] = _T
							elseif bO.BossResting[bW] and bY >= b0 then
								bO.BossResting[bW] = _F
							end
							return bO.BossResting[bW] == _T
						end
						local function bW(bX)
							local t = _tf(bX)
							if t == "Vector3" then
								return bX
							elseif t == "CFrame" then
								return bX.Position
							elseif t ~= "Instance" then
								return nil
							end
							if bX:IsA("Player") then
								local ch = bX.Character
								if not ch then
									return nil
								end
								bX = ch
							end
							if bX:IsA("BasePart") then
								return bX.Position
							elseif bX:IsA("Attachment") then
								return bX.WorldPosition
							elseif bX:IsA("Model") then
								local bY = bX:FindFirstChild("HumanoidRootPart")
								if bY and bY:IsA("BasePart") then
									return bY.Position
								end
								if bX.PrimaryPart then
									return bX.PrimaryPart.Position
								end
								local ok, bZ = _pc(bX.GetPivot, bX)
								if ok and _tf(bZ) == "CFrame" then
									return bZ.Position
								end
							end
							local bp = bX:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						local function bX(bY)
							local t = _tf(bY)
							if t == "CFrame" then
								return bY
							elseif t == "Vector3" then
								return _cf(bY)
							elseif t ~= "Instance" then
								return nil
							end
							if bY:IsA("Player") then
								local ch = bY.Character
								if not ch then
									return nil
								end
								bY = ch
							end
							if bY:IsA("BasePart") then
								return bY.CFrame
							elseif bY:IsA("Attachment") then
								return bY.WorldCFrame
							elseif bY:IsA("Model") then
								local bZ = bY:FindFirstChild("HumanoidRootPart")
								if bZ and bZ:IsA("BasePart") then
									return bZ.CFrame
								end
								if bY.PrimaryPart then
									return bY.PrimaryPart.CFrame
								end
								local ok, b0 = _pc(bY.GetPivot, bY)
								if ok and _tf(b0) == "CFrame" then
									return b0
								end
							end
							local bp = bY:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.CFrame or nil
						end
						local function bY()
							if bO.ActiveTween then
								_pc(function()
									bO.ActiveTween:Cancel()
								end)
								bO.ActiveTween = nil
							end
							if bx.ActiveTween then
								_pc(function()
									bx.ActiveTween:Cancel()
								end)
								bx.ActiveTween = nil
							end
						end
						local function bZ(b0)
							if not bI or _tf(b0) ~= "Vector3" then
								return
							end
							if (bP() - bO.LastStreamAt) < 1.25 then
								return
							end
							bO.LastStreamAt = bP()
							if type(bI.RequestStreamAroundAsync) == "function" then
								_pc(function()
									bI:RequestStreamAroundAsync(b0)
								end)
							end
						end
						local function b0(b1, b2, b3)
							local b4 = bR()
							if not b4 or _tf(b1) ~= "CFrame" then
								return _F
							end
							local b5 = b2 or bK("PXMob", "Teleport")
							local b6 = _tn(b3 or bK("PXInvasionSpeed", 140)) or 140
							local b7 = (b4.Position - b1.Position).Magnitude
							if b7 > 450 then
								bZ(b1.Position)
							end
							_pc(function()
								b4.AssemblyLinearVelocity = _V3.zero
								b4.AssemblyAngularVelocity = _V3.zero
							end)
							if b5 == "Tween" and bE and b7 > 6 then
								bY()
								local b8 = _mc(b7 / _mx(15, b6), 0.05, 10)
								local ok, tw = _pc(function()
									return bE:Create(b4, _tw(b8, Enum.EasingStyle.Linear), { CFrame = b1 })
								end)
								if ok and tw then
									bO.ActiveTween = tw
									tw:Play()
									return _T
								end
							end
							bY()
							b4.CFrame = b1
							return _T
						end
						local function b1(b2, b3, b4, b5)
							if _tf(b2) ~= "Instance" or not b2:IsA("BasePart") then
								return nil
							end
							local b6 = b3 or bK("PXMobRadius", "Behind")
							local b7 = _tn(b4 or bK("PXMobDistance", 4.0)) or 4.0
							if b5 then
								b6 = "Above"
								b7 = _mx(b7 + 4, 8.5)
							end
							local b8 = b2.Position
							if b6 == "Above" then
								return _cf(b8 + _vn(0, b7, 0), b8)
							elseif b6 == "Below" then
								return _cf(b8 - _vn(0, b7, 0), b8)
							elseif b6 == "In Front" then
								return _cf((b2.CFrame * _cf(0, 0, -b7)).Position, b8)
							end
							return _cf((b2.CFrame * _cf(0, 0, b7)).Position, b8)
						end
						local function b2(b3)
							if _tf(b3) ~= "Instance" then
								return _F
							end
							local b4 = b3:IsA("ProximityPrompt") and b3
								or b3:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if b4 and type(fireproximityprompt) == "function" then
								local ok = _pc(fireproximityprompt, b4)
								if ok then
									return _T
								end
							end
							local b5 = b3:IsA("ClickDetector") and b3 or b3:FindFirstChildWhichIsA("ClickDetector", _T)
							if b5 and type(fireclickdetector) == "function" then
								local ok = _pc(fireclickdetector, b5)
								if ok then
									return _T
								end
							end
							local b6 = bR()
							local b7 = b3:IsA("BasePart") and b3 or b3:FindFirstChildWhichIsA("BasePart", _T)
							if b6 and b7 and type(firetouchinterest) == "function" then
								_pc(firetouchinterest, b6, b7, 0)
								_pc(firetouchinterest, b6, b7, 1)
								return _T
							end
							return _F
						end
						local function b3(b4)
							if type(by.findRemote) == "function" then
								local r = by.findRemote(b4)
								if r then
									return r
								end
							end
							if not bB or type(b4) ~= "string" or #b4 == 0 then
								return nil
							end
							for _, b5 in _ip({ "Remotes", "Events", "Network" }) do
								local b6 = bB:FindFirstChild(b5)
								if b6 then
									local b7 = b6:FindFirstChild(b4) or b6:FindFirstChild(b4, _T)
									if b7 and (b7:IsA("RemoteEvent") or b7:IsA("RemoteFunction")) then
										return b7
									end
								end
							end
							local b5 = bB:FindFirstChild(b4, _T)
							if b5 and (b5:IsA("RemoteEvent") or b5:IsA("RemoteFunction")) then
								return b5
							end
							return nil
						end
						local function b4(b5, ...)
							local b6 = b3(b5)
							if not b6 then
								return _F
							end
							if b6:IsA("RemoteEvent") then
								local ok = _pc(b6.FireServer, b6, ...)
								return ok
							elseif b6:IsA("RemoteFunction") then
								local b7 = { ... }
								local ok, b8 = _pc(function()
									return b6:InvokeServer(table.unpack(b7))
								end)
								return ok, b8
							end
							return _F
						end
						local function b5(b6, b7)
							if type(by.sendPeroxideInput) == "function" then
								by.sendPeroxideInput(b6, _T)
								_tkd(b7 or 0.12, by.sendPeroxideInput, b6, _F)
								return _T
							end
							local b8 = bB and bB:FindFirstChild("Remotes")
							local b9 = b8 and b8:FindFirstChild("Input")
							if b9 and b9:IsA("RemoteEvent") then
								_pc(
									b9.FireServer,
									b9,
									{ InputState = Enum.UserInputState.Begin, Pressing = _T, Key = b6 }
								)
								_tkd(b7 or 0.12, function()
									_pc(
										b9.FireServer,
										b9,
										{ InputState = Enum.UserInputState.End, Pressing = _F, Key = b6 }
									)
								end)
								return _T
							end
							return _F
						end
						local function b6(b7)
							if _tf(b7) == "Instance" then
								local b8 = b7:GetAttribute("NPCID")
									or b7:GetAttribute("npcId")
									or b7:GetAttribute("NpcName")
								if b8 ~= nil then
									return b8
								end
								return b7.Name
							end
							return b7
						end
						local function b7()
							if bO.Conns.Dialogue and bO.Conns.Dialogue.Connected then
								return
							end
							local b8 = b3("Dialogue") or b3("NpcDialogue")
							if b8 and b8:IsA("RemoteEvent") and b8.OnClientEvent then
								bO.Conns.Dialogue = b8.OnClientEvent:Connect(function(b9)
									if type(b9) ~= "table" then
										return
									end
									local b_ = {
										npc = b9.Npc,
										responses = b9.rESPONSES or b9.Responses or {},
										text = b9.Text or b9.Dialogue or b9.Message or "",
										at = bP(),
									}
									bx.LastDialogue = b_
									bO.LastDialogueAt = b_.at
									_tin(bO.DialogueHistory, b_)
									if #bO.DialogueHistory > 20 then
										_trm(bO.DialogueHistory, 1)
									end
								end)
							end
						end
						local function b8(b9, b_)
							local ca = b3("Dialogue") or b3("NpcDialogue")
							if ca and ca:IsA("RemoteEvent") then
								_pc(ca.FireServer, ca, { Npc = b6(b9), rESPONSE = b_ })
								return _T
							end
							return _F
						end
						local function b9(b_, ca, cb)
							b7()
							if type(ca) ~= "table" or #ca == 0 then
								return nil
							end
							local cc = bP() + (cb or 2.0)
							while bP() < cc and not bO.Unloaded and not S.Unloaded do
								local cd = bx.LastDialogue
								if cd and type(cd.responses) == "table" and (bP() - (cd.at or 0)) <= 6 then
									for _, kw in _ip(ca) do
										local ce = _slw(_ts(kw))
										for _, cg in _ip(cd.responses) do
											if type(cg) == "string" and _sfi(_slw(cg), ce, 1, _T) then
												b8(cd.npc or b_, cg)
												return cg
											end
										end
									end
								end
								local pg = bI and bI:FindFirstChild("PlayerGui")
								if pg then
									local ce = pg:FindFirstChild("Dialogue")
										or pg:FindFirstChild("DialogueGui")
										or pg:FindFirstChild("NpcDialogue")
									if ce and ce.Enabled ~= _F then
										for _, kw in _ip(ca) do
											local cg = _slw(_ts(kw))
											for _, ci in _ip(ce:GetDescendants()) do
												if (ci:IsA("TextButton") or ci:IsA("ImageButton")) and ci.Visible then
													local cj = ci:IsA("TextButton") and ci.Text or ""
													local ck = ci:FindFirstChildWhichIsA("TextLabel")
													if #cj == 0 and ck then
														cj = ck.Text or ""
													end
													if #cj > 0 and _sfi(_slw(cj), cg, 1, _T) then
														if type(getconnections) == "function" then
															local ok, cm = _pc(getconnections, ci.MouseButton1Click)
															if ok and type(cm) == "table" then
																for _, c in _ip(cm) do
																	_pc(c.Fire, c)
																end
															end
														end
														b8(b_, cj)
														return cj
													end
												end
											end
										end
									end
								end
								_tkw(0.12)
							end
							return nil
						end
						local function b_(ca, cb, cc)
							if _tf(ca) ~= "Instance" then
								return _F, nil
							end
							local cf = bX(ca)
							if not cf then
								return _F, nil
							end
							local cd = bR()
							if cd and (cd.Position - cf.Position).Magnitude > 10 then
								b0(cf * _cf(0, 0, 3.5))
								_tkw(0.15)
							end
							b7()
							b2(ca)
							local ce = nil
							if cb and #cb > 0 then
								ce = b9(ca, cb, cc or 1.6)
							end
							return _T, ce
						end
						bM.Util = {
							getNow = bP,
							getChar = bQ,
							getRoot = bR,
							getHum = bS,
							isAlive = bT,
							getHpPercent = bU,
							shouldRestForRecovery = bV,
							resolvePosition = bW,
							resolveCFrame = bX,
							cancelActiveTween = bY,
							streamAround = bZ,
							moveToTargetCF = b0,
							computeCombatCFrame = b1,
							triggerInteractable = b2,
							findRemote = b3,
							fireRemote = b4,
							pulseInputKey = b5,
							resolveNpcId = b6,
							ensureDialogueConn = b7,
							sayDialogue = b8,
							pickDialogueOption = b9,
							interactWithNpc = b_,
						}
					end
					do
						local U = bM.Util
						local function bP(bQ)
							if type(by.getPeroxideStat) == "function" then
								local v = by.getPeroxideStat(bQ)
								if v ~= nil then
									return v
								end
							end
							local ok, bR = _pc(function()
								local bS = type(getrenv) == "function" and getrenv() or _G
								local bT = bS and bS._G and bS._G.Data
								local bU = bT and bT.Stats
								if bU and bU[bQ .. "Stat"] and bU[bQ .. "Snf"] then
									return bU[bQ .. "Stat"].Value * 1000000 + bU[bQ .. "Snf"].Value
								end
								return nil
							end)
							if ok and bR ~= nil then
								return bR
							end
							if bI then
								local bS = bI:FindFirstChild("Stats")
								if bS then
									local bT = bS:FindFirstChild(bQ) or bS:FindFirstChild(bQ .. "Stat")
									if bT and bT:IsA("ValueBase") and type(bT.Value) == "number" then
										return bT.Value
									end
								end
								local bT = bI:GetAttribute(bQ)
								if type(bT) == "number" then
									return bT
								end
							end
							return nil
						end
						local function bQ(bR)
							local ok, bS = _pc(function()
								local bT = type(getrenv) == "function" and getrenv() or _G
								local bU = bT and bT._G and bT._G.Data and bT._G.Data.Stats
								if bU and bU[bR .. "Stat"] then
									return _tn(bU[bR .. "Stat"].Value)
								end
								return nil
							end)
							if ok and bS ~= nil then
								return bS
							end
							local bT = bP(bR)
							if bT then
								return _mf(bT / 1000000)
							end
							return 0
						end
						local function bR()
							local bS = {
								Strength = bQ("Strength"),
								Vitality = bQ("Vitality"),
								Spirit = bQ("Spirit"),
								Agility = bQ("Agility"),
								StrengthRaw = bP("Strength"),
								VitalityRaw = bP("Vitality"),
								SpiritRaw = bP("Spirit"),
								AgilityRaw = bP("Agility"),
								Level = 0,
								Points = 0,
								Yen = 0,
							}
							_pc(function()
								local bT = type(getrenv) == "function" and getrenv() or _G
								local bU = bT and bT._G and bT._G.Data
								if type(bU) == "table" then
									if bU.Level and bU.Level.Value then
										bS.Level = _tn(bU.Level.Value) or 0
									end
									if bU.Yen and bU.Yen.Value then
										bS.Yen = _tn(bU.Yen.Value) or 0
									end
									local bV = bU.Stats
									if bV then
										for _, bW in _ip({ "Points", "StatPoints", "AvailablePoints", "UnusedPoints" }) do
											if bV[bW] and bV[bW].Value then
												bS.Points = _tn(bV[bW].Value) or 0
												break
											end
										end
									end
								end
							end)
							if bI then
								local sf = bI:FindFirstChild("Stats")
								if sf then
									for _, bT in _ip({ "Points", "StatPoints", "AvailablePoints" }) do
										local v = sf:FindFirstChild(bT)
										if v and v:IsA("ValueBase") and type(v.Value) == "number" then
											bS.Points = _mx(bS.Points, v.Value)
										end
									end
									local bT = sf:FindFirstChild("Level")
									if bT and bT:IsA("ValueBase") and type(bT.Value) == "number" then
										bS.Level = _mx(bS.Level, bT.Value)
									end
								end
							end
							return bS
						end
						local function bS(bT)
							if not bI then
								return _F, nil
							end
							for _, bU in _ip({ bI:FindFirstChild("Backpack"), U.getChar() }) do
								if bU then
									for _, bV in _ip(bU:GetChildren()) do
										if bV:IsA("Tool") then
											local bW = _slw(bV.Name)
											for _, kw in _ip(bT) do
												if _sfi(bW, _slw(kw), 1, _T) then
													return _T, bV
												end
											end
										end
									end
								end
							end
							return _F, nil
						end
						local function bT()
							local bU = {
								Race = "Unknown",
								Stage = "Base",
								HasShikai = _F,
								HasBankai = _F,
								HasVizard = _F,
								HasResurreccion = _F,
								HasSegunda = _F,
								HasSchrift = _F,
								HasVollstandig = _F,
								HasFullbring = _F,
								HasTwinSoul = _F,
							}
							local bV = U.getChar()
							local bW = { bI, bV }
							for _, bX in _ip(bW) do
								if _tf(bX) == "Instance" then
									local bY = bX:GetAttribute("Race")
										or bX:GetAttribute("Faction")
										or bX:GetAttribute("Species")
									if type(bY) == "string" and #bY > 0 then
										bU.Race = bY
									end
									if bX:GetAttribute("Shikai") then
										bU.HasShikai = _T
									end
									if bX:GetAttribute("Bankai") then
										bU.HasBankai = _T
									end
									if bX:GetAttribute("Vizard") or bX:GetAttribute("Mask") then
										bU.HasVizard = _T
									end
									if bX:GetAttribute("Resurreccion") then
										bU.HasResurreccion = _T
									end
									if bX:GetAttribute("Segunda") then
										bU.HasSegunda = _T
									end
									if bX:GetAttribute("Schrift") then
										bU.HasSchrift = _T
									end
									if bX:GetAttribute("Vollstandig") then
										bU.HasVollstandig = _T
									end
									if bX:GetAttribute("Fullbring") then
										bU.HasFullbring = _T
									end
									if bX:GetAttribute("TwinSoul") then
										bU.HasTwinSoul = _T
									end
								end
							end
							if bU.Race == "Unknown" then
								if bS({ "cero", "bala", "hierro", "sonido", "pesquisa", "garganta" }) then
									bU.Race = "Hollow/Arrancar"
								elseif bS({ "heiligen", "vollstandig", "quincy", "hirenkyaku", "blut" }) then
									bU.Race = "Quincy"
								elseif bS({ "bringer", "twin soul", "fullbring" }) then
									bU.Race = "Fullbringer"
								elseif
									bS({ "shikai", "bankai", "zanpakuto", "kido", "hado", "bakudo", "flashstep" })
								then
									bU.Race = "Soul Reaper"
								end
							end
							if bU.HasBankai then
								bU.Stage = "Bankai"
							elseif bU.HasSegunda then
								bU.Stage = "Segunda"
							elseif bU.HasVollstandig then
								bU.Stage = "Vollstandig"
							elseif bU.HasTwinSoul then
								bU.Stage = "Twin Soul"
							elseif bU.HasShikai then
								bU.Stage = "Shikai"
							elseif bU.HasResurreccion then
								bU.Stage = "Resurreccion"
							elseif bU.HasSchrift then
								bU.Stage = "Schrift"
							end
							return bU
						end
						local function bU()
							local bV = {}
							local bW = {}
							if not bI then
								return bV
							end
							for _, bX in _ip({ bI:FindFirstChild("Backpack"), U.getChar() }) do
								if bX then
									for _, bY in _ip(bX:GetChildren()) do
										if bY:IsA("Tool") and bY:GetAttribute("AbilityIcon") and not bW[bY.Name] then
											bW[bY.Name] = _T
											local bZ = _slw(bY.Name)
											local b0 = "Attack"
											if
												_sfi(bZ, "heal", 1, _T)
												or _sfi(bZ, "regen", 1, _T)
												or _sfi(bZ, "med", 1, _T)
											then
												b0 = "Heal"
											elseif
												_sfi(bZ, "evas", 1, _T)
												or _sfi(bZ, "dash", 1, _T)
												or _sfi(bZ, "counter", 1, _T)
											then
												b0 = "Defensive"
											elseif
												_sfi(bZ, "bankai", 1, _T)
												or _sfi(bZ, "segunda", 1, _T)
												or _sfi(bZ, "vollstandig", 1, _T)
												or _sfi(bZ, "twin", 1, _T)
												or _sfi(bZ, "vizard", 1, _T)
												or _sfi(bZ, "mask", 1, _T)
											then
												b0 = "Mode"
											end
											_tin(bV, { name = bY.Name, role = b0, tool = bY })
										end
									end
								end
							end
							table.sort(bV, function(a, b)
								return a.name < b.name
							end)
							return bV
						end
						local function bV()
							if type(by.equipWeaponTool) == "function" then
								by.equipWeaponTool()
								return
							end
							local bW = U.getChar()
							local bX = U.getHum(bW)
							if not bW or not bX or not bI then
								return
							end
							if bW:GetAttribute("WeaponOut") then
								return
							end
							if (U.getNow() - (bx.LastWeaponPressAt or 0)) >= 2.5 then
								bx.LastWeaponPressAt = U.getNow()
								U.pulseInputKey("Sheath", 0.15)
							end
							local bp = bI:FindFirstChild("Backpack")
							if bp then
								for _, bY in _ip(bp:GetChildren()) do
									if bY:IsA("Tool") and not bY:GetAttribute("AbilityIcon") then
										_pc(bX.EquipTool, bX, bY)
										return
									end
								end
							end
						end
						local function bW(bX)
							if type(by.castSkillByName) == "function" then
								by.castSkillByName(bX)
								return _T
							end
							if type(bX) ~= "string" or #bX == 0 or not bI then
								return _F
							end
							local bY = U.getChar()
							local bZ = U.getHum(bY)
							local bp = bI:FindFirstChild("Backpack")
							local b0 = (bY and bY:FindFirstChild(bX)) or (bp and bp:FindFirstChild(bX))
							if b0 and b0:IsA("Tool") and bZ and bZ.Health > 0 then
								if b0.Parent ~= bY then
									_pc(bZ.EquipTool, bZ, b0)
								end
								_pc(b0.Activate, b0)
								return _T
							end
							U.pulseInputKey(bX, 0.15)
							return _T
						end
						local function bX()
							if type(by.performAttackSwing) == "function" then
								by.performAttackSwing()
								return
							end
							bV()
							local bY = U.getChar()
							local bZ = bY and bY:FindFirstChildOfClass("Tool")
							if bZ then
								_pc(bZ.Activate, bZ)
							end
							if U.pulseInputKey(Enum.UserInputType.MouseButton1, 0.08) then
								return
							end
							if bH then
								_pc(function()
									bH:CaptureController()
									bH:Button1Down(_v2(0, 0))
									_tkw(0.02)
									bH:Button1Up(_v2(0, 0))
								end)
							end
						end
						local function bY(bZ, b0)
							b0 = b0 or {}
							local b1 = U.getRoot()
							local b2 = U.getRoot(bZ)
							if not b1 or not b2 then
								return
							end
							local b3 = b2.Position
							b1.CFrame = _CF.lookAt(b1.Position, _vn(b3.X, b1.Position.Y, b3.Z))
							if bK("PXAutoSkillsEquip", _T) then
								bV()
							end
							bX()
							if b0.useSkills == _F then
								return
							end
							local b4 = U.getNow()
							local b5 = _tn(bK("PXAutoSkillsGap", 2.0)) or 2.0
							if (b4 - bO.LastSkillAt) < b5 then
								return
							end
							local b6 = bK("PXAutoSkillsPick", {})
							local b7 = bU()
							local b8 = {}
							if type(b6) == "table" and next(b6) ~= nil then
								for _, b9 in _ip(b7) do
									if b6[b9.name] == _T then
										_tin(b8, b9)
									end
								end
							else
								for _, b9 in _ip(b7) do
									if b9.role ~= "Heal" or U.getHpPercent() < 65 then
										_tin(b8, b9)
									end
								end
							end
							if #b8 == 0 then
								return
							end
							local b9 = (b3 - b1.Position).Magnitude
							local b_ = _tn(bK("PXAutoSkillsRange", 45)) or 45
							if b9 > b_ then
								return
							end
							bO.SkillCycleIdx = (bO.SkillCycleIdx % #b8) + 1
							local ca = b8[bO.SkillCycleIdx]
							if ca then
								local cb = bO.SkillCooldowns[ca.name] or 0
								if (b4 - cb) >= 1.5 then
									bO.SkillCooldowns[ca.name] = b4
									bO.LastSkillAt = b4
									bW(ca.name)
								end
							end
						end
						bM.Stats.readPeroxideStat = bP
						bM.Stats.readStatLevelOnly = bQ
						bM.Stats.readAllStats = bR
						bM.Stats.detectRaceAndStage = bT
						bM.Stats.hasToolMatching = bS
						bM.Stats.getSkillCatalog = bU
						bM.Stats.ensureWeaponDrawn = bV
						bM.Stats.castSingleSkill = bW
						bM.Stats.swingWeapon = bX
						bM.Stats.executeCombatRotation = bY
					end
					do
						local bP = {
							Bankai = {
								Flag = "PXAutoBankai",
								DisplayName = "Bankai",
								RaceHint = "Soul Reaper",
								RequiresSpiritRealm = _T,
								NameKeywords = { "bankai", "zanpakuto", "inner spirit", "vessel", "spirit" },
								NpcNames = { "Kisuke Urahara", "Urahara", "Old Man Zangetsu", "Zangetsu" },
								DialogueKeywords = { "bankai", "fight", "challenge", "ready", "master", "spar", "yes" },
								Phase2Keywords = { "bankai", "phase 2", "unleashed", "awakened" },
								Phase2HpThreshold = 55,
								DefaultDistance = 4.2,
							},
							Segunda = {
								Flag = "PXAutoSegunda",
								DisplayName = "Segunda Etapa",
								RaceHint = "Hollow/Arrancar",
								RequiresSpiritRealm = _T,
								NameKeywords = { "segunda", "hollow prince", "inner hollow", "arrancar spirit", "vessel" },
								NpcNames = { "Hollow Prince", "Inner Hollow", "Segunda" },
								DialogueKeywords = { "segunda", "fight", "challenge", "power", "ready", "yes" },
								Phase2Keywords = { "segunda", "phase 2", "unleashed", "etapa" },
								Phase2HpThreshold = 55,
								DefaultDistance = 4.5,
							},
							Vollstandig = {
								Flag = "PXAutoVollstandig",
								DisplayName = "Vollstandig",
								RaceHint = "Quincy",
								RequiresSpiritRealm = _T,
								NameKeywords = { "vollstandig", "quincy spirit", "yhwach", "angel", "vessel" },
								NpcNames = { "Yhwach", "General Alberich", "Jugram", "Quincy Statue" },
								DialogueKeywords = { "vollstandig", "trial", "fight", "prove", "ready", "yes" },
								Phase2Keywords = { "vollstandig", "phase 2", "wings", "awakened" },
								Phase2HpThreshold = 55,
								DefaultDistance = 4.5,
							},
							TwinSoul = {
								Flag = "PXAutoTwinSoul",
								DisplayName = "Twin Soul",
								RaceHint = "Fullbringer",
								RequiresSpiritRealm = _T,
								NameKeywords = { "twin soul", "fullbring", "inner", "vessel", "spirit" },
								NpcNames = { "Ginjo", "Tsukishima", "Jackie", "Twin Soul" },
								DialogueKeywords = { "twin soul", "fullbring", "fight", "trial", "ready", "yes" },
								Phase2Keywords = { "twin", "phase 2", "awakened" },
								Phase2HpThreshold = 55,
								DefaultDistance = 4.2,
							},
							Vizard = {
								Flag = "PXAutoVizard",
								DisplayName = "Vizard Mask Mastery",
								RaceHint = "Soul Reaper",
								RequiresSpiritRealm = _F,
								NameKeywords = { "vizard", "hollow", "shinji", "inner hollow", "mask" },
								NpcNames = { "Shinji", "Shinji Hirako", "Vizard Trainer", "Hiyori" },
								DialogueKeywords = { "vizard", "mask", "train", "hollow", "spar", "yes" },
								Phase2Keywords = { "hollow", "berserk" },
								Phase2HpThreshold = 50,
								DefaultDistance = 4.0,
							},
							Resurreccion = {
								Flag = "PXAutoResurreccion",
								DisplayName = "Resurreccion",
								RaceHint = "Hollow/Arrancar",
								RequiresSpiritRealm = _T,
								NameKeywords = { "resurreccion", "inner hollow", "vessel", "hollow" },
								NpcNames = { "Inner Hollow", "Hollow Spirit" },
								DialogueKeywords = { "resurreccion", "fight", "unlock", "ready", "yes" },
								Phase2Keywords = { "resurreccion" },
								Phase2HpThreshold = 50,
								DefaultDistance = 4.0,
							},
							Schrift = {
								Flag = "PXAutoSchrift",
								DisplayName = "Schrift",
								RaceHint = "Quincy",
								RequiresSpiritRealm = _T,
								NameKeywords = { "schrift", "quincy", "vessel", "yhwach", "spirit" },
								NpcNames = { "Yhwach", "Haschwalth", "Quincy Altar" },
								DialogueKeywords = { "schrift", "trial", "grant", "ready", "yes" },
								Phase2Keywords = { "schrift" },
								Phase2HpThreshold = 50,
								DefaultDistance = 4.0,
							},
						}
						local bQ = {
							SoulReaper = {
								NpcNames = {
									"Kisuke Urahara",
									"Urahara",
									"Captain Tojo",
									"Byakuya",
									"Kenpachi",
									"Yamamoto",
									"Limiter",
								},
								Keywords = {
									"limit",
									"break",
									"promote",
									"rank",
									"shikai",
									"bankai",
									"mastery",
									"train",
									"yes",
								},
								Remotes = { "BreakLimiter", "Limiter", "RankUp", "Promote" },
							},
							Arrancar = {
								NpcNames = {
									"Hollow Prince",
									"Xavier",
									"Ulquiorra",
									"Starrk",
									"Nnoitra",
									"Arrancar Trainer",
								},
								Keywords = { "rip", "mask", "evolve", "arrancar", "vasto", "adjuchas", "segunda", "yes" },
								Remotes = { "RipMask", "EvolveHollow", "BreakLimiter", "RankUp" },
							},
							Quincy = {
								NpcNames = { "General Alberich", "Yhwach", "Haschwalth", "Quincy Trainer", "Rukia" },
								Keywords = { "schrift", "vollstandig", "quincy", "rank", "limit", "upgrade", "yes" },
								Remotes = { "QuincyUpgrade", "BreakLimiter", "RankUp" },
							},
							Fullbringer = {
								NpcNames = { "Ginjo", "Tsukishima", "Jackie", "Riruka", "Fullbring Trainer" },
								Keywords = { "fullbring", "twin soul", "evolve", "limit", "train", "yes" },
								Remotes = { "FullbringUpgrade", "BreakLimiter", "RankUp" },
							},
						}
						local bR = {
							Gym = {
								FolderHints = { "Gym", "Machines", "Training", "Interactables" },
								Keywords = { "bench", "treadmill", "squat", "pullup", "dumbbell", "barbell" },
								GuiNames = { "BillboardGui", "GymGui", "TrainingGui", "Minigame" },
							},
							Kisuke = {
								NpcNames = { "Kisuke Urahara", "Urahara", "Kisuke" },
								DialogueKeywords = { "train", "quest", "help", "work", "accept", "yes", "start" },
								GuiNames = { "BillboardGui", "UraharaGui", "TrainingGui", "Minigame" },
							},
							Hospital = {
								NpcNames = { "Nurse", "Doctor", "Healer", "Hospital", "Unohana", "Isane" },
								ObjectKeywords = { "hospital", "bed", "patient", "stretcher", "med", "bandage", "clinic" },
								DialogueKeywords = { "heal", "help", "patient", "job", "hospital", "accept", "yes" },
								GuiNames = { "BillboardGui", "HospitalGui", "Minigame", "MedicalGui" },
							},
							Dojo = {
								NpcNames = { "Sensei", "Dojo", "Instructor", "Master", "Trainer" },
								ObjectKeywords = { "dojo", "dummy", "sparring", "mat", "wood", "target" },
								DialogueKeywords = { "train", "dojo", "spar", "practice", "accept", "yes" },
								GuiNames = { "BillboardGui", "DojoGui", "TrainingGui", "Minigame" },
							},
						}
						local bS = {
							["Hollow Hunter"] = {
								BoardFolders = { "JobBoards", "MissionBoards", "QuestBoards", "Boards", "NPCs" },
								BoardKeywords = { "hollow hunter", "karakura", "bounty", "hunt", "jobboard", "mission" },
								DialogueKeywords = { "hollow", "hunt", "bounty", "accept", "yes", "quest", "job" },
								DefaultMobs = { "Hollow", "Fishbone", "Acidwire", "Shrieker", "Menos", "Rogue" },
							},
							["Soul Society"] = {
								BoardFolders = { "MissionBoards", "QuestBoards", "Boards", "JobBoards", "NPCs" },
								BoardKeywords = { "soul society", "seireitei", "division", "shinigami", "mission", "board" },
								DialogueKeywords = { "mission", "division", "hollow", "patrol", "accept", "yes" },
								DefaultMobs = { "Hollow", "Rogue Shinigami", "Menos", "Adjuchas", "Arrancar" },
							},
							["Hueco Mundo"] = {
								BoardFolders = { "MissionBoards", "QuestBoards", "Boards", "JobBoards", "NPCs" },
								BoardKeywords = { "hueco", "las noches", "espada", "arrancar", "mission", "board" },
								DialogueKeywords = { "hunt", "mission", "soul", "reaper", "hollow", "accept", "yes" },
								DefaultMobs = { "Hollow", "Menos", "Adjuchas", "Vasto Lorde", "Shinigami", "Quincy" },
							},
							["Wandenreich"] = {
								BoardFolders = { "MissionBoards", "QuestBoards", "Boards", "JobBoards", "NPCs" },
								BoardKeywords = { "wandenreich", "silbern", "quincy", "sternritter", "mission", "board" },
								DialogueKeywords = { "mission", "purge", "hollow", "reaper", "accept", "yes" },
								DefaultMobs = { "Hollow", "Shinigami", "Arrancar", "Soul Reaper" },
							},
							["Job Boards"] = {
								BoardFolders = { "JobBoards", "Boards" },
								BoardKeywords = { "job", "board", "delivery", "errand" },
								DialogueKeywords = { "deliver", "job", "accept", "yes" },
								DefaultMobs = {},
							},
						}
						local function bT(bU)
							if type(by.cleanMobName) == "function" then
								return by.cleanMobName(bU)
							end
							local bV =
								_ts(bU):gsub("%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x$", "")
							bV = bV:match("^(.-)_{") or bV
							bV = bV:gsub("^%s+", ""):gsub("%s+$", "")
							return bV
						end
						local function bU(bV)
							local U = bM.Util
							local bW = U.getRoot()
							local bX, bY = nil, math.huge
							local bZ = {}
							for _, fn in _ip({ "NPCs", "NPCS", "Npcs", "Interactables", "Trainers", "SpiritRealms" }) do
								local f = workspace:FindFirstChild(fn)
								if f then
									_tin(bZ, f)
								end
							end
							for _, b0 in _ip(bZ) do
								local b1 = (b0.Name == "SpiritRealms") and b0:GetDescendants() or b0:GetChildren()
								for _, b2 in _ip(b1) do
									if b2:IsA("Model") or b2:IsA("BasePart") then
										local b3 = _slw(b2.Name)
										local b4 = _F
										for _, b5 in _ip(bV) do
											if _sfi(b3, _slw(b5), 1, _T) then
												b4 = _T
												break
											end
										end
										if b4 then
											local b5 = U.resolvePosition(b2)
											if b5 then
												local d = bW and (b5 - bW.Position).Magnitude or 0
												if d < bY then
													bY = d
													bX = b2
												end
											end
										end
									end
								end
							end
							return bX, bY
						end
						local function bV(bW, bX)
							local U = bM.Util
							local bY = U.getRoot()
							if not bY then
								return nil, math.huge
							end
							local bZ = U.getChar()
							local b0, b1 = nil, bX or 2500
							local b2 = {
								workspace:FindFirstChild("SpiritRealms"),
								workspace:FindFirstChild("Live"),
								workspace:FindFirstChild("Entities"),
								workspace:FindFirstChild("Mobs"),
								workspace:FindFirstChild("Bosses"),
								workspace:FindFirstChild("NPCs"),
							}
							for _, b3 in _ip(b2) do
								if b3 then
									local b4 = (b3.Name == "SpiritRealms") and b3:GetDescendants() or b3:GetChildren()
									for _, b5 in _ip(b4) do
										if
											b5:IsA("Model")
											and b5 ~= bZ
											and (not bA or not bA:GetPlayerFromCharacter(b5))
										then
											local b6 = b5:FindFirstChildOfClass("Humanoid")
											local r = U.getRoot(b5)
											if b6 and b6.Health > 0 and r then
												local b7 = _slw(bT(b5.Name))
												local b8 = _F
												if type(bW) ~= "table" or #bW == 0 then
													b8 = _T
												else
													for _, kw in _ip(bW) do
														if _sfi(b7, _slw(kw), 1, _T) then
															b8 = _T
															break
														end
													end
												end
												if not b8 and b3.Name == "SpiritRealms" and bI then
													local b9 = b3:FindFirstChild(bI.Name)
													if b9 and b5:IsDescendantOf(b9) then
														b8 = _T
													end
												end
												if b8 then
													local d = (r.Position - bY.Position).Magnitude
													if d < b1 then
														b1 = d
														b0 = b5
													end
												end
											end
										end
									end
								end
							end
							return b0, b1
						end
						bM.Data.BOSS_SPECS = bP
						bM.Data.PROGRESSION_LIMITERS = bQ
						bM.Data.MINIGAME_STATIONS = bR
						bM.Data.MISSION_BOARDS = bS
						bM.Data.cleanEntityName = bT
						bM.Data.findNpcByKeywords = bU
						bM.Data.findLivingBossByKeywords = bV
					end
					do
						local U = bM.Util
						local bP = bM.Stats
						local bQ = bM.Data
						local function bR()
							if type(by.isInsideSpiritRealm) == "function" then
								return by.isInsideSpiritRealm()
							end
							local bS = U.getRoot()
							local bT = workspace:FindFirstChild("SpiritRealms")
							if not bS or not bT or not bI then
								return _F
							end
							local bU = bT:FindFirstChild(bI.Name)
							if not bU then
								return _F
							end
							local bV = U.resolvePosition(bU)
							return bV ~= nil and (bV - bS.Position).Magnitude < 600
						end
						local function bS()
							if (U.getNow() - bO.LastMeditateAt) < 2.2 then
								return _F
							end
							bO.LastMeditateAt = U.getNow()
							U.pulseInputKey(Enum.KeyCode.N, 0.2)
							U.pulseInputKey("Meditate", 0.2)
							U.fireRemote("Meditate")
							return _T
						end
						local function bT(bU, bV)
							if _tf(bU) ~= "Instance" then
								return _F
							end
							local bW = bU:FindFirstChildOfClass("Humanoid")
							local bX = (bW and bW.MaxHealth > 0) and ((bW.Health / bW.MaxHealth) * 100) or 100
							if bX <= (bV.Phase2HpThreshold or 55) then
								return _T
							end
							local bY = bU:GetAttribute("Phase")
								or bU:GetAttribute("Stage")
								or bU:GetAttribute("Awakened")
							if bY == 2 or bY == _T or bY == "Phase2" then
								return _T
							end
							local bZ = _slw(bU.Name)
							for _, kw in _ip(bV.Phase2Keywords or {}) do
								if _sfi(bZ, _slw(kw), 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bU()
							local bV = U.getChar()
							if not bV then
								return
							end
							if
								bV:GetAttribute("VizardActive")
								or bV:GetAttribute("MaskOn")
								or bV:GetAttribute("HollowMask")
							then
								return
							end
							if (U.getNow() - bO.LastVizardCastAt) < 4.0 then
								return
							end
							bO.LastVizardCastAt = U.getNow()
							local bW, bX = bP.hasToolMatching({ "vizard", "mask", "hollowfication" })
							if bW and bX then
								local bY = U.getHum(bV)
								if bY and bX.Parent ~= bV then
									_pc(bY.EquipTool, bY, bX)
								end
								_pc(bX.Activate, bX)
							end
							U.pulseInputKey("Vizard", 0.15)
							U.pulseInputKey("Mask", 0.15)
							U.fireRemote("Vizard")
							U.fireRemote("ToggleMask")
						end
						local function bV()
							local bW =
								{ "Bankai", "Segunda", "Vollstandig", "TwinSoul", "Vizard", "Resurreccion", "Schrift" }
							for _, bX in _ip(bW) do
								local bY = bQ.BOSS_SPECS[bX]
								if bY and bK(bY.Flag, _F) then
									return bX, bY
								end
							end
							return nil, nil
						end
						local function bW(bX, bY)
							if not U.isAlive() then
								return _F
							end
							local bZ = U.getRoot()
							if not bZ then
								return _F
							end
							if U.shouldRestForRecovery("Boss_" .. bX, bK("PXBossSafeHP", 25)) then
								local b0 = bZ.CFrame + _vn(0, 65, 0)
								U.moveToTargetCF(b0, "Teleport")
								return _T
							end
							local b0 = bK("PXMasteryMode", "Unlock & Mastery")
							local b1 = bP.detectRaceAndStage()
							if b0 == "Unlock Only" then
								if
									(bX == "Bankai" and b1.HasBankai)
									or (bX == "Segunda" and b1.HasSegunda)
									or (bX == "Vollstandig" and b1.HasVollstandig)
									or (bX == "TwinSoul" and b1.HasTwinSoul)
									or (bX == "Resurreccion" and b1.HasResurreccion)
									or (bX == "Schrift" and b1.HasSchrift)
									or (bX == "Vizard" and b1.HasVizard)
								then
									return _F
								end
							end
							if bX == "Vizard" then
								bU()
							end
							local b2 = bQ.findLivingBossByKeywords(bY.NameKeywords, 2500)
							if not b2 and bR() then
								b2 = bQ.findLivingBossByKeywords({}, 600)
							end
							if b2 then
								local b3 = U.getRoot(b2)
								if b3 then
									local b4 = bT(b2, bY)
									bO.BossPhase[bX] = b4 and 2 or 1
									local b5 = U.computeCombatCFrame(b3, nil, bY.DefaultDistance, b4)
									if b5 then
										U.moveToTargetCF(b5)
									end
									bP.executeCombatRotation(b2, { useSkills = bK("PXBossAutoSkills", _T) })
									return _T
								end
							end
							local b3 = bR()
							if b3 then
								local b4 = bQ.findNpcByKeywords(bY.NpcNames)
								if b4 then
									U.interactWithNpc(b4, bY.DialogueKeywords, 1.2)
								end
								return _T
							end
							local b4, b5 = bQ.findNpcByKeywords(bY.NpcNames)
							if b4 and b5 < 450 then
								U.interactWithNpc(b4, bY.DialogueKeywords, 1.4)
								if bY.RequiresSpiritRealm then
									bS()
								end
								return _T
							end
							if bY.RequiresSpiritRealm then
								bS()
								return _T
							end
							return _F
						end
						local function bX()
							local bY, bZ = bV()
							if not bY or not bZ then
								if bO.ActiveLockOwner and _ssb(bO.ActiveLockOwner, 1, 5) == "Boss:" then
									bO.ActiveLockOwner = nil
								end
								return _F
							end
							bO.ActiveLockOwner = "Boss:" .. bY
							return bW(bY, bZ)
						end
						bM.Bosses.isInsideSpiritRealm = bR
						bM.Bosses.triggerMeditate = bS
						bM.Bosses.isBossInPhaseTwo = bT
						bM.Bosses.ensureVizardMaskActive = bU
						bM.Bosses.getActiveBossKey = bV
						bM.Bosses.stepBossProfile = bW
						bM.Bosses.stepAllBosses = bX
					end
					do
						local U = bM.Util
						local bP = bM.Stats
						local bQ = bM.Data
						local bR = bz.SoulGourdStats or { "Strength", "Vitality", "Spirit", "Agility" }
						local function bS(bT)
							local bU = U.getRoot()
							if not bU then
								return {}
							end
							local bV = {}
							local bW = {}
							for _, bX in _ip({ "Effects", "Bodies", "Corpses", "Live" }) do
								local bY = workspace:FindFirstChild(bX)
								if bY then
									for _, bZ in _ip(bY:GetChildren()) do
										if
											bZ:IsA("Model")
											and not bW[bZ]
											and not bZ:FindFirstChild("IllynHsnos")
											and not bZ:GetAttribute("Eating")
										then
											local b0 = (bX == "Bodies" or bX == "Corpses")
											if not b0 then
												local b1 = bZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
												local b2 = _slw(bZ.Name)
												local b3 = b1 and _slw(b1.ActionText or "") or ""
												if
													_sfi(b3, "eat", 1, _T)
													or _sfi(b2, "hollow", 1, _T)
													or _sfi(b2, "corpse", 1, _T)
													or _sfi(b2, "body", 1, _T)
												then
													b0 = _T
												end
											end
											if b0 then
												local b1 = U.resolvePosition(bZ)
												if b1 and (b1 - bU.Position).Magnitude <= (bT or 300) then
													bW[bZ] = _T
													_tin(bV, { model = bZ, dist = (b1 - bU.Position).Magnitude })
												end
											end
										end
									end
								end
							end
							table.sort(bV, function(a, b)
								return a.dist < b.dist
							end)
							return bV
						end
						local function bT()
							if not bK("PXAutoHollowEvo", _F) or not U.isAlive() then
								return _F
							end
							local bU = U.getNow()
							if (bU - bO.LastHollowEatAt) >= 0.45 then
								local bV = bS(bK("PXMobEatRange", 80))
								if #bV > 0 then
									bO.LastHollowEatAt = bU
									local bW = bV[1].model
									local cf = U.resolveCFrame(bW)
									if cf then
										U.moveToTargetCF(cf * _cf(0, 1.5, 0))
										_tkw(0.15)
										U.triggerInteractable(bW)
										U.pulseInputKey(Enum.KeyCode.B, 0.12)
										return _T
									end
								end
							end
							local bV = bQ.findLivingBossByKeywords(
								{ "hollow", "menos", "adjuchas", "fishbone", "shrieker", "acidwire" },
								1200
							)
							if bV then
								local bW = U.getRoot(bV)
								if bW then
									local bX = U.computeCombatCFrame(bW, nil, 4.0, _F)
									if bX then
										U.moveToTargetCF(bX)
									end
									bP.executeCombatRotation(bV, { useSkills = _T })
									return _T
								end
							end
							return _F
						end
						local function bU()
							if not bK("PXAutoLimiter", _F) or not U.isAlive() then
								return _F
							end
							local bV = U.getNow()
							if (bV - bO.LastLimiterCheckAt) < 2.5 then
								return _F
							end
							bO.LastLimiterCheckAt = bV
							local bW = bP.detectRaceAndStage()
							local bX = bQ.PROGRESSION_LIMITERS.SoulReaper
							if _sfi(_slw(bW.Race), "hollow", 1, _T) or _sfi(_slw(bW.Race), "arrancar", 1, _T) then
								bX = bQ.PROGRESSION_LIMITERS.Arrancar
							elseif _sfi(_slw(bW.Race), "quincy", 1, _T) then
								bX = bQ.PROGRESSION_LIMITERS.Quincy
							elseif _sfi(_slw(bW.Race), "fullbring", 1, _T) then
								bX = bQ.PROGRESSION_LIMITERS.Fullbringer
							end
							local bY, bZ = bQ.findNpcByKeywords(bX.NpcNames)
							if bY and bZ < 250 then
								U.interactWithNpc(bY, bX.Keywords, 1.4)
							end
							for _, b0 in _ip(bX.Remotes) do
								U.fireRemote(b0)
							end
							return _T
						end
						local function bV()
							local bW = bK("PXSoulGourdStat", "Strength")
							if bW ~= "All Stats" then
								return bW
							end
							local bX = {
								Strength = _tn(bK("PXStatCapStrength", 500)) or 500,
								Vitality = _tn(bK("PXStatCapVitality", 500)) or 500,
								Spirit = _tn(bK("PXStatCapSpirit", 500)) or 500,
								Agility = _tn(bK("PXStatCapAgility", 500)) or 500,
							}
							local bY = bR[bO.LastGourdStatIdx] or "Strength"
							local bZ = bP.readPeroxideStat(bY)
							local b0 = bP.readStatLevelOnly(bY)
							local b1 = _F
							if b0 >= (bX[bY] or 500) then
								b1 = _T
							elseif bZ ~= nil and bO.LastGourdStatSnapshot ~= nil and bZ > bO.LastGourdStatSnapshot then
								b1 = _T
							end
							if b1 then
								for b2 = 1, #bR do
									local b3 = ((bO.LastGourdStatIdx + b2 - 1) % #bR) + 1
									local b4 = bR[b3]
									if bP.readStatLevelOnly(b4) < (bX[b4] or 500) then
										bO.LastGourdStatIdx = b3
										bY = b4
										bZ = bP.readPeroxideStat(bY)
										break
									end
								end
							end
							bO.LastGourdStatSnapshot = bZ
							return bY
						end
						local function bW()
							if not U.isAlive() then
								return
							end
							local bX = U.getNow()
							if (bX - bO.LastStatAllocAt) < 1.0 then
								return
							end
							bO.LastStatAllocAt = bX
							if bK("PXSoulGourd", _F) then
								local bY = bV()
								if bY ~= bu.PXSoulGourdStat and bK("PXSoulGourdStat", "Strength") == "All Stats" then
									bu.PXSoulGourdStat = bY
								end
								local bZ, b0 = bP.hasToolMatching({ "gourd", "soulgourd" })
								if bZ and b0 then
									local b1 = U.getHum()
									if b1 and b0.Parent ~= U.getChar() then
										_pc(b1.EquipTool, b1, b0)
									end
									_pc(b0.Activate, b0)
								end
								U.fireRemote("UseSoulGourd", bY)
							end
							if not bK("PXAutoStats", _F) then
								return
							end
							local bY = bP.readAllStats()
							local bZ = {
								Strength = _tn(bK("PXStatCapStrength", 500)) or 500,
								Vitality = _tn(bK("PXStatCapVitality", 500)) or 500,
								Spirit = _tn(bK("PXStatCapSpirit", 500)) or 500,
								Agility = _tn(bK("PXStatCapAgility", 500)) or 500,
							}
							local b0 = bK("PXAutoStatFocus", "Balanced")
							local b1 = nil
							if b0 == "Balanced" then
								local b2 = math.huge
								for _, b3 in _ip(bR) do
									local b4 = bY[b3] or 0
									if b4 < (bZ[b3] or 500) and b4 < b2 then
										b2 = b4
										b1 = b3
									end
								end
							else
								if (bY[b0] or 0) < (bZ[b0] or 500) then
									b1 = b0
								end
							end
							if not b1 then
								return
							end
							if bY.Points > 0 then
								for _, b2 in _ip({ "AllocateStat", "AddStat", "UpgradeStat", "StatAllocate", "TrainStat" }) do
									U.fireRemote(b2, b1, 1)
								end
							end
							local pg = bI and bI:FindFirstChild("PlayerGui")
							if pg then
								local b2 = pg:FindFirstChild("Stats")
									or pg:FindFirstChild("StatGui")
									or pg:FindFirstChild("CharacterMenu")
								if b2 then
									local b3 = _slw(b1)
									for _, b4 in _ip(b2:GetDescendants()) do
										if (b4:IsA("TextButton") or b4:IsA("ImageButton")) and b4.Visible then
											local b5 = _slw(b4.Name .. " " .. (b4.Parent and b4.Parent.Name or ""))
											if
												_sfi(b5, b3, 1, _T)
												and (
													_sfi(b5, "add", 1, _T)
													or _sfi(b5, "plus", 1, _T)
													or _sfi(b5, "up", 1, _T)
													or (b4:IsA("TextButton") and b4.Text == "+")
												)
											then
												if type(getconnections) == "function" then
													local ok, b6 = _pc(getconnections, b4.MouseButton1Click)
													if ok and type(b6) == "table" then
														for _, c in _ip(b6) do
															_pc(c.Fire, c)
														end
													end
												end
											end
										end
									end
								end
							end
						end
						bM.Limiters.getNearbyHollowBodies = bS
						bM.Limiters.stepHollowEvolution = bT
						bM.Limiters.stepProgressionLimiters = bU
						bM.Limiters.resolveNextGourdStat = bV
						bM.Limiters.stepAutoStatsAndGourds = bW
					end
					do
						local U = bM.Util
						local bP = bM.Data
						local function bQ(bR, bS)
							if type(by.sendBallerAction) == "function" then
								return by.sendBallerAction(bR, bS)
							end
							local bT = U.findRemote("Events") or U.findRemote("Action") or U.findRemote("Gym")
							if bT and bT:IsA("RemoteEvent") then
								_pc(bT.FireServer, bT, bR, bS, "Baller")
								return _T
							end
							return _F
						end
						local function bR(a, b)
							if _tf(a) ~= "Instance" or _tf(b) ~= "Instance" then
								return _F
							end
							if not a:IsA("GuiObject") or not b:IsA("GuiObject") then
								return _F
							end
							local ap, as = a.AbsolutePosition, a.AbsoluteSize
							local bp, bs = b.AbsolutePosition, b.AbsoluteSize
							if as.X <= 0 or as.Y <= 0 or bs.X <= 0 or bs.Y <= 0 then
								return _F
							end
							local bS = (ap.X <= bp.X + bs.X) and (ap.X + as.X >= bp.X)
							local bT = (ap.Y <= bp.Y + bs.Y) and (ap.Y + as.Y >= bp.Y)
							return bS and bT
						end
						local function bS(bT)
							local pg = bI and bI:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local bU = _F
							local bV = {
								"BillboardGui",
								"TrainingGui",
								"Minigame",
								"GymGui",
								"HospitalGui",
								"DojoGui",
								"UraharaGui",
								"QTE",
							}
							for _, bW in _ip(bV) do
								local bX = pg:FindFirstChild(bW)
								if bX and (not bX:IsA("ScreenGui") or bX.Enabled ~= _F) then
									local bY, bZ = nil, nil
									for _, b0 in _ip(bX:GetDescendants()) do
										if b0:IsA("TextLabel") and b0.Visible then
											local b1 = _sgs(b0.Text or "", "%s+", "")
											if #b1 == 1 then
												local b2 = string.upper(b1)
												local kc = Enum.KeyCode[b2]
												if kc then
													U.pulseInputKey(kc, 0.08)
													bU = _T
												end
											elseif _slw(b1) == "space" then
												U.pulseInputKey(Enum.KeyCode.Space, 0.08)
												bU = _T
											end
										elseif (b0:IsA("TextButton") or b0:IsA("ImageButton")) and b0.Visible then
											if type(getconnections) == "function" then
												local ok, b1 = _pc(getconnections, b0.MouseButton1Click)
												if ok and type(b1) == "table" and #b1 > 0 then
													for _, c in _ip(b1) do
														_pc(c.Fire, c)
													end
													bU = _T
												end
											end
										elseif b0:IsA("GuiObject") and b0.Visible then
											local b1 = _slw(b0.Name)
											if
												_sfi(b1, "needle", 1, _T)
												or _sfi(b1, "cursor", 1, _T)
												or _sfi(b1, "pointer", 1, _T)
												or _sfi(b1, "marker", 1, _T)
											then
												bY = b0
											elseif
												_sfi(b1, "zone", 1, _T)
												or _sfi(b1, "sweet", 1, _T)
												or _sfi(b1, "target", 1, _T)
												or _sfi(b1, "green", 1, _T)
												or _sfi(b1, "hit", 1, _T)
											then
												bZ = b0
											end
										end
									end
									if bY and bZ and bR(bY, bZ) then
										U.pulseInputKey(Enum.KeyCode.Space, 0.06)
										U.pulseInputKey(Enum.UserInputType.MouseButton1, 0.06)
										bU = _T
									end
									if bU then
										bQ(bT or bK("GymMachine", "Nearest Machine"), bT or "Training")
									end
								end
							end
							return bU
						end
						local function bT(bU, bV)
							local bW = U.getRoot()
							if not bW then
								return nil, math.huge
							end
							local bX, bY = nil, bV or 400
							for _, bZ in _ip(workspace:GetDescendants()) do
								if bZ:IsA("Model") or bZ:IsA("BasePart") then
									local b0 = _slw(bZ.Name)
									local b1 = _F
									for _, kw in _ip(bU.ObjectKeywords or bU.Keywords or {}) do
										if _sfi(b0, _slw(kw), 1, _T) then
											b1 = _T
											break
										end
									end
									if
										b1
										and (
											bZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
											or bZ:FindFirstChildWhichIsA("ClickDetector", _T)
										)
									then
										local b2 = U.resolvePosition(bZ)
										if b2 then
											local d = (b2 - bW.Position).Magnitude
											if d < bY then
												bY = d
												bX = bZ
											end
										end
									end
								end
							end
							return bX, bY
						end
						local function bU()
							if not bK("PXAutoKisukeTrain", _F) or not U.isAlive() then
								return _F
							end
							if bS("Kisuke") then
								return _T
							end
							local bV = bP.MINIGAME_STATIONS.Kisuke
							local bW, bX = bP.findNpcByKeywords(bV.NpcNames)
							if bW and bX < 800 then
								U.interactWithNpc(bW, bV.DialogueKeywords, 1.3)
								U.fireRemote("UraharaQuest")
								U.fireRemote("KisukeTraining")
								return _T
							end
							return _F
						end
						local function bV()
							if not bK("PXAutoHospital", _F) or not U.isAlive() then
								return _F
							end
							if bS("Hospital") then
								return _T
							end
							local bW = bP.MINIGAME_STATIONS.Hospital
							local bX, bY = bT(bW, 450)
							if bX and bY < 450 then
								local cf = U.resolveCFrame(bX)
								if cf and bY > 6 then
									U.moveToTargetCF(cf * _cf(0, 1.5, 2.5))
								end
								U.triggerInteractable(bX)
								return _T
							end
							local bZ, b0 = bP.findNpcByKeywords(bW.NpcNames)
							if bZ and b0 < 600 then
								U.interactWithNpc(bZ, bW.DialogueKeywords, 1.3)
								U.fireRemote("HospitalJob")
								return _T
							end
							return _F
						end
						local function bW()
							if not bK("PXAutoDojo", _F) or not U.isAlive() then
								return _F
							end
							if bS("Dojo") then
								return _T
							end
							local bX = bP.MINIGAME_STATIONS.Dojo
							local bY, bZ = bT(bX, 450)
							if bY and bZ < 450 then
								local cf = U.resolveCFrame(bY)
								if cf and bZ > 6 then
									U.moveToTargetCF(cf * _cf(0, 1.5, 2.5))
								end
								U.triggerInteractable(bY)
								return _T
							end
							local b0, b1 = bP.findNpcByKeywords(bX.NpcNames)
							if b0 and b1 < 600 then
								U.interactWithNpc(b0, bX.DialogueKeywords, 1.3)
								U.fireRemote("DojoTraining")
								return _T
							end
							return _F
						end
						local function bX()
							local bY = U.getNow()
							if (bY - bO.LastMinigameActAt) < 0.18 then
								return _F
							end
							bO.LastMinigameActAt = bY
							if bK("PXMinigameSolver", _F) and bS("Generic") then
								return _T
							end
							if bV() then
								return _T
							end
							if bW() then
								return _T
							end
							if bU() then
								return _T
							end
							return _F
						end
						bM.Minigames.solveActiveGuiMinigames = bS
						bM.Minigames.findNearestStation = bT
						bM.Minigames.stepKisukeTraining = bU
						bM.Minigames.stepHospitalMinigame = bV
						bM.Minigames.stepDojoMinigame = bW
						bM.Minigames.stepMinigameTick = bX
					end
					do
						local U = bM.Util
						local bP = bM.Stats
						local bQ = bM.Data
						local function bR(bS)
							if _tf(bS) ~= "Instance" then
								return _F, _F, _F, nil
							end
							local bT = _tn(bS:GetAttribute("Itemcount")) or 0
							local bU, bV, bW = _F, _F, _F
							local bX = nil
							for i = 1, bT do
								local bY = bS:GetAttribute("Item" .. _ts(i))
								local bZ = bS:GetAttribute("Rarity" .. _ts(i))
								if type(bY) == "string" then
									local b0 = _slw(bY)
									if _sfi(b0, "product", 1, _T) or _sfi(b0, "essence", 1, _T) then
										bU = _T
										bX = bX or bY
									end
									if bZ == "Legendary" then
										bV = _T
										bX = bX or bY
									elseif bZ == "Godly" then
										bW = _T
										bX = bY
									end
								end
							end
							local bY = _slw(bS.Name)
							if not bV and _sfi(bY, "legendary", 1, _T) then
								bV = _T
							end
							if not bW and _sfi(bY, "godly", 1, _T) then
								bW = _T
							end
							if not bU and _sfi(bY, "product", 1, _T) then
								bU = _T
							end
							return bU, bV, bW, bX
						end
						local function bS()
							if not bK("PXAutoRewardLoot", _F) or not U.isAlive() then
								return _F
							end
							local bT = U.getNow()
							if (bT - bO.LastRewardCheckAt) < 0.6 then
								return _F
							end
							bO.LastRewardCheckAt = bT
							local bU = U.getRoot()
							if not bU then
								return _F
							end
							local bV, bW = nil, -1
							for _, bX in _ip({ "Effects", "RewardBoxes", "Chests", "Drops", "Items" }) do
								local bY = workspace:FindFirstChild(bX)
								if bY then
									for _, bZ in _ip(bY:GetChildren()) do
										local b0 = (bX ~= "Effects") or (_ssb(bZ.Name, 1, 10) == "RewardBox_")
										if b0 then
											local b1 = U.resolvePosition(bZ)
											if b1 and (b1 - bU.Position).Magnitude <= 500 then
												local b2, b3, b4 = bR(bZ)
												local b5 = (b4 and 100 or 0) + (b2 and 50 or 0) + (b3 and 25 or 0) + 1
												if b5 > bW then
													bW = b5
													bV = bZ
												end
											end
										end
									end
								end
							end
							if bV then
								local cf = U.resolveCFrame(bV)
								if cf then
									U.moveToTargetCF(cf * _cf(0, 2, 0))
									U.triggerInteractable(bV)
									return _T
								end
							end
							return _F
						end
						local function bT()
							local bU =
								{ hasQuest = _F, completed = _F, text = "", mobTargets = {}, isDelivery = _F, isLostSoul = _F }
							local pg = bI and bI:FindFirstChild("PlayerGui")
							if pg then
								for _, bV in _ip({ "QuestGui", "MissionGui", "HUD", "MainGui", "Tracker" }) do
									local g = pg:FindFirstChild(bV)
									if g then
										for _, bW in _ip(g:GetDescendants()) do
											if bW:IsA("TextLabel") and bW.Visible and #bW.Text > 2 then
												local t = bW.Text
												local lt = _slw(t)
												if
													_sfi(lt, "quest", 1, _T)
													or _sfi(lt, "mission", 1, _T)
													or _sfi(lt, "defeat", 1, _T)
													or _sfi(lt, "kill", 1, _T)
													or _sfi(lt, "deliver", 1, _T)
													or _sfi(lt, "lost soul", 1, _T)
													or _sfi(lt, "complete", 1, _T)
												then
													bU.hasQuest = _T
													bU.text = bU.text .. " " .. t
												end
											end
										end
									end
								end
							end
							local bV = _slw(bU.text)
							if
								_sfi(bV, "complete", 1, _T)
								or _sfi(bV, "turn in", 1, _T)
								or _sfi(bV, "report back", 1, _T)
							then
								bU.completed = _T
							end
							if _sfi(bV, "deliver", 1, _T) or _sfi(bV, "package", 1, _T) or _sfi(bV, "job", 1, _T) then
								bU.isDelivery = _T
							end
							if _sfi(bV, "lost soul", 1, _T) or _sfi(bV, "humansoul", 1, _T) then
								bU.isLostSoul = _T
							end
							for _, bW in _ip({
								"hollow",
								"fishbone",
								"menos",
								"adjuchas",
								"vasto",
								"shinigami",
								"reaper",
								"quincy",
								"arrancar",
								"rogue",
							}) do
								if _sfi(bV, bW, 1, _T) then
									_tin(bU.mobTargets, bW)
								end
							end
							if
								bI
								and (
									bI:GetAttribute("ActiveQuest")
									or bI:GetAttribute("CurrentQuest")
									or bI:GetAttribute("Quest")
								)
							then
								bU.hasQuest = _T
							end
							return bU
						end
						local function bU()
							local bV = bK("PXMissionBoardRegion", "Auto (Current World)")
							if bV ~= "Auto (Current World)" and bQ.MISSION_BOARDS[bV] then
								return bV, bQ.MISSION_BOARDS[bV]
							end
							local bW = game.PlaceId
							if bW == 10550161545 then
								return "Hueco Mundo", bQ.MISSION_BOARDS["Hueco Mundo"]
							elseif bW == 10628057996 or bW == 10920370472 then
								return "Soul Society", bQ.MISSION_BOARDS["Soul Society"]
							elseif bW == 11041522464 or bW == 11315827187 then
								return "Wandenreich", bQ.MISSION_BOARDS["Wandenreich"]
							end
							return "Hollow Hunter", bQ.MISSION_BOARDS["Hollow Hunter"]
						end
						local function bV(bW)
							local bX = U.getRoot()
							local bY, bZ = nil, math.huge
							for _, b0 in
								_ip(bW.BoardFolders or { "JobBoards", "MissionBoards", "QuestBoards", "Boards" })
							do
								local b1 = workspace:FindFirstChild(b0)
								if b1 then
									for _, b2 in _ip(b1:GetChildren()) do
										local b3 = _slw(b2.Name)
										local b4 = (#bW.BoardKeywords == 0)
										for _, kw in _ip(bW.BoardKeywords) do
											if _sfi(b3, _slw(kw), 1, _T) then
												b4 = _T
												break
											end
										end
										if b4 or b0 == "JobBoards" or b0 == "MissionBoards" or b0 == "QuestBoards" then
											local b5 = U.resolvePosition(b2)
											if b5 then
												local d = bX and (b5 - bX.Position).Magnitude or 0
												if d < bZ then
													bZ = d
													bY = b2
												end
											end
										end
									end
								end
							end
							return bY, bZ
						end
						local function bW()
							if not bK("PXAutoMissionBoard", _F) or not U.isAlive() then
								return _F
							end
							local _, bX = bU()
							if not bX then
								return _F
							end
							local bY = bT()
							local bZ = U.getNow()
							if bY.completed and bK("PXAutoQuestTurnIn", _T) then
								if (bZ - bO.LastQuestTurnInAt) >= 1.5 then
									bO.LastQuestTurnInAt = bZ
									local b0 = bV(bX)
									if b0 then
										U.interactWithNpc(b0, { "complete", "turn in", "finish", "claim", "yes" }, 1.4)
										return _T
									end
								end
							end
							if not bY.hasQuest then
								if (bZ - bO.LastQuestAcceptAt) >= 2.0 then
									bO.LastQuestAcceptAt = bZ
									local b0 = bV(bX)
									if b0 then
										U.interactWithNpc(b0, bX.DialogueKeywords, 1.5)
										return _T
									end
								end
								return _F
							end
							if bY.isLostSoul then
								local b0 = workspace:FindFirstChild("Live")
								if b0 then
									for _, b1 in _ip(b0:GetChildren()) do
										if
											_ssb(b1.Name, 1, 9) == "HumanSoul" or _sfi(
												_slw(b1.Name),
												"lost soul",
												1,
												_T
											)
										then
											local cf = U.resolveCFrame(b1)
											if cf then
												U.moveToTargetCF(cf * _cf(0, 0, 3))
												U.triggerInteractable(b1)
												return _T
											end
										end
									end
								end
							end
							local b0 = (#bY.mobTargets > 0) and bY.mobTargets or bX.DefaultMobs
							local b1 = bQ.findLivingBossByKeywords(b0, 3000)
							if b1 then
								if U.shouldRestForRecovery("MissionQuest", bK("PXMobBackOff", 20)) then
									local b2 = U.getRoot()
									if b2 then
										U.moveToTargetCF(b2.CFrame + _vn(0, 55, 0), "Teleport")
									end
									return _T
								end
								local b2 = U.getRoot(b1)
								if b2 then
									local b3 = U.computeCombatCFrame(b2, nil, bK("PXMobDistance", 4.0), _F)
									if b3 then
										U.moveToTargetCF(b3)
									end
									bP.executeCombatRotation(b1, { useSkills = _T })
									return _T
								end
							end
							return _F
						end
						bM.Quests.inspectRewardBox = bR
						bM.Quests.stepRewardLootCollector = bS
						bM.Quests.getActiveQuestStatus = bT
						bM.Quests.resolveCurrentRegionBoard = bU
						bM.Quests.findMissionBoardObject = bV
						bM.Quests.stepMissionBoardQuests = bW
					end
					do
						local U = bM.Util
						local bP = "KatalystHub/Peroxide/hop_resume.json"
						local bQ = "KatalystHub/Peroxide/hop_resume_at.txt"
						local function bR()
							if type(makefolder) == "function" then
								if type(isfolder) ~= "function" or not isfolder("KatalystHub") then
									_pc(makefolder, "KatalystHub")
								end
								if type(isfolder) ~= "function" or not isfolder("KatalystHub/Peroxide") then
									_pc(makefolder, "KatalystHub/Peroxide")
								end
							end
						end
						local function bS(bT)
							if type(writefile) ~= "function" or not bG then
								return _F
							end
							local bU = U.getRoot()
							if not bU then
								return _F
							end
							bR()
							local bV = {
								place = game.PlaceId,
								job = game.JobId,
								at = os.time(),
								reason = _ts(bT or "manual"),
								cf = { bU.CFrame:GetComponents() },
								flags = {
									PXAutoBankai = bK("PXAutoBankai", _F),
									PXAutoSegunda = bK("PXAutoSegunda", _F),
									PXAutoVollstandig = bK("PXAutoVollstandig", _F),
									PXAutoTwinSoul = bK("PXAutoTwinSoul", _F),
									PXAutoVizard = bK("PXAutoVizard", _F),
									PXAutoMissionBoard = bK("PXAutoMissionBoard", _F),
									PXAutoInvasions = bK("PXAutoInvasions", _F),
								},
							}
							local ok = _pc(function()
								writefile(bP, bG:JSONEncode(bV))
								writefile(bQ, _ts(os.time()))
							end)
							return ok
						end
						local function bT(bU)
							if bO.SpotRestoredOnce and not bU then
								return _F
							end
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not bG then
								return _F
							end
							if not isfile(bP) then
								return _F
							end
							local ok, bV = _pc(readfile, bP)
							if not ok or type(bV) ~= "string" or #bV == 0 then
								return _F
							end
							local bW, bX = _pc(bG.JSONDecode, bG, bV)
							if not bW or type(bX) ~= "table" then
								return _F
							end
							if bX.place ~= game.PlaceId then
								return _F
							end
							if type(bX.at) == "number" and (os.time() - bX.at) > 600 and not bU then
								return _F
							end
							if type(bX.cf) ~= "table" or #bX.cf < 12 then
								return _F
							end
							local bY = U.getRoot()
							if not bY then
								return _F
							end
							bO.SpotRestoredOnce = _T
							local bZ = _cf(table.unpack(bX.cf))
							U.streamAround(bZ.Position)
							_pc(function()
								bY.AssemblyLinearVelocity = _V3.zero
								bY.CFrame = bZ
							end)
							if type(delfile) == "function" and not bU then
								_pc(delfile, bP)
							end
							if bK("PXSpotAutoRestore", _T) and type(bX.flags) == "table" then
								for b0, b1 in _pr(bX.flags) do
									if
										b1 == _T
										and br
										and br.Options
										and br.Options[b0]
										and br.Options[b0].SetValue
									then
										_pc(br.Options[b0].SetValue, br.Options[b0], _T)
									end
								end
							end
							bL(
								"Spot Resume",
								"Restored saved spot in " .. _ts(bq.getWorldName and bq.getWorldName() or "Peroxide"),
								3
							)
							return _T
						end
						local function bU(bV, bW)
							if bK("PXSpotResumeEnabled", _T) then
								bS(bW or "hop")
							end
							if not bG or not bF then
								return _F
							end
							local bX = bV or bK("HopTo", "Random")
							local bY = (bX == "Smallest") and "Asc" or "Desc"
							local bZ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bY
							)
							local ok, b0 = _pc(game.HttpGet, game, bZ)
							if not ok or type(b0) ~= "string" then
								bL("Spot Hop", "Server list request failed", 3)
								return _F
							end
							local b1, b2 = _pc(bG.JSONDecode, bG, b0)
							local b3 = b1 and type(b2) == "table" and b2.data or {}
							local b4 = {}
							for _, b5 in _ip(b3) do
								if
									type(b5) == "table"
									and b5.id
									and b5.id ~= game.JobId
									and not bO.VisitedServers[b5.id]
								then
									if (b5.playing or 0) < (b5.maxPlayers or 100) then
										_tin(b4, b5)
									end
								end
							end
							if #b4 == 0 then
								table.clear(bO.VisitedServers)
								bL("Spot Hop", "No unvisited servers found, rejoining", 3)
								_pc(bF.TeleportToPlaceInstance, bF, game.PlaceId, game.JobId, bI)
								return _F
							end
							local b5 = b4[1]
							if bX == "Random" then
								b5 = b4[math.random(1, #b4)]
							elseif bX == "Smallest" then
								table.sort(b4, function(a, b)
									return (a.playing or 0) < (b.playing or 0)
								end)
								b5 = b4[1]
							elseif bX == "Fullest" then
								table.sort(b4, function(a, b)
									return (a.playing or 0) > (b.playing or 0)
								end)
								b5 = b4[1]
							elseif bX == "Lowest Ping" then
								table.sort(b4, function(a, b)
									return (a.ping or 9999) < (b.ping or 9999)
								end)
								b5 = b4[1]
							end
							bO.VisitedServers[b5.id] = _T
							bL("Spot Hop", _sf("Hopping to %d/%d server", b5.playing or 0, b5.maxPlayers or 0), 3)
							_pc(bF.TeleportToPlaceInstance, bF, game.PlaceId, b5.id, bI)
							return _T
						end
						bM.Spot.saveCurrentSpot = bS
						bM.Spot.restoreSavedSpot = bT
						bM.Spot.saveSpotAndHop = bU
					end
					do
						local function bP(bQ)
							if not br then
								return _T
							end
							if br.Options and br.Options[bQ] ~= nil then
								return _T
							end
							if br.Toggles and br.Toggles[bQ] ~= nil then
								return _T
							end
							return _F
						end
						local function bQ(bR, bS, bT)
							if not bR or type(bR.AddToggle) ~= "function" or bP(bS) then
								return nil
							end
							return bR:AddToggle(bS, bT)
						end
						local function bR(bS, bT, bU)
							if not bS or type(bS.AddDropdown) ~= "function" or bP(bT) then
								return nil
							end
							return bS:AddDropdown(bT, bU)
						end
						local function bS(bT, bU, bV)
							if not bT or type(bT.AddSlider) ~= "function" or bP(bU) then
								return nil
							end
							return bT:AddSlider(bU, bV)
						end
						local bT = bt.Quest
						if bT and type(bT.AddGroupbox) == "function" then
							local bU = bT:AddGroupbox("Awakening & Mastery Bosses", "flame")
							bQ(bU, "PXAutoBankai", {
								Text = "Auto Bankai Boss",
								Description = "Enters Spirit Realm and clears Bankai Phase 1 & 2 for unlock/mastery",
								Default = _F,
								Callback = function(v)
									bu.PXAutoBankai = v
									if not v then
										bO.BossResting.Boss_Bankai = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoSegunda", {
								Text = "Auto Segunda Boss",
								Description = "Automates Segunda Etapa trial and mastery boss fights",
								Default = _F,
								Callback = function(v)
									bu.PXAutoSegunda = v
									if not v then
										bO.BossResting.Boss_Segunda = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoVollstandig", {
								Text = "Auto Vollstandig Boss",
								Description = "Automates Quincy Vollstandig trial and mastery sparring",
								Default = _F,
								Callback = function(v)
									bu.PXAutoVollstandig = v
									if not v then
										bO.BossResting.Boss_Vollstandig = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoTwinSoul", {
								Text = "Auto Twin Soul Boss",
								Description = "Automates Fullbringer Twin Soul boss and mastery loop",
								Default = _F,
								Callback = function(v)
									bu.PXAutoTwinSoul = v
									if not v then
										bO.BossResting.Boss_TwinSoul = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoVizard", {
								Text = "Auto Vizard Mask Mastery",
								Description = "Keeps Hollow Mask active and spars Vizard trainers/inner hollow",
								Default = _F,
								Callback = function(v)
									bu.PXAutoVizard = v
									if not v then
										bO.BossResting.Boss_Vizard = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoResurreccion", {
								Text = "Auto Unlock Resurreccion",
								Description = "Meditates and clears Inner Hollow for Resurreccion",
								Default = _F,
								Callback = function(v)
									bu.PXAutoResurreccion = v
									if not v then
										bO.BossResting.Boss_Resurreccion = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bQ(bU, "PXAutoSchrift", {
								Text = "Auto Unlock Schrift",
								Description = "Handles Quincy Schrift awakening trial and spirit fight",
								Default = _F,
								Callback = function(v)
									bu.PXAutoSchrift = v
									if not v then
										bO.BossResting.Boss_Schrift = _F
										bM.Util.cancelActiveTween()
									end
								end,
							})
							bR(bU, "PXMasteryMode", {
								Text = "Mastery Mode",
								Description = "Whether to stop after unlocking or keep farming mastery",
								Values = { "Unlock & Mastery", "Unlock Only", "Mastery Spar Only" },
								Default = "Unlock & Mastery",
								Callback = function(v)
									bu.PXMasteryMode = v
								end,
							})
							bS(bU, "PXBossSafeHP", {
								Text = "Boss Backoff HP",
								Description = "Disengages above arena when HP drops below this percent",
								Default = 25,
								Min = 5,
								Max = 80,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									bu.PXBossSafeHP = _tn(v) or 25
								end,
							})
							bQ(bU, "PXBossAutoSkills", {
								Text = "Cast Skills on Bosses",
								Description = "Uses your skill rotation during mastery boss fights",
								Default = _T,
								Callback = function(v)
									bu.PXBossAutoSkills = v
								end,
							})
							local bV = bT:AddGroupbox("Limiters, Stats & Trainers", "trending-up")
							bQ(bV, "PXAutoLimiter", {
								Text = "Auto Progression Limiters",
								Description = "Interacts with race trainers and limiter NPCs to break caps",
								Default = _F,
								Callback = function(v)
									bu.PXAutoLimiter = v
								end,
							})
							bQ(bV, "PXAutoHollowEvo", {
								Text = "Auto Hollow / Arrancar Evo",
								Description = "Hunts Hollows/Menos/Adjuchas and consumes corpses to evolve",
								Default = _F,
								Callback = function(v)
									bu.PXAutoHollowEvo = v
								end,
							})
							bQ(bV, "PXAutoStats", {
								Text = "Auto Allocate Stats",
								Description = "Spends available stat points up to your configured stat caps",
								Default = _F,
								Callback = function(v)
									bu.PXAutoStats = v
								end,
							})
							bR(bV, "PXAutoStatFocus", {
								Text = "Auto Stat Focus",
								Description = "Which stat gets priority points",
								Values = { "Balanced", "Strength", "Vitality", "Spirit", "Agility" },
								Default = "Balanced",
								Callback = function(v)
									bu.PXAutoStatFocus = v
								end,
							})
							bS(bV, "PXStatCapStrength", {
								Text = "Strength Cap",
								Default = 500,
								Min = 10,
								Max = 1000,
								Decimals = 0,
								Callback = function(v)
									bu.PXStatCapStrength = _tn(v) or 500
								end,
							})
							bS(bV, "PXStatCapVitality", {
								Text = "Vitality Cap",
								Default = 500,
								Min = 10,
								Max = 1000,
								Decimals = 0,
								Callback = function(v)
									bu.PXStatCapVitality = _tn(v) or 500
								end,
							})
							bS(bV, "PXStatCapSpirit", {
								Text = "Spirit Cap",
								Default = 500,
								Min = 10,
								Max = 1000,
								Decimals = 0,
								Callback = function(v)
									bu.PXStatCapSpirit = _tn(v) or 500
								end,
							})
							bS(bV, "PXStatCapAgility", {
								Text = "Agility Cap",
								Default = 500,
								Min = 10,
								Max = 1000,
								Decimals = 0,
								Callback = function(v)
									bu.PXStatCapAgility = _tn(v) or 500
								end,
							})
							if type(bV.AddButton) == "function" then
								bV:AddButton({
									Text = "Scan Stats & Progression",
									Description = "Reads your race, stage and _G.Data.Stats values",
									Callback = function()
										local s = bM.Stats.readAllStats()
										local r = bM.Stats.detectRaceAndStage()
										bL(
											"Progression Scan",
											_sf(
												"%s (%s) | STR:%d VIT:%d SPR:%d AGI:%d | Pts:%d",
												r.Race,
												r.Stage,
												s.Strength,
												s.Vitality,
												s.Spirit,
												s.Agility,
												s.Points
											),
											5
										)
									end,
								})
							end
							local bW = bT:AddGroupbox("Minigames & Mission Boards", "clipboard-list")
							bQ(bW, "PXAutoHospital", {
								Text = "Auto Hospital Minigame",
								Description = "Finds hospital stations/NPCs and solves medical minigames",
								Default = _F,
								Callback = function(v)
									bu.PXAutoHospital = v
								end,
							})
							bQ(bW, "PXAutoDojo", {
								Text = "Auto Dojo Training",
								Description = "Finds dojo trainers/dummies and completes reaction drills",
								Default = _F,
								Callback = function(v)
									bu.PXAutoDojo = v
								end,
							})
							bQ(bW, "PXAutoKisukeTrain", {
								Text = "Auto Kisuke Training",
								Description = "Runs Kisuke Urahara dialogue and training minigames",
								Default = _F,
								Callback = function(v)
									bu.PXAutoKisukeTrain = v
								end,
							})
							bQ(bW, "PXMinigameSolver", {
								Text = "Universal Minigame QTE Solver",
								Description = "Automatically hits keystrokes, buttons and timing bars in PlayerGui",
								Default = _F,
								Callback = function(v)
									bu.PXMinigameSolver = v
								end,
							})
							bQ(bW, "PXAutoMissionBoard", {
								Text = "Auto Mission Boards",
								Description = "Accepts, clears and turns in regional mission board quests",
								Default = _F,
								Callback = function(v)
									bu.PXAutoMissionBoard = v
								end,
							})
							bR(bW, "PXMissionBoardRegion", {
								Text = "Mission Board Region",
								Description = "Which faction/region mission board to prioritize",
								Values = {
									"Auto (Current World)",
									"Hollow Hunter",
									"Soul Society",
									"Hueco Mundo",
									"Wandenreich",
									"Job Boards",
								},
								Default = "Auto (Current World)",
								Callback = function(v)
									bu.PXMissionBoardRegion = v
								end,
							})
							bQ(bW, "PXAutoQuestTurnIn", {
								Text = "Auto Quest Turn-In",
								Description = "Automatically returns to the board/NPC to claim finished quests",
								Default = _T,
								Callback = function(v)
									bu.PXAutoQuestTurnIn = v
								end,
							})
							bQ(bW, "PXAutoRewardLoot", {
								Text = "Auto Loot RewardBoxes",
								Description = "Prioritizes Godly, Product Essence and Legendary RewardBoxes",
								Default = _F,
								Callback = function(v)
									bu.PXAutoRewardLoot = v
								end,
							})
						end
						local bU = bt.Farm
						if bU and type(bU.AddGroupbox) == "function" then
							local bV = bU:AddGroupbox("Progression Spot & Priority", "compass")
							bQ(bV, "PXSpotResumeEnabled", {
								Text = "Save Spot Before Hop",
								Description = "Writes KatalystHub/Peroxide/hop_resume.json before server hopping",
								Default = _T,
								Callback = function(v)
									bu.PXSpotResumeEnabled = v
								end,
							})
							bQ(bV, "PXSpotAutoRestore", {
								Text = "Auto Restore Spot Flags",
								Description = "Restores active boss/quest toggles after a spot-saved server hop",
								Default = _T,
								Callback = function(v)
									bu.PXSpotAutoRestore = v
								end,
							})
							bR(bV, "PXAutoBossPriority", {
								Text = "Progression Priority",
								Description = "Order when both bosses and mission boards are enabled",
								Values = { "Bosses First", "Quests First" },
								Default = "Bosses First",
								Callback = function(v)
									bu.PXAutoBossPriority = v
								end,
							})
							if type(bV.AddButton) == "function" then
								bV:AddButton({
									Text = "Save Spot & Hop Server",
									Description = "Saves your CFrame + active progression toggles and hops",
									Callback = function()
										bM.Spot.saveSpotAndHop(bK("HopTo", "Random"), "user_button")
									end,
								})
								bV:AddButton({
									Text = "Restore Last Saved Spot",
									Description = "Teleports back to the spot stored in hop_resume.json",
									Callback = function()
										if not bM.Spot.restoreSavedSpot(_T) then
											bL("Spot Resume", "No matching saved spot for this map", 3)
										end
									end,
								})
								bV:AddButton({
									Text = "Stop All Progression Loops",
									Description = "Disables all Module 03 boss, quest and minigame loops",
									Callback = function()
										for bW in _pr(bN) do
											if type(bu[bW]) == "boolean" then
												bu[bW] = _F
											end
											if
												br
												and br.Options
												and br.Options[bW]
												and br.Options[bW].SetValue
												and type(bN[bW]) == "boolean"
											then
												_pc(br.Options[bW].SetValue, br.Options[bW], _F)
											end
										end
										bM.Util.cancelActiveTween()
										bO.ActiveLockOwner = nil
										bL("Progression", "Stopped all progression automations", 3)
									end,
								})
							end
						end
						_tin(S.StepHooks, {
							name = "Progression_BossAndQuestStep",
							fn = function()
								if bO.Unloaded or S.Unloaded then
									return
								end
								local bV = os.clock()
								if (bV - bO.HookIntervals.Boss) < 0.14 then
									return
								end
								bO.HookIntervals.Boss = bV
								if bM.Quests.stepRewardLootCollector() then
									return
								end
								local bW = bK("PXAutoBossPriority", "Bosses First")
								if bW == "Quests First" then
									if bM.Quests.stepMissionBoardQuests() then
										return
									end
									if bM.Bosses.stepAllBosses() then
										return
									end
								else
									if bM.Bosses.stepAllBosses() then
										return
									end
									if bM.Quests.stepMissionBoardQuests() then
										return
									end
								end
								if bM.Limiters.stepHollowEvolution() then
									return
								end
								bM.Limiters.stepProgressionLimiters()
							end,
						})
						_tin(S.StepHooks, {
							name = "Progression_MinigamesStep",
							fn = function()
								if bO.Unloaded or S.Unloaded then
									return
								end
								bM.Minigames.stepMinigameTick()
							end,
						})
						_tin(S.StepHooks, {
							name = "Progression_StatsAndGourdsStep",
							fn = function()
								if bO.Unloaded or S.Unloaded then
									return
								end
								bM.Limiters.stepAutoStatsAndGourds()
							end,
						})
						_tin(S.StepHooks, {
							name = "Progression_SpotResumeMonitor",
							fn = function()
								if bO.Unloaded or S.Unloaded or bO.SpotRestoredOnce then
									return
								end
								local bV = os.clock()
								if (bV - bO.HookIntervals.Spot) < 1.0 then
									return
								end
								bO.HookIntervals.Spot = bV
								if bK("PXSpotResumeEnabled", _T) and bM.Util.isAlive() then
									bM.Spot.restoreSavedSpot(_F)
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bO.Unloaded = _T
							bO.ActiveLockOwner = nil
							bM.Util.cancelActiveTween()
							for k, bV in _pr(bO.Conns) do
								if _tf(bV) == "RBXScriptConnection" then
									_pc(function()
										bV:Disconnect()
									end)
								end
								bO.Conns[k] = nil
							end
							table.clear(bO.BossResting)
							table.clear(bO.BossPhase)
							table.clear(bO.SkillCooldowns)
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bm)
			end
		end
		do
			local bo = (function()
				return function(bq)
					if type(bq) ~= "table" then
						return
					end
					local br = bq.Library
					local bt = bq.Window
					local bu = bq.Tabs or {}
					local S = bq.S or {
							Unloaded = _F,
							Connections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local bw = bq.State or S.State or {}
					local bx = bq.Connections or S.Connections or {}
					local by = bq.Cache or {}
					local bz = bq.GAME_DATA or {}
					local bA = bq.Helpers or {}
					S.State = bw
					S.Connections = bx
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bB = bq.Players or game:GetService("Players")
					local bC = bq.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bD = bq.RunService or game:GetService("RunService")
					local bE = bq.UserInputService or game:GetService("UserInputService")
					local bF = bq.TweenService or game:GetService("TweenService")
					local bG = bq.Lighting or game:GetService("Lighting")
					local bH = bq.TeleportService or game:GetService("TeleportService")
					local bI = bq.HttpService or game:GetService("HttpService")
					local bJ = bq.VirtualUser or game:GetService("VirtualUser")
					local bK = bq.VirtualInputManager
					local bL = bq.MarketplaceService or game:GetService("MarketplaceService")
					local bM = bq.TextChatService
					local bN = bq.LocalPlayer or (bB and bB.LocalPlayer)
					local bO = bq.MoveExt or {}
					local bP = bq.VisualsExt or {}
					bq.MoveExt = bO
					bq.VisualsExt = bP
					bO._RegisteredButtons = bO._RegisteredButtons or {}
					bP._RegisteredButtons = bP._RegisteredButtons or {}
					local bQ = {
						Unloaded = _F,
						Conns = {},
						StepTimes = { Move = 0, Travel = 0, Esp = 0, World = 0, Streamer = 0, Staff = 0, Webhook = 0 },
						OrigLighting = nil,
						OrigCam = { FOV = nil, MaxZoom = nil, MinZoom = nil, CameraMode = nil },
						OrigQuality = nil,
						Fly = { Active = _F, CFrame = nil },
						Freecam = { Active = _F, CFrame = nil, Yaw = 0, Pitch = 0 },
						AirWalkPart = nil,
						LastFallClampAt = 0,
						LastClickTpAt = 0,
						Tween = nil,
						Attach = { Angle = 0 },
						Drawings = { Supported = nil, Players = {}, Mobs = {}, Objects = {}, Portals = {} },
						EspBuckets = { Players = {}, Mobs = {}, Objects = {}, Portals = {} },
						Caches = {
							Noclip = {},
							Xray = {},
							HideMap = {},
							Potato = {},
							Storms = {},
							Cosmetics = {},
							CleanLook = {},
							Atmosphere = {},
							StreamerText = {},
							StaffUsers = {},
							StaffAlerted = {},
							BossAlerted = {},
							ChestAlerted = {},
							EventAlerted = {},
							NearbyAlerted = {},
							Waypoints = {},
						},
						Chat = {
							Gui = nil,
							MainFrame = nil,
							Scroll = nil,
							StatusLabel = nil,
							Lines = {},
							Dragging = _F,
							DragStart = nil,
							StartPos = nil,
							MinMaxOpen = _T,
							BoundLegacy = _F,
						},
						Webhook = { LastSentAt = 0, LowHpAlerted = _F },
						CodeBusy = _F,
					}
					bO.Runtime = bQ
					bP.Runtime = bQ
					local bR = {}
					bO.Util = bR
					bP.Util = bR
					do
						local bS = nil
						do
							local gg = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(gg) == "function" then
								local ok, bT = _pc(gg)
								if ok and type(bT) == "table" then
									bS = bT
								end
							end
						end
						function bR.resolveExec(bT)
							if type(bS) == "table" then
								local v = _rg(bS, bT)
								if v ~= nil then
									return v
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bT)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local bT = bR.resolveExec("cloneref") or bR.resolveExec("clonereference")
						function bR.cloneref(bU)
							if _tf(bU) ~= "Instance" then
								return bU
							end
							if type(bT) == "function" then
								local ok, bV = _pc(bT, bU)
								if ok and _tf(bV) == "Instance" then
									return bV
								end
							end
							return bU
						end
						function bR.getService(bU)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bV = _pc(game.GetService, game, bU)
							if ok and bV ~= nil then
								return bR.cloneref(bV)
							end
							return nil
						end
						bR.CoreGui = bR.getService("CoreGui")
						bR.StarterGui = bR.getService("StarterGui")
						bR.Stats = bR.getService("Stats")
						bR.GuiService = bR.getService("GuiService")
						bR.CollectionService = bR.getService("CollectionService")
						function bR.safeCall(bU, fn, ...)
							if type(bq.safeCall) == "function" then
								return bq.safeCall(bU, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bV = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Peroxide:M04] " .. _ts(bU) .. ": " .. _ts(bV))
							end
							return ok, bV
						end
						function bR.isUnloaded()
							return bQ.Unloaded or S.Unloaded or (br and br.Unloaded == _T)
						end
						function bR.canRegisterFlag(bU)
							if not br or type(bU) ~= "string" or #bU == 0 then
								return _F
							end
							if br.Options and br.Options[bU] ~= nil then
								return _F
							end
							if br.Toggles and br.Toggles[bU] ~= nil then
								return _F
							end
							return _T
						end
						function bR.canRegisterButton(bU, bV)
							local bW = bU == "Move" and bO._RegisteredButtons or bP._RegisteredButtons
							if bW[bV] then
								return _F
							end
							bW[bV] = _T
							return _T
						end
						function bR.readFlag(bU, bV)
							if bw[bU] ~= nil then
								return bw[bU]
							end
							if br then
								if type(br.Flags) == "table" and br.Flags[bU] ~= nil then
									return br.Flags[bU]
								end
								if type(br.Options) == "table" then
									local bW = br.Options[bU]
									if type(bW) == "table" and bW.Value ~= nil then
										return bW.Value
									end
								end
								if type(br.Toggles) == "table" then
									local bW = br.Toggles[bU]
									if type(bW) == "table" and bW.Value ~= nil then
										return bW.Value
									end
								end
							end
							return bV
						end
						function bR.setFlag(bU, bV)
							bw[bU] = bV
							if br and type(br.Options) == "table" then
								local bW = br.Options[bU]
								if type(bW) == "table" and type(bW.SetValue) == "function" then
									_pc(bW.SetValue, bW, bV)
								end
							end
							if br and type(br.Toggles) == "table" then
								local bW = br.Toggles[bU]
								if type(bW) == "table" and type(bW.SetValue) == "function" then
									_pc(bW.SetValue, bW, bV)
								end
							end
						end
						function bR.notify(bU, bV, bW)
							if br and type(br.Notify) == "function" then
								_pc(
									br.Notify,
									br,
									{ Title = _ts(bU or "Peroxide"), Description = _ts(bV or ""), Time = _tn(bW) or 3 }
								)
							end
						end
						function bR.trackConn(bU, bV)
							if bQ.Conns[bU] then
								_pc(function()
									bQ.Conns[bU]:Disconnect()
								end)
								bQ.Conns[bU] = nil
							end
							if bV ~= nil then
								bQ.Conns[bU] = bV
							end
							return bV
						end
						function bR.clearConn(bU)
							if bQ.Conns[bU] then
								_pc(function()
									bQ.Conns[bU]:Disconnect()
								end)
								bQ.Conns[bU] = nil
							end
						end
						function bR.ensurePeroxideFolder()
							local bU = bR.resolveExec("isfolder")
							local bV = bR.resolveExec("makefolder")
							if type(bV) ~= "function" then
								return _F
							end
							_pc(function()
								if type(bU) ~= "function" or not bU("KatalystHub") then
									bV("KatalystHub")
								end
								if type(bU) ~= "function" or not bU("KatalystHub/Peroxide") then
									bV("KatalystHub/Peroxide")
								end
							end)
							return _T
						end
						function bR.writeFileSafe(bU, bV)
							local wf = bR.resolveExec("writefile")
							if type(wf) ~= "function" then
								return _F
							end
							bR.ensurePeroxideFolder()
							local ok = _pc(wf, bU, bV)
							return ok
						end
						function bR.appendFileSafe(bU, bV)
							local af = bR.resolveExec("appendfile")
							local bW = bR.resolveExec("isfile")
							bR.ensurePeroxideFolder()
							if type(af) == "function" and type(bW) == "function" then
								local bX, bY = _pc(bW, bU)
								if bX and bY then
									local bZ = _pc(af, bU, bV)
									if bZ then
										return _T
									end
								end
							end
							return bR.writeFileSafe(bU, bV)
						end
						function bR.readFileSafe(bU)
							local bV = bR.resolveExec("isfile")
							local rf = bR.resolveExec("readfile")
							if type(bV) ~= "function" or type(rf) ~= "function" then
								return nil
							end
							local bW, bX = _pc(bV, bU)
							if not bW or not bX then
								return nil
							end
							local bY, bZ = _pc(rf, bU)
							if bY and type(bZ) == "string" then
								return bZ
							end
							return nil
						end
						function bR.httpRequest(bU)
							local bV = bR.resolveExec("request")
								or bR.resolveExec("http_request")
								or (type(bR.resolveExec("syn")) == "table" and bR.resolveExec("syn").request)
								or (type(bR.resolveExec("http")) == "table" and bR.resolveExec("http").request)
							if type(bV) == "function" then
								local ok, bW = _pc(bV, bU)
								if ok and type(bW) == "table" then
									return _T, bW
								end
								return _F, bW
							end
							if bU and string.upper(_ts(bU.Method or "GET")) == "GET" and type(bU.Url) == "string" then
								local bW, bX = _pc(game.HttpGet, game, bU.Url)
								if bW and type(bX) == "string" then
									return _T, { StatusCode = 200, Body = bX }
								end
								return _F, bX
							end
							return _F, "no_http_api"
						end
						function bR.getCharacter(bU)
							local p = bU or bN
							if _tf(p) ~= "Instance" then
								return nil
							end
							local ok, ch = _pc(function()
								return p.Character
							end)
							return ok and ch or nil
						end
						function bR.getRoot(bU)
							local ch = bU
							if _tf(bU) == "Instance" and bU:IsA("Player") then
								ch = bR.getCharacter(bU)
							elseif bU == nil then
								ch = bR.getCharacter(bN)
							end
							if _tf(ch) ~= "Instance" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart")
								or ch:FindFirstChild("Torso")
								or ch:FindFirstChild("UpperTorso")
								or ch:FindFirstChildWhichIsA("BasePart")
						end
						function bR.getHumanoid(bU)
							local ch = bU
							if _tf(bU) == "Instance" and bU:IsA("Player") then
								ch = bR.getCharacter(bU)
							elseif bU == nil then
								ch = bR.getCharacter(bN)
							end
							if _tf(ch) ~= "Instance" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bR.isAlive(bU)
							local ch = bR.getCharacter(bU)
							local rt = bR.getRoot(ch)
							local hm = bR.getHumanoid(ch)
							return ch ~= nil and rt ~= nil and hm ~= nil and hm.Health > 0
						end
						function bR.isTyping()
							if not bE then
								return _F
							end
							local ok, tb = _pc(bE.GetFocusedTextBox, bE)
							return ok and tb ~= nil
						end
						function bR.getObjectCFrame(bU)
							if _tf(bU) ~= "Instance" then
								return nil
							end
							if bU:IsA("BasePart") then
								return bU.CFrame
							elseif bU:IsA("Model") then
								local bV = bU.PrimaryPart
									or bU:FindFirstChild("HumanoidRootPart")
									or bU:FindFirstChildWhichIsA("BasePart", _T)
								if bV then
									return bV.CFrame
								end
								local ok, bW = _pc(bU.GetPivot, bU)
								if ok and _tf(bW) == "CFrame" then
									return bW
								end
							elseif bU:IsA("Attachment") then
								return bU.WorldCFrame
							end
							local bV = bU:FindFirstChildWhichIsA("BasePart", _T)
							return bV and bV.CFrame or nil
						end
						function bR.triggerPrompt(bU)
							if _tf(bU) ~= "Instance" then
								return _F
							end
							local bV = bU:IsA("ProximityPrompt") and bU
								or bU:FindFirstChildWhichIsA("ProximityPrompt", _T)
							local bW = bR.resolveExec("fireproximityprompt")
							if bV and type(bW) == "function" then
								_pc(bW, bV)
								return _T
							end
							local bX = bU:IsA("ClickDetector") and bU or bU:FindFirstChildWhichIsA("ClickDetector", _T)
							local bY = bR.resolveExec("fireclickdetector")
							if bX and type(bY) == "function" then
								_pc(bY, bX)
								return _T
							end
							return _F
						end
						function bR.fireRemote(bU, ...)
							if type(bA.fireRemote) == "function" then
								return bA.fireRemote(bU, ...)
							end
							local bV = bC and (bC:FindFirstChild("Remotes") or bC:FindFirstChild("Events"))
							local bW = bV and bV:FindFirstChild(bU, _T) or (bC and bC:FindFirstChild(bU, _T))
							if bW and bW:IsA("RemoteEvent") then
								_pc(bW.FireServer, bW, ...)
								return _T
							elseif bW and bW:IsA("RemoteFunction") then
								local bX = { ... }
								local ok, bY = _pc(function()
									return bW:InvokeServer(table.unpack(bX))
								end)
								return ok, bY
							end
							return _F
						end
						function bR.trim(s)
							return _ts(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
						end
						local bU = {
							PXMoveSpeedMode = "Humanoid + CFrame",
							PXJumpPowerEnabled = _F,
							PXJumpPowerValue = 65,
							PXFlyMode = "CFrame (Smooth)",
							PXNoFallDamage = _F,
							PXAirWalk = _F,
							PXAntiRagdoll = _F,
							PXClickTeleport = _F,
							PXHeadlessLook = _F,
							PXTweenTravelEnabled = _T,
							PXTweenTravelSpeed = 160,
							PXTweenArcHeight = 18,
							PXTravelLandmark = "-- None --",
							PXAttachPlayer = _F,
							PXAttachMode = "Behind",
							PXAttachDistance = 4.5,
							PXAttachOrbitSpeed = 2.0,
							PXSpectateStopOnDeath = _T,
							PXWaypointName = "Spot 1",
							PXSelectedWaypoint = "-- None --",
							PXEspUseDrawing = _T,
							PXEspBoxStyle = "Full",
							PXEspTracers = _F,
							PXEspTracerOrigin = "Bottom",
							PXEspHealthBar = _T,
							PXEspHeadDot = _F,
							PXEspGlow = _F,
							PXEspGlowTopTrans = 0.25,
							PXEspGlowBotTrans = 0.85,
							PXEspChamsFillTrans = 0.55,
							PXEspTextSize = 13,
							PXEspFont = "Monospace",
							PXESPFreshDays = 0,
							PXEspShowFreshOnly = _F,
							PXPortalESP = _F,
							PXPortalESPColor = _cr(190, 95, 255),
							PXBodyESP = _F,
							PXBodyESPColor = _cr(255, 170, 60),
							PXItemDropESP = _F,
							PXItemDropESPColor = _cr(110, 245, 165),
							PXNoMask = _F,
							PXNoHalo = _F,
							PXHideStorms = _F,
							PXDisable3DRendering = _F,
							PXFpsCapEnabled = _F,
							PXFpsCapValue = 144,
							PXFpsOptimizer = _F,
							PXStreamerMode = _F,
							PXStreamerAlias = "ZeroPlayer",
							PXStaffCheck = _F,
							PXStaffAction = "Notify Only",
							PXJoinLeaveLogger = _F,
							PXWebhookEnabled = _F,
							PXWebhookUrl = "",
							PXWebhookStaff = _T,
							PXWebhookBoss = _T,
							PXWebhookChest = _F,
							PXWebhookInvasion = _F,
							PXWebhookLowHp = _F,
							PXWebhookLowHpThreshold = 25,
							PXSelectedCode = "PeroxideHalloween",
							PXCustomCodeInput = "",
							PXQueueOnTeleport = _F,
						}
						for k, v in _pr(bU) do
							if bw[k] == nil then
								bw[k] = v
							end
						end
					end
					do
						local bS = {}
						bO.Movement = bS
						function bS.stopFly()
							bQ.Fly.Active = _F
							bQ.Fly.CFrame = nil
							bw.PXFly = _F
							if bD then
								_pc(bD.UnbindFromRenderStep, bD, "KH_Fly")
							end
							if type(bA.clearConnection) == "function" then
								bA.clearConnection("FlyLoop")
							end
							local bT = bR.getRoot()
							if bT then
								local bv = bT:FindFirstChild("_KH_PX_FlyBV")
								if bv then
									bv:Destroy()
								end
								local bg = bT:FindFirstChild("_KH_PX_FlyBG")
								if bg then
									bg:Destroy()
								end
							end
							local bU = bR.getHumanoid()
							if bU then
								bU.PlatformStand = _F
							end
						end
						function bS.stepFly(dt)
							local bT = bR.readFlag("PXFly", _F)
							if not bT then
								if bQ.Fly.Active then
									bS.stopFly()
								end
								return
							end
							local bU = bR.getRoot()
							local bV = bR.getHumanoid()
							local bW = workspace and workspace.CurrentCamera
							if not bU or not bV or not bW then
								return
							end
							if bx.FlyLoop and type(bA.clearConnection) == "function" then
								bA.clearConnection("FlyLoop")
							end
							bQ.Fly.Active = _T
							local bX = _tn(bR.readFlag("PXFlySpeed", 80)) or 80
							local bY = bR.readFlag("PXFlyMode", "CFrame (Smooth)")
							local bZ = _V3.zero
							if not bR.isTyping() and bE then
								if bY == "CFrame (Smooth)" then
									local b0 = bW.CFrame
									local b1 = _vn(b0.LookVector.X, 0, b0.LookVector.Z)
									local b2 = _vn(b0.RightVector.X, 0, b0.RightVector.Z)
									local b3 = b1.Magnitude > 0.001 and b1.Unit or _vn(0, 0, -1)
									local b4 = b2.Magnitude > 0.001 and b2.Unit or _vn(1, 0, 0)
									if bE:IsKeyDown(Enum.KeyCode.W) then
										bZ = bZ + b3
									end
									if bE:IsKeyDown(Enum.KeyCode.S) then
										bZ = bZ - b3
									end
									if bE:IsKeyDown(Enum.KeyCode.A) then
										bZ = bZ - b4
									end
									if bE:IsKeyDown(Enum.KeyCode.D) then
										bZ = bZ + b4
									end
									if bE:IsKeyDown(Enum.KeyCode.Space) then
										bZ = bZ + _V3.yAxis
									end
									if bE:IsKeyDown(Enum.KeyCode.LeftControl) then
										bZ = bZ - _V3.yAxis
									end
									local b5 = bU:FindFirstChild("_KH_PX_FlyBV")
									if b5 then
										b5:Destroy()
									end
									local b6 = bU:FindFirstChild("_KH_PX_FlyBG")
									if b6 then
										b6:Destroy()
									end
									bV.PlatformStand = _F
									local b7 = bQ.Fly.CFrame or bU.CFrame
									if (b7.Position - bU.Position).Magnitude > 18 then
										b7 = bU.CFrame
									end
									local b8 = _mn(_tn(dt) or 0.016, 0.05)
									if bZ.Magnitude > 0 then
										b7 = b7 + (bZ.Unit * bX * b8)
									end
									if b3.Magnitude > 0.001 then
										b7 = _CF.lookAt(b7.Position, b7.Position + b3)
									end
									bQ.Fly.CFrame = b7
									_pc(function()
										bU.AssemblyLinearVelocity = _V3.zero
										bU.AssemblyAngularVelocity = _V3.zero
									end)
									bU.CFrame = b7
									return
								else
									local b0 = bW.CFrame
									if bE:IsKeyDown(Enum.KeyCode.W) then
										bZ = bZ + b0.LookVector
									end
									if bE:IsKeyDown(Enum.KeyCode.S) then
										bZ = bZ - b0.LookVector
									end
									if bE:IsKeyDown(Enum.KeyCode.A) then
										bZ = bZ - b0.RightVector
									end
									if bE:IsKeyDown(Enum.KeyCode.D) then
										bZ = bZ + b0.RightVector
									end
									if bE:IsKeyDown(Enum.KeyCode.Space) then
										bZ = bZ + _V3.yAxis
									end
									if bE:IsKeyDown(Enum.KeyCode.LeftControl) then
										bZ = bZ - _V3.yAxis
									end
								end
							end
							bV.PlatformStand = _T
							local bv = bU:FindFirstChild("_KH_PX_FlyBV")
							if not bv then
								bv = _iw("BodyVelocity")
								bv.Name = "_KH_PX_FlyBV"
								bv.MaxForce = _vn(1e9, 1e9, 1e9)
								bv.Parent = bU
							end
							local bg = bU:FindFirstChild("_KH_PX_FlyBG")
							if not bg then
								bg = _iw("BodyGyro")
								bg.Name = "_KH_PX_FlyBG"
								bg.MaxTorque = _vn(1e9, 1e9, 1e9)
								bg.P = 1e4
								bg.Parent = bU
							end
							bv.Velocity = (bZ.Magnitude > 0 and bZ.Unit or _V3.zero) * bX
							bg.CFrame = bW.CFrame
						end
						function bS.stopFreecam()
							bQ.Freecam.Active = _F
							bQ.Freecam.CFrame = nil
							bw.PXFreecam = _F
							bw.FreeCamCF = nil
							if bD then
								_pc(bD.UnbindFromRenderStep, bD, "KH_Freecam")
							end
							if type(bA.clearConnection) == "function" then
								bA.clearConnection("FreecamLoop")
							end
							if bE then
								_pc(function()
									bE.MouseBehavior = Enum.MouseBehavior.Default
									bE.MouseIconEnabled = _T
								end)
							end
							local bT = workspace and workspace.CurrentCamera
							local bU = bR.getHumanoid()
							if bT then
								bT.CameraType = Enum.CameraType.Custom
								if bU then
									bT.CameraSubject = bU
								end
							end
							local bV = bR.getRoot()
							if bV then
								bV.Anchored = _F
							end
						end
						function bS.stepFreecam(dt)
							local bT = bR.readFlag("PXFreecam", _F)
							if not bT then
								if bQ.Freecam.Active then
									bS.stopFreecam()
								end
								return
							end
							local bU = workspace and workspace.CurrentCamera
							if not bU then
								return
							end
							local bV = bR.getRoot()
							if bx.FreecamLoop and type(bA.clearConnection) == "function" then
								bA.clearConnection("FreecamLoop")
							end
							if not bQ.Freecam.Active then
								bQ.Freecam.Active = _T
								bQ.Freecam.CFrame = bU.CFrame
								local rx, ry = bU.CFrame:ToEulerAnglesYXZ()
								bQ.Freecam.Pitch = rx
								bQ.Freecam.Yaw = ry
								if bV then
									bV.Anchored = _T
								end
								bU.CameraType = Enum.CameraType.Scriptable
							end
							local cf = bQ.Freecam.CFrame or bU.CFrame
							local bW = _tn(bR.readFlag("PXFreecamSens", 0.4)) or 0.4
							local bX = _tn(bR.readFlag("PXFreecamSpeed", 60)) or 60
							if bE then
								if bE:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									local bY = bE:GetMouseDelta()
									bQ.Freecam.Yaw = bQ.Freecam.Yaw - (bY.X * 0.004 * bW)
									bQ.Freecam.Pitch = _mc(bQ.Freecam.Pitch - (bY.Y * 0.004 * bW), -1.52, 1.52)
								end
								local bY = _CF.fromEulerAnglesYXZ(bQ.Freecam.Pitch, bQ.Freecam.Yaw, 0)
								local bZ = cf.Position
								local b0 = _V3.zero
								if not bR.isTyping() then
									if bE:IsKeyDown(Enum.KeyCode.W) then
										b0 = b0 + bY.LookVector
									end
									if bE:IsKeyDown(Enum.KeyCode.S) then
										b0 = b0 - bY.LookVector
									end
									if bE:IsKeyDown(Enum.KeyCode.A) then
										b0 = b0 - bY.RightVector
									end
									if bE:IsKeyDown(Enum.KeyCode.D) then
										b0 = b0 + bY.RightVector
									end
									if bE:IsKeyDown(Enum.KeyCode.E) or bE:IsKeyDown(Enum.KeyCode.Space) then
										b0 = b0 + _V3.yAxis
									end
									if bE:IsKeyDown(Enum.KeyCode.Q) or bE:IsKeyDown(Enum.KeyCode.LeftControl) then
										b0 = b0 - _V3.yAxis
									end
									if bE:IsKeyDown(Enum.KeyCode.LeftShift) then
										bX = bX * 2.4
									end
								end
								local b1 = _mn(_tn(dt) or 0.016, 0.05)
								if b0.Magnitude > 0 then
									bZ = bZ + (b0.Unit * bX * b1)
								end
								cf = _cf(bZ) * bY
							end
							bQ.Freecam.CFrame = cf
							bw.FreeCamCF = cf
							bU.CameraType = Enum.CameraType.Scriptable
							bU.CFrame = cf
						end
						function bS.restoreNoclip()
							for bT, bU in _pr(bQ.Caches.Noclip) do
								if _tf(bT) == "Instance" and bT.Parent and bT:IsA("BasePart") then
									_pc(function()
										bT.CanCollide = bU
									end)
								end
							end
							table.clear(bQ.Caches.Noclip)
						end
						function bS.destroyAirWalk()
							if bQ.AirWalkPart then
								_pc(function()
									bQ.AirWalkPart:Destroy()
								end)
								bQ.AirWalkPart = nil
							end
						end
						function bS.applyHeadlessLook(bT)
							local bU = bR.getCharacter()
							if not bU then
								return
							end
							local bV = bU:FindFirstChild("Head")
							if bV and bV:IsA("BasePart") then
								bV.Transparency = bT and 1 or 0
								local bW = bV:FindFirstChildOfClass("Decal")
								if bW then
									bW.Transparency = bT and 1 or 0
								end
							end
							local bW = bR.getHumanoid(bU)
							local bX = bW and bW:FindFirstChild("HeadScale")
							if bX and bX:IsA("NumberValue") then
								bX.Value = bT and 0.01 or 1
							end
						end
						function bS.stepMovement(dt)
							local bT = bR.getCharacter()
							local bU = bR.getRoot(bT)
							local bV = bR.getHumanoid(bT)
							if not bT or not bU or not bV then
								return
							end
							local bW = _mn(_tn(dt) or 0.016, 0.05)
							if bR.readFlag("PXWalkspeed", _F) then
								if bw.OrigWalkSpeed == nil then
									bw.OrigWalkSpeed = bV.WalkSpeed
								end
								local bX = _tn(bR.readFlag("PXWalkspeedValue", 45)) or 45
								local bY = bR.readFlag("PXMoveSpeedMode", "Humanoid + CFrame")
								if bY ~= "CFrame Only" then
									bV.WalkSpeed = bX
								end
								if
									bY ~= "Humanoid Only"
									and bV.MoveDirection.Magnitude > 0.05
									and not bR.readFlag("PXFly", _F)
								then
									local bZ = _mx(16, bV.WalkSpeed)
									local b0 = (bY == "CFrame Only") and bX or _mx(0, bX - bZ)
									if b0 > 0 then
										bU.CFrame = bU.CFrame + (bV.MoveDirection * b0 * bW)
									end
								end
							end
							if bR.readFlag("PXJumpPowerEnabled", _F) then
								local jp = _tn(bR.readFlag("PXJumpPowerValue", 65)) or 65
								_pc(function()
									bV.UseJumpPower = _T
									bV.JumpPower = jp
								end)
							end
							if bR.readFlag("PXNoclip", _F) then
								for _, bX in _ip(bT:GetDescendants()) do
									if bX:IsA("BasePart") then
										if bQ.Caches.Noclip[bX] == nil then
											bQ.Caches.Noclip[bX] = bX.CanCollide
										end
										bX.CanCollide = _F
									end
								end
							elseif next(bQ.Caches.Noclip) ~= nil then
								bS.restoreNoclip()
							end
							if bR.readFlag("PXAntiRagdoll", _F) then
								if bV.PlatformStand and not bR.readFlag("PXFly", _F) then
									bV.PlatformStand = _F
								end
								if
									bV:GetState() == Enum.HumanoidStateType.Ragdoll
									or bV:GetState() == Enum.HumanoidStateType.FallingDown
								then
									_pc(bV.ChangeState, bV, Enum.HumanoidStateType.GettingUp)
								end
								if bT:GetAttribute("Ragdolled") or bT:GetAttribute("Ragdoll") then
									_pc(bT.SetAttribute, bT, "Ragdolled", _F)
									_pc(bT.SetAttribute, bT, "Ragdoll", _F)
								end
							end
							if bR.readFlag("PXNoFallDamage", _F) and not bR.readFlag("PXFly", _F) then
								local bX = bU.AssemblyLinearVelocity
								if bX.Y < -65 then
									bU.AssemblyLinearVelocity = _vn(bX.X, -25, bX.Z)
								end
							end
							if bR.readFlag("PXAirWalk", _F) and not bR.readFlag("PXFly", _F) then
								local bX = bQ.AirWalkPart
								if not bX or not bX.Parent then
									bX = _iw("Part")
									bX.Name = "_KH_PX_AirWalk"
									bX.Anchored = _T
									bX.CanCollide = _T
									bX.Transparency = 0.85
									bX.Material = Enum.Material.ForceField
									bX.Color = _cr(80, 180, 255)
									bX.Size = _vn(8, 1, 8)
									bX.Parent = workspace
									bQ.AirWalkPart = bX
								end
								local bY = bE and bE:IsKeyDown(Enum.KeyCode.LeftControl)
								if bY then
									bX.CanCollide = _F
									bX.CFrame = _cf(bU.Position - _vn(0, 6, 0))
								else
									bX.CanCollide = _T
									bX.CFrame = _cf(bU.Position - _vn(0, 3.6, 0))
								end
							elseif bQ.AirWalkPart then
								bS.destroyAirWalk()
							end
						end
						function bS.handleClickTeleport(bT, bU)
							if bU or bR.isUnloaded() then
								return
							end
							if not bR.readFlag("PXClickTeleport", _F) then
								return
							end
							if not bE or bT.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							if not bE:IsKeyDown(Enum.KeyCode.LeftControl) then
								return
							end
							local bV = workspace and workspace.CurrentCamera
							local bW = bR.getRoot()
							if not bV or not bW then
								return
							end
							local bX = bE:GetMouseLocation()
							local bY = bV:ViewportPointToRay(bX.X, bX.Y)
							local bZ = _RP.new()
							bZ.FilterType = Enum.RaycastFilterType.Exclude
							local b0 = bR.getCharacter()
							bZ.FilterDescendantsInstances = b0 and { b0 } or {}
							local b1 = workspace:Raycast(bY.Origin, bY.Direction * 1200, bZ)
							if b1 and b1.Position then
								local b2 = _cf(b1.Position + _vn(0, 3.5, 0))
								if bO.Travel and type(bO.Travel.teleportToCFrame) == "function" then
									bO.Travel.teleportToCFrame(b2)
								else
									bW.CFrame = b2
								end
							end
						end
						bR.trackConn("ClickTeleport", bE and bE.InputBegan:Connect(bS.handleClickTeleport))
					end
					do
						local bS = {}
						bO.Travel = bS
						bS.PlaceRealms = {
							[9096881148] = "Karakura",
							[10550161545] = "Hueco Mundo",
							[10628057996] = "Soul Society",
							[10920370472] = "Wandenreich",
							[11041522464] = "Menos Forest",
							[11315827187] = "Karakura (Alt)",
							[11380869242] = "Time Gate / Arena",
							[12638892116] = "Invasion / Raid",
							[12651368507] = "Soul Society (Alt)",
							[12923815923] = "Hueco Mundo (Alt)",
							[13166171309] = "Ranked Arena",
							[13220936219] = "Distortion / Raid",
							[13346964290] = "Hellverse: The Depths",
							[13674379505] = "Wandenreich (Alt)",
							[13907585878] = "Spirit Realm",
							[13956711915] = "Lobby / Menu",
							[14558695990] = "Storm Delve",
							[14699907228] = "Event Realm",
							[14836478753] = "Time Gate",
							[14931312256] = "Invasion Instance",
							[15359596625] = "Dungeon Instance",
							[15637225131] = "Karakura (Event)",
							[15666262222] = "Hueco Mundo (Event)",
							[15666264337] = "Soul Society (Event)",
							[15737508387] = "Wandenreich (Event)",
							[15942076097] = "Halloween Instance",
							[16794949594] = "Raid Lobby",
							[16810673495] = "Clan War",
							[89347730753603] = "Halloween Hub",
							[90744058417066] = "Halloween Arena",
							[117433127412628] = "Event Instance A",
							[124948797051379] = "Event Instance B",
							[133675180152847] = "Event Instance C",
						}
						bS.RealmLandmarks = {
							["Karakura"] = {
								{ Name = "Kisuke Urahara Shop", Pos = _vn(-280, 12, 145) },
								{ Name = "Karakura Hospital", Pos = _vn(210, 18, -320) },
								{ Name = "Karakura Gym", Pos = _vn(445, 16, 190) },
								{ Name = "Karakura Park / Dojo", Pos = _vn(-520, 15, -180) },
								{ Name = "Karakura Bridge", Pos = _vn(65, 18, 490) },
								{ Name = "Karakura Town Center", Pos = _vn(0, 16, 0) },
							},
							["Hueco Mundo"] = {
								{ Name = "Las Noches Gate", Pos = _vn(120, 45, -240) },
								{ Name = "Xavier (Invasion NPC)", Pos = _vn(-310, 38, 165) },
								{ Name = "Hollow Cave / Vastocar", Pos = _vn(580, 32, 410) },
								{ Name = "Menos Forest Entrance", Pos = _vn(-620, 26, -390) },
								{ Name = "Hueco Mundo Dunes", Pos = _vn(0, 30, 0) },
							},
							["Soul Society"] = {
								{ Name = "Seireitei Main Gate", Pos = _vn(0, 24, 340) },
								{ Name = "Captain Tojo (Invasion NPC)", Pos = _vn(275, 28, -140) },
								{ Name = "Squad 11 Dojo", Pos = _vn(-340, 26, -260) },
								{ Name = "Rukongai Outskirts", Pos = _vn(520, 20, 480) },
								{ Name = "Senkaimon Plaza", Pos = _vn(-150, 25, 110) },
							},
							["Wandenreich"] = {
								{ Name = "Silbern Palace Gate", Pos = _vn(0, 36, -280) },
								{ Name = "General Alberich (Invasion NPC)", Pos = _vn(230, 34, 175) },
								{ Name = "Quincy Training Hall", Pos = _vn(-295, 32, 95) },
								{ Name = "Schatten Gate", Pos = _vn(145, 30, -420) },
							},
							["Menos Forest"] = {
								{ Name = "Menos Central Pit", Pos = _vn(0, 18, 0) },
								{ Name = "Adjuchas Hunting Grounds", Pos = _vn(340, 22, -260) },
								{ Name = "Hueco Ascent Portal", Pos = _vn(-280, 24, 210) },
							},
							["Hellverse: The Depths"] = {
								{ Name = "Depths Gate", Pos = _vn(0, 28, 0) },
								{ Name = "Hell Chains Bridge", Pos = _vn(260, 26, -210) },
							},
						}
						function bS.getCurrentRealm()
							local bT = bS.PlaceRealms[game.PlaceId]
							if bT then
								return bT
							end
							if type(bq.getWorldName) == "function" then
								return bq.getWorldName()
							end
							return "Karakura"
						end
						function bS.cancelTween()
							if bQ.Tween then
								_pc(function()
									bQ.Tween:Cancel()
								end)
								bQ.Tween = nil
							end
							if by.ActiveTween then
								_pc(function()
									by.ActiveTween:Cancel()
								end)
								by.ActiveTween = nil
							end
						end
						function bS.teleportToCFrame(bT, bU)
							if _tf(bT) ~= "CFrame" then
								return _F
							end
							local bV = bR.getRoot()
							if not bV then
								return _F
							end
							bS.cancelTween()
							if bw.PXAcBypass then
								_pc(function()
									bV.AssemblyLinearVelocity = _V3.zero
									bV.AssemblyAngularVelocity = _V3.zero
								end)
							end
							_pc(function()
								if type(bN.RequestStreamAroundAsync) == "function" then
									bN:RequestStreamAroundAsync(bT.Position)
								end
							end)
							local bW = (bU == "Tween") or (bU ~= "Instant" and bR.readFlag("PXTweenTravelEnabled", _T))
							local bX = (bV.Position - bT.Position).Magnitude
							if not bW or bX < 12 or not bF then
								bV.CFrame = bT
								return _T
							end
							local bY = _mx(25, _tn(bR.readFlag("PXTweenTravelSpeed", 160)) or 160)
							local bZ = _tn(bR.readFlag("PXTweenArcHeight", 18)) or 18
							if bX > 60 and bZ > 0 then
								local b0 = _cf(bV.Position + _vn(0, bZ, 0))
								local b1 = _cf(bT.Position + _vn(0, bZ, 0))
								local b2 = _mc(bZ / bY, 0.06, 1.0)
								local b3 = bF:Create(bV, _tw(b2, Enum.EasingStyle.Linear), { CFrame = b0 })
								bQ.Tween = b3
								b3:Play()
								b3.Completed:Wait()
								if bR.isUnloaded() then
									return _F
								end
								local b4 = _mc((b0.Position - b1.Position).Magnitude / bY, 0.1, 14)
								local b5 = bF:Create(bV, _tw(b4, Enum.EasingStyle.Linear), { CFrame = b1 })
								bQ.Tween = b5
								b5:Play()
								b5.Completed:Wait()
								if bR.isUnloaded() then
									return _F
								end
							end
							local b0 = _mc(((bR.getRoot() or bV).Position - bT.Position).Magnitude / bY, 0.05, 10)
							local b1 = bF:Create(bV, _tw(b0, Enum.EasingStyle.Linear), { CFrame = bT })
							bQ.Tween = b1
							b1:Play()
							return _T
						end
						function bS.buildLandmarkList()
							local bT = {}
							local bU = {}
							local bV = bS.getCurrentRealm()
							local bW = bV:gsub("%s*%b()$", "")
							for _, bX in _ip({ "Areas", "Regions", "Locations", "Spawns", "Portals", "JobBoards" }) do
								local bY = workspace:FindFirstChild(bX)
								if bY then
									for _, bZ in _ip(bY:GetChildren()) do
										local cf = bR.getObjectCFrame(bZ)
										if cf and not bU[bZ.Name] then
											local b0 = "[" .. bX .. "] " .. bZ.Name
											bU[b0] = cf
											_tin(bT, b0)
										end
									end
								end
							end
							local bX = bS.RealmLandmarks[bW] or bS.RealmLandmarks["Karakura"]
							if type(bX) == "table" then
								for _, bY in _ip(bX) do
									local bZ = "[Realm] " .. bY.Name
									if not bU[bZ] then
										bU[bZ] = _cf(bY.Pos)
										_tin(bT, bZ)
									end
								end
							end
							table.sort(bT)
							if #bT == 0 then
								_tin(bT, "-- None --")
							end
							bS._LandmarkCache = bU
							return bT
						end
						function bS.findSpawnedPortal()
							local bT = bR.getRoot()
							local bU, bV = nil, 250
							for _, bW in _ip({
								workspace:FindFirstChild("Effects"),
								workspace:FindFirstChild("Portals"),
								workspace,
							}) do
								if bW then
									for _, bX in _ip(bW:GetChildren()) do
										local ln = _slw(bX.Name)
										if
											_sfi(ln, "garganta", 1, _T)
											or _sfi(ln, "senkaimon", 1, _T)
											or _sfi(ln, "schatten", 1, _T)
											or _sfi(ln, "portal", 1, _T)
											or _sfi(ln, "rift", 1, _T)
										then
											local cf = bR.getObjectCFrame(bX)
											if cf and bT then
												local d = (cf.Position - bT.Position).Magnitude
												if d < bV then
													bV = d
													bU = bX
												end
											end
										end
									end
								end
							end
							return bU
						end
						function bS.openAndStepPortal(bT)
							local bU = bT or bR.readFlag("PXTravelWorld", "Karakura")
							bR.fireRemote("Garganta", bU)
							bR.fireRemote("Senkaimon", bU)
							bR.fireRemote("Schatten", bU)
							bR.fireRemote("Travel", bU)
							bR.notify("Travel", "Opening way to " .. _ts(bU) .. "...", 3)
							_tks(function()
								local bV = os.clock() + 5.0
								while os.clock() < bV and not bR.isUnloaded() do
									local bW = bS.findSpawnedPortal()
									if bW then
										local cf = bR.getObjectCFrame(bW)
										if cf then
											bS.teleportToCFrame(cf * _cf(0, 1, 0), "Instant")
											bR.triggerPrompt(bW)
											return
										end
									end
									_tkw(0.25)
								end
							end)
						end
						function bS.findTargetPlayer(bT)
							local bU = bT or bR.readFlag("PXTravelPlayer", "-- None --")
							if type(bU) ~= "string" or #bU == 0 or bU == "-- None --" then
								return nil
							end
							local bV = _slw(bU)
							for _, bW in _ip(bB:GetPlayers()) do
								if _slw(bW.Name) == bV or _slw(bW.DisplayName) == bV then
									return bW
								end
							end
							return nil
						end
						function bS.stepAttachAndSpectate(dt)
							if bR.readFlag("PXAttachPlayer", _F) then
								local bT = bS.findTargetPlayer()
								local bU = bT and bR.getRoot(bT)
								local bV = bR.getRoot()
								if bT and bU and bV and bR.isAlive(bN) then
									local bW = bR.readFlag("PXAttachMode", "Behind")
									local bX = _tn(bR.readFlag("PXAttachDistance", 4.5)) or 4.5
									local bY = bU.CFrame * _cf(0, 0, bX)
									if bW == "Above" then
										bY = _CF.lookAt(bU.Position + _vn(0, bX, 0), bU.Position)
									elseif bW == "Below" then
										bY = _CF.lookAt(bU.Position - _vn(0, bX, 0), bU.Position)
									elseif bW == "Front" then
										bY = _CF.lookAt((bU.CFrame * _cf(0, 0, -bX)).Position, bU.Position)
									elseif bW == "Orbit" then
										local bZ = _tn(bR.readFlag("PXAttachOrbitSpeed", 2.0)) or 2.0
										bQ.Attach.Angle = (bQ.Attach.Angle + bZ * (_tn(dt) or 0.016)) % (math.pi * 2)
										local ox = math.cos(bQ.Attach.Angle) * bX
										local oz = math.sin(bQ.Attach.Angle) * bX
										bY = _CF.lookAt(bU.Position + _vn(ox, 1.5, oz), bU.Position)
									else
										bY = _CF.lookAt((bU.CFrame * _cf(0, 0, bX)).Position, bU.Position)
									end
									_pc(function()
										bV.AssemblyLinearVelocity = _V3.zero
									end)
									bV.CFrame = bY
								end
							end
							if bR.readFlag("PXSpectate", _F) and bR.readFlag("PXSpectateStopOnDeath", _T) then
								local bT = bS.findTargetPlayer()
								local bU = workspace and workspace.CurrentCamera
								local bV = bT and bR.getHumanoid(bT)
								if not bT or not bV or bV.Health <= 0 then
									bR.setFlag("PXSpectate", _F)
									if type(bA.clearConnection) == "function" then
										bA.clearConnection("Spectate")
									end
									local bW = bR.getHumanoid()
									if bU and bW then
										bU.CameraSubject = bW
									end
								end
							end
						end
						function bS.loadWaypoints()
							local bT = bR.readFileSafe("KatalystHub/Peroxide/waypoints.json")
							if not bT then
								return {}
							end
							local ok, bU = _pc(bI.JSONDecode, bI, bT)
							if ok and type(bU) == "table" then
								bQ.Caches.Waypoints = bU
								return bU
							end
							return {}
						end
						function bS.saveWaypoint(bT)
							local bU = bR.getRoot()
							if not bU then
								bR.notify("Waypoints", "No character root to save", 3)
								return _F
							end
							local bV = bR.trim(bT)
							if #bV == 0 then
								bV = "Spot " .. _ts(os.time() % 1000)
							end
							local bW = bS.loadWaypoints()
							bW[bV] = { place = game.PlaceId, cf = { bU.CFrame:GetComponents() } }
							bQ.Caches.Waypoints = bW
							bR.writeFileSafe("KatalystHub/Peroxide/waypoints.json", bI:JSONEncode(bW))
							bR.notify("Waypoints", "Saved '" .. bV .. "'", 3)
							return _T
						end
						function bS.getWaypointNames()
							local bT = next(bQ.Caches.Waypoints) and bQ.Caches.Waypoints or bS.loadWaypoints()
							local bU = {}
							for k in _pr(bT) do
								_tin(bU, k)
							end
							table.sort(bU)
							if #bU == 0 then
								_tin(bU, "-- None --")
							end
							return bU
						end
					end
					do
						local bS = {}
						bP.ESP = bS
						local function bT()
							if bQ.Drawings.Supported ~= nil then
								return bQ.Drawings.Supported
							end
							local bU = bR.resolveExec("Drawing")
							local ok = (type(bU) == "table" or type(bU) == "userdata") and type(bU.new) == "function"
							if ok then
								local bV, bW = _pc(bU.new, "Square")
								if bV and bW then
									_pc(function()
										bW.Visible = _F
										bW:Remove()
									end)
									bQ.Drawings.Supported = _T
									return _T
								end
							end
							bQ.Drawings.Supported = _F
							return _F
						end
						local function bU(bV)
							local bW = bR.resolveExec("Drawing")
							if not bW or type(bW.new) ~= "function" then
								return nil
							end
							local ok, bX = _pc(bW.new, bV)
							if ok and bX then
								_pc(function()
									bX.Visible = _F
								end)
								return bX
							end
							return nil
						end
						local function bV(bW)
							if type(bW) ~= "table" then
								return
							end
							for _, bX in _pr(bW) do
								if type(bX) == "table" then
									bV(bX)
								elseif bX ~= nil then
									_pc(function()
										bX.Visible = _F
									end)
								end
							end
						end
						local function bW(bX)
							if type(bX) ~= "table" then
								return
							end
							for k, bY in _pr(bX) do
								if type(bY) == "table" then
									bW(bY)
								elseif bY ~= nil then
									_pc(function()
										bY.Visible = _F
										bY:Remove()
									end)
								end
								bX[k] = nil
							end
						end
						function bS.clearDrawingBucket(bX)
							local bY = bQ.Drawings[bX]
							if type(bY) ~= "table" then
								return
							end
							for bZ, b0 in _pr(bY) do
								bW(b0)
								bY[bZ] = nil
							end
						end
						function bS.clearInstanceBucket(bX)
							local bY = bQ.EspBuckets[bX]
							if type(bY) ~= "table" then
								return
							end
							for _, bZ in _pr(bY) do
								if _tf(bZ) == "Instance" and bZ.Parent then
									_pc(function()
										bZ:Destroy()
									end)
								end
							end
							table.clear(bY)
						end
						function bS.clearAll()
							for _, b in _ip({ "Players", "Mobs", "Objects", "Portals" }) do
								bS.clearDrawingBucket(b)
								bS.clearInstanceBucket(b)
							end
						end
						local function bX(bY)
							local bZ = bR.resolveExec("Drawing")
							if bZ and type(bZ.Fonts) == "table" then
								if bY == "UI" and bZ.Fonts.UI ~= nil then
									return bZ.Fonts.UI
								end
								if bY == "System" and bZ.Fonts.System ~= nil then
									return bZ.Fonts.System
								end
								if bY == "Plex" and bZ.Fonts.Plex ~= nil then
									return bZ.Fonts.Plex
								end
								if bY == "Monospace" and bZ.Fonts.Monospace ~= nil then
									return bZ.Fonts.Monospace
								end
							end
							if bY == "UI" then
								return 0
							end
							if bY == "System" then
								return 1
							end
							if bY == "Plex" then
								return 2
							end
							return 3
						end
						local function bY(bZ, b0)
							local b1 = bQ.Drawings[bZ]
							local b2 = b1[b0]
							if b2 then
								return b2
							end
							b2 = {
								BoxOutline = bU("Square"),
								Box = bU("Square"),
								Corners = {
									bU("Line"),
									bU("Line"),
									bU("Line"),
									bU("Line"),
									bU("Line"),
									bU("Line"),
									bU("Line"),
									bU("Line"),
								},
								HpBg = bU("Square"),
								HpFill = bU("Square"),
								Tracer = bU("Line"),
								HeadDot = bU("Circle"),
								Label = bU("Text"),
							}
							b1[b0] = b2
							return b2
						end
						local function bZ(b0, b1, b2)
							local cf, b3
							if _tf(b1) == "Instance" and b1:IsA("Model") then
								local ok, c, s = _pc(b1.GetBoundingBox, b1)
								if ok and _tf(c) == "CFrame" and _tf(s) == "Vector3" then
									cf = c
									b3 = _vn(_mc(s.X, 1.5, 16), _mc(s.Y, 2.5, 22), _mc(s.Z, 1.5, 16))
								end
							end
							if not cf then
								cf = b2.CFrame
								b3 = _vn(3.6, 5.4, 2.4)
							end
							local b4 = cf.Position + _vn(0, b3.Y * 0.5, 0)
							local b5 = cf.Position - _vn(0, b3.Y * 0.5, 0)
							local b6, b7 = b0:WorldToViewportPoint(b4)
							local b8, b9 = b0:WorldToViewportPoint(b5)
							if not b7 and not b9 then
								return _F
							end
							if b6.Z <= 0 or b8.Z <= 0 then
								return _F
							end
							local h = _mx(12, _ma(b8.Y - b6.Y))
							local w = _mx(8, h * 0.58)
							local x = ((b6.X + b8.X) * 0.5) - (w * 0.5)
							local y = _mn(b6.Y, b8.Y)
							return _T, x, y, w, h, _v2((b6.X + b8.X) * 0.5, y + h)
						end
						local function b0(b1, b2, b3, b4, b5, b6, b7, b8)
							if not b1 then
								return
							end
							local b9, x, y, w, h, b_ = bZ(b2, b3, b4)
							if not b9 then
								bV(b1)
								return
							end
							local ca = b8.Boxes == _T
							local cb = b8.BoxStyle or "Full"
							if ca and cb == "Full" then
								if b1.BoxOutline then
									b1.BoxOutline.Position = _v2(x - 1, y - 1)
									b1.BoxOutline.Size = _v2(w + 2, h + 2)
									b1.BoxOutline.Color = _cn(0, 0, 0)
									b1.BoxOutline.Thickness = 2
									b1.BoxOutline.Filled = _F
									b1.BoxOutline.Transparency = 0.75
									b1.BoxOutline.Visible = _T
								end
								if b1.Box then
									b1.Box.Position = _v2(x, y)
									b1.Box.Size = _v2(w, h)
									b1.Box.Color = b5
									b1.Box.Thickness = 1
									b1.Box.Filled = _F
									b1.Box.Transparency = 1
									b1.Box.Visible = _T
								end
								for _, ln in _ip(b1.Corners) do
									if ln then
										ln.Visible = _F
									end
								end
							elseif ca and cb == "Corner" then
								if b1.Box then
									b1.Box.Visible = _F
								end
								if b1.BoxOutline then
									b1.BoxOutline.Visible = _F
								end
								local cl = _mx(4, _mn(w, h) * 0.28)
								local cc = {
									{ _v2(x, y), _v2(x + cl, y) },
									{ _v2(x, y), _v2(x, y + cl) },
									{ _v2(x + w, y), _v2(x + w - cl, y) },
									{ _v2(x + w, y), _v2(x + w, y + cl) },
									{ _v2(x, y + h), _v2(x + cl, y + h) },
									{ _v2(x, y + h), _v2(x, y + h - cl) },
									{ _v2(x + w, y + h), _v2(x + w - cl, y + h) },
									{ _v2(x + w, y + h), _v2(x + w, y + h - cl) },
								}
								for i, ln in _ip(b1.Corners) do
									if ln then
										ln.From = cc[i][1]
										ln.To = cc[i][2]
										ln.Color = b5
										ln.Thickness = 1.5
										ln.Transparency = 1
										ln.Visible = _T
									end
								end
							else
								if b1.Box then
									b1.Box.Visible = _F
								end
								if b1.BoxOutline then
									b1.BoxOutline.Visible = _F
								end
								for _, ln in _ip(b1.Corners) do
									if ln then
										ln.Visible = _F
									end
								end
							end
							if b8.HealthBar and type(b7) == "number" then
								local cc = _mc(b7, 0, 1)
								local cd = 3
								local ce = x - 6
								if b1.HpBg then
									b1.HpBg.Position = _v2(ce - 1, y - 1)
									b1.HpBg.Size = _v2(cd + 2, h + 2)
									b1.HpBg.Color = _cn(0, 0, 0)
									b1.HpBg.Filled = _T
									b1.HpBg.Transparency = 0.7
									b1.HpBg.Visible = _T
								end
								if b1.HpFill then
									local cg = _mx(1, h * cc)
									b1.HpFill.Position = _v2(ce, y + (h - cg))
									b1.HpFill.Size = _v2(cd, cg)
									b1.HpFill.Color = _cr(255 * (1 - cc), 255 * cc, 50)
									b1.HpFill.Filled = _T
									b1.HpFill.Transparency = 1
									b1.HpFill.Visible = _T
								end
							else
								if b1.HpBg then
									b1.HpBg.Visible = _F
								end
								if b1.HpFill then
									b1.HpFill.Visible = _F
								end
							end
							if b8.Tracers and b1.Tracer then
								local cc = b2.ViewportSize
								local cd = _v2(cc.X * 0.5, cc.Y)
								if b8.TracerOrigin == "Center" then
									cd = _v2(cc.X * 0.5, cc.Y * 0.5)
								elseif b8.TracerOrigin == "Mouse" and bE then
									cd = bE:GetMouseLocation()
								end
								b1.Tracer.From = cd
								b1.Tracer.To = b_
								b1.Tracer.Color = b5
								b1.Tracer.Thickness = 1
								b1.Tracer.Transparency = 0.85
								b1.Tracer.Visible = _T
							elseif b1.Tracer then
								b1.Tracer.Visible = _F
							end
							if b8.HeadDot and b1.HeadDot then
								local cc = _tf(b3) == "Instance" and b3:FindFirstChild("Head")
								local cd = (cc and cc:IsA("BasePart")) and cc.Position or (b4.Position + _vn(0, 2.2, 0))
								local ce, cg = b2:WorldToViewportPoint(cd)
								if cg and ce.Z > 0 then
									b1.HeadDot.Position = _v2(ce.X, ce.Y)
									b1.HeadDot.Radius = _mc(w * 0.14, 2, 7)
									b1.HeadDot.Color = b5
									b1.HeadDot.Filled = _T
									b1.HeadDot.Transparency = 1
									b1.HeadDot.Visible = _T
								else
									b1.HeadDot.Visible = _F
								end
							elseif b1.HeadDot then
								b1.HeadDot.Visible = _F
							end
							if b1.Label and #b6 > 0 then
								b1.Label.Text = b6
								b1.Label.Position = _v2(x + (w * 0.5), y - 16)
								b1.Label.Size = _tn(b8.TextSize) or 13
								b1.Label.Center = _T
								b1.Label.Outline = _T
								b1.Label.Color = b5
								b1.Label.Font = bX(b8.Font)
								b1.Label.Transparency = 1
								b1.Label.Visible = _T
							elseif b1.Label then
								b1.Label.Visible = _F
							end
						end
						local function b1(b2, b3, b4, b5, b6, b7, b8, b9, b_)
							if _tf(b3) ~= "Instance" or _tf(b4) ~= "Instance" then
								return
							end
							local ca = bQ.EspBuckets[b2]
							local cb = b5 .. "_HL"
							if b8 or b9 then
								local hl = b3:FindFirstChild(cb)
								if not hl then
									hl = _iw("Highlight")
									hl.Name = cb
									hl.Adornee = b3
									hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									hl.Parent = b3
									_tin(ca, hl)
								end
								hl.FillColor = b6
								hl.OutlineColor = b6
								hl.FillTransparency = b8 and _mc(_tn(b_) or 0.55, 0, 1) or 1
								hl.OutlineTransparency = b9 and 0.1 or 1
							else
								local cc = b3:FindFirstChild(cb)
								if cc then
									cc:Destroy()
								end
							end
							local cc = b5 .. "_BB"
							local bb = b4:FindFirstChild(cc)
							if #b7 > 0 then
								if not bb then
									bb = _iw("BillboardGui")
									bb.Name = cc
									bb.Adornee = b4
									bb.AlwaysOnTop = _T
									bb.Size = _uo(220, 40)
									bb.StudsOffset = _vn(0, 3.2, 0)
									local cd = _iw("TextLabel")
									cd.Name = "Info"
									cd.BackgroundTransparency = 1
									cd.Size = _us(1, 1)
									cd.Font = Enum.Font.RobotoMono
									cd.TextSize = 13
									cd.TextStrokeTransparency = 0.25
									cd.Parent = bb
									bb.Parent = b4
									_tin(ca, bb)
								end
								bb.Enabled = _T
								local cd = bb:FindFirstChild("Info")
								if cd and cd:IsA("TextLabel") then
									cd.TextColor3 = b6
									cd.Text = b7
								end
							elseif bb then
								bb.Enabled = _F
							end
						end
						local function b2()
							local b3 = {}
							local b4 = _ts(bR.readFlag("ESPWhitelist", "") or "")
							for b5 in string.gmatch(b4, "[^,]+") do
								local tr = _slw(bR.trim(b5))
								if #tr > 0 then
									b3[tr] = _T
								end
							end
							return b3
						end
						local function b3(b4)
							local b5 =
								_ts(b4):gsub("%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x%x$", "")
							b5 = b5:match("^(.-)_{") or b5
							return bR.trim(b5)
						end
						function bS.inspectRewardBox(b4)
							if _tf(b4) ~= "Instance" then
								return _F, _F, _F, nil
							end
							local b5 = _tn(b4:GetAttribute("Itemcount")) or 0
							local b6, b7, b8 = _F, _F, _F
							local b9 = nil
							for i = 1, b5 do
								local b_ = b4:GetAttribute("Item" .. _ts(i))
								local ca = b4:GetAttribute("Rarity" .. _ts(i))
								if type(b_) == "string" then
									local cb = _slw(b_)
									if _sfi(cb, "product", 1, _T) or _sfi(cb, "essence", 1, _T) then
										b6 = _T
										b9 = b9 or b_
									end
									if ca == "Legendary" then
										b7 = _T
										b9 = b9 or b_
									elseif ca == "Godly" then
										b8 = _T
										b9 = b_
									end
								end
							end
							local ln = _slw(b4.Name)
							if not b7 and _sfi(ln, "legendary", 1, _T) then
								b7 = _T
							end
							if not b8 and _sfi(ln, "godly", 1, _T) then
								b8 = _T
							end
							if not b6 and _sfi(ln, "product", 1, _T) then
								b6 = _T
							end
							return b6, b7, b8, b9
						end
						function bS.stepRender()
							local b4 = workspace and workspace.CurrentCamera
							local b5 = bR.getRoot()
							if not b4 then
								return
							end
							local b6 = bR.readFlag("PXEspUseDrawing", _T) and bT()
							local b7 = bR.readFlag("PXEspBoxStyle", "Full")
							local b8 = bR.readFlag("PXEspTracers", _F)
							local b9 = bR.readFlag("PXEspTracerOrigin", "Bottom")
							local b_ = bR.readFlag("PXEspHealthBar", _T)
							local ca = bR.readFlag("PXEspHeadDot", _F)
							local cb = _tn(bR.readFlag("PXEspTextSize", 13)) or 13
							local cc = bR.readFlag("PXEspFont", "Monospace")
							local cd = _tn(bR.readFlag("PXEspChamsFillTrans", 0.55)) or 0.55
							if bR.readFlag("PlayerESPEnabled", _F) then
								local wl = b2()
								local ce = _tn(bR.readFlag("ESPDist", 5000)) or 5000
								local cg = _tn(bR.readFlag("PXESPFreshDays", 0)) or 0
								local ci = bR.readFlag("PXEspShowFreshOnly", _F)
								local cj, ck = nil, math.huge
								if bR.readFlag("ESPNearestOnly", _F) and b5 then
									for _, cm in _ip(bB:GetPlayers()) do
										if cm ~= bN then
											local r = bR.getRoot(cm)
											if r then
												local d = (r.Position - b5.Position).Magnitude
												if d < ck then
													ck = d
													cj = cm
												end
											end
										end
									end
								end
								local cm = {}
								for _, cn in _ip(bB:GetPlayers()) do
									local co = bR.getCharacter(cn)
									local cp = bR.getRoot(co)
									local cq = bR.getHumanoid(co)
									local cr = co ~= nil and cp ~= nil
									if cr and cn == bN and not bR.readFlag("ShowLocalESP", _F) then
										cr = _F
									end
									if
										cr
										and bR.readFlag("ESPTargetOnly", _F)
										and bR.readFlag("ESPTargetPlayer", "-- None --") ~= "-- None --"
										and cn.Name ~= bR.readFlag("ESPTargetPlayer", "-- None --")
									then
										cr = _F
									end
									if cr and bR.readFlag("ESPNearestOnly", _F) and cn ~= cj then
										cr = _F
									end
									local cs = cg > 0 and (cn.AccountAge or 9999) <= cg
									if cr and ci and not cs then
										cr = _F
									end
									local ct = (cr and b5) and (cp.Position - b5.Position).Magnitude or 0
									if cr and ct > ce then
										cr = _F
									end
									if cr then
										cm[cn] = _T
										local cu = bR.readFlag("PlayerESPColor", _cr(0, 210, 255))
										if wl[_slw(cn.Name)] or wl[_slw(cn.DisplayName)] then
											cu = _cr(255, 220, 70)
										elseif cs then
											cu = _cr(255, 115, 210)
										end
										local cv = {}
										if bR.readFlag("ESPShowName", _T) then
											local cw = cn.DisplayName
											if cn == bN and bR.readFlag("PXStreamerMode", _F) then
												cw = _ts(bR.readFlag("PXStreamerAlias", "ZeroPlayer"))
											end
											if cs then
												cw = "[NEW " .. _ts(cn.AccountAge) .. "d] " .. cw
											end
											_tin(cv, cw)
										end
										if bR.readFlag("ESPShowHP", _T) and cq then
											_tin(cv, _sf("[%d/%d]", _mf(cq.Health), _mf(_mx(1, cq.MaxHealth))))
										end
										if bR.readFlag("ESPShowDist", _T) then
											_tin(cv, _sf("%.0fm", ct))
										end
										if bR.readFlag("ESPShowWeapon", _T) then
											local cw = co:FindFirstChildOfClass("Tool")
											if cw then
												_tin(cv, "(" .. cw.Name .. ")")
											end
										end
										local cw = _tcc(cv, " ")
										if b6 then
											local cx = bY("Players", cn)
											local cy = cq and (cq.Health / _mx(1, cq.MaxHealth)) or nil
											b0(
												cx,
												b4,
												co,
												cp,
												cu,
												cw,
												cy,
												{
													Boxes = bR.readFlag("ESPBoxes", _T),
													BoxStyle = b7,
													HealthBar = b_,
													Tracers = b8,
													TracerOrigin = b9,
													HeadDot = ca,
													TextSize = cb,
													Font = cc,
												}
											)
											b1(
												"Players",
												co,
												cp,
												"_KH_PX_P",
												cu,
												"",
												bR.readFlag("ESPChams", _F),
												_F,
												cd
											)
										else
											b1(
												"Players",
												co,
												cp,
												"_KH_PX_P",
												cu,
												cw,
												bR.readFlag("ESPChams", _F),
												bR.readFlag("ESPBoxes", _T),
												cd
											)
										end
									elseif bQ.Drawings.Players[cn] then
										bV(bQ.Drawings.Players[cn])
									end
								end
								for cn, co in _pr(bQ.Drawings.Players) do
									if not cm[cn] then
										bW(co)
										bQ.Drawings.Players[cn] = nil
									end
								end
							else
								bS.clearDrawingBucket("Players")
							end
							if bR.readFlag("PXMobESP", _F) then
								local ce = workspace:FindFirstChild("Live")
									or workspace:FindFirstChild("Entities")
									or workspace:FindFirstChild("Mobs")
								local cg = {}
								if ce then
									local ci = _tn(bR.readFlag("PXMobESPMaxDist", 3000)) or 3000
									local cj = bR.readFlag("PXMobESPColor", _cr(255, 95, 95))
									local ck = bR.readFlag("PXMobESPBoxType", b7)
									for _, cm in _ip(ce:GetChildren()) do
										if
											cm:IsA("Model")
											and cm ~= bR.getCharacter()
											and not bB:GetPlayerFromCharacter(cm)
										then
											local cn = bR.getHumanoid(cm)
											local co = bR.getRoot(cm)
											if cn and co and cn.Health > 0 then
												local cp = b5 and (co.Position - b5.Position).Magnitude or 0
												if cp <= ci then
													cg[cm] = _T
													local cq = b3(cm.Name)
													local cr = cq
													if bR.readFlag("PXMobESPDistance", _T) then
														cr = _sf(
															"%s [%d/%d] %.0fm",
															cq,
															_mf(cn.Health),
															_mf(_mx(1, cn.MaxHealth)),
															cp
														)
													end
													if b6 then
														local cs = bY("Mobs", cm)
														b0(
															cs,
															b4,
															cm,
															co,
															cj,
															cr,
															cn.Health / _mx(1, cn.MaxHealth),
															{
																Boxes = bR.readFlag("PXMobESPBoxes", _T),
																BoxStyle = ck,
																HealthBar = b_,
																Tracers = _F,
																HeadDot = _F,
																TextSize = cb,
																Font = cc,
															}
														)
														b1(
															"Mobs",
															cm,
															co,
															"_KH_PX_M",
															cj,
															"",
															bR.readFlag("PXMobESPChams", _F)
																or bR.readFlag("PXMobESPGlow", _F),
															_F,
															cd
														)
													else
														b1(
															"Mobs",
															cm,
															co,
															"_KH_PX_M",
															cj,
															cr,
															bR.readFlag("PXMobESPChams", _F)
																or bR.readFlag("PXMobESPGlow", _F),
															bR.readFlag("PXMobESPBoxes", _T),
															cd
														)
													end
												end
											end
										end
									end
								end
								for ci, cj in _pr(bQ.Drawings.Mobs) do
									if not cg[ci] then
										bW(cj)
										bQ.Drawings.Mobs[ci] = nil
									end
								end
							else
								bS.clearDrawingBucket("Mobs")
							end
							if bR.readFlag("PXPortalESP", _F) then
								local ce = bR.readFlag("PXPortalESPColor", _cr(190, 95, 255))
								local cg = {}
								for _, ci in _ip({ "Effects", "Portals", "NPCs", "Interactables", "Workspace" }) do
									local cj = (ci == "Workspace") and workspace or workspace:FindFirstChild(ci)
									if cj then
										for _, ck in _ip(cj:GetChildren()) do
											local ln = _slw(ck.Name)
											local cm = _sfi(ln, "portal", 1, _T)
												or _sfi(ln, "garganta", 1, _T)
												or _sfi(ln, "senkaimon", 1, _T)
												or _sfi(ln, "schatten", 1, _T)
												or _sfi(ln, "timegate", 1, _T)
												or _sfi(ln, "time gate", 1, _T)
												or _sfi(ln, "vanguard", 1, _T)
												or ck.Name == "Xavier"
												or ck.Name == "Captain Tojo"
												or ck.Name == "General Alberich"
											if cm then
												local cf = bR.getObjectCFrame(ck)
												local cn = ck:IsA("BasePart") and ck
													or ck:FindFirstChildWhichIsA("BasePart", _T)
												if cf and cn then
													cg[ck] = _T
													local co = b5 and (cf.Position - b5.Position).Magnitude or 0
													local cp = _sf("[Marker] %s (%.0fm)", ck.Name, co)
													if b6 then
														local cq = bY("Portals", ck)
														b0(
															cq,
															b4,
															ck,
															cn,
															ce,
															cp,
															nil,
															{
																Boxes = _T,
																BoxStyle = "Corner",
																HealthBar = _F,
																Tracers = _F,
																HeadDot = _F,
																TextSize = cb,
																Font = cc,
															}
														)
													else
														b1("Portals", ck, cn, "_KH_PX_PT", ce, cp, _F, _T, cd)
													end
												end
											end
										end
									end
								end
								for ci, cj in _pr(bQ.Drawings.Portals) do
									if not cg[ci] then
										bW(cj)
										bQ.Drawings.Portals[ci] = nil
									end
								end
							else
								bS.clearDrawingBucket("Portals")
								bS.clearInstanceBucket("Portals")
							end
							local ce = bR.readFlag("PXBodyESP", _F)
							local cg = bR.readFlag("PXItemDropESP", _F)
							if ce or cg then
								local ci = {}
								local cj = _tn(bR.readFlag("PXNearbyRange", 350)) or 350
								local ck = _tn(bR.readFlag("PXObjESPMaxDist", 4000)) or 4000
								if ce then
									for _, fn in _ip({ "Effects", "Bodies", "Corpses" }) do
										local f = workspace:FindFirstChild(fn)
										if f then
											for _, cm in _ip(f:GetChildren()) do
												if cm:IsA("Model") and not cm:FindFirstChild("IllynHsnos") then
													local cn = (fn ~= "Effects")
														or (_sfi(_slw(cm.Name), "hollow", 1, _T) ~= nil)
														or (_sfi(_slw(cm.Name), "corpse", 1, _T) ~= nil)
													if cn then
														local co = cm.PrimaryPart
															or cm:FindFirstChildWhichIsA("BasePart", _T)
														if co then
															local d = b5 and (co.Position - b5.Position).Magnitude or 0
															if d <= cj then
																ci[cm] = _T
																local cp =
																	bR.readFlag("PXBodyESPColor", _cr(255, 170, 60))
																local cq = _sf("Hollow Body %.0fm", d)
																if b6 then
																	b0(
																		bY("Objects", cm),
																		b4,
																		cm,
																		co,
																		cp,
																		cq,
																		nil,
																		{
																			Boxes = _T,
																			BoxStyle = "Corner",
																			TextSize = cb,
																			Font = cc,
																		}
																	)
																else
																	b1(
																		"Objects",
																		cm,
																		co,
																		"_KH_PX_BD",
																		cp,
																		cq,
																		_F,
																		_T,
																		cd
																	)
																end
															end
														end
													end
												end
											end
										end
									end
								end
								if cg then
									for _, fn in _ip({ "Drops", "Items", "Orbs", "RewardBoxes", "Chests" }) do
										local f = workspace:FindFirstChild(fn)
										if f then
											for _, cm in _ip(f:GetChildren()) do
												local cn = cm:IsA("BasePart") and cm
													or cm:FindFirstChildWhichIsA("BasePart", _T)
												if cn then
													local d = b5 and (cn.Position - b5.Position).Magnitude or 0
													if d <= ck then
														ci[cm] = _T
														local co = bR.readFlag("PXItemDropESPColor", _cr(110, 245, 165))
														local _, cp, cq, cr = bS.inspectRewardBox(cm)
														if cq then
															co = _cr(255, 85, 220)
														elseif cp then
															co = _cr(255, 200, 60)
														end
														local cs = _sf("%s %.0fm", cr or cm.Name, d)
														if b6 then
															b0(
																bY("Objects", cm),
																b4,
																cm,
																cn,
																co,
																cs,
																nil,
																{ Boxes = _T, BoxStyle = "Full", TextSize = cb, Font = cc }
															)
														else
															b1("Objects", cm, cn, "_KH_PX_DR", co, cs, _F, _T, cd)
														end
													end
												end
											end
										end
									end
								end
								for cm, cn in _pr(bQ.Drawings.Objects) do
									if not ci[cm] then
										bW(cn)
										bQ.Drawings.Objects[cm] = nil
									end
								end
							else
								bS.clearDrawingBucket("Objects")
								bS.clearInstanceBucket("Objects")
							end
						end
					end
					do
						local bS = {}
						bP.World = bS
						function bS.toggleCosmeticKeyword(bT, bU)
							local bV = bR.getCharacter()
							if not bV then
								return
							end
							for _, bW in _ip(bV:GetDescendants()) do
								local ln = _slw(bW.Name)
								local bX = _F
								for _, kw in _ip(bT) do
									if _sfi(ln, kw, 1, _T) then
										bX = _T
										break
									end
								end
								if bX then
									if bW:IsA("BasePart") or bW:IsA("Decal") then
										if bU then
											if bQ.Caches.Cosmetics[bW] == nil then
												bQ.Caches.Cosmetics[bW] = bW.Transparency
											end
											bW.Transparency = 1
										elseif bQ.Caches.Cosmetics[bW] ~= nil then
											bW.Transparency = bQ.Caches.Cosmetics[bW]
											bQ.Caches.Cosmetics[bW] = nil
										end
									elseif bW:IsA("ParticleEmitter") or bW:IsA("Beam") or bW:IsA("Trail") then
										if bU then
											if bQ.Caches.Cosmetics[bW] == nil then
												bQ.Caches.Cosmetics[bW] = bW.Enabled
											end
											bW.Enabled = _F
										elseif bQ.Caches.Cosmetics[bW] ~= nil then
											bW.Enabled = bQ.Caches.Cosmetics[bW]
											bQ.Caches.Cosmetics[bW] = nil
										end
									end
								end
							end
						end
						function bS.applyAllCosmetics()
							bS.toggleCosmeticKeyword(
								{ "wing", "feather", "vollstandig" },
								bR.readFlag("PXNoQuincyWings", _F)
							)
							bS.toggleCosmeticKeyword({ "mask", "hollowmask", "visored" }, bR.readFlag("PXNoMask", _F))
							bS.toggleCosmeticKeyword({ "halo", "seraph", "crown" }, bR.readFlag("PXNoHalo", _F))
							bS.toggleCosmeticKeyword({ "heart" }, bR.readFlag("PXNoHeart", _F))
							bS.toggleCosmeticKeyword({ "glacier" }, bR.readFlag("PXNoGlacierBlades", _F))
							if bR.readFlag("PXHeadlessLook", _F) and bO.Movement then
								bO.Movement.applyHeadlessLook(_T)
							end
						end
						function bS.restoreCosmetics()
							for bT, bU in _pr(bQ.Caches.Cosmetics) do
								if _tf(bT) == "Instance" and bT.Parent then
									_pc(function()
										if bT:IsA("BasePart") or bT:IsA("Decal") then
											bT.Transparency = bU
										elseif bT:IsA("ParticleEmitter") or bT:IsA("Beam") or bT:IsA("Trail") then
											bT.Enabled = bU
										end
									end)
								end
							end
							table.clear(bQ.Caches.Cosmetics)
							if bO.Movement then
								bO.Movement.applyHeadlessLook(_F)
							end
						end
						function bS.setStormsHidden(bT)
							if bT then
								for _, bU in _ip({ "Snowstorms", "Sandstorms", "Weather" }) do
									local bV = workspace:FindFirstChild(bU)
									if bV then
										for _, bW in _ip(bV:GetDescendants()) do
											if bW:IsA("BasePart") then
												if bQ.Caches.Storms[bW] == nil then
													bQ.Caches.Storms[bW] = bW.Transparency
													_pc(bW.SetAttribute, bW, "_ztrans", bW.Transparency)
												end
												bW.Transparency = 1
											elseif bW:IsA("ParticleEmitter") or bW:IsA("Beam") or bW:IsA("Trail") then
												if bQ.Caches.Storms[bW] == nil then
													bQ.Caches.Storms[bW] = bW.Enabled
												end
												bW.Enabled = _F
											end
										end
									end
								end
							else
								for bU, bV in _pr(bQ.Caches.Storms) do
									if _tf(bU) == "Instance" and bU.Parent then
										_pc(function()
											if bU:IsA("BasePart") then
												bU.Transparency = bV
												bU:SetAttribute("_ztrans", nil)
											elseif bU:IsA("ParticleEmitter") or bU:IsA("Beam") or bU:IsA("Trail") then
												bU.Enabled = bV
											end
										end)
									end
								end
								table.clear(bQ.Caches.Storms)
							end
						end
						function bS.setFpsOptimizer(bT)
							if bT then
								for _, bU in _ip(workspace:GetDescendants()) do
									if bU:IsA("Texture") or bU:IsA("Decal") then
										if bQ.Caches.Potato[bU] == nil then
											bQ.Caches.Potato[bU] = bU.Transparency
										end
										bU.Transparency = 1
									elseif bU:IsA("BasePart") then
										if bQ.Caches.Potato[bU] == nil then
											bQ.Caches.Potato[bU] = bU.Material
										end
										bU.Material = Enum.Material.SmoothPlastic
									end
								end
								if bG then
									bG.GlobalShadows = _F
								end
							else
								for bU, bV in _pr(bQ.Caches.Potato) do
									if _tf(bU) == "Instance" and bU.Parent then
										_pc(function()
											if bU:IsA("Texture") or bU:IsA("Decal") then
												bU.Transparency = bV
											elseif bU:IsA("BasePart") then
												bU.Material = bV
											end
										end)
									end
								end
								table.clear(bQ.Caches.Potato)
							end
						end
						function bS.set3dRenderingDisabled(bT)
							if bD and type(bD.Set3dRenderingEnabled) == "function" then
								_pc(bD.Set3dRenderingEnabled, bD, not bT)
							end
						end
						function bS.applyFpsCap(bT, bU)
							local bV = bR.resolveExec("setfpscap")
							if type(bV) == "function" then
								_pc(bV, bT and (_tn(bU) or 144) or 0)
							end
						end
						function bS.restoreStreamerNames()
							for bT, bU in _pr(bQ.Caches.StreamerText) do
								if _tf(bT) == "Instance" and bT.Parent then
									_pc(function()
										bT.Text = bU
									end)
								end
							end
							table.clear(bQ.Caches.StreamerText)
						end
						function bS.stepStreamerMode()
							if not bR.readFlag("PXStreamerMode", _F) then
								if next(bQ.Caches.StreamerText) ~= nil then
									bS.restoreStreamerNames()
								end
								return
							end
							if not bN then
								return
							end
							local bT = bR.trim(bR.readFlag("PXStreamerAlias", "ZeroPlayer"))
							if #bT == 0 then
								bT = "ZeroPlayer"
							end
							local bU = bN.Name
							local bV = bN.DisplayName
							local function bW(bX)
								if not (bX:IsA("TextLabel") or bX:IsA("TextButton")) then
									return
								end
								local bY, bZ = _pc(function()
									return bX.Text
								end)
								if not bY or type(bZ) ~= "string" or #bZ == 0 then
									return
								end
								local b0 = _sfi(bZ, bU, 1, _T) ~= nil
								local b1 = (#bV > 0 and bV ~= bU) and (_sfi(bZ, bV, 1, _T) ~= nil)
								if b0 or b1 then
									if bQ.Caches.StreamerText[bX] == nil then
										bQ.Caches.StreamerText[bX] = bZ
									end
									local b2 = bZ
									if b0 then
										b2 = b2:gsub(bU:gsub("(%W)", "%%%1"), bT)
									end
									if b1 then
										b2 = b2:gsub(bV:gsub("(%W)", "%%%1"), bT)
									end
									_pc(function()
										bX.Text = b2
									end)
								end
							end
							local pg = bN:FindFirstChild("PlayerGui")
							if pg then
								for _, bX in _ip(pg:GetDescendants()) do
									bW(bX)
								end
							end
							local bX = bR.getCharacter()
							if bX then
								for _, bY in _ip(bX:GetDescendants()) do
									bW(bY)
								end
							end
							if bR.CoreGui then
								_pc(function()
									local pl = bR.CoreGui:FindFirstChild("PlayerList")
									if pl then
										for _, bY in _ip(pl:GetDescendants()) do
											bW(bY)
										end
									end
								end)
							end
						end
						if bN and bN.CharacterAdded then
							bR.trackConn(
								"CosmeticRespawn",
								bN.CharacterAdded:Connect(function()
									_tkw(0.6)
									if not bR.isUnloaded() then
										bS.applyAllCosmetics()
									end
								end)
							)
						end
					end
					do
						local bS = {}
						bP.Utility = bS
						local bT = {
							"admin",
							"moderator",
							"mod",
							"staff",
							"developer",
							"dev",
							"owner",
							"creator",
							"manager",
							"contributor",
							"tester",
							"supervisor",
							"head",
							"trial",
							"gamemaster",
							"gm",
						}
						local bU = {
							"PeroxideHalloween",
							"Halloween2025",
							"SpookyPeroxide",
							"350kLikes",
							"360kLikes",
							"370kLikes",
							"380kLikes",
							"400kLikes",
							"UpdateSoon",
							"ApologiesForShutdown",
							"SorryForMaintenance",
							"DataResetFix",
						}
						function bS.sendWebhook(bV, bW, bX, bY)
							if not bR.readFlag("PXWebhookEnabled", _F) then
								return _F
							end
							local bZ = bR.trim(bR.readFlag("PXWebhookUrl", ""))
							if #bZ < 20 or not _sfi(bZ, "discord", 1, _T) then
								return _F
							end
							local b0 = os.clock()
							if (b0 - bQ.Webhook.LastSentAt) < 2.5 then
								return _F
							end
							bQ.Webhook.LastSentAt = b0
							local b1 = {
								username = "Katalyst • Peroxide",
								embeds = {
									{
										title = _ts(bV or "Peroxide Alert"),
										description = _ts(bW or ""),
										color = bX or 3447003,
										fields = bY
											or {
												{ name = "Player", value = bN and bN.Name or "Unknown", inline = _T },
												{ name = "PlaceId", value = _ts(game.PlaceId), inline = _T },
												{ name = "JobId", value = _ts(game.JobId), inline = _F },
											},
										timestamp = DateTime and DateTime.now and DateTime.now():ToIsoDate() or nil,
									},
								},
							}
							local b2, b3 = _pc(bI.JSONEncode, bI, b1)
							if not b2 then
								return _F
							end
							local b4 = bR.httpRequest({
								Url = bZ,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = b3,
							})
							return b4
						end
						function bS.checkPlayerStaff(bV)
							if _tf(bV) ~= "Instance" or not bV:IsA("Player") then
								return _F, nil
							end
							local bW = bV.UserId
							if bQ.Caches.StaffUsers[bW] ~= nil then
								local bX = bQ.Caches.StaffUsers[bW]
								return bX.isStaff, bX.reason
							end
							local bX = _F
							local bY = nil
							if game.CreatorType == Enum.CreatorType.User and bW == game.CreatorId then
								bX = _T
								bY = "Game Creator"
							elseif game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								local bZ, b0 = _pc(bV.GetRankInGroup, bV, game.CreatorId)
								local b1, b2 = _pc(bV.GetRoleInGroup, bV, game.CreatorId)
								if bZ and type(b0) == "number" and b0 >= 100 then
									bX = _T
									bY = _sf("Group Rank %d (%s)", b0, _ts(b2 or "Staff"))
								elseif b1 and type(b2) == "string" then
									local lr = _slw(b2)
									for _, kw in _ip(bT) do
										if _sfi(lr, kw, 1, _T) then
											bX = _T
											bY = "Group Role: " .. b2
											break
										end
									end
								end
							end
							if not bX then
								for _, bZ in _ip({ "Staff", "Admin", "Moderator", "Developer", "Rank" }) do
									local av = bV:GetAttribute(bZ)
									if av == _T or (type(av) == "string" and #av > 0) then
										bX = _T
										bY = "Attribute " .. bZ .. "=" .. _ts(av)
										break
									end
								end
							end
							bQ.Caches.StaffUsers[bW] = { isStaff = bX, reason = bY }
							return bX, bY
						end
						function bS.scanServerStaff(bV)
							local bW = {}
							for _, bX in _ip(bB:GetPlayers()) do
								if bX ~= bN or bV then
									local bY, bZ = bS.checkPlayerStaff(bX)
									if bY then
										_tin(bW, { player = bX, reason = bZ })
										if not bQ.Caches.StaffAlerted[bX] or bV then
											bQ.Caches.StaffAlerted[bX] = _T
											local b0 = _sf("%s (%s)", bX.Name, _ts(bZ or "Staff"))
											bR.notify("STAFF DETECTED", b0, 7)
											if bR.readFlag("PXWebhookStaff", _T) then
												_tks(function()
													bS.sendWebhook("Staff Detected in Server", b0, 15158332)
												end)
											end
											local b1 = bR.readFlag("PXStaffAction", "Notify Only")
											if b1 == "Auto Server Hop" then
												_tks(bS.hopServer, bR.readFlag("HopTo", "Random"))
											elseif b1 == "Auto Leave" and bN then
												_pc(bN.Kick, bN, "Katalyst: Staff detected (" .. bX.Name .. ")")
											end
										end
									end
								end
							end
							if bV and #bW == 0 then
								bR.notify("Staff Checker", "No staff members detected in this server", 3)
							end
							return bW
						end
						function bS.appendChatLine(bV)
							if type(bV) ~= "string" or #bV == 0 then
								return
							end
							local bW = os.date("%H:%M:%S")
							local bX = _sf("[%s] %s", bW, bV)
							_tin(bQ.Chat.Lines, bX)
							if #bQ.Chat.Lines > 80 then
								_trm(bQ.Chat.Lines, 1)
							end
							if bQ.Chat.Scroll and bQ.Chat.Scroll.Parent then
								local bY = _iw("TextLabel")
								bY.BackgroundTransparency = 1
								bY.Size = _un(1, -6, 0, 16)
								bY.AutomaticSize = Enum.AutomaticSize.Y
								bY.Font = Enum.Font.RobotoMono
								bY.TextSize = 12
								bY.TextXAlignment = Enum.TextXAlignment.Left
								bY.TextWrapped = _T
								bY.TextColor3 = _sfi(bV, "[Join]", 1, _T) and _cr(130, 235, 160)
									or (_sfi(bV, "[Leave]", 1, _T) and _cr(255, 145, 130) or _cr(230, 235, 245))
								bY.Text = bX
								bY.Parent = bQ.Chat.Scroll
								local bZ = bQ.Chat.Scroll:GetChildren()
								if #bZ > 85 then
									for _, b0 in _ip(bZ) do
										if b0:IsA("TextLabel") then
											b0:Destroy()
											break
										end
									end
								end
								task.defer(function()
									if bQ.Chat.Scroll and bQ.Chat.Scroll.Parent then
										bQ.Chat.Scroll.CanvasPosition =
											_v2(0, _mx(0, bQ.Chat.Scroll.AbsoluteCanvasSize.Y))
									end
								end)
							end
						end
						function bS.destroyChatGui()
							bR.clearConn("ChatLoggerTCS")
							bR.clearConn("ChatLoggerLegacy")
							if bQ.Chat.Gui then
								_pc(function()
									bQ.Chat.Gui:Destroy()
								end)
							end
							bQ.Chat.Gui = nil
							bQ.Chat.MainFrame = nil
							bQ.Chat.Scroll = nil
						end
						function bS.setChatLoggerGui(bV)
							if not bV then
								bS.destroyChatGui()
								return
							end
							if not bQ.Chat.Gui or not bQ.Chat.Gui.Parent then
								local bW = bR.resolveExec("gethui")
								local bX = (type(bW) == "function" and bW()) or bR.CoreGui
								if not bX then
									return
								end
								local bY = _iw("ScreenGui")
								bY.Name = "_KH_PeroxideChatLog_Ext"
								bY.ResetOnSpawn = _F
								bY.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
								bY.Parent = bX
								local bZ = _iw("Frame")
								bZ.Size = _uo(420, 240)
								bZ.Position = _un(0, 18, 1, -260)
								bZ.BackgroundColor3 = _cr(16, 17, 22)
								bZ.BackgroundTransparency = 0.12
								bZ.BorderSizePixel = 0
								bZ.Parent = bY
								_iw("UICorner", bZ).CornerRadius = UDim.new(0, 8)
								local b0 = _iw("UIStroke", bZ)
								b0.Color = _cr(65, 75, 95)
								b0.Thickness = 1
								local b1 = _iw("Frame")
								b1.Size = _un(1, 0, 0, 28)
								b1.BackgroundColor3 = _cr(24, 26, 34)
								b1.BorderSizePixel = 0
								b1.Parent = bZ
								_iw("UICorner", b1).CornerRadius = UDim.new(0, 8)
								local b2 = _iw("TextLabel")
								b2.Size = _un(1, -180, 1, 0)
								b2.Position = _uo(10, 0)
								b2.BackgroundTransparency = 1
								b2.Font = Enum.Font.GothamBold
								b2.TextSize = 12
								b2.TextXAlignment = Enum.TextXAlignment.Left
								b2.TextColor3 = _cr(235, 240, 250)
								b2.Text = "Katalyst • Chat & Event Logger"
								b2.Parent = b1
								local function b3(b4, b5, fn)
									local b6 = _iw("TextButton")
									b6.Size = _uo(50, 20)
									b6.Position = _un(1, b5, 0, 4)
									b6.BackgroundColor3 = _cr(40, 44, 58)
									b6.TextColor3 = _cr(230, 235, 245)
									b6.Font = Enum.Font.GothamMedium
									b6.TextSize = 11
									b6.Text = b4
									b6.Parent = b1
									_iw("UICorner", b6).CornerRadius = UDim.new(0, 4)
									b6.MouseButton1Click:Connect(fn)
									return b6
								end
								b3("Clear", -168, function()
									table.clear(bQ.Chat.Lines)
									if bQ.Chat.Scroll then
										for _, b4 in _ip(bQ.Chat.Scroll:GetChildren()) do
											if b4:IsA("TextLabel") then
												b4:Destroy()
											end
										end
									end
								end)
								b3("Copy", -112, function()
									local b4 = bR.resolveExec("setclipboard")
									if type(b4) == "function" then
										_pc(b4, _tcc(bQ.Chat.Lines, "\n"))
										bR.notify("Chat Logger", "Copied chat logs to clipboard", 2)
									end
								end)
								b3("Save", -56, function()
									local b4 = _tcc(bQ.Chat.Lines, "\n") .. "\n"
									if bS.saveChatLogsToFile(b4) then
										bR.notify("Chat Logger", "Saved to KatalystHub/Peroxide/chatlogs.txt", 3)
									end
								end)
								local b4 = _iw("ScrollingFrame")
								b4.Size = _un(1, -12, 1, -36)
								b4.Position = _uo(6, 32)
								b4.BackgroundTransparency = 1
								b4.BorderSizePixel = 0
								b4.ScrollBarThickness = 4
								b4.AutomaticCanvasSize = Enum.AutomaticSize.Y
								b4.CanvasSize = _un(0, 0, 0, 0)
								b4.Parent = bZ
								local b5 = _iw("UIListLayout")
								b5.Padding = UDim.new(0, 3)
								b5.SortOrder = Enum.SortOrder.LayoutOrder
								b5.Parent = b4
								b1.InputBegan:Connect(function(b6)
									if b6.UserInputType == Enum.UserInputType.MouseButton1 then
										bQ.Chat.Dragging = _T
										bQ.Chat.DragStart = b6.Position
										bQ.Chat.StartPos = bZ.Position
									end
								end)
								b1.InputEnded:Connect(function(b6)
									if b6.UserInputType == Enum.UserInputType.MouseButton1 then
										bQ.Chat.Dragging = _F
									end
								end)
								if bE then
									bR.trackConn(
										"ChatDragMove",
										bE.InputChanged:Connect(function(b6)
											if
												bQ.Chat.Dragging
												and b6.UserInputType == Enum.UserInputType.MouseMovement
												and bQ.Chat.DragStart
												and bQ.Chat.StartPos
											then
												local b7 = b6.Position - bQ.Chat.DragStart
												bZ.Position = _un(
													bQ.Chat.StartPos.X.Scale,
													bQ.Chat.StartPos.X.Offset + b7.X,
													bQ.Chat.StartPos.Y.Scale,
													bQ.Chat.StartPos.Y.Offset + b7.Y
												)
											end
										end)
									)
								end
								bQ.Chat.Gui = bY
								bQ.Chat.MainFrame = bZ
								bQ.Chat.Scroll = b4
								for _, b6 in _ip(bQ.Chat.Lines) do
									local b7 = _iw("TextLabel")
									b7.BackgroundTransparency = 1
									b7.Size = _un(1, -6, 0, 16)
									b7.AutomaticSize = Enum.AutomaticSize.Y
									b7.Font = Enum.Font.RobotoMono
									b7.TextSize = 12
									b7.TextXAlignment = Enum.TextXAlignment.Left
									b7.TextWrapped = _T
									b7.TextColor3 = _cr(230, 235, 245)
									b7.Text = b6
									b7.Parent = b4
								end
							end
							if bM and bM.MessageReceived then
								bR.trackConn(
									"ChatLoggerTCS",
									bM.MessageReceived:Connect(function(bW)
										local bX = "System"
										if bW.TextSource then
											local p = bB:GetPlayerByUserId(bW.TextSource.UserId)
											bX = p and p.Name or _ts(bW.TextSource.UserId)
										end
										if bX == (bN and bN.Name) and bR.readFlag("PXStreamerMode", _F) then
											bX = _ts(bR.readFlag("PXStreamerAlias", "ZeroPlayer"))
										end
										bS.appendChatLine(_sf("[%s]: %s", bX, _ts(bW.Text or "")))
									end)
								)
							end
						end
						function bS.saveChatLogsToFile(bV)
							return bR.appendFileSafe(
								"KatalystHub/Peroxide/chatlogs.txt",
								_ts(bV or "") .. " | " .. _ts(os.date()) .. "\n"
							)
						end
						function bS.getKnownCodes()
							return bU
						end
						function bS.redeemCode(bV)
							local bW = bR.trim(bV)
							if #bW == 0 then
								bR.notify("Codes", "Enter a code first", 3)
								return _F
							end
							local bX = _F
							for _, bY in _ip({ "RedeemCode", "Redeem", "Code", "Codes", "PromoCode", "UseCode" }) do
								local bZ = bC and (bC:FindFirstChild("Remotes") or bC:FindFirstChild("Events"))
								local b0 = (bZ and bZ:FindFirstChild(bY, _T)) or (bC and bC:FindFirstChild(bY, _T))
								if b0 then
									if b0:IsA("RemoteEvent") then
										_pc(b0.FireServer, b0, bW)
										bX = _T
									elseif b0:IsA("RemoteFunction") then
										_pc(b0.InvokeServer, b0, bW)
										bX = _T
									end
								end
							end
							if bX then
								bR.notify("Codes", "Submitted code: " .. bW, 2)
							else
								bR.notify("Codes", "Code remote not found in this place", 3)
							end
							return bX
						end
						function bS.redeemAllKnownCodes()
							if bS.CodeBusy then
								return
							end
							bS.CodeBusy = _T
							_tks(function()
								bR.notify("Codes", "Redeeming " .. _ts(#bU) .. " known codes...", 3)
								for _, bV in _ip(bU) do
									if bR.isUnloaded() then
										break
									end
									bS.redeemCode(bV)
									_tkw(0.65)
								end
								bS.CodeBusy = _F
								bR.notify("Codes", "Finished redeeming code list", 3)
							end)
						end
						function bS.fetchPublicServers(bV, bW)
							local bX = (bV == "Asc") and "Asc" or "Desc"
							local bY = _tn(bW) or 1
							local bZ = ""
							local b0 = {}
							for _ = 1, bY do
								local b1 = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100%s",
									game.PlaceId,
									bX,
									bZ
								)
								local ok, b2 = bR.httpRequest({ Url = b1, Method = "GET" })
								if not ok or type(b2) ~= "table" or type(b2.Body) ~= "string" then
									break
								end
								local b3, b4 = _pc(bI.JSONDecode, bI, b2.Body)
								if not b3 or type(b4) ~= "table" or type(b4.data) ~= "table" then
									break
								end
								for _, b5 in _ip(b4.data) do
									if type(b5) == "table" and b5.id then
										_tin(b0, b5)
									end
								end
								if type(b4.nextPageCursor) == "string" and #b4.nextPageCursor > 0 then
									bZ = "&cursor=" .. b4.nextPageCursor
								else
									break
								end
							end
							return b0
						end
						function bS.hopServer(bV)
							local bW = (bV == "Smallest") and "Asc" or "Desc"
							local bX = bS.fetchPublicServers(bW, 2)
							local bY = {}
							for _, bZ in _ip(bX) do
								if bZ.id ~= game.JobId and (bZ.playing or 0) < (bZ.maxPlayers or 100) then
									_tin(bY, bZ)
								end
							end
							if #bY == 0 then
								bR.notify("Server Hop", "No other server found", 4)
								return _F
							end
							local bZ = bY[1]
							if bV == "Random" then
								bZ = bY[math.random(1, #bY)]
							elseif bV == "Lowest Ping" then
								table.sort(bY, function(a, b)
									return (a.ping or 9999) < (b.ping or 9999)
								end)
								bZ = bY[1]
							elseif bV == "Smallest" then
								table.sort(bY, function(a, b)
									return (a.playing or 0) < (b.playing or 0)
								end)
								bZ = bY[1]
							elseif bV == "Fullest" then
								table.sort(bY, function(a, b)
									return (a.playing or 0) > (b.playing or 0)
								end)
								bZ = bY[1]
							end
							bR.notify(
								"Server Hop",
								_sf("Hopping to server (%d/%d players)", bZ.playing or 0, bZ.maxPlayers or 0),
								3
							)
							bH:TeleportToPlaceInstance(game.PlaceId, bZ.id, bN)
							return _T
						end
						function bS.joinServerFromText(bV)
							local bW = _ts(bV or "")
							local bX = _smt(bW, "gameInstanceId=([%x%-]+)") or _smt(bW, "^%s*([%x%-]+)%s*$")
							local bY = _tn(_smt(bW, "placeId=(%d+)")) or game.PlaceId
							if not bX or #bX < 8 then
								bR.notify("Server Join", "Invalid server link or Job ID", 3)
								return _F
							end
							bR.notify("Server Join", "Teleporting to " .. bX, 3)
							bH:TeleportToPlaceInstance(bY, bX, bN)
							return _T
						end
						function bS.setupQueueOnTeleport(bV)
							local bW = bR.resolveExec("queue_on_teleport") or bR.resolveExec("queueonteleport")
							if type(bW) ~= "function" then
								if bV then
									bR.notify("Queue On Teleport", "Executor has no queue_on_teleport API", 3)
								end
								return _F
							end
							if bV then
								bR.writeFileSafe("KatalystHub/Peroxide/hop_resume_at.txt", _ts(os.time()))
								bR.notify("Queue On Teleport", "Teleport resume marker armed", 3)
							end
							return _T
						end
						bR.trackConn(
							"JoinLoggerAdded",
							bB.PlayerAdded:Connect(function(bV)
								if bR.isUnloaded() then
									return
								end
								if bR.readFlag("PXJoinLeaveLogger", _F) then
									local bW = _sf("[Join] %s (Age: %dd)", bV.Name, _tn(bV.AccountAge) or 0)
									bS.appendChatLine(bW)
									bR.notify("Join Logger", bW, 3)
								end
								if bR.readFlag("PXStaffCheck", _F) then
									_tkd(0.5, function()
										if not bR.isUnloaded() and bV.Parent == bB then
											bS.scanServerStaff(_F)
										end
									end)
								end
							end)
						)
						bR.trackConn(
							"JoinLoggerRemoved",
							bB.PlayerRemoving:Connect(function(bV)
								if bR.isUnloaded() then
									return
								end
								if bR.readFlag("PXJoinLeaveLogger", _F) then
									local bW = _sf("[Leave] %s", bV.Name)
									bS.appendChatLine(bW)
								end
								bQ.Caches.StaffAlerted[bV] = nil
							end)
						)
						function bS.stepWebhookWatchers()
							if not bR.readFlag("PXWebhookEnabled", _F) then
								return
							end
							if bR.readFlag("PXWebhookLowHp", _F) then
								local bV = bR.getHumanoid()
								if bV and bV.Health > 0 then
									local bW = (bV.Health / _mx(1, bV.MaxHealth)) * 100
									local bX = _tn(bR.readFlag("PXWebhookLowHpThreshold", 25)) or 25
									if bW <= bX and not bQ.Webhook.LowHpAlerted then
										bQ.Webhook.LowHpAlerted = _T
										_tks(function()
											bS.sendWebhook(
												"Low Health Alert",
												_sf(
													"HP dropped to %.0f%% (%d/%d)",
													bW,
													_mf(bV.Health),
													_mf(bV.MaxHealth)
												),
												15105570
											)
										end)
									elseif bW >= (bX + 15) then
										bQ.Webhook.LowHpAlerted = _F
									end
								end
							end
							if bR.readFlag("PXWebhookBoss", _T) then
								local bV = workspace:FindFirstChild("Live")
								if bV then
									local bW = bz.WorldBosses or {}
									for _, bX in _ip(bV:GetChildren()) do
										if bX:IsA("Model") and not bQ.Caches.BossAlerted[bX] then
											local bY = bR.getHumanoid(bX)
											if bY and bY.Health > 0 then
												local ln = _slw(bX.Name)
												for _, bn in _ip(bW) do
													if _sfi(ln, _slw(bn), 1, _T) then
														bQ.Caches.BossAlerted[bX] = _T
														_tks(function()
															bS.sendWebhook(
																"World Boss Spawned",
																"Detected **" .. bn .. "** in server!",
																15844367
															)
														end)
														break
													end
												end
											end
										end
									end
								end
							end
							if bR.readFlag("PXWebhookChest", _F) then
								local bV = workspace:FindFirstChild("Effects")
								if bV and bP.ESP then
									for _, bW in _ip(bV:GetChildren()) do
										if _ssb(bW.Name, 1, 10) == "RewardBox_" and not bQ.Caches.ChestAlerted[bW] then
											local _, bX, bY, bZ = bP.ESP.inspectRewardBox(bW)
											if bY or bX then
												bQ.Caches.ChestAlerted[bW] = _T
												local b0 = bY and "Godly" or "Legendary"
												_tks(function()
													bS.sendWebhook(
														b0 .. " Chest Detected",
														_sf("RewardBox contains **%s**", _ts(bZ or b0)),
														bY and 10181046 or 15844367
													)
												end)
											end
										end
									end
								end
							end
						end
					end
					do
						local bS = bu.Movement
						if bS and type(bS.AddGroupbox) == "function" then
							local bT = bS:AddGroupbox("Movement Extensions", "zap")
							if bT then
								if bR.canRegisterFlag("PXMoveSpeedMode") then
									bT:AddDropdown("PXMoveSpeedMode", {
										Text = "Speed Mode",
										Description = "How Walkspeed applies movement",
										Values = { "Humanoid + CFrame", "Humanoid Only", "CFrame Only" },
										Default = "Humanoid + CFrame",
										Callback = function(v)
											bw.PXMoveSpeedMode = v
										end,
									})
								end
								if bR.canRegisterFlag("PXFlyMode") then
									bT:AddDropdown("PXFlyMode", {
										Text = "Fly Mode",
										Description = "CFrame Smooth avoids gravity drift",
										Values = { "CFrame (Smooth)", "BodyVelocity" },
										Default = "CFrame (Smooth)",
										Callback = function(v)
											bw.PXFlyMode = v
										end,
									})
								end
								if bR.canRegisterFlag("PXJumpPowerEnabled") then
									bT:AddToggle("PXJumpPowerEnabled", {
										Text = "Custom Jump Power",
										Description = "Raises your jump height",
										Default = _F,
										Callback = function(v)
											bw.PXJumpPowerEnabled = v
										end,
									})
								end
								if bR.canRegisterFlag("PXJumpPowerValue") then
									bT:AddSlider("PXJumpPowerValue", {
										Text = "Jump Power",
										Default = 65,
										Min = 50,
										Max = 200,
										Decimals = 0,
										Callback = function(v)
											bw.PXJumpPowerValue = _tn(v) or 65
										end,
									})
								end
								if bR.canRegisterFlag("PXNoFallDamage") then
									bT:AddToggle("PXNoFallDamage", {
										Text = "No Fall Velocity",
										Description = "Clamps downward fall velocity",
										Default = _F,
										Callback = function(v)
											bw.PXNoFallDamage = v
										end,
									})
								end
								if bR.canRegisterFlag("PXAirWalk") then
									bT:AddToggle("PXAirWalk", {
										Text = "Air Walk",
										Description = "Keeps an invisible platform under your feet (Ctrl to descend)",
										Default = _F,
										Callback = function(v)
											bw.PXAirWalk = v
											if not v then
												bO.Movement.destroyAirWalk()
											end
										end,
									})
								end
								if bR.canRegisterFlag("PXAntiRagdoll") then
									bT:AddToggle("PXAntiRagdoll", {
										Text = "Anti Ragdoll",
										Description = "Clears ragdoll and forced PlatformStand states",
										Default = _F,
										Callback = function(v)
											bw.PXAntiRagdoll = v
										end,
									})
								end
								if bR.canRegisterFlag("PXClickTeleport") then
									bT:AddToggle("PXClickTeleport", {
										Text = "Ctrl + Click Teleport",
										Description = "Hold Left Ctrl and click anywhere to teleport there",
										Default = _F,
										Callback = function(v)
											bw.PXClickTeleport = v
										end,
									})
								end
								if bR.canRegisterFlag("PXHeadlessLook") then
									bT:AddToggle("PXHeadlessLook", {
										Text = "Client Headless",
										Description = "Hides your head locally",
										Default = _F,
										Callback = function(v)
											bw.PXHeadlessLook = v
											bO.Movement.applyHeadlessLook(v)
										end,
									})
								end
							end
						end
						local bT = bu.Travel
						if bT and type(bT.AddGroupbox) == "function" then
							local bU = bT:AddGroupbox("Tween Travel & Landmarks", "map")
							if bU then
								if bR.canRegisterFlag("PXTweenTravelEnabled") then
									bU:AddToggle("PXTweenTravelEnabled", {
										Text = "Tween-Safe Travel",
										Description = "Tweens along an elevated arc instead of instant snap",
										Default = _T,
										Callback = function(v)
											bw.PXTweenTravelEnabled = v
										end,
									})
								end
								if bR.canRegisterFlag("PXTweenTravelSpeed") then
									bU:AddSlider("PXTweenTravelSpeed", {
										Text = "Travel Tween Speed",
										Default = 160,
										Min = 40,
										Max = 400,
										Decimals = 0,
										Callback = function(v)
											bw.PXTweenTravelSpeed = _tn(v) or 160
										end,
									})
								end
								if bR.canRegisterFlag("PXTweenArcHeight") then
									bU:AddSlider("PXTweenArcHeight", {
										Text = "Travel Arc Height",
										Default = 18,
										Min = 0,
										Max = 80,
										Decimals = 0,
										Callback = function(v)
											bw.PXTweenArcHeight = _tn(v) or 18
										end,
									})
								end
								if bR.canRegisterFlag("PXTravelLandmark") then
									bU:AddDropdown("PXTravelLandmark", {
										Text = "Realm Landmarks",
										Description = "Curated + workspace locations for "
											.. bO.Travel.getCurrentRealm(),
										Values = bO.Travel.buildLandmarkList(),
										Default = "-- None --",
										Callback = function(v)
											bw.PXTravelLandmark = v
										end,
									})
								end
								if bR.canRegisterButton("Move", "TeleportToLandmark") then
									bU:AddButton({
										Text = "Teleport to Landmark",
										Description = "Travels to the picked landmark",
										Callback = function()
											local bV = bO.Travel._LandmarkCache or {}
											local cf = bV[bR.readFlag("PXTravelLandmark", "-- None --")]
											if cf then
												_tks(bO.Travel.teleportToCFrame, cf + _vn(0, 3, 0))
											else
												bR.notify("Travel", "Pick a landmark or press Refresh Landmarks", 3)
											end
										end,
									})
								end
								if bR.canRegisterButton("Move", "RefreshLandmarks") then
									bU:AddButton({
										Text = "Refresh Landmarks",
										Callback = function()
											local bV = bO.Travel.buildLandmarkList()
											if
												br
												and br.Options
												and br.Options.PXTravelLandmark
												and br.Options.PXTravelLandmark.SetValues
											then
												br.Options.PXTravelLandmark:SetValues(bV)
											end
											bR.notify("Travel", "Loaded " .. _ts(#bV) .. " landmarks", 3)
										end,
									})
								end
								if bR.canRegisterButton("Move", "StepPortalNow") then
									bU:AddButton({
										Text = "Open & Step Into Portal",
										Description = "Opens Garganta/Senkaimon/Schatten and enters it",
										Callback = function()
											bO.Travel.openAndStepPortal(bR.readFlag("PXTravelWorld", "Karakura"))
										end,
									})
								end
							end
							local bV = bT:AddGroupbox("Attach & Waypoints", "anchor")
							if bV then
								if bR.canRegisterFlag("PXAttachPlayer") then
									bV:AddToggle("PXAttachPlayer", {
										Text = "Attach to Player",
										Description = "Locks onto the player picked above",
										Default = _F,
										Callback = function(v)
											bw.PXAttachPlayer = v
										end,
									})
								end
								if bR.canRegisterFlag("PXAttachMode") then
									bV:AddDropdown("PXAttachMode", {
										Text = "Attach Mode",
										Values = { "Behind", "Above", "Below", "Front", "Orbit" },
										Default = "Behind",
										Callback = function(v)
											bw.PXAttachMode = v
										end,
									})
								end
								if bR.canRegisterFlag("PXAttachDistance") then
									bV:AddSlider("PXAttachDistance", {
										Text = "Attach Distance",
										Default = 4.5,
										Min = 1.5,
										Max = 25,
										Decimals = 1,
										Callback = function(v)
											bw.PXAttachDistance = _tn(v) or 4.5
										end,
									})
								end
								if bR.canRegisterFlag("PXAttachOrbitSpeed") then
									bV:AddSlider("PXAttachOrbitSpeed", {
										Text = "Orbit Speed",
										Default = 2.0,
										Min = 0.5,
										Max = 8.0,
										Decimals = 1,
										Callback = function(v)
											bw.PXAttachOrbitSpeed = _tn(v) or 2.0
										end,
									})
								end
								if bR.canRegisterFlag("PXSpectateStopOnDeath") then
									bV:AddToggle("PXSpectateStopOnDeath", {
										Text = "Restore Cam on Target Death",
										Default = _T,
										Callback = function(v)
											bw.PXSpectateStopOnDeath = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWaypointName") then
									bV:AddInput("PXWaypointName", {
										Text = "Waypoint Name",
										Placeholder = "Spot 1",
										Default = "Spot 1",
										Callback = function(v)
											bw.PXWaypointName = v
										end,
									})
								end
								if bR.canRegisterFlag("PXSelectedWaypoint") then
									bV:AddDropdown("PXSelectedWaypoint", {
										Text = "Saved Waypoints",
										Values = bO.Travel.getWaypointNames(),
										Default = "-- None --",
										Callback = function(v)
											bw.PXSelectedWaypoint = v
										end,
									})
								end
								if bR.canRegisterButton("Move", "SaveWaypointBtn") then
									bV:AddButton({
										Text = "Save Current Spot",
										Callback = function()
											if bO.Travel.saveWaypoint(bR.readFlag("PXWaypointName", "Spot 1")) then
												local bW = bO.Travel.getWaypointNames()
												if
													br
													and br.Options
													and br.Options.PXSelectedWaypoint
													and br.Options.PXSelectedWaypoint.SetValues
												then
													br.Options.PXSelectedWaypoint:SetValues(bW)
												end
											end
										end,
									})
								end
								if bR.canRegisterButton("Move", "TpWaypointBtn") then
									bV:AddButton({
										Text = "Teleport to Waypoint",
										Callback = function()
											local bW = bR.readFlag("PXSelectedWaypoint", "-- None --")
											local wp = bQ.Caches.Waypoints[bW]
											if type(wp) == "table" and type(wp.cf) == "table" and #wp.cf >= 12 then
												if wp.place == game.PlaceId then
													_tks(bO.Travel.teleportToCFrame, _cf(table.unpack(wp.cf)))
												else
													bR.notify(
														"Waypoints",
														"Waypoint belongs to PlaceId " .. _ts(wp.place),
														3
													)
												end
											else
												bR.notify("Waypoints", "Pick a saved waypoint first", 3)
											end
										end,
									})
								end
							end
						end
						local bU = bu.Esp
						if bU and type(bU.AddGroupbox) == "function" then
							local bV = bU:AddGroupbox("Drawing & Extra Markers", "layers")
							if bV then
								if bR.canRegisterFlag("PXEspUseDrawing") then
									bV:AddToggle("PXEspUseDrawing", {
										Text = "2D Drawing Renderer",
										Description = "Uses Drawing API boxes, corners, tracers & healthbars",
										Default = _T,
										Callback = function(v)
											bw.PXEspUseDrawing = v
											if not v then
												bP.ESP.clearAll()
											end
										end,
									})
								end
								if bR.canRegisterFlag("PXEspBoxStyle") then
									bV:AddDropdown("PXEspBoxStyle", {
										Text = "Player Box Style",
										Values = { "Full", "Corner" },
										Default = "Full",
										Callback = function(v)
											bw.PXEspBoxStyle = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspHealthBar") then
									bV:AddToggle("PXEspHealthBar", {
										Text = "2D Health Bars",
										Default = _T,
										Callback = function(v)
											bw.PXEspHealthBar = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspTracers") then
									bV:AddToggle("PXEspTracers", {
										Text = "Player Tracers",
										Default = _F,
										Callback = function(v)
											bw.PXEspTracers = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspTracerOrigin") then
									bV:AddDropdown("PXEspTracerOrigin", {
										Text = "Tracer Origin",
										Values = { "Bottom", "Center", "Mouse" },
										Default = "Bottom",
										Callback = function(v)
											bw.PXEspTracerOrigin = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspHeadDot") then
									bV:AddToggle("PXEspHeadDot", {
										Text = "Head Dots",
										Default = _F,
										Callback = function(v)
											bw.PXEspHeadDot = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspChamsFillTrans") then
									bV:AddSlider("PXEspChamsFillTrans", {
										Text = "Chams Fill Transparency",
										Default = 0.55,
										Min = 0,
										Max = 1,
										Decimals = 2,
										Callback = function(v)
											bw.PXEspChamsFillTrans = _tn(v) or 0.55
										end,
									})
								end
								if bR.canRegisterFlag("PXEspFont") then
									bV:AddDropdown("PXEspFont", {
										Text = "ESP Font",
										Values = { "Monospace", "Plex", "System", "UI" },
										Default = "Monospace",
										Callback = function(v)
											bw.PXEspFont = v
										end,
									})
								end
								if bR.canRegisterFlag("PXEspTextSize") then
									bV:AddSlider("PXEspTextSize", {
										Text = "ESP Text Size",
										Default = 13,
										Min = 10,
										Max = 22,
										Decimals = 0,
										Callback = function(v)
											bw.PXEspTextSize = _tn(v) or 13
										end,
									})
								end
								if bR.canRegisterFlag("PXESPFreshDays") then
									bV:AddSlider("PXESPFreshDays", {
										Text = "Fresh Account Highlight (Days)",
										Description = "Highlights accounts younger than N days (0 = off)",
										Default = 0,
										Min = 0,
										Max = 90,
										Decimals = 0,
										Callback = function(v)
											bw.PXESPFreshDays = _tn(v) or 0
										end,
									})
								end
								if bR.canRegisterFlag("PXEspShowFreshOnly") then
									bV:AddToggle("PXEspShowFreshOnly", {
										Text = "Show Fresh Accounts Only",
										Default = _F,
										Callback = function(v)
											bw.PXEspShowFreshOnly = v
										end,
									})
								end
								if bR.canRegisterFlag("PXPortalESP") then
									bV:AddToggle("PXPortalESP", {
										Text = "Portals, TimeGate & Invasion ESP",
										Description = "Marks Garganta, Senkaimon, TimeGate, Vanguards & Invasion NPCs",
										Default = _F,
										Callback = function(v)
											bw.PXPortalESP = v
										end,
									})
								end
								if bR.canRegisterFlag("PXBodyESP") then
									bV:AddToggle("PXBodyESP", {
										Text = "Hollow Bodies ESP",
										Description = "Highlights edible Hollow corpses",
										Default = _F,
										Callback = function(v)
											bw.PXBodyESP = v
										end,
									})
								end
								if bR.canRegisterFlag("PXItemDropESP") then
									bV:AddToggle("PXItemDropESP", {
										Text = "Drops, Orbs & Chests ESP",
										Default = _F,
										Callback = function(v)
											bw.PXItemDropESP = v
										end,
									})
								end
							end
						end
						local bV = bu.World
						if bV and type(bV.AddGroupbox) == "function" then
							local bW = bV:AddGroupbox("World & Cosmetics Extensions", "eye-off")
							if bW then
								if bR.canRegisterFlag("PXNoMask") then
									bW:AddToggle("PXNoMask", {
										Text = "Hide Hollow / Visored Mask",
										Description = "Hides character mask accessories and meshes",
										Default = _F,
										Callback = function(v)
											bw.PXNoMask = v
											bP.World.toggleCosmeticKeyword({ "mask", "hollowmask", "visored" }, v)
										end,
									})
								end
								if bR.canRegisterFlag("PXNoHalo") then
									bW:AddToggle("PXNoHalo", {
										Text = "Hide Halo",
										Description = "Hides Vollstandig / Seraph halo parts",
										Default = _F,
										Callback = function(v)
											bw.PXNoHalo = v
											bP.World.toggleCosmeticKeyword({ "halo", "seraph", "crown" }, v)
										end,
									})
								end
								if bR.canRegisterFlag("PXHideStorms") then
									bW:AddToggle("PXHideStorms", {
										Text = "Auto Hide Storms",
										Description = "Keeps Snowstorms & Sandstorms hidden",
										Default = _F,
										Callback = function(v)
											bw.PXHideStorms = v
											bP.World.setStormsHidden(v)
										end,
									})
								end
								if bR.canRegisterFlag("PXFpsOptimizer") then
									bW:AddToggle("PXFpsOptimizer", {
										Text = "FPS Optimizer",
										Description = "Flattens textures/materials and disables shadows",
										Default = _F,
										Callback = function(v)
											bw.PXFpsOptimizer = v
											bP.World.setFpsOptimizer(v)
										end,
									})
								end
								if bR.canRegisterFlag("PXFpsCapEnabled") then
									bW:AddToggle("PXFpsCapEnabled", {
										Text = "FPS Cap",
										Default = _F,
										Callback = function(v)
											bw.PXFpsCapEnabled = v
											bP.World.applyFpsCap(v, bR.readFlag("PXFpsCapValue", 144))
										end,
									})
								end
								if bR.canRegisterFlag("PXFpsCapValue") then
									bW:AddSlider("PXFpsCapValue", {
										Text = "Max FPS",
										Default = 144,
										Min = 15,
										Max = 360,
										Decimals = 0,
										Callback = function(v)
											bw.PXFpsCapValue = _tn(v) or 144
											if bR.readFlag("PXFpsCapEnabled", _F) then
												bP.World.applyFpsCap(_T, bw.PXFpsCapValue)
											end
										end,
									})
								end
								if bR.canRegisterFlag("PXDisable3DRendering") then
									bW:AddToggle("PXDisable3DRendering", {
										Text = "Disable 3D Rendering",
										Description = "Saves GPU while AFK farming",
										Default = _F,
										Callback = function(v)
											bw.PXDisable3DRendering = v
											bP.World.set3dRenderingDisabled(v)
										end,
									})
								end
								if bR.canRegisterFlag("PXStreamerMode") then
									bW:AddToggle("PXStreamerMode", {
										Text = "Streamer Name Masking",
										Description = "Replaces your username across HUD, PlayerList & ChatLogger",
										Default = _F,
										Callback = function(v)
											bw.PXStreamerMode = v
											if not v then
												bP.World.restoreStreamerNames()
											end
										end,
									})
								end
								if bR.canRegisterFlag("PXStreamerAlias") then
									bW:AddInput("PXStreamerAlias", {
										Text = "Streamer Alias",
										Placeholder = "ZeroPlayer",
										Default = "ZeroPlayer",
										Callback = function(v)
											bw.PXStreamerAlias = v
										end,
									})
								end
							end
						end
						local bW = bu.Utility
						if bW and type(bW.AddGroupbox) == "function" then
							local bX = bW:AddGroupbox("Staff Checker & Chat Extensions", "shield-alert")
							if bX then
								if bR.canRegisterFlag("PXStaffCheck") then
									bX:AddToggle("PXStaffCheck", {
										Text = "Staff Checker",
										Description = "Alerts when a Peroxide staff/mod/dev is in server",
										Default = _F,
										Callback = function(v)
											bw.PXStaffCheck = v
											if v then
												_tks(bP.Utility.scanServerStaff, _F)
											end
										end,
									})
								end
								if bR.canRegisterFlag("PXStaffAction") then
									bX:AddDropdown("PXStaffAction", {
										Text = "On Staff Detected",
										Values = { "Notify Only", "Auto Server Hop", "Auto Leave" },
										Default = "Notify Only",
										Callback = function(v)
											bw.PXStaffAction = v
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "CheckStaffNow") then
									bX:AddButton({
										Text = "Check Staff Now",
										Callback = function()
											_tks(bP.Utility.scanServerStaff, _T)
										end,
									})
								end
								if bR.canRegisterFlag("PXJoinLeaveLogger") then
									bX:AddToggle("PXJoinLeaveLogger", {
										Text = "Join / Leave Logger",
										Description = "Tells you when someone joins or leaves",
										Default = _F,
										Callback = function(v)
											bw.PXJoinLeaveLogger = v
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "OpenExtendedChatLog") then
									bX:AddButton({
										Text = "Open / Close Extended Chat Logger",
										Description = "Draggable window with Copy & Save to chatlogs.txt",
										Callback = function()
											local bY = bQ.Chat.Gui ~= nil and bQ.Chat.Gui.Parent ~= nil
											bP.Utility.setChatLoggerGui(not bY)
										end,
									})
								end
								if bR.canRegisterFlag("PXQueueOnTeleport") then
									bX:AddToggle("PXQueueOnTeleport", {
										Text = "Teleport Resume Marker",
										Description = "Arms spot/queue resume across server hops",
										Default = _F,
										Callback = function(v)
											bw.PXQueueOnTeleport = v
											bP.Utility.setupQueueOnTeleport(v)
										end,
									})
								end
							end
							local bY = bW:AddGroupbox("Discord Webhook Alerts", "bell")
							if bY then
								if bR.canRegisterFlag("PXWebhookEnabled") then
									bY:AddToggle("PXWebhookEnabled", {
										Text = "Enable Webhook Alerts",
										Default = _F,
										Callback = function(v)
											bw.PXWebhookEnabled = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookUrl") then
									bY:AddInput("PXWebhookUrl", {
										Text = "Webhook URL",
										Placeholder = "https://discord.com/api/webhooks/...",
										Default = "",
										Callback = function(v)
											bw.PXWebhookUrl = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookStaff") then
									bY:AddToggle("PXWebhookStaff", {
										Text = "Alert on Staff Detected",
										Default = _T,
										Callback = function(v)
											bw.PXWebhookStaff = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookBoss") then
									bY:AddToggle("PXWebhookBoss", {
										Text = "Alert on World Boss Spawn",
										Default = _T,
										Callback = function(v)
											bw.PXWebhookBoss = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookChest") then
									bY:AddToggle("PXWebhookChest", {
										Text = "Alert on Godly / Legendary Chest",
										Default = _F,
										Callback = function(v)
											bw.PXWebhookChest = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookLowHp") then
									bY:AddToggle("PXWebhookLowHp", {
										Text = "Alert on Low HP",
										Default = _F,
										Callback = function(v)
											bw.PXWebhookLowHp = v
										end,
									})
								end
								if bR.canRegisterFlag("PXWebhookLowHpThreshold") then
									bY:AddSlider("PXWebhookLowHpThreshold", {
										Text = "Low HP Threshold %",
										Default = 25,
										Min = 5,
										Max = 80,
										Decimals = 0,
										Callback = function(v)
											bw.PXWebhookLowHpThreshold = _tn(v) or 25
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "TestWebhookBtn") then
									bY:AddButton({
										Text = "Test Webhook",
										Callback = function()
											_tks(function()
												local bZ = bw.PXWebhookEnabled
												bw.PXWebhookEnabled = _T
												local ok = bP.Utility.sendWebhook(
													"Katalyst Test Alert",
													"Webhook connection verified from Peroxide.",
													5763719
												)
												bw.PXWebhookEnabled = bZ
												bR.notify(
													"Webhook",
													ok and "Test alert sent" or "Failed (check URL / executor HTTP)",
													3
												)
											end)
										end,
									})
								end
							end
							local bZ = bW:AddGroupbox("Redeem Codes", "gift")
							if bZ then
								if bR.canRegisterFlag("PXSelectedCode") then
									bZ:AddDropdown("PXSelectedCode", {
										Text = "Known Codes",
										Values = bP.Utility.getKnownCodes(),
										Default = bP.Utility.getKnownCodes()[1],
										Callback = function(v)
											bw.PXSelectedCode = v
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "RedeemSelectedCodeBtn") then
									bZ:AddButton({
										Text = "Redeem Selected Code",
										Callback = function()
											bP.Utility.redeemCode(bR.readFlag("PXSelectedCode", ""))
										end,
									})
								end
								if bR.canRegisterFlag("PXCustomCodeInput") then
									bZ:AddInput("PXCustomCodeInput", {
										Text = "Custom Code",
										Placeholder = "Enter code...",
										Default = "",
										Callback = function(v)
											bw.PXCustomCodeInput = v
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "RedeemCustomCodeBtn") then
									bZ:AddButton({
										Text = "Redeem Custom Code",
										Callback = function()
											bP.Utility.redeemCode(bR.readFlag("PXCustomCodeInput", ""))
										end,
									})
								end
								if bR.canRegisterButton("Visuals", "RedeemAllCodesBtn") then
									bZ:AddButton({
										Text = "Redeem All Known Codes",
										Callback = function()
											bP.Utility.redeemAllKnownCodes()
										end,
									})
								end
							end
						end
						_tin(S.StepHooks, {
							name = "M04_MovementAndAttachStep",
							fn = function(dt)
								if bR.isUnloaded() then
									return
								end
								bO.Movement.stepMovement(dt)
								bO.Travel.stepAttachAndSpectate(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "M04_WorldStreamerStaffWebhookStep",
							fn = function()
								if bR.isUnloaded() then
									return
								end
								local bX = os.clock()
								if (bX - bQ.StepTimes.Streamer) >= 0.45 then
									bQ.StepTimes.Streamer = bX
									bP.World.stepStreamerMode()
									if bR.readFlag("PXHideStorms", _F) then
										bP.World.setStormsHidden(_T)
									end
								end
								if (bX - bQ.StepTimes.Staff) >= 3.0 then
									bQ.StepTimes.Staff = bX
									if bR.readFlag("PXStaffCheck", _F) then
										bP.Utility.scanServerStaff(_F)
									end
								end
								if (bX - bQ.StepTimes.Webhook) >= 1.5 then
									bQ.StepTimes.Webhook = bX
									bP.Utility.stepWebhookWatchers()
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "M04_FlyFreecamEspRender",
							fn = function(dt)
								if bR.isUnloaded() then
									return
								end
								bO.Movement.stepFly(dt)
								bO.Movement.stepFreecam(dt)
								bP.ESP.stepRender()
							end,
						})
						_tin(S.UnloadHooks, function()
							bQ.Unloaded = _T
							for bX in _pr(bQ.Conns) do
								bR.clearConn(bX)
							end
							bO.Travel.cancelTween()
							bO.Movement.stopFly()
							bO.Movement.stopFreecam()
							bO.Movement.restoreNoclip()
							bO.Movement.destroyAirWalk()
							bP.ESP.clearAll()
							bP.World.restoreCosmetics()
							bP.World.setStormsHidden(_F)
							bP.World.setFpsOptimizer(_F)
							bP.World.set3dRenderingDisabled(_F)
							bP.World.applyFpsCap(_F, 0)
							bP.World.restoreStreamerNames()
							bP.Utility.destroyChatGui()
						end)
					end
				end
			end)()
			if type(bo) == "function" then
				bo(bm)
			end
		end
		do
			local bo = (function()
				return function(bq)
					local br = bq.Library
					local bt = bq.Window
					local S = bq.S
					local bu = bq.State
					local bw = bq.Connections
					local bx = bq.GAME_ID
					local by = bq.GAME_DATA
					local bz = bq.RunService
					local bA = bq.HttpService
					local bB = bq.safeCall
					local bC = bq.getWorldName
					local bD = bq.getRoot
					local bE = bq.CLEAN_SLUG
					task.defer(function()
						if bx ~= game.GameId and game.PlaceId ~= 0 then
							br:Notify({ Title = "Peroxide", Description = "Loaded on " .. bC(), Time = 3 })
						end
						if type(isfile) == "function" and type(readfile) == "function" then
							if isfile("KatalystHub/Peroxide/slot.txt") then
								bB("LoadSlot", function()
									local bF = _sgs(_ts(readfile("KatalystHub/Peroxide/slot.txt") or ""), "%s+", "")
									if #bF == 1 and _tfd(by.Slots, bF) then
										bu.CharacterSlot = bF
										bu.PXSlot = bF
										if br.Options.CharacterSlot and br.Options.CharacterSlot.SetValue then
											br.Options.CharacterSlot:SetValue(bF)
										end
										if br.Options.AutoSelectSlot and br.Options.AutoSelectSlot.SetValue then
											br.Options.AutoSelectSlot:SetValue(_T)
										end
									end
								end)
							end
							if isfile("KatalystHub/Peroxide/invasion.txt") then
								bB("LoadInvasion", function()
									local bF = _sgs(_ts(readfile("KatalystHub/Peroxide/invasion.txt") or ""), "%s+", "")
									if
										bF == "on"
										and br.Options.PXAutoInvasions
										and br.Options.PXAutoInvasions.SetValue
									then
										br.Options.PXAutoInvasions:SetValue(_T)
									end
								end)
							end
						end
						if
							type(isfile) == "function"
							and type(readfile) == "function"
							and isfile("KatalystHub/Peroxide/hop_resume.json")
						then
							bB("ResumeSpot", function()
								local bF = readfile("KatalystHub/Peroxide/hop_resume.json")
								if type(delfile) == "function" then
									_pc(delfile, "KatalystHub/Peroxide/hop_resume.json")
								end
								local bG = bA:JSONDecode(bF)
								if
									type(bG) == "table"
									and bG.place == game.PlaceId
									and type(bG.cf) == "table"
									and #bG.cf >= 12
								then
									local bH = bD()
									if bH then
										bH.CFrame = _cf(table.unpack(bG.cf))
										br:Notify({
											Title = "Rejoin",
											Description = "New server, picking up where you left off",
											Time = 3,
										})
									end
								end
							end)
						end
					end)
					if bz then
						bw.ModularHeartbeat = bz.Heartbeat:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bF in _ip(S.StepHooks) do
								bB(bF.name or ("StepHook_" .. _ts(i)), bF.fn, dt)
							end
						end)
						bw.ModularRender = bz.RenderStepped:Connect(function(dt)
							if S.Unloaded then
								return
							end
							for i, bF in _ip(S.RenderHooks) do
								bB(bF.name or ("RenderHook_" .. _ts(i)), bF.fn, dt)
							end
						end)
					end
					br:OnUnload(function()
						S.Unloaded = _T
						for _, fn in _ip(S.UnloadHooks) do
							_pc(fn)
						end
						if type(bq.restoreAllState) == "function" then
							_pc(bq.restoreAllState)
						end
					end)
					br:CreateSettingsTab(bt)
					br:TryAutoload("KatalystHub_" .. bE)
				end
			end)()
			if type(bo) == "function" then
				bo(bm)
			end
		end
	end
end
