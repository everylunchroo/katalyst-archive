return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local q = game:GetService("Lighting")
		local A = game:GetService("UserInputService")
		local B = game:GetService("TeleportService")
		local C = game:GetService("HttpService")
		local D = game:GetService("VirtualUser")
		local E = game:GetService("VirtualInputManager")
		local F = e.LocalPlayer
		local G = CTX.ZeroUI()
		local I = "Project_Slayers_2"
		local J = {
			Krue = _cf(-425.5, 1243.5, -952.5),
			Kazu = _cf(-626, 1245, -1138),
			Kona = _cf(-791.61, 1262.57, -1130.91),
			Noote = _cf(-515.55, 1245.39, -1251.24),
			MoldySugar = _cf(-701.61, 1245.68, -982.74),
			Raze = _cf(-594, 1245.08, -1095),
			Rika = _cf(-497.04, 1249.66, -1176.81),
			Lucy = _cf(-615.5, 1261, -1177.5),
			Betty = _cf(540.5, 1121, -1023.5),
			Tom = _cf(540.5, 1121, -1023.5),
			Liv = _cf(540.5, 1121, -1023.5),
			["Yeti Berg"] = _cf(-1606, 1011, 1143),
		}
		local K = {
			"All Bosses",
			"Hoyuzo",
			"Kaiden",
			"Sabito",
			"Goki",
			"Zentaro",
			"Saneri",
			"Gyorei",
			"Shinora",
			"Tengai",
			"Sumari",
			"Enru",
			"Domae",
			"Gyutai",
			"Yahari",
			"Hand Demon",
			"Demon Mokuro",
		}
		local L = {
			"Kamado",
			"Agatsuma",
			"Hashibira",
			"Tomioka",
			"Kocho",
			"Rengoku",
			"Uzui",
			"Tokito",
			"Kanroji",
			"Shinazugawa",
			"Iguro",
			"Himejima",
		}
		local M = {
			KillAura = _F,
			KASpeed = 0.14,
			AutoM1 = _F,
			NoSlow = _F,
			NoDashCD = _F,
			AntiBlockStun = _F,
			AutoBlock = _F,
			FarmMobs = _F,
			MobFarmMode = "Above",
			MobFarmDist = 6,
			MobFarmOffX = 0,
			MobFarmOffY = 6,
			MobFarmOffZ = 0,
			FreezeMobs = _F,
			FreezeRange = 65,
			InstaKill = _F,
			IKThreshold = 0,
			BossFarm = _F,
			BossSelect = "All Bosses",
			BossWait = _F,
			AutoClaimHunts = _F,
			LootDrops = _T,
			AutoOpenChest = _T,
			SmartProgression = _F,
			AutoQuest = _F,
			AutoDeliveryQuests = _F,
			CrowQuestFarm = _F,
			AutoFinalSelection = _F,
			AutoBreathing = _F,
			BreathingPick = "Water",
			AutoDemonArt = _F,
			AutoBecomeDemon = _F,
			AutoSkillPoints = _F,
			SkillPointBuild = "Damage",
			AutoEnterOuw = _F,
			OuwFarm = _F,
			AutoOuwChest = _F,
			AutoRoguelike = _F,
			AutoPickCards = _F,
			AutoSkip = _F,
			AutoLeaveDungeon = _F,
			RestartAtFloor = 0,
			AutoYeti = _F,
			RaidChests = _F,
			AutoGourd = _F,
			GourdBuyPick = "Small Gourd",
			AutoBuyGourd = _F,
			AutoBoulder = _F,
			AutoPushups = _F,
			AutoMeditate = _F,
			AutoCupGame = _F,
			AutoGamble = _F,
			SpiderLilyFarm = _F,
			AutoHorse = _F,
			AutoFish = _F,
			AutoFishQuests = _F,
			AutoPickupFish = _F,
			FishPickupRange = 80,
			AutoBuyBait = _F,
			BaitToBuy = "Worm",
			AutoUpgradeRod = _F,
			SellFish = _F,
			AutoForge = _F,
			AutoRefine = _F,
			RefineTo = 3,
			RefineGuard = _F,
			AutoSell = _F,
			SellMaxRarity = "UnCommon",
			AutoSellCoins = _F,
			AutoEquip = _F,
			AutoEquipBy = "Balanced",
			BMNotifier = _F,
			BMAutoBuy = _F,
			DesiredClan = "Kamado",
			AutoSpin = _F,
			NoSunDmg = _F,
			AutoSoul = _F,
			SoulRange = 120,
			AutoTitleFarm = _F,
			TitleAutoEquip = _F,
			Speedhack = _F,
			SpeedhackSpeed = 38,
			Fly = _F,
			FlySpeed = 80,
			InfiniteJump = _F,
			InfiniteJumpHeight = 55,
			InfClimb = _F,
			InfHorseStamina = _F,
			NoDrown = _F,
			NoKillbricks = _F,
			Noclip = _F,
			SkyHeal = _F,
			SkyHealPct = 30,
			TPOnDeath = _F,
			DeathSpot = nil,
			RetreatSpot = nil,
			SelectedNPC = "Krue",
			MobESP = _F,
			MobESPColor = _cr(255, 95, 95),
			NPCESP = _F,
			NPCESPColor = _cr(100, 240, 140),
			ItemESP = _F,
			ItemESPColor = _cr(255, 220, 80),
			LilyESP = _F,
			LilyESPColor = _cr(195, 115, 255),
			Fullbright = _F,
			NoAtmosphere = _F,
			NoCutscenes = _F,
			PotatoMode = _F,
			InfZoom = _F,
			SafeMode = _F,
			KickNearby = _F,
			KickNearbyDist = 80,
			KickOnStaffJoin = _F,
			AntiAFK = _F,
			AutoRejoin = _F,
			WebhookURL = "",
			OrigLighting = nil,
			OrigZoom = nil,
		}
		local N = {}
		local O = {}
		local P = {}
		local Q = {}
		local R = {}
		local function T(U, fn, ...)
			local ok, V = _pc(fn, ...)
			if not ok and not O[U] then
				O[U] = _T
				warn("[KatalystHub:" .. I .. "] " .. _ts(U) .. ": " .. _ts(V))
			end
			return ok, V
		end
		local function U(V)
			local W = N[V]
			if W then
				if _tf(W) == "RBXScriptConnection" or (type(W) == "table" and type(W.Disconnect) == "function") then
					_pc(function()
						W:Disconnect()
					end)
				end
				N[V] = nil
			end
		end
		local function V()
			return F and F.Character
		end
		local function W(X)
			local c = X or V()
			return c and (c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart"))
		end
		local function X(Y)
			local c = Y or V()
			return c and c:FindFirstChildOfClass("Humanoid")
		end
		local function Y(Z)
			local aa = j:FindFirstChild(Z, _T)
			if aa and (aa:IsA("RemoteEvent") or aa:IsA("RemoteFunction")) then
				return aa
			end
			return nil
		end
		local function Z(aa, ...)
			local ab = Y(aa)
			if ab and ab:IsA("RemoteEvent") then
				T("Remote:" .. aa, ab.FireServer, ab, ...)
				return _T
			end
			return _F
		end
		local function aa(ab, ...)
			local ac = Y(ab)
			if ac and ac:IsA("RemoteFunction") then
				return T("Invoke:" .. ab, ac.InvokeServer, ac, ...)
			end
			return _F, nil
		end
		local function ab(ac, ad, fn)
			U(ac)
			M[ac] = _T
			_tks(function()
				while M[ac] and not G.Unloaded do
					T("Loop:" .. ac, fn)
					_tkw(ad)
				end
			end)
		end
		local function ac()
			if not Z("Tool_Mouse", "Down", _V3.zero) then
				T("M1Click", function()
					D:CaptureController()
					D:Button1Down(_v2(0, 0))
					_tkw(0.02)
					D:Button1Up(_v2(0, 0))
				end)
			else
				task.defer(function()
					Z("Tool_Mouse", "Up", _V3.zero)
				end)
			end
		end
		local function ad(ae, af)
			T("KeyTap", function()
				E:SendKeyEvent(_T, ae, _F, game)
				_tkw(af or 0.05)
				E:SendKeyEvent(_F, ae, _F, game)
			end)
		end
		local function ae()
			local af = {}
			local ag = V()
			for _, ah in _ip({ "Mobs", "Enemies", "Live", "PveEnemy" }) do
				local f = workspace:FindFirstChild(ah)
				if f then
					for _, m in _ip(f:GetChildren()) do
						if m:IsA("Model") and m ~= ag and not e:GetPlayerFromCharacter(m) then
							local h = X(m)
							local r = W(m)
							if h and h.Health > 0 and r then
								_tin(af, m)
							end
						end
					end
				end
			end
			if #af == 0 then
				for _, m in _ip(workspace:GetDescendants()) do
					if m:IsA("Model") and m ~= ag and not e:GetPlayerFromCharacter(m) then
						local h = m:FindFirstChildOfClass("Humanoid")
						local r = m:FindFirstChild("HumanoidRootPart")
						if h and h.Health > 0 and r then
							_tin(af, m)
						end
					end
				end
			end
			return af
		end
		local function af(ag)
			if M.MobFarmMode == "Above" then
				return _cf(ag.Position + _vn(M.MobFarmOffX, M.MobFarmDist, M.MobFarmOffZ)) * _ca(-math.pi / 2, 0, 0)
			elseif M.MobFarmMode == "Below" then
				return _cf(ag.Position + _vn(M.MobFarmOffX, -M.MobFarmDist, M.MobFarmOffZ)) * _ca(math.pi / 2, 0, 0)
			end
			return ag.CFrame * _cf(M.MobFarmOffX, M.MobFarmOffY, M.MobFarmDist)
		end
		local function ag()
			local ah = W()
			if not ah then
				return
			end
			for _, ai in _ip(workspace:GetDescendants()) do
				if ai:IsA("ProximityPrompt") and ai.Enabled then
					local p = ai.Parent
					local aj = p and (p:IsA("BasePart") and p or p:FindFirstChildWhichIsA("BasePart", _T))
					if aj and (ah.Position - aj.Position).Magnitude <= 45 then
						local ak = _slw(p.Name)
						if
							_sfi(ak, "chest", 1, _T)
							or _sfi(ak, "drop", 1, _T)
							or _sfi(ak, "loot", 1, _T)
							or _sfi(ak, "coin", 1, _T)
						then
							if type(fireproximityprompt) == "function" then
								_pc(fireproximityprompt, ai)
							end
						end
					end
				end
			end
		end
		local function ah(ai)
			for id, aj in _pr(P) do
				if _ssb(id, 1, #ai) == ai then
					_pc(function()
						if aj and aj.Destroy then
							aj:Destroy()
						end
					end)
					P[id] = nil
				end
			end
		end
		local function ai(id, aj, ak, al)
			if not aj or not aj.Parent then
				return
			end
			local hl = P[id]
			if not hl or not hl.Parent then
				hl = _iw("Highlight")
				hl.Name = "_KH_PS2_" .. id
				hl.Adornee = aj
				hl.Parent = aj
				P[id] = hl
			end
			hl.FillColor = ak
			hl.FillTransparency = 0.65
			hl.OutlineColor = _cn(1, 1, 1)
			local am = aj:IsA("BasePart") and aj or aj:FindFirstChildWhichIsA("BasePart", _T)
			if am and al then
				local an = id .. "_BB"
				local bb = P[an]
				if not bb or not bb.Parent then
					bb = _iw("BillboardGui")
					bb.Name = "_KH_PS2_BB_" .. id
					bb.AlwaysOnTop = _T
					bb.Size = _uo(180, 32)
					bb.StudsOffset = _vn(0, 3, 0)
					bb.Adornee = am
					local ao = _iw("TextLabel")
					ao.Name = "Info"
					ao.Size = _us(1, 1)
					ao.BackgroundTransparency = 1
					ao.Font = Enum.Font.GothamBold
					ao.TextSize = 13
					ao.TextStrokeTransparency = 0.35
					ao.Parent = bb
					bb.Parent = am
					P[an] = bb
				end
				local ao = bb:FindFirstChild("Info")
				if ao and ao:IsA("TextLabel") then
					ao.TextColor3 = ak
					ao.Text = al
				end
			end
		end
		local function aj()
			local ak = W()
			ah("")
			if M.MobESP then
				for al, m in _ip(ae()) do
					local r = W(m)
					local h = X(m)
					if r and h then
						local d = ak and (ak.Position - r.Position).Magnitude or 0
						ai("M_" .. _ts(al), m, M.MobESPColor, _sf("%s [%.0f HP | %.0fm]", m.Name, h.Health, d))
					end
				end
			end
			if M.NPCESP then
				local al = workspace:FindFirstChild("StationaryNpcs") or workspace:FindFirstChild("NPCs")
				if al then
					for am, n in _ip(al:GetChildren()) do
						local r = n:IsA("BasePart") and n or W(n)
						if r then
							local d = ak and (ak.Position - r.Position).Magnitude or 0
							ai("N_" .. _ts(am), n, M.NPCESPColor, _sf("%s [%.0fm]", n.Name, d))
						end
					end
				end
			end
			if M.LilyESP or M.ItemESP then
				local al = 0
				for _, am in _ip(workspace:GetDescendants()) do
					if am:IsA("BasePart") or am:IsA("Model") then
						local an = _slw(am.Name)
						if M.LilyESP and _sfi(an, "lily", 1, _T) then
							al += 1
							ai("L_" .. _ts(al), am, M.LilyESPColor, "Spider Lily")
						elseif M.ItemESP and (_sfi(an, "chest", 1, _T) or _sfi(an, "orb", 1, _T)) then
							al += 1
							ai("I_" .. _ts(al), am, M.ItemESPColor, am.Name)
						end
					end
				end
			end
		end
		local function ak()
			local al = X()
			if al then
				al.WalkSpeed = 16
				al.JumpPower = 50
			end
			local am = W()
			if am then
				local bv = am:FindFirstChild("_KH_FlyBV")
				if bv then
					bv:Destroy()
				end
				local bg = am:FindFirstChild("_KH_FlyBG")
				if bg then
					bg:Destroy()
				end
			end
			if M.OrigLighting then
				q.Brightness = M.OrigLighting.Brightness
				q.Ambient = M.OrigLighting.Ambient
				q.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
				q.FogEnd = M.OrigLighting.FogEnd
				q.GlobalShadows = _T
			end
			if F and M.OrigZoom then
				F.CameraMaxZoomDistance = M.OrigZoom
			end
			for h, an in _pr(Q) do
				if h and h.Parent then
					h.WalkSpeed = an
				end
			end
			table.clear(Q)
			for p, an in _pr(R) do
				if p and p.Parent then
					p.CanTouch = an
				end
			end
			table.clear(R)
			if l and type(l.Set3dRenderingEnabled) == "function" then
				_pc(function()
					l:Set3dRenderingEnabled(_T)
				end)
			end
		end
		local al = {}
		local am = G:CreateWindow({
			Title = "KATALYST",
			SubTitle = "PROJECT SLAYERS 2",
			ConfigFolder = "KatalystHub_" .. I,
			Width = 720,
			Height = 480,
			Keybind = Enum.KeyCode.RightControl,
		})
		am:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Kill Aura, Mob Farm, Boss Farm, Freeze/Insta-Kill Mobs",
				"Ouwigahara, Roguelike, Training (Gourd/Boulder/Pushups), Fishing",
				"Forge/Refine, Clan Spinner, No Sun Damage, NPC Teleports & ESP",
			},
		})
		local an = am:AddCategory("Combat & Farm")
		local ao = an:AddTab("Combat", "swords")
		al.CombatTab = ao
		local ap = an:AddTab("Mob & Boss Farm", "target")
		al.FarmTab = ap
		local aq = an:AddTab("Quests & Progression", "compass")
		al.QuestTab = aq
		local ar = am:AddCategory("Activities")
		local as = ar:AddTab("Ouwigahara & Dungeon", "castle")
		al.DungeonTab = as
		local at = ar:AddTab("Training & Fishing", "dumbbell")
		al.TrainingTab = at
		local au = ar:AddTab("Forge, Shop & Clan", "shopping-bag")
		al.ShopTab = au
		local av = am:AddCategory("World")
		local aw = av:AddTab("Movement", "wind")
		al.MoveTab = aw
		local ax = av:AddTab("Teleports & ESP", "map-pin")
		al.VisualsTab = ax
		local ay = am:AddCategory("Safety & Misc")
		local az = ay:AddTab("Safety & Server", "shield-alert")
		al.MiscTab = az
		do
			local aA = ao:AddGroupbox("Combat & Defense", "swords")
			local aB = aA:AddToggle("KillAura", {
				Text = "Kill Aura",
				Description = "Automatically attack everything around you nonstop",
				Default = _F,
				Callback = function(aC)
					if aC then
						ab("KillAura", M.KASpeed, function()
							local aD = W()
							if not aD then
								return
							end
							for _, m in _ip(ae()) do
								local r = W(m)
								if r and (aD.Position - r.Position).Magnitude <= 25 then
									ac()
									break
								end
							end
						end)
					else
						M.KillAura = _F
						U("KillAura")
					end
				end,
			})
			G:BindKeybind(aB, { Default = Enum.KeyCode.K, Mode = "Toggle" })
			aA:AddSlider("KASpeed", {
				Text = "Kill Aura Speed (ms)",
				Default = 140,
				Min = 50,
				Max = 500,
				Decimals = 0,
				Callback = function(v)
					M.KASpeed = (_tn(v) or 140) / 1000
				end,
			})
			aA:AddToggle("AutoM1", {
				Text = "Auto M1",
				Default = _F,
				Callback = function(aC)
					if aC then
						ab("AutoM1", 0.14, ac)
					else
						M.AutoM1 = _F
						U("AutoM1")
					end
				end,
			})
			aA:AddToggle("AutoBlock", {
				Text = "Hold Block",
				Default = _F,
				Callback = function(aC)
					M.AutoBlock = aC
					local aD = W()
					local aE = aD and aD.Position or _V3.zero
					if aC then
						Z("server_skill_controller_signaler", "Blocking", "Hold", aE)
					else
						Z("server_skill_controller_signaler", "Blocking", "UnHold", aE)
						Z("server_skill_controller_signaler", "Blocking", "Cancel", aE)
					end
				end,
			})
			aA:AddToggle("NoSlow", {
				Text = "No Slow",
				Description = "Keep moving at full speed even when stunned or slowed",
				Default = _F,
				Callback = function(aC)
					M.NoSlow = aC
					U("NoSlow")
					if aC then
						N.NoSlow = l.Heartbeat:Connect(function()
							local aD = X()
							if aD and aD.WalkSpeed < 16 then
								aD.WalkSpeed = M.Speedhack and M.SpeedhackSpeed or 16
							end
						end)
					end
				end,
			})
			aA:AddToggle("NoDashCD", {
				Text = "No Dash Cooldown",
				Default = _F,
				Callback = function(aC)
					M.NoDashCD = aC
					if F then
						F:SetAttribute("NoDashCooldown", aC)
					end
				end,
			})
			aA:AddToggle("NoSunDmg", {
				Text = "No Sun Damage",
				Description = "Removes sun damage for demons",
				Default = _F,
				Callback = function(aC)
					M.NoSunDmg = aC
					if aC then
						aa("SunDamage", _F)
					end
				end,
			})
		end
		do
			local aA = ap:AddGroupbox("Mob & Boss Farm", "target")
			aA:AddToggle("FarmMobs", {
				Text = "Farm Mobs",
				Description = "Goes to where your mobs spawn and farms them",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("FarmMobs", 0.1, function()
							local aC = W()
							if not aC then
								return
							end
							local aD, aE = nil, 2500
							for _, m in _ip(ae()) do
								local r = W(m)
								if r then
									local d = (aC.Position - r.Position).Magnitude
									if d < aE then
										aE = d
										aD = m
									end
								end
							end
							if aD then
								local aF = W(aD)
								if aF then
									aC.CFrame = af(aF)
									aC.AssemblyLinearVelocity = _V3.zero
									ac()
									if M.LootDrops then
										ag()
									end
								end
							end
						end)
					else
						M.FarmMobs = _F
						U("FarmMobs")
					end
				end,
			})
			aA:AddDropdown("MobFarmMode", {
				Text = "Farm Position",
				Values = { "Above", "Below", "Behind" },
				Default = "Above",
				Callback = function(v)
					M.MobFarmMode = v
				end,
			})
			aA:AddSlider("MobFarmDist", {
				Text = "Farm Distance",
				Default = 6,
				Min = 1,
				Max = 25,
				Decimals = 0,
				Callback = function(v)
					M.MobFarmDist = _tn(v) or 6
				end,
			})
			aA:AddToggle("FreezeMobs", {
				Text = "Freeze Mobs",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("FreezeMobs", 0.25, function()
							local aC = W()
							if not aC then
								return
							end
							for _, m in _ip(ae()) do
								local r = W(m)
								local h = X(m)
								if r and h and (aC.Position - r.Position).Magnitude <= M.FreezeRange then
									if not Q[h] then
										Q[h] = h.WalkSpeed
									end
									h.WalkSpeed = 0
									r.AssemblyLinearVelocity = _V3.zero
								end
							end
						end)
					else
						M.FreezeMobs = _F
						U("FreezeMobs")
						for h, aC in _pr(Q) do
							if h and h.Parent then
								h.WalkSpeed = aC
							end
						end
						table.clear(Q)
					end
				end,
			})
			aA:AddToggle("InstaKill", {
				Text = "Insta Kill",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("InstaKill", 0.2, function()
							local aC = W()
							if not aC then
								return
							end
							for _, m in _ip(ae()) do
								local r = W(m)
								local h = X(m)
								if r and h and (aC.Position - r.Position).Magnitude <= 65 then
									if M.IKThreshold == 0 or h.Health <= M.IKThreshold then
										h.Health = 0
									end
								end
							end
						end)
					else
						M.InstaKill = _F
						U("InstaKill")
					end
				end,
			})
			aA:AddDropdown("BossSelect", {
				Text = "Target Bosses",
				Values = K,
				Default = "All Bosses",
				Callback = function(v)
					M.BossSelect = v
				end,
			})
			aA:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Description = "Goes to every boss that's up, farms it and grabs the drops",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("BossFarm", 0.12, function()
							local aC = W()
							if not aC then
								return
							end
							for _, m in _ip(ae()) do
								local aD = (M.BossSelect == "All Bosses")
									or _sfi(_slw(m.Name), _slw(M.BossSelect), 1, _T)
								local aE = m:GetAttribute("BossTag")
									or _sfi(m.Name, "Trainee", 1, _T)
									or _sfi(m.Name, "Demon", 1, _T)
									or aD
								if aD and aE then
									local r = W(m)
									if r then
										aC.CFrame = af(r)
										aC.AssemblyLinearVelocity = _V3.zero
										ac()
										if M.LootDrops then
											ag()
										end
										return
									end
								end
							end
						end)
					else
						M.BossFarm = _F
						U("BossFarm")
					end
				end,
			})
			aA:AddToggle("AutoClaimHunts", {
				Text = "Auto Claim Boss Hunts",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoClaimHunts", 3.0, function()
							Z("BossHuntsRequest", "Claim")
						end)
					else
						M.AutoClaimHunts = _F
						U("AutoClaimHunts")
					end
				end,
			})
		end
		do
			local aA = aq:AddGroupbox("Quests & Skill Points", "compass")
			aA:AddToggle("SmartProgression", {
				Text = "Smart Progression (Lv 1+)",
				Description = "Takes quests, boss hunts, and breathing/demon progression automatically",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("SmartProgression", 1.5, function()
							Z("AddQuest")
							ag()
						end)
					else
						M.SmartProgression = _F
						U("SmartProgression")
					end
				end,
			})
			aA:AddToggle("AutoQuest", {
				Text = "Auto Quest",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoQuest", 2.0, function()
							Z("AddQuest")
						end)
					else
						M.AutoQuest = _F
						U("AutoQuest")
					end
				end,
			})
			aA:AddToggle("AutoSkillPoints", {
				Text = "Auto Skill Points",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoSkillPoints", 2.0, function()
							Z("SetStat", M.SkillPointBuild, 1)
						end)
					else
						M.AutoSkillPoints = _F
						U("AutoSkillPoints")
					end
				end,
			})
			aA:AddDropdown("SkillPointBuild", {
				Text = "Stat Priority",
				Values = { "Damage", "Health", "Stamina", "Weapon", "DemonArt" },
				Default = "Damage",
				Callback = function(v)
					M.SkillPointBuild = v
				end,
			})
			aA:AddButton({
				Text = "Abandon Current Quest",
				Func = function()
					Z("RemoveQuest")
				end,
			})
		end
		do
			local aA = as:AddGroupbox("Ouwigahara & Roguelike", "castle")
			aA:AddToggle("OuwFarm", {
				Text = "Auto Ouwigahara Farm",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("OuwFarm", 0.25, function()
							local aC = W()
							if not aC then
								return
							end
							for _, m in _ip(ae()) do
								local r = W(m)
								if r then
									aC.CFrame = af(r)
									aC.AssemblyLinearVelocity = _V3.zero
									ac()
									break
								end
							end
							if M.AutoOuwChest then
								ag()
							end
						end)
					else
						M.OuwFarm = _F
						U("OuwFarm")
					end
				end,
			})
			aA:AddToggle("AutoOuwChest", {
				Text = "Auto Open Ouwigahara Chests",
				Default = _T,
				Callback = function(v)
					M.AutoOuwChest = v
				end,
			})
			aA:AddToggle("AutoEnterOuw", {
				Text = "Auto Enter Ouwigahara",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoEnterOuw", 2.5, function()
							Z("OuwigaharaRequest", "Enter")
						end)
					else
						M.AutoEnterOuw = _F
						U("AutoEnterOuw")
					end
				end,
			})
			aA:AddToggle("AutoSkip", {
				Text = "Auto Skip Wave",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoSkip", 1.5, function()
							Z("OuwigaharaRequest", "SkipWave")
						end)
					else
						M.AutoSkip = _F
						U("AutoSkip")
					end
				end,
			})
			aA:AddToggle("AutoYeti", {
				Text = "Auto Yeti Farm",
				Description = "Auto Farms Sealed Chests and the Yeti",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoYeti", 0.5, function()
							local aC = W()
							if aC then
								aC.CFrame = J["Yeti Berg"]
								ag()
							end
						end)
					else
						M.AutoYeti = _F
						U("AutoYeti")
					end
				end,
			})
		end
		do
			local aA = at:AddGroupbox("Training & Fishing", "dumbbell")
			aA:AddToggle("AutoGourd", {
				Text = "Auto Use Gourd",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoGourd", 0.6, function()
							local aC = V()
							local aD = X(aC)
							if aC and aD and F and F.Backpack then
								for _, aE in _ip(F.Backpack:GetChildren()) do
									if aE:IsA("Tool") and _sfi(_slw(aE.Name), "gourd", 1, _T) then
										aD:EquipTool(aE)
										_tkw(0.1)
										aE:Activate()
										break
									end
								end
							end
						end)
					else
						M.AutoGourd = _F
						U("AutoGourd")
					end
				end,
			})
			aA:AddDropdown("GourdBuyPick", {
				Text = "Gourd To Buy",
				Values = { "Small Gourd", "Medium Gourd", "Large Gourd" },
				Default = "Small Gourd",
				Callback = function(v)
					M.GourdBuyPick = v
				end,
			})
			aA:AddButton({
				Text = "Buy Selected Gourd",
				Func = function()
					Z("PurchaseFromShop", M.GourdBuyPick, 1)
				end,
			})
			aA:AddToggle("AutoBoulder", {
				Text = "Auto Boulder Push",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoBoulder", 0.5, function()
							local aC = workspace:FindFirstChild("Training")
							local bp = aC and aC:FindFirstChild("Boulder Push")
							local aD = bp and bp:FindFirstChild("Boulder")
							local aE = aD and aD:FindFirstChildOfClass("ProximityPrompt")
							if aE and type(fireproximityprompt) == "function" then
								_pc(fireproximityprompt, aE)
							end
						end)
					else
						M.AutoBoulder = _F
						U("AutoBoulder")
					end
				end,
			})
			aA:AddToggle("AutoPushups", {
				Text = "Auto Pushups",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoPushups", 0.4, function()
							ad(Enum.KeyCode.Space, 0.05)
						end)
					else
						M.AutoPushups = _F
						U("AutoPushups")
						Z("training_signaler", "Stop", _T)
					end
				end,
			})
			aA:AddToggle("AutoFish", {
				Text = "Auto Fish",
				Description = "Casts, reels and picks up catches",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoFish", 0.7, function()
							ac()
							if M.AutoPickupFish then
								ag()
							end
						end)
					else
						M.AutoFish = _F
						U("AutoFish")
					end
				end,
			})
			aA:AddToggle("AutoPickupFish", {
				Text = "Auto Pickup Fish",
				Default = _T,
				Callback = function(v)
					M.AutoPickupFish = v
				end,
			})
			aA:AddToggle("SpiderLilyFarm", {
				Text = "Spider Lily Farm",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("SpiderLilyFarm", 0.8, function()
							local aC = W()
							if not aC then
								return
							end
							for _, aD in _ip(workspace:GetDescendants()) do
								if _sfi(_slw(aD.Name), "lily", 1, _T) then
									local aE = aD:IsA("BasePart") and aD or aD:FindFirstChildWhichIsA("BasePart", _T)
									local aF = aD:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if aE then
										aC.CFrame = aE.CFrame * _cf(0, 2, 0)
										if aF and type(fireproximityprompt) == "function" then
											_pc(fireproximityprompt, aF)
										end
										break
									end
								end
							end
						end)
					else
						M.SpiderLilyFarm = _F
						U("SpiderLilyFarm")
					end
				end,
			})
		end
		do
			local aA = au:AddGroupbox("Forge, Shop & Clan", "shopping-bag")
			aA:AddDropdown("DesiredClan", {
				Text = "Desired Clan",
				Values = L,
				Default = "Kamado",
				Callback = function(v)
					M.DesiredClan = v
				end,
			})
			aA:AddButton({
				Text = "Spin Clan Once",
				Func = function()
					aa("ClanSpin")
					Z("ClanSpinComplete")
				end,
			})
			aA:AddToggle("AutoSpin", {
				Text = "Auto Spin Clan",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoSpin", 0.8, function()
							local aC = F and F:GetAttribute("Clan")
							if aC == M.DesiredClan then
								M.AutoSpin = _F
								U("AutoSpin")
								G:Notify({ Title = "Clan Spinner", Description = "Rolled " .. _ts(aC), Time = 4 })
								return
							end
							aa("ClanSpin")
							Z("ClanSpinComplete")
						end)
					else
						M.AutoSpin = _F
						U("AutoSpin")
					end
				end,
			})
			aA:AddToggle("AutoRefine", {
				Text = "Auto Refine",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("AutoRefine", 1.2, function()
							Z("RefinementRequest", M.RefineTo, M.RefineGuard)
						end)
					else
						M.AutoRefine = _F
						U("AutoRefine")
					end
				end,
			})
			aA:AddSlider("RefineTo", {
				Text = "Refine Up To",
				Default = 3,
				Min = 1,
				Max = 5,
				Decimals = 0,
				Callback = function(v)
					M.RefineTo = _tn(v) or 3
				end,
			})
			aA:AddButton({
				Text = "Unlock All Shrines",
				Func = function()
					for i = 1, 12 do
						Z("UnlockShrine", i)
					end
					G:Notify({ Title = "Shrines", Description = "Requested unlock for all shrines", Time = 3 })
				end,
			})
		end
		do
			local aA = aw:AddGroupbox("Movement & Survival", "wind")
			aA:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aB)
					M.Speedhack = aB
					U("Speedhack")
					if aB then
						N.Speedhack = l.Heartbeat:Connect(function()
							local aC = X()
							if aC then
								aC.WalkSpeed = M.SpeedhackSpeed
							end
						end)
					else
						local aC = X()
						if aC then
							aC.WalkSpeed = 16
						end
					end
				end,
			})
			aA:AddSlider("SpeedhackSpeed", {
				Text = "Move Speed",
				Default = 38,
				Min = 16,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					M.SpeedhackSpeed = _tn(v) or 38
				end,
			})
			local aB = aA:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aC)
					M.Fly = aC
					U("Fly")
					local aD = W()
					if not aC then
						if aD then
							local bv = aD:FindFirstChild("_KH_FlyBV")
							if bv then
								bv:Destroy()
							end
							local bg = aD:FindFirstChild("_KH_FlyBG")
							if bg then
								bg:Destroy()
							end
						end
						return
					end
					N.Fly = l.RenderStepped:Connect(function()
						local r = W()
						local aE = workspace.CurrentCamera
						if not r or not aE then
							return
						end
						local bv = r:FindFirstChild("_KH_FlyBV") or _iw("BodyVelocity")
						bv.Name = "_KH_FlyBV"
						bv.MaxForce = _vn(1e5, 1e5, 1e5)
						bv.Parent = r
						local bg = r:FindFirstChild("_KH_FlyBG") or _iw("BodyGyro")
						bg.Name = "_KH_FlyBG"
						bg.MaxTorque = _vn(1e5, 1e5, 1e5)
						bg.P = 9000
						bg.CFrame = aE.CFrame
						bg.Parent = r
						local aF = _V3.zero
						if A:IsKeyDown(Enum.KeyCode.W) then
							aF += aE.CFrame.LookVector
						end
						if A:IsKeyDown(Enum.KeyCode.S) then
							aF -= aE.CFrame.LookVector
						end
						if A:IsKeyDown(Enum.KeyCode.D) then
							aF += aE.CFrame.RightVector
						end
						if A:IsKeyDown(Enum.KeyCode.A) then
							aF -= aE.CFrame.RightVector
						end
						if A:IsKeyDown(Enum.KeyCode.Space) then
							aF += _V3.yAxis
						end
						if A:IsKeyDown(Enum.KeyCode.LeftControl) then
							aF -= _V3.yAxis
						end
						bv.Velocity = aF.Magnitude > 0 and aF.Unit * M.FlySpeed or _V3.zero
					end)
				end,
			})
			G:BindKeybind(aB, { Default = Enum.KeyCode.F2, Mode = "Toggle" })
			aA:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 80,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					M.FlySpeed = _tn(v) or 80
				end,
			})
			aA:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aC)
					M.InfiniteJump = aC
					U("InfiniteJump")
					if aC then
						N.InfiniteJump = A.JumpRequest:Connect(function()
							local r = W()
							if r then
								r.AssemblyLinearVelocity =
									_vn(r.AssemblyLinearVelocity.X, M.InfiniteJumpHeight, r.AssemblyLinearVelocity.Z)
							end
						end)
					end
				end,
			})
			aA:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aC)
					M.Noclip = aC
					U("Noclip")
					if aC then
						N.Noclip = l.Stepped:Connect(function()
							local aD = V()
							if aD then
								for _, p in _ip(aD:GetDescendants()) do
									if p:IsA("BasePart") then
										p.CanCollide = _F
									end
								end
							end
						end)
					end
				end,
			})
			aA:AddToggle("NoKillbricks", {
				Text = "No Killbricks",
				Default = _F,
				Callback = function(aC)
					M.NoKillbricks = aC
					if aC then
						for _, p in _ip(workspace:GetDescendants()) do
							if p:IsA("BasePart") and _sfi(_slw(p.Name), "kill", 1, _T) then
								R[p] = p.CanTouch
								p.CanTouch = _F
							end
						end
					else
						for p, aD in _pr(R) do
							if p and p.Parent then
								p.CanTouch = aD
							end
						end
						table.clear(R)
					end
				end,
			})
			aA:AddToggle("SkyHeal", {
				Text = "Sky Heal",
				Description = "Floats you up when HP is low",
				Default = _F,
				Callback = function(aC)
					if aC then
						ab("SkyHeal", 0.25, function()
							local aD = X()
							local aE = W()
							if aD and aE and aD.MaxHealth > 0 and (aD.Health / aD.MaxHealth) * 100 <= M.SkyHealPct then
								aE.CFrame = aE.CFrame + _vn(0, 65, 0)
								aE.AssemblyLinearVelocity = _V3.zero
							end
						end)
					else
						M.SkyHeal = _F
						U("SkyHeal")
					end
				end,
			})
			aA:AddSlider("SkyHealPct", {
				Text = "Sky Heal At HP %",
				Default = 30,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					M.SkyHealPct = _tn(v) or 30
				end,
			})
		end
		do
			local aA = ax:AddGroupbox("NPC Teleports & ESP", "map-pin")
			local aB = {}
			for k in _pr(J) do
				_tin(aB, k)
			end
			table.sort(aB)
			aA:AddDropdown("NPCTPSelect", {
				Text = "Which NPC",
				Values = aB,
				Default = aB[1],
				Callback = function(v)
					M.SelectedNPC = v
				end,
			})
			aA:AddButton({
				Text = "Teleport to NPC",
				Func = function()
					local cf = J[M.SelectedNPC]
					local aC = W()
					if cf and aC then
						aC.CFrame = cf * _cf(0, 0, 4)
						aC.AssemblyLinearVelocity = _V3.zero
					end
				end,
			})
			aA:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(v)
					M.MobESP = v
					if v or M.NPCESP or M.LilyESP or M.ItemESP then
						ab("ESPLoop", 0.8, aj)
					else
						M.ESPLoop = _F
						U("ESPLoop")
						ah("")
					end
				end,
			})
			aA:AddToggle("NPCESP", {
				Text = "NPC ESP",
				Default = _F,
				Callback = function(v)
					M.NPCESP = v
					if v or M.MobESP or M.LilyESP or M.ItemESP then
						ab("ESPLoop", 0.8, aj)
					else
						M.ESPLoop = _F
						U("ESPLoop")
						ah("")
					end
				end,
			})
			aA:AddToggle("LilyESP", {
				Text = "Spider Lily ESP",
				Default = _F,
				Callback = function(v)
					M.LilyESP = v
					if v or M.MobESP or M.NPCESP or M.ItemESP then
						ab("ESPLoop", 0.8, aj)
					else
						M.ESPLoop = _F
						U("ESPLoop")
						ah("")
					end
				end,
			})
			aA:AddToggle("ItemESP", {
				Text = "Item & Chest ESP",
				Default = _F,
				Callback = function(v)
					M.ItemESP = v
					if v or M.MobESP or M.NPCESP or M.LilyESP then
						ab("ESPLoop", 0.8, aj)
					else
						M.ESPLoop = _F
						U("ESPLoop")
						ah("")
					end
				end,
			})
			aA:AddToggle("Fullbright", {
				Text = "Fullbright",
				Default = _F,
				Callback = function(aC)
					M.Fullbright = aC
					if aC then
						if not M.OrigLighting then
							M.OrigLighting = {
								Brightness = q.Brightness,
								Ambient = q.Ambient,
								OutdoorAmbient = q.OutdoorAmbient,
								FogEnd = q.FogEnd,
							}
						end
						q.Brightness = 2.5
						q.Ambient = _cr(220, 220, 220)
						q.OutdoorAmbient = _cr(220, 220, 220)
						q.FogEnd = 100000
					elseif M.OrigLighting then
						q.Brightness = M.OrigLighting.Brightness
						q.Ambient = M.OrigLighting.Ambient
						q.OutdoorAmbient = M.OrigLighting.OutdoorAmbient
						q.FogEnd = M.OrigLighting.FogEnd
					end
				end,
			})
			aA:AddToggle("InfZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aC)
					M.InfZoom = aC
					if F then
						if aC then
							if not M.OrigZoom then
								M.OrigZoom = F.CameraMaxZoomDistance
							end
							F.CameraMaxZoomDistance = 100000
						elseif M.OrigZoom then
							F.CameraMaxZoomDistance = M.OrigZoom
						end
					end
				end,
			})
		end
		do
			local aA = az:AddGroupbox("Safety & Server", "shield-alert")
			aA:AddToggle("KickNearby", {
				Text = "Kick Nearby",
				Description = "Leaves the server when a player gets too close",
				Default = _F,
				Callback = function(aB)
					if aB then
						ab("KickNearby", 0.5, function()
							local aC = W()
							if not aC then
								return
							end
							for _, aD in _ip(e:GetPlayers()) do
								if aD ~= F and aD.Character then
									local r = W(aD.Character)
									if r and (aC.Position - r.Position).Magnitude <= M.KickNearbyDist then
										F:Kick("KatalystHub Safe Mode: " .. aD.Name .. " came nearby")
										return
									end
								end
							end
						end)
					else
						M.KickNearby = _F
						U("KickNearby")
					end
				end,
			})
			aA:AddSlider("KickNearbyDist", {
				Text = "Kick Range",
				Default = 80,
				Min = 15,
				Max = 400,
				Decimals = 0,
				Callback = function(v)
					M.KickNearbyDist = _tn(v) or 80
				end,
			})
			aA:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aB)
					M.AntiAFK = aB
					U("AntiAFK")
					if aB and F and F.Idled then
						N.AntiAFK = F.Idled:Connect(function()
							T("AntiAFK", function()
								D:CaptureController()
								D:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aA:AddButton({
				Text = "Rejoin Server",
				Func = function()
					T("Rejoin", function()
						B:TeleportToPlaceInstance(game.PlaceId, game.JobId, F)
					end)
				end,
			})
			aA:AddButton({
				Text = "Server Hop",
				Func = function()
					T("ServerHop", function()
						local aB = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100",
							game.PlaceId
						)
						local ok, aC = _pc(game.HttpGet, game, aB)
						if ok and type(aC) == "string" then
							local aD = C:JSONDecode(aC)
							for _, aE in _ip((type(aD) == "table" and aD.data) or {}) do
								if aE.id ~= game.JobId and (aE.playing or 0) < (aE.maxPlayers or 100) then
									B:TeleportToPlaceInstance(game.PlaceId, aE.id, F)
									return
								end
							end
						end
						G:Notify({ Title = "Server Hop", Description = "No available servers found", Time = 3 })
					end)
				end,
			})
		end
		G:OnUnload(function()
			for k in _pr(M) do
				if type(M[k]) == "boolean" then
					M[k] = _F
				end
			end
			for aA in _pr(N) do
				U(aA)
			end
			ah("")
			ak()
		end)
		local S =
			{ Unloaded = _F, Connections = N, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = M }
		local function aA(aB, aC)
			if type(M) == "table" and M[aB] ~= nil then
				return M[aB]
			end
			local aD = G and G.Flags or {}
			if aD[aB] ~= nil then
				return aD[aB]
			end
			local aE = G and G.Options and G.Options[aB]
			if type(aE) == "table" and aE.Value ~= nil then
				return aE.Value
			end
			return aC
		end
		local aB = {
			CLEAN_SLUG = I,
			Library = G,
			Window = am,
			Tabs = al,
			S = S,
			safeCall = T,
			getFlag = aA,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			Lighting = q,
			UserInputService = A,
			TeleportService = B,
			HttpService = C,
			VirtualUser = D,
			VirtualInputManager = E,
			LocalPlayer = F,
			NPC_POSITIONS = J,
			BOSS_LIST = K,
			CLAN_LIST = L,
			State = M,
			Connections = N,
			WarnedTags = O,
			ESPObjects = P,
			FrozenMobs = Q,
			DisabledKillBricks = R,
			clearConnection = U,
			getCharacter = V,
			getRoot = W,
			getHumanoid = X,
			findRemote = Y,
			fireRemote = Z,
			invokeRemote = aa,
			startWorkerLoop = ab,
			fireAttack = ac,
			sendKeyTap = ad,
			getMobModels = ae,
			computeFarmCFrame = af,
			collectNearbyDrops = ag,
			clearESPPrefix = ah,
			addESPTag = ai,
			refreshWorldESP = aj,
			restoreState = ak,
			CombatCategory = an,
			CombatTab = ao,
			FarmTab = ap,
			QuestTab = aq,
			ActivitiesCategory = ar,
			DungeonTab = as,
			TrainingTab = at,
			ShopTab = au,
			WorldCategory = av,
			MoveTab = aw,
			VisualsTab = ax,
			MiscCategory = ay,
			MiscTab = az,
		}
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or {}
					local aI = aD.Connections or {}
					local aJ = aD.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local aK = aD.getFlag or function(aL, aM)
						if aH[aL] ~= nil then
							return aH[aL]
						end
						return aM
					end
					local aL = aD.clearConnection
						or function(aM)
							local aN = aI[aM]
							if aN then
								if
									_tf(aN) == "RBXScriptConnection"
									or (type(aN) == "table" and type(aN.Disconnect) == "function")
								then
									_pc(aN.Disconnect, aN)
								end
								aI[aM] = nil
							end
						end
					local aM = aD.Players
					local aN = aD.ReplicatedStorage
					local aO = aD.RunService
					local aP = aD.Lighting
					local aQ = aD.UserInputService
					local aR = aD.TeleportService
					local aS = aD.HttpService
					local aT = aD.VirtualUser
					local aU = aD.VirtualInputManager
					local aV = aD.LocalPlayer
					local aW = aD.NPC_POSITIONS or {}
					local aX = aD.BOSS_LIST or {}
					local aY = aD.CLAN_LIST or {}
					local aZ = aD.CLEAN_SLUG or "Project_Slayers_2"
					local a0 = aG.CombatTab or aD.CombatTab
					local a1 = aG.FarmTab or aD.FarmTab
					local a2 = aG.QuestTab or aD.QuestTab
					local a3 = aG.DungeonTab or aD.DungeonTab
					local a4 = aG.TrainingTab or aD.TrainingTab
					local a5 = aG.ShopTab or aD.ShopTab
					local a6 = aG.MoveTab or aD.MoveTab
					local a7 = aG.VisualsTab or aD.VisualsTab
					local a8 = aG.MiscTab or aD.MiscTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					local a9 = aD.RemotesExt or {}
					local a_ = aD.HooksExt or {}
					local ba = aD.Travel or {}
					local bc = aD.CAM or {}
					local bd = aD.Server or {}
					local be = aD.Webhook or {}
					local bf = aD.Framework or {}
					aD.RemotesExt = a9
					aD.HooksExt = a_
					aD.Hooks = aD.Hooks or a_
					aD.Travel = ba
					aD.CAM = bc
					aD.Server = bd
					aD.Webhook = be
					aD.Framework = bf
					local bi = {}
					a_.ExecBridge = bi
					do
						local bj = type(aD.Exec) == "table" and aD.Exec or nil
						local bk = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bl = nil
						if type(bk) == "function" then
							local bm, bn = _pc(bk)
							if bm and type(bn) == "table" then
								bl = bn
							end
						end
						local function bm(bn)
							if bj and bj[bn] ~= nil then
								return bj[bn]
							end
							if type(bl) == "table" then
								local gv = _rg(bl, bn)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bn)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bi.resolveExec = bm
						bi.gEnv = bl
						bi.hookmetamethod = bm("hookmetamethod")
						bi.hookfunction = bm("hookfunction") or bm("replaceclosure")
						bi.getgc = bm("getgc")
						bi.filtergc = bm("filtergc")
						bi.getconnections = bm("getconnections")
						bi.newcclosure = bm("newcclosure") or function(fn)
							return fn
						end
						bi.checkcaller = bm("checkcaller") or function()
							return _F
						end
						bi.islclosure = bm("islclosure") or function()
							return _T
						end
						bi.iscclosure = bm("iscclosure") or function()
							return _F
						end
						bi.getnamecallmethod = bm("getnamecallmethod")
						bi.getrawmetatable = bm("getrawmetatable")
						bi.setreadonly = bm("setreadonly")
						bi.getnilinstances = bm("getnilinstances")
						bi.fireproximityprompt = bm("fireproximityprompt")
						bi.firetouchinterest = bm("firetouchinterest")
						bi.fireclickdetector = bm("fireclickdetector")
						bi.firesignal = bm("firesignal")
						bi.replicatesignal = bm("replicatesignal")
						bi.getthreadidentity = bm("getthreadidentity") or bm("getidentity")
						bi.setthreadidentity = bm("setthreadidentity")
							or bm("set_thread_identity")
							or bm("setthreadcontext")
						bi.getcallingscript = bm("getcallingscript")
						bi.cloneref = bm("cloneref") or bm("clonereference") or function(bn)
							return bn
						end
						bi.getrenv = bm("getrenv")
						bi.getsenv = bm("getsenv")
						bi.isfile = bm("isfile")
						bi.readfile = bm("readfile")
						bi.writefile = bm("writefile")
						bi.delfile = bm("delfile")
						bi.makefolder = bm("makefolder")
						bi.isfolder = bm("isfolder")
						bi.queue_on_teleport = bm("queue_on_teleport") or bm("queueonteleport")
						bi.setclipboard = bm("setclipboard") or bm("toclipboard")
						bi.Drawing = bm("Drawing")
						local bn = bm("syn")
						local bo = bm("http")
						local bq = bm("fluxus")
						bi.request = bm("request")
							or (type(bn) == "table" and bn.request)
							or (type(bo) == "table" and bo.request)
							or bm("http_request")
							or (type(bq) == "table" and bq.request)
						if
							type(bn) == "table"
							and type(bn.queue_on_teleport) == "function"
							and not bi.queue_on_teleport
						then
							bi.queue_on_teleport = bn.queue_on_teleport
						end
						bi.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or bm("getinfo")
						bi.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or bm("getconstants")
						bi.getupvalues = (
							type(debug) == "table"
							and type(debug.getupvalues) == "function"
							and debug.getupvalues
						) or bm("getupvalues")
						function bi.clonerefSafe(bs)
							if _tf(bs) ~= "Instance" then
								return bs
							end
							local ok, bt = _pc(bi.cloneref, bs)
							if ok and _tf(bt) == "Instance" then
								return bt
							end
							return bs
						end
						function bi.getServiceSafe(bs)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bt = _pc(game.GetService, game, bs)
							if ok and bt ~= nil then
								return bi.clonerefSafe(bt)
							end
							return nil
						end
						function bi.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function bi.notify(bs, bt, bu, bw)
							if aE and type(aE.Notify) == "function" then
								_pc(
									aE.Notify,
									aE,
									{ Title = _ts(bs or "Katalyst"), Description = _ts(bt or ""), Time = _tn(bu) or 3, Type = bw }
								)
							end
						end
						function bi.isControlMissing(bs)
							if not aE then
								return _F
							end
							local bt = aE.Options
							local bu = aE.Toggles
							return (not bt or bt[bs] == nil) and (not bu or bu[bs] == nil)
						end
						function bi.safeSetOption(bs, bt)
							if not aE then
								return _F
							end
							local bu = aE.Options and aE.Options[bs]
							if type(bu) == "table" and type(bu.SetValue) == "function" then
								_pc(bu.SetValue, bu, bt)
								return _T
							end
							local bw = aE.Toggles and aE.Toggles[bs]
							if type(bw) == "table" and type(bw.SetValue) == "function" then
								_pc(bw.SetValue, bw, bt)
								return _T
							end
							return _F
						end
						function bi.readJsonFile(bs, bt)
							if not bi.isfile or not bi.readfile or not aS then
								return bt
							end
							local bu, bw = _pc(bi.isfile, bs)
							if not bu or not bw then
								return bt
							end
							local bx, by = _pc(bi.readfile, bs)
							if not bx or type(by) ~= "string" or by == "" then
								return bt
							end
							local bz, bA = _pc(aS.JSONDecode, aS, by)
							if bz and type(bA) == "table" then
								return bA
							end
							return bt
						end
						function bi.writeJsonFile(bs, bt)
							if not bi.writefile or not aS then
								return _F
							end
							if bi.isfolder and bi.makefolder then
								local bu = _smt(bs, "^(.*)/[^/]+$")
								if bu and bu ~= "" then
									local bw = string.split(bu, "/")
									local bx = ""
									for _, by in _ip(bw) do
										bx = bx == "" and by or (bx .. "/" .. by)
										local bz, bA = _pc(bi.isfolder, bx)
										if bz and not bA then
											_pc(bi.makefolder, bx)
										end
									end
								end
							end
							local bu, bw = _pc(aS.JSONEncode, aS, bt)
							if not bu or type(bw) ~= "string" then
								return _F
							end
							local bx = _pc(bi.writefile, bs, bw)
							return bx == _T
						end
					end
					local bj = S.Hooks
					bj.Originals = bj.Originals or {}
					bj.Installed = bj.Installed or {}
					bj.DisabledConnections = bj.DisabledConnections or {}
					bj.DisabledKillBricks = bj.DisabledKillBricks or aD.DisabledKillBricks or {}
					bj.BypassLogs = bj.BypassLogs or {}
					bj.ClimbTables = bj.ClimbTables or {}
					bj.HorseStaminaCache = bj.HorseStaminaCache or {}
					bj.DashConns = bj.DashConns or {}
					bj.AnimTracksStopped = bj.AnimTracksStopped or 0
					bj.BlockedKicks = bj.BlockedKicks or 0
					bj.BlockedSunCalls = bj.BlockedSunCalls or 0
					bj.BlockedDrownCalls = bj.BlockedDrownCalls or 0
					bj.ToolMouseBlocked = bj.ToolMouseBlocked == _T
					bj.SunHooked = bj.SunHooked == _T
					bj.MinigameHooked = bj.MinigameHooked == _T
					bj.NamecallHooked = bj.NamecallHooked == _T
					bj.SmartBoneCleaned = bj.SmartBoneCleaned == _T
					bj.SkyHealing = bj.SkyHealing == _T
					bj.SkyHealAutoCount = bj.SkyHealAutoCount or 0
					bj.InDungeon = bj.InDungeon == _T
					local function bk(bl)
						_tin(bj.BypassLogs, _sf("[%.2f] %s", bi.now(), _ts(bl)))
						if #bj.BypassLogs > 250 then
							_trm(bj.BypassLogs, 1)
						end
					end
					a_.logBypass = bk
					do
						local bl = bi.getServiceSafe("TweenService")
						local bm = bi.getServiceSafe("CollectionService")
						local bn = bi.getServiceSafe("Workspace") or workspace
						local bo = bi.getServiceSafe("LogService")
						local bq = bi.getServiceSafe("GuiService")
						local bs = bi.getServiceSafe("TextChatService")
						local bt = bi.getServiceSafe("StarterGui")
						bf.TweenService = bl
						bf.CollectionService = bm
						bf.Workspace = bn
						bf.LogService = bo
						bf.GuiService = bq
						bf.TextChatService = bs
						bf.StarterGui = bt
						local bu = {}
						local function bw(bx, by)
							if _tf(bx) ~= "Instance" or not bx:IsA("ModuleScript") then
								return nil
							end
							if bu[bx] ~= nil then
								return bu[bx] ~= _F and bu[bx] or nil
							end
							local bz = nil
							if
								by
								and type(bi.getthreadidentity) == "function"
								and type(bi.setthreadidentity) == "function"
							then
								local bA, id = _pc(bi.getthreadidentity)
								if bA and type(id) == "number" then
									bz = id
									_pc(bi.setthreadidentity, 2)
								end
							end
							local bA, bB = _pc(require, bx)
							if bz ~= nil and type(bi.setthreadidentity) == "function" then
								_pc(bi.setthreadidentity, bz)
							end
							if bA and bB ~= nil then
								bu[bx] = bB
								return bB
							end
							bu[bx] = _F
							return nil
						end
						bc.safeRequire = bw
						local function bx()
							if not aN then
								return nil
							end
							return aN:FindFirstChild("CAM")
						end
						bc.getRoot = bx
						local function by(bz, bA, bB)
							local bC = bx()
							if not bC then
								return nil, nil
							end
							for _, bD in _ip(bz) do
								bC = bC:FindFirstChild(bD)
								if not bC then
									return nil, nil
								end
							end
							if bA then
								return bw(bC, bB), bC
							end
							return bC, bC
						end
						bc.resolvePath = by
						function bc.getUtility()
							return (by({ "Global", "Utility" }, _T, _T))
						end
						function bc.getQuestsModule()
							return (by({ "Global", "Subsets", "Gameplay", "Quests" }, _T, _F))
						end
						function bc.getItemsModule()
							return (by({ "Global", "Collectibles", "Items" }, _T, _F))
						end
						function bc.getShopModule()
							return (by({ "Global", "Shop" }, _T, _F))
						end
						function bc.getRaritiesModule()
							return (by({ "Global", "Rarities" }, _T, _F))
						end
						function bc.getGameSettings()
							return (by({ "Global", "gameSettings" }, _T, _F))
						end
						function bc.getCombatPresets()
							return (by({ "Global", "Combat_presets" }, _T, _F))
						end
						function bc.getWorldsModule()
							return (by({ "Worlds" }, _T, _F))
						end
						function bc.getTeleporterController()
							return (by({ "Client", "Controllers", "Teleporter" }, _T, _F))
						end
						function bc.getSkillsProvider()
							return (by({ "Client", "Controllers", "Skills_Provider" }, _T, _F))
						end
						function bc.getGauntletController()
							return (by({ "Client", "Controllers", "GauntletStatuesController" }, _T, _F))
						end
						function bc.getServerBrowserController()
							return (by({ "Client", "Controllers", "ServerBrowserController" }, _T, _F))
						end
						function bc.getInputHandlerModule()
							return (by({ "Client", "Components", "Client", "InputHandler" }, _T, _F))
						end
						function bc.getBarKeepupModule()
							return (
								by({ "Client", "Components", "NonePackagedMisc", "Minigames", "BarKeepup" }, _T, _F)
							)
						end
						function bc.getAnglerSessionModule()
							return (
								by(
									{ "Client", "Components", "NonePackagedMisc", "Angler", "FightScreen", "Session" },
									_T,
									_F
								)
							)
						end
						function bc.getServerSignals()
							if not aN then
								return nil
							end
							local mc = aN:FindFirstChild("MenuComponents")
							local bz = mc and mc:FindFirstChild("Misc")
							local ss = bz and bz:FindFirstChild("ServerSignals")
							if ss then
								return bw(ss, _F)
							end
							return nil
						end
						function bc.getPlayerData(bz)
							local bA = bz or aV
							if not bA then
								return nil
							end
							local bB = bc.getUtility()
							if type(bB) == "table" and type(bB.GetData) == "function" then
								local ok, bC = _pc(bB.GetData, bA)
								if ok and bC ~= nil then
									return bC
								end
							end
							if aN then
								local pd = aN:FindFirstChild("Player_Data") or aN:FindFirstChild("PlayerData")
								local bC = pd and pd:FindFirstChild(bA.Name)
								if bC then
									return bC
								end
							end
							return nil
						end
						function bc.getLevel()
							local bz = bc.getPlayerData()
							if not bz then
								return 1
							end
							local bA, bB = _pc(function()
								if bz:FindFirstChild("Level") and bz.Level.Value then
									return _tn(bz.Level.Value)
								end
								local settings = bc.getGameSettings()
								local bC = (type(settings) == "table" and _tn(settings.expPerLevel)) or 100
								local bD = bz:FindFirstChild("Exp")
								local bE = bD and bD:FindFirstChild("Goal")
								if bE and _tn(bE.Value) then
									return _mx(1, _mf(_tn(bE.Value) / bC))
								end
								return 1
							end)
							if bA and type(bB) == "number" then
								return bB
							end
							return 1
						end
						function bc.getWen()
							local bz = bc.getPlayerData()
							if not bz then
								return 0
							end
							local bA = bz:FindFirstChild("Wen")
							if bA and _tn(bA.Value) then
								return _tn(bA.Value)
							end
							return 0
						end
						function bc.getRace()
							local bz = bc.getPlayerData()
							if not bz then
								return nil
							end
							local bA = bz:FindFirstChild("Race")
							if bA then
								return bA.Value
							end
							return aV and aV:GetAttribute("Race") or nil
						end
						function bc.getClan()
							local bz = bc.getPlayerData()
							if bz and bz:FindFirstChild("Clan") then
								return bz.Clan.Value
							end
							return aV and aV:GetAttribute("Clan") or nil
						end
						function bc.getPowers()
							local bz = {}
							local bA = bc.getPlayerData()
							if not bA then
								return bz
							end
							local bB = bA:FindFirstChild("Powers")
							if bB then
								local br = bB:FindFirstChild("Breathing")
								local da = bB:FindFirstChild("DemonArt")
								if br and br.Value ~= nil and br.Value ~= "" then
									bz[_ts(br.Value)] = _T
								end
								if da and da.Value ~= nil and da.Value ~= "" then
									bz[_ts(da.Value)] = _T
								end
							end
							return bz
						end
						function bc.getQuestsHolder()
							local bz = bc.getPlayerData()
							if not bz then
								return nil, nil, nil
							end
							local bA = bz:FindFirstChild("Quests")
							local bB = bA and bA:FindFirstChild("Holder")
							return bB, bA, bz
						end
						function bc.getInventoryFolder()
							local bz = bc.getPlayerData()
							if not bz then
								return nil
							end
							local bA = bz:FindFirstChild("Inventory")
							if bA then
								return bA:FindFirstChild("Inventory") or bA
							end
							return nil
						end
						function bc.getItemCount(bz)
							local bA = bc.getInventoryFolder()
							if not bA then
								return 0
							end
							local bB = bA:FindFirstChild(bz)
							if not bB then
								return 0
							end
							local bC = bB:FindFirstChild("Amount") or bB:FindFirstChild("Count")
							if bC and _tn(bC.Value) then
								return _tn(bC.Value)
							end
							return 1
						end
						function bc.getRarityOrder()
							local bz = bc.getRaritiesModule()
							if type(bz) == "table" and type(bz.Order) == "table" then
								return bz.Order
							end
							return { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" }
						end
						function bc.getQuestKey(bz)
							if _tf(bz) ~= "Instance" then
								return ""
							end
							local bA = bz:FindFirstChild("QuestString")
							if bA and type(bA.Value) == "string" and bA.Value ~= "" then
								return bA.Value
							end
							local bB = bz:GetAttribute("QuestString") or bz:GetAttribute("QuestKey")
							if type(bB) == "string" and bB ~= "" then
								return bB
							end
							return bz.Name
						end
						function bc.getQuestState(bz)
							local bA = bc.getQuestsModule()
							if type(bA) == "table" and type(bA.GetPlayerQuestState) == "function" and aV then
								local ok, st = _pc(bA.GetPlayerQuestState, aV, bz)
								if ok and st ~= nil then
									return st
								end
							end
							return nil
						end
						function bf.getCharacter()
							if not aV then
								return nil
							end
							return aV.Character
						end
						function bf.getRoot(bz)
							local c = bz or bf.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Torso")
								or c:FindFirstChildWhichIsA("BasePart")
						end
						function bf.getHumanoid(bz)
							local c = bz or bf.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function bf.getCharAlive()
							if bj.SkyHealing then
								return nil, nil, nil
							end
							local bz = bf.getCharacter()
							if not bz or not bz.Parent then
								return nil, nil, nil
							end
							local bA = bf.getHumanoid(bz)
							local bB = bf.getRoot(bz)
							if not bA or bA.Health <= 0 or not bB then
								return nil, nil, nil
							end
							return bz, bA, bB
						end
						function bf.isAlive()
							local bz, bA, bB = bf.getCharAlive()
							return bz ~= nil and bA ~= nil and bB ~= nil
						end
						function bf.waitForRoot(bz)
							local bA = bi.now() + (_tn(bz) or 10)
							while not S.Unloaded and bi.now() < bA do
								if not bj.SkyHealing then
									local bB = bf.getCharacter()
									local bC = bB and bB:FindFirstChild("HumanoidRootPart")
									if bC then
										return bC
									end
								end
								_tkw(0.2)
							end
							return bf.getRoot()
						end
						function bf.getHumanoidsEntry()
							if not bn or not aV then
								return nil
							end
							local bz = bn:FindFirstChild("Humanoids")
							if bz then
								return bz:FindFirstChild(aV.Name)
							end
							return nil
						end
						function bf.getSHCContainers()
							local bz = {}
							local bA = bf.getHumanoidsEntry()
							if bA then
								for _, bB in _ip({ "SHC", "shcs" }) do
									local c = bA:FindFirstChild(bB)
									if c then
										_tin(bz, c)
									end
								end
							end
							local bB = bf.getCharacter()
							if bB then
								for _, bC in _ip({ "SHC", "shcs", "Cooldowns" }) do
									local c = bB:FindFirstChild(bC)
									if c then
										_tin(bz, c)
									end
								end
							end
							return bz
						end
						function bf.getMinigameState()
							if not bn then
								return nil
							end
							return bn:GetAttribute("MinigameState")
						end
						function bf.getMinigameKey()
							if not bn then
								return nil
							end
							return bn:GetAttribute("MinigameKey")
						end
						function bf.getMinigameFloor()
							if not bn then
								return nil
							end
							return bn:GetAttribute("MinigameFloor")
						end
						function bf.isInOuwigahara()
							return bf.getMinigameKey() == "Ouwigahara"
						end
						function bf.isInRoguelike()
							local bz = bf.getMinigameKey()
							return bj.InDungeon or (bz ~= nil and bz ~= "Ouwigahara")
						end
						function bf.getHorseModel()
							if not bn or not aV then
								return nil
							end
							for _, bz in _ip({ "Horses", "Mounts", "Debree", "Live" }) do
								local bA = bn:FindFirstChild(bz)
								if bA then
									for _, bB in _ip(bA:GetChildren()) do
										if bB:IsA("Model") then
											local bC = bB:GetAttribute("Owner") or bB:GetAttribute("OwnerName")
											if bC == aV.Name or bC == aV.UserId or _sfi(bB.Name, aV.Name, 1, _T) then
												return bB
											end
										end
									end
								end
							end
							local bz = bf.getCharacter()
							local bA = bf.getHumanoid(bz)
							if bA and bA.SeatPart and bA.SeatPart.Parent and bA.SeatPart.Parent:IsA("Model") then
								return bA.SeatPart.Parent
							end
							return nil
						end
					end
					do
						local bl = 150
						local bm = {}
						local bn = _F
						local bo = {}
						local bq = {}
						a9.Cache = bo
						a9.SignalModuleCache = bq
						local function bs(bt, bu, bw)
							if not bn then
								return
							end
							_tin(
								bm,
								{ time = bi.now(), channel = _ts(bt), name = _ts(bu), argCount = type(bw) == "table"
										and #bw
									or 0 }
							)
							if #bm > bl then
								_trm(bm, 1)
							end
						end
						function a9.setLogEnabled(bt)
							bn = bt == _T
						end
						function a9.getTrafficLog()
							return bm
						end
						function a9.clearTrafficLog()
							table.clear(bm)
						end
						function a9.getSignalsFolder()
							if not aN then
								return nil
							end
							local bt = aN:FindFirstChild("Communication")
							if not bt then
								return nil
							end
							local bu = bt:FindFirstChild("ServerAndClient")
							if not bu then
								return nil
							end
							return bu:FindFirstChild("Signals")
						end
						function a9.getSignalModule(bt)
							local bu = bt or "SignalEvent"
							local bw = bq[bu]
							if type(bw) == "table" and type(bw.ToServer) == "function" then
								return bw, bo[bu .. "_Mod"]
							end
							local bx = a9.getSignalsFolder()
							local by = bx and bx:FindFirstChild(bu)
							if by and by:IsA("ModuleScript") then
								bo[bu .. "_Mod"] = by
								local bz = bc.safeRequire(by, _F)
								if type(bz) == "table" then
									bq[bu] = bz
									return bz, by
								end
							end
							return nil, by
						end
						function a9.getSignalEventInstance()
							local bt = bo.SignalEventInstance
							if bt and bt.Parent then
								return bt
							end
							local bu = a9.getSignalsFolder()
							local bw = bu and bu:FindFirstChild("SignalEvent")
							if bw then
								local ev = bw:FindFirstChild("Event") or bw:FindFirstChildWhichIsA("RemoteEvent", _T)
								if not ev and type(bw.WaitForChild) == "function" then
									local bx, by = _pc(bw.WaitForChild, bw, "Event", 2)
									if bx and by then
										ev = by
									end
								end
								if ev and ev:IsA("RemoteEvent") then
									bo.SignalEventInstance = ev
									return ev
								end
							end
							return nil
						end
						function a9.getSignalFunctionInstance()
							local bt = bo.SignalFunctionInstance
							if bt and bt.Parent then
								return bt
							end
							local bu = a9.getSignalsFolder()
							local bw = bu and bu:FindFirstChild("SignalFunction")
							if bw then
								local fn = bw:FindFirstChild("Function")
									or bw:FindFirstChildWhichIsA("RemoteFunction", _T)
								if not fn and type(bw.WaitForChild) == "function" then
									local bx, by = _pc(bw.WaitForChild, bw, "Function", 2)
									if bx and by then
										fn = by
									end
								end
								if fn and fn:IsA("RemoteFunction") then
									bo.SignalFunctionInstance = fn
									return fn
								end
							end
							return nil
						end
						function a9.getRemotesFolder()
							if not aN then
								return nil
							end
							return aN:FindFirstChild("Remotes")
								or aN:FindFirstChild("Events")
								or aN:FindFirstChild("Communication")
						end
						function a9.resolveNamedRemote(bt)
							if type(bt) ~= "string" or bt == "" then
								return nil
							end
							local bu = bo[bt]
							if bu and bu.Parent then
								return bu
							end
							if not aN then
								return nil
							end
							local bw = aN:FindFirstChild("Remotes")
							if bw then
								local bx = bw:FindFirstChild(bt, _T)
								if
									bx
									and (
										bx:IsA("RemoteEvent")
										or bx:IsA("RemoteFunction")
										or bx:IsA("UnreliableRemoteEvent")
									)
								then
									bo[bt] = bx
									return bx
								end
							end
							local bx = aN:FindFirstChild(bt, _T)
							if
								bx
								and (
									bx:IsA("RemoteEvent")
									or bx:IsA("RemoteFunction")
									or bx:IsA("UnreliableRemoteEvent")
								)
							then
								bo[bt] = bx
								return bx
							end
							return nil
						end
						function a9.getToServerRemote()
							return a9.resolveNamedRemote("To_Server")
								or a9.resolveNamedRemote("ToServer")
								or a9.getSignalEventInstance()
						end
						function a9.getHandleInitiateS()
							return a9.resolveNamedRemote("Handle_Initiate_S_")
								or a9.resolveNamedRemote("Handle_Initiate_S")
								or a9.getToServerRemote()
						end
						function a9.getHandleInitiateC()
							return a9.resolveNamedRemote("Handle_Initiate_C_")
								or a9.resolveNamedRemote("Handle_Initiate_C")
						end
						function a9.signal(bt, ...)
							local bu = table.pack(...)
							bs("SignalEvent", bt, bu)
							local bw = a9.getSignalModule("SignalEvent")
							if bw and type(bw.ToServer) == "function" then
								local ok = _pc(bw.ToServer, bt, table.unpack(bu, 1, bu.n))
								if ok then
									return _T
								end
							end
							local ev = a9.getSignalEventInstance()
							if ev and ev:IsA("RemoteEvent") then
								local ok = _pc(ev.FireServer, ev, bt, table.unpack(bu, 1, bu.n))
								if ok then
									return _T
								end
							end
							local bx = a9.resolveNamedRemote(bt)
							if bx and bx:IsA("RemoteEvent") then
								local ok = _pc(bx.FireServer, bx, table.unpack(bu, 1, bu.n))
								return ok == _T
							end
							local by = a9.getToServerRemote()
							if by and by:IsA("RemoteEvent") and by ~= ev then
								local ok = _pc(by.FireServer, by, bt, table.unpack(bu, 1, bu.n))
								return ok == _T
							end
							return _F
						end
						function a9.invoke(bt, ...)
							local bu = table.pack(...)
							bs("SignalFunction", bt, bu)
							local bw = a9.getSignalModule("SignalFunction")
							if bw and type(bw.ToServer) == "function" then
								local ok, bx, by = _pc(bw.ToServer, bt, table.unpack(bu, 1, bu.n))
								if ok then
									return _T, bx, by
								end
							end
							local fn = a9.getSignalFunctionInstance()
							if fn and fn:IsA("RemoteFunction") then
								local ok, bx, by = _pc(fn.InvokeServer, fn, bt, table.unpack(bu, 1, bu.n))
								if ok then
									return _T, bx, by
								end
							end
							local bx = a9.resolveNamedRemote(bt)
							if bx and bx:IsA("RemoteFunction") then
								local ok, by, bz = _pc(bx.InvokeServer, bx, table.unpack(bu, 1, bu.n))
								return ok == _T, by, bz
							end
							return _F, nil
						end
						function a9.fireToServer(...)
							local bt = table.pack(...)
							bs("To_Server", _ts(bt[1] or ""), bt)
							local bu = a9.getToServerRemote()
							if bu and bu:IsA("RemoteEvent") then
								local ok = _pc(bu.FireServer, bu, table.unpack(bt, 1, bt.n))
								return ok == _T
							end
							return _F
						end
						function a9.fireInitiateS(...)
							local bt = table.pack(...)
							bs("Handle_Initiate_S_", _ts(bt[1] or ""), bt)
							local bu = a9.getHandleInitiateS()
							if bu and bu:IsA("RemoteEvent") then
								local ok = _pc(bu.FireServer, bu, table.unpack(bt, 1, bt.n))
								return ok == _T
							elseif bu and bu:IsA("RemoteFunction") then
								local ok, bw = _pc(bu.InvokeServer, bu, table.unpack(bt, 1, bt.n))
								return ok == _T, bw
							end
							return _F
						end
						function a9.fireRaw(bt, ...)
							local bu = table.pack(...)
							bs("Raw", bt, bu)
							local bw = a9.resolveNamedRemote(bt)
							if not bw then
								return a9.signal(bt, ...)
							end
							if bw:IsA("RemoteEvent") or bw:IsA("UnreliableRemoteEvent") then
								local ok = _pc(bw.FireServer, bw, table.unpack(bu, 1, bu.n))
								return ok == _T
							elseif bw:IsA("RemoteFunction") then
								local ok, bx = _pc(bw.InvokeServer, bw, table.unpack(bu, 1, bu.n))
								return ok == _T, bx
							end
							return _F
						end
						function a9.toolMouseDown(bt)
							return a9.signal("Tool_Mouse", "Down", bt or _V3.zero)
						end
						function a9.toolMouseUp(bt)
							return a9.signal("Tool_Mouse", "Up", bt or _V3.zero)
						end
						function a9.tapM1(bt)
							local p = bt or _V3.zero
							a9.toolMouseDown(p)
							_tkw(0.05)
							a9.toolMouseUp(p)
							return _T
						end
						function a9.holdBlock(bt)
							local bu = bf.getRoot()
							local p = bt or (bu and bu.Position) or _V3.zero
							return a9.signal("server_skill_controller_signaler", "Blocking", "Hold", p)
						end
						function a9.unholdBlock(bt)
							local bu = bf.getRoot()
							local p = bt or (bu and bu.Position) or _V3.zero
							return a9.signal("server_skill_controller_signaler", "Blocking", "UnHold", p)
						end
						function a9.cancelBlock(bt)
							local bu = bf.getRoot()
							local p = bt or (bu and bu.Position) or _V3.zero
							a9.signal("server_skill_controller_signaler", "Blocking", "UnHold", p)
							return a9.signal("server_skill_controller_signaler", "Blocking", "Cancel", p)
						end
						local bt = {
							[1] = "One",
							[2] = "Two",
							[3] = "Three",
							[4] = "Four",
							[5] = "Five",
							[6] = "Six",
							[7] = "Seven",
							[8] = "Eight",
							[9] = "Nine",
						}
						function a9.toolbarEquip(bu, bw)
							local bx = type(bu) == "number" and (bt[bu] or "Four") or (bu or "Four")
							return a9.signal("Toolbar_Equip", bx, bw)
						end
						function a9.bindTool(bu, bw)
							return a9.signal("BindTool", bu, bw)
						end
						function a9.accessoryEquip(bu)
							return a9.signal("AccessoryEquip", bu)
						end
						function a9.unlockSkillTreeNode(bu)
							return a9.signal("UnlockSkillTreeNode", bu)
						end
						function a9.setStat(bu, bw)
							return a9.signal("SetStat", bu, _tn(bw) or 1)
						end
						function a9.addQuest(bu)
							return a9.signal("AddQuest", bu)
						end
						function a9.removeQuest(bu)
							return a9.signal("RemoveQuest", bu)
						end
						function a9.questProgress(bu, bw)
							return a9.signal("QuestProgress", bu, bw)
						end
						function a9.npcTalkingEnded()
							return a9.signal("NpcTalking", "Ended")
						end
						function a9.muzanGiveBell()
							return a9.signal("MuzanGiveBell")
						end
						function a9.progressBreathing(...)
							return a9.signal("ProgressBreathing", ...)
						end
						function a9.trainingStop(bu)
							return a9.signal("training_signaler", "Stop", bu == nil and _T or bu)
						end
						function a9.setSunDamage(bu)
							return a9.invoke("SunDamage", bu == _T)
						end
						function a9.ouwigaharaRequest(bu, ...)
							return a9.signal("OuwigaharaRequest", bu, ...)
						end
						function a9.bossHuntsRequest(bu, ...)
							return a9.signal("BossHuntsRequest", bu, ...)
						end
						function a9.teleportServer(bu, bw)
							return a9.invoke("TeleportServer", { privateOwner = bu, placeId = bw })
						end
						function a9.teleportToMainMenu()
							local bu = bc.getWorldsModule()
							local tp = bc.getTeleporterController()
							if
								type(bu) == "table"
								and type(bu.ByName) == "table"
								and bu.ByName["Main Menu"]
								and type(tp) == "table"
								and type(tp.RegularTeleport) == "function"
							then
								local ok = _pc(tp.RegularTeleport, bu.ByName["Main Menu"].Id)
								return ok == _T
							end
							return _F
						end
						function a9.purchaseFromShop(bu, bw)
							return a9.signal("PurchaseFromShop", bu, _tn(bw) or 1)
						end
						function a9.equipBait(bu)
							return a9.signal("EquipBait", _tn(bu) or 0)
						end
						function a9.buyBait(bu, bw)
							return a9.signal("BuyBait", bu, _tn(bw) or 1)
						end
						function a9.sellFish(...)
							return a9.signal("SellFish", ...)
						end
						function a9.sellGear(...)
							return a9.signal("SellGear", ...)
						end
						function a9.sellItems(...)
							return a9.signal("SellItems", ...)
						end
						function a9.refinementRequest(bu, bw)
							return a9.signal("RefinementRequest", _tn(bu) or 3, bw == _T)
						end
						function a9.clanSpin()
							local ok, bu = a9.invoke("ClanSpin")
							a9.signal("ClanSpinComplete")
							return ok, bu
						end
						function a9.clanSpinComplete()
							return a9.signal("ClanSpinComplete")
						end
						function a9.ascendClan()
							return a9.signal("AscendClan")
						end
						function a9.titleRequest(...)
							return a9.signal("TitleRequest", ...)
						end
						function a9.setTitle(bu)
							return a9.signal("SetTitle", bu)
						end
						function a9.unlockShrine(bu)
							return a9.signal("UnlockShrine", bu)
						end
					end
					do
						local bl = {
							"kick",
							"ban",
							"exploit",
							"cheat",
							"anticheat",
							"anti_cheat",
							"violation",
							"integrity",
							"security",
							"tamper",
							"disconnectluakick",
							"staffkick",
							"logban",
							"flagplayer",
							"detected",
						}
						local function bm(bn)
							if type(bn) ~= "string" then
								return _F
							end
							local bo = _slw(bn)
							for _, bq in _ip(bl) do
								if _sfi(bo, bq, 1, _T) then
									return _T
								end
							end
							return _F
						end
						a_.isBanOrKickSignalName = bm
						function a_.installNamecallHook()
							if bj.NamecallHooked then
								return _T
							end
							if type(bi.hookmetamethod) ~= "function" then
								bk("hookmetamethod unavailable on this executor")
								return _F
							end
							local bn = bi.getnamecallmethod
							local bo = bi.checkcaller
							local bq = bi.newcclosure
							local bs = nil
							local bt, bu = _pc(
								bi.hookmetamethod,
								game,
								"__namecall",
								bq(function(self, ...)
									local bw = _F
									if type(bo) == "function" then
										local bx, by = _pc(bo)
										if bx and by == _T then
											bw = _T
										end
									end
									if not bw then
										local bx = ""
										if type(bn) == "function" then
											local by, bz = _pc(bn)
											if by and type(bz) == "string" then
												bx = bz
											end
										end
										local by = _slw(bx)
										if (by == "kick") and self == aV and aK("AntiKick", _F) then
											bj.BlockedKicks += 1
											bk("Blocked client LocalPlayer:Kick() call")
											return nil
										end
										if by == "fireserver" or by == "invokeserver" then
											local bz = _sl(1, ...)
											if type(bz) == "string" then
												if aK("AntiKick", _F) and bm(bz) then
													bj.BlockedKicks += 1
													bk("Blocked suspicious remote call: " .. bz)
													return nil
												end
												if bz == "Tool_Mouse" and bj.ToolMouseBlocked then
													return nil
												end
												if bz == "SunDamage" and aK("NoSunDmg", _F) then
													local bA = _sl(2, ...)
													if bA == _T then
														bj.BlockedSunCalls += 1
														if by == "invokeserver" then
															return bs(self, "SunDamage", _F)
														end
														return nil
													end
												end
												if (bz == "Drowning" or bz == "DrownDamage") and aK("NoDrown", _F) then
													bj.BlockedDrownCalls += 1
													return nil
												end
											end
											if _tf(self) == "Instance" and aK("AntiKick", _F) and bm(self.Name) then
												bj.BlockedKicks += 1
												bk("Blocked ban/kick remote instance: " .. self.Name)
												return nil
											end
										end
									end
									return bs(self, ...)
								end)
							)
							if bt and type(bu) == "function" then
								bs = bu
								bj.Originals.Namecall = bu
								bj.NamecallHooked = _T
								bj.Installed.Namecall = _T
								bk("Installed __namecall hook")
								return _T
							end
							return _F
						end
						function a_.installSignalFunctionHook()
							if bj.SunHooked then
								return _T
							end
							if type(bi.hookfunction) ~= "function" then
								return _F
							end
							local bn = a9.getSignalModule("SignalFunction")
							if type(bn) ~= "table" or type(bn.ToServer) ~= "function" then
								return _F
							end
							local bo = nil
							local bq = bi.newcclosure
							local ok, bs = _pc(
								bi.hookfunction,
								bn.ToServer,
								bq(function(bt, bu, ...)
									if bt == "SunDamage" and aK("NoSunDmg", _F) then
										if bu == _T then
											bj.BlockedSunCalls += 1
											return bo(bt, _F, ...)
										end
									end
									if (bt == "Drowning" or bt == "DrownDamage") and aK("NoDrown", _F) then
										bj.BlockedDrownCalls += 1
										return nil
									end
									if type(bt) == "string" and aK("AntiKick", _F) and bm(bt) then
										bj.BlockedKicks += 1
										bk("Blocked SignalFunction.ToServer kick: " .. bt)
										return nil
									end
									return bo(bt, bu, ...)
								end)
							)
							if ok and type(bs) == "function" then
								bo = bs
								bj.Originals.SignalFunctionToServer = bs
								bj.SunHooked = _T
								bj.Installed.SignalFunctionToServer = _T
								bk("Hooked SignalFunction.ToServer (NoSunDmg / NoDrown / AntiKick)")
								return _T
							end
							return _F
						end
						function a_.installSignalEventHook()
							if bj.Installed.SignalEventToServer then
								return _T
							end
							if type(bi.hookfunction) ~= "function" then
								return _F
							end
							local bn = a9.getSignalModule("SignalEvent")
							if type(bn) ~= "table" or type(bn.ToServer) ~= "function" then
								return _F
							end
							local bo = nil
							local bq = bi.newcclosure
							local ok, bs = _pc(
								bi.hookfunction,
								bn.ToServer,
								bq(function(bt, ...)
									if type(bt) == "string" then
										if
											bt == "Tool_Mouse"
											and bj.ToolMouseBlocked
											and not (type(bi.checkcaller) == "function" and bi.checkcaller())
										then
											return nil
										end
										if aK("AntiKick", _F) and bm(bt) then
											bj.BlockedKicks += 1
											bk("Blocked SignalEvent.ToServer kick: " .. bt)
											return nil
										end
										if (bt == "Drowning" or bt == "DrownDamage") and aK("NoDrown", _F) then
											bj.BlockedDrownCalls += 1
											return nil
										end
									end
									return bo(bt, ...)
								end)
							)
							if ok and type(bs) == "function" then
								bo = bs
								bj.Originals.SignalEventToServer = bs
								bj.Installed.SignalEventToServer = _T
								bk("Hooked SignalEvent.ToServer")
								return _T
							end
							return _F
						end
						function a_.setToolMouseBlocked(bn)
							bj.ToolMouseBlocked = bn == _T
							if bj.ToolMouseBlocked then
								a_.installNamecallHook()
								a_.installSignalEventHook()
							end
						end
					end
					do
						function a_.neutralizeSmartBone()
							if bj.SmartBoneCleaned then
								return _T
							end
							local bl = _F
							if type(bi.getgc) == "function" and type(bi.getinfo) == "function" then
								local bm, bn = _pc(bi.getgc, _F)
								if bm and type(bn) == "table" then
									for _, bo in _ip(bn) do
										if type(bo) == "function" then
											local bq = _T
											if type(bi.islclosure) == "function" then
												local bs, bt = _pc(bi.islclosure, bo)
												bq = bs and bt == _T
											end
											if bq then
												local bs, bt = _pc(bi.getinfo, bo)
												if bs and type(bt) == "table" and bt.name == "SetupObject" then
													bl = _T
													if
														type(bi.hookfunction) == "function"
														and not bj.Installed.SetupObject
													then
														local bu, bw = _pc(
															bi.hookfunction,
															bo,
															bi.newcclosure(function(...)
																if
																	aK("PotatoMode", _F) or aK("SmartBoneBypass", _F)
																then
																	return nil
																end
																if bj.Originals.SetupObject then
																	return bj.Originals.SetupObject(...)
																end
																return nil
															end)
														)
														if bu and type(bw) == "function" then
															bj.Originals.SetupObject = bw
															bj.Installed.SetupObject = _T
														end
													end
													break
												end
											end
										end
									end
								end
							end
							if aV then
								local ps = aV:FindFirstChild("PlayerScripts")
								local bm = ps and ps:FindFirstChild("SmartBone-Actors")
								if bm then
									bl = _T
									for _, bn in _ip(bm:GetChildren()) do
										if bn:IsA("LocalScript") then
											_pc(function()
												bn.Disabled = _T
											end)
										elseif bn:IsA("Actor") then
											for _, bo in _ip(bn:GetDescendants()) do
												if bo:IsA("LocalScript") then
													_pc(function()
														bo.Disabled = _T
													end)
												end
											end
										end
									end
								end
							end
							if bl then
								bj.SmartBoneCleaned = _T
								bk("Neutralized SmartBone SetupObject / SmartBone-Actors")
							end
							return bl
						end
						function a_.scanClimbTables()
							table.clear(bj.ClimbTables)
							if type(bi.getgc) ~= "function" then
								return bj.ClimbTables
							end
							local bl, bm = _pc(bi.getgc, _T)
							if not bl or type(bm) ~= "table" then
								return bj.ClimbTables
							end
							for _, bn in _ip(bm) do
								if type(bn) == "table" then
									local bo, bq = _pc(rawget, bn, "CurrentStamina")
									local bs, bt = _pc(rawget, bn, "MaxClimbTime")
									if bo and type(bq) == "number" and bs and type(bt) == "number" then
										if bt == 7 or bt == math.huge or bt > 0 then
											_tin(
												bj.ClimbTables,
												{
													tbl = bn,
													origMax = bt ~= math.huge and bt or 7,
													origStam = bq ~= math.huge and bq or 100,
												}
											)
										end
									end
								end
							end
							return bj.ClimbTables
						end
						function a_.applyInfClimb(bl)
							aH.InfClimb = bl == _T
							if #bj.ClimbTables == 0 then
								a_.scanClimbTables()
							end
							for _, bm in _ip(bj.ClimbTables) do
								local t = bm.tbl
								if type(t) == "table" then
									if bl then
										_pc(rawset, t, "CurrentStamina", math.huge)
										_pc(rawset, t, "MaxClimbTime", math.huge)
									else
										_pc(rawset, t, "MaxClimbTime", bm.origMax or 7)
										_pc(rawset, t, "CurrentStamina", bm.origStam or 100)
									end
								end
							end
							if aV then
								local bm = bf.getCharacter()
								if bm then
									bm:SetAttribute("InfClimb", bl == _T)
								end
							end
						end
						function a_.scanHorseTables()
							if type(bi.getgc) ~= "function" then
								return bj.HorseStaminaCache
							end
							local bl, bm = _pc(bi.getgc, _T)
							if not bl or type(bm) ~= "table" then
								return bj.HorseStaminaCache
							end
							for _, bn in _ip(bm) do
								if type(bn) == "table" then
									local bo, bq = _pc(rawget, bn, "StaminaDrain")
									if bo and type(bq) == "number" and not bj.HorseStaminaCache[bn] then
										bj.HorseStaminaCache[bn] = bq
									end
									for i = 1, 3 do
										local bs = _rg(bn, i)
										if type(bs) == "table" then
											local bt, bu = _pc(rawget, bs, "StaminaDrain")
											if bt and type(bu) == "number" and not bj.HorseStaminaCache[bs] then
												bj.HorseStaminaCache[bs] = bu
											end
										end
									end
								end
							end
							return bj.HorseStaminaCache
						end
						function a_.applyInfHorseStamina(bl)
							aH.InfHorseStamina = bl == _T
							if bl then
								a_.scanHorseTables()
								for bm in _pr(bj.HorseStaminaCache) do
									_pc(rawset, bm, "StaminaDrain", 0)
								end
								local bm = bf.getHorseModel()
								if bm then
									for _, bn in _ip({ "Stamina", "HorseStamina", "Energy" }) do
										local v = bm:FindFirstChild(bn)
										if v and v:IsA("NumberValue") or (v and v:IsA("IntValue")) then
											local bo = bm:FindFirstChild("Max" .. bn)
											v.Value = (bo and _tn(bo.Value)) or _mx(v.Value, 100)
										end
									end
								end
							else
								for bm, bn in _pr(bj.HorseStaminaCache) do
									_pc(rawset, bm, "StaminaDrain", bn)
								end
							end
						end
						function a_.installMinigameBarHook()
							if bj.MinigameHooked then
								return _T
							end
							if type(bi.hookfunction) ~= "function" then
								return _F
							end
							local bl = bc.getBarKeepupModule()
							if type(bl) == "function" then
								local bm = nil
								local ok, bn = _pc(
									bi.hookfunction,
									bl,
									bi.newcclosure(function(...)
										if aK("AutoFish", _F) or aK("AutoGourd", _F) or aK("AutoMinigame", _F) then
											return _T, 1
										end
										if bj.Originals.BarKeepup then
											return bj.Originals.BarKeepup(...)
										end
										if bm then
											return bm(...)
										end
										return nil
									end)
								)
								bm = bn
								if ok and type(bm) == "function" then
									bj.Originals.BarKeepup = bm
									bj.MinigameHooked = _T
									bj.Installed.BarKeepup = _T
									bk("Hooked Minigames.BarKeepup function")
									return _T
								end
							elseif type(bl) == "table" then
								for k, v in _pr(bl) do
									if type(v) == "function" then
										local bm = nil
										local ok, bn = _pc(
											bi.hookfunction,
											v,
											bi.newcclosure(function(...)
												if
													aK("AutoFish", _F)
													or aK("AutoGourd", _F)
													or aK("AutoMinigame", _F)
												then
													return _T, 1
												end
												if bm then
													return bm(...)
												end
												return nil
											end)
										)
										bm = bn
										if ok and type(bm) == "function" then
											bj.Originals["BarKeepup_" .. _ts(k)] = bm
											bj.MinigameHooked = _T
											bj.Installed.BarKeepup = _T
										end
									end
								end
								if bj.MinigameHooked then
									bk("Hooked Minigames.BarKeepup table methods")
									return _T
								end
							end
							return _F
						end
						function a_.applyNoCutscenes(bl)
							aH.NoCutscenes = bl == _T
							local ss = bc.getServerSignals()
							if type(ss) == "table" and type(ss.InferPopup) == "function" then
								if not bj.Originals.InferPopup then
									bj.Originals.InferPopup = ss.InferPopup
								end
								if bl then
									ss.InferPopup = function()
										return nil
									end
								elseif bj.Originals.InferPopup then
									ss.InferPopup = bj.Originals.InferPopup
								end
							end
							if aV then
								aV:SetAttribute("CameralessCutscene", bl == _T)
							end
						end
					end
					do
						local bl = bf.Workspace
						local bm = bf.LogService
						function a_.setAntiKick(bn)
							aH.AntiKick = bn == _T
							if bn then
								a_.installNamecallHook()
								a_.installSignalFunctionHook()
								a_.installSignalEventHook()
								if type(bi.getconnections) == "function" and bm and bm.MessageOut then
									local bo, bq = _pc(bi.getconnections, bm.MessageOut)
									if bo and type(bq) == "table" then
										for _, bs in _ip(bq) do
											if type(bs) == "table" or _tf(bs) == "userdata" then
												local fn = bs.Function
												local bt = ""
												if type(fn) == "function" and type(bi.getinfo) == "function" then
													local bu, bw = _pc(bi.getinfo, fn)
													if bu and type(bw) == "table" then
														bt = _ts(bw.source or bw.short_src or "")
													end
												end
												if bt ~= "" and not _sfi(bt, "KatalystHub", 1, _T) then
													_pc(function()
														if type(bs.Disable) == "function" then
															bs:Disable()
															_tin(bj.DisabledConnections, bs)
														end
													end)
												end
											end
										end
									end
								end
								bk("AntiKick enabled")
							end
						end
						local bn =
							{ "kill", "lava", "void", "death", "hazard", "acid", "spike", "killbrick", "damagebrick" }
						local function bo(bq)
							if _tf(bq) ~= "Instance" or not bq:IsA("BasePart") then
								return _F
							end
							local bs = bf.getCharacter()
							if bs and bq:IsDescendantOf(bs) then
								return _F
							end
							local bt = _slw(bq.Name)
							for _, bu in _ip(bn) do
								if _sfi(bt, bu, 1, _T) then
									return _T
								end
							end
							if bq:GetAttribute("KillBrick") or bq:GetAttribute("Kill") then
								return _T
							end
							return _F
						end
						a_.isKillBrickPart = bo
						function a_.disableKillBrick(bq)
							if bj.DisabledKillBricks[bq] ~= nil then
								return
							end
							if not bo(bq) then
								return
							end
							local bs = {}
							if type(bi.getconnections) == "function" then
								local bt, bu = _pc(bi.getconnections, bq.Touched)
								if bt and type(bu) == "table" then
									for _, bw in _ip(bu) do
										_pc(function()
											if type(bw.Disable) == "function" then
												bw:Disable()
												_tin(bs, bw)
											end
										end)
									end
								end
							end
							for _, bt in _ip(bq:GetChildren()) do
								if bt:IsA("TouchTransmitter") then
									_pc(function()
										bt.Parent = nil
									end)
								end
							end
							bj.DisabledKillBricks[bq] = { canTouch = bq.CanTouch, conns = bs }
							_pc(function()
								bq.CanTouch = _F
							end)
						end
						function a_.setNoKillbricks(bq)
							aH.NoKillbricks = bq == _T
							if bq then
								if bl then
									for _, bs in _ip(bl:GetDescendants()) do
										if bs:IsA("BasePart") and bo(bs) then
											a_.disableKillBrick(bs)
										end
									end
								end
							else
								for bs, bt in _pr(bj.DisabledKillBricks) do
									if bs and bs.Parent then
										if type(bt) == "table" then
											_pc(function()
												bs.CanTouch = bt.canTouch ~= _F
											end)
											for _, bu in _ip(bt.conns or {}) do
												_pc(function()
													if type(bu.Enable) == "function" then
														bu:Enable()
													end
												end)
											end
										elseif type(bt) == "boolean" then
											_pc(function()
												bs.CanTouch = bt
											end)
										end
									end
								end
								table.clear(bj.DisabledKillBricks)
							end
						end
						function a_.setNoSunDmg(bq)
							aH.NoSunDmg = bq == _T
							if bq then
								a_.installNamecallHook()
								a_.installSignalFunctionHook()
								a9.setSunDamage(_F)
							end
						end
						function a_.applyNoDrownStep()
							if not aK("NoDrown", _F) then
								return
							end
							local bq = bf.getCharacter()
							if bq then
								for _, bs in _ip({ "Breath", "Oxygen", "Air", "UnderWaterBreath" }) do
									local bt = bq:GetAttribute(bs)
									if type(bt) == "number" and bt < 100 then
										bq:SetAttribute(bs, 100)
									end
								end
								local bs = bq:GetAttribute("Drowning")
								if bs == _T then
									bq:SetAttribute("Drowning", _F)
								end
								for _, bt in _ip({ "Breath", "Oxygen", "Drown", "Drowning" }) do
									local bu = bq:FindFirstChild(bt)
									if bu then
										if bu:IsA("NumberValue") or bu:IsA("IntValue") then
											local bw = bq:FindFirstChild("Max" .. bt)
											bu.Value = (bw and _tn(bw.Value)) or 100
										elseif bu:IsA("BoolValue") and (bt == "Drown" or bt == "Drowning") then
											bu.Value = _F
										end
									end
								end
							end
							local bs = bf.getHumanoidsEntry()
							if bs then
								local b = bs:FindFirstChild("Breath") or bs:FindFirstChild("Oxygen")
								if b and (b:IsA("NumberValue") or b:IsA("IntValue")) then
									b.Value = 100
								end
							end
						end
						function a_.clearDashMarkers()
							for _, bq in _ip(bf.getSHCContainers()) do
								local bs = bq:FindFirstChild("Dash")
								if bs then
									_pc(bs.Destroy, bs)
								end
							end
						end
						function a_.setNoDashCD(bq)
							aH.NoDashCD = bq == _T
							for _, bs in _ip(bj.DashConns) do
								_pc(bs.Disconnect, bs)
							end
							table.clear(bj.DashConns)
							if aV then
								aV:SetAttribute("NoDashCooldown", bq == _T)
							end
							if not bq then
								return
							end
							a_.clearDashMarkers()
							for _, bs in _ip(bf.getSHCContainers()) do
								local c = bs.ChildAdded:Connect(function(bt)
									if aH.NoDashCD and bt and bt.Name == "Dash" then
										task.defer(function()
											if bt and bt.Parent then
												_pc(bt.Destroy, bt)
											end
										end)
									end
								end)
								_tin(bj.DashConns, c)
							end
						end
						local bq = {
							"Stun",
							"Stunned",
							"BlockStun",
							"BlockBroken",
							"Slow",
							"Slowed",
							"Ragdoll",
							"Knocked",
							"Downed",
							"Frozen",
							"DeepFreeze",
							"Burn",
							"Burning",
						}
						function a_.applyCombatAndStatusBypasses()
							local bs = bf.getCharacter()
							local bt = bf.getHumanoid(bs)
							if not bs or not bt or bt.Health <= 0 then
								return
							end
							local bu = aK("NoSlow", _F)
							local bw = aK("AntiBlockStun", _F)
							local bx = aK("NoSunDmg", _F)
							local by = aK("Speedhack", _F)
							local bz = by and (_tn(aK("SpeedhackSpeed", 38)) or 38) or 16
							if bu or bw then
								if bt.WalkSpeed < bz then
									bt.WalkSpeed = bz
								end
								if bt.JumpPower < 50 then
									bt.JumpPower = 50
								end
								for _, bA in _ip(bq) do
									if bw or (bA == "Slow" or bA == "Slowed" or bA == "Stun" or bA == "Stunned") then
										if bs:GetAttribute(bA) == _T then
											bs:SetAttribute(bA, _F)
										end
										local bB = bs:FindFirstChild(bA)
										if
											bB and (bB:IsA("BoolValue") or bB:IsA("Folder") or bB:IsA("StringValue"))
										then
											if bB:IsA("BoolValue") then
												bB.Value = _F
											elseif bw then
												_pc(bB.Destroy, bB)
											end
										end
									end
								end
								local bA = bf.getHumanoidsEntry()
								if bA then
									for _, bB in _ip(bf.getSHCContainers()) do
										for _, bC in _ip({ "Stun", "BlockStun", "Slow", "Slowed", "DeepFreeze" }) do
											local m = bB:FindFirstChild(bC)
											if m and (bw or bC == "Slow" or bC == "Slowed") then
												_pc(m.Destroy, m)
											end
										end
									end
								end
							end
							if bx then
								if bs:GetAttribute("SunDamage") == _T or bs:GetAttribute("Burning") == _T then
									bs:SetAttribute("SunDamage", _F)
									bs:SetAttribute("Burning", _F)
								end
								local bA = bs:FindFirstChild("SunBurn") or bs:FindFirstChild("SunDamage")
								if bA and bA:IsA("BoolValue") then
									bA.Value = _F
								end
							end
							if bw or bu then
								local st = bt:GetState()
								if
									st == Enum.HumanoidStateType.FallingDown
									or st == Enum.HumanoidStateType.PlatformStanding
									or st == Enum.HumanoidStateType.Ragdoll
								then
									_pc(bt.ChangeState, bt, Enum.HumanoidStateType.Running)
								end
							end
						end
						function a_.setQDNoSlow(bs)
							aH.NoSlow = bs == _T
							if aO then
								_pc(aO.UnbindFromRenderStep, aO, "QDNoSlow")
								if bs then
									aO:BindToRenderStep("QDNoSlow", Enum.RenderPriority.Character.Value, function()
										if S.Unloaded or not aH.NoSlow then
											_pc(aO.UnbindFromRenderStep, aO, "QDNoSlow")
											return
										end
										a_.applyCombatAndStatusBypasses()
									end)
								end
							end
						end
						function a_.applyAnimationControls()
							local bs = bf.getCharacter()
							local bt = bf.getHumanoid(bs)
							if not bt then
								return
							end
							local bu = bt:FindFirstChildOfClass("Animator") or bt
							if type(bu.GetPlayingAnimationTracks) ~= "function" then
								return
							end
							local bw, bx = _pc(bu.GetPlayingAnimationTracks, bu)
							if not bw or type(bx) ~= "table" then
								return
							end
							local by = aK("NoAnims", _F)
							local bz = aK("AnimSpeed", _F)
							local bA = _tn(aK("AnimSpeedValue", 1.5)) or 1.5
							for _, bB in _ip(bx) do
								if by then
									bj.AnimTracksStopped += 1
									_pc(bB.Stop, bB, 0)
								elseif bz then
									_pc(bB.AdjustSpeed, bB, bA)
								end
							end
						end
					end
					do
						local bl = bf.TweenService
						local bm = bf.Workspace
						ba.owner = nil
						ba.token = 0
						ba.speed = 160
						ba.activeTween = nil
						ba.noclipTags = {}
						ba.cachedChar = nil
						ba.cachedParts = {}
						ba.origCollide = {}
						ba.flySpeed = _tn(aK("FlySpeed", 80)) or 80
						function ba.own(bn)
							ba.token += 1
							ba.owner = bn
							return ba.token
						end
						function ba.isOwnedBy(bn)
							return ba.owner == nil or ba.owner == bn
						end
						function ba.release(bn)
							if bn == nil or ba.owner == bn then
								ba.owner = nil
								ba.stop()
							end
						end
						function ba.stop()
							ba.token += 1
							if ba.activeTween then
								_pc(function()
									ba.activeTween:Cancel()
								end)
								ba.activeTween = nil
							end
							local bn = bf.getRoot()
							if bn then
								local bv = bn:FindFirstChild("_KH_TravelBV")
								if bv then
									_pc(bv.Destroy, bv)
								end
								bn.AssemblyLinearVelocity = _V3.zero
							end
						end
						local function bn(bo)
							table.clear(ba.cachedParts)
							table.clear(ba.origCollide)
							ba.cachedChar = bo
							if not bo then
								return
							end
							for _, bq in _ip(bo:GetDescendants()) do
								if bq:IsA("BasePart") then
									_tin(ba.cachedParts, bq)
									ba.origCollide[bq] = bq.CanCollide
								end
							end
						end
						function ba.stepNoclip()
							if S.Unloaded then
								return
							end
							local bo = aK("Noclip", _F) or next(ba.noclipTags) ~= nil
							local bq = bf.getCharacter()
							if not bo then
								if ba.cachedChar then
									for _, bs in _ip(ba.cachedParts) do
										if bs and bs.Parent then
											local bt = ba.origCollide[bs]
											if bt ~= nil then
												_pc(function()
													bs.CanCollide = bt
												end)
											end
										end
									end
									ba.cachedChar = nil
									table.clear(ba.cachedParts)
									table.clear(ba.origCollide)
								end
								return
							end
							if not bq then
								return
							end
							if bq ~= ba.cachedChar then
								bn(bq)
							end
							for _, bs in _ip(ba.cachedParts) do
								if bs and bs.Parent and bs.CanCollide then
									bs.CanCollide = _F
								end
							end
						end
						function ba.noclip(bo, bq)
							local bs = _ts(bo or "default")
							if bq then
								ba.noclipTags[bs] = _T
							else
								ba.noclipTags[bs] = nil
							end
							ba.stepNoclip()
						end
						function ba.stream(bo)
							if not aV or not bo then
								return _F
							end
							local bq = _tf(bo) == "CFrame" and bo.Position or bo
							if _tf(bq) == "Vector3" and type(aV.RequestStreamAroundAsync) == "function" then
								local ok = _pc(aV.RequestStreamAroundAsync, aV, bq)
								return ok == _T
							end
							return _F
						end
						function ba.raycastGroundY(x, z, bo, bq)
							if not bm or type(bm.Raycast) ~= "function" then
								return nil
							end
							local bs = _RP.new()
							bs.FilterType = Enum.RaycastFilterType.Exclude
							local bt = {}
							local bu = bf.getCharacter()
							if bu then
								_tin(bt, bu)
							end
							for _, bw in _ip({ "Debree", "Effects", "Mobs", "Enemies", "Live" }) do
								local f = bm:FindFirstChild(bw)
								if f then
									_tin(bt, f)
								end
							end
							bs.FilterDescendantsInstances = bt
							local bw = _vn(x, bo or 1500, z)
							local bx = _vn(0, -(bq or 2000), 0)
							local by = bm:Raycast(bw, bx, bs)
							if by and by.Position then
								return by.Position.Y
							end
							return nil
						end
						local function bo(bq)
							if _tf(bq) == "CFrame" then
								return bq
							elseif _tf(bq) == "Vector3" then
								return _cf(bq)
							elseif _tf(bq) == "Instance" then
								if bq:IsA("BasePart") then
									return bq.CFrame
								elseif bq:IsA("Model") then
									local r = bf.getRoot(bq)
									if r then
										return r.CFrame
									end
									local bs, bt = _pc(bq.GetPivot, bq)
									if bs and _tf(bt) == "CFrame" then
										return bt
									end
								end
							end
							return nil
						end
						function ba.to(bq, bs)
							bs = bs or {}
							local bt = bo(bq)
							if not bt then
								return _F
							end
							if bs.yOffset then
								bt = bt + _vn(0, _tn(bs.yOffset) or 0, 0)
							end
							local bu = bf.waitForRoot(3)
							if not bu then
								return _F
							end
							if bs.owner and not ba.isOwnedBy(bs.owner) then
								return _F
							end
							local bw = ba.token
							local bx = (bu.Position - bt.Position).Magnitude
							local by = bs.tween ~= _F and (aK("UseTweenTravel", _T) or bx > 60)
							ba.stream(bt.Position)
							if bx <= 60 and not bs.forceTween then
								bu.AssemblyLinearVelocity = _V3.zero
								bu.CFrame = bt
								return _T
							end
							if not by or not bl then
								bu.AssemblyLinearVelocity = _V3.zero
								bu.CFrame = bt
								return _T
							end
							local bz = _tn(bs.speed) or _tn(aK("TweenSpeed", ba.speed)) or ba.speed
							if bz < 25 then
								bz = 25
							end
							local bA = _mx(0.08, bx / bz)
							ba.noclip("travel_to", _T)
							local bv = bu:FindFirstChild("_KH_TravelBV") or _iw("BodyVelocity")
							bv.Name = "_KH_TravelBV"
							bv.MaxForce = _vn(1e5, 1e5, 1e5)
							bv.Velocity = _V3.zero
							bv.Parent = bu
							local bB = _tw(bA, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
							local tw = bl:Create(bu, bB, { CFrame = bt })
							ba.activeTween = tw
							local bC = _F
							local bD = tw.Completed:Connect(function()
								bC = _T
							end)
							tw:Play()
							local bE = _tn(bs.arriveDist) or 4
							while not bC and not S.Unloaded do
								if ba.token ~= bw then
									_pc(tw.Cancel, tw)
									break
								end
								if bs.owner and not ba.isOwnedBy(bs.owner) then
									_pc(tw.Cancel, tw)
									break
								end
								if type(bs.cancel) == "function" and bs.cancel() then
									_pc(tw.Cancel, tw)
									break
								end
								if bj.SkyHealing then
									_pc(tw.Cancel, tw)
									while bj.SkyHealing and not S.Unloaded and ba.token == bw do
										_tkw(0.2)
									end
									if ba.token == bw and not S.Unloaded then
										return ba.to(bt, bs)
									end
									break
								end
								local bF = bf.getRoot()
								if not bF then
									_pc(tw.Cancel, tw)
									break
								end
								bF.AssemblyLinearVelocity = _V3.zero
								if (bF.Position - bt.Position).Magnitude <= bE then
									_pc(tw.Cancel, tw)
									bF.CFrame = bt
									bC = _T
									break
								end
								_tkw(0.05)
							end
							_pc(bD.Disconnect, bD)
							if ba.activeTween == tw then
								ba.activeTween = nil
							end
							if bv and bv.Parent then
								_pc(bv.Destroy, bv)
							end
							ba.noclip("travel_to", _F)
							local bF = bf.getRoot()
							if bF then
								bF.AssemblyLinearVelocity = _V3.zero
							end
							return bC
						end
						function ba.aim(bq, bs)
							local cf = bo(bq)
							if not cf then
								return _F
							end
							return ba.to(cf, { owner = bs, forceTween = _F })
						end
						function ba.glide(bq, bs, bt)
							local o = bt or {}
							o.speed = _tn(bs) or ba.speed
							o.forceTween = _T
							return ba.to(bq, o)
						end
						function ba.setQDFly(bq)
							aH.Fly = bq == _T
							if not aO then
								return
							end
							_pc(aO.UnbindFromRenderStep, aO, "QDFly")
							local bs = bf.getRoot()
							if not bq then
								if bs then
									local bv = bs:FindFirstChild("_KH_FlyBV")
									if bv then
										bv:Destroy()
									end
									local bg = bs:FindFirstChild("_KH_FlyBG")
									if bg then
										bg:Destroy()
									end
								end
								return
							end
							aO:BindToRenderStep("QDFly", Enum.RenderPriority.Input.Value, function()
								if S.Unloaded or not aH.Fly then
									_pc(aO.UnbindFromRenderStep, aO, "QDFly")
									return
								end
								local r = bf.getRoot()
								local bt = bm and bm.CurrentCamera
								if not r or not bt or not aQ then
									return
								end
								local bv = r:FindFirstChild("_KH_FlyBV") or _iw("BodyVelocity")
								bv.Name = "_KH_FlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Parent = r
								local bg = r:FindFirstChild("_KH_FlyBG") or _iw("BodyGyro")
								bg.Name = "_KH_FlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.CFrame = bt.CFrame
								bg.Parent = r
								local bu = _V3.zero
								if aQ:IsKeyDown(Enum.KeyCode.W) then
									bu += bt.CFrame.LookVector
								end
								if aQ:IsKeyDown(Enum.KeyCode.S) then
									bu -= bt.CFrame.LookVector
								end
								if aQ:IsKeyDown(Enum.KeyCode.D) then
									bu += bt.CFrame.RightVector
								end
								if aQ:IsKeyDown(Enum.KeyCode.A) then
									bu -= bt.CFrame.RightVector
								end
								if aQ:IsKeyDown(Enum.KeyCode.Space) then
									bu += _V3.yAxis
								end
								if aQ:IsKeyDown(Enum.KeyCode.LeftControl) then
									bu -= _V3.yAxis
								end
								local bw = _tn(aK("FlySpeed", ba.flySpeed)) or 80
								bv.Velocity = bu.Magnitude > 0 and (bu.Unit * bw) or _V3.zero
							end)
						end
						function ba.setQDSpeed(bq)
							aH.Speedhack = bq == _T
							if not aO then
								return
							end
							_pc(aO.UnbindFromRenderStep, aO, "QDSpeed")
							if not bq then
								local bs = bf.getHumanoid()
								if bs then
									bs.WalkSpeed = 16
								end
								return
							end
							aO:BindToRenderStep("QDSpeed", Enum.RenderPriority.Input.Value, function()
								if S.Unloaded or not aH.Speedhack then
									_pc(aO.UnbindFromRenderStep, aO, "QDSpeed")
									return
								end
								local bs = bf.getHumanoid()
								if bs and bs.Health > 0 then
									local bt = _tn(aK("SpeedhackSpeed", 38)) or 38
									if bs.WalkSpeed ~= bt then
										bs.WalkSpeed = bt
									end
								end
							end)
						end
						function ba.finishSkyHeal(bq)
							if bq and bq.Parent then
								bq.Anchored = _F
								bq.AssemblyLinearVelocity = _V3.zero
							end
							bj.SkyHealing = _F
						end
						function ba.stepSkyHeal()
							if not aK("SkyHeal", _F) then
								if bj.SkyHealing then
									ba.finishSkyHeal(bf.getRoot())
								end
								return
							end
							local bq = bf.getCharacter()
							local bs = bf.getHumanoid(bq)
							local bt = bf.getRoot(bq)
							if not bs or not bt or bs.MaxHealth <= 0 or bs.Health <= 0 then
								return
							end
							local bu = (bs.Health / bs.MaxHealth) * 100
							local bw = _tn(aK("SkyHealPct", 30)) or 30
							if bu <= bw then
								if not bj.SkyHealing then
									bj.SkyHealing = _T
									bj.SkyHealReturnCF = bt.CFrame
									bt.CFrame = bt.CFrame + _vn(0, 110, 0)
									bt.AssemblyLinearVelocity = _V3.zero
									bt.Anchored = _T
								else
									bt.AssemblyLinearVelocity = _V3.zero
								end
							elseif bj.SkyHealing and bu >= _mn(92, bw + 35) then
								local bx = bj.SkyHealReturnCF
								bj.SkyHealReturnCF = nil
								ba.finishSkyHeal(bt)
								if bx then
									bt.CFrame = bx
								end
							end
						end
					end
					do
						local bl = bf.Workspace
						function bf.holdPrompt(bm, bn)
							if _tf(bm) ~= "Instance" or not bm:IsA("ProximityPrompt") or not bm.Parent then
								return _F
							end
							if type(bi.fireproximityprompt) == "function" then
								local bo = _tn(bn) or _tn(bm.HoldDuration) or 0
								if bo > 0 and type(bi.firesignal) == "function" and aV then
									_pc(bi.firesignal, bm.PromptButtonHoldBegan, aV)
									_tkw(bo + 0.25)
									_pc(bi.fireproximityprompt, bm)
									_tkw(0.15)
									_pc(bi.firesignal, bm.PromptButtonHoldEnded, aV)
									return _T
								end
								local ok = _pc(bi.fireproximityprompt, bm)
								return ok == _T
							end
							if type(bm.InputHoldBegin) == "function" and type(bm.InputHoldEnd) == "function" then
								local bo = _tn(bn) or _tn(bm.HoldDuration) or 0.2
								_pc(bm.InputHoldBegin, bm)
								_tkw(bo + 0.15)
								_pc(bm.InputHoldEnd, bm)
								return _T
							end
							return _F
						end
						function bf.promptNear(bm, bn)
							if not bl or not bm then
								return nil
							end
							local bo = _tf(bm) == "CFrame" and bm.Position or bm
							local bq = _tn(bn) or 15
							local bs, bt = nil, bq
							for _, bu in _ip(bl:GetDescendants()) do
								if bu:IsA("ProximityPrompt") and bu.Enabled and bu.Parent then
									local bw = bu.Parent:IsA("BasePart") and bu.Parent
										or bu.Parent:FindFirstChildWhichIsA("BasePart", _T)
									if bw then
										local d = (bw.Position - bo).Magnitude
										if d <= bt then
											bt = d
											bs = bu
										end
									end
								end
							end
							return bs
						end
						function bf.interactNPCPrompt(bm, bn, bo)
							local bq = bf.promptNear(bm, bn or 15)
							if bq then
								return bf.holdPrompt(bq, bo)
							end
							return _F
						end
						function bf.clickTarget(bm)
							if _tf(bm) ~= "Instance" then
								return _F
							end
							local cd = bm:IsA("ClickDetector") and bm or bm:FindFirstChildWhichIsA("ClickDetector", _T)
							if cd and type(bi.fireclickdetector) == "function" then
								return _pc(bi.fireclickdetector, cd) == _T
							end
							return _F
						end
						function bf.fireUIButton(bm)
							if _tf(bm) ~= "Instance" or not bm:IsA("GuiButton") then
								return _F
							end
							if type(bi.firesignal) == "function" then
								local bn = _pc(bi.firesignal, bm.MouseButton1Click)
								if not bn and bm.Activated then
									_pc(bi.firesignal, bm.Activated)
								end
								return _T
							end
							return _F
						end
						function bf.skipDialogueStep()
							if not aV then
								return _F
							end
							local pg = aV:FindFirstChild("PlayerGui")
							local bm = pg and pg:FindFirstChild("ComponentsHolder")
							local df = bm and bm:FindFirstChild("DialogueFrame")
							if not df then
								return _F
							end
							local bn = df:FindFirstChild("Actual")
							local bh = bn and bn:FindFirstChild("ButtonHolder")
							if not bh then
								return _F
							end
							local bo = bh:FindFirstChild("RRRRRRRRR:") or bh:FindFirstChildOfClass("Frame")
							local bq = bo and bo:FindFirstChildWhichIsA("TextButton", _T)
							if bq then
								return bf.fireUIButton(bq)
							end
							return _F
						end
						function bf.closeDialogue()
							bf.skipDialogueStep()
							a9.npcTalkingEnded()
						end
						function bf.waitCondition(bm, bn)
							local bo = bi.now() + (_tn(bn) or 8)
							while not S.Unloaded and bi.now() < bo do
								if bm() then
									return _T
								end
								_tkw(0.25)
							end
							return bm() == _T
						end
						local bm = {
							{ Name = "Krue (Starter Village)", CFrame = aW.Krue or _cf(-425.5, 1243.5, -952.5) },
							{ Name = "Kazu", CFrame = aW.Kazu or _cf(-626, 1245, -1138) },
							{ Name = "Kona", CFrame = aW.Kona or _cf(-791.61, 1262.57, -1130.91) },
							{ Name = "Noote", CFrame = aW.Noote or _cf(-515.55, 1245.39, -1251.24) },
							{ Name = "MoldySugar", CFrame = aW.MoldySugar or _cf(-701.61, 1245.68, -982.74) },
							{ Name = "Raze", CFrame = aW.Raze or _cf(-594, 1245.08, -1095) },
							{ Name = "Rika", CFrame = aW.Rika or _cf(-497.04, 1249.66, -1176.81) },
							{ Name = "Lucy", CFrame = aW.Lucy or _cf(-615.5, 1261, -1177.5) },
							{ Name = "Betty / Tom / Liv", CFrame = aW.Betty or _cf(540.5, 1121, -1023.5) },
							{ Name = "Ouwigahara Portal", CFrame = _cf(-1606, 1011, 1143) },
							{ Name = "Yeti Berg", CFrame = aW["Yeti Berg"] or _cf(-1606, 1011, 1143) },
							{ Name = "Boulder Push Training", CFrame = _cf(-425.5, 1243.5, -952.5) },
						}
						function bf.refreshDynamicPlaces()
							if not bl then
								return bm
							end
							local bn = {}
							for _, p in _ip(bm) do
								bn[p.Name] = _T
							end
							for _, bo in _ip({ "StationaryNpcs", "NPCs", "Shops" }) do
								local bq = bl:FindFirstChild(bo)
								if bq then
									for _, bs in _ip(bq:GetChildren()) do
										if not bn[bs.Name] then
											local bt = bs:IsA("BasePart") and bs or (bs:IsA("Model") and bf.getRoot(bs))
											if bt then
												bn[bs.Name] = _T
												_tin(bm, { Name = bs.Name, CFrame = bt.CFrame })
											end
										end
									end
								end
							end
							return bm
						end
						bf.WORLD_PLACES = bm
					end
					do
						local bl = bf.Workspace
						function bf.createModuleLoader(bm)
							local bn = {}
							local bo = {}
							local bq = {}
							local bs = {}
							local function bt(bu)
								local bw = bn[bu]
								if bw ~= nil then
									if bw == bo or bw == bq then
										return nil
									end
									return bw
								end
								local bx = bs[bu]
								if not bx then
									if type(bm) == "function" then
										return bm(bu)
									end
									return nil
								end
								bn[bu] = bo
								local ok, by = _pc(bx)
								if ok and by ~= nil then
									bn[bu] = by
									return by
								end
								bn[bu] = bq
								return nil
							end
							return {
								register = function(bu, fn)
									bs[bu] = fn
								end,
								require = bt,
							}
						end
						function bf.findInstances(bm, bn)
							local bo = bn or bl
							if not bo then
								return {}
							end
							local bq = _slw(_ts(bm or ""))
							local bs = {}
							for _, bt in _ip(bo:GetDescendants()) do
								if _sfi(_slw(bt.Name), bq, 1, _T) then
									_tin(bs, bt)
								end
							end
							return bs
						end
						function bf.nearestInstance(bm, bn)
							local bo = bf.getRoot()
							if not bo then
								return nil, math.huge
							end
							local bq = type(bm) == "string" and bf.findInstances(bm)
								or (_tf(bm) == "Instance" and bm:GetChildren() or (type(bm) == "table" and bm or {}))
							local bs, bt = nil, _tn(bn) or math.huge
							for _, bu in _ip(bq) do
								local bw = _tf(bu) == "Instance"
									and (bu:IsA("BasePart") and bu or bu:FindFirstChildWhichIsA("BasePart", _T))
								if bw then
									local d = (bo.Position - bw.Position).Magnitude
									if d < bt then
										bt = d
										bs = bu
									end
								end
							end
							return bs, bt
						end
						function bf.formatNumber(n)
							local bm = _mf(_tn(n) or 0)
							local s = _ts(bm)
							local k
							repeat
								s, k = _sgs(s, "^(-?%d+)(%d%d%d)", "%1,%2")
							until k == 0
							return s
						end
						function bf.formatDuration(bm)
							local s = _mx(0, _mf(_tn(bm) or 0))
							local h = _mf(s / 3600)
							local m = _mf((s % 3600) / 60)
							local bn = s % 60
							if h > 0 then
								return _sf("%dh %dm %ds", h, m, bn)
							elseif m > 0 then
								return _sf("%dm %ds", m, bn)
							end
							return _sf("%ds", bn)
						end
						local bm = "KatalystHub/ProjectSlayers2/blacklisted_servers.json"
						local bn = "KatalystHub/ProjectSlayers2/servers.json"
						bd.Blacklisted = {}
						bd.KickTimerStartedAt = nil
						function bd.loadBlacklist()
							local bo = bi.readJsonFile(bm, {})
							local bq = os.time()
							for id, bs in _pr(bo) do
								if type(bs) ~= "number" or bs < bq then
									bo[id] = nil
								end
							end
							bd.Blacklisted = bo
							return bo
						end
						function bd.blacklist(bo, bq)
							if type(bo) ~= "string" or bo == "" then
								return
							end
							bd.Blacklisted[bo] = os.time() + (_tn(bq) or 600)
							bi.writeJsonFile(bm, bd.Blacklisted)
						end
						function bd.recordRecentServer()
							local bo = bi.readJsonFile(bn, {})
							_tin(bo, 1, { placeId = game.PlaceId, jobId = game.JobId, time = os.time() })
							while #bo > 15 do
								_trm(bo)
							end
							bi.writeJsonFile(bn, bo)
						end
						function bd.fetchPublicServers(bo, bq)
							if not aS then
								return {}
							end
							bd.loadBlacklist()
							local bs = bo or "Asc"
							local bt = _mc(_tn(bq) or 3, 1, 8)
							local bu = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bs
							)
							local bw = {}
							local bx = nil
							for _ = 1, bt do
								if S.Unloaded then
									break
								end
								local by = bx and (bu .. "&cursor=" .. _ts(bx)) or bu
								local bz = nil
								if type(bi.request) == "function" then
									local bA, bB = _pc(bi.request, { Url = by, Method = "GET" })
									if bA and type(bB) == "table" and type(bB.Body) == "string" then
										bz = bB.Body
									end
								end
								if not bz then
									local bA, bB = _pc(game.HttpGet, game, by)
									if bA and type(bB) == "string" then
										bz = bB
									end
								end
								if not bz then
									break
								end
								local bA, bB = _pc(aS.JSONDecode, aS, bz)
								if not bA or type(bB) ~= "table" or type(bB.data) ~= "table" then
									break
								end
								for _, bC in _ip(bB.data) do
									if type(bC) == "table" and bC.id ~= game.JobId and not bd.Blacklisted[bC.id] then
										local bD = _tn(bC.playing) or 0
										local bE = _tn(bC.maxPlayers) or 100
										if bD < bE then
											_tin(bw, bC)
										end
									end
								end
								bx = bB.nextPageCursor
								if not bx or bx == "" then
									break
								end
							end
							return bw
						end
						function bd.hop(bo)
							local bq = bo or aK("HopTo", "Random")
							local bs = bq == "Fullest" and "Desc" or "Asc"
							local bt = bd.fetchPublicServers(bs, 3)
							if #bt == 0 then
								bi.notify("Server Hop", "No available servers found, rejoining...", 3, "Warning")
								bd.rejoin()
								return _F
							end
							local bu = nil
							if bq == "Smallest" then
								table.sort(bt, function(a, b)
									return (_tn(a.playing) or 999) < (_tn(b.playing) or 999)
								end)
								bu = bt[1]
							elseif bq == "Fullest" then
								table.sort(bt, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bu = bt[1]
							elseif bq == "Lowest Ping" then
								table.sort(bt, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bu = bt[1]
							else
								bu = bt[math.random(1, #bt)]
							end
							if bu and bu.id and aR then
								bd.blacklist(bu.id, 300)
								bi.notify("Server Hop", "Hopping to new server...", 3)
								_pc(aR.TeleportToPlaceInstance, aR, game.PlaceId, bu.id, aV)
								return _T
							end
							return _F
						end
						function bd.rejoin()
							if not aR then
								return _F
							end
							bi.notify("Rejoin", "Rejoining server...", 3)
							local ok = _pc(aR.TeleportToPlaceInstance, aR, game.PlaceId, game.JobId, aV)
							return ok == _T
						end
						function bd.setupQueueOnTeleport()
							if S.QueueOnTeleportSetup then
								return
							end
							if not aK("QueueOnTeleport", _F) then
								return
							end
							local bo = aK("LoaderScript", "")
							if type(bo) == "string" and bo ~= "" and type(bi.queue_on_teleport) == "function" then
								S.QueueOnTeleportSetup = _T
								_pc(bi.queue_on_teleport, bo)
								bk("Queued loader script on teleport")
							end
						end
						function bd.stepKickTimer()
							if not aK("KickTimer", _F) then
								bd.KickTimerStartedAt = nil
								return
							end
							if not bd.KickTimerStartedAt then
								bd.KickTimerStartedAt = bi.now()
							end
							local bo = _tn(aK("KickTimerMins", 30)) or 30
							if bi.now() - bd.KickTimerStartedAt >= bo * 60 then
								bd.KickTimerStartedAt = nil
								bi.safeSetOption("KickTimer", _F)
								bi.notify("Kick Timer", "Timer expired, hopping servers...", 3)
								_tkw(0.8)
								if aK("AutoRejoin", _F) then
									bd.hop()
								elseif aV then
									_pc(aV.Kick, aV, "KatalystHub Kick Timer")
								end
							end
						end
						local bo = bf.GuiService
						if bo and bo.ErrorMessageChanged then
							local bq = bo.ErrorMessageChanged:Connect(function(bs)
								if S.Unloaded or not aK("AutoRejoin", _F) then
									return
								end
								if type(bs) == "string" and bs ~= "" then
									_tkd(2, function()
										if not S.Unloaded and aK("AutoRejoin", _F) then
											bd.rejoin()
										end
									end)
								end
							end)
							_tin(S.TempConnections, bq)
						end
						local bq = 0
						function be.send(bs, bt, bu)
							local bw = _ts(aK("WebhookURL", "") or "")
							if bw == "" or not _sfi(bw, "discord.com/api/webhooks", 1, _T) then
								return _F, "Invalid or empty webhook URL"
							end
							if type(bi.request) ~= "function" or not aS then
								return _F, "Executor has no HTTP request API"
							end
							local bx = bi.now()
							if bx - bq < 2 then
								return _F, "Rate limited"
							end
							bq = bx
							local by = type(bt) == "table" and _tcc(bt, "\n") or _ts(bt or "")
							local bz = 0x5865F2
							if bu == "good" or bu == "Success" then
								bz = 0x57F287
							elseif bu == "warn" or bu == "Warning" then
								bz = 0xFEE75C
							elseif bu == "bad" or bu == "Error" then
								bz = 0xED4245
							end
							local bA = {
								username = "KatalystHub — Project Slayers 2",
								embeds = {
									{
										title = _ts(bs or "KatalystHub Notification"),
										description = by,
										color = bz,
										footer = {
											text = _sf(
												"%s | Lv %d | %s Wen",
												aV and aV.Name or "Player",
												bc.getLevel(),
												bf.formatNumber(bc.getWen())
											),
										},
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local bB, bC = _pc(aS.JSONEncode, aS, bA)
							if not bB then
								return _F, "JSONEncode failed"
							end
							local bD, bE = _pc(
								bi.request,
								{ Url = bw, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bC }
							)
							if
								bD
								and type(bE) == "table"
								and (not bE.StatusCode or (bE.StatusCode >= 200 and bE.StatusCode < 300))
							then
								return _T
							end
							return _F, "Request failed"
						end
						if type(bi.gEnv) == "table" then
							bi.gEnv._zhSendWebhook = function(bs)
								return be.send("Project Slayers 2", bs, "good")
							end
						end
						if aV and aV.Chatted then
							local bs = aV.Chatted:Connect(function(bt)
								if S.Unloaded or type(bt) ~= "string" then
									return
								end
								local bu = _smt(bt, "^%s*(.-)%s*$")
								if not bu or _ssb(bu, 1, 1) ~= "." then
									return
								end
								local bw = _slw(bu)
								if bw == ".hop" then
									bd.hop()
								elseif bw == ".rejoin" then
									bd.rejoin()
								elseif bw == ".stop" then
									ba.stop()
									bi.notify("KatalystHub", "Stopped active travel", 2)
								elseif bw == ".noclip" then
									local bx = not aK("Noclip", _F)
									bi.safeSetOption("Noclip", bx)
									aH.Noclip = bx
								elseif bw == ".fly" then
									local bx = not aK("Fly", _F)
									bi.safeSetOption("Fly", bx)
									ba.setQDFly(bx)
								elseif bw == ".antikick" then
									local bx = not aK("AntiKick", _F)
									bi.safeSetOption("AntiKick", bx)
									a_.setAntiKick(bx)
								elseif bw == ".nosun" then
									local bx = not aK("NoSunDmg", _F)
									bi.safeSetOption("NoSunDmg", bx)
									a_.setNoSunDmg(bx)
								elseif _ssb(bw, 1, 4) == ".tp " then
									local bx = _ssb(bu, 5)
									for _, by in _ip(bf.refreshDynamicPlaces()) do
										if _sfi(_slw(by.Name), _slw(bx), 1, _T) then
											_tks(ba.to, by.CFrame, { yOffset = 3 })
											break
										end
									end
								end
							end)
							_tin(S.TempConnections, bs)
						end
					end
					do
						if a0 then
							local bl = a0:AddGroupbox("Combat Bypasses & Protection", "shield")
							if bi.isControlMissing("AntiBlockStun") then
								bl:AddToggle("AntiBlockStun", {
									Text = "Anti Block Stun",
									Description = "Prevents block-break stun and keeps movement responsive",
									Default = _F,
									Callback = function(v)
										aH.AntiBlockStun = v == _T
									end,
								})
							end
						end
						if a6 then
							local bl = a6:AddGroupbox("Survival & Travel Engine", "compass")
							if bi.isControlMissing("NoDrown") then
								bl:AddToggle("NoDrown", {
									Text = "No Drown",
									Description = "Keeps breath at maximum so you never take drowning damage",
									Default = _F,
									Callback = function(v)
										aH.NoDrown = v == _T
										if v then
											a_.installNamecallHook()
											a_.installSignalFunctionHook()
										end
									end,
								})
							end
							if bi.isControlMissing("InfClimb") then
								bl:AddToggle("InfClimb", {
									Text = "Inf Climb",
									Description = "Keeps climbing stamina at maximum so you never fall off walls",
									Default = _F,
									Callback = function(v)
										a_.applyInfClimb(v == _T)
									end,
								})
							end
							if bi.isControlMissing("InfHorseStamina") then
								bl:AddToggle("InfHorseStamina", {
									Text = "Inf Horse Stamina",
									Description = "Your horse never runs out of stamina",
									Default = _F,
									Callback = function(v)
										a_.applyInfHorseStamina(v == _T)
									end,
								})
							end
							if bi.isControlMissing("UseTweenTravel") then
								bl:AddToggle("UseTweenTravel", {
									Text = "Tween Long Teleports",
									Description = "Uses smooth noclip tweening for distant targets",
									Default = _T,
									Callback = function(v)
										aH.UseTweenTravel = v == _T
									end,
								})
							end
							if bi.isControlMissing("TweenSpeed") then
								bl:AddSlider("TweenSpeed", {
									Text = "Travel Tween Speed",
									Default = 160,
									Min = 40,
									Max = 350,
									Decimals = 0,
									Callback = function(v)
										local bm = _tn(v) or 160
										aH.TweenSpeed = bm
										ba.speed = bm
									end,
								})
							end
						end
						if a7 then
							local bl = a7:AddGroupbox("World Locations & Camera", "map")
							local bm = bf.refreshDynamicPlaces()
							local bn = {}
							for _, p in _ip(bm) do
								_tin(bn, p.Name)
							end
							if bi.isControlMissing("LocationPick") and #bn > 0 then
								bl:AddDropdown("LocationPick", {
									Text = "Location",
									Description = "Where to go",
									Values = bn,
									Default = bn[1],
									Multi = _F,
									Callback = function(v)
										aH.LocationPick = v
									end,
								})
								bl:AddButton({
									Text = "Go There",
									Description = "Travels to the selected location",
									Func = function()
										local bo = aK("LocationPick", bn[1])
										for _, p in _ip(bf.refreshDynamicPlaces()) do
											if p.Name == bo then
												_tks(ba.to, p.CFrame, { yOffset = 3 })
												return
											end
										end
										bi.notify("Locations", "Couldn't find " .. _ts(bo), 3, "Warning")
									end,
								})
							end
							if bi.isControlMissing("Force3rdPerson") then
								bl:AddToggle("Force3rdPerson", {
									Text = "Force 3rd Person",
									Description = "Stay zoomed out even if the game forces first person",
									Default = _F,
									Callback = function(v)
										aH.Force3rdPerson = v == _T
										if aV then
											aV.CameraMode = Enum.CameraMode.Classic
											if v and aV.CameraMaxZoomDistance < 40 then
												aV.CameraMaxZoomDistance = 120
											end
										end
									end,
								})
							end
							if bi.isControlMissing("NoCutscenes") then
								bl:AddToggle("NoCutscenes", {
									Text = "No Cutscenes",
									Description = "Suppresses camera cutscenes and server popups",
									Default = _F,
									Callback = function(v)
										a_.applyNoCutscenes(v == _T)
									end,
								})
							end
						end
						if a8 then
							local bl = a8:AddGroupbox("Hooks, Server & Webhook", "shield-alert")
							if bi.isControlMissing("AntiKick") then
								bl:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks kicks the game does on your side",
									Default = _F,
									Callback = function(v)
										a_.setAntiKick(v == _T)
									end,
								})
							end
							if bi.isControlMissing("NoAnims") then
								bl:AddToggle("NoAnims", {
									Text = "No Anims",
									Description = "Stops your character animations from playing",
									Default = _F,
									Callback = function(v)
										aH.NoAnims = v == _T
									end,
								})
							end
							if bi.isControlMissing("AnimSpeed") then
								bl:AddToggle("AnimSpeed", {
									Text = "Anim Speed",
									Description = "Make your animations play faster or slower",
									Default = _F,
									Callback = function(v)
										aH.AnimSpeed = v == _T
									end,
								})
							end
							if bi.isControlMissing("AnimSpeedValue") then
								bl:AddSlider("AnimSpeedValue", {
									Text = "Anim Speed Multiplier",
									Default = 1.5,
									Min = 0.2,
									Max = 5.0,
									Decimals = 1,
									Callback = function(v)
										aH.AnimSpeedValue = _tn(v) or 1.5
									end,
								})
							end
							if bi.isControlMissing("HopTo") then
								bl:AddDropdown("HopTo", {
									Text = "Hop To",
									Description = "Which server a hop picks",
									Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
									Default = "Random",
									Multi = _F,
									Callback = function(v)
										aH.HopTo = v
									end,
								})
							end
							if bi.isControlMissing("KickTimer") then
								bl:AddToggle("KickTimer", {
									Text = "Kick Timer",
									Description = "Automatically leaves or hops after the timer expires",
									Default = _F,
									Callback = function(v)
										aH.KickTimer = v == _T
										bd.KickTimerStartedAt = v and bi.now() or nil
										if v then
											local bm = _tn(aK("KickTimerMins", 30)) or 30
											bi.notify("Kick Timer", "Will leave server in " .. _ts(bm) .. " minutes", 3)
										end
									end,
								})
							end
							if bi.isControlMissing("KickTimerMins") then
								bl:AddSlider("KickTimerMins", {
									Text = "Kick Timer (Minutes)",
									Default = 30,
									Min = 5,
									Max = 240,
									Decimals = 0,
									Callback = function(v)
										aH.KickTimerMins = _tn(v) or 30
									end,
								})
							end
							if bi.isControlMissing("AutoRejoin") then
								bl:AddToggle("AutoRejoin", {
									Text = "Auto Rejoin",
									Description = "Rejoins automatically on disconnect or error",
									Default = _F,
									Callback = function(v)
										aH.AutoRejoin = v == _T
									end,
								})
							end
							if bi.isControlMissing("QueueOnTeleport") then
								bl:AddToggle("QueueOnTeleport", {
									Text = "Queue On Teleport",
									Description = "Queues the hub loader across place teleports",
									Default = _F,
									Callback = function(v)
										aH.QueueOnTeleport = v == _T
										if v then
											bd.setupQueueOnTeleport()
										end
									end,
								})
							end
							if bi.isControlMissing("WebhookURL") and type(bl.AddInput) == "function" then
								bl:AddInput("WebhookURL", {
									Text = "Discord Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Default = "",
									Callback = function(v)
										aH.WebhookURL = _ts(v or "")
									end,
								})
							end
							if bi.isControlMissing("TestWebhookBtn") then
								bl:AddButton({
									Text = "Test Webhook",
									Description = "Sends a test message to your webhook URL",
									Func = function()
										local ok, bm =
											be.send("Webhook Test", { "Your progress webhooks work." }, "good")
										if ok then
											bi.notify("Webhook", "Webhook sent", 3, "Success")
										else
											bi.notify("Webhook", _ts(bm or "No webhook URL"), 3, "Warning")
										end
									end,
								})
							end
							if bi.isControlMissing("ShowOwnership") then
								bl:AddToggle("ShowOwnership", {
									Text = "Show Ownership",
									Description = "Green = you own it, Red = server owned",
									Default = _F,
									Callback = function(v)
										aH.ShowOwnership = v == _T
										if not v then
											for _, bm in _ip((bf.Workspace or workspace):GetDescendants()) do
												if bm:IsA("Highlight") and bm.Name == "_KH_NetOwn" then
													_pc(bm.Destroy, bm)
												end
											end
										end
									end,
								})
							end
						end
						aJ("InitNamecallHook", a_.installNamecallHook)
						aJ("InitSignalFnHook", a_.installSignalFunctionHook)
						aJ("InitSignalEvHook", a_.installSignalEventHook)
						aJ("InitSmartBone", a_.neutralizeSmartBone)
						aJ("InitMinigameHook", a_.installMinigameBarHook)
						aJ("RecordServer", bd.recordRecentServer)
						if aV and aV.CharacterAdded then
							local bl = aV.CharacterAdded:Connect(function()
								_tkw(0.4)
								if S.Unloaded then
									return
								end
								ba.cachedChar = nil
								if aK("NoDashCD", _F) then
									a_.setNoDashCD(_T)
								end
								if aK("InfClimb", _F) then
									_tkd(1.0, function()
										if not S.Unloaded and aK("InfClimb", _F) then
											a_.scanClimbTables()
											a_.applyInfClimb(_T)
										end
									end)
								end
							end)
							_tin(S.TempConnections, bl)
						end
						local bl = 0
						local bm = 0
						_tin(S.StepHooks, {
							name = "PS2_HooksAndBypasses",
							fn = function()
								a_.applyCombatAndStatusBypasses()
								a_.applyNoDrownStep()
								a_.applyAnimationControls()
								ba.stepNoclip()
								ba.stepSkyHeal()
								local bn = bi.now()
								if bn - bl >= 0.5 then
									bl = bn
									bd.stepKickTimer()
									if aK("Force3rdPerson", _F) and aV then
										if aV.CameraMode ~= Enum.CameraMode.Classic then
											aV.CameraMode = Enum.CameraMode.Classic
										end
										if aV.CameraMaxZoomDistance < 40 then
											aV.CameraMaxZoomDistance = 120
										end
									end
									if aK("NoDashCD", _F) then
										a_.clearDashMarkers()
									end
									if aK("InfHorseStamina", _F) then
										a_.applyInfHorseStamina(_T)
									end
								end
								if aK("ShowOwnership", _F) and (bn - bm >= 1.2) then
									bm = bn
									local bo = bf.getRoot()
									local ws = bf.Workspace or workspace
									if bo and ws then
										for _, m in _ip(aD.getMobModels and aD.getMobModels() or {}) do
											local mr = bf.getRoot(m)
											if mr and (mr.Position - bo.Position).Magnitude <= 140 then
												local hl = m:FindFirstChild("_KH_NetOwn") or _iw("Highlight")
												hl.Name = "_KH_NetOwn"
												hl.Adornee = m
												hl.FillTransparency = 0.72
												local bq = _F
												local bs, bt = _pc(function()
													return mr.ReceiveAge
												end)
												if bs and type(bt) == "number" then
													bq = bt == 0
												end
												hl.FillColor = bq and _cr(60, 235, 110) or _cr(235, 70, 70)
												hl.OutlineColor = hl.FillColor
												hl.Parent = m
											end
										end
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							ba.stop()
							ba.noclipTags = {}
							ba.stepNoclip()
							ba.setQDFly(_F)
							ba.setQDSpeed(_F)
							a_.setQDNoSlow(_F)
							a_.setNoDashCD(_F)
							a_.setNoKillbricks(_F)
							a_.applyInfClimb(_F)
							a_.applyInfHorseStamina(_F)
							a_.applyNoCutscenes(_F)
							if bj.SkyHealing then
								ba.finishSkyHeal(bf.getRoot())
							end
							for _, bn in _ip(bj.DisabledConnections) do
								_pc(function()
									if type(bn.Enable) == "function" then
										bn:Enable()
									end
								end)
							end
							table.clear(bj.DisabledConnections)
							for _, bn in _ip(S.TempConnections) do
								_pc(function()
									if bn and type(bn.Disconnect) == "function" then
										bn:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
							for _, bn in _ip((bf.Workspace or workspace):GetDescendants()) do
								if bn:IsA("Highlight") and bn.Name == "_KH_NetOwn" then
									_pc(bn.Destroy, bn)
								end
							end
						end)
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					if type(aD) ~= "table" then
						return
					end
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S or {}
					local aH = aD.State or (S and S.State) or {}
					local aI = aD.Connections or (S and S.Connections) or {}
					local aJ = aD.Players or game:GetService("Players")
					local aK = aD.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aL = aD.RunService or game:GetService("RunService")
					local aM = aD.UserInputService or game:GetService("UserInputService")
					local aN = aD.TweenService
					local aO = aD.HttpService
					local aP = aD.VirtualUser
					local aQ = aD.VirtualInputManager
					local aR = aD.LocalPlayer or (aJ and aJ.LocalPlayer)
					if not aN then
						_pc(function()
							aN = game:GetService("TweenService")
						end)
					end
					if not aP then
						_pc(function()
							aP = game:GetService("VirtualUser")
						end)
					end
					if not aQ then
						_pc(function()
							aQ = game:GetService("VirtualInputManager")
						end)
					end
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aH
					S.Connections = S.Connections or aI
					local aS = aD.CombatExt or {}
					aD.CombatExt = aS
					do
						local aT = aD.WarnedTags or {}
						local function aU()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						local function aV(aW, fn, ...)
							if type(aD.safeCall) == "function" then
								return aD.safeCall(aW, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aX = _pc(fn, ...)
							if not ok and not aT[aW] then
								aT[aW] = _T
								warn("[KatalystHub:PS2:Combat] " .. _ts(aW) .. ": " .. _ts(aX))
							end
							return ok, aX
						end
						local function aW(aX, aY)
							if type(aH) == "table" and aH[aX] ~= nil then
								return aH[aX]
							end
							local aZ = aE and aE.Flags
							if type(aZ) == "table" and aZ[aX] ~= nil then
								return aZ[aX]
							end
							local a0 = aE and aE.Options
							if type(a0) == "table" and type(a0[aX]) == "table" and a0[aX].Value ~= nil then
								return a0[aX].Value
							end
							local a1 = aE and aE.Toggles
							if type(a1) == "table" and type(a1[aX]) == "table" and a1[aX].Value ~= nil then
								return a1[aX].Value
							end
							return aY
						end
						local function aX(aY, aZ)
							aH[aY] = aZ
						end
						local function aY(aZ)
							local a0 = aE and aE.Options
							local a1 = aE and aE.Toggles
							return (not a0 or a0[aZ] == nil) and (not a1 or a1[aZ] == nil)
						end
						local function aZ(a0, a1, a2)
							if aE and type(aE.Notify) == "function" then
								_pc(
									aE.Notify,
									aE,
									{ Title = _ts(a0 or "Combat"), Description = _ts(a1 or ""), Time = _tn(a2) or 3 }
								)
							end
						end
						local function a0()
							if type(aD.getCharacter) == "function" then
								return aD.getCharacter()
							end
							return aR and aR.Character
						end
						local function a1(a2)
							local a3 = a2 or a0()
							if not a3 then
								return nil
							end
							return a3:FindFirstChild("HumanoidRootPart")
								or a3:FindFirstChild("Torso")
								or a3:FindFirstChild("UpperTorso")
								or a3:FindFirstChildWhichIsA("BasePart")
						end
						local function a2(a3)
							local a4 = a3 or a0()
							if not a4 then
								return nil
							end
							return a4:FindFirstChildOfClass("Humanoid")
						end
						local function a3()
							local a4 = a0()
							local a5 = a2(a4)
							local a6 = a1(a4)
							return a4 ~= nil and a5 ~= nil and a5.Health > 0 and a6 ~= nil
						end
						aS.Conns = aS.Conns or {}
						aS.TargetConns = aS.TargetConns or {}
						aS.TrackedVisuals = aS.TrackedVisuals or {}
						local function a4(a5, a6)
							if not a6 then
								return nil
							end
							local a7 = aS.Conns[a5]
							if a7 then
								_pc(function()
									if _tf(a7) == "RBXScriptConnection" or type(a7.Disconnect) == "function" then
										a7:Disconnect()
									end
								end)
							end
							aS.Conns[a5] = a6
							return a6
						end
						local function a5(a6)
							local a7 = aS.Conns[a6]
							if a7 then
								_pc(function()
									if _tf(a7) == "RBXScriptConnection" or type(a7.Disconnect) == "function" then
										a7:Disconnect()
									end
								end)
								aS.Conns[a6] = nil
							end
						end
						local function a6(a7)
							if type(a7) ~= "table" then
								return
							end
							for k, a8 in _pr(a7) do
								if a8 then
									_pc(function()
										if _tf(a8) == "RBXScriptConnection" or type(a8.Disconnect) == "function" then
											a8:Disconnect()
										elseif type(a8) == "table" then
											a6(a8)
										end
									end)
								end
								a7[k] = nil
							end
						end
						aS.Helpers = {
							nowClock = aU,
							safeCall = aV,
							getFlag = aW,
							setFlagState = aX,
							hasMissingControl = aY,
							notify = aZ,
							getCharacter = a0,
							getRoot = a1,
							getHumanoid = a2,
							isLocalAlive = a3,
							trackConn = a4,
							disconnectKey = a5,
							disconnectAllConns = a6,
						}
						aS.Runtime = aS.Runtime
							or {
								ComboStep = 0,
								LastSwingAt = 0,
								LastAutoM1At = 0,
								LastWeaponEquipAt = 0,
								LastParryAt = 0,
								LastDodgeAt = 0,
								LastBlockRefreshAt = 0,
								LastStaminaScanAt = 0,
								LastReachScanAt = 0,
								LastSkillCycleAt = 0,
								LastBreathChargeAt = 0,
								LastThreatScanAt = 0,
								LastTargetCacheAt = 0,
								HoldingBlock = _F,
								HoldingSkillKey = nil,
								ParryActiveUntil = 0,
								PauseAttacksUntil = 0,
								BlockStunClearedAt = 0,
								SunHookInstalled = _F,
								NamecallHookInstalled = _F,
								OriginalToServer = nil,
								OriginalNamecall = nil,
								ActiveTarget = nil,
								CachedMobs = {},
								ThreatMap = {},
								StaminaObjects = {},
								StaminaDrainBackups = {},
								ClimbMaxBackups = {},
								HitboxBackups = {},
								HurtboxBackups = {},
								AnimSpeedBackups = _sm({}, { __mode = "k" }),
								SkillRate = { readyAt = 0, used = {}, perMinute = 42 },
								SkyHealing = _F,
								GinzoTrip = _F,
								CurrentWeaponName = "Combat",
								CurrentWeaponClass = "Fist",
								CurrentComboPayloadIndex = 1,
							}
						local a7 = {
							KillAuraEnabled = _F,
							KillAuraRange = 28,
							KillAuraMaxTargets = 3,
							KillAuraMobs = _T,
							KillAuraPlayers = _F,
							KillAuraMode = "Nearest",
							KillAuraWeapon = "Best Weapon",
							KillAuraFaceTarget = _T,
							KillAuraSafeSwing = _T,
							KillAuraBlockManualMouse = _F,
							KillAuraComboPause = 0.05,
							AutoEquipBestWeapon = _F,
							AutoParry = _F,
							AutoParryRange = 26,
							AutoParryWindowMs = 260,
							AutoParryHoldMs = 280,
							AutoParryCooldownMs = 350,
							AutoParryMobs = _T,
							AutoParryPlayers = _T,
							ParryPauseForM1 = _T,
							AutoDodge = _F,
							AutoDodgeKey = "Q",
							AutoDodgeCooldownMs = 950,
							AutoDodgeImpulse = _T,
							AntiBlockStun = _F,
							InfStamina = _F,
							InfClimb = _F,
							InfHorseStamina = _F,
							InfBreathing = _F,
							AutoBreathCharge = _F,
							AutoBreathKey = "G",
							AutoBreathBelowPct = 45,
							HitboxReach = _F,
							HitboxReachSize = 14,
							HitboxShowVisual = _F,
							HitboxVisualColor = _cr(255, 95, 95),
							EnemyHurtboxExpand = _F,
							EnemyHurtboxSize = 10,
							AutoSkillCycle = _F,
							SkillKeys = { Z = _T, X = _T, C = _T, V = _F, B = _F, N = _F },
							HoldSkills = _F,
							SkillHoldDuration = 0.25,
							SkillCycleInterval = 0.45,
							SkillMaxRange = 40,
							SkillRequireTarget = _T,
							SkillUseVirtualPress = _T,
							SkillRatePerMinute = 42,
							SunDamageHook = _F,
							GodmodeBypass = _F,
							NoDrownBypass = _F,
							AntiRagdoll = _F,
							NoAnims = _F,
							AnimSpeedToggle = _F,
							AnimSpeedValue = 1.6,
							SkyHealCombatSync = _T,
						}
						for k, v in _pr(a7) do
							if aH[k] == nil then
								aH[k] = v
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = {
							Cache = {},
							ClientCombat = nil,
							SkillsProvider = nil,
							UtilityMod = nil,
							ItemsFolder = nil,
							SignalEventObj = nil,
							SignalFuncObj = nil,
						}
						aS.SignalResolver = aT
						function aT.findChildPath(aU, aV)
							local aW = aU
							for _, aX in _ip(aV) do
								if not aW then
									return nil
								end
								aW = aW:FindFirstChild(aX)
							end
							return aW
						end
						function aT.safeRequire(aU)
							if not aU or not aU:IsA("ModuleScript") then
								return nil
							end
							local ok, aV = _pc(require, aU)
							if ok and aV ~= nil then
								return aV
							end
							return nil
						end
						function aT.getSignalEvent()
							if aT.SignalEventObj and aT.SignalEventObj.Parent then
								return aT.SignalEventObj
							end
							local aU = aK and aK:FindFirstChild("Communication")
							local aV = aU and aU:FindFirstChild("ServerAndClient")
							local aW = aV and aV:FindFirstChild("Signals")
							local aX = aW and aW:FindFirstChild("SignalEvent")
							if aX then
								if aX:IsA("ModuleScript") then
									local aY = aT.safeRequire(aX)
									if type(aY) == "table" or _tf(aY) == "Instance" then
										aT.SignalEventObj = aY
										return aY
									end
								end
								local ev = aX:FindFirstChild("Event") or aX:WaitForChild("Event", 1)
								if ev then
									aT.SignalEventObj = ev
									return ev
								end
								aT.SignalEventObj = aX
								return aX
							end
							local aY = aK and aK:FindFirstChild("SignalEvent", _T)
							if aY then
								aT.SignalEventObj = aY
							end
							return aY
						end
						function aT.getSignalFunction()
							if aT.SignalFuncObj and aT.SignalFuncObj.Parent then
								return aT.SignalFuncObj
							end
							local aU = aK and aK:FindFirstChild("Communication")
							local aV = aU and aU:FindFirstChild("ServerAndClient")
							local aW = aV and aV:FindFirstChild("Signals")
							local aX = aW and aW:FindFirstChild("SignalFunction")
							if aX then
								if aX:IsA("ModuleScript") then
									local aY = aT.safeRequire(aX)
									if type(aY) == "table" then
										aT.SignalFuncObj = aY
										return aY
									end
								end
								aT.SignalFuncObj = aX
								return aX
							end
							local aY = aK and aK:FindFirstChild("SignalFunction", _T)
							if aY then
								aT.SignalFuncObj = aY
							end
							return aY
						end
						function aT.getUtilityModule()
							if type(aT.UtilityMod) == "table" then
								return aT.UtilityMod
							end
							local aU = aK and aK:FindFirstChild("CAM")
							local aV = aU and aU:FindFirstChild("Global")
							local aW = aV and aV:FindFirstChild("Utility")
							local aX = aT.safeRequire(aW)
							if type(aX) == "table" then
								aT.UtilityMod = aX
							end
							return aX
						end
						function aT.getPlayerData()
							local aU = aT.getUtilityModule()
							if type(aU) == "table" and type(aU.GetData) == "function" and aR then
								local ok, aV = _pc(aU.GetData, aR)
								if ok and aV then
									return aV
								end
							end
							if aR then
								return aR:FindFirstChild("Data") or aR:FindFirstChild("PlayerData")
							end
							return nil
						end
						function aT.getSkillsProvider()
							if type(aT.SkillsProvider) == "table" then
								return aT.SkillsProvider
							end
							local aU = aK and aK:FindFirstChild("CAM")
							local aV = aU and aU:FindFirstChild("Client")
							local aW = aV and aV:FindFirstChild("Controllers")
							local sp = aW and aW:FindFirstChild("Skills_Provider")
							local aX = aT.safeRequire(sp)
							if type(aX) == "table" then
								aT.SkillsProvider = aX
							end
							return aX
						end
						function aT.getClientCombatModule()
							if type(aT.ClientCombat) == "table" then
								return aT.ClientCombat
							end
							local aU = aK and aK:FindFirstChild("CAM")
							local aV = aU and aU:FindFirstChild("Client")
							if aV then
								local aW = {
									aT.findChildPath(aV, { "Controllers", "Combat" }),
									aT.findChildPath(aV, { "Controllers", "Combat_Controller" }),
									aT.findChildPath(aV, { "Components", "Combat" }),
								}
								for _, aX in _ip(aW) do
									local aY = aT.safeRequire(aX)
									if
										type(aY) == "table"
										and (
											type(aY.VirtualPress) == "function"
											or type(aY.VirtualRelease) == "function"
											or type(aY.release) == "function"
										)
									then
										aT.ClientCombat = aY
										return aY
									end
								end
							end
							if type(getgc) == "function" then
								local ok, aW = _pc(getgc, _T)
								if ok and type(aW) == "table" then
									for _, aX in _ip(aW) do
										if type(aX) == "table" then
											local aY = _rg(aX, "VirtualPress")
											local aZ = _rg(aX, "VirtualRelease")
											if type(aY) == "function" and type(aZ) == "function" then
												aT.ClientCombat = aX
												return aX
											end
										end
									end
								end
							end
							return nil
						end
						function aT.fireServerSignal(...)
							local aU = table.pack(...)
							local aV = aT.getSignalEvent()
							if type(aV) == "table" and type(aV.ToServer) == "function" then
								return H.safeCall("SignalEvent.ToServer", aV.ToServer, table.unpack(aU, 1, aU.n))
							elseif _tf(aV) == "Instance" then
								if aV:IsA("RemoteEvent") then
									return H.safeCall(
										"SignalEvent.FireServer",
										aV.FireServer,
										aV,
										table.unpack(aU, 1, aU.n)
									)
								elseif aV:IsA("BindableEvent") then
									return H.safeCall("SignalEvent.Fire", aV.Fire, aV, table.unpack(aU, 1, aU.n))
								end
							end
							if type(aD.fireRemote) == "function" then
								local aW = _ts(aU[1] or "")
								if aW ~= "" then
									return aD.fireRemote(aW, table.unpack(aU, 2, aU.n))
								end
							end
							return _F
						end
						function aT.invokeServerSignal(...)
							local aU = table.pack(...)
							local aV = aT.getSignalFunction()
							if type(aV) == "table" and type(aV.ToServer) == "function" then
								return H.safeCall("SignalFunction.ToServer", aV.ToServer, table.unpack(aU, 1, aU.n))
							elseif _tf(aV) == "Instance" and aV:IsA("RemoteFunction") then
								return H.safeCall(
									"SignalFunction.InvokeServer",
									aV.InvokeServer,
									aV,
									table.unpack(aU, 1, aU.n)
								)
							end
							if type(aD.invokeRemote) == "function" then
								local aW = _ts(aU[1] or "")
								if aW ~= "" then
									return aD.invokeRemote(aW, table.unpack(aU, 2, aU.n))
								end
							end
							return _F, nil
						end
						function aT.fireToolMouse(aU, aV)
							local aW = _tf(aV) == "Vector3" and aV or _V3.zero
							if aT.fireServerSignal("Tool_Mouse", aU, aW) then
								return _T
							end
							if type(aD.fireRemote) == "function" then
								return aD.fireRemote("Tool_Mouse", aU, aW)
							end
							return _F
						end
						function aT.fireBlocking(aU, aV)
							local aW = H.getRoot()
							local aX = _tf(aV) == "Vector3" and aV or (aW and aW.Position) or _V3.zero
							if aT.fireServerSignal("server_skill_controller_signaler", "Blocking", aU, aX) then
								return _T
							end
							if type(aD.fireRemote) == "function" then
								return aD.fireRemote("server_skill_controller_signaler", "Blocking", aU, aX)
							end
							return _F
						end
						function aT.fireToolbarEquip(aU, aV)
							return aT.fireServerSignal("Toolbar_Equip", aU, aV)
						end
						function aT.getEquippedConfig()
							local aU = aT.getPlayerData()
							if aU then
								local aV = _tf(aU) == "Instance" and aU:FindFirstChild("Items_Config")
									or aU.Items_Config
								local eq = aV and (
										_tf(aV) == "Instance" and aV:FindFirstChild("Equipped") or aV.Equipped
									)
								if eq then
									return eq
								end
							end
							local aV = H.getCharacter()
							if aV then
								local aW = aV:FindFirstChild("Items_Config")
								local eq = aW and aW:FindFirstChild("Equipped")
								if eq then
									return eq
								end
							end
							return nil
						end
						function aT.getEquippedWeaponName()
							local aU = H.getCharacter()
							if aU then
								local aV = aU:FindFirstChild("Tool_Accessories")
								if aV then
									local aW = aV:GetAttribute("Value")
									if type(aW) == "string" and aW ~= "" then
										RT.CurrentWeaponName = aW
										return aW
									end
									for _, aX in _ip(aV:GetChildren()) do
										if aX and aX.Name ~= "" then
											RT.CurrentWeaponName = aX.Name
											return aX.Name
										end
									end
								end
								local aW = aU:FindFirstChildWhichIsA("Tool")
								if aW and aW.Name ~= "" then
									RT.CurrentWeaponName = aW.Name
									return aW.Name
								end
							end
							local eq = aT.getEquippedConfig()
							if eq and _tf(eq) == "Instance" and eq:IsA("ValueBase") then
								local aV = _ts(eq.Value)
								if aV ~= "" and aV ~= "0" then
									RT.CurrentWeaponName = aV
									return aV
								end
							end
							RT.CurrentWeaponName = "Combat"
							return "Combat"
						end
						function aT.setEquippedValue(aU)
							local eq = aT.getEquippedConfig()
							if eq and _tf(eq) == "Instance" and eq:IsA("ValueBase") then
								if eq.Value ~= aU then
									_pc(function()
										eq.Value = aU
									end)
								end
								return _T
							end
							return _F
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU = {
							Catalog = {},
							OwnedWeapons = {},
							SlotMap = {},
							ClassKeywords = {
								Fist = { "combat", "fist", "fists", "soryu", "martial", "gauntlet", "brass", "knuckle" },
								Sword = {
									"sword",
									"katana",
									"nichirin",
									"blade",
									"odachi",
									"yoru",
									"water",
									"flame",
									"thunder",
									"wind",
									"mist",
									"stone",
									"sound",
								},
								Claw = { "claw", "claws", "talon", "beast" },
								Scythe = { "scythe", "sickle", "sickles", "reaping", "nightfall" },
								Fans = { "fan", "fans", "tessen", "warfan" },
								AxeMace = { "axe", "mace", "flail", "hammer" },
								DemonArt = { "blood", "demon", "art", "bda", "temari", "arrow", "thread" },
								Breathing = {
									"breathing",
									"sun",
									"moon",
									"water",
									"flame",
									"thunder",
									"wind",
									"insect",
									"serpent",
									"love",
									"sound",
									"mist",
									"stone",
								},
							},
						}
						aS.WeaponDB = aU
						function aU.scoreStats(aV)
							if type(aV) ~= "table" then
								return 0
							end
							local aW = 0
							for aX, aY in _pr(aV) do
								local aZ = _tn(aY) or 0
								local a0 = _ts(aX)
								if _sfi(a0, "Damage", 1, _T) then
									if _sfi(a0, "Crit", 1, _T) or _sfi(a0, "Bleed", 1, _T) then
										aW += aZ * 25
									else
										aW += aZ * 10
									end
								elseif _sfi(a0, "Max Health", 1, _T) then
									aW += aZ
								elseif _sfi(a0, "Max Stamina", 1, _T) then
									aW += aZ * 0.8
								else
									aW += aZ * 5
								end
							end
							return aW
						end
						function aU.classifyWeapon(aV)
							local aW = _slw(_ts(aV or ""))
							for aX, aY in _pr(aU.ClassKeywords) do
								for _, kw in _ip(aY) do
									if _sfi(aW, kw, 1, _T) then
										return aX
									end
								end
							end
							return "Sword"
						end
						function aU.refreshCatalog()
							table.clear(aU.Catalog)
							local aV = aK and aK:FindFirstChild("CAM")
							local aW = aV and aV:FindFirstChild("Global")
							local aX = aW and aW:FindFirstChild("Collectibles")
							local aY = aX and aX:FindFirstChild("Items")
							local aZ = aT.safeRequire(aY)
							if type(aZ) == "table" then
								for a0, a1 in _pr(aZ) do
									if
										type(a1) == "table" and (a1.HasCombat or a1.EquipType == 1 or a1.EquipType == 2)
									then
										local a2 = _ts(a1.Name or a0)
										aU.Catalog[a2] = {
											Name = a2,
											EquipType = a1.EquipType,
											HasCombat = a1.HasCombat == _T,
											Stats = a1.Stats,
											Score = aU.scoreStats(a1.Stats),
											Class = aU.classifyWeapon(a2),
										}
									end
								end
							end
							return aU.Catalog
						end
						function aU.refreshOwned()
							table.clear(aU.OwnedWeapons)
							local aV = aT.getPlayerData()
							local aW = aV and (_tf(aV) == "Instance" and aV:FindFirstChild("Inventory") or aV.Inventory)
							local aX = aW and (_tf(aW) == "Instance" and aW:FindFirstChild("Inventory") or aW.Inventory)
							if aX and _tf(aX) == "Instance" then
								for _, aY in _ip(aX:GetChildren()) do
									local aZ = aU.Catalog[aY.Name]
									if
										aZ
										or _sfi(_slw(aY.Name), "sword", 1, _T)
										or _sfi(_slw(aY.Name), "katana", 1, _T)
										or _sfi(_slw(aY.Name), "claw", 1, _T)
										or _sfi(_slw(aY.Name), "scythe", 1, _T)
										or _sfi(_slw(aY.Name), "sickle", 1, _T)
										or _sfi(_slw(aY.Name), "fan", 1, _T)
										or _sfi(_slw(aY.Name), "gauntlet", 1, _T)
										or _sfi(_slw(aY.Name), "axe", 1, _T)
										or _sfi(_slw(aY.Name), "mace", 1, _T)
									then
										_tin(
											aU.OwnedWeapons,
											{
												Name = aY.Name,
												Score = aZ and aZ.Score or 10,
												Class = aZ and aZ.Class or aU.classifyWeapon(aY.Name),
												Instance = aY,
											}
										)
									end
								end
							end
							if aR and aR:FindFirstChild("Backpack") then
								for _, aY in _ip(aR.Backpack:GetChildren()) do
									if aY:IsA("Tool") then
										_tin(
											aU.OwnedWeapons,
											{
												Name = aY.Name,
												Score = (aU.Catalog[aY.Name] and aU.Catalog[aY.Name].Score) or 5,
												Class = aU.classifyWeapon(aY.Name),
												Instance = aY,
											}
										)
									end
								end
							end
							table.sort(aU.OwnedWeapons, function(a, b)
								return (a.Score or 0) > (b.Score or 0)
							end)
							return aU.OwnedWeapons
						end
						function aU.getDropdownValues()
							aU.refreshCatalog()
							aU.refreshOwned()
							local aV = { "Best Weapon", "Anything In Hand", "Fists" }
							local aW = { ["Best Weapon"] = _T, ["Anything In Hand"] = _T, ["Fists"] = _T }
							for _, w in _ip(aU.OwnedWeapons) do
								if not aW[w.Name] then
									aW[w.Name] = _T
									_tin(aV, w.Name)
								end
							end
							return aV
						end
						function aU.getBestWeaponName()
							if #aU.OwnedWeapons == 0 then
								aU.refreshOwned()
							end
							if aU.OwnedWeapons[1] then
								return aU.OwnedWeapons[1].Name
							end
							return "Combat"
						end
						function aU.findWeaponSlot(aV)
							local aW = aT.getClientCombatModule()
							if type(aW) == "table" and type(aW.itemOnSlot) == "function" then
								for aX = 1, 9 do
									local ok, aY = _pc(aW.itemOnSlot, aX)
									if ok and aY and _ts(aY) == _ts(aV) then
										return aX
									end
								end
							end
							return nil
						end
						function aU.ensureWeaponEquipped(aV, aW)
							local aX = aT.getEquippedWeaponName()
							local aY = aV or H.getFlag("KillAuraWeapon", "Best Weapon")
							if aY == "Anything In Hand" or aY == "Combat" then
								RT.CurrentWeaponClass = aU.classifyWeapon(aX)
								return aX
							end
							if aY == "Fists" then
								if aX ~= "Combat" and aX ~= "Fists" then
									if H.nowClock() - (RT.LastWeaponEquipAt or 0) >= 0.35 then
										RT.LastWeaponEquipAt = H.nowClock()
										aT.setEquippedValue(0)
										local aZ = H.getCharacter()
										local a0 = H.getHumanoid(aZ)
										if a0 then
											_pc(a0.UnequipTools, a0)
										end
									end
								end
								RT.CurrentWeaponClass = "Fist"
								return "Combat"
							end
							local aZ = aY
							if aY == "Best Weapon" then
								aZ = aU.getBestWeaponName()
							end
							if aZ and aZ ~= "" and aZ ~= "Combat" and aZ ~= aX then
								local a0 = _tn(aW)
								if (not a0 or a0 == 0) and H.nowClock() - (RT.LastWeaponEquipAt or 0) >= 0.45 then
									RT.LastWeaponEquipAt = H.nowClock()
									local a1 = aU.findWeaponSlot(aZ)
									if a1 then
										aT.fireToolbarEquip(a1, aZ)
									else
										aT.fireToolbarEquip(1, aZ)
									end
									if aR and aR:FindFirstChild("Backpack") then
										local a2 = aR.Backpack:FindFirstChild(aZ)
										local a3 = H.getHumanoid()
										if a2 and a2:IsA("Tool") and a3 then
											_pc(a3.EquipTool, a3, a2)
										end
									end
								end
							end
							local a0 = aT.getEquippedWeaponName()
							RT.CurrentWeaponClass = aU.classifyWeapon(a0)
							return a0
						end
						aU.refreshCatalog()
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = { BossSet = {} }
						aS.TargetEngine = aT
						for _, aU in _ip(aD.BOSS_LIST or {}) do
							if aU ~= "All Bosses" then
								aT.BossSet[_slw(aU)] = _T
							end
						end
						function aT.isValidTargetModel(aU)
							if not aU or not aU.Parent or not aU:IsA("Model") then
								return _F, nil, nil
							end
							local aV = H.getCharacter()
							if aV and aU == aV then
								return _F, nil, nil
							end
							local aW = aU:FindFirstChildOfClass("Humanoid")
							local aX = aU:FindFirstChild("HumanoidRootPart")
								or aU:FindFirstChild("Torso")
								or aU:FindFirstChild("UpperTorso")
							if
								not aW
								or not aW.Parent
								or aW.Health <= 0
								or aW.MaxHealth <= 0
								or not aX
								or not aX.Parent
							then
								return _F, nil, nil
							end
							if aU:GetAttribute("Friendly") == _T or aU:GetAttribute("SafeZone") == _T then
								return _F, nil, nil
							end
							return _T, aW, aX
						end
						function aT.isBossModel(aU)
							if not aU then
								return _F
							end
							if aU:GetAttribute("BossTag") or aU:GetAttribute("IsBoss") then
								return _T
							end
							local aV = _slw(aU.Name)
							if aT.BossSet[aV] then
								return _T
							end
							if _sfi(aV, "trainee", 1, _T) or _sfi(aV, "boss", 1, _T) then
								return _T
							end
							return _F
						end
						function aT.collectEnemyModels(aU, aV)
							local aW = {}
							local aX = {}
							local aY = H.getCharacter()
							if aU then
								local aZ = workspace:FindFirstChild("Humanoids")
								if aZ then
									local a0 = aZ:FindFirstChild("Regions")
									if a0 then
										for _, a1 in _ip(a0:GetChildren()) do
											local a2 = a1:FindFirstChild("ActiveNpcs")
											if a2 then
												for _, a3 in _ip(a2:GetChildren()) do
													if a3:IsA("Model") then
														if not aX[a3] then
															aX[a3] = _T
															local ok, a4, a5 = aT.isValidTargetModel(a3)
															if ok and not aJ:GetPlayerFromCharacter(a3) then
																_tin(
																	aW,
																	{ model = a3, hum = a4, root = a5, isPlayer = _F }
																)
															end
														end
													else
														local a4 = a3:FindFirstChildWhichIsA("Model")
														if a4 and not aX[a4] then
															aX[a4] = _T
															local ok, a5, a6 = aT.isValidTargetModel(a4)
															if ok and not aJ:GetPlayerFromCharacter(a4) then
																_tin(
																	aW,
																	{ model = a4, hum = a5, root = a6, isPlayer = _F }
																)
															end
														end
													end
												end
											end
										end
									end
									for _, a1 in _ip(aZ:GetChildren()) do
										if
											a1:IsA("Model")
											and not aX[a1]
											and a1 ~= aY
											and not aJ:GetPlayerFromCharacter(a1)
										then
											aX[a1] = _T
											local ok, a2, a3 = aT.isValidTargetModel(a1)
											if ok then
												_tin(aW, { model = a1, hum = a2, root = a3, isPlayer = _F })
											end
										end
									end
								end
								for _, a0 in _ip({ "Mobs", "Enemies", "Live", "PveEnemy" }) do
									local a1 = workspace:FindFirstChild(a0)
									if a1 then
										for _, m in _ip(a1:GetChildren()) do
											if m:IsA("Model") and not aX[m] and not aJ:GetPlayerFromCharacter(m) then
												aX[m] = _T
												local ok, a2, a3 = aT.isValidTargetModel(m)
												if ok then
													_tin(aW, { model = m, hum = a2, root = a3, isPlayer = _F })
												end
											end
										end
									end
								end
								if #aW == 0 and type(aD.getMobModels) == "function" then
									local a0 = H.nowClock()
									if a0 - (RT.LastTargetCacheAt or 0) >= 0.45 then
										RT.LastTargetCacheAt = a0
										RT.CachedMobs = aD.getMobModels() or {}
									end
									for _, m in _ip(RT.CachedMobs or {}) do
										if not aX[m] then
											aX[m] = _T
											local ok, a1, a2 = aT.isValidTargetModel(m)
											if ok then
												_tin(aW, { model = m, hum = a1, root = a2, isPlayer = _F })
											end
										end
									end
								end
							end
							if aV and aJ then
								for _, aZ in _ip(aJ:GetPlayers()) do
									if aZ ~= aR and aZ.Character and not aX[aZ.Character] then
										aX[aZ.Character] = _T
										local ok, a0, a1 = aT.isValidTargetModel(aZ.Character)
										if ok then
											_tin(
												aW,
												{ model = aZ.Character, hum = a0, root = a1, isPlayer = _T, player = aZ }
											)
										end
									end
								end
							end
							return aW
						end
						function aT.getTargetsInRange(aU, aV, aW, aX)
							local aY = H.getRoot()
							if not aY then
								return {}
							end
							local aZ = _tn(aU) or 28
							local a0 = aT.collectEnemyModels(aV, aW)
							local a1 = {}
							local a2 = aY.Position
							for _, a3 in _ip(a0) do
								local a4 = (a3.root.Position - a2).Magnitude
								if a4 <= aZ then
									a3.dist = a4
									a3.isBoss = aT.isBossModel(a3.model)
									_tin(a1, a3)
								end
							end
							local a3 = aX or "Nearest"
							table.sort(a1, function(a, b)
								if a3 == "LowestHP" then
									if a.hum.Health ~= b.hum.Health then
										return a.hum.Health < b.hum.Health
									end
								elseif a3 == "HighestMaxHP" then
									if a.hum.MaxHealth ~= b.hum.MaxHealth then
										return a.hum.MaxHealth > b.hum.MaxHealth
									end
								elseif a3 == "BossFirst" then
									if a.isBoss ~= b.isBoss then
										return a.isBoss
									end
								end
								return a.dist < b.dist
							end)
							return a1
						end
						function aT.computeAimCFrame(aU, aV, aW, aX, aY, aZ)
							if not aU then
								return nil
							end
							local a0 = aU.Position
							local d = _tn(aW) or 6
							local a1 = _vn(_tn(aX) or 0, _tn(aY) or 0, _tn(aZ) or 0)
							local a2
							if aV == "Below" then
								a2 = _vn(a0.X, a0.Y - d, a0.Z)
							elseif aV == "Above" then
								a2 = _vn(a0.X, a0.Y + d, a0.Z)
							elseif aV == "In Front" then
								a2 = a0 + aU.CFrame.LookVector * d
							else
								a2 = a0 - aU.CFrame.LookVector * d
							end
							return _CF.lookAt(a2 + a1, a0)
						end
						function aT.hasLineOfSight(aU, aV, aW)
							local aX = H.getCharacter()
							local aY = {}
							if aX then
								_tin(aY, aX)
							end
							if aW then
								_tin(aY, aW)
							end
							local rp = _RP.new()
							rp.FilterType = Enum.RaycastFilterType.Exclude
							rp.FilterDescendantsInstances = aY
							local aZ = aV - aU
							if aZ.Magnitude <= 0.1 then
								return _T
							end
							local a0 = workspace:Raycast(aU, aZ, rp)
							return a0 == nil
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU = aS.WeaponDB
						local aV = aS.TargetEngine
						local aW = {
							StyleProfiles = {
								Fist = { maxCombo = 5, holdSec = 0.03, baseInterval = 0.12, reachPad = 2 },
								Sword = { maxCombo = 5, holdSec = 0.04, baseInterval = 0.14, reachPad = 4 },
								Claw = { maxCombo = 5, holdSec = 0.03, baseInterval = 0.11, reachPad = 3 },
								Scythe = { maxCombo = 5, holdSec = 0.05, baseInterval = 0.16, reachPad = 5 },
								Fans = { maxCombo = 5, holdSec = 0.04, baseInterval = 0.13, reachPad = 4 },
								AxeMace = { maxCombo = 4, holdSec = 0.05, baseInterval = 0.17, reachPad = 4 },
								DemonArt = { maxCombo = 5, holdSec = 0.03, baseInterval = 0.13, reachPad = 5 },
								Breathing = { maxCombo = 5, holdSec = 0.04, baseInterval = 0.14, reachPad = 5 },
							},
						}
						aS.KillAuraEngine = aW
						function aW.isCombatBlockedByState()
							if RT.SkyHealing or RT.GinzoTrip then
								return _T
							end
							if getgenv and (getgenv()._zhGinzoTrip or getgenv()._skyHealing) then
								return _T
							end
							local aX = H.nowClock()
							if aX < (RT.PauseAttacksUntil or 0) then
								return _T
							end
							if H.getFlag("KillAuraSafeSwing", _T) then
								local aY = H.getCharacter()
								if aY then
									if
										aY:FindFirstChild("Stun")
										or aY:FindFirstChild("Stunned")
										or aY:FindFirstChild("BlockBreak")
									then
										return _T
									end
									if aY:GetAttribute("Blocking") == _T or aY:GetAttribute("Stunned") == _T then
										return _T
									end
								end
							end
							return _F
						end
						function aW.faceTargetHorizontally(aX, aY)
							if not aX or not aY then
								return
							end
							local p = aX.Position
							local tp = aY.Position
							local aZ = _vn(tp.X, p.Y, tp.Z)
							if (aZ - p).Magnitude > 0.15 then
								aX.CFrame = _CF.lookAt(p, aZ)
							end
						end
						function aW.installManualMouseBlocker(aX)
							if not aX then
								return
							end
							if RT.NamecallHookInstalled then
								return
							end
							if
								type(hookmetamethod) ~= "function"
								or type(getnamecallmethod) ~= "function"
								or type(checkcaller) ~= "function"
							then
								return
							end
							local aY = aT.getSignalEvent()
							local ok, aZ = _pc(hookmetamethod, game, "__namecall", function(self, ...)
								if H.getFlag("KillAuraBlockManualMouse", _F) and not checkcaller() then
									local a0 = getnamecallmethod()
									if a0 == "FireServer" and aY and self == aY then
										local a1 = ...
										if a1 == "Tool_Mouse" then
											return nil
										end
									end
								end
								if RT.OriginalNamecall then
									return RT.OriginalNamecall(self, ...)
								end
								return nil
							end)
							if ok and type(aZ) == "function" then
								RT.OriginalNamecall = aZ
								RT.NamecallHookInstalled = _T
							end
						end
						function aW.releaseClientCombat()
							local aX = aT.getClientCombatModule()
							if type(aX) == "table" then
								if type(aX.release) == "function" then
									_pc(aX.release)
								end
								if type(aX.VirtualRelease) == "function" then
									_pc(aX.VirtualRelease, "Combat")
								end
							end
						end
						function aW.dispatchComboSwing(aX, aY)
							local aZ = H.getRoot()
							if not aZ or not aX or not aX.root then
								return _F
							end
							local a0 = aX.root.Position
							local a1 = aU.ensureWeaponEquipped(H.getFlag("KillAuraWeapon", "Best Weapon"), aY - 1)
							local a2 = aU.classifyWeapon(a1)
							local a3 = aW.StyleProfiles[a2] or aW.StyleProfiles.Sword
							local a4 = a3.maxCombo or 5
							RT.CurrentWeaponName = a1
							RT.CurrentWeaponClass = a2
							RT.CurrentComboPayloadIndex = ((aY - 1) % a4) + 1
							if H.getFlag("KillAuraFaceTarget", _T) then
								aW.faceTargetHorizontally(aZ, aX.root)
							end
							local a5 = a0
							if
								(a5 - aZ.Position).Magnitude
								> (_tn(H.getFlag("KillAuraRange", 28)) or 28) + (a3.reachPad or 3)
							then
								return _F
							end
							if not aT.fireToolMouse("Down", a5) then
								aT.fireToolMouse("Down", _V3.zero)
							end
							local a6 = aT.getClientCombatModule()
							if type(a6) == "table" and type(a6.VirtualPress) == "function" then
								_pc(a6.VirtualPress, "Combat")
							end
							local a7 = _mc(_tn(H.getFlag("KillAuraComboPause", a3.holdSec)) or a3.holdSec, 0.01, 0.2)
							_tkd(a7, function()
								if S.Unloaded then
									return
								end
								aT.fireToolMouse("Up", _V3.zero)
								if type(a6) == "table" and type(a6.VirtualRelease) == "function" then
									_pc(a6.VirtualRelease, "Combat")
								end
							end)
							return _T
						end
						function aW.step()
							if not H.isLocalAlive() then
								return
							end
							local aX = H.getFlag("KillAuraEnabled", _F) or H.getFlag("KillAura", _F)
							local aY = H.getFlag("AutoM1", _F)
							local aZ = H.nowClock()
							if aX then
								if aW.isCombatBlockedByState() then
									aW.releaseClientCombat()
									return
								end
								local a0 = _tn(H.getFlag("KASpeed", 0.14)) or 0.14
								local a1 = a0 > 5 and (a0 / 1000) or a0
								a1 = _mc(a1, 0.05, 1.0)
								if aZ - (RT.LastSwingAt or 0) < _mx(a1, 0.06) then
									return
								end
								local a2 = _tn(H.getFlag("KillAuraRange", 28)) or 28
								local a3 = H.getFlag("KillAuraMobs", _T)
								local a4 = H.getFlag("KillAuraPlayers", _F)
								local a5 = H.getFlag("KillAuraMode", "Nearest")
								local a6 = aV.getTargetsInRange(a2, a3, a4, a5)
								if #a6 == 0 then
									RT.ActiveTarget = nil
									return
								end
								RT.LastSwingAt = aZ
								RT.ComboStep = (RT.ComboStep or 0) + 1
								if RT.ComboStep > 5 then
									RT.ComboStep = 1
								end
								local a7 = _mc(_mf(_tn(H.getFlag("KillAuraMaxTargets", 3)) or 3), 1, 8)
								local a8 = _mn(#a6, a7)
								RT.ActiveTarget = a6[1]
								for i = 1, a8 do
									aW.dispatchComboSwing(a6[i], RT.ComboStep)
								end
							elseif aY then
								if aW.isCombatBlockedByState() then
									return
								end
								if aZ - (RT.LastAutoM1At or 0) < 0.14 then
									return
								end
								RT.LastAutoM1At = aZ
								RT.ComboStep = ((RT.ComboStep or 0) % 5) + 1
								if not aT.fireToolMouse("Down", _V3.zero) then
									if aP then
										H.safeCall("AutoM1.VU", function()
											aP:CaptureController()
											aP:Button1Down(_v2(0, 0))
											_tkd(0.02, function()
												_pc(function()
													aP:Button1Up(_v2(0, 0))
												end)
											end)
										end)
									end
								else
									_tkd(0.03, function()
										if not S.Unloaded then
											aT.fireToolMouse("Up", _V3.zero)
										end
									end)
								end
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU = aS.TargetEngine
						local aV = {
							AttackAnimPatterns = {
								"slash",
								"swing",
								"m1",
								"combo",
								"punch",
								"kick",
								"strike",
								"heavy",
								"thrust",
								"lunge",
								"cleave",
								"bite",
								"claw",
								"scythe",
								"fan",
								"breathing",
								"blood",
								"art",
								"skill",
								"rush",
								"slam",
								"grab",
							},
							HeavyDodgePatterns = {
								"heavy",
								"guardbreak",
								"blockbreak",
								"unblockable",
								"slam",
								"grab",
								"ult",
								"final",
							},
							BoundAnimators = _sm({}, { __mode = "k" }),
							ActiveThreats = {},
						}
						aS.BlockParryEngine = aV
						function aV.matchesPatternList(aW, aX)
							local aY = _slw(_ts(aW or ""))
							if aY == "" then
								return _F
							end
							for _, aZ in _ip(aX) do
								if _sfi(aY, aZ, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function aV.setBlockState(aW)
							local aX = H.getRoot()
							local aY = aX and aX.Position or _V3.zero
							if aW then
								if not RT.HoldingBlock then
									RT.HoldingBlock = _T
									aT.fireBlocking("Hold", aY)
								end
							else
								if RT.HoldingBlock then
									RT.HoldingBlock = _F
									aT.fireBlocking("UnHold", aY)
									aT.fireBlocking("Cancel", aY)
								end
							end
						end
						function aV.triggerParryWindow(aW)
							local aX = H.nowClock()
							local aY = (_tn(H.getFlag("AutoParryCooldownMs", 350)) or 350) / 1000
							if aX - (RT.LastParryAt or 0) < aY then
								return _F
							end
							if aW and H.getFlag("AutoDodge", _F) then
								return aV.triggerDodge()
							end
							RT.LastParryAt = aX
							local aZ = _mc((_tn(H.getFlag("AutoParryHoldMs", 280)) or 280) / 1000, 0.08, 0.85)
							RT.ParryActiveUntil = aX + aZ
							if H.getFlag("ParryPauseForM1", _T) then
								RT.PauseAttacksUntil = aX + aZ + 0.04
							end
							aV.setBlockState(_T)
							_tkd(aZ, function()
								if S.Unloaded then
									return
								end
								if
									H.nowClock() >= (RT.ParryActiveUntil or 0) - 0.01 and not H.getFlag("AutoBlock", _F)
								then
									aV.setBlockState(_F)
								end
							end)
							return _T
						end
						function aV.triggerDodge(aW)
							local aX = H.nowClock()
							local aY = (_tn(H.getFlag("AutoDodgeCooldownMs", 950)) or 950) / 1000
							if aX - (RT.LastDodgeAt or 0) < aY then
								return _F
							end
							local aZ = H.getRoot()
							local a0 = H.getHumanoid()
							if not aZ or not a0 or a0.Health <= 0 then
								return _F
							end
							RT.LastDodgeAt = aX
							RT.PauseAttacksUntil = _mx(RT.PauseAttacksUntil or 0, aX + 0.14)
							local a1 = _ts(H.getFlag("AutoDodgeKey", "Q"))
							local a2 = Enum.KeyCode[a1] or Enum.KeyCode.Q
							if aQ then
								H.safeCall("AutoDodge.KeyTap", function()
									aQ:SendKeyEvent(_T, a2, _F, game)
									_tkd(0.05, function()
										_pc(function()
											aQ:SendKeyEvent(_F, a2, _F, game)
										end)
									end)
								end)
							end
							if H.getFlag("AutoDodgeImpulse", _T) then
								local a3
								if aW and aW.Parent then
									local a4 = aZ.Position - aW.Position
									local a5 = _vn(a4.X, 0, a4.Z)
									if a5.Magnitude > 0.1 then
										a3 = a5.Unit
									end
								end
								if not a3 then
									a3 = -aZ.CFrame.LookVector
								end
								local a4 = _vn(-a3.Z, 0, a3.X)
								local a5 = (a3 * 0.75 + a4 * 0.45).Unit
								aZ.AssemblyLinearVelocity =
									_vn(a5.X * 62, _mx(aZ.AssemblyLinearVelocity.Y, 8), a5.Z * 62)
							end
							return _T
						end
						function aV.registerThreat(aW, aX, aY)
							if not aW or not aW.Parent then
								return
							end
							local aZ = H.nowClock()
							aV.ActiveThreats[aW] = {
								model = aW,
								trackName = _ts(aX or "Attack"),
								isHeavy = aY == _T,
								startedAt = aZ,
								expiresAt = aZ + 0.65,
							}
						end
						function aV.bindCharacterThreat(aW)
							if not aW or not aW.Parent or aW == H.getCharacter() then
								return
							end
							local aX = aW:FindFirstChildOfClass("Humanoid")
							local aY = aX and aX:FindFirstChildOfClass("Animator")
							if not aY or aV.BoundAnimators[aY] then
								return
							end
							aV.BoundAnimators[aY] = _T
							local aZ = aY.AnimationPlayed:Connect(function(a0)
								if S.Unloaded or not aW.Parent then
									return
								end
								if not H.getFlag("AutoParry", _F) and not H.getFlag("AutoDodge", _F) then
									return
								end
								local a1 = (a0 and a0.Name) or ""
								local a2 = (a0 and a0.Animation and a0.Animation.AnimationId) or ""
								local a3 = aV.matchesPatternList(a1, aV.HeavyDodgePatterns)
								local a4 = a3
									or aV.matchesPatternList(a1, aV.AttackAnimPatterns)
									or aV.matchesPatternList(a2, aV.AttackAnimPatterns)
								if
									not a4
									and a0
									and a0.Priority
									and a0.Priority.Value >= Enum.AnimationPriority.Action.Value
								then
									a4 = _T
								end
								if a4 then
									aV.registerThreat(aW, a1, a3)
								end
							end)
							_tin(aS.TargetConns, aZ)
						end
						function aV.clearBlockStun()
							local aW = H.getCharacter()
							local aX = H.getHumanoid(aW)
							if not aW or not aX then
								return
							end
							for _, aY in _ip({
								"BlockBreak",
								"GuardBreak",
								"BlockStun",
								"BlockingStun",
								"Stun",
								"Stunned",
								"Slow",
								"AttackSlow",
							}) do
								local aZ = aW:FindFirstChild(aY)
								if
									aZ
									and (
										aZ:IsA("BoolValue")
										or aZ:IsA("NumberValue")
										or aZ:IsA("IntValue")
										or aZ:IsA("Folder")
										or aZ:IsA("StringValue")
									)
								then
									if aZ:IsA("BoolValue") then
										aZ.Value = _F
									else
										_pc(aZ.Destroy, aZ)
									end
								end
								if aW:GetAttribute(aY) ~= nil then
									_pc(aW.SetAttribute, aW, aY, _F)
								end
							end
							if aX.WalkSpeed < 16 and not H.getFlag("AutoBlock", _F) then
								local aY = H.getFlag("Speedhack", _F) and (_tn(H.getFlag("SpeedhackSpeed", 38)) or 38)
									or 16
								aX.WalkSpeed = aY
							end
						end
						function aV.step()
							if not H.isLocalAlive() then
								if RT.HoldingBlock then
									RT.HoldingBlock = _F
								end
								return
							end
							local aW = H.nowClock()
							local aX = H.getRoot()
							if H.getFlag("AntiBlockStun", _F) then
								aV.clearBlockStun()
							end
							if H.getFlag("AutoBlock", _F) then
								if aW - (RT.LastBlockRefreshAt or 0) >= 0.45 then
									RT.LastBlockRefreshAt = aW
									RT.HoldingBlock = _F
									aV.setBlockState(_T)
								end
								return
							elseif RT.HoldingBlock and aW >= (RT.ParryActiveUntil or 0) then
								aV.setBlockState(_F)
							end
							local aY = H.getFlag("AutoParry", _F)
							local aZ = H.getFlag("AutoDodge", _F)
							if not aY and not aZ then
								return
							end
							if aW - (RT.LastThreatScanAt or 0) >= 0.35 then
								RT.LastThreatScanAt = aW
								local a0 = aU.getTargetsInRange(
									(_tn(H.getFlag("AutoParryRange", 26)) or 26) + 25,
									H.getFlag("AutoParryMobs", _T),
									H.getFlag("AutoParryPlayers", _T),
									"Nearest"
								)
								for _, t in _ip(a0) do
									aV.bindCharacterThreat(t.model)
								end
							end
							local a0 = _tn(H.getFlag("AutoParryRange", 26)) or 26
							local a1 = (_tn(H.getFlag("AutoParryWindowMs", 260)) or 260) / 1000
							for a2, a3 in _pr(aV.ActiveThreats) do
								if not a2 or not a2.Parent or aW > a3.expiresAt then
									aV.ActiveThreats[a2] = nil
								else
									local ok, _, a4 = aU.isValidTargetModel(a2)
									if ok and a4 and aX then
										local a5 = (a4.Position - aX.Position).Magnitude
										if a5 <= a0 then
											local a6 = aX.Position - a4.Position
											local a7 = a6.Magnitude > 0.1 and a4.CFrame.LookVector:Dot(a6.Unit) or 1
											if a7 >= 0.15 and (aW - a3.startedAt) <= a1 then
												if a3.isHeavy and aZ then
													if aV.triggerDodge(a4) then
														aV.ActiveThreats[a2] = nil
														break
													end
												elseif aY then
													if aV.triggerParryWindow(a3.isHeavy) then
														aV.ActiveThreats[a2] = nil
														break
													end
												elseif aZ then
													if aV.triggerDodge(a4) then
														aV.ActiveThreats[a2] = nil
														break
													end
												end
											end
										end
									else
										aV.ActiveThreats[a2] = nil
									end
								end
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU = {}
						aS.StaminaEngine = aU
						function aU.scanGCStaminaTables()
							if type(getgc) ~= "function" then
								return
							end
							local ok, aV = _pc(getgc, _T)
							if not ok or type(aV) ~= "table" then
								return
							end
							for _, aW in _ip(aV) do
								if type(aW) == "table" then
									local aX = _rg(aW, "CurrentStamina")
									local aY = _rg(aW, "MaxClimbTime")
									local aZ = _rg(aW, "StaminaDrain")
									if type(aX) == "number" or type(aY) == "number" then
										RT.StaminaObjects[aW] = _T
										if type(aY) == "number" and RT.ClimbMaxBackups[aW] == nil and aY < 1000 then
											RT.ClimbMaxBackups[aW] = aY
										end
									end
									if type(aZ) == "number" and RT.StaminaDrainBackups[aW] == nil then
										RT.StaminaDrainBackups[aW] = aZ
									end
								end
							end
						end
						function aU.applyValueLock(aV, aW, aX)
							if not aV then
								return
							end
							for _, aY in _ip(aW) do
								local aZ = aV:FindFirstChild(aY)
								if aZ and aZ:IsA("ValueBase") and type(aZ.Value) == "number" then
									local a0 = aX
									if type(a0) ~= "number" then
										local a1 = aV:FindFirstChild("Max" .. aY)
											or aV:FindFirstChild("MaxStamina")
											or aV:FindFirstChild("MaxBreathing")
										a0 = (a1 and a1:IsA("ValueBase") and _tn(a1.Value)) or 100
									end
									if aZ.Value < a0 then
										_pc(function()
											aZ.Value = a0
										end)
									end
								end
								local a0 = aV:GetAttribute(aY)
								if type(a0) == "number" then
									local a1 = _tn(aV:GetAttribute("Max" .. aY)) or 100
									if a0 < a1 then
										_pc(aV.SetAttribute, aV, aY, a1)
									end
								end
							end
						end
						function aU.restoreStaminaTables()
							for aV, aW in _pr(RT.ClimbMaxBackups) do
								if type(aV) == "table" and _rg(aV, "MaxClimbTime") ~= nil then
									_pc(function()
										aV.MaxClimbTime = aW
									end)
								end
							end
							for aV, aW in _pr(RT.StaminaDrainBackups) do
								if type(aV) == "table" and _rg(aV, "StaminaDrain") ~= nil then
									_pc(function()
										aV.StaminaDrain = aW
									end)
								end
							end
						end
						function aU.getBreathingRatio()
							local aV = H.getCharacter()
							local aW = aT.getPlayerData()
							local aX = { aR, aV, _tf(aW) == "Instance" and aW or nil }
							for _, c in _ip(aX) do
								if c then
									for _, aY in _ip({
										"Breathing",
										"Breath",
										"CurrentBreath",
										"CurrentBreathing",
										"BreathBar",
									}) do
										local aZ = c:FindFirstChild(aY)
										if aZ and aZ:IsA("ValueBase") and type(aZ.Value) == "number" then
											local a0 = c:FindFirstChild("Max" .. aY)
												or c:FindFirstChild("MaxBreathing")
												or c:FindFirstChild("MaxBreath")
											local a1 = (a0 and a0:IsA("ValueBase") and _tn(a0.Value)) or 100
											if a1 > 0 then
												return (aZ.Value / a1) * 100, aZ.Value, a1
											end
										end
										local a0 = c:GetAttribute(aY)
										if type(a0) == "number" then
											local a1 = _tn(c:GetAttribute("Max" .. aY))
												or _tn(c:GetAttribute("MaxBreathing"))
												or 100
											if a1 > 0 then
												return (a0 / a1) * 100, a0, a1
											end
										end
									end
								end
							end
							return 100, 100, 100
						end
						function aU.step()
							local aV = H.getFlag("InfStamina", _F)
							local aW = H.getFlag("InfClimb", _F)
							local aX = H.getFlag("InfHorseStamina", _F)
							local aY = H.getFlag("InfBreathing", _F)
							local aZ = H.getFlag("AutoBreathCharge", _F)
							if not (aV or aW or aX or aY or aZ) then
								return
							end
							local a0 = H.nowClock()
							if (aV or aW) and a0 - (RT.LastStaminaScanAt or 0) >= 2.0 then
								RT.LastStaminaScanAt = a0
								aU.scanGCStaminaTables()
							end
							if aV or aW then
								for a1 in _pr(RT.StaminaObjects) do
									if type(a1) == "table" then
										if aV and type(_rg(a1, "CurrentStamina")) == "number" then
											local a2 = _tn(_rg(a1, "MaxStamina")) or 100
											if a1.CurrentStamina < a2 then
												a1.CurrentStamina = a2
											end
										end
										if aV and type(_rg(a1, "StaminaDrain")) == "number" then
											a1.StaminaDrain = 0
										end
										if aW and type(_rg(a1, "MaxClimbTime")) == "number" then
											a1.MaxClimbTime = 999999
										end
									end
								end
							end
							local a1 = H.getCharacter()
							local a2 = aT.getPlayerData()
							if aV then
								local a3 = { "Stamina", "CurrentStamina", "Energy" }
								aU.applyValueLock(aR, a3)
								aU.applyValueLock(a1, a3)
								if _tf(a2) == "Instance" then
									aU.applyValueLock(a2, a3)
								end
							end
							if aX then
								local a3 = { "HorseStamina", "MountStamina", "CurrentStamina", "Stamina" }
								aU.applyValueLock(aR, { "HorseStamina", "MountStamina" })
								if a1 then
									local a4 = a1:FindFirstChild("Horse") or a1:FindFirstChildWhichIsA("Model")
									if a4 and _sfi(_slw(a4.Name), "horse", 1, _T) then
										aU.applyValueLock(a4, a3)
									end
								end
							end
							if aY then
								local a3 = {
									"Breathing",
									"Breath",
									"CurrentBreath",
									"CurrentBreathing",
									"BreathBar",
									"DemonEnergy",
								}
								aU.applyValueLock(aR, a3)
								aU.applyValueLock(a1, a3)
								if _tf(a2) == "Instance" then
									aU.applyValueLock(a2, a3)
								end
								for a4 in _pr(RT.StaminaObjects) do
									if type(a4) == "table" then
										if type(_rg(a4, "CurrentBreathing")) == "number" then
											a4.CurrentBreathing = _tn(_rg(a4, "MaxBreathing")) or 100
										end
										if type(_rg(a4, "Breathing")) == "number" then
											a4.Breathing = _tn(_rg(a4, "MaxBreathing")) or 100
										end
									end
								end
							elseif aZ and H.isLocalAlive() then
								local a3 = aU.getBreathingRatio()
								local a4 = _tn(H.getFlag("AutoBreathBelowPct", 45)) or 45
								if a3 < a4 and a0 - (RT.LastBreathChargeAt or 0) >= 1.25 then
									RT.LastBreathChargeAt = a0
									local a5 = _ts(H.getFlag("AutoBreathKey", "G"))
									local a6 = Enum.KeyCode[a5] or Enum.KeyCode.G
									if aQ then
										H.safeCall("AutoBreath.Hold", function()
											aQ:SendKeyEvent(_T, a6, _F, game)
											_tkd(0.55, function()
												_pc(function()
													aQ:SendKeyEvent(_F, a6, _F, game)
												end)
											end)
										end)
									end
								end
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.TargetEngine
						local aU = {
							WeaponPartKeywords = {
								"hitbox",
								"blade",
								"edge",
								"hit",
								"damage",
								"handle",
								"tip",
								"slash",
								"fist",
								"claw",
								"scythe",
								"fan",
							},
							LimbNames = { "RightHand", "LeftHand", "Right Arm", "Left Arm", "RightLowerArm", "LeftLowerArm" },
						}
						aS.ReachEngine = aU
						function aU.backupPart(aV, aW)
							if not aV or aW[aV] then
								return
							end
							aW[aV] = {
								Size = aV.Size,
								Transparency = aV.Transparency,
								CanCollide = aV.CanCollide,
								Massless = aV.Massless,
							}
						end
						function aU.restoreStore(aV)
							for aW, aX in _pr(aV) do
								if aW and aW.Parent then
									_pc(function()
										aW.Size = aX.Size
										aW.Transparency = aX.Transparency
										aW.CanCollide = aX.CanCollide
										aW.Massless = aX.Massless
										local aY = aW:FindFirstChild("_KH_PS2_ReachBox")
										if aY then
											aY:Destroy()
										end
									end)
								end
								aV[aW] = nil
							end
						end
						function aU.applyPartReach(aV, aW, aX, aY, aZ)
							if not aV or not aV:IsA("BasePart") then
								return
							end
							aU.backupPart(aV, aZ)
							if aV.Size ~= aW then
								aV.Size = aW
							end
							aV.CanCollide = _F
							aV.Massless = _T
							if aX then
								local a0 = aV:FindFirstChild("_KH_PS2_ReachBox")
								if not a0 then
									a0 = _iw("SelectionBox")
									a0.Name = "_KH_PS2_ReachBox"
									a0.LineThickness = 0.04
									a0.SurfaceTransparency = 0.82
									a0.Adornee = aV
									a0.Parent = aV
								end
								a0.Color3 = aY
								a0.SurfaceColor3 = aY
							else
								local a0 = aV:FindFirstChild("_KH_PS2_ReachBox")
								if a0 then
									a0:Destroy()
								end
							end
						end
						function aU.collectWeaponHitboxParts(aV)
							local aW = {}
							if not aV then
								return aW
							end
							for _, aX in _ip(aV:GetChildren()) do
								if aX:IsA("Tool") or aX:IsA("Model") or aX.Name == "Tool_Accessories" then
									for _, aY in _ip(aX:GetDescendants()) do
										if aY:IsA("BasePart") then
											local aZ = _slw(aY.Name)
											for _, kw in _ip(aU.WeaponPartKeywords) do
												if _sfi(aZ, kw, 1, _T) then
													_tin(aW, aY)
													break
												end
											end
										end
									end
								end
							end
							if #aW == 0 then
								for _, aX in _ip(aU.LimbNames) do
									local aY = aV:FindFirstChild(aX)
									if aY and aY:IsA("BasePart") then
										_tin(aW, aY)
									end
								end
							end
							return aW
						end
						function aU.step()
							local aV = H.getFlag("HitboxReach", _F)
							local aW = H.getFlag("EnemyHurtboxExpand", _F)
							if not aV and next(RT.HitboxBackups) ~= nil then
								aU.restoreStore(RT.HitboxBackups)
							end
							if not aW and next(RT.HurtboxBackups) ~= nil then
								aU.restoreStore(RT.HurtboxBackups)
							end
							if not aV and not aW then
								return
							end
							if not H.isLocalAlive() then
								return
							end
							local aX = H.nowClock()
							if aX - (RT.LastReachScanAt or 0) < 0.2 then
								return
							end
							RT.LastReachScanAt = aX
							local aY = H.getFlag("HitboxShowVisual", _F)
							local aZ = H.getFlag("HitboxVisualColor", _cr(255, 95, 95))
							if aV then
								local a0 = H.getCharacter()
								local a1 = _mc(_tn(H.getFlag("HitboxReachSize", 14)) or 14, 2, 45)
								local a2 = _vn(a1, a1, a1)
								for _, a3 in _ip(aU.collectWeaponHitboxParts(a0)) do
									aU.applyPartReach(a3, a2, aY, aZ, RT.HitboxBackups)
								end
							end
							if aW then
								local a0 = _mc(_tn(H.getFlag("EnemyHurtboxSize", 10)) or 10, 2, 35)
								local a1 = _vn(a0, a0, a0)
								local a2 = {}
								local a3 = aT.getTargetsInRange(120, _T, H.getFlag("KillAuraPlayers", _F), "Nearest")
								for _, t in _ip(a3) do
									if t.root and t.root:IsA("BasePart") then
										a2[t.root] = _T
										aU.applyPartReach(t.root, a1, aY, aZ, RT.HurtboxBackups)
										if aY then
											t.root.Transparency = _mx(t.root.Transparency, 0.75)
										end
									end
								end
								for a4, a5 in _pr(RT.HurtboxBackups) do
									if not a2[a4] then
										if a4 and a4.Parent then
											_pc(function()
												a4.Size = a5.Size
												a4.Transparency = a5.Transparency
												a4.CanCollide = a5.CanCollide
												a4.Massless = a5.Massless
												local a6 = a4:FindFirstChild("_KH_PS2_ReachBox")
												if a6 then
													a6:Destroy()
												end
											end)
										end
										RT.HurtboxBackups[a4] = nil
									end
								end
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU = aS.TargetEngine
						local aV =
							{ OrderedKeys = { "Z", "X", "C", "V", "B", "N" }, NextKeyIndex = 1, LastKeyUsedAt = {} }
						aS.SkillCycler = aV
						function aV.canSpendRateBudget(aW, aX)
							if not aW then
								return _T
							end
							if aX < (aW.readyAt or 0) then
								return _F
							end
							local aY = aW.used
							for i = #aY, 1, -1 do
								if aX - aY[i] >= 62 then
									_trm(aY, i)
								end
							end
							local aZ = _tn(H.getFlag("SkillRatePerMinute", aW.perMinute or 42)) or 42
							return #aY < _mx(aZ, 4)
						end
						function aV.recordRateSpend(aW, aX)
							if aW and type(aW.used) == "table" then
								_tin(aW.used, aX)
							end
						end
						function aV.getEnabledKeyList()
							local aW = H.getFlag("SkillKeys", nil)
							local aX = {}
							if type(aW) == "table" then
								for _, aY in _ip(aV.OrderedKeys) do
									if aW[aY] == _T then
										_tin(aX, aY)
									end
								end
								if #aX == 0 then
									for _, aY in _ip(aW) do
										if type(aY) == "string" and Enum.KeyCode[aY] then
											_tin(aX, aY)
										end
									end
								end
							end
							if #aX == 0 then
								aX = { "Z", "X", "C" }
							end
							return aX
						end
						function aV.resolveSkillNameForKey(aW)
							local sp = aT.getSkillsProvider()
							if type(sp) == "table" and type(sp.get_current_keys) == "function" then
								local ok, aX = _pc(sp.get_current_keys)
								if ok and type(aX) == "table" then
									for _, aY in _pr(aX) do
										if type(aY) == "table" and _ts(aY.Key) == _ts(aW) and aY.Name then
											return _ts(aY.Name)
										end
									end
								end
							end
							return nil
						end
						function aV.releaseActiveHold()
							local aW = RT.HoldingSkillKey
							if not aW then
								return
							end
							RT.HoldingSkillKey = nil
							local aX = aT.getClientCombatModule()
							if type(aX) == "table" and type(aX.VirtualRelease) == "function" then
								_pc(aX.VirtualRelease, aW)
							end
							local aY = Enum.KeyCode[aW]
							if aY and aQ then
								_pc(aQ.SendKeyEvent, aQ, _F, aY, _F, game)
							end
						end
						function aV.triggerSkillKey(aW)
							local aX = Enum.KeyCode[aW]
							if not aX then
								return _F
							end
							local aY = H.nowClock()
							if not aV.canSpendRateBudget(RT.SkillRate, aY) then
								return _F
							end
							aV.recordRateSpend(RT.SkillRate, aY)
							local aZ = H.getFlag("HoldSkills", _F)
							local a0 = aZ and _mc(_tn(H.getFlag("SkillHoldDuration", 0.25)) or 0.25, 0.05, 1.5) or 0.06
							local a1 = H.getFlag("SkillUseVirtualPress", _T)
							local a2 = aT.getClientCombatModule()
							local a3 = aV.resolveSkillNameForKey(aW)
							RT.HoldingSkillKey = aW
							aV.LastKeyUsedAt[aW] = aY
							if a1 and type(a2) == "table" and type(a2.VirtualPress) == "function" then
								_pc(a2.VirtualPress, a3 or aW)
								_tkd(a0, function()
									if S.Unloaded then
										return
									end
									if type(a2.VirtualRelease) == "function" then
										_pc(a2.VirtualRelease, a3 or aW)
									end
									if RT.HoldingSkillKey == aW then
										RT.HoldingSkillKey = nil
									end
								end)
							end
							if aQ then
								H.safeCall("SkillCycler.KeyDown", function()
									aQ:SendKeyEvent(_T, aX, _F, game)
									_tkd(a0, function()
										if S.Unloaded then
											return
										end
										_pc(aQ.SendKeyEvent, aQ, _F, aX, _F, game)
										if RT.HoldingSkillKey == aW then
											RT.HoldingSkillKey = nil
										end
									end)
								end)
							end
							return _T
						end
						function aV.step()
							local aW = H.getFlag("AutoSkillCycle", _F)
							local aX = H.getFlag("HoldSkills", _F)
							if not aW and not aX then
								if RT.HoldingSkillKey then
									aV.releaseActiveHold()
								end
								return
							end
							if not H.isLocalAlive() or RT.SkyHealing or RT.GinzoTrip then
								aV.releaseActiveHold()
								return
							end
							local aY = H.nowClock()
							local aZ = _mc(_tn(H.getFlag("SkillCycleInterval", 0.45)) or 0.45, 0.12, 5.0)
							if aY - (RT.LastSkillCycleAt or 0) < aZ then
								return
							end
							if H.getFlag("SkillRequireTarget", _T) then
								local a0 = _tn(H.getFlag("SkillMaxRange", 40)) or 40
								local a1 = aU.getTargetsInRange(
									a0,
									H.getFlag("KillAuraMobs", _T),
									H.getFlag("KillAuraPlayers", _F),
									"Nearest"
								)
								if #a1 == 0 then
									return
								end
								if H.getFlag("KillAuraFaceTarget", _T) then
									local a2 = H.getRoot()
									if a2 and a1[1] and a1[1].root then
										local p = a2.Position
										local tp = a1[1].root.Position
										local a3 = _vn(tp.X, p.Y, tp.Z)
										if (a3 - p).Magnitude > 0.2 then
											a2.CFrame = _CF.lookAt(p, a3)
										end
									end
								end
							end
							local a0 = aV.getEnabledKeyList()
							if #a0 == 0 then
								return
							end
							if aV.NextKeyIndex > #a0 then
								aV.NextKeyIndex = 1
							end
							local a1 = a0[aV.NextKeyIndex]
							aV.NextKeyIndex += 1
							if aV.NextKeyIndex > #a0 then
								aV.NextKeyIndex = 1
							end
							RT.LastSkillCycleAt = aY
							aV.triggerSkillKey(a1)
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.SignalResolver
						local aU =
							{ DashWatcherInstalled = _F, LastDashBindChar = nil, LastSkyHealAt = 0, LastNoDrownAt = 0 }
						aS.BypassEngine = aU
						function aU.installSunDamageHook()
							if RT.SunHookInstalled then
								return _T
							end
							aT.invokeServerSignal("SunDamage", _F)
							if type(hookfunction) ~= "function" then
								return _F
							end
							local aV = aT.getSignalFunction()
							if type(aV) ~= "table" or type(aV.ToServer) ~= "function" then
								return _F
							end
							local aW = function(aX, aY, ...)
								if
									(H.getFlag("SunDamageHook", _F) or H.getFlag("NoSunDmg", _F))
									and aX == "SunDamage"
									and aY == _T
								then
									return RT.OriginalToServer(aX, _F, ...)
								end
								if
									H.getFlag("GodmodeBypass", _F)
									and (aX == "TakeDamage" or aX == "FallDamage" or aX == "DrownDamage")
								then
									return nil
								end
								return RT.OriginalToServer(aX, aY, ...)
							end
							local aX = type(newcclosure) == "function" and newcclosure(aW) or aW
							local ok, aY = _pc(hookfunction, aV.ToServer, aX)
							if ok and type(aY) == "function" then
								RT.OriginalToServer = aY
								RT.SunHookInstalled = _T
								return _T
							end
							return _F
						end
						function aU.uninstallHooks()
							if
								RT.SunHookInstalled
								and type(hookfunction) == "function"
								and type(RT.OriginalToServer) == "function"
							then
								local aV = aT.getSignalFunction()
								if type(aV) == "table" and type(aV.ToServer) == "function" then
									_pc(hookfunction, aV.ToServer, RT.OriginalToServer)
								end
								RT.SunHookInstalled = _F
							end
							if
								RT.NamecallHookInstalled
								and type(hookmetamethod) == "function"
								and type(RT.OriginalNamecall) == "function"
							then
								_pc(hookmetamethod, game, "__namecall", RT.OriginalNamecall)
								RT.NamecallHookInstalled = _F
							end
						end
						function aU.bindDashCooldownStripper()
							if not aR then
								return
							end
							if H.getFlag("NoDashCD", _F) then
								_pc(aR.SetAttribute, aR, "NoDashCooldown", _T)
							end
							local aV = workspace:FindFirstChild("Humanoids")
							local aW = aV and aV:FindFirstChild(aR.Name)
							if not aW or aU.LastDashBindChar == aW then
								return
							end
							aU.LastDashBindChar = aW
							for _, aX in _ip({ "SHC", "ybiy" }) do
								local aY = aW:FindFirstChild(aX)
								if aY then
									local aZ = aY:FindFirstChild("Dash")
									if aZ then
										_pc(aZ.Destroy, aZ)
									end
									local a0 = aY.ChildAdded:Connect(function(a1)
										if
											not S.Unloaded
											and H.getFlag("NoDashCD", _F)
											and a1
											and a1.Name == "Dash"
										then
											task.defer(function()
												if a1 and a1.Parent then
													_pc(a1.Destroy, a1)
												end
											end)
										end
									end)
									H.trackConn("DashStrip_" .. aX, a0)
								end
							end
						end
						function aU.applyNoSlowAndSpeedFloor()
							if aL then
								_pc(aL.UnbindFromRenderStep, aL, "QDNoSlow")
							end
							local aV = H.getHumanoid()
							if aV and aV.WalkSpeed < 16 then
								local aW = H.getFlag("Speedhack", _F) and (_tn(H.getFlag("SpeedhackSpeed", 38)) or 38)
									or 16
								aV.WalkSpeed = aW
							end
						end
						function aU.applyNoDrown()
							local aV = H.getCharacter()
							local aW = { aR, aV }
							for _, c in _ip(aW) do
								if c then
									for _, aX in _ip({ "Oxygen", "Breath", "SwimBreath", "Air", "UnderWaterTime" }) do
										local aY = c:FindFirstChild(aX)
										if
											aY
											and aY:IsA("ValueBase")
											and type(aY.Value) == "number"
											and aY.Value < 100
										then
											_pc(function()
												aY.Value = 100
											end)
										end
										local aZ = c:GetAttribute(aX)
										if type(aZ) == "number" and aZ < 100 then
											_pc(c.SetAttribute, c, aX, 100)
										end
									end
								end
							end
						end
						function aU.applyGodmodeMitigation()
							local aV = H.getCharacter()
							local aW = H.getHumanoid(aV)
							local aX = H.getRoot(aV)
							if not aV or not aW or not aX then
								return
							end
							for _, aY in _ip({ "Burning", "SunBurn", "OnFire", "Bleed", "Poison", "Drowning", "FallStun" }) do
								local aZ = aV:FindFirstChild(aY)
								if aZ then
									_pc(aZ.Destroy, aZ)
								end
								if aV:GetAttribute(aY) == _T then
									_pc(aV.SetAttribute, aV, aY, _F)
								end
							end
							if H.getFlag("NoAnims", _F) or H.getFlag("AnimSpeedToggle", _F) then
								local aY = aW:FindFirstChildOfClass("Animator")
								if aY then
									local aZ = aY:GetPlayingAnimationTracks()
									local a0 = H.getFlag("NoAnims", _F)
									local a1 = _tn(H.getFlag("AnimSpeedValue", 1.6)) or 1.6
									for _, a2 in _ip(aZ) do
										if a0 then
											_pc(a2.Stop, a2, 0)
										else
											if RT.AnimSpeedBackups[a2] == nil then
												RT.AnimSpeedBackups[a2] = a2.Speed
											end
											_pc(a2.AdjustSpeed, a2, a1)
										end
									end
								end
							elseif next(RT.AnimSpeedBackups) ~= nil then
								for aY, aZ in _pr(RT.AnimSpeedBackups) do
									_pc(aY.AdjustSpeed, aY, aZ)
									RT.AnimSpeedBackups[aY] = nil
								end
							end
						end
						function aU.applyAntiRagdoll()
							local aV = H.getHumanoid()
							local aW = H.getRoot()
							if not aV or not aW then
								return
							end
							if
								aV:GetState() == Enum.HumanoidStateType.Ragdoll
								or aV:GetState() == Enum.HumanoidStateType.FallingDown
							then
								_pc(aV.ChangeState, aV, Enum.HumanoidStateType.GettingUp)
							end
							if aV.PlatformStand then
								aV.PlatformStand = _F
							end
							for _, aX in _ip(aV.Parent:GetDescendants()) do
								if aX:IsA("BallSocketConstraint") or aX.Name == "RagdollValue" then
									if aX:IsA("BoolValue") then
										aX.Value = _F
									end
								end
							end
						end
						function aU.syncSkyHealCombat()
							local aV = H.getHumanoid()
							local aW = H.getRoot()
							if not aV or not aW then
								return
							end
							local aX = H.getFlag("SkyHeal", _F)
							local aY = _tn(H.getFlag("SkyHealPct", 30)) or 30
							if aX and aV.MaxHealth > 0 then
								local aZ = (aV.Health / aV.MaxHealth) * 100
								if aZ <= aY then
									if not RT.SkyHealing then
										RT.SkyHealing = _T
										aS.KillAuraEngine.releaseClientCombat()
										aS.SkillCycler.releaseActiveHold()
									end
								elseif aZ >= _mn(aY + 25, 90) and RT.SkyHealing then
									RT.SkyHealing = _F
								end
							elseif RT.SkyHealing then
								RT.SkyHealing = _F
							end
						end
						function aU.step()
							if H.getFlag("SunDamageHook", _F) or H.getFlag("NoSunDmg", _F) then
								aU.installSunDamageHook()
							end
							if H.getFlag("KillAuraBlockManualMouse", _F) then
								aS.KillAuraEngine.installManualMouseBlocker(_T)
							end
							if H.getFlag("NoDashCD", _F) then
								aU.bindDashCooldownStripper()
							end
							if H.getFlag("NoSlow", _F) then
								aU.applyNoSlowAndSpeedFloor()
							end
							if H.getFlag("NoDrownBypass", _F) or H.getFlag("NoDrown", _F) then
								aU.applyNoDrown()
							end
							if H.getFlag("AntiRagdoll", _F) then
								aU.applyAntiRagdoll()
							end
							if
								H.getFlag("GodmodeBypass", _F)
								or H.getFlag("NoAnims", _F)
								or H.getFlag("AnimSpeedToggle", _F)
								or next(RT.AnimSpeedBackups) ~= nil
							then
								aU.applyGodmodeMitigation()
							end
							if H.getFlag("SkyHealCombatSync", _T) then
								aU.syncSkyHealCombat()
							end
						end
					end
					do
						local H = aS.Helpers
						local RT = aS.Runtime
						local aT = aS.WeaponDB
						local aU = aS.KillAuraEngine
						local aV = aS.BlockParryEngine
						local aW = aS.StaminaEngine
						local aX = aS.ReachEngine
						local aY = aS.SkillCycler
						local aZ = aS.BypassEngine
						local a0 = aG.CombatTab or aD.CombatTab
						if a0 and type(a0.AddGroupbox) == "function" then
							local a1 = a0:AddGroupbox("Kill Aura & Weapons", "swords")
							if H.hasMissingControl("KillAuraEnabled") then
								a1:AddToggle("KillAuraEnabled", {
									Text = "Extended Kill Aura",
									Description = "Multi-target combo Kill Aura with weapon & style payloads",
									Default = _F,
									Callback = function(v)
										H.setFlagState("KillAuraEnabled", v)
										if not v then
											aU.releaseClientCombat()
										end
									end,
								})
							end
							if H.hasMissingControl("KillAuraRange") then
								a1:AddSlider("KillAuraRange", {
									Text = "Kill Aura Range",
									Default = 28,
									Min = 6,
									Max = 80,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										H.setFlagState("KillAuraRange", _tn(v) or 28)
									end,
								})
							end
							if H.hasMissingControl("KillAuraMaxTargets") then
								a1:AddSlider("KillAuraMaxTargets", {
									Text = "Max Targets Per Swing",
									Default = 3,
									Min = 1,
									Max = 8,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("KillAuraMaxTargets", _tn(v) or 3)
									end,
								})
							end
							if H.hasMissingControl("KillAuraMode") then
								a1:AddDropdown("KillAuraMode", {
									Text = "Target Priority",
									Values = { "Nearest", "LowestHP", "HighestMaxHP", "BossFirst" },
									Default = "Nearest",
									Callback = function(v)
										H.setFlagState("KillAuraMode", v)
									end,
								})
							end
							local a2 = aT.getDropdownValues()
							if H.hasMissingControl("KillAuraWeapon") then
								local a3 = a1:AddDropdown("KillAuraWeapon", {
									Text = "Kill Aura Weapon",
									Values = a2,
									Default = "Best Weapon",
									Callback = function(v)
										H.setFlagState("KillAuraWeapon", v)
									end,
								})
								a1:AddButton({
									Text = "Refresh Weapons",
									Func = function()
										local a4 = aT.getDropdownValues()
										if a3 and type(a3.SetValues) == "function" then
											a3:SetValues(a4)
										end
										H.notify("Weapons", "Loaded " .. _ts(#a4) .. " weapon options", 2.5)
									end,
								})
							end
							if H.hasMissingControl("KillAuraMobs") then
								a1:AddToggle("KillAuraMobs", {
									Text = "Target Mobs & Bosses",
									Default = _T,
									Callback = function(v)
										H.setFlagState("KillAuraMobs", v)
									end,
								})
							end
							if H.hasMissingControl("KillAuraPlayers") then
								a1:AddToggle("KillAuraPlayers", {
									Text = "Target Players",
									Default = _F,
									Callback = function(v)
										H.setFlagState("KillAuraPlayers", v)
									end,
								})
							end
							if H.hasMissingControl("KillAuraFaceTarget") then
								a1:AddToggle("KillAuraFaceTarget", {
									Text = "Face Target",
									Default = _T,
									Callback = function(v)
										H.setFlagState("KillAuraFaceTarget", v)
									end,
								})
							end
							if H.hasMissingControl("KillAuraSafeSwing") then
								a1:AddToggle("KillAuraSafeSwing", {
									Text = "Safe Swing (Skip Stun/Block)",
									Default = _T,
									Callback = function(v)
										H.setFlagState("KillAuraSafeSwing", v)
									end,
								})
							end
							if H.hasMissingControl("KillAuraBlockManualMouse") then
								a1:AddToggle("KillAuraBlockManualMouse", {
									Text = "Block Manual Mouse Remotes",
									Default = _F,
									Callback = function(v)
										H.setFlagState("KillAuraBlockManualMouse", v)
										if v then
											aU.installManualMouseBlocker(_T)
										end
									end,
								})
							end
							local a3 = a0:AddGroupbox("Auto Block, Parry & Dodge", "shield")
							if H.hasMissingControl("AutoParry") then
								a3:AddToggle("AutoParry", {
									Text = "Auto Parry / Timed Block",
									Description = "Detects incoming enemy swing animations and blocks in window",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AutoParry", v)
										if not v and not H.getFlag("AutoBlock", _F) then
											aV.setBlockState(_F)
										end
									end,
								})
							end
							if H.hasMissingControl("AutoParryRange") then
								a3:AddSlider("AutoParryRange", {
									Text = "Parry Detection Range",
									Default = 26,
									Min = 8,
									Max = 60,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										H.setFlagState("AutoParryRange", _tn(v) or 26)
									end,
								})
							end
							if H.hasMissingControl("AutoParryWindowMs") then
								a3:AddSlider("AutoParryWindowMs", {
									Text = "Reaction Window (ms)",
									Default = 260,
									Min = 80,
									Max = 650,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("AutoParryWindowMs", _tn(v) or 260)
									end,
								})
							end
							if H.hasMissingControl("AutoParryHoldMs") then
								a3:AddSlider("AutoParryHoldMs", {
									Text = "Block Hold Duration (ms)",
									Default = 280,
									Min = 80,
									Max = 750,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("AutoParryHoldMs", _tn(v) or 280)
									end,
								})
							end
							if H.hasMissingControl("AutoParryCooldownMs") then
								a3:AddSlider("AutoParryCooldownMs", {
									Text = "Parry Cooldown (ms)",
									Default = 350,
									Min = 100,
									Max = 1500,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("AutoParryCooldownMs", _tn(v) or 350)
									end,
								})
							end
							if H.hasMissingControl("ParryPauseForM1") then
								a3:AddToggle("ParryPauseForM1", {
									Text = "Pause Attacks During Parry",
									Default = _T,
									Callback = function(v)
										H.setFlagState("ParryPauseForM1", v)
									end,
								})
							end
							if H.hasMissingControl("AutoDodge") then
								a3:AddToggle("AutoDodge", {
									Text = "Auto Dodge Heavy/Unblockable",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AutoDodge", v)
									end,
								})
							end
							if H.hasMissingControl("AutoDodgeKey") then
								a3:AddDropdown("AutoDodgeKey", {
									Text = "Dodge Keybind",
									Values = { "Q", "E", "F", "LeftShift", "Space" },
									Default = "Q",
									Callback = function(v)
										H.setFlagState("AutoDodgeKey", v)
									end,
								})
							end
							if H.hasMissingControl("AutoDodgeCooldownMs") then
								a3:AddSlider("AutoDodgeCooldownMs", {
									Text = "Dodge Cooldown (ms)",
									Default = 950,
									Min = 250,
									Max = 3000,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("AutoDodgeCooldownMs", _tn(v) or 950)
									end,
								})
							end
							if H.hasMissingControl("AntiBlockStun") then
								a3:AddToggle("AntiBlockStun", {
									Text = "Anti Block Stun",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AntiBlockStun", v)
									end,
								})
							end
							local a4 = a0:AddGroupbox("Stamina, Breathing & Reach", "zap")
							if H.hasMissingControl("InfStamina") then
								a4:AddToggle("InfStamina", {
									Text = "Infinite Stamina",
									Description = "Locks CurrentStamina and zeroes StaminaDrain in client controllers",
									Default = _F,
									Callback = function(v)
										H.setFlagState("InfStamina", v)
										if v then
											aW.scanGCStaminaTables()
										elseif not H.getFlag("InfClimb", _F) then
											aW.restoreStaminaTables()
										end
									end,
								})
							end
							if H.hasMissingControl("InfClimb") then
								a4:AddToggle("InfClimb", {
									Text = "Infinite Climb",
									Default = _F,
									Callback = function(v)
										H.setFlagState("InfClimb", v)
										if v then
											aW.scanGCStaminaTables()
										elseif not H.getFlag("InfStamina", _F) then
											aW.restoreStaminaTables()
										end
									end,
								})
							end
							if H.hasMissingControl("InfHorseStamina") then
								a4:AddToggle("InfHorseStamina", {
									Text = "Infinite Horse Stamina",
									Default = _F,
									Callback = function(v)
										H.setFlagState("InfHorseStamina", v)
									end,
								})
							end
							if H.hasMissingControl("InfBreathing") then
								a4:AddToggle("InfBreathing", {
									Text = "Infinite Breathing",
									Default = _F,
									Callback = function(v)
										H.setFlagState("InfBreathing", v)
									end,
								})
							end
							if H.hasMissingControl("AutoBreathCharge") then
								a4:AddToggle("AutoBreathCharge", {
									Text = "Auto Charge Breathing",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AutoBreathCharge", v)
									end,
								})
							end
							if H.hasMissingControl("AutoBreathBelowPct") then
								a4:AddSlider("AutoBreathBelowPct", {
									Text = "Charge Breathing Below %",
									Default = 45,
									Min = 10,
									Max = 95,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										H.setFlagState("AutoBreathBelowPct", _tn(v) or 45)
									end,
								})
							end
							if H.hasMissingControl("HitboxReach") then
								a4:AddToggle("HitboxReach", {
									Text = "Weapon Hitbox Reach",
									Default = _F,
									Callback = function(v)
										H.setFlagState("HitboxReach", v)
										if not v then
											aX.restoreStore(RT.HitboxBackups)
										end
									end,
								})
							end
							if H.hasMissingControl("HitboxReachSize") then
								a4:AddSlider("HitboxReachSize", {
									Text = "Hitbox Reach Size",
									Default = 14,
									Min = 4,
									Max = 45,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("HitboxReachSize", _tn(v) or 14)
									end,
								})
							end
							if H.hasMissingControl("EnemyHurtboxExpand") then
								a4:AddToggle("EnemyHurtboxExpand", {
									Text = "Expand Enemy Hurtboxes",
									Default = _F,
									Callback = function(v)
										H.setFlagState("EnemyHurtboxExpand", v)
										if not v then
											aX.restoreStore(RT.HurtboxBackups)
										end
									end,
								})
							end
							if H.hasMissingControl("EnemyHurtboxSize") then
								a4:AddSlider("EnemyHurtboxSize", {
									Text = "Enemy Hurtbox Size",
									Default = 10,
									Min = 4,
									Max = 35,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("EnemyHurtboxSize", _tn(v) or 10)
									end,
								})
							end
							if H.hasMissingControl("HitboxShowVisual") then
								a4:AddToggle("HitboxShowVisual", {
									Text = "Show Hitbox Outlines",
									Default = _F,
									Callback = function(v)
										H.setFlagState("HitboxShowVisual", v)
									end,
								})
							end
							local a5 = a0:AddGroupbox("Skill Cycling (Z / X / C / V / B / N)", "sparkles")
							if H.hasMissingControl("AutoSkillCycle") then
								a5:AddToggle("AutoSkillCycle", {
									Text = "Auto Skill Cycle",
									Description = "Cycles Z/X/C/V/B/N skills via Skills_Provider & VirtualPress",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AutoSkillCycle", v)
										if not v then
											aY.releaseActiveHold()
										end
									end,
								})
							end
							if H.hasMissingControl("SkillKeys") then
								a5:AddDropdown("SkillKeys", {
									Text = "Skill Keys To Cycle",
									Values = { "Z", "X", "C", "V", "B", "N" },
									Default = { "Z", "X", "C" },
									Multi = _T,
									Callback = function(v)
										H.setFlagState("SkillKeys", v)
									end,
								})
							end
							if H.hasMissingControl("HoldSkills") then
								a5:AddToggle("HoldSkills", {
									Text = "Hold Charged Skills",
									Default = _F,
									Callback = function(v)
										H.setFlagState("HoldSkills", v)
										if not v then
											aY.releaseActiveHold()
										end
									end,
								})
							end
							if H.hasMissingControl("SkillHoldDuration") then
								a5:AddSlider("SkillHoldDuration", {
									Text = "Skill Hold Duration (s)",
									Default = 0.25,
									Min = 0.05,
									Max = 1.5,
									Decimals = 2,
									Callback = function(v)
										H.setFlagState("SkillHoldDuration", _tn(v) or 0.25)
									end,
								})
							end
							if H.hasMissingControl("SkillCycleInterval") then
								a5:AddSlider("SkillCycleInterval", {
									Text = "Time Between Skills (s)",
									Default = 0.45,
									Min = 0.12,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										H.setFlagState("SkillCycleInterval", _tn(v) or 0.45)
									end,
								})
							end
							if H.hasMissingControl("SkillMaxRange") then
								a5:AddSlider("SkillMaxRange", {
									Text = "Skill Target Range",
									Default = 40,
									Min = 10,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										H.setFlagState("SkillMaxRange", _tn(v) or 40)
									end,
								})
							end
							if H.hasMissingControl("SkillRequireTarget") then
								a5:AddToggle("SkillRequireTarget", {
									Text = "Require Nearby Target",
									Default = _T,
									Callback = function(v)
										H.setFlagState("SkillRequireTarget", v)
									end,
								})
							end
							local a6 = a0:AddGroupbox("Godmode & Combat Bypasses", "shield-alert")
							if H.hasMissingControl("SunDamageHook") then
								a6:AddToggle("SunDamageHook", {
									Text = "Sun Damage Signal Hook",
									Description = "Hooks SignalFunction.ToServer so SunDamage always sends false",
									Default = _F,
									Callback = function(v)
										H.setFlagState("SunDamageHook", v)
										if v then
											aZ.installSunDamageHook()
										end
									end,
								})
							end
							if H.hasMissingControl("GodmodeBypass") then
								a6:AddToggle("GodmodeBypass", {
									Text = "Godmode / Damage Tag Strip",
									Default = _F,
									Callback = function(v)
										H.setFlagState("GodmodeBypass", v)
										if v then
											aZ.installSunDamageHook()
										end
									end,
								})
							end
							if H.hasMissingControl("NoDrownBypass") then
								a6:AddToggle("NoDrownBypass", {
									Text = "No Drown",
									Default = _F,
									Callback = function(v)
										H.setFlagState("NoDrownBypass", v)
									end,
								})
							end
							if H.hasMissingControl("AntiRagdoll") then
								a6:AddToggle("AntiRagdoll", {
									Text = "Anti Ragdoll",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AntiRagdoll", v)
									end,
								})
							end
							if H.hasMissingControl("NoAnims") then
								a6:AddToggle("NoAnims", {
									Text = "No Animations",
									Default = _F,
									Callback = function(v)
										H.setFlagState("NoAnims", v)
									end,
								})
							end
							if H.hasMissingControl("AnimSpeedToggle") then
								a6:AddToggle("AnimSpeedToggle", {
									Text = "Animation Speed Override",
									Default = _F,
									Callback = function(v)
										H.setFlagState("AnimSpeedToggle", v)
									end,
								})
							end
							if H.hasMissingControl("AnimSpeedValue") then
								a6:AddSlider("AnimSpeedValue", {
									Text = "Animation Speed Multiplier",
									Default = 1.6,
									Min = 0.25,
									Max = 4.0,
									Decimals = 2,
									Callback = function(v)
										H.setFlagState("AnimSpeedValue", _tn(v) or 1.6)
									end,
								})
							end
						end
						if aR then
							H.trackConn(
								"CombatLocalCharAdded",
								aR.CharacterAdded:Connect(function()
									RT.HoldingBlock = _F
									RT.HoldingSkillKey = nil
									RT.SkyHealing = _F
									aZ.LastDashBindChar = nil
									table.clear(RT.HitboxBackups)
									if H.getFlag("NoDashCD", _F) then
										_tkd(0.4, function()
											if not S.Unloaded then
												aZ.bindDashCooldownStripper()
											end
										end)
									end
								end)
							)
						end
						_tin(S.StepHooks, {
							name = "CombatExt.KillAura",
							fn = function()
								aU.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.BlockParryDodge",
							fn = function()
								aV.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.StaminaBreathing",
							fn = function()
								aW.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.HitboxReach",
							fn = function()
								aX.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.SkillCycler",
							fn = function()
								aY.step()
							end,
						})
						_tin(S.StepHooks, {
							name = "CombatExt.Bypasses",
							fn = function()
								aZ.step()
							end,
						})
						_tin(S.UnloadHooks, function()
							RT.SkyHealing = _F
							RT.GinzoTrip = _F
							aV.setBlockState(_F)
							aU.releaseClientCombat()
							aY.releaseActiveHold()
							aX.restoreStore(RT.HitboxBackups)
							aX.restoreStore(RT.HurtboxBackups)
							aW.restoreStaminaTables()
							aZ.uninstallHooks()
							for a1, a2 in _pr(RT.AnimSpeedBackups) do
								_pc(a1.AdjustSpeed, a1, a2)
								RT.AnimSpeedBackups[a1] = nil
							end
							H.disconnectAllConns(aS.Conns)
							H.disconnectAllConns(aS.TargetConns)
							table.clear(aV.ActiveThreats)
							table.clear(RT.CachedMobs)
						end)
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					if type(aD) ~= "table" then
						return
					end
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S
						or { State = {}, Connections = {}, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {} }
					local aH = aD.State or S.State or {}
					S.State = aH
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or aD.Connections or {}
					S.TempConnections = S.TempConnections or {}
					local aI = aD.Players or game:GetService("Players")
					local aJ = aD.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aK = aD.RunService or game:GetService("RunService")
					local aL = aD.TeleportService or game:GetService("TeleportService")
					local aM = aD.HttpService or game:GetService("HttpService")
					local aN = aD.VirtualUser or game:GetService("VirtualUser")
					local aO = aD.VirtualInputManager or game:GetService("VirtualInputManager")
					local aP = aD.LocalPlayer or (aI and aI.LocalPlayer)
					local aQ = nil
					local aR = nil
					_pc(function()
						aQ = game:GetService("CollectionService")
						aR = game:GetService("TweenService")
					end)
					local aS = aD.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local aT = aD.getFlag
						or function(aU, aV)
							if aH[aU] ~= nil then
								return aH[aU]
							end
							local aW = aE and aE.Flags or {}
							if aW[aU] ~= nil then
								return aW[aU]
							end
							local aX = aE and aE.Options or {}
							local aY = aX[aU]
							if type(aY) == "table" and aY.Value ~= nil then
								return aY.Value
							end
							return aV
						end
					local function aU(aV, aW, aX)
						if aE and type(aE.Notify) == "function" then
							_pc(
								aE.Notify,
								aE,
								{ Title = _ts(aV or "Katalyst"), Description = _ts(aW or ""), Time = _tn(aX) or 4 }
							)
						end
					end
					local function aV(aW, aX, aY, aZ)
						local a0 = type(getgenv) == "function" and getgenv() or _G
						if type(a0) == "table" and type(a0._zhProgressHook) == "function" then
							_pc(a0._zhProgressHook, aW, aX, aY or {}, aZ or "info")
						end
					end
					local function aW(aX, aY, aZ, a0, a1)
						if type(aX) ~= "string" or aX == "" then
							return _F
						end
						local a2 = (type(request) == "function" and request)
							or (type(http_request) == "function" and http_request)
							or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
							or (type(http) == "table" and type(http.request) == "function" and http.request)
							or (type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request)
						if type(a2) ~= "function" or not aM then
							return _F
						end
						local a3 = {
							embeds = {
								{
									title = _ts(aY or "Katalyst — Project Slayers 2"),
									description = _ts(aZ or ""),
									color = a1 or 5793266,
									fields = a0 or {},
									footer = { text = "Project Slayers 2 | Server " .. _ts(game.JobId) },
									timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
								},
							},
						}
						local ok, a4 = _pc(aM.JSONEncode, aM, a3)
						if not ok then
							return _F
						end
						local a5 = _pc(
							a2,
							{ Url = aX, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = a4 }
						)
						return a5
					end
					local aX = aD.FarmExt or {}
					aD.FarmExt = aX
					aX.Tasks = aX.Tasks or {}
					aX.Tweens = aX.Tweens or {}
					aX.SpawnCache = aX.SpawnCache or { Mobs = {}, Npcs = {}, Bosses = {}, Chests = {}, LastScan = 0 }
					aX.Runtime = aX.Runtime
						or {
							TravelOwner = nil,
							ComboStep = 1,
							LastComboAt = 0,
							LastEquipAt = 0,
							LastSoulAt = 0,
							LastLootAt = 0,
							LastChestAt = 0,
							LastGinzoAt = 0,
							LastSkipVoteAt = 0,
							LastCardPickAt = 0,
							LastMuzanPingAt = 0,
							LastHuntClaimAt = 0,
							LastWebhookAt = 0,
							ActiveBossName = nil,
							ActiveBossModel = nil,
							BossKillCount = 0,
							OuwRunCount = 0,
							OuwChestsOpened = 0,
							RogueRunCount = 0,
							RogueCardsPicked = 0,
							YetiKillCount = 0,
							FinalSelectionKills = 0,
							WarFansCollected = 0,
							OrbsCollected = 0,
							FrozenMobs = aD.FrozenMobs or {},
							SeenMuzanJob = nil,
							OuwRestartSince = 0,
							YetiCooldownUntil = 0,
							LastDungeonFloor = 0,
						}
					do
						local aY = {
							MobSelect = "Nearest Mob",
							MobFarmMode = aH.MobFarmMode or "Above",
							MobFarmDist = aH.MobFarmDist or 6,
							MobFarmOffX = aH.MobFarmOffX or 0,
							MobFarmOffY = aH.MobFarmOffY or 6,
							MobFarmOffZ = aH.MobFarmOffZ or 0,
							MobFarmKA = _T,
							MobKaWeapon = "Best Weapon",
							FreezeMobs = aH.FreezeMobs or _F,
							FreezeRange = aH.FreezeRange or 65,
							FreezeThreshold = 100,
							InstaKill = aH.InstaKill or _F,
							InstaKillRange = 65,
							IKThreshold = aH.IKThreshold or 0,
							MobTPSelect = "Nearest Mob",
							BossFarm = aH.BossFarm or _F,
							BossSelect = aH.BossSelect or "All Bosses",
							BossMultiSelect = {},
							BossWait = aH.BossWait or _F,
							BossRush = _F,
							BossFarmMode = "Above",
							BossFarmDist = 7,
							BossFarmOffX = 0,
							BossFarmOffY = 7,
							BossFarmOffZ = 0,
							BossKaWeapon = "Best Weapon",
							BossFinisherHP = 15,
							BossWebhook = _F,
							AutoClaimHunts = aH.AutoClaimHunts or _F,
							LootDrops = aH.LootDrops ~= _F,
							AutoOpenChest = aH.AutoOpenChest ~= _F,
							PickupAura = _F,
							PickupRange = 85,
							AutoChests = _F,
							RaidChests = aH.RaidChests or _F,
							RaidChestTiers = { ["Tier 1"] = _T, ["Tier 2"] = _T, ["Tier 3"] = _T },
							RaidHop = _T,
							AutoSellCoins = aH.AutoSellCoins or _F,
							AutoCollectWarFans = _F,
							AutoCollectBDAOrbs = _F,
							AutoSoul = aH.AutoSoul or _F,
							SoulRange = aH.SoulRange or 120,
							AutoFinalSelection = aH.AutoFinalSelection or _F,
							MuzanNotifier = _F,
							MuzanHunt = _F,
							MuzanQuestFarm = _F,
							MuzanFarmMode = "Above",
							MuzanFarmDist = 7,
							MuzanFarmOffX = 0,
							MuzanFarmOffY = 7,
							MuzanFarmOffZ = 0,
							MuzanKaWeapon = "Best Weapon",
							OuwFarm = aH.OuwFarm or _F,
							OuwMode = "Tier 1",
							OuwFarmMode = "Above",
							OuwFarmDist = 7,
							OuwFarmOffX = 0,
							OuwFarmOffY = 7,
							OuwFarmOffZ = 0,
							OuwKaWeapon = "Best Weapon",
							OuwIK = _F,
							OuwIKRange = 80,
							OuwIKThreshold = 35,
							AutoOuwChest = aH.AutoOuwChest ~= _F,
							AutoEnterOuw = aH.AutoEnterOuw or _F,
							AutoSkip = aH.AutoSkip or _F,
							AutoLeaveDungeon = aH.AutoLeaveDungeon or _F,
							RestartAtFloor = aH.RestartAtFloor or 0,
							OuwWebhookEnabled = _F,
							OuwWebhookURL = "",
							AutoRoguelike = aH.AutoRoguelike or _F,
							AutoPickCards = aH.AutoPickCards or _F,
							SkipFloor = _F,
							CardPriority = {
								"Health Elixir",
								"Vampiric",
								"Thick Blood",
								"Glass Cannon",
								"Bulwark",
								"Warcry",
								"Gold Rush",
								"Deep Freeze",
								"Venom Fang",
								"Parting Gift",
							},
							CardBlacklist = {},
							AutoYeti = aH.AutoYeti or _F,
							YetiFarmChestsOnCD = _T,
						}
						for k, v in _pr(aY) do
							if aH[k] == nil then
								aH[k] = v
							end
						end
					end
					do
						aX.PLACES = {
							MainMenu = 16205713724,
							MainWorldAlt = 17047024836,
							MainWorld = 136406881576517,
							Minigames = 75556147183481,
							Dungeon = 109676363279588,
							All = {
								[16205713724] = "MainMenu",
								[17047024836] = "MainWorldAlt",
								[75556147183481] = "Minigames",
								[109676363279588] = "Dungeon",
								[136406881576517] = "MainWorld",
							},
						}
						local aY = _CF and _CF.new or function(x, y, z)
							return { Position = { X = x, Y = y, Z = z } }
						end
						aX.COORDS = {
							Krue = aY(-425.5, 1243.5, -952.5),
							Kazu = aY(-626, 1245, -1138),
							Kona = aY(-791.61, 1262.57, -1130.91),
							Noote = aY(-515.55, 1245.39, -1251.24),
							MoldySugar = aY(-701.61, 1245.68, -982.74),
							Raze = aY(-594, 1245.08, -1095),
							Rika = aY(-497.04, 1249.66, -1176.81),
							Lucy = aY(-615.5, 1261, -1177.5),
							Betty = aY(540.5, 1121, -1023.5),
							Tom = aY(540.5, 1121, -1023.5),
							Liv = aY(540.5, 1121, -1023.5),
							Ginzo = aY(540.5, 1121, -1023.5),
							YetiBerg = aY(-1606, 1011, 1143),
							OuwigaharaPortal = aY(-1606, 1011, 1143),
							FinalSelectionPlains = aY(0, 1200, 0),
						}
						if type(aD.NPC_POSITIONS) == "table" then
							for k, v in _pr(aD.NPC_POSITIONS) do
								if aX.COORDS[k] == nil then
									aX.COORDS[k] = v
								end
							end
						end
						aX.BOSS_NAMES = {
							"Hoyuzo",
							"Kaiden",
							"Water Trainee Sabito",
							"Soryu Trainee Goki",
							"Thunder Trainee",
							"Flame Trainee",
							"Insect Trainee",
							"Serpent Trainee",
							"Sound Trainee",
							"Stone Trainee",
							"Wind Trainee",
							"Beast Trainee",
							"Flower Trainee",
							"Tai Chi Trainee Suzume",
							"Reaper Trainee Kuzan",
							"Saneri",
							"Gyorei",
							"Shinora",
							"Tengai",
							"Sumari",
							"Enru",
							"Domae",
							"Gyutai",
							"Yahari",
							"Giyen",
							"Zentaro",
							"Sabito",
							"Goki",
							"Hand Demon",
							"Demon Mokuro",
							"Duelist Hibiki",
							"Hairo",
							"Kishru",
							"Kibaro",
							"Demon Delroy",
							"Muzan",
						}
						if type(aD.BOSS_LIST) == "table" then
							local aZ = {}
							for _, a0 in _ip(aX.BOSS_NAMES) do
								aZ[a0] = _T
							end
							for _, a0 in _ip(aD.BOSS_LIST) do
								if a0 ~= "All Bosses" and not aZ[a0] then
									aZ[a0] = _T
									_tin(aX.BOSS_NAMES, a0)
								end
							end
						end
						aX.BOSS_ALIASES = {
							hoyuzo = { "hoyuzo", "bandit boss" },
							kaiden = { "kaiden", "kaden" },
							kaden = { "kaden", "kaiden" },
							sabito = { "sabito", "water trainee sabito", "watertrainee", "giyu", "giyen" },
							giyu = { "giyu", "giyen", "water trainee", "sabito" },
							giyen = { "giyen", "giyu", "water trainee" },
							goki = { "goki", "soryu trainee goki", "soryutrainee", "akaza" },
							akaza = { "akaza", "goki", "soryu trainee" },
							zentaro = {
								"zentaro",
								"thunder trainee",
								"thundertrainee",
								"thunder trainer zentaro",
								"zenitsu",
							},
							saneri = { "saneri", "sanemi", "wind trainee", "wind trainer saneri" },
							sanemi = { "sanemi", "saneri", "wind trainee" },
							gyorei = { "gyorei", "gyomei", "stone trainee", "stone trainer gyorei" },
							shinora = { "shinora", "shinobu", "shiron", "insect trainee", "insect trainer shinora" },
							shiron = { "shiron", "shinora", "shinobu", "insect trainee" },
							tengai = { "tengai", "tengen", "sound trainee", "sound trainer tengai" },
							tengen = { "tengen", "tengai", "sound trainee" },
							sumari = { "sumari", "susamaru", "daki" },
							susamaru = { "susamaru", "sumari" },
							daki = { "daki", "sumari", "twin bosses" },
							enru = { "enru", "enmu" },
							enmu = { "enmu", "enru" },
							domae = { "domae", "douma" },
							douma = { "douma", "domae" },
							gyutai = { "gyutai", "gyutaro" },
							gyutaro = { "gyutaro", "gyutai" },
							yahari = { "yahari", "yahaba" },
							yahaba = { "yahaba", "yahari" },
							rengoku = { "rengoku", "rengu", "flame trainee", "flametrainee" },
							["flame trainee"] = { "flame trainee", "flametrainee", "rengu", "rengoku" },
							["serpent trainee"] = { "serpent trainee", "serpenttrainee", "obari" },
							["sound trainee"] = { "sound trainee", "tengai", "tengen" },
							["stone trainee"] = { "stone trainee", "stonetrainee", "gyorei" },
							["wind trainee"] = { "wind trainee", "saneri", "sanemi" },
							["insect trainee"] = { "insect trainee", "insecttrainee", "shinora" },
							["thunder trainee"] = { "thunder trainee", "thundertrainee", "zentaro" },
							["water trainee sabito"] = { "water trainee sabito", "watertrainee", "sabito" },
							["soryu trainee goki"] = { "soryu trainee goki", "soryutrainee", "goki" },
							["tai chi trainee suzume"] = { "tai chi trainee", "taichitrainee", "suzume" },
							["reaper trainee kuzan"] = { "reaper trainee", "reapertrainee", "kuzan" },
							["hand demon"] = { "hand demon", "handdemon" },
							["demon mokuro"] = { "demon mokuro", "mokuro", "white terror" },
							muzan = { "muzan", "muzanisHere123" },
							["duelist hibiki"] = { "duelist hibiki", "hibiki" },
							hairo = { "hairo", "hairo wolf" },
							kishru = { "kishru" },
							kibaro = { "kibaro" },
						}
						aX.BOSS_HUNT_QUESTS = {
							{ quest = "BossHunt Hoyuzo", boss = "Hoyuzo", minLevel = 15, side = "Any" },
							{ quest = "BossHunt Kaiden", boss = "Kaiden", minLevel = 30, side = "Any" },
							{ quest = "BossHunt Water Trainee Sabito", boss = "Water Trainee Sabito", minLevel = 40, side = "Any" },
							{ quest = "BossHunt Soryu Trainee Goki", boss = "Soryu Trainee Goki", minLevel = 55, side = "Any" },
							{ quest = "BossHunt Thunder Trainee", boss = "Thunder Trainee", minLevel = 65, side = "Any" },
							{ quest = "BossHunt Flame Trainee", boss = "Flame Trainee", minLevel = 75, side = "Any" },
							{ quest = "BossHunt Insect Trainee", boss = "Insect Trainee", minLevel = 85, side = "Any" },
							{ quest = "BossHunt Serpent Trainee", boss = "Serpent Trainee", minLevel = 95, side = "Any" },
							{ quest = "BossHunt Sound Trainee", boss = "Sound Trainee", minLevel = 105, side = "Any" },
							{ quest = "BossHunt Stone Trainee", boss = "Stone Trainee", minLevel = 115, side = "Any" },
							{ quest = "BossHunt Wind Trainee", boss = "Wind Trainee", minLevel = 125, side = "Any" },
							{
								quest = "BossHunt Tai Chi Trainee Suzume",
								boss = "Tai Chi Trainee Suzume",
								minLevel = 135,
								side = "Any",
							},
							{ quest = "BossHunt Zentaro", boss = "Zentaro", minLevel = 150, side = "Any" },
							{ quest = "BossHunt Saneri", boss = "Saneri", minLevel = 175, side = "Any" },
							{ quest = "BossHunt Gyorei", boss = "Gyorei", minLevel = 200, side = "Any" },
							{ quest = "BossHunt Shinora", boss = "Shinora", minLevel = 225, side = "Any" },
							{ quest = "BossHunt Tengai", boss = "Tengai", minLevel = 250, side = "Any" },
							{ quest = "BossHunt Giyen", boss = "Giyen", minLevel = 275, side = "Any" },
							{ quest = "BossHunt Sumari", boss = "Sumari", minLevel = 300, side = "Any" },
							{ quest = "BossHunt Yahari", boss = "Yahari", minLevel = 325, side = "Any" },
							{ quest = "BossHunt Enru", boss = "Enru", minLevel = 350, side = "Any" },
							{ quest = "BossHunt Gyutai", boss = "Gyutai", minLevel = 400, side = "Any" },
							{ quest = "BossHunt Domae", boss = "Domae", minLevel = 450, side = "Any" },
						}
						aX.DROP_CHANCES = {
							Hoyuzo = { "Bandit Scarf (15%)", "Coin Pouch (50%)", "Metal Scraps (35%)" },
							Kaiden = { "Kaiden Mask (12%)", "Coin Pouch (60%)", "Iron Ingot (25%)" },
							["Water Trainee Sabito"] = { "Sabito Haori (10%)", "Fox Mask (8%)", "Water Essence (20%)" },
							["Soryu Trainee Goki"] = { "Soryu Beads (10%)", "Coin Stack (45%)" },
							["Thunder Trainee"] = { "Thunder Katana (5%)", "Thunder Necklace (12%)" },
							["Flame Trainee"] = { "Flame Haori (8%)", "Flame Essence (18%)" },
							Saneri = { "Wind Earrings (10%)", "Saneri Haori (6%)", "Coin Stack (60%)" },
							Gyorei = { "Stone Beads (10%)", "Axe & Mace Schematic (5%)" },
							Shinora = { "Butterfly Haori (8%)", "Venom Essence (15%)" },
							Tengai = { "Sound Headband (10%)", "Sound Cleavers (5%)" },
							Sumari = { "Temari Ball (12%)", "Demon Horns (40%)" },
							Yahari = { "Arrow Eye Band (10%)", "Demon Horns (40%)" },
							Enru = { "Mugen Ticket (15%)", "Enru Haori (6%)", "Evil Art Orb (8%)" },
							Gyutai = { "Reaping Blades Schematic (4%)", "Sickles Mastery Tome (10%)" },
							Domae = {
								"Firstlight War Fans Schematic (4%)",
								"Frostfang Kitsune Mask (6%)",
								"Evil Art Orb (12%)",
							},
							["Demon Mokuro"] = {
								"Pristine Warden Outfit (5%)",
								"Fallen Warden Outfit (8%)",
								"Chain Scarf (10%)",
							},
							FrozenYeti = {
								"Frozen Heart (25%)",
								"Frozen Heart Cache (10%)",
								"Frostfang Kitsune Mask (4%)",
							},
						}
						aX.WAR_FAN_OBJECTS = {
							"WarFansMound",
							"WarFansClue_4",
							"WarFansClue_1",
							"WarFansClue_2",
							"WarFansClue_3",
							"War Fans",
							"Firstlight War Fans Schematic",
							"TantoMound",
						}
						aX.BDA_ORB_KEYWORDS = {
							"evil art orb",
							"blood manipulation",
							"shockwave",
							"thick blood",
							"forbidden art",
							"ice profound",
							"fire profound",
							"orb",
						}
					end
					do
						local aY = {}
						aX.Travel = aY
						local function aZ()
							if not aP then
								return nil
							end
							return aP.Character
						end
						local function a0(a1)
							local c = a1 or aZ()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						local function a1(a2)
							local c = a2 or aZ()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart")
								or c:FindFirstChild("Root")
								or c.PrimaryPart
								or c:FindFirstChildWhichIsA("BasePart")
						end
						local function a2()
							local c = aZ()
							local h = a0(c)
							local r = a1(c)
							return c ~= nil and c.Parent ~= nil and h ~= nil and h.Health > 0 and r ~= nil
						end
						aX.getCharacter = aZ
						aX.getHumanoid = a0
						aX.getRoot = a1
						aX.isAlive = a2
						local function a3()
							if not aJ then
								return nil
							end
							local ok, a4 = _pc(function()
								local a5 = aJ:FindFirstChild("CAM")
								local a6 = a5 and a5:FindFirstChild("Global")
								local a7 = a6 and a6:FindFirstChild("Utility")
								if a7 and a7:IsA("ModuleScript") then
									return require(a7)
								end
								return nil
							end)
							if ok and type(a4) == "table" then
								return a4
							end
							return nil
						end
						local function a4()
							local a5 = a3()
							if a5 and type(a5.GetData) == "function" then
								local ok, a6 = _pc(a5.GetData, aP)
								if ok and a6 then
									return a6
								end
							end
							if aP then
								local a6 = aP:FindFirstChild("Data") or aP:FindFirstChild("PlayerData")
								if a6 then
									return a6
								end
							end
							return nil
						end
						aX.getUtilityModule = a3
						aX.getPlayerData = a4
						function aX.getPlayerLevel()
							local a5 = a4()
							if a5 then
								local a6 = a5:FindFirstChild("Level")
								if a6 and _tn(a6.Value) then
									return _tn(a6.Value)
								end
								local a7 = a5:FindFirstChild("Exp")
								local a8 = a7 and a7:FindFirstChild("Goal")
								if a8 and _tn(a8.Value) then
									local a9 = 60
									_pc(function()
										local gs = aJ.CAM.Global:FindFirstChild("gameSettings")
										if gs and gs:IsA("ModuleScript") then
											local a_ = require(gs)
											if type(a_) == "table" and _tn(a_.expPerLevel) then
												a9 = _tn(a_.expPerLevel)
											end
										end
									end)
									return _mx(1, _mf(_tn(a8.Value) / _mx(1, a9)))
								end
							end
							if aP then
								local a6 = aP:GetAttribute("Level")
								if _tn(a6) then
									return _tn(a6)
								end
							end
							return 1
						end
						function aX.getPlayerRace()
							local a5 = a4()
							if a5 then
								local a6 = a5:FindFirstChild("Race")
								if a6 and a6.Value ~= nil then
									return _ts(a6.Value)
								end
							end
							if aP then
								local a6 = aP:GetAttribute("Race")
								if a6 ~= nil then
									return _ts(a6)
								end
							end
							return "Human"
						end
						function aX.getInventoryCount(a5)
							local a6 = a4()
							if not a6 then
								return 0
							end
							local a7 = a6:FindFirstChild("Inventory")
							if a7 and a7:FindFirstChild("Inventory") then
								a7 = a7.Inventory
							end
							if not a7 then
								return 0
							end
							local a8 = _slw(_ts(a5 or ""))
							local a9 = 0
							for _, a_ in _ip(a7:GetChildren()) do
								if a_.Name == a5 or _slw(a_.Name) == a8 then
									local ba = a_:FindFirstChild("Amount")
									if ba and _tn(ba.Value) then
										a9 += _tn(ba.Value)
									else
										a9 += 1
									end
								end
							end
							return a9
						end
						function aX.hasWorldEvent(a5)
							local a6 = a4()
							if a6 then
								local we = a6:FindFirstChild("WorldEvents")
								if we and we:FindFirstChild(a5) then
									return _T
								end
							end
							local a7 = workspace:FindFirstChild("WorldEvents")
							if a7 and a7:FindFirstChild(a5) then
								return _T
							end
							return _F
						end
						local function a5(a6)
							local t = _tf(a6)
							if t == "Vector3" then
								return a6
							elseif t == "CFrame" then
								return a6.Position
							elseif t == "Instance" then
								if a6:IsA("Player") then
									local r = a1(a6.Character)
									return r and r.Position or nil
								elseif a6:IsA("Model") then
									local r = a1(a6)
									if r then
										return r.Position
									end
									local ok, a7 = _pc(a6.GetPivot, a6)
									if ok and a7 then
										return a7.Position
									end
								elseif a6:IsA("BasePart") then
									return a6.Position
								end
							end
							return nil
						end
						local function a6(a7)
							local t = _tf(a7)
							if t == "CFrame" then
								return a7
							elseif t == "Vector3" then
								return _cf(a7)
							elseif t == "Instance" then
								if a7:IsA("Player") then
									local r = a1(a7.Character)
									return r and r.CFrame or nil
								elseif a7:IsA("Model") then
									local r = a1(a7)
									if r then
										return r.CFrame
									end
									local ok, a8 = _pc(a7.GetPivot, a7)
									if ok and a8 then
										return a8
									end
								elseif a7:IsA("BasePart") then
									return a7.CFrame
								end
							end
							return nil
						end
						aX.resolveVector3 = a5
						aX.resolveCFrame = a6
						function aY.stream(a7)
							local a8 = a5(a7)
							if not a8 or not aP then
								return
							end
							if type(aP.RequestStreamAroundAsync) == "function" then
								_pc(aP.RequestStreamAroundAsync, aP, a8)
							end
						end
						function aY.own(a7)
							aX.Runtime.TravelOwner = a7
						end
						function aY.release(a7)
							if a7 == nil or aX.Runtime.TravelOwner == a7 then
								aX.Runtime.TravelOwner = nil
							end
						end
						function aY.isOwner(a7)
							return aX.Runtime.TravelOwner == nil or aX.Runtime.TravelOwner == a7
						end
						function aY.noclip(a7, a8)
							local a9 = a1()
							if not a9 then
								return
							end
							local a_ = aZ()
							if a_ then
								for _, ba in _ip(a_:GetDescendants()) do
									if ba:IsA("BasePart") then
										if a8 then
											ba.CanCollide = _F
										end
									end
								end
							end
							if a7 then
								aH._TravelNoclipTag = a8 and a7 or nil
							end
						end
						function aY.cancelTweens()
							for tw in _pr(aX.Tweens) do
								_pc(function()
									tw:Cancel()
								end)
								aX.Tweens[tw] = nil
							end
						end
						function aY.aim(cf)
							local a7 = a1()
							if not a7 or _tf(cf) ~= "CFrame" then
								return _F
							end
							a7.CFrame = cf
							a7.AssemblyLinearVelocity = _V3.zero
							a7.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function aY.to(a7, a8)
							local a9 = a1()
							if not a9 then
								return _F
							end
							local cf = a6(a7)
							if not cf then
								return _F
							end
							local a_ = a8 and a5(a8) or nil
							if a_ and (a_ - cf.Position).Magnitude > 0.2 then
								cf = _CF.lookAt(cf.Position, a_)
							end
							if (a9.Position - cf.Position).Magnitude > 140 then
								aY.stream(cf.Position)
							end
							a9.CFrame = cf
							a9.AssemblyLinearVelocity = _V3.zero
							a9.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function aY.glide(a7, a8, a9)
							local a_ = a1()
							if not a_ then
								return _F
							end
							local ba = a6(a7)
							if not ba then
								return _F
							end
							local bc = (a_.Position - ba.Position).Magnitude
							if bc <= 60 or not aR then
								return aY.to(ba)
							end
							aY.stream(ba.Position)
							local bd = _mx(60, _tn(a8) or 175)
							local be = _mc(bc / bd, 0.08, _tn(a9) or 6)
							local bf = _tw(be, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
							local ok, tw = _pc(aR.Create, aR, a_, bf, { CFrame = ba })
							if ok and tw then
								aX.Tweens[tw] = _T
								local bi = _F
								local bj
								bj = tw.Completed:Connect(function()
									bi = _T
									aX.Tweens[tw] = nil
									if bj then
										bj:Disconnect()
									end
								end)
								tw:Play()
								local bk = os.clock()
								while not bi and not S.Unloaded and (os.clock() - bk) < be + 0.35 do
									local r = a1()
									if not r then
										break
									end
									r.AssemblyLinearVelocity = _V3.zero
									r.AssemblyAngularVelocity = _V3.zero
									_tkw(0.05)
								end
								if not bi then
									_pc(function()
										tw:Cancel()
									end)
									aX.Tweens[tw] = nil
								end
								return _T
							end
							return aY.to(ba)
						end
						function aX.computeAimCFrame(a7, a8, a9, a_, ba, bc)
							if not a7 or not a7.Parent then
								return nil
							end
							local bd = a7.Position
							local d = _tn(a9) or 6
							local ox = _tn(a_) or 0
							local oy = _tn(ba) or 0
							local oz = _tn(bc) or 0
							local be
							if a8 == "Below" then
								be = _vn(bd.X, bd.Y - d, bd.Z)
							elseif a8 == "Above" then
								be = _vn(bd.X, bd.Y + d, bd.Z)
							elseif a8 == "In Front" then
								be = bd + a7.CFrame.LookVector * d
							else
								be = bd - a7.CFrame.LookVector * d
							end
							local bf = be + _vn(ox, oy, oz)
							if (bd - bf).Magnitude > 0.25 then
								return _CF.lookAt(bf, bd)
							end
							return _cf(bf)
						end
						local a7 = {
							"Nightfall Serpent Katana",
							"Nightfall Sickles",
							"Firstlight War Fans",
							"Thunder Katana",
							"Blood Sickles",
							"Reaping Blades",
							"Katana",
							"Nichirin",
							"Dual",
							"Scythe",
							"War Fans",
							"Axe",
							"Mace",
							"Gauntlet",
							"Combat",
						}
						function aX.findBestToolInBackpack()
							local a8 = aZ()
							local bp = aP and aP:FindFirstChild("Backpack")
							local a9 = {}
							if a8 then
								for _, ch in _ip(a8:GetChildren()) do
									if ch:IsA("Tool") then
										_tin(a9, ch)
									end
								end
							end
							if bp then
								for _, ch in _ip(bp:GetChildren()) do
									if ch:IsA("Tool") then
										_tin(a9, ch)
									end
								end
							end
							for _, a_ in _ip(a7) do
								local lp = _slw(a_)
								for _, ba in _ip(a9) do
									if _sfi(_slw(ba.Name), lp, 1, _T) then
										return ba.Name, ba
									end
								end
							end
							for _, a_ in _ip(a9) do
								local ln = _slw(a_.Name)
								if
									not _sfi(ln, "gourd", 1, _T)
									and not _sfi(ln, "rod", 1, _T)
									and not _sfi(ln, "shovel", 1, _T)
								then
									return a_.Name, a_
								end
							end
							return "Combat", nil
						end
						function aX.equipToolByName(a8)
							local a9 = aZ()
							local a_ = a0(a9)
							if not a9 or not a_ then
								return nil
							end
							local ba = a9:FindFirstChildOfClass("Tool")
							if ba and (a8 == "Anything In Hand" or _slw(ba.Name) == _slw(a8)) then
								return ba
							end
							local bp = aP and aP:FindFirstChild("Backpack")
							if bp then
								for _, ch in _ip(bp:GetChildren()) do
									if ch:IsA("Tool") and (ch.Name == a8 or _sfi(_slw(ch.Name), _slw(a8), 1, _T)) then
										_pc(a_.EquipTool, a_, ch)
										return ch
									end
								end
							end
							return ba
						end
						function aX.resolveAndEquipCombatWeapon(a8, a9, a_)
							local ba = aZ()
							local bc = ba and ba:FindFirstChildOfClass("Tool")
							if a8 == "Anything In Hand" or a8 == "Combat" then
								return bc
							end
							local bd = a8
							if not bd or bd == "Best Weapon" then
								bd = aX.findBestToolInBackpack()
							end
							if a_ and a9 and _tn(a9) <= _tn(a_) then
								local be = os.clock()
								if be - aX.Runtime.LastEquipAt >= 0.4 then
									aX.Runtime.LastEquipAt = be
									return aX.equipToolByName(bd or "Fists")
								end
								return bc
							end
							if bd and bd ~= "Combat" and bd ~= "Anything In Hand" then
								local be = os.clock()
								if not bc or (bc.Name ~= bd and (be - aX.Runtime.LastEquipAt) >= 0.6) then
									aX.Runtime.LastEquipAt = be
									return aX.equipToolByName(bd)
								end
							end
							return bc
						end
						local function a8(a9)
							if type(aD.findRemote) == "function" then
								return aD.findRemote(a9)
							end
							if not aJ then
								return nil
							end
							local a_ = aJ:FindFirstChild(a9, _T)
							if a_ and (a_:IsA("RemoteEvent") or a_:IsA("RemoteFunction")) then
								return a_
							end
							return nil
						end
						local function a9(a_, ...)
							if type(aD.fireRemote) == "function" then
								return aD.fireRemote(a_, ...)
							end
							local ba = a8(a_)
							if ba and ba:IsA("RemoteEvent") then
								return aS("Remote:" .. a_, ba.FireServer, ba, ...)
							end
							return _F
						end
						local function a_(ba, ...)
							if type(aD.invokeRemote) == "function" then
								return aD.invokeRemote(ba, ...)
							end
							local bc = a8(ba)
							if bc and bc:IsA("RemoteFunction") then
								return aS("Invoke:" .. ba, bc.InvokeServer, bc, ...)
							end
							return _F, nil
						end
						aX.findRemote = a8
						aX.fireRemote = a9
						aX.invokeRemote = a_
						function aX.fireComboAttack(ba, bc)
							local bd = 100
							if bc and bc.MaxHealth > 0 then
								bd = (bc.Health / bc.MaxHealth) * 100
							end
							local be = aX.resolveAndEquipCombatWeapon(ba or "Best Weapon", bd, aT("BossFinisherHP", 0))
							aX.Runtime.ComboStep = (aX.Runtime.ComboStep % 5) + 1
							local bf = a9("Tool_Mouse", "Down", _V3.zero)
							if not bf then
								bf = a9("_CombatRemote", "M1", aX.Runtime.ComboStep)
							end
							if be and type(be.Activate) == "function" then
								_pc(be.Activate, be)
							end
							if bf then
								task.defer(function()
									a9("Tool_Mouse", "Up", _V3.zero)
								end)
							elseif type(aD.fireAttack) == "function" then
								aD.fireAttack()
							elseif aN then
								_pc(function()
									aN:CaptureController()
									aN:Button1Down(_v2(0, 0))
									_tkw(0.02)
									aN:Button1Up(_v2(0, 0))
								end)
							end
						end
						function aX.sendKeyTap(ba, bc)
							if type(aD.sendKeyTap) == "function" then
								aD.sendKeyTap(ba, bc)
								return
							end
							if aO then
								_pc(function()
									aO:SendKeyEvent(_T, ba, _F, game)
									_tkw(bc or 0.05)
									aO:SendKeyEvent(_F, ba, _F, game)
								end)
							end
						end
						function aX.isDayTime()
							local ba = aD.Lighting or game:GetService("Lighting")
							if ba then
								local ct = ba.ClockTime
								return ct >= 6 and ct < 18
							end
							return _T
						end
					end
					do
						function aX.isModelAlive(aY)
							if _tf(aY) ~= "Instance" or not aY:IsA("Model") or not aY.Parent then
								return _F
							end
							local aZ = aX.getCharacter()
							if aY == aZ then
								return _F
							end
							if aI and aI:GetPlayerFromCharacter(aY) then
								return _F
							end
							local a0 = aY:FindFirstChildOfClass("Humanoid")
							local a1 = aY:FindFirstChild("HumanoidRootPart")
								or aY:FindFirstChild("Root")
								or aY.PrimaryPart
							if not a0 or not a0.Parent or not a1 or not a1.Parent then
								return _F
							end
							if a0.Health <= 0 or a0.MaxHealth <= 0 then
								return _F
							end
							return _T
						end
						function aX.getActiveNpcModels()
							local aY = {}
							local aZ = {}
							local a0 = aX.getCharacter()
							local function a1(m)
								if _tf(m) == "Instance" and m:IsA("Model") and not aZ[m] and m ~= a0 then
									if aX.isModelAlive(m) then
										aZ[m] = _T
										_tin(aY, m)
									end
								end
							end
							local a2 = workspace:FindFirstChild("Humanoids")
							if a2 then
								local a3 = a2:FindFirstChild("Regions")
								if a3 then
									for _, a4 in _ip(a3:GetChildren()) do
										local a5 = a4:FindFirstChild("ActiveNpcs")
										if a5 then
											for _, a6 in _ip(a5:GetChildren()) do
												if a6:IsA("Model") then
													if a6:FindFirstChildOfClass("Humanoid") then
														a1(a6)
													else
														for _, a7 in _ip(a6:GetChildren()) do
															a1(a7)
														end
													end
												elseif a6:IsA("Folder") then
													for _, a7 in _ip(a6:GetChildren()) do
														a1(a7)
													end
												end
											end
										end
									end
								end
								for _, a4 in _ip(a2:GetChildren()) do
									if a4:IsA("Model") then
										a1(a4)
									end
								end
							end
							for _, a3 in _ip({ "Mobs", "Enemies", "Live", "PveEnemy" }) do
								local f = workspace:FindFirstChild(a3)
								if f then
									for _, m in _ip(f:GetChildren()) do
										a1(m)
									end
								end
							end
							local a3 = workspace:FindFirstChild("Map")
							local a4 = a3 and a3:FindFirstChild("Minigame Map")
							if a4 then
								for _, a5 in _ip(a4:GetDescendants()) do
									if a5:IsA("Model") and a5:FindFirstChildOfClass("Humanoid") then
										a1(a5)
									end
								end
							end
							if #aY == 0 and type(aD.getMobModels) == "function" then
								for _, m in _ip(aD.getMobModels()) do
									a1(m)
								end
							end
							return aY
						end
						function aX.getStationaryNpcRoot(aY)
							local aZ = workspace:FindFirstChild("Debree")
							local a0 = aZ and aZ:FindFirstChild("Regions")
							if a0 then
								for _, a1 in _ip(a0:GetChildren()) do
									local st = a1:FindFirstChild("StationaryNpcs")
									local a2 = st and st:FindFirstChild(aY)
									if a2 then
										local r = a2:FindFirstChild("HumanoidRootPart")
											or a2:FindFirstChildWhichIsA("BasePart", _T)
										if r then
											return r
										end
									end
								end
							end
							for _, a1 in _ip({ "StationaryNpcs", "NPCs" }) do
								local f = workspace:FindFirstChild(a1)
								local a2 = f and f:FindFirstChild(aY)
								if a2 then
									local r = a2:IsA("BasePart") and a2
										or a2:FindFirstChild("HumanoidRootPart")
										or a2:FindFirstChildWhichIsA("BasePart", _T)
									if r then
										return r
									end
								end
							end
							return nil
						end
						function aX.refreshSpawnCache()
							local aY = os.clock()
							if aY - (aX.SpawnCache.LastScan or 0) < 4 then
								return
							end
							aX.SpawnCache.LastScan = aY
							local aZ = workspace:FindFirstChild("Debree")
							local a0 = aZ and aZ:FindFirstChild("Regions")
							if a0 then
								for _, a1 in _ip(a0:GetChildren()) do
									local st = a1:FindFirstChild("StationaryNpcs")
									if st then
										for _, a2 in _ip(st:GetChildren()) do
											local r = a2:FindFirstChild("HumanoidRootPart")
												or a2:FindFirstChildWhichIsA("BasePart", _T)
											if r then
												aX.SpawnCache.Npcs[a2.Name] = r.CFrame
											end
										end
									end
								end
							end
							local a1 = workspace:FindFirstChild("Humanoids")
							local a2 = a1 and a1:FindFirstChild("Regions")
							if a2 then
								for _, a3 in _ip(a2:GetChildren()) do
									local a4 = a3:FindFirstChild("ActiveNpcs")
									if a4 then
										for _, a5 in _ip(a4:GetChildren()) do
											local a6 = a5:GetAttribute("spawnCF") or a5:GetAttribute("SpawnCF")
											if _tf(a6) == "CFrame" then
												aX.SpawnCache.Mobs[a5.Name] = aX.SpawnCache.Mobs[a5.Name] or {}
												local a7 = aX.SpawnCache.Mobs[a5.Name]
												local a8 = _F
												for _, a9 in _ip(a7) do
													if (a9.Position - a6.Position).Magnitude < 8 then
														a8 = _T
														break
													end
												end
												if not a8 then
													_tin(a7, a6)
												end
											end
											for _, a7 in _ip(a5:GetChildren()) do
												if a7:IsA("Model") then
													local r = aX.getRoot(a7)
													if r then
														local a8 = a5.Name ~= "" and a5.Name or a7.Name
														aX.SpawnCache.Mobs[a8] = aX.SpawnCache.Mobs[a8] or {}
														local a9 = aX.SpawnCache.Mobs[a8]
														local a_ = _F
														for _, ba in _ip(a9) do
															if (ba.Position - r.Position).Magnitude < 12 then
																a_ = _T
																break
															end
														end
														if not a_ then
															_tin(a9, r.CFrame)
														end
													end
												end
											end
										end
									end
								end
							end
						end
						function aX.getMobSpawnNames()
							aX.refreshSpawnCache()
							local aY = {}
							local aZ = {}
							for k in _pr(aX.SpawnCache.Mobs) do
								if type(k) == "string" and k ~= "" and not aZ[k] then
									aZ[k] = _T
									_tin(aY, k)
								end
							end
							for _, m in _ip(aX.getActiveNpcModels()) do
								local a0 = (
									m.Parent
									and m.Parent.Name ~= "ActiveNpcs"
									and m.Parent.Name ~= "Mobs"
									and m.Parent.Name ~= "Enemies"
								)
										and m.Parent.Name
									or m.Name
								if type(a0) == "string" and a0 ~= "" and not aZ[a0] then
									aZ[a0] = _T
									_tin(aY, a0)
								end
							end
							table.sort(aY)
							_tin(aY, 1, "Nearest Mob")
							return aY
						end
						function aX.getModelDisplayName(aY)
							if not aY then
								return ""
							end
							local aZ = aY.Parent
							if
								aZ
								and aZ.Name ~= "ActiveNpcs"
								and aZ.Name ~= "Mobs"
								and aZ.Name ~= "Enemies"
								and aZ.Name ~= "Live"
								and aZ.Name ~= "PveEnemy"
								and aZ.Name ~= "Humanoids"
								and aZ.Name ~= "Workspace"
							then
								return aZ.Name
							end
							return aY.Name
						end
						function aX.matchesAlias(aY, aZ)
							local a0 = _slw(_ts(aY or ""))
							local a1 = _slw(_ts(aZ or ""))
							if a0 == "" or a1 == "" then
								return _F
							end
							if _sfi(a0, a1, 1, _T) then
								return _T
							end
							local a2 = aX.BOSS_ALIASES[a1]
							if a2 then
								for _, a3 in _ip(a2) do
									if _sfi(a0, a3, 1, _T) then
										return _T
									end
								end
							end
							return _F
						end
					end
					do
						local aY = {}
						aX.ChestLoot = aY
						function aY.isChestUnavailable(aZ)
							if _tf(aZ) ~= "Instance" or not aZ.Parent then
								return _T
							end
							if aZ:GetAttribute("IsOpen") == _T then
								return _T
							end
							local st = aZ:GetAttribute("ChestState")
							if st == "Opened" or st == "dESPAWNED" or st == "Locked" then
								return _T
							end
							return _F
						end
						function aY.isChestObject(aZ)
							if _tf(aZ) ~= "Instance" or not aZ.Parent then
								return _F
							end
							if aQ then
								local ok, a0 = _pc(aQ.HasTag, aQ, aZ, "Chest")
								if ok and a0 then
									return _T
								end
							end
							if aZ:GetAttribute("ChestGuid") ~= nil or aZ:GetAttribute("ChestState") ~= nil then
								return _T
							end
							local a0 = _slw(aZ.Name)
							if _sfi(a0, "chest", 1, _T) or _sfi(a0, "mound", 1, _T) then
								return _T
							end
							return _F
						end
						function aY.triggerInteract(aZ)
							if _tf(aZ) ~= "Instance" or not aZ.Parent then
								return _F
							end
							local a0 = aZ:IsA("ProximityPrompt") and aZ
								or aZ:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if a0 and a0.Enabled then
								if type(fireproximityprompt) == "function" then
									if (a0.HoldDuration or 0) > 0 then
										if type(firesignal) == "function" and aP then
											_pc(firesignal, a0.PromptButtonHoldBegan, aP)
										end
										_pc(function()
											a0:InputHoldBegin()
										end)
										_tkw(_mn(3.5, a0.HoldDuration + 0.25))
										_pc(fireproximityprompt, a0)
										_tkw(0.15)
										_pc(function()
											a0:InputHoldEnd()
										end)
										if type(firesignal) == "function" and aP then
											_pc(firesignal, a0.PromptButtonHoldEnded, aP)
										end
									else
										_pc(fireproximityprompt, a0)
									end
									return _T
								else
									_pc(function()
										a0:InputHoldBegin()
										_tkw(_mx(0.05, (a0.HoldDuration or 0) + 0.15))
										a0:InputHoldEnd()
									end)
									return _T
								end
							end
							local a1 = aZ:IsA("ClickDetector") and aZ or aZ:FindFirstChildWhichIsA("ClickDetector", _T)
							if a1 and type(fireclickdetector) == "function" then
								return _pc(fireclickdetector, a1)
							end
							return _F
						end
						function aY.canClaimDrop(aZ)
							if _tf(aZ) ~= "Instance" or not aZ.Parent then
								return _F
							end
							if not aP then
								return _T
							end
							local a0 = aP.UserId
							local a1 = aZ:GetAttribute("DropOwnerUserId")
							if a1 ~= nil and _tn(a1) ~= nil and _tn(a1) ~= 0 and _tn(a1) ~= a0 then
								return _F
							end
							local a2 = aZ:GetAttribute("DropReservedFor")
							if a2 ~= nil and a2 ~= "" and _tn(a2) ~= a0 and _ts(a2) ~= aP.Name then
								return _F
							end
							local a3 = aZ:GetAttribute("DropClaimedBy")
							if a3 ~= nil and a3 ~= "" and _tn(a3) ~= a0 and _ts(a3) ~= aP.Name then
								return _F
							end
							return _T
						end
						function aY.collectNearbyDrops(aZ, a0)
							local a1 = aX.getRoot()
							if not a1 then
								return 0
							end
							local a2 = _tn(aZ) or _tn(aT("PickupRange", 85)) or 85
							local a3 = 0
							local a4 = workspace:FindFirstChild("LootDrops")
							if a4 then
								for _, a5 in _ip(a4:GetChildren()) do
									if not S.Unloaded and aY.canClaimDrop(a5) then
										local a6 = aX.resolveVector3(a5)
										if a6 and (a1.Position - a6).Magnitude <= a2 then
											if a0 and (a1.Position - a6).Magnitude > 10 then
												aX.Travel.to(_cf(a6 + _vn(0, 2, 0)))
												_tkw(0.08)
											end
											if aY.triggerInteract(a5) then
												a3 += 1
											end
										end
									end
								end
							end
							for _, a5 in _ip(workspace:GetDescendants()) do
								if a5:IsA("ProximityPrompt") and a5.Enabled then
									local a6 = a5.Parent
									if a6 and aY.canClaimDrop(a6) then
										local a7 = _slw(a6.Name)
										local a8 = _sfi(a7, "drop", 1, _T)
											or _sfi(a7, "loot", 1, _T)
											or _sfi(a7, "coin", 1, _T)
											or _sfi(a7, "pouch", 1, _T)
											or _sfi(a7, "orb", 1, _T)
											or _sfi(a7, "fan", 1, _T)
											or _sfi(a7, "schematic", 1, _T)
											or _sfi(a7, "heart", 1, _T)
											or (
												aT("AutoOpenChest", _T)
												and aY.isChestObject(a6)
												and not aY.isChestUnavailable(a6)
											)
										if a8 then
											local a9 = aX.resolveVector3(a6)
											if a9 and (a1.Position - a9).Magnitude <= a2 then
												if a0 and (a1.Position - a9).Magnitude > 12 then
													aX.Travel.to(_cf(a9 + _vn(0, 2, 0)))
													_tkw(0.08)
												end
												if aY.triggerInteract(a5) then
													a3 += 1
												end
											end
										end
									end
								end
							end
							return a3
						end
						function aY.openChestsNear(aZ, a0, a1)
							local a2 = aX.getRoot()
							if not a2 then
								return 0
							end
							local a3 = _tn(a0) or 80
							local a4 = aZ or a2.Position
							local a5 = 0
							local a6 = {
								workspace:FindFirstChild("Chests"),
								workspace:FindFirstChild("Chest Mounds"),
								workspace:FindFirstChild("Ouwigahara Chest"),
								workspace:FindFirstChild("LootDrops"),
							}
							local function a7(a8)
								if type(a1) ~= "table" or next(a1) == nil then
									return _T
								end
								local a9 = a8:GetAttribute("Tier")
								local a_ = _slw(a8.Name)
								if a9 ~= nil then
									local ba = "Tier " .. _ts(a9)
									if a1[ba] ~= nil then
										return a1[ba] == _T
									end
								end
								if _sfi(a_, "t3", 1, _T) or _sfi(a_, "tier 3", 1, _T) then
									return a1["Tier 3"] == _T
								elseif _sfi(a_, "t2", 1, _T) or _sfi(a_, "tier 2", 1, _T) then
									return a1["Tier 2"] == _T
								elseif _sfi(a_, "t1", 1, _T) or _sfi(a_, "tier 1", 1, _T) then
									return a1["Tier 1"] == _T
								end
								return _T
							end
							local function a8(a9)
								if aY.isChestUnavailable(a9) or not a7(a9) then
									return
								end
								local a_ = aX.resolveVector3(a9)
								if not a_ or (a_ - a4).Magnitude > a3 then
									return
								end
								aX.Travel.to(_CF.lookAt(a_ + _vn(0, 1, 4), a_))
								_tkw(0.15)
								if aY.triggerInteract(a9) then
									a5 += 1
									aX.Runtime.OuwChestsOpened += 1
									_tkw(0.15)
								end
							end
							for _, a9 in _ip(a6) do
								if a9 then
									for _, a_ in _ip(a9:GetChildren()) do
										a8(a_)
									end
								end
							end
							if aQ then
								local ok, a9 = _pc(aQ.GetTagged, aQ, "Chest")
								if ok and type(a9) == "table" then
									for _, c in _ip(a9) do
										a8(c)
									end
								end
							end
							return a5
						end
						function aY.collectWarFansAndSchematics()
							local aZ = aX.getRoot()
							if not aZ then
								return 0
							end
							local a0 = 0
							local a1 = {}
							for _, a2 in _ip(workspace:GetDescendants()) do
								if a2:IsA("Model") or a2:IsA("BasePart") then
									local a3 = a2.Name
									local a4 = _slw(a3)
									local a5 = _F
									for _, a6 in _ip(aX.WAR_FAN_OBJECTS) do
										if a3 == a6 or _sfi(a4, _slw(a6), 1, _T) then
											a5 = _T
											break
										end
									end
									if
										not a5
										and (
											_sfi(a4, "warfan", 1, _T)
											or _sfi(a4, "war fan", 1, _T)
											or _sfi(a4, "schematic", 1, _T)
										)
									then
										a5 = _T
									end
									if
										a5
										and (
											a2:FindFirstChildWhichIsA("ProximityPrompt", _T)
											or a2:FindFirstChildWhichIsA("ClickDetector", _T)
										)
									then
										_tin(a1, a2)
									end
								end
							end
							for _, a2 in _ip(a1) do
								if S.Unloaded then
									break
								end
								local a3 = aX.resolveVector3(a2)
								if a3 then
									aX.Travel.stream(a3)
									aX.Travel.glide(_CF.lookAt(a3 + _vn(0, 2, 4), a3), 185, 4)
									_tkw(0.25)
									if aY.triggerInteract(a2) then
										a0 += 1
										aX.Runtime.WarFansCollected += 1
										aU("War Fans / Schematic", "Interacted with " .. a2.Name, 3)
										_tkw(0.35)
									end
								end
							end
							return a0
						end
						function aY.collectBDAOrbsAndSouls(aZ)
							local a0 = aX.getRoot()
							if not a0 then
								return 0
							end
							local a1 = _tn(aZ) or _tn(aT("SoulRange", 120)) or 120
							local a2 = 0
							if aT("AutoCollectBDAOrbs", _F) then
								for _, a3 in _ip(workspace:GetDescendants()) do
									if a3:IsA("Model") or a3:IsA("BasePart") then
										local a4 = _slw(a3.Name)
										local a5 = _F
										for _, kw in _ip(aX.BDA_ORB_KEYWORDS) do
											if _sfi(a4, kw, 1, _T) then
												a5 = _T
												break
											end
										end
										if a5 and aY.canClaimDrop(a3) then
											local a6 = aX.resolveVector3(a3)
											if a6 and (a0.Position - a6).Magnitude <= _mx(a1, 350) then
												if
													a3:FindFirstChildWhichIsA("ProximityPrompt", _T)
													or a3:FindFirstChildWhichIsA("ClickDetector", _T)
												then
													aX.Travel.to(_cf(a6 + _vn(0, 2, 2)))
													_tkw(0.15)
													if aY.triggerInteract(a3) then
														a2 += 1
														aX.Runtime.OrbsCollected += 1
													end
												end
											end
										end
									end
								end
							end
							if aT("AutoSoul", _F) then
								for _, a3 in _ip(workspace:GetDescendants()) do
									if a3:IsA("ProximityPrompt") and a3.Enabled then
										local p = a3.Parent
										if p and _sfi(_slw(p.Name), "soul", 1, _T) then
											local a4 = aX.resolveVector3(p)
											if a4 and (a0.Position - a4).Magnitude <= a1 then
												aX.Travel.to(_cf(a4 + _vn(0, 2, 0)))
												_tkw(0.1)
												if aY.triggerInteract(a3) then
													a2 += 1
												end
											end
										end
									end
								end
							end
							return a2
						end
						function aY.hasSellableCoins()
							for _, aZ in _ip({ "Coin Pouch", "Coin Pile", "Coin Stack" }) do
								if aX.getInventoryCount(aZ) > 0 then
									return _T
								end
							end
							return _F
						end
						function aY.sellCoinsToGinzo()
							if game.PlaceId ~= aX.PLACES.MainWorld and game.PlaceId ~= aX.PLACES.MainWorldAlt then
								return _F
							end
							if not aY.hasSellableCoins() then
								return _F
							end
							local aZ = os.clock()
							if aZ - (aX.Runtime.LastGinzoAt or 0) < 25 then
								return _F
							end
							aX.Runtime.LastGinzoAt = aZ
							local a0 = type(getgenv) == "function" and getgenv() or _G
							local a1 = aX.getRoot()
							local a2 = a1 and a1.CFrame
							local a3 = aX.getStationaryNpcRoot("Ginzo")
							local a4 = a3 and (a3.CFrame * _cf(0, 0, 4)) or aX.COORDS.Ginzo
							if type(a0) == "table" then
								a0._zhGinzoTrip = _T
								a0._zhGinzoTripAt = aZ
							end
							aX.Travel.glide(a4, 190, 6)
							_tkw(0.35)
							if a3 and a3.Parent then
								aY.triggerInteract(a3.Parent)
							end
							for _, a5 in _ip({ "Coin Pouch", "Coin Pile", "Coin Stack" }) do
								local a6 = aX.getInventoryCount(a5)
								if a6 > 0 then
									aX.fireRemote("SellToGinzo", a5, a6)
									aX.fireRemote("SellItem", a5, a6)
									aX.invokeRemote("GinzoSell", a5, a6)
								end
							end
							_tkw(0.3)
							if a2 and aX.getRoot() then
								aX.Travel.glide(a2, 190, 6)
							end
							if type(a0) == "table" then
								a0._zhGinzoTrip = nil
							end
							return _T
						end
						function aY.hopServer(aZ)
							if not aL or not aM or not aP then
								return _F
							end
							local a0 = (aZ == "Smallest" or aZ == "Asc") and "Asc" or "Desc"
							local a1 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								a0
							)
							local ok, a2 = _pc(game.HttpGet, game, a1)
							if not ok or type(a2) ~= "string" then
								return _F
							end
							local a3, a4 = _pc(aM.JSONDecode, aM, a2)
							if not a3 or type(a4) ~= "table" or type(a4.data) ~= "table" then
								return _F
							end
							local a5 = nil
							for _, a6 in _ip(a4.data) do
								if
									type(a6) == "table"
									and a6.id ~= game.JobId
									and (a6.playing or 0) < (a6.maxPlayers or 100)
								then
									if aZ == "Lowest Ping" then
										if not a5 or (a6.ping or 9999) < (a5.ping or 9999) then
											a5 = a6
										end
									else
										a5 = a6
										break
									end
								end
							end
							if a5 then
								aU("Server Hop", "Hopping to new server...", 3)
								_pc(aL.TeleportToPlaceInstance, aL, game.PlaceId, a5.id, aP)
								return _T
							end
							return _F
						end
						function aY.stepRaidChests()
							if not aX.isAlive() then
								return
							end
							local aZ = aT("RaidChestTiers", aH.RaidChestTiers)
							local a0 = _F
							local a1 = {}
							local function a2(a3)
								if not a3 then
									return
								end
								for _, ch in _ip(a3:GetDescendants()) do
									if
										(ch:IsA("Model") or ch:IsA("BasePart"))
										and aY.isChestObject(ch)
										and not aY.isChestUnavailable(ch)
									then
										local a4 = _slw(ch.Name)
										if
											_sfi(a4, "sealed", 1, _T)
											or _sfi(a4, "mound", 1, _T)
											or _sfi(a4, "chest", 1, _T)
										then
											_tin(a1, ch)
										end
									end
								end
							end
							a2(workspace:FindFirstChild("Chests"))
							a2(workspace:FindFirstChild("Chest Mounds"))
							if aQ then
								local ok, a3 = _pc(aQ.GetTagged, aQ, "Chest")
								if ok and type(a3) == "table" then
									for _, c in _ip(a3) do
										if not aY.isChestUnavailable(c) then
											_tin(a1, c)
										end
									end
								end
							end
							for _, a3 in _ip(a1) do
								if not aT("RaidChests", _F) or S.Unloaded then
									return
								end
								local a4 = aX.resolveVector3(a3)
								if a4 and not aY.isChestUnavailable(a3) then
									a0 = _T
									aX.Travel.glide(_cf(a4 + _vn(0, 25, 0)), 185, 6)
									for _, m in _ip(aX.getActiveNpcModels()) do
										if not aT("RaidChests", _F) or S.Unloaded then
											return
										end
										local mr = aX.getRoot(m)
										local mh = aX.getHumanoid(m)
										if mr and mh and (mr.Position - a4).Magnitude <= 55 then
											while aX.isModelAlive(m) and aT("RaidChests", _F) and not S.Unloaded do
												local a5 = aX.computeAimCFrame(mr, "Above", 7, 0, 0, 0)
												if a5 then
													aX.Travel.aim(a5)
												end
												aX.fireComboAttack("Best Weapon", mh)
												_tkw(0.12)
											end
										end
									end
									aY.openChestsNear(a4, 80, aZ)
									aY.collectNearbyDrops(65, _T)
								end
							end
							if not a0 and aT("RaidHop", _T) and aT("RaidChests", _F) then
								aU("Raid Chests", "Every chest here is looted, hopping servers", 3)
								_tkw(1)
								aY.hopServer(aT("HopTo", "Random"))
							end
						end
					end
					do
						local aY = {}
						aX.Mobs = aY
						function aY.findTargetMob()
							local aZ = aX.getRoot()
							if not aZ then
								return nil
							end
							local a0 = aT("MobSelect", "Nearest Mob")
							local a1, a2 = nil, 4500
							for _, m in _ip(aX.getActiveNpcModels()) do
								local r = aX.getRoot(m)
								if r then
									local a3 = aX.getModelDisplayName(m)
									local a4 = (a0 == nil or a0 == "" or a0 == "Nearest Mob")
										or _sfi(_slw(a3), _slw(a0), 1, _T)
										or _sfi(_slw(m.Name), _slw(a0), 1, _T)
									if a4 then
										local d = (aZ.Position - r.Position).Magnitude
										if d < a2 then
											a2 = d
											a1 = m
										end
									end
								end
							end
							return a1
						end
						function aY.stepMobFarm()
							if not aX.isAlive() then
								return
							end
							local aZ = aY.findTargetMob()
							if not aZ then
								local a0 = aT("MobSelect", "Nearest Mob")
								if a0 and a0 ~= "Nearest Mob" then
									local a1 = aX.SpawnCache.Mobs[a0]
									if a1 and #a1 > 0 then
										aX.Travel.glide(a1[1] * _cf(0, 6, 0), 175, 4)
									end
								end
								return
							end
							local a0 = aX.getRoot(aZ)
							local a1 = aX.getHumanoid(aZ)
							if not a0 or not a1 then
								return
							end
							local a2 = aT("MobFarmMode", "Above")
							local a3 = aT("MobFarmDist", 6)
							local ox = aT("MobFarmOffX", 0)
							local oy = aT("MobFarmOffY", 0)
							local oz = aT("MobFarmOffZ", 0)
							local a4 = aX.computeAimCFrame(a0, a2, a3, ox, oy, oz)
							if a4 then
								local a5 = aX.getRoot()
								if a5 and (a5.Position - a4.Position).Magnitude > 95 then
									aX.Travel.glide(a4, 185, 4)
								else
									aX.Travel.aim(a4)
								end
							end
							if aT("MobFarmKA", _T) then
								aX.fireComboAttack(aT("MobKaWeapon", "Best Weapon"), a1)
							end
							local a5 = os.clock()
							if aT("LootDrops", _T) and a5 - (aX.Runtime.LastLootAt or 0) >= 0.45 then
								aX.Runtime.LastLootAt = a5
								aX.ChestLoot.collectNearbyDrops(45, _F)
							end
							if aT("AutoSoul", _F) and a5 - (aX.Runtime.LastSoulAt or 0) >= 0.8 then
								aX.Runtime.LastSoulAt = a5
								aX.ChestLoot.collectBDAOrbsAndSouls(aT("SoulRange", 120))
							end
						end
						function aY.stepFreezeMobs()
							local aZ = aX.getRoot()
							if not aZ then
								return
							end
							local a0 = _tn(aT("FreezeRange", 65)) or 65
							local a1 = _tn(aT("FreezeThreshold", 100)) or 100
							local a2 = aX.Runtime.FrozenMobs
							for _, m in _ip(aX.getActiveNpcModels()) do
								local r = aX.getRoot(m)
								local h = aX.getHumanoid(m)
								if r and h and h.MaxHealth > 0 then
									local a3 = (h.Health / h.MaxHealth) * 100
									if (aZ.Position - r.Position).Magnitude <= a0 and a3 <= a1 then
										if not a2[h] then
											a2[h] = h.WalkSpeed
										end
										h.WalkSpeed = 0
										r.AssemblyLinearVelocity = _V3.zero
									end
								end
							end
						end
						function aY.unfreezeAll()
							local aZ = aX.Runtime.FrozenMobs
							for h, a0 in _pr(aZ) do
								if h and h.Parent then
									_pc(function()
										h.WalkSpeed = a0 or 16
									end)
								end
							end
							table.clear(aZ)
						end
						function aY.stepInstaKill(aZ)
							local a0 = aX.getRoot()
							if not a0 then
								return
							end
							local a1 = aZ and (_tn(aT("OuwIKRange", 80)) or 80) or (_tn(aT("InstaKillRange", 65)) or 65)
							local a2 = aZ and (_tn(aT("OuwIKThreshold", 35)) or 35) or (_tn(aT("IKThreshold", 0)) or 0)
							for _, m in _ip(aX.getActiveNpcModels()) do
								local r = aX.getRoot(m)
								local h = aX.getHumanoid(m)
								if r and h and h.MaxHealth > 0 and (a0.Position - r.Position).Magnitude <= a1 then
									local a3 = (h.Health / h.MaxHealth) * 100
									local a4 = (a2 == 0) or (a3 <= a2) or (h.Health <= a2)
									if a4 then
										_pc(function()
											h.Health = 0
										end)
									end
								end
							end
						end
						function aY.teleportToMobSpawn(aZ)
							local a0 = aZ or aT("MobTPSelect", "Nearest Mob")
							if a0 == "Nearest Mob" then
								local a1 = aY.findTargetMob()
								local r = a1 and aX.getRoot(a1)
								if r then
									aX.Travel.glide(r.CFrame * _cf(0, 4, 4), 190, 5)
									return _T
								end
								return _F
							end
							for _, m in _ip(aX.getActiveNpcModels()) do
								local a1 = aX.getModelDisplayName(m)
								if a1 == a0 or m.Name == a0 then
									local r = aX.getRoot(m)
									if r then
										aX.Travel.glide(r.CFrame * _cf(0, 4, 4), 190, 5)
										return _T
									end
								end
							end
							aX.refreshSpawnCache()
							local a1 = aX.SpawnCache.Mobs[a0]
							if a1 and #a1 > 0 then
								aX.Travel.glide(a1[1] * _cf(0, 4, 0), 190, 5)
								return _T
							end
							return _F
						end
					end
					do
						local aY = {}
						aX.Bosses = aY
						function aY.isMainWorld()
							local aZ = game.PlaceId
							if aZ == aX.PLACES.Dungeon or aZ == aX.PLACES.Minigames or aZ == aX.PLACES.MainMenu then
								return _F
							end
							if workspace:GetAttribute("MinigameKey") ~= nil then
								return _F
							end
							return _T
						end
						function aY.getSelectedBossSet()
							local aZ = {}
							local a0 = aT("BossMultiSelect", nil)
							local a1 = _F
							if type(a0) == "table" then
								for a2, on in _pr(a0) do
									if on == _T and a2 ~= "All Bosses" then
										a1 = _T
										aZ[a2] = _T
									elseif type(a2) == "number" and type(on) == "string" and on ~= "All Bosses" then
										a1 = _T
										aZ[on] = _T
									end
								end
							end
							if a1 and not (type(a0) == "table" and a0["All Bosses"] == _T) then
								return aZ
							end
							local a2 = aT("BossSelect", "All Bosses")
							if type(a2) == "string" and a2 ~= "" and a2 ~= "All Bosses" then
								aZ[a2] = _T
								return aZ
							end
							for _, a3 in _ip(aX.BOSS_NAMES) do
								aZ[a3] = _T
							end
							return aZ
						end
						function aY.isBossModel(aZ)
							if not aX.isModelAlive(aZ) then
								return _F
							end
							if aZ:GetAttribute("BossTag") == _T or aZ:GetAttribute("Boss") == _T then
								return _T
							end
							local a0 = aX.getModelDisplayName(aZ)
							local a1 = aX.getHumanoid(aZ)
							if a1 and a1.MaxHealth >= 1500 then
								return _T
							end
							for _, a2 in _ip(aX.BOSS_NAMES) do
								if aX.matchesAlias(a0, a2) or aX.matchesAlias(aZ.Name, a2) then
									return _T
								end
							end
							return _F
						end
						function aY.findMatchingBoss(aZ)
							local a0 = aX.getRoot()
							if not a0 then
								return nil, nil
							end
							local a1, a2, a3 = nil, nil, math.huge
							for _, m in _ip(aX.getActiveNpcModels()) do
								local a4 = aX.getModelDisplayName(m)
								local a5 = nil
								for a6 in _pr(aZ) do
									if aX.matchesAlias(a4, a6) or aX.matchesAlias(m.Name, a6) then
										a5 = a6
										break
									end
								end
								if a5 and aY.isBossModel(m) then
									local r = aX.getRoot(m)
									if r then
										local d = (a0.Position - r.Position).Magnitude
										if d < a3 then
											a3 = d
											a1 = m
											a2 = a4 ~= "" and a4 or a5
										end
									end
								end
							end
							return a1, a2
						end
						function aY.findNextBossSpawnWait(aZ)
							aX.refreshSpawnCache()
							local a0, a1, a2 = nil, nil, math.huge
							for _, a3 in _ip({ "WorldEvents", "TimedEvents" }) do
								local a4 = workspace:FindFirstChild(a3) or aJ:FindFirstChild(a3)
								if a4 then
									for _, ev in _ip(a4:GetChildren()) do
										for a5 in _pr(aZ) do
											if aX.matchesAlias(ev.Name, a5) then
												local a6 = ev:GetAttribute("SpawnTime") or 0
												if a6 < a2 then
													a2 = a6
													a1 = ev.Name
													local cf = ev:GetAttribute("spawnCF")
														or aX.SpawnCache.Mobs[a5] and aX.SpawnCache.Mobs[a5][1]
													if _tf(cf) == "CFrame" then
														a0 = cf
													end
												end
											end
										end
									end
								end
							end
							if not a0 then
								for a3 in _pr(aZ) do
									local a4 = aX.SpawnCache.Mobs[a3]
									if a4 and #a4 > 0 then
										a0 = a4[1]
										a1 = a3
										break
									end
								end
							end
							return a0, a1, a2
						end
						function aY.stepBossFarm()
							if not aY.isMainWorld() then
								return
							end
							if not aX.isAlive() then
								return
							end
							local aZ = aY.getSelectedBossSet()
							local a0, a1 = aY.findMatchingBoss(aZ)
							if not a0 then
								if aX.Runtime.ActiveBossName then
									local a2 = aX.Runtime.ActiveBossName
									aX.Runtime.ActiveBossName = nil
									aX.Runtime.ActiveBossModel = nil
									aX.Runtime.BossKillCount += 1
									aV("bosses", "Boss down: " .. _ts(a2), { "Boss Farm, grabbing the drops" }, "good")
									if aT("LootDrops", _T) then
										_tkw(0.25)
										aX.ChestLoot.collectNearbyDrops(85, _T)
									end
									if aT("AutoOpenChest", _T) then
										local r = aX.getRoot()
										if r then
											aX.ChestLoot.openChestsNear(r.Position, 85)
										end
									end
									if aT("AutoSoul", _F) then
										aX.ChestLoot.collectBDAOrbsAndSouls(aT("SoulRange", 120))
									end
									if aT("AutoSellCoins", _F) and aX.ChestLoot.hasSellableCoins() then
										aX.ChestLoot.sellCoinsToGinzo()
									end
									if aT("BossWebhook", _F) then
										local a3 = aT("WebhookURL", "")
										aW(
											a3,
											"Boss Defeated: " .. _ts(a2),
											"Boss Farm cleared **" .. _ts(a2) .. "**",
											{ { name = "Total Boss Kills", value = _ts(aX.Runtime.BossKillCount), inline = _T } },
											3066993
										)
									end
								end
								if aT("BossWait", _F) then
									local a2, a3 = aY.findNextBossSpawnWait(aZ)
									if a2 then
										local a4 = a2 * _cf(0, -14, 0)
										local a5 = aX.getRoot()
										if a5 and (a5.Position - a4.Position).Magnitude > 18 then
											aX.Travel.glide(a4, 185, 5)
										else
											aX.Travel.aim(a4)
										end
										if a3 then
											aH._LastBossStatus = "Waiting under spawn: " .. _ts(a3)
										end
									end
								end
								return
							end
							aX.Runtime.ActiveBossName = a1
							aX.Runtime.ActiveBossModel = a0
							local a2 = aX.getRoot(a0)
							local a3 = aX.getHumanoid(a0)
							if not a2 or not a3 then
								return
							end
							if aT("BossRush", _F) or aT("AutoClaimHunts", _F) then
								local a4 = os.clock()
								if a4 - (aX.Runtime.LastHuntClaimAt or 0) >= 3.0 then
									aX.Runtime.LastHuntClaimAt = a4
									aX.fireRemote("BossHuntsRequest", "Claim")
									for _, hq in _ip(aX.BOSS_HUNT_QUESTS) do
										if aX.matchesAlias(a1, hq.boss) then
											aX.fireRemote("BossHuntsRequest", "Accept", hq.quest)
											aX.fireRemote("AddQuest", hq.quest)
											break
										end
									end
								end
							end
							local a4 = aT("BossFarmMode", "Above")
							local a5 = aT("BossFarmDist", 7)
							local ox = aT("BossFarmOffX", 0)
							local oy = aT("BossFarmOffY", 0)
							local oz = aT("BossFarmOffZ", 0)
							local a6 = aX.computeAimCFrame(a2, a4, a5, ox, oy, oz)
							if a6 then
								local a7 = aX.getRoot()
								if a7 and (a7.Position - a6.Position).Magnitude > 100 then
									aX.Travel.glide(a6, 195, 5)
								else
									aX.Travel.aim(a6)
								end
							end
							aX.fireComboAttack(aT("BossKaWeapon", "Best Weapon"), a3)
						end
						function aY.stepAutoClaimHunts()
							local aZ = os.clock()
							if aZ - (aX.Runtime.LastHuntClaimAt or 0) < 3.0 then
								return
							end
							aX.Runtime.LastHuntClaimAt = aZ
							aX.fireRemote("BossHuntsRequest", "Claim")
						end
						function aY.findMuzanInWorld()
							local aZ = workspace:FindFirstChild("Debree")
							local a0 = aZ and aZ:FindFirstChild("MuzanLairModel")
							if a0 and a0:FindFirstChild("MuzanIsHere123") then
								local r = a0:FindFirstChild("HumanoidRootPart")
									or a0:FindFirstChildWhichIsA("BasePart", _T)
								if r then
									return a0, r
								end
							end
							for _, a1 in _ip(workspace:GetDescendants()) do
								if a1:IsA("Model") and (a1.Name == "Muzan" or a1.Name == "MuzanLairModel") then
									local r = a1:FindFirstChild("HumanoidRootPart")
										or a1:FindFirstChildWhichIsA("BasePart", _T)
									if r then
										return a1, r
									end
								end
							end
							return nil, nil
						end
						function aY.teleportToMuzan()
							local aZ, a0 = aY.findMuzanInWorld()
							if not aZ or not a0 then
								aU("Muzan", "Muzan not spawned (night only) or lair not found in this server", 3)
								return _F
							end
							aX.Travel.stream(a0.Position)
							aX.Travel.glide(a0.CFrame * _cf(0, 0, 5), 195, 6)
							aU("Muzan", "Found Muzan!", 4)
							return _T
						end
						function aY.stepMuzanNotifier()
							local aZ = aY.findMuzanInWorld()
							if aZ and aX.Runtime.SeenMuzanJob ~= game.JobId then
								aX.Runtime.SeenMuzanJob = game.JobId
								aU("Muzan", "Muzan has spawned!", 10)
								aV("events", "Muzan has spawned", { "Server: " .. _ts(game.JobId) }, "bad")
								if aT("BossWebhook", _F) or aT("MuzanNotifier", _F) then
									local a0 = aT("WebhookURL", "")
									aW(
										a0,
										"Muzan Has Spawned",
										"**Muzan** found in server `" .. _ts(game.JobId) .. "`",
										{},
										15158332
									)
								end
							end
						end
						function aY.stepMuzanHuntAndQuests()
							if not aY.isMainWorld() or not aX.isAlive() then
								return
							end
							local aZ, a0 = aY.findMuzanInWorld()
							if aT("MuzanHunt", _F) then
								if aZ and a0 then
									local a1 = aZ:FindFirstChildOfClass("Humanoid")
									if a1 and a1.Health > 0 then
										local a2 = aX.computeAimCFrame(
											a0,
											aT("MuzanFarmMode", "Above"),
											aT("MuzanFarmDist", 7),
											aT("MuzanFarmOffX", 0),
											aT("MuzanFarmOffY", 0),
											aT("MuzanFarmOffZ", 0)
										)
										if a2 then
											local a3 = aX.getRoot()
											if a3 and (a3.Position - a2.Position).Magnitude > 95 then
												aX.Travel.glide(a2, 195, 5)
											else
												aX.Travel.aim(a2)
											end
										end
										aX.fireComboAttack(aT("MuzanKaWeapon", "Best Weapon"), a1)
									else
										aX.Travel.glide(a0.CFrame * _cf(0, 0, 5), 190, 5)
										aX.ChestLoot.triggerInteract(aZ)
									end
								elseif not aX.isDayTime() then
									aU("Muzan Hunt", "No Muzan this server, hopping servers...", 3)
									_tkw(1.5)
									aX.ChestLoot.hopServer(aT("HopTo", "Random"))
								end
							end
							if aT("MuzanQuestFarm", _F) then
								if aZ and a0 then
									aX.Travel.glide(a0.CFrame * _cf(0, 0, 5), 190, 5)
									aX.ChestLoot.triggerInteract(aZ)
									aX.fireRemote("AddQuest", "Muzan Quest")
									aX.fireRemote("MuzanGiveBell")
								end
							end
						end
					end
					do
						local aY = {}
						aX.FinalSelection = aY
						function aY.isInsideFinalSelection()
							local aZ = workspace:GetAttribute("MinigameKey")
							if type(aZ) == "string" and _sfi(_slw(aZ), "final", 1, _T) then
								return _T
							end
							local a0 = workspace:FindFirstChild("Map")
							if
								a0
								and (
									a0:FindFirstChild("Final Selection") or a0:FindFirstChild("Final Selection Plains")
								)
							then
								return _T
							end
							local ok, a1 = _pc(function()
								return aJ["Minigames Place"].Content["Final Selection"].Npcs ~= nil
							end)
							if ok and a1 and game.PlaceId == aX.PLACES.Minigames then
								return _T
							end
							return _F
						end
						function aY.findFinalSelectionTarget()
							local aZ = aX.getRoot()
							if not aZ then
								return nil
							end
							local a0, a1 = nil, math.huge
							for _, m in _ip(aX.getActiveNpcModels()) do
								local a2 = _slw(aX.getModelDisplayName(m) .. " " .. m.Name)
								if
									_sfi(a2, "demon", 1, _T)
									or _sfi(a2, "hand", 1, _T)
									or aY.isInsideFinalSelection()
								then
									local r = aX.getRoot(m)
									if r then
										local d = (aZ.Position - r.Position).Magnitude
										if _sfi(a2, "hand", 1, _T) then
											d = d * 0.25
										end
										if d < a1 then
											a1 = d
											a0 = m
										end
									end
								end
							end
							return a0
						end
						function aY.stepFinalSelection()
							if not aX.isAlive() then
								return
							end
							if not aY.isInsideFinalSelection() then
								local aZ = workspace:FindFirstChild("Map")
									and (
										workspace.Map:FindFirstChild("FinalSelectionPad")
										or workspace.Map:FindFirstChild("Final Selection")
									)
								if aZ then
									local a0 = aX.resolveVector3(aZ)
									if a0 then
										aX.Travel.glide(_cf(a0 + _vn(0, 3, 0)), 185, 5)
										aX.ChestLoot.triggerInteract(aZ)
									end
								end
								return
							end
							local aZ = aY.findFinalSelectionTarget()
							if not aZ then
								if aT("LootDrops", _T) then
									aX.ChestLoot.collectNearbyDrops(65, _T)
								end
								return
							end
							local a0 = aX.getRoot(aZ)
							local a1 = aX.getHumanoid(aZ)
							if not a0 or not a1 then
								return
							end
							local a2 = aX.computeAimCFrame(a0, "Above", 7, 0, 0, 0)
							if a2 then
								local a3 = aX.getRoot()
								if a3 and (a3.Position - a2.Position).Magnitude > 95 then
									aX.Travel.glide(a2, 185, 4)
								else
									aX.Travel.aim(a2)
								end
							end
							aX.fireComboAttack(aT("MobKaWeapon", "Best Weapon"), a1)
							if not aX.isModelAlive(aZ) then
								aX.Runtime.FinalSelectionKills += 1
								if aT("LootDrops", _T) then
									aX.ChestLoot.collectNearbyDrops(65, _T)
								end
							end
							local a3 = aX.getPlayerRace()
							if a3 == "Slayer" then
								aV("progress", "Final Selection done", { "You're a Slayer now" }, "good")
								aU("Final Selection", "Final Selection done!", 6)
								aH.AutoFinalSelection = _F
							end
						end
					end
					do
						local aY = {}
						aX.Dungeon = aY
						function aY.getMinigameKey()
							return workspace:GetAttribute("MinigameKey")
						end
						function aY.getMinigameState()
							return workspace:GetAttribute("MinigameState")
						end
						function aY.getMinigameFloor()
							return _tn(workspace:GetAttribute("MinigameFloor"))
								or _tn(workspace:GetAttribute("Floor"))
								or 0
						end
						function aY.isInDungeon()
							local aZ = game.PlaceId
							if aZ == aX.PLACES.Dungeon or aZ == aX.PLACES.Minigames then
								return _T
							end
							if aY.getMinigameKey() ~= nil then
								return _T
							end
							local a0 = workspace:FindFirstChild("Map")
							if
								a0
								and (
									a0:FindFirstChild("Minigame Map")
									or a0:FindFirstChild("Tower Crystal")
									or a0:FindFirstChild("Ouwigahara")
								)
							then
								return _T
							end
							return _F
						end
						function aY.isOuwigaharaRun()
							local aZ = aY.getMinigameKey()
							if type(aZ) == "string" and _sfi(_slw(aZ), "ouw", 1, _T) then
								return _T
							end
							return aY.isInDungeon() and aZ ~= "Roguelike"
						end
						function aY.isMugenTrainRun()
							local aZ = aY.getMinigameKey()
							if
								type(aZ) == "string" and (
									_sfi(_slw(aZ), "mugen", 1, _T) or _sfi(_slw(aZ), "train", 1, _T)
								)
							then
								return _T
							end
							local a0 = workspace:FindFirstChild("Map")
							if
								a0
								and (
									a0:FindFirstChild("MugenTrain")
									or a0:FindFirstChild("Mugen Train")
									or a0:FindFirstChild("TrainCars")
								)
							then
								return _T
							end
							return _F
						end
						function aY.isOuwigaharaPortalEnabled()
							local aZ = workspace:FindFirstChild("Map")
							local a0 = aZ and aZ:FindFirstChild("OuwigaharaPromptPad")
							if a0 then
								local a1 = a0:FindFirstChildWhichIsA("ProximityPrompt", _T)
								return a1 ~= nil and a1.Enabled
							end
							return _F
						end
						function aY.unlockOuwigahara()
							if aY.isOuwigaharaPortalEnabled() then
								aU("Ouwigahara", "Ouwigahara is already unlocked", 4)
								return _T
							end
							if aX.getPlayerLevel() < 65 then
								aU("Ouwigahara", "Couldn't take Togane's quest, you need level 65", 5)
								return _F
							end
							aX.fireRemote("AddQuest", "Ill find the forge(Lv 65)")
							aU("Ouwigahara", "Heading into the Ouwigahara portal", 4)
							aX.Travel.glide(_cf(-1606, 1011, 1143), 185, 6)
							_tkw(0.4)
							local aZ = workspace:FindFirstChild("Map")
							local a0 = aZ and aZ:FindFirstChild("OuwigaharaPromptPad")
							if a0 then
								local a1 = a0:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if a1 then
									aX.ChestLoot.triggerInteract(a1)
									aU("Ouwigahara", "Ouwigahara unlocked!", 4)
									return _T
								end
							end
							aU("Ouwigahara", "Couldn't find the Ouwigahara portal", 5)
							return _F
						end
						function aY.enterOuwigahara()
							if aY.isInDungeon() then
								return _T
							end
							local aZ = aT("OuwMode", "Tier 1")
							local a0 = 1
							if aZ == "Tier 2" or aZ == "T2" then
								a0 = 2
							elseif aZ == "Mugen Train" then
								a0 = "MugenTrain"
							elseif aZ == "Nightmare" then
								a0 = "Nightmare"
							end
							aX.fireRemote("OuwigaharaRequest", "Enter", a0)
							aX.fireRemote("OuwigaharaRequest", "Queue", aZ)
							local a1 = workspace:FindFirstChild("Map")
							local a2 = a1 and a1:FindFirstChild("OuwigaharaPromptPad")
							if a2 and aX.isAlive() then
								local a3 = aX.getRoot()
								local a4 = aX.resolveVector3(a2)
								if a3 and a4 and (a3.Position - a4).Magnitude <= 180 then
									aX.Travel.glide(_cf(a4 + _vn(0, 3, 0)), 185, 4)
									aX.ChestLoot.triggerInteract(a2)
								end
							end
							return _T
						end
						function aY.stepAutoSkipWave()
							if not aY.isInDungeon() then
								return
							end
							local aZ = os.clock()
							if aZ - (aX.Runtime.LastSkipVoteAt or 0) < 1.5 then
								return
							end
							aX.Runtime.LastSkipVoteAt = aZ
							local a0 = _tn(workspace:GetAttribute("MinigameSkipNeeded"))
							local a1 = _tn(workspace:GetAttribute("MinigameSkipVotes"))
							local a2 = workspace:GetAttribute("MinigameWaveBreak")
							if (a0 and a1 and a1 < a0) or a2 == _T then
								aX.fireRemote("OuwigaharaRequest", "SkipWave")
								aX.fireRemote("SkipWave")
								aX.fireRemote("VoteSkipWave")
							end
						end
						function aY.getTowerCrystal()
							local aZ = workspace:FindFirstChild("Map")
							if aZ then
								return aZ:FindFirstChild("Tower Crystal") or aZ:FindFirstChild("TowerCrystal")
							end
							return nil
						end
						function aY.findPriorityDungeonTarget()
							local aZ = aX.getRoot()
							if not aZ then
								return nil
							end
							local a0, a1 = nil, math.huge
							local a2 = aY.isMugenTrainRun()
							for _, m in _ip(aX.getActiveNpcModels()) do
								local r = aX.getRoot(m)
								if r then
									local d = (aZ.Position - r.Position).Magnitude
									local a3 = _slw(aX.getModelDisplayName(m) .. " " .. m.Name)
									if
										a2
										and (
											_sfi(a3, "enru", 1, _T)
											or _sfi(a3, "enmu", 1, _T)
											or _sfi(a3, "goki", 1, _T)
											or _sfi(a3, "akaza", 1, _T)
										)
									then
										d = d * 0.35
									elseif m:GetAttribute("BossTag") == _T or _sfi(a3, "boss", 1, _T) then
										d = d * 0.6
									end
									if d < a1 then
										a1 = d
										a0 = m
									end
								end
							end
							return a0
						end
						function aY.stepOuwigaharaAndMugen()
							if not aX.isAlive() then
								return
							end
							if not aY.isInDungeon() then
								if aT("AutoEnterOuw", _F) then
									aY.enterOuwigahara()
								end
								return
							end
							local aZ = aY.getMinigameFloor()
							local a0 = _tn(aT("RestartAtFloor", 0)) or 0
							local a1 = workspace:GetAttribute("MinigameRunEnded") == _T
							if aZ > 0 and aZ ~= aX.Runtime.LastDungeonFloor then
								aX.Runtime.LastDungeonFloor = aZ
							end
							if (a0 > 0 and aZ >= a0) or a1 then
								if aT("AutoOuwChest", _T) then
									local a2 = aX.getRoot()
									if a2 then
										aX.ChestLoot.openChestsNear(a2.Position, 350)
									end
									aX.ChestLoot.collectNearbyDrops(180, _T)
								end
								if aT("OuwWebhookEnabled", _F) then
									local a2 = aT("OuwWebhookURL", "")
									if a2 == "" then
										a2 = aT("WebhookURL", "")
									end
									aW(
										a2,
										"Ouwigahara / Dungeon Run Complete",
										"Finished at floor **" .. _ts(aZ) .. "**",
										{
											{ name = "Chests Opened", value = _ts(aX.Runtime.OuwChestsOpened), inline = _T },
											{ name = "Mode", value = _ts(aT("OuwMode", "Tier 1")), inline = _T },
										},
										3447003
									)
								end
								if a0 > 0 and aZ >= a0 then
									aU("Ouwigahara", _sf("Restarting after floor %d", aZ), 4)
									aX.fireRemote("OuwigaharaRequest", "Restart")
									aX.fireRemote("MinigameRestart")
									_tkw(1.5)
									return
								elseif a1 and aT("AutoLeaveDungeon", _F) then
									aU("Ouwigahara", "Ouwigahara done, heading back out", 4)
									aX.fireRemote("OuwigaharaRequest", "Leave")
									aX.fireRemote("LeaveDungeon")
									_tkw(2)
									return
								end
							end
							if aT("AutoSkip", _F) then
								aY.stepAutoSkipWave()
							end
							if aT("OuwIK", _F) then
								aX.Mobs.stepInstaKill(_T)
							end
							local a2 = aY.findPriorityDungeonTarget()
							if not a2 then
								if aT("AutoOuwChest", _T) then
									local a3 = aX.getRoot()
									if a3 then
										aX.ChestLoot.openChestsNear(a3.Position, 300)
									end
									aX.ChestLoot.collectNearbyDrops(150, _T)
								end
								local a3 = aY.getTowerCrystal()
								if a3 then
									local a4 = aX.resolveVector3(a3)
									if a4 then
										aX.Travel.glide(_cf(a4 + _vn(0, 14, 0)), 180, 4)
									end
								end
								return
							end
							local a3 = aX.getRoot(a2)
							local a4 = aX.getHumanoid(a2)
							if not a3 or not a4 then
								return
							end
							local a5 = aT("OuwFarmMode", "Above")
							local a6 = aT("OuwFarmDist", 7)
							local ox = aT("OuwFarmOffX", 0)
							local oy = aT("OuwFarmOffY", 0)
							local oz = aT("OuwFarmOffZ", 0)
							local a7 = aX.computeAimCFrame(a3, a5, a6, ox, oy, oz)
							if a7 then
								local a8 = aX.getRoot()
								if a8 and (a8.Position - a7.Position).Magnitude > 95 then
									aX.Travel.glide(a7, 195, 4)
								else
									aX.Travel.aim(a7)
								end
							end
							aX.fireComboAttack(aT("OuwKaWeapon", "Best Weapon"), a4)
							if aT("AutoOuwChest", _T) and os.clock() - (aX.Runtime.LastChestAt or 0) >= 1.5 then
								aX.Runtime.LastChestAt = os.clock()
								local a8 = aX.getRoot()
								if a8 then
									aX.ChestLoot.openChestsNear(a8.Position, 80)
								end
							end
						end
					end
					do
						local aY = {}
						aX.RogueYeti = aY
						function aY.isInRoguelike()
							local aZ = aX.Dungeon.getMinigameKey()
							return aX.Dungeon.isInDungeon() and aZ == "Roguelike"
						end
						function aY.scoreCardName(aZ)
							local a0 = _slw(_ts(aZ or ""))
							local a1 = aT("CardBlacklist", {})
							if type(a1) == "table" then
								for a2, a3 in _pr(a1) do
									if
										(a3 == _T or type(a2) == "number")
										and _sfi(a0, _slw(_ts(a3 == _T and a2 or a3)), 1, _T)
									then
										return -9999
									end
								end
							end
							local a2 = aT("CardPriority", aH.CardPriority)
							if type(a2) == "table" then
								for a3, a4 in _ip(a2) do
									if _sfi(a0, _slw(_ts(a4)), 1, _T) then
										return 1000 - a3 * 10
									end
								end
							end
							return 50
						end
						function aY.tryPickBestCard()
							if not aP then
								return _F
							end
							local aZ = aP:FindFirstChild("PlayerGui")
							if not aZ then
								return _F
							end
							local a0 = os.clock()
							if a0 - (aX.Runtime.LastCardPickAt or 0) < 0.8 then
								return _F
							end
							local a1, a2, a3 = nil, -10000, nil
							for _, a4 in _ip(aZ:GetDescendants()) do
								if a4:IsA("TextButton") and a4.Visible then
									local a5 = a4.Text
									if type(a5) == "string" and a5 ~= "" then
										local a6 = a4.Parent and _slw(a4.Parent.Name) or ""
										if
											_sfi(a6, "card", 1, _T)
											or _sfi(_slw(a4.Name), "card", 1, _T)
											or _sfi(_slw(a4.Name), "select", 1, _T)
										then
											local sc = aY.scoreCardName(a5)
											if sc > a2 then
												a2 = sc
												a1 = a4
												a3 = a5
											end
										end
									end
								end
							end
							if a1 and a2 > -9000 then
								aX.Runtime.LastCardPickAt = a0
								if type(firesignal) == "function" then
									_pc(firesignal, a1.MouseButton1Click)
								end
								aX.fireRemote("OuwigaharaRequest", "PickCard", a3)
								aX.fireRemote("PickCard", a3)
								aX.Runtime.RogueCardsPicked += 1
								return _T
							end
							return _F
						end
						function aY.stepRoguelike()
							if not aX.isAlive() then
								return
							end
							if not aX.Dungeon.isInDungeon() then
								aX.fireRemote("OuwigaharaRequest", "QueueRoguelike", "Solo")
								aX.fireRemote("RoguelikeRequest", "QueueSolo")
								return
							end
							if aT("AutoPickCards", _F) then
								aY.tryPickBestCard()
							end
							if aT("SkipFloor", _F) then
								aX.Dungeon.stepAutoSkipWave()
							end
							aX.Dungeon.stepOuwigaharaAndMugen()
						end
						function aY.isYetiUp()
							local aZ = workspace:FindFirstChild("Map")
							local a0 = aZ and aZ:FindFirstChild("Map")
							local a1 = (a0 and a0:FindFirstChild("FrozenYeti"))
								or (aZ and aZ:FindFirstChild("FrozenYeti"))
							if a1 then
								local a2 = a1:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if a2 and a2.Enabled then
									return _T, a1, a2
								end
							end
							for _, m in _ip(aX.getActiveNpcModels()) do
								if _sfi(_slw(m.Name), "yeti", 1, _T) then
									return _T, m, nil
								end
							end
							return _F, nil, nil
						end
						function aY.stepYetiFarm()
							if not aX.Bosses.isMainWorld() or not aX.isAlive() then
								return
							end
							local aZ, a0, a1 = aY.isYetiUp()
							if aZ and a0 then
								if a0:IsA("Model") and aX.isModelAlive(a0) then
									local a2 = aX.getRoot(a0)
									local a3 = aX.getHumanoid(a0)
									if a2 and a3 then
										local a4 = aX.computeAimCFrame(a2, "Above", 7, 0, 0, 0)
										if a4 then
											aX.Travel.glide(a4, 190, 5)
										end
										aX.fireComboAttack(aT("BossKaWeapon", "Best Weapon"), a3)
										if not aX.isModelAlive(a0) then
											aX.Runtime.YetiKillCount += 1
											aX.ChestLoot.collectNearbyDrops(85, _T)
										end
										return
									end
								elseif a1 then
									local a2 = aX.resolveVector3(a0) or aX.COORDS.YetiBerg.Position
									aX.Travel.glide(_cf(a2 + _vn(0, 8, 0)), 185, 5)
									_tkw(0.25)
									aX.ChestLoot.triggerInteract(a1)
									_tkw(0.35)
									aX.ChestLoot.collectNearbyDrops(75, _T)
									return
								end
							end
							local a2 = aX.COORDS.YetiBerg
							local a3 = aX.getRoot()
							if a3 and (a3.Position - a2.Position).Magnitude > 450 then
								aX.Travel.glide(a2 * _cf(0, 8, 0), 185, 6)
							end
							if aT("YetiFarmChestsOnCD", _T) then
								aX.ChestLoot.openChestsNear(a2.Position, 350)
								aX.ChestLoot.collectNearbyDrops(120, _T)
							end
						end
					end
					do
						local aY = {
							FarmMobs = function()
								aX.Mobs.stepMobFarm()
							end,
							BossFarm = function()
								aX.Bosses.stepBossFarm()
							end,
							OuwFarm = function()
								aX.Dungeon.stepOuwigaharaAndMugen()
							end,
							AutoEnterOuw = function()
								if not aX.Dungeon.isInDungeon() then
									aX.Dungeon.enterOuwigahara()
								end
							end,
							AutoRoguelike = function()
								aX.RogueYeti.stepRoguelike()
							end,
							AutoYeti = function()
								aX.RogueYeti.stepYetiFarm()
							end,
							AutoFinalSelection = function()
								aX.FinalSelection.stepFinalSelection()
							end,
							RaidChests = function()
								aX.ChestLoot.stepRaidChests()
							end,
							MuzanHunt = function()
								aX.Bosses.stepMuzanHuntAndQuests()
							end,
							MuzanQuestFarm = function()
								aX.Bosses.stepMuzanHuntAndQuests()
							end,
							AutoChests = function()
								local r = aX.getRoot()
								if r then
									aX.ChestLoot.openChestsNear(r.Position, 160)
								end
							end,
							AutoCollectWarFans = function()
								aX.ChestLoot.collectWarFansAndSchematics()
							end,
							AutoCollectBDAOrbs = function()
								aX.ChestLoot.collectBDAOrbsAndSouls(250)
							end,
						}
						local aZ = {
							FarmMobs = 0.08,
							BossFarm = 0.08,
							OuwFarm = 0.08,
							AutoEnterOuw = 2.5,
							AutoRoguelike = 0.2,
							AutoYeti = 0.35,
							AutoFinalSelection = 0.15,
							RaidChests = 0.6,
							MuzanHunt = 0.12,
							MuzanQuestFarm = 0.5,
							AutoChests = 0.75,
							AutoCollectWarFans = 1.5,
							AutoCollectBDAOrbs = 1.0,
						}
						function aX.stopFarm(a0)
							local th = aX.Tasks[a0]
							if th then
								aX.Tasks[a0] = nil
								_pc(task.cancel, th)
							end
							aX.Travel.release(a0)
							aX.Travel.cancelTweens()
						end
						function aX.stopAllFarms()
							for a0, th in _pr(aX.Tasks) do
								aX.Tasks[a0] = nil
								_pc(task.cancel, th)
							end
							aX.Travel.release(nil)
							aX.Travel.cancelTweens()
							aX.Mobs.unfreezeAll()
						end
						function aX.startFarm(a0, a1)
							if S.Unloaded then
								return
							end
							if type(aD.clearConnection) == "function" then
								aD.clearConnection(a0)
							end
							aH[a0] = _T
							if aX.Tasks[a0] then
								return
							end
							local a2 = aY[a0]
							if type(a2) ~= "function" then
								return
							end
							local a3 = aZ[a0] or 0.15
							aX.Travel.own(a0)
							aX.Tasks[a0] = _tks(function()
								while aH[a0] and aT(a0, _F) and not S.Unloaded and not (aE and aE.Unloaded) do
									aS("FarmExt:" .. _ts(a0), a2)
									_tkw(a3)
								end
								aX.Tasks[a0] = nil
								aX.Travel.release(a0)
								aX.Travel.cancelTweens()
							end)
							if a1 then
								aU("Katalyst", "Started " .. _ts(a1), 2)
							end
						end
						local a0 =
							{ Freeze = 0, IK = 0, Skip = 0, Pickup = 0, Muzan = 0, Hunts = 0, Sell = 0, SpawnScan = 0 }
						_tin(S.StepHooks, {
							name = "PS2_Module03_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								local a1 = os.clock()
								if a1 - a0.SpawnScan >= 5.0 then
									a0.SpawnScan = a1
									aX.refreshSpawnCache()
								end
								if aT("FreezeMobs", _F) and a1 - a0.Freeze >= 0.2 then
									a0.Freeze = a1
									aX.Mobs.stepFreezeMobs()
								end
								if aT("InstaKill", _F) and a1 - a0.IK >= 0.15 then
									a0.IK = a1
									aX.Mobs.stepInstaKill(_F)
								end
								if aT("AutoSkip", _F) and a1 - a0.Skip >= 1.5 then
									a0.Skip = a1
									aX.Dungeon.stepAutoSkipWave()
								end
								if aT("PickupAura", _F) and a1 - a0.Pickup >= 0.45 then
									a0.Pickup = a1
									aX.ChestLoot.collectNearbyDrops(aT("PickupRange", 85), _F)
								end
								if aT("MuzanNotifier", _F) and a1 - a0.Muzan >= 3.0 then
									a0.Muzan = a1
									aX.Bosses.stepMuzanNotifier()
								end
								if aT("AutoClaimHunts", _F) and a1 - a0.Hunts >= 3.0 then
									a0.Hunts = a1
									aX.Bosses.stepAutoClaimHunts()
								end
								if aT("AutoSellCoins", _F) and a1 - a0.Sell >= 15.0 then
									a0.Sell = a1
									if aX.ChestLoot.hasSellableCoins() and not aX.Runtime.ActiveBossName then
										aX.ChestLoot.sellCoinsToGinzo()
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aX.stopAllFarms()
						end)
						local a1 = aE and aE.Options or {}
						local a2 = aE and aE.Toggles or {}
						local function a3(a4)
							return a1[a4] or (a2 and a2[a4])
						end
						for _, a4 in _ip({ "FarmMobs", "BossFarm", "OuwFarm", "AutoEnterOuw", "AutoYeti" }) do
							local a5 = a3(a4)
							if type(a5) == "table" and type(a5.OnChanged) == "function" then
								a5:OnChanged(function(a6)
									if a6 then
										aX.startFarm(a4)
									else
										aX.stopFarm(a4)
									end
								end)
							end
						end
						local a4 = a3("FreezeMobs")
						if type(a4) == "table" and type(a4.OnChanged) == "function" then
							a4:OnChanged(function(a5)
								if not a5 then
									aX.Mobs.unfreezeAll()
								end
							end)
						end
						local function a5(a6)
							if a1[a6] ~= nil then
								return _T
							end
							if a2 and a2[a6] ~= nil then
								return _T
							end
							return _F
						end
						local a6 = aG.FarmTab
						if a6 and type(a6.AddGroupbox) == "function" then
							local a7 = a6:AddGroupbox("Mob Farm Positioning & Freeze", "crosshair")
							if not a5("MobSelect") then
								a7:AddDropdown("MobSelect", {
									Text = "Target Mob",
									Description = "Pick mob types to farm",
									Values = aX.getMobSpawnNames(),
									Default = "Nearest Mob",
									Callback = function(v)
										aH.MobSelect = v
									end,
								})
							end
							if not a5("MobFarmKA") then
								a7:AddToggle("MobFarmKA", {
									Text = "Auto Swing While Farming",
									Default = _T,
									Callback = function(v)
										aH.MobFarmKA = v
									end,
								})
							end
							if not a5("MobKaWeapon") then
								a7:AddDropdown("MobKaWeapon", {
									Text = "Kill Aura Weapon",
									Values = { "Best Weapon", "Anything In Hand", "Combat", "Fists" },
									Default = "Best Weapon",
									Callback = function(v)
										aH.MobKaWeapon = v
									end,
								})
							end
							if not a5("MobFarmOffX") then
								a7:AddSlider("MobFarmOffX", {
									Text = "Mob Offset X",
									Default = 0,
									Min = -20,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										aH.MobFarmOffX = _tn(v) or 0
									end,
								})
							end
							if not a5("MobFarmOffY") then
								a7:AddSlider("MobFarmOffY", {
									Text = "Mob Offset Y",
									Default = 0,
									Min = -20,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										aH.MobFarmOffY = _tn(v) or 0
									end,
								})
							end
							if not a5("MobFarmOffZ") then
								a7:AddSlider("MobFarmOffZ", {
									Text = "Mob Offset Z",
									Default = 0,
									Min = -20,
									Max = 20,
									Decimals = 0,
									Callback = function(v)
										aH.MobFarmOffZ = _tn(v) or 0
									end,
								})
							end
							if not a5("FreezeRange") then
								a7:AddSlider("FreezeRange", {
									Text = "Freeze Range",
									Default = 65,
									Min = 15,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aH.FreezeRange = _tn(v) or 65
									end,
								})
							end
							if not a5("FreezeThreshold") then
								a7:AddSlider("FreezeThreshold", {
									Text = "Freeze Below HP %",
									Default = 100,
									Min = 5,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aH.FreezeThreshold = _tn(v) or 100
									end,
								})
							end
							if not a5("InstaKillRange") then
								a7:AddSlider("InstaKillRange", {
									Text = "Insta Kill Range",
									Default = 65,
									Min = 15,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aH.InstaKillRange = _tn(v) or 65
									end,
								})
							end
							if not a5("IKThreshold") then
								a7:AddSlider("IKThreshold", {
									Text = "Insta Kill Below HP % (0 = All)",
									Default = 0,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aH.IKThreshold = _tn(v) or 0
									end,
								})
							end
							if not a5("MobTPSelect") then
								a7:AddDropdown("MobTPSelect", {
									Text = "Mob Teleport Target",
									Values = aX.getMobSpawnNames(),
									Default = "Nearest Mob",
									Callback = function(v)
										aH.MobTPSelect = v
									end,
								})
							end
							a7:AddButton({
								Text = "Teleport to Mob",
								Func = function()
									if not aX.Mobs.teleportToMobSpawn() then
										aU("Mob Teleport", "Couldn't find that mob or spawn", 3)
									end
								end,
							})
							local a8 = a6:AddGroupbox("Boss Settings, Muzan & Final Selection", "skull")
							if not a5("BossWait") then
								a8:AddToggle("BossWait", {
									Text = "Wait At Next Boss",
									Description = "Waits under where the next boss spawns when none are up",
									Default = _F,
									Callback = function(v)
										aH.BossWait = v
									end,
								})
							end
							if not a5("BossRush") then
								a8:AddToggle("BossRush", {
									Text = "Boss Rush (Auto Hunts)",
									Description = "Accepts matching boss hunt quests while farming bosses",
									Default = _F,
									Callback = function(v)
										aH.BossRush = v
									end,
								})
							end
							if not a5("BossFarmMode") then
								a8:AddDropdown("BossFarmMode", {
									Text = "Boss Position",
									Values = { "Above", "Below", "Behind", "In Front" },
									Default = "Above",
									Callback = function(v)
										aH.BossFarmMode = v
									end,
								})
							end
							if not a5("BossFarmDist") then
								a8:AddSlider("BossFarmDist", {
									Text = "Boss Distance",
									Default = 7,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										aH.BossFarmDist = _tn(v) or 7
									end,
								})
							end
							if not a5("BossKaWeapon") then
								a8:AddDropdown("BossKaWeapon", {
									Text = "Boss Weapon",
									Values = { "Best Weapon", "Anything In Hand", "Combat", "Fists" },
									Default = "Best Weapon",
									Callback = function(v)
										aH.BossKaWeapon = v
									end,
								})
							end
							if not a5("BossFinisherHP") then
								a8:AddSlider("BossFinisherHP", {
									Text = "Skill Finisher Below HP %",
									Default = 15,
									Min = 0,
									Max = 50,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aH.BossFinisherHP = _tn(v) or 15
									end,
								})
							end
							if not a5("BossWebhook") then
								a8:AddToggle("BossWebhook", {
									Text = "Boss Kill Webhook",
									Default = _F,
									Callback = function(v)
										aH.BossWebhook = v
									end,
								})
							end
							if not a5("AutoFinalSelection") then
								a8:AddToggle("AutoFinalSelection", {
									Text = "Auto Final Selection (Any Lv)",
									Description = "Does Final Selection For you",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("AutoFinalSelection", "Auto Final Selection")
										else
											aH.AutoFinalSelection = _F
											aX.stopFarm("AutoFinalSelection")
										end
									end,
								})
							end
							if not a5("MuzanNotifier") then
								a8:AddToggle("MuzanNotifier", {
									Text = "Muzan Spawn Notifier",
									Default = _F,
									Callback = function(v)
										aH.MuzanNotifier = v
									end,
								})
							end
							if not a5("MuzanHunt") then
								a8:AddToggle("MuzanHunt", {
									Text = "Server Hop & Hunt Muzan",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("MuzanHunt", "Muzan Hunt")
										else
											aH.MuzanHunt = _F
											aX.stopFarm("MuzanHunt")
										end
									end,
								})
							end
							if not a5("MuzanQuestFarm") then
								a8:AddToggle("MuzanQuestFarm", {
									Text = "Auto Muzan Quest",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("MuzanQuestFarm", "Auto Muzan Quest")
										else
											aH.MuzanQuestFarm = _F
											aX.stopFarm("MuzanQuestFarm")
										end
									end,
								})
							end
							a8:AddButton({
								Text = "TP to Muzan (if spawned)",
								Func = function()
									aX.Bosses.teleportToMuzan()
								end,
							})
							a8:AddButton({
								Text = "Show Boss Drop Chances",
								Func = function()
									local a9 = aT("BossSelect", "All Bosses")
									local a_ = aX.DROP_CHANCES[a9]
									if a_ then
										aU(a9 .. " Drops", _tcc(a_, ", "), 6)
									else
										aU(
											"Boss Drops",
											"Select a specific boss (e.g. Domae, Gyutai, Saneri, FrozenYeti)",
											5
										)
									end
								end,
							})
							local a9 = a6:AddGroupbox("Chests, Drops, War Fans & BDA Orbs", "package-open")
							if not a5("LootDrops") then
								a9:AddToggle("LootDrops", {
									Text = "Auto Collect Drops",
									Default = _T,
									Callback = function(v)
										aH.LootDrops = v
									end,
								})
							end
							if not a5("AutoOpenChest") then
								a9:AddToggle("AutoOpenChest", {
									Text = "Auto Open Chests",
									Default = _T,
									Callback = function(v)
										aH.AutoOpenChest = v
									end,
								})
							end
							if not a5("PickupAura") then
								a9:AddToggle("PickupAura", {
									Text = "Pickup Aura",
									Default = _F,
									Callback = function(v)
										aH.PickupAura = v
									end,
								})
							end
							if not a5("PickupRange") then
								a9:AddSlider("PickupRange", {
									Text = "Pickup Range",
									Default = 85,
									Min = 15,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aH.PickupRange = _tn(v) or 85
									end,
								})
							end
							if not a5("AutoChests") then
								a9:AddToggle("AutoChests", {
									Text = "Auto Open Nearby Chests",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("AutoChests", "Auto Chests")
										else
											aH.AutoChests = _F
											aX.stopFarm("AutoChests")
										end
									end,
								})
							end
							if not a5("RaidChests") then
								a9:AddToggle("RaidChests", {
									Text = "Auto Raid Sealed Chests",
									Description = "Kills the guards, opens every sealed chest and grabs the loot",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("RaidChests", "Auto Raid Chests")
										else
											aH.RaidChests = _F
											aX.stopFarm("RaidChests")
										end
									end,
								})
							end
							if not a5("RaidHop") then
								a9:AddToggle("RaidHop", {
									Text = "Hop Servers When Looted",
									Default = _T,
									Callback = function(v)
										aH.RaidHop = v
									end,
								})
							end
							if not a5("AutoSellCoins") then
								a9:AddToggle("AutoSellCoins", {
									Text = "Auto Sell Coins to Ginzo",
									Default = _F,
									Callback = function(v)
										aH.AutoSellCoins = v
									end,
								})
							end
							if not a5("AutoCollectWarFans") then
								a9:AddToggle("AutoCollectWarFans", {
									Text = "Auto Collect War Fans & Schematics",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("AutoCollectWarFans", "War Fans & Schematics Collector")
										else
											aH.AutoCollectWarFans = _F
											aX.stopFarm("AutoCollectWarFans")
										end
									end,
								})
							end
							if not a5("AutoCollectBDAOrbs") then
								a9:AddToggle("AutoCollectBDAOrbs", {
									Text = "Auto Collect Evil Art / BDA Orbs",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("AutoCollectBDAOrbs", "BDA Orbs Collector")
										else
											aH.AutoCollectBDAOrbs = _F
											aX.stopFarm("AutoCollectBDAOrbs")
										end
									end,
								})
							end
							if not a5("AutoSoul") then
								a9:AddToggle("AutoSoul", {
									Text = "Eat Every Soul",
									Description = "Eats every soul that drops near you (Slayer bosses)",
									Default = _F,
									Callback = function(v)
										aH.AutoSoul = v
									end,
								})
							end
							if not a5("SoulRange") then
								a9:AddSlider("SoulRange", {
									Text = "Soul Pickup Range",
									Default = 120,
									Min = 25,
									Max = 350,
									Decimals = 0,
									Callback = function(v)
										aH.SoulRange = _tn(v) or 120
									end,
								})
							end
						end
						local a7 = aG.DungeonTab
						if a7 and type(a7.AddGroupbox) == "function" then
							local a8 = a7:AddGroupbox("Mugen Train, Ouwigahara & Roguelike Settings", "train")
							if not a5("OuwMode") then
								a8:AddDropdown("OuwMode", {
									Text = "Dungeon / Ouwigahara Mode",
									Values = { "Tier 1", "Tier 2", "Mugen Train", "Nightmare" },
									Default = "Tier 1",
									Callback = function(v)
										aH.OuwMode = v
									end,
								})
							end
							if not a5("OuwFarmMode") then
								a8:AddDropdown("OuwFarmMode", {
									Text = "Dungeon Farm Position",
									Values = { "Above", "Below", "Behind", "In Front" },
									Default = "Above",
									Callback = function(v)
										aH.OuwFarmMode = v
									end,
								})
							end
							if not a5("OuwFarmDist") then
								a8:AddSlider("OuwFarmDist", {
									Text = "Dungeon Farm Distance",
									Default = 7,
									Min = 1,
									Max = 25,
									Decimals = 0,
									Callback = function(v)
										aH.OuwFarmDist = _tn(v) or 7
									end,
								})
							end
							if not a5("OuwKaWeapon") then
								a8:AddDropdown("OuwKaWeapon", {
									Text = "Dungeon Weapon",
									Values = { "Best Weapon", "Anything In Hand", "Combat", "Fists" },
									Default = "Best Weapon",
									Callback = function(v)
										aH.OuwKaWeapon = v
									end,
								})
							end
							if not a5("OuwIK") then
								a8:AddToggle("OuwIK", {
									Text = "Dungeon Insta Kill",
									Default = _F,
									Callback = function(v)
										aH.OuwIK = v
									end,
								})
							end
							if not a5("OuwIKThreshold") then
								a8:AddSlider("OuwIKThreshold", {
									Text = "Dungeon Insta Kill HP %",
									Default = 35,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aH.OuwIKThreshold = _tn(v) or 35
									end,
								})
							end
							if not a5("RestartAtFloor") then
								a8:AddSlider("RestartAtFloor", {
									Text = "Restart At Floor (0 = Never)",
									Default = 0,
									Min = 0,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aH.RestartAtFloor = _tn(v) or 0
									end,
								})
							end
							if not a5("AutoLeaveDungeon") then
								a8:AddToggle("AutoLeaveDungeon", {
									Text = "Auto Leave Dungeon",
									Default = _F,
									Callback = function(v)
										aH.AutoLeaveDungeon = v
									end,
								})
							end
							if not a5("AutoRoguelike") then
								a8:AddToggle("AutoRoguelike", {
									Text = "Auto Roguelike",
									Description = "Queues, clears and leaves roguelike runs over and over",
									Default = _F,
									Callback = function(v)
										if v then
											aX.startFarm("AutoRoguelike", "Auto Roguelike")
										else
											aH.AutoRoguelike = _F
											aX.stopFarm("AutoRoguelike")
										end
									end,
								})
							end
							if not a5("AutoPickCards") then
								a8:AddToggle("AutoPickCards", {
									Text = "Auto Pick Cards",
									Default = _F,
									Callback = function(v)
										aH.AutoPickCards = v
									end,
								})
							end
							if not a5("SkipFloor") then
								a8:AddToggle("SkipFloor", {
									Text = "Auto Skip Floor / Breaks",
									Default = _F,
									Callback = function(v)
										aH.SkipFloor = v
									end,
								})
							end
							if not a5("YetiFarmChestsOnCD") then
								a8:AddToggle("YetiFarmChestsOnCD", {
									Text = "Yeti: Farm Chests on Cooldown",
									Default = _T,
									Callback = function(v)
										aH.YetiFarmChestsOnCD = v
									end,
								})
							end
							a8:AddButton({
								Text = "Unlock Ouwigahara (Lv 65)",
								Func = function()
									aX.Dungeon.unlockOuwigahara()
								end,
							})
							a8:AddButton({
								Text = "Leave Dungeon Now",
								Func = function()
									aX.fireRemote("OuwigaharaRequest", "Leave")
									aX.fireRemote("LeaveDungeon")
								end,
							})
						end
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					if type(aD) ~= "table" then
						return
					end
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S
						or { StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, Connections = {}, TempConnections = {}, Unloaded = _F }
					local aH = aD.State or {}
					local aI = aD.Connections or {}
					local aJ = aD.Players or game:GetService("Players")
					local aK = aD.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aL = aD.RunService or game:GetService("RunService")
					local aM = aD.HttpService or game:GetService("HttpService")
					local aN = aD.TeleportService or game:GetService("TeleportService")
					local aO = aD.UserInputService or game:GetService("UserInputService")
					local aP = aD.VirtualUser or game:GetService("VirtualUser")
					local aQ = aD.VirtualInputManager or game:GetService("VirtualInputManager")
					local aR = aD.LocalPlayer or (aJ and aJ.LocalPlayer)
					local aS = aD.NPC_POSITIONS or {}
					local aT = aD.BOSS_LIST or {}
					local aU = aD.CLAN_LIST
						or {
							"Kamado",
							"Agatsuma",
							"Hashibira",
							"Tomioka",
							"Kocho",
							"Rengoku",
							"Uzui",
							"Tokito",
							"Kanroji",
							"Shinazugawa",
							"Iguro",
							"Himejima",
						}
					local aV = aD.safeCall
						or function(aW, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, aX = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Project_Slayers_2] " .. _ts(aW) .. ": " .. _ts(aX))
							end
							return ok, aX
						end
					local aW = aD.clearConnection
						or function(aX)
							local aY = aI[aX]
							if aY then
								if
									_tf(aY) == "RBXScriptConnection"
									or (type(aY) == "table" and type(aY.Disconnect) == "function")
								then
									_pc(function()
										aY:Disconnect()
									end)
								end
								aI[aX] = nil
							end
						end
					local aX = aD.getFlag
						or function(aY, aZ)
							if type(aH) == "table" and aH[aY] ~= nil then
								return aH[aY]
							end
							local a0 = aE and aE.Flags or {}
							if a0[aY] ~= nil then
								return a0[aY]
							end
							local a1 = aE and aE.Options and aE.Options[aY]
							if type(a1) == "table" and a1.Value ~= nil then
								return a1.Value
							end
							return aZ
						end
					local aY = aD.getCharacter or function()
						return aR and aR.Character
					end
					local aZ = aD.getRoot
						or function(a0)
							local c = a0 or aY()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart")
						end
					local a0 = aD.getHumanoid
						or function(a1)
							local c = a1 or aY()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
					local a1 = aD.findRemote
						or function(a2)
							if not aK then
								return nil
							end
							local a3 = aK:FindFirstChild(a2, _T)
							if a3 and (a3:IsA("RemoteEvent") or a3:IsA("RemoteFunction")) then
								return a3
							end
							return nil
						end
					local a2 = aD.fireRemote
						or function(a3, ...)
							local a4 = a1(a3)
							if a4 and a4:IsA("RemoteEvent") then
								aV("Remote:" .. a3, a4.FireServer, a4, ...)
								return _T
							end
							return _F
						end
					local a3 = aD.invokeRemote
						or function(a4, ...)
							local a5 = a1(a4)
							if a5 and a5:IsA("RemoteFunction") then
								return aV("Invoke:" .. a4, a5.InvokeServer, a5, ...)
							end
							return _F, nil
						end
					local a4 = aD.fireAttack
						or function()
							if not a2("Tool_Mouse", "Down", _V3.zero) then
								aV("M1Click", function()
									aP:CaptureController()
									aP:Button1Down(_v2(0, 0))
									_tkw(0.02)
									aP:Button1Up(_v2(0, 0))
								end)
							else
								task.defer(function()
									a2("Tool_Mouse", "Up", _V3.zero)
								end)
							end
						end
					local a5 = aD.sendKeyTap
						or function(a6, a7)
							aV("KeyTap", function()
								aQ:SendKeyEvent(_T, a6, _F, game)
								_tkw(a7 or 0.05)
								aQ:SendKeyEvent(_F, a6, _F, game)
							end)
						end
					local a6 = aD.getMobModels or function()
						return {}
					end
					local a7 = aD.computeFarmCFrame or function(a8)
						return a8.CFrame * _cf(0, 6, 0)
					end
					local a8 = aD.collectNearbyDrops or function() end
					local a9 = aD.ProgExt or {}
					aD.ProgExt = a9
					a9.Active = _T
					a9.Version = "1.0.0"
					local a_ = "KatalystHub/ProjectSlayers2"
					local ba = (type(getgenv) == "function" and getgenv()) or _G
					local bc = {
						"Water",
						"Flame",
						"Thunder",
						"Wind",
						"Mist",
						"Insect",
						"Sound",
						"Beast",
						"Flower",
						"Serpent",
						"Love",
						"Stone",
						"Sun",
						"Moon",
					}
					local bd = {
						"Blood Manipulation",
						"Cryokinesis",
						"Pyrokenesis",
						"Tamari",
						"Arrow",
						"Thread",
						"Shockwave",
						"Swamp",
						"Dream",
					}
					local be = {
						"Sword Mastery",
						"Claws Mastery",
						"Scythe Mastery",
						"Spear Mastery",
						"Axe and Mace Mastery",
						"Sickles Mastery",
						"Reaping Blades Mastery",
						"Soryu Mastery",
						"Tai Chi Mastery",
						"Insect Mastery",
						"Thunder Mastery",
						"Blood Manipulation Mastery",
						"Cryokinesis Mastery",
						"Pyrokenesis Mastery",
						"Tamari Mastery",
						"Arrow Mastery",
					}
					local bf = {
						"Firstlight War Fans Schematic",
						"Firstlight Lantern Schematic",
						"Firstlight Haori Schematic",
						"Firstlight Tanto Schematic",
						"Firstlight Sound Cleavers Schematic",
						"Nightfall Sickles Schematic",
						"Nightfall Serpent Katana Schematic",
						"Nightfall Gauntlet Schematic",
					}
					local bi = {
						"RELEASE",
						"PROJECTSLAYERS2",
						"SLAYER2",
						"OUWIGAHARA",
						"UPDATE1",
						"FREESPINS",
						"CLANSPINS",
						"DEMONART",
						"BREATHING",
						"SORRYFORSHUTDOWN",
						"THANKSFOR10K",
						"ZERO",
					}
					local bj = {
						SmartSide = "Slayer",
						SmartStepCounts = {},
						SmartLastStepKey = "",
						SmartStoppedReason = "",
						ActiveQuestName = "",
						ActiveQuestTarget = "",
						QuestCooldownUntil = 0,
						WagonQuestFarm = _F,
						WagonClearedCount = 0,
						AutoFinalSelection = _F,
						FinalSelectionKills = 0,
						AutoDeliveryQuests = _F,
						DeliveryDoneCount = 0,
						CrowQuestFarm = _F,
						CrowDoneCount = 0,
						MuzanQuestFarm = _F,
						MuzanHunt = _F,
						MuzanGiveBell = _T,
						MuzanBellSlot = 1,
						MuzanFarmOffX = 0,
						MuzanFarmOffY = 6,
						MuzanFarmOffZ = 0,
						AutoInfirmaryQuest = _F,
						AutoShovelQuest = _F,
						SpiderLilyCount = 0,
						AutoOreFarm = _F,
						OreCount = 0,
						AutoLotusFarm = _F,
						LotusCount = 0,
						AutoSchematics = _F,
						RaidChests = _F,
						RaidChestTiers = "All Tiers",
						GourdKeepWen = 0,
						GourdUsedSession = 0,
						AutoBoulderSplit = _F,
						AutoMeditate = _F,
						AutoCupGame = _F,
						AutoAimTraining = _F,
						AutoHorse = _F,
						HorseTameAutoBuy = _F,
						TrainingActive = _F,
						GourdMinigameHooked = _F,
						DesiredClans = { Kamado = _T },
						SpinCountSession = 0,
						LastRolledClan = "",
						AutoBreathing = _F,
						BreathingPick = "Water",
						AutoDemonArt = _F,
						DemonArtPick = "Blood Manipulation",
						AutoBecomeDemon = _F,
						AutoGamble = _F,
						GambleMinWen = 500,
						GambleMaxWen = 250000,
						GambleFlipCount = 0,
						GambleStartWen = 0,
						AutoSellCoins = _F,
						AutoSell = _F,
						SellMaxRarity = "UnCommon",
						AutoMastery = _F,
						MastWeaponMode = "Best Weapon",
						MastSkillRate = 0.75,
						HoldSkillKeys = { Z = _T, X = _T, C = _T, V = _T },
						SkillPointMovesFirst = _T,
						SkillPointsSpent = 0,
						AutoSoul = _F,
						SoulRange = 120,
						AutoGrip = _F,
						SoulsEatenSession = 0,
						AutoTitleFarm = _F,
						TitleAutoEquip = _F,
						TitleToFarm = "Closest To Done",
						BMNotifier = _F,
						BMAutoBuy = _F,
						BMLastAlertAt = 0,
						BMTargetItems = { Gauntlet = _T, ["Nightfall Forged Ingot"] = _T },
						AutoForge = _F,
						ForgeWeapons = _T,
						ForgeArmor = _F,
						ForgeBuyMats = _T,
						ForgeSwapCloth = _F,
						ForgeEarnWen = _F,
						ItemsCraftedSession = 0,
						RefineGuard = _F,
						RefineKeepWen = 5000,
						RefinedSession = 0,
						AutoBuyBait = _F,
						BaitToBuy = "Worm",
						BaitAmount = 25,
						AutoLegendaryRod = _F,
						AutoUnlockShrines = _F,
						CustomPromoCode = "",
						AutoRedeemCodes = _F,
						RedeemingInProgress = _F,
						RedeemedCodes = {},
					}
					a9.State = bj
					local bk = {
						SmartSide = "Slayer",
						AutoDeliveryQuests = _F,
						CrowQuestFarm = _F,
						WagonQuestFarm = _F,
						AutoFinalSelection = _F,
						MuzanQuestFarm = _F,
						MuzanHunt = _F,
						MuzanGiveBell = _T,
						MuzanBellSlot = 1,
						AutoInfirmaryQuest = _F,
						AutoShovelQuest = _F,
						AutoOreFarm = _F,
						AutoLotusFarm = _F,
						AutoSchematics = _F,
						RaidChests = _F,
						RaidChestTiers = "All Tiers",
						GourdKeepWen = 0,
						AutoBuyGourd = _F,
						AutoBoulderSplit = _F,
						AutoMeditate = _F,
						AutoCupGame = _F,
						AutoAimTraining = _F,
						AutoHorse = _F,
						HorseTameAutoBuy = _F,
						AutoBreathing = _F,
						BreathingPick = "Water",
						AutoDemonArt = _F,
						DemonArtPick = "Blood Manipulation",
						AutoBecomeDemon = _F,
						AutoGamble = _F,
						GambleMinWen = 500,
						GambleMaxWen = 250000,
						AutoSellCoins = _F,
						AutoSell = _F,
						SellMaxRarity = "UnCommon",
						AutoMastery = _F,
						MastWeaponMode = "Best Weapon",
						MastSkillRate = 0.75,
						SkillPointMovesFirst = _T,
						AutoSoul = _F,
						SoulRange = 120,
						AutoGrip = _F,
						AutoTitleFarm = _F,
						TitleAutoEquip = _F,
						TitleToFarm = "Closest To Done",
						BMNotifier = _F,
						BMAutoBuy = _F,
						AutoForge = _F,
						ForgeWeapons = _T,
						ForgeArmor = _F,
						ForgeBuyMats = _T,
						ForgeSwapCloth = _F,
						ForgeEarnWen = _F,
						RefineGuard = _F,
						RefineKeepWen = 5000,
						AutoBuyBait = _F,
						BaitToBuy = "Worm",
						BaitAmount = 25,
						AutoLegendaryRod = _F,
						AutoUnlockShrines = _F,
						CustomPromoCode = "",
						AutoRedeemCodes = _F,
					}
					for k, v in _pr(bk) do
						if aH[k] == nil then
							aH[k] = v
						end
					end
					local bl = {}
					a9.Labels = bl
					local bm = {}
					local bn = {}
					local bo = {}
					local bq = {}
					a9.Core = bq
					do
						function bq.hasControl(bs)
							if not aE then
								return _F
							end
							local bt = aE.Options and aE.Options[bs] ~= nil
							local bu = aE.Toggles and aE.Toggles[bs] ~= nil
							return bt or bu
						end
						function bq.notify(bs, bt, bu)
							if aE and type(aE.Notify) == "function" then
								_pc(
									aE.Notify,
									aE,
									{ Title = _ts(bs or "Katalyst"), Description = _ts(bt or ""), Time = _tn(bu) or 4 }
								)
							end
						end
						function bq.progressHook(bs, bt, bu, bw)
							local bx = ba and ba._zhProgressHook
							if type(bx) == "function" then
								_pc(bx, bs, bt, bu or {}, bw or "info")
							end
						end
						function bq.setLabel(bs, bt)
							local bu = bl[bs]
							if bu and type(bu.SetText) == "function" then
								_pc(bu.SetText, bu, _ts(bt))
							elseif bu and type(bu.Set) == "function" then
								_pc(bu.Set, bu, _ts(bt))
							end
						end
						function bq.onCooldown(bs)
							local bt = bm[bs]
							return bt ~= nil and os.clock() < bt
						end
						function bq.setCooldown(bs, bt)
							bm[bs] = os.clock() + (_tn(bt) or 1)
						end
						function bq.ensureFolder(bs)
							if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
								return _F
							end
							local bt = {}
							for bu in string.gmatch(bs, "[^/]+") do
								_tin(bt, bu)
								local bw = _tcc(bt, "/")
								if not isfolder(bw) then
									_pc(makefolder, bw)
								end
							end
							return _T
						end
						function bq.readJsonFile(bs, bt)
							local bu = a_ .. "/" .. bs
							if type(isfile) == "function" and type(readfile) == "function" and isfile(bu) then
								local ok, bw = _pc(readfile, bu)
								if ok and type(bw) == "string" and #bw > 0 and aM then
									local bx, by = _pc(aM.JSONDecode, aM, bw)
									if bx and by ~= nil then
										return by
									end
								end
							end
							return bt
						end
						function bq.writeJsonFile(bs, bt)
							bq.ensureFolder(a_)
							local bu = a_ .. "/" .. bs
							if type(writefile) == "function" and aM then
								local bw, bx = _pc(aM.JSONEncode, aM, bt)
								if bw and type(bx) == "string" then
									_pc(writefile, bu, bx)
									return _T
								end
							end
							return _F
						end
						function bq.requireCAM(bs, bt)
							if bn[bs] ~= nil then
								if bn[bs] == _F then
									return nil
								end
								return bn[bs]
							end
							local ok, bu = _pc(function()
								local bw = bt()
								if bw and bw:IsA("ModuleScript") then
									return require(bw)
								end
								return nil
							end)
							if ok and bu ~= nil then
								bn[bs] = bu
								return bu
							end
							bn[bs] = _F
							return nil
						end
						function bq.getCAM()
							return aK and aK:FindFirstChild("CAM")
						end
						function bq.getUtility()
							return bq.requireCAM("Utility", function()
								local bs = bq.getCAM()
								local bt = bs and bs:FindFirstChild("Global")
								return bt and bt:FindFirstChild("Utility")
							end)
						end
						function bq.getQuestsModule()
							return bq.requireCAM("Quests", function()
								local bs = bq.getCAM()
								local bt = bs and bs:FindFirstChild("Global")
								local bu = bt and bt:FindFirstChild("Subsets")
								local gp = bu and bu:FindFirstChild("Gameplay")
								return gp and gp:FindFirstChild("Quests")
							end)
						end
						function bq.getCollectibles()
							return bq.requireCAM("Collectibles", function()
								local bs = bq.getCAM()
								local bt = bs and bs:FindFirstChild("Global")
								local bu = bt and bt:FindFirstChild("Collectibles")
								return bu and bu:FindFirstChild("Items")
							end)
						end
						function bq.getShopModule()
							return bq.requireCAM("Shop", function()
								local bs = bq.getCAM()
								local bt = bs and bs:FindFirstChild("Global")
								return bt and bt:FindFirstChild("Shop")
							end)
						end
						function bq.getSkillsProvider()
							return bq.requireCAM("SkillsProvider", function()
								local bs = bq.getCAM()
								local bt = bs and bs:FindFirstChild("Client")
								local bu = bt and bt:FindFirstChild("Controllers")
								return bu and bu:FindFirstChild("Skills_Provider")
							end)
						end
						function bq.getSignalEvent()
							return bq.requireCAM("SignalEvent", function()
								local bs = aK and aK:FindFirstChild("Communication")
								local bt = bs and bs:FindFirstChild("ServerAndClient")
								local bu = bt and bt:FindFirstChild("Signals")
								return bu and bu:FindFirstChild("SignalEvent")
							end)
						end
						function bq.getSignalFunction()
							return bq.requireCAM("SignalFunction", function()
								local bs = aK and aK:FindFirstChild("Communication")
								local bt = bs and bs:FindFirstChild("ServerAndClient")
								local bu = bt and bt:FindFirstChild("Signals")
								return bu and bu:FindFirstChild("SignalFunction")
							end)
						end
						function bq.sendSignal(bs, ...)
							local bt = bq.getSignalEvent()
							if type(bt) == "table" and type(bt.ToServer) == "function" then
								local ok = _pc(bt.ToServer, bs, ...)
								if ok then
									return _T
								end
							end
							return a2(bs, ...)
						end
						function bq.invokeSignal(bs, ...)
							local bt = bq.getSignalFunction()
							if type(bt) == "table" and type(bt.ToServer) == "function" then
								local ok, bu = _pc(bt.ToServer, bs, ...)
								if ok then
									return _T, bu
								end
							end
							return a3(bs, ...)
						end
						function bq.getPlayerData()
							local bs = bq.getUtility()
							if type(bs) == "table" and type(bs.GetData) == "function" and aR then
								local ok, bt = _pc(bs.GetData, aR)
								if ok and type(bt) == "table" then
									return bt
								end
							end
							return nil
						end
						function bq.getInventoryFolder()
							local bs = bq.getPlayerData()
							if bs and bs.Inventory and bs.Inventory.Inventory then
								return bs.Inventory.Inventory
							end
							if aR then
								local bt = aR:FindFirstChild("Inventory")
								if bt then
									return bt:FindFirstChild("Inventory") or bt
								end
							end
							return nil
						end
						function bq.getAllItemCounts()
							local bs = {}
							local bt = bq.getInventoryFolder()
							if not bt or type(bt.GetChildren) ~= "function" then
								return bs
							end
							for _, bu in _ip(bt:GetChildren()) do
								local bw = bu:FindFirstChild("Amount")
								local bx = 1
								if bw and bw.Value ~= nil then
									bx = _tn(bw.Value) or 1
								end
								bs[bu.Name] = (bs[bu.Name] or 0) + bx
							end
							return bs
						end
						function bq.getItemCount(bs)
							local bt = bq.getInventoryFolder()
							if not bt then
								return 0
							end
							local bu = 0
							for _, bw in _ip(bt:GetChildren()) do
								if bw.Name == bs then
									local bx = bw:FindFirstChild("Amount")
									bu += (bx and _tn(bx.Value)) or 1
								end
							end
							return bu
						end
						function bq.readStatValue(bs, bt)
							local bu = bq.getPlayerData()
							if bu then
								local bw = bu[bs]
								if _tf(bw) == "Instance" and bw.Value ~= nil then
									return bw.Value
								elseif type(bw) ~= "table" and bw ~= nil then
									return bw
								end
								for _, bx in _ip({ "Stats", "Powers", "PlayerInfo", "Profile", "Currencies" }) do
									local by = bu[bx]
									if type(by) == "table" and by[bs] ~= nil then
										local v = by[bs]
										if _tf(v) == "Instance" and v.Value ~= nil then
											return v.Value
										end
										return v
									elseif _tf(by) == "Instance" then
										local ch = by:FindFirstChild(bs)
										if ch and ch.Value ~= nil then
											return ch.Value
										end
									end
								end
							end
							if aR then
								local bw = aR:GetAttribute(bs)
								if bw ~= nil then
									return bw
								end
								local ls = aR:FindFirstChild("leaderstats")
								if ls then
									local bx = ls:FindFirstChild(bs)
									if bx and bx.Value ~= nil then
										return bx.Value
									end
								end
							end
							return bt
						end
						function bq.getLevel()
							return _tn(bq.readStatValue("Level", 1)) or 1
						end
						function bq.getRace()
							return _ts(bq.readStatValue("Race", "Human"))
						end
						function bq.getClan()
							return _ts(bq.readStatValue("Clan", "None"))
						end
						function bq.getWen()
							return _tn(bq.readStatValue("Wen", 0)) or 0
						end
						function bq.getSpins()
							local sp = _tn(bq.readStatValue("Spins", nil))
							if sp ~= nil then
								return sp
							end
							return _tn(bq.readStatValue("ClanSpins", 0)) or 0
						end
						function bq.getSkillPoints()
							return _tn(bq.readStatValue("SkillPoints", 0)) or 0
						end
						function bq.getDemonArt()
							local bs = bq.getPlayerData()
							if bs and bs.Powers then
								local da = bs.Powers.DemonArt
								if _tf(da) == "Instance" and da.Value ~= nil then
									return _ts(da.Value)
								elseif da ~= nil then
									return _ts(da)
								end
							end
							return _ts(bq.readStatValue("DemonArt", "None"))
						end
						function bq.getBreathing()
							local bs = bq.getPlayerData()
							if bs and bs.Powers then
								local br = bs.Powers.Breathing
								if _tf(br) == "Instance" and br.Value ~= nil then
									return _ts(br.Value)
								elseif br ~= nil then
									return _ts(br)
								end
							end
							return _ts(bq.readStatValue("Breathing", "None"))
						end
						function bq.isAlive()
							local bs = aY()
							if not bs or not bs.Parent then
								return _F
							end
							local bt = a0(bs)
							local bu = aZ(bs)
							return bt ~= nil and bt.Health > 0 and bu ~= nil and bu.Parent ~= nil
						end
						function bq.isInDungeon()
							local bs = workspace:FindFirstChild("Map")
							if bs and bs:FindFirstChild("Ouwigahara") then
								return _T
							end
							return workspace:FindFirstChild("OuwigaharaMap") ~= nil
						end
						function bq.isInMenu()
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if not pg then
								return _F
							end
							local bs = pg:FindFirstChild("MenuGui") or pg:FindFirstChild("MainMenu")
							return bs ~= nil and bs.Enabled == _T
						end
						function bq.isDay()
							local lt = game:GetService("Lighting")
							if lt then
								local ct = lt.ClockTime
								return ct >= 6 and ct < 18
							end
							return _T
						end
						function bq.streamAround(bs)
							if aR and type(aR.RequestStreamAroundAsync) == "function" and _tf(bs) == "Vector3" then
								_pc(function()
									aR:RequestStreamAroundAsync(bs)
								end)
							end
						end
						function bq.travelTo(bs, bt)
							local bu = aZ()
							if not bu or not bu.Parent then
								return _F
							end
							local bw
							if _tf(bs) == "CFrame" then
								bw = bs
							elseif _tf(bs) == "Vector3" then
								if _tf(bt) == "Vector3" then
									bw = _cf(bs, bt)
								else
									bw = _cf(bs)
								end
							elseif _tf(bs) == "Instance" and bs:IsA("BasePart") then
								bw = bs.CFrame * _cf(0, 2, 0)
							else
								return _F
							end
							bq.streamAround(bw.Position)
							local bx = (bu.Position - bw.Position).Magnitude
							if bx > 60 then
								local by = _mc(math.ceil(bx / 250), 2, 8)
								local bz = bu.Position
								for i = 1, by do
									if S.Unloaded or not a9.Active or not bq.isAlive() then
										return _F
									end
									local bA = i / by
									local bB = bz:Lerp(bw.Position, bA)
									bu.CFrame = _cf(bB)
									bu.AssemblyLinearVelocity = _V3.zero
									bu.AssemblyAngularVelocity = _V3.zero
									if i < by then
										_tkw(0.06)
									end
								end
							end
							bu.CFrame = bw
							bu.AssemblyLinearVelocity = _V3.zero
							bu.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bq.findPromptNear(bs, bt)
							local bu, bw = nil, bt or 14
							for _, bx in _ip(workspace:GetDescendants()) do
								if bx:IsA("ProximityPrompt") and bx.Enabled then
									local p = bx.Parent
									local by = nil
									if p then
										if p:IsA("BasePart") then
											by = p.Position
										elseif p:IsA("Attachment") then
											by = p.WorldPosition
										end
									end
									if by then
										local d = (by - bs).Magnitude
										if d < bw then
											bw = d
											bu = bx
										end
									end
								end
							end
							return bu
						end
						function bq.triggerPrompt(bs, bt)
							if _tf(bs) ~= "Instance" then
								return _F
							end
							local pp = bs:IsA("ProximityPrompt") and bs
								or bs:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not pp or not pp.Parent then
								return _F
							end
							local bu = _tn(pp.HoldDuration) or 0
							if bu > 0 and type(firesignal) == "function" then
								_pc(firesignal, pp.PromptButtonHoldBegan, aR)
								if bt then
									_tkw(bu + 0.25)
								end
							end
							if type(fireproximityprompt) == "function" then
								_pc(fireproximityprompt, pp)
							end
							if bu > 0 and type(firesignal) == "function" then
								_tkw(0.15)
								_pc(firesignal, pp.PromptButtonHoldEnded, aR)
							end
							return _T
						end
						function bq.findNPCModel(bs)
							local bt = _slw(_ts(bs or ""))
							for _, bu in _ip({ "StationaryNpcs", "NPCs", "Npcs", "Debree" }) do
								local bw = workspace:FindFirstChild(bu)
								if bw then
									for _, bx in _ip(bw:GetDescendants()) do
										if bx:IsA("Model") then
											local by = bx:GetAttribute("NpcName")
												or bx:GetAttribute("npcId")
												or bx:GetAttribute("kufla")
											if
												bx.Name == bs
												or (by and _ts(by) == bs)
												or _sfi(_slw(bx.Name), bt, 1, _T)
											then
												local bz = bx:FindFirstChild("HumanoidRootPart")
													or bx.PrimaryPart
													or bx:FindFirstChildWhichIsA("BasePart", _T)
												if bz then
													return bx, bz
												end
											end
										end
									end
								end
							end
							for _, bu in _ip(workspace:GetDescendants()) do
								if bu:IsA("Model") and (bu.Name == bs or _sfi(_slw(bu.Name), bt, 1, _T)) then
									local bw = bu:FindFirstChild("HumanoidRootPart")
									if bw then
										for _, ch in _ip(bw:GetChildren()) do
											if ch:IsA("ProximityPrompt") and ch.ActionText == "Chat" then
												return bu, bw, ch
											end
										end
										return bu, bw, bu:FindFirstChildWhichIsA("ProximityPrompt", _T)
									end
								end
							end
							return nil, nil, nil
						end
						function bq.interactNPC(bs, bt)
							local bu, bw, bx = bq.findNPCModel(bs)
							local by = nil
							if bw then
								by = bw.CFrame * _cf(0, 0, 4)
							elseif bt then
								by = bt * _cf(0, 0, 4)
							elseif aS[bs] then
								by = aS[bs] * _cf(0, 0, 4)
							end
							if not by then
								return _F
							end
							if not bq.travelTo(by) then
								return _F
							end
							_tkw(0.25)
							if not bx then
								local bz = bw and bw.Position or by.Position
								bx = bq.findPromptNear(bz, 15)
							end
							if bx then
								bq.triggerPrompt(bx, _T)
								_tkw(0.35)
								bq.sendSignal("NpcTalking", "Ended")
								return _T
							end
							return bu ~= nil
						end
						function bq.waitUntil(bs, bt)
							local bu = _mx(1, _mf((_tn(bt) or 8) * 2))
							for _ = 1, bu do
								if S.Unloaded or not a9.Active then
									return _F
								end
								local ok, bw = _pc(bs)
								if ok and bw then
									return _T
								end
								_tkw(0.5)
							end
							local ok, bw = _pc(bs)
							return ok and bw == _T
						end
						function bq.equipToolByPattern(bs)
							local bt = aY()
							local bu = a0(bt)
							if not bt or not bu or not aR then
								return nil
							end
							local bw = _slw(bs)
							for _, eq in _ip(bt:GetChildren()) do
								if eq:IsA("Tool") and _sfi(_slw(eq.Name), bw, 1, _T) then
									return eq
								end
							end
							local bp = aR:FindFirstChild("Backpack")
							if bp then
								for _, bx in _ip(bp:GetChildren()) do
									if bx:IsA("Tool") and _sfi(_slw(bx.Name), bw, 1, _T) then
										bu:EquipTool(bx)
										_tkw(0.12)
										return bx
									end
								end
							end
							return nil
						end
					end
					local bs = {}
					a9.Quests = bs
					do
						local bt = {
							{
								key = "Ill fell the Mother Bear(Lv 18)",
								level = 18,
								npc = "Kazu",
								mob = "Mother Bear",
								xp = 180,
								once = _F,
							},
							{ key = "Ill find the coins(Lv 21)", level = 21, npc = "Liv", mob = nil, xp = 140, once = _T },
							{ key = "I will clear out his guards(Lv 40)", level = 40, npc = "Krue", mob = "Bandit", xp = 420, once = _F },
							{
								key = "The Soryu Trial(Lv 62)",
								level = 62,
								npc = "Goki",
								mob = "Soryu Trainee Goki",
								xp = 700,
								once = _T,
								boss = _T,
							},
							{ key = "Ill find the forge(Lv 65)", level = 65, npc = "Togane", mob = nil, xp = 650, once = _T },
							{ key = "Treat Klien", level = 70, npc = "Wounded Slayer Tomoi", mob = nil, xp = 720, once = _F },
							{ key = "Ill thin them out(Lv 75)", level = 75, npc = "Noote", mob = "Demon", xp = 850, once = _F },
							{ key = "Get Shovel (Lv 100)", level = 100, npc = "Shiro", mob = "Bear", xp = 1050, once = _T },
							{
								key = "Ill fill the winter stores(Lv 105)",
								level = 105,
								npc = "Akio",
								mob = "Polar Bear",
								xp = 1200,
								once = _F,
							},
							{
								key = "Ill put out the blaze(Lv 115)",
								level = 115,
								npc = "Raze",
								mob = "Enru",
								xp = 1450,
								once = _F,
								boss = _T,
							},
							{
								key = "Ill put the fallen to rest(Lv 270)",
								level = 270,
								npc = "Kona",
								mob = "Gyorei",
								xp = 3200,
								once = _F,
								boss = _T,
							},
							{
								key = "Ill take down the wild beast(Lv 340)",
								level = 340,
								npc = "Rika",
								mob = "Gyutai",
								xp = 4500,
								once = _F,
								boss = _T,
							},
							{
								key = "Ill shatter the mirror(Lv 430)",
								level = 430,
								npc = "Lucy",
								mob = "Mirror Demon Disciple",
								xp = 6200,
								once = _F,
								boss = _T,
							},
						}
						local bu = {
							{
								id = "NotesDelivery",
								name = "Ill bring him the notes",
								giver = "Lamplighter Isamu",
								targetNpc = "Estate Worker Niko",
								requiredItem = nil,
							},
							{
								id = "RooyiPackage",
								name = "Deliver",
								giver = "Shady Individual Rooyi",
								targetNpc = "Kishru",
								requiredItem = nil,
							},
							{
								id = "KibaroOrder",
								name = "Deliver Supplies",
								giver = "Kibaro",
								targetNpc = "Hana",
								requiredItem = nil,
							},
							{
								id = "BalthazarErrand",
								name = "Deliver Parcel",
								giver = "Balthazar",
								targetNpc = "MoldySugar",
								requiredItem = nil,
							},
						}
						local bw = {
							["Ill fell the Mother Bear(Lv 18)"] = _T,
							["I will clear out his guards(Lv 40)"] = _T,
							["Ill thin them out(Lv 75)"] = _T,
							["Ill fill the winter stores(Lv 105)"] = _T,
							["Ill put out the blaze(Lv 115)"] = _T,
							["Ill put the fallen to rest(Lv 270)"] = _T,
							["Ill take down the wild beast(Lv 340)"] = _T,
							["Ill shatter the mirror(Lv 430)"] = _T,
						}
						function bs.getQuestsFolder()
							local bx = bq.getPlayerData()
							if bx and bx.Quests then
								return bx.Quests
							end
							return aR and aR:FindFirstChild("Quests")
						end
						function bs.getQuestString()
							local qf = bs.getQuestsFolder()
							if not qf then
								return nil
							end
							local qs = qf:FindFirstChild("QuestString")
							if qs and qs.Value ~= nil then
								return _ts(qs.Value)
							end
							return nil
						end
						function bs.getQuestState(bx)
							local by = bq.getQuestsModule()
							local bz = bq.getPlayerData()
							if type(by) == "table" and type(by.GetPlayerQuestState) == "function" and bz then
								local ok, st = _pc(by.GetPlayerQuestState, bz, bx)
								if ok then
									return st
								end
							end
							local qf = bs.getQuestsFolder()
							if qf then
								local bA = qf:FindFirstChild(bx)
								if bA then
									local bB = bA:FindFirstChild("State") or bA:FindFirstChild("Status")
									if bB and bB.Value ~= nil then
										return _ts(bB.Value)
									end
									return "Doing"
								end
							end
							return nil
						end
						function bs.canAddQuest(bx)
							local by = bq.getQuestsModule()
							local bz = bq.getPlayerData()
							if type(by) == "table" and type(by.CanAddQuest) == "function" and bz then
								local ok, bA, bB = _pc(by.CanAddQuest, bz, bx)
								if ok then
									return bA == _T, bB
								end
							end
							return _T, nil
						end
						function bs.checkRequirements(bx)
							if not bx then
								return _F, "Invalid quest"
							end
							local by = bq.getRace()
							if bx.race and by and not bx.race[by] then
								return _F, "This quest isn't for your race"
							end
							local bz = bq.getLevel()
							if (bx.level or 0) > 0 and bz > 0 and bz < bx.level then
								return _F, "Needs level " .. _ts(bx.level)
							end
							if bx.night and bq.isDay() then
								return _F, _ts(bx.npc) .. " only gives this quest at night"
							end
							return _T, nil
						end
						function bs.acceptQuest(bx, by)
							if by then
								bq.interactNPC(by, aS[by])
								_tkw(0.2)
							end
							local bz, bA = bs.canAddQuest(bx)
							if not bz then
								return _F, _ts(bA or "Cannot add quest")
							end
							bq.sendSignal("AddQuest", bx)
							_tkw(0.25)
							bq.sendSignal("NpcTalking", "Ended")
							return _T, nil
						end
						function bs.abandonCurrentQuest()
							local qf = bs.getQuestsFolder()
							if not qf then
								bq.notify("Quests", "Your quest data isn't loaded yet", 3)
								return _F
							end
							local bx = nil
							for _, by in _ip(qf:GetChildren()) do
								local bz = by.Name
								if bw[bz] or _ssb(bz, 1, 10) == "Eliminate " then
									bx = by
									break
								end
							end
							if not bx then
								for _, by in _ip(qf:GetChildren()) do
									if by.Name ~= "QuestString" then
										bx = by
										break
									end
								end
							end
							if bx then
								bq.sendSignal("RemoveQuest", bx.Name)
								bq.notify("Quests", "Abandoned " .. _ts(bx.Name), 3)
								return _T
							end
							bq.notify("Quests", "You don't have a quest that can be abandoned", 3)
							return _F
						end
						function bs.getBestQuestEntry()
							local bx = bq.getLevel()
							local by, bz = nil, -1
							for _, bA in _ip(bt) do
								if bx >= bA.level then
									local st = bs.getQuestState(bA.key)
									if not (bA.once and st == "Done") then
										local bB = bj.SmartStepCounts[bA.key] or 0
										local bC = (bj.SmartLastStepKey == bA.key) and 0.5 or 1.0
										local bD = bA.once and 1.25 or 1.0
										local bE = (bA.xp / (1 + bB * 0.35)) * bC * bD
										if bE > bz then
											bz = bE
											by = bA
										end
									end
								end
							end
							return by or bt[1]
						end
						function bs.farmQuestMob(bx)
							local by = aZ()
							if not by then
								return _F
							end
							local bz = bx and _slw(bx) or nil
							local bA, bB = nil, 2500
							for _, m in _ip(a6()) do
								local bC = aZ(m)
								if bC then
									local bD = (not bz) or _sfi(_slw(m.Name), bz, 1, _T) ~= nil
									if bD then
										local d = (by.Position - bC.Position).Magnitude
										if d < bB then
											bB = d
											bA = m
										end
									end
								end
							end
							if not bA then
								return _F
							end
							local bC = aZ(bA)
							if not bC then
								return _F
							end
							bq.travelTo(a7(bC))
							a4()
							if aX("LootDrops", _T) then
								a8()
							end
							return _T
						end
						function bs.runAutoQuestStep()
							if not bq.isAlive() or bq.isInDungeon() or bq.isInMenu() then
								return
							end
							if os.clock() < (bj.QuestCooldownUntil or 0) then
								local bx = _mx(1, math.ceil(bj.QuestCooldownUntil - os.clock()))
								bq.setLabel("QuestStatus", _sf("Quest cooldown, %ds", bx))
								return
							end
							local bx = bs.getBestQuestEntry()
							if not bx then
								return
							end
							local st = bs.getQuestState(bx.key)
							bj.ActiveQuestName = bx.key
							if st ~= "Doing" then
								bq.setLabel("QuestStatus", "Taking the quest from " .. _ts(bx.npc))
								local ok = bs.acceptQuest(bx.key, bx.npc)
								if ok then
									bj.SmartLastStepKey = bx.key
									bj.SmartStepCounts[bx.key] = (bj.SmartStepCounts[bx.key] or 0) + 1
								else
									bj.QuestCooldownUntil = os.clock() + 5
								end
								return
							end
							if bx.key == "Ill find the forge(Lv 65)" then
								bq.setLabel("QuestStatus", "At Blacksmith Togane -> Ouwigahara Portal")
								local by = _vn(-1606, 1011, 1143)
								bq.travelTo(_cf(by))
								local bz = workspace:FindFirstChild("Map")
								local bA = bz and bz:FindFirstChild("OuwigaharaPromptPad")
								if bA then
									local pp = bA:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if pp then
										bq.triggerPrompt(pp, _T)
									end
								end
								return
							end
							if bx.mob then
								bq.setLabel("QuestStatus", "Quest: farming " .. _ts(bx.mob))
								bs.farmQuestMob(bx.mob)
							else
								bq.setLabel("QuestStatus", "Completing quest: " .. _ts(bx.key))
								bq.interactNPC(bx.npc, aS[bx.npc])
								bq.sendSignal("QuestProgress", bx.key, bx.npc)
							end
						end
						function bs.findActiveWagon()
							for _, bx in _ip(workspace:GetDescendants()) do
								if bx:IsA("Model") then
									local by = _slw(bx.Name)
									if
										_sfi(by, "wagon", 1, _T)
										or _sfi(by, "cart", 1, _T)
										or _sfi(by, "escort", 1, _T)
									then
										local bz = bx.PrimaryPart or bx:FindFirstChildWhichIsA("BasePart", _T)
										if bz then
											return bx, bz
										end
									end
								end
							end
							return nil, nil
						end
						function bs.stepWagonQuest()
							if not aX("WagonQuestFarm", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local bx, by = bs.findActiveWagon()
							if not bx or not by then
								local _, bz = bq.findNPCModel("Wagon")
								if bz then
									bq.travelTo(bz.CFrame * _cf(0, 0, 4))
									local pp = bq.findPromptNear(bz.Position, 14)
									if pp then
										bq.triggerPrompt(pp, _T)
									end
								else
									bq.sendSignal("AddQuest", "Wagon Escort")
								end
								bq.setLabel("QuestStatus", "Wagon: searching for escort wagon")
								return
							end
							local bz = bx:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bz and bz.Enabled then
								bq.travelTo(by.CFrame * _cf(0, 3, 4))
								bq.triggerPrompt(bz, _F)
							end
							local bA, bB = nil, 160
							for _, m in _ip(a6()) do
								local r = aZ(m)
								if r then
									local d = (by.Position - r.Position).Magnitude
									if d < bB then
										bB = d
										bA = m
									end
								end
							end
							if bA then
								local bC = aZ(bA)
								if bC then
									bq.travelTo(a7(bC))
									a4()
									bq.setLabel("QuestStatus", "Wagon: defending vs " .. _ts(bA.Name))
								end
							else
								bq.travelTo(by.CFrame * _cf(0, 5, 0))
								bq.setLabel("QuestStatus", "Wagon: escorting (" .. _ts(bj.WagonClearedCount) .. ")")
							end
						end
						function bs.stepFinalSelection()
							if not aX("AutoFinalSelection", _F) or not bq.isAlive() then
								return
							end
							local bx = _F
							local by = workspace:FindFirstChild("Map")
							if
								by and (
									by:FindFirstChild("Final Selection Plains") or by:FindFirstChild("FinalSelection")
								)
							then
								bx = _T
							elseif game.PlaceId == 17047024836 then
								bx = _T
							end
							if not bx then
								bq.setLabel("QuestStatus", "Heading to Final Selection")
								bq.progressHook(
									"progress",
									"Heading to Final Selection",
									{ "Looking for Final Selection guide" },
									"info"
								)
								local bz, bA = bq.findNPCModel("Final Selection")
								if bz and bA then
									bq.travelTo(bA.CFrame * _cf(0, 0, 4))
									local pp = bq.findPromptNear(bA.Position, 14)
									if pp then
										bq.triggerPrompt(pp, _T)
									end
								else
									bq.sendSignal("AddQuest", "Final Selection")
								end
								return
							end
							bq.progressHook(
								"progress",
								"In Final Selection",
								{ "Auto Final Selection is running" },
								"info"
							)
							local bz = nil
							local bA = 3000
							local bB = aZ()
							if not bB then
								return
							end
							for _, m in _ip(a6()) do
								local r = aZ(m)
								if r then
									local d = (bB.Position - r.Position).Magnitude
									local bC = _sfi(m.Name, "Hand Demon", 1, _T) or _sfi(m.Name, "Demon Mokuro", 1, _T)
									if bC then
										bz = m
										break
									elseif d < bA then
										bA = d
										bz = m
									end
								end
							end
							if bz then
								local bC = aZ(bz)
								if bC then
									bq.travelTo(a7(bC))
									a4()
									a8()
									bq.setLabel("QuestStatus", "Final Selection: fighting " .. _ts(bz.Name))
								end
							else
								bq.setLabel("QuestStatus", "Final Selection: scanning for demons")
							end
						end
						function bs.stepDeliveryQuests()
							if not aX("AutoDeliveryQuests", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							for _, dq in _ip(bu) do
								if not aX("AutoDeliveryQuests", _F) or S.Unloaded then
									return
								end
								local st = bs.getQuestState(dq.name)
								if st ~= "Done" then
									if st ~= "Doing" then
										bq.setLabel("QuestStatus", "Delivery: taking from " .. _ts(dq.giver))
										bs.acceptQuest(dq.name, dq.giver)
									end
									if dq.requiredItem and bq.getItemCount(dq.requiredItem) < 1 then
										bq.setLabel("QuestStatus", "Delivery: gathering " .. _ts(dq.requiredItem))
										bs.gatherItemByName(dq.requiredItem)
									end
									for _ = 1, 3 do
										if not aX("AutoDeliveryQuests", _F) or S.Unloaded then
											return
										end
										if bq.interactNPC(dq.targetNpc, aS[dq.targetNpc]) then
											bq.sendSignal("QuestProgress", dq.id, dq.targetNpc)
										end
										if
											bq.waitUntil(function()
												return bs.getQuestState(dq.name) == "Done"
											end, 4)
										then
											bj.DeliveryDoneCount += 1
											bq.setLabel(
												"QuestStatus",
												"Delivery complete (" .. _ts(bj.DeliveryDoneCount) .. ")"
											)
											break
										end
									end
									return
								end
							end
							bq.setLabel("QuestStatus", "Delivery: all tracked deliveries checked")
						end
						function bs.stepCrowQuests()
							if not aX("CrowQuestFarm", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local bx = bs.getQuestString() or ""
							if bx == "" or not _sfi(bx, "Eliminate", 1, _T) then
								local by, bz = bq.findNPCModel("Crow")
								if by and bz then
									bq.travelTo(bz.CFrame * _cf(0, 0, 4))
									local pp = bq.findPromptNear(bz.Position, 12)
									if pp then
										bq.triggerPrompt(pp, _T)
									end
								end
								bq.sendSignal("AddQuest", "CrowQuest")
								bq.setLabel("QuestStatus", "Crow: picking up crow mission")
								return
							end
							local by = _smt(bx, "Eliminate%s+(.+)") or nil
							bq.setLabel("QuestStatus", "Crow: " .. _ts(bx))
							bs.farmQuestMob(by)
						end
						function bs.stepInfirmaryAndShovel()
							if aX("AutoInfirmaryQuest", _F) and bq.isAlive() then
								local bx = bq.getLevel()
								if bx >= 70 then
									bq.setLabel("QuestStatus", "Infirmary: treating Klien / Tomoi")
									bq.interactNPC("Wounded Slayer Tomoi", aS.Tomoi)
									bq.sendSignal("AddQuest", "Treat Klien")
									bq.sendSignal("QuestProgress", "Treat Klien", "Wounded Slayer Tomoi")
								else
									bq.setLabel("QuestStatus", "Infirmary requires Lv 70")
								end
							end
							if aX("AutoShovelQuest", _F) and bq.isAlive() then
								local bx = bq.getItemCount("Bear Meat") + bq.getItemCount("Cooked Bear Meat")
								local by = bq.getItemCount("Demon Horns")
								if bx < 9 then
									bq.setLabel("QuestStatus", _sf("Shovel: bear meat %d/9", bx))
									bs.farmQuestMob("Bear")
								elseif by < 5 then
									bq.setLabel("QuestStatus", _sf("Shovel: farming Demon Horns %d/5", by))
									bs.farmQuestMob("Demon")
								else
									bq.setLabel("QuestStatus", "Shovel: turning in to Shiro")
									bq.interactNPC("Shiro", aS.Shiro)
									bq.sendSignal("QuestProgress", "Get Shovel (Lv 100)", "Shiro")
								end
							end
						end
						function bs.findMuzanLair()
							local bx = workspace:FindFirstChild("Debree")
							local by = bx and bx:FindFirstChild("MuzanLairModel")
							if by and by:FindFirstChild("MuzanIsHere123") then
								return by
							end
							return nil
						end
						function bs.stepMuzanQuest()
							if not aX("MuzanQuestFarm", _F) and not aX("MuzanHunt", _F) then
								return
							end
							if not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local bx, by = bq.findNPCModel("Muzan")
							local bz = bs.findMuzanLair()
							if by then
								bq.travelTo(by.CFrame * _cf(0, 0, 5))
							elseif bz then
								local bA = bz:FindFirstChild("HumanoidRootPart")
									or bz:FindFirstChildWhichIsA("BasePart", _T)
								if bA then
									bq.travelTo(bA.CFrame * _cf(0, 0, 3))
								end
							end
							if aX("MuzanQuestFarm", _F) then
								local st = bs.getQuestState("Muzan Quest")
								if st ~= "Doing" then
									bq.setLabel("QuestStatus", "Muzan: taking Muzan's quest")
									if aX("MuzanGiveBell", _T) and bq.getItemCount("Biwa Bell") > 0 then
										bq.sendSignal("MuzanGiveBell")
									end
									bq.sendSignal("AddQuest", "Muzan Quest")
									return
								end
								if bq.getItemCount("Spider Lily") < 3 then
									bq.setLabel("QuestStatus", "Muzan: gathering Spider Lilies")
									bs.stepSpiderLilyFarm(_T)
								else
									bq.setLabel("QuestStatus", "Muzan: delivering Dr. Higoshima")
									bq.sendSignal("QuestProgress", "Muzan Quest", "Deliver Dr. Higoshima")
								end
							elseif aX("MuzanHunt", _F) and not by and not bz then
								bq.setLabel("QuestStatus", "Muzan: not in this server")
							end
						end
						function bs.getSpiderLilies()
							local bx = {}
							local by = workspace:FindFirstChild("Debree")
							if by then
								for _, bz in _ip(by:GetChildren()) do
									if bz.Name == "Spider Lily" and bz:IsA("Model") then
										_tin(bx, bz)
									end
								end
							end
							if #bx == 0 then
								for _, bz in _ip(workspace:GetDescendants()) do
									if
										(bz:IsA("Model") or bz:IsA("BasePart")) and _sfi(_slw(bz.Name), "lily", 1, _T)
									then
										_tin(bx, bz)
									end
								end
							end
							return bx
						end
						function bs.gatherItemByName(bx)
							local by = _slw(bx)
							for _, bz in _ip(workspace:GetDescendants()) do
								if (bz:IsA("Model") or bz:IsA("BasePart")) and _sfi(_slw(bz.Name), by, 1, _T) then
									local bA = bz:IsA("BasePart") and bz or bz:FindFirstChildWhichIsA("BasePart", _T)
									local pp = bz:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bA and pp and pp.Enabled then
										bq.travelTo(bA.CFrame * _cf(0, 2, 0))
										_tkw(0.2)
										bq.triggerPrompt(pp, _T)
										return _T
									end
								end
							end
							return _F
						end
						function bs.stepSpiderLilyFarm(bx)
							if not bx and not aX("SpiderLilyFarm", _F) then
								return
							end
							if not bq.isAlive() then
								return
							end
							local by = bs.getSpiderLilies()
							if #by == 0 then
								bq.setLabel("GatherStatus", "Spider Lily: none spawned right now")
								return
							end
							for _, bz in _ip(by) do
								if not bx and not aX("SpiderLilyFarm", _F) then
									break
								end
								local bA = bz:IsA("BasePart") and bz or bz:FindFirstChildWhichIsA("BasePart", _T)
								local pp = bz:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bA then
									bq.travelTo(bA.CFrame * _cf(0, 2, 0))
									_tkw(0.15)
									if pp and pp.Enabled then
										bq.triggerPrompt(pp, _T)
										bj.SpiderLilyCount += 1
									end
									bq.setLabel("GatherStatus", "Spider Lily collected: " .. _ts(bj.SpiderLilyCount))
									break
								end
							end
						end
						function bs.stepOreAndLotus()
							if not bq.isAlive() then
								return
							end
							if aX("AutoOreFarm", _F) then
								local bx = _F
								for _, by in _ip(workspace:GetDescendants()) do
									if by:IsA("Model") or by:IsA("BasePart") then
										local bz = _slw(by.Name)
										if
											_sfi(bz, "ore", 1, _T)
											or _sfi(bz, "mineral", 1, _T)
											or _sfi(bz, "ingot", 1, _T)
										then
											local bA = by:IsA("BasePart") and by
												or by:FindFirstChildWhichIsA("BasePart", _T)
											local pp = by:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if bA then
												bx = _T
												bq.travelTo(bA.CFrame * _cf(0, 2, 0))
												_tkw(0.15)
												if pp and pp.Enabled then
													bq.triggerPrompt(pp, _T)
												else
													a4()
												end
												bj.OreCount = bq.getItemCount("Mythic Refinement Ore")
												bq.setLabel(
													"GatherStatus",
													"Ore Farm: Mythic Ore x" .. _ts(bj.OreCount)
												)
												break
											end
										end
									end
								end
								if not bx then
									bq.setLabel("GatherStatus", "Ore Farm: scanning for ore veins")
								end
							end
							if aX("AutoLotusFarm", _F) then
								local bx = _F
								for _, by in _ip(workspace:GetDescendants()) do
									if by:IsA("Model") or by:IsA("BasePart") then
										local bz = _slw(by.Name)
										if
											_sfi(bz, "lotus", 1, _T)
											or _sfi(bz, "herb", 1, _T)
											or _sfi(bz, "flower", 1, _T)
										then
											local bA = by:IsA("BasePart") and by
												or by:FindFirstChildWhichIsA("BasePart", _T)
											local pp = by:FindFirstChildWhichIsA("ProximityPrompt", _T)
											if bA and pp and pp.Enabled then
												bx = _T
												bq.travelTo(bA.CFrame * _cf(0, 2, 0))
												_tkw(0.15)
												bq.triggerPrompt(pp, _T)
												bj.LotusCount += 1
												bq.setLabel("GatherStatus", "Lotus collected: " .. _ts(bj.LotusCount))
												break
											end
										end
									end
								end
								if not bx then
									bq.setLabel("GatherStatus", "Lotus Farm: scanning for lotus spawns")
								end
							end
						end
						function bs.stepSchematicsAndChests()
							if not bq.isAlive() then
								return
							end
							if aX("AutoSchematics", _F) then
								local bx = 0
								for _, by in _ip(bf) do
									if bq.getItemCount(by) > 0 then
										bx += 1
									end
								end
								bq.setLabel("GatherStatus", _sf("Schematics: %d/%d owned", bx, #bf))
								if bq.getItemCount("Firstlight War Fans Schematic") == 0 then
									bq.sendSignal("WagasaGiveSchematic")
								end
								if bq.getItemCount("Nightfall Gauntlet Schematic") == 0 then
									bq.sendSignal("GauntletGiveSchematic")
								end
							end
							if aX("RaidChests", _F) or aX("AutoSchematics", _F) then
								local bx = _ts(aX("RaidChestTiers", "All Tiers"))
								for _, by in _ip(workspace:GetDescendants()) do
									if by:IsA("ProximityPrompt") and by.Enabled and by.Parent then
										local bz = by.Parent.Name
										local bA = _slw(bz)
										local bB = _sfi(bA, "sealed chest", 1, _T)
											or _sfi(bA, "chest mound", 1, _T)
											or _sfi(bA, "chest", 1, _T)
										if bB then
											local bC = (bx == "All Tiers") or _sfi(bz, bx, 1, _T) ~= nil
											if bC then
												local bD = by.Parent:IsA("BasePart") and by.Parent
													or by.Parent:FindFirstChildWhichIsA("BasePart", _T)
												if bD then
													bq.travelTo(bD.CFrame * _cf(0, 2, 0))
													_tkw(0.15)
													bq.triggerPrompt(by, _T)
													bq.setLabel("GatherStatus", "Looted " .. _ts(bz))
													break
												end
											end
										end
									end
								end
							end
						end
						function bs.step()
							if aX("AutoQuest", _F) then
								bs.runAutoQuestStep()
							end
							if aX("WagonQuestFarm", _F) then
								bs.stepWagonQuest()
							end
							if aX("AutoFinalSelection", _F) then
								bs.stepFinalSelection()
							end
							if aX("AutoDeliveryQuests", _F) then
								bs.stepDeliveryQuests()
							end
							if aX("CrowQuestFarm", _F) then
								bs.stepCrowQuests()
							end
							if aX("AutoInfirmaryQuest", _F) or aX("AutoShovelQuest", _F) then
								bs.stepInfirmaryAndShovel()
							end
							if aX("MuzanQuestFarm", _F) or aX("MuzanHunt", _F) then
								bs.stepMuzanQuest()
							end
						end
						function bs.stepGathering()
							if aX("SpiderLilyFarm", _F) then
								bs.stepSpiderLilyFarm(_F)
							end
							if aX("AutoOreFarm", _F) or aX("AutoLotusFarm", _F) then
								bs.stepOreAndLotus()
							end
							if aX("AutoSchematics", _F) or aX("RaidChests", _F) then
								bs.stepSchematicsAndChests()
							end
						end
					end
					local bt = {}
					a9.Training = bt
					do
						local bu = { "MeditationMat2", "MeditationMat3", "MeditationMat4", "Meditation" }
						local bw = { "PushupMat1", "PushupMat2", "PushupMat3", "Pushups" }
						local bx = { "Small Gourd", "Medium Gourd", "Large Gourd" }
						function bt.ensureGourdMinigameHook()
							if bj.GourdMinigameHooked then
								return _T
							end
							local by = bq.getCAM()
							local bz = by and by:FindFirstChild("Client")
							local bA = bz and bz:FindFirstChild("Components")
							local bB = bA and bA:FindFirstChild("NonePackagedMisc")
							local bC = bB and bB:FindFirstChild("Minigames")
							local bD = bC and bC:FindFirstChild("qRAxVVCFC")
							if bD and bD:IsA("ModuleScript") and type(hookfunction) == "function" then
								local ok, bE = _pc(require, bD)
								if ok and type(bE) == "function" then
									_pc(hookfunction, bE, function(...)
										if aX("AutoGourd", _F) then
											return _T
										end
										return bE(...)
									end)
									bj.GourdMinigameHooked = _T
									return _T
								end
							end
							return _F
						end
						function bt.buyGourd(by)
							local bz = _ts(by or aX("GourdBuyPick", "Small Gourd"))
							local bA = _tn(aX("GourdKeepWen", 0)) or 0
							if bq.getWen() <= bA then
								bq.setLabel("TrainingStatus", "Gourd: keeping Wen above " .. _ts(bA))
								return _F
							end
							bq.interactNPC("Gourd", aS.Kazu)
							local ok = bq.sendSignal("PurchaseFromShop", bz, 1)
							_tkw(1.0)
							bq.sendSignal("NpcTalking", "Ended")
							if not ok then
								bq.setLabel("TrainingStatus", "Couldn't buy from the gourd stand")
								return _F
							end
							bq.setLabel("TrainingStatus", "Bought " .. bz)
							return _T
						end
						function bt.stepGourd()
							if not aX("AutoGourd", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							bt.ensureGourdMinigameHook()
							local by = bq.equipToolByPattern("gourd")
							if not by then
								for _, bz in _ip(bx) do
									if bq.getItemCount(bz) > 0 then
										bq.sendSignal("EquipItem", bz)
										_tkw(0.2)
										by = bq.equipToolByPattern("gourd")
										if by then
											break
										end
									end
								end
							end
							if not by then
								if aX("AutoBuyGourd", _F) then
									bq.setLabel("TrainingStatus", "Gourd: out of gourds, buying more")
									bt.buyGourd(aX("GourdBuyPick", "Small Gourd"))
								else
									bq.setLabel("TrainingStatus", "You're out of gourds")
								end
								return
							end
							bj.TrainingActive = _T
							_pc(function()
								by:Activate()
							end)
							a4()
							_tkw(0.35)
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if pg then
								for _, bz in _ip(pg:GetDescendants()) do
									if bz:IsA("TextButton") and bz.Visible then
										local bA = _slw(bz.Text or bz.Name)
										if _sfi(bA, "blow", 1, _T) or _sfi(bA, "breath", 1, _T) then
											if type(firesignal) == "function" then
												_pc(firesignal, bz.MouseButton1Click)
											end
										end
									end
								end
							end
							bj.GourdUsedSession += 1
							bq.setLabel("TrainingStatus", _sf("Used %d gourd(s)", bj.GourdUsedSession))
						end
						function bt.findTrainingStation(by)
							local bz = workspace:FindFirstChild("Training")
							if bz then
								for _, bA in _ip(by) do
									local bB = bz:FindFirstChild(bA, _T)
									if bB then
										local bC = bB:IsA("BasePart") and bB
											or bB:FindFirstChildWhichIsA("BasePart", _T)
										local pp = bB:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if bC then
											return bB, bC, pp
										end
									end
								end
							end
							local bA = workspace:FindFirstChild("Map")
							if bA then
								for _, bB in _ip(by) do
									local bC = bA:FindFirstChild(bB, _T)
									if bC then
										local bD = bC:IsA("BasePart") and bC
											or bC:FindFirstChildWhichIsA("BasePart", _T)
										local pp = bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if bD then
											return bC, bD, pp
										end
									end
								end
							end
							return nil, nil, nil
						end
						function bt.stepBoulderPush()
							if not aX("AutoBoulder", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local by = workspace:FindFirstChild("Training")
							local bp = by and by:FindFirstChild("Boulder Push")
							local bz = bp and bp:FindFirstChild("Boulder")
							if not bz then
								bq.setLabel("TrainingStatus", "Boulder Push: station not found")
								return
							end
							local bA = bz:IsA("BasePart") and bz or bz:FindFirstChildWhichIsA("BasePart", _T)
							local pp = bz:FindFirstChildOfClass("ProximityPrompt")
								or bz:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if bA then
								bq.travelTo(bA.CFrame * _cf(0, 0, 4))
								_tkw(0.25)
							end
							if pp and pp.Enabled then
								bj.TrainingActive = _T
								bq.triggerPrompt(pp, _T)
								bq.setLabel("TrainingStatus", "Boulder Push: pushing boulder")
							end
							local bB = bp:FindFirstChild("End")
								or bp:FindFirstChild("Finish")
								or bp:FindFirstChild("Goal")
							if bB then
								local bC = bB:IsA("BasePart") and bB or bB:FindFirstChildWhichIsA("BasePart", _T)
								if bC then
									_tkw(0.5)
									bq.travelTo(bC.CFrame * _cf(0, 2, 0))
								end
							end
						end
						function bt.stepBoulderSplit()
							if not aX("AutoBoulderSplit", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local _, by, pp =
								bt.findTrainingStation({ "Boulder Split", "Split Boulder", "BoulderSplit" })
							if not by then
								bq.setLabel("TrainingStatus", "Boulder Split: station not found")
								return
							end
							bj.TrainingActive = _T
							bq.travelTo(by.CFrame * _cf(0, 0, 5))
							_tkw(0.2)
							if pp and pp.Enabled then
								bq.triggerPrompt(pp, _T)
							end
							bq.equipToolByPattern("sword")
							a4()
							a5(Enum.KeyCode.E, 0.05)
							bq.setLabel("TrainingStatus", "Boulder Split: slashing boulder")
						end
						function bt.stepMeditation()
							if not aX("AutoMeditate", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local _, by, pp = bt.findTrainingStation(bu)
							if not by then
								bq.setLabel("TrainingStatus", "Meditation: mat not found")
								return
							end
							bj.TrainingActive = _T
							local bz = aZ()
							if bz and (bz.Position - by.Position).Magnitude > 10 then
								bq.travelTo(by.CFrame * _cf(0, 2, 0))
								_tkw(0.2)
							end
							if pp and pp.Enabled then
								bq.triggerPrompt(pp, _T)
							end
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if pg then
								for _, bA in _ip(pg:GetDescendants()) do
									if bA:IsA("TextLabel") and bA.Visible then
										local bB = _smt(bA.Text or "", "^%s*([A-Za-z])%s*$")
										if bB then
											local bC = string.upper(bB)
											local kc = Enum.KeyCode[bC]
											if kc then
												a5(kc, 0.06)
											end
										end
									elseif bA:IsA("TextButton") and bA.Visible then
										local bB = _slw(bA.Text or bA.Name)
										if _sfi(bB, "focus", 1, _T) or _sfi(bB, "breathe", 1, _T) then
											if type(firesignal) == "function" then
												_pc(firesignal, bA.MouseButton1Click)
											end
										end
									end
								end
							end
							bq.setLabel("TrainingStatus", "Meditation: maintaining focus")
						end
						function bt.stepPushups()
							if not aX("AutoPushups", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local _, by, pp = bt.findTrainingStation(bw)
							if by then
								local bz = aZ()
								if bz and (bz.Position - by.Position).Magnitude > 10 then
									bq.travelTo(by.CFrame * _cf(0, 2, 0))
									_tkw(0.2)
								end
								if pp and pp.Enabled then
									bq.triggerPrompt(pp, _T)
								end
							end
							bj.TrainingActive = _T
							a5(Enum.KeyCode.Space, 0.05)
							bq.setLabel("TrainingStatus", "Pushups: training strength")
						end
						function bt.stepCupGame()
							if not aX("AutoCupGame", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							if bq.onCooldown("cup_game") then
								return
							end
							bq.setCooldown("cup_game", 3.0)
							local _, by, pp = bq.findNPCModel("Cup")
							if not by then
								_, by, pp = bq.findNPCModel("Kanao")
							end
							if by then
								bq.travelTo(by.CFrame * _cf(0, 0, 4))
								_tkw(0.2)
								if pp and pp.Enabled then
									bq.triggerPrompt(pp, _T)
								end
							end
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if pg then
								for _, bz in _ip(pg:GetDescendants()) do
									if bz:IsA("TextButton") and bz.Visible then
										local bA = _slw(bz.Text or bz.Name)
										if
											_sfi(bA, "cup", 1, _T)
											or _sfi(bA, "splash", 1, _T)
											or _sfi(bA, "pick", 1, _T)
										then
											if type(firesignal) == "function" then
												_pc(firesignal, bz.MouseButton1Click)
											end
										end
									end
								end
							end
							bq.setLabel("TrainingStatus", "Cup Game: playing round")
						end
						function bt.stepAimTraining()
							if not aX("AutoAimTraining", _F) or not bq.isAlive() then
								return
							end
							local by = workspace:FindFirstChild("Map")
							local bz = by and (by:FindFirstChild("Minigame Map") or by:FindFirstChild("Aim Training"))
							local _, bA, pp = bt.findTrainingStation({ "Aim Training", "AimTraining", "Target" })
							if bA then
								local bB = aZ()
								if bB and (bB.Position - bA.Position).Magnitude > 25 then
									bq.travelTo(bA.CFrame * _cf(0, 2, 4))
								end
								if pp and pp.Enabled then
									bq.triggerPrompt(pp, _T)
								end
							end
							local bB = bz or workspace
							for _, bC in _ip(bB:GetDescendants()) do
								if
									bC:IsA("BasePart")
									and (_sfi(_slw(bC.Name), "target", 1, _T) or _sfi(_slw(bC.Name), "dummy", 1, _T))
								then
									local bD = aZ()
									if bD then
										bq.travelTo(bC.CFrame * _cf(0, 0, 5), bC.Position)
										a4()
										bq.setLabel("TrainingStatus", "Aim Training: hitting targets")
										return
									end
								end
							end
							bq.setLabel("TrainingStatus", "Aim Training: waiting for targets")
						end
						function bt.stepHorseTaming()
							if not aX("AutoHorse", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local by, bz = nil, nil
							for _, bA in _ip(workspace:GetDescendants()) do
								if
									bA:IsA("Model")
									and _sfi(_slw(bA.Name), "horse", 1, _T)
									and not aJ:GetPlayerFromCharacter(bA)
								then
									local pp = bA:FindFirstChildWhichIsA("ProximityPrompt", _T)
									local bB = bA.PrimaryPart or bA:FindFirstChildWhichIsA("BasePart", _T)
									if bB and pp and pp.Enabled then
										by = bA
										bz = bB
										break
									end
								end
							end
							if by and bz then
								bq.travelTo(bz.CFrame * _cf(0, 2, 3))
								_tkw(0.2)
								local pp = by:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if pp then
									bq.triggerPrompt(pp, _T)
								end
								a5(Enum.KeyCode.Space, 0.05)
								bq.setLabel("TrainingStatus", "Horse: taming " .. _ts(by.Name))
								if aX("HorseTameAutoBuy", _F) then
									bq.sendSignal("PurchaseFromShop", "Horse", 1)
								end
							else
								bq.setLabel("TrainingStatus", "Horse: scanning for wild horses")
							end
						end
						function bt.stopTraining()
							if bj.TrainingActive then
								bj.TrainingActive = _F
								a2("training_signaler", "Stop", _T)
							end
						end
						function bt.step()
							if aX("AutoGourd", _F) then
								bt.stepGourd()
							end
							if aX("AutoBoulder", _F) then
								bt.stepBoulderPush()
							end
							if aX("AutoBoulderSplit", _F) then
								bt.stepBoulderSplit()
							end
							if aX("AutoMeditate", _F) then
								bt.stepMeditation()
							end
							if aX("AutoPushups", _F) then
								bt.stepPushups()
							end
							if aX("AutoCupGame", _F) then
								bt.stepCupGame()
							end
							if aX("AutoAimTraining", _F) then
								bt.stepAimTraining()
							end
							if aX("AutoHorse", _F) then
								bt.stepHorseTaming()
							end
						end
					end
					local bu = {}
					a9.Clans = bu
					do
						function bu.isDesiredClan(bw)
							local bx = _ts(aX("DesiredClan", "Kamado"))
							if bw == bx then
								return _T
							end
							local by = aX("DesiredClans", nil)
							if type(by) == "table" then
								if by[bw] == _T then
									return _T
								end
								for k, v in _pr(by) do
									if
										(type(k) == "string" and v == _T and k == bw) or (
											type(v) == "string" and v == bw
										)
									then
										return _T
									end
								end
							end
							return _F
						end
						function bu.spinOnce()
							local bw = bq.getSpins()
							local bx = bq.getClan()
							if bu.isDesiredClan(bx) then
								bq.setLabel("ClanStatus", _sf("Clan: %s (Target hit!) | Spins: %d", bx, bw))
								return _F, "Target clan already equipped"
							end
							local ok, by = bq.invokeSignal("ClanSpin")
							if not ok then
								ok, by = a3("ClanSpin")
							end
							a2("ClanSpinComplete")
							bq.sendSignal("ClanSpinComplete")
							bj.SpinCountSession += 1
							_tkw(0.25)
							local bz = bq.getClan()
							bj.LastRolledClan = bz
							local bA = bq.getSpins()
							bq.setLabel("ClanStatus", _sf("Clan: %s | Spins: %d", bz, bA))
							if bu.isDesiredClan(bz) then
								bq.notify("Clan Spinner", "Rolled desired clan: " .. _ts(bz), 5)
								bq.progressHook(
									"progression",
									"Rolled " .. _ts(bz),
									{ "Clan Spinner hit target" },
									"good"
								)
							end
							return ok, by
						end
						function bu.step()
							local bw = bq.getClan()
							local bx = bq.getSpins()
							bq.setLabel("ClanStatus", _sf("Clan: %s | Spins: %d", bw, bx))
							if not aX("AutoSpin", _F) then
								return
							end
							if bu.isDesiredClan(bw) then
								aH.AutoSpin = _F
								if
									aE
									and aE.Options
									and aE.Options.AutoSpin
									and type(aE.Options.AutoSpin.SetValue) == "function"
								then
									_pc(aE.Options.AutoSpin.SetValue, aE.Options.AutoSpin, _F)
								end
								bq.notify("Clan Spinner", "Stopped on desired clan: " .. _ts(bw), 5)
								return
							end
							if bx <= 0 and bj.SpinCountSession > 0 then
								bq.setLabel("ClanStatus", _sf("Clan: %s | No spins left", bw))
								return
							end
							bu.spinOnce()
						end
					end
					local bw = {}
					a9.Progression = bw
					do
						local bx = {
							Water = {
								quest = "Ill learn Water Breathing(Lv 25)",
								trainer = "Water Trainer Urokodaki",
								level = 25,
							},
							Flame = { quest = "Ill learn Flame Breathing(Lv 25)", trainer = "Flame Trainer Rengu", level = 25 },
							Thunder = { quest = "Ill learn Thunder Breathing(Lv 25)", trainer = "Thunder Trainee", level = 25 },
							Wind = { quest = "Ill learn Wind Breathing(Lv 25)", trainer = "Wind Trainee", level = 25 },
							Mist = { quest = "Ill learn Mist Breathing(Lv 25)", trainer = "Tokito", level = 25 },
							Insect = { quest = "Ill learn Insect Breathing(Lv 25)", trainer = "Kocho", level = 25 },
							Sound = { quest = "Ill learn Sound Breathing(Lv 25)", trainer = "Uzui", level = 25 },
							Beast = { quest = "Ill learn Beast Breathing(Lv 25)", trainer = "Hashibira", level = 25 },
							Flower = { quest = "Ill learn Flower Breathing(Lv 25)", trainer = "Kanroji", level = 25 },
							Serpent = { quest = "Ill learn Serpent Breathing(Lv 25)", trainer = "Iguro", level = 25 },
							Love = { quest = "Ill learn Love Breathing(Lv 25)", trainer = "Kanroji", level = 25 },
							Stone = { quest = "Ill learn Stone Breathing(Lv 25)", trainer = "Himejima", level = 25 },
							Sun = { quest = "Ill learn Sun Breathing(Lv 25)", trainer = "Kamado", level = 50 },
							Moon = { quest = "Ill learn Moon Breathing(Lv 25)", trainer = "Kokushibo", level = 50 },
						}
						function bw.isItemAllowedForRace(by)
							local bz = bq.getCollectibles()
							if type(bz) ~= "table" then
								return _T
							end
							local bA = bz[by]
							local bB = type(bA) == "table" and bA.CwsovTcwsotckchru
							if type(bB) == "table" and type(bB.Race) == "table" then
								local bC = bq.getRace()
								return bB.Race[bC] == _T
							end
							return _T
						end
						function bw.stepBreathing()
							if not aX("AutoBreathing", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local by = _ts(aX("BreathingPick", "Water"))
							local bz = bx[by]
							if not bz then
								bq.setLabel("ProgStatus", "Breathing: no quest for " .. by)
								return
							end
							local bA = bq.getRace()
							if _sfi(_slw(bA), "demon", 1, _T) then
								bq.setLabel("ProgStatus", "Breathing: demons cannot learn breathing")
								return
							end
							local bB = bq.getLevel()
							if bB < bz.level then
								bq.setLabel(
									"ProgStatus",
									_sf("Breathing: %s requires Lv %d (now %d)", by, bz.level, bB)
								)
								return
							end
							local st = bs.getQuestState(bz.quest)
							if st == "Done" or _slw(bq.getBreathing()) == _slw(by) then
								bq.setLabel("ProgStatus", "Breathing: already learned " .. by)
								return
							end
							if st ~= "Doing" then
								bq.setLabel("ProgStatus", _sf("Level %d: learning %s Breathing", bB, by))
								local ok, bC = bs.acceptQuest(bz.quest, bz.trainer)
								if not ok then
									bq.setLabel(
										"ProgStatus",
										"Breathing: " .. _ts(bC or "couldn't take trainer's quest")
									)
								end
								return
							end
							bq.setLabel("ProgStatus", _sf("Breathing: training %s", by))
							bq.interactNPC(bz.trainer, aS[bz.trainer])
							bs.farmQuestMob(nil)
						end
						function bw.stepBecomeDemon()
							if not aX("AutoBecomeDemon", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local by = bq.getRace()
							if _sfi(_slw(by), "demon", 1, _T) then
								bq.setLabel("ProgStatus", "You're a demon now!")
								return
							end
							local bz = bs.findMuzanLair()
							if not bz then
								bq.setLabel("ProgStatus", "Become Demon: waiting for Muzan's lair / Biwa Bell")
								if bq.getItemCount("Biwa Bell") > 0 then
									bq.equipToolByPattern("biwa")
									a4()
								end
								return
							end
							local bA = bz:FindFirstChild("HumanoidRootPart")
								or bz:FindFirstChildWhichIsA("BasePart", _T)
							if bA then
								bq.travelTo(bA.CFrame * _cf(0, 0, 3))
							end
							if aX("MuzanGiveBell", _T) and bq.getItemCount("Biwa Bell") > 0 then
								bq.sendSignal("MuzanGiveBell")
							end
							bq.setLabel("ProgStatus", "Become Demon: taking Muzan's quest")
							bq.interactNPC("Muzan", nil)
							bq.sendSignal("AddQuest", "Become Demon")
							if bq.getItemCount("Muzan Blood") > 0 or bq.getItemCount("Muzan's Blood") > 0 then
								bq.setLabel("ProgStatus", "Become Demon: drinking Muzan's Blood")
								local bB = bq.equipToolByPattern("blood")
								if bB then
									_pc(function()
										bB:Activate()
									end)
								end
							end
						end
						function bw.stepDemonArt()
							if not aX("AutoDemonArt", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local by = bq.getRace()
							if not _sfi(_slw(by), "demon", 1, _T) then
								bq.setLabel("ProgStatus", "Demon Art: must be a Demon first")
								return
							end
							local bz = _ts(aX("DemonArtPick", "Blood Manipulation"))
							local bA = bq.getDemonArt()
							if bA ~= "" and bA ~= "None" and bA == bz then
								bq.setLabel("ProgStatus", "Demon Art: unlocked " .. bA)
								return
							end
							bq.setLabel("ProgStatus", "Demon Art: training " .. bz)
							bq.sendSignal("AddQuest", "DemonArt_" .. bz)
							bs.farmQuestMob(nil)
						end
						function bw.stepSmartProgression()
							if
								not aX("SmartProgression", _F)
								or not bq.isAlive()
								or bq.isInDungeon()
								or bq.isInMenu()
							then
								return
							end
							local by = bq.getLevel()
							local bz = _ts(aX("SmartSide", "Slayer"))
							local bA = bq.getRace()
							if bz == "Demon" and not _sfi(_slw(bA), "demon", 1, _T) then
								bq.setLabel("ProgStatus", "Smart Progression: becoming Demon")
								bw.stepBecomeDemon()
								return
							end
							if bz == "Slayer" and by >= 25 and bq.getBreathing() == "None" then
								bq.setLabel(
									"ProgStatus",
									"Smart Progression: learning " .. _ts(aX("BreathingPick", "Water"))
								)
								bw.stepBreathing()
								return
							end
							if by >= 15 and bz == "Slayer" and bs.getQuestState("Final Selection") ~= "Done" then
								if aX("AutoFinalSelection", _F) then
									bs.stepFinalSelection()
									return
								end
							end
							bq.setLabel("ProgStatus", "Smart Progression: Lv " .. _ts(by) .. " active questing")
							bs.runAutoQuestStep()
						end
						function bw.step()
							if aX("AutoBreathing", _F) then
								bw.stepBreathing()
							end
							if aX("AutoBecomeDemon", _F) then
								bw.stepBecomeDemon()
							end
							if aX("AutoDemonArt", _F) then
								bw.stepDemonArt()
							end
							if aX("SmartProgression", _F) then
								bw.stepSmartProgression()
							end
						end
					end
					local bx = {}
					a9.Farms = bx
					do
						local by = { Common = 1, UnCommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6 }
						local bz = {
							["Mythic Refinement Ore"] = _T,
							["Refinement Ore"] = _T,
							["Refinement Guard"] = _T,
							["Nightfall Forged Ingot"] = _T,
							["Metal Scraps"] = _T,
							["Silk Thread"] = _T,
							["Biwa Bell"] = _T,
							["Small Gourd"] = _T,
							["Medium Gourd"] = _T,
							["Large Gourd"] = _T,
							["Fishing Rod"] = _T,
							["AnglerRod"] = _T,
							["Tidecaller Rod"] = _T,
							["Legendary Fishing Rod"] = _T,
						}
						function bx.isProtectedItem(bA)
							if bz[bA] then
								return _T
							end
							if _sfi(bA, "Schematic", 1, _T) then
								return _T
							end
							return _F
						end
						function bx.sellToGinzo(bA)
							if bq.isInDungeon() or not bq.isAlive() then
								return 0
							end
							ba._zhGinzoTrip = _T
							ba._zhGinzoTripAt = os.clock()
							local bB = bq.interactNPC("Ginzo", aS.MoldySugar)
							if not bB then
								ba._zhGinzoTrip = nil
								return 0
							end
							local bC = bq.getInventoryFolder()
							if not bC then
								ba._zhGinzoTrip = nil
								return 0
							end
							local bD = by[_ts(aX("SellMaxRarity", "UnCommon"))] or 2
							local bE = 0
							local bF = bq.getWen()
							for _, bG in _ip(bC:GetChildren()) do
								local bH = bG.Name
								if not bx.isProtectedItem(bH) then
									local bI = _slw(bH)
									local bJ = _sfi(bI, "coin", 1, _T) or _sfi(bI, "pouch", 1, _T)
									if bA then
										if bJ then
											bq.sendSignal("SellItems", bH, 1)
											bE += 1
										end
									else
										local bK = bG:FindFirstChild("Rarity")
										local bL = bK and _ts(bK.Value)
											or (bG:GetAttribute("Rarity") and _ts(bG:GetAttribute("Rarity")))
											or "Common"
										local bM = by[bL] or 1
										local bN = bG:GetAttribute("Equipped") == _T
										if not bN and (bJ or bM <= bD or _sfi(bI, "fish", 1, _T)) then
											bq.sendSignal("SellItems", bH, 1)
											bE += 1
										end
									end
								end
							end
							_tkw(0.4)
							bq.sendSignal("NpcTalking", "Ended")
							ba._zhGinzoTrip = nil
							local bG = _mx(0, bq.getWen() - bF)
							if bE > 0 then
								bq.setLabel("FarmExtStatus", _sf("Sold to Ginzo (%d items, +%d Wen)", bE, bG))
							end
							return bE
						end
						function bx.stepAutoGamble()
							if not aX("AutoGamble", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							if bq.onCooldown("auto_gamble") then
								return
							end
							bq.setCooldown("auto_gamble", 1.8)
							local bA = bq.getWen()
							local bB = _tn(aX("GambleMinWen", 500)) or 500
							local bC = _tn(aX("GambleMaxWen", 250000)) or 250000
							if bA >= bC then
								bq.setLabel("FarmExtStatus", _sf("Auto Gamble: you've got %d Wen, cashing out", bA))
								return
							end
							if bA < bB then
								bq.setLabel("FarmExtStatus", _sf("Auto Gamble: under %d Wen, not flipping", bB))
								return
							end
							local bD = bs.getQuestState("Ill find the penny(Lv 14)")
							local bE = bs.getQuestState("Ill find the coins(Lv 21)")
							if bD == "Doing" or bE == "Doing" then
								bq.setLabel(
									"FarmExtStatus",
									"Liv won't gamble yet, finish his penny (Lv 14) and coins (Lv 21) quests first"
								)
								return
							end
							local bF, bG, bH = bq.findNPCModel("Liv")
							local bI = bG and (bG.CFrame * _cf(0, 0, 4)) or (aS.Liv and aS.Liv * _cf(0, 0, 4))
							if not bI then
								bq.setLabel("FarmExtStatus", "Auto Gamble: Liv's in the main game")
								return
							end
							ba._zhGinzoTrip = _T
							bq.travelTo(bI)
							_tkw(0.2)
							if not bH then
								bH = bq.findPromptNear(bI.Position, 15)
							end
							if not bH and not bF then
								bq.setLabel("FarmExtStatus", "Liv's chat prompt isn't there")
								ba._zhGinzoTrip = nil
								return
							end
							if bH then
								bq.triggerPrompt(bH, _T)
							end
							bq.sendSignal("CoinFlip", _T)
							local pg = aR and aR:FindFirstChild("PlayerGui")
							if pg then
								for _, bJ in _ip(pg:GetDescendants()) do
									if bJ:IsA("TextButton") and bJ.Visible then
										local bK = _slw(bJ.Text or bJ.Name)
										if
											_sfi(bK, "flip", 1, _T)
											or _sfi(bK, "gamble", 1, _T)
											or _sfi(bK, "heads", 1, _T)
										then
											if type(firesignal) == "function" then
												_pc(firesignal, bJ.MouseButton1Click)
											end
										end
									end
								end
							end
							_tkw(0.3)
							bq.sendSignal("NpcTalking", "Ended")
							ba._zhGinzoTrip = nil
							bj.GambleFlipCount += 1
							local bJ = bq.getWen()
							local bK = (bJ >= bA) and "Win" or "Loss"
							bq.setLabel(
								"FarmExtStatus",
								_sf("Flip %d: %s, %d -> %d Wen", bj.GambleFlipCount, bK, bA, bJ)
							)
						end
						function bx.pickBestWeaponName()
							local bA = bq.getInventoryFolder()
							if not bA then
								return "Fists"
							end
							local bB = "Fists"
							for _, bC in _ip(bA:GetChildren()) do
								local bD = bC:FindFirstChild("Id")
								if bD then
									bB = bC.Name
									break
								end
							end
							return bB
						end
						function bx.ensureMasteryWeapon()
							local bA = _ts(aX("MastWeaponMode", "Best Weapon"))
							local bB = aY()
							if not bB then
								return nil
							end
							local bC = bB:FindFirstChildWhichIsA("Tool")
							if bA == "Anything In Hand" and bC then
								return bC
							end
							if bA == "Combat" or bA == "Fists" then
								return bq.equipToolByPattern("combat") or bC
							end
							local bD = (bA == "Best Weapon") and bx.pickBestWeaponName() or bA
							if bC and bC.Name == bD then
								return bC
							end
							if not bq.onCooldown("mast_equip") then
								bq.setCooldown("mast_equip", 1.5)
								bq.sendSignal("EquipItem", bD)
							end
							return bq.equipToolByPattern(bD) or bC
						end
						function bx.getSkillKeysList()
							local bA = {}
							local sp = bq.getSkillsProvider()
							if type(sp) == "table" and type(sp.get_current_keys) == "function" then
								local ok, bB = _pc(sp.get_current_keys)
								if ok and type(bB) == "table" then
									for _, bC in _pr(bB) do
										if type(bC) == "table" and bC.Key then
											_tin(bA, _ts(bC.Key))
										end
									end
								end
							end
							if #bA == 0 then
								for k, bB in _pr(bj.HoldSkillKeys) do
									if bB then
										_tin(bA, k)
									end
								end
							end
							table.sort(bA)
							return bA
						end
						function bx.stepAutoMastery()
							if not aX("AutoMastery", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local bA = _tn(aX("MastSkillRate", 0.75)) or 0.75
							if bq.onCooldown("auto_mastery") then
								return
							end
							bq.setCooldown("auto_mastery", _mx(0.25, bA))
							bx.ensureMasteryWeapon()
							local bB = aZ()
							if not bB then
								return
							end
							local bC, bD = nil, 1500
							for _, m in _ip(a6()) do
								local r = aZ(m)
								if r then
									local d = (bB.Position - r.Position).Magnitude
									if d < bD then
										bD = d
										bC = m
									end
								end
							end
							if bC then
								local bE = aZ(bC)
								if bE then
									bq.travelTo(a7(bE))
									a4()
									for _, bF in _ip(bx.getSkillKeysList()) do
										local kc = Enum.KeyCode[string.upper(bF)]
										if kc then
											a5(kc, 0.06)
										end
									end
									bq.setLabel("FarmExtStatus", "Mastery: farming " .. _ts(bC.Name))
								end
							else
								bq.setLabel("FarmExtStatus", "Mastery: scanning for targets")
							end
						end
						function bx.stepSkillPoints()
							if not aX("AutoSkillPoints", _F) or not bq.isAlive() then
								return
							end
							if bq.onCooldown("skill_points") then
								return
							end
							bq.setCooldown("skill_points", 2.0)
							local bA = bq.getSkillPoints()
							local bB = _ts(aX("SkillPointBuild", "Damage"))
							bq.setLabel("ProgStatus", _sf("Skill Tree: %s, %d points", bB, bA))
							if bA <= 0 then
								return
							end
							if aX("SkillPointMovesFirst", _T) then
								local bC = bq.getCAM()
								local bD = bC and bC:FindFirstChild("Global")
								local bE = bD and bD:FindFirstChild("SkillTree", _T)
								if bE and bE:IsA("ModuleScript") then
									local ok, bF = _pc(require, bE)
									if ok and type(bF) == "table" and type(bF.GetRequirements) == "function" then
										local bG = type(bF.GetBranches) == "function" and bF.GetBranches() or {}
										for _, bH in _ip(bG) do
											if type(bH) == "table" and bH.Name then
												local bI, bJ = _pc(bF.GetRequirements, bF, bH.Name, bH.Pos or 1)
												if bI and type(bJ) == "table" then
													local bK = _tn(bJ.SkillPoints) or 1
													if bA >= bK then
														bq.sendSignal("UnlockSkill", bH.Name, bH.Pos or 1)
														bj.SkillPointsSpent += bK
														return
													end
												end
											end
										end
									end
								end
							end
							local bC = {
								Damage = "Damage",
								Health = "Health",
								Stamina = "Stamina",
								Weapon = "Weapon",
								DemonArt = "DemonArt",
								["Cheapest First"] = "Damage",
								["Breathing Only"] = "Stamina",
								Balanced = "Damage",
							}
							local bD = bC[bB] or "Damage"
							a2("SetStat", bD, 1)
							bq.sendSignal("SetStat", bD, 1)
							bj.SkillPointsSpent += 1
						end
						function bx.stepSoulsAndGrip()
							if not bq.isAlive() then
								return
							end
							local bA = aZ()
							if not bA then
								return
							end
							local bB = _tn(aX("SoulRange", 120)) or 120
							if aX("AutoSoul", _F) then
								for _, bC in _ip(workspace:GetDescendants()) do
									if
										(bC:IsA("Model") or bC:IsA("BasePart")) and _sfi(_slw(bC.Name), "soul", 1, _T)
									then
										local bD = bC:IsA("BasePart") and bC
											or bC:FindFirstChildWhichIsA("BasePart", _T)
										local pp = bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if bD and (bA.Position - bD.Position).Magnitude <= bB then
											bq.travelTo(bD.CFrame * _cf(0, 2, 0))
											_tkw(0.1)
											if pp and pp.Enabled then
												bq.triggerPrompt(pp, _T)
											else
												a5(Enum.KeyCode.E, 0.08)
											end
											bj.SoulsEatenSession += 1
											bq.setLabel("FarmExtStatus", "Souls eaten: " .. _ts(bj.SoulsEatenSession))
											break
										end
									end
								end
							end
							if aX("AutoGrip", _F) then
								for _, bC in _ip(workspace:GetDescendants()) do
									if bC:IsA("ProximityPrompt") and bC.Enabled and bC.Parent then
										local bD = _slw(bC.ActionText or bC.ObjectText or "")
										if
											_sfi(bD, "grip", 1, _T)
											or _sfi(bD, "execute", 1, _T)
											or _sfi(bD, "absorb", 1, _T)
										then
											local bE = bC.Parent:IsA("BasePart") and bC.Parent
												or bC.Parent:FindFirstChildWhichIsA("BasePart", _T)
											if bE and (bA.Position - bE.Position).Magnitude <= bB then
												bq.travelTo(bE.CFrame * _cf(0, 2, 0))
												bq.triggerPrompt(bC, _T)
												a5(Enum.KeyCode.B, 0.08)
												break
											end
										end
									end
								end
							end
						end
						function bx.getTitleCounter(bA)
							local bB = bq.getPlayerData()
							local pt = bB and bB.PlayerTitles
							local bC = pt and pt:FindFirstChild("Vtiatcuu")
							if bC then
								local bD = bC:FindFirstChild(bA)
								if bD and bD.Value ~= nil then
									return _tn(bD.Value) or 0
								end
							end
							return 0
						end
						function bx.stepTitleFarm()
							if not aX("AutoTitleFarm", _F) or not bq.isAlive() or bq.isInDungeon() then
								return
							end
							local bA = _ts(aX("TitleToFarm", "Closest To Done"))
							bq.setLabel("FarmExtStatus", "Titles: farming " .. bA)
							if aX("TitleAutoEquip", _F) then
								local bB = bq.getPlayerData()
								local bC = bB and bB.EquippedTitles
								if bC and bA ~= "Closest To Done" then
									bq.sendSignal("EquipTitle", bA)
								end
							end
							bs.farmQuestMob(nil)
						end
						function bx.step()
							if aX("AutoSellCoins", _F) then
								if not bq.onCooldown("sell_coins") then
									bq.setCooldown("sell_coins", 12.0)
									bx.sellToGinzo(_T)
								end
							elseif aX("AutoSell", _F) then
								if not bq.onCooldown("sell_items") then
									bq.setCooldown("sell_items", 18.0)
									bx.sellToGinzo(_F)
								end
							end
							if aX("AutoGamble", _F) then
								bx.stepAutoGamble()
							end
							if aX("AutoMastery", _F) then
								bx.stepAutoMastery()
							end
							if aX("AutoSkillPoints", _F) then
								bx.stepSkillPoints()
							end
							if aX("AutoSoul", _F) or aX("AutoGrip", _F) then
								bx.stepSoulsAndGrip()
							end
							if aX("AutoTitleFarm", _F) then
								bx.stepTitleFarm()
							end
						end
					end
					local by = {}
					a9.Shop = by
					do
						function by.getTimedVendor()
							local bz = bq.getShopModule()
							if type(bz) == "table" then
								return bz.TimedVendor
							end
							return nil
						end
						function by.findBlackMarketer()
							for _, bz in _ip(workspace:GetDescendants()) do
								if bz:IsA("Model") and bz.Name == "Black Marketer" then
									local bA = bz:FindFirstChild("HumanoidRootPart")
										or bz.PrimaryPart
										or bz:FindFirstChildWhichIsA("BasePart", _T)
									if bA then
										return bz, bA
									end
								end
							end
							return nil, nil
						end
						function by.getBlackMarketerStock()
							local bz = bq.getShopModule()
							if type(bz) ~= "table" or type(bz.GetStock) ~= "function" then
								return {}
							end
							local bA = {}
							local ok, bB = _pc(bz.GetStock, bz, "Black Marketer")
							if ok and type(bB) == "table" then
								for _, bC in _ip(bB) do
									if type(bC) == "table" and bC.Name then
										local bD = type(bC.Price) == "table" and bC.Price.Product ~= nil
										if not bD then
											_tin(bA, bC.Name)
										end
									end
								end
							end
							return bA
						end
						function by.checkBlackMarketer()
							local bz, bA = by.findBlackMarketer()
							if not bz or not bA then
								local tv = by.getTimedVendor()
								if type(tv) == "table" and tv.NextEdgeIn then
									bq.setLabel(
										"ShopExtStatus",
										"Black Marketer away (~" .. _ts(math.ceil(_tn(tv.NextEdgeIn) or 0)) .. "s)"
									)
								else
									bq.setLabel("ShopExtStatus", "Black Marketer: not spawned")
								end
								return _F
							end
							bq.setLabel("ShopExtStatus", "Black Marketer is in town!")
							if aX("BMNotifier", _F) and os.clock() - bj.BMLastAlertAt > 45 then
								bj.BMLastAlertAt = os.clock()
								bq.notify("Black Marketer", "Black Marketer has arrived!", 6)
								bq.progressHook(
									"events",
									"Black Marketer has arrived",
									{ "Black Marketer spawned in server" },
									"good"
								)
							end
							if aX("BMAutoBuy", _F) and bq.isAlive() and not bq.isInDungeon() then
								if not bq.onCooldown("bm_autobuy") then
									bq.setCooldown("bm_autobuy", 8.0)
									bq.travelTo(bA.CFrame * _cf(0, 0, 4))
									_tkw(0.25)
									for bB, bC in _pr(bj.BMTargetItems) do
										if bC then
											bq.sendSignal("PurchaseFromShop", bB, 1)
											_tkw(0.3)
										end
									end
									bq.sendSignal("NpcTalking", "Ended")
									bq.notify("Black Marketer", "Black Marketer: bought selected stock", 3)
								end
							end
							return _T
						end
						function by.getWeaponRefineLevel(bz)
							local rl = bz:FindFirstChild("RefineLevel") or bz:FindFirstChild("Refinement")
							if rl and rl.Value ~= nil then
								return _tn(rl.Value) or 0
							end
							return _tn(bz:GetAttribute("RefineLevel")) or 0
						end
						function by.getRefinableWeapons(bz)
							local bA = bq.getInventoryFolder()
							if not bA then
								return {}
							end
							local bB = bq.getCAM()
							local bC = bB and bB:FindFirstChild("Global")
							local bD = bC and bC:FindFirstChild("Refinement", _T)
							local bE = nil
							if bD and bD:IsA("ModuleScript") then
								local ok, bF = _pc(require, bD)
								if ok and type(bF) == "table" then
									bE = bF
								end
							end
							local bF = {}
							for _, bG in _ip(bA:GetChildren()) do
								local bH = bG:FindFirstChild("Id")
								if bH and bH.Value ~= nil then
									local bI = by.getWeaponRefineLevel(bG)
									if bI < bz then
										local bJ = _T
										if bE and type(bE.IsRefinable) == "function" then
											local bK, bL = _pc(bE.IsRefinable, bG.Name)
											bJ = bK and bL == _T
										end
										if bJ then
											_tin(bF, bG)
										end
									end
								end
							end
							table.sort(bF, function(a, b)
								return a.Name < b.Name
							end)
							return bF
						end
						function by.stepAutoRefine()
							if not aX("AutoRefine", _F) or not bq.isAlive() then
								return
							end
							if bq.onCooldown("auto_refine") then
								return
							end
							bq.setCooldown("auto_refine", 1.5)
							local bz = _tn(aX("RefineKeepWen", 5000)) or 5000
							if bq.getWen() < bz then
								bq.setLabel("ShopExtStatus", "Refine: keeping Wen >= " .. _ts(bz))
								return
							end
							local bA = _tn(aX("RefineTo", 3)) or 3
							local bB = aX("RefineGuard", _F) == _T
							local bC = by.getRefinableWeapons(bA)
							if #bC == 0 then
								bq.setLabel("ShopExtStatus", "Refine: all toolbar weapons at +" .. _ts(bA))
								return
							end
							local bD = bC[1]
							local bE = bD:FindFirstChild("Id")
							a2("RefinementRequest", bA, bB, bE and bE.Value or bD.Name)
							bq.sendSignal("RefinementRequest", bA, bB, bE and bE.Value or bD.Name)
							bj.RefinedSession += 1
							bq.setLabel("ShopExtStatus", _sf("Refine: %s -> +%d", bD.Name, bA))
						end
						function by.calcRecipeMissingMaterials(bz)
							if type(bz) ~= "table" then
								return {}, {}
							end
							local bA = {}
							for _, bB in _ip({ bz.required or {}, bz.additionalMaterials or {} }) do
								for _, bC in _ip(bB) do
									if type(bC) == "table" and bC.name then
										bA[bC.name] = (bA[bC.name] or 0) + (_tn(bC.amount) or 1)
									end
								end
							end
							local bB = bq.getAllItemCounts()
							local bC = {}
							local bD = {}
							for bE, bF in _pr(bA) do
								local bG = bB[bE] or 0
								bD[bE] = bG
								if bG < bF then
									bC[bE] = bF - bG
								end
							end
							return bC, bD
						end
						function by.buyScrapsAndThread()
							if not bq.isAlive() or bq.isInDungeon() then
								return
							end
							bq.interactNPC("Togane", aS["Yeti Berg"])
							bq.sendSignal("PurchaseFromShop", "Metal Scraps", 5)
							_tkw(0.35)
							bq.sendSignal("PurchaseFromShop", "Silk Thread", 5)
							_tkw(0.35)
							bq.sendSignal("NpcTalking", "Ended")
							bq.notify("Shop", "Bought Metal Scraps & Silk Thread", 3)
						end
						function by.stepAutoForge()
							if not aX("AutoForge", _F) or not bq.isAlive() then
								return
							end
							if bq.onCooldown("auto_forge") then
								return
							end
							bq.setCooldown("auto_forge", 3.0)
							local bz = bq.getItemCount("Mythic Refinement Ore")
							bq.setLabel(
								"ShopExtStatus",
								_sf("Forge: Mythic Ore %d/10 | Crafted: %d", bz, bj.ItemsCraftedSession)
							)
							if
								aX("ForgeBuyMats", _T)
								and (bq.getItemCount("Metal Scraps") < 5 or bq.getItemCount("Silk Thread") < 5)
							then
								by.buyScrapsAndThread()
							end
							if bz >= 10 then
								if aX("ForgeWeapons", _T) then
									bq.sendSignal("ForgeItem", "Nightfall")
									bj.ItemsCraftedSession += 1
								elseif aX("ForgeArmor", _F) then
									bq.sendSignal("ForgeItem", "Firstlight Haori")
									bj.ItemsCraftedSession += 1
								end
							end
						end
						function by.hasEnoughLegendaryFish()
							return bq.getItemCount("Crustadon") >= 2 and bq.getItemCount("Krathulon") >= 2
						end
						function by.stepBaitAndLegendaryRod()
							if not bq.isAlive() or bq.isInDungeon() then
								return
							end
							if aX("AutoBuyBait", _F) and not bq.onCooldown("buy_bait") then
								bq.setCooldown("buy_bait", 6.0)
								local bz = _ts(aX("BaitToBuy", "Worm"))
								local bA = _tn(aX("BaitAmount", 25)) or 25
								if bq.getItemCount(bz) < 5 then
									bq.interactNPC("Fisherman Jeso", nil)
									bq.sendSignal("PurchaseFromShop", bz, bA)
									_tkw(0.6)
									bq.sendSignal("NpcTalking", "Ended")
									bq.setLabel("ShopExtStatus", "Bought " .. _ts(bA) .. "x " .. bz)
								end
							end
							if aX("AutoLegendaryRod", _F) and not bq.onCooldown("leg_rod") then
								bq.setCooldown("leg_rod", 3.0)
								if bq.getItemCount("Legendary Fishing Rod") > 0 then
									bq.setLabel("ShopExtStatus", "The Legendary Fishing Rod is yours!")
									return
								end
								if not by.hasEnoughLegendaryFish() then
									local bz = bq.getItemCount("Crustadon")
									local bA = bq.getItemCount("Krathulon")
									bq.setLabel(
										"ShopExtStatus",
										_sf("Legendary Rod: catching Crustadon (%d/2) & Krathulon (%d/2)", bz, bA)
									)
									bq.interactNPC("Dock Master Sofen", nil)
									bq.sendSignal("IsaoTakeToll")
								else
									bq.setLabel("ShopExtStatus", "Legendary Rod: turning in to Isao")
									bq.interactNPC("Isao", nil)
									bq.sendSignal("QuestProgress", "LegendaryRod", "Isao")
								end
							end
						end
						function by.unlockAllShrines()
							for i = 1, 12 do
								a2("UnlockShrine", i)
								bq.sendSignal("UnlockShrine", i)
							end
							for _, bz in _ip(workspace:GetDescendants()) do
								if bz:IsA("ProximityPrompt") and bz.Enabled and bz.Parent then
									local bA = _slw(bz.Parent.Name)
									if _sfi(bA, "shrine", 1, _T) then
										local bB = bz.Parent:IsA("BasePart") and bz.Parent
											or bz.Parent:FindFirstChildWhichIsA("BasePart", _T)
										if bB then
											bq.travelTo(bB.CFrame * _cf(0, 2, 0))
											_tkw(0.15)
											bq.triggerPrompt(bz, _T)
										end
									end
								end
							end
							bq.notify("Shrines", "Requested unlock for all shrines", 3)
						end
						function by.step()
							if aX("BMNotifier", _F) or aX("BMAutoBuy", _F) then
								by.checkBlackMarketer()
							end
							if aX("AutoRefine", _F) then
								by.stepAutoRefine()
							end
							if aX("AutoForge", _F) then
								by.stepAutoForge()
							end
							if aX("AutoBuyBait", _F) or aX("AutoLegendaryRod", _F) then
								by.stepBaitAndLegendaryRod()
							end
							if aX("AutoUnlockShrines", _F) and not bq.onCooldown("unlock_shrines") then
								bq.setCooldown("unlock_shrines", 30.0)
								by.unlockAllShrines()
							end
						end
					end
					local bz = {}
					a9.Codes = bz
					do
						local bA = bq.readJsonFile("redeemed_codes.json", {})
						if type(bA) ~= "table" then
							bA = {}
						end
						bj.RedeemedCodes = bA
						local function bB(bC)
							local bD = _smt(_ts(bC or ""), "^%s*(.-)%s*$")
							if not bD or #bD == 0 then
								return _F, "Empty code"
							end
							local ok = bq.sendSignal("RedeemCode", bD)
							if not ok then
								ok = a2("RedeemCode", bD) or a2("PromoCode", bD) or a2("Codes", bD)
							end
							if not ok then
								local pg = aR and aR:FindFirstChild("PlayerGui")
								if pg then
									for _, tb in _ip(pg:GetDescendants()) do
										if tb:IsA("TextBox") and _sfi(_slw(tb.Name), "code", 1, _T) then
											tb.Text = bD
											ok = _T
											break
										end
									end
								end
							end
							bA[bD] = os.time()
							bq.writeJsonFile("redeemed_codes.json", bA)
							return ok, bD
						end
						function bz.countUnclaimed()
							local bC = 0
							for _, bD in _ip(bi) do
								if not bA[bD] then
									bC += 1
								end
							end
							return bC, #bi
						end
						function bz.redeemSingle(bC)
							if bj.RedeemingInProgress then
								return _F, "Still redeeming"
							end
							bj.RedeemingInProgress = _T
							local ok, bD = bB(bC)
							bj.RedeemingInProgress = _F
							local bE, bF = bz.countUnclaimed()
							bq.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bF - bE, bF, bE))
							return ok, bD
						end
						function bz.redeemAllUnclaimed()
							if bj.RedeemingInProgress then
								return 0
							end
							bj.RedeemingInProgress = _T
							local bC = 0
							for _, bD in _ip(bi) do
								if S.Unloaded or not a9.Active then
									break
								end
								if not bA[bD] then
									bq.setLabel("CodeStatus", "Codes: redeeming " .. bD .. "...")
									local ok = bB(bD)
									if ok then
										bC += 1
									end
									_tkw(0.25)
								end
							end
							bj.RedeemingInProgress = _F
							local bD, bE = bz.countUnclaimed()
							bq.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bE - bD, bE, bD))
							return bC
						end
						function bz.step()
							local bC, bD = bz.countUnclaimed()
							bq.setLabel("CodeStatus", _sf("Codes: %d/%d claimed (%d unclaimed)", bD - bC, bD, bC))
							if
								aX("AutoRedeemCodes", _F)
								and bC > 0
								and not bj.RedeemingInProgress
								and not bq.onCooldown("auto_redeem")
							then
								if not bq.isInMenu() then
									bq.setCooldown("auto_redeem", 20.0)
									_tks(function()
										local bE = bz.redeemAllUnclaimed()
										if bE > 0 then
											bq.notify("Promo Codes", _sf("Submitted %d unclaimed promo codes", bE), 3)
										end
									end)
								end
							end
						end
					end
					do
						if aG.QuestTab then
							local bA = aG.QuestTab:AddGroupbox("Quest Automation & Progression", "compass")
							bl.QuestStatus = bA:AddLabel("Quests: Idle")
							bl.ProgStatus = bA:AddLabel("Progression: Idle")
							if not bq.hasControl("SmartSide") then
								bA:AddDropdown("SmartSide", {
									Text = "Smart Progression Side",
									Description = "Slayer through Final Selection, or Demon",
									Values = { "Slayer", "Demon" },
									Default = "Slayer",
									Callback = function(v)
										aH.SmartSide = v
										bj.SmartSide = v
									end,
								})
							end
							if not bq.hasControl("WagonQuestFarm") then
								bA:AddToggle("WagonQuestFarm", {
									Text = "Auto Wagon / Escort Quests",
									Description = "Escorts active wagons and clears village spies",
									Default = _F,
									Callback = function(v)
										aH.WagonQuestFarm = v == _T
										bj.WagonQuestFarm = aH.WagonQuestFarm
									end,
								})
							end
							if not bq.hasControl("AutoFinalSelection") then
								bA:AddToggle("AutoFinalSelection", {
									Text = "Auto Final Selection (Any Lv)",
									Description = "Enters Final Selection Plains and clears demons",
									Default = _F,
									Callback = function(v)
										aH.AutoFinalSelection = v == _T
										bj.AutoFinalSelection = aH.AutoFinalSelection
									end,
								})
							end
							if not bq.hasControl("AutoDeliveryQuests") then
								bA:AddToggle("AutoDeliveryQuests", {
									Text = "Auto Delivery Quests",
									Description = "Automates Isamu, Niko, Rooyi, Kishru and Kibaro deliveries",
									Default = _F,
									Callback = function(v)
										aH.AutoDeliveryQuests = v == _T
										bj.AutoDeliveryQuests = aH.AutoDeliveryQuests
									end,
								})
							end
							if not bq.hasControl("CrowQuestFarm") then
								bA:AddToggle("CrowQuestFarm", {
									Text = "Auto Crow Quests",
									Default = _F,
									Callback = function(v)
										aH.CrowQuestFarm = v == _T
										bj.CrowQuestFarm = aH.CrowQuestFarm
									end,
								})
							end
							if not bq.hasControl("AutoInfirmaryQuest") then
								bA:AddToggle("AutoInfirmaryQuest", {
									Text = "Auto Infirmary Quest (Lv 70)",
									Default = _F,
									Callback = function(v)
										aH.AutoInfirmaryQuest = v == _T
										bj.AutoInfirmaryQuest = aH.AutoInfirmaryQuest
									end,
								})
							end
							if not bq.hasControl("AutoShovelQuest") then
								bA:AddToggle("AutoShovelQuest", {
									Text = "Get Shovel (Lv 100)",
									Description = "Farms bear meat and demon horns for Shiro's winter quest",
									Default = _F,
									Callback = function(v)
										aH.AutoShovelQuest = v == _T
										bj.AutoShovelQuest = aH.AutoShovelQuest
									end,
								})
							end
							if not bq.hasControl("MuzanQuestFarm") then
								bA:AddToggle("MuzanQuestFarm", {
									Text = "Auto Muzan Quests",
									Default = _F,
									Callback = function(v)
										aH.MuzanQuestFarm = v == _T
										bj.MuzanQuestFarm = aH.MuzanQuestFarm
									end,
								})
							end
							if not bq.hasControl("MuzanHunt") then
								bA:AddToggle("MuzanHunt", {
									Text = "Muzan Spawn Notifier / Hunt",
									Default = _F,
									Callback = function(v)
										aH.MuzanHunt = v == _T
										bj.MuzanHunt = aH.MuzanHunt
									end,
								})
							end
							if not bq.hasControl("MuzanGiveBell") then
								bA:AddToggle("MuzanGiveBell", {
									Text = "Use Biwa Bell for Muzan",
									Default = _T,
									Callback = function(v)
										aH.MuzanGiveBell = v == _T
										bj.MuzanGiveBell = aH.MuzanGiveBell
									end,
								})
							end
							if not bq.hasControl("SkillPointMovesFirst") then
								bA:AddToggle("SkillPointMovesFirst", {
									Text = "Skill Moves Before Stats",
									Description = "Unlocks new Breathing/weapon skills before spending raw stat points",
									Default = _T,
									Callback = function(v)
										aH.SkillPointMovesFirst = v == _T
										bj.SkillPointMovesFirst = aH.SkillPointMovesFirst
									end,
								})
							end
							bA:AddButton({
								Text = "Smart Abandon Current Quest",
								Func = function()
									bs.abandonCurrentQuest()
								end,
							})
							local bB = aG.QuestTab:AddGroupbox("Gathering, Breathing & BDA", "sparkles")
							bl.GatherStatus = bB:AddLabel("Gathering: Idle")
							if not bq.hasControl("AutoOreFarm") then
								bB:AddToggle("AutoOreFarm", {
									Text = "Auto Ore Farm",
									Description = "Collects Mythic and Refinement Ore nodes",
									Default = _F,
									Callback = function(v)
										aH.AutoOreFarm = v == _T
										bj.AutoOreFarm = aH.AutoOreFarm
									end,
								})
							end
							if not bq.hasControl("AutoLotusFarm") then
								bB:AddToggle("AutoLotusFarm", {
									Text = "Auto Lotus & Herb Farm",
									Default = _F,
									Callback = function(v)
										aH.AutoLotusFarm = v == _T
										bj.AutoLotusFarm = aH.AutoLotusFarm
									end,
								})
							end
							if not bq.hasControl("AutoSchematics") then
								bB:AddToggle("AutoSchematics", {
									Text = "Auto Schematic Farm",
									Description = "Farms Firstlight and Nightfall schematics",
									Default = _F,
									Callback = function(v)
										aH.AutoSchematics = v == _T
										bj.AutoSchematics = aH.AutoSchematics
									end,
								})
							end
							if not bq.hasControl("RaidChests") then
								bB:AddToggle("RaidChests", {
									Text = "Auto Raid Sealed Chests",
									Default = _F,
									Callback = function(v)
										aH.RaidChests = v == _T
										bj.RaidChests = aH.RaidChests
									end,
								})
							end
							if not bq.hasControl("RaidChestTiers") then
								bB:AddDropdown("RaidChestTiers", {
									Text = "Chest Tiers",
									Values = { "All Tiers", "Sealed Chest", "Sealed Chest T2", "Sealed Chest T3" },
									Default = "All Tiers",
									Callback = function(v)
										aH.RaidChestTiers = v
										bj.RaidChestTiers = v
									end,
								})
							end
							if not bq.hasControl("BreathingPick") then
								bB:AddDropdown("BreathingPick", {
									Text = "Breathing To Learn",
									Values = bc,
									Default = "Water",
									Callback = function(v)
										aH.BreathingPick = v
										bj.BreathingPick = v
									end,
								})
							end
							if not bq.hasControl("AutoBreathing") then
								bB:AddToggle("AutoBreathing", {
									Text = "Auto Breathing Quest (Lv 25)",
									Default = _F,
									Callback = function(v)
										aH.AutoBreathing = v == _T
										bj.AutoBreathing = aH.AutoBreathing
									end,
								})
							end
							if not bq.hasControl("DemonArtPick") then
								bB:AddDropdown("DemonArtPick", {
									Text = "Demon Art To Learn",
									Values = bd,
									Default = "Blood Manipulation",
									Callback = function(v)
										aH.DemonArtPick = v
										bj.DemonArtPick = v
									end,
								})
							end
							if not bq.hasControl("AutoDemonArt") then
								bB:AddToggle("AutoDemonArt", {
									Text = "Auto Demon Art Quest",
									Default = _F,
									Callback = function(v)
										aH.AutoDemonArt = v == _T
										bj.AutoDemonArt = aH.AutoDemonArt
									end,
								})
							end
							if not bq.hasControl("AutoBecomeDemon") then
								bB:AddToggle("AutoBecomeDemon", {
									Text = "Auto Become Demon",
									Description = "Handles reputation, Biwa Bell and Muzan's Blood",
									Default = _F,
									Callback = function(v)
										aH.AutoBecomeDemon = v == _T
										bj.AutoBecomeDemon = aH.AutoBecomeDemon
									end,
								})
							end
						end
						if aG.TrainingTab then
							local bA = aG.TrainingTab:AddGroupbox("Minigames, Mastery & Souls", "dumbbell")
							bl.TrainingStatus = bA:AddLabel("Training: Idle")
							bl.FarmExtStatus = bA:AddLabel("Wen / Mastery / Souls: Idle")
							if not bq.hasControl("AutoBuyGourd") then
								bA:AddToggle("AutoBuyGourd", {
									Text = "Auto Buy Gourds",
									Description = "Buys more gourds from the stand when you run out",
									Default = _F,
									Callback = function(v)
										aH.AutoBuyGourd = v == _T
										bj.AutoBuyGourd = aH.AutoBuyGourd
									end,
								})
							end
							if not bq.hasControl("GourdKeepWen") then
								bA:AddSlider("GourdKeepWen", {
									Text = "Gourd Keep Wen",
									Default = 0,
									Min = 0,
									Max = 50000,
									Decimals = 0,
									Callback = function(v)
										aH.GourdKeepWen = _tn(v) or 0
										bj.GourdKeepWen = aH.GourdKeepWen
									end,
								})
							end
							if not bq.hasControl("AutoBoulderSplit") then
								bA:AddToggle("AutoBoulderSplit", {
									Text = "Auto Boulder Split",
									Default = _F,
									Callback = function(v)
										aH.AutoBoulderSplit = v == _T
										bj.AutoBoulderSplit = aH.AutoBoulderSplit
										if not v then
											bt.stopTraining()
										end
									end,
								})
							end
							if not bq.hasControl("AutoMeditate") then
								bA:AddToggle("AutoMeditate", {
									Text = "Auto Meditate",
									Default = _F,
									Callback = function(v)
										aH.AutoMeditate = v == _T
										bj.AutoMeditate = aH.AutoMeditate
										if not v then
											bt.stopTraining()
										end
									end,
								})
							end
							if not bq.hasControl("AutoCupGame") then
								bA:AddToggle("AutoCupGame", {
									Text = "Auto Cup Game",
									Default = _F,
									Callback = function(v)
										aH.AutoCupGame = v == _T
										bj.AutoCupGame = aH.AutoCupGame
									end,
								})
							end
							if not bq.hasControl("AutoAimTraining") then
								bA:AddToggle("AutoAimTraining", {
									Text = "Auto Aim Training",
									Default = _F,
									Callback = function(v)
										aH.AutoAimTraining = v == _T
										bj.AutoAimTraining = aH.AutoAimTraining
									end,
								})
							end
							if not bq.hasControl("AutoHorse") then
								bA:AddToggle("AutoHorse", {
									Text = "Auto Horse Taming",
									Default = _F,
									Callback = function(v)
										aH.AutoHorse = v == _T
										bj.AutoHorse = aH.AutoHorse
									end,
								})
							end
							if not bq.hasControl("HorseTameAutoBuy") then
								bA:AddToggle("HorseTameAutoBuy", {
									Text = "Auto Buy Horse",
									Default = _F,
									Callback = function(v)
										aH.HorseTameAutoBuy = v == _T
										bj.HorseTameAutoBuy = aH.HorseTameAutoBuy
									end,
								})
							end
							if not bq.hasControl("AutoGamble") then
								bA:AddToggle("AutoGamble", {
									Text = "Auto Gamble (Liv's Coin Flip)",
									Default = _F,
									Callback = function(v)
										aH.AutoGamble = v == _T
										bj.AutoGamble = aH.AutoGamble
									end,
								})
							end
							if not bq.hasControl("GambleMinWen") then
								bA:AddSlider("GambleMinWen", {
									Text = "Gamble Min Wen",
									Default = 500,
									Min = 100,
									Max = 25000,
									Decimals = 0,
									Callback = function(v)
										aH.GambleMinWen = _tn(v) or 500
										bj.GambleMinWen = aH.GambleMinWen
									end,
								})
							end
							if not bq.hasControl("GambleMaxWen") then
								bA:AddSlider("GambleMaxWen", {
									Text = "Gamble Cash-Out Wen",
									Default = 250000,
									Min = 5000,
									Max = 1000000,
									Decimals = 0,
									Callback = function(v)
										aH.GambleMaxWen = _tn(v) or 250000
										bj.GambleMaxWen = aH.GambleMaxWen
									end,
								})
							end
							if not bq.hasControl("AutoMastery") then
								bA:AddToggle("AutoMastery", {
									Text = "Auto Mastery Farm",
									Default = _F,
									Callback = function(v)
										aH.AutoMastery = v == _T
										bj.AutoMastery = aH.AutoMastery
									end,
								})
							end
							if not bq.hasControl("MastWeaponMode") then
								bA:AddDropdown("MastWeaponMode", {
									Text = "Mastery Weapon",
									Values = { "Best Weapon", "Anything In Hand", "Fists", "Combat" },
									Default = "Best Weapon",
									Callback = function(v)
										aH.MastWeaponMode = v
										bj.MastWeaponMode = v
									end,
								})
							end
							if not bq.hasControl("MastSkillRate") then
								bA:AddSlider("MastSkillRate", {
									Text = "Mastery Skill Interval (s)",
									Default = 0.75,
									Min = 0.25,
									Max = 3.0,
									Decimals = 2,
									Callback = function(v)
										aH.MastSkillRate = _tn(v) or 0.75
										bj.MastSkillRate = aH.MastSkillRate
									end,
								})
							end
							if not bq.hasControl("AutoSoul") then
								bA:AddToggle("AutoSoul", {
									Text = "Eat Every Soul",
									Description = "Collects dropped souls from defeated slayer bosses",
									Default = _F,
									Callback = function(v)
										aH.AutoSoul = v == _T
										bj.AutoSoul = aH.AutoSoul
									end,
								})
							end
							if not bq.hasControl("AutoGrip") then
								bA:AddToggle("AutoGrip", {
									Text = "Auto Grip / Execute",
									Default = _F,
									Callback = function(v)
										aH.AutoGrip = v == _T
										bj.AutoGrip = aH.AutoGrip
									end,
								})
							end
							if not bq.hasControl("SoulRange") then
								bA:AddSlider("SoulRange", {
									Text = "Soul & Grip Range",
									Default = 120,
									Min = 20,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										aH.SoulRange = _tn(v) or 120
										bj.SoulRange = aH.SoulRange
									end,
								})
							end
							if not bq.hasControl("AutoTitleFarm") then
								bA:AddToggle("AutoTitleFarm", {
									Text = "Auto Title Farm",
									Default = _F,
									Callback = function(v)
										aH.AutoTitleFarm = v == _T
										bj.AutoTitleFarm = aH.AutoTitleFarm
									end,
								})
							end
							if not bq.hasControl("TitleAutoEquip") then
								bA:AddToggle("TitleAutoEquip", {
									Text = "Auto Equip Unlocked Title",
									Default = _F,
									Callback = function(v)
										aH.TitleAutoEquip = v == _T
										bj.TitleAutoEquip = aH.TitleAutoEquip
									end,
								})
							end
							if not bq.hasControl("AutoBuyBait") then
								bA:AddToggle("AutoBuyBait", {
									Text = "Auto Buy Bait",
									Default = _F,
									Callback = function(v)
										aH.AutoBuyBait = v == _T
										bj.AutoBuyBait = aH.AutoBuyBait
									end,
								})
							end
							if not bq.hasControl("BaitToBuy") then
								bA:AddDropdown("BaitToBuy", {
									Text = "Bait Type",
									Values = { "Worm", "Fish Head", "Golden Tentacle", "Drowned Lure" },
									Default = "Worm",
									Callback = function(v)
										aH.BaitToBuy = v
										bj.BaitToBuy = v
									end,
								})
							end
							if not bq.hasControl("AutoLegendaryRod") then
								bA:AddToggle("AutoLegendaryRod", {
									Text = "Auto Legendary Fishing Rod",
									Description = "Runs Sofen -> Isao toll -> Crustadon/Krathulon chain",
									Default = _F,
									Callback = function(v)
										aH.AutoLegendaryRod = v == _T
										bj.AutoLegendaryRod = aH.AutoLegendaryRod
									end,
								})
							end
						end
						if aG.ShopTab then
							local bA = aG.ShopTab:AddGroupbox("Clan Spinner & Black Marketer", "shopping-bag")
							bl.ClanStatus = bA:AddLabel("Clan: Checking...")
							bl.ShopExtStatus = bA:AddLabel("Shop & Forge: Idle")
							if not bq.hasControl("DesiredClans") then
								bA:AddDropdown("DesiredClans", {
									Text = "Desired Clans (Multi)",
									Values = aU,
									Default = { Kamado = _T },
									Multi = _T,
									Callback = function(v)
										bj.DesiredClans = type(v) == "table" and v or {}
									end,
								})
							end
							if not bq.hasControl("BMNotifier") then
								bA:AddToggle("BMNotifier", {
									Text = "Black Marketer Notifier",
									Default = _F,
									Callback = function(v)
										aH.BMNotifier = v == _T
										bj.BMNotifier = aH.BMNotifier
									end,
								})
							end
							if not bq.hasControl("BMAutoBuy") then
								bA:AddToggle("BMAutoBuy", {
									Text = "Auto Buy From Black Marketer",
									Default = _F,
									Callback = function(v)
										aH.BMAutoBuy = v == _T
										bj.BMAutoBuy = aH.BMAutoBuy
									end,
								})
							end
							bA:AddButton({
								Text = "TP to Black Marketer",
								Func = function()
									local _, bB = by.findBlackMarketer()
									if bB then
										bq.travelTo(bB.CFrame * _cf(0, 0, 4))
									else
										bq.notify("Black Marketer", "Black Marketer is not in this server", 3)
									end
								end,
							})
							local bB = aG.ShopTab:AddGroupbox("Forge, Ginzo & Promo Codes", "hammer")
							if not bq.hasControl("AutoSellCoins") then
								bB:AddToggle("AutoSellCoins", {
									Text = "Auto Sell Coins (Ginzo)",
									Default = _F,
									Callback = function(v)
										aH.AutoSellCoins = v == _T
										bj.AutoSellCoins = aH.AutoSellCoins
									end,
								})
							end
							if not bq.hasControl("AutoSell") then
								bB:AddToggle("AutoSell", {
									Text = "Auto Sell Fish & Spare Gear",
									Default = _F,
									Callback = function(v)
										aH.AutoSell = v == _T
										bj.AutoSell = aH.AutoSell
									end,
								})
							end
							if not bq.hasControl("SellMaxRarity") then
								bB:AddDropdown("SellMaxRarity", {
									Text = "Sell Max Rarity",
									Values = { "Common", "UnCommon", "Rare", "Epic" },
									Default = "UnCommon",
									Callback = function(v)
										aH.SellMaxRarity = v
										bj.SellMaxRarity = v
									end,
								})
							end
							bB:AddButton({
								Text = "Sell Now (Ginzo)",
								Func = function()
									_tks(function()
										bx.sellToGinzo(_F)
									end)
								end,
							})
							if not bq.hasControl("RefineGuard") then
								bB:AddToggle("RefineGuard", {
									Text = "Use Refinement Guards",
									Default = _F,
									Callback = function(v)
										aH.RefineGuard = v == _T
										bj.RefineGuard = aH.RefineGuard
									end,
								})
							end
							if not bq.hasControl("RefineKeepWen") then
								bB:AddSlider("RefineKeepWen", {
									Text = "Refine Keep Wen",
									Default = 5000,
									Min = 0,
									Max = 100000,
									Decimals = 0,
									Callback = function(v)
										aH.RefineKeepWen = _tn(v) or 5000
										bj.RefineKeepWen = aH.RefineKeepWen
									end,
								})
							end
							if not bq.hasControl("AutoForge") then
								bB:AddToggle("AutoForge", {
									Text = "Auto Forge Weapons & Armor",
									Default = _F,
									Callback = function(v)
										aH.AutoForge = v == _T
										bj.AutoForge = aH.AutoForge
									end,
								})
							end
							if not bq.hasControl("ForgeWeapons") then
								bB:AddToggle("ForgeWeapons", {
									Text = "Forge Weapons",
									Default = _T,
									Callback = function(v)
										aH.ForgeWeapons = v == _T
										bj.ForgeWeapons = aH.ForgeWeapons
									end,
								})
							end
							if not bq.hasControl("ForgeArmor") then
								bB:AddToggle("ForgeArmor", {
									Text = "Forge Armor",
									Default = _F,
									Callback = function(v)
										aH.ForgeArmor = v == _T
										bj.ForgeArmor = aH.ForgeArmor
									end,
								})
							end
							bB:AddButton({
								Text = "Buy Scraps & Thread",
								Func = function()
									_tks(by.buyScrapsAndThread)
								end,
							})
							bl.CodeStatus = bB:AddLabel("Codes: Checking...")
							if not bq.hasControl("CustomPromoCode") then
								bB:AddInput("CustomPromoCode", {
									Text = "Custom Promo Code",
									Placeholder = "Enter promo code...",
									Default = "",
									Callback = function(v)
										aH.CustomPromoCode = _ts(v or "")
										bj.CustomPromoCode = aH.CustomPromoCode
									end,
								})
							end
							if not bq.hasControl("AutoRedeemCodes") then
								bB:AddToggle("AutoRedeemCodes", {
									Text = "Auto Redeem Promo Codes",
									Default = _F,
									Callback = function(v)
										aH.AutoRedeemCodes = v == _T
										bj.AutoRedeemCodes = aH.AutoRedeemCodes
									end,
								})
							end
							bB:AddButton({
								Text = "Redeem Custom Code",
								Func = function()
									local bC = _ts(aX("CustomPromoCode", bj.CustomPromoCode) or "")
									local ok, bD = bz.redeemSingle(bC)
									bq.notify("Promo Codes", ok and ("Submitted " .. _ts(bD)) or _ts(bD), 3)
								end,
							})
							bB:AddButton({
								Text = "Redeem All Unclaimed Codes",
								Func = function()
									_tks(function()
										local bC = bz.redeemAllUnclaimed()
										bq.notify(
											"Promo Codes",
											bC > 0 and _sf("Submitted %d codes", bC)
												or "All known promo codes already submitted",
											3
										)
									end)
								end,
							})
						end
						local bA =
							{ quests = 0, gathering = 0, training = 0, clans = 0, progression = 0, farms = 0, shop = 0, codes = 0 }
						local function bB(bC, bD, bE, fn)
							if not S or type(S.StepHooks) ~= "table" then
								return
							end
							_tin(S.StepHooks, {
								name = bC,
								fn = function()
									if S.Unloaded or not a9.Active then
										return
									end
									local bF = os.clock()
									if bF - (bA[bE] or 0) < bD then
										return
									end
									bA[bE] = bF
									fn()
								end,
							})
						end
						bB("ProgExt_Quests", 0.45, "quests", bs.step)
						bB("ProgExt_Gathering", 0.65, "gathering", bs.stepGathering)
						bB("ProgExt_Training", 0.4, "training", bt.step)
						bB("ProgExt_Clans", 0.85, "clans", bu.step)
						bB("ProgExt_Progression", 0.75, "progression", bw.step)
						bB("ProgExt_Farms", 0.5, "farms", bx.step)
						bB("ProgExt_Shop", 1.0, "shop", by.step)
						bB("ProgExt_Codes", 3.0, "codes", bz.step)
						if S and type(S.UnloadHooks) == "table" then
							_tin(S.UnloadHooks, function()
								a9.Active = _F
								bj.RedeemingInProgress = _F
								bt.stopTraining()
								ba._zhGinzoTrip = nil
								local bC =
									{ "ProgExt_Gourd", "ProgExt_QuestWatch", "ProgExt_BMWatch", "ProgExt_SoulWatch" }
								for _, ck in _ip(bC) do
									aW(ck)
								end
								table.clear(bo)
							end)
						end
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					if type(aD) ~= "table" then
						return
					end
					local aE = aD.Library
					local aF = aD.Window
					local aG = aD.Tabs or {}
					local S = aD.S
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
					local aH = aD.State or S.State
					local aI = aD.NPC_POSITIONS or {}
					local aJ = aD.BOSS_LIST or {}
					local aK = aD.ESPObjects or {}
					local aL = aD.FrozenMobs or {}
					local aM = aD.DisabledKillBricks or {}
					local function aN(aO)
						if game and type(game.GetService) == "function" then
							local ok, aP = _pc(game.GetService, game, aO)
							if ok then
								return aP
							end
						end
						return nil
					end
					local aO = aD.Players or aN("Players")
					local aP = aD.ReplicatedStorage or aN("ReplicatedStorage")
					local aQ = aD.RunService or aN("RunService")
					local aR = aD.Lighting or aN("Lighting")
					local aS = aD.UserInputService or aN("UserInputService")
					local aT = aD.TeleportService or aN("TeleportService")
					local aU = aD.HttpService or aN("HttpService")
					local aV = aD.VirtualUser or aN("VirtualUser")
					local aW = aD.VirtualInputManager or aN("VirtualInputManager")
					local aX = aN("TweenService")
					local aY = aN("CollectionService")
					local aZ = aN("CoreGui")
					local a0 = aN("StarterGui")
					local a1 = aN("TextChatService")
					local a2 = aN("AssetService")
					local a3 = aN("Stats")
					local a4 = aN("GuiService")
					local a5 = aD.LocalPlayer or (aO and aO.LocalPlayer)
					local a6 = aD.safeCall
						or function(a7, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, a, b, c = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Project_Slayers_2] " .. _ts(a7) .. ": " .. _ts(a))
							end
							return ok, a, b, c
						end
					local a7 = aD.getFlag
						or function(a8, a9)
							if type(aH) == "table" and aH[a8] ~= nil then
								return aH[a8]
							end
							local a_ = aE and aE.Flags or {}
							if a_[a8] ~= nil then
								return a_[a8]
							end
							local ba = aE and aE.Options and aE.Options[a8]
							if type(ba) == "table" and ba.Value ~= nil then
								return ba.Value
							end
							return a9
						end
					local a8 = aD.Connections or S.Connections or {}
					local a9 = aD.clearConnection
						or function(a_)
							local ba = a8[a_]
							if ba then
								_pc(function()
									ba:Disconnect()
								end)
								a8[a_] = nil
							end
						end
					local a_ = aD.clearESPPrefix
						or function(ba)
							if type(ba) ~= "string" then
								return
							end
							for k, bc in _pr(aK) do
								if type(k) == "string" and k:sub(1, #ba) == ba then
									if type(bc) == "table" then
										for _, bd in _pr(bc) do
											_pc(function()
												if type(bd) == "userdata" or type(bd) == "table" then
													if bd.Remove then
														bd:Remove()
													elseif bd.Destroy then
														bd:Destroy()
													end
												end
											end)
										end
									end
									aK[k] = nil
								end
							end
						end
					local ba = aD.findRemote
						or function(bc)
							if not aP then
								return nil
							end
							local bd = aP:FindFirstChild(bc, _T)
							if bd and (bd:IsA("RemoteEvent") or bd:IsA("RemoteFunction")) then
								return bd
							end
							return nil
						end
					local bc = aD.fireRemote
						or function(bd, ...)
							local be = ba(bd)
							if be and be:IsA("RemoteEvent") then
								a6("Remote:" .. bd, be.FireServer, be, ...)
								return _T
							end
							return _F
						end
					local function bd()
						if workspace ~= nil then
							return workspace
						end
						return aN("Workspace")
					end
					local function be()
						local ws = bd()
						return ws and ws.CurrentCamera or nil
					end
					local function bf(bi)
						local bj = bi or a5
						return bj and bj.Character or nil
					end
					local function bi(bj)
						local c = bj or bf()
						if not c then
							return nil
						end
						return c:FindFirstChild("HumanoidRootPart")
							or c.PrimaryPart
							or c:FindFirstChildWhichIsA("BasePart")
					end
					local function bj(bk)
						local c = bk or bf()
						if not c then
							return nil
						end
						return c:FindFirstChildOfClass("Humanoid")
					end
					local function bk(bl)
						local c = bl or bf()
						local h = bj(c)
						local r = bi(c)
						return c ~= nil and c.Parent ~= nil and h ~= nil and h.Health > 0 and r ~= nil
					end
					local function bl(bm, bn, bo, bq)
						if aE and type(aE.Notify) == "function" then
							_pc(
								aE.Notify,
								aE,
								{ Title = bo or "Katalyst", Description = _ts(bm or ""), Time = _tn(bn) or 3, Type = bq }
							)
						end
					end
					local function bm()
						if type(tick) == "function" then
							return tick()
						end
						return os.clock()
					end
					local function bn()
						if type(getgenv) == "function" then
							local ok, bo = _pc(getgenv)
							if ok and type(bo) == "table" then
								return bo
							end
						end
						return _G
					end
					local function bo()
						if type(gethui) == "function" then
							local ok, bq = _pc(gethui)
							if ok and bq then
								return bq
							end
						end
						if aZ then
							local ok = _pc(function()
								local bq = _iw("Folder")
								bq.Parent = aZ
								bq:Destroy()
							end)
							if ok then
								return aZ
							end
						end
						return a5 and a5:FindFirstChildOfClass("PlayerGui") or nil
					end
					local function bq()
						return type(Drawing) == "table" and type(Drawing.new) == "function"
					end
					local function bs(bt, bu)
						if not bq() then
							return nil
						end
						local ok, bw = _pc(Drawing.new, bt)
						if not ok or not bw then
							return nil
						end
						if type(bu) == "table" then
							for k, v in _pr(bu) do
								_pc(function()
									bw[k] = v
								end)
							end
						end
						return bw
					end
					local function bt(bu)
						if not bu then
							return
						end
						if type(bu.Remove) == "function" then
							_pc(bu.Remove, bu)
						elseif type(bu.Destroy) == "function" then
							_pc(bu.Destroy, bu)
						end
					end
					local function bu()
						local bw = bn()
						if type(request) == "function" then
							return request
						end
						if type(syn) == "table" and type(syn.request) == "function" then
							return syn.request
						end
						if type(http) == "table" and type(http.request) == "function" then
							return http.request
						end
						if type(http_request) == "function" then
							return http_request
						end
						if type(fluxus) == "table" and type(fluxus.request) == "function" then
							return fluxus.request
						end
						if type(bw.request) == "function" then
							return bw.request
						end
						return nil
					end
					local function bw(bx)
						if not bx or not bx:IsA("ProximityPrompt") then
							return _F
						end
						if type(fireproximityprompt) == "function" then
							return _pc(fireproximityprompt, bx)
						end
						return _F
					end
					local function bx(by)
						local fn = (type(setclipboard) == "function" and setclipboard)
							or (type(toclipboard) == "function" and toclipboard)
						if type(fn) == "function" then
							return _pc(fn, _ts(by))
						end
						return _F
					end
					local function by(bz)
						if not aE or not aE.Options then
							return _F
						end
						return aE.Options[bz] == nil and (not aE.Toggles or aE.Toggles[bz] == nil)
					end
					local bz = aD.VisualsExt or {}
					aD.VisualsExt = bz
					local M5 = S.State.Mod05
						or {
							Conns = {},
							Tasks = {},
							StartClock = os.clock(),
							TravelOwner = nil,
							TravelActive = _F,
							GlideTweens = {},
							SavedCollide = {},
							SavedKillBricks = {},
							SavedFallHeight = nil,
							FlyBV = nil,
							FlyBG = nil,
							BunnyConn = nil,
							JumpFixConn = nil,
							JumpFixCharConn = nil,
							ClickTPConn = nil,
							SpinAngle = 0,
							NoAnimsCharConn = nil,
							SitActive = _F,
							FreezeActive = _F,
							FreezeCFrame = nil,
							SkyHealing = _F,
							SkyHealOrigin = nil,
							LastRetreatAt = 0,
							DeathConn = nil,
							DeathRespawnConn = nil,
							PlayerEsp = {},
							WorldEsp = {},
							WorldTracked = {},
							WorldWatchConns = {},
							OwnershipHighlights = {},
							SavedLighting = {},
							SavedPostEffects = {},
							SavedAtmospheres = {},
							SavedXRay = {},
							SavedHideMap = {},
							SavedHidePlayers = {},
							SavedQuality = nil,
							SavedTerrain = {},
							SavedPotatoInsts = {},
							Freecam = { active = _F, yaw = 0, pitch = 0, speed = 60, sens = 0.3, cframe = nil, wheelConn = nil, anchored = _F },
							Spectate = { active = _F, targetName = nil, charConn = nil },
							AntiKickHooked = _F,
							AntiKickOrig = nil,
							ModAlerted = {},
							LegacyAlerted = {},
							KickTimerStart = nil,
							HopTimerStart = nil,
							RecentServers = {},
							SavedSpots = {},
							AfkGui = nil,
							LastAfkPulse = 0,
							ChatLogConns = {},
							JoinLeaveConns = {},
							LightingChildConn = nil,
							NoCutsceneConn = nil,
							SavedCutsceneChar = {},
							ButtonsAdded = {},
						}
					S.State.Mod05 = M5
					local function bA(bB, bC)
						if bB then
							_tin(bC or M5.Conns, bB)
						end
						return bB
					end
					local function bB(bC)
						if type(bC) ~= "table" then
							return
						end
						for i = #bC, 1, -1 do
							local c = bC[i]
							bC[i] = nil
							if c and type(c.Disconnect) == "function" then
								_pc(c.Disconnect, c)
							end
						end
					end
					local function bC(bD)
						local th = M5.Tasks[bD]
						if th then
							M5.Tasks[bD] = nil
							if type(task) == "table" and type(task.cancel) == "function" then
								_pc(task.cancel, th)
							end
						end
					end
					local function bD(bE)
						local bF = _mx(0, _mf(_tn(bE) or 0))
						if bF < 60 then
							return _ts(bF) .. "s"
						elseif bF < 3600 then
							return _sf("%dm %02ds", _mf(bF / 60), bF % 60)
						end
						return _sf("%dh %02dm", _mf(bF / 3600), _mf((bF % 3600) / 60))
					end
					local bE = bz.Travel or {}
					local bF = bz.Movement or {}
					bz.Travel = bE
					bz.Movement = bF
					do
						local function bG(bH)
							if _tf(bH) == "CFrame" then
								return bH
							elseif _tf(bH) == "Vector3" then
								return _cf(bH)
							elseif _tf(bH) == "Instance" then
								if bH:IsA("BasePart") then
									return bH.CFrame
								elseif bH:IsA("Model") then
									local r = bH:FindFirstChild("HumanoidRootPart") or bH.PrimaryPart
									if r and r:IsA("BasePart") then
										return r.CFrame
									end
									local ok, bI = _pc(bH.GetPivot, bH)
									if ok and _tf(bI) == "CFrame" then
										return bI
									end
								elseif bH:IsA("Attachment") then
									return bH.WorldCFrame
								else
									local p = bH:FindFirstChildWhichIsA("BasePart", _T)
									if p then
										return p.CFrame
									end
								end
							end
							return nil
						end
						function bE.own(bH)
							M5.TravelOwner = bH
							M5.TravelActive = _T
						end
						function bE.release(bH)
							if bH == nil or M5.TravelOwner == bH then
								M5.TravelOwner = nil
								M5.TravelActive = _F
							end
						end
						function bE.stream(bH)
							local cf = bG(bH)
							if not cf or not a5 then
								return _F
							end
							if type(a5.RequestStreamAroundAsync) == "function" then
								_pc(a5.RequestStreamAroundAsync, a5, cf.Position)
								return _T
							end
							return _F
						end
						function bE.stop()
							for i = #M5.GlideTweens, 1, -1 do
								local tw = M5.GlideTweens[i]
								M5.GlideTweens[i] = nil
								if tw and type(tw.Cancel) == "function" then
									_pc(tw.Cancel, tw)
								end
							end
							M5.TravelActive = _F
						end
						function bE.to(bH, bI)
							local cf = bG(bH)
							local bJ = bi()
							if not cf or not bJ then
								return _F
							end
							bI = type(bI) == "table" and bI or {}
							if bI.stream ~= _F then
								bE.stream(cf)
							end
							if type(bI.cancel) == "function" and bI.cancel() then
								return _F
							end
							bJ.CFrame = cf
							bJ.AssemblyLinearVelocity = _V3.zero
							bJ.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bE.aim(bH, bI)
							local cf = bG(bH)
							local bJ = bi()
							if not cf or not bJ then
								return _F
							end
							if bI then
								M5.TravelOwner = bI
							end
							bJ.CFrame = cf
							bJ.AssemblyLinearVelocity = _V3.zero
							bJ.AssemblyAngularVelocity = _V3.zero
							return _T
						end
						function bE.glide(bH, bI, bJ)
							local cf = bG(bH)
							local bK = bi()
							if not cf or not bK then
								return _F
							end
							bJ = type(bJ) == "table" and bJ or {}
							bE.stream(cf)
							local bL = (bK.Position - cf.Position).Magnitude
							local bM = _mx(_tn(bI) or _tn(a7("TweenSpeed", 140)) or 140, 20)
							if bL <= 60 or not aX then
								return bE.to(cf, bJ)
							end
							local bN = _mc(bL / bM, 0.08, 25)
							local bO = bK.Anchored
							local tw = aX:Create(
								bK,
								_tw(bN, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
								{ CFrame = cf }
							)
							_tin(M5.GlideTweens, tw)
							local bP = _F
							local bQ = _F
							local bR = tw.Completed:Connect(function()
								bP = _T
							end)
							tw:Play()
							while not bP and not S.Unloaded do
								if type(bJ.cancel) == "function" and bJ.cancel() then
									bQ = _T
									_pc(tw.Cancel, tw)
									break
								end
								if bJ.flag and not a7(bJ.flag, _F) then
									bQ = _T
									_pc(tw.Cancel, tw)
									break
								end
								if not bK or not bK.Parent then
									bQ = _T
									break
								end
								bK.AssemblyLinearVelocity = _V3.zero
								_tkw(0.05)
							end
							if bR and bR.Disconnect then
								_pc(bR.Disconnect, bR)
							end
							if bK and bK.Parent then
								bK.Anchored = bO
								bK.AssemblyLinearVelocity = _V3.zero
							end
							return not bQ
						end
						function bF.setSpeed(bH, bI)
							aH.Speedhack = bH == _T
							a9("Speedhack")
							if bI ~= nil then
								aH.SpeedhackSpeed = _mc(_tn(bI) or 38, 16, 250)
							end
							local bJ = bj()
							if aH.Speedhack then
								if bJ then
									if M5.SavedWalkSpeed == nil then
										M5.SavedWalkSpeed = bJ.WalkSpeed
									end
									bJ.WalkSpeed = aH.SpeedhackSpeed or 38
								end
							else
								if bJ then
									bJ.WalkSpeed = M5.SavedWalkSpeed or 16
								end
								M5.SavedWalkSpeed = nil
							end
						end
						local function bH(bI)
							if bI then
								local bv = bI:FindFirstChild("_KH_FlyBV")
								if bv then
									_pc(bv.Destroy, bv)
								end
								local bg = bI:FindFirstChild("_KH_FlyBG")
								if bg then
									_pc(bg.Destroy, bg)
								end
							end
							if M5.FlyBV then
								_pc(M5.FlyBV.Destroy, M5.FlyBV)
								M5.FlyBV = nil
							end
							if M5.FlyBG then
								_pc(M5.FlyBG.Destroy, M5.FlyBG)
								M5.FlyBG = nil
							end
						end
						function bF.setFly(bI, bJ)
							aH.Fly = bI == _T
							a9("Fly")
							if bJ ~= nil then
								aH.FlySpeed = _mc(_tn(bJ) or 80, 10, 350)
							end
							local bK = bn()
							if not aH.Fly then
								bK._QD_flyFrame = nil
								bH(bi())
								return
							end
							bK._QD_flyFrame = _T
						end
						function bF.stepFly()
							if not aH.Fly or M5.Freecam.active then
								if M5.FlyBV or M5.FlyBG then
									bH(bi())
								end
								return
							end
							local bI = bi()
							local bJ = be()
							local bK = bj()
							if not bI or not bJ then
								return
							end
							local bv = bI:FindFirstChild("_KH_FlyBV")
							if not bv then
								bv = _iw("BodyVelocity")
								bv.Name = "_KH_FlyBV"
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.P = 1250
								bv.Parent = bI
							end
							M5.FlyBV = bv
							local bg = bI:FindFirstChild("_KH_FlyBG")
							if not bg then
								bg = _iw("BodyGyro")
								bg.Name = "_KH_FlyBG"
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9000
								bg.Parent = bI
							end
							M5.FlyBG = bg
							bg.CFrame = bJ.CFrame
							local bL = _V3.zero
							if aS then
								if aS:IsKeyDown(Enum.KeyCode.W) then
									bL += bJ.CFrame.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.S) then
									bL -= bJ.CFrame.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.D) then
									bL += bJ.CFrame.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.A) then
									bL -= bJ.CFrame.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.Space) then
									bL += _V3.yAxis
								end
								if aS:IsKeyDown(Enum.KeyCode.LeftControl) then
									bL -= _V3.yAxis
								end
							end
							if bL.Magnitude == 0 and bK and bK.MoveDirection.Magnitude > 0 then
								bL = bK.MoveDirection
							end
							local bM = _tn(aH.FlySpeed) or 80
							if aS and aS:IsKeyDown(Enum.KeyCode.LeftShift) then
								bM = bM * 1.4
							end
							bv.Velocity = bL.Magnitude > 0 and (bL.Unit * bM) or _V3.zero
						end
						function bF.setNoclip(bI)
							aH.Noclip = bI == _T
							a9("Noclip")
							if not aH.Noclip then
								for bJ, bK in _pr(M5.SavedCollide) do
									if bJ and bJ.Parent and bJ:IsA("BasePart") then
										bJ.CanCollide = bK
									end
								end
								table.clear(M5.SavedCollide)
							end
						end
						function bF.stepNoclip()
							if not aH.Noclip and not M5.TravelActive then
								return
							end
							local bI = bf()
							if not bI then
								return
							end
							for _, p in _ip(bI:GetDescendants()) do
								if p:IsA("BasePart") then
									if aH.Noclip and M5.SavedCollide[p] == nil then
										M5.SavedCollide[p] = p.CanCollide
									end
									if p.CanCollide then
										p.CanCollide = _F
									end
								end
							end
						end
						function bF.setInfiniteJump(bI, bJ)
							aH.InfiniteJump = bI == _T
							a9("InfiniteJump")
							if bJ ~= nil then
								aH.InfiniteJumpHeight = _mc(_tn(bJ) or 55, 20, 200)
							end
							if aH.InfiniteJump and aS and aS.JumpRequest then
								local bK = aS.JumpRequest:Connect(function()
									if not aH.InfiniteJump or S.Unloaded then
										return
									end
									local r = bi()
									if r then
										local v = r.AssemblyLinearVelocity
										r.AssemblyLinearVelocity = _vn(v.X, _tn(aH.InfiniteJumpHeight) or 55, v.Z)
									end
								end)
								bA(bK)
								M5.InfJumpConn = bK
							elseif M5.InfJumpConn then
								_pc(M5.InfJumpConn.Disconnect, M5.InfJumpConn)
								M5.InfJumpConn = nil
							end
						end
						function bF.setBunnyHop(bI)
							aH.BunnyHop = bI == _T
							if M5.BunnyConn then
								_pc(M5.BunnyConn.Disconnect, M5.BunnyConn)
								M5.BunnyConn = nil
							end
							if not aH.BunnyHop or not aQ then
								return
							end
							M5.BunnyConn = bA(aQ.Heartbeat:Connect(function()
								if not aH.BunnyHop or S.Unloaded then
									return
								end
								local bJ = bj()
								if bJ and bJ.MoveDirection.Magnitude > 0.05 then
									local st = bJ:GetState()
									if
										st == Enum.HumanoidStateType.Running
										or st == Enum.HumanoidStateType.RunningNoPhysics
										or st == Enum.HumanoidStateType.Landed
									then
										bJ:ChangeState(Enum.HumanoidStateType.Jumping)
									end
								end
							end))
						end
						function bF.setJumpFix(bI)
							aH.JumpFix = bI == _T
							if M5.JumpFixConn then
								_pc(M5.JumpFixConn.Disconnect, M5.JumpFixConn)
								M5.JumpFixConn = nil
							end
							if M5.JumpFixCharConn then
								_pc(M5.JumpFixCharConn.Disconnect, M5.JumpFixCharConn)
								M5.JumpFixCharConn = nil
							end
							if not aH.JumpFix then
								return
							end
							local function bJ(bK)
								if not bK then
									return
								end
								_pc(bK.SetStateEnabled, bK, Enum.HumanoidStateType.Jumping, _T)
								if bK.JumpPower <= 0 then
									bK.JumpPower = 50
								end
								if bK.JumpHeight <= 0 then
									bK.JumpHeight = 7.2
								end
							end
							bJ(bj())
							if a5 then
								M5.JumpFixCharConn = bA(a5.CharacterAdded:Connect(function(ch)
									if aH.JumpFix and not S.Unloaded then
										local h = ch:WaitForChild("Humanoid", 5)
										if h then
											bJ(h)
										end
									end
								end))
							end
							if aQ then
								M5.JumpFixConn = bA(aQ.Heartbeat:Connect(function()
									if aH.JumpFix and not S.Unloaded then
										bJ(bj())
									end
								end))
							end
						end
						function bF.setInfClimb(bI)
							aH.InfClimb = bI == _T
						end
						function bF.setInfHorseStamina(bI)
							aH.InfHorseStamina = bI == _T
						end
						function bF.setNoDrown(bI)
							aH.NoDrown = bI == _T
						end
						local function bI(bJ)
							if not bJ or not bJ:IsA("BasePart") then
								return _F
							end
							local bK = _slw(bJ.Name)
							if
								bK:find("kill", 1, _T)
								or bK:find("void", 1, _T)
								or bK:find("lava", 1, _T)
								or bK:find("acid", 1, _T)
								or bK:find("death", 1, _T)
							then
								return _T
							end
							if bJ:GetAttribute("KillBrick") or bJ:GetAttribute("DamagePart") then
								return _T
							end
							return _F
						end
						function bF.setNoKillbricks(bJ)
							aH.NoKillbricks = bJ == _T
							local ws = bd()
							if aH.NoKillbricks then
								if ws then
									if M5.SavedFallHeight == nil then
										M5.SavedFallHeight = ws.FallenPartsDestroyHeight
									end
									_pc(function()
										ws.FallenPartsDestroyHeight = -1e9
									end)
									for _, bK in _ip(ws:GetDescendants()) do
										if bI(bK) then
											if M5.SavedKillBricks[bK] == nil then
												M5.SavedKillBricks[bK] = bK.CanTouch
											end
											aM[bK] = M5.SavedKillBricks[bK]
											bK.CanTouch = _F
										end
									end
									if not M5.KillBrickConn then
										M5.KillBrickConn = bA(ws.DescendantAdded:Connect(function(bK)
											if aH.NoKillbricks and not S.Unloaded and bI(bK) then
												task.defer(function()
													if bK and bK.Parent and aH.NoKillbricks then
														if M5.SavedKillBricks[bK] == nil then
															M5.SavedKillBricks[bK] = bK.CanTouch
														end
														aM[bK] = M5.SavedKillBricks[bK]
														bK.CanTouch = _F
													end
												end)
											end
										end))
									end
								end
							else
								if M5.KillBrickConn then
									_pc(M5.KillBrickConn.Disconnect, M5.KillBrickConn)
									M5.KillBrickConn = nil
								end
								for p, bK in _pr(M5.SavedKillBricks) do
									if p and p.Parent and p:IsA("BasePart") then
										p.CanTouch = bK ~= _F
									end
								end
								table.clear(M5.SavedKillBricks)
								table.clear(aM)
								if ws and M5.SavedFallHeight ~= nil then
									_pc(function()
										ws.FallenPartsDestroyHeight = M5.SavedFallHeight
									end)
									M5.SavedFallHeight = nil
								end
							end
						end
						function bF.setFreeze(bJ)
							M5.FreezeActive = bJ == _T
							aH.FreezeChar = M5.FreezeActive
							local bK = bi()
							if bK then
								bK.Anchored = M5.FreezeActive
								M5.FreezeCFrame = M5.FreezeActive and bK.CFrame or nil
							else
								M5.FreezeCFrame = nil
							end
						end
						function bF.setSit(bJ)
							M5.SitActive = bJ == _T
							aH.SitPlayer = M5.SitActive
							local bK = bj()
							if bK then
								bK.Sit = M5.SitActive
							end
						end
						function bF.setSpin(bJ, bK)
							aH.SpinPlayer = bJ == _T
							if bK ~= nil then
								aH.SpinSpeed = _tn(bK) or 15
							end
						end
						function bF.setNoAnims(bJ)
							aH.NoAnims = bJ == _T
							if M5.NoAnimsCharConn then
								_pc(M5.NoAnimsCharConn.Disconnect, M5.NoAnimsCharConn)
								M5.NoAnimsCharConn = nil
							end
							local function bK(bL)
								local bM = bj(bL)
								if not bM then
									return
								end
								local ok, bN = _pc(bM.GetPlayingAnimationTracks, bM)
								if ok and type(bN) == "table" then
									for _, tr in _ip(bN) do
										_pc(tr.Stop, tr, 0)
									end
								end
								local bO = bL and bL:FindFirstChild("Animate")
								if bO and bO:IsA("LocalScript") then
									bO.Disabled = aH.NoAnims
								end
							end
							bK(bf())
							if aH.NoAnims and a5 then
								M5.NoAnimsCharConn = bA(a5.CharacterAdded:Connect(function(ch)
									if aH.NoAnims and not S.Unloaded then
										_tkw(0.2)
										bK(ch)
									end
								end))
							end
						end
						function bF.setAnimSpeed(bJ, bK)
							aH.AnimSpeed = bJ == _T
							if bK ~= nil then
								aH.AnimSpeedSlider = _mc(_tn(bK) or 1.5, 0.1, 6)
							end
							local bL = bj()
							if bL then
								local ok, bM = _pc(bL.GetPlayingAnimationTracks, bL)
								if ok and type(bM) == "table" then
									local bN = aH.AnimSpeed and (_tn(aH.AnimSpeedSlider) or 1.5) or 1
									for _, tr in _ip(bM) do
										_pc(tr.AdjustSpeed, tr, bN)
									end
								end
							end
						end
						function bF.setClickTP(bJ)
							aH.ClickTP = bJ == _T
							if M5.ClickTPConn then
								_pc(M5.ClickTPConn.Disconnect, M5.ClickTPConn)
								M5.ClickTPConn = nil
							end
							if not aH.ClickTP or not aS then
								return
							end
							M5.ClickTPConn = bA(aS.InputBegan:Connect(function(bK, bL)
								if bL or S.Unloaded or not aH.ClickTP then
									return
								end
								if bK.UserInputType ~= Enum.UserInputType.MouseButton2 then
									return
								end
								local bM = be()
								local bN = bi()
								local ws = bd()
								if not bM or not bN or not ws then
									return
								end
								local bO = aS:GetMouseLocation()
								local bP = bM:ViewportPointToRay(bO.X, bO.Y)
								local bQ = _RP.new()
								bQ.FilterType = Enum.RaycastFilterType.Exclude
								local bR = bf()
								bQ.FilterDescendantsInstances = bR and { bR } or {}
								local bS = ws:Raycast(bP.Origin, bP.Direction * 2500, bQ)
								if bS and bS.Position then
									bE.to(_cf(bS.Position + _vn(0, 3.5, 0)))
								end
							end))
						end
						function bF.step(dt)
							if S.Unloaded then
								return
							end
							local bJ = bf()
							local bK = bi(bJ)
							local bL = bj(bJ)
							if aH.Speedhack and bL then
								local bM = _tn(aH.SpeedhackSpeed) or 38
								if bL.WalkSpeed ~= bM then
									bL.WalkSpeed = bM
								end
							elseif aH.NoSlow and bL and bL.WalkSpeed < 16 then
								bL.WalkSpeed = 16
							end
							if M5.FreezeActive and bK then
								bK.Anchored = _T
								bK.AssemblyLinearVelocity = _V3.zero
								if M5.FreezeCFrame and (bK.Position - M5.FreezeCFrame.Position).Magnitude > 1 then
									bK.CFrame = M5.FreezeCFrame
								end
							end
							if M5.SitActive and bL and not bL.Sit then
								bL.Sit = _T
							end
							if aH.SpinPlayer and bK and not M5.FreezeActive then
								local bM = _tn(aH.SpinSpeed) or 15
								M5.SpinAngle = (M5.SpinAngle + bM * (dt or 0.016) * 60) % 360
								bK.CFrame = _cf(bK.Position) * _ca(0, _mr(M5.SpinAngle), 0)
							end
							if aH.InfClimb and bJ then
								bJ:SetAttribute("MaxClimbTime", 9999)
								bJ:SetAttribute("ClimbStamina", 100)
								local bM = bJ:FindFirstChild("ClimbTime") or bJ:FindFirstChild("ClimbStamina")
								if bM and bM:IsA("NumberValue") then
									bM.Value = 100
								end
							end
							if aH.NoDrown and bJ then
								bJ:SetAttribute("Drowning", _F)
								bJ:SetAttribute("Breath", 100)
								local bM = bJ:FindFirstChild("Breath") or bJ:FindFirstChild("Oxygen")
								if bM and bM:IsA("NumberValue") then
									bM.Value = 100
								end
								if a5 then
									a5:SetAttribute("Breath", 100)
								end
							end
							if aH.InfHorseStamina then
								local ws = bd()
								local bM = ws and (ws:FindFirstChild("Horses") or ws:FindFirstChild("Mounts"))
								if bM and a5 then
									for _, h in _ip(bM:GetChildren()) do
										if h:GetAttribute("Owner") == a5.Name or h.Name:find(a5.Name, 1, _T) then
											h:SetAttribute("Stamina", 100)
											local st = h:FindFirstChild("Stamina")
											if st and st:IsA("NumberValue") then
												st.Value = 100
											end
										end
									end
								end
								if bJ then
									bJ:SetAttribute("HorseStamina", 100)
								end
							end
							if aH.NoAnims and bL then
								local ok, bM = _pc(bL.GetPlayingAnimationTracks, bL)
								if ok and type(bM) == "table" then
									for _, tr in _ip(bM) do
										_pc(tr.Stop, tr, 0)
									end
								end
							elseif aH.AnimSpeed and bL then
								local ok, bM = _pc(bL.GetPlayingAnimationTracks, bL)
								if ok and type(bM) == "table" then
									local bN = _tn(aH.AnimSpeedSlider) or 1.5
									for _, tr in _ip(bM) do
										if tr.Speed ~= bN then
											_pc(tr.AdjustSpeed, tr, bN)
										end
									end
								end
							end
							bF.stepNoclip()
						end
						function bF.renderStep()
							if S.Unloaded then
								return
							end
							bF.stepFly()
						end
						function bF.restoreAll()
							bE.stop()
							bF.setSpeed(_F)
							bF.setFly(_F)
							bF.setNoclip(_F)
							bF.setInfiniteJump(_F)
							bF.setBunnyHop(_F)
							bF.setJumpFix(_F)
							bF.setInfClimb(_F)
							bF.setInfHorseStamina(_F)
							bF.setNoDrown(_F)
							bF.setNoKillbricks(_F)
							bF.setFreeze(_F)
							bF.setSit(_F)
							bF.setSpin(_F)
							bF.setNoAnims(_F)
							bF.setAnimSpeed(_F)
							bF.setClickTP(_F)
						end
					end
					local bG = bz.Safety or {}
					bz.Safety = bG
					do
						local function bH()
							local bp = a5 and a5:FindFirstChild("Backpack")
							local bI = bf()
							for _, bJ in _ip({ bI, bp }) do
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										if bK:IsA("Tool") then
											local ln = _slw(bK.Name)
											if
												ln:find("health potion", 1, _T)
												or ln:find("health elixir", 1, _T)
												or ln:find("potion", 1, _T)
											then
												local bL = bK:FindFirstChild("Amount")
												if not bL or not bL:IsA("NumberValue") or bL.Value > 0 then
													return bK
												end
											end
										end
									end
								end
							end
							return nil
						end
						function bG.stepSkyHeal()
							local bI = aH.SkyHeal or (_tn(aH._skyHealAuto) or 0) > 0
							if not bI or aH.BossFarm then
								if M5.SkyHealing then
									M5.SkyHealing = _F
									aH._skyHealing = _F
									local bJ = bi()
									if bJ then
										bJ.Anchored = _F
										if M5.SkyHealOrigin then
											bE.to(M5.SkyHealOrigin)
										end
									end
									M5.SkyHealOrigin = nil
								end
								return
							end
							local bJ = bj()
							local bK = bi()
							if not bJ or not bK or bJ.MaxHealth <= 0 or bJ.Health <= 0 then
								return
							end
							local bL = (bJ.Health / bJ.MaxHealth) * 100
							local bM = _tn(aH.SkyHealPct) or 30
							local bN = _mn(95, bM + 35)
							if not M5.SkyHealing and bL <= bM then
								M5.SkyHealing = _T
								aH._skyHealing = _T
								M5.SkyHealOrigin = bK.CFrame
								bK.CFrame = bK.CFrame + _vn(0, 90, 0)
								bK.AssemblyLinearVelocity = _V3.zero
								bK.Anchored = _T
								bl("Low HP, floating up to heal", 2.5, "Sky Heal")
								local bO = bH()
								if bO and bJ then
									_pc(function()
										bJ:EquipTool(bO)
										bO:Activate()
									end)
								end
							elseif M5.SkyHealing then
								if bL >= bN then
									M5.SkyHealing = _F
									aH._skyHealing = _F
									bK.Anchored = _F
									if M5.SkyHealOrigin then
										bE.to(M5.SkyHealOrigin)
									end
									M5.SkyHealOrigin = nil
									bl("Healed, dropping back down", 2, "Sky Heal")
								else
									bK.Anchored = _T
									bK.AssemblyLinearVelocity = _V3.zero
								end
							end
						end
						function bG.setRetreatSpot()
							local bI = bi()
							if not bI then
								bl("No character root found", 3, "Retreat")
								return _F
							end
							aH.RetreatSpot = bI.CFrame
							local p = bI.Position
							bl(_sf("Retreat set: %.0f, %.0f, %.0f", p.X, p.Y, p.Z), 3, "Retreat")
							return _T
						end
						function bG.clearRetreatSpot()
							aH.RetreatSpot = nil
							bl("Retreat position cleared", 3, "Retreat")
						end
						function bG.stepAutoRetreat()
							if not aH.AutoRetreat or not aH.RetreatSpot then
								return
							end
							local bI = bj()
							local bJ = bi()
							if not bI or not bJ or bI.MaxHealth <= 0 or bI.Health <= 0 then
								return
							end
							local bK = (bI.Health / bI.MaxHealth) * 100
							local bL = _tn(aH.RetreatHP) or 25
							if bK <= bL and (bm() - M5.LastRetreatAt) > 5 then
								M5.LastRetreatAt = bm()
								bE.to(aH.RetreatSpot)
								bl("Retreated to saved position!", 3, "Auto Retreat")
							end
						end
						function bG.bindDeathRecovery(bI)
							aH.TPOnDeath = bI == _T
							if M5.DeathConn then
								_pc(M5.DeathConn.Disconnect, M5.DeathConn)
								M5.DeathConn = nil
							end
							if M5.DeathRespawnConn then
								_pc(M5.DeathRespawnConn.Disconnect, M5.DeathRespawnConn)
								M5.DeathRespawnConn = nil
							end
							if not aH.TPOnDeath or not a5 then
								return
							end
							local function bJ(ch)
								local bK = ch and ch:WaitForChild("Humanoid", 5)
								if bK then
									if M5.DeathConn then
										_pc(M5.DeathConn.Disconnect, M5.DeathConn)
									end
									M5.DeathConn = bA(bK.Died:Connect(function()
										local r = bi(ch)
										if r then
											aH.DeathSpot = r.CFrame
										end
									end))
								end
							end
							if a5.Character then
								_tks(bJ, a5.Character)
							end
							M5.DeathRespawnConn = bA(a5.CharacterAdded:Connect(function(ch)
								if not aH.TPOnDeath or S.Unloaded then
									return
								end
								_tks(bJ, ch)
								if aH.DeathSpot then
									local bK = ch:WaitForChild("HumanoidRootPart", 8)
									if bK then
										_tkw(0.4)
										bE.to(aH.DeathSpot)
										bl("Teleported back to death spot", 3, "TP On Death")
									end
								end
							end))
						end
						function bG.saveRejoinSpot()
							local bI = bi()
							if not bI or type(writefile) ~= "function" or not aU then
								return _F
							end
							local cf = bI.CFrame
							local bJ = { placeId = game.PlaceId, pos = { cf.X, cf.Y, cf.Z }, ts = os.time() }
							local ok = _pc(writefile, "KatalystHub/ProjectSlayers2/rejoin_spot.json", aU:JSONEncode(bJ))
							return ok
						end
						function bG.tryRestoreRejoinSpot()
							if type(isfile) ~= "function" or type(readfile) ~= "function" or not aU then
								return _F
							end
							local bI = "KatalystHub/ProjectSlayers2/rejoin_spot.json"
							if not isfile(bI) then
								return _F
							end
							local ok, bJ = _pc(readfile, bI)
							if ok and type(bJ) == "string" then
								local bK, bL = _pc(aU.JSONDecode, aU, bJ)
								if
									bK
									and type(bL) == "table"
									and bL.placeId == game.PlaceId
									and type(bL.pos) == "table"
									and #bL.pos == 3
								then
									if type(delfile) == "function" then
										_pc(delfile, bI)
									end
									_tks(function()
										local bM = os.clock() + 15
										while os.clock() < bM and not bk() do
											_tkw(0.25)
										end
										if bk() then
											bE.to(_cf(bL.pos[1], bL.pos[2], bL.pos[3]))
											bl("Returned to saved spot after rejoin", 3, "Rejoin Spot")
										end
									end)
									return _T
								end
							end
							return _F
						end
					end
					local bH = bz.Teleports or {}
					bz.Teleports = bH
					do
						bH.PLACES = {
							{ Name = "Mistfall Harbor", Pos = _vn(-525, 1245, -1105), Keywords = { "mistfall", "harbor" } },
							{ Name = "Mistfall Harbor Docks", Pos = _vn(-390, 1228, -915), Keywords = { "docks", "dock" } },
							{ Name = "Mistfall Harbor Town", Pos = _vn(-620, 1246, -1140), Keywords = { "town", "ginzo" } },
							{ Name = "Lanternrest Village", Pos = _vn(540.5, 1121, -1023.5), Keywords = {
								"lanternrest",
							} },
							{ Name = "Hidden Mist Village", Pos = _vn(-1085, 1265, -420), Keywords = { "hidden mist" } },
							{ Name = "Butterfly Estate", Pos = _vn(125, 1240, -1480), Keywords = {
								"butterfly",
								"estate",
								"shiori",
							} },
							{ Name = "Windy Peak", Pos = _vn(-1250, 1480, 720), Keywords = { "windy", "peak" } },
							{ Name = "Yeti Berg", Pos = _vn(-1606, 1011, 1143), Keywords = {
								"yeti",
								"berg",
								"ouwigahara",
							} },
							{
								Name = "Ouwigahara Portal",
								Pos = _vn(-1606, 1011, 1143),
								Keywords = { "ouwigaharapromptpad", "ouwigahara" },
							},
							{ Name = "Rimecoil Cavern", Pos = _vn(-1420, 1020, 950), Keywords = { "rimecoil" } },
							{ Name = "Veilfall Cavern", Pos = _vn(-860, 1180, 410), Keywords = { "veilfall" } },
							{ Name = "Watcher's Patch", Pos = _vn(-210, 1230, -490), Keywords = { "watcher" } },
							{ Name = "Seasons Crossing", Pos = _vn(310, 1190, -640), Keywords = { "seasons" } },
							{ Name = "Drowned Ledge", Pos = _vn(-470, 1210, -760), Keywords = { "drowned", "isao" } },
							{ Name = "Forest", Pos = _vn(-680, 1240, -680), Keywords = { "forest" } },
							{ Name = "Chest Mounds", Pos = _vn(-1510, 1030, 1050), Keywords = {
								"chest mounds",
								"mounds",
							} },
						}
						bH.TRAINERS = {
							"Flame Trainer Rengu",
							"Insect Trainer Shinora",
							"Serpent Trainer Obari",
							"Sound Trainer Tengai",
							"Stone Trainer Gyorei",
							"Thunder Trainer Zentaro",
							"Water Trainer Urokodaki",
							"Wind Trainer Saneri",
							"Soryu Expert Kazuma",
						}
						bH.KNOWN_PLACES = {
							{ Name = "Main World (16205713724)", PlaceId = 16205713724 },
							{ Name = "Main Menu / Lobby (17047024836)", PlaceId = 17047024836 },
							{ Name = "Final Selection / Subplace (75556147183481)", PlaceId = 75556147183481 },
							{ Name = "Minigames / Training (109676363279588)", PlaceId = 109676363279588 },
							{ Name = "Ouwigahara Dungeon (136406881576517)", PlaceId = 136406881576517 },
						}
						function bH.getClosestPlaceName(bI)
							if _tf(bI) ~= "Vector3" then
								return "?"
							end
							local bJ = math.huge
							local bK = "?"
							for _, pl in _ip(bH.PLACES) do
								local d = (pl.Pos - bI).Magnitude
								if d < bJ then
									bJ = d
									bK = pl.Name
								end
							end
							return bK
						end
						function bH.findLiveObjectByKeywords(bI, bJ)
							local ws = bd()
							if not ws then
								return nil
							end
							for _, bK in _ip(bJ or { "StationaryNpcs", "ActiveNpcs", "NPCs", "Regions", "Map" }) do
								local bL = ws:FindFirstChild(bK)
								if bL then
									for _, bM in _ip(bL:GetChildren()) do
										local ln = _slw(bM.Name)
										for _, kw in _ip(bI) do
											if ln:find(_slw(kw), 1, _T) then
												return bM
											end
										end
									end
								end
							end
							return nil
						end
						function bH.findNPCInstance(bI)
							local ws = bd()
							if not ws or type(bI) ~= "string" or bI == "" then
								return nil
							end
							local bJ = _slw(bI)
							for _, bK in _ip({ "StationaryNpcs", "ActiveNpcs", "NPCs", "Npcs", "Shops" }) do
								local bL = ws:FindFirstChild(bK)
								if bL then
									local bM = bL:FindFirstChild(bI)
									if bM then
										return bM
									end
									for _, bN in _ip(bL:GetChildren()) do
										local ln = _slw(bN.Name)
										local bO = _ts(bN:GetAttribute("NpcName") or bN:GetAttribute("NPCID") or "")
										if ln:find(bJ, 1, _T) or _slw(bO):find(bJ, 1, _T) then
											return bN
										end
									end
								end
							end
							for _, bK in _ip(ws:GetDescendants()) do
								if (bK:IsA("Model") or bK:IsA("BasePart")) and _slw(bK.Name):find(bJ, 1, _T) then
									if not (aO and aO:GetPlayerFromCharacter(bK)) then
										return bK
									end
								end
							end
							return nil
						end
						function bH.getAllNPCNames()
							local bI = {}
							local bJ = {}
							local function bK(n)
								if type(n) == "string" and n ~= "" and not bI[n] then
									bI[n] = _T
									_tin(bJ, n)
								end
							end
							for k in _pr(aI) do
								bK(k)
							end
							for _, n in _ip({
								"Blacksmith Togane",
								"Ginzo",
								"Shiori",
								"Fisherman Jeso",
								"Nori",
								"Dock Master Sofen",
								"Isao",
								"Estate Worker Niko",
								"Shrine Messenger Akio",
								"Lamplighter Isamu",
								"Winter Store Rep Lynx",
								"Shady Individual Rooyi",
								"Wounded Slayer Tomoi",
								"Black Marketer",
								"Muzan",
							}) do
								bK(n)
							end
							local ws = bd()
							if ws then
								for _, bL in _ip({ "StationaryNpcs", "ActiveNpcs", "NPCs" }) do
									local f = ws:FindFirstChild(bL)
									if f then
										for _, ch in _ip(f:GetChildren()) do
											bK(ch.Name)
										end
									end
								end
							end
							table.sort(bJ)
							return bJ
						end
						function bH.resolvePositionString(bI)
							if type(bI) ~= "string" or bI == "" then
								return nil
							end
							local x, y, z = bI:match("^%s*([%-%.%d]+)%s*[,%s]%s*([%-%.%d]+)%s*[,%s]%s*([%-%.%d]+)%s*$")
							if x and y and z then
								return _cf(_tn(x), _tn(y), _tn(z))
							end
							local bJ = game
							for bK in bI:gmatch("[^%./]+") do
								if not bJ then
									break
								end
								bJ = bJ:FindFirstChild(bK)
							end
							if bJ and bJ ~= game then
								if bJ:IsA("BasePart") then
									return bJ.CFrame
								elseif bJ:IsA("Model") then
									local ok, bK = _pc(bJ.GetPivot, bJ)
									if ok then
										return bK
									end
								end
							end
							return nil
						end
						function bH.goToCF(cf, bI)
							if _tf(cf) ~= "CFrame" then
								return _F
							end
							if bI or a7("TeleportUseGlide", _F) then
								local ok = _F
								_tks(function()
									ok = bE.glide(cf, _tn(a7("TweenSpeed", 140)) or 140)
								end)
								return ok
							end
							return bE.to(cf)
						end
						function bH.toPlace(bI)
							for _, pl in _ip(bH.PLACES) do
								if pl.Name == bI then
									local bJ = bH.findLiveObjectByKeywords(
										pl.Keywords or { pl.Name },
										{ "Map", "Regions", "Locations" }
									)
									if bJ then
										local r = bi(bJ) or (bJ:IsA("BasePart") and bJ)
										if r then
											bH.goToCF(r.CFrame * _cf(0, 4, 0))
											bl("Teleported to " .. bI, 2.5, "Teleports")
											return _T
										end
									end
									bH.goToCF(_cf(pl.Pos + _vn(0, 4, 0)))
									bl("Teleported to " .. bI, 2.5, "Teleports")
									return _T
								end
							end
							bl("Unknown location: " .. _ts(bI), 3, "Teleports")
							return _F
						end
						function bH.toTrainer(bI)
							local bJ = bH.findNPCInstance(bI)
							if bJ then
								local r = bi(bJ) or (bJ:IsA("BasePart") and bJ)
								if r then
									bH.goToCF(r.CFrame * _cf(0, 0, 5))
									bl("Teleported to " .. bI, 2.5, "Trainers")
									return _T
								end
							end
							bl("Trainer not found in this server: " .. _ts(bI), 3, "Trainers")
							return _F
						end
						function bH.toNPC(bI)
							local cf = aI[bI]
							if cf then
								bH.goToCF(cf * _cf(0, 0, 4))
								bl("Teleported to " .. _ts(bI), 2.5, "NPC Teleport")
								return _T
							end
							local bJ = bH.findNPCInstance(bI)
							if bJ then
								local r = bi(bJ) or (bJ:IsA("BasePart") and bJ)
								if r then
									bH.goToCF(r.CFrame * _cf(0, 0, 5))
									bl("Teleported to " .. _ts(bI), 2.5, "NPC Teleport")
									return _T
								end
							end
							bl("NPC not found: " .. _ts(bI), 3, "NPC Teleport")
							return _F
						end
						function bH.getPlayerNames()
							local bI = {}
							if aO then
								for _, bJ in _ip(aO:GetPlayers()) do
									if bJ ~= a5 then
										_tin(bI, bJ.Name)
									end
								end
							end
							table.sort(bI)
							return bI
						end
						function bH.toPlayer(bI)
							if not aO or type(bI) ~= "string" or bI == "" then
								bl("Pick a player first", 3, "Player Teleport")
								return _F
							end
							local bJ = aO:FindFirstChild(bI)
							local r = bJ and bJ.Character and bi(bJ.Character)
							if r then
								bH.goToCF(r.CFrame * _cf(0, 0, 4))
								bl("Teleported to " .. bI, 2.5, "Player Teleport")
								return _T
							end
							bl("Player not found or has no character", 3, "Player Teleport")
							return _F
						end
						function bH.toNearestLily()
							local ws = bd()
							local bI = bi()
							if not ws or not bI then
								return _F
							end
							local bJ, bK = nil, math.huge
							for _, bL in _ip(ws:GetDescendants()) do
								if (bL:IsA("BasePart") or bL:IsA("Model")) and _slw(bL.Name):find("lily", 1, _T) then
									local p = bL:IsA("BasePart") and bL or bL:FindFirstChildWhichIsA("BasePart", _T)
									if p then
										local d = (bI.Position - p.Position).Magnitude
										if d < bK then
											bK = d
											bJ = p
										end
									end
								end
							end
							if bJ then
								bH.goToCF(bJ.CFrame * _cf(0, 2.5, 0))
								local bL = bJ.Parent and bJ.Parent:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bL then
									bw(bL)
								end
								bl(_sf("Teleported to Spider Lily (%.0fm)", bK), 2.5, "Spider Lily")
								return _T
							end
							bl("No Spider Lily found right now", 3, "Spider Lily")
							return _F
						end
						function bH.toMuzan()
							local bI = bH.findNPCInstance("Muzan")
							if bI then
								local r = bi(bI) or (bI:IsA("BasePart") and bI)
								if r then
									bH.goToCF(r.CFrame * _cf(0, 0, 5))
									bl("Teleported to Muzan", 3, "Muzan")
									return _T
								end
							end
							bl("No Muzan this server (night only)", 3, "Muzan")
							return _F
						end
						function bH.toBlackMarketer()
							local bI = bH.findNPCInstance("Black Marketer") or bH.findNPCInstance("BlackMarketer")
							if bI then
								local r = bi(bI) or (bI:IsA("BasePart") and bI)
								if r then
									local bJ = bH.getClosestPlaceName(r.Position)
									bH.goToCF(r.CFrame * _cf(0, 0, 5))
									bl("Black Marketer is near " .. bJ, 3, "Black Marketer")
									return _T
								end
							end
							bl("Black Marketer not spawned right now", 3, "Black Marketer")
							return _F
						end
						function bH.unlockAllShrines()
							local bI = _F
							for i = 1, 16 do
								if bc("UnlockShrine", i) then
									bI = _T
								end
							end
							local ws = bd()
							if ws then
								local bJ = ws:FindFirstChild("Shrines")
								if bJ then
									for _, sh in _ip(bJ:GetChildren()) do
										local pr = sh:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if pr and pr.Enabled then
											bw(pr)
											bI = _T
										end
									end
								end
							end
							bl(
								bI and "Requested unlock for all shrines" or "Couldn't unlock shrines right now",
								3,
								"Shrines"
							)
							return bI
						end
						function bH.stepAttach()
							if not aH.Attach then
								return
							end
							local bI = _ts(aH.AttachTargetPlayer or "")
							if bI == "" or not aO then
								return
							end
							local bJ = aO:FindFirstChild(bI)
							local bK = bJ and bJ.Character and bi(bJ.Character)
							local bL = bi()
							if not bK or not bL then
								return
							end
							local bM = aH.AttachMode or "Behind"
							local bN = _tn(aH.AttachDist) or 4
							local cf
							if bM == "Above" then
								cf = _CF.lookAt(bK.Position + _vn(0, bN, 0), bK.Position)
							elseif bM == "Below" then
								cf = _CF.lookAt(bK.Position - _vn(0, bN, 0), bK.Position)
							elseif bM == "In Front" then
								cf = _CF.lookAt(bK.Position + bK.CFrame.LookVector * bN, bK.Position)
							else
								cf = bK.CFrame * _cf(0, 0, bN)
							end
							bE.aim(cf, "Attach")
						end
						function bH.flingPlayer(bI)
							local bJ = _ts(bI or aH.AttachTargetPlayer or aH.PlrTPSelect or "")
							if bJ == "" or not aO then
								bl("Pick a player to fling", 3, "Fling Player")
								return _F
							end
							local bK = aO:FindFirstChild(bJ)
							local bL = bK and bK.Character and bi(bK.Character)
							local bM = bi()
							if not bL or not bM then
								bl("Player not found", 3, "Fling Player")
								return _F
							end
							_tks(function()
								local bN = bM.CFrame
								local bO = _iw("BodyAngularVelocity")
								bO.Name = "_KH_FlingBAV"
								bO.AngularVelocity = _vn(0, 9999, 0)
								bO.MaxTorque = _vn(math.huge, math.huge, math.huge)
								bO.P = math.huge
								bO.Parent = bM
								local bP = os.clock() + 1.4
								while os.clock() < bP and bL.Parent and bM.Parent and not S.Unloaded do
									bM.CFrame = bL.CFrame
									bM.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
									_tkw(0.03)
								end
								if bO.Parent then
									bO:Destroy()
								end
								if bM.Parent then
									bE.to(bN)
								end
							end)
							return _T
						end
						local bI = "KatalystHub/ProjectSlayers2/spots.json"
						function bH.loadSpots()
							if #M5.SavedSpots > 0 then
								return M5.SavedSpots
							end
							if type(isfile) == "function" and type(readfile) == "function" and aU and isfile(bI) then
								local ok, bJ = _pc(readfile, bI)
								if ok and type(bJ) == "string" then
									local bK, bL = _pc(aU.JSONDecode, aU, bJ)
									if bK and type(bL) == "table" then
										M5.SavedSpots = bL
									end
								end
							end
							return M5.SavedSpots
						end
						function bH.persistSpots()
							if type(writefile) == "function" and aU then
								if type(isfolder) == "function" and type(makefolder) == "function" then
									if not isfolder("KatalystHub") then
										_pc(makefolder, "KatalystHub")
									end
									if not isfolder("KatalystHub/ProjectSlayers2") then
										_pc(makefolder, "KatalystHub/ProjectSlayers2")
									end
								end
								_pc(writefile, bI, aU:JSONEncode(M5.SavedSpots))
							end
						end
						function bH.getSpotNames()
							bH.loadSpots()
							local bJ = { "Mistfall Harbor" }
							for _, sp in _ip(M5.SavedSpots) do
								if
									type(sp) == "table"
									and type(sp.name) == "string"
									and sp.name ~= "Mistfall Harbor"
								then
									_tin(bJ, sp.name)
								end
							end
							return bJ
						end
						function bH.saveCurrentSpot(bJ)
							local bK = bi()
							if not bK then
								bl("No character root found", 3, "Saved Spots")
								return _F
							end
							local bL = _ts(bJ or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if bL == "" then
								bL = "Spot " .. _ts(#M5.SavedSpots + 1)
							end
							if bL == "Mistfall Harbor" then
								bL = "Custom Spot " .. _ts(#M5.SavedSpots + 1)
							end
							bH.loadSpots()
							for _, sp in _ip(M5.SavedSpots) do
								if sp.name == bL then
									sp.pos = { bK.Position.X, bK.Position.Y, bK.Position.Z }
									bH.persistSpots()
									bl("Updated spot: " .. bL, 3, "Saved Spots")
									return _T
								end
							end
							_tin(M5.SavedSpots, { name = bL, pos = { bK.Position.X, bK.Position.Y, bK.Position.Z } })
							bH.persistSpots()
							bl("Saved spot: " .. bL, 3, "Saved Spots")
							return _T
						end
						function bH.tpToSavedSpot(bJ)
							if bJ == "Mistfall Harbor" then
								return bH.toPlace("Mistfall Harbor")
							end
							bH.loadSpots()
							for _, sp in _ip(M5.SavedSpots) do
								if sp.name == bJ and type(sp.pos) == "table" and #sp.pos == 3 then
									bH.goToCF(_cf(sp.pos[1], sp.pos[2], sp.pos[3]))
									bl("Teleported to " .. bJ, 2.5, "Saved Spots")
									return _T
								end
							end
							bl("Spot not found", 3, "Saved Spots")
							return _F
						end
						function bH.deleteSavedSpot(bJ)
							if bJ == "Mistfall Harbor" then
								bl("Can't delete default spot", 3, "Saved Spots")
								return _F
							end
							bH.loadSpots()
							for i, sp in _ip(M5.SavedSpots) do
								if sp.name == bJ then
									_trm(M5.SavedSpots, i)
									bH.persistSpots()
									bl("Spot deleted", 3, "Saved Spots")
									return _T
								end
							end
							return _F
						end
						function bH.getPlaceChoices()
							local bJ = {}
							local bK = {}
							for _, p in _ip(bH.KNOWN_PLACES) do
								_tin(bJ, p.Name)
								bK[p.Name] = p.PlaceId
							end
							if a2 and type(a2.GetGamePlacesAsync) == "function" then
								local ok, bL = _pc(a2.GetGamePlacesAsync, a2)
								if ok and bL then
									_pc(function()
										local bM = bL:GetCurrentPage()
										for _, bN in _ip(bM or {}) do
											if bN and bN.Name and bN.PlaceId then
												local bO = _sf("%s (%d)", _ts(bN.Name), _tn(bN.PlaceId) or 0)
												if not bK[bO] then
													_tin(bJ, bO)
													bK[bO] = bN.PlaceId
												end
											end
										end
									end)
								end
							end
							return bJ, bK
						end
						function bH.teleportToPlace(bJ)
							local id = _tn(bJ)
							if not id or not aT or not a5 then
								bl("Invalid PlaceId", 3, "Place Teleport")
								return _F
							end
							local ok = _pc(aT.Teleport, aT, id, a5)
							if not ok then
								bl("Teleport failed for PlaceId " .. _ts(id), 3, "Place Teleport")
							end
							return ok
						end
					end
					local bI = bz.ESP or {}
					bz.ESP = bI
					do
						local bJ = {
							MobESP = _cr(255, 95, 95),
							BossESP = _cr(255, 55, 165),
							NPCESP = _cr(100, 240, 140),
							LilyESP = _cr(195, 115, 255),
							OreESP = _cr(120, 220, 255),
							ItemESP = _cr(255, 220, 80),
							MerchantESP = _cr(255, 175, 65),
						}
						local bK = {}
						for _, b in _ip(aJ) do
							if b ~= "All Bosses" then
								bK[_slw(b)] = _T
							end
						end
						local function bL(bM)
							if not bM or not bM:IsA("Model") then
								return _F
							end
							if bM:GetAttribute("BossTag") then
								return _T
							end
							local ln = _slw(bM.Name)
							if
								ln:find("muzan", 1, _T)
								or ln:find("yeti", 1, _T)
								or ln:find("hand demon", 1, _T)
								or ln:find("mokuro", 1, _T)
								or ln:find("trainee", 1, _T)
							then
								return _T
							end
							for bN in _pr(bK) do
								if ln:find(bN, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bM(bN)
							if not bN or not bN.Parent then
								return _T
							end
							local st = bN:GetAttribute("ChestState")
							if
								bN:GetAttribute("IsOpen") == _T
								or st == "Opened"
								or st == "dESPAWNED"
								or st == "Locked"
							then
								return _T
							end
							return _F
						end
						local function bN(bO)
							if not bO or not bO.Parent then
								return nil
							end
							if bO:IsA("BasePart") then
								return bO.Position
							elseif bO:IsA("Model") then
								local r = bO:FindFirstChild("HumanoidRootPart")
									or bO.PrimaryPart
									or bO:FindFirstChildWhichIsA("BasePart")
								if r then
									return r.Position
								end
								local ok, bP = _pc(bO.GetPivot, bO)
								if ok and _tf(bP) == "CFrame" then
									return bP.Position
								end
							elseif bO:IsA("Attachment") then
								return bO.WorldPosition
							end
							local bp = bO:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						local function bO()
							local bP = {}
							local bQ = _ts(a7("ESPWhitelist", "") or "")
							for bR in bQ:gmatch("[^,]+") do
								local bS = bR:gsub("^%s+", ""):gsub("%s+$", "")
								if bS ~= "" then
									bP[_slw(bS)] = _T
								end
							end
							return bP
						end
						local function bP(bQ, bR)
							if not bQ then
								return _F
							end
							return bR[_slw(bQ.Name)] == _T or bR[_slw(bQ.DisplayName)] == _T
						end
						local function bQ(bR)
							local bS = M5.PlayerEsp[bR]
							if not bS then
								return
							end
							M5.PlayerEsp[bR] = nil
							bt(bS.Box)
							bt(bS.BoxOutline)
							bt(bS.Name)
							bt(bS.Dist)
							bt(bS.Weapon)
							bt(bS.Tracer)
							bt(bS.HpBg)
							bt(bS.HpFill)
							if bS.CornerLines then
								for _, ln in _ip(bS.CornerLines) do
									bt(ln)
								end
							end
							if bS.Highlight and bS.Highlight.Parent then
								_pc(bS.Highlight.Destroy, bS.Highlight)
							end
							if bS.Billboard and bS.Billboard.Parent then
								_pc(bS.Billboard.Destroy, bS.Billboard)
							end
						end
						local function bR(bS)
							if not bS then
								return
							end
							if bS.Box then
								bS.Box.Visible = _F
							end
							if bS.BoxOutline then
								bS.BoxOutline.Visible = _F
							end
							if bS.Name then
								bS.Name.Visible = _F
							end
							if bS.Dist then
								bS.Dist.Visible = _F
							end
							if bS.Weapon then
								bS.Weapon.Visible = _F
							end
							if bS.Tracer then
								bS.Tracer.Visible = _F
							end
							if bS.HpBg then
								bS.HpBg.Visible = _F
							end
							if bS.HpFill then
								bS.HpFill.Visible = _F
							end
							if bS.CornerLines then
								for _, ln in _ip(bS.CornerLines) do
									ln.Visible = _F
								end
							end
							if bS.Highlight then
								bS.Highlight.Enabled = _F
							end
							if bS.Billboard then
								bS.Billboard.Enabled = _F
							end
						end
						local function bS(bT)
							local bU = M5.PlayerEsp[bT]
							if bU then
								return bU
							end
							bU = {}
							if bq() then
								bU.BoxOutline =
									bs("Square", { Thickness = 3, Filled = _F, Color = _cn(0, 0, 0), Visible = _F })
								bU.Box = bs("Square", { Thickness = 1.5, Filled = _F, Visible = _F })
								bU.Name = bs("Text", { Center = _T, Outline = _T, Size = 14, Visible = _F })
								bU.Dist = bs("Text", { Center = _T, Outline = _T, Size = 12, Visible = _F })
								bU.Weapon = bs("Text", { Center = _T, Outline = _T, Size = 12, Visible = _F })
								bU.Tracer = bs("Line", { Thickness = 1.4, Visible = _F })
								bU.HpBg = bs("Square", { Filled = _T, Color = _cr(15, 15, 15), Visible = _F })
								bU.HpFill = bs("Square", { Filled = _T, Visible = _F })
								bU.CornerLines = {}
								for i = 1, 8 do
									bU.CornerLines[i] = bs("Line", { Thickness = 1.6, Visible = _F })
								end
							end
							M5.PlayerEsp[bT] = bU
							return bU
						end
						local function bT(bU)
							if not bU then
								return ""
							end
							local bV = bU:FindFirstChildOfClass("Tool")
							if bV then
								return bV.Name
							end
							return ""
						end
						function bI.stepPlayers(bU, bV)
							if not aO then
								return
							end
							local bW = a7("PlayerESPEnabled", _F)
							if not bW then
								for _, bX in _pr(M5.PlayerEsp) do
									bR(bX)
								end
								return
							end
							local bX = _tn(a7("ESPDist", 3000)) or 3000
							local bY = a7("ShowLocalPlayer", _F)
							local bZ = a7("ESPNearestOnly", _F)
							local b0 = a7("ESPTargetOnly", _F)
							local b1 = _ts(a7("ESPTargetPlayer", "") or "")
							local b2 = bO()
							local b3 = a7("ESPBoxes", _T)
							local b4 = _ts(a7("BoxType", "Full") or "Full")
							local b5 = a7("ESPChams", _F)
							local b6 = a7("ChamsColor", _cr(115, 195, 255))
							local b7 = _tn(a7("ChamsFillT", 0.65)) or 0.65
							local b8 = a7("ESPShowName", _T)
							local b9 = a7("ESPShowHP", _T)
							local b_ = a7("ESPShowDist", _T)
							local ca = a7("ESPShowWeapon", _T)
							local cb = a7("ESPTracers", _F)
							local cc = a7("PlayerESPColor", _cr(115, 195, 255))
							if _tf(cc) ~= "Color3" then
								cc = _cr(115, 195, 255)
							end
							local ce = bn()
							ce._ZH_PlayerESPColor = cc
							local cg = nil
							if bZ and bV then
								local ci = math.huge
								for _, p in _ip(aO:GetPlayers()) do
									if p ~= a5 and not bP(p, b2) then
										local r = p.Character and bi(p.Character)
										local h = p.Character and bj(p.Character)
										if r and h and h.Health > 0 then
											local d = (bV.Position - r.Position).Magnitude
											if d < ci then
												ci = d
												cg = p
											end
										end
									end
								end
							end
							local vp = bU.ViewportSize
							for ci in _pr(M5.PlayerEsp) do
								if _tf(ci) == "Instance" and not ci.Parent then
									bQ(ci)
								end
							end
							for _, ci in _ip(aO:GetPlayers()) do
								local cj = _F
								if ci == a5 and not bY then
									cj = _T
								elseif bP(ci, b2) then
									cj = _T
								elseif b0 and b1 ~= "" and ci.Name ~= b1 then
									cj = _T
								elseif bZ and ci ~= cg then
									cj = _T
								end
								local cl = M5.PlayerEsp[ci]
								if cj then
									if cl then
										bR(cl)
									end
								else
									local cm = ci.Character
									local cn = cm and bi(cm)
									local co = cm and bj(cm)
									if cm and cn and co and co.Health > 0 then
										local cp = bV and (bV.Position - cn.Position).Magnitude or 0
										local cq, cr = bU:WorldToViewportPoint(cn.Position)
										if cr and cq.Z > 0 and cp <= bX then
											cl = bS(ci)
											local cs = _mc(1200 / _mx(cq.Z, 1), 18, 150)
											local w, h = cs * 0.62, cs
											local x0, y0 = cq.X - w * 0.5, cq.Y - h * 0.5
											local cu = aH.HideAllNames and "github.com/everylunchroo/katalyst-archive" or ci.DisplayName
											if b3 and bq() then
												if b4 == "Corner" and cl.CornerLines then
													if cl.Box then
														cl.Box.Visible = _F
													end
													if cl.BoxOutline then
														cl.BoxOutline.Visible = _F
													end
													local cv = _mx(4, w * 0.28)
													local cw = {
														{ _v2(x0, y0), _v2(x0 + cv, y0) },
														{ _v2(x0, y0), _v2(x0, y0 + cv) },
														{ _v2(x0 + w, y0), _v2(x0 + w - cv, y0) },
														{ _v2(x0 + w, y0), _v2(x0 + w, y0 + cv) },
														{ _v2(x0, y0 + h), _v2(x0 + cv, y0 + h) },
														{ _v2(x0, y0 + h), _v2(x0, y0 + h - cv) },
														{ _v2(x0 + w, y0 + h), _v2(x0 + w - cv, y0 + h) },
														{ _v2(x0 + w, y0 + h), _v2(x0 + w, y0 + h - cv) },
													}
													for i = 1, 8 do
														local ln = cl.CornerLines[i]
														if ln then
															ln.Visible = _T
															ln.Color = cc
															ln.From = cw[i][1]
															ln.To = cw[i][2]
														end
													end
												else
													if cl.CornerLines then
														for _, ln in _ip(cl.CornerLines) do
															ln.Visible = _F
														end
													end
													if cl.BoxOutline then
														cl.BoxOutline.Visible = _T
														cl.BoxOutline.Size = _v2(w, h)
														cl.BoxOutline.Position = _v2(x0, y0)
													end
													if cl.Box then
														cl.Box.Visible = _T
														cl.Box.Color = cc
														cl.Box.Size = _v2(w, h)
														cl.Box.Position = _v2(x0, y0)
													end
												end
											else
												if cl.Box then
													cl.Box.Visible = _F
												end
												if cl.BoxOutline then
													cl.BoxOutline.Visible = _F
												end
												if cl.CornerLines then
													for _, ln in _ip(cl.CornerLines) do
														ln.Visible = _F
													end
												end
											end
											if cl.Name then
												if b8 then
													cl.Name.Visible = _T
													cl.Name.Color = cc
													cl.Name.Position = _v2(cq.X, y0 - 16)
													cl.Name.Text = cu
												else
													cl.Name.Visible = _F
												end
											end
											if cl.Dist then
												if b_ then
													cl.Dist.Visible = _T
													cl.Dist.Color = _cr(225, 225, 225)
													cl.Dist.Position = _v2(cq.X, y0 + h + 2)
													cl.Dist.Text = _sf("[%.0fm]", cp)
												else
													cl.Dist.Visible = _F
												end
											end
											if cl.Weapon then
												local cv = ca and bT(cm) or ""
												if cv ~= "" then
													cl.Weapon.Visible = _T
													cl.Weapon.Color = _cr(255, 225, 130)
													cl.Weapon.Position = _v2(cq.X, y0 + h + (b_ and 15 or 2))
													cl.Weapon.Text = "[" .. cv .. "]"
												else
													cl.Weapon.Visible = _F
												end
											end
											if cl.HpBg and cl.HpFill then
												if b9 then
													local cv = _mc(co.Health / _mx(co.MaxHealth, 1), 0, 1)
													cl.HpBg.Visible = _T
													cl.HpBg.Size = _v2(4, h)
													cl.HpBg.Position = _v2(x0 - 6, y0)
													cl.HpFill.Visible = _T
													cl.HpFill.Color = _C3.fromHSV(cv * 0.33, 0.9, 0.95)
													cl.HpFill.Size = _v2(2, h * cv)
													cl.HpFill.Position = _v2(x0 - 5, y0 + h * (1 - cv))
												else
													cl.HpBg.Visible = _F
													cl.HpFill.Visible = _F
												end
											end
											if cl.Tracer then
												if cb then
													cl.Tracer.Visible = _T
													cl.Tracer.Color = cc
													cl.Tracer.From = _v2(vp.X * 0.5, vp.Y)
													cl.Tracer.To = _v2(cq.X, y0 + h)
												else
													cl.Tracer.Visible = _F
												end
											end
											if b5 then
												if
													not cl.Highlight
													or not cl.Highlight.Parent
													or cl.Highlight.Adornee ~= cm
												then
													if cl.Highlight then
														_pc(cl.Highlight.Destroy, cl.Highlight)
													end
													local hl = _iw("Highlight")
													hl.Name = "_KH_PS2_PlayerCham"
													hl.Adornee = cm
													hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
													hl.Parent = bo() or cm
													cl.Highlight = hl
												end
												cl.Highlight.Enabled = _T
												cl.Highlight.FillColor = _tf(b6) == "Color3" and b6 or cc
												cl.Highlight.OutlineColor = _cn(1, 1, 1)
												cl.Highlight.FillTransparency = b7
											elseif cl.Highlight then
												cl.Highlight.Enabled = _F
											end
											if not bq() and (b8 or b_ or b9) then
												if
													not cl.Billboard
													or not cl.Billboard.Parent
													or cl.Billboard.Adornee ~= cn
												then
													if cl.Billboard then
														_pc(cl.Billboard.Destroy, cl.Billboard)
													end
													local bb = _iw("BillboardGui")
													bb.Name = "_KH_PS2_PlayerBB"
													bb.AlwaysOnTop = _T
													bb.Size = _uo(200, 36)
													bb.StudsOffset = _vn(0, 3.2, 0)
													bb.Adornee = cn
													local cv = _iw("TextLabel")
													cv.Name = "Info"
													cv.Size = _us(1, 1)
													cv.BackgroundTransparency = 1
													cv.Font = Enum.Font.GothamBold
													cv.TextSize = 13
													cv.TextStrokeTransparency = 0.35
													cv.Parent = bb
													bb.Parent = bo() or cn
													cl.Billboard = bb
												end
												cl.Billboard.Enabled = _T
												local cv = cl.Billboard:FindFirstChild("Info")
												if cv and cv:IsA("TextLabel") then
													cv.TextColor3 = cc
													cv.Text = _sf("%s [%.0f HP | %.0fm]", cu, co.Health, cp)
												end
											elseif cl.Billboard then
												cl.Billboard.Enabled = _F
											end
										elseif cl then
											bR(cl)
										end
									elseif cl then
										bR(cl)
									end
								end
							end
						end
						local function bU(bV)
							M5.WorldTracked[bV] = nil
							local bW = M5.WorldEsp[bV]
							if bW then
								M5.WorldEsp[bV] = nil
								bt(bW.Text)
								bt(bW.HpBg)
								bt(bW.HpFill)
								if bW.Highlight and bW.Highlight.Parent then
									_pc(bW.Highlight.Destroy, bW.Highlight)
								end
								if bW.Billboard and bW.Billboard.Parent then
									_pc(bW.Billboard.Destroy, bW.Billboard)
								end
							end
						end
						local function bV(bW)
							if not bW then
								return
							end
							if bW.Text then
								bW.Text.Visible = _F
							end
							if bW.HpBg then
								bW.HpBg.Visible = _F
							end
							if bW.HpFill then
								bW.HpFill.Visible = _F
							end
							if bW.Highlight then
								bW.Highlight.Enabled = _F
							end
							if bW.Billboard then
								bW.Billboard.Enabled = _F
							end
						end
						local function bW(bX, bY)
							if not bX or not bX.Parent then
								return
							end
							local ln = _slw(bX.Name)
							if bY == "Mob" or bY == "Mobs" or bY == "Enemies" or bY == "Live" or bY == "PveEnemy" then
								if bX:IsA("Model") and not (aO and aO:GetPlayerFromCharacter(bX)) then
									local h = bX:FindFirstChildOfClass("Humanoid")
									if h then
										if bL(bX) then
											M5.WorldTracked[bX] = { flag = "BossESP", label = bX.Name, isMob = _T }
										else
											M5.WorldTracked[bX] = { flag = "MobESP", label = bX.Name, isMob = _T }
										end
										return
									end
								end
							end
							if bY == "StationaryNpcs" or bY == "ActiveNpcs" or bY == "NPCs" then
								if
									ln:find("black marketer", 1, _T)
									or ln:find("ginzo", 1, _T)
									or ln:find("togane", 1, _T)
									or ln:find("shop", 1, _T)
								then
									M5.WorldTracked[bX] = { flag = "MerchantESP", label = bX.Name }
								else
									M5.WorldTracked[bX] = { flag = "NPCESP", label = bX.Name }
								end
								return
							end
							if bY == "Chests" then
								M5.WorldTracked[bX] = { flag = "ItemESP", label = bX.Name, isChest = _T }
								return
							end
							if
								ln:find("lily", 1, _T)
								or ln:find("spider lily", 1, _T)
								or ln:find("wisteria", 1, _T)
							then
								M5.WorldTracked[bX] = { flag = "LilyESP", label = bX.Name }
							elseif
								ln:find("ore", 1, _T)
								or ln:find("mineral", 1, _T)
								or ln:find("mythic refinement", 1, _T)
								or ln:find("firstlight", 1, _T)
							then
								M5.WorldTracked[bX] = { flag = "OreESP", label = bX.Name }
							elseif ln:find("chest", 1, _T) or ln:find("orb", 1, _T) or ln:find("drop", 1, _T) then
								M5.WorldTracked[bX] =
									{ flag = "ItemESP", label = bX.Name, isChest = ln:find("chest", 1, _T) ~= nil }
							elseif
								ln:find("black marketer", 1, _T)
								or ln:find("blackmarketer", 1, _T)
								or ln == "muzan"
							then
								M5.WorldTracked[bX] = { flag = "MerchantESP", label = bX.Name }
							elseif
								bX:IsA("Model")
								and bX:FindFirstChildOfClass("Humanoid")
								and not (aO and aO:GetPlayerFromCharacter(bX))
							then
								if bL(bX) then
									M5.WorldTracked[bX] = { flag = "BossESP", label = bX.Name, isMob = _T }
								else
									M5.WorldTracked[bX] = { flag = "MobESP", label = bX.Name, isMob = _T }
								end
							end
						end
						function bI.scanWorld()
							local ws = bd()
							if not ws then
								return
							end
							for _, bX in _ip({
								"Mobs",
								"Enemies",
								"Live",
								"PveEnemy",
								"StationaryNpcs",
								"ActiveNpcs",
								"NPCs",
								"Chests",
								"Drops",
								"Ores",
								"Flowers",
								"Herbs",
								"Shrines",
							}) do
								local f = ws:FindFirstChild(bX)
								if f then
									for _, ch in _ip(f:GetChildren()) do
										bW(ch, bX)
									end
								end
							end
							if aH.LilyESP or aH.OreESP or aH.ItemESP or aH.MerchantESP or aH.BossESP then
								for _, bX in _ip(ws:GetDescendants()) do
									if (bX:IsA("Model") or bX:IsA("BasePart")) and not M5.WorldTracked[bX] then
										bW(bX, "Desc")
									end
								end
							end
						end
						function bI.bindWatchers()
							bB(M5.WorldWatchConns)
							local ws = bd()
							if not ws then
								return
							end
							local bX = {
								"Mobs",
								"Enemies",
								"Live",
								"PveEnemy",
								"StationaryNpcs",
								"ActiveNpcs",
								"NPCs",
								"Chests",
								"Drops",
								"Ores",
								"Flowers",
								"Herbs",
								"Shrines",
							}
							local bY = {}
							for _, bZ in _ip(bX) do
								bY[bZ] = _T
								local f = ws:FindFirstChild(bZ)
								if f then
									for _, ch in _ip(f:GetChildren()) do
										bW(ch, bZ)
									end
									bA(
										f.ChildAdded:Connect(function(ch)
											if not S.Unloaded then
												bW(ch, bZ)
											end
										end),
										M5.WorldWatchConns
									)
									bA(
										f.ChildRemoved:Connect(function(ch)
											bU(ch)
										end),
										M5.WorldWatchConns
									)
								end
							end
							bA(
								ws.ChildAdded:Connect(function(ch)
									if S.Unloaded then
										return
									end
									if bY[ch.Name] then
										for _, bZ in _ip(ch:GetChildren()) do
											bW(bZ, ch.Name)
										end
										bA(
											ch.ChildAdded:Connect(function(bZ)
												if not S.Unloaded then
													bW(bZ, ch.Name)
												end
											end),
											M5.WorldWatchConns
										)
										bA(ch.ChildRemoved:Connect(bU), M5.WorldWatchConns)
									else
										bW(ch, "Workspace")
									end
								end),
								M5.WorldWatchConns
							)
							bA(ws.ChildRemoved:Connect(bU), M5.WorldWatchConns)
						end
						local function bX()
							return aH.MobESP
								or aH.BossESP
								or aH.NPCESP
								or aH.LilyESP
								or aH.OreESP
								or aH.ItemESP
								or aH.MerchantESP
						end
						function bI.stepWorld(bY, bZ)
							if not bX() then
								for _, b0 in _pr(M5.WorldEsp) do
									bV(b0)
								end
								return
							end
							local b0 = _tn(a7("ESPDist", 3000)) or 3000
							for b1, b2 in _pr(M5.WorldTracked) do
								if not b1 or not b1.Parent then
									bU(b1)
								else
									local on = aH[b2.flag] == _T
									local b3 = M5.WorldEsp[b1]
									if on then
										local b4 = _F
										if b2.isChest and bM(b1) then
											b4 = _T
										elseif b2.isMob then
											local b5 = b1:FindFirstChildOfClass("Humanoid")
											if not b5 or b5.Health <= 0 then
												b4 = _T
											end
										end
										local b5 = not b4 and bN(b1) or nil
										if b5 then
											local b6 = bZ and (bZ.Position - b5).Magnitude or 0
											local b7, b8 = bY:WorldToViewportPoint(b5)
											if b8 and b7.Z > 0 and b6 <= b0 then
												if not b3 then
													b3 = {}
													if bq() then
														b3.Text = bs(
															"Text",
															{ Center = _T, Outline = _T, Size = 13, Visible = _F }
														)
														if b2.isMob then
															b3.HpBg = bs(
																"Square",
																{ Filled = _T, Color = _cr(15, 15, 15), Visible = _F }
															)
															b3.HpFill = bs(
																"Square",
																{ Filled = _T, Color = _cr(240, 80, 80), Visible = _F }
															)
														end
													end
													M5.WorldEsp[b1] = b3
												end
												local b9 = aH[b2.flag .. "Color"]
													or a7(b2.flag .. "Color", bJ[b2.flag])
													or _cn(1, 1, 1)
												if _tf(b9) ~= "Color3" then
													b9 = bJ[b2.flag] or _cn(1, 1, 1)
												end
												local b_ = _sf("%s [%.0fm]", _ts(b2.label), b6)
												if b2.isMob then
													local ca = b1:FindFirstChildOfClass("Humanoid")
													if ca then
														b_ = _sf("%s [%.0f HP | %.0fm]", _ts(b2.label), ca.Health, b6)
														if b3.HpBg and b3.HpFill then
															local cb = _mc(ca.Health / _mx(ca.MaxHealth, 1), 0, 1)
															b3.HpBg.Visible = _T
															b3.HpBg.Size = _v2(44, 4)
															b3.HpBg.Position = _v2(b7.X - 22, b7.Y + 13)
															b3.HpFill.Visible = _T
															b3.HpFill.Color = _C3.fromHSV(cb * 0.33, 0.9, 0.95)
															b3.HpFill.Size = _v2(44 * cb, 2)
															b3.HpFill.Position = _v2(b7.X - 22, b7.Y + 14)
														end
													end
												end
												if b3.Text then
													b3.Text.Visible = _T
													b3.Text.Color = b9
													b3.Text.Position = _v2(b7.X, b7.Y)
													b3.Text.Text = b_
												end
												if aH.WorldHighlights ~= _F then
													if
														not b3.Highlight
														or not b3.Highlight.Parent
														or b3.Highlight.Adornee ~= b1
													then
														if b3.Highlight then
															_pc(b3.Highlight.Destroy, b3.Highlight)
														end
														local hl = _iw("Highlight")
														hl.Name = "_KH_PS2_WorldHL"
														hl.Adornee = b1
														hl.FillTransparency = 0.72
														hl.OutlineColor = _cn(1, 1, 1)
														hl.Parent = bo() or b1
														b3.Highlight = hl
													end
													b3.Highlight.Enabled = _T
													b3.Highlight.FillColor = b9
												elseif b3.Highlight then
													b3.Highlight.Enabled = _F
												end
												if not bq() then
													if not b3.Billboard or not b3.Billboard.Parent then
														local ca = b1:IsA("BasePart") and b1
															or b1:FindFirstChildWhichIsA("BasePart", _T)
														if ca then
															local bb = _iw("BillboardGui")
															bb.Name = "_KH_PS2_WorldBB"
															bb.AlwaysOnTop = _T
															bb.Size = _uo(180, 30)
															bb.StudsOffset = _vn(0, 3, 0)
															bb.Adornee = ca
															local cb = _iw("TextLabel")
															cb.Name = "Info"
															cb.Size = _us(1, 1)
															cb.BackgroundTransparency = 1
															cb.Font = Enum.Font.GothamBold
															cb.TextSize = 13
															cb.TextStrokeTransparency = 0.35
															cb.Parent = bb
															bb.Parent = bo() or ca
															b3.Billboard = bb
														end
													end
													if b3.Billboard then
														b3.Billboard.Enabled = _T
														local ca = b3.Billboard:FindFirstChild("Info")
														if ca and ca:IsA("TextLabel") then
															ca.TextColor3 = b9
															ca.Text = b_
														end
													end
												end
											elseif b3 then
												bV(b3)
											end
										elseif b3 then
											bV(b3)
										end
									elseif b3 then
										bV(b3)
									end
								end
							end
						end
						local function bY(bZ)
							if not bZ or not bZ:IsA("BasePart") then
								return _F
							end
							if type(isnetworkowner) == "function" then
								local ok, b0 = _pc(isnetworkowner, bZ)
								return ok and b0 == _T
							end
							if type(gethiddenproperty) == "function" then
								local ok, b0 = _pc(gethiddenproperty, bZ, "NetworkOwnerV3")
								return ok and b0 == a5
							end
							return _F
						end
						function bI.stepOwnership()
							if not aH.ShowOwnership then
								for bZ, hl in _pr(M5.OwnershipHighlights) do
									if hl and hl.Parent then
										_pc(hl.Destroy, hl)
									end
									M5.OwnershipHighlights[bZ] = nil
								end
								return
							end
							for bZ, hl in _pr(M5.OwnershipHighlights) do
								if not bZ or not bZ.Parent then
									if hl and hl.Parent then
										_pc(hl.Destroy, hl)
									end
									M5.OwnershipHighlights[bZ] = nil
								end
							end
							for bZ, b0 in _pr(M5.WorldTracked) do
								if b0.isMob and bZ and bZ.Parent then
									local r = bi(bZ)
									if r then
										local hl = M5.OwnershipHighlights[r]
										if not hl or not hl.Parent then
											hl = _iw("Highlight")
											hl.Name = "_KH_PS2_NetOwn"
											hl.FillTransparency = 0.7
											hl.Adornee = bZ
											hl.Parent = bo() or bZ
											M5.OwnershipHighlights[r] = hl
										end
										local b1 = bY(r)
										local b2 = b1 and _cr(0, 255, 0) or _cr(255, 0, 0)
										hl.FillColor = b2
										hl.OutlineColor = b2
									end
								end
							end
						end
						function bI.esp(bZ, b0)
							b0 = type(b0) == "table" and b0 or {}
							if _tf(bZ) ~= "Instance" or not bZ.Parent then
								return nil
							end
							local id = "Custom_" .. _ts(bZ:GetDebugId())
							if aD.addESPTag then
								aD.addESPTag(id, bZ, b0.color or _cr(255, 90, 90), b0.text or bZ.Name)
							end
							return id
						end
						function bI.UNESP(bZ)
							a_(bZ or "Custom_")
						end
						function bI.clearAll()
							for bZ in _pr(M5.PlayerEsp) do
								bQ(bZ)
							end
							for bZ in _pr(M5.WorldEsp) do
								bU(bZ)
							end
							for bZ, hl in _pr(M5.OwnershipHighlights) do
								if hl and hl.Parent then
									_pc(hl.Destroy, hl)
								end
								M5.OwnershipHighlights[bZ] = nil
							end
							table.clear(M5.WorldTracked)
							a_("")
						end
						local bZ = 0
						function bI.stepWatch()
							if S.Unloaded then
								return
							end
							if bX() or aH.ShowOwnership then
								local b0 = bm()
								if (b0 - bZ) >= 2.5 then
									bZ = b0
									bI.scanWorld()
								end
								bI.stepOwnership()
							elseif next(M5.OwnershipHighlights) ~= nil then
								bI.stepOwnership()
							end
						end
						function bI.stepRender()
							if S.Unloaded then
								return
							end
							local b0 = be()
							if not b0 then
								return
							end
							local b1 = bi()
							bI.stepPlayers(b0, b1)
							bI.stepWorld(b0, b1)
						end
						local b0 = bn()
						b0._ZH_EspLib = b0._ZH_EspLib or {}
						b0._ZH_EspLib.clearAll = bI.clearAll
					end
					local bJ = bz.World or {}
					local bK = bz.Camera or {}
					bz.World = bJ
					bz.Camera = bK
					do
						function bJ.saveLighting()
							if not aR or M5.SavedLighting._saved then
								return
							end
							M5.SavedLighting._saved = _T
							M5.SavedLighting.Brightness = aR.Brightness
							M5.SavedLighting.ClockTime = aR.ClockTime
							M5.SavedLighting.Ambient = aR.Ambient
							M5.SavedLighting.OutdoorAmbient = aR.OutdoorAmbient
							M5.SavedLighting.FogEnd = aR.FogEnd
							M5.SavedLighting.FogStart = aR.FogStart
							M5.SavedLighting.GlobalShadows = aR.GlobalShadows
						end
						function bJ.applyFullbright(bL)
							aH.Fullbright = bL == _T
							if not aR then
								return
							end
							bJ.saveLighting()
							if aH.Fullbright then
								aR.Brightness = 2.5
								aR.Ambient = _cr(220, 220, 220)
								aR.OutdoorAmbient = _cr(220, 220, 220)
								aR.FogEnd = 100000
							else
								aR.Brightness = M5.SavedLighting.Brightness or 2
								if not aH.CustomAmbient then
									aR.Ambient = M5.SavedLighting.Ambient or _cr(0, 0, 0)
									aR.OutdoorAmbient = M5.SavedLighting.OutdoorAmbient or _cr(128, 128, 128)
								end
								if not aH.NoFog then
									aR.FogEnd = M5.SavedLighting.FogEnd or 100000
								end
							end
						end
						function bJ.applyNoFog(bL)
							aH.NoFog = bL == _T
							if not aR then
								return
							end
							bJ.saveLighting()
							if aH.NoFog then
								aR.FogStart = 1e6
								aR.FogEnd = 1e6
							else
								aR.FogStart = M5.SavedLighting.FogStart or 0
								aR.FogEnd = M5.SavedLighting.FogEnd or 100000
							end
						end
						function bJ.applyNoAtmosphere(bL)
							aH.NoAtmosphere = bL == _T
							if not aR then
								return
							end
							if aH.NoAtmosphere then
								for _, ch in _ip(aR:GetChildren()) do
									if ch:IsA("Atmosphere") then
										if M5.SavedAtmospheres[ch] == nil then
											M5.SavedAtmospheres[ch] = { Density = ch.Density, Haze = ch.Haze }
										end
										ch.Density = 0
										ch.Haze = 0
									elseif ch:IsA("PostEffect") then
										if M5.SavedPostEffects[ch] == nil then
											M5.SavedPostEffects[ch] = ch.Enabled
										end
										ch.Enabled = _F
									end
								end
								if not M5.LightingChildConn then
									M5.LightingChildConn = bA(aR.ChildAdded:Connect(function(ch)
										if not aH.NoAtmosphere or S.Unloaded then
											return
										end
										_tkw()
										if ch:IsA("Atmosphere") then
											if M5.SavedAtmospheres[ch] == nil then
												M5.SavedAtmospheres[ch] = { Density = ch.Density, Haze = ch.Haze }
											end
											ch.Density = 0
											ch.Haze = 0
										elseif ch:IsA("PostEffect") then
											if M5.SavedPostEffects[ch] == nil then
												M5.SavedPostEffects[ch] = ch.Enabled
											end
											ch.Enabled = _F
										end
									end))
								end
							else
								if M5.LightingChildConn then
									_pc(M5.LightingChildConn.Disconnect, M5.LightingChildConn)
									M5.LightingChildConn = nil
								end
								for bM, st in _pr(M5.SavedAtmospheres) do
									if bM and bM.Parent then
										bM.Density = st.Density
										bM.Haze = st.Haze
									end
								end
								table.clear(M5.SavedAtmospheres)
								for pe, bM in _pr(M5.SavedPostEffects) do
									if pe and pe.Parent then
										pe.Enabled = bM
									end
								end
								table.clear(M5.SavedPostEffects)
							end
						end
						function bJ.applyNoShadows(bL)
							aH.NoShadows = bL == _T
							if not aR then
								return
							end
							bJ.saveLighting()
							if aH.NoShadows then
								aR.GlobalShadows = _F
							else
								aR.GlobalShadows = M5.SavedLighting.GlobalShadows ~= _F
							end
						end
						function bJ.applyDayTime(bL, bM)
							aH.DayTime = bL == _T
							if bM ~= nil then
								aH.TimeOfDayHour = _mc(_tn(bM) or 14, 0, 24)
							end
							if not aR then
								return
							end
							bJ.saveLighting()
							if aH.DayTime then
								aR.ClockTime = _tn(aH.TimeOfDayHour) or 14
							elseif M5.SavedLighting.ClockTime ~= nil then
								aR.ClockTime = M5.SavedLighting.ClockTime
							end
						end
						function bJ.applyCustomAmbient(bL, bM)
							aH.CustomAmbient = bL == _T
							if _tf(bM) == "Color3" then
								aH.WorldAmbient = bM
							end
							if not aR then
								return
							end
							bJ.saveLighting()
							if aH.CustomAmbient then
								local c = aH.WorldAmbient or _cr(165, 165, 165)
								aR.Ambient = c
								aR.OutdoorAmbient = c
							elseif not aH.Fullbright then
								aR.Ambient = M5.SavedLighting.Ambient or _cr(0, 0, 0)
								aR.OutdoorAmbient = M5.SavedLighting.OutdoorAmbient or _cr(128, 128, 128)
							end
						end
						function bJ.applyXRay(bL)
							aH.XRay = bL == _T
							local ws = bd()
							if not ws then
								return
							end
							if aH.XRay then
								local bM = bf()
								for _, bN in _ip(ws:GetDescendants()) do
									if bN:IsA("BasePart") and (not bM or not bN:IsDescendantOf(bM)) then
										if M5.SavedXRay[bN] == nil then
											M5.SavedXRay[bN] = bN.LocalTransparencyModifier
										end
										bN.LocalTransparencyModifier = 0.72
									end
								end
							else
								for p, bM in _pr(M5.SavedXRay) do
									if p and p.Parent and p:IsA("BasePart") then
										p.LocalTransparencyModifier = bM
									end
								end
								table.clear(M5.SavedXRay)
							end
						end
						function bJ.applyHideMap(bL)
							aH.HideMap = bL == _T
							local ws = bd()
							if not ws then
								return
							end
							if aH.HideMap then
								local bM = ws:FindFirstChild("Map") or ws:FindFirstChild("World")
								local bN = bM and bM:GetDescendants() or ws:GetDescendants()
								local bO = bf()
								for _, bP in _ip(bN) do
									if
										(bP:IsA("BasePart") or bP:IsA("Decal") or bP:IsA("Texture"))
										and (not bO or not bP:IsDescendantOf(bO))
									then
										if not (aO and aO:GetPlayerFromCharacter(bP.Parent)) then
											if M5.SavedHideMap[bP] == nil then
												M5.SavedHideMap[bP] = bP.Transparency
											end
											bP.Transparency = 1
										end
									end
								end
							else
								for p, bM in _pr(M5.SavedHideMap) do
									if p and p.Parent then
										_pc(function()
											p.Transparency = bM
										end)
									end
								end
								table.clear(M5.SavedHideMap)
							end
						end
						function bJ.applyHidePlayers(bL, bM, bN)
							if bL ~= nil then
								aH.HideOthers = bL == _T
							end
							if bM ~= nil then
								aH.HideAllPlayers = bM == _T
							end
							if bN ~= nil then
								aH.HideChar = bN == _T
							end
							if not aO then
								return
							end
							for p, bO in _pr(M5.SavedHidePlayers) do
								if p and p.Parent then
									_pc(function()
										p.LocalTransparencyModifier = bO
									end)
								end
							end
							table.clear(M5.SavedHidePlayers)
							for _, bO in _ip(aO:GetPlayers()) do
								local bP = aH.HideAllPlayers
									or (bO == a5 and aH.HideChar)
									or (bO ~= a5 and aH.HideOthers)
								if bP and bO.Character then
									for _, d in _ip(bO.Character:GetDescendants()) do
										if d:IsA("BasePart") or d:IsA("Decal") then
											if M5.SavedHidePlayers[d] == nil then
												M5.SavedHidePlayers[d] = d.LocalTransparencyModifier
											end
											d.LocalTransparencyModifier = 1
										end
									end
								end
							end
						end
						function bJ.applyHideAllNames(bL)
							aH.HideAllNames = bL == _T
							if not aO then
								return
							end
							for _, bM in _ip(aO:GetPlayers()) do
								local bN = bM.Character and bj(bM.Character)
								if bN then
									bN.DisplayDistanceType = aH.HideAllNames and Enum.HumanoidDisplayDistanceType.None
										or Enum.HumanoidDisplayDistanceType.Viewer
								end
							end
						end
						function bJ.applyPotatoMode(bL)
							aH.PotatoMode = bL == _T
							local ws = bd()
							if aH.PotatoMode then
								bJ.applyNoShadows(_T)
								_pc(function()
									local r = settings().Rendering
									if M5.SavedQuality == nil then
										M5.SavedQuality = r.QualityLevel
									end
									r.QualityLevel = Enum.QualityLevel.Level01
								end)
								if ws then
									local bM = ws:FindFirstChildOfClass("Terrain")
									if bM then
										M5.SavedTerrain.WaterWaveSize = bM.WaterWaveSize
										M5.SavedTerrain.WaterReflectance = bM.WaterReflectance
										M5.SavedTerrain.WaterTransparency = bM.WaterTransparency
										bM.WaterWaveSize = 0
										bM.WaterReflectance = 0
										bM.WaterTransparency = 1
									end
									for _, bN in _ip(ws:GetDescendants()) do
										if
											bN:IsA("ParticleEmitter")
											or bN:IsA("Trail")
											or bN:IsA("Beam")
											or bN:IsA("Fire")
											or bN:IsA("Smoke")
											or bN:IsA("Sparkles")
										then
											if M5.SavedPotatoInsts[bN] == nil then
												M5.SavedPotatoInsts[bN] = { prop = "Enabled", val = bN.Enabled }
											end
											bN.Enabled = _F
										elseif bN:IsA("Decal") or bN:IsA("Texture") then
											if M5.SavedPotatoInsts[bN] == nil then
												M5.SavedPotatoInsts[bN] =
													{ prop = "Transparency", val = bN.Transparency }
											end
											bN.Transparency = 1
										elseif bN:IsA("BasePart") then
											bN.CastShadow = _F
										end
									end
								end
							else
								bJ.applyNoShadows(a7("NoShadows", _F))
								if M5.SavedQuality ~= nil then
									_pc(function()
										settings().Rendering.QualityLevel = M5.SavedQuality
									end)
									M5.SavedQuality = nil
								end
								if ws then
									local bM = ws:FindFirstChildOfClass("Terrain")
									if bM and M5.SavedTerrain.WaterWaveSize ~= nil then
										bM.WaterWaveSize = M5.SavedTerrain.WaterWaveSize
										bM.WaterReflectance = M5.SavedTerrain.WaterReflectance
										bM.WaterTransparency = M5.SavedTerrain.WaterTransparency
									end
								end
								table.clear(M5.SavedTerrain)
								for bM, bN in _pr(M5.SavedPotatoInsts) do
									if bM and bM.Parent then
										_pc(function()
											bM[bN.prop] = bN.val
										end)
									end
								end
								table.clear(M5.SavedPotatoInsts)
							end
						end
						function bJ.applyFpsCap(bL, bM)
							aH.FpsCapEnabled = bL == _T
							if bM ~= nil then
								aH.FPSCap = _tn(bM) or 0
							end
							if type(setfpscap) ~= "function" then
								return
							end
							if aH.FpsCapEnabled then
								local bN = _tn(aH.FPSCap) or 0
								_pc(setfpscap, bN <= 0 and 999 or bN)
							else
								_pc(setfpscap, 999)
							end
						end
						function bJ.applyNo3DRender(bL)
							aH.No3DRender = bL == _T
							if aQ and type(aQ.Set3dRenderingEnabled) == "function" then
								_pc(aQ.Set3dRenderingEnabled, aQ, not aH.No3DRender)
							end
						end
						function bK.applyInfZoom(bL)
							aH.InfZoom = bL == _T
							if not a5 then
								return
							end
							if aH.InfZoom then
								if aH.OrigZoom == nil then
									aH.OrigZoom = a5.CameraMaxZoomDistance
								end
								a5.CameraMaxZoomDistance = 100000
							elseif aH.OrigZoom ~= nil then
								a5.CameraMaxZoomDistance = aH.OrigZoom
							end
						end
						function bK.applyFOV(bL, bM)
							aH.FOVChanger = bL == _T
							if bM ~= nil then
								aH.FOV = _mc(_tn(bM) or 70, 30, 120)
							end
							local bN = be()
							if bN then
								if aH.FOVChanger then
									if M5.SavedFov == nil then
										M5.SavedFov = bN.FieldOfView
									end
									bN.FieldOfView = _tn(aH.FOV) or 70
								elseif M5.SavedFov ~= nil then
									bN.FieldOfView = M5.SavedFov
									M5.SavedFov = nil
								end
							end
						end
						function bK.applyForce3rdPerson(bL)
							aH.Force3rdPerson = bL == _T
							if not a5 then
								return
							end
							if aH.Force3rdPerson then
								if M5.SavedCamMode == nil then
									M5.SavedCamMode = a5.CameraMode
								end
								a5.CameraMode = Enum.CameraMode.Classic
							elseif M5.SavedCamMode ~= nil then
								a5.CameraMode = M5.SavedCamMode
								M5.SavedCamMode = nil
							end
						end
						function bK.applyNoCutscenes(bL)
							aH.NoCutscenes = bL == _T
							local bM = bf()
							if bM then
								bM:SetAttribute("CameralessCutscene", aH.NoCutscenes and _T or nil)
							end
							if not aH.NoCutscenes then
								if M5.NoCutsceneConn then
									_pc(M5.NoCutsceneConn.Disconnect, M5.NoCutsceneConn)
									M5.NoCutsceneConn = nil
								end
								return
							end
							local bN = be()
							if bN and bN.CameraType == Enum.CameraType.Scriptable and not M5.Freecam.active then
								bN.CameraType = Enum.CameraType.Custom
								local bO = bj()
								if bO then
									bN.CameraSubject = bO
								end
							end
						end
						function bK.applyFreecam(bL)
							aH.Freecam = bL == _T
							local fc = M5.Freecam
							if fc.wheelConn then
								_pc(fc.wheelConn.Disconnect, fc.wheelConn)
								fc.wheelConn = nil
							end
							local bM = be()
							local bN = bi()
							if aH.Freecam then
								fc.active = _T
								if bM then
									fc.cframe = bM.CFrame
									local _, y, _ = bM.CFrame:ToEulerAnglesYXZ()
									fc.yaw = y
									fc.pitch = 0
									fc.savedType = bM.CameraType
									bM.CameraType = Enum.CameraType.Scriptable
								end
								if bN then
									fc.anchored = bN.Anchored
									bN.Anchored = _T
								end
								if aS then
									fc.wheelConn = bA(aS.InputChanged:Connect(function(bO)
										if fc.active and bO.UserInputType == Enum.UserInputType.MouseWheel then
											aH.FreeCamSpeed =
												_mc((_tn(aH.FreeCamSpeed) or 60) + bO.Position.Z * 10, 10, 300)
										end
									end))
								end
							else
								fc.active = _F
								if bM then
									bM.CameraType = fc.savedType or Enum.CameraType.Custom
									local bO = bj()
									if bO then
										bM.CameraSubject = bO
									end
								end
								if bN and not M5.FreezeActive and not M5.SkyHealing then
									bN.Anchored = fc.anchored == _T
								end
							end
						end
						function bK.stepFreecam(dt)
							local fc = M5.Freecam
							if not fc.active then
								return
							end
							local bL = be()
							if not bL then
								return
							end
							if aS and aS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
								local bM = aS:GetMouseDelta()
								local bN = (_tn(aH.FreeCamSens) or 0.3) * 0.01
								fc.yaw -= bM.X * bN
								fc.pitch = _mc(fc.pitch - bM.Y * bN, -_mr(85), _mr(85))
							end
							local bM = _ca(0, fc.yaw, 0) * _ca(fc.pitch, 0, 0)
							local cf = _cf((fc.cframe or bL.CFrame).Position) * bM
							local bN = _V3.zero
							if aS then
								if aS:IsKeyDown(Enum.KeyCode.W) then
									bN += cf.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.S) then
									bN -= cf.LookVector
								end
								if aS:IsKeyDown(Enum.KeyCode.D) then
									bN += cf.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.A) then
									bN -= cf.RightVector
								end
								if aS:IsKeyDown(Enum.KeyCode.E) or aS:IsKeyDown(Enum.KeyCode.Space) then
									bN += _V3.yAxis
								end
								if aS:IsKeyDown(Enum.KeyCode.Q) or aS:IsKeyDown(Enum.KeyCode.LeftControl) then
									bN -= _V3.yAxis
								end
							end
							local bO = _tn(aH.FreeCamSpeed) or 60
							if aS and aS:IsKeyDown(Enum.KeyCode.LeftShift) then
								bO = bO * 2
							end
							if bN.Magnitude > 0 then
								cf = cf + bN.Unit * bO * (dt or 0.016)
							end
							fc.cframe = cf
							bL.CameraType = Enum.CameraType.Scriptable
							bL.CFrame = cf
						end
						function bK.setSpectate(bL, bM)
							local sp = M5.Spectate
							if sp.charConn then
								_pc(sp.charConn.Disconnect, sp.charConn)
								sp.charConn = nil
							end
							aH.Spectate = bL == _T
							if bM ~= nil then
								sp.targetName = bM
							end
							local bN = be()
							if not aH.Spectate or not sp.targetName or sp.targetName == "" or not aO then
								sp.active = _F
								if bN then
									local bO = bj()
									if bO then
										bN.CameraSubject = bO
									end
								end
								return
							end
							local bO = aO:FindFirstChild(sp.targetName)
							if not bO then
								sp.active = _F
								bl("Player not in this server", 3, "Spectate")
								return
							end
							sp.active = _T
							local function bP(ch)
								if ch then
									local h = ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5)
									if h and bN and sp.active then
										bN.CameraSubject = h
									end
								end
							end
							bP(bO.Character)
							sp.charConn = bA(bO.CharacterAdded:Connect(function(ch)
								if sp.active and not S.Unloaded then
									_tkw(0.5)
									bP(ch)
								end
							end))
						end
						function bJ.step()
							if S.Unloaded then
								return
							end
							if aH.DayTime and aR then
								local hr = _tn(aH.TimeOfDayHour) or 14
								if _ma(aR.ClockTime - hr) > 0.05 then
									aR.ClockTime = hr
								end
							end
							if aH.CustomAmbient and aR then
								local c = aH.WorldAmbient or _cr(165, 165, 165)
								aR.Ambient = c
								aR.OutdoorAmbient = c
							end
							if aH.Force3rdPerson and a5 and a5.CameraMode ~= Enum.CameraMode.Classic then
								a5.CameraMode = Enum.CameraMode.Classic
							end
							if aH.HideAllNames then
								bJ.applyHideAllNames(_T)
							end
							if aH.NoCutscenes then
								local bL = be()
								if bL and bL.CameraType == Enum.CameraType.Scriptable and not M5.Freecam.active then
									bL.CameraType = Enum.CameraType.Custom
									local bM = bj()
									if bM then
										bL.CameraSubject = bM
									end
								end
							end
						end
						function bJ.renderStep(dt)
							if S.Unloaded then
								return
							end
							bK.stepFreecam(dt)
							if aH.FOVChanger then
								local bL = be()
								local bM = _tn(aH.FOV) or 70
								if bL and bL.FieldOfView ~= bM then
									bL.FieldOfView = bM
								end
							end
						end
						function bJ.restoreAll()
							bK.applyFreecam(_F)
							bK.setSpectate(_F, nil)
							bK.applyFOV(_F)
							bK.applyForce3rdPerson(_F)
							bK.applyInfZoom(_F)
							bK.applyNoCutscenes(_F)
							bJ.applyNo3DRender(_F)
							bJ.applyFpsCap(_F)
							bJ.applyPotatoMode(_F)
							bJ.applyHideMap(_F)
							bJ.applyHidePlayers(_F, _F, _F)
							bJ.applyHideAllNames(_F)
							bJ.applyXRay(_F)
							bJ.applyCustomAmbient(_F)
							bJ.applyDayTime(_F)
							bJ.applyNoAtmosphere(_F)
							bJ.applyNoFog(_F)
							bJ.applyNoShadows(_F)
							bJ.applyFullbright(_F)
						end
					end
					local bL = bz.Server or {}
					local bM = bz.Webhook or {}
					bz.Server = bL
					bz.Webhook = bM
					do
						local bN = {
							"mod",
							"staff",
							"owner",
							"developer",
							"helper",
							"manager",
							"moderator",
							"admin",
							"administrator",
							"dev",
							"tester",
							"qa",
						}
						function bL.getServerAgeText()
							local ws = bd()
							local t = ws and ws.DistributedGameTime or 0
							return _sf("Server age: %dh %dm %ds", _mf(t / 3600), _mf((t % 3600) / 60), _mf(t % 60))
						end
						function bL.getJoinLink()
							return _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
						end
						function bL.copyServerLink()
							local bO = bL.getJoinLink()
							if bx(bO) then
								bl("Server link copied", 3, "Server")
							else
								bl("Link: " .. bO, 5, "Server")
							end
							return bO
						end
						function bL.setupQueueOnTeleport()
							if not aH.QueueOnTeleport then
								return
							end
							local bO = (type(queue_on_teleport) == "function" and queue_on_teleport)
								or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
								or (
									type(fluxus) == "table"
									and type(fluxus.queue_on_teleport) == "function"
									and fluxus.queue_on_teleport
								)
							local bP = _ts(a7("LoaderScript", "") or "")
							if type(bO) == "function" and bP ~= "" then
								_pc(bO, bP)
							end
						end
						function bL.rejoin(bO)
							if not aT or not a5 then
								return _F
							end
							if bO or aH.RejoinSameSpot then
								bG.saveRejoinSpot()
							end
							bL.setupQueueOnTeleport()
							bl("Rejoining server...", 3, "Rejoin")
							local ok = _pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, game.JobId, a5)
							if not ok then
								_pc(aT.Teleport, aT, game.PlaceId, a5)
							end
							return ok
						end
						function bL.fetchPublicServers(bO)
							local bP = bO == "Desc" and "Desc" or "Asc"
							local bQ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bP
							)
							local ok, bR = _pc(game.HttpGet, game, bQ)
							if not ok or type(bR) ~= "string" or not aU then
								return {}
							end
							local bS, bT = _pc(aU.JSONDecode, aU, bR)
							if not bS or type(bT) ~= "table" or type(bT.data) ~= "table" then
								return {}
							end
							local bU = {}
							for _, bV in _ip(bT.data) do
								if type(bV) == "table" and bV.id and bV.id ~= game.JobId then
									local bW = _tn(bV.playing) or 0
									local bX = _tn(bV.maxPlayers) or 100
									if bW < bX then
										_tin(bU, bV)
									end
								end
							end
							return bU
						end
						function bL.hop(bO)
							if not aT or not a5 then
								return _F
							end
							local bP = bO or _ts(aH.HopTo or "Random")
							local bQ = (bP == "Fullest") and "Desc" or "Asc"
							local bR = bL.fetchPublicServers(bQ)
							if #bR == 0 then
								bl("No available servers found, rejoining...", 3, "Server Hop")
								return bL.rejoin(_F)
							end
							local bS
							if bP == "Smallest" then
								table.sort(bR, function(a, b)
									return (_tn(a.playing) or 0) < (_tn(b.playing) or 0)
								end)
								bS = bR[1]
							elseif bP == "Fullest" then
								table.sort(bR, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
								bS = bR[1]
							elseif bP == "Lowest Ping" then
								table.sort(bR, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
								bS = bR[1]
							else
								bS = bR[math.random(1, #bR)]
							end
							if not bS or not bS.id then
								bl("No other server found", 3, "Server Hop")
								return _F
							end
							bL.setupQueueOnTeleport()
							bl(_sf("Hopping to a server with %d players", _tn(bS.playing) or 0), 3, "Server Hop")
							local ok = _pc(aT.TeleportToPlaceInstance, aT, game.PlaceId, bS.id, a5)
							if not ok then
								bl("Couldn't join that server", 3, "Server Hop")
							end
							return ok
						end
						function bL.joinByLink(bO)
							local s = _ts(bO or ""):gsub("^%s+", ""):gsub("%s+$", "")
							if s == "" then
								bl("Paste a server link or ID", 3, "Join By Link")
								return _F
							end
							local bP = s:match("placeId=(%d+)") or s:match("/games/(%d+)/")
							local bQ = s:match("gameInstanceId=([%w%-]+)")
							if not bQ and s:match("^[%w%-]+$") and #s >= 16 then
								bQ = s
							end
							if not bQ then
								bl("That isn't a server link", 3, "Join By Link")
								return _F
							end
							local bR = _tn(bP) or game.PlaceId
							bL.setupQueueOnTeleport()
							local ok = _pc(aT.TeleportToPlaceInstance, aT, bR, bQ, a5)
							if not ok then
								bl("Couldn't join that server", 3, "Join By Link")
							end
							return ok
						end
						function bL.applyAutoRejoin(bO)
							aH.AutoRejoin = bO == _T
							if M5.AutoRejoinConn then
								_pc(M5.AutoRejoinConn.Disconnect, M5.AutoRejoinConn)
								M5.AutoRejoinConn = nil
							end
							if M5.AutoRejoinErrConn then
								_pc(M5.AutoRejoinErrConn.Disconnect, M5.AutoRejoinErrConn)
								M5.AutoRejoinErrConn = nil
							end
							if not aH.AutoRejoin then
								return
							end
							if aT and aT.TeleportInitFailed then
								M5.AutoRejoinConn = bA(aT.TeleportInitFailed:Connect(function()
									if aH.AutoRejoin and not S.Unloaded then
										_tkd(2, function()
											if aH.AutoRejoin and not S.Unloaded then
												bL.rejoin(_F)
											end
										end)
									end
								end))
							end
							if a4 and a4.ErrorMessageChanged then
								M5.AutoRejoinErrConn = bA(a4.ErrorMessageChanged:Connect(function(bP)
									if aH.AutoRejoin and not S.Unloaded and type(bP) == "string" and bP ~= "" then
										_tkd(1.5, function()
											if aH.AutoRejoin and not S.Unloaded then
												bL.rejoin(_F)
											end
										end)
									end
								end))
							end
						end
						function bG.checkStaffPlayer(bO)
							if not bO or bO == a5 or not aH.StaffDetect then
								return
							end
							if M5.ModAlerted[bO.UserId] then
								return
							end
							local ln = _slw(bO.Name)
							local ld = _slw(bO.DisplayName)
							local bP = nil
							for _, kw in _ip(bN) do
								if ln:find(kw, 1, _T) or ld:find(kw, 1, _T) then
									bP = kw
									break
								end
							end
							if not bP and game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								_tks(function()
									local ok, bQ = _pc(bO.GetRoleInGroup, bO, game.CreatorId)
									if ok and type(bQ) == "string" and bQ ~= "Guest" then
										local lr = _slw(bQ)
										for _, kw in _ip(bN) do
											if lr:find(kw, 1, _T) then
												M5.ModAlerted[bO.UserId] = _T
												bl(
													"STAFF DETECTED: " .. bO.Name .. " (" .. bQ .. ")",
													10,
													"Staff Detector",
													"Warning"
												)
												if aH.StaffKick or aH.SafeMode then
													if a5 then
														a5:Kick(
															"KatalystHub Staff Detector: "
																.. bO.Name
																.. " ("
																.. bQ
																.. ")"
														)
													end
												end
												return
											end
										end
									end
								end)
							elseif bP then
								M5.ModAlerted[bO.UserId] = _T
								bl("STAFF DETECTED: " .. bO.Name .. " (" .. bP .. ")", 10, "Staff Detector", "Warning")
								if aH.StaffKick or aH.SafeMode then
									if a5 then
										a5:Kick("KatalystHub Staff Detector: " .. bO.Name)
									end
								end
							end
						end
						function bG.checkLegacyPlayer(bO)
							if not bO or bO == a5 or not aH.LegacyDetector then
								return
							end
							if M5.LegacyAlerted[bO.UserId] then
								return
							end
							local bP = bO:GetAttribute("Legacy") == _T or bO:GetAttribute("AlphaTester") == _T
							if not bP and bO.Character then
								for _, ch in _ip(bO.Character:GetChildren()) do
									if ch:IsA("Accessory") and _slw(ch.Name):find("legacy", 1, _T) then
										bP = _T
										break
									end
								end
							end
							if bP then
								M5.LegacyAlerted[bO.UserId] = _T
								bl("A Legacy player is in your game. (" .. bO.Name .. ")", 6, "Legacy")
							end
						end
						function bG.scanAllPlayers()
							if not aO then
								return
							end
							for _, bO in _ip(aO:GetPlayers()) do
								if bO ~= a5 then
									bG.checkStaffPlayer(bO)
									bG.checkLegacyPlayer(bO)
								end
							end
						end
						function bG.stepKickNearby()
							if not aH.KickNearby or not aO then
								return
							end
							local bO = bi()
							if not bO then
								return
							end
							local bP = _tn(aH.KickNearbyDist) or 80
							for _, bQ in _ip(aO:GetPlayers()) do
								if bQ ~= a5 and bQ.Character then
									local r = bi(bQ.Character)
									if r and (bO.Position - r.Position).Magnitude <= bP then
										if a5 then
											a5:Kick("KatalystHub Safe Mode: " .. bQ.Name .. " came nearby")
										end
										return
									end
								end
							end
						end
						function bG.setKickTimer(bO, bP)
							aH.KickTimer = bO == _T
							if bP ~= nil then
								aH.KickTimerMins = _mx(1, _tn(bP) or 30)
							end
							if aH.KickTimer then
								M5.KickTimerStart = bm()
								bl(
									"Will leave server in " .. _ts(aH.KickTimerMins or 30) .. " minutes",
									3,
									"Kick Timer"
								)
							else
								M5.KickTimerStart = nil
							end
						end
						function bG.setHopTimer(bO, bP)
							aH.HopTimer = bO == _T
							if bP ~= nil then
								aH.HopTimerMinutes = _mx(1, _tn(bP) or 20)
							end
							if aH.HopTimer then
								M5.HopTimerStart = bm()
								bl(
									"Server Hop timer set for " .. _ts(aH.HopTimerMinutes or 20) .. " minutes",
									3,
									"Hop Timer"
								)
							else
								M5.HopTimerStart = nil
							end
						end
						function bG.applyAntiKick(bO)
							aH.AntiKick = bO == _T
							if not aH.AntiKick or M5.AntiKickHooked then
								return
							end
							if type(hookmetamethod) ~= "function" then
								bl("Your executor can't block kicks", 4, "Anti Kick")
								return
							end
							local ok, bP = _pc(function()
								local bQ = type(newcclosure) == "function" and newcclosure
									or function(f)
										return f
									end
								return hookmetamethod(
									game,
									"__namecall",
									bQ(function(self, ...)
										if aH.AntiKick and not S.Unloaded and not checkcaller() and self == a5 then
											local bR = type(getnamecallmethod) == "function" and getnamecallmethod()
												or ""
											if bR == "Kick" or bR == "kick" then
												return nil
											end
										end
										return M5.AntiKickOrig(self, ...)
									end)
								)
							end)
							if ok and type(bP) == "function" then
								M5.AntiKickOrig = bP
								M5.AntiKickHooked = _T
							else
								bl("Your executor can't block kicks", 4, "Anti Kick")
							end
						end
						function bG.applyAntiAFK(bO)
							aH.AntiAFK = bO == _T
							a9("AntiAFK")
							if M5.AfkIdledConn then
								_pc(M5.AfkIdledConn.Disconnect, M5.AfkIdledConn)
								M5.AfkIdledConn = nil
							end
							if aH.AntiAFK and a5 and a5.Idled then
								M5.AfkIdledConn = bA(a5.Idled:Connect(function()
									if not aH.AntiAFK or S.Unloaded then
										return
									end
									a6("AntiAFK.Idled", function()
										if aV then
											aV:CaptureController()
											aV:ClickButton2(_v2(0, 0))
										end
									end)
								end))
							end
						end
						function bG.applyHideScreen(bO)
							aH.HideScreen = bO == _T
							if M5.AfkGui and M5.AfkGui.Parent then
								_pc(M5.AfkGui.Destroy, M5.AfkGui)
								M5.AfkGui = nil
							end
							if not aH.HideScreen then
								return
							end
							local bP = bo()
							if not bP then
								return
							end
							local bQ = _iw("ScreenGui")
							bQ.Name = "_KH_PS2_HideScreen"
							bQ.IgnoreGuiInset = _T
							bQ.DisplayOrder = 500
							bQ.ResetOnSpawn = _F
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(12, 12, 16)
							bg.BorderSizePixel = 0
							bg.Parent = bQ
							local bR = _iw("TextLabel")
							bR.Name = "Stats"
							bR.AnchorPoint = _v2(0.5, 0.5)
							bR.Position = _us(0.5, 0.5)
							bR.Size = _uo(480, 120)
							bR.BackgroundTransparency = 1
							bR.Font = Enum.Font.GothamBold
							bR.TextSize = 18
							bR.TextColor3 = _cr(235, 235, 245)
							bR.Text = "KATALYST — AFK MODE"
							bR.Parent = bg
							bQ.Parent = bP
							M5.AfkGui = bQ
						end
						function bG.applyJoinLeaveLog(bO)
							aH.JoinLeaveLog = bO == _T
							bB(M5.JoinLeaveConns)
							if not aH.JoinLeaveLog or not aO then
								return
							end
							bA(
								aO.PlayerAdded:Connect(function(bP)
									if aH.JoinLeaveLog and not S.Unloaded then
										bl(bP.Name .. " joined the server", 3, "Server Log")
									end
								end),
								M5.JoinLeaveConns
							)
							bA(
								aO.PlayerRemoving:Connect(function(bP)
									if aH.JoinLeaveLog and not S.Unloaded then
										bl(bP.Name .. " left the server", 3, "Server Log")
									end
								end),
								M5.JoinLeaveConns
							)
						end
						function bG.applyChatLogger(bO)
							aH.ChatLogger = bO == _T
							bB(M5.ChatLogConns)
							if not aH.ChatLogger then
								return
							end
							if a1 and a1.MessageReceived then
								bA(
									a1.MessageReceived:Connect(function(bP)
										if not aH.ChatLogger or S.Unloaded or not bP then
											return
										end
										local bQ = bP.TextSource and bP.TextSource.Name or "?"
										local bR = _sf("[%s] %s: %s", os.date("%H:%M:%S"), _ts(bQ), _ts(bP.Text or ""))
										if type(appendfile) == "function" then
											_pc(appendfile, "KatalystHub/ProjectSlayers2/chatlogs.txt", bR .. "\n")
										end
									end),
									M5.ChatLogConns
								)
							elseif aO then
								for _, bP in _ip(aO:GetPlayers()) do
									bA(
										bP.Chatted:Connect(function(bQ)
											if aH.ChatLogger and not S.Unloaded then
												local bR =
													_sf("[%s] %s: %s", os.date("%H:%M:%S"), bP.Name, _ts(bQ or ""))
												if type(appendfile) == "function" then
													_pc(
														appendfile,
														"KatalystHub/ProjectSlayers2/chatlogs.txt",
														bR .. "\n"
													)
												end
											end
										end),
										M5.ChatLogConns
									)
								end
							end
						end
						local function bO(bP)
							if bP == "ouwigahara" then
								local u = _ts(aH.OuwWebhookURL or "")
								if u ~= "" then
									return u
								end
							elseif bP == "progress" then
								local u = _ts(aH.ProgressWebhookURL or "")
								if u ~= "" then
									return u
								end
							end
							return _ts(aH.WebhookURL or "")
						end
						function bM.send(bP, bQ, bR, bS)
							local bT = bO(bP)
							if bT == "" or not bT:find("^https?://") then
								return _F, "no webhook URL"
							end
							local bU = bu()
							if not bU or not aU then
								return _F, "no http request"
							end
							local bV = 0x5865F2
							if bS == "good" then
								bV = 0x57F287
							elseif bS == "warn" then
								bV = 0xFEE75C
							elseif bS == "bad" then
								bV = 0xED4245
							end
							local bW = type(bR) == "table" and _tcc(bR, "\n") or _ts(bR or "")
							local bX = {
								username = "Katalyst — Project Slayers 2",
								embeds = {
									{
										title = _ts(bQ or "Notification"),
										description = bW,
										color = bV,
										fields = {
											{ name = "Player", value = a5 and a5.Name or "Unknown", inline = _T },
											{ name = "Place", value = _ts(game.PlaceId), inline = _T },
											{ name = "Age", value = bL.getServerAgeText(), inline = _T },
										},
										footer = { text = "github.com/everylunchroo/katalyst-archive | JobId: " .. _ts(game.JobId) },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							local ok, bY = _pc(
								bU,
								{
									Url = bT,
									Method = "POST",
									Headers = { ["Content-Type"] = "application/json" },
									Body = aU:JSONEncode(bX),
								}
							)
							if not ok then
								warn("[KatalystHub] Webhook error: " .. _ts(bY))
								return _F, _ts(bY)
							end
							return _T
						end
						function bM.test()
							local bP = bO("progress")
							if bP == "" then
								bl("Set a webhook URL first", 3, "Webhook")
								return _F
							end
							local ok, bQ =
								bM.send("progress", "Webhook test", { "Your progress webhooks work." }, "good")
							if ok then
								bl("Test sent", 3, "Webhook")
							else
								bl("Webhook error: " .. _ts(bQ), 4, "Webhook")
							end
							return ok
						end
						local bP = bn()
						bP._zhSendWebhook = function(bQ)
							if type(bQ) == "table" then
								return bM.send(bQ.kind or "progress", bQ.title, bQ.lines or bQ.description, bQ.tone)
							end
							return bM.send("progress", "Katalyst", { _ts(bQ or "") }, "good")
						end
						bP._zhSendRunWebhook = function(bQ)
							if aH.OuwWebhookEnabled then
								return bM.send(
									"ouwigahara",
									"Ouwigahara Run Complete",
									bQ or { "Run completed." },
									"good"
								)
							end
							return _F
						end
						local bQ = 0
						function bG.step()
							if S.Unloaded then
								return
							end
							bG.stepSkyHeal()
							bG.stepAutoRetreat()
							bG.stepKickNearby()
							local bR = bm()
							if aH.KickTimer and M5.KickTimerStart then
								local bS = (_tn(aH.KickTimerMins) or 30) * 60
								if (bR - M5.KickTimerStart) >= bS and a5 then
									M5.KickTimerStart = nil
									a5:Kick("KatalystHub Kick Timer expired")
									return
								end
							end
							if aH.HopTimer and M5.HopTimerStart then
								local bS = (_tn(aH.HopTimerMinutes) or 20) * 60
								if (bR - M5.HopTimerStart) >= bS then
									M5.HopTimerStart = nil
									bl("Time's up, hopping servers", 3, "Hop Timer")
									bL.hop()
									return
								end
							end
							if aH.AntiAFK and (bR - M5.LastAfkPulse) >= 120 then
								M5.LastAfkPulse = bR
								a6("AntiAFK.Pulse", function()
									if aV then
										aV:CaptureController()
										aV:ClickButton2(_v2(0, 0))
									end
								end)
							end
							if (bR - bQ) >= 1.0 then
								bQ = bR
								if aH.StaffDetect or aH.LegacyDetector then
									bG.scanAllPlayers()
								end
								if aH.HideScreen and M5.AfkGui and M5.AfkGui.Parent then
									local bg = M5.AfkGui:FindFirstChildOfClass("Frame")
									local bS = bg and bg:FindFirstChild("Stats")
									if bS and bS:IsA("TextLabel") then
										local bT = a3 and _mf(a3:GetTotalMemoryUsageMb()) or 0
										bS.Text = _sf(
											"KATALYST — AFK MODE\nUptime: %s | %s\nMemory: %d MB",
											bD(os.clock() - M5.StartClock),
											bL.getServerAgeText(),
											bT
										)
									end
								end
							end
						end
						function bG.restoreAll()
							bG.applyHideScreen(_F)
							bG.applyAntiAFK(_F)
							bG.applyJoinLeaveLog(_F)
							bG.applyChatLogger(_F)
							bG.bindDeathRecovery(_F)
							bL.applyAutoRejoin(_F)
							M5.KickTimerStart = nil
							M5.HopTimerStart = nil
						end
					end
					do
						local bN = aE and aE.Options or {}
						local function bO(bP, fn)
							local bQ = bN[bP]
							if type(bQ) == "table" and type(bQ.OnChanged) == "function" then
								bQ:OnChanged(function(v)
									a6("Opt:" .. bP, fn, v)
								end)
							end
						end
						local function bP(gb, bQ, bR)
							if gb and by(bQ) and type(gb.AddToggle) == "function" then
								return gb:AddToggle(bQ, bR)
							end
							return nil
						end
						local function bQ(gb, bR, bS)
							if gb and by(bR) and type(gb.AddSlider) == "function" then
								return gb:AddSlider(bR, bS)
							end
							return nil
						end
						local function bR(gb, bS, bT)
							if gb and by(bS) and type(gb.AddDropdown) == "function" then
								return gb:AddDropdown(bS, bT)
							end
							return nil
						end
						local function bS(gb, bT, bU)
							if gb and by(bT) and type(gb.AddInput) == "function" then
								return gb:AddInput(bT, bU)
							end
							return nil
						end
						local function bT(gb, bU, bV)
							if gb and by(bU) and type(gb.AddColorPicker) == "function" then
								return gb:AddColorPicker(bU, bV)
							end
							return nil
						end
						local function bU(gb, bV, bW)
							if gb and not M5.ButtonsAdded[bV] and type(gb.AddButton) == "function" then
								M5.ButtonsAdded[bV] = _T
								return gb:AddButton(bW)
							end
							return nil
						end
						local function bV(gb, bW, a, b)
							if gb and not M5.ButtonsAdded[bW] and type(gb.AddButtonRow) == "function" then
								M5.ButtonsAdded[bW] = _T
								return gb:AddButtonRow(a, b)
							end
							return nil
						end
						bO("Speedhack", function(v)
							bF.setSpeed(v, aH.SpeedhackSpeed)
						end)
						bO("SpeedhackSpeed", function(v)
							bF.setSpeed(aH.Speedhack, v)
						end)
						bO("Fly", function(v)
							bF.setFly(v, aH.FlySpeed)
						end)
						bO("FlySpeed", function(v)
							bF.setFly(aH.Fly, v)
						end)
						bO("InfiniteJump", function(v)
							bF.setInfiniteJump(v, aH.InfiniteJumpHeight)
						end)
						bO("Noclip", function(v)
							bF.setNoclip(v)
						end)
						bO("NoKillbricks", function(v)
							bF.setNoKillbricks(v)
						end)
						bO("SkyHeal", function(v)
							aH.SkyHeal = v == _T
						end)
						bO("SkyHealPct", function(v)
							aH.SkyHealPct = _tn(v) or 30
						end)
						bO("Fullbright", function(v)
							bJ.applyFullbright(v)
						end)
						bO("InfZoom", function(v)
							bK.applyInfZoom(v)
						end)
						bO("KickNearby", function(v)
							aH.KickNearby = v == _T
						end)
						bO("KickNearbyDist", function(v)
							aH.KickNearbyDist = _tn(v) or 80
						end)
						bO("AntiAFK", function(v)
							bG.applyAntiAFK(v)
						end)
						local function bW()
							aH.ESPLoop = _F
							a9("ESPLoop")
							a_("")
						end
						bO("MobESP", function(v)
							aH.MobESP = v == _T
							bW()
							if v then
								bI.scanWorld()
							end
						end)
						bO("NPCESP", function(v)
							aH.NPCESP = v == _T
							bW()
							if v then
								bI.scanWorld()
							end
						end)
						bO("LilyESP", function(v)
							aH.LilyESP = v == _T
							bW()
							if v then
								bI.scanWorld()
							end
						end)
						bO("ItemESP", function(v)
							aH.ItemESP = v == _T
							bW()
							if v then
								bI.scanWorld()
							end
						end)
						local bX = aG.MoveTab
						if bX and type(bX.AddGroupbox) == "function" then
							local bY = bX:AddGroupbox("Extra Movement & Survival", "wind")
							bQ(bY, "InfiniteJumpHeight", {
								Text = "Jump Height",
								Description = "How high Infinite Jump launches you",
								Default = 55,
								Min = 20,
								Max = 200,
								Decimals = 0,
								Callback = function(v)
									aH.InfiniteJumpHeight = _tn(v) or 55
								end,
							})
							bP(bY, "BunnyHop", {
								Text = "Bunny Hop",
								Description = "Automatically jump again the instant you touch the ground",
								Default = _F,
								Callback = function(v)
									bF.setBunnyHop(v)
								end,
							})
							bP(bY, "JumpFix", {
								Text = "Ignore Jump Lock",
								Description = "Jump even when the game tries to stop you",
								Default = _F,
								Callback = function(v)
									bF.setJumpFix(v)
								end,
							})
							bP(bY, "InfClimb", {
								Text = "Inf Climb",
								Description = "Keeps climbing stamina at maximum so you never fall off walls",
								Default = _F,
								Callback = function(v)
									bF.setInfClimb(v)
								end,
							})
							bP(bY, "InfHorseStamina", {
								Text = "Inf Horse Stamina",
								Description = "Your horse never runs out of stamina",
								Default = _F,
								Callback = function(v)
									bF.setInfHorseStamina(v)
								end,
							})
							bP(bY, "NoDrown", {
								Text = "No Drown",
								Description = "Keeps breath at maximum so you never take drowning damage",
								Default = _F,
								Callback = function(v)
									bF.setNoDrown(v)
								end,
							})
							bP(bY, "ClickTP", {
								Text = "Click TP",
								Description = "Right-click anywhere on the map to teleport there",
								Default = _F,
								Callback = function(v)
									bF.setClickTP(v)
								end,
							})
							bP(bY, "FreezeChar", {
								Text = "Freeze Character",
								Default = _F,
								Callback = function(v)
									bF.setFreeze(v)
								end,
							})
							bP(bY, "SitPlayer", {
								Text = "Force Sit",
								Default = _F,
								Callback = function(v)
									bF.setSit(v)
								end,
							})
							bP(bY, "SpinPlayer", {
								Text = "Spin Character",
								Default = _F,
								Callback = function(v)
									bF.setSpin(v, aH.SpinSpeed)
								end,
							})
							bQ(bY, "SpinSpeed", {
								Text = "Spin Speed",
								Default = 15,
								Min = 1,
								Max = 60,
								Decimals = 0,
								Callback = function(v)
									aH.SpinSpeed = _tn(v) or 15
								end,
							})
							bP(bY, "NoAnims", {
								Text = "No Anims",
								Description = "Stop all character animations",
								Default = _F,
								Callback = function(v)
									bF.setNoAnims(v)
								end,
							})
							bP(bY, "AnimSpeed", {
								Text = "Anim Speed",
								Description = "Make your animations play faster or slower",
								Default = _F,
								Callback = function(v)
									bF.setAnimSpeed(v, aH.AnimSpeedSlider)
								end,
							})
							bQ(bY, "AnimSpeedSlider", {
								Text = "Animation Multiplier",
								Default = 1.5,
								Min = 0.1,
								Max = 5.0,
								Decimals = 2,
								Callback = function(v)
									bF.setAnimSpeed(aH.AnimSpeed, v)
								end,
							})
							local bZ = bX:AddGroupbox("Retreat & Death Recovery", "rotate-ccw")
							bP(bZ, "AutoRetreat", {
								Text = "Auto Retreat",
								Description = "Teleport to your retreat point when health gets low",
								Default = _F,
								Callback = function(v)
									aH.AutoRetreat = v == _T
								end,
							})
							bQ(bZ, "RetreatHP", {
								Text = "Retreat At HP %",
								Default = 25,
								Min = 5,
								Max = 80,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									aH.RetreatHP = _tn(v) or 25
								end,
							})
							bV(bZ, "RetreatBtns", {
								Text = "Set Retreat Position",
								Func = function()
									bG.setRetreatSpot()
								end,
							}, {
								Text = "Clear Retreat Position",
								Func = function()
									bG.clearRetreatSpot()
								end,
							})
							bP(bZ, "TPOnDeath", {
								Text = "TP Back on Death",
								Description = "Returns you to where you died upon respawning",
								Default = _F,
								Callback = function(v)
									bG.bindDeathRecovery(v)
								end,
							})
							bP(bZ, "TeleportUseGlide", {
								Text = "Glide For Teleports",
								Description = "Smoothly flies to destinations instead of snapping",
								Default = _F,
								Callback = function(v)
									aH.TeleportUseGlide = v == _T
								end,
							})
							bQ(bZ, "TweenSpeed", {
								Text = "Glide Speed",
								Default = 140,
								Min = 40,
								Max = 350,
								Decimals = 0,
								Callback = function(v)
									aH.TweenSpeed = _tn(v) or 140
								end,
							})
						end
						local bY = aG.VisualsTab
						if bY and type(bY.AddGroupbox) == "function" then
							local bZ = bY:AddGroupbox("Villages, Trainers & Places", "map")
							local b0 = {}
							for _, pl in _ip(bH.PLACES) do
								_tin(b0, pl.Name)
							end
							aH.LocationPick = aH.LocationPick or b0[1]
							bR(bZ, "LocationPick", {
								Text = "Village / Landmark",
								Values = b0,
								Default = b0[1],
								Callback = function(v)
									aH.LocationPick = v
								end,
							})
							bU(bZ, "GoThereBtn", {
								Text = "Teleport to Location",
								Func = function()
									bH.toPlace(aH.LocationPick)
								end,
							})
							aH.TrainerPick = aH.TrainerPick or bH.TRAINERS[1]
							bR(bZ, "TrainerPick", {
								Text = "Breathing / Style Trainer",
								Values = bH.TRAINERS,
								Default = bH.TRAINERS[1],
								Callback = function(v)
									aH.TrainerPick = v
								end,
							})
							bU(bZ, "GoTrainerBtn", {
								Text = "Teleport to Trainer",
								Func = function()
									bH.toTrainer(aH.TrainerPick)
								end,
							})
							local b1, b2 = bH.getPlaceChoices()
							aH.PlacePicker = aH.PlacePicker or b1[1]
							bR(bZ, "PlacePicker", {
								Text = "Game Place",
								Values = b1,
								Default = b1[1],
								Callback = function(v)
									aH.PlacePicker = v
								end,
							})
							bU(bZ, "PlaceTeleportBtn", {
								Text = "Teleport To Place",
								Func = function()
									local b3 = b2[aH.PlacePicker]
									bH.teleportToPlace(b3)
								end,
							})
							bV(bZ, "SpecialNpcTPBtns", {
								Text = "TP to Muzan",
								Func = function()
									bH.toMuzan()
								end,
							}, {
								Text = "TP to Black Marketer",
								Func = function()
									bH.toBlackMarketer()
								end,
							})
							bV(bZ, "LilyShrineBtns", {
								Text = "TP to Nearest Lily",
								Func = function()
									bH.toNearestLily()
								end,
							}, {
								Text = "Unlock All Shrines",
								Func = function()
									bH.unlockAllShrines()
								end,
							})
							if bN.NPCTPSelect and type(bN.NPCTPSelect.SetValues) == "function" then
								bN.NPCTPSelect:SetValues(bH.getAllNPCNames())
							end
							local b3 = bY:AddGroupbox("Players, Saved Spots & Coords", "navigation")
							local b4 = bH.getPlayerNames()
							bR(b3, "AttachTargetPlayer", {
								Text = "Attach Target",
								Description = "Pick a player to stick to",
								Values = b4,
								Default = b4[1],
								Callback = function(v)
									aH.AttachTargetPlayer = v
									aH.PlrTPSelect = v
								end,
							})
							bR(b3, "PlrTPSelect", {
								Text = "Target Player",
								Values = b4,
								Default = b4[1],
								Callback = function(v)
									aH.PlrTPSelect = v
									aH.AttachTargetPlayer = v
								end,
							})
							local b5 = bH
							function b5.isParkourDungeonActive()
								local b6 = workspace:FindFirstChild("Debree")
								return (b6 and b6:FindFirstChild("Parkour Dungeon") ~= nil)
									or (a5 and a5:FindFirstChild("PlayerGui") and a5.PlayerGui:FindFirstChild(
										"ComponentsHolder"
									) and a5.PlayerGui.ComponentsHolder:FindFirstChild("ParkourTrainingUI", _T) ~= nil)
									or _F
							end
							function b5.getParkourLeavePad()
								local b6 = workspace:FindFirstChild("Map")
								local b7 = b6 and b6:FindFirstChild("Shops")
								return b7 and b7:FindFirstChild("LeavePad") or nil
							end
							bV(b3, "PlrTPBtns", {
								Text = "Teleport to Player",
								Func = function()
									bH.toPlayer(aH.PlrTPSelect)
								end,
							}, {
								Text = "Refresh Players",
								Func = function()
									local b6 = bH.getPlayerNames()
									if bN.PlrTPSelect and bN.PlrTPSelect.SetValues then
										bN.PlrTPSelect:SetValues(b6)
									end
									if bN.SpectatePlayers and bN.SpectatePlayers.SetValues then
										bN.SpectatePlayers:SetValues(b6)
									end
									if bN.ESPTargetPlayer and bN.ESPTargetPlayer.SetValues then
										bN.ESPTargetPlayer:SetValues(b6)
									end
									bl("Refreshed " .. _ts(#b6) .. " players", 2, "Players")
								end,
							})
							bP(b3, "Attach", {
								Text = "Attach to Player",
								Description = "Auto teleport to and stick to the selected player",
								Default = _F,
								Callback = function(v)
									aH.Attach = v == _T
								end,
							})
							bR(b3, "AttachMode", {
								Text = "Attach Position",
								Values = { "Behind", "Above", "Below", "In Front" },
								Default = "Behind",
								Callback = function(v)
									aH.AttachMode = v
								end,
							})
							bQ(b3, "AttachDist", {
								Text = "Attach Distance",
								Default = 4,
								Min = 1,
								Max = 25,
								Decimals = 0,
								Callback = function(v)
									aH.AttachDist = _tn(v) or 4
								end,
							})
							bU(b3, "FlingPlayerBtn", {
								Text = "Fling Player",
								Risky = _T,
								Func = function()
									bH.flingPlayer(aH.PlrTPSelect)
								end,
							})
							bR(b3, "SpectatePlayers", {
								Text = "Spectate Player",
								Values = b4,
								Default = b4[1],
								Callback = function(v)
									aH.SpectateTarget = v
									if aH.Spectate then
										bK.setSpectate(_T, v)
									end
								end,
							})
							bP(b3, "Spectate", {
								Text = "Spectate / Stop",
								Default = _F,
								Callback = function(v)
									bK.setSpectate(v, aH.SpectateTarget)
								end,
							})
							bS(b3, "NewSpotName", {
								Text = "Spot Name",
								Placeholder = "Name for a new spot",
								Callback = function(v)
									aH.NewSpotName = v
								end,
							})
							local b6 = bH.getSpotNames()
							aH.SelectedSpot = b6[1]
							bR(b3, "SpotSelect", {
								Text = "Saved Spots",
								Values = b6,
								Default = b6[1],
								Callback = function(v)
									aH.SelectedSpot = v
								end,
							})
							bV(b3, "SpotBtns", {
								Text = "Save Spot",
								Func = function()
									if
										bH.saveCurrentSpot(aH.NewSpotName)
										and bN.SpotSelect
										and bN.SpotSelect.SetValues
									then
										bN.SpotSelect:SetValues(bH.getSpotNames())
									end
								end,
							}, {
								Text = "TP to Spot",
								Func = function()
									bH.tpToSavedSpot(aH.SelectedSpot)
								end,
							})
							bU(b3, "DelSpotBtn", {
								Text = "Delete Selected Spot",
								Func = function()
									if
										bH.deleteSavedSpot(aH.SelectedSpot)
										and bN.SpotSelect
										and bN.SpotSelect.SetValues
									then
										local b7 = bH.getSpotNames()
										bN.SpotSelect:SetValues(b7)
										aH.SelectedSpot = b7[1]
									end
								end,
							})
							bS(b3, "Coordinates", {
								Text = "Coordinates",
								Placeholder = "Where to go (x, y, z)",
								Callback = function(v)
									aH.Coordinates = v
								end,
							})
							bU(b3, "CoordTPBtn", {
								Text = "TP to Coordinates",
								Func = function()
									local cf = bH.resolvePositionString(aH.Coordinates)
									if cf then
										bH.goToCF(cf)
									else
										bl("Enter x, y, z coordinates", 3, "Coordinates")
									end
								end,
							})
							local b7 = bY:AddGroupbox("Player & World ESP", "eye")
							bP(b7, "PlayerESPEnabled", {
								Text = "Player ESP",
								Default = _F,
								Callback = function(v)
									aH.PlayerESPEnabled = v == _T
								end,
							})
							bT(b7, "PlayerESPColor", {
								Text = "Player ESP Color",
								Default = _cr(115, 195, 255),
								Callback = function(c)
									aH.PlayerESPColor = c
								end,
							})
							bP(b7, "ESPBoxes", {
								Text = "Player Boxes",
								Default = _T,
								Callback = function(v)
									aH.ESPBoxes = v == _T
								end,
							})
							bR(b7, "BoxType", {
								Text = "Box Type",
								Values = { "Full", "Corner" },
								Default = "Full",
								Callback = function(v)
									aH.BoxType = v
								end,
							})
							bP(b7, "ESPChams", {
								Text = "Player Chams",
								Default = _F,
								Callback = function(v)
									aH.ESPChams = v == _T
								end,
							})
							bT(b7, "ChamsColor", {
								Text = "Chams Color",
								Default = _cr(115, 195, 255),
								Callback = function(c)
									aH.ChamsColor = c
								end,
							})
							bQ(b7, "ChamsFillT", {
								Text = "Chams Fill Trans",
								Default = 0.65,
								Min = 0,
								Max = 1,
								Decimals = 2,
								Callback = function(v)
									aH.ChamsFillT = _tn(v) or 0.65
								end,
							})
							bP(b7, "ESPShowName", {
								Text = "Show Names",
								Default = _T,
								Callback = function(v)
									aH.ESPShowName = v == _T
								end,
							})
							bP(b7, "ESPShowHP", {
								Text = "Show Health Bar",
								Default = _T,
								Callback = function(v)
									aH.ESPShowHP = v == _T
								end,
							})
							bP(b7, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									aH.ESPShowDist = v == _T
								end,
							})
							bP(b7, "ESPShowWeapon", {
								Text = "Show Weapon",
								Default = _T,
								Callback = function(v)
									aH.ESPShowWeapon = v == _T
								end,
							})
							bP(b7, "ESPTracers", {
								Text = "Player Tracers",
								Default = _F,
								Callback = function(v)
									aH.ESPTracers = v == _T
								end,
							})
							bP(b7, "ShowLocalPlayer", {
								Text = "Show Local Player",
								Default = _F,
								Callback = function(v)
									aH.ShowLocalPlayer = v == _T
								end,
							})
							bP(b7, "ESPNearestOnly", {
								Text = "ESP Nearest Only",
								Default = _F,
								Callback = function(v)
									aH.ESPNearestOnly = v == _T
								end,
							})
							bP(b7, "ESPTargetOnly", {
								Text = "ESP Single Player",
								Default = _F,
								Callback = function(v)
									aH.ESPTargetOnly = v == _T
								end,
							})
							bR(b7, "ESPTargetPlayer", {
								Text = "ESP Target",
								Values = b4,
								Default = b4[1],
								Callback = function(v)
									aH.ESPTargetPlayer = v
								end,
							})
							bS(b7, "ESPWhitelist", {
								Text = "ESP Whitelist",
								Placeholder = "Player1, Player2",
								Callback = function(v)
									aH.ESPWhitelist = v
								end,
							})
							bP(b7, "BossESP", {
								Text = "Boss ESP",
								Default = _F,
								Callback = function(v)
									aH.BossESP = v == _T
									if v then
										bI.scanWorld()
									end
								end,
							})
							bT(b7, "BossESPColor", {
								Text = "Boss ESP Color",
								Default = _cr(255, 55, 165),
								Callback = function(c)
									aH.BossESPColor = c
								end,
							})
							bP(b7, "OreESP", {
								Text = "Ore ESP",
								Default = _F,
								Callback = function(v)
									aH.OreESP = v == _T
									if v then
										bI.scanWorld()
									end
								end,
							})
							bT(b7, "OreESPColor", {
								Text = "Ore ESP Color",
								Default = _cr(120, 220, 255),
								Callback = function(c)
									aH.OreESPColor = c
								end,
							})
							bP(b7, "MerchantESP", {
								Text = "Merchant & Muzan ESP",
								Default = _F,
								Callback = function(v)
									aH.MerchantESP = v == _T
									if v then
										bI.scanWorld()
									end
								end,
							})
							bT(b7, "MerchantESPColor", {
								Text = "Merchant ESP Color",
								Default = _cr(255, 175, 65),
								Callback = function(c)
									aH.MerchantESPColor = c
								end,
							})
							bP(b7, "ShowOwnership", {
								Text = "Show Network Ownership",
								Description = "Green = you own it, Red = server owned",
								Default = _F,
								Callback = function(v)
									aH.ShowOwnership = v == _T
								end,
							})
							bT(b7, "MobESPColor", {
								Text = "Mob ESP Color",
								Default = aH.MobESPColor,
								Callback = function(c)
									aH.MobESPColor = c
								end,
							})
							bT(b7, "NPCESPColor", {
								Text = "NPC ESP Color",
								Default = aH.NPCESPColor,
								Callback = function(c)
									aH.NPCESPColor = c
								end,
							})
							bT(b7, "ItemESPColor", {
								Text = "Chest & Item Color",
								Default = aH.ItemESPColor,
								Callback = function(c)
									aH.ItemESPColor = c
								end,
							})
							bT(b7, "LilyESPColor", {
								Text = "Spider Lily Color",
								Default = aH.LilyESPColor,
								Callback = function(c)
									aH.LilyESPColor = c
								end,
							})
							bQ(b7, "ESPDist", {
								Text = "ESP Max Distance",
								Default = 3000,
								Min = 150,
								Max = 10000,
								Decimals = 0,
								Callback = function(v)
									aH.ESPDist = _tn(v) or 3000
								end,
							})
							local b8 = bY:AddGroupbox("World, Lighting, Camera & FPS", "sun")
							bP(b8, "NoFog", {
								Text = "No Fog",
								Default = _F,
								Callback = function(v)
									bJ.applyNoFog(v)
								end,
							})
							bP(b8, "NoAtmosphere", {
								Text = "No Atmosphere",
								Description = "Removes Atmosphere haze and PostEffects",
								Default = _F,
								Callback = function(v)
									bJ.applyNoAtmosphere(v)
								end,
							})
							bP(b8, "NoShadows", {
								Text = "No Shadows",
								Default = _F,
								Callback = function(v)
									bJ.applyNoShadows(v)
								end,
							})
							bP(b8, "DayTime", {
								Text = "Force Time of Day",
								Default = _F,
								Callback = function(v)
									bJ.applyDayTime(v, aH.TimeOfDayHour)
								end,
							})
							bQ(b8, "TimeOfDayHour", {
								Text = "Clock Hour",
								Default = 14,
								Min = 0,
								Max = 24,
								Decimals = 1,
								Callback = function(v)
									bJ.applyDayTime(aH.DayTime, v)
								end,
							})
							bP(b8, "CustomAmbient", {
								Text = "Custom World Ambient",
								Default = _F,
								Callback = function(v)
									bJ.applyCustomAmbient(v, aH.WorldAmbient)
								end,
							})
							bT(b8, "WorldAmbient", {
								Text = "Ambient Color",
								Default = _cr(165, 165, 165),
								Callback = function(c)
									bJ.applyCustomAmbient(aH.CustomAmbient, c)
								end,
							})
							bP(b8, "FOVChanger", {
								Text = "Custom FOV",
								Default = _F,
								Callback = function(v)
									bK.applyFOV(v, aH.FOV)
								end,
							})
							bQ(b8, "FOV", {
								Text = "Camera FOV",
								Default = 70,
								Min = 30,
								Max = 120,
								Decimals = 0,
								Callback = function(v)
									bK.applyFOV(aH.FOVChanger, v)
								end,
							})
							bP(b8, "Force3rdPerson", {
								Text = "Force 3rd Person",
								Default = _F,
								Callback = function(v)
									bK.applyForce3rdPerson(v)
								end,
							})
							bP(b8, "Freecam", {
								Text = "Freecam",
								Description = "Detach and fly your camera freely (WASD + RMB)",
								Default = _F,
								Callback = function(v)
									bK.applyFreecam(v)
								end,
							})
							bQ(b8, "FreeCamSpeed", {
								Text = "Freecam Speed",
								Default = 60,
								Min = 10,
								Max = 300,
								Decimals = 0,
								Callback = function(v)
									aH.FreeCamSpeed = _tn(v) or 60
								end,
							})
							bQ(b8, "FreeCamSens", {
								Text = "Freecam Sensitivity",
								Default = 0.3,
								Min = 0.05,
								Max = 2.0,
								Decimals = 2,
								Callback = function(v)
									aH.FreeCamSens = _tn(v) or 0.3
								end,
							})
							bP(b8, "NoCutscenes", {
								Text = "Remove All Cutscenes",
								Default = _F,
								Callback = function(v)
									bK.applyNoCutscenes(v)
								end,
							})
							bP(b8, "XRay", {
								Text = "X-Ray",
								Default = _F,
								Callback = function(v)
									bJ.applyXRay(v)
								end,
							})
							bP(b8, "HideMap", {
								Text = "Hide Map",
								Default = _F,
								Callback = function(v)
									bJ.applyHideMap(v)
								end,
							})
							bP(b8, "HideOthers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									bJ.applyHidePlayers(v, nil, nil)
								end,
							})
							bP(b8, "HideAllPlayers", {
								Text = "Hide All Players",
								Default = _F,
								Callback = function(v)
									bJ.applyHidePlayers(nil, v, nil)
								end,
							})
							bP(b8, "HideChar", {
								Text = "Hide Character",
								Default = _F,
								Callback = function(v)
									bJ.applyHidePlayers(nil, nil, v)
								end,
							})
							bP(b8, "HideAllNames", {
								Text = "Hide All Names / Streamer",
								Default = _F,
								Callback = function(v)
									bJ.applyHideAllNames(v)
								end,
							})
							bP(b8, "PotatoMode", {
								Text = "FPS Boost (Potato Mode)",
								Description = "Strips particles, decals, shadows and lowers quality",
								Default = _F,
								Callback = function(v)
									bJ.applyPotatoMode(v)
								end,
							})
							bP(b8, "FpsCapEnabled", {
								Text = "Enable FPS Cap",
								Default = _F,
								Callback = function(v)
									bJ.applyFpsCap(v, aH.FPSCap)
								end,
							})
							bQ(b8, "FPSCap", {
								Text = "FPS Cap (0 = unlimited)",
								Default = 0,
								Min = 0,
								Max = 360,
								Decimals = 0,
								Callback = function(v)
									bJ.applyFpsCap(aH.FpsCapEnabled, v)
								end,
							})
							bP(b8, "No3DRender", {
								Text = "Disable 3D Rendering",
								Description = "Turns off 3D viewport rendering for maximum FPS",
								Default = _F,
								Callback = function(v)
									bJ.applyNo3DRender(v)
								end,
							})
						end
						local bZ = aG.MiscTab
						if bZ and type(bZ.AddGroupbox) == "function" then
							local b0 = bZ:AddGroupbox("Mod Detector, Safety & AFK", "shield")
							bP(b0, "StaffDetect", {
								Text = "Staff Detection",
								Description = "Alerts when a staff member is in or joins the server",
								Default = _T,
								Callback = function(v)
									aH.StaffDetect = v == _T
									if v then
										bG.scanAllPlayers()
									end
								end,
							})
							bP(b0, "StaffKick", {
								Text = "Kick On Staff Join",
								Default = _F,
								Callback = function(v)
									aH.StaffKick = v == _T
								end,
							})
							bP(b0, "SafeMode", {
								Text = "Safe Mode",
								Default = _F,
								Callback = function(v)
									aH.SafeMode = v == _T
								end,
							})
							bP(b0, "LegacyDetector", {
								Text = "Legacy Player Detector",
								Default = _T,
								Callback = function(v)
									aH.LegacyDetector = v == _T
									if v then
										bG.scanAllPlayers()
									end
								end,
							})
							bP(b0, "AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks client-side kick attempts",
								Default = _F,
								Callback = function(v)
									bG.applyAntiKick(v)
								end,
							})
							bP(b0, "KickTimer", {
								Text = "Kick Timer",
								Default = _F,
								Callback = function(v)
									bG.setKickTimer(v, aH.KickTimerMins)
								end,
							})
							bQ(b0, "KickTimerMins", {
								Text = "Kick Timer (Minutes)",
								Default = 30,
								Min = 1,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									aH.KickTimerMins = _tn(v) or 30
								end,
							})
							bP(b0, "HideScreen", {
								Text = "Hide Screen (AFK Overlay)",
								Default = _F,
								Callback = function(v)
									bG.applyHideScreen(v)
								end,
							})
							bP(b0, "JoinLeaveLog", {
								Text = "Join / Leave Logger",
								Default = _F,
								Callback = function(v)
									bG.applyJoinLeaveLog(v)
								end,
							})
							bP(b0, "ChatLogger", {
								Text = "Chat Logger",
								Default = _F,
								Callback = function(v)
									bG.applyChatLogger(v)
								end,
							})
							local b1 = bZ:AddGroupbox("Server Hop, Rejoin & Links", "server")
							bR(b1, "HopTo", {
								Text = "Hop To",
								Description = "Which server a hop picks",
								Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
								Default = "Random",
								Callback = function(v)
									aH.HopTo = v
								end,
							})
							bP(b1, "HopTimer", {
								Text = "Server Hop Timer",
								Default = _F,
								Callback = function(v)
									bG.setHopTimer(v, aH.HopTimerMinutes)
								end,
							})
							bQ(b1, "HopTimerMinutes", {
								Text = "Hop Timer (Minutes)",
								Default = 20,
								Min = 1,
								Max = 240,
								Decimals = 0,
								Callback = function(v)
									aH.HopTimerMinutes = _tn(v) or 20
								end,
							})
							bP(b1, "AutoRejoin", {
								Text = "Auto Rejoin",
								Description = "Automatically rejoin if disconnected or teleport fails",
								Default = _F,
								Callback = function(v)
									bL.applyAutoRejoin(v)
								end,
							})
							bP(b1, "QueueOnTeleport", {
								Text = "Reload After Teleport",
								Default = _F,
								Callback = function(v)
									aH.QueueOnTeleport = v == _T
								end,
							})
							bS(b1, "LoaderScript", {
								Text = "Loader Script (Optional)",
								Placeholder = "loadstring(game:HttpGet(...))()",
								Callback = function(v)
									aH.LoaderScript = v
								end,
							})
							bV(b1, "SrvLinkBtns", {
								Text = "Rejoin Same Spot",
								Func = function()
									bL.rejoin(_T)
								end,
							}, {
								Text = "Copy Server Link",
								Func = function()
									bL.copyServerLink()
								end,
							})
							bU(b1, "ServerAgeBtn", {
								Text = "Server Age",
								Func = function()
									bl(bL.getServerAgeText(), 5, "Server")
								end,
							})
							bS(b1, "JoinLink", {
								Text = "Join By Link / JobId",
								Placeholder = "Paste a server link or ID",
								Callback = function(v)
									aH.JoinLink = v
								end,
							})
							bU(b1, "JoinByLinkBtn", {
								Text = "Join Server",
								Func = function()
									bL.joinByLink(aH.JoinLink)
								end,
							})
							local b2 = bZ:AddGroupbox("Discord Webhooks", "webhook")
							bP(b2, "WebhookEnabled", {
								Text = "Enable Webhooks",
								Default = _F,
								Callback = function(v)
									aH.WebhookEnabled = v == _T
								end,
							})
							bS(b2, "WebhookURL", {
								Text = "Webhook URL",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									aH.WebhookURL = v
								end,
							})
							bS(b2, "ProgressWebhookURL", {
								Text = "Progress Webhook URL",
								Placeholder = "Empty sends to main Webhook URL",
								Callback = function(v)
									aH.ProgressWebhookURL = v
								end,
							})
							bS(b2, "OuwWebhookURL", {
								Text = "Ouwigahara Webhook URL",
								Placeholder = "Empty sends to main Webhook URL",
								Callback = function(v)
									aH.OuwWebhookURL = v
								end,
							})
							bP(b2, "BossWebhook", {
								Text = "Boss Kill Webhook",
								Default = _F,
								Callback = function(v)
									aH.BossWebhook = v == _T
								end,
							})
							bP(b2, "QuestWebhook", {
								Text = "Quest Webhook",
								Default = _F,
								Callback = function(v)
									aH.QuestWebhook = v == _T
								end,
							})
							bP(b2, "LevelWebhook", {
								Text = "Level Up Webhook",
								Default = _F,
								Callback = function(v)
									aH.LevelWebhook = v == _T
								end,
							})
							bP(b2, "ForgeWebhook", {
								Text = "Weapon Forge Webhook",
								Default = _F,
								Callback = function(v)
									aH.ForgeWebhook = v == _T
								end,
							})
							bP(b2, "FishingWebhook", {
								Text = "Fishing Webhook",
								Default = _F,
								Callback = function(v)
									aH.FishingWebhook = v == _T
								end,
							})
							bP(b2, "OuwWebhookEnabled", {
								Text = "Run Summary Webhook",
								Default = _F,
								Callback = function(v)
									aH.OuwWebhookEnabled = v == _T
								end,
							})
							bP(b2, "MuzanNotifier", {
								Text = "Muzan Spawn Notifier",
								Default = _F,
								Callback = function(v)
									aH.MuzanNotifier = v == _T
								end,
							})
							bP(b2, "BMNotifier", {
								Text = "Black Marketer Notifier",
								Default = _F,
								Callback = function(v)
									aH.BMNotifier = v == _T
								end,
							})
							bU(b2, "TestWebhookBtn", {
								Text = "Test Webhook",
								Func = function()
									bM.test()
								end,
							})
						end
						a6("ESP.BindWatchers", bI.bindWatchers)
						a6("Safety.TryRestoreRejoinSpot", bG.tryRestoreRejoinSpot)
						if aO then
							bA(aO.PlayerAdded:Connect(function(b0)
								if S.Unloaded then
									return
								end
								task.defer(function()
									a6("Mod05.PlayerAdded", function()
										bG.checkStaffPlayer(b0)
										bG.checkLegacyPlayer(b0)
									end)
								end)
							end))
							bA(aO.PlayerRemoving:Connect(function(b0)
								local b1 = M5.PlayerEsp[b0]
								if b1 then
									M5.PlayerEsp[b0] = nil
									bt(b1.Box)
									bt(b1.BoxOutline)
									bt(b1.Name)
									bt(b1.Dist)
									bt(b1.Weapon)
									bt(b1.Tracer)
									bt(b1.HpBg)
									bt(b1.HpFill)
									if b1.CornerLines then
										for _, ln in _ip(b1.CornerLines) do
											bt(ln)
										end
									end
									if b1.Highlight and b1.Highlight.Parent then
										_pc(b1.Highlight.Destroy, b1.Highlight)
									end
									if b1.Billboard and b1.Billboard.Parent then
										_pc(b1.Billboard.Destroy, b1.Billboard)
									end
								end
								M5.ModAlerted[b0.UserId] = nil
								M5.LegacyAlerted[b0.UserId] = nil
							end))
						end
						_tin(S.StepHooks, {
							name = "Mod05_MovementStep",
							fn = function(dt)
								bF.step(dt)
								bH.stepAttach()
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod05_SafetyWorldESP",
							fn = function()
								bG.step()
								bJ.step()
								bI.stepWatch()
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod05_RenderStep",
							fn = function(dt)
								bF.renderStep(dt)
								bJ.renderStep(dt)
								bI.stepRender()
							end,
						})
						function bz.restoreAll()
							bB(M5.Conns)
							bB(M5.WorldWatchConns)
							bB(M5.ChatLogConns)
							bB(M5.JoinLeaveConns)
							for k in _pr(M5.Tasks) do
								bC(k)
							end
							bF.restoreAll()
							bJ.restoreAll()
							bG.restoreAll()
							bI.clearAll()
						end
						_tin(S.UnloadHooks, bz.restoreAll)
					end
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
		do
			local aC = (function()
				return function(aD)
					local aE = aD.Library
					local aF = aD.Window
					local S = aD.S
					local aG = aD.safeCall
					local aH = aD.CLEAN_SLUG
					local aI = aD.RunService
						or (aD.Services and aD.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aJ = {}
					if aI then
						_tin(
							aJ,
							aI.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aK in _ip(S.StepHooks or {}) do
									if type(aK) == "function" then
										aG("StepHook_" .. _ts(i), aK, dt)
									elseif type(aK) == "table" and type(aK.fn) == "function" then
										aG(aK.name or ("StepHook_" .. _ts(i)), aK.fn, dt)
									end
								end
							end)
						)
						_tin(
							aJ,
							aI.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aK in _ip(S.RenderHooks or {}) do
									if type(aK) == "function" then
										aG("RenderHook_" .. _ts(i), aK, dt)
									elseif type(aK) == "table" and type(aK.fn) == "function" then
										aG(aK.name or ("RenderHook_" .. _ts(i)), aK.fn, dt)
									end
								end
							end)
						)
					end
					aE:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aJ) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aJ)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aE:CreateSettingsTab(aF)
					aE:TryAutoload("KatalystHub_" .. aH)
				end
			end)()
			if type(aC) == "function" then
				aC(aB)
			end
		end
	end
end
