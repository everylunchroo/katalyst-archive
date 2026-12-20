return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local A = game:GetService("TweenService")
		local B = game:GetService("Lighting")
		local C = game:GetService("UserInputService")
		local D = game:GetService("TeleportService")
		local E = game:GetService("HttpService")
		local F = game:GetService("VirtualUser")
		local G = game:GetService("VirtualInputManager")
		local H = e.LocalPlayer
		local I = CTX.ZeroUI()
		local J = "Wanted_DAWN"
		local K = "KatalystHub/WantedDawn/fishing_spots.json"
		local L = "KatalystHub/WantedDawn_rejoin_spot.json"
		local M = {
			"Flashstep Trainer- Midori",
			"Geppo Trainer- Sir Little Legs",
			"Kick style trainer- Juno",
			"Mysterious Trainer",
			"Rayleigh",
			"Fisherman Subclass NPC Levi",
		}
		local N = {
			"Katana Trainer",
			"Dagger Trainer",
			"Hunter's Axe Trainer",
			"Chain Sword Trainer",
			"Firearm Specialist Trainer",
			"Fists Trainer",
		}
		local O = { "swing", "light", "skill", "uppercut", "aerial", "heavy", "slash" }
		local P = {
			AutoParry = _F,
			ParryTargets = "All",
			ParryLead = 0.08,
			ParryOffset = 22,
			ParryBlock = _F,
			KillAura = _F,
			KillAuraRange = 20,
			KillAuraFace = _T,
			KillAuraGrip = _F,
			InstaKill = _F,
			NoSoruCooldown = _F,
			NoDash = _F,
			NoSlow = _F,
			MobSelect = "Nearest Mob",
			FarmMethod = "Teleport",
			FarmPosition = "Behind",
			FarmDistance = 4,
			FarmHeight = 2,
			FarmTweenSpeed = 120,
			FarmQuestFirst = _F,
			FarmSkipOthers = _T,
			AutoFarmMobs = _F,
			AutoQuest = _F,
			QuestTypes = "Combat",
			ChestFarm = _F,
			ChestRarity = "All",
			HakiFarm = _F,
			AutoHakiQuest = _F,
			AutoHao = _F,
			HakiChoice = "Armament",
			AutoStats = _F,
			StatPick = "Strength",
			AutoFish = _F,
			AutoRod = _F,
			AutoBait = _F,
			AutoSellFish = _F,
			SellEvery = 30,
			FishOpenChests = _F,
			ShopRod = "Basic Rod",
			ShopBait = "Basic Bait",
			FishSpotName = "Default",
			TPIsland = "",
			TPTrainer = "Flashstep Trainer- Midori",
			TPWeaponTrainer = "Katana Trainer",
			SpectatePlayers = "",
			FlingTarget = "",
			Speedhack = _F,
			SpeedhackSpeed = 52,
			Fly = _F,
			FlySpeed = 85,
			InfiniteJump = _F,
			InfiniteJumpHeight = 52,
			JumpFix = _F,
			BunnyHop = _F,
			Noclip = _F,
			ClickTP = _F,
			NoAnims = _F,
			AnimSpeed = _F,
			AnimSpeedSlider = 1.5,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			MobESP = _F,
			MobESPColor = _cr(255, 110, 75),
			NPCESP = _F,
			NPCESPColor = _cr(120, 255, 160),
			ChestESP = _F,
			PoneglyphSpotESP = _F,
			ESPDist = 3500,
			ShowLocalESP = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			FullBright = _F,
			NoFog = _F,
			NoAtmosphere = _F,
			PotatoMode = _F,
			KickNearby = _F,
			KickNearbyDist = 80,
			StaffKick = _F,
			AutoRetreat = _F,
			RetreatHP = 25,
			RetreatSpot = nil,
			AntiVoid = _F,
			AntiFling = _F,
			NoKillbricks = _F,
			AntiAFK = _F,
			TPOnDeath = _F,
			HopTo = "Random",
			HopTimer = _F,
			HopTimerMinutes = 20,
		}
		local Q = {}
		local R = {}
		local T = {}
		local U = {}
		local V = {}
		local W = {}
		local X = {}
		local Y = nil
		local Z = nil
		local aa = nil
		local ab = nil
		local ac = nil
		local ad = 0
		local function ae(af, fn, ...)
			local ok, ag = _pc(fn, ...)
			if not ok and not R[af] then
				R[af] = _T
				warn("[KatalystHub:" .. J .. "] " .. _ts(af) .. ": " .. _ts(ag))
			end
			return ok, ag
		end
		local function af(ag)
			local ah = Q[ag]
			if ah then
				if _tf(ah) == "RBXScriptConnection" or (type(ah) == "table" and type(ah.Disconnect) == "function") then
					_pc(function()
						ah:Disconnect()
					end)
				end
				Q[ag] = nil
			end
		end
		local function ag(ah, ai, fn)
			af(ah)
			P[ah] = _T
			_tks(function()
				while P[ah] and not I.Unloaded do
					ae("Loop:" .. ah, fn)
					_tkw(ai)
				end
			end)
		end
		local function ah()
			return H and H.Character or nil
		end
		local function ai()
			local aj = ah()
			if not aj then
				return nil
			end
			return aj:FindFirstChild("HumanoidRootPart") or aj.PrimaryPart
		end
		local function aj()
			local ak = ah()
			if not ak then
				return nil
			end
			return ak:FindFirstChildOfClass("Humanoid")
		end
		local function ak(al)
			local am = j:FindFirstChild("Remotes")
			if am then
				local an = am:FindFirstChild(al, _T)
				if an then
					return an
				end
			end
			local an = j:FindFirstChild(al, _T)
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
				local ok, ap = ae("Invoke:" .. an, ao.InvokeServer, ao, ...)
				if ok then
					return ap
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
				return ao.PrimaryPart
					or ao:FindFirstChild("HumanoidRootPart")
					or ao:FindFirstChildWhichIsA("BasePart", _T)
			end
			return ao:FindFirstChildWhichIsA("BasePart", _T)
		end
		local function ao()
			if ac then
				_pc(function()
					ac:Cancel()
				end)
				ac = nil
			end
		end
		local function ap(cf, aq)
			local ar = ai()
			if not ar or not cf then
				return _F
			end
			local as = aq or P.FarmMethod
			if as == "Tween" then
				local at = (cf.Position - ar.Position).Magnitude
				local au = _mx(P.FarmTweenSpeed or 120, 10)
				local av = _mc(at / au, 0.05, 8)
				ao()
				ar.AssemblyLinearVelocity = _V3.zero
				ac = A:Create(ar, _tw(av, Enum.EasingStyle.Linear), { CFrame = cf })
				ac:Play()
				return _T
			else
				ar.AssemblyLinearVelocity = _V3.zero
				ar.AssemblyAngularVelocity = _V3.zero
				ar.CFrame = cf
				return _T
			end
		end
		local function aq(ar)
			if _tf(ar) ~= "Instance" or type(fireproximityprompt) ~= "function" then
				return _F
			end
			local as = ar:IsA("ProximityPrompt") and ar or ar:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if not as then
				return _F
			end
			return _pc(fireproximityprompt, as)
		end
		local function ar(as, at)
			if G and type(G.SendKeyEvent) == "function" then
				_pc(function()
					G:SendKeyEvent(_T, as, _F, game)
					if at and at > 0 then
						_tkw(at)
					end
					G:SendKeyEvent(_F, as, _F, game)
				end)
			end
		end
		local function as(at)
			return at:GetAttribute("NpcName") or at:GetAttribute("npcId") or at.Name
		end
		local function at(au)
			local av = au:GetAttribute("QuestOwner")
			if not av or not H then
				return _T
			end
			return _ts(av) == H.Name or _ts(av) == _ts(H.UserId)
		end
		local function au()
			local av = {}
			local aw = workspace:FindFirstChild("Live")
			if not aw then
				return av
			end
			local ax = ah()
			for _, ay in _ip(aw:GetChildren()) do
				if ay:IsA("Model") and ay ~= ax and not e:GetPlayerFromCharacter(ay) then
					local az = ay:FindFirstChildOfClass("Humanoid")
					local aA = an(ay)
					if az and az.Health > 0 and aA then
						if not P.FarmSkipOthers or at(ay) then
							_tin(av, ay)
						end
					end
				end
			end
			return av
		end
		local function av()
			local aw = { "Nearest Mob" }
			local ax = {}
			for _, ay in _ip(au()) do
				local az = as(ay)
				if not ax[az] then
					ax[az] = _T
					_tin(aw, az)
				end
			end
			table.sort(aw, function(a, b)
				if a == "Nearest Mob" then
					return _T
				end
				if b == "Nearest Mob" then
					return _F
				end
				return a < b
			end)
			return aw
		end
		local function aw(ax)
			local ay = an(ax)
			if not ay then
				return nil
			end
			local az = ay.Position
			local aA = P.FarmDistance or 4
			local aB = P.FarmHeight or 2
			local aC = _vn(0, aB, aA)
			if P.FarmPosition == "Above" then
				aC = _vn(0, _ma(aA) + aB, 0)
			elseif P.FarmPosition == "Below" then
				aC = _vn(0, -(_ma(aA) + 2), 0)
			else
				aC = -ay.CFrame.LookVector * aA + _vn(0, aB, 0)
			end
			return _CF.lookAt(az + aC, az)
		end
		local function ax()
			local ay = {}
			local fx = workspace:FindFirstChild("FX")
			local az = fx and fx:FindFirstChild("Chests")
			if not az then
				return ay
			end
			for _, ch in _ip(az:GetChildren()) do
				if not ch:GetAttribute("LootClaimed") and not ch:GetAttribute("DawnChestOpen") then
					local aA = ch:FindFirstChild("Carrier")
					if not aA or not aA.Value or aA.Value == H then
						_tin(ay, ch)
					end
				end
			end
			return ay
		end
		local function ay(az)
			local aA = {
				workspace:FindFirstChild("Interactions"),
				workspace:FindFirstChild("NPCs"),
				workspace:FindFirstChild("Live"),
				workspace,
			}
			for _, aB in _ip(aA) do
				if aB then
					local aC = aB:FindFirstChild(az, _T)
					if aC then
						return aC
					end
					for _, aD in _ip(aB:GetChildren()) do
						if aD.Name:sub(1, #az) == az then
							return aD
						end
					end
				end
			end
			return nil
		end
		local function az(aA)
			local aB = ay(aA)
			if not aB then
				I:Notify({ Title = "NPC", Description = aA .. " not loaded nearby", Time = 3 })
				return _F
			end
			local aC = an(aB)
			if aC then
				ap(_cf(aC.Position + _vn(0, 2, 4), aC.Position), "Teleport")
				_tkw(0.35)
				aq(aB)
				return _T
			end
			return _F
		end
		local function aA()
			local aB = { "Foosha Village" }
			local aC = { ["Foosha Village"] = _T }
			local aD = workspace:FindFirstChild("Islands") or workspace:FindFirstChild("Map")
			if aD then
				for _, aE in _ip(aD:GetChildren()) do
					if not aC[aE.Name] then
						aC[aE.Name] = _T
						_tin(aB, aE.Name)
					end
				end
			end
			table.sort(aB)
			return aB
		end
		local function aB()
			local aC = {}
			for _, aD in _ip(e:GetPlayers()) do
				if aD ~= H then
					_tin(aC, aD.Name)
				end
			end
			table.sort(aC)
			return aC
		end
		local function aC()
			local aD = {}
			for aE in string.gmatch(P.ESPWhitelist or "", "[^,]+") do
				local aF = aE:match("^%s*(.-)%s*$"):lower()
				if #aF > 0 then
					aD[aF] = _T
				end
			end
			return aD
		end
		local function aD(aE)
			local aF = T[aE]
			if aF then
				for _, aG in _ip(aF) do
					_pc(function()
						if aG and aG.Parent then
							aG:Destroy()
						end
					end)
				end
				T[aE] = nil
			end
		end
		local function aE(aF, aG, aH, aI)
			if not aG or not aG.Parent then
				return
			end
			local aJ = an(aG)
			if not aJ then
				return
			end
			T[aF] = T[aF] or {}
			local hl = _iw("Highlight")
			hl.Name = "_ZeroESP_HL"
			hl.FillColor = aI
			hl.OutlineColor = aI
			hl.FillTransparency = 0.72
			hl.OutlineTransparency = 0.15
			hl.Adornee = aG
			hl.Parent = aG
			_tin(T[aF], hl)
			local bb = _iw("BillboardGui")
			bb.Name = "_ZeroESP_BB"
			bb.AlwaysOnTop = _T
			bb.Size = _uo(190, 38)
			bb.StudsOffset = _vn(0, 3.2, 0)
			bb.MaxDistance = P.ESPDist or 3500
			bb.Adornee = aJ
			bb.Parent = aJ
			local aK = _iw("TextLabel")
			aK.Size = _us(1, 1)
			aK.BackgroundTransparency = 1
			aK.Text = aH
			aK.TextColor3 = aI
			aK.TextStrokeTransparency = 0.2
			aK.Font = Enum.Font.GothamBold
			aK.TextSize = 13
			aK.Parent = bb
			_tin(T[aF], bb)
		end
		local function aF()
			aD("Players")
			aD("Mobs")
			aD("NPCs")
			aD("Chests")
			aD("Poneglyphs")
			local aG = ai()
			local wl = aC()
			if P.PlayerESPEnabled then
				local aH, aI = nil, math.huge
				if P.ESPNearestOnly and aG then
					for _, aJ in _ip(e:GetPlayers()) do
						if aJ ~= H and aJ.Character then
							local p = an(aJ.Character)
							if p then
								local d = (p.Position - aG.Position).Magnitude
								if d < aI then
									aI = d
									aH = aJ
								end
							end
						end
					end
				end
				for _, aJ in _ip(e:GetPlayers()) do
					local aK = (aJ ~= H or P.ShowLocalESP)
						and not wl[aJ.Name:lower()]
						and (not P.ESPNearestOnly or aJ == aH or (aJ == H and P.ShowLocalESP))
					if aK and aJ.Character then
						local p = an(aJ.Character)
						if p then
							local aL = aG and _mf((p.Position - aG.Position).Magnitude) or 0
							if aL <= P.ESPDist then
								local aM = aJ.Character:FindFirstChildOfClass("Humanoid")
								local aN = aM and _sf(" [%d/%d]", _mf(aM.Health), _mf(aM.MaxHealth)) or ""
								aE("Players", aJ.Character, _sf("%s%s (%dm)", aJ.DisplayName, aN, aL), P.PlayerESPColor)
							end
						end
					end
				end
			end
			if P.MobESP then
				for _, aH in _ip(au()) do
					local p = an(aH)
					if p then
						local aI = aG and _mf((p.Position - aG.Position).Magnitude) or 0
						if aI <= P.ESPDist then
							local aJ = aH:FindFirstChildOfClass("Humanoid")
							local aK = aJ and _sf(" [%d]", _mf(aJ.Health)) or ""
							aE("Mobs", aH, _sf("%s%s (%dm)", as(aH), aK, aI), P.MobESPColor)
						end
					end
				end
			end
			if P.NPCESP then
				local aH = workspace:FindFirstChild("Interactions")
				if aH then
					for _, aI in _ip(aH:GetChildren()) do
						if aI:IsA("Model") then
							local p = an(aI)
							if p then
								local aJ = aG and _mf((p.Position - aG.Position).Magnitude) or 0
								if aJ <= P.ESPDist then
									aE("NPCs", aI, _sf("%s (%dm)", aI.Name, aJ), P.NPCESPColor)
								end
							end
						end
					end
				end
			end
			if P.ChestESP then
				for _, ch in _ip(ax()) do
					local p = an(ch)
					if p then
						local aH = aG and _mf((p.Position - aG.Position).Magnitude) or 0
						if aH <= P.ESPDist then
							aE("Chests", ch, _sf("%s Chest\n%dm", ch.Name, aH), _cr(255, 215, 70))
						end
					end
				end
			end
			if P.PoneglyphSpotESP then
				local aH = workspace:FindFirstChild("PoneglyphSpawns")
				if aH then
					for _, aI in _ip(aH:GetDescendants()) do
						if aI:IsA("BasePart") then
							local aJ = aG and _mf((aI.Position - aG.Position).Magnitude) or 0
							if aJ <= P.ESPDist then
								aE(
									"Poneglyphs",
									aI,
									_sf("Poneglyph · %s (%dm)", aI.Parent and aI.Parent.Name or aI.Name, aJ),
									_cr(185, 110, 255)
								)
							end
						end
					end
				end
			end
		end
		local function aG()
			for aH, aI in _pr(W) do
				_pc(function()
					aI:Disconnect()
				end)
				W[aH] = nil
			end
		end
		local function aH(aI)
			if not aI or aI == ah() or W[aI] then
				return
			end
			local aJ = aI:FindFirstChildOfClass("Humanoid")
			local aK = aJ and aJ:FindFirstChildOfClass("Animator")
			if not aK then
				return
			end
			W[aI] = aK.AnimationPlayed:Connect(function(aL)
				if not P.AutoParry then
					return
				end
				local aM = e:GetPlayerFromCharacter(aI) ~= nil
				if P.ParryTargets == "Mobs" and aM then
					return
				elseif P.ParryTargets == "Players" and not aM then
					return
				end
				local aN = ai()
				local aO = an(aI)
				if not aN or not aO then
					return
				end
				if (aO.Position - aN.Position).Magnitude > (P.ParryOffset or 22) then
					return
				end
				local aP = aL and aL.Animation and (aL.Animation.Name or ""):lower() or ""
				local aQ = _F
				for _, kw in _ip(O) do
					if aP:find(kw) then
						aQ = _T
						break
					end
				end
				if aQ then
					if P.ParryLead > 0 then
						_tkw(P.ParryLead)
					end
					if P.AutoParry then
						if not al("Parry") then
							ar(Enum.KeyCode.F, 0.08)
						end
					end
				end
			end)
		end
		local function aI()
			for aJ, aK in _pr(U) do
				if aJ and aJ.Parent then
					_pc(function()
						aJ.CanCollide = aK
					end)
				end
			end
			table.clear(U)
		end
		local function aJ()
			for aK, aL in _pr(V) do
				if aK and aK.Parent then
					_pc(function()
						aK.CanTouch = aL
					end)
				end
			end
			table.clear(V)
		end
		local function aK()
			if aa then
				_pc(function()
					B.Brightness = aa.Brightness
					B.ClockTime = aa.ClockTime
					B.FogStart = aa.FogStart
					B.FogEnd = aa.FogEnd
					B.GlobalShadows = aa.GlobalShadows
					B.Ambient = aa.Ambient
				end)
				aa = nil
			end
		end
		local function aL()
			if not aa then
				aa = {
					Brightness = B.Brightness,
					ClockTime = B.ClockTime,
					FogStart = B.FogStart,
					FogEnd = B.FogEnd,
					GlobalShadows = B.GlobalShadows,
					Ambient = B.Ambient,
				}
			end
		end
		local function aM()
			local aN = workspace.CurrentCamera
			local aO = aj()
			if aN and aO then
				aN.CameraSubject = aO
				aN.CameraType = Enum.CameraType.Custom
			end
		end
		local function aN()
			if type(isfile) == "function" and type(readfile) == "function" and isfile(K) then
				local ok, aO = _pc(readfile, K)
				if ok and type(aO) == "string" then
					local aP, aQ = _pc(E.JSONDecode, E, aO)
					if aP and type(aQ) == "table" then
						for aR, aS in _pr(aQ) do
							if type(aS) == "table" then
								X[aR] = _vn(aS[1] or 0, aS[2] or 0, aS[3] or 0)
							end
						end
					end
				end
			end
		end
		local function aO()
			if type(writefile) ~= "function" then
				return
			end
			if type(makefolder) == "function" then
				_pc(makefolder, "KatalystHub")
				_pc(makefolder, "KatalystHub/WantedDawn")
			end
			local aP = {}
			for aQ, aR in _pr(X) do
				aP[aQ] = { aR.X, aR.Y, aR.Z }
			end
			_pc(writefile, K, E:JSONEncode(aP))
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
			local aT, aU = _pc(E.JSONDecode, E, aS)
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
			local aR = P.HopTo == "Smallest" and "Asc" or "Desc"
			local aS = aP(aR)
			if #aS == 0 then
				I:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
				return
			end
			local aT = aS[1]
			if P.HopTo == "Random" then
				aT = aS[math.random(1, #aS)]
			elseif P.HopTo == "Smallest" then
				table.sort(aS, function(a, b)
					return (a.playing or 0) < (b.playing or 0)
				end)
				aT = aS[1]
			elseif P.HopTo == "Fullest" then
				table.sort(aS, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
				aT = aS[1]
			elseif P.HopTo == "Lowest Ping" then
				table.sort(aS, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
				aT = aS[1]
			end
			ae("ServerHop", D.TeleportToPlaceInstance, D, game.PlaceId, aT.id, H)
		end
		aN()
		local aR = {}
		local aS = I:CreateWindow({
			Title = "KATALYST",
			SubTitle = "WANTED: DAWN",
			ConfigFolder = "KatalystHub_" .. J,
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		aS:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Combat: Auto Parry (Animator hook), Kill Aura, Grip Knocked Mobs, No Soru/Dash Cooldown",
				"Farming: Mob Farm, Auto Quest, Dawn Chests, Haki EXP & Rayleigh Trial, Auto Stats",
				"Fishing: Auto Fish, Auto Rod/Bait, Auto Sell at Fish Shop, Saved Fishing Spots",
				"Teleports, Movement (QDFly/QDSpeed), ESP, Safety Alerts & Retreat",
			},
		})
		local aT = aS:AddCategory("Main")
		local aU = aT:AddTab("Combat", "swords")
		aR.CombatTab = aU
		local aV = aT:AddTab("Farming", "axe")
		aR.FarmTab = aV
		local aW = aT:AddTab("Fishing", "anchor")
		aR.FishingTab = aW
		local aX = aT:AddTab("Teleports", "compass")
		aR.TeleportTab = aX
		local aY = aT:AddTab("Movement", "wind")
		aR.MovementTab = aY
		local aZ = aS:AddCategory("Visuals")
		local a0 = aZ:AddTab("ESP & World", "eye")
		aR.ESPTab = a0
		local a1 = aS:AddCategory("Misc")
		local a2 = a1:AddTab("Safety & Server", "shield")
		aR.SafetyTab = a2
		do
			local a3 = aU:AddGroupbox("Auto Parry", "shield")
			a3:AddDropdown("ParryTargets", {
				Text = "Parry Targets",
				Description = "Whose attacks it parries",
				Values = { "All", "Mobs", "Players" },
				Default = "All",
				Callback = function(a4)
					if type(a4) == "string" then
						P.ParryTargets = a4
					end
				end,
			})
			a3:AddSlider("ParryLead", {
				Text = "Parry Lead (s)",
				Default = 0.08,
				Min = 0,
				Max = 0.5,
				Decimals = 2,
				Callback = function(a4)
					P.ParryLead = _tn(a4) or 0.08
				end,
			})
			a3:AddSlider("ParryOffset", {
				Text = "Parry Range",
				Description = "How close an attacker has to be",
				Default = 22,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Callback = function(a4)
					P.ParryOffset = _tn(a4) or 22
				end,
			})
			a3:AddToggle("AutoParry", {
				Text = "Auto Parry",
				Default = _F,
				Callback = function(a4)
					P.AutoParry = a4
					af("ParryLiveAdded")
					aG()
					if a4 then
						local a5 = workspace:FindFirstChild("Live") or workspace
						for _, m in _ip(a5:GetChildren()) do
							if m:IsA("Model") then
								aH(m)
							end
						end
						Q.ParryLiveAdded = a5.ChildAdded:Connect(function(a6)
							_tkw(0.15)
							if P.AutoParry and a6:IsA("Model") then
								aH(a6)
							end
						end)
					end
				end,
			})
			a3:AddToggle("ParryBlock", {
				Text = "Block On Cooldown",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("ParryBlock", 0.15, function()
							if not al("Block", _T) then
								ar(Enum.KeyCode.F, 0.05)
							end
						end)
					else
						P.ParryBlock = _F
						af("ParryBlock")
						al("Block", _F)
					end
				end,
			})
		end
		do
			local a3 = aU:AddGroupbox("Kill Aura & Cooldowns", "sword")
			a3:AddSlider("KillAuraRange", {
				Text = "Kill Aura Range",
				Default = 20,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Callback = function(a4)
					P.KillAuraRange = _tn(a4) or 20
				end,
			})
			a3:AddToggle("KillAuraFace", {
				Text = "Face Target",
				Default = _T,
				Callback = function(a4)
					P.KillAuraFace = a4
				end,
			})
			a3:AddToggle("KillAuraGrip", {
				Text = "Grip Knocked Mobs",
				Default = _F,
				Callback = function(a4)
					P.KillAuraGrip = a4
				end,
			})
			a3:AddToggle("KillAura", {
				Text = "Kill Aura",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("KillAura", 0.15, function()
							local a5 = ai()
							if not a5 then
								return
							end
							for _, a6 in _ip(au()) do
								local a7 = an(a6)
								local a8 = a6:FindFirstChildOfClass("Humanoid")
								if a7 and a8 and (a7.Position - a5.Position).Magnitude <= P.KillAuraRange then
									if P.KillAuraFace then
										a5.CFrame =
											_CF.lookAt(a5.Position, _vn(a7.Position.X, a5.Position.Y, a7.Position.Z))
									end
									if P.InstaKill and a8.Health <= a8.MaxHealth * 0.85 then
										_pc(function()
											a8.Health = 0
										end)
									end
									if P.KillAuraGrip and a6:GetAttribute("Knocked") then
										ar(Enum.KeyCode.B, 0.05)
									else
										if not al("M1") then
											if G and type(G.SendMouseButtonEvent) == "function" then
												_pc(function()
													G:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
													G:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
												end)
											end
										end
									end
									break
								end
							end
						end)
					else
						P.KillAura = _F
						af("KillAura")
					end
				end,
			})
			a3:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Description = "Kills mobs below the HP threshold",
				Default = _F,
				Callback = function(a4)
					P.InstaKill = a4
				end,
			})
			a3:AddToggle("NoSoruCooldown", {
				Text = "No Soru Cooldown",
				Description = "Soru again right away",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("NoSoruCooldown", 0.15, function()
							local a5 = ah()
							if a5 then
								a5:SetAttribute("NoSoruCooldown", _T)
								local cd = a5:FindFirstChild("SoruCooldown") or a5:FindFirstChild("FlashstepCooldown")
								if cd then
									cd:Destroy()
								end
							end
						end)
					else
						P.NoSoruCooldown = _F
						af("NoSoruCooldown")
						local a5 = ah()
						if a5 then
							a5:SetAttribute("NoSoruCooldown", _F)
						end
					end
				end,
			})
			a3:AddToggle("NoDash", {
				Text = "No Dash Cooldown",
				Description = "Dash again right away",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("NoDash", 0.15, function()
							local a5 = ah()
							if a5 then
								a5:SetAttribute("NoDash", _T)
								local cd = a5:FindFirstChild("DashCooldown")
								if cd then
									cd:Destroy()
								end
							end
						end)
					else
						P.NoDash = _F
						af("NoDash")
						local a5 = ah()
						if a5 then
							a5:SetAttribute("NoDash", _F)
						end
					end
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Mob Farm", "skull")
			a3:AddDropdown("MobSelect", {
				Text = "Select Mob",
				Description = "Which mobs to farm (none = all)",
				Values = av(),
				Default = "Nearest Mob",
				Callback = function(a4)
					if type(a4) == "string" then
						P.MobSelect = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					if I.Options.MobSelect and I.Options.MobSelect.SetValues then
						I.Options.MobSelect:SetValues(av())
					end
				end,
			})
			a3:AddDropdown("FarmMethod", {
				Text = "Farm Method",
				Description = "Teleport jumps there, Tween glides",
				Values = { "Teleport", "Tween" },
				Default = "Teleport",
				Callback = function(a4)
					if type(a4) == "string" then
						P.FarmMethod = a4
					end
				end,
			})
			a3:AddDropdown("FarmPosition", {
				Text = "Farm Position",
				Description = "Where you stand on the mob",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(a4)
					if type(a4) == "string" then
						P.FarmPosition = a4
					end
				end,
			})
			a3:AddSlider("FarmDistance", {
				Text = "Distance",
				Default = 4,
				Min = 1,
				Max = 20,
				Decimals = 0,
				Callback = function(a4)
					P.FarmDistance = _tn(a4) or 4
				end,
			})
			a3:AddSlider("FarmHeight", {
				Text = "Height",
				Default = 2,
				Min = -15,
				Max = 25,
				Decimals = 0,
				Callback = function(a4)
					P.FarmHeight = _tn(a4) or 2
				end,
			})
			a3:AddSlider("FarmTweenSpeed", {
				Text = "Tween Speed",
				Default = 120,
				Min = 20,
				Max = 350,
				Decimals = 0,
				Callback = function(a4)
					P.FarmTweenSpeed = _tn(a4) or 120
				end,
			})
			a3:AddToggle("FarmSkipOthers", {
				Text = "Skip Others' Quest Mobs",
				Default = _T,
				Callback = function(a4)
					P.FarmSkipOthers = a4
				end,
			})
			a3:AddToggle("AutoFarmMobs", {
				Text = "Auto Farm Mobs",
				Description = "Kills the mobs you picked nonstop",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoFarmMobs", 0.12, function()
							local a5 = ai()
							if not a5 then
								return
							end
							local a6, a7 = nil, math.huge
							for _, a8 in _ip(au()) do
								if P.MobSelect == "Nearest Mob" or P.MobSelect == "" or as(a8) == P.MobSelect then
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
								local cf = aw(a6)
								if cf then
									ap(cf)
								end
								al("M1")
							end
						end)
					else
						P.AutoFarmMobs = _F
						af("AutoFarmMobs")
						ao()
					end
				end,
			})
			a3:AddButton({
				Text = "Go To Mob",
				Callback = function()
					local a4 = ai()
					if not a4 then
						return
					end
					for _, a5 in _ip(au()) do
						if P.MobSelect == "Nearest Mob" or as(a5) == P.MobSelect then
							local cf = aw(a5)
							if cf then
								ap(cf, "Teleport")
								return
							end
						end
					end
					I:Notify({ Title = "Mob TP", Description = "None of those are loaded nearby", Time = 3 })
				end,
			})
		end
		do
			local a3 = aV:AddGroupbox("Quests, Chests, Haki & Stats", "sparkles")
			a3:AddDropdown("QuestTypes", {
				Text = "Quest Types",
				Values = { "Combat", "Boss", "Fishing", "Delivery" },
				Default = "Combat",
				Callback = function(a4)
					if type(a4) == "string" then
						P.QuestTypes = a4
					end
				end,
			})
			a3:AddToggle("AutoQuest", {
				Text = "Auto Quest",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoQuest", 1.0, function()
							am("QuestBoard", "Sync")
							al("QuestSync")
						end)
					else
						P.AutoQuest = _F
						af("AutoQuest")
					end
				end,
			})
			a3:AddButton({
				Text = "Go To Quest Board",
				Callback = function()
					local a4 = workspace:FindFirstChild("Interactions")
					local a5 = a4 and (a4:FindFirstChild("QuestBoard", _T) or a4:FindFirstChild("QuestBoards", _T))
					local a6 = an(a5)
					if a6 then
						ap(_cf(a6.Position + _vn(0, 2, 5)), "Teleport")
						_tkw(0.35)
						aq(a5)
					else
						I:Notify({ Title = "Quest Board", Description = "No board loaded nearby", Time = 3 })
					end
				end,
			})
			a3:AddButton({
				Text = "Drop Quest",
				Callback = function()
					al("QuestAbandon")
					am("QuestBoard", "Abandon")
				end,
			})
			a3:AddDivider()
			a3:AddToggle("ChestFarm", {
				Text = "Chest Farm",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("ChestFarm", 0.5, function()
							for _, ch in _ip(ax()) do
								if not P.ChestFarm or I.Unloaded then
									break
								end
								local a5 = an(ch)
								if a5 then
									ap(_cf(a5.Position + _vn(0, 3, 2)), "Teleport")
									_tkw(0.25)
									aq(ch)
									_tkw(0.25)
								end
							end
						end)
					else
						P.ChestFarm = _F
						af("ChestFarm")
					end
				end,
			})
			a3:AddButton({
				Text = "Open One Chest",
				Callback = function()
					local a4 = ax()
					if #a4 > 0 then
						local ch = a4[1]
						local a5 = an(ch)
						if a5 then
							ap(_cf(a5.Position + _vn(0, 3, 2)), "Teleport")
							_tkw(0.25)
							aq(ch)
						end
					else
						I:Notify({ Title = "Chests", Description = "No openable chest found", Time = 3 })
					end
				end,
			})
			a3:AddDivider()
			a3:AddDropdown("HakiChoice", {
				Text = "Haki Trial Type",
				Values = { "Armament", "Observation", "Conqueror" },
				Default = "Armament",
				Callback = function(a4)
					if type(a4) == "string" then
						P.HakiChoice = a4
					end
				end,
			})
			a3:AddToggle("HakiFarm", {
				Text = "Farm Haki EXP",
				Description = "Earns Haki EXP and passes Rayleigh's trial",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("HakiFarm", 0.8, function()
							al("StartHakiTrial")
							al("ChooseHakiUpgrade", P.HakiChoice)
						end)
					else
						P.HakiFarm = _F
						af("HakiFarm")
					end
				end,
			})
			a3:AddToggle("AutoHakiQuest", {
				Text = "Auto Haki Quest",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoHakiQuest", 1.5, function()
							al("BeginHakiTrial")
							al("SubmitHakiTrial")
						end)
					else
						P.AutoHakiQuest = _F
						af("AutoHakiQuest")
					end
				end,
			})
			a3:AddDropdown("StatPick", {
				Text = "Stat To Upgrade",
				Values = { "Strength", "ArmStrength", "LegStrength", "Defense", "Sword", "Stamina" },
				Default = "Strength",
				Callback = function(a4)
					if type(a4) == "string" then
						P.StatPick = a4
					end
				end,
			})
			a3:AddToggle("AutoStats", {
				Text = "Auto Stats",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoStats", 1.0, function()
							al("SpendSkillPoints", P.StatPick, 1)
						end)
					else
						P.AutoStats = _F
						af("AutoStats")
					end
				end,
			})
		end
		do
			local a3 = aW:AddGroupbox("Auto Fishing & Shop", "anchor")
			a3:AddToggle("AutoFish", {
				Text = "Auto Fish",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoFish", 0.5, function()
							local a5 = ah()
							local a6 = a5 and a5:FindFirstChildOfClass("Tool")
							if a6 and a6.Name:lower():find("rod") then
								al("FishingRod", "Cast")
								_tkw(0.4)
								al("FishingRod", "Reel")
							end
							if P.AutoSellFish and (os.clock() - ad) >= (P.SellEvery or 30) then
								ad = os.clock()
								am("FishingShop", "sellFish")
							end
						end)
					else
						P.AutoFish = _F
						af("AutoFish")
					end
				end,
			})
			a3:AddToggle("AutoSellFish", {
				Text = "Auto Sell Fish",
				Description = "Sells your catch at the fish shop",
				Default = _F,
				Callback = function(a4)
					P.AutoSellFish = a4
				end,
			})
			a3:AddSlider("SellEvery", {
				Text = "Sell Every (s)",
				Default = 30,
				Min = 5,
				Max = 180,
				Decimals = 0,
				Callback = function(a4)
					P.SellEvery = _tn(a4) or 30
				end,
			})
			a3:AddButton({
				Text = "Sell Fish Now",
				Description = "Sells everything you caught",
				Callback = function()
					local a4 = workspace:FindFirstChild("Fish Shop")
					local a5 = a4 and (a4:GetPivot().Position + _vn(0, 4, 0)) or _vn(14963, 18, 10930)
					ap(_cf(a5), "Teleport")
					_tkw(0.5)
					local a6 = am("FishingShop", "sellFish")
					if type(a6) == "table" and a6.msg then
						I:Notify({ Title = "Fish Shop", Description = _ts(a6.msg), Time = 3 })
					end
				end,
			})
			a3:AddDropdown("ShopRod", {
				Text = "Rod To Buy",
				Values = { "Basic Rod", "Good Rod", "Super Rod", "Golden Rod" },
				Default = "Basic Rod",
				Callback = function(a4)
					if type(a4) == "string" then
						P.ShopRod = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Buy Rod",
				Callback = function()
					am("FishingShop", "buy", P.ShopRod)
				end,
			})
			a3:AddDropdown("ShopBait", {
				Text = "Bait To Buy",
				Description = "Which bait to buy",
				Values = { "Basic Bait", "Worm Bait", "Shrimp Bait", "Golden Bait" },
				Default = "Basic Bait",
				Callback = function(a4)
					if type(a4) == "string" then
						P.ShopBait = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Buy & Activate Bait",
				Callback = function()
					am("FishingShop", "buyBait", P.ShopBait)
					am("FishingShop", "activateBait", P.ShopBait)
				end,
			})
			a3:AddInput("FishSpotName", {
				Text = "Fishing Spot Name",
				Description = "Name for the spot you save",
				Default = "Default",
				Callback = function(a4)
					if type(a4) == "string" and #a4 > 0 then
						P.FishSpotName = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Save Fishing Spot",
				Callback = function()
					local a4 = ai()
					if a4 then
						X[P.FishSpotName] = a4.Position
						aO()
						I:Notify({ Title = "Fishing Spot", Description = "Saved " .. P.FishSpotName, Time = 2 })
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport to Fishing Spot",
				Callback = function()
					local a4 = X[P.FishSpotName]
					if a4 then
						ap(_cf(a4), "Teleport")
					else
						I:Notify({ Title = "Fishing Spot", Description = "No saved spot named " .. P.FishSpotName, Time = 3 })
					end
				end,
			})
		end
		do
			local a3 = aX:AddGroupbox("Islands, Trainers & Shops", "map")
			a3:AddDropdown("TPIsland", {
				Text = "Place Teleport",
				Values = aA(),
				Default = "Foosha Village",
				Callback = function(a4)
					if type(a4) == "string" then
						P.TPIsland = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport To Place",
				Callback = function()
					local a4 = workspace:FindFirstChild("Islands") or workspace:FindFirstChild("Map")
					local a5 = a4 and a4:FindFirstChild(P.TPIsland)
					local a6 = an(a5)
					if a6 then
						ap(_cf(a6.Position + _vn(0, 12, 0)), "Teleport")
					else
						I:Notify({ Title = "Place TP", Description = "Island not loaded in workspace", Time = 3 })
					end
				end,
			})
			a3:AddDropdown("TPTrainer", {
				Text = "Trainers",
				Description = "Styles, Soru, Geppo and subclasses",
				Values = M,
				Default = M[1],
				Callback = function(a4)
					if type(a4) == "string" then
						P.TPTrainer = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Visit Style Trainer",
				Callback = function()
					_tks(function()
						az(P.TPTrainer)
					end)
				end,
			})
			a3:AddDropdown("TPWeaponTrainer", {
				Text = "Weapon Trainers",
				Values = N,
				Default = N[1],
				Callback = function(a4)
					if type(a4) == "string" then
						P.TPWeaponTrainer = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Visit Weapon Trainer",
				Callback = function()
					_tks(function()
						az(P.TPWeaponTrainer)
					end)
				end,
			})
			a3:AddButton({
				Text = "Open Den Den Shop",
				Callback = function()
					_tks(function()
						local a4 = workspace:FindFirstChild("DenDenShops")
						local a5 = a4 and a4:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if a5 then
							local a6 = an(a5.Parent)
							if a6 then
								ap(_cf(a6.Position + _vn(0, 3, 4), a6.Position), "Teleport")
								_tkw(0.45)
							end
							aq(a5)
						else
							I:Notify({ Title = "Den Den Shop", Description = "No Den Den shop loaded", Time = 3 })
						end
					end)
				end,
			})
			a3:AddButton({
				Text = "Buy Soru (300k Beli)",
				Description = "Buys Soru from Midori at 300k Beli",
				Callback = function()
					_tks(function()
						if az("Flashstep Trainer- Midori") then
							_tkw(0.6)
							al("LearnSkill", "Soru")
						end
					end)
				end,
			})
			a3:AddButton({
				Text = "Buy Geppo (300k Beli)",
				Description = "Buys Geppo from Sir Little Legs at 300k Beli",
				Callback = function()
					_tks(function()
						if az("Geppo Trainer- Sir Little Legs") then
							_tkw(0.6)
							al("LearnSkill", "Geppo")
						end
					end)
				end,
			})
		end
		do
			local a3 = aX:AddGroupbox("Players (Spectate & Fling)", "users")
			a3:AddDropdown("SpectatePlayers", {
				Text = "Target Player",
				Values = aB(),
				Default = "",
				Callback = function(a4)
					if type(a4) == "string" then
						P.SpectatePlayers = a4
						P.FlingTarget = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Refresh Players",
				Callback = function()
					if I.Options.SpectatePlayers and I.Options.SpectatePlayers.SetValues then
						I.Options.SpectatePlayers:SetValues(aB())
					end
				end,
			})
			a3:AddButton({
				Text = "Spectate / Stop",
				Callback = function()
					if Q.SpectateCharAdded then
						af("SpectateCharAdded")
						aM()
						return
					end
					local a4 = e:FindFirstChild(P.SpectatePlayers)
					local a5 = a4 and a4.Character and a4.Character:FindFirstChildOfClass("Humanoid")
					local a6 = workspace.CurrentCamera
					if a5 and a6 then
						a6.CameraSubject = a5
						a6.CameraType = Enum.CameraType.Custom
						Q.SpectateCharAdded = a4.CharacterAdded:Connect(function(a7)
							_tkw(0.5)
							local nh = a7:FindFirstChildOfClass("Humanoid")
							if nh and workspace.CurrentCamera then
								workspace.CurrentCamera.CameraSubject = nh
							end
						end)
					else
						I:Notify({ Title = "Spectate", Description = "Target player character not found", Time = 3 })
					end
				end,
			})
			a3:AddButton({
				Text = "Teleport To Player",
				Callback = function()
					local a4 = e:FindFirstChild(P.SpectatePlayers)
					local a5 = a4 and a4.Character and a4.Character:FindFirstChild("HumanoidRootPart")
					if a5 then
						ap(a5.CFrame * _cf(0, 0, 4), "Teleport")
					end
				end,
			})
			a3:AddButton({
				Text = "Fling Player",
				Description = "Teleport to a player and launch them into the sky",
				Callback = function()
					local a4 = e:FindFirstChild(P.FlingTarget)
					local a5 = a4 and a4.Character and a4.Character:FindFirstChild("HumanoidRootPart")
					local a6 = ai()
					if a5 and a6 then
						local a7 = a6.CFrame
						a6.CFrame = a5.CFrame
						a6.AssemblyAngularVelocity = _vn(0, 6000, 0)
						_tkw(0.25)
						a6.AssemblyAngularVelocity = _V3.zero
						a6.CFrame = a7
					end
				end,
			})
		end
		do
			local a3 = aY:AddGroupbox("Speed, Fly & Jump", "zap")
			a3:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(a4)
					P.Speedhack = a4
					_pc(function()
						u:UnbindFromRenderStep("KatalystHub_Dawn_Speed")
					end)
					if a4 then
						u:BindToRenderStep("KatalystHub_Dawn_Speed", Enum.RenderPriority.Input.Value, function(dt)
							local a5 = aj()
							local a6 = ai()
							if a5 and a6 and a5.Health > 0 and a5.MoveDirection.Magnitude > 0 then
								a6.CFrame = a6.CFrame + a5.MoveDirection * (P.SpeedhackSpeed or 52) * dt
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
					P.SpeedhackSpeed = _tn(a4) or 52
				end,
			})
			a3:AddToggle("Fly", {
				Text = "Fly",
				Description = "Fly around the map in any direction",
				Default = _F,
				Callback = function(a4)
					P.Fly = a4
					_pc(function()
						u:UnbindFromRenderStep("KatalystHub_Dawn_Fly")
					end)
					local a5 = aj()
					if a5 then
						a5.PlatformStand = _F
					end
					if a4 then
						local a6 = nil
						u:BindToRenderStep("KatalystHub_Dawn_Fly", Enum.RenderPriority.Input.Value, function(dt)
							local a7 = ai()
							local a8 = workspace.CurrentCamera
							if not a7 or not a8 then
								return
							end
							if not a6 then
								a6 = a7.CFrame
							end
							local a9 = _vn(a8.CFrame.LookVector.X, 0, a8.CFrame.LookVector.Z)
							local a_ = _vn(a8.CFrame.RightVector.X, 0, a8.CFrame.RightVector.Z)
							local ba = _V3.zero
							if C:IsKeyDown(Enum.KeyCode.W) and a9.Magnitude > 0 then
								ba = ba + a9.Unit
							end
							if C:IsKeyDown(Enum.KeyCode.S) and a9.Magnitude > 0 then
								ba = ba - a9.Unit
							end
							if C:IsKeyDown(Enum.KeyCode.D) and a_.Magnitude > 0 then
								ba = ba + a_.Unit
							end
							if C:IsKeyDown(Enum.KeyCode.A) and a_.Magnitude > 0 then
								ba = ba - a_.Unit
							end
							if C:IsKeyDown(Enum.KeyCode.Space) then
								ba = ba + _V3.yAxis
							end
							if C:IsKeyDown(Enum.KeyCode.LeftControl) then
								ba = ba - _V3.yAxis
							end
							if ba.Magnitude > 0 then
								a6 = a6 + ba.Unit * (P.FlySpeed or 85) * dt
							end
							a7.AssemblyLinearVelocity = _V3.zero
							a7.CFrame = _cf(a6.Position) * a8.CFrame.Rotation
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
					P.FlySpeed = _tn(a4) or 85
				end,
			})
			a3:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(a4)
					P.InfiniteJump = a4
					af("InfiniteJump")
					if a4 then
						Q.InfiniteJump = C.InputBegan:Connect(function(a5, a6)
							if a6 or a5.KeyCode ~= Enum.KeyCode.Space then
								return
							end
							local a7 = ai()
							if a7 then
								local v = a7.AssemblyLinearVelocity
								a7.AssemblyLinearVelocity = _vn(v.X, P.InfiniteJumpHeight or 52, v.Z)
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
					P.InfiniteJumpHeight = _tn(a4) or 52
				end,
			})
			a3:AddToggle("JumpFix", {
				Text = "Ignore Jump Lock",
				Description = "Jump even when the game tries to stop you",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("JumpFix", 0.25, function()
							local a5 = aj()
							if not a5 then
								return
							end
							a5:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							a5:SetStateEnabled(Enum.HumanoidStateType.Freefall, _T)
							a5:SetStateEnabled(Enum.HumanoidStateType.Running, _T)
							if a5.JumpPower <= 0 then
								a5.JumpPower = 50
							end
							if a5.JumpHeight <= 0 then
								a5.JumpHeight = 7.2
							end
						end)
					else
						P.JumpFix = _F
						af("JumpFix")
					end
				end,
			})
			a3:AddToggle("BunnyHop", {
				Text = "Bunny Hop",
				Description = "Automatically jump again the instant you touch the ground",
				Default = _F,
				Callback = function(a4)
					P.BunnyHop = a4
					af("BunnyHopLoop")
					if a4 then
						Q.BunnyHopLoop = u.Heartbeat:Connect(function()
							local a5 = aj()
							if a5 and a5.FloorMaterial ~= Enum.Material.Air and a5.MoveDirection.Magnitude > 0 then
								a5.Jump = _T
							end
						end)
					end
				end,
			})
			a3:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Phase through any wall or object",
				Default = _F,
				Callback = function(a4)
					P.Noclip = a4
					af("NoclipLoop")
					if a4 then
						Q.NoclipLoop = u.Stepped:Connect(function()
							local a5 = ah()
							if not a5 then
								return
							end
							for _, a6 in _ip(a5:GetDescendants()) do
								if a6:IsA("BasePart") then
									if U[a6] == nil then
										U[a6] = a6.CanCollide
									end
									a6.CanCollide = _F
								end
							end
						end)
					else
						aI()
					end
				end,
			})
			a3:AddToggle("ClickTP", {
				Text = "Click TP (Ctrl + Click)",
				Default = _F,
				Callback = function(a4)
					P.ClickTP = a4
					af("ClickTPConn")
					if a4 then
						Q.ClickTPConn = C.InputBegan:Connect(function(a5, a6)
							if a6 or a5.UserInputType ~= Enum.UserInputType.MouseButton1 then
								return
							end
							if
								not (C:IsKeyDown(Enum.KeyCode.LeftControl) or C:IsKeyDown(Enum.KeyCode.RightControl))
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
			a3:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "Color players so you can see them through anything",
				Default = _F,
				Callback = function(a4)
					P.PlayerESPEnabled = a4
					if not a4 then
						aD("Players")
					end
					if P.PlayerESPEnabled or P.MobESP or P.NPCESP or P.ChestESP or P.PoneglyphSpotESP then
						if not Q.ESPLoop then
							ag("ESPLoop", 0.75, aF)
						end
					else
						P.ESPLoop = _F
						af("ESPLoop")
					end
				end,
			})
			a3:AddColorPicker("PlayerESPColor", {
				Text = "ESP Color",
				Default = P.PlayerESPColor,
				Callback = function(a4)
					P.PlayerESPColor = a4
				end,
			})
			a3:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(a4)
					P.MobESP = a4
					if not a4 then
						aD("Mobs")
					end
					if P.PlayerESPEnabled or P.MobESP or P.NPCESP or P.ChestESP or P.PoneglyphSpotESP then
						if not Q.ESPLoop then
							ag("ESPLoop", 0.75, aF)
						end
					else
						P.ESPLoop = _F
						af("ESPLoop")
					end
				end,
			})
			a3:AddToggle("NPCESP", {
				Text = "NPC ESP",
				Description = "See NPCs through walls",
				Default = _F,
				Callback = function(a4)
					P.NPCESP = a4
					if not a4 then
						aD("NPCs")
					end
					if P.PlayerESPEnabled or P.MobESP or P.NPCESP or P.ChestESP or P.PoneglyphSpotESP then
						if not Q.ESPLoop then
							ag("ESPLoop", 0.75, aF)
						end
					else
						P.ESPLoop = _F
						af("ESPLoop")
					end
				end,
			})
			a3:AddToggle("ChestESP", {
				Text = "Chest ESP",
				Default = _F,
				Callback = function(a4)
					P.ChestESP = a4
					if not a4 then
						aD("Chests")
					end
					if P.PlayerESPEnabled or P.MobESP or P.NPCESP or P.ChestESP or P.PoneglyphSpotESP then
						if not Q.ESPLoop then
							ag("ESPLoop", 0.75, aF)
						end
					else
						P.ESPLoop = _F
						af("ESPLoop")
					end
				end,
			})
			a3:AddToggle("PoneglyphSpotESP", {
				Text = "Poneglyph Spots",
				Default = _F,
				Callback = function(a4)
					P.PoneglyphSpotESP = a4
					if not a4 then
						aD("Poneglyphs")
					end
					if P.PlayerESPEnabled or P.MobESP or P.NPCESP or P.ChestESP or P.PoneglyphSpotESP then
						if not Q.ESPLoop then
							ag("ESPLoop", 0.75, aF)
						end
					else
						P.ESPLoop = _F
						af("ESPLoop")
					end
				end,
			})
			a3:AddSlider("ESPDist", {
				Text = "Max Distance",
				Description = "How far ESP shows",
				Default = 3500,
				Min = 200,
				Max = 10000,
				Decimals = 0,
				Callback = function(a4)
					P.ESPDist = _tn(a4) or 3500
				end,
			})
			a3:AddToggle("ShowLocalESP", {
				Text = "Show Local Player",
				Default = _F,
				Callback = function(a4)
					P.ShowLocalESP = a4
				end,
			})
			a3:AddToggle("ESPNearestOnly", {
				Text = "ESP Nearest Only",
				Default = _F,
				Callback = function(a4)
					P.ESPNearestOnly = a4
				end,
			})
			a3:AddInput("ESPWhitelist", {
				Text = "ESP Whitelist",
				Placeholder = "name1, name2",
				Default = "",
				Callback = function(a4)
					P.ESPWhitelist = _ts(a4 or "")
				end,
			})
		end
		do
			local a3 = a0:AddGroupbox("World & Lighting", "sun")
			a3:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(a4)
					P.FullBright = a4
					af("FullBrightLoop")
					if a4 then
						aL()
						Q.FullBrightLoop = u.RenderStepped:Connect(function()
							B.Brightness = 2
							B.ClockTime = 14
							B.GlobalShadows = _F
						end)
					elseif not P.NoFog and not P.PotatoMode then
						aK()
					end
				end,
			})
			a3:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(a4)
					P.NoFog = a4
					af("NoFogLoop")
					if a4 then
						aL()
						Q.NoFogLoop = u.RenderStepped:Connect(function()
							B.FogStart = 1e9
							B.FogEnd = 1e9
						end)
					elseif not P.FullBright and not P.PotatoMode then
						aK()
					end
				end,
			})
			a3:AddToggle("PotatoMode", {
				Text = "Potato Mode",
				Default = _F,
				Callback = function(a4)
					P.PotatoMode = a4
					if a4 then
						aL()
						_pc(function()
							B.GlobalShadows = _F
							B.Brightness = 2
							local a5 = workspace:FindFirstChildOfClass("Terrain")
							if a5 then
								a5.WaterWaveSize = 0
								a5.WaterTransparency = 1
							end
						end)
					elseif not P.FullBright and not P.NoFog then
						aK()
					end
				end,
			})
		end
		do
			local a3 = a2:AddGroupbox("Safety & Protection", "shield-alert")
			a3:AddToggle("KickNearby", {
				Text = "Kick Nearby",
				Description = "Automatically leave the server when a player gets too close",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("KickNearby", 0.35, function()
							local a5 = ai()
							if not a5 then
								return
							end
							for _, a6 in _ip(e:GetPlayers()) do
								if a6 ~= H and a6.Character then
									local a7 = an(a6.Character)
									if a7 and (a7.Position - a5.Position).Magnitude <= (P.KickNearbyDist or 80) then
										H:Kick("Player nearby: " .. a6.Name)
										return
									end
								end
							end
						end)
					else
						P.KickNearby = _F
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
					P.KickNearbyDist = _tn(a4) or 80
				end,
			})
			a3:AddToggle("AutoRetreat", {
				Text = "Auto Retreat",
				Description = "Teleport to your retreat point when health gets low",
				Default = _F,
				Callback = function(a4)
					if a4 then
						ag("AutoRetreat", 0.2, function()
							local a5 = aj()
							local a6 = ai()
							if a5 and a6 and a5.MaxHealth > 0 and P.RetreatSpot then
								local a7 = (a5.Health / a5.MaxHealth) * 100
								if a7 > 0 and a7 <= (P.RetreatHP or 25) then
									a6.CFrame = P.RetreatSpot
								end
							end
						end)
					else
						P.AutoRetreat = _F
						af("AutoRetreat")
					end
				end,
			})
			a3:AddSlider("RetreatHP", {
				Text = "Retreat At HP %",
				Description = "Health % you retreat at",
				Default = 25,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Callback = function(a4)
					P.RetreatHP = _tn(a4) or 25
				end,
			})
			a3:AddButton({
				Text = "Set Retreat Position",
				Callback = function()
					local a4 = ai()
					if a4 then
						P.RetreatSpot = a4.CFrame
						I:Notify({
							Title = "Retreat",
							Description = _sf(
								"Retreat set: %.0f, %.0f, %.0f",
								a4.Position.X,
								a4.Position.Y,
								a4.Position.Z
							),
							Time = 3,
						})
					end
				end,
			})
			a3:AddButton({
				Text = "Clear Retreat Position",
				Description = "Forgets your retreat spot",
				Callback = function()
					P.RetreatSpot = nil
					I:Notify({ Title = "Retreat", Description = "Retreat position cleared", Time = 2 })
				end,
			})
			a3:AddToggle("AntiVoid", {
				Text = "Anti Void",
				Default = _F,
				Callback = function(a4)
					P.AntiVoid = a4
					af("AntiVoidLoop")
					if a4 then
						ab = workspace.FallenPartsDestroyHeight
						workspace.FallenPartsDestroyHeight = -1e9
						local a5 = ai()
						if a5 then
							Y = a5.CFrame
						end
						Q.AntiVoidLoop = u.Heartbeat:Connect(function()
							if workspace.FallenPartsDestroyHeight > -100000000 then
								workspace.FallenPartsDestroyHeight = -1e9
							end
							local a6 = ai()
							local a7 = aj()
							if a6 and a7 and a7.Health > 0 then
								if a7.FloorMaterial ~= Enum.Material.Air and a6.Position.Y > -50 then
									Y = a6.CFrame
								elseif a6.Position.Y < -50 and Y then
									a6.AssemblyLinearVelocity = _V3.zero
									a6.CFrame = _cf(Y.Position)
								end
							end
						end)
					elseif ab then
						_pc(function()
							workspace.FallenPartsDestroyHeight = ab
						end)
						ab = nil
					end
				end,
			})
			a3:AddToggle("NoKillbricks", {
				Text = "No Killbricks",
				Description = "Walk over kill parts without dying",
				Default = _F,
				Callback = function(a4)
					P.NoKillbricks = a4
					if a4 then
						for _, a5 in _ip(workspace:GetDescendants()) do
							if a5:IsA("BasePart") then
								local a6 = a5.Name:lower()
								if a6:find("kill") or a6:find("lava") or a6:find("hazard") then
									if V[a5] == nil then
										V[a5] = a5.CanTouch
									end
									a5.CanTouch = _F
								end
							end
						end
					else
						aJ()
					end
				end,
			})
			a3:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Description = "Spawn back where you died instead of the lobby",
				Default = _F,
				Callback = function(a4)
					P.TPOnDeath = a4
					af("TPOnDeathChar")
					af("TPOnDeathDied")
					if a4 then
						local function a5(a6)
							af("TPOnDeathDied")
							local a7 = a6 and a6:WaitForChild("Humanoid", 5)
							if a7 then
								Q.TPOnDeathDied = a7.Died:Connect(function()
									local a8 = a6:FindFirstChild("HumanoidRootPart")
									if a8 then
										Z = a8.CFrame
									end
								end)
							end
							if Z then
								local a8 = a6 and a6:WaitForChild("HumanoidRootPart", 5)
								if a8 then
									_tkw(0.25)
									a8.CFrame = Z
								end
							end
						end
						if ah() then
							_tks(a5, ah())
						end
						Q.TPOnDeathChar = H.CharacterAdded:Connect(a5)
					else
						Z = nil
					end
				end,
			})
			a3:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(a4)
					P.AntiAFK = a4
					af("AntiAFK")
					if a4 and H and H.Idled then
						Q.AntiAFK = H.Idled:Connect(function()
							ae("AntiAFK", function()
								F:CaptureController()
								F:ClickButton2(_v2(0, 0))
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
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(a4)
					if type(a4) == "string" then
						P.HopTo = a4
					end
				end,
			})
			a3:AddButton({
				Text = "Server Hop",
				Description = "Leave and join a new server",
				Callback = function()
					aQ()
				end,
			})
			a3:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoin this same server",
				Callback = function()
					ae("Rejoin", D.TeleportToPlaceInstance, D, game.PlaceId, game.JobId, H)
				end,
			})
			a3:AddButton({
				Text = "Copy Server Link",
				Callback = function()
					local a4 =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						_pc(setclipboard, a4)
						I:Notify({ Title = "Clipboard", Description = "Copied server link", Time = 2 })
					end
				end,
			})
		end
		I:OnUnload(function()
			for k in _pr(P) do
				if type(P[k]) == "boolean" then
					P[k] = _F
				end
			end
			for a3 in _pr(Q) do
				af(a3)
			end
			_pc(function()
				u:UnbindFromRenderStep("KatalystHub_Dawn_Speed")
			end)
			_pc(function()
				u:UnbindFromRenderStep("KatalystHub_Dawn_Fly")
			end)
			ao()
			aG()
			aI()
			aJ()
			aK()
			aM()
			if ab then
				_pc(function()
					workspace.FallenPartsDestroyHeight = ab
				end)
				ab = nil
			end
			aD("Players")
			aD("Mobs")
			aD("NPCs")
			aD("Chests")
			aD("Poneglyphs")
			local a3 = aj()
			if a3 then
				a3.PlatformStand = _F
				a3.WalkSpeed = 16
			end
		end)
		local S =
			{ Unloaded = _F, Connections = Q, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = P }
		local function a3(a4, a5)
			if type(P) == "table" and P[a4] ~= nil then
				return P[a4]
			end
			local a6 = I and I.Flags or {}
			if a6[a4] ~= nil then
				return a6[a4]
			end
			local a7 = I and I.Options and I.Options[a4]
			if type(a7) == "table" and a7.Value ~= nil then
				return a7.Value
			end
			return a5
		end
		local a4 = {
			CLEAN_SLUG = J,
			Library = I,
			Window = aS,
			Tabs = aR,
			S = S,
			safeCall = ae,
			getFlag = a3,
			Players = e,
			ReplicatedStorage = j,
			RunService = u,
			TweenService = A,
			Lighting = B,
			UserInputService = C,
			TeleportService = D,
			HttpService = E,
			VirtualUser = F,
			VirtualInputManager = G,
			LocalPlayer = H,
			FISHING_SPOTS_FILE = K,
			REJOIN_SPOT_FILE = L,
			STYLE_TRAINERS = M,
			WEAPON_TRAINERS = N,
			PARRY_ANIM_KEYWORDS = O,
			State = P,
			Connections = Q,
			WarnedTags = R,
			ESPObjects = T,
			NoclipSaved = U,
			DisabledKillBricks = V,
			AnimTrackConns = W,
			SavedFishingSpots = X,
			LastSafeCFrame = Y,
			LastDeathCFrame = Z,
			OrigLighting = aa,
			OrigFallenHeight = ab,
			ActiveTween = ac,
			LastSellTime = ad,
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
			moveToCFrame = ap,
			firePrompt = aq,
			tapKey = ar,
			getMobKind = as,
			isMyQuestMob = at,
			collectLiveMobs = au,
			getMobNames = av,
			computeSpotCFrame = aw,
			collectChests = ax,
			findNPC = ay,
			visitNPC = az,
			getIslandNames = aA,
			getPlayerNames = aB,
			parseWhitelist = aC,
			clearESPGroup = aD,
			addESPTag = aE,
			refreshAllESP = aF,
			clearAnimTrackWatchers = aG,
			bindParryWatcher = aH,
			restoreNoclip = aI,
			restoreKillBricks = aJ,
			restoreLighting = aK,
			snapshotLighting = aL,
			restoreCameraSubject = aM,
			loadFishingSpots = aN,
			saveFishingSpots = aO,
			fetchPublicServers = aP,
			hopServer = aQ,
			MainCategory = aT,
			CombatTab = aU,
			FarmTab = aV,
			FishingTab = aW,
			TeleportTab = aX,
			MovementTab = aY,
			VisualsCategory = aZ,
			ESPTab = a0,
			MiscCategory = a1,
			SafetyTab = a2,
		}
		do
			local a5 = (function()
				return function(a6)
					assert(type(a6) == "table", "[KatalystHub:Wanted_DAWN:01] ctx table required")
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local S = a6.S or {}
					local a_ = a6.State or S.State or {}
					local ba = a6.Connections or S.Connections or {}
					local bc = a6.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local bd = a6.getFlag
						or function(be, bf)
							if type(a_) == "table" and a_[be] ~= nil then
								return a_[be]
							end
							if a7 and type(a7.Flags) == "table" and a7.Flags[be] ~= nil then
								return a7.Flags[be]
							end
							if a7 and type(a7.Options) == "table" and type(a7.Options[be]) == "table" then
								if a7.Options[be].Value ~= nil then
									return a7.Options[be].Value
								end
							end
							if a7 and type(a7.Toggles) == "table" and type(a7.Toggles[be]) == "table" then
								if a7.Toggles[be].Value ~= nil then
									return a7.Toggles[be].Value
								end
							end
							return bf
						end
					local be = a6.clearConnection
						or function(bf)
							local bg = ba[bf]
							if bg then
								if
									_tf(bg) == "RBXScriptConnection"
									or (type(bg) == "table" and type(bg.Disconnect) == "function")
								then
									_pc(bg.Disconnect, bg)
								end
								ba[bf] = nil
							end
						end
					local bf = a6.CLEAN_SLUG or "Wanted_DAWN"
					local bg = a6.Players or game:GetService("Players")
					local bh = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local bi = a6.RunService or game:GetService("RunService")
					local bj = a6.TweenService or game:GetService("TweenService")
					local bk = a6.Lighting or game:GetService("Lighting")
					local bl = a6.UserInputService or game:GetService("UserInputService")
					local bm = a6.TeleportService or game:GetService("TeleportService")
					local bn = a6.HttpService or game:GetService("HttpService")
					local bo = a6.VirtualUser or game:GetService("VirtualUser")
					local bq = a6.VirtualInputManager
					local br = a6.Workspace or workspace
					local bs = a6.LocalPlayer or (bg and bg.LocalPlayer)
					local bt = a9.CombatTab or a6.CombatTab
					local bu = a9.FarmTab or a6.FarmTab
					local bw = a9.FishingTab or a6.FishingTab
					local bx = a9.TeleportTab or a6.TeleportTab
					local by = a9.MovementTab or a6.MovementTab
					local bz = a9.ESPTab or a6.ESPTab
					local bA = a9.SafetyTab or a6.SafetyTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Combat = S.Combat or {}
					S.Modules = S.Modules or {}
					local bB = a6.RemotesExt or {}
					local bC = a6.HooksExt or {}
					local bD = a6.CombatExt or {}
					local bE = a6.Framework or {}
					a6.RemotesExt = bB
					a6.HooksExt = bC
					a6.Hooks = a6.Hooks or bC
					a6.CombatExt = bD
					a6.Framework = bE
					local bF = {}
					local function bG(bH, bI)
						if not bI then
							return nil
						end
						local bJ = bF[bH]
						if bJ then
							_pc(function()
								bJ:Disconnect()
							end)
						end
						bF[bH] = bI
						_tin(S.TempConnections, bI)
						return bI
					end
					local function bH(bI)
						local bJ = bF[bI]
						if bJ then
							_pc(function()
								bJ:Disconnect()
							end)
							bF[bI] = nil
						end
					end
					local function bI(bJ)
						if not a7 or type(bJ) ~= "string" then
							return _F
						end
						local bK = a7.Options
						local bL = a7.Toggles
						return (not bK or bK[bJ] == nil) and (not bL or bL[bJ] == nil)
					end
					local function bJ(bK, fn)
						if not a7 or type(fn) ~= "function" then
							return _F
						end
						local bL = (type(a7.Toggles) == "table" and a7.Toggles[bK])
							or (type(a7.Options) == "table" and a7.Options[bK])
						if type(bL) ~= "table" then
							return _F
						end
						if type(bL.OnChanged) == "function" then
							_pc(bL.OnChanged, bL, fn)
							return _T
						end
						if type(bL.Callback) == "function" then
							local bM = bL.Callback
							bL.Callback = function(bN, ...)
								local bO = bM(bN, ...)
								bc("FlagChange:" .. _ts(bK), fn, bN)
								return bO
							end
							return _T
						end
						return _F
					end
					local function bK(bL, bM, bN, bO)
						if a7 and type(a7.Notify) == "function" then
							_pc(
								a7.Notify,
								a7,
								{ Title = _ts(bL or "Katalyst"), Description = _ts(bM or ""), Time = _tn(bN) or 3, Type = bO }
							)
						end
					end
					local function bL()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local bM = bE.Exec or {}
					bE.Exec = bM
					local bN = bE.Maid or {}
					bE.Maid = bN
					local bO
					local bP
					local bQ
					local bR
					local bS
					local bT
					local bU
					local bV
					local bW
					do
						local function bX()
							local fn = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(fn) == "function" then
								local ok, bY = _pc(fn)
								if ok and type(bY) == "table" then
									return bY
								end
							end
							return nil
						end
						local bY = bX()
						local function bZ(b0)
							if type(bY) == "table" then
								local gv = _rg(bY, b0)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, b0)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local b0 = {
							"writefile",
							"readfile",
							"isfile",
							"makefolder",
							"isfolder",
							"delfile",
							"listfiles",
							"getcustomasset",
							"loadstring",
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
							"getconnections",
							"getgc",
							"filtergc",
							"getrenv",
							"getsenv",
							"getcallingscript",
							"cloneref",
							"clonereference",
							"gethui",
							"setclipboard",
							"toclipboard",
							"setfpscap",
							"request",
							"http_request",
							"fireproximityprompt",
							"fireclickdetector",
							"firetouchinterest",
							"firesignal",
							"replicatesignal",
							"getthreadidentity",
							"getidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"queue_on_teleport",
							"queueonteleport",
							"identifyexecutor",
							"Drawing",
						}
						for _, b1 in _ip(b0) do
							bM[b1] = bZ(b1)
						end
						if not bM.cloneref and type(bM.clonereference) == "function" then
							bM.cloneref = bM.clonereference
						end
						if not bM.setclipboard and type(bM.toclipboard) == "function" then
							bM.setclipboard = bM.toclipboard
						end
						if not bM.hookfunction and type(bM.replaceclosure) == "function" then
							bM.hookfunction = bM.replaceclosure
						end
						if not bM.request and type(bM.http_request) == "function" then
							bM.request = bM.http_request
						end
						if not bM.request then
							local b1 = bZ("syn")
							if type(b1) == "table" and type(_rg(b1, "request")) == "function" then
								bM.request = _rg(b1, "request")
							end
						end
						if not bM.getthreadidentity and type(bM.getidentity) == "function" then
							bM.getthreadidentity = bM.getidentity
						end
						if not bM.setthreadidentity then
							bM.setthreadidentity = bM.set_thread_identity or bM.setthreadcontext
						end
						if not bM.queue_on_teleport and type(bM.queueonteleport) == "function" then
							bM.queue_on_teleport = bM.queueonteleport
						end
						if not bM.newcclosure then
							bM.newcclosure = function(fn)
								return fn
							end
						end
						if not bM.checkcaller then
							bM.checkcaller = function()
								return _F
							end
						end
						bO = function(b1)
							if _tf(b1) ~= "Instance" then
								return b1
							end
							if type(bM.cloneref) == "function" then
								local ok, b2 = _pc(bM.cloneref, b1)
								if ok and _tf(b2) == "Instance" then
									return b2
								end
							end
							return b1
						end
						bP = function(b1)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, b2 = _pc(game.GetService, game, b1)
							if ok and b2 ~= nil then
								return bO(b2)
							end
							return nil
						end
						bQ = bP("GuiService")
						bR = bP("ScriptContext")
						bS = bP("LogService")
						bT = bP("Stats")
						bU = bP("CoreGui")
						bV = bP("TextChatService")
						bW = bP("CaptureService")
						if not bq then
							bq = bP("VirtualInputManager")
						end
						bM.Resolve = bZ
						bM.GetGenv = bX
						bM.CloneRef = bO
						bM.GetService = bP
						function bM.GetExecutorName()
							if type(bM.identifyexecutor) == "function" then
								local ok, b1 = _pc(bM.identifyexecutor)
								if ok and type(b1) == "string" and #b1 > 0 then
									return b1
								end
							end
							return "Unknown"
						end
						function bM.GetCompatibilityReport()
							local b1 = {
								"writefile",
								"readfile",
								"isfile",
								"makefolder",
								"delfile",
								"listfiles",
								"getcustomasset",
								"loadstring",
								"hookmetamethod",
								"getnamecallmethod",
								"newcclosure",
								"checkcaller",
								"getconnections",
								"cloneref",
								"gethui",
								"setclipboard",
								"setfpscap",
								"request",
							}
							local b2 = 0
							local b3 = {}
							local b4 = _pc(function()
								return game.HttpGet
							end)
							if b4 then
								b2 = b2 + 1
							else
								_tin(b3, "HttpGet")
							end
							for _, b5 in _ip(b1) do
								if type(bM[b5]) == "function" then
									b2 = b2 + 1
								else
									_tin(b3, b5)
								end
							end
							local b5 = #b1 + 1
							local b6 = _mf((b2 / b5) * 100)
							return { executor = bM.GetExecutorName(), supported = b2, total = b5, percent = b6, missing = b3 }
						end
						function bM.SafeIsFolder(b1)
							if type(bM.isfolder) ~= "function" then
								return _F
							end
							local ok, b2 = _pc(bM.isfolder, b1)
							return ok and b2 == _T
						end
						function bM.SafeMakeFolder(b1)
							if type(bM.makefolder) ~= "function" then
								return _F
							end
							if bM.SafeIsFolder(b1) then
								return _T
							end
							local ok = _pc(bM.makefolder, b1)
							return ok
						end
						function bM.SafeIsFile(b1)
							if type(bM.isfile) ~= "function" then
								return _F
							end
							local ok, b2 = _pc(bM.isfile, b1)
							return ok and b2 == _T
						end
						function bM.SafeReadFile(b1)
							if type(bM.readfile) ~= "function" or not bM.SafeIsFile(b1) then
								return nil
							end
							local ok, b2 = _pc(bM.readfile, b1)
							if ok and type(b2) == "string" then
								return b2
							end
							return nil
						end
						function bM.SafeWriteFile(b1, b2)
							if type(bM.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(bM.writefile, b1, _ts(b2))
							return ok
						end
						function bM.SafeDelFile(b1)
							if type(bM.delfile) ~= "function" or not bM.SafeIsFile(b1) then
								return _F
							end
							local ok = _pc(bM.delfile, b1)
							return ok
						end
						function bM.SafeListFiles(b1)
							if type(bM.listfiles) ~= "function" or not bM.SafeIsFolder(b1) then
								return {}
							end
							local ok, b2 = _pc(bM.listfiles, b1)
							if ok and type(b2) == "table" then
								return b2
							end
							return {}
						end
						function bM.SafeHttpRequest(b1)
							if type(bM.request) ~= "function" then
								return _F, "no request function"
							end
							return _pc(bM.request, b1)
						end
						function bM.SafeSetClipboard(b1)
							if type(bM.setclipboard) ~= "function" then
								return _F
							end
							return _pc(bM.setclipboard, _ts(b1 or ""))
						end
						function bM.SafeSetFpsCap(b1)
							if type(bM.setfpscap) ~= "function" then
								return _F
							end
							local b2 = _tn(b1) or 0
							if b2 <= 0 then
								b2 = 9999
							end
							return _pc(bM.setfpscap, b2)
						end
						function bM.SafeFirePrompt(b1)
							if _tf(b1) ~= "Instance" or type(bM.fireproximityprompt) ~= "function" then
								return _F
							end
							local b2 = b1:IsA("ProximityPrompt") and b1
								or b1:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not b2 then
								return _F
							end
							return _pc(bM.fireproximityprompt, b2)
						end
						function bM.SafeFireClick(b1)
							if _tf(b1) ~= "Instance" or type(bM.fireclickdetector) ~= "function" then
								return _F
							end
							local b2 = b1:IsA("ClickDetector") and b1 or b1:FindFirstChildWhichIsA("ClickDetector", _T)
							if not b2 then
								return _F
							end
							return _pc(bM.fireclickdetector, b2)
						end
						function bM.SafeFireTouch(b1, b2)
							if
								_tf(b1) ~= "Instance"
								or _tf(b2) ~= "Instance"
								or type(bM.firetouchinterest) ~= "function"
							then
								return _F
							end
							local b3 = _pc(bM.firetouchinterest, b1, b2, 0)
							local b4 = _pc(bM.firetouchinterest, b1, b2, 1)
							return b3 and b4
						end
						function bM.SafeTapKey(b1, b2)
							if not bq or type(bq.SendKeyEvent) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								bq:SendKeyEvent(_T, b1, _F, game)
								if type(b2) == "number" and b2 > 0 then
									_tkw(b2)
								end
								bq:SendKeyEvent(_F, b1, _F, game)
							end)
							return ok
						end
						function bM.SafeMouseClick(x, y, b1)
							if not bq or type(bq.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							local mx = _tn(x) or 0
							local my = _tn(y) or 0
							local b2 = _tn(b1) or 0
							local ok = _pc(function()
								bq:SendMouseButtonEvent(mx, my, b2, _T, game, 1)
								bq:SendMouseButtonEvent(mx, my, b2, _F, game, 1)
							end)
							return ok
						end
						function bM.GetPingSeconds()
							if bT then
								local b1, b2 = _pc(function()
									return bT:FindFirstChild("Network")
								end)
								if b1 and b2 then
									local b3 = b2:FindFirstChild("ServerStatsItem")
									local b4 = b3 and b3:FindFirstChild("Data Ping")
									if b4 and type(b4.GetValue) == "function" then
										local b5, b6 = _pc(b4.GetValue, b4)
										if b5 and type(b6) == "number" and b6 >= 0 then
											return b6 / 1000
										end
									end
								end
							end
							if bs and type(bs.GetNetworkPing) == "function" then
								local b1, b2 = _pc(bs.GetNetworkPing, bs)
								if b1 and type(b2) == "number" and b2 >= 0 then
									return b2
								end
							end
							return 0.05
						end
					end
					do
						bN.ClassName = "Maid"
						function bN.new()
							return _sm({ _tasks = {} }, bN)
						end
						function bN.isMaid(bX)
							return type(bX) == "table" and bX.ClassName == "Maid"
						end
						function bN:__index(bX)
							if bN[bX] ~= nil then
								return bN[bX]
							end
							return _rg(self, "_tasks")[bX]
						end
						local function bX(bY)
							if bY == nil then
								return
							end
							local t = type(bY)
							if t == "function" then
								_pc(bY)
							elseif t == "thread" then
								_pc(task.cancel, bY)
							elseif _tf(bY) == "RBXScriptConnection" then
								_pc(function()
									if bY.Connected then
										bY:Disconnect()
									end
								end)
							elseif t == "table" then
								if type(bY.Destroy) == "function" then
									_pc(bY.Destroy, bY)
								elseif type(bY.Disconnect) == "function" then
									_pc(bY.Disconnect, bY)
								elseif type(bY.DoCleaning) == "function" then
									_pc(bY.DoCleaning, bY)
								elseif type(bY.Remove) == "function" then
									_pc(bY.Remove, bY)
								end
							elseif _tf(bY) == "Instance" then
								_pc(function()
									bY:Destroy()
								end)
							end
						end
						function bN:__newindex(bY, bZ)
							if bN[bY] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(bY)), 2)
							end
							local b0 = _rg(self, "_tasks")
							local b1 = b0[bY]
							if b1 == bZ then
								return
							end
							b0[bY] = bZ
							if b1 ~= nil then
								bX(b1)
							end
						end
						function bN:GiveTask(bY)
							if not bY then
								return nil
							end
							local bZ = _rg(self, "_tasks")
							local b0 = #bZ + 1
							bZ[b0] = bY
							return b0
						end
						function bN:DoCleaning()
							local bY = _rg(self, "_tasks")
							for bZ, b0 in _pr(bY) do
								if _tf(b0) == "RBXScriptConnection" then
									bY[bZ] = nil
									bX(b0)
								end
							end
							local bZ, b0 = next(bY)
							while b0 ~= nil do
								bY[bZ] = nil
								bX(b0)
								bZ, b0 = next(bY)
							end
						end
						bN.Destroy = bN.DoCleaning
					end
					local bX = bN.new()
					bE.RootMaid = bX
					local bY = bE.ModuleRegistry or {}
					local bZ = bE.LegacyDispatch or {}
					local b0 = bE.RuntimeUtil or {}
					local b1 = bE.ServerBrowser or {}
					local b2 = bE.GraphicsCtrl or {}
					bE.ModuleRegistry = bY
					bE.LegacyDispatch = bZ
					bE.RuntimeUtil = b0
					bE.ServerBrowser = b1
					bE.GraphicsCtrl = b2
					do
						local b3 = newproxy and newproxy(_F) or {}
						local b4 = newproxy and newproxy(_F) or {}
						S.Modules.Registry = S.Modules.Registry or {}
						S.Modules.Loaded = S.Modules.Loaded or {}
						S.Modules.Order = S.Modules.Order or {}
						function bY.Register(b5, b6)
							if type(b5) ~= "string" or type(b6) ~= "function" then
								return _F
							end
							S.Modules.Registry[b5] = b6
							return _T
						end
						function bY.GetThreadIdentity()
							if type(bM.getthreadidentity) == "function" then
								local ok, id = _pc(bM.getthreadidentity)
								if ok and type(id) == "number" then
									return id
								end
							end
							return 8
						end
						function bY.CreateCoreGameGuard()
							local b5 = bY.GetThreadIdentity()
							return {
								identity = b5,
								require = function(b6)
									local b7 = _rg(_G, "require")
									if type(b7) == "function" then
										return b7(b6)
									end
									return nil
								end,
								callback = function(fn)
									if type(fn) ~= "function" then
										return fn
									end
									return function(...)
										local b6 = bY.GetThreadIdentity()
										if type(bM.setthreadidentity) == "function" and b5 then
											_pc(bM.setthreadidentity, b5)
										end
										local b7 = table.pack(_pc(fn, ...))
										if type(bM.setthreadidentity) == "function" and b6 then
											_pc(bM.setthreadidentity, b6)
										end
										if b7[1] then
											return table.unpack(b7, 2, b7.n)
										end
										return nil
									end
								end,
							}
						end
						function bY.Require(b5)
							local b6 = S.Modules.Loaded
							local b7 = b6[b5]
							if b7 ~= nil then
								if b7 == b3 or b7 == b4 then
									return nil
								end
								return b7
							end
							local b8 = S.Modules.Registry[b5]
							if not b8 then
								local b9 = _rg(_G, "require")
								if _tf(b5) == "Instance" and type(b9) == "function" then
									return b9(b5)
								end
								local b_ = type(b5) == "string" and ('"' .. b5 .. '"') or _ts(b5)
								error("Tried to require " .. b_ .. ", but no such module has been registered")
							end
							b6[b5] = b3
							local b9 = b8(bY.Require, b6, S.Modules, S.Modules.Registry)
							b6[b5] = (b9 ~= nil) and b9 or b4
							_tin(S.Modules.Order, b5)
							return b9
						end
						bY.Register("core/guard", function()
							return {
								suppressErrors = function()
									if bC and type(bC.SuppressScriptContextErrors) == "function" then
										return bC.SuppressScriptContextErrors()
									end
									return _F
								end,
							}
						end)
						bY.Register("core/game", function()
							return bY.CreateCoreGameGuard()
						end)
						bY.Register("hub/core", function()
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
						S.LegacyHandlers = S.LegacyHandlers or {}
						function bZ.RegisterAction(b3, fn)
							if type(b3) == "string" and type(fn) == "function" then
								S.LegacyHandlers[b3] = fn
							end
						end
						function bZ.ProcessBatch(b3)
							if type(b3) ~= "table" then
								return 0
							end
							local b4 = 0
							for _, b5 in _ip(b3) do
								if type(b5) == "table" and b5.id ~= nil and not S.LegacyAcks[b5.id] then
									S.LegacyAcks[b5.id] = _T
									local b6 = S.LegacyHandlers[b5.action]
									if type(b6) == "function" then
										local ok, b7 = _pc(b6, b5.args or {})
										if ok then
											b4 = b4 + 1
										else
											warn(
												"[KatalystHub:"
													.. bf
													.. "] LegacyAction "
													.. _ts(b5.action)
													.. ": "
													.. _ts(b7)
											)
										end
									end
								end
							end
							return b4
						end
					end
					do
						local b3 = os.clock()
						local b4 = 0
						local b5 = _F
						local b6 = {}
						local b7 = {}
						function b0.FormatUptime(b8)
							local b9 = _mx(0, _mf(os.clock() - b3))
							local b_ = _mf(b9 / 3600)
							local ca = _mf((b9 % 3600) / 60)
							local cb = b9 % 60
							if b8 then
								if b_ > 0 then
									return _sf("%dh %02dm", b_, ca)
								end
								return _sf("%dm %02ds", ca, cb)
							end
							if b_ > 0 then
								return _sf("%dh %dm up", b_, ca)
							elseif ca > 0 then
								return _sf("%dm up", ca)
							end
							return _sf("%ds up", cb)
						end
						function b0.GetInstancePath(b8)
							if _tf(b8) ~= "Instance" then
								return _ts(b8)
							end
							local b9 = {}
							local b_ = b8
							while b_ and b_ ~= game do
								_tin(b9, 1, b_.Name)
								b_ = b_.Parent
							end
							return _tcc(b9, ".")
						end
						function b0.ResolveWorldPosition(b8)
							local t = _tf(b8)
							if t == "Vector3" then
								return b8
							elseif t == "CFrame" then
								return b8.Position
							elseif t ~= "Instance" then
								return nil
							end
							if b8:IsA("Player") then
								b8 = b8.Character
								if not b8 then
									return nil
								end
							end
							if b8:IsA("BasePart") then
								return b8.Position
							elseif b8:IsA("Model") then
								local pp = b8.PrimaryPart or b8:FindFirstChild("HumanoidRootPart")
								if pp and pp:IsA("BasePart") then
									return pp.Position
								end
								local b9, b_ = _pc(b8.GetPivot, b8)
								if b9 and _tf(b_) == "CFrame" then
									return b_.Position
								end
							elseif b8:IsA("Attachment") then
								return b8.WorldPosition
							end
							local bp = b8:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						function b0.DescribeEntity(b8)
							if not bs then
								return _ts(b8 and b8.Name or "unknown")
							end
							if b8 == bs or (bs.Character and b8 == bs.Character) then
								return "me"
							end
							if _tf(b8) == "Instance" and (b8:IsA("Player") or bg:GetPlayerFromCharacter(b8) ~= nil) then
								return "a player"
							end
							return _tf(b8) == "Instance" and b8.Name or _ts(b8)
						end
						function b0.BuildPlayerDirectoryLines(b8)
							local b9 = {}
							if not bg then
								return b9
							end
							for _, b_ in _ip(bg:GetPlayers()) do
								if b_ ~= b8 then
									if b_.DisplayName ~= b_.Name then
										_tin(b9, b_.DisplayName .. " (@" .. b_.Name .. ")")
									else
										_tin(b9, b_.DisplayName)
									end
								end
							end
							table.sort(b9)
							return b9
						end
						function b0.FormatDropdownValue(b8, b9, b_)
							if type(b8) ~= "table" then
								return b_ or "--"
							end
							if b9 and type(b8.Value) == "table" then
								local ca = {}
								for k, cb in _pr(b8.Value) do
									if cb then
										_tin(ca, _ts(k))
									end
								end
								table.sort(ca)
								if #ca > 0 then
									return _tcc(ca, ", ")
								end
								return b_ or "--"
							end
							if b8.Value ~= nil and b8.Value ~= "" then
								return _ts(b8.Value)
							end
							return b_ or "--"
						end
						function b0.FindGroundBelow(b8, b9)
							if not br or _tf(b8) ~= "Vector3" then
								return nil
							end
							local b_ = _RP.new()
							b_.FilterType = Enum.RaycastFilterType.Exclude
							local ca = {}
							local cb = br:FindFirstChild("Live")
							local cc = br:FindFirstChild("Interactions")
							if cb then
								_tin(ca, cb)
							end
							if cc then
								_tin(ca, cc)
							end
							if bs and bs.Character then
								_tin(ca, bs.Character)
							end
							b_.FilterDescendantsInstances = ca
							return br:Raycast(b8 + _vn(0, 60, 0), _vn(0, -(_tn(b9) or 400), 0), b_)
						end
						function b0.WalkTweenTo(b8, b9, b_)
							if _tf(b8) ~= "CFrame" then
								return _F
							end
							local ca = bs and bs.Character
							local cb = ca and (ca:FindFirstChild("HumanoidRootPart") or ca.PrimaryPart)
							if not cb then
								return _F
							end
							local cc = b8.Position
							if (cc - cb.Position).Magnitude < 1 then
								return _T
							end
							cb.AssemblyLinearVelocity = _V3.zero
							b4 = b4 + 1
							local ce = b4
							b5 = _F
							local cg = "KatalystHub_Dawn_WalkTween_" .. _ts(ce)
							local ci = _cf(cb.Position)
							local cj = _mx(_tn(b9) or (a_.FarmTweenSpeed or 120), 10)
							local ck = _F
							if bq and type(bq.SendKeyEvent) == "function" then
								_pc(function()
									bq:SendKeyEvent(_T, Enum.KeyCode.W, _F, game)
								end)
							end
							local function cm()
								if ck then
									return
								end
								ck = _T
								_pc(function()
									bi:UnbindFromRenderStep(cg)
								end)
								if bq and type(bq.SendKeyEvent) == "function" then
									_pc(function()
										bq:SendKeyEvent(_F, Enum.KeyCode.W, _F, game)
									end)
								end
							end
							bi:BindToRenderStep(cg, Enum.RenderPriority.Input.Value, function(dt)
								if b4 ~= ce or b5 or S.Unloaded then
									cm()
									return
								end
								if type(b_) == "function" and b_() then
									cm()
									return
								end
								local cn = bs and bs.Character
								local co = cn and (cn:FindFirstChild("HumanoidRootPart") or cn.PrimaryPart)
								if not co then
									cm()
									return
								end
								local cp = cc - ci.Position
								if cp.Magnitude <= 1 then
									co.AssemblyLinearVelocity = _V3.zero
									co.CFrame = b8
									cm()
									return
								end
								ci = ci + cp.Unit * _mn(cj * dt, cp.Magnitude)
								local cq = _vn(cp.X, 0, cp.Z)
								if cq.Magnitude > 0.01 then
									ci = _cf(ci.Position, ci.Position + cq.Unit)
								end
								co.AssemblyLinearVelocity = _V3.zero
								co.CFrame = ci
							end)
							while not ck do
								_tkw()
							end
							return _T
						end
						function b0.CancelWalkTween()
							b5 = _T
							b4 = b4 + 1
						end
						function b0.TrackQueuesEmpty(b8)
							if type(b8) ~= "table" then
								return _T
							end
							for _, v in _pr(b8) do
								if type(v) == "table" and next(v) ~= nil then
									return _F
								elseif type(v) == "number" and v ~= 0 then
									return _F
								end
							end
							return _T
						end
						function b2.ApplyPotato(b8)
							if b8 then
								_pc(function()
									local b9 = settings().Rendering
									if b6.quality == nil then
										b6.quality = b9.QualityLevel
									end
									b9.QualityLevel = Enum.QualityLevel.Level01
								end)
								if bk then
									_pc(function()
										if b6.shadows == nil then
											b6.shadows = bk.GlobalShadows
										end
										if b6.brightness == nil then
											b6.brightness = bk.Brightness
										end
										bk.GlobalShadows = _F
										bk.Brightness = 2
									end)
								end
								local b9 = br and br:FindFirstChildOfClass("Terrain")
								if b9 then
									_pc(function()
										if b6.waterWave == nil then
											b6.waterWave = b9.WaterWaveSize
										end
										b9.WaterWaveSize = 0
										b9.WaterTransparency = 1
										b9.Decoration = _F
									end)
								end
								for _, b_ in _ip(game:GetDescendants()) do
									_pc(function()
										if
											b_:IsA("ParticleEmitter")
											or b_:IsA("Trail")
											or b_:IsA("Beam")
											or b_:IsA("Smoke")
											or b_:IsA("Fire")
											or b_:IsA("Sparkles")
										then
											b_.Enabled = _F
										elseif
											b_:IsA("BloomEffect")
											or b_:IsA("BlurEffect")
											or b_:IsA("DepthOfFieldEffect")
											or b_:IsA("SunRaysEffect")
											or b_:IsA("ColorCorrectionEffect")
										then
											b_.Enabled = _F
										elseif b_:IsA("Texture") or b_:IsA("Decal") then
											local p = b_.Parent
											local ca = p
												and (
													p:FindFirstChildOfClass("Humanoid") ~= nil
													or (p.Parent and p.Parent:FindFirstChildOfClass("Humanoid") ~= nil)
												)
											if not ca then
												b_.Transparency = 1
											end
										elseif b_:IsA("MeshPart") then
											local p = b_.Parent
											local ca = p
												and (
													p:FindFirstChildOfClass("Humanoid") ~= nil
													or (p.Parent and p.Parent:FindFirstChildOfClass("Humanoid") ~= nil)
												)
											if not ca then
												b_.RenderFidelity = Enum.RenderFidelity.Performance
											end
										end
									end)
								end
							else
								_pc(function()
									if b6.quality ~= nil then
										settings().Rendering.QualityLevel = b6.quality
									end
								end)
								if bk then
									_pc(function()
										if b6.shadows ~= nil then
											bk.GlobalShadows = b6.shadows
										end
										if b6.brightness ~= nil then
											bk.Brightness = b6.brightness
										end
									end)
								end
								local b9 = br and br:FindFirstChildOfClass("Terrain")
								if b9 then
									_pc(function()
										if b6.waterWave ~= nil then
											b9.WaterWaveSize = b6.waterWave
										end
										b9.WaterTransparency = 0
										b9.Decoration = _T
									end)
								end
								table.clear(b6)
							end
						end
						function b2.StripAtmosphere()
							if not bk then
								return
							end
							for _, b8 in _ip(bk:GetChildren()) do
								_pc(function()
									if b8:IsA("PostEffect") then
										b8.Enabled = _F
									elseif b8:IsA("Atmosphere") then
										b8.Density = 0
										b8.Offset = 0
										b8.Haze = 0
										b8.Glare = 0
									end
								end)
							end
						end
						function b2.ApplyFontOverride(b8, b9)
							if _tf(b8) ~= "Instance" or not b9 then
								return
							end
							for _, b_ in _ip(b8:GetDescendants()) do
								if b_:IsA("TextLabel") or b_:IsA("TextButton") or b_:IsA("TextBox") then
									_pc(function()
										if b7[b_] == nil then
											b7[b_] = b_.Font
										end
										b_.Font = b9
									end)
								end
							end
							bG(
								"FontPatch_" .. b8:GetDebugId(0),
								b8.DescendantAdded:Connect(function(b_)
									task.defer(function()
										if
											b_
											and b_.Parent
											and (b_:IsA("TextLabel") or b_:IsA("TextButton") or b_:IsA("TextBox"))
										then
											_pc(function()
												if b7[b_] == nil then
													b7[b_] = b_.Font
												end
												b_.Font = b9
											end)
										end
									end)
								end)
							)
						end
					end
					do
						local b3 = a6.REJOIN_SPOT_FILE or "KatalystHub/WantedDawn_rejoin_spot.json"
						local b4 = {}
						local b5 = {}
						function b1.FetchServers(b6)
							local b7 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								b6 or "Desc"
							)
							local ok, b8 = _pc(game.HttpGet, game, b7)
							if not ok or type(b8) ~= "string" then
								return {}
							end
							local b9, b_ = _pc(bn.JSONDecode, bn, b8)
							if not b9 or type(b_) ~= "table" or type(b_.data) ~= "table" then
								return {}
							end
							local ca = {}
							table.clear(b5)
							for _, cb in _ip(b_.data) do
								if
									type(cb) == "table"
									and cb.id
									and cb.id ~= game.JobId
									and (cb.playing or 0) < (cb.maxPlayers or 100)
								then
									_tin(ca, cb)
									local cc = _sf(
										"#%d  %d/%d players  %dms",
										#ca,
										cb.playing or 0,
										cb.maxPlayers or 0,
										_mf(cb.ping or 0)
									)
									b5[cc] = cb.id
								end
							end
							b4 = ca
							return ca, b5
						end
						function b1.SaveRejoinSpotAndRejoin()
							local b6 = bs and bs.Character
							local b7 = b6 and b6:FindFirstChild("HumanoidRootPart")
							if b7 then
								bM.SafeMakeFolder("KatalystHub")
								local b8 =
									bn:JSONEncode({ place = game.PlaceId, at = os.time(), cf = {
										b7.CFrame:GetComponents(),
									} })
								bM.SafeWriteFile(b3, b8)
							end
							bK("Server", "Rejoining same spot...", 3)
							if bm and bs then
								_pc(bm.TeleportToPlaceInstance, bm, game.PlaceId, game.JobId, bs)
							end
						end
						function b1.CheckRestoreRejoinSpot()
							local b6 = bM.SafeReadFile(b3)
							if not b6 then
								return _F
							end
							local ok, b7 = _pc(bn.JSONDecode, bn, b6)
							bM.SafeDelFile(b3)
							if not ok or type(b7) ~= "table" then
								return _F
							end
							if b7.place ~= game.PlaceId or (os.time() - (_tn(b7.at) or 0)) > 300 then
								return _F
							end
							if type(b7.cf) ~= "table" or #b7.cf < 12 then
								return _F
							end
							local b8 = _cf(table.unpack(b7.cf, 1, 12))
							_tks(function()
								local b9 = bs and (bs.Character or bs.CharacterAdded:Wait())
								local b_ = b9 and b9:WaitForChild("HumanoidRootPart", 8)
								if b_ then
									_tkw(0.35)
									b_.AssemblyLinearVelocity = _V3.zero
									b_.CFrame = b8
									bK("Server", "Restored previous spot", 3)
								end
							end)
							return _T
						end
						function b1.GetCached()
							return b4, b5
						end
						_tks(b1.CheckRestoreRejoinSpot)
					end
					do
						S.Remotes.Cache = S.Remotes.Cache or {}
						S.Remotes.Discovered = S.Remotes.Discovered or {}
						S.Remotes.History = S.Remotes.History or {}
						S.Remotes.LastSent = S.Remotes.LastSent or {}
						S.Remotes.Cooldowns = S.Remotes.Cooldowns or {}
						S.Remotes.LogEnabled = S.Remotes.LogEnabled or _F
						local b3 = {
							M1 = {
								path = "ReplicatedStorage.Remotes.M1",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.04,
								description = "Primary melee or weapon M1 swing/fire",
							},
							Parry = {
								path = "ReplicatedStorage.Remotes.Parry",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.03,
								description = "Triggers parry window on incoming melee/skill hit",
							},
							Block = {
								path = "ReplicatedStorage.Remotes.Block",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.04,
								description = "Toggles guard/block state (boolean)",
							},
							WeaponHits = {
								path = "ReplicatedStorage.Remotes.WeaponHits",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.03,
								description = "Reports weapon hit targets / raycast confirmations",
							},
							CombatWeapon = {
								path = "ReplicatedStorage.Remotes.CombatWeapon",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.05,
								description = "Equips or invokes active combat weapon state",
							},
							Soru = {
								path = "ReplicatedStorage.Remotes.Soru",
								kind = "RemoteEvent",
								category = "Movement",
								cooldown = 0.05,
								description = "Executes Flashstep / Soru dash",
							},
							LearnSkill = {
								path = "ReplicatedStorage.Remotes.LearnSkill",
								kind = "RemoteEvent",
								category = "Progression",
								cooldown = 0.25,
								description = "Purchases Soru / Geppo / trainer skills",
							},
							StartHakiTrial = {
								path = "ReplicatedStorage.Remotes.StartHakiTrial",
								kind = "RemoteEvent",
								category = "Haki",
								cooldown = 0.40,
								description = "Starts Rayleigh Haki trial",
							},
							BeginHakiTrial = {
								path = "ReplicatedStorage.Remotes.BeginHakiTrial",
								kind = "RemoteEvent",
								category = "Haki",
								cooldown = 0.40,
								description = "Begins active Haki trial encounter",
							},
							SubmitHakiTrial = {
								path = "ReplicatedStorage.Remotes.SubmitHakiTrial",
								kind = "RemoteEvent",
								category = "Haki",
								cooldown = 0.40,
								description = "Submits completed Haki trial quest",
							},
							ChooseHakiUpgrade = {
								path = "ReplicatedStorage.Remotes.ChooseHakiUpgrade",
								kind = "RemoteEvent",
								category = "Haki",
								cooldown = 0.40,
								description = "Selects Armament / Observation / Conqueror upgrade",
							},
							HakiNotify = {
								path = "ReplicatedStorage.Remotes.HakiNotify",
								kind = "RemoteEvent",
								category = "Haki",
								cooldown = 0.0,
								description = "Server-to-client Haki progress & trial notification channel",
							},
							GetHakiProgress = {
								path = "ReplicatedStorage.Remotes.GetHakiProgress",
								kind = "RemoteFunction",
								category = "Haki",
								cooldown = 0.25,
								description = "Queries Haki EXP and trial status",
							},
							SpendSkillPoints = {
								path = "ReplicatedStorage.Remotes.SpendSkillPoints",
								kind = "RemoteEvent",
								category = "Progression",
								cooldown = 0.10,
								description = "Allocates skill points into chosen stat",
							},
							QuestBoard = {
								path = "ReplicatedStorage.Remotes.QuestBoard",
								kind = "RemoteFunction",
								category = "Quests",
								cooldown = 0.30,
								description = "Syncs or abandons board quests",
							},
							QuestSync = {
								path = "ReplicatedStorage.Remotes.QuestSync",
								kind = "RemoteEvent",
								category = "Quests",
								cooldown = 0.30,
								description = "Synchronizes quest tracker state",
							},
							QuestAbandon = {
								path = "ReplicatedStorage.Remotes.QuestAbandon",
								kind = "RemoteEvent",
								category = "Quests",
								cooldown = 0.30,
								description = "Abandons current quest",
							},
							FishingRod = {
								path = "ReplicatedStorage.Remotes.FishingRod",
								kind = "RemoteEvent",
								category = "Fishing",
								cooldown = 0.15,
								description = "Cast / Reel / Catch fishing rod action",
							},
							FishingShop = {
								path = "ReplicatedStorage.Remotes.FishingShop",
								kind = "RemoteFunction",
								category = "Fishing",
								cooldown = 0.25,
								description = "sellFish / buy / buyBait / activateBait",
							},
						}
						local function b4(b5)
							return _tf(b5) == "Instance"
								and (
									b5:IsA("RemoteEvent")
									or b5:IsA("RemoteFunction")
									or b5:IsA("UnreliableRemoteEvent")
								)
						end
						local function b5(b6, b7, b8, ...)
							local b9 = bL()
							S.Remotes.LastSent[b7] = b9
							if not S.Remotes.LogEnabled then
								return
							end
							_tin(
								S.Remotes.History,
								{
									time = b9,
									direction = b6,
									name = _ts(b7),
									fullName = (_tf(b8) == "Instance" and b8:GetFullName()) or "unresolved",
									argCount = _sl("#", ...),
								}
							)
							if #S.Remotes.History > 200 then
								_trm(S.Remotes.History, 1)
							end
						end
						function bB.GetSignatures()
							return b3
						end
						function bB.GetSignature(b6)
							return b3[b6]
						end
						function bB.GetRemotesFolder()
							if not bh then
								return nil
							end
							return bh:FindFirstChild("Remotes") or bh
						end
						function bB.ScanRemotes()
							table.clear(S.Remotes.Discovered)
							if not bh then
								return S.Remotes.Discovered
							end
							local b6 = bh:FindFirstChild("Remotes")
							if b6 then
								for _, b7 in _ip(b6:GetDescendants()) do
									if b4(b7) then
										S.Remotes.Discovered[b7.Name] = b7
										S.Remotes.Cache[b7.Name] = b7
									end
								end
							end
							for _, b7 in _ip(bh:GetDescendants()) do
								if b4(b7) and not S.Remotes.Discovered[b7.Name] then
									S.Remotes.Discovered[b7.Name] = b7
									S.Remotes.Cache[b7.Name] = b7
								end
							end
							local b7 = bs and bs.Character
							if b7 then
								for _, b8 in _ip(b7:GetDescendants()) do
									if b4(b8) and not S.Remotes.Discovered[b8.Name] then
										S.Remotes.Discovered[b8.Name] = b8
									end
								end
							end
							return S.Remotes.Discovered
						end
						function bB.ResolveRemote(b6)
							if type(b6) ~= "string" or #b6 == 0 then
								return nil
							end
							local b7 = S.Remotes.Cache[b6]
							if b7 and b7.Parent then
								return b7
							end
							if bh then
								local b8 = bh:FindFirstChild("Remotes")
								if b8 then
									local b9 = b8:FindFirstChild(b6, _T)
									if b4(b9) then
										S.Remotes.Cache[b6] = b9
										return b9
									end
								end
								local b9 = bh:FindFirstChild(b6, _T)
								if b4(b9) then
									S.Remotes.Cache[b6] = b9
									return b9
								end
							end
							local b8 = bs and bs.Character
							if b8 then
								local b9 = b8:FindFirstChild(b6, _T)
								if b4(b9) then
									S.Remotes.Cache[b6] = b9
									return b9
								end
							end
							local b9 = bs and bs:FindFirstChild("Backpack")
							if b9 then
								local b_ = b9:FindFirstChild(b6, _T)
								if b4(b_) then
									S.Remotes.Cache[b6] = b_
									return b_
								end
							end
							return nil
						end
						function bB.FireRaw(b6, ...)
							if not b4(b6) then
								return _F
							end
							if b6:IsA("RemoteEvent") or b6:IsA("UnreliableRemoteEvent") then
								b5("OUT_RAW", b6.Name, b6, ...)
								local ok = _pc(b6.FireServer, b6, ...)
								return ok
							end
							return _F
						end
						function bB.Fire(b6, ...)
							local b7 = b3[b6]
							if b7 and b7.cooldown and b7.cooldown > 0 then
								local b8 = S.Remotes.Cooldowns[b6] or 0
								if (bL() - b8) < b7.cooldown then
									return _F
								end
							end
							local b8 = bB.ResolveRemote(b6)
							if b8 and (b8:IsA("RemoteEvent") or b8:IsA("UnreliableRemoteEvent")) then
								S.Remotes.Cooldowns[b6] = bL()
								b5("OUT", b6, b8, ...)
								local ok = _pc(b8.FireServer, b8, ...)
								return ok
							end
							return _F
						end
						function bB.Invoke(b6, ...)
							local b7 = bB.ResolveRemote(b6)
							if b7 and b7:IsA("RemoteFunction") then
								b5("INVOKE", b6, b7, ...)
								local ok, b8 = bc("Invoke:" .. _ts(b6), b7.InvokeServer, b7, ...)
								if ok then
									return b8
								end
							end
							return nil
						end
						function bB.SendChat(b6)
							if type(b6) ~= "string" or #b6 == 0 then
								return _F
							end
							local b7 = _F
							if bV then
								local b8 = _pc(function()
									local b9 = bV:FindFirstChild("TextChannels")
									local b_ = b9 and b9:FindFirstChild("RBXGeneral")
									if b_ and type(b_.SendAsync) == "function" then
										b_:SendAsync(b6)
										b7 = _T
									end
								end)
								if b8 and b7 then
									return _T
								end
							end
							if bh then
								local b8 = bh:FindFirstChild("DefaultChatSystemChatEvents")
								local b9 = b8 and b8:FindFirstChild("SayMessageRequest")
								if b9 and b9:IsA("RemoteEvent") then
									local ok = _pc(b9.FireServer, b9, b6, "All")
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function bB.HookLocalChatted(b6)
							if type(b6) ~= "function" then
								return nil
							end
							if not bs or not bs.Chatted then
								return nil
							end
							return bG(
								"LocalPlayerChatted",
								bs.Chatted:Connect(function(b7, b8)
									bc("LocalPlayerChatted", b6, b7, b8)
								end)
							)
						end
						function bB.GetHistory()
							return S.Remotes.History
						end
						function bB.ClearHistory()
							table.clear(S.Remotes.History)
						end
						function bB.WatchFolder()
							bH("RemotesFolderWatch")
							if not bh then
								return
							end
							local b6 = bh:FindFirstChild("Remotes") or bh
							bG(
								"RemotesFolderWatch",
								b6.DescendantAdded:Connect(function(b7)
									if b4(b7) then
										S.Remotes.Discovered[b7.Name] = b7
										S.Remotes.Cache[b7.Name] = b7
									end
								end)
							)
						end
						bB.ScanRemotes()
						bB.WatchFolder()
					end
					do
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.DisabledRisencb = S.Hooks.DisabledRisencb or {}
						S.Hooks.WeaponStatsCache = S.Hooks.WeaponStatsCache or {}
						S.Hooks.WeaponOrigStats = S.Hooks.WeaponOrigStats or {}
						S.Hooks.Logs = S.Hooks.Logs or {}
						S.Hooks.LastGCScanAt = S.Hooks.LastGCScanAt or 0
						local function b3(b4, b5)
							_tin(S.Hooks.Logs, { time = bL(), tag = _ts(b4), detail = _ts(b5 or "") })
							if #S.Hooks.Logs > 200 then
								_trm(S.Hooks.Logs, 1)
							end
						end
						function bC.GetLogs()
							return S.Hooks.Logs
						end
						function bC.DisableSignalConnections(b4, b5)
							if not b4 or type(bM.getconnections) ~= "function" then
								return 0
							end
							local ok, b6 = _pc(bM.getconnections, b4)
							if not ok or type(b6) ~= "table" then
								return 0
							end
							local b7 = S.Hooks.DisabledConnections[b5 or "default"]
							if not b7 then
								b7 = {}
								S.Hooks.DisabledConnections[b5 or "default"] = b7
							end
							local b8 = 0
							for _, b9 in _ip(b6) do
								if b9 then
									local b_ = _F
									_pc(function()
										if type(b9.Disable) == "function" then
											b9:Disable()
											b_ = _T
										elseif type(b9.Disconnect) == "function" then
											b9:Disconnect()
											b_ = _T
										end
									end)
									if b_ then
										_tin(b7, b9)
										b8 = b8 + 1
									end
								end
							end
							return b8
						end
						function bC.EnableSignalBucket(b4)
							local b5 = S.Hooks.DisabledConnections[b4 or "default"]
							if type(b5) ~= "table" then
								return 0
							end
							local b6 = 0
							for _, b7 in _ip(b5) do
								_pc(function()
									if type(b7.Enable) == "function" then
										b7:Enable()
										b6 = b6 + 1
									end
								end)
							end
							table.clear(b5)
							return b6
						end
						function bC.SuppressScriptContextErrors()
							if not bd("HookErrSuppress", _T) then
								return _F
							end
							local b4 = 0
							if bR then
								b4 = b4 + bC.DisableSignalConnections(bR.Error, "ScriptContextError")
							end
							if bS and bS.MessageOut and not S.Hooks.Installed.LogServiceFilter then
								S.Hooks.Installed.LogServiceFilter = _T
								bG(
									"LogServiceErrWatch",
									bS.MessageOut:Connect(function(b5, b6)
										if b6 == Enum.MessageType.MessageError then
											if
												type(b5) == "string"
												and b5:find("KatalystHub", 1, _T)
												and not b5:find("zero script stopped", 1, _T)
											then
												b3("ScriptError", b5)
											end
										end
									end)
								)
							end
							if not S.Hooks.Installed.ErrCharHook and bs then
								S.Hooks.Installed.ErrCharHook = _T
								bG(
									"ErrSuppressCharAdded",
									bs.CharacterAdded:Connect(function()
										_tkw(0.5)
										if bR and bd("HookErrSuppress", _T) then
											bC.DisableSignalConnections(bR.Error, "ScriptContextError")
										end
									end)
								)
							end
							return b4 > 0
						end
						function bC.WithSuppressedHakiNotify(fn)
							if type(fn) ~= "function" then
								return _F
							end
							local b4 = bB.ResolveRemote("HakiNotify")
							local b5 = "HakiNotifyTemp"
							if b4 and b4:IsA("RemoteEvent") then
								bC.DisableSignalConnections(b4.OnClientEvent, b5)
							end
							local ok, b6 = _pc(fn)
							bC.EnableSignalBucket(b5)
							if not ok then
								warn("[KatalystHub:" .. bf .. "] haki trial: " .. _ts(b6))
							end
							return ok
						end
						function bC.SuppressPartRisencb(b4)
							if _tf(b4) ~= "Instance" then
								return _F
							end
							if S.Hooks.DisabledRisencb[b4] then
								return _T
							end
							local b5 = {}
							if type(bM.getconnections) == "function" then
								local b6, b7 = _pc(function()
									return bM.getconnections(b4.Risencb)
								end)
								if b6 and type(b7) == "table" then
									for _, b8 in _ip(b7) do
										_pc(function()
											if type(b8.Disable) == "function" then
												b8:Disable()
											elseif type(b8.Disconnect) == "function" then
												b8:Disconnect()
											end
										end)
										_tin(b5, b8)
									end
								end
								local b8, b9 = _pc(function()
									return bM.getconnections(b4.Touched)
								end)
								if b8 and type(b9) == "table" then
									for _, b_ in _ip(b9) do
										_pc(function()
											if type(b_.Disable) == "function" then
												b_:Disable()
											end
										end)
										_tin(b5, b_)
									end
								end
							end
							for _, b6 in _ip(b4:GetChildren()) do
								if b6:IsA("TouchTransmitter") then
									_pc(function()
										b6.Parent = nil
									end)
								end
							end
							S.Hooks.DisabledRisencb[b4] = b5
							return _T
						end
						function bC.RestoreAllRisencb()
							for b4, b5 in _pr(S.Hooks.DisabledRisencb) do
								if type(b5) == "table" then
									for _, b6 in _ip(b5) do
										_pc(function()
											if type(b6.Enable) == "function" then
												b6:Enable()
											end
										end)
									end
								end
								S.Hooks.DisabledRisencb[b4] = nil
							end
						end
						local b4 = {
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
							"BulletSpeed",
							"ProjectileSpeed",
						}
						local function b5(b6)
							if type(b6) ~= "table" then
								return _F
							end
							if _rg(b6, "Spread") ~= nil or _rg(b6, "Recoil") ~= nil or _rg(b6, "FireRate") ~= nil then
								return _T
							end
							if _rg(b6, "ReloadTime") ~= nil and _rg(b6, "Ammo") ~= nil then
								return _T
							end
							if _rg(b6, "SwingCooldown") ~= nil or _rg(b6, "AttackCooldown") ~= nil then
								return _T
							end
							return _F
						end
						function bC.ScanCombatGC(b6)
							if type(bM.getgc) ~= "function" then
								return 0
							end
							local b7 = bL()
							if not b6 and (b7 - (S.Hooks.LastGCScanAt or 0)) < 2.5 then
								return #S.Hooks.WeaponStatsCache
							end
							S.Hooks.LastGCScanAt = b7
							local ok, b8 = _pc(bM.getgc, _T)
							if not ok or type(b8) ~= "table" then
								return 0
							end
							local b9 = 0
							local b_ = {}
							for _, ca in _ip(S.Hooks.WeaponStatsCache) do
								b_[ca] = _T
							end
							for _, ca in _ip(b8) do
								if type(ca) == "table" and not b_[ca] then
									local cb, cc = _pc(b5, ca)
									if cb and cc then
										b_[ca] = _T
										_tin(S.Hooks.WeaponStatsCache, ca)
										local ce = {}
										for _, k in _ip(b4) do
											local v = _rg(ca, k)
											if type(v) == "number" then
												ce[k] = v
											end
										end
										S.Hooks.WeaponOrigStats[ca] = ce
										b9 = b9 + 1
									end
								end
							end
							return #S.Hooks.WeaponStatsCache
						end
						function bC.RestoreGCWeaponStats()
							for b6, b7 in _pr(S.Hooks.WeaponOrigStats) do
								if type(b6) == "table" and type(b7) == "table" then
									for k, v in _pr(b7) do
										_pc(function()
											_rs(b6, k, v)
										end)
									end
								end
							end
						end
						function bC.InstallNamecallHook()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							if type(bM.hookmetamethod) ~= "function" or type(bM.getnamecallmethod) ~= "function" then
								return _F
							end
							local b6 = bM.checkcaller
							local b7 = bM.getnamecallmethod
							local b8 = bM.newcclosure
							local b9
							local b_, ca = _pc(
								bM.hookmetamethod,
								game,
								"__namecall",
								b8(function(self, ...)
									local cb = _ts(b7() or "")
									local cc = _slw(cb)
									local ce = b6()
									if not ce and self == bs and cc == "kick" then
										if bd("AntiKick", _F) then
											b3("AntiKick", "Blocked LocalPlayer:Kick")
											bK("Anti Kick", "Blocked a kick", 3)
											return nil
										end
									end
									if (cc == "fireserver" or cc == "invokeserver") and _tf(self) == "Instance" then
										if S.Remotes.LogEnabled then
											local cg = _sl("#", ...)
											_tin(
												S.Remotes.History,
												{
													time = bL(),
													direction = ce and "HOOK_SELF" or "HOOK_GAME",
													name = self.Name,
													fullName = self:GetFullName(),
													argCount = cg,
												}
											)
											if #S.Remotes.History > 200 then
												_trm(S.Remotes.History, 1)
											end
										end
										if
											not ce
											and bd("CombatSilentAim", _F)
											and bD
											and type(bD.ShouldRedirectRemote) == "function"
										then
											if bD.ShouldRedirectRemote(self) then
												local cg, ci = bD.GetSilentTargetPos()
												if cg then
													local cj = table.pack(...)
													local ck = bD.RewriteTrajectoryArgs(cj, cg, ci)
													if ck then
														return b9(self, table.unpack(cj, 1, cj.n))
													end
												end
											end
										end
									end
									if not ce and self == br and cc == "raycast" then
										if
											bd("CombatSilentAim", _F)
											and bD
											and type(bD.GetSilentTargetPos) == "function"
										then
											local cg = bD.GetSilentTargetPos()
											local ci = _sl(1, ...)
											local cj = _sl(2, ...)
											local ck = _sl(3, ...)
											if cg and _tf(ci) == "Vector3" and _tf(cj) == "Vector3" then
												local cm = (cg - ci)
												if cm.Magnitude > 0.001 then
													local cn = _mx(cj.Magnitude, cm.Magnitude + 4)
													return b9(self, ci, cm.Unit * cn, ck)
												end
											end
										end
									end
									return b9(self, ...)
								end)
							)
							if b_ and type(ca) == "function" then
								b9 = ca
								S.Hooks.Originals.__namecall = ca
								S.Hooks.Installed.Namecall = _T
								b3("Namecall", "Installed __namecall metamethod hook")
								return _T
							end
							return _F
						end
						function bC.InstallIndexHooks()
							if S.Hooks.Installed.NewIndex then
								return _T
							end
							if type(bM.hookmetamethod) ~= "function" then
								return _F
							end
							local b6 = bM.checkcaller
							local b7 = bM.newcclosure
							local b8
							local b9, b_ = _pc(
								bM.hookmetamethod,
								game,
								"__newindex",
								b7(function(self, ca, cb)
									if not b6() and _tf(self) == "Instance" then
										local cc = br and br.CurrentCamera
										if cc and self == cc and ca == "FieldOfView" and bd("CombatCustomFOV", _F) then
											local ce = _tn(bd("CombatFOVValue", 70)) or 70
											return b8(self, ca, ce)
										end
										if
											br
											and self == br
											and ca == "FallenPartsDestroyHeight"
											and bd("AntiVoid", _F)
										then
											return b8(self, ca, -1e9)
										end
										if ca == "WalkSpeed" and bd("NoSlow", _F) then
											local ce = bs and bs.Character
											if ce and self:IsDescendantOf(ce) and type(cb) == "number" and cb < 16 then
												return b8(self, ca, 16)
											end
										end
									end
									return b8(self, ca, cb)
								end)
							)
							if b9 and type(b_) == "function" then
								b8 = b_
								S.Hooks.Originals.__newindex = b_
								S.Hooks.Installed.NewIndex = _T
								b3("NewIndex", "Installed __newindex metamethod hook")
								return _T
							end
							return _F
						end
						function bC.HookFunctionSafe(b6, b7, b8)
							if type(b6) ~= "function" or type(b7) ~= "function" then
								return _F
							end
							if type(bM.hookfunction) ~= "function" then
								return _F
							end
							if b8 and S.Hooks.Installed[b8] then
								return _T
							end
							local b9
							local b_ = bM.newcclosure(b7(function(...)
								return b9(...)
							end))
							local ok, ca = _pc(bM.hookfunction, b6, b_)
							if ok and type(ca) == "function" then
								b9 = ca
								if b8 then
									S.Hooks.Originals[b8] = { target = b6, orig = ca }
									S.Hooks.Installed[b8] = _T
								end
								return _T
							end
							return _F
						end
						function bC.HookRequireWeaponPatches()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local b6 = _rg(_G, "require")
							if type(b6) ~= "function" or type(bM.hookfunction) ~= "function" then
								return _F
							end
							return bC.HookFunctionSafe(b6, function(b7)
								return function(b8, ...)
									local b9 = b7(b8, ...)
									if _tf(b8) == "Instance" and type(b9) == "table" then
										local b_ = _slw(b8.Name)
										if
											b_:find("weapon")
											or b_:find("gun")
											or b_:find("flint")
											or b_:find("combat")
											or b_:find("soru")
											or b_:find("dash")
										then
											if b5(b9) then
												if not S.Hooks.WeaponOrigStats[b9] then
													local ca = {}
													for _, k in _ip(b4) do
														local v = _rg(b9, k)
														if type(v) == "number" then
															ca[k] = v
														end
													end
													S.Hooks.WeaponOrigStats[b9] = ca
													_tin(S.Hooks.WeaponStatsCache, b9)
												end
												if bD and type(bD.ApplyTableWeaponMods) == "function" then
													_pc(bD.ApplyTableWeaponMods, b9)
												end
											end
										end
									end
									return b9
								end
							end, "RequireHook")
						end
						function bC.RestoreAllHooks()
							bC.RestoreGCWeaponStats()
							bC.RestoreAllRisencb()
							bC.EnableSignalBucket("ScriptContextError")
							bC.EnableSignalBucket("HakiNotifyTemp")
							if type(bM.restorefunction) == "function" then
								for _, b6 in _pr(S.Hooks.Originals) do
									if type(b6) == "table" and type(b6.target) == "function" then
										_pc(bM.restorefunction, b6.target)
									end
								end
							end
							if type(bM.hookmetamethod) == "function" then
								if type(S.Hooks.Originals.__namecall) == "function" then
									_pc(bM.hookmetamethod, game, "__namecall", S.Hooks.Originals.__namecall)
								end
								if type(S.Hooks.Originals.__newindex) == "function" then
									_pc(bM.hookmetamethod, game, "__newindex", S.Hooks.Originals.__newindex)
								end
							end
							table.clear(S.Hooks.Installed)
							b3("Restore", "Restored all hooks and GC mutations")
						end
						function bC.EnsureBaseHooks()
							bC.SuppressScriptContextErrors()
							bC.InstallNamecallHook()
							bC.InstallIndexHooks()
							bC.HookRequireWeaponPatches()
						end
					end
					do
						S.Combat.LockedTarget = nil
						S.Combat.CurrentTarget = nil
						S.Combat.LastShotAt = 0
						S.Combat.LastMeleeAt = 0
						S.Combat.LastParryAt = 0
						S.Combat.LastGripAt = 0
						S.Combat.LastFovSyncAt = 0
						S.Combat.SavedFov = nil
						S.Combat.FovCircle = nil
						S.Combat.TargetDot = nil
						S.Combat.TargetLine = nil
						S.Combat.OrigToolProps = {}
						local b3 = {
							"swing",
							"light",
							"skill",
							"uppercut",
							"aerial",
							"heavy",
							"slash",
							"katana",
							"dagger",
							"hunter",
							"axe",
							"hammer",
							"scythe",
							"rapier",
							"claws",
							"fists",
							"flintlock",
							"kick",
							"crab",
							"wolf",
							"werewolf",
						}
						local b4 = {
							"Auto (Equipped)",
							"Katana",
							"Dagger",
							"Hunter's Axe",
							"Chain Sword",
							"Hammer",
							"Scythe",
							"Rapier",
							"Claws",
							"Fists",
							"Flintlocks",
						}
						local b5 = {
							"m1",
							"weaponhits",
							"combatweapon",
							"fire",
							"shoot",
							"gun",
							"flintlock",
							"bullet",
							"projectile",
							"hit",
							"attack",
						}
						local function b6()
							if not br then
								return nil
							end
							return br.CurrentCamera
						end
						local function b7()
							if not bs then
								return nil
							end
							local b8 = bs.Character
							if b8 and b8.Parent then
								return b8
							end
							return nil
						end
						local function b8(b9)
							local b_ = b9 or b7()
							if not b_ then
								return nil
							end
							return b_:FindFirstChild("HumanoidRootPart")
								or b_.PrimaryPart
								or b_:FindFirstChildWhichIsA("BasePart")
						end
						local function b9(b_, ca)
							if not b_ then
								return nil
							end
							if ca == "Head" then
								return b_:FindFirstChild("Head") or b8(b_)
							elseif ca == "UpperTorso" then
								return b_:FindFirstChild("UpperTorso") or b_:FindFirstChild("Torso") or b8(b_)
							elseif ca == "Nearest" then
								local cb = b6()
								local cc = nil
								local ce = math.huge
								if cb then
									for _, cg in _ip(b_:GetChildren()) do
										if cg:IsA("BasePart") then
											local d = (cg.Position - cb.CFrame.Position).Magnitude
											if d < ce then
												ce = d
												cc = cg
											end
										end
									end
								end
								return cc or b8(b_)
							end
							return b8(b_)
						end
						local function b_(ca)
							if _tf(ca) ~= "Instance" or not ca.Parent then
								return _F
							end
							local cb = ca:FindFirstChildOfClass("Humanoid")
							local cc = b8(ca)
							if not cb or not cc or cb.Health <= 0 then
								return _F
							end
							return _T
						end
						local function ca(cb)
							if not cb or not bs then
								return _F
							end
							if bs.Team ~= nil and cb.Team ~= nil and bs.Team == cb.Team then
								return _T
							end
							return _F
						end
						local function cb(cc)
							local ce = b6()
							if not ce or _tf(cc) ~= "Vector3" then
								return nil, _F
							end
							local ok, cg, ci = _pc(ce.WorldToViewportPoint, ce, cc)
							if not ok then
								return nil, _F
							end
							return _v2(cg.X, cg.Y), ci and cg.Z > 0
						end
						local function cc()
							if bl and type(bl.GetMouseLocation) == "function" then
								local ok, ce = _pc(bl.GetMouseLocation, bl)
								if ok and _tf(ce) == "Vector2" then
									return ce
								end
							end
							local ce = b6()
							if ce then
								return ce.ViewportSize * 0.5
							end
							return _v2(640, 360)
						end
						local function ce(cg, ci, cj)
							if not br or not cj then
								return _T
							end
							local ck = b7()
							local cm = _RP.new()
							cm.FilterType = Enum.RaycastFilterType.Exclude
							local cn = {}
							if ck then
								_tin(cn, ck)
							end
							cm.FilterDescendantsInstances = cn
							local co = cj.Position - cg
							if co.Magnitude < 0.05 then
								return _T
							end
							local cp = br:Raycast(cg, co, cm)
							if not cp then
								return _T
							end
							if cp.Instance and ci and cp.Instance:IsDescendantOf(ci) then
								return _T
							end
							return _F
						end
						function bD.GetTargetCandidates()
							local cg = {}
							local ci = b7()
							local cj = _ts(bd("CombatTargetMode", "Mobs"))
							local ck = bd("CombatTeamCheck", _T)
							if cj == "Players" or cj == "All" then
								if bg then
									for _, cm in _ip(bg:GetPlayers()) do
										if cm ~= bs and cm.Character and cm.Character ~= ci then
											if not ck or not ca(cm) then
												if b_(cm.Character) then
													_tin(cg, { model = cm.Character, player = cm, isPlayer = _T })
												end
											end
										end
									end
								end
							end
							if cj == "Mobs" or cj == "All" then
								local cm = br and br:FindFirstChild("Live")
								if cm then
									for _, cn in _ip(cm:GetChildren()) do
										if cn:IsA("Model") and cn ~= ci and not bg:GetPlayerFromCharacter(cn) then
											if b_(cn) then
												local co = a_.FarmSkipOthers
												local cp = cn:GetAttribute("QuestOwner")
												local cq = not cp
													or (bs and (_ts(cp) == bs.Name or _ts(cp) == _ts(bs.UserId)))
												if not co or cq then
													_tin(cg, { model = cn, player = nil, isPlayer = _F })
												end
											end
										end
									end
								end
							end
							return cg
						end
						function bD.PredictTargetPosition(cg, ci)
							if not cg or not cg:IsA("BasePart") then
								return nil
							end
							local cj = cg.Position
							if not bd("CombatAimPredict", _T) then
								return cj
							end
							local ck = cg.AssemblyLinearVelocity
							local cm = _mx(_tn(bd("CombatProjectileSpeed", 450)) or 450, 40)
							local cn = _tf(ci) == "Vector3" and (cj - ci).Magnitude or 0
							local co = (cn / cm) + (bM.GetPingSeconds() * 0.5)
							return cj + ck * _mc(co, 0, 0.75)
						end
						function bD.GetBestTarget(cg)
							local ci = b6()
							local cj = b8()
							if not ci then
								return nil
							end
							local ck = ci.CFrame.Position
							local cm = cc()
							local cn = _tn(bd("CombatFOVRadius", 160)) or 160
							local co = _tn(bd("CombatMaxRange", 1200)) or 1200
							local cp = _ts(bd("CombatAimPart", "HumanoidRootPart"))
							local cq = bd("CombatWallCheck", _F)
							local cr = bd("CombatTargetLock", _F)
							if cr and S.Combat.LockedTarget and S.Combat.LockedTarget.model then
								local cs = S.Combat.LockedTarget
								if b_(cs.model) then
									local lp = b9(cs.model, cp)
									if lp then
										local ct = cj and (lp.Position - cj.Position).Magnitude
											or (lp.Position - ck).Magnitude
										if ct <= co and (not cq or ce(ck, cs.model, lp)) then
											local cu, cv = cb(lp.Position)
											if cv and cu then
												local cx = (cu - cm).Magnitude
												if not cg or cx <= (cn * 1.45) then
													return cs.model, lp, cu, cx, ct
												end
											end
										end
									end
								end
								S.Combat.LockedTarget = nil
							end
							local cs, ct, cu, cv, cx = nil, nil, nil, math.huge, math.huge
							for _, cy in _ip(bD.GetTargetCandidates()) do
								local cz = b9(cy.model, cp)
								if cz then
									local cA = cj and (cz.Position - cj.Position).Magnitude
										or (cz.Position - ck).Magnitude
									if cA <= co then
										local cB, cC = cb(cz.Position)
										if cC and cB then
											local cD = (cB - cm).Magnitude
											if (not cg or cD <= cn) and cD < cv then
												if not cq or ce(ck, cy.model, cz) then
													cs = cy
													ct = cz
													cu = cB
													cv = cD
													cx = cA
												end
											end
										end
									end
								end
							end
							if cs and cr then
								S.Combat.LockedTarget = cs
							end
							if cs then
								return cs.model, ct, cu, cv, cx
							end
							return nil
						end
						function bD.EnsureDrawingObjects()
							local cg = bM.Drawing
							if type(cg) ~= "table" and type(cg) ~= "userdata" then
								return _F
							end
							if not S.Combat.FovCircle then
								local ok, ci = _pc(cg.new, "Circle")
								if ok and ci then
									_pc(function()
										ci.Visible = _F
										ci.Filled = _F
										ci.NumSides = 64
										ci.Thickness = 1.5
										ci.Transparency = 0.85
										ci.Radius = _tn(bd("CombatFOVRadius", 160)) or 160
										ci.Color = bd("CombatFOVColor", _cr(0, 210, 255))
									end)
									S.Combat.FovCircle = ci
								end
							end
							if not S.Combat.TargetDot then
								local ok, ci = _pc(cg.new, "Circle")
								if ok and ci then
									_pc(function()
										ci.Visible = _F
										ci.Filled = _T
										ci.NumSides = 16
										ci.Radius = 4
										ci.Transparency = 0.9
										ci.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetDot = ci
								end
							end
							if not S.Combat.TargetLine then
								local ok, ci = _pc(cg.new, "Line")
								if ok and ci then
									_pc(function()
										ci.Visible = _F
										ci.Thickness = 1.2
										ci.Transparency = 0.7
										ci.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetLine = ci
								end
							end
							return S.Combat.FovCircle ~= nil
						end
						function bD.DestroyDrawingObjects()
							for _, cg in _ip({ "FovCircle", "TargetDot", "TargetLine" }) do
								local ci = S.Combat[cg]
								if ci then
									_pc(function()
										ci.Visible = _F
									end)
									_pc(function()
										ci:Remove()
									end)
									S.Combat[cg] = nil
								end
							end
						end
						local function cg()
							local ci = _ts(bd("CombatAimKey", "RightMouse"))
							if ci == "Always" then
								return _T
							end
							if not bl then
								return _F
							end
							if ci == "RightMouse" then
								local ok, cj = _pc(bl.IsMouseButtonPressed, bl, Enum.UserInputType.MouseButton2)
								return ok and cj == _T
							elseif ci == "KeyE" then
								local ok, cj = _pc(bl.IsKeyDown, bl, Enum.KeyCode.E)
								return ok and cj == _T
							elseif ci == "KeyQ" then
								local ok, cj = _pc(bl.IsKeyDown, bl, Enum.KeyCode.Q)
								return ok and cj == _T
							end
							return _F
						end
						function bD.UpdateFovAndAimRender(dt)
							if S.Unloaded then
								return
							end
							local ci = b6()
							if not ci then
								return
							end
							if bd("CombatCustomFOV", _F) then
								local cj = _tn(bd("CombatFOVValue", 70)) or 70
								if S.Combat.SavedFov == nil then
									S.Combat.SavedFov = ci.FieldOfView
								end
								if _ma(ci.FieldOfView - cj) > 0.05 then
									ci.FieldOfView = cj
								end
							elseif S.Combat.SavedFov ~= nil then
								ci.FieldOfView = S.Combat.SavedFov
								S.Combat.SavedFov = nil
							end
							local cj = bd("CombatShowFOV", _F)
							local ck = bd("CombatAimAssist", _F)
							local cm = bd("CombatSilentAim", _F)
							local cn = cc()
							local co = _tn(bd("CombatFOVRadius", 160)) or 160
							local cp = bd("CombatFOVColor", _cr(0, 210, 255))
							local cq, cr, cs = nil, nil, nil
							if cj or ck or cm then
								cq, cr, cs = bD.GetBestTarget(_T)
							end
							S.Combat.CurrentTarget = cq
							if cj or cr then
								if bD.EnsureDrawingObjects() then
									if S.Combat.FovCircle then
										_pc(function()
											S.Combat.FovCircle.Visible = cj and not S.Unloaded
											S.Combat.FovCircle.Position = cn
											S.Combat.FovCircle.Radius = co
											if _tf(cp) == "Color3" then
												S.Combat.FovCircle.Color = cp
											end
										end)
									end
									local ct = (ck or cm) and cr ~= nil and cs ~= nil
									if S.Combat.TargetDot then
										_pc(function()
											S.Combat.TargetDot.Visible = ct
											if ct and cs then
												S.Combat.TargetDot.Position = cs
											end
										end)
									end
									if S.Combat.TargetLine then
										_pc(function()
											S.Combat.TargetLine.Visible = ct and bd("CombatShowSnapline", _F)
											if ct and cs then
												S.Combat.TargetLine.From = cn
												S.Combat.TargetLine.To = cs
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
							if ck and cr and cg() then
								local ct = bD.PredictTargetPosition(cr, ci.CFrame.Position)
								if ct then
									local cu = _CF.lookAt(ci.CFrame.Position, ct)
									local cv = _mc(_tn(bd("CombatAimSmooth", 0.35)) or 0.35, 0.02, 1.0)
									local cx = _mc(cv * _mx((dt or 0.016) * 60, 0.5), 0.02, 1.0)
									ci.CFrame = ci.CFrame:Lerp(cu, cx)
								end
							end
						end
						function bD.ShouldRedirectRemote(ci)
							if _tf(ci) ~= "Instance" then
								return _F
							end
							local cj = _slw(ci.Name)
							for _, ck in _ip(b5) do
								if cj:find(ck, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bD.GetSilentTargetPos()
							local ci = _tn(bd("CombatSilentHitChance", 100)) or 100
							if ci < 100 and math.random(1, 100) > ci then
								return nil, nil
							end
							local cj = b6()
							local ck = cj and cj.CFrame.Position or nil
							local cm, cn = bD.GetBestTarget(_T)
							if not cm or not cn then
								return nil, nil
							end
							local co = bD.PredictTargetPosition(cn, ck)
							return co, cn
						end
						function bD.RewriteTrajectoryArgs(ci, cj, ck)
							if type(ci) ~= "table" or _tf(cj) ~= "Vector3" then
								return _F
							end
							local cm = _F
							local cn = b6()
							local co = cn and cn.CFrame.Position or cj
							for i = 1, ci.n do
								local v = ci[i]
								local tv = _tf(v)
								if tv == "Vector3" then
									if v.Magnitude <= 1.05 and cn then
										local cp = cj - co
										if cp.Magnitude > 0.001 then
											ci[i] = cp.Unit
											cm = _T
										end
									else
										ci[i] = cj
										cm = _T
									end
								elseif tv == "CFrame" then
									ci[i] = _CF.lookAt(v.Position, cj)
									cm = _T
								elseif tv == "table" then
									for k, cp in _pr(v) do
										local lk = _slw(_ts(k))
										if
											_tf(cp) == "Vector3"
											and (
												lk:find("hit")
												or lk:find("pos")
												or lk:find("aim")
												or lk:find("target")
											)
										then
											v[k] = cj
											cm = _T
										elseif
											_tf(cp) == "CFrame" and (lk:find("hit") or lk:find("cf") or lk:find("aim"))
										then
											v[k] = _CF.lookAt(cp.Position, cj)
											cm = _T
										elseif
											_tf(cp) == "Instance"
											and ck
											and (lk:find("part") or lk:find("target"))
										then
											v[k] = ck
											cm = _T
										end
									end
								end
							end
							return cm
						end
						function bD.ApplyTableWeaponMods(ci)
							if type(ci) ~= "table" then
								return _F
							end
							local cj = S.Hooks.WeaponOrigStats[ci]
							if not cj then
								return _F
							end
							local ck = bd("CombatNoSpread", _F)
							local cm = bd("CombatNoRecoil", _F)
							local cn = bd("CombatRapidFire", _F)
							local co = _mx(_tn(bd("CombatRapidDelay", 0.05)) or 0.05, 0.01)
							if ck then
								for _, k in _ip({ "Spread", "MaxSpread", "MinSpread" }) do
									if cj[k] ~= nil then
										_rs(ci, k, 0)
									end
								end
							else
								for _, k in _ip({ "Spread", "MaxSpread", "MinSpread" }) do
									if cj[k] ~= nil then
										_rs(ci, k, cj[k])
									end
								end
							end
							if cm then
								for _, k in _ip({ "Recoil", "CameraRecoil", "Kickback" }) do
									if cj[k] ~= nil then
										_rs(ci, k, 0)
									end
								end
							else
								for _, k in _ip({ "Recoil", "CameraRecoil", "Kickback" }) do
									if cj[k] ~= nil then
										_rs(ci, k, cj[k])
									end
								end
							end
							if cn then
								for _, k in _ip({ "Cooldown", "SwingCooldown", "AttackCooldown", "FireRate" }) do
									if cj[k] ~= nil then
										_rs(ci, k, co)
									end
								end
							else
								for _, k in _ip({ "Cooldown", "SwingCooldown", "AttackCooldown", "FireRate" }) do
									if cj[k] ~= nil then
										_rs(ci, k, cj[k])
									end
								end
							end
							return _T
						end
						function bD.SyncWeaponAndToolMods()
							local ci = bd("CombatRapidFire", _F)
							local cj = bd("CombatNoRecoil", _F)
							local ck = bd("CombatNoSpread", _F)
							local cm = _mx(_tn(bd("CombatRapidDelay", 0.05)) or 0.05, 0.01)
							if (ci or cj or ck) and bd("HookGCWeaponPatch", _T) then
								bC.ScanCombatGC(_F)
							end
							for _, cn in _ip(S.Hooks.WeaponStatsCache) do
								bD.ApplyTableWeaponMods(cn)
							end
							local cn = b7()
							if cn then
								for _, co in _ip(cn:GetChildren()) do
									if co:IsA("Tool") then
										if ck then
											if S.Combat.OrigToolProps[co] == nil then
												S.Combat.OrigToolProps[co] = {}
											end
											if co:GetAttribute("Spread") ~= nil then
												if S.Combat.OrigToolProps[co].Spread == nil then
													S.Combat.OrigToolProps[co].Spread = co:GetAttribute("Spread")
												end
												co:SetAttribute("Spread", 0)
											end
										elseif
											S.Combat.OrigToolProps[co] and S.Combat.OrigToolProps[co].Spread ~= nil
										then
											co:SetAttribute("Spread", S.Combat.OrigToolProps[co].Spread)
											S.Combat.OrigToolProps[co].Spread = nil
										end
										if cj then
											if S.Combat.OrigToolProps[co] == nil then
												S.Combat.OrigToolProps[co] = {}
											end
											if co:GetAttribute("Recoil") ~= nil then
												if S.Combat.OrigToolProps[co].Recoil == nil then
													S.Combat.OrigToolProps[co].Recoil = co:GetAttribute("Recoil")
												end
												co:SetAttribute("Recoil", 0)
											end
										elseif
											S.Combat.OrigToolProps[co] and S.Combat.OrigToolProps[co].Recoil ~= nil
										then
											co:SetAttribute("Recoil", S.Combat.OrigToolProps[co].Recoil)
											S.Combat.OrigToolProps[co].Recoil = nil
										end
										for _, cp in _ip(co:GetDescendants()) do
											if cp:IsA("NumberValue") or cp:IsA("IntValue") then
												local ln = _slw(cp.Name)
												if ck and ln:find("spread") then
													cp.Value = 0
												elseif cj and ln:find("recoil") then
													cp.Value = 0
												elseif
													ci and (
														ln:find("cooldown")
														or ln:find("firerate")
														or ln:find("delay")
													)
												then
													cp.Value = cm
												end
											end
										end
									end
								end
							end
						end
						function bD.GetEquippedWeaponName()
							local ci = b7()
							local cj = ci and ci:FindFirstChildOfClass("Tool")
							if cj then
								return cj.Name
							end
							return nil
						end
						function bD.EnsureWeaponEquipped()
							local ci = _ts(bd("CombatWeaponPick", "Auto (Equipped)"))
							local cj = b7()
							if not cj then
								return nil
							end
							local ck = cj:FindFirstChildOfClass("Tool")
							if ci == "Auto (Equipped)" then
								if ck then
									return ck
								end
							elseif ck and _slw(ck.Name):find(_slw(ci), 1, _T) then
								return ck
							end
							local cm = bs and bs:FindFirstChild("Backpack")
							local cn = cj:FindFirstChildOfClass("Humanoid")
							if not cm or not cn then
								return ck
							end
							for _, co in _ip(cm:GetChildren()) do
								if co:IsA("Tool") then
									local ln = _slw(co.Name)
									if ci == "Auto (Equipped)" then
										if not ln:find("rod") then
											_pc(cn.EquipTool, cn, co)
											return co
										end
									elseif ln:find(_slw(ci), 1, _T) then
										_pc(cn.EquipTool, cn, co)
										return co
									end
								end
							end
							return ck
						end
						function bD.IsParryAnimation(ci)
							if type(ci) ~= "string" or #ci == 0 then
								return _F
							end
							local cj = _slw(ci)
							for _, kw in _ip(b3) do
								if cj:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bD.GetPostureRatio()
							local ci = b7()
							if not ci then
								return 0
							end
							local cj = ci:GetAttribute("PostureRatio")
							if type(cj) == "number" then
								return cj
							end
							local ck = ci:GetAttribute("Posture")
							if type(ck) == "number" then
								return _mc(ck / 100, 0, 1)
							end
							local cm = ci:FindFirstChild("Posture")
							if cm and cm:IsA("NumberValue") then
								return _mc(cm.Value / 100, 0, 1)
							end
							return 0
						end
						function bD.TriggerParryOrBlock()
							local ci = bL()
							if (ci - (S.Combat.LastParryAt or 0)) < 0.08 then
								return _F
							end
							S.Combat.LastParryAt = ci
							if not bB.Fire("Parry") then
								bM.SafeTapKey(Enum.KeyCode.F, 0.06)
							end
							return _T
						end
						function bD.StepMeleeAndMovementTiming()
							local ci = bL()
							local cj = b7()
							if not cj then
								return
							end
							local ck = cj:FindFirstChildOfClass("Humanoid")
							if bd("NoSlow", _F) and ck then
								if ck.WalkSpeed > 0 and ck.WalkSpeed < 16 then
									ck.WalkSpeed = 16
								end
								if cj:GetAttribute("Slowed") then
									cj:SetAttribute("Slowed", _F)
								end
								if cj:GetAttribute("Stunned") then
									cj:SetAttribute("Stunned", _F)
								end
							end
							if bd("AnimSpeed", _F) and ck then
								local cm = ck:FindFirstChildOfClass("Animator")
								local cn = _tn(bd("AnimSpeedSlider", 1.5)) or 1.5
								if cm then
									for _, co in _ip(cm:GetPlayingAnimationTracks()) do
										if _ma(co.Speed - cn) > 0.05 then
											_pc(co.AdjustSpeed, co, cn)
										end
									end
								end
							end
							if bd("CombatRapidFire", _F) then
								local cm = _mx(_tn(bd("CombatRapidDelay", 0.05)) or 0.05, 0.02)
								if (ci - (S.Combat.LastShotAt or 0)) >= cm then
									local cn = bl and _pc(bl.IsMouseButtonPressed, bl, Enum.UserInputType.MouseButton1)
									if cn and bl:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
										S.Combat.LastShotAt = ci
										if bd("CombatAutoEquip", _F) then
											bD.EnsureWeaponEquipped()
										end
										if not bB.Fire("M1") then
											local co = cc()
											bM.SafeMouseClick(co.X, co.Y, 0)
										end
									end
								end
							end
							bD.SyncWeaponAndToolMods()
						end
						if bt then
							if bI("CombatAimAssist") then
								local ci = bt:AddGroupbox("Target Lock & Aim Assist", "crosshair")
								if bI("CombatTargetMode") then
									ci:AddDropdown("CombatTargetMode", {
										Text = "Target Mode",
										Description = "Who target lock and aim assist prioritize",
										Values = { "Mobs", "Players", "All" },
										Default = "Mobs",
										Callback = function(cj)
											if type(cj) == "string" then
												a_.CombatTargetMode = cj
											end
										end,
									})
								end
								if bI("CombatAimPart") then
									ci:AddDropdown("CombatAimPart", {
										Text = "Aim Part",
										Values = { "HumanoidRootPart", "Head", "UpperTorso", "Nearest" },
										Default = "HumanoidRootPart",
										Callback = function(cj)
											if type(cj) == "string" then
												a_.CombatAimPart = cj
											end
										end,
									})
								end
								if bI("CombatAimKey") then
									ci:AddDropdown("CombatAimKey", {
										Text = "Aim Activation",
										Values = { "RightMouse", "Always", "KeyE", "KeyQ" },
										Default = "RightMouse",
										Callback = function(cj)
											if type(cj) == "string" then
												a_.CombatAimKey = cj
											end
										end,
									})
								end
								ci:AddToggle("CombatAimAssist", {
									Text = "Smooth Aim Assist",
									Description = "Smoothly tracks valid targets inside the FOV circle",
									Default = _F,
									Callback = function(cj)
										a_.CombatAimAssist = cj
										if not cj then
											S.Combat.LockedTarget = nil
										end
									end,
								})
								if bI("CombatTargetLock") then
									ci:AddToggle("CombatTargetLock", {
										Text = "Sticky Target Lock",
										Description = "Keeps locking the active target until dead or out of range",
										Default = _F,
										Callback = function(cj)
											a_.CombatTargetLock = cj
											if not cj then
												S.Combat.LockedTarget = nil
											end
										end,
									})
								end
								if bI("CombatAimSmooth") then
									ci:AddSlider("CombatAimSmooth", {
										Text = "Aim Smoothness",
										Default = 0.35,
										Min = 0.05,
										Max = 1.0,
										Decimals = 2,
										Callback = function(cj)
											a_.CombatAimSmooth = _tn(cj) or 0.35
										end,
									})
								end
								if bI("CombatAimPredict") then
									ci:AddToggle("CombatAimPredict", {
										Text = "Velocity Prediction",
										Default = _T,
										Callback = function(cj)
											a_.CombatAimPredict = cj
										end,
									})
								end
								if bI("CombatWallCheck") then
									ci:AddToggle("CombatWallCheck", {
										Text = "Wall Check",
										Default = _F,
										Callback = function(cj)
											a_.CombatWallCheck = cj
										end,
									})
								end
								if bI("CombatTeamCheck") then
									ci:AddToggle("CombatTeamCheck", {
										Text = "Team Check",
										Default = _T,
										Callback = function(cj)
											a_.CombatTeamCheck = cj
										end,
									})
								end
								if bI("CombatMaxRange") then
									ci:AddSlider("CombatMaxRange", {
										Text = "Max Target Range",
										Default = 1200,
										Min = 50,
										Max = 3500,
										Decimals = 0,
										Callback = function(cj)
											a_.CombatMaxRange = _tn(cj) or 1200
										end,
									})
								end
							end
							if bI("CombatShowFOV") then
								local ci = bt:AddGroupbox("FOV & Silent Trajectory", "circle-dot")
								ci:AddToggle("CombatShowFOV", {
									Text = "Show FOV Circle",
									Default = _F,
									Callback = function(cj)
										a_.CombatShowFOV = cj
									end,
								})
								if bI("CombatFOVRadius") then
									ci:AddSlider("CombatFOVRadius", {
										Text = "FOV Radius",
										Default = 160,
										Min = 30,
										Max = 600,
										Decimals = 0,
										Callback = function(cj)
											a_.CombatFOVRadius = _tn(cj) or 160
										end,
									})
								end
								if bI("CombatFOVColor") then
									ci:AddColorPicker("CombatFOVColor", {
										Text = "FOV Color",
										Default = _cr(0, 210, 255),
										Callback = function(cj)
											a_.CombatFOVColor = cj
										end,
									})
								end
								if bI("CombatShowSnapline") then
									ci:AddToggle("CombatShowSnapline", {
										Text = "Target Snapline",
										Default = _F,
										Callback = function(cj)
											a_.CombatShowSnapline = cj
										end,
									})
								end
								if bI("CombatSilentAim") then
									ci:AddToggle("CombatSilentAim", {
										Text = "Silent Trajectory Assist",
										Description = "Redirects ranged & projectile hits inside FOV via __namecall hook",
										Default = _F,
										Callback = function(cj)
											a_.CombatSilentAim = cj
											if cj then
												bC.EnsureBaseHooks()
											end
										end,
									})
								end
								if bI("CombatSilentHitChance") then
									ci:AddSlider("CombatSilentHitChance", {
										Text = "Silent Hit Chance %",
										Default = 100,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Callback = function(cj)
											a_.CombatSilentHitChance = _tn(cj) or 100
										end,
									})
								end
								if bI("CombatProjectileSpeed") then
									ci:AddSlider("CombatProjectileSpeed", {
										Text = "Projectile Speed",
										Default = 450,
										Min = 80,
										Max = 2000,
										Decimals = 0,
										Callback = function(cj)
											a_.CombatProjectileSpeed = _tn(cj) or 450
										end,
									})
								end
							end
							if bI("CombatRapidFire") then
								local ci = bt:AddGroupbox("Weapon, Gun & Timing", "flame")
								if bI("CombatWeaponPick") then
									ci:AddDropdown("CombatWeaponPick", {
										Text = "Combat Weapon",
										Description = "What the combat helpers equip and fight with",
										Values = b4,
										Default = "Auto (Equipped)",
										Callback = function(cj)
											if type(cj) == "string" then
												a_.CombatWeaponPick = cj
											end
										end,
									})
								end
								if bI("CombatAutoEquip") then
									ci:AddToggle("CombatAutoEquip", {
										Text = "Auto Equip Weapon",
										Default = _F,
										Callback = function(cj)
											a_.CombatAutoEquip = cj
										end,
									})
								end
								ci:AddToggle("CombatRapidFire", {
									Text = "Rapid Fire / Fast M1",
									Description = "Accelerates M1 & firearm fire rate",
									Default = _F,
									Callback = function(cj)
										a_.CombatRapidFire = cj
										bD.SyncWeaponAndToolMods()
									end,
								})
								if bI("CombatRapidDelay") then
									ci:AddSlider("CombatRapidDelay", {
										Text = "Rapid Delay (s)",
										Default = 0.05,
										Min = 0.01,
										Max = 0.40,
										Decimals = 2,
										Callback = function(cj)
											a_.CombatRapidDelay = _tn(cj) or 0.05
										end,
									})
								end
								if bI("CombatNoRecoil") then
									ci:AddToggle("CombatNoRecoil", {
										Text = "No Recoil",
										Default = _F,
										Callback = function(cj)
											a_.CombatNoRecoil = cj
											bD.SyncWeaponAndToolMods()
										end,
									})
								end
								if bI("CombatNoSpread") then
									ci:AddToggle("CombatNoSpread", {
										Text = "No Spread",
										Default = _F,
										Callback = function(cj)
											a_.CombatNoSpread = cj
											bD.SyncWeaponAndToolMods()
										end,
									})
								end
								if bI("NoSlow") then
									ci:AddToggle("NoSlow", {
										Text = "No Slow",
										Description = "Keep moving at full speed even when stunned or slowed",
										Default = _F,
										Callback = function(cj)
											a_.NoSlow = cj
											if cj then
												bC.EnsureBaseHooks()
											end
										end,
									})
								end
								if bI("AnimSpeed") then
									ci:AddToggle("AnimSpeed", {
										Text = "Anim Speed",
										Description = "Make your animations play faster or slower",
										Default = _F,
										Callback = function(cj)
											a_.AnimSpeed = cj
										end,
									})
								end
								if bI("AnimSpeedSlider") then
									ci:AddSlider("AnimSpeedSlider", {
										Text = "Anim Speed Scale",
										Default = 1.5,
										Min = 0.1,
										Max = 10,
										Decimals = 1,
										Callback = function(cj)
											a_.AnimSpeedSlider = _tn(cj) or 1.5
										end,
									})
								end
								if bI("CombatCustomFOV") then
									ci:AddToggle("CombatCustomFOV", {
										Text = "Custom Camera FOV",
										Default = _F,
										Callback = function(cj)
											a_.CombatCustomFOV = cj
										end,
									})
								end
								if bI("CombatFOVValue") then
									ci:AddSlider("CombatFOVValue", {
										Text = "Camera FOV",
										Default = 70,
										Min = 40,
										Max = 120,
										Decimals = 0,
										Callback = function(cj)
											a_.CombatFOVValue = _tn(cj) or 70
										end,
									})
								end
							end
						end
						if bA and bI("AntiKick") then
							local ci = bA:AddGroupbox("Hooks & Network Guard", "shield-check")
							ci:AddToggle("AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(cj)
									a_.AntiKick = cj
									if cj then
										if type(bM.hookmetamethod) ~= "function" then
											bK("Anti Kick", "Your executor can't block kicks", 3)
										else
											bC.EnsureBaseHooks()
										end
									end
								end,
							})
							if bI("HookErrSuppress") then
								ci:AddToggle("HookErrSuppress", {
									Text = "Suppress Error Telemetry",
									Default = _T,
									Callback = function(cj)
										a_.HookErrSuppress = cj
										if cj then
											bC.SuppressScriptContextErrors()
										else
											bC.EnableSignalBucket("ScriptContextError")
										end
									end,
								})
							end
							if bI("HookRemoteSpy") then
								ci:AddToggle("HookRemoteSpy", {
									Text = "Log Remote Traffic",
									Default = _F,
									Callback = function(cj)
										S.Remotes.LogEnabled = cj
										if cj then
											bC.EnsureBaseHooks()
										end
									end,
								})
							end
							if bI("HookGCWeaponPatch") then
								ci:AddToggle("HookGCWeaponPatch", {
									Text = "GC Weapon Stat Scanner",
									Default = _T,
									Callback = function(cj)
										a_.HookGCWeaponPatch = cj
										if not cj then
											bC.RestoreGCWeaponStats()
										end
									end,
								})
							end
							ci:AddButton({
								Text = "Rescan Remotes & GC",
								Callback = function()
									bB.ScanRemotes()
									local n = bC.ScanCombatGC(_T)
									bK("Hooks", _sf("Scanned %d weapon tables", n), 2)
								end,
							})
							ci:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Rejoins and puts you back at this spot",
								Callback = function()
									b1.SaveRejoinSpotAndRejoin()
								end,
							})
							ci:AddButton({
								Text = "Restore All Hooks",
								Callback = function()
									bC.RestoreAllHooks()
									bK("Hooks", "Restored all active hooks", 2)
								end,
							})
						end
						bJ("NoKillbricks", function(ci)
							if ci and br then
								for _, cj in _ip(br:GetDescendants()) do
									if cj:IsA("BasePart") then
										local ln = _slw(cj.Name)
										if ln:find("kill") or ln:find("lava") or ln:find("hazard") then
											bC.SuppressPartRisencb(cj)
										end
									end
								end
							else
								bC.RestoreAllRisencb()
							end
						end)
						if type(a6.bindParryWatcher) == "function" then
							local ci = a6.bindParryWatcher
							bD.BindParryWatcher = function(cj)
								ci(cj)
							end
						end
					end
					do
						bC.EnsureBaseHooks()
						_tin(S.StepHooks, {
							name = "WantedDawn_CombatStep",
							fn = function()
								bD.StepMeleeAndMovementTiming()
							end,
						})
						_tin(S.RenderHooks, {
							name = "WantedDawn_AimAndFovRender",
							fn = function(dt)
								bD.UpdateFovAndAimRender(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bD.DestroyDrawingObjects()
							local b3 = br and br.CurrentCamera
							if b3 and S.Combat.SavedFov ~= nil then
								_pc(function()
									b3.FieldOfView = S.Combat.SavedFov
								end)
								S.Combat.SavedFov = nil
							end
							b0.CancelWalkTween()
							b2.ApplyPotato(_F)
							bC.RestoreAllHooks()
							for b4 in _pr(bF) do
								bH(b4)
							end
							bX:DoCleaning()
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
					local a7 = a6.Library
					local a8 = a6.Tabs or {}
					local S = a6.S or {}
					local a9 = a6.State or {}
					local a_ = a6.safeCall or function(ba, fn, ...)
						return _pc(fn, ...)
					end
					local ba = a6.getFlag or function(bc, bd)
						if a9[bc] ~= nil then
							return a9[bc]
						end
						return bd
					end
					local bc = a6.Players or game:GetService("Players")
					local bd = a6.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local be = a6.RunService or game:GetService("RunService")
					local bf = a6.TweenService or game:GetService("TweenService")
					local bg = a6.UserInputService or game:GetService("UserInputService")
					local bh = a6.HttpService or game:GetService("HttpService")
					local bi = a6.VirtualInputManager
					local bj = a6.LocalPlayer or (bc and bc.LocalPlayer)
					local bk = a6.STYLE_TRAINERS
						or {
							"Flashstep Trainer- Midori",
							"Geppo Trainer- Sir Little Legs",
							"Kick style trainer- Juno",
							"Mysterious Trainer",
							"Rayleigh",
							"Fisherman Subclass NPC Levi",
						}
					local bl = a6.WEAPON_TRAINERS
						or {
							"Katana Trainer",
							"Dagger Trainer",
							"Hunter's Axe Trainer",
							"Chain Sword Trainer",
							"Firearm Specialist Trainer",
							"Fists Trainer",
						}
					a6.FarmExt = a6.FarmExt or {}
					local bm = a6.FarmExt
					local RT = {
						Busy = _F,
						BusyReason = nil,
						ActiveTarget = nil,
						ActiveQuest = nil,
						QuestDone = _F,
						ActiveChest = nil,
						ChestSessionStart = 0,
						BeliSessionStart = 0,
						HakiTrialRunning = _F,
						ArmamentActive = _F,
						ObservationActive = _F,
						HoldingPoneglyph = _F,
						AnnouncedPoneglyphIsland = nil,
						AnnouncedPoneglyphAt = 0,
						PoneglyphTourIndex = 1,
						LastMobStepAt = 0,
						LastBossStepAt = 0,
						LastQuestStepAt = 0,
						LastChestStepAt = 0,
						LastRobberyStepAt = 0,
						LastBountyStepAt = 0,
						LastHakiStepAt = 0,
						LastHaoStepAt = 0,
						LastStatStepAt = 0,
						LastMobilityStepAt = 0,
						LastShopStepAt = 0,
						LastSkillUsedAt = {},
						BoardWaitUntil = 0,
						LastQuestSyncAt = 0,
						CachedRace = nil,
						RemoteCache = {},
						ModuleConns = {},
						RegisteredControls = {},
						StatusText = "Idle",
					}
					local bn = {}
					local bo = {}
					local bq = {}
					local br = {}
					local bs = {}
					local bt = {}
					local bu = {}
					local bw = {}
					local bx = {}
					local by = {}
					local bz = {}
					bm.Runtime = RT
					bm.Exec = bn
					bm.Data = bo
					bm.Nav = bq
					bm.Combat = br
					bm.MobFarm = bs
					bm.Quests = bt
					bm.Loot = bu
					bm.Robbery = bw
					bm.Bounty = bx
					bm.Progression = by
					bm.Shops = bz
					do
						local bA = {
							MobSelect = "Nearest Mob",
							FarmMethod = "Teleport",
							FarmPosition = "Behind",
							FarmDistance = 4,
							FarmHeight = 2,
							FarmTweenSpeed = 120,
							FarmQuestFirst = _F,
							FarmSkipOthers = _T,
							AutoFarmMobs = _F,
							QuestTools = "Auto",
							AutoBossFarm = _F,
							AutoFarmBeli = _F,
							BeliGoal = 300000,
							AutoQuest = _F,
							QuestTypes = "Combat",
							DropOtherQuests = _F,
							AutoDeliveryCargo = _F,
							ChestFarm = _F,
							ChestRarity = "All",
							ChestAppraiser = _T,
							AutoChests = _F,
							AutoRobberyObjectives = _F,
							AutoCollectDrops = _F,
							AutoBountyHunt = _F,
							BountyMaxDistance = 4500,
							BountyWhitelist = "",
							HakiFarm = _F,
							AutoHakiQuest = _F,
							AutoHao = _F,
							HakiChoice = "Armament",
							AutoStats = _F,
							StatPick = "Strength",
							AutoSoru = _F,
							AutoGeppo = _F,
							AutoBuyBestRod = _F,
							AutoBuyBestBait = _F,
						}
						for bB, bC in _pr(bA) do
							if a9[bB] == nil then
								a9[bB] = bC
							end
							if S[bB] == nil then
								S[bB] = bC
							end
						end
						local function bB(bC)
							local bD = _rg(_G, bC)
							if bD ~= nil then
								return bD
							end
							local bE = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bE) == "function" then
								local ok, bF = _pc(bE)
								if ok and type(bF) == "table" then
									local bG = _rg(bF, bC)
									if bG ~= nil then
										return bG
									end
								end
							end
							return nil
						end
						function bn.Resolve(bC)
							return bB(bC)
						end
						function bn.FireProximityPrompt(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							local bD = bC:IsA("ProximityPrompt") and bC
								or bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bD then
								return _F
							end
							local fn = bB("fireproximityprompt")
							if type(fn) == "function" then
								local ok = _pc(fn, bD)
								if ok then
									return _T
								end
							end
							if type(a6.firePrompt) == "function" then
								return a6.firePrompt(bD)
							end
							return _F
						end
						function bn.FireClickDetector(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							local bD = bC:IsA("ClickDetector") and bC or bC:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bD then
								return _F
							end
							local fn = bB("fireclickdetector")
							if type(fn) == "function" then
								local ok = _pc(fn, bD)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bn.FireTouchInterest(bC, bD)
							if _tf(bC) ~= "Instance" or not bC:IsA("BasePart") then
								return _F
							end
							local bE = bD or bo.GetHRP()
							if not bE then
								return _F
							end
							local fn = bB("firetouchinterest")
							if type(fn) == "function" then
								local ok = _pc(function()
									fn(bE, bC, 0)
									_tkw(0.05)
									fn(bE, bC, 1)
								end)
								if ok then
									return _T
								end
							end
							return _F
						end
						function bn.GetConnections(bC)
							if bC == nil then
								return {}
							end
							local fn = bB("getconnections")
							if type(fn) ~= "function" then
								return {}
							end
							local ok, bD = _pc(fn, bC)
							if ok and type(bD) == "table" then
								return bD
							end
							return {}
						end
						function bn.IsNetworkOwner(bC)
							if _tf(bC) ~= "Instance" or not bC:IsA("BasePart") then
								return _F
							end
							local fn = bB("isnetworkowner")
							if type(fn) == "function" then
								local ok, bD = _pc(fn, bC)
								if ok then
									return bD == _T
								end
							end
							return _F
						end
						function bn.Notify(bC, bD, bE)
							if a7 and type(a7.Notify) == "function" then
								_pc(function()
									a7:Notify({ Title = bC or "Wanted: DAWN", Description = _ts(bD or ""), Time = bE
										or 3 })
								end)
							end
						end
						function bn.SetStatus(bC)
							RT.StatusText = _ts(bC or "Idle")
							local bD = a7 and a7.Options and a7.Options.FarmStatusLabel
							if type(bD) == "table" and type(bD.SetText) == "function" then
								_pc(bD.SetText, bD, "Status: " .. RT.StatusText)
							end
						end
						function bn.FindRemote(bC)
							local bD = RT.RemoteCache[bC]
							if bD and bD.Parent then
								return bD
							end
							if type(a6.findRemote) == "function" then
								local bE = a6.findRemote(bC)
								if bE then
									RT.RemoteCache[bC] = bE
									return bE
								end
							end
							if bd then
								local bE = bd:FindFirstChild("Remotes")
								if bE then
									local bF = bE:FindFirstChild(bC, _T)
									if bF and (bF:IsA("RemoteEvent") or bF:IsA("RemoteFunction")) then
										RT.RemoteCache[bC] = bF
										return bF
									end
								end
								local bF = bd:FindFirstChild(bC, _T)
								if bF and (bF:IsA("RemoteEvent") or bF:IsA("RemoteFunction")) then
									RT.RemoteCache[bC] = bF
									return bF
								end
							end
							return nil
						end
						function bn.FireRemote(bC, ...)
							local bD = bn.FindRemote(bC)
							if bD and bD:IsA("RemoteEvent") then
								local ok = a_("FarmRemote:" .. bC, bD.FireServer, bD, ...)
								return ok
							end
							if type(a6.fireRemote) == "function" then
								return a6.fireRemote(bC, ...)
							end
							return _F
						end
						function bn.InvokeRemote(bC, ...)
							local bD = bn.FindRemote(bC)
							if bD and bD:IsA("RemoteFunction") then
								local ok, bE = a_("FarmInvoke:" .. bC, bD.InvokeServer, bD, ...)
								if ok then
									return bE
								end
								return nil
							end
							if type(a6.invokeRemote) == "function" then
								return a6.invokeRemote(bC, ...)
							end
							return nil
						end
						function bn.TapKey(bC, bD)
							if type(a6.tapKey) == "function" then
								a6.tapKey(bC, bD)
								return
							end
							if bi and type(bi.SendKeyEvent) == "function" then
								_pc(function()
									bi:SendKeyEvent(_T, bC, _F, game)
									if bD and bD > 0 then
										_tkw(bD)
									end
									bi:SendKeyEvent(_F, bC, _F, game)
								end)
							end
						end
						function bn.IsFeatureEnabled(bC)
							if S.Unloaded or (a7 and a7.Unloaded) then
								return _F
							end
							return ba(bC, _F) == _T
						end
					end
					do
						local bA = {
							"Alchemist Magnus",
							"Dr. Charter",
							"Crewmaster Nate",
							"Item Appraiser",
							"Chest Appraiser",
						}
						local bB = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythical = 6 }
						local bC = { "Fisherman Subclass NPC Levi", "Rayleigh", "Mysterious Trainer" }
						local bD = {
							"Flashstep Trainer- Midori",
							"Geppo Trainer- Sir Little Legs",
							"Kick style trainer- Juno",
						}
						local bE = {
							"Foosha Village",
							"Shells Town",
							"Orange Town",
							"Syrup Village",
							"Baratie",
							"Arlong Park",
							"Loguetown",
						}
						local bF = {
							"boss",
							"captain",
							"admiral",
							"warlord",
							"emperor",
							"morgan",
							"buggy",
							"kuro",
							"krieg",
							"arlong",
							"smoker",
							"alvida",
							"elite",
							"king",
						}
						bo.AppraiserNames = bA
						bo.RarityRank = bB
						bo.MoveTrainers = bD
						bo.SubclassTrainers = bC
						function bo.GetChar()
							if not bj then
								return nil
							end
							return bj.Character
						end
						function bo.GetHRP()
							local bG = bo.GetChar()
							if not bG then
								return nil
							end
							return bG:FindFirstChild("HumanoidRootPart") or bG.PrimaryPart
						end
						function bo.GetHum()
							local bG = bo.GetChar()
							if not bG then
								return nil
							end
							return bG:FindFirstChildOfClass("Humanoid")
						end
						function bo.IsAlive()
							local bG = bo.GetHum()
							local bH = bo.GetHRP()
							return bG ~= nil and bH ~= nil and bG.Health > 0
						end
						function bo.ResolvePart(bG)
							if _tf(bG) ~= "Instance" then
								return nil
							end
							if type(a6.resolvePart) == "function" then
								return a6.resolvePart(bG)
							end
							if bG:IsA("BasePart") then
								return bG
							end
							if bG:IsA("Model") then
								return bG.PrimaryPart
									or bG:FindFirstChild("HumanoidRootPart")
									or bG:FindFirstChildWhichIsA("BasePart", _T)
							end
							return bG:FindFirstChildWhichIsA("BasePart", _T)
						end
						function bo.GetPosition(bG)
							if _tf(bG) == "Vector3" then
								return bG
							end
							if _tf(bG) == "CFrame" then
								return bG.Position
							end
							if _tf(bG) == "Instance" then
								local p = bo.ResolvePart(bG)
								if p then
									return p.Position
								end
								if bG:IsA("Model") then
									local ok, bH = _pc(bG.GetPivot, bG)
									if ok and _tf(bH) == "CFrame" then
										return bH.Position
									end
								end
							end
							return nil
						end
						function bo.GetLiveFolder()
							return workspace:FindFirstChild("Live")
						end
						function bo.GetMobKind(bG)
							if _tf(bG) ~= "Instance" then
								return ""
							end
							local bH = bG:GetAttribute("NpcName")
								or bG:GetAttribute("npcId")
								or bG:GetAttribute("EnemyName")
							if bH ~= nil and _ts(bH) ~= "" then
								return _ts(bH)
							end
							return bG.Name
						end
						function bo.IsMobModel(bG)
							if _tf(bG) ~= "Instance" or not bG:IsA("Model") then
								return _F
							end
							if bG == bo.GetChar() then
								return _F
							end
							if bc and bc:GetPlayerFromCharacter(bG) ~= nil then
								return _F
							end
							local bH = bG:FindFirstChildOfClass("Humanoid")
							local bI = bo.ResolvePart(bG)
							return bH ~= nil and bI ~= nil
						end
						function bo.IsMobFinished(bG)
							if _tf(bG) ~= "Instance" or not bG.Parent then
								return _T
							end
							local bH = bG:FindFirstChildOfClass("Humanoid")
							if not bH or bH.Health <= 0 then
								return _T
							end
							if bG:GetAttribute("Dead") == _T then
								return _T
							end
							return _F
						end
						function bo.IsMyQuestMob(bG)
							if _tf(bG) ~= "Instance" then
								return _F
							end
							local bH = bG:GetAttribute("QuestOwner")
							if bH == nil or bH == "" or not bj then
								return _T
							end
							local bI = _ts(bH)
							return bI == bj.Name or bI == _ts(bj.UserId)
						end
						function bo.IsBossMob(bG)
							if _tf(bG) ~= "Instance" then
								return _F
							end
							if
								bG:GetAttribute("IsBoss")
								or bG:GetAttribute("Boss")
								or bG:GetAttribute("SpecialElite")
								or bG:GetAttribute("WorldBoss")
							then
								return _T
							end
							local bH = bG:FindFirstChildOfClass("Humanoid")
							if bH and bH.MaxHealth >= 2500 then
								return _T
							end
							local bI = bo.GetMobKind(bG):lower()
							for _, kw in _ip(bF) do
								if bI:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bo.CollectMobs(bG)
							local bH = {}
							local bI = bo.GetLiveFolder()
							if not bI then
								return bH
							end
							for _, bJ in _ip(bI:GetChildren()) do
								if bo.IsMobModel(bJ) and not bo.IsMobFinished(bJ) then
									if not bG or bG(bJ) then
										_tin(bH, bJ)
									end
								end
							end
							return bH
						end
						function bo.GetMobKinds()
							local bG = {}
							local bH = {}
							for _, bI in _ip(bo.CollectMobs()) do
								local bJ = bo.GetMobKind(bI)
								if bJ ~= "" and not bG[bJ] then
									bG[bJ] = _T
									_tin(bH, bJ)
								end
							end
							table.sort(bH)
							_tin(bH, 1, "Nearest Mob")
							return bH
						end
						function bo.GetNearestMob(bG)
							local bH = bo.GetHRP()
							if not bH then
								return nil, nil
							end
							local bI, bJ = nil, nil
							for _, bK in _ip(bG or {}) do
								local bL = bo.ResolvePart(bK)
								if bL then
									local d = (bL.Position - bH.Position).Magnitude
									if not bJ or d < bJ then
										bJ = d
										bI = bK
									end
								end
							end
							return bI, bJ
						end
						function bo.GetIslandContainer()
							return workspace:FindFirstChild("Islands") or workspace:FindFirstChild("Map")
						end
						function bo.GetIslandMap()
							local bG = {}
							local bH = bo.GetIslandContainer()
							if bH then
								for _, bI in _ip(bH:GetChildren()) do
									local bJ = bo.GetPosition(bI)
									if bJ then
										bG[bI.Name] = bJ
									end
								end
							end
							return bG
						end
						function bo.GetIslandNames()
							local bG = {}
							local bH = {}
							for _, kn in _ip(bE) do
								bG[kn] = _T
								_tin(bH, kn)
							end
							local bI = bo.GetIslandContainer()
							if bI then
								for _, bJ in _ip(bI:GetChildren()) do
									if not bG[bJ.Name] then
										bG[bJ.Name] = _T
										_tin(bH, bJ.Name)
									end
								end
							end
							table.sort(bH)
							return bH
						end
						function bo.IslandAt(bG)
							if _tf(bG) ~= "Vector3" then
								return nil, nil
							end
							local bH, bI = nil, nil
							for bJ, bK in _pr(bo.GetIslandMap()) do
								local d = (_vn(bK.X, 0, bK.Z) - _vn(bG.X, 0, bG.Z)).Magnitude
								if not bI or d < bI then
									bI = d
									bH = bJ
								end
							end
							return bH, bI
						end
						function bo.FindNPC(bG)
							if type(bG) ~= "string" or bG == "" then
								return nil
							end
							if type(a6.findNPC) == "function" then
								local bH = a6.findNPC(bG)
								if bH then
									return bH
								end
							end
							local bH = {
								workspace:FindFirstChild("Interactions"),
								workspace:FindFirstChild("NPCs"),
								workspace:FindFirstChild("Live"),
								workspace,
							}
							local bI = bG:lower()
							for _, bJ in _ip(bH) do
								if bJ then
									local bK = bJ:FindFirstChild(bG, _T)
									if bK then
										return bK
									end
									for _, bL in _ip(bJ:GetChildren()) do
										local cl = bL.Name:lower()
										if cl:sub(1, #bI) == bI or cl:find(bI, 1, _T) then
											return bL
										end
									end
								end
							end
							return nil
						end
						function bo.GetNPCPosition(bG, bH)
							local bI = bH
							if not bI then
								local bJ = bo.GetHRP()
								bI = bJ and bJ.Position or _V3.zero
							end
							local bJ, bK = nil, nil
							local bL = { workspace:FindFirstChild("Interactions"), workspace:FindFirstChild("NPCs") }
							local bM = _ts(bG or ""):lower()
							for _, bN in _ip(bL) do
								if bN then
									for _, bO in _ip(bN:GetDescendants()) do
										if bO:IsA("Model") or bO:IsA("BasePart") then
											local ol = bO.Name:lower()
											if ol == bM or ol:sub(1, #bM) == bM then
												local p = bo.GetPosition(bO)
												if p then
													local d = (p - bI).Magnitude
													if not bK or d < bK then
														bK = d
														bJ = p
													end
												end
											end
										end
									end
								end
							end
							return bJ, bK
						end
						function bo.GetNPCPrompt(bG)
							if _tf(bG) ~= "Instance" then
								return nil
							end
							if bG:IsA("ProximityPrompt") then
								return bG
							end
							return bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
						end
						function bo.GetTrainerList()
							local bG = {}
							local bH = {}
							for _, bI in _ip({ bk, bD, bC }) do
								for _, bJ in _ip(bI) do
									if not bH[bJ] then
										bH[bJ] = _T
										_tin(bG, bJ)
									end
								end
							end
							return bG
						end
						function bo.GetWeaponTrainerList()
							local bG = {}
							for _, bH in _ip(bl) do
								_tin(bG, bH)
							end
							return bG
						end
						function bo.RaycastGround(bG, bH)
							if _tf(bG) ~= "Vector3" then
								return nil
							end
							local bI = _RP.new()
							bI.FilterType = Enum.RaycastFilterType.Exclude
							local bJ = {}
							local bK = bo.GetChar()
							if bK then
								_tin(bJ, bK)
							end
							local fx = workspace:FindFirstChild("FX")
							if fx then
								_tin(bJ, fx)
							end
							local bL = bo.GetLiveFolder()
							if bL then
								_tin(bJ, bL)
							end
							bI.FilterDescendantsInstances = bJ
							local bM = bG + _vn(0, 60, 0)
							local bN = _vn(0, -(bH or 600), 0)
							return workspace:Raycast(bM, bN, bI)
						end
						function bo.GetLandingPosition(bG)
							if _tf(bG) ~= "Vector3" then
								return nil
							end
							local bH = bo.RaycastGround(bG, 600)
							if bH and bH.Position then
								return _vn(bG.X, bH.Position.Y + 3.5, bG.Z)
							end
							return bG + _vn(0, 3, 0)
						end
						function bo.StreamAround(bG, bH)
							if _tf(bG) ~= "Vector3" then
								return _F
							end
							bn.FireRemote("StreamAround", bG)
							if bj and type(bj.RequestStreamAroundAsync) == "function" then
								_pc(bj.RequestStreamAroundAsync, bj, bG)
							end
							if bH then
								local bI = os.clock()
								while os.clock() - bI < 6 do
									if bo.RaycastGround(bG, 600) then
										return _T
									end
									_tkw(0.25)
								end
								return _F
							end
							return _T
						end
						function bo.GetPoneglyphSpawns(bG)
							local bH = workspace:FindFirstChild("PoneglyphSpawns")
							local bI = {}
							if not bH then
								return bI
							end
							if type(bG) == "string" and bG ~= "" then
								local bJ = bH:FindFirstChild(bG)
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if bK:IsA("BasePart") then
											_tin(bI, { island = bG, part = bK, pos = bK.Position })
										end
									end
								end
								return bI
							end
							for _, bJ in _ip(bH:GetDescendants()) do
								if bJ:IsA("BasePart") then
									local bK = bJ.Parent and bJ.Parent.Name or "Unknown"
									_tin(bI, { island = bK, part = bJ, pos = bJ.Position })
								end
							end
							return bI
						end
						local function bG(bH)
							if not bj then
								return 0
							end
							for _, bI in _ip(bH) do
								local bJ = bj:GetAttribute(bI)
								if _tn(bJ) then
									return _tn(bJ)
								end
							end
							local bI = {
								bj:FindFirstChild("leaderstats"),
								bj:FindFirstChild("Data"),
								bj:FindFirstChild("Stats"),
								bj:FindFirstChild("PlayerData"),
							}
							for _, bJ in _ip(bI) do
								if bJ then
									for _, bK in _ip(bH) do
										local bL = bJ:FindFirstChild(bK)
										if bL and bL:IsA("ValueBase") and _tn(bL.Value) then
											return _tn(bL.Value)
										end
									end
								end
							end
							return 0
						end
						local function bH(bI, bJ)
							if not bj then
								return bJ
							end
							for _, bK in _ip(bI) do
								local bL = bj:GetAttribute(bK)
								if bL ~= nil and _ts(bL) ~= "" then
									return _ts(bL)
								end
							end
							local bK = {
								bj:FindFirstChild("leaderstats"),
								bj:FindFirstChild("Data"),
								bj:FindFirstChild("Stats"),
								bj:FindFirstChild("PlayerData"),
							}
							for _, bL in _ip(bK) do
								if bL then
									for _, bM in _ip(bI) do
										local bN = bL:FindFirstChild(bM)
										if bN and bN:IsA("ValueBase") and bN.Value ~= nil and _ts(bN.Value) ~= "" then
											return _ts(bN.Value)
										end
									end
								end
							end
							return bJ
						end
						function bo.GetLevel()
							return bG({ "Level", "level", "Lvl" })
						end
						function bo.GetBeli()
							return bG({ "Beli", "beli", "Money", "Cash", "Gold" })
						end
						function bo.GetBounty(bI)
							local bJ = bI or bj
							if not bJ then
								return 0
							end
							local bK = bJ:GetAttribute("Bounty")
								or bJ:GetAttribute("bounty")
								or bJ:GetAttribute("Wanted")
							if _tn(bK) then
								return _tn(bK)
							end
							local ls = bJ:FindFirstChild("leaderstats")
								or bJ:FindFirstChild("Data")
								or bJ:FindFirstChild("Stats")
							if ls then
								local bv = ls:FindFirstChild("Bounty")
									or ls:FindFirstChild("bounty")
									or ls:FindFirstChild("Wanted")
								if bv and bv:IsA("ValueBase") and _tn(bv.Value) then
									return _tn(bv.Value)
								end
							end
							return 0
						end
						function bo.GetRank()
							return bH({ "Rank", "rank", "DawnRepName", "Title" }, "-")
						end
						function bo.GetAffiliation(bI)
							local bJ = bI or bj
							if not bJ then
								return "Neutral"
							end
							local bK = bJ:GetAttribute("DawnAffiliation")
								or bJ:GetAttribute("Faction")
								or bJ:GetAttribute("faction")
							if bK ~= nil and _ts(bK) ~= "" then
								return _ts(bK)
							end
							return "Neutral"
						end
						function bo.GetStatPoints()
							return bG({ "SkillPoints", "StatPoints", "statPoints", "Points", "SP" })
						end
						function bo.GetRace()
							if RT.CachedRace then
								return RT.CachedRace
							end
							local bI = bH({ "Race", "race" }, nil)
							if bI then
								RT.CachedRace = bI
								return bI
							end
							local bJ = bn.InvokeRemote("GetRace")
							if bJ ~= nil and _ts(bJ) ~= "" then
								RT.CachedRace = _ts(bJ)
								return RT.CachedRace
							end
							return "?"
						end
						function bo.HasSkill(bI)
							if not bj then
								return _F
							end
							local bJ = bI .. "Unlocked"
							if bj:GetAttribute(bJ) == _T or bj:GetAttribute(bI) == _T then
								return _T
							end
							local bK = bo.GetChar()
							if bK and (bK:GetAttribute(bJ) == _T or bK:FindFirstChild(bI)) then
								return _T
							end
							local bp = bj:FindFirstChild("Backpack")
							if bp and bp:FindFirstChild(bI) then
								return _T
							end
							return _F
						end
						function bo.GetHakiProgress()
							local bI = bn.InvokeRemote("GetHakiProgress")
							if type(bI) == "table" then
								return bI
							end
							local bJ = bG({ "HakiEXP", "hakiExp", "HakiExp" })
							local bK = bj and (bj:GetAttribute("PendingTrial") == _T) or _F
							return { exp = bJ, maxExp = 100, pendingTrial = bK }
						end
						function bo.GetWeaponTools()
							local bI = {}
							local bJ = {}
							local function bK(bL)
								if not bL then
									return
								end
								for _, bM in _ip(bL:GetChildren()) do
									if bM:IsA("Tool") and not bJ[bM.Name] then
										local bN = bM.Name:lower()
										if
											not bN:find("rod", 1, _T)
											and not bN:find("chest", 1, _T)
											and not bN:find("poneglyph", 1, _T)
										then
											bJ[bM.Name] = _T
											_tin(bI, bM)
										end
									end
								end
							end
							bK(bo.GetChar())
							bK(bj and bj:FindFirstChild("Backpack"))
							return bI
						end
						function bo.GetWeaponToolNames()
							local bI = { "Auto" }
							for _, t in _ip(bo.GetWeaponTools()) do
								_tin(bI, t.Name)
							end
							return bI
						end
					end
					do
						function bq.CancelTween()
							if type(a6.cancelActiveTween) == "function" then
								a6.cancelActiveTween()
							end
							if RT.ActiveFarmTween then
								_pc(function()
									RT.ActiveFarmTween:Cancel()
								end)
								RT.ActiveFarmTween = nil
							end
						end
						function bq.ComputeSpotCFrame(bA, bB, bC, bD)
							local bE = bo.ResolvePart(bA)
							if not bE then
								return nil
							end
							local bF = bE.Position
							local bG = bB or ba("FarmPosition", "Behind")
							local bH = _tn(bC or ba("FarmDistance", 4)) or 4
							local bI = _tn(bD or ba("FarmHeight", 2)) or 2
							local bJ
							if bG == "Above" then
								bJ = _vn(0, _ma(bH) + bI, 0)
							elseif bG == "Below" then
								bJ = _vn(0, -(_ma(bH) + 2), 0)
							elseif bG == "In Front" then
								bJ = bE.CFrame.LookVector * bH + _vn(0, bI, 0)
							else
								bJ = -bE.CFrame.LookVector * bH + _vn(0, bI, 0)
							end
							return _CF.lookAt(bF + bJ, bF)
						end
						function bq.TeleportTo(cf)
							local bA = bo.GetHRP()
							if not bA or not cf then
								return _F
							end
							bq.CancelTween()
							local bB = _tf(cf) == "Vector3" and _cf(cf) or cf
							bA.AssemblyLinearVelocity = _V3.zero
							bA.AssemblyAngularVelocity = _V3.zero
							bA.CFrame = bB
							return _T
						end
						function bq.TweenTo(cf, bA)
							local bB = bo.GetHRP()
							if not bB or not cf then
								return _F
							end
							local bC = _tf(cf) == "Vector3" and _cf(cf) or cf
							local bD = (bC.Position - bB.Position).Magnitude
							if bD < 4 then
								return bq.TeleportTo(bC)
							end
							local bE = _mx(_tn(bA or ba("FarmTweenSpeed", 120)) or 120, 15)
							local bF = _mc(bD / bE, 0.05, 10)
							bq.CancelTween()
							bB.AssemblyLinearVelocity = _V3.zero
							bB.AssemblyAngularVelocity = _V3.zero
							local bG = bf:Create(bB, _tw(bF, Enum.EasingStyle.Linear), { CFrame = bC })
							RT.ActiveFarmTween = bG
							bG:Play()
							return _T
						end
						function bq.Go(bA, bB, bC, bD)
							local bE = bo.GetHRP()
							if not bE or not bA then
								return _F
							end
							local bF = _tf(bA) == "CFrame" and bA.Position or bA
							local bG
							if _tf(bA) == "CFrame" then
								bG = bA
							elseif _tf(bB) == "Vector3" then
								bG = _CF.lookAt(bF, _vn(bB.X, bF.Y, bB.Z))
							else
								bG = _cf(bF) * bE.CFrame.Rotation
							end
							local bH = (bF - bE.Position).Magnitude
							if bH > 250 then
								bo.StreamAround(bF, _F)
							end
							local bI = bC or ba("FarmMethod", "Teleport")
							if bI == "Tween" then
								bq.TweenTo(bG)
								if bD and RT.ActiveFarmTween then
									local bJ = os.clock()
									while
										RT.ActiveFarmTween
										and RT.ActiveFarmTween.PlaybackState == Enum.PlaybackState.Playing
									do
										if S.Unloaded or (a7 and a7.Unloaded) or os.clock() - bJ > 12 then
											break
										end
										_tkw(0.05)
									end
								end
								return _T
							else
								return bq.TeleportTo(bG)
							end
						end
						function bq.ToIsland(bA)
							local bB = bo.GetIslandMap()
							local bC = bB[bA]
							if bC then
								bo.StreamAround(bC, _T)
								local bD = bo.GetLandingPosition(bC)
								return bq.Go(bD, nil, "Teleport")
							end
							return _F
						end
						function bq.ToNPC(bA)
							local bB = bo.FindNPC(bA)
							if bB then
								local ok, bC = _pc(function()
									return bB:GetPivot()
								end)
								if ok and _tf(bC) == "CFrame" then
									local bD = (bC * _cf(0, 0, -4)).Position
									bq.Go(bD, bC.Position, "Teleport")
									return bB
								end
								local bD = bo.ResolvePart(bB)
								if bD then
									bq.Go(bD.Position + _vn(0, 3, 4), bD.Position, "Teleport")
									return bB
								end
							end
							local bC = bo.GetNPCPosition(bA)
							if bC then
								bo.StreamAround(bC, _T)
								bq.Go(bC + _vn(0, 3, 4), bC, "Teleport")
								return bo.FindNPC(bA)
							end
							return nil
						end
						function bq.HoldTarget(bA)
							if not bA or not bA.Parent then
								return _F
							end
							local bB = bo.ResolvePart(bA)
							local bC = bo.GetHRP()
							if not bB or not bC then
								return _F
							end
							local bD = bq.ComputeSpotCFrame(bA)
							if not bD then
								return _F
							end
							local bE = _CF.lookAt(bD.Position, bB.Position)
							local bF = (bD.Position - bC.Position).Magnitude
							local bG = ba("FarmMethod", "Teleport")
							if bG == "Tween" and bF > 28 then
								bq.TweenTo(bE)
							else
								bC.CFrame = bE
								bC.AssemblyLinearVelocity = _V3.zero
								bC.AssemblyAngularVelocity = _V3.zero
							end
							return _T
						end
						function br.EquipBestWeapon()
							local bA = bo.GetChar()
							local bB = bo.GetHum()
							if not bA or not bB or bB.Health <= 0 then
								return nil
							end
							local bC = _ts(ba("QuestTools", "Auto") or "Auto")
							local bD = bA:FindFirstChildOfClass("Tool")
							if bC ~= "Auto" and bC ~= "" then
								if bD and bD.Name == bC then
									return bD
								end
								local bp = bj and bj:FindFirstChild("Backpack")
								local bE = bp and bp:FindFirstChild(bC)
								if bE and bE:IsA("Tool") then
									_pc(bB.EquipTool, bB, bE)
									return bE
								end
							end
							if bD then
								local l = bD.Name:lower()
								if
									not l:find("rod", 1, _T)
									and not l:find("chest", 1, _T)
									and not l:find("poneglyph", 1, _T)
								then
									return bD
								end
							end
							local bE = bo.GetWeaponTools()
							if #bE > 0 then
								_pc(bB.EquipTool, bB, bE[1])
								return bE[1]
							end
							return bD
						end
						function br.Interact(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							if bn.FireProximityPrompt(bA) then
								return _T
							end
							if bn.FireClickDetector(bA) then
								return _T
							end
							local bB = bA:IsA("TouchTransmitter") and bA.Parent
								or bA:FindFirstChildWhichIsA("TouchTransmitter", _T)
							if bB then
								local bC = bB:IsA("BasePart") and bB or bB.Parent
								if bC and bC:IsA("BasePart") then
									if bn.FireTouchInterest(bC) then
										return _T
									end
								end
							end
							bn.TapKey(Enum.KeyCode.E, 0.12)
							return _F
						end
						function br.TriggerAttack(bA)
							local bB = bo.GetHRP()
							if not bB then
								return
							end
							if bA and bA.Parent then
								local bC = bo.ResolvePart(bA)
								local bD = bA:FindFirstChildOfClass("Humanoid")
								if bC and ba("KillAuraFace", _T) then
									bB.CFrame =
										_CF.lookAt(bB.Position, _vn(bC.Position.X, bB.Position.Y, bC.Position.Z))
								end
								if
									bD
									and ba("InstaKill", _F)
									and bD.MaxHealth > 0
									and bD.Health <= bD.MaxHealth * 0.85
								then
									_pc(function()
										bD.Health = 0
									end)
								end
								if ba("KillAuraGrip", _F) and bA:GetAttribute("Knocked") then
									if not bn.FireRemote("Grip", bA) then
										bn.TapKey(Enum.KeyCode.B, 0.05)
									end
									return
								end
							end
							local bC = br.EquipBestWeapon()
							if not bn.FireRemote("M1") then
								if bC and type(bC.Activate) == "function" then
									_pc(bC.Activate, bC)
								elseif bi and type(bi.SendMouseButtonEvent) == "function" then
									_pc(function()
										bi:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
										bi:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
									end)
								end
							end
							local bD = os.clock()
							local bE = {
								{ key = Enum.KeyCode.Z, cd = 4.5, remoteArg = "Skill1" },
								{ key = Enum.KeyCode.X, cd = 6.5, remoteArg = "Skill2" },
								{ key = Enum.KeyCode.C, cd = 8.5, remoteArg = "Skill3" },
							}
							for _, sk in _ip(bE) do
								local bF = RT.LastSkillUsedAt[sk.remoteArg] or 0
								if bD - bF >= sk.cd then
									RT.LastSkillUsedAt[sk.remoteArg] = bD
									if bC then
										bn.FireRemote("UseSkill", bC.Name .. " " .. sk.remoteArg)
									end
									bn.TapKey(sk.key, 0.04)
									break
								end
							end
						end
						function br.KillOne(bA, bB, bC)
							if not bA or not bA.Parent then
								return _F
							end
							RT.ActiveTarget = bA
							local bD = os.clock() + (bC or 45)
							local bE = bo.ResolvePart(bA)
							if bE then
								local bF = bq.ComputeSpotCFrame(bA)
								if bF then
									bq.Go(bF, bE.Position)
								end
							end
							while os.clock() < bD do
								if S.Unloaded or (a7 and a7.Unloaded) then
									break
								end
								if type(bB) == "function" and bB() then
									break
								end
								if not bo.IsAlive() or bo.IsMobFinished(bA) then
									break
								end
								bq.HoldTarget(bA)
								br.TriggerAttack(bA)
								_tkw(0.12)
							end
							local bF = bo.IsMobFinished(bA)
							if RT.ActiveTarget == bA then
								RT.ActiveTarget = nil
							end
							return bF
						end
					end
					do
						function bs.PickTarget(bA)
							local bB = {}
							local bC = _F
							if type(bA) == "string" then
								if bA ~= "" and bA ~= "Nearest Mob" and bA ~= "All" then
									bB[bA] = _T
									bC = _T
								end
							elseif type(bA) == "table" then
								for k, v in _pr(bA) do
									if type(k) == "number" and type(v) == "string" then
										if v ~= "" and v ~= "Nearest Mob" and v ~= "All" then
											bB[v] = _T
											bC = _T
										end
									elseif type(k) == "string" and v == _T then
										if k ~= "" and k ~= "Nearest Mob" and k ~= "All" then
											bB[k] = _T
											bC = _T
										end
									end
								end
							end
							local bD = ba("FarmSkipOthers", _T)
							local bE = bo.CollectMobs(function(bF)
								if bD and bF:GetAttribute("QuestOwner") and not bo.IsMyQuestMob(bF) then
									return _F
								end
								if not bC then
									return _T
								end
								return bB[bo.GetMobKind(bF)] == _T
							end)
							if ba("FarmQuestFirst", _F) and #bE > 0 then
								local bF = {}
								for _, bG in _ip(bE) do
									if bG:GetAttribute("QuestOwner") and bo.IsMyQuestMob(bG) then
										_tin(bF, bG)
									end
								end
								if #bF > 0 then
									bE = bF
								end
							end
							return bo.GetNearestMob(bE)
						end
						function bs.PickBossTarget()
							local bA = bo.CollectMobs(function(bB)
								return bo.IsBossMob(bB)
							end)
							return bo.GetNearestMob(bA)
						end
						function bs.GoToSelectedMob()
							local bA = ba("MobSelect", "Nearest Mob")
							local bB = bs.PickTarget(bA)
							if not bB then
								bn.Notify("Mob TP", "None of those are loaded nearby", 3)
								return _F
							end
							local bC = bo.ResolvePart(bB)
							local bD = bq.ComputeSpotCFrame(bB, "Behind", 4, 0)
							if bD and bC then
								return bq.Go(bD, bC.Position, "Teleport")
							end
							return _F
						end
						function bs.StepMobFarm(bA)
							if not bn.IsFeatureEnabled("AutoFarmMobs") then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bA - RT.LastMobStepAt < 0.12 then
								return
							end
							RT.LastMobStepAt = bA
							if bn.IsFeatureEnabled("AutoChests") and not bn.IsFeatureEnabled("AutoQuest") then
								local bB = bu.CollectMapChests(ba("ChestRarity", "All"))
								if #bB > 0 then
									bu.OpenSingleChest()
									return
								end
							end
							local bB = ba("MobSelect", "Nearest Mob")
							local bC = bs.PickTarget(bB)
							if bC then
								bn.SetStatus("Farming " .. bo.GetMobKind(bC))
								bq.HoldTarget(bC)
								br.TriggerAttack(bC)
							else
								bn.SetStatus("Waiting for targets to spawn")
							end
						end
						function bs.StepBossFarm(bA)
							if not bn.IsFeatureEnabled("AutoBossFarm") then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bA - RT.LastBossStepAt < 0.14 then
								return
							end
							RT.LastBossStepAt = bA
							local bB = bs.PickBossTarget()
							if bB then
								bn.SetStatus("Fighting Boss: " .. bo.GetMobKind(bB))
								bq.HoldTarget(bB)
								br.TriggerAttack(bB)
							end
						end
						function bs.RunBeliFarm(bA, bB)
							if RT.Busy then
								return _F
							end
							RT.Busy = _T
							RT.BusyReason = "Farming Beli"
							local bC = _tn(bA or ba("BeliGoal", 300000)) or 300000
							local bD = os.clock() + (bB or 600)
							bn.SetStatus("Farming Beli")
							local ok = _pc(function()
								while os.clock() < bD do
									if S.Unloaded or (a7 and a7.Unloaded) then
										break
									end
									if bo.GetBeli() >= bC then
										break
									end
									if
										not bn.IsFeatureEnabled("AutoFarmBeli")
										and not bn.IsFeatureEnabled("AutoSoru")
										and not bn.IsFeatureEnabled("AutoGeppo")
									then
										break
									end
									local bE = bs.PickTarget({})
									if bE then
										br.KillOne(bE, function()
											return bo.GetBeli() >= bC or S.Unloaded
										end, 45)
									else
										_tkw(1)
									end
								end
							end)
							RT.Busy = _F
							RT.BusyReason = nil
							return ok and bo.GetBeli() >= bC
						end
					end
					do
						local bA = {
							Combat = _T,
							Kill = _T,
							Boss = _T,
							KillBoss = _T,
							Fishing = _T,
							Fish = _T,
							Delivery = _T,
							Deliver = _T,
							Bounty = _T,
						}
						function bt.SyncFromPayload(bB)
							if type(bB) ~= "table" then
								return
							end
							if bB.suggest or bB.warn then
								return
							end
							if bB.completed or bB.done or bB.finished or bB.amorngvg then
								RT.QuestDone = _T
								RT.ActiveQuest = nil
								return
							end
							RT.ActiveQuest = bB
							RT.QuestDone = _F
						end
						function bt.GetProgress()
							local q = RT.ActiveQuest
							if type(q) ~= "table" then
								return 0, 1
							end
							local bB = _tn(q.progress or q.count or q.current or q.tvkcvaww) or 0
							local bC = _tn(q.amount or q.required or q.goal or q.max) or 1
							return bB, _mx(bC, 1)
						end
						function bt.IsDone()
							if RT.QuestDone then
								return _T
							end
							if RT.ActiveQuest ~= nil then
								local bB, bC = bt.GetProgress()
								return bB >= bC
							end
							return _F
						end
						function bt.GetMarker()
							local q = RT.ActiveQuest
							if type(q) ~= "table" then
								return nil, nil
							end
							local bB = q.marker or q.dgk or q.pos or q.location
							if type(bB) == "table" and bB.x and bB.y and bB.z then
								return _vn(_tn(bB.x) or 0, _tn(bB.y) or 0, _tn(bB.z) or 0), bB.island
							end
							if _tf(bB) == "Vector3" then
								return bB, q.island
							end
							return nil, q.island
						end
						function bt.GetAllowedTypes()
							local bB = ba("QuestTypes", "Combat")
							local bC = {}
							if type(bB) == "string" then
								bC[bB] = _T
							elseif type(bB) == "table" then
								for k, v in _pr(bB) do
									if type(k) == "number" and type(v) == "string" then
										bC[v] = _T
									elseif type(k) == "string" and v == _T then
										bC[k] = _T
									end
								end
							end
							if bC.Combat then
								bC.Kill = _T
							end
							if bC.Boss then
								bC.KillBoss = _T
							end
							if bC.Fishing then
								bC.Fish = _T
							end
							if bC.Delivery then
								bC.Deliver = _T
							end
							return bC
						end
						function bt.FindNearestBoard()
							local bB = bo.GetHRP()
							local bC = bB and bB.Position or _V3.zero
							local bD = {
								workspace:FindFirstChild("Interactions"),
								workspace:FindFirstChild("QuestBoards"),
								workspace,
							}
							local bE, bF, bG = nil, nil, nil
							for _, bH in _ip(bD) do
								if bH then
									for _, bI in _ip(bH:GetDescendants()) do
										local bJ = bI.Name:lower()
										if bJ:find("questboard", 1, _T) or bJ:find("quest board", 1, _T) then
											local bK = bo.GetPosition(bI)
											if bK then
												local d = (bK - bC).Magnitude
												if not bG or d < bG then
													bG = d
													bE = bI
													bF = bo.GetNPCPrompt(bI)
												end
											end
										end
									end
									if bE then
										break
									end
								end
							end
							return bE, bF
						end
						function bt.GoToBoard()
							local bB, bC = bt.FindNearestBoard()
							if not bB then
								bn.Notify("Quest Board", "No board loaded nearby", 3)
								return nil, nil
							end
							local bD = bo.GetPosition(bB)
							if bD then
								bq.Go(bD + _vn(0, 2, 5), bD, "Teleport")
								_tkw(0.35)
								if bC then
									bn.FireProximityPrompt(bC)
								end
							end
							return bB, bC
						end
						function bt.FetchBoardQuests()
							local bB = bn.InvokeRemote("GetBoard")
							if type(bB) ~= "table" then
								bB = bn.InvokeRemote("QuestBoard", "GetBoard")
							end
							if type(bB) ~= "table" then
								bB = bn.InvokeRemote("QuestBoard", "Sync")
							end
							if type(bB) == "table" then
								if type(bB.quests) == "table" then
									return bB.quests
								end
								if type(bB.yppsde) == "table" then
									return bB.yppsde
								end
								return bB
							end
							return {}
						end
						function bt.PickBestQuest(bB)
							if type(bB) ~= "table" then
								return nil
							end
							local bC = bt.GetAllowedTypes()
							local bD, bE = nil, nil
							for _, q in _ip(bB) do
								if type(q) == "table" then
									local bF = _ts(q.objectiveType or q.type or "Combat")
									if (bC[bF] or bC.All) and bA[bF] then
										local bG = _tn(q.rewardEXP or q.exp or 0) or 0
										if not bD or bG > bD then
											bD = bG
											bE = q
										end
									end
								end
							end
							return bE
						end
						function bt.AcceptQuest(bB)
							if type(bB) ~= "table" then
								return _F
							end
							local bC = bB.id or bB.questId or bB.name
							local bD = bn.InvokeRemote("QuestBoard", "Accept", bC)
							if bD == nil then
								bD = bn.InvokeRemote("QuestBoard", "Take", bC)
							end
							if bD == _F then
								bn.SetStatus("Board changed, trying again")
								return _F
							end
							if type(bD) == "table" then
								bt.SyncFromPayload(bD)
							else
								bt.SyncFromPayload(bB)
							end
							return _T
						end
						function bt.AbandonQuest()
							bn.FireRemote("QuestAbandon")
							bn.InvokeRemote("QuestBoard", "Abandon")
							RT.ActiveQuest = nil
							RT.QuestDone = _F
						end
						function bt.TurnInQuest()
							bn.SetStatus("Turning in")
							local bB, bC = bt.FindNearestBoard()
							if bB then
								local bD = bo.GetPosition(bB)
								if bD then
									bq.Go(bD + _vn(0, 2, 5), bD, "Teleport")
									_tkw(0.3)
								end
								if bC then
									bn.FireProximityPrompt(bC)
									_tkw(0.25)
								end
							end
							bn.InvokeRemote("QuestBoard", "TurnIn")
							bn.InvokeRemote("QuestBoard", "Complete")
							bn.FireRemote("QuestSync")
							RT.ActiveQuest = nil
							RT.QuestDone = _F
							return _T
						end
						function bt.GoToMarker()
							local bB, bC = bt.GetMarker()
							if not bB then
								if type(bC) == "string" and bC ~= "" then
									return bq.ToIsland(bC)
								end
								bn.Notify("Quests", "Your quest has no marker", 3)
								return _F
							end
							bo.StreamAround(bB, _T)
							return bq.Go(bo.GetLandingPosition(bB), nil)
						end
						function bt.ExecuteObjective()
							local q = RT.ActiveQuest
							if type(q) ~= "table" then
								return
							end
							local bB = _ts(q.objectiveType or q.type or "Combat")
							local bC, bD = bt.GetMarker()
							local bE = bo.GetHRP()
							if bB == "Fishing" or bB == "Fish" then
								bn.SetStatus("Fishing for the quest")
								if bC and bE and (bC - bE.Position).Magnitude > 60 then
									bo.StreamAround(bC, _T)
									bq.Go(bo.GetLandingPosition(bC))
									_tkw(0.6)
								end
								local bF = bo.GetChar()
								local bG = bF and bF:FindFirstChildOfClass("Tool")
								if not (bG and bG.Name:lower():find("rod", 1, _T)) then
									local bp = bj and bj:FindFirstChild("Backpack")
									local bH = bo.GetHum()
									if bp and bH then
										for _, bI in _ip(bp:GetChildren()) do
											if bI:IsA("Tool") and bI.Name:lower():find("rod", 1, _T) then
												_pc(bH.EquipTool, bH, bI)
												break
											end
										end
									end
								end
								bn.FireRemote("FishingRod", "Cast")
								_tkw(0.35)
								bn.FireRemote("FishingRod", "Reel")
								return
							end
							if bB == "Delivery" or bB == "Deliver" then
								local bF = q.targetNpc or q.npc or q.receiver
								if bF then
									bn.SetStatus("Delivering to " .. _ts(bF))
									local bG = bq.ToNPC(_ts(bF))
									if bG then
										_tkw(0.35)
										br.Interact(bG)
										bn.InvokeRemote("QuestBoard", "Deliver")
									end
									return
								elseif bC then
									bo.StreamAround(bC, _T)
									bq.Go(bo.GetLandingPosition(bC))
									return
								end
							end
							if bC and bE and (bC - bE.Position).Magnitude > 60 then
								bo.StreamAround(bC, _T)
								bq.Go(bo.GetLandingPosition(bC))
								_tkw(0.4)
							elseif not bC and type(bD) == "string" and bD ~= "" then
								local bF = bE and bo.IslandAt(bE.Position)
								if bF ~= bD then
									bq.ToIsland(bD)
									_tkw(0.5)
								end
							end
							local bF = q.targetMob or q.targetName or q.mobName
							local bG = bF and bs.PickTarget(_ts(bF)) or bs.PickTarget({})
							if bG then
								local bH, bI = bt.GetProgress()
								bn.SetStatus(_sf("Fighting %s (%d/%d)", bo.GetMobKind(bG), bH, bI))
								bq.HoldTarget(bG)
								br.TriggerAttack(bG)
							else
								bn.SetStatus("Waiting for targets to spawn")
							end
						end
						function bt.StepAutoQuest(bB)
							if not bn.IsFeatureEnabled("AutoQuest") then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bB - RT.LastQuestStepAt < 0.2 then
								return
							end
							RT.LastQuestStepAt = bB
							if bB - RT.LastQuestSyncAt >= 2.0 then
								RT.LastQuestSyncAt = bB
								local bC = bn.InvokeRemote("QuestBoard", "Sync")
								if type(bC) == "table" then
									bt.SyncFromPayload(bC)
								end
							end
							if bt.IsDone() then
								bt.TurnInQuest()
								return
							end
							if RT.ActiveQuest and ba("DropOtherQuests", _F) then
								local bC = bt.GetAllowedTypes()
								local bD = _ts(RT.ActiveQuest.objectiveType or RT.ActiveQuest.type or "Combat")
								if not bC[bD] and not bC.All then
									bn.SetStatus("Dropping " .. bD)
									bt.AbandonQuest()
									return
								end
							end
							if not RT.ActiveQuest then
								if bB < RT.BoardWaitUntil then
									bn.SetStatus("Waiting for the board")
									return
								end
								bt.GoToBoard()
								local bC = bt.FetchBoardQuests()
								local bD = bt.PickBestQuest(bC)
								if bD then
									if not bt.AcceptQuest(bD) then
										RT.BoardWaitUntil = bB + 2.5
									end
								else
									RT.BoardWaitUntil = bB + 3.0
									bn.SetStatus("Waiting for the board")
								end
								return
							end
							bt.ExecuteObjective()
						end
						function bt.BindQuestListeners()
							local bB = bn.FindRemote("QuestSync")
							if bB and bB:IsA("RemoteEvent") and not RT.ModuleConns.QuestSync then
								RT.ModuleConns.QuestSync = bB.OnClientEvent:Connect(function(bC)
									if type(bC) == "table" then
										bt.SyncFromPayload(bC)
									end
								end)
							end
						end
					end
					do
						local bA = {
							"safe",
							"vault",
							"atm",
							"register",
							"bank",
							"heist",
							"rob",
							"crate",
							"cargo",
							"supply",
							"drop",
							"stash",
							"moneybag",
							"lootbag",
						}
						local bB = { "dropoff", "drop_off", "deliver", "fence", "smuggler", "broker", "buyer" }
						function bu.GetChestRarity(bC)
							if _tf(bC) ~= "Instance" then
								return "Common"
							end
							local bD = bC:GetAttribute("Rarity")
								or bC:GetAttribute("ChestRarity")
								or bC:GetAttribute("Tier")
							if bD ~= nil and _ts(bD) ~= "" then
								return _ts(bD)
							end
							local bE = bC.Name:lower()
							for bF in _pr(bo.RarityRank) do
								if bE:find(bF:lower(), 1, _T) then
									return bF
								end
							end
							return "Common"
						end
						function bu.MatchesRarity(bC, bD)
							local bE = bD or ba("ChestRarity", "All")
							if bE == "All" or bE == "" or bE == nil then
								return _T
							end
							local bF = bu.GetChestRarity(bC)
							if type(bE) == "table" then
								return bE[bF] == _T
							end
							if bF == bE then
								return _T
							end
							local bG = bo.RarityRank[bF] or 1
							local bH = bo.RarityRank[_ts(bE)]
							if bH then
								return bG >= bH
							end
							return _F
						end
						function bu.CollectMapChests(bC)
							local bD = {}
							local fx = workspace:FindFirstChild("FX")
							local bE = (fx and fx:FindFirstChild("Chests")) or workspace:FindFirstChild("Chests")
							if not bE then
								return bD
							end
							for _, ch in _ip(bE:GetChildren()) do
								if not ch:GetAttribute("LootClaimed") and not ch:GetAttribute("DawnChestOpen") then
									local bF = ch:FindFirstChild("Carrier")
									local bG = (not bF) or not bF.Value or (bF.Value == bj)
									if bG and bu.MatchesRarity(ch, bC) then
										_tin(bD, ch)
									end
								end
							end
							return bD
						end
						function bu.GetCarriedChest()
							local bC = bo.GetChar()
							if bC then
								local bD = bC:FindFirstChild("Chest")
								if bD and bD:IsA("ObjectValue") and bD.Value then
									return bD.Value
								end
								for _, bE in _ip(bC:GetChildren()) do
									if bE:IsA("Tool") and bE.Name:lower():find("chest", 1, _T) then
										return bE
									end
								end
							end
							for _, ch in _ip(bu.CollectMapChests("All")) do
								local bD = ch:FindFirstChild("Carrier")
								if bD and bD.Value == bj then
									return ch
								end
							end
							return nil
						end
						function bu.FindNearestAppraiser(bC)
							local bD = bC
							if not bD then
								local bE = bo.GetHRP()
								bD = bE and bE.Position or _V3.zero
							end
							local bE, bF, bG, bH = nil, nil, nil, nil
							for _, bI in _ip(bo.AppraiserNames) do
								local bJ = bo.FindNPC(bI)
								local bK = bJ and bo.GetPosition(bJ) or bo.GetNPCPosition(bI, bD)
								if bK then
									local d = (bK - bD).Magnitude
									if not bH or d < bH then
										bH = d
										bE = bI
										bF = bJ
										bG = bK
									end
								end
							end
							return bE, bF, bG
						end
						function bu.DeliverCarriedChest()
							local bC = os.clock()
							while os.clock() - bC < 240 do
								if S.Unloaded or (a7 and a7.Unloaded) then
									return _F
								end
								local bD = bu.GetCarriedChest()
								if not bD then
									return _T
								end
								local bE, bF, bG = bu.FindNearestAppraiser()
								if bE then
									bn.SetStatus("Taking the chest to an appraiser")
									local bH = bq.ToNPC(bE)
									local bI = bH or bF
									if bI then
										_tkw(0.35)
										br.Interact(bI)
										bn.FireRemote("AppraiseChest", bD)
										bn.InvokeRemote("ChestAppraiser", bD)
									elseif bG then
										bo.StreamAround(bG, _T)
										bq.Go(bG + _vn(0, 3, 4), bG, "Teleport")
									end
								end
								_tkw(1.0)
							end
							return bu.GetCarriedChest() == nil
						end
						function bu.OpenSingleChest()
							if ba("ChestAppraiser", _T) and bu.GetCarriedChest() then
								return bu.DeliverCarriedChest()
							end
							local bC = bu.CollectMapChests(ba("ChestRarity", "All"))
							if #bC == 0 then
								return _F
							end
							local bD = bo.GetHRP()
							local bE, bF = bC[1], math.huge
							if bD then
								for _, ch in _ip(bC) do
									local p = bo.GetPosition(ch)
									if p then
										local d = (p - bD.Position).Magnitude
										if d < bF then
											bF = d
											bE = ch
										end
									end
								end
							end
							local bG = bo.GetPosition(bE)
							if not bG then
								return _F
							end
							local bH = bo.IslandAt(bG)
							bn.SetStatus(bH and ("Looking for a chest on " .. bH) or "Picking up a chest")
							bo.StreamAround(bG, _F)
							bq.Go(bG + _vn(0, 3, 2), bG, "Teleport")
							_tkw(0.25)
							br.Interact(bE)
							_tkw(0.35)
							if ba("ChestAppraiser", _T) and bu.GetCarriedChest() then
								return bu.DeliverCarriedChest()
							end
							return _T
						end
						function bu.StepChestFarm(bC)
							if not bn.IsFeatureEnabled("ChestFarm") then
								RT.ChestSessionStart = 0
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if RT.ChestSessionStart == 0 then
								RT.ChestSessionStart = bC
							end
							if bC - RT.ChestSessionStart > 300 then
								RT.ChestSessionStart = bC
							end
							if bC - RT.LastChestStepAt < 0.65 then
								return
							end
							RT.LastChestStepAt = bC
							bu.OpenSingleChest()
						end
						function bw.IsObjectiveClaimed(bC)
							if _tf(bC) ~= "Instance" or not bC.Parent then
								return _T
							end
							local bD = {
								"Robbed",
								"Looted",
								"Opened",
								"Claimed",
								"Collected",
								"LootClaimed",
								"OnCooldown",
								"Cooldown",
								"Locked",
							}
							for _, f in _ip(bD) do
								if bC:GetAttribute(f) == _T then
									return _T
								end
							end
							return _F
						end
						function bw.CollectWorldObjectives()
							local bC = {}
							local bD = {}
							local bE = {
								workspace:FindFirstChild("Robberies"),
								workspace:FindFirstChild("Heists"),
								workspace:FindFirstChild("Safes"),
								workspace:FindFirstChild("ATMs"),
								workspace:FindFirstChild("Drops"),
								workspace:FindFirstChild("Crates"),
								workspace:FindFirstChild("Cargo"),
								workspace:FindFirstChild("FX"),
							}
							local function bF(bG)
								if bD[bG] or bw.IsObjectiveClaimed(bG) then
									return
								end
								local bH = bG.Name:lower()
								local bI = _F
								for _, kw in _ip(bA) do
									if bH:find(kw, 1, _T) then
										bI = _T
										break
									end
								end
								if not bI then
									return
								end
								local bJ = bG:FindFirstChildWhichIsA("ProximityPrompt", _T)
									or bG:FindFirstChildWhichIsA("ClickDetector", _T)
									or bG:FindFirstChildWhichIsA("TouchTransmitter", _T)
								if bJ then
									bD[bG] = _T
									_tin(bC, bG)
								end
							end
							for _, bG in _ip(bE) do
								if bG then
									for _, bH in _ip(bG:GetDescendants()) do
										if bH:IsA("Model") or bH:IsA("BasePart") then
											bF(bH)
										end
									end
								end
							end
							if #bC == 0 then
								local bG = workspace:FindFirstChild("Interactions")
								if bG then
									for _, bH in _ip(bG:GetDescendants()) do
										if bH:IsA("Model") or bH:IsA("BasePart") then
											bF(bH)
										end
									end
								end
							end
							return bC
						end
						function bw.GetCarriedObjectiveItem()
							local bC = bo.GetChar()
							if not bC then
								return nil
							end
							for _, bD in _ip(bC:GetChildren()) do
								if bD:IsA("Tool") or bD:IsA("Model") or bD:IsA("ObjectValue") then
									local bE = bD.Name:lower()
									if
										bE:find("cargo", 1, _T)
										or bE:find("crate", 1, _T)
										or bE:find("bag", 1, _T)
										or bE:find("loot", 1, _T)
									then
										return bD
									end
								end
							end
							return nil
						end
						function bw.FindDropoffTarget()
							local bC = bo.GetHRP()
							local bD = bC and bC.Position or _V3.zero
							local bE, bF = nil, nil
							local bG = {
								workspace:FindFirstChild("Interactions"),
								workspace:FindFirstChild("NPCs"),
								workspace:FindFirstChild("Cargo"),
								workspace:FindFirstChild("Robberies"),
							}
							for _, bH in _ip(bG) do
								if bH then
									for _, bI in _ip(bH:GetDescendants()) do
										if bI:IsA("Model") or bI:IsA("BasePart") then
											local bJ = bI.Name:lower()
											for _, kw in _ip(bB) do
												if bJ:find(kw, 1, _T) then
													local p = bo.GetPosition(bI)
													if p then
														local d = (p - bD).Magnitude
														if not bF or d < bF then
															bF = d
															bE = bI
														end
													end
													break
												end
											end
										end
									end
								end
							end
							return bE
						end
						function bw.StepRobberyAndDrops(bC)
							local bD = bn.IsFeatureEnabled("AutoRobberyObjectives")
							local bE = bn.IsFeatureEnabled("AutoCollectDrops")
							local bF = bn.IsFeatureEnabled("AutoDeliveryCargo")
							if not bD and not bE and not bF then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bC - RT.LastRobberyStepAt < 0.55 then
								return
							end
							RT.LastRobberyStepAt = bC
							if bF or bD then
								local bG = bw.GetCarriedObjectiveItem()
								if bG then
									local bH = bw.FindDropoffTarget()
									if bH then
										local bI = bo.GetPosition(bH)
										if bI then
											bn.SetStatus("Delivering cargo/loot")
											bq.Go(bI + _vn(0, 3, 3), bI, "Teleport")
											_tkw(0.3)
											br.Interact(bH)
											return
										end
									end
								end
							end
							local bG = bw.CollectWorldObjectives()
							if #bG > 0 then
								local bH = bo.GetHRP()
								local bI, bJ = nil, math.huge
								for _, bK in _ip(bG) do
									local bL = bK.Name:lower()
									local bM = bL:find("crate", 1, _T)
										or bL:find("drop", 1, _T)
										or bL:find("cargo", 1, _T)
									if (bM and (bE or bF)) or (not bM and bD) then
										local p = bo.GetPosition(bK)
										if p and bH then
											local d = (p - bH.Position).Magnitude
											if d < bJ then
												bJ = d
												bI = bK
											end
										end
									end
								end
								if bI then
									local bK = bo.GetPosition(bI)
									if bK then
										bn.SetStatus("Collecting " .. bI.Name)
										bo.StreamAround(bK, _F)
										bq.Go(bK + _vn(0, 3, 2), bK, "Teleport")
										_tkw(0.25)
										br.Interact(bI)
									end
								end
							end
						end
					end
					do
						local function bA()
							local wl = {}
							local bB = _ts(ba("BountyWhitelist", "") or "")
							for bC in string.gmatch(bB, "[^,]+") do
								local bD = bC:match("^%s*(.-)%s*$"):lower()
								if #bD > 0 then
									wl[bD] = _T
								end
							end
							return wl
						end
						function bx.CollectWantedTargets()
							local bB = bo.GetHRP()
							if not bB or not bc then
								return {}
							end
							local bC = _tn(ba("BountyMaxDistance", 4500)) or 4500
							local wl = bA()
							local bD = bo.GetAffiliation(bj)
							local bE = {}
							for _, bF in _ip(bc:GetPlayers()) do
								if bF ~= bj and not wl[bF.Name:lower()] then
									local bG = bF.Character
									local bH = bG and bG:FindFirstChildOfClass("Humanoid")
									local bI = bG and bo.ResolvePart(bG)
									if bH and bH.Health > 0 and bI then
										local bJ = (bI.Position - bB.Position).Magnitude
										if bJ <= bC then
											local bK = bo.GetBounty(bF)
											local bL = bo.GetAffiliation(bF)
											local bM = (bD == "Marines" and bL == "Marines")
											if not bM then
												_tin(bE, { player = bF, character = bG, bounty = bK, distance = bJ })
											end
										end
									end
								end
							end
							table.sort(bE, function(a, b)
								if a.bounty ~= b.bounty then
									return a.bounty > b.bounty
								end
								return a.distance < b.distance
							end)
							return bE
						end
						function bx.StepBountyHunt(bB)
							if not bn.IsFeatureEnabled("AutoBountyHunt") then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bB - RT.LastBountyStepAt < 0.14 then
								return
							end
							RT.LastBountyStepAt = bB
							local bC = bo.GetHum()
							if bC and bC.MaxHealth > 0 and ba("AutoRetreat", _F) then
								local bD = (bC.Health / bC.MaxHealth) * 100
								if bD <= (_tn(ba("RetreatHP", 25)) or 25) then
									return
								end
							end
							local bD = bx.CollectWantedTargets()
							if #bD > 0 then
								local bE = bD[1]
								bn.SetStatus(_sf("Hunting Wanted: %s (%d)", bE.player.Name, bE.bounty))
								bq.HoldTarget(bE.character)
								br.TriggerAttack(bE.character)
							else
								local bE = bs.PickBossTarget()
								if bE then
									bn.SetStatus("Bounty Fallback Boss: " .. bo.GetMobKind(bE))
									bq.HoldTarget(bE)
									br.TriggerAttack(bE)
								end
							end
						end
					end
					do
						function by.RunHakiTrial()
							if RT.HakiTrialRunning then
								return _F
							end
							RT.HakiTrialRunning = _T
							local bA = {}
							local bB = bn.FindRemote("HakiNotify")
							if bB and bB:IsA("RemoteEvent") then
								for _, bC in _ip(bn.GetConnections(bB.OnClientEvent)) do
									_pc(function()
										if type(bC.Disable) == "function" then
											bC:Disable()
											_tin(bA, bC)
										end
									end)
								end
							end
							local ok, bC = _pc(function()
								bn.SetStatus("Haki trial running")
								bq.ToNPC("Rayleigh")
								_tkw(0.45)
								bn.FireRemote("StartHakiTrial")
								_tkw(0.25)
								bn.FireRemote("BeginHakiTrial")
								_tkw(0.25)
								local bD = _ts(ba("HakiChoice", "Armament") or "Armament")
								bn.FireRemote("ChooseHakiUpgrade", bD)
								_tkw(0.25)
								bn.FireRemote("SubmitHakiTrial")
								bn.SetStatus("Haki trial passed")
							end)
							for _, bD in _ip(bA) do
								_pc(function()
									if type(bD.Enable) == "function" then
										bD:Enable()
									end
								end)
							end
							RT.HakiTrialRunning = _F
							if not ok then
								warn("[KatalystHub:Wanted_DAWN] Haki trial error: " .. _ts(bC))
							end
							return ok
						end
						function by.StepHakiFarm(bA)
							local bB = bn.IsFeatureEnabled("HakiFarm")
							local bC = bn.IsFeatureEnabled("AutoHakiQuest")
							if not bB and not bC then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bA - RT.LastHakiStepAt < 0.85 then
								return
							end
							RT.LastHakiStepAt = bA
							local bD = bo.GetHakiProgress()
							local bE = bD.pendingTrial == _T or (_tn(bD.exp) or 0) >= (_tn(bD.maxExp) or 100)
							if bC and bE then
								by.RunHakiTrial()
								return
							end
							if bB then
								if bE then
									by.RunHakiTrial()
									return
								end
								if not bn.IsFeatureEnabled("AutoFarmMobs") then
									local bF = bs.PickTarget({})
									if bF then
										bn.SetStatus("Farming Haki EXP")
										bq.HoldTarget(bF)
										br.TriggerAttack(bF)
									end
								end
							end
						end
						function by.ToggleArmament()
							RT.ArmamentActive = not RT.ArmamentActive
							if not bn.FireRemote("Haki", "Armament", RT.ArmamentActive) then
								bn.TapKey(Enum.KeyCode.J, 0.06)
							end
						end
						function by.ToggleObservation()
							RT.ObservationActive = not RT.ObservationActive
							if not bn.FireRemote("Haki", "Observation", RT.ObservationActive) then
								bn.TapKey(Enum.KeyCode.K, 0.06)
							end
						end
						function by.BindHaoListener()
							local bA = bn.FindRemote("HaoPoneglyphAnnouncement")
							if bA and bA:IsA("RemoteEvent") and not RT.ModuleConns.HaoAnnouncement then
								RT.ModuleConns.HaoAnnouncement = bA.OnClientEvent:Connect(function(bB)
									if type(bB) == "table" and bB.island then
										RT.AnnouncedPoneglyphIsland = _ts(bB.island)
										RT.AnnouncedPoneglyphAt = os.clock()
									elseif type(bB) == "string" and bB ~= "" then
										RT.AnnouncedPoneglyphIsland = bB
										RT.AnnouncedPoneglyphAt = os.clock()
									end
								end)
							end
						end
						function by.FindActivePoneglyph()
							local bA = { workspace:FindFirstChild("Poneglyph"), workspace:FindFirstChild("Poneglyphs") }
							for _, bB in _ip(bA) do
								if bB then
									if bB:IsA("Model") or bB:IsA("BasePart") then
										if
											bB:FindFirstChildWhichIsA("ProximityPrompt", _T)
											or bB:FindFirstChildWhichIsA("ClickDetector", _T)
										then
											return bB
										end
									else
										for _, bC in _ip(bB:GetChildren()) do
											if
												bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
												or bC:FindFirstChildWhichIsA("ClickDetector", _T)
											then
												return bC
											end
										end
									end
								end
							end
							for _, bB in _ip(bo.GetPoneglyphSpawns()) do
								if bB.part and bB.part:FindFirstChildWhichIsA("ProximityPrompt", _T) then
									return bB.part
								end
							end
							return nil
						end
						function by.StopHoldingPoneglyph()
							RT.HoldingPoneglyph = _F
							bn.SetStatus("Lets go of the poneglyph")
							local bA = bo.GetChar()
							local bB = bo.GetHum()
							if bA and bB then
								_pc(bB.UnequipTools, bB)
							end
							bn.FireRemote("DropPoneglyph")
						end
						function by.StepAutoHao(bA)
							if not bn.IsFeatureEnabled("AutoHao") then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bA - RT.LastHaoStepAt < 1.5 then
								return
							end
							RT.LastHaoStepAt = bA
							local bB = bo.GetChar()
							if bB and bB:FindFirstChild("Poneglyph") then
								RT.HoldingPoneglyph = _T
								bn.SetStatus("Holding the poneglyph")
								return
							end
							local bC = by.FindActivePoneglyph()
							if bC then
								local bD = bo.GetPosition(bC)
								if bD then
									local bE = bo.IslandAt(bD) or "Unknown"
									bn.SetStatus("Poneglyph found: " .. bE)
									bo.StreamAround(bD, _T)
									bq.Go(bD + _vn(0, 3, 2), bD, "Teleport")
									_tkw(0.3)
									br.Interact(bC)
									RT.HoldingPoneglyph = _T
									return
								end
							end
							if RT.AnnouncedPoneglyphIsland and bA - RT.AnnouncedPoneglyphAt < 180 then
								bn.SetStatus("Poneglyph on " .. RT.AnnouncedPoneglyphIsland .. ", going")
								bq.ToIsland(RT.AnnouncedPoneglyphIsland)
								return
							end
							local bD = bo.GetPoneglyphSpawns()
							if #bD > 0 then
								local bE = ((RT.PoneglyphTourIndex - 1) % #bD) + 1
								local bF = bD[bE]
								RT.PoneglyphTourIndex = bE + 1
								bn.SetStatus("Waiting for a poneglyph (" .. bF.island .. ")")
								bo.StreamAround(bF.pos, _F)
								bq.Go(bF.pos + _vn(0, 4, 0), nil, "Teleport")
							else
								bn.SetStatus("Waiting for a poneglyph")
							end
						end
						function by.StepAutoStats(bA)
							if not bn.IsFeatureEnabled("AutoStats") then
								return
							end
							if bA - RT.LastStatStepAt < 0.3 then
								return
							end
							RT.LastStatStepAt = bA
							local bB = bo.GetStatPoints()
							if bB < 1 then
								return
							end
							local bC = ba("StatPick", "Strength")
							local bD = {}
							if type(bC) == "string" and bC ~= "" then
								_tin(bD, bC)
							elseif type(bC) == "table" then
								for k, v in _pr(bC) do
									if type(k) == "number" and type(v) == "string" then
										_tin(bD, v)
									elseif type(k) == "string" and v == _T then
										_tin(bD, k)
									end
								end
							end
							if #bD == 0 then
								_tin(bD, "Strength")
							end
							local bE = _mx(1, _mf(bB / #bD))
							for _, bF in _ip(bD) do
								local bG = bo.GetStatPoints()
								if bG < 1 then
									break
								end
								bn.FireRemote("SpendSkillPoints", bF, _mn(bE, bG))
								_tkw(0.3)
							end
						end
						function by.StepMobilityUnlocks(bA)
							local bB = bn.IsFeatureEnabled("AutoSoru")
							local bC = bn.IsFeatureEnabled("AutoGeppo")
							if not bB and not bC then
								return
							end
							if RT.Busy or not bo.IsAlive() then
								return
							end
							if bA - RT.LastMobilityStepAt < 2.0 then
								return
							end
							RT.LastMobilityStepAt = bA
							if bB and not bo.HasSkill("Soru") then
								if bo.GetBeli() >= 300000 then
									bn.SetStatus("Buying Soru (300k Beli)")
									bq.ToNPC("Flashstep Trainer- Midori")
									_tkw(0.55)
									bn.FireRemote("LearnSkill", "Soru")
									return
								elseif bn.IsFeatureEnabled("AutoFarmBeli") then
									_tks(bs.RunBeliFarm, 300000, 600)
									return
								end
							end
							if bC and not bo.HasSkill("Geppo") then
								if bo.GetBeli() >= 300000 then
									bn.SetStatus("Buying Geppo (300k Beli)")
									bq.ToNPC("Geppo Trainer- Sir Little Legs")
									_tkw(0.55)
									bn.FireRemote("LearnSkill", "Geppo")
									return
								elseif bn.IsFeatureEnabled("AutoFarmBeli") then
									_tks(bs.RunBeliFarm, 300000, 600)
									return
								end
							end
						end
						function bz.BuyDenDenMushi()
							if bo.GetBeli() < 50000 then
								bn.Notify("Den Den Shop", "Need 50,000 Beli for Den Den Mushi", 3)
								return _F
							end
							local bA = workspace:FindFirstChild("DenDenShops")
							if not bA then
								bq.ToIsland("Foosha Village")
								_tkw(1)
								bA = workspace:FindFirstChild("DenDenShops")
							end
							local bB = bA and bA:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bB then
								local bC = bo.ResolvePart(bB.Parent)
								if bC then
									bq.Go(bC.Position + _vn(0, 3, 4), bC.Position, "Teleport")
									_tkw(0.45)
								end
								bn.FireProximityPrompt(bB)
								bn.InvokeRemote("DenDenShop", "buy", "Den Den Mushi")
								return _T
							end
							bn.Notify("Den Den Shop", "No Den Den shop loaded", 3)
							return _F
						end
						function bz.SelectBestRod(bA)
							if type(bA) ~= "table" then
								return nil
							end
							local bB = bo.GetLevel()
							local bC = _tn(bA.beli) or bo.GetBeli()
							local bD = nil
							for _, bE in _ip(bA.rods or {}) do
								if type(bE) == "table" and not bE.owned then
									local bF = _tn(bE.levelReq or bE.level or 0) or 0
									local bG = _tn(bE.price or math.huge) or math.huge
									local bH = _tn(bE.luck or 0) or 0
									if bF <= bB and bG <= bC then
										if not bD then
											bD = bE
										elseif bH > (_tn(bD.luck or 0) or 0) then
											bD = bE
										end
									end
								end
							end
							return bD
						end
						function bz.SelectBestBait(bA)
							if type(bA) ~= "table" then
								return nil
							end
							local bB = bd and bd:FindFirstChild("FishingConfig", _T)
							local bC = bA.BaitOrder or {}
							local bD = bA.Bait or {}
							if bB and bB:IsA("ModuleScript") then
								local ok, bE = _pc(require, bB)
								if ok and type(bE) == "table" then
									bC = bE.BaitOrder or bC
									bD = bE.Bait or bD
								end
							end
							local bE = _tn(bA.beli) or bo.GetBeli()
							local bF = nil
							for _, bG in _ip(bC) do
								local bH = bD[bG]
								if type(bH) == "table" then
									local bI = _tn(bH.price or math.huge) or math.huge
									if bI <= bE * 0.5 then
										bF = bG
									end
								end
							end
							return bF
						end
						function bz.StepShopAutomation(bA)
							local bB = bn.IsFeatureEnabled("AutoBuyBestRod")
							local bC = bn.IsFeatureEnabled("AutoBuyBestBait")
							if not bB and not bC then
								return
							end
							if bA - RT.LastShopStepAt < 6.0 then
								return
							end
							RT.LastShopStepAt = bA
							local bD = bn.InvokeRemote("FishingShop", "status")
							if type(bD) ~= "table" then
								return
							end
							if bB then
								local bE = bz.SelectBestRod(bD)
								if bE and bE.name then
									bn.InvokeRemote("FishingShop", "buy", bE.name)
								end
							end
							if bC then
								local bE = bz.SelectBestBait(bD)
								if bE then
									bn.InvokeRemote("FishingShop", "buyBait", bE)
									bn.InvokeRemote("FishingShop", "activateBait", bE)
								end
							end
						end
					end
					do
						local function bA(bB)
							if not a7 then
								return _F
							end
							local bC = a7.Options
							local bD = a7.Toggles
							return (not bC or bC[bB] == nil) and (not bD or bD[bB] == nil)
						end
						local function bB(bC, bD, bE)
							if bA(bD) and type(bC.AddToggle) == "function" then
								_tin(RT.RegisteredControls, bD)
								return bC:AddToggle(bD, bE)
							end
							return nil
						end
						local function bC(bD, bE, bF)
							if bA(bE) and type(bD.AddDropdown) == "function" then
								_tin(RT.RegisteredControls, bE)
								return bD:AddDropdown(bE, bF)
							end
							return nil
						end
						local function bD(bE, bF, bG)
							if bA(bF) and type(bE.AddSlider) == "function" then
								_tin(RT.RegisteredControls, bF)
								return bE:AddSlider(bF, bG)
							end
							return nil
						end
						local function bE(bF, bG, bH)
							if bA(bG) and type(bF.AddInput) == "function" then
								_tin(RT.RegisteredControls, bG)
								return bF:AddInput(bG, bH)
							end
							return nil
						end
						if a8.FarmTab then
							local bF = bA("FarmQuestFirst")
								or bA("QuestTools")
								or bA("DropOtherQuests")
								or bA("AutoBossFarm")
								or bA("AutoBountyHunt")
							if bF then
								local bG = a8.FarmTab:AddGroupbox("Quest, Boss & Bounty Automation", "crosshair")
								bB(bG, "FarmQuestFirst", {
									Text = "Quest Targets First",
									Description = "Your own quest spawns go first",
									Default = _F,
									Callback = function(v)
										a9.FarmQuestFirst = v
										S.FarmQuestFirst = v
									end,
								})
								bC(bG, "QuestTools", {
									Text = "Quest Tools",
									Description = "What the farms and aura fight with",
									Values = bo.GetWeaponToolNames(),
									Default = "Auto",
									Callback = function(v)
										if type(v) == "string" then
											a9.QuestTools = v
											S.QuestTools = v
										end
									end,
								})
								bB(bG, "DropOtherQuests", {
									Text = "Drop Other Quests",
									Description = "Drops quests it won't do",
									Default = _F,
									Callback = function(v)
										a9.DropOtherQuests = v
										S.DropOtherQuests = v
									end,
								})
								bB(bG, "AutoDeliveryCargo", {
									Text = "Auto Delivery & Cargo",
									Description = "Completes cargo and courier delivery routes",
									Default = _F,
									Callback = function(v)
										a9.AutoDeliveryCargo = v
										S.AutoDeliveryCargo = v
									end,
								})
								bB(bG, "AutoBossFarm", {
									Text = "Auto Boss Farm",
									Description = "Targets loaded world bosses and elites",
									Default = _F,
									Callback = function(v)
										a9.AutoBossFarm = v
										S.AutoBossFarm = v
									end,
								})
								bB(bG, "AutoBountyHunt", {
									Text = "Auto Bounty Hunt",
									Description = "Hunts wanted targets by highest bounty",
									Default = _F,
									Callback = function(v)
										a9.AutoBountyHunt = v
										S.AutoBountyHunt = v
									end,
								})
								bD(bG, "BountyMaxDistance", {
									Text = "Bounty Range",
									Default = 4500,
									Min = 300,
									Max = 10000,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 4500
										a9.BountyMaxDistance = n
										S.BountyMaxDistance = n
									end,
								})
								bE(bG, "BountyWhitelist", {
									Text = "Bounty Whitelist",
									Placeholder = "name1, name2",
									Default = "",
									Callback = function(v)
										a9.BountyWhitelist = _ts(v or "")
										S.BountyWhitelist = a9.BountyWhitelist
									end,
								})
								if type(bG.AddButton) == "function" then
									bG:AddButton({
										Text = "Go To Quest Marker",
										Description = "Takes you to your quest's spot",
										Callback = function()
											_tks(bt.GoToMarker)
										end,
									})
									bG:AddButton({
										Text = "Turn In Quest",
										Description = "Hands in a finished quest",
										Callback = function()
											_tks(bt.TurnInQuest)
										end,
									})
								end
							end
							local bG = bA("ChestRarity")
								or bA("ChestAppraiser")
								or bA("AutoChests")
								or bA("AutoRobberyObjectives")
								or bA("AutoCollectDrops")
							if bG then
								local bH = a8.FarmTab:AddGroupbox("Chests, Appraiser & World Loot", "package")
								bC(bH, "ChestRarity", {
									Text = "Chest Rarity",
									Values = { "All", "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical" },
									Default = "All",
									Callback = function(v)
										if type(v) == "string" then
											a9.ChestRarity = v
											S.ChestRarity = v
										end
									end,
								})
								bB(bH, "ChestAppraiser", {
									Text = "Chest Appraiser",
									Description = "Takes chests you get to an appraiser",
									Default = _T,
									Callback = function(v)
										a9.ChestAppraiser = v
										S.ChestAppraiser = v
									end,
								})
								bB(bH, "AutoChests", {
									Text = "Auto Chests",
									Description = "Collects nearby chests between farm kills",
									Default = _F,
									Callback = function(v)
										a9.AutoChests = v
										S.AutoChests = v
									end,
								})
								bB(bH, "AutoRobberyObjectives", {
									Text = "Auto Robbery & Safes",
									Description = "Loots safes, vaults, ATMs and robbery targets",
									Default = _F,
									Callback = function(v)
										a9.AutoRobberyObjectives = v
										S.AutoRobberyObjectives = v
									end,
								})
								bB(bH, "AutoCollectDrops", {
									Text = "Auto Collect Crates & Drops",
									Description = "Picks up supply crates and world loot drops",
									Default = _F,
									Callback = function(v)
										a9.AutoCollectDrops = v
										S.AutoCollectDrops = v
									end,
								})
							end
							local bH = bA("AutoHao")
								or bA("AutoSoru")
								or bA("AutoGeppo")
								or bA("AutoFarmBeli")
								or bA("AutoBuyBestRod")
							if bH then
								local bI = a8.FarmTab:AddGroupbox("Hao, Skills, Beli & Upgrades", "flame")
								bB(bI, "AutoHao", {
									Text = "Auto Obtain Hao",
									Description = "Grabs the poneglyph and holds it till you merge",
									Default = _F,
									Callback = function(v)
										a9.AutoHao = v
										S.AutoHao = v
									end,
								})
								bB(bI, "AutoSoru", {
									Text = "Auto Soru",
									Description = "Buys Soru from Midori at 300k Beli",
									Default = _F,
									Callback = function(v)
										a9.AutoSoru = v
										S.AutoSoru = v
									end,
								})
								bB(bI, "AutoGeppo", {
									Text = "Auto Geppo",
									Description = "Buys Geppo from Sir Little Legs at 300k Beli",
									Default = _F,
									Callback = function(v)
										a9.AutoGeppo = v
										S.AutoGeppo = v
									end,
								})
								bB(bI, "AutoFarmBeli", {
									Text = "Auto Farm Beli",
									Description = "Farms Beli when below upgrade target",
									Default = _F,
									Callback = function(v)
										a9.AutoFarmBeli = v
										S.AutoFarmBeli = v
									end,
								})
								bD(bI, "BeliGoal", {
									Text = "Beli Goal",
									Default = 300000,
									Min = 50000,
									Max = 2000000,
									Decimals = 0,
									Callback = function(v)
										local n = _tn(v) or 300000
										a9.BeliGoal = n
										S.BeliGoal = n
									end,
								})
								bB(bI, "AutoBuyBestRod", {
									Text = "Auto Rod",
									Description = "Buys the best rod you can afford",
									Default = _F,
									Callback = function(v)
										a9.AutoBuyBestRod = v
										S.AutoBuyBestRod = v
									end,
								})
								bB(bI, "AutoBuyBestBait", {
									Text = "Auto Bait",
									Description = "Buys bait when you run out",
									Default = _F,
									Callback = function(v)
										a9.AutoBuyBestBait = v
										S.AutoBuyBestBait = v
									end,
								})
								if type(bI.AddButton) == "function" then
									bI:AddButton({
										Text = "Stop Holding Poneglyph",
										Description = "Lets go of the poneglyph",
										Callback = function()
											by.StopHoldingPoneglyph()
										end,
									})
									bI:AddButton({
										Text = "Toggle Armament",
										Callback = function()
											by.ToggleArmament()
										end,
									})
									bI:AddButton({
										Text = "Toggle Observation",
										Description = "Turns Observation Haki on or off",
										Callback = function()
											by.ToggleObservation()
										end,
									})
									bI:AddButton({
										Text = "Buy Den Den Mushi",
										Description = "Buys one for 50,000 Beli",
										Callback = function()
											_tks(bz.BuyDenDenMushi)
										end,
									})
								end
							end
						end
						bt.BindQuestListeners()
						by.BindHaoListener()
						S.StepHooks = S.StepHooks or {}
						_tin(S.StepHooks, {
							name = "WantedDawn_FarmExt",
							fn = function()
								if S.Unloaded or (a7 and a7.Unloaded) then
									return
								end
								local bF = os.clock()
								a_("FarmExt:Stats", by.StepAutoStats, bF)
								a_("FarmExt:Mobility", by.StepMobilityUnlocks, bF)
								a_("FarmExt:Haki", by.StepHakiFarm, bF)
								a_("FarmExt:Hao", by.StepAutoHao, bF)
								a_("FarmExt:Quests", bt.StepAutoQuest, bF)
								a_("FarmExt:Chests", bu.StepChestFarm, bF)
								a_("FarmExt:Robbery", bw.StepRobberyAndDrops, bF)
								a_("FarmExt:Boss", bs.StepBossFarm, bF)
								a_("FarmExt:Bounty", bx.StepBountyHunt, bF)
								a_("FarmExt:Mobs", bs.StepMobFarm, bF)
								a_("FarmExt:Shops", bz.StepShopAutomation, bF)
							end,
						})
						S.UnloadHooks = S.UnloadHooks or {}
						_tin(S.UnloadHooks, function()
							RT.Busy = _F
							RT.HakiTrialRunning = _F
							RT.HoldingPoneglyph = _F
							RT.ActiveTarget = nil
							bq.CancelTween()
							for k, bF in _pr(RT.ModuleConns) do
								_pc(function()
									if bF and bF.Disconnect then
										bF:Disconnect()
									end
								end)
								RT.ModuleConns[k] = nil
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
						return
					end
					local function a7(a8)
						local ok, a9 = _pc(game.GetService, game, a8)
						if ok and a9 then
							return a9
						end
						return nil
					end
					local a8 = a6.Players or a7("Players")
					local a9 = a6.ReplicatedStorage or a7("ReplicatedStorage")
					local a_ = a6.RunService or a7("RunService")
					local ba = a6.TweenService or a7("TweenService")
					local bc = a6.UserInputService or a7("UserInputService")
					local bd = a6.TeleportService or a7("TeleportService")
					local be = a6.HttpService or a7("HttpService")
					local bf = a6.VirtualUser or a7("VirtualUser")
					local bg = a6.VirtualInputManager or a7("VirtualInputManager")
					local bh = a6.Workspace or a7("Workspace") or workspace
					local bi = a6.LocalPlayer or (a8 and a8.LocalPlayer)
					local bj = a6.Library
					local bk = a6.Tabs or {}
					local S = a6.S or {}
					local bl = a6.State or S.State or {}
					local bm = a6.Connections or S.Connections or {}
					S.State = bl
					S.Connections = bm
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bn = a6.CLEAN_SLUG or "Wanted_DAWN"
					local bo = a6.FISHING_SPOTS_FILE or "KatalystHub/WantedDawn/fishing_spots.json"
					local bq = "KatalystHub/WantedDawn/waypoints.json"
					local br = a6.REJOIN_SPOT_FILE or "KatalystHub/WantedDawn_rejoin_spot.json"
					local bs = a6.safeCall
						or function(bt, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local ok, bu = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:" .. _ts(bn) .. ":Module03] " .. _ts(bt) .. ": " .. _ts(bu))
							end
							return ok, bu
						end
					local bt = a6.getFlag
						or function(bu, bw)
							if type(bl) == "table" and bl[bu] ~= nil then
								return bl[bu]
							end
							if bj then
								local bx = bj.Flags
								if type(bx) == "table" and bx[bu] ~= nil then
									return bx[bu]
								end
								local by = bj.Options
								if type(by) == "table" and type(by[bu]) == "table" and by[bu].Value ~= nil then
									return by[bu].Value
								end
								local bz = bj.Toggles
								if type(bz) == "table" and type(bz[bu]) == "table" and bz[bu].Value ~= nil then
									return bz[bu].Value
								end
							end
							return bw
						end
					local function bu(bw)
						if type(a6.Exec) == "table" and a6.Exec[bw] ~= nil then
							return a6.Exec[bw]
						end
						if type(a6.genv) == "table" then
							local bx = _rg(a6.genv, bw)
							if bx ~= nil then
								return bx
							end
						end
						if type(_G) == "table" then
							local bx = _rg(_G, bw)
							if bx ~= nil then
								return bx
							end
							local by = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(by) == "function" then
								local ok, bz = _pc(by)
								if ok and type(bz) == "table" then
									local bA = _rg(bz, bw)
									if bA ~= nil then
										return bA
									end
								end
							end
						end
						return nil
					end
					local function bw(bx, by, bz, bA)
						if bj and type(bj.Notify) == "function" then
							_pc(
								bj.Notify,
								bj,
								{ Title = _ts(bx or "Wanted: DAWN"), Description = _ts(by or ""), Time = _tn(bz) or 3, Type = bA }
							)
						end
					end
					local function bx(by)
						if not bj then
							return _F
						end
						local bz = bj.Options
						local bA = bj.Toggles
						if type(bz) == "table" and bz[by] ~= nil then
							return _F
						end
						if type(bA) == "table" and bA[by] ~= nil then
							return _F
						end
						return _T
					end
					a6.FishMoveExt = a6.FishMoveExt or {}
					local by = a6.FishMoveExt
					local bz = by.Runtime
						or {
							Unloaded = _F,
							TweenToken = 0,
							TweenActive = _F,
							TweenGoal = nil,
							TweenStart = nil,
							TweenCFrame = nil,
							TweenCancelFn = nil,
							TweenHoldKey = _F,
							ActiveRobloxTween = nil,
							SavedFishingSpots = a6.SavedFishingSpots or {},
							SavedWaypoints = {},
							FishingPhase = "Idle",
							LastCastAt = 0,
							LastReelAt = 0,
							LastRodCheckAt = 0,
							LastBaitCheckAt = 0,
							LastSellAt = a6.LastSellTime or 0,
							LastChestAt = 0,
							CatchesSinceSell = 0,
							FishStartPos = nil,
							SpectatingTarget = nil,
							AttachActive = _F,
							AnimConns = {},
							ModifiedTracks = {},
							CameraBackup = nil,
							FreecamAngles = _v2(0, 0),
							FreecamPos = nil,
							FreecamWasActive = _F,
							WalkSpeedWasActive = _F,
							OrigWalkSpeed = nil,
							OrigJumpPower = nil,
							OrigJumpHeight = nil,
							LastSoruAt = 0,
							LastGeppoAt = 0,
							LastAttachAt = 0,
							LastNoAnimsAt = 0,
							HookClocks = { Fishing = 0, Attach = 0, Movement = 0, Anims = 0 },
							Conns = {},
							AttachedGroups = {},
						}
					by.Runtime = bz
					a6.SavedFishingSpots = bz.SavedFishingSpots
					local bA = {
						AutoRod = _F,
						AutoBait = _F,
						FishOpenChests = _F,
						AutoEquipRod = _T,
						WaterCheckEnabled = _T,
						FishSpotPicker = "Default Spot",
						TravelMethod = "Teleport",
						TravelSpeed = 120,
						TPSubclassTrainer = "Mysterious Trainer",
						AttachTargetPlayer = "",
						AttachSelected = _F,
						AttachHeight = 0,
						AttachDistance = -3,
						WaypointName = "Spot 1",
						WaypointPicker = "",
						WalkSpeedLock = _F,
						WalkSpeedValue = 32,
						AutoSoru = _F,
						AutoGeppo = _F,
						SwimBoost = _F,
						SwimSpeed = 60,
						Spin = _F,
						SpinSpeed = 24,
						Ragdoll = _F,
						InfZoom = _F,
						Force3rdPerson = _F,
						CustomFOV = _F,
						FOVValue = 70,
						Freecam = _F,
						FreeCamSpeed = 0.8,
						FreeCamSens = 1.0,
						InfStamina = _F,
						VehicleSpeed = _F,
						VehicleSpeedValue = 120,
						VehicleFly = _F,
						VehicleFlySpeed = 100,
						TPLandmark = "Fish Shop",
						SafeAltitudeTween = _F,
						SafeAltitudeHeight = 140,
					}
					for k, v in _pr(bA) do
						if bl[k] == nil then
							bl[k] = v
						end
					end
					local bB = {}
					local bC = {}
					local bD = {}
					local bE = {}
					local bF = {}
					local bG = {}
					local bH = {}
					do
						local function bI(bJ)
							if type(bJ) ~= "string" then
								return ""
							end
							local bK = bJ:gsub("^%s+", ""):gsub("%s+$", "")
							return bK
						end
						bB.trimString = bI
						local function bJ()
							if not bi then
								return nil
							end
							local bK = bi.Character
							if _tf(bK) == "Instance" and bK.Parent then
								return bK
							end
							return nil
						end
						bB.getChar = bJ
						local function bK()
							if type(a6.getHRP) == "function" then
								local ok, bL = _pc(a6.getHRP)
								if ok and _tf(bL) == "Instance" and bL:IsA("BasePart") then
									return bL
								end
							end
							local bL = bJ()
							if not bL then
								return nil
							end
							local bM = bL:FindFirstChild("HumanoidRootPart")
							if bM and bM:IsA("BasePart") then
								return bM
							end
							if bL.PrimaryPart and bL.PrimaryPart:IsA("BasePart") then
								return bL.PrimaryPart
							end
							return bL:FindFirstChildWhichIsA("BasePart")
						end
						bB.getHRP = bK
						local function bL()
							if type(a6.getHum) == "function" then
								local ok, bM = _pc(a6.getHum)
								if ok and _tf(bM) == "Instance" and bM:IsA("Humanoid") then
									return bM
								end
							end
							local bM = bJ()
							if not bM then
								return nil
							end
							return bM:FindFirstChildOfClass("Humanoid")
						end
						bB.getHum = bL
						local function bM(bN)
							local bO = bN or bL()
							if not bO then
								return nil
							end
							return bO:FindFirstChildOfClass("Animator")
						end
						bB.getAnimator = bM
						local function bN(bO)
							if _tf(bO) ~= "Instance" then
								return nil
							end
							if bO:IsA("BasePart") then
								return bO
							end
							if bO:IsA("Model") then
								return bO.PrimaryPart
									or bO:FindFirstChild("HumanoidRootPart")
									or bO:FindFirstChildWhichIsA("BasePart", _T)
							end
							if bO:IsA("Player") then
								local bP = bO.Character
								if bP then
									return bP:FindFirstChild("HumanoidRootPart")
										or bP.PrimaryPart
										or bP:FindFirstChildWhichIsA("BasePart", _T)
								end
								return nil
							end
							return bO:FindFirstChildWhichIsA("BasePart", _T)
						end
						bB.resolvePart = bN
						local function bO(bP)
							local bQ = _tf(bP)
							if bQ == "Vector3" then
								return bP
							elseif bQ == "CFrame" then
								return bP.Position
							elseif bQ ~= "Instance" then
								return nil
							end
							if bP:IsA("Player") then
								local ch = bP.Character
								if not ch then
									return nil
								end
								bP = ch
							end
							if bP:IsA("BasePart") then
								return bP.Position
							elseif bP:IsA("Model") then
								local ok, bR = _pc(bP.GetPivot, bP)
								if ok and _tf(bR) == "CFrame" then
									return bR.Position
								end
								local p = bN(bP)
								return p and p.Position or nil
							elseif bP:IsA("Attachment") then
								return bP.WorldPosition
							end
							local bR = bP:FindFirstChildWhichIsA("BasePart", _T)
							return bR and bR.Position or nil
						end
						bB.resolvePosition = bO
						local function bP(bQ)
							local bR = _tf(bQ)
							if bR == "CFrame" then
								return bQ
							elseif bR == "Vector3" then
								return _cf(bQ)
							elseif bR == "Instance" then
								if bQ:IsA("Player") then
									local p = bN(bQ)
									return p and p.CFrame or nil
								elseif bQ:IsA("BasePart") then
									return bQ.CFrame
								elseif bQ:IsA("Model") then
									local ok, bS = _pc(bQ.GetPivot, bQ)
									if ok and _tf(bS) == "CFrame" then
										return bS
									end
									local p = bN(bQ)
									return p and p.CFrame or nil
								elseif bQ:IsA("Attachment") then
									return bQ.WorldCFrame
								end
								local p = bQ:FindFirstChildWhichIsA("BasePart", _T)
								return p and p.CFrame or nil
							end
							return nil
						end
						bB.resolveCFrame = bP
						local function bQ(bR)
							if type(a6.findRemote) == "function" then
								local ok, bS = _pc(a6.findRemote, bR)
								if ok and bS then
									return bS
								end
							end
							if not a9 then
								return nil
							end
							local bS = a9:FindFirstChild("Remotes")
							if bS then
								local bT = bS:FindFirstChild(bR, _T)
								if bT and (bT:IsA("RemoteEvent") or bT:IsA("RemoteFunction")) then
									return bT
								end
							end
							local bT = a9:FindFirstChild(bR, _T)
							if bT and (bT:IsA("RemoteEvent") or bT:IsA("RemoteFunction")) then
								return bT
							end
							return nil
						end
						bB.findRemote = bQ
						local function bR(bS, ...)
							local bT = bQ(bS)
							if bT and bT:IsA("RemoteEvent") then
								local ok = bs("FireRemote:" .. _ts(bS), bT.FireServer, bT, ...)
								return ok
							end
							return _F
						end
						bB.fireRemote = bR
						local function bS(bT, ...)
							local bU = bQ(bT)
							if bU and bU:IsA("RemoteFunction") then
								local ok, bV = bs("InvokeRemote:" .. _ts(bT), bU.InvokeServer, bU, ...)
								if ok then
									return bV
								end
							end
							return nil
						end
						bB.invokeRemote = bS
						local function bT(bU, bV, ...)
							local bW = bQ(bU)
							if not bW or not bW:IsA("RemoteFunction") then
								return nil, _F
							end
							local bX = table.pack(...)
							local bY = _F
							local bZ = nil
							_tks(function()
								local ok, b0 = _pc(bW.InvokeServer, bW, table.unpack(bX, 1, bX.n))
								if ok then
									bZ = b0
								end
								bY = _T
							end)
							local b0 = os.clock() + (_tn(bV) or 6)
							while not bY and os.clock() < b0 do
								if bz.Unloaded or S.Unloaded then
									break
								end
								_tkw(0.05)
							end
							return bZ, bY
						end
						bB.invokeRemoteTimeout = bT
						local function bU(bV)
							if _tf(bV) ~= "Instance" then
								return _F
							end
							local bW = bV:IsA("ProximityPrompt") and bV
								or bV:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bW then
								return _F
							end
							local bX = bu("fireproximityprompt")
							if type(bX) == "function" then
								local ok = _pc(bX, bW)
								if ok then
									return _T
								end
							end
							local bY = _pc(function()
								bW:InputHoldBegin()
								_tkw(_mn(bW.HoldDuration or 0.1, 0.35))
								bW:InputHoldEnd()
							end)
							return bY
						end
						bB.firePrompt = bU
						local function bV(bW)
							if _tf(bW) ~= "Instance" then
								return _F
							end
							local bX = bW:IsA("ClickDetector") and bW or bW:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bX then
								return _F
							end
							local bY = bu("fireclickdetector")
							if type(bY) == "function" then
								return _pc(bY, bX)
							end
							return _F
						end
						bB.fireClick = bV
						local function bW(bX, bY)
							if not bg or type(bg.SendKeyEvent) ~= "function" then
								return _F
							end
							return _pc(function()
								bg:SendKeyEvent(_T, bX, _F, game)
								if bY and bY > 0 then
									_tkw(bY)
								end
								bg:SendKeyEvent(_F, bX, _F, game)
							end)
						end
						bB.sendKey = bW
						local function bX()
							if bg and type(bg.SendMouseButtonEvent) == "function" then
								return _pc(function()
									bg:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
									_tkw(0.03)
									bg:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
								end)
							end
							return _F
						end
						bB.sendMouseClick = bX
						local function bY(bZ, b0, fn)
							if bz.Conns[bZ] then
								_pc(function()
									bz.Conns[bZ]:Disconnect()
								end)
								bz.Conns[bZ] = nil
							end
							if not b0 or type(fn) ~= "function" then
								return nil
							end
							local ok, b1 = _pc(function()
								return b0:Connect(fn)
							end)
							if ok and b1 then
								bz.Conns[bZ] = b1
								return b1
							end
							return nil
						end
						bB.connectSignal = bY
						local function bZ(b0)
							local b1 = bz.Conns[b0]
							if b1 then
								_pc(function()
									b1:Disconnect()
								end)
								bz.Conns[b0] = nil
							end
						end
						bB.disconnectSignal = bZ
						local function b0(b1)
							local b2 = bu("makefolder")
							if type(b2) ~= "function" then
								return
							end
							local b3 = {}
							for b4 in string.gmatch(_ts(b1 or ""), "[^/]+") do
								_tin(b3, b4)
							end
							if #b3 <= 1 then
								return
							end
							local b4 = ""
							for i = 1, #b3 - 1 do
								b4 = (i == 1) and b3[i] or (b4 .. "/" .. b3[i])
								_pc(b2, b4)
							end
						end
						bB.ensureParentFolders = b0
						local function b1(b2)
							local b3 = bu("isfile")
							local b4 = bu("readfile")
							if type(b3) ~= "function" or type(b4) ~= "function" or not be then
								return nil
							end
							local b5, b6 = _pc(b3, b2)
							if not b5 or not b6 then
								return nil
							end
							local b7, b8 = _pc(b4, b2)
							if not b7 or type(b8) ~= "string" or #b8 == 0 then
								return nil
							end
							local b9, b_ = _pc(be.JSONDecode, be, b8)
							if b9 and type(b_) == "table" then
								return b_
							end
							return nil
						end
						bB.readJsonFile = b1
						local function b2(b3, b4)
							local b5 = bu("writefile")
							if type(b5) ~= "function" or not be or type(b4) ~= "table" then
								return _F
							end
							b0(b3)
							local b6, b7 = _pc(be.JSONEncode, be, b4)
							if not b6 or type(b7) ~= "string" then
								return _F
							end
							return _pc(b5, b3, b7)
						end
						bB.writeJsonFile = b2
						local function b3()
							local b4 = bJ()
							if not b4 or not a9 then
								return nil
							end
							local b5 = a9:FindFirstChild("AliveData")
							if b5 then
								return b5:FindFirstChild(b4.Name)
							end
							return nil
						end
						bB.getAliveDataNode = b3
						local function b4()
							local b5 = { beli = 0, level = 1, rods = {}, bait = nil }
							local function b6(b7)
								if _tf(b7) ~= "Instance" then
									return
								end
								for _, b8 in _ip({ "Beli", "Money", "Cash", "Gold", "Currency" }) do
									local b9 = _tn(b7:GetAttribute(b8))
									if b9 and b9 > b5.beli then
										b5.beli = b9
									end
								end
								for _, b8 in _ip({ "Level", "Lvl", "RankLevel" }) do
									local b9 = _tn(b7:GetAttribute(b8))
									if b9 and b9 > b5.level then
										b5.level = b9
									end
								end
								for _, b8 in _ip(b7:GetDescendants()) do
									if b8:IsA("NumberValue") or b8:IsA("IntValue") then
										local b9 = b8.Name:lower()
										if b9:find("beli") or b9:find("money") or b9:find("cash") then
											b5.beli = _mx(b5.beli, _tn(b8.Value) or 0)
										elseif b9 == "level" or b9 == "lvl" then
											b5.level = _mx(b5.level, _tn(b8.Value) or 1)
										end
									elseif b8:IsA("StringValue") then
										local b9 = b8.Name:lower()
										if b9:find("bait") and b8.Value ~= "" then
											b5.bait = b8.Value
										end
									end
								end
							end
							if bi then
								b6(bi)
								local ls = bi:FindFirstChild("leaderstats")
								if ls then
									b6(ls)
								end
								local b7 = bi:FindFirstChild("Data")
									or bi:FindFirstChild("PlayerData")
									or bi:FindFirstChild("Stats")
								if b7 then
									b6(b7)
								end
							end
							local b7 = b3()
							if b7 then
								b6(b7)
							end
							return b5
						end
						bB.readPlayerStats = b4
						local function b5(b6)
							local b7 = {}
							if b6 then
								_tin(b7, "--")
							end
							if a8 then
								for _, b8 in _ip(a8:GetPlayers()) do
									if b8 ~= bi then
										_tin(b7, b8.Name)
									end
								end
							end
							table.sort(b7, function(a, b)
								if a == "--" then
									return _T
								end
								if b == "--" then
									return _F
								end
								return a < b
							end)
							return b7
						end
						bB.getOtherPlayerNames = b5
					end
					do
						bC.STYLE_TRAINERS = a6.STYLE_TRAINERS
							or {
								"Flashstep Trainer- Midori",
								"Geppo Trainer- Sir Little Legs",
								"Kick style trainer- Juno",
								"Mysterious Trainer",
								"Rayleigh",
								"Fisherman Subclass NPC Levi",
							}
						bC.WEAPON_TRAINERS = a6.WEAPON_TRAINERS
							or {
								"Katana Trainer",
								"Dagger Trainer",
								"Hunter's Axe Trainer",
								"Chain Sword Trainer",
								"Firearm Specialist Trainer",
								"Fists Trainer",
							}
						bC.MOVE_TRAINERS = { "Flashstep Trainer- Midori", "Geppo Trainer- Sir Little Legs" }
						bC.SUBCLASS_TRAINERS = { "Fisherman Subclass NPC Levi", "Mysterious Trainer", "Rayleigh" }
						bC.DEFAULT_FISHING_SPOT = _vn(14963, 18, 10930)
						bC.FISH_SHOP_FALLBACK = _vn(14963, 18, 10930)
						bC.DefaultFishingConfig = {
							Rods = {
								{ name = "Basic Rod", price = 0, luck = 1, levelReq = 0 },
								{ name = "Good Rod", price = 5000, luck = 2, levelReq = 5 },
								{ name = "Super Rod", price = 25000, luck = 4, levelReq = 15 },
								{ name = "Golden Rod", price = 100000, luck = 8, levelReq = 30 },
							},
							BaitOrder = { "Basic Bait", "Worm Bait", "Shrimp Bait", "Golden Bait" },
							Bait = {
								["Basic Bait"] = { price = 100, luck = 1 },
								["Worm Bait"] = { price = 500, luck = 2 },
								["Shrimp Bait"] = { price = 2000, luck = 3 },
								["Golden Bait"] = { price = 10000, luck = 5 },
							},
						}
						local bI = nil
						local function bJ()
							if bI then
								return bI
							end
							local bK = { Rods = {}, BaitOrder = {}, Bait = {} }
							for _, bL in _ip(bC.DefaultFishingConfig.Rods) do
								_tin(
									bK.Rods,
									{ name = bL.name, price = bL.price, luck = bL.luck, levelReq = bL.levelReq }
								)
							end
							for _, bL in _ip(bC.DefaultFishingConfig.BaitOrder) do
								_tin(bK.BaitOrder, bL)
							end
							for bL, bM in _pr(bC.DefaultFishingConfig.Bait) do
								bK.Bait[bL] = { price = bM.price, luck = bM.luck }
							end
							if a9 then
								local bL =
									{ a9:FindFirstChild("FishingConfig", _T), a9:FindFirstChild("FishingContents", _T) }
								local bM = bu("require")
								for _, bN in _ip(bL) do
									if bN and bN:IsA("ModuleScript") then
										local ok, bO
										if type(bM) == "function" then
											ok, bO = _pc(bM, bN)
										else
											ok, bO = _pc(require, bN)
										end
										if ok and type(bO) == "table" then
											if type(bO.BaitOrder) == "table" and #bO.BaitOrder > 0 then
												bK.BaitOrder = bO.BaitOrder
											end
											if type(bO.Bait) == "table" then
												for k, v in _pr(bO.Bait) do
													if type(v) == "table" then
														bK.Bait[k] = v
													end
												end
											end
											if type(bO.Rods) == "table" and #bO.Rods > 0 then
												bK.Rods = bO.Rods
											end
											break
										end
									end
								end
							end
							bI = bK
							return bK
						end
						bC.getFishingConfig = bJ
						local function bK()
							local bL = {}
							if not bh then
								return bL
							end
							local bM = {
								bh:FindFirstChild("Islands"),
								bh:FindFirstChild("Map"),
								bh:FindFirstChild("Locations"),
							}
							for _, bN in _ip(bM) do
								if bN then
									for _, bO in _ip(bN:GetChildren()) do
										local bP = bB.resolvePosition(bO)
										if bP then
											bL[bO.Name] = bP
										end
									end
								end
							end
							if not bL["Foosha Village"] then
								local bN = bh:FindFirstChild("Foosha Village", _T)
								local bO = bN and bB.resolvePosition(bN)
								if bO then
									bL["Foosha Village"] = bO
								end
							end
							return bL
						end
						bC.collectIslands = bK
						local function bL()
							local bM = { ["Foosha Village"] = _T }
							local bN = { "Foosha Village" }
							for bO in _pr(bK()) do
								if not bM[bO] then
									bM[bO] = _T
									_tin(bN, bO)
								end
							end
							table.sort(bN)
							return bN
						end
						bC.getIslandNames = bL
						local function bM(bN)
							local bO = bN
							if not bO then
								local bP = bB.getHRP()
								bO = bP and bP.Position
							end
							if not bO then
								return nil, math.huge
							end
							local bP = nil
							local bQ = math.huge
							for bR, bS in _pr(bK()) do
								local dx = bS.X - bO.X
								local dz = bS.Z - bO.Z
								local d = _mq(dx * dx + dz * dz)
								if d < bQ then
									bQ = d
									bP = bR
								end
							end
							return bP, bQ
						end
						bC.nearestIsland = bM
						local function bN(bO, bP)
							if type(bO) ~= "string" or #bO == 0 or not bh then
								return nil
							end
							local bQ = bP
							if not bQ then
								local bR = bB.getHRP()
								bQ = bR and bR.Position or _V3.zero
							end
							local bR = nil
							local bS = math.huge
							local function bT(bU)
								if _tf(bU) ~= "Instance" then
									return
								end
								if bU:GetAttribute("Hidden") or bU:GetAttribute("Disabled") then
									return
								end
								local bV = bB.resolvePosition(bU)
								if not bV or bV.Y >= 20000 then
									return
								end
								local d = (bV - bQ).Magnitude
								if d < bS then
									bS = d
									bR = bU
								end
							end
							local bU = {
								bh:FindFirstChild("Interactions"),
								bh:FindFirstChild("NPCs"),
								bh:FindFirstChild("Live"),
								bh,
							}
							for _, bV in _ip(bU) do
								if bV then
									for _, bW in _ip(bV:GetChildren()) do
										if bW.Name == bO or bW.Name:sub(1, #bO) == bO then
											bT(bW)
										end
									end
									local bW = bV:FindFirstChild(bO, _T)
									if bW then
										bT(bW)
									end
								end
							end
							return bR, bS
						end
						bC.findNPC = bN
						local function bO(bP)
							local bQ = {}
							local bR = {}
							local bS = bP or { bC.STYLE_TRAINERS, bC.MOVE_TRAINERS, bC.SUBCLASS_TRAINERS }
							for _, bT in _ip(bS) do
								for _, bU in _ip(bT) do
									if not bR[bU] then
										bR[bU] = _T
										_tin(bQ, bU)
									end
								end
							end
							return bQ
						end
						bC.collectLoadedTrainers = bO
					end
					do
						local function bI(bJ, bK)
							if _tf(bJ) ~= "Vector3" or not bh then
								return nil
							end
							local bL = _RP.new()
							bL.FilterType = Enum.RaycastFilterType.Exclude
							local bM = {}
							local bN = bh:FindFirstChild("Live")
							local bO = bh:FindFirstChild("Interactions")
							local bP = bB.getChar()
							if bN then
								_tin(bM, bN)
							end
							if bO then
								_tin(bM, bO)
							end
							if bP then
								_tin(bM, bP)
							end
							bL.FilterDescendantsInstances = bM
							return bh:Raycast(bJ + _vn(0, 60, 0), _vn(0, -(bK or 400), 0), bL)
						end
						bD.groundRaycast = bI
						local function bJ(bK)
							if _tf(bK) ~= "Vector3" then
								return nil
							end
							local bL = bI(bK, 600)
							if bL and bL.Position then
								return _vn(bK.X, bL.Position.Y + 3.5, bK.Z)
							end
							return bK + _vn(0, 3, 0)
						end
						bD.landingPosition = bJ
						local function bK(bL, bM)
							if _tf(bL) ~= "Vector3" then
								return _F
							end
							bB.fireRemote("StreamAround", bL)
							if bi and type(bi.RequestStreamAroundAsync) == "function" then
								_pc(bi.RequestStreamAroundAsync, bi, bL)
							end
							if bM then
								local bN = os.clock()
								while os.clock() - bN < 6 do
									if bz.Unloaded or S.Unloaded then
										return _F
									end
									if bI(bL, 400) then
										return _T
									end
									_tkw(0.25)
								end
								return _F
							end
							return _T
						end
						bD.streamAround = bK
						local function bL()
							if bz.TweenHoldKey then
								bz.TweenHoldKey = _F
								if bg and type(bg.SendKeyEvent) == "function" then
									_pc(function()
										bg:SendKeyEvent(_F, Enum.KeyCode.W, _F, game)
									end)
								end
							end
						end
						local function bM()
							bz.TweenToken = bz.TweenToken + 1
							bz.TweenActive = _F
							bz.TweenGoal = nil
							bz.TweenCancelFn = nil
							if bz.ActiveRobloxTween then
								_pc(function()
									bz.ActiveRobloxTween:Cancel()
								end)
								bz.ActiveRobloxTween = nil
							end
							if type(a6.cancelActiveTween) == "function" then
								_pc(a6.cancelActiveTween)
							end
							bL()
						end
						bD.cancelTween = bM
						local function bN(bO, bP)
							bM()
							local bQ = bB.getHRP()
							if not bQ then
								return _F
							end
							local cf = bB.resolveCFrame(bO)
							if not cf then
								return _F
							end
							if _tf(bP) == "Vector3" then
								local bR = _vn(bP.X, cf.Position.Y, bP.Z)
								if (bR - cf.Position).Magnitude > 0.1 then
									cf = _CF.lookAt(cf.Position, bR)
								end
							end
							bQ.AssemblyLinearVelocity = _V3.zero
							bQ.AssemblyAngularVelocity = _V3.zero
							bQ.CFrame = cf
							return _T
						end
						bD.teleportTo = bN
						local function bO(bP, bQ)
							local bR = type(bQ) == "table" and bQ or {}
							local bS = bB.resolveCFrame(bP)
							if not bS then
								return _F
							end
							if _tf(bR.lookAt) == "Vector3" then
								local bT = _vn(bR.lookAt.X, bS.Position.Y, bR.lookAt.Z)
								if (bT - bS.Position).Magnitude > 0.1 then
									bS = _CF.lookAt(bS.Position, bT)
								end
							end
							local bT = bB.getHRP()
							if not bT then
								return _F
							end
							bM()
							bz.TweenToken = bz.TweenToken + 1
							local bU = bz.TweenToken
							if (bS.Position - bT.Position).Magnitude <= 1.2 then
								bT.AssemblyLinearVelocity = _V3.zero
								bT.CFrame = bS
								return _T
							end
							bz.TweenGoal = bS
							bz.TweenCFrame = _cf(bT.Position)
							bz.TweenCancelFn = type(bR.stopWhen) == "function" and bR.stopWhen or nil
							bz.TweenActive = _T
							if bR.holdW ~= _F and bg and type(bg.SendKeyEvent) == "function" then
								_pc(function()
									bg:SendKeyEvent(_T, Enum.KeyCode.W, _F, game)
									bz.TweenHoldKey = _T
								end)
							end
							if bR.wait ~= _F then
								while bz.TweenActive and bz.TweenToken == bU do
									if bz.Unloaded or S.Unloaded then
										bM()
										return _F
									end
									_tkw(0.05)
								end
								return _T
							end
							return _T
						end
						bD.tweenTo = bO
						local function bP(dt)
							if not bz.TweenActive then
								return
							end
							local bQ = bz.TweenGoal
							local bR = bz.TweenCFrame
							if not bQ or not bR then
								bM()
								return
							end
							if bz.TweenCancelFn then
								local ok, bS = _pc(bz.TweenCancelFn)
								if ok and bS then
									bM()
									return
								end
							end
							local bS = bB.getHRP()
							if not bS then
								bM()
								return
							end
							local bT = bQ.Position - bR.Position
							local bU = bT.Magnitude
							if bU <= 1.2 then
								bS.AssemblyLinearVelocity = _V3.zero
								bS.AssemblyAngularVelocity = _V3.zero
								bS.CFrame = bQ
								bM()
								return
							end
							local bV = _tn(bt("TravelSpeed", bl.TravelSpeed or bl.FarmTweenSpeed or 120)) or 120
							bV = _mc(bV, 15, 500)
							local bW = _mn(bV * (dt or 0.016), bU)
							local bX = bR.Position + bT.Unit * bW
							local bY = _vn(bT.X, 0, bT.Z)
							if bY.Magnitude > 0.05 then
								bR = _CF.lookAt(bX, bX + bY.Unit)
							else
								bR = _cf(bX)
							end
							bz.TweenCFrame = bR
							bS.AssemblyLinearVelocity = _V3.zero
							bS.AssemblyAngularVelocity = _V3.zero
							bS.CFrame = bR
						end
						bD.stepTweenRender = bP
						local function bQ(bR, bS)
							local bT = type(bS) == "table" and bS or {}
							local bU = bB.resolvePosition(bR)
							if not bU then
								return _F
							end
							if bT.stream ~= _F then
								bK(bU, bT.waitForGround == _T)
							end
							local bV = bT.useLanding and bJ(bU) or bU
							local bW = _cf(bV)
							if _tf(bT.lookAt) == "Vector3" then
								local bX = _vn(bT.lookAt.X, bV.Y, bT.lookAt.Z)
								if (bX - bV).Magnitude > 0.1 then
									bW = _CF.lookAt(bV, bX)
								end
							elseif _tf(bR) == "CFrame" then
								bW = _cf(bV) * bR.Rotation
							end
							local bX = bT.method or bt("TravelMethod", bl.TravelMethod or "Teleport")
							if bX == "Tween" then
								local bY = bT.safeAltitude
								if bY == nil then
									bY = bt("SafeAltitudeTween", bl.SafeAltitudeTween)
								end
								local bZ = bB.getHRP()
								if bY and bZ and bT.wait ~= _F then
									local b0 = _vn(bV.X - bZ.Position.X, 0, bV.Z - bZ.Position.Z).Magnitude
									if b0 > 220 then
										local b1 = _mx(bZ.Position.Y, bV.Y)
											+ (_tn(bt("SafeAltitudeHeight", bl.SafeAltitudeHeight or 140)) or 140)
										local b2 = _vn(bZ.Position.X, b1, bZ.Position.Z)
										local b3 = _vn(bV.X, b1, bV.Z)
										if not bO(b2, { wait = _T, holdW = _T, stopWhen = bT.stopWhen }) then
											return _F
										end
										if not bO(b3, { wait = _T, holdW = _T, stopWhen = bT.stopWhen }) then
											return _F
										end
									end
								end
								return bO(bW, bT)
							else
								return bN(bW, bT.lookAt)
							end
						end
						bD.goTo = bQ
						local function bR(bS, bT)
							local bU = bC.collectIslands()
							local bV = bU[bS]
							if not bV then
								return _F
							end
							bK(bV, _T)
							local bW = bJ(bV)
							return bQ(bW, bT)
						end
						bD.toIsland = bR
						local function bS(bT, bU)
							local bV = type(bU) == "table" and bU or {}
							local bW = bC.findNPC(bT)
							if not bW then
								return _F, nil
							end
							local bX = bB.resolvePart(bW)
							if not bX then
								return _F, bW
							end
							local bY = bX.Position + _vn(0, 2, 4)
							local ok =
								bQ(bY, { lookAt = bX.Position, method = bV.method, wait = bV.wait, stream = bV.stream })
							if ok and bV.interact ~= _F then
								_tkw(bV.interactDelay or 0.35)
								bB.firePrompt(bW)
							end
							return ok, bW
						end
						bD.toNPC = bS
					end
					do
						local function bI()
							local bJ = bB.readJsonFile(bo)
							if bJ then
								for bK, bL in _pr(bJ) do
									if type(bK) == "string" and type(bL) == "table" then
										bz.SavedFishingSpots[bK] =
											_vn(_tn(bL[1]) or 0, _tn(bL[2]) or 0, _tn(bL[3]) or 0)
									end
								end
							end
						end
						bE.loadFishingSpots = bI
						local function bJ()
							local bK = {}
							for bL, bM in _pr(bz.SavedFishingSpots) do
								if _tf(bM) == "Vector3" then
									bK[bL] = { bM.X, bM.Y, bM.Z }
								end
							end
							return bB.writeJsonFile(bo, bK)
						end
						bE.saveFishingSpots = bJ
						local function bK()
							local bL = { "Default Spot", "Where I Stand" }
							local bM = {}
							for bN in _pr(bz.SavedFishingSpots) do
								if bN ~= "Default Spot" and bN ~= "Where I Stand" then
									_tin(bM, bN)
								end
							end
							table.sort(bM)
							for _, bN in _ip(bM) do
								_tin(bL, bN)
							end
							return bL
						end
						bE.getSpotPickerValues = bK
						local function bL()
							if
								bj
								and bj.Options
								and bj.Options.FishSpotPicker
								and bj.Options.FishSpotPicker.SetValues
							then
								_pc(bj.Options.FishSpotPicker.SetValues, bj.Options.FishSpotPicker, bK())
							end
						end
						bE.refreshSpotPickerDropdown = bL
						local function bM(bN)
							local bO = bB.getHRP()
							local bP = bB.trimString(bN or bt("FishSpotName", bl.FishSpotName or ""))
							if not bO or #bP == 0 or bP == "Default Spot" or bP == "Where I Stand" then
								bw("Fishing Spot", "Type a spot name first", 3)
								return _F
							end
							bz.SavedFishingSpots[bP] = bO.Position
							bJ()
							bl.FishSpotPicker = bP
							bL()
							bw("Fishing Spot", "Saved spot: " .. bP, 2.5)
							return _T
						end
						bE.saveNamedSpot = bM
						local function bN(bO)
							local bP = bB.trimString(bO or bt("FishSpotPicker", bl.FishSpotPicker or ""))
							if #bP == 0 or bP == "Default Spot" or bP == "Where I Stand" then
								bw("Fishing Spot", "Pick one to remove first", 3)
								return _F
							end
							if not bz.SavedFishingSpots[bP] then
								bw("Fishing Spot", "No saved spot named " .. bP, 3)
								return _F
							end
							bz.SavedFishingSpots[bP] = nil
							bJ()
							if bl.FishSpotPicker == bP then
								bl.FishSpotPicker = "Default Spot"
							end
							bL()
							bw("Fishing Spot", "Removed " .. bP, 2.5)
							return _T
						end
						bE.deleteNamedSpot = bN
						local function bO()
							local bP = bt("FishSpotPicker", bl.FishSpotPicker or "Default Spot")
							if bP == "Where I Stand" then
								local bQ = bB.getHRP()
								return bQ and bQ.Position or bC.DEFAULT_FISHING_SPOT
							elseif bP == "Default Spot" then
								local bQ = bz.SavedFishingSpots[bt("FishSpotName", bl.FishSpotName or "Default")]
								return bQ or bC.DEFAULT_FISHING_SPOT
							end
							return bz.SavedFishingSpots[bP] or bC.DEFAULT_FISHING_SPOT
						end
						bE.getSelectedSpotPosition = bO
						local function bP(bQ)
							if not bQ or not bh then
								return _F, nil
							end
							local bR = bQ.CFrame.LookVector
							local bS = bQ.Position
							local bT = bh:FindFirstChildOfClass("Terrain")
							for bU = 8, 36, 7 do
								local bV = bS + bR * bU + _vn(0, -6, 0)
								if bT then
									local bW = Region3.new(bV - _vn(4, 6, 4), bV + _vn(4, 6, 4)):ExpandToGrid(4)
									local ok, bX = _pc(bT.ReadVoxels, bT, bW, 4)
									if ok and type(bX) == "table" then
										for x = 1, #bX do
											for y = 1, #bX[x] do
												for z = 1, #bX[x][y] do
													if bX[x][y][z] == Enum.Material.Water then
														return _T, bV
													end
												end
											end
										end
									end
								end
								local bW = bh:Raycast(bS + bR * bU + _vn(0, 15, 0), _vn(0, -45, 0))
								if bW and bW.Instance then
									local n = bW.Instance.Name:lower()
									if
										bW.Material == Enum.Material.Water
										or n:find("ocean")
										or n:find("water")
										or n:find("sea")
									then
										return _T, bW.Position
									end
								end
							end
							local bU = bh:FindFirstChild("Ocean") or bh:FindFirstChild("Water")
							if bU then
								return _T, bS + bR * 18
							end
							return _F, nil
						end
						bE.findWaterAhead = bP
						local function bQ(bR)
							if _tf(bR) ~= "Instance" or not bR:IsA("Tool") then
								return _F
							end
							local bS = bR.Name:lower()
							return bS:find("rod") ~= nil
								or bR:GetAttribute("IsRod") == _T
								or bR:GetAttribute("Rod") ~= nil
						end
						bE.isRodTool = bQ
						local function bR()
							local bS = bB.getChar()
							if bS then
								for _, bT in _ip(bS:GetChildren()) do
									if bQ(bT) then
										return bT, _T
									end
								end
							end
							if bi then
								local bp = bi:FindFirstChildOfClass("Backpack")
								if bp then
									for _, bT in _ip(bp:GetChildren()) do
										if bQ(bT) then
											return bT, _F
										end
									end
								end
							end
							return nil, _F
						end
						bE.findRodTool = bR
						local function bS()
							local bT, bU = bR()
							if not bT then
								return nil
							end
							if bU then
								return bT
							end
							local bV = bB.getHum()
							if bV then
								_pc(bV.EquipTool, bV, bT)
								return bT
							end
							return nil
						end
						bE.equipRod = bS
						local function bT(bU)
							if bR() ~= nil then
								return _T
							end
							if type(bU) == "table" and type(bU.Rods) == "table" then
								for _, r in _ip(bU.Rods) do
									if type(r) == "table" and r.owned then
										return _T
									end
								end
							end
							return _F
						end
						bE.ownsAnyRod = bT
						local function bU()
							local bV = bC.getFishingConfig()
							local bW = bB.readPlayerStats()
							local bX = bR()
							local bY = bX and bX.Name or ""
							local bZ = nil
							for _, b0 in _ip(bV.Rods or {}) do
								if type(b0) == "table" and not b0.owned and b0.name ~= bY then
									local b1 = _tn(b0.levelReq or b0.level or 0) or 0
									local b2 = _tn(b0.price) or math.huge
									if b1 <= (bW.level or 1) and b2 <= (bW.beli or 0) then
										if not bZ or (_tn(b0.luck) or 0) > (_tn(bZ.luck) or 0) then
											bZ = b0
										end
									end
								end
							end
							return bZ
						end
						bE.pickBestAffordableRod = bU
						local function bV()
							local bW = bC.getFishingConfig()
							local bX = bB.readPlayerStats()
							local bY = (bX.beli or 0) * 0.5
							local bZ = nil
							for _, b0 in _ip(bW.BaitOrder or {}) do
								local b1 = bW.Bait and bW.Bait[b0]
								if type(b1) == "table" and (_tn(b1.price) or math.huge) <= bY then
									bZ = b0
								end
							end
							return bZ
						end
						bE.pickBestAffordableBait = bV
						local function bW(bX)
							local bY = bX or bt("ShopBait", bl.ShopBait or "Basic Bait")
							if not bY or bY == "" then
								bw("Fishing Shop", "no bait selected", 3)
								return _F
							end
							local bZ, b0 = bB.invokeRemoteTimeout("FishingShop", 5, "buyBait", bY)
							if not b0 then
								bw("Fishing Shop", "shop didn't answer", 3)
								return _F
							end
							bB.invokeRemoteTimeout("FishingShop", 5, "activateBait", bY)
							return bZ ~= _F
						end
						bE.buyAndActivateBait = bW
						local function bX(bY)
							local bZ = bY or bt("ShopRod", bl.ShopRod or "Basic Rod")
							if not bZ or bZ == "" then
								return _F
							end
							local b0, ok = bB.invokeRemoteTimeout("FishingShop", 5, "buy", bZ)
							if not ok then
								bw("Fishing Shop", "shop didn't answer", 3)
								return _F
							end
							return b0 ~= _F
						end
						bE.buyRod = bX
						local function bY()
							if bh then
								local bZ = bh:FindFirstChild("Fish Shop") or bh:FindFirstChild("Fishing Shop", _T)
								local b0 = bZ and bB.resolvePosition(bZ)
								if b0 then
									return b0 + _vn(0, 4, 0)
								end
							end
							return bC.FISH_SHOP_FALLBACK
						end
						bE.getFishShopPosition = bY
						local function bZ(b0)
							local b1 = bB.getHRP()
							local b2 = bz.FishStartPos or (b1 and b1.Position)
							local b3 = bY()
							bD.goTo(b3, { stream = _T, wait = _T })
							_tkw(0.45)
							local b4, b5 = bB.invokeRemoteTimeout("FishingShop", 6, "sellFish")
							bz.LastSellAt = os.clock()
							bz.CatchesSinceSell = 0
							if not b5 then
								bw("Fish Shop", "shop didn't answer", 3)
							elseif type(b4) == "table" and b4.msg then
								bw("Fish Shop", _ts(b4.msg), 3)
							end
							if b0 then
								local b6 = bO() or b2
								if b6 then
									_tkw(0.25)
									bD.goTo(b6, { stream = _F, wait = _T })
								end
							end
							return b4
						end
						bE.sellFishAtShop = bZ
						local function b0()
							local b1 = bB.getChar()
							if b1 then
								local b2 = b1:FindFirstChild("Chest")
								if b2 and b2:IsA("ObjectValue") and b2.Value then
									return b2.Value
								end
							end
							if bh then
								local fx = bh:FindFirstChild("FX")
								local b2 = fx and fx:FindFirstChild("Chests")
								if b2 then
									for _, ch in _ip(b2:GetChildren()) do
										local b3 = ch:FindFirstChild("Carrier")
										if b3 and b3:IsA("ObjectValue") and b3.Value == bi then
											return ch
										end
									end
								end
							end
							return nil
						end
						bE.findCarriedChest = b0
						local function b1()
							local b2 = b0()
							if not b2 then
								return _F
							end
							local b3 = bO()
							local b4 = os.clock()
							while b0() and os.clock() - b4 < 45 do
								if bz.Unloaded or S.Unloaded then
									break
								end
								local b5, b6 = bD.toNPC("Item Appraiser", { interact = _T, interactDelay = 0.45 })
								if not b5 or not b6 then
									bB.fireRemote("AppraiseChest")
									bB.invokeRemoteTimeout("ChestAppraiser", 4, "Appraise")
									_tkw(1.5)
								else
									bB.firePrompt(b6)
									bB.fireRemote("AppraiseChest")
									_tkw(1.0)
								end
								if not b0() then
									break
								end
							end
							if b3 then
								bD.goTo(b3, { stream = _F, wait = _T })
							end
							return _T
						end
						bE.appraiseCarriedChests = b1
						local function b2()
							if not bh or not bi then
								return nil
							end
							for _, b3 in _ip(bh:GetDescendants()) do
								if b3:IsA("BasePart") or b3:IsA("Model") then
									local b4 = b3.Name:lower()
									if b4:find("bobber") or b4:find("float") then
										local b5 = b3:GetAttribute("Owner") or b3:GetAttribute("Player")
										if not b5 or _ts(b5) == bi.Name or _ts(b5) == _ts(bi.UserId) then
											return b3
										end
									end
								end
							end
							return nil
						end
						local function b3(b4, b5)
							if b5 then
								if
									b5:GetAttribute("Bite")
									or b5:GetAttribute("Biting")
									or b5:GetAttribute("HasFish")
								then
									return _T
								end
							end
							if b4 then
								if
									b4:GetAttribute("Bite")
									or b4:GetAttribute("Reeling")
									or b4:GetAttribute("CatchReady")
								then
									return _T
								end
							end
							local b6 = bB.getChar()
							if b6 and (b6:GetAttribute("FishBite") or b6:GetAttribute("Biting")) then
								return _T
							end
							if bi then
								local b7 = bi:FindFirstChildOfClass("PlayerGui")
								if b7 then
									local b8 = b7:FindFirstChild("FishingGui")
										or b7:FindFirstChild("FishMinigame")
										or b7:FindFirstChild("Fishing")
									if b8 and b8:IsA("ScreenGui") and b8.Enabled then
										return _T
									end
								end
							end
							return _F
						end
						local function b4()
							local b5 = bS()
							if not b5 then
								return _F
							end
							if not bB.fireRemote("FishingRod", "Cast") then
								bB.fireRemote("FishingRod", "cast")
							end
							_pc(function()
								b5:Activate()
							end)
							bz.LastCastAt = os.clock()
							bz.FishingPhase = "WaitingBite"
							return _T
						end
						bE.castOnce = b4
						local function b5()
							if not bB.fireRemote("FishingRod", "Reel") then
								bB.fireRemote("FishingRod", "reel")
							end
							bB.sendMouseClick()
							bz.LastReelAt = os.clock()
							bz.CatchesSinceSell = bz.CatchesSinceSell + 1
							bz.FishingPhase = "Idle"
							return _T
						end
						bE.reelOnce = b5
						local function b6(dt)
							local b7 = bt("AutoFish", bl.AutoFish)
							local b8 = bt("AutoRod", bl.AutoRod)
							local b9 = bt("AutoBait", bl.AutoBait)
							local b_ = bt("FishOpenChests", bl.FishOpenChests)
							local ca = os.clock()
							if b8 and ca - bz.LastRodCheckAt >= 8 then
								bz.LastRodCheckAt = ca
								local cb = bU()
								if cb and cb.name then
									bX(cb.name)
								end
							end
							if b9 and ca - bz.LastBaitCheckAt >= 12 then
								bz.LastBaitCheckAt = ca
								local cb = bB.readPlayerStats()
								if not cb.bait or cb.bait == "" then
									local cc = bV()
									if cc then
										bW(cc)
									end
								end
							end
							if b_ and ca - bz.LastChestAt >= 3 then
								bz.LastChestAt = ca
								if b0() then
									_tks(b1)
									return
								end
							end
							if not b7 then
								bz.FishingPhase = "Idle"
								return
							end
							local cb = bB.getHRP()
							if not cb then
								return
							end
							if not bz.FishStartPos then
								bz.FishStartPos = bO() or cb.Position
							end
							local cc = bt("AutoEquipRod", bl.AutoEquipRod) and bS() or bR()
							if not cc then
								if b8 then
									local ce = bU()
									if ce and ce.name then
										bX(ce.name)
									end
								end
								return
							end
							local ce = b2()
							if b3(cc, ce) then
								if ca - bz.LastReelAt >= 0.35 then
									b5()
								end
							elseif ca - bz.LastCastAt >= 1.2 and not ce then
								if bt("WaterCheckEnabled", bl.WaterCheckEnabled) then
									local cg = bP(cb)
									if not cg then
										local ci = bO()
										if ci and (ci - cb.Position).Magnitude > 10 then
											bD.goTo(ci, { stream = _F, wait = _F })
											return
										end
									end
								end
								b4()
							end
							local cg = bt("AutoSellFish", bl.AutoSellFish)
							local ci = _tn(bt("SellEvery", bl.SellEvery or 30)) or 30
							if cg and ((ca - bz.LastSellAt) >= ci or bz.CatchesSinceSell >= ci) then
								bz.LastSellAt = ca
								_tks(bZ, _T)
							end
						end
						bE.step = b6
					end
					do
						local function bI()
							local bJ = bB.readJsonFile(bq)
							if bJ then
								for bK, bL in _pr(bJ) do
									if type(bK) == "string" and type(bL) == "table" then
										bz.SavedWaypoints[bK] = _vn(_tn(bL[1]) or 0, _tn(bL[2]) or 0, _tn(bL[3]) or 0)
									end
								end
							end
						end
						bF.loadWaypoints = bI
						local function bJ()
							local bK = {}
							for bL, bM in _pr(bz.SavedWaypoints) do
								if _tf(bM) == "Vector3" then
									bK[bL] = { bM.X, bM.Y, bM.Z }
								end
							end
							return bB.writeJsonFile(bq, bK)
						end
						bF.saveWaypoints = bJ
						local function bK()
							local bL = {}
							for bM in _pr(bz.SavedWaypoints) do
								_tin(bL, bM)
							end
							table.sort(bL)
							return bL
						end
						bF.getWaypointNames = bK
						local function bL()
							if
								bj
								and bj.Options
								and bj.Options.WaypointPicker
								and bj.Options.WaypointPicker.SetValues
							then
								_pc(bj.Options.WaypointPicker.SetValues, bj.Options.WaypointPicker, bK())
							end
						end
						bF.refreshWaypointDropdown = bL
						local function bM(bN)
							local bO = bB.getHRP()
							local bP = bB.trimString(bN or bt("WaypointName", bl.WaypointName or ""))
							if not bO or #bP == 0 then
								bw("Waypoints", "Type a waypoint name first", 3)
								return _F
							end
							bz.SavedWaypoints[bP] = bO.Position
							bJ()
							bl.WaypointPicker = bP
							bL()
							bw("Waypoints", "Saved waypoint: " .. bP, 2.5)
							return _T
						end
						bF.saveCurrentWaypoint = bM
						local function bN(bO, bP)
							local bQ = bB.trimString(bO or bt("WaypointPicker", bl.WaypointPicker or ""))
							local bR = bz.SavedWaypoints[bQ]
							if not bR then
								bw("Waypoints", "Pick a saved waypoint first", 3)
								return _F
							end
							return bD.goTo(bR, { method = bP, useLanding = _F, stream = _T, wait = _F })
						end
						bF.goToWaypoint = bN
						local function bO(bP)
							local bQ = bB.trimString(bP or bt("WaypointPicker", bl.WaypointPicker or ""))
							if not bz.SavedWaypoints[bQ] then
								bw("Waypoints", "Pick a waypoint to remove first", 3)
								return _F
							end
							bz.SavedWaypoints[bQ] = nil
							bJ()
							if bl.WaypointPicker == bQ then
								bl.WaypointPicker = ""
							end
							bL()
							bw("Waypoints", "Removed waypoint: " .. bQ, 2.5)
							return _T
						end
						bF.deleteWaypoint = bO
						local function bP()
							local bQ = bh and bh:FindFirstChild("DenDenShops")
							local bR = bQ and bQ:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bR then
								bD.toIsland("Foosha Village", { wait = _T })
								_tkw(0.8)
								bQ = bh and bh:FindFirstChild("DenDenShops")
								bR = bQ and bQ:FindFirstChildWhichIsA("ProximityPrompt", _T)
							end
							if not bR then
								bw("Den Den Shop", "No Den Den shop loaded", 3)
								return _F
							end
							local bS = bB.resolvePart(bR.Parent)
							if bS then
								bD.goTo(bS.Position + _vn(0, 3, 4), { lookAt = bS.Position, wait = _T })
								_tkw(0.4)
							end
							return bB.firePrompt(bR)
						end
						bF.openDenDenShop = bP
						local function bQ()
							if not bi then
								return nil, nil
							end
							local bR = bi:FindFirstChild("Quest") or bi:FindFirstChild("ActiveQuest")
							if bR then
								for _, bS in _ip(bR:GetDescendants()) do
									if bS:IsA("Vector3Value") then
										return bS.Value, bR:GetAttribute("Island")
									elseif bS:IsA("CFrameValue") then
										return bS.Value.Position, bR:GetAttribute("Island")
									end
								end
								local x = _tn(bR:GetAttribute("X") or bR:GetAttribute("TargetX"))
								local y = _tn(bR:GetAttribute("Y") or bR:GetAttribute("TargetY"))
								local z = _tn(bR:GetAttribute("Z") or bR:GetAttribute("TargetZ"))
								if x and y and z then
									return _vn(x, y, z), bR:GetAttribute("Island")
								end
							end
							if bh then
								for _, bS in _ip({ "QuestMarker", "QuestTarget", "WaypointMarker" }) do
									local m = bh:FindFirstChild(bS, _T)
									local bT = m and bB.resolvePosition(m)
									if bT then
										return bT, nil
									end
								end
							end
							return nil, nil
						end
						bF.readQuestMarker = bQ
						local function bR()
							local bS, bT = bQ()
							if bS then
								return bD.goTo(bS, { useLanding = _T, stream = _T, wait = _F })
							elseif type(bT) == "string" and #bT > 0 then
								return bD.toIsland(bT, { wait = _F })
							end
							bw("Quest Marker", "Your quest has no marker", 3)
							return _F
						end
						bF.goToQuestMarker = bR
						local function bS()
							bB.disconnectSignal("SpectateCharAdded")
							bz.SpectatingTarget = nil
							local bT = bh and bh.CurrentCamera
							local bU = bB.getHum()
							if bT and bU then
								bT.CameraSubject = bU
								bT.CameraType = Enum.CameraType.Custom
							end
						end
						bF.stopSpectate = bS
						local function bT(bU)
							local bV = bB.trimString(bU or bt("SpectatePlayers", bl.SpectatePlayers or ""))
							if #bV == 0 or bV == "--" then
								bS()
								return _F
							end
							if bz.SpectatingTarget == bV then
								bS()
								return _F
							end
							local bW = a8 and a8:FindFirstChild(bV)
							if not bW then
								bw("Spectate", "Player not found: " .. bV, 3)
								return _F
							end
							local bX = bW.Character and bW.Character:FindFirstChildOfClass("Humanoid")
							local bY = bh and bh.CurrentCamera
							if not bX or not bY then
								bw("Spectate", "Target character not loaded", 3)
								return _F
							end
							bz.SpectatingTarget = bV
							bY.CameraSubject = bX
							bY.CameraType = Enum.CameraType.Custom
							bB.connectSignal("SpectateCharAdded", bW.CharacterAdded, function(bZ)
								_tkw(0.5)
								if bz.SpectatingTarget == bV and bZ then
									local b0 = bZ:FindFirstChildOfClass("Humanoid")
									local b1 = bh and bh.CurrentCamera
									if b0 and b1 then
										b1.CameraSubject = b0
									end
								end
							end)
							return _T
						end
						bF.spectatePlayer = bT
						local function bU(bV)
							local bW = bB.trimString(bV or bt("FlingTarget", bl.FlingTarget or ""))
							local bX = a8 and a8:FindFirstChild(bW)
							local bY = bX and bB.resolvePart(bX)
							local bZ = bB.getHRP()
							if not bY or not bZ then
								bw("Fling", "Pick a loaded player first", 3)
								return _F
							end
							local b0 = bZ.CFrame
							bZ.CFrame = bY.CFrame
							bZ.AssemblyLinearVelocity = _vn(0, 120, 0)
							bZ.AssemblyAngularVelocity = _vn(0, 6500, 0)
							_tkw(0.28)
							bZ.AssemblyLinearVelocity = _V3.zero
							bZ.AssemblyAngularVelocity = _V3.zero
							bZ.CFrame = b0
							return _T
						end
						bF.flingPlayer = bU
						local function bV(dt)
							if not bt("AttachSelected", bl.AttachSelected) then
								bz.AttachActive = _F
								return
							end
							local bW = bB.trimString(bt("AttachTargetPlayer", bl.AttachTargetPlayer or ""))
							if #bW == 0 or bW == "--" then
								return
							end
							local bX = a8 and a8:FindFirstChild(bW)
							if not bX or bX == bi then
								return
							end
							local bY = bB.resolvePart(bX)
							local bZ = bB.getHRP()
							if not bY or not bZ then
								return
							end
							bz.AttachActive = _T
							local b0 = _tn(bt("AttachHeight", bl.AttachHeight or 0)) or 0
							local b1 = _tn(bt("AttachDistance", bl.AttachDistance or -3)) or -3
							bZ.AssemblyLinearVelocity = _V3.zero
							bZ.CFrame = bY.CFrame * _cf(0, b0, b1)
						end
						bF.stepAttach = bV
						local function bW()
							local bX = bB.getHRP()
							if not bX then
								return _F
							end
							local bY = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								pos = { bX.Position.X, bX.Position.Y, bX.Position.Z },
								savedAt = os.time(),
							}
							return bB.writeJsonFile(br, bY)
						end
						bF.saveRejoinSpot = bW
						local function bX()
							local bY = bu("delfile")
							local bZ = bu("isfile")
							if type(bZ) == "function" and type(bY) == "function" then
								local ok, b0 = _pc(bZ, br)
								if ok and b0 then
									_pc(bY, br)
								end
							end
						end
						bF.clearRejoinSpot = bX
						local function bY()
							local bZ = bB.readJsonFile(br)
							if type(bZ) ~= "table" or type(bZ.pos) ~= "table" then
								return _F
							end
							if _tn(bZ.placeId) ~= game.PlaceId then
								return _F
							end
							local b0 = os.time() - (_tn(bZ.savedAt) or 0)
							if b0 > 600 then
								bX()
								return _F
							end
							bX()
							local b1 = _vn(_tn(bZ.pos[1]) or 0, _tn(bZ.pos[2]) or 0, _tn(bZ.pos[3]) or 0)
							local b2 = os.clock()
							while not bB.getHRP() and os.clock() - b2 < 12 do
								_tkw(0.25)
							end
							if bB.getHRP() then
								bD.streamAround(b1, _T)
								return bD.teleportTo(b1)
							end
							return _F
						end
						bF.tryRestoreRejoinSpot = bY
						local function bZ()
							bW()
							local b0 = bu("queue_on_teleport") or bu("queueonteleport")
							if type(b0) == "function" and type(a6.ReloadScript) == "string" then
								_pc(b0, a6.ReloadScript)
							end
							bw("Rejoining", "Rejoining this server at your current spot...", 3)
							_tkw(0.35)
							if bd and bi then
								bs("RejoinSameSpot", bd.TeleportToPlaceInstance, bd, game.PlaceId, game.JobId, bi)
							end
						end
						bF.rejoinSameSpot = bZ
						local function b0()
							return {
								"Fish Shop",
								"Den Den Shop",
								"Quest Board",
								"Chest Appraiser",
								"Nearest Chest",
								"Nearest Poneglyph",
								"Nearest Ship",
							}
						end
						bF.getLandmarkNames = b0
						local function b1(b2)
							local b3 = b2 or bt("TPLandmark", bl.TPLandmark or "Fish Shop")
							if b3 == "Fish Shop" then
								return bD.goTo(bE.getFishShopPosition(), { stream = _T, wait = _F })
							elseif b3 == "Den Den Shop" then
								return bP()
							elseif b3 == "Quest Board" then
								local b4 = bh and bh:FindFirstChild("Interactions")
								local b5 = b4
									and (b4:FindFirstChild("QuestBoard", _T) or b4:FindFirstChild("QuestBoards", _T))
								local b6 = bB.resolvePart(b5)
								if b6 then
									local ok = bD.goTo(b6.Position + _vn(0, 2, 5), { lookAt = b6.Position, wait = _T })
									if ok then
										_tkw(0.35)
										bB.firePrompt(b5)
									end
									return ok
								end
								bw("Landmarks", "No Quest Board loaded nearby", 3)
								return _F
							elseif b3 == "Chest Appraiser" then
								local ok = bD.toNPC("Item Appraiser", { interact = _T })
								if not ok then
									bw("Landmarks", "Item Appraiser not loaded nearby", 3)
								end
								return ok
							elseif b3 == "Nearest Chest" then
								local b4 = bB.getHRP()
								local fx = bh and bh:FindFirstChild("FX")
								local b5 = fx and fx:FindFirstChild("Chests")
								local b6, b7 = nil, math.huge
								if b5 then
									for _, ch in _ip(b5:GetChildren()) do
										if
											not ch:GetAttribute("LootClaimed") and not ch:GetAttribute("DawnChestOpen")
										then
											local b8 = bB.resolvePosition(ch)
											if b8 then
												local d = b4 and (b8 - b4.Position).Magnitude or 0
												if d < b7 then
													b7 = d
													b6 = b8
												end
											end
										end
									end
								end
								if b6 then
									return bD.goTo(b6 + _vn(0, 3, 2), { wait = _F })
								end
								bw("Landmarks", "No chest loaded nearby", 3)
								return _F
							elseif b3 == "Nearest Poneglyph" then
								local b4 = bB.getHRP()
								local b5 = bh and bh:FindFirstChild("PoneglyphSpawns")
								local b6, b7 = nil, math.huge
								if b5 then
									for _, b8 in _ip(b5:GetDescendants()) do
										if b8:IsA("BasePart") then
											local d = b4 and (b8.Position - b4.Position).Magnitude or 0
											if d < b7 then
												b7 = d
												b6 = b8.Position
											end
										end
									end
								end
								if b6 then
									return bD.goTo(b6 + _vn(0, 4, 0), { wait = _F })
								end
								bw("Landmarks", "No Poneglyph spot loaded nearby", 3)
								return _F
							elseif b3 == "Nearest Ship" then
								local b4 = bB.getHRP()
								local b5, b6 = nil, math.huge
								if bh then
									for _, b7 in _ip({ "Ships", "Boats", "Vehicles" }) do
										local b8 = bh:FindFirstChild(b7)
										if b8 then
											for _, b9 in _ip(b8:GetChildren()) do
												local b_ = bB.resolvePosition(b9)
												if b_ then
													local d = b4 and (b_ - b4.Position).Magnitude or 0
													if d < b6 then
														b6 = d
														b5 = b_
													end
												end
											end
										end
									end
								end
								if b5 then
									return bD.goTo(b5 + _vn(0, 5, 0), { wait = _F })
								end
								bw("Landmarks", "No ship loaded nearby", 3)
								return _F
							end
							return _F
						end
						bF.toLandmark = b1
					end
					do
						local function bI()
							for bJ, bK in _pr(bz.AnimConns) do
								_pc(function()
									bK:Disconnect()
								end)
								bz.AnimConns[bJ] = nil
							end
						end
						local function bJ(bK)
							local bL = bK or bB.getChar()
							if not bL then
								return
							end
							local bM = bL:FindFirstChildOfClass("Humanoid")
							local bN = bM and bM:FindFirstChildOfClass("Animator")
							local bO = nil
							if bN then
								local ok, bP = _pc(bN.GetPlayingAnimationTracks, bN)
								if ok then
									bO = bP
								end
							elseif bM then
								local ok, bP = _pc(bM.GetPlayingAnimationTracks, bM)
								if ok then
									bO = bP
								end
							end
							if type(bO) == "table" then
								for _, tr in _ip(bO) do
									_pc(function()
										tr:Stop(0)
									end)
								end
							end
						end
						bG.stopAllAnimations = bJ
						local function bK(bL)
							local bM = bB.getChar()
							if not bM then
								return
							end
							local bN = bM:FindFirstChildOfClass("Humanoid")
							local bO = bN and bN:FindFirstChildOfClass("Animator")
							if not bO then
								return
							end
							local ok, bP = _pc(bO.GetPlayingAnimationTracks, bO)
							if ok and type(bP) == "table" then
								for _, tr in _ip(bP) do
									_pc(function()
										tr:AdjustSpeed(bL)
									end)
								end
							end
						end
						bG.applyAnimSpeed = bK
						local function bL(bM)
							local bN = bM or bB.getChar()
							if not bN then
								return
							end
							local bO = bN:FindFirstChildOfClass("Humanoid")
							local bP = bO and bO:FindFirstChildOfClass("Animator")
							if not bP or bz.AnimConns[bP] then
								return
							end
							local ok, bQ = _pc(function()
								return bP.AnimationPlayed:Connect(function(bR)
									if bz.Unloaded or S.Unloaded then
										return
									end
									if bt("NoAnims", bl.NoAnims) then
										_pc(function()
											bR:Stop(0)
										end)
									elseif bt("AnimSpeed", bl.AnimSpeed) then
										local bS = _tn(bt("AnimSpeedSlider", bl.AnimSpeedSlider or 1.5)) or 1.5
										_pc(function()
											bR:AdjustSpeed(bS)
										end)
									end
								end)
							end)
							if ok and bQ then
								bz.AnimConns[bP] = bQ
							end
						end
						bG.bindAnimatorSpeedWatcher = bL
						local function bM(dt)
							local bN = bB.getChar()
							local bO = bB.getHum()
							local bP = bB.getHRP()
							if not bN or not bO or not bP then
								return
							end
							if bt("NoSlow", bl.NoSlow) and bO.Health > 0 then
								if bO.WalkSpeed < 16 and bO.MoveDirection.Magnitude > 0 then
									bP.CFrame = bP.CFrame + bO.MoveDirection * 16 * (dt or 0.016)
								end
							end
							if bt("WalkSpeedLock", bl.WalkSpeedLock) then
								if not bz.WalkSpeedWasActive then
									bz.OrigWalkSpeed = bO.WalkSpeed
									bz.WalkSpeedWasActive = _T
								end
								local bQ = _mc(_tn(bt("WalkSpeedValue", bl.WalkSpeedValue or 32)) or 32, 16, 500)
								if bO.WalkSpeed ~= bQ then
									bO.WalkSpeed = bQ
								end
							elseif bz.WalkSpeedWasActive then
								bz.WalkSpeedWasActive = _F
								bO.WalkSpeed = bz.OrigWalkSpeed or 16
								bz.OrigWalkSpeed = nil
							end
							if bt("Ragdoll", bl.Ragdoll) then
								if not bO.PlatformStand then
									bO.PlatformStand = _T
								end
							end
							if bt("SwimBoost", bl.SwimBoost) then
								local bQ, st = _pc(bO.GetState, bO)
								if bQ and st == Enum.HumanoidStateType.Swimming and bO.MoveDirection.Magnitude > 0 then
									local bR = _mc(_tn(bt("SwimSpeed", bl.SwimSpeed or 60)) or 60, 16, 300)
									bP.AssemblyLinearVelocity = bO.MoveDirection * bR
										+ _vn(0, bP.AssemblyLinearVelocity.Y, 0)
								end
							end
							local bQ = os.clock()
							if
								bt("AutoSoru", bl.AutoSoru)
								and bO.MoveDirection.Magnitude > 0
								and bQ - bz.LastSoruAt >= 0.45
							then
								bz.LastSoruAt = bQ
								if not bB.fireRemote("Soru") then
									bB.fireRemote("Flashstep")
								end
							end
							if
								bt("AutoGeppo", bl.AutoGeppo)
								and bO.FloorMaterial == Enum.Material.Air
								and bQ - bz.LastGeppoAt >= 0.35
							then
								if bc and bc:IsKeyDown(Enum.KeyCode.Space) then
									bz.LastGeppoAt = bQ
									if not bB.fireRemote("Geppo") then
										bB.fireRemote("Skywalk")
									end
								end
							end
							if bt("InfStamina", bl.InfStamina) then
								for _, bR in _ip({ "Stamina", "Energy" }) do
									local bS = _tn(bN:GetAttribute("Max" .. bR))
										or _tn(bi and bi:GetAttribute("Max" .. bR))
										or 100
									if bN:GetAttribute(bR) ~= nil then
										bN:SetAttribute(bR, bS)
									end
									if bi and bi:GetAttribute(bR) ~= nil then
										bi:SetAttribute(bR, bS)
									end
								end
								for _, bR in _ip({ "Exhausted", "NoStamina", "StaminaEmpty" }) do
									if bN:GetAttribute(bR) then
										bN:SetAttribute(bR, _F)
									end
								end
								local bR = bB.getAliveDataNode()
								if bR then
									for _, bS in _ip(bR:GetChildren()) do
										if bS:IsA("NumberValue") or bS:IsA("IntValue") then
											local bT = bS.Name:lower()
											if bT == "stamina" or bT == "energy" then
												local bU = bR:FindFirstChild("Max" .. bS.Name)
												bS.Value = (bU and (bU:IsA("NumberValue") or bU:IsA("IntValue")))
														and bU.Value
													or _mx(bS.Value, 100)
											end
										end
									end
								end
							end
							local bR = bO.SeatPart
							if bR and (bR:IsA("VehicleSeat") or bR:IsA("Seat")) then
								local bS = bt("VehicleSpeed", bl.VehicleSpeed)
								local bT = bt("VehicleFly", bl.VehicleFly)
								if bS or bT then
									local bU = bh and bh.CurrentCamera
									local bV = bR:FindFirstAncestorOfClass("Model")
									local bW = (bV and bV.PrimaryPart) or bR
									if bU and bW then
										local bX = _vn(bU.CFrame.LookVector.X, 0, bU.CFrame.LookVector.Z)
										local bY = _vn(bU.CFrame.RightVector.X, 0, bU.CFrame.RightVector.Z)
										local bZ = _V3.zero
										if bc then
											if bc:IsKeyDown(Enum.KeyCode.W) and bX.Magnitude > 0 then
												bZ = bZ + bX.Unit
											end
											if bc:IsKeyDown(Enum.KeyCode.S) and bX.Magnitude > 0 then
												bZ = bZ - bX.Unit
											end
											if bc:IsKeyDown(Enum.KeyCode.D) and bY.Magnitude > 0 then
												bZ = bZ + bY.Unit
											end
											if bc:IsKeyDown(Enum.KeyCode.A) and bY.Magnitude > 0 then
												bZ = bZ - bY.Unit
											end
										end
										if bT then
											local b0 = 0
											if bc then
												if bc:IsKeyDown(Enum.KeyCode.Space) then
													b0 = b0 + 1
												end
												if bc:IsKeyDown(Enum.KeyCode.LeftControl) then
													b0 = b0 - 1
												end
											end
											local b1 = bZ + _vn(0, b0, 0)
											local b2 = _mc(
												_tn(bt("VehicleFlySpeed", bl.VehicleFlySpeed or 100)) or 100,
												15,
												400
											)
											if b1.Magnitude > 0 then
												bW.AssemblyLinearVelocity = b1.Unit * b2
											else
												bW.AssemblyLinearVelocity = _vn(0, 0.5, 0)
											end
										elseif bS and bZ.Magnitude > 0 then
											local b0 = _mc(
												_tn(bt("VehicleSpeedValue", bl.VehicleSpeedValue or 120)) or 120,
												20,
												400
											)
											bW.AssemblyLinearVelocity =
												_vn(bZ.Unit.X * b0, bW.AssemblyLinearVelocity.Y, bZ.Unit.Z * b0)
										end
									end
								end
							end
							if bt("NoAnims", bl.NoAnims) then
								bL(bN)
								if bQ - bz.LastNoAnimsAt >= 0.12 then
									bz.LastNoAnimsAt = bQ
									bJ(bN)
								end
							elseif bt("AnimSpeed", bl.AnimSpeed) then
								bL(bN)
								local bS = _mc(_tn(bt("AnimSpeedSlider", bl.AnimSpeedSlider or 1.5)) or 1.5, 0.1, 200)
								bK(bS)
							end
						end
						bG.step = bM
						local function bN(dt)
							if not bt("Spin", bl.Spin) then
								return
							end
							local bO = bB.getHRP()
							if bO then
								local bP = _mc(_tn(bt("SpinSpeed", bl.SpinSpeed or 24)) or 24, 1, 120)
								bO.CFrame = bO.CFrame * _ca(0, _mr(bP * 60) * (dt or 0.016), 0)
							end
						end
						bG.stepSpinRender = bN
						local function bO()
							if bz.CameraBackup then
								return
							end
							local bP = bh and bh.CurrentCamera
							bz.CameraBackup = {
								MaxZoom = bi and bi.CameraMaxZoomDistance or 128,
								MinZoom = bi and bi.CameraMinZoomDistance or 0.5,
								CameraMode = bi and bi.CameraMode or Enum.CameraMode.Classic,
								FOV = bP and bP.FieldOfView or 70,
							}
						end
						local function bP()
							local bQ = bh and bh.CurrentCamera
							local bR = bB.getHum()
							if bz.CameraBackup then
								if bi then
									_pc(function()
										bi.CameraMaxZoomDistance = bz.CameraBackup.MaxZoom
										bi.CameraMinZoomDistance = bz.CameraBackup.MinZoom
										bi.CameraMode = bz.CameraBackup.CameraMode
									end)
								end
								if bQ then
									_pc(function()
										bQ.FieldOfView = bz.CameraBackup.FOV
									end)
								end
								bz.CameraBackup = nil
							end
							if bQ then
								_pc(function()
									bQ.CameraType = Enum.CameraType.Custom
									if bR then
										bQ.CameraSubject = bR
									end
								end)
							end
							bz.FreecamWasActive = _F
							bz.FreecamPos = nil
						end
						bH.restoreAll = bP
						local function bQ(dt)
							local bR = bh and bh.CurrentCamera
							if not bR then
								return
							end
							local bS = bt("InfZoom", bl.InfZoom)
							local bT = bt("Force3rdPerson", bl.Force3rdPerson)
							local bU = bt("CustomFOV", bl.CustomFOV)
							local bV = bt("Freecam", bl.Freecam)
							if bS or bT or bU or bV then
								bO()
							end
							if bi then
								if bS and bi.CameraMaxZoomDistance < 100000 then
									bi.CameraMaxZoomDistance = 100000
								elseif not bS and bz.CameraBackup and not bT and not bU and not bV then
									bi.CameraMaxZoomDistance = bz.CameraBackup.MaxZoom
								end
								if bT then
									if bi.CameraMode ~= Enum.CameraMode.Classic then
										bi.CameraMode = Enum.CameraMode.Classic
									end
									if bi.CameraMinZoomDistance < 0.5 then
										bi.CameraMinZoomDistance = 0.5
									end
								end
							end
							if bU then
								local bW = _mc(_tn(bt("FOVValue", bl.FOVValue or 70)) or 70, 30, 120)
								if bR.FieldOfView ~= bW then
									bR.FieldOfView = bW
								end
							elseif bz.CameraBackup and not bV and not bS and not bT then
								bR.FieldOfView = bz.CameraBackup.FOV
							end
							if bV then
								if not bz.FreecamWasActive then
									bz.FreecamWasActive = _T
									bz.FreecamPos = bR.CFrame.Position
									local rx, ry = bR.CFrame:ToEulerAnglesYXZ()
									bz.FreecamAngles = _v2(rx, ry)
									bR.CameraType = Enum.CameraType.Scriptable
								end
								if bc then
									local bW = bc:GetMouseDelta()
									local bX = _tn(bt("FreeCamSens", bl.FreeCamSens or 1.0)) or 1.0
									if bc:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
										local bY = _mc(bz.FreecamAngles.X - bW.Y * 0.004 * bX, -1.48, 1.48)
										local bZ = bz.FreecamAngles.Y - bW.X * 0.004 * bX
										bz.FreecamAngles = _v2(bY, bZ)
									end
								end
								local bW = _CF.fromEulerAnglesYXZ(bz.FreecamAngles.X, bz.FreecamAngles.Y, 0)
								local bX = _V3.zero
								if bc then
									if bc:IsKeyDown(Enum.KeyCode.W) then
										bX = bX + bW.LookVector
									end
									if bc:IsKeyDown(Enum.KeyCode.S) then
										bX = bX - bW.LookVector
									end
									if bc:IsKeyDown(Enum.KeyCode.D) then
										bX = bX + bW.RightVector
									end
									if bc:IsKeyDown(Enum.KeyCode.A) then
										bX = bX - bW.RightVector
									end
									if bc:IsKeyDown(Enum.KeyCode.Space) then
										bX = bX + _V3.yAxis
									end
									if bc:IsKeyDown(Enum.KeyCode.LeftControl) then
										bX = bX - _V3.yAxis
									end
								end
								local bY = _mc(_tn(bt("FreeCamSpeed", bl.FreeCamSpeed or 0.8)) or 0.8, 0.1, 8)
								if bX.Magnitude > 0 then
									bz.FreecamPos = (bz.FreecamPos or bR.CFrame.Position)
										+ bX.Unit * (bY * 120) * (dt or 0.016)
								end
								bR.CameraType = Enum.CameraType.Scriptable
								bR.CFrame = _cf(bz.FreecamPos or bR.CFrame.Position) * bW
							elseif bz.FreecamWasActive then
								bz.FreecamWasActive = _F
								bz.FreecamPos = nil
								bR.CameraType = Enum.CameraType.Custom
								local bW = bB.getHum()
								if bW then
									bR.CameraSubject = bW
								end
							end
						end
						bH.stepRender = bQ
						bG.clearAnimHooks = bI
					end
					bE.loadFishingSpots()
					bF.loadWaypoints()
					do
						local bI = bk.FishingTab or a6.FishingTab
						if bI and type(bI.AddGroupbox) == "function" then
							if not bz.AttachedGroups.FishingExt then
								bz.AttachedGroups.FishingExt = _T
								local bJ = bI:AddGroupbox("Fishing Automation & Spots", "fish")
								if bx("AutoRod") then
									bJ:AddToggle("AutoRod", {
										Text = "Auto Rod",
										Description = "Buys the best rod you can afford",
										Default = bl.AutoRod == _T,
										Callback = function(bK)
											bl.AutoRod = bK == _T
										end,
									})
								end
								if bx("AutoBait") then
									bJ:AddToggle("AutoBait", {
										Text = "Auto Bait",
										Description = "Buys bait when you run out",
										Default = bl.AutoBait == _T,
										Callback = function(bK)
											bl.AutoBait = bK == _T
										end,
									})
								end
								if bx("FishOpenChests") then
									bJ:AddToggle("FishOpenChests", {
										Text = "Open Chests",
										Description = "Takes chests you get to an appraiser",
										Default = bl.FishOpenChests == _T,
										Callback = function(bK)
											bl.FishOpenChests = bK == _T
										end,
									})
								end
								if bx("AutoEquipRod") then
									bJ:AddToggle("AutoEquipRod", {
										Text = "Auto Equip Rod",
										Description = "Automatically equips your fishing rod",
										Default = bl.AutoEquipRod ~= _F,
										Callback = function(bK)
											bl.AutoEquipRod = bK == _T
										end,
									})
								end
								if bx("WaterCheckEnabled") then
									bJ:AddToggle("WaterCheckEnabled", {
										Text = "Check Water Ahead",
										Description = "Moves back to your spot if no water is in front",
										Default = bl.WaterCheckEnabled ~= _F,
										Callback = function(bK)
											bl.WaterCheckEnabled = bK == _T
										end,
									})
								end
								if bx("FishSpotPicker") then
									bJ:AddDropdown("FishSpotPicker", {
										Text = "Fishing Spots",
										Description = "Where you fish from",
										Values = bE.getSpotPickerValues(),
										Default = bl.FishSpotPicker or "Default Spot",
										Callback = function(bK)
											if type(bK) == "string" then
												bl.FishSpotPicker = bK
												bz.FishStartPos = bE.getSelectedSpotPosition()
											end
										end,
									})
								end
								bJ:AddButton({
									Text = "Save Spot Here",
									Description = "Saves where you stand as a fishing spot",
									Callback = function()
										bE.saveNamedSpot(bt("FishSpotName", bl.FishSpotName))
									end,
								})
								bJ:AddButton({
									Text = "Go To Spot",
									Description = "Takes you to the picked spot",
									Callback = function()
										local bK = bE.getSelectedSpotPosition()
										if bK then
											bD.goTo(bK, { stream = _T, wait = _F })
										else
											bw("Fishing Spot", "Pick a saved spot first", 3)
										end
									end,
								})
								bJ:AddButton({
									Text = "Delete Spot",
									Description = "Removes the picked saved spot",
									Callback = function()
										bE.deleteNamedSpot(bt("FishSpotPicker", bl.FishSpotPicker))
									end,
								})
								bJ:AddButton({
									Text = "Appraise Carried Chests",
									Description = "Takes carried chests to Item Appraiser",
									Callback = function()
										_tks(bE.appraiseCarriedChests)
									end,
								})
							end
						end
					end
					do
						local bI = bk.TeleportTab or a6.TeleportTab
						if bI and type(bI.AddGroupbox) == "function" then
							if not bz.AttachedGroups.TeleportExt then
								bz.AttachedGroups.TeleportExt = _T
								local bJ = bI:AddGroupbox("Travel, Subclasses & Landmarks", "compass")
								if bx("TravelMethod") then
									bJ:AddDropdown("TravelMethod", {
										Text = "Travel Method",
										Description = "Teleport jumps there, Tween glides",
										Values = { "Teleport", "Tween" },
										Default = bl.TravelMethod or "Teleport",
										Callback = function(bK)
											if type(bK) == "string" then
												bl.TravelMethod = bK
											end
										end,
									})
								end
								if bx("TravelSpeed") then
									bJ:AddSlider("TravelSpeed", {
										Text = "Tween Speed",
										Description = "How fast Tween glides",
										Default = bl.TravelSpeed or 120,
										Min = 20,
										Max = 350,
										Decimals = 0,
										Callback = function(bK)
											bl.TravelSpeed = _tn(bK) or 120
										end,
									})
								end
								bJ:AddButton({
									Text = "Stop Tween",
									Description = "Stops a tween on the way",
									Callback = function()
										bD.cancelTween()
										bw("Traversal", "Tween stopped", 2)
									end,
								})
								if bx("TPSubclassTrainer") then
									bJ:AddDropdown("TPSubclassTrainer", {
										Text = "Subclass & Move Trainers",
										Values = bC.collectLoadedTrainers(),
										Default = bl.TPSubclassTrainer or "Mysterious Trainer",
										Callback = function(bK)
											if type(bK) == "string" then
												bl.TPSubclassTrainer = bK
											end
										end,
									})
								end
								bJ:AddButton({
									Text = "Visit Subclass Trainer",
									Callback = function()
										_tks(function()
											local bK = bt("TPSubclassTrainer", bl.TPSubclassTrainer)
											local ok = bD.toNPC(bK, { interact = _T })
											if not ok then
												bw("Trainers", _ts(bK) .. " not loaded nearby", 3)
											end
										end)
									end,
								})
								bJ:AddButton({
									Text = "Go To Quest Marker",
									Description = "Takes you to your quest's spot",
									Callback = function()
										_tks(bF.goToQuestMarker)
									end,
								})
								bJ:AddButton({
									Text = "Go To Chest Appraiser",
									Callback = function()
										_tks(function()
											local ok = bD.toNPC("Item Appraiser", { interact = _T })
											if not ok then
												bw("Chest Appraiser", "Item Appraiser not loaded nearby", 3)
											end
										end)
									end,
								})
								bJ:AddButton({
									Text = "Go To Fish Shop",
									Callback = function()
										_tks(function()
											bD.goTo(bE.getFishShopPosition(), { stream = _T, wait = _F })
										end)
									end,
								})
								if bx("TPLandmark") then
									bJ:AddDropdown("TPLandmark", {
										Text = "Landmark Teleport",
										Values = bF.getLandmarkNames(),
										Default = bl.TPLandmark or "Fish Shop",
										Callback = function(bK)
											if type(bK) == "string" then
												bl.TPLandmark = bK
											end
										end,
									})
								end
								bJ:AddButton({
									Text = "Go To Landmark",
									Callback = function()
										_tks(function()
											bF.toLandmark(bt("TPLandmark", bl.TPLandmark))
										end)
									end,
								})
								if bx("SafeAltitudeTween") then
									bJ:AddToggle("SafeAltitudeTween", {
										Text = "Safe High-Altitude Tween",
										Description = "Climbs over obstacles before gliding long distances",
										Default = bl.SafeAltitudeTween == _T,
										Callback = function(bK)
											bl.SafeAltitudeTween = bK == _T
										end,
									})
								end
								local bK = bI:AddGroupbox("Player Attach & Waypoints", "pin")
								if bx("AttachTargetPlayer") then
									bK:AddDropdown("AttachTargetPlayer", {
										Text = "Attach Target",
										Description = "Pick a player to stick to",
										Values = bB.getOtherPlayerNames(_T),
										Default = bl.AttachTargetPlayer ~= "" and bl.AttachTargetPlayer or "--",
										Callback = function(bL)
											if type(bL) == "string" then
												bl.AttachTargetPlayer = bL
											end
										end,
									})
								end
								bK:AddButton({
									Text = "Refresh Attach Players",
									Callback = function()
										if
											bj
											and bj.Options
											and bj.Options.AttachTargetPlayer
											and bj.Options.AttachTargetPlayer.SetValues
										then
											_pc(
												bj.Options.AttachTargetPlayer.SetValues,
												bj.Options.AttachTargetPlayer,
												bB.getOtherPlayerNames(_T)
											)
										end
									end,
								})
								if bx("AttachSelected") then
									bK:AddToggle("AttachSelected", {
										Text = "Attach Player",
										Description = "Stick to the selected player",
										Default = bl.AttachSelected == _T,
										Callback = function(bL)
											bl.AttachSelected = bL == _T
										end,
									})
								end
								if bx("AttachHeight") then
									bK:AddSlider("AttachHeight", {
										Text = "Attach Height",
										Default = bl.AttachHeight or 0,
										Min = -15,
										Max = 25,
										Decimals = 0,
										Callback = function(bL)
											bl.AttachHeight = _tn(bL) or 0
										end,
									})
								end
								if bx("AttachDistance") then
									bK:AddSlider("AttachDistance", {
										Text = "Attach Z Offset",
										Default = bl.AttachDistance or -3,
										Min = -20,
										Max = 20,
										Decimals = 0,
										Callback = function(bL)
											bl.AttachDistance = _tn(bL) or -3
										end,
									})
								end
								bK:AddDivider()
								if bx("WaypointName") then
									bK:AddInput("WaypointName", {
										Text = "Waypoint Name",
										Default = bl.WaypointName or "Spot 1",
										Callback = function(bL)
											if type(bL) == "string" then
												bl.WaypointName = bL
											end
										end,
									})
								end
								if bx("WaypointPicker") then
									bK:AddDropdown("WaypointPicker", {
										Text = "Saved Waypoints",
										Values = bF.getWaypointNames(),
										Default = bl.WaypointPicker or "",
										Callback = function(bL)
											if type(bL) == "string" then
												bl.WaypointPicker = bL
											end
										end,
									})
								end
								bK:AddButton({
									Text = "Save Waypoint",
									Callback = function()
										bF.saveCurrentWaypoint(bt("WaypointName", bl.WaypointName))
									end,
								})
								bK:AddButton({
									Text = "TP To Waypoint",
									Callback = function()
										bF.goToWaypoint(bt("WaypointPicker", bl.WaypointPicker), "Teleport")
									end,
								})
								bK:AddButton({
									Text = "Tween To Waypoint",
									Callback = function()
										_tks(function()
											bF.goToWaypoint(bt("WaypointPicker", bl.WaypointPicker), "Tween")
										end)
									end,
								})
								bK:AddButton({
									Text = "Delete Waypoint",
									Callback = function()
										bF.deleteWaypoint(bt("WaypointPicker", bl.WaypointPicker))
									end,
								})
								bK:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back here",
									Callback = function()
										_tks(bF.rejoinSameSpot)
									end,
								})
							end
						end
					end
					do
						local bI = bk.MovementTab or a6.MovementTab
						if bI and type(bI.AddGroupbox) == "function" then
							if not bz.AttachedGroups.MovementExt then
								bz.AttachedGroups.MovementExt = _T
								local bJ = bI:AddGroupbox("Character, Abilities & Animations", "footprints")
								if bx("TravelMethod") then
									bJ:AddDropdown("TravelMethod", {
										Text = "Travel Method",
										Values = { "Teleport", "Tween" },
										Default = bl.TravelMethod or "Teleport",
										Callback = function(bK)
											if type(bK) == "string" then
												bl.TravelMethod = bK
											end
										end,
									})
								end
								if bx("TravelSpeed") then
									bJ:AddSlider("TravelSpeed", {
										Text = "Tween Speed",
										Default = bl.TravelSpeed or 120,
										Min = 20,
										Max = 350,
										Decimals = 0,
										Callback = function(bK)
											bl.TravelSpeed = _tn(bK) or 120
										end,
									})
								end
								if bx("NoSlow") then
									bJ:AddToggle("NoSlow", {
										Text = "No Slow",
										Description = "Keep moving at full speed even when stunned or slowed",
										Default = bl.NoSlow == _T,
										Callback = function(bK)
											bl.NoSlow = bK == _T
										end,
									})
								end
								if bx("WalkSpeedLock") then
									bJ:AddToggle("WalkSpeedLock", {
										Text = "WalkSpeed Lock",
										Description = "Enforce a custom WalkSpeed",
										Default = bl.WalkSpeedLock == _T,
										Callback = function(bK)
											bl.WalkSpeedLock = bK == _T
											if not bK then
												local bL = bB.getHum()
												if bL and bz.WalkSpeedWasActive then
													bz.WalkSpeedWasActive = _F
													bL.WalkSpeed = bz.OrigWalkSpeed or 16
													bz.OrigWalkSpeed = nil
												end
											end
										end,
									})
								end
								if bx("WalkSpeedValue") then
									bJ:AddSlider("WalkSpeedValue", {
										Text = "WalkSpeed",
										Default = bl.WalkSpeedValue or 32,
										Min = 16,
										Max = 250,
										Decimals = 0,
										Callback = function(bK)
											bl.WalkSpeedValue = _tn(bK) or 32
										end,
									})
								end
								if bx("AutoSoru") then
									bJ:AddToggle("AutoSoru", {
										Text = "Auto Soru",
										Default = bl.AutoSoru == _T,
										Callback = function(bK)
											bl.AutoSoru = bK == _T
										end,
									})
								end
								if bx("AutoGeppo") then
									bJ:AddToggle("AutoGeppo", {
										Text = "Auto Geppo",
										Default = bl.AutoGeppo == _T,
										Callback = function(bK)
											bl.AutoGeppo = bK == _T
										end,
									})
								end
								if bx("SwimBoost") then
									bJ:AddToggle("SwimBoost", {
										Text = "Swim Speed Boost",
										Default = bl.SwimBoost == _T,
										Callback = function(bK)
											bl.SwimBoost = bK == _T
										end,
									})
								end
								if bx("SwimSpeed") then
									bJ:AddSlider("SwimSpeed", {
										Text = "Swim Speed",
										Default = bl.SwimSpeed or 60,
										Min = 16,
										Max = 250,
										Decimals = 0,
										Callback = function(bK)
											bl.SwimSpeed = _tn(bK) or 60
										end,
									})
								end
								if bx("Spin") then
									bJ:AddToggle("Spin", {
										Text = "Spin",
										Default = bl.Spin == _T,
										Callback = function(bK)
											bl.Spin = bK == _T
										end,
									})
								end
								if bx("SpinSpeed") then
									bJ:AddSlider("SpinSpeed", {
										Text = "Spin Speed",
										Default = bl.SpinSpeed or 24,
										Min = 1,
										Max = 100,
										Decimals = 0,
										Callback = function(bK)
											bl.SpinSpeed = _tn(bK) or 24
										end,
									})
								end
								if bx("Ragdoll") then
									bJ:AddToggle("Ragdoll", {
										Text = "PlatformStand / Ragdoll",
										Default = bl.Ragdoll == _T,
										Callback = function(bK)
											bl.Ragdoll = bK == _T
											local bL = bB.getHum()
											if bL then
												bL.PlatformStand = bl.Ragdoll
											end
										end,
									})
								end
								if bx("NoAnims") then
									bJ:AddToggle("NoAnims", {
										Text = "No Anims",
										Description = "Stop all character animations",
										Default = bl.NoAnims == _T,
										Callback = function(bK)
											bl.NoAnims = bK == _T
											if bK then
												bG.stopAllAnimations()
											end
										end,
									})
								end
								if bx("AnimSpeed") then
									bJ:AddToggle("AnimSpeed", {
										Text = "Anim Speed",
										Description = "Make your animations play faster or slower",
										Default = bl.AnimSpeed == _T,
										Callback = function(bK)
											bl.AnimSpeed = bK == _T
											if not bK then
												bG.applyAnimSpeed(1)
											end
										end,
									})
								end
								if bx("AnimSpeedSlider") then
									bJ:AddSlider("AnimSpeedSlider", {
										Text = "Animation Speed",
										Description = "How fast animations play",
										Default = bl.AnimSpeedSlider or 1.5,
										Min = 0.1,
										Max = 20,
										Decimals = 1,
										Callback = function(bK)
											bl.AnimSpeedSlider = _tn(bK) or 1.5
										end,
									})
								end
								if bx("InfStamina") then
									bJ:AddToggle("InfStamina", {
										Text = "Infinite Stamina",
										Description = "Keeps stamina/energy topped up while dashing or fighting",
										Default = bl.InfStamina == _T,
										Callback = function(bK)
											bl.InfStamina = bK == _T
										end,
									})
								end
								local bK = bI:AddGroupbox("Vehicle & Boat Movement", "sailboat")
								if bx("VehicleSpeed") then
									bK:AddToggle("VehicleSpeed", {
										Text = "Boat / Vehicle Speed",
										Default = bl.VehicleSpeed == _T,
										Callback = function(bL)
											bl.VehicleSpeed = bL == _T
										end,
									})
								end
								if bx("VehicleSpeedValue") then
									bK:AddSlider("VehicleSpeedValue", {
										Text = "Vehicle Speed",
										Default = bl.VehicleSpeedValue or 120,
										Min = 20,
										Max = 400,
										Decimals = 0,
										Callback = function(bL)
											bl.VehicleSpeedValue = _tn(bL) or 120
										end,
									})
								end
								if bx("VehicleFly") then
									bK:AddToggle("VehicleFly", {
										Text = "Boat / Vehicle Fly",
										Description = "Fly your seated boat or vehicle using WASD + Space/Ctrl",
										Default = bl.VehicleFly == _T,
										Callback = function(bL)
											bl.VehicleFly = bL == _T
										end,
									})
								end
								if bx("VehicleFlySpeed") then
									bK:AddSlider("VehicleFlySpeed", {
										Text = "Vehicle Fly Speed",
										Default = bl.VehicleFlySpeed or 100,
										Min = 15,
										Max = 400,
										Decimals = 0,
										Callback = function(bL)
											bl.VehicleFlySpeed = _tn(bL) or 100
										end,
									})
								end
								local bL = bI:AddGroupbox("Camera & View", "camera")
								if bx("InfZoom") then
									bL:AddToggle("InfZoom", {
										Text = "Infinite Zoom",
										Description = "Zoom your camera in and out as far as you want",
										Default = bl.InfZoom == _T,
										Callback = function(bM)
											bl.InfZoom = bM == _T
											if
												not bM
												and not bl.Force3rdPerson
												and not bl.CustomFOV
												and not bl.Freecam
											then
												bH.restoreAll()
											end
										end,
									})
								end
								if bx("Force3rdPerson") then
									bL:AddToggle("Force3rdPerson", {
										Text = "Force 3rd Person",
										Description = "Stay zoomed out even if the game forces first person",
										Default = bl.Force3rdPerson == _T,
										Callback = function(bM)
											bl.Force3rdPerson = bM == _T
											if not bM and not bl.InfZoom and not bl.CustomFOV and not bl.Freecam then
												bH.restoreAll()
											end
										end,
									})
								end
								if bx("CustomFOV") then
									bL:AddToggle("CustomFOV", {
										Text = "Custom FOV",
										Default = bl.CustomFOV == _T,
										Callback = function(bM)
											bl.CustomFOV = bM == _T
											if
												not bM
												and not bl.InfZoom
												and not bl.Force3rdPerson
												and not bl.Freecam
											then
												bH.restoreAll()
											end
										end,
									})
								end
								if bx("FOVValue") then
									bL:AddSlider("FOVValue", {
										Text = "Camera FOV",
										Default = bl.FOVValue or 70,
										Min = 30,
										Max = 120,
										Decimals = 0,
										Callback = function(bM)
											bl.FOVValue = _tn(bM) or 70
										end,
									})
								end
								if bx("Freecam") then
									bL:AddToggle("Freecam", {
										Text = "Freecam",
										Description = "Detach and fly your camera freely (Hold RMB to look)",
										Default = bl.Freecam == _T,
										Callback = function(bM)
											bl.Freecam = bM == _T
											if not bM then
												bH.restoreAll()
											end
										end,
									})
								end
								if bx("FreeCamSpeed") then
									bL:AddSlider("FreeCamSpeed", {
										Text = "Freecam Speed",
										Description = "How fast the camera moves",
										Default = bl.FreeCamSpeed or 0.8,
										Min = 0.1,
										Max = 5,
										Decimals = 1,
										Callback = function(bM)
											bl.FreeCamSpeed = _tn(bM) or 0.8
										end,
									})
								end
								if bx("FreeCamSens") then
									bL:AddSlider("FreeCamSens", {
										Text = "Freecam Sensitivity",
										Description = "How fast the camera turns",
										Default = bl.FreeCamSens or 1.0,
										Min = 0.2,
										Max = 4,
										Decimals = 1,
										Callback = function(bM)
											bl.FreeCamSens = _tn(bM) or 1.0
										end,
									})
								end
							end
						end
					end
					do
						if bi then
							bB.connectSignal("CharacterAddedAnim", bi.CharacterAdded, function(bI)
								_tkw(0.5)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bG.bindAnimatorSpeedWatcher(bI)
								if bt("NoAnims", bl.NoAnims) then
									bG.stopAllAnimations(bI)
								end
							end)
						end
						if a8 then
							local function bI()
								if bj and bj.Options then
									if bj.Options.AttachTargetPlayer and bj.Options.AttachTargetPlayer.SetValues then
										_pc(
											bj.Options.AttachTargetPlayer.SetValues,
											bj.Options.AttachTargetPlayer,
											bB.getOtherPlayerNames(_T)
										)
									end
									if bj.Options.SpectatePlayers and bj.Options.SpectatePlayers.SetValues then
										_pc(
											bj.Options.SpectatePlayers.SetValues,
											bj.Options.SpectatePlayers,
											bB.getOtherPlayerNames(_F)
										)
									end
								end
							end
							bB.connectSignal("PlayerAddedSync", a8.PlayerAdded, bI)
							bB.connectSignal("PlayerRemovingSync", a8.PlayerRemoving, bI)
						end
						_tin(S.StepHooks, {
							name = "Mod03_FishingStep",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bE.step(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod03_AttachStep",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bF.stepAttach(dt)
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod03_MovementStep",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bG.step(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod03_QDTweenRender",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bD.stepTweenRender(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod03_SpinRender",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bG.stepSpinRender(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod03_CameraRender",
							fn = function(dt)
								if bz.Unloaded or S.Unloaded then
									return
								end
								bH.stepRender(dt)
							end,
						})
						local function bI()
							bz.Unloaded = _T
							bD.cancelTween()
							bF.stopSpectate()
							bG.clearAnimHooks()
							bH.restoreAll()
							local bJ = bB.getHum()
							if bJ then
								_pc(function()
									bJ.PlatformStand = _F
									if bz.WalkSpeedWasActive then
										bJ.WalkSpeed = bz.OrigWalkSpeed or 16
									end
								end)
							end
							bz.WalkSpeedWasActive = _F
							bz.OrigWalkSpeed = nil
							bG.applyAnimSpeed(1)
							for bK in _pr(bz.Conns) do
								bB.disconnectSignal(bK)
							end
						end
						by.Unload = bI
						_tin(S.UnloadHooks, bI)
						by.Helpers = bB
						by.WorldData = bC
						by.Traversal = bD
						by.Fishing = bE
						by.Teleports = bF
						by.Movement = bG
						by.Camera = bH
						task.defer(function()
							if not bz.Unloaded and not S.Unloaded then
								bF.tryRestoreRejoinSpot()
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
						return
					end
					local a7 = a6.Library
					local a8 = a6.Window
					local a9 = a6.Tabs or {}
					local S = a6.S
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
					a6.S = S
					local a_ = a6.State or S.State
					local ba = a6.VisualsExt or {}
					local bc = a6.Servers or {}
					a6.State = a_
					a6.VisualsExt = ba
					a6.Servers = bc
					local bd = a6.safeCall
						or function(be, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, bf, bg = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Wanted_DAWN:Mod04] " .. _ts(be) .. ": " .. _ts(bf))
							end
							return ok, bf, bg
						end
					local function be(bf)
						if game and type(game.GetService) == "function" then
							local ok, bg = _pc(game.GetService, game, bf)
							if ok then
								return bg
							end
						end
						return nil
					end
					local bf = a6.Players or be("Players")
					local bg = a6.RunService or be("RunService")
					local bh = a6.TeleportService or be("TeleportService")
					local bi = a6.HttpService or be("HttpService")
					local bj = a6.VirtualUser or be("VirtualUser")
					local bk = a6.VirtualInputManager or be("VirtualInputManager")
					local bl = a6.UserInputService or be("UserInputService")
					local bm = a6.Lighting or be("Lighting")
					local bn = a6.GuiService or be("GuiService")
					local bo = a6.TweenService or be("TweenService")
					local bq = be("CoreGui")
					local br = be("Stats")
					local bs = a6.LocalPlayer or (bf and bf.LocalPlayer)
					local M4 = S.State.Mod04
					if type(M4) ~= "table" then
						M4 = {}
						S.State.Mod04 = M4
					end
					M4.Connections = M4.Connections or {}
					M4.EspConns = M4.EspConns or {}
					M4.WorldConns = M4.WorldConns or {}
					M4.RemovalConns = M4.RemovalConns or {}
					M4.RejoinConns = M4.RejoinConns or {}
					M4.EspCache = M4.EspCache or {}
					M4.WorldEspCache = M4.WorldEspCache or {}
					M4.EspWhitelist = M4.EspWhitelist or {}
					M4.StaffAlerted = M4.StaffAlerted or {}
					M4.PoliceAlerted = M4.PoliceAlerted or {}
					M4.LegacyAlerted = M4.LegacyAlerted or {}
					M4.StreamerAliases = M4.StreamerAliases or {}
					M4.SavedLighting = M4.SavedLighting or {}
					M4.SavedAtmosphere = M4.SavedAtmosphere or {}
					M4.SavedPostEffects = M4.SavedPostEffects or {}
					M4.SavedDecalTrans = M4.SavedDecalTrans or {}
					M4.SavedParticleEnabled = M4.SavedParticleEnabled or {}
					M4.SavedMeshFidelity = M4.SavedMeshFidelity or {}
					M4.SavedTerrain = M4.SavedTerrain or {}
					M4.SavedCamera = M4.SavedCamera or {}
					M4.HiddenPlayers = M4.HiddenPlayers or {}
					M4.RecentServers = M4.RecentServers or {}
					M4.ServerLookup = M4.ServerLookup or {}
					M4.ServerEntries = M4.ServerEntries or {}
					M4.FontCache = M4.FontCache or {}
					M4.ImageCache = M4.ImageCache or {}
					M4.Freecam = M4.Freecam or { active = _F, navSpeed = 1, yaw = 0, pitch = 0, currentCF = nil }
					M4.Spectate = M4.Spectate or { active = _F, targetName = "", lastCheck = 0 }
					M4.FpsMeter = M4.FpsMeter or { fps = 60, frameCount = 0, lastSample = 0, drawing = nil }
					M4.WebhookBucket = M4.WebhookBucket or { used = {}, perMinute = 10, readyAt = 0 }
					M4.AfkState = M4.AfkState or { gen = 0, active = _F }
					M4.AntiKick = M4.AntiKick or { hooked = _F, origNamecall = nil, supported = nil }
					M4.FocusCap = M4.FocusCap or { focused = _T, fg = 0, bg = 15, bgRender = _F }
					M4.HopTimer = M4.HopTimer or { startedAt = 0, gen = 0, active = _F }
					M4.AutoRejoin = M4.AutoRejoin or { hooked = _F, triggered = _F }
					M4.Holders = M4.Holders or {}
					M4.Labels = M4.Labels or {}
					local bt = {}
					do
						local bu = nil
						function bt.getExecEnv()
							if type(bu) == "table" then
								return bu
							end
							local bw = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(bw) == "function" then
								local ok, bx = _pc(bw)
								if ok and type(bx) == "table" then
									bu = bx
									return bx
								end
							end
							bu = _G
							return _G
						end
						function bt.resolveExecGlobal(bw)
							if type(bw) ~= "string" then
								return nil
							end
							local bx = bt.getExecEnv()
							if type(bx) == "table" then
								local ev = _rg(bx, bw)
								if ev ~= nil then
									return ev
								end
							end
							return _rg(_G, bw)
						end
						function bt.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							local bw = bt.resolveExecGlobal("tick")
							if type(bw) == "function" then
								return bw()
							end
							return 0
						end
						function bt.unixTime()
							if type(os) == "table" and type(os.time) == "function" then
								return os.time()
							end
							return 0
						end
						function bt.formatDuration(bw)
							local s = _mx(0, _mf(_tn(bw) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							end
							if s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						function bt.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return be("Workspace")
						end
						function bt.getCamera()
							local ws = bt.getWorkspace()
							if not ws then
								return nil
							end
							local ok, bw = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and bw then
								return bw
							end
							return nil
						end
						function bt.getChar(bw)
							local bx = bw or bs
							if not bx then
								return nil
							end
							local ok, ch = _pc(function()
								return bx.Character
							end)
							if ok and _tf(ch) == "Instance" then
								return ch
							end
							return nil
						end
						function bt.getHum(bw)
							local ch = bw or bt.getChar()
							if not ch or type(ch.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							return ch:FindFirstChildOfClass("Humanoid")
						end
						function bt.getRoot(bw)
							local ch = bw or bt.getChar()
							if not ch or type(ch.FindFirstChild) ~= "function" then
								return nil
							end
							return ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
						end
						function bt.resolvePart(bw)
							if _tf(bw) ~= "Instance" then
								return nil
							end
							if bw:IsA("BasePart") then
								return bw
							end
							if bw:IsA("Model") then
								if bw.PrimaryPart then
									return bw.PrimaryPart
								end
								if type(bw.FindFirstChild) == "function" then
									local bx = bw:FindFirstChild("HumanoidRootPart")
									if bx and bx:IsA("BasePart") then
										return bx
									end
								end
							end
							if type(bw.FindFirstChildWhichIsA) == "function" then
								return bw:FindFirstChildWhichIsA("BasePart", _T)
							end
							return nil
						end
						function bt.getPlayerGui(bw)
							local bx = bw or bs
							if not bx or type(bx.FindFirstChild) ~= "function" then
								return nil
							end
							return bx:FindFirstChild("PlayerGui")
						end
						function bt.getBackpack(bw)
							local bx = bw or bs
							if not bx or type(bx.FindFirstChild) ~= "function" then
								return nil
							end
							return bx:FindFirstChild("Backpack")
						end
						function bt.isTyping()
							if bl and type(bl.GetFocusedTextBox) == "function" then
								local ok, tb = _pc(bl.GetFocusedTextBox, bl)
								return ok and tb ~= nil
							end
							return _F
						end
						function bt.getFlag(bw, bx)
							if type(a_) == "table" and a_[bw] ~= nil then
								return a_[bw]
							end
							if type(a6.getFlag) == "function" then
								local v = a6.getFlag(bw, nil)
								if v ~= nil then
									return v
								end
							end
							if a7 then
								if type(a7.Toggles) == "table" and a7.Toggles[bw] ~= nil then
									local t = a7.Toggles[bw]
									if type(t) == "table" and t.Value ~= nil then
										return t.Value
									end
									if type(t) == "boolean" then
										return t
									end
								end
								if type(a7.Flags) == "table" and a7.Flags[bw] ~= nil then
									local f = a7.Flags[bw]
									if type(f) == "table" and f.Value ~= nil then
										return f.Value
									end
									return f
								end
								if type(a7.Options) == "table" and a7.Options[bw] ~= nil then
									local o = a7.Options[bw]
									if type(o) == "table" and o.Value ~= nil then
										return o.Value
									end
								end
							end
							return bx
						end
						function bt.setFlag(bw, bx)
							if type(a_) == "table" then
								a_[bw] = bx
							end
							if a7 then
								if type(a7.Toggles) == "table" and type(a7.Toggles[bw]) == "table" then
									local tg = a7.Toggles[bw]
									if type(tg.SetValue) == "function" and tg.Value ~= bx then
										_pc(tg.SetValue, tg, bx)
									else
										tg.Value = bx
									end
								end
								if type(a7.Options) == "table" and type(a7.Options[bw]) == "table" then
									local by = a7.Options[bw]
									if type(by.SetValue) == "function" and by.Value ~= bx then
										_pc(by.SetValue, by, bx)
									else
										by.Value = bx
									end
								end
								if type(a7.Flags) == "table" then
									a7.Flags[bw] = bx
								end
							end
						end
						function bt.notify(bw, bx, by, bz)
							if bt.getFlag("StreamerHideNotifs", _F) then
								return
							end
							if a7 and type(a7.Notify) == "function" then
								_pc(
									a7.Notify,
									a7,
									{
										Title = _ts(bw or "Katalyst"),
										Description = _ts(bx or ""),
										Time = _tn(by) or 3,
										Type = bz or "Info",
									}
								)
							end
						end
						function bt.trackConn(bw, bx)
							if bw then
								_tin(bx or M4.Connections, bw)
							end
							return bw
						end
						function bt.disconnectList(bw)
							if type(bw) ~= "table" then
								return
							end
							for i = #bw, 1, -1 do
								local c = bw[i]
								bw[i] = nil
								if
									c
									and (
										_tf(c) == "RBXScriptConnection"
										or (type(c) == "table" and type(c.Disconnect) == "function")
									)
								then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
						end
						function bt.getDrawingLib()
							local d = bt.resolveExecGlobal("Drawing")
							if type(d) == "table" and type(d.new) == "function" then
								return d
							end
							return nil
						end
						function bt.hasDrawing()
							return bt.getDrawingLib() ~= nil
						end
						function bt.createDrawing(bw, bx)
							local d = bt.getDrawingLib()
							if not d then
								return nil
							end
							local ok, by = _pc(d.new, bw)
							if not ok or not by then
								return nil
							end
							if type(bx) == "table" then
								for k, v in _pr(bx) do
									_pc(function()
										by[k] = v
									end)
								end
							end
							return by
						end
						function bt.removeDrawing(bw)
							if not bw then
								return
							end
							_pc(function()
								if type(bw.Remove) == "function" then
									bw:Remove()
								elseif type(bw.Destroy) == "function" then
									bw:Destroy()
								end
							end)
						end
						function bt.getGuiMount()
							local bw = bt.resolveExecGlobal("gethui")
							if type(bw) == "function" then
								local ok, h = _pc(bw)
								if ok and h then
									return h
								end
							end
							if bq then
								local ok = _pc(function()
									local bx = _iw("Folder")
									bx.Parent = bq
									bx:Destroy()
								end)
								if ok then
									return bq
								end
							end
							return bt.getPlayerGui()
						end
						function bt.ensureFolders()
							local bw = bt.resolveExecGlobal("isfolder")
							local bx = bt.resolveExecGlobal("makefolder")
							if type(bx) ~= "function" then
								return
							end
							for _, by in _ip({
								"KatalystHub",
								"KatalystHub/WantedDawn",
								"KatalystHub/assets",
								"KatalystHub/assets/fonts",
								"KatalystHub/images",
							}) do
								local bz = _T
								if type(bw) == "function" then
									local bA, bB = _pc(bw, by)
									if bA and bB then
										bz = _F
									end
								end
								if bz then
									_pc(bx, by)
								end
							end
						end
						function bt.safeReadFile(bw)
							local bx = bt.resolveExecGlobal("isfile")
							local by = bt.resolveExecGlobal("readfile")
							if type(bx) ~= "function" or type(by) ~= "function" then
								return nil
							end
							local bz, bA = _pc(bx, bw)
							if not bz or not bA then
								return nil
							end
							local bB, bC = _pc(by, bw)
							if bB and type(bC) == "string" then
								return bC
							end
							return nil
						end
						function bt.safeWriteFile(bw, bx)
							local by = bt.resolveExecGlobal("writefile")
							if type(by) ~= "function" then
								return _F
							end
							bt.ensureFolders()
							return _pc(by, bw, _ts(bx or ""))
						end
						function bt.safeDeleteFile(bw)
							local bx = bt.resolveExecGlobal("delfile")
							if type(bx) ~= "function" then
								return _F
							end
							return _pc(bx, bw)
						end
						function bt.copyToClipboard(bw)
							local bx = bt.resolveExecGlobal("setclipboard")
							if type(bx) ~= "function" then
								return _F
							end
							return _pc(bx, _ts(bw or ""))
						end
						function bt.httpRequest(bw)
							if type(bw) ~= "table" or type(bw.Url) ~= "string" then
								return _F, nil
							end
							local fn = bt.resolveExecGlobal("request") or bt.resolveExecGlobal("http_request")
							if type(fn) ~= "function" then
								local bx = bt.resolveExecGlobal("syn")
								if type(bx) == "table" and type(bx.request) == "function" then
									fn = bx.request
								else
									local by = bt.resolveExecGlobal("http")
									if type(by) == "table" and type(by.request) == "function" then
										fn = by.request
									end
								end
							end
							if type(fn) == "function" then
								local ok, bx = _pc(fn, bw)
								if ok and type(bx) == "table" then
									return _T, bx
								end
							end
							if
								(bw.Method == nil or bw.Method == "GET")
								and game
								and type(game.HttpGet) == "function"
							then
								local bx, by = _pc(game.HttpGet, game, bw.Url)
								if bx and type(by) == "string" then
									return _T, { StatusCode = 200, Body = by }
								end
							end
							return _F, nil
						end
						function bt.getOtherPlayerNames()
							local bw = { "-- None --" }
							if not bf then
								return bw
							end
							for _, bx in _ip(bf:GetPlayers()) do
								if bx ~= bs then
									_tin(bw, bx.Name)
								end
							end
							table.sort(bw, function(a, b)
								if a == "-- None --" then
									return _T
								end
								if b == "-- None --" then
									return _F
								end
								return a < b
							end)
							return bw
						end
						function bt.createObject(bw, bx)
							local by = _iw(bw)
							if type(bx) == "table" then
								local bz = bx.Parent
								for k, v in _pr(bx) do
									if k ~= "Parent" then
										_pc(function()
											by[k] = v
										end)
									end
								end
								if bz ~= nil then
									by.Parent = bz
								end
							end
							return by
						end
						function bt.hasOptionOrToggle(bw)
							if not a7 then
								return _F
							end
							if type(a7.Options) == "table" and a7.Options[bw] ~= nil then
								return _T
							end
							if type(a7.Toggles) == "table" and a7.Toggles[bw] ~= nil then
								return _T
							end
							return _F
						end
						function bt.addMissingToggle(bw, bx, by)
							if not bw or type(bw.AddToggle) ~= "function" then
								return nil
							end
							if a7 and a7.Options[bx] == nil and (not a7.Toggles or a7.Toggles[bx] == nil) then
								return bw:AddToggle(bx, by)
							end
							return nil
						end
						function bt.addMissingSlider(bw, bx, by)
							if not bw or type(bw.AddSlider) ~= "function" then
								return nil
							end
							if a7 and a7.Options[bx] == nil and (not a7.Toggles or a7.Toggles[bx] == nil) then
								return bw:AddSlider(bx, by)
							end
							return nil
						end
						function bt.addMissingDropdown(bw, bx, by)
							if not bw or type(bw.AddDropdown) ~= "function" then
								return nil
							end
							if a7 and a7.Options[bx] == nil and (not a7.Toggles or a7.Toggles[bx] == nil) then
								return bw:AddDropdown(bx, by)
							end
							return nil
						end
						function bt.addMissingInput(bw, bx, by)
							if not bw or type(bw.AddInput) ~= "function" then
								return nil
							end
							if a7 and a7.Options[bx] == nil and (not a7.Toggles or a7.Toggles[bx] == nil) then
								return bw:AddInput(bx, by)
							end
							return nil
						end
						function bt.addMissingColorPicker(bw, bx, by)
							if not bw or type(bw.AddColorPicker) ~= "function" then
								return nil
							end
							if a7 and a7.Options[bx] == nil and (not a7.Toggles or a7.Toggles[bx] == nil) then
								return bw:AddColorPicker(bx, by)
							end
							return nil
						end
						function bt.bindOnChanged(bw, fn)
							if not a7 or type(fn) ~= "function" then
								return
							end
							local bx = type(a7.Options) == "table" and a7.Options[bw] or nil
							if not bx and type(a7.Toggles) == "table" then
								bx = a7.Toggles[bw]
							end
							if type(bx) == "table" and type(bx.OnChanged) == "function" then
								bx:OnChanged(fn)
							end
						end
						local bw = {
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
							["Overpass Mono"] = {
								file = "OverpassMono.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf",
							},
							["Aldrich"] = {
								file = "Aldrich-Regular.ttf",
								url = "https://raw.githubusercontent.com/google/fonts/main/ofl/aldrich/Aldrich-Regular.ttf",
							},
						}
						bt.FONT_NAMES = {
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
							"Lato",
							"Anonymous Pro",
							"Ubuntu Mono",
							"Courier Prime",
							"Share Tech Mono",
							"Overpass Mono",
							"Aldrich",
						}
						function bt.resolveFont(bx, by)
							local bz = _ts(bx or "JetBrains Mono")
							if M4.FontCache[bz] ~= nil then
								return M4.FontCache[bz]
							end
							local bA = {
								Code = Enum.Font.Code,
								GothamBold = Enum.Font.GothamBold,
								SourceSansBold = Enum.Font.SourceSansBold,
							}
							if bA[bz] then
								local bB, bC = _pc(Font.fromEnum, bA[bz])
								if bB and bC then
									M4.FontCache[bz] = bC
									return bC
								end
							end
							local bB = bw[bz]
							local bC = bt.resolveExecGlobal("isfile")
							local bD = bt.resolveExecGlobal("getcustomasset")
							if bB and type(bD) == "function" and type(bC) == "function" and bi then
								local bE = "KatalystHub/assets/fonts/" .. bB.file
								local bF = "KatalystHub/assets/fonts/" .. bz:gsub("%s+", "") .. ".font"
								if bz == "JetBrains Mono" then
									local bG, bH = _pc(bC, "KatalystHub/assets/JetBrainsMono-Medium.ttf")
									if bG and bH then
										bE = "KatalystHub/assets/JetBrainsMono-Medium.ttf"
										bF = "KatalystHub/assets/JetBrainsMono.font"
									end
								end
								local bG, bH = _pc(bC, bE)
								if (not bG or not bH) and by then
									local bI, bJ = bt.httpRequest({ Url = bB.url, Method = "GET" })
									if bI and type(bJ) == "table" and type(bJ.Body) == "string" and #bJ.Body > 128 then
										bt.safeWriteFile(bE, bJ.Body)
										bG, bH = _pc(bC, bE)
									end
								end
								if bG and bH then
									local bI, bJ = _pc(bD, bE)
									if bI and bJ then
										local bK = bi:JSONEncode({
											name = bz,
											faces = { { name = "Medium", weight = 500, style = "normal", assetId = bJ } },
										})
										bt.safeWriteFile(bF, bK)
										local bL, bM = _pc(bD, bF)
										if bL and bM and Font and type(Font.new) == "function" then
											local bN, bO =
												_pc(Font.new, bM, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
											if bN and bO then
												M4.FontCache[bz] = bO
												return bO
											end
										end
									end
								end
							end
							local bE = Font.fromEnum(Enum.Font.Code)
							M4.FontCache[bz] = bE
							return bE
						end
						function bt.resolveImageAsset(bx, by)
							local bz = _ts(bx or ""):match("^%s*(.-)%s*$")
							if bz == "" then
								return ""
							end
							if bz:match("^%d+$") then
								if by then
									return "rbxthumb://type=Asset&id=" .. bz .. "&w=150&h=150"
								end
								return "rbxassetid://" .. bz
							end
							if bz:find("^rbxassetid://") or bz:find("^rbxthumb://") or bz:find("^rbxasset://") then
								return bz
							end
							if M4.ImageCache[bz] then
								return M4.ImageCache[bz]
							end
							if bz:find("^https?://") then
								local bA = bt.resolveExecGlobal("isfile")
								local bB = bt.resolveExecGlobal("getcustomasset")
								if type(bA) == "function" and type(bB) == "function" then
									local bC = 5381
									for i = 1, #bz do
										bC = (bC * 33 + string.byte(bz, i)) % 4294967296
									end
									local bD = _slw(bz):find("%.jpe?g") and "jpg" or "png"
									local bE = _sf("KatalystHub/assets/%08x.%s", bC, bD)
									local bF, bG = _pc(bA, bE)
									if not bF or not bG then
										local bH, bI = bt.httpRequest({ Url = bz, Method = "GET" })
										if
											bH
											and type(bI) == "table"
											and bI.StatusCode == 200
											and type(bI.Body) == "string"
											and #bI.Body > 0
										then
											bt.safeWriteFile(bE, bI.Body)
											bF, bG = _pc(bA, bE)
										end
									end
									if bF and bG then
										local bH, bI = _pc(bB, bE)
										if bH and type(bI) == "string" then
											M4.ImageCache[bz] = bI
											return bI
										end
									end
								end
							end
							return bz
						end
					end
					local bu = {}
					do
						function bu.isEnabled()
							return bt.getFlag("StreamerMode", _F) == _T or bt.getFlag("HideAllNames", _F) == _T
						end
						function bu.maskName(bw)
							if not bw then
								return "Player"
							end
							if not bu.isEnabled() then
								return bw.DisplayName or bw.Name
							end
							if bw == bs then
								local bx = _ts(bt.getFlag("StreamerCustomName", "")):match("^%s*(.-)%s*$")
								if bx ~= "" then
									return bx
								end
								return "You"
							end
							local bx = M4.StreamerAliases[bw]
							if not bx then
								local by = 1
								for _ in _pr(M4.StreamerAliases) do
									by += 1
								end
								bx = _sf("Player_%02d", by)
								M4.StreamerAliases[bw] = bx
							end
							return bx
						end
						function bu.sanitizeText(bw)
							local bx = _ts(bw or "")
							if not bu.isEnabled() or not bf then
								return bx
							end
							for _, by in _ip(bf:GetPlayers()) do
								local bz = by == bs and "me" or "a player"
								for _, bA in _ip({ by.Name, by.DisplayName }) do
									if type(bA) == "string" and #bA >= 3 then
										local bB = bA:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0")
										bx = bx:gsub(bB, bz)
									end
								end
							end
							return bx
						end
						function bu.applyHudMasking()
							if not bu.isEnabled() or not bf then
								return
							end
							local pg = bt.getPlayerGui()
							if not pg then
								return
							end
							local bw = _ts(bt.getFlag("StreamerCustomName", "Player")):match("^%s*(.-)%s*$")
							if bw == "" then
								bw = "Player"
							end
							local bx = bs and bs.Name or ""
							local by = bs and bs.DisplayName or ""
							for _, bz in _ip(pg:GetDescendants()) do
								if bz:IsA("TextLabel") or bz:IsA("TextButton") then
									local t = bz.Text
									if type(t) == "string" and #t > 0 then
										if (#bx >= 3 and t:find(bx, 1, _T)) or (#by >= 3 and t:find(by, 1, _T)) then
											if bz:GetAttribute("_ZHOrigText") == nil then
												_pc(function()
													bz:SetAttribute("_ZHOrigText", t)
												end)
											end
											local bA = t
											if #bx >= 3 then
												bA = bA:gsub(bx:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0"), bw)
											end
											if #by >= 3 then
												bA = bA:gsub(by:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%0"), bw)
											end
											bz.Text = bA
										end
									end
								end
							end
						end
						function bu.restoreNames()
							local pg = bt.getPlayerGui()
							if pg then
								for _, bw in _ip(pg:GetDescendants()) do
									if bw:IsA("TextLabel") or bw:IsA("TextButton") then
										local bx = bw:GetAttribute("_ZHOrigText")
										if type(bx) == "string" then
											bw.Text = bx
											bw:SetAttribute("_ZHOrigText", nil)
										end
									end
								end
							end
							table.clear(M4.StreamerAliases)
						end
						function bu.stepHideOtherPlayers()
							local bw = bt.getFlag("HideOtherPlayers", _F) == _T
							if not bf then
								return
							end
							if not bw then
								if next(M4.HiddenPlayers) ~= nil then
									for bx, by in _pr(M4.HiddenPlayers) do
										if bx and bx.Parent then
											_pc(function()
												bx.LocalTransparencyModifier = by
											end)
										end
										M4.HiddenPlayers[bx] = nil
									end
								end
								return
							end
							for _, bx in _ip(bf:GetPlayers()) do
								if bx ~= bs then
									local by = bt.getChar(bx)
									if by then
										for _, bz in _ip(by:GetDescendants()) do
											if bz:IsA("BasePart") or bz:IsA("Decal") then
												if M4.HiddenPlayers[bz] == nil then
													M4.HiddenPlayers[bz] = bz.LocalTransparencyModifier
												end
												if bz.LocalTransparencyModifier ~= 1 then
													bz.LocalTransparencyModifier = 1
												end
											end
										end
									end
								end
							end
						end
					end
					local bw = {}
					do
						local function bx()
							if M4.Holders.PlayerEspGui and M4.Holders.PlayerEspGui.Parent then
								return M4.Holders.PlayerEspGui
							end
							local by = bt.getGuiMount()
							if not by then
								return nil
							end
							local bz = bt.createObject(
								"ScreenGui",
								{
									Name = "KatalystHub_Dawn_PlayerESP",
									ResetOnSpawn = _F,
									IgnoreGuiInset = _T,
									ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
									ZIndexBehavior = Enum.ZIndexBehavior.Global,
									DisplayOrder = 10000,
									Parent = by,
								}
							)
							M4.Holders.PlayerEspGui = bz
							return bz
						end
						function bw.setWhitelistRaw(by)
							table.clear(M4.EspWhitelist)
							for bz in _ts(by or ""):gmatch("[^,]+") do
								local bA = bz:match("^%s*(.-)%s*$"):lower()
								if bA ~= "" then
									M4.EspWhitelist[bA] = _T
								end
							end
						end
						function bw.isWhitelisted(by)
							if not by then
								return _F
							end
							return M4.EspWhitelist[_slw(by.Name)] == _T
						end
						function bw.initDrawingObjects(by)
							local bz = by.Objects
							if not bt.hasDrawing() then
								return
							end
							local bA = bt.getFlag("PlayerESPColor", _cr(0, 210, 255))
							bz.BoxOutline = bt.createDrawing(
								"Square",
								{ Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), Visible = _F, ZIndex = 1 }
							)
							bz.Box = bt.createDrawing(
								"Square",
								{ Thickness = 1.4, Filled = _F, Color = bA, Visible = _F, ZIndex = 2 }
							)
							bz.BoxFill = bt.createDrawing(
								"Square",
								{ Filled = _T, Transparency = 0.2, Color = bA, Visible = _F, ZIndex = 0 }
							)
							bz.BoxGlow = bt.createDrawing(
								"Square",
								{
									Thickness = 4,
									Filled = _F,
									Transparency = 0.25,
									Color = bt.getFlag("BoxTopColor", bA),
									Visible = _F,
									ZIndex = 1,
								}
							)
							bz.Corners = {}
							for i = 1, 8 do
								bz.Corners[i] =
									bt.createDrawing("Line", { Thickness = 1.6, Color = bA, Visible = _F, ZIndex = 2 })
							end
							bz.Edges3D = {}
							for i = 1, 12 do
								bz.Edges3D[i] =
									bt.createDrawing("Line", { Thickness = 1.3, Color = bA, Visible = _F, ZIndex = 2 })
							end
							bz.HpBg = bt.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(16, 16, 20), Visible = _F, ZIndex = 2 }
							)
							bz.HpFill = bt.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(85, 235, 125), Visible = _F, ZIndex = 3 }
							)
							bz.ArmorBg = bt.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(16, 16, 20), Visible = _F, ZIndex = 2 }
							)
							bz.ArmorFill = bt.createDrawing(
								"Square",
								{ Filled = _T, Color = _cr(95, 175, 255), Visible = _F, ZIndex = 3 }
							)
							bz.NameText = bt.createDrawing(
								"Text",
								{ Center = _T, Outline = _T, Size = 14, Color = bA, Visible = _F, ZIndex = 4 }
							)
							bz.BottomText = bt.createDrawing(
								"Text",
								{ Center = _T, Outline = _T, Size = 13, Color = _cr(225, 230, 240), Visible = _F, ZIndex = 4 }
							)
							bz.FlagText = bt.createDrawing(
								"Text",
								{ Center = _F, Outline = _T, Size = 12, Color = _cr(255, 210, 120), Visible = _F, ZIndex = 4 }
							)
							bz.Tracer =
								bt.createDrawing("Line", { Thickness = 1.2, Color = bA, Visible = _F, ZIndex = 1 })
						end
						function bw.initGuiObjects(by)
							if bt.getFlag("StreamProofESP", _F) then
								return
							end
							local bz = bx()
							if not bz then
								return
							end
							local bA = by.Objects
							local bB = bt.createObject(
								"Frame",
								{
									Parent = bz,
									Visible = _F,
									BackgroundTransparency = 1,
									Position = _uo(0, 0),
									Size = _uo(0, 0),
									BorderSizePixel = 0,
								}
							)
							bA.TargetHolder = bB
							bA.TopHolder = bt.createObject(
								"Frame",
								{
									Parent = bB,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									AnchorPoint = _v2(0, 1),
									Position = _un(0, -2, 0, -5),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bA.BottomHolder = bt.createObject(
								"Frame",
								{
									Parent = bB,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(0, -2, 1, 3),
									Size = _un(1, 4, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bA.RightHolder = bt.createObject(
								"Frame",
								{
									Parent = bB,
									AutomaticSize = Enum.AutomaticSize.X,
									Visible = _T,
									BackgroundTransparency = 1,
									Position = _un(1, 5, 0, -2),
									Size = _un(0, 0, 1, 4),
									BorderSizePixel = 0,
								}
							)
							bA.TopTextHolder = bt.createObject(
								"Frame",
								{
									Parent = bA.TopHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bA.BottomTextHolder = bt.createObject(
								"Frame",
								{
									Parent = bA.BottomHolder,
									AutomaticSize = Enum.AutomaticSize.Y,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(1, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bA.RightTextHolder = bt.createObject(
								"Frame",
								{
									Parent = bA.RightHolder,
									AutomaticSize = Enum.AutomaticSize.XY,
									Visible = _T,
									BackgroundTransparency = 1,
									Size = _un(0, 0, 0, 0),
									BorderSizePixel = 0,
								}
							)
							bt.createObject(
								"UIListLayout",
								{
									Parent = bA.TopTextHolder,
									VerticalAlignment = Enum.VerticalAlignment.Bottom,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bt.createObject(
								"UIListLayout",
								{
									Parent = bA.BottomTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Center,
									Padding = UDim.new(0, -1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							bt.createObject(
								"UIListLayout",
								{
									Parent = bA.RightTextHolder,
									HorizontalAlignment = Enum.HorizontalAlignment.Left,
									Padding = UDim.new(0, 1),
									SortOrder = Enum.SortOrder.LayoutOrder,
								}
							)
							local bC = bt.resolveFont(bt.getFlag("EspFont", "JetBrains Mono"), _F)
							bA.GuiNameLabel = bt.createObject(
								"TextLabel",
								{
									Parent = bA.TopTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = bC,
									TextSize = 13,
									TextColor3 = _cn(1, 1, 1),
									TextStrokeTransparency = 0.2,
									Visible = _F,
								}
							)
							bA.GuiDistLabel = bt.createObject(
								"TextLabel",
								{
									Parent = bA.BottomTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = bC,
									TextSize = 12,
									TextColor3 = _cr(225, 230, 240),
									TextStrokeTransparency = 0.2,
									Visible = _F,
								}
							)
							bA.GuiWeaponLabel = bt.createObject(
								"TextLabel",
								{
									Parent = bA.BottomTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = bC,
									TextSize = 12,
									TextColor3 = _cr(255, 225, 160),
									TextStrokeTransparency = 0.2,
									Visible = _F,
								}
							)
							bA.GuiFlagLabel = bt.createObject(
								"TextLabel",
								{
									Parent = bA.RightTextHolder,
									BackgroundTransparency = 1,
									AutomaticSize = Enum.AutomaticSize.XY,
									FontFace = bC,
									TextSize = 11,
									TextColor3 = _cr(255, 210, 120),
									TextStrokeTransparency = 0.2,
									Visible = _F,
								}
							)
						end
						local function by(bz, bA)
							if not bA or type(bA.GetChildren) ~= "function" then
								bz.CurrentTool = nil
								return
							end
							local bB = nil
							for _, bC in _ip(bA:GetChildren()) do
								if bC:IsA("Tool") then
									bB = bC.Name
									break
								end
							end
							bz.CurrentTool = bB
						end
						local function bz(bA, bB, bC)
							local bD = 0
							local bE = 100
							if bB and type(bB.GetAttribute) == "function" then
								local bF = bB:GetAttribute("Posture")
									or bB:GetAttribute("Armor")
									or bB:GetAttribute("Guard")
									or bB:GetAttribute("Block")
								local bG = bB:GetAttribute("MaxPosture")
									or bB:GetAttribute("MaxArmor")
									or bB:GetAttribute("MaxGuard")
								if _tn(bF) then
									bD = _tn(bF) or 0
									bE = _tn(bG) or 100
								end
							end
							if bD == 0 and bB and type(bB.FindFirstChild) == "function" then
								local bF = bB:FindFirstChild("Attributes")
								if bF and type(bF.FindFirstChild) == "function" then
									local bG = bF:FindFirstChild("Posture")
										or bF:FindFirstChild("Armor")
										or bF:FindFirstChild("Guard")
									if bG and _tn(bG.Value) then
										bD = _tn(bG.Value) or 0
									end
								end
							end
							bA.Armor = bD
							bA.MaxArmor = _mx(bE, 1)
							if bC then
								bA.Health = bC.Health
								bA.MaxHealth = _mx(bC.MaxHealth, 1)
								bA.Alive = bC.Health > 0
							end
						end
						function bw.bindCharacter(bA, bB)
							bt.disconnectList(bA.CharConns)
							bA.CharConns = {}
							bA.Character = bB
							bA.RootPart = bt.getRoot(bB)
							bA.Humanoid = bt.getHum(bB)
							bA.CurrentTool = nil
							bA.Alive = _F
							if not bB then
								return
							end
							by(bA, bB)
							bz(bA, bB, bA.Humanoid)
							if bA.Humanoid then
								bt.trackConn(
									bA.Humanoid.HealthChanged:Connect(function(hp)
										bA.Health = hp
										bA.MaxHealth = _mx(bA.Humanoid and bA.Humanoid.MaxHealth or 100, 1)
										bA.Alive = hp > 0
									end),
									bA.CharConns
								)
								bt.trackConn(
									bA.Humanoid.StateChanged:Connect(function(_, bC)
										bA.JumpActive = (bC == Enum.HumanoidStateType.Jumping)
										bA.FallingActive = (bC == Enum.HumanoidStateType.Freefall)
										bA.SwimmingActive = (bC == Enum.HumanoidStateType.Swimming)
									end),
									bA.CharConns
								)
							end
							bt.trackConn(
								bB.ChildAdded:Connect(function(bC)
									if bC:IsA("Tool") then
										bA.CurrentTool = bC.Name
									elseif bC:IsA("Humanoid") then
										bA.Humanoid = bC
										bz(bA, bB, bC)
									elseif bC.Name == "HumanoidRootPart" then
										bA.RootPart = bC
									end
								end),
								bA.CharConns
							)
							bt.trackConn(
								bB.ChildRemoved:Connect(function(bC)
									if bC:IsA("Tool") and bA.CurrentTool == bC.Name then
										by(bA, bB)
									end
								end),
								bA.CharConns
							)
							if bA.Objects and bA.Objects.Highlight then
								_pc(function()
									bA.Objects.Highlight:Destroy()
								end)
								bA.Objects.Highlight = nil
							end
						end
						function bw.addTarget(bA)
							if not bA or M4.EspCache[bA] then
								return M4.EspCache[bA]
							end
							local bB = {
								Player = bA,
								Objects = {},
								Conns = {},
								CharConns = {},
								Character = nil,
								RootPart = nil,
								Humanoid = nil,
								Health = 0,
								MaxHealth = 100,
								Armor = 0,
								MaxArmor = 100,
								CurrentTool = nil,
								Alive = _F,
								WalkActive = _F,
								JumpActive = _F,
								FallingActive = _F,
								SwimmingActive = _F,
							}
							bw.initDrawingObjects(bB)
							bw.initGuiObjects(bB)
							M4.EspCache[bA] = bB
							bt.trackConn(
								bA.CharacterAdded:Connect(function(ch)
									task.defer(function()
										if M4.EspCache[bA] == bB then
											bw.bindCharacter(bB, ch)
										end
									end)
								end),
								bB.Conns
							)
							local bC = bt.getChar(bA)
							if bC then
								bw.bindCharacter(bB, bC)
							end
							return bB
						end
						function bw.hideEntry(bA)
							if not bA or not bA.Objects then
								return
							end
							local bB = bA.Objects
							for _, bC in _ip({
								"BoxOutline",
								"Box",
								"BoxFill",
								"BoxGlow",
								"HpBg",
								"HpFill",
								"ArmorBg",
								"ArmorFill",
								"NameText",
								"BottomText",
								"FlagText",
								"Tracer",
							}) do
								if bB[bC] then
									_pc(function()
										bB[bC].Visible = _F
									end)
								end
							end
							if type(bB.Corners) == "table" then
								for _, ln in _ip(bB.Corners) do
									_pc(function()
										ln.Visible = _F
									end)
								end
							end
							if type(bB.Edges3D) == "table" then
								for _, ln in _ip(bB.Edges3D) do
									_pc(function()
										ln.Visible = _F
									end)
								end
							end
							if bB.TargetHolder then
								bB.TargetHolder.Visible = _F
							end
							if bB.Highlight then
								_pc(function()
									bB.Highlight.Enabled = _F
								end)
							end
						end
						function bw.destroyEntry(bA)
							local bB = M4.EspCache[bA]
							if not bB then
								return
							end
							M4.EspCache[bA] = nil
							bt.disconnectList(bB.CharConns)
							bt.disconnectList(bB.Conns)
							local bC = bB.Objects or {}
							for _, bD in _ip({
								"BoxOutline",
								"Box",
								"BoxFill",
								"BoxGlow",
								"HpBg",
								"HpFill",
								"ArmorBg",
								"ArmorFill",
								"NameText",
								"BottomText",
								"FlagText",
								"Tracer",
							}) do
								if bC[bD] then
									bt.removeDrawing(bC[bD])
								end
							end
							if type(bC.Corners) == "table" then
								for _, ln in _ip(bC.Corners) do
									bt.removeDrawing(ln)
								end
							end
							if type(bC.Edges3D) == "table" then
								for _, ln in _ip(bC.Edges3D) do
									bt.removeDrawing(ln)
								end
							end
							if bC.Highlight then
								_pc(function()
									bC.Highlight:Destroy()
								end)
							end
							if bC.TargetHolder then
								_pc(function()
									bC.TargetHolder:Destroy()
								end)
							end
						end
						function bw.clearAll()
							local bA = {}
							for bB in _pr(M4.EspCache) do
								_tin(bA, bB)
							end
							for _, bB in _ip(bA) do
								bw.destroyEntry(bB)
							end
							if M4.Holders.PlayerEspGui then
								_pc(function()
									M4.Holders.PlayerEspGui:Destroy()
								end)
								M4.Holders.PlayerEspGui = nil
							end
						end
						function bw.setFont(bA)
							local bB = bt.resolveFont(bA, _T)
							for _, bC in _pr(M4.EspCache) do
								local bD = bC.Objects or {}
								for _, bE in _ip({ "GuiNameLabel", "GuiDistLabel", "GuiWeaponLabel", "GuiFlagLabel" }) do
									if bD[bE] then
										_pc(function()
											bD[bE].FontFace = bB
										end)
									end
								end
							end
						end
						function bw.refreshColors(bA)
							local bB = _tf(bA) == "Color3" and bA or bt.getFlag("PlayerESPColor", _cr(0, 210, 255))
							for _, bC in _pr(M4.EspCache) do
								local bD = bC.Objects or {}
								if bD.Box then
									_pc(function()
										bD.Box.Color = bB
									end)
								end
								if bD.BoxFill then
									_pc(function()
										bD.BoxFill.Color = bB
									end)
								end
								if bD.NameText then
									_pc(function()
										bD.NameText.Color = bB
									end)
								end
								if bD.Tracer then
									_pc(function()
										bD.Tracer.Color = bB
									end)
								end
								if type(bD.Corners) == "table" then
									for _, ln in _ip(bD.Corners) do
										_pc(function()
											ln.Color = bB
										end)
									end
								end
								if type(bD.Edges3D) == "table" then
									for _, ln in _ip(bD.Edges3D) do
										_pc(function()
											ln.Color = bB
										end)
									end
								end
							end
						end
						function bw.calculateBox(bA, bB, bC)
							if not bA or not bB then
								return nil
							end
							local bD, cf, bE = _pc(function()
								if bC and bC:IsA("Model") then
									return bC:GetBoundingBox()
								end
								return bB.CFrame, _vn(4, 5.5, 2)
							end)
							if not bD or not cf or not bE then
								cf = bB.CFrame
								bE = _vn(4, 5.5, 2)
							end
							local hx, hy, hz = bE.X * 0.5, bE.Y * 0.5, bE.Z * 0.5
							local bF = {
								cf * _vn(-hx, -hy, -hz),
								cf * _vn(hx, -hy, -hz),
								cf * _vn(-hx, hy, -hz),
								cf * _vn(hx, hy, -hz),
								cf * _vn(-hx, -hy, hz),
								cf * _vn(hx, -hy, hz),
								cf * _vn(-hx, hy, hz),
								cf * _vn(hx, hy, hz),
							}
							local bG, bH = math.huge, math.huge
							local bI, bJ = -math.huge, -math.huge
							local bK = _F
							local bL = {}
							for i = 1, 8 do
								local vp, bM = bA:WorldToViewportPoint(bF[i])
								bL[i] = { vec = _v2(vp.X, vp.Y), z = vp.Z, on = bM }
								if vp.Z > 0 then
									bK = bK or bM
									if vp.X < bG then
										bG = vp.X
									end
									if vp.Y < bH then
										bH = vp.Y
									end
									if vp.X > bI then
										bI = vp.X
									end
									if vp.Y > bJ then
										bJ = vp.Y
									end
								end
							end
							if not bK or bI <= bG or bJ <= bH then
								return nil
							end
							local w = _mc(bI - bG, 8, 1200)
							local h = _mc(bJ - bH, 12, 1200)
							return bG, bH, w, h, bL
						end
						local bA = { { 1, 2 }, { 2, 4 }, { 4, 3 }, { 3, 1 }, { 5, 6 }, { 6, 8 }, { 8, 7 }, { 7, 5 }, {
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
						local function bB(bC)
							local bD = {}
							if
								bt.getFlag("ESPShowWalkFlag", _F)
								and bC.Humanoid
								and bC.Humanoid.MoveDirection.Magnitude > 0.05
							then
								_tin(bD, "WALK")
							end
							if bt.getFlag("ESPShowJumpFlag", _F) and bC.JumpActive then
								_tin(bD, "JUMP")
							end
							if bt.getFlag("ESPShowSwimFlag", _F) and bC.SwimmingActive then
								_tin(bD, "SWIM")
							end
							if bt.getFlag("ESPShowFactionFlag", _F) and bC.Player then
								local bE = bC.Player:GetAttribute("Faction") or bC.Player:GetAttribute("Team")
								if bE and _ts(bE) ~= "" then
									_tin(bD, _ts(bE))
								end
							end
							return _tcc(bD, "\n")
						end
						function bw.step(bC, bD)
							if not bt.getFlag("PlayerESPEnabled", _F) then
								for _, bE in _pr(M4.EspCache) do
									bw.hideEntry(bE)
								end
								return
							end
							if not bf or not bC then
								return
							end
							if type(a6.clearESPGroup) == "function" and bt.getFlag("SlimetimePlayerESP", _T) then
								if a6.ESPObjects and a6.ESPObjects.Players then
									a6.clearESPGroup("Players")
								end
							end
							local bE = bt.getFlag("ShowLocalESP", _F)
							local bF = bt.getFlag("ESPNearestOnly", _F)
							local bG = _tn(bt.getFlag("ESPDist", 3500)) or 3500
							local bH = bt.getFlag("StreamProofESP", _F)
							local bI = bt.getFlag("PlayerESPColor", _cr(0, 210, 255))
							local bJ = _ts(bt.getFlag("ESPBoxStyle", "2D"))
							local bK = bt.getFlag("ESPBoxEnabled", _T)
							local bL = bt.getFlag("ESPBoxGlow", _F)
							local bM = bt.getFlag("ESPFill", _F)
							local bN = bt.getFlag("ESPHealthBar", _T)
							local bO = bt.getFlag("ESPArmorBar", _F)
							local bP = bt.getFlag("ESPName", _T)
							local bQ = bt.getFlag("ESPShowDist", _T)
							local bR = bt.getFlag("ESPWeapon", _T)
							local bS = bt.getFlag("ESPTracers", _F)
							local bT = bt.getFlag("PlayerChams", _F)
							local bU = bt.getFlag("ChamsColor", bI)
							local bV = bt.getFlag("ChamsOutlineColor", _cn(0, 0, 0))
							local bW = _tn(bt.getFlag("ChamsFillT", 0.65)) or 0.65
							local bX = _tn(bt.getFlag("EspTextSize", 14)) or 14
							local bY = bt.getFlag("EspGuiLabels", _F)
							for _, bZ in _ip(bf:GetPlayers()) do
								if bZ ~= bs or bE then
									if not M4.EspCache[bZ] then
										bw.addTarget(bZ)
									end
								end
							end
							local bZ = nil
							if bF and bD then
								local b0 = math.huge
								for _, b1 in _ip(bf:GetPlayers()) do
									if b1 ~= bs and not bw.isWhitelisted(b1) then
										local ch = bt.getChar(b1)
										local r = bt.getRoot(ch)
										if r then
											local d = (r.Position - bD.Position).Magnitude
											if d < b0 then
												b0 = d
												bZ = b1
											end
										end
									end
								end
							end
							local b0 = bC.ViewportSize
							local b1 = _v2(b0.X * 0.5, b0.Y)
							for b2, b3 in _pr(M4.EspCache) do
								if not b2 or not b2.Parent or (b2 == bs and not bE) or bw.isWhitelisted(b2) then
									bw.hideEntry(b3)
									continue
								end
								if bF and b2 ~= bZ and not (b2 == bs and bE) then
									bw.hideEntry(b3)
									continue
								end
								local b4 = bt.getChar(b2)
								if b4 ~= b3.Character then
									bw.bindCharacter(b3, b4)
								end
								local b5 = b3.RootPart or bt.getRoot(b4)
								local b6 = b3.Humanoid or bt.getHum(b4)
								if not b4 or not b5 then
									bw.hideEntry(b3)
									continue
								end
								bz(b3, b4, b6)
								local b7 = bD and (b5.Position - bD.Position).Magnitude or 0
								if b7 > bG then
									bw.hideEntry(b3)
									continue
								end
								local b8 = b3.Objects
								if bT and not bH then
									if not b8.Highlight or not b8.Highlight.Parent then
										b8.Highlight = bt.createObject(
											"Highlight",
											{
												Name = "_ZeroChams_HL",
												Adornee = b4,
												DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
												Parent = b4,
											}
										)
									end
									if b8.Highlight then
										b8.Highlight.Enabled = _T
										b8.Highlight.FillColor = bU
										b8.Highlight.OutlineColor = bV
										b8.Highlight.FillTransparency = bW
										b8.Highlight.OutlineTransparency = 0.1
									end
								elseif b8.Highlight then
									b8.Highlight.Enabled = _F
								end
								local x, y, w, h, b9 = bw.calculateBox(bC, b5, b4)
								if not x then
									bw.hideEntry(b3)
									continue
								end
								local b_ = bK and bJ == "2D"
								local ca = bK and bJ == "Corner"
								local cb = bK and bJ == "3D"
								if b8.BoxOutline then
									b8.BoxOutline.Visible = b_
									if b_ then
										b8.BoxOutline.Position = _v2(x - 1, y - 1)
										b8.BoxOutline.Size = _v2(w + 2, h + 2)
									end
								end
								if b8.Box then
									b8.Box.Visible = b_
									if b_ then
										b8.Box.Position = _v2(x, y)
										b8.Box.Size = _v2(w, h)
										b8.Box.Color = bI
									end
								end
								if b8.BoxGlow then
									b8.BoxGlow.Visible = bK and bL and (b_ or ca)
									if b8.BoxGlow.Visible then
										b8.BoxGlow.Position = _v2(x - 2, y - 2)
										b8.BoxGlow.Size = _v2(w + 4, h + 4)
										b8.BoxGlow.Color = bt.getFlag("BoxTopColor", bI)
										b8.BoxGlow.Transparency = 1 - (_tn(bt.getFlag("GlowT1", 0.75)) or 0.75) * 0.45
									end
								end
								if b8.BoxFill then
									b8.BoxFill.Visible = bM
									if bM then
										b8.BoxFill.Position = _v2(x, y)
										b8.BoxFill.Size = _v2(w, h)
										b8.BoxFill.Color = bI
									end
								end
								if type(b8.Corners) == "table" then
									local cw = _mx(4, w * 0.24)
									local cc = _mx(4, h * 0.24)
									local ce = {
										{ _v2(x, y), _v2(x + cw, y) },
										{ _v2(x, y), _v2(x, y + cc) },
										{ _v2(x + w, y), _v2(x + w - cw, y) },
										{ _v2(x + w, y), _v2(x + w, y + cc) },
										{ _v2(x, y + h), _v2(x + cw, y + h) },
										{ _v2(x, y + h), _v2(x, y + h - cc) },
										{ _v2(x + w, y + h), _v2(x + w - cw, y + h) },
										{ _v2(x + w, y + h), _v2(x + w, y + h - cc) },
									}
									for i = 1, 8 do
										local ln = b8.Corners[i]
										if ln then
											ln.Visible = ca
											if ca then
												ln.From = ce[i][1]
												ln.To = ce[i][2]
												ln.Color = bI
											end
										end
									end
								end
								if type(b8.Edges3D) == "table" then
									for i = 1, 12 do
										local ln = b8.Edges3D[i]
										if ln then
											local cc = bA[i]
											local p1 = b9[cc[1]]
											local p2 = b9[cc[2]]
											local ce = cb and p1 and p2 and p1.z > 0 and p2.z > 0
											ln.Visible = ce
											if ce then
												ln.From = p1.vec
												ln.To = p2.vec
												ln.Color = bI
											end
										end
									end
								end
								local cc = _mc((b3.Health or 0) / _mx(b3.MaxHealth or 100, 1), 0, 1)
								if b8.HpBg and b8.HpFill then
									local ce = bN and b6 ~= nil
									b8.HpBg.Visible = ce
									b8.HpFill.Visible = ce
									if ce then
										local cg = x - 6
										b8.HpBg.Position = _v2(cg - 1, y - 1)
										b8.HpBg.Size = _v2(4, h + 2)
										local ci = _mx(1, h * cc)
										b8.HpFill.Position = _v2(cg, y + (h - ci))
										b8.HpFill.Size = _v2(2, ci)
										b8.HpFill.Color = _cr(_mf(255 * (1 - cc)), _mf(255 * cc), 45)
									end
								end
								local ce = _mc((b3.Armor or 0) / _mx(b3.MaxArmor or 100, 1), 0, 1)
								if b8.ArmorBg and b8.ArmorFill then
									local cg = bO and b3.Armor > 0
									b8.ArmorBg.Visible = cg
									b8.ArmorFill.Visible = cg
									if cg then
										local ci = y + h + 3
										b8.ArmorBg.Position = _v2(x - 1, ci - 1)
										b8.ArmorBg.Size = _v2(w + 2, 4)
										b8.ArmorFill.Position = _v2(x, ci)
										b8.ArmorFill.Size = _v2(_mx(1, w * ce), 2)
									end
								end
								local cg = bu.maskName(b2)
								local ci = bP and (cg .. (b6 and _sf(" [%d]", _mf(b6.Health)) or "")) or ""
								local cj = {}
								if bQ then
									_tin(cj, _sf("%dm", _mf(b7)))
								end
								if bR and b3.CurrentTool then
									_tin(cj, "[" .. _ts(b3.CurrentTool) .. "]")
								end
								local ck = _tcc(cj, " ")
								local cm = bB(b3)
								if b8.NameText then
									b8.NameText.Visible = (not bY or bH) and (#ci > 0)
									if b8.NameText.Visible then
										b8.NameText.Text = ci
										b8.NameText.Size = bX
										b8.NameText.Color = bI
										b8.NameText.Position = _v2(x + w * 0.5, y - bX - 3)
									end
								end
								if b8.BottomText then
									b8.BottomText.Visible = (not bY or bH) and (#ck > 0)
									if b8.BottomText.Visible then
										b8.BottomText.Text = ck
										b8.BottomText.Size = _mx(11, bX - 1)
										b8.BottomText.Position =
											_v2(x + w * 0.5, y + h + (bO and b3.Armor > 0 and 8 or 3))
									end
								end
								if b8.FlagText then
									b8.FlagText.Visible = (not bY or bH) and (#cm > 0)
									if b8.FlagText.Visible then
										b8.FlagText.Text = cm
										b8.FlagText.Position = _v2(x + w + 5, y)
									end
								end
								if b8.TargetHolder then
									local cn = bY and not bH
									b8.TargetHolder.Visible = cn
									if cn then
										b8.TargetHolder.Position = _uo(x, y)
										b8.TargetHolder.Size = _uo(w, h)
										if b8.GuiNameLabel then
											b8.GuiNameLabel.Visible = #ci > 0
											b8.GuiNameLabel.Text = ci
											b8.GuiNameLabel.TextColor3 = bI
											b8.GuiNameLabel.TextSize = bX
										end
										if b8.GuiDistLabel then
											b8.GuiDistLabel.Visible = bQ
											b8.GuiDistLabel.Text = _sf("%dm", _mf(b7))
										end
										if b8.GuiWeaponLabel then
											b8.GuiWeaponLabel.Visible = bR and b3.CurrentTool ~= nil
											b8.GuiWeaponLabel.Text = b3.CurrentTool and ("[" .. _ts(b3.CurrentTool) .. "]")
												or ""
										end
										if b8.GuiFlagLabel then
											b8.GuiFlagLabel.Visible = #cm > 0
											b8.GuiFlagLabel.Text = cm
										end
									end
								end
								if b8.Tracer then
									b8.Tracer.Visible = bS
									if bS then
										b8.Tracer.From = b1
										b8.Tracer.To = _v2(x + w * 0.5, y + h)
										b8.Tracer.Color = bI
									end
								end
							end
						end
					end
					local bx = {}
					do
						local function by(bz)
							local bA = M4.WorldEspCache[bz]
							if type(bA) ~= "table" then
								return
							end
							for bB, bC in _pr(bA) do
								if bC.DrawingLabel then
									bt.removeDrawing(bC.DrawingLabel)
								end
								if bC.DrawingBox then
									bt.removeDrawing(bC.DrawingBox)
								end
								if bC.Highlight then
									_pc(function()
										bC.Highlight:Destroy()
									end)
								end
								if bC.Billboard then
									_pc(function()
										bC.Billboard:Destroy()
									end)
								end
								bA[bB] = nil
							end
						end
						function bx.clearAll()
							for _, bz in _ip({ "Mobs", "NPCs", "Chests", "Poneglyphs", "Items", "Vehicles" }) do
								by(bz)
							end
						end
						local function bz(bA, bB, bC, bD, bE)
							M4.WorldEspCache[bA] = M4.WorldEspCache[bA] or {}
							local bF = M4.WorldEspCache[bA]
							local bG = bF[bB]
							local bH = bt.getFlag("StreamProofESP", _F)
							local bI = bt.getFlag("WorldESPChams", _T)
							if not bG then
								bG = {
									Instance = bB,
									Part = bC,
									Color = bE,
									LabelText = bD,
									DrawingLabel = bt.hasDrawing()
											and bt.createDrawing(
												"Text",
												{ Center = _T, Outline = _T, Size = 13, Color = bE, Visible = _F, ZIndex = 4 }
											)
										or nil,
									DrawingBox = bt.hasDrawing() and bt.createDrawing(
										"Square",
										{ Thickness = 1.2, Filled = _F, Color = bE, Visible = _F, ZIndex = 2 }
									) or nil,
								}
								bF[bB] = bG
							else
								bG.Part = bC
								bG.Color = bE
								bG.LabelText = bD
							end
							if bI and not bH and bB and bB.Parent then
								if not bG.Highlight or not bG.Highlight.Parent then
									bG.Highlight = bt.createObject(
										"Highlight",
										{
											Name = "_ZeroWorld_HL",
											Adornee = bB,
											FillColor = bE,
											OutlineColor = bE,
											FillTransparency = 0.72,
											OutlineTransparency = 0.15,
											DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
											Parent = bB,
										}
									)
								else
									bG.Highlight.Enabled = _T
									bG.Highlight.FillColor = bE
									bG.Highlight.OutlineColor = bE
								end
							elseif bG.Highlight then
								bG.Highlight.Enabled = _F
							end
							if not bt.hasDrawing() and not bH and bC and bC.Parent then
								if not bG.Billboard or not bG.Billboard.Parent then
									local bb = bt.createObject(
										"BillboardGui",
										{
											Name = "_ZeroWorld_BB",
											AlwaysOnTop = _T,
											Size = _uo(190, 34),
											StudsOffset = _vn(0, 3, 0),
											MaxDistance = _tn(bt.getFlag("ESPDist", 3500)) or 3500,
											Adornee = bC,
											Parent = bC,
										}
									)
									local bJ = bt.createObject(
										"TextLabel",
										{
											Size = _us(1, 1),
											BackgroundTransparency = 1,
											Text = bD,
											TextColor3 = bE,
											TextStrokeTransparency = 0.2,
											Font = Enum.Font.GothamBold,
											TextSize = 13,
											Parent = bb,
										}
									)
									bG.Billboard = bb
									bG.BillboardLabel = bJ
								else
									bG.Billboard.Enabled = _T
									if bG.BillboardLabel then
										bG.BillboardLabel.Text = bD
										bG.BillboardLabel.TextColor3 = bE
									end
								end
							elseif bG.Billboard then
								bG.Billboard.Enabled = _F
							end
							return bG
						end
						local function bA(bB, bC)
							local bD = M4.WorldEspCache[bB]
							if type(bD) ~= "table" then
								return
							end
							for bE, bF in _pr(bD) do
								if not bC[bE] or not bE or not bE.Parent then
									if bF.DrawingLabel then
										bt.removeDrawing(bF.DrawingLabel)
									end
									if bF.DrawingBox then
										bt.removeDrawing(bF.DrawingBox)
									end
									if bF.Highlight then
										_pc(function()
											bF.Highlight:Destroy()
										end)
									end
									if bF.Billboard then
										_pc(function()
											bF.Billboard:Destroy()
										end)
									end
									bD[bE] = nil
								end
							end
						end
						local function bB(bC)
							if not bC or not bC.Parent then
								return _F
							end
							if bC:IsA("Tool") then
								return not bf or not bf:GetPlayerFromCharacter(bC.Parent)
							end
							if bC:IsA("Model") or bC:IsA("BasePart") then
								local bD = _slw(bC.Name)
								if
									bD:find("fruit")
									or bD:find("drop")
									or bD:find("scroll")
									or bD:find("gem")
									or bD:find("coin")
									or bD:find("beli")
									or bD:find("key")
								then
									return _T
								end
								if
									type(bC.GetAttribute) == "function"
									and (
										bC:GetAttribute("ItemId") ~= nil
										or bC:GetAttribute("DropOwner") ~= nil
										or bC:GetAttribute("FruitName") ~= nil
									)
								then
									return _T
								end
							end
							return _F
						end
						local function bC(ws)
							local bD = {}
							if not ws then
								return bD
							end
							for _, bE in _ip({ "Items", "Drops", "Fruits", "Loot", "Pickups", "Collectibles" }) do
								local bF = type(ws.FindFirstChild) == "function" and ws:FindFirstChild(bE)
								if bF then
									for _, bG in _ip(bF:GetChildren()) do
										local p = bt.resolvePart(bG)
										if p then
											_tin(bD, { inst = bG, part = p })
										end
									end
								end
							end
							for _, bE in _ip(ws:GetChildren()) do
								if bB(bE) then
									local p = bt.resolvePart(bE)
									if p then
										_tin(bD, { inst = bE, part = p })
									end
								end
							end
							return bD
						end
						local function bD(ws)
							local bE = {}
							if not ws then
								return bE
							end
							for _, bF in _ip({ "Boats", "Ships", "Vehicles", "Vessels" }) do
								local bG = type(ws.FindFirstChild) == "function" and ws:FindFirstChild(bF)
								if bG then
									for _, bH in _ip(bG:GetChildren()) do
										if bH:IsA("Model") or bH:IsA("BasePart") then
											local p = bt.resolvePart(bH)
											if p then
												_tin(bE, { inst = bH, part = p })
											end
										end
									end
								end
							end
							for _, bF in _ip(ws:GetChildren()) do
								if
									bF:IsA("Model")
									and bF.Name ~= "Live"
									and bF.Name ~= "Interactions"
									and bF.Name ~= "Islands"
								then
									local bG = type(bF.FindFirstChildWhichIsA) == "function"
										and bF:FindFirstChildWhichIsA("VehicleSeat", _T)
									if bG then
										local p = bt.resolvePart(bF)
										if p then
											_tin(bE, { inst = bF, part = p })
										end
									end
								end
							end
							return bE
						end
						function bx.scanAll()
							local ws = bt.getWorkspace()
							if not ws then
								return
							end
							local bE = _tn(bt.getFlag("ESPDist", 3500)) or 3500
							local bF = bt.getRoot()
							local bG = bt.getFlag("MobESP", _F) and bt.getFlag("EnhancedWorldESP", _T)
							if bG then
								if type(a6.clearESPGroup) == "function" and a6.ESPObjects and a6.ESPObjects.Mobs then
									a6.clearESPGroup("Mobs")
								end
								local bH = {}
								local bI = bt.getFlag("MobESPColor", _cr(255, 110, 75))
								local bJ = type(a6.collectLiveMobs) == "function" and a6.collectLiveMobs() or {}
								for _, bK in _ip(bJ) do
									local p = bt.resolvePart(bK)
									if p then
										local bL = bF and (p.Position - bF.Position).Magnitude or 0
										if bL <= bE then
											bH[bK] = _T
											local bM = bK:FindFirstChildOfClass("Humanoid")
											local bN = type(a6.getMobKind) == "function" and a6.getMobKind(bK)
												or bK.Name
											local bO = bM and _sf(" [%d/%d]", _mf(bM.Health), _mf(bM.MaxHealth)) or ""
											bz("Mobs", bK, p, _sf("%s%s (%dm)", _ts(bN), bO, _mf(bL)), bI)
										end
									end
								end
								bA("Mobs", bH)
							else
								by("Mobs")
							end
							local bH = bt.getFlag("NPCESP", _F) and bt.getFlag("EnhancedWorldESP", _T)
							if bH then
								if type(a6.clearESPGroup) == "function" and a6.ESPObjects and a6.ESPObjects.NPCs then
									a6.clearESPGroup("NPCs")
								end
								local bI = {}
								local bJ = bt.getFlag("NPCESPColor", _cr(120, 255, 160))
								for _, bK in _ip({ "Interactions", "NPCs" }) do
									local bL = type(ws.FindFirstChild) == "function" and ws:FindFirstChild(bK)
									if bL then
										for _, bM in _ip(bL:GetChildren()) do
											if bM:IsA("Model") then
												local p = bt.resolvePart(bM)
												if p then
													local bN = bF and (p.Position - bF.Position).Magnitude or 0
													if bN <= bE then
														bI[bM] = _T
														bz("NPCs", bM, p, _sf("%s (%dm)", bM.Name, _mf(bN)), bJ)
													end
												end
											end
										end
									end
								end
								bA("NPCs", bI)
							else
								by("NPCs")
							end
							local bI = bt.getFlag("ChestESP", _F) and bt.getFlag("EnhancedWorldESP", _T)
							if bI then
								if type(a6.clearESPGroup) == "function" and a6.ESPObjects and a6.ESPObjects.Chests then
									a6.clearESPGroup("Chests")
								end
								local bJ = {}
								local bK = bt.getFlag("ChestESPColor", _cr(255, 215, 70))
								local bL = type(a6.collectChests) == "function" and a6.collectChests() or {}
								for _, ch in _ip(bL) do
									local p = bt.resolvePart(ch)
									if p then
										local bM = bF and (p.Position - bF.Position).Magnitude or 0
										if bM <= bE then
											bJ[ch] = _T
											bz("Chests", ch, p, _sf("%s Chest (%dm)", ch.Name, _mf(bM)), bK)
										end
									end
								end
								bA("Chests", bJ)
							else
								by("Chests")
							end
							local bJ = bt.getFlag("PoneglyphSpotESP", _F) and bt.getFlag("EnhancedWorldESP", _T)
							if bJ then
								if
									type(a6.clearESPGroup) == "function"
									and a6.ESPObjects
									and a6.ESPObjects.Poneglyphs
								then
									a6.clearESPGroup("Poneglyphs")
								end
								local bK = {}
								local bL = bt.getFlag("PoneglyphESPColor", _cr(185, 110, 255))
								local bM = type(ws.FindFirstChild) == "function"
									and ws:FindFirstChild("PoneglyphSpawns")
								if bM then
									for _, bN in _ip(bM:GetDescendants()) do
										if bN:IsA("BasePart") then
											local bO = bF and (bN.Position - bF.Position).Magnitude or 0
											if bO <= bE then
												bK[bN] = _T
												local bP = bN.Parent and bN.Parent.Name or bN.Name
												bz("Poneglyphs", bN, bN, _sf("Poneglyph · %s (%dm)", bP, _mf(bO)), bL)
											end
										end
									end
								end
								bA("Poneglyphs", bK)
							else
								by("Poneglyphs")
							end
							if bt.getFlag("ItemESP", _F) then
								local bK = {}
								local bL = bt.getFlag("ItemESPColor", _cr(255, 155, 240))
								for _, bM in _ip(bC(ws)) do
									local bN = bF and (bM.part.Position - bF.Position).Magnitude or 0
									if bN <= bE then
										bK[bM.inst] = _T
										bz("Items", bM.inst, bM.part, _sf("%s (%dm)", bM.inst.Name, _mf(bN)), bL)
									end
								end
								bA("Items", bK)
							else
								by("Items")
							end
							if bt.getFlag("VehicleESP", _F) then
								local bK = {}
								local bL = bt.getFlag("VehicleESPColor", _cr(120, 235, 255))
								for _, bM in _ip(bD(ws)) do
									local bN = bF and (bM.part.Position - bF.Position).Magnitude or 0
									if bN <= bE then
										bK[bM.inst] = _T
										local bO = type(bM.inst.GetAttribute) == "function"
											and (bM.inst:GetAttribute("Owner") or bM.inst:GetAttribute("Captain"))
										local bP = bO and _sf("%s [%s] (%dm)", bM.inst.Name, _ts(bO), _mf(bN))
											or _sf("%s (%dm)", bM.inst.Name, _mf(bN))
										bz("Vehicles", bM.inst, bM.part, bP, bL)
									end
								end
								bA("Vehicles", bK)
							else
								by("Vehicles")
							end
						end
						function bx.stepRender(bE, bF)
							if not bE then
								return
							end
							local bG = _tn(bt.getFlag("ESPDist", 3500)) or 3500
							local bH = bt.getFlag("WorldESPBoxes", _F)
							local bI = _tn(bt.getFlag("EspTextSize", 14)) or 14
							for _, bJ in _pr(M4.WorldEspCache) do
								for _, bK in _pr(bJ) do
									local bL = bK.Part
									if not bL or not bL.Parent then
										if bK.DrawingLabel then
											bK.DrawingLabel.Visible = _F
										end
										if bK.DrawingBox then
											bK.DrawingBox.Visible = _F
										end
									else
										local bM = bF and (bL.Position - bF.Position).Magnitude or 0
										local vp, bN = bE:WorldToViewportPoint(bL.Position + _vn(0, 2.2, 0))
										local bO = bN and vp.Z > 0 and bM <= bG
										if bK.DrawingLabel then
											bK.DrawingLabel.Visible = bO
											if bO then
												bK.DrawingLabel.Position = _v2(vp.X, vp.Y)
												bK.DrawingLabel.Text = bK.LabelText
												bK.DrawingLabel.Color = bK.Color
												bK.DrawingLabel.Size = _mx(11, bI - 1)
											end
										end
										if bK.DrawingBox then
											local bP = bO and bH
											bK.DrawingBox.Visible = bP
											if bP then
												local bQ = _mc(1200 / _mx(vp.Z, 4), 16, 90)
												bK.DrawingBox.Position = _v2(vp.X - bQ * 0.5, vp.Y + 14)
												bK.DrawingBox.Size = _v2(bQ, bQ)
												bK.DrawingBox.Color = bK.Color
											end
										end
									end
								end
							end
						end
					end
					local by = {}
					do
						function by.snapshotLighting()
							if not bm then
								return
							end
							if M4.SavedLighting.Brightness == nil then
								M4.SavedLighting.Brightness = bm.Brightness
								M4.SavedLighting.ClockTime = bm.ClockTime
								M4.SavedLighting.Ambient = bm.Ambient
								M4.SavedLighting.OutdoorAmbient = bm.OutdoorAmbient
								M4.SavedLighting.GlobalShadows = bm.GlobalShadows
								M4.SavedLighting.FogStart = bm.FogStart
								M4.SavedLighting.FogEnd = bm.FogEnd
							end
						end
						function by.restoreLighting()
							if not bm or M4.SavedLighting.Brightness == nil then
								return
							end
							_pc(function()
								bm.Brightness = M4.SavedLighting.Brightness
								bm.ClockTime = M4.SavedLighting.ClockTime
								bm.Ambient = M4.SavedLighting.Ambient
								bm.OutdoorAmbient = M4.SavedLighting.OutdoorAmbient
								bm.GlobalShadows = M4.SavedLighting.GlobalShadows
								bm.FogStart = M4.SavedLighting.FogStart
								bm.FogEnd = M4.SavedLighting.FogEnd
							end)
							table.clear(M4.SavedLighting)
						end
						function by.applyWorldLighting()
							if not bm then
								return
							end
							local fb = bt.getFlag("FullBright", _F)
							local bz = bt.getFlag("NoShadows", _F)
							local bA = bt.getFlag("NoFog", _F)
							local bB = bt.getFlag("ClockTimeLock", _F)
							local bC = bt.getFlag("WorldAmbientEnabled", _F)
							local bD = bt.getFlag("PotatoMode", _F)
							if fb or bz or bA or bB or bC or bD then
								by.snapshotLighting()
							else
								by.restoreLighting()
								return
							end
							if fb then
								bm.Brightness = _tn(bt.getFlag("FullBrightValue", 2)) or 2
								bm.GlobalShadows = _F
								if not bB then
									bm.ClockTime = 14
								end
								if not bC then
									bm.Ambient = _cn(1, 1, 1)
									bm.OutdoorAmbient = _cn(1, 1, 1)
								end
							end
							if bz or bD then
								bm.GlobalShadows = _F
							end
							if bA then
								bm.FogStart = 999999
								bm.FogEnd = 1000000
							end
							if bB then
								bm.ClockTime = _tn(bt.getFlag("ClockTimeValue", 14)) or 14
							end
							if bC then
								local bE = bt.getFlag("WorldAmbientColor", _cr(165, 175, 200))
								bm.Ambient = bE
								bm.OutdoorAmbient = bE
							end
						end
						function by.applyNoAtmosphere(bz)
							if not bm then
								return
							end
							if bz then
								for _, ch in _ip(bm:GetDescendants()) do
									if ch:IsA("Atmosphere") then
										if M4.SavedAtmosphere[ch] == nil then
											M4.SavedAtmosphere[ch] = {
												Density = ch.Density,
												Offset = ch.Offset,
												Haze = ch.Haze,
												Glare = ch.Glare,
											}
										end
										ch.Density = 0
										ch.Offset = 0
										ch.Haze = 0
										ch.Glare = 0
									elseif
										ch:IsA("PostEffect")
										or ch:IsA("BloomEffect")
										or ch:IsA("SunRaysEffect")
										or ch:IsA("DepthOfFieldEffect")
										or ch:IsA("BlurEffect")
										or ch:IsA("ColorCorrectionEffect")
									then
										if M4.SavedPostEffects[ch] == nil then
											M4.SavedPostEffects[ch] = ch.Enabled
										end
										ch.Enabled = _F
									end
								end
							else
								for bA, bB in _pr(M4.SavedAtmosphere) do
									if bA and bA.Parent then
										bA.Density = bB.Density
										bA.Offset = bB.Offset
										bA.Haze = bB.Haze
										bA.Glare = bB.Glare
									end
									M4.SavedAtmosphere[bA] = nil
								end
								for bA, bB in _pr(M4.SavedPostEffects) do
									if bA and bA.Parent then
										bA.Enabled = bB
									end
									M4.SavedPostEffects[bA] = nil
								end
							end
						end
						function by.applyPotatoPerformance(bz)
							local ws = bt.getWorkspace()
							if bz then
								by.applyWorldLighting()
								by.applyNoAtmosphere(_T)
								_pc(function()
									local bA = bt.resolveExecGlobal("settings")
									if type(bA) == "function" then
										local bB = bA().Rendering
										if M4.SavedTerrain.QualityLevel == nil then
											M4.SavedTerrain.QualityLevel = bB.QualityLevel
										end
										bB.QualityLevel = Enum.QualityLevel.Level01
									end
								end)
								if ws then
									local bA = ws:FindFirstChildOfClass("Terrain")
									if bA then
										if M4.SavedTerrain.WaterWaveSize == nil then
											M4.SavedTerrain.WaterWaveSize = bA.WaterWaveSize
											M4.SavedTerrain.WaterTransparency = bA.WaterTransparency
											M4.SavedTerrain.Decoration = bA.Decoration
										end
										bA.WaterWaveSize = 0
										bA.WaterTransparency = 1
										_pc(function()
											bA.Decoration = _F
										end)
									end
									for _, bB in _ip(ws:GetDescendants()) do
										if bB:IsA("MeshPart") then
											local p = bB.Parent
											local bC = (p and p:FindFirstChildOfClass("Humanoid"))
												or (p and p.Parent and p.Parent:FindFirstChildOfClass("Humanoid"))
											if not bC then
												if M4.SavedMeshFidelity[bB] == nil then
													M4.SavedMeshFidelity[bB] = bB.RenderFidelity
												end
												_pc(function()
													bB.RenderFidelity = Enum.RenderFidelity.Performance
												end)
											end
										end
									end
								end
							else
								_pc(function()
									local bA = bt.resolveExecGlobal("settings")
									if type(bA) == "function" and M4.SavedTerrain.QualityLevel ~= nil then
										bA().Rendering.QualityLevel = M4.SavedTerrain.QualityLevel
										M4.SavedTerrain.QualityLevel = nil
									end
								end)
								if ws then
									local bA = ws:FindFirstChildOfClass("Terrain")
									if bA and M4.SavedTerrain.WaterWaveSize ~= nil then
										bA.WaterWaveSize = M4.SavedTerrain.WaterWaveSize
										bA.WaterTransparency = M4.SavedTerrain.WaterTransparency
										if M4.SavedTerrain.Decoration ~= nil then
											_pc(function()
												bA.Decoration = M4.SavedTerrain.Decoration
											end)
										end
										M4.SavedTerrain.WaterWaveSize = nil
										M4.SavedTerrain.WaterTransparency = nil
										M4.SavedTerrain.Decoration = nil
									end
								end
								for bA, bB in _pr(M4.SavedMeshFidelity) do
									if bA and bA.Parent then
										_pc(function()
											bA.RenderFidelity = bB
										end)
									end
									M4.SavedMeshFidelity[bA] = nil
								end
								if not bt.getFlag("NoAtmosphere", _F) then
									by.applyNoAtmosphere(_F)
								end
								by.applyWorldLighting()
							end
						end
						function by.applyRemoveDecals(bz)
							local ws = bt.getWorkspace()
							if not ws then
								return
							end
							if bz then
								for _, bA in _ip(ws:GetDescendants()) do
									if bA:IsA("Decal") or bA:IsA("Texture") then
										local p = bA.Parent
										local bB = (p and p:FindFirstChildOfClass("Humanoid"))
											or (p and p.Parent and p.Parent:FindFirstChildOfClass("Humanoid"))
										if not bB then
											if M4.SavedDecalTrans[bA] == nil then
												M4.SavedDecalTrans[bA] = bA.Transparency
											end
											bA.Transparency = 1
										end
									end
								end
							else
								for bA, bB in _pr(M4.SavedDecalTrans) do
									if bA and bA.Parent then
										bA.Transparency = bB
									end
									M4.SavedDecalTrans[bA] = nil
								end
							end
						end
						local function bz(bA)
							if not bA or not bA.Parent then
								return
							end
							if bA:IsA("ParticleEmitter") or bA:IsA("Beam") or bA:IsA("Trail") then
								if M4.SavedParticleEnabled[bA] == nil then
									M4.SavedParticleEnabled[bA] = bA.Enabled
								end
								bA.Enabled = _F
							end
						end
						function by.applyRemoveParticles(bA)
							bt.disconnectList(M4.RemovalConns)
							local ws = bt.getWorkspace()
							if not ws then
								return
							end
							if bA then
								for _, bB in _ip(ws:GetDescendants()) do
									bz(bB)
								end
								bt.trackConn(
									ws.DescendantAdded:Connect(function(bB)
										if not S.Unloaded and bt.getFlag("RemoveParticles", _F) then
											bz(bB)
										end
									end),
									M4.RemovalConns
								)
							else
								for bB, bC in _pr(M4.SavedParticleEnabled) do
									if bB and bB.Parent then
										bB.Enabled = bC
									end
									M4.SavedParticleEnabled[bB] = nil
								end
							end
						end
						function by.applyDisable3DRender(bA)
							if bg and type(bg.Set3dRenderingEnabled) == "function" then
								_pc(bg.Set3dRenderingEnabled, bg, not bA)
							end
						end
						function by.applyFocusFpsCap()
							if not bt.getFlag("FpsCapEnabled", _F) then
								return
							end
							local bA = _tn(bt.getFlag("ForegroundFpsCap", 0)) or 0
							local bB = _tn(bt.getFlag("BackgroundFpsCap", 15)) or 15
							local bC = bt.getFlag("Background3DRender", _T)
							local bD = bt.resolveExecGlobal("setfpscap")
							if type(bD) == "function" then
								if M4.FocusCap.focused then
									_pc(bD, bA > 0 and bA or 999)
								else
									_pc(bD, bB > 0 and bB or 15)
								end
							end
							if
								bg
								and type(bg.Set3dRenderingEnabled) == "function"
								and not bt.getFlag("Disable3DRender", _F)
							then
								if M4.FocusCap.focused then
									_pc(bg.Set3dRenderingEnabled, bg, _T)
								else
									_pc(bg.Set3dRenderingEnabled, bg, bC)
								end
							end
						end
						function by.stepFpsMeter()
							local bA = M4.FpsMeter
							bA.frameCount += 1
							local bB = bt.now()
							if bA.lastSample == 0 then
								bA.lastSample = bB
							end
							local bC = bB - bA.lastSample
							if bC >= 0.4 then
								bA.fps = _mf((bA.frameCount / bC) + 0.5)
								bA.frameCount = 0
								bA.lastSample = bB
							end
							if bt.getFlag("ShowFpsOverlay", _F) and bt.hasDrawing() then
								if not bA.drawing then
									bA.drawing = bt.createDrawing(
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
								if bA.drawing then
									local bD = 0
									if br then
										_pc(function()
											bD = _mf(br.Network.ServerStatsItem["Data Ping"]:GetValue())
										end)
									end
									bA.drawing.Text = _sf("KatalystHub DAWN | %d FPS | %dms", bA.fps, bD)
									bA.drawing.Visible = _T
								end
							elseif bA.drawing then
								bA.drawing.Visible = _F
							end
						end
						function by.applyCameraSettings()
							local bA = bt.getCamera()
							if bA then
								local bB = bt.getFlag("CustomFovEnabled", _F)
								if bB and not bt.getFlag("CameraZoomActive", _F) then
									if M4.SavedCamera.FieldOfView == nil then
										M4.SavedCamera.FieldOfView = bA.FieldOfView
									end
									local bC = _tn(bt.getFlag("CustomFov", 70)) or 70
									if bA.FieldOfView ~= bC then
										bA.FieldOfView = bC
									end
								elseif
									not bB
									and not bt.getFlag("CameraZoomActive", _F)
									and M4.SavedCamera.FieldOfView ~= nil
								then
									bA.FieldOfView = M4.SavedCamera.FieldOfView
									M4.SavedCamera.FieldOfView = nil
								end
							end
							if bs then
								if bt.getFlag("InfiniteZoom", _F) then
									if M4.SavedCamera.MaxZoom == nil then
										M4.SavedCamera.MaxZoom = bs.CameraMaxZoomDistance
									end
									if bs.CameraMaxZoomDistance < 9999 then
										bs.CameraMaxZoomDistance = 9999
									end
								elseif M4.SavedCamera.MaxZoom ~= nil then
									bs.CameraMaxZoomDistance = M4.SavedCamera.MaxZoom
									M4.SavedCamera.MaxZoom = nil
								end
								if bt.getFlag("ForceThirdPerson", _F) then
									if M4.SavedCamera.CameraMode == nil then
										M4.SavedCamera.CameraMode = bs.CameraMode
										M4.SavedCamera.MinZoom = bs.CameraMinZoomDistance
									end
									bs.CameraMode = Enum.CameraMode.Classic
									if bs.CameraMinZoomDistance < 1 then
										bs.CameraMinZoomDistance = 1
									end
								elseif M4.SavedCamera.CameraMode ~= nil then
									bs.CameraMode = M4.SavedCamera.CameraMode
									bs.CameraMinZoomDistance = M4.SavedCamera.MinZoom or 0.5
									M4.SavedCamera.CameraMode = nil
									M4.SavedCamera.MinZoom = nil
								end
							end
						end
						function by.applyZoom(bA)
							local bB = bt.getCamera()
							if not bB then
								return
							end
							if bA then
								if M4.SavedCamera.ZoomFov == nil then
									M4.SavedCamera.ZoomFov = bB.FieldOfView
								end
								if bl and M4.SavedCamera.MouseSens == nil then
									M4.SavedCamera.MouseSens = bl.MouseDeltaSensitivity
								end
								local bC = _mx(_tn(bt.getFlag("CameraZoomScale", 3)) or 3, 1)
								bB.FieldOfView = _mc(70 / bC, 8, 70)
								if bl then
									bl.MouseDeltaSensitivity = _mc(1 / bC, 0.1, 1)
								end
							else
								if M4.SavedCamera.ZoomFov ~= nil then
									bB.FieldOfView = bt.getFlag("CustomFovEnabled", _F)
											and (_tn(bt.getFlag("CustomFov", 70)) or 70)
										or M4.SavedCamera.ZoomFov
									M4.SavedCamera.ZoomFov = nil
								end
								if bl and M4.SavedCamera.MouseSens ~= nil then
									bl.MouseDeltaSensitivity = M4.SavedCamera.MouseSens
									M4.SavedCamera.MouseSens = nil
								end
							end
						end
						function by.restoreFreecam()
							local fc = M4.Freecam
							fc.active = _F
							local bA = bt.getCamera()
							if bA then
								if fc.savedType ~= nil then
									_pc(function()
										bA.CameraType = fc.savedType
									end)
								end
								if fc.savedCF ~= nil then
									_pc(function()
										bA.CFrame = fc.savedCF
									end)
								end
								if fc.savedFocus ~= nil then
									_pc(function()
										bA.Focus = fc.savedFocus
									end)
								end
							end
							fc.savedType = nil
							fc.savedCF = nil
							fc.savedFocus = nil
							if bl and fc.savedMouseBehavior ~= nil then
								_pc(function()
									bl.MouseBehavior = fc.savedMouseBehavior
								end)
							end
							fc.savedMouseBehavior = nil
							local bB = bt.getRoot()
							if bB and fc.savedRootAnchored ~= nil then
								bB.Anchored = fc.savedRootAnchored
							end
							fc.savedRootAnchored = nil
						end
						function by.stepFreecam(dt)
							local on = bt.getFlag("Freecam", _F)
							local fc = M4.Freecam
							if not on then
								if fc.active then
									by.restoreFreecam()
								end
								return
							end
							local bA = bt.getCamera()
							if not bA then
								return
							end
							if not fc.active then
								fc.savedType = bA.CameraType
								fc.savedCF = bA.CFrame
								fc.savedFocus = bA.Focus
								if bl then
									fc.savedMouseBehavior = bl.MouseBehavior
								end
								local rx, ry = bA.CFrame:ToOrientation()
								fc.pitch = rx
								fc.yaw = ry
								fc.currentCF = bA.CFrame
								local bB = bt.getRoot()
								if bB then
									fc.savedRootAnchored = bB.Anchored
									bB.Anchored = _T
								end
								fc.active = _T
								bA.CameraType = Enum.CameraType.Scriptable
								return
							end
							bA.CameraType = Enum.CameraType.Scriptable
							if bl and not bt.isTyping() then
								local bB = _tn(bt.getFlag("FreecamSens", 0.4)) or 0.4
								if bl:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
									bl.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
									local bC = bl:GetMouseDelta()
									fc.yaw = fc.yaw - bC.X * (0.01 * bB)
									fc.pitch = _mc(fc.pitch - bC.Y * (0.01 * bB), -1.48, 1.48)
								else
									bl.MouseBehavior = Enum.MouseBehavior.Default
								end
								local bC = (bl:IsKeyDown(Enum.KeyCode.W) and 1 or 0)
									- (bl:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
								local bD = (bl:IsKeyDown(Enum.KeyCode.D) and 1 or 0)
									- (bl:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
								local bE = (bl:IsKeyDown(Enum.KeyCode.E) and 1 or 0)
									- (bl:IsKeyDown(Enum.KeyCode.Q) and 1 or 0)
								local bF = (_tn(bt.getFlag("FreecamSpeed", 65)) or 65) * (fc.navSpeed or 1)
								if bl:IsKeyDown(Enum.KeyCode.LeftShift) then
									bF = bF * 2.5
								end
								local bG = _CF.fromOrientation(fc.pitch, fc.yaw, 0)
								local bH = (bG.LookVector * bC + bG.RightVector * bD + _vn(0, bE, 0))
									* bF
									* _mn(dt or 0.016, 0.1)
								local bI = (fc.currentCF and fc.currentCF.Position or bA.CFrame.Position) + bH
								fc.currentCF = _cf(bI) * bG
								bA.CFrame = fc.currentCF
								bA.Focus = fc.currentCF
							end
						end
						function by.setSpectate(bA)
							local st = M4.Spectate
							st.targetName = _ts(bA or "")
							local bB = bt.getCamera()
							if not bB then
								return
							end
							if
								not bt.getFlag("SpectateEnabled", _F)
								or st.targetName == ""
								or st.targetName == "-- None --"
							then
								st.active = _F
								local bC = bt.getHum()
								if bC and bB.CameraSubject ~= bC then
									bB.CameraSubject = bC
								end
								return
							end
							local bC = bf and type(bf.FindFirstChild) == "function" and bf:FindFirstChild(st.targetName)
							local bD = bC and bt.getHum(bt.getChar(bC))
							if bD then
								st.active = _T
								bB.CameraSubject = bD
							else
								bt.notify(
									"Spectate",
									"Target player character not found: " .. st.targetName,
									2,
									"Warning"
								)
							end
						end
						function by.stepSpectate()
							local st = M4.Spectate
							local bA = bt.now()
							if bA - (st.lastCheck or 0) < 0.25 then
								return
							end
							st.lastCheck = bA
							if not bt.getFlag("SpectateEnabled", _F) then
								if st.active then
									by.setSpectate(nil)
								end
								return
							end
							local bB = bt.getCamera()
							if not bB or not bf or type(bf.FindFirstChild) ~= "function" then
								return
							end
							local bC = _ts(bt.getFlag("SpectateTarget", st.targetName or ""))
							if bC ~= "" and bC ~= "-- None --" then
								local bD = bf:FindFirstChild(bC)
								local bE = bD and bt.getHum(bt.getChar(bD))
								if bE and bB.CameraSubject ~= bE then
									st.active = _T
									bB.CameraSubject = bE
								elseif not bE and st.active then
									by.setSpectate(nil)
								end
							end
						end
					end
					local bz = {}
					do
						local bA = {
							"mod",
							"moderator",
							"admin",
							"administrator",
							"dev",
							"developer",
							"staff",
							"owner",
							"helper",
							"manager",
							"builder",
							"tester",
							"contributor",
						}
						local bB = {
							"marine",
							"navy",
							"police",
							"officer",
							"admiral",
							"vice admiral",
							"warden",
							"bounty hunter",
						}
						function bz.pulseIdle()
							if bj then
								_pc(function()
									bj:CaptureController()
									bj:ClickButton2(_v2(0, 0))
								end)
							end
							if bk and type(bk.SendKeyEvent) == "function" then
								_pc(function()
									bk:SendKeyEvent(_T, Enum.KeyCode.Unknown, _F, game)
									bk:SendKeyEvent(_F, Enum.KeyCode.Unknown, _F, game)
								end)
							end
						end
						function bz.setAntiAfk(bC)
							M4.AfkState.active = bC and _T or _F
							M4.AfkState.gen += 1
							local bD = M4.AfkState.gen
							if bC then
								bz.pulseIdle()
								_tks(function()
									while M4.AfkState.active and M4.AfkState.gen == bD and not S.Unloaded do
										_tkw(55)
										if M4.AfkState.active and M4.AfkState.gen == bD and not S.Unloaded then
											bz.pulseIdle()
										end
									end
								end)
							end
						end
						function bz.canSendWebhook()
							local bC = M4.WebhookBucket
							local bD = bt.now()
							if bD < (bC.readyAt or 0) then
								return _F
							end
							for i = #bC.used, 1, -1 do
								if bD - bC.used[i] >= 62 then
									_trm(bC.used, i)
								end
							end
							return #bC.used < (bC.perMinute or 10)
						end
						function bz.sendWebhook(bC, bD, bE, bF)
							local bG = _ts(bt.getFlag("WebhookUrl", "")):match("^%s*(.-)%s*$")
							if
								not bG:match("^https://discord%.com/api/webhooks/")
								and not bG:match("^https://discordapp%.com/api/webhooks/")
							then
								return _F, "Invalid Discord webhook URL"
							end
							if not bz.canSendWebhook() then
								return _F, "Rate limited"
							end
							if not bi then
								return _F, "HttpService unavailable"
							end
							local bH = {
								title = _ts(bC or "Katalyst DAWN"),
								description = _ts(bD or ""),
								color = _tn(bE) or 7506394,
								fields = type(bF) == "table" and bF or nil,
								footer = { text = "Katalyst • Wanted: DAWN" },
							}
							local bI = bi:JSONEncode({ username = "Katalyst DAWN", embeds = { bH } })
							_tin(M4.WebhookBucket.used, bt.now())
							local ok, bJ = bt.httpRequest({
								Url = bG,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bI,
							})
							if
								ok
								and type(bJ) == "table"
								and (bJ.StatusCode == 200 or bJ.StatusCode == 204 or bJ.StatusCode == nil)
							then
								return _T, "Sent"
							end
							return _F, "HTTP request failed"
						end
						function bz.setAntiKick(bC)
							local bD = bt.resolveExecGlobal("hookmetamethod")
							local bE = bt.resolveExecGlobal("getnamecallmethod")
							local bF = bt.resolveExecGlobal("newcclosure")
							local bG = bt.resolveExecGlobal("checkcaller")
							if bC then
								if type(bD) ~= "function" or type(bE) ~= "function" then
									if M4.AntiKick.supported ~= _F then
										M4.AntiKick.supported = _F
										bt.notify("Anti Kick", "Your executor can't block kicks", 4, "Warning")
									end
									return
								end
								M4.AntiKick.supported = _T
								if M4.AntiKick.hooked then
									return
								end
								M4.AntiKick.hooked = _T
								local bH = type(bF) == "function" and bF or function(f)
									return f
								end
								local bI = nil
								local bJ, bK = _pc(function()
									return bD(
										game,
										"__namecall",
										bH(function(self, ...)
											local bL = type(bG) == "function" and bG() or _F
											if bt.getFlag("AntiKick", _F) and self == bs and not bL then
												local bM = _ts(bE()):lower()
												if bM == "kick" then
													task.defer(function()
														bt.notify("Anti Kick", "Blocked a kick", 3, "Info")
													end)
													return nil
												end
											end
											return bI(self, ...)
										end)
									)
								end)
								if bJ and type(bK) == "function" then
									bI = bK
									M4.AntiKick.origNamecall = bK
								else
									M4.AntiKick.hooked = _F
									bt.notify("Anti Kick", "Your executor can't block kicks", 4, "Warning")
								end
							elseif M4.AntiKick.hooked and type(bD) == "function" and M4.AntiKick.origNamecall then
								_pc(bD, game, "__namecall", M4.AntiKick.origNamecall)
								M4.AntiKick.hooked = _F
								M4.AntiKick.origNamecall = nil
							end
						end
						function bz.stepAntiFling()
							if not bt.getFlag("AntiFling", _F) or not bf then
								return
							end
							for _, bC in _ip(bf:GetPlayers()) do
								if bC ~= bs then
									local bD = bt.getChar(bC)
									if bD then
										for _, bE in _ip(bD:GetDescendants()) do
											if bE:IsA("BasePart") then
												local bF = bE.AssemblyAngularVelocity
												local bG = bE.AssemblyLinearVelocity
												if (bF and bF.Magnitude > 50) or (bG and bG.Magnitude > 180) then
													_pc(function()
														bE.AssemblyAngularVelocity = _V3.zero
														bE.AssemblyLinearVelocity = _V3.zero
													end)
												end
												if bE.CanCollide then
													_pc(function()
														bE.CanCollide = _F
													end)
												end
											end
										end
									end
								end
							end
							local bC = bt.getRoot()
							if bC and bC.AssemblyAngularVelocity and bC.AssemblyAngularVelocity.Magnitude > 40 then
								bC.AssemblyAngularVelocity = _V3.zero
							end
						end
						local function bC(bD, bE)
							local bF = _slw(_ts(bD or ""))
							if bF == "" then
								return nil
							end
							for _, kw in _ip(bE) do
								if bF:find(kw, 1, _T) then
									return kw
								end
							end
							return nil
						end
						function bz.checkStaffPlayer(bD)
							if not bD or bD == bs or not bt.getFlag("StaffDetector", _T) then
								return
							end
							if M4.StaffAlerted[bD.UserId] then
								return
							end
							local bE = nil
							local bF = bC(bD.Name, bA) or bC(bD.DisplayName, bA)
							if bF then
								bE = "name/display tag (" .. bF .. ")"
							end
							if not bE and type(bD.GetAttribute) == "function" then
								for _, bG in _ip({ "Staff", "Admin", "Moderator", "Developer", "Rank", "Role" }) do
									local bH = bD:GetAttribute(bG)
									if bH == _T then
										bE = "attribute " .. bG
										break
									elseif type(bH) == "string" then
										local kw = bC(bH, bA)
										if kw then
											bE = bG .. ": " .. bH
											break
										end
									end
								end
							end
							local function bG(bH)
								if M4.StaffAlerted[bD.UserId] then
									return
								end
								M4.StaffAlerted[bD.UserId] = _T
								local bI = bu.isEnabled() and "A staff member" or bD.Name
								local bJ = _sf("STAFF DETECTED: %s (%s)", bI, _ts(bH))
								bt.notify("Staff Detector", bJ, 10, "Warning")
								if bt.getFlag("WebhookOnStaff", _F) then
									_tks(function()
										bz.sendWebhook("Staff Detected", bJ, 16734003)
									end)
								end
								if bt.getFlag("StaffKick", _F) and bs then
									_tkd(0.4, function()
										_pc(bs.Kick, bs, bJ)
									end)
								elseif bt.getFlag("AutoHopOnStaff", _F) and type(bc.hopExtended) == "function" then
									_tkd(0.5, function()
										bd("AutoHopOnStaff", bc.hopExtended)
									end)
								end
							end
							if bE then
								bG(bE)
								return
							end
							if
								game.CreatorType == Enum.CreatorType.Group
								and game.CreatorId > 0
								and type(bD.GetRoleInGroup) == "function"
							then
								_tks(function()
									local bH, bI = _pc(bD.GetRoleInGroup, bD, game.CreatorId)
									if bH and type(bI) == "string" and bI ~= "Guest" then
										local kw = bC(bI, bA)
										if kw then
											bG("group role: " .. bI)
										end
									end
								end)
							end
						end
						function bz.checkPolicePlayer(bD)
							if not bD or bD == bs or not bt.getFlag("PoliceDetector", _F) then
								return
							end
							if M4.PoliceAlerted[bD.UserId] then
								return
							end
							local bE = nil
							if bD.Team and bC(bD.Team.Name, bB) then
								bE = bD.Team.Name
							end
							if not bE and type(bD.GetAttribute) == "function" then
								for _, bF in _ip({ "Faction", "Side", "Role", "Marine", "Police" }) do
									local bG = bD:GetAttribute(bF)
									if bG == _T then
										bE = bF
										break
									elseif type(bG) == "string" and bC(bG, bB) then
										bE = bG
										break
									end
								end
							end
							if not bE and type(bD.FindFirstChild) == "function" then
								local ls = bD:FindFirstChild("leaderstats")
								if ls then
									for _, bF in _ip(ls:GetChildren()) do
										if (bF:IsA("StringValue") or bF:IsA("BoolValue")) and bC(_ts(bF.Value), bB) then
											bE = _ts(bF.Value)
											break
										end
									end
								end
							end
							if bE then
								M4.PoliceAlerted[bD.UserId] = _T
								local bF = bu.isEnabled() and "A Marine/Police player" or bD.Name
								local bG = _sf("%s detected (%s)", bF, _ts(bE))
								bt.notify("Faction / Police Alert", bG, 6, "Warning")
								if bt.getFlag("AutoHopOnPolice", _F) and type(bc.hopExtended) == "function" then
									_tkd(0.5, function()
										bd("AutoHopOnPolice", bc.hopExtended)
									end)
								end
							end
						end
						function bz.checkLegacyPlayer(bD)
							if not bD or bD == bs or not bt.getFlag("LegacyDetector", _T) then
								return
							end
							if M4.LegacyAlerted[bD.UserId] then
								return
							end
							local bE = type(bD.GetAttribute) == "function"
								and (bD:GetAttribute("Legacy") == _T or bD:GetAttribute("AlphaTester") == _T)
							local bF = bt.getChar(bD)
							if not bE and bF then
								for _, ch in _ip(bF:GetChildren()) do
									if (ch:IsA("Accessory") or ch:IsA("Model")) and _slw(ch.Name):find("legacy") then
										bE = _T
										break
									end
								end
							end
							local bp = bt.getBackpack(bD)
							if not bE and bp then
								for _, ch in _ip(bp:GetChildren()) do
									if _slw(ch.Name):find("legacy") then
										bE = _T
										break
									end
								end
							end
							if bE then
								M4.LegacyAlerted[bD.UserId] = _T
								local bG = bu.isEnabled() and "" or (" (" .. bD.Name .. ")")
								bt.notify("Legacy", "A Legacy player is in your game." .. bG, 6, "Info")
							end
						end
						function bz.scanAllPlayers(bD)
							if not bf then
								return
							end
							local bE = bD and { bD } or bf:GetPlayers()
							for _, bF in _ip(bE) do
								if bF ~= bs then
									bz.checkStaffPlayer(bF)
									bz.checkPolicePlayer(bF)
									bz.checkLegacyPlayer(bF)
								end
							end
						end
						function bz.triggerAutoRejoin(bD)
							if S.Unloaded or not bt.getFlag("AutoRejoin", _F) then
								return
							end
							if M4.AutoRejoin.triggered then
								return
							end
							M4.AutoRejoin.triggered = _T
							if bt.getFlag("WebhookOnDisconnect", _F) then
								_tks(function()
									bz.sendWebhook(
										"Auto Rejoin",
										"Rejoining server after disconnect: " .. _ts(bD or "Prompt"),
										16753920
									)
								end)
							end
							_tks(function()
								_tkw(2)
								if bh and bs then
									local bE = _pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, game.JobId, bs)
									if not bE then
										_pc(bh.Teleport, bh, game.PlaceId, bs)
									end
								end
							end)
						end
						function bz.setupAutoRejoin()
							if M4.AutoRejoin.hooked then
								return
							end
							M4.AutoRejoin.hooked = _T
							bt.disconnectList(M4.RejoinConns)
							if bq and type(bq.FindFirstChild) == "function" then
								local bD = bq:FindFirstChild("RobloxPromptGui")
								local bE = bD
									and type(bD.FindFirstChild) == "function"
									and bD:FindFirstChild("promptOverlay")
								if bE then
									bt.trackConn(
										bE.ChildAdded:Connect(function(bF)
											if bt.getFlag("AutoRejoin", _F) and bF and bF.Name == "ErrorPrompt" then
												bz.triggerAutoRejoin("RobloxPromptGui ErrorPrompt")
											end
										end),
										M4.RejoinConns
									)
								end
							end
							if bn and bn.ErrorMessageChanged then
								bt.trackConn(
									bn.ErrorMessageChanged:Connect(function(bD)
										if bt.getFlag("AutoRejoin", _F) and type(bD) == "string" and #bD > 0 then
											bz.triggerAutoRejoin(bD)
										end
									end),
									M4.RejoinConns
								)
							end
						end
						function bz.setupChattedCommands()
							if not bs or not bs.Chatted then
								return
							end
							bt.trackConn(bs.Chatted:Connect(function(bD)
								if S.Unloaded or not bt.getFlag("SafetyChatCommands", _F) then
									return
								end
								local bE = _ts(bD or ""):match("^%s*(.-)%s*$"):lower()
								if bE == "/rejoin" and type(bc.rejoinSameSpot) == "function" then
									bc.rejoinSameSpot()
								elseif bE == "/hop" and type(bc.hopExtended) == "function" then
									bc.hopExtended()
								elseif bE == "/retreat" and a_.RetreatSpot then
									local bF = bt.getRoot()
									if bF then
										bF.CFrame = a_.RetreatSpot
									end
								end
							end))
						end
					end
					local bA = {}
					do
						local bB = "KatalystHub/WantedDawn/recent_servers.json"
						local bC = a6.REJOIN_SPOT_FILE or "KatalystHub/WantedDawn_rejoin_spot.json"
						function bA.loadRecentServers()
							table.clear(M4.RecentServers)
							local bD = bt.safeReadFile(bB)
							if not bD or not bi then
								return M4.RecentServers
							end
							local ok, bE = _pc(bi.JSONDecode, bi, bD)
							if not ok or type(bE) ~= "table" then
								return M4.RecentServers
							end
							local bF = bt.unixTime()
							for k, v in _pr(bE) do
								if type(k) == "string" and _tn(v) then
									M4.RecentServers[k] = _tn(v) or bF
								elseif type(v) == "string" then
									M4.RecentServers[v] = bF
								end
							end
							return M4.RecentServers
						end
						function bA.saveRecentServers()
							if not bi then
								return _F
							end
							local bD = {}
							local bE = bt.unixTime()
							for bF, ts in _pr(M4.RecentServers) do
								if bE - (_tn(ts) or 0) < 7200 then
									bD[_ts(bF)] = _tn(ts) or bE
								end
							end
							local ok, bF = _pc(bi.JSONEncode, bi, bD)
							if ok and type(bF) == "string" then
								return bt.safeWriteFile(bB, bF)
							end
							return _F
						end
						function bA.recordCurrentServer()
							if game and type(game.JobId) == "string" and #game.JobId > 0 then
								M4.RecentServers[game.JobId] = bt.unixTime()
								bA.saveRecentServers()
							end
						end
						function bA.fetchPublicServers(bD, bE)
							local bF = (bD == "Asc") and "Asc" or "Desc"
							local bG = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bF
							)
							if type(bE) == "string" and #bE > 0 and bi then
								bG = bG .. "&cursor=" .. bi:UrlEncode(bE)
							end
							local ok, bH = bt.httpRequest({ Url = bG, Method = "GET" })
							if not ok or type(bH) ~= "table" or type(bH.Body) ~= "string" or not bi then
								return {}, nil
							end
							local bI, bJ = _pc(bi.JSONDecode, bi, bH.Body)
							if not bI or type(bJ) ~= "table" or type(bJ.data) ~= "table" then
								return {}, nil
							end
							local bK = {}
							for _, bL in _ip(bJ.data) do
								if type(bL) == "table" and type(bL.id) == "string" and bL.id ~= game.JobId then
									local bM = _tn(bL.playing) or 0
									local bN = _tn(bL.maxPlayers) or 100
									if bM < bN then
										_tin(bK, bL)
									end
								end
							end
							return bK, bJ.nextPageCursor
						end
						function bA.refreshBrowser()
							local bD = _ts(bt.getFlag("HopTo", "Random"))
							local bE = bA.fetchPublicServers(bD == "Smallest" and "Asc" or "Desc")
							table.clear(M4.ServerLookup)
							table.clear(M4.ServerEntries)
							local bF = {}
							for bG, bH in _ip(bE) do
								local bI = bH.ping and (_ts(_mf(bH.ping)) .. "ms") or "?ms"
								local bJ = _sf(
									"#%d  %d/%d players  %s  [%s]",
									bG,
									bH.playing or 0,
									bH.maxPlayers or 0,
									bI,
									bH.id:sub(1, 8)
								)
								_tin(bF, bJ)
								M4.ServerLookup[bJ] = bH.id
								_tin(M4.ServerEntries, { label = bJ, data = bH })
							end
							if #bF == 0 then
								_tin(bF, "-- No servers found --")
							end
							if
								a7
								and type(a7.Options) == "table"
								and a7.Options.ServerPick
								and type(a7.Options.ServerPick.SetValues) == "function"
							then
								a7.Options.ServerPick:SetValues(bF)
							end
							if M4.Labels.ServerStatus and type(M4.Labels.ServerStatus.SetText) == "function" then
								M4.Labels.ServerStatus:SetText(_sf("Found %d open servers", #bE))
							end
							return bE
						end
						function bA.hopExtended()
							bA.loadRecentServers()
							local bD = _ts(bt.getFlag("HopTo", "Random"))
							local bE = bt.getFlag("AvoidRecentServers", _T)
							local bF = bA.fetchPublicServers(bD == "Smallest" and "Asc" or "Desc")
							if #bF == 0 then
								bt.notify("Server Hop", "No other open server found", 3, "Warning")
								return
							end
							local bG = {}
							if bE then
								for _, bH in _ip(bF) do
									if not M4.RecentServers[bH.id] then
										_tin(bG, bH)
									end
								end
							end
							if #bG == 0 then
								bG = bF
							end
							local bH = bG[1]
							if bD == "Random" then
								bH = bG[math.random(1, #bG)]
							elseif bD == "Smallest" then
								table.sort(bG, function(a, b)
									return (a.playing or 0) < (b.playing or 0)
								end)
								bH = bG[1]
							elseif bD == "Fullest" then
								table.sort(bG, function(a, b)
									return (a.playing or 0) > (b.playing or 0)
								end)
								bH = bG[1]
							elseif bD == "Lowest Ping" then
								table.sort(bG, function(a, b)
									return (a.ping or 9999) < (b.ping or 9999)
								end)
								bH = bG[1]
							end
							bA.recordCurrentServer()
							M4.RecentServers[bH.id] = bt.unixTime()
							bA.saveRecentServers()
							if bt.getFlag("WebhookOnHop", _F) then
								_tks(function()
									bz.sendWebhook(
										"Server Hop",
										_sf("Hopping to %s (%d/%d players)", bH.id, bH.playing or 0, bH.maxPlayers or 0),
										5793266
									)
								end)
							end
							bt.notify(
								"Server Hop",
								_sf("Hopping to server (%d/%d players)", bH.playing or 0, bH.maxPlayers or 0),
								3,
								"Info"
							)
							if bh and bs then
								local bI = _pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, bH.id, bs)
								if not bI then
									bt.notify("Server Hop", "That server's gone", 3, "Error")
								end
							end
						end
						function bA.joinPickedServer()
							local bD = _ts(bt.getFlag("ServerPick", ""))
							local bE = M4.ServerLookup[bD]
							if not bE then
								bt.notify("Server Browser", "Pick a server first", 2, "Warning")
								return
							end
							bA.recordCurrentServer()
							if bh and bs then
								local ok = _pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, bE, bs)
								if not ok then
									bt.notify("Server Browser", "That server's gone", 3, "Error")
								end
							end
						end
						function bA.joinPrivateOrLink(bD)
							local bE = _ts(bD or bt.getFlag("ServerLink", "")):match("^%s*(.-)%s*$")
							if #bE == 0 then
								bt.notify("Server Link", "Paste a server link or ID", 3, "Warning")
								return
							end
							local bF = bE:match("privateServerLinkCode=([%w%-%_]+)")
							if bF and #bF >= 6 then
								local bG = _tn(bE:match("/games/(%d+)"))
									or _tn(bE:match("placeId=(%d+)"))
									or game.PlaceId
								if bh and bs then
									local ok = _pc(bh.TeleportToPrivateServer, bh, bG, bF, { bs })
									if not ok then
										_pc(bh.TeleportAsync, bh, bG, { bs })
									end
								end
								return
							end
							local bG = _tn(bE:match("/games/(%d+)")) or _tn(bE:match("placeId=(%d+)")) or game.PlaceId
							local bH = bE:match("gameInstanceId=([%w%-]+)") or bE:match("^([%w%-]+)$")
							if bH and #bH >= 8 and bh and bs then
								local ok = _pc(bh.TeleportToPlaceInstance, bh, bG, bH, bs)
								if not ok then
									bt.notify("Server", "That server's gone", 3, "Error")
								end
								return
							end
							if bh and bs then
								local bI = _pc(bh.TeleportToPrivateServer, bh, game.PlaceId, bE, { bs })
								if not bI then
									bt.notify("Server Link", "That isn't a valid server link or code", 3, "Error")
								end
							end
						end
						function bA.rejoinSameSpot()
							local bD = bt.getRoot()
							if bD and bi then
								local bE = bi:JSONEncode({
									place = game.PlaceId,
									at = bt.unixTime(),
									cf = { bD.CFrame:GetComponents() },
								})
								bt.safeWriteFile(bC, bE)
							end
							bt.notify("Server", "Rejoining this server", 3, "Info")
							if bh and bs then
								_pc(bh.TeleportToPlaceInstance, bh, game.PlaceId, game.JobId, bs)
							end
						end
						function bA.restoreSavedSpotIfPresent()
							local bD = bt.safeReadFile(bC)
							if not bD or not bi then
								return
							end
							local ok, bE = _pc(bi.JSONDecode, bi, bD)
							bt.safeDeleteFile(bC)
							if
								not ok
								or type(bE) ~= "table"
								or bE.place ~= game.PlaceId
								or type(bE.cf) ~= "table"
								or #bE.cf ~= 12
							then
								return
							end
							if bt.unixTime() - (_tn(bE.at) or 0) > 300 then
								return
							end
							local bF = bt.getRoot()
							if bF then
								local bG, cf = _pc(_CF.new, table.unpack(bE.cf))
								if bG and _tf(cf) == "CFrame" then
									bF.CFrame = cf
									bt.notify("Server", "Restored rejoin spot", 2, "Info")
								end
							end
						end
						function bA.setupQueueOnTeleport(bD)
							local bE = bt.resolveExecGlobal("queue_on_teleport")
							if type(bE) ~= "function" then
								local bF = bt.resolveExecGlobal("syn")
								if type(bF) == "table" and type(bF.queue_on_teleport) == "function" then
									bE = bF.queue_on_teleport
								end
							end
							if type(bE) == "function" and type(bD) == "string" and #bD > 0 then
								return _pc(bE, bD)
							end
							return _F
						end
						function bA.setHopTimer(bD)
							M4.HopTimer.active = bD and _T or _F
							M4.HopTimer.gen += 1
							local bE = M4.HopTimer.gen
							if not bD then
								if
									M4.Labels.HopTimerStatus
									and type(M4.Labels.HopTimerStatus.SetText) == "function"
								then
									M4.Labels.HopTimerStatus:SetText("Timer is off")
								end
								return
							end
							M4.HopTimer.startedAt = bt.now()
							_tks(function()
								while M4.HopTimer.active and M4.HopTimer.gen == bE and not S.Unloaded do
									local bF = _mx(_tn(bt.getFlag("HopTimerMinutes", 20)) or 20, 1)
									local bG = bF * 60
									local bH = bt.now() - M4.HopTimer.startedAt
									local bI = _mx(0, bG - bH)
									if
										M4.Labels.HopTimerStatus
										and type(M4.Labels.HopTimerStatus.SetText) == "function"
									then
										M4.Labels.HopTimerStatus:SetText("Next hop in " .. bt.formatDuration(bI))
									end
									if bI <= 0 then
										bA.hopExtended()
										M4.HopTimer.startedAt = bt.now()
									end
									_tkw(1)
								end
							end)
						end
					end
					do
						local bB = a9.ESPTab or a6.ESPTab
						bt.bindOnChanged("PlayerESPColor", function(bC)
							if _tf(bC) == "Color3" then
								a_.PlayerESPColor = bC
								bw.refreshColors(bC)
							end
						end)
						bt.bindOnChanged("ShowLocalESP", function(on)
							a_.ShowLocalESP = on
							if not bs then
								return
							end
							if on then
								bw.addTarget(bs)
							else
								bw.destroyEntry(bs)
							end
						end)
						bt.bindOnChanged("PlayerESPEnabled", function(on)
							a_.PlayerESPEnabled = on
							if not on then
								for _, bC in _pr(M4.EspCache) do
									bw.hideEntry(bC)
								end
							end
						end)
						bt.bindOnChanged("ESPWhitelist", function(bC)
							a_.ESPWhitelist = _ts(bC or "")
							bw.setWhitelistRaw(bC)
						end)
						bt.bindOnChanged("FullBright", function(on)
							a_.FullBright = on
							by.applyWorldLighting()
						end)
						bt.bindOnChanged("NoFog", function(on)
							a_.NoFog = on
							by.applyWorldLighting()
						end)
						bt.bindOnChanged("PotatoMode", function(on)
							a_.PotatoMode = on
							by.applyPotatoPerformance(on)
						end)
						if bB and type(bB.AddGroupbox) == "function" then
							local bC = bB:AddGroupbox("ESP Styling, Chams & World Targets", "brush")
							bt.addMissingToggle(bC, "SlimetimePlayerESP", {
								Text = "Slimetime Player ESP",
								Description = "Renders 2D/Corner/3D boxes, health, posture & weapon labels",
								Default = _T,
								Callback = function(v)
									a_.SlimetimePlayerESP = v
									if not v then
										for _, bD in _pr(M4.EspCache) do
											bw.hideEntry(bD)
										end
									end
								end,
							})
							bt.addMissingDropdown(bC, "ESPBoxStyle", {
								Text = "Box Style",
								Values = { "2D", "Corner", "3D" },
								Default = "2D",
								Callback = function(v)
									if type(v) == "string" then
										a_.ESPBoxStyle = v
									end
								end,
							})
							bt.addMissingToggle(bC, "ESPBoxEnabled", {
								Text = "Draw Boxes",
								Description = "Draw boxes around players",
								Default = _T,
								Callback = function(v)
									a_.ESPBoxEnabled = v
								end,
							})
							bt.addMissingToggle(bC, "ESPBoxGlow", {
								Text = "Box Glow",
								Default = _F,
								Callback = function(v)
									a_.ESPBoxGlow = v
								end,
							})
							bt.addMissingToggle(bC, "ESPFill", {
								Text = "Filled Boxes",
								Default = _F,
								Callback = function(v)
									a_.ESPFill = v
								end,
							})
							bt.addMissingToggle(bC, "ESPHealthBar", {
								Text = "Health Bar",
								Default = _T,
								Callback = function(v)
									a_.ESPHealthBar = v
								end,
							})
							bt.addMissingToggle(bC, "ESPArmorBar", {
								Text = "Posture / Guard Bar",
								Default = _F,
								Callback = function(v)
									a_.ESPArmorBar = v
								end,
							})
							bt.addMissingToggle(bC, "ESPName", {
								Text = "Show Names",
								Default = _T,
								Callback = function(v)
									a_.ESPName = v
								end,
							})
							bt.addMissingToggle(bC, "ESPShowDist", {
								Text = "Show Distance",
								Description = "Show how far away each player is",
								Default = _T,
								Callback = function(v)
									a_.ESPShowDist = v
								end,
							})
							bt.addMissingToggle(bC, "ESPWeapon", {
								Text = "Show Equipped Weapon",
								Default = _T,
								Callback = function(v)
									a_.ESPWeapon = v
								end,
							})
							bt.addMissingToggle(bC, "ESPTracers", {
								Text = "Tracers",
								Default = _F,
								Callback = function(v)
									a_.ESPTracers = v
								end,
							})
							bt.addMissingToggle(bC, "ESPShowWalkFlag", {
								Text = "Flag: Walking",
								Default = _F,
								Callback = function(v)
									a_.ESPShowWalkFlag = v
								end,
							})
							bt.addMissingToggle(bC, "ESPShowJumpFlag", {
								Text = "Flag: Jumping",
								Default = _F,
								Callback = function(v)
									a_.ESPShowJumpFlag = v
								end,
							})
							bt.addMissingToggle(bC, "ESPShowSwimFlag", {
								Text = "Flag: Swimming",
								Default = _F,
								Callback = function(v)
									a_.ESPShowSwimFlag = v
								end,
							})
							bt.addMissingToggle(bC, "PlayerChams", {
								Text = "Player Chams",
								Description = "Highlight players through walls",
								Default = _F,
								Callback = function(v)
									a_.PlayerChams = v
								end,
							})
							bt.addMissingColorPicker(bC, "ChamsColor", {
								Text = "Chams Fill Color",
								Default = _cr(0, 210, 255),
								Callback = function(c)
									a_.ChamsColor = c
								end,
							})
							bt.addMissingColorPicker(bC, "ChamsOutlineColor", {
								Text = "Chams Outline Color",
								Default = _cr(0, 0, 0),
								Callback = function(c)
									a_.ChamsOutlineColor = c
								end,
							})
							bt.addMissingSlider(bC, "ChamsFillT", {
								Text = "Chams Fill Transparency",
								Default = 0.65,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									a_.ChamsFillT = _tn(v) or 0.65
								end,
							})
							bt.addMissingColorPicker(bC, "BoxTopColor", {
								Text = "Box Glow Color",
								Default = _cr(0, 210, 255),
								Callback = function(c)
									a_.BoxTopColor = c
								end,
							})
							bt.addMissingSlider(bC, "GlowT1", {
								Text = "Glow Opacity",
								Default = 0.75,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									a_.GlowT1 = _tn(v) or 0.75
								end,
							})
							bt.addMissingToggle(bC, "StreamProofESP", {
								Text = "Stream-Proof ESP",
								Description = "Uses Drawing overlay only (hides Highlight & Gui instances)",
								Default = _F,
								Callback = function(v)
									a_.StreamProofESP = v
									if v then
										for _, bD in _pr(M4.EspCache) do
											if bD.Objects and bD.Objects.Highlight then
												bD.Objects.Highlight.Enabled = _F
											end
											if bD.Objects and bD.Objects.TargetHolder then
												bD.Objects.TargetHolder.Visible = _F
											end
										end
									end
								end,
							})
							bt.addMissingToggle(bC, "EspGuiLabels", {
								Text = "Custom Font Labels",
								Default = _F,
								Callback = function(v)
									a_.EspGuiLabels = v
								end,
							})
							bt.addMissingDropdown(bC, "EspFont", {
								Text = "ESP Font",
								Values = bt.FONT_NAMES,
								Default = "JetBrains Mono",
								Callback = function(v)
									if type(v) == "string" then
										a_.EspFont = v
										_tks(bw.setFont, v)
									end
								end,
							})
							bt.addMissingSlider(bC, "EspTextSize", {
								Text = "ESP Text Size",
								Default = 14,
								Min = 10,
								Max = 22,
								Decimals = 0,
								Callback = function(v)
									a_.EspTextSize = _tn(v) or 14
								end,
							})
							bt.addMissingToggle(bC, "EnhancedWorldESP", {
								Text = "Enhanced World ESP",
								Description = "Adds Chams & Drawing labels to Mobs, NPCs, Chests & Poneglyphs",
								Default = _T,
								Callback = function(v)
									a_.EnhancedWorldESP = v
									if not v then
										bx.clearAll()
									end
								end,
							})
							bt.addMissingToggle(bC, "ItemESP", {
								Text = "Item & Drop ESP",
								Default = _F,
								Callback = function(v)
									a_.ItemESP = v
								end,
							})
							bt.addMissingColorPicker(bC, "ItemESPColor", {
								Text = "Item ESP Color",
								Default = _cr(255, 155, 240),
								Callback = function(c)
									a_.ItemESPColor = c
								end,
							})
							bt.addMissingToggle(bC, "VehicleESP", {
								Text = "Boat & Ship ESP",
								Default = _F,
								Callback = function(v)
									a_.VehicleESP = v
								end,
							})
							bt.addMissingColorPicker(bC, "VehicleESPColor", {
								Text = "Boat ESP Color",
								Default = _cr(120, 235, 255),
								Callback = function(c)
									a_.VehicleESPColor = c
								end,
							})
							bt.addMissingColorPicker(bC, "MobESPColor", {
								Text = "Mob ESP Color",
								Default = _cr(255, 110, 75),
								Callback = function(c)
									a_.MobESPColor = c
								end,
							})
							bt.addMissingColorPicker(bC, "NPCESPColor", {
								Text = "NPC ESP Color",
								Default = _cr(120, 255, 160),
								Callback = function(c)
									a_.NPCESPColor = c
								end,
							})
							bt.addMissingToggle(bC, "WorldESPChams", {
								Text = "World Highlight Chams",
								Default = _T,
								Callback = function(v)
									a_.WorldESPChams = v
								end,
							})
							bt.addMissingToggle(bC, "WorldESPBoxes", {
								Text = "World 2D Boxes",
								Default = _F,
								Callback = function(v)
									a_.WorldESPBoxes = v
								end,
							})
							local bD = bB:AddGroupbox("Camera, Lighting & Performance", "camera")
							bt.addMissingToggle(bD, "NoAtmosphere", {
								Text = "No Atmosphere / PostFX",
								Description = "Clears Atmosphere, Bloom, Blur & DepthOfField",
								Default = _F,
								Callback = function(v)
									a_.NoAtmosphere = v
									by.applyNoAtmosphere(v)
								end,
							})
							bt.addMissingToggle(bD, "NoShadows", {
								Text = "Kill Shadows",
								Default = _F,
								Callback = function(v)
									a_.NoShadows = v
									by.applyWorldLighting()
								end,
							})
							bt.addMissingSlider(bD, "FullBrightValue", {
								Text = "Brightness",
								Default = 2,
								Min = 1,
								Max = 6,
								Decimals = 1,
								Callback = function(v)
									a_.FullBrightValue = _tn(v) or 2
									by.applyWorldLighting()
								end,
							})
							bt.addMissingToggle(bD, "ClockTimeLock", {
								Text = "Lock Time of Day",
								Default = _F,
								Callback = function(v)
									a_.ClockTimeLock = v
									by.applyWorldLighting()
								end,
							})
							bt.addMissingSlider(bD, "ClockTimeValue", {
								Text = "Time of Day",
								Description = "Time of day to lock",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									a_.ClockTimeValue = _tn(v) or 14
									by.applyWorldLighting()
								end,
							})
							bt.addMissingToggle(bD, "WorldAmbientEnabled", {
								Text = "Custom World Ambient",
								Default = _F,
								Callback = function(v)
									a_.WorldAmbientEnabled = v
									by.applyWorldLighting()
								end,
							})
							bt.addMissingColorPicker(bD, "WorldAmbientColor", {
								Text = "World Ambient",
								Default = _cr(165, 175, 200),
								Callback = function(c)
									a_.WorldAmbientColor = c
									by.applyWorldLighting()
								end,
							})
							bt.addMissingToggle(bD, "RemoveDecals", {
								Text = "Remove Decals & Textures",
								Default = _F,
								Callback = function(v)
									a_.RemoveDecals = v
									by.applyRemoveDecals(v)
								end,
							})
							bt.addMissingToggle(bD, "RemoveParticles", {
								Text = "Remove Particles & FX",
								Default = _F,
								Callback = function(v)
									a_.RemoveParticles = v
									by.applyRemoveParticles(v)
								end,
							})
							bt.addMissingToggle(bD, "Disable3DRender", {
								Text = "Disable 3D Rendering",
								Description = "Saves GPU while AFK farming",
								Default = _F,
								Callback = function(v)
									a_.Disable3DRender = v
									by.applyDisable3DRender(v)
								end,
							})
							bt.addMissingToggle(bD, "FpsCapEnabled", {
								Text = "Focus FPS Limiter",
								Default = _F,
								Callback = function(v)
									a_.FpsCapEnabled = v
									by.applyFocusFpsCap()
								end,
							})
							bt.addMissingSlider(bD, "ForegroundFpsCap", {
								Text = "Foreground FPS Cap (0=Uncap)",
								Default = 0,
								Min = 0,
								Max = 360,
								Decimals = 0,
								Callback = function(v)
									a_.ForegroundFpsCap = _tn(v) or 0
									by.applyFocusFpsCap()
								end,
							})
							bt.addMissingSlider(bD, "BackgroundFpsCap", {
								Text = "Background FPS Cap",
								Default = 15,
								Min = 5,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									a_.BackgroundFpsCap = _tn(v) or 15
									by.applyFocusFpsCap()
								end,
							})
							bt.addMissingToggle(bD, "Background3DRender", {
								Text = "Render 3D When Unfocused",
								Default = _T,
								Callback = function(v)
									a_.Background3DRender = v
									by.applyFocusFpsCap()
								end,
							})
							bt.addMissingToggle(bD, "ShowFpsOverlay", {
								Text = "FPS & Ping Overlay",
								Default = _F,
								Callback = function(v)
									a_.ShowFpsOverlay = v
								end,
							})
							bt.addMissingToggle(bD, "CustomFovEnabled", {
								Text = "Camera FOV Lock",
								Default = _F,
								Callback = function(v)
									a_.CustomFovEnabled = v
									by.applyCameraSettings()
								end,
							})
							bt.addMissingSlider(bD, "CustomFov", {
								Text = "Camera FOV",
								Default = 70,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									a_.CustomFov = _tn(v) or 70
									by.applyCameraSettings()
								end,
							})
							bt.addMissingToggle(bD, "InfiniteZoom", {
								Text = "Infinite Camera Zoom",
								Description = "Zoom your camera in and out as far as you want",
								Default = _F,
								Callback = function(v)
									a_.InfiniteZoom = v
									by.applyCameraSettings()
								end,
							})
							bt.addMissingToggle(bD, "ForceThirdPerson", {
								Text = "Force 3rd Person",
								Default = _F,
								Callback = function(v)
									a_.ForceThirdPerson = v
									by.applyCameraSettings()
								end,
							})
							bt.addMissingToggle(bD, "CameraZoomActive", {
								Text = "Camera Scope Zoom",
								Default = _F,
								Callback = function(v)
									a_.CameraZoomActive = v
									by.applyZoom(v)
								end,
							})
							bt.addMissingSlider(bD, "CameraZoomScale", {
								Text = "Zoom Multiplier",
								Default = 3,
								Min = 1.5,
								Max = 8,
								Decimals = 1,
								Callback = function(v)
									a_.CameraZoomScale = _tn(v) or 3
									if bt.getFlag("CameraZoomActive", _F) then
										by.applyZoom(_T)
									end
								end,
							})
							bt.addMissingToggle(bD, "Freecam", {
								Text = "Freecam",
								Description = "Detach camera (Hold RMB to look, WASD + E/Q)",
								Default = _F,
								Callback = function(v)
									a_.Freecam = v
									if not v then
										by.restoreFreecam()
									end
								end,
							})
							bt.addMissingSlider(bD, "FreecamSpeed", {
								Text = "Freecam Speed",
								Default = 65,
								Min = 10,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									a_.FreecamSpeed = _tn(v) or 65
								end,
							})
							bt.addMissingSlider(bD, "FreecamSens", {
								Text = "Freecam Sensitivity",
								Default = 0.4,
								Min = 0.1,
								Max = 2.0,
								Decimals = 2,
								Callback = function(v)
									a_.FreecamSens = _tn(v) or 0.4
								end,
							})
							bt.addMissingDropdown(bD, "SpectateTarget", {
								Text = "Spectate Player",
								Values = bt.getOtherPlayerNames(),
								Default = "-- None --",
								Callback = function(v)
									if type(v) == "string" then
										a_.SpectateTarget = v
										if bt.getFlag("SpectateEnabled", _F) then
											by.setSpectate(v)
										end
									end
								end,
							})
							bt.addMissingToggle(bD, "SpectateEnabled", {
								Text = "Spectate Active",
								Default = _F,
								Callback = function(v)
									a_.SpectateEnabled = v
									by.setSpectate(v and bt.getFlag("SpectateTarget", "") or nil)
								end,
							})
							if type(bD.AddButton) == "function" then
								bD:AddButton({
									Text = "Refresh Spectate List",
									Callback = function()
										if
											a7
											and type(a7.Options) == "table"
											and a7.Options.SpectateTarget
											and type(a7.Options.SpectateTarget.SetValues) == "function"
										then
											a7.Options.SpectateTarget:SetValues(bt.getOtherPlayerNames())
										end
									end,
								})
							end
						end
					end
					do
						local bB = a9.SafetyTab or a6.SafetyTab
						bt.bindOnChanged("AntiAFK", function(on)
							a_.AntiAFK = on
							bz.setAntiAfk(on)
						end)
						if bB and type(bB.AddGroupbox) == "function" then
							local bC = bB:AddGroupbox("Detectors, Anti-Kick & Privacy", "shield")
							bt.addMissingToggle(bC, "StaffDetector", {
								Text = "Staff / Admin Detector",
								Description = "Alerts when a moderator, admin or creator-group staff joins",
								Default = _T,
								Callback = function(v)
									a_.StaffDetector = v
									if v then
										bz.scanAllPlayers()
									end
								end,
							})
							bt.addMissingToggle(bC, "StaffKick", {
								Text = "Kick On Staff Join",
								Description = "Leaves immediately if staff is detected",
								Default = _F,
								Callback = function(v)
									a_.StaffKick = v
								end,
							})
							bt.addMissingToggle(bC, "AutoHopOnStaff", {
								Text = "Auto Hop On Staff",
								Default = _F,
								Callback = function(v)
									a_.AutoHopOnStaff = v
								end,
							})
							bt.addMissingToggle(bC, "PoliceDetector", {
								Text = "Police / Marine Detector",
								Description = "Alerts when a Marine/Police faction player is present",
								Default = _F,
								Callback = function(v)
									a_.PoliceDetector = v
									if v then
										bz.scanAllPlayers()
									end
								end,
							})
							bt.addMissingToggle(bC, "AutoHopOnPolice", {
								Text = "Auto Hop On Police",
								Default = _F,
								Callback = function(v)
									a_.AutoHopOnPolice = v
								end,
							})
							bt.addMissingToggle(bC, "LegacyDetector", {
								Text = "Legacy Player Detector",
								Default = _T,
								Callback = function(v)
									a_.LegacyDetector = v
									if v then
										bz.scanAllPlayers()
									end
								end,
							})
							bt.addMissingToggle(bC, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(v)
									a_.AntiKick = v
									bz.setAntiKick(v)
								end,
							})
							bt.addMissingToggle(bC, "AntiFling", {
								Text = "Anti Fling",
								Description = "Disables collision & angular spikes from other players",
								Default = _F,
								Callback = function(v)
									a_.AntiFling = v
								end,
							})
							bt.addMissingToggle(bC, "AutoRejoin", {
								Text = "Auto Rejoin",
								Description = "Automatically rejoin if you get kicked or disconnected",
								Default = _F,
								Callback = function(v)
									a_.AutoRejoin = v
									if v then
										bz.setupAutoRejoin()
									end
								end,
							})
							bt.addMissingToggle(bC, "SafetyChatCommands", {
								Text = "Chat Safety Commands",
								Description = "Enables /rejoin, /hop, and /retreat in local chat",
								Default = _F,
								Callback = function(v)
									a_.SafetyChatCommands = v
								end,
							})
							bt.addMissingToggle(bC, "StreamerMode", {
								Text = "Streamer Mode",
								Description = "Masks player names in ESP & HUD",
								Default = _F,
								Callback = function(v)
									a_.StreamerMode = v
									if not v then
										bu.restoreNames()
									end
								end,
							})
							bt.addMissingToggle(bC, "HideAllNames", {
								Text = "Hide All Names",
								Default = _F,
								Callback = function(v)
									a_.HideAllNames = v
									if not v then
										bu.restoreNames()
									end
								end,
							})
							bt.addMissingInput(bC, "StreamerCustomName", {
								Text = "Your Masked Name",
								Description = "Shows their new name",
								Default = "Player",
								Placeholder = "Your new username",
								Callback = function(v)
									a_.StreamerCustomName = _ts(v or "Player")
								end,
							})
							bt.addMissingToggle(bC, "StreamerHideNotifs", {
								Text = "Hide Notifications",
								Default = _F,
								Callback = function(v)
									a_.StreamerHideNotifs = v
								end,
							})
							bt.addMissingToggle(bC, "HideOtherPlayers", {
								Text = "Hide Other Players",
								Description = "Make every other player invisible on your screen",
								Default = _F,
								Callback = function(v)
									a_.HideOtherPlayers = v
									bu.stepHideOtherPlayers()
								end,
							})
							local bD = bB:AddGroupbox("Server Browser, Hop Timer & Links", "list")
							bt.addMissingToggle(bD, "AvoidRecentServers", {
								Text = "Avoid Recent Servers",
								Default = _T,
								Callback = function(v)
									a_.AvoidRecentServers = v
								end,
							})
							bt.addMissingToggle(bD, "HopTimer", {
								Text = "Auto Hop Timer",
								Description = "Hops servers when the time's up",
								Default = _F,
								Callback = function(v)
									a_.HopTimer = v
									bA.setHopTimer(v)
								end,
							})
							bt.addMissingSlider(bD, "HopTimerMinutes", {
								Text = "Hop Every (Minutes)",
								Description = "How long before it hops",
								Default = 20,
								Min = 1,
								Max = 180,
								Decimals = 0,
								Callback = function(v)
									a_.HopTimerMinutes = _tn(v) or 20
								end,
							})
							if type(bD.AddLabel) == "function" then
								M4.Labels.HopTimerStatus = bD:AddLabel("Timer is off")
							end
							bt.addMissingDropdown(bD, "ServerPick", {
								Text = "Servers",
								Description = "Other servers of this game",
								Values = { "Press Refresh" },
								Default = "Press Refresh",
								Callback = function(v)
									a_.ServerPick = _ts(v or "")
								end,
							})
							if type(bD.AddButton) == "function" then
								bD:AddButton({
									Text = "Refresh Servers",
									Description = "Lists the servers with room",
									Callback = function()
										_tks(function()
											bd("RefreshServers", bA.refreshBrowser)
										end)
									end,
								})
								bD:AddButton({
									Text = "Join Selected Server",
									Callback = function()
										bd("JoinPickedServer", bA.joinPickedServer)
									end,
								})
								bD:AddButton({
									Text = "Smart Server Hop",
									Callback = function()
										_tks(function()
											bd("SmartHop", bA.hopExtended)
										end)
									end,
								})
								bD:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Rejoins and puts you back here",
									Callback = function()
										bd("RejoinSameSpot", bA.rejoinSameSpot)
									end,
								})
							end
							if type(bD.AddLabel) == "function" then
								M4.Labels.ServerStatus = bD:AddLabel("Server browser ready")
							end
							bt.addMissingInput(bD, "ServerLink", {
								Text = "Server Link or Job ID",
								Default = "",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									a_.ServerLink = _ts(v or "")
								end,
							})
							if type(bD.AddButton) == "function" then
								bD:AddButton({
									Text = "Join Server Link / ID",
									Callback = function()
										bd("JoinServerLink", bA.joinPrivateOrLink)
									end,
								})
							end
							local bE = bB:AddGroupbox("Discord Webhook Alerts", "bell")
							bt.addMissingInput(bE, "WebhookUrl", {
								Text = "Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									a_.WebhookUrl = _ts(v or "")
								end,
							})
							bt.addMissingToggle(bE, "WebhookOnStaff", {
								Text = "Notify on Staff Join",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnStaff = v
								end,
							})
							bt.addMissingToggle(bE, "WebhookOnHop", {
								Text = "Notify on Server Hop",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnHop = v
								end,
							})
							bt.addMissingToggle(bE, "WebhookOnDisconnect", {
								Text = "Notify on Disconnect / Rejoin",
								Default = _F,
								Callback = function(v)
									a_.WebhookOnDisconnect = v
								end,
							})
							if type(bE.AddButton) == "function" then
								bE:AddButton({
									Text = "Test Webhook",
									Callback = function()
										_tks(function()
											local ok, bF = bz.sendWebhook(
												"Katalyst Test",
												"Webhook connected for Wanted: DAWN.",
												5763719
											)
											bt.notify(
												"Webhook",
												ok and "Test webhook sent" or ("Webhook failed: " .. _ts(bF)),
												3,
												ok and "Success" or "Error"
											)
										end)
									end,
								})
							end
						end
						bd("Mod04.LoadRecentServers", bA.loadRecentServers)
						bd("Mod04.RecordCurrentServer", bA.recordCurrentServer)
						bd("Mod04.RestoreSpot", bA.restoreSavedSpotIfPresent)
						bd("Mod04.SetupAutoRejoin", bz.setupAutoRejoin)
						bd("Mod04.SetupChatted", bz.setupChattedCommands)
						if bf then
							bt.trackConn(bf.PlayerAdded:Connect(function(bC)
								if S.Unloaded then
									return
								end
								if bt.getFlag("PlayerESPEnabled", _F) then
									bw.addTarget(bC)
								end
								task.defer(function()
									bd("Mod04.PlayerScan", bz.scanAllPlayers, bC)
								end)
							end))
							bt.trackConn(bf.PlayerRemoving:Connect(function(bC)
								bw.destroyEntry(bC)
								M4.StaffAlerted[bC.UserId] = nil
								M4.PoliceAlerted[bC.UserId] = nil
								M4.LegacyAlerted[bC.UserId] = nil
								M4.StreamerAliases[bC] = nil
							end))
						end
						if bl then
							bt.trackConn(bl.WindowFocused:Connect(function()
								M4.FocusCap.focused = _T
								by.applyFocusFpsCap()
							end))
							bt.trackConn(bl.WindowFocusReleased:Connect(function()
								M4.FocusCap.focused = _F
								by.applyFocusFpsCap()
							end))
							bt.trackConn(bl.InputChanged:Connect(function(bC)
								if S.Unloaded or not M4.Freecam.active then
									return
								end
								if bC.UserInputType == Enum.UserInputType.MouseWheel then
									M4.Freecam.navSpeed =
										_mc((M4.Freecam.navSpeed or 1) * (1 + bC.Position.Z * 0.15), 0.1, 8)
								end
							end))
						end
						if bs then
							bt.trackConn(bs.CharacterAdded:Connect(function()
								if S.Unloaded then
									return
								end
								_tkw(0.25)
								bd("Mod04.RestoreSpotOnSpawn", bA.restoreSavedSpotIfPresent)
								bd("Mod04.ApplyCameraOnSpawn", by.applyCameraSettings)
							end))
						end
						local bC = 0
						local bD = 0
						local bE = 0
						_tin(S.StepHooks, {
							name = "Mod04_WorldEspAndSafety",
							fn = function()
								if S.Unloaded then
									return
								end
								bd("Mod04.AntiFling", bz.stepAntiFling)
								bd("Mod04.Spectate", by.stepSpectate)
								bd("Mod04.HidePlayers", bu.stepHideOtherPlayers)
								local bF = bt.now()
								if bF - bD >= 0.75 then
									bD = bF
									bd("Mod04.WorldEspScan", bx.scanAll)
								end
								if bF - bC >= 6 then
									bC = bF
									bd("Mod04.ScanPlayers", bz.scanAllPlayers)
								end
								if bF - bE >= 1.0 then
									bE = bF
									if bu.isEnabled() then
										bd("Mod04.StreamerHud", bu.applyHudMasking)
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod04_EspCameraFreecamAndFps",
							fn = function(dt)
								if S.Unloaded then
									return
								end
								local bF = bt.getCamera()
								local bG = bt.getRoot()
								bd("Mod04.PlayerEsp", bw.step, bF, bG)
								bd("Mod04.WorldEspRender", bx.stepRender, bF, bG)
								bd("Mod04.CameraSettings", by.applyCameraSettings)
								bd("Mod04.Freecam", by.stepFreecam, dt)
								bd("Mod04.FpsMeter", by.stepFpsMeter)
							end,
						})
						_tin(S.UnloadHooks, function()
							M4.AfkState.active = _F
							M4.AfkState.gen += 1
							M4.HopTimer.active = _F
							M4.HopTimer.gen += 1
							bt.disconnectList(M4.Connections)
							bt.disconnectList(M4.EspConns)
							bt.disconnectList(M4.WorldConns)
							bt.disconnectList(M4.RemovalConns)
							bt.disconnectList(M4.RejoinConns)
							bw.clearAll()
							bx.clearAll()
							bt.removeDrawing(M4.FpsMeter.drawing)
							M4.FpsMeter.drawing = nil
							by.restoreFreecam()
							by.applyZoom(_F)
							by.applyNoAtmosphere(_F)
							by.applyPotatoPerformance(_F)
							by.applyRemoveDecals(_F)
							by.applyRemoveParticles(_F)
							by.applyDisable3DRender(_F)
							by.restoreLighting()
							by.setSpectate(nil)
							local bF = bt.getCamera()
							if bF and M4.SavedCamera.FieldOfView ~= nil then
								bF.FieldOfView = M4.SavedCamera.FieldOfView
								M4.SavedCamera.FieldOfView = nil
							end
							if bs then
								if M4.SavedCamera.MaxZoom ~= nil then
									bs.CameraMaxZoomDistance = M4.SavedCamera.MaxZoom
									M4.SavedCamera.MaxZoom = nil
								end
								if M4.SavedCamera.CameraMode ~= nil then
									bs.CameraMode = M4.SavedCamera.CameraMode
									bs.CameraMinZoomDistance = M4.SavedCamera.MinZoom or 0.5
									M4.SavedCamera.CameraMode = nil
									M4.SavedCamera.MinZoom = nil
								end
							end
							for bG, bH in _pr(M4.HiddenPlayers) do
								if bG and bG.Parent then
									_pc(function()
										bG.LocalTransparencyModifier = bH
									end)
								end
								M4.HiddenPlayers[bG] = nil
							end
							bz.setAntiKick(_F)
							if bu.isEnabled() then
								bt.setFlag("StreamerMode", _F)
								bt.setFlag("HideAllNames", _F)
								bu.restoreNames()
							end
						end)
						ba.Util = bt
						ba.Streamer = bu
						ba.EspEngine = bw
						ba.WorldEsp = bx
						ba.ClientVisuals = by
						ba.Protection = bz
						ba.Servers = bA
						ba.State = M4
						bc.hopExtended = bA.hopExtended
						bc.refreshBrowser = bA.refreshBrowser
						bc.joinPickedServer = bA.joinPickedServer
						bc.joinPrivateOrLink = bA.joinPrivateOrLink
						bc.rejoinSameSpot = bA.rejoinSameSpot
						bc.setupQueueOnTeleport = bA.setupQueueOnTeleport
						bc.setHopTimer = bA.setHopTimer
						if
							a9.MovementTab
							and a7
							and a7.Options
							and a7.Options.WDPlayerSettingsNote == nil
							and (not a7.Toggles or a7.Toggles.WDPlayerSettingsNote == nil)
							and type(a9.MovementTab.AddGroupbox) == "function"
						then
							local bF = a9.MovementTab:AddGroupbox("Player Settings", "user")
							if bF and type(bF.AddLabel) == "function" then
								bF:AddLabel("WDPlayerSettingsNote", { Text = "Movement & safety guards active" })
							end
						end
						if
							a9.SafetyTab
							and a7
							and a7.Options
							and a7.Options.WDSuggestionsExt == nil
							and (not a7.Toggles or a7.Toggles.WDSuggestionsExt == nil)
							and type(a9.SafetyTab.AddGroupbox) == "function"
						then
							local bF = a9.SafetyTab:AddGroupbox("Suggestions", "info")
							if bF and type(bF.AddInput) == "function" then
								bF:AddInput("WDSuggestionsExt", { Text = "Write a Suggestion", Default = "" })
								bF:AddInput("WDBugReportsExt", { Text = "Bug Reports", Default = "" })
								bF:AddButton({
									Text = "Report a Bug",
									Func = function()
										if a7 and a7.Notify then
											a7:Notify("Feedback", "Bug report queued locally.", 2.5)
										end
									end,
								})
								bF:AddButton({
									Text = "Copy Discord",
									Func = function()
										local fn = _rg(_G, "setclipboard")
										if type(fn) == "function" then
											_pc(fn, "github.com/everylunchroo/katalyst-archive")
										end
									end,
								})
							end
						end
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
