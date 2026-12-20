return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local w = game:GetService("UserInputService")
		local A = game:GetService("Lighting")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = j.LocalPlayer
		local G = CTX.ZeroUI()
		local H = "Clover_RPG"
		local I = _vn(9617.43, 408.06, 2919)
		local J = _vn(1126.21, 439.05, 2785.96)
		local K = { "Beast", "Body", "Flame", "Ifrit", "Light", "Lightning", "Shadow", "Spatial", "Time", "Wind" }
		local L = { "Dewfall Dash Derby", "Elden Derby", "Kamo Broom Blitz", "Bayou Broomba", "Broomshroom Zoom" }
		local M = { "Bandit", "Thief", "Thief Brute", "Wolf", "Dire Wolf" }
		local N = { "Bael", "Ifrit", "Aldric the Unmastered" }
		local O = { "Old Roderick", "Chief Farris", "Holda the Witch" }
		local P = {
			StartedAt = os.clock(),
			KillsCount = 0,
			BaelKills = 0,
			MissionsDone = 0,
			GatheredCount = 0,
			CRMobFarm = _F,
			CRMobPicks = {},
			CRMobHostile = _F,
			FarmMode = "Behind",
			FarmDist = 6,
			FarmHeight = 0,
			CRAutoM1 = _T,
			CRAutoHeavy = _F,
			CRAutoEquipWeapon = _F,
			CRInstaKill = _F,
			CRInstaKillRange = 60,
			CRInstaKillThreshold = 25,
			CRBaelFarm = _F,
			CRBossFarm = _F,
			CRBossPicks = {},
			CRNearbyAlert = _F,
			CRNearbyRange = 150,
			CRAutoRetreat = _F,
			CRRetreatAt = 25,
			RetreatSpot = nil,
			CRDeathReturn = _F,
			LastDeathPos = nil,
			CRAutoRespawn = _F,
			CRRespawnAt = "In Place",
			CRAutoQuest = _F,
			CRQuestGiver = "Old Roderick",
			CRQuestPick = "",
			CRAutoMissions = _F,
			CRMissionRank = "Any",
			CRKeepTickets = _F,
			CRGrimoireFarm = _F,
			CRWantedMagic = { Light = _T, Time = _T, Spatial = _T },
			CRGrimoireLevel = 5,
			CRWipeOnMiss = _F,
			CRAutoHarvest = _F,
			CRAutoMine = _F,
			CRAutoMinigame = _F,
			CRAutoLoot = _F,
			CRLootRadius = 45,
			CRChestFarm = _F,
			CRAutoRace = _F,
			CRRaceCourse = "Dewfall Dash Derby",
			CRBuyItem = "",
			CRBuyAmount = 1,
			CRAutoBuy = _F,
			CRSellItems = {},
			CRAutoSell = _F,
			CRCraftRecipe = "",
			CRCraftDelay = 0.5,
			CRAutoCraft = _F,
			AutoParryEnabled = _F,
			AutoParryRange = 18,
			AutoParryInput = "F",
			CRShowOwnership = _F,
			CRAutoSkills = _F,
			CRSkillPicks = { Z = _T, X = _T, C = _T, V = _T },
			CRSkillDelay = 0.6,
			CRSkillsFightOnly = _T,
			CRAimbot = _F,
			CRAimMode = "Camera",
			CRAimPart = "Head",
			CRAimFOV = 150,
			CRAimShowFOV = _F,
			CRAimSens = 0.35,
			CRAimVisible = _F,
			CRAimTeam = _F,
			CRAimOffX = 0,
			CRAimOffY = 0,
			CRPlayerFarm = _F,
			CRPlayerTarget = "",
			CRSpeedhack = _F,
			CRSpeed = 40,
			CRRunSpeedOn = _F,
			CRRunSpeed = 32,
			CRDashSpeedOn = _F,
			CRDashSpeed = 50,
			CRClimbSpeedOn = _F,
			CRClimbSpeed = 30,
			CRSlideSpeedOn = _F,
			CRSlideSpeed = 45,
			CRBroomSpeed = 1,
			CRFly = _F,
			CRFlySpeed = 80,
			CRInfJump = _F,
			CRJumpHeight = 50,
			CRJumpUnlock = _F,
			CRBunnyHop = _F,
			CRClickWalk = _F,
			CRNoFallDamage = _F,
			CRNoDashCooldown = _F,
			CRInfiniteDash = _F,
			CRInfiniteEnergy = _F,
			CRNoStates = _F,
			CRNoKillbricks = _F,
			CRNoAnims = _F,
			CRAnimSpeed = _F,
			CRAnimSpeedValue = 1,
			CRSpinbot = _F,
			CRSpinSpeed = 20,
			AntiKick = _F,
			CRAntiFling = _F,
			CRAntiVoid = _F,
			CRTravelNPC = "Old Roderick",
			CRTravelSpeed = 120,
			CRSpectate = _F,
			CRHideMe = _F,
			CRHideNames = _F,
			CRHeadless = _F,
			CRMyUsername = "",
			CRMyDisplay = "",
			CRMobESP = _F,
			CRMobESPColor = _cr(255, 80, 80),
			CRMobESPDistance = _T,
			CRMobESPFilled = _F,
			CRMobESPGlow = _T,
			CRMobESPNearest = _F,
			CRMobESPMaxDist = 1500,
			CRWorldEsp_Chests = _F,
			CRWorldEsp_Ores = _F,
			CRWorldEsp_Crops = _F,
			CRWorldEsp_NPCs = _F,
			CRWorldEspDistance = _T,
			CRWorldEspHealth = _T,
			CRWorldEspRange = 1200,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			ESPShowDist = _T,
			ESPShowHP = _T,
			ESPShowWeapon = _F,
			ShowLocalESP = _F,
			ESPTargetOnly = _F,
			CRTheirUsername = "",
			CRFov = _F,
			CRFovValue = 70,
			CRInfZoom = _F,
			CRThirdPerson = _F,
			CRFreecam = _F,
			CRBrightness = _F,
			CRAmbientColor = _cr(160, 160, 160),
			CRNoShadows = _F,
			CRNoWeather = _F,
			CRHideAreaPopups = _F,
			CRPotato = _F,
			CRJobId = "",
			CRAutoRejoin = _F,
			HopTimer = _F,
			CRKickMinutes = 30,
			CRHookUrl = "",
			CRHookReport = 0,
			CRHookKinds = { Boss = _T, Mission = _T },
			CRChatLogger = _F,
			AntiAfk = _F,
		}
		local Q = {}
		local R = {}
		local T = {}
		local V = {
			WalkSpeed = nil,
			JumpPower = nil,
			JumpHeight = nil,
			FOV = nil,
			MaxZoom = nil,
			MinZoom = nil,
			CameraMode = nil,
			CameraType = nil,
			CameraSubject = nil,
			Brightness = nil,
			Ambient = nil,
			OutdoorAmbient = nil,
			GlobalShadows = nil,
			FogEnd = nil,
			FogStart = nil,
			FallenPartsDestroyHeight = nil,
			KillbrickTouch = {},
			HiddenParts = {},
			PotatoParts = {},
			FlyBV = nil,
			FlyBG = nil,
			SpectateTarget = nil,
			LastStatusNotify = 0,
			LastNearbyAlert = 0,
		}
		local W = {}
		local function X(Y, fn, ...)
			local ok, Z = _pc(fn, ...)
			if not ok and not R[Y] then
				R[Y] = _T
				warn("[KatalystHub:" .. H .. "] " .. _ts(Y) .. ": " .. _ts(Z))
			end
			return ok, Z
		end
		local function Y(Z)
			local aa = Q[Z]
			if aa then
				if _tf(aa) == "RBXScriptConnection" or (type(aa) == "table" and type(aa.Disconnect) == "function") then
					_pc(function()
						aa:Disconnect()
					end)
				end
				Q[Z] = nil
			end
		end
		local function Z()
			return F and F.Character or nil
		end
		local function aa()
			local ab = Z()
			return ab and (ab:FindFirstChild("HumanoidRootPart") or ab.PrimaryPart) or nil
		end
		local function ab()
			local ac = Z()
			return ac and ac:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ac()
			return workspace and workspace.CurrentCamera or nil
		end
		local function ad()
			local ae = Z()
			local af = ab()
			local ag = aa()
			return ae ~= nil and af ~= nil and ag ~= nil and af.Health > 0
		end
		local function ae(af, ag, fn)
			Y(af)
			P[af] = _T
			_tks(function()
				while P[af] and not G.Unloaded do
					X("Loop:" .. af, fn)
					_tkw(ag)
				end
			end)
		end
		local function af(ag)
			if not l then
				return nil
			end
			local ah = l:FindFirstChild(ag, _T)
			if ah and (ah:IsA("RemoteEvent") or ah:IsA("RemoteFunction")) then
				return ah
			end
			return nil
		end
		local function ag(ah, ai)
			local aj = l and l:FindFirstChild("Remotes")
			if aj then
				local ak = aj:FindFirstChild(ah == "Combat" and "Misc" or "Magic")
				if ak and ak:IsA("RemoteEvent") then
					return X("Remote:" .. ah, ak.FireServer, ak, ai)
				end
			end
			local ak = af(ah)
			if ak and ak:IsA("RemoteEvent") then
				return X("Remote:" .. ah, ak.FireServer, ak, ai)
			end
			return _F
		end
		local function ah(ai, ...)
			local aj = af(ai)
			if not aj then
				return _F, nil
			end
			if aj:IsA("RemoteEvent") then
				return X("Fire:" .. ai, aj.FireServer, aj, ...)
			elseif aj:IsA("RemoteFunction") then
				return X("Invoke:" .. ai, aj.InvokeServer, aj, ...)
			end
			return _F, nil
		end
		local function ai(aj, ak)
			if not E then
				return
			end
			X("TapKey:" .. _ts(aj), function()
				E:SendKeyEvent(_T, aj, _F, game)
				if ak and ak > 0 then
					_tkw(ak)
				end
				E:SendKeyEvent(_F, aj, _F, game)
			end)
		end
		local function aj(ak)
			if not E then
				return
			end
			X("ClickMouse:" .. _ts(ak), function()
				E:SendMouseButtonEvent(0, 0, ak or 0, _T, game, 1)
				_tkw(0.03)
				E:SendMouseButtonEvent(0, 0, ak or 0, _F, game, 1)
			end)
		end
		local function ak(al)
			if type(getgenv) == "function" then
				local ok, am = _pc(getgenv)
				if ok and type(am) == "table" and _rg(am, al) ~= nil then
					return _rg(am, al)
				end
			end
			if type(getfenv) == "function" then
				local am, an = _pc(getfenv, 0)
				if am and type(an) == "table" and _rg(an, al) ~= nil then
					return _rg(an, al)
				end
			end
			return _rg(_G, al)
		end
		local function al(am)
			if not am or _tf(am) ~= "Instance" then
				return _F
			end
			local an = am:IsA("ProximityPrompt") and am or am:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if an then
				local ao, ap = _pc(function()
					return an.Enabled
				end)
				if ao and ap ~= _F then
					local aq = ak("fireproximityprompt")
					if type(aq) == "function" then
						local ok = _pc(aq, an)
						if ok then
							return _T
						end
					end
					if type(an.InputHoldBegin) == "function" then
						local ar = _tn(_pc(function()
							return an.HoldDuration
						end) and an.HoldDuration) or 0
						if ar <= 0.05 then
							_pc(function()
								an:InputHoldBegin()
								an:InputHoldEnd()
							end)
						else
							_tks(function()
								_pc(function()
									an:InputHoldBegin()
								end)
								_tkw(_mn(ar, 1.5) + 0.05)
								_pc(function()
									an:InputHoldEnd()
								end)
							end)
						end
						return _T
					end
				end
			end
			local cd = am:IsA("ClickDetector") and am or am:FindFirstChildWhichIsA("ClickDetector", _T)
			local ao = cd and ak("fireclickdetector")
			if cd and type(ao) == "function" then
				return _pc(ao, cd)
			end
			return _F
		end
		local function am(an)
			local ao = aa()
			if not ao or not an then
				return _F
			end
			local ap = (ao.Position - an).Magnitude
			local aq = _mx(P.CRTravelSpeed or 120, 40)
			if ap <= 18 then
				ao.CFrame = _cf(an)
				return _T
			end
			local ar = _mc(math.ceil(ap / (aq * 0.08)), 1, 80)
			local as = ao.Position
			for i = 1, ar do
				if G.Unloaded or not ad() then
					return _F
				end
				local at = i / ar
				local au = as:Lerp(an, at)
				ao.CFrame = _cf(au, an)
				ao.AssemblyLinearVelocity = _V3.zero
				_tkw(0.05)
			end
			return _T
		end
		local function an(ao)
			local ap = aa()
			if not ap or not ao then
				return
			end
			local aq = _vn(0, P.FarmHeight or 0, P.FarmDist or 6)
			if P.FarmMode == "Above" then
				aq = _vn(0, _mx(P.FarmDist or 6, 6), 0)
			elseif P.FarmMode == "Below" then
				aq = _vn(0, -_mx(P.FarmDist or 6, 6), 0)
			end
			local ar = ao.CFrame * _cf(aq)
			ap.CFrame = _CF.lookAt(ar.Position, ao.Position)
			ap.AssemblyLinearVelocity = _V3.zero
		end
		local function ao(ap)
			local aq = Z()
			local ar = F and F:FindFirstChildOfClass("Backpack")
			if not aq then
				return nil
			end
			local as = aq:FindFirstChildOfClass("Tool")
			if as and (not ap or as.Name:lower():find(ap:lower(), 1, _T)) then
				return as
			end
			if ar then
				for _, at in _ip(ar:GetChildren()) do
					if at:IsA("Tool") and (not ap or at.Name:lower():find(ap:lower(), 1, _T)) then
						local au = ab()
						if au then
							_pc(au.EquipTool, au, at)
						end
						return at
					end
				end
			end
			return as
		end
		local function ap(aq)
			local ar = {}
			local as = {}
			local at = Z()
			for _, au in _ip(aq) do
				if au then
					for _, aw in _ip(au:GetChildren()) do
						if aw:IsA("Model") and not as[aw] and aw ~= at and not j:GetPlayerFromCharacter(aw) then
							local ax = aw:FindFirstChildOfClass("Humanoid")
							local r = aw:FindFirstChild("HumanoidRootPart") or aw.PrimaryPart
							if ax and r and ax.Health > 0 then
								as[aw] = _T
								_tin(ar, { model = aw, hum = ax, root = r })
							end
						end
					end
				end
			end
			return ar
		end
		local function aq(ar, as)
			local at = {
				workspace:FindFirstChild("FightableNPCS"),
				workspace:FindFirstChild("Mobs"),
				workspace:FindFirstChild("Entities"),
				workspace:FindFirstChild("Enemies"),
				workspace:FindFirstChild("Alive"),
				workspace,
			}
			local au = ap(at)
			local aw = {}
			local ax = ar and next(ar) ~= nil
			for _, ay in _ip(au) do
				local az = ay.model.Name
				local aA = az:lower()
				local aB = ay.model:GetAttribute("Boss") == _T
					or aA:find("bael", 1, _T) ~= nil
					or aA:find("ifrit", 1, _T) ~= nil
					or aA:find("aldric", 1, _T) ~= nil
					or aA:find("boss", 1, _T) ~= nil
				local aC = _T
				if ax then
					aC = _F
					for aD, aE in _pr(ar) do
						if aE and (az == aD or aA:find(_ts(aD):lower(), 1, _T)) then
							aC = _T
							break
						end
					end
				end
				if aC and (not as or aB) then
					_tin(aw, ay)
				end
			end
			local ay = aa()
			if ay then
				table.sort(aw, function(a, b)
					return (a.root.Position - ay.Position).Magnitude < (b.root.Position - ay.Position).Magnitude
				end)
			end
			return aw
		end
		local function ar()
			local as = {}
			local at = {}
			for _, au in _ip(O) do
				at[au] = _T
				_tin(as, au)
			end
			local au = l and l:FindFirstChild("Modules")
			local aw = au and au:FindFirstChild("ClientNPCS")
			local ax = aw and aw:FindFirstChild("Quests")
			if ax then
				for _, ay in _ip(ax:GetChildren()) do
					for _, az in _ip(ay:GetChildren()) do
						if not at[az.Name] then
							at[az.Name] = _T
							_tin(as, az.Name)
						end
					end
				end
			end
			local ay = workspace:FindFirstChild("NPCS") or workspace:FindFirstChild("NPCs")
			if ay then
				for _, az in _ip(ay:GetChildren()) do
					if not at[az.Name] then
						at[az.Name] = _T
						_tin(as, az.Name)
					end
				end
			end
			table.sort(as)
			return as
		end
		local function as(at)
			if type(at) ~= "string" or #at == 0 then
				return nil
			end
			for _, au in _ip({ "NPCS", "NPCs", "ClientNPCS" }) do
				local f = workspace:FindFirstChild(au)
				if f then
					local aw = f:FindFirstChild(at, _T)
					if aw then
						return aw
					end
				end
			end
			return workspace:FindFirstChild(at, _T)
		end
		local function at(au)
			if not au then
				return nil
			end
			if au:IsA("BasePart") then
				return au.Position
			elseif au:IsA("Model") then
				local p = au:FindFirstChild("HumanoidRootPart")
					or au.PrimaryPart
					or au:FindFirstChildWhichIsA("BasePart", _T)
				return p and p.Position or nil
			end
			return nil
		end
		local function au(aw)
			if not aw or not aw.hum or aw.hum.Health <= 0 or not aw.root then
				return
			end
			an(aw.root)
			if P.CRAutoEquipWeapon then
				ao(nil)
			end
			if P.CRInstaKill then
				local ax = aa()
				if ax and (aw.root.Position - ax.Position).Magnitude <= (P.CRInstaKillRange or 60) then
					local ay = (aw.hum.Health / _mx(aw.hum.MaxHealth, 1)) * 100
					if ay <= (P.CRInstaKillThreshold or 25) then
						_pc(function()
							aw.hum.Health = 0
						end)
					end
				end
			end
			if P.CRAutoM1 then
				ag("Combat", "M1")
				aj(0)
			end
			if P.CRAutoHeavy then
				ag("Combat", "Heavy")
				ai(Enum.KeyCode.R, 0)
			end
		end
		local function aw()
			if not P.CRAutoRetreat or not ad() then
				return _F
			end
			local ax = ab()
			if not ax or ax.MaxHealth <= 0 then
				return _F
			end
			local ay = (ax.Health / ax.MaxHealth) * 100
			if ay <= (P.CRRetreatAt or 25) then
				local az = P.RetreatSpot or (aa() and aa().Position + _vn(0, 120, 0))
				if az then
					am(az)
				end
				return _T
			end
			return _F
		end
		local function ax(ay)
			local az = T[ay]
			if az then
				for aA, aB in _pr(az) do
					_pc(function()
						if aB.hl then
							aB.hl:Destroy()
						end
						if aB.bb then
							aB.bb:Destroy()
						end
					end)
					az[aA] = nil
				end
			end
		end
		local function ay(az, aA, aB, aC, aD, aE, aF, aG, aH)
			if not aA or not aA.Parent then
				return
			end
			local aI = aA:IsA("BasePart") and aA
				or (
					aA:IsA("Model")
					and (
						aA:FindFirstChild("HumanoidRootPart")
						or aA.PrimaryPart
						or aA:FindFirstChildWhichIsA("BasePart")
					)
				)
			if not aI then
				return
			end
			local aJ = aa()
			local aK = aJ and (aI.Position - aJ.Position).Magnitude or 0
			if aD and aK > aD then
				local aL = T[az]
				if aL and aL[aA] then
					if aL[aA].hl then
						aL[aA].hl.Enabled = _F
					end
					if aL[aA].bb then
						aL[aA].bb.Enabled = _F
					end
				end
				return
			end
			T[az] = T[az] or {}
			local aL = T[az][aA]
			if not aL or not aL.bb or not aL.bb.Parent then
				local hl = nil
				if aH ~= _F then
					hl = _iw("Highlight")
					hl.Name = "KH_HL_" .. az
					hl.FillColor = aC
					hl.OutlineColor = aC
					hl.FillTransparency = aG and 0.55 or 1
					hl.OutlineTransparency = 0
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Adornee = aA
					hl.Parent = aA
				end
				local bb = _iw("BillboardGui")
				bb.Name = "KH_BB_" .. az
				bb.Adornee = aI
				bb.Size = _uo(180, 42)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.AlwaysOnTop = _T
				bb.Parent = aI
				local aM = _iw("TextLabel")
				aM.Size = _us(1, 1)
				aM.BackgroundTransparency = 1
				aM.Font = Enum.Font.RobotoMono
				aM.TextSize = 13
				aM.TextColor3 = aC
				aM.TextStrokeTransparency = 0.25
				aM.Parent = bb
				aL = { hl = hl, bb = bb, lbl = aM }
				T[az][aA] = aL
			end
			if aL.hl then
				aL.hl.Enabled = _T
				aL.hl.FillColor = aC
				aL.hl.OutlineColor = aC
				aL.hl.FillTransparency = aG and 0.55 or 1
			end
			if aL.bb then
				aL.bb.Enabled = _T
			end
			local aM = ""
			if aF and aA:IsA("Model") then
				local aN = aA:FindFirstChildOfClass("Humanoid")
				if aN then
					aM = aM .. _sf(" [%d/%d]", _mf(aN.Health), _mf(aN.MaxHealth))
				end
			end
			if aE then
				aM = aM .. _sf(" [%.0fm]", aK)
			end
			aL.lbl.Text = aB .. aM
			aL.lbl.TextColor3 = aC
		end
		local function az(aA, aB)
			local aC = T[aA]
			if not aC then
				return
			end
			for aD, aE in _pr(aC) do
				if not aD.Parent or (aB and not aB[aD]) then
					_pc(function()
						if aE.hl then
							aE.hl:Destroy()
						end
						if aE.bb then
							aE.bb:Destroy()
						end
					end)
					aC[aD] = nil
				end
			end
		end
		local function aA(aB, aC)
			local aD = (P.CRHookUrl or ""):match("^%s*(.-)%s*$")
			if #aD == 0 or not aD:find("^https?://") then
				return _F
			end
			local aE = (syn and syn.request) or http_request or request
			if type(aE) ~= "function" then
				return _F
			end
			local aF = C:JSONEncode({
				embeds = { { title = "[Katalyst - Clover RPG] " .. _ts(aB), description = _ts(aC), color = 65280 } },
			})
			local ok =
				_pc(aE, { Url = aD, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = aF })
			return ok
		end
		local aB = {}
		local aC = G:CreateWindow({
			Title = "KATALYST",
			SubTitle = "CLOVER RPG",
			ConfigFolder = "KatalystHub_Clover_RPG",
			Width = 740,
			Height = 500,
			Keybind = Enum.KeyCode.RightControl,
		})
		aC:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Complete Clover RPG reconstruction over KatalystUI",
				"Mob Farm, Bael & Boss Farm, Auto Retreat, and Respawn In Place",
				"Auto Quest, Bird Missions, and Grimoire Farm",
				"Harvest/Mining, Chests, Broom Race, Shop & Auto Craft",
				"Auto Parry, Auto Skills, Aimbot, Movement, ESP & Webhooks",
			},
		})
		local aD = aC:AddCategory("Farming")
		local aE = aD:AddTab("Mobs & Bosses", "swords")
		aB.MobsTab = aE
		local aF = aE:AddSubTab("Mob Farm", "skull")
		aB.MobFarmSub = aF
		local aG = aE:AddSubTab("Bosses", "flame")
		aB.BossSub = aG
		local aH = aD:AddTab("Quests & Grimoire", "scroll")
		aB.QuestsTab = aH
		local aI = aD:AddTab("Gathering & Races", "pickaxe")
		aB.GatherTab = aI
		local aJ = aD:AddTab("Shop & Craft", "shopping-cart")
		aB.ShopTab = aJ
		local aK = aC:AddCategory("Combat")
		local aL = aK:AddTab("Combat", "shield")
		aB.CombatTab = aL
		local aM = aK:AddTab("Aimbot & PvP", "crosshair")
		aB.AimTab = aM
		local aN = aC:AddCategory("Character")
		local aO = aN:AddTab("Movement", "wind")
		aB.MoveTab = aO
		local aP = aN:AddTab("Survival & States", "heart-pulse")
		aB.SurvivalTab = aP
		local aQ = aN:AddTab("Travel & Players", "compass")
		aB.TravelTab = aQ
		local aR = aC:AddCategory("Visuals & Server")
		local aS = aR:AddTab("ESP", "eye")
		aB.EspTab = aS
		local aT = aR:AddTab("Camera & World", "sun")
		aB.WorldTab = aT
		local aU = aR:AddTab("Server & Webhooks", "server")
		aB.ServerTab = aU
		do
			local aV = aF:AddGroupbox("This Run", "activity")
			W.Name = aV:AddLabel("Name: " .. (F and F.Name or "-"))
			W.Kills = aV:AddLabel("Kills: 0")
			W.Gathered = aV:AddLabel("Gathered: 0")
			W.Time = aV:AddLabel("Running: 0s")
			ae("HomeStatusTimer", 1.0, function()
				if W.Kills then
					W.Kills:SetText("Kills: " .. _ts(P.KillsCount))
				end
				if W.Gathered then
					W.Gathered:SetText("Gathered: " .. _ts(P.GatheredCount))
				end
				if W.Time then
					W.Time:SetText("Running: " .. _ts(_mf(os.clock() - P.StartedAt)) .. "s")
				end
			end)
		end
		do
			local aV = aF:AddGroupbox("Mob Farm", "skull")
			aV:AddDropdown("CRMobPicks", {
				Text = "Only These Mobs",
				Values = M,
				Multi = _T,
				Default = {},
				Callback = function(aW)
					if type(aW) == "table" then
						P.CRMobPicks = aW
					end
				end,
			})
			aV:AddButton({
				Text = "Refresh Mobs",
				Description = "Scans loaded mobs in Workspace",
				Callback = function()
					local aW = {}
					local aX = {}
					for _, m in _ip(M) do
						aX[m] = _T
						_tin(aW, m)
					end
					for _, aY in _ip(aq(nil, _F)) do
						if not aX[aY.model.Name] then
							aX[aY.model.Name] = _T
							_tin(aW, aY.model.Name)
						end
					end
					table.sort(aW)
					if G.Options.CRMobPicks and G.Options.CRMobPicks.SetValues then
						G.Options.CRMobPicks:SetValues(aW)
					end
					G:Notify({ Title = "Mob Farm", Description = "Found " .. _ts(#aW) .. " mob types", Time = 3 })
				end,
			})
			aV:AddToggle("CRMobHostile", {
				Text = "Hostile Only",
				Description = "Skips passive or neutral NPCs",
				Default = _F,
				Callback = function(aW)
					P.CRMobHostile = aW
				end,
			})
			aV:AddDropdown("CRFarmMode", {
				Text = "Farm Position",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(aW)
					P.FarmMode = aW or "Behind"
				end,
			})
			aV:AddSlider("CRFarmDist", {
				Text = "Farm Distance",
				Min = 2,
				Max = 25,
				Default = 6,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.FarmDist = _tn(aW) or 6
				end,
			})
			aV:AddSlider("CRFarmHeight", {
				Text = "Height Offset",
				Min = -15,
				Max = 15,
				Default = 0,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.FarmHeight = _tn(aW) or 0
				end,
			})
			aV:AddToggle("CRMobFarm", {
				Text = "Mob Farm",
				Description = "Farms selected mobs automatically",
				Default = _F,
				Callback = function(aW)
					P.CRMobFarm = aW == _T
					Y("CRMobFarm")
				end,
			})
		end
		do
			local aV = aF:AddGroupbox("Farm Settings", "sliders")
			aV:AddToggle("CRAutoM1", {
				Text = "Auto M1",
				Description = "Swings light attacks while farming",
				Default = _T,
				Callback = function(aW)
					P.CRAutoM1 = aW
				end,
			})
			aV:AddToggle("CRAutoHeavy", {
				Text = "Auto Heavy",
				Description = "Uses heavy attacks in combat",
				Default = _F,
				Callback = function(aW)
					P.CRAutoHeavy = aW
				end,
			})
			aV:AddToggle("CRAutoEquipWeapon", {
				Text = "Auto Equip Weapon",
				Description = "Equips a weapon from your backpack automatically",
				Default = _F,
				Callback = function(aW)
					P.CRAutoEquipWeapon = aW
				end,
			})
			aV:AddToggle("CRInstaKill", {
				Text = "Insta Kill",
				Description = "Finishes weakened mobs below the HP threshold",
				Default = _F,
				Callback = function(aW)
					P.CRInstaKill = aW
				end,
			})
			aV:AddSlider("CRInstaKillRange", {
				Text = "Insta Kill Range",
				Min = 10,
				Max = 150,
				Default = 60,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.CRInstaKillRange = _tn(aW) or 60
				end,
			})
			aV:AddSlider("CRInstaKillThreshold", {
				Text = "Insta Kill HP %",
				Min = 1,
				Max = 99,
				Default = 25,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aW)
					P.CRInstaKillThreshold = _tn(aW) or 25
				end,
			})
		end
		do
			local aV = aF:AddGroupbox("Recovery", "heart-pulse")
			local aW = aV:AddLabel("Retreat spot: none")
			aV:AddToggle("CRAutoRetreat", {
				Text = "Auto Retreat",
				Description = "Flies far away to heal when hurt",
				Default = _F,
				Callback = function(aX)
					P.CRAutoRetreat = aX
				end,
			})
			aV:AddSlider("CRRetreatAt", {
				Text = "Retreat At HP",
				Min = 5,
				Max = 80,
				Default = 25,
				Decimals = 0,
				Suffix = "%",
				Callback = function(aX)
					P.CRRetreatAt = _tn(aX) or 25
				end,
			})
			aV:AddButton({
				Text = "Set Retreat Spot",
				Description = "Saves your current position for Auto Retreat",
				Callback = function()
					local aX = aa()
					if aX then
						P.RetreatSpot = aX.Position
						aW:SetText(_sf("Retreat spot: %.0f, %.0f, %.0f", aX.Position.X, aX.Position.Y, aX.Position.Z))
					end
				end,
			})
			aV:AddButton({
				Text = "Clear Retreat Spot",
				Callback = function()
					P.RetreatSpot = nil
					aW:SetText("Retreat spot: none")
				end,
			})
			aV:AddToggle("CRDeathReturn", {
				Text = "TP Back On Death",
				Description = "Farms come back where you died",
				Default = _F,
				Callback = function(aX)
					P.CRDeathReturn = aX
					Y("DeathReturnDied")
					Y("DeathReturnAdded")
					if aX and F then
						local function aY(aZ)
							local a0 = aZ and aZ:FindFirstChildOfClass("Humanoid")
							if a0 and a0.Died then
								Y("DeathReturnDied")
								Q.DeathReturnDied = a0.Died:Connect(function()
									local r = aZ:FindFirstChild("HumanoidRootPart")
									if r then
										P.LastDeathPos = r.Position
									end
								end)
							end
						end
						if F.Character then
							aY(F.Character)
						end
						Q.DeathReturnAdded = F.CharacterAdded:Connect(function(aZ)
							aY(aZ)
							if P.CRDeathReturn and P.LastDeathPos then
								_tkw(0.8)
								am(P.LastDeathPos)
							end
						end)
					end
				end,
			})
			aV:AddDropdown("CRRespawnAt", {
				Text = "Respawn At",
				Values = { "In Place", "Shrine" },
				Default = "In Place",
				Callback = function(aX)
					P.CRRespawnAt = aX or "In Place"
				end,
			})
			aV:AddToggle("CRAutoRespawn", {
				Text = "Respawn In Place",
				Description = "Respawns you where you died",
				Default = _F,
				Callback = function(aX)
					P.CRAutoRespawn = aX
					if aX then
						ae("CRAutoRespawn", 0.4, function()
							local pg = F and F:FindFirstChild("PlayerGui")
							local ui = pg and pg:FindFirstChild("rESPAWNui")
							local aY = ui and ui:FindFirstChild("Visual")
							local aZ = aY and aY:FindFirstChild("Main")
							local a0 = aZ and aZ:FindFirstChild("Buttons")
							local a1 = a0 and a0:FindFirstChild("Shrine")
							if a1 and a1.Visible then
								if P.CRRespawnAt == "Shrine" then
									ah("Respawn", "Shrine")
								else
									ah("Respawn", "InPlace")
								end
							end
						end)
					else
						P.CRAutoRespawn = _F
						Y("CRAutoRespawn")
					end
				end,
			})
		end
		do
			local aV = aG:AddGroupbox("Bael", "flame")
			local aW = aV:AddLabel("Status: Idle")
			local aX = aV:AddLabel("Bael kills: 0")
			aV:AddToggle("CRBaelFarm", {
				Text = "Bael Farm",
				Description = "Farms Bael in his arena (Boss Farm settings)",
				Default = _F,
				Callback = function(aY)
					P.CRBaelFarm = aY == _T
					Y("CRBaelFarm")
					if not aY then
						aW:SetText("Status: Idle")
					end
				end,
			})
			aV:AddButton({
				Text = "Go To Bael",
				Description = "Teleports you to his arena",
				Callback = function()
					am(I)
				end,
			})
		end
		do
			local aV = aG:AddGroupbox("Boss Farm", "crown")
			aV:AddDropdown("CRBossPicks", {
				Text = "Which Bosses",
				Description = "Which bosses (none = any)",
				Values = N,
				Multi = _T,
				Default = {},
				Callback = function(aW)
					if type(aW) == "table" then
						P.CRBossPicks = aW
					end
				end,
			})
			aV:AddButton({
				Text = "Refresh Bosses",
				Description = "Lists the bosses up now",
				Callback = function()
					local aW = {}
					local aX = {}
					for _, b in _ip(N) do
						aX[b] = _T
						_tin(aW, b)
					end
					for _, aY in _ip(aq(nil, _T)) do
						if not aX[aY.model.Name] then
							aX[aY.model.Name] = _T
							_tin(aW, aY.model.Name)
						end
					end
					if G.Options.CRBossPicks and G.Options.CRBossPicks.SetValues then
						G.Options.CRBossPicks:SetValues(aW)
					end
					G:Notify({ Title = "Bosses", Description = "Up now: " .. _tcc(aW, ", "), Time = 4 })
				end,
			})
			aV:AddToggle("CRBossFarm", {
				Text = "Boss Farm",
				Description = "Farms active bosses automatically",
				Default = _F,
				Callback = function(aW)
					P.CRBossFarm = aW == _T
					Y("CRBossFarm")
				end,
			})
			aV:AddToggle("CRNearbyAlert", {
				Text = "Nearby Alert",
				Description = "Notifies when another player gets close while farming",
				Default = _F,
				Callback = function(aW)
					P.CRNearbyAlert = aW == _T
					Y("CRNearbyAlert")
				end,
			})
			aV:AddSlider("CRNearbyRange", {
				Text = "Nearby Range",
				Min = 30,
				Max = 500,
				Default = 150,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.CRNearbyRange = _tn(aW) or 150
				end,
			})
		end
		do
			local aV = aH:AddGroupbox("Auto Quest", "clipboard-check")
			aV:AddDropdown("CRQuestGiver", {
				Text = "Quest Giver",
				Values = ar(),
				Default = "Old Roderick",
				Callback = function(aW)
					if type(aW) == "string" then
						P.CRQuestGiver = aW
					end
				end,
			})
			aV:AddButton({
				Text = "Refresh Givers",
				Description = "Scans ClientNPCS.Quests and Workspace NPCs",
				Callback = function()
					local aW = ar()
					if G.Options.CRQuestGiver and G.Options.CRQuestGiver.SetValues then
						G.Options.CRQuestGiver:SetValues(aW)
					end
					G:Notify({ Title = "Quests", Description = "Found " .. _ts(#aW) .. " quest givers", Time = 3 })
				end,
			})
			aV:AddInput("CRQuestPick", {
				Text = "Quest Filter",
				Default = "",
				Placeholder = "Optional quest or mob keyword",
				Callback = function(aW)
					P.CRQuestPick = aW or ""
				end,
			})
			aV:AddButton({
				Text = "Take Quest",
				Description = "Moves to the selected Quest Giver and starts dialogue",
				Callback = function()
					local aW = as(P.CRQuestGiver)
					local aX = at(aW)
					if aX then
						am(aX + _vn(0, 0, 3))
						al(aW)
					else
						G:Notify({ Title = "Quests", Description = "That NPC isn't loaded in", Time = 3 })
					end
				end,
			})
			aV:AddToggle("CRAutoQuest", {
				Text = "Auto Quest",
				Description = "Takes quests from the selected giver and clears targets",
				Default = _F,
				Callback = function(aW)
					P.CRAutoQuest = aW == _T
					Y("CRAutoQuest")
				end,
			})
		end
		do
			local aV = aH:AddGroupbox("Bird Missions", "bird")
			local aW = aV:AddLabel("Missions done: 0")
			aV:AddDropdown("CRMissionRank", {
				Text = "Mission Rank",
				Values = { "Any", "D", "C", "B", "A", "S", "Premier" },
				Default = "Any",
				Callback = function(aX)
					P.CRMissionRank = aX or "Any"
				end,
			})
			aV:AddToggle("CRKeepTickets", {
				Text = "Keep Free Tickets",
				Description = "Never hands in Premier Mission",
				Default = _F,
				Callback = function(aX)
					P.CRKeepTickets = aX
				end,
			})
			aV:AddToggle("CRAutoMissions", {
				Text = "Auto Missions",
				Description = "Requests bird missions and completes the encounter",
				Default = _F,
				Callback = function(aX)
					P.CRAutoMissions = aX == _T
					Y("CRAutoMissions")
				end,
			})
		end
		do
			local aV = aH:AddGroupbox("Grimoire Farm", "book-open")
			aV:AddDropdown("CRWantedMagic", {
				Text = "Wanted Magic",
				Values = K,
				Multi = _T,
				Default = { Light = _T, Time = _T, Spatial = _T },
				Callback = function(aW)
					if type(aW) == "table" then
						P.CRWantedMagic = aW
					end
				end,
			})
			aV:AddSlider("CRGrimoireLevel", {
				Text = "Ceremony Level",
				Min = 1,
				Max = 50,
				Default = 5,
				Decimals = 0,
				Callback = function(aW)
					P.CRGrimoireLevel = _tn(aW) or 5
				end,
			})
			aV:AddToggle("CRWipeOnMiss", {
				Text = "Wipe On Miss",
				Description = "Wipes you on the wrong magic (never above level 20)",
				Default = _F,
				Callback = function(aW)
					P.CRWipeOnMiss = aW
				end,
			})
			aV:AddToggle("CRGrimoireFarm", {
				Text = "Grimoire Farm",
				Description = "Levels up and runs GrimoireQuest when eligible",
				Default = _F,
				Callback = function(aW)
					P.CRGrimoireFarm = aW == _T
					Y("CRGrimoireFarm")
				end,
			})
		end
		do
			local aV = aI:AddGroupbox("Harvest & Mining", "pickaxe")
			local function aW(aX)
				local aY = {}
				local pn = workspace:FindFirstChild("ProfessionNodes")
				local aZ = pn and pn:FindFirstChild(aX)
				if aZ then
					for _, a0 in _ip(aZ:GetChildren()) do
						local a1 = at(a0)
						if a1 then
							_tin(aY, { inst = a0, pos = a1 })
						end
					end
				end
				return aY
			end
			aV:AddToggle("CRAutoHarvest", {
				Text = "Auto Harvest",
				Description = "Harvests crops with your sickle",
				Default = _F,
				Callback = function(aX)
					P.CRAutoHarvest = aX == _T
					Y("CRAutoHarvest")
				end,
			})
			aV:AddToggle("CRAutoMine", {
				Text = "Auto Mine",
				Description = "Mines ores with your pickaxe",
				Default = _F,
				Callback = function(aX)
					P.CRAutoMine = aX == _T
					Y("CRAutoMine")
				end,
			})
			aV:AddToggle("CRAutoMinigame", {
				Text = "Auto Minigame",
				Description = "Wins harvest and mining minigames",
				Default = _F,
				Callback = function(aX)
					P.CRAutoMinigame = aX == _T
					Y("CRAutoMinigame")
				end,
			})
			aV:AddToggle("CRAutoLoot", {
				Text = "Auto Loot",
				Description = "Loots bodies after kills and ones you pass",
				Default = _F,
				Callback = function(aX)
					P.CRAutoLoot = aX == _T
					Y("CRAutoLoot")
				end,
			})
			aV:AddSlider("CRLootRadius", {
				Text = "Loot Radius",
				Min = 10,
				Max = 150,
				Default = 45,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aX)
					P.CRLootRadius = _tn(aX) or 45
				end,
			})
		end
		do
			local aV = aI:AddGroupbox("Chests & Broom Race", "package")
			aV:AddToggle("CRChestFarm", {
				Text = "Chest Farm",
				Description = "Finds and opens closed chests in Workspace",
				Default = _F,
				Callback = function(aW)
					P.CRChestFarm = aW == _T
					Y("CRChestFarm")
				end,
			})
			aV:AddDropdown("CRRaceCourse", {
				Text = "Race Course",
				Values = L,
				Default = "Dewfall Dash Derby",
				Callback = function(aW)
					P.CRRaceCourse = aW or "Dewfall Dash Derby"
				end,
			})
			aV:AddToggle("CRAutoRace", {
				Text = "Auto Broom Race",
				Description = "Races over and over for XP",
				Default = _F,
				Callback = function(aW)
					P.CRAutoRace = aW == _T
					Y("CRAutoRace")
					if not aW then
						ah("RacingRemote", "Quit")
					end
				end,
			})
		end
		do
			local aV = aJ:AddGroupbox("Shop", "shopping-cart")
			local function aW()
				local aX = {}
				local f = l and l:FindFirstChild("ShopObjects", _T)
				if f then
					for _, aY in _ip(f:GetChildren()) do
						_tin(aX, aY.Name)
					end
				end
				if #aX == 0 then
					aX = { "Pickaxe", "Sickle", "Health Potion", "Energy Potion" }
				end
				table.sort(aX)
				return aX
			end
			aV:AddDropdown("CRBuyItem", {
				Text = "Item To Buy",
				Values = aW(),
				Default = "Pickaxe",
				Callback = function(aX)
					P.CRBuyItem = aX or ""
				end,
			})
			aV:AddButton({
				Text = "Refresh Items",
				Description = "Lists the shop again",
				Callback = function()
					local aX = aW()
					if G.Options.CRBuyItem and G.Options.CRBuyItem.SetValues then
						G.Options.CRBuyItem:SetValues(aX)
					end
					if G.Options.CRSellItems and G.Options.CRSellItems.SetValues then
						G.Options.CRSellItems:SetValues(aX)
					end
				end,
			})
			aV:AddSlider("CRBuyAmount", {
				Text = "Buy Amount",
				Min = 1,
				Max = 50,
				Default = 1,
				Decimals = 0,
				Callback = function(aX)
					P.CRBuyAmount = _tn(aX) or 1
				end,
			})
			aV:AddButton({
				Text = "Buy Once",
				Callback = function()
					if #_ts(P.CRBuyItem or "") > 0 then
						if type(S) == "table" then
						end
						local aX = _F
						if not ah("ShopEvent", P.CRBuyItem, P.CRBuyAmount) then
							aX = _F
						else
							aX = _T
						end
						local _ = aX
					end
				end,
			})
			aV:AddToggle("CRAutoBuy", {
				Text = "Auto Buy",
				Description = "Keeps buying it",
				Default = _F,
				Callback = function(aX)
					P.CRAutoBuy = aX == _T
					Y("CRAutoBuy")
				end,
			})
			aV:AddDropdown("CRSellItems", {
				Text = "What to sell",
				Values = aW(),
				Multi = _T,
				Default = {},
				Callback = function(aX)
					if type(aX) == "table" then
						P.CRSellItems = aX
					end
				end,
			})
			aV:AddButton({
				Text = "Sell Now",
				Description = "Sells them right away",
				Callback = function()
					for aX, aY in _pr(P.CRSellItems) do
						if aY then
							ah("SellEvent", aX)
						end
					end
				end,
			})
			aV:AddToggle("CRAutoSell", {
				Text = "Auto Sell",
				Description = "Sells them whenever you have them",
				Default = _F,
				Callback = function(aX)
					P.CRAutoSell = aX == _T
					Y("CRAutoSell")
				end,
			})
		end
		do
			local aV = aJ:AddGroupbox("Crafting", "hammer")
			aV:AddInput("CRCraftRecipe", {
				Text = "Recipe Name",
				Description = "A recipe you know",
				Default = "",
				Placeholder = "Enter recipe name",
				Callback = function(aW)
					P.CRCraftRecipe = aW or ""
				end,
			})
			aV:AddSlider("CRCraftDelay", {
				Text = "Craft Delay",
				Min = 0.1,
				Max = 5.0,
				Default = 0.5,
				Decimals = 1,
				Suffix = "s",
				Callback = function(aW)
					P.CRCraftDelay = _tn(aW) or 0.5
				end,
			})
			aV:AddButton({
				Text = "Craft Once",
				Description = "Crafts it one time",
				Callback = function()
					local aW = (type(P.CRCraftRecipe) == "string" and #P.CRCraftRecipe > 0) and P.CRCraftRecipe
						or _ts(P.CRCraftPreset or "")
					if #aW > 0 then
						ah("CraftRemote", aW)
					end
				end,
			})
			aV:AddToggle("CRAutoCraft", {
				Text = "Auto Craft",
				Description = "Crafts it over and over",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("CRAutoCraft", _mx(P.CRCraftDelay or 0.5, 0.1), function()
							local aX = (type(P.CRCraftRecipe) == "string" and #P.CRCraftRecipe > 0) and P.CRCraftRecipe
								or _ts(P.CRCraftPreset or "")
							if #aX > 0 then
								ah("CraftRemote", aX)
							end
						end)
					else
						P.CRAutoCraft = _F
						Y("CRAutoCraft")
					end
				end,
			})
		end
		do
			local aV = aL:AddGroupbox("Auto Parry", "shield")
			aV:AddToggle("AutoParryEnabled", {
				Text = "Auto Parry",
				Description = "Parries incoming melee animations within range",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("AutoParryEnabled", 0.05, function()
							local aX = aa()
							if not aX then
								return
							end
							for _, p in _ip(j:GetPlayers()) do
								if p ~= F and p.Character then
									local r = p.Character:FindFirstChild("HumanoidRootPart")
									local aY = p.Character:FindFirstChildOfClass("Humanoid")
									local aZ = aY and aY:FindFirstChildOfClass("Animator")
									if
										r
										and aZ
										and (r.Position - aX.Position).Magnitude <= (P.AutoParryRange or 18)
									then
										if
											#aZ:GetPlayingAnimationTracks() > 0 and p.Character:GetAttribute(
												"Attacking"
											)
										then
											local kc = Enum.KeyCode[P.AutoParryInput] or Enum.KeyCode.F
											ai(kc, 0.08)
											_tkw(0.35)
											break
										end
									end
								end
							end
						end)
					else
						P.AutoParryEnabled = _F
						Y("AutoParryEnabled")
					end
				end,
			})
			aV:AddSlider("AutoParryRange", {
				Text = "Parry Range",
				Min = 5,
				Max = 45,
				Default = 18,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.AutoParryRange = _tn(aW) or 18
				end,
			})
			aV:AddDropdown("AutoParryInput", {
				Text = "Parry Key",
				Values = { "F", "Q", "E", "G" },
				Default = "F",
				Callback = function(aW)
					P.AutoParryInput = aW or "F"
				end,
			})
			aV:AddToggle("CRShowOwnership", {
				Text = "Show Network Ownership",
				Default = _F,
				Callback = function(aW)
					P.CRShowOwnership = aW
				end,
			})
		end
		do
			local aV = aL:AddGroupbox("Auto Skills", "sparkles")
			aV:AddDropdown("CRSkillPicks", {
				Text = "Skills",
				Values = { "Z", "X", "C", "V", "B", "G", "1", "2", "3", "4" },
				Multi = _T,
				Default = { Z = _T, X = _T, C = _T, V = _T },
				Callback = function(aW)
					if type(aW) == "table" then
						P.CRSkillPicks = aW
					end
				end,
			})
			aV:AddSlider("CRSkillDelay", {
				Text = "Skill Delay",
				Description = "Time between skills",
				Min = 0.1,
				Max = 5.0,
				Default = 0.6,
				Decimals = 1,
				Suffix = "s",
				Callback = function(aW)
					P.CRSkillDelay = _tn(aW) or 0.6
				end,
			})
			aV:AddToggle("CRSkillsFightOnly", {
				Text = "Only While Fighting",
				Default = _T,
				Callback = function(aW)
					P.CRSkillsFightOnly = aW
				end,
			})
			aV:AddToggle("CRAutoSkills", {
				Text = "Auto Skills",
				Description = "Uses your skills in fights",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("CRAutoSkills", _mx(P.CRSkillDelay or 0.6, 0.1), function()
							if not ad() then
								return
							end
							if
								P.CRSkillsFightOnly
								and not (P.CRMobFarm or P.CRBossFarm or P.CRBaelFarm or P.CRAutoQuest or P.CRPlayerFarm)
							then
								return
							end
							for aX, aY in _pr(P.CRSkillPicks) do
								if aY then
									local kc = Enum.KeyCode[aX]
									if kc then
										ai(kc, 0.05)
									end
									ag("Magic", aX)
									_tkw(0.12)
								end
							end
						end)
					else
						P.CRAutoSkills = _F
						Y("CRAutoSkills")
					end
				end,
			})
		end
		do
			local aV = aM:AddGroupbox("Aim Settings", "crosshair")
			local aW = aV:AddToggle("CRAimbot", {
				Text = "Aimbot",
				Description = "Turns your view or your mouse",
				Default = _F,
				Callback = function(aX)
					P.CRAimbot = aX
					Y("CRAimbotLoop")
					if aX then
						Q.CRAimbotLoop = u.RenderStepped:Connect(function()
							local aY = ac()
							local aZ = aa()
							if not aY or not aZ then
								return
							end
							local a0 = nil
							local a1 = P.CRAimFOV or 150
							local a2 = aY.ViewportSize * 0.5
							for _, p in _ip(j:GetPlayers()) do
								if p ~= F and p.Character then
									local a3 = p.Character:FindFirstChildOfClass("Humanoid")
									local a4 = p.Character:FindFirstChild(P.CRAimPart or "Head")
										or p.Character:FindFirstChild("HumanoidRootPart")
									if a3 and a3.Health > 0 and a4 then
										local a5, a6 = aY:WorldToViewportPoint(a4.Position)
										if a6 then
											local a7 = (_v2(a5.X, a5.Y) - a2).Magnitude
											if a7 < a1 then
												a1 = a7
												a0 = a4
											end
										end
									end
								end
							end
							if a0 then
								local a3 = _CF.lookAt(
									aY.CFrame.Position,
									a0.Position + _vn(P.CRAimOffX or 0, P.CRAimOffY or 0, 0)
								)
								aY.CFrame = aY.CFrame:Lerp(a3, _mc(P.CRAimSens or 0.35, 0.05, 1))
							end
						end)
					end
				end,
			})
			G:BindKeybind(aW, {
				Default = Enum.KeyCode.Q,
				Mode = "Hold",
				Callback = function()
					P.CRAimbot = aW.Value
				end,
			})
			aV:AddDropdown("CRAimPart", {
				Text = "Aim Part",
				Values = { "Head", "HumanoidRootPart", "Torso" },
				Default = "Head",
				Callback = function(aX)
					P.CRAimPart = aX or "Head"
				end,
			})
			aV:AddSlider("CRAimFOV", {
				Text = "FOV",
				Min = 20,
				Max = 500,
				Default = 150,
				Decimals = 0,
				Callback = function(aX)
					P.CRAimFOV = _tn(aX) or 150
				end,
			})
			aV:AddSlider("CRAimSens", {
				Text = "Sensitivity",
				Min = 0.05,
				Max = 1.0,
				Default = 0.35,
				Decimals = 2,
				Callback = function(aX)
					P.CRAimSens = _tn(aX) or 0.35
				end,
			})
			aV:AddSlider("CRAimOffX", {
				Text = "Offset X",
				Min = -10,
				Max = 10,
				Default = 0,
				Decimals = 1,
				Callback = function(aX)
					P.CRAimOffX = _tn(aX) or 0
				end,
			})
			aV:AddSlider("CRAimOffY", {
				Text = "Offset Y",
				Min = -10,
				Max = 10,
				Default = 0,
				Decimals = 1,
				Callback = function(aX)
					P.CRAimOffY = _tn(aX) or 0
				end,
			})
			aV:AddToggle("CRAimVisible", {
				Text = "Visible Only",
				Default = _F,
				Callback = function(aX)
					P.CRAimVisible = aX
				end,
			})
		end
		do
			local aV = aM:AddGroupbox("Player Farm Settings", "users")
			aV:AddInput("CRPlayerTarget", {
				Text = "Target Username",
				Default = "",
				Placeholder = "Player name",
				Callback = function(aW)
					P.CRPlayerTarget = aW or ""
				end,
			})
			aV:AddToggle("CRPlayerFarm", {
				Text = "Farm Players",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("CRPlayerFarm", 0.08, function()
							if not ad() then
								return
							end
							for _, p in _ip(j:GetPlayers()) do
								if p ~= F and p.Character then
									if
										#P.CRPlayerTarget == 0 or p.Name:lower():find(P.CRPlayerTarget:lower(), 1, _T)
									then
										local aX = p.Character:FindFirstChildOfClass("Humanoid")
										local r = p.Character:FindFirstChild("HumanoidRootPart")
										if aX and aX.Health > 0 and r then
											au({ model = p.Character, hum = aX, root = r })
											break
										end
									end
								end
							end
						end)
					else
						P.CRPlayerFarm = _F
						Y("CRPlayerFarm")
					end
				end,
			})
		end
		do
			local aV = aO:AddGroupbox("Speed & Movement", "zap")
			aV:AddToggle("CRSpeedhack", {
				Text = "Speedhack",
				Description = "Walk faster",
				Default = _F,
				Callback = function(aW)
					P.CRSpeedhack = aW
					Y("CRSpeedhack")
					if aW then
						local aX = ab()
						if aX and not V.WalkSpeed then
							V.WalkSpeed = aX.WalkSpeed
						end
						Q.CRSpeedhack = u.Heartbeat:Connect(function()
							local h = ab()
							if h then
								h.WalkSpeed = P.CRSpeed or 40
							end
						end)
					else
						local h = ab()
						if h then
							h.WalkSpeed = V.WalkSpeed or 16
						end
					end
				end,
			})
			aV:AddSlider("CRSpeed", {
				Text = "WalkSpeed",
				Min = 16,
				Max = 250,
				Default = 40,
				Decimals = 0,
				Callback = function(aW)
					P.CRSpeed = _tn(aW) or 40
				end,
			})
			aV:AddToggle("CRRunSpeedOn", {
				Text = "Run Boost",
				Default = _F,
				Callback = function(aW)
					P.CRRunSpeedOn = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("RunSpeed", aW and (P.CRRunSpeed or 32) or nil)
					end
				end,
			})
			aV:AddSlider("CRRunSpeed", {
				Text = "Run Boost Speed",
				Min = 16,
				Max = 150,
				Default = 32,
				Decimals = 0,
				Callback = function(aW)
					P.CRRunSpeed = _tn(aW) or 32
					if P.CRRunSpeedOn and Z() then
						Z():SetAttribute("RunSpeed", P.CRRunSpeed)
					end
				end,
			})
			aV:AddToggle("CRDashSpeedOn", {
				Text = "Dash Speed",
				Description = "Dashes at your speed",
				Default = _F,
				Callback = function(aW)
					P.CRDashSpeedOn = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("DashSpeed", aW and (P.CRDashSpeed or 50) or nil)
					end
				end,
			})
			aV:AddSlider("CRDashSpeed", {
				Text = "Dash Speed Amount",
				Min = 20,
				Max = 200,
				Default = 50,
				Decimals = 0,
				Callback = function(aW)
					P.CRDashSpeed = _tn(aW) or 50
				end,
			})
			aV:AddToggle("CRClimbSpeedOn", {
				Text = "Climb Speed",
				Description = "Climbs at your speed",
				Default = _F,
				Callback = function(aW)
					P.CRClimbSpeedOn = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("ClimbSpeed", aW and (P.CRClimbSpeed or 30) or nil)
					end
				end,
			})
			aV:AddSlider("CRClimbSpeed", {
				Text = "Climb Speed Amount",
				Min = 10,
				Max = 150,
				Default = 30,
				Decimals = 0,
				Callback = function(aW)
					P.CRClimbSpeed = _tn(aW) or 30
				end,
			})
			aV:AddToggle("CRSlideSpeedOn", {
				Text = "Slide Speed",
				Description = "Slides at your speed",
				Default = _F,
				Callback = function(aW)
					P.CRSlideSpeedOn = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("SlideSpeed", aW and (P.CRSlideSpeed or 45) or nil)
					end
				end,
			})
			aV:AddSlider("CRSlideSpeed", {
				Text = "Slide Speed Amount",
				Min = 15,
				Max = 150,
				Default = 45,
				Decimals = 0,
				Callback = function(aW)
					P.CRSlideSpeed = _tn(aW) or 45
				end,
			})
			aV:AddSlider("CRBroomSpeed", {
				Text = "Broom Speed",
				Min = 1,
				Max = 10,
				Default = 1,
				Decimals = 1,
				Suffix = "x",
				Callback = function(aW)
					P.CRBroomSpeed = _tn(aW) or 1
					Y("CRBroomSpeed")
					if P.CRBroomSpeed > 1 then
						Q.CRBroomSpeed = u.Heartbeat:Connect(function(dt)
							local aX = Z()
							local aY = aa()
							if aX and aY and aX:GetAttribute("Flying") then
								for _, d in _ip(aY:GetDescendants()) do
									if d:IsA("LinearVelocity") and d.Enabled then
										local aZ = _vn(d.VectorVelocity.X, 0, d.VectorVelocity.Z)
										if aZ.Magnitude > 1 then
											aY.CFrame = aY.CFrame + aZ * (P.CRBroomSpeed - 1) * dt
										end
										break
									end
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aV = aO:AddGroupbox("Jump & Flight", "feather")
			local aW = aV:AddToggle("CRFly", {
				Text = "Fly",
				Description = "Fly around the map",
				Default = _F,
				Callback = function(aX)
					P.CRFly = aX
					Y("CRFly")
					if V.FlyBV then
						_pc(function()
							V.FlyBV:Destroy()
						end)
						V.FlyBV = nil
					end
					if V.FlyBG then
						_pc(function()
							V.FlyBG:Destroy()
						end)
						V.FlyBG = nil
					end
					if aX then
						local aY = aa()
						if not aY then
							return
						end
						local bv = _iw("BodyVelocity")
						bv.MaxForce = _vn(1e5, 1e5, 1e5)
						bv.Velocity = _V3.zero
						bv.Parent = aY
						local bg = _iw("BodyGyro")
						bg.MaxTorque = _vn(1e5, 1e5, 1e5)
						bg.P = 9000
						bg.Parent = aY
						V.FlyBV = bv
						V.FlyBG = bg
						Q.CRFly = u.RenderStepped:Connect(function()
							local aZ = ac()
							local r = aa()
							if not aZ or not r or not V.FlyBV or not V.FlyBV.Parent then
								return
							end
							local a0 = _V3.zero
							if w:IsKeyDown(Enum.KeyCode.W) then
								a0 += aZ.CFrame.LookVector
							end
							if w:IsKeyDown(Enum.KeyCode.S) then
								a0 -= aZ.CFrame.LookVector
							end
							if w:IsKeyDown(Enum.KeyCode.D) then
								a0 += aZ.CFrame.RightVector
							end
							if w:IsKeyDown(Enum.KeyCode.A) then
								a0 -= aZ.CFrame.RightVector
							end
							if w:IsKeyDown(Enum.KeyCode.Space) then
								a0 += _vn(0, 1, 0)
							end
							if w:IsKeyDown(Enum.KeyCode.LeftShift) then
								a0 -= _vn(0, 1, 0)
							end
							V.FlyBV.Velocity = a0.Magnitude > 0 and (a0.Unit * (P.CRFlySpeed or 80)) or _V3.zero
							V.FlyBG.CFrame = aZ.CFrame
						end)
					end
				end,
			})
			G:BindKeybind(aW, {
				Default = Enum.KeyCode.F3,
				Mode = "Toggle",
				Callback = function()
					P.CRFly = aW.Value
				end,
			})
			aV:AddSlider("CRFlySpeed", {
				Text = "Fly Speed",
				Min = 20,
				Max = 250,
				Default = 80,
				Decimals = 0,
				Callback = function(aX)
					P.CRFlySpeed = _tn(aX) or 80
				end,
			})
			aV:AddToggle("CRInfJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aX)
					P.CRInfJump = aX
					Y("CRInfJump")
					if aX then
						Q.CRInfJump = w.JumpRequest:Connect(function()
							local aY = ab()
							local aZ = aa()
							if aY and aZ then
								aZ.AssemblyLinearVelocity =
									_vn(aZ.AssemblyLinearVelocity.X, P.CRJumpHeight or 50, aZ.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			aV:AddSlider("CRJumpHeight", {
				Text = "Jump Height",
				Min = 20,
				Max = 200,
				Default = 50,
				Decimals = 0,
				Callback = function(aX)
					P.CRJumpHeight = _tn(aX) or 50
				end,
			})
			aV:AddToggle("CRJumpUnlock", {
				Text = "Ignore Jump Lock",
				Description = "Jump even when the game stops you",
				Default = _F,
				Callback = function(aX)
					P.CRJumpUnlock = aX
					Y("CRJumpUnlock")
					if aX then
						Q.CRJumpUnlock = u.Heartbeat:Connect(function()
							local aY = ab()
							if aY then
								aY:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRBunnyHop", {
				Text = "Bunny Hop",
				Description = "Jump again the instant you land",
				Default = _F,
				Callback = function(aX)
					P.CRBunnyHop = aX
					Y("CRBunnyHop")
					if aX then
						Q.CRBunnyHop = u.Heartbeat:Connect(function()
							local aY = ab()
							if aY and aY.FloorMaterial ~= Enum.Material.Air and aY.MoveDirection.Magnitude > 0.1 then
								aY.Jump = _T
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRClickWalk", {
				Text = "Click Teleport",
				Default = _F,
				Callback = function(aX)
					P.CRClickWalk = aX
					Y("CRClickWalk")
					if aX then
						Q.CRClickWalk = w.InputBegan:Connect(function(aY, aZ)
							if
								not aZ
								and aY.UserInputType == Enum.UserInputType.MouseButton1
								and w:IsKeyDown(Enum.KeyCode.LeftControl)
							then
								local a0 = F and F:GetMouse()
								local a1 = aa()
								if a0 and a0.Hit and a1 then
									a1.CFrame = _cf(a0.Hit.Position + _vn(0, 3, 0))
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aV = aP:AddGroupbox("States & Protection", "shield-alert")
			aV:AddToggle("CRNoFallDamage", {
				Text = "No Fall Damage",
				Default = _F,
				Callback = function(aW)
					P.CRNoFallDamage = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("DisableFallDamage", aW)
					end
				end,
			})
			aV:AddToggle("CRNoDashCooldown", {
				Text = "No Dash Cooldown",
				Description = "Dash again right away",
				Default = _F,
				Callback = function(aW)
					P.CRNoDashCooldown = aW
					Y("CRNoDashCooldown")
					if aW then
						Q.CRNoDashCooldown = u.Heartbeat:Connect(function()
							local aX = Z()
							if aX then
								aX:SetAttribute("State_DashCooldown", _F)
								aX:SetAttribute("StateDuration_DashCooldown", 0)
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRInfiniteDash", {
				Text = "Infinite Dash",
				Description = "Dash as much as you want",
				Default = _F,
				Callback = function(aW)
					P.CRInfiniteDash = aW
					local aX = Z()
					if aX then
						aX:SetAttribute("InfiniteDash", aW)
					end
				end,
			})
			aV:AddToggle("CRInfiniteEnergy", {
				Text = "Infinite Energy",
				Default = _F,
				Callback = function(aW)
					P.CRInfiniteEnergy = aW
					Y("CRInfiniteEnergy")
					if aW then
						Q.CRInfiniteEnergy = u.Heartbeat:Connect(function()
							local aX = Z()
							if aX then
								local aY = aX:GetAttribute("MaxEnergy") or 100
								if aX:GetAttribute("Energy") ~= nil then
									aX:SetAttribute("Energy", aY)
								end
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRNoStates", {
				Text = "No Stun / Cant Move",
				Default = _F,
				Callback = function(aW)
					P.CRNoStates = aW
					Y("CRNoStates")
					if aW then
						Q.CRNoStates = u.Heartbeat:Connect(function()
							local aX = Z()
							if aX then
								aX:SetAttribute("Cant_Move", _F)
								aX:SetAttribute("Ragdoll", _F)
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRNoKillbricks", {
				Text = "No Killbricks",
				Description = "Walk over traps and kill parts",
				Default = _F,
				Callback = function(aW)
					P.CRNoKillbricks = aW
					if aW then
						for _, d in _ip(workspace:GetDescendants()) do
							if
								d:IsA("BasePart")
								and (d.Name:lower():find("kill", 1, _T) or d.Name:lower():find("lava", 1, _T))
							then
								if V.KillbrickTouch[d] == nil then
									V.KillbrickTouch[d] = d.CanTouch
								end
								d.CanTouch = _F
							end
						end
					else
						for aX, aY in _pr(V.KillbrickTouch) do
							if aX and aX.Parent then
								aX.CanTouch = aY
							end
						end
						table.clear(V.KillbrickTouch)
					end
				end,
			})
			aV:AddToggle("CRNoAnims", {
				Text = "Stop All Animations",
				Description = "Stops all your animations",
				Default = _F,
				Callback = function(aW)
					P.CRNoAnims = aW
					Y("CRNoAnims")
					if aW then
						Q.CRNoAnims = u.Heartbeat:Connect(function()
							local aX = ab()
							if aX then
								for _, tr in _ip(aX:GetPlayingAnimationTracks()) do
									_pc(tr.Stop, tr, 0)
								end
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRAnimSpeed", {
				Text = "Anim Speed",
				Default = _F,
				Callback = function(aW)
					P.CRAnimSpeed = aW
					Y("CRAnimSpeed")
					if aW then
						Q.CRAnimSpeed = u.Heartbeat:Connect(function()
							local aX = ab()
							if aX then
								for _, tr in _ip(aX:GetPlayingAnimationTracks()) do
									_pc(tr.AdjustSpeed, tr, P.CRAnimSpeedValue or 1)
								end
							end
						end)
					else
						local aX = ab()
						if aX then
							for _, tr in _ip(aX:GetPlayingAnimationTracks()) do
								_pc(tr.AdjustSpeed, tr, 1)
							end
						end
					end
				end,
			})
			aV:AddSlider("CRAnimSpeedValue", {
				Text = "Animation Multiplier",
				Min = 0.2,
				Max = 5.0,
				Default = 1.0,
				Decimals = 2,
				Suffix = "x",
				Callback = function(aW)
					P.CRAnimSpeedValue = _tn(aW) or 1
				end,
			})
			aV:AddToggle("CRSpinbot", {
				Text = "Spinbot",
				Description = "Spins your character around",
				Default = _F,
				Callback = function(aW)
					P.CRSpinbot = aW
					Y("CRSpinbot")
					if aW then
						Q.CRSpinbot = u.Heartbeat:Connect(function(dt)
							local aX = aa()
							if aX then
								aX.CFrame = aX.CFrame * _ca(0, (P.CRSpinSpeed or 20) * dt, 0)
							end
						end)
					end
				end,
			})
			aV:AddSlider("CRSpinSpeed", {
				Text = "Spin Speed",
				Min = 1,
				Max = 60,
				Default = 20,
				Decimals = 0,
				Callback = function(aW)
					P.CRSpinSpeed = _tn(aW) or 20
				end,
			})
			aV:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Description = "Blocks kicks the game does on your side",
				Default = _F,
				Callback = function(aW)
					P.AntiKick = aW
					if aW and type(hookmetamethod) == "function" and not V.AntiKickHooked then
						V.AntiKickHooked = _T
						local aX
						aX = hookmetamethod(game, "__namecall", function(self, ...)
							if
								P.AntiKick
								and self == F
								and type(getnamecallmethod) == "function"
								and getnamecallmethod():lower() == "kick"
							then
								return nil
							end
							return aX(self, ...)
						end)
					end
				end,
			})
			aV:AddToggle("CRAntiFling", {
				Text = "Anti Fling",
				Default = _F,
				Callback = function(aW)
					P.CRAntiFling = aW
					Y("CRAntiFling")
					if aW then
						Q.CRAntiFling = u.Stepped:Connect(function()
							for _, p in _ip(j:GetPlayers()) do
								if p ~= F and p.Character then
									for _, aX in _ip(p.Character:GetDescendants()) do
										if aX:IsA("BasePart") then
											aX.CanCollide = _F
										end
									end
								end
							end
						end)
					end
				end,
			})
			aV:AddToggle("CRAntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(aW)
					P.CRAntiVoid = aW
					if aW then
						if V.FallenPartsDestroyHeight == nil then
							V.FallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight
						end
						workspace.FallenPartsDestroyHeight = -50000
					elseif V.FallenPartsDestroyHeight ~= nil then
						workspace.FallenPartsDestroyHeight = V.FallenPartsDestroyHeight
					end
				end,
			})
		end
		do
			local aV = aQ:AddGroupbox("NPC Travel", "map-pin")
			aV:AddDropdown("CRTravelNPC", {
				Text = "Select NPC",
				Values = ar(),
				Default = "Old Roderick",
				Callback = function(aW)
					if type(aW) == "string" then
						P.CRTravelNPC = aW
					end
				end,
			})
			aV:AddButton({
				Text = "Refresh NPCs",
				Description = "Names every talking NPC",
				Callback = function()
					local aW = ar()
					if G.Options.CRTravelNPC and G.Options.CRTravelNPC.SetValues then
						G.Options.CRTravelNPC:SetValues(aW)
					end
				end,
			})
			aV:AddSlider("CRTravelSpeed", {
				Text = "Travel Speed",
				Min = 40,
				Max = 400,
				Default = 120,
				Decimals = 0,
				Callback = function(aW)
					P.CRTravelSpeed = _tn(aW) or 120
				end,
			})
			aV:AddButton({
				Text = "Go To NPC",
				Description = "Teleports you there",
				Callback = function()
					local aW = as(P.CRTravelNPC)
					local aX = at(aW)
					if aX then
						am(aX + _vn(0, 0, 3))
					else
						G:Notify({ Title = "Travel", Description = "That NPC isn't loaded in", Time = 3 })
					end
				end,
			})
		end
		do
			local aV = aQ:AddGroupbox("Player Tools & Identity", "user-cog")
			aV:AddInput("CRTheirUsername", {
				Text = "Target Player",
				Default = "",
				Placeholder = "Username",
				Callback = function(aW)
					P.CRTheirUsername = aW or ""
				end,
			})
			aV:AddButton({
				Text = "Spectate / Stop",
				Callback = function()
					local aW = ac()
					if not aW then
						return
					end
					P.CRSpectate = not P.CRSpectate
					if P.CRSpectate then
						for _, p in _ip(j:GetPlayers()) do
							if p ~= F and p.Name:lower():find((P.CRTheirUsername or ""):lower(), 1, _T) then
								local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
								if h then
									aW.CameraSubject = h
									return
								end
							end
						end
						P.CRSpectate = _F
						G:Notify({ Title = "Spectate", Description = "Pick a player first", Time = 3 })
					else
						local h = ab()
						if h then
							aW.CameraSubject = h
						end
					end
				end,
			})
			aV:AddButton({
				Text = "Kill Self",
				Color = "Risky",
				Callback = function()
					local h = ab()
					if h then
						h.Health = 0
					end
				end,
			})
			aV:AddToggle("CRHideMe", {
				Text = "Hide Character",
				Default = _F,
				Callback = function(aW)
					P.CRHideMe = aW
					local aX = Z()
					if aX then
						for _, p in _ip(aX:GetDescendants()) do
							if p:IsA("BasePart") then
								if aW then
									if V.HiddenParts[p] == nil then
										V.HiddenParts[p] = p.LocalTransparencyModifier
									end
									p.LocalTransparencyModifier = 1
								elseif V.HiddenParts[p] ~= nil then
									p.LocalTransparencyModifier = V.HiddenParts[p]
									V.HiddenParts[p] = nil
								end
							end
						end
					end
				end,
			})
			aV:AddToggle("CRHideNames", {
				Text = "Hide All Names",
				Default = _F,
				Callback = function(aW)
					P.CRHideNames = aW
					Y("CRHideNames")
					if aW then
						Q.CRHideNames = u.Heartbeat:Connect(function()
							for _, p in _ip(j:GetPlayers()) do
								local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
								if h then
									h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								end
							end
						end)
					else
						for _, p in _ip(j:GetPlayers()) do
							local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
							if h then
								h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
							end
						end
					end
				end,
			})
			aV:AddToggle("CRHeadless", {
				Text = "Local Headless",
				Description = "Hides your head on your screen",
				Default = _F,
				Callback = function(aW)
					P.CRHeadless = aW
					local aX = Z()
					local aY = aX and aX:FindFirstChild("Head")
					if aY and aY:IsA("BasePart") then
						aY.LocalTransparencyModifier = aW and 1 or 0
					end
				end,
			})
		end
		do
			local aV = aS:AddGroupbox("Mob & World ESP", "radar")
			aV:AddToggle("CRMobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("CRMobESP", 0.25, function()
							local aX = aq(nil, _F)
							local aY = {}
							for i, aZ in _ip(aX) do
								if P.CRMobESPNearest and i > 1 then
									break
								end
								aY[aZ.model] = _T
								ay(
									"Mob",
									aZ.model,
									aZ.model.Name,
									P.CRMobESPColor,
									P.CRMobESPMaxDist,
									P.CRMobESPDistance,
									_T,
									P.CRMobESPFilled,
									P.CRMobESPGlow
								)
							end
							az("Mob", aY)
						end)
					else
						P.CRMobESP = _F
						Y("CRMobESP")
						ax("Mob")
					end
				end,
			})
			aV:AddColorPicker("CRMobESPColor", {
				Text = "Mob ESP Color",
				Default = _cr(255, 80, 80),
				Callback = function(c)
					P.CRMobESPColor = c
				end,
			})
			aV:AddToggle("CRMobESPDistance", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(aW)
					P.CRMobESPDistance = aW
				end,
			})
			aV:AddToggle("CRMobESPFilled", {
				Text = "Filled Chams",
				Default = _F,
				Callback = function(aW)
					P.CRMobESPFilled = aW
				end,
			})
			aV:AddToggle("CRMobESPGlow", {
				Text = "Mob Glow",
				Default = _T,
				Callback = function(aW)
					P.CRMobESPGlow = aW
				end,
			})
			aV:AddToggle("CRMobESPNearest", {
				Text = "ESP Nearest Only",
				Description = "Only show ESP on whoever is closest to you",
				Default = _F,
				Callback = function(aW)
					P.CRMobESPNearest = aW
				end,
			})
			aV:AddSlider("CRMobESPMaxDist", {
				Text = "Max ESP Distance",
				Min = 100,
				Max = 5000,
				Default = 1500,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aW)
					P.CRMobESPMaxDist = _tn(aW) or 1500
				end,
			})
			aV:AddDivider()
			local function aW(aX, aY, aZ, a0)
				if P[aX] then
					ae(aX, 0.5, function()
						local a1 = {}
						for _, a2 in _ip(aZ()) do
							a1[a2.inst] = _T
							ay(
								aY,
								a2.inst,
								a2.label,
								a0,
								P.CRWorldEspRange,
								P.CRWorldEspDistance,
								P.CRWorldEspHealth,
								_F,
								_T
							)
						end
						az(aY, a1)
					end)
				else
					Y(aX)
					ax(aY)
				end
			end
			aV:AddToggle("CRWorldEsp_Chests", {
				Text = "Chest ESP",
				Default = _F,
				Callback = function(aX)
					P.CRWorldEsp_Chests = aX
					aW("CRWorldEsp_Chests", "Chest", function()
						local aY = {}
						for _, d in _ip(workspace:GetDescendants()) do
							if d.Name == "Closed_Chest" then
								_tin(aY, { inst = d, label = "Chest" })
							end
						end
						return aY
					end, _cr(255, 210, 60))
				end,
			})
			aV:AddToggle("CRWorldEsp_Ores", {
				Text = "Ore ESP",
				Description = "Shows ores to mine",
				Default = _F,
				Callback = function(aX)
					P.CRWorldEsp_Ores = aX
					aW("CRWorldEsp_Ores", "Ore", function()
						local aY = {}
						local pn = workspace:FindFirstChild("ProfessionNodes")
						local aZ = pn and pn:FindFirstChild("Ores")
						if aZ then
							for _, o in _ip(aZ:GetChildren()) do
								_tin(aY, { inst = o, label = o.Name })
							end
						end
						return aY
					end, _cr(120, 220, 255))
				end,
			})
			aV:AddToggle("CRWorldEsp_Crops", {
				Text = "Crop ESP",
				Default = _F,
				Callback = function(aX)
					P.CRWorldEsp_Crops = aX
					aW("CRWorldEsp_Crops", "Crop", function()
						local aY = {}
						local pn = workspace:FindFirstChild("ProfessionNodes")
						local aZ = pn and pn:FindFirstChild("Crops")
						if aZ then
							for _, c in _ip(aZ:GetChildren()) do
								_tin(aY, { inst = c, label = c.Name })
							end
						end
						return aY
					end, _cr(120, 255, 140))
				end,
			})
			aV:AddSlider("CRWorldEspRange", {
				Text = "World ESP Range",
				Min = 100,
				Max = 4000,
				Default = 1200,
				Decimals = 0,
				Suffix = " st",
				Callback = function(aX)
					P.CRWorldEspRange = _tn(aX) or 1200
				end,
			})
		end
		do
			local aV = aS:AddGroupbox("Player ESP", "users")
			aV:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("PlayerESPEnabled", 0.2, function()
							local aX = {}
							for _, p in _ip(j:GetPlayers()) do
								local aY = (p == F)
								if p.Character and (not aY or P.ShowLocalESP) then
									local aZ = not P.ESPTargetOnly
										or p.Name:lower():find((P.CRTheirUsername or ""):lower(), 1, _T) ~= nil
									if aZ then
										aX[p.Character] = _T
										ay(
											"Player",
											p.Character,
											p.Name,
											P.PlayerESPColor,
											5000,
											P.ESPShowDist,
											P.ESPShowHP,
											_F,
											_T
										)
									end
								end
							end
							az("Player", aX)
						end)
					else
						P.PlayerESPEnabled = _F
						Y("PlayerESPEnabled")
						ax("Player")
					end
				end,
			})
			aV:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(c)
					P.PlayerESPColor = c
				end,
			})
			aV:AddToggle("ESPShowDist", {
				Text = "Show Distance",
				Default = _T,
				Callback = function(aW)
					P.ESPShowDist = aW
				end,
			})
			aV:AddToggle("ESPShowHP", {
				Text = "Show Health",
				Default = _T,
				Callback = function(aW)
					P.ESPShowHP = aW
				end,
			})
			aV:AddToggle("ShowLocalESP", {
				Text = "Local Player ESP",
				Description = "See ESP on your own character too",
				Default = _F,
				Callback = function(aW)
					P.ShowLocalESP = aW
				end,
			})
			aV:AddToggle("ESPTargetOnly", {
				Text = "ESP Single Player",
				Description = "Only show ESP on the player you picked above",
				Default = _F,
				Callback = function(aW)
					P.ESPTargetOnly = aW
				end,
			})
		end
		do
			local aV = aT:AddGroupbox("Camera & Lighting", "sun")
			aV:AddToggle("CRFov", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aW)
					P.CRFov = aW
					Y("CRFov")
					local aX = ac()
					if aW then
						if aX and V.FOV == nil then
							V.FOV = aX.FieldOfView
						end
						Q.CRFov = u.RenderStepped:Connect(function()
							local c = ac()
							if c then
								c.FieldOfView = P.CRFovValue or 70
							end
						end)
					elseif aX and V.FOV ~= nil then
						aX.FieldOfView = V.FOV
					end
				end,
			})
			aV:AddSlider("CRFovValue", {
				Text = "FOV",
				Min = 40,
				Max = 120,
				Default = 70,
				Decimals = 0,
				Callback = function(aW)
					P.CRFovValue = _tn(aW) or 70
				end,
			})
			aV:AddToggle("CRInfZoom", {
				Text = "Infinite Zoom",
				Description = "Zoom out as far as you want",
				Default = _F,
				Callback = function(aW)
					P.CRInfZoom = aW
					if F then
						if aW then
							if V.MaxZoom == nil then
								V.MaxZoom = F.CameraMaxZoomDistance
							end
							F.CameraMaxZoomDistance = 10000
						elseif V.MaxZoom ~= nil then
							F.CameraMaxZoomDistance = V.MaxZoom
						end
					end
				end,
			})
			aV:AddToggle("CRThirdPerson", {
				Text = "Force 3rd Person",
				Default = _F,
				Callback = function(aW)
					P.CRThirdPerson = aW
					if F then
						if aW then
							if V.CameraMode == nil then
								V.CameraMode = F.CameraMode
							end
							F.CameraMode = Enum.CameraMode.Classic
						elseif V.CameraMode ~= nil then
							F.CameraMode = V.CameraMode
						end
					end
				end,
			})
			aV:AddToggle("CRBrightness", {
				Text = "Fullbright",
				Default = _F,
				Callback = function(aW)
					P.CRBrightness = aW
					if aW then
						if V.Brightness == nil then
							V.Brightness = A.Brightness
							V.Ambient = A.Ambient
							V.OutdoorAmbient = A.OutdoorAmbient
						end
						A.Brightness = 3
						A.Ambient = P.CRAmbientColor
						A.OutdoorAmbient = P.CRAmbientColor
					elseif V.Brightness ~= nil then
						A.Brightness = V.Brightness
						A.Ambient = V.Ambient
						A.OutdoorAmbient = V.OutdoorAmbient
					end
				end,
			})
			aV:AddColorPicker("CRAmbientColor", {
				Text = "World Ambient",
				Default = _cr(160, 160, 160),
				Callback = function(c)
					P.CRAmbientColor = c
					if P.CRBrightness then
						A.Ambient = c
						A.OutdoorAmbient = c
					end
				end,
			})
			aV:AddToggle("CRNoShadows", {
				Text = "No Shadows",
				Default = _F,
				Callback = function(aW)
					P.CRNoShadows = aW
					if aW then
						if V.GlobalShadows == nil then
							V.GlobalShadows = A.GlobalShadows
						end
						A.GlobalShadows = _F
					elseif V.GlobalShadows ~= nil then
						A.GlobalShadows = V.GlobalShadows
					end
				end,
			})
			aV:AddToggle("CRNoWeather", {
				Text = "No Weather / Fog",
				Description = "Clears the haze, fog, snow and sand storms",
				Default = _F,
				Callback = function(aW)
					P.CRNoWeather = aW
					if aW then
						if V.FogEnd == nil then
							V.FogEnd = A.FogEnd
							V.FogStart = A.FogStart
						end
						A.FogEnd = 1e6
						A.FogStart = 1e6
					elseif V.FogEnd ~= nil then
						A.FogEnd = V.FogEnd
						A.FogStart = V.FogStart
					end
				end,
			})
			aV:AddToggle("CRPotato", {
				Text = "Potato Mode",
				Default = _F,
				Callback = function(aW)
					P.CRPotato = aW
					if aW then
						for _, d in _ip(workspace:GetDescendants()) do
							if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") then
								if V.PotatoParts[d] == nil then
									V.PotatoParts[d] = d.Enabled
								end
								d.Enabled = _F
							end
						end
					else
						for aX, aY in _pr(V.PotatoParts) do
							if aX and aX.Parent then
								aX.Enabled = aY
							end
						end
						table.clear(V.PotatoParts)
					end
				end,
			})
		end
		do
			local aV = aU:AddGroupbox("Server", "server")
			aV:AddInput("CRJobId", {
				Text = "JobId",
				Default = "",
				Placeholder = "Paste server JobId",
				Callback = function(aW)
					P.CRJobId = aW or ""
				end,
			})
			aV:AddButton({
				Text = "Join Server",
				Callback = function()
					if #P.CRJobId > 0 then
						X("JoinJob", function()
							B:TeleportToPlaceInstance(game.PlaceId, P.CRJobId, F)
						end)
					end
				end,
			})
			aV:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Callback = function()
					X("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aV:AddButton({
				Text = "Server Hop",
				Description = "Hops to another public server",
				Callback = function()
					X("ServerHop", function()
						local aW = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, aX = _pc(game.HttpGet, game, aW)
						if ok and type(aX) == "string" then
							local aY = C:JSONDecode(aX)
							for _, aZ in _ip((type(aY) == "table" and aY.data) or {}) do
								if aZ.id ~= game.JobId and (aZ.playing or 0) < (aZ.maxPlayers or 100) then
									B:TeleportToPlaceInstance(game.PlaceId, aZ.id, F)
									return
								end
							end
						end
						G:Notify({ Title = "Server Hop", Description = "No other servers", Time = 4 })
					end)
				end,
			})
			aV:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aW)
					P.AntiAfk = aW
					Y("AntiAfk")
					if aW and F and F.Idled then
						Q.AntiAfk = F.Idled:Connect(function()
							X("AntiAfk", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aV:AddToggle("HopTimer", {
				Text = "Server Hop Timer",
				Description = "Hops servers when the time's up",
				Default = _F,
				Callback = function(aW)
					if aW then
						ae("HopTimer", 5.0, function()
							if os.clock() - P.StartedAt >= (P.CRKickMinutes or 30) * 60 then
								ah("ServerHop")
							end
						end)
					else
						P.HopTimer = _F
						Y("HopTimer")
					end
				end,
			})
			aV:AddSlider("CRKickMinutes", {
				Text = "Timer Minutes",
				Min = 5,
				Max = 180,
				Default = 30,
				Decimals = 0,
				Suffix = " min",
				Callback = function(aW)
					P.CRKickMinutes = _tn(aW) or 30
				end,
			})
		end
		do
			local aV = aU:AddGroupbox("Webhooks", "bell")
			aV:AddInput("CRHookUrl", {
				Text = "Webhook URL",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(aW)
					P.CRHookUrl = aW or ""
				end,
			})
			aV:AddButton({
				Text = "Test Webhook",
				Callback = function()
					local ok = aA("Webhook Test", "Katalyst is connected")
					G:Notify({ Title = "Webhook", Description = ok and "Test sent" or "Couldn't send (check the URL)", Time = 4 })
				end,
			})
			aV:AddSlider("CRHookReport", {
				Text = "Summary Interval (min)",
				Description = "Posts a summary (0 = never)",
				Min = 0,
				Max = 60,
				Default = 0,
				Decimals = 0,
				Callback = function(aW)
					P.CRHookReport = _tn(aW) or 0
				end,
			})
		end
		G:OnUnload(function()
			for k in _pr(P) do
				if type(P[k]) == "boolean" then
					P[k] = _F
				end
			end
			for aV in _pr(Q) do
				Y(aV)
			end
			for _, aV in _ip({ "Mob", "Chest", "Ore", "Crop", "Player" }) do
				ax(aV)
			end
			if V.FlyBV then
				_pc(function()
					V.FlyBV:Destroy()
				end)
				V.FlyBV = nil
			end
			if V.FlyBG then
				_pc(function()
					V.FlyBG:Destroy()
				end)
				V.FlyBG = nil
			end
			local aV = ab()
			if aV and V.WalkSpeed ~= nil then
				aV.WalkSpeed = V.WalkSpeed
			end
			for aW, aX in _pr(V.KillbrickTouch) do
				if aW and aW.Parent then
					aW.CanTouch = aX
				end
			end
			table.clear(V.KillbrickTouch)
			for aW, aX in _pr(V.HiddenParts) do
				if aW and aW.Parent then
					aW.LocalTransparencyModifier = aX
				end
			end
			table.clear(V.HiddenParts)
			for aW, aX in _pr(V.PotatoParts) do
				if aW and aW.Parent then
					aW.Enabled = aX
				end
			end
			table.clear(V.PotatoParts)
			for _, p in _ip(j:GetPlayers()) do
				local h = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
				if h then
					h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
				end
			end
			local aW = Z()
			if aW then
				aW:SetAttribute("DisableFallDamage", _F)
				aW:SetAttribute("InfiniteDash", _F)
				aW:SetAttribute("RunSpeed", nil)
				aW:SetAttribute("DashSpeed", nil)
				aW:SetAttribute("ClimbSpeed", nil)
				aW:SetAttribute("SlideSpeed", nil)
				local aX = aW:FindFirstChild("Head")
				if aX and aX:IsA("BasePart") then
					aX.LocalTransparencyModifier = 0
				end
			end
			local aX = ac()
			if aX then
				if V.FOV ~= nil then
					aX.FieldOfView = V.FOV
				end
				if aV then
					aX.CameraSubject = aV
				end
			end
			if F then
				if V.MaxZoom ~= nil then
					F.CameraMaxZoomDistance = V.MaxZoom
				end
				if V.CameraMode ~= nil then
					F.CameraMode = V.CameraMode
				end
			end
			if V.Brightness ~= nil then
				A.Brightness = V.Brightness
				A.Ambient = V.Ambient
				A.OutdoorAmbient = V.OutdoorAmbient
			end
			if V.GlobalShadows ~= nil then
				A.GlobalShadows = V.GlobalShadows
			end
			if V.FogEnd ~= nil then
				A.FogEnd = V.FogEnd
				A.FogStart = V.FogStart
			end
			if V.FallenPartsDestroyHeight ~= nil then
				workspace.FallenPartsDestroyHeight = V.FallenPartsDestroyHeight
			end
		end)
		local S =
			{ Unloaded = _F, Connections = Q, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = P }
		local function aV(aW, aX)
			if type(P) == "table" and P[aW] ~= nil then
				return P[aW]
			end
			local aY = G and G.Flags or {}
			if aY[aW] ~= nil then
				return aY[aW]
			end
			local aZ = G and G.Options and G.Options[aW]
			if type(aZ) == "table" and aZ.Value ~= nil then
				return aZ.Value
			end
			return aX
		end
		local aW = {
			CLEAN_SLUG = H,
			Library = G,
			Window = aC,
			Tabs = aB,
			S = S,
			safeCall = X,
			getFlag = aV,
			Players = j,
			ReplicatedStorage = l,
			RunService = u,
			UserInputService = w,
			Lighting = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			LocalPlayer = F,
			BAEL_ARENA_POS = I,
			GRIMOIRE_TOWER_POS = J,
			MAGIC_LIST = K,
			RACE_COURSES = L,
			DEFAULT_MOBS = M,
			DEFAULT_BOSSES = N,
			DEFAULT_NPCS = O,
			State = P,
			Connections = Q,
			WarnedTags = R,
			EspStore = T,
			Saved = V,
			StatusLabels = W,
			clearConnection = Y,
			getCharacter = Z,
			getRoot = aa,
			getHumanoid = ab,
			getCamera = ac,
			isAlive = ad,
			startWorkerLoop = ae,
			findRemote = af,
			fireCloverRemote = ag,
			fireAnyRemote = ah,
			tapKey = ai,
			clickMouse = aj,
			firePromptSafe = al,
			moveToPosition = am,
			positionNearTarget = an,
			equipToolMatching = ao,
			collectWorkspaceModels = ap,
			scanMobs = aq,
			findQuestNPCs = ar,
			findNPCInstance = as,
			getInstancePos = at,
			performCombatCycle = au,
			checkRetreat = aw,
			clearEspTag = ax,
			upsertEsp = ay,
			pruneEspBucket = az,
			sendWebhook = aA,
			FarmCategory = aD,
			MobsTab = aE,
			MobFarmSub = aF,
			BossSub = aG,
			QuestsTab = aH,
			GatherTab = aI,
			ShopTab = aJ,
			CombatCategory = aK,
			CombatTab = aL,
			AimTab = aM,
			CharCategory = aN,
			MoveTab = aO,
			SurvivalTab = aP,
			TravelTab = aQ,
			VisualCategory = aR,
			EspTab = aS,
			WorldTab = aT,
			ServerTab = aU,
		}
		do
			local aX = (function()
				return function(aY)
					assert(type(aY) == "table", "[Clover_RPG:01] ctx table required")
					local aZ = aY.CLEAN_SLUG or "Clover_RPG"
					local a0 = aY.Library
					local a1 = aY.Window
					local a2 = aY.Tabs or {}
					local S = aY.S or {}
					local a3 = aY.State or (S and S.State) or {}
					local a4 = aY.Connections or (S and S.Connections) or {}
					local a5 = aY.Saved or {}
					local a6 = aY.WarnedTags or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.State = S.State or a3
					S.Connections = S.Connections or a4
					local a7 = aY.RemotesHooksCombatExt or {}
					aY.RemotesHooksCombatExt = a7
					local function a8(a9)
						local a_ = (type(getgenv) == "function" and getgenv) or _rg(_G, "getgenv")
						if type(a_) == "function" then
							local ok, ba = _pc(a_)
							if ok and type(ba) == "table" then
								local bc = _rg(ba, a9)
								if bc ~= nil then
									return bc
								end
							end
						end
						if type(getfenv) == "function" then
							local ba, bc = _pc(getfenv, 0)
							if ba and type(bc) == "table" then
								local bd = _rg(bc, a9)
								if bd ~= nil then
									return bd
								end
							end
						end
						local ba = _rg(_G, a9)
						if ba ~= nil then
							return ba
						end
						return nil
					end
					local function a9(a_, ba, bc)
						if a0 and type(a0.Notify) == "function" then
							_pc(function()
								a0:Notify({ Title = _ts(a_ or "Clover RPG"), Description = _ts(ba or ""), Time = _tn(
									bc
								) or 3 })
							end)
						end
					end
					local a_ = aY.safeCall
						or function(ba, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bc = _pc(fn, ...)
							if not ok and not a6[ba] then
								a6[ba] = _T
								a9("Clover RPG", _ts(ba) .. ": " .. _ts(bc), 3)
							end
							return ok, bc
						end
					local ba = aY.getFlag
						or function(bc, bd)
							if type(a3) == "table" and a3[bc] ~= nil then
								return a3[bc]
							end
							if a0 and type(a0.Flags) == "table" and a0.Flags[bc] ~= nil then
								return a0.Flags[bc]
							end
							if a0 and type(a0.Options) == "table" and type(a0.Options[bc]) == "table" then
								if a0.Options[bc].Value ~= nil then
									return a0.Options[bc].Value
								end
							end
							if a0 and type(a0.Toggles) == "table" and type(a0.Toggles[bc]) == "table" then
								if a0.Toggles[bc].Value ~= nil then
									return a0.Toggles[bc].Value
								end
							end
							return bd
						end
					local bc = aY.clearConnection
						or function(bd)
							local be = a4[bd]
							if be then
								if
									_tf(be) == "RBXScriptConnection"
									or (type(be) == "table" and type(be.Disconnect) == "function")
								then
									_pc(function()
										be:Disconnect()
									end)
								end
								a4[bd] = nil
							end
						end
					local function bd(be)
						if not a0 or type(be) ~= "string" or #be == 0 then
							return _F
						end
						local bf = (a0.Options == nil) or (a0.Options[be] == nil)
						local bh = (a0.Toggles == nil) or (a0.Toggles[be] == nil)
						return bf and bh
					end
					local be = a8("cloneref")
					local function bf(bh)
						if type(be) == "function" and _tf(bh) == "Instance" then
							local ok, bi = _pc(be, bh)
							if ok and bi ~= nil then
								return bi
							end
						end
						return bh
					end
					local function bh(bi)
						if not game or type(game.GetService) ~= "function" then
							a9("Services", "Optional service unavailable: " .. _ts(bi), 2)
							return nil
						end
						local ok, bj = _pc(game.GetService, game, bi)
						if ok and bj ~= nil then
							return bf(bj)
						end
						a9("Services", "Optional service absent: " .. _ts(bi), 2)
						return nil
					end
					local bi = aY.Players or bh("Players")
					local bj = aY.ReplicatedStorage or bh("ReplicatedStorage")
					local bk = aY.RunService or bh("RunService")
					local bl = aY.UserInputService or bh("UserInputService")
					local bm = aY.TweenService or bh("TweenService")
					local bn = aY.HttpService or bh("HttpService")
					local bo = aY.VirtualUser or bh("VirtualUser")
					local bq = aY.VirtualInputManager or bh("VirtualInputManager")
					local br = aY.StatsService or bh("Stats")
					local bs = aY.Lighting or bh("Lighting")
					local bt = aY.LocalPlayer or (bi and bi.LocalPlayer) or nil
					local bu = {}
					local function bw(bx, by)
						if not by then
							return nil
						end
						if type(bx) == "string" and #bx > 0 then
							local bz = a4[bx]
							if bz and bz ~= by then
								bc(bx)
							end
							a4[bx] = by
						end
						_tin(bu, by)
						return by
					end
					local bx = {}
					local function by(bz, bA, bB)
						if type(bA) ~= "table" or type(bA.SetValue) ~= "function" then
							return bA
						end
						if bA.__zhWrappedSetValue then
							return bA
						end
						local bC = bA.SetValue
						bA.__zhWrappedSetValue = _T
						bA.SetValue = function(self, bD, bE)
							if bx[bz] then
								return
							end
							if self.Value == bD then
								return
							end
							bx[bz] = _T
							local ok, bF = _pc(bC, self, bD, bE)
							bx[bz] = nil
							if not ok then
								a9("UI Guard", _ts(bz) .. ": " .. _ts(bF), 3)
								return
							end
							if type(bB) == "function" then
								_pc(bB, self.Value)
							end
						end
						return bA
					end
					local function bz()
						if not bt then
							return nil
						end
						return bt.Character
					end
					local function bA(bB)
						local bC = bB or bz()
						if not bC or _tf(bC.FindFirstChild) ~= "function" then
							return nil
						end
						return bC:FindFirstChild("HumanoidRootPart") or bC.PrimaryPart
					end
					local function bB(bC)
						local bD = bC or bz()
						if not bD or _tf(bD.FindFirstChildOfClass) ~= "function" then
							return nil
						end
						return bD:FindFirstChildOfClass("Humanoid")
					end
					local function bC()
						if not workspace then
							return nil
						end
						return workspace.CurrentCamera
					end
					local function bD(bE)
						local bF = bE or bz()
						if not bF then
							return _F
						end
						local bG = bB(bF)
						local bH = bA(bF)
						return bG ~= nil and bH ~= nil and bG.Health > 0
					end
					a7.Version = "2.4.0"
					a7.Slug = aZ
					a7.WrapSetValue = by
					a7.Notify = a9
					a7.CanRegisterFlag = bd
					do
						local bE = {}
						local bF = {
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
							"getconnections",
							"cloneref",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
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
							"mouse1click",
							"mouse1press",
							"mouse1release",
							"mousemoverel",
							"mousemoveabs",
							"keypress",
							"keyrelease",
							"isrbxactive",
						}
						for _, bG in _ip(bF) do
							bE[bG] = a8(bG)
						end
						if not bE.request and type(bE.http_request) == "function" then
							bE.request = bE.http_request
						end
						if not bE.request then
							local bG = a8("syn")
							if type(bG) == "table" and type(_rg(bG, "request")) == "function" then
								bE.request = _rg(bG, "request")
							end
						end
						if not bE.setclipboard and type(bE.toclipboard) == "function" then
							bE.setclipboard = bE.toclipboard
						end
						if not bE.hookfunction and type(bE.replaceclosure) == "function" then
							bE.hookfunction = bE.replaceclosure
						end
						function bE.SafeIsFolder(bG)
							if type(bE.isfolder) ~= "function" then
								return _F
							end
							local ok, bH = _pc(bE.isfolder, bG)
							return ok and bH == _T
						end
						function bE.SafeMakeFolder(bG)
							if type(bE.makefolder) ~= "function" then
								return _F
							end
							if bE.SafeIsFolder(bG) then
								return _T
							end
							local ok = _pc(bE.makefolder, bG)
							return ok
						end
						function bE.SafeIsFile(bG)
							if type(bE.isfile) ~= "function" then
								return _F
							end
							local ok, bH = _pc(bE.isfile, bG)
							return ok and bH == _T
						end
						function bE.SafeReadFile(bG)
							if type(bE.readfile) ~= "function" or not bE.SafeIsFile(bG) then
								return nil
							end
							local ok, bH = _pc(bE.readfile, bG)
							if ok and type(bH) == "string" then
								return bH
							end
							return nil
						end
						function bE.SafeWriteFile(bG, bH)
							if type(bE.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(bE.writefile, bG, _ts(bH))
							return ok
						end
						function bE.SafeDelFile(bG)
							if type(bE.delfile) ~= "function" or not bE.SafeIsFile(bG) then
								return _F
							end
							local ok = _pc(bE.delfile, bG)
							return ok
						end
						function bE.SafeListFiles(bG)
							if type(bE.listfiles) ~= "function" or not bE.SafeIsFolder(bG) then
								return {}
							end
							local ok, bH = _pc(bE.listfiles, bG)
							if ok and type(bH) == "table" then
								return bH
							end
							return {}
						end
						function bE.SafeSetClipboard(bG)
							if type(bE.setclipboard) ~= "function" then
								return _F
							end
							local ok = _pc(bE.setclipboard, _ts(bG))
							return ok
						end
						function bE.EnsureDirs()
							bE.SafeMakeFolder("KatalystHub")
							bE.SafeMakeFolder("KatalystHub/CloverRPG")
							bE.SafeMakeFolder("KatalystHub/AutoParryBuilder")
							bE.SafeMakeFolder("KatalystHub/AutoParryBuilder/timings")
							bE.SafeMakeFolder("KatalystHub/AutoParryBuilder/hitboxes")
						end
						bE.EnsureDirs()
						local bG =
							{ Enabled = _F, Path = "KatalystHub/AutoParryBuilder/silent.dat", Buffer = {}, MaxBuffer = 150 }
						function bG.Load()
							local bH = bE.SafeReadFile(bG.Path)
							if bH == "1" then
								bG.Enabled = _T
							elseif bH == "0" then
								bG.Enabled = _F
							end
							return bG.Enabled
						end
						function bG.SetEnabled(bH)
							bG.Enabled = bH and _T or _F
							bE.SafeWriteFile(bG.Path, bG.Enabled and "1" or "0")
						end
						function bG.Print(...)
							local bH = {}
							local n = _sl("#", ...)
							for i = 1, n do
								_tin(bH, _ts(_sl(i, ...)))
							end
							local bI = _tcc(bH, " ")
							_tin(bG.Buffer, { t = os.clock(), msg = bI })
							if #bG.Buffer > bG.MaxBuffer then
								_trm(bG.Buffer, 1)
							end
							return bI
						end
						function bG.Notify(bH, bI, bJ)
							if bG.Enabled then
								bG.Print("[Silent]", bH, bI)
								return
							end
							a9(bH, bI, bJ)
						end
						function bG.GetLogs()
							return table.clone(bG.Buffer)
						end
						function bG.Clear()
							table.clear(bG.Buffer)
						end
						bG.Load()
						local bH = {}
						bH.__index = bH
						function bH.new(bI)
							return _sm({ Name = _ts(bI or "Signal"), _conns = {} }, bH)
						end
						function bH:Connect(fn)
							if type(fn) ~= "function" then
								return nil
							end
							local bI = { Connected = _T, _fn = fn, _sig = self }
							function bI:Disconnect()
								self.Connected = _F
							end
							bI.disconnect = bI.Disconnect
							_tin(self._conns, bI)
							return bI
						end
						function bH:Once(fn)
							if type(fn) ~= "function" then
								return nil
							end
							local bI
							bI = self:Connect(function(...)
								if bI then
									bI:Disconnect()
								end
								return fn(...)
							end)
							return bI
						end
						function bH:Fire(...)
							local bI = table.clone(self._conns)
							local bJ = {}
							for _, bK in _ip(bI) do
								if bK.Connected and type(bK._fn) == "function" then
									_tin(bJ, bK)
									local ok, bL = _pc(bK._fn, ...)
									if not ok then
										bG.Print("[SignalErr:" .. self.Name .. "]", bL)
									end
								end
							end
							self._conns = bJ
						end
						function bH:Wait(bI)
							local bJ = _F
							local bK = nil
							local bL = self:Once(function(...)
								bJ = _T
								bK = table.pack(...)
							end)
							local bM = _mc(math.ceil((_tn(bI) or 3) / 0.03), 1, 200)
							local bN = 0
							while not bJ and not S.Unloaded and bN < bM do
								bN += 1
								_tkw(0.03)
							end
							if bL and bL.Connected then
								bL:Disconnect()
							end
							if bK then
								return table.unpack(bK, 1, bK.n)
							end
							return nil
						end
						function bH:DisconnectAll()
							for _, bI in _ip(self._conns) do
								bI.Connected = _F
							end
							table.clear(self._conns)
						end
						local bI = { _channels = {}, _history = {}, MaxHistory = 80 }
						function bI.GetChannel(bJ)
							local bK = _ts(bJ or "default")
							local bL = bI._channels[bK]
							if not bL then
								bL = bH.new("EventBus:" .. bK)
								bI._channels[bK] = bL
							end
							return bL
						end
						function bI.On(bJ, fn)
							return bI.GetChannel(bJ):Connect(fn)
						end
						function bI.Once(bJ, fn)
							return bI.GetChannel(bJ):Once(fn)
						end
						function bI.Emit(bJ, ...)
							local bK = _ts(bJ or "default")
							_tin(bI._history, { t = os.clock(), topic = bK, argCount = _sl("#", ...) })
							if #bI._history > bI.MaxHistory then
								_trm(bI._history, 1)
							end
							local bL = bI._channels[bK]
							if bL then
								bL:Fire(...)
							end
						end
						function bI.GetHistory()
							return table.clone(bI._history)
						end
						function bI.ClearAll()
							for _, bJ in _pr(bI._channels) do
								bJ:DisconnectAll()
							end
							table.clear(bI._channels)
							table.clear(bI._history)
						end
						local bJ = {}
						bJ.__index = bJ
						function bJ.new()
							return _sm({ _tasks = {}, _named = {} }, bJ)
						end
						local function bK(bL)
							if bL == nil then
								return
							end
							local t = _tf(bL)
							if t == "RBXScriptConnection" then
								_pc(function()
									bL:Disconnect()
								end)
							elseif t == "Instance" then
								_pc(function()
									bL:Destroy()
								end)
							elseif type(bL) == "function" then
								_pc(bL)
							elseif type(bL) == "table" then
								if type(bL.Disconnect) == "function" then
									_pc(bL.Disconnect, bL)
								elseif type(bL.Destroy) == "function" then
									_pc(bL.Destroy, bL)
								elseif type(bL.Remove) == "function" then
									_pc(bL.Remove, bL)
								elseif type(bL.DoCleaning) == "function" then
									_pc(bL.DoCleaning, bL)
								end
							end
						end
						function bJ:Give(bL, bM)
							if bM ~= nil then
								self:Drop(bM)
								self._named[bM] = bL
								return bL
							end
							_tin(self._tasks, bL)
							return bL
						end
						function bJ:Drop(bL)
							if bL == nil then
								return
							end
							local bM = self._named[bL]
							if bM ~= nil then
								self._named[bL] = nil
								bK(bM)
							end
						end
						function bJ:DoCleaning()
							for k, bL in _pr(self._named) do
								self._named[k] = nil
								bK(bL)
							end
							for i = #self._tasks, 1, -1 do
								local bL = self._tasks[i]
								self._tasks[i] = nil
								bK(bL)
							end
						end
						bJ.Clean = bJ.DoCleaning
						local bL = { Jobs = {}, RootMaid = bJ.new() }
						function bL.Every(id, bM, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return nil
							end
							bL.Jobs[id] =
								{ id = id, interval = _mx(_tn(bM) or 0.1, 0.01), lastRun = 0, fn = fn, enabled = _T }
							return bL.Jobs[id]
						end
						function bL.Stop(id)
							if id then
								bL.Jobs[id] = nil
							end
						end
						function bL.StopAll()
							table.clear(bL.Jobs)
						end
						function bL.Step(dt)
							if S.Unloaded then
								return
							end
							local bM = os.clock()
							for id, bN in _pr(bL.Jobs) do
								if bN.enabled and (bM - bN.lastRun) >= bN.interval then
									bN.lastRun = bM
									local ok, bO = _pc(bN.fn, dt)
									if not ok then
										bG.Print("[Sched:" .. _ts(id) .. "]", bO)
									end
								end
							end
						end
						function bL.WaitUntil(bM, bN, bO)
							if type(bM) ~= "function" then
								return _F
							end
							local bP = _mx(_tn(bO) or 0.05, 0.01)
							local bQ = _mc(math.ceil((_tn(bN) or 5) / bP), 1, 250)
							local bR = 0
							while not S.Unloaded and bR < bQ do
								local ok, bS = _pc(bM)
								if ok and bS then
									return _T
								end
								bR += 1
								_tkw(bP)
							end
							return _F
						end
						a7.Exec = bE
						a7.Silent = bG
						a7.Signal = bH
						a7.EventBus = bI
						a7.Maid = bJ
						a7.Scheduler = bL
					end
					do
						local bE = a7.EventBus
						local bF = a7.Silent
						local bG = {
							Cache = {},
							Stats = {
								Dispatched = 0,
								Invoked = 0,
								Blocked = 0,
								Errors = 0,
								LastChannel = "None",
								LastPayload = "",
								LastTime = 0,
								RecentLog = {},
							},
							DispatchGuardEnabled = _T,
							MinChannelInterval = { Combat = 0.03, Magic = 0.06, Collect = 0.05, Respawn = 0.25 },
							LastSentAt = {},
						}
						local function bH(bI, bJ, bK, ok)
							local bL = bG.Stats
							bL.LastChannel = _ts(bJ)
							bL.LastPayload = _ts(bK or "")
							bL.LastTime = os.clock()
							_tin(
								bL.RecentLog,
								1,
								{ t = bL.LastTime, kind = bI, target = bL.LastChannel, payload = bL.LastPayload, ok = ok }
							)
							if #bL.RecentLog > 35 then
								_trm(bL.RecentLog)
							end
						end
						function bG.ClearCache()
							table.clear(bG.Cache)
						end
						function bG.FindRemote(bI, bJ)
							if type(bI) ~= "string" or #bI == 0 then
								return nil
							end
							local bK = bI .. ":" .. _ts(bJ or "Any")
							local bL = bG.Cache[bK]
							if bL and bL.Parent then
								return bL
							end
							if not bj or _tf(bj.FindFirstChild) ~= "function" then
								return nil
							end
							local bM = bj:FindFirstChild("Remotes")
							if bM and _tf(bM.FindFirstChild) == "function" then
								local bN = bM:FindFirstChild(bI, _T)
								if bN and (not bJ or bN:IsA(bJ)) then
									bG.Cache[bK] = bN
									return bN
								end
							end
							local bN = bj:FindFirstChild("Systems")
							if bN and _tf(bN.FindFirstChild) == "function" then
								local bO = bN:FindFirstChild(bI, _T)
								if bO and (not bJ or bO:IsA(bJ)) then
									bG.Cache[bK] = bO
									return bO
								end
							end
							local bO = bj:FindFirstChild(bI, _T)
							if bO and (bO:IsA("RemoteEvent") or bO:IsA("RemoteFunction")) then
								if not bJ or bO:IsA(bJ) then
									bG.Cache[bK] = bO
									return bO
								end
							end
							return nil
						end
						function bG.ResolveChannel(bI)
							if not bj or _tf(bj.FindFirstChild) ~= "function" then
								return nil
							end
							local bJ = bj:FindFirstChild("Remotes")
							if bJ and _tf(bJ.FindFirstChild) == "function" then
								local bK = (bI == "Combat") and "Misc" or ((bI == "Magic") and "Magic" or _ts(bI))
								local bL = bJ:FindFirstChild(bK)
								if bL and (bL:IsA("RemoteEvent") or bL:IsA("RemoteFunction")) then
									return bL
								end
							end
							return bG.FindRemote(_ts(bI))
						end
						function bG.CanDispatch(bI)
							if S.Unloaded then
								return _F
							end
							if not bG.DispatchGuardEnabled then
								return _T
							end
							local bJ = bG.MinChannelInterval[bI]
							if bJ then
								local bK = os.clock()
								local bL = bG.LastSentAt[bI] or 0
								if (bK - bL) < bJ then
									return _F
								end
								bG.LastSentAt[bI] = bK
							end
							return _T
						end
						function bG.FireClover(bI, bJ)
							if not bG.CanDispatch(bI) then
								return _F
							end
							local bK = bG.ResolveChannel(bI)
							if not bK or not bK:IsA("RemoteEvent") then
								return _F
							end
							local ok, bL = _pc(bK.FireServer, bK, bJ)
							if ok then
								bG.Stats.Dispatched += 1
								bH("Fire", bI, bJ, _T)
								bE.Emit("RemoteFired", bI, bJ)
								return _T
							end
							bG.Stats.Errors += 1
							bH("FireErr", bI, bL, _F)
							bF.Print("[Remotes.FireClover]", bI, bL)
							return _F
						end
						function bG.FireNamed(bI, ...)
							local bJ = bG.FindRemote(bI, "RemoteEvent")
							if not bJ then
								return _F
							end
							local ok, bK = _pc(bJ.FireServer, bJ, ...)
							if ok then
								bG.Stats.Dispatched += 1
								bH("FireNamed", bI, _sl(1, ...), _T)
								bE.Emit("RemoteFired", bI, ...)
								return _T
							end
							bG.Stats.Errors += 1
							bH("FireErr", bI, bK, _F)
							return _F
						end
						function bG.InvokeNamed(bI, ...)
							local bJ = bG.FindRemote(bI, "RemoteFunction")
							if not bJ then
								return _F, nil
							end
							local ok, bK = _pc(bJ.InvokeServer, bJ, ...)
							if ok then
								bG.Stats.Invoked += 1
								bH("Invoke", bI, _sl(1, ...), _T)
								bE.Emit("RemoteInvoked", bI, bK)
								return _T, bK
							end
							bG.Stats.Errors += 1
							bH("InvokeErr", bI, bK, _F)
							return _F, nil
						end
						function bG.FireAny(bI, ...)
							local bJ = bG.FindRemote(bI)
							if not bJ then
								return _F, nil
							end
							if bJ:IsA("RemoteEvent") then
								return bG.FireNamed(bI, ...), nil
							elseif bJ:IsA("RemoteFunction") then
								return bG.InvokeNamed(bI, ...)
							end
							return _F, nil
						end
						function bG.SendM1()
							return bG.FireClover("Combat", "M1")
						end
						function bG.SendHeavy()
							return bG.FireClover("Combat", "Heavy")
						end
						function bG.SendBlock(bI)
							return bG.FireClover("Combat", bI and "BlockStart" or "BlockEnd")
						end
						function bG.SendRoll(bI)
							return bG.FireClover("Combat", { Action = "Roll", Direction = bI or "Back" })
						end
						function bG.SendSkill(bI)
							return bG.FireClover("Magic", _ts(bI or "Z"))
						end
						function bG.SendCollect()
							if not bG.CanDispatch("Collect") then
								return _F
							end
							return bG.FireNamed("collect")
						end
						function bG.CheckQuestCooldown(bI)
							return bG.InvokeNamed("QuestCooldown", bI)
						end
						function bG.RequestMission(bI)
							return bG.InvokeNamed(
								"RequestMission",
								{ Action = "Request", Rank = bI or ba("CRMissionRank", "Any") }
							)
						end
						function bG.QuitMission()
							return bG.FireNamed("RequestMission", "Quit")
						end
						function bG.SendRespawn(bI)
							if not bG.CanDispatch("Respawn") then
								return _F
							end
							local bJ = (bI == "Shrine") and "Shrine" or "InPlace"
							local ok = bG.FireAny("Respawn", bJ)
							return ok
						end
						function bG.SendRace(bI, bJ)
							return bG.FireAny("RacingRemote", bI, bJ)
						end
						function bG.SendShopBuy(bI, bJ)
							return bG.FireAny("ShopEvent", bI, _tn(bJ) or 1)
						end
						function bG.SendShopSell(bI)
							return bG.FireAny("SellEvent", bI)
						end
						function bG.SendCraft(bI)
							return bG.FireAny("CraftRemote", bI)
						end
						function bG.ReadClientMemoryMb()
							if not br or type(br.GetTotalMemoryUsageMb) ~= "function" then
								return 0
							end
							local ok, mb = _pc(br.GetTotalMemoryUsageMb, br)
							if ok and type(mb) == "number" then
								return mb
							end
							return 0
						end
						function bG.GetTelemetrySummary()
							return {
								dispatched = bG.Stats.Dispatched,
								invoked = bG.Stats.Invoked,
								blocked = bG.Stats.Blocked,
								errors = bG.Stats.Errors,
								lastChannel = bG.Stats.LastChannel,
								memoryMb = bG.ReadClientMemoryMb(),
							}
						end
						a7.Remotes = bG
					end
					do
						local bE = a7.Exec
						local bF = a7.EventBus
						local bG = a7.Silent
						local bH = a7.Maid
						local bI = a7.Remotes
						local bJ = {
							NamecallHooked = _F,
							OrigNamecall = nil,
							BlockedKicks = 0,
							KillbrickCache = a5.KillbrickTouch or {},
							TouchConnCache = {},
							LastCharBound = nil,
							LastHumState = "Unknown",
							PeakAngularVel = 0,
							LastToolActivatedAt = 0,
							LastActivatedToolName = "",
							ChatCommandEnabled = _F,
							ObserverMaid = bH.new(),
							CharMaid = bH.new(),
						}
						a5.KillbrickTouch = bJ.KillbrickCache
						local function bK(bL)
							if not bL or _tf(bL) ~= "Instance" or not bL:IsA("BasePart") then
								return _F
							end
							local bM = bL.Name:lower()
							if
								bM:find("kill", 1, _T)
								or bM:find("lava", 1, _T)
								or bM:find("void", 1, _T)
								or bM:find("hazard", 1, _T)
							then
								return _T
							end
							local bN = bL.Parent
							if bN and bN ~= workspace and bN:IsA("Model") then
								local bO = bN.Name:lower()
								if bO:find("kill", 1, _T) or bO:find("lava", 1, _T) or bO:find("hazard", 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bJ.StripPartTouch(bL)
							if not bK(bL) then
								return _F
							end
							if bJ.KillbrickCache[bL] == nil then
								bJ.KillbrickCache[bL] = bL.CanTouch
							end
							_pc(function()
								bL.CanTouch = _F
							end)
							if not bJ.TouchConnCache[bL] then
								local bM = {}
								if type(bE.getconnections) == "function" then
									local ok, bN = _pc(bE.getconnections, bL.Touched)
									if ok and type(bN) == "table" then
										for _, bO in _ip(bN) do
											if bO then
												_pc(function()
													if type(bO.Disable) == "function" then
														bO:Disable()
													elseif type(bO.Disconnect) == "function" then
														bO:Disconnect()
													end
												end)
												_tin(bM, bO)
											end
										end
									end
								end
								for _, bN in _ip(bL:GetChildren()) do
									if bN:IsA("TouchTransmitter") then
										_pc(bN.Destroy, bN)
									end
								end
								bJ.TouchConnCache[bL] = bM
							end
							return _T
						end
						function bJ.ApplyKillbrickGuard()
							if not workspace then
								a9("Killbricks", "Workspace unavailable", 2)
								return 0
							end
							local bL = 0
							for _, bM in _ip(workspace:GetDescendants()) do
								if bJ.StripPartTouch(bM) then
									bL += 1
								end
							end
							bF.Emit("KillbricksStripped", bL)
							return bL
						end
						function bJ.RestoreKillbricks()
							local bL = 0
							for bM, bN in _pr(bJ.KillbrickCache) do
								if bM and bM.Parent then
									_pc(function()
										bM.CanTouch = bN
									end)
									bL += 1
								end
							end
							for bM, bN in _pr(bJ.TouchConnCache) do
								if bM and bM.Parent and type(bN) == "table" then
									for _, bO in _ip(bN) do
										if bO and type(bO.Enable) == "function" then
											_pc(bO.Enable, bO)
										end
									end
								end
							end
							table.clear(bJ.KillbrickCache)
							table.clear(bJ.TouchConnCache)
							bF.Emit("KillbricksRestored", bL)
							return bL
						end
						function bJ.InstallNamecallHook()
							if bJ.NamecallHooked or a5.AntiKickHooked then
								bJ.NamecallHooked = _T
								return _T
							end
							if type(bE.hookmetamethod) ~= "function" then
								return _F
							end
							local bL = type(bE.newcclosure) == "function" and bE.newcclosure
								or function(fn)
									return fn
								end
							local ok, bM = _pc(function()
								local bN
								bN = bE.hookmetamethod(
									game,
									"__namecall",
									bL(function(self, ...)
										local bO = type(bE.getnamecallmethod) == "function" and bE.getnamecallmethod()
											or ""
										local bP = type(bO) == "string" and bO:lower() or ""
										if a3.AntiKick and self == bt and bP == "kick" then
											bJ.BlockedKicks += 1
											bI.Stats.Blocked += 1
											bF.Emit("KickBlocked", bJ.BlockedKicks)
											return nil
										end
										if bN then
											return bN(self, ...)
										end
										return nil
									end)
								)
								return bN
							end)
							if ok and type(bM) == "function" then
								bJ.OrigNamecall = bM
								bJ.NamecallHooked = _T
								a5.AntiKickHooked = _T
								return _T
							end
							return _F
						end
						function bJ.RestoreNamecallHook()
							if not bJ.NamecallHooked then
								return
							end
							if type(bJ.OrigNamecall) == "function" and type(bE.hookmetamethod) == "function" then
								_pc(function()
									bE.hookmetamethod(game, "__namecall", bJ.OrigNamecall)
								end)
							end
							bJ.NamecallHooked = _F
							a5.AntiKickHooked = _F
							bJ.OrigNamecall = nil
						end
						local function bL(bM)
							if not bM or _tf(bM) ~= "Instance" or not bM:IsA("Tool") then
								return
							end
							local bN = bM.Activated
							if bN and _tf(bN.Connect) == "function" then
								bJ.CharMaid:Give(bN:Connect(function()
									bJ.LastToolActivatedAt = os.clock()
									bJ.LastActivatedToolName = bM.Name
									bF.Emit("ToolActivated", bM.Name, bJ.LastToolActivatedAt)
								end))
							end
						end
						function bJ.BindCharacterObservers(bM)
							bJ.CharMaid:DoCleaning()
							if not bM or _tf(bM) ~= "Instance" then
								bJ.LastCharBound = nil
								return
							end
							bJ.LastCharBound = bM
							local bN = _tf(bM.FindFirstChildOfClass) == "function"
									and bM:FindFirstChildOfClass("Humanoid")
								or nil
							if bN then
								local bO = bN.StateChanged
								if bO and _tf(bO.Connect) == "function" then
									bJ.CharMaid:Give(bO:Connect(function(bP, bQ)
										bJ.LastHumState = _ts(bQ and bQ.Name or bQ or "Unknown")
										bF.Emit("HumanoidStateChanged", bJ.LastHumState)
									end))
								end
								local bP = bN.Died
								if bP and _tf(bP.Connect) == "function" then
									bJ.CharMaid:Give(bP:Connect(function()
										local bQ = bA(bM)
										if bQ then
											a3.LastDeathPos = bQ.Position
										end
										bF.Emit("LocalPlayerDied", a3.LastDeathPos)
									end))
								end
							end
							if _tf(bM.FindFirstChildOfClass) == "function" then
								local bO = bM:FindFirstChildOfClass("Tool")
								if bO then
									bL(bO)
								end
							end
							local bO = bM.ChildAdded
							if bO and _tf(bO.Connect) == "function" then
								bJ.CharMaid:Give(bO:Connect(function(bP)
									if bP and bP:IsA("Tool") then
										bL(bP)
									end
								end))
							end
							bF.Emit("CharacterBound", bM)
						end
						function bJ.BindPlayerChatted(bM)
							if not bM or _tf(bM) ~= "Instance" then
								return
							end
							local bN = bM.Chatted
							if not bN or _tf(bN.Connect) ~= "function" then
								return
							end
							bJ.ObserverMaid:Give(
								bN:Connect(function(bO)
									if S.Unloaded then
										return
									end
									local bP = _ts(bO or "")
									bF.Emit("PlayerChatted", bM, bP)
									if bM == bt and bJ.ChatCommandEnabled then
										local bQ = bP:lower():match("^%s*(.-)%s*$")
										if bQ == ".retreat" then
											bF.Emit("CommandRetreat")
										elseif bQ == ".status" then
											local bR = bI.ReadClientMemoryMb()
											a9(
												"Clover RPG Status",
												_sf(
													"State: %s | Remotes: %d | Mem: %.1f MB",
													bJ.LastHumState,
													bI.Stats.Dispatched,
													bR
												),
												4
											)
										end
									end
								end),
								"chat_" .. _ts(bM.UserId or bM.Name)
							)
						end
						function bJ.SampleAngularVelocity()
							local bM = bA()
							if not bM then
								return 0
							end
							local bN = bM.AssemblyAngularVelocity
							if bN == nil then
								return 0
							end
							local bO = bN.Magnitude or 0
							if bO > bJ.PeakAngularVel then
								bJ.PeakAngularVel = bO
							end
							return bO
						end
						function bJ.InitObservers()
							bJ.ObserverMaid:DoCleaning()
							if bt then
								if bt.Character then
									bJ.BindCharacterObservers(bt.Character)
								end
								local bM = bt.CharacterAdded
								if bM and _tf(bM.Connect) == "function" then
									bJ.ObserverMaid:Give(
										bM:Connect(function(bN)
											bJ.BindCharacterObservers(bN)
										end),
										"local_char_added"
									)
								end
							end
							if bi and type(bi.GetPlayers) == "function" then
								for _, bM in _ip(bi:GetPlayers()) do
									bJ.BindPlayerChatted(bM)
								end
								local bM = bi.PlayerAdded
								if bM and _tf(bM.Connect) == "function" then
									bJ.ObserverMaid:Give(
										bM:Connect(function(bN)
											bJ.BindPlayerChatted(bN)
										end),
										"player_added_chat"
									)
								end
								local bN = bi.PlayerRemoving
								if bN and _tf(bN.Connect) == "function" then
									bJ.ObserverMaid:Give(
										bN:Connect(function(bO)
											if bO then
												bJ.ObserverMaid:Drop("chat_" .. _ts(bO.UserId or bO.Name))
											end
										end),
										"player_removing_chat"
									)
								end
							end
						end
						function bJ.Cleanup()
							bJ.CharMaid:DoCleaning()
							bJ.ObserverMaid:DoCleaning()
							bJ.RestoreNamecallHook()
							if a3.CRNoKillbricks or ba("CRKillbrickHook", _F) then
								bJ.RestoreKillbricks()
							end
						end
						bJ.InitObservers()
						a7.Hooks = bJ
					end
					do
						local bE = {
							MobFolders = { "FightableNPCS", "Mobs", "Entities", "Enemies", "Alive" },
							FxIgnoreFolders = { "Effects", "Projectiles", "Particles", "VFX", "ClientEffects", "Debris" },
						}
						function bE.GetRoot(bF)
							if not bF or _tf(bF) ~= "Instance" then
								return nil
							end
							if bF:IsA("BasePart") then
								return bF
							end
							if bF:IsA("Model") and _tf(bF.FindFirstChild) == "function" then
								return bF:FindFirstChild("HumanoidRootPart")
									or bF.PrimaryPart
									or bF:FindFirstChild("Torso")
									or bF:FindFirstChild("UpperTorso")
							end
							return nil
						end
						function bE.GetHumanoid(bF)
							if not bF or _tf(bF) ~= "Instance" or _tf(bF.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return bF:FindFirstChildOfClass("Humanoid")
						end
						function bE.GetAnimator(bF)
							local bG = bE.GetHumanoid(bF)
							if not bG or _tf(bG.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return bG:FindFirstChildOfClass("Animator")
						end
						function bE.IsAliveModel(bF)
							local bG = bE.GetHumanoid(bF)
							local bH = bE.GetRoot(bF)
							return bG ~= nil and bH ~= nil and bG.Health > 0
						end
						function bE.GetPosOf(bF)
							if not bF or _tf(bF) ~= "Instance" then
								return nil
							end
							if bF:IsA("BasePart") then
								return bF.Position
							end
							if bF:IsA("Attachment") then
								return bF.WorldPosition
							end
							if bF:IsA("Model") then
								local r = bE.GetRoot(bF)
								if r then
									return r.Position
								end
								local bp = bF:FindFirstChildWhichIsA("BasePart", _T)
								return bp and bp.Position or nil
							end
							return nil
						end
						function bE.GetEnemyPlayers(bF)
							local bG = {}
							if not bi or type(bi.GetPlayers) ~= "function" then
								return bG
							end
							for _, bH in _ip(bi:GetPlayers()) do
								if (bF or bH ~= bt) and bH.Character then
									if bE.IsAliveModel(bH.Character) then
										_tin(
											bG,
											{
												player = bH,
												model = bH.Character,
												hum = bE.GetHumanoid(bH.Character),
												root = bE.GetRoot(bH.Character),
												isPlayer = _T,
											}
										)
									end
								end
							end
							return bG
						end
						function bE.GetMobs(bF)
							local bG = {}
							if not workspace then
								return bG
							end
							local bH = bz()
							local bI = bA(bH)
							local bJ = {}
							local bK = {}
							if _tf(workspace.FindFirstChild) == "function" then
								for _, bL in _ip(bE.MobFolders) do
									local bM = workspace:FindFirstChild(bL)
									if bM then
										_tin(bK, bM)
									end
								end
							end
							_tin(bK, workspace)
							for _, bL in _ip(bK) do
								for _, bM in _ip(bL:GetChildren()) do
									if bM:IsA("Model") and not bJ[bM] and bM ~= bH then
										local bN = bi and bi:GetPlayerFromCharacter(bM)
										if not bN then
											local bO = bE.GetHumanoid(bM)
											local bP = bE.GetRoot(bM)
											if bO and bP and bO.Health > 0 then
												local bQ = bI and (bP.Position - bI.Position).Magnitude or 0
												if not bF or bQ <= bF then
													bJ[bM] = _T
													_tin(
														bG,
														{
															model = bM,
															hum = bO,
															root = bP,
															dist = bQ,
															isPlayer = _F,
															isBoss = bM:GetAttribute("Boss") == _T,
														}
													)
												end
											end
										end
									end
								end
							end
							table.sort(bG, function(a, b)
								return a.dist < b.dist
							end)
							return bG
						end
						local bF = {
							ChosenPlayer = "",
							CheckLookingAtUs = _T,
							CheckLookingAtTarget = _F,
							IgnorePlayers = _F,
							ParryMobs = _T,
							MaxRange = 22,
							SameTeamCheck = _F,
						}
						function bF.SetChosenPlayer(bG)
							bF.ChosenPlayer = _ts(bG or ""):match("^%s*(.-)%s*$") or ""
						end
						function bF.GetChosenPlayer()
							return bF.ChosenPlayer
						end
						function bF.SetCheckLookingAtUs(bG)
							bF.CheckLookingAtUs = bG and _T or _F
						end
						function bF.SetCheckLookingAtTarget(bG)
							bF.CheckLookingAtTarget = bG and _T or _F
						end
						function bF.GetPlayerList()
							local bG = {}
							if not bi or type(bi.GetPlayers) ~= "function" then
								return bG
							end
							for _, bH in _ip(bi:GetPlayers()) do
								if bH ~= bt then
									_tin(bG, bH.Name)
								end
							end
							table.sort(bG)
							return bG
						end
						function bF.IsSameTeam(bG)
							if not bt or not bG then
								return _F
							end
							if bt.Team ~= nil and bG.Team ~= nil and bt.Team == bG.Team then
								return _T
							end
							local bH = bt:GetAttribute("Faction")
							local bI = bG:GetAttribute("Faction")
							if bH ~= nil and bI ~= nil and bH == bI then
								return _T
							end
							return _F
						end
						function bF.IsLookingAt(bG, bH, bI)
							if not bG or not bH then
								return _F
							end
							local bJ = bH.Position - bG.Position
							if bJ.Magnitude < 0.01 then
								return _T
							end
							local bK = bG.CFrame.LookVector
							return bK:Dot(bJ.Unit) >= (bI or 0.2)
						end
						function bF.ShouldProcess(bG, bH)
							if not bG or not bG.model or not bG.root or not bG.hum or bG.hum.Health <= 0 then
								return _F
							end
							local bI = bA()
							if not bI then
								return _F
							end
							local bJ = bH or bF.MaxRange or 22
							local bK = (bG.root.Position - bI.Position).Magnitude
							if bK > bJ then
								return _F
							end
							if bG.isPlayer then
								if bF.IgnorePlayers then
									return _F
								end
								if bF.SameTeamCheck and bF.IsSameTeam(bG.player) then
									return _F
								end
								if #bF.ChosenPlayer > 0 and bG.player then
									local bL = bF.ChosenPlayer:lower()
									if not bG.player.Name:lower():find(bL, 1, _T) then
										return _F
									end
								end
							elseif not bF.ParryMobs then
								return _F
							end
							if bF.CheckLookingAtUs and not bF.IsLookingAt(bG.root, bI, 0.15) then
								return _F
							end
							if bF.CheckLookingAtTarget and not bF.IsLookingAt(bI, bG.root, 0.15) then
								return _F
							end
							return _T
						end
						local bG = { LastFilterRefresh = 0, Params = nil }
						local function bH()
							if bG.Params then
								return bG.Params
							end
							local ok, rp = _pc(function()
								local p = _RP.new()
								p.FilterType = Enum.RaycastFilterType.Exclude
								p.IgnoreWater = _T
								return p
							end)
							if ok and rp then
								bG.Params = rp
							end
							return bG.Params
						end
						function bG.RaycastFiltered(bI, bJ, bK)
							if not workspace or type(workspace.Raycast) ~= "function" then
								return nil
							end
							local rp = bH()
							if not rp then
								return nil
							end
							local bL = os.clock()
							if (bL - bG.LastFilterRefresh) > 1 or bK ~= nil then
								bG.LastFilterRefresh = bL
								local bM = {}
								local bN = bz()
								if bN then
									_tin(bM, bN)
								end
								if _tf(workspace.FindFirstChild) == "function" then
									for _, bO in _ip(bE.FxIgnoreFolders) do
										local f = workspace:FindFirstChild(bO)
										if f then
											_tin(bM, f)
										end
									end
								end
								if type(bK) == "table" then
									for _, bO in _ip(bK) do
										_tin(bM, bO)
									end
								elseif _tf(bK) == "Instance" then
									_tin(bM, bK)
								end
								rp.FilterDescendantsInstances = bM
							end
							local ok, bM = _pc(workspace.Raycast, workspace, bI, bJ, rp)
							if ok then
								return bM
							end
							return nil
						end
						function bG.IsPartVisible(bI, bJ)
							local bK = bC()
							if not bK or not bI then
								return _T
							end
							local bL = bK.CFrame.Position
							local bM = bI.Position - bL
							local bN = bG.RaycastFiltered(bL, bM, bJ)
							if not bN then
								return _T
							end
							if bJ and bN.Instance and bN.Instance:IsDescendantOf(bJ) then
								return _T
							end
							return _F
						end
						local bI = { Enabled = _T, DefaultLead = 0.12 }
						function bI.GetPingSeconds()
							if not br then
								return 0.05
							end
							local ok, bJ = _pc(function()
								local bK = br:FindFirstChild("Network")
								local bL = bK and bK:FindFirstChild("ServerStatsItem")
								local bM = bL and bL:FindFirstChild("Data Ping")
								if bM and type(bM.GetValue) == "function" then
									return _mc(bM:GetValue() / 1000, 0, 0.5)
								end
								return 0.05
							end)
							if ok and type(bJ) == "number" then
								return bJ
							end
							return 0.05
						end
						function bI.PredictPosition(bJ, bK)
							if not bJ then
								return _V3.zero
							end
							local bL = bJ.Position
							if not bI.Enabled then
								return bL
							end
							local bM = bJ.AssemblyLinearVelocity or _V3.zero
							local bN = _tn(bK) or bI.DefaultLead or 0.12
							local bO = bI.GetPingSeconds()
							return bL + bM * (bN + bO * 0.5)
						end
						function bI.GetRollOnFeintDirection(bJ, bK)
							if not bJ or not bK then
								return "Back"
							end
							local bL = bK.Position - bJ.Position
							if bL.Magnitude < 0.01 then
								return "Back"
							end
							local bM = bK.CFrame.RightVector
							local bN = bM:Dot(bL.Unit)
							if _ma(bN) > 0.45 then
								return bN > 0 and "Right" or "Left"
							end
							return "Back"
						end
						a7.Entities = bE
						a7.TargetFilter = bF
						a7.Visibility = bG
						a7.Prediction = bI
					end
					do
						local bE = a7.Exec
						local bF = a7.EventBus
						local bG = a7.Silent
						local bH = a7.Remotes
						local bI = {
							LastParryTime = 0,
							LastRollTime = 0,
							LastJumpDashTime = 0,
							ParryCooldown = 0.25,
							RollCooldown = 0.4,
							HoldBlockActive = _F,
						}
						local function bJ(bK, bL)
							if not bq then
								return _F
							end
							local kc = Enum.KeyCode[_ts(bK or "F")] or Enum.KeyCode.F
							local ok = _pc(bq.SendKeyEvent, bq, bL, kc, _F, game)
							return ok
						end
						function bI.TapKey(bK, bL)
							local bM = _mc(_tn(bL) or 0.06, 0.01, 0.6)
							bJ(bK, _T)
							_tkd(bM, function()
								bJ(bK, _F)
							end)
						end
						function bI.Parry(bK)
							local bL = os.clock()
							if (bL - bI.LastParryTime) < bI.ParryCooldown then
								return _F
							end
							bI.LastParryTime = bL
							local bM = _ts(ba("AutoParryInput", a3.AutoParryInput or "F"))
							local bN = _mc(_tn(bK) or 0.08, 0.02, 0.5)
							bI.TapKey(bM, bN)
							bH.SendBlock(_T)
							_tkd(bN, function()
								if not bI.HoldBlockActive then
									bH.SendBlock(_F)
								end
							end)
							bF.Emit("ActionParry", bM, bN)
							return _T
						end
						function bI.RepeatParry(bK, bL, bM)
							local n = _mc(_mf(_tn(bK) or 2), 1, 5)
							local bN = _mc(_tn(bL) or 0.12, 0.04, 0.5)
							bG.Print("[ActionManager] RepeatParry:", n, bN, bM)
							_tks(function()
								local bO = 0
								local bP = n
								while bO < bP and not S.Unloaded do
									bO += 1
									bI.LastParryTime = 0
									bI.Parry(bM)
									if bO < bP then
										_tkw(bN)
									end
								end
							end)
						end
						function bI.Roll(bK)
							local bL = os.clock()
							if (bL - bI.LastRollTime) < bI.RollCooldown then
								return _F
							end
							bI.LastRollTime = bL
							bI.TapKey("Q", 0.05)
							bH.SendRoll(bK or "Back")
							bF.Emit("ActionRoll", bK or "Back")
							return _T
						end
						function bI.Feint()
							bI.TapKey("LeftControl", 0.04)
							bH.FireClover("Combat", "Feint")
							bF.Emit("ActionFeint")
							return _T
						end
						function bI.JumpDash(bK)
							local bL = os.clock()
							if (bL - bI.LastJumpDashTime) < 0.45 then
								return _F
							end
							bI.LastJumpDashTime = bL
							bG.Print("[ActionManager] JumpDash called")
							_tks(function()
								bJ("Space", _T)
								_tkw(0.08)
								bJ("Space", _F)
								_tkw(0.08)
								bI.Roll(bK or "Back")
							end)
							return _T
						end
						function bI.SetHoldBlock(bK)
							bI.HoldBlockActive = bK and _T or _F
							bH.SendBlock(bI.HoldBlockActive)
							bJ(_ts(ba("AutoParryInput", a3.AutoParryInput or "F")), bI.HoldBlockActive)
						end
						local bK = {
							ConfigPath = "KatalystHub/AutoParryBuilder/ap_config.json",
							Entries = {
								["1001"] = {
									AnimId = "1001",
									Name = "MeleeSlash1",
									StartSec = 0.14,
									Hold = 0.16,
									Action = "Parry",
									IsEffect = _F,
								},
								["1002"] = {
									AnimId = "1002",
									Name = "HeavyStrike",
									StartSec = 0.28,
									Hold = 0.22,
									Action = "Parry",
									IsEffect = _F,
								},
								["1003"] = {
									AnimId = "1003",
									Name = "MagicBurst",
									StartSec = 0.22,
									Hold = 0.20,
									Action = "Roll",
									IsEffect = _T,
								},
								["1004"] = {
									AnimId = "1004",
									Name = "BaelClaw",
									StartSec = 0.25,
									Hold = 0.24,
									Action = "Parry",
									IsEffect = _F,
								},
							},
							SetsFolder = "KatalystHub/AutoParryBuilder/timings",
						}
						function bK.NormalizeId(bL)
							local s = _ts(bL or "")
							local bM = s:match("(%d+)")
							return bM or s
						end
						function bK.Get(bL)
							local bM = bK.NormalizeId(bL)
							return bK.Entries[bM]
						end
						function bK.Upsert(bL)
							if type(bL) ~= "table" then
								return nil
							end
							local bM = bK.NormalizeId(bL.AnimId or bL._id or bL.Name)
							if #bM == 0 then
								return nil
							end
							local bN = {
								AnimId = bM,
								Name = _ts(bL.Name or bL.ResolvedName or ("Anim_" .. bM)),
								StartSec = _tn(bL.StartSec) or 0.16,
								Hold = _tn(bL.Hold) or 0.18,
								Action = _ts(bL.Action or "Parry"),
								Hitbox = bL.Hitbox,
								IsEffect = bL.IsEffect == _T,
								IsNew = bL.IsNew == _T,
							}
							bK.Entries[bM] = bN
							return bN
						end
						function bK.LoadConfig()
							local bL = bE.SafeReadFile(bK.ConfigPath)
							if not bL or not bn then
								return 0
							end
							local ok, bM = _pc(bn.JSONDecode, bn, bL)
							if not ok or type(bM) ~= "table" then
								return 0
							end
							local bN = 0
							for _, bO in _pr(bM) do
								if type(bO) == "table" and bK.Upsert(bO) then
									bN += 1
								end
							end
							return bN
						end
						function bK.SaveConfig()
							if not bn then
								return _F
							end
							local ok, bL = _pc(bn.JSONEncode, bn, bK.Entries)
							if not ok or type(bL) ~= "string" then
								return _F
							end
							return bE.SafeWriteFile(bK.ConfigPath, bL)
						end
						function bK.SaveSet(bL)
							if not bn then
								return _F
							end
							local bM = _ts(bL or "clover_default"):gsub("[^%w_%-]", "_")
							local bN = bK.SetsFolder .. "/" .. bM .. ".json"
							local ok, bO = _pc(bn.JSONEncode, bn, bK.Entries)
							if not ok then
								return _F
							end
							return bE.SafeWriteFile(bN, bO)
						end
						function bK.ExportLuaModule()
							local bL = { "-- Exported Clover RPG AutoParry Timings", "return {" }
							for bM, e in _pr(bK.Entries) do
								_tin(
									bL,
									_sf(
										'\t["%s"] = { Name = %q, StartSec = %.3f, Hold = %.3f, Action = %q },',
										bM,
										e.Name,
										e.StartSec,
										e.Hold,
										e.Action
									)
								)
							end
							_tin(bL, "}")
							return _tcc(bL, "\n")
						end
						bK.LoadConfig()
						local bL = {
							Hitboxes = {},
							FolderPath = "KatalystHub/AutoParryBuilder/hitboxes",
							ActiveVisuals = {},
							ShowEnemyHitboxes = _F,
							Transparency = 0.65,
						}
						function bL.CreateHitbox(bM, bN, bO, bP, bQ, bR)
							local id = bK.NormalizeId(bM)
							if #id == 0 then
								return nil
							end
							local bS = _tf(bO) == "Vector3" and bO or _vn(0, 0, -3.2)
							local sz = _tf(bP) == "Vector3" and bP or _vn(6.5, 6.5, 6.5)
							local bT = {
								AnimId = id,
								Name = _ts(bN or "Hitbox"),
								Offset = bS,
								Size = sz,
								StartTime = _tn(bQ) or 0.2,
								Duration = _tn(bR) or 0.4,
							}
							bL.Hitboxes[id] = bT
							return bT
						end
						function bL.RemoveHitbox(bM)
							local id = bK.NormalizeId(bM)
							bL.Hitboxes[id] = nil
						end
						function bL.GetHitboxes()
							return bL.Hitboxes
						end
						function bL.SaveHitboxes(bM)
							if not bn then
								return _F, 0
							end
							local bN = {}
							local bO = 0
							for id, hb in _pr(bL.Hitboxes) do
								bO += 1
								bN[id] = {
									AnimId = hb.AnimId,
									Name = hb.Name,
									Offset = { hb.Offset.X, hb.Offset.Y, hb.Offset.Z },
									Size = { hb.Size.X, hb.Size.Y, hb.Size.Z },
									StartTime = hb.StartTime,
									Duration = hb.Duration,
								}
							end
							local bP = _ts(bM or "default"):gsub("[^%w_%-]", "_")
							local ok, bQ = _pc(bn.JSONEncode, bn, bN)
							if not ok then
								return _F, 0
							end
							return bE.SafeWriteFile(bL.FolderPath .. "/" .. bP .. ".json", bQ), bO
						end
						function bL.LoadHitboxes(bM)
							local bN = _ts(bM or "default"):gsub("[^%w_%-]", "_")
							local bO = bE.SafeReadFile(bL.FolderPath .. "/" .. bN .. ".json")
							if not bO or not bn then
								return 0
							end
							local ok, bP = _pc(bn.JSONDecode, bn, bO)
							if not ok or type(bP) ~= "table" then
								return 0
							end
							local bQ = 0
							for id, bR in _pr(bP) do
								if type(bR) == "table" then
									local o = bR.Offset or { 0, 0, -3.2 }
									local s = bR.Size or { 6.5, 6.5, 6.5 }
									bL.CreateHitbox(
										id,
										bR.Name,
										_vn(o[1] or 0, o[2] or 0, o[3] or -3.2),
										_vn(s[1] or 6.5, s[2] or 6.5, s[3] or 6.5),
										bR.StartTime,
										bR.Duration
									)
									bQ += 1
								end
							end
							return bQ
						end
						function bL.ExportForAutoParry()
							local bM = { "-- Clover RPG AutoParry Hitboxes", "return {" }
							for id, hb in _pr(bL.Hitboxes) do
								_tin(
									bM,
									_sf(
										'\t["%s"] = { Name = %q, Offset = Vector3.new(%.2f, %.2f, %.2f), Size = Vector3.new(%.2f, %.2f, %.2f), StartTime = %.2f, Duration = %.2f },',
										id,
										hb.Name,
										hb.Offset.X,
										hb.Offset.Y,
										hb.Offset.Z,
										hb.Size.X,
										hb.Size.Y,
										hb.Size.Z,
										hb.StartTime,
										hb.Duration
									)
								)
							end
							_tin(bM, "}")
							return _tcc(bM, "\n")
						end
						function bL.SpawnPreviewBox(bM, bN)
							local bO = bM
								and _tf(bM.FindFirstChild) == "function"
								and bM:FindFirstChild("HumanoidRootPart")
							if not bO or not workspace then
								return nil
							end
							local cf = bO.CFrame * _cf(bN.Offset or _vn(0, 0, -3.2))
							local bP = bN.Enabled and _cr(255, 65, 65) or _cr(128, 128, 128)
							local ok, bQ = _pc(function()
								local p = _iw("Part")
								p.Name = "KH_HitboxPreview"
								p.Anchored = _T
								p.CanCollide = _F
								p.CanQuery = _F
								p.CanTouch = _F
								p.Material = Enum.Material.ForceField
								p.Color = bP
								p.Transparency = _mc(bL.Transparency or 0.65, 0.1, 0.95)
								p.Size = bN.Size or _vn(6.5, 6.5, 6.5)
								p.CFrame = cf
								p.Parent = workspace
								return p
							end)
							if not ok or not bQ then
								return nil
							end
							_tin(bL.ActiveVisuals, bQ)
							local bR = _mc(_tn(bN.Duration) or 0.45, 0.1, 3)
							_tkd(bR, function()
								if bQ and bQ.Parent then
									_pc(bQ.Destroy, bQ)
								end
							end)
							return bQ
						end
						function bL.CreateTestHitbox()
							local bM = bz()
							if not bM then
								a9("Hitbox", "Spawn your character first", 2)
								return _F
							end
							bL.SpawnPreviewBox(
								bM,
								{ Offset = _vn(0, 0, -3.2), Size = _vn(6.5, 6.5, 6.5), Duration = 1.0, Enabled = _T }
							)
							return _T
						end
						function bL.Cleanup()
							for _, bM in _ip(bL.ActiveVisuals) do
								if bM and bM.Parent then
									_pc(bM.Destroy, bM)
								end
							end
							table.clear(bL.ActiveVisuals)
						end
						a7.ActionManager = bI
						a7.TimingDB = bK
						a7.HitboxCreator = bL
					end
					do
						local bE = a7.EventBus
						local bF = a7.Silent
						local bG = a7.Maid
						local bH = a7.Entities
						local bI = a7.TargetFilter
						local bJ = a7.Prediction
						local bK = a7.ActionManager
						local bL = a7.TimingDB
						local bM = a7.HitboxCreator
						local bN = a7.Exec
						local bO = {
							Enabled = _F,
							MaxRange = 50,
							Logs = {},
							MaxLogs = 60,
							Maid = bG.new(),
							FolderNames = { "Effects", "Projectiles", "Particles", "VFX", "ClientEffects" },
						}
						local function bP(bQ)
							if not bO.Enabled or not bQ or _tf(bQ) ~= "Instance" then
								return
							end
							local bR = bQ.Name
							if not (bR:sub(-2) == "FX" or bQ:IsA("ParticleEmitter") or bQ:IsA("Trail")) then
								return
							end
							local bS = bA()
							local bT = bH.GetPosOf(bQ)
							if not bS or not bT then
								return
							end
							local bU = (bT - bS.Position).Magnitude
							if bU <= bO.MaxRange then
								local bV = bQ.Parent and bQ.Parent.Name or "Workspace"
								local bW = _sf(
									"[EffectLogger] %s | %s (%s) in %s | %d st away",
									os.date("%H:%M:%S"),
									bR,
									bQ.ClassName,
									bV,
									_mf(bU)
								)
								bF.Print(bW)
								_tin(
									bO.Logs,
									1,
									{ t = os.clock(), name = bR, class = bQ.ClassName, dist = bU, parent = bV }
								)
								if #bO.Logs > bO.MaxLogs then
									_trm(bO.Logs)
								end
								bE.Emit("EffectLogged", bR, bU, bV)
							end
						end
						function bO.ScanWorkspace()
							if not workspace then
								return 0
							end
							local bQ = 0
							for _, bR in _ip(bO.FolderNames) do
								local bS = workspace:FindFirstChild(bR)
								if bS then
									for _, bT in _ip(bS:GetDescendants()) do
										if bT.Name:sub(-2) == "FX" then
											bQ += 1
										end
									end
								end
							end
							bF.Print(_sf("[Builder] FX scan complete. Found %d matches.", bQ))
							return bQ
						end
						function bO.SetEnabled(bQ)
							bO.Enabled = bQ and _T or _F
							bO.Maid:DoCleaning()
							if not bO.Enabled or not workspace then
								return
							end
							for _, bR in _ip(bO.FolderNames) do
								local f = workspace:FindFirstChild(bR)
								if f and f.DescendantAdded then
									bO.Maid:Give(f.DescendantAdded:Connect(bP))
								end
							end
							if workspace.ChildAdded then
								bO.Maid:Give(workspace.ChildAdded:Connect(bP))
							end
							if workspace.DescendantAdded then
								bO.Maid:Give(workspace.DescendantAdded:Connect(bP))
							end
							bF.Print("[EffectLogger] Started logging effects within", bO.MaxRange, "studs")
						end
						local bQ = { Active = {}, MaxDetectDist = 65, MinSpeed = 28, Maid = bG.new() }
						function bQ.InspectCandidate(bR)
							if not bR or _tf(bR) ~= "Instance" then
								return
							end
							local bS = bR:IsA("BasePart") and bR
								or (bR:IsA("Model") and (bR.PrimaryPart or bR:FindFirstChildWhichIsA("BasePart", _T)))
							if not bS then
								return
							end
							local bT = bz()
							if bT and bS:IsDescendantOf(bT) then
								return
							end
							local bU = bR.Name:lower()
							if
								bU:find("proj", 1, _T)
								or bU:find("bolt", 1, _T)
								or bU:find("slash", 1, _T)
								or bU:find("beam", 1, _T)
								or bU:find("orb", 1, _T)
								or bU:find("arrow", 1, _T)
							then
								bQ.Active[bS] = { inst = bR, part = bS, addedAt = os.clock() }
							end
						end
						function bQ.PollIncoming()
							local bR = bA()
							if not bR then
								return nil
							end
							local bS = os.clock()
							for bT, bU in _pr(bQ.Active) do
								if not bT or not bT.Parent or (bS - bU.addedAt) > 6 then
									bQ.Active[bT] = nil
								else
									local bV = bT.AssemblyLinearVelocity or _V3.zero
									local bW = bV.Magnitude
									local bX = bR.Position - bT.Position
									local bY = bX.Magnitude
									if bY <= bQ.MaxDetectDist and bW >= bQ.MinSpeed and bY > 0.05 then
										local bZ = bV.Unit:Dot(bX.Unit)
										if bZ >= 0.72 then
											local b0 = bY / _mx(bW, 1)
											if b0 <= 0.35 then
												bQ.Active[bT] = nil
												return { part = bT, dist = bY, eta = b0, speed = bW }
											end
										end
									end
								end
							end
							return nil
						end
						function bQ.Init()
							bQ.Maid:DoCleaning()
							if not workspace then
								return
							end
							for _, bR in _ip({ "Projectiles", "Effects", "ClientEffects" }) do
								local bS = workspace:FindFirstChild(bR)
								if bS and bS.ChildAdded then
									bQ.Maid:Give(bS.ChildAdded:Connect(bQ.InspectCandidate))
								end
							end
						end
						local bR = { Enabled = _F, Captured = {}, MaxCaptured = 50, LastAnimByModel = {} }
						function bR.Record(bS, bT, bU)
							local id = bL.NormalizeId(bT)
							if #id == 0 then
								return
							end
							local bV = os.clock()
							if bR.LastAnimByModel[bS] == id then
								return
							end
							bR.LastAnimByModel[bS] = id
							_tin(
								bR.Captured,
								1,
								{ t = bV, model = bS and bS.Name or "Unknown", animId = id, name = _ts(
									bU or ("Anim_" .. id)
								) }
							)
							if #bR.Captured > bR.MaxCaptured then
								_trm(bR.Captured)
							end
							bE.Emit("AnimationCaptured", id, bS and bS.Name or "Unknown")
						end
						function bR.GetCapturedList()
							return table.clone(bR.Captured)
						end
						local bS = { SessionEntries = {} }
						function bS.ResolveAnimName(bT, bU)
							local bV = bL.Get(bT)
							if bV and bV.Name then
								return bV.Name
							end
							return _ts(bU or ("Anim_" .. bL.NormalizeId(bT)))
						end
						function bS.AddEntry(bT)
							local bU = bL.Upsert(bT)
							if bU then
								bS.SessionEntries[bU.AnimId] = bU
							end
							return bU
						end
						function bS.SaveAll()
							local ok = bL.SaveConfig()
							local bT, bU = bM.SaveHitboxes("default")
							return ok or bT, bU
						end
						local bT = {
							LastPollAt = 0,
							PollInterval = 0.05,
							LastEnemyAnimSeen = {},
							ParriedTrackKeys = {},
							LastOwnershipCheck = 0,
							ActiveVisualizerMaid = bG.new(),
							LastStatus = "Idle",
						}
						local function bU(bV)
							if not bV then
								return ""
							end
							local bW = bV.Animation
							local id = bW and bW.AnimationId or ""
							return bL.NormalizeId(id)
						end
						function bT.EvaluateEntity(bV, bW, bX)
							if not bI.ShouldProcess(bV, bX) then
								return _F
							end
							local bY = bH.GetAnimator(bV.model)
							if not bY then
								return _F
							end
							local bZ = bY:GetPlayingAnimationTracks()
							local b0 = bV.model:GetAttribute("Attacking") == _T or (#bZ > 0)
							if not b0 then
								return _F
							end
							local b1 = os.clock()
							local b2 = bZ[1]
							local b3 = bU(b2)
							if bR.Enabled and #b3 > 0 then
								bR.Record(bV.model, b3, b2 and b2.Name)
							end
							local b4 = _ts(bV.model) .. ":" .. (#b3 > 0 and b3 or "melee")
							local b5 = bT.ParriedTrackKeys[b4] or 0
							if (b1 - b5) < 0.35 then
								return _F
							end
							local b6 = (#b3 > 0) and bL.Get(b3) or nil
							local b7 = bV.model:GetAttribute("Feinting") == _T or bV.model:GetAttribute("Feint") == _T
							if b7 and ba("CRParryRollOnFeint", _F) then
								local b8 = bJ.GetRollOnFeintDirection(bV.root, bW)
								bT.ParriedTrackKeys[b4] = b1
								bT.LastStatus = "Roll Feint (" .. b8 .. ")"
								return bK.Roll(b8)
							end
							local b8 = b6 and b6.Hold or 0.12
							local b9 = b6 and b6.StartSec or 0
							local b_ = _tn(ba("CRParryRepeatDelay", 0)) or 0
							if b_ > 0 then
								b9 += (b_ * 0.016)
							end
							bT.ParriedTrackKeys[b4] = b1
							if b6 and b6.Action == "Roll" then
								local ca = bJ.GetRollOnFeintDirection(bV.root, bW)
								bT.LastStatus = "Roll (" .. b6.Name .. ")"
								return bK.Roll(ca)
							end
							if b9 > 0.02 and b9 < 0.6 then
								_tkd(b9, function()
									if ba("AutoParryEnabled", a3.AutoParryEnabled) and not S.Unloaded then
										bK.Parry(b8)
									end
								end)
							else
								bK.Parry(b8)
							end
							if bM.ShowEnemyHitboxes then
								bM.SpawnPreviewBox(
									bV.model,
									{ Offset = _vn(0, 0, -3.2), Size = _vn(6.5, 6.5, 6.5), Duration = 0.35, Enabled = _T }
								)
							end
							bT.LastStatus = "Parried " .. _ts(bV.model.Name)
							return _T
						end
						function bT.StepOwnership()
							if not ba("CRShowOwnership", a3.CRShowOwnership) then
								return
							end
							local bV = os.clock()
							if (bV - bT.LastOwnershipCheck) < 0.5 then
								return
							end
							bT.LastOwnershipCheck = bV
							local bW = bA()
							if not bW then
								return
							end
							local bX = _tn(ba("CROwnershipRange", 60)) or 60
							local bY = bN.resolveGlobal and nil or a8("isnetworkowner")
							if type(bY) ~= "function" then
								return
							end
							local bZ = 0
							for _, b0 in _ip(bH.GetMobs(bX)) do
								local ok, b1 = _pc(bY, b0.root)
								if ok and b1 then
									bZ += 1
								end
							end
							bE.Emit("OwnershipSample", bZ)
						end
						function bT.Step(bV)
							if S.Unloaded then
								return
							end
							bT.StepOwnership()
							if not ba("AutoParryEnabled", a3.AutoParryEnabled) then
								return
							end
							local bW = os.clock()
							if (bW - bT.LastPollAt) < bT.PollInterval then
								return
							end
							bT.LastPollAt = bW
							local bX = bA()
							if not bX then
								return
							end
							bI.IgnorePlayers = ba("CRParryIgnorePlayers", _F)
							bI.ParryMobs = ba("CRParryMobs", _T)
							bI.CheckLookingAtUs = ba("CRParryLookingAtUs", _T)
							bI.SetChosenPlayer(ba("CRParryTargetPlayer", ""))
							local bY = bQ.PollIncoming()
							if bY then
								bK.Parry(0.14)
								bT.LastStatus = "Parried Projectile"
								return
							end
							local bZ = _tn(ba("AutoParryRange", a3.AutoParryRange or 18)) or 18
							if not bI.IgnorePlayers then
								for _, b0 in _ip(bH.GetEnemyPlayers(_F)) do
									if bT.EvaluateEntity(b0, bX, bZ) then
										return
									end
								end
							end
							if bI.ParryMobs then
								for _, b0 in _ip(bH.GetMobs(bZ)) do
									if bT.EvaluateEntity(b0, bX, bZ) then
										return
									end
								end
							end
						end
						function bT.Cleanup()
							bO.SetEnabled(_F)
							bQ.Maid:DoCleaning()
							bT.ActiveVisualizerMaid:DoCleaning()
							bM.Cleanup()
							if bK.HoldBlockActive then
								bK.SetHoldBlock(_F)
							end
							table.clear(bT.ParriedTrackKeys)
						end
						bQ.Init()
						a7.EffectLogger = bO
						a7.ProjectileTracker = bQ
						a7.AnimationLogger = bR
						a7.Builder = bS
						a7.AutoParry = bT
					end
					do
						local bE = a7.Exec
						local bF = a7.EventBus
						local bG = a7.Remotes
						local bH = a7.Entities
						local bI = a7.TargetFilter
						local bJ = a7.Visibility
						local bK = a7.Prediction
						local bL = a7.ActionManager
						local bM = { LastSkillAt = 0, LastHeavyAt = 0, LastM1At = 0, EquippedToolName = "" }
						function bM.EquipWeapon(bN)
							local bO = bz()
							if not bO or _tf(bO.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local bP = bO:FindFirstChildOfClass("Tool")
							if bP and (not bN or bP.Name:lower():find(_ts(bN):lower(), 1, _T)) then
								bM.EquippedToolName = bP.Name
								return bP
							end
							local bQ = bt
									and _tf(bt.FindFirstChildOfClass) == "function"
									and bt:FindFirstChildOfClass("Backpack")
								or nil
							if bQ then
								local bR = bB(bO)
								for _, bS in _ip(bQ:GetChildren()) do
									if bS:IsA("Tool") and (not bN or bS.Name:lower():find(_ts(bN):lower(), 1, _T)) then
										if bR and type(bR.EquipTool) == "function" then
											_pc(bR.EquipTool, bR, bS)
										end
										bM.EquippedToolName = bS.Name
										return bS
									end
								end
							end
							return bP
						end
						function bM.InstaKillSweep(bN, bO)
							local bP = bA()
							if not bP then
								return 0
							end
							local bQ = _tn(bN or ba("CRInstaKillRange", a3.CRInstaKillRange or 60)) or 60
							local bR = _tn(bO or ba("CRInstaKillThreshold", a3.CRInstaKillThreshold or 25)) or 25
							local bS = 0
							for _, bT in _ip(bH.GetMobs(bQ)) do
								if bT.hum and bT.hum.MaxHealth > 0 then
									local bU = (bT.hum.Health / bT.hum.MaxHealth) * 100
									if bU <= bR and bT.hum.Health > 0 then
										_pc(function()
											bT.hum.Health = 0
										end)
										bS += 1
									end
								end
							end
							return bS
						end
						function bM.PerformCombatCycle(bN)
							if not bN or not bN.hum or bN.hum.Health <= 0 or not bN.root then
								return _F
							end
							if a3.CRAutoEquipWeapon then
								bM.EquipWeapon(nil)
							end
							if a3.CRInstaKill then
								local bO = bA()
								if bO and (bN.root.Position - bO.Position).Magnitude <= (a3.CRInstaKillRange or 60) then
									local bP = (bN.hum.Health / _mx(bN.hum.MaxHealth, 1)) * 100
									if bP <= (a3.CRInstaKillThreshold or 25) then
										_pc(function()
											bN.hum.Health = 0
										end)
									end
								end
							end
							local bO = os.clock()
							if a3.CRAutoM1 and (bO - bM.LastM1At) >= 0.08 then
								bM.LastM1At = bO
								bG.SendM1()
							end
							if a3.CRAutoHeavy and (bO - bM.LastHeavyAt) >= 1.8 then
								bM.LastHeavyAt = bO
								bG.SendHeavy()
								bL.TapKey("R", 0.04)
							end
							return _T
						end
						function bM.RunSkillStep()
							if not a3.CRAutoSkills or not bD() then
								return
							end
							if
								a3.CRSkillsFightOnly
								and not (
									a3.CRMobFarm
									or a3.CRBossFarm
									or a3.CRBaelFarm
									or a3.CRAutoQuest
									or a3.CRPlayerFarm
								)
							then
								return
							end
							local bN = _mx(_tn(a3.CRSkillDelay) or 0.6, 0.15)
							local bO = os.clock()
							if (bO - bM.LastSkillAt) < bN then
								return
							end
							bM.LastSkillAt = bO
							local bP = a3.CRSkillPicks
							if type(bP) ~= "table" then
								return
							end
							for bQ, bR in _pr(bP) do
								if bR then
									bL.TapKey(bQ, 0.04)
									bG.SendSkill(bQ)
								end
							end
						end
						local bN =
							{ FOVCircle = nil, LockedTarget = nil, LastTargetLabel = "None", LastVisLabel = "Clear" }
						local function bO()
							if bN.FOVCircle then
								return bN.FOVCircle
							end
							if type(bE.Drawing) ~= "table" or type(bE.Drawing.new) ~= "function" then
								return nil
							end
							local ok, bP = _pc(bE.Drawing.new, "Circle")
							if ok and bP then
								bP.Thickness = 1.5
								bP.NumSides = 64
								bP.Filled = _F
								bP.Visible = _F
								bP.Color = ba("CRAimFOVColor", _cr(255, 255, 160))
								bN.FOVCircle = bP
								return bP
							end
							return nil
						end
						function bN.ClearLock()
							bN.LockedTarget = nil
							bN.LastTargetLabel = "None"
							bN.LastVisLabel = "Clear"
						end
						function bN.UpdateFOVCircle()
							local bP = ba("CRAimShowFOV", a3.CRAimShowFOV == _T)
							local bQ = bN.FOVCircle
							if bP and not bQ then
								bQ = bO()
							end
							if not bQ then
								return
							end
							local bR = bC()
							if not bP or not bR then
								bQ.Visible = _F
								return
							end
							local bS = bl and bl:GetMouseLocation() or nil
							local bT = bS or (bR.ViewportSize * 0.5)
							bQ.Position = _v2(bT.X, bT.Y)
							bQ.Radius = _tn(ba("CRAimFOV", a3.CRAimFOV or 150)) or 150
							local bU = ba("CRAimFOVColor", _cr(255, 255, 160))
							if _tf(bU) == "Color3" then
								bQ.Color = bU
							end
							bQ.Visible = _T
						end
						local function bP(bQ)
							if not bQ or _tf(bQ.FindFirstChild) ~= "function" then
								return nil
							end
							local bR = _ts(ba("CRAimPart", a3.CRAimPart or "Head"))
							return bQ:FindFirstChild(bR)
								or bQ:FindFirstChild("Head")
								or bQ:FindFirstChild("HumanoidRootPart")
								or bQ:FindFirstChild("UpperTorso")
								or bQ.PrimaryPart
						end
						function bN.FindBestTarget()
							local bQ = bC()
							local bR = bA()
							if not bQ or not bR then
								return nil, nil
							end
							local bS = _tn(ba("CRAimFOV", a3.CRAimFOV or 150)) or 150
							local bT = ba("CRAimVisible", a3.CRAimVisible == _T)
							local bU = ba("CRAimTeam", a3.CRAimTeam == _T)
							local bV = _ts(ba("CRAimPriority", "Closest to Crosshair"))
							local bW = ba("CRAimLockTarget", _F)
							local bX = bQ.ViewportSize * 0.5
							if bl and type(bl.GetMouseLocation) == "function" then
								local ml = bl:GetMouseLocation()
								if ml then
									bX = _v2(ml.X, ml.Y)
								end
							end
							if bW and bN.LockedTarget and bH.IsAliveModel(bN.LockedTarget) then
								local bY = bP(bN.LockedTarget)
								if bY then
									local sp, bZ = bQ:WorldToViewportPoint(bY.Position)
									if bZ and (_v2(sp.X, sp.Y) - bX).Magnitude <= bS * 1.35 then
										if not bT or bJ.IsPartVisible(bY, bN.LockedTarget) then
											return bN.LockedTarget, bY
										end
									end
								end
								bN.LockedTarget = nil
							end
							local bY = {}
							for _, bZ in _ip(bH.GetEnemyPlayers(_F)) do
								if not (bU and bI.IsSameTeam(bZ.player)) then
									_tin(bY, bZ)
								end
							end
							if #bY == 0 and ba("CRAimTargetMobs", _F) then
								for _, bZ in _ip(bH.GetMobs(450)) do
									_tin(bY, bZ)
								end
							end
							local bZ = math.huge
							local b0 = nil
							local b1 = nil
							for _, b2 in _ip(bY) do
								local b3 = bP(b2.model)
								if b3 then
									local b4, b5 = bQ:WorldToViewportPoint(b3.Position)
									if b5 then
										local b6 = (_v2(b4.X, b4.Y) - bX).Magnitude
										if b6 <= bS then
											local b7 = (not bT) or bJ.IsPartVisible(b3, b2.model)
											if b7 then
												local b8 = b6
												if bV == "Closest Distance" then
													b8 = (b3.Position - bR.Position).Magnitude
												elseif bV == "Lowest HP" and b2.hum then
													b8 = b2.hum.Health
												end
												if b8 < bZ then
													bZ = b8
													b0 = b2.model
													b1 = b3
												end
											end
										end
									end
								end
							end
							if b0 then
								bN.LockedTarget = b0
								bN.LastTargetLabel = _ts(b0.Name)
								bN.LastVisLabel = bT and "Visible" or "Any"
							else
								bN.LastTargetLabel = "None"
								bN.LastVisLabel = "Clear"
							end
							return b0, b1
						end
						function bN.StepRender(bQ)
							if S.Unloaded then
								return
							end
							bN.UpdateFOVCircle()
							if not ba("CRAimbot", a3.CRAimbot == _T) then
								return
							end
							local bR = bC()
							if not bR then
								return
							end
							local bS, bT = bN.FindBestTarget()
							if not bS or not bT then
								return
							end
							local bU = bT.Position
							if ba("CRAimPredict", _F) then
								local bV = _tn(ba("CRAimPredictFactor", 0.12)) or 0.12
								bU = bK.PredictPosition(bT, bV)
							end
							bU = bU
								+ _vn(
									_tn(ba("CRAimOffX", a3.CRAimOffX or 0)) or 0,
									_tn(ba("CRAimOffY", a3.CRAimOffY or 0)) or 0,
									0
								)
							local bV = _mc(_tn(ba("CRAimSens", a3.CRAimSens or 0.35)) or 0.35, 0.05, 1.0)
							local bW = _ts(ba("CRAimMode", a3.CRAimMode or "Camera"))
							if bW == "Mouse" and type(bE.mousemoverel) == "function" then
								local sp, bX = bR:WorldToViewportPoint(bU)
								if bX and bl then
									local ml = bl:GetMouseLocation()
									if ml then
										local dx = _mc((sp.X - ml.X) * bV, -120, 120)
										local dy = _mc((sp.Y - ml.Y) * bV, -120, 120)
										_pc(bE.mousemoverel, dx, dy)
									end
								end
							else
								local bX = _CF.lookAt(bR.CFrame.Position, bU)
								bR.CFrame = bR.CFrame:Lerp(bX, bV)
							end
							bF.Emit("AimTargetUpdated", bN.LastTargetLabel)
						end
						function bN.Cleanup()
							bN.ClearLock()
							if bN.FOVCircle then
								_pc(function()
									bN.FOVCircle.Visible = _F
									if type(bN.FOVCircle.Remove) == "function" then
										bN.FOVCircle:Remove()
									elseif type(bN.FOVCircle.Destroy) == "function" then
										bN.FOVCircle:Destroy()
									end
								end)
								bN.FOVCircle = nil
							end
						end
						a7.Combat = bM
						a7.Aimbot = bN
					end
					do
						local bE = a7.EventBus
						local bF = a7.Remotes
						local bG = a7.Hooks
						local bH = a7.Entities
						local bI = {
							Retreating = _F,
							LastRetreatAt = 0,
							LastRespawnCheck = 0,
							LastAttrSyncChar = nil,
							LastHealStatus = "Ready",
						}
						function bI.GetHpPercent()
							local bJ = bB()
							if not bJ or bJ.MaxHealth <= 0 then
								return 100
							end
							return (bJ.Health / bJ.MaxHealth) * 100
						end
						function bI.ApplyCharacterModifiers(bJ)
							local bK = bJ or bz()
							if not bK or _tf(bK.SetAttribute) ~= "function" then
								return _F
							end
							if a3.CRNoFallDamage then
								_pc(bK.SetAttribute, bK, "DisableFallDamage", _T)
							end
							if a3.CRInfiniteDash then
								_pc(bK.SetAttribute, bK, "InfiniteDash", _T)
							end
							if a3.CRRunSpeedOn then
								_pc(bK.SetAttribute, bK, "RunSpeed", a3.CRRunSpeed or 32)
							end
							if a3.CRDashSpeedOn then
								_pc(bK.SetAttribute, bK, "DashSpeed", a3.CRDashSpeed or 50)
							end
							if a3.CRClimbSpeedOn then
								_pc(bK.SetAttribute, bK, "ClimbSpeed", a3.CRClimbSpeed or 30)
							end
							if a3.CRSlideSpeedOn then
								_pc(bK.SetAttribute, bK, "SlideSpeed", a3.CRSlideSpeed or 45)
							end
							bI.LastAttrSyncChar = bK
							bE.Emit("ModifiersSynced", bK.Name)
							return _T
						end
						function bI.FindSafeRetreatPosition(bJ, bK)
							if not bJ then
								return nil
							end
							local bL = _mx(_tn(bK or ba("CRSafeRetreatDist", 160)) or 160, 40)
							if a3.RetreatSpot and _tf(a3.RetreatSpot) == "Vector3" then
								return a3.RetreatSpot
							end
							local bM = bJ + _vn(0, 120, 0)
							local bN = bH.GetMobs(bL + 100)
							local bO = {
								_vn(1, 0.35, 0),
								_vn(-1, 0.35, 0),
								_vn(0, 0.35, 1),
								_vn(0, 0.35, -1),
								_vn(0.7, 0.45, 0.7),
								_vn(-0.7, 0.45, -0.7),
							}
							local bP = -1
							for _, bQ in _ip(bO) do
								local bR = bJ + bQ.Unit * bL
								local bS = math.huge
								for _, bT in _ip(bN) do
									local d = (bT.root.Position - bR).Magnitude
									if d < bS then
										bS = d
									end
								end
								if bS > bP then
									bP = bS
									bM = bR
								end
							end
							return bM
						end
						function bI.MoveStepTo(bJ)
							local bK = bA()
							if not bK or not bJ then
								return _F
							end
							local bL = (bK.Position - bJ).Magnitude
							if bL <= 18 then
								bK.CFrame = _cf(bJ)
								bK.AssemblyLinearVelocity = _V3.zero
								return _T
							end
							local bM = _mx(_tn(a3.CRTravelSpeed) or 120, 40)
							local bN = _mc(math.ceil(bL / (bM * 0.08)), 1, 60)
							local bO = bK.Position
							local bP = 0
							while bP < bN and not S.Unloaded and bD() do
								bP += 1
								local bQ = bP / bN
								local bR = bO:Lerp(bJ, bQ)
								bK.CFrame = _cf(bR, bJ)
								bK.AssemblyLinearVelocity = _V3.zero
								_tkw(0.04)
							end
							return _T
						end
						function bI.TriggerSafeRetreat()
							if bI.Retreating or not bD() then
								return _F
							end
							local bJ = bA()
							if not bJ then
								return _F
							end
							bI.Retreating = _T
							bI.LastRetreatAt = os.clock()
							local bK = bI.FindSafeRetreatPosition(bJ.Position)
							if bK then
								bI.LastHealStatus = _sf("Retreating %.0fm", (bK - bJ.Position).Magnitude)
								bI.MoveStepTo(bK)
							end
							bI.LastHealStatus = _sf("Healing (%d%%)", _mf(bI.GetHpPercent()))
							bI.Retreating = _F
							bE.Emit("SafeRetreatTriggered", bK)
							return _T
						end
						function bI.StepAngularGuard()
							local bJ = bG.SampleAngularVelocity()
							if not ba("CRAngularVelocityClamp", _F) then
								return
							end
							local bK = bA()
							if not bK then
								return
							end
							if bJ > 45 then
								_pc(function()
									bK.AssemblyAngularVelocity = _V3.zero
								end)
							end
							local bL = bK.AssemblyLinearVelocity
							if bL and bL.Magnitude > 260 and not a3.CRFly then
								_pc(function()
									bK.AssemblyLinearVelocity = _V3.zero
								end)
							end
						end
						function bI.Step(bJ)
							if S.Unloaded then
								return
							end
							bI.StepAngularGuard()
							local bK = bz()
							if bK and ba("CRRespawnSyncAttrs", _T) and bI.LastAttrSyncChar ~= bK then
								bI.ApplyCharacterModifiers(bK)
							end
							if ba("CRAutoHealRetreat", _F) and bD() and not bI.Retreating then
								local bL = bI.GetHpPercent()
								local bM = _tn(ba("CRRetreatAt", a3.CRRetreatAt or 25)) or 25
								local bN = _tn(ba("CRHealResumePct", 80)) or 80
								if bL <= bM and (os.clock() - bI.LastRetreatAt) >= 2.0 then
									_tks(bI.TriggerSafeRetreat)
								elseif bL >= bN then
									bI.LastHealStatus = "Ready"
								end
							end
							if a3.CRAutoRespawn then
								local bL = os.clock()
								if (bL - bI.LastRespawnCheck) >= 0.45 then
									bI.LastRespawnCheck = bL
									local pg = bt
											and _tf(bt.FindFirstChild) == "function"
											and bt:FindFirstChild("PlayerGui")
										or nil
									local ui = pg and pg:FindFirstChild("rESPAWNui")
									local bM = ui and ui:FindFirstChild("Visual")
									local bN = bM and bM:FindFirstChild("Main")
									local bO = bN and bN:FindFirstChild("Buttons")
									local bP = bO and bO:FindFirstChild("Shrine")
									if bP and bP.Visible then
										bF.SendRespawn(a3.CRRespawnAt or "In Place")
									end
								end
							end
						end
						a7.Survival = bI
					end
					do
						local bE = a7.EventBus
						local bF = a7.Silent
						local bG = a7.Scheduler
						local bH = a7.Remotes
						local bI = a7.Hooks
						local bJ = a7.TargetFilter
						local bK = a7.Prediction
						local bL = a7.ActionManager
						local bM = a7.TimingDB
						local bN = a7.HitboxCreator
						local bO = a7.EffectLogger
						local bP = a7.AnimationLogger
						local bQ = a7.Builder
						local bR = a7.AutoParry
						local bS = a7.Aimbot
						local bT = a7.Survival
						local bU = a7.Exec
						local bV = a2.CombatTab or aY.CombatTab
						local bW = a2.AimTab or aY.AimTab
						local bX = a2.SurvivalTab or aY.SurvivalTab
						local bY = nil
						local bZ = nil
						local b0 = nil
						local b1 = nil
						local b2 = nil
						local b3 = nil
						local b4 = nil
						local b5 = nil
						if bV and type(bV.AddGroupbox) == "function" then
							local b6 = bV:AddGroupbox("Auto Parry Engine & Filter", "shield-check")
							if bd("CRParryRollOnFeint") then
								by(
									"CRParryRollOnFeint",
									b6:AddToggle("CRParryRollOnFeint", {
										Text = "Roll on Feint",
										Description = "Rolls sideways or back when an enemy feints",
										Default = _F,
										Callback = function(b7)
											a3.CRParryRollOnFeint = b7
										end,
									})
								)
							end
							if bd("CRParryHoldBlock") then
								by(
									"CRParryHoldBlock",
									b6:AddToggle("CRParryHoldBlock", {
										Text = "Hold Block",
										Description = "Keeps block active between parry windows",
										Default = _F,
										Callback = function(b7)
											bL.SetHoldBlock(b7)
										end,
									})
								)
							end
							if bd("CRParryLookingAtUs") then
								by(
									"CRParryLookingAtUs",
									b6:AddToggle("CRParryLookingAtUs", {
										Text = "Target Looking at Us",
										Description = "Only parries attackers facing your character",
										Default = _T,
										Callback = function(b7)
											bJ.SetCheckLookingAtUs(b7)
										end,
									})
								)
							end
							if bd("CRParryIgnorePlayers") then
								by(
									"CRParryIgnorePlayers",
									b6:AddToggle("CRParryIgnorePlayers", {
										Text = "Ignore Players",
										Description = "Only react to NPC mobs and bosses",
										Default = _F,
										Callback = function(b7)
											bJ.IgnorePlayers = b7
										end,
									})
								)
							end
							if bd("CRParryMobs") then
								by(
									"CRParryMobs",
									b6:AddToggle("CRParryMobs", {
										Text = "Parry Mobs & Bosses",
										Default = _T,
										Callback = function(b7)
											bJ.ParryMobs = b7
										end,
									})
								)
							end
							if bd("CRParryRepeatDelay") then
								by(
									"CRParryRepeatDelay",
									b6:AddSlider("CRParryRepeatDelay", {
										Text = "Repeat Delay Frames",
										Min = 0,
										Max = 15,
										Default = 0,
										Decimals = 0,
										Suffix = "f",
										Callback = function(b7)
											a3.CRParryRepeatDelay = _tn(b7) or 0
										end,
									})
								)
							end
							if bd("CRParryTargetPlayer") then
								by(
									"CRParryTargetPlayer",
									b6:AddInput("CRParryTargetPlayer", {
										Text = "Focus Player",
										Default = "",
										Placeholder = "Optional player filter",
										Callback = function(b7)
											bJ.SetChosenPlayer(b7)
										end,
									})
								)
							end
							if bd("CRParrySilentMode") then
								by(
									"CRParrySilentMode",
									b6:AddToggle("CRParrySilentMode", {
										Text = "Silent AutoParry Logs",
										Description = "Suppresses popup logs to silent buffer",
										Default = bF.Enabled,
										Callback = function(b7)
											bF.SetEnabled(b7)
										end,
									})
								)
							end
							local b7 = bV:AddGroupbox("Auto Parry Builder & Hitboxes", "box")
							if bd("CRShowEnemyHitboxes") then
								by(
									"CRShowEnemyHitboxes",
									b7:AddToggle("CRShowEnemyHitboxes", {
										Text = "Show Enemy Hitboxes",
										Default = _F,
										Callback = function(b8)
											bN.ShowEnemyHitboxes = b8
										end,
									})
								)
							end
							if bd("CRHitboxTransparency") then
								by(
									"CRHitboxTransparency",
									b7:AddSlider("CRHitboxTransparency", {
										Text = "Hitbox Transparency",
										Min = 0.1,
										Max = 0.95,
										Default = 0.65,
										Decimals = 2,
										Callback = function(b8)
											bN.Transparency = _tn(b8) or 0.65
										end,
									})
								)
							end
							if bd("CREffectLogger") then
								by(
									"CREffectLogger",
									b7:AddToggle("CREffectLogger", {
										Text = "Log Effects (*FX)",
										Description = "Tracks nearby spell and slash FX spawns",
										Default = _F,
										Callback = function(b8)
											bO.SetEnabled(b8)
										end,
									})
								)
							end
							if bd("CRAnimLogger") then
								by(
									"CRAnimLogger",
									b7:AddToggle("CRAnimLogger", {
										Text = "Log Enemy Animations",
										Default = _F,
										Callback = function(b8)
											bP.Enabled = b8
										end,
									})
								)
							end
							if bd("CRBuilderAnimId") then
								by(
									"CRBuilderAnimId",
									b7:AddInput("CRBuilderAnimId", {
										Text = "Anim ID",
										Default = "",
										Placeholder = "e.g. 1001",
										Callback = function(b8)
											a3.CRBuilderAnimId = _ts(b8 or "")
										end,
									})
								)
							end
							if bd("CRBuilderStartSec") then
								by(
									"CRBuilderStartSec",
									b7:AddSlider("CRBuilderStartSec", {
										Text = "Parry Timing (s)",
										Min = 0,
										Max = 1.5,
										Default = 0.16,
										Decimals = 2,
										Suffix = "s",
										Callback = function(b8)
											a3.CRBuilderStartSec = _tn(b8) or 0.16
										end,
									})
								)
							end
							if bd("CRBuilderHoldSec") then
								by(
									"CRBuilderHoldSec",
									b7:AddSlider("CRBuilderHoldSec", {
										Text = "Hold Time (s)",
										Min = 0.05,
										Max = 0.8,
										Default = 0.2,
										Decimals = 2,
										Suffix = "s",
										Callback = function(b8)
											a3.CRBuilderHoldSec = _tn(b8) or 0.2
										end,
									})
								)
							end
							if bd("CRBuilderAction") then
								by(
									"CRBuilderAction",
									b7:AddDropdown("CRBuilderAction", {
										Text = "Builder Action",
										Values = { "Parry", "Roll", "Feint" },
										Default = "Parry",
										Callback = function(b8)
											a3.CRBuilderAction = b8 or "Parry"
										end,
									})
								)
							end
							b7:AddButton({
								Text = "Save Entry & Hitbox",
								Callback = function()
									local b8 = _ts(ba("CRBuilderAnimId", ""))
									if #b8 == 0 then
										b8 = "1001"
									end
									local b9 = _tn(ba("CRBuilderStartSec", 0.16)) or 0.16
									local b_ = _tn(ba("CRBuilderHoldSec", 0.2)) or 0.2
									local ca = _ts(ba("CRBuilderAction", "Parry"))
									local cb = bQ.ResolveAnimName(b8, "CustomTiming")
									bN.CreateHitbox(b8, cb, _vn(0, 0, -3.2), _vn(6.5, 6.5, 6.5), b9, b_)
									bQ.AddEntry({ AnimId = b8, Name = cb, StartSec = b9, Hold = b_, Action = ca })
									bQ.SaveAll()
									bF.Notify("AutoParry Builder", "Saved timing & hitbox for " .. b8, 3)
								end,
							})
							b7:AddButton({
								Text = "Create Test Hitbox",
								Callback = function()
									bN.CreateTestHitbox()
								end,
							})
							b7:AddButton({
								Text = "Reload ap_config.json",
								Callback = function()
									local b8 = bM.LoadConfig()
									bF.Notify("AutoParry Config", _sf("Loaded %d timing entries", b8), 3)
								end,
							})
							b7:AddButton({
								Text = "Export Hitboxes to Clipboard",
								Callback = function()
									local b8 = bN.ExportForAutoParry()
									if bU.SafeSetClipboard(b8) then
										bF.Notify("Hitbox Export", "Copied hitboxes to clipboard", 3)
									else
										bF.Notify("Hitbox Export", "Clipboard API unavailable", 2)
									end
								end,
							})
							local b8 = bV:AddGroupbox("Combat & Remote Telemetry", "activity")
							bY = b8:AddLabel("Combat Status: Idle")
							bZ = b8:AddLabel("Remotes Dispatched: 0")
							b0 = b8:AddLabel("Memory: 0 MB")
							if bd("CRCombatPrediction") then
								by(
									"CRCombatPrediction",
									b8:AddToggle("CRCombatPrediction", {
										Text = "Velocity Prediction",
										Default = _T,
										Callback = function(b9)
											bK.Enabled = b9
										end,
									})
								)
							end
							if bd("CRRemoteDispatchGuard") then
								by(
									"CRRemoteDispatchGuard",
									b8:AddToggle("CRRemoteDispatchGuard", {
										Text = "Safe Remote Dispatch",
										Description = "Rate-limits redundant combat remote bursts",
										Default = _T,
										Callback = function(b9)
											bH.DispatchGuardEnabled = b9
										end,
									})
								)
							end
							if bd("CROwnershipRange") then
								by(
									"CROwnershipRange",
									b8:AddSlider("CROwnershipRange", {
										Text = "Ownership Alert Range",
										Min = 20,
										Max = 250,
										Default = 60,
										Decimals = 0,
										Suffix = " st",
										Callback = function(b9)
											a3.CROwnershipRange = _tn(b9) or 60
										end,
									})
								)
							end
							b8:AddButton({
								Text = "Test Parry Action",
								Callback = function()
									bL.LastParryTime = 0
									bL.Parry(0.12)
								end,
							})
							b8:AddButton({
								Text = "Scan Workspace FX",
								Callback = function()
									local n = bO.ScanWorkspace()
									bF.Notify("FX Scan", _sf("Found %d matching FX instances", n), 3)
								end,
							})
							b8:AddButton({
								Text = "Reset Combat Telemetry",
								Callback = function()
									bH.Stats.Dispatched = 0
									bH.Stats.Invoked = 0
									bH.Stats.Blocked = 0
									bH.Stats.Errors = 0
									table.clear(bH.Stats.RecentLog)
									if bZ then
										bZ:SetText("Remotes Dispatched: 0")
									end
								end,
							})
						end
						if bW and type(bW.AddGroupbox) == "function" then
							local b6 = bW:AddGroupbox("Aimbot Mode & Visuals", "eye")
							b1 = b6:AddLabel("Aim Target: None")
							b2 = b6:AddLabel("Visibility: Clear")
							if bd("CRAimMode") then
								by(
									"CRAimMode",
									b6:AddDropdown("CRAimMode", {
										Text = "Aim Mode",
										Values = { "Camera", "Mouse" },
										Default = a3.CRAimMode or "Camera",
										Callback = function(b7)
											a3.CRAimMode = b7 or "Camera"
										end,
									})
								)
							end
							if bd("CRAimShowFOV") then
								by(
									"CRAimShowFOV",
									b6:AddToggle("CRAimShowFOV", {
										Text = "Show FOV Circle",
										Description = "Draws the FOV on screen",
										Default = a3.CRAimShowFOV == _T,
										Callback = function(b7)
											a3.CRAimShowFOV = b7
											bS.UpdateFOVCircle()
										end,
									})
								)
							end
							if bd("CRAimTeam") then
								by(
									"CRAimTeam",
									b6:AddToggle("CRAimTeam", {
										Text = "Ignore Team / Faction",
										Default = a3.CRAimTeam == _T,
										Callback = function(b7)
											a3.CRAimTeam = b7
										end,
									})
								)
							end
							if bd("CRAimPredict") then
								by(
									"CRAimPredict",
									b6:AddToggle("CRAimPredict", {
										Text = "Velocity Lead Prediction",
										Default = _F,
										Callback = function(b7)
											a3.CRAimPredict = b7
										end,
									})
								)
							end
							if bd("CRAimPredictFactor") then
								by(
									"CRAimPredictFactor",
									b6:AddSlider("CRAimPredictFactor", {
										Text = "Prediction Lead",
										Min = 0.02,
										Max = 0.4,
										Default = 0.12,
										Decimals = 2,
										Suffix = "s",
										Callback = function(b7)
											a3.CRAimPredictFactor = _tn(b7) or 0.12
										end,
									})
								)
							end
							if bd("CRAimTargetMobs") then
								by(
									"CRAimTargetMobs",
									b6:AddToggle("CRAimTargetMobs", {
										Text = "Target Mobs as Fallback",
										Default = _F,
										Callback = function(b7)
											a3.CRAimTargetMobs = b7
										end,
									})
								)
							end
							if bd("CRAimPriority") then
								by(
									"CRAimPriority",
									b6:AddDropdown("CRAimPriority", {
										Text = "Target Priority",
										Values = { "Closest to Crosshair", "Closest Distance", "Lowest HP" },
										Default = "Closest to Crosshair",
										Callback = function(b7)
											a3.CRAimPriority = b7 or "Closest to Crosshair"
										end,
									})
								)
							end
							if bd("CRAimLockTarget") then
								by(
									"CRAimLockTarget",
									b6:AddToggle("CRAimLockTarget", {
										Text = "Sticky Target Lock",
										Default = _F,
										Callback = function(b7)
											a3.CRAimLockTarget = b7
											if not b7 then
												bS.ClearLock()
											end
										end,
									})
								)
							end
							if bd("CRAimFOVColor") and type(b6.AddColorPicker) == "function" then
								by(
									"CRAimFOVColor",
									b6:AddColorPicker("CRAimFOVColor", {
										Text = "FOV Circle Color",
										Default = _cr(255, 255, 160),
										Callback = function(b7)
											a3.CRAimFOVColor = b7
											bS.UpdateFOVCircle()
										end,
									})
								)
							end
							b6:AddButton({
								Text = "Clear Sticky Target",
								Callback = function()
									bS.ClearLock()
									if b1 then
										b1:SetText("Aim Target: None")
									end
								end,
							})
						end
						if bX and type(bX.AddGroupbox) == "function" then
							local b6 = bX:AddGroupbox("Survival & Recovery Monitor", "heart-handshake")
							b3 = b6:AddLabel("Character State: Unknown")
							b4 = b6:AddLabel("Last Death: None")
							b5 = b6:AddLabel("Velocity Peak: 0")
							if bd("CRAutoHealRetreat") then
								by(
									"CRAutoHealRetreat",
									b6:AddToggle("CRAutoHealRetreat", {
										Text = "Smart Safe-Spot Retreat",
										Description = "Evades to the safest offset when HP drops low",
										Default = _F,
										Callback = function(b7)
											a3.CRAutoHealRetreat = b7
										end,
									})
								)
							end
							if bd("CRHealResumePct") then
								by(
									"CRHealResumePct",
									b6:AddSlider("CRHealResumePct", {
										Text = "Resume Fight HP",
										Min = 30,
										Max = 100,
										Default = 80,
										Decimals = 0,
										Suffix = "%",
										Callback = function(b7)
											a3.CRHealResumePct = _tn(b7) or 80
										end,
									})
								)
							end
							if bd("CRSafeRetreatDist") then
								by(
									"CRSafeRetreatDist",
									b6:AddSlider("CRSafeRetreatDist", {
										Text = "Safe Retreat Distance",
										Min = 40,
										Max = 350,
										Default = 160,
										Decimals = 0,
										Suffix = " st",
										Callback = function(b7)
											a3.CRSafeRetreatDist = _tn(b7) or 160
										end,
									})
								)
							end
							if bd("CRKillbrickHook") then
								by(
									"CRKillbrickHook",
									b6:AddToggle("CRKillbrickHook", {
										Text = "Deep TouchTransmitter Strip",
										Description = "Disables Touched signals and transmitters on hazards",
										Default = _F,
										Callback = function(b7)
											if b7 then
												bI.ApplyKillbrickGuard()
											else
												bI.RestoreKillbricks()
											end
										end,
									})
								)
							end
							if bd("CRAngularVelocityClamp") then
								by(
									"CRAngularVelocityClamp",
									b6:AddToggle("CRAngularVelocityClamp", {
										Text = "Clamp Angular Fling Velocity",
										Description = "Zeroes abnormal spin or fling spikes on your root",
										Default = _F,
										Callback = function(b7)
											a3.CRAngularVelocityClamp = b7
										end,
									})
								)
							end
							if bd("CRRespawnSyncAttrs") then
								by(
									"CRRespawnSyncAttrs",
									b6:AddToggle("CRRespawnSyncAttrs", {
										Text = "Re-apply Modifiers on Respawn",
										Default = _T,
										Callback = function(b7)
											a3.CRRespawnSyncAttrs = b7
										end,
									})
								)
							end
							if bd("CRChatCommandGuard") then
								by(
									"CRChatCommandGuard",
									b6:AddToggle("CRChatCommandGuard", {
										Text = "Listen Chat Commands (.retreat/.status)",
										Default = _F,
										Callback = function(b7)
											bI.ChatCommandEnabled = b7
										end,
									})
								)
							end
							b6:AddButton({
								Text = "Retreat to Safe Spot Now",
								Callback = function()
									bT.TriggerSafeRetreat()
								end,
							})
							b6:AddButton({
								Text = "Restore Killbrick Touches",
								Callback = function()
									local n = bI.RestoreKillbricks()
									a9("Killbricks", _sf("Restored %d hazard parts", n), 2)
								end,
							})
							b6:AddButton({
								Text = "Re-apply Character Modifiers",
								Callback = function()
									if bT.ApplyCharacterModifiers() then
										a9("Survival", "Re-applied character attributes", 2)
									else
										a9("Survival", "Character not spawned yet", 2)
									end
								end,
							})
						end
						if a0 and a0.Options and a0.Options.AntiKick then
							local b6 = a0.Options.AntiKick
							if type(b6.OnChanged) == "function" then
								b6:OnChanged(function(b7)
									if b7 then
										bI.InstallNamecallHook()
									end
								end)
							end
						end
						bw(
							"BusRetreat",
							bE.On("CommandRetreat", function()
								bT.TriggerSafeRetreat()
							end)
						)
						bG.Every("ui_telemetry", 0.5, function()
							if S.Unloaded then
								return
							end
							if bY then
								bY:SetText("Combat Status: " .. _ts(bR.LastStatus))
							end
							if bZ then
								bZ:SetText(
									_sf("Remotes Dispatched: %d (Blk: %d)", bH.Stats.Dispatched, bH.Stats.Blocked)
								)
							end
							if b0 then
								b0:SetText(_sf("Memory: %.1f MB", bH.ReadClientMemoryMb()))
							end
							if b1 then
								b1:SetText("Aim Target: " .. _ts(bS.LastTargetLabel))
							end
							if b2 then
								b2:SetText("Visibility: " .. _ts(bS.LastVisLabel))
							end
							if b3 then
								b3:SetText("Character State: " .. _ts(bI.LastHumState))
							end
							if b4 and a3.LastDeathPos then
								b4:SetText(
									_sf(
										"Last Death: %.0f, %.0f, %.0f",
										a3.LastDeathPos.X,
										a3.LastDeathPos.Y,
										a3.LastDeathPos.Z
									)
								)
							end
							if b5 then
								b5:SetText(_sf("Velocity Peak: %.1f", bI.PeakAngularVel))
							end
						end)
						if type(S.StepHooks) == "table" then
							_tin(S.StepHooks, {
								name = "CloverRPG_01_Step",
								fn = function(dt)
									if S.Unloaded then
										return
									end
									bG.Step(dt)
									bR.Step(dt)
									bT.Step(dt)
								end,
							})
						end
						if type(S.RenderHooks) == "table" then
							_tin(S.RenderHooks, {
								name = "CloverRPG_01_Render",
								fn = function(dt)
									if S.Unloaded then
										return
									end
									bS.StepRender(dt)
								end,
							})
						end
						if type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								bG.StopAll()
								if bG.RootMaid then
									_pc(bG.RootMaid.DoCleaning, bG.RootMaid)
								end
								_pc(bR.Cleanup)
								_pc(bS.Cleanup)
								_pc(bI.Cleanup)
								_pc(bE.ClearAll)
								for _, b6 in _ip(bu) do
									if b6 then
										_pc(function()
											if type(b6) == "table" and type(b6.Disconnect) == "function" then
												b6:Disconnect()
											elseif _tf(b6) == "RBXScriptConnection" then
												b6:Disconnect()
											end
										end)
									end
								end
								table.clear(bu)
							end)
						end
					end
					return a7
				end
			end)()
			if type(aX) == "function" then
				aX(aW)
			end
		end
		do
			local aX = (function()
				return function(aY)
					if type(aY) ~= "table" then
						return
					end
					local aZ = aY.Library
					local a0 = aY.Window
					local a1 = aY.Tabs or {}
					local S = aY.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or {}
					aY.S = S
					local a2 = aY.State or S.State
					aY.State = a2
					local a3 = aY.Connections or S.Connections or {}
					local function a4(a5)
						if game and type(game.GetService) == "function" then
							local ok, a6 = _pc(game.GetService, game, a5)
							if ok then
								return a6
							end
						end
						return nil
					end
					local a5 = aY.Players or a4("Players")
					local a6 = aY.ReplicatedStorage or a4("ReplicatedStorage")
					local a7 = aY.RunService or a4("RunService")
					local a8 = aY.UserInputService or a4("UserInputService")
					local a9 = aY.HttpService or a4("HttpService")
					local a_ = aY.VirtualInputManager or a4("VirtualInputManager")
					local ba = aY.VirtualUser or a4("VirtualUser")
					local bc = a4("ProximityPromptService")
					local bd = aY.TeleportService or a4("TeleportService")
					local be = aY.LocalPlayer or (a5 and a5.LocalPlayer)
					local bf = a1.MobsTab or aY.MobsTab
					local bh = a1.MobFarmSub or aY.MobFarmSub
					local bi = a1.BossSub or aY.BossSub
					local bj = a1.QuestsTab or aY.QuestsTab
					local bk = a1.GatherTab or aY.GatherTab
					local bl = aY.BAEL_ARENA_POS or _vn(9617.43, 408.06, 2919)
					local bm = aY.GRIMOIRE_TOWER_POS or _vn(1126.21, 439.05, 2785.96)
					local bn = aY.MAGIC_LIST
						or { "Beast", "Body", "Flame", "Ifrit", "Light", "Lightning", "Shadow", "Spatial", "Time", "Wind" }
					local bo = aY.RACE_COURSES
						or { "Dewfall Dash Derby", "Elden Derby", "Kamo Broom Blitz", "Bayou Broomba", "Broomshroom Zoom" }
					local bq = aY.DEFAULT_MOBS or { "Bandit", "Thief", "Thief Brute", "Wolf", "Dire Wolf" }
					local br = aY.DEFAULT_BOSSES or { "Bael", "Ifrit", "Aldric the Unmastered" }
					local bs = aY.DEFAULT_NPCS or { "Old Roderick", "Chief Farris", "Holda the Witch" }
					aY.FarmQuestsExt = aY.FarmQuestsExt or {}
					local bt = aY.FarmQuestsExt
					do
						local bu = {
							CRMobFarm = _F,
							CRMobPicks = {},
							CRMobHostile = _F,
							FarmMode = "Behind",
							FarmDist = 6,
							FarmHeight = 0,
							CRFarmOffX = 0,
							CRFarmOffY = 0,
							CRFarmOffZ = 0,
							CRFarmPriority = "Nearest",
							CRFarmMaxRange = 2000,
							CRSkipFaction = _F,
							CRStuckRecovery = _T,
							CRMobKillNotify = _F,
							CRAutoM1 = _T,
							CRAutoHeavy = _F,
							CRAutoEquipWeapon = _F,
							CRInstaKill = _F,
							CRInstaKillRange = 60,
							CRInstaKillThreshold = 25,
							CRAutoRetreat = _F,
							CRRetreatAt = 25,
							CRRetreatHealTo = 80,
							CRRetreatMaxWait = 12,
							RetreatSpot = nil,
							CRDeathReturn = _F,
							LastDeathPos = nil,
							CRAutoRespawn = _F,
							CRRespawnAt = "In Place",
							CRBaelFarm = _F,
							CRBossFarm = _F,
							CRBossPicks = {},
							CRBossArenaFallback = _T,
							CRBossWebhookAlert = _T,
							CRNearbyAlert = _F,
							CRNearbyRange = 150,
							CRNearbyAction = "Notify",
							CRAutoQuest = _F,
							CRQuestGiver = "Old Roderick",
							CRQuestPick = "",
							CRQuestAutoTurnIn = _T,
							CRQuestPrereqCheck = _T,
							CRAutoMissions = _F,
							CRMissionRank = "Any",
							CRKeepTickets = _F,
							CRMissionMaxWait = 400,
							CRMissionWebhook = _F,
							CRGrimoireFarm = _F,
							CRWantedMagic = { Light = _T, Time = _T, Spatial = _T },
							CRGrimoireLevel = 5,
							CRWipeOnMiss = _F,
							CRGrimoireLevelMethod = "Quests",
							CRGrimoireAutoStop = _T,
							CRAutoHarvest = _F,
							CRAutoMine = _F,
							CRGatherPick = "",
							CRNodeCooldownSec = 25,
							CRGatherAutoBuyTools = _F,
							CRAutoMinigame = _F,
							CRMinigameDelay = 0.08,
							CRAutoLoot = _F,
							CRLootRadius = 45,
							CRLootCorpses = _T,
							CRChestFarm = _F,
							CRChestMaxDist = 2500,
							CRAutoRace = _F,
							CRRaceCourse = "Dewfall Dash Derby",
							CRRaceLoopDelay = 0.5,
						}
						for bw, bx in _pr(bu) do
							if a2[bw] == nil then
								if type(bx) == "table" then
									local by = {}
									for k, v in _pr(bx) do
										by[k] = v
									end
									a2[bw] = by
								else
									a2[bw] = bx
								end
							end
						end
					end
					bt.Tabs = { MobsTab = bf, MobFarmSub = bh, BossSub = bi, QuestsTab = bj, GatherTab = bk }
					bt.Runtime = bt.Runtime
						or {
							Coordinator = {
								owner = nil,
								claimedAt = 0,
								farms = {
									mobs = "CRMobFarm",
									bael = "CRBaelFarm",
									bosses = "CRBossFarm",
									quests = "CRAutoQuest",
									missions = "CRAutoMissions",
									grimoire = "CRGrimoireFarm",
									harvest = "CRAutoHarvest",
									mine = "CRAutoMine",
									chests = "CRChestFarm",
									race = "CRAutoRace",
								},
							},
							MobFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastTargetName = "None",
								lastTargetHP = 0,
								lastTargetMaxHP = 0,
								lastTargetModel = nil,
								activeKillsTracked = {},
								stuckAnchorPos = nil,
								stuckSince = 0,
								lastUnstuckAt = 0,
							},
							RecoveryFSM = {
								phase = "IDLE",
								status = "Ready",
								retreating = _F,
								retreatStartedAt = 0,
								lastRetreatNotifyAt = 0,
								lastRespawnAt = 0,
								lastDeathHookChar = nil,
								respawnCleanupDone = _F,
							},
							BaelFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lastTravelAt = 0, lastTargetModel = nil },
							BossFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastUpNowRefreshAt = 0,
								lastNearbyNotifyAt = 0,
								upNowText = "Up now: none",
								activeTargetModel = nil,
							},
							QuestFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastCooldownAt = 0,
								lastTalkAt = 0,
								activeObjective = "",
								questDefs = nil,
								questNPCNames = nil,
								questsCompleted = 0,
							},
							MissionFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastRequestAt = 0,
								startedAt = 0,
								missionPos = nil,
								markedNPCs = {},
								missionOver = _F,
								missionHooked = _F,
								lastTargetModel = nil,
							},
							GrimoireFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastCeremonyAt = 0,
								lastWipeAt = 0,
								lastLevel = 0,
								lastMagic = "None",
							},
							GatherFSM = {
								phase = "IDLE",
								status = "Idle",
								lastHarvestAt = 0,
								lastMineAt = 0,
								lastToolWarnAt = 0,
								toolBuyFailCount = 0,
								nodeCooldowns = {},
								lastNodeName = "None",
							},
							MinigameFSM = { phase = "IDLE", status = "Idle", lastTriggerAt = 0, wins = 0 },
							LootFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, lootedCount = 0, promptCooldowns = {} },
							ChestFSM = { phase = "IDLE", status = "Idle", lastStepAt = 0, openedCount = 0, chestCooldowns = {} },
							RaceFSM = {
								phase = "IDLE",
								status = "Idle",
								lastStepAt = 0,
								lastStartAt = 0,
								racesStarted = 0,
								activeCheckpointIdx = 1,
							},
							Caches = { remotes = {}, missingNotified = {}, setValueGuard = {} },
							Conns = {},
							Labels = {},
							LastUiSyncAt = 0,
						}
					local RT = bt.Runtime
					local bu = {}
					bt.Helpers = bu
					do
						function bu.ResolveExecGlobal(bw)
							if type(bw) ~= "string" or bw == "" then
								return nil
							end
							local bx = (type(getgenv) == "function" and getgenv) or _rg(_G, "getgenv")
							if type(bx) == "function" then
								local ok, by = _pc(bx)
								if ok and type(by) == "table" then
									local bz = _rg(by, bw)
									if bz ~= nil then
										return bz
									end
								end
							end
							if type(getfenv) == "function" then
								local by, bz = _pc(getfenv, 0)
								if by and type(bz) == "table" then
									local bA = _rg(bz, bw)
									if bA ~= nil then
										return bA
									end
								end
							end
							local by = _rg(_G, bw)
							if by ~= nil then
								return by
							end
							return nil
						end
						function bu.Notify(bw, bx, by, bz)
							if aZ and type(aZ.Notify) == "function" then
								_pc(function()
									aZ:Notify({
										Title = _ts(bw or "Clover RPG"),
										Description = _ts(bx or ""),
										Type = by or "Info",
										Time = _tn(bz) or 3,
									})
								end)
							end
						end
						function bu.NotifyOnce(bw, bx, by, bz, bA)
							if RT.Caches.missingNotified[bw] then
								return
							end
							RT.Caches.missingNotified[bw] = _T
							bu.Notify(bx, by, bz, bA)
						end
						function bu.SafeCall(bw, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a, b, c = _pc(fn, ...)
							if not ok then
								bu.NotifyOnce(
									"err_" .. _ts(bw),
									"Runtime Notice",
									_ts(bw) .. ": " .. _ts(a),
									"Warning",
									3
								)
							end
							return ok, a, b, c
						end
						function bu.SafeFindChild(bw, bx, by)
							if bw == nil then
								return nil
							end
							local ok, bz = _pc(function()
								if type(bw.FindFirstChild) == "function" then
									return bw:FindFirstChild(bx, by)
								end
								return nil
							end)
							if ok then
								return bz
							end
							return nil
						end
						function bu.SafeFindChildOfClass(bw, bx)
							if bw == nil then
								return nil
							end
							local ok, by = _pc(function()
								if type(bw.FindFirstChildOfClass) == "function" then
									return bw:FindFirstChildOfClass(bx)
								end
								return nil
							end)
							if ok then
								return by
							end
							return nil
						end
						function bu.SafeFindFirstChildWhichIsA(bw, bx, by)
							if bw == nil then
								return nil
							end
							local ok, bz = _pc(function()
								if type(bw.FindFirstChildWhichIsA) == "function" then
									return bw:FindFirstChildWhichIsA(bx, by)
								end
								return nil
							end)
							if ok then
								return bz
							end
							return nil
						end
						function bu.SafeGetAttribute(bw, bx)
							if bw == nil then
								return nil
							end
							local ok, by = _pc(function()
								if type(bw.GetAttribute) == "function" then
									return bw:GetAttribute(bx)
								end
								return nil
							end)
							if ok then
								return by
							end
							return nil
						end
						function bu.SafeSetAttribute(bw, bx, by)
							if bw == nil then
								return _F
							end
							local ok = _pc(function()
								if type(bw.SetAttribute) == "function" then
									bw:SetAttribute(bx, by)
								end
							end)
							return ok
						end
						function bu.Trim(bw)
							if type(bw) ~= "string" then
								return _ts(bw or ""):match("^%s*(.-)%s*$") or ""
							end
							return bw:match("^%s*(.-)%s*$") or ""
						end
						function bu.Keys(bw)
							local bx = {}
							if type(bw) ~= "table" then
								return bx
							end
							for k, v in _pr(bw) do
								if v then
									_tin(bx, k)
								end
							end
							return bx
						end
						function bu.Contains(bw, bx)
							if type(bw) ~= "table" then
								return _F
							end
							for _, by in _ip(bw) do
								if by == bx then
									return _T
								end
							end
							return _F
						end
						function bu.FormatDuration(bw)
							local s = _mx(0, _mf(_tn(bw) or 0))
							local m = _mf(s / 60)
							local r = s % 60
							if m > 0 then
								return _sf("%dm %02ds", m, r)
							end
							return _sf("%ds", r)
						end
						function bu.FormatCoords(bw)
							if not bw then
								return "none"
							end
							return _sf("%.0f, %.0f, %.0f", bw.X or 0, bw.Y or 0, bw.Z or 0)
						end
						function bu.GetFlag(bw, bx)
							if type(aY.getFlag) == "function" then
								local ok, by = _pc(aY.getFlag, bw, nil)
								if ok and by ~= nil then
									return by
								end
							end
							if type(a2) == "table" and a2[bw] ~= nil then
								return a2[bw]
							end
							if aZ and type(aZ.Flags) == "table" and aZ.Flags[bw] ~= nil then
								return aZ.Flags[bw]
							end
							if
								aZ
								and type(aZ.Options) == "table"
								and type(aZ.Options[bw]) == "table"
								and aZ.Options[bw].Value ~= nil
							then
								return aZ.Options[bw].Value
							end
							if
								aZ
								and type(aZ.Toggles) == "table"
								and type(aZ.Toggles[bw]) == "table"
								and aZ.Toggles[bw].Value ~= nil
							then
								return aZ.Toggles[bw].Value
							end
							return bx
						end
						function bu.SetFlagValue(bw, bx)
							a2[bw] = bx
							if RT.Caches.setValueGuard[bw] then
								return
							end
							RT.Caches.setValueGuard[bw] = _T
							local ok = _pc(function()
								if aZ and type(aZ.Options) == "table" and type(aZ.Options[bw]) == "table" then
									local by = aZ.Options[bw]
									if type(by.SetValue) == "function" and by.Value ~= bx then
										by:SetValue(bx)
									end
								elseif aZ and type(aZ.Toggles) == "table" and type(aZ.Toggles[bw]) == "table" then
									local by = aZ.Toggles[bw]
									if type(by.SetValue) == "function" and by.Value ~= bx then
										by:SetValue(bx)
									end
								end
							end)
							RT.Caches.setValueGuard[bw] = nil
							if not ok then
								a2[bw] = bx
							end
						end
						function bu.CanAttachFlag(bw)
							if not aZ or type(aZ.Options) ~= "table" then
								return _F
							end
							return aZ.Options[bw] == nil and (not aZ.Toggles or aZ.Toggles[bw] == nil)
						end
						function bu.TrackConn(bw, bx)
							if RT.Conns[bw] then
								bu.DisconnectConn(RT.Conns[bw])
								RT.Conns[bw] = nil
							end
							if bx ~= nil then
								RT.Conns[bw] = bx
							end
							return bx
						end
						function bu.DisconnectConn(bw)
							if bw == nil then
								return
							end
							if
								_tf(bw) == "RBXScriptConnection" or (
									type(bw) == "table" and type(bw.Disconnect) == "function"
								)
							then
								_pc(function()
									bw:Disconnect()
								end)
							end
						end
						function bu.ClearConn(bw)
							if RT.Conns[bw] then
								bu.DisconnectConn(RT.Conns[bw])
								RT.Conns[bw] = nil
							end
						end
						function bu.ConnectGuardedSignal(bw, bx, by, fn)
							if bx == nil or type(by) ~= "string" or type(fn) ~= "function" then
								return nil
							end
							local bz, bA = _pc(function()
								return bx[by]
							end)
							if not bz or not bA or type(bA.Connect) ~= "function" then
								return nil
							end
							local bB, bC = _pc(function()
								return bA:Connect(fn)
							end)
							if bB and bC then
								return bu.TrackConn(bw, bC)
							end
							return nil
						end
						function bu.GetCharacter()
							if type(aY.getCharacter) == "function" then
								local ok, ch = _pc(aY.getCharacter)
								if ok and ch then
									return ch
								end
							end
							if not be then
								return nil
							end
							local ok, ch = _pc(function()
								return be.Character
							end)
							return ok and ch or nil
						end
						function bu.GetRoot()
							if type(aY.getRoot) == "function" then
								local ok, r = _pc(aY.getRoot)
								if ok and r then
									return r
								end
							end
							local ch = bu.GetCharacter()
							if not ch then
								return nil
							end
							local bw = bu.SafeFindChild(ch, "HumanoidRootPart")
							if bw then
								return bw
							end
							local bx, by = _pc(function()
								return ch.PrimaryPart
							end)
							return bx and by or nil
						end
						function bu.GetHumanoid()
							if type(aY.getHumanoid) == "function" then
								local ok, h = _pc(aY.getHumanoid)
								if ok and h then
									return h
								end
							end
							local ch = bu.GetCharacter()
							return ch and bu.SafeFindChildOfClass(ch, "Humanoid") or nil
						end
						function bu.IsAlive()
							local ch = bu.GetCharacter()
							local bw = bu.GetHumanoid()
							local bx = bu.GetRoot()
							if not ch or not bw or not bx then
								return _F
							end
							local by, hp = _pc(function()
								return bw.Health
							end)
							return by and type(hp) == "number" and hp > 0
						end
						function bu.GetHpPercent()
							local bw = bu.GetHumanoid()
							if not bw then
								return 100
							end
							local ok, bx = _pc(function()
								local by = _mx(_tn(bw.MaxHealth) or 1, 1)
								return (_tn(bw.Health) or 0) / by * 100
							end)
							return ok and bx or 100
						end
						function bu.GetPlayerGui()
							if not be then
								return nil
							end
							return bu.SafeFindChild(be, "PlayerGui")
						end
						function bu.GetBackpack()
							if not be then
								return nil
							end
							return bu.SafeFindChildOfClass(be, "Backpack")
						end
						function bu.ZeroPartVelocity(bw)
							if not bw then
								return
							end
							_pc(function()
								bw.AssemblyLinearVelocity = _V3.zero
							end)
							_pc(function()
								if bw.AssemblyAngularVelocity ~= nil then
									bw.AssemblyAngularVelocity = _V3.zero
								end
							end)
						end
						function bu.PosOf(bw)
							if bw == nil then
								return nil
							end
							local t = _tf(bw)
							if t == "Vector3" then
								return bw
							elseif t == "CFrame" then
								return bw.Position
							elseif t == "Instance" then
								local bx, by = _pc(function()
									if bw:IsA("Player") then
										local ch = bw.Character
										if not ch then
											return nil
										end
										bw = ch
									end
									if bw:IsA("BasePart") then
										return bw.Position
									elseif bw:IsA("Attachment") then
										return bw.WorldPosition
									elseif bw:IsA("Model") then
										local bz = bu.SafeFindChild(bw, "HumanoidRootPart")
										if bz and bz:IsA("BasePart") then
											return bz.Position
										end
										if bw.PrimaryPart and bw.PrimaryPart:IsA("BasePart") then
											return bw.PrimaryPart.Position
										end
										local bA, cf = _pc(bw.GetPivot, bw)
										if bA and cf then
											return cf.Position
										end
									end
									local bp = bu.SafeFindFirstChildWhichIsA(bw, "BasePart", _T)
									return bp and bp.Position or nil
								end)
								if bx then
									return by
								end
							elseif type(bw) == "table" and bw.Position then
								return bw.Position
							end
							return nil
						end
						function bu.RootOf(bw)
							if _tf(bw) ~= "Instance" then
								return nil
							end
							local ok, bx = _pc(function()
								if bw:IsA("BasePart") then
									return bw
								end
								local by = bu.SafeFindChild(bw, "HumanoidRootPart")
								if by then
									return by
								end
								return bw.PrimaryPart or bu.SafeFindFirstChildWhichIsA(bw, "BasePart", _T)
							end)
							return ok and bx or nil
						end
						function bu.Away(bw)
							local bx = bu.GetRoot()
							local by = bu.PosOf(bw)
							if not bx or not by then
								return math.huge
							end
							local ok, bz = _pc(function()
								return (by - bx.Position).Magnitude
							end)
							return ok and bz or math.huge
						end
						function bu.Nearest(bw, bx, by, bz)
							if type(bw) ~= "table" then
								return nil, math.huge
							end
							local bA = by
							if not bA then
								local bB = bu.GetRoot()
								bA = bB and bB.Position or nil
							end
							if not bA then
								return nil, math.huge
							end
							local bB = nil
							local bC = bz or math.huge
							for _, bD in _ip(bw) do
								local bE = bx and bx(bD) or bu.PosOf(bD)
								if bE then
									local d = (bE - bA).Magnitude
									if d < bC then
										bC = d
										bB = bD
									end
								end
							end
							return bB, bC
						end
						function bu.ByDistance(bw, bx, by)
							local bz = by
							if not bz then
								local bA = bu.GetRoot()
								bz = bA and bA.Position or nil
							end
							if type(bw) ~= "table" or not bz then
								return {}
							end
							local bA = {}
							for _, bB in _ip(bw) do
								local bC = bx and bx(bB) or bu.PosOf(bB)
								if bC then
									_tin(bA, { item = bB, dist = (bC - bz).Magnitude })
								end
							end
							table.sort(bA, function(a, b)
								return a.dist < b.dist
							end)
							local bB = {}
							for i, bC in _ip(bA) do
								bB[i] = bC.item
							end
							return bB
						end
						function bu.WaitUntil(bw, bx, by, bz, bA)
							local bB = os.clock()
							local bC = _tn(bx) or 5
							local bD = _mx(0.03, _tn(by) or 0.1)
							local bE = _mx(1, _tn(bA) or math.ceil(bC / bD) + 4)
							local bF = 0
							while bF < bE and (os.clock() - bB) < bC do
								if S.Unloaded then
									return nil
								end
								if bz and not bz() then
									return nil
								end
								local ok, bG = _pc(bw)
								if ok and bG then
									return bG
								end
								bF += 1
								_tkw(bD)
							end
							return nil
						end
						function bu.FindRemote(bw)
							if type(bw) ~= "string" or bw == "" then
								return nil
							end
							local bx = RT.Caches.remotes[bw]
							if bx and _tf(bx) == "Instance" and bx.Parent then
								return bx
							end
							if type(aY.findRemote) == "function" then
								local ok, by = _pc(aY.findRemote, bw)
								if ok and by then
									RT.Caches.remotes[bw] = by
									return by
								end
							end
							if not a6 then
								return nil
							end
							local by = bu.SafeFindChild(a6, bw, _T)
							if by and (by:IsA("RemoteEvent") or by:IsA("RemoteFunction")) then
								RT.Caches.remotes[bw] = by
								return by
							end
							return nil
						end
						function bu.FireCloverRemote(bw, bx)
							if type(aY.fireCloverRemote) == "function" then
								local ok, by = _pc(aY.fireCloverRemote, bw, bx)
								if ok then
									return by
								end
							end
							local by = bu.SafeFindChild(a6, "Remotes")
							if by then
								local bz = bu.SafeFindChild(by, bw == "Combat" and "Misc" or "Magic")
								if bz and bz:IsA("RemoteEvent") then
									local ok = _pc(bz.FireServer, bz, bx)
									return ok
								end
							end
							local bz = bu.FindRemote(bw)
							if bz and bz:IsA("RemoteEvent") then
								local ok = _pc(bz.FireServer, bz, bx)
								return ok
							end
							return _F
						end
						function bu.FireAnyRemote(bw, ...)
							local bx = bu.FindRemote(bw)
							if not bx then
								bu.NotifyOnce(
									"missing_rem_" .. _ts(bw),
									"Clover RPG",
									"Remote not present in live server: " .. _ts(bw),
									"Info",
									3
								)
								return _F, nil
							end
							local by = table.pack(...)
							if bx:IsA("RemoteEvent") then
								local ok, bz = _pc(function()
									bx:FireServer(table.unpack(by, 1, by.n))
								end)
								return ok, bz
							elseif bx:IsA("RemoteFunction") then
								local ok, bz = _pc(function()
									return bx:InvokeServer(table.unpack(by, 1, by.n))
								end)
								return ok, bz
							end
							return _F, nil
						end
						function bu.FireRequestMission(bw)
							local bx = bu.SafeFindChild(a6, "Systems")
							if bx then
								for _, by in _ip(bx:GetChildren()) do
									local bz = bu.SafeFindChild(by, "RequestMission")
									if bz then
										if bz:IsA("RemoteFunction") then
											local ok, bA = _pc(bz.InvokeServer, bz, bw)
											if ok then
												return _T, bA
											end
										elseif bz:IsA("RemoteEvent") then
											local ok = _pc(bz.FireServer, bz, bw)
											if ok then
												return _T, nil
											end
										end
									end
								end
							end
							return bu.FireAnyRemote("RequestMission", bw and bw.Rank or bw)
						end
						function bu.FirePromptSafe(bw)
							if _tf(bw) ~= "Instance" then
								return _F
							end
							local bx = bw:IsA("ProximityPrompt") and bw
								or bu.SafeFindFirstChildWhichIsA(bw, "ProximityPrompt", _T)
							if bx then
								local by, bz = _pc(function()
									return bx.Enabled
								end)
								if by and bz ~= _F then
									local bA = bu.ResolveExecGlobal("fireproximityprompt")
									if type(bA) == "function" then
										local ok = _pc(bA, bx)
										if ok then
											return _T
										end
									end
									if type(bx.InputHoldBegin) == "function" then
										local bB, bC = _pc(function()
											return _tn(bx.HoldDuration) or 0
										end)
										local bD = (bB and bC) or 0
										if bD <= 0.05 then
											_pc(function()
												bx:InputHoldBegin()
												bx:InputHoldEnd()
											end)
										else
											_tks(function()
												_pc(function()
													bx:InputHoldBegin()
												end)
												_tkw(_mn(bD, 1.5) + 0.05)
												_pc(function()
													bx:InputHoldEnd()
												end)
											end)
										end
										return _T
									end
								end
							end
							local cd = bw:IsA("ClickDetector") and bw
								or bu.SafeFindFirstChildWhichIsA(bw, "ClickDetector", _T)
							if cd then
								local by = bu.ResolveExecGlobal("fireclickdetector")
								if type(by) == "function" then
									local ok = _pc(by, cd)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function bu.TapKey(bw, bx)
							if not a_ or not bw then
								return
							end
							_pc(function()
								a_:SendKeyEvent(_T, bw, _F, game)
								if bx and bx > 0 then
									_tkw(bx)
								end
								a_:SendKeyEvent(_F, bw, _F, game)
							end)
						end
						function bu.ClickMouse(bw)
							if not a_ then
								return
							end
							_pc(function()
								a_:SendMouseButtonEvent(0, 0, bw or 0, _T, game, 1)
								_tkw(0.03)
								a_:SendMouseButtonEvent(0, 0, bw or 0, _F, game, 1)
							end)
						end
						function bu.EquipToolMatching(bw)
							local bx = bu.GetCharacter()
							if not bx then
								return nil
							end
							local by = bw and _ts(bw):lower() or nil
							local bz = bu.SafeFindChildOfClass(bx, "Tool")
							if bz and (not by or bz.Name:lower():find(by, 1, _T)) then
								return bz
							end
							local bA = bu.GetBackpack()
							local bB = bu.GetHumanoid()
							if bA then
								for _, bC in _ip(bA:GetChildren()) do
									if bC:IsA("Tool") and (not by or bC.Name:lower():find(by, 1, _T)) then
										if bB and type(bB.EquipTool) == "function" then
											_pc(bB.EquipTool, bB, bC)
										else
											_pc(function()
												bC.Parent = bx
											end)
										end
										return bC
									end
								end
							end
							return bz
						end
						function bu.SendWebhook(bw, bx)
							if type(aY.sendWebhook) == "function" then
								local ok, by = _pc(aY.sendWebhook, bw, bx)
								if ok then
									return by
								end
							end
							local by = bu.Trim(bu.GetFlag("CRHookUrl", ""))
							if #by == 0 or not by:find("^https?://") then
								return _F
							end
							local bz = bu.ResolveExecGlobal("syn")
							local bA = (type(bz) == "table" and bz.request)
								or bu.ResolveExecGlobal("http_request")
								or bu.ResolveExecGlobal("request")
							if type(bA) ~= "function" or not a9 then
								return _F
							end
							local bB, bC = _pc(
								a9.JSONEncode,
								a9,
								{
									embeds = {
										{ title = "[Katalyst - Clover RPG] " .. _ts(bw), description = _ts(bx), color = 65280 },
									},
								}
							)
							if not bB then
								return _F
							end
							local bD = _pc(
								bA,
								{ Url = by, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bC }
							)
							return bD
						end
					end
					local bw = {}
					local bx = {}
					local by = {}
					local bz = {}
					bt.Coordinator = bw
					bt.TargetFinder = bx
					bt.Travel = by
					bt.Combat = bz
					do
						function bw.Claim(bA, bB)
							local bC = RT.Coordinator
							bC.owner = bA
							bC.claimedAt = os.clock()
							if bB then
								for bD, bE in _pr(bC.farms) do
									if bD ~= bA then
										local bF = bu.GetFlag(bE, _F)
										if bF then
											bu.SetFlagValue(bE, _F)
										end
									end
								end
							end
						end
						function bw.Release(bA)
							local bB = RT.Coordinator
							if bA == nil or bB.owner == bA then
								bB.owner = nil
							end
						end
						function bw.IsOwner(bA)
							return RT.Coordinator.owner == nil or RT.Coordinator.owner == bA
						end
						function bw.GetActiveOwner()
							return RT.Coordinator.owner
						end
						function bx.GetContainers()
							return {
								bu.SafeFindChild(workspace, "FightableNPCS"),
								bu.SafeFindChild(workspace, "Mobs"),
								bu.SafeFindChild(workspace, "Entities"),
								bu.SafeFindChild(workspace, "Enemies"),
								bu.SafeFindChild(workspace, "Alive"),
								workspace,
							}
						end
						function bx.IsFightableDescendant(bA)
							local f = bu.SafeFindChild(workspace, "FightableNPCS")
							if not f or _tf(bA) ~= "Instance" then
								return _F
							end
							local ok, bB = _pc(bA.IsDescendantOf, bA, f)
							return ok and bB == _T
						end
						function bx.IsPlayerEntity(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							if bA:IsA("Player") then
								return bA ~= be
							end
							if a5 and type(a5.GetPlayerFromCharacter) == "function" then
								local ok, p = _pc(a5.GetPlayerFromCharacter, a5, bA)
								if ok and p ~= nil then
									return p ~= be
								end
							end
							return _F
						end
						function bx.PassesFactionFilter(bA)
							if not bu.GetFlag("CRSkipFaction", _F) then
								return _T
							end
							local bB = be and bu.SafeGetAttribute(be, "Faction")
							local bC = bu.SafeFindChild(bA, "Faction")
							if bC and bB ~= nil then
								local ok, bD = _pc(function()
									return _ts(bC.Value)
								end)
								if ok and bD == _ts(bB) then
									return _F
								end
							end
							local bD = bu.SafeGetAttribute(bA, "Faction")
							if bD ~= nil and bB ~= nil and _ts(bD) == _ts(bB) then
								return _F
							end
							return _T
						end
						function bx.IsHostile(bA)
							if not bu.GetFlag("CRMobHostile", _F) then
								return _T
							end
							if bx.IsFightableDescendant(bA) then
								return _T
							end
							local bB = bu.SafeGetAttribute(bA, "Hostile")
							if bB == _T then
								return _T
							end
							local bC = bu.SafeGetAttribute(bA, "Passive")
							if bC == _T then
								return _F
							end
							local bD = bA.Name:lower()
							if bD:find("npc", 1, _T) or bD:find("shop", 1, _T) or bD:find("trainer", 1, _T) then
								return _F
							end
							return _T
						end
						function bx.IsBossModel(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							if bu.SafeGetAttribute(bA, "Boss") == _T then
								return _T
							end
							local bB = bA.Name:lower()
							return bB:find("bael", 1, _T) ~= nil
								or bB:find("ifrit", 1, _T) ~= nil
								or bB:find("aldric", 1, _T) ~= nil
								or bB:find("dire wolf", 1, _T) ~= nil
								or bB:find("boss", 1, _T) ~= nil
						end
						function bx.GetDisplayName(bA)
							if not bA then
								return "unknown"
							end
							if be and (bA == be or bA == bu.GetCharacter()) then
								return "me"
							end
							if bx.IsPlayerEntity(bA) then
								return "a player"
							end
							return _ts(bA.Name)
						end
						function bx.ScanMobs(bA, bB, bC)
							local bD = {}
							local bE = {}
							local bF = bu.GetCharacter()
							local bG = bu.GetRoot()
							local bH = _tn(bC) or _tn(bu.GetFlag("CRFarmMaxRange", 2000)) or 2000
							local bI = type(bA) == "table" and next(bA) ~= nil
							for _, bJ in _ip(bx.GetContainers()) do
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if
											bK:IsA("Model")
											and not bE[bK]
											and bK ~= bF
											and not bx.IsPlayerEntity(bK)
										then
											local bL = bu.SafeFindChildOfClass(bK, "Humanoid")
											local bM = bu.RootOf(bK)
											if bL and bM then
												local bN, hp, bO = _pc(function()
													return bL.Health, bL.MaxHealth
												end)
												if bN and type(hp) == "number" and hp > 0 then
													local bP = bG and (bM.Position - bG.Position).Magnitude or 0
													if bP <= bH and bx.IsHostile(bK) and bx.PassesFactionFilter(bK) then
														local bQ = bx.IsBossModel(bK)
														local bR = _T
														if bI then
															bR = _F
															local bS = bK.Name:lower()
															for bT, bU in _pr(bA) do
																if
																	bU and (
																		bK.Name == bT or bS:find(_ts(bT):lower(), 1, _T)
																	)
																then
																	bR = _T
																	break
																end
															end
														end
														if bR and (not bB or bQ) then
															bE[bK] = _T
															_tin(
																bD,
																{
																	model = bK,
																	hum = bL,
																	root = bM,
																	dist = bP,
																	hp = hp,
																	maxHp = _tn(bO) or 100,
																	isBoss = bQ,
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
							local bJ = bu.GetFlag("CRFarmPriority", "Nearest")
							table.sort(bD, function(a, b)
								if bJ == "Lowest HP" then
									if _ma(a.hp - b.hp) > 1 then
										return a.hp < b.hp
									end
								elseif bJ == "Highest MaxHP" then
									if _ma(a.maxHp - b.maxHp) > 1 then
										return a.maxHp > b.maxHp
									end
								end
								return a.dist < b.dist
							end)
							return bD
						end
						function bx.CatalogLoadedMobs()
							local bA = {}
							local bB = {}
							for _, m in _ip(bq) do
								bB[m] = _T
								_tin(bA, m)
							end
							for _, bC in _ip(bx.ScanMobs(nil, _F, 10000)) do
								if bC.model and not bB[bC.model.Name] then
									bB[bC.model.Name] = _T
									_tin(bA, bC.model.Name)
								end
							end
							table.sort(bA)
							return bA
						end
						function bx.CatalogLoadedBosses()
							local bA = {}
							local bB = {}
							for _, b in _ip(br) do
								bB[b] = _T
								_tin(bA, b)
							end
							for _, bC in _ip(bx.ScanMobs(nil, _T, 25000)) do
								if bC.model and not bB[bC.model.Name] then
									bB[bC.model.Name] = _T
									_tin(bA, bC.model.Name)
								end
							end
							table.sort(bA)
							return bA
						end
						function bx.GetLiveBossKinds()
							local bA = {}
							local bB = {}
							for _, bC in _ip(bx.ScanMobs(nil, _T, 25000)) do
								if bC.model and not bB[bC.model.Name] then
									bB[bC.model.Name] = _T
									_tin(bA, bC.model.Name)
								end
							end
							table.sort(bA)
							return bA
						end
						function by.MoveStepToward(bA, bB)
							local bC = bu.GetRoot()
							if not bC or not bA then
								return _F
							end
							local bD = bC.Position
							local bE = bA - bD
							local bF = bE.Magnitude
							local bG = _tn(bB) or 18
							if bF <= bG then
								_pc(function()
									bC.CFrame = _cf(bA)
									bu.ZeroPartVelocity(bC)
								end)
								return _T
							end
							local bH = _mx(_tn(bu.GetFlag("CRTravelSpeed", 120)) or 120, 40)
							local bI = _mn(bF, _mx(8, bH * 0.14))
							local bJ = bD + bE.Unit * bI
							_pc(function()
								bC.CFrame = _CF.lookAt(bJ, bA)
								bu.ZeroPartVelocity(bC)
							end)
							return _F
						end
						function by.MoveToPosition(bA, bB)
							local bC = bu.GetRoot()
							if not bC or not bA then
								return _F
							end
							local bD = (type(bB) == "table" and _tn(bB.near)) or 18
							local bE = type(bB) == "table" and bB.keepGoing or nil
							local bF = (type(bB) == "table" and _tn(bB.timeout)) or 8
							local bG = (bC.Position - bA).Magnitude
							if bG <= bD then
								_pc(function()
									bC.CFrame = _cf(bA)
									bu.ZeroPartVelocity(bC)
								end)
								return _T
							end
							local bH = _mx(_tn(bu.GetFlag("CRTravelSpeed", 120)) or 120, 40)
							local bI = _mc(math.ceil(bG / (bH * 0.08)), 1, 60)
							local bJ = bC.Position
							local bK = os.clock()
							for i = 1, bI do
								if S.Unloaded or not bu.IsAlive() then
									return _F
								end
								if bE and not bE() then
									return _F
								end
								if (os.clock() - bK) >= bF then
									break
								end
								local bL = i / bI
								local bM = bJ:Lerp(bA, bL)
								_pc(function()
									bC.CFrame = _CF.lookAt(bM, bA)
									bu.ZeroPartVelocity(bC)
								end)
								_tkw(0.04)
							end
							return _T
						end
						function by.ComputeFarmPosition(bA)
							local bB = bA.Position
							local bC = _vn(bA.LookVector.X, 0, bA.LookVector.Z)
							local bD = _vn(bA.RightVector.X, 0, bA.RightVector.Z)
							local bE = bC.Magnitude > 0.01 and bC.Unit or _V3.zAxis
							local bF = bD.Magnitude > 0.01 and bD.Unit or _V3.xAxis
							local bG = bu.GetFlag("FarmMode", "Behind")
							local bH = _mx(1, _tn(bu.GetFlag("FarmDist", 6)) or 6)
							local bI
							if bG == "Above" then
								bI = bB + _vn(0, _mx(bH, 6), 0)
							elseif bG == "Below" then
								bI = bB - _vn(0, _mx(bH, 6), 0)
							elseif bG == "In Front" then
								bI = bB + bE * bH
							else
								bI = bB - bE * bH
							end
							local bJ = _tn(bu.GetFlag("CRFarmOffX", 0)) or 0
							local bK = (_tn(bu.GetFlag("FarmHeight", 0)) or 0) + (_tn(bu.GetFlag("CRFarmOffY", 0)) or 0)
							local bL = _tn(bu.GetFlag("CRFarmOffZ", 0)) or 0
							return bI + bF * bJ + _vn(0, bK, 0) + bE * bL
						end
						function by.PositionNearTarget(bA)
							local bB = bu.GetRoot()
							if not bB or not bA then
								return
							end
							local ok, bC = _pc(function()
								local bD = by.ComputeFarmPosition(bA.CFrame)
								local bE = (bB.Position - bD).Magnitude
								if bE > 45 then
									by.MoveStepToward(bD, 18)
								else
									bB.CFrame = _CF.lookAt(bD, bA.Position)
									bu.ZeroPartVelocity(bB)
								end
							end)
							if not ok and bC then
								bu.NotifyOnce("pos_near_err", "Positioning", _ts(bC), "Warning", 2)
							end
						end
						function by.CheckStuckAndRecover(bA)
							if not bu.GetFlag("CRStuckRecovery", _T) then
								return _F
							end
							local bB = bu.GetRoot()
							if not bB then
								return _F
							end
							local bC = RT.MobFSM
							if not bC.stuckAnchorPos then
								bC.stuckAnchorPos = bB.Position
								bC.stuckSince = bA
								return _F
							end
							local bD = (bB.Position - bC.stuckAnchorPos).Magnitude
							if bD > 4 then
								bC.stuckAnchorPos = bB.Position
								bC.stuckSince = bA
								return _F
							end
							if (bA - bC.stuckSince) >= 4.5 and (bA - bC.lastUnstuckAt) >= 4.0 then
								bC.lastUnstuckAt = bA
								bC.stuckSince = bA
								_pc(function()
									bB.CFrame = bB.CFrame + _vn(0, 6, 0)
									bu.ZeroPartVelocity(bB)
								end)
								return _T
							end
							return _F
						end
						function bz.PerformInstaKillScan(bA, bB)
							if not bu.GetFlag("CRInstaKill", _F) then
								return 0
							end
							local bC = bu.GetRoot()
							if not bC then
								return 0
							end
							local bD = _tn(bA) or _tn(bu.GetFlag("CRInstaKillRange", 60)) or 60
							local bE = _tn(bB) or _tn(bu.GetFlag("CRInstaKillThreshold", 25)) or 25
							local bF = 0
							local bG = bx.ScanMobs(nil, _F, bD)
							for _, bH in _ip(bG) do
								if bH.hum and bH.maxHp > 0 then
									local bI = (bH.hp / bH.maxHp) * 100
									if bI <= bE then
										local bJ = _pc(function()
											bH.hum.Health = 0
										end)
										if bJ then
											bF += 1
										end
									end
								end
							end
							return bF
						end
						function bz.RecordKill(bA, bB, bC)
							if not bA or not bA.model then
								return
							end
							local bD = bA.model
							if RT.MobFSM.activeKillsTracked[bD] then
								return
							end
							RT.MobFSM.activeKillsTracked[bD] = os.clock()
							a2.KillsCount = (_tn(a2.KillsCount) or 0) + 1
							if bB then
								a2.BaelKills = (_tn(a2.BaelKills) or 0) + 1
								if RT.Labels.BaelKills and RT.Labels.BaelKills.SetText then
									_pc(
										RT.Labels.BaelKills.SetText,
										RT.Labels.BaelKills,
										"Bael kills: " .. _ts(a2.BaelKills)
									)
								end
								if bu.GetFlag("CRBossWebhookAlert", _T) then
									bu.SendWebhook("Bael Killed", "Bael down (" .. _ts(a2.BaelKills) .. " kills)")
								end
							elseif bA.isBoss and bu.GetFlag("CRBossWebhookAlert", _T) then
								bu.SendWebhook("Boss Down", _ts(bD.Name) .. " killed")
							end
							if bC then
								a2.MissionsDone = (_tn(a2.MissionsDone) or 0) + 1
							end
							if bu.GetFlag("CRMobKillNotify", _F) then
								bu.Notify(
									"Kill Confirmed",
									bx.GetDisplayName(bD) .. " defeated (" .. _ts(a2.KillsCount) .. " total)",
									"Success",
									2
								)
							end
						end
						function bz.ExecuteCycle(bA, bB)
							if not bA or not bA.hum or not bA.root then
								return _F
							end
							local bC, hp, bD = _pc(function()
								return bA.hum.Health, bA.hum.MaxHealth
							end)
							if not bC or type(hp) ~= "number" then
								return _F
							end
							if hp <= 0 then
								bz.RecordKill(bA, bB and bB.isBael, bB and bB.isMission)
								return _F
							end
							by.PositionNearTarget(bA.root)
							if bu.GetFlag("CRAutoEquipWeapon", _F) then
								bu.EquipToolMatching(nil)
							end
							if bu.GetFlag("CRInstaKill", _F) then
								local bE = bu.GetRoot()
								if bE then
									local d = (bA.root.Position - bE.Position).Magnitude
									local bF = _tn(bu.GetFlag("CRInstaKillRange", 60)) or 60
									local bG = _tn(bu.GetFlag("CRInstaKillThreshold", 25)) or 25
									local bH = (hp / _mx(_tn(bD) or 1, 1)) * 100
									if d <= bF and bH <= bG then
										_pc(function()
											bA.hum.Health = 0
										end)
										bz.RecordKill(bA, bB and bB.isBael, bB and bB.isMission)
										return _T
									end
								end
							end
							if bu.GetFlag("CRAutoM1", _T) then
								bu.FireCloverRemote("Combat", "M1")
								bu.ClickMouse(0)
							end
							if bu.GetFlag("CRAutoHeavy", _F) then
								bu.FireCloverRemote("Combat", "Heavy")
								bu.TapKey(Enum.KeyCode.R, 0)
							end
							return _T
						end
					end
					local bA = {}
					local bB = {}
					bt.MobFarm = bA
					bt.Recovery = bB
					do
						function bB.SetRetreatSpot()
							local bC = bu.GetRoot()
							if not bC then
								bu.Notify("Recovery", "Character root not ready", "Warning", 3)
								return nil
							end
							a2.RetreatSpot = bC.Position
							if RT.Labels.RetreatSpot and RT.Labels.RetreatSpot.SetText then
								_pc(
									RT.Labels.RetreatSpot.SetText,
									RT.Labels.RetreatSpot,
									"Retreat spot: " .. bu.FormatCoords(bC.Position)
								)
							end
							bu.Notify("Recovery", "Saved retreat spot: " .. bu.FormatCoords(bC.Position), "Success", 3)
							return bC.Position
						end
						function bB.ClearRetreatSpot()
							a2.RetreatSpot = nil
							if RT.Labels.RetreatSpot and RT.Labels.RetreatSpot.SetText then
								_pc(RT.Labels.RetreatSpot.SetText, RT.Labels.RetreatSpot, "Retreat spot: none")
							end
							bu.Notify("Recovery", "Cleared retreat spot", "Info", 2)
						end
						function bB.CheckAndStep(bC)
							local bD = RT.RecoveryFSM
							if not bu.GetFlag("CRAutoRetreat", _F) or not bu.IsAlive() then
								if bD.retreating then
									bD.retreating = _F
									bD.phase = "IDLE"
									bD.status = "Ready"
								end
								return _F
							end
							local bE = bu.GetHpPercent()
							local bF = _tn(bu.GetFlag("CRRetreatAt", 25)) or 25
							local bG = _mx(bF + 5, _tn(bu.GetFlag("CRRetreatHealTo", 80)) or 80)
							local bH = _mx(3, _tn(bu.GetFlag("CRRetreatMaxWait", 12)) or 12)
							if not bD.retreating then
								if bE <= bF then
									bD.retreating = _T
									bD.retreatStartedAt = bC
									bD.phase = "RETREATING"
									bD.status = _sf("Retreating (%.0f%% HP)", bE)
									if (bC - bD.lastRetreatNotifyAt) > 5 then
										bD.lastRetreatNotifyAt = bC
										bu.Notify(
											"Recovery",
											"Backing off to heal (" .. _sf("%.0f%%", bE) .. ")",
											"Warning",
											2
										)
									end
								end
							else
								if bE >= bG then
									bD.retreating = _F
									bD.phase = "IDLE"
									bD.status = "Healed"
									return _F
								end
								if (bC - bD.retreatStartedAt) >= bH then
									bD.retreating = _F
									bD.phase = "IDLE"
									bD.status = "Nowhere safe to heal, fighting on"
									return _F
								end
							end
							if bD.retreating then
								local bI = bu.GetRoot()
								local bJ = a2.RetreatSpot or (bI and (bI.Position + _vn(0, 120, 0)))
								if bJ then
									by.MoveStepToward(bJ, 12)
								end
								bD.status = _sf("Healing %.0f%% / %.0f%%", bE, bG)
								return _T
							end
							return _F
						end
						function bB.IsRespawnUiVisible()
							local pg = bu.GetPlayerGui()
							if not pg then
								return _F
							end
							local ui = bu.SafeFindChild(pg, "rESPAWNui")
							local bC = ui and bu.SafeFindChild(ui, "Visual")
							local bD = bC and bu.SafeFindChild(bC, "Main")
							local bE = bD and bu.SafeFindChild(bD, "Buttons")
							local bF = bE and bu.SafeFindChild(bE, "Shrine")
							if bF then
								local ok, v = _pc(function()
									return bF.Visible
								end)
								return ok and v == _T
							end
							return _F
						end
						function bB.CleanupRespawnState()
							local bC = bu.GetCharacter()
							if bC then
								bu.SafeSetAttribute(bC, "DisableFallDamage", _F)
							end
							if a7 and type(a7.UnbindFromRenderStep) == "function" then
								_pc(a7.UnbindFromRenderStep, a7, "KH_RespawnInPlace")
							end
							RT.RecoveryFSM.respawnCleanupDone = _T
						end
						function bB.StepAutoRespawn(bC)
							if not bu.GetFlag("CRAutoRespawn", _F) then
								return
							end
							if (bC - RT.RecoveryFSM.lastRespawnAt) < 0.45 then
								return
							end
							if bB.IsRespawnUiVisible() then
								RT.RecoveryFSM.lastRespawnAt = bC
								local bD = bu.GetFlag("CRRespawnAt", "In Place")
								if bD == "Shrine" then
									bu.FireAnyRemote("Respawn", "Shrine")
								else
									bu.FireAnyRemote("Respawn", "InPlace")
								end
								RT.RecoveryFSM.status = "Respawning (" .. _ts(bD) .. ")"
							end
						end
						function bB.HookCharacter(bC)
							if not bC or RT.RecoveryFSM.lastDeathHookChar == bC then
								return
							end
							RT.RecoveryFSM.lastDeathHookChar = bC
							local bD = bu.SafeFindChildOfClass(bC, "Humanoid")
							if bD then
								bu.ConnectGuardedSignal("Recovery_HumDied", bD, "Died", function()
									local r = bu.SafeFindChild(bC, "HumanoidRootPart")
									if r then
										_pc(function()
											a2.LastDeathPos = r.Position
										end)
									end
									RT.RecoveryFSM.status = "Died"
								end)
								bu.ConnectGuardedSignal("Recovery_HumState", bD, "StateChanged", function(_, bE)
									if bE == Enum.HumanoidStateType.Dead then
										local r = bu.SafeFindChild(bC, "HumanoidRootPart")
										if r then
											_pc(function()
												a2.LastDeathPos = r.Position
											end)
										end
									end
								end)
							end
						end
						function bB.EnsureHooks()
							if not be then
								return
							end
							local bC = bu.GetCharacter()
							if bC then
								bB.HookCharacter(bC)
							end
							if not RT.Conns.Recovery_CharAdded then
								bu.ConnectGuardedSignal("Recovery_CharAdded", be, "CharacterAdded", function(bD)
									bB.HookCharacter(bD)
									if bu.GetFlag("CRDeathReturn", _F) and a2.LastDeathPos then
										_tks(function()
											_tkw(0.7)
											if
												not S.Unloaded
												and bu.GetFlag("CRDeathReturn", _F)
												and a2.LastDeathPos
											then
												by.MoveToPosition(a2.LastDeathPos, { near = 8, timeout = 6 })
											end
										end)
									end
								end)
							end
						end
						function bA.Step(bC)
							local bD = RT.MobFSM
							if not bu.GetFlag("CRMobFarm", _F) then
								if bD.phase ~= "IDLE" then
									bD.phase = "IDLE"
									bD.status = "Idle"
									bD.lastTargetModel = nil
									bw.Release("mobs")
								end
								return
							end
							if (bC - bD.lastStepAt) < 0.08 then
								return
							end
							bD.lastStepAt = bC
							bw.Claim("mobs", _F)
							if not bu.IsAlive() then
								bD.phase = "RESPAWNING"
								bD.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bC) then
								bD.phase = "RETREATING"
								bD.status = RT.RecoveryFSM.status
								return
							end
							bD.phase = "SCANNING"
							local bE = bu.GetFlag("CRMobPicks", {})
							local bF = bx.ScanMobs(bE, _F)
							local bG = bF[1]
							if not bG then
								bD.phase = "WAITING"
								bD.status = "Waiting for mobs"
								bD.lastTargetModel = nil
								return
							end
							bD.phase = "FIGHTING"
							bD.lastTargetModel = bG.model
							bD.lastTargetName = bG.model.Name
							bD.lastTargetHP = _mf(bG.hp)
							bD.lastTargetMaxHP = _mf(bG.maxHp)
							bD.status = _sf("Fighting %s (%d/%d)", bG.model.Name, bD.lastTargetHP, bD.lastTargetMaxHP)
							by.CheckStuckAndRecover(bC)
							bz.ExecuteCycle(bG, { isBael = _F, isMission = _F })
							bz.PerformInstaKillScan()
						end
					end
					local bC = {}
					bt.Bosses = bC
					do
						local bD = { Bael = bl }
						function bC.FindSpotForBoss(bE)
							local bF = bx.ScanMobs({ [bE] = _T }, _F, 30000)
							if bF[1] and bF[1].root then
								return bF[1].root.Position, bF[1]
							end
							if bD[bE] then
								return bD[bE], nil
							end
							local bG = bu.SafeFindChild(workspace, bE, _T)
							if bG then
								local p = bu.PosOf(bG)
								if p then
									return p, nil
								end
							end
							return nil, nil
						end
						function bC.FindNearestBossSpot()
							local bE = bu.GetFlag("CRBossPicks", {})
							local bF = bu.Keys(bE)
							if #bF == 0 then
								bF = br
							end
							local bG = nil
							local bH = nil
							local bI = math.huge
							local bJ = nil
							for _, bK in _ip(bF) do
								local bL, bM = bC.FindSpotForBoss(bK)
								if bL then
									local d = bu.Away(bL)
									if d < bI then
										bI = d
										bG = bL
										bH = bK
										bJ = bM
									end
								end
							end
							return bG, bH, bJ
						end
						function bC.GoToBael()
							if not bu.IsAlive() then
								bu.Notify("Bosses", "Character not ready", "Warning", 2)
								return _F
							end
							RT.BaelFSM.status = "Moving to Bael arena"
							return by.MoveToPosition(bl, { near = 12, timeout = 10 })
						end
						function bC.GoToNearestBoss()
							if not bu.IsAlive() then
								bu.Notify("Bosses", "Character not ready", "Warning", 2)
								return _F
							end
							local bE, bF = bC.FindNearestBossSpot()
							if not bE then
								bu.Notify("Bosses", "No boss spots found right now", "Info", 3)
								return _F
							end
							bu.Notify("Bosses", "Heading to " .. _ts(bF), "Info", 2)
							return by.MoveToPosition(bE, { near = 14, timeout = 10 })
						end
						function bC.UpdateUpNowLabel(bE)
							if (bE - RT.BossFSM.lastUpNowRefreshAt) < 2.0 then
								return
							end
							RT.BossFSM.lastUpNowRefreshAt = bE
							local bF = bx.GetLiveBossKinds()
							local bG = (#bF > 0) and ("Up now: " .. _tcc(bF, ", ")) or "Up now: none"
							RT.BossFSM.upNowText = bG
							if RT.Labels.BossUpNow and RT.Labels.BossUpNow.SetText then
								_pc(RT.Labels.BossUpNow.SetText, RT.Labels.BossUpNow, bG)
							end
						end
						function bC.StepBaelFarm(bE)
							local bF = RT.BaelFSM
							if not bu.GetFlag("CRBaelFarm", _F) then
								if bF.phase ~= "IDLE" then
									bF.phase = "IDLE"
									bF.status = "Idle"
									bF.lastTargetModel = nil
									bw.Release("bael")
									if RT.Labels.BaelStatus and RT.Labels.BaelStatus.SetText then
										_pc(RT.Labels.BaelStatus.SetText, RT.Labels.BaelStatus, "Status: Idle")
									end
								end
								return
							end
							if (bE - bF.lastStepAt) < 0.1 then
								return
							end
							bF.lastStepAt = bE
							bw.Claim("bael", _F)
							if not bu.IsAlive() then
								bF.phase = "RESPAWNING"
								bF.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bE) then
								bF.phase = "RETREATING"
								bF.status = RT.RecoveryFSM.status
								return
							end
							local bG = bx.ScanMobs({ Bael = _T }, _F, 30000)
							local bH = bG[1]
							if bH then
								bF.phase = "FIGHTING"
								bF.lastTargetModel = bH.model
								bF.status = _sf("Fighting Bael (%d/%d)", _mf(bH.hp), _mf(bH.maxHp))
								if RT.Labels.BaelStatus and RT.Labels.BaelStatus.SetText then
									_pc(RT.Labels.BaelStatus.SetText, RT.Labels.BaelStatus, "Status: Fighting Bael")
								end
								bz.ExecuteCycle(bH, { isBael = _T, isMission = _F })
							else
								bF.phase = "WAITING_SPAWN"
								bF.lastTargetModel = nil
								bF.status = "Waiting for Bael to spawn"
								if RT.Labels.BaelStatus and RT.Labels.BaelStatus.SetText then
									_pc(
										RT.Labels.BaelStatus.SetText,
										RT.Labels.BaelStatus,
										"Status: Waiting for Bael to spawn"
									)
								end
								if bu.GetFlag("CRBossArenaFallback", _T) and bu.Away(bl) > 60 then
									by.MoveStepToward(bl, 25)
								end
							end
						end
						function bC.StepBossFarm(bE)
							local bF = RT.BossFSM
							bC.UpdateUpNowLabel(bE)
							if not bu.GetFlag("CRBossFarm", _F) then
								if bF.phase ~= "IDLE" then
									bF.phase = "IDLE"
									bF.status = "Idle"
									bF.activeTargetModel = nil
									bw.Release("bosses")
								end
								return
							end
							if (bE - bF.lastStepAt) < 0.1 then
								return
							end
							bF.lastStepAt = bE
							bw.Claim("bosses", _F)
							if not bu.IsAlive() then
								bF.phase = "RESPAWNING"
								bF.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bE) then
								bF.phase = "RETREATING"
								bF.status = RT.RecoveryFSM.status
								return
							end
							local bG = bu.GetFlag("CRBossPicks", {})
							local bH = bx.ScanMobs(bG, _T, 30000)
							local bI = bH[1]
							if bI then
								bF.phase = "FIGHTING"
								bF.activeTargetModel = bI.model
								bF.status = _sf("Fighting %s (%d/%d)", bI.model.Name, _mf(bI.hp), _mf(bI.maxHp))
								bz.ExecuteCycle(
									bI,
									{ isBael = bI.model.Name:lower():find("bael", 1, _T) ~= nil, isMission = _F }
								)
							else
								bF.phase = "SEARCHING"
								bF.activeTargetModel = nil
								local bJ, bK = bC.FindNearestBossSpot()
								if bJ and bu.GetFlag("CRBossArenaFallback", _T) and bu.Away(bJ) > 50 then
									bF.status = "Moving to " .. _ts(bK or "boss spot")
									by.MoveStepToward(bJ, 25)
								else
									bF.status = "Waiting for bosses"
								end
							end
						end
						function bC.StepNearbyAlert(bE)
							if not bu.GetFlag("CRNearbyAlert", _F) then
								return
							end
							if (bE - RT.BossFSM.lastNearbyNotifyAt) < 1.5 then
								return
							end
							local bF = bu.GetRoot()
							if not bF or not a5 then
								return
							end
							local bG = _tn(bu.GetFlag("CRNearbyRange", 150)) or 150
							for _, p in _ip(a5:GetPlayers()) do
								if p ~= be and p.Character then
									local r = bu.SafeFindChild(p.Character, "HumanoidRootPart")
									if r then
										local d = (r.Position - bF.Position).Magnitude
										if d <= bG then
											RT.BossFSM.lastNearbyNotifyAt = bE
											local bH = bu.GetFlag("CRNearbyAction", "Notify")
											bu.Notify("Nearby Alert", _sf("%s is %.0fm away!", p.Name, d), "Warning", 4)
											if bH == "Retreat" then
												local bI = a2.RetreatSpot or (bF.Position + _vn(0, 140, 0))
												by.MoveStepToward(bI, 15)
											elseif bH == "Webhook" then
												bu.SendWebhook(
													"Nearby Player Alert",
													_sf("%s spotted %.0fm away", p.Name, d)
												)
											end
											break
										end
									end
								end
							end
						end
					end
					local bD = {}
					local bE = {}
					local bF = {}
					bt.Quests = bD
					bt.Missions = bE
					bt.Grimoire = bF
					local bG = { ready = _F, loot = {}, chests = {}, prompts = {}, stations = {}, conns = {} }
					local function bH(bI)
						if _tf(bI) ~= "Instance" then
							return
						end
						if bI:IsA("ProximityPrompt") or bI:IsA("ClickDetector") then
							bG.prompts[bI] = _T
						elseif bI:IsA("BasePart") then
							local n = bI.Name
							if n == "BigLootBag" or n == "Loot" or n:find("Drop", 1, _T) then
								bG.loot[bI] = _T
							elseif n == "Closed_Chest" then
								bG.chests[bI] = _T
							end
						elseif bI.Name == "Closed_Chest" then
							bG.chests[bI] = _T
						end
					end
					local function bI(bJ)
						bG.prompts[bJ] = nil
						bG.loot[bJ] = nil
						bG.chests[bJ] = nil
						bG.stations[bJ] = nil
					end
					local function bJ()
						if bG.ready or not workspace then
							return
						end
						bG.ready = _T
						_pc(function()
							for _, d in _ip(workspace:GetDescendants()) do
								bH(d)
							end
						end)
						if workspace.DescendantAdded then
							bu.TrackConn(
								"WS_Idx_Add",
								workspace.DescendantAdded:Connect(function(d)
									bH(d)
								end)
							)
						end
						if workspace.DescendantRemoving then
							bu.TrackConn(
								"WS_Idx_Rem",
								workspace.DescendantRemoving:Connect(function(d)
									bI(d)
								end)
							)
						end
					end
					do
						local bK = { "Premier", "S", "A", "B", "C", "D" }
						function bD.BuildQuestCatalog()
							if RT.QuestFSM.questDefs then
								return RT.QuestFSM.questDefs
							end
							local bL = {}
							local bM = bu.SafeFindChild(a6, "Modules")
							local bN = bM and bu.SafeFindChild(bM, "ClientNPCS")
							local bO = bN and bu.SafeFindChild(bN, "Quests")
							if bO then
								for _, bP in _ip(bO:GetChildren()) do
									for _, bQ in _ip(bP:GetChildren()) do
										bL[bQ.Name] = bQ
									end
								end
							end
							RT.QuestFSM.questDefs = bL
							return bL
						end
						function bD.FindAllTalkers()
							local bL = {}
							local bM = {}
							for _, bN in _ip({ "NPCS", "NPCs", "ClientNPCS" }) do
								local bO = bu.SafeFindChild(workspace, bN)
								if bO then
									for _, bP in _ip(bO:GetDescendants()) do
										if
											(bP:IsA("Model") or (bP:IsA("BasePart") and bP.Parent == bO)) and not bM[bP]
										then
											bM[bP] = _T
											_tin(bL, bP)
										end
									end
								end
							end
							return bL
						end
						function bD.FindChatObjects()
							bJ()
							local bL = {}
							local bM = {}
							for d in _pr(bG.prompts) do
								if _tf(d) ~= "Instance" or not d.Parent then
									bG.prompts[d] = nil
								else
									local bN = d.Parent
									if bN and (bN:IsA("Model") or bN:IsA("BasePart")) and not bM[bN] then
										bM[bN] = _T
										_tin(bL, bN)
									end
								end
							end
							return bL
						end
						local function bL(s)
							return _ts(s or ""):lower():gsub("[%s_%-%.%(%)%[%]]+", "")
						end
						function bD.FindNPCByName(bM)
							if type(bM) ~= "string" or bM == "" then
								return nil
							end
							local bN = bL(bM)
							local bO = {}
							for _, bP in _ip(bD.FindAllTalkers()) do
								local bQ = bP.Name
								if bQ == bM or bL(bQ) == bN or bQ:lower():find(bM:lower(), 1, _T) then
									_tin(bO, bP)
								end
							end
							if #bO > 0 then
								local bP = bu.Nearest(bO)
								if bP then
									return bP
								end
							end
							local bP = bu.SafeFindChild(workspace, bM, _T)
							if bP then
								return bP
							end
							local bQ = {}
							for _, bR in _ip(bD.FindChatObjects()) do
								local bS = bR.Name
								if bS == bM or bL(bS) == bN or bS:lower():find(bM:lower(), 1, _T) then
									_tin(bQ, bR)
								end
							end
							if #bQ > 0 then
								return bu.Nearest(bQ)
							end
							return nil
						end
						function bD.FindQuestNPCs()
							local bM = {}
							local bN = {}
							for _, bO in _ip(bs) do
								if not bN[bO] then
									bN[bO] = _T
									_tin(bM, bO)
								end
							end
							for bO, bP in _pr(bD.BuildQuestCatalog()) do
								if not bN[bO] then
									bN[bO] = _T
									_tin(bM, bO)
								end
								local bQ = bu.SafeGetAttribute(bP, "ReturnNPC")
								if type(bQ) == "string" and bQ ~= "" and not bN[bQ] then
									bN[bQ] = _T
									_tin(bM, bQ)
								end
							end
							for _, bO in _ip(bD.FindAllTalkers()) do
								if not bN[bO.Name] then
									bN[bO.Name] = _T
									_tin(bM, bO.Name)
								end
							end
							table.sort(bM)
							RT.QuestFSM.questNPCNames = bM
							return bM
						end
						function bD.IsPrerequisiteCompleted(bM)
							if not bu.GetFlag("CRQuestPrereqCheck", _T) or not bM then
								return _T
							end
							local bN = bu.SafeGetAttribute(bM, "Prerequisite")
							if type(bN) ~= "string" or bN == "" then
								return _T
							end
							local bO = bD.BuildQuestCatalog()
							local bP = bO[bN]
							if not bP then
								return _T
							end
							return bu.SafeGetAttribute(bP, "Completed") == _T
						end
						function bD.ParseObjectiveKeyword(bM)
							local bN = bu.Trim(bM)
							if bN == "" then
								return ""
							end
							local bO = bN:match("^[Ee]xterminate%s+(.+)$")
							if bO then
								return bu.Trim(bO)
							end
							local bP = bN:match("^[Pp]rove%s+(.+)$")
							if bP then
								return bu.Trim(bP)
							end
							local bQ = bN:match("^[Ll]earn how to%s+(.+)$")
							if bQ then
								return bu.Trim(bQ)
							end
							return bN
						end
						function bD.CheckQuestCooldown(bM)
							local bN = bM or bu.GetFlag("CRQuestGiver", "Old Roderick")
							local ok, bO = bu.FireAnyRemote("QuestCooldown", bN)
							if ok then
								RT.QuestFSM.lastCooldownAt = os.clock()
							end
							return ok, bO
						end
						function bD.TakeQuestFromSelected()
							local bM = bu.GetFlag("CRQuestGiver", "Old Roderick")
							local bN = bD.FindNPCByName(bM)
							local bO = bu.PosOf(bN)
							if not bO then
								bu.Notify("Quests", _ts(bM) .. " isn't loaded in workspace", "Info", 3)
								return _F
							end
							by.MoveToPosition(bO + _vn(0, 0, 3), { near = 6, timeout = 8 })
							bu.FirePromptSafe(bN)
							return _T
						end
						function bD.TryAdvanceDialogueUI()
							local pg = bu.GetPlayerGui()
							if not pg then
								return _F
							end
							local bM = bu.ResolveExecGlobal("getconnections")
							local bN = bu.ResolveExecGlobal("firesignal")
							local bO = _F
							for _, g in _ip(pg:GetChildren()) do
								local bP = g.Name:lower()
								if
									bP:find("dialog", 1, _T)
									or bP:find("quest", 1, _T)
									or bP:find("npc", 1, _T)
									or bP:find("talk", 1, _T)
								then
									for _, bQ in _ip(g:GetDescendants()) do
										if (bQ:IsA("TextButton") or bQ:IsA("ImageButton")) and bQ.Visible then
											local bR = ""
											_pc(function()
												bR = _ts(bQ.Text or ""):lower()
											end)
											local bS = bQ.Name:lower()
											if
												bR:find("accept", 1, _T)
												or bR:find("yes", 1, _T)
												or bR:find("sure", 1, _T)
												or bR:find("complete", 1, _T)
												or bR:find("turn in", 1, _T)
												or bR:find("okay", 1, _T)
												or bR:find("ok", 1, _T)
												or bR:find("continue", 1, _T)
												or bR:find("next", 1, _T)
												or bS:find("accept", 1, _T)
												or bS:find("yes", 1, _T)
												or bS:find("confirm", 1, _T)
											then
												if type(bM) == "function" then
													for _, bT in _ip({ "Activated", "MouseButton1Click" }) do
														local bU, bV = _pc(function()
															return bQ[bT]
														end)
														if bU and bV then
															local bW, bX = _pc(bM, bV)
															if bW and type(bX) == "table" then
																for _, bY in _ip(bX) do
																	_pc(function()
																		if type(bY.Fire) == "function" then
																			bY:Fire()
																		elseif type(bY.Function) == "function" then
																			bY.Function()
																		end
																	end)
																	bO = _T
																end
															end
														end
													end
												elseif type(bN) == "function" then
													_pc(bN, bQ.Activated)
													_pc(bN, bQ.MouseButton1Click)
													bO = _T
												end
											end
										end
									end
								end
							end
							return bO
						end
						function bD.DetectActiveObjective(bM)
							if be then
								for _, bN in _ip({ "QuestTarget", "QuestMob", "ActiveQuestTarget", "QuestObjective" }) do
									local bO = bu.SafeGetAttribute(be, bN)
									if type(bO) == "string" and #bu.Trim(bO) > 0 then
										return bD.ParseObjectiveKeyword(bO)
									end
								end
							end
							local bN = bD.BuildQuestCatalog()
							local bO = bM and bN[bM]
							if bO then
								for _, bP in _ip({ "Target", "Mob", "Enemy", "Objective", "QuestName" }) do
									local bQ = bu.SafeGetAttribute(bO, bP)
									if type(bQ) == "string" and #bu.Trim(bQ) > 0 then
										return bD.ParseObjectiveKeyword(bQ)
									end
								end
							end
							local pg = bu.GetPlayerGui()
							if pg then
								for _, g in _ip(pg:GetChildren()) do
									local gl = g.Name:lower()
									if
										gl:find("quest", 1, _T)
										or gl:find("hud", 1, _T)
										or gl:find("tracker", 1, _T)
									then
										for _, d in _ip(g:GetDescendants()) do
											if d:IsA("TextLabel") and d.Visible then
												local bP = bu.Trim(d.Text)
												local m = bP:match("[Dd]efeat%s+%d*/?%d*%s*([A-Za-z%s%-]+)")
													or bP:match("[Kk]ill%s+%d*/?%d*%s*([A-Za-z%s%-]+)")
													or bP:match("[Ee]xterminate%s+%d*/?%d*%s*([A-Za-z%s%-]+)")
													or bP:match("[Hh]unt%s+%d*/?%d*%s*([A-Za-z%s%-]+)")
												if m and #bu.Trim(m) >= 3 then
													return bu.Trim(m)
												end
											end
										end
									end
								end
							end
							return ""
						end
						function bD.StepAutoQuest(bM)
							local bN = RT.QuestFSM
							if not bu.GetFlag("CRAutoQuest", _F) then
								if bN.phase ~= "IDLE" then
									bN.phase = "IDLE"
									bN.status = "Idle"
									bw.Release("quests")
								end
								return
							end
							if (bM - bN.lastStepAt) < 0.25 then
								return
							end
							bN.lastStepAt = bM
							bw.Claim("quests", _F)
							if not bu.IsAlive() then
								bN.phase = "RESPAWNING"
								bN.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bM) then
								bN.phase = "RETREATING"
								bN.status = RT.RecoveryFSM.status
								return
							end
							local bO = bu.GetFlag("CRQuestGiver", "Old Roderick")
							local bP = bD.BuildQuestCatalog()
							local bQ = bP[bO]
							if bQ and not bD.IsPrerequisiteCompleted(bQ) then
								bN.status = "Waiting prerequisite for " .. _ts(bO)
							end
							if (bM - bN.lastCooldownAt) >= 4.0 then
								bN.lastCooldownAt = bM
								bu.FireAnyRemote("QuestCooldown", bO)
								bu.FireAnyRemote("Quest", bO)
							end
							local bR = bu.GetFlag("CRQuestPick", "")
							local bS = bD.ParseObjectiveKeyword(bR)
							if #bS == 0 then
								bS = bD.DetectActiveObjective(bO)
							end
							bN.activeObjective = bS
							local bT = (#bS > 0) and { [bS] = _T } or nil
							local bU = bx.ScanMobs(bT, _F)
							if #bU == 0 and bT ~= nil then
								bU = bx.ScanMobs(nil, _F)
							end
							local bV = bD.FindNPCByName(bO)
							local bW = bu.PosOf(bV)
							if bV and bW and bu.Away(bW) > 16 and #bU == 0 then
								bN.phase = "MOVING_TO_NPC"
								bN.status = "Moving to " .. _ts(bO)
								by.MoveStepToward(bW + _vn(0, 0, 3), 10)
								return
							end
							if bV and bW and bu.Away(bW) <= 18 and (bM - bN.lastTalkAt) >= 1.5 then
								bN.lastTalkAt = bM
								bu.FirePromptSafe(bV)
								bD.TryAdvanceDialogueUI()
							elseif (bM - bN.lastTalkAt) < 3.0 then
								bD.TryAdvanceDialogueUI()
							end
							if bU[1] then
								bN.phase = "CLEARING_TARGETS"
								bN.status = "Quest target: " .. _ts(bU[1].model.Name)
								bz.ExecuteCycle(bU[1], { isBael = _F, isMission = _F })
							else
								bN.phase = "TAKING_QUEST"
								bN.status = "Waiting for quest targets (" .. _ts(bO) .. ")"
							end
						end
						function bE.HookEvents()
							if RT.MissionFSM.missionHooked then
								return
							end
							RT.MissionFSM.missionHooked = _T
							local bM = bu.SafeFindChild(a6, "Systems")
							if not bM then
								return
							end
							for _, bN in _ip(bM:GetChildren()) do
								local bO = bu.SafeFindChild(bN, "RequestMission")
								if bO and bO:IsA("RemoteEvent") then
									bu.ConnectGuardedSignal("Mission_" .. bN.Name, bO, "OnClientEvent", function(bP)
										if type(bP) ~= "table" then
											return
										end
										if bP.Action == "MarkMission" and bP.Pos then
											RT.MissionFSM.missionPos = _tf(bP.Pos) == "CFrame" and bP.Pos.Position
												or bP.Pos
										elseif bP.Action == "MarkNPC" and bP.Target then
											RT.MissionFSM.markedNPCs[bP.Target] = _T
										elseif bP.Action == "Cleanup" then
											RT.MissionFSM.missionOver = _T
										end
									end)
								end
							end
						end
						function bE.IsBirdSpawned()
							if not be then
								return _F
							end
							return bu.SafeGetAttribute(be, "BirdSpawned") == _T
						end
						function bE.IsInMissionInstance()
							if not be then
								return _F
							end
							return bu.SafeGetAttribute(be, "InMissionInstance") == _T
						end
						function bE.ResolveRankCandidates()
							local bM = bu.GetFlag("CRMissionRank", "Any")
							local bN = bu.GetFlag("CRKeepTickets", _F)
							if bM == "Best" or bM == "Any" then
								local bO = {}
								for _, r in _ip(bK) do
									if not (bN and r == "Premier") then
										_tin(bO, r)
									end
								end
								return bO
							end
							if bN and bM == "Premier" then
								return { "S", "A", "B", "C", "D" }
							end
							return { bM }
						end
						function bE.RequestNow()
							bE.HookEvents()
							local bM = bE.ResolveRankCandidates()
							for _, bN in _ip(bM) do
								local ok, bO = bu.FireRequestMission({ Action = "Request", Rank = bN })
								if ok then
									RT.MissionFSM.lastRequestAt = os.clock()
									RT.MissionFSM.status = "Requested rank " .. _ts(bN)
									if type(bO) == "table" and bO.Accepted then
										return _T, bN
									end
									return _T, bN
								end
							end
							return _F, nil
						end
						function bE.StepAutoMissions(bM)
							local bN = RT.MissionFSM
							if not bu.GetFlag("CRAutoMissions", _F) then
								if bN.phase ~= "IDLE" then
									bN.phase = "IDLE"
									bN.status = "Idle"
									bN.lastTargetModel = nil
									bw.Release("missions")
								end
								return
							end
							if (bM - bN.lastStepAt) < 0.25 then
								return
							end
							bN.lastStepAt = bM
							bE.HookEvents()
							bw.Claim("missions", _F)
							if not bu.IsAlive() then
								bN.phase = "RESPAWNING"
								bN.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bM) then
								bN.phase = "RETREATING"
								bN.status = RT.RecoveryFSM.status
								return
							end
							if not bE.IsInMissionInstance() then
								bN.missionOver = _F
								bN.lastTargetModel = nil
								if (bM - bN.lastRequestAt) >= 2.0 then
									bN.lastRequestAt = bM
									bN.startedAt = bM
									bN.phase = "REQUESTING_MISSION"
									local ok, bO = bE.RequestNow()
									bN.status = ok and ("Requested mission (" .. _ts(bO) .. ")")
										or "Waiting for mission bird"
								end
								return
							end
							local bO = _mx(60, _tn(bu.GetFlag("CRMissionMaxWait", 400)) or 400)
							if bN.startedAt > 0 and (bM - bN.startedAt) > bO then
								bN.phase = "TIMED_OUT"
								bN.status = "Mission timed out"
								return
							end
							if bN.missionOver then
								bN.phase = "COMPLETED"
								bN.status = "Mission finished"
								if bu.GetFlag("CRMissionWebhook", _F) then
									bu.SendWebhook(
										"Mission Done",
										"Bird mission cleared (" .. _ts(a2.MissionsDone) .. " done)"
									)
								end
								bN.missionOver = _F
								return
							end
							local bP = bx.ScanMobs(nil, _F, 15000)
							local bQ = bP[1]
							if bQ then
								bN.phase = "FIGHTING"
								bN.lastTargetModel = bQ.model
								bN.status = "Mission: fighting " .. _ts(bQ.model.Name)
								bz.ExecuteCycle(bQ, { isBael = _F, isMission = _T })
							elseif bN.missionPos and bu.Away(bN.missionPos) > 40 then
								bN.phase = "TRAVELING"
								bN.status = "Going to mission spot"
								by.MoveStepToward(bN.missionPos, 20)
							else
								bN.phase = "WAITING_TARGETS"
								bN.status = "Waiting for mission targets"
							end
						end
						function bF.GetStats()
							if not be then
								return 0, "None", 0
							end
							local bM = _tn(bu.SafeGetAttribute(be, "Level")) or 0
							local bN = _ts(bu.SafeGetAttribute(be, "Magic") or "None")
							local bO = _tn(bu.SafeGetAttribute(be, "MissionTickets")) or 0
							RT.GrimoireFSM.lastLevel = bM
							RT.GrimoireFSM.lastMagic = bN
							return bM, bN, bO
						end
						function bF.GoToTower()
							if not bu.IsAlive() then
								bu.Notify("Grimoire", "Character not ready", "Warning", 2)
								return _F
							end
							RT.GrimoireFSM.status = "Traveling to Grimoire Tower"
							return by.MoveToPosition(bm, { near = 10, timeout = 12 })
						end
						function bF.TriggerCeremony()
							local bM = bu.SafeFindChild(workspace, "NPCS") or bu.SafeFindChild(workspace, "NPCs")
							if bM then
								local bN = {}
								for _, bO in _ip(bM:GetDescendants()) do
									if bO:IsA("Model") and bu.SafeFindChild(bO, "HumanoidRootPart") then
										_tin(bN, bO)
									end
								end
								local bO = bu.Nearest(bN)
								if bO then
									bu.FirePromptSafe(bO)
								end
							end
							return bu.FireAnyRemote("GrimoireQuest")
						end
						function bF.StepGrimoireFarm(bM)
							local bN = RT.GrimoireFSM
							if not bu.GetFlag("CRGrimoireFarm", _F) then
								if bN.phase ~= "IDLE" then
									bN.phase = "IDLE"
									bN.status = "Idle"
									bw.Release("grimoire")
								end
								return
							end
							if (bM - bN.lastStepAt) < 0.6 then
								return
							end
							bN.lastStepAt = bM
							bw.Claim("grimoire", _F)
							if not bu.IsAlive() then
								bN.phase = "RESPAWNING"
								bN.status = "Waiting for respawn"
								return
							end
							local bO, bP = bF.GetStats()
							local bQ = bu.GetFlag("CRWantedMagic", {})
							local bR = _tn(bu.GetFlag("CRGrimoireLevel", 5)) or 5
							if bP ~= "" and bP ~= "None" then
								bu.SetFlagValue("CRAutoQuest", _F)
								bu.SetFlagValue("CRAutoMissions", _F)
								if type(bQ) == "table" and bQ[bP] then
									bN.phase = "GOT_WANTED"
									bN.status = "Got " .. bP .. "!"
									bu.Notify("Grimoire", "Katalyst: you got " .. bP, "Success", 5)
									if bu.GetFlag("CRGrimoireAutoStop", _T) then
										bu.SetFlagValue("CRGrimoireFarm", _F)
										bw.Release("grimoire")
									end
									return
								elseif bu.GetFlag("CRWipeOnMiss", _F) and bO <= 20 then
									if (bM - bN.lastWipeAt) >= 4.0 then
										bN.lastWipeAt = bM
										bN.phase = "WIPING"
										bN.status = "Wiping (" .. bP .. " not wanted)"
										bu.FireAnyRemote("Wipe")
									end
									return
								else
									bN.phase = "MISSED"
									bN.status = "Got " .. bP .. " (keep or wipe)"
									return
								end
							end
							if bO >= bR then
								bu.SetFlagValue("CRAutoMissions", _F)
								if bu.Away(bm) > 30 then
									bN.phase = "TRAVELING_TOWER"
									bN.status = "Going to the grimoire tower"
									by.MoveStepToward(bm, 18)
								else
									bN.phase = "CEREMONY"
									bN.status = "Doing the grimoire ceremony"
									if (bM - bN.lastCeremonyAt) >= 2.0 then
										bN.lastCeremonyAt = bM
										bF.TriggerCeremony()
									end
								end
								return
							end
							local bS = bu.GetFlag("CRGrimoireLevelMethod", "Quests")
							bN.phase = "LEVELING"
							bN.status = _sf("Level %d/%d (%s)", bO, bR, bS)
							if bS == "Missions" then
								if not bE.IsInMissionInstance() then
									if (bM - RT.MissionFSM.lastRequestAt) >= 2.5 then
										RT.MissionFSM.lastRequestAt = bM
										bE.RequestNow()
									end
								else
									local bT = bx.ScanMobs(nil, _F, 15000)
									if bT[1] then
										bz.ExecuteCycle(bT[1], { isBael = _F, isMission = _T })
									end
								end
							elseif bS == "Quests" then
								local bT = bu.GetFlag("CRQuestGiver", "Old Roderick")
								local bU = bD.FindNPCByName(bT)
								local bV = bu.PosOf(bU)
								local bW = bx.ScanMobs(nil, _F)
								if bU and bV and bu.Away(bV) > 18 and #bW == 0 then
									by.MoveStepToward(bV + _vn(0, 0, 3), 10)
								elseif bU and bV and bu.Away(bV) <= 18 then
									bu.FirePromptSafe(bU)
								end
								if bW[1] then
									bz.ExecuteCycle(bW[1], { isBael = _F, isMission = _F })
								end
							else
								local bT = bx.ScanMobs(nil, _F)
								if bT[1] then
									bz.ExecuteCycle(bT[1], { isBael = _F, isMission = _F })
								end
							end
						end
					end
					local bK = {}
					bt.Gather = bK
					do
						function bK.GetNodePosKey(bL)
							if not bL then
								return ""
							end
							return _sf("%.0f_%.0f_%.0f", bL.X, bL.Y, bL.Z)
						end
						function bK.ClearCooldowns()
							table.clear(RT.GatherFSM.nodeCooldowns)
							bu.Notify("Gathering", "Cleared node cooldown cache", "Info", 2)
						end
						function bK.FindProfessionNodes(bL, bM)
							local bN = {}
							local pn = bu.SafeFindChild(workspace, "ProfessionNodes")
							local bO = pn and bu.SafeFindChild(pn, bL)
							if not bO then
								return bN
							end
							local bP = bu.Trim(bM):lower()
							local bQ = os.clock()
							for _, bR in _ip(bO:GetChildren()) do
								local bS = bu.PosOf(bR)
								if bS then
									local bT = bK.GetNodePosKey(bS)
									local bU = RT.GatherFSM.nodeCooldowns[bT] or 0
									local bV = (#bP == 0) or bR.Name:lower():find(bP, 1, _T) ~= nil
									if bV and bU <= bQ then
										_tin(bN, { inst = bR, pos = bS, key = bT, name = bR.Name, kind = bL })
									end
								end
							end
							return bu.ByDistance(bN, function(bR)
								return bR.pos
							end)
						end
						function bK.FindNearbyNode(bL, bM)
							if not bL then
								return nil
							end
							local bN = _tn(bM) or 10
							for _, bO in _ip({ "Crops", "Ores" }) do
								local bP = bK.FindProfessionNodes(bO, "")
								for _, bQ in _ip(bP) do
									if (bQ.pos - bL).Magnitude <= bN then
										return bQ
									end
								end
							end
							return nil
						end
						function bK.EnsureGatherTool(bL)
							local bM = (bL == "Ores") and "Pickaxe" or "Sickle"
							local bN = bu.EquipToolMatching(bM)
							if bN and bN.Name:lower():find(bM:lower(), 1, _T) then
								RT.GatherFSM.toolBuyFailCount = 0
								return bN
							end
							if bu.GetFlag("CRGatherAutoBuyTools", _F) and RT.GatherFSM.toolBuyFailCount < 3 then
								bu.FireAnyRemote("ShopEvent", bM, 1)
								local bO = bu.EquipToolMatching(bM)
								if bO and bO.Name:lower():find(bM:lower(), 1, _T) then
									RT.GatherFSM.toolBuyFailCount = 0
									return bO
								end
								RT.GatherFSM.toolBuyFailCount += 1
							end
							local bO = os.clock()
							if (bO - RT.GatherFSM.lastToolWarnAt) >= 8.0 then
								RT.GatherFSM.lastToolWarnAt = bO
								bu.Notify(
									"Gathering",
									"Couldn't get a " .. bM:lower() .. " (not enough Marks?)",
									"Warning",
									3
								)
							end
							return nil
						end
						function bK.StepProfession(bL, bM, bN, bO)
							local bP = RT.GatherFSM
							if not bu.GetFlag(bN, _F) then
								if bw.GetActiveOwner() == bO then
									bw.Release(bO)
								end
								return
							end
							local bQ = (bM == "Ores") and "lastMineAt" or "lastHarvestAt"
							if (bL - bP[bQ]) < 0.35 then
								return
							end
							bP[bQ] = bL
							bw.Claim(bO, _F)
							if not bu.IsAlive() then
								bP.phase = "RESPAWNING"
								bP.status = "Waiting for respawn"
								return
							end
							if bB.CheckAndStep(bL) then
								bP.phase = "RETREATING"
								bP.status = RT.RecoveryFSM.status
								return
							end
							local bR = bu.GetFlag("CRGatherPick", "")
							local bS = bK.FindProfessionNodes(bM, bR)
							local bT = bS[1]
							if not bT then
								bP.phase = "SEARCHING"
								bP.status = "No ready " .. bM:lower() .. " nearby"
								return
							end
							bK.EnsureGatherTool(bM)
							bP.lastNodeName = bT.name
							local bU = bu.Away(bT.pos)
							if bU > 8 then
								bP.phase = "TRAVELING"
								bP.status = "Going to " .. _ts(bT.name)
								by.MoveStepToward(bT.pos + _vn(0, 0, 2), 8)
								return
							end
							bP.phase = "GATHERING"
							bP.status = (bM == "Ores" and "Mining " or "Harvesting ") .. _ts(bT.name)
							bu.FirePromptSafe(bT.inst)
							bu.ClickMouse(0)
							a2.GatheredCount = (_tn(a2.GatheredCount) or 0) + 1
							local cd = _mx(1, _tn(bu.GetFlag("CRNodeCooldownSec", 25)) or 25)
							bP.nodeCooldowns[bT.key] = bL + cd
						end
						function bK.StepMinigame(bL)
							local bM = RT.MinigameFSM
							if not bu.GetFlag("CRAutoMinigame", _F) then
								if bM.phase ~= "IDLE" then
									bM.phase = "IDLE"
									bM.status = "Idle"
								end
								return
							end
							local delay = _mx(0.03, _tn(bu.GetFlag("CRMinigameDelay", 0.08)) or 0.08)
							if (bL - bM.lastTriggerAt) < delay then
								return
							end
							local pg = bu.GetPlayerGui()
							if not pg then
								return
							end
							local bN = bu.SafeFindChild(pg, "HarvestRings")
							local bO = bu.SafeFindChild(pg, "HarvestTiming")
							if bN or bO then
								bM.lastTriggerAt = bL
								bM.phase = "ACTIVE"
								bM.status = "Completing gather minigame"
								bu.ClickMouse(0)
								bu.TapKey(Enum.KeyCode.E, 0)
								bM.wins += 1
							elseif bM.phase ~= "IDLE" then
								bM.phase = "IDLE"
								bM.status = "Idle"
							end
						end
						function bK.LootNearbyNow()
							local bL = bu.GetRoot()
							if not bL then
								return 0
							end
							bJ()
							bu.FireAnyRemote("collect")
							local bM = _tn(bu.GetFlag("CRLootRadius", 45)) or 45
							local bN = bu.GetFlag("CRLootCorpses", _T)
							local bO = 0
							local bP = os.clock()
							for bQ in _pr(bG.prompts) do
								if _tf(bQ) ~= "Instance" or not bQ.Parent then
									bG.prompts[bQ] = nil
								elseif bQ:IsA("ProximityPrompt") then
									local bR, en = _pc(function()
										return bQ.Enabled
									end)
									local bS = bQ.Parent
									if bR and en and bS then
										local bT = bS.Name
										local bU = bT == "BigLootBag" or bT == "Loot" or bT:find("Drop", 1, _T) ~= nil
										local bV = bN and bS:IsA("Model") and bx.IsFightableDescendant(bS)
										if bU or bV then
											local bW = bu.PosOf(bS)
											if bW and (bW - bL.Position).Magnitude <= bM then
												local bX = RT.LootFSM.promptCooldowns[bQ] or 0
												if (bP - bX) >= 0.8 then
													RT.LootFSM.promptCooldowns[bQ] = bP
													if bu.FirePromptSafe(bQ) then
														bO += 1
														RT.LootFSM.lootedCount += 1
													end
												end
											end
										end
									end
								end
							end
							for bQ in _pr(bG.loot) do
								if _tf(bQ) ~= "Instance" or not bQ.Parent then
									bG.loot[bQ] = nil
								elseif (bQ.Position - bL.Position).Magnitude <= bM then
									local bR = RT.LootFSM.promptCooldowns[bQ] or 0
									if (bP - bR) >= 0.8 then
										RT.LootFSM.promptCooldowns[bQ] = bP
										if bu.FirePromptSafe(bQ) then
											bO += 1
											RT.LootFSM.lootedCount += 1
										end
									end
								end
							end
							return bO
						end
						function bK.StepAutoLoot(bL)
							local bM = RT.LootFSM
							if not bu.GetFlag("CRAutoLoot", _F) then
								if bM.phase ~= "IDLE" then
									bM.phase = "IDLE"
									bM.status = "Idle"
								end
								return
							end
							if (bL - bM.lastStepAt) < 0.35 then
								return
							end
							bM.lastStepAt = bL
							bM.phase = "LOOTING"
							local bN = bK.LootNearbyNow()
							bM.status = bN > 0 and ("Looted " .. _ts(bN) .. " nearby") or "Scanning loot"
						end
						function bK.StepChestFarm(bL)
							local bM = RT.ChestFSM
							if not bu.GetFlag("CRChestFarm", _F) then
								if bM.phase ~= "IDLE" then
									bM.phase = "IDLE"
									bM.status = "Idle"
									bw.Release("chests")
								end
								return
							end
							if (bL - bM.lastStepAt) < 0.35 then
								return
							end
							bM.lastStepAt = bL
							bw.Claim("chests", _F)
							if not bu.IsAlive() then
								bM.phase = "RESPAWNING"
								bM.status = "Waiting for respawn"
								return
							end
							bJ()
							local bN = _tn(bu.GetFlag("CRChestMaxDist", 2500)) or 2500
							local bO = {}
							for bP in _pr(bG.chests) do
								if _tf(bP) ~= "Instance" or not bP.Parent then
									bG.chests[bP] = nil
								else
									local bQ = bM.chestCooldowns[bP] or 0
									if bQ <= bL then
										local bR = bu.PosOf(bP)
										if bR and bu.Away(bR) <= bN then
											_tin(bO, { inst = bP, pos = bR })
										end
									end
								end
							end
							local bP = bu.ByDistance(bO, function(c)
								return c.pos
							end)
							local bQ = bP[1]
							if not bQ then
								bM.phase = "SEARCHING"
								bM.status = "No closed chests in range"
								return
							end
							if bu.Away(bQ.pos) > 8 then
								bM.phase = "TRAVELING"
								bM.status = "Going to chest"
								by.MoveStepToward(bQ.pos + _vn(0, 2, 0), 8)
								return
							end
							bM.phase = "OPENING"
							bM.status = "Opening chest"
							bu.FirePromptSafe(bQ.inst)
							bM.chestCooldowns[bQ.inst] = bL + 30
							bM.openedCount += 1
							a2.GatheredCount = (_tn(a2.GatheredCount) or 0) + 1
						end
						function bK.StartRaceOnce()
							local bL = bu.GetFlag("CRRaceCourse", "Dewfall Dash Derby")
							RT.RaceFSM.lastStartAt = os.clock()
							RT.RaceFSM.racesStarted += 1
							RT.RaceFSM.activeCheckpointIdx = 1
							RT.RaceFSM.status = "Racing: " .. _ts(bL)
							return bu.FireAnyRemote("RacingRemote", "Start", bL)
						end
						function bK.QuitRace()
							RT.RaceFSM.phase = "IDLE"
							RT.RaceFSM.status = "Idle"
							return bu.FireAnyRemote("RacingRemote", "Quit")
						end
						function bK.StepAutoRace(bL)
							local bM = RT.RaceFSM
							if not bu.GetFlag("CRAutoRace", _F) then
								if bM.phase ~= "IDLE" then
									bK.QuitRace()
									bw.Release("race")
								end
								return
							end
							local delay = _mx(0.25, _tn(bu.GetFlag("CRRaceLoopDelay", 0.5)) or 0.5)
							if (bL - bM.lastStepAt) < delay then
								return
							end
							bM.lastStepAt = bL
							bw.Claim("race", _F)
							if not bu.IsAlive() then
								bM.phase = "RESPAWNING"
								bM.status = "Waiting for respawn"
								return
							end
							bM.phase = "RACING"
							local bN = bu.GetFlag("CRRaceCourse", "Dewfall Dash Derby")
							bM.status = "Broom Race: " .. _ts(bN)
							bu.FireAnyRemote("RacingRemote", "Start", bN)
							local bO = bu.SafeFindChild(workspace, "RaceCheckpoints")
								or bu.SafeFindChild(workspace, "Checkpoints")
								or bu.SafeFindChild(workspace, "BroomRace")
							if bO then
								local bP = bu.ByDistance(bO:GetChildren())
								if bP[1] then
									local bQ = bu.PosOf(bP[1])
									if bQ then
										by.MoveStepToward(bQ, 14)
									end
								end
							end
						end
					end
					do
						local function bL(bM, bN, bO)
							if not bM or not bu.CanAttachFlag(bN) then
								return nil
							end
							return bM:AddToggle(bN, bO)
						end
						local function bM(bN, bO, bP)
							if not bN or not bu.CanAttachFlag(bO) then
								return nil
							end
							return bN:AddSlider(bO, bP)
						end
						local function bN(bO, bP, bQ)
							if not bO or not bu.CanAttachFlag(bP) then
								return nil
							end
							return bO:AddDropdown(bP, bQ)
						end
						local function bO(bP, bQ, bR)
							if not bP or not bu.CanAttachFlag(bQ) then
								return nil
							end
							return bP:AddInput(bQ, bR)
						end
						if bh then
							local bP = bh:AddGroupbox("Farm Offsets & Priority", "sliders")
							bN(bP, "CRFarmPriority", {
								Text = "Target Priority",
								Description = "How Mob Farm picks its next target",
								Values = { "Nearest", "Lowest HP", "Highest MaxHP" },
								Default = bu.GetFlag("CRFarmPriority", "Nearest"),
								Callback = function(bQ)
									a2.CRFarmPriority = bQ or "Nearest"
								end,
							})
							bM(bP, "CRFarmMaxRange", {
								Text = "Max Search Range",
								Min = 100,
								Max = 5000,
								Default = bu.GetFlag("CRFarmMaxRange", 2000),
								Decimals = 0,
								Suffix = " st",
								Callback = function(bQ)
									a2.CRFarmMaxRange = _tn(bQ) or 2000
								end,
							})
							bM(bP, "CRFarmOffX", {
								Text = "Farm Offset X",
								Min = -15,
								Max = 15,
								Default = bu.GetFlag("CRFarmOffX", 0),
								Decimals = 1,
								Suffix = " st",
								Callback = function(bQ)
									a2.CRFarmOffX = _tn(bQ) or 0
								end,
							})
							bM(bP, "CRFarmOffY", {
								Text = "Farm Offset Y",
								Min = -15,
								Max = 15,
								Default = bu.GetFlag("CRFarmOffY", 0),
								Decimals = 1,
								Suffix = " st",
								Callback = function(bQ)
									a2.CRFarmOffY = _tn(bQ) or 0
								end,
							})
							bM(bP, "CRFarmOffZ", {
								Text = "Farm Offset Z",
								Min = -15,
								Max = 15,
								Default = bu.GetFlag("CRFarmOffZ", 0),
								Decimals = 1,
								Suffix = " st",
								Callback = function(bQ)
									a2.CRFarmOffZ = _tn(bQ) or 0
								end,
							})
							bL(bP, "CRSkipFaction", {
								Text = "Skip Same Faction",
								Description = "Ignores NPCs sharing your Faction attribute",
								Default = bu.GetFlag("CRSkipFaction", _F),
								Callback = function(bQ)
									a2.CRSkipFaction = bQ == _T
								end,
							})
							bL(bP, "CRStuckRecovery", {
								Text = "Unstuck Nudge",
								Description = "Nudges up if stuck in one place while farming",
								Default = bu.GetFlag("CRStuckRecovery", _T),
								Callback = function(bQ)
									a2.CRStuckRecovery = bQ == _T
								end,
							})
							bL(bP, "CRMobKillNotify", {
								Text = "Notify On Kill",
								Default = bu.GetFlag("CRMobKillNotify", _F),
								Callback = function(bQ)
									a2.CRMobKillNotify = bQ == _T
								end,
							})
							bP:AddButton({
								Text = "Reset Farm Offsets",
								Description = "Zeros out X / Y / Z offsets",
								Callback = function()
									bu.SetFlagValue("CRFarmOffX", 0)
									bu.SetFlagValue("CRFarmOffY", 0)
									bu.SetFlagValue("CRFarmOffZ", 0)
									bu.Notify("Mob Farm", "Offsets reset to 0", "Info", 2)
								end,
							})
							local bQ = bh:AddGroupbox("Recovery Tuning & Status", "activity")
							RT.Labels.MobStatus = bQ:AddLabel("Mob Farm: Idle")
							RT.Labels.RecoveryStatus = bQ:AddLabel("Recovery: Ready")
							RT.Labels.RetreatSpot = bQ:AddLabel("Retreat spot: " .. bu.FormatCoords(a2.RetreatSpot))
							bM(bQ, "CRRetreatHealTo", {
								Text = "Resume At HP",
								Description = "HP % before resuming the fight",
								Min = 30,
								Max = 100,
								Default = bu.GetFlag("CRRetreatHealTo", 80),
								Decimals = 0,
								Suffix = "%",
								Callback = function(bR)
									a2.CRRetreatHealTo = _tn(bR) or 80
								end,
							})
							bM(bQ, "CRRetreatMaxWait", {
								Text = "Max Heal Wait",
								Min = 3,
								Max = 45,
								Default = bu.GetFlag("CRRetreatMaxWait", 12),
								Decimals = 0,
								Suffix = " s",
								Callback = function(bR)
									a2.CRRetreatMaxWait = _tn(bR) or 12
								end,
							})
							bQ:AddButton({
								Text = "Run InstaKill Sweep",
								Description = "Finishes weakened mobs within range right now",
								Callback = function()
									local bR = bz.PerformInstaKillScan()
									bu.Notify("InstaKill", "Swept " .. _ts(bR) .. " weakened target(s)", "Info", 2)
								end,
							})
						end
						if bi then
							local bP = bi:AddGroupbox("Boss Telemetry & Alerts", "radar")
							RT.Labels.BossUpNow = bP:AddLabel("Up now: none")
							RT.Labels.BaelStatus = bP:AddLabel("Status: Idle")
							RT.Labels.BaelKills = bP:AddLabel("Bael kills: " .. _ts(a2.BaelKills or 0))
							RT.Labels.BossStatus = bP:AddLabel("Boss Farm: Idle")
							bL(bP, "CRBossArenaFallback", {
								Text = "Wait At Boss Spot",
								Description = "Returns to arena or boss spawn while waiting",
								Default = bu.GetFlag("CRBossArenaFallback", _T),
								Callback = function(bQ)
									a2.CRBossArenaFallback = bQ == _T
								end,
							})
							bL(bP, "CRBossWebhookAlert", {
								Text = "Boss Kill Webhooks",
								Description = "Posts boss kills to your configured webhook",
								Default = bu.GetFlag("CRBossWebhookAlert", _T),
								Callback = function(bQ)
									a2.CRBossWebhookAlert = bQ == _T
								end,
							})
							bN(bP, "CRNearbyAction", {
								Text = "Nearby Player Action",
								Values = { "Notify", "Retreat", "Webhook" },
								Default = bu.GetFlag("CRNearbyAction", "Notify"),
								Callback = function(bQ)
									a2.CRNearbyAction = bQ or "Notify"
								end,
							})
							bP:AddButton({
								Text = "Go To Nearest Boss",
								Description = "Moves to the closest active boss or spawn",
								Callback = function()
									bC.GoToNearestBoss()
								end,
							})
							bP:AddButton({
								Text = "Refresh Boss Status",
								Description = "Refreshes live boss spawns now",
								Callback = function()
									RT.BossFSM.lastUpNowRefreshAt = 0
									bC.UpdateUpNowLabel(os.clock())
									bu.Notify("Bosses", RT.BossFSM.upNowText, "Info", 3)
								end,
							})
						end
						if bj then
							local bP = bj:AddGroupbox("Quest & Mission Details", "clipboard-list")
							RT.Labels.QuestStatus = bP:AddLabel("Quest: Idle")
							RT.Labels.MissionStatus = bP:AddLabel("Mission: Idle")
							bL(bP, "CRQuestAutoTurnIn", {
								Text = "Auto Turn-In & Re-Take",
								Default = bu.GetFlag("CRQuestAutoTurnIn", _T),
								Callback = function(bQ)
									a2.CRQuestAutoTurnIn = bQ == _T
								end,
							})
							bL(bP, "CRQuestPrereqCheck", {
								Text = "Check Prerequisites",
								Description = "Checks quest prerequisite attributes before starting",
								Default = bu.GetFlag("CRQuestPrereqCheck", _T),
								Callback = function(bQ)
									a2.CRQuestPrereqCheck = bQ == _T
								end,
							})
							bM(bP, "CRMissionMaxWait", {
								Text = "Mission Timeout",
								Min = 60,
								Max = 900,
								Default = bu.GetFlag("CRMissionMaxWait", 400),
								Decimals = 0,
								Suffix = " s",
								Callback = function(bQ)
									a2.CRMissionMaxWait = _tn(bQ) or 400
								end,
							})
							bL(bP, "CRMissionWebhook", {
								Text = "Mission Webhooks",
								Default = bu.GetFlag("CRMissionWebhook", _F),
								Callback = function(bQ)
									a2.CRMissionWebhook = bQ == _T
								end,
							})
							bP:AddButton({
								Text = "Check Quest Cooldown",
								Description = "Queries QuestCooldown for the selected giver",
								Callback = function()
									local ok = bD.CheckQuestCooldown()
									bu.Notify(
										"Quests",
										ok and "Quest cooldown queried" or "Cooldown remote unavailable",
										"Info",
										3
									)
								end,
							})
							bP:AddButton({
								Text = "Request Bird Mission",
								Description = "Requests one bird mission at your rank setting",
								Callback = function()
									local ok, bQ = bE.RequestNow()
									bu.Notify(
										"Missions",
										ok and ("Requested rank " .. _ts(bQ)) or "Mission remote unavailable",
										"Info",
										3
									)
								end,
							})
							local bQ = bj:AddGroupbox("Grimoire Controls & Status", "sparkles")
							RT.Labels.GrimoireStatus = bQ:AddLabel("Grimoire: Idle")
							RT.Labels.GrimoireStats = bQ:AddLabel("Level: 0 | Magic: None")
							bN(bQ, "CRGrimoireLevelMethod", {
								Text = "Leveling Method",
								Values = { "Quests", "Missions", "Mobs" },
								Default = bu.GetFlag("CRGrimoireLevelMethod", "Quests"),
								Callback = function(bR)
									a2.CRGrimoireLevelMethod = bR or "Quests"
								end,
							})
							bL(bQ, "CRGrimoireAutoStop", {
								Text = "Stop On Wanted Magic",
								Default = bu.GetFlag("CRGrimoireAutoStop", _T),
								Callback = function(bR)
									a2.CRGrimoireAutoStop = bR == _T
								end,
							})
							bQ:AddButton({
								Text = "Go To Grimoire Tower",
								Description = "Moves to the Grimoire Ceremony tower",
								Callback = function()
									bF.GoToTower()
								end,
							})
							bQ:AddButton({
								Text = "Trigger Ceremony",
								Description = "Talks and fires GrimoireQuest",
								Callback = function()
									bF.TriggerCeremony()
									bu.Notify("Grimoire", "Triggered ceremony step", "Info", 2)
								end,
							})
						end
						if bk then
							local bP = bk:AddGroupbox("Gathering Controls & Telemetry", "compass")
							RT.Labels.GatherStatus = bP:AddLabel("Gather: Idle")
							RT.Labels.LootStatus = bP:AddLabel("Loot: 0 | Chests: 0")
							RT.Labels.RaceStatus = bP:AddLabel("Race: Idle")
							bO(bP, "CRGatherPick", {
								Text = "Node Filter",
								Default = bu.GetFlag("CRGatherPick", ""),
								Placeholder = "Optional crop or ore name",
								Callback = function(bQ)
									a2.CRGatherPick = bQ or ""
								end,
							})
							bM(bP, "CRNodeCooldownSec", {
								Text = "Node Cooldown",
								Description = "Seconds before revisiting a harvested node",
								Min = 3,
								Max = 120,
								Default = bu.GetFlag("CRNodeCooldownSec", 25),
								Decimals = 0,
								Suffix = " s",
								Callback = function(bQ)
									a2.CRNodeCooldownSec = _tn(bQ) or 25
								end,
							})
							bL(bP, "CRGatherAutoBuyTools", {
								Text = "Auto Buy Missing Tools",
								Description = "Attempts to buy Sickle or Pickaxe when missing",
								Default = bu.GetFlag("CRGatherAutoBuyTools", _F),
								Callback = function(bQ)
									a2.CRGatherAutoBuyTools = bQ == _T
								end,
							})
							bM(bP, "CRMinigameDelay", {
								Text = "Minigame Interval",
								Min = 0.04,
								Max = 0.5,
								Default = bu.GetFlag("CRMinigameDelay", 0.08),
								Decimals = 2,
								Suffix = " s",
								Callback = function(bQ)
									a2.CRMinigameDelay = _tn(bQ) or 0.08
								end,
							})
							bL(bP, "CRLootCorpses", {
								Text = "Loot Defeated Corpses",
								Default = bu.GetFlag("CRLootCorpses", _T),
								Callback = function(bQ)
									a2.CRLootCorpses = bQ == _T
								end,
							})
							bM(bP, "CRChestMaxDist", {
								Text = "Max Chest Distance",
								Min = 200,
								Max = 8000,
								Default = bu.GetFlag("CRChestMaxDist", 2500),
								Decimals = 0,
								Suffix = " st",
								Callback = function(bQ)
									a2.CRChestMaxDist = _tn(bQ) or 2500
								end,
							})
							bM(bP, "CRRaceLoopDelay", {
								Text = "Race Loop Delay",
								Min = 0.25,
								Max = 3.0,
								Default = bu.GetFlag("CRRaceLoopDelay", 0.5),
								Decimals = 2,
								Suffix = " s",
								Callback = function(bQ)
									a2.CRRaceLoopDelay = _tn(bQ) or 0.5
								end,
							})
							bP:AddButton({
								Text = "Clear Node Cooldowns",
								Description = "Allows all cached nodes to be harvested again",
								Callback = function()
									bK.ClearCooldowns()
								end,
							})
							bP:AddButton({
								Text = "Loot Nearby Now",
								Description = "Triggers one immediate loot sweep",
								Callback = function()
									local bQ = bK.LootNearbyNow()
									bu.Notify("Auto Loot", "Swept " .. _ts(bQ) .. " prompt(s)", "Info", 2)
								end,
							})
							bP:AddButton({
								Text = "Start Selected Race",
								Description = "Fires RacingRemote for the chosen course",
								Callback = function()
									bK.StartRaceOnce()
								end,
							})
						end
					end
					do
						bt.ClaimOwnership = bw.Claim
						bt.ReleaseOwnership = bw.Release
						bt.ScanMobs = bx.ScanMobs
						bt.CatalogLoadedMobs = bx.CatalogLoadedMobs
						bt.CatalogLoadedBosses = bx.CatalogLoadedBosses
						bt.MoveToPosition = by.MoveToPosition
						bt.ComputeFarmPosition = by.ComputeFarmPosition
						bt.PositionNearTarget = by.PositionNearTarget
						bt.ExecuteCombatCycle = bz.ExecuteCycle
						bt.PerformInstaKillScan = bz.PerformInstaKillScan
						bt.SetRetreatSpot = bB.SetRetreatSpot
						bt.ClearRetreatSpot = bB.ClearRetreatSpot
						bt.GoToBael = bC.GoToBael
						bt.GoToNearestBoss = bC.GoToNearestBoss
						bt.FindQuestNPCs = bD.FindQuestNPCs
						bt.TakeQuestFromSelected = bD.TakeQuestFromSelected
						bt.RequestBirdMission = bE.RequestNow
						bt.GoToGrimoireTower = bF.GoToTower
						bt.TriggerGrimoireCeremony = bF.TriggerCeremony
						bt.FindProfessionNodes = bK.FindProfessionNodes
						bt.LootNearbyNow = bK.LootNearbyNow
						bt.ClearGatherCooldowns = bK.ClearCooldowns
						bt.StartRaceOnce = bK.StartRaceOnce
						bt.QuitRace = bK.QuitRace
						function bt.GetStatusSummary()
							return {
								owner = RT.Coordinator.owner,
								mobs = RT.MobFSM.status,
								recovery = RT.RecoveryFSM.status,
								bael = RT.BaelFSM.status,
								bosses = RT.BossFSM.status,
								quests = RT.QuestFSM.status,
								missions = RT.MissionFSM.status,
								grimoire = RT.GrimoireFSM.status,
								gather = RT.GatherFSM.status,
								minigame = RT.MinigameFSM.status,
								loot = RT.LootFSM.status,
								chests = RT.ChestFSM.status,
								race = RT.RaceFSM.status,
							}
						end
						local function bL(bM)
							if (bM - RT.LastUiSyncAt) < 0.75 then
								return
							end
							RT.LastUiSyncAt = bM
							local bN = RT.Labels
							if bN.MobStatus and bN.MobStatus.SetText then
								_pc(bN.MobStatus.SetText, bN.MobStatus, "Mob Farm: " .. _ts(RT.MobFSM.status))
							end
							if bN.RecoveryStatus and bN.RecoveryStatus.SetText then
								_pc(
									bN.RecoveryStatus.SetText,
									bN.RecoveryStatus,
									"Recovery: " .. _ts(RT.RecoveryFSM.status)
								)
							end
							if bN.BossStatus and bN.BossStatus.SetText then
								_pc(bN.BossStatus.SetText, bN.BossStatus, "Boss Farm: " .. _ts(RT.BossFSM.status))
							end
							if bN.QuestStatus and bN.QuestStatus.SetText then
								_pc(bN.QuestStatus.SetText, bN.QuestStatus, "Quest: " .. _ts(RT.QuestFSM.status))
							end
							if bN.MissionStatus and bN.MissionStatus.SetText then
								_pc(
									bN.MissionStatus.SetText,
									bN.MissionStatus,
									"Mission: " .. _ts(RT.MissionFSM.status)
								)
							end
							if bN.GrimoireStatus and bN.GrimoireStatus.SetText then
								_pc(
									bN.GrimoireStatus.SetText,
									bN.GrimoireStatus,
									"Grimoire: " .. _ts(RT.GrimoireFSM.status)
								)
							end
							if bN.GrimoireStats and bN.GrimoireStats.SetText then
								local bO, bP = bF.GetStats()
								_pc(bN.GrimoireStats.SetText, bN.GrimoireStats, _sf("Level: %d | Magic: %s", bO, bP))
							end
							if bN.GatherStatus and bN.GatherStatus.SetText then
								_pc(bN.GatherStatus.SetText, bN.GatherStatus, "Gather: " .. _ts(RT.GatherFSM.status))
							end
							if bN.LootStatus and bN.LootStatus.SetText then
								_pc(
									bN.LootStatus.SetText,
									bN.LootStatus,
									_sf("Loot: %d | Chests: %d", RT.LootFSM.lootedCount, RT.ChestFSM.openedCount)
								)
							end
							if bN.RaceStatus and bN.RaceStatus.SetText then
								_pc(bN.RaceStatus.SetText, bN.RaceStatus, "Race: " .. _ts(RT.RaceFSM.status))
							end
						end
						local function bM()
							if S.Unloaded then
								return
							end
							local bN = os.clock()
							bu.SafeCall("Mod02_RecoveryHooks", bB.EnsureHooks)
							bu.SafeCall("Mod02_AutoRespawn", bB.StepAutoRespawn, bN)
							bu.SafeCall("Mod02_MobFarm", bA.Step, bN)
							bu.SafeCall("Mod02_BaelFarm", bC.StepBaelFarm, bN)
							bu.SafeCall("Mod02_BossFarm", bC.StepBossFarm, bN)
							bu.SafeCall("Mod02_NearbyAlert", bC.StepNearbyAlert, bN)
							bu.SafeCall("Mod02_AutoQuest", bD.StepAutoQuest, bN)
							bu.SafeCall("Mod02_AutoMissions", bE.StepAutoMissions, bN)
							bu.SafeCall("Mod02_GrimoireFarm", bF.StepGrimoireFarm, bN)
							bu.SafeCall("Mod02_AutoHarvest", bK.StepProfession, bN, "Crops", "CRAutoHarvest", "harvest")
							bu.SafeCall("Mod02_AutoMine", bK.StepProfession, bN, "Ores", "CRAutoMine", "mine")
							bu.SafeCall("Mod02_AutoLoot", bK.StepAutoLoot, bN)
							bu.SafeCall("Mod02_ChestFarm", bK.StepChestFarm, bN)
							bu.SafeCall("Mod02_AutoRace", bK.StepAutoRace, bN)
							bu.SafeCall("Mod02_StatusLabels", bL, bN)
						end
						local function bN()
							if S.Unloaded then
								return
							end
							local bO = os.clock()
							bK.StepMinigame(bO)
						end
						bt.StepNow = bM
						bt.RenderNow = bN
						_tin(S.StepHooks, {
							name = "Module02_MobsBossesQuestsGather",
							fn = function()
								bu.SafeCall("Mod02_Step", bM)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Module02_MinigameRender",
							fn = function()
								bu.SafeCall("Mod02_Render", bN)
							end,
						})
						_tin(S.UnloadHooks, function()
							local bO = {
								"CRMobFarm",
								"CRBaelFarm",
								"CRBossFarm",
								"CRNearbyAlert",
								"CRAutoRetreat",
								"CRDeathReturn",
								"CRAutoRespawn",
								"CRAutoQuest",
								"CRAutoMissions",
								"CRGrimoireFarm",
								"CRAutoHarvest",
								"CRAutoMine",
								"CRAutoMinigame",
								"CRAutoLoot",
								"CRChestFarm",
								"CRAutoRace",
							}
							for _, f in _ip(bO) do
								a2[f] = _F
							end
							bw.Release(nil)
							bB.CleanupRespawnState()
							for bP, bQ in _pr(RT.Conns) do
								bu.DisconnectConn(bQ)
								RT.Conns[bP] = nil
							end
							table.clear(RT.MobFSM.activeKillsTracked)
							table.clear(RT.GatherFSM.nodeCooldowns)
							table.clear(RT.LootFSM.promptCooldowns)
							table.clear(RT.ChestFSM.chestCooldowns)
							table.clear(RT.Caches.setValueGuard)
						end)
					end
				end
			end)()
			if type(aX) == "function" then
				aX(aW)
			end
		end
		do
			local aX = (function()
				return function(aY)
					if type(aY) ~= "table" then
						return
					end
					local aZ = aY.Library
					local a0 = aY.Tabs or {}
					local S = aY.S or {}
					local a1 = aY.State or S.State or {}
					local a2 = aY.Connections or S.Connections or {}
					local a3 = aY.Saved or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or a2
					S.TempConnections = S.TempConnections or {}
					S.State = S.State or a1
					local a4 = a0.ShopTab or aY.ShopTab
					local a5 = a0.WorldTab or aY.WorldTab
					local a6 = a0.TravelTab or aY.TravelTab
					local a7 = a0.MoveTab or aY.MoveTab
					local function a8(a9)
						if type(a9) ~= "string" then
							return nil
						end
						local a_ = (type(getgenv) == "function" and getgenv)
							or (type(_G) == "table" and _rg(_G, "getgenv"))
						if type(a_) == "function" then
							local ok, ba = _pc(a_)
							if ok and type(ba) == "table" then
								local bc = _rg(ba, a9)
								if bc ~= nil then
									return bc
								end
							end
						end
						if type(getfenv) == "function" then
							local ba, bc = _pc(getfenv, 0)
							if ba and type(bc) == "table" then
								local bd = _rg(bc, a9)
								if bd ~= nil then
									return bd
								end
							end
						end
						if type(_G) == "table" then
							local ba = _rg(_G, a9)
							if ba ~= nil then
								return ba
							end
						end
						return nil
					end
					local function a9(a_)
						if game and type(game.GetService) == "function" then
							local ok, ba = _pc(game.GetService, game, a_)
							if ok and ba ~= nil then
								return ba
							end
						end
						return nil
					end
					local a_ = {
						Players = aY.Players or a9("Players"),
						ReplicatedStorage = aY.ReplicatedStorage or a9("ReplicatedStorage"),
						RunService = aY.RunService or a9("RunService"),
						UserInputService = aY.UserInputService or a9("UserInputService"),
						TweenService = a9("TweenService"),
						Lighting = aY.Lighting or a9("Lighting"),
						TeleportService = aY.TeleportService or a9("TeleportService"),
						HttpService = aY.HttpService or a9("HttpService"),
						VirtualUser = aY.VirtualUser or a9("VirtualUser"),
						VirtualInputManager = aY.VirtualInputManager or a9("VirtualInputManager"),
						ContextActionService = a9("ContextActionService"),
						CollectionService = a9("CollectionService"),
						PathfindingService = a9("PathfindingService"),
						Stats = a9("Stats"),
						TextChatService = a9("TextChatService"),
					}
					local ba = aY.LocalPlayer or (a_.Players and a_.Players.LocalPlayer)
					local bc = aY.WorldMoveExt or {}
					aY.WorldMoveExt = bc
					bc.Version = "1.0.0"
					bc.Unloaded = _F
					bc.Logs = bc.Logs or {}
					bc.Shop = bc.Shop or {}
					bc.World = bc.World or {}
					bc.Travel = bc.Travel or {}
					bc.Move = bc.Move or {}
					bc.Util = bc.Util or {}
					bc.State = bc.State or {}
					local bd = bc.State
					bd.SetValueLocks = bd.SetValueLocks or {}
					bd.Snapshots = bd.Snapshots
						or { lighting = {}, weather = {}, potato = {}, popups = {}, identity = {}, otherPlayers = {}, noclip = {} }
					bd.ShopCatalog = bd.ShopCatalog or {}
					bd.ShopBuyFails = 0
					bd.LastAutoBuyAt = 0
					bd.LastAutoSellAt = 0
					bd.LastAutoCraftAt = 0
					bd.LastShopStatus = "Idle"
					bd.PotatoToken = (bd.PotatoToken or 0) + 1
					bd.PotatoRunning = _F
					bd.PotatoHiddenCount = 0
					bd.PotatoStatusText = "Potato Status: Idle"
					bd.FreecamActive = _F
					bd.FreecamCF = nil
					bd.FreecamOrigType = nil
					bd.FreecamOrigSubject = nil
					bd.FreecamOrigMouseBehavior = nil
					bd.FreecamOrigMouseIcon = nil
					bd.FreecamLookYaw = 0
					bd.FreecamLookPitch = 0
					bd.TravelActive = _F
					bd.TravelToken = (bd.TravelToken or 0) + 1
					bd.TravelLabel = "Idle"
					bd.TravelGoal = nil
					bd.LastAliveCF = nil
					bd.Waypoints = bd.Waypoints or {}
					bd.POIs = bd.POIs or {}
					bd.NoclipSaved = bd.NoclipSaved or {}
					bd.AirWalkPart = nil
					bd.AirWalkY = nil
					bd.WaterWalkPart = nil
					bd.OrigGravity = nil
					bd.SpinAngle = 0
					bd.Labels = bd.Labels or {}
					bd.MissingRemoteNotified = bd.MissingRemoteNotified or {}
					bd.LastVisualTick = 0
					bd.LastPopupTick = 0
					bd.LastNpcEspTick = 0
					bd.LastPlayerSyncTick = 0
					bd.LastBroomState = _F
					local U = bc.Util
					do
						local be = {
							CRShopSearch = "",
							CRShopPromptBuy = _F,
							CRShopFailStop = _T,
							CRShopAutoTool = _F,
							CRShopSyncDelay = 0.6,
							CRSellKeepEquipped = _T,
							CRSellMinKeep = 0,
							CRAutoSellDelay = 1.5,
							CRCraftBatchCount = 1,
							CRCraftPreset = "Iron Ingot",
							CRTimeLock = _F,
							CRClockTime = 12,
							CRNoAtmosphere = _F,
							CRHideStorms = _F,
							CRHideAreaPopups = _F,
							CRFreecam = _F,
							CRFreecamSpeed = 65,
							CRFreecamAnchor = _T,
							CRMinZoomUnlock = _F,
							CRWorldEsp_NPCs = _F,
							CRPotatoDecals = _F,
							CRPotatoLowMesh = _F,
							CRPotatoAutoClean = _F,
							CRTravelMode = "Tween / Lerp",
							CRTravelHeightOffset = 12,
							CRTravelClearPath = _T,
							CRTravelPOI = "Bael Arena",
							CRTravelCoords = "9617, 408, 2919",
							CRWaypointName = "Spot 1",
							CRWaypointPick = "",
							CRTargetPlayerDrop = "-- None --",
							CRHideOtherPlayers = _F,
							CRNoclip = _F,
							CRFreezeChar = _F,
							CRRagdoll = _F,
							CRAirWalk = _F,
							CRAirWalkOffset = 0,
							CRWaterWalk = _F,
							CRSpiderClimb = _F,
							CRSpiderSpeed = 45,
							CRGravityOn = _F,
							CRGravityValue = 196,
							CRBroomHover = _F,
							CRBroomNoSlow = _F,
							CRSpinDirection = "Forward",
							CRKeepMoveOnRespawn = _T,
							CRClickWalkUsesTravel = _F,
						}
						for k, v in _pr(be) do
							if a1[k] == nil then
								a1[k] = v
							end
						end
					end
					do
						local be = 200
						function U.log(bf, bh)
							local bi = _sf("[%.2f][%s] %s", os.clock(), _ts(bf or "M03"), _ts(bh or ""))
							_tin(bc.Logs, bi)
							if #bc.Logs > be then
								_trm(bc.Logs, 1)
							end
						end
						function U.notify(bf, bh, bi, bj)
							if aZ and type(aZ.Notify) == "function" then
								_pc(
									aZ.Notify,
									aZ,
									{ Title = _ts(bf or "Katalyst"), Description = _ts(bh or ""), Time = _tn(bi) or 3, Type = bj }
								)
							end
						end
						function U.safeCall(bf, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, r1, r2, r3 = _pc(fn, ...)
							if not ok then
								U.log(bf, _ts(r1))
							end
							return ok, r1, r2, r3
						end
						function U.resolveGlobal(bf)
							return a8(bf)
						end
						function U.canAddControl(bf)
							if not aZ or type(bf) ~= "string" then
								return _F
							end
							local bh = aZ.Options
							local bi = aZ.Toggles
							return (bh == nil or bh[bf] == nil) and (not bi or bi[bf] == nil)
						end
						function U.getFlag(bf, bh)
							if type(a1) == "table" and a1[bf] ~= nil then
								return a1[bf]
							end
							if aZ and aZ.Flags and aZ.Flags[bf] ~= nil then
								return aZ.Flags[bf]
							end
							if
								aZ
								and aZ.Options
								and type(aZ.Options[bf]) == "table"
								and aZ.Options[bf].Value ~= nil
							then
								return aZ.Options[bf].Value
							end
							if
								aZ
								and aZ.Toggles
								and type(aZ.Toggles[bf]) == "table"
								and aZ.Toggles[bf].Value ~= nil
							then
								return aZ.Toggles[bf].Value
							end
							return bh
						end
						function U.safeSetOption(bf, bh)
							if type(bf) ~= "string" or bd.SetValueLocks[bf] then
								return _F
							end
							local bi = aZ and aZ.Options
							local bj = aZ and aZ.Toggles
							local bk = (bi and bi[bf]) or (bj and bj[bf])
							if type(bk) == "table" and type(bk.SetValue) == "function" and bk.Value ~= bh then
								bd.SetValueLocks[bf] = _T
								local ok = _pc(bk.SetValue, bk, bh)
								bd.SetValueLocks[bf] = nil
								return ok
							end
							return _F
						end
						function U.getChar()
							if type(aY.getCharacter) == "function" then
								local ok, c = _pc(aY.getCharacter)
								if ok and c ~= nil then
									return c
								end
							end
							local lp = ba or (a_.Players and a_.Players.LocalPlayer)
							if lp then
								local ok, c = _pc(function()
									return lp.Character
								end)
								if ok then
									return c
								end
							end
							return nil
						end
						function U.safeFindChild(bf, bh, bi)
							if not bf or type(bh) ~= "string" then
								return nil
							end
							local ok, bj = _pc(function()
								if type(bf.FindFirstChild) == "function" then
									return bf:FindFirstChild(bh, bi == _T)
								end
								return nil
							end)
							if ok then
								return bj
							end
							return nil
						end
						function U.safeFindClass(bf, bh, bi)
							if not bf or type(bh) ~= "string" then
								return nil
							end
							local ok, bj = _pc(function()
								if bi and type(bf.FindFirstChildWhichIsA) == "function" then
									return bf:FindFirstChildWhichIsA(bh, _T)
								elseif type(bf.FindFirstChildOfClass) == "function" then
									return bf:FindFirstChildOfClass(bh)
								end
								return nil
							end)
							if ok then
								return bj
							end
							return nil
						end
						function U.getRoot()
							local bf = U.getChar()
							if not bf then
								return nil
							end
							local bh = U.safeFindChild(bf, "HumanoidRootPart", _F)
							if bh then
								return bh
							end
							local ok, bi = _pc(function()
								return bf.PrimaryPart
							end)
							if ok and bi then
								return bi
							end
							return U.safeFindClass(bf, "BasePart", _F)
						end
						function U.getHum()
							local bf = U.getChar()
							if not bf then
								return nil
							end
							return U.safeFindClass(bf, "Humanoid", _F)
						end
						function U.getCamera()
							if workspace then
								local ok, bf = _pc(function()
									return workspace.CurrentCamera
								end)
								if ok and bf then
									return bf
								end
							end
							return nil
						end
						function U.isAlive()
							local bf = U.getChar()
							local bh = U.getHum()
							local bi = U.getRoot()
							if not bf or not bh or not bi then
								return _F
							end
							local ok, hp = _pc(function()
								return bh.Health
							end)
							return ok and type(hp) == "number" and hp > 0
						end
						function U.zeroVelocity(bf)
							if not bf then
								return
							end
							_pc(function()
								if bf:IsA("BasePart") then
									bf.AssemblyLinearVelocity = _V3.zero
									bf.AssemblyAngularVelocity = _V3.zero
								end
							end)
						end
						function U.getInstancePos(bf)
							if not bf then
								return nil
							end
							if type(aY.getInstancePos) == "function" then
								local ok, p = _pc(aY.getInstancePos, bf)
								if ok and p then
									return p
								end
							end
							local ok, bh = _pc(function()
								if bf:IsA("BasePart") then
									return bf.Position
								elseif bf:IsA("Model") then
									local p = bf:FindFirstChild("HumanoidRootPart")
										or bf.PrimaryPart
										or bf:FindFirstChildWhichIsA("BasePart", _T)
									return p and p.Position or nil
								elseif bf:IsA("Attachment") then
									return bf.WorldPosition
								end
								return nil
							end)
							if ok then
								return bh
							end
							return nil
						end
						function U.asSet(bf)
							local bh = {}
							if type(bf) == "table" then
								for k, v in _pr(bf) do
									if type(k) == "number" then
										if v ~= nil and v ~= _F then
											bh[_ts(v)] = _T
										end
									elseif v then
										bh[k] = _T
									end
								end
							elseif bf ~= nil then
								bh[_ts(bf)] = _T
							end
							return bh
						end
						function U.commas(bf)
							local n = _mf(_tn(bf) or 0)
							local s = _ts(n)
							local k
							for _ = 1, 16 do
								s, k = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
								if k == 0 then
									break
								end
							end
							return s
						end
						function U.trim(bf)
							return (_ts(bf or ""):gsub("^%s+", ""):gsub("%s+$", ""))
						end
						function U.parseVec3(bf, bh)
							if _tf(bf) == "Vector3" then
								return bf
							end
							if _tf(bf) == "CFrame" then
								return bf.Position
							end
							if type(bf) == "table" then
								local x = _tn(bf.x or bf.X or bf[1])
								local y = _tn(bf.y or bf.Y or bf[2])
								local z = _tn(bf.z or bf.Z or bf[3])
								if x and y and z then
									return _vn(x, y, z)
								end
								if bh then
									return _vn(x or bh.X, y or bh.Y, z or bh.Z)
								end
							elseif type(bf) == "string" then
								local bi = {}
								for bj in bf:gmatch("[-+]?%d+%.?%d*") do
									_tin(bi, _tn(bj))
								end
								if #bi >= 3 then
									return _vn(bi[1], bi[2], bi[3])
								end
							end
							return bh
						end
						function U.toVec3Array(bf, bh)
							local fb = bh or { 0, 0, 0 }
							if _tf(bf) == "Vector3" then
								return { bf.X, bf.Y, bf.Z }
							end
							if type(bf) == "table" then
								return {
									_tn(bf.x or bf.X or bf[1]) or fb[1],
									_tn(bf.y or bf.Y or bf[2]) or fb[2],
									_tn(bf.z or bf.Z or bf[3]) or fb[3],
								}
							end
							return fb
						end
						function U.resolveEnum(bf)
							if _tf(bf) == "EnumItem" then
								return bf
							end
							if type(bf) ~= "string" then
								return nil
							end
							local bh = Enum
							local bi = bf:split(".")
							for bj = 1, #bi do
								local bk = bi[bj]
								if bj == 1 and bk == "Enum" then
									continue
								end
								local ok, bl = _pc(function()
									return bh[bk]
								end)
								if not ok or bl == nil then
									return nil
								end
								bh = bl
							end
							return bh
						end
						function U.snapshotProp(bf, bh, bi)
							if not bh or type(bi) ~= "string" then
								return
							end
							local bj = bd.Snapshots[bf]
							if not bj then
								bj = {}
								bd.Snapshots[bf] = bj
							end
							local bk = bj[bh]
							if not bk then
								bk = {}
								bj[bh] = bk
							end
							if bk[bi] ~= nil then
								return
							end
							local ok, bl = _pc(function()
								return bh[bi]
							end)
							if ok then
								bk[bi] = bl
							end
						end
						function U.restoreSnapshotBucket(bf)
							local bh = bd.Snapshots[bf]
							if type(bh) ~= "table" then
								return 0
							end
							local bi = 0
							for bj, bk in _pr(bh) do
								local bl, bm = _pc(function()
									return bj ~= nil and bj.Parent ~= nil
								end)
								if bl and bm and type(bk) == "table" then
									for bn, bo in _pr(bk) do
										local bq = _pc(function()
											bj[bn] = bo
										end)
										if bq then
											bi += 1
										end
									end
								end
							end
							table.clear(bh)
							return bi
						end
						function U.clearConn(bf)
							local c = a2[bf]
							if c then
								if
									_tf(c) == "RBXScriptConnection"
									or (type(c) == "table" and type(c.Disconnect) == "function")
								then
									_pc(function()
										c:Disconnect()
									end)
								end
								a2[bf] = nil
							end
						end
						function U.giveConn(bf, bh)
							U.clearConn(bf)
							if bh ~= nil then
								a2[bf] = bh
							end
							return bh
						end
						function U.connectSignalSafe(bf, bh, fn)
							if not bh or type(fn) ~= "function" then
								return nil
							end
							local ok, bi = _pc(function()
								if type(bh.Connect) == "function" then
									return bh:Connect(fn)
								elseif type(bh.connect) == "function" then
									return bh:connect(fn)
								end
								return nil
							end)
							if ok and bi then
								return U.giveConn(bf, bi)
							end
							return nil
						end
						function U.registerStepHook(bf, fn)
							for i, bh in _ip(S.StepHooks) do
								if type(bh) == "table" and bh.name == bf then
									bh.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = bf, fn = fn })
						end
						function U.registerRenderHook(bf, fn)
							for i, bh in _ip(S.RenderHooks) do
								if type(bh) == "table" and bh.name == bf then
									bh.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = bf, fn = fn })
						end
						function U.registerUnloadHook(fn)
							_tin(S.UnloadHooks, fn)
						end
						function U.findRemoteByPath(bf)
							local rs = a_.ReplicatedStorage
							if not rs or type(bf) ~= "string" or #bf == 0 then
								return nil
							end
							if bf:find(".", 1, _T) then
								local bh = rs
								local bi = bf:split(".")
								for _, bj in _ip(bi) do
									bh = U.safeFindChild(bh, bj, _F)
									if not bh then
										break
									end
								end
								if bh and (bh:IsA("RemoteEvent") or bh:IsA("RemoteFunction")) then
									return bh
								end
							end
							local bh = U.safeFindChild(rs, bf, _T)
							if bh and (bh:IsA("RemoteEvent") or bh:IsA("RemoteFunction")) then
								return bh
							end
							for _, bi in _ip({ "Remotes", "Events", "Network", "Player", "Client" }) do
								local bj = U.safeFindChild(rs, bi, _T)
								if bj then
									local bk = U.safeFindChild(bj, bf, _T)
									if bk and (bk:IsA("RemoteEvent") or bk:IsA("RemoteFunction")) then
										return bk
									end
								end
							end
							return nil
						end
						function U.fireRemoteSafe(bf, bh, ...)
							local bi = type(bh) == "table" and bh or { bh }
							local bj = nil
							local bk = _ts(bi[1] or "Remote")
							for _, bl in _ip(bi) do
								bj = U.findRemoteByPath(bl)
								if bj then
									bk = bl
									break
								end
							end
							if not bj then
								if not bd.MissingRemoteNotified[bk] then
									bd.MissingRemoteNotified[bk] = _T
									U.log("RemoteMissing", bk)
									if bf then
										U.notify(bf, "Remote '" .. bk .. "' not present in this place", 3)
									end
								end
								return _F, nil
							end
							if bj:IsA("RemoteEvent") then
								local ok, bl = _pc(bj.FireServer, bj, ...)
								if not ok then
									U.log("RemoteFireErr", bk .. ": " .. _ts(bl))
								end
								return ok, nil
							elseif bj:IsA("RemoteFunction") then
								local ok, bl = _pc(bj.InvokeServer, bj, ...)
								if not ok then
									U.log("RemoteInvokeErr", bk .. ": " .. _ts(bl))
									return _F, nil
								end
								return _T, bl
							end
							return _F, nil
						end
						function U.firePromptSafe(bf)
							if not bf or _tf(bf) ~= "Instance" then
								return _F
							end
							local bh = U.resolveGlobal("fireproximityprompt")
							local bi = U.resolveGlobal("fireclickdetector")
							local bj = nil
							local bk, bl = _pc(function()
								return bf:IsA("ProximityPrompt")
							end)
							if bk and bl then
								bj = bf
							else
								bj = U.safeFindChild(bf, "BuyPrompt", _T)
									or U.safeFindChild(bf, "ChatPrompt", _T)
									or U.safeFindClass(bf, "ProximityPrompt", _T)
							end
							if bj and type(bh) == "function" then
								local bm, bn = _pc(function()
									return bj.Enabled
								end)
								if bm and bn ~= _F then
									local ok = _pc(bh, bj)
									if ok then
										return _T
									end
								end
							end
							local bm = nil
							local bn, bo = _pc(function()
								return bf:IsA("ClickDetector")
							end)
							if bn and bo then
								bm = bf
							else
								bm = U.safeFindClass(bf, "ClickDetector", _T)
							end
							if bm and type(bi) == "function" then
								local ok = _pc(bi, bm)
								if ok then
									return _T
								end
							end
							return _F
						end
						function U.ensureVfsFolder(bf)
							local bh = U.resolveGlobal("isfolder")
							local bi = U.resolveGlobal("makefolder")
							if type(bi) ~= "function" then
								return _F
							end
							if type(bh) == "function" then
								local bj, bk = _pc(bh, bf)
								if bj and bk then
									return _T
								end
							end
							return _pc(bi, bf)
						end
						function U.readJsonFile(bf)
							local bh = U.resolveGlobal("isfile")
							local bi = U.resolveGlobal("readfile")
							if type(bi) ~= "function" or not a_.HttpService then
								return nil
							end
							if type(bh) == "function" then
								local bj, bk = _pc(bh, bf)
								if not bj or not bk then
									return nil
								end
							end
							local bj, bk = _pc(bi, bf)
							if not bj or type(bk) ~= "string" or #bk == 0 then
								return nil
							end
							local bl, bm = _pc(a_.HttpService.JSONDecode, a_.HttpService, bk)
							if bl and type(bm) == "table" then
								return bm
							end
							return nil
						end
						function U.writeJsonFile(bf, bh)
							local bi = U.resolveGlobal("writefile")
							if type(bi) ~= "function" or not a_.HttpService then
								return _F
							end
							local bj, bk = _pc(a_.HttpService.JSONEncode, a_.HttpService, bh)
							if not bj or type(bk) ~= "string" then
								return _F
							end
							return _pc(bi, bf, bk)
						end
						function U.setControlValues(bf, bh, bi)
							if not aZ or not aZ.Options then
								return _F
							end
							local bj = aZ.Options[bf]
							if
								type(bj) == "table"
								and type(bj.SetValues) == "function"
								and type(bh) == "table"
								and #bh > 0
							then
								_pc(bj.SetValues, bj, bh)
								if bi and bj.Value == nil and type(bj.SetValue) == "function" then
									U.safeSetOption(bf, bh[1])
								end
								return _T
							end
							return _F
						end
					end
					do
						local be = bc.Shop
						local bf = {
							"Pickaxe",
							"Sickle",
							"Health Potion",
							"Energy Potion",
							"Mana Potion",
							"Bandage",
							"Lantern",
							"Broom",
						}
						local bh = {
							"Iron Ingot",
							"Steel Ingot",
							"Silver Ingot",
							"Mythril Ingot",
							"Health Potion",
							"Energy Potion",
							"Mana Potion",
							"Stamina Elixir",
						}
						function be.scanShopStands()
							local bi = {}
							local bj = {}
							local function bk(bl, bm, bn)
								if not bl or bj[bl] then
									return
								end
								local bo = U.getInstancePos(bl)
								if not bo then
									return
								end
								bj[bl] = _T
								_tin(bi, { model = bl, name = bl.Name, label = bm or bl.Name, price = bn, pos = bo })
							end
							local rs = a_.ReplicatedStorage
							local bl = rs and U.safeFindChild(rs, "ShopObjects", _T)
							if bl then
								for _, bm in _ip(bl:GetChildren()) do
									if not bj[bm] then
										bj[bm] = _T
										local bn = nil
										_pc(function()
											bn = bm:GetAttribute("Price") or bm:GetAttribute("Cost")
										end)
										_tin(
											bi,
											{ model = bm, name = bm.Name, label = bm.Name, price = bn, pos = U.getInstancePos(
												bm
											) }
										)
									end
								end
							end
							if workspace then
								for _, bm in _ip({ "Shops", "Shop", "ShopItems", "Merchants", "Map" }) do
									local bn = U.safeFindChild(workspace, bm, _F)
									if bn then
										for _, bo in _ip(bn:GetDescendants()) do
											local bq, br = _pc(function()
												return bo:IsA("ProximityPrompt")
													and (
														bo.Name == "BuyPrompt"
														or bo.ActionText:lower():find("buy", 1, _T) ~= nil
													)
											end)
											if bq and br and bo.Parent then
												local bs = bo:FindFirstAncestorOfClass("Model") or bo.Parent
												local bt, bu = _pc(function()
													return bo.ObjectText
												end)
												local bw = (bt and type(bu) == "string" and #bu > 0) and bu or bs.Name
												local bx = nil
												_pc(function()
													bx = bs:GetAttribute("Price") or bs:GetAttribute("Cost")
												end)
												bk(bs, bw, bx)
											end
										end
									end
								end
							end
							return bi
						end
						function be.getShopLabels(bi)
							local bj = be.scanShopStands()
							bd.ShopCatalog = bj
							local bk = {}
							local bl = {}
							local q = U.trim(bi or a1.CRShopSearch or ""):lower()
							for _, bm in _ip(bj) do
								local bn = bm.label or bm.name
								if bn and not bl[bn] then
									if #q == 0 or bn:lower():find(q, 1, _T) then
										bl[bn] = _T
										_tin(bk, bn)
									end
								end
							end
							for _, bm in _ip(bf) do
								if not bl[bm] then
									if #q == 0 or bm:lower():find(q, 1, _T) then
										bl[bm] = _T
										_tin(bk, bm)
									end
								end
							end
							table.sort(bk)
							if #bk == 0 then
								bk = { "Pickaxe", "Sickle", "Health Potion", "Energy Potion" }
							end
							return bk
						end
						function be.getMarksBalance()
							local lp = ba
							if not lp then
								return nil
							end
							local bi = nil
							_pc(function()
								bi = lp:GetAttribute("Marks")
									or lp:GetAttribute("Gold")
									or lp:GetAttribute("Coins")
									or lp:GetAttribute("Money")
							end)
							if type(bi) == "number" then
								return bi
							end
							for _, bj in _ip({ "leaderstats", "Data", "Stats", "PlayerData" }) do
								local bk = U.safeFindChild(lp, bj, _F)
								if bk then
									for _, bl in _ip({ "Marks", "Gold", "Coins", "Money", "Cash" }) do
										local bm = U.safeFindChild(bk, bl, _T)
										if bm then
											local ok, v = _pc(function()
												return bm.Value
											end)
											if ok and type(_tn(v)) == "number" then
												return _tn(v)
											end
										end
									end
								end
							end
							return nil
						end
						function be.countOwnedItem(bi)
							if type(bi) ~= "string" or #bi == 0 then
								return 0
							end
							local bj = bi:lower()
							local bk = 0
							local lp = ba
							if not lp then
								return 0
							end
							local bl = U.safeFindClass(lp, "Backpack", _F)
							if bl then
								for _, bm in _ip(bl:GetChildren()) do
									if bm.Name:lower():find(bj, 1, _T) then
										local bn = 1
										_pc(function()
											local a = bm:GetAttribute("Amount")
												or bm:GetAttribute("Quantity")
												or bm:GetAttribute("Count")
											if type(a) == "number" then
												bn = a
											end
										end)
										bk += bn
									end
								end
							end
							local bm = U.getChar()
							if bm then
								for _, bn in _ip(bm:GetChildren()) do
									local bo, bq = _pc(function()
										return bn:IsA("Tool")
									end)
									if bo and bq and bn.Name:lower():find(bj, 1, _T) then
										bk += 1
									end
								end
							end
							local bn = U.safeFindChild(lp, "Inventory", _F)
							if bn then
								for _, bo in _ip(bn:GetChildren()) do
									if bo.Name:lower():find(bj, 1, _T) then
										local bq, v = _pc(function()
											return bo.Value
										end)
										if bq and type(_tn(v)) == "number" then
											bk += _tn(v)
										else
											bk += 1
										end
									end
								end
							end
							return bk
						end
						function be.hasTool(bi)
							if type(bi) ~= "string" or #bi == 0 then
								return _F
							end
							local bj = bi:lower()
							local bk = U.getChar()
							if bk then
								for _, bl in _ip(bk:GetChildren()) do
									local ok, bm = _pc(function()
										return bl:IsA("Tool")
									end)
									if ok and bm and bl.Name:lower():find(bj, 1, _T) then
										return _T
									end
								end
							end
							local lp = ba
							local bl = lp and U.safeFindClass(lp, "Backpack", _F)
							if bl then
								for _, bm in _ip(bl:GetChildren()) do
									local ok, bn = _pc(function()
										return bm:IsA("Tool")
									end)
									if ok and bn and bm.Name:lower():find(bj, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
						function be.findStandForItem(bi)
							if type(bi) ~= "string" or #bi == 0 then
								return nil
							end
							local bj = bi:lower()
							local bk = #bd.ShopCatalog > 0 and bd.ShopCatalog or be.scanShopStands()
							for _, bl in _ip(bk) do
								local bm = _ts(bl.label or bl.name or ""):lower()
								if bm == bj or bm:find(bj, 1, _T) then
									return bl
								end
							end
							return nil
						end
						function be.buyItem(bi, bj, bk)
							local bl = U.trim(bi or a1.CRBuyItem or "")
							if #bl == 0 then
								if bk then
									U.notify("Shop", "Pick an item to buy first", 3)
								end
								return _F
							end
							local bm = _mc(_mf(_tn(bj or a1.CRBuyAmount) or 1), 1, 50)
							local bn = be.countOwnedItem(bl)
							local bo = be.getMarksBalance()
							local bq = _F
							local br = U.findRemoteByPath("Player.ShopEvent") or U.findRemoteByPath("ShopEvent")
							if br then
								bq = _sl(1, U.fireRemoteSafe(nil, { "Player.ShopEvent", "ShopEvent" }, bl, bm))
							elseif a1.CRShopPromptBuy then
								local bs = be.findStandForItem(bl)
								if bs and bs.pos and bs.model then
									if bc.Travel and type(bc.Travel.to) == "function" then
										bc.Travel.to(bs.pos + _vn(0, 2, 3), { near = 10, label = bl })
									end
									for i = 1, _mn(bm, 5) do
										if U.firePromptSafe(bs.model) then
											bq = _T
										end
										if i < _mn(bm, 5) then
											_tkw(0.15)
										end
									end
								end
							else
								if bk then
									U.notify("Shop", "ShopEvent remote not present in this place", 3)
								end
							end
							local bs = be.countOwnedItem(bl)
							local bt = be.getMarksBalance()
							local bu = bq or (bs > bn) or (bo ~= nil and bt ~= nil and bt < bo)
							if bu then
								bd.ShopBuyFails = 0
								bd.LastShopStatus = _sf("Bought %dx %s", bm, bl)
							else
								bd.ShopBuyFails += 1
								bd.LastShopStatus = _sf("Buy failed (%d/3): %s", bd.ShopBuyFails, bl)
							end
							return bu
						end
						function be.ensureTool(bi)
							if be.hasTool(bi) then
								return _T
							end
							if not a1.CRShopAutoTool then
								return _F
							end
							local bj = be.buyItem(bi, 1, _F)
							if bj then
								local t0 = os.clock()
								for _ = 1, 10 do
									if be.hasTool(bi) then
										return _T
									end
									if os.clock() - t0 > 1.5 then
										break
									end
									_tkw(0.12)
								end
							end
							if not be.hasTool(bi) then
								U.notify("Shop", "Couldn't get a " .. _ts(bi):lower() .. " (not enough Marks?)", 3)
								return _F
							end
							return _T
						end
						function be.sellItems(bi, bj)
							local bk = U.asSet(bi or a1.CRSellItems)
							if next(bk) == nil then
								if bj then
									U.notify("Shop", "Select items to sell first", 3)
								end
								return 0
							end
							local bl = nil
							if a1.CRSellKeepEquipped then
								local bm = U.getChar()
								local bn = bm and U.safeFindClass(bm, "Tool", _F)
								if bn then
									bl = bn.Name:lower()
								end
							end
							local bm = _mx(0, _mf(_tn(a1.CRSellMinKeep) or 0))
							local bn = 0
							local bo = U.findRemoteByPath("Player.SellEvent") or U.findRemoteByPath("SellEvent")
							for bq, br in _pr(bk) do
								if br then
									local bs = _ts(bq):lower()
									if bl and bl == bs then
										U.log("ShopSell", "Skipped equipped tool: " .. _ts(bq))
									else
										local bt = be.countOwnedItem(bq)
										if bm == 0 or bt > bm then
											if bo then
												local ok = _sl(
													1,
													U.fireRemoteSafe(nil, { "Player.SellEvent", "SellEvent" }, bq)
												)
												if ok then
													bn += 1
												end
											end
										end
									end
								end
							end
							if not bo and bj then
								U.notify("Shop", "SellEvent remote not present in this place", 3)
							elseif bj and bn > 0 then
								bd.LastShopStatus = _sf("Sold %d item type(s)", bn)
								U.notify("Shop", bd.LastShopStatus, 3)
							end
							return bn
						end
						function be.scanCraftStations()
							local bi = {}
							if not workspace then
								return bi
							end
							for _, bj in _ip(workspace:GetDescendants()) do
								local bk = bj.Name:lower()
								if
									bk:find("craft", 1, _T)
									or bk:find("anvil", 1, _T)
									or bk:find("forge", 1, _T)
									or bk:find("cauldron", 1, _T)
									or bk:find("alchemy", 1, _T)
								then
									local bl = U.getInstancePos(bj)
									if bl then
										_tin(bi, { inst = bj, name = bj.Name, pos = bl })
									end
								end
							end
							return bi
						end
						function be.craftRecipe(bi, bj, bk)
							local bl = U.trim(bi or a1.CRCraftRecipe or "")
							if #bl == 0 then
								bl = U.trim(a1.CRCraftPreset or "")
							end
							if #bl == 0 then
								if bk then
									U.notify("Crafting", "Enter a recipe name first", 3)
								end
								return 0
							end
							local bm = U.findRemoteByPath("Client.CraftRemote") or U.findRemoteByPath("CraftRemote")
							if not bm then
								if bk then
									U.notify("Crafting", "CraftRemote not present in this place", 3)
								end
								return 0
							end
							local bn = _mc(_mf(_tn(bj or a1.CRCraftBatchCount) or 1), 1, 25)
							local bo = _mc(_tn(a1.CRCraftDelay) or 0.5, 0.05, 5.0)
							local bq = 0
							for i = 1, bn do
								if bc.Unloaded or S.Unloaded then
									break
								end
								local ok = _sl(1, U.fireRemoteSafe(nil, { "Client.CraftRemote", "CraftRemote" }, bl))
								if ok then
									bq += 1
								end
								if i < bn then
									_tkw(bo)
								end
							end
							if bk and bq > 0 then
								bd.LastShopStatus = _sf("Crafted %dx %s", bq, bl)
								U.notify("Crafting", bd.LastShopStatus, 3)
							end
							return bq
						end
						function be.syncShopDropdowns()
							local bi = be.getShopLabels(a1.CRShopSearch)
							U.setControlValues("CRBuyItem", bi, _T)
							U.setControlValues("CRSellItems", bi, _F)
							return bi
						end
						function be.step(bi)
							if a1.CRAutoBuy then
								local bj = _mc(_tn(a1.CRShopSyncDelay) or 0.6, 0.2, 5.0)
								if bi - bd.LastAutoBuyAt >= bj then
									bd.LastAutoBuyAt = bi
									if a1.CRShopFailStop and bd.ShopBuyFails >= 3 then
										U.notify("Shop", "Stopped: 3 buys in a row didn't go through", 4)
										a1.CRAutoBuy = _F
										U.clearConn("CRAutoBuy")
										U.safeSetOption("CRAutoBuy", _F)
										bd.ShopBuyFails = 0
									else
										be.buyItem(a1.CRBuyItem, a1.CRBuyAmount or 1, _F)
									end
								end
							else
								bd.ShopBuyFails = 0
							end
							if a1.CRAutoSell then
								local bj = _mc(_tn(a1.CRAutoSellDelay) or 1.5, 0.5, 10.0)
								if bi - bd.LastAutoSellAt >= bj then
									bd.LastAutoSellAt = bi
									be.sellItems(a1.CRSellItems, _F)
								end
							end
							local bj = bd.Labels.ShopMarks
							if bj and type(bj.SetText) == "function" then
								local bk = be.getMarksBalance()
								bj:SetText("Marks: " .. (bk ~= nil and U.commas(bk) or "Unknown"))
							end
							local bk = bd.Labels.ShopStatus
							if bk and type(bk.SetText) == "function" then
								bk:SetText("Shop Status: " .. _ts(bd.LastShopStatus or "Idle"))
							end
						end
						if a4 then
							local bi = a4:AddGroupbox("Shop Scanner & Quick Buy", "package-search")
							bd.Labels.ShopMarks = bi:AddLabel("Marks: Unknown")
							bd.Labels.ShopStatus = bi:AddLabel("Shop Status: Idle")
							if U.canAddControl("CRShopSearch") then
								bi:AddInput("CRShopSearch", {
									Text = "Filter Shop List",
									Default = a1.CRShopSearch or "",
									Placeholder = "Search item name...",
									Callback = function(bj)
										a1.CRShopSearch = bj or ""
										be.syncShopDropdowns()
									end,
								})
							end
							if U.canAddControl("CRShopPromptBuy") then
								bi:AddToggle("CRShopPromptBuy", {
									Text = "Use World Shop Prompts",
									Description = "Travels to shop stands and uses BuyPrompt when remote is missing",
									Default = _F,
									Callback = function(bj)
										a1.CRShopPromptBuy = bj == _T
									end,
								})
							end
							if U.canAddControl("CRShopFailStop") then
								bi:AddToggle("CRShopFailStop", {
									Text = "Stop Auto-Buy After 3 Fails",
									Description = "Turns off Auto Buy if 3 buys in a row don't go through",
									Default = _T,
									Callback = function(bj)
										a1.CRShopFailStop = bj == _T
									end,
								})
							end
							if U.canAddControl("CRShopAutoTool") then
								bi:AddToggle("CRShopAutoTool", {
									Text = "Auto-Buy Missing Tools",
									Description = "Buys Pickaxe / Sickle automatically when missing",
									Default = _F,
									Callback = function(bj)
										a1.CRShopAutoTool = bj == _T
									end,
								})
							end
							if U.canAddControl("CRShopSyncDelay") then
								bi:AddSlider("CRShopSyncDelay", {
									Text = "Watchdog Check Interval",
									Min = 0.2,
									Max = 5.0,
									Default = 0.6,
									Decimals = 1,
									Suffix = "s",
									Callback = function(bj)
										a1.CRShopSyncDelay = _tn(bj) or 0.6
									end,
								})
							end
							bi:AddButton({
								Text = "Scan World Shops & Sync",
								Description = "Finds world BuyPrompts and updates shop dropdowns",
								Callback = function()
									local bj = be.syncShopDropdowns()
									U.notify("Shop", _sf("Synced %d shop items (%d stands)", #bj, #bd.ShopCatalog), 3)
								end,
							})
							bi:AddButtonRow({
								Text = "Quick Buy Pickaxe",
								Callback = function()
									be.buyItem("Pickaxe", 1, _T)
								end,
							}, {
								Text = "Quick Buy Sickle",
								Callback = function()
									be.buyItem("Sickle", 1, _T)
								end,
							})
							bi:AddButton({
								Text = "Quick Buy Health Potion",
								Callback = function()
									be.buyItem("Health Potion", a1.CRBuyAmount or 1, _T)
								end,
							})
							local bj = a4:AddGroupbox("Smart Selling & Craft Batch", "wrench")
							if U.canAddControl("CRSellKeepEquipped") then
								bj:AddToggle("CRSellKeepEquipped", {
									Text = "Protect Equipped Tool",
									Description = "Skips selling whatever tool you currently hold",
									Default = _T,
									Callback = function(bk)
										a1.CRSellKeepEquipped = bk == _T
									end,
								})
							end
							if U.canAddControl("CRSellMinKeep") then
								bj:AddSlider("CRSellMinKeep", {
									Text = "Keep Minimum Stack",
									Min = 0,
									Max = 20,
									Default = 0,
									Decimals = 0,
									Callback = function(bk)
										a1.CRSellMinKeep = _tn(bk) or 0
									end,
								})
							end
							if U.canAddControl("CRAutoSellDelay") then
								bj:AddSlider("CRAutoSellDelay", {
									Text = "Smart Sell Interval",
									Min = 0.5,
									Max = 10.0,
									Default = 1.5,
									Decimals = 1,
									Suffix = "s",
									Callback = function(bk)
										a1.CRAutoSellDelay = _tn(bk) or 1.5
									end,
								})
							end
							if U.canAddControl("CRCraftPreset") then
								bj:AddDropdown("CRCraftPreset", {
									Text = "Recipe Preset",
									Values = bh,
									Default = "Iron Ingot",
									Callback = function(bk)
										if type(bk) == "string" then
											a1.CRCraftPreset = bk
											if #U.trim(a1.CRCraftRecipe or "") == 0 then
												a1.CRCraftRecipe = bk
											end
										end
									end,
								})
							end
							if U.canAddControl("CRCraftBatchCount") then
								bj:AddSlider("CRCraftBatchCount", {
									Text = "Batch Craft Amount",
									Min = 1,
									Max = 25,
									Default = 1,
									Decimals = 0,
									Callback = function(bk)
										a1.CRCraftBatchCount = _tn(bk) or 1
									end,
								})
							end
							bj:AddButton({
								Text = "Craft Batch Now",
								Description = "Crafts the recipe or preset multiple times",
								Callback = function()
									local bk = #U.trim(a1.CRCraftRecipe or "") > 0 and a1.CRCraftRecipe
										or a1.CRCraftPreset
									be.craftRecipe(bk, a1.CRCraftBatchCount or 1, _T)
								end,
							})
							bj:AddButton({
								Text = "Go To Craft Station",
								Description = "Moves to the nearest forge or crafting station",
								Callback = function()
									local bk = be.scanCraftStations()
									local bl = U.getRoot()
									if #bk == 0 then
										U.notify("Crafting", "No crafting stations loaded in workspace", 3)
										return
									end
									if bl then
										table.sort(bk, function(a, b)
											return (a.pos - bl.Position).Magnitude < (b.pos - bl.Position).Magnitude
										end)
									end
									local bm = bk[1]
									if bc.Travel and type(bc.Travel.to) == "function" then
										bc.Travel.to(bm.pos + _vn(0, 2, 3), { label = bm.name, near = 8 })
									end
								end,
							})
						end
					end
					do
						local be = bc.World
						local bf = { "Snowstorms", "Sandstorms", "Storms", "WeatherFX", "Blizzard", "SandStorm" }
						local bh = {
							"AreaPopup",
							"AreaBanner",
							"ZonePopup",
							"LocationPopup",
							"RegionDisplay",
							"ZoneGui",
							"AreaGui",
						}
						local bi = {
							Atmosphere = _T,
							BloomEffect = _T,
							BlurEffect = _T,
							ColorCorrectionEffect = _T,
							DepthOfFieldEffect = _T,
							SunRaysEffect = _T,
							Clouds = _T,
						}
						function be.hideContainerEffects(bj, bk)
							if not bj then
								return 0
							end
							local bl = 0
							local bm, bn = _pc(bj.GetDescendants, bj)
							if not bm or type(bn) ~= "table" then
								return 0
							end
							for _, bo in _ip(bn) do
								local bq, br = _pc(function()
									return bo:IsA("ParticleEmitter")
										or bo:IsA("Beam")
										or bo:IsA("Trail")
										or bo:IsA("Smoke")
										or bo:IsA("Fire")
										or bo:IsA("Sparkles")
								end)
								if bq and br then
									local bs, en = _pc(function()
										return bo.Enabled
									end)
									if bs and en then
										U.snapshotProp(bk, bo, "Enabled")
										_pc(function()
											bo.Enabled = _F
										end)
										bl += 1
									end
								end
							end
							return bl
						end
						function be.toggleHideStorms(bj)
							a1.CRHideStorms = bj == _T
							if a1.CRHideStorms then
								local bk = 0
								if workspace then
									for _, bl in _ip(bf) do
										local bm = U.safeFindChild(workspace, bl, _F)
										if bm then
											bk += be.hideContainerEffects(bm, "weather")
										end
									end
									for _, bl in _ip(workspace:GetChildren()) do
										local bm = bl.Name:lower()
										if
											bm:find("storm", 1, _T)
											or bm:find("blizzard", 1, _T)
											or bm:find("snow", 1, _T)
										then
											bk += be.hideContainerEffects(bl, "weather")
										end
									end
								end
								if bk == 0 then
									U.notify("Visuals", "No storms to hide right now", 3)
								else
									U.notify("Visuals", _sf("Hid %d storm effects", bk), 3)
								end
							else
								U.restoreSnapshotBucket("weather")
							end
						end
						function be.clearAllEffects()
							if not workspace then
								return 0
							end
							local bj, bk = _pc(workspace.GetDescendants, workspace)
							if not bj or type(bk) ~= "table" then
								return 0
							end
							local bl = 0
							for i, bm in _ip(bk) do
								local bn, bo = _pc(function()
									return bm:IsA("ParticleEmitter")
										or bm:IsA("Trail")
										or bm:IsA("Beam")
										or bm:IsA("Smoke")
										or bm:IsA("Fire")
										or bm:IsA("Sparkles")
								end)
								if bn and bo then
									local bq, en = _pc(function()
										return bm.Enabled
									end)
									if bq and en then
										_pc(function()
											bm.Enabled = _F
										end)
										bl += 1
									end
								end
								if i % 4000 == 0 then
									_tkw()
								end
							end
							U.notify("Performance", U.commas(bl) .. " effects switched off", 3)
							return bl
						end
						function be.applyLightingVisuals()
							local bj = a_.Lighting
							if not bj then
								return
							end
							if a1.CRTimeLock then
								U.snapshotProp("lighting", bj, "ClockTime")
								_pc(function()
									bj.ClockTime = _tn(a1.CRClockTime) or 12
								end)
							end
							if a1.CRNoAtmosphere then
								for _, bk in _ip(bj:GetChildren()) do
									local bl, bm = _pc(function()
										return bk.ClassName
									end)
									if bl and bi[bm] then
										if bm == "Atmosphere" then
											U.snapshotProp("lighting", bk, "Density")
											U.snapshotProp("lighting", bk, "Glare")
											U.snapshotProp("lighting", bk, "Haze")
											_pc(function()
												bk.Density = 0
												bk.Glare = 0
												bk.Haze = 0
											end)
										else
											U.snapshotProp("lighting", bk, "Enabled")
											_pc(function()
												bk.Enabled = _F
											end)
										end
									end
								end
							end
							if a1.CRBrightness then
								U.snapshotProp("lighting", bj, "Brightness")
								U.snapshotProp("lighting", bj, "Ambient")
								U.snapshotProp("lighting", bj, "OutdoorAmbient")
								_pc(function()
									bj.Brightness = 3
									bj.Ambient = a1.CRAmbientColor or _cr(160, 160, 160)
									bj.OutdoorAmbient = a1.CRAmbientColor or _cr(160, 160, 160)
								end)
							end
							if a1.CRNoShadows then
								U.snapshotProp("lighting", bj, "GlobalShadows")
								_pc(function()
									bj.GlobalShadows = _F
								end)
							end
							if a1.CRNoWeather then
								U.snapshotProp("lighting", bj, "FogEnd")
								U.snapshotProp("lighting", bj, "FogStart")
								_pc(function()
									bj.FogEnd = 1e6
									bj.FogStart = 1e6
								end)
							end
						end
						function be.restoreLightingVisuals()
							U.restoreSnapshotBucket("lighting")
							local bj = a_.Lighting
							if bj then
								if a3.Brightness ~= nil and not a1.CRBrightness then
									_pc(function()
										bj.Brightness = a3.Brightness
										bj.Ambient = a3.Ambient
										bj.OutdoorAmbient = a3.OutdoorAmbient
									end)
								end
								if a3.GlobalShadows ~= nil and not a1.CRNoShadows then
									_pc(function()
										bj.GlobalShadows = a3.GlobalShadows
									end)
								end
								if a3.FogEnd ~= nil and not a1.CRNoWeather then
									_pc(function()
										bj.FogEnd = a3.FogEnd
										bj.FogStart = a3.FogStart
									end)
								end
							end
						end
						function be.applyAreaPopups()
							local lp = ba
							if not lp then
								return
							end
							local pg = U.safeFindChild(lp, "PlayerGui", _F)
							if not pg then
								return
							end
							if a1.CRHideAreaPopups then
								for _, bj in _ip(pg:GetChildren()) do
									local bk, bl = _pc(function()
										return bj:IsA("ScreenGui")
									end)
									if bk and bl then
										local bm = _F
										for _, bn in _ip(bh) do
											if bj.Name == bn then
												bm = _T
												break
											end
										end
										if not bm then
											local bn = bj.Name:lower()
											if
												(
													bn:find("area", 1, _T)
													or bn:find("region", 1, _T)
													or bn:find("zone", 1, _T)
												)
												and (
													bn:find("popup", 1, _T)
													or bn:find("name", 1, _T)
													or bn:find("banner", 1, _T)
												)
											then
												bm = _T
											end
										end
										if bm then
											local bn, en = _pc(function()
												return bj.Enabled
											end)
											if bn and en then
												U.snapshotProp("popups", bj, "Enabled")
												_pc(function()
													bj.Enabled = _F
												end)
											end
										end
									end
								end
							else
								U.restoreSnapshotBucket("popups")
							end
						end
						function be.runPotatoScan(bj, bk)
							if not workspace then
								return 0
							end
							bd.PotatoToken += 1
							local bl = bd.PotatoToken
							bd.PotatoRunning = _T
							bd.PotatoHiddenCount = 0
							local bm, bn = _pc(workspace.GetDescendants, workspace)
							if not bm or type(bn) ~= "table" then
								bd.PotatoRunning = _F
								return 0
							end
							local bo = #bn
							local bq = 0
							for br, bs in _ip(bn) do
								if bd.PotatoToken ~= bl or bc.Unloaded or S.Unloaded then
									bd.PotatoRunning = _F
									return bq
								end
								local ok, bt = _pc(function()
									if
										bs:IsA("ParticleEmitter")
										or bs:IsA("Trail")
										or bs:IsA("Beam")
										or bs:IsA("Smoke")
										or bs:IsA("Fire")
										or bs:IsA("Sparkles")
									then
										if bs.Enabled then
											U.snapshotProp("potato", bs, "Enabled")
											bs.Enabled = _F
											return _T
										end
									elseif bj and (bs:IsA("Decal") or bs:IsA("Texture")) then
										if bs.Transparency < 1 then
											U.snapshotProp("potato", bs, "Transparency")
											bs.Transparency = 1
											return _T
										end
									elseif bk and bs:IsA("BasePart") then
										if bs.Material ~= Enum.Material.SmoothPlastic then
											U.snapshotProp("potato", bs, "Material")
											bs.Material = Enum.Material.SmoothPlastic
											return _T
										end
									end
									return _F
								end)
								if ok and bt then
									bq += 1
								end
								if br % 3000 == 0 and bo > 0 then
									local bu = _mf((br / bo) * 100)
									bd.PotatoStatusText = _sf("Potato Mode: working (%d%%)", bu)
									local bw = bd.Labels.PotatoStatus
									if bw and type(bw.SetText) == "function" then
										bw:SetText(bd.PotatoStatusText)
									end
									_tkw()
								end
							end
							bd.PotatoRunning = _F
							bd.PotatoHiddenCount = bq
							bd.PotatoStatusText = _sf("Potato Mode: on (%s things hidden)", U.commas(bq))
							local br = bd.Labels.PotatoStatus
							if br and type(br.SetText) == "function" then
								br:SetText(bd.PotatoStatusText)
							end
							return bq
						end
						function be.restorePotato()
							bd.PotatoToken += 1
							bd.PotatoRunning = _F
							local bj = U.restoreSnapshotBucket("potato")
							bd.PotatoHiddenCount = 0
							bd.PotatoStatusText = "Potato Status: Idle"
							local bk = bd.Labels.PotatoStatus
							if bk and type(bk.SetText) == "function" then
								bk:SetText(bd.PotatoStatusText)
							end
							return bj
						end
						function be.setFreecam(bj)
							local on = bj == _T
							a1.CRFreecam = on
							bd.FreecamActive = on
							local rs = a_.RunService
							if rs then
								_pc(rs.UnbindFromRenderStep, rs, "KH_Freecam")
							end
							local bk = U.getCamera()
							local bl = U.getRoot()
							local bm = U.getHum()
							local bn = a_.UserInputService
							if on then
								if bk then
									bd.FreecamOrigType = bk.CameraType
									bd.FreecamOrigSubject = bk.CameraSubject
									bd.FreecamCF = bk.CFrame
									local rx, ry = bk.CFrame:ToEulerAnglesYXZ()
									bd.FreecamLookPitch = rx
									bd.FreecamLookYaw = ry
									_pc(function()
										bk.CameraType = Enum.CameraType.Scriptable
									end)
								end
								if bn then
									bd.FreecamOrigMouseBehavior = bn.MouseBehavior
									bd.FreecamOrigMouseIcon = bn.MouseIconEnabled
								end
								if a1.CRFreecamAnchor and bl then
									_pc(function()
										bl.Anchored = _T
									end)
								end
							else
								if bn then
									_pc(function()
										bn.MouseBehavior = bd.FreecamOrigMouseBehavior or Enum.MouseBehavior.Default
										bn.MouseIconEnabled = bd.FreecamOrigMouseIcon ~= _F
									end)
								end
								if bk then
									_pc(function()
										bk.CameraType = Enum.CameraType.Custom
										if bm then
											bk.CameraSubject = bm
										elseif bd.FreecamOrigSubject then
											bk.CameraSubject = bd.FreecamOrigSubject
										end
									end)
								end
								if bl and not a1.CRFreezeChar then
									_pc(function()
										bl.Anchored = _F
									end)
								end
								bd.FreecamCF = nil
							end
						end
						function be.renderFreecam(dt)
							if not a1.CRFreecam or not bd.FreecamActive then
								return
							end
							local bj = U.getCamera()
							local bk = a_.UserInputService
							if not bj or not bk then
								return
							end
							local bl = _v2(0, 0)
							local bm = _F
							_pc(function()
								bm = bk:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
								if bm and type(bk.GetMouseDelta) == "function" then
									bl = bk:GetMouseDelta()
								end
							end)
							if bm then
								_pc(function()
									bk.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
								end)
								bd.FreecamLookYaw -= bl.X * 0.004
								bd.FreecamLookPitch = _mc(bd.FreecamLookPitch - bl.Y * 0.004, -1.52, 1.52)
							else
								_pc(function()
									bk.MouseBehavior = Enum.MouseBehavior.Default
								end)
							end
							local bn = _CF.fromEulerAnglesYXZ(bd.FreecamLookPitch, bd.FreecamLookYaw, 0)
							local bo = (bd.FreecamCF and bd.FreecamCF.Position) or bj.CFrame.Position
							local bq = _cf(bo) * bn
							local br = _V3.zero
							_pc(function()
								if bk:IsKeyDown(Enum.KeyCode.W) then
									br += bq.LookVector
								end
								if bk:IsKeyDown(Enum.KeyCode.S) then
									br -= bq.LookVector
								end
								if bk:IsKeyDown(Enum.KeyCode.D) then
									br += bq.RightVector
								end
								if bk:IsKeyDown(Enum.KeyCode.A) then
									br -= bq.RightVector
								end
								if bk:IsKeyDown(Enum.KeyCode.E) or bk:IsKeyDown(Enum.KeyCode.Space) then
									br += _vn(0, 1, 0)
								end
								if bk:IsKeyDown(Enum.KeyCode.Q) or bk:IsKeyDown(Enum.KeyCode.LeftShift) then
									br -= _vn(0, 1, 0)
								end
							end)
							local bs = _mc(_tn(a1.CRFreecamSpeed) or 65, 5, 400)
							if br.Magnitude > 0 then
								bo += br.Unit * bs * _mc(dt or 0.016, 0.001, 0.1)
							end
							local bt = _cf(bo) * bn
							bd.FreecamCF = bt
							_pc(function()
								bj.CameraType = Enum.CameraType.Scriptable
								bj.CFrame = bt
							end)
						end
						function be.stepNpcEsp()
							if not a1.CRWorldEsp_NPCs then
								return
							end
							if type(aY.upsertEsp) ~= "function" or type(aY.pruneEspBucket) ~= "function" then
								return
							end
							local bj = {}
							if workspace then
								for _, bk in _ip({ "NPCS", "NPCs", "ClientNPCS" }) do
									local bl = U.safeFindChild(workspace, bk, _F)
									if bl then
										for _, bm in _ip(bl:GetChildren()) do
											bj[bm] = _T
											_pc(
												aY.upsertEsp,
												"NPC",
												bm,
												bm.Name,
												_cr(160, 255, 190),
												a1.CRWorldEspRange or 1200,
												a1.CRWorldEspDistance ~= _F,
												_F,
												_F,
												_T
											)
										end
									end
								end
							end
							_pc(aY.pruneEspBucket, "NPC", bj)
						end
						function be.restoreAll()
							be.setFreecam(_F)
							a1.CRTimeLock = _F
							a1.CRNoAtmosphere = _F
							a1.CRHideStorms = _F
							a1.CRHideAreaPopups = _F
							a1.CRWorldEsp_NPCs = _F
							be.restoreLightingVisuals()
							U.restoreSnapshotBucket("weather")
							U.restoreSnapshotBucket("popups")
							be.restorePotato()
							if ba and a3.MinZoom ~= nil then
								_pc(function()
									ba.CameraMinZoomDistance = a3.MinZoom
								end)
							end
							if type(aY.clearEspTag) == "function" then
								_pc(aY.clearEspTag, "NPC")
							end
						end
						function be.step(bj)
							if bj - bd.LastVisualTick >= 0.45 then
								bd.LastVisualTick = bj
								if
									a1.CRTimeLock
									or a1.CRNoAtmosphere
									or a1.CRBrightness
									or a1.CRNoShadows
									or a1.CRNoWeather
								then
									be.applyLightingVisuals()
								end
								if a1.CRPotatoAutoClean and a1.CRPotato and workspace then
									be.hideContainerEffects(workspace, "potato")
								end
							end
							if a1.CRHideAreaPopups and bj - bd.LastPopupTick >= 0.6 then
								bd.LastPopupTick = bj
								be.applyAreaPopups()
							end
							if a1.CRWorldEsp_NPCs and bj - bd.LastNpcEspTick >= 0.5 then
								bd.LastNpcEspTick = bj
								be.stepNpcEsp()
							end
						end
						if a5 then
							local bj = a5:AddGroupbox("Atmosphere, Time & Storms", "cloud-rain-wind")
							if U.canAddControl("CRTimeLock") then
								bj:AddToggle("CRTimeLock", {
									Text = "Lock Time Of Day",
									Default = _F,
									Callback = function(bk)
										a1.CRTimeLock = bk == _T
										if a1.CRTimeLock then
											be.applyLightingVisuals()
										else
											be.restoreLightingVisuals()
										end
									end,
								})
							end
							if U.canAddControl("CRClockTime") then
								bj:AddSlider("CRClockTime", {
									Text = "Clock Time",
									Min = 0,
									Max = 24,
									Default = 12,
									Decimals = 1,
									Suffix = "h",
									Callback = function(bk)
										a1.CRClockTime = _tn(bk) or 12
										if a1.CRTimeLock then
											be.applyLightingVisuals()
										end
									end,
								})
							end
							if U.canAddControl("CRNoAtmosphere") then
								bj:AddToggle("CRNoAtmosphere", {
									Text = "Disable Atmosphere & PostFX",
									Description = "Clears Atmosphere haze, Bloom, Blur, SunRays, ColorCorrection",
									Default = _F,
									Callback = function(bk)
										a1.CRNoAtmosphere = bk == _T
										if a1.CRNoAtmosphere then
											be.applyLightingVisuals()
										else
											be.restoreLightingVisuals()
										end
									end,
								})
							end
							if U.canAddControl("CRHideStorms") then
								bj:AddToggle("CRHideStorms", {
									Text = "Hide Storms",
									Description = "Hides Snowstorms and Sandstorm weather effects",
									Default = _F,
									Callback = function(bk)
										be.toggleHideStorms(bk)
									end,
								})
							end
							if U.canAddControl("CRHideAreaPopups") then
								bj:AddToggle("CRHideAreaPopups", {
									Text = "No Area Name Popups",
									Description = "Hides zone/area transition banners",
									Default = _F,
									Callback = function(bk)
										a1.CRHideAreaPopups = bk == _T
										be.applyAreaPopups()
									end,
								})
							end
							bj:AddButton({
								Text = "Clear All Effects",
								Description = "One-shot disables active particles, trails, beams, fire and smoke",
								Callback = function()
									_tks(function()
										be.clearAllEffects()
									end)
								end,
							})
							bj:AddButton({
								Text = "Restore Lighting Defaults",
								Callback = function()
									a1.CRTimeLock = _F
									a1.CRNoAtmosphere = _F
									U.safeSetOption("CRTimeLock", _F)
									U.safeSetOption("CRNoAtmosphere", _F)
									be.restoreLightingVisuals()
									U.notify("Visuals", "Restored original lighting settings", 3)
								end,
							})
							local bk = a5:AddGroupbox("Freecam & World Extras", "eye")
							if U.canAddControl("CRFreecam") then
								local bl = bk:AddToggle("CRFreecam", {
									Text = "Freecam",
									Description = "Detaches camera (WASD + Right-Mouse look)",
									Default = _F,
									Callback = function(bm)
										be.setFreecam(bm)
									end,
								})
								if aZ and type(aZ.BindKeybind) == "function" then
									aZ:BindKeybind(bl, {
										Default = Enum.KeyCode.F4,
										Mode = "Toggle",
										Callback = function()
											be.setFreecam(bl.Value)
										end,
									})
								end
							end
							if U.canAddControl("CRFreecamSpeed") then
								bk:AddSlider("CRFreecamSpeed", {
									Text = "Freecam Speed",
									Min = 10,
									Max = 300,
									Default = 65,
									Decimals = 0,
									Callback = function(bl)
										a1.CRFreecamSpeed = _tn(bl) or 65
									end,
								})
							end
							if U.canAddControl("CRFreecamAnchor") then
								bk:AddToggle("CRFreecamAnchor", {
									Text = "Anchor Character In Freecam",
									Default = _T,
									Callback = function(bl)
										a1.CRFreecamAnchor = bl == _T
										if a1.CRFreecam then
											local bm = U.getRoot()
											if bm then
												_pc(function()
													bm.Anchored = a1.CRFreecamAnchor
												end)
											end
										end
									end,
								})
							end
							if U.canAddControl("CRMinZoomUnlock") then
								bk:AddToggle("CRMinZoomUnlock", {
									Text = "Unlock First-Person Min Zoom",
									Default = _F,
									Callback = function(bl)
										a1.CRMinZoomUnlock = bl == _T
										if ba then
											if bl then
												if a3.MinZoom == nil then
													_pc(function()
														a3.MinZoom = ba.CameraMinZoomDistance
													end)
												end
												_pc(function()
													ba.CameraMinZoomDistance = 0
												end)
											elseif a3.MinZoom ~= nil then
												_pc(function()
													ba.CameraMinZoomDistance = a3.MinZoom
												end)
											end
										end
									end,
								})
							end
							if U.canAddControl("CRWorldEsp_NPCs") then
								bk:AddToggle("CRWorldEsp_NPCs", {
									Text = "NPC ESP",
									Description = "Highlights talking NPCs in range",
									Default = _F,
									Callback = function(bl)
										a1.CRWorldEsp_NPCs = bl == _T
										if not bl and type(aY.clearEspTag) == "function" then
											_pc(aY.clearEspTag, "NPC")
										end
									end,
								})
							end
							bk:AddButton({
								Text = "Reset Camera",
								Callback = function()
									be.setFreecam(_F)
									U.safeSetOption("CRFreecam", _F)
									local bl = U.getCamera()
									local bm = U.getHum()
									if bl then
										_pc(function()
											bl.CameraType = Enum.CameraType.Custom
											if bm then
												bl.CameraSubject = bm
											end
										end)
									end
								end,
							})
							local bl = a5:AddGroupbox("Potato Optimizer & FPS", "cpu")
							bd.Labels.PotatoStatus = bl:AddLabel(bd.PotatoStatusText)
							if U.canAddControl("CRPotatoDecals") then
								bl:AddToggle("CRPotatoDecals", {
									Text = "Hide Decals & Textures",
									Default = _F,
									Callback = function(bm)
										a1.CRPotatoDecals = bm == _T
									end,
								})
							end
							if U.canAddControl("CRPotatoLowMesh") then
								bl:AddToggle("CRPotatoLowMesh", {
									Text = "Smooth Plastic Materials",
									Default = _F,
									Callback = function(bm)
										a1.CRPotatoLowMesh = bm == _T
									end,
								})
							end
							if U.canAddControl("CRPotatoAutoClean") then
								bl:AddToggle("CRPotatoAutoClean", {
									Text = "Auto-Clean New Effects",
									Default = _F,
									Callback = function(bm)
										a1.CRPotatoAutoClean = bm == _T
									end,
								})
							end
							bl:AddButton({
								Text = "Run Deep Potato Scan",
								Description = "Throttled workspace scan hiding particles, decals and heavy materials",
								Callback = function()
									_tks(function()
										local bm = be.runPotatoScan(a1.CRPotatoDecals, a1.CRPotatoLowMesh)
										U.notify(
											"Performance",
											"Potato scan finished: " .. U.commas(bm) .. " items optimized",
											3
										)
									end)
								end,
							})
							bl:AddButton({
								Text = "Restore Potato Changes",
								Callback = function()
									local bm = be.restorePotato()
									U.notify("Performance", "Restored " .. U.commas(bm) .. " properties", 3)
								end,
							})
						end
					end
					do
						local be = bc.Travel
						local bf = "KatalystHub/CloverRPG"
						local bh = "KatalystHub/CloverRPG/waypoints.json"
						function be.isBroomBusy()
							return a1.CRAutoRace == _T or bd.TravelActive == _T
						end
						function be.snapTo(bi)
							local bj = U.parseVec3(bi)
							local bk = U.getRoot()
							if not bk or not bj then
								return _F
							end
							U.zeroVelocity(bk)
							local ok = _pc(function()
								local bl = bk.CFrame.Rotation
								bk.CFrame = _cf(bj) * bl
							end)
							return ok
						end
						function be.hasClearPath(bi, bj)
							if not workspace or not bi or not bj then
								return _T
							end
							local bk = bj - bi
							local bl = bk.Magnitude
							if bl < 0.5 then
								return _T
							end
							local bm = bk.Unit
							local bn = _RP.new()
							bn.FilterType = Enum.RaycastFilterType.Exclude
							local bo = U.getChar()
							bn.FilterDescendantsInstances = bo and { bo } or {}
							local bq = 24
							local br = _vn(3, 5, 3)
							local bs = 0
							local bt = 64
							for _ = 1, bt do
								if bs >= bl then
									break
								end
								local bu = _mn(bq, bl - bs)
								local bw = _cf(bi + bm * bs)
								local bx, by = _pc(workspace.Blockcast, workspace, bw, br, bm * bu, bn)
								if bx and by ~= nil then
									return _F
								end
								bs += bu
							end
							return _T
						end
						function be.stopTravel()
							if bd.TravelActive then
								bd.TravelToken += 1
								bd.TravelActive = _F
								bd.TravelLabel = "Idle"
								bd.TravelGoal = nil
								local bi = U.getRoot()
								U.zeroVelocity(bi)
								local bj = bd.Labels.TravelStatus
								if bj and type(bj.SetText) == "function" then
									bj:SetText("Travel: Idle")
								end
								U.notify("Travel", "Stopped moving you", 2)
							end
						end
						function be.to(bi, bj)
							local bk = U.parseVec3(bi)
							if not bk then
								return _F, "invalid_pos"
							end
							local o = type(bj) == "table" and bj or {}
							local bl = _ts(o.label or "destination")
							local bm = _tn(o.near) or 6
							local bn = _mx(_tn(o.speed or a1.CRTravelSpeed) or 120, 40)
							local bo = _ts(o.mode or a1.CRTravelMode or "Tween / Lerp")
							local bq = o.keepGoing
							local br = o.onStatus
							local bs = U.getRoot()
							if not bs then
								return _F, "no_root"
							end
							bd.TravelToken += 1
							local bt = bd.TravelToken
							bd.TravelActive = _T
							bd.TravelLabel = bl
							bd.TravelGoal = bk
							local function bu(bw)
								bd.TravelLabel = bw
								local bx = bd.Labels.TravelStatus
								if bx and type(bx.SetText) == "function" then
									bx:SetText("Travel: " .. bw)
								end
								if type(br) == "function" then
									_pc(br, bw)
								end
							end
							bu("Moving to " .. bl)
							if ba and type(ba.RequestStreamAroundAsync) == "function" then
								_pc(ba.RequestStreamAroundAsync, ba, bk)
							end
							if bo == "Instant Snap" then
								local bw = be.snapTo(bk)
								bd.TravelActive = _F
								bu("Idle")
								return bw, bw and "arrived" or "snap_failed"
							end
							local bw = bs.Position
							local bx = (bk - bw).Magnitude
							if bx <= bm then
								be.snapTo(bk)
								bd.TravelActive = _F
								bu("Idle")
								return _T, "arrived"
							end
							local by = { bk }
							if (bo == "Clear-Path Flight" or a1.CRTravelClearPath) and not be.hasClearPath(bw, bk) then
								local bz = _mx(_tn(a1.CRTravelHeightOffset) or 12, 16)
								local bA = _mx(bw.Y, bk.Y) + bz
								by = { _vn(bw.X, bA, bw.Z), _vn(bk.X, bA, bk.Z), bk }
							end
							local bz = a1.CRNoclip
							if not bz and bc.Move and type(bc.Move.setNoclipTemp) == "function" then
								bc.Move.setNoclipTemp(_T)
							end
							local bA = _T
							local bB = "arrived"
							local bC = 180
							local bD = 0
							for _, wp in _ip(by) do
								local bE = U.getRoot()
								if not bE then
									bA = _F
									bB = "no_root"
									break
								end
								local bF = bE.Position
								local bG = (wp - bF).Magnitude
								if bG > 2 then
									local bH = _mc(math.ceil(bG / (bn * 0.05)), 1, 60)
									for i = 1, bH do
										bD += 1
										if bD > bC then
											bA = _F
											bB = "timeout"
											break
										end
										if bc.Unloaded or S.Unloaded or bd.TravelToken ~= bt or not U.isAlive() then
											bA = _F
											bB = "stopped"
											break
										end
										if type(bq) == "function" then
											local bI, bJ = _pc(bq)
											if bI and bJ == _F then
												bA = _F
												bB = "stopped"
												break
											end
										end
										local bI = U.getRoot()
										if not bI then
											bA = _F
											bB = "no_root"
											break
										end
										local bJ = i / bH
										local bK = bF:Lerp(wp, bJ)
										U.zeroVelocity(bI)
										_pc(function()
											bI.CFrame = _cf(bK, _vn(wp.X, bK.Y, wp.Z))
										end)
										_tkw(0.04)
									end
								end
								if not bA then
									break
								end
							end
							if bA then
								be.snapTo(bk)
							end
							if not bz and bc.Move and type(bc.Move.setNoclipTemp) == "function" then
								bc.Move.setNoclipTemp(_F)
							end
							bd.TravelActive = _F
							bd.TravelGoal = nil
							bu("Idle")
							if not bA and bB ~= "stopped" then
								U.notify("Travel", "Couldn't get to " .. bl .. " (" .. _ts(bB) .. ")", 4)
							end
							return bA, bB
						end
						function be.scanPOIs()
							local bi = {}
							local bj = {}
							local function bk(bl, bm)
								if type(bl) ~= "string" or #bl == 0 or not bm or bj[bl] then
									return
								end
								bj[bl] = _T
								_tin(bi, { name = bl, pos = bm })
							end
							bk("Bael Arena", aY.BAEL_ARENA_POS or _vn(9617.43, 408.06, 2919))
							bk("Grimoire Tower", aY.GRIMOIRE_TOWER_POS or _vn(1126.21, 439.05, 2785.96))
							if workspace then
								for _, bl in _ip({
									"Places",
									"PointsOfInterest",
									"POI",
									"Waypoints",
									"Teleports",
									"Shrines",
									"Spawns",
								}) do
									local bm = U.safeFindChild(workspace, bl, _F)
									if bm then
										for _, bn in _ip(bm:GetChildren()) do
											local bo = U.getInstancePos(bn)
											if bo then
												bk(bn.Name, bo)
											end
										end
									end
								end
								local bl = U.safeFindChild(workspace, "Map", _F)
								if bl then
									for _, bm in _ip(bl:GetChildren()) do
										if bm:IsA("Model") or bm:IsA("Folder") then
											local bn = U.getInstancePos(bm)
											if bn then
												bk("Map: " .. bm.Name, bn)
											end
										end
									end
								end
								local bm = U.safeFindChild(workspace, "ProfessionNodes", _F)
								if bm then
									local bn = U.safeFindChild(bm, "Ores", _F)
									local bo = U.safeFindChild(bm, "Crops", _F)
									if bn and bn:GetChildren()[1] then
										bk("Nearest Ore Field", U.getInstancePos(bn:GetChildren()[1]))
									end
									if bo and bo:GetChildren()[1] then
										bk("Nearest Crop Field", U.getInstancePos(bo:GetChildren()[1]))
									end
								end
							end
							bd.POIs = bi
							local bl = {}
							for _, bm in _ip(bi) do
								_tin(bl, bm.name)
							end
							return bl
						end
						function be.goToPOI(bi)
							local bj = _ts(bi or a1.CRTravelPOI or "")
							if #bd.POIs == 0 then
								be.scanPOIs()
							end
							for _, bk in _ip(bd.POIs) do
								if bk.name == bj then
									return be.to(bk.pos + _vn(0, 4, 0), { label = bk.name })
								end
							end
							U.notify("Travel", "Landmark '" .. bj .. "' is not loaded", 3)
							return _F
						end
						function be.loadWaypoints()
							local bi = U.readJsonFile(bh)
							local bj = {}
							if type(bi) == "table" then
								for bk, bl in _pr(bi) do
									local bm = U.parseVec3(bl)
									if type(bk) == "string" and #bk > 0 and bm then
										bj[bk] = bm
									end
								end
							end
							bd.Waypoints = bj
							return bj
						end
						function be.persistWaypoints()
							U.ensureVfsFolder("KatalystHub")
							U.ensureVfsFolder(bf)
							local bi = {}
							for bj, bk in _pr(bd.Waypoints) do
								bi[bj] = U.toVec3Array(bk)
							end
							return U.writeJsonFile(bh, bi)
						end
						function be.getWaypointNames()
							local bi = {}
							for bj in _pr(bd.Waypoints) do
								_tin(bi, bj)
							end
							table.sort(bi)
							if #bi == 0 then
								bi = { "-- None --" }
							end
							return bi
						end
						function be.saveCurrentWaypoint(bi)
							local bj = U.trim(bi or a1.CRWaypointName or "")
							if #bj == 0 then
								bj = "Spot " .. _ts(os.clock()):sub(1, 5)
							end
							local bk = U.getRoot()
							if not bk then
								U.notify("Waypoints", "Character not spawned yet", 3)
								return _F
							end
							bd.Waypoints[bj] = bk.Position
							be.persistWaypoints()
							U.setControlValues("CRWaypointPick", be.getWaypointNames(), _F)
							U.safeSetOption("CRWaypointPick", bj)
							a1.CRWaypointPick = bj
							U.notify("Waypoints", "Saved as " .. bj, 3)
							return _T
						end
						function be.deleteWaypoint(bi)
							local bj = U.trim(bi or a1.CRWaypointPick or "")
							if #bj == 0 or bj == "-- None --" or not bd.Waypoints[bj] then
								U.notify("Waypoints", "Pick a saved waypoint first", 3)
								return _F
							end
							bd.Waypoints[bj] = nil
							be.persistWaypoints()
							local bk = be.getWaypointNames()
							U.setControlValues("CRWaypointPick", bk, _T)
							a1.CRWaypointPick = bk[1] or ""
							U.notify("Waypoints", "Removed " .. bj, 3)
							return _T
						end
						function be.getPlayerNames()
							local bi = { "-- None --" }
							if not a_.Players then
								return bi
							end
							for _, bj in _ip(a_.Players:GetPlayers()) do
								if bj ~= ba then
									_tin(bi, bj.Name)
								end
							end
							return bi
						end
						function be.findPlayer(bi)
							local q = U.trim(bi or ""):lower()
							if #q == 0 or q == "-- none --" or not a_.Players then
								return nil
							end
							for _, bj in _ip(a_.Players:GetPlayers()) do
								if bj ~= ba then
									if bj.Name:lower() == q or bj.DisplayName:lower() == q then
										return bj
									end
								end
							end
							for _, bj in _ip(a_.Players:GetPlayers()) do
								if bj ~= ba then
									if bj.Name:lower():find(q, 1, _T) or bj.DisplayName:lower():find(q, 1, _T) then
										return bj
									end
								end
							end
							return nil
						end
						function be.teleportToPlayer(bi)
							local bj = be.findPlayer(bi)
							if not bj then
								U.notify("Travel", "Pick a player first", 3)
								return _F
							end
							local bk = nil
							_pc(function()
								bk = bj.Character
							end)
							local bl = bk
								and (U.safeFindChild(bk, "HumanoidRootPart", _F) or U.safeFindClass(bk, "BasePart", _F))
							if not bl then
								U.notify("Travel", bj.Name .. " is not spawned in", 3)
								return _F
							end
							return be.to(bl.Position + _vn(0, 2, 3), { label = bj.Name })
						end
						function be.spectatePlayer(bi)
							local bj = U.getCamera()
							if not bj then
								return _F
							end
							if a1.CRSpectate then
								return be.stopSpectate()
							end
							local bk = be.findPlayer(bi)
							if not bk then
								U.notify("Spectate", "Pick a player first", 3)
								return _F
							end
							local bl = nil
							_pc(function()
								bl = bk.Character
							end)
							local bm = bl and U.safeFindClass(bl, "Humanoid", _F)
							if not bm then
								U.notify("Spectate", bk.Name .. " has no active humanoid", 3)
								return _F
							end
							a1.CRSpectate = _T
							a3.SpectateTarget = bk
							_pc(function()
								bj.CameraSubject = bm
							end)
							U.notify("Spectate", "Spectating " .. bk.Name, 2)
							return _T
						end
						function be.stopSpectate()
							a1.CRSpectate = _F
							a3.SpectateTarget = nil
							local bi = U.getCamera()
							local bj = U.getHum()
							if bi and bj then
								_pc(function()
									bi.CameraSubject = bj
								end)
							end
							return _T
						end
						function be.applyIdentityMask()
							local bi = U.trim(a1.CRMyDisplay or "")
							local bj = U.trim(a1.CRMyUsername or "")
							local bk = U.getChar()
							if bk then
								local bl = U.getHum()
								if bl and #bi > 0 then
									U.snapshotProp("identity", bl, "DisplayName")
									_pc(function()
										bl.DisplayName = bi
									end)
								end
								for _, bm in _ip(bk:GetDescendants()) do
									local bn, bo = _pc(function()
										return bm:IsA("TextLabel")
									end)
									if bn and bo then
										local bq, br = _pc(function()
											return bm.Text
										end)
										if bq and type(br) == "string" and ba then
											if
												(#bi > 0 and br:find(ba.DisplayName, 1, _T))
												or (#bj > 0 and br:find(ba.Name, 1, _T))
											then
												U.snapshotProp("identity", bm, "Text")
												local bs = br
												if #bj > 0 then
													bs = bs:gsub(
														ba.Name:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"),
														bj
													)
												end
												if #bi > 0 then
													bs = bs:gsub(
														ba.DisplayName:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"),
														bi
													)
												end
												_pc(function()
													bm.Text = bs
												end)
											end
										end
									end
								end
							end
						end
						function be.restoreIdentity()
							U.restoreSnapshotBucket("identity")
						end
						function be.anonymizeText(bi)
							local bj = _ts(bi or "")
							if not a_.Players then
								return bj
							end
							for _, bk in _ip(a_.Players:GetPlayers()) do
								for _, bl in _ip({ bk.Name, bk.DisplayName }) do
									if type(bl) == "string" and #bl >= 3 then
										local bm = bl:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
										local bn = (bk == ba) and "me" or "a player"
										bj = bj:gsub(bm, bn)
									end
								end
							end
							return bj
						end
						function be.setHideOtherPlayers(bi)
							a1.CRHideOtherPlayers = bi == _T
							if not a_.Players then
								return
							end
							if a1.CRHideOtherPlayers then
								for _, bj in _ip(a_.Players:GetPlayers()) do
									if bj ~= ba then
										local bk = nil
										_pc(function()
											bk = bj.Character
										end)
										if bk then
											for _, bl in _ip(bk:GetDescendants()) do
												local bm, bn = _pc(function()
													return bl:IsA("BasePart") or bl:IsA("Decal")
												end)
												if bm and bn then
													U.snapshotProp("otherPlayers", bl, "LocalTransparencyModifier")
													_pc(function()
														bl.LocalTransparencyModifier = 1
													end)
												end
											end
										end
									end
								end
							else
								U.restoreSnapshotBucket("otherPlayers")
							end
						end
						function be.voidDrop()
							local bi = U.getRoot()
							if not bi then
								return _F
							end
							local bj = -500
							if workspace then
								local bk, bl = _pc(function()
									return workspace.FallenPartsDestroyHeight
								end)
								if bk and type(bl) == "number" then
									bj = bl
								end
							end
							return be.snapTo(_vn(bi.Position.X, bj - 50, bi.Position.Z))
						end
						function be.step(bi)
							if U.isAlive() then
								local bj = U.getRoot()
								if bj then
									_pc(function()
										bd.LastAliveCF = bj.CFrame
									end)
								end
							end
							if a1.CRHideOtherPlayers and bi - bd.LastPlayerSyncTick >= 0.75 then
								bd.LastPlayerSyncTick = bi
								be.setHideOtherPlayers(_T)
							end
							if a1.CRSpectate and a3.SpectateTarget then
								local bj = U.getCamera()
								local bk = nil
								_pc(function()
									bk = a3.SpectateTarget.Character
								end)
								local bl = bk and U.safeFindClass(bk, "Humanoid", _F)
								if bj and bl and bj.CameraSubject ~= bl then
									_pc(function()
										bj.CameraSubject = bl
									end)
								end
							end
						end
						be.loadWaypoints()
						if a6 then
							local bi = a6:AddGroupbox("Landmarks & Travel Engine", "compass")
							bd.Labels.TravelStatus = bi:AddLabel("Travel: Idle")
							if U.canAddControl("CRTravelMode") then
								bi:AddDropdown("CRTravelMode", {
									Text = "Travel Mode",
									Values = { "Tween / Lerp", "Clear-Path Flight", "Instant Snap" },
									Default = "Tween / Lerp",
									Callback = function(bj)
										if type(bj) == "string" then
											a1.CRTravelMode = bj
										end
									end,
								})
							end
							if U.canAddControl("CRTravelClearPath") then
								bi:AddToggle("CRTravelClearPath", {
									Text = "Obstacle Clear-Path Check",
									Description = "Lifts path over walls using workspace Blockcast",
									Default = _T,
									Callback = function(bj)
										a1.CRTravelClearPath = bj == _T
									end,
								})
							end
							if U.canAddControl("CRTravelHeightOffset") then
								bi:AddSlider("CRTravelHeightOffset", {
									Text = "Clearance Height Offset",
									Min = 0,
									Max = 80,
									Default = 12,
									Decimals = 0,
									Suffix = " st",
									Callback = function(bj)
										a1.CRTravelHeightOffset = _tn(bj) or 12
									end,
								})
							end
							local bj = be.scanPOIs()
							if U.canAddControl("CRTravelPOI") then
								bi:AddDropdown("CRTravelPOI", {
									Text = "Landmark / POI",
									Values = bj,
									Default = bj[1] or "Bael Arena",
									Callback = function(bk)
										if type(bk) == "string" then
											a1.CRTravelPOI = bk
										end
									end,
								})
							end
							bi:AddButtonRow({
								Text = "Go To Landmark",
								Callback = function()
									_tks(function()
										be.goToPOI(a1.CRTravelPOI)
									end)
								end,
							}, {
								Text = "Refresh Landmarks",
								Callback = function()
									local bk = be.scanPOIs()
									U.setControlValues("CRTravelPOI", bk, _T)
									U.notify("Travel", _sf("Found %d landmarks", #bk), 2)
								end,
							})
							bi:AddButton({
								Text = "Stop Travel",
								Description = "Cancels any active movement or teleport",
								Callback = function()
									be.stopTravel()
								end,
							})
							if U.canAddControl("CRTravelCoords") then
								bi:AddInput("CRTravelCoords", {
									Text = "Custom XYZ",
									Default = a1.CRTravelCoords or "9617, 408, 2919",
									Placeholder = "X, Y, Z",
									Callback = function(bk)
										a1.CRTravelCoords = bk or ""
									end,
								})
							end
							bi:AddButton({
								Text = "Teleport To XYZ",
								Callback = function()
									local bk = U.parseVec3(a1.CRTravelCoords)
									if not bk then
										U.notify("Travel", "Enter X, Y, Z coordinates first", 3)
										return
									end
									_tks(function()
										be.to(bk, { label = "XYZ spot" })
									end)
								end,
							})
							local bk = a6:AddGroupbox("Waypoints & Recovery", "bookmark-plus")
							if U.canAddControl("CRWaypointName") then
								bk:AddInput("CRWaypointName", {
									Text = "Waypoint Name",
									Default = a1.CRWaypointName or "Spot 1",
									Placeholder = "My Spot",
									Callback = function(bl)
										a1.CRWaypointName = bl or ""
									end,
								})
							end
							local bl = be.getWaypointNames()
							if U.canAddControl("CRWaypointPick") then
								bk:AddDropdown("CRWaypointPick", {
									Text = "Saved Waypoints",
									Values = bl,
									Default = bl[1] or "-- None --",
									Callback = function(bm)
										if type(bm) == "string" then
											a1.CRWaypointPick = bm
										end
									end,
								})
							end
							bk:AddButtonRow({
								Text = "Save Current Spot",
								Callback = function()
									be.saveCurrentWaypoint(a1.CRWaypointName)
								end,
							}, {
								Text = "Go To Waypoint",
								Callback = function()
									local bm = U.trim(a1.CRWaypointPick or "")
									local bn = bd.Waypoints[bm]
									if not bn then
										U.notify("Waypoints", "Pick a saved waypoint first", 3)
										return
									end
									_tks(function()
										be.to(bn + _vn(0, 2, 0), { label = bm })
									end)
								end,
							})
							bk:AddButton({
								Text = "Delete Selected Waypoint",
								Callback = function()
									be.deleteWaypoint(a1.CRWaypointPick)
								end,
							})
							bk:AddButtonRow({
								Text = "Return To Last Alive",
								Callback = function()
									if bd.LastAliveCF then
										_tks(function()
											be.to(bd.LastAliveCF.Position, { label = "last alive spot" })
										end)
									else
										U.notify("Travel", "No alive position recorded yet", 3)
									end
								end,
							}, {
								Text = "Return To Death Spot",
								Callback = function()
									if a1.LastDeathPos then
										_tks(function()
											be.to(a1.LastDeathPos, { label = "death spot" })
										end)
									else
										U.notify("Travel", "No death position recorded yet", 3)
									end
								end,
							})
							local bm = a6:AddGroupbox("Player Target & Identity Spoof", "users")
							local bn = be.getPlayerNames()
							if U.canAddControl("CRTargetPlayerDrop") then
								bm:AddDropdown("CRTargetPlayerDrop", {
									Text = "Player List",
									Values = bn,
									Default = "-- None --",
									Callback = function(bo)
										if type(bo) == "string" then
											a1.CRTargetPlayerDrop = bo
											if bo ~= "-- None --" then
												a1.CRTheirUsername = bo
											end
										end
									end,
								})
							end
							bm:AddButtonRow({
								Text = "Refresh Players",
								Callback = function()
									local bo = be.getPlayerNames()
									U.setControlValues("CRTargetPlayerDrop", bo, _T)
								end,
							}, {
								Text = "Teleport To Player",
								Callback = function()
									local q = (a1.CRTargetPlayerDrop and a1.CRTargetPlayerDrop ~= "-- None --")
											and a1.CRTargetPlayerDrop
										or a1.CRTheirUsername
									_tks(function()
										be.teleportToPlayer(q)
									end)
								end,
							})
							bm:AddButton({
								Text = "Spectate Selected Player",
								Callback = function()
									local q = (a1.CRTargetPlayerDrop and a1.CRTargetPlayerDrop ~= "-- None --")
											and a1.CRTargetPlayerDrop
										or a1.CRTheirUsername
									be.spectatePlayer(q)
								end,
							})
							if U.canAddControl("CRMyUsername") then
								bm:AddInput("CRMyUsername", {
									Text = "Local Username Mask",
									Default = a1.CRMyUsername or "",
									Placeholder = "Masked username",
									Callback = function(bo)
										a1.CRMyUsername = bo or ""
										be.applyIdentityMask()
									end,
								})
							end
							if U.canAddControl("CRMyDisplay") then
								bm:AddInput("CRMyDisplay", {
									Text = "New Display Name",
									Default = a1.CRMyDisplay or "",
									Placeholder = "New display name",
									Callback = function(bo)
										a1.CRMyDisplay = bo or ""
										be.applyIdentityMask()
									end,
								})
							end
							if U.canAddControl("CRHideOtherPlayers") then
								bm:AddToggle("CRHideOtherPlayers", {
									Text = "Hide Other Players",
									Description = "Makes other players invisible on your screen",
									Default = _F,
									Callback = function(bo)
										be.setHideOtherPlayers(bo)
									end,
								})
							end
							bm:AddButton({
								Text = "Drop Into Void",
								Color = "Risky",
								Description = "Moves below FallenPartsDestroyHeight to force quick reset",
								Callback = function()
									be.voidDrop()
								end,
							})
						end
					end
					do
						local be = bc.Move
						local bf = _F
						function be.settle()
							local bh = U.getRoot()
							local bi = U.getHum()
							if bh then
								U.zeroVelocity(bh)
							end
							if bi then
								_pc(function()
									if not a1.CRRagdoll then
										bi.PlatformStand = _F
									end
									bi:ChangeState(Enum.HumanoidStateType.GettingUp)
								end)
							end
						end
						function be.applyNoclipStep()
							if not a1.CRNoclip and not bf then
								return
							end
							local bh = U.getChar()
							if not bh then
								return
							end
							for _, bi in _ip(bh:GetDescendants()) do
								local bj, bk = _pc(function()
									return bi:IsA("BasePart")
								end)
								if bj and bk then
									local bl, bm = _pc(function()
										return bi.CanCollide
									end)
									if bl and bm then
										if bd.NoclipSaved[bi] == nil then
											bd.NoclipSaved[bi] = _T
										end
										_pc(function()
											bi.CanCollide = _F
										end)
									end
								end
							end
						end
						function be.restoreNoclipParts()
							for bh, bi in _pr(bd.NoclipSaved) do
								local bj, bk = _pc(function()
									return bh ~= nil and bh.Parent ~= nil
								end)
								if bj and bk then
									_pc(function()
										bh.CanCollide = bi
									end)
								end
							end
							table.clear(bd.NoclipSaved)
						end
						function be.setNoclip(bh)
							a1.CRNoclip = bh == _T
							U.clearConn("CRNoclipStepped")
							if a1.CRNoclip or bf then
								if a_.RunService and a_.RunService.Stepped then
									U.connectSignalSafe("CRNoclipStepped", a_.RunService.Stepped, function()
										be.applyNoclipStep()
									end)
								end
							else
								be.restoreNoclipParts()
								be.settle()
							end
						end
						function be.setNoclipTemp(bh)
							bf = bh == _T
							if a1.CRNoclip or bf then
								if not a2.CRNoclipStepped and a_.RunService and a_.RunService.Stepped then
									U.connectSignalSafe("CRNoclipStepped", a_.RunService.Stepped, function()
										be.applyNoclipStep()
									end)
								end
							else
								U.clearConn("CRNoclipStepped")
								be.restoreNoclipParts()
							end
						end
						function be.setFreeze(bh)
							a1.CRFreezeChar = bh == _T
							local bi = U.getRoot()
							if bi then
								_pc(function()
									bi.Anchored = a1.CRFreezeChar
								end)
							end
						end
						function be.setRagdoll(bh)
							a1.CRRagdoll = bh == _T
							local bi = U.getHum()
							if bi then
								_pc(function()
									bi.PlatformStand = a1.CRRagdoll
								end)
							end
						end
						function be.setAirWalk(bh)
							a1.CRAirWalk = bh == _T
							if not a1.CRAirWalk then
								if bd.AirWalkPart then
									_pc(function()
										bd.AirWalkPart:Destroy()
									end)
									bd.AirWalkPart = nil
								end
								bd.AirWalkY = nil
								return
							end
							local bi = U.getRoot()
							if bi then
								bd.AirWalkY = bi.Position.Y - 3.1
							end
						end
						function be.stepAirWalk()
							if not a1.CRAirWalk then
								return
							end
							local bh = U.getRoot()
							if not bh then
								return
							end
							if not bd.AirWalkPart or not bd.AirWalkPart.Parent then
								local bi = _iw("Part")
								bi.Name = "KH_AirWalkPad"
								bi.Size = _vn(12, 1, 12)
								bi.Anchored = _T
								bi.CanCollide = _T
								bi.Transparency = 1
								bi.Parent = workspace
								bd.AirWalkPart = bi
							end
							if bd.AirWalkY == nil then
								bd.AirWalkY = bh.Position.Y - 3.1
							end
							local bi = a_.UserInputService
							if bi then
								_pc(function()
									if bi:IsKeyDown(Enum.KeyCode.Space) then
										bd.AirWalkY += 0.45
									elseif bi:IsKeyDown(Enum.KeyCode.LeftShift) then
										bd.AirWalkY -= 0.45
									end
								end)
							end
							local bj = _tn(a1.CRAirWalkOffset) or 0
							_pc(function()
								bd.AirWalkPart.CFrame = _cf(bh.Position.X, bd.AirWalkY + bj, bh.Position.Z)
							end)
						end
						function be.setWaterWalk(bh)
							a1.CRWaterWalk = bh == _T
							if not a1.CRWaterWalk and bd.WaterWalkPart then
								_pc(function()
									bd.WaterWalkPart:Destroy()
								end)
								bd.WaterWalkPart = nil
							end
						end
						function be.stepWaterWalk()
							if not a1.CRWaterWalk or not workspace then
								return
							end
							local bh = U.getRoot()
							if not bh then
								return
							end
							local bi = _RP.new()
							bi.FilterType = Enum.RaycastFilterType.Exclude
							local bj = U.getChar()
							bi.FilterDescendantsInstances = bj and { bj } or {}
							local bk, bl =
								_pc(workspace.Raycast, workspace, bh.Position + _vn(0, 6, 0), _vn(0, -18, 0), bi)
							local bm = bk
								and bl
								and (
									bl.Material == Enum.Material.Water
									or (bl.Instance and bl.Instance.Name:lower():find("water", 1, _T) ~= nil)
								)
							if bm then
								if not bd.WaterWalkPart or not bd.WaterWalkPart.Parent then
									local bn = _iw("Part")
									bn.Name = "KH_WaterWalkPad"
									bn.Size = _vn(14, 1, 14)
									bn.Anchored = _T
									bn.CanCollide = _T
									bn.Transparency = 1
									bn.Parent = workspace
									bd.WaterWalkPart = bn
								end
								_pc(function()
									bd.WaterWalkPart.CFrame = _cf(bh.Position.X, bl.Position.Y - 0.35, bh.Position.Z)
								end)
							elseif bd.WaterWalkPart then
								_pc(function()
									bd.WaterWalkPart.CFrame = _cf(0, -9000, 0)
								end)
							end
						end
						function be.stepSpiderClimb()
							if not a1.CRSpiderClimb or not workspace then
								return
							end
							local bh = U.getRoot()
							local bi = U.getHum()
							if not bh or not bi then
								return
							end
							local bj = 0
							_pc(function()
								bj = bi.MoveDirection.Magnitude
							end)
							if bj <= 0.1 then
								return
							end
							local bk = _RP.new()
							bk.FilterType = Enum.RaycastFilterType.Exclude
							local bl = U.getChar()
							bk.FilterDescendantsInstances = bl and { bl } or {}
							local bm, bn =
								_pc(workspace.Raycast, workspace, bh.Position, bh.CFrame.LookVector * 3.5, bk)
							if bm and bn then
								local bo = _mc(_tn(a1.CRSpiderSpeed) or 45, 10, 120)
								_pc(function()
									local bq = bh.AssemblyLinearVelocity
									bh.AssemblyLinearVelocity = _vn(bq.X, bo, bq.Z)
								end)
							end
						end
						function be.setGravity(bh, bi)
							a1.CRGravityOn = bh == _T
							if not workspace then
								return
							end
							if a1.CRGravityOn then
								if bd.OrigGravity == nil then
									_pc(function()
										bd.OrigGravity = workspace.Gravity
									end)
								end
								local g = _mc(_tn(bi or a1.CRGravityValue) or 196, 10, 400)
								_pc(function()
									workspace.Gravity = g
								end)
							elseif bd.OrigGravity ~= nil then
								_pc(function()
									workspace.Gravity = bd.OrigGravity
								end)
							end
						end
						function be.stepBroomExtras(dt)
							local bh = U.getChar()
							local bi = U.getRoot()
							if not bh or not bi then
								return
							end
							local bj, bk = _pc(function()
								return bh:GetAttribute("Flying") == _T
							end)
							if not bj or not bk then
								return
							end
							if bc.Travel and bc.Travel.isBroomBusy() then
								return
							end
							if a1.CRBroomHover then
								_pc(function()
									local bl = bi.AssemblyLinearVelocity
									if _ma(bl.Y) < 12 then
										bi.AssemblyLinearVelocity = _vn(bl.X, 0, bl.Z)
									end
								end)
							end
							if a1.CRBroomNoSlow and (_tn(a1.CRBroomSpeed) or 1) > 1 then
								for _, bl in _ip(bi:GetDescendants()) do
									local bm, bn = _pc(function()
										return bl:IsA("LinearVelocity") and bl.Enabled
									end)
									if bm and bn then
										_pc(function()
											local vv = bl.VectorVelocity
											local bo = _vn(vv.X, 0, vv.Z)
											if bo.Magnitude > 1 then
												bi.CFrame = bi.CFrame
													+ bo * ((a1.CRBroomSpeed - 1) * 0.25) * _mc(dt or 0.016, 0.001, 0.1)
											end
										end)
										break
									end
								end
							end
						end
						function be.applyCharacterAttributes(bh)
							local bi = bh or U.getChar()
							if not bi then
								return
							end
							_pc(function()
								if a1.CRNoFallDamage then
									bi:SetAttribute("DisableFallDamage", _T)
								end
								if a1.CRInfiniteDash then
									bi:SetAttribute("InfiniteDash", _T)
								end
								if a1.CRRunSpeedOn then
									bi:SetAttribute("RunSpeed", a1.CRRunSpeed or 32)
								end
								if a1.CRDashSpeedOn then
									bi:SetAttribute("DashSpeed", a1.CRDashSpeed or 50)
								end
								if a1.CRClimbSpeedOn then
									bi:SetAttribute("ClimbSpeed", a1.CRClimbSpeed or 30)
								end
								if a1.CRSlideSpeedOn then
									bi:SetAttribute("SlideSpeed", a1.CRSlideSpeed or 45)
								end
							end)
							if a1.CRHideMe then
								for _, bj in _ip(bi:GetDescendants()) do
									local bk, bl = _pc(function()
										return bj:IsA("BasePart")
									end)
									if bk and bl then
										if a3.HiddenParts and a3.HiddenParts[bj] == nil then
											a3.HiddenParts[bj] = bj.LocalTransparencyModifier
										end
										_pc(function()
											bj.LocalTransparencyModifier = 1
										end)
									end
								end
							end
							if a1.CRHeadless then
								local bj = U.safeFindChild(bi, "Head", _F)
								if bj then
									_pc(function()
										bj.LocalTransparencyModifier = 1
									end)
								end
							end
							if a1.CRHideOtherPlayers then
								bc.Travel.setHideOtherPlayers(_T)
							end
							if #U.trim(a1.CRMyDisplay or "") > 0 or #U.trim(a1.CRMyUsername or "") > 0 then
								bc.Travel.applyIdentityMask()
							end
						end
						function be.resetMoveStates()
							if a_.RunService then
								_pc(a_.RunService.UnbindFromRenderStep, a_.RunService, "KH_RespawnInPlace")
							end
							local bh = {
								"CRNoclip",
								"CRFreezeChar",
								"CRRagdoll",
								"CRAirWalk",
								"CRWaterWalk",
								"CRSpiderClimb",
								"CRGravityOn",
								"CRFly",
								"CRSpinbot",
							}
							for _, bi in _ip(bh) do
								a1[bi] = _F
								U.safeSetOption(bi, _F)
							end
							be.setNoclip(_F)
							be.setFreeze(_F)
							be.setRagdoll(_F)
							be.setAirWalk(_F)
							be.setWaterWalk(_F)
							be.setGravity(_F)
							local bi = U.getChar()
							if bi then
								_pc(function()
									bi:SetAttribute("DisableFallDamage", _F)
									bi:SetAttribute("InfiniteDash", _F)
									bi:SetAttribute("RunSpeed", nil)
									bi:SetAttribute("DashSpeed", nil)
									bi:SetAttribute("ClimbSpeed", nil)
									bi:SetAttribute("SlideSpeed", nil)
								end)
							end
							be.settle()
							U.notify("Movement", "Reset all movement and physics states", 3)
						end
						function be.hookCharacter(bh)
							if not bh then
								return
							end
							local bi = U.safeFindClass(bh, "Humanoid", _F)
							if bi then
								local bj, bk = _pc(function()
									return bi.StateChanged
								end)
								if bj and bk then
									U.connectSignalSafe("M03_HumStateChanged", bk, function(bl, bm)
										if a1.CRNoFallDamage and bm == Enum.HumanoidStateType.Landed then
											U.zeroVelocity(U.getRoot())
										end
									end)
								end
							end
							local bj, bk = _pc(function()
								return bh.ChildAdded
							end)
							if bj and bk then
								U.connectSignalSafe("M03_CharChildAdded", bk, function(bl)
									if not bl then
										return
									end
									if
										a1.CRKeepMoveOnRespawn and (bl.Name == "HumanoidRootPart" or bl:IsA("Humanoid"))
									then
										task.defer(function()
											be.applyCharacterAttributes(bh)
										end)
									end
									local bm, bn = _pc(function()
										return bl:IsA("Tool")
									end)
									if bm and bn then
										local bo, bq = _pc(function()
											return bl.Activated
										end)
										if bo and bq then
											U.connectSignalSafe("M03_ToolActivated", bq, function()
												bd.LastToolActivatedAt = os.clock()
											end)
										end
									end
								end)
							end
							if a1.CRKeepMoveOnRespawn then
								be.applyCharacterAttributes(bh)
							end
						end
						function be.step(dt)
							if a1.CRFreezeChar then
								local bh = U.getRoot()
								if bh then
									_pc(function()
										if not bh.Anchored then
											bh.Anchored = _T
										end
									end)
								end
							end
							if a1.CRRagdoll then
								local bh = U.getHum()
								if bh then
									_pc(function()
										if not bh.PlatformStand then
											bh.PlatformStand = _T
										end
									end)
								end
							end
							if a1.CRAirWalk then
								be.stepAirWalk()
							end
							if a1.CRWaterWalk then
								be.stepWaterWalk()
							end
							if a1.CRSpiderClimb then
								be.stepSpiderClimb()
							end
							if a1.CRSpinbot and a1.CRSpinDirection and a1.CRSpinDirection ~= "Forward" then
								local bh = U.getRoot()
								if bh then
									local bi = 0
									if a1.CRSpinDirection == "Backward" then
										bi = math.pi
									elseif a1.CRSpinDirection == "Left" then
										bi = math.pi * 0.5
									elseif a1.CRSpinDirection == "Right" then
										bi = -math.pi * 0.5
									end
									_pc(function()
										bh.CFrame = bh.CFrame * _ca(0, bi * 0.02, 0)
									end)
								end
							end
							if a1.CRBroomHover or a1.CRBroomNoSlow then
								be.stepBroomExtras(dt)
							end
						end
						if a7 then
							local bh = a7:AddGroupbox("Collision, Physics & Body", "shield-off")
							if U.canAddControl("CRNoclip") then
								local bi = bh:AddToggle("CRNoclip", {
									Text = "Noclip",
									Description = "Walk through walls, doors and terrain",
									Default = _F,
									Callback = function(bj)
										be.setNoclip(bj)
									end,
								})
								if aZ and type(aZ.BindKeybind) == "function" then
									aZ:BindKeybind(bi, {
										Default = Enum.KeyCode.F5,
										Mode = "Toggle",
										Callback = function()
											be.setNoclip(bi.Value)
										end,
									})
								end
							end
							if U.canAddControl("CRFreezeChar") then
								bh:AddToggle("CRFreezeChar", {
									Text = "Freeze Character",
									Description = "Anchors your HumanoidRootPart in place",
									Default = _F,
									Callback = function(bi)
										be.setFreeze(bi)
									end,
								})
							end
							if U.canAddControl("CRRagdoll") then
								bh:AddToggle("CRRagdoll", {
									Text = "Ragdoll / PlatformStand",
									Default = _F,
									Callback = function(bi)
										be.setRagdoll(bi)
									end,
								})
							end
							if U.canAddControl("CRAirWalk") then
								bh:AddToggle("CRAirWalk", {
									Text = "Air Walk",
									Description = "Walk in mid-air (Space rises, Shift drops)",
									Default = _F,
									Callback = function(bi)
										be.setAirWalk(bi)
									end,
								})
							end
							if U.canAddControl("CRAirWalkOffset") then
								bh:AddSlider("CRAirWalkOffset", {
									Text = "Air Walk Height Offset",
									Min = -10,
									Max = 10,
									Default = 0,
									Decimals = 1,
									Callback = function(bi)
										a1.CRAirWalkOffset = _tn(bi) or 0
									end,
								})
							end
							if U.canAddControl("CRWaterWalk") then
								bh:AddToggle("CRWaterWalk", {
									Text = "Water Walk",
									Description = "Places a solid pad over water surfaces",
									Default = _F,
									Callback = function(bi)
										be.setWaterWalk(bi)
									end,
								})
							end
							if U.canAddControl("CRSpiderClimb") then
								bh:AddToggle("CRSpiderClimb", {
									Text = "Spider Wall Climb",
									Description = "Scales vertical walls when walking into them",
									Default = _F,
									Callback = function(bi)
										a1.CRSpiderClimb = bi == _T
									end,
								})
							end
							if U.canAddControl("CRSpiderSpeed") then
								bh:AddSlider("CRSpiderSpeed", {
									Text = "Spider Climb Speed",
									Min = 15,
									Max = 120,
									Default = 45,
									Decimals = 0,
									Callback = function(bi)
										a1.CRSpiderSpeed = _tn(bi) or 45
									end,
								})
							end
							if U.canAddControl("CRGravityOn") then
								bh:AddToggle("CRGravityOn", {
									Text = "Custom Gravity",
									Default = _F,
									Callback = function(bi)
										be.setGravity(bi, a1.CRGravityValue)
									end,
								})
							end
							if U.canAddControl("CRGravityValue") then
								bh:AddSlider("CRGravityValue", {
									Text = "World Gravity",
									Min = 10,
									Max = 400,
									Default = 196,
									Decimals = 0,
									Callback = function(bi)
										a1.CRGravityValue = _tn(bi) or 196
										if a1.CRGravityOn then
											be.setGravity(_T, a1.CRGravityValue)
										end
									end,
								})
							end
							local bi = a7:AddGroupbox("Broom, Spin & Recovery", "wind")
							if U.canAddControl("CRBroomHover") then
								bi:AddToggle("CRBroomHover", {
									Text = "Broom Hover Stabilizer",
									Description = "Prevents altitude drift while hovering on a broom",
									Default = _F,
									Callback = function(bj)
										a1.CRBroomHover = bj == _T
									end,
								})
							end
							if U.canAddControl("CRBroomNoSlow") then
								bi:AddToggle("CRBroomNoSlow", {
									Text = "Broom Anti-Slow Assist",
									Default = _F,
									Callback = function(bj)
										a1.CRBroomNoSlow = bj == _T
									end,
								})
							end
							if U.canAddControl("CRSpinDirection") then
								bi:AddDropdown("CRSpinDirection", {
									Text = "Spin Facing Bias",
									Values = { "Forward", "Backward", "Left", "Right" },
									Default = "Forward",
									Callback = function(bj)
										if bj == "Forward" or bj == "Backward" or bj == "Left" or bj == "Right" then
											a1.CRSpinDirection = bj
										end
									end,
								})
							end
							if U.canAddControl("CRKeepMoveOnRespawn") then
								bi:AddToggle("CRKeepMoveOnRespawn", {
									Text = "Re-Apply Movement On Respawn",
									Description = "Re-applies Run/Dash/Climb/Slide attributes on spawn",
									Default = _T,
									Callback = function(bj)
										a1.CRKeepMoveOnRespawn = bj == _T
									end,
								})
							end
							if U.canAddControl("CRClickWalkUsesTravel") then
								bi:AddToggle("CRClickWalkUsesTravel", {
									Text = "Ctrl+Click Uses Smooth Travel",
									Default = _F,
									Callback = function(bj)
										a1.CRClickWalkUsesTravel = bj == _T
									end,
								})
							end
							bi:AddButtonRow({
								Text = "Settle & Zero Velocity",
								Callback = function()
									be.settle()
								end,
							}, {
								Text = "Reset Movement States",
								Callback = function()
									be.resetMoveStates()
								end,
							})
						end
					end
					do
						U.registerStepHook("M03_MainStep", function(dt)
							if bc.Unloaded or S.Unloaded then
								return
							end
							local be = os.clock()
							U.safeCall("ShopStep", bc.Shop.step, be)
							U.safeCall("WorldStep", bc.World.step, be)
							U.safeCall("TravelStep", bc.Travel.step, be)
							U.safeCall("MoveStep", bc.Move.step, dt)
						end)
						U.registerRenderHook("M03_FreecamRender", function(dt)
							if bc.Unloaded or S.Unloaded then
								return
							end
							U.safeCall("FreecamRender", bc.World.renderFreecam, dt)
						end)
						if ba then
							local be = U.getChar()
							if be then
								bc.Move.hookCharacter(be)
							end
							local bf, bh = _pc(function()
								return ba.CharacterAdded
							end)
							if bf and bh then
								U.connectSignalSafe("M03_CharacterAdded", bh, function(bi)
									if bc.Unloaded or S.Unloaded then
										return
									end
									bc.Move.hookCharacter(bi)
								end)
							end
							local bi, bj = _pc(function()
								return ba.Chatted
							end)
							if bi and bj then
								U.connectSignalSafe("M03_LocalChatted", bj, function(bk)
									if bc.Unloaded or S.Unloaded or type(bk) ~= "string" then
										return
									end
									local bl = U.trim(bk):lower()
									if bl == "/stoptravel" then
										bc.Travel.stopTravel()
									elseif bl == "/settle" then
										bc.Move.settle()
									end
								end)
							end
						end
						if a_.Players then
							local be, bf = _pc(function()
								return a_.Players.PlayerAdded
							end)
							if be and bf then
								U.connectSignalSafe("M03_PlrAdded", bf, function()
									if not bc.Unloaded and not S.Unloaded then
										U.setControlValues("CRTargetPlayerDrop", bc.Travel.getPlayerNames(), _F)
									end
								end)
							end
							local bh, bi = _pc(function()
								return a_.Players.PlayerRemoving
							end)
							if bh and bi then
								U.connectSignalSafe("M03_PlrRemoving", bi, function(bj)
									if not bc.Unloaded and not S.Unloaded then
										if a3.SpectateTarget == bj then
											bc.Travel.stopSpectate()
										end
										U.setControlValues("CRTargetPlayerDrop", bc.Travel.getPlayerNames(), _F)
									end
								end)
							end
						end
						if a_.UserInputService then
							local be, bf = _pc(function()
								return a_.UserInputService.InputBegan
							end)
							if be and bf then
								U.connectSignalSafe("M03_CtrlClickTravel", bf, function(bh, bi)
									if bi or bc.Unloaded or S.Unloaded then
										return
									end
									if not a1.CRClickWalkUsesTravel or not a1.CRClickWalk then
										return
									end
									local bj, bk = _pc(function()
										if
											bh.UserInputType == Enum.UserInputType.MouseButton1
											and a_.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
										then
											local bl = ba and ba:GetMouse()
											return bl and bl.Hit and bl.Hit.Position or nil
										end
										return nil
									end)
									if bj and bk then
										_tks(function()
											bc.Travel.to(bk + _vn(0, 3, 0), { label = "the spot" })
										end)
									end
								end)
							end
						end
						U.registerUnloadHook(function()
							bc.Unloaded = _T
							bd.TravelToken += 1
							bd.TravelActive = _F
							bd.PotatoToken += 1
							bd.PotatoRunning = _F
							U.clearConn("CRNoclipStepped")
							U.clearConn("M03_CharacterAdded")
							U.clearConn("M03_LocalChatted")
							U.clearConn("M03_HumStateChanged")
							U.clearConn("M03_CharChildAdded")
							U.clearConn("M03_ToolActivated")
							U.clearConn("M03_PlrAdded")
							U.clearConn("M03_PlrRemoving")
							U.clearConn("M03_CtrlClickTravel")
							if a_.RunService then
								_pc(a_.RunService.UnbindFromRenderStep, a_.RunService, "KH_Freecam")
								_pc(a_.RunService.UnbindFromRenderStep, a_.RunService, "KH_RespawnInPlace")
							end
							_pc(bc.World.restoreAll)
							_pc(bc.Travel.stopTravel)
							_pc(bc.Travel.stopSpectate)
							_pc(bc.Travel.restoreIdentity)
							_pc(bc.Travel.setHideOtherPlayers, _F)
							_pc(bc.Move.setNoclip, _F)
							_pc(bc.Move.setFreeze, _F)
							_pc(bc.Move.setRagdoll, _F)
							_pc(bc.Move.setAirWalk, _F)
							_pc(bc.Move.setWaterWalk, _F)
							_pc(bc.Move.setGravity, _F)
						end)
					end
				end
			end)()
			if type(aX) == "function" then
				aX(aW)
			end
		end
		do
			local aX = (function()
				return function(aY)
					local aZ = aY.Library
					local a0 = aY.Window
					local a1 = aY.Tabs or {}
					local a2 = aY.EspTab or a1.EspTab
					local a3 = aY.WorldTab or a1.WorldTab
					local a4 = aY.ServerTab or a1.ServerTab
					local S = aY.S or { Unloaded = _F, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local a5 = aY.State or {}
					local a6 = aY.Connections or {}
					local a7 = aY.Saved or {}
					local a8 = aY.EspStore or {}
					local a9 = aY.StatusLabels or {}
					local a_ = aY.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local ba = aY.getFlag or function(bc, bd)
						return a5[bc] ~= nil and a5[bc] or bd
					end
					local bc = aY.clearConnection
						or function(bd)
							if a6[bd] then
								_pc(function()
									a6[bd]:Disconnect()
								end)
								a6[bd] = nil
							end
						end
					local bd = aY.CLEAN_SLUG or "Clover_RPG"
					local be = {}
					aY.VisualsServerExt = be
					local U = {}
					local bf = {}
					local bh = {}
					local bi = {}
					local bj = {
						PlayerEntries = {},
						BossEntries = {},
						LineCache = {},
						LastPlayerScan = 0,
						LastBossScan = 0,
						StatusLabel = nil,
						ActiveCount = 0,
					}
					local bk = {
						BossBucket = {},
						NpcBucket = {},
						LootBucket = {},
						RaceBucket = {},
						LastBossScan = 0,
						LastNpcScan = 0,
						LastLootScan = 0,
						LastRaceScan = 0,
						StatusLabel = nil,
						PlayerAddedConn = nil,
						PlayerRemovingConn = nil,
						CharConns = {},
					}
					local bl = {
						Active = _F,
						CFrame = nil,
						Yaw = 0,
						Pitch = 0,
						SavedCameraType = nil,
						SavedCameraSubject = nil,
						SavedAnchored = nil,
						AreaHiddenGuis = {},
						SpectateActive = _F,
						StatusLabel = nil,
						LastPopupScan = 0,
					}
					local bm = {
						SavedLighting = nil,
						SavedPostEffects = {},
						SavedAtmospheres = {},
						SavedPotato = {},
						HiddenPlayerParts = {},
						PotatoActive = _F,
						HudScreenGui = nil,
						HudLabel = nil,
						FpsFrames = 0,
						FpsSampleTime = os.clock(),
						CurrentFps = 60,
						LastHudTick = 0,
						LastLightingTick = 0,
						StatusLabel = nil,
					}
					local bn = {
						PublicServers = {},
						ServerLabelToId = {},
						RecentServers = {},
						RecentLabelToEntry = {},
						VisitedMap = {},
						VisitedFile = "KatalystHub/" .. bd .. "_visited_servers.json",
						RecentFile = "KatalystHub/" .. bd .. "_recent_servers.json",
						SelectedServerLabel = nil,
						SelectedRecentLabel = nil,
						BrowserTable = nil,
						InfoLabel = nil,
						HopStatusLabel = nil,
						IsFetching = _F,
						IsHopping = _F,
						HopCount = 0,
						JoinedAt = os.clock(),
						LastInfoTick = 0,
					}
					local bo = {
						LastAntiAfk = os.clock(),
						RejoinPending = _F,
						QueueArmed = _F,
						KicksBlocked = 0,
						AntiKickHooked = _F,
						RejoinSpotFile = "KatalystHub/" .. bd .. "_rejoin_spot.json",
						StatusLabel = nil,
					}
					local bq = {
						ErrorCount = 0,
						LastErrorMsg = "",
						LastMemWarn = 0,
						LastFpsWarn = 0,
						LastPingWarn = 0,
						LastStuckCheck = os.clock(),
						LastRootPos = nil,
						StuckTicks = 0,
						ChatLogCount = 0,
						JoinLeaveCount = 0,
						ChattedConns = {},
						StatusLabel = nil,
						RecentLogs = {},
					}
					local br = {
						Queue = {},
						Dispatching = _F,
						LastSentAt = 0,
						SentCount = 0,
						LastSummaryAt = os.clock(),
						LastBaelKills = _tn(a5.BaelKills) or 0,
						LastMissionsDone = _tn(a5.MissionsDone) or 0,
						LastMagicSeen = nil,
						StatusLabel = nil,
					}
					do
						local function bs(bt)
							if aY[bt] ~= nil then
								return aY[bt]
							end
							if aY.Services and aY.Services[bt] ~= nil then
								return aY.Services[bt]
							end
							local ok, bu = _pc(game.GetService, game, bt)
							if ok then
								return bu
							end
							return nil
						end
						U.Players = bs("Players")
						U.Workspace = bs("Workspace") or workspace
						U.ReplicatedStorage = bs("ReplicatedStorage")
						U.RunService = bs("RunService")
						U.UserInputService = bs("UserInputService")
						U.Lighting = bs("Lighting")
						U.TeleportService = bs("TeleportService")
						U.HttpService = bs("HttpService")
						U.VirtualUser = bs("VirtualUser")
						U.VirtualInputManager = bs("VirtualInputManager")
						U.Stats = bs("Stats")
						U.CoreGui = bs("CoreGui")
						U.GuiService = bs("GuiService")
						U.LogService = bs("LogService")
						U.ScriptContext = bs("ScriptContext")
						U.TweenService = bs("TweenService")
						U.MarketplaceService = bs("MarketplaceService")
						U.CollectionService = bs("CollectionService")
						U.LocalPlayer = aY.LocalPlayer or (U.Players and U.Players.LocalPlayer) or nil
						local function bt()
							local fn = (type(getgenv) == "function" and getgenv)
								or (type(_G) == "table" and _rg(_G, "getgenv"))
							if type(fn) == "function" then
								local ok, bu = _pc(fn)
								if ok and type(bu) == "table" then
									return bu
								end
							end
							return _G
						end
						function U.resolveExec(bu)
							local bw = bt()
							local bx = _rg(bw, bu)
							if bx ~= nil then
								return bx
							end
							if type(getfenv) == "function" then
								local by, bz = _pc(getfenv, 0)
								if by and type(bz) == "table" then
									bx = _rg(bz, bu)
									if bx ~= nil then
										return bx
									end
								end
							end
							bx = type(_G) == "table" and _rg(_G, bu) or nil
							if bx ~= nil then
								return bx
							end
							local by = _rg(bw, "syn") or _rg(_G, "syn")
							if type(by) == "table" then
								local sv = _rg(by, bu)
								if sv ~= nil then
									return sv
								end
							end
							local bz = _rg(bw, "http") or _rg(_G, "http")
							if type(bz) == "table" then
								local hv = _rg(bz, bu)
								if hv ~= nil then
									return hv
								end
							end
							return nil
						end
						function U.resolveRequest()
							local bu = U.resolveExec("request") or U.resolveExec("http_request")
							if type(bu) == "function" then
								return bu
							end
							local bw = U.resolveExec("syn")
							if type(bw) == "table" and type(_rg(bw, "request")) == "function" then
								return _rg(bw, "request")
							end
							local bx = U.resolveExec("http")
							if type(bx) == "table" and type(_rg(bx, "request")) == "function" then
								return _rg(bx, "request")
							end
							return nil
						end
						function U.resolveDrawing()
							local dr = U.resolveExec("Drawing")
							if type(dr) == "table" and type(_rg(dr, "new")) == "function" then
								return dr
							end
							return nil
						end
						function U.notify(bu, bw, bx, by)
							if aZ and type(aZ.Notify) == "function" then
								_pc(function()
									aZ:Notify({
										Title = bu or "Katalyst",
										Description = _ts(bw or ""),
										Type = bx or "Info",
										Time = by or 3,
									})
								end)
							end
						end
						function U.trackConn(bu)
							if bu ~= nil then
								_tin(bf, bu)
							end
							return bu
						end
						function U.safeConnect(bu, fn)
							if bu == nil or type(fn) ~= "function" then
								return nil
							end
							local bw = nil
							local bx, by = _pc(function()
								return bu.Connect
							end)
							if bx and type(by) == "function" then
								bw = by
							end
							if not bw then
								return nil
							end
							local ok, bz = _pc(bw, bu, fn)
							if ok and bz ~= nil then
								return U.trackConn(bz)
							end
							return nil
						end
						function U.onCleanup(fn)
							if type(fn) == "function" then
								_tin(bh, fn)
							end
						end
						function U.safeFindFirstChild(bu, bw, bx)
							if bu == nil or type(bw) ~= "string" then
								return nil
							end
							local by, fn = _pc(function()
								return bu.FindFirstChild
							end)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local ok, bz = _pc(fn, bu, bw, bx)
							if ok then
								return bz
							end
							return nil
						end
						function U.safeFindFirstChildOfClass(bu, bw)
							if bu == nil or type(bw) ~= "string" then
								return nil
							end
							local bx, fn = _pc(function()
								return bu.FindFirstChildOfClass
							end)
							if not bx or type(fn) ~= "function" then
								return nil
							end
							local ok, by = _pc(fn, bu, bw)
							if ok then
								return by
							end
							return nil
						end
						function U.safeFindFirstChildWhichIsA(bu, bw, bx)
							if bu == nil or type(bw) ~= "string" then
								return nil
							end
							local by, fn = _pc(function()
								return bu.FindFirstChildWhichIsA
							end)
							if not by or type(fn) ~= "function" then
								return nil
							end
							local ok, bz = _pc(fn, bu, bw, bx)
							if ok then
								return bz
							end
							return nil
						end
						function U.safeGetAttribute(bu, bw)
							if bu == nil or type(bw) ~= "string" then
								return nil
							end
							local bx, fn = _pc(function()
								return bu.GetAttribute
							end)
							if not bx or type(fn) ~= "function" then
								return nil
							end
							local ok, by = _pc(fn, bu, bw)
							if ok then
								return by
							end
							return nil
						end
						function U.getCharacter(bu)
							local bw = bu or U.LocalPlayer
							if not bw then
								return nil
							end
							local ok, ch = _pc(function()
								return bw.Character
							end)
							if ok and ch ~= nil then
								return ch
							end
							return nil
						end
						function U.getRoot(bu)
							local bw = U.getCharacter(bu)
							if not bw then
								return nil
							end
							local bx = U.safeFindFirstChild(bw, "HumanoidRootPart", _F)
							if bx then
								return bx
							end
							local ok, by = _pc(function()
								return bw.PrimaryPart
							end)
							if ok then
								return by
							end
							return nil
						end
						function U.getHumanoid(bu)
							local bw = U.getCharacter(bu)
							if not bw then
								return nil
							end
							return U.safeFindFirstChildOfClass(bw, "Humanoid")
						end
						function U.getCamera()
							local ws = U.Workspace
							if not ws then
								return nil
							end
							local ok, bu = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and bu ~= nil then
								return bu
							end
							return nil
						end
						function U.getGuiParent()
							local bu = U.resolveExec("gethui")
							if type(bu) == "function" then
								local ok, bw = _pc(bu)
								if ok and _tf(bw) == "Instance" then
									return bw
								end
							end
							if U.CoreGui then
								return U.CoreGui
							end
							local lp = U.LocalPlayer
							if lp then
								return U.safeFindFirstChildOfClass(lp, "PlayerGui")
							end
							return nil
						end
						function U.getAdorneePart(bu)
							if bu == nil then
								return nil
							end
							local bw, bx = _pc(bu.IsA, bu, "BasePart")
							if bw and bx then
								return bu
							end
							local by, bz = _pc(bu.IsA, bu, "Model")
							if by and bz then
								local bA = U.safeFindFirstChild(bu, "HumanoidRootPart", _F)
								if bA then
									return bA
								end
								local bB, bC = _pc(function()
									return bu.PrimaryPart
								end)
								if bB and bC then
									return bC
								end
							end
							return U.safeFindFirstChildWhichIsA(bu, "BasePart", _T)
						end
						function U.getInstancePos(bu)
							if bu == nil then
								return nil
							end
							local bw = U.getAdorneePart(bu)
							if bw then
								local ok, bx = _pc(function()
									return bw.Position
								end)
								if ok and bx then
									return bx
								end
							end
							local bx, by = _pc(function()
								return bu:GetPivot()
							end)
							if bx and by and by.Position then
								return by.Position
							end
							return nil
						end
						function U.trim(bu)
							if type(bu) ~= "string" then
								return ""
							end
							local bw = bu:gsub("%z", ""):match("^%s*(.-)%s*$")
							return bw or ""
						end
						function U.normalizeSet(bu)
							if type(bu) ~= "table" then
								if bu ~= nil and bu ~= "" then
									return { [bu] = _T }
								end
								return {}
							end
							local bw = {}
							for k, v in _pr(bu) do
								if type(k) == "number" then
									if v ~= nil then
										bw[v] = _T
									end
								elseif v then
									bw[k] = _T
								end
							end
							return bw
						end
						function U.formatDuration(bu, bw)
							local bx = _mx(0, _mf(_tn(bu) or 0))
							local by = _mf(bx / 3600)
							local bz = _mf((bx % 3600) / 60)
							local bA = bx % 60
							if bw then
								if by > 0 then
									return _sf("%dh %02dm", by, bz)
								elseif bz > 0 then
									return _sf("%dm %02ds", bz, bA)
								end
								return _sf("%ds", bA)
							end
							if by > 0 then
								return _sf("%dh %02dm %02ds", by, bz, bA)
							elseif bz > 0 then
								return _sf("%dm %02ds", bz, bA)
							end
							return _sf("%ds", bA)
						end
						function U.getPingMs()
							local lp = U.LocalPlayer
							if U.Stats then
								local ok, bu = _pc(function()
									local bw = U.safeFindFirstChild(U.Stats, "Network", _F)
									local bx = bw and U.safeFindFirstChild(bw, "ServerStatsItem", _F)
									local by = bx and U.safeFindFirstChild(bx, "Data Ping", _F)
									if by and type(by.GetValue) == "function" then
										return _mf(by:GetValue())
									end
									return nil
								end)
								if ok and type(bu) == "number" and bu >= 0 then
									return bu
								end
							end
							if lp and type(lp.GetNetworkPing) == "function" then
								local ok, bu = _pc(lp.GetNetworkPing, lp)
								if ok and type(bu) == "number" then
									return _mx(0, _mf(bu * 2000))
								end
							end
							return 0
						end
						function U.getMemoryMb()
							local st = U.Stats
							if st and type(st.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(st.GetTotalMemoryUsageMb, st)
								if ok and type(mb) == "number" then
									return _mf(mb)
								end
							end
							return 0
						end
						function U.getCloverCustomName(bu)
							if not bu then
								return nil
							end
							local bw = U.safeFindFirstChild(bu, "CustomizeFolder", _F)
							local bx = bw and U.safeFindFirstChild(bw, "CharacterName", _F)
							if bx then
								local by, bz = _pc(bx.IsA, bx, "StringValue")
								if by and bz then
									local bA, bB = _pc(function()
										return bx.Value
									end)
									if bA and type(bB) == "string" and bB ~= "" then
										return bB
									end
								end
							end
							return nil
						end
						function U.getCloverPlayerMeta(bu)
							local bw = { customName = nil, magic = nil, level = nil, weapon = nil }
							if not bu then
								return bw
							end
							local bx = U.getCharacter(bu)
							if bx then
								bw.customName = U.getCloverCustomName(bx)
								local by = U.safeFindFirstChildOfClass(bx, "Tool")
								if by then
									bw.weapon = by.Name
								end
								bw.magic = U.safeGetAttribute(bx, "Magic")
								bw.level = U.safeGetAttribute(bx, "Level")
							end
							local ls = U.safeFindFirstChild(bu, "leaderstats", _F)
								or U.safeFindFirstChild(bu, "Data", _F)
							if ls then
								if bw.level == nil then
									local lv = U.safeFindFirstChild(ls, "Level", _F)
									if lv and lv.Value ~= nil then
										bw.level = lv.Value
									end
								end
								if bw.magic == nil then
									local mg = U.safeFindFirstChild(ls, "Magic", _F)
										or U.safeFindFirstChild(ls, "Grimoire", _F)
									if mg and mg.Value ~= nil then
										bw.magic = mg.Value
									end
								end
							end
							return bw
						end
						function U.safeReadJson(bu)
							local bw = U.resolveExec("isfile")
							local bx = U.resolveExec("readfile")
							if type(bw) ~= "function" or type(bx) ~= "function" or not U.HttpService then
								return nil
							end
							local by, bz = _pc(bw, bu)
							if not by or not bz then
								return nil
							end
							local bA, bB = _pc(bx, bu)
							if not bA or type(bB) ~= "string" or bB == "" then
								return nil
							end
							local bC, bD = _pc(U.HttpService.JSONDecode, U.HttpService, bB)
							if bC and type(bD) == "table" then
								return bD
							end
							return nil
						end
						function U.safeWriteJson(bu, bw)
							local bx = U.resolveExec("makefolder")
							local by = U.resolveExec("writefile")
							if type(by) ~= "function" or not U.HttpService then
								return _F
							end
							if type(bx) == "function" then
								_pc(bx, "KatalystHub")
								local bz = bu:match("^(.*)[/\\]")
								if bz and bz ~= "" then
									_pc(bx, bz)
								end
							end
							local bz, bA = _pc(U.HttpService.JSONEncode, U.HttpService, bw)
							if not bz or type(bA) ~= "string" then
								return _F
							end
							local bB = _pc(by, bu, bA)
							return bB
						end
						function U.safeDeleteFile(bu)
							local bw = U.resolveExec("isfile")
							local bx = U.resolveExec("delfile")
							if type(bx) ~= "function" then
								return _F
							end
							if type(bw) == "function" then
								local ok, by = _pc(bw, bu)
								if not ok or not by then
									return _F
								end
							end
							return _pc(bx, bu)
						end
						function U.copyToClipboard(bu)
							local bw = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
							if type(bw) ~= "function" then
								return _F
							end
							return _pc(bw, _ts(bu))
						end
						function U.parseServerLink(bu)
							local s = U.trim(_ts(bu or ""))
							if s == "" then
								return nil, nil
							end
							local bw = s:match("gameInstanceId=([%x%-]+)")
							if not bw then
								bw = s:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not bw then
								bw = s:match(
									"(%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x)"
								)
							end
							if not bw then
								return nil, nil
							end
							local bx = _tn(s:match("placeId=(%d+)")) or _tn(s:match("/games/(%d+)")) or game.PlaceId
							return bx, bw
						end
						function U.readFlag(bu, bw)
							if aZ and aZ.Options and aZ.Options[bu] ~= nil then
								local bx = aZ.Options[bu]
								if type(bx) == "table" and bx.Value ~= nil then
									return bx.Value
								end
							end
							if aZ and aZ.Flags and aZ.Flags[bu] ~= nil then
								return aZ.Flags[bu]
							end
							return ba(bu, bw)
						end
						function U.setControlValue(bu, bw)
							if bi[bu] then
								return _F
							end
							bi[bu] = _T
							a5[bu] = bw
							local ok = _F
							if aZ and aZ.Options and type(aZ.Options[bu]) == "table" then
								local bx = aZ.Options[bu]
								if type(bx.SetValue) == "function" then
									ok = _pc(bx.SetValue, bx, bw)
								end
							end
							bi[bu] = nil
							return ok
						end
						function U.canAddFlag(bu)
							if not aZ or not aZ.Options then
								return _F
							end
							return aZ.Options[bu] == nil and (not aZ.Toggles or aZ.Toggles[bu] == nil)
						end
						function U.addToggle(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							return bu:AddToggle(bw, bx)
						end
						function U.addSlider(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							return bu:AddSlider(bw, bx)
						end
						function U.addDropdown(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							return bu:AddDropdown(bw, bx)
						end
						function U.addInput(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							return bu:AddInput(bw, bx)
						end
						function U.addColorPicker(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							return bu:AddColorPicker(bw, bx)
						end
						function U.addDataTable(bu, bw, bx)
							if not bu or not U.canAddFlag(bw) then
								return aZ and aZ.Options and aZ.Options[bw] or nil
							end
							if type(bu.AddDataTable) == "function" then
								return bu:AddDataTable(bw, bx)
							end
							return nil
						end
						be.ResolveExec = U.resolveExec
						be.GetPingMs = U.getPingMs
						be.GetMemoryMb = U.getMemoryMb
						be.ParseServerLink = U.parseServerLink
						be.GetCloverPlayerMeta = U.getCloverPlayerMeta
					end
					do
						local bs = a2 and a2:AddGroupbox("2D Drawing & Skeleton ESP", "scan-eye") or nil
						local bt = {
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
						local bu = {
							{ "Head", "Torso" },
							{ "Torso", "Left Arm" },
							{ "Torso", "Right Arm" },
							{ "Torso", "Left Leg" },
							{ "Torso", "Right Leg" },
						}
						local function bw(bx)
							if bx then
								_pc(function()
									bx.Visible = _F
									if type(bx.Remove) == "function" then
										bx:Remove()
									elseif type(bx.Destroy) == "function" then
										bx:Destroy()
									end
								end)
							end
						end
						local function bx(by)
							local dr = U.resolveDrawing()
							if not dr then
								return nil
							end
							local ok, bz = _pc(dr.new, by)
							if ok and bz then
								return bz
							end
							return nil
						end
						local function by(bz)
							if not bz then
								return
							end
							bw(bz.boxOutline)
							bw(bz.box)
							bw(bz.tracer)
							bw(bz.hpBg)
							bw(bz.hpFill)
							bw(bz.nameText)
							bw(bz.subText)
							if type(bz.bones) == "table" then
								for _, bA in _ip(bz.bones) do
									bw(bA)
								end
								table.clear(bz.bones)
							end
						end
						local function bz(bA)
							local bB = bj.PlayerEntries[bA]
							if bB then
								by(bB)
								bj.PlayerEntries[bA] = nil
							end
						end
						local function bA(bB)
							local bC = bj.BossEntries[bB]
							if bC then
								by(bC)
								bj.BossEntries[bB] = nil
							end
						end
						local function bB()
							for bC in _pr(bj.PlayerEntries) do
								bz(bC)
							end
							for bC in _pr(bj.BossEntries) do
								bA(bC)
							end
							bj.ActiveCount = 0
						end
						local function bC(bD)
							if not bD then
								return
							end
							if bD.boxOutline then
								bD.boxOutline.Visible = _F
							end
							if bD.box then
								bD.box.Visible = _F
							end
							if bD.tracer then
								bD.tracer.Visible = _F
							end
							if bD.hpBg then
								bD.hpBg.Visible = _F
							end
							if bD.hpFill then
								bD.hpFill.Visible = _F
							end
							if bD.nameText then
								bD.nameText.Visible = _F
							end
							if bD.subText then
								bD.subText.Visible = _F
							end
							if type(bD.bones) == "table" then
								for _, bE in _ip(bD.bones) do
									bE.Visible = _F
								end
							end
						end
						local function bD(bE, bF)
							local bG = bE[bF]
							if bG then
								return bG
							end
							local bH = bx("Square")
							if bH then
								bH.Thickness = 3
								bH.Filled = _F
								bH.Color = _cr(0, 0, 0)
								bH.Transparency = 0.8
								bH.Visible = _F
							end
							local bI = bx("Square")
							if bI then
								bI.Thickness = 1.5
								bI.Filled = _F
								bI.Transparency = 1
								bI.Visible = _F
							end
							local bJ = bx("Line")
							if bJ then
								bJ.Thickness = 1.4
								bJ.Transparency = 0.9
								bJ.Visible = _F
							end
							local bK = bx("Square")
							if bK then
								bK.Filled = _T
								bK.Color = _cr(18, 18, 18)
								bK.Transparency = 0.85
								bK.Visible = _F
							end
							local bL = bx("Square")
							if bL then
								bL.Filled = _T
								bL.Transparency = 1
								bL.Visible = _F
							end
							local bM = bx("Text")
							if bM then
								bM.Size = 14
								bM.Center = _T
								bM.Outline = _T
								bM.Visible = _F
							end
							local bN = bx("Text")
							if bN then
								bN.Size = 12
								bN.Center = _T
								bN.Outline = _T
								bN.Visible = _F
							end
							local bO = {}
							for i = 1, 14 do
								local ln = bx("Line")
								if ln then
									ln.Thickness = 1.4
									ln.Transparency = 0.9
									ln.Visible = _F
									bO[i] = ln
								end
							end
							bG =
								{ boxOutline = bH, box = bI, tracer = bJ, hpBg = bK, hpFill = bL, nameText = bM, subText = bN, bones = bO }
							bE[bF] = bG
							return bG
						end
						local function bE(bF)
							local vp = bF.ViewportSize
							local bG = _ts(U.readFlag("CRDrawingTracerOrigin", "Bottom"))
							if bG == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							elseif bG == "Mouse" and U.UserInputService then
								local ok, bH = _pc(U.UserInputService.GetMouseLocation, U.UserInputService)
								if ok and bH then
									return bH
								end
							end
							return _v2(vp.X * 0.5, vp.Y - 4)
						end
						local function bF(bG, bH, bI, bJ, bK, bL, bM, bN, bO, bP, bQ, bR)
							local bS = U.getAdorneePart(bI)
							local bT = U.safeFindFirstChildOfClass(bI, "Humanoid")
							if not bS or (bT and bT.Health <= 0) then
								bC(bG)
								return _F
							end
							local bU = U.getRoot()
							local bV = bU and (bS.Position - bU.Position).Magnitude or 0
							if bM and bV > bM then
								bC(bG)
								return _F
							end
							local bW = U.safeFindFirstChild(bI, "Head", _F)
							local bX = bW and (bW.Position + _vn(0, 1.1, 0)) or (bS.Position + _vn(0, 3.2, 0))
							local bY = bS.Position - _vn(0, 3.0, 0)
							local bZ, b0, b1 = _pc(bH.WorldToViewportPoint, bH, bS.Position)
							if not bZ or not b1 or b0.Z <= 0 then
								bC(bG)
								return _F
							end
							local b2, b3 = _pc(bH.WorldToViewportPoint, bH, bX)
							local b4, b5 = _pc(bH.WorldToViewportPoint, bH, bY)
							if not b2 or not b4 then
								bC(bG)
								return _F
							end
							local b6 = _mc(_ma(b5.Y - b3.Y), 18, 420)
							local b7 = _mc(b6 * 0.58, 12, 260)
							local b8 = b0.X - b7 * 0.5
							local b9 = b3.Y
							if bG.boxOutline and bG.box then
								bG.boxOutline.Visible = bN
								bG.box.Visible = bN
								if bN then
									bG.boxOutline.Position = _v2(b8, b9)
									bG.boxOutline.Size = _v2(b7, b6)
									bG.box.Position = _v2(b8, b9)
									bG.box.Size = _v2(b7, b6)
									bG.box.Color = bL
								end
							end
							if bG.tracer then
								bG.tracer.Visible = bO
								if bO then
									bG.tracer.From = bE(bH)
									bG.tracer.To = _v2(b0.X, b9 + b6)
									bG.tracer.Color = bL
								end
							end
							if bG.hpBg and bG.hpFill then
								local b_ = bQ and bT ~= nil and bT.MaxHealth > 0
								bG.hpBg.Visible = b_
								bG.hpFill.Visible = b_
								if b_ then
									local ca = _mc(bT.Health / _mx(bT.MaxHealth, 1), 0, 1)
									local cb = _mx(1, b6 * ca)
									local cc = b8 - 6
									bG.hpBg.Position = _v2(cc - 1, b9 - 1)
									bG.hpBg.Size = _v2(5, b6 + 2)
									bG.hpFill.Position = _v2(cc, b9 + (b6 - cb))
									bG.hpFill.Size = _v2(3, cb)
									bG.hpFill.Color = _cr(_mf(255 * (1 - ca)), _mf(255 * ca), 60)
								end
							end
							if bG.nameText then
								bG.nameText.Visible = bP
								if bP then
									local b_ = U.readFlag("ESPShowDist", _T) and _sf(" [%.0fm]", bV) or ""
									bG.nameText.Text = bJ .. b_
									bG.nameText.Position = _v2(b0.X, b9 - 16)
									bG.nameText.Color = bL
								end
							end
							if bG.subText then
								local b_ = bP and type(bK) == "string" and bK ~= ""
								bG.subText.Visible = b_
								if b_ then
									bG.subText.Text = bK
									bG.subText.Position = _v2(b0.X, b9 + b6 + 2)
									bG.subText.Color = _cr(220, 230, 255)
								end
							end
							if type(bG.bones) == "table" then
								local b_ = U.safeFindFirstChild(bI, "UpperTorso", _F) ~= nil
								local ca = b_ and bt or bu
								for cb, cc in _ip(bG.bones) do
									local ce = bR and ca[cb] or nil
									if ce then
										local p1 = U.safeFindFirstChild(bI, ce[1], _F)
										local p2 = U.safeFindFirstChild(bI, ce[2], _F)
										if p1 and p2 then
											local cg, s1, ci = _pc(bH.WorldToViewportPoint, bH, p1.Position)
											local cj, s2, ck = _pc(bH.WorldToViewportPoint, bH, p2.Position)
											if cg and cj and ci and ck and s1.Z > 0 and s2.Z > 0 then
												cc.From = _v2(s1.X, s1.Y)
												cc.To = _v2(s2.X, s2.Y)
												cc.Color = bL
												cc.Visible = _T
											else
												cc.Visible = _F
											end
										else
											cc.Visible = _F
										end
									else
										cc.Visible = _F
									end
								end
							end
							return _T
						end
						local function bG()
							local bH = U.readFlag("CRDrawingESP", _F)
							if not bH or S.Unloaded then
								if next(bj.PlayerEntries) ~= nil or next(bj.BossEntries) ~= nil then
									bB()
								end
								if bj.StatusLabel then
									bj.StatusLabel:SetText("Drawing ESP: Off")
								end
								return
							end
							local bI = U.getCamera()
							if not bI then
								return
							end
							local bJ = U.readFlag("CRDrawingBoxes", _T)
							local bK = U.readFlag("CRDrawingTracers", _F)
							local bL = U.readFlag("CRDrawingNames", _T)
							local bM = U.readFlag("CRDrawingHealthbar", _T)
							local bN = U.readFlag("CRDrawingSkeleton", _F)
							local bO = U.readFlag("ESPShowWeapon", _F)
							local bP = _tn(U.readFlag("CRDrawingMaxDist", 2500)) or 2500
							local bQ = U.readFlag("CRDrawingBoxColor", _cr(0, 225, 255))
							local bR = U.readFlag("CRDrawingBossColor", _cr(255, 95, 65))
							local bS = U.readFlag("ShowLocalESP", _F)
							local bT = U.readFlag("ESPTargetOnly", _F)
							local bU = U.trim(_ts(U.readFlag("CRTheirUsername", ""))):lower()
							local bV = {}
							local bW = 0
							if U.Players then
								for _, bX in _ip(U.Players:GetPlayers()) do
									local bY = (bX == U.LocalPlayer)
									local bZ = U.getCharacter(bX)
									local b0 = (not bT) or (bU ~= "" and bX.Name:lower():find(bU, 1, _T) ~= nil)
									if bZ and (not bY or bS) and b0 then
										bV[bX] = _T
										local b1 = bD(bj.PlayerEntries, bX)
										local b2 = U.getCloverPlayerMeta(bX)
										local b3 = b2.customName and (b2.customName .. " (@" .. bX.Name .. ")")
											or bX.Name
										local b4 = {}
										if b2.level ~= nil then
											_tin(b4, "Lv." .. _ts(b2.level))
										end
										if b2.magic ~= nil and _ts(b2.magic) ~= "" then
											_tin(b4, _ts(b2.magic))
										end
										if bO and b2.weapon then
											_tin(b4, "[" .. _ts(b2.weapon) .. "]")
										end
										local b5 = bF(b1, bI, bZ, b3, _tcc(b4, " | "), bQ, bP, bJ, bK, bL, bM, bN)
										if b5 then
											bW += 1
										end
									end
								end
							end
							for bX in _pr(bj.PlayerEntries) do
								if not bV[bX] then
									bz(bX)
								end
							end
							local bX = {}
							if U.readFlag("CRBossESP", _F) and type(aY.scanMobs) == "function" then
								local bY, bZ = _pc(aY.scanMobs, nil, _T)
								if bY and type(bZ) == "table" then
									for _, b in _ip(bZ) do
										if b and b.model and b.model.Parent then
											bX[b.model] = _T
											local b0 = bD(bj.BossEntries, b.model)
											local b1 = (b.hum and b.hum.MaxHealth > 0)
													and _sf("BOSS [%d/%d]", _mf(b.hum.Health), _mf(b.hum.MaxHealth))
												or "BOSS"
											local b2 = bF(b0, bI, b.model, b.model.Name, b1, bR, bP, bJ, bK, bL, bM, _F)
											if b2 then
												bW += 1
											end
										end
									end
								end
							end
							for bY in _pr(bj.BossEntries) do
								if not bX[bY] then
									bA(bY)
								end
							end
							bj.ActiveCount = bW
							if bj.StatusLabel then
								bj.StatusLabel:SetText("Drawing ESP: " .. _ts(bW) .. " active")
							end
						end
						if bs then
							U.addToggle(bs, "CRDrawingESP", {
								Text = "2D Drawing ESP Overlay",
								Description = "Renders 2D boxes, tracers, health bars, and skeletons",
								Default = _F,
								Callback = function(bH)
									a5.CRDrawingESP = bH == _T
									if not bH then
										bB()
									elseif not U.resolveDrawing() then
										U.notify("Drawing ESP", "Drawing API unavailable on this client", "Warning", 3)
									end
								end,
							})
							U.addToggle(bs, "CRDrawingBoxes", {
								Text = "2D Bounding Boxes",
								Default = _T,
								Callback = function(bH)
									a5.CRDrawingBoxes = bH == _T
								end,
							})
							U.addToggle(bs, "CRDrawingTracers", {
								Text = "Snaplines / Tracers",
								Default = _F,
								Callback = function(bH)
									a5.CRDrawingTracers = bH == _T
								end,
							})
							U.addToggle(bs, "CRDrawingNames", {
								Text = "Names, Level & Magic Tags",
								Default = _T,
								Callback = function(bH)
									a5.CRDrawingNames = bH == _T
								end,
							})
							U.addToggle(bs, "CRDrawingHealthbar", {
								Text = "Side Health Bars",
								Default = _T,
								Callback = function(bH)
									a5.CRDrawingHealthbar = bH == _T
								end,
							})
							U.addToggle(bs, "CRDrawingSkeleton", {
								Text = "Skeleton Bone Lines",
								Default = _F,
								Callback = function(bH)
									a5.CRDrawingSkeleton = bH == _T
								end,
							})
							U.addToggle(bs, "ESPShowWeapon", {
								Text = "Show Equipped Weapon",
								Description = "Displays each player's held tool or weapon",
								Default = _F,
								Callback = function(bH)
									a5.ESPShowWeapon = bH == _T
								end,
							})
							U.addDropdown(bs, "CRDrawingTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Mouse" },
								Default = "Bottom",
								Multi = _F,
								Callback = function(bH)
									a5.CRDrawingTracerOrigin = type(bH) == "string" and bH or "Bottom"
								end,
							})
							U.addSlider(bs, "CRDrawingMaxDist", {
								Text = "Drawing Max Distance",
								Min = 200,
								Max = 6000,
								Default = 2500,
								Decimals = 0,
								Suffix = " st",
								Callback = function(bH)
									a5.CRDrawingMaxDist = _tn(bH) or 2500
								end,
							})
							U.addColorPicker(bs, "CRDrawingBoxColor", {
								Text = "Player Overlay Color",
								Default = _cr(0, 225, 255),
								Callback = function(c)
									a5.CRDrawingBoxColor = c
								end,
							})
							U.addColorPicker(bs, "CRDrawingBossColor", {
								Text = "Boss Overlay Color",
								Default = _cr(255, 95, 65),
								Callback = function(c)
									a5.CRDrawingBossColor = c
								end,
							})
							bj.StatusLabel = bs:AddLabel("Drawing ESP: Off")
						end
						_tin(S.RenderHooks, { name = "Mod04_DrawingESP_Render", fn = bG })
						U.onCleanup(bB)
						be.ClearDrawingESP = bB
						be.GetDrawingActiveCount = function()
							return bj.ActiveCount
						end
					end
					do
						local bs = a2 and a2:AddGroupbox("Clover World, Boss & NPC ESP", "compass") or nil
						local function bt(bu)
							if type(aY.clearEspTag) == "function" then
								_pc(aY.clearEspTag, bu)
							end
						end
						local function bu(bw, bx, by, bz, bA, bB, bC, bD, bE)
							if type(aY.upsertEsp) == "function" then
								_pc(aY.upsertEsp, bw, bx, by, bz, bA, bB, bC, bD, bE)
							end
						end
						local function bw(bx, by)
							if type(aY.pruneEspBucket) == "function" then
								_pc(aY.pruneEspBucket, bx, by)
							end
						end
						local function bx()
							local by = {}
							local bz = {}
							local ws = U.Workspace
							if not ws then
								return by
							end
							for _, bA in _ip({ "NPCS", "NPCs", "ClientNPCS" }) do
								local bB = U.safeFindFirstChild(ws, bA, _F)
								if bB then
									for _, bC in _ip(bB:GetChildren()) do
										if not bz[bC] then
											local bD = U.getAdorneePart(bC)
											if bD then
												bz[bC] = _T
												_tin(by, { inst = bC, label = "[NPC] " .. bC.Name })
											end
										end
									end
								end
							end
							return by
						end
						local function by()
							local bz = {}
							local bA = {}
							local ws = U.Workspace
							if not ws then
								return bz
							end
							for _, bB in _ip({ "Drops", "Loot", "ItemDrops", "Items", "Chests" }) do
								local bC = U.safeFindFirstChild(ws, bB, _F)
								if bC then
									for _, bD in _ip(bC:GetChildren()) do
										if not bA[bD] and U.getAdorneePart(bD) then
											bA[bD] = _T
											_tin(bz, { inst = bD, label = "[Loot] " .. bD.Name })
										end
									end
								end
							end
							for _, bB in _ip(ws:GetDescendants()) do
								if not bA[bB] then
									local bC, bD = _pc(bB.IsA, bB, "ProximityPrompt")
									if bC and bD and bB.Enabled then
										local bE = bB.Parent
										local bF = bE and bE.Name:lower() or ""
										if
											bF:find("chest", 1, _T)
											or bF:find("loot", 1, _T)
											or bF:find("drop", 1, _T)
											or bF:find("bag", 1, _T)
											or bF:find("scroll", 1, _T)
										then
											local bG = (bE and bE:IsA("BasePart") and bE)
												or (bE and bE.Parent and U.getAdorneePart(bE.Parent) and bE.Parent)
												or bE
											if bG and not bA[bG] then
												bA[bG] = _T
												_tin(bz, { inst = bG, label = "[Drop] " .. _ts(bG.Name) })
											end
										end
									end
								end
							end
							return bz
						end
						local function bz()
							local bA = {}
							local bB = {}
							local ws = U.Workspace
							if not ws then
								return bA
							end
							for _, bC in _ip({ "Races", "BroomRaces", "RaceCourses", "Checkpoints" }) do
								local bD = U.safeFindFirstChild(ws, bC, _F)
								if bD then
									for _, bE in _ip(bD:GetDescendants()) do
										if not bB[bE] then
											local bF = bE.Name:lower()
											if
												(
													bF:find("ring", 1, _T)
													or bF:find("gate", 1, _T)
													or bF:find("check", 1, _T)
													or bF:find("finish", 1, _T)
												) and U.getAdorneePart(bE)
											then
												bB[bE] = _T
												_tin(bA, { inst = bE, label = "[Race] " .. bE.Name })
											end
										end
									end
								end
							end
							return bA
						end
						local function bA()
							if S.Unloaded then
								return
							end
							local bB = _tn(U.readFlag("CRWorldEspRange", 1200)) or 1200
							local bC = U.readFlag("CRWorldEspDistance", _T)
							local bD = U.readFlag("CRWorldEspHealth", _T)
							local bE = 0
							if U.readFlag("CRBossESP", _F) and type(aY.scanMobs) == "function" then
								local bF = {}
								local ok, bG = _pc(aY.scanMobs, nil, _T)
								if ok and type(bG) == "table" then
									local bH = U.readFlag("CRBossESPColor", _cr(255, 70, 50))
									for _, bI in _ip(bG) do
										if bI and bI.model then
											bF[bI.model] = _T
											bu(
												"BossExt",
												bI.model,
												"[BOSS] " .. bI.model.Name,
												bH,
												bB * 2,
												bC,
												_T,
												_F,
												_T
											)
											bE += 1
										end
									end
								end
								bw("BossExt", bF)
							else
								bt("BossExt")
							end
							if U.readFlag("CRWorldEsp_NPCs", _F) then
								local bF = {}
								local bG = U.readFlag("CRNpcESPColor", _cr(115, 215, 255))
								for _, bH in _ip(bx()) do
									bF[bH.inst] = _T
									bu("NPCExt", bH.inst, bH.label, bG, bB, bC, _F, _F, _T)
									bE += 1
								end
								bw("NPCExt", bF)
							else
								bt("NPCExt")
							end
							if U.readFlag("CRLootESP", _F) then
								local bF = {}
								local bG = U.readFlag("CRLootESPColor", _cr(255, 225, 85))
								for _, bH in _ip(by()) do
									bF[bH.inst] = _T
									bu("LootExt", bH.inst, bH.label, bG, bB, bC, _F, _F, _T)
									bE += 1
								end
								bw("LootExt", bF)
							else
								bt("LootExt")
							end
							if U.readFlag("CRRaceESP", _F) then
								local bF = {}
								local bG = _cr(185, 130, 255)
								for _, bH in _ip(bz()) do
									bF[bH.inst] = _T
									bu("RaceExt", bH.inst, bH.label, bG, bB * 2, bC, _F, _F, _T)
									bE += 1
								end
								bw("RaceExt", bF)
							else
								bt("RaceExt")
							end
							if bk.StatusLabel then
								bk.StatusLabel:SetText("World ESP Ext: " .. _ts(bE) .. " tracked")
							end
						end
						local function bB()
							for _, bC in _ip({ "BossExt", "NPCExt", "LootExt", "RaceExt" }) do
								bt(bC)
							end
							if type(aY.clearEspTag) == "function" then
								for _, bC in _ip({ "Mob", "Chest", "Ore", "Crop", "Player" }) do
									_pc(aY.clearEspTag, bC)
								end
							end
						end
						local function bC()
							if not U.Players then
								return
							end
							local function bD(bE)
								if not bE or bE == U.LocalPlayer then
									return
								end
								if bk.CharConns[bE] then
									_pc(function()
										bk.CharConns[bE]:Disconnect()
									end)
									bk.CharConns[bE] = nil
								end
								if bE.CharacterAdded then
									bk.CharConns[bE] = U.safeConnect(bE.CharacterAdded, function(bF)
										if
											U.readFlag("PlayerESPEnabled", _F)
											and type(aY.upsertEsp) == "function"
											and bF
										then
											local bG = U.readFlag("PlayerESPColor", _cr(0, 210, 255))
											_pc(
												aY.upsertEsp,
												"Player",
												bF,
												bE.Name,
												bG,
												5000,
												U.readFlag("ESPShowDist", _T),
												U.readFlag("ESPShowHP", _T),
												_F,
												_T
											)
										end
									end)
								end
							end
							for _, bE in _ip(U.Players:GetPlayers()) do
								bD(bE)
							end
							if U.Players.PlayerAdded then
								bk.PlayerAddedConn = U.safeConnect(U.Players.PlayerAdded, bD)
							end
							if U.Players.PlayerRemoving then
								bk.PlayerRemovingConn = U.safeConnect(U.Players.PlayerRemoving, function(bE)
									if bk.CharConns[bE] then
										_pc(function()
											bk.CharConns[bE]:Disconnect()
										end)
										bk.CharConns[bE] = nil
									end
									if bj.PlayerEntries[bE] and type(be.ClearDrawingESP) == "function" then
										bj.PlayerEntries[bE] = nil
									end
								end)
							end
						end
						bC()
						if bs then
							U.addToggle(bs, "CRBossESP", {
								Text = "Boss ESP (Bael / Ifrit / Aldric)",
								Description = "Highlights world bosses with double range",
								Default = _F,
								Callback = function(bD)
									a5.CRBossESP = bD == _T
									if not bD then
										bt("BossExt")
									end
								end,
							})
							U.addColorPicker(bs, "CRBossESPColor", {
								Text = "Boss Highlight Color",
								Default = _cr(255, 70, 50),
								Callback = function(c)
									a5.CRBossESPColor = c
								end,
							})
							U.addToggle(bs, "CRWorldEsp_NPCs", {
								Text = "Quest & Talking NPC ESP",
								Default = _F,
								Callback = function(bD)
									a5.CRWorldEsp_NPCs = bD == _T
									if not bD then
										bt("NPCExt")
									end
								end,
							})
							U.addColorPicker(bs, "CRNpcESPColor", {
								Text = "NPC ESP Color",
								Default = _cr(115, 215, 255),
								Callback = function(c)
									a5.CRNpcESPColor = c
								end,
							})
							U.addToggle(bs, "CRLootESP", {
								Text = "Loot Drops & Prompts ESP",
								Default = _F,
								Callback = function(bD)
									a5.CRLootESP = bD == _T
									if not bD then
										bt("LootExt")
									end
								end,
							})
							U.addColorPicker(bs, "CRLootESPColor", {
								Text = "Loot ESP Color",
								Default = _cr(255, 225, 85),
								Callback = function(c)
									a5.CRLootESPColor = c
								end,
							})
							U.addToggle(bs, "CRRaceESP", {
								Text = "Broom Race Gates ESP",
								Default = _F,
								Callback = function(bD)
									a5.CRRaceESP = bD == _T
									if not bD then
										bt("RaceExt")
									end
								end,
							})
							U.addToggle(bs, "CRWorldEspDistance", {
								Text = "World ESP Distance",
								Default = _T,
								Callback = function(bD)
									a5.CRWorldEspDistance = bD == _T
								end,
							})
							U.addToggle(bs, "CRWorldEspHealth", {
								Text = "World ESP Health",
								Default = _T,
								Callback = function(bD)
									a5.CRWorldEspHealth = bD == _T
								end,
							})
							U.addSlider(bs, "CRWorldEspScanRate", {
								Text = "World ESP Refresh (s)",
								Min = 0.25,
								Max = 3.0,
								Default = 0.6,
								Decimals = 2,
								Suffix = "s",
								Callback = function(bD)
									a5.CRWorldEspScanRate = _tn(bD) or 0.6
								end,
							})
							bs:AddButtonRow({
								Text = "Rescan World ESP",
								Callback = function()
									bA()
									U.notify("World ESP", "Rescanned Clover RPG world entities", "Info", 2)
								end,
							}, {
								Text = "Clear All ESP",
								Callback = function()
									bB()
									if type(be.ClearDrawingESP) == "function" then
										be.ClearDrawingESP()
									end
									U.notify("ESP", "Cleared all ESP overlays", "Info", 2)
								end,
							})
							bk.StatusLabel = bs:AddLabel("World ESP Ext: Idle")
						end
						_tin(S.StepHooks, {
							name = "Mod04_WorldESP_Step",
							fn = function()
								local bD = _tn(U.readFlag("CRWorldEspScanRate", 0.6)) or 0.6
								local bE = os.clock()
								if (bE - bk.LastBossScan) >= bD then
									bk.LastBossScan = bE
									bA()
								end
							end,
						})
						U.onCleanup(function()
							bB()
							for bD, c in _pr(bk.CharConns) do
								_pc(function()
									c:Disconnect()
								end)
								bk.CharConns[bD] = nil
							end
						end)
						be.ClearWorldESP = bB
						be.StepWorldESP = bA
					end
					do
						local bs = a2 and a2:AddGroupbox("Freecam, Camera & UI Visuals", "video") or nil
						local function bt(bu)
							local lp = U.LocalPlayer
							if not lp then
								return 0
							end
							local bw = U.safeFindFirstChildOfClass(lp, "PlayerGui")
							if not bw then
								return 0
							end
							if bu then
								local bx = 0
								for _, by in _ip(bw:GetChildren()) do
									local bz = by.Name:lower()
									if
										bz:find("area", 1, _T)
										or bz:find("region", 1, _T)
										or bz:find("zone", 1, _T)
										or bz:find("banner", 1, _T)
										or bz:find("discovery", 1, _T)
									then
										local bA, bB = _pc(by.IsA, by, "ScreenGui")
										if bA and bB then
											if bl.AreaHiddenGuis[by] == nil then
												bl.AreaHiddenGuis[by] = by.Enabled
											end
											by.Enabled = _F
											bx += 1
										else
											local bC, bD = _pc(by.IsA, by, "GuiObject")
											if bC and bD then
												if bl.AreaHiddenGuis[by] == nil then
													bl.AreaHiddenGuis[by] = by.Visible
												end
												by.Visible = _F
												bx += 1
											end
										end
									end
								end
								return bx
							else
								for bx, by in _pr(bl.AreaHiddenGuis) do
									if bx and bx.Parent then
										local bz, bA = _pc(bx.IsA, bx, "ScreenGui")
										if bz and bA then
											bx.Enabled = by
										else
											_pc(function()
												bx.Visible = by
											end)
										end
									end
									bl.AreaHiddenGuis[bx] = nil
								end
								return 0
							end
						end
						local function bu()
							if not bl.Active then
								return
							end
							bl.Active = _F
							local bw = U.getCamera()
							if bw then
								if bl.SavedCameraType ~= nil then
									_pc(function()
										bw.CameraType = bl.SavedCameraType
									end)
								else
									_pc(function()
										bw.CameraType = Enum.CameraType.Custom
									end)
								end
								local bx = U.getHumanoid()
								if bx then
									_pc(function()
										bw.CameraSubject = bx
									end)
								elseif bl.SavedCameraSubject ~= nil then
									_pc(function()
										bw.CameraSubject = bl.SavedCameraSubject
									end)
								end
							end
							local bx = U.getRoot()
							if bx and bl.SavedAnchored ~= nil then
								_pc(function()
									bx.Anchored = bl.SavedAnchored
								end)
							end
							bl.SavedAnchored = nil
							bl.SavedCameraType = nil
							bl.SavedCameraSubject = nil
						end
						local function bw()
							if bl.Active then
								return
							end
							local bx = U.getCamera()
							if not bx then
								return
							end
							bl.Active = _T
							bl.SavedCameraType = bx.CameraType
							bl.SavedCameraSubject = bx.CameraSubject
							bl.CFrame = bx.CFrame
							local by, rx, ry = _pc(function()
								return bx.CFrame:ToEulerAnglesYXZ()
							end)
							if by and type(rx) == "number" and type(ry) == "number" then
								bl.Pitch = rx
								bl.Yaw = ry
							else
								bl.Pitch = 0
								bl.Yaw = 0
							end
							local bz = U.getRoot()
							if bz and U.readFlag("CRFreecamAnchor", _T) then
								bl.SavedAnchored = bz.Anchored
								_pc(function()
									bz.Anchored = _T
								end)
							end
							_pc(function()
								bx.CameraType = Enum.CameraType.Scriptable
							end)
						end
						local function bx(dt)
							if not U.readFlag("CRFreecam", _F) or S.Unloaded then
								if bl.Active then
									bu()
								end
								return
							end
							if not bl.Active then
								bw()
							end
							local by = U.getCamera()
							local bz = U.UserInputService
							if not by or not bz or not bl.CFrame then
								return
							end
							local bA = _mc(_tn(dt) or 0.016, 0.001, 0.2)
							local bB = _tn(U.readFlag("CRFreecamSpeed", 85)) or 85
							local bC, bD = _pc(bz.IsKeyDown, bz, Enum.KeyCode.LeftShift)
							if bC and bD then
								bB *= 2.4
							end
							local bE, bF = _pc(bz.IsKeyDown, bz, Enum.KeyCode.LeftControl)
							if bE and bF then
								bB *= 0.35
							end
							local bG, bH = _pc(bz.IsMouseButtonPressed, bz, Enum.UserInputType.MouseButton2)
							if bG and bH then
								local bI, bJ = _pc(bz.GetMouseDelta, bz)
								if bI and bJ then
									bl.Yaw = bl.Yaw - (bJ.X * 0.004)
									bl.Pitch = _mc(bl.Pitch - (bJ.Y * 0.004), -1.45, 1.45)
								end
							end
							local bI = _V3.zero
							local function bJ(kc)
								local ok, bK = _pc(bz.IsKeyDown, bz, kc)
								return ok and bK
							end
							if bJ(Enum.KeyCode.W) then
								bI += _vn(0, 0, -1)
							end
							if bJ(Enum.KeyCode.S) then
								bI += _vn(0, 0, 1)
							end
							if bJ(Enum.KeyCode.A) then
								bI += _vn(-1, 0, 0)
							end
							if bJ(Enum.KeyCode.D) then
								bI += _vn(1, 0, 0)
							end
							if bJ(Enum.KeyCode.E) or bJ(Enum.KeyCode.Space) then
								bI += _vn(0, 1, 0)
							end
							if bJ(Enum.KeyCode.Q) then
								bI += _vn(0, -1, 0)
							end
							local bK = _CF.fromEulerAnglesYXZ(bl.Pitch, bl.Yaw, 0)
							local bL = bl.CFrame.Position
							if bI.Magnitude > 0 then
								local bM = bK:VectorToWorldSpace(bI.Unit)
								bL = bL + bM * (bB * bA)
							end
							bl.CFrame = _cf(bL) * bK
							_pc(function()
								by.CameraType = Enum.CameraType.Scriptable
								by.CFrame = bl.CFrame
							end)
						end
						local function by()
							local bz = { "None" }
							if U.Players then
								for _, bA in _ip(U.Players:GetPlayers()) do
									if bA ~= U.LocalPlayer then
										_tin(bz, bA.Name)
									end
								end
							end
							table.sort(bz, function(a, b)
								if a == "None" then
									return _T
								end
								if b == "None" then
									return _F
								end
								return a < b
							end)
							return bz
						end
						local function bz(bA)
							local bB = U.getCamera()
							if not bB then
								return _F
							end
							if type(bA) ~= "string" or bA == "" or bA == "None" then
								bl.SpectateActive = _F
								a5.CRSpectate = _F
								local bC = U.getHumanoid()
								if bC then
									_pc(function()
										bB.CameraSubject = bC
										bB.CameraType = Enum.CameraType.Custom
									end)
								end
								return _T
							end
							if U.Players then
								for _, bC in _ip(U.Players:GetPlayers()) do
									if bC ~= U.LocalPlayer and bC.Name == bA then
										local bD = U.getHumanoid(bC)
										if bD then
											bl.SpectateActive = _T
											a5.CRSpectate = _T
											_pc(function()
												bB.CameraSubject = bD
											end)
											return _T
										end
									end
								end
							end
							return _F
						end
						if bs then
							U.addToggle(bs, "CRFreecam", {
								Text = "Freecam (WASD + Hold RMB)",
								Description = "Detach camera to scout Bael arena, chests, and bosses",
								Default = _F,
								Callback = function(bA)
									a5.CRFreecam = bA == _T
									if bA then
										bw()
										if bl.StatusLabel then
											bl.StatusLabel:SetText("Camera: Freecam Active")
										end
									else
										bu()
										if bl.StatusLabel then
											bl.StatusLabel:SetText("Camera: Normal")
										end
									end
								end,
							})
							U.addSlider(bs, "CRFreecamSpeed", {
								Text = "Freecam Speed",
								Min = 15,
								Max = 400,
								Default = 85,
								Decimals = 0,
								Callback = function(bA)
									a5.CRFreecamSpeed = _tn(bA) or 85
								end,
							})
							U.addToggle(bs, "CRFreecamAnchor", {
								Text = "Anchor Character in Freecam",
								Default = _T,
								Callback = function(bA)
									a5.CRFreecamAnchor = bA == _T
									if bl.Active then
										local bB = U.getRoot()
										if bB then
											_pc(function()
												bB.Anchored = bA == _T
											end)
										end
									end
								end,
							})
							U.addToggle(bs, "CRHideAreaPopups", {
								Text = "Hide Area Discovery Popups",
								Description = "Suppresses Clover RPG region/zone entry banners",
								Default = _F,
								Callback = function(bA)
									a5.CRHideAreaPopups = bA == _T
									local n = bt(bA == _T)
									if bA and n > 0 then
										U.notify("Visuals", "Hidden " .. _ts(n) .. " area banner(s)", "Info", 2)
									end
								end,
							})
							U.addToggle(bs, "CRCamNoClip", {
								Text = "Camera Occlusion Invisicam",
								Description = "Lets camera see cleanly through walls & trees",
								Default = _F,
								Callback = function(bA)
									a5.CRCamNoClip = bA == _T
									local lp = U.LocalPlayer
									if lp then
										_pc(function()
											lp.DevCameraOcclusionMode = bA and Enum.DevCameraOcclusionMode.Invisicam
												or Enum.DevCameraOcclusionMode.Zoom
										end)
									end
								end,
							})
							U.addDropdown(bs, "CRSpectateTarget", {
								Text = "Spectate Player",
								Values = by(),
								Default = "None",
								Multi = _F,
								Callback = function(bA)
									local bB = type(bA) == "string" and bA or "None"
									a5.CRSpectateTarget = bB
									if bB ~= "None" then
										local ok = bz(bB)
										if not ok then
											U.notify("Spectate", bB .. " has no active character", "Warning", 2)
										end
									else
										bz("None")
									end
								end,
							})
							bs:AddButtonRow({
								Text = "Refresh Players",
								Callback = function()
									local bA = aZ and aZ.Options and aZ.Options.CRSpectateTarget
									local bB = by()
									if bA and type(bA.SetValues) == "function" then
										_pc(bA.SetValues, bA, bB)
									end
									U.notify("Spectate", _ts(_mx(0, #bB - 1)) .. " player(s) available", "Info", 2)
								end,
							}, {
								Text = "Reset Camera",
								Callback = function()
									U.setControlValue("CRFreecam", _F)
									bu()
									bz("None")
									U.notify("Camera", "Camera restored to your character", "Info", 2)
								end,
							})
							bl.StatusLabel = bs:AddLabel("Camera: Normal")
						end
						_tin(S.RenderHooks, { name = "Mod04_Freecam_Render", fn = bx })
						_tin(S.StepHooks, {
							name = "Mod04PopupsStep",
							fn = function()
								if U.readFlag("CRHideAreaPopups", _F) then
									local bA = os.clock()
									if (bA - bl.LastPopupScan) >= 2.0 then
										bl.LastPopupScan = bA
										bt(_T)
									end
								end
							end,
						})
						U.onCleanup(function()
							bu()
							bt(_F)
							bz("None")
							local lp = U.LocalPlayer
							if lp then
								_pc(function()
									lp.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
								end)
							end
						end)
						be.SetFreecamEnabled = function(on)
							return U.setControlValue("CRFreecam", on == _T)
						end
						be.SetAreaPopupsHidden = bt
						be.SpectatePlayer = bz
					end
					do
						local bs = a2 and a2:AddGroupbox("Lighting, Optimizer & Performance HUD", "sun") or nil
						local function bt()
							local bu = U.Lighting
							if not bu or bm.SavedLighting then
								return
							end
							bm.SavedLighting = {
								Brightness = bu.Brightness,
								ClockTime = bu.ClockTime,
								Ambient = bu.Ambient,
								OutdoorAmbient = bu.OutdoorAmbient,
								GlobalShadows = bu.GlobalShadows,
								FogEnd = bu.FogEnd,
								FogStart = bu.FogStart,
							}
						end
						local function bu()
							local bw = U.Lighting
							if bw and bm.SavedLighting then
								local sv = bm.SavedLighting
								_pc(function()
									bw.Brightness = sv.Brightness
									bw.ClockTime = sv.ClockTime
									bw.Ambient = sv.Ambient
									bw.OutdoorAmbient = sv.OutdoorAmbient
									bw.GlobalShadows = sv.GlobalShadows
									bw.FogEnd = sv.FogEnd
									bw.FogStart = sv.FogStart
								end)
							end
							for bx, by in _pr(bm.SavedPostEffects) do
								if bx and bx.Parent then
									_pc(function()
										bx.Enabled = by
									end)
								end
								bm.SavedPostEffects[bx] = nil
							end
							for bx, by in _pr(bm.SavedAtmospheres) do
								if bx and bx.Parent then
									_pc(function()
										bx.Density = by
									end)
								end
								bm.SavedAtmospheres[bx] = nil
							end
						end
						local function bw()
							local bx = U.Lighting
							if not bx then
								return
							end
							local fb = U.readFlag("CRVisualFullbright", _F)
							local by = U.readFlag("CRVisualTimeLock", _F)
							local bz = U.readFlag("CRVisualNoAtmos", _F)
							local bA = _tn(U.readFlag("CRVisualBrightnessVal", 2.5)) or 2.5
							local bB = _tn(U.readFlag("CRVisualTimeHour", 14)) or 14
							if not (fb or by or bz) then
								if bm.SavedLighting then
									bu()
									bm.SavedLighting = nil
								end
								return
							end
							bt()
							if fb then
								_pc(function()
									bx.Brightness = bA
									bx.GlobalShadows = _F
									bx.Ambient = U.readFlag("CRAmbientColor", _cr(165, 165, 165))
									bx.OutdoorAmbient = U.readFlag("CRAmbientColor", _cr(165, 165, 165))
								end)
							end
							if by then
								_pc(function()
									bx.ClockTime = bB
								end)
							end
							if bz then
								for _, d in _ip(bx:GetDescendants()) do
									local bC, bD = _pc(d.IsA, d, "PostEffect")
									if bC and bD then
										if bm.SavedPostEffects[d] == nil then
											bm.SavedPostEffects[d] = d.Enabled
										end
										d.Enabled = _F
									else
										local bE, bF = _pc(d.IsA, d, "Atmosphere")
										if bE and bF then
											if bm.SavedAtmospheres[d] == nil then
												bm.SavedAtmospheres[d] = d.Density
											end
											d.Density = 0
										end
									end
								end
							else
								for bC, bD in _pr(bm.SavedPostEffects) do
									if bC and bC.Parent then
										_pc(function()
											bC.Enabled = bD
										end)
									end
									bm.SavedPostEffects[bC] = nil
								end
								for bC, bD in _pr(bm.SavedAtmospheres) do
									if bC and bC.Parent then
										_pc(function()
											bC.Density = bD
										end)
									end
									bm.SavedAtmospheres[bC] = nil
								end
							end
						end
						local function bx(by)
							bm.PotatoActive = by == _T
							local ws = U.Workspace
							if by then
								if ws then
									local bz = 0
									for _, bA in _ip(ws:GetDescendants()) do
										local bB, bC = _pc(bA.IsA, bA, "BasePart")
										if bB and bC then
											if bm.SavedPotato[bA] == nil then
												bm.SavedPotato[bA] =
													{ kind = "part", mat = bA.Material, cast = bA.CastShadow }
											end
											_pc(function()
												bA.Material = Enum.Material.SmoothPlastic
												bA.CastShadow = _F
											end)
											bz += 1
										else
											local bD, bE = _pc(function()
												return bA:IsA("ParticleEmitter")
													or bA:IsA("Trail")
													or bA:IsA("Beam")
													or bA:IsA("Smoke")
													or bA:IsA("Fire")
													or bA:IsA("Sparkles")
											end)
											if bD and bE then
												if bm.SavedPotato[bA] == nil then
													bm.SavedPotato[bA] = { kind = "fx", en = bA.Enabled }
												end
												bA.Enabled = _F
												bz += 1
											end
										end
										if bz >= 1500 then
											break
										end
									end
								end
								return _T
							else
								for bz, bA in _pr(bm.SavedPotato) do
									if bz and bz.Parent then
										if bA.kind == "part" then
											_pc(function()
												bz.Material = bA.mat
												bz.CastShadow = bA.cast
											end)
										elseif bA.kind == "fx" then
											_pc(function()
												bz.Enabled = bA.en
											end)
										end
									end
									bm.SavedPotato[bz] = nil
								end
								return _T
							end
						end
						local function by(bz)
							if not U.Players then
								return
							end
							if bz then
								for _, bA in _ip(U.Players:GetPlayers()) do
									if bA ~= U.LocalPlayer then
										local ch = U.getCharacter(bA)
										if ch then
											for _, d in _ip(ch:GetDescendants()) do
												local bB, bC = _pc(d.IsA, d, "BasePart")
												local bD, bE = _pc(d.IsA, d, "Decal")
												if (bB and bC) or (bD and bE) then
													if bm.HiddenPlayerParts[d] == nil then
														bm.HiddenPlayerParts[d] = d.LocalTransparencyModifier
													end
													d.LocalTransparencyModifier = 1
												end
											end
										end
									end
								end
							else
								for bA, bB in _pr(bm.HiddenPlayerParts) do
									if bA and bA.Parent then
										_pc(function()
											bA.LocalTransparencyModifier = bB
										end)
									end
									bm.HiddenPlayerParts[bA] = nil
								end
							end
						end
						local function bz(bA)
							local rs = U.RunService
							if rs and type(rs.Set3dRenderingEnabled) == "function" then
								_pc(rs.Set3dRenderingEnabled, rs, not bA)
							end
						end
						local function bA()
							local bB = U.resolveExec("setfpscap")
							if type(bB) ~= "function" then
								return _F
							end
							if U.readFlag("CRFpsCapEnabled", _F) then
								local bC = _tn(U.readFlag("CRFpsCapValue", 60)) or 60
								_pc(bB, _mc(bC, 10, 360))
								return _T
							else
								_pc(bB, 0)
								return _T
							end
						end
						local function bB()
							if bm.HudScreenGui then
								_pc(function()
									bm.HudScreenGui:Destroy()
								end)
								bm.HudScreenGui = nil
								bm.HudLabel = nil
							end
						end
						local function bC()
							if bm.HudScreenGui and bm.HudScreenGui.Parent then
								return bm.HudLabel
							end
							local bD = U.getGuiParent()
							if not bD then
								return nil
							end
							local sg = _iw("ScreenGui")
							sg.Name = "KH_CloverPerfHud"
							sg.ResetOnSpawn = _F
							sg.DisplayOrder = 99
							sg.Parent = bD
							local bE = _iw("Frame")
							bE.Size = _uo(310, 28)
							bE.Position = _un(0.5, -155, 0, 10)
							bE.BackgroundColor3 = _cr(16, 18, 26)
							bE.BackgroundTransparency = 0.25
							bE.BorderSizePixel = 0
							bE.Parent = sg
							local bF = _iw("UICorner")
							bF.CornerRadius = UDim.new(0, 6)
							bF.Parent = bE
							local bG = _iw("TextLabel")
							bG.Size = _us(1, 1)
							bG.BackgroundTransparency = 1
							bG.Font = Enum.Font.RobotoMono
							bG.TextSize = 13
							bG.TextColor3 = _cr(220, 240, 255)
							bG.Text = "FPS: -- | Ping: --ms | Mem: --MB"
							bG.Parent = bE
							bm.HudScreenGui = sg
							bm.HudLabel = bG
							return bG
						end
						local function bD()
							if not U.readFlag("CRPerfHud", _F) then
								if bm.HudScreenGui then
									bB()
								end
								return
							end
							local bE = bC()
							if not bE then
								return
							end
							local bF = U.getRoot()
							local bG = bF and _sf("%.0f, %.0f, %.0f", bF.Position.X, bF.Position.Y, bF.Position.Z)
								or "N/A"
							bE.Text = _sf(
								"FPS:%d | Ping:%dms | Mem:%dMB | %s",
								bm.CurrentFps,
								U.getPingMs(),
								U.getMemoryMb(),
								bG
							)
						end
						if bs then
							U.addToggle(bs, "CRVisualFullbright", {
								Text = "Enhanced Fullbright",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualFullbright = bE == _T
									bw()
								end,
							})
							U.addSlider(bs, "CRVisualBrightnessVal", {
								Text = "Fullbright Intensity",
								Min = 1.0,
								Max = 6.0,
								Default = 2.5,
								Decimals = 1,
								Callback = function(bE)
									a5.CRVisualBrightnessVal = _tn(bE) or 2.5
									if U.readFlag("CRVisualFullbright", _F) then
										bw()
									end
								end,
							})
							U.addToggle(bs, "CRVisualTimeLock", {
								Text = "Force ClockTime",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualTimeLock = bE == _T
									bw()
								end,
							})
							U.addSlider(bs, "CRVisualTimeHour", {
								Text = "Clock Hour",
								Min = 0,
								Max = 24,
								Default = 14,
								Decimals = 1,
								Callback = function(bE)
									a5.CRVisualTimeHour = _tn(bE) or 14
									if U.readFlag("CRVisualTimeLock", _F) then
										bw()
									end
								end,
							})
							U.addToggle(bs, "CRVisualNoAtmos", {
								Text = "Strip Atmosphere & PostEffects",
								Description = "Removes Bloom, Blur, ColorCorrection & Atmosphere haze",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualNoAtmos = bE == _T
									bw()
								end,
							})
							U.addToggle(bs, "CRVisualPotatoPlus", {
								Text = "Potato+ Materials Optimizer",
								Description = "Smooths part materials, disables shadows & emitters",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualPotatoPlus = bE == _T
									bx(bE == _T)
								end,
							})
							U.addToggle(bs, "CRVisualHidePlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualHidePlayers = bE == _T
									by(bE == _T)
								end,
							})
							U.addToggle(bs, "CRVisualDisable3D", {
								Text = "Disable 3D Rendering (AFK)",
								Default = _F,
								Callback = function(bE)
									a5.CRVisualDisable3D = bE == _T
									bz(bE == _T)
								end,
							})
							U.addToggle(bs, "CRFpsCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(bE)
									a5.CRFpsCapEnabled = bE == _T
									if bE and type(U.resolveExec("setfpscap")) ~= "function" then
										U.notify("Optimizer", "setfpscap unavailable on this executor", "Warning", 2.5)
									else
										bA()
									end
								end,
							})
							U.addSlider(bs, "CRFpsCapValue", {
								Text = "Target FPS Cap",
								Min = 10,
								Max = 240,
								Default = 60,
								Decimals = 0,
								Callback = function(bE)
									a5.CRFpsCapValue = _tn(bE) or 60
									if U.readFlag("CRFpsCapEnabled", _F) then
										bA()
									end
								end,
							})
							U.addToggle(bs, "CRPerfHud", {
								Text = "Live Performance HUD",
								Description = "Shows FPS, Ping, Memory MB, and World Coords",
								Default = _F,
								Callback = function(bE)
									a5.CRPerfHud = bE == _T
									bD()
								end,
							})
							bm.StatusLabel = bs:AddLabel("FPS: 60 | Ping: 0ms | Mem: 0MB")
						end
						_tin(S.RenderHooks, {
							name = "Mod04_FpsCounter_Render",
							fn = function()
								bm.FpsFrames += 1
								local bE = os.clock()
								local bF = bE - bm.FpsSampleTime
								if bF >= 0.5 then
									bm.CurrentFps = _mx(1, _mf((bm.FpsFrames / bF) + 0.5))
									bm.FpsFrames = 0
									bm.FpsSampleTime = bE
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod04_LightingPerf_Step",
							fn = function()
								local bE = os.clock()
								if (bE - bm.LastLightingTick) >= 0.75 then
									bm.LastLightingTick = bE
									if
										U.readFlag("CRVisualFullbright", _F)
										or U.readFlag("CRVisualTimeLock", _F)
										or U.readFlag("CRVisualNoAtmos", _F)
									then
										bw()
									end
									if U.readFlag("CRVisualHidePlayers", _F) then
										by(_T)
									end
								end
								if (bE - bm.LastHudTick) >= 0.5 then
									bm.LastHudTick = bE
									bD()
									if bm.StatusLabel then
										bm.StatusLabel:SetText(
											_sf(
												"FPS: %d | Ping: %dms | Mem: %dMB",
												bm.CurrentFps,
												U.getPingMs(),
												U.getMemoryMb()
											)
										)
									end
								end
							end,
						})
						U.onCleanup(function()
							bB()
							bz(_F)
							by(_F)
							bx(_F)
							bu()
							local bE = U.resolveExec("setfpscap")
							if type(bE) == "function" then
								_pc(bE, 0)
							end
						end)
						be.GetFPS = function()
							return bm.CurrentFps
						end
						be.ApplyLightingState = bw
						be.ApplyPotatoPlus = bx
					end
					do
						local bs = a4 and a4:AddGroupbox("Server Browser & Smart Hop", "globe") or nil
						local bt = a4 and a4:AddGroupbox("Live Server Info & Players", "users") or nil
						local function bu()
							local bw = U.safeReadJson(bn.VisitedFile)
							if type(bw) ~= "table" then
								return
							end
							local bx = os.time()
							local by = {}
							for bz, ts in _pr(bw) do
								local bA = _tn(ts) or 0
								if type(bz) == "string" and bz ~= "" and (bx - bA) < 21600 then
									by[bz] = bA
								end
							end
							bn.VisitedMap = by
						end
						local function bw()
							U.safeWriteJson(bn.VisitedFile, bn.VisitedMap)
						end
						local function bx(by)
							if type(by) ~= "string" or by == "" then
								return
							end
							bn.VisitedMap[by] = os.time()
							bw()
						end
						local function by()
							local bz = U.safeReadJson(bn.RecentFile)
							local bA = {}
							if type(bz) == "table" then
								for _, bB in _ip(bz) do
									if type(bB) == "table" and bB.job and bB.job ~= game.JobId then
										_tin(bA, bB)
									end
								end
							end
							_tin(bA, 1, { place = game.PlaceId, job = game.JobId, at = os.time() })
							while #bA > 15 do
								_trm(bA)
							end
							U.safeWriteJson(bn.RecentFile, bA)
							bn.RecentServers = bA
						end
						local function bz()
							local bA = {}
							table.clear(bn.RecentLabelToEntry)
							local bB = U.safeReadJson(bn.RecentFile)
							if type(bB) == "table" then
								for _, bC in _ip(bB) do
									if type(bC) == "table" and type(bC.job) == "string" and bC.job ~= "" then
										local bD = bC.at and U.formatDuration(os.time() - (_tn(bC.at) or os.time()), _T)
											or "?"
										local bE = _sf("%s (%s ago)", bC.job:sub(1, 8), bD)
										bn.RecentLabelToEntry[bE] = bC
										_tin(bA, bE)
									end
								end
							end
							if #bA == 0 then
								_tin(bA, "No recent servers")
							end
							return bA
						end
						local function bA(bB)
							local bC = U.HttpService
							if not bC then
								return {}
							end
							local bD = (bB == "Most Full") and "Desc" or "Asc"
							local bE = U.readFlag("CRServerExcludeFull", _T) and "true" or "false"
							local bF = _tn(U.readFlag("CRServerMinPlayers", 0)) or 0
							local bG = _tn(U.readFlag("CRServerMaxPlayers", 100)) or 100
							local bH = {}
							local bI = ""
							for _ = 1, 2 do
								local bJ = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=%s&limit=100%s",
									_tn(game.PlaceId) or 8248164019,
									bD,
									bE,
									bI ~= "" and ("&cursor=" .. _ts(bI)) or ""
								)
								local bK, bL = _pc(game.HttpGet, game, bJ)
								if not bK or type(bL) ~= "string" then
									break
								end
								local bM, bN = _pc(bC.JSONDecode, bC, bL)
								if not bM or type(bN) ~= "table" or type(bN.data) ~= "table" then
									break
								end
								for _, bO in _ip(bN.data) do
									if type(bO) == "table" and type(bO.id) == "string" and bO.id ~= game.JobId then
										local bP = _tn(bO.playing) or 0
										local bQ = _tn(bO.maxPlayers) or 100
										if
											bP >= bF
											and bP <= bG
											and (not U.readFlag("CRServerExcludeFull", _T) or bP < bQ)
										then
											_tin(
												bH,
												{
													id = bO.id,
													playing = bP,
													maxPlayers = bQ,
													ping = _tn(bO.ping) or 0,
													fps = _tn(bO.fps) or 0,
													visited = bn.VisitedMap[bO.id] ~= nil,
												}
											)
										end
									end
								end
								if type(bN.nextPageCursor) == "string" and bN.nextPageCursor ~= "" then
									bI = bN.nextPageCursor
								else
									break
								end
							end
							if bB == "Smallest" then
								table.sort(bH, function(a, b)
									return a.playing < b.playing
								end)
							elseif bB == "Best Ping" then
								table.sort(bH, function(a, b)
									return a.ping < b.ping
								end)
							elseif bB == "Most Full" then
								table.sort(bH, function(a, b)
									return a.playing > b.playing
								end)
							end
							bn.PublicServers = bH
							return bH
						end
						local function bB()
							if bn.IsFetching then
								return {}
							end
							bn.IsFetching = _T
							local bC = _ts(U.readFlag("CRServerBrowserOrder", "Smallest"))
							local bD = bA(bC)
							bn.IsFetching = _F
							table.clear(bn.ServerLabelToId)
							local bE = {}
							local bF = {}
							for i, bG in _ip(bD) do
								local bH = bG.visited and " [Seen]" or ""
								local bI =
									_sf("%s | %d/%d | %dms%s", bG.id:sub(1, 8), bG.playing, bG.maxPlayers, bG.ping, bH)
								bn.ServerLabelToId[bI] = bG.id
								_tin(bE, bI)
								if i <= 15 then
									_tin(
										bF,
										{
											Job = bG.id:sub(1, 8),
											Players = _sf("%d/%d", bG.playing, bG.maxPlayers),
											Ping = _ts(bG.ping) .. "ms",
											Status = bG.visited and "Visited" or "Fresh",
										}
									)
								end
							end
							if #bE == 0 then
								_tin(bE, "No matching servers")
							end
							local bG = aZ and aZ.Options and aZ.Options.CRServerSelected
							if bG and type(bG.SetValues) == "function" then
								_pc(bG.SetValues, bG, bE)
							end
							if bn.BrowserTable and type(bn.BrowserTable.SetRows) == "function" then
								_pc(bn.BrowserTable.SetRows, bn.BrowserTable, bF)
							end
							return bD
						end
						local function bC(bD)
							if bn.IsHopping then
								return _F, "Already hopping"
							end
							bn.IsHopping = _T
							local bE = _ts(U.readFlag("CRServerBrowserOrder", "Smallest"))
							local bF = bA(bE)
							local bG = U.readFlag("CRServerSmartHop", _T)
							local bH = nil
							for _, bI in _ip(bF) do
								if not bG or not bI.visited then
									bH = bI
									break
								end
							end
							if not bH and #bF > 0 then
								bH = bF[1]
							end
							if not bH then
								bn.IsHopping = _F
								U.notify("Server Hop", "No eligible public servers found", "Warning", 3)
								return _F, "No servers"
							end
							bx(bH.id)
							bn.HopCount += 1
							if type(be.SendWebhook) == "function" then
								be.SendWebhook(
									"ServerHop",
									"Server Hopping",
									_sf(
										"Hopping to `%s` (%d/%d players, %dms) | Reason: %s",
										bH.id,
										bH.playing,
										bH.maxPlayers,
										bH.ping,
										_ts(bD or "Manual")
									),
									3447003
								)
							end
							local ts = U.TeleportService
							local lp = U.LocalPlayer
							if ts and lp then
								local ok = _pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, bH.id, lp)
								bn.IsHopping = _F
								return ok, bH.id
							end
							bn.IsHopping = _F
							return _F, "TeleportService unavailable"
						end
						local function bD(bE)
							local bF, bG = U.parseServerLink(bE)
							if not bG then
								U.notify("Server Join", "Invalid server link or JobId", "Warning", 3)
								return _F
							end
							local ts = U.TeleportService
							local lp = U.LocalPlayer
							if ts and lp then
								bx(bG)
								local ok = _pc(ts.TeleportToPlaceInstance, ts, bF or game.PlaceId, bG, lp)
								if not ok then
									U.notify("Server Join", "Failed to teleport to JobId", "Error", 3)
								end
								return ok
							end
							return _F
						end
						bu()
						bx(game.JobId)
						by()
						if bs then
							U.addDropdown(bs, "CRServerBrowserOrder", {
								Text = "Sort Order",
								Values = { "Smallest", "Best Ping", "Most Full" },
								Default = "Smallest",
								Multi = _F,
								Callback = function(bE)
									a5.CRServerBrowserOrder = type(bE) == "string" and bE or "Smallest"
								end,
							})
							U.addSlider(bs, "CRServerMinPlayers", {
								Text = "Min Players",
								Min = 0,
								Max = 50,
								Default = 0,
								Decimals = 0,
								Callback = function(bE)
									a5.CRServerMinPlayers = _tn(bE) or 0
								end,
							})
							U.addSlider(bs, "CRServerMaxPlayers", {
								Text = "Max Players",
								Min = 1,
								Max = 100,
								Default = 100,
								Decimals = 0,
								Callback = function(bE)
									a5.CRServerMaxPlayers = _tn(bE) or 100
								end,
							})
							U.addToggle(bs, "CRServerExcludeFull", {
								Text = "Exclude Full Servers",
								Default = _T,
								Callback = function(bE)
									a5.CRServerExcludeFull = bE == _T
								end,
							})
							U.addToggle(bs, "CRServerSmartHop", {
								Text = "Avoid Visited Servers (6h Cache)",
								Default = _T,
								Callback = function(bE)
									a5.CRServerSmartHop = bE == _T
								end,
							})
							U.addDropdown(bs, "CRServerSelected", {
								Text = "Public Servers",
								Values = { "Click Refresh Servers" },
								Default = "Click Refresh Servers",
								Multi = _F,
								Callback = function(bE)
									bn.SelectedServerLabel = type(bE) == "string" and bE or nil
								end,
							})
							bs:AddButtonRow({
								Text = "Refresh Servers",
								Callback = function()
									_tks(function()
										local bE = bB()
										U.notify("Server Browser", _sf("Found %d matching server(s)", #bE), "Info", 2.5)
									end)
								end,
							}, {
								Text = "Join Selected",
								Callback = function()
									local id = bn.ServerLabelToId[bn.SelectedServerLabel]
									if not id then
										U.notify("Server Browser", "Refresh and pick a server first", "Warning", 2.5)
										return
									end
									bD(id)
								end,
							})
							bs:AddButtonRow({
								Text = "Smart Server Hop",
								Callback = function()
									_tks(function()
										bC("Smart Hop Button")
									end)
								end,
							}, {
								Text = "Clear Visited Cache",
								Callback = function()
									table.clear(bn.VisitedMap)
									U.safeDeleteFile(bn.VisitedFile)
									U.notify("Server Cache", "Cleared visited server cache", "Info", 2)
								end,
							})
							bn.BrowserTable = U.addDataTable(
								bs,
								"CRServerBrowserTable",
								{
									Text = "Public Server Snapshot",
									Columns = {
										{ Name = "JobId", Key = "Job", Width = 0.28 },
										{ Name = "Players", Key = "Players", Width = 0.24 },
										{ Name = "Ping", Key = "Ping", Width = 0.22 },
										{ Name = "Status", Key = "Status", Width = 0.26 },
									},
									Rows = {},
								}
							)
							bs:AddDivider()
							U.addDropdown(bs, "CRRecentServerSelected", {
								Text = "Recent Servers",
								Values = bz(),
								Default = bz()[1],
								Multi = _F,
								Callback = function(bE)
									bn.SelectedRecentLabel = type(bE) == "string" and bE or nil
								end,
							})
							U.addInput(bs, "CRServerLinkInput", {
								Text = "Server Link / JobId",
								Default = "",
								Placeholder = "Paste roblox.com link or JobId",
								Callback = function(bE)
									a5.CRServerLinkInput = _ts(bE or "")
								end,
							})
							bs:AddButtonRow({
								Text = "Join Link / JobId",
								Callback = function()
									bD(U.readFlag("CRServerLinkInput", ""))
								end,
							}, {
								Text = "Join Recent",
								Callback = function()
									local bE = bn.RecentLabelToEntry[bn.SelectedRecentLabel]
									if not bE or not bE.job then
										U.notify("Recent Servers", "No recent server selected", "Warning", 2.5)
										return
									end
									local ts = U.TeleportService
									local lp = U.LocalPlayer
									if ts and lp then
										_pc(ts.TeleportToPlaceInstance, ts, _tn(bE.place) or game.PlaceId, bE.job, lp)
									end
								end,
							})
							bs:AddButtonRow({
								Text = "Copy JobId",
								Callback = function()
									local ok = U.copyToClipboard(game.JobId)
									U.notify(
										"Server",
										ok and "Copied JobId to clipboard" or "Clipboard unavailable",
										ok and "Success" or "Warning",
										2
									)
								end,
							}, {
								Text = "Copy Join Link",
								Callback = function()
									local bE = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										_tn(game.PlaceId) or 0,
										_ts(game.JobId)
									)
									local ok = U.copyToClipboard(bE)
									U.notify(
										"Server",
										ok and "Copied join link" or "Clipboard unavailable",
										ok and "Success" or "Warning",
										2
									)
								end,
							})
							bn.HopStatusLabel = bs:AddLabel("Hops: 0 | Visited: 1")
						end
						if bt then
							bn.InfoLabel = bt:AddLabel("Players: 0 | Ping: 0ms | Uptime: 0s")
							U.addToggle(bt, "CRServerAutoHopLowPop", {
								Text = "Auto-Hop If Players Exceed Max",
								Description = "Automatically hops when server population rises above threshold",
								Default = _F,
								Callback = function(bE)
									a5.CRServerAutoHopLowPop = bE == _T
								end,
							})
							U.addSlider(bt, "CRServerPopThreshold", {
								Text = "Population Hop Threshold",
								Min = 2,
								Max = 50,
								Default = 20,
								Decimals = 0,
								Callback = function(bE)
									a5.CRServerPopThreshold = _tn(bE) or 20
								end,
							})
						end
						_tin(S.StepHooks, {
							name = "Mod04_ServerInfo_Step",
							fn = function()
								local bE = os.clock()
								if (bE - bn.LastInfoTick) < 2.0 then
									return
								end
								bn.LastInfoTick = bE
								local bF = U.Players and #U.Players:GetPlayers() or 0
								local bG = U.Players and U.Players.MaxPlayers or 0
								if bn.InfoLabel then
									bn.InfoLabel:SetText(
										_sf(
											"Players: %d/%d | Ping: %dms | Age: %s",
											bF,
											bG,
											U.getPingMs(),
											U.formatDuration(bE - bn.JoinedAt, _T)
										)
									)
								end
								if bn.HopStatusLabel then
									local bH = 0
									for _ in _pr(bn.VisitedMap) do
										bH += 1
									end
									bn.HopStatusLabel:SetText(
										_sf(
											"Hops: %d | Visited: %d | Place: %d",
											bn.HopCount,
											bH,
											_tn(game.PlaceId) or 0
										)
									)
								end
								if U.readFlag("CRServerAutoHopLowPop", _F) and not bn.IsHopping then
									local bH = _tn(U.readFlag("CRServerPopThreshold", 20)) or 20
									if bF > bH and (bE - bn.JoinedAt) > 15 then
										_tks(function()
											bC("Population > " .. _ts(bH))
										end)
									end
								end
							end,
						})
						be.FetchPublicServers = bA
						be.HopServer = bC
						be.JoinServerByInput = bD
					end
					do
						local bs = a4 and a4:AddGroupbox("Auto-Rejoin, Anti-AFK+ & Chat Commands", "shield-check")
							or nil
						local function bt()
							local bu = _ts(U.readFlag("CRAntiAfkMethod", "VirtualUser"))
							if bu == "VirtualUser" or bu == "Both" then
								if U.VirtualUser then
									_pc(function()
										U.VirtualUser:CaptureController()
										U.VirtualUser:ClickButton2(_v2(0, 0))
									end)
								end
							end
							if bu == "Jump Nudge" or bu == "Both" then
								local bw = U.getHumanoid()
								if bw then
									_pc(function()
										bw.Jump = _T
									end)
								end
							end
							bo.LastAntiAfk = os.clock()
						end
						local function bu()
							local bw = U.getRoot()
							if not bw then
								return _F, "Character root not loaded"
							end
							local cf = bw.CFrame
							local bx = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								x = cf.Position.X,
								y = cf.Position.Y,
								z = cf.Position.Z,
								savedAt = os.time(),
							}
							local ok = U.safeWriteJson(bo.RejoinSpotFile, bx)
							if ok then
								return _T, _sf("%.1f, %.1f, %.1f", cf.Position.X, cf.Position.Y, cf.Position.Z)
							end
							return _F, "Executor file API unavailable"
						end
						local function bw()
							local bx = U.safeReadJson(bo.RejoinSpotFile)
							if type(bx) ~= "table" then
								return _F, "No saved spot"
							end
							if bx.placeId and _tn(bx.placeId) ~= _tn(game.PlaceId) then
								return _F, "Different PlaceId"
							end
							local by = os.time() - (_tn(bx.savedAt) or 0)
							if by > 1800 then
								U.safeDeleteFile(bo.RejoinSpotFile)
								return _F, "Saved spot expired"
							end
							local bz = U.getRoot()
							if not bz then
								return _F, "Character root not loaded"
							end
							if _tn(bx.x) and _tn(bx.y) and _tn(bx.z) then
								bz.CFrame = _cf(_tn(bx.x), _tn(bx.y) + 2, _tn(bx.z))
								U.safeDeleteFile(bo.RejoinSpotFile)
								return _T, _sf("%.1f, %.1f, %.1f", bx.x, bx.y, bx.z)
							end
							return _F, "Corrupt saved coordinates"
						end
						local function bx()
							if bo.QueueArmed or not U.readFlag("CRQueueOnTeleport", _F) then
								return
							end
							local by = U.resolveExec("queue_on_teleport") or U.resolveExec("queueonteleport")
							if type(by) ~= "function" then
								return
							end
							bo.QueueArmed = _T
							if aZ and type(aZ.SetupQueueOnTeleport) == "function" then
								_pc(function()
									aZ:SetupQueueOnTeleport("-- KatalystHub Clover RPG auto-rejoin queued")
								end)
							end
						end
						local function by(bz)
							if bo.RejoinPending or not U.readFlag("CRAutoRejoin", _F) then
								return
							end
							bo.RejoinPending = _T
							local bA = _tn(U.readFlag("CRAutoRejoinDelay", 3)) or 3
							if U.readFlag("CRSaveRejoinSpot", _F) then
								bu()
							end
							bx()
							if type(be.SendWebhook) == "function" then
								be.SendWebhook(
									"Watchdog",
									"Auto-Rejoin Triggered",
									"Reason: " .. _ts(bz or "Disconnect"),
									16738740
								)
							end
							U.notify(
								"Auto Rejoin",
								_sf("Rejoining in %ds (%s)", _mf(bA), _ts(bz or "Disconnect")),
								"Warning",
								bA
							)
							_tkd(bA, function()
								bo.RejoinPending = _F
								if S.Unloaded then
									return
								end
								local ts = U.TeleportService
								local lp = U.LocalPlayer
								if ts and lp then
									local ok = _pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, game.JobId, lp)
									if not ok then
										_pc(ts.Teleport, ts, game.PlaceId, lp)
									end
								end
							end)
						end
						local function bz(bA)
							if not U.readFlag("CRChatCommands", _F) or type(bA) ~= "string" then
								return
							end
							local bB = U.trim(bA):lower()
							if bB == "!rejoin" then
								if U.readFlag("CRSaveRejoinSpot", _F) then
									bu()
								end
								local ts = U.TeleportService
								if ts and U.LocalPlayer then
									_pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, game.JobId, U.LocalPlayer)
								end
							elseif bB == "!hop" then
								if type(be.HopServer) == "function" then
									_tks(function()
										be.HopServer("Chat !hop")
									end)
								end
							elseif bB == "!esp" then
								local bC = U.readFlag("CRDrawingESP", _F)
								U.setControlValue("CRDrawingESP", not bC)
							elseif bB == "!freecam" then
								local bC = U.readFlag("CRFreecam", _F)
								U.setControlValue("CRFreecam", not bC)
							elseif bB == "!pos" then
								local bC = U.getRoot()
								if bC then
									local p = bC.Position
									U.notify("Position", _sf("%.1f, %.1f, %.1f", p.X, p.Y, p.Z), "Info", 4)
								end
							elseif bB == "!fps" or bB == "!stats" then
								local bC = type(be.GetFPS) == "function" and be.GetFPS() or 0
								U.notify(
									"Clover Stats",
									_sf(
										"FPS:%d | Ping:%dms | Mem:%dMB | Kills:%d",
										bC,
										U.getPingMs(),
										U.getMemoryMb(),
										_tn(a5.KillsCount) or 0
									),
									"Info",
									4
								)
							elseif bB == "!server" then
								local bC = U.Players and #U.Players:GetPlayers() or 0
								U.notify(
									"Server",
									_sf("Players: %d | JobId: %s", bC, _ts(game.JobId):sub(1, 12)),
									"Info",
									4
								)
							end
						end
						if bs then
							U.addToggle(bs, "CRAutoRejoin", {
								Text = "Auto Rejoin on Disconnect",
								Description = "Rejoins automatically on TeleportInitFailed or ErrorPrompt",
								Default = _F,
								Callback = function(bA)
									a5.CRAutoRejoin = bA == _T
									if bA then
										U.notify(
											"Auto Rejoin",
											"Monitoring disconnect and teleport failures",
											"Info",
											2
										)
									end
								end,
							})
							U.addSlider(bs, "CRAutoRejoinDelay", {
								Text = "Auto-Rejoin Delay",
								Min = 1,
								Max = 30,
								Default = 3,
								Decimals = 0,
								Suffix = " s",
								Callback = function(bA)
									a5.CRAutoRejoinDelay = _tn(bA) or 3
									bo.RejoinPending = _F
								end,
							})
							U.addToggle(bs, "CRSaveRejoinSpot", {
								Text = "Save & Restore Position on Rejoin",
								Default = _F,
								Callback = function(bA)
									a5.CRSaveRejoinSpot = bA == _T
									if bA then
										bu()
									end
								end,
							})
							U.addToggle(bs, "CRQueueOnTeleport", {
								Text = "Queue Hub on Teleport",
								Default = _F,
								Callback = function(bA)
									a5.CRQueueOnTeleport = bA == _T
									if
										bA and not (
											U.resolveExec("queue_on_teleport") or U.resolveExec("queueonteleport")
										)
									then
										U.notify(
											"Teleport Queue",
											"queue_on_teleport unavailable on this executor",
											"Warning",
											2.5
										)
									end
								end,
							})
							bs:AddButtonRow({
								Text = "Save Spot Now",
								Callback = function()
									local ok, bA = bu()
									U.notify(
										"Rejoin Spot",
										ok and ("Saved: " .. bA) or bA,
										ok and "Success" or "Warning",
										2.5
									)
								end,
							}, {
								Text = "Restore Spot",
								Callback = function()
									local ok, bA = bw()
									U.notify(
										"Rejoin Spot",
										ok and ("Restored: " .. bA) or bA,
										ok and "Success" or "Warning",
										2.5
									)
								end,
							})
							bs:AddDivider()
							U.addDropdown(bs, "CRAntiAfkMethod", {
								Text = "Anti-AFK Method",
								Values = { "VirtualUser", "Jump Nudge", "Both" },
								Default = "VirtualUser",
								Multi = _F,
								Callback = function(bA)
									a5.CRAntiAfkMethod = type(bA) == "string" and bA or "VirtualUser"
								end,
							})
							U.addSlider(bs, "CRAntiAfkInterval", {
								Text = "AFK Pulse Interval",
								Min = 30,
								Max = 600,
								Default = 120,
								Decimals = 0,
								Suffix = " s",
								Callback = function(bA)
									a5.CRAntiAfkInterval = _tn(bA) or 120
									bo.LastAntiAfk = os.clock()
								end,
							})
							U.addToggle(bs, "CRChatCommands", {
								Text = "Chat Commands (!hop, !rejoin, !esp)",
								Description = "Commands: !hop, !rejoin, !esp, !freecam, !pos, !fps, !server",
								Default = _F,
								Callback = function(bA)
									a5.CRChatCommands = bA == _T
									if bA then
										U.notify(
											"Chat Commands",
											"Armed: !hop !rejoin !esp !freecam !pos !fps",
											"Info",
											3
										)
									end
								end,
							})
							bo.StatusLabel = bs:AddLabel("Protection: Ready")
						end
						if U.TeleportService and U.TeleportService.TeleportInitFailed then
							U.safeConnect(U.TeleportService.TeleportInitFailed, function(_, bA, bB)
								if U.readFlag("CRAutoRejoin", _F) then
									by("TeleportInitFailed: " .. _ts(bA or bB or ""))
								end
							end)
						end
						if U.GuiService and U.GuiService.ErrorMessageChanged then
							U.safeConnect(U.GuiService.ErrorMessageChanged, function(bA)
								if U.readFlag("CRAutoRejoin", _F) and type(bA) == "string" and bA ~= "" then
									by(bA)
								end
							end)
						end
						if U.CoreGui then
							local bA = U.safeFindFirstChild(U.CoreGui, "RobloxPromptGui", _F)
							local bB = bA and U.safeFindFirstChild(bA, "promptOverlay", _F)
							if bB and bB.ChildAdded then
								U.safeConnect(bB.ChildAdded, function(bC)
									if bC and bC.Name == "ErrorPrompt" and U.readFlag("CRAutoRejoin", _F) then
										by("ErrorPrompt")
									end
								end)
							end
						end
						if U.LocalPlayer and U.LocalPlayer.Chatted then
							U.safeConnect(U.LocalPlayer.Chatted, bz)
						end
						task.defer(function()
							if U.readFlag("CRSaveRejoinSpot", _F) then
								local ok, bA = bw()
								if ok then
									U.notify("Rejoin Spot", "Restored saved spot (" .. bA .. ")", "Success", 3)
								end
							end
						end)
						_tin(S.StepHooks, {
							name = "Mod04ProtectionStep",
							fn = function()
								local bA = os.clock()
								if U.readFlag("AntiAfk", _F) then
									local bB = _tn(U.readFlag("CRAntiAfkInterval", 120)) or 120
									if (bA - bo.LastAntiAfk) >= bB then
										bt()
									end
								end
								if bo.StatusLabel then
									local rj = U.readFlag("CRAutoRejoin", _F) and "ON" or "OFF"
									local bB = U.readFlag("AntiAfk", _F) and "ON" or "OFF"
									local bC = U.readFlag("CRChatCommands", _F) and "ON" or "OFF"
									bo.StatusLabel:SetText(_sf("Rejoin:%s | AntiAFK:%s | Cmds:%s", rj, bB, bC))
								end
							end,
						})
						be.SaveRejoinSpot = bu
						be.RestoreRejoinSpot = bw
						be.TriggerAutoRejoin = by
					end
					do
						local bs = a4 and a4:AddGroupbox("Watchdogs & Activity Logs", "activity") or nil
						local function bt(bu, bw)
							local bx = _sf("[%s] %s", _ts(bu), _ts(bw))
							_tin(bq.RecentLogs, 1, bx)
							while #bq.RecentLogs > 25 do
								_trm(bq.RecentLogs)
							end
						end
						local function bu()
							local bw = U.resolveExec("getconnections")
							if type(bw) ~= "function" then
								return 0
							end
							local bx = 0
							local sc = U.ScriptContext
							if sc and sc.Error then
								local ok, by = _pc(bw, sc.Error)
								if ok and type(by) == "table" then
									for _, bz in _ip(by) do
										if bz and type(bz.Disable) == "function" then
											_pc(bz.Disable, bz)
											bx += 1
										end
									end
								end
							end
							return bx
						end
						local function bw(bx)
							if not bx or bq.ChattedConns[bx] then
								return
							end
							if bx.Chatted then
								local by = U.safeConnect(bx.Chatted, function(bz)
									if not U.readFlag("CRChatLogger", _F) or type(bz) ~= "string" then
										return
									end
									bq.ChatLogCount += 1
									local bA = _sf("%s: %s", bx.Name, bz)
									bt("Chat", bA)
									if type(be.SendWebhook) == "function" then
										be.SendWebhook("Chat", "Chat Log", _sf("**%s**: %s", bx.Name, bz), 9807270)
									end
								end)
								if by then
									bq.ChattedConns[bx] = by
								end
							end
						end
						local function bx()
							local by = U.getHumanoid()
							if by and by.StateChanged then
								U.safeConnect(by.StateChanged, function(_, bz)
									if
										U.readFlag("CRWatchdogStuck", _F)
										and bz == Enum.HumanoidStateType.FallingDown
									then
										bt("State", "Character entered FallingDown state")
									end
								end)
							end
							local bz = U.getCharacter()
							if bz then
								local bA = U.safeFindFirstChildOfClass(bz, "Tool")
								if bA and bA.Activated then
									U.safeConnect(bA.Activated, function()
										if U.readFlag("CRWatchdogStuck", _F) then
											bq.LastStuckCheck = os.clock()
										end
									end)
								end
							end
						end
						if U.LogService and U.LogService.MessageOut then
							U.safeConnect(U.LogService.MessageOut, function(by, bz)
								if bz ~= Enum.MessageType.MessageError then
									return
								end
								if type(by) ~= "string" or by:find("zero script stopped", 1, _T) then
									return
								end
								bq.ErrorCount += 1
								bq.LastErrorMsg = by:sub(1, 120)
								if U.readFlag("CRWatchdogErrors", _F) then
									bt("Error", bq.LastErrorMsg)
									if type(be.SendWebhook) == "function" then
										be.SendWebhook(
											"Watchdog",
											"Client Error Detected",
											"```" .. bq.LastErrorMsg .. "```",
											15158332
										)
									end
								end
							end)
						end
						if U.Players then
							for _, by in _ip(U.Players:GetPlayers()) do
								bw(by)
							end
							if U.Players.PlayerAdded then
								U.safeConnect(U.Players.PlayerAdded, function(by)
									bw(by)
									bq.JoinLeaveCount += 1
									if U.readFlag("CRJoinLeaveLogger", _F) and by then
										bt("Join", by.Name .. " joined")
										U.notify("Server Activity", by.Name .. " joined the server", "Info", 2.5)
										if type(be.SendWebhook) == "function" then
											be.SendWebhook(
												"JoinLeave",
												"Player Joined",
												_sf("**%s** (`%d`) joined.", by.Name, _tn(by.UserId) or 0),
												3066993
											)
										end
									end
								end)
							end
							if U.Players.PlayerRemoving then
								U.safeConnect(U.Players.PlayerRemoving, function(by)
									if by and bq.ChattedConns[by] then
										_pc(function()
											bq.ChattedConns[by]:Disconnect()
										end)
										bq.ChattedConns[by] = nil
									end
									bq.JoinLeaveCount += 1
									if U.readFlag("CRJoinLeaveLogger", _F) and by then
										bt("Leave", by.Name .. " left")
										U.notify("Server Activity", by.Name .. " left the server", "Info", 2.5)
									end
								end)
							end
						end
						if U.LocalPlayer and U.LocalPlayer.CharacterAdded then
							U.safeConnect(U.LocalPlayer.CharacterAdded, function()
								task.defer(bx)
							end)
						end
						bx()
						local function by()
							if S.Unloaded then
								return
							end
							local bz = os.clock()
							if U.readFlag("CRWatchdogMemory", _F) and (bz - bq.LastMemWarn) >= 30 then
								local bA = U.getMemoryMb()
								local bB = _tn(U.readFlag("CRWatchdogMemLimit", 2200)) or 2200
								if bA > 0 and bA >= bB then
									bq.LastMemWarn = bz
									bt("Mem", _ts(bA) .. "MB >= " .. _ts(bB) .. "MB")
									U.notify(
										"Memory Watchdog",
										_sf("High memory: %d MB (limit %d MB)", bA, bB),
										"Warning",
										4
									)
									if type(be.SendWebhook) == "function" then
										be.SendWebhook(
											"Watchdog",
											"High Memory Alert",
											_sf("Client memory reached **%d MB** (threshold %d MB).", bA, bB),
											15105570
										)
									end
								end
							end
							if U.readFlag("CRWatchdogFps", _F) and (bz - bq.LastFpsWarn) >= 20 then
								local bA = type(be.GetFPS) == "function" and be.GetFPS() or 60
								local bB = _tn(U.readFlag("CRWatchdogFpsMin", 15)) or 15
								if bA > 0 and bA <= bB and (bz - bn.JoinedAt) > 10 then
									bq.LastFpsWarn = bz
									bt("FPS", _ts(bA) .. " <= " .. _ts(bB))
									U.notify("FPS Watchdog", _sf("Low FPS detected: %d FPS", bA), "Warning", 3)
								end
							end
							if U.readFlag("CRWatchdogPing", _F) and (bz - bq.LastPingWarn) >= 25 then
								local bA = U.getPingMs()
								local bB = _tn(U.readFlag("CRWatchdogPingMax", 450)) or 450
								if bA >= bB then
									bq.LastPingWarn = bz
									bt("Ping", _ts(bA) .. "ms >= " .. _ts(bB) .. "ms")
									U.notify("Ping Watchdog", _sf("High ping spike: %d ms", bA), "Warning", 3)
								end
							end
							if U.readFlag("CRWatchdogStuck", _F) and (bz - bq.LastStuckCheck) >= 8 then
								bq.LastStuckCheck = bz
								local bA = U.getRoot()
								if bA then
									local bB = bA.Position
									local bC = a5.CRMobFarm
										or a5.CRBaelFarm
										or a5.CRBossFarm
										or a5.CRAutoQuest
										or a5.CRAutoMissions
									if bC and bq.LastRootPos then
										local bD = (bB - bq.LastRootPos).Magnitude
										if bD < 1.5 then
											bq.StuckTicks += 1
											if bq.StuckTicks >= 3 then
												bq.StuckTicks = 0
												bt("Stuck", "Nudged idle farming character")
												_pc(function()
													local bE = U.getHumanoid()
													if bE then
														bE.Jump = _T
													end
													local bF, av = _pc(function()
														return bA.AssemblyAngularVelocity
													end)
													if bF and av ~= nil then
														bA.AssemblyAngularVelocity = _V3.zero
													end
												end)
											end
										else
											bq.StuckTicks = 0
										end
									else
										bq.StuckTicks = 0
									end
									bq.LastRootPos = bB
								end
							end
							if bq.StatusLabel then
								bq.StatusLabel:SetText(
									_sf(
										"Errors:%d | Chat:%d | Join/Leave:%d",
										bq.ErrorCount,
										bq.ChatLogCount,
										bq.JoinLeaveCount
									)
								)
							end
						end
						if bs then
							U.addToggle(bs, "CRWatchdogErrors", {
								Text = "Error Log Watchdog",
								Description = "Tracks runtime errors and forwards alerts to webhook",
								Default = _F,
								Callback = function(bz)
									a5.CRWatchdogErrors = bz == _T
								end,
							})
							U.addToggle(bs, "CRWatchdogMemory", {
								Text = "High Memory Watchdog",
								Default = _F,
								Callback = function(bz)
									a5.CRWatchdogMemory = bz == _T
								end,
							})
							U.addSlider(bs, "CRWatchdogMemLimit", {
								Text = "Memory Alert Limit (MB)",
								Min = 600,
								Max = 6000,
								Default = 2200,
								Decimals = 0,
								Suffix = " MB",
								Callback = function(bz)
									a5.CRWatchdogMemLimit = _tn(bz) or 2200
								end,
							})
							U.addToggle(bs, "CRWatchdogFps", {
								Text = "Low FPS Watchdog",
								Default = _F,
								Callback = function(bz)
									a5.CRWatchdogFps = bz == _T
								end,
							})
							U.addSlider(bs, "CRWatchdogFpsMin", {
								Text = "Min FPS Threshold",
								Min = 5,
								Max = 55,
								Default = 15,
								Decimals = 0,
								Callback = function(bz)
									a5.CRWatchdogFpsMin = _tn(bz) or 15
								end,
							})
							U.addToggle(bs, "CRWatchdogPing", {
								Text = "High Ping Watchdog",
								Default = _F,
								Callback = function(bz)
									a5.CRWatchdogPing = bz == _T
								end,
							})
							U.addSlider(bs, "CRWatchdogPingMax", {
								Text = "Max Ping Threshold (ms)",
								Min = 100,
								Max = 2000,
								Default = 450,
								Decimals = 0,
								Suffix = " ms",
								Callback = function(bz)
									a5.CRWatchdogPingMax = _tn(bz) or 450
								end,
							})
							U.addToggle(bs, "CRWatchdogStuck", {
								Text = "Autofarm Stuck Recovery Watchdog",
								Default = _F,
								Callback = function(bz)
									a5.CRWatchdogStuck = bz == _T
									bq.StuckTicks = 0
								end,
							})
							U.addToggle(bs, "CRJoinLeaveLogger", {
								Text = "Player Join / Leave Logger",
								Default = _F,
								Callback = function(bz)
									a5.CRJoinLeaveLogger = bz == _T
								end,
							})
							U.addToggle(bs, "CRChatLogger", {
								Text = "Player Chat Logger",
								Description = "Records server chat and optionally relays to webhook",
								Default = _F,
								Callback = function(bz)
									a5.CRChatLogger = bz == _T
								end,
							})
							bs:AddButtonRow({
								Text = "Suppress Error Hooks",
								Callback = function()
									local n = bu()
									U.notify(
										"Watchdog",
										"Disabled " .. _ts(n) .. " ScriptContext.Error hook(s)",
										"Info",
										2.5
									)
								end,
							}, {
								Text = "Copy Recent Logs",
								Callback = function()
									local bz = #bq.RecentLogs > 0 and _tcc(bq.RecentLogs, "\n") or "No logs recorded"
									local ok = U.copyToClipboard(bz)
									U.notify(
										"Logs",
										ok and "Copied recent watchdog logs" or "No clipboard API",
										ok and "Success" or "Info",
										2.5
									)
								end,
							})
							bq.StatusLabel = bs:AddLabel("Errors:0 | Chat:0 | Join/Leave:0")
						end
						_tin(S.StepHooks, { name = "Mod04_Watchdogs_Step", fn = by })
						U.onCleanup(function()
							for bz, c in _pr(bq.ChattedConns) do
								_pc(function()
									c:Disconnect()
								end)
								bq.ChattedConns[bz] = nil
							end
						end)
						be.DisableErrorLogConnections = bu
						be.GetWatchdogLogs = function()
							return table.clone(bq.RecentLogs)
						end
					end
					do
						local bs = a4 and a4:AddGroupbox("Webhook Alerts & Summaries", "bell") or nil
						local function bt(bu)
							local s = U.trim(_ts(bu or ""))
							if s == "" then
								return _F
							end
							if s:match("^https://[%w%.]*discord%.com/api/webhooks/%d+/.+") then
								return _T
							end
							if s:match("^https://[%w%.]*discordapp%.com/api/webhooks/%d+/.+") then
								return _T
							end
							return _F
						end
						local function bu(bw)
							local bx = U.resolveRequest()
							local by = U.HttpService
							if type(bx) ~= "function" or not by then
								return _F, "Your executor can't send web requests"
							end
							local bz = U.trim(_ts(U.readFlag("CRHookUrl", a5.CRHookUrl or "")))
							if not bt(bz) then
								return _F, "Invalid Discord webhook URL"
							end
							local bA, bB = _pc(by.JSONEncode, by, bw)
							if not bA or type(bB) ~= "string" then
								return _F, "Failed to encode payload"
							end
							local bC, bD = _pc(
								bx,
								{ Url = bz, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bB }
							)
							if not bC then
								return _F, _ts(bD)
							end
							if type(bD) == "table" and bD.StatusCode ~= nil then
								local bE = _tn(bD.StatusCode) or 0
								if bE < 200 or bE >= 300 then
									return _F, "HTTP " .. _ts(bE)
								end
							end
							return _T, "Delivered"
						end
						local function bw()
							if br.Dispatching then
								return
							end
							br.Dispatching = _T
							_tks(function()
								local bx = 25
								local by = 0
								while #br.Queue > 0 and not S.Unloaded and by < bx do
									local bz = _tn(U.readFlag("CRHookCooldown", 5)) or 5
									local bA = (br.LastSentAt + bz) - os.clock()
									if bA > 0 then
										_tkw(_mn(bA, 15))
									end
									if S.Unloaded then
										break
									end
									local bB = _trm(br.Queue, 1)
									if bB then
										local ok, bC = bu(bB)
										br.LastSentAt = os.clock()
										by += 1
										if ok then
											br.SentCount += 1
											if br.StatusLabel then
												br.StatusLabel:SetText("Webhook: Sent #" .. _ts(br.SentCount))
											end
										elseif br.StatusLabel then
											br.StatusLabel:SetText("Webhook Err: " .. _ts(bC))
										end
									end
								end
								br.Dispatching = _F
							end)
						end
						local function bx(by, bz, bA, bB, bC, bD)
							if not bD then
								if not U.readFlag("CRHookEnabled", _F) then
									return _F, "Webhook alerts disabled"
								end
								local bE = U.normalizeSet(U.readFlag("CRHookKinds", a5.CRHookKinds or {}))
								if next(bE) ~= nil and by and not bE[by] then
									return _F, "Event kind filtered"
								end
							end
							local bE = U.trim(_ts(U.readFlag("CRHookMention", "")))
							local bF = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								_tn(game.PlaceId) or 0,
								_ts(game.JobId)
							)
							local bG = U.getCloverPlayerMeta(U.LocalPlayer)
							local bH = {
								{
									name = "Player",
									value = _ts(U.LocalPlayer and U.LocalPlayer.Name or "LocalPlayer"),
									inline = _T,
								},
								{
									name = "Magic / Lv",
									value = _sf("%s | Lv.%s", _ts(bG.magic or "None"), _ts(bG.level or "?")),
									inline = _T,
								},
								{
									name = "Kills / Bael",
									value = _sf("%d / %d", _tn(a5.KillsCount) or 0, _tn(a5.BaelKills) or 0),
									inline = _T,
								},
								{
									name = "Missions / Gathered",
									value = _sf("%d / %d", _tn(a5.MissionsDone) or 0, _tn(a5.GatheredCount) or 0),
									inline = _T,
								},
								{ name = "Join Link", value = "[Join Server](" .. bF .. ")", inline = _F },
							}
							if type(bC) == "table" then
								for _, f in _ip(bC) do
									if type(f) == "table" and f.name and f.value then
										_tin(
											bH,
											{ name = _ts(f.name), value = _ts(f.value), inline = f.inline and _T or _F }
										)
									end
								end
							end
							local bI = {
								username = "Katalyst • Clover RPG",
								content = bE ~= "" and bE or nil,
								embeds = {
									{
										title = "[Clover RPG] " .. _ts(bz or by or "Update"),
										description = _ts(bA or ""),
										color = _tn(bB) or 65280,
										fields = bH,
										footer = { text = "Katalyst | " .. bd },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							if bD then
								local ok, bJ = bu(bI)
								if ok then
									br.LastSentAt = os.clock()
									br.SentCount += 1
									if br.StatusLabel then
										br.StatusLabel:SetText("Webhook: Sent #" .. _ts(br.SentCount))
									end
								end
								return ok, bJ
							end
							if #br.Queue >= 20 then
								_trm(br.Queue, 1)
							end
							_tin(br.Queue, bI)
							bw()
							return _T, "Queued"
						end
						local function by(bz)
							local bA = U.formatDuration(os.clock() - (_tn(a5.StartedAt) or os.clock()), _F)
							local bB = type(be.GetFPS) == "function" and be.GetFPS() or 60
							return bx(
								"Summary",
								"Clover RPG Session Summary",
								_sf(
									"Uptime: **%s** | FPS: **%d** | Ping: **%dms** | Mem: **%dMB**",
									bA,
									bB,
									U.getPingMs(),
									U.getMemoryMb()
								),
								5793266,
								nil,
								bz
							)
						end
						local function bz()
							if S.Unloaded then
								return
							end
							local bA = os.clock()
							local bB = _tn(a5.BaelKills) or 0
							if bB > br.LastBaelKills then
								br.LastBaelKills = bB
								bx("Boss", "Bael Defeated", _sf("Total Bael kills this session: **%d**", bB), 16744272)
							end
							local bC = _tn(a5.MissionsDone) or 0
							if bC > br.LastMissionsDone then
								br.LastMissionsDone = bC
								bx(
									"Mission",
									"Bird Mission Completed",
									_sf("Total missions completed: **%d**", bC),
									3447003
								)
							end
							local bD = U.getCloverPlayerMeta(U.LocalPlayer)
							if bD.magic ~= nil and _ts(bD.magic) ~= "" and _ts(bD.magic) ~= "None" then
								if br.LastMagicSeen ~= nil and _ts(bD.magic) ~= br.LastMagicSeen then
									bx(
										"Grimoire",
										"Grimoire Magic Updated",
										_sf("Rolled / equipped magic: **%s**", _ts(bD.magic)),
										10181046
									)
								end
								br.LastMagicSeen = _ts(bD.magic)
							end
							local bE = _tn(U.readFlag("CRHookReport", a5.CRHookReport or 0)) or 0
							if bE > 0 and (bA - br.LastSummaryAt) >= (bE * 60) then
								br.LastSummaryAt = bA
								by(_T)
							end
						end
						if bs then
							U.addToggle(bs, "CRHookEnabled", {
								Text = "Enable Event Webhooks",
								Description = "Streams selected Clover RPG alerts to your Discord webhook",
								Default = _F,
								Callback = function(bA)
									a5.CRHookEnabled = bA == _T
									if bA and type(U.resolveRequest()) ~= "function" then
										U.notify("Webhook", "Your executor can't send web requests", "Warning", 4)
									end
								end,
							})
							local bA = {
								"Boss",
								"Mission",
								"Grimoire",
								"ServerHop",
								"Watchdog",
								"JoinLeave",
								"Chat",
								"Summary",
							}
							U.addDropdown(bs, "CRHookKinds", {
								Text = "Webhook Event Types",
								Values = bA,
								Default = { Boss = _T, Mission = _T },
								Multi = _T,
								Callback = function(bB)
									if type(bB) == "table" then
										a5.CRHookKinds = bB
									end
								end,
							})
							U.addInput(bs, "CRHookMention", {
								Text = "Mention / Role Ping",
								Default = "",
								Placeholder = "@here or <@123456789>",
								Callback = function(bB)
									a5.CRHookMention = U.trim(bB)
								end,
							})
							U.addSlider(bs, "CRHookCooldown", {
								Text = "Webhook Send Cooldown",
								Min = 2,
								Max = 60,
								Default = 5,
								Decimals = 0,
								Suffix = " s",
								Callback = function(bB)
									a5.CRHookCooldown = _tn(bB) or 5
								end,
							})
							bs:AddButtonRow({
								Text = "Send Summary Now",
								Callback = function()
									local ok, bB = by(_T)
									U.notify(
										"Webhook",
										ok and "Summary sent!" or ("Failed: " .. _ts(bB)),
										ok and "Success" or "Warning",
										3
									)
								end,
							}, {
								Text = "Verify Webhook URL",
								Callback = function()
									local bB = U.readFlag("CRHookUrl", a5.CRHookUrl or "")
									local bC = bt(bB)
									local bD = type(U.resolveRequest()) == "function"
									if not bD then
										U.notify("Webhook", "Your executor can't send web requests", "Warning", 4)
									else
										U.notify(
											"Webhook",
											bC and "Webhook URL format is valid"
												or "Enter a valid Discord webhook URL first",
											bC and "Success" or "Warning",
											3
										)
									end
								end,
							})
							br.StatusLabel = bs:AddLabel("Webhook: Idle")
						end
						_tin(S.StepHooks, { name = "Mod04_Webhooks_Step", fn = bz })
						be.SendWebhook = bx
						be.SendSummaryWebhook = by
						be.IsValidWebhookUrl = bt
						be.ActionIconAsset = "rbxassetid://93912665739148"
					end
					_tin(S.UnloadHooks, function()
						for _, bs in _ip(bf) do
							if bs ~= nil then
								_pc(function()
									if type(bs.Disconnect) == "function" then
										bs:Disconnect()
									elseif type(bs.disconnect) == "function" then
										bs:disconnect()
									end
								end)
							end
						end
						table.clear(bf)
						for _, fn in _ip(bh) do
							_pc(fn)
						end
						table.clear(bh)
					end)
				end
			end)()
			if type(aX) == "function" then
				aX(aW)
			end
		end
		do
			local aX = (function()
				return function(aY)
					local aZ = aY.Library
					local a0 = aY.Window
					local S = aY.S
					local a1 = aY.safeCall
					local a2 = aY.CLEAN_SLUG
					local a3 = aY.RunService
						or (aY.Services and aY.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local a4 = {}
					if a3 then
						_tin(
							a4,
							a3.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a5 in _ip(S.StepHooks or {}) do
									if type(a5) == "function" then
										a1("StepHook_" .. _ts(i), a5, dt)
									elseif type(a5) == "table" and type(a5.fn) == "function" then
										a1(a5.name or ("StepHook_" .. _ts(i)), a5.fn, dt)
									end
								end
							end)
						)
						_tin(
							a4,
							a3.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a5 in _ip(S.RenderHooks or {}) do
									if type(a5) == "function" then
										a1("RenderHook_" .. _ts(i), a5, dt)
									elseif type(a5) == "table" and type(a5.fn) == "function" then
										a1(a5.name or ("RenderHook_" .. _ts(i)), a5.fn, dt)
									end
								end
							end)
						)
					end
					aZ:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(a4) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(a4)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aZ:CreateSettingsTab(a0)
					aZ:TryAutoload("KatalystHub_" .. a2)
				end
			end)()
			if type(aX) == "function" then
				aX(aW)
			end
		end
	end
end
