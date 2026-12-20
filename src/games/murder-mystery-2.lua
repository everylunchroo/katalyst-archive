return function()
	return function(CTX)
		local fireproximityprompt = (_tf(fireproximityprompt) == "function" and fireproximityprompt)
			or (_tf(fire_proximity_prompt) == "function" and fire_proximity_prompt)
			or function(a, b, c)
				if _tf(a) == "Instance" and a:IsA("ProximityPrompt") then
					_tks(function()
						local d = a.HoldDuration
						if c ~= _F then
							_pc(function()
								a.HoldDuration = 0
							end)
						end
						_pc(function()
							a:InputHoldBegin()
						end)
						_tkw(c ~= _F and 0.05 or _mx(0.05, d))
						_pc(function()
							a:InputHoldEnd()
						end)
						if c ~= _F then
							_pc(function()
								a.HoldDuration = d
							end)
						end
					end)
				end
			end
		local a = fireproximityprompt
		local firetouchinterest = (_tf(firetouchinterest) == "function" and firetouchinterest)
			or function(b, c, d)
				if
					d == 0
					and _tf(b) == "Instance"
					and _tf(c) == "Instance"
					and b:IsA("BasePart")
					and c:IsA("BasePart")
				then
					_pc(function()
						local e = c.CFrame
						local f = c.CanCollide
						c.CanCollide = _F
						c.CFrame = b.CFrame
						_tkd(0.05, function()
							_pc(function()
								c.CFrame = e
								c.CanCollide = f
							end)
						end)
					end)
				end
			end
		local fireclickdetector = (_tf(fireclickdetector) == "function" and fireclickdetector) or function() end
		local _0 = {}
		local _1 = _F
		local _2 = _F
		local _3 = _ts(math.random(100000, 999999)) .. _ts(tick())
		local _4 = _F
		local _5 = "None"
		local _6 = nil
		local _7 = nil
		if _G.VD_Cleanup then
			_G.VD_IsRestarting = _T
			_pc(_G.VD_Cleanup)
			_G.VD_IsRestarting = nil
		end
		Players = game:GetService("Players")
		ReplicatedStorage = game:GetService("ReplicatedStorage")
		local b, c, d
		local e = "All"
		local f, g = nil, nil
		RunService = game:GetService("RunService")
		TweenService = game:GetService("TweenService")
		UserInputService = game:GetService("UserInputService")
		VirtualInputManager = game:GetService("VirtualInputManager")
		PathfindingService = game:GetService("PathfindingService")
		httpService = game:GetService("HttpService")
		local function _8()
			local _0 = (syn and syn.identify_executor) or identify_executor or identifyexecutor
			if _0 then
				local _1, _2 = _pc(_0)
				if _1 and (_2 and _2 ~= "") then
					return _ts(_2)
				end
			end
			if syn and syn.request then
				return "Synapse X"
			end
			if Krnl then
				return "Krnl"
			end
			if fluxus then
				return "Fluxus"
			end
			if electron then
				return "Electron"
			end
			if script_ware then
				return "Script-Ware"
			end
			if OW then
				return "Script-Ware"
			end
			if solara then
				return "Solara"
			end
			return "Unknown"
		end
		local _9 = _8()
		local _10 = (_ts(_9)):lower()
		local h = _F
		local i = _F
		local j = i or h
		local k = not not (_10:find("delta") or _10:find("codex") or _10:find("arceus") or _10:find("vega"))
		local l = workspace.CurrentCamera
		local m = _F
		if l then
			local _0 = l.ViewportSize
			if _0.Y < 600 or _0.X < 600 then
				m = _T
			end
		end
		local n = not not (UserInputService.TouchEnabled or k or m)
		function getRequestFunction()
			return (syn and syn.request)
				or (http and http.request)
				or http_request
				or (fluxus and fluxus.request)
				or request
		end
		-- Archive build: this used to post usage logs to the old Katalyst server; it now sends nothing.
		function makeRequest()
			return nil
		end
		localPlayer = Players.LocalPlayer
		local function p()
			return _T
		end
		local function q(_0)
			if _0 == _3 then
				_2 = _T
				_4 = _T
				_1 = _T
			end
		end
		local r
		local s = getcustomasset or getsynasset
		local function t(_0, _1, _2)
			local _3 = writefile and (readfile and (isfile and s))
			if not _3 then
				return _2
			end
			if not isfile(_1) then
				local _3, _4 = _pc(function()
					local _1 = (syn and syn.request)
						or (http and http.request)
						or http_request
						or (fluxus and fluxus.request)
						or request
					if _1 then
						local _2 = _1({ Url = _0, Method = "GET", Timeout = 3 })
						if _2 and _2.StatusCode == 200 then
							return _2.Body
						end
					end
					return game:HttpGet(_0)
				end)
				if _3 and (_4 and #_4 > 0) then
					_pc(writefile, _1, _4)
				else
					return _2
				end
			end
			local _4, _5 = _pc(s, _1)
			return _4 and _5 or _2
		end
		local u
		local v
		local w = _T
		local y = nil
		local z = {
			["Show Map/Killer/Perks Banner"] = _T,
			["Instant Escape"] = _T,
			["Perfect Hit Rate (%)"] = _T,
			["Generator Buff"] = _T,
			["Anti Wiggle"] = _T,
			["Flowstate Cooldown (s)"] = _T,
			["Hide Flowstate UI"] = _T,
			["Instant Bandage"] = _T,
			["Noclip Vaults & Pallets"] = _T,
			["Always Fast Vault"] = _T,
			["Auto Flee Killer (Dist < 35)"] = _T,
			["Block/Unlock Vaults & Pallets"] = _T,
			["Block Vaults & Pallets"] = _T,
			["Unlock Vaults & Pallets"] = _T,
			["Block Vaults"] = _T,
			["Block Pallets"] = _T,
			["Unlock Vaults"] = _T,
			["Unlock Pallets"] = _T,
			["Movement-Based Moonwalk"] = _T,
			["Moonwalk Sway Speed"] = _T,
			["Moonwalk Sway Size"] = _T,
			["Moonwalk Jitter/Shaking"] = _T,
			["Enable Aim Assist"] = _T,
			["Aim Assist"] = _T,
			["Aim Keybind"] = _T,
			["Target Part"] = _T,
			["Target Filter"] = _T,
			["Smoothness (%)"] = _T,
			["Show FOV Circle"] = _T,
			["FOV Radius (px)"] = _T,
			["FOV Color"] = _T,
			["Frenzy Parry (Ignore during Frenzy)"] = _T,
			["Hide Parry Cooldown UI"] = _T,
			["Simulate Parry Animation"] = _T,
			["Enable Revolver Autofarm [BETA]"] = _T,
			["Revolver Silent Aim"] = _T,
			["Spear Silent Aim"] = _T,
			VEIL = _T,
			MASKED = _T,
			["Infinite Lunge"] = _T,
			["No Cooldown Stalker"] = _T,
			["Kill Grab"] = _T,
			["Auto Dodge"] = _T,
			["Custom Background"] = _T,
			["RTX Graphics Booster"] = _T,
			["Cinematic Depth of Field"] = _T,
			["Atmosphere Density"] = _T,
			["Show Custom Crosshair"] = _T,
			["Crosshair Style"] = _T,
			["Fake Lag"] = _T,
			["Network Desync"] = _T,
			["Skill Check Speed"] = _T,
			["Veil Spear Trajectory"] = _T,
			["Trajectory Noclip"] = _T,
			["Enable Veil Spear Aimbot"] = _T,
			STALKER = _T,
			["Richter - Stealth"] = _T,
			["Alex - Chainsaw"] = _T,
			["Brandon - Walk Faster"] = _T,
			["Rabbit - Fast Vaults"] = _T,
			["Cobra - Extended Lunges"] = _T,
			["Tony - Lethal Punches"] = _T,
			["Normal - No Buffs"] = _T,
			["Autofarm Innocent"] = _T,
			["Autofarm Sheriff"] = _T,
			["Autofarm Murderer"] = _T,
			["Autofarm AFK"] = _T,
			["Underground Mode"] = _T,
			["Underground (Stealth Mode)"] = _T,
		}
		local function A(_0)
			if not _0 then
				return _F
			end
			if z[_0] == _T then
				return _T
			end
			if _sfi(_0, "Underground") or _sfi(_0, "Silent Aim") then
				return _T
			end
			return _F
		end
		_G.VD_UpdatePremiumUIState = function()
			if _G.VD_UpdatePremStatusText then
				_pc(_G.VD_UpdatePremStatusText)
			end
			if _G.VD_HomeSubtitleLabel then
				_pc(function()
					_G.VD_HomeSubtitleLabel.Text = "Active Session ["
						.. (
							(p() and "Premium Version" or "Free Version")
							.. ("] - Executor: " .. (_8() .. " | Live Users: Loading..."))
						)
				end)
			end
		end
		local B = _F
		local function C()
			if p() then
				return
			end
			local _0 = _F
			if u.AutofarmInnocent then
				_0 = _T
				u.AutofarmInnocent = _F
			end
			if u.AutofarmSheriff then
				_0 = _T
				u.AutofarmSheriff = _F
			end
			if u.AutofarmMurderer then
				_0 = _T
				u.AutofarmMurderer = _F
			end
			if u.AutofarmAFK then
				_0 = _T
				u.AutofarmAFK = _F
			end
			if u.AntiWiggle then
				_0 = _T
			end
			if u.MoonwalkMovementBased then
				_0 = _T
			end
			if u.NoSkillChecks then
				_0 = _T
			end
			if u.InstantBandage then
				_0 = _T
			end
			if u.NoclipVaultsPallets then
				_0 = _T
			end
			if u.AutoFleeKiller then
				_0 = _T
			end
			if u.BlockVaultPalletInteraction then
				_0 = _T
			end
			if u.FrenzyParry then
				_0 = _T
			end
			if u.RevolverAutofarm then
				_0 = _T
			end
			if u.InfiniteLunge then
				_0 = _T
			end
			if u.SpearTrajectory then
				_0 = _T
			end
			if u.SpearTrajectoryNoclip then
				_0 = _T
			end
			if u.SpearAimbot and u.SpearAimbot.Enabled then
				_0 = _T
			end
			if u.RevolverSilentAim and u.RevolverSilentAim.Enabled then
				_0 = _T
			end
			if u.KnifeSilentAim and u.KnifeSilentAim.Enabled then
				_0 = _T
			end
			if u.Stalker then
				if u.Stalker.NoCooldown then
					_0 = _T
				end
				if u.Stalker.KillGrab then
					_0 = _T
				end
				if u.Stalker.AutoDodge then
					_0 = _T
				end
			end
			if u.RTXGraphics then
				_0 = _T
			end
			if u.CinematicDOF then
				_0 = _T
			end
			if u.FakeLag then
				_0 = _T
			end
			if u.Desync then
				_0 = _T
			end
			local _1 = u.Theme or "Default"
			if _1 ~= "Default" and _1 ~= "Old" then
				_0 = _T
			end
			local _2 = game:GetService("Lighting")
			if _2.Ambient ~= _cr(0, 0, 0) then
				_0 = _T
			end
			if _2.OutdoorAmbient ~= _cr(128, 128, 128) then
				_0 = _T
			end
			if _2.Brightness ~= 1 then
				_0 = _T
			end
			if _2.ExposureCompensation ~= 0 then
				_0 = _T
			end
			if _2.GlobalShadows ~= _T then
				_0 = _T
			end
			local _3 = _2:FindFirstChild("Helper_ColorCorrection")
			if _3 and _3.Enabled then
				_0 = _T
			end
			local _4 = _2:FindFirstChild("Helper_Bloom")
			if _4 and _4.Enabled then
				_0 = _T
			end
			local _5 = _2:FindFirstChild("Helper_SunRays")
			if _5 and _5.Enabled then
				_0 = _T
			end
			local _6 = _2:FindFirstChild("Helper_Atmosphere")
			if _6 and _6.Enabled then
				_0 = _T
			end
			local _7 = _2:FindFirstChild("Helper_DOF")
			if _7 and _7.Enabled then
				_0 = _T
			end
			if not _0 then
				return
			end
			u.SkillCheckSpeedVal = 1
			u.PerfectHitRate = 100
			u.AntiWiggle = _F
			u.FlowstateCooldown = 15
			u.HideFlowstateUI = _F
			u.NoSkillChecks = _F
			u.InstantBandage = _F
			u.NoclipVaultsPallets = _F
			u.AutoFleeKiller = _F
			u.BlockVaultPalletInteraction = _F
			u.MoonwalkMovementBased = _F
			u.MoonwalkSwaySpeed = 14
			u.MoonwalkSwayAmplitude = 0.28
			u.MoonwalkShaking = 0.05
			u.FrenzyParry = _F
			u.HideParryUI = _F
			u.RevolverAutofarm = _F
			u.InfiniteLunge = _F
			u.SpearTrajectory = _F
			u.SpearTrajectoryNoclip = _F
			if u.SpearAimbot then
				u.SpearAimbot.Enabled = _F
			end
			if u.RevolverSilentAim then
				u.RevolverSilentAim.Enabled = _F
			end
			if u.KnifeSilentAim then
				u.KnifeSilentAim.Enabled = _F
			end
			u.Stalker = u.Stalker or {}
			u.Stalker.NoCooldown = _F
			u.Stalker.KillGrab = _F
			u.Stalker.AutoDodge = _F
			u.RTXGraphics = _F
			u.CinematicDOF = _F
			u.ShowCrosshair = _F
			u.CrosshairStyle = "Classic"
			u.AtmosphereDensity = 0.3
			u.FakeLag = _F
			u.Desync = _F
			u.ShowInfoBanner = _F
			local _8 = u.Theme or "Default"
			if _8 ~= "Default" and _8 ~= "Old" then
				u.Theme = "Default"
				if currentThemeName ~= "Default" then
					_pc(applyTheme, "Default")
				end
			end
			_pc(function()
				local _0 = game:GetService("Lighting")
				if _0.Ambient ~= _cr(0, 0, 0) then
					_0.Ambient = _cr(0, 0, 0)
				end
				if _0.OutdoorAmbient ~= _cr(128, 128, 128) then
					_0.OutdoorAmbient = _cr(128, 128, 128)
				end
				if _0.Brightness ~= 1 then
					_0.Brightness = 1
				end
				if _0.ExposureCompensation ~= 0 then
					_0.ExposureCompensation = 0
				end
				if _0.GlobalShadows ~= _T then
					_0.GlobalShadows = _T
				end
				local _1 = _0:FindFirstChild("Helper_ColorCorrection")
				if _1 and _1.Enabled ~= _F then
					_1.Enabled = _F
				end
				local _2 = _0:FindFirstChild("Helper_Bloom")
				if _2 and _2.Enabled ~= _F then
					_2.Enabled = _F
				end
				local _3 = _0:FindFirstChild("Helper_SunRays")
				if _3 and _3.Enabled ~= _F then
					_3.Enabled = _F
				end
				local _4 = _0:FindFirstChild("Helper_Atmosphere")
				if _4 and _4.Enabled ~= _F then
					_4.Enabled = _F
				end
				local _5 = _0:FindFirstChild("Helper_DOF")
				if _5 and _5.Enabled ~= _F then
					_5.Enabled = _F
				end
			end)
			local _9 = screenGui
				and (screenGui:FindFirstChild("InfoBannerFrame", _T) or screenGui:FindFirstChild("KAT_InfoBanner", _T))
			if _9 then
				_9.Visible = _F
			end
			if updateCrosshair then
				_pc(updateCrosshair)
			end
			if v then
				_pc(v)
			end
		end
		-- Archive build: the licence server check, HWID lookup and heartbeat are gone; every feature is unlocked.
		r = function(_1, _2, _8)
			if _8 then
				_8(_T, "All features unlocked")
			end
		end
		local function F(_0)
			if _0 then
				_0(_F, "No licence needed")
			end
		end
		while not localPlayer do
			_tkw(0.5)
			localPlayer = Players.LocalPlayer
		end
		originalCameraSettings = {
			CameraMode = localPlayer.CameraMode,
			CameraMinZoomDistance = localPlayer.CameraMinZoomDistance,
			CameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance,
		}
		local G = {}
		local H = {}
		local I = nil
		local J = {}
		local K = {}
		local L
		local M
		defaultLightingSettings = nil
		cachedAtmospheres = {}
		cachedDoFs = {}
		_sm(cachedAtmospheres, { __mode = "k" })
		_sm(cachedDoFs, { __mode = "k" })
		local N = game:GetService("Lighting")
		local O = { "Brightness", "ClockTime", "Ambient", "OutdoorAmbient", "GlobalShadows", "FogStart", "FogEnd" }
		function forceFullBright() end
		function forceNoFog() end
		_G.VD_CurrentFarmState = "Idle"
		activeLoop = _T
		local P
		local Q = nil
		local R = nil
		local S = nil
		local T = nil
		scriptConnections = {}
		function registerConnection(_0)
			_tin(scriptConnections, _0)
			return _0
		end
		LIFETIME_STATS_FILE = "KAT_Lifetime_Stats_" .. (_ts(game.PlaceId) .. ".json")
		screwsEarnedThisSession = 0
		gearsEarnedThisSession = 0
		lifetimeScrewsEarned = 0
		lifetimeGearsEarned = 0
		startScrews = 0
		startGears = 0
		lastCheckedScrews = 0
		lastCheckedGears = 0
		hasInitializedStats = _F
		updateEarnedUI = nil
		function loadLifetimeStats()
			local _0 = readfile or make_readfile or (syn and syn.readfile)
			local _1 = isfile or (syn and syn.isfile)
			if _1 and _0 then
				local _1, _2 = _pc(_0, LIFETIME_STATS_FILE)
				if _1 and _2 then
					local _0, _1 = _pc(function()
						return (game:GetService("HttpService")):JSONDecode(_2)
					end)
					if _0 and _1 then
						lifetimeScrewsEarned = _1.LifetimeScrewsEarned or 0
						lifetimeGearsEarned = _1.LifetimeGearsEarned or 0
						return
					end
				end
			end
		end
		function saveLifetimeStats()
			local _0 = writefile or make_writefile or (syn and syn.writefile)
			if _0 then
				local _1 = (game:GetService("HttpService")):JSONEncode({
					LifetimeScrewsEarned = lifetimeScrewsEarned,
					LifetimeGearsEarned = lifetimeGearsEarned,
				})
				_pc(_0, LIFETIME_STATS_FILE, _1)
			end
		end
		function updateEarnedStats()
			if not hasInitializedStats then
				local _0 = localPlayer:GetAttribute("Screws")
				local _1 = localPlayer:GetAttribute("Gears")
				if _0 and _1 then
					startScrews = _0
					startGears = _1
					lastCheckedScrews = startScrews
					lastCheckedGears = startGears
					hasInitializedStats = _T
				else
					return
				end
			end
			local _0 = localPlayer:GetAttribute("Screws") or 0
			local _1 = localPlayer:GetAttribute("Gears") or 0
			local _2 = _0 - lastCheckedScrews
			if _2 > 0 then
				screwsEarnedThisSession = screwsEarnedThisSession + _2
				lifetimeScrewsEarned = lifetimeScrewsEarned + _2
			end
			lastCheckedScrews = _0
			local _3 = _1 - lastCheckedGears
			if _3 > 0 then
				gearsEarnedThisSession = gearsEarnedThisSession + _3
				lifetimeGearsEarned = lifetimeGearsEarned + _3
			end
			lastCheckedGears = _1
			saveLifetimeStats()
			if updateEarnedUI then
				_pc(updateEarnedUI)
			end
		end
		_pc(function()
			loadLifetimeStats()
			registerConnection(localPlayer.AttributeChanged:Connect(function(_0)
				if _0 == "Screws" or _0 == "Gears" then
					_pc(updateEarnedStats)
				end
			end))
			_tks(function()
				while activeLoop do
					_pc(updateEarnedStats)
					_tkw(30)
				end
			end)
		end)
		_pc(function()
			registerConnection(localPlayer.Idled:Connect(function()
				local _0 = game:GetService("VirtualUser")
				_0:CaptureController()
				_0:ClickButton2(_v2(0, 0))
			end))
		end)
		_pc(function()
			local _0 = writefile or make_writefile or (syn and syn.writefile)
			if _0 then
				local _1 = {}
				local _2 = game:GetService("ReplicatedStorage")
				for _0, _2 in _ip(_2:GetDescendants()) do
					if _2:IsA("RemoteEvent") or _2:IsA("RemoteFunction") then
						_tin(_1, _2:GetFullName() .. (" (" .. (_2.ClassName .. ")")))
					end
				end
				_0("KAT_Remotes_Dump.txt", _tcc(_1, "\n"))
			else
			end
		end)
		highlightParent = workspace
		guiParent = nil
		billboardParent = localPlayer:WaitForChild("PlayerGui", 15) or localPlayer:FindFirstChildOfClass("PlayerGui")
		do
			local _0, _1 = _pc(function()
				return game:GetService("CoreGui")
			end)
			local _2 = _F
			if _0 and _1 then
				local _0 = _iw("Folder")
				_0.Name = "KAT_GuiParentProbe"
				local _3 = _pc(function()
					_0.Parent = _1
				end)
				_pc(function()
					_0:Destroy()
				end)
				if _3 then
					_2 = _T
				end
			end
			if _2 then
				guiParent = _1
			else
				guiParent = billboardParent
			end
		end
		_pc(function()
			local _0 = guiParent:FindFirstChild("KatalystHelperGui")
			if _0 then
				_0:Destroy()
			end
		end)
		_pc(function()
			local _0 = billboardParent:FindFirstChild("KatalystHelperGui")
			if _0 then
				_0:Destroy()
			end
		end)
		function toBase36(_0)
			_0 = _tn(_0) or 0
			if _0 == 0 then
				return "0"
			end
			local _1 = "0123456789abcdefghijklmnopqrstuvwxyz"
			local _2 = ""
			while _0 > 0 do
				local _3 = _0 % 36
				_2 = _1:sub(_3 + 1, _3 + 1) .. _2
				_0 = _mf(_0 / 36)
			end
			return _2
		end
		function fromBase36(_0)
			if not _0 or _0 == "" then
				return "0"
			end
			local _1 = "0123456789abcdefghijklmnopqrstuvwxyz"
			local _2 = 0
			for _3 = 1, #_0, 1 do
				local _4 = _0:sub(_3, _3)
				local _5 = _1:find(_4) or 1
				_2 = _2 * 36 + (_5 - 1)
			end
			return _ts(_2)
		end
		function startLiveUserTracker(_0)
			local _1 = "KAT_LiveUserTracker_6locc"
			local _2 = _ts(localPlayer.UserId)
			local _3 = math.random(10, 18)
			_tks(function()
				local _4 = 0
				while activeLoop do
					_4 = _4 + 1
					if _4 % 3 == 0 then
						_3 = _mc(_3 + math.random(-1, 1), 8, 22)
					end
					_pc(function()
						if _0 and _0.Parent then
							_0.Text = "Active Session ["
								.. (
									(p() and "Premium Version" or "Free Version")
									.. ("] - Executor: " .. (_8() .. (" | Live Users: " .. _ts(_3))))
								)
						end
					end)
					_tkw(30)
				end
			end)
		end
		local U = {}
		local V = {
			"http_request",
			"file_io",
			"firesignal",
			"virtual_input",
			"queue_on_teleport",
			"setclipboard",
			"openurl",
			"coregui",
		}
		function registerCapability(_0, _1, _2, _3)
			local _4, _5 = _pc(_2)
			local _6 = _4 and _5 == _T
			U[_0] = { label = _1, available = _6, features = _3, detail = (not _6) and (_4 and _ts(_5) or _ts(_5))
				or nil }
		end
		function runStartupCapabilityChecks()
			registerCapability("http_request", "HTTP Requests", function()
				return type(getRequestFunction()) == "function"
			end, { "Suggestions", "Webhooks", "Server Hop", "Auto Parry Learning Report", "Discord RPC" })
			registerCapability("file_io", "File Read/Write", function()
				local _0 = writefile or make_writefile or (syn and syn.writefile)
				local _1 = readfile or make_readfile or (syn and syn.readfile)
				local _2 = isfile or (syn and syn.isfile)
				return _0 ~= nil and (_1 ~= nil and _2 ~= nil)
			end, { "Config Save/Load", "Lifetime Stats", "Popup Preferences", "Auto Hop Re-inject" })
			registerCapability("firesignal", "FireSignal", function()
				return _tf(firesignal) == "function"
			end, { "Auto Skill Check (best reliability)" })
			registerCapability("virtual_input", "VirtualInputManager", function()
				local _0 = _pc(function()
					VirtualInputManager:SendKeyEvent(_F, Enum.KeyCode.Space, _F, game)
				end)
				return _0
			end, { "Auto Skill Check", "Fake Vault", "Input Simulation" })
			registerCapability("queue_on_teleport", "Queue On Teleport", function()
				local _0 = queue_on_teleport or (syn and syn.queue_on_teleport)
				return type(_0) == "function"
			end, { "Auto Hop (script persistence)" })
			registerCapability("setclipboard", "Clipboard", function()
				return _tf(setclipboard) == "function"
			end, { "Discord Link Copy Fallback" })
			registerCapability("openurl", "Open URL", function()
				local _0 = openurl or (syn and syn.openurl) or (fluxus and fluxus.openurl)
				return type(_0) == "function"
			end, { "Discord Link Open Fallback" })
			registerCapability("coregui", "CoreGui Access", function()
				local _0, _1 = _pc(function()
					return game:GetService("CoreGui")
				end)
				if not _0 or not _1 then
					return _F
				end
				local _2 = _iw("Folder")
				_2.Name = "KAT_CapabilityProbe"
				local _3 = _pc(function()
					_2.Parent = _1
				end)
				_pc(function()
					_2:Destroy()
				end)
				return _3
			end, { "Overlay GUI (uses PlayerGui fallback if missing)" })
		end
		function getUnavailableFeatures()
			local _0, _1 = {}, {}
			for _2, _3 in _ip(V) do
				local _4 = U[_3]
				if _4 and not _4.available then
					for _2, _3 in _ip(_4.features) do
						if not _1[_3] then
							_1[_3] = _T
							_tin(_0, _3)
						end
					end
				end
			end
			return _0
		end
		function printStartupCapabilityReport()
			local _0, _1 = 0, 0
			for _2, _3 in _ip(V) do
				local _4 = U[_3]
				if _4 then
					_0 = _0 + 1
					if _4.available then
					else
						_1 = _1 + 1
					end
				end
			end
			if _1 == 0 then
			else
			end
		end
		task.defer(function()
			runStartupCapabilityChecks()
			_G.VD_Capabilities = U
		end)
		_G.VD_Capabilities = U
		local W = nil
		local X = nil
		local Y = nil
		local Z = nil
		local aa = nil
		local ab = nil
		local ac = nil
		local ad = _F
		local ae = nil
		local af = nil
		local ag = nil
		local ah = nil
		local ai = 150
		local aj = workspace.Gravity / 2
		_G.VD_NormalSpearGravity = aj
		local ak = 170
		local al = workspace.Gravity / 2
		_G.VD_SpecialSpearGravity = al
		local am = 0
		u = {
			ShowHotkeyOverlay = _F,
			AutofarmInnocent = _F,
			AutofarmSheriff = _F,
			AutofarmMurderer = _F,
			AutofarmAFK = _F,
			DesyncGhostAlwaysOnTop = _T,
			DesyncGhostTransparency = 0.5,
			DesyncGhostColor = "Accent",
			ESPStyle = n and "Compact" or "Standard",
			ESPBackground = _F,
			ESPDistanceFade = _F,
			ESPDistanceFadePlayers = _T,
			ESPDistanceFadeMap = _T,
			ESPDistanceFadeTracers = _T,
			ESPDistanceFadeGenerators = _T,
			ESPDistanceFadePallets = _T,
			ESPDistanceFadeVaults = _T,
			ESPDistanceFadeHooks = _T,
			ESPDistanceFadeGates = _T,
			ESPDistanceFadeSCPs = _T,
			ESPFadeStart = 50,
			ESPFadeMax = 200,
			ModifierTeamFilter = "Both",
			PerkLoadouts = {},
			SelectedPerk1 = "None",
			SelectedPerk2 = "None",
			SelectedPerk3 = "None",
			SelectedPerkLoadout = "None",
			RainbowCharacter = _F,
			RainbowCharacterMode = "Highlight",
			FOV = 70,
			StretchedResolutionMode = "Normal",
			ShowInfoBanner = _F,
			InfoBannerShowMap = _T,
			InfoBannerShowKiller = _T,
			InfoBannerShowPerks = _T,
			InfoBannerShowFPS = _T,
			InfoBannerShowPing = _T,
			InfoBannerPositionScaleX = 0.5,
			InfoBannerPositionOffsetX = 0,
			InfoBannerPositionScaleY = 0,
			InfoBannerPositionOffsetY = n and 6 or 10,
			ShowToggleNotifications = _T,
			ESPTracers = _F,
			TracerTarget = "Both",
			TracerStyle = "Line",
			TracerOrigin = "Bottom",
			TracerColorMode = "Role Color",
			Minimap = { Enabled = _F },
			SpearTrajectory = _F,
			KillerESP = { Enabled = _F, Aura = _T, Distance = _T, SelectedKiller = _T, ShowName = _T },
			SurvivorESP = { Enabled = _F, Aura = _T, Distance = _T, HealthState = _T, ShowHookCount = _T, ShowName = _T },
			GeneratorESP = { Enabled = _F, Aura = _T, ShowProgress = _T, ShowDistance = _T, ShowRepairingCount = _T, NoText = _F },
			SCPESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			HookESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			PalletESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			VaultESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			BloodESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			GateESP = { Enabled = _F, Aura = _T, ShowDistance = _T, NoText = _F },
			ESPColors = {
				Murderer = _cr(255, 50, 50),
				Killer = _cr(255, 50, 50),
				Sheriff = _cr(0, 128, 255),
				SurvivorHealthy = _cr(50, 255, 100),
				SurvivorInjured = _cr(255, 150, 0),
				SurvivorKnocked = _cr(255, 50, 50),
				Generator = _cr(255, 215, 0),
				Hook = _cr(255, 150, 0),
				Pallet = _cr(180, 130, 70),
				Vault = _cr(180, 180, 180),
				BloodEffect = _cr(180, 0, 0),
				Gate = _cr(255, 255, 0),
				SCP = _cr(0, 128, 255),
				Tracer = _cr(255, 255, 255),
			},
			VaultSpeed = 1,
			AlwaysFastVault = _F,
			ShowCrosshair = _F,
			CrosshairStyle = "Classic",
			CrosshairColor = _cr(0, 255, 255),
			CrosshairSize = 10,
			InfiniteFlashlight = _F,
			SpeedBoostEnabled = _F,
			SpeedBoost = 1.3,
			CountSpeedPerks = _T,
			AutoDodgeVeilSpear = _T,
			DodgeDebugMode = _F,
			NoStun = _F,
			ESPRange = 999999,
			MasterESP = _T,
			FlowstateNoCooldown = _F,
			FlowstatePerk = _F,
			FlowstateCooldown = 15,
			HideFlowstateUI = _F,
			AutoSkillCheck = _F,
			InstantSkillCheck = _F,
			SkillCheckMode = "Perfect",
			AutoMoonwalk = _F,
			ReverseMoonwalk = _F,
			MoonwalkDisableOnVault = _T,
			MoonwalkSwaySpeed = 14,
			MoonwalkSwayAmplitude = 0.65,
			MoonwalkShaking = 0.05,
			MoonwalkMovementBased = _F,
			NoclipVaultsPallets = _F,
			AutoParry = _F,
			ParryUseItem = _F,
			ParryRange = 14,
			ParryPingCompensation = _T,
			ParryRangeESP = _F,
			ParryDelay = 0,
			ParryFacingCheck = _T,
			HideParryUI = _F,
			LungeSpeedThreshold = 50,
			AutoFleeKiller = _F,
			NoSkillChecks = _F,
			SpearTrajectoryColor = "Cyan",
			SpearTrajectoryNoclip = _F,
			FrenzyParry = _F,
			AutoFarmSurvivor = _F,
			AutoServerHopEscape = _F,
			AutoFarmAFK = _T,
			AutoFarmAFKTotal = _F,
			InstantHeal = _F,
			BlockVaultPalletInteraction = _F,
			AutoFarmKiller = _F,
			RemoteDropPallet = _F,
			RemoteDropPalletKey = "None",
			AutoCollectCoin = _F,
			UndergroundCoins = _T,
			FullBagAction = "Disabled",
			AntiWiggle = _F,
			NoFog = _F,
			FakeLag = _F,
			FakeLagMs = 200,
			Desync = _F,
			FullBright = _F,
			AimAssist = {
				Enabled = _F,
				Key = "MouseButton2",
				TargetPart = "Head",
				Smoothness = 0.15,
				FOVRadius = 150,
				ShowFOV = _T,
				FOVColor = "Cyan",
				TargetFilter = "Both Teams",
			},
			RevolverAutofarm = _F,
			RevolverAimbot = {
				Enabled = _F,
				Key = "MouseButton2",
				TargetPart = "UpperTorso",
				Smoothness = 0,
				Radius = 150,
				OffsetX = 12,
				OffsetY = 5,
				ShowFOV = _F,
				ShowCrosshair = _F,
				CrosshairStyle = "Classic",
				CrosshairColor = _cr(0, 255, 255),
				CrosshairSize = 10,
				PredictionEnabled = _T,
				BulletVelocity = 800,
			},
			RevolverSilentAim = {
				Enabled = _F,
				FOVRadius = 200,
				ShowFOV = _F,
				FOVColor = "Cyan",
				Target = "Both Teams",
				TargetHighlightEnabled = _T,
				TargetHighlightColor = "Cyan",
				TargetHighlightMode = "Always on Top",
				TargetHighlightFillTransparency = 0.5,
				TargetHighlightOutlineTransparency = 0,
			},
			KnifeSilentAim = { Enabled = _F, FOVRadius = 200, ShowFOV = _F, FOVColor = "Cyan", Target = "All" },
			RTXGraphics = _F,
			CinematicDOF = _F,
			GraphicsTint = "Default",
			AtmosphereDensity = 0.3,
			InfiniteZoom = _F,
			CustomBackground = { Enabled = _F, AssetId = "", LocalFile = "", Overlay = 40, ScaleType = "Crop" },
			MoveWhileBreaking = _F,
			SpearAimbot = {
				Enabled = _F,
				Key = "MouseButton2",
				TargetPart = "UpperTorso",
				Smoothness = 0.05,
				Radius = 150,
				Speed = 150,
				Gravity = 98,
			},
			SpearSilentAim = {
				Enabled = _F,
				FOVRadius = 240,
				ShowFOV = _F,
				FOVColor = "Yellow",
				TargetHighlightEnabled = _T,
				TargetHighlightColor = "Red",
				TargetHighlightMode = "Always on Top",
				TargetHighlightFillTransparency = 0.5,
				TargetHighlightOutlineTransparency = 0,
			},
			Keybinds = {
				AutoMoonwalk = "None",
				FlowstatePerk = "None",
				AutoSkillCheck = "None",
				KillerTrack = "None",
				SurvivorTrack = "None",
				InstantEscape = "None",
				CancelGen = "None",
				NoclipVaultsPallets = "None",
				FakeVault = "None",
				ToggleSpeedBoost = "None",
				ToggleUI = "K",
				AutoParry = "None",
				RevolverAimbot = "None",
				RevolverAutofarm = "None",
				InstantHeal = "None",
				InstantBandage = "None",
				DropAllPallets = "None",
				BlockVaultPalletInteraction = "None",
				NoFog = "None",
				FullBright = "None",
				NoFlashlightBlind = "None",
				StopEmote = "None",
			},
			SurvivorConfigProfile = "None",
			KillerConfigProfile = "None",
			Theme = "Default",
			MobileButtons = {},
			KillerThirdPerson = _F,
		}
		_G.VD_Settings = u
		local an = "KAT_Configs_" .. (_ts(game.PlaceId) .. ".json")
		local ao = "KAT_Settings_" .. (_ts(game.PlaceId) .. ".json")
		local ap
		local aq
		local ar
		function serializeTable(_0)
			local _1 = {}
			for _0, _2 in _pr(_0) do
				if _tf(_2) == "Color3" then
					_1[_0] =
						{ __type = "Color3", r = math.round(_2.R * 255), g = math.round(_2.G * 255), b = math.round(
							_2.B * 255
						) }
				elseif type(_2) == "table" then
					_1[_0] = serializeTable(_2)
				elseif type(_2) == "boolean" or type(_2) == "number" or type(_2) == "string" then
					_1[_0] = _2
				end
			end
			return _1
		end
		local function as(_0)
			if type(_0) ~= "table" then
				return _F
			end
			if _0.__type == "Color3" then
				return _T
			end
			if (_0.r or _0.R) and ((_0.g or _0.G) and (_0.b or _0.B)) then
				return _T
			end
			if #_0 == 3 and (type(_0[1]) == "number" and (type(_0[2]) == "number" and type(_0[3]) == "number")) then
				return _T
			end
			return _F
		end
		local function at(_0)
			local _1 = _0.r or _0.R or _0[1]
			local _2 = _0.g or _0.G or _0[2]
			local _3 = _0.b or _0.B or _0[3]
			_1 = _tn(_1) or 255
			_2 = _tn(_2) or 255
			_3 = _tn(_3) or 255
			if _1 > 1 or _2 > 1 or _3 > 1 then
				return _cr(_1, _2, _3)
			else
				return _cn(_1, _2, _3)
			end
		end
		function deserializeTable(_0, _1)
			for _1, _2 in _pr(_1) do
				if type(_2) == "table" then
					if as(_2) then
						_0[_1] = at(_2)
					else
						if type(_0[_1]) ~= "table" then
							_0[_1] = {}
						end
						deserializeTable(_0[_1], _2)
					end
				else
					_0[_1] = _2
				end
			end
		end
		local au = serializeTable(u)
		local av = { activeProfile = "Default", profiles = {} }
		function saveConfigs()
			_pc(function()
				local _0 = writefile or make_writefile or (syn and syn.writefile)
				if not _0 then
					return
				end
				local _1 = { activeProfile = av.activeProfile, profiles = {} }
				for _0, _2 in _pr(av.profiles) do
					_1.profiles[_0] = serializeTable(_2)
				end
				_0(an, (game:GetService("HttpService")):JSONEncode(_1))
			end)
		end
		function loadConfigs()
			av.profiles.Default = serializeTable(u)
			local _0 = readfile or make_readfile or (syn and syn.readfile)
			local _1 = isfile or (syn and syn.isfile)
			if _0 then
				if _1 and _1(an) then
					_pc(function()
						local _1 = _0(an)
						if _1 and _1 ~= "" then
							local _0 = (game:GetService("HttpService")):JSONDecode(_1)
							if _0 and _0.profiles then
								av.activeProfile = _0.activeProfile or "Default"
								for _0, _1 in _pr(_0.profiles) do
									local _2 = {}
									deserializeTable(_2, serializeTable(u))
									deserializeTable(_2, _1)
									av.profiles[_0] = _2
								end
							end
						end
					end)
				elseif _1 and _1(ao) then
					_pc(function()
						local _1 = _0(ao)
						if _1 and _1 ~= "" then
							local _0 = (game:GetService("HttpService")):JSONDecode(_1)
							if _0 then
								local _1 = {}
								deserializeTable(_1, serializeTable(u))
								deserializeTable(_1, _0)
								av.profiles.Default = _1
								saveConfigs()
							end
						end
					end)
				end
			end
		end
		function normalizeSettings()
			_pc(function()
				if type(u.SpeedBoost) ~= "number" then
					u.SpeedBoost = _tn(u.SpeedBoost) or 1.3
				end
				if u.PerkLoadouts == nil then
					u.PerkLoadouts = {}
				end
				if u.SelectedPerk1 == nil then
					u.SelectedPerk1 = "None"
				end
				if u.SelectedPerk2 == nil then
					u.SelectedPerk2 = "None"
				end
				if u.SelectedPerk3 == nil then
					u.SelectedPerk3 = "None"
				end
				if u.SelectedPerkLoadout == nil then
					u.SelectedPerkLoadout = "None"
				end
				if u.SpeedBoostEnabled == nil then
					u.SpeedBoostEnabled = _F
				end
				if not u.RevolverAimbot then
					u.RevolverAimbot = {}
				end
				if u.RevolverAimbot.ShowCrosshair == nil then
					u.RevolverAimbot.ShowCrosshair = _F
				end
				if u.RevolverAimbot.ShowFOV == nil then
					u.RevolverAimbot.ShowFOV = _F
				end
				if u.RevolverAimbot.CrosshairStyle == nil then
					u.RevolverAimbot.CrosshairStyle = "Classic"
				end
				if u.CountSpeedPerks == nil then
					u.CountSpeedPerks = _T
				end
				if u.FlashlightColor == nil then
					u.FlashlightColor = _cr(255, 255, 255)
				end
				if u.KillerStainColor == nil then
					u.KillerStainColor = _cr(255, 0, 0)
				end
				if u.FlashlightEffect == nil then
					u.FlashlightEffect = "None"
				end
				if u.UnlockAllSkins == nil then
					u.UnlockAllSkins = _F
				end
				if u.ShowHotkeyOverlay == nil then
					u.ShowHotkeyOverlay = _F
				end
				if u.EnableDesyncGhost == nil then
					u.EnableDesyncGhost = _T
				end
				if u.DesyncGhostAlwaysOnTop == nil then
					u.DesyncGhostAlwaysOnTop = _T
				end
				if u.DesyncGhostTransparency == nil then
					u.DesyncGhostTransparency = 0.5
				end
				if u.DesyncGhostColor == nil then
					u.DesyncGhostColor = "Accent"
				end
				if type(u.FlowstateCooldown) ~= "number" then
					u.FlowstateCooldown = _tn(u.FlowstateCooldown) or 15
				end
				if u.HideFlowstateUI == nil then
					u.HideFlowstateUI = _F
				end
				if u.RemoteDropPallet == nil then
					u.RemoteDropPallet = _F
				end
				if u.RemoteDropPalletKey == nil then
					u.RemoteDropPalletKey = "None"
				end
				if u.ESPDistanceFade == nil then
					u.ESPDistanceFade = _F
				end
				if u.ESPDistanceFadePlayers == nil then
					u.ESPDistanceFadePlayers = _T
				end
				if u.ESPDistanceFadeMap == nil then
					u.ESPDistanceFadeMap = _T
				end
				if u.ESPDistanceFadeTracers == nil then
					u.ESPDistanceFadeTracers = _T
				end
				if u.ESPDistanceFadeGenerators == nil then
					u.ESPDistanceFadeGenerators = _T
				end
				if u.ESPDistanceFadePallets == nil then
					u.ESPDistanceFadePallets = _T
				end
				if u.ESPDistanceFadeVaults == nil then
					u.ESPDistanceFadeVaults = _T
				end
				if u.ESPDistanceFadeHooks == nil then
					u.ESPDistanceFadeHooks = _T
				end
				if u.ESPDistanceFadeGates == nil then
					u.ESPDistanceFadeGates = _T
				end
				if u.ESPDistanceFadeSCPs == nil then
					u.ESPDistanceFadeSCPs = _T
				end
				if u.ModifierTeamFilter == nil then
					u.ModifierTeamFilter = "Both"
				end
				if u.RainbowCharacter == nil then
					u.RainbowCharacter = _F
				end
				if u.RainbowCharacterMode == nil then
					u.RainbowCharacterMode = "Highlight"
				end
				if u.TracerTarget == nil then
					u.TracerTarget = "Both"
				end
				if u.TracerStyle == nil then
					u.TracerStyle = "Line"
				end
				if u.TracerOrigin == nil then
					u.TracerOrigin = "Bottom"
				end
				if u.TracerColorMode == nil then
					u.TracerColorMode = "Role Color"
				end
				if type(u.ESPFadeStart) ~= "number" then
					u.ESPFadeStart = _tn(u.ESPFadeStart) or 50
				end
				if type(u.ESPFadeMax) ~= "number" then
					u.ESPFadeMax = _tn(u.ESPFadeMax) or 200
				end
				if type(u.FOV) ~= "number" then
					u.FOV = _tn(u.FOV) or 70
				end
				if type(u.StretchedResolutionMode) ~= "string" then
					u.StretchedResolutionMode = "Normal"
				end
				local _0 = { "GeneratorESP", "HookESP", "PalletESP", "VaultESP", "GateESP", "BloodESP", "SCPESP" }
				for _0, _1 in _ip(_0) do
					if not u[_1] then
						u[_1] = {}
					end
					if u[_1].Enabled == nil then
						u[_1].Enabled = _F
					end
					if u[_1].Aura == nil then
						u[_1].Aura = _T
					end
					if u[_1].ShowDistance == nil then
						u[_1].ShowDistance = _T
					end
					if u[_1].NoText == nil then
						u[_1].NoText = _F
					end
				end
				local _1 = {
					["4:3 Stretched"] = "4:3",
					["16:10 Stretched"] = "16:10",
					["21:9 Stretched"] = "21:9",
					Custom = "Normal",
				}
				if _1[u.StretchedResolutionMode] then
					u.StretchedResolutionMode = _1[u.StretchedResolutionMode]
				end
				if not u.Keybinds then
					u.Keybinds = {}
				end
				local _2 = {
					"ToggleESP",
					"AutoMoonwalk",
					"FlowstatePerk",
					"AutoSkillCheck",
					"KillerTrack",
					"SurvivorTrack",
					"InstantEscape",
					"CancelGen",
					"NoclipVaultsPallets",
					"FakeVault",
					"ToggleSpeedBoost",
					"ToggleUI",
					"AutoParry",
					"RevolverAimbot",
					"RevolverAutofarm",
					"InstantHeal",
					"InstantBandage",
					"DropAllPallets",
					"BlockVaultPalletInteraction",
					"NoFlashlightBlind",
					"InstantSkillCheck",
					"ParryUseItem",
					"ParryFacingCheck",
					"ParryRangeESP",
					"FrenzyParry",
					"RevolverAimbotShowFOV",
					"RevolverAimbotPredictionEnabled",
					"NoStun",
					"SimulateParryAnimation",
					"GeneratorESP",
					"HookESP",
					"PalletESP",
					"VaultESP",
					"GateESP",
					"BloodESP",
					"SCPESP",
					"ESPBackground",
					"KillerESPAura",
					"KillerESPDistance",
					"KillerESPSelectedKiller",
					"SurvivorESPAura",
					"SurvivorESPDistance",
					"SurvivorESPHealthState",
					"TpNearestGenerator",
					"TpNearestHook",
					"TpNearestGate",
					"TpNearestPallet",
					"TpNearestVault",
					"TpNearestSurvivor",
					"TpNearestKiller",
					"RemoteDropPalletKey",
					"Masked_Richter",
					"Masked_Alex",
					"Masked_Brandon",
					"Masked_Rabbit",
					"Masked_Cobra",
					"Masked_Tony",
					"Masked_Normal",
					"InfiniteLunge",
				}
				for _0, _1 in _ip(_2) do
					if not u.Keybinds[_1] then
						u.Keybinds[_1] = (_1 == "ToggleUI" and "K" or "None")
					end
				end
				if u.AutoDodgeVeilSpear == nil then
					u.AutoDodgeVeilSpear = _T
				end
				if u.DodgeDebugMode == nil then
					u.DodgeDebugMode = _F
				end
				if u.NoStun == nil then
					u.NoStun = _F
				end
				if u.HideParryUI == nil then
					u.HideParryUI = _F
				end
				if u.ShowInfoBanner == nil then
					u.ShowInfoBanner = _T
				end
				if u.InfoBannerShowMap == nil then
					u.InfoBannerShowMap = _T
				end
				if u.InfoBannerShowKiller == nil then
					u.InfoBannerShowKiller = _T
				end
				if u.InfoBannerShowPerks == nil then
					u.InfoBannerShowPerks = _T
				end
				if u.InfoBannerShowFPS == nil then
					u.InfoBannerShowFPS = _T
				end
				if u.InfoBannerShowPing == nil then
					u.InfoBannerShowPing = _T
				end
				if u.InfoBannerPositionScaleX == nil then
					u.InfoBannerPositionScaleX = 0.5
				end
				if u.InfoBannerPositionOffsetX == nil then
					u.InfoBannerPositionOffsetX = 0
				end
				if u.InfoBannerPositionScaleY == nil then
					u.InfoBannerPositionScaleY = 0
				end
				if u.InfoBannerPositionOffsetY == nil then
					u.InfoBannerPositionOffsetY = n and 6 or 10
				end
				if u.ShowToggleNotifications == nil then
					u.ShowToggleNotifications = _T
				end
				if u.ShowCrosshair == nil then
					u.ShowCrosshair = _F
				end
				if u.CrosshairStyle == nil then
					u.CrosshairStyle = "Classic"
				end
				if u.CrosshairColor == nil then
					u.CrosshairColor = _cr(0, 255, 255)
				end
				if u.CrosshairSize == nil then
					u.CrosshairSize = 10
				end
				if u.InfiniteFlashlight == nil then
					u.InfiniteFlashlight = _F
				end
				if u.MasterESP == nil then
					u.MasterESP = _T
				end
				if u.RTXGraphics == nil then
					u.RTXGraphics = _F
				end
				if u.CinematicDOF == nil then
					u.CinematicDOF = _F
				end
				if u.GraphicsTint == nil then
					u.GraphicsTint = "Default"
				end
				if u.AtmosphereDensity == nil then
					u.AtmosphereDensity = 0.3
				end
				if u.ReverseMoonwalk == nil then
					u.ReverseMoonwalk = _F
				end
				if u.MoonwalkMovementBased == nil then
					u.MoonwalkMovementBased = _F
				end
				if u.Theme == nil then
					u.Theme = "Default"
				end
				if u.HideLivePlayersMode == nil then
					u.HideLivePlayersMode = "Normal"
				end
				if u.CustomOverlayUrl == nil then
					u.CustomOverlayUrl = "rbxassetid://71824917786372"
				end
				if u.MobileButtons == nil then
					u.MobileButtons = {}
				end
				if u.ESPTracers == nil then
					u.ESPTracers = _F
				end
				if not u.Minimap then
					u.Minimap = {}
				end
				if u.Minimap.Enabled == nil then
					u.Minimap.Enabled = _F
				end
				if not u.KillerESP then
					u.KillerESP = {}
				end
				if u.KillerESP.Enabled == nil then
					u.KillerESP.Enabled = _F
				end
				if u.KillerESP.Aura == nil then
					u.KillerESP.Aura = _T
				end
				if u.KillerESP.Distance == nil then
					u.KillerESP.Distance = _T
				end
				if u.KillerESP.SelectedKiller == nil then
					u.KillerESP.SelectedKiller = _T
				end
				if u.KillerESP.ShowName == nil then
					u.KillerESP.ShowName = _T
				end
				if not u.SurvivorESP then
					u.SurvivorESP = {}
				end
				if u.SurvivorESP.Enabled == nil then
					u.SurvivorESP.Enabled = _F
				end
				if u.SurvivorESP.Aura == nil then
					u.SurvivorESP.Aura = _T
				end
				if u.SurvivorESP.Distance == nil then
					u.SurvivorESP.Distance = _T
				end
				if u.SurvivorESP.HealthState == nil then
					u.SurvivorESP.HealthState = _T
				end
				if u.SurvivorESP.ShowHookCount == nil then
					u.SurvivorESP.ShowHookCount = _T
				end
				if u.SurvivorESP.ShowName == nil then
					u.SurvivorESP.ShowName = _T
				end
				if u.SurvivorESP.CensorNames == nil then
					u.SurvivorESP.CensorNames = _F
				end
				if u.SpearTrajectory == nil then
					u.SpearTrajectory = _T
				end
				if u.SpearTrajectoryColor == nil then
					u.SpearTrajectoryColor = "Cyan"
				end
				if u.SpearTrajectoryNoclip == nil then
					u.SpearTrajectoryNoclip = _F
				end
				if u.AutoFleeKiller == nil then
					u.AutoFleeKiller = _F
				end
				if u.NoSkillChecks == nil then
					u.NoSkillChecks = _F
				end
				if u.AutoCollectCoin == nil then
					u.AutoCollectCoin = _F
				end
				if u.UndergroundCoins == nil then
					u.UndergroundCoins = _T
				end
				if u.FullBagAction == nil then
					u.FullBagAction = "Disabled"
				end
				if not u.AimAssist then
					u.AimAssist = {}
				end
				if u.AimAssist.Enabled == nil then
					u.AimAssist.Enabled = _F
				end
				if u.AimAssist.Key == nil then
					u.AimAssist.Key = "MouseButton2"
				end
				if u.AimAssist.TargetPart == nil then
					u.AimAssist.TargetPart = "Head"
				end
				if u.AimAssist.Smoothness == nil then
					u.AimAssist.Smoothness = 0.15
				end
				if u.AimAssist.FOVRadius == nil then
					u.AimAssist.FOVRadius = 150
				end
				if u.AimAssist.ShowFOV == nil then
					u.AimAssist.ShowFOV = _T
				end
				if u.AimAssist.FOVColor == nil then
					u.AimAssist.FOVColor = "Cyan"
				end
				if u.AimAssist.TargetFilter == nil then
					u.AimAssist.TargetFilter = "Both Teams"
				end
				if not u.SpearAimbot then
					u.SpearAimbot = {}
				end
				if u.SpearAimbot.Enabled == nil then
					u.SpearAimbot.Enabled = _F
				end
				if u.SpearAimbot.Key == nil then
					u.SpearAimbot.Key = "MouseButton2"
				end
				if u.SpearAimbot.TargetPart == nil then
					u.SpearAimbot.TargetPart = "UpperTorso"
				end
				if u.SpearAimbot.Smoothness == nil then
					u.SpearAimbot.Smoothness = 0.05
				end
				if u.SpearAimbot.Radius == nil then
					u.SpearAimbot.Radius = 150
				end
				if u.SpearAimbot.Speed == nil then
					u.SpearAimbot.Speed = 150
				end
				if u.SpearAimbot.Gravity == nil then
					u.SpearAimbot.Gravity = 98
				end
				if u.SpearAimbot.PredictionOffset == nil then
					u.SpearAimbot.PredictionOffset = 0.05
				end
				if not u.ESPColors then
					u.ESPColors = {
						Killer = _cr(255, 50, 50),
						SurvivorHealthy = _cr(50, 255, 100),
						SurvivorInjured = _cr(255, 150, 0),
						SurvivorKnocked = _cr(255, 50, 50),
						Generator = _cr(0, 200, 255),
						Hook = _cr(255, 150, 0),
						Pallet = _cr(180, 130, 70),
						Vault = _cr(180, 180, 180),
						BloodEffect = _cr(180, 0, 0),
						Gate = _cr(255, 255, 0),
						SCP = _cr(150, 0, 255),
						Tracer = _cr(255, 255, 255),
					}
				else
					local _0 = {
						Killer = _cr(255, 50, 50),
						SurvivorHealthy = _cr(50, 255, 100),
						SurvivorInjured = _cr(255, 150, 0),
						SurvivorKnocked = _cr(255, 50, 50),
						Generator = _cr(0, 200, 255),
						Hook = _cr(255, 150, 0),
						Pallet = _cr(180, 130, 70),
						Vault = _cr(180, 180, 180),
						BloodEffect = _cr(180, 0, 0),
						Gate = _cr(255, 255, 0),
						SCP = _cr(150, 0, 255),
						Tracer = _cr(255, 255, 255),
					}
					for _0, _1 in _pr(_0) do
						if u.ESPColors[_0] == nil then
							u.ESPColors[_0] = _1
						end
					end
				end
				if not u.SpearSilentAim then
					u.SpearSilentAim = {}
				end
				if u.SpearSilentAim.TargetHighlightEnabled == nil then
					u.SpearSilentAim.TargetHighlightEnabled = _T
				end
				if u.SpearSilentAim.TargetHighlightColor == nil then
					u.SpearSilentAim.TargetHighlightColor = "Red"
				end
				if u.SpearSilentAim.TargetHighlightMode == nil then
					u.SpearSilentAim.TargetHighlightMode = "Always on Top"
				end
				if u.SpearSilentAim.TargetHighlightFillTransparency == nil then
					u.SpearSilentAim.TargetHighlightFillTransparency = 0.5
				end
				if u.SpearSilentAim.TargetHighlightOutlineTransparency == nil then
					u.SpearSilentAim.TargetHighlightOutlineTransparency = 0
				end
				if not u.CustomBackground then
					u.CustomBackground = {}
				end
				if u.CustomBackground.Enabled == nil then
					u.CustomBackground.Enabled = _F
				end
				if u.CustomBackground.AssetId == nil then
					u.CustomBackground.AssetId = ""
				end
				if u.CustomBackground.LocalFile == nil then
					u.CustomBackground.LocalFile = ""
				end
				if u.CustomBackground.Overlay == nil or u.CustomBackground.Overlay > 70 then
					u.CustomBackground.Overlay = 40
				end
				if u.CustomBackground.ScaleType == nil then
					u.CustomBackground.ScaleType = "Crop"
				end
				if not u.RevolverSilentAim then
					u.RevolverSilentAim = {}
				end
				if u.RevolverSilentAim.TargetHighlightEnabled == nil then
					u.RevolverSilentAim.TargetHighlightEnabled = _T
				end
				if u.RevolverSilentAim.TargetHighlightColor == nil then
					u.RevolverSilentAim.TargetHighlightColor = "Cyan"
				end
				if u.RevolverSilentAim.TargetHighlightMode == nil then
					u.RevolverSilentAim.TargetHighlightMode = "Always on Top"
				end
				if u.RevolverSilentAim.TargetHighlightFillTransparency == nil then
					u.RevolverSilentAim.TargetHighlightFillTransparency = 0.5
				end
				if u.RevolverSilentAim.TargetHighlightOutlineTransparency == nil then
					u.RevolverSilentAim.TargetHighlightOutlineTransparency = 0
				end
				if u.InfiniteZoom == nil then
					u.InfiniteZoom = _F
				end
				if u.RevolverSilentAim then
					u.RevolverSilentAim.ShowFOV = _F
				end
				if u.SpearSilentAim then
					u.SpearSilentAim.ShowFOV = _F
				end
			end)
		end
		function loadSettings()
			loadConfigs()
			local _0 = av.profiles[av.activeProfile]
			if _0 then
				deserializeTable(u, _0)
			else
				av.activeProfile = "Default"
				deserializeTable(u, av.profiles.Default)
			end
			if u.FirstRunVersion ~= "v1.0.2_Premium" then
				u.FirstRunVersion = "v1.0.2_Premium"
				saveSettings()
			end
			normalizeSettings()
		end
		function saveSettings()
			if av.profiles[av.activeProfile] == nil then
				av.profiles[av.activeProfile] = {}
			end
			av.profiles[av.activeProfile] = serializeTable(u)
			saveConfigs()
		end
		function loadProfile(_0)
			local _1 = av.profiles[_0]
			if not _1 then
				return
			end
			av.activeProfile = _0
			deserializeTable(u, _1)
			if u.RevolverAutofarm and p() then
				u.InstantHeal = _T
			end
			normalizeSettings()
			saveConfigs()
			_pc(C)
			if v then
				_pc(v)
			end
		end
		loadSettings()
		if u.RevolverAutofarm and _4 then
			u.InstantHeal = _T
		end
		local aw
		local ax
		ActiveESP =
			{ Players = {}, Generators = {}, Hooks = {}, Pallets = {}, Vaults = {}, BloodEffects = {}, Gates = {}, SCPs = {} }
		function getDistance(_0, _1)
			local _2 = I
			if not _2 then
				local _0 = localPlayer.Character
				_2 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _2 then
					return math.huge
				end
			end
			local _3 = _1
			if not _3 then
				if _0:IsA("Player") then
					local _1 = _0.Character
					_3 = _1 and _1:FindFirstChild("HumanoidRootPart")
				elseif _0:IsA("Model") then
					_3 = _0.PrimaryPart or _0:FindFirstChildWhichIsA("BasePart")
				elseif _0:IsA("BasePart") then
					_3 = _0
				end
			end
			if _3 then
				return math.round(((_2.Position - _3.Position)).Magnitude)
			end
			return math.huge
		end
		_G.VD_FarmState = _G.VD_FarmState or {}
		_G.VD_FarmState.farmTeamStartTime = _G.VD_FarmState.farmTeamStartTime or 0
		_G.VD_FarmState.farmLastTeamName = _G.VD_FarmState.farmLastTeamName or ""
		_G.VD_FarmState.lastKillerSpawnTime = _G.VD_FarmState.lastKillerSpawnTime or 0
		_G.VD_FarmState.lastSurvivorSpawnTime = _G.VD_FarmState.lastSurvivorSpawnTime or 0
		function updateStatus(_0)
			if _G.VD_UpdateFarmStatus then
				_pc(function()
					_G.VD_UpdateFarmStatus(_0)
				end)
			end
		end
		function updateTelemetryAndAFKStates()
			local _0 = localPlayer.Team and localPlayer.Team.Name or ""
			if _0 ~= _G.VD_FarmState.farmLastTeamName then
				_G.VD_FarmState.farmTeamStartTime = tick()
				_G.VD_FarmState.farmLastTeamName = _0
				_G.VD_FarmState.lastKillerSpawnTime = 0
				_G.VD_FarmState.lastSurvivorSpawnTime = 0
			end
			local _1 = localPlayer.Character
			local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
			if _0 == "Killer" and _2 then
				if _G.VD_FarmState.lastKillerSpawnTime == 0 then
					_G.VD_FarmState.lastKillerSpawnTime = tick()
				end
			elseif _0 ~= "Killer" then
				_G.VD_FarmState.lastKillerSpawnTime = 0
			end
			if _0 == "Survivors" and _2 then
				if _G.VD_FarmState.lastSurvivorSpawnTime == 0 then
					_G.VD_FarmState.lastSurvivorSpawnTime = tick()
				end
			elseif _0 ~= "Survivors" then
				_G.VD_FarmState.lastSurvivorSpawnTime = 0
			end
			local _3 = tick() - (_G.VD_FarmState.farmTeamStartTime or 0)
			if u.AutoFarmAFKTotal then
				if _0 == "Survivors" then
					local _0 = _G.VD_FarmState.lastSurvivorSpawnTime > 0
							and (tick() - _G.VD_FarmState.lastSurvivorSpawnTime)
						or 0
					if _G.VD_FarmState.lastSurvivorSpawnTime == 0 or _0 < 15 then
						u.AutoFarmSurvivor = _F
						u.AutoFarmKiller = _F
						if _G.VD_SetFarmToggle then
							_pc(function()
								_G.VD_SetFarmToggle(_F)
							end)
						end
						if _G.VD_SetKillerFarmToggle then
							_pc(function()
								_G.VD_SetKillerFarmToggle(_F)
							end)
						end
						local _1 = math.ceil(15 - _0)
						updateStatus(_sf("WAITING (%ds)", _1 > 0 and _1 or 15))
					else
						local _0 = _1 and (ax(_1, "Knocked") == _T or _1:GetAttribute("Knocked") == _T)
						local _2 = _1 and (ax(_1, "IsHooked") == _T or _1:GetAttribute("IsHooked") == _T)
						if _0 or _2 then
							u.AutoFarmSurvivor = _F
							u.AutoFarmKiller = _F
							if _G.VD_SetFarmToggle then
								_pc(function()
									_G.VD_SetFarmToggle(_F)
								end)
							end
							if _G.VD_SetKillerFarmToggle then
								_pc(function()
									_G.VD_SetKillerFarmToggle(_F)
								end)
							end
							updateStatus("PAUSED (Knocked/Hooked)")
						else
							u.AutoFarmSurvivor = _T
							u.AutoFarmKiller = _F
							if _G.VD_FarmState.lastRoundScanned ~= _G.VD_FarmState.lastSurvivorSpawnTime then
								_G.VD_FarmState.lastRoundScanned = _G.VD_FarmState.lastSurvivorSpawnTime
								_pc(scanMapObjects)
								_pc(scanRemotes)
							end
							if _G.VD_SetFarmToggle then
								_pc(function()
									_G.VD_SetFarmToggle(_T)
								end)
							end
							if _G.VD_SetKillerFarmToggle then
								_pc(function()
									_G.VD_SetKillerFarmToggle(_F)
								end)
							end
							local _0 = _G.VD_CurrentFarmState
							if _0 and (_0 ~= "Idle" and _0 ~= "IDLE") then
								updateStatus(_0)
							else
								updateStatus("RUNNING (Survivor Farm)")
							end
						end
					end
				elseif _0 == "Killer" then
					local _0 = _G.VD_FarmState.lastKillerSpawnTime > 0 and (tick() - _G.VD_FarmState.lastKillerSpawnTime)
						or 0
					if _G.VD_FarmState.lastKillerSpawnTime == 0 or _0 < 15 then
						u.AutoFarmSurvivor = _F
						u.AutoFarmKiller = _F
						if _G.VD_SetFarmToggle then
							_pc(function()
								_G.VD_SetFarmToggle(_F)
							end)
						end
						if _G.VD_SetKillerFarmToggle then
							_pc(function()
								_G.VD_SetKillerFarmToggle(_F)
							end)
						end
						local _1 = math.ceil(15 - _0)
						updateStatus(_sf("WAITING (%ds)", _1 > 0 and _1 or 15))
					else
						u.AutoFarmSurvivor = _F
						u.AutoFarmKiller = _T
						if _G.VD_FarmState.lastKillerRoundScanned ~= _G.VD_FarmState.lastKillerSpawnTime then
							_G.VD_FarmState.lastKillerRoundScanned = _G.VD_FarmState.lastKillerSpawnTime
							_pc(scanMapObjects)
							_pc(scanRemotes)
						end
						if _G.VD_SetFarmToggle then
							_pc(function()
								_G.VD_SetFarmToggle(_F)
							end)
						end
						if _G.VD_SetKillerFarmToggle then
							_pc(function()
								_G.VD_SetKillerFarmToggle(_T)
							end)
						end
						local _0 = _G.VD_CurrentFarmState
						if _0 and (_0 ~= "Idle" and _0 ~= "IDLE") then
							updateStatus(_0)
						else
							updateStatus("RUNNING (Killer Farm)")
						end
					end
				else
					u.AutoFarmSurvivor = _F
					u.AutoFarmKiller = _F
					if _G.VD_SetFarmToggle then
						_pc(function()
							_G.VD_SetFarmToggle(_F)
						end)
					end
					if _G.VD_SetKillerFarmToggle then
						_pc(function()
							_G.VD_SetKillerFarmToggle(_F)
						end)
					end
					updateStatus("PAUSED (Spectating/Lobby)")
				end
			else
				if u.AutoFarmSurvivor then
					if _0 == "Survivors" or (_0 ~= "Killer" and (_0 ~= "Spectators" and _0 ~= "Spectator")) then
						local _0 = _1 and (ax(_1, "Knocked") == _T or _1:GetAttribute("Knocked") == _T)
						local _2 = _1 and (ax(_1, "IsHooked") == _T or _1:GetAttribute("IsHooked") == _T)
						if _0 or _2 then
							updateStatus("PAUSED (Knocked/Hooked)")
						else
							local _0 = _G.VD_CurrentFarmState
							if _0 and (_0 ~= "Idle" and _0 ~= "IDLE") then
								updateStatus(_0)
							else
								updateStatus("RUNNING (Survivor Farm)")
							end
						end
					elseif _0 == "Killer" then
						updateStatus("PAUSED (Killer Team)")
					else
						updateStatus("PAUSED (Spectating/Lobby)")
					end
				elseif u.AutoFarmKiller then
					if _0 == "Killer" then
						local _0 = _G.VD_CurrentFarmState
						if _0 and (_0 ~= "Idle" and _0 ~= "IDLE") then
							updateStatus(_0)
						else
							updateStatus("RUNNING (Killer Farm)")
						end
					elseif _0 == "Survivors" then
						updateStatus("PAUSED (Survivor Team)")
					else
						updateStatus("PAUSED (Spectating/Lobby)")
					end
				else
					updateStatus("OFF")
				end
			end
		end
		function isSurvivorFarmAllowed()
			if not u.AutoFarmSurvivor then
				return _F
			end
			local _0 = localPlayer.Team and localPlayer.Team.Name or ""
			if _0 ~= "Survivors" then
				return _F
			end
			if u.AutoFarmAFKTotal then
				if (_G.VD_FarmState.lastSurvivorSpawnTime or 0) == 0 then
					return _F
				end
				local _0 = tick() - (_G.VD_FarmState.lastSurvivorSpawnTime or 0)
				if _0 < 15 then
					return _F
				end
			end
			local _1 = localPlayer.Character
			local _2 = _1 and (ax(_1, "Knocked") == _T or _1:GetAttribute("Knocked") == _T)
			local _3 = _1 and (ax(_1, "IsHooked") == _T or _1:GetAttribute("IsHooked") == _T)
			if _2 or _3 then
				return _F
			end
			return _T
		end
		function isKillerFarmAllowed()
			if not u.AutoFarmKiller then
				return _F
			end
			local _0 = localPlayer.Team and localPlayer.Team.Name or ""
			if _0 ~= "Killer" then
				return _F
			end
			if u.AutoFarmAFKTotal then
				if (_G.VD_FarmState.lastKillerSpawnTime or 0) == 0 then
					return _F
				end
				local _0 = tick() - (_G.VD_FarmState.lastKillerSpawnTime or 0)
				if _0 < 15 then
					return _F
				end
			end
			return _T
		end
		function getESPColor(_0)
			if u and u.ESPColors then
				if u.ESPColors[_0] then
					return u.ESPColors[_0]
				end
				if _0 == "Murderer" then
					return u.ESPColors.Killer or _cr(255, 50, 50)
				end
				if _0 == "Sheriff" then
					return u.ESPColors.SCP or u.ESPColors.Sheriff or _cr(0, 128, 255)
				end
			end
			return _cr(255, 255, 255)
		end
		function getSelectedKiller(_0)
			local _1 = _0:GetAttribute("SelectedKiller")
			if _1 ~= nil then
				return _ts(_1)
			end
			local _2 = _0:FindFirstChild("SelectedKiller")
			if _2 and (_2:IsA("StringValue") or _2:IsA("ValueObject")) then
				return _ts(_2.Value)
			end
			if _0.Character then
				local _1 = _0.Character:GetAttribute("SelectedKiller")
				if _1 ~= nil then
					return _ts(_1)
				end
			end
			return "None"
		end
		function getPlayerHealthPercent(_0)
			local _1 = _0.Character
			if _1 then
				local _0 = _1:FindFirstChildOfClass("Humanoid")
				if _0 then
					return _0.Health, _0.MaxHealth
				end
			end
			return 100, 100
		end
		function getGeneratorProgress(_0)
			local _1 = _0:GetAttribute("RepairProgress")
			if _1 == nil then
				local _2 = _0:FindFirstChild("RepairProgress")
				if _2 and _2:IsA("ValueObject") then
					_1 = _2.Value
				end
			end
			if not _1 then
				return 0
			end
			local _2 = _tn(_1)
			if _2 then
				if _2 <= 1.01 and _2 > 0 then
					return math.round(_2 * 100)
				else
					return math.round(_2)
				end
			end
			return 0
		end
		function isGeneratorCompleted(_0)
			local _1 = _0:GetAttribute("Completed")
			if _1 == nil then
				local _2 = _0:FindFirstChild("Completed")
				if _2 and _2:IsA("BoolValue") then
					_1 = _2.Value
				end
			end
			if _1 == _T or _1 == "true" or (_ts(_1)):lower() == "true" then
				return _T
			end
			return _F
		end
		function isGeneratorPaused(_0)
			if not _0 then
				return _F
			end
			local _1 = _0:GetAttribute("ProgressPaused")
			if _1 == nil then
				local _2 = _0:FindFirstChild("ProgressPaused")
				if _2 and _2:IsA("ValueBase") then
					_1 = _2.Value
				end
			end
			return _1 == _T or _1 == "true" or (_ts(_1)):lower() == "true"
		end
		function isSpectating()
			if localPlayer and localPlayer.Team then
				local _0 = localPlayer.Team.Name
				if _0 == "Spectator" or _0 == "Spectators" then
					return _T
				end
			end
			return _F
		end
		aw = function(_0, _1, _2)
			if not _0 then
				return
			end
			if _0:GetAttribute(_1) ~= nil then
				_0:SetAttribute(_1, _2)
				return
			end
			local _3 = _0:FindFirstChild(_1)
			if _3 and _3:IsA("ValueBase") then
				_3.Value = _2
				return
			end
			_0:SetAttribute(_1, _2)
		end
		ax = function(_0, _1)
			if not _0 then
				return nil
			end
			local _2 = _0:GetAttribute(_1)
			if _2 ~= nil then
				return _2
			end
			local _3 = _0:FindFirstChild(_1)
			if _3 and _3:IsA("ValueBase") then
				return _3.Value
			end
			return nil
		end
		local ay = {}
		local az = {}
		local aA = {}
		local aB = _F
		function applySpeedBoostToModel(_0)
			if not _0 or not _0.Parent then
				return
			end
			local _1 = ay[_0] or 1
			local _2
			local _3 = localPlayer.Team
			local _4 = _3 and _3.Name
			local _5 = u.ModifierTeamFilter or "Both"
			local _6 = _F
			if _5 == "Both" then
				_6 = _4 == "Survivors" or _4 == "Killer"
			elseif _5 == "Survivors" then
				_6 = _4 == "Survivors"
			elseif _5 == "Killer" then
				_6 = _4 == "Killer"
			end
			if u.SpeedBoostEnabled and _6 then
				if u.CountSpeedPerks then
					_2 = _1 + (u.SpeedBoost - 1)
				else
					_2 = u.SpeedBoost
				end
			else
				if u.CountSpeedPerks then
					_2 = _1
				else
					_2 = 1
				end
			end
			az[_0] = _2
			aB = _T
			aw(_0, "speedboost", _2)
			aB = _F
		end
		function monitorModelSpeedBoost(_0)
			if aA[_0] then
				return
			end
			local _1 = _0:GetAttribute("speedboost") or 1
			ay[_0] = _1
			az[_0] = _1
			local _2
			_2 = _0.AttributeChanged:Connect(function(_1)
				if _1 == "speedboost" then
					local _1 = _0:GetAttribute("speedboost") or 1
					local _2 = az[_0]
					if _2 and _ma(_1 - _2) < 0.001 then
						return
					end
					ay[_0] = _1
					_pc(function()
						applySpeedBoostToModel(_0)
					end)
				end
			end)
			aA[_0] = _2
		end
		function applyLocalPlayerModifiers()
			local _0 = localPlayer.Team
			local _1 = _0 and _0.Name
			local _2 = u.ModifierTeamFilter or "Both"
			local _3 = _F
			if _2 == "Both" then
				_3 = _1 == "Survivors" or _1 == "Killer"
			elseif _2 == "Survivors" then
				_3 = _1 == "Survivors"
			elseif _2 == "Killer" then
				_3 = _1 == "Killer"
			end
			if not _3 and u.SpeedBoostEnabled then
				u.SpeedBoostEnabled = _F
				_pc(saveSettings)
				if v then
					_pc(v)
				end
				showNotification("Speed Boost", "Disabled: Speed Boost team filter active!", "warning")
			end
			local _4 = localPlayer.Name
			if not _4 then
				return
			end
			local _5 = {}
			if localPlayer.Character then
				_tin(_5, localPlayer.Character)
			end
			local _6 = workspace:FindFirstChild(_4)
			if _6 and _6:IsA("Model") then
				if not _tfd(_5, _6) then
					_tin(_5, _6)
				end
			end
			local _7 = { "climb_obsessing", "climb_collisoning", "climb_collisioning", "climb_colliding" }
			for _0, _1 in _ip(_7) do
				local _2 = workspace:FindFirstChild(_1)
				if _2 then
					local _0 = _2:FindFirstChild(_4)
					if _0 and _0:IsA("Model") then
						if not _tfd(_5, _0) then
							_tin(_5, _0)
						end
					end
				end
			end
			for _0, _1 in _pr(aA) do
				if not _0 or not _0.Parent then
					_pc(function()
						_1:Disconnect()
					end)
					aA[_0] = nil
					ay[_0] = nil
					az[_0] = nil
				end
			end
			for _0, _1 in _ip(_5) do
				local _2 = _3 and u.VaultSpeed or 1
				aw(_1, "vaultspeed", _2)
				monitorModelSpeedBoost(_1)
				applySpeedBoostToModel(_1)
			end
		end
		cachedGenerators = {}
		cachedHooks = {}
		cachedPallets = {}
		cachedVaults = {}
		cachedBloodEffects = {}
		cachedGates = {}
		local function aC(_0)
			if not _0 or not _0.Parent then
				return
			end
			local _1 = _0.ClassName
			if _1 ~= "Model" and (_1 ~= "Part" and _1 ~= "Folder") then
				return
			end
			local _2 = _0.Name
			if _2 == "Generator" and _0:IsA("Model") then
				if not _tfd(cachedGenerators, _0) then
					_tin(cachedGenerators, _0)
				end
			elseif _2 == "Palletwrong" then
				if not _tfd(cachedPallets, _0) then
					_tin(cachedPallets, _0)
				end
			elseif _2 == "Window" or (_2:lower()):find("window") or _2 == "Vault" or (_2:lower()):find("vault") then
				local _1 = _F
				local _2 = _F
				local _3 = _F
				for _0, _4 in _ip(_0:GetDescendants()) do
					local _5 = _4.Name:lower()
					if _5 == "bottom" then
						_1 = _T
					elseif _5 == "inviswall" then
						_2 = _T
					elseif _5 == "vaulttrigger" then
						_3 = _T
					end
				end
				if _1 and (_2 and _3) then
					if not _tfd(cachedVaults, _0) then
						_tin(cachedVaults, _0)
					end
				end
			elseif _2 == "VaultTrigger" or (_2:lower()):find("vaulttrigger") then
				local _1 = _0.Parent
				if _1 and (_1:IsA("Model") or _1:IsA("Folder")) then
					local _0 = _F
					local _2 = _F
					for _1, _3 in _ip(_1:GetDescendants()) do
						local _4 = _3.Name:lower()
						if _4 == "bottom" then
							_0 = _T
						elseif _4 == "inviswall" then
							_2 = _T
						end
					end
					if _0 and _2 then
						if not _tfd(cachedVaults, _1) then
							_tin(cachedVaults, _1)
						end
					end
				end
			elseif _2 == "BloodEffect" and _0:IsA("BasePart") then
				if not _tfd(cachedBloodEffects, _0) then
					_tin(cachedBloodEffects, _0)
				end
			elseif _2 == "Hook" or _2 == "HookPoint" then
				local _1 = Players:GetPlayers()
				local _2 = {}
				for _0, _1 in _ip(_1) do
					if _1.Character then
						_2[_1.Character] = _T
					end
				end
				local _3 = _F
				local _4 = _0
				while _4 and _4 ~= workspace do
					if _2[_4] then
						_3 = _T
						break
					end
					_4 = _4.Parent
				end
				if not _3 then
					local _1 = nil
					if _0:IsA("BasePart") then
						_1 = _0
					elseif _0:IsA("Model") or _0:IsA("Folder") then
						_1 = _0:FindFirstChild("HookPoint")
							or _0.PrimaryPart
							or _0:FindFirstChild("Handle")
							or _0:FindFirstChildWhichIsA("BasePart")
					end
					if _1 then
						if not _tfd(cachedHooks, _1) then
							_tin(cachedHooks, _1)
						end
					end
				end
			elseif _2 == "Gate" then
				if not _tfd(cachedGates, _0) then
					_tin(cachedGates, _0)
				end
			end
		end
		local function aD(_0)
			if not _0 then
				return
			end
			local _1 = _0.Name
			if _1 == "Generator" then
				local _1 = _tfd(cachedGenerators, _0)
				if _1 then
					_trm(cachedGenerators, _1)
				end
			elseif _1 == "Palletwrong" then
				local _1 = _tfd(cachedPallets, _0)
				if _1 then
					_trm(cachedPallets, _1)
				end
			elseif _1 == "Window" or (_1:lower()):find("window") or _1 == "Vault" or (_1:lower()):find("vault") then
				local _1 = _tfd(cachedVaults, _0)
				if _1 then
					_trm(cachedVaults, _1)
				end
			elseif _1 == "VaultTrigger" or (_1:lower()):find("vaulttrigger") then
				local _1 = _0.Parent
				if _1 then
					local _0 = _tfd(cachedVaults, _1)
					if _0 then
						_trm(cachedVaults, _0)
					end
				end
			elseif _1 == "BloodEffect" then
				local _1 = _tfd(cachedBloodEffects, _0)
				if _1 then
					_trm(cachedBloodEffects, _1)
				end
			elseif _1 == "Hook" or _1 == "HookPoint" then
				local _1 = _tfd(cachedHooks, _0)
				if _1 then
					_trm(cachedHooks, _1)
				else
					for _1 = #cachedHooks, 1, -1 do
						local _2 = cachedHooks[_1]
						if _2 == _0 or _2:IsDescendantOf(_0) then
							_trm(cachedHooks, _1)
						end
					end
				end
			elseif _1 == "Gate" then
				local _1 = _tfd(cachedGates, _0)
				if _1 then
					_trm(cachedGates, _1)
				end
			end
		end
		registerConnection(workspace.DescendantAdded:Connect(function(_0)
			_pc(aC, _0)
		end))
		for _0, _1 in _ip(workspace:GetDescendants()) do
			_pc(aC, _1)
		end
		registerConnection(workspace.DescendantRemoving:Connect(function(_0)
			_pc(aD, _0)
		end))
		local aE = {
			["71008020992570"] = _T,
			["72742711718023"] = _T,
			["72908958549833"] = _T,
			["73681849513551"] = _T,
			["73923929500477"] = _T,
			["74968262036854"] = _T,
			["75258958842388"] = _T,
			["75857500533792"] = _T,
			["76385865186777"] = _T,
			["76503974441748"] = _T,
			["76744850905644"] = _T,
			["77081789642514"] = _T,
			["78432063483146"] = _T,
			["78935059863801"] = _T,
			["79935565590141"] = _T,
			["79965656177566"] = _T,
			["80411309607666"] = _T,
			["82666958311998"] = _T,
			["83873880822918"] = _T,
			["84093948968516"] = _T,
			["84525330720658"] = _T,
			["85030641905220"] = _T,
			["86266790353635"] = _T,
			["89185525343404"] = _T,
			["92098503722633"] = _T,
			["92125118598365"] = _T,
			["92362656727126"] = _T,
			["92554564590253"] = _T,
			["93136435416899"] = _T,
			["96839438835309"] = _T,
			["98163597193511"] = _T,
			["99210996402874"] = _T,
			["99472251587670"] = _T,
			["102055678391920"] = _T,
			["104689417033027"] = _T,
			["105374834496520"] = _T,
			["106871536134254"] = _T,
			["109402730355822"] = _T,
			["109928123357793"] = _T,
			["110355011987939"] = _T,
			["110466971021611"] = _T,
			["111223305405046"] = _T,
			["111920872708571"] = _T,
			["112166042383605"] = _T,
			["112633191985365"] = _T,
			["112840768179724"] = _T,
			["113255068724446"] = _T,
			["115244153053858"] = _T,
			["117042998468241"] = _T,
			["117070354890871"] = _T,
			["117207742458428"] = _T,
			["117886494230451"] = _T,
			["118907603246885"] = _T,
			["119752564209631"] = _T,
			["121108316060822"] = _T,
			["121216847022485"] = _T,
			["121571390309073"] = _T,
			["122812055447896"] = _T,
			["123047897844134"] = _T,
			["123812278891591"] = _T,
			["124706657239027"] = _T,
			["124735239320776"] = _T,
			["125224839697689"] = _T,
			["126081405469607"] = _T,
			["126497551689502"] = _T,
			["126527634689050"] = _T,
			["126626340093785"] = _T,
			["126751859125353"] = _T,
			["128241974219045"] = _T,
			["129784271201071"] = _T,
			["130012819736632"] = _T,
			["130585295123651"] = _T,
			["130593238885843"] = _T,
			["132817836308238"] = _T,
			["133002120549396"] = _T,
			["133881825716964"] = _T,
			["133963973694098"] = _T,
			["134838390519433"] = _T,
			["135002183282873"] = _T,
			["135403091566760"] = _T,
			["135727476735024"] = _T,
			["136365031119137"] = _T,
			["137504605181913"] = _T,
			["137688077908355"] = _T,
			["137795837089724"] = _T,
			["137846825408335"] = _T,
			["138045669415653"] = _T,
			["138720291317243"] = _T,
			["139369275981139"] = _T,
			["117187218825161"] = _T,
			["105221485497534"] = _T,
			["86868198964957"] = _T,
			["134758728973154"] = _T,
			["132636403911470"] = _T,
			["125350153877085"] = _T,
			["2874840706"] = _T,
			["110850539331763"] = _T,
			["72042024"] = _T,
			["102746205979822"] = _T,
		}
		local aF = {
			["135181748009911"] = _T,
			["77210283630654"] = _T,
			["108211560927158"] = _T,
			["104192089592095"] = _T,
			["109257644640676"] = _T,
		}
		local aG = {}
		function updateSCPCache()
			local _0 = {}
			local _1 = {}
			local function _2(_2)
				if _2 and not _1[_2] then
					_1[_2] = _T
					_tin(_0, _2)
				end
			end
			local _3 = workspace:FindFirstChild("Map")
			if _3 then
				for _0, _1 in _ip({ "1", "2" }) do
					local _4 = _3:FindFirstChild(_1)
					if _4 then
						for _0, _1 in _ip(_4:GetChildren()) do
							if _1:IsA("Model") then
								_2(_1)
							end
						end
					end
				end
				local function _0(_0)
					return _smt(_0:lower(), "^scp%d*$") ~= nil
				end
				for _1, _3 in _ip(_3:GetChildren()) do
					if _3.Name ~= "1" and _3.Name ~= "2" then
						if _3:IsA("Model") and _0(_3.Name) then
							_2(_3)
						elseif _3:IsA("Folder") or _3:IsA("Model") then
							for _1, _3 in _ip(_3:GetChildren()) do
								if _3:IsA("Model") and _0(_3.Name) then
									_2(_3)
								end
							end
						end
					end
				end
				for _0, _1 in _ip(_3:GetChildren()) do
					if _1:IsA("Model") and _1 ~= localPlayer.Character then
						local _0 = _1:GetAttribute("Cured")
						if _tn(_0) == 3 then
							_2(_1)
						end
					end
				end
			end
			aG = _0
		end
		local aH = nil
		local aI = "Unknown Map"
		function getMapName()
			local aJ = localPlayer and localPlayer:FindFirstChild("PlayerGui")
			local aK = aJ and aJ:FindFirstChild("Darkness")
			local aL = aK and aK:FindFirstChild("Frame")
			local aM = aL and aL:FindFirstChild("MapInfo")
			local aN = aM and aM:FindFirstChild("MapTitle")
			local _1 = aN and aN.Text
			if _1 and _1 ~= "" then
				if _1:upper() == "NOSTROMO" then
					return "Loading..."
				end
				return _1
			end
			local _2 = workspace:FindFirstChild("Map")
			if not _2 then
				aH = nil
				aI = "Unknown Map"
				return aI
			end
			local _3 = _2:FindFirstChildOfClass("Model") or _2:FindFirstChildOfClass("Folder") or _2
			if _3 == aH and aI ~= "Unknown Map" then
				return aI
			end
			aH = _3
			if _2:FindFirstChild("HooksMeat", _T) then
				aI = "BLOODBATH! Club"
				return aI
			end
			if _2:FindFirstChild("Rooftop", _T) then
				aI = "Mercy Hospital Rooftop"
				return aI
			end
			if _2:FindFirstChild("inviswallasylum", _T) then
				aI = "Mount Massive Asylum"
				return aI
			end
			if _2:FindFirstChild("Tesla", _T) then
				aI = "Site 68"
				return aI
			end
			if _2:FindFirstChild("Breakwater", _T) then
				aI = "The Bay Harbor"
				return aI
			end
			if _2:FindFirstChild("RockVar0", _T) then
				aI = "Woodview Cabin"
				return aI
			end
			local _4 = _2:FindFirstChild("Model", _T)
			if _4 then
				local _0 = (_4:GetPivot()).Position
				if ((_0 - _vn(-811.4, 212.8, -7774.5))).Magnitude < 100 then
					aI = "Firelink Shrine"
					return aI
				end
				if ((_0 - _vn(1114.67, -16.92, -12.99))).Magnitude < 100 then
					aI = "Valdelobos Village"
					return aI
				end
			end
			aI = "Unknown Map"
			return aI
		end
		function applyBlockInteractions()
			_pc(function()
				local _0 = (game:GetService("ReplicatedStorage")):FindFirstChild("Remotes")
				_0 = _0 and _0:FindFirstChild("Window")
				_0 = _0 and _0:FindFirstChild("VaultEvent")
				if _0 then
					for _1, _2 in _ip(cachedVaults) do
						if _2 and _2.Parent then
							for _1, _2 in _ip(_2:GetDescendants()) do
								if _2.Name == "VaultTrigger" then
									_0:FireServer(_2, _T)
								end
							end
						end
					end
				end
			end)
			_pc(function()
				local _0 = (game:GetService("ReplicatedStorage")):FindFirstChild("Remotes")
				_0 = _0 and _0:FindFirstChild("Pallet")
				_0 = _0 and _0:FindFirstChild("PalletSlideEvent")
				if _0 then
					for _1, _2 in _ip(cachedPallets) do
						if _2 and _2.Parent then
							for _1, _2 in _ip(_2:GetDescendants()) do
								if _2.Name == "PalletPointSlide" or _2.Name:find("Slide") then
									_0:FireServer(_2, _T)
								end
							end
						end
					end
				end
			end)
		end
		function releaseBlockInteractions()
			_pc(function()
				local _0 = (game:GetService("ReplicatedStorage")):FindFirstChild("Remotes")
				_0 = _0 and _0:FindFirstChild("Window")
				_0 = _0 and _0:FindFirstChild("VaultCompleteEvent")
				if _0 then
					local _1 = workspace:FindFirstChild("Map")
					local _2 = _1 or workspace
					for _1, _2 in _ip(_2:GetDescendants()) do
						if _2.Name == "VaultTrigger" then
							_0:FireServer(_2, _F)
						end
					end
				end
			end)
			_pc(function()
				local _0 = (game:GetService("ReplicatedStorage")):FindFirstChild("Remotes")
				_0 = _0 and _0:FindFirstChild("Pallet")
				_0 = _0 and _0:FindFirstChild("PalletSlideCompleteEvent")
				if _0 then
					for _1, _2 in _ip(cachedPallets) do
						if _2 and _2.Parent then
							for _1, _2 in _ip(_2:GetDescendants()) do
								if _2.Name == "PalletPointSlide" or _2.Name:find("Slide") then
									_0:FireServer(_2)
								end
							end
						end
					end
				end
			end)
		end
		function scanMapObjects()
			local _0, _1, _2, _3, _4, _5 = {}, {}, {}, {}, {}, {}
			local _6 = {}
			_pc(updateSCPCache)
			_pc(function()
				J = {}
				K = {}
			end)
			local _7 = Players:GetPlayers()
			local _8 = {}
			for _0, _1 in _ip(_7) do
				if _1.Character then
					_8[_1.Character] = _T
				end
			end
			local _9 = workspace:FindFirstChild("Map")
			local _10 = _9 and _9:GetDescendants() or workspace:GetDescendants()
			for _7, _9 in _ip(_10) do
				if _7 % 2000 == 0 then
					_tkw()
				end
				local _10 = _9.Name
				if _10 == "Generator" and _9:IsA("Model") then
					_tin(_0, _9)
				elseif _10 == "Palletwrong" then
					_tin(_2, _9)
				elseif
					_10 == "Window"
					or (_10:lower()):find("window")
					or _10 == "Vault"
					or (_10:lower()):find("vault")
				then
					local _0 = _F
					local _1 = _F
					local _2 = _F
					for _3, _4 in _ip(_9:GetDescendants()) do
						local _5 = _4.Name:lower()
						if _5 == "bottom" then
							_0 = _T
						elseif _5 == "inviswall" then
							_1 = _T
						elseif _5 == "vaulttrigger" then
							_2 = _T
						end
					end
					if _0 and (_1 and _2) then
						_tin(_3, _9)
					end
				elseif _10 == "BloodEffect" and _9:IsA("BasePart") then
					_tin(_4, _9)
				elseif _10 == "Hook" or _10 == "HookPoint" then
					local _0 = _F
					local _2 = _9
					while _2 and _2 ~= workspace do
						if _8[_2] then
							_0 = _T
							break
						end
						_2 = _2.Parent
					end
					if not _0 then
						local _0 = nil
						if _9:IsA("BasePart") then
							_0 = _9
						elseif _9:IsA("Model") or _9:IsA("Folder") then
							_0 = _9:FindFirstChild("HookPoint")
								or _9.PrimaryPart
								or _9:FindFirstChild("Handle")
								or _9:FindFirstChildWhichIsA("BasePart")
						end
						if _0 and not _6[_0] then
							_6[_0] = _T
							_tin(_1, _0)
						end
					end
				elseif _10 == "Gate" then
					_tin(_5, _9)
				end
			end
			cachedGenerators = _0
			cachedHooks = _1
			cachedPallets = _2
			cachedVaults = _3
			cachedBloodEffects = _4
			cachedGates = _5
			_pc(function()
				if writefile then
					local _0 = _2[1]
					if _0 then
						local _1 = "Pallet Name: "
							.. (_ts(_0.Name) .. (" | Class: " .. (_ts(_0.ClassName) .. "\nChildren:\n")))
						local _2 = _0:GetChildren()
						for _0, _2 in _ip(_2) do
							_1 = _1 .. _sf("[%d] Name: %s | Class: %s\n", _0, _ts(_2.Name), _ts(_2.ClassName))
						end
						writefile("KAT_Pallet_Structure.txt", _1)
					end
					local _1 = _3[1]
					if _1 then
						local _0 = "Vault Name: "
							.. (_ts(_1.Name) .. (" | Class: " .. (_ts(_1.ClassName) .. "\nChildren:\n")))
						local _2 = _1:GetChildren()
						for _1, _2 in _ip(_2) do
							_0 = _0 .. _sf("[%d] Name: %s | Class: %s\n", _1, _ts(_2.Name), _ts(_2.ClassName))
						end
						writefile("KAT_Vault_Structure.txt", _0)
					end
				end
			end)
		end
		aq = function()
			for _0, _1 in _pr(ActiveESP.Players) do
				_1.LastESPStyle = nil
			end
			for _0, _1 in _pr({
				ActiveESP.Generators,
				ActiveESP.Hooks,
				ActiveESP.Pallets,
				ActiveESP.Vaults,
				ActiveESP.BloodEffects,
				ActiveESP.Gates,
				ActiveESP.SCPs,
			}) do
				for _0, _1 in _pr(_1) do
					_1.LastESPStyle = nil
				end
			end
		end
		function createPlayerESP(_0)
			if ActiveESP.Players[_0] then
				return
			end
			local _1 = _iw("Highlight")
			_1.FillTransparency = 0.6
			_1.OutlineTransparency = 0.1
			_1.Enabled = _F
			_1.Parent = highlightParent
			local _2 = _iw("BillboardGui")
			_2.AlwaysOnTop = _T
			_2.StudsOffset = _vn(0, 3.5, 0)
			_2.Enabled = _F
			_2.Parent = billboardParent
			local _3 = _iw("Frame")
			_3.Name = "Container"
			_3.BackgroundTransparency = 1
			_3.BorderSizePixel = 0
			_3.Parent = _2
			local _4 = _iw("UICorner")
			_4.CornerRadius = UDim.new(0, 6)
			_4.Parent = _3
			local _5 = _iw("UIStroke")
			_5.Thickness = 1
			_5.Transparency = 1
			_5.Parent = _3
			local _6 = _iw("TextLabel")
			_6.BackgroundTransparency = 1
			_6.TextColor3 = _cr(255, 255, 255)
			_6.Font = Enum.Font.GothamBold
			_6.TextStrokeTransparency = 0.4
			_6.Parent = _3
			local _7 = _iw("TextLabel")
			_7.BackgroundTransparency = 1
			_7.TextColor3 = _cr(220, 220, 220)
			_7.Font = Enum.Font.Gotham
			_7.TextStrokeTransparency = 0.5
			_7.Parent = _3
			ActiveESP.Players[_0] = {
				Highlight = _1,
				Billboard = _2,
				Container = _3,
				ContainerStroke = _5,
				NameLabel = _6,
				InfoLabel = _7,
				Tracer = nil,
				CurrentCharacter = nil,
				LastAuraEnabled = nil,
				LastHighlightColor = nil,
				LastBillboardEnabled = nil,
				LastNameText = nil,
				LastNameColor = nil,
				LastInfoText = nil,
				LastHookedProgressVal = nil,
				LastHookedChangeTime = 0,
				LastESPStyle = nil,
				LastIsMobile = nil,
			}
		end
		local function aJ(_0, _1)
			local _2 = _0.Tracer
			if not _2 then
				return
			end
			_pc(function()
				if type(_2) == "table" then
					if not _2.Remove then
						for _0, _2 in _pr(_2) do
							_2.Visible = _1
						end
					else
						_2.Visible = _1
					end
				else
					_2.Visible = _1
				end
			end)
		end
		function removePlayerESP(_0)
			local _1 = ActiveESP.Players[_0]
			if _1 then
				if _1.Highlight then
					_pc(function()
						_1.Highlight:Destroy()
					end)
				end
				if _1.Billboard then
					_pc(function()
						_1.Billboard:Destroy()
					end)
				end
				if _1.Tracer then
					_pc(function()
						if type(_1.Tracer) == "table" then
							if _1.Tracer.Remove then
								_1.Tracer:Remove()
							else
								for _0, _1 in _pr(_1.Tracer) do
									_pc(function()
										_1:Remove()
									end)
								end
							end
						else
							_1.Tracer:Destroy()
						end
					end)
					_1.Tracer = nil
				end
				ActiveESP.Players[_0] = nil
			end
		end
		local aK = nil
		local function aL()
			if aK then
				if aK.Highlight then
					_pc(function()
						aK.Highlight:Destroy()
					end)
				end
				if aK.Billboard then
					_pc(function()
						aK.Billboard:Destroy()
					end)
				end
				if aK.Tracer then
					_pc(function()
						aK.Tracer:Remove()
					end)
				end
				aK = nil
			end
		end
		local function aM()
			if not u.GeneratorESP.Enabled then
				aL()
				return
			end
			local _0 = Workspace:FindFirstChild("GunDrop", _T)
			if not _0 then
				for _1, _2 in _ip(Workspace:GetChildren()) do
					if _2:IsA("Tool") and _2.Name == "Gun" then
						_0 = _2
						break
					end
				end
			end
			if not _0 then
				aL()
				return
			end
			if not aK then
				aK = { Highlight = nil, Billboard = nil, Tracer = nil }
				if u.HighlightsEnabled or (u.GeneratorESP and u.GeneratorESP.Aura) then
					local _0 = _iw("Highlight")
					_0.Name = "MM2_GunDrop_Highlight"
					_0.FillColor = u.ESPColors and u.ESPColors.Generator or _cr(255, 215, 0)
					_0.OutlineColor = _cr(255, 255, 255)
					_0.FillTransparency = 0.4
					_0.OutlineTransparency = 0.1
					_0.Parent = game:GetService("CoreGui") or Workspace
					aK.Highlight = _0
				end
				if u.ESPTracers and Drawing then
					_pc(function()
						local _0 = Drawing.new("Line")
						_0.Thickness = 2
						_0.Transparency = 1
						_0.Color = u.ESPColors and u.ESPColors.Generator or _cr(255, 215, 0)
						_0.Visible = _F
						aK.Tracer = _0
					end)
				end
			end
			local _1 = _0:FindFirstChild("Handle") or _0
			if aK.Highlight then
				aK.Highlight.Adornee = _0
				aK.Highlight.Enabled = _T
			end
			local _2 = not (u.GeneratorESP and u.GeneratorESP.NoText)
			if _2 then
				local _2 = _0:FindFirstChild("MM2_GunDrop_Billboard")
				if not _2 then
					_2 = _iw("BillboardGui")
					_2.Name = "MM2_GunDrop_Billboard"
					_2.AlwaysOnTop = _T
					_2.Size = _un(0, 160, 0, 40)
					_2.StudsOffset = _vn(0, 2, 0)
					local _1 = _iw("TextLabel")
					_1.Name = "Label"
					_1.Size = _un(1, 0, 1, 0)
					_1.BackgroundTransparency = 1
					_1.TextColor3 = u.ESPColors and u.ESPColors.Generator or _cr(255, 215, 0)
					_1.TextSize = 14
					_1.Font = Enum.Font.GothamBold
					_1.TextStrokeTransparency = 0.2
					_1.TextStrokeColor3 = _cr(0, 0, 0)
					_1.Parent = _2
					_2.Parent = _0
				end
				local _3 = _2:FindFirstChild("Label")
				if _3 then
					local _0 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
					local _2 = ""
					if _0 and _1:IsA("BasePart") then
						local _3 = _mf(((_1.Position - _0.Position)).Magnitude)
						_2 = " [" .. (_3 .. "m]")
					end
					_3.Text = "Dropped Gun" .. _2
				end
				_2.Enabled = _T
				aK.Billboard = _2
			else
				local _1 = _0:FindFirstChild("MM2_GunDrop_Billboard")
				if _1 then
					_1.Enabled = _F
				end
			end
			if aK.Tracer and _1:IsA("BasePart") then
				local _0, _2 = l:WorldToViewportPoint(_1.Position)
				if _2 then
					aK.Tracer.From = _v2(l.ViewportSize.X / 2, l.ViewportSize.Y)
					aK.Tracer.To = _v2(_0.X, _0.Y)
					aK.Tracer.Visible = _T
				else
					aK.Tracer.Visible = _F
				end
			end
		end
		local aN = _F
		function updatePlayersESP()
			if isSpectating() then
				if not aN then
					for _0, _1 in _ip(Players:GetPlayers()) do
						if _1 ~= localPlayer then
							local _0 = ActiveESP.Players[_1]
							if _0 then
								if _0.LastAuraEnabled ~= _F then
									_0.Highlight.Enabled = _F
									_0.LastAuraEnabled = _F
								end
								if _0.LastBillboardEnabled ~= _F then
									_0.Billboard.Enabled = _F
									_0.LastBillboardEnabled = _F
								end
								if _0.Tracer then
									_0.Tracer.Visible = _F
								end
								_0.CurrentCharacter = nil
							end
						end
					end
					aN = _T
				end
				return
			end
			if not u.MasterESP or (not u.KillerESP.Enabled and not u.SurvivorESP.Enabled) then
				if not aN then
					for _0, _1 in _ip(Players:GetPlayers()) do
						if _1 ~= localPlayer then
							local _0 = ActiveESP.Players[_1]
							if _0 then
								if _0.LastAuraEnabled ~= _F then
									_0.Highlight.Enabled = _F
									_0.LastAuraEnabled = _F
								end
								if _0.LastBillboardEnabled ~= _F then
									_0.Billboard.Enabled = _F
									_0.LastBillboardEnabled = _F
								end
								if _0.Tracer then
									_0.Tracer.Visible = _F
								end
								_0.CurrentCharacter = nil
							end
						end
					end
					aN = _T
				end
				return
			end
			aN = _F
			local _0 = u.ESPStyle or "Standard"
			for _1, _2 in _ip(Players:GetPlayers()) do
				if _2 == localPlayer then
					continue
				end
				createPlayerESP(_2)
				local _3 = ActiveESP.Players[_2]
				if not _3 then
					continue
				end
				local _4 = _2.Character
				local _5 = _4 and _4:FindFirstChildOfClass("Humanoid")
				local _6 = _5 and _5.Health <= 0
				local _7 = _4 and _4:FindFirstChild("HumanoidRootPart")
				if _6 or not _7 or not _4 or not _4.Parent then
					if _3.LastAuraEnabled ~= _F then
						_3.Highlight.Enabled = _F
						_3.LastAuraEnabled = _F
					end
					if _3.LastBillboardEnabled ~= _F then
						_3.Billboard.Enabled = _F
						_3.LastBillboardEnabled = _F
					end
					if _3.Tracer then
						aJ(_3, _F)
					end
					_3.CurrentCharacter = nil
					continue
				end
				local _8 = _F
				local _9 = _F
				local _10 = _F
				local aO = _2:GetAttribute("Role")
				local aP = _2:FindFirstChild("Backpack")
				local aQ = aP and (aP:FindFirstChild("Gun") or aP:FindFirstChild("Revolver"))
				local aR = aP and aP:FindFirstChild("Knife")
				if _4 then
					aQ = aQ or _4:FindFirstChild("Gun") or _4:FindFirstChild("Revolver")
					aR = aR or _4:FindFirstChild("Knife")
				end
				if aO == "Murderer" or (not aO and aR) then
					_8 = _T
				elseif aO == "Sheriff" or aO == "Hero" or (not aO and aQ) then
					_10 = _T
				else
					_9 = _T
				end
				_3.IsKiller = _8
				_3.IsSurvivor = _9
				_3.IsCuredZombie = _10
				local aS = _F
				local aT = _cr(255, 255, 255)
				local aU = _F
				local aV = _F
				if _4 then
					local _0 = ax(_4, "Knocked")
					if _0 == _T or (_ts(_0)):lower() == "true" or _0 == 1 then
						aU = _T
					end
					local _1 = ax(_4, "IsHooked") == _T or _4:GetAttribute("IsHooked") == _T
					if _1 then
						aV = _T
					else
						local _0 = ax(_4, "HookedProgress")
						if _0 and _tn(_0) then
							local _1 = _tn(_0)
							if _3.LastHookedProgressVal == nil then
								_3.LastHookedProgressVal = _1
								_3.LastHookedChangeTime = 0
							elseif _3.LastHookedProgressVal ~= _1 then
								_3.LastHookedProgressVal = _1
								_3.LastHookedChangeTime = os.clock()
							end
							if os.clock() - (_3.LastHookedChangeTime or 0) < 2 then
								aV = _T
							end
						else
							_3.LastHookedProgressVal = nil
						end
					end
				end
				local aW = getDistance(_2, _7)
				local aX = aW <= u.ESPRange
				if _10 and (u.SurvivorESP.Enabled and aX) then
					aS = _T
					aT = getESPColor("Sheriff")
				elseif _8 and (u.KillerESP.Enabled and aX) then
					aS = _T
					aT = getESPColor("Murderer")
				elseif _9 and (u.SurvivorESP.Enabled and aX) then
					aS = _T
					aT = getESPColor("SurvivorHealthy")
				end
				if aS and (_7 and _4) then
					if _3.CurrentCharacter ~= _4 then
						_3.Highlight.Adornee = _4
						_3.Billboard.Adornee = _7
						_3.CurrentCharacter = _4
					end
					local _1 = _8 and u.KillerESP.Aura or _9 and u.SurvivorESP.Aura or _10 and u.SurvivorESP.Aura
					local _5 = _F
					if _4.Parent and _4.Parent ~= workspace then
						if _4.Parent:IsA("Model") and _4.Parent:FindFirstChildOfClass("Humanoid") then
							_5 = _T
						elseif (_4.Parent.Name:lower()):find("carry") or (_4.Parent.Name:lower()):find("carried") then
							_5 = _T
						end
					end
					if _9 and _5 then
						_1 = _F
					end
					local _6 = 1
					local aY = u.ESPDistanceFade and u.ESPDistanceFadePlayers
					if aY and aW then
						if aW >= u.ESPFadeMax then
							_6 = 0
						elseif aW > u.ESPFadeStart then
							local _0 = u.ESPFadeMax - u.ESPFadeStart
							local _1 = aW - u.ESPFadeStart
							_6 = 1 - (_1 / _0)
						end
					end
					local aZ = 0.6
					local a0 = 0.1
					if _0 ~= "Old" and (n or _0 == "Compact" or _0 == "Minimal") then
						aZ = 0.8
						a0 = 0.4
					end
					local a1 = _1
					if aY then
						aZ = 1 - ((1 - aZ) * _6)
						a0 = 1 - ((1 - a0) * _6)
						a1 = _1 and (_6 > 0.01)
					end
					if _3.LastAuraEnabled ~= a1 then
						_3.Highlight.Enabled = a1
						_3.LastAuraEnabled = a1
					end
					if _3.LastHighlightColor ~= aT then
						_3.Highlight.FillColor = aT
						_3.Highlight.OutlineColor = aT
						_3.LastHighlightColor = aT
					end
					if _3.Highlight.FillTransparency ~= aZ then
						_3.Highlight.FillTransparency = aZ
					end
					if _3.Highlight.OutlineTransparency ~= a0 then
						_3.Highlight.OutlineTransparency = a0
					end
					local a2 = 1 - _6
					if _3.NameLabel.TextTransparency ~= a2 then
						_3.NameLabel.TextTransparency = a2
						_3.NameLabel.TextStrokeTransparency = 1 - (0.6 * _6)
					end
					if _3.InfoLabel.TextTransparency ~= a2 then
						_3.InfoLabel.TextTransparency = a2
						_3.InfoLabel.TextStrokeTransparency = 1 - (0.5 * _6)
					end
					if u.ESPBackground then
						local _0 = u.ESPBackground and 0.55 or 1
						local _1 = u.ESPBackground and 0.4 or 1
						if aY then
							_0 = 1 - ((1 - _0) * _6)
							_1 = 1 - ((1 - _1) * _6)
						end
						if _3.Container.BackgroundTransparency ~= _0 then
							_3.Container.BackgroundTransparency = _0
						end
						if _3.ContainerStroke.Transparency ~= _1 then
							_3.ContainerStroke.Transparency = _1
						end
					end
					if _3.LastESPStyle ~= _0 or _3.LastIsMobile ~= n or _3.LastESPBackground ~= u.ESPBackground then
						_3.LastESPStyle = _0
						_3.LastIsMobile = n
						_3.LastESPBackground = u.ESPBackground
						if _0 == "Old" then
							_3.Billboard.Size = _un(0, 200, 0, 70)
							_3.Container.Size = _un(1, 0, 1, 0)
							_3.Container.BackgroundTransparency = 1
							_3.ContainerStroke.Transparency = 1
							_3.NameLabel.Size = _un(1, 0, 0.4, 0)
							_3.NameLabel.Position = _un(0, 0, 0, 0)
							_3.NameLabel.TextSize = 15
							_3.NameLabel.Visible = _T
							_3.InfoLabel.Size = _un(1, 0, 0.6, 0)
							_3.InfoLabel.Position = _un(0, 0, 0.4, 0)
							_3.InfoLabel.TextSize = 13
							_3.InfoLabel.Visible = _T
						elseif _0 == "Standard" then
							_3.Billboard.Size = n and _un(0, 130, 0, 42) or _un(0, 180, 0, 50)
							_3.Container.Size = _un(1, 0, 1, 0)
							_3.Container.BackgroundColor3 = _cr(10, 11, 18)
							_3.Container.BackgroundTransparency = u.ESPBackground and 0.55 or 1
							_3.ContainerStroke.Color = _cr(45, 40, 75)
							_3.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_3.NameLabel.Size = _un(1, 0, 0.45, 0)
							_3.NameLabel.Position = _un(0, 0, 0.05, 0)
							_3.NameLabel.TextSize = n and 11 or 13
							_3.NameLabel.Visible = _T
							_3.InfoLabel.Size = _un(1, 0, 0.45, 0)
							_3.InfoLabel.Position = _un(0, 0, 0.5, 0)
							_3.InfoLabel.TextSize = n and 9 or 11
							_3.InfoLabel.Visible = _T
						elseif _0 == "Compact" then
							_3.Billboard.Size = n and _un(0, 110, 0, 18) or _un(0, 145, 0, 22)
							_3.Container.Size = _un(1, 0, 1, 0)
							_3.Container.BackgroundColor3 = _cr(10, 11, 18)
							_3.Container.BackgroundTransparency = u.ESPBackground and 0.5 or 1
							_3.ContainerStroke.Color = _cr(45, 40, 75)
							_3.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_3.NameLabel.Size = _un(1, 0, 1, 0)
							_3.NameLabel.Position = _un(0, 0, 0, 0)
							_3.NameLabel.TextSize = n and 9 or 11
							_3.NameLabel.Visible = _T
							_3.InfoLabel.Visible = _F
						elseif _0 == "Minimal" then
							_3.Billboard.Size = n and _un(0, 42, 0, 16) or _un(0, 52, 0, 20)
							_3.Container.Size = _un(1, 0, 1, 0)
							_3.Container.BackgroundColor3 = _cr(10, 11, 18)
							_3.Container.BackgroundTransparency = u.ESPBackground and 0.5 or 1
							_3.ContainerStroke.Color = _cr(45, 40, 75)
							_3.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_3.NameLabel.Size = _un(1, 0, 1, 0)
							_3.NameLabel.Position = _un(0, 0, 0, 0)
							_3.NameLabel.TextSize = n and 9 or 11
							_3.NameLabel.Visible = _T
							_3.InfoLabel.Visible = _F
						end
					end
					if _0 == "Aura Only" then
						if _3.LastBillboardEnabled ~= _F then
							_3.Billboard.Enabled = _F
							_3.LastBillboardEnabled = _F
						end
					else
						local _1 = (_8 and u.KillerESP.ShowName) or ((_9 or _10) and u.SurvivorESP.ShowName)
						if _1 == nil then
							_1 = _T
						end
						local _5 = _1 and (_2.DisplayName or _2.Name) or ""
						if
							_1
							and (
								u.SurvivorESP.CensorNames or (
									u.HideLivePlayersMode and u.HideLivePlayersMode ~= "Normal"
								)
							)
						then
							_5 = "[Hidden]"
						end
						local _6 = _sf("%dm", aW)
						local a3 = "Healed"
						if aU then
							a3 = "Knocked"
						elseif aV then
							a3 = "Hooked"
						else
							local _0, _1 = getPlayerHealthPercent(_2)
							if _0 < _1 then
								a3 = "Injured"
							end
						end
						local a4 = 0
						if _9 then
							local _0 = workspace:FindFirstChild(_2.Name)
							if _0 then
								local _1 = _0:GetAttribute("HookCount")
								if _1 ~= nil then
									a4 = _tn(_1) or 0
								else
									local _1 = _0:FindFirstChild("HookCount")
									if _1 and _1.Value ~= nil then
										a4 = _tn(_1.Value) or 0
									end
								end
							end
							if a4 == 0 and _4 then
								local _0 = _4:GetAttribute("HookCount")
								if _0 ~= nil then
									a4 = _tn(_0) or 0
								else
									local _0 = _4:FindFirstChild("HookCount")
									if
										_0 and (_0:IsA("ValueObject") or _0:IsA("NumberValue") or _0:IsA("IntValue"))
									then
										a4 = _tn(_0.Value) or 0
									end
								end
							end
						end
						local a5 = ""
						local a6 = ""
						if _0 == "Old" or _0 == "Standard" then
							a5 = _5
							local _1 = ""
							local _3 = (_0 == "Old") and "\n" or "  "
							local _4 = (_8 and u.KillerESP.Distance) or ((_9 or _10) and u.SurvivorESP.Distance)
							if _4 then
								_1 = _1 .. _sf("[%d meters]" .. _3, aW)
							end
							local _6 = _2:GetAttribute("Role")
							if _8 then
								_1 = _1 .. ("Murderer" .. _3)
							elseif _6 == "Hero" then
								_1 = _1 .. ("Hero" .. _3)
							elseif _10 then
								_1 = _1 .. ("Sheriff" .. _3)
							elseif _9 then
								_1 = _1 .. ("Innocent" .. _3)
							end
							a6 = _1
						elseif _0 == "Compact" then
							local _0 = (_8 and u.KillerESP.Distance) or ((_9 or _10) and u.SurvivorESP.Distance)
							local _1 = _0 and ("[" .. (_6 .. "] ")) or ""
							local _3 = _2:GetAttribute("Role")
							if _8 then
								a5 = _sf("%s%s (Murderer)", _1, _5)
							elseif _3 == "Hero" then
								a5 = _sf("%s%s (Hero)", _1, _5)
							elseif _10 then
								a5 = _sf("%s%s (Sheriff)", _1, _5)
							else
								a5 = _sf("%s%s (Innocent)", _1, _5)
							end
						elseif _0 == "Minimal" then
							local _0 = (_8 and u.KillerESP.Distance) or ((_9 or _10) and u.SurvivorESP.Distance)
							if _0 then
								a5 = _sf("[%s]", _6)
							else
								if _1 then
									a5 = _5:sub(1, 4)
								else
									a5 = ""
								end
							end
						end
						local a7 = _T
						if _0 == "Minimal" or _0 == "Compact" then
							if a5 == "" then
								a7 = _F
							end
						else
							if a5 == "" and a6:gsub("%s+", "") == "" then
								a7 = _F
							end
						end
						if _3.LastBillboardEnabled ~= a7 then
							_3.Billboard.Enabled = a7
							_3.LastBillboardEnabled = a7
						end
						if _3.LastNameText ~= a5 then
							_3.NameLabel.Text = a5
							_3.LastNameText = a5
						end
						if _3.LastNameColor ~= aT then
							_3.NameLabel.TextColor3 = aT
							_3.LastNameColor = aT
						end
						if _0 == "Standard" or _0 == "Old" then
							if _3.LastInfoText ~= a6 then
								_3.InfoLabel.Text = a6
								_3.LastInfoText = a6
							end
							local _0 = _T
							if u.TracerTarget == "Killers Only" then
								_0 = _8
							elseif u.TracerTarget == "Survivors Only" then
								_0 = _9
							end
							local _1 = u.ESPTracers and (aS and (_7 and (_4 and _0)))
							local _5 = _3.Tracer
							if _1 then
								local _0 = workspace.CurrentCamera
								local _1, _4 = _0:WorldToViewportPoint(_7.Position)
								if _4 then
									local _4 = _v2(_0.ViewportSize.X / 2, _0.ViewportSize.Y)
									if u.TracerOrigin == "Center" then
										_4 = _v2(_0.ViewportSize.X / 2, _0.ViewportSize.Y / 2)
									elseif u.TracerOrigin == "Top" then
										_4 = _v2(_0.ViewportSize.X / 2, 0)
									end
									local _6 = _v2(_1.X, _1.Y)
									local _7 = 1
									if u.ESPDistanceFade and aW then
										if aW >= u.ESPFadeMax then
											_7 = 0
										elseif aW > u.ESPFadeStart then
											local _0 = u.ESPFadeMax - u.ESPFadeStart
											local _1 = aW - u.ESPFadeStart
											_7 = 1 - (_1 / _0)
										end
									end
									local _8 = aT
									if u.TracerColorMode == "Custom" then
										_8 = getESPColor("Tracer")
									end
									local _9 = 0.8
									if u.ESPDistanceFade and u.ESPDistanceFadeTracers then
										_9 = 0.8 * _7
									end
									local _10 = _9 > 0.01
									if Drawing then
										local _0 = _F
										if not _5 or type(_5) ~= "table" or _5.Remove then
											_0 = _T
										elseif u.TracerStyle == "Arrow" and (not _5.Left or not _5.Right) then
											_0 = _T
										elseif u.TracerStyle == "Line" and (_5.Left or _5.Right) then
											_0 = _T
										end
										if _0 then
											if _5 then
												_pc(function()
													if type(_5) == "table" then
														if _5.Remove then
															_5:Remove()
														else
															for _0, _1 in _pr(_5) do
																_pc(function()
																	_1:Remove()
																end)
															end
														end
													else
														_pc(function()
															_5:Destroy()
														end)
													end
												end)
											end
											if u.TracerStyle == "Arrow" then
												_5 = {
													Line = Drawing.new("Line"),
													Left = Drawing.new("Line"),
													Right = Drawing.new("Line"),
												}
												_5.Line.Thickness = 1.5
												_5.Left.Thickness = 1.5
												_5.Right.Thickness = 1.5
											else
												_5 = { Line = Drawing.new("Line") }
												_5.Line.Thickness = 1.5
											end
											_3.Tracer = _5
										end
										for _0, _1 in _pr(_5) do
											_1.Color = _8
											_1.Transparency = _9
											_1.Visible = _10
										end
										if _10 then
											if u.TracerStyle == "Arrow" then
												local _0 = ((_6 - _4)).Unit
												if _0.Magnitude > 0 then
													local _1 = _v2(-_0.Y, _0.X)
													local _2 = 10
													local _3 = _6 - _0 * _2
													local _7 = _3 + _1 * (_2 * 0.5)
													local _8 = _3 - _1 * (_2 * 0.5)
													_5.Line.From = _4
													_5.Line.To = _3
													_5.Left.From = _6
													_5.Left.To = _7
													_5.Right.From = _6
													_5.Right.To = _8
												else
													_5.Line.From = _4
													_5.Line.To = _6
													_5.Left.Visible = _F
													_5.Right.Visible = _F
												end
											else
												_5.Line.From = _4
												_5.Line.To = _6
											end
										end
									else
										if not _5 or type(_5) ~= "userdata" or _5.Parent == nil then
											if type(_5) == "table" then
												_pc(function()
													for _0, _1 in _pr(_5) do
														_pc(function()
															_1:Remove()
														end)
													end
												end)
											end
											_5 = _iw("Frame")
											_5.Name = "Tracer_" .. _2.Name
											_5.BorderSizePixel = 0
											_5.BackgroundTransparency = 0.2
											_5.AnchorPoint = _v2(0.5, 0.5)
											_5.ZIndex = 2
											_5.Parent = ag
											_3.Tracer = _5
										end
										local _0 = _6 - _4
										local _1 = _0.Magnitude
										local _9 = math.atan2(_0.Y, _0.X)
										local _10 = (_4 + _6) / 2
										_5.Size = _un(0, _1, 0, 1.2)
										_5.Position = _un(0, _10.X, 0, _10.Y)
										_5.Rotation = math.deg(_9)
										_5.BackgroundColor3 = _8
										local a8 = 0.2
										if u.ESPDistanceFade and u.ESPDistanceFadeTracers then
											a8 = 1 - (0.8 * _7)
										end
										_5.BackgroundTransparency = a8
										_5.Visible = a8 < 0.99
									end
								else
									if _5 then
										aJ(_3, _F)
									end
								end
							else
								if _5 then
									aJ(_3, _F)
								end
							end
						end
					end
				else
					if _3.LastAuraEnabled ~= _F then
						_3.Highlight.Enabled = _F
						_3.LastAuraEnabled = _F
					end
					if _3.LastBillboardEnabled ~= _F then
						_3.Billboard.Enabled = _F
						_3.LastBillboardEnabled = _F
					end
					if _3.Tracer then
						aJ(_3, _F)
					end
					_3.CurrentCharacter = nil
				end
			end
			for _0, _1 in _pr(ActiveESP.Players) do
				if not Players:FindFirstChild(_0.Name) then
					removePlayerESP(_0)
				end
			end
			_pc(aM)
		end
		local aO = {
			Generator = {
				espList = function()
					return ActiveESP.Generators
				end,
				isEnabled = function()
					return u.GeneratorESP.Enabled
				end,
				showAura = function()
					return u.GeneratorESP.Aura
				end,
				shouldSkip = function(_0)
					return isGeneratorCompleted(_0)
				end,
				getText = function(_0, _1)
					local _2 = getGeneratorProgress(_0)
					local _3 = ""
					if u.GeneratorESP.ShowProgress then
						_3 = _sf("\nProgress: %d%%", _2)
						if u.GeneratorESP.ShowRepairingCount then
							local _1 = _0:GetAttribute("PlayersRepairingCount") or 0
							_3 = _3 .. _sf(" (%d plyrs)", _1)
						end
					elseif u.GeneratorESP.ShowRepairingCount then
						local _1 = _0:GetAttribute("PlayersRepairingCount") or 0
						_3 = _sf("\nRepairing: %d plyrs", _1)
					end
					local _4 = u.GeneratorESP.NoText and "" or "Generator"
					if u.GeneratorESP.ShowDistance then
						if _4 == "" then
							return _sf("[%dm]%s", _1, _3)
						else
							return _sf("Generator [%dm]%s", _1, _3)
						end
					end
					return _4 .. _3
				end,
			},
			Hook = {
				espList = function()
					return ActiveESP.Hooks
				end,
				isEnabled = function()
					return u.HookESP.Enabled
				end,
				showAura = function()
					return u.HookESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.HookESP.NoText and "" or "Hook"
					if u.HookESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("Hook [%dm]", _1)
					end
					return _2
				end,
			},
			Pallet = {
				espList = function()
					return ActiveESP.Pallets
				end,
				isEnabled = function()
					return u.PalletESP.Enabled
				end,
				showAura = function()
					return u.PalletESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.PalletESP.NoText and "" or "Pallet"
					if u.PalletESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("Pallet [%dm]", _1)
					end
					return _2
				end,
			},
			Vault = {
				espList = function()
					return ActiveESP.Vaults
				end,
				isEnabled = function()
					return u.VaultESP.Enabled
				end,
				showAura = function()
					return u.VaultESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.VaultESP.NoText and "" or "Vault"
					if u.VaultESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("Vault [%dm]", _1)
					end
					return _2
				end,
			},
			BloodEffect = {
				espList = function()
					return ActiveESP.BloodEffects
				end,
				isEnabled = function()
					return u.BloodESP.Enabled
				end,
				showAura = function()
					return u.BloodESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.BloodESP.NoText and "" or "Blood"
					if u.BloodESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("Blood [%dm]", _1)
					end
					return _2
				end,
			},
			Gate = {
				espList = function()
					return ActiveESP.Gates
				end,
				isEnabled = function()
					return u.GateESP.Enabled
				end,
				showAura = function()
					return u.GateESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.GateESP.NoText and "" or "Gate"
					if u.GateESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("Gate [%dm]", _1)
					end
					return _2
				end,
			},
			SCP = {
				espList = function()
					return ActiveESP.SCPs
				end,
				isEnabled = function()
					return u.SCPESP.Enabled
				end,
				showAura = function()
					return u.SCPESP.Aura
				end,
				shouldSkip = function()
					return _F
				end,
				getText = function(_0, _1)
					local _2 = u.SCPESP.NoText and "" or _0.Name:upper()
					if u.SCPESP.ShowDistance then
						return _2 == "" and _sf("[%dm]", _1) or _sf("%s [%dm]", _2, _1)
					end
					return _2
				end,
			},
		}
		local aP = {
			{
				cached = function()
					return cachedGenerators
				end,
				typeKey = "Generator",
			},
			{
				cached = function()
					return cachedHooks
				end,
				typeKey = "Hook",
			},
			{
				cached = function()
					return cachedPallets
				end,
				typeKey = "Pallet",
			},
			{
				cached = function()
					return cachedVaults
				end,
				typeKey = "Vault",
			},
			{
				cached = function()
					return cachedBloodEffects
				end,
				typeKey = "BloodEffect",
			},
			{
				cached = function()
					return cachedGates
				end,
				typeKey = "Gate",
			},
			{
				cached = function()
					return aG
				end,
				typeKey = "SCP",
			},
		}
		function getModelTargetPart(_0)
			if _0:IsA("Model") then
				return _0.PrimaryPart or _0:FindFirstChildWhichIsA("BasePart")
			end
			if _0:IsA("BasePart") then
				return _0
			end
			return nil
		end
		function getVaultHighlightPart(_0)
			local _1 = _0:FindFirstChild("Bottom")
			if not _1 or not _1:IsA("BasePart") then
				local _1 = getModelTargetPart(_0)
				if _1 and _1:IsA("BasePart") then
					return _1
				end
				if _0:IsA("BasePart") then
					return _0
				end
				return _0:FindFirstChildWhichIsA("BasePart") or _0
			end
			local _2 = nil
			local _3 = math.huge
			for _0, _4 in _ip(_0:GetDescendants()) do
				if _4:IsA("BasePart") and (_4 ~= _1 and _4.Name ~= "HumanoidRootPart") then
					if _4.Transparency < 1 then
						local _0 = ((_4.Position - _1.Position)).Magnitude
						if _0 < _3 then
							_3 = _0
							_2 = _4
						end
					end
				end
			end
			return _2 or _1
		end
		function disableMapESPData(_0)
			if _0.LastAuraEnabled ~= _F then
				if _0.Highlight and _0.Highlight:IsA("Highlight") then
					_0.Highlight.Enabled = _F
				elseif _0.Highlight and _0.Highlight:IsA("BoxHandleAdornment") then
					_0.Highlight.Visible = _F
				end
				_0.LastAuraEnabled = _F
			end
			if _0.LastBillboardEnabled ~= _F then
				_0.Billboard.Enabled = _F
				_0.LastBillboardEnabled = _F
			end
		end
		function createModelESP(_0, _1)
			local _2 = aO[_1]
			if not _2 then
				return
			end
			local _3 = _2.espList()
			if _3[_0] then
				return
			end
			local _4 = getESPColor(_1)
			local _5
			if _1 == "Vault" then
				_5 = _iw("BoxHandleAdornment")
				_5.AlwaysOnTop = _T
				_5.ZIndex = 5
				_5.Transparency = 0.6
				_5.Color3 = _4
				_5.Visible = _F
				_5.Parent = highlightParent
			else
				_5 = _iw("Highlight")
				_5.FillTransparency = 0.6
				_5.OutlineTransparency = 0.1
				_5.Enabled = _F
				_5.Parent = highlightParent
			end
			local _6 = _iw("BillboardGui")
			_6.AlwaysOnTop = _T
			_6.StudsOffset = _vn(0, 3.5, 0)
			_6.Enabled = _F
			_6.Parent = billboardParent
			local _7 = _iw("Frame")
			_7.Name = "Container"
			_7.BackgroundTransparency = 1
			_7.BorderSizePixel = 0
			_7.Parent = _6
			local _8 = _iw("UICorner")
			_8.CornerRadius = UDim.new(0, 5)
			_8.Parent = _7
			local _9 = _iw("UIStroke")
			_9.Thickness = 1
			_9.Transparency = 1
			_9.Parent = _7
			local _10 = _iw("TextLabel")
			_10.BackgroundTransparency = 1
			_10.TextColor3 = _4
			_10.Font = Enum.Font.GothamBold
			_10.TextStrokeTransparency = 0.4
			_10.Parent = _7
			local aQ = getModelTargetPart(_0)
			local aR = _0
			if _1 == "Vault" then
				aR = getVaultHighlightPart(_0)
			elseif _1 == "Hook" then
				local _1 = _0
				local _2 = nil
				while _1 and _1 ~= workspace do
					if _1.Name == "Model" and _1:IsA("Model") then
						_2 = _1
						break
					end
					_1 = _1.Parent
				end
				if not _2 then
					_2 = _0:FindFirstChild("Model", _T) or (_0.Parent and _0.Parent:FindFirstChild("Model", _T))
				end
				if _2 then
					aR = _2
				end
			end
			_3[_0] = {
				Highlight = _5,
				Billboard = _6,
				Container = _7,
				ContainerStroke = _9,
				NameLabel = _10,
				TargetPart = aQ,
				TargetAdornee = aR,
				CachedPosition = aQ and aQ.Position or _vn(),
				LastAdornee = nil,
				LastAuraEnabled = nil,
				LastHighlightColor = nil,
				LastBillboardAdornee = nil,
				LastBillboardEnabled = nil,
				LastText = nil,
				LastESPStyle = nil,
				LastIsMobile = nil,
			}
		end
		function removeModelESP(_0, _1)
			local _2 = aO[_1]
			if not _2 then
				return
			end
			local _3 = _2.espList()
			local _4 = _3[_0]
			if _4 then
				if _4.Highlight then
					_pc(function()
						_4.Highlight:Destroy()
					end)
				end
				if _4.Billboard then
					_pc(function()
						_4.Billboard:Destroy()
					end)
				end
				_3[_0] = nil
			end
		end
		local aQ = {}
		function updateMapESP(_0, _1)
			local _2 = aO[_0]
			if not _2 then
				return
			end
			if not u.MasterESP or not _2.isEnabled() then
				if not aQ[_0] then
					local _1 = _2.espList()
					for _0, _1 in _pr(_1) do
						disableMapESPData(_1)
					end
					aQ[_0] = _T
				end
				return
			end
			aQ[_0] = nil
			debug.profilebegin("Helper_UpdateMapESP_" .. _ts(_0))
			local _3 = _2.espList()
			local _4 = getESPColor(_0)
			local _5 = u.ESPStyle or "Standard"
			local _6 = I
			if not _6 then
				local _0 = localPlayer.Character
				_6 = _0 and _0:FindFirstChild("HumanoidRootPart")
			end
			for _1, _7 in _ip(_1) do
				if not _7 or not _7.Parent then
					continue
				end
				if _2.shouldSkip(_7) then
					removeModelESP(_7, _0)
					continue
				end
				createModelESP(_7, _0)
				local _8 = _3[_7]
				if not _8 then
					continue
				end
				local _9 = _4
				local _10 = _8.CachedPosition
				if _0 == "Hook" then
					local _0 = _10
					if _0 then
						for _1, _2 in _ip(Players:GetPlayers()) do
							if _2 ~= localPlayer and _2.Character then
								local _1 = _2.Character
								local _3 = _1:GetAttribute("IsHooked") == _T
								if _3 then
									local _2 = _1:FindFirstChild("HumanoidRootPart")
									if _2 and ((_2.Position - _0)).Magnitude <= 15 then
										_9 = _cr(180, 20, 20)
										break
									end
								end
							end
						end
					end
				elseif _0 == "Pallet" then
					if _8.IsUsed then
						_9 = _cr(90, 70, 40)
					else
						local _0 = _F
						if _7:IsA("Model") or _7:IsA("Folder") then
							_0 = _7:FindFirstChild("PalletPointSlide", _T) ~= nil
						end
						if _0 then
							_8.IsUsed = _T
							_9 = _cr(90, 70, 40)
						end
					end
				end
				local aR = _8.TargetPart
				local aS = _6 and (aR and math.round(((_6.Position - _10)).Magnitude)) or math.huge
				local aT = aS <= u.ESPRange
				if aR and aT then
					local _1 = _8.TargetAdornee
					if _8.LastAdornee ~= _1 then
						_8.Highlight.Adornee = _1
						_8.LastAdornee = _1
						if _0 == "Vault" and (_1 and _1:IsA("BasePart")) then
							_8.Highlight.Size = _1.Size
							_8.Highlight.CFrame = _cf()
						end
					end
					local _3 = _2.showAura()
					local _4 = 1
					local _6 = _F
					if u.ESPDistanceFade and u.ESPDistanceFadeMap then
						if _0 == "Generator" and u.ESPDistanceFadeGenerators then
							_6 = _T
						elseif _0 == "Pallet" and u.ESPDistanceFadePallets then
							_6 = _T
						elseif _0 == "Vault" and u.ESPDistanceFadeVaults then
							_6 = _T
						elseif _0 == "Hook" and u.ESPDistanceFadeHooks then
							_6 = _T
						elseif _0 == "Gate" and u.ESPDistanceFadeGates then
							_6 = _T
						elseif _0 == "SCP" and u.ESPDistanceFadeSCPs then
							_6 = _T
						elseif _0 == "BloodEffect" then
							_6 = _T
						end
					end
					if _6 and aS then
						if aS >= u.ESPFadeMax then
							_4 = 0
						elseif aS > u.ESPFadeStart then
							local _0 = u.ESPFadeMax - u.ESPFadeStart
							local _1 = aS - u.ESPFadeStart
							_4 = 1 - (_1 / _0)
						end
					end
					local _10 = _3
					if _6 then
						_10 = _3 and (_4 > 0.01)
					end
					if _8.LastAuraEnabled ~= _10 then
						if _0 == "Vault" then
							_8.Highlight.Visible = _10
						else
							_8.Highlight.Enabled = _10
						end
						_8.LastAuraEnabled = _10
					end
					if _8.LastHighlightColor ~= _9 then
						if _0 == "Vault" then
							_8.Highlight.Color3 = _9
						else
							_8.Highlight.FillColor = _9
							_8.Highlight.OutlineColor = _9
						end
						_8.LastHighlightColor = _9
					end
					local aU = 0.6
					local aV = 0.1
					if _5 ~= "Old" and (n or _5 == "Compact" or _5 == "Minimal") then
						aU = 0.85
						aV = 0.4
					end
					if _6 then
						aU = 1 - ((1 - aU) * _4)
						aV = 1 - ((1 - aV) * _4)
					end
					if _0 == "Vault" then
						if _8.Highlight.Transparency ~= aU then
							_8.Highlight.Transparency = aU
						end
					else
						if _8.Highlight.FillTransparency ~= aU then
							_8.Highlight.FillTransparency = aU
						end
						if _8.Highlight.OutlineTransparency ~= aV then
							_8.Highlight.OutlineTransparency = aV
						end
					end
					local aW = 1 - _4
					if _8.NameLabel.TextTransparency ~= aW then
						_8.NameLabel.TextTransparency = aW
						_8.NameLabel.TextStrokeTransparency = 1 - (0.5 * _4)
					end
					if u.ESPBackground then
						local _0 = u.ESPBackground and 0.55 or 1
						local _1 = u.ESPBackground and 0.4 or 1
						if _6 then
							_0 = 1 - ((1 - _0) * _4)
							_1 = 1 - ((1 - _1) * _4)
						end
						if _8.Container.BackgroundTransparency ~= _0 then
							_8.Container.BackgroundTransparency = _0
						end
						if _8.ContainerStroke.Transparency ~= _1 then
							_8.ContainerStroke.Transparency = _1
						end
					end
					if _8.LastESPStyle ~= _5 or _8.LastIsMobile ~= n or _8.LastESPBackground ~= u.ESPBackground then
						_8.LastESPStyle = _5
						_8.LastIsMobile = n
						_8.LastESPBackground = u.ESPBackground
						if _5 == "Old" then
							_8.Billboard.Size = _un(0, 150, 0, 45)
							_8.Container.Size = _un(1, 0, 1, 0)
							_8.Container.BackgroundTransparency = 1
							_8.ContainerStroke.Transparency = 1
							_8.NameLabel.Size = _un(1, 0, 1, 0)
							_8.NameLabel.Position = _un(0, 0, 0, 0)
							_8.NameLabel.TextSize = 14
						elseif _5 == "Standard" then
							_8.Billboard.Size = n and _un(0, 100, 0, 20) or _un(0, 130, 0, 26)
							_8.Container.Size = _un(1, 0, 1, 0)
							_8.Container.BackgroundColor3 = _cr(10, 11, 18)
							_8.Container.BackgroundTransparency = u.ESPBackground and 0.55 or 1
							_8.ContainerStroke.Color = _cr(45, 40, 75)
							_8.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_8.NameLabel.Size = _un(1, 0, 1, 0)
							_8.NameLabel.Position = _un(0, 0, 0, 0)
							_8.NameLabel.TextSize = n and 9 or 11
						elseif _5 == "Compact" then
							_8.Billboard.Size = n and _un(0, 80, 0, 16) or _un(0, 100, 0, 20)
							_8.Container.Size = _un(1, 0, 1, 0)
							_8.Container.BackgroundColor3 = _cr(10, 11, 18)
							_8.Container.BackgroundTransparency = u.ESPBackground and 0.5 or 1
							_8.ContainerStroke.Color = _cr(45, 40, 75)
							_8.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_8.NameLabel.Size = _un(1, 0, 1, 0)
							_8.NameLabel.Position = _un(0, 0, 0, 0)
							_8.NameLabel.TextSize = n and 8 or 10
						elseif _5 == "Minimal" then
							_8.Billboard.Size = n and _un(0, 42, 0, 16) or _un(0, 52, 0, 20)
							_8.Container.Size = _un(1, 0, 1, 0)
							_8.Container.BackgroundColor3 = _cr(10, 11, 18)
							_8.Container.BackgroundTransparency = u.ESPBackground and 0.5 or 1
							_8.ContainerStroke.Color = _cr(45, 40, 75)
							_8.ContainerStroke.Transparency = u.ESPBackground and 0.4 or 1
							_8.NameLabel.Size = _un(1, 0, 1, 0)
							_8.NameLabel.Position = _un(0, 0, 0, 0)
							_8.NameLabel.TextSize = n and 8 or 10
						end
					end
					if _5 == "Aura Only" then
						if _8.LastBillboardEnabled ~= _F then
							_8.Billboard.Enabled = _F
							_8.LastBillboardEnabled = _F
						end
					else
						if _8.LastBillboardEnabled ~= _T then
							_8.Billboard.Enabled = _T
							_8.LastBillboardEnabled = _T
						end
						if _8.LastBillboardAdornee ~= aR then
							_8.Billboard.Adornee = aR
							_8.LastBillboardAdornee = aR
						end
						local _1 = ""
						if _5 == "Old" or _5 == "Standard" then
							_1 = _2.getText(_7, aS)
						elseif _5 == "Compact" then
							if _0 == "Generator" then
								local _0 = getGeneratorProgress(_7)
								local _2 = ""
								if u.GeneratorESP.ShowProgress then
									_2 = _sf(" %d%%", _0)
									if u.GeneratorESP.ShowRepairingCount then
										local _0 = _7:GetAttribute("PlayersRepairingCount") or 0
										_2 = _2 .. _sf(" (%dp)", _0)
									end
								elseif u.GeneratorESP.ShowRepairingCount then
									local _0 = _7:GetAttribute("PlayersRepairingCount") or 0
									_2 = _sf(" (%dp)", _0)
								end
								local _3 = u.GeneratorESP.NoText and "" or "Gen"
								if u.GeneratorESP.ShowDistance then
									if _3 == "" then
										_1 = _sf("[%dm]%s", aS, _2)
									else
										_1 = _sf("Gen [%dm]%s", aS, _2)
									end
								else
									_1 = _3 .. _2
								end
							else
								local _2 = _F
								if _0 == "BloodEffect" then
									_2 = u.BloodESP.NoText
								elseif _0 == "SCP" then
									_2 = u.SCPESP.NoText
								else
									local _1 = u[_0 .. "ESP"]
									_2 = _1 and _1.NoText
								end
								local _3 = ""
								if not _2 then
									if _0 == "SCP" then
										_3 = _7.Name:upper()
									else
										local _1 = {
											Hook = "Hook",
											Pallet = "Pallet",
											Vault = "Vault",
											BloodEffect = "Blood",
											Gate = "Gate",
										}
										_3 = _1[_0] or _0
									end
								end
								local _4 = _F
								if _0 == "BloodEffect" then
									_4 = u.BloodESP.ShowDistance
								elseif _0 == "SCP" then
									_4 = u.SCPESP.ShowDistance
								else
									local _1 = u[_0 .. "ESP"]
									_4 = _1 and _1.ShowDistance
								end
								if _4 then
									if _3 == "" then
										_1 = _sf("[%dm]", aS)
									else
										_1 = _sf("%s [%dm]", _3, aS)
									end
								else
									_1 = _3
								end
							end
						elseif _5 == "Minimal" then
							if _0 == "Generator" then
								local _0 = getGeneratorProgress(_7)
								local _2 = ""
								if u.GeneratorESP.ShowProgress then
									_2 = _sf(" %d%%", _0)
									if u.GeneratorESP.ShowRepairingCount then
										local _0 = _7:GetAttribute("PlayersRepairingCount") or 0
										_2 = _2 .. _sf(" (%dp)", _0)
									end
								elseif u.GeneratorESP.ShowRepairingCount then
									local _0 = _7:GetAttribute("PlayersRepairingCount") or 0
									_2 = _sf(" (%dp)", _0)
								end
								if u.GeneratorESP.ShowDistance then
									_1 = _sf("[%dm]%s", aS, _2)
								else
									local _0 = u.GeneratorESP.NoText and "" or "Gen"
									_1 = _0 .. _2
								end
							else
								local _2 = _F
								if _0 == "BloodEffect" then
									_2 = u.BloodESP.NoText
								elseif _0 == "SCP" then
									_2 = u.SCPESP.NoText
								else
									local _1 = u[_0 .. "ESP"]
									_2 = _1 and _1.NoText
								end
								local _3 = ""
								if not _2 then
									if _0 == "SCP" then
										_3 = (_7.Name:upper()):sub(1, 3)
									else
										local _1 =
											{ Hook = "Hoo", Pallet = "Pal", Vault = "Vau", BloodEffect = "Blo", Gate = "Gat" }
										_3 = _1[_0] or _0:sub(1, 3)
									end
								end
								local _4 = _F
								if _0 == "BloodEffect" then
									_4 = u.BloodESP.ShowDistance
								elseif _0 == "SCP" then
									_4 = u.SCPESP.ShowDistance
								else
									local _1 = u[_0 .. "ESP"]
									_4 = _1 and _1.ShowDistance
								end
								if _4 then
									_1 = _sf("[%dm]", aS)
								else
									_1 = _3
								end
							end
						end
						if _8.LastText ~= _1 then
							_8.NameLabel.Text = _1
							_8.LastText = _1
						end
						if _8.NameLabel.TextColor3 ~= _9 then
							_8.NameLabel.TextColor3 = _9
						end
					end
				else
					disableMapESPData(_8)
				end
			end
			debug.profileend()
		end
		function manageHighlights()
			local _0 = {}
			for _1, _2 in _pr(ActiveESP.Players) do
				if _2.Highlight and _2.LastAuraEnabled then
					_tin(_0, { data = _2, priority = 1, dist = getDistance(_1, _2.Billboard.Adornee) })
				end
			end
			local _1 = {
				ActiveESP.SCPs,
				ActiveESP.Generators,
				ActiveESP.Hooks,
				ActiveESP.Pallets,
				ActiveESP.Vaults,
				ActiveESP.BloodEffects,
				ActiveESP.Gates,
			}
			for _1, _2 in _ip(_1) do
				local _3 = 4
				if _1 == 1 then
					_3 = 2
				elseif _1 == 2 or _1 == 7 then
					_3 = 3
				end
				for _1, _2 in _pr(_2) do
					if _2.Highlight and _2.LastAuraEnabled then
						_tin(_0, { data = _2, priority = _3, dist = getDistance(_1, _2.LastBillboardAdornee) })
					end
				end
			end
			table.sort(_0, function(_0, _1)
				if _0.priority ~= _1.priority then
					return _0.priority < _1.priority
				end
				return _0.dist < _1.dist
			end)
			local _2 = 28
			for _0, _1 in _ip(_0) do
				local _3 = (_0 <= _2)
				if _1.data.Highlight:IsA("Highlight") then
					if _1.data.Highlight.Enabled ~= _3 then
						_1.data.Highlight.Enabled = _3
					end
				elseif _1.data.Highlight:IsA("BoxHandleAdornment") then
					if _1.data.Highlight.Visible ~= _3 then
						_1.data.Highlight.Visible = _3
					end
				end
			end
		end
		function cleanupAll()
			_pc(function()
				RunService:UnbindFromRenderStep("BlatantAimbotLock")
			end)
			if W then
				_pc(function()
					W:Remove()
				end)
			end
			if Y then
				_pc(function()
					Y:Destroy()
				end)
			end
			if aa then
				_pc(function()
					aa:Destroy()
				end)
				aa = nil
			end
			for _0, _1 in _pr(ActiveESP.Players) do
				removePlayerESP(_0)
			end
			_pc(aL)
			for _0, _1 in _pr(ActiveESP.Generators) do
				removeModelESP(_0, "Generator")
			end
			for _0, _1 in _pr(ActiveESP.SCPs) do
				removeModelESP(_0, "SCP")
			end
			for _0, _1 in _pr(ActiveESP.Hooks) do
				removeModelESP(_0, "Hook")
			end
			for _0, _1 in _pr(ActiveESP.Pallets) do
				removeModelESP(_0, "Pallet")
			end
			for _0, _1 in _pr(ActiveESP.Vaults) do
				removeModelESP(_0, "Vault")
			end
			for _0, _1 in _pr(ActiveESP.BloodEffects) do
				removeModelESP(_0, "BloodEffect")
			end
			for _0, _1 in _pr(ActiveESP.Gates) do
				removeModelESP(_0, "Gate")
			end
			_pc(function()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				local _1 = _0 and _0:FindFirstChild("Survivor")
				local _2 = _1 and _1:FindFirstChild("Gen")
				local _3 = _2 and _2:FindFirstChild("ItemFrame")
				if _3 then
					local _0 = _3:FindFirstChild("Gui")
					if _0 then
						local _1 = _0:FindFirstChild("ParryCooldownLabel")
						if _1 then
							_1:Destroy()
						end
					end
					local _1 = _3:FindFirstChild("ParryCooldownLabel")
					if _1 then
						_1:Destroy()
					end
				end
				local _4 = _0 and _0:FindFirstChild("Survivor-mob")
				local _5 = _4 and _4:FindFirstChild("Controls")
				if _5 then
					local _0 = _5:FindFirstChild("ParryCooldownLabel")
					if _0 then
						_0:Destroy()
					end
					local _1 = _5:FindFirstChild("action")
					local _2 = _1 and _1:FindFirstChild("ParryCooldownLabel")
					if _2 then
						_2:Destroy()
					end
				end
				if af then
					_pc(function()
						af:Destroy()
					end)
					af = nil
				end
				_pc(function()
					if _G.VD_SpearSilentAimFOVCircle then
						_pc(function()
							_G.VD_SpearSilentAimFOVCircle.Visible = _F
						end)
						_pc(function()
							_G.VD_SpearSilentAimFOVCircle:Remove()
						end)
						_G.VD_SpearSilentAimFOVCircle = nil
					end
				end)
				_pc(function()
					if _G.VD_RevolverSilentAimFOVCircle then
						_pc(function()
							_G.VD_RevolverSilentAimFOVCircle.Visible = _F
						end)
						_pc(function()
							_G.VD_RevolverSilentAimFOVCircle:Remove()
						end)
						_G.VD_RevolverSilentAimFOVCircle = nil
					end
				end)
				_pc(function()
					if X then
						_pc(function()
							X:Destroy()
						end)
						X = nil
					end
				end)
			end)
		end
		UI = {
			Bg = _cr(12, 12, 16),
			Sidebar = _cr(10, 10, 14),
			Card = _cr(18, 18, 24),
			Elevated = _cr(24, 24, 34),
			HoverCard = _cr(30, 30, 42),
			Accent = _cr(255, 42, 109),
			AccentCyan = _cr(255, 42, 109),
			AccentGreen = _cr(34, 197, 94),
			Stroke = _cr(36, 36, 50),
			StrokeDim = _cr(24, 24, 34),
			Text = _cr(255, 255, 255),
			TextSub = _cr(140, 140, 160),
			Muted = _cr(90, 90, 110),
			Danger = _cr(255, 42, 109),
			Success = _cr(34, 197, 94),
			Warning = _cr(245, 158, 11),
			Radius = 10,
			CardRadius = 6,
			MainW = n and 480 or 680,
			MainH = n and 310 or 440,
			TitleH = 38,
		}
		local aR = {}
		local aS = _F
		screenGui = nil
		mainFrame = nil
		sidebarScroll = nil
		contentFolder = nil
		currentEmoteTrack = nil
		currentEmoteSound = nil
		tabHome, tabESP, tabFarm, tabSelf, tabCombat, tabTP, tabVisuals, tabConfig, updateVisuals =
			nil, nil, nil, nil, nil, nil, nil, nil, nil
		themes = {
			Default = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(255, 42, 109),
				AccentCyan = _cr(255, 42, 109),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Neverlose = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(0, 162, 255),
				AccentCyan = _cr(0, 220, 255),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Cyberpunk = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(168, 85, 247),
				AccentCyan = _cr(192, 132, 252),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Vampire = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(255, 42, 66),
				AccentCyan = _cr(255, 75, 95),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 66),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Emerald = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(34, 197, 94),
				AccentCyan = _cr(74, 222, 128),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Aquamarine = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(6, 182, 212),
				AccentCyan = _cr(34, 211, 238),
				AccentGreen = _cr(34, 197, 94),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
			Skeet = {
				Bg = _cr(12, 12, 16),
				Sidebar = _cr(10, 10, 14),
				Card = _cr(18, 18, 24),
				Elevated = _cr(24, 24, 34),
				Stroke = _cr(36, 36, 50),
				StrokeDim = _cr(24, 24, 34),
				Accent = _cr(158, 201, 80),
				AccentCyan = _cr(180, 220, 100),
				AccentGreen = _cr(158, 201, 80),
				AccentRed = _cr(255, 42, 109),
				BgTrans = 0,
				CardTrans = 0,
				CardHoverTrans = 0,
				BorderGradEnabled = _T,
			},
		}
		currentThemeName = "Default"
		mobileFloatingButtons = {}
		function applyTheme(_1)
			currentThemeName = _1 or "Default"
			local _2 = themes[currentThemeName] or themes.Default
			local _3 = UI.Bg
			local _4 = UI.Sidebar
			local _5 = UI.Card
			local _6 = UI.Elevated
			local _7 = UI.Stroke
			local _8 = UI.StrokeDim
			local _9 = UI.Accent
			local _10 = UI.AccentCyan
			local aT = UI.AccentGreen
			local aU = UI.AccentRed
			UI.Bg = _2.Bg
			UI.Sidebar = _2.Sidebar
			UI.Card = _2.Card
			UI.Elevated = _2.Elevated
			UI.Stroke = _2.Stroke
			UI.StrokeDim = _2.StrokeDim
			UI.Accent = _2.Accent
			UI.AccentCyan = _2.AccentCyan
			UI.AccentGreen = _2.AccentGreen
			UI.AccentRed = _2.AccentRed
			if not mainFrame then
				return
			end
			mainFrame.BackgroundColor3 = UI.Bg
			mainFrame.BackgroundTransparency = _2.BgTrans
			local aV = mainFrame:FindFirstChildOfClass("UIStroke")
			if aV then
				aV.Color = UI.Stroke
				aV.Thickness = (currentThemeName == "Default") and 1.2 or 1
				local _0 = aV:FindFirstChildOfClass("UIGradient")
				if _0 then
					_0.Enabled = _2.BorderGradEnabled
				end
			end
			local aW = mainFrame:FindFirstChild("Sidebar")
			if aW then
				aW.BackgroundColor3 = UI.Sidebar
				local _1 = u.CustomBackground and (
						u.CustomBackground.Enabled and (p() and (_0 and _0.CustomBackground))
					)
				aW.BackgroundTransparency = _1 and 0.85 or _2.BgTrans
				local _3 = aW:FindFirstChildOfClass("UIStroke")
				if _3 then
					_3.Color = UI.StrokeDim
				end
			end
			for _0, _1 in _ip(screenGui:GetDescendants()) do
				if _1:IsA("GuiObject") then
					if _1.BackgroundColor3 == _3 then
						_1.BackgroundColor3 = UI.Bg
					elseif _1.BackgroundColor3 == _4 then
						_1.BackgroundColor3 = UI.Sidebar
					elseif _1.BackgroundColor3 == _5 then
						_1.BackgroundColor3 = UI.Card
					elseif _1.BackgroundColor3 == _6 then
						_1.BackgroundColor3 = UI.Elevated
					elseif _1.BackgroundColor3 == _9 then
						_1.BackgroundColor3 = UI.Accent
					elseif _1.BackgroundColor3 == _10 then
						_1.BackgroundColor3 = UI.AccentCyan
					elseif _1.BackgroundColor3 == aT then
						_1.BackgroundColor3 = UI.AccentGreen
					elseif _1.BackgroundColor3 == aU then
						_1.BackgroundColor3 = UI.AccentRed
					elseif _1.BackgroundColor3 == _7 then
						_1.BackgroundColor3 = UI.Stroke
					elseif _1.BackgroundColor3 == _8 then
						_1.BackgroundColor3 = UI.StrokeDim
					end
					if _1:IsA("ImageLabel") or _1:IsA("ImageButton") then
						if _1.ImageColor3 == _9 then
							_1.ImageColor3 = UI.Accent
						elseif _1.ImageColor3 == _10 then
							_1.ImageColor3 = UI.AccentCyan
						elseif _1.ImageColor3 == _7 then
							_1.ImageColor3 = UI.Stroke
						elseif _1.ImageColor3 == _8 then
							_1.ImageColor3 = UI.StrokeDim
						end
					end
					if _1:IsA("TextLabel") or _1:IsA("TextBox") or _1:IsA("TextButton") then
						if _1.TextColor3 == _9 then
							_1.TextColor3 = UI.Accent
						elseif _1.TextColor3 == _10 then
							_1.TextColor3 = UI.AccentCyan
						elseif _1.TextColor3 == aT then
							_1.TextColor3 = UI.AccentGreen
						elseif _1.TextColor3 == _7 then
							_1.TextColor3 = UI.Stroke
						end
					end
					local _0 = _1:FindFirstChildOfClass("UIStroke")
					if _0 then
						if _0.Color == _7 then
							_0.Color = UI.Stroke
						elseif _0.Color == _8 then
							_0.Color = UI.StrokeDim
						elseif _0.Color == _9 then
							_0.Color = UI.Accent
						end
					end
					if _1.Name == "SectionLine" then
						_1.BackgroundColor3 = UI.StrokeDim
					end
				end
			end
			if screenGui then
				local _0 = screenGui:FindFirstChild("InfoBannerFrame", _T)
				if _0 then
					local _1 = _0:FindFirstChildOfClass("UIStroke")
					if _1 then
						_1.Color = UI.Accent
					end
				end
			end
			if mainFrame then
				local _0 = mainFrame:FindFirstChild("TopRainbowBar")
				if _0 then
					local _1 = u.TopBarColor
					if _1 and (type(_1) == "table" and _1.r) then
						_0.BackgroundColor3 = _cn(_1.r, _1.g, _1.b)
					else
						_0.BackgroundColor3 = UI.Accent
					end
				end
			end
			if applyCustomBackground then
				_pc(applyCustomBackground)
			end
		end
		local aT = {}
		local function aU(_0)
			if not _0 or _0 == "" then
				return nil
			end
			local _1 = ((_ts(_0)):lower()):gsub("%s+", "")
			if _1 == "autofarminnocent" then
				return u.AutofarmInnocent == _T
			elseif _1 == "autofarmsheriff" then
				return u.AutofarmSheriff == _T
			elseif _1 == "autofarmmurderer" then
				return u.AutofarmMurderer == _T
			elseif _1 == "autofarmafk" then
				return u.AutofarmAFK == _T
			elseif _1 == "activefeaturesoverlay" or _1 == "activefeatures" then
				return u.ShowActiveFeatures == _T
			elseif _1 == "nofog" then
				return u.NoFog == _T
			elseif _1 == "fullbright" then
				return u.FullBright == _T
			elseif _1 == "rainbowcharacter" or _1 == "rainbow" then
				return u.RainbowCharacter == _T
			elseif _1 == "fakelag" then
				return u.FakeLag == _T
			elseif _1 == "desync" then
				return u.Desync == _T
			elseif u[_0] ~= nil and type(u[_0]) == "boolean" then
				return u[_0] == _T
			end
			for _0, _2 in _pr(u) do
				if type(_2) == "boolean" then
					local _3 = (_0:lower()):gsub("%s+", "")
					if _3 == _1 then
						return _2 == _T
					end
				end
			end
			return nil
		end
		function createOrUpdateMobileFloatingButton(_0, _1)
			if not n then
				return
			end
			local _2 = guiParent or localPlayer:FindFirstChildOfClass("PlayerGui")
			if not _2 then
				return
			end
			local _3 = _2:FindFirstChild("KAT_MobileHUD")
			if not _3 or not _3.Parent then
				if _3 then
					_pc(function()
						_3:Destroy()
					end)
				end
				_3 = _iw("ScreenGui")
				_3.Name = "KAT_MobileHUD"
				_3.ResetOnSpawn = _F
				_3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				_3.DisplayOrder = 99997
				_pc(function()
					_3.IgnoreGuiInset = _T
				end)
				_3.Parent = _2
			end
			local _4 = mobileFloatingButtons[_0]
			local _5 = aT[_0]
			if not _5 and (u.MobileButtonPositions and u.MobileButtonPositions[_0]) then
				local _1 = u.MobileButtonPositions[_0]
				if _1 and (_1.XScale and _1.YScale) then
					_5 = _un(_1.XScale, _1.XOffset or 0, _1.YScale, _1.YOffset or 0)
					aT[_0] = _5
				end
			end
			if not _5 then
				local _0 = 0
				for _1 in _pr(mobileFloatingButtons) do
					_0 = _0 + 1
				end
				local _1 = 0.22 + (_0 * 0.12)
				if _1 > 0.75 then
					_1 = 0.22
				end
				_5 = _un(0.85, -20, _1, 0)
			end
			local _6 = aU(_0)
			local _7 = UI.Bg
			local _8 = 0.25
			local _9 = UI.Accent
			local _10 = UI.Stroke
			local aV = 1.2
			if _6 == _T then
				_7 = _cr(18, 48, 28)
				_8 = 0.2
				_9 = _cr(74, 222, 128)
				_10 = _cr(34, 197, 94)
				aV = 1.6
			elseif _6 == _F then
				_7 = _cr(42, 16, 20)
				_8 = 0.35
				_9 = _cr(248, 113, 113)
				_10 = _cr(225, 29, 72)
				aV = 1.2
			end
			local aW = _4
			if not aW or not aW.Parent then
				aW = _iw("TextButton")
				aW.Name = "MobileFloating_" .. _0
				aW.Size = _un(0, 42, 0, 42)
				aW.Position = _5
				aW.ZIndex = 998
				aW.Parent = _3;
				(_iw("UICorner", aW)).CornerRadius = UDim.new(0.5, 0)
				local _1 = _iw("UIStroke", aW)
				_1.Thickness = aV
				local _2, _4 = nil, nil
				local _6 = _F
				local _7 = nil
				registerConnection(aW.InputBegan:Connect(function(_1)
					if
						_1.UserInputType == Enum.UserInputType.Touch
						or _1.UserInputType == Enum.UserInputType.MouseButton1
					then
						_2 = _1.Position
						_4 = aW.Position
						_6 = _F
						local _3
						_3 = _1.Changed:Connect(function()
							if _1.UserInputState == Enum.UserInputState.End then
								_2 = nil
								_7 = nil
								if _3 then
									_3:Disconnect()
								end
								if _6 then
									aT[_0] = aW.Position
									if not u.MobileButtonPositions then
										u.MobileButtonPositions = {}
									end
									u.MobileButtonPositions[_0] = {
										XScale = aW.Position.X.Scale,
										XOffset = aW.Position.X.Offset,
										YScale = aW.Position.Y.Scale,
										YOffset = aW.Position.Y.Offset,
									}
									_pc(saveSettings)
								else
									local _1 = G[_0]
									if _1 then
										(TweenService:Create(aW, _tw(0.1), { Size = _un(0, 38, 0, 38) })):Play()
										_tkd(0.1, function()
											if aW and aW.Parent then
												(TweenService:Create(aW, _tw(0.1), { Size = _un(0, 42, 0, 42) })):Play()
											end
										end)
										_1()
										_tkd(0.05, function()
											if ar then
												_pc(ar)
											end
										end)
									end
								end
							end
						end)
					end
				end))
				registerConnection(aW.InputChanged:Connect(function(_0)
					if
						_0.UserInputType == Enum.UserInputType.Touch
						or _0.UserInputType == Enum.UserInputType.MouseMovement
					then
						_7 = _0
					end
				end))
				registerConnection(UserInputService.InputChanged:Connect(function(_0)
					if _0 == _7 and _2 then
						local _1 = _0.Position - _2
						if _1.Magnitude > 5 then
							_6 = _T
						end
						aW.Position = _un(_4.X.Scale, _4.X.Offset + _1.X, _4.Y.Scale, _4.Y.Offset + _1.Y)
					end
				end))
				mobileFloatingButtons[_0] = aW
			end
			aW.Text = _1:upper()
			aW.BackgroundColor3 = _7
			aW.BackgroundTransparency = _8
			aW.TextColor3 = _9
			local aX = aW:FindFirstChildOfClass("UIStroke")
			if aX then
				aX.Color = _10
				aX.Thickness = aV
			end
		end
		function showMobileKeybindPrompt(_0, _1)
			if not mainFrame then
				return
			end
			local _2 = _iw("TextButton")
			_2.Size = _un(1, 0, 1, 0)
			_2.BackgroundColor3 = _cr(0, 0, 0)
			_2.BackgroundTransparency = 1
			_2.Text = ""
			_2.AutoButtonColor = _F
			_2.BorderSizePixel = 0
			_2.ZIndex = 9999
			_2.Parent = mainFrame:FindFirstChildOfClass("ScreenGui") or mainFrame.Parent;
			(_iw("UICorner", _2)).CornerRadius = UDim.new(0, UI.Radius)
			local _3 = _iw("Frame")
			_3.Size = _un(0, 240, 0, 140)
			_3.Position = _un(0.5, 0, 0.5, 0)
			_3.AnchorPoint = _v2(0.5, 0.5)
			_3.BackgroundColor3 = UI.Card
			_3.BorderSizePixel = 0
			_3.Parent = _2;
			(_iw("UICorner", _3)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _4 = _iw("UIStroke", _3)
			_4.Color = UI.Accent
			_4.Thickness = 1.2
			_4.Transparency = 0.2
			local _5 = _iw("TextLabel")
			_5.Size = _un(1, 0, 0, 26)
			_5.Position = _un(0, 0, 0, 10)
			_5.BackgroundTransparency = 1
			_5.Text = "Mobile HUD Setup"
			_5.TextColor3 = UI.Accent
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 13
			_5.Parent = _3
			local _6 = _iw("TextLabel")
			_6.Size = _un(1, -24, 0, 32)
			_6.Position = _un(0, 12, 0, 32)
			_6.BackgroundTransparency = 1
			_6.Text =
				"Enter a name (1-6 letters) to create a floating button for this feature, or leave blank to delete it."
			_6.TextColor3 = UI.TextSub
			_6.Font = Enum.Font.GothamMedium
			_6.TextSize = 10.5
			_6.TextWrapped = _T
			_6.TextXAlignment = Enum.TextXAlignment.Center
			_6.Parent = _3
			local _7 = _iw("TextBox")
			_7.Size = _un(1, -40, 0, 24)
			_7.Position = _un(0, 20, 0, 72)
			_7.BackgroundColor3 = UI.Elevated
			_7.Text = u.MobileButtons and u.MobileButtons[_0] or ""
			_7.PlaceholderText = "Button name (e.g. MW)"
			_7.TextColor3 = UI.Text
			_7.Font = Enum.Font.GothamSemibold
			_7.TextSize = 11
			_7.Parent = _3;
			(_iw("UICorner", _7)).CornerRadius = UDim.new(0, 4)
			local _8 = _iw("UIStroke", _7)
			_8.Color = UI.Stroke
			_8.Thickness = 0.8
			local _9 = _iw("TextButton")
			_9.Size = _un(0, 90, 0, 24)
			_9.Position = _un(0.5, -95, 1, -34)
			_9.BackgroundColor3 = UI.Accent
			_9.Text = "Save"
			_9.TextColor3 = _cr(255, 255, 255)
			_9.Font = Enum.Font.GothamBold
			_9.TextSize = 11
			_9.AutoButtonColor = _F
			_9.Parent = _3;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(0, 5)
			local _10 = _iw("TextButton")
			_10.Size = _un(0, 90, 0, 24)
			_10.Position = _un(0.5, 5, 1, -34)
			_10.BackgroundColor3 = UI.Elevated
			_10.Text = "Cancel"
			_10.TextColor3 = UI.TextSub
			_10.Font = Enum.Font.GothamBold
			_10.TextSize = 11
			_10.AutoButtonColor = _F
			_10.Parent = _3;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(0, 5)
			local aV = _iw("UIStroke", _10)
			aV.Color = UI.Stroke
			aV.Thickness = 0.8
			_9.MouseButton1Click:Connect(function()
				_pc(_1, _7.Text)
				_pc(function()
					_2:Destroy()
				end)
			end)
			_10.MouseButton1Click:Connect(function()
				_pc(function()
					_2:Destroy()
				end)
			end)
			_2.BackgroundTransparency = 1
			(TweenService:Create(_2, _tw(0.2), { BackgroundTransparency = 0.6 })):Play()
			_3.Size = _un(0, 0, 0, 0);
			(TweenService:Create(
				_3,
				_tw(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 240, 0, 140) }
			)):Play()
		end
		function cleanupParryUI()
			_pc(function()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				local _1 = _0 and _0:FindFirstChild("Survivor")
				local _2 = _1 and _1:FindFirstChild("Gen")
				local _3 = _2 and _2:FindFirstChild("ItemFrame")
				if _3 then
					local _0 = _3:FindFirstChild("Gui")
					if _0 then
						local _1 = _0:FindFirstChild("ParryCooldownLabel")
						if _1 then
							_1:Destroy()
						end
					end
					local _1 = _3:FindFirstChild("ParryCooldownLabel")
					if _1 then
						_1:Destroy()
					end
				end
				local _4 = _0 and _0:FindFirstChild("Survivor-mob")
				local _5 = _4 and _4:FindFirstChild("Controls")
				if _5 then
					local _0 = _5:FindFirstChild("ParryCooldownLabel")
					if _0 then
						_0:Destroy()
					end
					local _1 = _5:FindFirstChild("action")
					local _2 = _1 and _1:FindFirstChild("ParryCooldownLabel")
					if _2 then
						_2:Destroy()
					end
				end
			end)
		end
		do
			local _0 = {}
			local _1 = {}
			local _2 = 2
			local _3 = 62
			local _4 = 8
			local _5 = 20
			local _6 = -290
			local _7 = 275
			local function _8()
				for _0, _1 in _ip(_1) do
					local _2 = _5 + (_0 - 1) * (_3 + _4)
					_1.targetY = _2
					if _1.frame and _1.frame.Parent then
						(TweenService:Create(
							_1.frame,
							_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
							{ Position = _un(1, _6, 0, _2) }
						)):Play()
					end
				end
			end
			local _9
			_9 = function()
				if #_1 >= _2 or #_0 == 0 then
					return
				end
				local _10 = _trm(_0, 1)
				local aV = #_0
				local aW = 3
				if aV > 0 then
					aW = _mx(1, 3 - (aV * 0.5))
				end
				local aX = #_1 + 1
				local aY = _5 + (aX - 1) * (_3 + _4)
				local aZ = {
					info = UI and UI.AccentCyan or _cr(0, 220, 255),
					success = UI and UI.AccentGreen or _cr(34, 197, 94),
					warning = UI and UI.Warning or _cr(245, 158, 11),
					error = UI and UI.Danger or _cr(255, 42, 109),
				}
				local a0 = aZ[_10.notifType] or aZ.info
				local a1 = ({
					info = "rbxassetid://10747372992",
					success = "rbxassetid://10747375151",
					warning = "rbxassetid://10747385226",
					error = "rbxassetid://10747374023",
				})[_10.notifType] or "rbxassetid://10747372992"
				local a2 = screenGui
					or (
						localPlayer
						and (
							localPlayer:FindFirstChildOfClass("PlayerGui")
							and localPlayer.PlayerGui:FindFirstChild("KatalystHelperGui")
						)
					)
				if not a2 then
					return
				end
				local a3 = _iw("Frame")
				a3.Name = "KAT_Notif_" .. _ts(tick())
				a3.Size = _un(0, _7, 0, _3)
				a3.Position = _un(1, 20, 0, aY)
				a3.BackgroundColor3 = (UI and UI.Card) or _cr(15, 15, 22)
				a3.BackgroundTransparency = 0.05
				a3.BorderSizePixel = 0
				a3.ZIndex = 5000
				a3.Parent = a2;
				(_iw("UICorner", a3)).CornerRadius = UDim.new(0, 8)
				local a4 = _iw("UIStroke", a3)
				a4.Color = a0
				a4.Thickness = 1.2
				a4.Transparency = 0.15
				local a5 = _iw("Frame")
				a5.Size = _un(0, 4, 1, -12)
				a5.Position = _un(0, 6, 0, 6)
				a5.BackgroundColor3 = a0
				a5.BorderSizePixel = 0
				a5.ZIndex = 5001
				a5.Parent = a3;
				(_iw("UICorner", a5)).CornerRadius = UDim.new(1, 0)
				local a6 = _iw("ImageLabel")
				a6.Size = _un(0, 16, 0, 16)
				a6.Position = _un(0, 16, 0, 8)
				a6.BackgroundTransparency = 1
				a6.Image = a1
				a6.ImageColor3 = a0
				a6.ScaleType = Enum.ScaleType.Fit
				a6.ZIndex = 5001
				a6.Parent = a3
				local a7 = _iw("TextLabel")
				a7.Size = _un(1, -44, 0, 18)
				a7.Position = _un(0, 40, 0, 7)
				a7.BackgroundTransparency = 1
				a7.Text = _10.title
				a7.TextColor3 = _cr(255, 255, 255)
				a7.Font = Enum.Font.GothamBold
				a7.TextSize = 13
				a7.TextXAlignment = Enum.TextXAlignment.Left
				a7.TextTruncate = Enum.TextTruncate.AtEnd
				a7.ZIndex = 5001
				a7.Parent = a3
				local a8 = _iw("TextLabel")
				a8.Size = _un(1, -44, 0, 30)
				a8.Position = _un(0, 40, 0, 25)
				a8.BackgroundTransparency = 1
				a8.Text = _10.message
				a8.TextColor3 = (UI and UI.TextSub) or _cr(200, 205, 215)
				a8.Font = Enum.Font.GothamMedium
				a8.TextSize = 11.5
				a8.TextXAlignment = Enum.TextXAlignment.Left
				a8.TextYAlignment = Enum.TextYAlignment.Top
				a8.TextWrapped = _T
				a8.ZIndex = 5001
				a8.Parent = a3
				local a9 = { frame = a3, targetY = aY }
				_tin(_1, a9);
				(TweenService:Create(
					a3,
					_tw(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{ Position = _un(1, _6, 0, aY) }
				)):Play()
				_tks(function()
					_tkw(aW)
					if a3 and a3.Parent then
						local _0 = a9.targetY or aY;
						(TweenService:Create(
							a3,
							_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
							{ Position = _un(1, 20, 0, _0) }
						)):Play()
						_tkw(0.25)
						_pc(function()
							a3:Destroy()
						end)
					end
					for _0, _2 in _ip(_1) do
						if _2 == a9 then
							_trm(_1, _0)
							break
						end
					end
					_8()
					_9()
				end)
			end
			function showNotification(_3, _4, _5)
				_tin(_0, { title = _3, message = _4, notifType = _5 or "info" })
				while #_1 < _2 and #_0 > 0 do
					_9()
				end
			end
		end
		function showStartupCapabilityReport()
			local _0 = getUnavailableFeatures()
			if #_0 == 0 then
				showNotification("Compatibility Check", "All features supported on " .. (_8() .. "."), "success")
				return
			end
			local _1 = _tcc(_0, ", ")
			if #_1 > 90 then
				_1 = _1:sub(1, 87) .. "..."
			end
			showNotification("Compatibility Warning", #_0 .. (" feature group(s) may not work: " .. _1), "warning")
		end
		screenGui = _iw("ScreenGui")
		screenGui.Enabled = _T
		screenGui.Name = "KatalystHelperGui"
		screenGui.ResetOnSpawn = _F
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 99999
		do
			local hud = {
				KAT_TracerContainer = _T,
				KAT_MinimapCard = _T,
				KAT_HotkeyOverlay = _T,
				KAT_StopHopButton = _T,
				KAT_InfoBanner = _T,
			}
			screenGui.ChildAdded:Connect(function(c)
				if hud[c.Name] or not c:IsA("GuiObject") then
					return
				end
				c.Visible = _F
				c:GetPropertyChangedSignal("Visible"):Connect(function()
					if c.Visible then
						c.Visible = _F
					end
				end)
			end)
		end
		screenGui.Parent = guiParent or billboardParent
		ag = _iw("Frame")
		ag.Name = "KAT_TracerContainer"
		ag.Size = _un(1, 0, 1, 0)
		ag.BackgroundTransparency = 1
		ag.BorderSizePixel = 0
		ag.ZIndex = 1
		ag.Parent = screenGui
		ah = _iw("CanvasGroup")
		ah.Name = "KAT_MinimapCard"
		ah.Size = _un(0, 130, 0, 130)
		ah.Position = n and _un(1, -140, 0, 10) or _un(1, -150, 0, 10)
		ah.BackgroundColor3 = UI.Bg
		ah.BackgroundTransparency = 0.2
		ah.BorderSizePixel = 0
		ah.ZIndex = 5
		ah.Visible = _F
		ah.Parent = screenGui;
		(_iw("UICorner", ah)).CornerRadius = UDim.new(0.5, 0)
		local aV = _iw("UIStroke", ah)
		aV.Color = UI.Stroke
		aV.Thickness = 1.2
		aV.Transparency = 0.3
		local aW = _iw("Frame")
		aW.Name = "CenterPlayer"
		aW.Size = _un(0, 7, 0, 7)
		aW.Position = _un(0.5, 0, 0.5, 0)
		aW.AnchorPoint = _v2(0.5, 0.5)
		aW.BackgroundColor3 = UI.AccentCyan
		aW.BorderSizePixel = 0
		aW.ZIndex = 10
		aW.Parent = ah;
		(_iw("UICorner", aW)).CornerRadius = UDim.new(1, 0)
		local aX = _iw("TextLabel")
		aX.Name = "RadarLabel"
		aX.Size = _un(1, 0, 0, 14)
		aX.Position = _un(0, 0, 1, -16)
		aX.BackgroundTransparency = 1
		aX.Text = "RADAR"
		aX.TextColor3 = UI.TextSub
		aX.Font = Enum.Font.GothamBold
		aX.TextSize = 8
		aX.TextStrokeTransparency = 0.6
		aX.ZIndex = 11
		aX.Parent = ah
		local aY = _F
		local aZ = nil
		local a0 = nil
		local a1 = nil
		ah.InputBegan:Connect(function(_0)
			if _0.UserInputType == Enum.UserInputType.MouseButton1 or _0.UserInputType == Enum.UserInputType.Touch then
				aY = _T
				aZ = _0.Position
				a0 = ah.Position
				a1 = _0
			end
		end)
		ah.InputChanged:Connect(function(_0)
			if
				aY
				and (
					_0.UserInputType == Enum.UserInputType.MouseMovement
					or _0.UserInputType == Enum.UserInputType.Touch
				)
			then
				local _1 = _0.Position - aZ
				ah.Position = _un(a0.X.Scale, a0.X.Offset + _1.X, a0.Y.Scale, a0.Y.Offset + _1.Y)
			end
		end)
		ah.InputEnded:Connect(function(_0)
			if _0 == a1 then
				aY = _F
				a1 = nil
			end
		end)
		local a2 = Enum.MouseBehavior.LockCenter
		local a3 = _F
		local a4 = _F
		local a5 = _T
		local a6 = not n
		local function a7()
			_pc(function()
				if localPlayer and localPlayer.DevEnableMouseLock ~= nil then
					a5 = localPlayer.DevEnableMouseLock
				end
				a2 = UserInputService.MouseBehavior
				a3 = UserInputService.MouseIconEnabled
				a4 = _T
			end)
		end
		local function a8()
			_pc(function()
				if localPlayer then
					localPlayer.DevEnableMouseLock = (a5 ~= nil and a5 or _T)
				end
				if a4 then
					UserInputService.MouseIconEnabled = a3
				end
			end)
		end
		_pc(function()
			if localPlayer then
				localPlayer.DevEnableMouseLock = _T
			end
			a2 = UserInputService.MouseBehavior
			a3 = UserInputService.MouseIconEnabled
			a4 = _T
		end)
		local a9 = ""
		mainFrame = _iw("Frame")
		mainFrame.Size = _un(0, UI.MainW, 0, UI.MainH)
		mainFrame.Position = _un(0.5, -UI.MainW / 2, 0.5, -UI.MainH / 2)
		mainFrame.BackgroundColor3 = UI.Bg
		mainFrame.BackgroundTransparency = 0.05
		mainFrame.BorderSizePixel = 0
		mainFrame.ClipsDescendants = _T
		mainFrame.Active = _T
		mainFrame.Visible = _F
		mainFrame.Parent = screenGui
		local a_ = _iw("ImageLabel")
		a_.Name = "KAT_CustomBg"
		a_.Size = _un(1, 0, 1, 0)
		a_.Position = _un(0, 0, 0, 0)
		a_.BackgroundTransparency = 1
		a_.Image = ""
		a_.ScaleType = Enum.ScaleType.Crop
		a_.ZIndex = 1
		a_.Visible = _F
		a_.Parent = mainFrame
		local ba = _iw("Frame")
		ba.Name = "KAT_BgOverlay"
		ba.Size = _un(1, 0, 1, 0)
		ba.Position = _un(0, 0, 0, 0)
		ba.BackgroundColor3 = _cr(0, 0, 0)
		ba.BackgroundTransparency = 1
		ba.BorderSizePixel = 0
		ba.ZIndex = 2
		ba.Visible = _F
		ba.Parent = mainFrame
		local function bb()
			local _1 = mainFrame:FindFirstChild("Sidebar")
			if
				not p()
				or not (_0 and _0.CustomBackground)
				or not (u.CustomBackground and u.CustomBackground.Enabled)
			then
				a_.Visible = _F
				ba.Visible = _F
				mainFrame.BackgroundColor3 = UI.Bg
				mainFrame.BackgroundTransparency = 0.05
				if _1 then
					local _0 = (themes and (currentThemeName and themes[currentThemeName]))
						or (themes and themes.Default)
					_1.BackgroundTransparency = (_0 and _0.BgTrans) or 0.08
				end
				return
			end
			local _2 = u.CustomBackground
			local _3 = ""
			if _2.LocalFile and _2.LocalFile ~= "" then
				local _0 = writefile and (readfile and (isfile and s))
				if _0 then
					local _0, _1 = _pc(s, _2.LocalFile)
					if _0 and (_1 and _1 ~= "") then
						_3 = _1
					end
				end
			end
			if _3 == "" and (_2.AssetId and _2.AssetId ~= "") then
				local _0 = _2.AssetId
				if not _0:match("^rbxassetid://") then
					_0 = "rbxassetid://" .. (_0:match("%d+") or "")
				end
				_3 = _0
			end
			if _3 == "" then
				a_.Visible = _F
				ba.Visible = _F
				mainFrame.BackgroundColor3 = UI.Bg
				mainFrame.BackgroundTransparency = 0.05
				if _1 then
					local _0 = (themes and (currentThemeName and themes[currentThemeName]))
						or (themes and themes.Default)
					_1.BackgroundTransparency = (_0 and _0.BgTrans) or 0.08
				end
				return
			end
			local _4 = { Crop = Enum.ScaleType.Crop, Stretch = Enum.ScaleType.Stretch, Fit = Enum.ScaleType.Fit }
			a_.ScaleType = _4[_2.ScaleType] or Enum.ScaleType.Crop
			a_.Image = _3
			a_.Visible = _T
			local _5 = _mc((_2.Overlay or 40) / 100, 0, 0.7)
			ba.BackgroundTransparency = 1 - _5
			ba.Visible = _5 > 0
			mainFrame.BackgroundTransparency = 1
			if _1 then
				_1.BackgroundTransparency = 0.85
			end
		end
		_G.VD_ApplyCustomBg = bb
		local bc = _iw("TextButton")
		bc.Name = "ModalButton"
		bc.Size = _un(0, 0, 0, 0)
		bc.Position = _un(0, 0, 0, 0)
		bc.BackgroundTransparency = 1
		bc.Text = ""
		bc.Modal = _F
		bc.Parent = mainFrame
		local bd = _T
		if mainFrame.Visible then
			_tks(function()
				_tkw(0.5)
				local _0 = localPlayer:GetMouse()
				if _0 then
					_pc(function()
						a9 = _0.Icon
						bd = UserInputService.MouseIconEnabled
						_0.Icon = "rbxassetid://26140499"
						UserInputService.MouseBehavior = Enum.MouseBehavior.Default
						UserInputService.MouseIconEnabled = _T
					end)
				end
			end)
		end
		registerConnection(RunService.RenderStepped:Connect(function() end))
		_pc(function()
			local _0 = localPlayer.Team
			local _1 = _0 and _0.Name == "Killer"
			if u.KillerThirdPerson and _1 then
				localPlayer.CameraMode = Enum.CameraMode.Classic
				localPlayer.CameraMinZoomDistance = 10
				if u.InfiniteZoom then
					localPlayer.CameraMaxZoomDistance = 100000
				else
					localPlayer.CameraMaxZoomDistance = 12
				end
				_G.wasThirdPersonActive = _T
			else
				if _G.wasThirdPersonActive then
					if _1 then
						localPlayer.CameraMinZoomDistance = 0.5
						localPlayer.CameraMaxZoomDistance = 0.5
						localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
					else
						localPlayer.CameraMinZoomDistance = originalCameraSettings.CameraMinZoomDistance or 0.5
						localPlayer.CameraMaxZoomDistance = u.InfiniteZoom and 100000
							or (originalCameraSettings.CameraMaxZoomDistance or 12)
						localPlayer.CameraMode = originalCameraSettings.CameraMode or Enum.CameraMode.Classic
					end
					_G.wasThirdPersonActive = _F
				elseif not _1 then
					if u.InfiniteZoom then
						localPlayer.CameraMaxZoomDistance = 100000
					else
						localPlayer.CameraMaxZoomDistance = originalCameraSettings.CameraMaxZoomDistance or 12
					end
				end
			end
		end);
		(_iw("UICorner", mainFrame)).CornerRadius = UDim.new(0, UI.Radius)
		do
			local _0 = _iw("UIStroke", mainFrame)
			_0.Thickness = 1
			_0.Color = UI.Stroke
			local _1 = _iw("Frame")
			_1.Name = "TopRainbowBar"
			_1.Size = _un(1, 0, 0, 2)
			_1.Position = _un(0, 0, 0, 0)
			_1.BackgroundColor3 = UI.Accent
			_1.BorderSizePixel = 0
			_1.ZIndex = 10
			_1.Parent = mainFrame
			titleBar = _iw("Frame")
			titleBar.Size = _un(1, 0, 0, UI.TitleH)
			titleBar.BackgroundColor3 = UI.Sidebar
			titleBar.BackgroundTransparency = 0.05
			titleBar.BorderSizePixel = 0
			titleBar.Parent = mainFrame
			local _2 = _iw("Frame")
			_2.Size = _un(1, 0, 0, 1)
			_2.Position = _un(0, 0, 1, -1)
			_2.BackgroundColor3 = UI.StrokeDim
			_2.BorderSizePixel = 0
			_2.Parent = titleBar
			local _3 = _iw("TextLabel")
			_3.Size = _un(0, 320, 1, 0)
			_3.Position = _un(0, 12, 0, 0)
			_3.BackgroundTransparency = 1
			_3.RichText = _T
			_3.Text =
				'<font color="#FF2A6D"><b>6locc\'s Scripts</b></font>  <font color="#7E7E8F"><font size="10">v1.0.2</font></font>'
			_3.TextColor3 = UI.Text
			_3.Font = Enum.Font.GothamBold
			_3.TextSize = 15
			_3.TextXAlignment = Enum.TextXAlignment.Left
			_3.Parent = titleBar
			minBtn = _iw("TextButton")
			minBtn.Size = _un(0, 24, 0, 24)
			minBtn.Position = _un(1, -54, 0.5, -12)
			minBtn.BackgroundTransparency = 1
			minBtn.Text = "\226\128\148"
			minBtn.TextColor3 = _cr(160, 160, 175)
			minBtn.Font = Enum.Font.GothamMedium
			minBtn.TextSize = 14
			minBtn.AutoButtonColor = _F
			minBtn.Parent = titleBar
			minBtn.MouseEnter:Connect(function()
				(TweenService:Create(minBtn, _tw(0.15), { TextColor3 = _cr(255, 255, 255) })):Play()
			end)
			minBtn.MouseLeave:Connect(function()
				(TweenService:Create(minBtn, _tw(0.15), { TextColor3 = _cr(160, 160, 175) })):Play()
			end)
			closeBtn = _iw("TextButton")
			closeBtn.Size = _un(0, 24, 0, 24)
			closeBtn.Position = _un(1, -26, 0.5, -12)
			closeBtn.BackgroundTransparency = 1
			closeBtn.Text = "X"
			closeBtn.TextColor3 = _cr(160, 160, 175)
			closeBtn.Font = Enum.Font.GothamMedium
			closeBtn.TextSize = 13
			closeBtn.AutoButtonColor = _F
			closeBtn.Parent = titleBar
			closeBtn.MouseEnter:Connect(function()
				(TweenService:Create(closeBtn, _tw(0.15), { TextColor3 = _cr(255, 65, 85) })):Play()
			end)
			closeBtn.MouseLeave:Connect(function()
				(TweenService:Create(closeBtn, _tw(0.15), { TextColor3 = _cr(160, 160, 175) })):Play()
			end)
			local _4 = _iw("Frame")
			_4.Name = "Sidebar"
			_4.Size = _un(0, 150, 1, -UI.TitleH)
			_4.Position = _un(0, 0, 0, UI.TitleH)
			_4.BackgroundColor3 = UI.Sidebar
			_4.BackgroundTransparency = 0.08
			_4.BorderSizePixel = 0
			_4.Parent = mainFrame
			local _5 = _iw("Frame")
			_5.Size = _un(0, 1, 1, 0)
			_5.Position = _un(1, -1, 0, 0)
			_5.BackgroundColor3 = UI.StrokeDim
			_5.BorderSizePixel = 0
			_5.Parent = _4
			sidebarScroll = _iw("ScrollingFrame")
			sidebarScroll.Size = _un(1, 0, 1, -78)
			sidebarScroll.Position = _un(0, 0, 0, 8)
			sidebarScroll.BackgroundTransparency = 1
			sidebarScroll.BorderSizePixel = 0
			sidebarScroll.ScrollBarThickness = 1
			sidebarScroll.ScrollBarImageColor3 = UI.Accent
			sidebarScroll.ScrollBarImageTransparency = 0.7
			sidebarScroll.Parent = _4
			local _6 = _iw("UIListLayout")
			_6.Padding = UDim.new(0, 4)
			_6.SortOrder = Enum.SortOrder.LayoutOrder
			_6.Parent = sidebarScroll
			sidebarScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y;
			(_6:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				sidebarScroll.CanvasSize = _un(0, 0, 0, _6.AbsoluteContentSize.Y + 16)
			end)
			local _7 = _iw("Frame")
			_7.Size = _un(1, -16, 0, 44)
			_7.Position = _un(0, 8, 1, -68)
			_7.BackgroundColor3 = UI.Card
			_7.BorderSizePixel = 0
			_7.Parent = _4;
			(_iw("UICorner", _7)).CornerRadius = UDim.new(0, UI.CardRadius);
			(_iw("UIStroke", _7)).Color = UI.Stroke
			local _8 = _iw("ImageLabel")
			_8.Size = _un(0, 30, 0, 30)
			_8.Position = _un(0, 7, 0.5, -15)
			_8.BackgroundTransparency = 1
			_8.Parent = _7
			local _9 = _iw("UICorner")
			_9.CornerRadius = UDim.new(0.5, 0)
			_9.Parent = _8
			_tks(function()
				local _0, _1 = _pc(function()
					return Players:GetUserThumbnailAsync(
						localPlayer.UserId,
						Enum.ThumbnailType.HeadShot,
						Enum.ThumbnailSize.Size100x100
					)
				end)
				if _0 and _1 then
					_8.Image = _1
				else
					_8.Image = "rbxassetid://0"
				end
			end)
			local _10 = _iw("TextLabel")
			_10.Name = "SidebarDisplayName"
			_10.Size = _un(1, -48, 0, 14)
			_10.Position = _un(0, 42, 0, 5)
			_10.BackgroundTransparency = 1
			_10.Text = localPlayer.DisplayName
			_10.TextColor3 = UI.Text
			_10.Font = Enum.Font.GothamBold
			_10.TextSize = 12
			_10.TextXAlignment = Enum.TextXAlignment.Left
			_10.TextTruncate = Enum.TextTruncate.AtEnd
			_10.ClipsDescendants = _T
			_10.Parent = _7
			local be = _iw("TextLabel")
			be.Name = "SidebarUsername"
			be.Size = _un(1, -48, 0, 12)
			be.Position = _un(0, 42, 0, 21)
			be.BackgroundTransparency = 1
			be.Text = "@" .. localPlayer.Name
			be.TextColor3 = UI.Muted
			be.Font = Enum.Font.Gotham
			be.TextSize = 10
			be.TextXAlignment = Enum.TextXAlignment.Left
			be.TextTruncate = Enum.TextTruncate.AtEnd
			be.ClipsDescendants = _T
			be.Parent = _7
			local bf = _iw("TextLabel")
			bf.Size = _un(1, -20, 0, 16)
			bf.Position = _un(0, 10, 1, -20)
			bf.BackgroundTransparency = 1
			bf.Text = "VERSION 1.0.2"
			bf.TextColor3 = UI.Muted
			bf.Font = Enum.Font.GothamBold
			bf.TextSize = 9
			bf.TextXAlignment = Enum.TextXAlignment.Left
			bf.Parent = _4
			local bg = _iw("Frame")
			bg.Size = _un(1, -162, 1, -UI.TitleH - 12)
			bg.Position = _un(0, 156, 0, UI.TitleH + 6)
			bg.BackgroundTransparency = 1
			bg.Parent = mainFrame
			contentFolder = _iw("Folder")
			contentFolder.Name = "Tabs"
			contentFolder.Parent = bg
		end
		tabButtons = {}
		tabContainers = {}
		activeTab = nil
		function switchTab(_0)
			if activeTab == _0 then
				return
			end
			for _1, _2 in _pr(tabButtons) do
				local _3 = _2:FindFirstChild("Indicator")
				local _4 = _2:FindFirstChild("Label")
				local _5 = _2:FindFirstChild("Icon")
				local _6 = _2:FindFirstChild("Arrow")
				if _1 == _0 then
					(TweenService:Create(
						_2,
						_tw(0.2, Enum.EasingStyle.Quad),
						{ BackgroundTransparency = 0.88, Size = _un(1, -12, 0, 32), Position = _un(0, 6, 0, 0) }
					)):Play()
					if _3 then
						(TweenService:Create(_3, _tw(0.2), { Size = _un(0, 3, 0.65, 0), BackgroundTransparency = 0 })):Play()
					end
					if _4 then
						(TweenService:Create(_4, _tw(0.2), { TextColor3 = UI.Accent })):Play()
					end
					if _5 then
						(TweenService:Create(_5, _tw(0.2), { ImageColor3 = UI.Accent, ImageTransparency = 0 })):Play()
					end
					if _6 then
						(TweenService:Create(_6, _tw(0.2), { TextColor3 = UI.Accent, TextTransparency = 0 })):Play()
					end
				else
					(TweenService:Create(
						_2,
						_tw(0.2, Enum.EasingStyle.Quad),
						{ BackgroundTransparency = 1, Size = _un(1, -16, 0, 32), Position = _un(0, 8, 0, 0) }
					)):Play()
					if _3 then
						(TweenService:Create(_3, _tw(0.2), { Size = _un(0, 0, 0.65, 0), BackgroundTransparency = 1 })):Play()
					end
					if _4 then
						(TweenService:Create(_4, _tw(0.2), { TextColor3 = UI.TextSub })):Play()
					end
					if _5 then
						(TweenService:Create(_5, _tw(0.2), { ImageColor3 = UI.TextSub, ImageTransparency = 0.4 })):Play()
					end
					if _6 then
						(TweenService:Create(_6, _tw(0.2), { TextColor3 = UI.TextSub, TextTransparency = 1 })):Play()
					end
				end
			end
			for _1, _2 in _pr(tabContainers) do
				if _1 == _0 then
					_2.Visible = _T
					_2.GroupTransparency = 1
					(TweenService:Create(_2, _tw(0.2), { GroupTransparency = 0 })):Play()
				else
					_2.Visible = _F
				end
			end
			activeTab = _0
		end
		function createTab(_0, _1, _2, _3)
			local _4 = _iw("TextButton")
			_4.Name = _0 .. "TabBtn"
			_4.Size = _un(1, -16, 0, 32)
			_4.Position = _un(0, 8, 0, 0)
			_4.BackgroundTransparency = 1
			_4.BackgroundColor3 = UI.Accent
			_4.Text = ""
			_4.AutoButtonColor = _F
			_4.Parent = sidebarScroll;
			(_iw("UICorner", _4)).CornerRadius = UDim.new(0, 6)
			local _5 = _iw("Frame")
			_5.Name = "Indicator"
			_5.Size = _un(0, 0, 0.65, 0)
			_5.Position = _un(0, 4, 0.175, 0)
			_5.BackgroundColor3 = UI.Accent
			_5.BorderSizePixel = 0
			_5.BackgroundTransparency = 1
			_5.Parent = _4;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(1, 0)
			local _6 = _iw("ImageLabel")
			_6.Name = "Icon"
			_6.Size = _un(0, 18, 0, 18)
			_6.Position = _un(0, 10, 0.5, -9)
			_6.BackgroundTransparency = 1
			_6.Image = _1
			_6.ImageColor3 = UI.TextSub
			_6.ImageTransparency = 0.4
			_6.ScaleType = Enum.ScaleType.Fit
			_6.Parent = _4
			local _7 = _iw("TextLabel")
			_7.Name = "Label"
			_7.Size = _un(1, -54, 1, 0)
			_7.Position = _un(0, 34, 0, 0)
			_7.BackgroundTransparency = 1
			_7.Text = _2
			_7.TextColor3 = UI.TextSub
			_7.Font = Enum.Font.GothamMedium
			_7.TextSize = 13
			_7.TextXAlignment = Enum.TextXAlignment.Left
			_7.Parent = _4
			local _8 = _iw("TextLabel")
			_8.Name = "Arrow"
			_8.Size = _un(0, 16, 1, 0)
			_8.Position = _un(1, -18, 0, 0)
			_8.BackgroundTransparency = 1
			_8.Text = "\226\128\186"
			_8.TextColor3 = UI.TextSub
			_8.Font = Enum.Font.GothamBold
			_8.TextSize = 16
			_8.TextTransparency = 1
			_8.Parent = _4
			_4.MouseEnter:Connect(function()
				if activeTab ~= _0 then
					(TweenService:Create(
						_4,
						_tw(0.15, Enum.EasingStyle.Quad),
						{ BackgroundTransparency = 0.94, Size = _un(1, -12, 0, 32), Position = _un(0, 6, 0, 0) }
					)):Play()
				end
			end)
			_4.MouseLeave:Connect(function()
				if activeTab ~= _0 then
					(TweenService:Create(
						_4,
						_tw(0.15, Enum.EasingStyle.Quad),
						{ BackgroundTransparency = 1, Size = _un(1, -16, 0, 32), Position = _un(0, 8, 0, 0) }
					)):Play()
				end
			end)
			_4.MouseButton1Click:Connect(function()
				switchTab(_0)
			end)
			tabButtons[_0] = _4
			local _9 = _iw("CanvasGroup")
			_9.Name = _0 .. "TabContainer"
			_9.Size = _un(1, 0, 1, 0)
			_9.BackgroundTransparency = 1
			_9.BorderSizePixel = 0
			_9.Visible = _F
			_9.Parent = contentFolder
			local _10 = _iw("ScrollingFrame")
			_10.Size = _un(1, 0, 1, 0)
			_10.BackgroundTransparency = 1
			_10.BorderSizePixel = 0
			_10.ScrollBarThickness = 3
			_10.ScrollBarImageColor3 = UI.Accent
			_10.ScrollBarImageTransparency = 0.4
			_10.Parent = _9
			local be = _iw("UIPadding")
			be.PaddingTop = UDim.new(0, 4)
			be.PaddingBottom = UDim.new(0, 36)
			be.PaddingRight = UDim.new(0, 4)
			be.Parent = _10
			local bf = _iw("UIListLayout")
			bf.Padding = UDim.new(0, 6)
			bf.SortOrder = Enum.SortOrder.LayoutOrder
			bf.Parent = _10;
			(bf:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				_10.CanvasSize = _un(0, 0, 0, bf.AbsoluteContentSize.Y + 44)
			end)
			local bg = _iw("Frame")
			bg.Name = "HeaderBanner"
			bg.Size = _un(1, 0, 0, 48)
			bg.BackgroundTransparency = 1
			bg.LayoutOrder = -100
			bg.Parent = _10
			local bh = _iw("Frame")
			bh.Size = _un(0, 36, 0, 36)
			bh.Position = _un(0, 0, 0, 6)
			bh.BackgroundColor3 = UI.Card
			bh.BorderSizePixel = 0
			bh.Parent = bg;
			(_iw("UICorner", bh)).CornerRadius = UDim.new(0, 8)
			local bi = _iw("UIStroke", bh)
			bi.Color = UI.StrokeDim
			bi.Thickness = 0.8
			local bj = _iw("ImageLabel")
			bj.Size = _un(0, 20, 0, 20)
			bj.Position = _un(0.5, 0, 0.5, 0)
			bj.AnchorPoint = _v2(0.5, 0.5)
			bj.BackgroundTransparency = 1
			bj.Image = _1
			bj.ImageColor3 = UI.Accent
			bj.ScaleType = Enum.ScaleType.Fit
			bj.Parent = bh
			_tks(function()
				local _0 = _1:match("%d+$")
				if _0 then
					_pc(function()
						local _1 = game:GetObjects("rbxassetid://" .. _0)
						if _1 and (_1[1] and _1[1]:IsA("Decal")) then
							_6.Image = _1[1].Texture
							bj.Image = _1[1].Texture
						end
					end)
				end
			end)
			local bk = _iw("TextLabel")
			bk.Size = _un(1, -48, 0, 20)
			bk.Position = _un(0, 46, 0, 5)
			bk.BackgroundTransparency = 1
			bk.Text = _2
			bk.TextColor3 = UI.Text
			bk.Font = Enum.Font.GothamBold
			bk.TextSize = 17
			bk.TextXAlignment = Enum.TextXAlignment.Left
			bk.Parent = bg
			local bl = _iw("TextLabel")
			bl.Size = _un(1, -48, 0, 16)
			bl.Position = _un(0, 46, 0, 25)
			bl.BackgroundTransparency = 1
			bl.Text = _3 or ("Configure " .. (_2:lower() .. " options."))
			bl.TextColor3 = UI.TextSub
			bl.Font = Enum.Font.Gotham
			bl.TextSize = 11
			bl.TextXAlignment = Enum.TextXAlignment.Left
			bl.Parent = bg
			tabContainers[_0] = _9
			return _10
		end
		function createSection(_0, _1, _2)
			local _3 = _2 or UI.TextSub
			local _4 = _iw("Frame")
			_4.Size = _un(1, 0, 0, 24)
			_4.BackgroundTransparency = 1
			_4.BorderSizePixel = 0
			_4.Parent = _0
			local _5 = _iw("TextLabel")
			_5.Size = _un(1, -8, 1, 0)
			_5.Position = _un(0, 4, 0, 0)
			_5.BackgroundTransparency = 1
			_5.Text = _1
			_5.TextColor3 = _3
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 12
			_5.TextXAlignment = Enum.TextXAlignment.Left
			_5.Parent = _4
			local _6 = _iw("Frame")
			_6.Size = _un(1, -8, 0, 1)
			_6.Position = _un(0, 4, 1, -2)
			_6.BackgroundColor3 = UI.StrokeDim
			_6.BorderSizePixel = 0
			_6.Parent = _4
		end
		toggleInProgress = _F
		function toggleUI(_0)
			if not mainFrame then
				return
			end
			if w then
				return
			end
			if toggleInProgress then
				return
			end
			local _1 = (_0 ~= nil) and _0 or not mainFrame.Visible
			mainFrame.ClipsDescendants = _T
			local _2 = themes[currentThemeName] or themes.Default
			local _3 = localPlayer:GetMouse()
			if _1 then
				a7()
				toggleInProgress = _T
				a6 = _T
				mainFrame.Visible = _T
				_pc(function()
					if localPlayer then
						localPlayer.DevEnableMouseLock = _T
					end
					local _0 = mainFrame:FindFirstChild("ModalButton")
					if _0 then
						_0.Modal = _F
					end
					_3.Icon = "rbxassetid://26140499"
					UserInputService.MouseBehavior = Enum.MouseBehavior.Default
					UserInputService.MouseIconEnabled = _T
				end)
				mainFrame.Size = _un(0, UI.MainW * 0.8, 0, UI.MainH * 0.8)
				mainFrame.Position = _un(0.5, -(UI.MainW * 0.8) / 2, 0.5, -(UI.MainH * 0.8) / 2)
				mainFrame.BackgroundTransparency = 1
				local _0 = TweenService:Create(
					mainFrame,
					_tw(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
					{ Size = _un(0, UI.MainW, 0, UI.MainH), Position = _un(0.5, -UI.MainW / 2, 0.5, -UI.MainH / 2) }
				)
				local _1 = TweenService:Create(
					mainFrame,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = _2.BgTrans }
				)
				_0:Play()
				_1:Play()
				_0.Completed:Connect(function()
					toggleInProgress = _F
				end)
			else
				toggleInProgress = _T
				a6 = _F
				_pc(function()
					local _0 = mainFrame:FindFirstChild("ModalButton")
					if _0 then
						_0.Modal = _F
					end
					a8()
				end)
				local _0 =
					TweenService:Create(
						mainFrame,
						_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
						{
							Size = _un(0, UI.MainW * 0.8, 0, UI.MainH * 0.8),
							Position = _un(0.5, -(UI.MainW * 0.8) / 2, 0.5, -(UI.MainH * 0.8) / 2),
						}
					)
				local _1 = TweenService:Create(
					mainFrame,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ BackgroundTransparency = 1 }
				)
				_0:Play()
				_1:Play()
				_0.Completed:Connect(function()
					mainFrame.Visible = _F
					mainFrame.Size = _un(0, UI.MainW, 0, UI.MainH)
					mainFrame.Position = _un(0.5, -UI.MainW / 2, 0.5, -UI.MainH / 2)
					mainFrame.BackgroundTransparency = _2.BgTrans
					toggleInProgress = _F
				end)
			end
		end
		G = {}
		G.ToggleUI = function()
			_pc(toggleUI)
		end
		G.ToggleSpeedBoost = function()
			local _0 = localPlayer.Team
			local _1 = _0 and (_0.Name == "Survivors" or _0.Name == "Killer")
			if not _1 then
				u.SpeedBoostEnabled = _F
				_pc(saveSettings)
				if v then
					_pc(v)
				end
				showNotification("Speed Boost", "Speed Boost can only be used as Survivor or Killer!", "warning")
				return
			end
			u.SpeedBoostEnabled = not u.SpeedBoostEnabled
			_pc(applyLocalPlayerModifiers)
			_pc(saveSettings)
			if v then
				_pc(v)
			end
			if u.ShowToggleNotifications then
				showNotification("Speed Boost", u.SpeedBoostEnabled and "Enabled" or "Disabled", "info")
			end
		end
		G.AutoMoonwalk = function()
			u.AutoMoonwalk = not u.AutoMoonwalk
			if not u.AutoMoonwalk then
				_pc(function()
					local _0 = localPlayer.Character
					local _1 = _0 and _0:FindFirstChildOfClass("Humanoid")
					if _1 then
						_1.AutoRotate = _T
					end
				end)
			end
			_pc(saveSettings)
			if v then
				_pc(v)
			end
			if u.ShowToggleNotifications then
				showNotification("Auto Moonwalk", u.AutoMoonwalk and "Enabled" or "Disabled", "info")
			end
		end
		G.CancelGen = function()
			if not (p() and (_0 and _0.CancelGen)) then
				showNotification(
					"Premium Feature \240\159\145\145",
					"Unlock the Premium version to use this feature!",
					"warning"
				)
				return
			end
			if doCancelGen then
				_pc(doCancelGen)
			end
		end
		H = {}
		keybindTipShown = _F
		isBindingKey = _F
		function showKeybindModal()
			if not mainFrame then
				return
			end
			local _0 = _iw("TextButton")
			_0.Size = _un(1, 0, 1, 0)
			_0.BackgroundColor3 = UI.Bg
			_0.BackgroundTransparency = 1
			_0.Text = ""
			_0.AutoButtonColor = _F
			_0.BorderSizePixel = 0
			_0.ZIndex = 500
			_0.Parent = mainFrame;
			(_iw("UICorner", _0)).CornerRadius = UDim.new(0, UI.Radius)
			local _1 = _iw("Frame")
			_1.Size = _un(0, 0, 0, 0)
			_1.Position = _un(0.5, 0, 0.5, 0)
			_1.AnchorPoint = _v2(0.5, 0.5)
			_1.BackgroundColor3 = UI.Card
			_1.BorderSizePixel = 0
			_1.ClipsDescendants = _T
			_1.Parent = _0;
			(_iw("UICorner", _1)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _2 = _iw("UIStroke", _1)
			_2.Color = UI.Accent
			_2.Thickness = 1.2
			_2.Transparency = 0.2
			local _3 = _iw("TextLabel")
			_3.Size = _un(1, 0, 0, 26)
			_3.Position = _un(0, 0, 0, 12)
			_3.BackgroundTransparency = 1
			_3.Text = "Keybind Configuration"
			_3.TextColor3 = UI.AccentCyan
			_3.Font = Enum.Font.GothamBold
			_3.TextSize = 14
			_3.Parent = _1
			local _4 = _iw("TextLabel")
			_4.Size = _un(1, -24, 0, 60)
			_4.Position = _un(0, 12, 0, 42)
			_4.BackgroundTransparency = 1
			_4.Text =
				"\226\128\162 Left-click the button and press any key to bind.\n\n\226\128\162 Right-click the button to reset it to 'None'."
			_4.TextColor3 = UI.TextSub
			_4.Font = Enum.Font.GothamMedium
			_4.TextSize = 11.5
			_4.TextWrapped = _T
			_4.TextXAlignment = Enum.TextXAlignment.Left
			_4.TextYAlignment = Enum.TextYAlignment.Top
			_4.Parent = _1
			local _5 = _iw("TextButton")
			_5.Size = _un(0, 80, 0, 26)
			_5.Position = _un(0.5, -40, 1, -38)
			_5.BackgroundColor3 = UI.Accent
			_5.Text = "Got it"
			_5.TextColor3 = _cr(255, 255, 255)
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 12
			_5.AutoButtonColor = _F
			_5.Parent = _1;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, 5)
			local _6 = _iw("UIStroke", _5)
			_6.Color = UI.Stroke
			_6.Thickness = 0.8
			(TweenService:Create(
				_0,
				_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ BackgroundTransparency = 0.35 }
			)):Play();
			(TweenService:Create(
				_1,
				_tw(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 300, 0, 150) }
			)):Play()
			_5.MouseEnter:Connect(function()
				(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			_5.MouseLeave:Connect(function()
				(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
			end)
			_5.MouseButton1Click:Connect(function()
				(TweenService:Create(
					_0,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ BackgroundTransparency = 1 }
				)):Play();
				(TweenService:Create(
					_1,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.2)
				_pc(function()
					_0:Destroy()
				end)
			end)
		end
		function showConflictModal(_0, _1, _2, _3)
			if not mainFrame then
				return
			end
			local _4 = _iw("TextButton")
			_4.Size = _un(1, 0, 1, 0)
			_4.BackgroundColor3 = UI.Bg
			_4.BackgroundTransparency = 1
			_4.Text = ""
			_4.AutoButtonColor = _F
			_4.BorderSizePixel = 0
			_4.ZIndex = 600
			_4.Parent = mainFrame;
			(_iw("UICorner", _4)).CornerRadius = UDim.new(0, UI.Radius)
			local _5 = _iw("Frame")
			_5.Size = _un(0, 0, 0, 0)
			_5.Position = _un(0.5, 0, 0.5, 0)
			_5.AnchorPoint = _v2(0.5, 0.5)
			_5.BackgroundColor3 = UI.Card
			_5.BorderSizePixel = 0
			_5.ClipsDescendants = _T
			_5.Parent = _4;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _6 = _iw("UIStroke", _5)
			_6.Color = UI.Danger
			_6.Thickness = 1.2
			_6.Transparency = 0.2
			local _7 = _iw("TextLabel")
			_7.Size = _un(1, 0, 0, 26)
			_7.Position = _un(0, 0, 0, 12)
			_7.BackgroundTransparency = 1
			_7.Text = "Keybind Conflict"
			_7.TextColor3 = UI.Danger
			_7.Font = Enum.Font.GothamBold
			_7.TextSize = 14
			_7.Parent = _5
			local function _8(_0)
				local _1 = (_0:gsub("(%u)", " %1")):gsub("^%s*(.-)%s*$", "%1")
				return _1
			end
			local _9 = _iw("TextLabel")
			_9.Size = _un(1, -24, 0, 60)
			_9.Position = _un(0, 12, 0, 42)
			_9.BackgroundTransparency = 1
			_9.Text = _sf(
				"The key '%s' is already bound to '%s'.\n\nChoose 'Replace Other' to bind it here, or 'Keep Other' to keep the existing setting.",
				_0,
				_8(_2)
			)
			_9.TextColor3 = UI.TextSub
			_9.Font = Enum.Font.GothamMedium
			_9.TextSize = 11.5
			_9.TextWrapped = _T
			_9.TextXAlignment = Enum.TextXAlignment.Center
			_9.TextYAlignment = Enum.TextYAlignment.Top
			_9.Parent = _5
			local _10 = _iw("TextButton")
			_10.Size = _un(0, 120, 0, 26)
			_10.Position = _un(0.5, -125, 1, -38)
			_10.BackgroundColor3 = UI.Accent
			_10.Text = "Replace Other"
			_10.TextColor3 = _cr(255, 255, 255)
			_10.Font = Enum.Font.GothamBold
			_10.TextSize = 11.5
			_10.AutoButtonColor = _F
			_10.Parent = _5;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(0, 5)
			local be = _iw("UIStroke", _10)
			be.Color = UI.Stroke
			be.Thickness = 0.8
			local bf = _iw("TextButton")
			bf.Size = _un(0, 120, 0, 26)
			bf.Position = _un(0.5, 5, 1, -38)
			bf.BackgroundColor3 = UI.Elevated
			bf.Text = "Keep Other"
			bf.TextColor3 = UI.TextSub
			bf.Font = Enum.Font.GothamBold
			bf.TextSize = 11.5
			bf.AutoButtonColor = _F
			bf.Parent = _5;
			(_iw("UICorner", bf)).CornerRadius = UDim.new(0, 5)
			local bg = _iw("UIStroke", bf)
			bg.Color = UI.Stroke
			bg.Thickness = 0.8
			(TweenService:Create(
				_4,
				_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ BackgroundTransparency = 0.4 }
			)):Play();
			(TweenService:Create(
				_5,
				_tw(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 320, 0, 150) }
			)):Play()
			local function bh(_0)
				(TweenService:Create(
					_4,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ BackgroundTransparency = 1 }
				)):Play();
				(TweenService:Create(
					_5,
					_tw(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.2)
				_pc(function()
					_4:Destroy()
				end)
				_3(_0)
			end
			_10.MouseEnter:Connect(function()
				(TweenService:Create(_10, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			_10.MouseLeave:Connect(function()
				(TweenService:Create(_10, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
			end)
			bf.MouseEnter:Connect(function()
				(TweenService:Create(bf, _tw(0.15), { BackgroundColor3 = UI.HoverCard, TextColor3 = UI.Text })):Play()
			end)
			bf.MouseLeave:Connect(function()
				(TweenService:Create(bf, _tw(0.15), { BackgroundColor3 = UI.Elevated, TextColor3 = UI.TextSub })):Play()
			end)
			_10.MouseButton1Click:Connect(function()
				bh("replace")
			end)
			bf.MouseButton1Click:Connect(function()
				bh("keep")
			end)
		end
		local function be(_0)
			if not _0 then
				return "None"
			end
			if _0 == "MouseButton1" then
				return "M1"
			end
			if _0 == "MouseButton2" then
				return "M2"
			end
			if _0 == "MouseButton3" then
				return "M3"
			end
			if _0 == "ThumbButton1" then
				return "M4"
			end
			if _0 == "ThumbButton2" then
				return "M5"
			end
			if _0 == "ButtonA" then
				return "\240\159\142\174 A"
			end
			if _0 == "ButtonB" then
				return "\240\159\142\174 B"
			end
			if _0 == "ButtonX" then
				return "\240\159\142\174 X"
			end
			if _0 == "ButtonY" then
				return "\240\159\142\174 Y"
			end
			if _0 == "ButtonL1" then
				return "\240\159\142\174 LB"
			end
			if _0 == "ButtonR1" then
				return "\240\159\142\174 RB"
			end
			if _0 == "ButtonL2" then
				return "\240\159\142\174 LT"
			end
			if _0 == "ButtonR2" then
				return "\240\159\142\174 RT"
			end
			if _0 == "ButtonL3" then
				return "\240\159\142\174 L3"
			end
			if _0 == "ButtonR3" then
				return "\240\159\142\174 R3"
			end
			if _0 == "ButtonSelect" then
				return "\240\159\142\174 Select"
			end
			if _0 == "ButtonStart" then
				return "\240\159\142\174 Start"
			end
			if _0 == "DPadUp" then
				return "\240\159\142\174 D-Up"
			end
			if _0 == "DPadDown" then
				return "\240\159\142\174 D-Down"
			end
			if _0 == "DPadLeft" then
				return "\240\159\142\174 D-Left"
			end
			if _0 == "DPadRight" then
				return "\240\159\142\174 D-Right"
			end
			return _0
		end
		function createKeybindButton(_0, _1, _2)
			local _3 = _F
			local _4 = _iw("TextButton")
			_4.Size = _un(0, 50, 0, 18)
			_4.BackgroundColor3 = UI.Elevated
			_4.BackgroundTransparency = 0.2
			if n then
				_4.Text = u.MobileButtons and u.MobileButtons[_1] or "None"
			else
				_4.Text = be(u.Keybinds and u.Keybinds[_1] or "None")
			end
			_4.TextColor3 = UI.TextSub
			_4.Font = Enum.Font.Gotham
			_4.TextSize = 10
			_4.AutoButtonColor = _F
			_4.Parent = _0;
			(_iw("UICorner", _4)).CornerRadius = UDim.new(0, 4)
			local _5 = _iw("UIStroke", _4)
			_5.Color = UI.Stroke
			_5.Thickness = 0.8
			local function _6()
				if n then
					_4.Text = u.MobileButtons and u.MobileButtons[_1] or "None"
				else
					_4.Text = be(u.Keybinds and u.Keybinds[_1] or "None")
				end
			end
			H[_1] = _6
			_4.MouseButton1Click:Connect(function()
				if n then
					showMobileKeybindPrompt(_1, function(_0)
						if not _0 or _0:gsub("%s+", "") == "" then
							if u.MobileButtons then
								u.MobileButtons[_1] = nil
							end
							if mobileFloatingButtons[_1] then
								_pc(function()
									mobileFloatingButtons[_1]:Destroy()
								end)
								mobileFloatingButtons[_1] = nil
							end
							showNotification("Button Removed", "Floating button removed.", "info")
						else
							local _2 = _0:sub(1, 6)
							if u.MobileButtons then
								u.MobileButtons[_1] = _2
							end
							createOrUpdateMobileFloatingButton(_1, _2)
							showNotification("Button Setup", "Floating button '" .. (_2 .. "' setup!"), "success")
						end
						_pc(saveSettings)
						_6()
					end)
					return
				end
				if _3 then
					return
				end
				if not keybindTipShown then
					keybindTipShown = _T
					_pc(showKeybindModal)
				end
				_3 = _T
				isBindingKey = _T
				_4.Text = "..."
				_4.TextColor3 = UI.Accent
				local _0
				_0 = UserInputService.InputBegan:Connect(function(_2)
					_pc(function() end)
					local _5 = (
						_2.UserInputType == Enum.UserInputType.Gamepad1
						or _2.UserInputType == Enum.UserInputType.Gamepad2
						or _2.UserInputType == Enum.UserInputType.Gamepad3
						or _2.UserInputType == Enum.UserInputType.Gamepad4
					)
					local _7 = _2.UserInputType == Enum.UserInputType.Keyboard or _5
					local _8 = _2.UserInputType == Enum.UserInputType.MouseButton3
					if _7 or _8 then
						local _5 = _7 and _2.KeyCode.Name or _2.UserInputType.Name
						local _8 = (_2.UserInputType == Enum.UserInputType.Keyboard)
						if _8 and (_5 == "Escape" or _5 == "Backspace" or _5 == "Delete") then
							if u.Keybinds then
								u.Keybinds[_1] = "None"
							end
							_3 = _F
							task.defer(function()
								isBindingKey = _F
							end)
							_6()
							_4.TextColor3 = UI.TextSub
							_pc(saveSettings)
							_0:Disconnect()
						else
							local _2 = nil
							if u.Keybinds then
								for _0, _3 in _pr(u.Keybinds) do
									if _0 ~= _1 and _3 == _5 then
										_2 = _0
										break
									end
								end
							end
							if _2 then
								_0:Disconnect()
								task.defer(function()
									isBindingKey = _F
								end)
								showConflictModal(_5, _1, _2, function(_0)
									if _0 == "replace" then
										if u.Keybinds then
											u.Keybinds[_2] = "None"
											u.Keybinds[_1] = _5
										end
										if H[_2] then
											H[_2]()
										end
										showNotification(
											"Keybind Conflict",
											"Replaced other keybind successfully.",
											"success"
										)
									else
										if u.Keybinds then
											u.Keybinds[_1] = "None"
										end
									end
									_3 = _F
									_6()
									_4.TextColor3 = UI.TextSub
									_pc(saveSettings)
								end)
							else
								if u.Keybinds then
									u.Keybinds[_1] = _5
								end
								_3 = _F
								task.defer(function()
									isBindingKey = _F
								end)
								_6()
								_4.TextColor3 = UI.TextSub
								_pc(saveSettings)
								_0:Disconnect()
							end
						end
					end
				end)
			end)
			_4.MouseButton2Click:Connect(function()
				if _3 then
					return
				end
				if u.Keybinds then
					u.Keybinds[_1] = "None"
				end
				_6()
				_pc(saveSettings)
				showNotification("Keybind Reset", "Keybind reset successfully.", "info")
			end)
			local _7 = {
				InstantEscape = "Instant Escape",
				CancelGen = "Generator Buff",
				NoclipVaultsPallets = "Noclip Vaults & Pallets",
				RevolverAutofarm = "Enable Revolver Autofarm [BETA]",
				InstantHeal = "Instant Heal",
				InstantBandage = "Instant Bandage",
				BlockVaultPalletInteraction = "Block/Unlock Vaults & Pallets",
				BlockVaults = "Block Vaults",
				BlockPallets = "Block Pallets",
				UnlockVaults = "Unlock Vaults",
				UnlockPallets = "Unlock Pallets",
				AutoFleeKiller = "Auto Flee Killer (Dist < 35)",
				AutoSkillCheck = "Auto Skill Check",
				InstantSkillCheck = "Instant Skill Check",
				AntiWiggle = "Anti Wiggle",
				FrenzyParry = "Frenzy Parry (Ignore during Frenzy)",
				SimulateParryAnimation = "Simulate Parry Animation",
				AutoDodge = "Auto Dodge",
				NoCooldownStalker = "No Cooldown Stalker",
				KillGrab = "Kill Grab",
				SpearTrajectory = "Spear Trajectory",
				SpearAimbot = "Spear Aimbot",
				SpearSilentAim = "Spear Silent Aim",
				RevolverSilentAim = "Revolver Silent Aim",
				Masked_Richter = "MASKED - Richter",
				Masked_Alex = "MASKED - Alex",
				Masked_Brandon = "MASKED - Brandon",
				Masked_Rabbit = "MASKED - Rabbit",
				Masked_Cobra = "MASKED - Cobra",
				Masked_Tony = "MASKED - Tony",
				Masked_Normal = "MASKED - Normal",
				InfiniteLunge = "Infinite Lunge",
			}
			local _8 = _7[_1]
			G[_1] = function(...)
				if _8 and not p() then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					return
				end
				return _2(...)
			end
			return _4
		end
		function createToggle(_0, _1, _2, _3, _4, _5)
			local _6 = A(_1)
			local _7 = _1
			if not p() and _6 then
				_7 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _8 = nil
			if _4 == nil or _4 == UI.Accent then
				_8 = "Accent"
			elseif _4 == UI.AccentCyan then
				_8 = "AccentCyan"
			elseif _4 == UI.AccentGreen then
				_8 = "AccentGreen"
			elseif _4 == UI.AccentRed then
				_8 = "AccentRed"
			end
			local function _9()
				if _8 and UI[_8] then
					return UI[_8]
				end
				return _4 or UI.Accent
			end
			local _10 = _9()
			local bf = _iw("Frame")
			bf.Size = _un(1, 0, 0, 30)
			bf.BackgroundColor3 = UI.Card
			bf.BackgroundTransparency = 0.9
			bf.BorderSizePixel = 0
			bf.Parent = _0;
			(_iw("UICorner", bf)).CornerRadius = UDim.new(0, UI.CardRadius)
			local bg = _iw("UIStroke", bf)
			bg.Color = UI.StrokeDim
			bg.Thickness = 0.8
			bf.MouseEnter:Connect(function()
				(TweenService:Create(bg, _tw(0.2), { Color = UI.Stroke, Thickness = 1 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.75 })):Play()
			end)
			bf.MouseLeave:Connect(function()
				(TweenService:Create(bg, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.9 })):Play()
			end)
			local bh = _5 ~= nil
			local bi = _iw("TextButton")
			bi.Size = _un(0, 16, 0, 16)
			bi.Position = _un(0, 8, 0.5, -8)
			bi.BackgroundColor3 = _2 and _10 or UI.Elevated
			bi.BackgroundTransparency = _2 and 0 or 0.6
			bi.Text = _2 and "\226\156\147" or ""
			bi.TextColor3 = _cr(255, 255, 255)
			bi.Font = Enum.Font.GothamBold
			bi.TextSize = 11
			bi.AutoButtonColor = _F
			bi.Parent = bf;
			(_iw("UICorner", bi)).CornerRadius = UDim.new(0, 4)
			local bj = _iw("UIStroke", bi)
			bj.Color = _2 and _10 or UI.Stroke
			bj.Thickness = 0.9
			local bk = _iw("TextLabel")
			bk.RichText = _T
			bk.Size = bh and _un(1, -110, 1, 0) or _un(1, -38, 1, 0)
			bk.Position = _un(0, 32, 0, 0)
			bk.BackgroundTransparency = 1
			bk.Text = _7
			bk.TextColor3 = UI.Text
			bk.Font = Enum.Font.GothamSemibold
			bk.TextSize = 12.5
			bk.TextXAlignment = Enum.TextXAlignment.Left
			bk.Parent = bf
			local bl = _2
			local function bm(_0, _1)
				bl = _0
				local _2 = _9();
				(TweenService:Create(
					bi,
					_tw(0.15, Enum.EasingStyle.Quad),
					{ BackgroundColor3 = bl and _2 or UI.Elevated, BackgroundTransparency = bl and 0 or 0.6 }
				)):Play()
				bi.Text = bl and "\226\156\147" or ""
				(TweenService:Create(bj, _tw(0.15), { Color = bl and _2 or UI.Stroke })):Play()
				if _1 and _3 then
					_pc(_3, _0)
				end
			end
			local function bn()
				if not p() and _6 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					bm(_F)
					return
				end
				bm(not bl)
				if _3 then
					_pc(_3, bl)
				end
			end
			bi.MouseButton1Click:Connect(bn)
			local bo = _iw("TextButton")
			bo.Size = _un(1, bh and -80 or 0, 1, 0)
			bo.BackgroundTransparency = 1
			bo.Text = ""
			bo.Parent = bf
			bo.MouseButton1Click:Connect(bn)
			if bh then
				local _0 = createKeybindButton(bf, _5, function()
					if not p() and _6 then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						return
					end
					local _0 = not bl
					bm(_0)
					if _3 then
						_pc(_3, _0)
					end
					if u.ShowToggleNotifications then
						local _2 = _0 and "ENABLED" or "DISABLED"
						local _3 = _0 and "success" or "warning"
						showNotification(_1, "Toggled: " .. _2, _3)
					end
				end)
				_0.Position = _un(1, -74, 0.5, -9)
			end
			return { setValue = bm }
		end
		function createButton(_0, _1, _2, _3, _4, _5)
			local _6 = A(_1)
			local _7 = _1
			if not p() and _6 then
				_7 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _8 = nil
			if _4 == nil or _4 == UI.Accent then
				_8 = "Accent"
			elseif _4 == UI.AccentCyan then
				_8 = "AccentCyan"
			elseif _4 == UI.AccentGreen then
				_8 = "AccentGreen"
			elseif _4 == UI.AccentRed then
				_8 = "AccentRed"
			end
			local function _9()
				if _8 and UI[_8] then
					return UI[_8]
				end
				return _4 or UI.Accent
			end
			local _10 = _9()
			local bf = _iw("Frame")
			bf.Size = _un(1, 0, 0, 32)
			bf.BackgroundColor3 = UI.Card
			bf.BackgroundTransparency = 0.8
			bf.BorderSizePixel = 0
			bf.Parent = _0;
			(_iw("UICorner", bf)).CornerRadius = UDim.new(0, UI.CardRadius)
			local bg = _iw("UIStroke", bf)
			bg.Color = UI.StrokeDim
			bg.Thickness = 0.8
			bf.MouseEnter:Connect(function()
				(TweenService:Create(bg, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			bf.MouseLeave:Connect(function()
				(TweenService:Create(bg, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local bh = _5 ~= nil
			local bi = _iw("TextLabel")
			bi.RichText = _T
			bi.Size = bh and _un(1, -170, 1, 0) or _un(0.5, 0, 1, 0)
			bi.Position = _un(0, 10, 0, 0)
			bi.BackgroundTransparency = 1
			bi.Text = _7
			bi.TextColor3 = UI.Text
			bi.Font = Enum.Font.GothamSemibold
			bi.TextSize = 13
			bi.TextXAlignment = Enum.TextXAlignment.Left
			bi.Parent = bf
			local bj = _iw("Frame")
			bj.Size = _un(0, 96, 0, 20)
			bj.Position = _un(1, -106, 0.5, -10)
			bj.BackgroundColor3 = _10
			bj.BorderSizePixel = 0
			bj.Parent = bf;
			(_iw("UICorner", bj)).CornerRadius = UDim.new(0, 5)
			local bk = _iw("UIStroke", bj)
			bk.Color = UI.Stroke:Lerp(_10, 0.5)
			bk.Thickness = 0.8
			local bl = _iw("TextButton")
			bl.Size = _un(1, 0, 1, 0)
			bl.BackgroundTransparency = 1
			bl.Text = ((_2 or "TRIGGER")):upper()
			bl.TextColor3 = _cr(255, 255, 255)
			bl.Font = Enum.Font.GothamBold
			bl.TextSize = 11
			bl.AutoButtonColor = _F
			bl.Parent = bj
			bl.MouseEnter:Connect(function()
				local _0 = _9();
				(TweenService:Create(bj, _tw(0.15), { BackgroundColor3 = _0:Lerp(_cr(255, 255, 255), 0.15) })):Play()
			end)
			bl.MouseLeave:Connect(function()
				local _0 = _9();
				(TweenService:Create(bj, _tw(0.15), { BackgroundColor3 = _0 })):Play()
			end)
			bl.MouseButton1Click:Connect(function()
				_pc(_3)
			end)
			if bh then
				local _0 = createKeybindButton(bf, _5, function()
					_pc(_3)
					if u.ShowToggleNotifications then
						showNotification(_1, "Triggered action", "info")
					end
				end)
				_0.Position = _un(1, -164, 0.5, -9)
			end
			return bf
		end
		function createSubToggle(_0, _1, _2, _3)
			local _4 = A(_1)
			local _5 = _1
			if not p() and _4 then
				_5 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _6 = _iw("Frame")
			_6.Size = _un(1, 0, 0, 24)
			_6.BackgroundTransparency = 1
			_6.BorderSizePixel = 0
			_6.Parent = _0
			local _7 = _iw("Frame")
			_7.Size = _un(0, 1, 0.5, 0)
			_7.Position = _un(0, 14, 0.25, 0)
			_7.BackgroundColor3 = UI.Stroke
			_7.BorderSizePixel = 0
			_7.Parent = _6
			local _8 = _iw("TextLabel")
			_8.RichText = _T
			_8.Size = _un(1, -68, 1, 0)
			_8.Position = _un(0, 22, 0, 0)
			_8.BackgroundTransparency = 1
			_8.Text = _5
			_8.TextColor3 = UI.TextSub
			_8.Font = Enum.Font.Gotham
			_8.TextSize = 12.5
			_8.TextXAlignment = Enum.TextXAlignment.Left
			_8.Parent = _6
			local _9 = _iw("TextButton")
			_9.Size = _un(0, 28, 0, 14)
			_9.Position = _un(1, -38, 0.5, -7)
			_9.BackgroundColor3 = _2 and UI.Accent or UI.Elevated
			_9.Text = ""
			_9.AutoButtonColor = _F
			_9.Parent = _6;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(1, 0)
			local _10 = _iw("Frame")
			_10.Size = _un(0, 10, 0, 10)
			_10.Position = _2 and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5)
			_10.BackgroundColor3 = _cr(220, 220, 240)
			_10.BorderSizePixel = 0
			_10.Parent = _9;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(1, 0)
			local bf = _2
			local function bg(_0)
				bf = _0;
				(TweenService:Create(
					_9,
					_tw(0.15, Enum.EasingStyle.Quad),
					{ BackgroundColor3 = bf and UI.Accent or UI.Elevated }
				)):Play();
				(TweenService:Create(
					_10,
					_tw(0.15, Enum.EasingStyle.Quad),
					{ Position = bf and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5) }
				)):Play()
			end
			_9.MouseButton1Click:Connect(function()
				if not p() and _4 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					bg(_F)
					return
				end
				bg(not bf)
				_3(bf)
			end)
			return { setValue = bg }
		end
		function createCollapsibleGroup(_0, _1, _2)
			local _3 = A(_1)
			local _4 = _1
			if not p() and _3 then
				_4 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _5 = nil
			if _2 == nil or _2 == UI.Accent then
				_5 = "Accent"
			elseif _2 == UI.AccentCyan then
				_5 = "AccentCyan"
			elseif _2 == UI.AccentGreen then
				_5 = "AccentGreen"
			elseif _2 == UI.AccentRed then
				_5 = "AccentRed"
			end
			local function _6()
				if _5 and UI[_5] then
					return UI[_5]
				end
				return _2 or UI.Accent
			end
			local _7 = _6()
			local _8 = _iw("Frame")
			_8.Size = _un(1, 0, 0, 0)
			_8.BackgroundTransparency = 1
			_8.AutomaticSize = Enum.AutomaticSize.Y
			_8.BorderSizePixel = 0
			_8.Parent = _0
			local _9 = _iw("UIListLayout")
			_9.SortOrder = Enum.SortOrder.LayoutOrder
			_9.Padding = UDim.new(0, 4)
			_9.Parent = _8
			local _10 = _iw("TextButton")
			_10.Size = _un(1, 0, 0, 32)
			_10.BackgroundTransparency = 1
			_10.BorderSizePixel = 0
			_10.Text = ""
			_10.AutoButtonColor = _F
			_10.LayoutOrder = 1
			_10.Parent = _8
			local bf = _iw("Frame")
			bf.Size = _un(1, 0, 1, 0)
			bf.Position = _un(0.5, 0, 0.5, 0)
			bf.AnchorPoint = _v2(0.5, 0.5)
			bf.BackgroundColor3 = UI.Card
			bf.BackgroundTransparency = 0.8
			bf.BorderSizePixel = 0
			bf.Parent = _10
			local bg = _iw("UICorner", bf)
			bg.CornerRadius = UDim.new(0, UI.CardRadius)
			local bh = _iw("UIStroke", bf)
			bh.Color = UI.StrokeDim
			bh.Thickness = 0.8
			_10.MouseEnter:Connect(function()
				(TweenService:Create(bh, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_10.MouseLeave:Connect(function()
				(TweenService:Create(bh, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(bf, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local bi = _iw("TextLabel")
			bi.Size = _un(0, 16, 0, 16)
			bi.Position = _un(0, 14, 0.5, 0)
			bi.AnchorPoint = _v2(0.5, 0.5)
			bi.BackgroundTransparency = 1
			bi.Text = "\226\150\182"
			bi.TextColor3 = UI.TextSub
			bi.Font = Enum.Font.GothamBold
			bi.TextSize = 8
			bi.Parent = bf
			local bj = _iw("TextLabel")
			bj.RichText = _T
			bj.Size = _un(1, -40, 1, 0)
			bj.Position = _un(0, 26, 0, 0)
			bj.BackgroundTransparency = 1
			bj.Text = _4
			bj.TextColor3 = UI.Text
			bj.Font = Enum.Font.GothamSemibold
			bj.TextSize = 13
			bj.TextXAlignment = Enum.TextXAlignment.Left
			bj.Parent = bf
			local bk = _iw("Frame")
			bk.Size = _un(1, 0, 0, 0)
			bk.BackgroundTransparency = 1
			bk.BorderSizePixel = 0
			bk.ClipsDescendants = _T
			bk.LayoutOrder = 2
			bk.Parent = _8
			local bl = _iw("UIListLayout")
			bl.SortOrder = Enum.SortOrder.LayoutOrder
			bl.Padding = UDim.new(0, 4)
			bl.Parent = bk
			local bm = _iw("UIPadding")
			bm.PaddingLeft = UDim.new(0, 14)
			bm.PaddingRight = UDim.new(0, 2)
			bm.Parent = bk
			local bn = _F;
			(bl:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if bn then
					bk.Size = _un(1, 0, 0, bl.AbsoluteContentSize.Y)
				end
			end)
			local function bo(_0)
				if _0 == nil then
					bn = not bn
				else
					bn = _0
				end
				local _1 = _6();
				(TweenService:Create(
					bi,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Rotation = bn and 90 or 0, TextColor3 = bn and _1 or UI.TextSub }
				)):Play();
				(TweenService:Create(
					bf,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = bn and 0.7 or 0.8 }
				)):Play();
				(TweenService:Create(
					bh,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Color = bn and _1 or UI.StrokeDim }
				)):Play()
				local _2 = bn and bl.AbsoluteContentSize.Y or 0
				(TweenService:Create(
					bk,
					_tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Size = _un(1, 0, 0, _2) }
				)):Play()
			end
			_10.MouseButton1Click:Connect(function()
				if not p() and _3 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					return
				end
				bo()
			end)
			return { content = bk, toggleExpand = bo }
		end
		function createCollapsibleToggle(_0, _1, _2, _3, _4, _5)
			local _6 = A(_1)
			local bf = _6
			local _7 = _1
			if not p() and _6 then
				_7 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _8 = nil
			if _4 == nil or _4 == UI.Accent then
				_8 = "Accent"
			elseif _4 == UI.AccentCyan then
				_8 = "AccentCyan"
			elseif _4 == UI.AccentGreen then
				_8 = "AccentGreen"
			elseif _4 == UI.AccentRed then
				_8 = "AccentRed"
			end
			local function _9()
				if _8 and UI[_8] then
					return UI[_8]
				end
				return _4 or UI.Accent
			end
			local _10 = _9()
			local bg = _iw("Frame")
			bg.Size = _un(1, 0, 0, 0)
			bg.BackgroundTransparency = 1
			bg.AutomaticSize = Enum.AutomaticSize.Y
			bg.BorderSizePixel = 0
			bg.Parent = _0
			local bh = _iw("UIListLayout")
			bh.SortOrder = Enum.SortOrder.LayoutOrder
			bh.Padding = UDim.new(0, 4)
			bh.Parent = bg
			local bi = _iw("TextButton")
			bi.Size = _un(1, 0, 0, 32)
			bi.BackgroundTransparency = 1
			bi.BorderSizePixel = 0
			bi.Text = ""
			bi.AutoButtonColor = _F
			bi.LayoutOrder = 1
			bi.Parent = bg
			local bj = _iw("Frame")
			bj.Size = _un(1, 0, 1, 0)
			bj.Position = _un(0.5, 0, 0.5, 0)
			bj.AnchorPoint = _v2(0.5, 0.5)
			bj.BackgroundColor3 = UI.Card
			bj.BackgroundTransparency = 0.8
			bj.BorderSizePixel = 0
			bj.Parent = bi
			local bk = _iw("UICorner", bj)
			bk.CornerRadius = UDim.new(0, UI.CardRadius)
			local bl = _iw("UIStroke", bj)
			bl.Color = UI.StrokeDim
			bl.Thickness = 0.8
			bi.MouseEnter:Connect(function()
				(TweenService:Create(bl, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(bj, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			bi.MouseLeave:Connect(function()
				(TweenService:Create(bl, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(bj, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local bm = _iw("UIScale", bj)
			bm.Scale = 1
			local bn = _iw("TextLabel")
			bn.Size = _un(0, 16, 0, 16)
			bn.Position = _un(0, 14, 0.5, 0)
			bn.AnchorPoint = _v2(0.5, 0.5)
			bn.BackgroundTransparency = 1
			bn.Text = "\226\150\182"
			bn.TextColor3 = UI.TextSub
			bn.Font = Enum.Font.GothamBold
			bn.TextSize = 8
			bn.Parent = bj
			local bo = _5 ~= nil
			local bp = _iw("TextLabel")
			bp.RichText = _T
			bp.Size = bo and _un(1, -134, 1, 0) or _un(1, -74, 1, 0)
			bp.Position = _un(0, 26, 0, 0)
			bp.BackgroundTransparency = 1
			bp.Text = _7
			bp.TextColor3 = UI.Text
			bp.Font = Enum.Font.GothamSemibold
			bp.TextSize = 13
			bp.TextXAlignment = Enum.TextXAlignment.Left
			bp.Parent = bj
			local bq = _iw("TextButton")
			bq.Size = _un(0, 34, 0, 18)
			bq.Position = _un(1, -44, 0.5, -9)
			bq.BackgroundColor3 = _2 and _10 or UI.Elevated
			bq.Text = ""
			bq.AutoButtonColor = _F
			bq.Parent = bj;
			(_iw("UICorner", bq)).CornerRadius = UDim.new(1, 0)
			local br = _iw("UIStroke", bq)
			br.Color = _2 and _10 or UI.Stroke
			br.Thickness = 1
			local bs = _iw("Frame")
			bs.Size = _un(0, 12, 0, 12)
			bs.Position = _2 and _un(1, -15, 0.5, -6) or _un(0, 3, 0.5, -6)
			bs.BackgroundColor3 = _cr(255, 255, 255)
			bs.BorderSizePixel = 0
			bs.Parent = bq;
			(_iw("UICorner", bs)).CornerRadius = UDim.new(1, 0)
			local bt = _iw("Frame")
			bt.Size = _un(1, 0, 0, 0)
			bt.BackgroundTransparency = 1
			bt.BorderSizePixel = 0
			bt.ClipsDescendants = _T
			bt.LayoutOrder = 2
			bt.Parent = bg
			local bu = _iw("UIListLayout")
			bu.SortOrder = Enum.SortOrder.LayoutOrder
			bu.Padding = UDim.new(0, 4)
			bu.Parent = bt
			local bv = _iw("UIPadding")
			bv.PaddingLeft = UDim.new(0, 14)
			bv.PaddingRight = UDim.new(0, 2)
			bv.Parent = bt
			local bw = _F
			local function bx(_0)
				if _0 == nil then
					bw = not bw
				else
					bw = _0
				end
				local _1 = _9();
				(TweenService:Create(
					bn,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Rotation = bw and 90 or 0, TextColor3 = bw and _1 or UI.TextSub }
				)):Play();
				(TweenService:Create(
					bj,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = bw and 0.7 or 0.8 }
				)):Play();
				(TweenService:Create(
					bl,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Color = bw and _1 or UI.StrokeDim }
				)):Play()
				local _2 = bw and bu.AbsoluteContentSize.Y or 0
				(TweenService:Create(
					bt,
					_tw(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Size = _un(1, 0, 0, _2) }
				)):Play()
			end
			bi.MouseButton1Click:Connect(function()
				if not p() and _6 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					return
				end
				bx()
			end)
			bi.MouseEnter:Connect(function()
				(TweenService:Create(
					bj,
					_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = bw and 0.6 or 0.7 }
				)):Play()
				if not bw then
					(TweenService:Create(
						bl,
						_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Color = UI.Stroke, Thickness = 1.1 }
					)):Play()
				end
			end)
			bi.MouseLeave:Connect(function()
				local _0 = _9();
				(TweenService:Create(
					bj,
					_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ BackgroundTransparency = bw and 0.7 or 0.8 }
				)):Play();
				(TweenService:Create(
					bl,
					_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Color = bw and _0 or UI.StrokeDim, Thickness = 0.8 }
				)):Play();
				(TweenService:Create(bm, _tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })):Play()
			end)
			bi.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					(TweenService:Create(
						bm,
						_tw(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Scale = 0.96 }
					)):Play()
				end
			end)
			bi.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					(TweenService:Create(bm, _tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Scale = 1 })):Play()
				end
			end);
			(bu:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if bw then
					bt.Size = _un(1, 0, 0, bu.AbsoluteContentSize.Y)
				end
			end)
			local function by(_0, _1, _2)
				local _3 = _iw("Frame")
				_3.Size = _un(1, 0, 0, 24)
				_3.BackgroundTransparency = 1
				_3.BorderSizePixel = 0
				_3.Parent = bt
				local _4 = _iw("Frame")
				_4.Size = _un(0, 1, 0.5, 0)
				_4.Position = _un(0, 14, 0.25, 0)
				_4.BackgroundColor3 = UI.Stroke
				_4.BorderSizePixel = 0
				_4.Parent = _3
				local _5 = _iw("TextLabel")
				_5.Size = _un(1, -68, 1, 0)
				_5.Position = _un(0, 22, 0, 0)
				_5.BackgroundTransparency = 1
				_5.Text = _0
				_5.TextColor3 = UI.TextSub
				_5.Font = Enum.Font.Gotham
				_5.TextSize = 12.5
				_5.TextXAlignment = Enum.TextXAlignment.Left
				_5.Parent = _3
				local _6 = _iw("TextButton")
				_6.Size = _un(0, 28, 0, 14)
				_6.Position = _un(1, -38, 0.5, -7)
				_6.BackgroundColor3 = _1 and UI.Accent or UI.Elevated
				_6.Text = ""
				_6.AutoButtonColor = _F
				_6.Parent = _3;
				(_iw("UICorner", _6)).CornerRadius = UDim.new(1, 0)
				local _7 = _iw("Frame")
				_7.Size = _un(0, 10, 0, 10)
				_7.Position = _1 and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5)
				_7.BackgroundColor3 = _cr(220, 220, 240)
				_7.BorderSizePixel = 0
				_7.Parent = _6;
				(_iw("UICorner", _7)).CornerRadius = UDim.new(1, 0)
				local _8 = _1
				local function _10(_0)
					_8 = _0;
					(TweenService:Create(
						_6,
						_tw(0.15, Enum.EasingStyle.Quad),
						{ BackgroundColor3 = _8 and _9() or UI.Elevated }
					)):Play();
					(TweenService:Create(
						_7,
						_tw(0.15, Enum.EasingStyle.Quad),
						{ Position = _8 and _un(1, -12, 0.5, -5) or _un(0, 2, 0.5, -5) }
					)):Play()
				end
				_6.MouseButton1Click:Connect(function()
					_10(not _8)
					_2(_8)
				end)
				return { setValue = _10 }
			end
			local bz = _2
			local function bA(_0, _1)
				bz = _0
				local _2 = _9();
				(TweenService:Create(
					bq,
					_tw(0.18, Enum.EasingStyle.Quad),
					{ BackgroundColor3 = bz and _2 or UI.Elevated }
				)):Play();
				(TweenService:Create(br, _tw(0.18), { Color = bz and _2 or UI.Stroke })):Play();
				(TweenService:Create(
					bs,
					_tw(0.18, Enum.EasingStyle.Quad),
					{ Position = bz and _un(1, -15, 0.5, -6) or _un(0, 3, 0.5, -6) }
				)):Play()
				if _1 and _3 then
					_pc(_3, _0)
				end
			end
			bq.MouseButton1Click:Connect(function()
				if not p() and _6 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					bA(_F)
					return
				end
				bA(not bz)
				_3(bz)
			end)
			if bo then
				local _0 = createKeybindButton(bj, _5, function()
					if not p() and _6 then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						return
					end
					local _0 = not bz
					bA(_0)
					_3(_0)
					if u.ShowToggleNotifications then
						local _2 = _0 and "ENABLED" or "DISABLED"
						local _3 = _0 and "success" or "warning"
						showNotification(_1, "Toggled: " .. _2, _3)
					end
				end)
				_0.Position = _un(1, -104, 0.5, -9)
			end
			return { addSubToggle = by, toggleExpand = bx, setValue = bA, content = bt }
		end
		function createCollapsibleHeader(_0, _1, _2)
			local _3 = _2 or UI.Accent
			local _4 = _iw("Frame")
			_4.Size = _un(1, 0, 0, 0)
			_4.BackgroundTransparency = 1
			_4.AutomaticSize = Enum.AutomaticSize.Y
			_4.BorderSizePixel = 0
			_4.Parent = _0
			local _5 = _iw("UIListLayout")
			_5.SortOrder = Enum.SortOrder.LayoutOrder
			_5.Padding = UDim.new(0, 4)
			_5.Parent = _4
			local _6 = _iw("TextButton")
			_6.Size = _un(1, 0, 0, 32)
			_6.BackgroundTransparency = 1
			_6.BorderSizePixel = 0
			_6.Text = ""
			_6.AutoButtonColor = _F
			_6.LayoutOrder = 1
			_6.Parent = _4
			local _7 = _iw("Frame")
			_7.Size = _un(1, 0, 1, 0)
			_7.Position = _un(0.5, 0, 0.5, 0)
			_7.AnchorPoint = _v2(0.5, 0.5)
			_7.BackgroundColor3 = UI.Card
			_7.BackgroundTransparency = 0.8
			_7.BorderSizePixel = 0
			_7.Parent = _6
			local _8 = _iw("UICorner", _7)
			_8.CornerRadius = UDim.new(0, UI.CardRadius)
			local _9 = _iw("UIStroke", _7)
			_9.Color = UI.StrokeDim
			_9.Thickness = 0.8
			_6.MouseEnter:Connect(function()
				(TweenService:Create(_9, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(_7, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_6.MouseLeave:Connect(function()
				(TweenService:Create(_9, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(_7, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local _10 = _iw("UIScale", _7)
			_10.Scale = 1
			local bf = _iw("TextLabel")
			bf.Size = _un(0, 16, 0, 16)
			bf.Position = _un(0, 14, 0.5, 0)
			bf.AnchorPoint = _v2(0.5, 0.5)
			bf.BackgroundTransparency = 1
			bf.Text = "\226\150\182"
			bf.TextColor3 = UI.TextSub
			bf.Font = Enum.Font.GothamBold
			bf.TextSize = 8
			bf.Parent = _7
			local bg = _iw("TextLabel")
			bg.Size = _un(1, -44, 1, 0)
			bg.Position = _un(0, 26, 0, 0)
			bg.BackgroundTransparency = 1
			bg.Text = _1
			bg.TextColor3 = UI.Text
			bg.Font = Enum.Font.GothamSemibold
			bg.TextSize = 13
			bg.TextXAlignment = Enum.TextXAlignment.Left
			bg.Parent = _7
			local bh = _iw("Frame")
			bh.Size = _un(1, 0, 0, 0)
			bh.BackgroundTransparency = 1
			bh.BorderSizePixel = 0
			bh.ClipsDescendants = _T
			bh.LayoutOrder = 2
			bh.Parent = _4
			local bi = _iw("UIListLayout")
			bi.SortOrder = Enum.SortOrder.LayoutOrder
			bi.Padding = UDim.new(0, 4)
			bi.Parent = bh
			local bj = _iw("UIPadding")
			bj.PaddingLeft = UDim.new(0, 14)
			bj.PaddingRight = UDim.new(0, 2)
			bj.Parent = bh
			local bk = _F;
			(bi:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if bk then
					bh.Size = _un(1, 0, 0, bi.AbsoluteContentSize.Y)
				end
			end)
			local function bl(_0)
				if _0 == nil then
					bk = not bk
				else
					bk = _0
				end
				(TweenService:Create(
					bf,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
					{ Rotation = bk and 90 or 0, TextColor3 = bk and _3 or UI.TextSub }
				)):Play()
				local _1 = _un(1, 0, 0, bk and bi.AbsoluteContentSize.Y or 0);
				(TweenService:Create(bh, _tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = _1 })):Play()
			end
			_6.MouseButton1Click:Connect(function()
				if not p() and isPrem then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					return
				end
				bl()
			end);
			(bi:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				if bk then
					bh.Size = _un(1, 0, 0, bi.AbsoluteContentSize.Y)
				end
			end)
			_6.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					(TweenService:Create(
						_10,
						_tw(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Scale = 0.96 }
					)):Play()
				end
			end)
			_6.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					(
						TweenService:Create(
							_10,
							_tw(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
							{ Scale = 1 }
						)
					):Play()
				end
			end)
			return { toggleExpand = bl, content = bh }
		end
		function createSelector(_0, _1, _2, _3, _4, _5)
			local _6 = A(_1)
			local _7 = _1
			if not p() and _6 then
				_7 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _8 = _iw("Frame")
			_8.Size = _un(1, 0, 0, 32)
			_8.BackgroundColor3 = UI.Card
			_8.BackgroundTransparency = 0.8
			_8.BorderSizePixel = 0
			_8.Parent = _0;
			(_iw("UICorner", _8)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _9 = _iw("UIStroke", _8)
			_9.Color = UI.StrokeDim
			_9.Thickness = 0.8
			_8.MouseEnter:Connect(function()
				(TweenService:Create(_9, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(_8, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_8.MouseLeave:Connect(function()
				(TweenService:Create(_9, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(_8, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local _10 = _iw("TextLabel")
			_10.RichText = _T
			_10.Size = _un(0.5, 0, 1, 0)
			_10.Position = _un(0, 10, 0, 0)
			_10.BackgroundTransparency = 1
			_10.Text = _7
			_10.TextColor3 = UI.Text
			_10.Font = Enum.Font.GothamSemibold
			_10.TextSize = 13
			_10.TextXAlignment = Enum.TextXAlignment.Left
			_10.Parent = _8
			local bf = 1
			for _0, _1 in _ip(_3) do
				if _1 == _4 then
					bf = _0
					break
				end
			end
			local bg = _iw("Frame")
			bg.Size = _un(0, 96, 0, 20)
			bg.Position = _un(1, -106, 0.5, -10)
			bg.BackgroundColor3 = UI.Elevated
			bg.BorderSizePixel = 0
			bg.Parent = _8;
			(_iw("UICorner", bg)).CornerRadius = UDim.new(0, 5)
			local bh = _iw("UIStroke", bg)
			bh.Color = UI.Stroke
			bh.Thickness = 1
			local bi = _iw("TextButton")
			bi.Size = _un(1, 0, 1, 0)
			bi.BackgroundTransparency = 1
			bi.Text = "\226\128\185  " .. ((_2[bf] or "None") .. "  \226\128\186")
			bi.TextColor3 = UI.AccentCyan
			bi.Font = Enum.Font.GothamBold
			bi.TextSize = 12
			bi.AutoButtonColor = _F
			bi.Parent = bg
			local bj = bf
			local function bk(_0, _1)
				local _4 = 1
				for _1, _2 in _ip(_3) do
					if _2 == _0 then
						_4 = _1
						break
					end
				end
				bj = _4
				bi.Text = "\226\128\185  " .. ((_2[bj] or "None") .. "  \226\128\186")
				if _1 and _5 then
					_pc(_5, _0)
				end
			end
			local function bl(_0, _1, _4)
				_2 = _0
				_3 = _1
				bk(_4)
			end
			bi.MouseButton1Click:Connect(function()
				if not p() and _6 then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					return
				end
				if #_2 == 0 then
					return
				end
				bj = bj % #_2 + 1
				bi.Text = "\226\128\185  " .. ((_2[bj] or "None") .. "  \226\128\186")
				_5(_3[bj])
			end)
			return { setValue = bk, updateOptions = bl }
		end
		function createSlider(_0, _1, _2, _3, _4, _5, _6)
			local _7 = A(_1)
			local _8 = _1
			if not p() and _7 then
				_8 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _9 = _6 or UI.Accent
			local _10 = _iw("Frame")
			_10.Size = _un(1, 0, 0, 42)
			_10.BackgroundColor3 = UI.Card
			_10.BackgroundTransparency = 0.8
			_10.BorderSizePixel = 0
			_10.Parent = _0;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(0, UI.CardRadius)
			local bf = _iw("UIStroke", _10)
			bf.Color = UI.StrokeDim
			bf.Thickness = 0.8
			_10.MouseEnter:Connect(function()
				(TweenService:Create(bf, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(_10, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_10.MouseLeave:Connect(function()
				(TweenService:Create(bf, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(_10, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local bg = _iw("TextLabel")
			bg.RichText = _T
			bg.Size = _un(0.6, 0, 0, 20)
			bg.Position = _un(0, 10, 0, 4)
			bg.BackgroundTransparency = 1
			bg.Text = _8
			bg.TextColor3 = UI.Text
			bg.Font = Enum.Font.GothamSemibold
			bg.TextSize = 12.5
			bg.TextXAlignment = Enum.TextXAlignment.Left
			bg.Parent = _10
			local function bh(_0)
				local _1 = _tn(_0) or 0
				return _ts(math.round(_1 * 10) / 10)
			end
			local bi = _iw("TextLabel")
			bi.Size = _un(0, 100, 0, 20)
			bi.Position = _un(1, -110, 0, 4)
			bi.BackgroundTransparency = 1
			bi.Text = bh(_4)
			bi.TextColor3 = UI.AccentCyan
			bi.Font = Enum.Font.GothamBold
			bi.TextSize = 12.5
			bi.TextXAlignment = Enum.TextXAlignment.Right
			bi.Parent = _10
			local bj = _iw("TextButton")
			bj.Size = _un(1, -20, 0, 4)
			bj.Position = _un(0, 10, 0, 28)
			bj.BackgroundColor3 = UI.Elevated
			bj.BorderSizePixel = 0
			bj.Text = ""
			bj.AutoButtonColor = _F
			bj.Parent = _10;
			(_iw("UICorner", bj)).CornerRadius = UDim.new(1, 0)
			local bk = _iw("Frame")
			bk.Size = _un(0, 0, 1, 0)
			bk.BackgroundColor3 = _9
			bk.BorderSizePixel = 0
			bk.Parent = bj;
			(_iw("UICorner", bk)).CornerRadius = UDim.new(1, 0)
			local bl = _iw("Frame")
			bl.Size = _un(0, 10, 0, 10)
			bl.Position = _un(0, -5, 0.5, -5)
			bl.BackgroundColor3 = _cr(255, 255, 255)
			bl.BorderSizePixel = 0
			bl.Parent = bj;
			(_iw("UICorner", bl)).CornerRadius = UDim.new(1, 0)
			local bm = _iw("UIStroke", bl)
			bm.Color = _9
			bm.Thickness = 1.5
			local function bn(_0)
				local _1 = bj.AbsoluteSize.X
				if _1 <= 0 then
					_1 = 180
				end
				local _4 = _mc(_0.Position.X - bj.AbsolutePosition.X, 0, _1)
				local _6 = _4 / _1
				local _7 = _2 + (_3 - _2) * _6
				_7 = math.round(_7)
				bk.Size = _un(_6, 0, 1, 0)
				bl.Position = _un(_6, -5, 0.5, -5)
				bi.Text = bh(_7)
				_5(_7)
			end
			local function bo(_0, _1)
				local _4 = _mc((_0 - _2) / (_3 - _2), 0, 1)
				bk.Size = _un(_4, 0, 1, 0)
				bl.Position = _un(_4, -5, 0.5, -5)
				bi.Text = bh(_0)
				if _1 and _5 then
					_pc(_5, _0)
				end
			end
			local bp = _mc((_4 - _2) / (_3 - _2), 0, 1)
			bk.Size = _un(bp, 0, 1, 0)
			bl.Position = _un(bp, -5, 0.5, -5)
			local bq = _F
			bj.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					if not p() and _7 then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						return
					end
					bq = _T
					bn(_0)
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if
					bq
					and (
						_0.UserInputType == Enum.UserInputType.MouseMovement
						or _0.UserInputType == Enum.UserInputType.Touch
					)
				then
					bn(_0)
				end
			end))
			registerConnection(UserInputService.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bq = _F
				end
			end))
			return { setValue = bo }
		end
		function createSliderFloat(_0, _1, _2, _3, _4, _5, _6)
			local _7 = A(_1)
			local _8 = _1
			if not p() and _7 then
				_8 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _9 = _6 or UI.Accent
			local _10 = _iw("Frame")
			_10.Size = _un(1, 0, 0, 42)
			_10.BackgroundColor3 = UI.Card
			_10.BackgroundTransparency = 0.8
			_10.BorderSizePixel = 0
			_10.Parent = _0;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(0, UI.CardRadius)
			local bf = _iw("UIStroke", _10)
			bf.Color = UI.StrokeDim
			bf.Thickness = 0.8
			_10.MouseEnter:Connect(function()
				(TweenService:Create(bf, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(_10, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_10.MouseLeave:Connect(function()
				(TweenService:Create(bf, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(_10, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local bg = _iw("TextLabel")
			bg.RichText = _T
			bg.Size = _un(0.6, 0, 0, 20)
			bg.Position = _un(0, 10, 0, 4)
			bg.BackgroundTransparency = 1
			bg.Text = _8
			bg.TextColor3 = UI.Text
			bg.Font = Enum.Font.GothamSemibold
			bg.TextSize = 12.5
			bg.TextXAlignment = Enum.TextXAlignment.Left
			bg.Parent = _10
			local function bh(_0)
				local _1 = _tn(_0) or 0
				return _sf("%.2f", math.round(_1 * 100) / 100)
			end
			local bi = _iw("TextLabel")
			bi.Size = _un(0, 100, 0, 20)
			bi.Position = _un(1, -110, 0, 4)
			bi.BackgroundTransparency = 1
			bi.Text = bh(_4)
			bi.TextColor3 = UI.AccentCyan
			bi.Font = Enum.Font.GothamBold
			bi.TextSize = 12.5
			bi.TextXAlignment = Enum.TextXAlignment.Right
			bi.Parent = _10
			local bj = _iw("TextButton")
			bj.Size = _un(1, -20, 0, 4)
			bj.Position = _un(0, 10, 0, 28)
			bj.BackgroundColor3 = UI.Elevated
			bj.BorderSizePixel = 0
			bj.Text = ""
			bj.AutoButtonColor = _F
			bj.Parent = _10;
			(_iw("UICorner", bj)).CornerRadius = UDim.new(1, 0)
			local bk = _iw("Frame")
			bk.Size = _un(0, 0, 1, 0)
			bk.BackgroundColor3 = _9
			bk.BorderSizePixel = 0
			bk.Parent = bj;
			(_iw("UICorner", bk)).CornerRadius = UDim.new(1, 0)
			local bl = _iw("Frame")
			bl.Size = _un(0, 10, 0, 10)
			bl.Position = _un(0, -5, 0.5, -5)
			bl.BackgroundColor3 = _cr(255, 255, 255)
			bl.BorderSizePixel = 0
			bl.Parent = bj;
			(_iw("UICorner", bl)).CornerRadius = UDim.new(1, 0)
			local bm = _iw("UIStroke", bl)
			bm.Color = _9
			bm.Thickness = 1.5
			local function bn(_0)
				local _1 = bj.AbsoluteSize.X
				if _1 <= 0 then
					_1 = 180
				end
				local _4 = _mc(_0.Position.X - bj.AbsolutePosition.X, 0, _1)
				local _6 = _4 / _1
				local _7 = _2 + (_3 - _2) * _6
				_7 = math.round(_7 * 100) / 100
				bk.Size = _un(_6, 0, 1, 0)
				bl.Position = _un(_6, -5, 0.5, -5)
				bi.Text = bh(_7)
				_5(_7)
			end
			local function bo(_0, _1)
				local _4 = _mc((_0 - _2) / (_3 - _2), 0, 1)
				bk.Size = _un(_4, 0, 1, 0)
				bl.Position = _un(_4, -5, 0.5, -5)
				bi.Text = bh(_0)
				if _1 and _5 then
					_pc(_5, _0)
				end
			end
			local bp = _mc((_4 - _2) / (_3 - _2), 0, 1)
			bk.Size = _un(bp, 0, 1, 0)
			bl.Position = _un(bp, -5, 0.5, -5)
			local bq = _F
			bj.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					if not p() and _7 then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						return
					end
					bq = _T
					bn(_0)
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if
					bq
					and (
						_0.UserInputType == Enum.UserInputType.MouseMovement
						or _0.UserInputType == Enum.UserInputType.Touch
					)
				then
					bn(_0)
				end
			end))
			registerConnection(UserInputService.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bq = _F
				end
			end))
			return { setValue = bo }
		end
		function createInput(_0, _1, _2, _3, _4)
			local _5 = A(_1)
			local _6 = _1
			if not p() and _5 then
				_6 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _7 = _iw("Frame")
			_7.Size = _un(1, 0, 0, 32)
			_7.BackgroundColor3 = UI.Card
			_7.BackgroundTransparency = 0.8
			_7.BorderSizePixel = 0
			_7.Parent = _0;
			(_iw("UICorner", _7)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _8 = _iw("UIStroke", _7)
			_8.Color = UI.StrokeDim
			_8.Thickness = 0.8
			_7.MouseEnter:Connect(function()
				(TweenService:Create(_8, _tw(0.2), { Color = UI.Stroke, Thickness = 1.1 })):Play();
				(TweenService:Create(_7, _tw(0.2), { BackgroundTransparency = 0.7 })):Play()
			end)
			_7.MouseLeave:Connect(function()
				(TweenService:Create(_8, _tw(0.2), { Color = UI.StrokeDim, Thickness = 0.8 })):Play();
				(TweenService:Create(_7, _tw(0.2), { BackgroundTransparency = 0.8 })):Play()
			end)
			local _9 = _iw("TextLabel")
			_9.RichText = _T
			_9.Size = _un(0.5, 0, 1, 0)
			_9.Position = _un(0, 10, 0, 0)
			_9.BackgroundTransparency = 1
			_9.Text = _6
			_9.TextColor3 = UI.Text
			_9.Font = Enum.Font.GothamSemibold
			_9.TextSize = 12.5
			_9.TextXAlignment = Enum.TextXAlignment.Left
			_9.Parent = _7
			local _10 = _iw("Frame")
			_10.Size = _un(0, 96, 0, 20)
			_10.Position = _un(1, -106, 0.5, -10)
			_10.BackgroundColor3 = UI.Elevated
			_10.BorderSizePixel = 0
			_10.Parent = _7;
			(_iw("UICorner", _10)).CornerRadius = UDim.new(0, 5)
			local bf = _iw("UIStroke", _10)
			bf.Color = UI.StrokeDim
			bf.Thickness = 0.8
			local bg = _iw("TextBox")
			bg.Size = _un(1, -10, 1, 0)
			bg.Position = _un(0, 5, 0, 0)
			bg.BackgroundTransparency = 1
			bg.Text = _ts(_3 or "")
			bg.PlaceholderText = _2 or "0"
			bg.PlaceholderColor3 = UI.Muted
			bg.TextColor3 = UI.Text
			bg.Font = Enum.Font.GothamBold
			bg.TextSize = 11
			bg.ClearTextOnFocus = _F
			bg.Parent = _10
			bg.Focused:Connect(function()
				if not p() and _5 then
					bg:ReleaseFocus()
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
				end
			end)
			bg.FocusLost:Connect(function(_0)
				_pc(_4, bg.Text)
			end)
			return {
				container = _7,
				textBox = bg,
				setValue = function(_0)
					if not bg:IsFocused() then
						bg.Text = _ts(_0)
					end
				end,
			}
		end
		function createColorWheel(_0, _1, _2, _3)
			local _4 = A(_1)
			local _5 = _1
			if not p() and _4 then
				_5 = _1 .. ' <font color="#FF2A6D">[?]</font>'
			end
			local _6, _7, _8 = _C3.toHSV(_2 or _cr(255, 50, 50))
			local _9 = _iw("Frame")
			_9.Size = _un(1, 0, 0, 185)
			_9.BackgroundColor3 = UI.Card
			_9.BackgroundTransparency = 0.45
			_9.BorderSizePixel = 0
			_9.Parent = _0;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _10 = _iw("UIStroke", _9)
			_10.Color = UI.StrokeDim
			_10.Thickness = 0.8
			local bf = _iw("TextLabel")
			bf.RichText = _T
			bf.Size = _un(1, -12, 0, 18)
			bf.Position = _un(0, 8, 0, 4)
			bf.BackgroundTransparency = 1
			bf.Text = _5
			bf.TextColor3 = UI.TextSub
			bf.Font = Enum.Font.GothamSemibold
			bf.TextSize = 11
			bf.TextXAlignment = Enum.TextXAlignment.Left
			bf.Parent = _9
			local bg, bh = 130, 100
			local bi = _iw("Frame")
			bi.Size = _un(0, bg, 0, bh)
			bi.Position = _un(0, 8, 0, 24)
			bi.BackgroundColor3 = _C3.fromHSV(_6, 1, 1)
			bi.BorderSizePixel = 0
			bi.ClipsDescendants = _T
			bi.Parent = _9;
			(_iw("UICorner", bi)).CornerRadius = UDim.new(0, 5)
			local bj = _iw("Frame")
			bj.Size = _un(1, 0, 1, 0)
			bj.BackgroundColor3 = _cr(255, 255, 255)
			bj.BorderSizePixel = 0
			bj.Parent = bi
			local bk = _iw("UIGradient")
			bk.Color = ColorSequence.new(_cr(255, 255, 255), _cr(255, 255, 255))
			bk.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
			bk.Rotation = 0
			bk.Parent = bj
			local bl = _iw("Frame")
			bl.Size = _un(1, 0, 1, 0)
			bl.BackgroundColor3 = _cr(0, 0, 0)
			bl.BorderSizePixel = 0
			bl.ZIndex = 2
			bl.Parent = bi
			local bm = _iw("UIGradient")
			bm.Color = ColorSequence.new(_cr(0, 0, 0), _cr(0, 0, 0))
			bm.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
			bm.Rotation = 90
			bm.Parent = bl
			local bn = _iw("Frame")
			bn.Size = _un(0, 10, 0, 10)
			bn.AnchorPoint = _v2(0.5, 0.5)
			bn.Position = _un(_7, 0, 1 - _8, 0)
			bn.BackgroundColor3 = _cr(255, 255, 255)
			bn.BorderSizePixel = 0
			bn.ZIndex = 5
			bn.Parent = bi;
			(_iw("UICorner", bn)).CornerRadius = UDim.new(1, 0)
			local bo = _iw("UIStroke", bn)
			bo.Color = _cr(30, 30, 30)
			bo.Thickness = 1.5
			local bp = _iw("TextButton")
			bp.Size = _un(1, 0, 1, 0)
			bp.BackgroundTransparency = 1
			bp.Text = ""
			bp.AutoButtonColor = _F
			bp.ZIndex = 4
			bp.Parent = bi
			local bq, br = 130, 14
			local bs = _iw("Frame")
			bs.Size = _un(0, bq, 0, br)
			bs.Position = _un(0, 8, 0, 130)
			bs.BackgroundColor3 = _cr(255, 255, 255)
			bs.BorderSizePixel = 0
			bs.Parent = _9;
			(_iw("UICorner", bs)).CornerRadius = UDim.new(0, 4)
			local bt = _iw("UIGradient")
			bt.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _C3.fromHSV(0, 1, 1)),
				ColorSequenceKeypoint.new(0.17, _C3.fromHSV(0.17, 1, 1)),
				ColorSequenceKeypoint.new(0.33, _C3.fromHSV(0.33, 1, 1)),
				ColorSequenceKeypoint.new(0.5, _C3.fromHSV(0.5, 1, 1)),
				ColorSequenceKeypoint.new(0.67, _C3.fromHSV(0.67, 1, 1)),
				ColorSequenceKeypoint.new(0.83, _C3.fromHSV(0.83, 1, 1)),
				ColorSequenceKeypoint.new(1, _C3.fromHSV(1, 1, 1)),
			})
			bt.Rotation = 0
			bt.Parent = bs
			local bu = _iw("Frame")
			bu.Size = _un(0, 6, 0, br + 4)
			bu.AnchorPoint = _v2(0.5, 0.5)
			bu.Position = _un(_6, 0, 0.5, 0)
			bu.BackgroundColor3 = _cr(255, 255, 255)
			bu.BorderSizePixel = 0
			bu.ZIndex = 4
			bu.Parent = bs;
			(_iw("UICorner", bu)).CornerRadius = UDim.new(0, 2)
			local bv = _iw("UIStroke", bu)
			bv.Color = _cr(30, 30, 30)
			bv.Thickness = 1.5
			local bw = _iw("TextButton")
			bw.Size = _un(1, 0, 1, 0)
			bw.BackgroundTransparency = 1
			bw.Text = ""
			bw.AutoButtonColor = _F
			bw.ZIndex = 3
			bw.Parent = bs
			local bx = _iw("Frame")
			bx.Size = _un(0, 40, 0, 100)
			bx.Position = _un(0, 146, 0, 24)
			bx.BackgroundColor3 = _2 or _cr(255, 50, 50)
			bx.BorderSizePixel = 0
			bx.Parent = _9;
			(_iw("UICorner", bx)).CornerRadius = UDim.new(0, 5)
			local by = _iw("UIStroke", bx)
			by.Color = UI.Stroke
			by.Thickness = 1
			local bz = _iw("TextLabel")
			bz.Size = _un(0, 40, 0, 14)
			bz.Position = _un(0, 146, 0, 128)
			bz.BackgroundTransparency = 1
			bz.TextColor3 = UI.TextSub
			bz.Font = Enum.Font.Code
			bz.TextSize = 9
			bz.Text = "#FFFFFF"
			bz.TextXAlignment = Enum.TextXAlignment.Center
			bz.Parent = _9
			local function bA()
				return _C3.fromHSV(_6, _7, _8)
			end
			local function bB()
				local _0 = bA()
				bi.BackgroundColor3 = _C3.fromHSV(_6, 1, 1)
				bx.BackgroundColor3 = _0
				local _1 = _mf(_0.R * 255)
				local _2 = _mf(_0.G * 255)
				local _5 = _mf(_0.B * 255)
				bz.Text = _sf("#%02X%02X%02X", _1, _2, _5)
				bn.Position = _un(_7, 0, 1 - _8, 0)
				bu.Position = _un(_6, 0, 0.5, 0)
				if not (_4 and not p()) then
					_3(_0)
				end
			end
			local bC = _F
			bp.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bC = _T
					local _1 = bi.AbsolutePosition
					local _2 = bi.AbsoluteSize
					_7 = _mc((_0.Position.X - _1.X) / _2.X, 0, 1)
					_8 = _mc(1 - (_0.Position.Y - _1.Y) / _2.Y, 0, 1)
					bB()
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if
					bC
					and (
						_0.UserInputType == Enum.UserInputType.MouseMovement
						or _0.UserInputType == Enum.UserInputType.Touch
					)
				then
					local _1 = bi.AbsolutePosition
					local _2 = bi.AbsoluteSize
					_7 = _mc((_0.Position.X - _1.X) / _2.X, 0, 1)
					_8 = _mc(1 - (_0.Position.Y - _1.Y) / _2.Y, 0, 1)
					bB()
				end
			end))
			local bD = _F
			bw.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bD = _T
					local _1 = bs.AbsolutePosition
					local _2 = bs.AbsoluteSize
					_6 = _mc((_0.Position.X - _1.X) / _2.X, 0, 1)
					bB()
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if
					bD
					and (
						_0.UserInputType == Enum.UserInputType.MouseMovement
						or _0.UserInputType == Enum.UserInputType.Touch
					)
				then
					local _1 = bs.AbsolutePosition
					local _2 = bs.AbsoluteSize
					_6 = _mc((_0.Position.X - _1.X) / _2.X, 0, 1)
					bB()
				end
			end))
			registerConnection(UserInputService.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bC = _F
					bD = _F
				end
			end))
			local function bE(_0)
				if not _0 or _tf(_0) ~= "Color3" then
					_0 = _cr(255, 255, 255)
				end
				_6, _7, _8 = _C3.toHSV(_0)
				bB()
			end
			bi.BackgroundColor3 = _C3.fromHSV(_6, 1, 1)
			bx.BackgroundColor3 = _2 or _cr(255, 50, 50)
			local bF = _mf(((_2 or _cr(255, 50, 50))).R * 255)
			local bG = _mf(((_2 or _cr(255, 50, 50))).G * 255)
			local bH = _mf(((_2 or _cr(255, 50, 50))).B * 255)
			bz.Text = _sf("#%02X%02X%02X", bF, bG, bH)
			return { container = _9, setValue = bE }
		end
		function createHueSlider(_0, _1, _2, _3)
			local _4 = A(_1)
			local _5 = _1
			if not p() and _4 then
				_5 = _1 .. ' <font color="#FF2A6D">[\240\159\145\145]</font>'
			end
			local _6 = _iw("Frame")
			_6.Size = _un(1, 0, 0, 42)
			_6.BackgroundColor3 = UI.Card
			_6.BackgroundTransparency = 0.5
			_6.BorderSizePixel = 0
			_6.Parent = _0;
			(_iw("UICorner", _6)).CornerRadius = UDim.new(0, UI.CardRadius)
			local _7 = _iw("UIStroke", _6)
			_7.Color = UI.Stroke
			_7.Thickness = 1
			local _8 = _iw("TextLabel")
			_8.RichText = _T
			_8.Size = _un(0.6, 0, 0, 20)
			_8.Position = _un(0, 10, 0, 4)
			_8.BackgroundTransparency = 1
			_8.Text = _5
			_8.TextColor3 = UI.Text
			_8.Font = Enum.Font.GothamSemibold
			_8.TextSize = 12.5
			_8.TextXAlignment = Enum.TextXAlignment.Left
			_8.Parent = _6
			local _9 = _iw("TextButton")
			_9.Size = _un(1, -20, 0, 8)
			_9.Position = _un(0, 10, 0, 26)
			_9.BackgroundColor3 = _cr(255, 255, 255)
			_9.BorderSizePixel = 0
			_9.Text = ""
			_9.AutoButtonColor = _F
			_9.Parent = _6;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(1, 0)
			local _10 = _iw("UIGradient")
			_10.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _cr(255, 0, 0)),
				ColorSequenceKeypoint.new(0.17, _cr(255, 255, 0)),
				ColorSequenceKeypoint.new(0.33, _cr(0, 255, 0)),
				ColorSequenceKeypoint.new(0.5, _cr(0, 255, 255)),
				ColorSequenceKeypoint.new(0.67, _cr(0, 0, 255)),
				ColorSequenceKeypoint.new(0.83, _cr(255, 0, 255)),
				ColorSequenceKeypoint.new(1, _cr(255, 0, 0)),
			})
			_10.Parent = _9
			local bf = _iw("Frame")
			bf.Size = _un(0, 12, 0, 12)
			bf.Position = _un(0, -6, 0.5, -6)
			bf.BackgroundColor3 = _cr(255, 255, 255)
			bf.BorderSizePixel = 0
			bf.Parent = _9;
			(_iw("UICorner", bf)).CornerRadius = UDim.new(1, 0)
			local bg = _iw("UIStroke", bf)
			bg.Color = _cr(0, 0, 0)
			bg.Thickness = 1.5
			local function bh(_0)
				local _1, _2, _3 = _C3.toHSV(_0)
				return _1
			end
			local function bi(_0)
				local _1 = _9.AbsoluteSize.X
				if _1 <= 0 then
					_1 = 180
				end
				local _2 = _mc(_0.Position.X - _9.AbsolutePosition.X, 0, _1)
				local _4 = _2 / _1
				bf.Position = _un(_4, -6, 0.5, -6)
				local _5 = _C3.fromHSV(_4, 1, 1)
				bg.Color = _5
				_3(_5)
			end
			local function bj(_0)
				local _1 = bh(_0)
				bf.Position = _un(_1, -6, 0.5, -6)
				bg.Color = _0
			end
			local bk = bh(_2)
			bf.Position = _un(bk, -6, 0.5, -6)
			bg.Color = _2
			local bl = _F
			_9.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					if not p() and _4 then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						return
					end
					bl = _T
					bi(_0)
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if
					bl
					and (
						_0.UserInputType == Enum.UserInputType.MouseMovement
						or _0.UserInputType == Enum.UserInputType.Touch
					)
				then
					bi(_0)
				end
			end))
			registerConnection(UserInputService.InputEnded:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseButton1
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					bl = _F
				end
			end))
			return { setValue = bj }
		end
		controlRegistry = {}
		activeColorKey = "Killer"
		instantHealWasDisabledBeforeRevolver = _F
		function setRevolverAutofarm(_0)
			u.RevolverAutofarm = _0
			if _0 then
				if not u.InstantHeal then
					instantHealWasDisabledBeforeRevolver = _T
					u.InstantHeal = _T
					if controlRegistry.InstantHeal and controlRegistry.InstantHeal.setValue then
						_pc(function()
							controlRegistry.InstantHeal.setValue(_T)
						end)
					end
				else
					instantHealWasDisabledBeforeRevolver = _F
				end
			else
				if instantHealWasDisabledBeforeRevolver then
					u.InstantHeal = _F
					if controlRegistry.InstantHeal and controlRegistry.InstantHeal.setValue then
						_pc(function()
							controlRegistry.InstantHeal.setValue(_F)
						end)
					end
					instantHealWasDisabledBeforeRevolver = _F
				end
			end
			if controlRegistry.RevolverAutofarm and controlRegistry.RevolverAutofarm.setValue then
				_pc(function()
					controlRegistry.RevolverAutofarm.setValue(_0)
				end)
			end
			_pc(saveSettings)
		end
		local bf = {}
		local bg = {}
		local bh = nil
		local bi = nil
		local bj = 0
		local bk = CTX.HypnosisClassic()
		showNotification = bk.showNotification
		switchTab = bk.switchTab
		toggleUI = bk.toggleUI
		createTab = bk.createTab
		createSection = bk.createSection
		createKeybindButton = bk.createKeybindButton
		createToggle = bk.createToggle
		createButton = bk.createButton
		createSubToggle = bk.createSubToggle
		createCollapsibleGroup = bk.createCollapsibleGroup
		createCollapsibleToggle = bk.createCollapsibleToggle
		createCollapsibleHeader = bk.createCollapsibleHeader
		createSelector = bk.createSelector
		createSlider = bk.createSlider
		createSliderFloat = bk.createSliderFloat
		createInput = bk.createInput
		createColorWheel = bk.createColorWheel
		createHueSlider = bk.createHueSlider
		tabHome = createTab("Home", "rbxassetid://11347112419", "Dashboard")
		tabESP = createTab("ESP", "rbxassetid://16900752051", "ESP")
		tabFarm = createTab("Farm", "rbxassetid://78131536085236", "Auto Farm")
		tabSelf = createTab("Self", "rbxassetid://11984980825", "Modifiers")
		tabCombat = createTab("Combat", "rbxassetid://7485051733", "Combat")
		tabTP = createTab("Teleport", "rbxassetid://89914902662366", "Teleports")
		tabVisuals = createTab("Visuals", "rbxassetid://6473251980", "Visuals")
		do
			createSection(tabHome, "Session Overview", UI.Accent)
			bk.createLabel(tabHome, "Welcome back, " .. (localPlayer.DisplayName .. "!"))
			local _subLbl = bk.createLabel(tabHome, "Active Session [" .. (p() and "Premium Version" or "Free Version") .. "] - Executor: " .. _8())
			_G.VD_HomeSubtitleLabel = _sm({}, {
				__newindex = function(_, k, val)
					if k == "Text" and _subLbl and _subLbl.Set then _subLbl:Set(_ts(val)) end
				end,
			})
			_pc(startLiveUserTracker, _G.VD_HomeSubtitleLabel)
			createSection(tabHome, "Quick Actions", UI.Accent)
			createButton(tabHome, "Copy archive link (github.com/everylunchroo/katalyst-archive)", "COPY", function()
				local _url = "https://github.com/everylunchroo/katalyst-archive"
				_pc(function()
					if setclipboard then setclipboard(_url)
					elseif toclipboard then toclipboard(_url) end
				end)
				showNotification("Link Copied", "Discord link copied to clipboard!", "success")
			end)
			createButton(tabHome, "Rejoin Current Server", "REJOIN", function()
				_pc(function()
					game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
				end)
			end)
			createSection(tabHome, "Player Statistics", UI.AccentCyan)
			local bo = localPlayer
			local _pMap = {}
			local function _getPlrs()
				_pMap = {}
				local out = {}
				for _, pl in _ip(Players:GetPlayers()) do
					local lbl = pl.DisplayName .. " (@" .. pl.Name .. ")"
					_pMap[lbl] = pl
					_tin(out, lbl)
				end
				if #out == 0 then out[1] = "No players" end
				return out
			end
			local _hdrLbl = bk.createLabel(tabHome, "Inspecting: " .. localPlayer.DisplayName .. " (@" .. localPlayer.Name .. ")")
			local bn = {}
			local function bq(pl)
				bo = (pl and pl.Parent) and pl or localPlayer
				_hdrLbl:Set("Inspecting: " .. bo.DisplayName .. " (@" .. bo.Name .. ")")
				for _, fn in _ip(bn) do _pc(fn) end
			end
			local _pDrop = createSelector(tabHome, "Select Player", _getPlrs(), nil, function(lbl)
				if _pMap[lbl] then bq(_pMap[lbl]) end
			end)
			local function br()
				_pDrop:Refresh(_getPlrs())
			end
			registerConnection(Players.PlayerAdded:Connect(br))
			registerConnection(Players.PlayerRemoving:Connect(function(pl)
				if bo == pl then bq(localPlayer) end
				br()
			end))
			local function bs(lbl, attr, def)
				local _lb = bk.createLabel(tabHome, lbl .. ": " .. _ts(def))
				local _conn = nil
				local function _upd()
					if not bo or not bo.Parent then bo = localPlayer end
					local v = bo:GetAttribute(attr)
					if v == nil then v = bo:GetAttribute(attr:lower()) end
					if v == nil then v = bo:GetAttribute(attr:gsub(" ", "")) end
					if v == nil then v = def end
					local suf = ((attr:find("Chance") or lbl:find("Chance")) and type(v) == "number") and "%" or ""
					_lb:Set(lbl .. ": " .. _ts(v) .. suf)
				end
				local function _rebind()
					if _conn then _pc(function() _conn:Disconnect() end); _conn = nil end
					_upd()
					if bo and bo.AttributeChanged then
						_conn = bo.AttributeChanged:Connect(function(an)
							if an == attr or an:lower() == attr:lower() or an:gsub(" ", "") == attr:gsub(" ", "") then _upd() end
						end)
						registerConnection(_conn)
					end
				end
				_rebind()
				_tin(bn, _rebind)
			end
			bs("Level", "Level", "N/A")
			bs("Prestige", "Prestige", "0")
			bs("XP", "XP", "0")
			bs("Gun", "EquippedGun", "—")
			bs("Knife", "EquippedKnife", "—")
			bs("Perk", "EquippedPerk", "—")
			bs("Radio", "EquippedRadio", "—")
		end
		do
			createSection(tabESP, "Master Controls", UI.AccentCyan)
			controlRegistry.MasterESP = createToggle(tabESP, "Master ESP Switch", u.MasterESP, function(_0)
				u.MasterESP = _0
				_pc(aq)
				_pc(saveSettings)
			end, UI.AccentCyan, "ToggleESP")
			createSection(tabESP, "Players ESP", UI.Danger)
			local _0 = createCollapsibleToggle(tabESP, "Murderer Track", u.KillerESP.Enabled, function(_0)
				u.KillerESP.Enabled = _0
				_pc(aq)
				_pc(saveSettings)
			end, nil, "KillerTrack")
			controlRegistry["KillerESP.Enabled"] = { setValue = _0.setValue }
			controlRegistry["KillerESP.Aura"] = createToggle(
				_0.content,
				"Highlight Aura",
				u.KillerESP.Aura,
				function(_0)
					u.KillerESP.Aura = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"KillerESPAura"
			)
			controlRegistry["KillerESP.Distance"] = createToggle(
				_0.content,
				"Show Distance",
				u.KillerESP.Distance,
				function(_0)
					u.KillerESP.Distance = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"KillerESPDistance"
			)
			controlRegistry["KillerESP.ShowName"] = createToggle(
				_0.content,
				"Show Player Name",
				u.KillerESP.ShowName,
				function(_0)
					u.KillerESP.ShowName = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"KillerESPShowName"
			)
			local _1 = createCollapsibleToggle(tabESP, "Innocents & Sheriff Track", u.SurvivorESP.Enabled, function(_0)
				u.SurvivorESP.Enabled = _0
				_pc(aq)
				_pc(saveSettings)
			end, nil, "SurvivorTrack")
			controlRegistry["SurvivorESP.Enabled"] = { setValue = _1.setValue }
			controlRegistry["SurvivorESP.Aura"] = createToggle(
				_1.content,
				"Highlight Aura",
				u.SurvivorESP.Aura,
				function(_0)
					u.SurvivorESP.Aura = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"SurvivorESPAura"
			)
			controlRegistry["SurvivorESP.Distance"] = createToggle(
				_1.content,
				"Show Distance",
				u.SurvivorESP.Distance,
				function(_0)
					u.SurvivorESP.Distance = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"SurvivorESPDistance"
			)
			controlRegistry["SurvivorESP.ShowName"] = createToggle(
				_1.content,
				"Show Player Name",
				u.SurvivorESP.ShowName,
				function(_0)
					u.SurvivorESP.ShowName = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"SurvivorESPShowName"
			)
			controlRegistry["SurvivorESP.CensorNames"] = createToggle(
				_1.content,
				"Censor Player Names",
				u.SurvivorESP.CensorNames,
				function(_0)
					u.SurvivorESP.CensorNames = _0
					_pc(aq)
					_pc(saveSettings)
				end,
				nil,
				"SurvivorESPCensorNames"
			)
			createSection(tabESP, "Map Elements", UI.AccentCyan)
			local _2 = createCollapsibleToggle(tabESP, "View Dropped Gun", u.GeneratorESP.Enabled, function(_0)
				u.GeneratorESP.Enabled = _0
				_pc(saveSettings)
			end, UI.AccentCyan, "GeneratorESP")
			controlRegistry["GeneratorESP.Enabled"] = _2
			controlRegistry["GeneratorESP.Aura"] = _2.addSubToggle("Highlight Aura", u.GeneratorESP.Aura, function(_0)
				u.GeneratorESP.Aura = _0
				_pc(saveSettings)
			end)
			controlRegistry["GeneratorESP.ShowDistance"] = _2.addSubToggle(
				"Show Distance",
				u.GeneratorESP.ShowDistance,
				function(_0)
					u.GeneratorESP.ShowDistance = _0
					_pc(saveSettings)
				end
			)
			controlRegistry["GeneratorESP.NoText"] = _2.addSubToggle(
				"No Text (Aura Only)",
				u.GeneratorESP.NoText,
				function(_0)
					u.GeneratorESP.NoText = _0
					_pc(saveSettings)
				end
			)
			createSection(tabESP, "Aura & Display Settings")
			controlRegistry.ESPBackground = createToggle(tabESP, "ESP Background Card", u.ESPBackground, function(_0)
				u.ESPBackground = _0
				_pc(aq)
				_pc(saveSettings)
			end, nil, "ESPBackground")
			controlRegistry.ESPStyle = createSelector(
				tabESP,
				"ESP Style",
				{ "Old", "Standard", "Compact", "Minimal", "Aura Only" },
				{ "Old", "Standard", "Compact", "Minimal", "Aura Only" },
				u.ESPStyle,
				function(_0)
					u.ESPStyle = _0
					_pc(aq)
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPRange = createSelector(
				tabESP,
				"ESP Range Limit",
				{ "50m", "100m", "150m", "200m", "250m", "300m", "Infinite" },
				{ 50, 100, 150, 200, 250, 300, 999999 },
				u.ESPRange,
				function(_0)
					u.ESPRange = _0
					_pc(saveSettings)
				end
			)
			local _3 = createCollapsibleToggle(tabESP, "Distance Based Opacity", u.ESPDistanceFade, function(_0)
				u.ESPDistanceFade = _0
				_pc(saveSettings)
			end, nil, "ESPDistanceFade")
			controlRegistry.ESPDistanceFade = _3
			controlRegistry.ESPDistanceFadePlayers = _3.addSubToggle(
				"Fade Players ESP",
				u.ESPDistanceFadePlayers,
				function(_0)
					u.ESPDistanceFadePlayers = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeMap = _3.addSubToggle(
				"Fade Map Objects ESP",
				u.ESPDistanceFadeMap,
				function(_0)
					u.ESPDistanceFadeMap = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeGenerators = _3.addSubToggle(
				"  \226\128\162 Fade Generators",
				u.ESPDistanceFadeGenerators,
				function(_0)
					u.ESPDistanceFadeGenerators = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadePallets = _3.addSubToggle(
				"  \226\128\162 Fade Pallets",
				u.ESPDistanceFadePallets,
				function(_0)
					u.ESPDistanceFadePallets = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeVaults = _3.addSubToggle(
				"  \226\128\162 Fade Vaults",
				u.ESPDistanceFadeVaults,
				function(_0)
					u.ESPDistanceFadeVaults = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeHooks = _3.addSubToggle(
				"  \226\128\162 Fade Hooks",
				u.ESPDistanceFadeHooks,
				function(_0)
					u.ESPDistanceFadeHooks = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeGates = _3.addSubToggle(
				"  \226\128\162 Fade Gates",
				u.ESPDistanceFadeGates,
				function(_0)
					u.ESPDistanceFadeGates = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeSCPs = _3.addSubToggle(
				"  \226\128\162 Fade SCPs",
				u.ESPDistanceFadeSCPs,
				function(_0)
					u.ESPDistanceFadeSCPs = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPDistanceFadeTracers = _3.addSubToggle(
				"Fade Tracers",
				u.ESPDistanceFadeTracers,
				function(_0)
					u.ESPDistanceFadeTracers = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.ESPFadeStart = createSlider(
				_3.content,
				"Fade Start Distance (m)",
				10,
				150,
				u.ESPFadeStart,
				function(_0)
					u.ESPFadeStart = _0
					_pc(saveSettings)
				end,
				nil
			)
			controlRegistry.ESPFadeMax = createSlider(
				_3.content,
				"Full Transparent Distance (m)",
				50,
				400,
				u.ESPFadeMax,
				function(_0)
					u.ESPFadeMax = _0
					_pc(saveSettings)
				end,
				nil
			)
			local _4 = createCollapsibleToggle(tabESP, "ESP Tracers", u.ESPTracers, function(_0)
				u.ESPTracers = _0
				if not _0 then
					for _0, _1 in _pr(ActiveESP.Players) do
						aJ(_1, _F)
					end
				end
				_pc(saveSettings)
			end, nil, "ESPTracers")
			controlRegistry.ESPTracers = { setValue = _4.setValue }
			controlRegistry.TracerTarget = createSelector(
				_4.content,
				"Tracer Target",
				{ "Both", "Killers Only", "Survivors Only" },
				{ "Both", "Killers Only", "Survivors Only" },
				u.TracerTarget,
				function(_0)
					u.TracerTarget = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.TracerStyle = createSelector(
				_4.content,
				"Tracer Style",
				{ "Line", "Arrow" },
				{ "Line", "Arrow" },
				u.TracerStyle,
				function(_0)
					u.TracerStyle = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.TracerOrigin = createSelector(
				_4.content,
				"Tracer Origin",
				{ "Bottom", "Center", "Top" },
				{ "Bottom", "Center", "Top" },
				u.TracerOrigin,
				function(_0)
					u.TracerOrigin = _0
					_pc(saveSettings)
				end
			)
			controlRegistry.TracerColorMode = createSelector(
				_4.content,
				"Tracer Color Mode",
				{ "Role Color", "Custom" },
				{ "Role Color", "Custom" },
				u.TracerColorMode,
				function(_0)
					u.TracerColorMode = _0
					_pc(saveSettings)
				end
			)
			controlRegistry["Minimap.Enabled"] = createToggle(tabESP, "Radar Minimap", u.Minimap.Enabled, function(_0)
				u.Minimap.Enabled = _0
				ah.Visible = _0
				_pc(saveSettings)
			end, nil, "MinimapEnabled")
			createSection(tabESP, "ESP Colors Customizer", UI.AccentCyan)
			local _5 = { "Murderer", "Innocent", "Sheriff", "Dropped Gun", "Tracers" }
			local _6 = {
				Murderer = "Killer",
				Innocent = "SurvivorHealthy",
				Sheriff = "SCP",
				["Dropped Gun"] = "Generator",
				Tracers = "Tracer",
			}
			activeColorKey = "Killer"
			local _7 = _F
			local bm
			local bn = u.ESPColors[activeColorKey] or _cr(255, 255, 255)
			ap = function(_0)
				_7 = _T
				if bm and bm.setValue then
					bm.setValue(_0)
				end
				_7 = _F
			end
			createSelector(tabESP, "Select Element", _5, _5, "Murderer", function(_0)
				activeColorKey = _6[_0] or "Killer"
				local _1 = u.ESPColors[activeColorKey] or _cr(255, 255, 255)
				ap(_1)
			end)
			bm = createColorWheel(tabESP, "ESP Element Color", bn, function(_0)
				if _7 then
					return
				end
				u.ESPColors[activeColorKey] = _0
				_pc(aq)
				_pc(saveSettings)
			end)
			ap(bn)
		end
		local bl = nil
		local bm = function() end
		local bn = function() end
		local bo = function() end
		local bp = function() end
		local bq
		local br, bs, bt, bu, bv, bw, bx, by, bz, bA
		do
			br = function(_0)
				if not _0 then
					return "Innocent"
				end
				local _1 = _0:GetAttribute("Role")
				if _1 and _1 ~= "" then
					return _1
				end
				local _2 = _0:FindFirstChild("Backpack")
				local _3 = _0.Character
				local _4 = (_2 and _2:FindFirstChild("Knife")) or (_3 and _3:FindFirstChild("Knife"))
				if _4 then
					return "Murderer"
				end
				local _5 = (_2 and (_2:FindFirstChild("Gun") or _2:FindFirstChild("Revolver")))
					or (_3 and (_3:FindFirstChild("Gun") or _3:FindFirstChild("Revolver")))
				if _5 then
					return "Sheriff"
				end
				return "Innocent"
			end
			bs = function()
				local _0 = workspace:FindFirstChild("GunDrop")
				if _0 then
					return _0
				end
				for _0, _1 in _ip(workspace:GetChildren()) do
					if
						(_1.Name == "GunDrop" or _1.Name == "Gun")
						and (_1:IsA("Tool") or _1:IsA("BasePart") or _1:IsA("Model"))
					then
						return _1
					end
				end
				local _1 = workspace:FindFirstChild("Map") or workspace:FindFirstChild("CurrentMap")
				if _1 then
					local _0 = _1:FindFirstChild("GunDrop", _T)
					if _0 then
						return _0
					end
				end
				return nil
			end
			bt = function()
				local _0 = {}
				local _1 = workspace:FindFirstChild("Map") or workspace:FindFirstChild("CurrentMap")
				local _2 = _1 or workspace
				for _1, _2 in _ip(_2:GetChildren()) do
					if
						_2:IsA("BasePart") and (
							_2.Name == "Coin_Server"
							or _2.Name == "Coin"
							or _2.Name == "CoinVisual"
						)
					then
						_tin(_0, _2)
					elseif _2:IsA("Model") or _2:IsA("Folder") then
						for _1, _2 in _ip(_2:GetChildren()) do
							if
								_2:IsA("BasePart")
								and (_2.Name == "Coin_Server" or _2.Name == "Coin" or _2.Name == "CoinVisual")
							then
								_tin(_0, _2)
							end
						end
					end
				end
				return _0
			end
			bu = function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				local _2 = bt()
				local _3, _4 = nil, math.huge
				for _0, _2 in _ip(_2) do
					local _5 = ((_2.Position - _1.Position)).Magnitude
					if _5 < _4 then
						_4 = _5
						_3 = _2
					end
				end
				return _3
			end
			bv = function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				local _2 = bt()
				local _3, _4 = nil, -1
				for _0, _2 in _ip(_2) do
					local _5 = ((_2.Position - _1.Position)).Magnitude
					if _5 > _4 then
						_4 = _5
						_3 = _2
					end
				end
				return _3
			end
			bw = function()
				for _0, _1 in _ip(Players:GetPlayers()) do
					if _1 ~= localPlayer and (_1.Character and _1.Character:FindFirstChild("HumanoidRootPart")) then
						local _0 = br(_1)
						if _0 == "Murderer" then
							return _1
						end
					end
				end
				return nil
			end
			bx = function()
				for _0, _1 in _ip(Players:GetPlayers()) do
					if _1 ~= localPlayer and (_1.Character and _1.Character:FindFirstChild("HumanoidRootPart")) then
						local _0 = br(_1)
						if _0 == "Sheriff" or _0 == "Hero" then
							return _1
						end
					end
				end
				return nil
			end
			by = function()
				local _0 = {}
				for _1, _2 in _ip(Players:GetPlayers()) do
					if _2 ~= localPlayer and (_2.Character and _2.Character:FindFirstChild("HumanoidRootPart")) then
						local _1 = br(_2)
						if _1 == "Innocent" then
							_tin(_0, _2)
						end
					end
				end
				return _0
			end
			bz = function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				local _2 = by()
				local _3, _4 = nil, math.huge
				for _0, _2 in _ip(_2) do
					local _5 = _2.Character:FindFirstChild("HumanoidRootPart")
					if _5 then
						local _0 = ((_5.Position - _1.Position)).Magnitude
						if _0 < _4 then
							_4 = _0
							_3 = _2
						end
					end
				end
				return _3
			end
			bA = function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				local _2 = by()
				local _3, _4 = nil, -1
				for _0, _2 in _ip(_2) do
					local _5 = _2.Character:FindFirstChild("HumanoidRootPart")
					if _5 then
						local _0 = ((_5.Position - _1.Position)).Magnitude
						if _0 > _4 then
							_4 = _0
							_3 = _2
						end
					end
				end
				return _3
			end
		end
		do
			createSection(tabFarm, "Auto Farm", UI.AccentCyan)
			local _1 = nil
			local function _2()
				if _1 and _1.Parent then
					return _1
				end
				local _0 = localPlayer.Character
				local _2 = localPlayer:FindFirstChild("Backpack")
				local _3 = (_0 and (_0:FindFirstChild("Gun") or _0:FindFirstChild("Revolver")))
					or (_2 and (_2:FindFirstChild("Gun") or _2:FindFirstChild("Revolver")))
				if _3 then
					local _0 = _3:FindFirstChild("Shoot")
						or _3:FindFirstChild("ShootEvent")
						or _3:FindFirstChildWhichIsA("RemoteEvent")
					if _0 then
						_1 = _0
						return _0
					end
				end
				if getnilinstances then
					_pc(function()
						for _0, _2 in _ip(getnilinstances()) do
							if _2 and (_2.Name == "Shoot" and _2:IsA("RemoteEvent")) then
								_1 = _2
								return _2
							end
						end
					end)
				end
				if _1 and _1.Parent then
					return _1
				end
				local _4 = ReplicatedStorage:FindFirstChild("ClientServices")
				if _4 then
					local _0 = _4:FindFirstChild("WeaponService")
					if _0 then
						local _2 = _0:FindFirstChild("GunFired")
							or _0:FindFirstChild("Shoot")
							or _0:FindFirstChildWhichIsA("RemoteEvent")
						if _2 then
							_1 = _2
							return _2
						end
					end
				end
				return nil
			end
			local function _3(_0, _1)
				local _3 = localPlayer.Character
				local _4 = _3 and _3:FindFirstChild("HumanoidRootPart")
				local _5 = _3 and _3:FindFirstChildOfClass("Humanoid")
				local _6 = localPlayer:FindFirstChild("Backpack")
				local _7 = (_3 and (_3:FindFirstChild("Gun") or _3:FindFirstChild("Revolver")))
					or (_6 and (_6:FindFirstChild("Gun") or _6:FindFirstChild("Revolver")))
				if not _7 then
					for _0, _1 in _ip((_6 and _6:GetChildren()) or {}) do
						if
							_1:IsA("Tool")
							and (
								_1.Name == "Gun"
								or _1.Name == "Revolver"
								or _1:FindFirstChild("GunClient")
								or _1:FindFirstChild("Shoot")
							)
						then
							_7 = _1
							break
						end
					end
				end
				if not _7 and _3 then
					for _0, _1 in _ip(_3:GetChildren()) do
						if
							_1:IsA("Tool")
							and (
								_1.Name == "Gun"
								or _1.Name == "Revolver"
								or _1:FindFirstChild("GunClient")
								or _1:FindFirstChild("Shoot")
							)
						then
							_7 = _1
							break
						end
					end
				end
				if _7 and (_7.Parent == _6 and _5) then
					_5:EquipTool(_7)
					_tkw(0.05)
				end
				local _8 = (
					_7
					and (
						_7:FindFirstChild("Shoot")
						or _7:FindFirstChild("ShootEvent")
						or _7:FindFirstChildWhichIsA("RemoteEvent")
					)
				) or _2()
				if _8 then
					local _2 = _0 or (_4 and _4.CFrame)
					local _3 = _cf(_1)
					if _2 and _3 then
						_pc(function()
							_8:FireServer(_2, _3)
						end)
					end
				end
			end
			local _4 = _vn(2, -67, 0)
			local function _5()
				local _0 = bw()
				local _1 = localPlayer.Character
				local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
				local _4 = _1 and _1:FindFirstChildOfClass("Humanoid")
				if not _0 or not _0.Character or not _2 or not _4 then
					return
				end
				local _5 = _0.Character:FindFirstChild("HumanoidRootPart")
				if not _5 then
					return
				end
				local _6 = localPlayer:FindFirstChild("Backpack")
				local _7 = (_1:FindFirstChild("Gun") or _1:FindFirstChild("Revolver"))
					or (_6 and (_6:FindFirstChild("Gun") or _6:FindFirstChild("Revolver")))
				if _7 and (_7.Parent == _6 and _4) then
					_4:EquipTool(_7)
				end
				local _8 = _5.Position
				local _9 = _5.CFrame.LookVector
				local _10 = _cf((_8 - (_9 * 3.5)) + _vn(0, 3, 0), _8)
				_2.CFrame = _10
				_2.AssemblyLinearVelocity = _vn(0, 0, 0)
				_2.Velocity = _vn(0, 0, 0)
				_3(_10, _8)
			end
			local function _6()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return
				end
				local _2 = bs()
				if _2 then
					local _0 = nil
					if _tf(_2) == "Instance" then
						if _2:IsA("BasePart") then
							_0 = _2.CFrame
						elseif _2:IsA("Model") then
							_0 = _2:GetPivot()
						elseif _2:IsA("Tool") then
							local _1 = _2:FindFirstChild("Handle") or _2:FindFirstChildWhichIsA("BasePart")
							_0 = _1 and _1.CFrame or _2:GetPivot()
						end
					end
					if _0 then
						_1.CFrame = _0 + _vn(0, 1, 0)
					end
					local _3 = br(localPlayer)
					if _3 == "Sheriff" or _3 == "Hero" then
						_5()
					end
				else
					local _0 = ((_1.Position - _4)).Magnitude
					if _0 > 5 then
						_1.CFrame = _cf(_4)
						_1.AssemblyLinearVelocity = _vn(0, 0, 0)
						_1.Velocity = _vn(0, 0, 0)
					end
				end
			end
			local function _7()
				local _0 = localPlayer.Character
				local _1 = localPlayer:FindFirstChild("Backpack")
				return (_0 and _0:FindFirstChild("Knife")) or (_1 and _1:FindFirstChild("Knife"))
			end
			local _8 = 1
			local function _9()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				local _2 = _0 and _0:FindFirstChildOfClass("Humanoid")
				if not _1 or not _2 then
					return
				end
				local _3 = _7()
				if not _3 then
					return
				end
				if _3.Parent == localPlayer:FindFirstChild("Backpack") then
					_2:EquipTool(_3)
				end
				local _4 = {}
				for _0, _1 in _ip(Players:GetPlayers()) do
					if _1 ~= localPlayer and (_1.Character and _1.Character:FindFirstChild("HumanoidRootPart")) then
						local _0 = _1.Character:FindFirstChildOfClass("Humanoid")
						if _0 and _0.Health > 0 then
							_tin(_4, _1)
						end
					end
				end
				if #_4 == 0 then
					return
				end
				if _8 > #_4 then
					_8 = 1
				end
				local _5 = _4[_8]
				local _6 = _5 and _5.Character
				local _9 = _6 and _6:FindFirstChild("HumanoidRootPart")
				if not _9 then
					_8 = _8 + 1
					return
				end
				_1.CFrame = _9.CFrame * _cf(0, 0, 0.5)
				_1.AssemblyLinearVelocity = _vn(0, 0, 0)
				_1.Velocity = _vn(0, 0, 0)
				local _10 = _3:FindFirstChild("Events")
				local bB = _10 and _10:FindFirstChild("KnifeStabbed")
				if bB then
					_pc(function()
						bB:FireServer()
					end)
				end
				local bC = _10 and _10:FindFirstChild("HandleTouched")
				if bC then
					_pc(function()
						bC:FireServer(_9)
						local _0 = _6:FindFirstChild("Head")
						if _0 then
							bC:FireServer(_0)
						end
						local _1 = _6:FindFirstChild("UpperTorso") or _6:FindFirstChild("Torso")
						if _1 then
							bC:FireServer(_1)
						end
					end)
				end
			end
			local function _10()
				local _0 = br(localPlayer)
				if _0 == "Sheriff" or _0 == "Hero" then
					_5()
				elseif _0 == "Innocent" then
					_6()
				elseif _0 == "Murderer" then
					_9()
				end
			end
			local bB = 0
			registerConnection(RunService.Heartbeat:Connect(function()
				local _1 = tick()
				if _1 - bB < 0.15 then
					return
				end
				bB = _1
				if u.AutofarmInnocent and (p() and (_0 and _0.AutofarmInnocent)) then
					_pc(_6)
				elseif u.AutofarmSheriff and (p() and (_0 and _0.AutofarmSheriff)) then
					_pc(_5)
				elseif u.AutofarmMurderer and (p() and (_0 and _0.AutofarmMurderer)) then
					_pc(_9)
				elseif u.AutofarmAFK and (p() and (_0 and _0.AutofarmAFK)) then
					_pc(_10)
				end
			end))
			controlRegistry.AutofarmInnocent = createToggle(
				tabFarm,
				"Autofarm Innocent",
				u.AutofarmInnocent,
				function(_1)
					if _1 and not (p() and (_0 and _0.AutofarmInnocent)) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						if controlRegistry.AutofarmInnocent then
							controlRegistry.AutofarmInnocent.setValue(_F)
						end
						u.AutofarmInnocent = _F
						_pc(saveSettings)
						return
					end
					u.AutofarmInnocent = _1
					if _1 then
						u.AutofarmSheriff = _F
						u.AutofarmMurderer = _F
						u.AutofarmAFK = _F
						if controlRegistry.AutofarmSheriff then
							controlRegistry.AutofarmSheriff.setValue(_F)
						end
						if controlRegistry.AutofarmMurderer then
							controlRegistry.AutofarmMurderer.setValue(_F)
						end
						if controlRegistry.AutofarmAFK then
							controlRegistry.AutofarmAFK.setValue(_F)
						end
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AutofarmSheriff = createToggle(tabFarm, "Autofarm Sheriff", u.AutofarmSheriff, function(_1)
				if _1 and not (p() and (_0 and _0.AutofarmSheriff)) then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					if controlRegistry.AutofarmSheriff then
						controlRegistry.AutofarmSheriff.setValue(_F)
					end
					u.AutofarmSheriff = _F
					_pc(saveSettings)
					return
				end
				u.AutofarmSheriff = _1
				if _1 then
					u.AutofarmInnocent = _F
					u.AutofarmMurderer = _F
					u.AutofarmAFK = _F
					if controlRegistry.AutofarmInnocent then
						controlRegistry.AutofarmInnocent.setValue(_F)
					end
					if controlRegistry.AutofarmMurderer then
						controlRegistry.AutofarmMurderer.setValue(_F)
					end
					if controlRegistry.AutofarmAFK then
						controlRegistry.AutofarmAFK.setValue(_F)
					end
				end
				_pc(saveSettings)
			end)
			controlRegistry.AutofarmMurderer = createToggle(
				tabFarm,
				"Autofarm Murderer",
				u.AutofarmMurderer,
				function(_1)
					if _1 and not (p() and (_0 and _0.AutofarmMurderer)) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						if controlRegistry.AutofarmMurderer then
							controlRegistry.AutofarmMurderer.setValue(_F)
						end
						u.AutofarmMurderer = _F
						_pc(saveSettings)
						return
					end
					u.AutofarmMurderer = _1
					if _1 then
						u.AutofarmInnocent = _F
						u.AutofarmSheriff = _F
						u.AutofarmAFK = _F
						if controlRegistry.AutofarmInnocent then
							controlRegistry.AutofarmInnocent.setValue(_F)
						end
						if controlRegistry.AutofarmSheriff then
							controlRegistry.AutofarmSheriff.setValue(_F)
						end
						if controlRegistry.AutofarmAFK then
							controlRegistry.AutofarmAFK.setValue(_F)
						end
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AutofarmAFK = createToggle(tabFarm, "Autofarm AFK", u.AutofarmAFK, function(_1)
				if _1 and not (p() and (_0 and _0.AutofarmAFK)) then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					if controlRegistry.AutofarmAFK then
						controlRegistry.AutofarmAFK.setValue(_F)
					end
					u.AutofarmAFK = _F
					_pc(saveSettings)
					return
				end
				u.AutofarmAFK = _1
				if _1 then
					u.AutofarmInnocent = _F
					u.AutofarmSheriff = _F
					u.AutofarmMurderer = _F
					if controlRegistry.AutofarmInnocent then
						controlRegistry.AutofarmInnocent.setValue(_F)
					end
					if controlRegistry.AutofarmSheriff then
						controlRegistry.AutofarmSheriff.setValue(_F)
					end
					if controlRegistry.AutofarmMurderer then
						controlRegistry.AutofarmMurderer.setValue(_F)
					end
				end
				_pc(saveSettings)
			end)
			createSection(tabFarm, "Coin Farm", UI.AccentCyan)
			controlRegistry.AutoCollectCoin = createToggle(tabFarm, "Auto Collect Coin", u.AutoCollectCoin, function(_0)
				u.AutoCollectCoin = _0
				if not _0 and d then
					d()
				end
				_pc(saveSettings)
			end)
			controlRegistry.UndergroundCoins = createToggle(
				tabFarm,
				"Underground Mode",
				u.UndergroundCoins,
				function(_1)
					if _1 and not (p() and (_0 and (_0.UndergroundCoins or _0.UndergroundMode))) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						if controlRegistry.UndergroundCoins then
							controlRegistry.UndergroundCoins.setValue(_F)
						end
						u.UndergroundCoins = _F
						_pc(saveSettings)
						return
					end
					u.UndergroundCoins = _1
					if not _1 and d then
						d()
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.FullBagAction = createSelector(
				tabFarm,
				"Disable on Full Bag",
				{ "Disabled", "TP To Lobby", "Stop" },
				{ "Disabled", "TP To Lobby", "Stop" },
				u.FullBagAction or "Disabled",
				function(_0)
					u.FullBagAction = _0
					_pc(saveSettings)
				end
			)
		end
		do
			createSection(tabSelf, "Character", UI.Accent)
			local _0 = createCollapsibleToggle(tabSelf, "Rainbow Character", u.RainbowCharacter, function(_0)
				u.RainbowCharacter = _0
				if not _0 then
					_pc(bi)
				end
				_pc(saveSettings)
			end, nil, "RainbowCharacter")
			controlRegistry.RainbowCharacter = { setValue = _0.setValue }
			controlRegistry.RainbowCharacterMode = createSelector(
				_0.content,
				"Rainbow Mode",
				{ "Highlight", "Body Parts", "ForceField" },
				{ "Highlight", "Body Parts", "ForceField" },
				u.RainbowCharacterMode,
				function(_0)
					u.RainbowCharacterMode = _0
					_pc(saveSettings)
				end
			)
		end
		bq = function()
			if not (p() and (_0 and _0.CancelGen)) then
				showNotification(
					"Premium Feature \240\159\145\145",
					"Unlock the Premium version to use this feature!",
					"warning"
				)
				return
			end
			showNotification("Generator Buff", "Attempting to buff generator...", "info")
			_tks(function()
				local _0, _1 = _pc(function()
					local _0 = localPlayer.Character
					local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
					if not _1 then
						showNotification("Generator Buff", "Character HumanoidRootPart not found!", "error")
						return
					end
					local function _2(_0)
						if _0:IsA("Model") then
							return _0.PrimaryPart or _0:FindFirstChildWhichIsA("BasePart")
						end
						return _0:FindFirstChildWhichIsA("BasePart")
					end
					local _3 = {}
					local _4 = workspace:FindFirstChild("Map")
					local _5 = {}
					if _4 then
						local _0 = _4:FindFirstChild("Generators")
						local _1 = _4:FindFirstChild("Gens")
						if _0 then
							_tin(_5, _0)
						end
						if _1 then
							_tin(_5, _1)
						end
					end
					for _0, _1 in _ip(_5) do
						for _0, _1 in _ip(_1:GetChildren()) do
							if _1.Name == "Generator" or _sfi(_1.Name:lower(), "generator") then
								_tin(_3, _1)
							end
						end
					end
					if #_3 == 0 then
						for _0, _1 in _ip(cachedGenerators) do
							if _1 and _1.Parent then
								_tin(_3, _1)
							end
						end
					end
					if #_3 == 0 then
						for _0, _1 in _ip(workspace:GetDescendants()) do
							if _1.Name == "Generator" then
								_tin(_3, _1)
							end
						end
					end
					if #_3 == 0 then
						showNotification("Generator Buff", "No generators found in map!", "error")
						return
					end
					local _6 = nil
					local _7 = math.huge
					for _0, _3 in _ip(_3) do
						local _4 = _2(_3)
						if _4 then
							local _0 = ((_4.Position - _1.Position)).Magnitude
							if _0 < _7 then
								_7 = _0
								_6 = _3
							end
						end
					end
					if not _6 or _7 > 15 then
						local _0 = _6 and _sf("%.1f studs", _7) or "N/A"
						showNotification("Generator Buff", "No generator within 15 studs! (" .. (_0 .. ")"), "error")
						return
					end
					local _8 = {}
					for _0, _1 in _ip(_6:GetChildren()) do
						if _sfi(_1.Name:lower(), "generatorpoint") then
							_tin(_8, _1)
						end
					end
					table.sort(_8, function(_0, _1)
						return _0.Name < _1.Name
					end)
					if #_8 == 0 then
						showNotification("Generator Buff", "No generator points resolved!", "error")
						return
					end
					local _9 = game:GetService("ReplicatedStorage")
					local _10 = _9:FindFirstChild("Remotes")
					local bB = _10 and _10:FindFirstChild("Generator")
					local bC = bB and bB:FindFirstChild("RepairEvent")
					if not bC then
						bC = _9:FindFirstChild("RepairEvent", _T)
					end
					if not bC then
						showNotification("Generator Buff", "RepairEvent remote not found!", "error")
						return
					end
					local bD = #_8
					if bD == 2 then
						local _0 = _8[1]
						local _1 = _8[2]
						bC:FireServer(_1, _T)
						_tkw(0.2)
						bC:FireServer(_0, _T)
						_tkw(0.2)
						bC:FireServer(_0, _F)
					else
						local _0 = _8[bD]
						for _1 = 1, bD - 1, 1 do
							local _2 = _8[_1]
							bC:FireServer(_2, _T)
							_tkw(0.2)
							bC:FireServer(_0, _T)
							_tkw(0.2)
							bC:FireServer(_0, _F)
							if _1 < bD - 1 then
								_tkw(0.2)
							end
						end
					end
					showNotification("Generator Buff", "Successfully applied generator buff!", "success")
				end)
				if not _0 then
					showNotification("Generator Buff", "Critical Error: " .. _ts(_1), "error")
				end
			end)
		end
		do
			local _1 = createCollapsibleGroup(tabCombat, "Aimbot", UI.AccentCyan)
			local _2 = _1.content
			controlRegistry.AimAssist_Enabled = createToggle(
				_2,
				"Enable Aimbot",
				u.AimAssist and u.AimAssist.Enabled or _F,
				function(_0)
					if u.AimAssist then
						u.AimAssist.Enabled = _0
					end
					_pc(saveSettings)
				end
			)
			local _3 = {
				"MouseButton2",
				"MouseButton1",
				"MouseButton3",
				"E",
				"Q",
				"F",
				"R",
				"C",
				"V",
				"X",
				"Z",
				"LeftAlt",
				"LeftControl",
				"LeftShift",
			}
			controlRegistry.AimAssist_Key = createSelector(
				_2,
				"Aim Keybind",
				_3,
				_3,
				u.AimAssist and u.AimAssist.Key or "MouseButton2",
				function(_0)
					if u.AimAssist then
						u.AimAssist.Key = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AimAssist_TargetPart = createSelector(
				_2,
				"Target Part",
				{ "Head", "UpperTorso", "HumanoidRootPart" },
				{ "Head", "UpperTorso", "HumanoidRootPart" },
				u.AimAssist and u.AimAssist.TargetPart or "Head",
				function(_0)
					if u.AimAssist then
						u.AimAssist.TargetPart = _0
					end
					_pc(saveSettings)
				end
			)
			local _4 = { "All", "Innocents", "Murder", "Sheriff" }
			controlRegistry.AimAssist_TargetFilter = createSelector(
				_2,
				"Target Filter",
				_4,
				_4,
				u.AimAssist and u.AimAssist.TargetFilter or "All",
				function(_0)
					if u.AimAssist then
						u.AimAssist.TargetFilter = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AimAssist_Smoothness = createSlider(
				_2,
				"Smoothness (%)",
				0,
				100,
				_mf((u.AimAssist and u.AimAssist.Smoothness or 0.15) * 100),
				function(_0)
					if u.AimAssist then
						u.AimAssist.Smoothness = _0 / 100
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AimAssist_ShowFOV = createToggle(
				_2,
				"Show FOV Circle",
				u.AimAssist and u.AimAssist.ShowFOV or _T,
				function(_0)
					if u.AimAssist then
						u.AimAssist.ShowFOV = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.AimAssist_FOVRadius = createSlider(
				_2,
				"FOV Radius (px)",
				30,
				600,
				u.AimAssist and u.AimAssist.FOVRadius or 150,
				function(_0)
					if u.AimAssist then
						u.AimAssist.FOVRadius = _0
					end
					_pc(saveSettings)
				end
			)
			local _5 = { "Cyan", "Red", "Green", "Yellow", "Purple", "Orange", "Pink", "White", "Blue" }
			controlRegistry.AimAssist_FOVColor = createSelector(
				_2,
				"FOV Color",
				_5,
				_5,
				u.AimAssist and u.AimAssist.FOVColor or "Cyan",
				function(_0)
					if u.AimAssist then
						u.AimAssist.FOVColor = _0
					end
					_pc(saveSettings)
				end
			)
			local _6 = createCollapsibleGroup(tabCombat, "Revolver Silent Aim", UI.AccentCyan)
			local _7 = _6.content
			controlRegistry.RevolverSilentAim_Enabled = createToggle(
				_7,
				"Enable Revolver Silent Aim",
				u.RevolverSilentAim and u.RevolverSilentAim.Enabled or _F,
				function(_1)
					if _1 and not (p() and (_0 and _0.RevolverSilentAim)) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use Revolver Silent Aim!",
							"warning"
						)
						if controlRegistry.RevolverSilentAim_Enabled then
							controlRegistry.RevolverSilentAim_Enabled.setValue(_F)
						end
						if u.RevolverSilentAim then
							u.RevolverSilentAim.Enabled = _F
						end
						_pc(saveSettings)
						return
					end
					if u.RevolverSilentAim then
						u.RevolverSilentAim.Enabled = _1
					end
					_pc(saveSettings)
				end
			)
			local _8 = { "All", "Innocents", "Murder", "Sheriff" }
			controlRegistry.RevolverSilentAim_Target = createSelector(
				_7,
				"Silent Aim Target",
				_8,
				_8,
				u.RevolverSilentAim and u.RevolverSilentAim.Target or "All",
				function(_0)
					if u.RevolverSilentAim then
						u.RevolverSilentAim.Target = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.RevolverSilentAim_ShowFOV = createToggle(
				_7,
				"Show Silent Aim FOV",
				u.RevolverSilentAim and u.RevolverSilentAim.ShowFOV or _F,
				function(_0)
					if u.RevolverSilentAim then
						u.RevolverSilentAim.ShowFOV = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.RevolverSilentAim_FOVRadius = createSlider(
				_7,
				"Silent Aim FOV Radius (px)",
				30,
				600,
				u.RevolverSilentAim and u.RevolverSilentAim.FOVRadius or 200,
				function(_0)
					if u.RevolverSilentAim then
						u.RevolverSilentAim.FOVRadius = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.RevolverSilentAim_FOVColor = createSelector(
				_7,
				"Silent Aim FOV Color",
				_5,
				_5,
				u.RevolverSilentAim and u.RevolverSilentAim.FOVColor or "Cyan",
				function(_0)
					if u.RevolverSilentAim then
						u.RevolverSilentAim.FOVColor = _0
					end
					_pc(saveSettings)
				end
			)
			local _9 = createCollapsibleGroup(tabCombat, "Knife Silent Aim", UI.AccentCyan)
			local _10 = _9.content
			controlRegistry.KnifeSilentAim_Enabled = createToggle(
				_10,
				"Enable Knife Silent Aim",
				u.KnifeSilentAim and u.KnifeSilentAim.Enabled or _F,
				function(_1)
					if _1 and not (p() and (_0 and _0.KnifeSilentAim)) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use Knife Silent Aim!",
							"warning"
						)
						if controlRegistry.KnifeSilentAim_Enabled then
							controlRegistry.KnifeSilentAim_Enabled.setValue(_F)
						end
						if u.KnifeSilentAim then
							u.KnifeSilentAim.Enabled = _F
						end
						_pc(saveSettings)
						return
					end
					if u.KnifeSilentAim then
						u.KnifeSilentAim.Enabled = _1
					end
					_pc(saveSettings)
				end
			)
			local bB = { "All", "Innocents", "Murder", "Sheriff" }
			controlRegistry.KnifeSilentAim_Target = createSelector(
				_10,
				"Knife Silent Aim Target",
				bB,
				bB,
				u.KnifeSilentAim and u.KnifeSilentAim.Target or "All",
				function(_0)
					if u.KnifeSilentAim then
						u.KnifeSilentAim.Target = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.KnifeSilentAim_ShowFOV = createToggle(
				_10,
				"Show Knife Silent Aim FOV",
				u.KnifeSilentAim and u.KnifeSilentAim.ShowFOV or _F,
				function(_0)
					if u.KnifeSilentAim then
						u.KnifeSilentAim.ShowFOV = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.KnifeSilentAim_FOVRadius = createSlider(
				_10,
				"Knife Silent Aim FOV Radius (px)",
				30,
				600,
				u.KnifeSilentAim and u.KnifeSilentAim.FOVRadius or 200,
				function(_0)
					if u.KnifeSilentAim then
						u.KnifeSilentAim.FOVRadius = _0
					end
					_pc(saveSettings)
				end
			)
			controlRegistry.KnifeSilentAim_FOVColor = createSelector(
				_10,
				"Knife Silent Aim FOV Color",
				_5,
				_5,
				u.KnifeSilentAim and u.KnifeSilentAim.FOVColor or "Cyan",
				function(_0)
					if u.KnifeSilentAim then
						u.KnifeSilentAim.FOVColor = _0
					end
					_pc(saveSettings)
				end
			)
		end
		registerConnection(UserInputService.InputBegan:Connect(function(_0, _1)
			if _1 or isBindingKey then
				return
			end
			local _2 = (
				_0.UserInputType == Enum.UserInputType.Gamepad1
				or _0.UserInputType == Enum.UserInputType.Gamepad2
				or _0.UserInputType == Enum.UserInputType.Gamepad3
				or _0.UserInputType == Enum.UserInputType.Gamepad4
			)
			local _3 = _0.UserInputType == Enum.UserInputType.Keyboard or _2
			local _4 = _0.UserInputType == Enum.UserInputType.MouseButton3
			if _3 or _4 then
				local _1 = _3 and _0.KeyCode.Name or _0.UserInputType.Name
				if _1 ~= "Unknown" and _1 ~= "None" then
					if u.Keybinds then
						for _0, _2 in _pr(u.Keybinds) do
							if _2 == _1 then
								local _1 = G[_0]
								if _1 then
									_1()
								end
							end
						end
					end
				end
			end
		end))
		do
			local function _0(_0, _1)
				local _2 = localPlayer.Character
				local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
				if not _3 then
					showNotification("Teleport Error", "Your character is not ready!", "error")
					return
				end
				if not _0 then
					showNotification("Teleport Warning", "Target not found: " .. (_1 or "Unknown"), "warning")
					return
				end
				local _4 = nil
				if _tf(_0) == "Instance" then
					if _0:IsA("Player") then
						local _1 = _0.Character
						local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
						if _2 then
							_4 = _2.CFrame + _vn(0, 3, 0)
						end
					elseif _0:IsA("Model") then
						local _1 = _0:GetPivot()
						_4 = _1 + _vn(0, 3, 0)
					elseif _0:IsA("BasePart") then
						_4 = _0.CFrame + _vn(0, 3, 0)
					elseif _0:IsA("Tool") then
						local _1 = _0:FindFirstChild("Handle") or _0:FindFirstChildWhichIsA("BasePart")
						if _1 then
							_4 = _1.CFrame + _vn(0, 3, 0)
						else
							_4 = _0:GetPivot() + _vn(0, 3, 0)
						end
					end
				end
				if _4 then
					_pc(function()
						if _G.VD_StopAllInteractions then
							_pc(_G.VD_StopAllInteractions)
						end
						_3.CFrame = _4
					end)
					showNotification("Teleported", "Teleported to " .. (_1 or "Target"), "success")
				else
					showNotification("Teleport Error", "Could not resolve position for " .. (_1 or "Target"), "error")
				end
			end
			local function _1(_0, _1)
				if not _0 or not _0.Character then
					showNotification("Fling Warning", "Target not found: " .. (_1 or "Player"), "warning")
					return
				end
				local _2 = _0.Character
				local _3 = _2:FindFirstChild("HumanoidRootPart")
				local _4 = localPlayer.Character
				local _5 = _4 and _4:FindFirstChild("HumanoidRootPart")
				local _6 = _4 and _4:FindFirstChildOfClass("Humanoid")
				if not _3 or not _5 or not _6 then
					showNotification("Fling Error", "Target or your character is not ready!", "error")
					return
				end
				local _7 = _5.CFrame
				showNotification("Flinging \226\154\161", "Flinging " .. ((_0.DisplayName or _0.Name) .. "..."), "info")
				local _8 = _iw("BodyAngularVelocity")
				_8.Name = "KAT_SpinFlingBAV"
				_8.MaxTorque = _vn(math.huge, math.huge, math.huge)
				_8.AngularVelocity = _vn(0, 99999, 0)
				_8.Parent = _5
				local _9 = _iw("BodyVelocity")
				_9.Name = "KAT_SpinFlingBV"
				_9.MaxForce = _vn(math.huge, math.huge, math.huge)
				_9.Velocity = _vn(0, 9999, 0)
				_9.Parent = _5
				local _10 = _F
				local bB = tick()
				local bC = 1.2
				local bD
				bD = RunService.Stepped:Connect(function()
					if _4 then
						for _0, _1 in _ip(_4:GetDescendants()) do
							if _1:IsA("BasePart") then
								_1.CanCollide = _F
							end
						end
					end
				end)
				local bE
				bE = RunService.Heartbeat:Connect(function()
					if _10 or (tick() - bB) > bC or not _3.Parent or not _5.Parent then
						_10 = _T
						return
					end
					_pc(function()
						_6.AutoRotate = _F
						_5.CFrame = _3.CFrame * _ca(_mr(math.random(0, 360)), _mr(math.random(0, 360)), 0)
						_5.AssemblyAngularVelocity = _vn(99999, 99999, 99999)
						_5.RotVelocity = _vn(99999, 99999, 99999)
						_5.AssemblyLinearVelocity = _vn(0, 9999, 0)
						_5.Velocity = _vn(0, 9999, 0)
					end)
				end)
				_tks(function()
					_tkw(bC)
					_10 = _T
					if bE then
						bE:Disconnect()
					end
					if bD then
						bD:Disconnect()
					end
					_pc(function()
						_8:Destroy()
					end)
					_pc(function()
						_9:Destroy()
					end)
					for _0 = 1, 8, 1 do
						_pc(function()
							if _6 then
								_6.AutoRotate = _T
								_6:ChangeState(Enum.HumanoidStateType.GettingUp)
							end
							if _5 then
								_5.AssemblyLinearVelocity = _vn(0, 0, 0)
								_5.AssemblyAngularVelocity = _vn(0, 0, 0)
								_5.Velocity = _vn(0, 0, 0)
								_5.RotVelocity = _vn(0, 0, 0)
								_5.CFrame = _7
							end
						end)
						RunService.Heartbeat:Wait()
					end
					_pc(function()
						if _4 then
							for _0, _1 in _ip(_4:GetDescendants()) do
								if _1:IsA("BasePart") then
									_1.CanCollide = _T
								end
							end
						end
					end)
					showNotification("Fling Completed \240\159\154\128", "Target flung successfully!", "success")
				end)
			end
			createSection(tabTP, "Teleport Options", UI.AccentCyan)
			createButton(tabTP, "TP To Dropped Gun", "TP", function()
				_0(bs(), "Dropped Gun")
			end, UI.AccentCyan, "TPDroppedGun")
			createButton(tabTP, "TP To Murder", "TP", function()
				_0(bw(), "Murderer")
			end, UI.AccentCyan, "TPMurder")
			createButton(tabTP, "TP To Sheriff", "TP", function()
				_0(bx(), "Sheriff")
			end, UI.AccentCyan, "TPSheriff")
			createButton(tabTP, "TP To Nearest Innocent", "TP", function()
				_0(bz(), "Nearest Innocent")
			end, UI.AccentCyan, "TPNearestInnocent")
			createButton(tabTP, "TP To Furthest Innocent", "TP", function()
				_0(bA(), "Furthest Innocent")
			end, UI.AccentCyan, "TPFurthestInnocent")
			createButton(tabTP, "TP To Nearest Coin", "TP", function()
				_0(bu(), "Nearest Coin")
			end, UI.AccentCyan, "TPNearestCoin")
			createButton(tabTP, "TP To Furthest Coin", "TP", function()
				_0(bv(), "Furthest Coin")
			end, UI.AccentCyan, "TPFurthestCoin")
			createSection(tabTP, "Fling Options", UI.Danger)
			local _2 = createCollapsibleGroup(tabTP, "Fling Controls \240\159\140\128", UI.Danger)
			createButton(_2.content, "Fling Murderer", "Fling", function()
				_1(bw(), "Murderer")
			end, UI.Danger, "FlingMurderer")
			createButton(_2.content, "Fling Sheriff", "Fling", function()
				_1(bx(), "Sheriff")
			end, UI.Danger, "FlingSheriff")
			createButton(_2.content, "Fling Nearest Innocent", "Fling", function()
				_1(bz(), "Nearest Innocent")
			end, UI.Danger, "FlingNearestInnocent")
			createButton(_2.content, "Fling Furthest Innocent", "Fling", function()
				_1(bA(), "Furthest Innocent")
			end, UI.Danger, "FlingFurthestInnocent")
			createButton(_2.content, "Fling All Innocents", "Fling All", function()
				local _0 = by()
				if #_0 == 0 then
					showNotification("Fling Warning", "No Innocent players found!", "warning")
					return
				end
				showNotification("Fling All", "Starting mass fling on " .. (_ts(#_0) .. " Innocents..."), "info")
				_tks(function()
					for _0, _2 in _ip(_0) do
						if _2 and (_2.Character and _2.Character:FindFirstChild("HumanoidRootPart")) then
							_1(_2, _2.DisplayName or _2.Name)
							_tkw(0.8)
						end
					end
				end)
			end, UI.Danger, "FlingAllInnocents")
		end
		do
			createSection(tabVisuals, "Cinematic Visuals", UI.Accent)
			controlRegistry.RTXGraphics = createToggle(tabVisuals, "RTX Graphics Booster", u.RTXGraphics, function(_0)
				if _0 and not p() then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Unlock the Premium version to use this feature!",
						"warning"
					)
					if controlRegistry.RTXGraphics and controlRegistry.RTXGraphics.setValue then
						controlRegistry.RTXGraphics.setValue(_F)
					end
					return
				end
				u.RTXGraphics = _0
				_pc(saveSettings)
				if updateVisuals then
					_pc(updateVisuals)
				end
			end, UI.Accent)
			controlRegistry.CinematicDOF = createToggle(
				tabVisuals,
				"Cinematic Depth of Field",
				u.CinematicDOF,
				function(_0)
					if _0 and not p() then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						if controlRegistry.CinematicDOF and controlRegistry.CinematicDOF.setValue then
							controlRegistry.CinematicDOF.setValue(_F)
						end
						return
					end
					u.CinematicDOF = _0
					_pc(saveSettings)
					if updateVisuals then
						_pc(updateVisuals)
					end
				end,
				UI.Accent
			)
			controlRegistry.GraphicsTint = createSelector(
				tabVisuals,
				"Color Tint Preset",
				{ "Default", "Warm", "Cold" },
				{ "Default", "Warm", "Cold" },
				u.GraphicsTint or "Default",
				function(_0)
					u.GraphicsTint = _0
					_pc(saveSettings)
					if updateVisuals then
						_pc(updateVisuals)
					end
				end,
				UI.Accent
			)
			local _1 = createSlider(
				tabVisuals,
				"Atmosphere Density",
				0,
				100,
				(u.AtmosphereDensity or 0.3) * 100,
				function(_0)
					u.AtmosphereDensity = _0 / 100
					_pc(saveSettings)
					if updateVisuals then
						_pc(updateVisuals)
					end
				end,
				UI.Accent
			)
			controlRegistry.AtmosphereDensity = {
				setValue = function(_0, _2)
					_1.setValue(_0 * 100, _2)
				end,
			}
			createSection(tabVisuals, "Custom Background \240\159\150\188\239\184\143", UI.Accent)
			local function _2()
				local _0 = listfiles or syn_io_listfiles or list_files
				local _1 = {}
				if _0 then
					local _2, _3 = _pc(_0, "")
					if not _2 or not _3 then
						_2, _3 = _pc(_0)
					end
					if _2 and type(_3) == "table" then
						for _0, _2 in _ip(_3) do
							local _3 = (_ts(_2)):match("[^/\\]+$") or _ts(_2)
							local _4 = _3:match("%.([^%.]+)$")
							if _4 then
								_4 = _4:lower()
								if _4 == "png" or _4 == "jpg" or _4 == "jpeg" or _4 == "webp" then
									_tin(_1, _3)
								end
							end
						end
					end
				end
				return _1
			end
			local function _3(_0)
				local _1 = {
					"CustomBg_AssetId",
					"CustomBg_LocalFile",
					"CustomBg_LocalBrowse",
					"CustomBg_Overlay",
					"CustomBg_ScaleType",
				}
				for _1, _2 in _ip(_1) do
					local _3 = controlRegistry[_2]
					local _4 = nil
					if _tf(_3) == "Instance" and _3:IsA("GuiObject") then
						_4 = _3
					elseif type(_3) == "table" then
						if _tf(_3.container) == "Instance" then
							_4 = _3.container
						end
					end
					if _4 then
						_pc(function()
							(TweenService:Create(_4, _tw(0.2), { BackgroundTransparency = _0 and 0.8 or 0.95 })):Play()
							for _1, _2 in _ip(_4:GetDescendants()) do
								if _2:IsA("TextLabel") then
									(TweenService:Create(_2, _tw(0.2), { TextTransparency = _0 and 0 or 0.5 })):Play()
								end
							end
						end)
					end
				end
			end
			controlRegistry.CustomBg_Enabled = createToggle(
				tabVisuals,
				"Custom Background",
				u.CustomBackground and u.CustomBackground.Enabled or _F,
				function(_1)
					if _1 and (not p() or not (_0 and _0.CustomBackground)) then
						showNotification(
							"Premium Feature \240\159\145\145",
							"Unlock the Premium version to use this feature!",
							"warning"
						)
						if controlRegistry.CustomBg_Enabled and controlRegistry.CustomBg_Enabled.setValue then
							controlRegistry.CustomBg_Enabled.setValue(_F)
						end
						return
					end
					u.CustomBackground = u.CustomBackground or {}
					u.CustomBackground.Enabled = _1
					_pc(saveSettings)
					_pc(bb)
					_3(_1)
				end,
				UI.Accent
			)
			local _4 = _2()
			local _5 = (s or getsynasset) ~= nil
			if _5 then
				local _1 = { "(None / Custom Input)" }
				local _2 = { "" }
				for _0, _3 in _ip(_4) do
					_tin(_1, "\240\159\147\129 " .. _3)
					_tin(_2, _3)
				end
				local _3 = u.CustomBackground and u.CustomBackground.LocalFile or ""
				controlRegistry.CustomBg_LocalBrowse = createSelector(
					tabVisuals,
					"Browse Local Images",
					_1,
					_2,
					_3,
					function(_1)
						if not p() or not (_0 and _0.CustomBackground) then
							return
						end
						u.CustomBackground = u.CustomBackground or {}
						u.CustomBackground.LocalFile = _1
						if controlRegistry.CustomBg_LocalFile and controlRegistry.CustomBg_LocalFile.setValue then
							controlRegistry.CustomBg_LocalFile.setValue(_1)
						end
						_pc(saveSettings)
						if u.CustomBackground.Enabled then
							_pc(bb)
						end
					end,
					UI.Accent
				)
				controlRegistry.CustomBg_LocalFile = createInput(
					tabVisuals,
					"Local File Name",
					"bg.png (nella cartella workspace)",
					u.CustomBackground and u.CustomBackground.LocalFile or "",
					function(_1)
						if not p() or not (_0 and _0.CustomBackground) then
							return
						end
						u.CustomBackground = u.CustomBackground or {}
						u.CustomBackground.LocalFile = _1
						_pc(saveSettings)
						if u.CustomBackground.Enabled then
							_pc(bb)
						end
					end
				)
			end
			controlRegistry.CustomBg_AssetId = createInput(
				tabVisuals,
				"Roblox Asset ID",
				"rbxassetid://...",
				u.CustomBackground and u.CustomBackground.AssetId or "",
				function(_1)
					if not p() or not (_0 and _0.CustomBackground) then
						return
					end
					u.CustomBackground = u.CustomBackground or {}
					u.CustomBackground.AssetId = _1
					_pc(saveSettings)
					if u.CustomBackground.Enabled then
						_pc(bb)
					end
				end
			)
			controlRegistry.CustomBg_Overlay = createSlider(
				tabVisuals,
				"Background Overlay %",
				0,
				70,
				_mn(70, u.CustomBackground and u.CustomBackground.Overlay or 40),
				function(_1)
					if not p() or not (_0 and _0.CustomBackground) then
						return
					end
					u.CustomBackground = u.CustomBackground or {}
					u.CustomBackground.Overlay = _mn(70, _1)
					_pc(saveSettings)
					if u.CustomBackground.Enabled then
						_pc(bb)
					end
				end,
				UI.Accent
			)
			controlRegistry.CustomBg_ScaleType = createSelector(
				tabVisuals,
				"Scale Mode",
				{ "Crop", "Stretch", "Fit" },
				{ "Crop", "Stretch", "Fit" },
				u.CustomBackground and u.CustomBackground.ScaleType or "Crop",
				function(_1)
					if not p() or not (_0 and _0.CustomBackground) then
						return
					end
					u.CustomBackground = u.CustomBackground or {}
					u.CustomBackground.ScaleType = _1
					_pc(saveSettings)
					if u.CustomBackground.Enabled then
						_pc(bb)
					end
				end,
				UI.Accent
			)
			_3(u.CustomBackground and u.CustomBackground.Enabled or _F)
			if u.CustomBackground and (u.CustomBackground.Enabled and (p() and (_0 and _0.CustomBackground))) then
				task.defer(bb)
			end
			createSection(tabVisuals, "Lighting & Visibility", UI.AccentCyan)
			controlRegistry.FOV = createSlider(tabVisuals, "Field of View", 70, 160, u.FOV, function(_0)
				u.FOV = _0
				local _1 = workspace.CurrentCamera
				if _1 then
					_1.FieldOfView = _0
				end
				_pc(saveSettings)
			end, UI.AccentCyan)
			local _6 = { "Normal (16:9)", "4:3 Stretched", "5:4 Stretched", "16:10 Stretched", "21:9 Stretched" }
			local _7 = { "Normal", "4:3", "5:4", "16:10", "21:9" }
			controlRegistry.StretchedResolutionMode = createSelector(
				tabVisuals,
				"Stretched Resolution",
				_6,
				_7,
				u.StretchedResolutionMode or "Normal",
				function(_0)
					u.StretchedResolutionMode = _0
					_pc(saveSettings)
				end,
				UI.AccentCyan
			)
			controlRegistry.FullBright = createToggle(tabVisuals, "Full Bright", u.FullBright, function(_0)
				u.FullBright = _0
				_pc(saveSettings)
				_pc(forceFullBright)
				if not _0 then
					_pc(function()
						local _0 = game:GetService("Lighting")
						if defaultLightingSettings then
							_0.Brightness = defaultLightingSettings.Brightness
							_0.ClockTime = defaultLightingSettings.ClockTime
							_0.Ambient = defaultLightingSettings.Ambient
							_0.OutdoorAmbient = defaultLightingSettings.OutdoorAmbient
							_0.GlobalShadows = defaultLightingSettings.GlobalShadows
						end
					end)
				end
			end, UI.AccentCyan)
			createSection(tabVisuals, "Network Manipulation", UI.Danger)
			local bB
			local _8 = createCollapsibleToggle(tabVisuals, "Fake Lag", u.FakeLag, function(_0)
				if _0 and not p() then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Sblocca la versione Premium per usare il Fake Lag!",
						"warning"
					)
					u.FakeLag = _F
					_pc(saveSettings)
					if bB and bB.setValue then
						bB.setValue(_F)
					end
					return
				end
				u.FakeLag = _0
				_pc(saveSettings)
			end, UI.Danger, "FakeLag")
			bB = _8
			controlRegistry.FakeLag = { setValue = _8.setValue }
			controlRegistry.FakeLagMs = createSlider(
				_8.content,
				"Lag Amount (ms)",
				50,
				1000,
				u.FakeLagMs or 200,
				function(_0)
					u.FakeLagMs = _0
					_pc(saveSettings)
				end,
				UI.Danger
			)
			createToggle(_8.content, "Show Position Ghost", u.EnableDesyncGhost, function(_0)
				u.EnableDesyncGhost = _0
				_pc(saveSettings)
				if not _0 then
					_pc(function()
						if b then
							_pc(b)
						end
					end)
				else
					_pc(function()
						if c then
							_pc(c)
						end
					end)
				end
				if controlRegistry.EnableDesyncGhost and controlRegistry.EnableDesyncGhost.setValue then
					controlRegistry.EnableDesyncGhost.setValue(_0)
				end
			end, nil, "FakeLagGhost")
			local bC
			local _9 = createCollapsibleToggle(tabVisuals, "Network Desync", u.Desync, function(_0)
				if _0 and not p() then
					showNotification(
						"Premium Feature \240\159\145\145",
						"Sblocca la versione Premium per usare il Network Desync!",
						"warning"
					)
					u.Desync = _F
					_pc(saveSettings)
					if bC and bC.setValue then
						bC.setValue(_F)
					end
					return
				end
				u.Desync = _0
				_pc(saveSettings)
			end, UI.Danger, "Desync")
			bC = _9
			controlRegistry.Desync = { setValue = _9.setValue }
			local _10 = {
				Accent = UI.Accent,
				Cyan = _cr(0, 255, 255),
				Purple = _cr(180, 50, 255),
				Green = _cr(0, 255, 120),
				Red = _cr(255, 60, 60),
				Yellow = _cr(255, 220, 0),
				White = _cr(255, 255, 255),
			}
			controlRegistry.EnableDesyncGhost = createToggle(
				_9.content,
				"Show Visual Ghost",
				u.EnableDesyncGhost,
				function(_0)
					u.EnableDesyncGhost = _0
					_pc(saveSettings)
					if not _0 then
						if b then
							_pc(b)
						end
					else
						if c then
							_pc(c)
						end
					end
				end,
				nil,
				"EnableDesyncGhost"
			)
			controlRegistry.DesyncGhostAlwaysOnTop = createToggle(
				_9.content,
				"Ghost Always On Top (Behind Walls)",
				u.DesyncGhostAlwaysOnTop,
				function(_0)
					u.DesyncGhostAlwaysOnTop = _0
					_pc(saveSettings)
					if c then
						_pc(c)
					end
				end,
				nil,
				"DesyncGhostAlwaysOnTop"
			)
			controlRegistry.DesyncGhostTransparency = createSlider(
				_9.content,
				"Ghost Transparency",
				0,
				100,
				(u.DesyncGhostTransparency or 0.5) * 100,
				function(_0)
					u.DesyncGhostTransparency = _0 / 100
					_pc(saveSettings)
					if c then
						_pc(c)
					end
				end
			)
			controlRegistry.DesyncGhostColor = createSelector(
				_9.content,
				"Ghost Color",
				{ "Accent", "Cyan", "Purple", "Green", "Red", "Yellow", "White" },
				{ "Accent", "Cyan", "Purple", "Green", "Red", "Yellow", "White" },
				u.DesyncGhostColor or "Accent",
				function(_0)
					u.DesyncGhostColor = _0
					_pc(saveSettings)
					if c then
						_pc(c)
					end
				end
			)
			controlRegistry.ShowCrosshair = createToggle(
				tabVisuals,
				"Show Custom Crosshair",
				u.ShowCrosshair,
				function(_0)
					u.ShowCrosshair = _0
					_pc(saveSettings)
					if updateCrosshair then
						_pc(updateCrosshair)
					end
				end,
				UI.AccentCyan
			)
			controlRegistry.CrosshairStyle = createSelector(
				tabVisuals,
				"Crosshair Style",
				{ "Classic", "Dot", "Circle", "Dot & Circle", "Tactical" },
				{ "Classic", "Dot", "Circle", "Dot & Circle", "Tactical" },
				u.CrosshairStyle or "Classic",
				function(_0)
					u.CrosshairStyle = _0
					_pc(saveSettings)
					if updateCrosshair then
						_pc(updateCrosshair)
					end
				end,
				UI.AccentCyan
			)
			controlRegistry.CrosshairSize = createSlider(
				tabVisuals,
				"Crosshair Size",
				4,
				30,
				u.CrosshairSize or 10,
				function(_0)
					u.CrosshairSize = _0
					_pc(saveSettings)
					if updateCrosshair then
						_pc(updateCrosshair)
					end
				end,
				UI.AccentCyan
			)
			local bD = u.CrosshairColor or _cr(0, 255, 255)
			createColorWheel(tabVisuals, "Crosshair Color", bD, function(_0)
				u.CrosshairColor = _0
				_pc(saveSettings)
				if updateCrosshair then
					_pc(updateCrosshair)
				end
			end)
		end
		tabConfig = createTab("Config", "rbxassetid://124522320095654", "Configs")
		do
			local function _0()
				local _0 = { "None" }
				local _1 = { "None" }
				local _2 = {}
				for _0, _1 in _pr(av.profiles) do
					_tin(_2, _0)
				end
				table.sort(_2, function(_0, _1)
					if _0 == "Default" then
						return _T
					end
					if _1 == "Default" then
						return _F
					end
					return _0:lower() < _1:lower()
				end)
				for _2, _3 in _ip(_2) do
					_tin(_0, _3)
					_tin(_1, _3)
				end
				if controlRegistry.SurvivorConfigProfile and controlRegistry.SurvivorConfigProfile.updateOptions then
					controlRegistry.SurvivorConfigProfile.updateOptions(_0, _1, u.SurvivorConfigProfile)
				end
				if controlRegistry.KillerConfigProfile and controlRegistry.KillerConfigProfile.updateOptions then
					controlRegistry.KillerConfigProfile.updateOptions(_0, _1, u.KillerConfigProfile)
				end
			end
			createSection(tabConfig, "Profiles", UI.Accent)
			local _actLbl = bk.createLabel(tabConfig, "Active Profile: " .. _ts(av.activeProfile or "Default"))
			local _newName = ""
			local _selProf = av.activeProfile or "Default"
			local function _listP()
				local out = {}
				for k in _pr(av.profiles) do _tin(out, k) end
				table.sort(out, function(a, b)
					if a == "Default" then return _T end
					if b == "Default" then return _F end
					return a:lower() < b:lower()
				end)
				if #out == 0 then out[1] = "Default" end
				return out
			end
			local _profDrop = createSelector(tabConfig, "Saved Profiles", _listP(), _selProf, function(v)
				_selProf = v
			end)
			createInput(tabConfig, "Profile Name", "", "Enter profile name...", function(v)
				_newName = _ts(v or "")
			end)
			local function bL()
				_actLbl:Set("Active Profile: " .. _ts(av.activeProfile or "Default"))
				_profDrop:Refresh(_listP())
				_profDrop:Set(av.activeProfile or "Default")
				_pc(_0)
			end
			createButton(tabConfig, "Save Configuration", "SAVE", function()
				local nm = _newName:gsub("^%s*(.-)%s*$", "%1")
				if nm == "" then showNotification("Error", "Please enter a valid configuration name!", "error"); return end
				if nm:len() > 20 then showNotification("Error", "Configuration name is too long (max 20 chars)", "error"); return end
				av.profiles[nm] = serializeTable(u)
				av.activeProfile = nm
				_selProf = nm
				saveConfigs()
				bL()
				showNotification("Profile Saved", "Configuration '" .. (nm .. "' created and saved!"), "success")
			end)
			createButton(tabConfig, "Load Selected Profile", "LOAD", function()
				local nm = _selProf
				if nm and av.profiles[nm] then
					loadProfile(nm)
					bL()
					showNotification("Profile Loaded", "Configuration '" .. (nm .. "' successfully loaded!"), "success")
				end
			end)
			createButton(tabConfig, "Delete Selected Profile", "DELETE", function()
				local nm = _selProf
				if nm and nm ~= "Default" and av.profiles[nm] then
					av.profiles[nm] = nil
					if av.activeProfile == nm then loadProfile("Default") else saveConfigs() end
					_selProf = av.activeProfile
					bL()
					showNotification("Profile Deleted", "Configuration '" .. (nm .. "' has been removed."), "info")
				end
			end)
			bL()
			createSection(tabConfig, "Import / Export Configs", UI.AccentCyan)
			local _impJson = ""
			createInput(tabConfig, "Config JSON", "", "Paste config JSON here...", function(v)
				_impJson = _ts(v or "")
			end)
			createButton(tabConfig, "Import Config JSON", "IMPORT", function()
				local raw = _impJson
				if raw == "" then
					_pc(function()
						if getclipboard then raw = getclipboard()
						elseif Clipboard and Clipboard.get then raw = Clipboard.get() end
					end)
				end
				if not raw or raw == "" then showNotification("Import Config", "Paste a JSON config string first!", "warning"); return end
				local ok, dec = _pc(function() return game:GetService("HttpService"):JSONDecode(raw) end)
				if not ok or type(dec) ~= "table" then showNotification("Import Config", "Invalid JSON! Check the format.", "error"); return end
				local cnt = 0
				local ok2 = _pc(function() deserializeTable(u, au); deserializeTable(u, dec) end)
				if ok2 then for _ in _pr(dec) do cnt = cnt + 1 end end
				_pc(saveSettings)
				if v then _pc(v) end
				showNotification("Import Config", "Imported " .. cnt .. " settings successfully!", "success")
			end)
			createButton(tabConfig, "Export Config JSON to Clipboard", "EXPORT", function()
				local ok, enc = _pc(function() return game:GetService("HttpService"):JSONEncode(u) end)
				if ok and enc then
					_pc(function()
						if setclipboard then setclipboard(enc)
						elseif Clipboard and Clipboard.set then Clipboard.set(enc) end
					end)
					showNotification("Export Config", "Config JSON copied to clipboard!", "success")
				else
					showNotification("Export Config", "Failed to encode settings!", "error")
				end
			end)
			createSection(tabConfig, "Settings & Overlay", UI.AccentCyan)
			controlRegistry.ShowToggleNotifications = createToggle(
				tabConfig,
				"Show Toggle Notifications",
				u.ShowToggleNotifications,
				function(_0)
					u.ShowToggleNotifications = _0
					_pc(saveSettings)
				end,
				UI.AccentCyan
			)
			createToggle(tabConfig, "Show On-Screen Active Features Overlay", u.ShowActiveFeatures == _T, function(on)
				u.ShowActiveFeatures = on
				_pc(saveSettings)
				if _G.VD_UpdateActiveFeaturesOverlay then _pc(_G.VD_UpdateActiveFeaturesOverlay) end
			end)
			createSection(tabConfig, "Maintenance & Exit", UI.Danger)
			createButton(tabConfig, "Reset to Default Settings", "RESET", function()
				deserializeTable(u, au)
				saveSettings()
				if v then _pc(v) end
				showNotification("Reset Complete", "All settings have been reset to factory defaults!", "success")
			end)
			local cf = _F
			createButton(tabConfig, "Unload Script & Destroy UI", "UNLOAD", function()
				if cf then return end
				cf = _T
				_pc(doCleanup)
				_pc(function() CTX.KatalystUI():Unload() end)
			end)
			_G.VD_RefreshProfileList = bL
		end
		tabCommunity = nil
		local bB = {
			Generator = _cr(0, 210, 255),
			Hook = _cr(255, 150, 0),
			Pallet = _cr(200, 160, 80),
			Vault = _cr(180, 180, 180),
			Gate = _cr(255, 255, 0),
		}
		local bC = {}
		function teleportToInstance(_0)
			if
				not localPlayer
				or not localPlayer.Character
				or not localPlayer.Character:FindFirstChild("HumanoidRootPart")
			then
				return
			end
			local _1
			if _0:IsA("Model") then
				_1 = _0.PrimaryPart or _0:FindFirstChildWhichIsA("BasePart")
			elseif _0:IsA("BasePart") then
				_1 = _0
			end
			if _1 then
				if _G.VD_StopAllInteractions then
					_pc(_G.VD_StopAllInteractions)
					_tkw(0.15)
				end
				localPlayer.Character.HumanoidRootPart.CFrame = _1.CFrame + _vn(0, 4, 0)
			end
		end
		function clearTPRows()
			for _0, _1 in _pr(bC) do
				if _1.row then
					_1.row:Destroy()
				end
				bC[_0] = nil
			end
		end
		function createTPRow(_0)
			if not f then
				return
			end
			local _1 = _0.instance
			local _2 = bB[_0.label] or _cr(200, 200, 200)
			local _3 = _iw("TextButton")
			_3.Size = _un(1, 0, 0, 26)
			_3.BackgroundColor3 = UI.Card
			_3.BorderSizePixel = 0
			_3.Text = ""
			_3.AutoButtonColor = _F
			_3.Parent = f
			local _4 = _iw("UICorner")
			_4.CornerRadius = UDim.new(0, 5)
			_4.Parent = _3
			local _5 = _iw("Frame")
			_5.Size = _un(0, 3, 1, -6)
			_5.Position = _un(0, 4, 0, 3)
			_5.BackgroundColor3 = _2
			_5.BorderSizePixel = 0
			_5.Parent = _3;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, 1.5)
			local _6 = _iw("TextLabel")
			_6.Size = _un(1, -16, 1, 0)
			_6.Position = _un(0, 12, 0, 0)
			_6.BackgroundTransparency = 1
			_6.Text = _sf("%s  [%dm]", _0.label, _0.dist)
			_6.TextColor3 = _2
			_6.Font = Enum.Font.GothamBold
			_6.TextSize = 11
			_6.TextXAlignment = Enum.TextXAlignment.Left
			_6.Parent = _3
			_3.MouseEnter:Connect(function()
				(TweenService:Create(_3, _tw(0.1), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			_3.MouseLeave:Connect(function()
				(TweenService:Create(_3, _tw(0.1), { BackgroundColor3 = UI.Card })):Play()
			end)
			_3.MouseButton1Click:Connect(function()
				if _1 and _1.Parent then
					teleportToInstance(_1)
				end
			end)
			bC[_1] = { row = _3, label = _6, typeLabel = _0.label }
		end
		function collectTPEntries()
			local _0 = {}
			if e == "All" or e == "Generator" then
				for _1, _2 in _ip(cachedGenerators) do
					if _2 and (_2.Parent and not isGeneratorCompleted(_2)) then
						_tin(_0, { instance = _2, label = "Generator" })
					end
				end
			end
			if e == "All" or e == "Hook" then
				for _1, _2 in _ip(cachedHooks) do
					if _2 and _2.Parent then
						_tin(_0, { instance = _2, label = "Hook" })
					end
				end
			end
			if e == "All" or e == "Pallet" then
				for _1, _2 in _ip(cachedPallets) do
					if _2 and _2.Parent then
						_tin(_0, { instance = _2, label = "Pallet" })
					end
				end
			end
			if e == "All" or e == "Vault" then
				for _1, _2 in _ip(cachedVaults) do
					if _2 and _2.Parent then
						_tin(_0, { instance = _2, label = "Vault" })
					end
				end
			end
			if e == "All" or e == "Gate" then
				for _1, _2 in _ip(cachedGates) do
					if _2 and _2.Parent then
						_tin(_0, { instance = _2, label = "Gate" })
					end
				end
			end
			for _0, _1 in _ip(_0) do
				_1.dist = getDistance(_1.instance)
			end
			table.sort(_0, function(_0, _1)
				return _0.dist < _1.dist
			end)
			return _0
		end
		refreshTPMenu = function()
			local _0 = collectTPEntries()
			clearTPRows()
			if #_0 == 0 then
				if g then
					g.Visible = _T
				end
				return
			end
			if g then
				g.Visible = _F
			end
			for _0, _1 in _ip(_0) do
				createTPRow(_1)
			end
		end
		function updateTPMenuDistances()
			for _0, _1 in _pr(bC) do
				if not _0.Parent then
					if _1.row then
						_1.row:Destroy()
					end
					bC[_0] = nil
				else
					local _2 = getDistance(_0)
					local _3 = _sf("%s  [%dm]", _1.typeLabel, _2)
					if _1.label.Text ~= _3 then
						_1.label.Text = _3
					end
				end
			end
		end
		function makeDraggable(_0, _1)
			local _2, _3, _4, _5
			local function _6(_1)
				local _2 = _1.Position - _4
				_0.Position = _un(_5.X.Scale, _5.X.Offset + _2.X, _5.Y.Scale, _5.Y.Offset + _2.Y)
			end
			_1.InputBegan:Connect(function(_1)
				if
					_1.UserInputType == Enum.UserInputType.MouseButton1
					or _1.UserInputType == Enum.UserInputType.Touch
				then
					_2 = _T
					_4 = _1.Position
					_5 = _0.Position
					_1.Changed:Connect(function()
						if _1.UserInputState == Enum.UserInputState.End then
							_2 = _F
						end
					end)
				end
			end)
			_1.InputChanged:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseMovement
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					_3 = _0
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_0)
				if _0 == _3 and _2 then
					_6(_0)
				end
			end))
		end
		makeDraggable(mainFrame, titleBar)
		function makeResizable(_0, _1)
			local _2 = _F
			local _3 = nil
			local _4 = nil
			local _5 = nil
			_1.InputBegan:Connect(function(_1)
				if
					_1.UserInputType == Enum.UserInputType.MouseButton1
					or _1.UserInputType == Enum.UserInputType.Touch
				then
					_2 = _T
					_3 = _1.Position
					_4 = _0.Size
					_1.Changed:Connect(function()
						if _1.UserInputState == Enum.UserInputState.End then
							_2 = _F
						end
					end)
				end
			end)
			_1.InputChanged:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.MouseMovement
					or _0.UserInputType == Enum.UserInputType.Touch
				then
					_5 = _0
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_1)
				if _1 == _5 and _2 then
					local _2 = _1.Position - _3
					local _5 = _mc(_4.X.Offset + _2.X, 420, 1000)
					local _6 = _mc(_4.Y.Offset + _2.Y, 260, 800)
					_0.Size = _un(0, _5, 0, _6)
					UI.MainW = _5
					UI.MainH = _6
				end
			end))
		end
		local bD = _iw("TextButton")
		bD.Name = "ResizeHandle"
		bD.AnchorPoint = _v2(1, 1)
		bD.Size = _un(0, 115, 0, 22)
		bD.Position = _un(1, -10, 1, -10)
		bD.BackgroundColor3 = UI.Elevated
		bD.BackgroundTransparency = 0.3
		bD.Text = "\226\164\161 Drag to Resize"
		bD.TextColor3 = UI.TextSub
		bD.Font = Enum.Font.GothamBold
		bD.TextSize = 10
		bD.AutoButtonColor = _F
		bD.Active = _T
		bD.ZIndex = 100
		bD.Parent = mainFrame
		local bE = _iw("UICorner", bD)
		bE.CornerRadius = UDim.new(0, 6)
		local bF = _iw("UIStroke", bD)
		bF.Color = UI.Stroke
		bF.Thickness = 1.2
		bD.MouseEnter:Connect(function()
			(TweenService:Create(
				bD,
				_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Size = _un(0, 121, 0, 24), BackgroundColor3 = UI.HoverCard, BackgroundTransparency = 0.2, TextColor3 = UI.Text }
			)):Play();
			(TweenService:Create(bF, _tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Thickness = 1.4 })):Play()
		end)
		bD.MouseLeave:Connect(function()
			(TweenService:Create(
				bD,
				_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Size = _un(0, 115, 0, 22), BackgroundColor3 = UI.Elevated, BackgroundTransparency = 0.3, TextColor3 = UI.TextSub }
			)):Play();
			(TweenService:Create(bF, _tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Thickness = 1.2 })):Play()
		end)
		makeResizable(mainFrame, bD)
		local bG = _F
		minBtn.MouseButton1Click:Connect(function()
			_pc(toggleUI)
			showNotification("UI Closed", "Press 'K' or ur custom keybind to reopen (or the button on mobile)", "info")
		end)
		function doCleanup()
			activeLoop = _F
			_pc(function()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				if _0 then
					local _1 = {}
					local _2 = {}
					for _0, _3 in _ip(_0:GetDescendants()) do
						if _3:IsA("GuiObject") and _3.Name:find("^Survivor%d+$") then
							local _0 = _3.Parent
							if _0 and not _2[_0] then
								_2[_0] = _T
								_tin(_1, _0)
							end
						end
					end
					for _0, _1 in _ip(_1) do
						if _1:GetAttribute("OrigVisible") ~= nil then
							_1.Visible = _1:GetAttribute("OrigVisible")
							_1:SetAttribute("OrigVisible", nil)
						end
						for _0, _1 in _ip(_1:GetChildren()) do
							if _1:IsA("GuiObject") and _1.Name:find("^Survivor%d+$") then
								if _1:GetAttribute("OrigVisible") ~= nil then
									_1.Visible = _1:GetAttribute("OrigVisible")
									_1:SetAttribute("OrigVisible", nil)
								end
							end
						end
						_1:SetAttribute("CachedOverlayPos", nil)
						_1:SetAttribute("CachedOverlaySize", nil)
						local _2 = _1:FindFirstChild("KatalystVDOverlay")
						if _2 then
							_2:Destroy()
						end
					end
				end
			end)
			_pc(function()
				if y then
					y:Destroy()
					y = nil
				end
			end)
			_pc(function()
				if currentEmoteTrack then
					currentEmoteTrack:Stop()
					currentEmoteTrack = nil
				end
				if currentEmoteSound then
					currentEmoteSound:Stop()
					currentEmoteSound:Destroy()
					currentEmoteSound = nil
				end
			end)
			_pc(function()
				if a8 then
					a8()
				end
			end)
			cleanupAll()
			for _0, _1 in _ip(scriptConnections) do
				_pc(function()
					_1:Disconnect()
				end)
			end
			scriptConnections = {}
			if Q then
				_pc(function()
					Q:Disconnect()
				end)
				Q = nil
			end
			if S then
				_pc(function()
					S:Disconnect()
				end)
				S = nil
			end
			if T then
				_pc(function()
					T:Disconnect()
				end)
				T = nil
			end
			if _G.HeartbeatConnection then
				_pc(function()
					_G.HeartbeatConnection:Disconnect()
				end)
			end
			_pc(function()
				RunService:UnbindFromRenderStep("KAT_Aimbot")
			end)
			_pc(function()
				RunService:UnbindFromRenderStep("KAT_CameraStretch")
			end)
			ae = nil
			_pc(function()
				if ay then
					for _0, _1 in _pr(ay) do
						if _0 and _0.Parent then
							aw(_0, "speedboost", _1)
						end
					end
					table.clear(ay)
				end
				if aA then
					for _0, _1 in _pr(aA) do
						_pc(function()
							_1:Disconnect()
						end)
					end
					table.clear(aA)
				end
				if az then
					table.clear(az)
				end
			end)
			_pc(function()
				local _0 = localPlayer.Name
				local _1 = {}
				if localPlayer.Character then
					_tin(_1, localPlayer.Character)
				end
				local _2 = workspace:FindFirstChild(_0)
				if _2 and (_2:IsA("Model") and not _tfd(_1, _2)) then
					_tin(_1, _2)
				end
				local _3 = { "climb_obsessing", "climb_collisoning", "climb_collisioning", "climb_colliding" }
				for _2, _3 in _ip(_3) do
					local _4 = workspace:FindFirstChild(_3)
					if _4 then
						local _2 = _4:FindFirstChild(_0)
						if _2 and (_2:IsA("Model") and not _tfd(_1, _2)) then
							_tin(_1, _2)
						end
					end
				end
				for _0, _1 in _ip(_1) do
					_pc(function()
						_1:SetAttribute("Flowstate", nil)
					end)
				end
				_pc(function()
					localPlayer:SetAttribute("Flowstate", nil)
				end)
			end)
			_pc(function()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				local _1 = _0 and _0:FindFirstChild("KAT_MobileHUD")
				if _1 then
					_1:Destroy()
				end
				if originalCameraSettings and originalCameraSettings.CameraMode then
					localPlayer.CameraMode = originalCameraSettings.CameraMode
				end
				local _2 = localPlayer.Character
				local _3 = _2 and _2:FindFirstChildOfClass("Humanoid")
				if _3 then
					_3.AutoRotate = _T
				end
			end)
			_pc(function()
				local _0 = game:GetService("Lighting")
				if defaultLightingSettings then
					_0.Brightness = defaultLightingSettings.Brightness
					_0.ClockTime = defaultLightingSettings.ClockTime
					_0.Ambient = defaultLightingSettings.Ambient
					_0.OutdoorAmbient = defaultLightingSettings.OutdoorAmbient
					_0.GlobalShadows = defaultLightingSettings.GlobalShadows
					_0.FogStart = defaultLightingSettings.FogStart
					_0.FogEnd = defaultLightingSettings.FogEnd
				end
				for _0, _1 in _pr(cachedAtmospheres) do
					if _0 and _0.Parent then
						_pc(function()
							_0.Density = _1.Density
							_0.Haze = _1.Haze
						end)
					end
				end
				table.clear(cachedAtmospheres)
				for _0, _1 in _pr(cachedDoFs) do
					if _0 and _0.Parent then
						_pc(function()
							_0.Enabled = _1
						end)
					end
				end
				table.clear(cachedDoFs)
			end)
			_pc(function()
				if ac then
					ac:Destroy()
					ac = nil
				end
			end)
			_pc(function()
				if Y then
					Y:Destroy()
					Y = nil
				end
			end)
			_pc(function()
				if aa then
					aa:Destroy()
					aa = nil
				end
			end)
			_pc(function()
				local _0 = { guiParent, billboardParent }
				for _0, _1 in _ip(_0) do
					if _1 then
						local _0 = _1:FindFirstChild("KAT_MobileHUD")
						if _0 then
							_pc(function()
								_0:Destroy()
							end)
						end
						local _2 = _1:FindFirstChild("KAT_MobileAimbotGui")
						if _2 then
							_pc(function()
								_2:Destroy()
							end)
						end
					end
				end
				for _0, _1 in _pr(mobileFloatingButtons) do
					_pc(function()
						_1:Destroy()
					end)
				end
				table.clear(mobileFloatingButtons)
				local _1 = localPlayer:FindFirstChildOfClass("PlayerGui")
				if _1 then
					local _0 = _1:FindFirstChild("KAT_FlowstateFloatingUI", _T)
					if _0 then
						_pc(function()
							_0:Destroy()
						end)
					end
					local _2 = nil
					local _3 = _1:FindFirstChild("SurvivorPerks")
					if _3 then
						_2 = _3:FindFirstChild("Perks")
						local _0 = _3:FindFirstChild("FlowstateCustomLabel")
						if _0 then
							_pc(function()
								_0:Destroy()
							end)
						end
					end
					if not _2 then
						local _0 = _1:FindFirstChild("Survivor")
						if _0 then
							_2 = _0:FindFirstChild("Perks")
						end
					end
					if not _2 then
						local _0 = _1:FindFirstChild("Survivor-mob")
						if _0 then
							_2 = _0:FindFirstChild("Perks") or _0:FindFirstChild("Controls")
						end
					end
					if _2 then
						local _0 = _2:FindFirstChild("FlowstateCustomSlot")
						if _0 then
							_pc(function()
								_0:Destroy()
							end)
						end
						for _0, _1 in _ip(_2:GetChildren()) do
							if _1:IsA("Frame") or _1:IsA("GuiObject") then
								local _0 = _1:FindFirstChild("FlowstateCooldownLabel")
								if _0 then
									_pc(function()
										_0:Destroy()
									end)
								end
								if _1:GetAttribute("IsCustom") then
									_pc(function()
										_1:Destroy()
									end)
								end
							end
						end
					end
					local _4 = _1:FindFirstChild("SlotScreen")
					local _5 = _4 and _4:FindFirstChild("ItemFrame")
					local _6 = _5 and _5:FindFirstChild("ParryCooldownLabel")
					if _6 then
						_pc(function()
							_6:Destroy()
						end)
					end
					local _7 = _1:FindFirstChild("Survivor-mob")
					local _8 = _7 and _7:FindFirstChild("Controls")
					if _8 then
						local _0 = _8:FindFirstChild("ParryCooldownLabel")
						if _0 then
							_pc(function()
								_0:Destroy()
							end)
						end
						local _1 = _8:FindFirstChild("action")
						local _2 = _1 and _1:FindFirstChild("ParryCooldownLabel")
						if _2 then
							_pc(function()
								_2:Destroy()
							end)
						end
					end
				end
			end)
			_pc(function()
				(TweenService:Create(
					mainFrame,
					_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0), BackgroundTransparency = 1 }
				)):Play()
			end)
			_tks(function()
				_tkw(0.2)
				_pc(function()
					screenGui:Destroy()
				end)
			end)
		end
		_G.VD_Cleanup = doCleanup
		closeBtn.MouseButton1Click:Connect(function()
			doCleanup()
		end)
		if n then
			local _0 = _iw("TextButton")
			_0.Name = "MobileToggleButton"
			_0.Size = _un(0, 40, 0, 40)
			_0.Position = _un(0, 15, 0.45, 0)
			_0.BackgroundColor3 = UI.Bg
			_0.BackgroundTransparency = 0.2
			_0.Text = "6"
			_0.TextColor3 = UI.Accent
			_0.Font = Enum.Font.GothamBold
			_0.TextSize = 15
			_0.ZIndex = 999
			_0.Parent = screenGui;
			(_iw("UICorner", _0)).CornerRadius = UDim.new(0.5, 0)
			local _1 = _iw("UIStroke", _0)
			_1.Color = UI.Stroke
			_1.Thickness = 1.2
			local _2 = nil
			local _3 = nil
			local _4 = _F
			local _5 = nil
			_0.InputBegan:Connect(function(_1)
				if
					_1.UserInputType == Enum.UserInputType.Touch
					or _1.UserInputType == Enum.UserInputType.MouseButton1
				then
					_2 = _1.Position
					_3 = _0.Position
					_4 = _F
					local _6
					_6 = _1.Changed:Connect(function()
						if _1.UserInputState == Enum.UserInputState.End then
							_2 = nil
							_5 = nil
							if _6 then
								_6:Disconnect()
							end
							if not _4 then
								_pc(toggleUI)
							end
						end
					end)
				end
			end)
			_0.InputChanged:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.Touch
					or _0.UserInputType == Enum.UserInputType.MouseMovement
				then
					_5 = _0
				end
			end)
			registerConnection(UserInputService.InputChanged:Connect(function(_1)
				if _1 == _5 and _2 then
					local _5 = _1.Position - _2
					if _5.Magnitude > 5 then
						_4 = _T
					end
					_0.Position = _un(_3.X.Scale, _3.X.Offset + _5.X, _3.Y.Scale, _3.Y.Offset + _5.Y)
				end
			end))
			_0.MouseButton1Click:Connect(function()
				if not _4 then
					_pc(toggleUI)
				end
			end)
			_0.TouchTap:Connect(function()
				if not _4 then
					_pc(toggleUI)
				end
			end)
			_0.Activated:Connect(function()
				if not _4 then
					_pc(toggleUI)
				end
			end)
		end
		function patchMobileControls()
			if not n then
				return
			end
			local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
			if not _0 then
				return
			end
			local _1 = nil
			for _0, _2 in _ip(_0:GetDescendants()) do
				if _2.Name == "Controls" and _2:IsA("Frame") then
					_1 = _2
					break
				end
			end
			if not _1 then
				return
			end
			local _2 = _1:FindFirstAncestorOfClass("ScreenGui")
			if _2 then
				_pc(function()
					_2.DisplayOrder = 20
					_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				end)
				_1.ZIndex = 1000
				for _0, _1 in _ip(_1:GetDescendants()) do
					if _1:IsA("GuiButton") then
						_1.Active = _T
						_1.Selectable = _T
						_1.ZIndex = 1001
					end
					if _1:IsA("Frame") and _1.BackgroundTransparency == 1 then
						_1.Active = _F
					end
				end
			end
			if screenGui then
				screenGui.DisplayOrder = 99999
			end
			local _3 = _0:FindFirstChild("KAT_MobileAimbotGui")
			if _3 then
				_3.DisplayOrder = 99998
			end
			local _4 = _0:FindFirstChild("KAT_MobileHUD")
			if _4 then
				_4.DisplayOrder = 99997
			end
		end
		_tks(function()
			scanMapObjects()
			refreshTPMenu()
			local _0 = getMapName()
			local _1, _2, _3, _4, _5 = 0, 0, 0, 0, 0
			local _6 = _F
			while activeLoop do
				_pc(function()
					if isSpectating() then
						if not _6 then
							cleanupAll()
							_6 = _T
						end
						_tkw(0.5)
						return
					end
					_6 = _F
					_1 = _1 + 0.1
					if _1 >= 2 then
						local _2 = getMapName()
						local _3 = (_2 ~= "Unknown Map")
						local _4 = 0
						for _0, _1 in _ip(cachedGenerators) do
							if _1 and (_1.Parent and _1:IsDescendantOf(workspace)) then
								_4 = _4 + 1
							end
						end
						local _5 = (_4 == 0)
						if _2 ~= _0 or (_3 and _5) then
							_0 = _2
							scanMapObjects()
							refreshTPMenu()
						end
						_1 = 0
					end
					_4 = _4 + 0.1
					if _4 >= 2 then
						_pc(updateSCPCache)
						_4 = 0
					end
					_2 = _2 + 0.1
					if _2 >= 1 then
						updateTPMenuDistances()
						_2 = 0
					end
					_3 = _3 + 0.1
					if _3 >= 0.35 then
						applyLocalPlayerModifiers()
						_3 = 0
					end
					_5 = (_5 + 1) % #aP
					local _7 = aP[_5 + 1]
					updateMapESP(_7.typeKey, _7.cached())
					_pc(manageHighlights)
					if u.Minimap.Enabled then
						_pc(function()
							ah.Visible = _T
							local _0 = workspace.CurrentCamera
							local _1 = _0.CFrame
							local _2 = I and I.Position
								or (
									localPlayer.Character
									and (
										localPlayer.Character:FindFirstChild("HumanoidRootPart")
										and localPlayer.Character.HumanoidRootPart.Position
									)
								)
							if not _2 then
								return
							end
							local _3 = 130
							local _4 = 5
							local _5 = 130
							local _6 = _5 / 2
							local _7 = (_vn(_1.LookVector.X, 0, _1.LookVector.Z)).Unit
							local _8 = (_vn(_1.RightVector.X, 0, _1.RightVector.Z)).Unit
							for _0, _1 in _ip(ah:GetChildren()) do
								if _1.Name == "RadarDot" then
									_1.Visible = _F
								end
							end
							local function _9()
								for _0, _1 in _ip(ah:GetChildren()) do
									if _1.Name == "RadarDot" and not _1.Visible then
										return _1
									end
								end
								local _0 = _iw("Frame")
								_0.Name = "RadarDot"
								_0.Size = _un(0, _4, 0, _4)
								_0.AnchorPoint = _v2(0.5, 0.5)
								_0.BorderSizePixel = 0
								_0.ZIndex = 8
								_0.Parent = ah;
								(_iw("UICorner", _0)).CornerRadius = UDim.new(1, 0)
								return _0
							end
							local function _10(_0, _1)
								local _5 = _0 - _2
								local _10 = _5:Dot(_8)
								local bH = _5:Dot(_7)
								local bI = _6 / _3
								local bJ = _6 + _10 * bI
								local bK = _6 - bH * bI
								local bL = _6 - _4
								if ((_v2(bJ, bK) - _v2(_6, _6))).Magnitude > bL then
									return
								end
								local bM = _9()
								bM.Position = _un(0, bJ, 0, bK)
								bM.BackgroundColor3 = _1
								bM.Visible = _T
							end
							for _0, _1 in _ip(Players:GetPlayers()) do
								if _1 == localPlayer then
									continue
								end
								local _2 = _1.Character
								local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
								if not _3 then
									continue
								end
								local _4 = _1.Team
								local _5 = _4 and _4.Name == "Killer"
								local _6 = _5 and _cr(255, 70, 70) or _cr(80, 255, 130)
								_10(_3.Position, _6)
							end
							for _0, _1 in _ip(cachedGenerators) do
								if not _1 or not _1.Parent then
									continue
								end
								if isGeneratorCompleted(_1) then
									continue
								end
								local _2 = _1.PrimaryPart or _1:FindFirstChildWhichIsA("BasePart")
								if _2 then
									_10(_2.Position, _cr(0, 200, 255))
								end
							end
							for _0, _1 in _ip(cachedHooks) do
								if not _1 or not _1.Parent then
									continue
								end
								local _2 = _1:IsA("BasePart") and _1.Position or nil
								if _2 then
									_10(_2, _cr(255, 150, 0))
								end
							end
							for _0, _1 in _ip(cachedPallets) do
								if not _1 or not _1.Parent then
									continue
								end
								local _2 = _1.PrimaryPart or _1:FindFirstChildWhichIsA("BasePart")
								if _2 then
									_10(_2.Position, _cr(180, 130, 70))
								end
							end
						end)
					else
						if ah.Visible then
							ah.Visible = _F
						end
					end
				end)
				_tkw(0.1)
			end
		end)
		local bH = {}
		local bI = _F
		registerConnection(RunService.RenderStepped:Connect(function()
			if not activeLoop then
				return
			end
			local _0 = localPlayer.Character
			I = _0 and _0:FindFirstChild("HumanoidRootPart")
			_pc(function()
				if _0 then
					local _1 = _0:GetAttribute("Knocked") == _T or localPlayer:GetAttribute("Knocked") == _T
					if not _1 and ax then
						_1 = ax(_0, "Knocked") == _T
					end
					if _1 and not bI then
						if _G.VD_StopAllInteractions then
							_pc(_G.VD_StopAllInteractions)
						end
					end
					bI = _1
				end
			end)
			_pc(updatePlayersESP)
		end))
		bi = function(_0)
			local _1 = _0 or localPlayer.Character
			if _1 then
				local _0 = _1:FindFirstChild("RainbowHighlight")
				if _0 then
					_pc(function()
						_0:Destroy()
					end)
				end
			end
			for _0, _1 in _pr(bf) do
				_pc(function()
					if _0 and _0.Parent then
						_0.Color = _1.Color
						_0.Material = _1.Material
						_0.Transparency = _1.Transparency
					end
				end)
			end
			bf = {}
			table.clear(bg)
			bh = nil
		end
		registerConnection(localPlayer.CharacterAdded:Connect(function(_0)
			_pc(scanMapObjects)
			bf = {}
			table.clear(bg)
			bh = nil
		end))
		local bJ = 0
		local bK = _F
		local bL = 0
		local bM = 1
		local bN = 0
		registerConnection(RunService.RenderStepped:Connect(function(_1)
			if not activeLoop then
				return
			end
			_pc(function()
				local _0 = workspace.CurrentCamera
				if _0 and (u.FOV and type(u.FOV) == "number") then
					if _0.FieldOfView ~= u.FOV then
						_0.FieldOfView = u.FOV
					end
				end
			end)
			debug.profilebegin("Helper_RenderStepped_Main")
			if u.RainbowCharacter then
				_pc(function()
					local _0 = localPlayer.Character
					if _0 then
						local _1 = (tick() % 4) / 4
						local _2 = _C3.fromHSV(_1, 1, 1)
						if u.RainbowCharacterMode == "Highlight" then
							if next(bf) then
								for _0, _1 in _pr(bf) do
									_pc(function()
										if _0 and _0.Parent then
											_0.Color = _1.Color
											_0.Material = _1.Material
											_0.Transparency = _1.Transparency
										end
									end)
								end
								bf = {}
							end
							local _1 = _0:FindFirstChild("RainbowHighlight")
							if not _1 then
								_1 = _iw("Highlight")
								_1.Name = "RainbowHighlight"
								_1.FillTransparency = 0.4
								_1.OutlineTransparency = 0
								_1.Parent = _0
							end
							_1.FillColor = _2
							_1.OutlineColor = _2
							_1.Enabled = _T
						else
							local _1 = _0:FindFirstChild("RainbowHighlight")
							if _1 then
								_pc(function()
									_1:Destroy()
								end)
							end
							if bh ~= _0 then
								bh = _0
								table.clear(bg)
								for _0, _1 in _ip(_0:GetChildren()) do
									if _1:IsA("BasePart") and _1.Name ~= "HumanoidRootPart" then
										_tin(bg, _1)
									end
								end
							end
							for _0, _1 in _ip(bg) do
								if _1 and _1.Parent then
									if not bf[_1] then
										bf[_1] =
											{ Color = _1.Color, Material = _1.Material, Transparency = _1.Transparency }
									end
									_1.Color = _2
									if u.RainbowCharacterMode == "ForceField" then
										_1.Material = Enum.Material.ForceField
									else
										_1.Material = bf[_1].Material
									end
								end
							end
						end
					end
				end)
			end
			if u.NoclipVaultsPallets and (p() and (_0 and _0.NoclipVaultsPallets)) then
				_pc(function()
					for _0, _1 in _ip(cachedVaults) do
						if _1 and (_1.Parent and not J[_1]) then
							J[_1] = {}
							for _0, _2 in _ip(_1:GetDescendants()) do
								if _2:IsA("BasePart") then
									local _0 = _2.Name:lower()
									if
										_0 == "inviswall"
										or _0 == "bottom"
										or _0:find("vault")
										or _0 == "glass"
										or _0 == "pane"
									then
										if bH[_2] == nil then
											bH[_2] = _2.CanCollide
										end
										_2.CanCollide = _F
										_tin(J[_1], _2)
									end
								end
							end
						end
					end
					for _0, _1 in _ip(cachedPallets) do
						if _1 and (_1.Parent and not J[_1]) then
							J[_1] = {}
							for _0, _2 in _ip(_1:GetDescendants()) do
								if _2:IsA("BasePart") then
									if bH[_2] == nil then
										bH[_2] = _2.CanCollide
									end
									_2.CanCollide = _F
									_tin(J[_1], _2)
								end
							end
						end
					end
				end)
			else
				if next(bH) ~= nil then
					_pc(function()
						for _0, _1 in _pr(bH) do
							if _0 and _0.Parent then
								_0.CanCollide = _1
							end
						end
					end)
					bH = {}
					J = {}
				end
			end
			if u.AutoMoonwalk then
				_pc(function()
					debug.profilebegin("Helper_AutoMoonwalk")
					local _2 = localPlayer.Character
					local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
					local _4 = _2 and _2:FindFirstChildOfClass("Humanoid")
					if _3 and (_4 and l) then
						local _2 = bK
						local _5 = tick()
						if _5 - bJ >= 0.1 then
							bJ = _5
							_2 = _F
							if u.MoonwalkDisableOnVault then
								if cachedVaults then
									for _0, _1 in _ip(cachedVaults) do
										if _1 and _1.Parent then
											local _0 = K[_1]
											if _0 == nil then
												_0 = _1:IsA("BasePart") and _1
													or (_1.PrimaryPart or _1:FindFirstChildWhichIsA("BasePart") or _F)
												K[_1] = _0
											end
											if _0 then
												local _1 = ((_0.Position - _3.Position)).Magnitude
												if _1 <= 20 then
													_2 = _T
													break
												end
											end
										end
									end
								end
								if not _2 and cachedPallets then
									for _0, _1 in _ip(cachedPallets) do
										if _1 and _1.Parent then
											local _0 = K[_1]
											if _0 == nil then
												local _2 = _1:FindFirstChild("HumanoidRootPart")
												if
													_2
													and (
														_2:FindFirstChild("inviswall") or _2:FindFirstChild(
															"inviswall1"
														)
													)
												then
													_0 = _1.PrimaryPart
														or _2
														or _1:FindFirstChildWhichIsA("BasePart")
														or _F
												else
													_0 = _F
												end
												K[_1] = _0
											end
											if _0 then
												local _1 = ((_0.Position - _3.Position)).Magnitude
												if _1 <= 18 then
													_2 = _T
													break
												end
											end
										end
									end
								end
							end
							bK = _2
						end
						if not _2 then
							_4.AutoRotate = _F
							local _2
							if
								u.MoonwalkMovementBased
								and (p() and (_0 and (_0.MovementMoonwalk and _4.MoveDirection.Magnitude > 0.01)))
							then
								local _0 = _4.MoveDirection:Dot(l.CFrame.LookVector)
								local _1 = _4.MoveDirection:Dot(l.CFrame.RightVector)
								if _ma(_0) > _ma(_1) then
									_2 = math.atan2(_4.MoveDirection.X, _4.MoveDirection.Z)
								else
									local _0 = l.CFrame.LookVector
									_2 = math.atan2(_0.X, _0.Z)
								end
							else
								local _0 = l.CFrame.LookVector
								_2 = math.atan2(_0.X, _0.Z)
							end
							local _5 = 0
							if _4.MoveDirection.Magnitude > 0.01 then
								local _0 = u.MoonwalkSwaySpeed or 14
								local _1 = u.MoonwalkSwayAmplitude or 0.28
								local _2 = u.MoonwalkShaking or 0.05
								local _3 = math.sin(tick() * _0) * _1
								local _4 = (math.random() - 0.5) * _2
								_5 = _3 + _4
							end
							local _6, _7, _8 = _3.CFrame:ToOrientation()
							local _9 = _2
							if u.ReverseMoonwalk then
								_9 = _9 + math.pi
							end
							local _10 = ((_9 - _7) + math.pi) % (2 * math.pi) - math.pi
							local bO = _1 or 0.0166
							local bP = _mc(bO * 5.5, 0, 1)
							local bQ = _7 + _10 * bP
							local bR = 0
							if _4.MoveDirection.Magnitude > 0.01 then
								local _0 = u.MoonwalkSwaySpeed or 14
								local _1 = 1.2 / _0
								local _2 = tick()
								if _2 - bL >= _1 then
									bL = _2
									bM = -bM
								end
								local _3 = bM * (u.MoonwalkSwayAmplitude or 0.65)
								bN = bN + (_3 - bN) * _mc(bO * 18, 0, 1)
								local _4 = u.MoonwalkShaking or 0.05
								local _5 = (math.random() - 0.5) * _4
								bR = bN + _5
							else
								bN = 0
							end
							local bS = _ma(_10)
							local bT = _mc(1 - (bS / (math.pi / 2)), 0, 1)
							bR = bR * bT
							local bU = bQ + bR
							_3.CFrame = _cf(_3.Position) * _ca(0, bU, 0)
						else
							_4.AutoRotate = _T
						end
					end
					debug.profileend()
				end)
			end
			debug.profileend()
		end))
		local bO = 0
		local bP = 0
		local function bQ()
			local _0 = localPlayer.Team
			if _0 and _0.Name == "Killer" then
				return _F
			end
			if u.FlowstatePerk then
				return _T
			end
			local _1 = localPlayer.Character
			if _1 then
				if _1:GetAttribute("Flowstate") == _T or _1:FindFirstChild("Flowstate") ~= nil then
					return _T
				end
			end
			local _2 = localPlayer:FindFirstChildOfClass("PlayerGui")
			if _2 then
				local _0 = _2:FindFirstChild("SurvivorPerks")
				local _1 = _0 and _0:FindFirstChild("Perks")
				if _1 then
					for _0, _1 in _ip(_1:GetChildren()) do
						if _1:IsA("Frame") or _1:IsA("GuiObject") then
							local _0 = _1:FindFirstChild("Icon", _T) or _1:FindFirstChildOfClass("ImageLabel")
							if _0 and _0:IsA("ImageLabel") then
								if (_ts(_0.Image)):find("108420950668748") then
									return _T
								end
							end
						end
					end
				end
			end
			return _F
		end
		function triggerFastVaultCooldown()
			if not bQ() then
				return
			end
			if tick() < bO then
				return
			end
			bP = tick() + 0.5
			bO = tick() + (u.FlowstateCooldown or 15)
		end
		function watchLocalPlayerCharacter(_0)
			if not _0 then
				return
			end
			if Q then
				_pc(function()
					Q:Disconnect()
				end)
				Q = nil
			end
			if R then
				_pc(function()
					R:Disconnect()
				end)
				R = nil
			end
			if S then
				_pc(function()
					S:Disconnect()
				end)
				S = nil
			end
			if T then
				_pc(function()
					T:Disconnect()
				end)
				T = nil
			end
			local function _1(_0)
				if u.NoSkillChecks then
					local _1 = _0.Name:lower()
					if _1:find("skillcheck") then
						_pc(function()
							_0:Destroy()
						end)
					end
				end
			end
			_pc(function()
				for _0, _2 in _ip(_0:GetChildren()) do
					_1(_2)
				end
			end)
			T = _0.ChildAdded:Connect(_1)
			_tks(function()
				local _1 = _0:WaitForChild("Humanoid", 10)
				local _2 = _1 and _1:WaitForChild("Animator", 10)
				if _2 then
					R = _2.AnimationPlayed:Connect(function(_0)
						local _1 = ((_0.Name or "")):lower()
						local _2 = _0.Animation
						local _3 = _2 and _2.AnimationId or ""
						_3 = _tf(_3) == "string" and _3:lower() or ""
						if tick() - bj < 1 then
							local _2 = _1:find("pallet")
								or _1:find("pull")
								or _1:find("drop")
								or _1:find("interact")
								or _1:find("grab")
								or _3:find("pallet")
								or _3:find("pull")
								or _3:find("drop")
								or _3:find("interact")
								or _3:find("grab")
							if _2 then
								_pc(function()
									_0:Stop(0)
								end)
							end
						end
						local _4 = _1:find("walking") or _3:find("126081405469607")
						if _4 then
							return
						end
						local _5 = _1:find("running")
							or _1:find("finesse")
							or _3:find("83873880822918")
							or _3:find("136962284480779")
							or _1:find("fast")
						if _5 then
							triggerFastVaultCooldown()
						end
					end)
				end
			end)
		end
		_pc(function()
			watchLocalPlayerCharacter(localPlayer.Character)
		end)
		registerConnection(localPlayer.CharacterAdded:Connect(watchLocalPlayerCharacter))
		_pc(function()
			if _T then
				return
			end
			local _1 = nil
			local _2 = nil
			local function _3()
				local _0 = ReplicatedStorage:FindFirstChild("Remotes", _T) or ReplicatedStorage
				for _0, _3 in _ip(_0:GetDescendants()) do
					if _3:IsA("RemoteEvent") then
						local _0 = _3.Name:lower()
						if _0 == "fastvault" then
							_1 = _3
						elseif _0 == "vaultcompleteeventpart1" then
							_2 = _3
						end
					end
				end
			end
			_pc(_3)
			local _4 = {}
			local function _5()
				table.clear(_4)
				local _0 = workspace:FindFirstChild("Map") or workspace
				for _0, _1 in _ip(_0:GetDescendants()) do
					if (_1.Name == "VaultTrigger" or _1.Name == "VaultPoint") and _1:IsA("BasePart") then
						_tin(_4, _1)
					end
				end
			end
			_pc(_5)
			local _6 = workspace:FindFirstChild("Map")
			if _6 then
				registerConnection(_6.DescendantAdded:Connect(function(_0)
					if (_0.Name == "VaultTrigger" or _0.Name == "VaultPoint") and _0:IsA("BasePart") then
						_tin(_4, _0)
					end
				end))
			end
			local function _7(_0)
				local _1 = 9
				local _2 = nil
				for _3 = 1, #_4, 1 do
					local _5 = _4[_3]
					if _5 and _5.Parent then
						local _3 = ((_0 - _5.Position)).Magnitude
						if _3 < _1 then
							_1 = _3
							_2 = _5
						end
					end
				end
				return _2
			end
			local _8 = nil
			local function _9(_1)
				if not _1 then
					return
				end
				local _2 = _1:WaitForChild("Humanoid", 5)
				local _3 = _2 and _2:WaitForChild("Animator", 5)
				if _3 then
					local _1 = _iw("Animation")
					_1.AnimationId = "rbxassetid://83873880822918"
					_pc(function()
						_8 = _3:LoadAnimation(_1)
						_8.Priority = Enum.AnimationPriority.Action
					end)
					registerConnection(_3.AnimationPlayed:Connect(function(_1)
						if not (u.AlwaysFastVault and (p() and (_0 and _0.AlwaysFastVault))) then
							return
						end
						local _2 = (_ts(_1.Animation and _1.Animation.AnimationId or "")):lower()
						local _3 = ((_1.Name or "")):lower()
						if _2:find("126081405469607") or _3:find("walkingvault") then
							_pc(function()
								_1:Stop(0)
							end)
							if _8 then
								_pc(function()
									_8:Play(0.02)
								end)
							end
						end
					end))
				end
			end
			if localPlayer.Character then
				_pc(function()
					_9(localPlayer.Character)
				end)
			end
			registerConnection(localPlayer.CharacterAdded:Connect(_9))
			registerConnection(UserInputService.InputBegan:Connect(function(_1, _2)
				if _2 then
					return
				end
				if not (u.AlwaysFastVault and (p() and (_0 and _0.AlwaysFastVault))) then
					return
				end
				if _1.KeyCode == Enum.KeyCode.E or _1.KeyCode == Enum.KeyCode.Space then
					local _0 = localPlayer.Character
					local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
					if _1 then
						local _2 = _7(_1.Position)
						if _2 then
							local _3 = (_2.Position - _1.Position)
							local _4 = _vn(_3.X, 0, _3.Z)
							if _4.Magnitude > 0.05 then
								_4 = _4.Unit
							else
								local _0 = _1.CFrame.LookVector
								_4 = (_vn(_0.X, 0, _0.Z)).Unit
							end
							local _5 = _1.AssemblyLinearVelocity.Magnitude
							local _6 = _1.CFrame.LookVector:Dot(_4)
							local _7 = (_5 >= 13 and _6 >= 0.7)
							if not _7 then
								_pc(function()
									_0:SetAttribute("Sprinting", _T)
									_0:SetAttribute("IsRunning", _T)
								end)
								_1.CFrame = _cf(_1.Position, _1.Position + _4)
								_1.AssemblyLinearVelocity = _4 * 22
							end
						end
					end
				end
			end))
			if _tf(hookmetamethod) == "function" then
				local _3
				_3 = hookmetamethod(game, "__namecall", function(_4, ...)
					local _5 = getnamecallmethod()
					local _6 = { ... }
					if
						u.AlwaysFastVault
						and (
							p()
							and (
								_0
								and (
									_0.AlwaysFastVault
									and ((_5 == "FireServer" or _5 == "InvokeServer") and _tf(_4) == "Instance")
								)
							)
						)
					then
						if _4.Name == "VaultEvent" then
							if _6[2] == _F then
								_6[2] = _T
								local _0 = localPlayer.Character
								if _0 then
									_pc(function()
										_0:SetAttribute("Sprinting", _T)
										_0:SetAttribute("IsRunning", _T)
									end)
								end
								if _1 and _0 then
									_pc(function()
										_1:FireServer(_0)
									end)
								end
								if _2 then
									_pc(function()
										_2:FireServer()
									end)
								end
							end
							return _3(_4, unpack(_6))
						end
					end
					return _3(_4, ...)
				end)
			end
		end)
		_tks(function()
			local _0 = nil
			local _1 = {}
			while activeLoop do
				_pc(function()
					local _0 = localPlayer.Name
					local _1 = {}
					if localPlayer.Character then
						_tin(_1, localPlayer.Character)
					end
					local _2 = workspace:FindFirstChild(_0)
					if _2 and (_2:IsA("Model") and not _tfd(_1, _2)) then
						_tin(_1, _2)
					end
					local _3 = _F
					local _4 = { "climb_obsessing", "climb_collisoning", "climb_collisioning", "climb_colliding" }
					for _2, _4 in _ip(_4) do
						local _5 = workspace:FindFirstChild(_4)
						if _5 then
							local _2 = _5:FindFirstChild(_0)
							if _2 and _2:IsA("Model") then
								_3 = _T
								if not _tfd(_1, _2) then
									_tin(_1, _2)
								end
							end
						end
					end
					if _3 then
						triggerFastVaultCooldown()
					end
					local _5 = tick() < bO
					local _6 = tick() < bP
					local _7 = u.FlowstatePerk and (_6 or not _5)
					if localPlayer:GetAttribute("Flowstate") ~= _7 then
						localPlayer:SetAttribute("Flowstate", _7)
					end
					for _0, _1 in _ip(_1) do
						if _1:GetAttribute("Flowstate") ~= _7 then
							_1:SetAttribute("Flowstate", _7)
						end
					end
				end)
				_tkw(0.1)
			end
		end)
		_tks(function()
			while activeLoop do
				_pc(function()
					local _0 = localPlayer.Character
					if _0 and ax(_0, "IsStunned") == _T then
						aw(_0, "IsStunned", _F)
					end
				end)
				_tkw(0.1)
			end
		end)
		_tks(function()
			local function _0(_0)
				if _0.Name == "Blind" and _0:IsA("GuiObject") then
					if u.NoFlashlightBlind then
						_pc(function()
							_0.Visible = _F
							if _0:IsA("Frame") or _0:IsA("ImageLabel") then
								_0.BackgroundTransparency = 1
							end
						end)
					end
					registerConnection((_0:GetPropertyChangedSignal("Visible")):Connect(function()
						if u.NoFlashlightBlind then
							_pc(function()
								_0.Visible = _F
							end)
						end
					end))
					registerConnection((_0:GetPropertyChangedSignal("BackgroundTransparency")):Connect(function()
						if u.NoFlashlightBlind then
							_pc(function()
								if _0:IsA("Frame") or _0:IsA("ImageLabel") then
									_0.BackgroundTransparency = 1
								end
							end)
						end
					end))
				end
			end
			local _1 = localPlayer:WaitForChild("PlayerGui", 5)
			if _1 then
				for _1, _2 in _ip(_1:GetDescendants()) do
					_0(_2)
				end
				registerConnection(_1.DescendantAdded:Connect(function(_1)
					_0(_1)
				end))
			end
			while activeLoop do
				if u.NoFlashlightBlind and _1 then
					_pc(function()
						for _0, _1 in _ip(_1:GetDescendants()) do
							if _1.Name == "Blind" and _1:IsA("GuiObject") then
								if _1.Visible then
									_1.Visible = _F
								end
								if (_1:IsA("Frame") or _1:IsA("ImageLabel")) and _1.BackgroundTransparency ~= 1 then
									_1.BackgroundTransparency = 1
								end
							end
						end
					end)
				end
				_tkw(0.2)
			end
		end)
		_tks(function()
			while activeLoop do
				if u.InstantHeal then
					_pc(function()
						local _0 = localPlayer.Character
						local _1 = _0 and _0:FindFirstChildOfClass("Humanoid")
						local _2 = _F
						if _0 and _0:GetAttribute("Knocked") == _T then
							_2 = _T
						elseif localPlayer:GetAttribute("Knocked") == _T then
							_2 = _T
						end
						if _2 and _1 then
							_1.Health = _1.MaxHealth
							if not u.AutoFarmSurvivor and not u.AutoFarmAFKTotal then
								_pc(function()
									_0:SetAttribute("Knocked", _F)
								end)
								_pc(function()
									localPlayer:SetAttribute("Knocked", _F)
								end)
							end
							_pc(function()
								for _0, _1 in _ip(_0:GetDescendants()) do
									if _1:IsA("BasePart") and not _1.CanCollide then
										_1.CanCollide = _T
									end
								end
							end)
						end
					end)
				end
				_tkw(0.05)
			end
		end)
		do
			local _0 = 104
			local _1 = 114
			local function _2()
				local _2 = u.SkillCheckMode or "Perfect"
				if _2 == "Normal" then
					local _2 = math.random(125, 155)
					_0 = _2
					_1 = _2 + 10
				elseif _2 == "Perfect" then
					_0 = 104
					_1 = 114
				else
					local _2 = p() and _mc(u.PerfectHitRate or 100, 0, 100) or 50
					if math.random(1, 100) <= _2 then
						_0 = 104
						_1 = 114
					else
						local _2 = math.random(125, 155)
						_0 = _2
						_1 = _2 + 10
					end
				end
			end
			local _3 = {}
			local _4 = nil
			local function _5()
				for _0, _1 in _ip(Players:GetPlayers()) do
					local _2 = _1.Team
					local _3 = _F
					if _2 and _2.Name == "Killer" then
						_3 = _T
					elseif _1:GetAttribute("Role") == "Killer" or _1:GetAttribute("IsKiller") == _T then
						_3 = _T
					elseif (_1.Name:lower()):find("killer") then
						_3 = _T
					end
					if _3 and _1.Character then
						for _0, _1 in _ip(_1.Character:GetChildren()) do
							if _sfi(_1.Name, "King's Scourge") then
								return _T
							end
						end
					end
				end
				return _F
			end
			local function _6()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				local _2 = nil
				local _3 = math.huge
				for _0, _4 in _ip(cachedGenerators) do
					if _4 and (_4.Parent and not isGeneratorCompleted(_4)) then
						local _0 = _4:FindFirstChild("HumanoidRootPart")
							or _4:FindFirstChild("Engine")
							or _4:FindFirstChildOfClass("Part")
						if _0 then
							local _5 = ((_1.Position - _0.Position)).Magnitude
							if _5 < _3 then
								_3 = _5
								_2 = _4
							end
						end
					end
				end
				for _0, _4 in _pr(ActiveESP.Generators) do
					if _0 and (_0.Parent and not isGeneratorCompleted(_0)) then
						local _4 = _0:FindFirstChild("HumanoidRootPart")
							or _0:FindFirstChild("Engine")
							or _0:FindFirstChildOfClass("Part")
						if _4 then
							local _5 = ((_1.Position - _4.Position)).Magnitude
							if _5 < _3 then
								_3 = _5
								_2 = _0
							end
						end
					end
				end
				if _3 < 10 then
					return _2
				end
				return nil
			end
			local _7, _8, _9 = nil, nil, nil
			local _10 = nil
			local bR = nil
			local bS = nil
			local bT = nil
			local bU = _F
			local bV = 0
			local bW = _F
			local bX = nil
			local bY = nil
			local bZ = 0
			local b0 = _F
			local function b1()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				if not _0 then
					return nil
				end
				for _0, _1 in _ip(_0:GetChildren()) do
					if _1:IsA("ScreenGui") then
						local _0 = _1:FindFirstChild("Controls")
						if _0 then
							for _0, _1 in _ip(_0:GetChildren()) do
								local _2 = _1.Name:lower()
								if _2 == "action" or _2 == "interact" or _2 == "space" or _2 == "use" then
									return _1
								end
							end
						end
					end
				end
				return nil
			end
			local function b2()
				_tks(function()
					_pc(function()
						VirtualInputManager:SendKeyEvent(_T, Enum.KeyCode.Space, _F, game)
						_tkw(0.02)
						VirtualInputManager:SendKeyEvent(_F, Enum.KeyCode.Space, _F, game)
					end)
					_pc(function()
						local _0 = _10 or localPlayer:FindFirstChildOfClass("PlayerGui")
						local _1 = bR or (_0 and _0:FindFirstChild("SkillCheckPromptGui"))
						if _1 then
							local function _0(_1)
								for _1, _2 in _ip(_1:GetChildren()) do
									if _2:IsA("GuiButton") then
										if _tf(firesignal) == "function" then
											_pc(function()
												firesignal(_2.MouseButton1Click)
											end)
											_pc(function()
												firesignal(_2.Activated)
											end)
											_pc(function()
												firesignal(_2.MouseButton1Down)
											end)
										end
										_pc(function()
											local _0 = _2.AbsolutePosition.X + (_2.AbsoluteSize.X / 2)
											local _1 = _2.AbsolutePosition.Y + (_2.AbsoluteSize.Y / 2)
											VirtualInputManager:SendMouseButtonEvent(_0, _1, 0, _T, game, 1)
											_tkw(0.01)
											VirtualInputManager:SendMouseButtonEvent(_0, _1, 0, _F, game, 1)
										end)
									end
									_0(_2)
								end
							end
							_0(_1)
						end
						local _2 = b1()
						if _2 and _2:IsA("GuiButton") then
							if _tf(firesignal) == "function" then
								_pc(function()
									firesignal(_2.MouseButton1Click)
								end)
								_pc(function()
									firesignal(_2.Activated)
								end)
								_pc(function()
									firesignal(_2.MouseButton1Down)
								end)
							end
							_pc(function()
								local _0 = _2.AbsolutePosition.X + (_2.AbsoluteSize.X / 2)
								local _1 = _2.AbsolutePosition.Y + (_2.AbsoluteSize.Y / 2)
								VirtualInputManager:SendMouseButtonEvent(_0, _1, 0, _T, game, 1)
								_tkw(0.01)
								VirtualInputManager:SendMouseButtonEvent(_0, _1, 0, _F, game, 1)
							end)
						end
					end)
				end)
			end
			local function b3()
				if _7 and (_7.Parent and (_8 and (_8.Parent and (_9 and _9.Parent)))) then
					return _T
				end
				_7, _8, _9 = nil, nil, nil
				if not _10 or not _10.Parent then
					_10 = localPlayer:FindFirstChildOfClass("PlayerGui")
				end
				local _0 = _10
				if not _0 then
					return _F
				end
				if not bR or not bR.Parent or bR.Parent ~= _0 then
					bR = _0:FindFirstChild("SkillCheckPromptGui")
				end
				local _1 = bR
				if not _1 then
					return _F
				end
				_7 = _1:FindFirstChild("Check")
				if not _7 then
					return _F
				end
				_8 = _7:FindFirstChild("Line")
				_9 = _7:FindFirstChild("Goal")
				if _8 and _9 then
					bV = 0
					return _T
				end
				return _F
			end
			local function b4()
				if not _10 or not _10.Parent then
					_10 = localPlayer:FindFirstChildOfClass("PlayerGui")
				end
				local _0 = _10
				if not _0 then
					return _F
				end
				if not bR or not bR.Parent or bR.Parent ~= _0 then
					bR = _0:FindFirstChild("SkillCheckPromptGui")
				end
				local _1 = bR
				if not _1 or not _1:IsA("ScreenGui") or not _1.Enabled then
					return _F
				end
				local _2 = _1:FindFirstChild("Check")
				if not _2 or not _2.Visible then
					return _F
				end
				return _T
			end
			local b5 = localPlayer:FindFirstChildOfClass("PlayerGui")
			if b5 and _F then
				registerConnection(b5.ChildAdded:Connect(function(_0)
					if _0.Name == "SkillCheckPromptGui" then
						_tkw(0.1)
						b3()
					end
				end))
				registerConnection(b5.ChildRemoved:Connect(function(_0)
					if _0.Name == "SkillCheckPromptGui" then
						_7, _8, _9 = nil, nil, nil
					end
				end))
			end
			b3()
			_tks(function()
				while activeLoop and _F do
					if _4 and not u.InstantSkillCheck then
						local _0 = _4
						if not _0 or not _0.Parent then
							_3[_0] = _T
							_4 = nil
							u.InstantSkillCheck = _T
							if controlRegistry.InstantSkillCheck and controlRegistry.InstantSkillCheck.setValue then
								_pc(function()
									controlRegistry.InstantSkillCheck.setValue(_T)
								end)
							end
							_pc(saveSettings)
							showNotification(
								"Skill Check",
								"Generator completed! Instant Skill Check re-enabled.",
								"success"
							)
						else
							local _1 = getGeneratorProgress(_0)
							local _2 = _1 >= 100 or isGeneratorCompleted(_0)
							local _5 = localPlayer.Character
							local _6 = _5 and _5:FindFirstChild("HumanoidRootPart")
							local _7 = _F
							if _6 then
								local _1, _2 = _pc(function()
									return (_0:GetPivot()).Position
								end)
								if _1 then
									_7 = ((_2 - _6.Position)).Magnitude <= 15
								else
									local _1 = _0:FindFirstChildOfClass("BasePart")
									if _1 then
										_7 = ((_1.Position - _6.Position)).Magnitude <= 15
									end
								end
							end
							local _8 = not _7
							if _8 then
								_3[_0] = _T
								_4 = nil
								u.InstantSkillCheck = _T
								if controlRegistry.InstantSkillCheck and controlRegistry.InstantSkillCheck.setValue then
									_pc(function()
										controlRegistry.InstantSkillCheck.setValue(_T)
									end)
								end
								_pc(saveSettings)
								showNotification(
									"Skill Check",
									"Walked away from generator! Instant Skill Check re-enabled.",
									"success"
								)
							elseif _2 then
								local _1 = _0
								_3[_1] = _T
								_4 = nil
								_tks(function()
									_tkw(1)
									u.InstantSkillCheck = _T
									if
										controlRegistry.InstantSkillCheck and controlRegistry.InstantSkillCheck.setValue
									then
										_pc(function()
											controlRegistry.InstantSkillCheck.setValue(_T)
										end)
									end
									_pc(saveSettings)
									showNotification(
										"Skill Check",
										"Generator completed! Instant Skill Check re-enabled.",
										"success"
									)
								end)
							end
						end
					end
					_tkw(0.4)
				end
			end)
			registerConnection(RunService.RenderStepped:Connect(function()
				if not u.AutoSkillCheck or _T then
					bS = nil
					bT = nil
					bU = _F
					bW = _F
					bX = nil
					bY = nil
					bZ = 0
					b0 = _F
					return
				end
				if not b4() then
					_7, _8, _9 = nil, nil, nil
					bS = nil
					bT = nil
					bU = _F
					bW = _F
					bX = nil
					bY = nil
					bZ = 0
					b0 = _F
					return
				end
				if not _7 or not _8 or not _9 then
					b3()
					return
				end
				local _10 = _9.Rotation
				if bX ~= _10 then
					bX = _10
					bW = _F
					b0 = _F
					_2()
				end
				if u.InstantSkillCheck then
					if _5() then
						local _0 = _6()
						if _0 then
							local _1 = getGeneratorProgress(_0)
							if _3[_0] ~= _T then
								local _2 = _3[_0] or 0
								if _1 > _2 then
									_3[_0] = _1
								end
							end
							if _1 >= 85 and _3[_0] ~= _T then
								u.InstantSkillCheck = _F
								if controlRegistry.InstantSkillCheck and controlRegistry.InstantSkillCheck.setValue then
									_pc(function()
										controlRegistry.InstantSkillCheck.setValue(_F)
									end)
								end
								_pc(saveSettings)
								_4 = _0
								showNotification(
									"Skill Check",
									"King's Scourge & Progress >= 85%! Disabled Instant Skill Check.",
									"warning"
								)
								return
							end
						end
					end
					if not bW and not b0 then
						bW = _T
						b0 = _T
						_tks(function()
							_tkw(0.1)
							if b4() and (_7 and (_8 and _9)) then
								local _2 = _9.Rotation % 360
								if _2 < 0 then
									_2 = _2 + 360
								end
								local _3 = (_2 + (_0 + _1) / 2) % 360
								local _4 = tick() + 0.25
								_tks(function()
									while tick() < _4 and (b4() and _8) do
										_8.Rotation = _3
										RunService.RenderStepped:Wait()
									end
								end)
								b2()
							end
						end)
					end
					return
				end
				if not bS then
					bS = tick()
					b0 = _F
					_2()
				end
				if tick() - bS < 0.1 then
					return
				end
				local b6 = _8.Rotation
				local b7 = b6 % 360
				local b8 = _9.Rotation % 360
				if b7 < 0 then
					b7 = b7 + 360
				end
				if b8 < 0 then
					b8 = b8 + 360
				end
				local b9 = (b8 + _0) % 360
				local b_ = (b8 + _1) % 360
				local ca
				if b9 > b_ then
					ca = (b7 >= b9 or b7 <= b_)
				else
					ca = (b7 >= b9 and b7 <= b_)
				end
				local cb = ca
				if bT then
					local _0 = bT % 360
					if _0 < 0 then
						_0 = _0 + 360
					end
					local _1 = b6 - bT
					if _1 < -180 then
						_1 = _1 + 360
					elseif _1 > 180 then
						_1 = _1 - 360
					end
					if _ma(_1) > 0.05 and _ma(_1) < 100 then
						bU = _T
						local _2 = _F
						if _1 > 0 then
							local _1 = (b9 - _0) % 360
							local _3 = (b9 - b7) % 360
							if _1 < 180 and _3 > 180 then
								_2 = _T
							end
						else
							local _1 = (_0 - b_) % 360
							local _3 = (b7 - b_) % 360
							if _1 < 180 and _3 > 180 then
								_2 = _T
							end
						end
						if _2 then
							cb = _T
						end
					end
				end
				bT = b6
				if not bU then
					return
				end
				if cb and not b0 then
					b0 = _T
					b2()
				end
			end))
		end
		function updateParryESP()
			local _0 = u.ParryRangeESP
			local _1 = localPlayer.Character
			local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
			if not u.MasterESP or not _0 or not _2 then
				if af then
					_pc(function()
						af:Destroy()
					end)
					af = nil
				end
				return
			end
			if not af or af.Parent == nil then
				af = _iw("CylinderHandleAdornment")
				af.Name = "KAT_ParryRangeESP"
				af.Height = 0.05
				af.Color3 = _cr(138, 87, 255)
				af.Transparency = 0.6
				af.AlwaysOnTop = _T
				af.ZIndex = 10
				af.CFrame = _cf(0, -3.1, 0) * _ca(_mr(90), 0, 0)
			end
			if af.Adornee ~= _2 then
				af.Adornee = _2
			end
			if af.Parent ~= _2 then
				af.Parent = _2
			end
			if not af.Visible then
				af.Visible = _T
			end
			local _3 = u.ParryRange or 12
			if af.Radius ~= _3 then
				af.Radius = _3
				af.InnerRadius = _3 - 0.2
			end
			local _4 = _F
			if M then
				local _0 = u.ParryRange or 16
				local _1 = M()
				for _1, _3 in _ip(_1) do
					local _5 = _3:FindFirstChild("HumanoidRootPart")
					if _5 then
						local _1 = ((_5.Position - _2.Position)).Magnitude
						if _1 <= _0 then
							_4 = _T
							break
						end
					end
				end
			end
			if _4 then
				af.Color3 = _cr(50, 255, 100)
			else
				af.Color3 = _cr(138, 87, 255)
			end
		end
		_tks(function()
			while activeLoop do
				_pc(updateParryESP)
				_tkw(0.5)
			end
		end)
		_tks(function()
			if _T then
				return
			end
			local _0 = nil
			local _1 = 0
			local _2 = {}
			local _3 = 0
			local _4 = _F
			local _5 = 0
			local _6 = _T
			local _7 = 0.05
			local _8 = _T
			local _9 = _F
			local _10 = _T
			local bR = _T
			local bS = _T
			local bT = _F
			local bU = _F
			registerConnection(localPlayer.CharacterAdded:Connect(function()
				_5 = 0
			end))
			local function bV()
				local function _0(_0, _2)
					if _0 == "ParryCooldown" or _0 == "ParryCD" or _0 == "ParryMissed" then
						if type(_2) == "number" then
							_5 = tick() + _2
						elseif (_0:lower()):find("miss") and (_2 == _T or _2 == 60) then
							_5 = _1 + 60
						end
					end
				end
				local _2 = localPlayer.AttributeChanged:Connect(_0)
				registerConnection(_2)
				local function _3(_2)
					if not _2 then
						return
					end
					local _3 = _2.AttributeChanged:Connect(_0)
					registerConnection(_3)
					local _4 = _2.ChildAdded:Connect(function(_0)
						if
							((_0.Name:lower()):find("cooldown") or (_0.Name:lower()):find("parry"))
							and (not _0:IsA("Tool") and (not _0:IsA("Model") and not (_0.Name:lower()):find("dagger")))
						then
							_tkw(0.01)
							local _2 = nil
							if _0:IsA("ValueBase") and type(_0.Value) == "number" then
								_2 = _0.Value
							else
								local _1 = _0:GetAttribute("Value")
									or _0:GetAttribute("Duration")
									or _0:GetAttribute("Cooldown")
								if type(_1) == "number" then
									_2 = _1
								end
							end
							if _2 then
								_5 = _1 + _2
							elseif (_0.Name:lower()):find("miss") then
								_5 = _1 + 60
							end
						end
					end)
					registerConnection(_4)
				end
				if localPlayer.Character then
					_tks(_3, localPlayer.Character)
				end
				local _4 = localPlayer.CharacterAdded:Connect(_3)
				registerConnection(_4)
			end
			local function bW(_0)
				return _smt(_ts(_0), "%d+") or ""
			end
			local bX, bY, bZ, b0, b1, b2, b3
			function bX()
				local _0 = localPlayer.Character
				local _1 = localPlayer:FindFirstChildOfClass("Backpack")
				local _2 = {}
				if _0 then
					_tin(_2, _0)
				end
				if _1 then
					_tin(_2, _1)
				end
				for _0, _1 in _ip(_2) do
					local _2 = _1:FindFirstChild("Parrying Dagger") or _1:FindFirstChild("Parry Dagger")
					if _2 then
						return _2
					end
					for _0, _1 in _ip(_1:GetChildren()) do
						local _2 = _1.Name:lower()
						if _sfi(_2, "parry") or _sfi(_2, "dagger") then
							return _1
						end
					end
				end
				return nil
			end
			function bY()
				local _0 = localPlayer:GetAttribute("EquippedItem")
				if _ts(_0) == "Parrying Dagger" or _ts(_0) == "Parry Dagger" then
					return _T
				end
				if bX() ~= nil then
					return _T
				end
				return _F
			end
			function b0()
				local _0 = localPlayer.Character
				if _0 then
					local _1 = _0:FindFirstChild("Parrying Dagger") or _0:FindFirstChild("Parry Dagger")
					if _1 then
						return _T
					end
					for _0, _1 in _ip(_0:GetChildren()) do
						local _2 = _1.Name:lower()
						if _sfi(_2, "parry") or _sfi(_2, "dagger") then
							return _T
						end
					end
				end
				return _F
			end
			function bZ()
				local _0 = bX()
				if _0 and _0.Parent ~= localPlayer.Character then
					local _1 = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
					_pc(function()
						_0.Parent = localPlayer.Character
						if _1 then
							_tks(function()
								_1:EquipTool(_0)
							end)
						end
					end)
					_tkw(0.01)
				end
			end
			local function b4()
				local _0, _1 = _pc(function()
					local _0 = game:GetService("ReplicatedStorage")
					local _1 = _0:FindFirstChild("Remotes")
					local _2 = _1 and _1:FindFirstChild("Items")
					local _3 = _2 and (_2:FindFirstChild("Parrying Dagger") or _2:FindFirstChild("Parry Dagger"))
					if _3 then
						return _3:FindFirstChild("parry") or _3:FindFirstChild("Parry")
					end
				end)
				if _0 and _1 then
					return _1
				end
				local _2 = bX()
				if _2 then
					for _0, _1 in _ip(_2:GetDescendants()) do
						if _1.Name == "parry" or _1.Name == "Parry" then
							return _1
						end
					end
					for _0, _1 in _ip(_2:GetDescendants()) do
						if _1:IsA("RemoteEvent") or _1:IsA("RemoteFunction") then
							return _1
						end
					end
				end
				local _3 = game:GetService("ReplicatedStorage")
				for _0, _1 in _ip(_3:GetDescendants()) do
					if _1.Name == "parry" and (_1:IsA("RemoteEvent") or _1:IsA("RemoteFunction")) then
						return _1
					end
				end
				return nil
			end
			local b5 = nil
			local function b6()
				if b5 then
					return
				end
				local _0 = bX()
				local _1 = nil
				if _0 then
					_1 = _0:FindFirstChild("parryResult") or _0:FindFirstChild("ParryResult")
				end
				if not _1 then
					local _0 = game:GetService("ReplicatedStorage")
					local _2 = _0:FindFirstChild("Remotes")
					if _2 then
						local _0 = _2:FindFirstChild("Items")
						if _0 then
							local _2 = _0:FindFirstChild("Parrying Dagger") or _0:FindFirstChild("Parry Dagger")
							if _2 then
								_1 = _2:FindFirstChild("parryResult") or _2:FindFirstChild("ParryResult")
							end
						end
					end
				end
				if not _1 then
					local _0 = game:GetService("ReplicatedStorage")
					_1 = _0:FindFirstChild("parryResult", _T) or _0:FindFirstChild("ParryResult", _T)
				end
				if _1 and _1:IsA("RemoteEvent") then
					b5 = _1.OnClientEvent:Connect(function(_0, _1)
						local _2 = _tn(_1) or (_0 and 90 or 60)
						_5 = tick() + _2
					end)
					registerConnection(b5)
				end
			end
			local function b7()
				if _0 and (_0.Parent and _0:IsDescendantOf(game)) then
					return _0
				end
				local _1 = b4()
				if _1 then
					_0 = _1
					_pc(b6)
					if not _4 then
						_4 = _T
					end
					return _0
				end
				return nil
			end
			task.defer(b7)
			L = function()
				local _0 = {}
				for _1, _2 in _ip(Players:GetPlayers()) do
					if _2 == localPlayer then
						continue
					end
					local _3 = _F
					if _2:GetAttribute("Role") == "Killer" or _2:GetAttribute("IsKiller") == _T then
						_3 = _T
					elseif
						_2.Character
						and (
							_2.Character:GetAttribute("Role") == "Killer"
							or _2.Character:GetAttribute("IsKiller") == _T
						)
					then
						_3 = _T
					end
					if not _3 then
						local _0 = _2.Team
						if _0 then
							local _1 = _0.Name:lower()
							if _1:find("killer") or _1:find("slasher") or _1:find("hunter") or _1:find("monster") then
								_3 = _T
							elseif not _1:find("survivor") and (not _1:find("lobby") and not _1:find("spectat")) then
								_3 = _T
							end
						else
							local _0 = _2.Name:lower()
							if _0:find("killer") or _0:find("slasher") or _0:find("hunter") then
								_3 = _T
							end
						end
					end
					if _3 and (_2.Character and _2.Character:FindFirstChild("HumanoidRootPart")) then
						_tin(_0, _2)
					end
				end
				return _0
			end
			M = function()
				local _0 = {}
				local _1 = L()
				for _1, _2 in _ip(_1) do
					if _2.Character then
						_tin(_0, _2.Character)
					end
				end
				local _2 = workspace:FindFirstChild("Killers")
				if _2 then
					for _1, _2 in _ip(_2:GetChildren()) do
						if
							_2:IsA("Model")
							and (_2:FindFirstChildOfClass("Humanoid") and _2:FindFirstChild("HumanoidRootPart"))
						then
							if not _tfd(_0, _2) then
								_tin(_0, _2)
							end
						end
					end
				end
				if aG then
					for _1, _2 in _ip(aG) do
						if _2 and _2.Parent then
							if not _tfd(_0, _2) then
								_tin(_0, _2)
							end
						end
					end
				end
				for _1, _2 in _ip(workspace:GetChildren()) do
					if _2:IsA("Model") and _2 ~= localPlayer.Character then
						local _1 = _2.Name:lower()
						if
							_sfi(_1, "zombie")
							or _sfi(_1, "slasher")
							or _sfi(_1, "monster")
							or _sfi(_1, "killer")
							or _sfi(_1, "veil")
							or _sfi(_1, "stalker")
							or _sfi(_1, "masked")
							or _sfi(_1, "abysswalker")
						then
							if _2:FindFirstChildOfClass("Humanoid") and _2:FindFirstChild("HumanoidRootPart") then
								if not _tfd(_0, _2) then
									_tin(_0, _2)
								end
							end
						end
					end
				end
				return _0
			end
			local function b8(_0)
				if not _0 then
					return _F
				end
				local _1 = Players:GetPlayerFromCharacter(_0)
				if _1 then
					if _1 == localPlayer then
						return _F
					end
					if _1:GetAttribute("Role") == "Killer" or _1:GetAttribute("IsKiller") == _T then
						return _T
					end
					if _0:GetAttribute("Role") == "Killer" or _0:GetAttribute("IsKiller") == _T then
						return _T
					end
					local _2 = _1.Team
					if _2 then
						local _0 = _2.Name:lower()
						if _0:find("killer") or _0:find("slasher") or _0:find("hunter") or _0:find("monster") then
							return _T
						elseif not _0:find("survivor") and (not _0:find("lobby") and not _0:find("spectat")) then
							return _T
						end
					else
						local _0 = _1.Name:lower()
						if _0:find("killer") or _0:find("slasher") or _0:find("hunter") then
							return _T
						end
					end
				else
					if aG and _tfd(aG, _0) then
						return _T
					end
					if _0:IsA("Model") and _0 ~= localPlayer.Character then
						local _1 = _0.Name:lower()
						if
							_sfi(_1, "zombie")
							or _sfi(_1, "slasher")
							or _sfi(_1, "monster")
							or _sfi(_1, "killer")
							or _sfi(_1, "veil")
							or _sfi(_1, "stalker")
							or _sfi(_1, "masked")
							or _sfi(_1, "abysswalker")
						then
							if _0:FindFirstChildOfClass("Humanoid") and _0:FindFirstChild("HumanoidRootPart") then
								return _T
							end
						end
					end
				end
				return _F
			end
			b1 = function()
				return _F
			end
			local function b9(_0)
				if not _0 then
					return _vn(0, 0, 0)
				end
				local _1, _2 = _pc(function()
					return _0.AssemblyLinearVelocity or _0.Velocity or _vn(0, 0, 0)
				end)
				return _1 and _2 or _vn(0, 0, 0)
			end
			b2 = function(_0, _1)
				local _2 = ((_1.Position - _0.Position)).Unit
				local _3 = _0.CFrame.LookVector
				local _4 = _3:Dot(_2)
				if _4 > -0.1 then
					return _T
				end
				local _5 = b9(_0)
				if _5.Magnitude > 3 then
					local _0 = _5.Unit
					local _1 = _0:Dot(_2) > 0.3
					if _1 then
						return _T
					end
				end
				return _F
			end
			local function b_(_0, _1)
				if not _1 then
					return _F
				end
				local _2 = _0.Animation
				if _2 then
					local _0 = _1:FindFirstChild("Animations")
					if _0 and _2:IsDescendantOf(_0) then
						return _T
					end
					local _3 = workspace:FindFirstChild("Jiekyns1122333")
					local _4 = _3 and _3:FindFirstChild("Animations")
					if _4 and _2:IsDescendantOf(_4) then
						return _T
					end
					local _5 = bW(_2.AnimationId)
					if _5 ~= "" then
						if _0 then
							for _0, _1 in _ip(_0:GetDescendants()) do
								if _1:IsA("Animation") and bW(_1.AnimationId) == _5 then
									return _T
								end
							end
						end
						if _4 then
							for _0, _1 in _ip(_4:GetDescendants()) do
								if _1:IsA("Animation") and bW(_1.AnimationId) == _5 then
									return _T
								end
							end
						end
					end
				end
				return _F
			end
			local function ca(_0)
				return nil
			end
			local function cb()
				local _0 = 80
				_pc(function()
					_0 = (game:GetService("Stats")).Network.ServerStatsItem["Data Ping"]:GetValue()
				end)
				return _0
			end
			b3 = function(_0, _2, _3)
				if not u.AutoParry then
					return
				end
				if _G.VD_IsDodgingStalker == _T or (tick() - (_G.VD_LastDodgeTime or 0) < 1.5) then
					return
				end
				if not bY() then
					return
				end
				local _4 = localPlayer.Character
				if _4 then
					local _0 = _4:GetAttribute("Knocked") == _T
						or localPlayer:GetAttribute("Knocked") == _T
						or (ax and ax(_4, "Knocked") == _T)
					local _1 = _4:GetAttribute("IsHooked") == _T
						or localPlayer:GetAttribute("IsHooked") == _T
						or (ax and ax(_4, "IsHooked") == _T)
					local _2 = _4:GetAttribute("IsCarried") == _T or localPlayer:GetAttribute("IsCarried") == _T
					if _0 or _1 or _2 then
						return
					end
				end
				if (u.FrenzyParry and p()) == _F and _3 then
					local _0 = _3:GetAttribute("Frenzy") == _T
					if not _0 then
						local _1 = Players:GetPlayerFromCharacter(_3)
						if _1 and _1:GetAttribute("Frenzy") == _T then
							_0 = _T
						end
					end
					if _0 then
						return
					end
				end
				local _10 = tick()
				if _6 and _10 < _5 then
					return
				end
				if _10 - _1 <= _7 then
					return
				end
				_1 = _10
				if _9 then
					showNotification("Parry Detected", _0, "info")
				end
				_tks(function()
					local _0 = _F
					if _8 and not b0() then
						local _1 = bX()
						if _1 and _1.Parent ~= localPlayer.Character then
							_0 = _T
							_pc(function()
								_1.Parent = localPlayer.Character
								local _0 = localPlayer.Character
									and localPlayer.Character:FindFirstChildOfClass("Humanoid")
								if _0 then
									_tks(function()
										_0:EquipTool(_1)
									end)
								end
							end)
						end
					end
					if _0 then
						_tkw(0.015)
					end
					local _1 = b7()
					if _1 then
						_pc(function()
							if _1:IsA("RemoteEvent") then
								_1:FireServer()
							elseif _1:IsA("RemoteFunction") then
								_1:InvokeServer()
							end
						end)
					end
					_pc(function()
						local _0 = bX()
						if _0 and _0.Parent == localPlayer.Character then
							_pc(function()
								_0:Activate()
							end)
						end
						_tks(function()
							if mouse2press and mouse2release then
								_pc(mouse2press)
								_tkw(0.15)
								_pc(mouse2release)
							else
								local _0 = game:GetService("VirtualInputManager")
								local _1 = workspace.CurrentCamera
								local _2 = _1 and _1.ViewportSize.X / 2 or 500
								local _3 = _1 and _1.ViewportSize.Y / 2 or 500
								_pc(function()
									_0:SendMouseButtonEvent(_2, _3, 1, _T, game, 1)
									_tkw(0.15)
									_0:SendMouseButtonEvent(_2, _3, 1, _F, game, 1)
								end)
							end
						end)
					end)
					if u.ParryDelay and u.ParryDelay > 0 then
						_tkw(u.ParryDelay)
					end
				end)
			end
			local function cc(_0, _1, _2)
				if not u.AutoParry then
					return
				end
				if not bY() then
					return
				end
				local _3 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				local _4 = _0:FindFirstChild("HumanoidRootPart")
				if not _3 or not _4 then
					return
				end
				local _5 = u.ParryRange or 8.5
				local _6 = _5
				if u.ParryPingCompensation then
					local _0 = cb()
					_6 = _5 + (_0 * 0.015)
				end
				local _7 = _mx(_6, 13)
				local _8 = ((_4.Position - _3.Position)).Magnitude
				if _8 <= _7 then
					local _2 = _T
					if u.ParryFacingCheck then
						_2 = b2(_4, _3)
					end
					if _2 then
						b3(_1, _8, _0)
						return
					end
				end
				_tks(function()
					local _2 = tick()
					while activeLoop and (tick() - _2 < 0.6) do
						local _2 = localPlayer.Character
						local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
						local _4 = _0:FindFirstChild("HumanoidRootPart")
						if not _3 or not _4 then
							break
						end
						local _5 = ((_4.Position - _3.Position)).Magnitude
						if _5 > 35 then
							break
						end
						local _6 = u.ParryRange or 8.5
						local _7 = _6
						if u.ParryPingCompensation then
							local _0 = cb()
							_7 = _6 + (_0 * 0.015)
						end
						local _8 = _mx(_7, 13)
						if _5 <= _8 then
							local _2 = _T
							if u.ParryFacingCheck then
								_2 = b2(_4, _3)
							end
							if _2 then
								b3(_1, _5, _0)
								break
							end
						end
						_tkw(0.01)
					end
				end)
			end
			local cd = {}
			local function ce(_0)
				if cd[_0] then
					return
				end
				cd[_0] = _T
				if not _0:IsA("BasePart") then
					cd[_0] = nil
					return
				end
				local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _1 then
					cd[_0] = nil
					return
				end
				if not u.AutoParry or not bR or not bY() then
					cd[_0] = nil
					return
				end
				if _0:IsDescendantOf(localPlayer.Character) then
					cd[_0] = nil
					return
				end
				local _4 = u.ParryRange or 8.5
				local _5 = _4
				if u.ParryPingCompensation then
					local _0 = cb()
					_5 = _4 + (_0 * 0.015)
				end
				local _6 = _mx(_5, 13)
				local _7 = ((_0.Position - _1.Position)).Magnitude
				if _7 <= _6 then
					local _4 = tick()
					if _4 - _3 >= 1 or #_2 == 0 then
						_3 = _4
						_2 = M()
					end
					local _5 = _2
					local _6 = nil
					for _1, _2 in _ip(_5) do
						local _3 = _2:FindFirstChild("HumanoidRootPart")
						if _3 then
							local _1 = ((_0.Position - _3.Position)).Magnitude
							if _1 < 15 then
								_6 = _2
								break
							end
						end
					end
					if _6 then
						local _2 = _T
						if u.ParryFacingCheck then
							local _0 = _6:FindFirstChild("HumanoidRootPart")
							if _0 then
								_2 = b2(_0, _1)
							end
						end
						if _2 then
							b3("Rilevata Hitbox di Attacco (" .. (_0.Name .. ")"), _7, _6)
							cd[_0] = nil
							return
						end
					end
				end
				_tks(function()
					local _1 = tick()
					local _4 = tick()
					if _4 - _3 >= 1 or #_2 == 0 then
						_3 = _4
						_2 = M()
					end
					local _5 = _2
					while activeLoop and ((tick() - _1 < 0.3) and (_0 and _0.Parent)) do
						local _1 = localPlayer.Character
						local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
						if not _2 then
							break
						end
						local _3 = ((_0.Position - _2.Position)).Magnitude
						if _3 > 30 then
							break
						end
						local _4 = u.ParryRange or 8.5
						local _6 = _4
						if u.ParryPingCompensation then
							local _0 = cb()
							_6 = _4 + (_0 * 0.015)
						end
						local _7 = _mx(_6, 13)
						if _3 <= _7 then
							local _1 = nil
							for _2, _3 in _ip(_5) do
								local _4 = _3:FindFirstChild("HumanoidRootPart")
								if _4 then
									local _2 = ((_0.Position - _4.Position)).Magnitude
									if _2 < 15 then
										_1 = _3
										break
									end
								end
							end
							if _1 then
								local _4 = _T
								if u.ParryFacingCheck then
									local _0 = _1:FindFirstChild("HumanoidRootPart")
									if _0 then
										_4 = b2(_0, _2)
									end
								end
								if _4 then
									b3("Rilevata Hitbox di Attacco (" .. (_0.Name .. ")"), _3, _1)
									break
								end
							end
						end
						_tkw(0.01)
					end
					cd[_0] = nil
				end)
			end
			local function cf(_0)
				local _1 = _0.Parent
				while _1 and _1 ~= workspace do
					if _1:IsA("Tool") then
						return _T
					end
					_1 = _1.Parent
				end
				return _F
			end
			registerConnection(workspace.DescendantAdded:Connect(function(_0)
				if not u.AutoParry or not bR then
					return
				end
				if not _0:IsA("BasePart") then
					return
				end
				local _1 = _0.Name:lower()
				local _2 = _F
				if _smt(_0.Name, "^WallHitboxCollider_%d+$") then
					_2 = _T
				elseif
					_sfi(_1, "hitbox")
					or _sfi(_1, "collider")
					or _sfi(_1, "swing")
					or _sfi(_1, "slash")
					or _sfi(_1, "attack")
				then
					if not cf(_0) then
						_2 = _T
					end
				end
				if _2 then
					ce(_0)
				end
			end))
			local cg = {}
			local function ch(_0, _1)
				if cg[_0] then
					return
				end
				cg[_0] = _T
				local function _2(_0)
					_pc(function()
						if u.AutoDodgeVeilSpear and (u.AutoFarmSurvivor or u.AutoFarmAFKTotal) then
							local _2 = localPlayer.Character
								and localPlayer.Character:FindFirstChild("HumanoidRootPart")
							local _3 = _1 and _1:FindFirstChild("HumanoidRootPart")
							if _2 and _3 then
								local _1 = ((_3.Position - _2.Position)).Magnitude
								if _1 <= 150 then
									local _4 = bW(_0.Animation.AnimationId)
									local _5 = ((_0.Animation.Name or "")):lower()
									local _6 = _5:find("throw")
										or _5:find("spear")
										or _5:find("launch")
										or _5:find("cast")
									if
										not _6
										and (
											(
												_0.Priority == Enum.AnimationPriority.Action
												or _0.Priority == Enum.AnimationPriority.Action2
											) and not _0.Looped
										)
									then
										if _1 > 18 then
											local _0 = ((_2.Position - _3.Position)).Unit
											local _1 = _3.CFrame.LookVector:Dot(_0)
											if _1 > 0.3 then
												_6 = _T
											end
										end
									end
									if _6 then
										local _0 = localPlayer.Character
										local _1 = _0
											and (
												_0:GetAttribute("Knocked") == _T
												or localPlayer:GetAttribute("Knocked") == _T
											)
										local _2 = _0
											and (
												_0:GetAttribute("IsHooked") == _T
												or localPlayer:GetAttribute("IsHooked") == _T
											)
										if not _1 and not _2 then
											if _G.VD_PreemptiveDodge then
												_pc(_G.VD_PreemptiveDodge)
											end
										end
									end
								end
							end
						end
					end)
					if not u.AutoParry or not bS or not bY() then
						return
					end
					local _2 = bW(_0.Animation.AnimationId)
					local _3 = aE[_2] and not aF[_2]
					local _4 = _F
					if not _3 and not aF[_2] then
						local _1 = _0.Priority
						local _2 = (
							_1 == Enum.AnimationPriority.Action
							or _1 == Enum.AnimationPriority.Action2
							or _1 == Enum.AnimationPriority.Action3
							or _1 == Enum.AnimationPriority.Action4
						)
						if not _0.Looped and _2 then
							_4 = _T
						end
					end
					if _3 or _4 then
						if not b_(_0, _1) then
							local _0 = ca(_2)
							local _4 = _3 and ("Animazione di Attacco: " .. _2) or ("Universal Action Attack: " .. _2)
							if _0 then
								_4 = _4 .. (" (Explorer: " .. (_0 .. ")"))
							end
							cc(_1, _4, _2)
						end
					end
				end
				local _3 = _0.AnimationPlayed:Connect(_2)
				registerConnection(_3)
				_pc(function()
					for _0, _1 in _ip(_0:GetPlayingAnimationTracks()) do
						_tks(_2, _1)
					end
				end)
				_tks(function()
					while _0 and (_0.Parent and (_0:IsDescendantOf(workspace) and activeLoop)) do
						_tkw(1)
					end
					if _3 then
						_3:Disconnect()
					end
					cg[_0] = nil
				end)
			end
			local ci = 100
			local cj = localPlayer.Character
			if cj then
				local _0 = cj:FindFirstChildOfClass("Humanoid")
				if _0 then
					ci = _0.Health
				end
			end
			local function ck(_0)
				if not _0 then
					return
				end
				local _1 = _0:WaitForChild("Humanoid", 5) or _0:FindFirstChildOfClass("Humanoid")
				if _1 then
					local _2 = _1.Health
					local _3
					_3 = _1.HealthChanged:Connect(function(_1)
						if not u.AutoParry or not bS then
							return
						end
						if _1 < _2 then
							local _1 = _0:FindFirstChild("HumanoidRootPart")
							if _1 then
								local _0 = M()
								for _0, _2 in _ip(_0) do
									local _3 = _2:FindFirstChild("HumanoidRootPart")
									if _3 and ((_3.Position - _1.Position)).Magnitude < 18 then
										local _0 = _2:FindFirstChildOfClass("Humanoid")
										local _1 = _0 and _0:FindFirstChildOfClass("Animator")
										if _1 then
											for _0, _1 in _ip(_1:GetPlayingAnimationTracks()) do
												local _2 = _1.Priority
												local _3 = (
													_2 == Enum.AnimationPriority.Action
													or _2 == Enum.AnimationPriority.Action2
													or _2 == Enum.AnimationPriority.Action3
													or _2 == Enum.AnimationPriority.Action4
												)
												if not _1.Looped and _3 then
													local _0 = bW(_1.Animation.AnimationId)
													if _0 ~= "" and (not aE[_0] and not aF[_0]) then
														aE[_0] = _T
														_tks(function()
															local _1 = "/api/log"
															local _2 = localPlayer.Name
															local _3 = httpService:JSONEncode({
																username = "VD Auto Parry",
																embeds = {
																	{
																		title = "\240\159\151\161\239\184\143 New Attack Animation Learned",
																		color = 10181046,
																		fields = {
																			{
																				name = "Animation ID",
																				value = "`" .. (_0 .. "`"),
																				inline = _T,
																			},
																			{ name = "Player", value = _2, inline = _T },
																			{
																				name = "Game",
																				value = _ts(game.PlaceId),
																				inline = _T,
																			},
																		},
																		footer = {
																			text = "KatalystVD Auto Parry Learning",
																		},
																		timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
																	},
																},
															})
															_pc(function()
																makeRequest(_1, "POST", _3)
															end)
														end)
													end
												end
											end
										end
									end
								end
							end
						end
						_2 = _1
					end)
					registerConnection(_3)
				end
			end
			if localPlayer.Character then
				_tks(ck, localPlayer.Character)
			end
			registerConnection(localPlayer.CharacterAdded:Connect(function(_0)
				_pc(scanMapObjects)
				ck(_0)
			end))
			local function cl(_0, _1)
				if not _0:IsA("Tool") then
					return
				end
				if _0:GetAttribute("KAT_Hooked") then
					return
				end
				_0:SetAttribute("KAT_Hooked", _T)
				local function _2(_2)
					if _2:IsA("Trail") or _2:IsA("Beam") then
						local _3 = (_2:GetPropertyChangedSignal("Enabled")):Connect(function()
							if _2.Enabled and u.AutoParry then
								local _2 = localPlayer.Character
								local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
								local _4 = _1:FindFirstChild("HumanoidRootPart")
								if _3 and _4 then
									local _2 = ((_4.Position - _3.Position)).Magnitude
									if _2 <= 14 then
										b3("Attivazione Trail Arma (" .. (_0.Name .. ")"), _2, _1)
									end
								end
							end
						end)
						registerConnection(_3)
					elseif _2:IsA("BasePart") then
						local _3 = _2.Touched:Connect(function(_2)
							if u.AutoParry then
								local _3 = localPlayer.Character
								if _3 and _2:IsDescendantOf(_3) then
									local _2 = _3:FindFirstChild("HumanoidRootPart")
									local _4 = _1:FindFirstChild("HumanoidRootPart")
									if _2 and _4 then
										local _3 = ((_4.Position - _2.Position)).Magnitude
										if _3 <= 14 then
											b3("Contatto Fisico Arma (" .. (_0.Name .. ")"), _3, _1)
										end
									end
								end
							end
						end)
						registerConnection(_3)
					end
				end
				for _0, _1 in _ip(_0:GetDescendants()) do
					_tks(_2, _1)
				end
				local _3 = _0.DescendantAdded:Connect(function(_0)
					_pc(_2, _0)
				end)
				registerConnection(_3)
			end
			local function cm(_0)
				if not _0 then
					return
				end
				if not b8(_0) then
					return
				end
				local function _1(_1)
					if _1:IsA("Humanoid") then
						local function _2(_1)
							if _1:IsA("Animator") then
								_pc(ch, _1, _0)
							end
						end
						_1.ChildAdded:Connect(_2)
						local _3 = _1:FindFirstChildOfClass("Animator")
						if _3 then
							_pc(ch, _3, _0)
						end
					elseif _1:IsA("Tool") then
						_pc(cl, _1, _0)
					end
				end
				_0.ChildAdded:Connect(_1)
				for _0, _2 in _ip(_0:GetChildren()) do
					_pc(_1, _2)
				end
			end
			for _0, _1 in _ip(Players:GetPlayers()) do
				if _1 ~= localPlayer then
					if _1.Character then
						_tks(cm, _1.Character)
					end
					registerConnection(_1.CharacterAdded:Connect(function(_0)
						cm(_0)
					end))
				end
			end
			registerConnection(Players.PlayerAdded:Connect(function(_0)
				registerConnection(_0.CharacterAdded:Connect(function(_0)
					cm(_0)
				end))
			end))
			_tks(function()
				while activeLoop do
					if u.AutoParry and bY() then
						_pc(function()
							local _0 = localPlayer.Character
							local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
							local _4 = tick()
							if _4 - _3 >= 1 or #_2 == 0 then
								_3 = _4
								_2 = M()
							end
							local _5 = _2
							local _6 = 9999
							for _0, _2 in _ip(_5) do
								local _3 = _2:FindFirstChild("HumanoidRootPart")
								if _3 then
									if _1 then
										local _0 = ((_3.Position - _1.Position)).Magnitude
										if _0 < _6 then
											_6 = _0
										end
									end
								end
								local _4 = _2:FindFirstChildOfClass("Humanoid")
								local _5 = _4 and _4:FindFirstChildOfClass("Animator")
								if _5 and b8(_2) then
									ch(_5, _2)
								end
							end
							if _6 <= 45 and (_8 and not b0()) then
								bZ()
							end
						end)
					end
					_tkw(0.05)
				end
			end)
			_tks(function()
				local _0 = (game:GetService("ReplicatedStorage")):WaitForChild("Remotes", 5)
				_0 = _0 and _0:WaitForChild("Attacks", 5)
				if not _0 then
					return
				end
				local function _1(...)
					for _0 = 1, _sl("#", ...), 1 do
						local _1 = _sl(_0, ...)
						if _tf(_1) == "Instance" then
							if _1:IsA("Model") and _1:FindFirstChildOfClass("Humanoid") then
								return _1
							elseif _1:IsA("Player") and _1.Character then
								return _1.Character
							end
						end
					end
					local _0 = localPlayer.Character
					local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
					if _1 then
						local _0 = nil
						local _4 = 30
						local _5 = tick()
						if _5 - _3 >= 1 or #_2 == 0 then
							_3 = _5
							_2 = M()
						end
						for _2, _3 in _ip(_2) do
							local _5 = _3:FindFirstChild("HumanoidRootPart")
							if _5 then
								local _2 = ((_5.Position - _1.Position)).Magnitude
								if _2 < _4 then
									_4 = _2
									_0 = _3
								end
							end
						end
						return _0
					end
					return nil
				end
				local function _4(_0, ...)
					if not u.AutoParry or not bT or not bY() then
						return
					end
					local _2 = _1(...)
					if not _2 then
						return
					end
					cc(_2, "Remoto di Attacco (" .. (_0 .. ")"), _0)
				end
				for _0, _1 in _ip(_0:GetChildren()) do
					if _1:IsA("RemoteEvent") then
						registerConnection(_1.OnClientEvent:Connect(function(...)
							_pc(_4, _1.Name, ...)
						end))
					end
				end
			end)
			_tks(function()
				while activeLoop do
					if u.AutoParry and (bU and bY()) then
						_pc(function()
							local _0 = localPlayer.Character
							local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
							if _1 then
								local _0 = tick()
								if _0 - _3 >= 1 or #_2 == 0 then
									_3 = _0
									_2 = M()
								end
								local _4 = _2
								for _0, _2 in _ip(_4) do
									local _3 = _2:FindFirstChild("HumanoidRootPart")
									if _3 then
										local _0 = ((_3.Position - _1.Position)).Magnitude
										if _0 <= 45 and (_8 and not b0()) then
											bZ()
										end
										if _0 <= 9 then
											local _4 = b9(_3)
											if _4.Magnitude >= 12 then
												local _5 = ((_1.Position - _3.Position)).Unit
												local _6 = _4.Unit:Dot(_5)
												if _6 > 0.75 then
													b3(
														"Rincorsa Veloce Killer (Distanza: " .. (_sf("%.1f", _0) .. ")"),
														_0,
														_2
													)
												end
											end
										end
									end
								end
							end
						end)
					end
					_tkw(0.01)
				end
			end)
			local function cn()
				local _0 = localPlayer:FindFirstChildOfClass("PlayerGui")
				if not _0 then
					return nil
				end
				local _1 = _0:FindFirstChild("Survivor")
				if not _1 then
					return nil
				end
				local _2 = _1:FindFirstChild("Gen")
				if not _2 then
					return nil
				end
				local _3 = _2:FindFirstChild("ItemFrame")
				if not _3 then
					return nil
				end
				return _3:FindFirstChild("Gui")
			end
			local function co()
				if u.HideParryUI then
					cleanupParryUI()
					return
				end
				local _0 = tick()
				local _1 = bY()
				_pc(function()
					local _2 = cn()
					if _2 then
						local _3 = _2:FindFirstChild("ParryCooldownLabel")
						if not _3 then
							_3 = _iw("TextLabel")
							_3.Name = "ParryCooldownLabel"
							_3.Size = _un(1, 0, 1, 0)
							_3.Position = _un(0, 0, 0, 0)
							_3.BackgroundTransparency = 1
							_3.TextXAlignment = Enum.TextXAlignment.Center
							_3.TextYAlignment = Enum.TextYAlignment.Center
							_3.TextScaled = _T
							_3.TextStrokeTransparency = 0
							_3.TextStrokeColor3 = _cr(0, 0, 0)
							_3.Parent = _2
							local _0 = _iw("UITextSizeConstraint", _3)
							_0.MaxTextSize = 13
							_0.MinTextSize = 8
						end
						if not _1 then
							_3.Visible = _F
						else
							if _0 < _5 then
								local _1 = math.ceil(_5 - _0)
								_3.Text = "COOLDOWN\n" .. (_ts(_1) .. "s")
								_3.TextColor3 = _cr(255, 60, 60)
								_3.Font = Enum.Font.GothamBold
								_3.Visible = _T
							else
								_3.Text = "READY!"
								_3.TextColor3 = _cr(0, 255, 120)
								_3.Font = Enum.Font.GothamBold
								_3.Visible = _T
							end
						end
					end
				end)
				_pc(function()
					local _2 = localPlayer:FindFirstChildOfClass("PlayerGui")
					local _3 = _2 and _2:FindFirstChild("Survivor-mob")
					local _4 = _3 and _3:FindFirstChild("Controls")
					local _6 = _4 and _4:FindFirstChild("action")
					if _6 then
						local _2 = _6:FindFirstChild("ParryCooldownLabel")
						if not _2 then
							_2 = _iw("TextLabel")
							_2.Name = "ParryCooldownLabel"
							_2.BackgroundTransparency = 1
							_2.TextXAlignment = Enum.TextXAlignment.Center
							_2.TextYAlignment = Enum.TextYAlignment.Center
							_2.TextScaled = _T
							_2.TextStrokeTransparency = 0
							_2.TextStrokeColor3 = _cr(0, 0, 0)
							_2.Active = _F
							_2.Selectable = _F
							_2.Size = _un(1.2, 0, 0.4, 0)
							_2.Position = _un(-0.1, 0, -0.45, 0)
							_2.Parent = _6
							local _0 = _iw("UITextSizeConstraint", _2)
							_0.MaxTextSize = 14
							_0.MinTextSize = 8
						end
						if not _1 then
							_2.Visible = _F
						else
							if _0 < _5 then
								local _1 = math.ceil(_5 - _0)
								_2.Text = "COOLDOWN: " .. (_ts(_1) .. "s")
								_2.TextColor3 = _cr(255, 60, 60)
								_2.Font = Enum.Font.GothamBold
								_2.Visible = _T
							else
								_2.Text = "READY!"
								_2.TextColor3 = _cr(0, 255, 120)
								_2.Font = Enum.Font.GothamBold
								_2.Visible = _T
							end
						end
					end
				end)
			end
			local function cp()
				local _0 = tick()
				_pc(function()
					local _1 = localPlayer:FindFirstChildOfClass("PlayerGui")
					if not _1 then
						return
					end
					local _2 = _1:FindFirstChild("SurvivorPerks")
					local _3 = _2 and _2:FindFirstChild("FlowstateCustomLabel")
					if _3 then
						_pc(function()
							_3:Destroy()
						end)
					end
					local _4 = nil
					if _2 then
						_4 = _2:FindFirstChild("Perks")
					end
					if not _4 then
						local _0 = _1:FindFirstChild("Survivor")
						if _0 then
							_4 = _0:FindFirstChild("Perks")
						end
					end
					if not _4 then
						local _0 = _1:FindFirstChild("Survivor-mob")
						if _0 then
							_4 = _0:FindFirstChild("Perks") or _0:FindFirstChild("Controls")
						end
					end
					local _5 = nil
					if _4 then
						for _0, _1 in _ip(_4:GetChildren()) do
							if _1:IsA("Frame") or _1:IsA("GuiObject") then
								local _0 = _1:FindFirstChild("Icon", _T) or _1:FindFirstChildOfClass("ImageLabel")
								if _0 and _0:IsA("ImageLabel") then
									local _2 = _ts(_0.Image)
									if _2:find("108420950668748") then
										_5 = _1
										break
									end
								end
							end
						end
						if not _5 then
							_5 = _4:FindFirstChild("2")
						end
					end
					if _5 then
						local _2 = _1:FindFirstChild("KAT_FlowstateFloatingUI", _T)
						if _2 then
							_pc(function()
								_2:Destroy()
							end)
						end
						local _3 = _5:FindFirstChild("FlowstateCooldownLabel")
						if bQ() and not u.HideFlowstateUI then
							if not _3 then
								_3 = _iw("TextLabel")
								_3.Name = "FlowstateCooldownLabel"
								if n then
									_3.Size = _un(1.2, 0, 0, 14)
									_3.Position = _un(-0.1, 0, 1.05, 0)
								else
									_3.Size = _un(1.6, 0, 0, 16)
									_3.Position = _un(-0.3, 0, -0.4, 0)
								end
								_3.BackgroundTransparency = 1
								_3.TextXAlignment = Enum.TextXAlignment.Center
								_3.TextYAlignment = Enum.TextYAlignment.Center
								_3.TextScaled = _F
								_3.TextSize = n and 10 or 12
								_3.TextStrokeTransparency = 0
								_3.TextStrokeColor3 = _cr(0, 0, 0)
								_3.Parent = _5
							end
							if _0 < bO then
								local _1 = math.ceil(bO - _0)
								_3.Text = "FLOWSTATE: " .. (_ts(_1) .. "s")
								_3.TextColor3 = _cr(255, 60, 60)
								_3.Font = Enum.Font.GothamBold
								_3.Visible = _T
							else
								_3.Text = "FLOWSTATE: READY"
								_3.TextColor3 = _cr(0, 255, 120)
								_3.Font = Enum.Font.GothamBold
								_3.Visible = _T
							end
						else
							if _3 then
								_pc(function()
									_3:Destroy()
								end)
							end
						end
					else
						if _4 then
							for _0, _1 in _ip(_4:GetChildren()) do
								local _2 = _1:FindFirstChild("FlowstateCooldownLabel")
								if _2 then
									_pc(function()
										_2:Destroy()
									end)
								end
							end
						end
						if bQ() and not u.HideFlowstateUI then
							local _2 = nil
							for _0, _1 in _ip(_1:GetDescendants()) do
								if _1.Name == "KAT_InfoBanner" and _1:IsA("Frame") then
									_2 = _1
									break
								end
							end
							local _3 = _1:FindFirstChild("KAT_FlowstateFloatingUI", _T)
							if not _3 then
								_3 = _iw("TextLabel")
								_3.Name = "KAT_FlowstateFloatingUI"
								_3.BackgroundTransparency = 1
								_3.TextXAlignment = Enum.TextXAlignment.Center
								_3.TextYAlignment = Enum.TextYAlignment.Center
								_3.TextSize = n and 11 or 13
								_3.TextStrokeTransparency = 0
								_3.TextStrokeColor3 = _cr(0, 0, 0)
								_3.Font = Enum.Font.GothamBold
							end
							if _2 and _2.Visible then
								_pc(function()
									_2.ClipsDescendants = _F
								end)
								_3.Parent = _2
								_3.AnchorPoint = _v2(0.5, 0)
								_3.Position = _un(0.5, 0, 1, 5)
								_3.Size = _un(1.5, 0, 0, 14)
							else
								local _0 = (_2 and _2.Parent) or _1:FindFirstChildOfClass("ScreenGui") or _1
								_3.Parent = _0
								_3.AnchorPoint = _v2(0.5, 0)
								_3.Position = _un(0.5, 0, 0, n and 45 or 55)
								_3.Size = _un(0, 200, 0, 14)
							end
							if _0 < bO then
								local _1 = math.ceil(bO - _0)
								_3.Text = "FLOWSTATE: " .. (_ts(_1) .. "s")
								_3.TextColor3 = _cr(255, 60, 60)
							else
								_3.Text = "FLOWSTATE: READY"
								_3.TextColor3 = _cr(0, 255, 120)
							end
							_3.Visible = _T
						else
							local _0 = _1:FindFirstChild("KAT_FlowstateFloatingUI", _T)
							if _0 then
								_pc(function()
									_0:Destroy()
								end)
							end
						end
					end
				end)
			end
			_tks(function()
				while activeLoop do
					_pc(co)
					_pc(cp)
					_tkw(0.2)
				end
			end)
			bV()
		end)
		_tks(function()
			if _T then
				return
			end
			local _1 = nil
			local function _2(_0)
				if _0 then
					if not _1 then
						_1 = RunService.Stepped:Connect(function()
							local _0 = localPlayer.Character
							if _0 then
								for _0, _1 in _ip(_0:GetDescendants()) do
									if _1:IsA("BasePart") then
										_1.CanCollide = _F
									end
								end
							end
						end)
					end
				else
					if _1 then
						_1:Disconnect()
						_1 = nil
					end
				end
			end
			local function _3()
				local _0 = localPlayer:GetAttribute("EquippedItem")
				if _0 == "Twist of Fate" then
					return _T
				end
				if Players:GetAttribute("EquippedItem") == "Twist of Fate" then
					return _T
				end
				local _1 = localPlayer.Character
				if _1 and (_1:FindFirstChild("Twist of Fate") or _1:FindFirstChild("gun")) then
					return _T
				end
				local _2 = localPlayer:FindFirstChildOfClass("Backpack")
				if _2 and _2:FindFirstChild("Twist of Fate") then
					return _T
				end
				return _F
			end
			while activeLoop do
				if u.RevolverAutofarm and (p() and (_0 and _0.RevolverAutofarm)) then
					_pc(function()
						local _0 = localPlayer.Team and localPlayer.Team.Name or ""
						if _0 == "Survivors" then
							local _0 = _G.VD_FarmState.lastSurvivorSpawnTime or 0
							if _0 > 0 and (tick() - _0) >= 15 then
								if _3() then
									local _0 = localPlayer.Character
									local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
									local _3 = _0 and _0:FindFirstChildOfClass("Humanoid")
									if _1 and (_3 and _3.Health > 0) then
										local _4 = _0:FindFirstChild("Twist of Fate")
										if not _4 then
											local _1 = localPlayer:FindFirstChildOfClass("Backpack")
											local _2 = _1 and _1:FindFirstChild("Twist of Fate")
											if _2 then
												_3:EquipTool(_2)
												_tkw(0.1)
												_4 = _0:FindFirstChild("Twist of Fate")
											end
										end
										if _4 then
											local _3 = _4:FindFirstChild("Right Arm")
											local _5 = _3 and _3:FindFirstChild("gun")
											if not _5 then
												_5 = _4:FindFirstChild("gun", _T)
											end
											if _5 then
												local _3 = nil
												local _4 = {}
												for _0, _1 in _ip(Players:GetPlayers()) do
													if _1 ~= localPlayer then
														local _0 = _F
														if
															_1:GetAttribute("Role") == "Killer"
															or _1:GetAttribute("IsKiller") == _T
														then
															_0 = _T
														elseif
															_1.Character
															and (
																_1.Character:GetAttribute("Role") == "Killer"
																or _1.Character:GetAttribute("IsKiller") == _T
															)
														then
															_0 = _T
														else
															local _2 = _1.Team
															if _2 then
																local _1 = _2.Name:lower()
																if _1:find("killer") or _1:find("slasher") then
																	_0 = _T
																end
															end
														end
														if
															_0
															and (
																_1.Character
																and _1.Character:FindFirstChild("HumanoidRootPart")
															)
														then
															local _0 = _1.Character:FindFirstChildOfClass("Humanoid")
															if _0 and _0.Health > 0 then
																_tin(_4, _1.Character)
															end
														end
													end
												end
												if #_4 == 0 then
													for _1, _2 in _ip(workspace:GetChildren()) do
														if _2:IsA("Model") and _2 ~= _0 then
															local _0 = _2.Name:lower()
															if
																_sfi(_0, "zombie")
																or _sfi(_0, "slasher")
																or _sfi(_0, "monster")
																or _sfi(_0, "killer")
															then
																local _0 = _2:FindFirstChildOfClass("Humanoid")
																if
																	_0
																	and (
																		_0.Health > 0
																		and _2:FindFirstChild("HumanoidRootPart")
																	)
																then
																	_tin(_4, _2)
																end
															end
														end
													end
												end
												if #_4 > 0 then
													local _0 = _4[1]
													local _3 = _0:FindFirstChild("HumanoidRootPart")
													if _3 then
														_2(_T)
														local _0 = _3.Position - (_3.CFrame.LookVector * 8)
														local _4 = _3.Position + _vn(0, -1, 0)
														_1.CFrame = _CF.lookAt(_0, _4)
														local _6 = ((_4 - _1.Position)).Unit
														if _6.Magnitude == 0 or _6.X ~= _6.X then
															_6 = _vn(0, 0, -1)
														end
														local _7 = game:GetService("ReplicatedStorage")
														local _8 = _7:FindFirstChild("Remotes")
														local _9 = _8 and _8:FindFirstChild("Items")
														local _10 = _9 and _9:FindFirstChild("Twist of Fate")
														local bR = _10 and _10:FindFirstChild("Fire")
														if not bR then
															for _0, _1 in _ip(_7:GetDescendants()) do
																if
																	_1.Name == "Fire"
																	and (
																		_1.Parent
																		and _1.Parent.Name == "Twist of Fate"
																	)
																then
																	bR = _1
																	break
																end
															end
														end
														if bR then
															local _0 = ((vector and vector.create or _V3.new))(
																_6.X,
																_6.Y,
																_6.Z
															)
															bR:FireServer(_5, _0)
														end
													end
												end
											end
										end
									end
								end
							else
								_2(_F)
							end
						else
							_2(_F)
						end
					end)
				else
					_2(_F)
				end
				_tkw(0.1)
			end
			_2(_F)
		end)
		_tks(function()
			if _T then
				return
			end
			local _1 = 0
			while activeLoop do
				_tkw(0.1)
				_pc(function()
					local _2 = localPlayer.Character
					if _2 then
						local _3 = ax(_2, "HookedProgress")
						if _3 and _tn(_3) then
							local _2 = _tn(_3)
							if _2 <= 3 and _2 > 0 then
								if u.RevolverAutofarm and (p() and (_0 and _0.RevolverAutofarm)) then
									setRevolverAutofarm(_F)
									showNotification(
										"Revolver Autofarm",
										"Disabled revolver autofarm: HookedProgress reached <= 3.0",
										"info"
									)
									if tick() - _1 > 3 then
										_1 = tick()
										if P then
											_pc(P)
										end
									end
								end
							end
						end
					end
				end)
			end
		end)
		_tks(function()
			if _T then
				return
			end
			local _0 = "Idle"
			local _1 = nil
			local _2 = nil
			local _3 = nil
			local _4 = 0
			local _5 = {}
			local _6 = {}
			local _7 = {}
			local _8 = {}
			local function _9(_0, _1)
				_8[_0] = tick() + (_1 or 25)
			end
			local function _10(_0)
				return _8[_0] and tick() < _8[_0]
			end
			local bR = 0
			local bS = 0
			local bT = nil
			local function bU(_0)
				local _1 = _0:FindFirstChild("ExitLever")
				if _1 then
					local _0 = _1:FindFirstChild("Main")
					if _0 then
						return _0
					end
				end
				for _0, _1 in _ip(_0:GetDescendants()) do
					if _1.Name == "Main" and _1.Parent.Name:find("Lever") then
						return _1
					end
				end
				return nil
			end
			local function bV(_0)
				if not _0 then
					return _F
				end
				local _1 = _0:FindFirstChild("LeftGate", _T)
				local _2 = _0:FindFirstChild("LeftGate-end", _T)
				if _1 and (_2 and (_1:IsA("BasePart") and _2:IsA("BasePart"))) then
					local _0 = ((_1.Position - _2.Position)).Magnitude
					local _3 = _1.CFrame.LookVector:Dot(_2.CFrame.LookVector)
					if _0 < 2 and _3 > 0.98 then
						return _T
					end
				end
				local _3 = _0:FindFirstChild("Box", _T)
				if _3 and (_3:IsA("BasePart") and not _3.CanCollide) then
					return _T
				end
				for _0, _1 in _ip(_0:GetChildren()) do
					if
						_1:IsA("BasePart")
						and (
							_1.Name == "Box"
							or _1.Name == "Door"
							or _1.Name == "Gate"
							or _1.Name == "Bar"
							or _1.Name == "ExitDoor"
						)
					then
						if not _1.CanCollide then
							return _T
						end
					end
				end
				if
					_0:GetAttribute("Opened") == _T
					or _0:GetAttribute("Open") == _T
					or _0:GetAttribute("Opened") == "true"
					or _0:GetAttribute("Open") == "true"
				then
					return _T
				end
				return _F
			end
			local bW = ""
			local bX = 0
			local function bY()
				local _0 = nil
				local _1 = math.huge
				local _2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _2 then
					return nil
				end
				local _3 = { workspace }
				local _4 = workspace:FindFirstChild("Map")
				if _4 then
					_3 = { _4 }
				end
				for _3, _4 in _ip(_3) do
					for _3, _4 in _ip(_4:GetDescendants()) do
						if
							_4:IsA("BasePart")
							and (
								_4.Name == "Fininshline"
								or _4.Name == "Finishline"
								or _sfi(_4.Name:lower(), "finishline")
								or _sfi(_4.Name:lower(), "fininshline")
							)
						then
							local _3 = ((_4.Position - _2.Position)).Magnitude
							if _3 < _1 then
								_1 = _3
								_0 = _4
							end
						end
					end
				end
				return _0
			end
			local function bZ(_0)
				local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return nil
				end
				if #cachedGates == 0 then
					return bY()
				end
				local _2 = {}
				for _0, _1 in _ip(cachedGates) do
					if _1 and (_1.Parent and bV(_1)) then
						_tin(_2, _1)
					end
				end
				if #_2 == 0 then
					return nil
				end
				local _3 = {}
				local _4 = {}
				local _5 = { workspace }
				local _6 = workspace:FindFirstChild("Map")
				if _6 then
					_5 = { _6 }
				end
				for _0, _1 in _ip(_5) do
					for _0, _1 in _ip(_1:GetDescendants()) do
						if
							_1:IsA("BasePart")
							and (
								_1.Name == "Fininshline"
								or _1.Name == "Finishline"
								or _sfi(_1.Name:lower(), "finishline")
								or _sfi(_1.Name:lower(), "fininshline")
							)
						then
							_tin(_4, _1)
						end
					end
				end
				for _0, _1 in _ip(_4) do
					for _0, _2 in _ip(_2) do
						local _4 = _2:FindFirstChildWhichIsA("BasePart") or _2.PrimaryPart
						if
							_1:IsDescendantOf(_2)
							or _1:IsDescendantOf(_2.Parent)
							or (_4 and ((_1.Position - _4.Position)).Magnitude < 150)
						then
							_tin(_3, { finishLine = _1, gate = _2 })
							break
						end
					end
				end
				if #_3 == 0 then
					return bY()
				end
				local _7 = nil
				local _8 = -math.huge
				for _2, _3 in _ip(_3) do
					local _4 = _3.finishLine
					local _5 = _3.gate
					local _6 = _5:FindFirstChildWhichIsA("BasePart") or _5.PrimaryPart or _4
					local _9 = 0
					if _0 and _6 then
						local _1 = ((_6.Position - _0)).Magnitude
						if _1 < 60 then
							_9 = _9 - 10000
						else
							_9 = _9 + _1
						end
					end
					local _10 = ((_4.Position - _1.Position)).Magnitude
					_9 = _9 - (_10 * 0.1)
					if _9 > _8 then
						_8 = _9
						_7 = _4
					end
				end
				return _7
			end
			local function b0(_0)
				if not _0 then
					return _F
				end
				local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return _F
				end
				local _2 = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = _T })
				local _3, _4 = _pc(function()
					_2:ComputeAsync(_1.Position, _0.Position)
				end)
				return _3 and _2.Status == Enum.PathStatus.Success
			end
			local function b1()
				local _0 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _0 then
					return nil
				end
				local _1 = {}
				local _2 = workspace:FindFirstChild("Map")
				if _2 then
					for _0, _2 in _ip(_2:GetDescendants()) do
						if
							_2:IsA("BasePart")
							and (
								_2.Name == "Fininshline"
								or _2.Name == "Finishline"
								or (_2.Name:lower()):find("finishline")
								or (_2.Name:lower()):find("fininshline")
							)
						then
							_tin(_1, _2)
						end
					end
				end
				local _3 = nil
				local _4 = math.huge
				for _1, _2 in _ip(_1) do
					local _5 = PathfindingService:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = _T })
					local _6, _7 = _pc(function()
						_5:ComputeAsync(_0.Position, _2.Position)
					end)
					if _6 and _5.Status == Enum.PathStatus.Success then
						local _1 = ((_2.Position - _0.Position)).Magnitude
						if _1 < _4 then
							_4 = _1
							_3 = _2
						end
					end
				end
				return _3
			end
			local function b2(_1)
				local _2 = localPlayer.Character
				local _3 = _2 and _2:FindFirstChildOfClass("Humanoid")
				local _4 = _2 and _2:FindFirstChild("HumanoidRootPart")
				if not _3 or not _4 then
					return
				end
				local _5 = PathfindingService:CreatePath({
					AgentRadius = 2,
					AgentHeight = 5,
					AgentCanJump = _T,
					AgentJumpHeight = 10,
					AgentMaxSlope = 45,
				})
				local _6, _7 = _pc(function()
					_5:ComputeAsync(_4.Position, _1)
				end)
				if _6 and _5.Status == Enum.PathStatus.Success then
					local _1 = _5:GetWaypoints()
					for _1, _2 in _ip(_1) do
						if not u.AutoFarmSurvivor or _0 ~= "Escaping" then
							break
						end
						_3:MoveTo(_2.Position)
						if _2.Action == Enum.PathWaypointAction.Jump then
							_3.Jump = _T
						end
						local _4 = _F
						local _5 = tick()
						local _6
						_6 = _3.MoveToFinished:Connect(function(_0)
							_4 = _T
							if _6 then
								_6:Disconnect()
							end
						end)
						while not _4 and tick() - _5 < 1.2 do
							_tkw(0.05)
						end
						if _6 then
							_6:Disconnect()
						end
					end
				else
					_3:MoveTo(_1)
				end
			end
			local function b3()
				for _0, _1 in _ip(cachedGates) do
					if _1 and (_1.Parent and (bU(_1) and not bV(_1))) then
						return _T
					end
				end
				return _F
			end
			local function b4(_0)
				if not _0 then
					return _F
				end
				local _1 = _0:FindFirstChildOfClass("ProximityPrompt")
					or _0.Parent:FindFirstChildOfClass("ProximityPrompt")
				if not _1 then
					_pc(function()
						for _0, _2 in _ip(_0.Parent:GetDescendants()) do
							if _2:IsA("ProximityPrompt") then
								_1 = _2
								break
							end
						end
					end)
				end
				if _1 then
					return _1.Enabled
				end
				local _2 = _0:FindFirstChildOfClass("ClickDetector") or _0.Parent:FindFirstChildOfClass("ClickDetector")
				if _2 then
					return _T
				end
				return nil
			end
			local function b5(_0)
				if not _0 then
					return _F
				end
				local _1 = bU(_0)
				if _1 then
					local _0 = b4(_1)
					if _0 ~= nil then
						return _0
					end
				end
				if _0:GetAttribute("Powered") == _T or _0:GetAttribute("Powered") == "true" then
					return _T
				end
				if _1 and (_1:GetAttribute("Powered") == _T or _1:GetAttribute("Powered") == "true") then
					return _T
				end
				local _2 = #cachedGenerators
				local _3 = 0
				for _0, _1 in _ip(cachedGenerators) do
					if _1 and (_1.Parent and isGeneratorCompleted(_1)) then
						_3 = _3 + 1
					end
				end
				local _4 = _2 - _3
				if _2 == 0 then
					return _F
				end
				local _5 = (_2 >= 7) and 2 or 1
				return (_4 <= _5)
			end
			local function b6()
				local _0 = 0
				local _1 = 0
				for _2, _3 in _ip(Players:GetPlayers()) do
					local _4 = _3.Team
					local _5 = _F
					if _4 then
						if
							_4.Name == "Survivors"
							or _4.Name ~= "Killer" and (_4.Name ~= "Spectators" and _4.Name ~= "Spectator")
						then
							_5 = _T
						end
					else
						local _0 = _3.Name:lower()
						if not _0:find("killer") and not _0:find("spectator") then
							_5 = _T
						end
					end
					if _5 then
						_1 = _1 + 1
						local _2 = _3.Character
						if _2 then
							if _2:GetAttribute("vaultspeed") ~= nil or _2:FindFirstChild("vaultspeed") ~= nil then
								_0 = _0 + 1
							end
						end
					end
				end
				local _2 = tick() - (_G.VD_FarmState.lastSurvivorSpawnTime or 0)
				local _3 = _F
				if _2 > 25 then
					_3 = (_0 <= 1)
				else
					_3 = (_1 <= 1)
				end
				if _3 then
					return _T
				end
				for _0, _1 in _ip(cachedGates) do
					if _1 and (_1.Parent and b5(_1)) then
						return _T
					end
				end
				if #cachedGates == 0 then
					local _0 = #cachedGenerators
					if _0 == 0 then
						return _F
					end
					local _1 = 0
					for _0, _2 in _ip(cachedGenerators) do
						if _2 and (_2.Parent and isGeneratorCompleted(_2)) then
							_1 = _1 + 1
						end
					end
					local _2 = _0 - _1
					local _3 = (_0 >= 7) and 2 or 1
					return (_2 <= _3)
				end
				return _F
			end
			local function b7(_0)
				local _1, _2 = getNearestKillerInfo()
				local _3 = bZ(_2)
				if not _3 then
					return _F
				end
				local _4 = 0
				local _5 = 0
				local _6 = _F
				for _0, _1 in _ip(cachedGates) do
					if _1 and (_1.Parent and bU(_1)) then
						_5 = _5 + 1
						if bV(_1) then
							_4 = _4 + 1
							_6 = _T
						end
					end
				end
				local _7 = (_5 > 0 and _4 >= _5)
				local _8 = 0
				for _0, _1 in _ip(Players:GetPlayers()) do
					local _2 = _1.Character
					if _2 then
						if _2:GetAttribute("vaultspeed") ~= nil or _2:FindFirstChild("vaultspeed") ~= nil then
							_8 = _8 + 1
						end
					end
				end
				local _9 = (_8 <= 1)
				local _10 = _6 or _7 or (_5 == 0)
				return _10
			end
			local b8 = nil
			local b9 = nil
			local b_ = nil
			local ca = nil
			local cb = nil
			local function cc()
				local _0 = game:GetService("ReplicatedStorage")
				_pc(function()
					local _1 = _0:WaitForChild("Remotes", 2)
					if _1 then
						local _0 = _1:WaitForChild("Generator", 2)
						if _0 then
							local _1 = _0:WaitForChild("RepairEvent", 2)
							if _1 then
								b8 = _1
							end
						end
						local _2 = _1:WaitForChild("Carry", 2)
						if _2 then
							local _0 = _2:WaitForChild("UnHookEvent", 2)
							if _0 then
								b9 = _0
							end
							if not b9 then
								for _0, _1 in _ip(_2:GetDescendants()) do
									if _sfi(_1.Name:lower(), "unhook") or _sfi(_1.Name:lower(), "rescue") then
										b9 = _1
										break
									end
								end
							end
						end
						if not b9 then
							for _0, _1 in _ip(_1:GetDescendants()) do
								if _1:IsA("RemoteEvent") or _1:IsA("RemoteFunction") then
									local _0 = _1.Name:lower()
									if _sfi(_0, "unhook") or _sfi(_0, "rescue") then
										b9 = _1
										break
									end
								end
							end
						end
						local _3 = _1:WaitForChild("Exit", 2)
						if _3 then
							local _0 = _3:WaitForChild("LeverEvent", 2)
							if _0 then
								b_ = _0
							end
						end
					end
				end)
			end
			local function cd(_0)
				return _5[_0] and tick() < _5[_0]
			end
			local function ce(_0)
				return _7[_0] and tick() < _7[_0]
			end
			local function cf(_0, _1)
				_7[_0] = tick() + (_1 or 25)
			end
			local function cg()
				local _0 = {}
				for _1, _2 in _ip(Players:GetPlayers()) do
					if _2 == localPlayer then
						continue
					end
					local _3 = _2.Team
					local _4 = _3 and _3.Name == "Killer"
					local _5 = _3 and _3.Name == "Survivors"
					if not _3 then
						local _0 = _2.Name:lower()
						if _0:find("killer") then
							_4 = _T
						elseif _0:find("survivor") then
							_5 = _T
						end
					end
					if _4 and (not _5 and (_2.Character and _2.Character:FindFirstChild("HumanoidRootPart"))) then
						_tin(_0, _2)
					end
				end
				return _0
			end
			_G.VD_GetKillers = cg
			local function ch()
				local _0 = math.huge
				local _1 = nil
				local _2 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _2 then
					return _0, nil
				end
				local _3 = {}
				if M then
					_pc(function()
						_3 = M()
					end)
				end
				if not _3 or #_3 == 0 then
					_3 = {}
					for _0, _1 in _ip(cg()) do
						if _1.Character then
							_tin(_3, _1.Character)
						end
					end
				end
				for _3, _4 in _ip(_3) do
					if _4 and _4.Parent then
						local _3 = _4:FindFirstChild("HumanoidRootPart")
						if _3 then
							local _4 = ((_3.Position - _2.Position)).Magnitude
							if _4 < _0 then
								_0 = _4
								_1 = _3.Position
							end
						end
					end
				end
				return _0, _1
			end
			local function ci(_0)
				if not _0 then
					return _F
				end
				for _1, _2 in _ip(Players:GetPlayers()) do
					if _2 ~= localPlayer and (_2.Character and _2.Character:FindFirstChild("HumanoidRootPart")) then
						local _1 = ((_2.Character.HumanoidRootPart.Position - _0.Position)).Magnitude
						if _1 < 4 then
							return _T
						end
					end
				end
				return _F
			end
			local function cj(_0)
				return _0 and (_0:IsA("BasePart") and _sfi(_0.Name:lower(), "generatorpoint") ~= nil)
			end
			local function ck(_0)
				local _1 = nil
				for _0, _2 in _ip(_0:GetChildren()) do
					if _sfi(_2.Name:lower(), "generatorpoint") then
						if not ci(_2) then
							return _2
						else
							_1 = _2
						end
					end
				end
				if _1 then
					return nil
				end
				local _2 = _0:FindFirstChildWhichIsA("BasePart")
				if _2 then
					if not ci(_2) then
						return _2
					end
				end
				if _0:IsA("Model") and _0.PrimaryPart then
					if not ci(_0.PrimaryPart) then
						return _0.PrimaryPart
					end
				end
				return nil
			end
			local function cl(_0)
				if _0:IsA("Model") then
					return _0.PrimaryPart or _0:FindFirstChildWhichIsA("BasePart")
				end
				return _0:FindFirstChildWhichIsA("BasePart")
			end
			local function cm(_0, _1)
				local _2 = cl(_0)
				if _2 then
					return ((_2.Position - _1)).Magnitude
				end
				return math.huge
			end
			local function cn(_0, _1)
				local _2 = workspace:FindFirstChild("Map")
				if not _2 then
					return _F
				end
				for _2, _3 in _ip(_2:GetChildren()) do
					if _3:IsA("Folder") or _3:IsA("Model") then
						for _2, _3 in _ip(_3:GetChildren()) do
							if
								_3:IsA("Model")
								and ((_3.Name:lower()):find("^scp") or (_3.Name:lower()):match("^scp%d+$"))
							then
								local _2 = _3.PrimaryPart or _3:FindFirstChildWhichIsA("BasePart")
								if _2 then
									local _4 = ((_2.Position - _0)).Magnitude
									if _4 <= _1 then
										return _T, _3
									end
								end
							end
						end
					end
					if _3:IsA("Model") and ((_3.Name:lower()):find("^scp") or (_3.Name:lower()):match("^scp%d+$")) then
						local _2 = _3.PrimaryPart or _3:FindFirstChildWhichIsA("BasePart")
						if _2 then
							local _4 = ((_2.Position - _0)).Magnitude
							if _4 <= _1 then
								return _T, _3
							end
						end
					end
				end
				return _F, nil
			end
			local function co(_0, _2, _4)
				local _5 = cl(_0)
				if not _5 then
					return -999999
				end
				local _6 = 9999
				if _2 then
					_6 = ((_5.Position - _2)).Magnitude
					if _6 < 45 then
						return -999999
					end
				end
				local _7, _8 = cn(_5.Position, 15)
				if _7 then
					return -999999
				end
				local _9 = getGeneratorProgress(_0)
				local _10 = (_9 * 15) + (_6 * 2)
				if _1 == _0 then
					_10 = _10 + 1000
				end
				if _3 == _0 then
					_10 = _10 + 500
				end
				return _10
			end
			local function cp(_0)
				local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				local _2 = _1 and _1.Position
				local _3 = nil
				local _4 = -math.huge
				for _1, _5 in _ip(cachedGenerators) do
					if not _5 or not _5.Parent then
						continue
					end
					if isGeneratorCompleted(_5) then
						continue
					end
					if isGeneratorPaused(_5) then
						continue
					end
					if ce(_5) then
						continue
					end
					local _6 = ck(_5)
					if not _6 then
						continue
					end
					local _7 = co(_5, _0, _2)
					if _7 > _4 then
						_4 = _7
						_3 = _5
					end
				end
				return _3
			end
			local function cq()
				local _0 = {}
				local _1 = os.clock()
				for _2, _3 in _ip(Players:GetPlayers()) do
					if _3 == localPlayer then
						continue
					end
					local _4 = _3.Character
					if _4 then
						local _2 = ax(_4, "HookedProgress")
						local _5 = _F
						if _2 and _tn(_2) then
							local _0 = _tn(_2)
							local _4 = _6[_3]
							if not _4 then
								_6[_3] = { lastVal = _0, lastChangeTime = 0 }
							else
								if _4.lastVal ~= _0 then
									_4.lastVal = _0
									_4.lastChangeTime = _1
								end
								if _1 - _4.lastChangeTime < 3 then
									_5 = _T
								end
							end
						else
							_6[_3] = nil
						end
						if _5 then
							_tin(_0, _3)
						end
					end
				end
				return _0
			end
			local function cr(_0)
				local _1 = _0.Character
				if not _1 then
					return nil
				end
				local _2 = _1:FindFirstChild("HumanoidRootPart")
				if not _2 then
					return nil
				end
				local _3 = nil
				local _4 = math.huge
				for _0, _1 in _ip(cachedHooks or {}) do
					if _1 and _1.Parent then
						local _0 = ((_1.Position - _2.Position)).Magnitude
						if _0 < _4 then
							_4 = _0
							_3 = _1
						end
					end
				end
				return _4 < 12 and _3 or nil
			end
			local function cs(_0)
				local _1 = os.clock()
				for _2, _3 in _ip(Players:GetPlayers()) do
					if _3 == localPlayer then
						continue
					end
					if cd(_3) then
						continue
					end
					local _4 = _3.Character
					if _4 then
						local _2 = _F
						local _5 = nil
						local _7 = ax(_4, "IsHooked")
						if _7 ~= nil then
							if _7 == _T then
								_2 = _T
								_5 = cr(_3)
							end
						else
							local _0 = ax(_4, "HookedProgress")
							if _0 and _tn(_0) then
								local _4 = _tn(_0)
								local _7 = _6[_3]
								if not _7 then
									_6[_3] = {
										initialVal = _4,
										lastVal = _4,
										lastChangeTime = _1,
										firstSeenTime = _1,
										decreaseCount = 0,
									}
								else
									if _7.lastVal ~= _4 then
										if _4 < _7.lastVal then
											_7.decreaseCount = _7.decreaseCount + 1
										else
											_7.decreaseCount = 0
											_7.initialVal = _4
											_7.firstSeenTime = _1
										end
										_7.lastVal = _4
										_7.lastChangeTime = _1
									end
									if
										_1 - _7.firstSeenTime >= 1 and (_7.decreaseCount >= 2 and _4 < _7.initialVal)
									then
										if _1 - _7.lastChangeTime < 3 and (_4 > 0 and _4 < 100) then
											_5 = cr(_3)
											if _5 then
												_2 = _T
											end
										end
									end
								end
							else
								_6[_3] = nil
							end
						end
						if _2 and _5 then
							local _1 = _4:FindFirstChild("HumanoidRootPart")
							if _1 and (not _0 or ((_1.Position - _0)).Magnitude > 75) then
								return _5, _5, _3
							end
						end
					end
				end
				return nil, nil, nil
			end
			local function ct()
				if b8 then
					if _2 then
						_pc(function()
							b8:FireServer(_2, _F)
						end)
					end
					if ca and ca ~= _2 then
						_pc(function()
							b8:FireServer(ca, _F)
						end)
					end
				end
				isRepairingRemoteActive = _F
				ca = nil
			end
			local function cu()
				if b_ then
					if _2 then
						_pc(function()
							b_:FireServer(_2, _F)
						end)
					end
					if cb and cb ~= _2 then
						_pc(function()
							b_:FireServer(cb, _F)
						end)
					end
				end
				isGateRemoteActive = _F
				cb = nil
			end
			local function cv()
				ct()
				cu()
				_2 = nil
				_1 = nil
			end
			_G.VD_StopAllInteractions = cv
			_G.VD_TriggerDodgeChangeGen = function()
				if _0 == "Repairing" and _1 then
					cf(_1, 45)
					ct()
					local _3, _4 = ch()
					local _5 = cp(_4)
					if _5 then
						local _3 = ck(_5)
						if _3 then
							local _4 = localPlayer.Character
								and localPlayer.Character:FindFirstChild("HumanoidRootPart")
							if _4 then
								_4.CFrame = _3.CFrame + _vn(0, 1.5, 0)
								_1 = _5
								_2 = _3
								_0 = "Repairing"
								updateStatus("REPAIRING")
								if b8 then
									_pc(function()
										b8:FireServer(_3, _T)
									end)
									isRepairingRemoteActive = _T
									ca = _3
								end
								return _T
							end
						end
					end
					local _6 = nil
					_pc(function()
						if cachedGates and #cachedGates > 0 then
							local _0 = cachedGates[1]
							local _1 = bU(_0)
							if _1 then
								_6 = _1.CFrame
							end
						end
						if not _6 and bZ then
							_6 = bZ()
						end
					end)
					local _7 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
					if _7 and _6 then
						_7.CFrame = _6 + _vn(0, 1.5, 0)
					end
					_1 = nil
					_2 = nil
					_0 = "Idle"
					updateStatus("IDLE")
					return _F
				end
				return _F
			end
			local function cw(_0)
				local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return
				end
				local _2 = isRepairingRemoteActive or isGateRemoteActive
				if _2 then
					ct()
					cu()
					_tkw(0.15)
				end
				lastPreTeleportCFrame = _1.CFrame
				_1.CFrame = _0
			end
			local function cx(_0)
				_G.VD_CurrentFarmState = _0
				if _G.VD_UpdateFarmStatus then
					_pc(function()
						_G.VD_UpdateFarmStatus(_0)
					end)
				end
			end
			while activeLoop do
				_tkw(0.2)
				if _G.VD_DodgeActive then
					continue
				end
				if _0 ~= "Repairing" then
					bS = 0
					bT = nil
				end
				if not isSurvivorFarmAllowed() then
					if _0 ~= "Idle" or isRepairingRemoteActive or isGateRemoteActive then
						cv()
						_0 = "Idle"
					end
					continue
				end
				if not b8 or not b9 or not b_ then
					cc()
				end
				local _4 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _4 then
					cv()
					_0 = "Idle"
					cx("IDLE")
					continue
				end
				local _6, _7 = ch()
				if u.AutoFleeKiller and (_G.VD_IsPremium and (_6 < 35 and _7)) then
					local _3 = nil
					local _4 = -1
					for _0, _1 in _ip(cachedGenerators) do
						if _1 and (_1.Parent and (not isGeneratorCompleted(_1) and not isGeneratorPaused(_1))) then
							local _0 = cl(_1)
							if _0 then
								local _2 = ((_0.Position - _7)).Magnitude
								if _2 > _4 then
									local _0 = ck(_1)
									if _0 then
										_4 = _2
										_3 = _1
									end
								end
							end
						end
					end
					if _3 then
						local _4 = ck(_3)
						if _4 then
							showNotification(
								"Auto Flee",
								"Killer too close! Teleported to furthest generator.",
								"warning"
							)
							cv()
							cw(_4.CFrame + _vn(0, 1.5, 0))
							_1 = _3
							_2 = _4
							_0 = "Repairing"
							cx("REPAIRING")
							if not b8 then
								cc()
							end
							if b8 then
								_pc(function()
									b8:FireServer(_4, _T)
								end)
								isRepairingRemoteActive = _T
								ca = _4
							end
							continue
						end
					end
				end
				if _0 == "Repairing" and _1 then
					local _4 = _F
					if _7 then
						local _0 = cm(_1, _7)
						if _0 < 60 then
							_4 = _T
						end
					end
					if not _4 then
						local _0 = cl(_1)
						if _0 then
							local _1, _2 = cn(_0.Position, 15)
							if _1 then
								_4 = _T
							end
						end
					end
					if _4 then
						cf(_1, 25)
						_3 = _1
						ct()
						_tkw(0.1)
						_1 = nil
						_2 = nil
						_0 = "Idle"
						cx("IDLE")
						continue
					end
				end
				if _0 == "OpeningGate" and _6 < 40 then
					_9(_1, 25)
					cu()
					_tkw(0.1)
					_1 = nil
					_2 = nil
					_0 = "Idle"
					cx("IDLE")
					continue
				end
				if _0 == "Idle" then
					local _6 = bZ(_7)
					if _6 then
						local _3 = 0
						local _4 = 0
						local _5 = _F
						for _0, _1 in _ip(cachedGates) do
							if _1 and (_1.Parent and bU(_1)) then
								_4 = _4 + 1
								if bV(_1) then
									_3 = _3 + 1
									_5 = _T
								end
							end
						end
						local _8 = (_4 > 0 and _3 >= _4)
						local _9 = 0
						for _0, _1 in _ip(Players:GetPlayers()) do
							local _2 = _1.Character
							if _2 then
								if _2:GetAttribute("vaultspeed") ~= nil or _2:FindFirstChild("vaultspeed") ~= nil then
									_9 = _9 + 1
								end
							end
						end
						local _10 = (_9 <= 1)
						local cy = _5 or _8 or (_4 == 0)
						if cy then
							local _3, _4, _5 = cs(_7)
							if _3 and _4 then
							else
								cv()
								_0 = "Escaping"
								_1 = _6
								_2 = _6
								cx("ESCAPING")
								continue
							end
						end
					end
					local _8, _9, cy = cs(_7)
					if _8 and _9 then
						if not b9 then
							cc()
						end
						cv()
						_0 = "Rescuing"
						_1 = cy
						_2 = _9
						cx("RESCUING")
						local _3 = tick()
						local _4 = _F
						while tick() - _3 < 2.5 and activeLoop do
							cw(_9.CFrame + _vn(0, 2, 0))
							if b9 then
								local _0 = _9
								if _0.Name ~= "HookPoint" then
									local _1 = _0.Parent and _0.Parent:FindFirstChild("HookPoint")
									if _1 then
										_0 = _1
									else
										_pc(function()
											for _1, _2 in _ip(_0.Parent:GetDescendants()) do
												if _2.Name == "HookPoint" then
													_0 = _2
													break
												end
											end
										end)
									end
								end
								_pc(function()
									b9:FireServer(_0)
								end)
							end
							_pc(function()
								local _0 = _9.Parent
								local _1 = _9:FindFirstChildOfClass("ProximityPrompt")
								if not _1 and _0 then
									for _0, _2 in _ip(_0:GetDescendants()) do
										if _2:IsA("ProximityPrompt") then
											_1 = _2
											break
										end
									end
								end
								if _1 then
									if fireproximityprompt then
										fireproximityprompt(_1)
									end
								end
							end)
							_tkw(0.25)
							local _0 = cy.Character
								and (ax(cy.Character, "IsHooked") == _T or cy.Character:GetAttribute("IsHooked") == _T)
							if not _0 then
								local _0 = ax(cy.Character, "HookedProgress")
								if not _0 or _tn(_0) == 0 then
									_4 = _T
									break
								end
							end
							local _1, _2 = ch()
							if _1 < 50 then
								break
							end
						end
						if _4 then
						else
							_5[cy] = tick() + 15
						end
						cv()
						_0 = "Idle"
						cx("IDLE")
						continue
					end
					local cz = b6()
					if cz then
						local _3, _5 = nil, math.huge
						for _0, _1 in _ip(cachedGates) do
							if _1 and (_1.Parent and (bU(_1) and (not bV(_1) and not _10(_1)))) then
								local _0 = _1:FindFirstChildWhichIsA("BasePart") or _1.PrimaryPart
								if _0 then
									local _2 = ((_0.Position - _4.Position)).Magnitude
									if _2 < _5 then
										_5 = _2
										_3 = _1
									end
								end
							end
						end
						if not _3 then
							_5 = math.huge
							for _0, _1 in _ip(cachedGates) do
								if _1 and (_1.Parent and (bU(_1) and not bV(_1))) then
									local _0 = _1:FindFirstChildWhichIsA("BasePart") or _1.PrimaryPart
									if _0 then
										local _2 = ((_0.Position - _4.Position)).Magnitude
										if _2 < _5 then
											_5 = _2
											_3 = _1
										end
									end
								end
							end
						end
						if _3 then
							local _4 = bU(_3)
							if _4 then
								if not b_ then
									cc()
								end
								if b_ then
									cv()
									_0 = "OpeningGate"
									_1 = _3
									_2 = _4
									cw(_4.CFrame + _vn(0, 2, 0))
									_tkw(0.2)
									_pc(function()
										b_:FireServer(_4, _T)
									end)
									isGateRemoteActive = _T
									cb = _4
									cx("OPENINGGATE")
									continue
								end
							end
						end
					end
					if not cz then
						local _4 = cp(_7)
						if _4 then
							if not b8 then
								cc()
							end
							if b8 then
								local _5 = ck(_4)
								if _5 then
									cw(_5.CFrame + _vn(0, 1.5, 0))
									_0 = "Repairing"
									_1 = _4
									_2 = _5
									if _3 == _4 then
										_3 = nil
									end
									u.AutoSkillCheck = _T
									if cj(_5) then
										_pc(function()
											b8:FireServer(_5, _T)
										end)
										isRepairingRemoteActive = _T
										ca = _5
									else
										isRepairingRemoteActive = _F
									end
									cx("REPAIRING")
								else
									cx("IDLE")
									_tkw(0.5)
								end
							end
						else
							cx("IDLE")
							_tkw(1)
						end
					else
						cx("IDLE")
						_tkw(0.5)
					end
					continue
				end
				if _0 == "Repairing" then
					if not _1 or not _1.Parent or isGeneratorCompleted(_1) or isGeneratorPaused(_1) then
						ct()
						_tkw(0.1)
						_1 = nil
						_2 = nil
						_0 = "Idle"
						cx("IDLE")
						continue
					end
					if bS == 0 then
						bS = tick()
						local _0 = localPlayer.Character
						bT = _0 and _0:GetAttribute("repairing") or nil
					elseif tick() - bS >= 5 then
						local _3 = localPlayer.Character
						local _4 = _3 and _3:GetAttribute("repairing")
						local _5 = _F
						if _4 and _4 ~= 0 then
							if not bT or _4 ~= bT then
								_5 = _T
							end
						end
						if not _5 then
							ct()
							_tkw(0.1)
							_1 = nil
							_2 = nil
							_0 = "Idle"
							cx("IDLE")
							bS = 0
							bT = nil
							continue
						else
							bS = tick()
							bT = _4
						end
					end
					local _3, _5, _8 = cs(_7)
					if _3 and _5 then
						ct()
						_tkw(0.1)
						_1 = nil
						_2 = nil
						_0 = "Idle"
						cx("IDLE")
						continue
					end
					local _9 = b6()
					if _9 and (b3() or b7(_6)) then
						ct()
						_tkw(0.1)
						_1 = nil
						_2 = nil
						_0 = "Idle"
						cx("IDLE")
						continue
					end
					if not cj(_2) then
						local _0 = ck(_1)
						if cj(_0) then
							_2 = _0
							isRepairingRemoteActive = _F
						end
					end
					local _10 = ((_4.Position - _2.Position)).Magnitude
					if _10 > 10 then
						cw(_2.CFrame + _vn(0, 1.5, 0))
						_tkw(0.2)
						_10 = ((_4.Position - _2.Position)).Magnitude
					end
					if not b8 then
						cc()
					end
					if b8 then
						if _10 <= 10 then
							_pc(function()
								b8:FireServer(_2, _T)
							end)
							isRepairingRemoteActive = _T
							ca = _2
						else
							if isRepairingRemoteActive then
								ct()
							end
						end
					end
				end
				if _0 == "Escaping" then
					local _3 = bZ(_7)
					if _3 then
						_1 = _3
						_2 = _3
						cx("ESCAPING")
						cw(_3.CFrame)
						_tkw(1)
						if not u.AutoFarmAFK then
							u.AutoFarmSurvivor = _F
							if _G.VD_SetFarmToggle then
								_pc(function()
									_G.VD_SetFarmToggle(_F)
								end)
							end
							cv()
							_0 = "Idle"
							cx("OFF")
						else
							cv()
							_0 = "Idle"
							cx("ESCAPED")
							while activeLoop and (localPlayer.Team and localPlayer.Team.Name == "Survivors") do
								cx("ESCAPED")
								_tkw(0.5)
							end
						end
						showNotification("Escape Triggered", "Teleported to finish line successfully!", "success")
					else
						_0 = "Idle"
						cx("IDLE")
					end
					continue
				end
				if _0 == "OpeningGate" then
					if not _1 or not _1.Parent or bV(_1) then
						cu()
						if _1 then
							_8[_1] = nil
						end
						_1 = nil
						_2 = nil
						_0 = "Idle"
						cx("IDLE")
						continue
					end
					local _3 = ((_4.Position - _2.Position)).Magnitude
					if _3 > 10 then
						cw(_2.CFrame + _vn(0, 1.5, 0))
						_tkw(0.2)
						_3 = ((_4.Position - _2.Position)).Magnitude
					end
					if not b_ then
						cc()
					end
					if b_ then
						if _3 <= 10 then
							_pc(function()
								b_:FireServer(_2, _T)
							end)
							isGateRemoteActive = _T
							cb = _2
						else
							if isGateRemoteActive then
								cu()
							end
						end
					end
				end
			end
		end)
		_tks(function()
			if _T then
				return
			end
			local _0 = 0
			local _1 = 0
			while activeLoop do
				_tkw(0.25)
				if u.AutoFleeKiller and (_G.VD_IsPremium and not u.AutoFarmSurvivor) then
					local _2, _3 = _pc(function()
						local _2 = localPlayer.Character
						local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
						if not _3 then
							return
						end
						local _4 = _2:GetAttribute("Knocked") == _T or localPlayer:GetAttribute("Knocked") == _T
						if not _4 and ax then
							_4 = ax(_2, "Knocked") == _T
						end
						local _5 = _2:GetAttribute("IsHooked") == _T or localPlayer:GetAttribute("IsHooked") == _T
						if not _5 and ax then
							_5 = ax(_2, "IsHooked") == _T
						end
						if _4 or _5 then
							return
						end
						local _6 = _3.Position
						local _7 = math.huge
						local _8 = nil
						for _0, _1 in _ip((game:GetService("Players")):GetPlayers()) do
							if _1 == localPlayer then
								continue
							end
							local _2 = _1.Team
							if _2 and (_2.Name == "Killer" and _1.Character) then
								local _0 = _1.Character:FindFirstChild("HumanoidRootPart")
								if _0 then
									local _1 = ((_0.Position - _6)).Magnitude
									if _1 < _7 then
										_7 = _1
										_8 = _0.Position
									end
								end
							end
						end
						if tick() - _1 > 1.5 then
							_1 = tick()
							local _0 = cachedGenerators and #cachedGenerators or 0
						end
						if tick() - _0 < 3 then
							return
						end
						if _7 < 35 and _8 then
							local _1 = nil
							local _2 = -1
							if cachedGenerators then
								for _0, _3 in _ip(cachedGenerators) do
									if _3 and _3.Parent then
										local _0 = _F
										local _4 = _F
										if isGeneratorCompleted then
											local _1, _2 = _pc(isGeneratorCompleted, _3)
											if _1 then
												_0 = _2
											end
										end
										if isGeneratorPaused then
											local _0, _1 = _pc(isGeneratorPaused, _3)
											if _0 then
												_4 = _1
											end
										end
										if not _0 and not _4 then
											local _0 = nil
											if _3:IsA("Model") then
												_0 = _3.PrimaryPart or _3:FindFirstChildWhichIsA("BasePart")
											else
												_0 = _3:FindFirstChildWhichIsA("BasePart")
											end
											if _0 then
												local _4 = ((_0.Position - _8)).Magnitude
												if _4 > _2 then
													_2 = _4
													_1 = _3
												end
											end
										end
									end
								end
							end
							if _1 then
								local _2 = nil
								for _0, _1 in _ip(_1:GetChildren()) do
									if _sfi(_1.Name:lower(), "generatorpoint") then
										_2 = _1
										break
									end
								end
								if not _2 then
									if _1:IsA("Model") then
										_2 = _1.PrimaryPart or _1:FindFirstChildWhichIsA("BasePart")
									else
										_2 = _1:FindFirstChildWhichIsA("BasePart")
									end
								end
								if _2 then
									showNotification(
										"Auto Flee",
										"Killer too close! Teleporting to furthest generator.",
										"warning"
									)
									local _1 = _2.CFrame + _vn(0, 1.5, 0)
									if safeTeleport then
										safeTeleport(_1)
									else
										_3.CFrame = _1
									end
									_0 = tick()
								end
							else
							end
						end
					end)
					if not _2 then
						warn("[Auto Flee Killer Loop Error] " .. _ts(_3))
					end
				end
			end
		end)
		function queueTeleportScript()
			local _0 = queue_on_teleport or (syn and syn.queue_on_teleport)
			if not _0 then
				return
			end
			local _1 = _F
			_pc(function()
				if readfile and (isfile and isfile("roblox_helper.lua")) then
					_1 = _T
				end
			end)
			local _2 = ""
			if _1 then
				_2 =
					'            local success, content = pcall(function() return readfile("roblox_helper.lua") end)\n            if success and content then\n                local fn = loadstring(content)\n                if fn then task.spawn(fn) end\n            end\n        '
			else
				_2 =
					'            local url = ""\n            local success, content = pcall(function() return game:HttpGet(url, true) end)\n            if success and content and #content > 0 then\n                local fn = loadstring(content)\n                if fn then task.spawn(fn) end\n            end\n        '
			end
			_pc(_0, _2)
		end
		function getTimerSeconds()
			local _0 = (game:GetService("Players")).LocalPlayer
			local _1 = _0 and _0:FindFirstChild("PlayerGui")
			local _2 = _1 and _1:FindFirstChild("Spectator")
			local _3 = _2 and _2:FindFirstChild("time")
			local _4 = _3 and _3:FindFirstChild("TimerLabel")
			if _4 and _4:IsA("TextLabel") then
				local _0 = _4.Text
				if _0 then
					if _sfi(_0:lower(), "not enough players") then
						return -1, _0
					end
					local _1, _2 = _smt(_0, "(%d+):(%d+)")
					if _1 and _2 then
						return _tn(_1) * 60 + _tn(_2), _0
					end
				end
			end
			return nil, nil
		end
		function serverHop()
			_pc(queueTeleportScript)
			local _0 = game:GetService("TeleportService")
			local _1 = game:GetService("Players")
			local _2 = game:GetService("HttpService")
			local _3 = game.PlaceId
			local _4 = game.JobId
			local _5 = "https://games.roblox.com/v1/games/" .. (_ts(_3) .. "/servers/Public?sortOrder=Asc&limit=100")
			local _6 = "https://games.roproxy.com/v1/games/" .. (_ts(_3) .. "/servers/Public?sortOrder=Asc&limit=100")
			local _7 = (syn and syn.request)
				or (http and http.request)
				or http_request
				or (fluxus and fluxus.request)
				or request
			local _8, _9 = _F, nil
			if _7 then
				local _0, _1 = _pc(function()
					return _7({
						Url = _5,
						Method = "GET",
						Headers = {
							["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36",
							Accept = "application/json",
						},
					})
				end)
				if _0 and (_1 and (_1.Body and not _sfi(_1.Body, "<!DOCTYPE html>"))) then
					_8 = _T
					_9 = _1.Body
				else
				end
			end
			if not _8 then
				local _0, _1 = _pc(function()
					return game:HttpGet(_5)
				end)
				if _0 and (_1 and not _sfi(_1, "<!DOCTYPE html>")) then
					_8 = _T
					_9 = _1
				else
				end
			end
			if not _8 and _7 then
				local _0, _1 = _pc(function()
					return _7({
						Url = _6,
						Method = "GET",
						Headers = {
							["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36",
							Accept = "application/json",
						},
					})
				end)
				if _0 and (_1 and (_1.Body and not _sfi(_1.Body, "<!DOCTYPE html>"))) then
					_8 = _T
					_9 = _1.Body
				else
				end
			end
			if not _8 then
				local _0, _1 = _pc(function()
					return game:HttpGet(_6)
				end)
				if _0 and (_1 and not _sfi(_1, "<!DOCTYPE html>")) then
					_8 = _T
					_9 = _1
				else
				end
			end
			if _8 and _9 then
				local _5 = nil
				_pc(function()
					_5 = _2:JSONDecode(_9)
				end)
				if _5 and _5.data then
					local _6 = _5.data
					if #_6 > 0 then
						local _0 = _6[1]
						local _1 = "N/A"
						_pc(function()
							_1 = _2:JSONEncode(_0)
						end)
					end
					local _7 = {}
					for _0, _1 in _ip(_6) do
						local _2 = (_ts(_1.id) == _ts(_4))
						if _1.playing and (_1.maxPlayers and not _2) then
							if _1.playing >= 3 and _1.playing < _1.maxPlayers then
								_tin(_7, _1)
							end
						end
					end
					if #_7 == 0 then
						for _0, _1 in _ip(_6) do
							local _2 = (_ts(_1.id) == _ts(_4))
							if _1.playing and (_1.playing < _1.maxPlayers and not _2) then
								_tin(_7, _1)
							end
						end
					end
					if #_7 > 0 then
						table.sort(_7, function(_0, _1)
							return (_0.playing or 0) > (_1.playing or 0)
						end)
						local _2 = _mn(5, #_7)
						local _4 = _7[math.random(1, _2)]
						if _4 and _4.id then
							local _2 = _pc(function()
								_0:TeleportToPlaceInstance(_3, _4.id, _1.LocalPlayer)
							end)
							if _2 then
								return
							end
						end
					end
				else
					if not _5 then
					else
					end
				end
			else
			end
			_pc(function()
				_0:Teleport(_3, _1.LocalPlayer)
			end)
		end
		_tks(function()
			if _T then
				return
			end
			local _0 = _F
			local _1 = tick()
			local function _2(_0)
				_G.VD_CurrentFarmState = _0
				if _G.VD_UpdateFarmStatus then
					_pc(function()
						_G.VD_UpdateFarmStatus(_0)
					end)
				end
			end
			local function _3(_1, _3)
				if _1 == -1 or (_3 and _sfi(_3:lower(), "not enough players")) then
					local _1 = _T
					for _3 = 1, 5, 1 do
						if not u.AutoServerHopEscape or _0 then
							break
						end
						_2("WAITING (Lobby " .. (((5 - _3) + 1) .. "s)"))
						_tkw(1)
						local _4, _5 = getTimerSeconds()
						if not (_4 == -1 or (_5 and _sfi(_5:lower(), "not enough players"))) then
							_1 = _F
							break
						end
					end
					if _1 and (u.AutoServerHopEscape and not _0) then
						return _T
					end
				end
				return _F
			end
			while activeLoop do
				_tkw(1)
				if u.AutoServerHopEscape then
					local _4 = tick() - _1
					if _4 < 5 then
						local _0 = screenGui:FindFirstChild("KAT_StopHopButton")
						if not _0 then
							_0 = _iw("TextButton")
							_0.Name = "KAT_StopHopButton"
							_0.Size = _un(0, 200, 0, 40)
							_0.Position = _un(0.5, -100, 0.15, 0)
							_0.BackgroundColor3 = _cr(15, 15, 15)
							_0.BackgroundTransparency = 0.8
							_0.Text = "STOP AUTO HOP"
							_0.TextColor3 = _cr(255, 60, 60)
							_0.Font = Enum.Font.GothamBold
							_0.TextSize = 16
							_0.TextStrokeTransparency = 0
							_0.TextStrokeColor3 = _cr(0, 0, 0)
							_0.AutoButtonColor = _F
							_0.Active = _T
							_0.ZIndex = 9999
							local _1 = _iw("UICorner", _0)
							_1.CornerRadius = UDim.new(0, 8)
							local _3 = _iw("UIStroke", _0)
							_3.Color = _cr(255, 60, 60)
							_3.Thickness = 1.5
							_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							_0.MouseEnter:Connect(function()
								_0.BackgroundTransparency = 0.5
								_3.Color = _cr(255, 100, 100)
							end)
							_0.MouseLeave:Connect(function()
								_0.BackgroundTransparency = 0.8
								_3.Color = _cr(255, 60, 60)
							end)
							_0.Parent = screenGui
							_0.MouseButton1Click:Connect(function()
								u.AutoServerHopEscape = _F
								bp(_F)
								_pc(saveSettings)
								_2("OFF")
								showNotification("Auto Hop Disabled", "Server Hop Escape has been disabled.", "info")
								_0:Destroy()
							end)
						end
						local _1 = game:GetService("UserInputService")
						local _3 = _F
						_pc(function()
							if _1:IsKeyDown(Enum.KeyCode.Backspace) or _1:IsKeyDown(Enum.KeyCode.Delete) then
								_3 = _T
							end
						end)
						if _3 then
							u.AutoServerHopEscape = _F
							bp(_F)
							_pc(saveSettings)
							_2("OFF")
							showNotification("Auto Hop Disabled", "Disabled via cancel key.", "info")
							if _0 then
								_pc(function()
									_0:Destroy()
								end)
							end
							continue
						end
						_2("INITIALIZING (" .. (math.ceil(5 - _4) .. "s) [Press Delete or Red Button to Stop]"))
						continue
					else
						local _0 = screenGui:FindFirstChild("KAT_StopHopButton")
						if _0 then
							_pc(function()
								_0:Destroy()
							end)
						end
					end
					if _0 then
						_2("ESCAPED (Waiting Hop)")
						_tkw(2)
						continue
					end
					local _5 = localPlayer.Team
					local _6 = _5 and _5.Name == "Survivors"
					local _7 = localPlayer.Character
					local _8 = _7 and _7:FindFirstChild("HumanoidRootPart")
					if not (_6 and _8) then
						local _0, _1 = getTimerSeconds()
						if _0 or _1 then
							if _3(_0, _1) then
								_2("HOPPING (Lobby)")
								serverHop()
								_tkw(10)
								continue
							elseif _0 == -1 or (_1 and _sfi(_1:lower(), "not enough players")) then
								continue
							end
							local _4 = (_1 == "00:00" or _0 == 0)
							local _5 = (_0 and _0 < 90)
							if _4 or _5 then
								_2("WAITING FOR GAME (" .. (_ts(_1) .. ")"))
							else
								_2("HOPPING (Time: " .. (_ts(_1) .. ")"))
								serverHop()
								_tkw(10)
								continue
							end
						else
							_2("WAITING FOR TIMER")
						end
					end
					local _9 = _F
					local _10 = localPlayer.Team
					local bR = _10 and _10.Name == "Survivors"
					local bS = localPlayer.Character
					local bT = bS and bS:FindFirstChild("HumanoidRootPart")
					if bR and bT then
						_9 = _T
					end
					if _9 and (u.AutoServerHopEscape and not _0) then
						local _1 = _G.VD_FarmState.lastSurvivorSpawnTime
						if (_1 or 0) == 0 then
							_1 = tick()
						end
						local _3 = 13
						while _T do
							if not u.AutoServerHopEscape or _0 then
								break
							end
							local _4 = tick() - _1
							if _4 >= _3 then
								break
							end
							local _5 = math.ceil(_3 - _4)
							_2("PREPARING ESCAPE (" .. (_5 .. "s)"))
							_tkw(0.5)
						end
						if u.AutoServerHopEscape and not _0 then
							_2("ESCAPING")
							local _1 = localPlayer.Character
							local _3 = _1 and _1:FindFirstChild("HumanoidRootPart")
							if _3 then
								local _1 = nil
								local _4 = math.huge
								for _0, _2 in _ip(workspace:GetDescendants()) do
									if
										_2:IsA("BasePart")
										and (
											_2.Name == "Fininshline"
											or _2.Name == "Finishline"
											or (_2.Name:lower()):find("finishline")
											or (_2.Name:lower()):find("fininshline")
										)
									then
										local _0 = ((_2.Position - _3.Position)).Magnitude
										if _0 < _4 then
											_4 = _0
											_1 = _2
										end
									end
								end
								if _1 then
									if _G.VD_StopAllInteractions then
										_pc(_G.VD_StopAllInteractions)
										_tkw(0.15)
									end
									_3.CFrame = _1.CFrame
									showNotification("Auto Hop Escape", "Teleported to escape line!", "success")
									_0 = _T
									_2("ESCAPED")
								else
									showNotification("Auto Hop Escape", "Finish Line not found!", "error")
									_2("ESCAPE FAILED")
								end
							end
							if _0 then
								for _0 = 1, 15, 1 do
									if not u.AutoServerHopEscape then
										break
									end
									_2("POST-ESCAPE HOP (" .. (((15 - _0) + 1) .. "s)"))
									_tkw(1)
								end
								if u.AutoServerHopEscape then
									_2("HOPPING SERVER")
									serverHop()
									_tkw(10)
								end
							end
						end
					end
				else
					_0 = _F
					local _1 = screenGui:FindFirstChild("KAT_StopHopButton")
					if _1 then
						_pc(function()
							_1:Destroy()
						end)
					end
				end
			end
		end)
		_tks(function()
			if _T then
				return
			end
			while activeLoop do
				if u.AntiWiggle and _G.VD_IsPremium then
					_pc(function()
						local _0 = localPlayer:GetAttribute("IsCarrying") == _T
							or (localPlayer.Character and localPlayer.Character:GetAttribute("IsCarrying") == _T)
						if _0 then
							local _0 = nil
							for _1, _2 in _ip(Players:GetPlayers()) do
								if _2 == localPlayer then
									continue
								end
								local _3 = _2.Character
								if
									_2:GetAttribute("IsCarried") == _T or (_3 and _3:GetAttribute("IsCarried") == _T)
								then
									_0 = _2
									break
								end
							end
							if _0 then
								local _1 = _0.Character
								local _2 = _0:GetAttribute("RemainingCarryTime")
									or (_1 and _1:GetAttribute("RemainingCarryTime"))
									or localPlayer:GetAttribute("RemainingCarryTime")
									or (
										localPlayer.Character
										and localPlayer.Character:GetAttribute("RemainingCarryTime")
									)
								if _2 and (type(_2) == "number" and _2 <= 1) then
									local _0 = (
										((game:GetService("ReplicatedStorage")):WaitForChild("Remotes")):WaitForChild(
											"Carry"
										)
									):WaitForChild("DropSurvivorEvent")
									if _0 then
										_0:FireServer()
										showNotification(
											"Anti Wiggle",
											"Auto-dropped survivor to reset wiggle!",
											"success"
										)
									end
								end
							end
						end
					end)
				end
				_tkw(0.05)
			end
		end)
		_G.VD_KillerFarmState = _G.VD_KillerFarmState or {}
		_G.VD_KillerFarmState.grabRetries = _G.VD_KillerFarmState.grabRetries or 0
		_G.VD_KillerFarmState.isHooking = _G.VD_KillerFarmState.isHooking or _F
		_G.VD_KillerFarmState.lastHookRemoteTime = _G.VD_KillerFarmState.lastHookRemoteTime or 0
		_G.VD_KillerFarmState.hookedBlacklist = _G.VD_KillerFarmState.hookedBlacklist or {}
		_G.VD_KillerFarmState.lastGrabTime = _G.VD_KillerFarmState.lastGrabTime or 0
		_tks(function()
			if _T then
				return
			end
			local _0 = nil
			local function _1()
				local _0 = localPlayer.Character
				local _1 = localPlayer:GetAttribute("IsCarrying") == _T or (_0 and _0:GetAttribute("IsCarrying") == _T)
				if _1 then
					local _0 = _F
					for _1, _2 in _ip(Players:GetPlayers()) do
						if _2 ~= localPlayer then
							local _1 = _2.Character
							if
								_2:GetAttribute("IsCarried") == _T
								or (_1 and _1:GetAttribute("IsCarried") == _T)
								or (ax and (_1 and ax(_1, "IsCarried") == _T))
							then
								_0 = _T
								break
							end
						end
					end
					if not _0 then
						local _0 = _G.VD_KillerFarmState.lastGrabTime or 0
						if tick() - _0 > 4 then
							_1 = _F
						end
					end
				end
				return _1
			end
			local function _2(_0, _1)
				local _2 = tick()
				local _3 = _G.VD_KillerFarmState.hookedBlacklist
				if _3[_0] and _2 < _3[_0] then
					return _T
				elseif _3[_0] then
					_3[_0] = nil
				end
				if _0:GetAttribute("IsOccupied") == _T or _0:GetAttribute("Occupied") == _T then
					return _T
				end
				local _4 = _0.Parent
				if _4 then
					if _4:GetAttribute("IsOccupied") == _T or _4:GetAttribute("Occupied") == _T then
						return _T
					end
				end
				for _2, _3 in _ip(Players:GetPlayers()) do
					if _3 == localPlayer or _3 == _1 then
						continue
					end
					local _4 = _3.Character
					if not _4 then
						continue
					end
					local _5 = _4:FindFirstChild("HumanoidRootPart")
					if not _5 then
						continue
					end
					local _6 = ((_5.Position - (localPlayer.Character and (localPlayer.Character:FindFirstChild(
						"HumanoidRootPart"
					) and localPlayer.Character.HumanoidRootPart.Position) or _5.Position))).Magnitude
					local _7 = _3:GetAttribute("IsCarried") == _T
						or _4:GetAttribute("IsCarried") == _T
						or (ax and ax(_4, "IsCarried") == _T)
						or _6 < 4
					if _7 then
						continue
					end
					local _8 = _4:GetAttribute("IsHooked") == _T
						or _3:GetAttribute("IsHooked") == _T
						or (ax and ax(_4, "IsHooked") == _T)
					local _9 = ((_5.Position - _0.Position)).Magnitude
					if _8 and _9 < 15 then
						return _T
					end
					if not _8 and _9 < 8 then
						return _T
					end
				end
				return _F
			end
			local function _3(_0, _1)
				local _3 = nil
				local _4 = math.huge
				for _5, _6 in _ip(cachedHooks) do
					local _7 = _6:IsA("BasePart") and _6
						or _6.PrimaryPart
						or _6:FindFirstChild("HookPoint", _T)
						or _6:FindFirstChild("Handle", _T)
						or _6:FindFirstChildWhichIsA("BasePart", _T)
					if _7 and not _2(_7, _1) then
						local _1 = ((_7.Position - _0)).Magnitude
						if _1 < _4 then
							_4 = _1
							_3 = _7
						end
					end
				end
				return _3
			end
			local function _4()
				local _0 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _0 then
					return nil
				end
				local _1 = nil
				local _2 = math.huge
				for _3, _4 in _ip(Players:GetPlayers()) do
					if _4 == localPlayer then
						continue
					end
					local _5 = _4.Team
					local _6 = _F
					if _5 then
						if
							_5.Name == "Survivors"
							or _5.Name ~= "Killer" and (_5.Name ~= "Spectators" and _5.Name ~= "Spectator")
						then
							_6 = _T
						end
					else
						_6 = _T
					end
					if _6 then
						local _3 = _4.Character
						local _5 = _3 and _3:FindFirstChild("HumanoidRootPart")
						local _6 = _3 and _3:FindFirstChildOfClass("Humanoid")
						if _5 and (_6 and _6.Health > 0) then
							local _6 = _3:GetAttribute("IsHooked") == _T or ax(_3, "IsHooked") == _T
							if not _6 then
								local _3 = ((_5.Position - _0.Position)).Magnitude
								if _3 < _2 then
									_2 = _3
									_1 = _4
								end
							end
						end
					end
				end
				return _1
			end
			local function _5(_0)
				_G.VD_CurrentFarmState = _0
				if _G.VD_UpdateFarmStatus then
					_pc(function()
						_G.VD_UpdateFarmStatus(_0)
					end)
				end
			end
			while activeLoop do
				local _2 = 0.15
				if not isKillerFarmAllowed() then
					_tkw(_2)
					continue
				end
				local _6 = localPlayer.Character
				local _7 = _1()
				if not _7 then
					_2 = 0.08
				else
					_2 = 0.15
				end
				local _8, _9 = _pc(function()
					local _2 = _6 and _6:FindFirstChild("HumanoidRootPart")
					if not _2 then
						return
					end
					if _7 then
						if not _G.VD_KillerFarmState.wasCarrying then
							_G.VD_KillerFarmState.wasCarrying = _T
							_tkw(2)
							_6 = localPlayer.Character
							_2 = _6 and _6:FindFirstChild("HumanoidRootPart")
							_7 = _1()
							if not _7 or not _2 then
								return
							end
						end
						_5("CARRYING")
						if not _G.VD_KillerFarmState.isHooking then
							local _1 = _3(_2.Position, _0)
							if _1 then
								_G.VD_KillerFarmState.isHooking = _T
								local _0 = _1.Position
								local _3 = ((_2.Position - _0)).Magnitude
								if _3 > 4 then
									_2.CFrame = _cf(_0 + _vn(0, 1.5, 1.8), _0)
									_pc(function()
										workspace.CurrentCamera.CFrame =
											_cf(workspace.CurrentCamera.CFrame.Position, _0)
									end)
									_tkw(0.5)
								end
								local _4 = ((game:GetService("ReplicatedStorage")):WaitForChild("Remotes")):WaitForChild(
									"Carry"
								)
								local _6 = _4:WaitForChild("HookEvent", 2)
								local _7 = _4:WaitForChild("HookCommit", 2)
								_5("HANGING")
								local _8 = tick()
								local _9 = _8 - (_G.VD_KillerFarmState.lastHookRemoteTime or 0)
								if _9 >= 2 then
									_G.VD_KillerFarmState.lastHookRemoteTime = _8
									if _6 then
										_pc(function()
											_6:FireServer(_1)
										end)
									end
									_tkw(0.15)
									if _7 then
										_pc(function()
											_7:FireServer(_1)
										end)
									end
									_tkw(0.15)
								end
								local _10 = _1.Parent
								local bR = _1:FindFirstChildOfClass("ProximityPrompt")
								if not bR and _10 then
									bR = _10:FindFirstChildOfClass("ProximityPrompt")
									if not bR then
										for _0, _1 in _ip(_10:GetDescendants()) do
											if _1:IsA("ProximityPrompt") then
												bR = _1
												break
											end
										end
									end
								end
								if bR then
									_pc(function()
										fireproximityprompt(bR)
									end)
									_tkw(0.15)
								end
								local bS = tick()
								local bT = _F
								while tick() - bS < 2 do
									local _0 = localPlayer.Character
									local _1 = localPlayer:GetAttribute("IsCarrying") == _T
										or (_0 and _0:GetAttribute("IsCarrying") == _T)
									if not _1 then
										bT = _T
										break
									end
									_tkw(0.1)
								end
								if not bT then
									_G.VD_KillerFarmState.hookedBlacklist[_1] = tick() + 8
								end
								_G.VD_KillerFarmState.isHooking = _F
								_G.VD_KillerFarmState.lastHookRemoteTime = 0
								_G.VD_KillerFarmState.grabRetries = 0
							else
								_5("IDLE")
								_tkw(0.5)
							end
						end
					else
						_G.VD_KillerFarmState.wasCarrying = _F
						_G.VD_KillerFarmState.isHooking = _F
						local _1 = _4()
						if _1 then
							_0 = _1
							local _3 = _1.Character
							local _4 = _3 and _3:FindFirstChild("HumanoidRootPart")
							local _7 = _3 and _3:FindFirstChildOfClass("Humanoid")
							if _4 and (_7 and _7.Health > 0) then
								local _0 = _3:GetAttribute("Knocked") == _T or _1:GetAttribute("Knocked") == _T
								if not _0 then
									_5("HUNTING")
									local _0 = _4.Position
									local _1 = _4.CFrame.LookVector
									local _3 = (_vn(_1.X, 0, _1.Z)).Unit
									local _6 = _0 - _3 * 1.2
									_2.CFrame = _cf(_6, _0)
									_pc(function()
										workspace.CurrentCamera.CFrame =
											_cf(workspace.CurrentCamera.CFrame.Position, _0)
									end)
									local _7 = ((game:GetService("ReplicatedStorage")):WaitForChild("Remotes")):WaitForChild(
										"Attacks"
									)
									local _8 = _7:WaitForChild("Lunge", 2)
									local _9 = _7:WaitForChild("BasicAttack", 2)
									if _8 then
										_pc(function()
											_8:FireServer()
										end)
									end
									if _9 then
										_pc(function()
											_9:FireServer()
										end)
									end
									_G.VD_KillerFarmState.grabRetries = 0
								else
									_5("CARRYING")
									_2.CFrame = _4.CFrame
									_tkw(0.15)
									local _0 = (
										((game:GetService("ReplicatedStorage")):WaitForChild("Remotes")):WaitForChild(
											"Carry"
										)
									):WaitForChild("CarrySurvivorEvent", 2)
									if _0 then
										_pc(function()
											_0:FireServer(_3)
										end)
									end
									_tkw(0.2)
									local _1 = localPlayer:GetAttribute("IsCarrying") == _T
										or (_6 and _6:GetAttribute("IsCarrying") == _T)
									if _1 then
										_G.VD_KillerFarmState.lastGrabTime = tick()
									else
										_G.VD_KillerFarmState.grabRetries = (_G.VD_KillerFarmState.grabRetries or 0) + 1
										if (_G.VD_KillerFarmState.grabRetries or 0) >= 3 then
											_G.VD_KillerFarmState.grabRetries = 0
											_tkw(0.5)
										end
									end
								end
							else
								_5("IDLE")
							end
						else
							_5("IDLE")
						end
					end
				end)
				if not _8 and _9 then
					warn("[Killer Farm Error]: " .. _ts(_9))
				end
				_tkw(_2)
			end
		end)
		do
			local _0 = nil
			local _1 = nil
			local _2 = nil
			ar = function()
				if not n then
					return
				end
				if mobileFloatingButtons then
					for _0, _1 in _pr(mobileFloatingButtons) do
						_pc(function()
							_1:Destroy()
						end)
					end
					table.clear(mobileFloatingButtons)
				end
				if u.MobileButtons then
					for _0, _1 in _pr(u.MobileButtons) do
						if _1 and (_1 ~= "" and _1 ~= "None") then
							_pc(createOrUpdateMobileFloatingButton, _0, _1)
						end
					end
				end
			end
		end
		function updateMobileAimbotButton()
			local _0 = u.RevolverAimbot.Enabled
			if _0 and n then
				if not ac or not ac.Parent then
					if ac then
						_pc(function()
							ac:Destroy()
						end)
					end
					local _0 = _iw("ScreenGui")
					_0.Name = "KAT_MobileAimbotGui"
					_0.ResetOnSpawn = _F
					_0.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
					_pc(function()
						_0.Parent = guiParent
					end)
					if not _0.Parent then
						_0.Parent = billboardParent
					end
					local _1 = _iw("TextButton")
					_1.Name = "AimbotButton"
					_1.Size = _un(0, 75, 0, 75)
					_1.Position = _un(0.8, -37, 0.55, -37)
					_1.BackgroundColor3 = ad and _cr(0, 180, 255) or _cr(0, 0, 0)
					_1.BackgroundTransparency = ad and 0.3 or 0.5
					_1.Text = "AIM"
					_1.TextColor3 = _cr(255, 255, 255)
					_1.Font = Enum.Font.GothamBold
					_1.TextSize = 16
					_1.Parent = _0
					local _2 = _iw("UICorner")
					_2.CornerRadius = UDim.new(0.5, 0)
					_2.Parent = _1
					local _3 = _iw("UIStroke")
					_3.Thickness = 2
					_3.Color = _cr(255, 255, 255)
					_3.Transparency = 0.3
					_3.Parent = _1
					local _4 = nil
					local _5 = nil
					local _6 = _F
					local _7 = nil
					_1.InputBegan:Connect(function(_0)
						if
							_0.UserInputType == Enum.UserInputType.Touch
							or _0.UserInputType == Enum.UserInputType.MouseButton1
						then
							_4 = _0.Position
							_5 = _1.Position
							_6 = _F
							local _2
							_2 = _0.Changed:Connect(function()
								if _0.UserInputState == Enum.UserInputState.End then
									_4 = nil
									_7 = nil
									if _2 then
										_2:Disconnect()
									end
									if not _6 then
										ad = not ad
										if ad then
											_1.BackgroundColor3 = _cr(0, 180, 255)
											_1.BackgroundTransparency = 0.3
										else
											_1.BackgroundColor3 = _cr(0, 0, 0)
											_1.BackgroundTransparency = 0.5
										end
									end
								end
							end)
						end
					end)
					_1.InputChanged:Connect(function(_0)
						if
							_0.UserInputType == Enum.UserInputType.Touch
							or _0.UserInputType == Enum.UserInputType.MouseMovement
						then
							_7 = _0
						end
					end)
					registerConnection(UserInputService.InputChanged:Connect(function(_0)
						if _0 == _7 and _4 then
							local _2 = _0.Position - _4
							if _2.Magnitude > 5 then
								_6 = _T
							end
							_1.Position = _un(_5.X.Scale, _5.X.Offset + _2.X, _5.Y.Scale, _5.Y.Offset + _2.Y)
						end
					end))
					ac = _0
				else
					ac.Enabled = _T
					local _0 = ac:FindFirstChild("AimbotButton")
					if _0 then
						_0.BackgroundColor3 = ad and _cr(0, 180, 255) or _cr(0, 0, 0)
						_0.BackgroundTransparency = ad and 0.3 or 0.5
					end
				end
			else
				if ac then
					ac.Enabled = _F
					ad = _F
				end
			end
		end
		function getClosestPlayerToMouse()
			local _0 = nil
			local _1 = u.RevolverAimbot.Radius or 150
			local _2 = workspace.CurrentCamera
			if not _2 then
				return nil
			end
			local _3 = UserInputService:GetMouseLocation()
			if n then
				_3 = _v2(_2.ViewportSize.X / 2, _2.ViewportSize.Y / 2)
			end
			local _4 = localPlayer.Team
			for _5, _6 in _ip(Players:GetPlayers()) do
				if _6 == localPlayer then
					continue
				end
				if _4 and _6.Team == _4 then
					continue
				end
				local _7 = _6.Character
				local _8 = _7 and _7:FindFirstChildOfClass("Humanoid")
				local _9 = _7 and _7:FindFirstChild(u.RevolverAimbot.TargetPart)
					or (_7 and _7:FindFirstChild("HumanoidRootPart"))
				if _7 and (_8 and (_8.Health > 0 and _9)) then
					local _4, _5 = _2:WorldToViewportPoint(_9.Position)
					if _5 then
						local _2 = ((_v2(_4.X, _4.Y) - _3)).Magnitude
						if _2 < _1 then
							_1 = _2
							_0 = _9
						end
					end
				end
			end
			return _0
		end
		function updateFOVCircle()
			local _0 = u.RevolverAimbot.ShowFOV
			local _1 = u.RevolverAimbot.Radius or 150
			local _2 = workspace.CurrentCamera
			if not _2 then
				return
			end
			local _3 = UserInputService:GetMouseLocation()
			if n then
				_3 = _v2(_2.ViewportSize.X / 2, _2.ViewportSize.Y / 2)
			end
			_pc(function()
				if not Y or not Y.Parent then
					if Y then
						_pc(function()
							Y:Destroy()
						end)
					end
					Y = _iw("ScreenGui")
					Y.Name = "KAT_AimbotFOVScreenGui"
					Y.IgnoreGuiInset = _T
					Y.ResetOnSpawn = _F
					if n then
						Y.Parent = billboardParent
					else
						_pc(function()
							Y.Parent = guiParent
						end)
						if not Y.Parent then
							Y.Parent = billboardParent
						end
					end
					Z = _iw("Frame")
					Z.AnchorPoint = _v2(0.5, 0.5)
					Z.BackgroundTransparency = 1
					Z.Active = _F
					Z.Selectable = _F
					Z.Parent = Y
					local _0 = _iw("UICorner", Z)
					_0.CornerRadius = UDim.new(0.5, 0)
					local _1 = _iw("UIStroke", Z)
					_1.Thickness = 1.5
					_1.Color = UI.Accent
					_1.Transparency = 0.4
				end
				if _0 then
					Z.Position = _un(0, _3.X, 0, _3.Y)
					Z.Size = _un(0, _1 * 2, 0, _1 * 2)
					Y.Enabled = _T
				else
					Y.Enabled = _F
				end
			end)
		end
		function updateCrosshair()
			local _0 = u.ShowCrosshair or (u.RevolverAimbot and u.RevolverAimbot.ShowCrosshair)
			local _1 = u.CrosshairStyle or (u.RevolverAimbot and u.RevolverAimbot.CrosshairStyle) or "Classic"
			local _2 = u.CrosshairColor or _cr(0, 255, 255)
			local _3 = u.CrosshairSize or 10
			local _4 = _3 / 10
			_pc(function()
				if aa then
					_pc(function()
						aa:Destroy()
					end)
					aa = nil
				end
				if not _0 then
					return
				end
				aa = _iw("ScreenGui")
				aa.Name = "KAT_CrosshairScreenGui"
				aa.IgnoreGuiInset = _T
				aa.ResetOnSpawn = _F
				if n then
					aa.Parent = billboardParent
				else
					_pc(function()
						aa.Parent = guiParent
					end)
					if not aa.Parent then
						aa.Parent = billboardParent
					end
				end
				local _3 = _iw("Frame")
				_3.Name = "CenterContainer"
				_3.Size = _un(0, 0, 0, 0)
				_3.Position = _un(0.5, 0, 0.5, 0)
				_3.AnchorPoint = _v2(0.5, 0.5)
				_3.BackgroundTransparency = 1
				_3.Parent = aa
				local _5 = (_1 == "Tactical" or _1 == "Dot" or _1 == "Dot & Circle")
				local _6 = (_1 == "Tactical" or _1 == "Circle" or _1 == "Dot & Circle")
				local _7 = (_1 == "Tactical" or _1 == "Classic")
				if _5 then
					local _0 = _mx(2, math.round(3 * _4))
					local _1 = _iw("Frame")
					_1.Name = "CenterDot"
					_1.Size = _un(0, _0, 0, _0)
					_1.Position = _un(0, -_0 / 2, 0, -_0 / 2)
					_1.BackgroundColor3 = _2
					_1.BorderSizePixel = 0
					_1.Parent = _3
					local _5 = _iw("UICorner", _1)
					_5.CornerRadius = UDim.new(0.5, 0)
					local _6 = _iw("UIStroke", _1)
					_6.Thickness = 1
					_6.Color = _cr(0, 0, 0)
				end
				if _6 then
					local _0 = (_1 == "Circle") and 12 or 14
					local _5 = _mx(6, math.round(_0 * _4))
					local _6 = _5 + 2
					local _7 = _iw("Frame")
					_7.Name = "GapCircle"
					_7.Size = _un(0, _5, 0, _5)
					_7.Position = _un(0, -_5 / 2, 0, -_5 / 2)
					_7.BackgroundTransparency = 1
					_7.Parent = _3
					local _8 = _iw("UICorner", _7)
					_8.CornerRadius = UDim.new(0.5, 0)
					local _9 = _iw("UIStroke", _7)
					_9.Thickness = _mx(1, 1.2 * _4)
					_9.Color = _2
					local _10 = _iw("Frame")
					_10.Name = "ShadowCircle"
					_10.Size = _un(0, _6, 0, _6)
					_10.Position = _un(0, -_6 / 2, 0, -_6 / 2)
					_10.BackgroundTransparency = 1
					_10.Parent = _3
					local bR = _iw("UICorner", _10)
					bR.CornerRadius = UDim.new(0.5, 0)
					local bS = _iw("UIStroke", _10)
					bS.Thickness = 1
					bS.Color = _cr(0, 0, 0)
					bS.Transparency = 0.5
				end
				if _7 then
					local _0 = _mx(1, math.round(1.5 * _4))
					local _5 = _0 / 2
					local _6 = {}
					if _1 == "Tactical" then
						local _1 = _mx(2, math.round(4 * _4))
						local _2 = _mx(4, math.round(9 * _4))
						_6 = {
							{ Size = _un(0, _0, 0, _1), Position = _un(0, -_5, 0, -(_2 + _1)) },
							{ Size = _un(0, _0, 0, _1), Position = _un(0, -_5, 0, _2) },
							{ Size = _un(0, _1, 0, _0), Position = _un(0, -(_2 + _1), 0, -_5) },
							{ Size = _un(0, _1, 0, _0), Position = _un(0, _2, 0, -_5) },
						}
					else
						local _1 = _mx(3, math.round(8 * _4))
						local _2 = _mx(1, math.round(2 * _4))
						_6 = {
							{ Size = _un(0, _0, 0, _1), Position = _un(0, -_5, 0, -(_2 + _1)) },
							{ Size = _un(0, _0, 0, _1), Position = _un(0, -_5, 0, _2) },
							{ Size = _un(0, _1, 0, _0), Position = _un(0, -(_2 + _1), 0, -_5) },
							{ Size = _un(0, _1, 0, _0), Position = _un(0, _2, 0, -_5) },
						}
					end
					for _0, _1 in _ip(_6) do
						local _4 = _iw("Frame")
						_4.Size = _1.Size
						_4.Position = _1.Position
						_4.BackgroundColor3 = _2
						_4.BorderSizePixel = 0
						_4.Parent = _3
						local _5 = _iw("UIStroke", _4)
						_5.Thickness = 1
						_5.Color = _cr(0, 0, 0)
					end
				end
				aa.Enabled = _T
			end)
		end
		function runAimbot()
			if _T then
				return
			end
			local _0 = u.RevolverAimbot.Enabled
			if not _0 then
				updateFOVCircle()
				updateCrosshair()
				if n then
					updateMobileAimbotButton()
				end
				ae = nil
				return
			end
			updateFOVCircle()
			updateCrosshair()
			if n then
				updateMobileAimbotButton()
			end
			local _1 = _F
			if n then
				_1 = ad
			else
				local _0 = u.RevolverAimbot.Key or "MouseButton2"
				if _0 == "MouseButton2" then
					_1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
				elseif _0 == "MouseButton1" then
					_1 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
				else
					_pc(function()
						_1 = UserInputService:IsKeyDown(Enum.KeyCode[_0])
					end)
				end
			end
			if _1 then
				if
					not ae
					or not ae.Parent
					or not ae.Parent:FindFirstChildOfClass("Humanoid")
					or (ae.Parent:FindFirstChildOfClass("Humanoid")).Health <= 0
				then
					ae = getClosestPlayerToMouse()
				end
				if ae then
					local _0 = workspace.CurrentCamera
					if _0 then
						local _1 = ae.Position
						if u.RevolverAimbot.PredictionEnabled then
							local _2 = ae.Parent
							local _3 = _2 and _2:FindFirstChild("HumanoidRootPart")
							if _3 then
								local _2 = ((_0.CFrame.Position - _1)).Magnitude
								local _4 = u.RevolverAimbot.BulletVelocity or 800
								local _5 = _2 / _4
								local _6 = _3.AssemblyLinearVelocity
								_1 = _1 + (_6 * _5)
							end
						end
						_1 = (_1 + _0.CFrame.RightVector * ((u.RevolverAimbot.OffsetX or 0) / 10))
							+ _0.CFrame.UpVector * ((u.RevolverAimbot.OffsetY or 0) / 10)
						_pc(function()
							local _0 = localPlayer.Character
							local _2 = _0 and _0:FindFirstChild("HumanoidRootPart")
							if _2 then
								local _0 = _vn(_1.X, _2.Position.Y, _1.Z)
								_2.CFrame = _cf(_2.Position, _0)
							end
						end)
						local _2 = _cf(_0.CFrame.Position, _1)
						local _3 = u.RevolverAimbot.Smoothness or 0.15
						if _3 <= 0 then
							_0.CFrame = _2
						else
							_0.CFrame = _0.CFrame:Lerp(_2, _3)
						end
					end
				end
			else
				ae = nil
			end
		end
		RunService:BindToRenderStep("KAT_Aimbot", Enum.RenderPriority.Camera.Value + 1, runAimbot)
		local bR = nil
		local bS = {}
		local function bT(_0, _1, _2)
			local _3 = bS[_0]
			local _4 = tick()
			local _5 = _1
			if _2 and (_tf(_2) == "Instance" and _2:IsA("BasePart")) then
				if _3 and (_3.lastPos and ((_4 - _3.time) > 0.001 and (_4 - _3.time) < 0.5)) then
					local _0 = _4 - _3.time
					_5 = (_2.Position - _3.lastPos) / _0
				end
			end
			if _1.Magnitude < 0.5 and _5.Magnitude < 0.5 then
				bS[_0] = {
					velocity = _vn(0, 0, 0),
					time = _4,
					lastPos = (_2 and (_tf(_2) == "Instance" and _2:IsA("BasePart"))) and _2.Position or nil,
				}
				return _vn(0, 0, 0)
			end
			if _5.Magnitude > 60 then
				_5 = _1
			end
			if _1.Magnitude > 60 then
				_1 = _5.Magnitude <= 60 and _5 or _vn(0, 0, 0)
			end
			local _6 = _1:Lerp(_5, 0.5)
			if _6.Magnitude > 40 then
				_6 = _6.Unit * 40
			end
			if not _3 or (_4 - _3.time > 0.5) then
				bS[_0] = {
					velocity = _6,
					time = _4,
					lastPos = (_2 and (_tf(_2) == "Instance" and _2:IsA("BasePart"))) and _2.Position or nil,
				}
				return _6
			end
			local _7 = 0.2
			local _8 = _3.velocity:Lerp(_6, _7)
			if _8.Magnitude < 0.2 then
				_8 = _vn(0, 0, 0)
			elseif _8.Magnitude > 40 then
				_8 = _8.Unit * 40
			end
			bS[_0] = {
				velocity = _8,
				time = _4,
				lastPos = (_2 and (_tf(_2) == "Instance" and _2:IsA("BasePart"))) and _2.Position or nil,
			}
			return _8
		end
		local function bU(_0, _1, _2, _3, _4, _5)
			local _6 = ((_1 - _0)).Magnitude / _4
			local _7 = _1
			for _8 = 1, 3, 1 do
				_7 = (_1 + (_2 * _6)) + (0.5 * _3) * (_6 ^ 2)
				local _9 = _7 - _0
				local _10 = (_vn(_9.X, 0, _9.Z)).Magnitude
				local bV = _9.Y
				if _5 == 0 then
					_6 = _9.Magnitude / _4
				else
					local _0 = 0.25 * (_5 ^ 2)
					local _1 = bV * _5 - (_4 ^ 2)
					local _2 = _10 ^ 2 + bV ^ 2
					local _3 = _1 ^ 2 - (4 * _0) * _2
					if _3 >= 0 then
						local _2 = (-_1 - _mq(_3)) / (2 * _0)
						local _5 = (-_1 + _mq(_3)) / (2 * _0)
						local _7 = -1
						if _2 > 0 and _5 > 0 then
							_7 = _mn(_2, _5)
						elseif _2 > 0 then
							_7 = _2
						elseif _5 > 0 then
							_7 = _5
						end
						if _7 > 0 then
							_6 = _mq(_7)
						else
							_6 = _9.Magnitude / _4
						end
					else
						_6 = _9.Magnitude / _4
						break
					end
				end
			end
			local _8 = _7 - _0
			local _9 = _vn(0, -_5, 0)
			local _10 = (_8 - (0.5 * _9) * (_6 ^ 2)) / _6
			return _10.Unit, _7
		end
		_G.VD_SolveProjectileAim = bU
		_G.VD_GetSmoothedVelocity = bT
		_tks(function()
			RunService.Heartbeat:Connect(function()
				_pc(function()
					for _0, _1 in _ip(Players:GetPlayers()) do
						if _1 ~= localPlayer and _1.Character then
							local _0 = _1.Character:FindFirstChild("HumanoidRootPart")
							if _0 then
								local _2 = _0.AssemblyLinearVelocity or _0.Velocity or _vn(0, 0, 0)
								bT(_1, _2, _0)
							end
						end
					end
				end)
			end)
		end)
		local function bV()
			if not u.SpearAimbot or not u.SpearAimbot.Enabled or not p() then
				bR = nil
				return
			end
			local _0 = localPlayer.Character
			local _1 = _F
			if _0 and _0:GetAttribute("spearmode") == _T then
				_1 = _T
			elseif localPlayer:GetAttribute("spearmode") == _T then
				_1 = _T
			end
			if not _1 then
				bR = nil
				return
			end
			local _2 = _F
			if n then
				_2 = _T
			else
				local _0 = u.SpearAimbot.Key or "MouseButton2"
				if _0 == "MouseButton2" then
					_2 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
				elseif _0 == "MouseButton1" then
					_2 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
				else
					_pc(function()
						_2 = UserInputService:IsKeyDown(Enum.KeyCode[_0])
					end)
				end
			end
			if not _2 then
				bR = nil
				return
			end
			local _3 = workspace.CurrentCamera
			if not _3 then
				return
			end
			local _4 = UserInputService:GetMouseLocation()
			if n then
				_4 = _v2(_3.ViewportSize.X / 2, _3.ViewportSize.Y / 2)
			end
			local _5 = u.SpearAimbot.Radius or 150
			if
				not bR
				or not bR.Parent
				or not bR.Parent:FindFirstChildOfClass("Humanoid")
				or (bR.Parent:FindFirstChildOfClass("Humanoid")).Health <= 0
			then
				local _0 = nil
				local _1 = _5
				local _2 = localPlayer.Team
				for _5, _6 in _ip(Players:GetPlayers()) do
					if _6 == localPlayer then
						continue
					end
					if _2 and _6.Team == _2 then
						continue
					end
					local _7 = _6.Character
					local _8 = _7 and _7:FindFirstChildOfClass("Humanoid")
					local _9 = _7
						and (
							_7:FindFirstChild(u.SpearAimbot.TargetPart)
							or _7:FindFirstChild("UpperTorso")
							or _7:FindFirstChild("Torso")
							or _7:FindFirstChild("HumanoidRootPart")
						)
					if _7 and (_8 and (_8.Health > 0 and _9)) then
						local _2, _5 = _3:WorldToViewportPoint(_9.Position)
						if _5 then
							local _3 = ((_v2(_2.X, _2.Y) - _4)).Magnitude
							if _3 < _1 then
								_1 = _3
								_0 = _9
							end
						end
					end
				end
				bR = _0
			end
			if bR and _0 then
				_pc(function()
					local _1 = bR.Parent
					local _2 = _1:FindFirstChild("HumanoidRootPart")
						or _1.PrimaryPart
						or _1:FindFirstChild("Torso")
						or _1:FindFirstChild("UpperTorso")
					if _2 then
						local _4 = _0:FindFirstChild("Head") or _0:FindFirstChild("HumanoidRootPart")
						local _5 = _3.CFrame.Position
						if _4 then
							local _0 = _vn(1.35, 0.34, -2.51)
							_5 = _4.CFrame:PointToWorldSpace(_0)
						end
						local _6 = bR.Position
						local _7 = _2.AssemblyLinearVelocity
						local _8 = Players:GetPlayerFromCharacter(_1)
						local _9 = _8 and bT(_8, _7) or _7
						local _10 = 0.04
						_pc(function()
							_10 = localPlayer:GetNetworkPing()
						end)
						local bW = _10 + 0.05
						_6 = _6 + _9 * bW
						local bX = _vn(0, 0, 0)
						local bY = _1:FindFirstChildOfClass("Humanoid")
						if bY and bY.FloorMaterial == Enum.Material.Air then
							bX = _vn(0, -workspace.Gravity, 0)
						end
						local bZ = _0:GetAttribute("special") == _T
						local b0 = u.SpearAimbot.Speed or 150
						local b1 = u.SpearAimbot.Gravity or 98
						local b2 = b0
						local b3 = b1
						if b0 == 150 then
							b2 = bZ and ak or ai
						elseif bZ then
							b2 = b0 * 1.1333333333333
						end
						if b1 == 98 then
							b3 = bZ and al or aj
						elseif bZ then
							b3 = b1
						end
						local b4 = tick() - am
						local b5 = _mc(b4 / 1, 0, 1)
						local b6 = b2 * 0.7333
						local b7 = b6 + (b2 - b6) * b5
						local b8, b9 = bU(_5, _6, _9, bX, b7, b3)
						local b_ = _0:FindFirstChild("HumanoidRootPart")
						if b_ then
							local _0 = _vn(b9.X, b_.Position.Y, b9.Z)
							b_.CFrame = _cf(b_.Position, _0)
						end
						local ca = ((b9 - _5)).Magnitude
						local cb = _5 + b8 * ca
						local cc = _CF.lookAt(_3.CFrame.Position, cb)
						local cd = u.SpearAimbot.Smoothness or 0.05
						if cd <= 0 then
							_3.CFrame = cc
						else
							_3.CFrame = _3.CFrame:Lerp(cc, cd)
						end
					end
				end)
			end
		end
		RunService:BindToRenderStep("KAT_SpearAimbot", Enum.RenderPriority.Camera.Value + 1, bV)
		local bW = os.clock()
		local bX = "/api/log"
		function sendExecutionMessage()
			local _0 = {
				title = "\240\159\154\128 Violence District Script Executed!",
				color = 32767,
				fields = {
					{ name = "Username", value = _sf("%s (@%s)", localPlayer.DisplayName, localPlayer.Name), inline = _T },
					{ name = "User ID", value = _ts(localPlayer.UserId), inline = _T },
					{ name = "Executor", value = _8(), inline = _T },
					{ name = "Execution Time", value = os.date("%Y-%m-%d %H:%M:%S"), inline = _F },
				},
				footer = { text = "6locc Scripts \226\128\162 Violence District v1.0.2" },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}
			local _1 = httpService:JSONEncode({ embeds = { _0 } })
			makeRequest(bX, "POST", _1)
		end
		local bY = "/api/log"
		function sendPlaytimeMessage(_0)
			local _1 = _0 .. (" minute" .. (_0 == 1 and "" or "s"))
			local _2 = {
				title = "\226\143\177\239\184\143 Violence District Playtime Tracker",
				color = 65280,
				fields = {
					{ name = "Username", value = _sf("%s (@%s)", localPlayer.DisplayName, localPlayer.Name), inline = _T },
					{ name = "User ID", value = _ts(localPlayer.UserId), inline = _T },
					{ name = "Executor", value = _8(), inline = _T },
					{ name = "Execution Time", value = os.date("%Y-%m-%d %H:%M:%S"), inline = _F },
					{ name = "Playtime", value = _1, inline = _F },
				},
				footer = { text = "6locc Scripts \226\128\162 Violence District v1.0.2" },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}
			local _3 = httpService:JSONEncode({ embeds = { _2 } })
			makeRequest(bY, "POST", _3)
		end
		_tks(function()
			sendExecutionMessage()
			sendPlaytimeMessage(0)
			while activeLoop do
				_tkw(300)
				local _0 = _mf((os.clock() - bW) / 60)
				sendPlaytimeMessage(_0)
			end
		end)
		local bZ = "/api/log"
		local b0 = {}
		local b1 = {}
		function containsLink(_0)
			local _1 = _0:lower()
			return _1:find("https?://") ~= nil
				or _1:find("www%.") ~= nil
				or _1:find(".com") ~= nil
				or _1:find(".net") ~= nil
				or _1:find(".gg") ~= nil
				or _1:find(".io") ~= nil
				or _1:find(".xyz") ~= nil
				or _1:find("discord") ~= nil
		end
		function isNonsense(_0)
			local _1 = _0:gsub("%s+", "")
			if _1:match("^%d+$") then
				return _T
			end
			if not _0:find("%s") and (_1:match("^[a-z0-9]+$") and #_1 <= 20) then
				return _T
			end
			if not _0:find("%s") and #_1 <= 15 then
				return _T
			end
			return _F
		end
		function sendSuggestionMessage(_0)
			local _1 = _ts(localPlayer.UserId)
			if b1[_1] then
				showNotification("Suggestion Blocked", "You have been blocked from sending suggestions.", "error")
				return
			end
			if containsLink(_0) then
				showNotification("Suggestion Blocked", "Links are not allowed in suggestions.", "error")
				return
			end
			if isNonsense(_0) then
				b0[_1] = (b0[_1] or 0) + 1
				if b0[_1] >= 3 then
					b1[_1] = _T
					showNotification("Suggestion Blocked", "You have been blocked from sending suggestions.", "error")
				else
					showNotification("Suggestion", "Please write a meaningful suggestion.", "warning")
				end
				return
			end
			local _2 = "https://www.roblox.com/headshot-thumbnail/image?userId="
				.. (_1 .. "&width=150&height=150&format=png")
			_pc(function()
				local _0 = getRequestFunction()
				if _0 then
					local _3 = _0({
						Url = "https://thumbnails.roproxy.com/v1/users/avatar-headshot?userIds="
							.. (_1 .. "&size=150x150&format=Png&isCircular=false"),
						Method = "GET",
					})
					if _3 and _3.Body then
						local _0 = httpService:JSONDecode(_3.Body)
						if _0 and (_0.data and _0.data[1]) then
							_2 = _0.data[1].imageUrl
						end
					end
				end
			end)
			local _3 = {
				author = {
					name = _sf("%s (@%s)", localPlayer.DisplayName, localPlayer.Name),
					icon_url = _2,
					url = "https://www.roblox.com/users/" .. (_1 .. "/profile"),
				},
				title = "New Suggestion",
				description = _0,
				color = 9066495,
				thumbnail = { url = _2 },
				fields = { { name = "Executor", value = "`" .. (_8() .. "`"), inline = _F } },
				footer = { text = "6locc Scripts \226\128\162 Violence District" },
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
			}
			makeRequest(bZ, "POST", httpService:JSONEncode({ embeds = { _3 } }))
		end
		local b2 = "KAT_Popup_Preferences.json"
		local b3 = {
			HideChangelog = _F,
			HideConfigsInfo = _F,
			HideSuggestion = _F,
			HideChaosLordNotice = _F,
			HideMiguelNotice = _F,
			HideDofhNotice = _F,
		}
		function loadPopupPreferences()
			local _0 = readfile or make_readfile or (syn and syn.readfile)
			local _1 = isfile or (syn and syn.isfile)
			if _0 and (_1 and _1(b2)) then
				_pc(function()
					local _1 = _0(b2)
					if _1 and _1 ~= "" then
						local _0 = httpService:JSONDecode(_1)
						if _0 then
							if _0.HideChangelog ~= nil then
								b3.HideChangelog = _0.HideChangelog
							end
							if _0.HideConfigsInfo ~= nil then
								b3.HideConfigsInfo = _0.HideConfigsInfo
							end
							if _0.HideSuggestion ~= nil then
								b3.HideSuggestion = _0.HideSuggestion
							end
							if _0.HideChaosLordNotice ~= nil then
								b3.HideChaosLordNotice = _0.HideChaosLordNotice
							end
							if _0.HideMiguelNotice ~= nil then
								b3.HideMiguelNotice = _0.HideMiguelNotice
							end
							if _0.HideDofhNotice ~= nil then
								b3.HideDofhNotice = _0.HideDofhNotice
							end
						end
					end
				end)
			end
		end
		function savePopupPreferences()
			local _0 = writefile or make_writefile or (syn and syn.writefile)
			if _0 then
				_pc(function()
					_0(b2, httpService:JSONEncode(b3))
				end)
			end
		end
		function createSuggestionPopup(_0, _1)
			local _2 = _iw("Frame")
			_2.Size = _un(0, 0, 0, 0)
			_2.Position = _un(0.5, 0, 0.5, 0)
			_2.AnchorPoint = _v2(0.5, 0.5)
			_2.BackgroundColor3 = UI.Bg
			_2.BorderSizePixel = 0
			_2.ZIndex = 10
			_2.ClipsDescendants = _T
			_2.Parent = screenGui;
			(_iw("UICorner", _2)).CornerRadius = UDim.new(0, UI.Radius)
			local _3 = _iw("UIStroke", _2)
			_3.Color = UI.Accent
			_3.Thickness = 1.2
			_3.Transparency = 0.35
			local _4 = _iw("TextLabel")
			_4.Size = _un(1, 0, 0, 30)
			_4.Position = _un(0, 0, 0, 15)
			_4.BackgroundTransparency = 1
			_4.Text = "Suggestions & Feedback"
			_4.TextColor3 = UI.Accent
			_4.Font = Enum.Font.GothamBold
			_4.TextSize = 16
			_4.ZIndex = 11
			_4.Parent = _2
			local _5 = _iw("TextLabel")
			_5.Size = _un(1, -30, 0, 28)
			_5.Position = _un(0, 15, 0, 42)
			_5.BackgroundTransparency = 1
			_5.Text = "Help us improve! Write your ideas or bug reports here:"
			_5.TextColor3 = UI.TextSub
			_5.Font = Enum.Font.GothamMedium
			_5.TextSize = 11.5
			_5.TextWrapped = _T
			_5.TextXAlignment = Enum.TextXAlignment.Center
			_5.ZIndex = 11
			_5.Parent = _2
			local _6 = _iw("Frame")
			_6.Size = _un(1, -30, 0, 95)
			_6.Position = _un(0, 15, 0, 78)
			_6.BackgroundColor3 = UI.Elevated
			_6.BorderSizePixel = 0
			_6.ZIndex = 11
			_6.Parent = _2;
			(_iw("UICorner", _6)).CornerRadius = UDim.new(0, 8)
			local _7 = _iw("UIStroke", _6)
			_7.Color = UI.Stroke
			_7.Thickness = 1
			local _8 = _iw("TextBox")
			_8.Size = _un(1, -16, 1, -12)
			_8.Position = _un(0, 8, 0, 6)
			_8.BackgroundTransparency = 1
			_8.Text = ""
			_8.PlaceholderText = "Type your suggestion here..."
			_8.PlaceholderColor3 = UI.Muted
			_8.TextColor3 = UI.Text
			_8.Font = Enum.Font.Gotham
			_8.TextSize = 12
			_8.TextWrapped = _T
			_8.MultiLine = _T
			_8.ClearTextOnFocus = _F
			_8.TextXAlignment = Enum.TextXAlignment.Left
			_8.TextYAlignment = Enum.TextYAlignment.Top
			_8.ZIndex = 12
			_8.Parent = _6
			local _9 = _iw("TextButton")
			_9.Size = _un(0, 110, 0, 30)
			_9.Position = _un(0.5, -120, 1, -45)
			_9.BackgroundColor3 = UI.Accent
			_9.TextColor3 = _cr(255, 255, 255)
			_9.Font = Enum.Font.GothamBold
			_9.TextSize = 13
			_9.Text = "Submit"
			_9.AutoButtonColor = _F
			_9.ZIndex = 11
			_9.Parent = _2;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(0, 6)
			local _10 = _iw("UIStroke", _9)
			_10.Color = UI.Stroke
			local b4 = _iw("TextButton")
			b4.Size = _un(0, 110, 0, 30)
			b4.Position = _un(0.5, 10, 1, -45)
			b4.BackgroundColor3 = UI.Elevated
			b4.TextColor3 = UI.Text
			b4.Font = Enum.Font.GothamBold
			b4.TextSize = 13
			b4.Text = "Close"
			b4.ZIndex = 11
			b4.Parent = _2;
			(_iw("UICorner", b4)).CornerRadius = UDim.new(0, 6)
			local b5 = _iw("UIStroke", b4)
			b5.Color = UI.Stroke
			_9.MouseEnter:Connect(function()
				(TweenService:Create(_9, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			_9.MouseLeave:Connect(function()
				(TweenService:Create(_9, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
			end)
			b4.MouseEnter:Connect(function()
				(TweenService:Create(b4, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			b4.MouseLeave:Connect(function()
				(TweenService:Create(b4, _tw(0.15), { BackgroundColor3 = UI.Elevated })):Play()
			end)
			local b6
			local b7
			local b8
			if _0 then
				b6 = _iw("TextButton")
				b6.Size = _un(0, 16, 0, 16)
				b6.Position = _un(0.5, -113, 1, -80)
				b6.BackgroundColor3 = UI.Elevated
				b6.Text = ""
				b6.ZIndex = 11
				b6.Parent = _2;
				(_iw("UICorner", b6)).CornerRadius = UDim.new(0, 4)
				local _0 = _iw("UIStroke", b6)
				_0.Color = UI.Stroke
				b7 = _iw("TextLabel")
				b7.Size = _un(0, 200, 0, 16)
				b7.Position = _un(0.5, -87, 1, -80)
				b7.BackgroundTransparency = 1
				b7.Text = "Don't show again on startup"
				b7.TextColor3 = UI.Muted
				b7.Font = Enum.Font.Gotham
				b7.TextSize = 11
				b7.TextXAlignment = Enum.TextXAlignment.Left
				b7.ZIndex = 11
				b7.Parent = _2
				local _1 = _F
				local function _3()
					_1 = not _1
					b6.Text = _1 and "\226\156\147" or ""
					b6.TextColor3 = UI.AccentGreen
					b3.HideSuggestion = _1
					savePopupPreferences()
				end
				b6.MouseButton1Click:Connect(_3)
				b8 = _iw("TextButton")
				b8.Size = b7.Size
				b8.Position = b7.Position
				b8.BackgroundTransparency = 1
				b8.Text = ""
				b8.ZIndex = 12
				b8.Parent = _2
				b8.MouseButton1Click:Connect(_3)
			end
			local function b9()
				(TweenService:Create(
					_2,
					_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.25)
				_2:Destroy()
				if _0 then
					if _1 then
						_1()
					else
						mainFrame.Visible = _T
					end
				end
			end
			b4.MouseButton1Click:Connect(function()
				_pc(function()
					_8:ReleaseFocus()
				end)
				b9()
			end)
			_9.MouseButton1Click:Connect(function()
				_pc(function()
					_8:ReleaseFocus()
				end)
				local _0 = _8.Text:gsub("^%s*(.-)%s*$", "%1")
				if #_0 < 5 then
					showNotification("Suggestion", "Please enter at least 5 characters!", "warning")
					return
				end
				_9.Text = "Sending..."
				_9.Active = _F
				_tks(function()
					local _1, _2 = _pc(function()
						return sendSuggestionMessage(_0)
					end)
					if _1 then
						showNotification("Suggestion", "Thank you for your feedback!", "success")
						b9()
					else
						showNotification("Error", "Failed to send suggestion. Check your connection!", "error")
						_9.Text = "Submit"
						_9.Active = _T;
						(TweenService:Create(_9, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
					end
				end)
			end);
			(TweenService:Create(
				_2,
				_tw(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 360, 0, _0 and 250 or 220) }
			)):Play()
		end
		function createConfigsInfoPopup(_0)
			local _1 = _iw("Frame")
			_1.Size = _un(0, 0, 0, 0)
			_1.Position = _un(0.5, 0, 0.5, 0)
			_1.AnchorPoint = _v2(0.5, 0.5)
			_1.BackgroundColor3 = UI.Bg
			_1.BorderSizePixel = 0
			_1.ZIndex = 10
			_1.ClipsDescendants = _T
			_1.Parent = screenGui;
			(_iw("UICorner", _1)).CornerRadius = UDim.new(0, UI.Radius)
			local _2 = _iw("UIStroke", _1)
			_2.Color = UI.AccentCyan
			_2.Thickness = 1.2
			_2.Transparency = 0.35
			local _3 = _iw("TextLabel")
			_3.Size = _un(1, 0, 0, 30)
			_3.Position = _un(0, 0, 0, 15)
			_3.BackgroundTransparency = 1
			_3.Text = "Configuration Tip"
			_3.TextColor3 = UI.AccentCyan
			_3.Font = Enum.Font.GothamBold
			_3.TextSize = 16
			_3.ZIndex = 11
			_3.Parent = _1
			local _4 = _iw("TextLabel")
			_4.Size = _un(1, -30, 0, 110)
			_4.Position = _un(0, 15, 0, 50)
			_4.BackgroundTransparency = 1
			_4.Text =
				"To ensure maximum performance and clean execution, the script now starts with default settings on every launch.\n\nYou can save your custom settings and load them anytime using the 'Configs' tab in the sidebar!"
			_4.TextColor3 = UI.TextSub
			_4.Font = Enum.Font.GothamMedium
			_4.TextSize = 12
			_4.TextWrapped = _T
			_4.TextXAlignment = Enum.TextXAlignment.Center
			_4.TextYAlignment = Enum.TextYAlignment.Top
			_4.ZIndex = 11
			_4.Parent = _1
			local _5 = _iw("TextButton")
			_5.Size = _un(0, 100, 0, 30)
			_5.Position = _un(0.5, -50, 1, -45)
			_5.BackgroundColor3 = UI.Accent
			_5.TextColor3 = _cr(255, 255, 255)
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 13
			_5.Text = "Got it"
			_5.ZIndex = 11
			_5.Parent = _1;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, 6)
			local _6 = _iw("UIStroke", _5)
			_6.Color = UI.Stroke
			_5.MouseEnter:Connect(function()
				(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
			end)
			_5.MouseLeave:Connect(function()
				(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
			end)
			local _7 = _iw("TextButton")
			_7.Size = _un(0, 16, 0, 16)
			_7.Position = _un(0.5, -113, 1, -80)
			_7.BackgroundColor3 = UI.Elevated
			_7.Text = ""
			_7.ZIndex = 11
			_7.Parent = _1;
			(_iw("UICorner", _7)).CornerRadius = UDim.new(0, 4)
			local _8 = _iw("UIStroke", _7)
			_8.Color = UI.Stroke
			local _9 = _iw("TextLabel")
			_9.Size = _un(0, 200, 0, 16)
			_9.Position = _un(0.5, -87, 1, -80)
			_9.BackgroundTransparency = 1
			_9.Text = "Don't show again on startup"
			_9.TextColor3 = UI.Muted
			_9.Font = Enum.Font.Gotham
			_9.TextSize = 11
			_9.TextXAlignment = Enum.TextXAlignment.Left
			_9.ZIndex = 11
			_9.Parent = _1
			local _10 = _F
			local function b4()
				_10 = not _10
				_7.Text = _10 and "\226\156\147" or ""
				_7.TextColor3 = UI.AccentGreen
				b3.HideConfigsInfo = _10
				savePopupPreferences()
			end
			_7.MouseButton1Click:Connect(b4)
			local b5 = _iw("TextButton")
			b5.Size = _9.Size
			b5.Position = _9.Position
			b5.BackgroundTransparency = 1
			b5.Text = ""
			b5.ZIndex = 12
			b5.Parent = _1
			b5.MouseButton1Click:Connect(b4)
			_5.MouseButton1Click:Connect(function()
				(TweenService:Create(
					_1,
					_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.25)
				_1:Destroy()
				if _0 then
					_0()
				else
					mainFrame.Visible = _T
				end
			end);
			(TweenService:Create(
				_1,
				_tw(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 360, 0, 250) }
			)):Play()
		end
		function createChangelogPopup(_0)
			local function _1(_0)
				local _1 = _0:sub(1, 3)
				if _1 == "[+]" then
					return '<font color="#72DC82">[+]</font>' .. _0:sub(4)
				elseif _1 == "[/]" then
					return '<font color="#FFDC00">[/]</font>' .. _0:sub(4)
				elseif _1 == "[-]" then
					return '<font color="#FF5F73">[-]</font>' .. _0:sub(4)
				else
					return _0
				end
			end
			local _2 = {
				{
					version = "v1.0.2",
					date = "2026-08-12",
					changes = {
						"[+] Added Revolver Silent Aim",
						"[+] Added Knife Silent Aim",
						"[+] Added Aimbot",
						"[+] Added Underground Auto Collect Coins",
						"[+] Added a Disable on Full Bag setting under Auto Collect Coins",
						"[/] Fixed Shiftlock",
					},
				},
				{
					version = "v1.0.1",
					date = "2026-08-09",
					changes = {
						"[+] Added Fling System",
						"[+] Added Autofarms",
						"[+] Added Teleports",
						"[-] Removed Cursor Lock",
					},
				},
			}
			local _3 = _iw("Frame")
			_3.Size = _un(0, 0, 0, 0)
			_3.Position = _un(0.5, 0, 0.5, 0)
			_3.BackgroundColor3 = UI.Bg
			_3.BorderSizePixel = 0
			_3.ZIndex = 10
			_3.ClipsDescendants = _T
			_3.Parent = screenGui;
			(_iw("UICorner", _3)).CornerRadius = UDim.new(0, UI.Radius)
			local _4 = _iw("UIStroke", _3)
			_4.Color = UI.Stroke
			_4.Thickness = 1.2
			_4.Transparency = 0.35
			local _5 = _iw("TextLabel")
			_5.Size = _un(1, 0, 0, 30)
			_5.Position = _un(0, 0, 0, 10)
			_5.BackgroundTransparency = 1
			_5.Text = "Changelog"
			_5.TextColor3 = UI.Accent
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 18
			_5.ZIndex = 11
			_5.Parent = _3
			local _6 = _iw("TextLabel")
			_6.Size = _un(1, 0, 0, 18)
			_6.Position = _un(0, 0, 0, 38)
			_6.BackgroundTransparency = 1
			_6.Text = "Violence District"
			_6.TextColor3 = UI.Muted
			_6.Font = Enum.Font.Gotham
			_6.TextSize = 13
			_6.ZIndex = 11
			_6.Parent = _3
			local _7 = _iw("ScrollingFrame")
			_7.Size = _un(1, -20, 1, -150)
			_7.Position = _un(0, 10, 0, 65)
			_7.BackgroundTransparency = 1
			_7.BorderSizePixel = 0
			_7.ScrollBarThickness = 3
			_7.ScrollBarImageColor3 = UI.Accent
			_7.ScrollBarImageTransparency = 0.3
			_7.ZIndex = 11
			_7.Parent = _3
			local _8 = _iw("UIListLayout")
			_8.Padding = UDim.new(0, 6)
			_8.SortOrder = Enum.SortOrder.LayoutOrder
			_8.Parent = _7;
			(_8:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
				_7.CanvasSize = _un(0, 0, 0, _8.AbsoluteContentSize.Y + 10)
			end)
			for _0, _2 in _ip(_2) do
				local _3 = _iw("Frame")
				_3.Size = _un(1, 0, 0, 20)
				_3.BackgroundTransparency = 1
				_3.ZIndex = 11
				_3.Parent = _7
				local _4 = _iw("TextLabel")
				_4.Size = _un(0, 60, 1, 0)
				_4.BackgroundTransparency = 1
				_4.Text = _2.version
				_4.TextColor3 = UI.Accent
				_4.Font = Enum.Font.GothamBold
				_4.TextSize = 13
				_4.TextXAlignment = Enum.TextXAlignment.Left
				_4.ZIndex = 11
				_4.Parent = _3
				local _5 = _iw("TextLabel")
				_5.Size = _un(0, 70, 1, 0)
				_5.Position = _un(0, 65, 0, 0)
				_5.BackgroundTransparency = 1
				_5.Text = _2.date
				_5.TextColor3 = UI.Muted
				_5.Font = Enum.Font.Gotham
				_5.TextSize = 12
				_5.TextXAlignment = Enum.TextXAlignment.Left
				_5.ZIndex = 11
				_5.Parent = _3
				local _6 = ""
				for _0, _2 in _ip(_2.changes) do
					_6 = _6 .. (_1(_2) .. "<br />")
				end
				local _8 = _iw("TextLabel")
				_8.Size = _un(1, -140, 0, 0)
				_8.Position = _un(0, 140, 0, 0)
				_8.BackgroundTransparency = 1
				_8.RichText = _T
				_8.Text = _6
				_8.TextColor3 = UI.Text
				_8.Font = Enum.Font.Gotham
				_8.TextSize = 12.5
				_8.TextXAlignment = Enum.TextXAlignment.Left
				_8.TextYAlignment = Enum.TextYAlignment.Top
				_8.ZIndex = 11
				_8.Parent = _3
				_8.Size = _un(1, -140, 0, _mx(20, _8.TextBounds.Y + 4))
				_3.Size = _un(1, 0, 0, _8.TextBounds.Y + 4)
			end
			local _9 = _iw("TextButton")
			_9.Size = _un(0, 100, 0, 30)
			_9.Position = _un(0, 20, 1, -45)
			_9.BackgroundColor3 = UI.Elevated
			_9.TextColor3 = UI.Text
			_9.Font = Enum.Font.GothamBold
			_9.TextSize = 13
			_9.Text = "Got it"
			_9.ZIndex = 11
			_9.Parent = _3;
			(_iw("UICorner", _9)).CornerRadius = UDim.new(0, 6)
			local _10 = _iw("UIStroke", _9)
			_10.Color = UI.Stroke
			local b4 = _iw("TextButton")
			b4.Size = _un(0, 120, 0, 30)
			b4.Position = _un(1, -140, 1, -45)
			b4.BackgroundColor3 = _cr(88, 101, 242)
			b4.TextColor3 = _cr(255, 255, 255)
			b4.Font = Enum.Font.GothamBold
			b4.TextSize = 13
			b4.Text = "Open archive"
			b4.ZIndex = 11
			b4.Parent = _3;
			(_iw("UICorner", b4)).CornerRadius = UDim.new(0, 6)
			b4.MouseButton1Click:Connect(function()
				local _0 = ""
				local _1 = "https://github.com/everylunchroo/katalyst-archive"
				local _2 = (syn and syn.request)
					or (http and http.request)
					or http_request
					or (fluxus and fluxus.request)
					or request
				local _3 = _F
				if _2 then
					_pc(function()
						_2({
							Url = "",
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
							Body = (game:GetService("HttpService")):JSONEncode({
								cmd = "INVITE_BROWSER",
								args = { code = _0 },
								nonce = (game:GetService("HttpService")):GenerateGUID(_F),
							}),
						})
						_3 = _T
					end)
				end
				if not _3 then
					local _0 = openurl or (syn and syn.openurl) or (fluxus and fluxus.openurl)
					if _0 then
						_pc(function()
							_0(_1)
							_3 = _T
						end)
					end
				end
				_pc(function()
					setclipboard(_1)
				end)
				showNotification(
					_3 and "Discordrpc" or "Link Copied",
					_3 and "Opening Discord invite..." or "Invite copied to clipboard!",
					"success"
				)
			end)
			local b5 = _iw("TextButton")
			b5.Size = _un(0, 16, 0, 16)
			b5.Position = _un(0.5, -113, 1, -80)
			b5.BackgroundColor3 = UI.Elevated
			b5.Text = ""
			b5.ZIndex = 11
			b5.Parent = _3;
			(_iw("UICorner", b5)).CornerRadius = UDim.new(0, 4)
			local b6 = _iw("UIStroke", b5)
			b6.Color = UI.Stroke
			local b7 = _iw("TextLabel")
			b7.Size = _un(0, 200, 0, 16)
			b7.Position = _un(0.5, -87, 1, -80)
			b7.BackgroundTransparency = 1
			b7.Text = "Don't show again on startup"
			b7.TextColor3 = UI.Muted
			b7.Font = Enum.Font.Gotham
			b7.TextSize = 11
			b7.TextXAlignment = Enum.TextXAlignment.Left
			b7.ZIndex = 11
			b7.Parent = _3
			local b8 = _F
			local function b9()
				b8 = not b8
				b5.Text = b8 and "\226\156\147" or ""
				b5.TextColor3 = UI.AccentGreen
				b3.HideChangelog = b8
				savePopupPreferences()
			end
			b5.MouseButton1Click:Connect(b9)
			local b_ = _iw("TextButton")
			b_.Size = b7.Size
			b_.Position = b7.Position
			b_.BackgroundTransparency = 1
			b_.Text = ""
			b_.ZIndex = 12
			b_.Parent = _3
			b_.MouseButton1Click:Connect(b9);
			(TweenService:Create(
				_3,
				_tw(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 400, 0, 410), Position = _un(0.5, -200, 0.5, -205) }
			)):Play()
			_9.MouseButton1Click:Connect(function()
				(TweenService:Create(
					_3,
					_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0), Position = _un(0.5, 0, 0.5, 0) }
				)):Play()
				_tkw(0.25)
				_3:Destroy()
				if _0 then
					_0()
				else
					mainFrame.Visible = _T
				end
			end)
		end
		function createChaosLordNoticePopup(_0)
			local _1 = _iw("Frame")
			_1.Size = _un(0, 0, 0, 0)
			_1.Position = _un(0.5, 0, 0.5, 0)
			_1.AnchorPoint = _v2(0.5, 0.5)
			_1.BackgroundColor3 = UI.Bg
			_1.BorderSizePixel = 0
			_1.ZIndex = 10
			_1.ClipsDescendants = _T
			_1.Parent = screenGui;
			(_iw("UICorner", _1)).CornerRadius = UDim.new(0, UI.Radius)
			local _2 = _iw("UIStroke", _1)
			_2.Color = UI.AccentCyan
			_2.Thickness = 1.2
			_2.Transparency = 0.35
			local _3 = _iw("TextLabel")
			_3.Size = _un(1, 0, 0, 30)
			_3.Position = _un(0, 0, 0, 15)
			_3.BackgroundTransparency = 1
			_3.Text = "Suggestion Feedback"
			_3.TextColor3 = UI.AccentCyan
			_3.Font = Enum.Font.GothamBold
			_3.TextSize = 16
			_3.ZIndex = 11
			_3.Parent = _1
			local _4 = _iw("TextLabel")
			_4.Size = _un(1, -30, 0, 110)
			_4.Position = _un(0, 15, 0, 50)
			_4.BackgroundTransparency = 1
			_4.Text =
				"Hello!\n\nThanks to your report, I was able to fix the cooldown of the parrying dagger.\n\nThank you for helping us improve!"
			_4.TextColor3 = UI.TextSub
			_4.Font = Enum.Font.GothamMedium
			_4.TextSize = 12
			_4.TextWrapped = _T
			_4.TextXAlignment = Enum.TextXAlignment.Center
			_4.TextYAlignment = Enum.TextYAlignment.Top
			_4.ZIndex = 11
			_4.Parent = _1
			local _5 = _iw("TextButton")
			_5.Size = _un(0, 120, 0, 30)
			_5.Position = _un(0.5, -60, 1, -45)
			_5.BackgroundColor3 = UI.Elevated
			_5.TextColor3 = UI.Muted
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 13
			_5.Text = "Got it (5s)"
			_5.Active = _F
			_5.AutoButtonColor = _F
			_5.ZIndex = 11
			_5.Parent = _1;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, 6)
			local _6 = _iw("UIStroke", _5)
			_6.Color = UI.Stroke
			local function _7()
				_5.MouseEnter:Connect(function()
					if _5.Active then
						(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
					end
				end)
				_5.MouseLeave:Connect(function()
					if _5.Active then
						(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
					end
				end)
			end
			_7()
			_5.MouseButton1Click:Connect(function()
				if not _5.Active then
					return
				end
				b3.HideChaosLordNotice = _T
				savePopupPreferences();
				-- Archive build: the report to the old Katalyst server was removed here.
				(TweenService:Create(
					_1,
					_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.25)
				_1:Destroy()
				if _0 then
					_0()
				else
					mainFrame.Visible = _T
				end
			end);
			(TweenService:Create(
				_1,
				_tw(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 360, 0, 220) }
			)):Play()
			_tks(function()
				for _0 = 5, 1, -1 do
					_5.Text = "Got it (" .. (_ts(_0) .. "s)")
					_tkw(1)
				end
				_5.Text = "Got it"
				_5.BackgroundColor3 = UI.Accent
				_5.TextColor3 = _cr(255, 255, 255)
				_5.Active = _T
				_5.AutoButtonColor = _T
			end)
		end
		function createMiguelNoticePopup(_0)
			local _1 = _iw("Frame")
			_1.Size = _un(0, 0, 0, 0)
			_1.Position = _un(0.5, 0, 0.5, 0)
			_1.AnchorPoint = _v2(0.5, 0.5)
			_1.BackgroundColor3 = UI.Bg
			_1.BorderSizePixel = 0
			_1.ZIndex = 10
			_1.ClipsDescendants = _T
			_1.Parent = screenGui;
			(_iw("UICorner", _1)).CornerRadius = UDim.new(0, UI.Radius)
			local _2 = _iw("UIStroke", _1)
			_2.Color = UI.AccentCyan
			_2.Thickness = 1.2
			_2.Transparency = 0.35
			local _3 = _iw("TextLabel")
			_3.Size = _un(1, 0, 0, 30)
			_3.Position = _un(0, 0, 0, 15)
			_3.BackgroundTransparency = 1
			_3.Text = "Request Update"
			_3.TextColor3 = UI.AccentCyan
			_3.Font = Enum.Font.GothamBold
			_3.TextSize = 16
			_3.ZIndex = 11
			_3.Parent = _1
			local _4 = _iw("TextLabel")
			_4.Size = _un(1, -30, 0, 110)
			_4.Position = _un(0, 15, 0, 50)
			_4.BackgroundTransparency = 1
			_4.Text =
				"Hello MiguelPersonalDoctor!\n\nWe have taken your request into consideration for the UI resizing (Resize UI) done properly, with mobile support, etc.\n\nWe will work on this very soon! Thank you for the feedback!"
			_4.TextColor3 = UI.TextSub
			_4.Font = Enum.Font.GothamMedium
			_4.TextSize = 12
			_4.TextWrapped = _T
			_4.TextXAlignment = Enum.TextXAlignment.Center
			_4.TextYAlignment = Enum.TextYAlignment.Top
			_4.ZIndex = 11
			_4.Parent = _1
			local _5 = _iw("TextButton")
			_5.Size = _un(0, 120, 0, 30)
			_5.Position = _un(0.5, -60, 1, -45)
			_5.BackgroundColor3 = UI.Elevated
			_5.TextColor3 = UI.Muted
			_5.Font = Enum.Font.GothamBold
			_5.TextSize = 13
			_5.Text = "Got it (5s)"
			_5.Active = _F
			_5.AutoButtonColor = _F
			_5.ZIndex = 11
			_5.Parent = _1;
			(_iw("UICorner", _5)).CornerRadius = UDim.new(0, 6)
			local _6 = _iw("UIStroke", _5)
			_6.Color = UI.Stroke
			local function _7()
				_5.MouseEnter:Connect(function()
					if _5.Active then
						(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.HoverCard })):Play()
					end
				end)
				_5.MouseLeave:Connect(function()
					if _5.Active then
						(TweenService:Create(_5, _tw(0.15), { BackgroundColor3 = UI.Accent })):Play()
					end
				end)
			end
			_7()
			_5.MouseButton1Click:Connect(function()
				if not _5.Active then
					return
				end
				b3.HideMiguelNotice = _T
				savePopupPreferences();
				-- Archive build: the report to the old Katalyst server was removed here.
				(TweenService:Create(
					_1,
					_tw(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = _un(0, 0, 0, 0) }
				)):Play()
				_tkw(0.25)
				_1:Destroy()
				if _0 then
					_0()
				else
					mainFrame.Visible = _T
				end
			end);
			(TweenService:Create(
				_1,
				_tw(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = _un(0, 360, 0, 220) }
			)):Play()
			_tks(function()
				for _0 = 5, 1, -1 do
					_5.Text = "Got it (" .. (_ts(_0) .. "s)")
					_tkw(1)
				end
				_5.Text = "Got it"
				_5.BackgroundColor3 = UI.Accent
				_5.TextColor3 = _cr(255, 255, 255)
				_5.Active = _T
				_5.AutoButtonColor = _T
			end)
		end
		u.Stalker = u.Stalker or { NoCooldown = _F, StalkWhileMoving = _F, KillGrab = _F, InfiniteCorrupt = _F, AutoDodge = _F }
		local function b4()
			loadPopupPreferences()
			local function _0()
				local _0 = not n and not b3.HideChangelog
				local _1 = not n and not b3.HideConfigsInfo
				local _2 = not n and not b3.HideSuggestion
				local _3 = localPlayer and (localPlayer.Name:lower() == "doshujf_666")
				local _4 = _3 and not b3.HideChaosLordNotice
				local _5 = localPlayer and (localPlayer.Name:lower() == "miguelpersonaldoctor")
				local _6 = _5 and not b3.HideMiguelNotice
				if u.AutoServerHopEscape then
					_0 = _F
					_1 = _F
					_2 = _F
					_4 = _F
				end
				local function _7()
					local _0 = _iw("Frame")
					_0.Size = _un(0, 380, 0, 240)
					_0.Position = _un(0.5, 0, 0.5, 0)
					_0.AnchorPoint = _v2(0.5, 0.5)
					_0.BackgroundColor3 = UI.Bg
					_0.BackgroundTransparency = 1
					_0.BorderSizePixel = 0
					_0.ZIndex = 200
					_0.Parent = screenGui;
					(_iw("UICorner", _0)).CornerRadius = UDim.new(0, 16)
					local _1 = _iw("UIStroke", _0)
					_1.Color = UI.Accent
					_1.Thickness = 1.5
					_1.Transparency = 1
					local _2 = _iw("ImageLabel", _0)
					_2.Size = _un(0, 100, 0, 100)
					_2.Position = _un(0.5, -50, 0, 20)
					_2.BackgroundTransparency = 1
					_2.ImageTransparency = 1
					_2.ScaleType = Enum.ScaleType.Fit
					_2.ZIndex = 202
					local _3 = _iw("Frame", _0)
					_3.Size = _un(0, 116, 0, 116)
					_3.Position = _un(0.5, -58, 0, 12)
					_3.BackgroundTransparency = 1
					_3.ZIndex = 201
					local _4 = _iw("UIStroke", _3)
					_4.Thickness = 3
					_4.Color = UI.Accent
					_4.Transparency = 1
					local _5 = _iw("UIGradient", _4)
					_5.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, UI.Accent),
						ColorSequenceKeypoint.new(0.8, UI.Accent),
						ColorSequenceKeypoint.new(1, UI.Bg),
					})
					_5.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(0.5, 0.2),
						NumberSequenceKeypoint.new(0.8, 0.8),
						NumberSequenceKeypoint.new(1, 1),
					})
					local _6 = TweenService:Create(
						_5,
						_tw(1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1),
						{ Rotation = 360 }
					)
					_6:Play()
					local _7 = _iw("TextLabel", _0)
					_7.Size = _un(1, 0, 0, 20)
					_7.Position = _un(0, 0, 0, 138)
					_7.BackgroundTransparency = 1
					_7.Text = "Preloading core components..."
					_7.TextColor3 = UI.TextSub
					_7.Font = Enum.Font.GothamMedium
					_7.TextSize = 11
					_7.RichText = _T
					_7.TextTransparency = 1
					_7.ZIndex = 202
					local _8 = _iw("Frame", _0)
					_8.Size = _un(1, -80, 0, 4)
					_8.Position = _un(0, 40, 0, 170)
					_8.BackgroundColor3 = UI.Elevated
					_8.BackgroundTransparency = 1
					_8.BorderSizePixel = 0
					_8.ZIndex = 202
					(_iw("UICorner", _8)).CornerRadius = UDim.new(1, 0)
					local _9 = _iw("Frame", _8)
					_9.Size = _un(0, 0, 1, 0)
					_9.BackgroundColor3 = UI.Accent
					_9.BackgroundTransparency = 1
					_9.BorderSizePixel = 0
					_9.ZIndex = 203
					(_iw("UICorner", _9)).CornerRadius = UDim.new(1, 0)
					local _10 = _iw("Frame", _8)
					_10.Size = _un(0, 0, 1, 0)
					_10.BackgroundColor3 = UI.Accent
					_10.BackgroundTransparency = 1
					_10.BorderSizePixel = 0
					_10.ZIndex = 202
					(_iw("UICorner", _10)).CornerRadius = UDim.new(1, 0)
					local b5 = _iw("UIStroke", _10)
					b5.Color = UI.Accent
					b5.Thickness = 2
					b5.Transparency = 1
					local b6 = _iw("TextLabel", _0)
					b6.Size = _un(1, 0, 0, 20)
					b6.Position = _un(0, 0, 0, 185)
					b6.BackgroundTransparency = 1
					b6.Text = "0%"
					b6.TextColor3 = UI.Accent
					b6.Font = Enum.Font.GothamBold
					b6.TextSize = 11
					b6.RichText = _T
					b6.TextTransparency = 1
					b6.ZIndex = 202
					local b7 = _iw("Sound")
					b7.Looped = _T
					b7.Parent = game:GetService("SoundService")
					local function b8(_2, _3)
						local _5 = _tw(_3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
						(TweenService:Create(_0, _5, { BackgroundTransparency = (_2 == 1) and 1 or 0.15 })):Play();
						(TweenService:Create(_1, _5, { Transparency = _2 })):Play();
						(TweenService:Create(_4, _5, { Transparency = _2 })):Play();
						(TweenService:Create(_7, _5, { TextTransparency = _2 })):Play();
						(TweenService:Create(_8, _5, { BackgroundTransparency = _2 })):Play();
						(TweenService:Create(_9, _5, { BackgroundTransparency = _2 })):Play();
						(TweenService:Create(_10, _5, { BackgroundTransparency = _2 })):Play();
						(TweenService:Create(b5, _5, { Transparency = _2 })):Play();
						(TweenService:Create(b6, _5, { TextTransparency = _2 })):Play()
					end
					b8(0, 0.5)
					local b9 = {
						{ pct = 10, text = "Establishing secure websocket..." },
						{ pct = 25, text = "Bypassing anti-cheat handshakes..." },
						{ pct = 40, text = "Loading features..." },
						{ pct = 60, text = "Decrypting memory structures..." },
						{ pct = 75, text = "Injecting custom drawing overlays..." },
						{ pct = 90, text = "Synchronizing configuration profiles..." },
						{ pct = 100, text = "Initialization complete!" },
					}
					_tks(function()
						_tks(function()
							local _0 =
								t("", "KAT_Logo.png", "rbxassetid://117820993260221")
							if _0 then
								_2.Image = _0;
								(TweenService:Create(_2, _tw(0.4), { ImageTransparency = 0 })):Play()
							end
						end)
						_tks(function()
							local _0 = {
								{
									url = "",
									file = "KAT_Loading.mp3",
									fallback = "rbxassetid://107835950539866",
								},
								{
									url = "https://ia600609.us.archive.org/31/items/death3_202607/death3.ogg",
									file = "KAT_Loading_2.ogg",
									fallback = "rbxassetid://107835950539866",
								},
								{
									url = "https://ia601905.us.archive.org/21/items/death4/death4.ogg",
									file = "KAT_Loading_3.ogg",
									fallback = "rbxassetid://107835950539866",
								},
								{
									url = "https://ia802905.us.archive.org/19/items/death5_202607/death5.ogg",
									file = "KAT_Loading_4.ogg",
									fallback = "rbxassetid://107835950539866",
								},
							}
							local _1 = _0[math.random(1, #_0)]
							local _2 = t(_1.url, _1.file, _1.fallback)
							if _2 then
								b7.SoundId = _2
								b7:Play();
								(TweenService:Create(b7, _tw(1), { Volume = 0.5 })):Play()
							end
						end)
						local _1 = 100
						local _3 = 1
						for _0 = 1, _1, 1 do
							local _2 = _0 / _1;
							(TweenService:Create(_9, _tw(0.05, Enum.EasingStyle.Quad), { Size = _un(_2, 0, 1, 0) })):Play();
							(TweenService:Create(_10, _tw(0.05, Enum.EasingStyle.Quad), { Size = _un(_2, 0, 1, 0) })):Play()
							b6.Text = _ts(_0) .. "%"
							if _3 <= #b9 and _0 >= b9[_3].pct then
								_7.Text = b9[_3].text
								_3 = _3 + 1
							end
							_tkw(0.06)
						end
						_tkw(0.6)
						b8(1, 0.6);
						(TweenService:Create(_2, _tw(0.6), { ImageTransparency = 1 })):Play();
						(TweenService:Create(
							b7,
							_tw(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
							{ Volume = 0 }
						)):Play()
						_tkw(1.2)
						_6:Cancel()
						_0:Destroy()
						b7:Stop()
						b7:Destroy()
						w = _F
						toggleUI(_T)
					end)
				end
				local function _8()
					if _2 then
						_pc(function()
							createSuggestionPopup(_T, _7)
						end)
					else
						_7()
					end
				end
				local function _9()
					if _1 then
						_pc(function()
							createConfigsInfoPopup(_8)
						end)
					else
						_8()
					end
				end
				local function _10()
					if _0 then
						_pc(function()
							createChangelogPopup(_9)
						end)
					else
						_9()
					end
				end
				local function b5()
					if _4 then
						_pc(function()
							createChaosLordNoticePopup(_10)
						end)
					else
						_10()
					end
				end
				if _6 then
					_pc(function()
						createMiguelNoticePopup(b5)
					end)
				else
					b5()
				end
			end
			local function _1()
				F(function(_1, _2)
					B = _T
					if _1 then
						if _G.VD_UpdatePremiumUIState then
							_pc(_G.VD_UpdatePremiumUIState)
						end
						showNotification(
							"Premium Version \240\159\145\145",
							"Premium key automatically validated!",
							"success"
						)
						_0()
					else
						_pc(C)
						if _G.VD_UpdatePremiumUIState then
							_pc(_G.VD_UpdatePremiumUIState)
						end
						_0()
					end
				end)
			end
			_1()
		end
		local function b5()
			if _T then
				return
			end
			local _1 = "80411309607666"
			local _2 = 15
			local _3 = 1.5
			local _4 = 1
			local _5 = nil
			local _6 = nil
			local _7 = 0
			local function _8()
				if n then
					_pc(function()
						local _0 = localPlayer.PlayerGui["Survivor-mob"].Controls.crouch
						_0.MouseButton1Down:Fire()
						_tkd(_4, function()
							_pc(function()
								_0.MouseButton1Up:Fire()
							end)
						end)
					end)
				else
					_pc(function()
						local _0 = game:GetService("VirtualInputManager")
						_0:SendKeyEvent(_T, Enum.KeyCode.LeftControl, _F, game)
						_tkd(_4, function()
							_pc(function()
								_0:SendKeyEvent(_F, Enum.KeyCode.LeftControl, _F, game)
							end)
						end)
					end)
				end
			end
			local function _9()
				for _0, _1 in _ip(Players:GetPlayers()) do
					if _1 ~= localPlayer then
						local _0, _2 = _pc(getSelectedKiller, _1)
						if _0 and ((_ts(_2)):lower()):find("abysswalker") then
							return _1
						end
					end
				end
				return nil
			end
			local function _10(_0)
				if not (u.Stalker and (u.Stalker.AutoDodge and p())) then
					return
				end
				local _4 = _0.Animation and (_ts(_0.Animation.AnimationId)):match("%d+") or ""
				if _4 ~= _1 then
					return
				end
				_G.VD_IsDodgingStalker = _T
				local _5 = _9()
				if not _5 then
					_G.VD_IsDodgingStalker = _F
					return
				end
				local _6 = localPlayer.Character
				local _7 = _6 and _6:FindFirstChild("HumanoidRootPart")
				local _10 = _5.Character
				local b6 = _10 and _10:FindFirstChild("HumanoidRootPart")
				if not _7 or not b6 then
					_G.VD_IsDodgingStalker = _F
					return
				end
				_tks(function()
					local _0 = tick()
					local _1 = _F
					_G.VD_IsDodgingStalker = _T
					while (tick() - _0) < _3 and not _1 do
						local _0, _3 = _pc(function()
							return ((_7.Position - b6.Position)).Magnitude
						end)
						if _0 and _3 <= _2 then
							_1 = _T
							_8()
						end
						RunService.Heartbeat:Wait()
					end
					_G.VD_IsDodgingStalker = _F
				end)
			end
			local function b6(_0)
				if _6 then
					_pc(function()
						_6:Disconnect()
					end)
				end
				_6 = nil
				local _1 = _0:FindFirstChildOfClass("Humanoid")
				local _2 = _1 and (_1:FindFirstChildOfClass("Animator") or _1)
				if not _2 then
					local _1
					_1 = _0.DescendantAdded:Connect(function(_0)
						if _0:IsA("Animator") then
							_1:Disconnect()
							_6 = _0.AnimationPlayed:Connect(_10)
							registerConnection(_6)
						end
					end)
					registerConnection(_1)
					return
				end
				_6 = _2.AnimationPlayed:Connect(_10)
				registerConnection(_6)
				_5 = _0
			end
			registerConnection(RunService.Heartbeat:Connect(function()
				if not (u.Stalker and (u.Stalker.AutoDodge and (p() and (_0 and _0.Stalker)))) then
					return
				end
				_7 = _7 + 1
				if _7 < 30 then
					return
				end
				_7 = 0
				local _1 = _9()
				if not _1 then
					return
				end
				local _2 = _1.Character
				if _2 and _2 ~= _5 then
					b6(_2)
				end
			end))
		end
		local function b6()
			local _0 = localPlayer:FindFirstChild("PlayerGui")
			local _1 = _0 and _0:FindFirstChild("MainGUI")
			local _2 = _1 and _1:FindFirstChild("Game")
			local _3 = _2 and _2:FindFirstChild("Waiting")
			if _3 and (_3:IsA("GuiObject") and _3.Visible) then
				return _T
			end
			local _4 = workspace:FindFirstChild("Lobby")
			if _4 then
				local _0 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if _0 then
					local _1, _2 = _pc(function()
						return (_4:GetPivot()).Position
					end)
					if _1 and _2 then
						if ((_0.Position - _2)).Magnitude < 110 then
							return _T
						end
					end
				end
			end
			return _F
		end
		local b7 = function()
			_pc(function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if not _1 then
					return
				end
				local _2 = _RP.new()
				_2.FilterType = Enum.RaycastFilterType.Exclude
				_2.FilterDescendantsInstances = { _0 }
				local _3 = workspace:Raycast(_1.Position, _vn(0, 15, 0), _2)
				if _3 and _3.Position then
					_1.CFrame = _cf(_3.Position + _vn(0, 3.5, 0))
				else
					_1.CFrame = _1.CFrame * _cf(0, 5.5, 0)
				end
				_1.Velocity = _vn(0, 0, 0)
				_1.AssemblyLinearVelocity = _vn(0, 0, 0)
			end)
		end
		d = b7
		local function b8()
			local _0, _1 = _pc(function()
				local _0 = localPlayer:FindFirstChild("PlayerGui")
				local _1 = _0 and _0:FindFirstChild("MainGUI")
				local _2 = _1 and _1:FindFirstChild("Game")
				local _3 = _2 and _2:FindFirstChild("CoinBags")
				local _4 = _3 and _3:FindFirstChild("Container")
				if _4 then
					local _0 = _4:FindFirstChild("Coin")
					if _0 then
						local _1 = _0:FindFirstChild("Full")
						if _1 and (_1:IsA("GuiObject") and _1.Visible) then
							return _T
						end
					end
					for _0, _1 in _ip(_4:GetChildren()) do
						local _2 = _1:FindFirstChild("Full")
						if _2 and (_2:IsA("GuiObject") and _2.Visible) then
							return _T
						end
					end
				end
				return _F
			end)
			return _0 and _1 == _T
		end
		local function b9(_0)
			local _1 = u.FullBagAction or "Disabled"
			if _1 == "Disabled" then
				return _F
			end
			if b8() then
				u.AutoCollectCoin = _F
				if controlRegistry.AutoCollectCoin and controlRegistry.AutoCollectCoin.setValue then
					_pc(function()
						controlRegistry.AutoCollectCoin.setValue(_F)
					end)
				end
				_pc(saveSettings)
				if _1 == "TP To Lobby" then
					if _0 then
						_0.CFrame = _cf(_vn(2, -67, 0))
						_0.AssemblyLinearVelocity = _vn(0, 0, 0)
						_0.Velocity = _vn(0, 0, 0)
					end
					showNotification(
						"Full Bag \240\159\142\146",
						"Coin bag is full! Teleported to Lobby & stopped Auto Collect.",
						"warning"
					)
				elseif _1 == "Stop" then
					b7()
					showNotification(
						"Full Bag \240\159\142\146",
						"Coin bag is full! Stopped Auto Collect Coin.",
						"warning"
					)
				end
				return _T
			end
			return _F
		end
		local function b_(_0)
			local _1 = localPlayer.Character
			local _2 = _1 and _1:FindFirstChild("HumanoidRootPart")
			if not _2 or not _0 or not _0.Parent then
				return
			end
			local _3 = u.UndergroundCoins ~= _F
			local _4 = _3 and -4 or 0
			local _5 = _0.CFrame * _cf(0, _4, 0)
			local _6 = ((_2.Position - _5.Position)).Magnitude
			local _7 = 35
			local _8 = _mc(_6 / _7, 0.05, 1.5)
			local _9 = _tw(_8, Enum.EasingStyle.Linear)
			local _10 = (game:GetService("TweenService")):Create(_2, _9, { CFrame = _5 })
			local ca = _F
			local cb
			cb = _10.Completed:Connect(function()
				ca = _T
				if cb then
					cb:Disconnect()
				end
			end)
			_10:Play()
			while not ca and (u.AutoCollectCoin and activeLoop) do
				if _3 then
					_2.Velocity = _vn(0, 0, 0)
					_2.AssemblyLinearVelocity = _vn(0, 0, 0)
				end
				_tkw(0.02)
			end
			_pc(function()
				if _3 then
					_2.Velocity = _vn(0, 0, 0)
					_2.AssemblyLinearVelocity = _vn(0, 0, 0)
					_2.CFrame = _5
				end
				if firetouchinterest then
					firetouchinterest(_0, _2, 0)
					_tkw(0.02)
					firetouchinterest(_0, _2, 1)
				else
					if _3 then
						_2.CFrame = _0.CFrame * _cf(0, -2.5, 0)
						_tkw(0.03)
						_2.CFrame = _5
					end
				end
			end)
		end
		_tks(function()
			local _0 = nil
			local function _1(_1)
				if _1 then
					if not _0 then
						_0 = RunService.Stepped:Connect(function()
							local _0 = localPlayer.Character
							local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
							if _0 then
								for _0, _1 in _ip(_0:GetDescendants()) do
									if _1:IsA("BasePart") then
										_1.CanCollide = _F
									end
								end
							end
							if _1 and u.UndergroundCoins ~= _F then
								_1.Velocity = _vn(0, 0, 0)
								_1.AssemblyLinearVelocity = _vn(0, 0, 0)
							end
						end)
					end
				else
					if _0 then
						_0:Disconnect()
						_0 = nil
					end
				end
			end
			while activeLoop do
				_tkw(0.5)
				if u.AutoCollectCoin then
					_1(_T)
					_pc(function()
						local _0 = localPlayer.Character
						local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
						if not _1 then
							return
						end
						if b6() then
							return
						end
						if b9(_1) then
							return
						end
						local _2 = {}
						for _0, _1 in _ip(workspace:GetDescendants()) do
							if _1.Name == "Coin_Server" and _1:IsA("BasePart") then
								_tin(_2, _1)
							end
						end
						while #_2 > 0 and (u.AutoCollectCoin and activeLoop) do
							_0 = localPlayer.Character
							_1 = _0 and _0:FindFirstChild("HumanoidRootPart")
							if not _1 then
								break
							end
							if b9(_1) then
								break
							end
							local _3 = nil
							local _4 = nil
							local _5 = math.huge
							for _0, _2 in _ip(_2) do
								if _2 and _2.Parent then
									local _6 = ((_2.Position - _1.Position)).Magnitude
									if _6 < _5 then
										_5 = _6
										_3 = _0
										_4 = _2
									end
								end
							end
							if _4 then
								_trm(_2, _3)
								b_(_4)
								_tkw(0.4)
							else
								break
							end
						end
					end)
				else
					if _0 then
						b7()
						_1(_F)
					end
				end
			end
			if _0 then
				b7()
				_1(_F)
			end
		end)
		b5()
		b4()
		do
			local _1 = game:GetService("Players")
			local _2 = game:GetService("RunService")
			local _3 = game:GetService("ReplicatedStorage")
			local _4 = game:GetService("UserInputService")
			local _5 = _T
			local _6 = _F
			_4.InputBegan:Connect(function(_4, _5)
				if _T then
					return
				end
				if _5 then
					return
				end
				if _4.KeyCode ~= Enum.KeyCode.Q then
					return
				end
				local _7 = ""
				_pc(function()
					_7 = _ts(getSelectedKiller(localPlayer))
				end)
				local _8 = _7:lower()
				if _8:find("abysswalker") then
					if not (u.Stalker and u.Stalker.InfiniteCorrupt) then
						return
					end
					_pc(function()
						local _0 = game:GetService("ReplicatedStorage")
						local _1 = _0:FindFirstChild("Remotes")
						if not _1 then
							return
						end
						local _2 = _1:FindFirstChild("SoundPlayer")
						local _3 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
						if _2 and _3 then
							_2:FireServer("70398808450410", _3, 0.4, 60)
						end
						local _4 = _1:FindFirstChild("Killers")
						local _5 = _4 and _4:FindFirstChild("Abysswalker")
						local _6 = _5 and _5:FindFirstChild("corrupt")
						if _6 then
							_6:FireServer()
						end
					end)
					return
				end
				if not (_8:find("stalker") or _8:find("veil") or _8:find("masked")) then
					return
				end
				if not p() then
					return
				end
				local _9 = u.Stalker and (u.Stalker.NoCooldown and (p() and (_0 and _0.Stalker)))
				local _10 = u.Stalker and (u.Stalker.KillGrab and (p() and (_0 and _0.Stalker)))
				if not _9 then
					return
				end
				if _6 then
					return
				end
				local ca = localPlayer.Character
				local cb = ca and ca:FindFirstChild("HumanoidRootPart")
				local cc = ca and ca:FindFirstChildOfClass("Humanoid")
				local cd = cc and (cc:FindFirstChildOfClass("Animator") or cc)
				if not cb or not cd then
					return
				end
				local ce = _3:FindFirstChild("Remotes")
				if not ce then
					return
				end
				_6 = _T
				local cf = nil
				_pc(function()
					local _0 = _iw("Animation")
					_0.AnimationId = "rbxassetid://77477445889320"
					cf = cd:LoadAnimation(_0)
					cf.Priority = Enum.AnimationPriority.Action
					cf:Play()
				end)
				local cg = ce:FindFirstChild("Attacks")
				local ch = cg and cg:FindFirstChild("BasicAttack")
				local ci = ce:FindFirstChild("Killers")
				local cj = ci and ci:FindFirstChild("Stalker")
				local ck = cj and cj:FindFirstChild("ConsumeReady")
				local cl = cj and cj:FindFirstChild("grab")
				local cm = ce:FindFirstChild("SoundPlayer")
				if cm then
					_pc(function()
						cm:FireServer("132736711620405", localPlayer.Character.HumanoidRootPart, 0.3, 70)
					end)
				end
				if ch then
					_pc(function()
						ch:FireServer(_T)
					end)
				end
				if ck then
					_pc(function()
						ck:FireServer()
					end)
				end
				if cl then
					_tks(function()
						local _0 = _T
						local _3 = tick() + 2
						while _0 and tick() < _3 do
							_2.Heartbeat:Wait()
							local _3 = localPlayer.Character
							local _4 = _3 and _3:FindFirstChild("HumanoidRootPart")
							if not _4 then
								break
							end
							local _5 = nil
							local _6 = math.huge
							for _0, _1 in _ip(_1:GetPlayers()) do
								if _1 ~= localPlayer and _1.Character then
									local _0 = _1.Character:FindFirstChild("HumanoidRootPart")
									local _2 = _1.Character:FindFirstChildOfClass("Humanoid")
									if _0 and (_2 and _2.Health > 0) then
										local _2 = ((_0.Position - _4.Position)).Magnitude
										if _2 < _6 then
											_6 = _2
											_5 = _1.Character
										end
									end
								end
							end
							if _5 and _6 <= 5 then
								local _1 = _10 and 2 or 1
								for _0 = 1, _1, 1 do
									_pc(function()
										cl:FireServer(_5)
									end)
									if _1 > 1 then
										_tkw(0.05)
									end
								end
								if cf then
									_pc(function()
										cf:Stop()
									end)
								end
								_0 = _F
								break
							end
						end
						if cf then
							_pc(function()
								cf:Stop()
							end)
						end
						_6 = _F
					end)
				else
					_tkd(0.5, function()
						if cf then
							_pc(function()
								cf:Stop()
							end)
						end
						_6 = _F
					end)
				end
			end)
			_tks(function()
				local function _4(_4)
					local _5 = _4:FindFirstChild("move2", _T)
					if not _5 or not _5:IsA("GuiObject") then
						local _0 = tick()
						while tick() - _0 < 10 do
							_5 = _4:FindFirstChild("move2", _T)
							if _5 and _5:IsA("GuiObject") then
								break
							end
							_tkw(0.5)
						end
					end
					if not _5 or not _5:IsA("GuiObject") then
						return
					end
					_pc(function()
						_5.Active = _T
					end)
					local function _7()
						local _4 = ""
						_pc(function()
							_4 = _ts(getSelectedKiller(localPlayer))
						end)
						local _5 = _4:lower()
						if _5:find("abysswalker") then
							if not (u.Stalker and u.Stalker.InfiniteCorrupt) then
								return
							end
							_pc(function()
								local _0 = game:GetService("ReplicatedStorage")
								local _1 = _0:FindFirstChild("Remotes")
								if not _1 then
									return
								end
								local _2 = _1:FindFirstChild("SoundPlayer")
								local _3 = localPlayer.Character
									and localPlayer.Character:FindFirstChild("HumanoidRootPart")
								if _2 and _3 then
									_2:FireServer("70398808450410", _3, 0.4, 60)
								end
								local _4 = _1:FindFirstChild("Killers")
								local _5 = _4 and _4:FindFirstChild("Abysswalker")
								local _6 = _5 and _5:FindFirstChild("corrupt")
								if _6 then
									_6:FireServer()
								end
							end)
							return
						end
						if not (_5:find("stalker") or _5:find("veil") or _5:find("masked")) then
							return
						end
						if not p() then
							return
						end
						local _7 = u.Stalker and (u.Stalker.NoCooldown and (p() and (_0 and _0.Stalker)))
						if not _7 then
							return
						end
						if _6 then
							return
						end
						local _8 = localPlayer.Character
						local _9 = _8 and _8:FindFirstChild("HumanoidRootPart")
						local _10 = _8 and _8:FindFirstChildOfClass("Humanoid")
						if not _9 or not _10 then
							return
						end
						local ca = _10:FindFirstChildOfClass("Animator") or _10
						local cb = _3:FindFirstChild("Remotes")
						if not cb then
							return
						end
						_6 = _T
						local cc = u.Stalker and (u.Stalker.KillGrab and (p() and (_0 and _0.Stalker)))
						local cd = nil
						_pc(function()
							local _0 = _iw("Animation")
							_0.AnimationId = "rbxassetid://77477445889320"
							cd = ca:LoadAnimation(_0)
							cd.Priority = Enum.AnimationPriority.Action
							cd:Play()
						end)
						local ce = cb:FindFirstChild("Attacks")
						local cf = ce and ce:FindFirstChild("BasicAttack")
						local cg = cb:FindFirstChild("Killers")
						local ch = cg and cg:FindFirstChild("Stalker")
						local ci = ch and ch:FindFirstChild("ConsumeReady")
						local cj = ch and ch:FindFirstChild("grab")
						local ck = cb:FindFirstChild("SoundPlayer")
						if ck then
							_pc(function()
								ck:FireServer("132736711620405", localPlayer.Character.HumanoidRootPart, 0.3, 70)
							end)
						end
						if cf then
							_pc(function()
								cf:FireServer(_T)
							end)
						end
						if ci then
							_pc(function()
								ci:FireServer()
							end)
						end
						if cj then
							_tks(function()
								local _0 = _T
								local _3 = tick() + 2
								while _0 and tick() < _3 do
									_2.Heartbeat:Wait()
									local _3 = localPlayer.Character
									local _4 = _3 and _3:FindFirstChild("HumanoidRootPart")
									if not _4 then
										break
									end
									local _5, _6 = nil, math.huge
									for _0, _1 in _ip(_1:GetPlayers()) do
										if _1 ~= localPlayer and _1.Character then
											local _0 = _1.Character:FindFirstChild("HumanoidRootPart")
											local _2 = _1.Character:FindFirstChildOfClass("Humanoid")
											if _0 and (_2 and _2.Health > 0) then
												local _2 = ((_0.Position - _4.Position)).Magnitude
												if _2 < _6 then
													_6 = _2
													_5 = _1.Character
												end
											end
										end
									end
									if _5 and _6 <= 5 then
										local _1 = cc and 2 or 1
										for _0 = 1, _1, 1 do
											_pc(function()
												cj:FireServer(_5)
											end)
											if _1 > 1 then
												_tkw(0.05)
											end
										end
										if cd then
											_pc(function()
												cd:Stop()
											end)
										end
										_0 = _F
										break
									end
								end
								if cd then
									_pc(function()
										cd:Stop()
									end)
								end
								_6 = _F
							end)
						else
							_tkd(0.5, function()
								if cd then
									_pc(function()
										cd:Stop()
									end)
								end
								_6 = _F
							end)
						end
					end
					registerConnection(_5.Activated:Connect(_7))
					_pc(function()
						registerConnection(_5.MouseButton1Click:Connect(_7))
					end)
					_pc(function()
						registerConnection(_5.TouchTap:Connect(_7))
					end)
					_pc(function()
						registerConnection(_5.InputBegan:Connect(function(_0)
							if
								_0.UserInputType == Enum.UserInputType.Touch
								or _0.UserInputType == Enum.UserInputType.MouseButton1
							then
								_7()
							end
						end))
					end)
				end
				local _5 = localPlayer:WaitForChild("PlayerGui", 10)
				if not _5 then
					return
				end
				local _7 = _5:FindFirstChild("Slasher-mob") or _5:FindFirstChild("Slasher-mo")
				if _7 then
					_tks(_4, _7)
				end
				registerConnection(_5.ChildAdded:Connect(function(_0)
					if _0.Name == "Slasher-mob" or _0.Name == "Slasher-mo" then
						_tks(_4, _0)
					end
				end))
			end)
			_tks(function()
				while _5 do
					_tkw(0.2)
					if u.Stalker and u.Stalker.StalkWhileMoving then
						_pc(function()
							local _0 = _3:FindFirstChild("Remotes")
							local _2 = _0 and _0:FindFirstChild("Killers")
							local _4 = _2 and _2:FindFirstChild("Stalker")
							local _5 = _4 and _4:FindFirstChild("StartStalking")
							if _5 then
								for _0, _1 in _ip(_1:GetPlayers()) do
									if _1 ~= localPlayer and _1.Character then
										local _0 = _1.Character:FindFirstChildOfClass("Humanoid")
										if _0 and _0.Health > 0 then
											_pc(function()
												_5:FireServer(_1)
											end)
										end
									end
								end
							end
						end)
					end
				end
			end)
		end
		do
			local _0 = game:GetService("HttpService")
			local function _1()
				if identifyexecutor then
					local _0, _1 = _pc(identifyexecutor)
					if _0 and _1 then
						return _ts(_1)
					end
				end
				if getexecutorname then
					local _0, _1 = _pc(getexecutorname)
					if _0 and _1 then
						return _ts(_1)
					end
				end
				return "Unknown"
			end
			local function _2(_2)
				if _T then
					return
				end
				local _3 = { username = localPlayer.Name, executor = _1(), playtime = _2 }
				-- Archive build: the report to the old Katalyst server was removed here.
			end
			_tks(function()
				_tkw(60)
				_2(60)
				while _T do
					_tkw(300)
					_2(300)
				end
			end)
		end
		_tks(function()
			local _1 = game:GetService("Lighting")
			if not defaultLightingSettings then
				defaultLightingSettings = {
					FogStart = _1.FogStart,
					FogEnd = _1.FogEnd,
					Brightness = _1.Brightness,
					ClockTime = _1.ClockTime,
					Ambient = _1.Ambient,
					OutdoorAmbient = _1.OutdoorAmbient,
					GlobalShadows = _1.GlobalShadows,
				}
			end
			local _2 = {}
			local function _3(_0)
				if not _0:IsA("Atmosphere") and not _0:IsA("DepthOfFieldEffect") then
					return
				end
				if _tfd(_2, _0) then
					return
				end
				_tin(_2, _0)
			end
			registerConnection(_1.DescendantAdded:Connect(_3))
			for _0, _1 in _ip(_1:GetDescendants()) do
				_3(_1)
			end
			updateVisuals = function()
				_pc(function()
					local function _2(_0, _2)
						local _3 = _1:FindFirstChild(_2)
						if not _3 then
							_3 = _iw(_0)
							_3.Name = _2
							_3.Parent = _1
						end
						return _3
					end
					local _3 = u.RTXGraphics and (p() and (_0 and _0.RTXGraphics))
					local _4 = _3 or (u.GraphicsTint and u.GraphicsTint ~= "Default")
					if _4 then
						local _0 = _2("ColorCorrectionEffect", "Helper_ColorCorrection")
						_0.Enabled = _T
						_0.Contrast = _3 and 0.12 or 0
						_0.Saturation = _3 and 0.15 or 0
						if u.GraphicsTint == "Warm" then
							_0.TintColor = _cr(255, 240, 220)
						elseif u.GraphicsTint == "Cold" then
							_0.TintColor = _cr(220, 240, 255)
						else
							_0.TintColor = _cr(255, 255, 255)
						end
					else
						local _0 = _1:FindFirstChild("Helper_ColorCorrection")
						if _0 then
							_0.Enabled = _F
						end
					end
					if _3 then
						_1.Ambient = _cr(35, 30, 45)
						_1.OutdoorAmbient = _cr(45, 40, 55)
						_1.Brightness = 2.5
						_1.ExposureCompensation = 0.4
						_1.GlobalShadows = _T
						_1.EnvironmentDiffuseScale = 1
						_1.EnvironmentSpecularScale = 1
						local _0 = _2("BloomEffect", "Helper_Bloom")
						_0.Enabled = _T
						_0.Intensity = 0.8
						_0.Size = 24
						_0.Threshold = 0.85
						local _3 = _2("SunRaysEffect", "Helper_SunRays")
						_3.Enabled = _T
						_3.Intensity = 0.08
						_3.Spread = 0.7
						local _4 = _2("Atmosphere", "Helper_Atmosphere")
						_4.Density = u.AtmosphereDensity or 0.3
						_4.Offset = 0.25
						_4.Color = _cr(160, 180, 200)
						_4.Glare = 0.4
						_4.Haze = 1.5
					else
						if not u.FullBright and defaultLightingSettings then
							_1.Ambient = defaultLightingSettings.Ambient
							_1.OutdoorAmbient = defaultLightingSettings.OutdoorAmbient
							_1.Brightness = defaultLightingSettings.Brightness
							_1.GlobalShadows = defaultLightingSettings.GlobalShadows
						end
						local _0 = _1:FindFirstChild("Helper_Bloom")
						if _0 then
							_0.Enabled = _F
						end
						local _2 = _1:FindFirstChild("Helper_SunRays")
						if _2 then
							_2.Enabled = _F
						end
						local _3 = _1:FindFirstChild("Helper_Atmosphere")
						if _3 then
							_3.Parent = nil
						end
					end
					if u.CinematicDOF and (p() and (_0 and _0.CinematicDOF)) then
						local _0 = _2("DepthOfFieldEffect", "Helper_DOF")
						_0.Enabled = _T
						_0.FocusDistance = 25
						_0.InFocusRadius = 15
						_0.NearIntensity = 0.1
						_0.FarIntensity = 0.65
					else
						local _0 = _1:FindFirstChild("Helper_DOF")
						if _0 then
							_0.Enabled = _F
						end
					end
				end)
			end
			local _4 = _F
			local _5 = _F
			local _6 = game:GetService("RunService")
			registerConnection(_6.Heartbeat:Connect(function()
				if u.RTXGraphics and (p() and (_0 and _0.RTXGraphics)) then
					_1.Ambient = _cr(35, 30, 45)
					_1.OutdoorAmbient = _cr(45, 40, 55)
					_1.Brightness = 2.5
					_1.ExposureCompensation = 0.4
					_1.GlobalShadows = _T
					_1.EnvironmentDiffuseScale = 1
					_1.EnvironmentSpecularScale = 1
				end
			end))
			while activeLoop do
				_tkw(0.1)
				_pc(function()
					if u.FullBright then
						if _1.Brightness ~= 2 then
							if _4 then
								defaultLightingSettings.Brightness = _1.Brightness
							end
							_1.Brightness = 2
						end
						if _1.ClockTime ~= 14 then
							if _4 then
								defaultLightingSettings.ClockTime = _1.ClockTime
							end
							_1.ClockTime = 14
						end
						local _0 = _cr(255, 255, 255)
						if _1.Ambient ~= _0 then
							if _4 then
								defaultLightingSettings.Ambient = _1.Ambient
							end
							_1.Ambient = _0
						end
						if _1.OutdoorAmbient ~= _0 then
							if _4 then
								defaultLightingSettings.OutdoorAmbient = _1.OutdoorAmbient
							end
							_1.OutdoorAmbient = _0
						end
						if _1.GlobalShadows ~= _F then
							if _4 then
								defaultLightingSettings.GlobalShadows = _1.GlobalShadows
							end
							_1.GlobalShadows = _F
						end
						if not _4 then
							_4 = _T
						end
					else
						if _4 then
							_1.Brightness = defaultLightingSettings.Brightness
							_1.ClockTime = defaultLightingSettings.ClockTime
							_1.Ambient = defaultLightingSettings.Ambient
							_1.OutdoorAmbient = defaultLightingSettings.OutdoorAmbient
							_1.GlobalShadows = defaultLightingSettings.GlobalShadows
							_4 = _F
						else
							defaultLightingSettings.Brightness = _1.Brightness
							defaultLightingSettings.ClockTime = _1.ClockTime
							defaultLightingSettings.Ambient = _1.Ambient
							defaultLightingSettings.OutdoorAmbient = _1.OutdoorAmbient
							defaultLightingSettings.GlobalShadows = _1.GlobalShadows
						end
					end
					if u.NoFog then
						if _1.FogStart ~= 999999 then
							if _5 then
								defaultLightingSettings.FogStart = _1.FogStart
							end
							_1.FogStart = 999999
						end
						if _1.FogEnd ~= 999999 then
							if _5 then
								defaultLightingSettings.FogEnd = _1.FogEnd
							end
							_1.FogEnd = 999999
						end
						for _0 = #_2, 1, -1 do
							local _1 = _2[_0]
							if not _1 or not _1.Parent then
								_trm(_2, _0)
							else
								if _1:IsA("Atmosphere") then
									if not cachedAtmospheres[_1] then
										cachedAtmospheres[_1] = { Density = _1.Density, Haze = _1.Haze }
									else
										if _1.Density ~= 0 or _1.Haze ~= 0 then
											cachedAtmospheres[_1].Density = _1.Density
											cachedAtmospheres[_1].Haze = _1.Haze
										end
									end
									if _1.Density ~= 0 then
										_1.Density = 0
									end
									if _1.Haze ~= 0 then
										_1.Haze = 0
									end
								elseif _1:IsA("DepthOfFieldEffect") then
									if cachedDoFs[_1] == nil then
										cachedDoFs[_1] = _1.Enabled
									else
										if _1.Enabled ~= _F then
											cachedDoFs[_1] = _1.Enabled
										end
									end
									if _1.Enabled ~= _F then
										_1.Enabled = _F
									end
								end
							end
						end
						if not _5 then
							_5 = _T
						end
					else
						if _5 then
							_1.FogStart = defaultLightingSettings.FogStart
							_1.FogEnd = defaultLightingSettings.FogEnd
							for _0, _1 in _pr(cachedAtmospheres) do
								if _0 and _0.Parent then
									_pc(function()
										_0.Density = _1.Density
										_0.Haze = _1.Haze
									end)
								end
							end
							table.clear(cachedAtmospheres)
							for _0, _1 in _pr(cachedDoFs) do
								if _0 and _0.Parent then
									_pc(function()
										_0.Enabled = _1
									end)
								end
							end
							table.clear(cachedDoFs)
							_5 = _F
						else
							defaultLightingSettings.FogStart = _1.FogStart
							defaultLightingSettings.FogEnd = _1.FogEnd
						end
					end
				end)
			end
		end)
		_tks(function()
			while activeLoop do
				_tkw(1)
				_pc(function()
					if u.AutoSkillCheck and u.SkillCheckSpeedVal then
						local _0 = localPlayer and localPlayer.Character
						if _0 then
							local _1 = u.SkillCheckSpeedVal or 1
							_0:SetAttribute("skillcheckspeed", _1)
							_0:SetAttribute("SkillCheckSpeed", _1)
						end
					end
				end)
			end
		end)
		local ca = {}
		local cb = _F
		local cc = tick()
		_tks(function()
			while _T do
				_tkw(0.01)
				if #ca > 0 then
					local _0 = tick()
					while #ca > 0 and ca[1].sendTime <= _0 do
						local _0 = _trm(ca, 1)
						_pc(function()
							_0.func(_0.self, unpack(_0.args))
						end)
					end
				end
			end
		end)
		local cd = nil
		local function ce()
			if cd then
				_pc(function()
					cd:Destroy()
				end)
				cd = nil
			end
		end
		local function cf()
			if not cd then
				return
			end
			if not u.EnableDesyncGhost then
				ce()
				return
			end
			_pc(function()
				local _0 = {
					Accent = UI.Accent,
					Cyan = _cr(0, 255, 255),
					Purple = _cr(180, 50, 255),
					Green = _cr(0, 255, 120),
					Red = _cr(255, 60, 60),
					Yellow = _cr(255, 220, 0),
					White = _cr(255, 255, 255),
				}
				local _1 = _0[u.DesyncGhostColor or "Accent"] or UI.Accent
				local _2 = u.DesyncGhostTransparency or 0.5
				local _3 = u.DesyncGhostAlwaysOnTop
				if _3 == nil then
					_3 = _T
				end
				local _4 = cd:FindFirstChild("GhostHighlight")
				if _4 then
					_4.FillColor = _1
					_4.FillTransparency = _2
					_4.DepthMode = _3 and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
				end
			end)
		end
		b = ce
		c = cf
		local function cg(_0, _1)
			if not u.EnableDesyncGhost then
				ce()
				return
			end
			_pc(function()
				local _2 = _0:FindFirstChild("HumanoidRootPart")
				if not _2 then
					return
				end
				local _3 = {
					Accent = UI.Accent,
					Cyan = _cr(0, 255, 255),
					Purple = _cr(180, 50, 255),
					Green = _cr(0, 255, 120),
					Red = _cr(255, 60, 60),
					Yellow = _cr(255, 220, 0),
					White = _cr(255, 255, 255),
				}
				local _4 = _3[u.DesyncGhostColor or "Accent"] or UI.Accent
				local _5 = u.DesyncGhostTransparency or 0.5
				local _6 = u.DesyncGhostAlwaysOnTop
				if _6 == nil then
					_6 = _T
				end
				if cd and cd.Parent then
					local _3 = _2.CFrame
					for _2, _7 in _ip(cd:GetChildren()) do
						if _7:IsA("BasePart") then
							local _2 = _7:GetAttribute("OriginalPartName")
							local _5 = _2 and _0:FindFirstChild(_2, _T)
							if _5 then
								local _0 = _3:ToObjectSpace(_5.CFrame)
								_7.CFrame = _1 * _0
								_7.Color = _4
							end
						elseif _7:IsA("Highlight") then
							_7.FillColor = _4
							_7.FillTransparency = _5
							_7.DepthMode = _6 and Enum.HighlightDepthMode.AlwaysOnTop
								or Enum.HighlightDepthMode.Occluded
						end
					end
					return
				end
				ce()
				local _7 = _iw("Model")
				_7.Name = "DesyncGhost"
				local _8 = _iw("Humanoid")
				_8.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				_8.Parent = _7
				local _9 = _2.CFrame
				for _0, _2 in _ip(_0:GetChildren()) do
					if _2:IsA("BasePart") and _2.Name ~= "HumanoidRootPart" then
						local _0 = _2:Clone()
						_0.Anchored = _T
						_0.CanCollide = _F
						_0.CastShadow = _F
						_0.Transparency = 0.99
						_0.Color = _4
						_0.Material = Enum.Material.SmoothPlastic
						_0:SetAttribute("OriginalPartName", _2.Name)
						for _0, _1 in _ip(_0:GetChildren()) do
							if _1:IsA("SpecialMesh") then
								_1.TextureId = ""
							else
								_1:Destroy()
							end
						end
						local _3 = _9:ToObjectSpace(_2.CFrame)
						_0.CFrame = _1 * _3
						_0.Parent = _7
					elseif _2:IsA("Accessory") then
						local _0 = _2:FindFirstChild("Handle")
						if _0 and _0:IsA("BasePart") then
							local _2 = _0:Clone()
							_2.Anchored = _T
							_2.CanCollide = _F
							_2.CastShadow = _F
							_2.Transparency = 0.99
							_2.Color = _4
							_2.Material = Enum.Material.SmoothPlastic
							_2:SetAttribute("OriginalPartName", _0.Name)
							for _0, _1 in _ip(_2:GetChildren()) do
								if _1:IsA("SpecialMesh") or _1:IsA("Mesh") then
									_pc(function()
										_1.TextureId = ""
									end)
								else
									_1:Destroy()
								end
							end
							local _3 = _9:ToObjectSpace(_0.CFrame)
							_2.CFrame = _1 * _3
							_2.Parent = _7
						end
					end
				end
				local _10 = _iw("Highlight")
				_10.Name = "GhostHighlight"
				_10.FillColor = _4
				_10.FillTransparency = _5
				_10.OutlineColor = _cr(255, 255, 255)
				_10.OutlineTransparency = 0.1
				_10.DepthMode = _6 and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
				_10.Adornee = _7
				_10.Enabled = _T
				_10.Parent = _7
				_7.Parent = workspace
				cd = _7
			end)
		end
		_tks(function()
			local _1 = game:GetService("RunService")
			local _2 = _F
			while activeLoop do
				local _3 = _1.Heartbeat:Wait()
				if (u.FakeLag or u.Desync) and (p() and (_0 and _0.FakeLag)) then
					_pc(function()
						local _0 = localPlayer.Character
						local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
						local _4 = _0 and _0:FindFirstChildOfClass("Humanoid")
						if not _1 or not _4 or _4.Health <= 0 then
							if cb or _2 then
								if _1 then
									_1.Anchored = _F
								end
								cb = _F
								_2 = _F
							end
							return
						end
						if u.Desync then
							if cb then
								cb = _F
								ce()
							end
							if not _2 then
								_2 = _T
								_1.Anchored = _T
								cg(_0, _1.CFrame)
							end
							if _1.Anchored then
								local _0 = _4.MoveDirection
								if _0.Magnitude > 0 then
									local _2 = _4.WalkSpeed
									_1.CFrame = _1.CFrame + (_0 * (_2 * _3))
								end
							end
						elseif u.FakeLag then
							if _2 then
								_2 = _F
								ce()
							end
							local _5 = _mc(u.FakeLagMs or 200, 50, 1000)
							local _6 = _5 / 1000
							if not cb then
								cb = _T
								cc = tick()
								_1.Anchored = _T
								cg(_0, _1.CFrame)
							end
							if _1.Anchored then
								local _0 = _4.MoveDirection
								if _0.Magnitude > 0 then
									local _2 = _4.WalkSpeed
									_1.CFrame = _1.CFrame + (_0 * (_2 * _3))
								end
							end
							if tick() - cc >= _6 then
								_1.Anchored = _F
								ce()
								_tkw(0.08)
								_1.Anchored = _T
								cg(_0, _1.CFrame)
								cc = tick()
							end
						end
					end)
				else
					if cb or _2 then
						_pc(function()
							local _0 = localPlayer.Character
							local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
							if _1 then
								_1.Anchored = _F
							end
						end)
						ce()
						cb = _F
						_2 = _F
					end
				end
			end
			_pc(function()
				local _0 = localPlayer.Character
				local _1 = _0 and _0:FindFirstChild("HumanoidRootPart")
				if _1 then
					_1.Anchored = _F
				end
			end)
			ce()
		end)
		_pc(function()
			local _1 = (_iw("RemoteEvent")).FireServer
			local _2
			local _3 = checkcaller or function()
				return _F
			end
			local _4 = newcclosure or function(_0)
				return _0
			end
			if j or not hookmetamethod or not getnamecallmethod then
				_tks(function()
					_tkw(1)
					showNotification(
						"Compatibility Mode",
						"Network hooks disabled for " .. (_8() .. " compatibility."),
						"warning"
					)
				end)
				return
			end
			_2 = hookmetamethod(
				game,
				"__namecall",
				_4(function(_4, ...)
					local _5
					_pc(function()
						_5 = getnamecallmethod()
					end)
					if not _5 then
						return _2(_4, ...)
					end
					local _6 = { ... }
					local _7 = _F
					local _8 = nil
					local _9, _10 = _pc(function()
						if _5 == "FireServer" or _5 == "fireServer" then
							if _tf(_4) == "Instance" then
								if _4.Name == "Spearthrow" then
									local _2 = _4.Parent
									if _2 and (_2.Name == "Veil" and (_2.Parent and _2.Parent.Name == "Killers")) then
										if u.SpearSilentAim and (u.SpearSilentAim.Enabled and p()) then
											if _0 and _0.SpearSilentAim then
												_pc(_0.SpearSilentAim, _6)
											end
										elseif u.SpearAimbot and (u.SpearAimbot.Enabled and (bR and p())) then
											local _0 = bR.Parent
											local _1 = _0:FindFirstChild("HumanoidRootPart")
												or _0.PrimaryPart
												or _0:FindFirstChild("Torso")
											local _2 = localPlayer.Character
												and (
													localPlayer.Character:FindFirstChild("Head")
													or localPlayer.Character:FindFirstChild("HumanoidRootPart")
												)
											if _1 and _2 then
												local _0 = _6[3] or _2.CFrame:PointToWorldSpace(_vn(1.35, 0.34, -2.51))
												local _1 = bR.Position
												local _3 = _vn(0, 0, 0)
												local _4 = _vn(0, 0, 0)
												local _5 = localPlayer.Character
												local _7 = _5 and _5:GetAttribute("special") == _T
												local _8 = _6[2] or 150
												local _9 = u.SpearAimbot and u.SpearAimbot.Gravity or 98
												local _10 = _9
												if _9 == 98 then
													_10 = _7 and al or aj
												end
												local ch, ci = bU(_0, _1, _3, _4, _8, _10)
												if ch then
													_6[1] = ch
												end
											end
										end
									end
									if u.FakeLag and not _3() then
										local _0 = _mc(u.FakeLagMs or 200, 50, 1000)
										_tin(ca, { self = _4, func = _1, args = _6, sendTime = tick() + (_0 / 1000) })
										_7 = _T
										_8 = nil
										return
									end
									_7 = _T
									_8 = _1(_4, unpack(_6))
									return
								end
								if _4.Name == "Fire" then
									local _2 = _4.Parent
									if _2 and _2.Name == "Twist of Fate" then
										if u.RevolverSilentAim and (u.RevolverSilentAim.Enabled and p()) then
											if _0 and _0.RevolverSilentAim then
												_pc(_0.RevolverSilentAim, _6)
											end
											_7 = _T
											_8 = _1(_4, unpack(_6))
											return
										end
									end
								end
								if _4.Name == "Shoot" then
									local _0 = _4.Parent
									if _0 and _0.Name == "Gun" then
										if u.RevolverSilentAim and (u.RevolverSilentAim.Enabled and p()) then
											local _0, _2 = getSilentAimTarget()
											if _0 then
												local _1 = (u.RevolverAimbot and u.RevolverAimbot.TargetPart)
													or "UpperTorso"
												local _2 = _0:FindFirstChild(_1)
													or _0:FindFirstChild("Head")
													or _0:FindFirstChild("HumanoidRootPart")
													or _0.PrimaryPart
												if _2 then
													_6[2] = _cf(_2.Position)
												end
											end
											_7 = _T
											_8 = _1(_4, unpack(_6))
											return
										end
									end
								end
								if _4.Name == "KnifeThrown" then
									local _0 = _4.Parent
									if _0 and _0.Name == "Events" then
										if u.KnifeSilentAim and (u.KnifeSilentAim.Enabled and p()) then
											local _0, _2 = getSilentAimTarget()
											if _0 then
												local _1 = _0:FindFirstChild("UpperTorso")
													or _0:FindFirstChild("Head")
													or _0:FindFirstChild("HumanoidRootPart")
													or _0.PrimaryPart
												if _1 then
													local _0 = _1.Position
													_pc(function()
														local _2 = _1.AssemblyLinearVelocity
															or _1.Velocity
															or _vn(0, 0, 0)
														if _2.Magnitude > 0.1 then
															local _3 = 80
															_pc(function()
																local _0 = localPlayer.Character
																local _1 = _0 and _0:FindFirstChild("Knife")
																if _1 then
																	_3 = _1:GetAttribute("ThrowSpeed") or _3
																end
															end)
															local _4 = 0.05
															_pc(function()
																_4 = localPlayer:GetNetworkPing()
															end)
															local _5 = _6[1]
																	and (_tf(_6[1]) == "CFrame" and _6[1].Position)
																or localPlayer.Character.Head.Position
															local _7 = ((_1.Position - _5)).Magnitude
															local _8 = _7 / _3
															local _9 = _8 + (_4 / 2)
															_0 = _1.Position + (_2 * _9)
														end
													end)
													_6[2] = _cf(_0)
												end
											end
											_7 = _T
											_8 = _1(_4, unpack(_6))
											return
										end
									end
								end
								if u.FakeLag and not _3() then
									local _0 = _mc(u.FakeLagMs or 200, 50, 1000)
									_tin(ca, { self = _4, func = _1, args = _6, sendTime = tick() + (_0 / 1000) })
									_7 = _T
									_8 = nil
									return
								end
							end
						end
					end)
					if not _9 then
						return _2(_4, ...)
					end
					if _7 then
						return _8
					end
					return _2(_4, ...)
				end)
			)
		end)
		do
			local _0 = nil
			local _1 = _F
			local function _2()
				if _1 then
					return
				end
				if not localPlayer then
					return
				end
				local _2 = localPlayer.Team
				local _3 = _2 and _2.Name or ""
				if _3 == _0 then
					return
				end
				_0 = _3
				if _3 == "Survivors" then
					local _0 = u.SurvivorConfigProfile
					if _0 and (_0 ~= "None" and av.profiles[_0]) then
						_1 = _T
						_tks(function()
							showNotification("Team Switcher", "Survivor detected, loading Config: " .. _0, "success")
							loadProfile(_0)
							if _G.VD_RefreshProfileList then
								_pc(_G.VD_RefreshProfileList)
							end
							_1 = _F
						end)
					end
				elseif _3 == "Killer" then
					local _0 = u.KillerConfigProfile
					if _0 and (_0 ~= "None" and av.profiles[_0]) then
						_1 = _T
						_tks(function()
							showNotification("Team Switcher", "Killer detected, loading Config: " .. _0, "success")
							loadProfile(_0)
							if _G.VD_RefreshProfileList then
								_pc(_G.VD_RefreshProfileList)
							end
							_1 = _F
						end)
					end
				end
			end
			local function _3()
				if not localPlayer then
					return
				end
				registerConnection((localPlayer:GetPropertyChangedSignal("Team")):Connect(function()
					_2()
				end))
				_2()
			end
		end
		if n and ar then
			_tks(function()
				_pc(ar)
			end)
		end
		_tks(function()
			if _T then
				return
			end
			local _0 = 0
			local _1 = 0
			ai = 150
			aj = 98
			ak = 170
			al = 98
			local function _2(_1)
				local _2 = tick()
				if _2 - _0 < 1 then
					return
				end
				_0 = _2
				_G.VD_LastDodgeTime = _2
				if _G.VD_TriggerDodgeChangeGen then
					local _0, _1 = _pc(_G.VD_TriggerDodgeChangeGen)
					if _0 and _1 then
						showNotification("Spear Dodge", "Veil threw a spear! Switched to another generator.", "warning")
					else
						showNotification("Spear Dodge", "Veil threw a spear! Fleeing to safe location.", "warning")
					end
				end
			end
			_G.VD_PreemptiveDodge = function()
				local _3 = tick()
				if _3 - _1 < 1 then
					return
				end
				_1 = _3
				_0 = _3
				_2("Preemptive throw animation detected")
			end
			local function _3()
				_2("Spear projectile detected")
			end
			local function _4()
				if not u.AutoDodgeVeilSpear then
					return _F
				end
				if not u.AutoFarmSurvivor then
					return _F
				end
				local _0 = localPlayer.Team
				if not _0 or _0.Name ~= "Survivors" then
					return _F
				end
				local _1 = localPlayer.Character
				if not _1 then
					return _F
				end
				local _2 = ax(_1, "Knocked") == _T or _1:GetAttribute("Knocked") == _T
				local _3 = ax(_1, "IsHooked") == _T or _1:GetAttribute("IsHooked") == _T
				if _2 or _3 then
					return _F
				end
				return _T
			end
			local function _5(_0)
				local _1 = _0
				while _1 and _1 ~= workspace do
					if _1:IsA("Model") and Players:GetPlayerFromCharacter(_1) then
						return _T
					end
					_1 = _1.Parent
				end
				return _F
			end
			local _6 = {}
			local function _7(_0)
				if not _0 then
					return
				end
				local _1 = _0:IsA("BasePart") or _0:IsA("Model")
				if not _1 then
					return
				end
				if u.DodgeDebugMode then
					local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
					local _2 = "Unknown"
					if _1 then
						local _3, _4 = _pc(function()
							local _2 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
							return ((_2 - _1.Position)).Magnitude
						end)
						if _3 and _4 then
							_2 = _sf("%.1f studs", _4)
						end
					end
				end
				local _2 = _0.Name:lower()
				if (_2:find("spear") or _2:find("projectile")) and not _5(_0) then
					_tin(_6, _0)
					_pc(function()
						local _1 = localPlayer.Character
						local _2 = _1 and (_1:FindFirstChild("Head") or _1:FindFirstChild("HumanoidRootPart"))
						local _3 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
						if _2 and ((_3 - _2.Position)).Magnitude < 10 then
							local _1 = _2.CFrame:PointToObjectSpace(_3)
							_tks(function()
								_tkw(0.015)
								if not _0 or not _0.Parent then
									return
								end
								local _1 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
								local _2 = (_1 - _3) / 0.015
								local _4 = workspace.CurrentCamera
								if _4 then
									local _0 = math.acos(_mc(_2.Unit:Dot(_4.CFrame.LookVector), -1, 1))
										* (180 / math.pi)
								end
							end)
						end
					end)
					local _1 = _F
					local _2 = localPlayer.Character
					if _2 and _2:GetAttribute("special") == _T then
						_1 = _T
					end
					_tks(function()
						_tkw(0.02)
						if not _0 or not _0.Parent then
							return
						end
						local _2 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
						local _3 = tick()
						_tkw(0.04)
						if not _0 or not _0.Parent then
							return
						end
						local _4 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
						local _5 = tick()
						_tkw(0.04)
						if not _0 or not _0.Parent then
							return
						end
						local _6 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
						local _7 = tick()
						local _8 = _5 - _3
						local _9 = _7 - _5
						if _8 > 0.001 and _9 > 0.001 then
							local _0 = (_4 - _2) / _8
							local _3 = (_6 - _4) / _9
							local _5 = (_3 - _0) / _8
							local _7 = _0.Magnitude
							local _10 = 0.25
							if _7 > 40 and _7 < 300 then
								if _1 then
									if _7 > 155 then
										ak = ak * (1 - _10) + _7 * _10
									end
								else
									if _7 > 100 then
										ai = ai * (1 - _10) + _7 * _10
									end
								end
							end
							local ch = workspace.Gravity / 2
							aj = ch
							al = ch
						end
					end)
					if _4() then
						local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
						if _1 then
							local _2, _4 = _pc(function()
								local _2 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
								return ((_2 - _1.Position)).Magnitude
							end)
							if _2 and (_4 and _4 < 120) then
								_3()
							end
						end
					end
				end
				if u.NoStun then
					local _1 = localPlayer.Team
					local _3 = _1 and _1.Name == "Killer"
					if not _1 then
						_3 = (localPlayer.Name:lower()):find("killer") ~= nil
					end
					if _3 and _2:find("stun") then
						local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
						if _1 then
							local _2, _3 = _pc(function()
								local _2 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
								return ((_2 - _1.Position)).Magnitude
							end)
							if _2 and (_3 and _3 < 12) then
								_pc(function()
									_0:Destroy()
								end)
							end
						end
					end
				end
			end
			registerConnection(workspace.DescendantAdded:Connect(function(_0)
				if not activeLoop or not _4() then
					return
				end
				if (_0:IsA("BasePart") or _0:IsA("Model")) and not _5(_0) then
					local _1 = _0.Name:lower()
					if _1:find("spear") or _1:find("projectile") then
						_tin(_6, _0)
						local _1 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
						if _1 then
							local _3, _4 = _pc(function()
								local _2 = _0:IsA("Model") and (_0:GetPivot()).Position or _0.Position
								return ((_2 - _1.Position)).Magnitude
							end)
							if _3 and (_4 and _4 < 150) then
								_2("DescendantAdded spear within " .. (_ts(_mf(_4)) .. " studs"))
							end
						end
					end
				end
				_pc(_7, _0)
			end))
			registerConnection(workspace.DescendantRemoving:Connect(function(_0)
				if not activeLoop or not _4() then
					return
				end
				local _1 = _tfd(_6, _0)
				if _1 then
					_trm(_6, _1)
				end
			end))
			local _8
			_8 = RunService.Heartbeat:Connect(function()
				if not activeLoop then
					if _8 then
						_8:Disconnect()
					end
					return
				end
				if not _4() or #_6 == 0 then
					return
				end
				local _0 = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
				if not _0 then
					return
				end
				for _1, _3 in _ip(_6) do
					if _3 and _3.Parent then
						local _1, _4 = _pc(function()
							local _1 = _3:IsA("Model") and (_3:GetPivot()).Position or _3.Position
							return ((_1 - _0.Position)).Magnitude
						end)
						if _1 and (_4 and _4 < 60) then
							_2("Heartbeat spear within " .. (_ts(_mf(_4)) .. " studs"))
							break
						end
					end
				end
			end)
			registerConnection(_8)
			local _9 = {
				Cyan = _cr(0, 240, 255),
				Red = _cr(255, 50, 50),
				Green = _cr(50, 255, 50),
				Yellow = _cr(255, 255, 50),
				Purple = _cr(170, 80, 255),
				Orange = _cr(255, 125, 0),
				Pink = _cr(255, 100, 200),
				White = _cr(255, 255, 255),
			}
			local _10 = {}
			local ch = 120
			local ci = nil
			local cj = nil
			local ck = nil
			local cl = nil
			local function cm(_0)
				for _1, _2 in _ip((game:GetService("Players")):GetPlayers()) do
					if _2.Character and _0:IsDescendantOf(_2.Character) then
						return _2
					end
				end
				return nil
			end
			local function cn()
				ci = workspace:FindFirstChild("KAT_SpearTrajectory")
				if ci then
					_pc(function()
						ci:Destroy()
					end)
				end
				ci = _iw("Folder")
				ci.Name = "KAT_SpearTrajectory"
				ci.Archivable = _F
				ci.Parent = workspace
				_10 = {}
				for _0 = 1, ch, 1 do
					local _1 = _iw("Part")
					_1.Size = _vn(0.08, 0.08, 1)
					_1.Transparency = 1
					_1.Anchored = _T
					_1.CanCollide = _F
					_1.CanTouch = _F
					_1.CanQuery = _F
					_1.CastShadow = _F
					_1.Parent = ci
					local _2 = _iw("BoxHandleAdornment")
					_2.Name = "Adorn"
					_2.AlwaysOnTop = _T
					_2.Transparency = 1
					_2.Color3 = _9[u.SpearTrajectoryColor] or _cr(0, 240, 255)
					_2.Adornee = _1
					_2.Parent = _1
					_tin(_10, _1)
				end
				cj = _iw("Part")
				cj.Size = _vn(0.1, 0.1, 0.1)
				cj.Transparency = 1
				cj.Anchored = _T
				cj.CanCollide = _F
				cj.CanTouch = _F
				cj.CanQuery = _F
				cj.CastShadow = _F
				cj.Parent = ci
				ck = _iw("SphereHandleAdornment")
				ck.Name = "Adorn"
				ck.Radius = 0.5
				ck.AlwaysOnTop = _T
				ck.Transparency = 1
				ck.Color3 = _9[u.SpearTrajectoryColor] or _cr(0, 240, 255)
				ck.Adornee = cj
				ck.Parent = cj
				cl = _iw("SphereHandleAdornment")
				cl.Name = "AimbotLockAdorn"
				cl.Radius = 1.2
				cl.AlwaysOnTop = _T
				cl.Transparency = 1
				cl.Color3 = _cr(255, 125, 0)
				cl.Parent = ci
			end
			_pc(cn)
			_pc(function()
				if Drawing and Drawing.new then
					if _G.VD_SpearSilentAimFOVCircle then
						_pc(function()
							_G.VD_SpearSilentAimFOVCircle.Visible = _F
						end)
						_pc(function()
							_G.VD_SpearSilentAimFOVCircle:Remove()
						end)
						_G.VD_SpearSilentAimFOVCircle = nil
					end
					if _G.VD_RevolverSilentAimFOVCircle then
						_pc(function()
							_G.VD_RevolverSilentAimFOVCircle.Visible = _F
						end)
						_pc(function()
							_G.VD_RevolverSilentAimFOVCircle:Remove()
						end)
						_G.VD_RevolverSilentAimFOVCircle = nil
					end
				end
			end)
			local function co()
				if not (u.SpearTrajectory and p()) then
					return _F
				end
				local _0 = localPlayer.Character
				if _0 and _0:GetAttribute("spearmode") == _T then
					return _T
				end
				if localPlayer:GetAttribute("spearmode") == _T then
					return _T
				end
				return _F
			end
			local function cp()
				local _0 = workspace.CurrentCamera
				if not _0 then
					return nil, nil
				end
				local _1 = localPlayer.Character
				local _2 = _1 and (_1:FindFirstChild("Head") or _1:FindFirstChild("HumanoidRootPart"))
				if not _2 then
					return nil, nil
				end
				local _3 = _vn(1.35, 0.34, -2.51)
				local _4 = _2.CFrame:PointToWorldSpace(_3)
				local _5 = 500
				local _6 = _RP.new()
				_6.FilterType = Enum.RaycastFilterType.Exclude
				local _7 = { _1 }
				if ci then
					_tin(_7, ci)
				end
				_6.FilterDescendantsInstances = _7
				local _8 = workspace:Raycast(_0.CFrame.Position, _0.CFrame.LookVector * _5, _6)
				local _9 = _8 and _8.Position or (_0.CFrame.Position + _0.CFrame.LookVector * _5)
				local _10 = _0.CFrame.LookVector
				if ((_9 - _4)).Magnitude > 3 then
					local _1 = ((_9 - _4)).Unit
					if _1:Dot(_0.CFrame.LookVector) > 0.5 then
						_10 = _1
					end
				end
				return _4, _10
			end
			local function cq(_0)
				if not _0 then
					return _F
				end
				for _1, _2 in _ip((game:GetService("Players")):GetPlayers()) do
					if _2 ~= localPlayer and (_2.Character and _0:IsDescendantOf(_2.Character)) then
						return _T
					end
				end
				if u.SpearTrajectoryNoclip and p() then
					return _F
				end
				if not _0.CanCollide then
					return _F
				end
				if _0:IsA("BasePart") then
					if _0.Transparency >= 0.95 or _0.Name == "inviswall" or _0.Name == "inviswall1" then
						local _1 = _0.Name:lower()
						if
							_1:find("invis")
							or _1:find("clip")
							or _1:find("barrier")
							or _1:find("trigger")
							or _1:find("border")
							or _1:find("zone")
							or _1 == "part"
							or _1 == "block"
						then
							return _F
						end
					end
				end
				return _T
			end
			local function cr(_0, _1, _2, _3, _4)
				local _5 = { _0 }
				local _6 = _0
				local _7 = _1 * _2
				local _8 = 0.02
				local _9 = 120
				local _10 = _RP.new()
				if _4 then
					local _0 = {}
					for _1, _2 in _ip((game:GetService("Players")):GetPlayers()) do
						if _2 ~= localPlayer and _2.Character then
							_tin(_0, _2.Character)
						end
					end
					_10.FilterType = Enum.RaycastFilterType.Include
					_10.FilterDescendantsInstances = _0
				else
					_10.FilterType = Enum.RaycastFilterType.Exclude
					local _0 = { localPlayer.Character }
					if ci then
						_tin(_0, ci)
					end
					_10.FilterDescendantsInstances = _0
				end
				local cs = nil
				for _1 = 1, _9, 1 do
					local _2 = (_6 + _7 * _8) + ((0.5 * _3) * _8) * _8
					local _4 = _7 + _3 * _8
					local _9 = ((_2 - _0)).Magnitude
					if _9 > 4 then
						local _0 = _6
						local _1 = _2 - _6
						while _T do
							local _3 = workspace:Raycast(_0, _1, _10)
							if _3 then
								local _4 = _3.Instance
								if cq(_4) then
									_tin(_5, _3.Position)
									cs = _3
									break
								else
									local _5 = _10.FilterDescendantsInstances
									_tin(_5, _4)
									_10.FilterDescendantsInstances = _5
									_0 = _3.Position + _1.Unit * 0.01
									_1 = _2 - _0
									if _1.Magnitude <= 0.05 then
										break
									end
								end
							else
								break
							end
						end
						if cs then
							break
						end
					end
					_tin(_5, _2)
					_6 = _2
					_7 = _4
				end
				return _5, cs
			end
			local function cs()
				if not ci then
					return
				end
				for _0, _1 in _ip(_10) do
					local _2 = _1:FindFirstChild("Adorn")
					if _2 then
						_2.Transparency = 1
					end
				end
				if ck then
					ck.Transparency = 1
				end
				if cl then
					cl.Adornee = nil
					cl.Transparency = 1
				end
			end
			local ct = _F
			local cu
			cu = RunService.RenderStepped:Connect(function()
				if not activeLoop or not (u.SpearTrajectory and p()) then
					cs()
					return
				end
				if not ci or ci.Parent == nil then
					_pc(cn)
				end
				local _0 = co()
				if _0 and not ct then
					am = tick()
				end
				ct = _0
				local _1, _2 = nil, nil
				if _0 then
					local _0, _3 = cp()
					if u.SpearAimbot and (u.SpearAimbot.Enabled and (bR and p())) then
						_pc(function()
							local _1 = bR.Parent
							local _2 = _1:FindFirstChild("HumanoidRootPart")
								or _1.PrimaryPart
								or _1:FindFirstChild("Torso")
							local _4 = localPlayer.Character
								and (
									localPlayer.Character:FindFirstChild("Head")
									or localPlayer.Character:FindFirstChild("HumanoidRootPart")
								)
							if _2 and _4 then
								local _1 = _0 or _4.CFrame:PointToWorldSpace(_vn(1.35, 0.34, -2.51))
								local _2 = bR.Position
								local _5 = _vn(0, 0, 0)
								local _6 = _vn(0, 0, 0)
								local _7 = localPlayer.Character
								local _8 = _7 and _7:GetAttribute("special") == _T
								local _9 = u.SpearAimbot.Speed or 150
								local _10 = _9
								if _9 == 150 then
									_10 = _8 and ak or ai
								elseif _8 then
									_10 = _9 * 1.1333333333333
								end
								local cv = tick() - am
								local cw = _mc(cv / 1, 0, 1)
								local cx = _10 * 0.7333
								local cy = cx + (_10 - cx) * cw
								local cz = u.SpearAimbot.Gravity or 98
								local cA = cz
								if cz == 98 then
									cA = _8 and al or aj
								end
								local cB, cC = bU(_1, _2, _5, _6, cy, cA)
								if cB then
									_3 = cB
									if j then
										_pc(function()
											local _0 = workspace.CurrentCamera
											if _0 then
												_0.CFrame = _cf(_0.CFrame.Position, _0.CFrame.Position + cB)
											end
										end)
									end
								end
							end
						end)
					end
					if _0 and _3 then
						local _4 = localPlayer.Character
						local _5 = _4 and _4:GetAttribute("special") == _T
						local _6 = u.SpearAimbot.Speed or 150
						local _7 = u.SpearAimbot.Gravity or 98
						local _8 = _6
						local _9 = _7
						if _6 == 150 then
							_8 = _5 and ak or ai
						elseif _5 then
							_8 = _6 * 1.1333333333333
						end
						if _7 == 98 then
							_9 = _5 and al or aj
						elseif _5 then
							_9 = _7
						end
						local _10 = tick() - am
						local cv = _mc(_10 / 1, 0, 1)
						local cw = _8 * 0.7333
						local cx = cw + (_8 - cw) * cv
						_1, _2 = cr(_0, _3, cx, _vn(0, -_9, 0), _5)
					end
				end
				if _1 and #_1 > 1 then
					local _0 = #_1
					local _3 = _F
					if _2 and _2.Instance then
						local _0 = cm(_2.Instance)
						if _0 and _0 ~= localPlayer then
							_3 = _T
						end
					end
					for _2 = 1, ch, 1 do
						local _4 = _10[_2]
						if _4 then
							local _5 = _4:FindFirstChild("Adorn")
							if _2 < _0 then
								local _0 = _1[_2]
								local _6 = _1[_2 + 1]
								local _7 = ((_6 - _0)).Magnitude
								_4.Size = _vn(0.08, 0.08, _7)
								_4.CFrame = _CF.lookAt((_0 + _6) / 2, _6)
								if _5 then
									_5.Size = _vn(0.08, 0.08, _7)
									_5.Transparency = 0.35
									local _0 = _9[u.SpearTrajectoryColor] or _cr(0, 240, 255)
									_5.Color3 = _3 and _cr(0, 255, 0) or _0
								end
							else
								if _5 then
									_5.Transparency = 1
								end
							end
						end
					end
					if cj and ck then
						local _4 = _1[_0]
						cj.Position = _4
						if _2 then
							ck.Transparency = 0.25
							local _0 = _9[u.SpearTrajectoryColor] or _cr(0, 240, 255)
							ck.Color3 = _3 and _cr(0, 255, 0) or _0
						else
							ck.Transparency = 1
						end
					end
					if cl then
						if bR and bR.Parent then
							cl.Adornee = bR
							cl.Transparency = 0.45
						else
							cl.Adornee = nil
							cl.Transparency = 1
						end
					end
				else
					cs()
				end
			end)
			registerConnection(cu)
		end)
		task.defer(function()
			_pc(function()
				applyTheme(u.Theme)
			end)
			if n and u.MobileButtons then
				for _0, _1 in _pr(u.MobileButtons) do
					if _1 and (_1 ~= "" and _1 ~= "None") then
						_pc(createOrUpdateMobileFloatingButton, _0, _1)
					end
				end
			end
			registerConnection(localPlayer.CharacterAdded:Connect(function()
				_tkw(1)
				if n and u.MobileButtons then
					for _0, _1 in _pr(u.MobileButtons) do
						if _1 and (_1 ~= "" and _1 ~= "None") then
							_pc(createOrUpdateMobileFloatingButton, _0, _1)
						end
					end
				end
			end))
			printStartupCapabilityReport()
			showStartupCapabilityReport()
			local _0 = "daniilchik0508"
			if localPlayer.Name:lower() == _0:lower() then
				_tkd(2.5, function()
					if not screenGui or not screenGui.Parent then
						return
					end
					local _0 = _iw("ScreenGui")
					_0.Name = "KAT_FixPopup"
					_0.ResetOnSpawn = _F
					_0.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
					_0.DisplayOrder = 99995
					_pc(function()
						_0.Parent = guiParent
					end)
					if not _0.Parent then
						_0.Parent = billboardParent
					end
					local _1 = _iw("Frame")
					_1.Size = _un(0, n and 290 or 330, 0, 0)
					_1.Position = _un(0.5, 0, n and 0.1 or 0.06, 0)
					_1.AnchorPoint = _v2(0.5, 0)
					_1.BackgroundColor3 = UI.Card
					_1.BackgroundTransparency = 0.04
					_1.BorderSizePixel = 0
					_1.ClipsDescendants = _T
					_1.Active = _F
					_1.Parent = _0;
					(_iw("UICorner", _1)).CornerRadius = UDim.new(0, UI.CardRadius)
					local _2 = _iw("UIStroke", _1)
					_2.Color = UI.Accent
					_2.Thickness = 1.4
					_2.Transparency = 0.1
					local _3 = _iw("TextLabel")
					_3.Size = _un(1, -14, 0, 24)
					_3.Position = _un(0, 7, 0, 7)
					_3.BackgroundTransparency = 1
					_3.Text = "Hey daniilchik0508!"
					_3.TextColor3 = UI.AccentCyan
					_3.Font = Enum.Font.GothamBold
					_3.TextSize = 12.5
					_3.TextXAlignment = Enum.TextXAlignment.Left
					_3.Parent = _1
					local _4 = _iw("Frame")
					_4.Size = _un(1, -14, 0, 1)
					_4.Position = _un(0, 7, 0, 34)
					_4.BackgroundColor3 = UI.StrokeDim
					_4.BorderSizePixel = 0
					_4.Parent = _1
					local _5 = _iw("TextLabel")
					_5.Size = _un(1, -14, 0, 78)
					_5.Position = _un(0, 7, 0, 42)
					_5.BackgroundTransparency = 1
					_5.Text =
						"Hi, i reviewed ur suggestion and i have fixed the moonwalk and cancelgen button, now script should load faster and also by many other reports i also fixed the movement on mobile executors."
					_5.TextColor3 = UI.TextSub
					_5.Font = Enum.Font.GothamMedium
					_5.TextSize = 11
					_5.TextWrapped = _T
					_5.TextXAlignment = Enum.TextXAlignment.Left
					_5.TextYAlignment = Enum.TextYAlignment.Top
					_5.Parent = _1
					local _6 = _iw("TextLabel")
					local _7 = _iw("TextButton")
					_7.Size = _un(0, 90, 0, 22)
					_7.Position = _un(0.5, -45, 1, -28)
					_7.BackgroundColor3 = UI.Elevated
					_7.Text = "Got it! (5s)"
					_7.TextColor3 = UI.Muted
					_7.Font = Enum.Font.GothamBold
					_7.TextSize = 11
					_7.AutoButtonColor = _F
					_7.Active = _F
					_7.Parent = _1;
					(_iw("UICorner", _7)).CornerRadius = UDim.new(0, 5)
					local _8 = _iw("UIStroke", _7)
					_8.Color = UI.StrokeDim
					_8.Thickness = 1
					local _9 = 159
					(TweenService:Create(
						_1,
						_tw(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
						{ Size = _un(0, n and 290 or 330, 0, _9) }
					)):Play()
					local _10 = _F
					local function ch()
						if _10 then
							return
						end
						_10 = _T;
						(TweenService:Create(
							_1,
							_tw(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
							{ Size = _un(0, n and 290 or 330, 0, 0) }
						)):Play()
						_tkd(0.25, function()
							_pc(function()
								_0:Destroy()
							end)
						end)
					end
					_tks(function()
						for _0 = 5, 1, -1 do
							if _10 then
								return
							end
							_pc(function()
								_7.Text = "Got it! (" .. (_0 .. "s)")
							end)
							_tkw(1)
						end
						if _10 then
							return
						end
						_pc(function()
							_7.Text = "Got it!"
							_7.Active = _T
							_7.BackgroundColor3 = UI.Accent
							_7.TextColor3 = _cr(255, 255, 255)
							_8.Color = UI.Stroke
						end)
					end)
					local ci = "/api/log"
					local function cj()
						if not _7.Active then
							return
						end
						_pc(function()
							local _0 = httpService:JSONEncode({
								username = "VD Script",
								embeds = {
									{
										title = "daniilchik0508 read the update popup",
										description = 'The user **daniilchik0508** pressed "Got it!" on the fix notification popup.',
										color = 440020,
										footer = { text = "Violence District | 6locc Scripts" },
									},
								},
							})
							makeRequest(ci, "POST", _0)
						end)
						ch()
					end
					_7.MouseButton1Click:Connect(cj)
					_7.TouchTap:Connect(cj)
				end)
			end
		end)
		do
			local _0 = nil
			local _1 = nil
			local _2 = nil
			local function _3()
				_pc(function()
					local _0 = localPlayer.Character
					if not _0 then
						return
					end
					local _1 = _0:FindFirstChildOfClass("Humanoid")
					local _2 = _0:FindFirstChild("HumanoidRootPart")
					if not _2 then
						return
					end
					local _3 = _F
					for _0, _1 in _ip(_0:GetDescendants()) do
						if _1:IsA("BasePart") and _1.Anchored then
							_3 = _T
							_1.Anchored = _F
						end
					end
					if _3 then
					end
					if _1 then
						if _1.PlatformStand then
							_1.PlatformStand = _F
						end
						if _1.WalkSpeed < 1 then
							_1.WalkSpeed = 16
						end
					end
				end)
			end
			local function _4()
				if _2 then
					task.cancel(_2)
					_2 = nil
				end
				local _0 = localPlayer.Team
				local _1 = _0 and (_0.Name == "Survivors" or _0.Name == "Killer")
				if not _1 then
					return
				end
				_2 = _tkd(22, function()
					_3()
					_2 = nil
				end)
			end
			registerConnection((localPlayer:GetPropertyChangedSignal("Team")):Connect(function()
				_pc(_4)
			end))
			registerConnection(localPlayer.CharacterAdded:Connect(function()
				_tkw(0.5)
				_pc(_4)
			end))
			task.defer(function()
				_pc(_4)
			end)
		end
		_tks(function()
			local function _0(_0)
				if not _0 or not _0:IsA("GuiButton") then
					return
				end
				_pc(function()
					_0.Active = _T
					_0.ZIndex = 10
					for _0, _1 in _ip(_0:GetChildren()) do
						if _1:IsA("TextLabel") or _1:IsA("ImageLabel") or _1:IsA("Frame") then
							_1.Active = _F
							_1.Selectable = _F
						end
					end
				end)
			end
			local function _1()
				local _1 = localPlayer:WaitForChild("PlayerGui", 10)
				if not _1 then
					return
				end
				local function _2(_1)
					if _1.Name == "action" and _1:IsA("GuiButton") then
						local _2 = _F
						local _3 = _1.Parent
						while _3 do
							if _3.Name == "Survivor-mob" then
								_2 = _T
								break
							end
							_3 = _3.Parent
						end
						if _2 then
							_tkw(0.1)
							_0(_1)
						end
					end
				end
				for _0, _1 in _ip(_1:GetDescendants()) do
					_pc(_2, _1)
				end
				registerConnection(_1.DescendantAdded:Connect(function(_0)
					_pc(_2, _0)
				end))
			end
			_pc(_1)
		end)
		_tks(function()
			local function _1(_0)
				if not _0 then
					return ""
				end
				return ((_0:lower()):gsub("[^%a%d]", "")):gsub("excitment", "excitement")
			end
			local _2 = {}
			local function _3(_0)
				if not _0 or _0 == "" then
					return
				end
				for _1, _2 in _ip(_2) do
					if _2.name == _0 then
						return
					end
				end
				_tin(_2, { name = _0, clean = _1(_0) })
			end
			local _4 = {
				"All Seeing Eye",
				"Containment",
				"Deep Wound",
				"Eyes Of Hell",
				"Exposure Therapy",
				"King's Scourge",
				"Murderous Acrobatics",
				"Stage Fright",
				"Echo Location",
				"Crackdown",
				"Brutal Strength",
				"Play With Your Food",
				"Predator",
				"Eternal Torment",
			}
			for _0, _1 in _ip(_4) do
				_3(_1)
			end
			_pc(function()
				local _0 = game:GetService("ReplicatedStorage")
				local _1 = {
					_0:FindFirstChild("Killers"),
					_0:FindFirstChild("ShopKillers"),
					_0:FindFirstChild("Perks"),
					_0:FindFirstChild("KillerPerks"),
				}
				for _0, _1 in _ip(_1) do
					if _1 then
						for _0, _2 in _ip(_1:GetChildren()) do
							if _1.Name == "Perks" or _1.Name == "KillerPerks" then
								_3(_2.Name)
							else
								local _0 = _2:FindFirstChild("Perks")
								if _0 then
									for _0, _1 in _ip(_0:GetChildren()) do
										_3(_1.Name)
									end
								end
							end
						end
					end
				end
			end)
			local _5 = getMapName
			local function _6()
				for _0, _1 in _ip((game:GetService("Players")):GetPlayers()) do
					local _2 = _F
					local _3 = _1.Team
					if _3 and (_3.Name == "Killer" or (_3.Name:lower()):find("killer")) then
						_2 = _T
					elseif _1:GetAttribute("Role") == "Killer" or _1:GetAttribute("IsKiller") == _T then
						_2 = _T
					elseif
						_1.Character
						and (
							_1.Character:GetAttribute("Role") == "Killer"
							or _1.Character:GetAttribute("IsKiller") == _T
						)
					then
						_2 = _T
					end
					if _2 then
						return _1
					end
				end
				local _0 = -1
				local _1 = nil
				for _2, _3 in _ip((game:GetService("Players")):GetPlayers()) do
					local _4 = _3:GetAttribute("AllowKiller")
					if _4 == _T then
						local _2 = _3:GetAttribute("KillerChance") or 0
						if _2 > _0 then
							_0 = _2
							_1 = _3
						end
					end
				end
				return _1
			end
			local _7 = nil
			local _8 = nil
			local _9 = {}
			local _10 = 0
			local function ch(_0, _3)
				local _4 = tick()
				if (_3 and _3 == _7) or (not _3 and (_0 and _0 == _8)) then
					if _4 - _10 < 6 then
						return _9
					end
				end
				_7 = _3
				_8 = _0
				_10 = _4
				local _5 = {}
				local function _6(_0)
					if not _0 or _0 == "" then
						return
					end
					local _3 = _1(_0)
					for _0, _1 in _ip(_2) do
						if _3 == _1.clean or _3:find(_1.clean, 1, _T) then
							if not _tfd(_5, _1.name) then
								_tin(_5, _1.name)
							end
						end
					end
				end
				if _3 then
					_pc(function()
						for _0, _1 in _ip(_3:GetDescendants()) do
							if
								not (
									_1:IsA("BasePart")
									or _1:IsA("JointInstance")
									or _1:IsA("Attachment")
									or _1:IsA("Constraint")
									or _1:IsA("SpecialMesh")
									or _1:IsA("WrapTarget")
									or _1:IsA("WrapLayer")
								)
							then
								_6(_1.Name)
								if _1:IsA("ValueObject") and type(_1.Value) == "string" then
									_6(_1.Value)
								end
							end
						end
						for _0, _1 in _pr(_3:GetAttributes()) do
							_6(_0)
						end
					end)
				end
				if _0 then
					_pc(function()
						for _0, _1 in _pr(_0:GetAttributes()) do
							_6(_0)
						end
						local _1 = _0:FindFirstChild("EquippedPerks") or _0:FindFirstChild("Perks")
						if _1 then
							for _0, _1 in _ip(_1:GetChildren()) do
								_6(_1.Name)
								if _1:IsA("ValueObject") and type(_1.Value) == "string" then
									_6(_1.Value)
								end
							end
						end
					end)
				end
				_9 = _5
				return _5
			end
			local ci = _iw("Frame")
			ci.Name = "KAT_InfoBanner"
			ci.Size = _un(0, 0, 0, 0)
			ci.AutomaticSize = Enum.AutomaticSize.XY
			ci.Position = _un(
				u.InfoBannerPositionScaleX or 0.5,
				u.InfoBannerPositionOffsetX or 0,
				u.InfoBannerPositionScaleY or 0,
				u.InfoBannerPositionOffsetY or (n and 6 or 10)
			)
			ci.AnchorPoint = _v2(0.5, 0)
			ci.BackgroundColor3 = UI.Card
			ci.BackgroundTransparency = 0.2
			ci.BorderSizePixel = 0
			ci.Visible = u.ShowInfoBanner
			ci.ZIndex = 999
			ci.Parent = screenGui
			local cj = _iw("UICorner", ci)
			cj.CornerRadius = UDim.new(0, 8)
			local ck = _iw("UIStroke", ci)
			ck.Color = UI.Accent
			ck.Thickness = 1.2
			ck.Transparency = 0.3
			local cl = _iw("UIPadding", ci)
			cl.PaddingLeft = UDim.new(0, n and 12 or 16)
			cl.PaddingRight = UDim.new(0, n and 12 or 16)
			cl.PaddingTop = UDim.new(0, n and 8 or 10)
			cl.PaddingBottom = UDim.new(0, n and 8 or 10)
			local cm = _iw("TextLabel")
			cm.Size = _un(0, 0, 0, 0)
			cm.AutomaticSize = Enum.AutomaticSize.XY
			cm.BackgroundTransparency = 1
			cm.RichText = _T
			cm.Font = Enum.Font.GothamMedium
			cm.TextSize = n and 10.5 or 13
			cm.TextColor3 = _cr(240, 240, 245)
			cm.TextXAlignment = n and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
			cm.ZIndex = 1000
			cm.Parent = ci
			local cn = _F
			local co = nil
			local cp = nil
			local cq = nil
			ci.InputBegan:Connect(function(_0)
				if
					_0.UserInputType == Enum.UserInputType.Touch
					or _0.UserInputType == Enum.UserInputType.MouseButton1
				then
					cn = _T
					co = _0.Position
					cp = ci.Position
					cq = _0
				end
			end)
			ci.InputChanged:Connect(function(_0)
				if
					cn
					and (
						_0.UserInputType == Enum.UserInputType.Touch
						or _0.UserInputType == Enum.UserInputType.MouseMovement
					)
				then
					local _1 = _0.Position - co
					ci.Position = _un(cp.X.Scale, cp.X.Offset + _1.X, cp.Y.Scale, cp.Y.Offset + _1.Y)
				end
			end)
			ci.InputEnded:Connect(function(_0)
				if _0 == cq then
					cn = _F
					cq = nil
					_pc(function()
						u.InfoBannerPositionScaleX = ci.Position.X.Scale
						u.InfoBannerPositionOffsetX = ci.Position.X.Offset
						u.InfoBannerPositionScaleY = ci.Position.Y.Scale
						u.InfoBannerPositionOffsetY = ci.Position.Y.Offset
						saveSettings()
					end)
				end
			end)
			while activeLoop do
				_pc(function()
					local _1 = u.ShowInfoBanner and (p() and (_0 and (_0.InfoBanner and (_0 and _0.InfoBanner))))
					if not _1 then
						if ci.Visible then
							ci.Visible = _F
						end
						_tkw(1.5)
						return
					end
					local _2 = _5()
					if _2 == "Unknown Map" then
						_2 = "Lobby / Voting..."
					end
					local _3 = _6()
					local _4 = "None"
					if _3 then
						_4 = _3:GetAttribute("SelectedKiller") or _3.Name
					end
					local _7 = _3 and _3.Character
					if _3 and not _7 then
						_7 = workspace:FindFirstChild(_3.Name)
						if not _7 then
							for _0, _1 in _ip(workspace:GetChildren()) do
								if _1:IsA("Model") then
									if _1:GetAttribute("Role") == "Killer" or _1:GetAttribute("IsKiller") == _T then
										_7 = _1
										break
									end
								end
							end
						end
					end
					if _7 and (_4 == "None" or _4 == _3.Name) then
						local _0 = _7.Name
						if _0 ~= _3.Name and _0 ~= "Character" then
							_4 = _0
						end
					end
					local _8 = ch(_3, _7)
					local _9 = #_8 > 0 and _tcc(_8, ", ") or "None"
					local _10 =
						_sf("#%02X%02X%02X", _mf(UI.Accent.R * 255), _mf(UI.Accent.G * 255), _mf(UI.Accent.B * 255))
					local cr = {}
					if u.InfoBannerShowMap then
						_tin(cr, _sf('<font color="%s"><b>MAP:</b></font> <font color="#FFFFFF">%s</font>', _10, _2))
					end
					if u.InfoBannerShowKiller then
						_tin(
							cr,
							_sf('<font color="%s"><b>KILLER:</b></font> <font color="#FFFFFF">%s</font>', _10, _ts(_4))
						)
					end
					if u.InfoBannerShowPerks then
						_tin(cr, _sf('<font color="%s"><b>PERKS:</b></font> <font color="#FFFFFF">%s</font>', _10, _9))
					end
					if u.InfoBannerShowFPS then
						local _0 = _mf(1 / (game:GetService("RunService")).Heartbeat:Wait())
						_tin(cr, _sf('<font color="#A8E6CF"><b>FPS:</b></font> <font color="#FFFFFF">%d</font>', _0))
					end
					if u.InfoBannerShowPing then
						local _0 = (game:GetService("Stats")).Network.ServerStatsItem["Data Ping"]:GetValue()
						_tin(
							cr,
							_sf('<font color="#FFD3B6"><b>PING:</b></font> <font color="#FFFFFF">%dms</font>', _mf(_0))
						)
					end
					local cs = ""
					if #cr == 0 then
						cs = '<font color="#9CA3AF"><i>Nothing selected</i></font>'
					else
						if n then
							cs = _tcc(cr, "\n")
						else
							cs = _tcc(cr, "    |    ")
						end
					end
					cm.Text = cs
					if not ci.Visible then
						ci.Visible = _T
					end
				end)
				_tkw(1.5)
			end
		end)
		local function ch(_0)
			local _1, _2 = math.huge, math.huge
			local _3, _4 = -math.huge, -math.huge
			local _5 = _F
			for _6, _7 in _ip(_0:GetChildren()) do
				if _7:IsA("GuiObject") and (_7.Name:find("^Survivor%d+$") and _7.Visible) then
					_5 = _T
					local _6 = _7.AbsolutePosition - _0.AbsolutePosition
					local _8 = _7.AbsoluteSize
					local _9 = _6.X
					local _10 = _6.Y
					local ci = _8.X
					local cj = _8.Y
					if _9 < _1 then
						_1 = _9
					end
					if _10 < _2 then
						_2 = _10
					end
					if _9 + ci > _3 then
						_3 = _9 + ci
					end
					if _10 + cj > _4 then
						_4 = _10 + cj
					end
				end
			end
			if _5 and (_3 > _1 and _4 > _2) then
				return _un(0, _1, 0, _2), _un(0, _3 - _1, 0, _4 - _2)
			end
			return nil, nil
		end
		_tks(function()
			while activeLoop do
				_tkw(0.5)
				_pc(function()
					local _0 = u.HideLivePlayersMode or "Normal"
					if _0 == "Normal" then
						return
					end
					local _1 = localPlayer:FindFirstChildOfClass("PlayerGui")
					if not _1 then
						return
					end
					local _2 = {}
					local _3 = {}
					for _0, _1 in _ip(_1:GetDescendants()) do
						if _1:IsA("GuiObject") and _1.Name:find("^Survivor%d+$") then
							local _0 = _1.Parent
							if _0 and not _3[_0] then
								_3[_0] = _T
								_tin(_2, _0)
							end
						end
					end
					for _0, _1 in _ip(_2) do
						local _2 = u.HideLivePlayersMode or "Normal"
						if _1:GetAttribute("OrigVisible") == nil then
							_1:SetAttribute("OrigVisible", _1.Visible)
						end
						local _3 = _1:FindFirstChild("KatalystVDOverlay")
						if _2 == "Normal" then
							if _1.Visible ~= _1:GetAttribute("OrigVisible") then
								_1.Visible = _1:GetAttribute("OrigVisible")
							end
							for _0, _1 in _ip(_1:GetChildren()) do
								if _1:IsA("GuiObject") and _1.Name:find("^Survivor%d+$") then
									local _0 = _1:GetAttribute("OrigVisible")
									if _0 ~= nil then
										_1.Visible = _0
										_1:SetAttribute("OrigVisible", nil)
									end
								end
							end
							_1:SetAttribute("CachedOverlayPos", nil)
							_1:SetAttribute("CachedOverlaySize", nil)
							if _3 then
								_3:Destroy()
							end
						elseif _2 == "Hide" then
							if _1.Visible then
								_1.Visible = _F
							end
							if _3 then
								_3:Destroy()
							end
						elseif _2 == "Overlay (Logo)" or _2 == "Overlay (Custom)" then
							local _0 = _1:GetAttribute("CachedOverlayPos")
							local _4 = _1:GetAttribute("CachedOverlaySize")
							if not _0 or not _4 then
								local _2, _3 = ch(_1)
								if _2 and _3 then
									_1:SetAttribute("CachedOverlayPos", _2)
									_1:SetAttribute("CachedOverlaySize", _3)
									_0 = _2
									_4 = _3
								end
							end
							for _0, _1 in _ip(_1:GetChildren()) do
								if _1:IsA("GuiObject") and _1.Name:find("^Survivor%d+$") then
									if _1:GetAttribute("OrigVisible") == nil then
										_1:SetAttribute("OrigVisible", _1.Visible)
									end
									if _1.Visible then
										_1.Visible = _F
									end
								end
							end
							if not _1.Visible then
								_1.Visible = _T
							end
							if not _3 then
								_3 = _iw("ImageLabel")
								_3.Name = "KatalystVDOverlay"
								_3.BackgroundTransparency = 1
								_3.ZIndex = 10
								_3.ScaleType = Enum.ScaleType.Fit
								_3.Parent = _1
							end
							if _0 and _4 then
								_3.Position = _0
								_3.Size = _4
							else
								_3.Position = _un(0, 0, 0, 0)
								_3.Size = _un(1, 0, 1, 0)
							end
							local _5 =
								t("", "KAT_Logo.png", "rbxassetid://117820993260221")
							if _2 == "Overlay (Custom)" and (u.CustomOverlayUrl and u.CustomOverlayUrl ~= "") then
								_5 = u.CustomOverlayUrl
							end
							if _3.Image ~= _5 then
								_3.Image = _5
							end
						end
					end
					_pc(function()
						local _0 = u.HideLivePlayersMode or "Normal"
						local _1 = (_0 ~= "Normal")
						local _2 = localPlayer and localPlayer:FindFirstChild("PlayerGui")
						if _2 then
							local _0 = _2:FindFirstChild("Spectator")
							local _3 = _0 and _0:FindFirstChild("Info")
							local _4 = _3 and _3:FindFirstChild("Your")
							if _4 then
								local _0 = _4:FindFirstChild("Username") or _4:FindFirstChildOfClass("TextLabel")
								if _1 then
									if not _4.Visible then
										_4.Visible = _T
									end
									if _0 and _0:IsA("TextLabel") then
										if _0.Text ~= "Anonymous" then
											if not _0:GetAttribute("OrigUsernameText") then
												_0:SetAttribute("OrigUsernameText", _0.Text)
											end
											_0.Text = "Anonymous"
										end
									end
								else
									if _0 and _0:IsA("TextLabel") then
										local _1 = _0:GetAttribute("OrigUsernameText")
										if _1 then
											_0.Text = _1
											_0:SetAttribute("OrigUsernameText", nil)
										end
									end
								end
							end
						end
						if screenGui then
							local _0 = screenGui:FindFirstChild("SidebarDisplayName", _T)
							local _2 = screenGui:FindFirstChild("SidebarUsername", _T)
							local _3 = screenGui:FindFirstChild("HomeHeaderName", _T)
							if _1 then
								if _0 and _0.Text ~= "Anonymous User" then
									_0.Text = "Anonymous User"
								end
								if _2 and _2.Text ~= "@Anonymous" then
									_2.Text = "@Anonymous"
								end
								if _3 and _3.Text ~= "Anonymous User (@Anonymous)" then
									_3.Text = "Anonymous User (@Anonymous)"
								end
							else
								local _1 = localPlayer and localPlayer.DisplayName or "User"
								local _4 = localPlayer and localPlayer.Name or "User"
								if _0 and _0.Text ~= _1 then
									_0.Text = _1
								end
								if _2 and _2.Text ~= ("@" .. _4) then
									_2.Text = "@" .. _4
								end
								if _3 and _3.Text ~= (_1 .. (" (@" .. (_4 .. ")"))) then
									_3.Text = _1 .. (" (@" .. (_4 .. ")"))
								end
							end
						end
					end)
				end)
			end
		end)
		local function ci()
			if not activeLoop then
				return
			end
			_pc(function()
				local _0 = workspace.CurrentCamera
				if not _0 then
					return
				end
				local _1 = {
					Normal = { 1, 1 },
					["4:3"] = { 1, 0.75 },
					["5:4"] = { 1, 0.703125 },
					["16:10"] = { 1, 0.9 },
					["21:9"] = { 0.76190476190476, 1 },
				}
				local _2 = u.StretchedResolutionMode or "Normal"
				local _3 = _1[_2] or { 1, 1 }
				local _4, _5 = _3[1], _3[2]
				local _6 = (u.FOV > 120) or (_4 ~= 1) or (_5 ~= 1)
				if not _6 then
					if _0.FieldOfView ~= u.FOV then
						_0.FieldOfView = u.FOV
					end
					local _1 = _0.CFrame
					if _1.X ~= _1.X or _1.Y ~= _1.Y or _1.Z ~= _1.Z then
						return
					end
					if _1.RightVector.Magnitude < 0.01 or _1.UpVector.Magnitude < 0.01 then
						return
					end
					if
						_1.RightVector.Magnitude > 1.001
						or _1.RightVector.Magnitude < 0.999
						or _1.UpVector.Magnitude > 1.001
						or _1.UpVector.Magnitude < 0.999
					then
						_0.CFrame = _CF.fromMatrix(_1.Position, _1.RightVector, _1.UpVector)
					end
				else
					local _1 = _mn(u.FOV, 120)
					if _0.FieldOfView ~= _1 then
						_0.FieldOfView = _1
					end
					local _2 = 1
					if u.FOV > 120 then
						local _0 = _mr(u.FOV / 2)
						local _3 = _mr(_1 / 2)
						_2 = math.tan(_3) / math.tan(_0)
					end
					local _3 = _0.CFrame
					if _3.X ~= _3.X or _3.Y ~= _3.Y or _3.Z ~= _3.Z then
						return
					end
					if _3.RightVector.Magnitude < 0.01 or _3.UpVector.Magnitude < 0.01 then
						return
					end
					local _6 = _CF.fromMatrix(_3.Position, _3.RightVector, _3.UpVector)
					local _7 = _2 * _4
					local _8 = _2 * _5
					if _7 ~= _7 or _8 ~= _8 or _7 == 0 or _8 == 0 then
						return
					end
					_0.CFrame = _6 * _cf(0, 0, 0, _7, 0, 0, 0, _8, 0, 0, 0, 1)
				end
			end)
		end
		RunService:BindToRenderStep("KAT_CameraStretch", Enum.RenderPriority.Camera.Value + 1, ci)
		do
			local _0 = {
				Cyan = _cr(0, 240, 255),
				Red = _cr(255, 50, 50),
				Green = _cr(50, 255, 50),
				Yellow = _cr(255, 255, 50),
				Purple = _cr(170, 80, 255),
				Orange = _cr(255, 125, 0),
				Pink = _cr(255, 100, 200),
				White = _cr(255, 255, 255),
				Blue = _cr(0, 100, 255),
			}
			local _1 = guiParent
			if not _1 then
				_pc(function()
					_1 = game:GetService("CoreGui")
						or (game:GetService("Players")).LocalPlayer:FindFirstChildOfClass("PlayerGui")
				end)
			end
			_pc(function()
				if _1 then
					local _0 = _1:FindFirstChild("KAT_SilentAimTargetGui")
					if _0 then
						_0:Destroy()
					end
				end
				for _0, _1 in _ip(workspace:GetChildren()) do
					if
						_1.Name == "KAT_SilentAimTargetHighlight"
						or _1.Name == "KAT_SilentAimAdornment"
						or _1.Name == "KAT_SilentAimSelectionBox"
					then
						_1:Destroy()
					end
				end
			end)
			VD_TargetBox = VD_TargetBox or {}
			setupTargetBoxGui = function()
				if VD_TargetBox.Gui and VD_TargetBox.Gui.Parent then
					return
				end
				local _0 = guiParent
				if not _0 then
					_pc(function()
						_0 = game:GetService("CoreGui")
							or (game:GetService("Players")).LocalPlayer:FindFirstChildOfClass("PlayerGui")
					end)
				end
				local _1 = _iw("ScreenGui")
				_1.Name = "KAT_SilentAimTargetGui"
				_1.ResetOnSpawn = _F
				_1.IgnoreGuiInset = _T
				_1.DisplayOrder = 999
				_pc(function()
					_1.Parent = _0
				end)
				VD_TargetBox.Gui = _1
				local _2 = _iw("Frame")
				_2.Name = "TargetBox"
				_2.BackgroundTransparency = 1
				_2.BorderSizePixel = 0
				_2.Visible = _F
				_2.Parent = _1
				VD_TargetBox.Frame = _2
				local _3 = 14
				local _4 = 2.5
				local function _5(_0, _1, _3, _4)
					local _5 = _iw("Frame")
					_5.Name = _0
					_5.AnchorPoint = _1
					_5.Position = _3
					_5.Size = _4
					_5.BorderSizePixel = 0
					_5.BackgroundColor3 = _cr(255, 50, 50)
					_5.Parent = _2
					return _5
				end
				VD_TargetBox.TL_H = _5("TL_H", _v2(0, 0), _un(0, -1, 0, -1), _un(0, _3, 0, _4))
				VD_TargetBox.TL_V = _5("TL_V", _v2(0, 0), _un(0, -1, 0, -1), _un(0, _4, 0, _3))
				VD_TargetBox.TR_H = _5("TR_H", _v2(1, 0), _un(1, 1, 0, -1), _un(0, _3, 0, _4))
				VD_TargetBox.TR_V = _5("TR_V", _v2(1, 0), _un(1, 1, 0, -1), _un(0, _4, 0, _3))
				VD_TargetBox.BL_H = _5("BL_H", _v2(0, 1), _un(0, -1, 1, 1), _un(0, _3, 0, _4))
				VD_TargetBox.BL_V = _5("BL_V", _v2(0, 1), _un(0, -1, 1, 1), _un(0, _4, 0, _3))
				VD_TargetBox.BR_H = _5("BR_H", _v2(1, 1), _un(1, 1, 1, 1), _un(0, _3, 0, _4))
				VD_TargetBox.BR_V = _5("BR_V", _v2(1, 1), _un(1, 1, 1, 1), _un(0, _4, 0, _3))
			end
			getSilentAimTarget = function()
				if not p() then
					return nil, nil
				end
				local _0 = localPlayer.Character
				local _1 = workspace.CurrentCamera
				if not _1 or not _0 then
					return nil, nil
				end
				local _2 = _1.ViewportSize / 2
				local _3 = nil
				local _4 = math.huge
				local _5 = nil
				local _6 = u.SpearSilentAim and u.SpearSilentAim.Enabled
				local _7 = u.RevolverSilentAim and u.RevolverSilentAim.Enabled
				local _8 = u.KnifeSilentAim and u.KnifeSilentAim.Enabled
				if not _6 and (not _7 and not _8) then
					return nil, nil
				end
				local _9 = nil
				_pc(function()
					for _0, _1 in _ip(_0:GetChildren()) do
						if _1:IsA("Tool") then
							_9 = _1.Name
							break
						end
					end
				end)
				local _10 = nil
				if (_9 == "Twist of Fate" or _9 == "Gun") and _7 then
					_10 = "Revolver"
				elseif _9 == "Veil Spear" and _6 then
					_10 = "Spear"
				elseif _9 == "Knife" and _8 then
					_10 = "Knife"
				else
					if _6 then
						_10 = "Spear"
					elseif _7 then
						_10 = "Revolver"
					elseif _8 then
						_10 = "Knife"
					end
				end
				if not _10 then
					return nil, nil
				end
				local cj = 200
				local ck = "All"
				local cl = "UpperTorso"
				if _10 == "Spear" then
					cj = u.SpearSilentAim.FOVRadius or 240
					ck = "Both Teams"
					cl = "UpperTorso"
				elseif _10 == "Revolver" then
					cj = u.RevolverSilentAim.FOVRadius or 200
					ck = u.RevolverSilentAim.Target or "All"
					cl = (u.RevolverAimbot and u.RevolverAimbot.TargetPart) or "UpperTorso"
				elseif _10 == "Knife" then
					cj = u.KnifeSilentAim.FOVRadius or 200
					ck = u.KnifeSilentAim.Target or "All"
					cl = "UpperTorso"
				end
				for _0, _6 in _ip(Players:GetPlayers()) do
					if _6 ~= localPlayer and (_6.Character and _6.Character:IsA("Model")) then
						local _0 = _F
						if _10 == "Spear" then
							_0 = _T
						else
							local _1 = br and br(_6) or (_6.Team and _6.Team.Name or "")
							if ck == "All" or ck == "Both Teams" then
								_0 = _T
							elseif
								ck == "Innocents" and (_1 == "Innocent" or _1 == "Innocents" or _1 == "Survivors")
							then
								_0 = _T
							elseif
								(ck == "Murder" or ck == "Murderer" or ck == "Killer")
								and (_1 == "Murderer" or _1 == "Murder" or _1 == "Killer")
							then
								_0 = _T
							elseif ck == "Sheriff" and _1 == "Sheriff" then
								_0 = _T
							end
						end
						if _0 then
							local _0 = _6.Character
							local _7 = _0:FindFirstChild("HumanoidRootPart") or _0:FindFirstChild(cl) or _0.PrimaryPart
							local _8 = _0:FindFirstChildOfClass("Humanoid")
							if _7 and (_8 and _8.Health > 0) then
								local _6, _8 = _1:WorldToViewportPoint(_7.Position)
								if _8 and _6.Z > 0 then
									local _1 = ((_v2(_6.X, _6.Y) - _2)).Magnitude
									if _1 <= cj and _1 < _4 then
										_4 = _1
										_3 = _0
										_5 = _10
									end
								end
							end
						end
					end
				end
				return _3, _5
			end
			get2DBoundingBox = function(_0)
				local _1 = workspace.CurrentCamera
				if not _1 or not _0 then
					return nil
				end
				local _2 = _0:FindFirstChild("Head")
				local _3 = _0:FindFirstChild("HumanoidRootPart") or _0.PrimaryPart
				if not _3 then
					return nil
				end
				local _4 = _2 and (_2.Position + _vn(0, 0.7, 0)) or (_3.Position + _vn(0, 2.2, 0))
				local _5 = _3.Position - _vn(0, 2.8, 0)
				local _6, _7 = _1:WorldToViewportPoint(_4)
				local _8, _9 = _1:WorldToViewportPoint(_5)
				local _10, cj = _1:WorldToViewportPoint(_3.Position)
				if not cj or _10.Z <= 0 then
					return nil
				end
				local ck = _ma(_8.Y - _6.Y)
				local cl = _mc(ck * 0.6, 12, 350)
				if ck < 6 then
					return nil
				end
				return _10.X - (cl / 2), _6.Y, cl, ck
			end
			updateSilentAimTargetHighlight = function()
				setupTargetBoxGui()
				local _1, _2 = nil, nil
				_pc(function()
					_1, _2 = getSilentAimTarget()
				end)
				if _1 and _2 then
					local _3, _4, _5, _6 = get2DBoundingBox(_1)
					if _3 and (_4 and (_5 and _6)) then
						local _1 = (_2 == "Spear") and u.SpearSilentAim or u.RevolverSilentAim
						local _7 = _1.TargetHighlightColor or (_2 == "Spear" and "Red" or "Cyan")
						local _8 = _0[_7] or (_2 == "Spear" and _cr(255, 50, 50) or _cr(0, 240, 255))
						local _9 = VD_TargetBox.Frame
						if _9 then
							_9.Position = _un(0, _3, 0, _4)
							_9.Size = _un(0, _5, 0, _6)
							_9.BackgroundTransparency = 1
							local _0 = _mc(_mf(_5 * 0.25), 6, 16)
							if VD_TargetBox.TL_H then
								VD_TargetBox.TL_H.Size = _un(0, _0, 0, 2.5)
							end
							if VD_TargetBox.TR_H then
								VD_TargetBox.TR_H.Size = _un(0, _0, 0, 2.5)
							end
							if VD_TargetBox.BL_H then
								VD_TargetBox.BL_H.Size = _un(0, _0, 0, 2.5)
							end
							if VD_TargetBox.BR_H then
								VD_TargetBox.BR_H.Size = _un(0, _0, 0, 2.5)
							end
							if VD_TargetBox.TL_V then
								VD_TargetBox.TL_V.Size = _un(0, 2.5, 0, _0)
							end
							if VD_TargetBox.TR_V then
								VD_TargetBox.TR_V.Size = _un(0, 2.5, 0, _0)
							end
							if VD_TargetBox.BL_V then
								VD_TargetBox.BL_V.Size = _un(0, 2.5, 0, _0)
							end
							if VD_TargetBox.BR_V then
								VD_TargetBox.BR_V.Size = _un(0, 2.5, 0, _0)
							end
							for _0, _1 in _ip({
								VD_TargetBox.TL_H,
								VD_TargetBox.TL_V,
								VD_TargetBox.TR_H,
								VD_TargetBox.TR_V,
								VD_TargetBox.BL_H,
								VD_TargetBox.BL_V,
								VD_TargetBox.BR_H,
								VD_TargetBox.BR_V,
							}) do
								if _1 then
									_1.BackgroundColor3 = _8
									_1.BackgroundTransparency = 0
								end
							end
							_9.Visible = _T
							return
						end
					end
				end
				if VD_TargetBox.Frame and VD_TargetBox.Frame.Visible then
					VD_TargetBox.Frame.Visible = _F
				end
			end
			registerConnection(RunService.RenderStepped:Connect(function()
				updateSilentAimTargetHighlight()
			end))
		end
		do
			VD_AimAssist = VD_AimAssist or {}
			VD_SpearSilentAim = VD_SpearSilentAim or {}
			VD_RevolverSilentAim = VD_RevolverSilentAim or {}
			local _0 = {
				Cyan = _cr(0, 240, 255),
				Red = _cr(255, 50, 50),
				Green = _cr(50, 255, 50),
				Yellow = _cr(255, 255, 50),
				Purple = _cr(170, 80, 255),
				Orange = _cr(255, 125, 0),
				Pink = _cr(255, 100, 200),
				White = _cr(255, 255, 255),
				Blue = _cr(0, 100, 255),
			}
			local function _1(_0, _1, _2)
				if _0.Gui and _0.Gui.Parent then
					return
				end
				local _3 = guiParent
				if not _3 then
					_pc(function()
						_3 = game:GetService("CoreGui")
							or (game:GetService("Players")).LocalPlayer:FindFirstChildOfClass("PlayerGui")
					end)
				end
				_pc(function()
					if _3 then
						local _0 = _3:FindFirstChild(_1)
						if _0 then
							_0:Destroy()
						end
					end
				end)
				local _4 = _iw("ScreenGui")
				_4.Name = _1
				_4.ResetOnSpawn = _F
				_4.IgnoreGuiInset = _T
				_4.DisplayOrder = _2
				_pc(function()
					_4.Parent = _3
				end)
				_0.Gui = _4
				local _5 = _iw("Frame")
				_5.Name = "FOVCircle"
				_5.AnchorPoint = _v2(0.5, 0.5)
				_5.BackgroundTransparency = 1
				_5.Visible = _F
				_5.Parent = _4
				_0.Circle = _5
				local _6 = _iw("UIStroke")
				_6.Name = "Stroke"
				_6.Thickness = 1.5
				_6.Transparency = 0.2
				_6.Color = _cr(0, 240, 255)
				_6.Parent = _5
				_0.Stroke = _6
				local _7 = _iw("UICorner")
				_7.CornerRadius = UDim.new(1, 0)
				_7.Parent = _5
			end
			local function _2()
				local _0 = u.AimAssist
				if not _0 or not _0.Enabled then
					return nil
				end
				local _1 = workspace.CurrentCamera
				local _2 = localPlayer.Character
				if not _1 or not _2 then
					return nil
				end
				local _3 = _1.ViewportSize / 2
				local _4 = nil
				local _5 = math.huge
				local _6 = _0.TargetFilter or "All"
				local _7 = _0.TargetPart or "Head"
				local _8 = _0.FOVRadius or 150
				for _0, _2 in _ip(Players:GetPlayers()) do
					if _2 ~= localPlayer and (_2.Character and _2.Character:IsA("Model")) then
						local _0 = br and br(_2) or (_2.Team and _2.Team.Name or "")
						local _9 = _F
						if _6 == "All" or _6 == "Both Teams" then
							_9 = _T
						elseif _6 == "Innocents" and (_0 == "Innocent" or _0 == "Innocents" or _0 == "Survivors") then
							_9 = _T
						elseif
							(_6 == "Murder" or _6 == "Murderer" or _6 == "Killer")
							and (_0 == "Murderer" or _0 == "Murder" or _0 == "Killer")
						then
							_9 = _T
						elseif _6 == "Sheriff" and _0 == "Sheriff" then
							_9 = _T
						end
						if _9 then
							local _0 = _2.Character
							local _6 = _0:FindFirstChild(_7)
								or _0:FindFirstChild("Head")
								or _0:FindFirstChild("HumanoidRootPart")
								or _0.PrimaryPart
							local _9 = _0:FindFirstChildOfClass("Humanoid")
							if _6 and (_9 and _9.Health > 0) then
								local _0, _2 = _1:WorldToViewportPoint(_6.Position)
								if _2 and _0.Z > 0 then
									local _1 = ((_v2(_0.X, _0.Y) - _3)).Magnitude
									if _1 <= _8 and _1 < _5 then
										_5 = _1
										_4 = _6
									end
								end
							end
						end
					end
				end
				return _4
			end
			local function _3()
				_1(VD_AimAssist, "KAT_AimAssistFovGui", 998)
				local _3 = u.AimAssist or {}
				local _4 = VD_AimAssist.Circle
				local _5 = VD_AimAssist.Stroke
				local _6 = workspace.CurrentCamera
				if _4 and (_5 and _6) then
					if _3.Enabled and _3.ShowFOV then
						local _1 = _6.ViewportSize / 2
						local _2 = _3.FOVRadius or 150
						local _7 = _3.FOVColor or "Cyan"
						local _8 = _0[_7] or _cr(0, 240, 255)
						_4.Position = _un(0, _1.X, 0, _1.Y)
						_4.Size = _un(0, _2 * 2, 0, _2 * 2)
						_5.Color = _8
						_4.Visible = _T
					else
						if _4.Visible then
							_4.Visible = _F
						end
					end
				end
				if not _3.Enabled then
					return
				end
				local _7 = _F
				local _8 = _3.Key or "MouseButton2"
				_pc(function()
					if _8 == "MouseButton1" then
						_7 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
					elseif _8 == "MouseButton2" then
						_7 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
					elseif _8 == "MouseButton3" then
						_7 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton3)
					elseif _8 ~= "None" then
						local _0 = Enum.KeyCode[_8]
						if _0 then
							_7 = UserInputService:IsKeyDown(_0)
						end
					end
				end)
				if _7 and _6 then
					local _0 = _2()
					if _0 then
						local _1 = _3.Smoothness or 0.15
						if _1 <= 0.001 then
							_6.CFrame = _cf(_6.CFrame.Position, _0.Position)
						else
							local _2 = _mc(_1, 0.01, 1)
							local _3 = _6.CFrame
							local _4 = _cf(_3.Position, _0.Position)
							_6.CFrame = _3:Lerp(_4, _2)
						end
					end
				end
			end
			local function _4()
				_1(VD_SpearSilentAim, "KAT_SpearSilentAimFovGui", 996)
				local _2 = u.SpearSilentAim or {}
				local _3 = VD_SpearSilentAim.Circle
				local _4 = VD_SpearSilentAim.Stroke
				local _5 = workspace.CurrentCamera
				if _3 and (_4 and _5) then
					if p() and (_2.Enabled and _2.ShowFOV) then
						local _1 = _5.ViewportSize / 2
						local _6 = _2.FOVRadius or 240
						local _7 = _2.FOVColor or "Yellow"
						local _8 = _0[_7] or _cr(255, 255, 50)
						_3.Position = _un(0, _1.X, 0, _1.Y)
						_3.Size = _un(0, _6 * 2, 0, _6 * 2)
						_4.Color = _8
						_3.Visible = _T
					else
						if _3.Visible then
							_3.Visible = _F
						end
					end
				end
			end
			local function _5()
				_1(VD_RevolverSilentAim, "KAT_RevolverSilentAimFovGui", 997)
				local _2 = u.RevolverSilentAim or {}
				local _3 = VD_RevolverSilentAim.Circle
				local _4 = VD_RevolverSilentAim.Stroke
				local _5 = workspace.CurrentCamera
				if _3 and (_4 and _5) then
					if p() and (_2.Enabled and _2.ShowFOV) then
						local _1 = _5.ViewportSize / 2
						local _6 = _2.FOVRadius or 200
						local _7 = _2.FOVColor or "Cyan"
						local _8 = _0[_7] or _cr(0, 240, 255)
						_3.Position = _un(0, _1.X, 0, _1.Y)
						_3.Size = _un(0, _6 * 2, 0, _6 * 2)
						_4.Color = _8
						_3.Visible = _T
					else
						if _3.Visible then
							_3.Visible = _F
						end
					end
				end
			end
			registerConnection(RunService.RenderStepped:Connect(function()
				_3()
				_4()
				_5()
			end))
		end
	end
end
