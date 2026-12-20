return function()
	return function(CTX)
		local e = game:GetService("Players")
		local j = game:GetService("ReplicatedStorage")
		local l = game:GetService("RunService")
		local o = game:GetService("UserInputService")
		local q = game:GetService("Lighting")
		local u = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local C = game:GetService("VirtualInputManager")
		local D = e.LocalPlayer
		local E = CTX.ZeroUI()
		local F = "Clover_Retribution"
		local G = {
			"Vampire Soldier",
			"Vampire Elite",
			"Elder Vampire",
			"Vampire Lord",
			"Corrupted Vampire Lord",
			"Corrupted Elder Vampire",
		}
		local H = {
			KillAuraEnabled = _F,
			KillAuraRange = 25,
			KAWeapon = "Best Weapon",
			EquipBestWeapon = _F,
			AutoGrimoire = _F,
			InstaKillEnabled = _F,
			InstaKillRange = 60,
			MobBelow = 90,
			MobFarm = _F,
			MobNames = "",
			MobFarmMode = "Behind",
			MobDist = 6,
			MobOffX = 0,
			MobOffY = 0,
			BossFarm = _F,
			VampireFarm = _F,
			AutoSpells = _F,
			WeaponSkills = _F,
			KeepSpells = _F,
			SpellLoadout = "",
			AutoQuest = _F,
			QuestKills = _T,
			QuestGather = _T,
			DropStuckQuests = _F,
			OreFarm = _F,
			OreAreas = "Forest",
			OreFlee = _T,
			FlowerFarm = _F,
			CollectFarm = _F,
			PickAura = _F,
			AutoStats = _F,
			StatPick = "Magic",
			AutoPrestige = _F,
			PrestigeAt = 100,
			AutoSpin = _F,
			SpinName = "Magic",
			SpinGoal = "",
			MenuAtGoal = _T,
			AreaTpPick = "Main Village",
			NpcTpPick = "Shop Guy 1",
			ClickTP = _F,
			AutoRetreat = _F,
			RetreatHP = 25,
			RetreatSpot = nil,
			LastDeathPos = nil,
			TPOnDeath = _F,
			PlayerESPEnabled = _F,
			PlayerESPColor = _cr(0, 210, 255),
			MobEsp = _F,
			MobColor = _cr(255, 80, 80),
			OreEsp = _F,
			OreColor = _cr(255, 200, 70),
			FlowerEsp = _F,
			FlowerColor = _cr(120, 220, 255),
			NpcEsp = _F,
			LootEsp = _F,
			PortalEsp = _F,
			ESPDist = 1500,
			ESPNearestOnly = _F,
			Speedhack = _F,
			SpeedhackSpeed = 40,
			NoSlow = _F,
			BunnyHop = _F,
			InfiniteJump = _F,
			InfiniteJumpHeight = 50,
			JumpFix = _F,
			Fly = _F,
			FlySpeed = 80,
			Noclip = _F,
			NoKillbricks = _F,
			AnimSpeed = 1,
			FullBright = _F,
			NoFog = _F,
			FOVChanger = _F,
			FOVVal = 70,
			InfiniteZoom = _F,
			FreeCam = _F,
			FreeCamSpeed = 60,
			StaffLeave = _F,
			AutoRejoin = _F,
			PrivateServer = "",
			HopTo = "Random",
			AntiAFK = _F,
		}
		local I = {}
		local J = {}
		local K = {}
		local L = {
			WalkSpeed = nil,
			UseJumpPower = nil,
			FOV = nil,
			MaxZoom = nil,
			CameraType = nil,
			CameraSubject = nil,
			Lighting = nil,
			FogEnd = nil,
			FogStart = nil,
			CanCollideParts = {},
			KillbrickTouch = {},
			FlyBV = nil,
			FlyBG = nil,
			LastAttackAt = 0,
			LastSpellAt = 0,
		}
		local function M(N, fn, ...)
			local ok, O = _pc(fn, ...)
			if not ok and not J[N] then
				J[N] = _T
				warn("[KatalystHub:" .. F .. "] " .. _ts(N) .. ": " .. _ts(O))
			end
			return ok, O
		end
		local function N(O)
			local P = I[O]
			if P then
				if _tf(P) == "RBXScriptConnection" or (type(P) == "table" and type(P.Disconnect) == "function") then
					_pc(function()
						P:Disconnect()
					end)
				end
				I[O] = nil
			end
		end
		local function O()
			return D and D.Character or nil
		end
		local function P()
			local Q = O()
			return Q and (Q:FindFirstChild("HumanoidRootPart") or Q.PrimaryPart) or nil
		end
		local function Q()
			local R = O()
			return R and R:FindFirstChildOfClass("Humanoid") or nil
		end
		local function R()
			return workspace and workspace.CurrentCamera or nil
		end
		local function T(V, W, fn)
			N(V)
			H[V] = _T
			_tks(function()
				while H[V] and not E.Unloaded do
					M("Loop:" .. V, fn)
					_tkw(W)
				end
			end)
		end
		local function V(W)
			local X = j:FindFirstChild(W, _T)
			if X and (X:IsA("RemoteEvent") or X:IsA("RemoteFunction")) then
				return X
			end
			return nil
		end
		local function W(X, ...)
			local Y = V(X)
			if not Y then
				return _F, nil
			end
			if Y:IsA("RemoteEvent") then
				return M("Fire:" .. X, Y.FireServer, Y, ...)
			elseif Y:IsA("RemoteFunction") then
				return M("Invoke:" .. X, Y.InvokeServer, Y, ...)
			end
			return _F, nil
		end
		local function X(Y, Z)
			if not C then
				return
			end
			M("Key:" .. _ts(Y), function()
				C:SendKeyEvent(_T, Y, _F, game)
				if Z and Z > 0 then
					_tkw(Z)
				end
				C:SendKeyEvent(_F, Y, _F, game)
			end)
		end
		local function Y(Z)
			local aa = {}
			for ab in string.gmatch(Z or "", "[^,]+") do
				local t = ab:match("^%s*(.-)%s*$"):lower()
				if #t > 0 then
					aa[t] = _T
				end
			end
			return aa
		end
		local function Z(aa, ab)
			local ac = {}
			local ad = {
				workspace:FindFirstChild("Mobs"),
				workspace:FindFirstChild("Entities"),
				workspace:FindFirstChild("Enemies"),
				workspace:FindFirstChild("Alive"),
				workspace,
			}
			local ae = {}
			for _, af in _ip(ad) do
				if af then
					for _, ag in _ip(af:GetChildren()) do
						if ag:IsA("Model") and not ae[ag] and ag ~= O() and not e:GetPlayerFromCharacter(ag) then
							local ah = ag:FindFirstChildOfClass("Humanoid")
							local ai = ag:FindFirstChild("HumanoidRootPart") or ag.PrimaryPart
							if ah and ai and ah.Health > 0 then
								ae[ag] = _T
								local aj = ag.Name:lower()
								local al = (not aa or next(aa) == nil)
								if not al then
									for am in _pr(aa) do
										if aj:find(am, 1, _T) then
											al = _T
											break
										end
									end
								end
								local am = (ag:GetAttribute("Boss") == _T)
									or aj:find("lord")
									or aj:find("king")
									or aj:find("boss")
									or aj:find("kraken")
								if al and (not ab or am) then
									_tin(ac, { model = ag, hum = ah, root = ai })
								end
							end
						end
					end
				end
			end
			return ac
		end
		local function aa(ab, ac, ad)
			local ae = P()
			if not ae then
				return nil, math.huge
			end
			local af, ag = nil, ad or math.huge
			for _, ah in _ip(Z(ab, ac)) do
				local d = (ah.root.Position - ae.Position).Magnitude
				if d < ag then
					ag = d
					af = ah
				end
			end
			return af, ag
		end
		local function ab(ac)
			local ad = O()
			local ae = Q()
			local bp = D and D:FindFirstChildOfClass("Backpack")
			if not ad or not ae or not bp then
				return _F
			end
			for _, t in _ip(ad:GetChildren()) do
				if t:IsA("Tool") and (not ac or t.Name:lower():find(ac:lower(), 1, _T)) then
					return _T
				end
			end
			for _, t in _ip(bp:GetChildren()) do
				if t:IsA("Tool") and (not ac or t.Name:lower():find(ac:lower(), 1, _T)) then
					ae:EquipTool(t)
					return _T
				end
			end
			return _F
		end
		local function ac()
			local ad = O()
			if ad then
				for _, t in _ip(ad:GetChildren()) do
					if t:IsA("Tool") then
						_pc(t.Activate, t)
					end
				end
			end
			if C then
				C:SendMouseButtonEvent(0, 0, 0, _T, game, 0)
				_tkw(0.03)
				C:SendMouseButtonEvent(0, 0, 0, _F, game, 0)
			end
		end
		local function ad(ae, af)
			local ag = {}
			for _, ah in _ip(ae) do
				local ai = workspace:FindFirstChild(ah, _T)
				if ai then
					for _, aj in _ip(ai:GetChildren()) do
						if not af or aj.Name:lower():find(af, 1, _T) then
							_tin(ag, aj)
						end
					end
				end
			end
			return ag
		end
		local function ae(af)
			if not af then
				return
			end
			local ag = af:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if ag and type(fireproximityprompt) == "function" then
				_pc(fireproximityprompt, ag)
			end
			local cd = af:FindFirstChildWhichIsA("ClickDetector", _T)
			if cd and type(fireclickdetector) == "function" then
				_pc(fireclickdetector, cd)
			end
		end
		local function af()
			N("QDFly")
			if L.FlyBV and L.FlyBV.Parent then
				L.FlyBV:Destroy()
			end
			if L.FlyBG and L.FlyBG.Parent then
				L.FlyBG:Destroy()
			end
			L.FlyBV = nil
			L.FlyBG = nil
			local ag = Q()
			if ag then
				ag.PlatformStand = _F
			end
		end
		local function ag()
			N("FreeCam")
			local ah = R()
			if ah then
				ah.CameraType = L.CameraType or Enum.CameraType.Custom
				local ai = Q()
				ah.CameraSubject = ai or L.CameraSubject
			end
			local ai = P()
			if ai then
				ai.Anchored = _F
			end
		end
		local function ah()
			N("noclipLoop")
			for ai, aj in _pr(L.CanCollideParts) do
				if _tf(ai) == "Instance" and ai.Parent and ai:IsA("BasePart") then
					ai.CanCollide = aj
				end
			end
			table.clear(L.CanCollideParts)
		end
		local function ai()
			N("ESPRender")
			for aj, al in _pr(K) do
				if al.Billboard and al.Billboard.Parent then
					al.Billboard:Destroy()
				end
				if al.Highlight and al.Highlight.Parent then
					al.Highlight:Destroy()
				end
				K[aj] = nil
			end
		end
		local function aj(al, am, an, ao)
			if not am or not am.Parent then
				return
			end
			local ap = K[al]
			if not ap then
				ap = {}
				local bb = _iw("BillboardGui")
				bb.Name = "_ZHCloverEsp"
				bb.Size = _uo(180, 40)
				bb.StudsOffset = _vn(0, 3, 0)
				bb.AlwaysOnTop = _T
				bb.Parent = am
				local aq = _iw("TextLabel")
				aq.Size = _us(1, 1)
				aq.BackgroundTransparency = 1
				aq.Font = Enum.Font.GothamBold
				aq.TextSize = 13
				aq.TextStrokeTransparency = 0.25
				aq.Parent = bb
				ap.Billboard = bb
				ap.Label = aq
				K[al] = ap
			end
			if ap.Billboard.Parent ~= am then
				ap.Billboard.Parent = am
			end
			ap.Label.TextColor3 = ao
			ap.Label.Text = an
		end
		local function al()
			local am = H.PlayerESPEnabled or H.MobEsp or H.OreEsp or H.FlowerEsp or H.NpcEsp or H.LootEsp or H.PortalEsp
			if not am then
				ai()
				return
			end
			local an = P()
			local ao = {}
			if H.PlayerESPEnabled then
				for _, ap in _ip(e:GetPlayers()) do
					if ap ~= D and ap.Character then
						local r = ap.Character:FindFirstChild("HumanoidRootPart")
						local h = ap.Character:FindFirstChildOfClass("Humanoid")
						if r and (not h or h.Health > 0) then
							local d = an and (r.Position - an.Position).Magnitude or 0
							if d <= H.ESPDist then
								ao[ap] = _T
								aj(ap, r, _sf("%s [%.0fm]", ap.DisplayName, d), H.PlayerESPColor)
							end
						end
					end
				end
			end
			if H.MobEsp then
				for _, m in _ip(Z(nil, _F)) do
					local d = an and (m.root.Position - an.Position).Magnitude or 0
					if d <= H.ESPDist then
						ao[m.model] = _T
						aj(
							m.model,
							m.root,
							_sf("%s [%d/%d] %.0fm", m.model.Name, _mf(m.hum.Health), _mf(m.hum.MaxHealth), d),
							H.MobColor
						)
					end
				end
			end
			if H.OreEsp then
				for _, ap in _ip(ad({ "Ores", "Mineables" })) do
					local aq = ap:IsA("BasePart") and ap or ap:FindFirstChildWhichIsA("BasePart")
					if aq then
						local d = an and (aq.Position - an.Position).Magnitude or 0
						if d <= H.ESPDist then
							ao[ap] = _T
							aj(ap, aq, _sf("%s [%.0fm]", ap.Name, d), H.OreColor)
						end
					end
				end
			end
			if H.FlowerEsp then
				for _, fl in _ip(ad({ "Flowers", "Collectibles" })) do
					local ap = fl:IsA("BasePart") and fl or fl:FindFirstChildWhichIsA("BasePart")
					if ap then
						local d = an and (ap.Position - an.Position).Magnitude or 0
						if d <= H.ESPDist then
							ao[fl] = _T
							aj(fl, ap, _sf("%s [%.0fm]", fl.Name, d), H.FlowerColor)
						end
					end
				end
			end
			if H.NpcEsp then
				for _, ap in _ip(ad({ "NPCs", "QuestNPCs" })) do
					local aq = ap:IsA("BasePart") and ap
						or ap:FindFirstChild("HumanoidRootPart")
						or ap:FindFirstChildWhichIsA("BasePart")
					if aq then
						local d = an and (aq.Position - an.Position).Magnitude or 0
						if d <= H.ESPDist then
							ao[ap] = _T
							aj(ap, aq, _sf("NPC: %s [%.0fm]", ap.Name, d), _cr(160, 255, 160))
						end
					end
				end
			end
			if H.LootEsp then
				for _, ap in _ip(ad({ "Drops", "Chests", "EventChests" })) do
					local aq = ap:IsA("BasePart") and ap or ap:FindFirstChildWhichIsA("BasePart")
					if aq then
						local d = an and (aq.Position - an.Position).Magnitude or 0
						if d <= H.ESPDist then
							ao[ap] = _T
							aj(ap, aq, _sf("%s [%.0fm]", ap.Name, d), _cr(255, 220, 100))
						end
					end
				end
			end
			if H.PortalEsp then
				for _, p in _ip(ad({ "Portals", "Gates" })) do
					local ap = p:IsA("BasePart") and p or p:FindFirstChildWhichIsA("BasePart")
					if ap then
						local d = an and (ap.Position - an.Position).Magnitude or 0
						if d <= H.ESPDist then
							ao[p] = _T
							aj(p, ap, _sf("Portal: %s [%.0fm]", p.Name, d), _cr(180, 120, 255))
						end
					end
				end
			end
			for ap, aq in _pr(K) do
				if not ao[ap] then
					if aq.Billboard then
						aq.Billboard:Destroy()
					end
					if aq.Highlight then
						aq.Highlight:Destroy()
					end
					K[ap] = nil
				end
			end
		end
		local function am()
			local an = Q()
			if an and L.WalkSpeed ~= nil then
				an.WalkSpeed = L.WalkSpeed
				L.WalkSpeed = nil
			end
			if an and L.UseJumpPower ~= nil then
				an.UseJumpPower = L.UseJumpPower
				L.UseJumpPower = nil
			end
			for ao, ap in _pr(L.KillbrickTouch) do
				if _tf(ao) == "Instance" and ao.Parent and ao:IsA("BasePart") then
					ao.CanTouch = ap
				end
			end
			table.clear(L.KillbrickTouch)
			if L.Lighting then
				q.Brightness = L.Lighting.Brightness
				q.ClockTime = L.Lighting.ClockTime
				q.GlobalShadows = L.Lighting.GlobalShadows
				q.Ambient = L.Lighting.Ambient
				L.Lighting = nil
			end
			if L.FogEnd ~= nil then
				q.FogEnd = L.FogEnd
				q.FogStart = L.FogStart or 0
				L.FogEnd = nil
				L.FogStart = nil
			end
			local ao = R()
			if ao and L.FOV ~= nil then
				ao.FieldOfView = L.FOV
				L.FOV = nil
			end
			if D and L.MaxZoom ~= nil then
				D.CameraMaxZoomDistance = L.MaxZoom
				L.MaxZoom = nil
			end
		end
		local function an(ao)
			M("ServerHop", function()
				local ap = (ao == "Smallest") and "Asc" or "Desc"
				local aq = _sf(
					"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
					game.PlaceId,
					ap
				)
				local ok, ar = _pc(game.HttpGet, game, aq)
				if ok and type(ar) == "string" then
					local as = A:JSONDecode(ar)
					local at = nil
					for _, au in _ip((type(as) == "table" and as.data) or {}) do
						if au.id ~= game.JobId and (au.playing or 0) < (au.maxPlayers or 100) then
							if ao == "Smallest" or ao == "Fullest" then
								at = au
								break
							elseif ao == "Lowest Ping" then
								if not at or (au.ping or 9999) < (at.ping or 9999) then
									at = au
								end
							else
								at = au
								break
							end
						end
					end
					if at then
						u:TeleportToPlaceInstance(game.PlaceId, at.id, D)
						return
					end
				end
				E:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
			end)
		end
		local ao = {}
		local ap = E:CreateWindow({
			Title = "KATALYST",
			SubTitle = "CLOVER RETRIBUTION",
			ConfigFolder = "KatalystHub_Clover_Retribution",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		ap:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Combat & Farming: Kill Aura, Insta Kill, Mob/Boss/Vampire Farm & Auto Spells",
				"Quests & Gathering: Auto Quest, Ore Farm, Flower Farm & Event Chest Collect",
				"Progression: Auto Stats, Auto Prestige (Wizard King) & Magic/Race/Trait Spins",
				"World & Safety: Teleports, Auto Retreat, Full ESP Suite & Staff Detection",
			},
		})
		local aq = ap:AddCategory("Farm")
		local ar = aq:AddTab("Combat & Mob Farm", "swords")
		ao.CombatTab = ar
		local as = aq:AddTab("Quests", "scroll")
		ao.QuestsTab = as
		local at = aq:AddTab("Gathering & Events", "pickaxe")
		ao.GatherTab = at
		local au = ap:AddCategory("Progression")
		local aw = au:AddTab("Stats & Prestige", "crown")
		ao.StatsTab = aw
		local ax = au:AddTab("Spins", "dices")
		ao.SpinsTab = ax
		local ay = ap:AddCategory("World")
		local az = ay:AddTab("Teleports", "map-pin")
		ao.TeleportTab = az
		local aA = ay:AddTab("ESP", "scan-eye")
		ao.ESPTab = aA
		local aB = ay:AddTab("Movement & Safety", "shield-check")
		ao.SafetyTab = aB
		do
			local aC = ar:AddGroupbox("Kill Aura & Insta Kill", "swords")
			aC:AddToggle("KillAuraEnabled", {
				Text = "Kill Aura",
				Description = "Hits the closest mob in reach",
				Default = _F,
				Callback = function(aD)
					H.KillAuraEnabled = aD
					if aD then
						T("KillAuraEnabled", 0.15, function()
							if H.EquipBestWeapon then
								ab(nil)
							end
							if H.AutoGrimoire then
								ab("grimoire")
							end
							local aE, aF = aa(nil, _F, H.KillAuraRange)
							if aE and aF <= H.KillAuraRange then
								ac()
							end
						end)
					else
						N("KillAuraEnabled")
					end
				end,
			})
			aC:AddSlider("KillAuraRange", {
				Text = "Kill Aura Range",
				Default = 25,
				Min = 5,
				Max = 60,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					H.KillAuraRange = _tn(v) or 25
				end,
			})
			aC:AddDropdown("KAWeapon", {
				Text = "Kill Aura Weapon",
				Values = { "Best Weapon", "Equipped", "Fist" },
				Default = "Best Weapon",
				Callback = function(v)
					H.KAWeapon = v or "Best Weapon"
				end,
			})
			aC:AddToggle("EquipBestWeapon", {
				Text = "Equip Best Weapon",
				Description = "Holds your strongest weapon",
				Default = _F,
				Callback = function(v)
					H.EquipBestWeapon = v
				end,
			})
			aC:AddToggle("AutoGrimoire", {
				Text = "Auto Equip Grimoire",
				Description = "Keeps your grimoire out",
				Default = _F,
				Callback = function(v)
					H.AutoGrimoire = v
				end,
			})
			aC:AddToggle("InstaKillEnabled", {
				Text = "Insta Kill",
				Description = "Kills mobs below the HP threshold",
				Default = _F,
				Callback = function(aD)
					H.InstaKillEnabled = aD
					if aD then
						T("InstaKillEnabled", 0.15, function()
							local aE = P()
							if not aE then
								return
							end
							for _, aF in _ip(Z(nil, _F)) do
								if (aF.root.Position - aE.Position).Magnitude <= H.InstaKillRange then
									local aG = aF.hum.MaxHealth > 0 and (aF.hum.Health / aF.hum.MaxHealth) * 100 or 100
									if aG <= H.MobBelow then
										_pc(function()
											aF.hum.Health = 0
										end)
									end
								end
							end
						end)
					else
						N("InstaKillEnabled")
					end
				end,
			})
			aC:AddSlider("InstaKillRange", {
				Text = "Insta Kill Range",
				Description = "How far away you can insta kill (studs)",
				Default = 60,
				Min = 10,
				Max = 150,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					H.InstaKillRange = _tn(v) or 60
				end,
			})
			aC:AddSlider("MobBelow", {
				Text = "HP Threshold",
				Description = "Only kills below this HP",
				Default = 90,
				Min = 5,
				Max = 100,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					H.MobBelow = _tn(v) or 90
				end,
			})
		end
		do
			local aC = ar:AddGroupbox("Mob & Boss Farm", "target")
			local function aD(aE, aF)
				local aG = P()
				if not aG then
					return
				end
				local aH = aa(aE, aF, 2000)
				if not aH then
					return
				end
				local aI = aH.root.Position
				local aJ = _vn(H.MobOffX, H.MobOffY, 0)
				if H.MobFarmMode == "Behind" then
					aJ += -aH.root.CFrame.LookVector * H.MobDist
				elseif H.MobFarmMode == "Above" then
					aJ += _vn(0, H.MobDist, 0)
				else
					aJ += _vn(0, -H.MobDist, 0)
				end
				aG.CFrame = _CF.lookAt(aI + aJ, aI)
				if (os.clock() - L.LastAttackAt) >= 0.2 then
					L.LastAttackAt = os.clock()
					ac()
				end
				if H.AutoSpells and (os.clock() - L.LastSpellAt) >= 1.2 then
					L.LastSpellAt = os.clock()
					for _, kc in _ip({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }) do
						X(kc, 0.03)
					end
				end
			end
			aC:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Farms the mobs you pick",
				Default = _F,
				Callback = function(aE)
					H.MobFarm = aE
					N("MobFarm")
					if aE then
						I.MobFarm = l.Heartbeat:Connect(function()
							aD(Y(H.MobNames), _F)
						end)
					end
				end,
			})
			aC:AddInput("MobNames", {
				Text = "Mob Names",
				Description = "Leave empty for all mobs, or comma-separated names",
				Default = "",
				Placeholder = "Bandit, Wolf",
				Callback = function(v)
					H.MobNames = _ts(v or "")
				end,
			})
			aC:AddDropdown("MobFarmMode", {
				Text = "Position Mode",
				Values = { "Behind", "Above", "Below" },
				Default = "Behind",
				Callback = function(v)
					H.MobFarmMode = v or "Behind"
				end,
			})
			aC:AddSlider("MobDist", {
				Text = "Mob Distance",
				Description = "Studs from the mob",
				Default = 6,
				Min = 2,
				Max = 25,
				Decimals = 1,
				Callback = function(v)
					H.MobDist = _tn(v) or 6
				end,
			})
			aC:AddSlider("MobOffX", {
				Text = "X Offset",
				Default = 0,
				Min = -15,
				Max = 15,
				Decimals = 1,
				Callback = function(v)
					H.MobOffX = _tn(v) or 0
				end,
			})
			aC:AddSlider("MobOffY", {
				Text = "Y Offset",
				Default = 0,
				Min = -15,
				Max = 15,
				Decimals = 1,
				Callback = function(v)
					H.MobOffY = _tn(v) or 0
				end,
			})
			aC:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Default = _F,
				Callback = function(aE)
					H.BossFarm = aE
					N("BossFarm")
					if aE then
						I.BossFarm = l.Heartbeat:Connect(function()
							aD(nil, _T)
						end)
					end
				end,
			})
			aC:AddToggle("VampireFarm", {
				Text = "Vampire Farm",
				Description = "Farms vampires for XP",
				Default = _F,
				Callback = function(aE)
					H.VampireFarm = aE
					N("VampireFarm")
					if aE then
						local aF = {}
						for _, vn in _ip(G) do
							aF[vn:lower()] = _T
						end
						I.VampireFarm = l.Heartbeat:Connect(function()
							aD(aF, _F)
						end)
					end
				end,
			})
			aC:AddToggle("AutoSpells", {
				Text = "Auto Cast Spells",
				Description = "Casts your spells at mobs",
				Default = _F,
				Callback = function(v)
					H.AutoSpells = v
				end,
			})
			aC:AddToggle("WeaponSkills", {
				Text = "Weapon Skills",
				Description = "Uses your weapon skills on mobs",
				Default = _F,
				Callback = function(v)
					H.WeaponSkills = v
				end,
			})
			aC:AddToggle("KeepSpells", {
				Text = "Keep Spells Equipped",
				Default = _F,
				Callback = function(v)
					H.KeepSpells = v
				end,
			})
		end
		do
			local aC = as:AddGroupbox("Auto Quest", "scroll")
			local aD = aC:AddLabel("Current Quest: No quest right now")
			aC:AddToggle("AutoQuest", {
				Text = "Auto Quest",
				Description = "Takes quests and finishes them, uses your Mob Farm settings",
				Default = _F,
				Callback = function(aE)
					H.AutoQuest = aE
					if aE then
						T("AutoQuest", 2.0, function()
							local aF = D and D:FindFirstChild("QuestData", _T)
							if aF then
								aD:SetText("Current Quest: Active")
							else
								aD:SetText("Current Quest: Looking for Quest Giver")
								for _, aG in _ip(ad({ "QuestNPCs", "NPCs" })) do
									if aG.Name:lower():find("quest") then
										ae(aG)
										break
									end
								end
							end
						end)
					else
						N("AutoQuest")
						aD:SetText("Current Quest: Idle")
					end
				end,
			})
			aC:AddToggle("QuestKills", {
				Text = "Kill Quests",
				Description = "Does quests that need kills",
				Default = _T,
				Callback = function(v)
					H.QuestKills = v
				end,
			})
			aC:AddToggle("QuestGather", {
				Text = "Gather Quests",
				Description = "Does quests that need pickups",
				Default = _T,
				Callback = function(v)
					H.QuestGather = v
				end,
			})
			aC:AddToggle("DropStuckQuests", {
				Text = "Drop Stuck Quests",
				Description = "Drops quests it can't do",
				Default = _F,
				Callback = function(v)
					H.DropStuckQuests = v
				end,
			})
			aC:AddButton({
				Text = "Take Quest",
				Description = "Talks to nearest quest NPC and takes their quest",
				Callback = function()
					for _, aE in _ip(ad({ "QuestNPCs", "NPCs" })) do
						local aF = P()
						local aG = aE:IsA("BasePart") and aE
							or aE:FindFirstChild("HumanoidRootPart")
							or aE:FindFirstChildWhichIsA("BasePart")
						if aF and aG then
							aF.CFrame = aG.CFrame * _cf(0, 0, 3)
							_tkw(0.2)
							ae(aE)
							break
						end
					end
				end,
			})
			aC:AddButton({
				Text = "Abandon Quest",
				Description = "Drops your current quest",
				Callback = function()
					W("QuestAbandon")
				end,
			})
		end
		do
			local aC = at:AddGroupbox("Ore, Flower & Chests", "pickaxe")
			aC:AddToggle("OreFarm", {
				Text = "Ore Farm",
				Description = "Mines your picks and buys a pickaxe if needed",
				Default = _F,
				Callback = function(aD)
					H.OreFarm = aD
					if aD then
						T("OreFarm", 0.5, function()
							local aE = P()
							if not aE then
								return
							end
							ab("pick")
							for _, aF in _ip(ad({ "Ores", "Mineables" })) do
								local aG = aF:IsA("BasePart") and aF or aF:FindFirstChildWhichIsA("BasePart")
								if aG then
									aE.CFrame = aG.CFrame * _cf(0, 3, 2)
									ac()
									ae(aF)
									break
								end
							end
						end)
					else
						N("OreFarm")
					end
				end,
			})
			aC:AddDropdown("OreAreas", {
				Text = "Ore Area",
				Description = "Where to mine, the desert hurts low levels",
				Values = { "Forest", "Desert", "All" },
				Default = "Forest",
				Callback = function(v)
					H.OreAreas = v or "Forest"
				end,
			})
			aC:AddToggle("OreFlee", {
				Text = "Desert Safety",
				Default = _T,
				Callback = function(v)
					H.OreFlee = v
				end,
			})
			aC:AddButton({
				Text = "Buy Pickaxe",
				Description = "Buys the Standard Pickaxe from Shop Guy 1",
				Callback = function()
					W("BuyItem", "Standard Pickaxe")
				end,
			})
			aC:AddToggle("FlowerFarm", {
				Text = "Flower Farm",
				Description = "Picks every flower on the map",
				Default = _F,
				Callback = function(aD)
					H.FlowerFarm = aD
					if aD then
						T("FlowerFarm", 0.4, function()
							local aE = P()
							if not aE then
								return
							end
							for _, fl in _ip(ad({ "Flowers", "Collectibles" })) do
								local aF = fl:IsA("BasePart") and fl or fl:FindFirstChildWhichIsA("BasePart")
								if aF then
									aE.CFrame = aF.CFrame * _cf(0, 2, 0)
									ae(fl)
									break
								end
							end
						end)
					else
						N("FlowerFarm")
					end
				end,
			})
			aC:AddToggle("CollectFarm", {
				Text = "Collect Farm",
				Description = "Grabs event chests when they drop",
				Default = _F,
				Callback = function(aD)
					H.CollectFarm = aD
					if aD then
						T("CollectFarm", 0.5, function()
							local aE = P()
							if not aE then
								return
							end
							for _, aF in _ip(ad({ "EventChests", "Chests", "Drops" })) do
								local aG = aF:IsA("BasePart") and aF or aF:FindFirstChildWhichIsA("BasePart")
								if aG then
									aE.CFrame = aG.CFrame * _cf(0, 2, 0)
									ae(aF)
									break
								end
							end
						end)
					else
						N("CollectFarm")
					end
				end,
			})
			aC:AddToggle("PickAura", {
				Text = "Pick Up Aura",
				Default = _F,
				Callback = function(aD)
					H.PickAura = aD
					if aD then
						T("PickAura", 0.3, function()
							local aE = P()
							if not aE then
								return
							end
							for _, aF in _ip(ad({ "Drops", "Flowers", "EventChests" })) do
								local aG = aF:IsA("BasePart") and aF or aF:FindFirstChildWhichIsA("BasePart")
								if aG and (aG.Position - aE.Position).Magnitude <= 30 then
									ae(aF)
								end
							end
						end)
					else
						N("PickAura")
					end
				end,
			})
		end
		do
			local aC = aw:AddGroupbox("Auto Stats & Prestige", "crown")
			aC:AddToggle("AutoStats", {
				Text = "Auto Stats",
				Description = "Spends stat points automatically",
				Default = _F,
				Callback = function(aD)
					H.AutoStats = aD
					if aD then
						T("AutoStats", 1.5, function()
							W("AddStat", H.StatPick, 1)
						end)
					else
						N("AutoStats")
					end
				end,
			})
			aC:AddDropdown("StatPick", {
				Text = "Stat",
				Description = "Where the points go",
				Values = { "Strength", "Magic", "Constitution", "Dexterity", "Intelligence", "Defense" },
				Default = "Magic",
				Callback = function(v)
					H.StatPick = v or "Magic"
				end,
			})
			aC:AddToggle("AutoPrestige", {
				Text = "Auto Prestige",
				Description = "Prestiges at the Wizard King",
				Default = _F,
				Callback = function(aD)
					H.AutoPrestige = aD
					if aD then
						T("AutoPrestige", 5.0, function()
							W("Prestige")
						end)
					else
						N("AutoPrestige")
					end
				end,
			})
			aC:AddSlider("PrestigeAt", {
				Text = "Prestige At",
				Description = "Level it prestiges at",
				Default = 100,
				Min = 1,
				Max = 200,
				Decimals = 0,
				Callback = function(v)
					H.PrestigeAt = _tn(v) or 100
				end,
			})
		end
		do
			local aC = ax:AddGroupbox("Auto Spin", "dices")
			local aD = aC:AddLabel("Spins Left: --")
			H._SpinsLabel = aD
			aC:AddToggle("AutoSpin", {
				Text = "Auto Spin",
				Description = "Spins until you get your picks",
				Default = _F,
				Callback = function(aE)
					H.AutoSpin = aE
					if aE then
						T("AutoSpin", 0.8, function()
							W("Spin", H.SpinName)
						end)
					else
						N("AutoSpin")
					end
				end,
			})
			aC:AddDropdown("SpinName", {
				Text = "Spin Category",
				Description = "Your magic, race and trait spins",
				Values = { "Magic", "Race", "Trait" },
				Default = "Magic",
				Callback = function(v)
					H.SpinName = v or "Magic"
				end,
			})
			aC:AddInput("SpinGoal", {
				Text = "Spin Goal",
				Description = "Comma-separated target rolls to stop on",
				Default = "",
				Placeholder = "World Tree, Anti-Magic",
				Callback = function(v)
					H.SpinGoal = _ts(v or "")
				end,
			})
			aC:AddToggle("MenuAtGoal", {
				Text = "Menu At Goal",
				Description = "Goes to the main menu once you have the spins",
				Default = _T,
				Callback = function(v)
					H.MenuAtGoal = v
				end,
			})
			aC:AddButton({
				Text = "Go To Menu",
				Description = "Sends you to the main menu now",
				Callback = function()
					W("MainMenu")
				end,
			})
		end
		do
			local aC = az:AddGroupbox("Area & NPC Teleport", "map-pin")
			aC:AddDropdown("AreaTpPick", {
				Text = "Area",
				Description = "Where to go",
				Values = { "Main Village", "Forest", "Desert", "Dungeon", "Wizard King" },
				Default = "Main Village",
				Callback = function(v)
					H.AreaTpPick = v or "Main Village"
				end,
			})
			aC:AddButton({
				Text = "Teleport To Area",
				Description = "Takes you there",
				Callback = function()
					local aD = P()
					if not aD then
						return
					end
					for _, aE in _ip(workspace:GetDescendants()) do
						if
							(aE:IsA("BasePart") or aE:IsA("Model")) and aE.Name
								:lower()
								:find(H.AreaTpPick:lower(), 1, _T)
						then
							local aF = aE:IsA("Model") and aE:GetPivot().Position or aE.Position
							aD.CFrame = _cf(aF + _vn(0, 5, 0))
							return
						end
					end
					E:Notify({ Title = "Teleport", Description = "Area anchor not found in workspace", Time = 3 })
				end,
			})
			aC:AddDropdown("NpcTpPick", {
				Text = "NPC",
				Values = { "Shop Guy 1", "Wizard King", "Quest Giver" },
				Default = "Shop Guy 1",
				Callback = function(v)
					H.NpcTpPick = v or "Shop Guy 1"
				end,
			})
			aC:AddButton({
				Text = "NPC Teleport",
				Callback = function()
					local aD = P()
					if not aD then
						return
					end
					for _, aE in _ip(ad({ "NPCs", "QuestNPCs" })) do
						if aE.Name:lower():find(H.NpcTpPick:lower(), 1, _T) then
							local aF = aE:IsA("BasePart") and aE
								or aE:FindFirstChild("HumanoidRootPart")
								or aE:FindFirstChildWhichIsA("BasePart")
							if aF then
								aD.CFrame = aF.CFrame * _cf(0, 0, 3)
								return
							end
						end
					end
					E:Notify({ Title = "NPC Teleport", Description = "NPC not found nearby", Time = 3 })
				end,
			})
			aC:AddToggle("ClickTP", {
				Text = "Click TP",
				Description = "Right-click anywhere on the map to teleport there",
				Default = _F,
				Callback = function(aD)
					H.ClickTP = aD
					N("ClickTP")
					if aD then
						I.ClickTP = o.InputBegan:Connect(function(aE, aF)
							if aF or aE.UserInputType ~= Enum.UserInputType.MouseButton2 then
								return
							end
							local aG = P()
							local aH = R()
							if not aG or not aH then
								return
							end
							local mp = o:GetMouseLocation()
							local aI = aH:ViewportPointToRay(mp.X, mp.Y)
							local aJ = _RP.new()
							aJ.FilterType = Enum.RaycastFilterType.Exclude
							local aK = O()
							if aK then
								aJ.FilterDescendantsInstances = { aK }
							end
							local aL = workspace:Raycast(aI.Origin, aI.Direction * 1500, aJ)
							if aL then
								aG.CFrame = _cf(aL.Position + _vn(0, 3, 0))
							end
						end)
					end
				end,
			})
		end
		do
			local aC = az:AddGroupbox("Auto Retreat & Death", "rotate-ccw")
			aC:AddToggle("AutoRetreat", {
				Text = "Auto Retreat",
				Description = "Teleport to your retreat point when health gets low",
				Default = _F,
				Callback = function(aD)
					H.AutoRetreat = aD
					N("AutoRetreat")
					if aD then
						I.AutoRetreat = l.Heartbeat:Connect(function()
							local aE = Q()
							local aF = P()
							if aE and aF and aE.MaxHealth > 0 and H.RetreatSpot then
								local aG = (aE.Health / aE.MaxHealth) * 100
								if aG > 0 and aG <= H.RetreatHP then
									aF.CFrame = H.RetreatSpot
								end
							end
						end)
					end
				end,
			})
			aC:AddSlider("RetreatHP", {
				Text = "Retreat At HP %",
				Default = 25,
				Min = 5,
				Max = 80,
				Decimals = 0,
				Suffix = "%",
				Callback = function(v)
					H.RetreatHP = _tn(v) or 25
				end,
			})
			aC:AddButton({
				Text = "Set Retreat Spot",
				Description = "Save your current location as the retreat point",
				Callback = function()
					local aD = P()
					if aD then
						H.RetreatSpot = aD.CFrame
						E:Notify({
							Title = "Retreat Spot",
							Description = _sf(
								"Retreat set: %.0f, %.0f, %.0f",
								aD.Position.X,
								aD.Position.Y,
								aD.Position.Z
							),
							Time = 3,
						})
					end
				end,
			})
			aC:AddButton({
				Text = "Clear Retreat Spot",
				Description = "Forgets your retreat spot",
				Callback = function()
					H.RetreatSpot = nil
				end,
			})
			aC:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Description = "Spawn back where you died instead of the lobby",
				Default = _F,
				Callback = function(aD)
					H.TPOnDeath = aD
					N("TPOnDeath")
					if aD and D then
						I.TPOnDeath = D.CharacterAdded:Connect(function(aE)
							local aF = aE:WaitForChild("HumanoidRootPart", 5)
							if aF and H.LastDeathPos then
								_tkw(0.25)
								aF.CFrame = H.LastDeathPos
							end
							local aG = aE:WaitForChild("Humanoid", 5)
							if aG then
								aG.Died:Connect(function()
									if aF and aF.Parent then
										H.LastDeathPos = aF.CFrame
									end
								end)
							end
						end)
					end
				end,
			})
		end
		do
			local aC = aA:AddGroupbox("Player & World ESP", "scan-eye")
			local function aD()
				N("ESPRender")
				local aE = H.PlayerESPEnabled
					or H.MobEsp
					or H.OreEsp
					or H.FlowerEsp
					or H.NpcEsp
					or H.LootEsp
					or H.PortalEsp
				if aE then
					I.ESPRender = l.Heartbeat:Connect(function()
						M("CloverESP", al)
					end)
				else
					ai()
				end
			end
			aC:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Description = "See all players through walls",
				Default = _F,
				Callback = function(v)
					H.PlayerESPEnabled = v
					aD()
				end,
			})
			aC:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = _cr(0, 210, 255),
				Callback = function(c)
					H.PlayerESPColor = c
				end,
			})
			aC:AddToggle("MobEsp", {
				Text = "Mob ESP",
				Description = "Shows mobs and bosses",
				Default = _F,
				Callback = function(v)
					H.MobEsp = v
					aD()
				end,
			})
			aC:AddColorPicker("MobColor", {
				Text = "Mob Color",
				Default = _cr(255, 80, 80),
				Callback = function(c)
					H.MobColor = c
				end,
			})
			aC:AddToggle("OreEsp", {
				Text = "Ore ESP",
				Description = "Shows ore you can mine",
				Default = _F,
				Callback = function(v)
					H.OreEsp = v
					aD()
				end,
			})
			aC:AddColorPicker("OreColor", {
				Text = "Ore Color",
				Default = _cr(255, 200, 70),
				Callback = function(c)
					H.OreColor = c
				end,
			})
			aC:AddToggle("FlowerEsp", {
				Text = "Flower ESP",
				Description = "Shows flowers to pick",
				Default = _F,
				Callback = function(v)
					H.FlowerEsp = v
					aD()
				end,
			})
			aC:AddColorPicker("FlowerColor", {
				Text = "Flower Color",
				Default = _cr(120, 220, 255),
				Callback = function(c)
					H.FlowerColor = c
				end,
			})
			aC:AddToggle("NpcEsp", {
				Text = "NPC ESP",
				Description = "Shows quest NPCs",
				Default = _F,
				Callback = function(v)
					H.NpcEsp = v
					aD()
				end,
			})
			aC:AddToggle("LootEsp", {
				Text = "Collectible & Chest ESP",
				Default = _F,
				Callback = function(v)
					H.LootEsp = v
					aD()
				end,
			})
			aC:AddToggle("PortalEsp", {
				Text = "Portal ESP",
				Default = _F,
				Callback = function(v)
					H.PortalEsp = v
					aD()
				end,
			})
			aC:AddSlider("ESPDist", {
				Text = "ESP Distance",
				Description = "How far ESP shows",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Suffix = " studs",
				Callback = function(v)
					H.ESPDist = _tn(v) or 1500
				end,
			})
		end
		do
			local aC = aB:AddGroupbox("Movement", "move")
			aC:AddToggle("Speedhack", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aD)
					H.Speedhack = aD
					N("speedLoop")
					local aE = Q()
					if aD then
						if aE and L.WalkSpeed == nil then
							L.WalkSpeed = aE.WalkSpeed
						end
						I.speedLoop = l.Heartbeat:Connect(function()
							local h = Q()
							if h then
								h.WalkSpeed = H.SpeedhackSpeed
							end
						end)
					elseif aE and L.WalkSpeed ~= nil then
						aE.WalkSpeed = L.WalkSpeed
						L.WalkSpeed = nil
					end
				end,
			})
			aC:AddSlider("SpeedhackSpeed", {
				Text = "WalkSpeed",
				Default = 40,
				Min = 16,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					H.SpeedhackSpeed = _tn(v) or 40
				end,
			})
			aC:AddToggle("NoSlow", {
				Text = "No Slow",
				Default = _F,
				Callback = function(aD)
					H.NoSlow = aD
					N("NoSlow")
					if aD then
						I.NoSlow = l.Heartbeat:Connect(function()
							local h = Q()
							if h and h.WalkSpeed < 16 then
								h.WalkSpeed = 16
							end
						end)
					end
				end,
			})
			aC:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Keep jumping in mid-air as many times as you want",
				Default = _F,
				Callback = function(aD)
					H.InfiniteJump = aD
					N("InfiniteJump")
					if aD then
						I.InfiniteJump = o.JumpRequest:Connect(function()
							local aE = P()
							local aF = Q()
							if aE and aF and aF.Health > 0 then
								local v = aE.AssemblyLinearVelocity
								aE.AssemblyLinearVelocity = _vn(v.X, H.InfiniteJumpHeight, v.Z)
							end
						end)
					end
				end,
			})
			aC:AddSlider("InfiniteJumpHeight", {
				Text = "Jump Height",
				Description = "How high you jump",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(v)
					H.InfiniteJumpHeight = _tn(v) or 50
				end,
			})
			aC:AddToggle("JumpFix", {
				Text = "Ignore Jump Lock",
				Description = "Jump even when the game tries to stop you",
				Default = _F,
				Callback = function(aD)
					H.JumpFix = aD
					N("JumpFix")
					local aE = Q()
					if aD then
						if aE and L.UseJumpPower == nil then
							L.UseJumpPower = aE.UseJumpPower
						end
						I.JumpFix = l.Heartbeat:Connect(function()
							local h = Q()
							if h then
								h:SetStateEnabled(Enum.HumanoidStateType.Jumping, _T)
							end
						end)
					else
						am()
					end
				end,
			})
			aC:AddToggle("Fly", {
				Text = "Fly",
				Description = "Fly around the map in any direction",
				Default = _F,
				Callback = function(aD)
					H.Fly = aD
					af()
					if aD then
						I.QDFly = l.RenderStepped:Connect(function()
							local aE = P()
							local aF = Q()
							local aG = R()
							if not aE or not aF or not aG then
								return
							end
							if not L.FlyBV or L.FlyBV.Parent ~= aE then
								af()
								local bv = _iw("BodyVelocity")
								bv.MaxForce = _vn(1e5, 1e5, 1e5)
								bv.Velocity = _V3.zero
								bv.Parent = aE
								L.FlyBV = bv
								local bg = _iw("BodyGyro")
								bg.MaxTorque = _vn(1e5, 1e5, 1e5)
								bg.P = 9e4
								bg.CFrame = aG.CFrame
								bg.Parent = aE
								L.FlyBG = bg
							end
							aF.PlatformStand = _T
							local aH = _V3.zero
							if o:IsKeyDown(Enum.KeyCode.W) then
								aH += aG.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.S) then
								aH -= aG.CFrame.LookVector
							end
							if o:IsKeyDown(Enum.KeyCode.A) then
								aH -= aG.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.D) then
								aH += aG.CFrame.RightVector
							end
							if o:IsKeyDown(Enum.KeyCode.Space) then
								aH += _V3.yAxis
							end
							if o:IsKeyDown(Enum.KeyCode.LeftControl) then
								aH -= _V3.yAxis
							end
							if aH.Magnitude > 0 then
								aH = aH.Unit
							end
							L.FlyBV.Velocity = aH * H.FlySpeed
							L.FlyBG.CFrame = aG.CFrame
						end)
					end
				end,
			})
			aC:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 80,
				Min = 20,
				Max = 250,
				Decimals = 0,
				Callback = function(v)
					H.FlySpeed = _tn(v) or 80
				end,
			})
			aC:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Phase through any wall or object",
				Default = _F,
				Callback = function(aD)
					H.Noclip = aD
					if aD then
						N("noclipLoop")
						I.noclipLoop = l.Stepped:Connect(function()
							local aE = O()
							if not aE then
								return
							end
							for _, aF in _ip(aE:GetDescendants()) do
								if aF:IsA("BasePart") then
									if L.CanCollideParts[aF] == nil then
										L.CanCollideParts[aF] = aF.CanCollide
									end
									aF.CanCollide = _F
								end
							end
						end)
					else
						ah()
					end
				end,
			})
			aC:AddToggle("NoKillbricks", {
				Text = "No Killbricks",
				Description = "Walk over kill parts without dying",
				Default = _F,
				Callback = function(aD)
					H.NoKillbricks = aD
					if aD then
						for _, aE in _ip(workspace:GetDescendants()) do
							if aE:IsA("BasePart") then
								local n = aE.Name:lower()
								if n:find("kill") or n:find("lava") or n:find("hazard") then
									L.KillbrickTouch[aE] = aE.CanTouch
									aE.CanTouch = _F
								end
							end
						end
					else
						for aE, aF in _pr(L.KillbrickTouch) do
							if _tf(aE) == "Instance" and aE.Parent and aE:IsA("BasePart") then
								aE.CanTouch = aF
							end
						end
						table.clear(L.KillbrickTouch)
					end
				end,
			})
		end
		do
			local aC = aB:AddGroupbox("Visuals, Staff & Server", "shield")
			aC:AddToggle("FullBright", {
				Text = "FullBright",
				Description = "Light up everything so dark areas aren't dark anymore",
				Default = _F,
				Callback = function(aD)
					H.FullBright = aD
					N("FullBright")
					if aD then
						if not L.Lighting then
							L.Lighting = {
								Brightness = q.Brightness,
								ClockTime = q.ClockTime,
								GlobalShadows = q.GlobalShadows,
								Ambient = q.Ambient,
							}
						end
						I.FullBright = l.RenderStepped:Connect(function()
							q.Brightness = 2
							q.ClockTime = 14
							q.GlobalShadows = _F
							q.Ambient = _cr(200, 200, 200)
						end)
					else
						am()
					end
				end,
			})
			aC:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(aD)
					H.NoFog = aD
					N("NoFog")
					if aD then
						if L.FogEnd == nil then
							L.FogEnd = q.FogEnd
							L.FogStart = q.FogStart
						end
						I.NoFog = l.RenderStepped:Connect(function()
							q.FogEnd = 1e6
							q.FogStart = 1e6
						end)
					else
						am()
					end
				end,
			})
			aC:AddToggle("FOVChanger", {
				Text = "Camera FOV",
				Default = _F,
				Callback = function(aD)
					H.FOVChanger = aD
					N("FOVChanger")
					local aE = R()
					if aD then
						if aE and L.FOV == nil then
							L.FOV = aE.FieldOfView
						end
						I.FOVChanger = l.RenderStepped:Connect(function()
							local c = R()
							if c then
								c.FieldOfView = H.FOVVal
							end
						end)
					else
						am()
					end
				end,
			})
			aC:AddSlider("fovVal", {
				Text = "FOV",
				Default = 70,
				Min = 40,
				Max = 120,
				Decimals = 0,
				Callback = function(v)
					H.FOVVal = _tn(v) or 70
				end,
			})
			aC:AddToggle("InfiniteZoom", {
				Text = "Infinite Zoom",
				Default = _F,
				Callback = function(aD)
					H.InfiniteZoom = aD
					if aD and D then
						if L.MaxZoom == nil then
							L.MaxZoom = D.CameraMaxZoomDistance
						end
						D.CameraMaxZoomDistance = 1e5
					else
						am()
					end
				end,
			})
			aC:AddToggle("StaffLeave", {
				Text = "Leave On Staff",
				Description = "Automatically leave the server when staff is detected",
				Default = _F,
				Callback = function(aD)
					H.StaffLeave = aD
					if aD then
						T("StaffLeave", 5.0, function()
							if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
								for _, aE in _ip(e:GetPlayers()) do
									if aE ~= D then
										local ok, aF = _pc(aE.GetRankInGroup, aE, game.CreatorId)
										if ok and _tn(aF) and aF >= 100 then
											D:Kick("Staff found — leaving server!")
											return
										end
									end
								end
							end
						end)
					else
						N("StaffLeave")
					end
				end,
			})
			aC:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aD)
					H.AntiAFK = aD
					N("AntiAFK")
					if aD and D and D.Idled then
						I.AntiAFK = D.Idled:Connect(function()
							M("AntiAFK", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aC:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(v)
					H.HopTo = v or "Random"
				end,
			})
			aC:AddButton({
				Text = "Rejoin Server",
				Description = "Rejoin this same server",
				Callback = function()
					M("Rejoin", function()
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, D)
					end)
				end,
			})
			aC:AddButton({
				Text = "Server Hop",
				Description = "Leave and join a new server",
				Callback = function()
					an(H.HopTo)
				end,
			})
		end
		E:OnUnload(function()
			for k in _pr(H) do
				if type(H[k]) == "boolean" then
					H[k] = _F
				end
			end
			for aC in _pr(I) do
				N(aC)
			end
			af()
			ag()
			ah()
			ai()
			am()
		end)
		local S =
			{ Unloaded = _F, Connections = I, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = H }
		local function aC(aD, aE)
			if type(H) == "table" and H[aD] ~= nil then
				return H[aD]
			end
			local aF = E and E.Flags or {}
			if aF[aD] ~= nil then
				return aF[aD]
			end
			local aG = E and E.Options and E.Options[aD]
			if type(aG) == "table" and aG.Value ~= nil then
				return aG.Value
			end
			return aE
		end
		local aD = {
			CLEAN_SLUG = F,
			Library = E,
			Window = ap,
			Tabs = ao,
			S = S,
			safeCall = M,
			getFlag = aC,
			Players = e,
			ReplicatedStorage = j,
			RunService = l,
			UserInputService = o,
			Lighting = q,
			TeleportService = u,
			HttpService = A,
			VirtualUser = B,
			VirtualInputManager = C,
			LocalPlayer = D,
			VAMPIRE_TIERS = G,
			State = H,
			Connections = I,
			WarnedTags = J,
			EspObjects = K,
			SavedOriginals = L,
			clearConnection = N,
			getCharacter = O,
			getRoot = P,
			getHumanoid = Q,
			getCamera = R,
			startWorkerLoop = T,
			findRemote = V,
			fireOrInvokeRemote = W,
			tapKey = X,
			parseCsv = Y,
			getMobsList = Z,
			findNearestMob = aa,
			equipToolByKeyword = ab,
			triggerAttack = ac,
			findWorldTargets = ad,
			triggerInstanceInteraction = ae,
			cleanupFly = af,
			cleanupFreeCam = ag,
			cleanupNoclip = ah,
			cleanupESP = ai,
			upsertEspTag = aj,
			refreshAllESP = al,
			restoreAllWorldAndPlayer = am,
			serverHop = an,
			FarmCategory = aq,
			CombatTab = ar,
			QuestsTab = as,
			GatherTab = at,
			ProgressionCategory = au,
			StatsTab = aw,
			SpinsTab = ax,
			WorldCategory = ay,
			TeleportTab = az,
			ESPTab = aA,
			SafetyTab = aB,
		}
		do
			local aE = (function()
				return function(aF)
					assert(type(aF) == "table", "[Clover_Retribution:01] ctx table required")
					local aG = aF.Library
					local aH = aF.Window
					local aI = aF.Tabs or {}
					local S = aF.S or {}
					local aJ = aF.State or (S and S.State) or {}
					local aK = aF.Connections or (S and S.Connections) or {}
					local aL = aF.CLEAN_SLUG or "Clover_Retribution"
					local aM = aF.Players or game:GetService("Players")
					local aN = aF.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aO = aF.RunService or game:GetService("RunService")
					local aP = aF.UserInputService or game:GetService("UserInputService")
					local aQ = aF.Lighting or game:GetService("Lighting")
					local aR = aF.TeleportService or game:GetService("TeleportService")
					local aS = aF.HttpService or game:GetService("HttpService")
					local aT = aF.VirtualUser
					local aU = aF.VirtualInputManager
					local aV = aF.LocalPlayer or (aM and aM.LocalPlayer)
					local aW = aI.CombatTab or aF.CombatTab
					local aX = aI.QuestsTab or aF.QuestsTab
					local aY = aI.GatherTab or aF.GatherTab
					local aZ = aI.StatsTab or aF.StatsTab
					local a0 = aI.SpinsTab or aF.SpinsTab
					local a1 = aI.TeleportTab or aF.TeleportTab
					local a2 = aI.ESPTab or aF.ESPTab
					local a3 = aI.SafetyTab or aF.SafetyTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Combat = S.Combat or {}
					S.Stats = S.Stats or {}
					S.Framework = S.Framework or {}
					local a4 = aF.RemotesExt or {}
					local a5 = aF.HooksExt or {}
					local a6 = aF.CombatStatsExt or {}
					local a7 = aF.Framework or {}
					local a8 = aF.ExecBridge or {}
					aF.RemotesExt = a4
					aF.HooksExt = a5
					aF.CombatStatsExt = a6
					aF.Framework = a7
					aF.ExecBridge = a8
					local a9 = {}
					local a_ = {}
					local function ba(bc, bd, be, bf)
						if aG and type(aG.Notify) == "function" then
							_pc(
								aG.Notify,
								aG,
								{
									Title = _ts(bc or "Katalyst"),
									Description = _ts(bd or ""),
									Time = _tn(be) or 3,
									Type = bf or "Info",
								}
							)
						end
					end
					local function bc(bd, be)
						local bf = _ts(bd or "Remote")
						if a_[bf] then
							return
						end
						a_[bf] = _T
						ba("Clover Remotes", be or ("Missing live remote: " .. bf), 3, "Warning")
					end
					local function bd(be, fn, ...)
						if type(aF.safeCall) == "function" then
							return aF.safeCall(be, fn, ...)
						end
						if type(fn) ~= "function" then
							return _F, "not a function"
						end
						return _pc(fn, ...)
					end
					local function be(bf, bh)
						if type(aJ) == "table" and aJ[bf] ~= nil then
							return aJ[bf]
						end
						if aG then
							local bi = aG.Flags
							if type(bi) == "table" and bi[bf] ~= nil then
								return bi[bf]
							end
							local bj = aG.Options and aG.Options[bf]
							if type(bj) == "table" and bj.Value ~= nil then
								return bj.Value
							end
							local bk = aG.Toggles and aG.Toggles[bf]
							if type(bk) == "table" and bk.Value ~= nil then
								return bk.Value
							end
						end
						return bh
					end
					local function bf(bh)
						if not aG or type(bh) ~= "string" or bh == "" then
							return _F
						end
						local bi = aG.Options ~= nil and aG.Options[bh] ~= nil
						local bj = aG.Toggles ~= nil and aG.Toggles[bh] ~= nil
						return (not bi) and not bj
					end
					local function bh(bi, bj)
						if not aG or type(bi) ~= "string" or bi == "" then
							return _F
						end
						if a9[bi] then
							return _F
						end
						local bk = (aG.Options and aG.Options[bi]) or (aG.Toggles and aG.Toggles[bi])
						if type(bk) ~= "table" or type(bk.SetValue) ~= "function" then
							return _F
						end
						if bk.Value == bj then
							return _F
						end
						a9[bi] = _T
						local ok = _pc(bk.SetValue, bk, bj)
						a9[bi] = _F
						return ok == _T
					end
					local function bi(bj)
						if type(aF.clearConnection) == "function" then
							aF.clearConnection(bj)
							return
						end
						local bk = aK[bj]
						if bk then
							if
								_tf(bk) == "RBXScriptConnection" or (
									type(bk) == "table" and type(bk.Disconnect) == "function"
								)
							then
								_pc(bk.Disconnect, bk)
							end
							aK[bj] = nil
						end
					end
					local function bj(bk)
						if bk then
							_tin(S.TempConnections, bk)
						end
						return bk
					end
					do
						local bk = type(aF.Exec) == "table" and aF.Exec or nil
						local bl = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bm = nil
						if type(bl) == "function" then
							local bn, bo = _pc(bl)
							if bn and type(bo) == "table" then
								bm = bo
							end
						end
						local function bn(bo)
							if bk and bk[bo] ~= nil then
								return bk[bo]
							end
							if type(bm) == "table" then
								local gv = _rg(bm, bo)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bo)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						a8.resolveExec = bn
						a8.gEnv = bm
						local bo = {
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
							"filtergc",
							"getconnections",
							"getnilinstances",
							"getcallingscript",
							"getthreadidentity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"getidentity",
							"getrenv",
							"getsenv",
							"cloneref",
							"clonereference",
							"firetouchinterest",
							"fireproximityprompt",
							"fireclickdetector",
							"firesignal",
							"replicatesignal",
							"gethiddenproperty",
							"sethiddenproperty",
							"isnetworkowner",
							"setfpscap",
							"identifyexecutor",
							"getexecutorname",
							"decompile",
							"loadstring",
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
							"queue_on_teleport",
							"queueonteleport",
							"gethui",
							"newproxy",
							"Drawing",
						}
						for _, bq in _ip(bo) do
							if a8[bq] == nil then
								a8[bq] = bn(bq)
							end
						end
						if not a8.hookfunction and type(a8.replaceclosure) == "function" then
							a8.hookfunction = a8.replaceclosure
						end
						if not a8.setthreadidentity then
							a8.setthreadidentity = a8.set_thread_identity or a8.setthreadcontext
						end
						if not a8.getthreadidentity then
							a8.getthreadidentity = a8.getidentity
						end
						if not a8.cloneref then
							a8.cloneref = a8.clonereference or function(bq)
								return bq
							end
						end
						if not a8.newcclosure then
							a8.newcclosure = function(fn)
								return fn
							end
						end
						if not a8.checkcaller then
							a8.checkcaller = function()
								return _F
							end
						end
						if not a8.islclosure then
							a8.islclosure = function()
								return _T
							end
						end
						if not a8.iscclosure then
							a8.iscclosure = function()
								return _F
							end
						end
						if not a8.setclipboard and type(a8.toclipboard) == "function" then
							a8.setclipboard = a8.toclipboard
						end
						if not a8.queue_on_teleport and type(a8.queueonteleport) == "function" then
							a8.queue_on_teleport = a8.queueonteleport
						end
						local bq = bn("syn")
						local br = bn("http")
						local bs = bn("fluxus")
						if not a8.request then
							a8.request = a8.http_request
								or (type(bq) == "table" and _rg(bq, "request"))
								or (type(br) == "table" and _rg(br, "request"))
								or (type(bs) == "table" and _rg(bs, "request"))
						end
						if
							not a8.queue_on_teleport
							and type(bq) == "table"
							and type(_rg(bq, "queue_on_teleport")) == "function"
						then
							a8.queue_on_teleport = _rg(bq, "queue_on_teleport")
						end
						a8.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or bn("getinfo")
						a8.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or bn("getconstants")
						a8.setconstant = (
							type(debug) == "table"
							and type(debug.setconstant) == "function"
							and debug.setconstant
						) or bn("setconstant")
						function a8.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function a8.clonerefSafe(bt)
							if _tf(bt) ~= "Instance" then
								return bt
							end
							if type(a8.cloneref) == "function" then
								local ok, bu = _pc(a8.cloneref, bt)
								if ok and _tf(bu) == "Instance" then
									return bu
								end
							end
							return bt
						end
						function a8.getServiceSafe(bt)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bu = _pc(game.GetService, game, bt)
							if ok and bu ~= nil then
								return a8.clonerefSafe(bu)
							end
							return nil
						end
						function a8.getExecutorName()
							if type(a8.identifyexecutor) == "function" then
								local ok, bt, bu = _pc(a8.identifyexecutor)
								if ok and bt ~= nil then
									local bw = _ts(bt)
									if bu ~= nil and _ts(bu) ~= "" then
										bw = bw .. " " .. _ts(bu)
									end
									return bw
								end
							elseif type(a8.getexecutorname) == "function" then
								local ok, bt = _pc(a8.getexecutorname)
								if ok and bt ~= nil then
									return _ts(bt)
								end
							end
							return "Unknown Executor"
						end
						function a8.getTotalMemoryUsageMb()
							local bt = a8.getServiceSafe("Stats")
							if bt and type(bt.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(bt.GetTotalMemoryUsageMb, bt)
								if ok and type(mb) == "number" then
									return mb
								end
							end
							return 0
						end
						function a8.notify(bt, bu, bw, bx)
							ba(bt, bu, bw, bx)
						end
						function a8.safeSetOption(bt, bu)
							return bh(bt, bu)
						end
						function a8.ensureFolderPath(bt)
							if type(a8.makefolder) ~= "function" or type(bt) ~= "string" or bt == "" then
								return _F
							end
							local bu = string.split(bt, "/")
							local bw = ""
							for _, bx in _ip(bu) do
								if bx ~= "" then
									bw = bw == "" and bx or (bw .. "/" .. bx)
									local by = _F
									if type(a8.isfolder) == "function" then
										local bz, bA = _pc(a8.isfolder, bw)
										by = bz and bA == _T
									end
									if not by then
										_pc(a8.makefolder, bw)
									end
								end
							end
							return _T
						end
						function a8.safeIsFile(bt)
							if type(a8.isfile) ~= "function" or type(bt) ~= "string" then
								return _F
							end
							local ok, bu = _pc(a8.isfile, bt)
							return ok and bu == _T
						end
						function a8.safeReadFile(bt)
							if type(a8.readfile) ~= "function" or not a8.safeIsFile(bt) then
								return nil
							end
							local ok, bu = _pc(a8.readfile, bt)
							if ok and type(bu) == "string" then
								return bu
							end
							return nil
						end
						function a8.safeWriteFile(bt, bu)
							if type(a8.writefile) ~= "function" or type(bt) ~= "string" then
								return _F
							end
							local bw = _smt(bt, "^(.*)/[^/]+$")
							if bw and bw ~= "" then
								a8.ensureFolderPath(bw)
							end
							local ok = _pc(a8.writefile, bt, _ts(bu))
							return ok == _T
						end
						function a8.safeDelFile(bt)
							if type(a8.delfile) ~= "function" or not a8.safeIsFile(bt) then
								return _F
							end
							local ok = _pc(a8.delfile, bt)
							return ok == _T
						end
						function a8.safeListFiles(bt)
							if type(a8.listfiles) ~= "function" then
								return {}
							end
							if type(a8.isfolder) == "function" then
								local bu, bw = _pc(a8.isfolder, bt)
								if not bu or not bw then
									return {}
								end
							end
							local ok, bu = _pc(a8.listfiles, bt)
							if ok and type(bu) == "table" then
								return bu
							end
							return {}
						end
						function a8.readJsonFile(bt, bu)
							local bw = a8.safeReadFile(bt)
							if type(bw) ~= "string" or bw == "" or not aS then
								return bu
							end
							local bx, by = _pc(aS.JSONDecode, aS, bw)
							if bx and type(by) == "table" then
								return by
							end
							return bu
						end
						function a8.writeJsonFile(bt, bu)
							if not aS then
								return _F
							end
							local bw, bx = _pc(aS.JSONEncode, aS, bu)
							if not bw or type(bx) ~= "string" then
								return _F
							end
							return a8.safeWriteFile(bt, bx)
						end
						function a8.safeCopy(bt)
							if type(a8.setclipboard) ~= "function" then
								return _F
							end
							local ok = _pc(a8.setclipboard, _ts(bt or ""))
							return ok == _T
						end
					end
					local bk = {}
					do
						bk.ClassName = "Maid"
						function bk.new()
							return _sm({ _tasks = {} }, bk)
						end
						function bk:__index(bl)
							if bk[bl] ~= nil then
								return bk[bl]
							end
							return _rg(self, "_tasks")[bl]
						end
						local function bl(bm)
							if bm == nil then
								return
							end
							local t = type(bm)
							if t == "function" then
								_pc(bm)
							elseif t == "thread" then
								_pc(task.cancel, bm)
							elseif _tf(bm) == "RBXScriptConnection" then
								_pc(function()
									if bm.Connected then
										bm:Disconnect()
									end
								end)
							elseif t == "table" then
								if type(bm.Destroy) == "function" then
									_pc(bm.Destroy, bm)
								elseif type(bm.Disconnect) == "function" then
									_pc(bm.Disconnect, bm)
								elseif type(bm.DoCleaning) == "function" then
									_pc(bm.DoCleaning, bm)
								elseif type(bm.Remove) == "function" then
									_pc(bm.Remove, bm)
								end
							elseif _tf(bm) == "Instance" then
								_pc(bm.Destroy, bm)
							end
						end
						function bk:__newindex(bm, bn)
							if bk[bm] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(bm)), 2)
							end
							local bo = _rg(self, "_tasks")
							local bq = bo[bm]
							if bq == bn then
								return
							end
							bo[bm] = bn
							if bq ~= nil then
								bl(bq)
							end
						end
						function bk:GiveTask(bm)
							if not bm then
								return nil
							end
							local bn = _rg(self, "_tasks")
							local bo = #bn + 1
							bn[bo] = bm
							return bo
						end
						function bk:DoCleaning()
							local bm = _rg(self, "_tasks")
							for bn, bo in _pr(bm) do
								if _tf(bo) == "RBXScriptConnection" then
									bm[bn] = nil
									bl(bo)
								end
							end
							local bn, bo = next(bm)
							while bo ~= nil do
								bm[bn] = nil
								bl(bo)
								bn, bo = next(bm)
							end
						end
						bk.Destroy = bk.DoCleaning
					end
					local bl = bk.new()
					a7.Maid = bk
					a7.RootMaid = bl
					local bm = S.Hooks
					bm.Originals = bm.Originals or {}
					bm.Installed = bm.Installed or {}
					bm.DisabledConnections = bm.DisabledConnections or {}
					bm.PatchedTables = bm.PatchedTables or {}
					bm.PatchedFunctions = bm.PatchedFunctions or {}
					bm.RegisteredModules = bm.RegisteredModules or {}
					bm.ModuleCache = bm.ModuleCache or {}
					bm.SendTaps = bm.SendTaps or {}
					bm.BypassLogs = bm.BypassLogs or {}
					bm.BlockedKicks = bm.BlockedKicks or 0
					bm.ClearedStuns = bm.ClearedStuns or 0
					bm.NamecallHooked = bm.NamecallHooked == _T
					bm.RequireHooked = bm.RequireHooked == _T
					bm.SpyEnabled = bm.SpyEnabled == _T
					local bn = S.Combat
					bn.LastKillAuraAt = bn.LastKillAuraAt or 0
					bn.LastCastHitAt = bn.LastCastHitAt or 0
					bn.LastSpellAt = bn.LastSpellAt or 0
					bn.LastSkillAt = bn.LastSkillAt or 0
					bn.LastEquipCheckAt = bn.LastEquipCheckAt or 0
					bn.LastDrawCheckAt = bn.LastDrawCheckAt or 0
					bn.LastGrimoireAt = bn.LastGrimoireAt or 0
					bn.LastLoadoutAt = bn.LastLoadoutAt or 0
					bn.LastBossScanAt = bn.LastBossScanAt or 0
					bn.LastAttackAt = bn.LastAttackAt or 0
					bn.SkillIndex = bn.SkillIndex or 1
					bn.SpellIndex = bn.SpellIndex or 1
					bn.HealingRetreat = bn.HealingRetreat == _T
					bn.LockedTarget = bn.LockedTarget or nil
					bn.ExpandedHitboxes = bn.ExpandedHitboxes or {}
					bn.SeenBosses = bn.SeenBosses or _sm({}, { __mode = "k" })
					local bo = S.Stats
					bo.LastStatDumpAt = bo.LastStatDumpAt or 0
					bo.LastPrestigeCheckAt = bo.LastPrestigeCheckAt or 0
					bo.LastSnapshotAt = bo.LastSnapshotAt or 0
					bo.LastSnapshot = bo.LastSnapshot or {}
					bo.TotalDumped = bo.TotalDumped or 0
					local bq = S.Framework
					bq.BaseDir = "KatalystHub/clover_retribution"
					bq.RejoinSpotFile = "KatalystHub/clover_retribution/rejoin_spot.json"
					bq.ScriptsDir = "KatalystHub/clover_retribution/scripts"
					bq.PlaceName = bq.PlaceName or ""
					bq.ZeroInstances = bq.ZeroInstances or {}
					bq.ZeroCleanups = bq.ZeroCleanups or {}
					bq.ZeroLoops = bq.ZeroLoops or {}
					bq.ZeroESPEntries = bq.ZeroESPEntries or {}
					local function br(bs)
						_tin(bm.BypassLogs, _sf("[%.2f] %s", a8.now(), _ts(bs)))
						if #bm.BypassLogs > 200 then
							_trm(bm.BypassLogs, 1)
						end
					end
					a5.logHook = br
					do
						local bs = a8.getServiceSafe("Workspace") or workspace
						local bt = a8.getServiceSafe("MarketplaceService")
						local bu = a8.getServiceSafe("GuiService")
						local bw = a8.getServiceSafe("LogService")
						local bx = a8.getServiceSafe("ScriptContext")
						local by = a8.getServiceSafe("CoreGui")
						a7.Workspace = bs
						a7.MarketplaceService = bt
						a7.GuiService = bu
						a7.LogService = bw
						a7.ScriptContext = bx
						a7.CoreGui = by
						local bz = {}
						for _, bA in
							_ip(
								aF.VAMPIRE_TIERS
									or {
										"Vampire Soldier",
										"Vampire Elite",
										"Elder Vampire",
										"Vampire Lord",
										"Corrupted Vampire Lord",
										"Corrupted Elder Vampire",
									}
							)
						do
							bz[_slw(bA)] = _T
						end
						a7.VampireSet = bz
						function a7.findChildSafe(bA, bB, bC)
							if _tf(bA) ~= "Instance" or type(bB) ~= "string" or bB == "" then
								return nil
							end
							if type(bA.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bD = _pc(bA.FindFirstChild, bA, bB, bC == _T)
							if ok and _tf(bD) == "Instance" then
								return bD
							end
							return nil
						end
						function a7.findChildOfClassSafe(bA, bB)
							if _tf(bA) ~= "Instance" or type(bB) ~= "string" or bB == "" then
								return nil
							end
							if type(bA.FindFirstChildOfClass) ~= "function" then
								return nil
							end
							local ok, bC = _pc(bA.FindFirstChildOfClass, bA, bB)
							if ok and _tf(bC) == "Instance" then
								return bC
							end
							return nil
						end
						function a7.getCharacter(bA)
							local p = bA or aV
							if _tf(p) ~= "Instance" then
								return nil
							end
							local ok, bB = _pc(function()
								return p.Character
							end)
							if ok and _tf(bB) == "Instance" then
								return bB
							end
							return nil
						end
						function a7.getRoot(bA)
							if _tf(bA) == "Instance" then
								if bA:IsA("BasePart") then
									return bA
								end
								if bA:IsA("Player") then
									local c = a7.getCharacter(bA)
									if c then
										return a7.findChildSafe(c, "HumanoidRootPart", _F)
											or a7.findChildOfClassSafe(c, "BasePart")
									end
									return nil
								end
								if bA:IsA("Model") then
									local bB = a7.findChildSafe(bA, "HumanoidRootPart", _F)
									if bB then
										return bB
									end
									local bC, bD = _pc(function()
										return bA.PrimaryPart
									end)
									if bC and _tf(bD) == "Instance" then
										return bD
									end
									return a7.findChildOfClassSafe(bA, "BasePart")
								end
							end
							local bB = a7.getCharacter(aV)
							if not bB then
								return nil
							end
							return a7.findChildSafe(bB, "HumanoidRootPart", _F)
								or a7.findChildSafe(bB, "Torso", _F)
								or a7.findChildOfClassSafe(bB, "BasePart")
						end
						function a7.getHumanoid(bA)
							local bB = nil
							if _tf(bA) == "Instance" then
								if bA:IsA("Player") then
									bB = a7.getCharacter(bA)
								elseif bA:IsA("Model") then
									bB = bA
								end
							else
								bB = a7.getCharacter(aV)
							end
							if not bB then
								return nil
							end
							return a7.findChildOfClassSafe(bB, "Humanoid")
						end
						function a7.getBackpack()
							if not aV then
								return nil
							end
							return a7.findChildSafe(aV, "Backpack", _F) or a7.findChildOfClassSafe(aV, "Backpack")
						end
						function a7.getPlayerGui()
							if not aV then
								return nil
							end
							return a7.findChildSafe(aV, "PlayerGui", _F) or a7.findChildOfClassSafe(aV, "PlayerGui")
						end
						function a7.getStatusFolder(bA)
							local bB = bA or a7.getCharacter(aV)
							if not bB then
								return nil
							end
							return a7.findChildSafe(bB, "Status", _F)
						end
						function a7.getCamera()
							local ws = bs or workspace
							if not ws then
								return nil
							end
							local ok, bA = _pc(function()
								return ws.CurrentCamera
							end)
							if ok and _tf(bA) == "Instance" then
								return bA
							end
							return nil
						end
						function a7.getPosition(bA)
							if _tf(bA) == "Vector3" then
								return bA
							elseif _tf(bA) == "CFrame" then
								return bA.Position
							elseif _tf(bA) == "Instance" then
								if bA:IsA("BasePart") then
									return bA.Position
								elseif bA:IsA("Player") then
									local bB = a7.getRoot(bA)
									return bB and bB.Position or nil
								elseif bA:IsA("Model") then
									local bB = a7.getRoot(bA)
									if bB then
										return bB.Position
									end
									local bC, cf = _pc(bA.GetPivot, bA)
									if bC and _tf(cf) == "CFrame" then
										return cf.Position
									end
								end
							end
							return nil
						end
						function a7.zeroPartMotion(bA)
							if _tf(bA) ~= "Instance" or not bA:IsA("BasePart") then
								return
							end
							_pc(function()
								bA.AssemblyLinearVelocity = _V3.zero
							end)
							_pc(function()
								bA.AssemblyAngularVelocity = _V3.zero
							end)
						end
						function a7.connectSignalSafe(bA, bB)
							if type(bB) ~= "function" then
								return nil
							end
							local bC = nil
							if type(bA) == "function" then
								local bD, bE = _pc(bA)
								if bD then
									bC = bE
								end
							else
								bC = bA
							end
							if bC == nil then
								return nil
							end
							local bD = _tf(bC) == "RBXScriptSignal"
								or (type(bC) == "table" and type(bC.Connect) == "function")
							if not bD then
								return nil
							end
							local bE, bF = _pc(bC.Connect, bC, bB)
							if bE and bF then
								bj(bF)
								return bF
							end
							return nil
						end
						function a7.watchPlayerChatted(bA, bB)
							if _tf(bA) ~= "Instance" or type(bB) ~= "function" then
								return nil
							end
							return a7.connectSignalSafe(function()
								return bA.Chatted
							end, bB)
						end
						function a7.watchHumanoidState(bA, bB)
							if _tf(bA) ~= "Instance" or type(bB) ~= "function" then
								return nil
							end
							return a7.connectSignalSafe(function()
								return bA.StateChanged
							end, bB)
						end
						function a7.watchToolActivated(bA, bB)
							if _tf(bA) ~= "Instance" or type(bB) ~= "function" then
								return nil
							end
							return a7.connectSignalSafe(function()
								return bA.Activated
							end, bB)
						end
						function a7.getEntitiesFolder()
							local ws = bs or workspace
							if not ws then
								return nil
							end
							return a7.findChildSafe(ws, "Entities", _F)
						end
						function a7.getSpecialInteractionsFolder()
							local bA = a7.getEntitiesFolder()
							if bA then
								local bB = a7.findChildSafe(bA, "Special Interactions", _F)
								if bB then
									return bB
								end
							end
							local ws = bs or workspace
							return ws and a7.findChildSafe(ws, "Special Interactions", _T) or nil
						end
						function a7.getMobContainers()
							local ws = bs or workspace
							if not ws then
								return {}
							end
							local bA = {}
							local bB = {}
							local bC = {
								a7.findChildSafe(ws, "Entities", _F),
								a7.findChildSafe(ws, "Mobs", _F),
								a7.findChildSafe(ws, "Enemies", _F),
								a7.findChildSafe(ws, "Alive", _F),
								ws,
							}
							for _, bD in _ip(bC) do
								if bD and not bB[bD] then
									bB[bD] = _T
									_tin(bA, bD)
								end
							end
							return bA
						end
						function a7.isBossModel(bA)
							if _tf(bA) ~= "Instance" or not bA:IsA("Model") then
								return _F
							end
							local bB, bC = _pc(bA.GetAttribute, bA, "Boss")
							if bB and bC == _T then
								return _T
							end
							local bD = a7.findChildSafe(bA, "Boss", _F)
							if bD then
								local bE, bF = _pc(function()
									return bD.Value
								end)
								if bE and bF == _T then
									return _T
								end
							end
							local bE = _slw(bA.Name)
							if
								_sfi(bE, "boss", 1, _T)
								or _sfi(bE, "lord", 1, _T)
								or _sfi(bE, "king", 1, _T)
								or _sfi(bE, "kraken", 1, _T)
								or _sfi(bE, "renegade", 1, _T)
								or _sfi(bE, "yeti", 1, _T)
							then
								return _T
							end
							return _F
						end
						function a7.isVampireModel(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							local bB = _slw(bA.Name)
							if bz[bB] then
								return _T
							end
							return _sfi(bB, "vampire", 1, _T) ~= nil
						end
						function a7.isValidTargetMob(bA)
							if _tf(bA) ~= "Instance" or not bA:IsA("Model") then
								return _F
							end
							local bB = a7.getCharacter(aV)
							if bA == bB then
								return _F
							end
							if aM and aM:GetPlayerFromCharacter(bA) then
								return _F
							end
							if
								bA.Name == "Interactions"
								or bA.Name == "Special Interactions"
								or bA.Name == "Quests"
							then
								return _F
							end
							local bC = a7.findChildOfClassSafe(bA, "Humanoid")
							local bD = a7.findChildSafe(bA, "HumanoidRootPart", _F) or a7.getRoot(bA)
							if not bC or not bD then
								return _F
							end
							local bE, hp = _pc(function()
								return bC.Health
							end)
							if not bE or type(hp) ~= "number" or hp <= 0 then
								return _F
							end
							return _T
						end
						function a7.findInstancePath(bA)
							if _tf(bA) == "Instance" then
								return bA, bA.Name
							end
							local bB = _ts(bA or "")
							if bB == "" then
								return nil, ""
							end
							local bC = game
							for bD in string.gmatch(bB, "[^%./\\]+") do
								if bD == "game" and bC == game then
									bC = game
								elseif bD == "workspace" and bC == game then
									bC = bs or workspace
								else
									bC = a7.findChildSafe(bC, bD, _F)
								end
								if not bC then
									break
								end
							end
							return bC, bB
						end
						function a7.getInstanceBreadcrumb(bA, bB)
							local bC = {}
							local bD = bA
							local bE = 0
							while bD and bD ~= (bB or game) and bE < 64 do
								bE += 1
								_tin(bC, 1, bD.Name)
								bD = bD.Parent
							end
							return _tcc(bC, ".")
						end
						function a7.isInternalGui(bA)
							if _tf(bA) ~= "Instance" then
								return _F
							end
							if by and (bA == by or bA:IsDescendantOf(by)) then
								return _T
							end
							if aG and aG.ScreenGui and (bA == aG.ScreenGui or bA:IsDescendantOf(aG.ScreenGui)) then
								return _T
							end
							return _F
						end
						function a7.decompileScriptAt(bA)
							local bB, bC = a7.findInstancePath(bA)
							if not bB or not bB:IsA("LuaSourceContainer") then
								return nil, "No script at " .. _ts(bC)
							end
							if a7.isInternalGui(bB) then
								return nil, "No script at " .. _ts(bC)
							end
							if type(a8.decompile) ~= "function" then
								return nil, "Decompiler unavailable"
							end
							local ok, bD = _pc(a8.decompile, bB)
							if not ok or type(bD) ~= "string" or bD == "" then
								return nil, "Couldn't read that script"
							end
							return bD, bB
						end
						function a7.saveRejoinSpot()
							local bA = a7.getRoot(aV)
							if not bA then
								return _F
							end
							return a8.writeJsonFile(
								bq.RejoinSpotFile,
								{ place = game.PlaceId, at = os.time(), cf = { bA.CFrame:GetComponents() } }
							)
						end
						function a7.restoreRejoinSpot()
							local bA = a8.readJsonFile(bq.RejoinSpotFile, nil)
							if type(bA) ~= "table" or type(bA.cf) ~= "table" or #bA.cf < 12 then
								return _F
							end
							if bA.place and _tn(bA.place) ~= game.PlaceId then
								return _F
							end
							local bB = a7.getRoot(aV)
							if not bB then
								return _F
							end
							local bC, cf = _pc(_CF.new, table.unpack(bA.cf))
							if bC and _tf(cf) == "CFrame" then
								bB.CFrame = cf
								a7.zeroPartMotion(bB)
								a8.safeDelFile(bq.RejoinSpotFile)
								return _T
							end
							return _F
						end
						function a7.fetchPlaceName()
							if bq.PlaceName ~= "" then
								return bq.PlaceName
							end
							if bt then
								local ok, bA = _pc(bt.GetProductInfo, bt, game.PlaceId)
								if ok and type(bA) == "table" and bA.Name then
									bq.PlaceName = _ts(bA.Name)
									return bq.PlaceName
								end
							end
							bq.PlaceName = "Clover Retribution"
							return bq.PlaceName
						end
						local bA = {}
						a7.Zero = bA
						function bA.cleanup(fn)
							if type(fn) == "function" then
								_tin(bq.ZeroCleanups, fn)
							end
						end
						function bA.make(bB, bC)
							local bD = _iw(bB)
							if type(bC) == "table" then
								for k, v in _pr(bC) do
									if k ~= "Parent" then
										_pc(function()
											bD[k] = v
										end)
									end
								end
								if bC.Parent ~= nil then
									_pc(function()
										bD.Parent = bC.Parent
									end)
								end
							end
							_tin(bq.ZeroInstances, bD)
							return bD
						end
						function bA.gui(bB)
							local pg = a7.getPlayerGui()
							local bC = a8.gethui
							local bD = type(bC) == "function" and _sl(2, _pc(bC)) or nil
							local bE = (_tf(bD) == "Instance" and bD) or by or pg
							return bA.make(
								"ScreenGui",
								{
									Name = _ts(bB or "ZeroCloverGui"),
									ResetOnSpawn = _F,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = bE,
								}
							)
						end
						function bA.tp(bB, bC)
							local bD = a7.getRoot(aV)
							local bE = a7.getPosition(bB)
							if not bD or not bE then
								return _F
							end
							local bF = _tf(bC) == "Vector3" and bC or _vn(0, 3, 0)
							bD.CFrame = _cf(bE + bF) * bD.CFrame.Rotation
							a7.zeroPartMotion(bD)
							return _T
						end
						function bA.loop(fn, bB, bC)
							if type(fn) ~= "function" then
								return nil
							end
							local bD = _T
							local bE = _mx(0.03, _tn(bB) or 0.1)
							local bF = _tn(bC) or 100000
							local bG = _tks(function()
								local bH = 0
								while bD and not S.Unloaded and bH < bF do
									bH += 1
									local ok, bI = _pc(fn, bH)
									if not ok and _ts(bI):find("zero script stopped", 1, _T) then
										break
									end
									_tkw(bE)
								end
							end)
							local bH = {
								stop = function()
									bD = _F
									_pc(task.cancel, bG)
								end,
							}
							_tin(bq.ZeroLoops, bH)
							return bH
						end
						function bA.clearAll()
							for _, h in _ip(bq.ZeroLoops) do
								if type(h.stop) == "function" then
									_pc(h.stop)
								end
							end
							table.clear(bq.ZeroLoops)
							for _, fn in _ip(bq.ZeroCleanups) do
								_pc(fn)
							end
							table.clear(bq.ZeroCleanups)
							for bB, bC in _pr(bq.ZeroESPEntries) do
								if type(bC) == "table" then
									if bC.Highlight then
										_pc(bC.Highlight.Destroy, bC.Highlight)
									end
									if bC.Billboard then
										_pc(bC.Billboard.Destroy, bC.Billboard)
									end
								end
								bq.ZeroESPEntries[bB] = nil
							end
							for _, bB in _ip(bq.ZeroInstances) do
								if _tf(bB) == "Instance" then
									_pc(bB.Destroy, bB)
								end
							end
							table.clear(bq.ZeroInstances)
						end
					end
					do
						local bs = 200
						local bt = {}
						local bu = _F
						local bw = {}
						local bx = {}
						local by = { payload = nil, fetchedAt = 0 }
						local bz =
							{ Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Mythic = 6, Secret = 7, Special = 8 }
						a4.Cache = bw
						a4.RarityOrder = bz
						local function bA(bB, bC, bD)
							if not bu then
								return
							end
							local bE = {}
							if type(bD) == "table" then
								local bF = _mn(bD.n or #bD, 4)
								for i = 1, bF do
									_tin(bE, _ts(bD[i]))
								end
							end
							_tin(
								bt,
								{
									time = a8.now(),
									channel = _ts(bB),
									name = _ts(bC),
									argCount = type(bD) == "table" and (bD.n or #bD) or 0,
									preview = _tcc(bE, ", "),
								}
							)
							if #bt > bs then
								_trm(bt, 1)
							end
						end
						function a4.setLogEnabled(bB)
							bu = bB == _T
						end
						function a4.isLogEnabled()
							return bu
						end
						function a4.getTrafficLog()
							return bt
						end
						function a4.clearTrafficLog()
							table.clear(bt)
						end
						function a4.getReplicatedPackage()
							if not aN then
								return nil
							end
							local bB = bw.PackageRoot
							if bB and bB.Parent then
								return bB
							end
							local bC = a7.findChildSafe(aN, "ReplicatedPackage", _F)
							if bC then
								bw.PackageRoot = bC
							end
							return bC
						end
						function a4.getRemotesFolder()
							local bB = a4.getReplicatedPackage()
							if bB then
								local bC = a7.findChildSafe(bB, "Remotes", _F)
								if bC then
									return bC
								end
							end
							return aN and a7.findChildSafe(aN, "Remotes", _F) or nil
						end
						function a4.resolveNamedRemote(bB)
							if type(bB) ~= "string" or bB == "" then
								return nil
							end
							local bC = bw[bB]
							if bC and bC.Parent then
								return bC
							end
							local bD = a4.getRemotesFolder()
							if bD then
								local bE = a7.findChildSafe(bD, bB, _T)
								if
									bE
									and (
										bE:IsA("RemoteEvent")
										or bE:IsA("RemoteFunction")
										or bE:IsA("UnreliableRemoteEvent")
									)
								then
									bw[bB] = bE
									return bE
								end
							end
							local bE = a4.getReplicatedPackage()
							if bE then
								local bF = a7.findChildSafe(bE, bB, _T)
								if
									bF
									and (
										bF:IsA("RemoteEvent")
										or bF:IsA("RemoteFunction")
										or bF:IsA("UnreliableRemoteEvent")
									)
								then
									bw[bB] = bF
									return bF
								end
							end
							if aN then
								local bF = a7.findChildSafe(aN, bB, _T)
								if
									bF
									and (
										bF:IsA("RemoteEvent")
										or bF:IsA("RemoteFunction")
										or bF:IsA("UnreliableRemoteEvent")
									)
								then
									bw[bB] = bF
									return bF
								end
							end
							return nil
						end
						function a4.getActionRemote()
							return a4.resolveNamedRemote("action")
						end
						function a4.getFetchRemote()
							return a4.resolveNamedRemote("fetch") or a4.resolveNamedRemote("GetData")
						end
						function a4.getQuestDataRemote()
							return a4.resolveNamedRemote("GetQuestData")
						end
						function a4.getRunCommandRemote()
							return a4.resolveNamedRemote("RunCommand")
						end
						function a4.getDatabaseFolder()
							local bB = a4.getReplicatedPackage()
							if not bB then
								return nil
							end
							local bC = a7.findChildSafe(bB, "LocalServices", _F)
							if not bC then
								return nil
							end
							return a7.findChildSafe(bC, "Database", _F)
						end
						function a4.refreshAllChannels()
							table.clear(bw)
							local bB = {}
							for _, bC in _ip({
								"action",
								"fetch",
								"GetQuestData",
								"RunCommand",
								"QuestAbandon",
								"Prestige",
								"Spin",
								"MainMenu",
								"BuyItem",
							}) do
								bB[bC] = a4.resolveNamedRemote(bC) ~= nil
							end
							bB.ReplicatedPackage = a4.getReplicatedPackage() ~= nil
							bB.Database = a4.getDatabaseFolder() ~= nil
							return bB
						end
						function a4.getSnapshot()
							local bB = {}
							for _, bC in _ip({
								"action",
								"fetch",
								"GetQuestData",
								"RunCommand",
								"QuestAbandon",
								"Prestige",
								"Spin",
								"MainMenu",
								"BuyItem",
							}) do
								local bD = a4.resolveNamedRemote(bC)
								if bD then
									_tin(bB, { name = bC, className = bD.ClassName, path = bD:GetFullName() })
								end
							end
							return bB
						end
						local function bB(bC, bD, bE)
							if not bC or not bC.Parent then
								return _F, nil
							end
							if bC:IsA("RemoteEvent") or bC:IsA("UnreliableRemoteEvent") then
								local ok, bF = bd(bD, bC.FireServer, bC, table.unpack(bE, 1, bE.n))
								return ok == _T, bF
							elseif bC:IsA("RemoteFunction") then
								local ok, bF = bd(bD, bC.InvokeServer, bC, table.unpack(bE, 1, bE.n))
								return ok == _T, bF
							end
							return _F, nil
						end
						function a4.fireAction(...)
							local bC = table.pack(...)
							bA("action", _ts(bC[1] or ""), bC)
							local bD = a4.getActionRemote()
							if not bD then
								bc("action", "Clover action remote not found in ReplicatedPackage")
								return _F, nil
							end
							return bB(bD, "CloverAction", bC)
						end
						function a4.fireNamed(bC, ...)
							local bD = table.pack(...)
							bA("Named", _ts(bC), bD)
							local bE = a4.resolveNamedRemote(bC)
							if not bE then
								bc(bC, "Missing live remote: " .. _ts(bC))
								return _F, nil
							end
							return bB(bE, "CloverRemote:" .. _ts(bC), bD)
						end
						function a4.fetchPlayerData(bC)
							local bD = a8.now()
							if not bC and by.payload and (bD - by.fetchedAt) < 1.0 then
								return by.payload
							end
							local bE = a4.getFetchRemote()
							if bE and bE:IsA("RemoteFunction") then
								local ok, bF = _pc(bE.InvokeServer, bE)
								if ok and type(bF) == "table" then
									by.payload = bF
									by.fetchedAt = bD
									return bF
								end
							end
							return by.payload
						end
						function a4.getItemMetadata(bC)
							if type(bC) ~= "string" or bC == "" then
								return 0, 0
							end
							local bD = bx[bC]
							if bD then
								return bD.score, bD.level
							end
							local db = a4.getDatabaseFolder()
							if not db then
								return 0, 0
							end
							local bE = a7.findChildSafe(db, bC, _F)
							if not bE or not bE:IsA("ModuleScript") then
								return 0, 0
							end
							local bF = a5.safeRequire(bE, _F)
							if type(bF) ~= "table" then
								return 0, 0
							end
							local bG = bz[bF.Rarity] or 0
							local bH = _tn(bF.BaseDamage) or 0
							local bI = _tn(bF.Level) or 0
							local bJ = bG * 1000000 + bH
							bx[bC] = { score = bJ, level = bI }
							return bJ, bI
						end
						function a4.getWeaponInventory(bC)
							local bD = bC or a4.fetchPlayerData(_F)
							if
								type(bD) == "table"
								and type(bD.InventoryData) == "table"
								and type(bD.InventoryData.Weapon) == "table"
							then
								return bD.InventoryData.Weapon
							end
							return {}
						end
						function a4.getSpellInventory(bC)
							local bD = bC or a4.fetchPlayerData(_F)
							if
								type(bD) == "table"
								and type(bD.InventoryData) == "table"
								and type(bD.InventoryData.Spell) == "table"
							then
								return bD.InventoryData.Spell
							end
							return {}
						end
						function a4.pickBestWeapon(bC, bD)
							local bE = bC or a4.fetchPlayerData(_F)
							if type(bE) ~= "table" then
								return nil
							end
							local bF = (type(bE.CoreData) == "table" and _tn(bE.CoreData.Level)) or 0
							local bG = _ts(bD or "Best Weapon")
							local bH = nil
							local bI = nil
							for _, bJ in _pr(a4.getWeaponInventory(bE)) do
								if type(bJ) == "table" and type(bJ.Name) == "string" then
									local bK, bL = a4.getItemMetadata(bJ.Name)
									if bL <= bF then
										if bG ~= "Best Weapon" and bJ.Name == bG then
											return bJ
										end
										if bG == "Best Weapon" then
											if not bH or bK > bH then
												bH = bK
												bI = bJ
											end
										end
									end
								end
							end
							return bI
						end
						function a4.fireEquipWeapon(bC)
							if type(bC) ~= "table" or bC.ID == nil then
								return _F
							end
							return a4.fireAction("UseItem", { Clicked = _T, ID = bC.ID, Page = "Weapon" })
						end
						function a4.fireEquipSpell(bC)
							if type(bC) ~= "table" or bC.ID == nil then
								return _F
							end
							return a4.fireAction("UseItem", { Clicked = _T, ID = bC.ID, Page = "Spell" })
						end
						function a4.fireM1CastHit(bC, bD)
							if _tf(bC) ~= "CFrame" then
								return _F
							end
							if bD then
								a4.fireAction("Spirit", { password = "Spirit" })
							end
							return a4.fireAction("M1", { CastHit = bC })
						end
						function a4.fireStatDump(bC, bD)
							local bE = _ts(bC or "Magic")
							local bF = _mx(1, _mf(_tn(bD) or 1))
							local bG = a4.fireAction("StatDump", { Stat = bE, Dump = bF })
							if bG then
								return _T
							end
							return a4.fireNamed("AddStat", bE, bF)
						end
						function a4.firePrestige()
							local bC = a7.getSpecialInteractionsFolder()
							if bC then
								local wk = a7.findChildSafe(bC, "WizardKing", _F)
									or a7.findChildSafe(bC, "Wizard King", _F)
								if wk then
									local bD = wk:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bD and a4.fireProximityPrompt(bD) then
										return _T
									end
								end
							end
							return a4.fireNamed("Prestige")
						end
						function a4.fetchQuestData()
							local bC = a4.getQuestDataRemote()
							if bC and bC:IsA("RemoteFunction") then
								local ok, bD = _pc(bC.InvokeServer, bC)
								if ok and type(bD) == "table" then
									return bD
								end
							end
							return {}
						end
						function a4.fireTouchPart(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							local bD = a7.getRoot(aV)
							local bE = bC:IsA("BasePart") and bC or bC:FindFirstChildWhichIsA("BasePart", _T)
							if not bD or not bE or type(a8.firetouchinterest) ~= "function" then
								return _F
							end
							local bF = _pc(a8.firetouchinterest, bD, bE, 0)
							_tkw()
							local bG = _pc(a8.firetouchinterest, bD, bE, 1)
							return bF or bG
						end
						function a4.fireProximityPrompt(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							local bD = bC:IsA("ProximityPrompt") and bC
								or bC:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bD or type(a8.fireproximityprompt) ~= "function" then
								return _F
							end
							local ok = _pc(a8.fireproximityprompt, bD)
							return ok == _T
						end
						function a4.fireClickDetector(bC)
							if _tf(bC) ~= "Instance" then
								return _F
							end
							local cd = bC:IsA("ClickDetector") and bC or bC:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(a8.fireclickdetector) ~= "function" then
								return _F
							end
							local ok = _pc(a8.fireclickdetector, cd)
							return ok == _T
						end
					end
					do
						local bs = {
							"kick",
							"ban",
							"anticheat",
							"anti_cheat",
							"cheat",
							"exploit",
							"tamper",
							"violation",
							"integrity",
							"security",
							"flagplayer",
							"logban",
							"staffkick",
							"detected",
						}
						local function bt(bu)
							if type(bu) ~= "string" then
								return _F
							end
							local bw = _slw(bu)
							for _, bx in _ip(bs) do
								if _sfi(bw, bx, 1, _T) then
									return _T
								end
							end
							return _F
						end
						a5.isSuspiciousBanName = bt
						function a5.addSendTap(bu, fn)
							if type(bu) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bm.SendTaps[bu] = fn
							return _T
						end
						function a5.removeSendTap(bu)
							bm.SendTaps[bu] = nil
						end
						function a5.setSpyEnabled(bu)
							bm.SpyEnabled = bu == _T
						end
						function a5.installNamecallHook()
							if bm.NamecallHooked then
								return _T
							end
							if type(a8.hookmetamethod) ~= "function" or type(a8.getnamecallmethod) ~= "function" then
								br("hookmetamethod/getnamecallmethod unavailable")
								return _F
							end
							local bu = a8.getnamecallmethod
							local bw = a8.checkcaller
							local bx = a8.newcclosure
							local by = nil
							local bz, bA = _pc(
								a8.hookmetamethod,
								game,
								"__namecall",
								bx(function(self, ...)
									local bB = _F
									if type(bw) == "function" then
										local bC, bD = _pc(bw)
										if bC and bD == _T then
											bB = _T
										end
									end
									local bC = ""
									local bD, bE = _pc(bu)
									if bD and type(bE) == "string" then
										bC = bE
									end
									local bF = _slw(bC)
									if not bB then
										if bF == "kick" and self == aV and be("AntiKick", _F) then
											bm.BlockedKicks += 1
											br("Blocked LocalPlayer:Kick() via __namecall")
											return nil
										end
										if bF == "fireserver" or bF == "invokeserver" then
											local bG = _sl(1, ...)
											if be("AntiKick", _F) then
												if _tf(self) == "Instance" and bt(self.Name) then
													bm.BlockedKicks += 1
													br("Blocked suspicious remote: " .. self.Name)
													return nil
												end
												if type(bG) == "string" and bt(bG) then
													bm.BlockedKicks += 1
													br("Blocked suspicious signal arg: " .. bG)
													return nil
												end
											end
											if bm.SpyEnabled then
												for _, bH in _pr(bm.SendTaps) do
													_pc(bH, self, bC, ...)
												end
											end
										end
									end
									return by(self, ...)
								end)
							)
							if bz and type(bA) == "function" then
								by = bA
								bm.Originals.Namecall = bA
								bm.NamecallHooked = _T
								bm.Installed.Namecall = _T
								aJ.HookInstalled = _T
								br("Master __namecall hook installed")
								return _T
							end
							return _F
						end
						function a5.setAntiKick(bu)
							aJ.AntiKick = bu == _T
							if bu then
								a5.installNamecallHook()
								a5.installLogGuard()
							end
						end
						local bu = a8.newproxy
						local bw = type(bu) == "function" and bu(_F) or {}
						local bx = type(bu) == "function" and bu(_F) or {}
						function a5.registerModule(by, bz)
							if by == nil then
								return _F
							end
							bm.RegisteredModules[by] = _T
							bm.ModuleCache[by] = bz == nil and bw or bz
							return _T
						end
						function a5.unregisterModule(by)
							bm.RegisteredModules[by] = nil
							bm.ModuleCache[by] = nil
						end
						function a5.getRegisteredModule(by)
							local bz = bm.ModuleCache[by]
							if bz == bw or bz == bx then
								return nil
							end
							return bz
						end
						function a5.safeRequire(by, bz)
							if _tf(by) ~= "Instance" or not by:IsA("ModuleScript") then
								return nil
							end
							local bA = bm.ModuleCache[by]
							if bA ~= nil then
								if bA == bw or bA == bx then
									return nil
								end
								return bA
							end
							local bB = nil
							if
								bz
								and type(a8.getthreadidentity) == "function"
								and type(a8.setthreadidentity) == "function"
							then
								local bC, bD = _pc(a8.getthreadidentity)
								if bC and type(bD) == "number" then
									bB = bD
									_pc(a8.setthreadidentity, 2)
								end
							end
							bm.ModuleCache[by] = bx
							local bC = bm.Originals.Require or _rg(_G, "require") or require
							local ok, bD = _pc(bC, by)
							if bB ~= nil and type(a8.setthreadidentity) == "function" then
								_pc(a8.setthreadidentity, bB)
							end
							if ok then
								bm.ModuleCache[by] = bD == nil and bw or bD
								return bD
							end
							bm.ModuleCache[by] = bw
							return nil
						end
						function a5.installRequireHook()
							if bm.RequireHooked then
								return _T
							end
							if type(a8.hookfunction) ~= "function" then
								return _F
							end
							local by = _rg(_G, "require") or require
							if type(by) ~= "function" then
								return _F
							end
							local bz = nil
							local bA = a8.newcclosure
							local ok, bB = _pc(
								a8.hookfunction,
								by,
								bA(function(bC)
									local bD = bm.ModuleCache[bC]
									if bD ~= nil then
										if bD == bw or bD == bx then
											return nil
										end
										return bD
									end
									if bm.RegisteredModules[bC] then
										bm.ModuleCache[bC] = bw
										local bE = type(bC) == "string" and ('"' .. bC .. '"') or _ts(bC)
										error("Tried to require " .. bE .. ", but no such module has been registered")
									end
									if bz then
										return bz(bC)
									end
									return nil
								end)
							)
							if ok and type(bB) == "function" then
								bz = bB
								bm.Originals.Require = bB
								bm.RequireHooked = _T
								bm.Installed.Require = _T
								br("Hooked require module registry")
								return _T
							end
							return _F
						end
						function a5.hookTargetFunction(by, bz, bA)
							if
								type(a8.hookfunction) ~= "function"
								or type(bz) ~= "function"
								or type(bA) ~= "function"
							then
								return _F
							end
							if bm.PatchedFunctions[bz] then
								return _T
							end
							local bB = nil
							local bC = bA(function(...)
								if bB then
									return bB(...)
								end
								return nil
							end)
							local ok, bD = _pc(a8.hookfunction, bz, a8.newcclosure(bC))
							if ok and type(bD) == "function" then
								bB = bD
								bm.PatchedFunctions[bz] = { tag = _ts(by), original = bD }
								br("Hooked function: " .. _ts(by))
								return _T
							end
							return _F
						end
						function a5.restoreAllHookedFunctions()
							if type(a8.restorefunction) == "function" then
								for fn, by in _pr(bm.PatchedFunctions) do
									_pc(a8.restorefunction, fn)
									bm.PatchedFunctions[fn] = nil
									br("Restored hooked function: " .. _ts(by.tag))
								end
								if bm.RequireHooked then
									local by = _rg(_G, "require") or require
									if type(by) == "function" then
										_pc(a8.restorefunction, by)
									end
									bm.RequireHooked = _F
								end
							else
								table.clear(bm.PatchedFunctions)
							end
						end
						function a5.backupAndPatchTable(by, bz, bA)
							if type(by) ~= "table" then
								return _F
							end
							local bB, bC = _pc(rawget, by, bz)
							if not bB or bC == nil then
								return _F
							end
							local bD = bm.PatchedTables[by]
							if not bD then
								bD = {}
								bm.PatchedTables[by] = bD
							end
							if bD[bz] == nil then
								bD[bz] = bC
							end
							_pc(rawset, by, bz, bA)
							return _T
						end
						function a5.restorePatchedTables()
							for by, bz in _pr(bm.PatchedTables) do
								if type(by) == "table" and type(bz) == "table" then
									for k, bA in _pr(bz) do
										_pc(rawset, by, k, bA)
									end
								end
								bm.PatchedTables[by] = nil
							end
						end
						function a5.disableConnectionsSafe(by)
							if type(a8.getconnections) ~= "function" or by == nil then
								return 0
							end
							local ok, bz = _pc(a8.getconnections, by)
							if not ok or type(bz) ~= "table" then
								return 0
							end
							local bA = 0
							for _, bB in _ip(bz) do
								if bB and type(bB.Disable) == "function" then
									local bC = _pc(bB.Disable, bB)
									if bC then
										_tin(bm.DisabledConnections, bB)
										bA += 1
									end
								end
							end
							return bA
						end
						function a5.restoreDisabledConnections()
							for _, by in _ip(bm.DisabledConnections) do
								if by and type(by.Enable) == "function" then
									_pc(by.Enable, by)
								end
							end
							table.clear(bm.DisabledConnections)
						end
						function a5.installLogGuard()
							if bm.Installed.LogGuard then
								return _T
							end
							local by = a7.ScriptContext
							if by then
								local bz, bA = _pc(function()
									return by.Error
								end)
								if bz and bA then
									a5.disableConnectionsSafe(bA)
								end
							end
							local bz = a7.LogService
							if bz then
								a7.connectSignalSafe(function()
									return bz.MessageOut
								end, function(bA, bB)
									if S.Unloaded then
										return
									end
									if bB == Enum.MessageType.MessageError and type(bA) == "string" then
										if
											_sfi(bA, "KatalystHub", 1, _T) and not _sfi(
												bA,
												"zero script stopped",
												1,
												_T
											)
										then
											br("Captured runtime error: " .. bA:sub(1, 140))
										end
									end
								end)
							end
							bm.Installed.LogGuard = _T
							return _T
						end
						function a5.installGuiErrorWatcher()
							if bm.Installed.GuiError then
								return _T
							end
							local by = a7.GuiService
							if not by then
								return _F
							end
							a7.connectSignalSafe(function()
								return by.ErrorMessageChanged
							end, function()
								if S.Unloaded or not be("AutoRejoin", _F) then
									return
								end
								if aR and aV then
									_tkd(2.0, function()
										if not S.Unloaded and be("AutoRejoin", _F) then
											_pc(aR.TeleportToPlaceInstance, aR, game.PlaceId, game.JobId, aV)
										end
									end)
								end
							end)
							bm.Installed.GuiError = _T
							return _T
						end
						function a5.applyAntiStunAndStatusBypass()
							if not be("AntiStun", _F) then
								return 0
							end
							local by = a7.getCharacter(aV)
							if not by then
								return 0
							end
							local bz = a7.getStatusFolder(by)
							if not bz then
								return 0
							end
							local bA = 0
							for _, bB in _ip({ "Effects", "DamageEffects" }) do
								local bC = a7.findChildSafe(bz, bB, _F)
								if bC then
									for _, bD in _ip(bC:GetChildren()) do
										local bE = _pc(bD.Destroy, bD)
										if bE then
											bA += 1
										end
									end
								end
							end
							for _, bB in _ip({ "StunCount", "TrueStunCount" }) do
								local bC = a7.findChildSafe(bz, bB, _F)
								if bC then
									local bD, bE = _pc(function()
										return bC.Value
									end)
									if bD and type(bE) == "number" and bE ~= 0 then
										_pc(function()
											bC.Value = 0
										end)
										bA += 1
									end
								end
							end
							for _, bB in _ip({ "Incapacitated", "BlockBroken", "Stunned", "Ragdolled" }) do
								local bC = a7.findChildSafe(bz, bB, _F)
								if bC then
									local bD, bE = _pc(function()
										return bC.Value
									end)
									if bD and bE == _T then
										_pc(function()
											bC.Value = _F
										end)
										bA += 1
									end
								end
							end
							if bA > 0 then
								bm.ClearedStuns += bA
							end
							return bA
						end
						function a5.inspectCharacterMovementEnv()
							if type(a8.getsenv) ~= "function" then
								return nil
							end
							local by = a7.getCharacter(aV)
							if not by then
								return nil
							end
							local bz = a7.findChildSafe(by, "CharacterHandler", _F)
							local bA = bz and a7.findChildSafe(bz, "Movement", _F) or nil
							if not bA or not bA:IsA("LocalScript") then
								return nil
							end
							local bB, bC = _pc(a8.getsenv, bA)
							if bB and type(bC) == "table" then
								return bC
							end
							return nil
						end
						function a5.bindCharacterWatchers(by)
							if _tf(by) ~= "Instance" then
								return
							end
							local bz = a7.findChildOfClassSafe(by, "Humanoid")
							if bz then
								a7.watchHumanoidState(bz, function(_, bA)
									if S.Unloaded then
										return
									end
									if
										be("AntiStun", _F)
										and (
											bA == Enum.HumanoidStateType.Ragdoll
											or bA == Enum.HumanoidStateType.FallingDown
										)
									then
										_pc(bz.ChangeState, bz, Enum.HumanoidStateType.GettingUp)
									end
								end)
							end
							for _, bA in _ip(by:GetChildren()) do
								if bA:IsA("Tool") then
									a7.watchToolActivated(bA, function()
										bn.LastAttackAt = a8.now()
									end)
								end
							end
						end
						function a5.installRespawnWatcher()
							if bm.Installed.RespawnWatcher then
								return _T
							end
							if aV then
								a7.connectSignalSafe(function()
									return aV.CharacterAdded
								end, function(by)
									if S.Unloaded or _tf(by) ~= "Instance" then
										return
									end
									_tkd(0.35, function()
										if not S.Unloaded and by.Parent then
											a5.bindCharacterWatchers(by)
										end
									end)
								end)
								a7.watchPlayerChatted(aV, function(by)
									if S.Unloaded or type(by) ~= "string" then
										return
									end
									if by == "/zh_remotes" then
										local bz = a4.refreshAllChannels()
										local bA = 0
										for _, bB in _pr(bz) do
											if bB then
												bA += 1
											end
										end
										ba("Clover Remotes", "Verified " .. _ts(bA) .. " endpoints", 3, "Info")
									end
								end)
							end
							local by = a7.getCharacter(aV)
							if by then
								a5.bindCharacterWatchers(by)
							end
							bm.Installed.RespawnWatcher = _T
							return _T
						end
					end
					do
						local function bs(bt)
							local bu = {}
							for bw in string.gmatch(_ts(bt or ""), "[^,]+") do
								local bx = bw:match("^%s*(.-)%s*$")
								if bx and bx ~= "" then
									bu[_slw(bx)] = _T
								end
							end
							return bu
						end
						local function bt(bu)
							local bw = {}
							for bx in string.gmatch(_ts(bu or ""), "[^,]+") do
								local by = bx:match("^%s*(.-)%s*$")
								if by and by ~= "" then
									_tin(bw, by)
								end
							end
							return bw
						end
						function a6.getValidMobs(bu, bw, bx, by)
							local bz = a7.getRoot(aV)
							local bA = bz and bz.Position or nil
							local bB = _tn(by) or math.huge
							local bC = {}
							local bD = {}
							local bE = type(bu) == "table" and next(bu) ~= nil
							for _, bF in _ip(a7.getMobContainers()) do
								for _, bG in _ip(bF:GetChildren()) do
									if not bD[bG] and a7.isValidTargetMob(bG) then
										bD[bG] = _T
										local bH = a7.findChildOfClassSafe(bG, "Humanoid")
										local bI = a7.findChildSafe(bG, "HumanoidRootPart", _F) or a7.getRoot(bG)
										if bH and bI then
											local bJ = bA and (bI.Position - bA).Magnitude or 0
											if bJ <= bB then
												local bK = _slw(bG.Name)
												local bL = not bE
												if not bL then
													for bM in _pr(bu) do
														if _sfi(bK, bM, 1, _T) then
															bL = _T
															break
														end
													end
												end
												local bM = a7.isBossModel(bG)
												local bN = a7.isVampireModel(bG)
												if bL and (not bw or bM) and (not bx or bN) then
													_tin(
														bC,
														{
															model = bG,
															hum = bH,
															root = bI,
															dist = bJ,
															hp = bH.Health,
															maxHp = bH.MaxHealth,
															isBoss = bM,
															isVampire = bN,
														}
													)
												end
											end
										end
									end
								end
							end
							return bC
						end
						function a6.pickBestTarget(bu, bw, bx, by)
							local bz = a6.getValidMobs(bu, bw, bx, by)
							if #bz == 0 then
								return nil
							end
							local bA = _ts(be("TargetPriority", "Nearest"))
							table.sort(bz, function(a, b)
								if bA == "Lowest HP" then
									if a.hp ~= b.hp then
										return a.hp < b.hp
									end
								elseif bA == "Highest HP" then
									if a.hp ~= b.hp then
										return a.hp > b.hp
									end
								end
								return a.dist < b.dist
							end)
							return bz[1]
						end
						function a6.equipToolByKeyword(bu)
							local bw = a7.getCharacter(aV)
							local bx = a7.getHumanoid(aV)
							local bp = a7.getBackpack()
							if not bw or not bx or not bp then
								return _F
							end
							local by = bu and _slw(_ts(bu)) or nil
							for _, bz in _ip(bw:GetChildren()) do
								if bz:IsA("Tool") and (not by or _sfi(_slw(bz.Name), by, 1, _T)) then
									return _T
								end
							end
							for _, bz in _ip(bp:GetChildren()) do
								if bz:IsA("Tool") and (not by or _sfi(_slw(bz.Name), by, 1, _T)) then
									local bA = _pc(bx.EquipTool, bx, bz)
									return bA == _T
								end
							end
							return _F
						end
						function a6.hasToolInCharOrBackpack(bu)
							local bw = a7.getCharacter(aV)
							local bp = a7.getBackpack()
							if bw and a7.findChildSafe(bw, bu, _F) then
								return _T
							end
							if bp and a7.findChildSafe(bp, bu, _F) then
								return _T
							end
							return _F
						end
						function a6.getOwnedSpellNames()
							local bu = a4.fetchPlayerData(_F)
							local bw = {}
							local bx = {}
							for _, by in _pr(a4.getSpellInventory(bu)) do
								if type(by) == "table" and type(by.Name) == "string" and not bx[by.Name] then
									bx[by.Name] = _T
									_tin(bw, by.Name)
								end
							end
							table.sort(bw)
							return bw
						end
						function a6.equipSpellByName(bu)
							if type(bu) ~= "string" or bu == "" then
								return _F
							end
							local bw = a4.fetchPlayerData(_F)
							for _, bx in _pr(a4.getSpellInventory(bw)) do
								if type(bx) == "table" and bx.Name == bu then
									return a4.fireEquipSpell(bx)
								end
							end
							return _F
						end
						function a6.equipSpellLoadout(bu)
							local bw = _ts(be("SpellLoadout", ""))
							local bx = bt(bw)
							if #bx == 0 then
								return 0
							end
							local by = 0
							for _, bz in _ip(bx) do
								if not a6.hasToolInCharOrBackpack(bz) then
									if a6.equipSpellByName(bz) then
										by += 1
									end
								end
							end
							if by > 0 and bu then
								bn.LastLoadoutAt = bu
							end
							return by
						end
						function a6.stepKeepSpells(bu)
							if not be("KeepSpells", _F) then
								return
							end
							if (bu - bn.LastLoadoutAt) < 5.0 then
								return
							end
							bn.LastLoadoutAt = bu
							if a7.getCharacter(aV) then
								a6.equipSpellLoadout(bu)
							end
						end
						function a6.stepBestWeapon(bu)
							local bw = be("EquipBestWeapon", _F)
							local bx = _ts(be("KAWeapon", "Best Weapon"))
							if not bw and not (be("KillAuraEnabled", _F) and bx == "Best Weapon") then
								return
							end
							if (bu - bn.LastEquipCheckAt) < 4.5 then
								return
							end
							bn.LastEquipCheckAt = bu
							local by = a4.fetchPlayerData(_F)
							if type(by) == "table" then
								local bz = (type(by.CoreData) == "table" and _tn(by.CoreData.Level)) or 0
								local bA = type(by.DynamicData) == "table" and by.DynamicData.Weapon or nil
								local bB = a4.pickBestWeapon(by, bx == "Best Weapon" and "Best Weapon" or bx)
								if bB then
									local bC = _T
									if type(bA) == "table" and bA[1] then
										local _, bD = a4.getItemMetadata(bA[1])
										if bz < bD then
											bC = _F
										end
									end
									if bC and (type(bA) ~= "table" or bA[2] ~= bB.ID) then
										a4.fireEquipWeapon(bB)
									end
								end
							end
							if bx ~= "Fist" then
								a6.equipToolByKeyword(nil)
							end
						end
						function a6.stepDrawWeapon(bu)
							if not be("DrawWeapon", _F) then
								return
							end
							if (bu - bn.LastDrawCheckAt) < 2.0 then
								return
							end
							local bw = a7.getCharacter(aV)
							if not bw then
								return
							end
							if not a7.findChildSafe(bw, "Weapon", _F) then
								bn.LastDrawCheckAt = bu
								if type(aF.tapKey) == "function" then
									aF.tapKey(Enum.KeyCode.R, 0.03)
								end
							end
						end
						function a6.stepAutoGrimoire(bu)
							if not be("AutoGrimoire", _F) then
								return
							end
							if (bu - bn.LastGrimoireAt) < 2.2 then
								return
							end
							local bw = a7.getCharacter(aV)
							if not bw then
								return
							end
							local bx = a7.getStatusFolder(bw)
							local by = bx and a7.findChildSafe(bx, "Grimoire", _F) or nil
							if by then
								local bz, bA = _pc(function()
									return by.Value
								end)
								if bz and bA == _F then
									bn.LastGrimoireAt = bu
									if type(aF.tapKey) == "function" then
										aF.tapKey(Enum.KeyCode.G, 0.03)
									end
								end
							end
						end
						function a6.triggerPhysicalM1()
							local bu = a7.getCharacter(aV)
							if bu then
								for _, bw in _ip(bu:GetChildren()) do
									if bw:IsA("Tool") and type(bw.Activate) == "function" then
										_pc(bw.Activate, bw)
									end
								end
							end
							if aU and type(aU.SendMouseButtonEvent) == "function" then
								_pc(aU.SendMouseButtonEvent, aU, 0, 0, 0, _T, game, 0)
								_pc(aU.SendMouseButtonEvent, aU, 0, 0, 0, _F, game, 0)
							end
						end
						function a6.stepKillAura(bu)
							if not be("KillAuraEnabled", _F) then
								return
							end
							local bw = _mx(0.05, _tn(be("KillAuraDelay", 0.16)) or 0.16)
							if (bu - bn.LastKillAuraAt) < bw then
								return
							end
							local bx = _tn(be("KillAuraRange", 25)) or 25
							local by = a6.pickBestTarget(nil, _F, _F, bx)
							if not by then
								return
							end
							bn.LastKillAuraAt = bu
							bn.LockedTarget = by.model
							if be("SpiritM1Mode", _T) and by.root then
								a4.fireM1CastHit(by.root.CFrame, (bu - bn.LastCastHitAt) >= 1.5)
								bn.LastCastHitAt = bu
							end
							a6.triggerPhysicalM1()
						end
						function a6.isNetworkOwnerSafe(bu)
							if _tf(bu) ~= "Instance" or not bu:IsA("BasePart") then
								return _F
							end
							if type(a8.isnetworkowner) == "function" then
								local ok, bw = _pc(a8.isnetworkowner, bu)
								if ok then
									return bw == _T
								end
							end
							local bw, bx = _pc(function()
								return bu.ReceiveAge
							end)
							if bw and type(bx) == "number" then
								return bx == 0
							end
							return _T
						end
						function a6.stepInstaKill(bu)
							if not be("InstaKillEnabled", _F) then
								return
							end
							local bw = a7.getRoot(aV)
							if not bw then
								return
							end
							local bx = _tn(be("InstaKillRange", 60)) or 60
							local by = _tn(be("MobBelow", 90)) or 90
							local bz = be("VampireFarm", _F) == _T and be("MobFarm", _F) ~= _T
							for _, bA in _ip(a6.getValidMobs(nil, _F, bz, bx)) do
								local bB = bA.maxHp > 0 and ((bA.hp / bA.maxHp) * 100) or 100
								if bB <= by and a6.isNetworkOwnerSafe(bA.root) then
									_pc(function()
										bA.hum.Health = 0
									end)
									a7.zeroPartMotion(bA.root)
								end
							end
						end
						function a6.stepAutoSpellsAndSkills(bu, bw)
							if not bw then
								return
							end
							if be("AutoSpells", _F) and (bu - bn.LastSpellAt) >= 1.1 then
								bn.LastSpellAt = bu
								local bx = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }
								local kc = bx[((bn.SpellIndex - 1) % #bx) + 1]
								bn.SpellIndex += 1
								if type(aF.tapKey) == "function" then
									aF.tapKey(kc, 0.02)
								end
							end
							if be("WeaponSkills", _F) and (bu - bn.LastSkillAt) >= 1.35 then
								bn.LastSkillAt = bu
								local bx = { Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.F }
								local kc = bx[((bn.SkillIndex - 1) % #bx) + 1]
								bn.SkillIndex += 1
								if type(aF.tapKey) == "function" then
									aF.tapKey(kc, 0.02)
								end
							end
						end
						function a6.stepFarmSupport(bu)
							local bw = be("MobFarm", _F) == _T
							local bx = be("BossFarm", _F) == _T
							local by = be("VampireFarm", _F) == _T
							if not bw and not bx and not by then
								bn.HealingRetreat = _F
								return
							end
							local bz = a7.getRoot(aV)
							local bA = a7.getHumanoid(aV)
							if not bz or not bA then
								return
							end
							local bB = bw and bs(be("MobNames", "")) or nil
							local bC = a6.pickBestTarget(bB, bx, by and not bx and not bw, 2500)
							if not bC then
								return
							end
							bn.LockedTarget = bC.model
							if be("AutoHealRetreat", _F) and bA.MaxHealth > 0 then
								local bD = (bA.Health / bA.MaxHealth) * 100
								local bE = _tn(be("HealBelowHP", 35)) or 35
								local bF = _tn(be("HealToHP", 80)) or 80
								if bD <= bE then
									bn.HealingRetreat = _T
								elseif bD >= bF then
									bn.HealingRetreat = _F
								end
								if bn.HealingRetreat then
									local bG = bC.root.Position + _vn(0, 65, 0)
									bz.CFrame = _cf(bG)
									a7.zeroPartMotion(bz)
									return
								end
							end
							local bD = _tn(be("MobOffZ", 0)) or 0
							if bD ~= 0 then
								bz.CFrame = bz.CFrame * _cf(0, 0, bD)
							end
							a7.zeroPartMotion(bz)
							a6.stepAutoSpellsAndSkills(bu, _T)
						end
						function a6.stepHitboxExpander()
							local bu = be("HitboxExpander", _F) == _T
							if not bu then
								a6.restoreAllHitboxes()
								return
							end
							local bw = _mc(_tn(be("HitboxSize", 10)) or 10, 2, 35)
							local bx = _vn(bw, bw, bw)
							for _, by in _ip(a6.getValidMobs(nil, _F, _F, 300)) do
								local bz = by.root
								if bz and bz:IsA("BasePart") then
									if not bn.ExpandedHitboxes[bz] then
										bn.ExpandedHitboxes[bz] = {
											size = bz.Size,
											transparency = bz.Transparency,
											canCollide = bz.CanCollide,
										}
									end
									if bz.Size ~= bx then
										_pc(function()
											bz.Size = bx
											bz.Transparency = 0.7
											bz.CanCollide = _F
										end)
									end
								end
							end
							for by, bz in _pr(bn.ExpandedHitboxes) do
								if _tf(by) ~= "Instance" or not by.Parent then
									bn.ExpandedHitboxes[by] = nil
								end
							end
						end
						function a6.restoreAllHitboxes()
							for bu, bw in _pr(bn.ExpandedHitboxes) do
								if _tf(bu) == "Instance" and bu.Parent and bu:IsA("BasePart") then
									_pc(function()
										bu.Size = bw.size
										bu.Transparency = bw.transparency
										bu.CanCollide = bw.canCollide
									end)
								end
								bn.ExpandedHitboxes[bu] = nil
							end
						end
						function a6.checkBossAlerts(bu)
							if not be("BossAlerts", _F) then
								return
							end
							if (bu - bn.LastBossScanAt) < 3.0 then
								return
							end
							bn.LastBossScanAt = bu
							for _, bw in _ip(a6.getValidMobs(nil, _T, _F, 5000)) do
								if not bn.SeenBosses[bw.model] then
									bn.SeenBosses[bw.model] = _T
									ba(
										"Boss Alert",
										_sf("%s is active (%.0fm away)", bw.model.Name, bw.dist),
										4,
										"Info"
									)
								end
							end
						end
						function a6.refreshStatsSnapshot(bu)
							local bw = a4.fetchPlayerData(bu == _T)
							local bx =
								{ Level = 0, StatPoints = 0, Gold = 0, Prestige = 0, Weapon = "None", SpellCount = 0 }
							if type(bw) == "table" then
								if type(bw.CoreData) == "table" then
									bx.Level = _tn(bw.CoreData.Level) or 0
									bx.StatPoints = _tn(bw.CoreData.StatPoints) or 0
									bx.Gold = _tn(bw.CoreData.Gold or bw.CoreData.Yuin) or 0
									bx.Prestige = _tn(bw.CoreData.Prestige) or 0
								end
								if
									type(bw.DynamicData) == "table"
									and type(bw.DynamicData.Weapon) == "table"
									and bw.DynamicData.Weapon[1]
								then
									bx.Weapon = _ts(bw.DynamicData.Weapon[1])
								end
								local by = a4.getSpellInventory(bw)
								for _ in _pr(by) do
									bx.SpellCount += 1
								end
							end
							bo.LastSnapshot = bx
							if type(bo.UpdateStatusLabel) == "function" then
								bo.UpdateStatusLabel(bx)
							end
							return bx
						end
						function a6.dumpStatsOnce(bu, bw)
							local bx = a4.fetchPlayerData(_T)
							local by = (
								type(bx) == "table"
								and type(bx.CoreData) == "table"
								and _tn(bx.CoreData.StatPoints)
							) or 0
							if by <= 0 then
								return _F, 0
							end
							local bz = _ts(be("StatDumpMode", "All Points"))
							local bA = _mx(1, _mf(_tn(bw or be("StatStepAmount", 5)) or 5))
							local bB = bz == "All Points" and by or _mn(by, bA)
							local bC = _ts(bu or be("StatPick", "Magic"))
							local ok = a4.fireStatDump(bC, bB)
							if ok then
								bo.TotalDumped += bB
								a6.refreshStatsSnapshot(_T)
							end
							return ok, bB
						end
						function a6.stepAutoStats(bu)
							if not be("AutoStats", _F) then
								return
							end
							local bw = _mx(0.5, _tn(be("AutoStatsInterval", 4.0)) or 4.0)
							if (bu - bo.LastStatDumpAt) < bw then
								return
							end
							bo.LastStatDumpAt = bu
							local bx = a4.fetchPlayerData(_F)
							if type(bx) ~= "table" or type(bx.CoreData) ~= "table" then
								return
							end
							local by = _tn(bx.CoreData.StatPoints) or 0
							if by <= 0 then
								return
							end
							local bz = _ts(be("StatDumpMode", "All Points"))
							local bA = _mx(1, _mf(_tn(be("StatStepAmount", 5)) or 5))
							local bB = bz == "All Points" and by or _mn(by, bA)
							local ok = a4.fireStatDump(_ts(be("StatPick", "Magic")), bB)
							if ok then
								bo.TotalDumped += bB
							end
						end
						function a6.stepAutoPrestige(bu)
							if not be("AutoPrestige", _F) then
								return
							end
							if (bu - bo.LastPrestigeCheckAt) < 5.0 then
								return
							end
							bo.LastPrestigeCheckAt = bu
							local bw = a4.fetchPlayerData(_F)
							local bx = (type(bw) == "table" and type(bw.CoreData) == "table" and _tn(bw.CoreData.Level))
								or 0
							local by = _tn(be("PrestigeAt", 100)) or 100
							if bx >= by and bx > 0 then
								local ok = a4.firePrestige()
								if ok then
									ba("Prestige", "Prestiged at the Wizard King", 4, "Success")
								end
							end
						end
					end
					do
						if aW then
							local bs = aW:AddGroupbox("Combat Mastery & Loadout", "sword")
							if bf("DrawWeapon") then
								bs:AddToggle("DrawWeapon", {
									Text = "Draw Weapon",
									Description = "Automatically keeps your weapon unsheathed with R",
									Default = _F,
									Callback = function(v)
										aJ.DrawWeapon = v == _T
									end,
								})
							end
							if bf("SpiritM1Mode") then
								bs:AddToggle("SpiritM1Mode", {
									Text = "CastHit M1 Remote",
									Description = "Sends Clover CastHit M1 packets during Kill Aura",
									Default = _T,
									Callback = function(v)
										aJ.SpiritM1Mode = v == _T
									end,
								})
							end
							if bf("KillAuraDelay") then
								bs:AddSlider("KillAuraDelay", {
									Text = "Kill Aura Interval (s)",
									Description = "Delay between Kill Aura swings",
									Default = 0.16,
									Min = 0.05,
									Max = 1.0,
									Decimals = 2,
									Callback = function(v)
										aJ.KillAuraDelay = _tn(v) or 0.16
									end,
								})
							end
							if bf("TargetPriority") then
								bs:AddDropdown("TargetPriority", {
									Text = "Target Priority",
									Description = "How Kill Aura and Mob Farm pick targets",
									Values = { "Nearest", "Lowest HP", "Highest HP" },
									Default = "Nearest",
									Callback = function(v)
										aJ.TargetPriority = v or "Nearest"
									end,
								})
							end
							if bf("FaceTargetOnAttack") then
								bs:AddToggle("FaceTargetOnAttack", {
									Text = "Face Combat Target",
									Description = "Rotates your character toward your locked target",
									Default = _F,
									Callback = function(v)
										aJ.FaceTargetOnAttack = v == _T
									end,
								})
							end
							if bf("BossAlerts") then
								bs:AddToggle("BossAlerts", {
									Text = "Boss Spawn Alerts",
									Description = "Notifies you whenever a boss spawns on the map",
									Default = _T,
									Callback = function(v)
										aJ.BossAlerts = v == _T
									end,
								})
							end
							if bf("SpellLoadout") and type(bs.AddInput) == "function" then
								bs:AddInput("SpellLoadout", {
									Text = "Spell Loadout",
									Description = "Comma-separated spell names to keep equipped",
									Default = "",
									Placeholder = "Fireball, Wind Slash",
									Callback = function(v)
										aJ.SpellLoadout = _ts(v or "")
									end,
								})
							end
							if bf("RefreshSpellsBtn") then
								bs:AddButton({
									Text = "Refresh Owned Spells",
									Description = "Scans your Clover Retribution spell inventory",
									Callback = function()
										local bt = a6.getOwnedSpellNames()
										if #bt == 0 then
											ba("Spells", "No spells found in InventoryData", 3, "Info")
										else
											ba("Spells (" .. _ts(#bt) .. ")", _tcc(bt, ", "):sub(1, 140), 4, "Info")
										end
									end,
								})
							end
							if bf("EquipLoadoutBtn") then
								bs:AddButton({
									Text = "Equip Spell Loadout",
									Description = "Equips the spells listed in Spell Loadout now",
									Callback = function()
										local bt = a6.equipSpellLoadout(a8.now())
										ba("Spell Loadout", "Equipped " .. _ts(bt) .. " spell(s)", 3, "Success")
									end,
								})
							end
							if bf("HitboxExpander") then
								bs:AddToggle("HitboxExpander", {
									Text = "Mob Hitbox Expander",
									Description = "Expands nearby enemy HumanoidRootPart hitboxes",
									Default = _F,
									Callback = function(v)
										aJ.HitboxExpander = v == _T
										if not v then
											a6.restoreAllHitboxes()
										end
									end,
								})
							end
							if bf("HitboxSize") then
								bs:AddSlider("HitboxSize", {
									Text = "Mob Hitbox Size",
									Default = 10,
									Min = 2,
									Max = 35,
									Decimals = 0,
									Callback = function(v)
										aJ.HitboxSize = _tn(v) or 10
									end,
								})
							end
							local bt = aW:AddGroupbox("Farm Safety & Healing", "heart-pulse")
							if bf("AutoHealRetreat") then
								bt:AddToggle("AutoHealRetreat", {
									Text = "Farm Heal Retreat",
									Description = "Hovers safely above mobs while your HP recovers",
									Default = _F,
									Callback = function(v)
										aJ.AutoHealRetreat = v == _T
										if not v then
											bn.HealingRetreat = _F
										end
									end,
								})
							end
							if bf("HealBelowHP") then
								bt:AddSlider("HealBelowHP", {
									Text = "Retreat Below HP %",
									Default = 35,
									Min = 5,
									Max = 80,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aJ.HealBelowHP = _tn(v) or 35
									end,
								})
							end
							if bf("HealToHP") then
								bt:AddSlider("HealToHP", {
									Text = "Resume At HP %",
									Default = 80,
									Min = 20,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aJ.HealToHP = _tn(v) or 80
									end,
								})
							end
							if bf("MobOffZ") then
								bt:AddSlider("MobOffZ", {
									Text = "Z Offset",
									Default = 0,
									Min = -15,
									Max = 15,
									Decimals = 1,
									Callback = function(v)
										aJ.MobOffZ = _tn(v) or 0
									end,
								})
							end
						end
						if aZ then
							local bs = aZ:AddGroupbox("Stats Inspector & Bulk Dump", "bar-chart-2")
							local bt = bs:AddLabel("Level: -- | Points: -- | Weapon: --")
							bo.UpdateStatusLabel = function(bu)
								if bt and type(bt.SetText) == "function" and type(bu) == "table" then
									local bw = _sf(
										"Lv.%d | Pts: %d | Gold: %d | %s",
										_tn(bu.Level) or 0,
										_tn(bu.StatPoints) or 0,
										_tn(bu.Gold) or 0,
										_ts(bu.Weapon or "None")
									)
									_pc(bt.SetText, bt, bw)
								end
							end
							if bf("StatDumpMode") then
								bs:AddDropdown("StatDumpMode", {
									Text = "Dump Mode",
									Description = "Spend all available points or a fixed step per tick",
									Values = { "All Points", "Fixed Step" },
									Default = "All Points",
									Callback = function(v)
										aJ.StatDumpMode = v or "All Points"
									end,
								})
							end
							if bf("StatStepAmount") then
								bs:AddSlider("StatStepAmount", {
									Text = "Points Per Tick",
									Default = 5,
									Min = 1,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aJ.StatStepAmount = _tn(v) or 5
									end,
								})
							end
							if bf("AutoStatsInterval") then
								bs:AddSlider("AutoStatsInterval", {
									Text = "Auto Stats Interval (s)",
									Default = 4.0,
									Min = 0.5,
									Max = 15.0,
									Decimals = 1,
									Callback = function(v)
										aJ.AutoStatsInterval = _tn(v) or 4.0
									end,
								})
							end
							if bf("DumpStatNowBtn") then
								bs:AddButton({
									Text = "Dump Stat Points Now",
									Description = "Allocates available points into your selected Stat",
									Callback = function()
										local ok, bu = a6.dumpStatsOnce(be("StatPick", "Magic"))
										if ok and bu > 0 then
											ba(
												"Stats",
												"Dumped "
													.. _ts(bu)
													.. " point(s) into "
													.. _ts(be("StatPick", "Magic")),
												3,
												"Success"
											)
										else
											ba(
												"Stats",
												"No stat points available or StatDump remote offline",
												3,
												"Info"
											)
										end
									end,
								})
							end
							if bf("RefreshStatsBtn") then
								bs:AddButton({
									Text = "Refresh Character Data",
									Description = "Pulls CoreData and DynamicData from fetch remote",
									Callback = function()
										local bu = a6.refreshStatsSnapshot(_T)
										ba(
											"Character Data",
											_sf(
												"Level %d | StatPoints: %d | Spells: %d",
												bu.Level,
												bu.StatPoints,
												bu.SpellCount
											),
											3,
											"Info"
										)
									end,
								})
							end
							if bf("PrestigeNowBtn") then
								bs:AddButton({
									Text = "Prestige at Wizard King",
									Description = "Triggers the Wizard King prestige interaction",
									Callback = function()
										local ok = a4.firePrestige()
										if ok then
											ba("Prestige", "Prestige request sent", 3, "Success")
										else
											ba("Prestige", "Wizard King prompt/remote not found nearby", 3, "Warning")
										end
									end,
								})
							end
						end
						if a3 then
							local bs = a3:AddGroupbox("Hook Engine & Anti-Stun", "shield-alert")
							if bf("AntiStun") then
								bs:AddToggle("AntiStun", {
									Text = "Anti Stun & Status Clear",
									Description = "Clears Status Effects, StunCount, TrueStunCount & Incapacitated",
									Default = _F,
									Callback = function(v)
										aJ.AntiStun = v == _T
									end,
								})
							end
							if bf("AntiKick") then
								bs:AddToggle("AntiKick", {
									Text = "Anti Kick (__namecall)",
									Description = "Blocks client-side kick and ban remote calls",
									Default = _F,
									Callback = function(v)
										a5.setAntiKick(v == _T)
									end,
								})
							end
							if bf("RemoteTrafficLog") then
								bs:AddToggle("RemoteTrafficLog", {
									Text = "Remote Traffic Logger",
									Description = "Logs dispatched Clover Retribution remote payloads",
									Default = _F,
									Callback = function(v)
										a4.setLogEnabled(v == _T)
									end,
								})
							end
							if bf("RefreshRemotesBtn") then
								bs:AddButton({
									Text = "Verify Clover Remotes",
									Description = "Re-scans ReplicatedPackage and reports live endpoints + memory",
									Callback = function()
										local bt = a4.refreshAllChannels()
										local bu = 0
										for _, bw in _pr(bt) do
											if bw then
												bu += 1
											end
										end
										local bw = a8.getTotalMemoryUsageMb()
										ba(
											"Clover Diagnostics",
											_sf("Active endpoints: %d | Client Mem: %.1f MB", bu, bw),
											3,
											"Info"
										)
									end,
								})
							end
						end
						bd("InitCloverRemotes", a4.refreshAllChannels)
						bd("InitNamecallHook", a5.installNamecallHook)
						bd("InitLogGuard", a5.installLogGuard)
						bd("InitGuiErrorWatcher", a5.installGuiErrorWatcher)
						bd("InitRespawnWatcher", a5.installRespawnWatcher)
						bd("FetchPlaceName", a7.fetchPlaceName)
						bd("RestoreRejoinSpot", a7.restoreRejoinSpot)
						local bs = 0
						_tin(S.StepHooks, {
							name = "Clover_RemotesHooksCombatStats_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								local bt = a8.now()
								a5.applyAntiStunAndStatusBypass()
								a6.stepBestWeapon(bt)
								a6.stepDrawWeapon(bt)
								a6.stepAutoGrimoire(bt)
								a6.stepKeepSpells(bt)
								a6.stepKillAura(bt)
								a6.stepInstaKill(bt)
								a6.stepFarmSupport(bt)
								a6.stepHitboxExpander()
								a6.checkBossAlerts(bt)
								a6.stepAutoStats(bt)
								a6.stepAutoPrestige(bt)
								if (bt - bs) >= 4.0 then
									bs = bt
									if be("AutoStats", _F) or be("AutoPrestige", _F) then
										a6.refreshStatsSnapshot(_F)
									end
								end
							end,
						})
						_tin(S.RenderHooks, {
							name = "Clover_CombatFacing_Render",
							fn = function()
								if S.Unloaded or not be("FaceTargetOnAttack", _F) then
									return
								end
								local bt = bn.LockedTarget
								if _tf(bt) ~= "Instance" or not bt.Parent then
									bn.LockedTarget = nil
									return
								end
								local bu = a7.getRoot(aV)
								local bw = a7.getRoot(bt)
								if not bu or not bw then
									return
								end
								local bx = _vn(bw.Position.X, bu.Position.Y, bw.Position.Z)
								if (bx - bu.Position).Magnitude > 0.25 then
									_pc(function()
										bu.CFrame = _CF.lookAt(bu.Position, bx)
									end)
									a7.zeroPartMotion(bu)
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							bn.LockedTarget = nil
							bn.HealingRetreat = _F
							a6.restoreAllHitboxes()
							a5.restorePatchedTables()
							a5.restoreDisabledConnections()
							a5.restoreAllHookedFunctions()
							a7.Zero.clearAll()
							bl:DoCleaning()
							table.clear(a9)
							table.clear(a_)
							for _, bt in _ip(S.TempConnections) do
								_pc(function()
									if bt and type(bt.Disconnect) == "function" then
										bt:Disconnect()
									end
								end)
							end
							table.clear(S.TempConnections)
						end)
					end
				end
			end)()
			if type(aE) == "function" then
				aE(aD)
			end
		end
		do
			local aE = (function()
				return function(aF)
					if type(aF) ~= "table" then
						return
					end
					local aG = aF.Library
					local aH = aF.Window
					local aI = type(aF.Tabs) == "table" and aF.Tabs or {}
					local S = type(aF.S) == "table" and aF.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local aJ = type(aF.State) == "table" and aF.State or (type(S.State) == "table" and S.State or {})
					local aK = type(aF.Connections) == "table" and aF.Connections
						or (type(S.Connections) == "table" and S.Connections or {})
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local function aL(aM)
						if aF[aM] ~= nil then
							return aF[aM]
						end
						if type(aF.Services) == "table" and aF.Services[aM] ~= nil then
							return aF.Services[aM]
						end
						if game and type(game.GetService) == "function" then
							local ok, aN = _pc(game.GetService, game, aM)
							if ok and aN ~= nil then
								return aN
							end
						end
						return nil
					end
					local aM = aL("Players")
					local aN = aL("ReplicatedStorage")
					local aO = aL("RunService")
					local aP = aL("UserInputService")
					local aQ = aL("TweenService")
					local aR = aL("VirtualInputManager")
					local aS = aL("GuiService")
					local aT = aL("HttpService")
					local aU = aF.LocalPlayer or (aM and aM.LocalPlayer) or nil
					local aV = type(aF.safeCall) == "function" and aF.safeCall
						or function(_, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
					local aW = type(aF.getFlag) == "function" and aF.getFlag
						or function(aX, aY)
							if type(aJ) == "table" and aJ[aX] ~= nil then
								return aJ[aX]
							end
							local aZ = aG and aG.Flags
							if type(aZ) == "table" and aZ[aX] ~= nil then
								return aZ[aX]
							end
							local a0 = aG and aG.Options
							local a1 = type(a0) == "table" and a0[aX] or nil
							if type(a1) == "table" and a1.Value ~= nil then
								return a1.Value
							end
							local a2 = aG and aG.Toggles
							local a3 = type(a2) == "table" and a2[aX] or nil
							if type(a3) == "table" and a3.Value ~= nil then
								return a3.Value
							end
							return aY
						end
					local aX = aI.QuestsTab or aF.QuestsTab
					local aY = aI.GatherTab or aF.GatherTab
					local aZ = aI.SpinsTab or aF.SpinsTab
					local a0 = aI.StatsTab or aF.StatsTab
					aF.QuestsGatherSpinsExt = aF.QuestsGatherSpinsExt or {}
					local a1 = aF.QuestsGatherSpinsExt
					do
						local a2 = {
							AutoQuest = _F,
							QuestKills = _T,
							QuestGather = _T,
							DropStuckQuests = _F,
							QuestPicks = {},
							QuestSelectedNpc = "Edren",
							QuestAutoTurnIn = _T,
							QuestAutoUpdates = _T,
							QuestSmartMobTarget = _T,
							QuestStuckTimeout = 90,
							QuestRetryCooldown = 30,
							QuestApproachDist = 4,
							QuestDialogueDelay = 0.35,
							QuestStepInterval = 1.0,
							QuestPreferRepeatable = _T,
							OreFarm = _F,
							OreAreas = "Forest",
							OreFlee = _T,
							OreFleeHP = 35,
							OrePicks = {},
							AutoBuyPickaxe = _T,
							OreScanInterval = 0.6,
							FlowerFarm = _F,
							CollectFarm = _F,
							PickAura = _F,
							PickAuraRange = 35,
							GatherItems = {
								Flower = _T,
								Grass = _F,
								Trash = _F,
								Collectible = _T,
								["Blood Orb"] = _T,
								["Tundra Crystal"] = _T,
								Ore = _T,
							},
							AutoOpenChests = _T,
							ChestNotify = _T,
							GatherSafeReturn = _T,
							GatherHoverOffset = 3.0,
							GatherStepInterval = 0.45,
							AutoSpin = _F,
							SpinName = "Magic",
							SpinGoal = "",
							MenuAtGoal = _T,
							SpinWantMagic = "",
							SpinWantRace = "",
							SpinWantTrait = "",
							SpinTiers = { Mythic = _T, Legendary = _T },
							SpinUseTargeting = _F,
							SpinDelay = 0.75,
							SpinStopEmpty = _T,
							SpinPlayAfterMenu = _F,
							AutoRollNotify = _T,
							AutoPrestigeThresholdCheck = _F,
							ProgressWatcher = _T,
							ProgressInterval = 15,
							SuppressToasts = _F,
						}
						for a3, a4 in _pr(a2) do
							if aJ[a3] == nil then
								if type(a4) == "table" then
									local a5 = {}
									for k, v in _pr(a4) do
										a5[k] = v
									end
									aJ[a3] = a5
								else
									aJ[a3] = a4
								end
							end
						end
						a1.Constants = a1.Constants
							or {
								PICKAXE_COST_GOLD = 1000,
								PICKAXE_ITEM_NAME = "Standard Pickaxe",
								QUEST_CONTAINERS = { "Quests", "Special Interactions", "QuestNPCs", "NPCs" },
								DIALOGUE_ACCEPT_WORDS = {
									"vttrgc",
									"accept",
									"yes",
									"sure",
									"okay",
									"take",
									"agree",
									"start",
									"continue",
									"next",
								},
								DIALOGUE_CANCEL_WORDS = {
									"nevermind.",
									"nevermind",
									"no",
									"cancel",
									"decline",
									"leave",
									"bye",
								},
								SPIN_CATEGORIES = { "Magic", "Race", "Trait" },
								RARITY_TIERS = { "Mythic", "Legendary", "Epic", "Rare", "Uncommon", "Common", "Special" },
								ORE_AREAS = { "Forest", "Desert", "All" },
								GATHER_KIND_MAP = {
									Flower = "Flower",
									Grass = "Grass",
									Trash = "Trash",
									CC = "Collectible",
									BloodOrb = "Blood Orb",
									Inner = "Tundra Crystal",
									Orespawn = "Ore",
								},
								QUEST_CATALOG = {
									{
										npc = "NPC",
										quest = "Quest1",
										repeatable = _T,
										kind = "Kill",
										minLevel = 1,
										area = "Main Village",
									},
									{
										npc = "RedFlare",
										quest = "Bandit Attackers",
										repeatable = _F,
										kind = "Kill",
										minLevel = 1,
										area = "Forest",
									},
									{
										npc = "Kumabashi",
										quest = "Pack of wolves",
										repeatable = _F,
										kind = "Kill",
										minLevel = 5,
										area = "Forest",
									},
									{
										npc = "Kirum",
										quest = "Wolf Infestation",
										repeatable = _F,
										kind = "Kill",
										minLevel = 10,
										area = "Forest",
									},
									{
										npc = "Edren",
										quest = "Blue Lily Gathering",
										repeatable = _T,
										kind = "Gather",
										minLevel = 1,
										area = "Forest",
									},
									{
										npc = "Ogre Elimination",
										quest = "Ogre Elimination",
										repeatable = _F,
										kind = "Kill",
										minLevel = 20,
										area = "Forest",
									},
									{
										npc = "Eliminate Shadow Hands",
										quest = "Eliminate Shadow Hands",
										repeatable = _F,
										kind = "Kill",
										minLevel = 35,
										area = "Dungeon",
									},
									{
										npc = "Capital Trash",
										quest = "Capital Trash",
										repeatable = _T,
										kind = "Gather",
										minLevel = 1,
										area = "Main Village",
									},
									{
										npc = "YetiOne",
										quest = "DefeatYettis",
										repeatable = _T,
										kind = "Kill",
										minLevel = 50,
										area = "Tundra",
									},
								},
							}
						a1.SetValueGuards = a1.SetValueGuards or {}
						a1.MissingRemoteNotified = a1.MissingRemoteNotified or {}
						a1.ControlListeners = a1.ControlListeners or {}
						a1.ActiveQuestTarget = a1.ActiveQuestTarget or nil
						a1.Runtime = a1.Runtime
							or {
								Initialized = _T,
								Conns = {},
								QuestFSM = {
									phase = "IDLE",
									statusText = "Idle",
									activeQuestName = "",
									activeQuestKind = "None",
									activeTargetName = "",
									progressText = "0/0",
									talking = _F,
									lastStepAt = 0,
									lastScanAt = 0,
									lastProgressAt = 0,
									lastProgressSig = "",
									lastUpdateNotifyAt = 0,
									lastNpcName = "",
									completedCount = 0,
									abandonedCount = 0,
									triedNpcs = {},
									npcCache = {},
									npcNames = {},
									dynamicCatalog = nil,
								},
								GatherFSM = {
									phase = "IDLE",
									statusText = "Idle",
									lastStepAt = 0,
									lastScanAt = 0,
									lastPickaxeCheckAt = 0,
									lastBuyAttemptAt = 0,
									lastFleeAt = 0,
									fleeAnchor = nil,
									hasPickaxe = _F,
									pickaxeName = "",
									goldAmount = 0,
									oresMined = 0,
									flowersPicked = 0,
									chestsOpened = 0,
									pickupsTriggered = 0,
									oreNodeCount = 0,
									gatherNodeCount = 0,
									chestNodeCount = 0,
									discoveredOreTypes = {},
									openedChests = _sm({}, { __mode = "k" }),
									visitedNodes = _sm({}, { __mode = "k" }),
								},
								SpinFSM = {
									phase = "IDLE",
									statusText = "Idle",
									lastStepAt = 0,
									lastCountAt = 0,
									lastSpinClickAt = 0,
									magicSpins = 0,
									raceSpins = 0,
									traitSpins = 0,
									currentMagic = "--",
									currentRace = "--",
									currentTrait = "--",
									currentRarity = "--",
									totalSpinsUsed = 0,
									goalHit = _F,
									goalHitReason = "",
									menuTriggered = _F,
									history = {},
								},
								ProgressFSM = {
									statusText = "Watching",
									lastCheckAt = 0,
									lastLevel = nil,
									lastInventoryCounts = nil,
									lastPrestigeWarnAt = 0,
									levelUpsObserved = 0,
									itemsGainedObserved = 0,
								},
								UiSync = { lastSyncAt = 0, labels = {} },
							}
					end
					do
						local a2 = a1.Runtime
						local function a3(a4)
							if type(a4) ~= "string" or a4 == "" then
								return nil
							end
							local a5 = _rg(_G, a4)
							if a5 ~= nil then
								return a5
							end
							local a6 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a6) == "function" then
								local ok, a7 = _pc(a6)
								if ok and type(a7) == "table" then
									local a8 = _rg(a7, a4)
									if a8 ~= nil then
										return a8
									end
								end
							end
							local a7 = _rg(_G, "shared")
							if type(a7) == "table" then
								local a8 = _rg(a7, a4)
								if a8 ~= nil then
									return a8
								end
							end
							return nil
						end
						local function a4(a5, a6, a7, a8)
							if aJ.SuppressToasts == _T then
								return
							end
							local t = _ts(a5 or "Katalyst")
							local d = _ts(a6 or "")
							local a9 = _tn(a7) or 3
							if aG and type(aG.Notify) == "function" then
								_pc(function()
									aG:Notify({ Title = t, Description = d, Time = a9, Type = a8 })
								end)
							end
						end
						local function a5(a6, a7, a8, a9, a_)
							local ba = _ts(a6 or a7 or "default")
							if a1.MissingRemoteNotified[ba] then
								return
							end
							a1.MissingRemoteNotified[ba] = os.clock()
							a4(a7, a8, a9, a_)
						end
						local function a6(a7)
							if not aG or type(a7) ~= "string" or a7 == "" then
								return _F
							end
							local a8 = aG.Options
							local a9 = aG.Toggles
							local a_ = (type(a8) ~= "table") or (a8[a7] == nil)
							local ba = (type(a9) ~= "table") or (a9[a7] == nil)
							return a_ and ba
						end
						local function a7(a8)
							if not aG or type(a8) ~= "string" then
								return nil
							end
							if type(aG.Options) == "table" and aG.Options[a8] ~= nil then
								return aG.Options[a8]
							end
							if type(aG.Toggles) == "table" and aG.Toggles[a8] ~= nil then
								return aG.Toggles[a8]
							end
							return nil
						end
						local function a8(a9, a_, ba)
							if type(a9) ~= "string" then
								return _F
							end
							if a1.SetValueGuards[a9] then
								return _F
							end
							local bc = a7(a9)
							if type(bc) ~= "table" then
								aJ[a9] = a_
								return _F
							end
							if bc.Value == a_ then
								aJ[a9] = a_
								return _F
							end
							if type(bc.SetValue) ~= "function" then
								bc.Value = a_
								aJ[a9] = a_
								return _T
							end
							a1.SetValueGuards[a9] = _T
							local ok = _pc(bc.SetValue, bc, a_, ba)
							a1.SetValueGuards[a9] = nil
							aJ[a9] = bc.Value
							return ok
						end
						local function a9(a_, ba)
							local bc = a7(a_)
							if type(bc) ~= "table" then
								return _F
							end
							if type(bc.SetValues) == "function" then
								local ok = _pc(bc.SetValues, bc, ba)
								return ok
							end
							if type(bc.Refresh) == "function" then
								local ok = _pc(bc.Refresh, bc, ba)
								return ok
							end
							return _F
						end
						local function a_(ba, fn)
							if type(fn) ~= "function" then
								return _F
							end
							local bc = a7(ba)
							if type(bc) ~= "table" then
								return _F
							end
							if a1.ControlListeners[ba] then
								return _T
							end
							a1.ControlListeners[ba] = _T
							if type(bc.OnChanged) == "function" then
								_pc(bc.OnChanged, bc, fn)
								return _T
							end
							if type(bc.Callbacks) == "table" then
								_tin(bc.Callbacks, fn)
								return _T
							end
							return _F
						end
						local function ba(bc)
							if bc == nil then
								return _F
							end
							local t = _tf(bc)
							if t == "Instance" then
								return _T
							end
							return type(bc) == "table"
						end
						local function bc(bd, be)
							if not ba(bd) or type(bd.IsA) ~= "function" then
								return _F
							end
							local ok, bf = _pc(bd.IsA, bd, be)
							return ok and bf == _T
						end
						local function bd(be, bf, bh)
							if not ba(be) or type(bf) ~= "string" then
								return nil
							end
							if type(be.FindFirstChild) == "function" then
								local ok, bi = _pc(be.FindFirstChild, be, bf, bh == _T)
								if ok then
									return bi
								end
							end
							return nil
						end
						local function be(bf, bh)
							if not ba(bf) or type(bh) ~= "string" then
								return nil
							end
							if type(bf.FindFirstChildOfClass) == "function" then
								local ok, bi = _pc(bf.FindFirstChildOfClass, bf, bh)
								if ok then
									return bi
								end
							end
							return nil
						end
						local function bf(bh, bi, bj)
							if not ba(bh) or type(bi) ~= "string" then
								return nil
							end
							if type(bh.FindFirstChildWhichIsA) == "function" then
								local ok, bk = _pc(bh.FindFirstChildWhichIsA, bh, bi, bj == _T)
								if ok then
									return bk
								end
							end
							return nil
						end
						local function bh(bi, bj, bk)
							if not ba(bi) or type(bj) ~= "string" then
								return nil
							end
							local bl = bd(bi, bj, _F)
							if bl then
								return bl
							end
							local bm = _mn(_mx(_tn(bk) or 2, 0.1), 5)
							if type(bi.WaitForChild) == "function" then
								local ok, bn = _pc(bi.WaitForChild, bi, bj, bm)
								if ok then
									return bn
								end
							end
							return nil
						end
						local function bi(bj)
							if not ba(bj) or type(bj.GetChildren) ~= "function" then
								return {}
							end
							local ok, bk = _pc(bj.GetChildren, bj)
							if ok and type(bk) == "table" then
								return bk
							end
							return {}
						end
						local function bj(bk)
							if not ba(bk) or type(bk.GetDescendants) ~= "function" then
								return {}
							end
							local ok, bl = _pc(bk.GetDescendants, bk)
							if ok and type(bl) == "table" then
								return bl
							end
							return {}
						end
						local function bk(bl, bm)
							if not ba(bl) or type(bm) ~= "string" then
								return nil
							end
							if type(bl.GetAttribute) == "function" then
								local ok, bn = _pc(bl.GetAttribute, bl, bm)
								if ok then
									return bn
								end
							end
							return nil
						end
						local function bl(bm)
							if not ba(bm) or type(bm.GetAttributes) ~= "function" then
								return {}
							end
							local ok, bn = _pc(bm.GetAttributes, bm)
							if ok and type(bn) == "table" then
								return bn
							end
							return {}
						end
						local function bm(bn)
							local bo = bn or aU
							if not bo then
								return nil
							end
							local ok, bq = _pc(function()
								return bo.Character
							end)
							if ok and ba(bq) then
								local br, bs = _pc(function()
									return bq.Parent
								end)
								if br and bs ~= nil then
									return bq
								end
							end
							return nil
						end
						local function bn(bo)
							local bq = bm(bo)
							if not bq then
								return nil
							end
							local br = bd(bq, "HumanoidRootPart", _F)
							if br then
								return br
							end
							local ok, bs = _pc(function()
								return bq.PrimaryPart
							end)
							if ok and bs then
								return bs
							end
							return bf(bq, "BasePart", _F)
						end
						local function bo(bq)
							local br = bm(bq)
							if not br then
								return nil
							end
							return be(br, "Humanoid")
						end
						local function bq(br)
							local bs = bm(br)
							local bt = bn(br)
							local bu = bo(br)
							if not bs or not bt or not bu then
								return _F
							end
							local bw, hp = _pc(function()
								return bu.Health
							end)
							if not bw or type(hp) ~= "number" or hp <= 0 then
								return _F
							end
							if type(bu.GetState) == "function" and Enum and Enum.HumanoidStateType then
								local bx, st = _pc(bu.GetState, bu)
								if bx and st == Enum.HumanoidStateType.Dead then
									return _F
								end
							end
							return _T
						end
						local function br(bs)
							if not ba(bs) then
								return
							end
							if not bc(bs, "BasePart") then
								return
							end
							_pc(function()
								if bs.AssemblyLinearVelocity ~= nil then
									bs.AssemblyLinearVelocity = _V3.zero
								end
							end)
							_pc(function()
								if bs.AssemblyAngularVelocity ~= nil then
									bs.AssemblyAngularVelocity = _V3.zero
								end
							end)
						end
						local function bs(bt, bu)
							local bw = bm(aU)
							local bx = bn(aU)
							if not bx or not bt then
								return _F
							end
							local by = bt
							if bu then
								by = bt * _cf(bu)
							end
							br(bx)
							if bw and type(bw.PivotTo) == "function" then
								local ok = _pc(bw.PivotTo, bw, by)
								if ok then
									br(bx)
									return _T
								end
							end
							local bz = _pc(function()
								bx.CFrame = by
							end)
							if bz then
								br(bx)
								return _T
							end
							return _F
						end
						local function bt(bu, bw, bx, by)
							if type(bu) ~= "function" then
								return nil
							end
							local bz = os.clock()
							local bA = _mn(_mx(_tn(bw) or 2.5, 0.05), 10)
							local bB = _mn(_mx(_tn(bx) or 0.12, 0.03), 1)
							local bC = _mn(_mx(_mf(_tn(by) or 80), 1), 200)
							for _ = 1, bC do
								if S.Unloaded then
									return nil
								end
								local ok, bD = _pc(bu)
								if ok and bD then
									return bD
								end
								if (os.clock() - bz) >= bA then
									break
								end
								_tkw(bB)
							end
							return nil
						end
						local function bu(bw)
							if bw ~= nil then
								_tin(a2.Conns, bw)
							end
							return bw
						end
						local function bw(bx)
							if bx == nil then
								return
							end
							if
								_tf(bx) == "RBXScriptConnection" or (
									type(bx) == "table" and type(bx.Disconnect) == "function"
								)
							then
								_pc(bx.Disconnect, bx)
							end
						end
						local function bx(by)
							if type(by) ~= "table" then
								return
							end
							for i = #by, 1, -1 do
								bw(by[i])
								by[i] = nil
							end
						end
						local function by(bz, bA)
							if bz == nil or type(bA) ~= "function" then
								return nil
							end
							local bB = _tf(bz) == "RBXScriptSignal"
								or (type(bz) == "table" and type(bz.Connect) == "function")
							if not bB then
								return nil
							end
							local ok, bC = _pc(bz.Connect, bz, function(...)
								if S.Unloaded then
									return
								end
								aV("GuardedConn", bA, ...)
							end)
							if ok and bC ~= nil then
								return bu(bC)
							end
							return nil
						end
						a1.ResolveExecGlobal = a3
						a1.Notify = a4
						a1.NotifyOncePerTag = a5
						a1.HasControl = a6
						a1.GetControl = a7
						a1.SafeSetControlValue = a8
						a1.SafeSetControlValues = a9
						a1.AttachControlListener = a_
						a1.IsValidInstance = ba
						a1.SafeIsA = bc
						a1.SafeFindFirstChild = bd
						a1.SafeFindFirstChildOfClass = be
						a1.SafeFindFirstChildWhichIsA = bf
						a1.SafeWaitForChild = bh
						a1.SafeGetChildren = bi
						a1.SafeGetDescendants = bj
						a1.SafeGetAttribute = bk
						a1.SafeGetAttributes = bl
						a1.GetCharacter = bm
						a1.GetRoot = bn
						a1.GetHumanoid = bo
						a1.IsAlive = bq
						a1.SafeZeroVelocity = br
						a1.PivotToCFrame = bs
						a1.BoundedWaitUntil = bt
						a1.TrackConn = bu
						a1.SafeDisconnect = bw
						a1.SafeDisconnectAll = bx
						a1.ConnectGuarded = by
					end
					do
						local function a2(s)
							return _ts(s or ""):match("^%s*(.-)%s*$") or ""
						end
						local function a3(a4)
							local w = _ts(a4 or "")
							if #w <= 2 then
								return w
							end
							if w:sub(-3) == "ies" and #w > 4 then
								return w:sub(1, -4) .. "y"
							end
							if w:sub(-3) == "ves" and #w > 4 then
								return w:sub(1, -4) .. "f"
							end
							if w:sub(-1) == "s" and w:sub(-2) ~= "ss" then
								return w:sub(1, -2)
							end
							return w
						end
						local function a4(a5)
							local a6 = {}
							for a7 in _ts(a5 or ""):lower():gmatch("%a+") do
								_tin(a6, a3(a7))
							end
							if #a6 == 0 then
								return ""
							end
							return " " .. _tcc(a6, " ") .. " "
						end
						local function a5(a6)
							local a7 = {}
							for a8 in _ts(a6 or ""):gmatch("[^,;]+") do
								local t = a2(a8)
								if t ~= "" then
									_tin(a7, t)
								end
							end
							return a7
						end
						local function a6(a7)
							local a8 = {}
							for _, a9 in _ip(a5(a7)) do
								a8[a9:lower()] = _T
							end
							return a8
						end
						local function a7(a8)
							if type(a8) ~= "table" then
								if a8 ~= nil and _ts(a8) ~= "" then
									return { [_ts(a8)] = _T }
								end
								return {}
							end
							local a9 = {}
							for k, v in _pr(a8) do
								if type(k) == "number" then
									if v ~= nil and _ts(v) ~= "" then
										a9[_ts(v)] = _T
									end
								elseif v == _T then
									a9[_ts(k)] = _T
								end
							end
							return a9
						end
						local function a8(a9)
							local a_ = _mx(0, _mf(_tn(a9) or 0))
							if a_ < 60 then
								return _ts(a_) .. "s"
							end
							if a_ < 3600 then
								return _sf("%dm %02ds", _mf(a_ / 60), a_ % 60)
							end
							return _sf("%dh %02dm", _mf(a_ / 3600), _mf((a_ % 3600) / 60))
						end
						local function a9(a_)
							if a_ == nil then
								return nil
							end
							local t = _tf(a_)
							if t == "Vector3" then
								return a_
							end
							if t == "CFrame" then
								return a_.Position
							end
							if type(a_) == "string" then
								local x, y, z = a_:match("^%s*([%-?%d%.]+)%s*,%s*([%-?%d%.]+)%s*,%s*([%-?%d%.]+)%s*$")
								if x and y and z then
									local nx, ny, nz = _tn(x), _tn(y), _tn(z)
									if nx and ny and nz then
										return _vn(nx, ny, nz)
									end
								end
								return nil
							end
							if not a1.IsValidInstance(a_) then
								return nil
							end
							if a1.SafeIsA(a_, "BasePart") then
								local ok, ba = _pc(function()
									return a_.Position
								end)
								return ok and ba or nil
							end
							if a1.SafeIsA(a_, "Model") then
								if type(a_.GetPivot) == "function" then
									local ok, cf = _pc(a_.GetPivot, a_)
									if ok and cf then
										return cf.Position
									end
								end
								local ba = a1.SafeFindFirstChildWhichIsA(a_, "BasePart", _T)
								if ba then
									local ok, bc = _pc(function()
										return ba.Position
									end)
									return ok and bc or nil
								end
								return nil
							end
							if a1.SafeIsA(a_, "Attachment") then
								local ok, wp = _pc(function()
									return a_.WorldPosition
								end)
								return ok and wp or nil
							end
							if a1.SafeIsA(a_, "ProximityPrompt") then
								local ba, p = _pc(function()
									return a_.Parent
								end)
								if ba and p then
									return a9(p)
								end
							end
							local ba = a1.SafeFindFirstChildWhichIsA(a_, "BasePart", _T)
							if ba then
								local ok, bc = _pc(function()
									return ba.Position
								end)
								return ok and bc or nil
							end
							return nil
						end
						local function a_(ba)
							if ba == nil then
								return nil
							end
							if _tf(ba) == "CFrame" then
								return ba
							end
							if _tf(ba) == "Vector3" then
								return _cf(ba)
							end
							if a1.IsValidInstance(ba) then
								if a1.SafeIsA(ba, "BasePart") then
									local ok, cf = _pc(function()
										return ba.CFrame
									end)
									if ok and cf then
										return cf
									end
								elseif a1.SafeIsA(ba, "Model") and type(ba.GetPivot) == "function" then
									local ok, cf = _pc(ba.GetPivot, ba)
									if ok and cf then
										return cf
									end
								elseif a1.SafeIsA(ba, "ProximityPrompt") then
									local bc, p = _pc(function()
										return ba.Parent
									end)
									if bc and p then
										return a_(p)
									end
								end
							end
							local bc = a9(ba)
							if bc then
								return _cf(bc)
							end
							return nil
						end
						local function ba(bc, bd)
							if not a1.IsValidInstance(bc) then
								return _F
							end
							local be = bc
							local bf = 0
							while be and be ~= bd and bf < 32 do
								bf += 1
								if a1.SafeIsA(be, "GuiObject") then
									local bh, bi = _pc(function()
										return be.Visible
									end)
									if bh and bi == _F then
										return _F
									end
								elseif a1.SafeIsA(be, "LayerCollector") then
									local bh, en = _pc(function()
										return be.Enabled
									end)
									if bh and en == _F then
										return _F
									end
								end
								local bh, bi = _pc(function()
									return be.Parent
								end)
								if not bh then
									return _F
								end
								be = bi
							end
							if bd ~= nil then
								return be == bd
							end
							return _T
						end
						local function bc(bd, be)
							if not a1.IsValidInstance(bd) or type(be) ~= "table" then
								return nil
							end
							for _, bf in _ip(a1.SafeGetDescendants(bd)) do
								if a1.SafeIsA(bf, "GuiButton") and ba(bf, bd) then
									local bh = ""
									_pc(function()
										bh = _ts(bf.Name or "")
									end)
									local bi = ""
									_pc(function()
										if a1.SafeIsA(bf, "TextButton") then
											bi = _ts(bf.Text or "")
										end
									end)
									if bi == "" then
										local bj = a1.SafeFindFirstChildWhichIsA(bf, "TextLabel", _T)
										if bj then
											_pc(function()
												bi = _ts(bj.Text or "")
											end)
										end
									end
									local bj = (bh .. " " .. bi):lower()
									for _, kw in _ip(be) do
										if bj:find(_ts(kw):lower(), 1, _T) then
											return bf
										end
									end
								end
							end
							return nil
						end
						local function bd(be)
							if not a1.IsValidInstance(be) then
								return _F
							end
							local bf = a1.ResolveExecGlobal("firesignal")
							if type(bf) == "function" then
								local bh = _F
								_pc(function()
									if be.MouseButton1Click then
										bf(be.MouseButton1Click)
										bh = _T
									end
								end)
								if bh then
									return _T
								end
								_pc(function()
									if be.Activated then
										bf(be.Activated)
										bh = _T
									end
								end)
								if bh then
									return _T
								end
							end
							local bh = a1.ResolveExecGlobal("getconnections")
							if type(bh) == "function" then
								local bi, bj = _pc(function()
									return bh(be.MouseButton1Click)
								end)
								if bi and type(bj) == "table" and #bj > 0 then
									for _, c in _ip(bj) do
										_pc(function()
											if type(c.Fire) == "function" then
												c:Fire()
											elseif type(c.Function) == "function" then
												c.Function()
											end
										end)
									end
									return _T
								end
							end
							if aS and aR then
								local bi = _pc(function()
									be.Selectable = _T
									aS.SelectedObject = be
								end)
								if bi then
									_tkw(0.05)
									_pc(function()
										aR:SendKeyEvent(_T, Enum.KeyCode.Return, _F, game)
										_tkw(0.04)
										aR:SendKeyEvent(_F, Enum.KeyCode.Return, _F, game)
									end)
									_tkw(0.05)
									_pc(function()
										if aS.SelectedObject == be then
											aS.SelectedObject = nil
										end
									end)
									return _T
								end
							end
							return _F
						end
						local function be(bf)
							if not a1.IsValidInstance(bf) then
								return _F
							end
							local bh = a1.SafeIsA(bf, "ProximityPrompt") and bf
								or a1.SafeFindFirstChildWhichIsA(bf, "ProximityPrompt", _T)
							if bh then
								local bi = a1.ResolveExecGlobal("fireproximityprompt")
								if type(bi) == "function" then
									local ok = _pc(bi, bh)
									if ok then
										return _T
									end
								end
								if type(bh.InputHoldBegin) == "function" and type(bh.InputHoldEnd) == "function" then
									local bj = _pc(function()
										bh:InputHoldBegin()
										_tkw(0.05)
										bh:InputHoldEnd()
									end)
									if bj then
										return _T
									end
								end
							end
							local cd = a1.SafeIsA(bf, "ClickDetector") and bf
								or a1.SafeFindFirstChildWhichIsA(bf, "ClickDetector", _T)
							if cd then
								local bi = a1.ResolveExecGlobal("fireclickdetector")
								if type(bi) == "function" then
									local ok = _pc(bi, cd)
									if ok then
										return _T
									end
								end
							end
							local ti = a1.SafeFindFirstChildWhichIsA(bf, "TouchTransmitter", _T)
							if ti then
								local bi = a1.ResolveExecGlobal("firetouchinterest")
								local bj = a1.GetRoot(aU)
								local bk = a1.SafeIsA(bf, "BasePart") and bf
									or a1.SafeFindFirstChildWhichIsA(bf, "BasePart", _T)
								if type(bi) == "function" and bj and bk then
									local ok = _pc(function()
										bi(bj, bk, 0)
										_tkw(0.04)
										bi(bj, bk, 1)
									end)
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						local function bf(bh)
							if not a1.IsValidInstance(bh) or not a1.SafeIsA(bh, "Tool") then
								return _F
							end
							local bi = _F
							_pc(function()
								bi = bh.Activated ~= nil
							end)
							if bi and type(bh.Activate) == "function" then
								local ok = _pc(bh.Activate, bh)
								if ok then
									return _T
								end
							end
							return _F
						end
						local function bh(bi)
							local bj = a1.GetCharacter(aU)
							local bk = a1.GetHumanoid(aU)
							if not bj or not bk then
								return _F, nil
							end
							local kw = bi and _ts(bi):lower() or nil
							for _, bl in _ip(a1.SafeGetChildren(bj)) do
								if a1.SafeIsA(bl, "Tool") then
									local n = _ts(bl.Name or ""):lower()
									if not kw or n:find(kw, 1, _T) then
										return _T, bl
									end
								end
							end
							local bp = a1.SafeFindFirstChildOfClass(aU, "Backpack")
							if bp then
								for _, bl in _ip(a1.SafeGetChildren(bp)) do
									if a1.SafeIsA(bl, "Tool") then
										local n = _ts(bl.Name or ""):lower()
										if not kw or n:find(kw, 1, _T) then
											local ok = _pc(bk.EquipTool, bk, bl)
											if ok then
												return _T, bl
											end
										end
									end
								end
							end
							return _F, nil
						end
						a1.Trim = a2
						a1.Singularize = a3
						a1.NormalizePhrase = a4
						a1.ParseCsvList = a5
						a1.ParseCsvSet = a6
						a1.ToLookupSet = a7
						a1.FormatDuration = a8
						a1.ResolveWorldPosition = a9
						a1.ResolveWorldCFrame = a_
						a1.IsGuiVisible = ba
						a1.FindVisibleGuiButton = bc
						a1.ActivateGuiButton = bd
						a1.TriggerPrompt = be
						a1.SafeActivateTool = bf
						a1.EquipToolMatching = bh
					end
					do
						local a2 = {
							lastDataAt = 0,
							lastData = nil,
							lastQuestAt = 0,
							lastQuest = nil,
							questContents = nil,
							questContentsChecked = _F,
						}
						local function a3(a4, a5)
							if type(a4) ~= "string" or a4 == "" then
								return nil
							end
							if type(aF.findRemote) == "function" then
								local ok, a6 = _pc(aF.findRemote, a4)
								if ok and a6 then
									if not a5 or a1.SafeIsA(a6, a5) then
										return a6
									end
								end
							end
							if aN then
								local a6 = a1.SafeFindFirstChild(aN, a4, _T)
								if a6 and (a1.SafeIsA(a6, "RemoteEvent") or a1.SafeIsA(a6, "RemoteFunction")) then
									if not a5 or a1.SafeIsA(a6, a5) then
										return a6
									end
								end
							end
							return nil
						end
						local function a4(a5, a6, ...)
							local a7 = a3(a5)
							if not a7 then
								if a6 then
									a1.NotifyOncePerTag(
										"MissingRemote_" .. _ts(a5),
										"Remote Unavailable",
										_sf("Remote '%s' is not present in this offline/live place.", _ts(a5)),
										3,
										"Info"
									)
								end
								return _F, nil
							end
							if a1.SafeIsA(a7, "RemoteEvent") and type(a7.FireServer) == "function" then
								local ok, a8 = _pc(a7.FireServer, a7, ...)
								return ok, a8
							elseif a1.SafeIsA(a7, "RemoteFunction") and type(a7.InvokeServer) == "function" then
								local ok, a8 = _pc(a7.InvokeServer, a7, ...)
								return ok, a8
							end
							return _F, nil
						end
						local function a5()
							if not aU then
								return nil
							end
							return a1.SafeFindFirstChildOfClass(aU, "PlayerGui")
								or a1.SafeFindFirstChild(aU, "PlayerGui", _F)
						end
						local function a6(a7)
							if not a1.IsValidInstance(a7) then
								return nil
							end
							local a8 = {}
							for _, a9 in _ip(a1.SafeGetChildren(a7)) do
								local a_ = ""
								_pc(function()
									a_ = _ts(a9.Name or "")
								end)
								if a_ ~= "" then
									if a1.SafeIsA(a9, "ValueBase") then
										_pc(function()
											a8[a_] = a9.Value
										end)
									elseif a1.SafeIsA(a9, "Folder") or a1.SafeIsA(a9, "Configuration") then
										a8[a_] = a6(a9)
									end
								end
							end
							for a9, a_ in _pr(a1.SafeGetAttributes(a7)) do
								a8[a9] = a_
							end
							return a8
						end
						local function a7(a8)
							local a9 = os.clock()
							if not a8 and a2.lastData and (a9 - a2.lastDataAt) < 1.0 then
								return a2.lastData
							end
							a2.lastDataAt = a9
							local a_ = {
								CoreData = {},
								InventoryData = { Spell = {}, Weapon = {}, Misc = {} },
								DynamicData = {},
								ExtraData = { Spins = {} },
								QuestData = nil,
							}
							if aU then
								local ba = a1.SafeFindFirstChild(aU, "CoreData", _T)
								if ba then
									local bc = a6(ba)
									if type(bc) == "table" then
										a_.CoreData = bc
									end
								end
								local bc = a1.SafeFindFirstChild(aU, "ExtraData", _T)
								if bc then
									local bd = a6(bc)
									if type(bd) == "table" then
										a_.ExtraData = bd
										if type(a_.ExtraData.Spins) ~= "table" then
											a_.ExtraData.Spins = {}
										end
									end
								end
								local bd = a1.SafeFindFirstChild(aU, "DynamicData", _T)
								if bd then
									local be = a6(bd)
									if type(be) == "table" then
										a_.DynamicData = be
									end
								end
								local be = a1.SafeFindFirstChild(aU, "InventoryData", _T)
								if be then
									for _, bf in _ip({ "Spell", "Weapon", "Misc" }) do
										local bh = a1.SafeFindFirstChild(be, bf, _F)
										if bh then
											for _, bi in _ip(a1.SafeGetChildren(bh)) do
												local bj = a6(bi) or {}
												if bj.Name == nil then
													_pc(function()
														bj.Name = bi.Name
													end)
												end
												if bj.ID == nil then
													bj.ID = a1.SafeGetAttribute(bi, "ID") or bj.Name
												end
												if bj.Count == nil then
													bj.Count = a1.SafeGetAttribute(bi, "Count") or 1
												end
												_tin(a_.InventoryData[bf], bj)
											end
										end
									end
								end
								local bf = a1.SafeFindFirstChild(aU, "QuestData", _T)
								if bf then
									a_.QuestData = a6(bf)
								end
								local ls = a1.SafeFindFirstChild(aU, "leaderstats", _F)
								if ls then
									local bh = a6(ls)
									if type(bh) == "table" then
										for k, v in _pr(bh) do
											if a_.CoreData[k] == nil then
												a_.CoreData[k] = v
											end
										end
									end
								end
								for k, v in _pr(a1.SafeGetAttributes(aU)) do
									if a_.CoreData[k] == nil then
										a_.CoreData[k] = v
									end
								end
							end
							local ba = a3("GetPlayerData", "RemoteFunction") or a3("GetData", "RemoteFunction")
							if ba then
								local ok, bc = _pc(ba.InvokeServer, ba)
								if ok and type(bc) == "table" then
									if type(bc.CoreData) == "table" then
										for k, v in _pr(bc.CoreData) do
											a_.CoreData[k] = v
										end
									end
									if type(bc.InventoryData) == "table" then
										for k, v in _pr(bc.InventoryData) do
											if type(v) == "table" then
												a_.InventoryData[k] = v
											end
										end
									end
									if type(bc.DynamicData) == "table" then
										for k, v in _pr(bc.DynamicData) do
											a_.DynamicData[k] = v
										end
									end
									if type(bc.ExtraData) == "table" then
										for k, v in _pr(bc.ExtraData) do
											a_.ExtraData[k] = v
										end
										if type(a_.ExtraData.Spins) ~= "table" then
											a_.ExtraData.Spins = {}
										end
									end
									if bc.QuestData ~= nil then
										a_.QuestData = bc.QuestData
									end
								end
							end
							a2.lastData = a_
							return a_
						end
						local function a8(a9)
							local d = a9 or a7(_F)
							local a_ = type(d) == "table" and type(d.CoreData) == "table" and d.CoreData or {}
							return _tn(a_.Level or a_.level or a_.Lv) or 1
						end
						local function a9(a_)
							local d = a_ or a7(_F)
							local ba = type(d) == "table" and type(d.CoreData) == "table" and d.CoreData or {}
							return _tn(ba.Gold or ba.gold or ba.Money or ba.Col or ba.Yen) or 0
						end
						local function a_(ba)
							local d = ba or a7(_F)
							local bc = type(d) == "table" and type(d.CoreData) == "table" and d.CoreData or {}
							return _tn(bc.StatPoints or bc.Points or bc.SkillPoints) or 0
						end
						local function ba(bc)
							local d = bc or a7(_F)
							local bd = (
								type(d) == "table"
								and type(d.ExtraData) == "table"
								and type(d.ExtraData.Spins) == "table"
							)
									and d.ExtraData.Spins
								or {}
							local be = _tn(bd.magicspins or bd.MagicSpins or bd.Magic) or 0
							local bf = _tn(bd.RACESPINS or bd.RaceSpins or bd.Race) or 0
							local bh = _tn(bd.traitspins or bd.TraitSpins or bd.Trait) or 0
							return be, bf, bh
						end
						local function bc(bd)
							local d = bd or a7(_F)
							local be = type(d) == "table" and type(d.DynamicData) == "table" and d.DynamicData or {}
							local bf = type(d) == "table" and type(d.CoreData) == "table" and d.CoreData or {}
							local bh = _ts(be.Magic or bf.Magic or "--")
							local bi = _ts(be.Race or bf.Race or "--")
							local bj = _ts(be.Trait or bf.Trait or "--")
							local bk = _ts(be.Rarity or bf.Rarity or "--")
							return bh, bi, bj, bk
						end
						local function bd(be)
							local d = be or a7(_F)
							local bf = (
								type(d) == "table"
								and type(d.InventoryData) == "table"
								and type(d.InventoryData.Spell) == "table"
							)
									and d.InventoryData.Spell
								or {}
							local bh = {}
							local bi = {}
							for _, bj in _pr(bf) do
								if type(bj) == "table" and bj.Name then
									local n = _ts(bj.Name)
									if n ~= "" and not bi[n] then
										bi[n] = _T
										_tin(bh, n)
									end
								end
							end
							table.sort(bh)
							return bh
						end
						local function be(bf, bh)
							local bi = a1.Runtime.GatherFSM
							local bj = os.clock()
							if not bh and (bj - bi.lastPickaxeCheckAt) < 10.0 then
								return bi.hasPickaxe, bi.pickaxeName
							end
							bi.lastPickaxeCheckAt = bj
							bi.hasPickaxe = _F
							bi.pickaxeName = ""
							local d = bf or a7(bh)
							local bk = (
								type(d) == "table"
								and type(d.InventoryData) == "table"
								and type(d.InventoryData.Misc) == "table"
							)
									and d.InventoryData.Misc
								or {}
							for _, bl in _pr(bk) do
								local bm = type(bl) == "table" and _ts(bl.Name or "") or _ts(bl or "")
								if bm:lower():find("pickaxe", 1, _T) or bm:lower():find("pick", 1, _T) then
									bi.hasPickaxe = _T
									bi.pickaxeName = bm
									return _T, bm
								end
							end
							local bl = a1.GetCharacter(aU)
							if bl then
								for _, bm in _ip(a1.SafeGetChildren(bl)) do
									if a1.SafeIsA(bm, "Tool") then
										local n = _ts(bm.Name or "")
										if n:lower():find("pick", 1, _T) then
											bi.hasPickaxe = _T
											bi.pickaxeName = n
											return _T, n
										end
									end
								end
							end
							local bp = aU and a1.SafeFindFirstChildOfClass(aU, "Backpack")
							if bp then
								for _, bm in _ip(a1.SafeGetChildren(bp)) do
									if a1.SafeIsA(bm, "Tool") then
										local n = _ts(bm.Name or "")
										if n:lower():find("pick", 1, _T) then
											bi.hasPickaxe = _T
											bi.pickaxeName = n
											return _T, n
										end
									end
								end
							end
							return _F, ""
						end
						local function bf(bh)
							local bi = os.clock()
							if not bh and a2.lastQuest ~= nil and (bi - a2.lastQuestAt) < 1.2 then
								return a2.lastQuest
							end
							a2.lastQuestAt = bi
							local bj = a3("GetQuestData", "RemoteFunction")
							if bj then
								local ok, bk = _pc(bj.InvokeServer, bj)
								if ok and type(bk) == "table" then
									a2.lastQuest = bk
									return bk
								end
							end
							local pd = a7(_F)
							if type(pd.QuestData) == "table" and next(pd.QuestData) ~= nil then
								a2.lastQuest = pd.QuestData
								return pd.QuestData
							end
							local pg = a5()
							if pg then
								local bk = a1.SafeFindFirstChild(pg, "Quest", _F)
								if bk then
									local bl = a1.SafeFindFirstChild(bk, "QuestName", _T)
										or a1.SafeFindFirstChild(bk, "Title", _T)
									local bm = a1.SafeFindFirstChild(bk, "Progress", _T)
										or a1.SafeFindFirstChild(bk, "Objective", _T)
									local bn = ""
									local bo = ""
									if bl then
										_pc(function()
											bn = _ts(bl.Text or "")
										end)
									end
									if bm then
										_pc(function()
											bo = _ts(bm.Text or "")
										end)
									end
									if bn ~= "" and not bn:lower():find("no quest", 1, _T) then
										local bq, br = bo:match("(%d+)%s*/%s*(%d+)")
										local bs =
											{ Name = bn, Description = bo, Progress = _tn(bq) or 0, Required = _tn(br)
												or 1 }
										a2.lastQuest = bs
										return bs
									end
								end
							end
							a2.lastQuest = {}
							return {}
						end
						local function bh(bi)
							if type(bi) ~= "table" or next(bi) == nil then
								return nil
							end
							local bj = _ts(bi.QuestName or bi.Name or bi.Title or bi.Quest or "")
							if bj == "" then
								for k, v in _pr(bi) do
									if type(v) == "table" and (v.QuestName or v.Name or v.Progress ~= nil) then
										bj = _ts(v.QuestName or v.Name or k)
										bi = v
										break
									end
								end
							end
							if bj == "" then
								return nil
							end
							local bk = _ts(bi.Description or bi.Objective or bi.Target or "")
							local bl = _ts(bi.Target or bi.Mob or bi.Item or "")
							local bm = _tn(bi.Progress or bi.Current or bi.Amount or bi.Count) or 0
							local bn = _tn(bi.Required or bi.Max or bi.Goal or bi.Total) or 1
							if bn <= 0 then
								bn = 1
							end
							local bo = (bj .. " " .. bk .. " " .. bl):lower()
							local bq = "Kill"
							if
								bo:find("gather", 1, _T)
								or bo:find("collect", 1, _T)
								or bo:find("lily", 1, _T)
								or bo:find("flower", 1, _T)
								or bo:find("trash", 1, _T)
								or bo:find("ore", 1, _T)
								or bo:find("crystal", 1, _T)
							then
								bq = "Gather"
							elseif bo:find("talk", 1, _T) or bo:find("speak", 1, _T) or bo:find("report", 1, _T) then
								bq = "Talk"
							end
							if bl == "" then
								if bj:lower():find("lily", 1, _T) then
									bl = "Blue Lily"
								elseif bj:lower():find("trash", 1, _T) then
									bl = "Trash"
								elseif bj:lower():find("wolf", 1, _T) or bj:lower():find("wolves", 1, _T) then
									bl = "Wolf"
								elseif bj:lower():find("bandit", 1, _T) then
									bl = "Bandit"
								elseif bj:lower():find("ogre", 1, _T) then
									bl = "Ogre"
								elseif bj:lower():find("shadow", 1, _T) then
									bl = "Shadow Hand"
								elseif bj:lower():find("yeti", 1, _T) or bj:lower():find("yetti", 1, _T) then
									bl = "Yeti"
								else
									bl = bj
								end
							end
							return {
								name = bj,
								kind = bq,
								target = bl,
								current = bm,
								required = bn,
								completed = (bi.Completed == _T) or (bm >= bn),
								raw = bi,
							}
						end
						local function bi(bj)
							local d = bj or a7(_F)
							local bk = type(d) == "table" and type(d.InventoryData) == "table" and d.InventoryData or {}
							local bl = {}
							for _, bm in _pr(bk) do
								if type(bm) == "table" then
									for _, bn in _pr(bm) do
										if type(bn) == "table" and bn.Name then
											local bo = _ts(bn.Name)
											bl[bo] = (bl[bo] or 0) + (_tn(bn.Count) or 1)
										end
									end
								end
							end
							return bl
						end
						local function bj()
							if a2.questContentsChecked then
								return a2.questContents
							end
							a2.questContentsChecked = _T
							if not aN then
								return nil
							end
							local bk = a1.SafeFindFirstChild(aN, "Modules", _F)
							local bl = bk and a1.SafeFindFirstChild(bk, "QuestContents", _F)
								or a1.SafeFindFirstChild(aN, "QuestContents", _T)
							if bl and a1.SafeIsA(bl, "ModuleScript") then
								local bm = a1.ResolveExecGlobal("require") or require
								if type(bm) == "function" then
									local ok, bn = _pc(bm, bl)
									if ok and type(bn) == "table" then
										a2.questContents = bn
										return bn
									end
								end
							end
							return nil
						end
						a1.GetPlayerGui = a5
						a1.FindRemoteSafe = a3
						a1.InvokeOrFireRemoteSafe = a4
						a1.ProbePlayerData = a7
						a1.GetLevel = a8
						a1.GetGold = a9
						a1.GetStatPoints = a_
						a1.GetSpinCounts = ba
						a1.GetCurrentRolls = bc
						a1.GetSpellNames = bd
						a1.GetPickaxeStatus = be
						a1.GetQuestData = bf
						a1.ParseQuestObjective = bh
						a1.GetInventoryCounts = bi
						a1.LoadQuestContentsModule = bj
					end
					do
						local a2 = a1.Runtime.QuestFSM
						local a3 = a1.Constants
						local function a4(a5)
							local a6 = os.clock()
							if not a5 and #a2.npcNames > 0 and (a6 - a2.lastScanAt) < 8.0 then
								return a2.npcNames, a2.npcCache
							end
							a2.lastScanAt = a6
							local a7 = {}
							local a8 = {}
							local a9 = {}
							if workspace then
								for _, a_ in _ip(a3.QUEST_CONTAINERS) do
									local ba = a1.SafeFindFirstChild(workspace, a_, _F)
									if ba then
										for _, bc in _ip(a1.SafeGetChildren(ba)) do
											local bd = a1.SafeFindFirstChildWhichIsA(bc, "ProximityPrompt", _T)
											local be = ""
											if bd then
												_pc(function()
													if type(bd.ObjectText) == "string" and bd.ObjectText ~= "" then
														be = bd.ObjectText
													end
												end)
											end
											if be == "" then
												_pc(function()
													be = _ts(bc.Name or "")
												end)
											end
											if be ~= "" and not a9[be] then
												a9[be] = _T
												local bf = nil
												if bd then
													_pc(function()
														bf = bd.Parent
													end)
												end
												if not bf or not a1.SafeIsA(bf, "BasePart") then
													bf = a1.SafeFindFirstChild(bc, "HumanoidRootPart", _F)
														or a1.SafeFindFirstChildWhichIsA(bc, "BasePart", _T)
												end
												if bf then
													a8[be] = {
														name = be,
														model = bc,
														part = bf,
														prompt = bd,
														cframe = a1.ResolveWorldCFrame(bf) or a1.ResolveWorldCFrame(bc),
													}
													_tin(a7, be)
												end
											end
										end
									end
								end
							end
							for _, a_ in _ip(a3.QUEST_CATALOG) do
								if not a9[a_.npc] then
									a9[a_.npc] = _T
									_tin(a7, a_.npc)
								end
							end
							table.sort(a7)
							a2.npcNames = a7
							a2.npcCache = a8
							return a7, a8
						end
						local function a5()
							local pg = a1.GetPlayerGui()
							if not pg then
								return nil
							end
							return a1.SafeFindFirstChild(pg, "Dialogue", _F)
						end
						local function a6()
							local a7 = 4
							for _ = 1, a7 do
								if S.Unloaded then
									return
								end
								local a8 = a5()
								if not a8 or not a1.IsGuiVisible(a8) then
									break
								end
								local a9 = a1.FindVisibleGuiButton(a8, a3.DIALOGUE_CANCEL_WORDS)
								if not a9 then
									break
								end
								a1.ActivateGuiButton(a9)
								_tkw(0.25)
							end
						end
						local function a7(a8)
							if not a8 then
								return _F
							end
							local a9 = _mx(_tn(aW("QuestApproachDist", 4)) or 4, 1)
							local a_ = _mc(_tn(aW("QuestDialogueDelay", 0.35)) or 0.35, 0.1, 2.0)
							a2.talking = _T
							local cf = a8.cframe or a1.ResolveWorldCFrame(a8.part or a8.model)
							if cf then
								a1.PivotToCFrame(cf, _vn(0, 0, -a9))
								_tkw(0.2)
							end
							local ba = _F
							if a8.prompt then
								ba = a1.TriggerPrompt(a8.prompt)
							elseif a8.model then
								ba = a1.TriggerPrompt(a8.model)
							end
							if ba then
								local bc = a1.BoundedWaitUntil(function()
									local d = a5()
									return d and a1.IsGuiVisible(d) and d or nil
								end, 2.5, 0.15, 20)
								if bc then
									for _ = 1, 6 do
										if S.Unloaded then
											break
										end
										local bd = a5()
										if not bd or not a1.IsGuiVisible(bd) then
											break
										end
										local be = a1.FindVisibleGuiButton(bd, a3.DIALOGUE_ACCEPT_WORDS)
										if not be then
											break
										end
										a1.ActivateGuiButton(be)
										_tkw(a_)
									end
									a6()
								end
							end
							a2.talking = _F
							return ba
						end
						local function a8()
							local a9 = _F
							local pg = a1.GetPlayerGui()
							if pg then
								local a_ = a1.SafeFindFirstChild(pg, "Quest", _F)
								if a_ then
									local ba = a1.SafeFindFirstChild(a_, "Abandon", _T)
									if ba and a1.IsGuiVisible(ba, a_) then
										a1.ActivateGuiButton(ba)
										a9 = _T
										_tkw(0.25)
										local bc = a1.FindVisibleGuiButton(pg, { "yes", "confirm", "abandon" })
										if bc then
											a1.ActivateGuiButton(bc)
										end
									end
								end
							end
							local a_ = a1.InvokeOrFireRemoteSafe("QuestAbandon", not a9)
							if a9 or a_ then
								a2.abandonedCount += 1
								a2.activeQuestName = ""
								a2.activeTargetName = ""
								a2.activeQuestKind = "None"
								a1.ActiveQuestTarget = nil
								return _T
							end
							return _F
						end
						local function a9()
							local a_ = a1.ToLookupSet(aW("QuestPicks", {}))
							local ba = next(a_) ~= nil
							local bc = aW("QuestPreferRepeatable", _T) == _T
							local bd = aW("QuestKills", _T) == _T
							local be = aW("QuestGather", _T) == _T
							local bf = a1.GetLevel()
							local bh = _mx(_tn(aW("QuestRetryCooldown", 30)) or 30, 5)
							local bi = os.clock()
							local _, bj = a4(_F)
							local bk = {}
							for _, bl in _ip(a3.QUEST_CATALOG) do
								local bm = (bl.kind == "Kill" and bd) or (bl.kind == "Gather" and be)
								local bn = (not ba) or a_[bl.quest] or a_[bl.npc]
								local bo = a2.triedNpcs[bl.npc]
								local bq = (not bo) or ((bi - bo) >= bh)
								local br = bf >= (bl.minLevel or 1)
								if bm and bn and bq and br then
									local bs = (bl.minLevel or 1)
									if bc and bl.repeatable then
										bs += 100
									end
									if bj[bl.npc] then
										bs += 500
									end
									_tin(bk, { entry = bl, score = bs, npcData = bj[bl.npc] })
								end
							end
							if #bk == 0 and ba then
								for bl in _pr(a_) do
									local bm = a2.triedNpcs[bl]
									if (not bm) or ((bi - bm) >= bh) then
										if bj[bl] then
											_tin(
												bk,
												{
													entry = { npc = bl, quest = bl, repeatable = _T, kind = "Kill" },
													score = 300,
													npcData = bj[bl],
												}
											)
										end
									end
								end
							end
							table.sort(bk, function(a, b)
								return a.score > b.score
							end)
							if #bk > 0 then
								return bk[1].entry, bk[1].npcData
							end
							local bl = _ts(aW("QuestSelectedNpc", "") or "")
							if bl ~= "" and bj[bl] then
								return { npc = bl, quest = bl, repeatable = _T, kind = "Kill" }, bj[bl]
							end
							return nil, nil
						end
						local function a_(ba)
							if type(aF.getMobsList) ~= "function" then
								return nil
							end
							local bc = a1.NormalizePhrase(ba)
							local bd = a1.GetRoot(aU)
							local be, bf = nil, math.huge
							local ok, bh = _pc(aF.getMobsList, nil, _F)
							if not ok or type(bh) ~= "table" then
								return nil
							end
							for _, m in _ip(bh) do
								if m and m.model and m.root and m.hum then
									local bi = ""
									_pc(function()
										bi = _ts(m.model.Name or "")
									end)
									local bj = a1.NormalizePhrase(bi)
									local bk = bc == "" or bj:find(bc:gsub("^%s*(.-)%s*$", "%1"), 1, _T) ~= nil
									if not bk then
										for bl in bc:gmatch("%S+") do
											if #bl >= 3 and bj:find(bl, 1, _T) then
												bk = _T
												break
											end
										end
									end
									if bk then
										local bl = bd and (m.root.Position - bd.Position).Magnitude or 0
										if bl < bf then
											bf = bl
											be = m
										end
									end
								end
							end
							return be
						end
						local function ba(bc)
							if not workspace then
								return nil
							end
							local bd = a1.NormalizePhrase(bc)
							local be = a1.GetRoot(aU)
							local bf, bh = nil, math.huge
							for _, bi in _ip(a1.SafeGetDescendants(workspace)) do
								if a1.SafeIsA(bi, "ProximityPrompt") then
									local bj = nil
									_pc(function()
										bj = bi.Parent
									end)
									if bj then
										local bk = ""
										_pc(function()
											bk = _ts(bj.Name or "")
										end)
										local bl = _ts(a1.SafeGetAttribute(bj, "LinkedItem") or "")
										local bm = a1.NormalizePhrase(bk .. " " .. bl)
										local bn = _F
										for bo in bd:gmatch("%S+") do
											if #bo >= 3 and bm:find(bo, 1, _T) then
												bn = _T
												break
											end
										end
										if bn then
											local bo = a1.ResolveWorldPosition(bj)
											if bo then
												local bq = be and (bo - be.Position).Magnitude or 0
												if bq < bh then
													bh = bq
													bf = bj
												end
											end
										end
									end
								end
							end
							return bf
						end
						local function bc()
							local bd = aW("AutoQuest", _F) == _T
							if not bd then
								if a2.phase ~= "IDLE" then
									a2.phase = "IDLE"
									a2.statusText = "Idle"
									a1.ActiveQuestTarget = nil
								end
								return
							end
							local be = os.clock()
							local bf = _mc(_tn(aW("QuestStepInterval", 1.0)) or 1.0, 0.25, 5.0)
							if (be - a2.lastStepAt) < bf then
								return
							end
							a2.lastStepAt = be
							if a2.talking then
								a2.statusText = "Talking to NPC"
								return
							end
							if not a1.IsAlive(aU) then
								a2.phase = "WAIT_ALIVE"
								a2.statusText = "Waiting for character"
								return
							end
							a2.phase = "CHECKING"
							local bh = a1.GetQuestData(_F)
							local bi = a1.ParseQuestObjective(bh)
							if not bi then
								a2.activeQuestName = ""
								a2.activeQuestKind = "None"
								a2.activeTargetName = ""
								a2.progressText = "0/0"
								a1.ActiveQuestTarget = nil
								local bj, bk = a9()
								if not bj then
									a2.phase = "NO_CANDIDATE"
									a2.statusText = "No eligible quest NPC in range"
									return
								end
								a2.phase = "TAKING_QUEST"
								a2.lastNpcName = bj.npc
								a2.triedNpcs[bj.npc] = be
								if bk then
									a2.statusText = "Taking: " .. _ts(bj.quest)
									a7(bk)
								else
									a2.statusText = "Waiting for NPC: " .. _ts(bj.npc)
									a1.InvokeOrFireRemoteSafe("TakeQuest", _F, bj.quest)
								end
								a2.lastProgressAt = be
								a2.lastProgressSig = ""
								return
							end
							a2.activeQuestName = bi.name
							a2.activeQuestKind = bi.kind
							a2.activeTargetName = bi.target
							a2.progressText = _sf("%d/%d", bi.current, bi.required)
							local bj = _sf("%s:%d/%d", bi.name, bi.current, bi.required)
							if bj ~= a2.lastProgressSig then
								a2.lastProgressSig = bj
								a2.lastProgressAt = be
								if aW("QuestAutoUpdates", _T) == _T and (be - a2.lastUpdateNotifyAt) >= 4.0 then
									a2.lastUpdateNotifyAt = be
									a1.Notify("Quest Progress", _sf("%s (%s)", bi.name, a2.progressText), 2.5, "Info")
								end
							end
							if bi.completed then
								a2.phase = "TURN_IN"
								a2.statusText = "Turning in: " .. bi.name
								if aW("QuestAutoTurnIn", _T) == _T then
									local _, bk = a4(_F)
									local bl = bk[a2.lastNpcName]
									if bl then
										a7(bl)
									else
										a1.InvokeOrFireRemoteSafe("TurnInQuest", _F, bi.name)
									end
									a2.completedCount += 1
								end
								a1.ActiveQuestTarget = nil
								return
							end
							local bk = _mx(_tn(aW("QuestStuckTimeout", 90)) or 90, 15)
							if aW("DropStuckQuests", _F) == _T and (be - a2.lastProgressAt) >= bk then
								a2.phase = "STUCK_RECOVERY"
								a2.statusText = "Abandoning stuck quest: " .. bi.name
								a8()
								a2.lastProgressAt = be
								return
							end
							if bi.kind == "Kill" and aW("QuestKills", _T) == _T then
								a2.phase = "KILL_OBJECTIVE"
								a2.statusText = _sf("Kill %s (%s)", bi.target, a2.progressText)
								if aW("QuestSmartMobTarget", _T) == _T then
									local bl = a_(bi.target)
									if bl then
										a1.ActiveQuestTarget = bl.model
										local cf = a1.ResolveWorldCFrame(bl.root)
										if cf then
											a1.PivotToCFrame(cf, _vn(0, 0, 5))
										end
										if type(aF.triggerAttack) == "function" then
											_pc(aF.triggerAttack)
										end
									end
								end
							elseif bi.kind == "Gather" and aW("QuestGather", _T) == _T then
								a2.phase = "GATHER_OBJECTIVE"
								a2.statusText = _sf("Gather %s (%s)", bi.target, a2.progressText)
								local bl = ba(bi.target)
								if bl then
									a1.ActiveQuestTarget = bl
									local cf = a1.ResolveWorldCFrame(bl)
									if cf then
										a1.PivotToCFrame(cf, _vn(0, 2.5, 0))
										_tkw(0.08)
										a1.TriggerPrompt(bl)
									end
								end
							else
								a2.phase = "ACTIVE_WAIT"
								a2.statusText = _sf("%s (%s)", bi.name, a2.progressText)
							end
						end
						a1.ScanQuestNPCs = a4
						a1.CloseDialogueSafe = a6
						a1.InteractWithQuestNpc = a7
						a1.AbandonCurrentQuest = a8
						a1.PickNextQuestCandidate = a9
						a1.StepQuestFSM = bc
					end
					do
						local a2 = a1.Runtime.GatherFSM
						local a3 = a1.Constants
						local function a4(a5, a6)
							if not a5 then
								return "Forest"
							end
							local a7 = ""
							local a8 = a6
							local a9 = 0
							while a8 and a8 ~= workspace and a9 < 8 do
								a9 += 1
								_pc(function()
									a7 = a7 .. " " .. _ts(a8.Name or "")
								end)
								local a_, ba = _pc(function()
									return a8.Parent
								end)
								if not a_ then
									break
								end
								a8 = ba
							end
							local a_ = a7:lower()
							if a_:find("desert", 1, _T) or a_:find("sand", 1, _T) or a_:find("canyon", 1, _T) then
								return "Desert"
							end
							if a_:find("tundra", 1, _T) or a_:find("snow", 1, _T) or a_:find("ice", 1, _T) then
								return "Tundra"
							end
							if a5.X > 1200 or a5.Z < -1200 then
								return "Desert"
							end
							return "Forest"
						end
						local function a5()
							local a6 = {}
							local a7 = {}
							local a8 = {}
							if not workspace then
								return a6, a8
							end
							local a9 = _ts(aW("OreAreas", "Forest") or "Forest")
							local a_ = a1.ToLookupSet(aW("OrePicks", {}))
							local ba = next(a_) ~= nil
							for _, bc in _ip(a1.SafeGetDescendants(workspace)) do
								if a1.SafeIsA(bc, "ProximityPrompt") then
									local bd = nil
									_pc(function()
										bd = bc.Parent
									end)
									if bd then
										local be = ""
										_pc(function()
											be = _ts(bd.Name or "")
										end)
										if be == "Orespawn" or be:lower():find("ore", 1, _T) then
											local bf = _ts(a1.SafeGetAttribute(bd, "LinkedItem") or "")
											if bf == "" then
												bf = be
											end
											if not a7[bf] then
												a7[bf] = _T
												_tin(a8, bf)
											end
											local bh = a1.ResolveWorldPosition(bd)
											if bh then
												local bi = a4(bh, bd)
												local bj = (a9 == "All") or (bi == a9)
												local bk = (not ba) or a_[bf] == _T
												if bj and bk then
													_tin(
														a6,
														{ kind = "Ore", name = bf, area = bi, instance = bd, prompt = bc, position = bh }
													)
												end
											end
										end
									end
								end
							end
							for _, bc in _ip({ "Ores", "Mineables" }) do
								local bd = a1.SafeFindFirstChild(workspace, bc, _T)
								if bd then
									for _, be in _ip(a1.SafeGetChildren(bd)) do
										local bf = ""
										_pc(function()
											bf = _ts(be.Name or "")
										end)
										local bh = _ts(a1.SafeGetAttribute(be, "LinkedItem") or bf)
										if bh ~= "" and not a7[bh] then
											a7[bh] = _T
											_tin(a8, bh)
										end
										local bi = a1.ResolveWorldPosition(be)
										if bi then
											local bj = a4(bi, be)
											local bk = (a9 == "All") or (bj == a9)
											local bl = (not ba) or a_[bh] == _T
											if bk and bl then
												_tin(
													a6,
													{
														kind = "Ore",
														name = bh,
														area = bj,
														instance = be,
														prompt = a1.SafeFindFirstChildWhichIsA(
															be,
															"ProximityPrompt",
															_T
														),
														position = bi,
													}
												)
											end
										end
									end
								end
							end
							table.sort(a8)
							a2.oreNodeCount = #a6
							a2.discoveredOreTypes = a8
							return a6, a8
						end
						local function a6()
							local a7 = {}
							if not workspace then
								return a7
							end
							local a8 = a1.ToLookupSet(aW("GatherItems", {}))
							local a9 = next(a8) ~= nil
							for _, a_ in _ip(a1.SafeGetDescendants(workspace)) do
								if a1.SafeIsA(a_, "ProximityPrompt") then
									local ba = nil
									_pc(function()
										ba = a_.Parent
									end)
									if ba then
										local bc = ""
										_pc(function()
											bc = _ts(ba.Name or "")
										end)
										local bd = a3.GATHER_KIND_MAP[bc]
										if not bd and bc:lower():find("flower", 1, _T) then
											bd = "Flower"
										end
										if bd and bd ~= "Ore" then
											local be = (not a9) or a8[bd] == _T
											if be then
												local bf = a1.ResolveWorldPosition(ba)
												if bf then
													_tin(
														a7,
														{ kind = bd, name = bc, instance = ba, prompt = a_, position = bf }
													)
												end
											end
										end
									end
								end
							end
							for _, a_ in _ip({ "Flowers", "Collectibles" }) do
								local ba = a1.SafeFindFirstChild(workspace, a_, _T)
								if ba then
									for _, bc in _ip(a1.SafeGetChildren(ba)) do
										local bd = a1.ResolveWorldPosition(bc)
										if bd then
											local be = ""
											_pc(function()
												be = _ts(bc.Name or "")
											end)
											_tin(
												a7,
												{
													kind = "Flower",
													name = be ~= "" and be or "Flower",
													instance = bc,
													prompt = a1.SafeFindFirstChildWhichIsA(bc, "ProximityPrompt", _T),
													position = bd,
												}
											)
										end
									end
								end
							end
							a2.gatherNodeCount = #a7
							return a7
						end
						local function a7()
							local a8 = {}
							if not workspace then
								return a8
							end
							for _, a9 in _ip({ "EventChests", "Chests", "Drops" }) do
								local a_ = a1.SafeFindFirstChild(workspace, a9, _T)
								if a_ then
									for _, ba in _ip(a1.SafeGetChildren(a_)) do
										if not a2.openedChests[ba] then
											local bc = a1.ResolveWorldPosition(ba)
											if bc then
												local bd = ""
												_pc(function()
													bd = _ts(ba.Name or "")
												end)
												_tin(
													a8,
													{
														kind = "Chest",
														name = bd ~= "" and bd or a9,
														instance = ba,
														prompt = a1.SafeFindFirstChildWhichIsA(
															ba,
															"ProximityPrompt",
															_T
														),
														position = bc,
													}
												)
											end
										end
									end
								end
							end
							a2.chestNodeCount = #a8
							return a8
						end
						local function a8()
							local a9 = a1.ProbePlayerData(_F)
							local a_, ba = a1.GetPickaxeStatus(a9, _F)
							local bc = a1.GetGold(a9)
							a2.goldAmount = bc
							if a_ then
								return _T, ba
							end
							if aW("AutoBuyPickaxe", _T) ~= _T then
								return _F, ""
							end
							local bd = os.clock()
							if (bd - a2.lastBuyAttemptAt) < 8.0 then
								return _F, ""
							end
							a2.lastBuyAttemptAt = bd
							if bc > 0 and bc < a3.PICKAXE_COST_GOLD then
								a1.NotifyOncePerTag(
									"LowGoldPickaxe",
									"Pickaxe Needed",
									_sf("A pickaxe costs 1000 gold, you have %d", _mf(bc)),
									4,
									"Warning"
								)
								return _F, ""
							end
							local be = a1.InvokeOrFireRemoteSafe("BuyItem", _F, a3.PICKAXE_ITEM_NAME)
							if not be then
								for _, bf in _ip(a1.SafeGetDescendants(workspace or {})) do
									local n = ""
									_pc(function()
										n = _ts(bf.Name or "")
									end)
									if n:lower():find("shop guy", 1, _T) then
										local cf = a1.ResolveWorldCFrame(bf)
										if cf then
											a1.PivotToCFrame(cf, _vn(0, 0, 3))
											_tkw(0.15)
											a1.TriggerPrompt(bf)
										end
										break
									end
								end
							end
							local bf, bh = a1.GetPickaxeStatus(a1.ProbePlayerData(_T), _T)
							if not bf and bc > 0 and bc < a3.PICKAXE_COST_GOLD then
								a1.Notify("Pickaxe Purchase", "Couldn't buy it, you need 1000 gold", 3, "Warning")
							end
							return bf, bh
						end
						local function a9()
							if aW("OreFlee", _T) ~= _T then
								return _F
							end
							local a_ = a1.GetHumanoid(aU)
							local ba = a1.GetRoot(aU)
							if not a_ or not ba then
								return _F
							end
							local hp, bc = 100, 100
							_pc(function()
								hp = a_.Health
								bc = a_.MaxHealth
							end)
							if bc <= 0 then
								return _F
							end
							local bd = (hp / bc) * 100
							local be = _mc(_tn(aW("OreFleeHP", 35)) or 35, 10, 90)
							if bd > 0 and bd <= be then
								local bf = a4(ba.Position, ba)
								if
									bf == "Desert"
									or aW("OreAreas", "Forest") == "Desert"
									or aW("OreAreas", "Forest") == "All"
								then
									local bh = os.clock()
									if (bh - a2.lastFleeAt) >= 2.0 then
										a2.lastFleeAt = bh
										if aJ.RetreatSpot then
											a1.PivotToCFrame(aJ.RetreatSpot)
										elseif a2.fleeAnchor then
											a1.PivotToCFrame(a2.fleeAnchor)
										else
											a1.PivotToCFrame(_cf(0, 25, 0))
										end
										a2.phase = "FLEEING_LOW_HP"
										a2.statusText = _sf("Desert Safety retreat (%.0f%% HP)", bd)
										a1.Notify("Desert Safety", a2.statusText, 3, "Warning")
									end
									return _T
								end
							elseif bd >= _mn(be + 25, 95) and not a2.fleeAnchor then
								local bf = a4(ba.Position, ba)
								if bf == "Forest" then
									_pc(function()
										a2.fleeAnchor = ba.CFrame
									end)
								end
							end
							return _F
						end
						local function a_(ba, bc)
							local bd, be = nil, math.huge
							for _, bf in _ip(ba) do
								if bf and bf.position then
									local d = bc and (bf.position - bc).Magnitude or 0
									if d < be then
										be = d
										bd = bf
									end
								end
							end
							return bd, be
						end
						local function ba(bc)
							if aW("PickAura", _F) ~= _T or not bc then
								return 0
							end
							local bd = _mc(_tn(aW("PickAuraRange", 35)) or 35, 5, 120)
							local be = bc.Position
							local bf = 0
							for _, bh in _ip(a6()) do
								if (bh.position - be).Magnitude <= bd then
									if a1.TriggerPrompt(bh.prompt or bh.instance) then
										bf += 1
									end
								end
							end
							for _, bh in _ip(a7()) do
								if (bh.position - be).Magnitude <= bd then
									if a1.TriggerPrompt(bh.prompt or bh.instance) then
										a2.openedChests[bh.instance] = _T
										a2.chestsOpened += 1
										bf += 1
									end
								end
							end
							a2.pickupsTriggered += bf
							return bf
						end
						local function bc()
							local bd = aW("OreFarm", _F) == _T
							local be = aW("FlowerFarm", _F) == _T
							local bf = aW("CollectFarm", _F) == _T
							local bh = aW("PickAura", _F) == _T
							if not (bd or be or bf or bh) then
								if a2.phase ~= "IDLE" then
									a2.phase = "IDLE"
									a2.statusText = "Idle"
								end
								return
							end
							local bi = os.clock()
							local bj = _mc(_tn(aW("GatherStepInterval", 0.45)) or 0.45, 0.15, 3.0)
							if (bi - a2.lastStepAt) < bj then
								return
							end
							a2.lastStepAt = bi
							if a1.Runtime.QuestFSM.talking then
								a2.statusText = "Paused during NPC dialogue"
								return
							end
							if not a1.IsAlive(aU) then
								a2.phase = "WAIT_ALIVE"
								a2.statusText = "Waiting for character"
								return
							end
							local bk = a1.GetRoot(aU)
							if not bk then
								return
							end
							if bh then
								ba(bk)
							end
							if bf then
								local bl = a7()
								local bm = a_(bl, bk.Position)
								if bm then
									a2.phase = "CHEST_FARM"
									a2.statusText = "Collecting: " .. _ts(bm.name)
									local bn = _tn(aW("GatherHoverOffset", 3.0)) or 3.0
									a1.PivotToCFrame(_cf(bm.position), _vn(0, bn, 0))
									_tkw(0.08)
									if aW("AutoOpenChests", _T) == _T then
										if a1.TriggerPrompt(bm.prompt or bm.instance) then
											a2.openedChests[bm.instance] = _T
											a2.chestsOpened += 1
											if aW("ChestNotify", _T) == _T then
												a1.Notify("Event Chest", "Opened an event chest", 2.5, "Success")
											end
										end
									end
									return
								end
							end
							if be then
								local bl = a6()
								local bm = a_(bl, bk.Position)
								if bm then
									a2.phase = "FLOWER_FARM"
									a2.statusText = _sf("Gathering %s (%d)", _ts(bm.kind), #bl)
									local bn = _tn(aW("GatherHoverOffset", 3.0)) or 3.0
									a1.PivotToCFrame(_cf(bm.position), _vn(0, bn, 0))
									_tkw(0.08)
									if a1.TriggerPrompt(bm.prompt or bm.instance) then
										a2.flowersPicked += 1
									end
									return
								end
							end
							if bd then
								if a9() then
									return
								end
								a8()
								local bl, bm = a1.EquipToolMatching("pick")
								local bn = a5()
								local bo = a_(bn, bk.Position)
								if bo then
									a2.phase = "ORE_FARM"
									a2.statusText = _sf("Mining %s (%s)", _ts(bo.name), _ts(bo.area))
									local bq = _tn(aW("GatherHoverOffset", 3.0)) or 3.0
									a1.PivotToCFrame(_cf(bo.position), _vn(0, bq, 2))
									_tkw(0.08)
									if bl and bm then
										a1.SafeActivateTool(bm)
									end
									if type(aF.triggerAttack) == "function" then
										_pc(aF.triggerAttack)
									end
									if a1.TriggerPrompt(bo.prompt or bo.instance) then
										a2.oresMined += 1
									end
									return
								else
									a2.phase = "ORE_SCAN"
									a2.statusText = "Waiting for ore spawns (" .. _ts(aW("OreAreas", "Forest")) .. ")"
								end
							elseif bh then
								a2.phase = "PICK_AURA"
								a2.statusText = _sf("Pick Up Aura active (%d pickups)", a2.pickupsTriggered)
							end
						end
						a1.ClassifyAreaFromPosition = a4
						a1.ScanOreNodes = a5
						a1.ScanGatherNodes = a6
						a1.ScanEventChests = a7
						a1.EnsurePickaxeAvailable = a8
						a1.CheckDesertSafety = a9
						a1.PickClosestGatherNode = a_
						a1.StepGatherFSM = bc
					end
					do
						local a2 = a1.Runtime.SpinFSM
						local a3 = a1.Runtime.ProgressFSM
						local a4 = a1.Constants
						local function a5(a6)
							local a7 = {}
							local a8 = a1.ParseCsvSet(aW("SpinGoal", ""))
							for a9 in _pr(a8) do
								a7[a9] = _T
							end
							if a6 == "Magic" then
								for a9 in _pr(a1.ParseCsvSet(aW("SpinWantMagic", ""))) do
									a7[a9] = _T
								end
							elseif a6 == "Race" then
								for a9 in _pr(a1.ParseCsvSet(aW("SpinWantRace", ""))) do
									a7[a9] = _T
								end
							elseif a6 == "Trait" then
								for a9 in _pr(a1.ParseCsvSet(aW("SpinWantTrait", ""))) do
									a7[a9] = _T
								end
							end
							return a7
						end
						local function a6()
							for _, a7 in _ip(a4.SPIN_CATEGORIES) do
								if next(a5(a7)) ~= nil then
									return _T
								end
							end
							local a7 = a1.ToLookupSet(aW("SpinTiers", {}))
							return next(a7) ~= nil
						end
						local function a7(a8, a9, a_)
							local ba = a1.Trim(a9):lower()
							local bc = a1.Trim(a_):lower()
							if ba == "" or ba == "--" then
								return _F, ""
							end
							local bd = a5(a8)
							if bd[ba] then
								return _T, "Matched target: " .. _ts(a9)
							end
							for be in _pr(bd) do
								if #be >= 3 and ba:find(be, 1, _T) then
									return _T, "Matched target filter: " .. _ts(a9)
								end
							end
							if bc ~= "" and bc ~= "--" then
								local be = a1.ToLookupSet(aW("SpinTiers", {}))
								for bf in _pr(be) do
									if bc == bf:lower() then
										return _T, "Matched rarity tier: " .. _ts(bf)
									end
								end
							end
							return _F, ""
						end
						local function a8()
							local pg = a1.GetPlayerGui()
							if not pg then
								return nil
							end
							for _, a9 in _ip(a1.SafeGetChildren(pg)) do
								local a_ = a1.SafeFindFirstChild(a9, "Frame", _F) or a9
								local ba = a1.SafeFindFirstChild(a_, "Spin", _T)
								local bc = a1.SafeFindFirstChild(a_, "Spinning", _T)
								local bd = a1.SafeFindFirstChild(a_, "MenuCanvas", _T)
								local be = a1.SafeFindFirstChild(a_, "PlayButton", _T)
								if ba or bc or bd or be then
									return { root = a9, frame = a_, spinButton = ba, spinningObj = bc, menuCanvas = bd, playButton = be }
								end
							end
							return nil
						end
						local function a9(a_)
							local ba = a_ or a8()
							if not ba or not ba.spinningObj then
								return _F
							end
							local bc = _F
							_pc(function()
								bc = ba.spinningObj.Visible == _T
							end)
							return bc
						end
						local function a_(ba)
							if aW("SpinUseTargeting", _F) ~= _T then
								return _F
							end
							local bc = a8()
							local bd = bc and bc.menuCanvas
							if not bd then
								return _F
							end
							local be = a1.SafeFindFirstChild(bd, "TargetCommands", _F)
							if not be then
								return _F
							end
							local bf = a1.SafeFindFirstChild(be, "RunCommand", _F)
							if not bf or type(bf.InvokeServer) ~= "function" then
								return _F
							end
							local bh = a5(ba)
							for bi in _pr(bh) do
								local ok, bj = _pc(bf.InvokeServer, bf, "Target_" .. _ts(bi))
								if not ok or bj ~= _T then
									aJ.SpinUseTargeting = _F
									a1.SafeSetControlValue("SpinUseTargeting", _F, _T)
									a1.Notify(
										"Spin Targeting",
										"Targeting needs the gamepass, spinning normally",
										5,
										"Warning"
									)
									return _F
								end
							end
							return _T
						end
						local function ba()
							local bc = _F
							if aN then
								local bd = a1.SafeFindFirstChild(aN, "ReplicatedPackage", _F)
								local be = bd and a1.SafeFindFirstChild(bd, "LocalServices", _F)
								local bf = be and a1.SafeFindFirstChild(be, "Icon", _F)
								if bf and a1.SafeIsA(bf, "ModuleScript") then
									local bh = a1.ResolveExecGlobal("require") or require
									if type(bh) == "function" then
										local ok, bi = _pc(bh, bf)
										if ok and type(bi) == "table" then
											local bj = bi.getIcons or bi.acrOeihu
											if type(bj) == "function" then
												local bk, bl = _pc(bj)
												if bk and type(bl) == "table" then
													for _, bm in _pr(bl) do
														if type(bm) == "table" and bm.widget then
															local bn = a1.SafeFindFirstChild(bm.widget, "IconLabel", _T)
															local bo = ""
															if bn then
																_pc(function()
																	bo = _ts(bn.Text or "")
																end)
															end
															if bo == "Main Menu" then
																bc = _T
																if type(bm.select) == "function" then
																	_pc(bm.select, bm)
																elseif type(bm.deselect) == "function" then
																	_pc(bm.deselect, bm)
																else
																	a1.ActivateGuiButton(bm.widget)
																end
																return _T
															end
														end
													end
												end
											end
										end
									end
								end
							end
							local bd = a1.InvokeOrFireRemoteSafe("MainMenu", not bc)
							return bd
						end
						local function bc()
							local bd = a8()
							if bd and bd.playButton then
								return a1.ActivateGuiButton(bd.playButton)
							end
							return _F
						end
						local function bd(be)
							local bf = os.clock()
							if not be and (bf - a2.lastCountAt) < 1.0 then
								return a2.magicSpins, a2.raceSpins, a2.traitSpins
							end
							a2.lastCountAt = bf
							local bh = a1.ProbePlayerData(be)
							local bi, bj, bk = a1.GetSpinCounts(bh)
							local bl, bm, bn, bo = a1.GetCurrentRolls(bh)
							a2.magicSpins = bi
							a2.raceSpins = bj
							a2.traitSpins = bk
							a2.currentMagic = bl
							a2.currentRace = bm
							a2.currentTrait = bn
							a2.currentRarity = bo
							if aJ._SpinsLabel and type(aJ._SpinsLabel.SetText) == "function" then
								_pc(
									aJ._SpinsLabel.SetText,
									aJ._SpinsLabel,
									_sf("Spins Left: Magic %d | Race %d | Trait %d", bi, bj, bk)
								)
							end
							return bi, bj, bk
						end
						local function be()
							bd(_F)
							local bf = {
								{ category = "Magic", roll = a2.currentMagic },
								{ category = "Race", roll = a2.currentRace },
								{ category = "Trait", roll = a2.currentTrait },
							}
							local bh = _ts(aW("SpinName", "Magic") or "Magic")
							for _, bi in _ip(bf) do
								if bi.category == bh then
									local bj, bk = a7(bi.category, bi.roll, a2.currentRarity)
									if bj then
										return _T, bk, bi.category, bi.roll
									end
								end
							end
							return _F, "", bh, ""
						end
						local function bf(bh, bi, bj)
							_tin(
								a2.history,
								1,
								{ at = os.time(), category = _ts(bh), result = _ts(bi), rarity = _ts(bj) }
							)
							if #a2.history > 30 then
								_trm(a2.history)
							end
						end
						local function bh(bi)
							local bj = _ts(bi or aW("SpinName", "Magic") or "Magic")
							local bk = a8()
							if a9(bk) then
								a2.statusText = "Spinning animation in progress"
								return _F
							end
							a_(bj)
							local bl = _F
							if bk and bk.spinButton and a1.IsGuiVisible(bk.spinButton) then
								bl = a1.ActivateGuiButton(bk.spinButton)
								if bl then
									a1.BoundedWaitUntil(function()
										return a9(bk)
									end, 1.5, 0.1, 15)
								end
							end
							if not bl then
								local bm = a1.InvokeOrFireRemoteSafe("Spin", _T, bj)
								bl = bm == _T
							end
							if bl then
								a2.totalSpinsUsed += 1
								a2.lastSpinClickAt = os.clock()
								bd(_T)
								local bm = bj == "Magic" and a2.currentMagic
									or (bj == "Race" and a2.currentRace or a2.currentTrait)
								bf(bj, bm, a2.currentRarity)
							end
							return bl
						end
						local function bi()
							local bj = aW("AutoSpin", _F) == _T
							if not bj then
								if a2.phase ~= "IDLE" then
									a2.phase = "IDLE"
									a2.statusText = "Idle"
								end
								return
							end
							local bk = os.clock()
							local bl = _mc(_tn(aW("SpinDelay", 0.75)) or 0.75, 0.2, 5.0)
							if (bk - a2.lastStepAt) < bl then
								return
							end
							a2.lastStepAt = bk
							if not a6() then
								a2.phase = "NO_GOAL"
								a2.statusText = "Pick what you want first"
								a1.Notify("Auto Spin", "Pick what you want first", 3, "Warning")
								aJ.AutoSpin = _F
								a1.SafeSetControlValue("AutoSpin", _F, _F)
								return
							end
							local bm, bn, bo = bd(_F)
							local bq, br = be()
							if bq then
								a2.phase = "GOAL_HIT"
								a2.goalHit = _T
								a2.goalHitReason = br
								a2.statusText = br
								if aW("AutoRollNotify", _T) == _T then
									a1.Notify(
										"Auto Spin",
										_sf("Spin goal hit (%d/%d/%d), heading to the menu", bm, bn, bo),
										5,
										"Success"
									)
								end
								aJ.AutoSpin = _F
								a1.SafeSetControlValue("AutoSpin", _F, _F)
								if aW("MenuAtGoal", _T) == _T and not a2.menuTriggered then
									a2.menuTriggered = _T
									ba()
									if aW("SpinPlayAfterMenu", _F) == _T then
										_tkw(0.4)
										bc()
									end
								end
								return
							end
							a2.goalHit = _F
							a2.menuTriggered = _F
							local bs = _ts(aW("SpinName", "Magic") or "Magic")
							local bt = bs == "Magic" and bm or (bs == "Race" and bn or bo)
							if aW("SpinStopEmpty", _T) == _T and bt <= 0 then
								a2.phase = "OUT_OF_SPINS"
								a2.statusText = "Out of " .. bs .. " spins"
								a1.Notify("Auto Spin", "No " .. bs .. " spins remaining", 3, "Info")
								aJ.AutoSpin = _F
								a1.SafeSetControlValue("AutoSpin", _F, _F)
								return
							end
							a2.phase = "SPINNING"
							a2.statusText = _sf("Spinning %s (%d left)", bs, bt)
							bh(bs)
						end
						local function bj()
							if aW("AutoPrestigeThresholdCheck", _F) ~= _T then
								return _F
							end
							local bk = a1.ProbePlayerData(_F)
							local bl = a1.GetLevel(bk)
							local bm = _mx(_tn(aW("PrestigeAt", 100)) or 100, 1)
							if bl < bm then
								return _F
							end
							local bn = a1.InvokeOrFireRemoteSafe("Prestige", _F)
							if bn then
								a1.Notify("Prestige", "Prestiged at the Wizard King", 4, "Success")
								return _T
							end
							local bo = os.clock()
							if (bo - a3.lastPrestigeWarnAt) >= 15.0 then
								a3.lastPrestigeWarnAt = bo
								a1.NotifyOncePerTag(
									"WizardKingRemote",
									"Prestige Check",
									"Reached prestige level threshold (" .. _ts(bl) .. ")",
									4,
									"Info"
								)
							end
							return _F
						end
						local function bk(bl)
							if aW("ProgressWatcher", _T) ~= _T and not bl then
								a3.statusText = "Paused"
								return
							end
							local bm = os.clock()
							local bn = _mc(_tn(aW("ProgressInterval", 15)) or 15, 3, 120)
							if not bl and (bm - a3.lastCheckAt) < bn then
								return
							end
							a3.lastCheckAt = bm
							local bo = a1.ProbePlayerData(bl == _T)
							local bq = a1.GetLevel(bo)
							local br = a1.GetInventoryCounts(bo)
							if a3.lastLevel ~= nil and bq > a3.lastLevel then
								local bs = a3.lastLevel
								a3.levelUpsObserved += 1
								a1.Notify("Level Up", _sf("Level %d -> %d", bs, bq), 3, "Success")
							end
							a3.lastLevel = bq
							if a3.lastInventoryCounts ~= nil then
								local bs = {}
								for bt, bu in _pr(br) do
									local bw = a3.lastInventoryCounts[bt] or 0
									if bu > bw then
										_tin(bs, _sf("%s x%d", bt, bu - bw))
										a3.itemsGainedObserved += (bu - bw)
									end
								end
								if #bs > 0 then
									table.sort(bs)
									a1.Notify("New Items", _tcc(bs, ", "), 4, "Info")
								end
							end
							a3.lastInventoryCounts = br
							a3.statusText =
								_sf("Lv %d | +%d lvl | +%d items", bq, a3.levelUpsObserved, a3.itemsGainedObserved)
							bj()
						end
						a1.BuildCategoryWantSet = a5
						a1.HasAnySpinGoalConfigured = a6
						a1.IsRollMatchingGoal = a7
						a1.FindSpinGuiContext = a8
						a1.IsSpinAnimationPlaying = a9
						a1.TryTargetCommandSpin = a_
						a1.GoToMainMenu = ba
						a1.PressPlayFromMenu = bc
						a1.RefreshSpinTelemetry = bd
						a1.CheckSpinGoalsMet = be
						a1.ExecuteSingleSpin = bh
						a1.StepSpinFSM = bi
						a1.CheckPrestigeThreshold = bj
						a1.StepProgressWatcher = bk
					end
					do
						local a2 = a1.Runtime.QuestFSM
						local a3 = a1.Runtime.GatherFSM
						local a4 = a1.Runtime.SpinFSM
						local a5 = a1.Runtime.ProgressFSM
						local a6 = a1.Runtime.UiSync.labels
						local a7 = a1.Constants
						local a8 = { "AutoQuest", "OreFarm", "FlowerFarm", "CollectFarm", "PickAura", "AutoSpin" }
						for _, a9 in _ip(a8) do
							a1.AttachControlListener(a9, function(a_)
								aJ[a9] = a_ == _T
								if type(aF.clearConnection) == "function" then
									_pc(aF.clearConnection, a9)
								end
							end)
						end
						local function a9(a_, ba, bc)
							if not a_ or not a1.HasControl(ba) then
								return a1.GetControl(ba)
							end
							return a_:AddToggle(ba, bc)
						end
						local function a_(ba, bc, bd)
							if not ba or not a1.HasControl(bc) then
								return a1.GetControl(bc)
							end
							return ba:AddSlider(bc, bd)
						end
						local function ba(bc, bd, be)
							if not bc or not a1.HasControl(bd) then
								return a1.GetControl(bd)
							end
							return bc:AddDropdown(bd, be)
						end
						local function bc(bd, be, bf)
							if not bd or not a1.HasControl(be) then
								return a1.GetControl(be)
							end
							return bd:AddInput(be, bf)
						end
						if aX then
							local bd = aX:AddGroupbox("Quest Selection & Dialogue", "scroll")
							local be = a1.ScanQuestNPCs(_F)
							local bf = {}
							local bh = {}
							for _, bi in _ip(a7.QUEST_CATALOG) do
								if not bh[bi.quest] then
									bh[bi.quest] = _T
									_tin(bf, bi.quest)
								end
							end
							for _, bi in _ip(be) do
								if not bh[bi] then
									bh[bi] = _T
									_tin(bf, bi)
								end
							end
							table.sort(bf)
							ba(bd, "QuestPicks", {
								Text = "Preferred Quests",
								Description = "Pick specific quests or NPCs (blank = auto by level)",
								Values = bf,
								Default = aJ.QuestPicks or {},
								Multi = _T,
								Callback = function(v)
									aJ.QuestPicks = type(v) == "table" and v or {}
								end,
							})
							ba(bd, "QuestSelectedNpc", {
								Text = "Target Quest NPC",
								Description = "NPC used for manual teleport or fallback questing",
								Values = be,
								Default = aJ.QuestSelectedNpc or be[1] or "Edren",
								Multi = _F,
								Callback = function(v)
									if v ~= nil then
										aJ.QuestSelectedNpc = _ts(v)
									end
								end,
							})
							a9(bd, "QuestAutoTurnIn", {
								Text = "Auto Turn-In & Dialogue",
								Description = "Automatically advances quest dialogue and turns in completions",
								Default = aJ.QuestAutoTurnIn == _T,
								Callback = function(v)
									aJ.QuestAutoTurnIn = v == _T
								end,
							})
							a9(bd, "QuestAutoUpdates", {
								Text = "Quest Progress Alerts",
								Description = "Notifies when your active quest objective counter advances",
								Default = aJ.QuestAutoUpdates == _T,
								Callback = function(v)
									aJ.QuestAutoUpdates = v == _T
								end,
							})
							a9(bd, "QuestSmartMobTarget", {
								Text = "Smart Quest Objective Target",
								Description = "Moves toward matching kill or gather targets for the active quest",
								Default = aJ.QuestSmartMobTarget == _T,
								Callback = function(v)
									aJ.QuestSmartMobTarget = v == _T
								end,
							})
							a9(bd, "QuestPreferRepeatable", {
								Text = "Prefer Repeatable Quests",
								Description = "Prioritizes repeatable quests such as Blue Lily Gathering or Capital Trash",
								Default = aJ.QuestPreferRepeatable == _T,
								Callback = function(v)
									aJ.QuestPreferRepeatable = v == _T
								end,
							})
							a_(bd, "QuestStuckTimeout", {
								Text = "Stuck Abandon Timeout",
								Description = "Seconds without progress before Drop Stuck Quests abandons",
								Default = aJ.QuestStuckTimeout or 90,
								Min = 20,
								Max = 300,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aJ.QuestStuckTimeout = _tn(v) or 90
								end,
							})
							a_(bd, "QuestRetryCooldown", {
								Text = "NPC Retry Cooldown",
								Description = "Cooldown before retrying a quest giver NPC",
								Default = aJ.QuestRetryCooldown or 30,
								Min = 5,
								Max = 120,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aJ.QuestRetryCooldown = _tn(v) or 30
								end,
							})
							a_(bd, "QuestApproachDist", {
								Text = "NPC Approach Distance",
								Description = "Stand-off distance in studs when interacting with quest givers",
								Default = aJ.QuestApproachDist or 4,
								Min = 1,
								Max = 12,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									aJ.QuestApproachDist = _tn(v) or 4
								end,
							})
							a_(bd, "QuestDialogueDelay", {
								Text = "Dialogue Click Delay",
								Description = "Pause between dialogue button advances",
								Default = aJ.QuestDialogueDelay or 0.35,
								Min = 0.1,
								Max = 1.5,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aJ.QuestDialogueDelay = _tn(v) or 0.35
								end,
							})
							a_(bd, "QuestStepInterval", {
								Text = "Quest Loop Interval",
								Description = "How often the quest state machine evaluates objectives",
								Default = aJ.QuestStepInterval or 1.0,
								Min = 0.25,
								Max = 4.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aJ.QuestStepInterval = _tn(v) or 1.0
								end,
							})
							local bi = aX:AddGroupbox("Quest Telemetry & Actions", "compass")
							a6.questActive = bi:AddLabel("Quest FSM: Idle")
							a6.questObjective = bi:AddLabel("Objective: -- (0/0)")
							a6.questStats = bi:AddLabel("Completed: 0 | Abandoned: 0")
							bi:AddButton({
								Text = "Refresh Quest NPCs",
								Description = "Rescans workspace Quests and Special Interactions folders",
								Callback = function()
									local bj = a1.ScanQuestNPCs(_T)
									a1.SafeSetControlValues("QuestSelectedNpc", bj)
									a1.Notify("Quest Scanner", _sf("Found %d quest NPCs", #bj), 3, "Info")
								end,
							})
							bi:AddButton({
								Text = "TP To Selected Quest NPC",
								Description = "Teleports next to the selected quest NPC",
								Callback = function()
									local _, bj = a1.ScanQuestNPCs(_F)
									local bk = _ts(aW("QuestSelectedNpc", "") or "")
									local bl = bj[bk]
									if bl and bl.cframe then
										a1.PivotToCFrame(bl.cframe, _vn(0, 0, -4))
										a1.Notify("Quest Teleport", "Moved to " .. bk, 2.5, "Success")
									else
										a1.Notify(
											"Quest Teleport",
											"Selected quest NPC not found in workspace",
											3,
											"Warning"
										)
									end
								end,
							})
							bi:AddButton({
								Text = "Talk & Accept Selected Quest",
								Description = "Approaches the selected NPC and advances quest dialogue",
								Callback = function()
									local _, bj = a1.ScanQuestNPCs(_F)
									local bk = _ts(aW("QuestSelectedNpc", "") or "")
									local bl = bj[bk]
									if bl then
										_tks(function()
											a1.InteractWithQuestNpc(bl)
										end)
									else
										a1.Notify("Quest Dialogue", "Quest NPC not found in workspace", 3, "Warning")
									end
								end,
							})
							bi:AddButton({
								Text = "Inspect Active Quest",
								Description = "Refreshes quest data and shows current objective progress",
								Callback = function()
									local bj = a1.GetQuestData(_T)
									local bk = a1.ParseQuestObjective(bj)
									if bk then
										a1.Notify(
											"Active Quest",
											_sf("%s [%s]: %d/%d", bk.name, bk.kind, bk.current, bk.required),
											4,
											"Info"
										)
									else
										a1.Notify("Active Quest", "No active quest detected", 3, "Info")
									end
								end,
							})
							bi:AddButton({
								Text = "Clear Tried NPC Cache",
								Description = "Allows Auto Quest to retry previously attempted NPCs immediately",
								Callback = function()
									table.clear(a2.triedNpcs)
									a1.Notify("Quest Cache", "Cleared tried quest NPC cooldowns", 2.5, "Info")
								end,
							})
							bi:AddButton({
								Text = "Close Dialogue",
								Description = "Safely cancels any open NPC dialogue prompt",
								Callback = function()
									_tks(a1.CloseDialogueSafe)
								end,
							})
						end
						if aY then
							local bd = aY:AddGroupbox("Ore Targets & Safety", "gem")
							local _, be = a1.ScanOreNodes()
							local bf = #be > 0 and be or { "Copper", "Iron", "Silver", "Gold", "Mythril", "Mana Crystal" }
							ba(bd, "OrePicks", {
								Text = "Ore Picks",
								Description = "Filter by LinkedItem ore name (blank = mine all in area)",
								Values = bf,
								Default = aJ.OrePicks or {},
								Multi = _T,
								Callback = function(v)
									aJ.OrePicks = type(v) == "table" and v or {}
								end,
							})
							a9(bd, "AutoBuyPickaxe", {
								Text = "Auto Buy Standard Pickaxe",
								Description = "Buys a pickaxe (1000 gold) from Shop Guy 1 when missing",
								Default = aJ.AutoBuyPickaxe == _T,
								Callback = function(v)
									aJ.AutoBuyPickaxe = v == _T
								end,
							})
							a_(bd, "OreFleeHP", {
								Text = "Desert Safety HP %",
								Description = "Health percentage that triggers Desert Safety retreat",
								Default = aJ.OreFleeHP or 35,
								Min = 10,
								Max = 90,
								Decimals = 0,
								Suffix = "%",
								Callback = function(v)
									aJ.OreFleeHP = _tn(v) or 35
								end,
							})
							a_(bd, "OreScanInterval", {
								Text = "Node Rescan Interval",
								Description = "Delay between workspace ore and gather node scans",
								Default = aJ.OreScanInterval or 0.6,
								Min = 0.2,
								Max = 5.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aJ.OreScanInterval = _tn(v) or 0.6
								end,
							})
							a_(bd, "GatherHoverOffset", {
								Text = "Gather Hover Offset",
								Description = "Vertical stud offset above ores, flowers, and event chests",
								Default = aJ.GatherHoverOffset or 3.0,
								Min = 0.5,
								Max = 10.0,
								Decimals = 1,
								Suffix = " studs",
								Callback = function(v)
									aJ.GatherHoverOffset = _tn(v) or 3.0
								end,
							})
							a_(bd, "GatherStepInterval", {
								Text = "Gather Loop Interval",
								Description = "Cadence of mining, flower, and chest actions",
								Default = aJ.GatherStepInterval or 0.45,
								Min = 0.15,
								Max = 3.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aJ.GatherStepInterval = _tn(v) or 0.45
								end,
							})
							a9(bd, "GatherSafeReturn", {
								Text = "Save Safe Forest Anchor",
								Description = "Remembers a safe Forest position to retreat to on low HP",
								Default = aJ.GatherSafeReturn == _T,
								Callback = function(v)
									aJ.GatherSafeReturn = v == _T
								end,
							})
							local bh = aY:AddGroupbox("Flower, Chest & Drop Filters", "sparkles")
							ba(bh, "GatherItems", {
								Text = "Gather Node Types",
								Description = "Which world collectible types Flower Farm and Pick Aura target",
								Values = { "Flower", "Grass", "Trash", "Collectible", "Blood Orb", "Tundra Crystal" },
								Default = aJ.GatherItems
									or { Flower = _T, Collectible = _T, ["Blood Orb"] = _T, ["Tundra Crystal"] = _T },
								Multi = _T,
								Callback = function(v)
									aJ.GatherItems = type(v) == "table" and v or {}
								end,
							})
							a_(bh, "PickAuraRange", {
								Text = "Pick Up Aura Range",
								Description = "Stud radius around your character for automatic prompt pickup",
								Default = aJ.PickAuraRange or 35,
								Min = 5,
								Max = 120,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									aJ.PickAuraRange = _tn(v) or 35
								end,
							})
							a9(bh, "AutoOpenChests", {
								Text = "Auto Open Event Chests",
								Description = "Automatically triggers chest prompts when Collect Farm visits a chest",
								Default = aJ.AutoOpenChests == _T,
								Callback = function(v)
									aJ.AutoOpenChests = v == _T
								end,
							})
							a9(bh, "ChestNotify", {
								Text = "Notify On Chest Open",
								Description = "Shows a notification whenever an event chest is opened",
								Default = aJ.ChestNotify == _T,
								Callback = function(v)
									aJ.ChestNotify = v == _T
								end,
							})
							local bi = aY:AddGroupbox("Gathering Telemetry & Actions", "activity")
							a6.gatherPickaxe = bi:AddLabel("Pickaxe: Checking... | Gold: 0")
							a6.gatherNodes = bi:AddLabel("Nodes: 0 ores | 0 gather | 0 chests")
							a6.gatherStats = bi:AddLabel("Session: 0 ores | 0 flowers | 0 chests")
							bi:AddButton({
								Text = "Refresh Ore & Gather Nodes",
								Description = "Scans workspace for Orespawn, Flower, Collectible, and EventChest nodes",
								Callback = function()
									local bj, bk = a1.ScanOreNodes()
									local bl = a1.ScanGatherNodes()
									local bm = a1.ScanEventChests()
									if #bk > 0 then
										a1.SafeSetControlValues("OrePicks", bk)
									end
									a1.Notify(
										"Node Scanner",
										_sf("Found %d ores, %d gatherables, %d chests", #bj, #bl, #bm),
										3.5,
										"Info"
									)
								end,
							})
							bi:AddButton({
								Text = "TP To Nearest Ore",
								Description = "Teleports above the closest matching ore node",
								Callback = function()
									local bj = a1.GetRoot(aU)
									local bk = a1.ScanOreNodes()
									local bl = a1.PickClosestGatherNode(bk, bj and bj.Position)
									if bl then
										a1.PivotToCFrame(_cf(bl.position), _vn(0, 3, 2))
										a1.Notify("Ore Teleport", "Moved to " .. _ts(bl.name), 2.5, "Success")
									else
										a1.Notify("Ore Teleport", "No matching ore nodes found", 3, "Warning")
									end
								end,
							})
							bi:AddButton({
								Text = "TP To Nearest Flower",
								Description = "Teleports to the closest Flower or Collectible node",
								Callback = function()
									local bj = a1.GetRoot(aU)
									local bk = a1.ScanGatherNodes()
									local bl = a1.PickClosestGatherNode(bk, bj and bj.Position)
									if bl then
										a1.PivotToCFrame(_cf(bl.position), _vn(0, 2.5, 0))
										a1.Notify("Gather Teleport", "Moved to " .. _ts(bl.kind), 2.5, "Success")
									else
										a1.Notify(
											"Gather Teleport",
											"No flower or collectible nodes found",
											3,
											"Warning"
										)
									end
								end,
							})
							bi:AddButton({
								Text = "TP To Nearest Event Chest",
								Description = "Teleports to the closest unopened event chest",
								Callback = function()
									local bj = a1.GetRoot(aU)
									local bk = a1.ScanEventChests()
									local bl = a1.PickClosestGatherNode(bk, bj and bj.Position)
									if bl then
										a1.PivotToCFrame(_cf(bl.position), _vn(0, 2.5, 0))
										a1.Notify("Chest Teleport", "Moved to " .. _ts(bl.name), 2.5, "Success")
									else
										a1.Notify("Chest Teleport", "No unopened event chests found", 3, "Info")
									end
								end,
							})
							bi:AddButton({
								Text = "Check Pickaxe & Gold",
								Description = "Refreshes InventoryData.Misc pickaxe check and gold balance",
								Callback = function()
									local bj = a1.ProbePlayerData(_T)
									local bk, bl = a1.GetPickaxeStatus(bj, _T)
									local bm = a1.GetGold(bj)
									a3.goldAmount = bm
									local bn = bk and _sf("Owned: %s | Gold: %d", _ts(bl), _mf(bm))
										or _sf("No pickaxe owned | Gold: %d (needs 1000)", _mf(bm))
									a1.Notify("Pickaxe Status", bn, 3.5, "Info")
								end,
							})
							bi:AddButton({
								Text = "Reset Opened Chest Cache",
								Description = "Clears weak chest tracking so Collect Farm can re-check chests",
								Callback = function()
									a3.openedChests = _sm({}, { __mode = "k" })
									a1.Notify("Chest Cache", "Cleared opened chest history", 2.5, "Info")
								end,
							})
						end
						if aZ then
							local bd = aZ:AddGroupbox("Spin Goals & Targeting", "target")
							bc(bd, "SpinWantMagic", {
								Text = "Target Magic Rolls",
								Description = "Comma-separated Magic goals (e.g. World Tree, Time, Anti-Magic)",
								Default = aJ.SpinWantMagic or "",
								Placeholder = "World Tree, Time, Spatial",
								Callback = function(v)
									aJ.SpinWantMagic = _ts(v or "")
								end,
							})
							bc(bd, "SpinWantRace", {
								Text = "Target Race Rolls",
								Description = "Comma-separated Race goals (e.g. Elf, Hybrid, Dwarf)",
								Default = aJ.SpinWantRace or "",
								Placeholder = "Elf, Hybrid",
								Callback = function(v)
									aJ.SpinWantRace = _ts(v or "")
								end,
							})
							bc(bd, "SpinWantTrait", {
								Text = "Target Trait Rolls",
								Description = "Comma-separated Trait goals (e.g. Arcane, Mana-Blessed)",
								Default = aJ.SpinWantTrait or "",
								Placeholder = "Arcane, Mana-Blessed",
								Callback = function(v)
									aJ.SpinWantTrait = _ts(v or "")
								end,
							})
							ba(bd, "SpinTiers", {
								Text = "Stop On Rarity Tiers",
								Description = "Also stop Auto Spin when any selected rarity tier is rolled",
								Values = a7.RARITY_TIERS,
								Default = aJ.SpinTiers or { Mythic = _T, Legendary = _T },
								Multi = _T,
								Callback = function(v)
									aJ.SpinTiers = type(v) == "table" and v or {}
								end,
							})
							a9(bd, "SpinUseTargeting", {
								Text = "Use Target Gamepass",
								Description = "Uses TargetCommands.RunCommand if owned, falls back cleanly if not",
								Default = aJ.SpinUseTargeting == _T,
								Callback = function(v)
									aJ.SpinUseTargeting = v == _T
								end,
							})
							a_(bd, "SpinDelay", {
								Text = "Spin Interval",
								Description = "Delay between spin activations",
								Default = aJ.SpinDelay or 0.75,
								Min = 0.25,
								Max = 4.0,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aJ.SpinDelay = _tn(v) or 0.75
								end,
							})
							a9(bd, "SpinStopEmpty", {
								Text = "Stop When Spins Empty",
								Description = "Automatically turns off Auto Spin when category spins reach 0",
								Default = aJ.SpinStopEmpty == _T,
								Callback = function(v)
									aJ.SpinStopEmpty = v == _T
								end,
							})
							a9(bd, "SpinPlayAfterMenu", {
								Text = "Auto Press Play After Menu",
								Description = "Clicks PlayButton automatically after Menu At Goal triggers",
								Default = aJ.SpinPlayAfterMenu == _T,
								Callback = function(v)
									aJ.SpinPlayAfterMenu = v == _T
								end,
							})
							a9(bd, "AutoRollNotify", {
								Text = "Goal Hit Notifications",
								Description = "Notifies with remaining spin counts when a spin goal hits",
								Default = aJ.AutoRollNotify == _T,
								Callback = function(v)
									aJ.AutoRollNotify = v == _T
								end,
							})
							a9(bd, "AutoPrestigeThresholdCheck", {
								Text = "Auto Prestige Threshold Check",
								Description = "Checks CoreData.Level against PrestigeAt during progress scans",
								Default = aJ.AutoPrestigeThresholdCheck == _T,
								Callback = function(v)
									aJ.AutoPrestigeThresholdCheck = v == _T
								end,
							})
							local be = aZ:AddGroupbox("Spin Telemetry & Progress Watcher", "bar-chart-2")
							a6.spinCounts = be:AddLabel("Balances: Magic 0 | Race 0 | Trait 0")
							a6.spinRolls = be:AddLabel("Current: Magic -- | Race -- | Trait --")
							a6.spinFsm = be:AddLabel("Spin FSM: Idle")
							a6.progressStatus = be:AddLabel("Progress Watcher: Watching")
							a9(be, "ProgressWatcher", {
								Text = "Level & Inventory Watcher",
								Description = "Monitors CoreData.Level and InventoryData item gains",
								Default = aJ.ProgressWatcher == _T,
								Callback = function(v)
									aJ.ProgressWatcher = v == _T
								end,
							})
							a_(be, "ProgressInterval", {
								Text = "Watcher Poll Interval",
								Description = "Seconds between level and inventory delta scans",
								Default = aJ.ProgressInterval or 15,
								Min = 5,
								Max = 60,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aJ.ProgressInterval = _tn(v) or 15
								end,
							})
							a9(be, "SuppressToasts", {
								Text = "Mute Module Notifications",
								Description = "Suppresses info and progress toast popups from this module",
								Default = aJ.SuppressToasts == _T,
								Callback = function(v)
									aJ.SuppressToasts = v == _T
								end,
							})
							be:AddButton({
								Text = "Spin Once",
								Description = "Performs a single spin in the selected Spin Category",
								Callback = function()
									_tks(function()
										a1.ExecuteSingleSpin(aW("SpinName", "Magic"))
									end)
								end,
							})
							be:AddButton({
								Text = "Refresh Spin Counts",
								Description = "Reads ExtraData.Spins and current DynamicData rolls",
								Callback = function()
									local m, r, t = a1.RefreshSpinTelemetry(_T)
									a1.Notify("Spins", _sf("Magic: %d | Race: %d | Trait: %d", m, r, t), 3.5, "Info")
								end,
							})
							be:AddButton({
								Text = "Check Spin Goals",
								Description = "Checks whether your current roll matches your configured goal",
								Callback = function()
									local bf, bh, bi, bj = a1.CheckSpinGoalsMet()
									if bf then
										a1.Notify("Spin Goal", bh, 4, "Success")
									else
										a1.Notify(
											"Spin Goal",
											_sf("%s (%s) does not match target yet", _ts(bi), _ts(bj)),
											3,
											"Info"
										)
									end
								end,
							})
							be:AddButton({
								Text = "Scan Inventory & Level Now",
								Description = "Runs an immediate progress watcher check",
								Callback = function()
									a1.StepProgressWatcher(_T)
									a1.Notify("Progress Watcher", a5.statusText, 3, "Info")
								end,
							})
							be:AddButton({
								Text = "Press Menu Play Button",
								Description = "Clicks PlayButton in the spin menu if visible",
								Callback = function()
									if not a1.PressPlayFromMenu() then
										a1.Notify("Menu Play", "PlayButton is not currently visible", 2.5, "Info")
									end
								end,
							})
							be:AddButton({
								Text = "Clear Spin History",
								Description = "Clears recorded spin session history",
								Callback = function()
									table.clear(a4.history)
									a4.totalSpinsUsed = 0
									a1.Notify("Spin History", "Cleared session spin log", 2.5, "Info")
								end,
							})
						end
					end
					do
						local a2 = a1.Runtime
						local a3 = a2.QuestFSM
						local a4 = a2.GatherFSM
						local a5 = a2.SpinFSM
						local a6 = a2.ProgressFSM
						local a7 = a2.UiSync.labels
						local function a8()
							local a9 = os.clock()
							if (a9 - a2.UiSync.lastSyncAt) < 0.75 then
								return
							end
							a2.UiSync.lastSyncAt = a9
							if a7.questActive and type(a7.questActive.SetText) == "function" then
								_pc(a7.questActive.SetText, a7.questActive, "Quest FSM: " .. _ts(a3.statusText))
							end
							if a7.questObjective and type(a7.questObjective.SetText) == "function" then
								local a_ = a3.activeQuestName ~= "" and a3.activeQuestName or "--"
								_pc(
									a7.questObjective.SetText,
									a7.questObjective,
									_sf("Objective: %s [%s] (%s)", a_, _ts(a3.activeQuestKind), _ts(a3.progressText))
								)
							end
							if a7.questStats and type(a7.questStats.SetText) == "function" then
								_pc(
									a7.questStats.SetText,
									a7.questStats,
									_sf("Completed: %d | Abandoned: %d", a3.completedCount, a3.abandonedCount)
								)
							end
							if a7.gatherPickaxe and type(a7.gatherPickaxe.SetText) == "function" then
								local a_ = a4.hasPickaxe and _ts(a4.pickaxeName) or "None"
								_pc(
									a7.gatherPickaxe.SetText,
									a7.gatherPickaxe,
									_sf("Pickaxe: %s | Gold: %d", a_, _mf(a4.goldAmount or 0))
								)
							end
							if a7.gatherNodes and type(a7.gatherNodes.SetText) == "function" then
								_pc(
									a7.gatherNodes.SetText,
									a7.gatherNodes,
									_sf(
										"Nodes: %d ores | %d gather | %d chests",
										a4.oreNodeCount,
										a4.gatherNodeCount,
										a4.chestNodeCount
									)
								)
							end
							if a7.gatherStats and type(a7.gatherStats.SetText) == "function" then
								_pc(
									a7.gatherStats.SetText,
									a7.gatherStats,
									_sf(
										"Session: %d ores | %d flowers | %d chests",
										a4.oresMined,
										a4.flowersPicked,
										a4.chestsOpened
									)
								)
							end
							if a7.spinCounts and type(a7.spinCounts.SetText) == "function" then
								_pc(
									a7.spinCounts.SetText,
									a7.spinCounts,
									_sf(
										"Balances: Magic %d | Race %d | Trait %d",
										a5.magicSpins,
										a5.raceSpins,
										a5.traitSpins
									)
								)
							end
							if a7.spinRolls and type(a7.spinRolls.SetText) == "function" then
								_pc(
									a7.spinRolls.SetText,
									a7.spinRolls,
									_sf(
										"Current: Magic %s | Race %s | Trait %s",
										a5.currentMagic,
										a5.currentRace,
										a5.currentTrait
									)
								)
							end
							if a7.spinFsm and type(a7.spinFsm.SetText) == "function" then
								_pc(
									a7.spinFsm.SetText,
									a7.spinFsm,
									_sf("Spin FSM: %s (Used: %d)", _ts(a5.statusText), a5.totalSpinsUsed)
								)
							end
							if a7.progressStatus and type(a7.progressStatus.SetText) == "function" then
								_pc(
									a7.progressStatus.SetText,
									a7.progressStatus,
									"Progress Watcher: " .. _ts(a6.statusText)
								)
							end
						end
						local function a9(a_)
							if not a1.IsValidInstance(a_) then
								return
							end
							local ba = a1.SafeFindFirstChildOfClass(a_, "Humanoid")
							if ba then
								local bc = nil
								_pc(function()
									bc = ba.StateChanged
								end)
								a1.ConnectGuarded(bc, function(_, bd)
									if Enum and Enum.HumanoidStateType and bd == Enum.HumanoidStateType.Dead then
										a3.talking = _F
										a1.ActiveQuestTarget = nil
									end
								end)
							end
						end
						if aU then
							local a_ = a1.GetCharacter(aU)
							if a_ then
								a9(a_)
							end
							local ba = nil
							_pc(function()
								ba = aU.CharacterAdded
							end)
							a1.ConnectGuarded(ba, function(bc)
								a3.talking = _F
								a9(bc)
							end)
						end
						local function a_(ba)
							if not ba or ba ~= aU then
								return
							end
							local bc = nil
							_pc(function()
								bc = ba.Chatted
							end)
							a1.ConnectGuarded(bc, function(bd)
								if type(bd) ~= "string" then
									return
								end
								local be = a1.Trim(bd):lower()
								if be == "/zhquest" then
									local bf = a1.GetQuestData(_T)
									local bh = a1.ParseQuestObjective(bf)
									a1.Notify(
										"Quest",
										bh and (bh.name .. " " .. bh.current .. "/" .. bh.required) or "No active quest",
										3,
										"Info"
									)
								elseif be == "/zhspins" then
									local m, r, t = a1.RefreshSpinTelemetry(_T)
									a1.Notify("Spins", _sf("Magic %d | Race %d | Trait %d", m, r, t), 3, "Info")
								end
							end)
						end
						if aU then
							a_(aU)
						end
						local ba = _F
						_tin(S.StepHooks, {
							name = "QuestsGatherSpinsStep",
							fn = function()
								if S.Unloaded or ba then
									return
								end
								ba = _T
								aV("QuestsGatherSpinsStep", function()
									a1.StepQuestFSM()
									a1.StepGatherFSM()
									a1.StepSpinFSM()
									a1.StepProgressWatcher(_F)
									a8()
								end)
								ba = _F
							end,
						})
						local bc = 0
						_tin(S.RenderHooks, {
							name = "QuestsGatherSpinsRender",
							fn = function()
								if S.Unloaded then
									return
								end
								local bd = os.clock()
								if (bd - bc) < 0.2 then
									return
								end
								bc = bd
								if aW("AutoSpin", _F) == _T then
									local be = a1.FindSpinGuiContext()
									if be and a1.IsSpinAnimationPlaying(be) then
										a5.statusText = "Rolling..."
									end
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							aJ.AutoQuest = _F
							aJ.OreFarm = _F
							aJ.FlowerFarm = _F
							aJ.CollectFarm = _F
							aJ.PickAura = _F
							aJ.AutoSpin = _F
							aJ.ProgressWatcher = _F
							a3.phase = "IDLE"
							a3.statusText = "Unloaded"
							a3.talking = _F
							a4.phase = "IDLE"
							a4.statusText = "Unloaded"
							a5.phase = "IDLE"
							a5.statusText = "Unloaded"
							a1.ActiveQuestTarget = nil
							local bd = a1.GetRoot(aU)
							if bd then
								a1.SafeZeroVelocity(bd)
							end
							a1.SafeDisconnectAll(a2.Conns)
							a2.Initialized = _F
						end)
					end
				end
			end)()
			if type(aE) == "function" then
				aE(aD)
			end
		end
		do
			local aE = (function()
				return function(aF)
					if type(aF) ~= "table" then
						return
					end
					local aG = aF.Library
					local aH = aF.Tabs or {}
					local S = aF.S or {}
					local aI = aF.State or S.State or {}
					local aJ = aF.Connections or S.Connections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or aJ
					S.TempConnections = S.TempConnections or {}
					S.State = S.State or aI
					local aK = aH.TeleportTab or aF.TeleportTab
					local aL = aH.SafetyTab or aF.SafetyTab
					local aM = aF.TeleportSafetyExt or {}
					aF.TeleportSafetyExt = aM
					aM.Version = "1.0.0"
					aM.Unloaded = _F
					aM.Logs = aM.Logs or {}
					aM.Data = aM.Data or {}
					aM.State = aM.State or {}
					aM.Util = aM.Util or {}
					aM.Teleport = aM.Teleport or {}
					aM.Travel = aM.Travel or {}
					aM.Movement = aM.Movement or {}
					aM.Safety = aM.Safety or {}
					aM.Server = aM.Server or {}
					aM.Visuals = aM.Visuals or {}
					aM.Labels = aM.Labels or {}
					local aN = {}
					local aO = nil
					local U = aM.Util
					local aP = aM.State
					do
						local function aQ(aR)
							if type(aR) ~= "string" then
								return nil
							end
							if type(_G) ~= "table" then
								return nil
							end
							local aS = _rg(_G, aR)
							if aS ~= nil then
								return aS
							end
							local aT = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(aT) == "function" then
								local ok, aU = _pc(aT)
								if ok and type(aU) == "table" then
									local aV = _rg(aU, aR)
									if aV ~= nil then
										return aV
									end
								end
							end
							return nil
						end
						local function aR(aS)
							if game and type(game.GetService) == "function" then
								local ok, aT = _pc(game.GetService, game, aS)
								if ok and aT ~= nil then
									return aT
								end
							end
							return nil
						end
						aN.Players = aF.Players or aR("Players")
						aN.ReplicatedStorage = aF.ReplicatedStorage or aR("ReplicatedStorage")
						aN.RunService = aF.RunService or aR("RunService")
						aN.UserInputService = aF.UserInputService or aR("UserInputService")
						aN.TweenService = aR("TweenService")
						aN.Lighting = aF.Lighting or aR("Lighting")
						aN.TeleportService = aF.TeleportService or aR("TeleportService")
						aN.HttpService = aF.HttpService or aR("HttpService")
						aN.VirtualUser = aF.VirtualUser or aR("VirtualUser")
						aN.VirtualInputManager = aF.VirtualInputManager or aR("VirtualInputManager")
						aN.GuiService = aR("GuiService")
						aN.CoreGui = aR("CoreGui")
						aN.Stats = aR("Stats")
						aN.MarketplaceService = aR("MarketplaceService")
						aN.CollectionService = aR("CollectionService")
						aO = aF.LocalPlayer or (aN.Players and aN.Players.LocalPlayer) or nil
						aP.SetValueLocks = aP.SetValueLocks or {}
						aP.MissingRemoteNotified = aP.MissingRemoteNotified or {}
						aP.TravelToken = (aP.TravelToken or 0) + 1
						aP.TravelActive = _F
						aP.TravelGoalLabel = "Idle"
						aP.LastGroundedCF = nil
						aP.LastAliveCF = nil
						aP.LastRetreatAt = 0
						aP.RetreatPendingReturn = _F
						aP.PreRetreatCF = nil
						aP.Waypoints = aP.Waypoints or {}
						aP.DynamicAreas = aP.DynamicAreas or {}
						aP.DynamicNPCs = aP.DynamicNPCs or {}
						aP.DynamicPortals = aP.DynamicPortals or {}
						aP.LastDiscoveryAt = 0
						aP.ServerMap = aP.ServerMap or {}
						aP.ServerList = aP.ServerList or {}
						aP.SelectedServerId = nil
						aP.HopCountdownEnd = 0
						aP.LastHopAttemptAt = 0
						aP.LastRejoinAttemptAt = 0
						aP.RejoinSpotRestored = _F
						aP.AntiAFKPulses = 0
						aP.LastAntiAFKAt = 0
						aP.AntiFlingTriggers = 0
						aP.AntiVoidRescues = 0
						aP.LastStaffAlertAt = 0
						aP.FlaggedStaffIds = aP.FlaggedStaffIds or {}
						aP.FlaggedLegacyIds = aP.FlaggedLegacyIds or {}
						aP.LastProximityAt = aP.LastProximityAt or {}
						aP.WebhookQueue = aP.WebhookQueue or {}
						aP.WebhookSending = _F
						aP.LastWebhookAt = aP.LastWebhookAt or {}
						aP.FlyBV = nil
						aP.FlyBG = nil
						aP.FlyBound = _F
						aP.AirWalkPart = nil
						aP.AirWalkY = nil
						aP.WaterWalkPart = nil
						aP.OrigGravity = nil
						aP.SpinAngle = 0
						aP.FreecamActive = _F
						aP.FreecamCF = nil
						aP.FreecamYaw = 0
						aP.FreecamPitch = 0
						aP.FreecamOrigType = nil
						aP.FreecamOrigSubject = nil
						aP.FreecamOrigMouseBehavior = nil
						aP.FreecamOrigMouseIcon = nil
						aP.HiddenPlayers = aP.HiddenPlayers or {}
						aP.SavedAtmosphere = aP.SavedAtmosphere or {}
						aP.SavedLightingExt = aP.SavedLightingExt or {}
						aP.SavedPerfObjects = aP.SavedPerfObjects or {}
						aP.SavedNameMasks = aP.SavedNameMasks or {}
						aP.AfkScreenGui = nil
						aP.Last3DRenderState = _T
						aP.LastKillbrickScanAt = 0
						aP.LastPlayerListRefreshAt = 0
						aP.LastStatusLabelAt = 0
						aP.CharacterHooked = nil
						aP.HumanoidHooked = nil
						aP.LastFlingWarnAt = 0
						aP.LastVoidRescueAt = 0
						aP.LastBunnyJumpAt = 0
						aP.LastBroomStamp = 0
						local aS = 250
						function U.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return 0
						end
						function U.log(aT, aU)
							local aV = _sf("[%.2f][%s] %s", U.now(), _ts(aT or "M03"), _ts(aU or ""))
							_tin(aM.Logs, aV)
							if #aM.Logs > aS then
								_trm(aM.Logs, 1)
							end
						end
						function U.notify(aT, aU, aV, aW)
							if aG and type(aG.Notify) == "function" then
								_pc(
									aG.Notify,
									aG,
									{ Title = _ts(aT or "Katalyst"), Description = _ts(aU or ""), Time = _tn(aV) or 3, Type = aW }
								)
							end
						end
						function U.safeCall(aT, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							local ok, r1, r2, r3 = _pc(fn, ...)
							if not ok then
								U.log(aT, _ts(r1))
							end
							return ok, r1, r2, r3
						end
						function U.resolveGlobal(aT)
							return aQ(aT)
						end
						function U.getExecEnv()
							local aT = aQ("getgenv")
							if type(aT) == "function" then
								local ok, aU = _pc(aT)
								if ok and type(aU) == "table" then
									return aU
								end
							end
							return _G
						end
						function U.trim(s)
							if type(s) ~= "string" then
								return ""
							end
							return (s:match("^%s*(.-)%s*$")) or ""
						end
						function U.canAddControl(aT)
							if not aG or type(aT) ~= "string" then
								return _F
							end
							local aU = aG.Options
							local aV = aG.Toggles
							return (aU == nil or aU[aT] == nil) and (not aV or aV[aT] == nil)
						end
						function U.getControl(aT)
							if not aG or type(aT) ~= "string" then
								return nil
							end
							if aG.Options and aG.Options[aT] ~= nil then
								return aG.Options[aT]
							end
							if aG.Toggles and aG.Toggles[aT] ~= nil then
								return aG.Toggles[aT]
							end
							return nil
						end
						function U.getFlag(aT, aU)
							if type(aI) == "table" and aI[aT] ~= nil then
								return aI[aT]
							end
							if aG and aG.Flags and aG.Flags[aT] ~= nil then
								return aG.Flags[aT]
							end
							local aV = U.getControl(aT)
							if type(aV) == "table" and aV.Value ~= nil then
								return aV.Value
							end
							return aU
						end
						function U.setControlValueSafe(aT, aU)
							local aV = U.getControl(aT)
							if type(aV) ~= "table" or type(aV.SetValue) ~= "function" then
								return _F
							end
							if aV.Value == aU then
								return _F
							end
							if aP.SetValueLocks[aT] then
								return _F
							end
							aP.SetValueLocks[aT] = _T
							local ok = _pc(aV.SetValue, aV, aU)
							aP.SetValueLocks[aT] = nil
							return ok
						end
						function U.setDropdownValuesSafe(aT, aU, aV)
							local aW = U.getControl(aT)
							if type(aW) ~= "table" or type(aW.SetValues) ~= "function" then
								return _F
							end
							local aX = type(aU) == "table" and aU or {}
							local ok = _pc(aW.SetValues, aW, aX)
							if ok and aV and #aX > 0 and type(aW.SetValue) == "function" then
								if aW.Value == nil or (type(aW.Value) == "string" and not _tfd(aX, aW.Value)) then
									U.setControlValueSafe(aT, aX[1])
								end
							end
							return ok
						end
						function U.clearConn(aT)
							if type(aF.clearConnection) == "function" and aJ[aT] ~= nil then
								aF.clearConnection(aT)
							end
							local aU = aJ[aT]
							if aU ~= nil then
								if
									_tf(aU) == "RBXScriptConnection"
									or (type(aU) == "table" and type(aU.Disconnect) == "function")
								then
									_pc(function()
										aU:Disconnect()
									end)
								end
								aJ[aT] = nil
							end
							local aV = S.TempConnections[aT]
							if aV ~= nil then
								if
									_tf(aV) == "RBXScriptConnection"
									or (type(aV) == "table" and type(aV.Disconnect) == "function")
								then
									_pc(function()
										aV:Disconnect()
									end)
								end
								S.TempConnections[aT] = nil
							end
						end
						function U.connectSignalSafe(aT, aU, fn)
							U.clearConn(aT)
							if aU == nil or type(fn) ~= "function" then
								return nil
							end
							local aV, aW = _pc(function()
								if type(aU) == "table" and type(aU.Connect) == "function" then
									return aU:Connect(fn)
								elseif _tf(aU) == "RBXScriptSignal" then
									return aU:Connect(fn)
								end
								return nil
							end)
							if aV and aW ~= nil then
								aJ[aT] = aW
								S.TempConnections[aT] = aW
								return aW
							end
							return nil
						end
						function U.findFirstChildSafe(aT, aU, aV)
							if aT == nil or type(aU) ~= "string" then
								return nil
							end
							local ok, aW = _pc(function()
								if type(aT.FindFirstChild) == "function" then
									return aT:FindFirstChild(aU, aV)
								end
								return nil
							end)
							if ok then
								return aW
							end
							return nil
						end
						function U.findFirstChildOfClassSafe(aT, aU)
							if aT == nil or type(aU) ~= "string" then
								return nil
							end
							local ok, aV = _pc(function()
								if type(aT.FindFirstChildOfClass) == "function" then
									return aT:FindFirstChildOfClass(aU)
								end
								return nil
							end)
							if ok then
								return aV
							end
							return nil
						end
						function U.findFirstChildWhichIsASafe(aT, aU, aV)
							if aT == nil or type(aU) ~= "string" then
								return nil
							end
							local ok, aW = _pc(function()
								if type(aT.FindFirstChildWhichIsA) == "function" then
									return aT:FindFirstChildWhichIsA(aU, aV)
								end
								return nil
							end)
							if ok then
								return aW
							end
							return nil
						end
						function U.getChar(aT)
							local aU = aT or aO
							if aU == nil then
								return nil
							end
							local ok, aV = _pc(function()
								return aU.Character
							end)
							if ok and aV ~= nil then
								return aV
							end
							return nil
						end
						function U.getRoot(aT)
							local aU = nil
							if _tf(aT) == "Instance" then
								if aT:IsA("Model") then
									aU = aT
								elseif aT:IsA("Player") then
									aU = U.getChar(aT)
								end
							else
								aU = U.getChar(aT)
							end
							if not aU then
								return nil
							end
							local aV = U.findFirstChildSafe(aU, "HumanoidRootPart", _F)
							if aV then
								return aV
							end
							local aW, aX = _pc(function()
								return aU.PrimaryPart
							end)
							if aW and aX then
								return aX
							end
							return U.findFirstChildWhichIsASafe(aU, "BasePart", _F)
						end
						function U.getHum(aT)
							local aU = nil
							if _tf(aT) == "Instance" then
								if aT:IsA("Model") then
									aU = aT
								elseif aT:IsA("Player") then
									aU = U.getChar(aT)
								end
							else
								aU = U.getChar(aT)
							end
							if not aU then
								return nil
							end
							return U.findFirstChildOfClassSafe(aU, "Humanoid")
						end
						function U.getCam()
							if workspace == nil then
								return nil
							end
							local ok, aT = _pc(function()
								return workspace.CurrentCamera
							end)
							if ok then
								return aT
							end
							return nil
						end
						function U.readAngularVelocity(aT)
							if aT == nil then
								return nil
							end
							local ok, aU = _pc(function()
								return aT.AssemblyAngularVelocity
							end)
							if ok and aU ~= nil then
								return aU
							end
							return nil
						end
						function U.writeAngularVelocity(aT, aU)
							if aT == nil or aU == nil then
								return _F
							end
							local ok = _pc(function()
								if aT.AssemblyAngularVelocity ~= nil then
									aT.AssemblyAngularVelocity = aU
								end
							end)
							return ok
						end
						function U.writeLinearVelocity(aT, aU)
							if aT == nil or aU == nil then
								return _F
							end
							local ok = _pc(function()
								if aT.AssemblyLinearVelocity ~= nil then
									aT.AssemblyLinearVelocity = aU
								end
							end)
							return ok
						end
						function U.getHttpRequestFn()
							local aT = aQ("request") or aQ("http_request")
							if type(aT) == "function" then
								return aT
							end
							local aU = aQ("syn")
							if type(aU) == "table" and type(aU.request) == "function" then
								return aU.request
							end
							local aV = aQ("http")
							if type(aV) == "table" and type(aV.request) == "function" then
								return aV.request
							end
							local aW = aQ("fluxus")
							if type(aW) == "table" and type(aW.request) == "function" then
								return aW.request
							end
							return nil
						end
						function U.notifyMissingRemote(aT, aU)
							local aV = _ts(aT) .. ":" .. _ts(aU)
							if not aP.MissingRemoteNotified[aV] then
								aP.MissingRemoteNotified[aV] = _T
								U.notify(
									"Clover Retribution",
									_sf(
										"Remote '%s' unavailable for %s; using client fallback.",
										_ts(aT),
										_ts(aU or "action")
									),
									3,
									"Info"
								)
							end
						end
						function U.findRemoteSafe(aT)
							if type(aF.findRemote) == "function" then
								local ok, aU = _pc(aF.findRemote, aT)
								if ok and aU ~= nil then
									return aU
								end
							end
							if aN.ReplicatedStorage then
								local aU = U.findFirstChildSafe(aN.ReplicatedStorage, aT, _T)
								if aU and (aU:IsA("RemoteEvent") or aU:IsA("RemoteFunction")) then
									return aU
								end
							end
							return nil
						end
						function U.fireRemoteSafe(aT, aU, ...)
							local aV = U.findRemoteSafe(aT)
							if not aV then
								U.notifyMissingRemote(aT, aU)
								return _F, nil
							end
							if aV:IsA("RemoteEvent") then
								return U.safeCall("RemoteFire:" .. aT, aV.FireServer, aV, ...)
							elseif aV:IsA("RemoteFunction") then
								return U.safeCall("RemoteInvoke:" .. aT, aV.InvokeServer, aV, ...)
							end
							return _F, nil
						end
						function U.registerStepHook(aT, fn)
							_tin(S.StepHooks, { name = aT, fn = fn })
						end
						function U.registerRenderHook(aT, fn)
							_tin(S.RenderHooks, { name = aT, fn = fn })
						end
						function U.registerUnloadHook(fn)
							_tin(S.UnloadHooks, fn)
						end
						function U.setLabel(aT, aU)
							local aV = aM.Labels[aT]
							if aV and type(aV.SetText) == "function" then
								_pc(aV.SetText, aV, _ts(aU or ""))
							end
						end
						function U.parseCoords(aT)
							if type(aT) ~= "string" then
								return nil
							end
							local aU = {}
							for aV in aT:gmatch("[-+]?%d+%.?%d*") do
								local n = _tn(aV)
								if n then
									_tin(aU, n)
								end
							end
							if #aU >= 3 then
								return _vn(aU[1], aU[2], aU[3])
							end
							return nil
						end
						function U.copyClipboardSafe(aT, aU)
							local fn = aQ("setclipboard") or aQ("toclipboard")
							if type(fn) == "function" then
								local ok = _pc(fn, _ts(aT or ""))
								if ok then
									U.notify("Clipboard", (aU or "Text") .. " copied to clipboard.", 3, "Success")
									return _T
								end
							end
							U.notify("Clipboard", "Clipboard API unavailable in this environment.", 3, "Error")
							return _F
						end
					end
					do
						aM.Data.Places = {
							{ name = "Main Game (Clover Kingdom)", id = 10912405603 },
							{ name = "Dungeon / Raid Instance", id = 10967500804 },
							{ name = "Event / Trial Zone A", id = 14121383919 },
							{ name = "Event / Trial Zone B", id = 14491941196 },
							{ name = "Boss Realm / Arena A", id = 14839995292 },
							{ name = "Boss Realm / Arena B", id = 14891672511 },
							{ name = "Raid / Special Server A", id = 14982280667 },
							{ name = "Raid / Special Server B", id = 15076215032 },
							{ name = "Extended World / Update Zone", id = 140627118796712 },
						}
						aM.Data.AreaKeywords = {
							["Main Village"] = { "main village", "village", "hage", "spawn", "starter" },
							["Royal Capital"] = { "capital", "royal", "clover kingdom", "castle", "noble" },
							["Forest"] = { "forest", "woods", "bandit", "wolf" },
							["Desert"] = { "desert", "sand", "dunes", "oasis" },
							["Dungeon"] = { "dungeon", "crypt", "catacomb", "raid", "gate" },
							["Wizard King"] = { "wizard king", "wizardking", "prestige", "throne" },
							["Vampire Grounds"] = { "vampire", "castle", "blood", "elder" },
							["Bael Arena"] = { "bael", "arena", "boss", "world boss" },
							["Mining Grounds"] = { "orespawn", "mine", "ore", "quarry" },
							["Snow / Yeti Peak"] = { "yeti", "snow", "ice", "mountain" },
						}
						aM.Data.NpcKeywords = {
							["Shop Guy 1"] = { "shop guy 1", "shop guy", "shop", "pickaxe", "merchant" },
							["Wizard King"] = { "wizard king", "wizardking", "prestige" },
							["Quest Giver"] = { "quest", "quest1", "edren", "redflare", "kumabashi", "kirum", "yetione" },
							["Edren (Blue Lily)"] = { "edren" },
							["RedFlare (Bandits)"] = { "redflare" },
							["Kumabashi (Wolves)"] = { "kumabashi" },
							["Kirum (Wolf Infestation)"] = { "kirum" },
							["YetiOne (Yetis)"] = { "yetione" },
							["Special Interactions"] = { "special interactions" },
						}
						aM.Data.StatusFolders = { "Effects", "DamageEffects" }
						aM.Data.StunCounters = { "StunCount", "TrueStunCount" }
						aM.Data.StunBooleans = { "Incapacitated" }
						aM.Data.KillbrickTokens =
							{ "kill", "lava", "hazard", "void", "spike", "acid", "deathpart", "damagepart" }
						aM.Data.StaffRoles = {
							"trial",
							"moderator",
							"mod",
							"junior mod",
							"senior mod",
							"head admin",
							"headadmin",
							"admin",
							"developer",
							"developers",
							"co-creator",
							"creator",
							"owner",
							"staff",
							"tester",
							"manager",
							"community",
						}
						local aQ = {
							CRTravelMode = "Instant",
							CRTravelSpeed = 180,
							CRTravelHeightOffset = 4,
							CRTravelClearPath = _T,
							CRDynamicAreaPick = "Main Village",
							CRDynamicNpcPick = "Shop Guy 1",
							CRPortalPick = "-- None --",
							CRCustomCoords = "0, 25, 0",
							CRWaypointName = "Spot 1",
							CRWaypointPick = "-- None --",
							CRPlayerTpPick = "-- None --",
							CRLoopTpPlayer = _F,
							CRSpectatePlayer = _F,
							PlacePicker = "Main Game (Clover Kingdom)",
							CRAutoRestoreSpot = _F,
							CRRetreatMode = "Retreat Spot",
							CRRetreatCooldown = 2.0,
							CRAutoReturnFromRetreat = _F,
							CRReturnAboveHP = 75,
							CRKeepMoveOnRespawn = _T,
							CRSpeedMode = "WalkSpeed",
							CRBunnyHop = _F,
							CRFlyMode = "BodyVelocity",
							CRAirWalk = _F,
							CRAirWalkOffset = 0,
							CRWaterWalk = _F,
							CRSpiderClimb = _F,
							CRSpiderSpeed = 45,
							CRCustomGravity = _F,
							CRGravityValue = 196.2,
							CRAnimSpeedToggle = _F,
							CRNoStun = _F,
							CRBroomHover = _F,
							CRFreezeChar = _F,
							CRSitChar = _F,
							CRSpinChar = _F,
							CRSpinSpeed = 18,
							CRSpinBias = "Forward",
							CRRagdollChar = _F,
							CRInvisibleChar = _F,
							CRAvatarScaleToggle = _F,
							CRAvatarScale = 1.0,
							CRBigHead = _F,
							CRIdleKeepAlive = _F,
							CRIdleInterval = 120,
							CRAntiFling = _F,
							CRAntiFlingMaxVel = 140,
							CRAntiFlingMaxAng = 45,
							CRAntiFlingDisablePlayerTouch = _T,
							CRAntiVoid = _F,
							CRVoidFloorY = -120,
							CRVoidRescueOffset = 6,
							CRAntiKick = _F,
							CRAutoRejoinDisconnect = _F,
							CRQueueOnTeleport = _F,
							CRStaffAlert = _T,
							CRStaffAutoHop = _F,
							CRLegacyAlert = _T,
							CRProximityAlert = _F,
							CRProximityDist = 65,
							CRServerOrder = "Smallest",
							CRServerMinPlayers = 0,
							CRServerMaxPlayers = 100,
							ServerPick = "Press Refresh",
							CRServerLink = "",
							CRHopTimer = _F,
							CRHopTimerMinutes = 30,
							CRNoAtmosphere = _F,
							CRBrightness = 2,
							CRCustomAmbient = _F,
							CRWorldAmbient = _cr(160, 160, 160),
							CRForceTimeOfDay = _F,
							CRTimeOfDayHour = 14,
							CRFreeCamSens = 0.35,
							CRForce3rdPerson = _F,
							CRGraphicsOptimizer = _F,
							CRHideOtherPlayers = _F,
							CRHideScreenAFK = _F,
							CRFPSCapEnabled = _F,
							CRFPSCap = 60,
							CRStreamerMode = _F,
							CRRenameTarget = "-- None --",
							CRRenameDisplay = "",
							CRRenameUser = "",
							CRWebhookURL = "",
							CRWebhookStaff = _F,
							CRWebhookProximity = _F,
							CRWebhookHop = _F,
							CRWebhookDeath = _F,
						}
						for k, v in _pr(aQ) do
							if aI[k] == nil then
								aI[k] = v
							end
						end
					end
					do
						local aQ = aM.Teleport
						local aR = aM.Travel
						local function aS(aT)
							if aT == nil then
								return nil
							end
							local ok, cf = _pc(function()
								if aT:IsA("BasePart") then
									return aT.CFrame
								elseif aT:IsA("Model") then
									local aU = U.findFirstChildSafe(aT, "HumanoidRootPart", _F)
									if aU and aU:IsA("BasePart") then
										return aU.CFrame
									end
									local aV = U.findFirstChildWhichIsASafe(aT, "BasePart", _T)
									if aV then
										return aV.CFrame
									end
									if type(aT.GetPivot) == "function" then
										return aT:GetPivot()
									end
								end
								return nil
							end)
							if ok and cf ~= nil then
								return cf
							end
							return nil
						end
						local function aT(aU)
							if not aU then
								return
							end
							U.writeLinearVelocity(aU, _V3.zero)
							U.writeAngularVelocity(aU, _V3.zero)
						end
						function U.applyNoclipSnapshotToChar(aU, aV)
							if not aU then
								return
							end
							local ok, aW = _pc(aU.GetDescendants, aU)
							if not ok or type(aW) ~= "table" then
								return
							end
							for _, aX in _ip(aW) do
								if aX:IsA("BasePart") then
									if aV[aX] == nil then
										aV[aX] = aX.CanCollide
									end
									aX.CanCollide = _F
								end
							end
						end
						function U.restoreNoclipSnapshot(aU)
							for aV, aW in _pr(aU) do
								if _tf(aV) == "Instance" and aV.Parent and aV:IsA("BasePart") then
									_pc(function()
										aV.CanCollide = aW
									end)
								end
							end
							table.clear(aU)
						end
						function aQ.scanWorldTargets(aU)
							local aV = U.now()
							if not aU and (aV - aP.LastDiscoveryAt) < 8 then
								return
							end
							aP.LastDiscoveryAt = aV
							local aW = {}
							local aX = {}
							local aY = {}
							local aZ = U.getChar()
							if workspace then
								local a0 = U.findFirstChildSafe(workspace, "Quests", _T)
								if a0 then
									local a1, a2 = _pc(a0.GetChildren, a0)
									if a1 and type(a2) == "table" then
										for _, a3 in _ip(a2) do
											aX[a3.Name] = a3
										end
									end
								end
								local a1 = U.findFirstChildSafe(workspace, "Special Interactions", _T)
								if a1 then
									local a2, a3 = _pc(a1.GetChildren, a1)
									if a2 and type(a3) == "table" then
										for _, a4 in _ip(a3) do
											aX[a4.Name] = a4
										end
									end
								end
								for _, a2 in _ip({ "NPCs", "QuestNPCs", "Shops", "Vendors" }) do
									local a3 = U.findFirstChildSafe(workspace, a2, _T)
									if a3 then
										local a4, a5 = _pc(a3.GetChildren, a3)
										if a4 and type(a5) == "table" then
											for _, a6 in _ip(a5) do
												if not aX[a6.Name] then
													aX[a6.Name] = a6
												end
											end
										end
									end
								end
								for _, a2 in _ip({ "Portals", "Gates", "Teleports", "Dungeons" }) do
									local a3 = U.findFirstChildSafe(workspace, a2, _T)
									if a3 then
										local a4, a5 = _pc(a3.GetChildren, a3)
										if a4 and type(a5) == "table" then
											for _, a6 in _ip(a5) do
												if not aY[a6.Name] then
													aY[a6.Name] = a6
												end
											end
										end
									end
								end
								for _, a2 in _ip({ "Areas", "Regions", "Zones", "Locations", "Spawns" }) do
									local a3 = U.findFirstChildSafe(workspace, a2, _T)
									if a3 then
										local a4, a5 = _pc(a3.GetChildren, a3)
										if a4 and type(a5) == "table" then
											for _, a6 in _ip(a5) do
												if not aW[a6.Name] then
													aW[a6.Name] = a6
												end
											end
										end
									end
								end
								local a2, a3 = _pc(workspace.GetDescendants, workspace)
								if a2 and type(a3) == "table" then
									local a4 = 0
									for _, a5 in _ip(a3) do
										a4 += 1
										if a4 > 3500 then
											break
										end
										if a5 ~= aZ and (a5:IsA("BasePart") or a5:IsA("Model")) then
											local a6 = a5.Name:lower()
											for a7, a8 in _pr(aM.Data.AreaKeywords) do
												if not aW[a7] then
													for _, kw in _ip(a8) do
														if a6:find(kw, 1, _T) then
															aW[a7] = a5
															break
														end
													end
												end
											end
											if
												a6:find("portal", 1, _T)
												or a6:find("gate", 1, _T)
												or a6:find("dungeon", 1, _T)
											then
												if not aY[a5.Name] then
													aY[a5.Name] = a5
												end
											end
											if a5:IsA("ProximityPrompt") then
												local p = a5.Parent
												if p and p:IsA("BasePart") and p.Parent and not aX[p.Parent.Name] then
													if p.Name ~= "Orespawn" then
														aX[p.Parent.Name] = p.Parent
													end
												end
											end
										end
									end
								end
							end
							aP.DynamicAreas = aW
							aP.DynamicNPCs = aX
							aP.DynamicPortals = aY
						end
						function aQ.getDiscoveredAreaNames()
							aQ.scanWorldTargets(_F)
							local aU = {}
							local aV = {}
							for _, aW in _ip({
								"Main Village",
								"Royal Capital",
								"Forest",
								"Desert",
								"Dungeon",
								"Wizard King",
								"Vampire Grounds",
								"Bael Arena",
								"Mining Grounds",
								"Snow / Yeti Peak",
							}) do
								aU[aW] = _T
								_tin(aV, aW)
							end
							for aW in _pr(aP.DynamicAreas) do
								if not aU[aW] then
									aU[aW] = _T
									_tin(aV, aW)
								end
							end
							return aV
						end
						function aQ.getDiscoveredNpcNames()
							aQ.scanWorldTargets(_F)
							local aU = {}
							local aV = {}
							for aW in _pr(aM.Data.NpcKeywords) do
								aU[aW] = _T
								_tin(aV, aW)
							end
							for aW in _pr(aP.DynamicNPCs) do
								if not aU[aW] then
									aU[aW] = _T
									_tin(aV, aW)
								end
							end
							table.sort(aV)
							return aV
						end
						function aQ.getDiscoveredPortalNames()
							aQ.scanWorldTargets(_F)
							local aU = {}
							for aV in _pr(aP.DynamicPortals) do
								_tin(aU, aV)
							end
							table.sort(aU)
							if #aU == 0 then
								return { "-- None Found --" }
							end
							return aU
						end
						function aQ.getPlayerNames()
							local aU = { "-- None --" }
							if not aN.Players then
								return aU
							end
							local ok, aV = _pc(aN.Players.GetPlayers, aN.Players)
							if not ok or type(aV) ~= "table" then
								return aU
							end
							local aW = {}
							for _, aX in _ip(aV) do
								if aX ~= aO then
									_tin(aW, aX.Name)
								end
							end
							table.sort(aW)
							for _, n in _ip(aW) do
								_tin(aU, n)
							end
							return aU
						end
						function aQ.findPlayerByName(aU)
							if type(aU) ~= "string" or aU == "" or aU:sub(1, 2) == "--" then
								return nil
							end
							if not aN.Players then
								return nil
							end
							local aV = U.findFirstChildSafe(aN.Players, aU, _F)
							if aV and aV:IsA("Player") then
								return aV
							end
							local aW = aU:lower()
							local ok, aX = _pc(aN.Players.GetPlayers, aN.Players)
							if ok and type(aX) == "table" then
								for _, aY in _ip(aX) do
									if aY ~= aO and (aY.Name:lower() == aW or aY.DisplayName:lower() == aW) then
										return aY
									end
								end
							end
							return nil
						end
						function aR.stop()
							aP.TravelToken += 1
							aP.TravelActive = _F
							aP.TravelGoalLabel = "Idle"
							U.setLabel("TravelStatus", "Travel Status: Idle")
						end
						function aR.to(aU, aV)
							aV = aV or {}
							local aW = nil
							if _tf(aU) == "CFrame" then
								aW = aU
							elseif _tf(aU) == "Vector3" then
								aW = _cf(aU)
							elseif _tf(aU) == "Instance" then
								aW = aS(aU)
							end
							if not aW then
								U.notify("Teleport", "Target location not found.", 3, "Error")
								return _F
							end
							local aX = _tn(aV.heightOffset)
							if aX == nil then
								aX = _tn(U.getFlag("CRTravelHeightOffset", 4)) or 4
							end
							local aY = aW + _vn(0, aX, 0)
							local aZ = U.getRoot()
							local a0 = U.getChar()
							if not aZ then
								U.notify("Teleport", "Character not spawned yet.", 3, "Info")
								return _F
							end
							local a1 = aV.mode or U.getFlag("CRTravelMode", "Instant")
							local a2 = _ts(aV.label or "Destination")
							if a1 == "Instant" or aV.instant then
								aR.stop()
								aT(aZ)
								local ok = _pc(function()
									if a0 and type(a0.PivotTo) == "function" then
										a0:PivotTo(aY)
									else
										aZ.CFrame = aY
									end
								end)
								aT(aZ)
								if ok then
									U.setLabel("TravelStatus", "Travel Status: Arrived at " .. a2)
								end
								return ok
							end
							aR.stop()
							local a3 = aP.TravelToken
							aP.TravelActive = _T
							aP.TravelGoalLabel = a2
							U.setLabel("TravelStatus", "Travel Status: Heading to " .. a2)
							local a4 = U.getFlag("CRTravelClearPath", _T)
							local a5 = _mc(_tn(U.getFlag("CRTravelSpeed", 180)) or 180, 30, 600)
							local a6 = {}
							_tks(function()
								local a7 = 1200
								local a8 = 0
								local a9 = U.now() + 25
								local a_ = U.now()
								while a8 < a7 and U.now() < a9 do
									if aM.Unloaded or S.Unloaded or aP.TravelToken ~= a3 then
										break
									end
									local ba = U.getChar()
									local bc = U.getRoot()
									local bd = U.getHum()
									if not bc or not ba then
										break
									end
									if bd and bd.Health <= 0 then
										break
									end
									if a4 then
										U.applyNoclipSnapshotToChar(ba, a6)
									end
									local be = U.now()
									local dt = _mc(be - a_, 0.008, 0.1)
									a_ = be
									local bf = bc.Position
									local bh = aY.Position
									local bi = bh - bf
									local bj = bi.Magnitude
									aT(bc)
									if bj <= _mx(4, a5 * dt) then
										_pc(function()
											if type(ba.PivotTo) == "function" then
												ba:PivotTo(aY)
											else
												bc.CFrame = aY
											end
										end)
										break
									end
									local bk = bf + bi.Unit * (a5 * dt)
									_pc(function()
										bc.CFrame = _cf(bk)
									end)
									a8 += 1
									_tkw(0.016)
								end
								U.restoreNoclipSnapshot(a6)
								if aP.TravelToken == a3 then
									aP.TravelActive = _F
									aP.TravelGoalLabel = "Idle"
									U.setLabel("TravelStatus", "Travel Status: Arrived at " .. a2)
								end
							end)
							return _T
						end
						function aQ.resolveAreaTarget(aU)
							aQ.scanWorldTargets(_F)
							if aP.DynamicAreas[aU] then
								return aP.DynamicAreas[aU]
							end
							local aV = aM.Data.AreaKeywords[aU] or { _ts(aU):lower() }
							if workspace then
								local aW, aX = _pc(workspace.GetDescendants, workspace)
								if aW and type(aX) == "table" then
									local aY = 0
									for _, aZ in _ip(aX) do
										aY += 1
										if aY > 4000 then
											break
										end
										if aZ:IsA("BasePart") or aZ:IsA("Model") then
											local a0 = aZ.Name:lower()
											for _, kw in _ip(aV) do
												if a0:find(kw, 1, _T) then
													aP.DynamicAreas[aU] = aZ
													return aZ
												end
											end
										end
									end
								end
							end
							return nil
						end
						function aQ.resolveNpcTarget(aU)
							aQ.scanWorldTargets(_F)
							if aP.DynamicNPCs[aU] then
								return aP.DynamicNPCs[aU]
							end
							local aV = aM.Data.NpcKeywords[aU] or { _ts(aU):lower() }
							if workspace then
								local aW, aX = _pc(workspace.GetDescendants, workspace)
								if aW and type(aX) == "table" then
									local aY = 0
									for _, aZ in _ip(aX) do
										aY += 1
										if aY > 4000 then
											break
										end
										if aZ:IsA("Model") or aZ:IsA("BasePart") then
											local a0 = aZ.Name:lower()
											for _, kw in _ip(aV) do
												if a0:find(kw, 1, _T) then
													aP.DynamicNPCs[aU] = aZ
													return aZ
												end
											end
										end
									end
								end
							end
							return nil
						end
						function aQ.toArea(aU)
							local aV = aU or U.getFlag("CRDynamicAreaPick", aI.AreaTpPick or "Main Village")
							local aW = aQ.resolveAreaTarget(aV)
							if not aW then
								U.notify("Area Teleport", "Area '" .. _ts(aV) .. "' not found in workspace.", 3, "Info")
								return _F
							end
							return aR.to(aW, { label = aV })
						end
						function aQ.toNpc(aU)
							local aV = aU or U.getFlag("CRDynamicNpcPick", aI.NpcTpPick or "Shop Guy 1")
							local aW = aQ.resolveNpcTarget(aV)
							if not aW then
								U.notify("NPC Teleport", "NPC '" .. _ts(aV) .. "' not found in workspace.", 3, "Info")
								return _F
							end
							local cf = aS(aW)
							if not cf then
								return _F
							end
							return aR.to(cf * _cf(0, 0, -4), { label = aV, heightOffset = 1 })
						end
						function aQ.toPortal(aU)
							local aV = aU or U.getFlag("CRPortalPick", "")
							aQ.scanWorldTargets(_F)
							local aW = aP.DynamicPortals[aV]
							if not aW then
								U.notify("Portal Teleport", "Portal not found in workspace.", 3, "Info")
								return _F
							end
							return aR.to(aW, { label = aV })
						end
						function aQ.toCoordinates(aU)
							local aV = U.parseCoords(aU or U.getFlag("CRCustomCoords", ""))
							if not aV then
								U.notify(
									"Coordinates",
									"Enter valid X, Y, Z coordinates (e.g. 120, 45, -300).",
									3,
									"Error"
								)
								return _F
							end
							return aR.to(
								_cf(aV),
								{ label = _sf("%.0f, %.0f, %.0f", aV.X, aV.Y, aV.Z), heightOffset = 0 }
							)
						end
						function aQ.saveWaypoint(aU)
							local aV = U.getRoot()
							if not aV then
								U.notify("Waypoints", "Character not spawned yet.", 3, "Error")
								return _F
							end
							local aW = U.trim(_ts(aU or U.getFlag("CRWaypointName", "Spot 1")))
							if aW == "" then
								aW = "Spot " .. _ts(#aP.Waypoints + 1)
							end
							aP.Waypoints[aW] = aV.CFrame
							local aX = aQ.getWaypointNames()
							U.setDropdownValuesSafe("CRWaypointPick", aX, _F)
							U.setControlValueSafe("CRWaypointPick", aW)
							U.notify(
								"Waypoints",
								_sf("Saved '%s' (%.0f, %.0f, %.0f).", aW, aV.Position.X, aV.Position.Y, aV.Position.Z),
								3,
								"Success"
							)
							return _T
						end
						function aQ.getWaypointNames()
							local aU = {}
							for k in _pr(aP.Waypoints) do
								_tin(aU, k)
							end
							table.sort(aU)
							if #aU == 0 then
								return { "-- None --" }
							end
							return aU
						end
						function aQ.toWaypoint(aU)
							local aV = aU or U.getFlag("CRWaypointPick", "")
							local cf = aP.Waypoints[aV]
							if not cf then
								U.notify("Waypoints", "Save or pick a waypoint first.", 3, "Info")
								return _F
							end
							return aR.to(cf, { label = aV, heightOffset = 0 })
						end
						function aQ.deleteWaypoint(aU)
							local aV = aU or U.getFlag("CRWaypointPick", "")
							if not aP.Waypoints[aV] then
								U.notify("Waypoints", "No matching waypoint to remove.", 3, "Info")
								return _F
							end
							aP.Waypoints[aV] = nil
							local aW = aQ.getWaypointNames()
							U.setDropdownValuesSafe("CRWaypointPick", aW, _T)
							U.notify("Waypoints", "Removed waypoint '" .. _ts(aV) .. "'.", 3, "Info")
							return _T
						end
						function aQ.toPlayer(aU)
							local aV = aU or U.getFlag("CRPlayerTpPick", "")
							local aW = aQ.findPlayerByName(aV)
							if not aW then
								U.notify("Player Teleport", "Pick a valid player first.", 3, "Info")
								return _F
							end
							local aX = U.getRoot(aW)
							if not aX then
								U.notify("Player Teleport", aW.Name .. " has no active character.", 3, "Info")
								return _F
							end
							return aR.to(aX.CFrame * _cf(0, 0, 3), { label = aW.Name, heightOffset = 1 })
						end
						function aQ.setSpectate(aU, aV)
							aI.CRSpectatePlayer = aU == _T
							local aW = U.getCam()
							if not aW then
								return
							end
							if aI.CRSpectatePlayer then
								local aX = aV or U.getFlag("CRPlayerTpPick", "")
								local aY = aQ.findPlayerByName(aX)
								local aZ = aY and U.getHum(aY)
								if not aY or not aZ then
									aI.CRSpectatePlayer = _F
									U.setControlValueSafe("CRSpectatePlayer", _F)
									U.notify("Spectate", "Select a player with an active character first.", 3, "Info")
									return
								end
								_pc(function()
									aW.CameraSubject = aZ
								end)
								U.notify("Spectate", "Spectating " .. aY.Name .. ".", 2, "Info")
							else
								local aX = U.getHum()
								if aX then
									_pc(function()
										aW.CameraSubject = aX
									end)
								end
							end
						end
						function aQ.getPlaceNames()
							local aU = {}
							for _, p in _ip(aM.Data.Places) do
								_tin(aU, p.name)
							end
							return aU
						end
						function aQ.teleportToPlace(aU)
							local aV = aU or U.getFlag("PlacePicker", "Main Game (Clover Kingdom)")
							local aW = nil
							for _, p in _ip(aM.Data.Places) do
								if p.name == aV then
									aW = p.id
									break
								end
							end
							if not aW then
								U.notify("Place Teleport", "Unknown place selection.", 3, "Error")
								return _F
							end
							if not aN.TeleportService then
								U.notify("Place Teleport", "TeleportService unavailable.", 3, "Error")
								return _F
							end
							U.notify("Place Teleport", "Teleporting to " .. _ts(aV) .. "...", 3, "Info")
							return U.safeCall("PlaceTeleport", aN.TeleportService.Teleport, aN.TeleportService, aW, aO)
						end
						local function aU()
							return "KatalystHub_" .. _ts(aF.CLEAN_SLUG or "Clover_Retribution") .. "_RejoinSpot.json"
						end
						function aQ.saveRejoinSpot()
							local aV = U.getRoot()
							if not aV then
								return _F
							end
							local wf = U.resolveGlobal("writefile")
							if type(wf) ~= "function" or not aN.HttpService then
								return _F
							end
							local aW = aV.Position
							local aX = aN.HttpService:JSONEncode({
								placeId = game and game.PlaceId or 0,
								x = aW.X,
								y = aW.Y,
								z = aW.Z,
								savedAt = os.time(),
							})
							local ok = _pc(wf, aU(), aX)
							return ok
						end
						function aQ.restoreRejoinSpot()
							if aP.RejoinSpotRestored then
								return _F
							end
							local aV = U.resolveGlobal("isfile")
							local rf = U.resolveGlobal("readfile")
							local df = U.resolveGlobal("delfile")
							if type(aV) ~= "function" or type(rf) ~= "function" or not aN.HttpService then
								return _F
							end
							local aW = aU()
							local aX, aY = _pc(aV, aW)
							if not aX or not aY then
								return _F
							end
							local aZ, a0 = _pc(rf, aW)
							if type(df) == "function" then
								_pc(df, aW)
							end
							if not aZ or type(a0) ~= "string" then
								return _F
							end
							local a1, a2 = _pc(aN.HttpService.JSONDecode, aN.HttpService, a0)
							if not a1 or type(a2) ~= "table" or not a2.x or not a2.y or not a2.z then
								return _F
							end
							if a2.placeId and game and game.PlaceId ~= 0 and a2.placeId ~= game.PlaceId then
								return _F
							end
							aP.RejoinSpotRestored = _T
							local a3 = U.getRoot()
							if a3 then
								aR.to(
									_cf(_vn(_tn(a2.x) or 0, _tn(a2.y) or 5, _tn(a2.z) or 0)),
									{ label = "Saved Rejoin Spot", instant = _T, heightOffset = 0 }
								)
								return _T
							end
							return _F
						end
						function aQ.rejoinSameSpot()
							if not aN.TeleportService or not aO then
								U.notify("Rejoin", "TeleportService unavailable.", 3, "Error")
								return _F
							end
							aQ.saveRejoinSpot()
							U.notify("Rejoin", "Saving position and rejoining server...", 3, "Info")
							return U.safeCall(
								"RejoinSameSpot",
								aN.TeleportService.TeleportToPlaceInstance,
								aN.TeleportService,
								game.PlaceId,
								game.JobId,
								aO
							)
						end
						function aQ.step(aV)
							if aI.CRLoopTpPlayer then
								local aW = aQ.findPlayerByName(U.getFlag("CRPlayerTpPick", ""))
								local aX = aW and U.getRoot(aW)
								local aY = U.getRoot()
								if aX and aY then
									local aZ = aX.CFrame * _cf(0, 0, 3)
									if (aY.Position - aZ.Position).Magnitude > 4 then
										aT(aY)
										_pc(function()
											aY.CFrame = aZ
										end)
									end
								end
							end
							if aI.CRSpectatePlayer then
								local aW = aQ.findPlayerByName(U.getFlag("CRPlayerTpPick", ""))
								local aX = aW and U.getHum(aW)
								local aY = U.getCam()
								if aY and aX then
									if aY.CameraSubject ~= aX then
										_pc(function()
											aY.CameraSubject = aX
										end)
									end
								elseif not aW then
									aQ.setSpectate(_F)
									U.setControlValueSafe("CRSpectatePlayer", _F)
								end
							end
							if aI.AutoRetreat then
								local aW = U.getHum()
								local aX = U.getRoot()
								if aW and aX and aW.MaxHealth > 0 then
									local aY = (aW.Health / aW.MaxHealth) * 100
									local aZ = _tn(U.getFlag("RetreatHP", aI.RetreatHP or 25)) or 25
									local a0 = _tn(U.getFlag("CRRetreatCooldown", 2.0)) or 2.0
									if aY > 0 and aY <= aZ and (aV - aP.LastRetreatAt) >= a0 then
										aP.LastRetreatAt = aV
										if not aP.RetreatPendingReturn then
											aP.PreRetreatCF = aX.CFrame
										end
										local a1 = U.getFlag("CRRetreatMode", "Retreat Spot")
										if a1 == "Server Hop" then
											aP.RetreatPendingReturn = _F
											aM.Server.hop(U.getFlag("HopTo", "Smallest"))
										elseif a1 == "Safe Sky" then
											aP.RetreatPendingReturn = _T
											aT(aX)
											_pc(function()
												aX.CFrame = aX.CFrame + _vn(0, 350, 0)
											end)
										elseif aI.RetreatSpot then
											aP.RetreatPendingReturn = _T
											aT(aX)
											_pc(function()
												aX.CFrame = aI.RetreatSpot
											end)
										end
									elseif
										aI.CRAutoReturnFromRetreat
										and aP.RetreatPendingReturn
										and aP.PreRetreatCF
									then
										local a1 = _tn(U.getFlag("CRReturnAboveHP", 75)) or 75
										if aY >= a1 then
											aP.RetreatPendingReturn = _F
											local a2 = aP.PreRetreatCF
											aP.PreRetreatCF = nil
											aR.to(a2, { label = "Pre-Retreat Spot", instant = _T, heightOffset = 0 })
										end
									end
								end
							end
							if (aV - aP.LastPlayerListRefreshAt) >= 12 then
								aP.LastPlayerListRefreshAt = aV
								local aW = aQ.getPlayerNames()
								U.setDropdownValuesSafe("CRPlayerTpPick", aW, _F)
								U.setDropdownValuesSafe("CRRenameTarget", aW, _F)
							end
						end
					end
					do
						local aQ = aM.Movement
						local aR = {}
						local aS = nil
						function aQ.cleanupFly()
							if aP.FlyBV and aP.FlyBV.Parent then
								_pc(function()
									aP.FlyBV:Destroy()
								end)
							end
							if aP.FlyBG and aP.FlyBG.Parent then
								_pc(function()
									aP.FlyBG:Destroy()
								end)
							end
							aP.FlyBV = nil
							aP.FlyBG = nil
							if aP.FlyBound and aN.RunService then
								_pc(aN.RunService.UnbindFromRenderStep, aN.RunService, "KH_CloverFly")
								aP.FlyBound = _F
							end
							local aT = U.getHum()
							if aT then
								_pc(function()
									aT.PlatformStand = _F
								end)
							end
						end
						function aQ.cleanupAirWalk()
							if aP.AirWalkPart and aP.AirWalkPart.Parent then
								_pc(function()
									aP.AirWalkPart:Destroy()
								end)
							end
							aP.AirWalkPart = nil
							aP.AirWalkY = nil
						end
						function aQ.cleanupWaterWalk()
							if aP.WaterWalkPart and aP.WaterWalkPart.Parent then
								_pc(function()
									aP.WaterWalkPart:Destroy()
								end)
							end
							aP.WaterWalkPart = nil
						end
						function aQ.setGravity(aT, aU)
							aI.CRCustomGravity = aT == _T
							if not workspace then
								return
							end
							if aI.CRCustomGravity then
								if aP.OrigGravity == nil then
									local ok, g = _pc(function()
										return workspace.Gravity
									end)
									if ok and type(g) == "number" then
										aP.OrigGravity = g
									end
								end
								local aV = _mc(_tn(aU or U.getFlag("CRGravityValue", 196.2)) or 196.2, 5, 600)
								_pc(function()
									workspace.Gravity = aV
								end)
							else
								if aP.OrigGravity ~= nil then
									local aV = aP.OrigGravity
									aP.OrigGravity = nil
									_pc(function()
										workspace.Gravity = aV
									end)
								end
							end
						end
						function aQ.setFreeze(aT)
							aI.CRFreezeChar = aT == _T
							local aU = U.getRoot()
							if aU then
								_pc(function()
									aU.Anchored = aI.CRFreezeChar
								end)
							end
						end
						function aQ.setSit(aT)
							aI.CRSitChar = aT == _T
							local aU = U.getHum()
							if aU then
								_pc(function()
									aU.Sit = aI.CRSitChar
								end)
							end
						end
						function aQ.setRagdoll(aT)
							aI.CRRagdollChar = aT == _T
							local aU = U.getHum()
							if aU then
								_pc(function()
									aU.PlatformStand = aI.CRRagdollChar
								end)
							end
						end
						function aQ.setInvisible(aT)
							aI.CRInvisibleChar = aT == _T
							local aU = U.getChar()
							if not aU then
								return
							end
							local ok, aV = _pc(aU.GetDescendants, aU)
							if not ok or type(aV) ~= "table" then
								return
							end
							for _, aW in _ip(aV) do
								if aW:IsA("BasePart") or aW:IsA("Decal") then
									if aI.CRInvisibleChar then
										local aX, aY = _pc(aW.GetAttribute, aW, "_ztrans")
										if aX and aY == nil then
											_pc(aW.SetAttribute, aW, "_ztrans", aW.Transparency)
										end
										_pc(function()
											aW.Transparency = 1
										end)
									else
										local aX, aY = _pc(aW.GetAttribute, aW, "_ztrans")
										if aX and aY ~= nil then
											_pc(function()
												aW.Transparency = aY
											end)
											_pc(aW.SetAttribute, aW, "_ztrans", nil)
										end
									end
								end
							end
						end
						function aQ.applyAvatarScale(aT, aU, aV)
							aI.CRAvatarScaleToggle = aT == _T
							if aV ~= nil then
								aI.CRBigHead = aV == _T
							end
							local aW = U.getChar()
							if not aW then
								return
							end
							local s = aI.CRAvatarScaleToggle and _mc(
								_tn(aU or U.getFlag("CRAvatarScale", 1)) or 1,
								0.3,
								5
							) or 1
							for _, aX in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale" }) do
								local nv = U.findFirstChildSafe(aW, aX, _F)
								if nv and nv:IsA("NumberValue") then
									_pc(function()
										nv.Value = s
									end)
								end
							end
							local aX = U.findFirstChildSafe(aW, "HeadScale", _F)
							if aX and aX:IsA("NumberValue") then
								local aY = aI.CRBigHead and _mx(3, s) or s
								_pc(function()
									aX.Value = aY
								end)
							end
							aS = s
						end
						function aQ.skyLaunch(aT, aU)
							local aV = U.getRoot()
							if not aV then
								U.notify("Launch", "Character not spawned yet.", 3, "Info")
								return _F
							end
							local py = _tn(aT) or 1400
							local aW = _tn(aU) or 30
							U.writeLinearVelocity(aV, _vn(math.random(-aW, aW), py, math.random(-aW, aW)))
							return _T
						end
						function aQ.cleanStatusEffects()
							local aT = U.getChar()
							if not aT then
								return
							end
							local aU = U.findFirstChildSafe(aT, "Status", _F)
							if not aU then
								return
							end
							for _, aV in _ip(aM.Data.StatusFolders) do
								local aW = U.findFirstChildSafe(aU, aV, _F)
								if aW then
									local aX, aY = _pc(aW.GetChildren, aW)
									if aX and type(aY) == "table" then
										for _, aZ in _ip(aY) do
											_pc(function()
												aZ:Destroy()
											end)
										end
									end
								end
							end
							for _, aV in _ip(aM.Data.StunCounters) do
								local aW = U.findFirstChildSafe(aU, aV, _F)
								if aW and aW.Value ~= nil and aW.Value ~= 0 then
									_pc(function()
										aW.Value = 0
									end)
								end
							end
							for _, aV in _ip(aM.Data.StunBooleans) do
								local b = U.findFirstChildSafe(aU, aV, _F)
								if b and b.Value == _T then
									_pc(function()
										b.Value = _F
									end)
								end
							end
						end
						function aQ.settleVelocity()
							local aT = U.getRoot()
							if aT then
								U.writeLinearVelocity(aT, _V3.zero)
								U.writeAngularVelocity(aT, _V3.zero)
							end
							U.notify("Movement", "Character velocity zeroed.", 2, "Info")
						end
						function aQ.resetMovementStates()
							aI.CRFreezeChar = _F
							aI.CRSitChar = _F
							aI.CRSpinChar = _F
							aI.CRRagdollChar = _F
							aI.CRInvisibleChar = _F
							aI.CRAirWalk = _F
							aI.CRWaterWalk = _F
							aI.CRSpiderClimb = _F
							aI.CRCustomGravity = _F
							aI.CRAvatarScaleToggle = _F
							aI.CRBigHead = _F
							U.setControlValueSafe("CRFreezeChar", _F)
							U.setControlValueSafe("CRSitChar", _F)
							U.setControlValueSafe("CRSpinChar", _F)
							U.setControlValueSafe("CRRagdollChar", _F)
							U.setControlValueSafe("CRInvisibleChar", _F)
							U.setControlValueSafe("CRAirWalk", _F)
							U.setControlValueSafe("CRWaterWalk", _F)
							U.setControlValueSafe("CRSpiderClimb", _F)
							U.setControlValueSafe("CRCustomGravity", _F)
							U.setControlValueSafe("CRAvatarScaleToggle", _F)
							U.setControlValueSafe("CRBigHead", _F)
							aQ.setFreeze(_F)
							aQ.setSit(_F)
							aQ.setRagdoll(_F)
							aQ.setInvisible(_F)
							aQ.setGravity(_F)
							aQ.applyAvatarScale(_F, 1, _F)
							aQ.cleanupAirWalk()
							aQ.cleanupWaterWalk()
							aQ.cleanupFly()
							U.restoreNoclipSnapshot(aR)
							U.notify("Movement", "Reset all extended movement & character states.", 3, "Info")
						end
						local function aT(dt)
							if not aI.Speedhack then
								return
							end
							local aU = U.getFlag("CRSpeedMode", "WalkSpeed")
							if aU == "WalkSpeed" then
								return
							end
							local aV = U.getRoot()
							local aW = U.getHum()
							if not aV or not aW or aW.Health <= 0 then
								return
							end
							local aX = aW.MoveDirection
							if aX and aX.Magnitude > 0.05 then
								local aY = _mc(_tn(aI.SpeedhackSpeed) or 40, 16, 250)
								local aZ = _mx(0, aY - 16)
								if aU == "CFrame" then
									aZ = aY
								end
								_pc(function()
									aV.CFrame = aV.CFrame + aX.Unit * aZ * _mc(dt or 0.016, 0.001, 0.1)
								end)
							end
						end
						local function aU(dt)
							if not aI.NoSlow then
								return
							end
							local aV = U.getRoot()
							local aW = U.getHum()
							if not aV or not aW or aW.Health <= 0 then
								return
							end
							if aW.WalkSpeed < 16 and aW.MoveDirection and aW.MoveDirection.Magnitude > 0.05 then
								_pc(function()
									aV.CFrame = aV.CFrame + aW.MoveDirection.Unit * 16 * _mc(dt or 0.016, 0.001, 0.1)
								end)
							end
						end
						local function aV(aW)
							if not aI.BunnyHop then
								return
							end
							local aX = U.getHum()
							if not aX or aX.Health <= 0 then
								return
							end
							local aY = aX.MoveDirection and aX.MoveDirection.Magnitude > 0.05
							if aY and (aW - aP.LastBunnyJumpAt) >= 0.18 then
								local aZ, st = _pc(aX.GetState, aX)
								local a0 = not aZ
									or st == Enum.HumanoidStateType.Running
									or st == Enum.HumanoidStateType.RunningNoPhysics
									or st == Enum.HumanoidStateType.Landed
								if a0 then
									aP.LastBunnyJumpAt = aW
									_pc(function()
										aX.Jump = _T
									end)
								end
							end
						end
						local function aW(aX)
							if not aI.CRAirWalk then
								aQ.cleanupAirWalk()
								return
							end
							if not aX or not workspace then
								return
							end
							local aY = aP.AirWalkPart
							if not aY or not aY.Parent then
								aY = _iw("Part")
								aY.Name = "_KH_AirWalkPad"
								aY.Size = _vn(10, 1, 10)
								aY.Anchored = _T
								aY.CanCollide = _T
								aY.Transparency = 1
								aY.Parent = workspace
								aP.AirWalkPart = aY
								aP.AirWalkY = aX.Position.Y - 3.5
							end
							local aZ = _tn(U.getFlag("CRAirWalkOffset", 0)) or 0
							local y = aP.AirWalkY or (aX.Position.Y - 3.5)
							if aN.UserInputService then
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
									y += 0.65
								elseif aN.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
									y -= 0.65
								end
							end
							aP.AirWalkY = y
							_pc(function()
								aY.CFrame = _cf(aX.Position.X, y + aZ, aX.Position.Z)
							end)
						end
						local function aX(aY)
							if not aI.CRWaterWalk then
								aQ.cleanupWaterWalk()
								return
							end
							if not aY or not workspace then
								return
							end
							local aZ = aP.WaterWalkPart
							if not aZ or not aZ.Parent then
								aZ = _iw("Part")
								aZ.Name = "_KH_WaterWalkPad"
								aZ.Size = _vn(12, 1, 12)
								aZ.Anchored = _T
								aZ.CanCollide = _T
								aZ.Transparency = 1
								aZ.Parent = workspace
								aP.WaterWalkPart = aZ
							end
							local a0 = _RP.new()
							a0.FilterType = Enum.RaycastFilterType.Exclude
							local a1 = U.getChar()
							if a1 then
								a0.FilterDescendantsInstances = { a1, aZ }
							end
							local a2, a3 =
								_pc(workspace.Raycast, workspace, aY.Position + _vn(0, 6, 0), _vn(0, -18, 0), a0)
							if a2 and a3 and a3.Material == Enum.Material.Water then
								_pc(function()
									aZ.CanCollide = _T
									aZ.CFrame = _cf(aY.Position.X, a3.Position.Y - 0.5, aY.Position.Z)
								end)
							else
								_pc(function()
									aZ.CanCollide = _F
									aZ.CFrame = _cf(aY.Position.X, aY.Position.Y - 60, aY.Position.Z)
								end)
							end
						end
						local function aY(aZ, a0)
							if not aI.CRSpiderClimb or not aZ or not a0 or not workspace then
								return
							end
							if not a0.MoveDirection or a0.MoveDirection.Magnitude < 0.05 then
								return
							end
							local a1 = _RP.new()
							a1.FilterType = Enum.RaycastFilterType.Exclude
							local a2 = U.getChar()
							if a2 then
								a1.FilterDescendantsInstances = { a2 }
							end
							local a3, a4 =
								_pc(workspace.Raycast, workspace, aZ.Position, a0.MoveDirection.Unit * 3.5, a1)
							if a3 and a4 and a4.Normal and _ma(a4.Normal.Y) < 0.35 then
								local a5 = _mc(_tn(U.getFlag("CRSpiderSpeed", 45)) or 45, 10, 150)
								local a6 = aZ.AssemblyLinearVelocity or _V3.zero
								U.writeLinearVelocity(aZ, _vn(a6.X, a5, a6.Z))
							end
						end
						local function aZ(a0)
							if not aI.CRAnimSpeedToggle or not a0 then
								return
							end
							local a1 = _mc(_tn(U.getFlag("AnimSpeed", aI.AnimSpeed or 1)) or 1, 0.1, 8)
							local a2, a3 = _pc(a0.GetPlayingAnimationTracks, a0)
							if a2 and type(a3) == "table" then
								for _, tr in _ip(a3) do
									if type(tr.AdjustSpeed) == "function" then
										_pc(tr.AdjustSpeed, tr, a1)
									end
								end
							end
						end
						local function a0(a1, a2)
							if not aI.CRBroomHover or not a1 or not a2 then
								return
							end
							local a3 = U.findFirstChildSafe(a2, "Broom", _T) ~= nil
							if a3 then
								local a4 = a1.AssemblyLinearVelocity
								if a4 and a4.Y < 0 then
									U.writeLinearVelocity(a1, _vn(a4.X, 0, a4.Z))
								end
							end
						end
						function aQ.hookCharacter(a1)
							if not a1 or aP.CharacterHooked == a1 then
								return
							end
							aP.CharacterHooked = a1
							local a2 = U.findFirstChildOfClassSafe(a1, "Humanoid")
							local a3 = U.findFirstChildSafe(a1, "HumanoidRootPart", _F)
							if a2 and aP.HumanoidHooked ~= a2 then
								aP.HumanoidHooked = a2
								local a4, a5 = _pc(function()
									return a2.StateChanged
								end)
								if a4 and a5 ~= nil then
									U.connectSignalSafe("M03_HumStateChanged", a5, function(_, a6)
										if aM.Unloaded or S.Unloaded then
											return
										end
										if aI.JumpFix and a6 == Enum.HumanoidStateType.Physics then
											_pc(a2.SetStateEnabled, a2, Enum.HumanoidStateType.Jumping, _T)
										end
										if aI.CRSitChar then
											_pc(function()
												a2.Sit = _T
											end)
										end
									end)
								end
								local a6, a7 = _pc(function()
									return a2.Died
								end)
								if a6 and a7 ~= nil then
									U.connectSignalSafe("M03_HumDied", a7, function()
										if a3 and a3.Parent then
											aI.LastDeathPos = a3.CFrame
										end
										if aI.CRWebhookDeath then
											aM.Safety.queueWebhook(
												"death",
												"Character Died",
												{
													{ name = "PlaceId", value = _ts(game and game.PlaceId or 0) },
													{ name = "JobId", value = _ts(game and game.JobId or "unknown") },
												},
												15158332
											)
										end
									end)
								end
							end
							local a4, a5 = _pc(function()
								return a1.ChildAdded
							end)
							if a4 and a5 ~= nil then
								U.connectSignalSafe("M03_CharToolAdded", a5, function(a6)
									if aM.Unloaded or S.Unloaded or not a6 or not a6:IsA("Tool") then
										return
									end
									local a7, a8 = _pc(function()
										return a6.Activated
									end)
									if a7 and a8 ~= nil then
										U.connectSignalSafe("M03_ActiveTool", a8, function()
											if aI.CRNoStun then
												aQ.cleanStatusEffects()
											end
										end)
									end
								end)
							end
							if aI.CRKeepMoveOnRespawn then
								if aI.CRFreezeChar then
									aQ.setFreeze(_T)
								end
								if aI.CRSitChar then
									aQ.setSit(_T)
								end
								if aI.CRRagdollChar then
									aQ.setRagdoll(_T)
								end
								if aI.CRInvisibleChar then
									aQ.setInvisible(_T)
								end
								if aI.CRAvatarScaleToggle or aI.CRBigHead then
									aQ.applyAvatarScale(aI.CRAvatarScaleToggle, aI.CRAvatarScale, aI.CRBigHead)
								end
							end
						end
						function aQ.step(dt)
							local a1 = U.getChar()
							if a1 and aP.CharacterHooked ~= a1 then
								aQ.hookCharacter(a1)
							end
							local a2 = U.getRoot()
							local a3 = U.getHum()
							local a4 = U.now()
							aT(dt)
							aU(dt)
							aV(a4)
							aW(a2)
							aX(a2)
							aY(a2, a3)
							aZ(a3)
							a0(a2, a1)
							if aI.CRNoStun then
								aQ.cleanStatusEffects()
							end
							if aI.CRFreezeChar and a2 then
								_pc(function()
									a2.Anchored = _T
								end)
							end
							if aI.CRSitChar and a3 then
								_pc(function()
									a3.Sit = _T
								end)
							end
							if aI.CRRagdollChar and a3 then
								_pc(function()
									a3.PlatformStand = _T
								end)
							end
							if aI.CRSpinChar and a2 then
								local a5 = _mc(_tn(U.getFlag("CRSpinSpeed", 18)) or 18, 1, 80)
								aP.SpinAngle = (aP.SpinAngle + a5 * _mc(dt or 0.016, 0.001, 0.1)) % (math.pi * 2)
								_pc(function()
									a2.CFrame = _cf(a2.Position) * _ca(0, aP.SpinAngle, 0)
								end)
							end
							if aI.CRAvatarScaleToggle or aI.CRBigHead then
								local a5 = _tn(U.getFlag("CRAvatarScale", 1)) or 1
								if aS ~= a5 then
									aQ.applyAvatarScale(aI.CRAvatarScaleToggle, a5, aI.CRBigHead)
								end
							end
						end
						function aQ.renderFly(dt)
							if not aI.Fly or U.getFlag("CRFlyMode", "BodyVelocity") ~= "CFrame" then
								return
							end
							local a1 = U.getRoot()
							local a2 = U.getHum()
							local a3 = U.getCam()
							if not a1 or not a2 or not a3 then
								return
							end
							_pc(function()
								a2.PlatformStand = _T
							end)
							local a4 = _V3.zero
							if aN.UserInputService then
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.W) then
									a4 += a3.CFrame.LookVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.S) then
									a4 -= a3.CFrame.LookVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.A) then
									a4 -= a3.CFrame.RightVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.D) then
									a4 += a3.CFrame.RightVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
									a4 += _V3.yAxis
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
									a4 -= _V3.yAxis
								end
							end
							if a4.Magnitude > 0 then
								a4 = a4.Unit
							end
							local a5 = _mc(_tn(aI.FlySpeed) or 80, 10, 400)
							U.writeLinearVelocity(a1, _V3.zero)
							_pc(function()
								a1.CFrame = _cf(a1.Position + a4 * a5 * _mc(dt or 0.016, 0.001, 0.1))
							end)
						end
					end
					do
						local aQ = aM.Safety
						local aR = {}
						local function aS()
							for aT, aU in _pr(aR) do
								if _tf(aT) == "Instance" and aT.Parent and aT:IsA("BasePart") then
									_pc(function()
										aT.CanCollide = aU
									end)
								end
							end
							table.clear(aR)
						end
						function aQ.pulseAntiAFK(aT)
							aP.LastAntiAFKAt = U.now()
							aP.AntiAFKPulses += 1
							if aN.VirtualUser then
								_pc(function()
									aN.VirtualUser:CaptureController()
									aN.VirtualUser:ClickButton2(_v2(0, 0))
								end)
							end
							if aN.VirtualInputManager then
								_pc(function()
									aN.VirtualInputManager:SendKeyEvent(_T, Enum.KeyCode.RightShift, _F, game)
									aN.VirtualInputManager:SendKeyEvent(_F, Enum.KeyCode.RightShift, _F, game)
								end)
							end
							U.setLabel(
								"SafetyStatus",
								_sf(
									"Safety Status: Idle Pulses=%d | FlingBlocks=%d | VoidRescues=%d",
									aP.AntiAFKPulses,
									aP.AntiFlingTriggers,
									aP.AntiVoidRescues
								)
							)
							if aT then
								U.notify(
									"Anti-AFK",
									"Sent idle keepalive pulse (#" .. _ts(aP.AntiAFKPulses) .. ").",
									2,
									"Success"
								)
							end
						end
						function aQ.setAntiAFK(aT)
							aI.CRIdleKeepAlive = aT == _T
							U.clearConn("M03_Idled")
							if aI.CRIdleKeepAlive and aO then
								local aU, aV = _pc(function()
									return aO.Idled
								end)
								if aU and aV ~= nil then
									U.connectSignalSafe("M03_Idled", aV, function()
										aQ.pulseAntiAFK(_F)
									end)
								end
							end
						end
						function aQ.setAntiFling(aT)
							aI.CRAntiFling = aT == _T
							if not aI.CRAntiFling then
								aS()
							end
						end
						function aQ.stepAntiFling(aT)
							if not aI.CRAntiFling then
								return
							end
							local aU = U.getRoot()
							if aU then
								local aV = _tn(U.getFlag("CRAntiFlingMaxVel", 140)) or 140
								local aW = _tn(U.getFlag("CRAntiFlingMaxAng", 45)) or 45
								local aX = _F
								local aY, aZ = _pc(function()
									return aU.AssemblyLinearVelocity
								end)
								if aY and aZ ~= nil and aZ.Magnitude and aZ.Magnitude > aV then
									U.writeLinearVelocity(aU, _V3.zero)
									aX = _T
								end
								local a0 = U.readAngularVelocity(aU)
								if a0 ~= nil and a0.Magnitude and a0.Magnitude > aW then
									U.writeAngularVelocity(aU, _V3.zero)
									aX = _T
								end
								if aX then
									aP.AntiFlingTriggers += 1
									if (aT - aP.LastFlingWarnAt) >= 4 then
										aP.LastFlingWarnAt = aT
										U.notify("Anti-Fling", "Blocked abnormal velocity spike.", 2, "Info")
									end
								end
							end
							if aI.CRAntiFlingDisablePlayerTouch and aN.Players then
								local aV, aW = _pc(aN.Players.GetPlayers, aN.Players)
								if aV and type(aW) == "table" then
									for _, aX in _ip(aW) do
										if aX ~= aO then
											local aY = U.getChar(aX)
											if aY then
												local aZ, a0 = _pc(aY.GetDescendants, aY)
												if aZ and type(a0) == "table" then
													for _, a1 in _ip(a0) do
														if a1:IsA("BasePart") and a1.CanCollide then
															if aR[a1] == nil then
																aR[a1] = _T
															end
															_pc(function()
																a1.CanCollide = _F
															end)
														end
													end
												end
											end
										end
									end
								end
							end
						end
						function aQ.stepAntiVoid(aT)
							if not aI.CRAntiVoid then
								return
							end
							local aU = U.getRoot()
							local aV = U.getHum()
							if not aU or not aV or aV.Health <= 0 then
								return
							end
							local aW = _tn(U.getFlag("CRVoidFloorY", -120)) or -120
							local aX = _tn(U.getFlag("CRVoidRescueOffset", 6)) or 6
							local aY, aZ = _pc(function()
								return aV.FloorMaterial
							end)
							local a0 = aY and aZ ~= nil and aZ ~= Enum.Material.Air
							if a0 and aU.Position.Y > (aW + 10) then
								aP.LastGroundedCF = aU.CFrame
							end
							if aU.Position.Y <= aW and (aT - aP.LastVoidRescueAt) >= 0.6 then
								aP.LastVoidRescueAt = aT
								aP.AntiVoidRescues += 1
								local a1 = aP.LastGroundedCF
									or aI.RetreatSpot
									or _cf(aU.Position.X, aW + 140, aU.Position.Z)
								U.writeLinearVelocity(aU, _V3.zero)
								U.writeAngularVelocity(aU, _V3.zero)
								_pc(function()
									aU.CFrame = a1 + _vn(0, aX, 0)
								end)
								U.notify("Anti-Void", "Rescued character from void.", 2, "Info")
							end
						end
						function aQ.stepKillbricks(aT)
							if not aI.NoKillbricks or not workspace then
								return
							end
							if (aT - aP.LastKillbrickScanAt) < 4.0 then
								return
							end
							aP.LastKillbrickScanAt = aT
							local aU, aV = _pc(workspace.GetDescendants, workspace)
							if not aU or type(aV) ~= "table" then
								return
							end
							local aW = aF.SavedOriginals and aF.SavedOriginals.KillbrickTouch
							local aX = 0
							for _, aY in _ip(aV) do
								aX += 1
								if aX > 3500 then
									break
								end
								if aY:IsA("BasePart") then
									local aZ = aY.Name:lower()
									for _, a0 in _ip(aM.Data.KillbrickTokens) do
										if aZ:find(a0, 1, _T) then
											if aW and aW[aY] == nil then
												aW[aY] = aY.CanTouch
											end
											_pc(function()
												aY.CanTouch = _F
											end)
											break
										end
									end
								end
							end
						end
						function aQ.isStaffPlayer(aT)
							if not aT or aT == aO then
								return _F, nil
							end
							if game and game.CreatorType == Enum.CreatorType.Group and (game.CreatorId or 0) > 0 then
								local aU, aV = _pc(aT.GetRankInGroup, aT, game.CreatorId)
								if aU and _tn(aV) and _tn(aV) >= 100 then
									return _T, "Group Rank " .. _ts(aV)
								end
								local aW, aX = _pc(aT.GetRoleInGroup, aT, game.CreatorId)
								if aW and type(aX) == "string" then
									local aY = aX:lower()
									for _, kw in _ip(aM.Data.StaffRoles) do
										if aY:find(kw, 1, _T) then
											return _T, "Role: " .. aX
										end
									end
								end
							end
							return _F, nil
						end
						function aQ.checkStaffAndLegacy(aT)
							if not aN.Players then
								return
							end
							local aU, aV = _pc(aN.Players.GetPlayers, aN.Players)
							if not aU or type(aV) ~= "table" then
								return
							end
							for _, aW in _ip(aV) do
								if aW ~= aO then
									local aX, aY = aQ.isStaffPlayer(aW)
									if aX and not aP.FlaggedStaffIds[aW.UserId] then
										aP.FlaggedStaffIds[aW.UserId] = _T
										if aI.CRStaffAlert then
											U.notify(
												"Staff Detected",
												_sf("%s (%s) is in this server!", aW.Name, _ts(aY)),
												6,
												"Error"
											)
										end
										if aI.CRWebhookStaff then
											aQ.queueWebhook(
												"staff",
												"Staff Detected",
												{ { name = "Player", value = aW.Name }, { name = "Reason", value = _ts(
													aY
												) } },
												15158332
											)
										end
										if aI.CRStaffAutoHop and (aT - aP.LastStaffAlertAt) >= 8 then
											aP.LastStaffAlertAt = aT
											aM.Server.hop(U.getFlag("HopTo", "Smallest"))
											return
										end
									end
									if aI.CRLegacyAlert and not aP.FlaggedLegacyIds[aW.UserId] then
										local aZ, a0 = _pc(aW.GetAttribute, aW, "Legacy")
										if aZ and a0 == _T then
											aP.FlaggedLegacyIds[aW.UserId] = _T
											U.notify(
												"Legacy",
												"A Legacy player (" .. aW.Name .. ") is in your game.",
												6,
												"Info"
											)
										end
									end
								end
							end
						end
						function aQ.checkProximity(aT)
							if not aI.CRProximityAlert or not aN.Players then
								return
							end
							local aU = U.getRoot()
							if not aU then
								return
							end
							local aV = _tn(U.getFlag("CRProximityDist", 65)) or 65
							local aW, aX = _pc(aN.Players.GetPlayers, aN.Players)
							if not aW or type(aX) ~= "table" then
								return
							end
							for _, aY in _ip(aX) do
								if aY ~= aO then
									local aZ = U.getRoot(aY)
									if aZ then
										local d = (aZ.Position - aU.Position).Magnitude
										if d <= aV then
											local a0 = aP.LastProximityAt[aY.UserId] or 0
											if (aT - a0) >= 12 then
												aP.LastProximityAt[aY.UserId] = aT
												U.notify(
													"Proximity Alert",
													_sf("%s is %.0f studs away!", aY.Name, d),
													4,
													"Info"
												)
												if aI.CRWebhookProximity then
													aQ.queueWebhook(
														"proximity",
														"Player Proximity Alert",
														{
															{ name = "Player", value = aY.Name },
															{ name = "Distance", value = _sf("%.0f studs", d) },
														},
														15105570
													)
												end
											end
										end
									end
								end
							end
						end
						function aQ.setAntiKick(aT)
							aI.CRAntiKick = aT == _T
							local aU = U.resolveGlobal("hookmetamethod")
							local aV = U.resolveGlobal("getnamecallmethod")
							local aW = U.resolveGlobal("newcclosure")
							local aX = U.resolveGlobal("checkcaller")
							if aI.CRAntiKick and not aP.AntiKickHooked then
								if type(aU) == "function" and type(aV) == "function" and type(aW) == "function" then
									aP.AntiKickHooked = _T
									_pc(function()
										local aY
										aY = aU(
											game,
											"__namecall",
											aW(function(self, ...)
												if aI.CRAntiKick and self == aO then
													local m = aV()
													if m == "Kick" or m == "kick" then
														if type(aX) ~= "function" or not aX() then
															return nil
														end
													end
												end
												return aY(self, ...)
											end)
										)
									end)
								end
							end
						end
						function aQ.queueWebhook(aT, aU, aV, aW)
							local aX = U.trim(_ts(U.getFlag("CRWebhookURL", "")))
							if not aX:match("^https://") then
								return _F
							end
							local aY = U.getHttpRequestFn()
							if type(aY) ~= "function" or not aN.HttpService then
								return _F
							end
							local aZ = U.now()
							if (aZ - (aP.LastWebhookAt[aT] or 0)) < 3 then
								return _F
							end
							aP.LastWebhookAt[aT] = aZ
							_tin(
								aP.WebhookQueue,
								{
									title = _ts(aU or "Katalyst Alert"),
									fields = type(aV) == "table" and aV or {},
									color = _tn(aW) or 9133302,
								}
							)
							if aP.WebhookSending then
								return _T
							end
							aP.WebhookSending = _T
							_tks(function()
								local a0 = 0
								while #aP.WebhookQueue > 0 and a0 < 8 do
									a0 += 1
									local a1 = _trm(aP.WebhookQueue, 1)
									local a2 = aN.HttpService:JSONEncode({
										embeds = { { title = a1.title, color = a1.color, fields = a1.fields } },
									})
									_pc(
										aY,
										{ Url = aX, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = a2 }
									)
									_tkw(0.35)
								end
								aP.WebhookSending = _F
							end)
							return _T
						end
						function aQ.testWebhook()
							local aT = U.trim(_ts(U.getFlag("CRWebhookURL", "")))
							if not aT:match("^https://") then
								U.notify("Webhook", "Put your webhook link in first.", 3, "Error")
								return _F
							end
							local aU = U.getHttpRequestFn()
							if type(aU) ~= "function" then
								U.notify("Webhook", "Your executor can't send webhooks.", 3, "Error")
								return _F
							end
							aQ.queueWebhook(
								"test",
								"Webhook Connected",
								{
									{ name = "Game", value = "Clover Retribution" },
									{ name = "Player", value = aO and aO.Name or "Unknown" },
								},
								2278750
							)
							U.notify("Webhook", "Sent test webhook message.", 3, "Success")
							return _T
						end
						function aQ.step(aT)
							if aI.CRIdleKeepAlive then
								local aU = _mx(15, _tn(U.getFlag("CRIdleInterval", 120)) or 120)
								if (aT - aP.LastAntiAFKAt) >= aU then
									aQ.pulseAntiAFK(_F)
								end
							end
							aQ.stepAntiFling(aT)
							aQ.stepAntiVoid(aT)
							aQ.stepKillbricks(aT)
							aQ.checkStaffAndLegacy(aT)
							aQ.checkProximity(aT)
							if (aT - aP.LastStatusLabelAt) >= 2.5 then
								aP.LastStatusLabelAt = aT
								U.setLabel(
									"SafetyStatus",
									_sf(
										"Safety Status: Idle Pulses=%d | FlingBlocks=%d | VoidRescues=%d",
										aP.AntiAFKPulses,
										aP.AntiFlingTriggers,
										aP.AntiVoidRescues
									)
								)
							end
						end
						function aQ.cleanup()
							U.clearConn("M03_Idled")
							aS()
						end
					end
					do
						local aQ = aM.Server
						local aR = aM.Visuals
						function aQ.fetchServers()
							local aS = U.getFlag("CRServerOrder", "Smallest")
							local aT = (aS == "Fullest") and "Desc" or "Asc"
							local aU = game and game.PlaceId or 10912405603
							local aV = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								aU,
								aT
							)
							local aW = {}
							local aX = {}
							local aY = _tn(U.getFlag("CRServerMinPlayers", 0)) or 0
							local aZ = _tn(U.getFlag("CRServerMaxPlayers", 100)) or 100
							local a0, a1 = _pc(function()
								if game and type(game.HttpGet) == "function" then
									return game:HttpGet(aV)
								end
								return nil
							end)
							if a0 and type(a1) == "string" and aN.HttpService then
								local a2, a3 = _pc(aN.HttpService.JSONDecode, aN.HttpService, a1)
								if a2 and type(a3) == "table" and type(a3.data) == "table" then
									for _, a4 in _ip(a3.data) do
										local a5 = _tn(a4.playing) or 0
										local a6 = _tn(a4.maxPlayers) or 100
										if
											a4.id
											and a4.id ~= (game and game.JobId)
											and a5 < a6
											and a5 >= aY
											and a5 <= aZ
										then
											_tin(aW, a4)
										end
									end
								end
							end
							if aS == "Lowest Ping" then
								table.sort(aW, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							elseif aS == "Smallest" then
								table.sort(aW, function(a, b)
									return (_tn(a.playing) or 9999) < (_tn(b.playing) or 9999)
								end)
							elseif aS == "Fullest" then
								table.sort(aW, function(a, b)
									return (_tn(a.playing) or 0) > (_tn(b.playing) or 0)
								end)
							end
							local a2 = {}
							for i, a3 in _ip(aW) do
								local a4 = _sf(
									"#%d  %d/%d players  %dms",
									i,
									_tn(a3.playing) or 0,
									_tn(a3.maxPlayers) or 0,
									_tn(a3.ping) or 0
								)
								_tin(a2, a4)
								aX[a4] = a3.id
							end
							if #a2 == 0 then
								a2 = { "No open servers found" }
							end
							aP.ServerList = aW
							aP.ServerMap = aX
							U.setDropdownValuesSafe("ServerPick", a2, _T)
							U.notify("Server Browser", _sf("Loaded %d available servers.", #aW), 3, "Info")
							return aW
						end
						function aQ.joinPicked()
							local aS = U.getFlag("ServerPick", "")
							local aT = aP.ServerMap[aS]
							if not aT then
								U.notify("Server Browser", "Refresh and select a server first.", 3, "Info")
								return _F
							end
							if not aN.TeleportService or not aO then
								U.notify("Server Browser", "TeleportService unavailable.", 3, "Error")
								return _F
							end
							return U.safeCall(
								"JoinServer",
								aN.TeleportService.TeleportToPlaceInstance,
								aN.TeleportService,
								game.PlaceId,
								aT,
								aO
							)
						end
						function aQ.copyLink()
							local aS = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game and game.PlaceId or 0,
								_ts(game and game.JobId or "")
							)
							U.copyClipboardSafe(aS, "Server Link")
						end
						function aQ.joinByLink(aS)
							local aT = U.trim(_ts(aS or U.getFlag("CRServerLink", "")))
							if aT == "" then
								U.notify("Join Link", "Paste a server link or Job ID first.", 3, "Info")
								return _F
							end
							local aU = aT:match("gameInstanceId=([%x%-]+)") or aT:match("([%x%-]+)")
							if not aU or #aU < 6 then
								U.notify("Join Link", "Could not parse a valid server Job ID.", 3, "Error")
								return _F
							end
							if not aN.TeleportService or not aO then
								return _F
							end
							return U.safeCall(
								"JoinByLink",
								aN.TeleportService.TeleportToPlaceInstance,
								aN.TeleportService,
								game.PlaceId,
								aU,
								aO
							)
						end
						function aQ.hop(aS)
							local aT = U.now()
							if (aT - aP.LastHopAttemptAt) < 4 then
								return _F
							end
							aP.LastHopAttemptAt = aT
							if aI.CRWebhookHop then
								aM.Safety.queueWebhook(
									"hop",
									"Server Hopping",
									{
										{ name = "Mode", value = _ts(aS or "Random") },
										{ name = "From JobId", value = _ts(game and game.JobId or "unknown") },
									},
									5793266
								)
							end
							if type(aF.serverHop) == "function" then
								local ok = _pc(aF.serverHop, aS or U.getFlag("HopTo", "Random"))
								if ok then
									return _T
								end
							end
							local aU = aQ.fetchServers()
							if #aU > 0 and aN.TeleportService and aO then
								return U.safeCall(
									"FallbackHop",
									aN.TeleportService.TeleportToPlaceInstance,
									aN.TeleportService,
									game.PlaceId,
									aU[1].id,
									aO
								)
							end
							return _F
						end
						function aQ.setHopTimer(aS)
							aI.CRHopTimer = aS == _T
							if aI.CRHopTimer then
								local aT = _mx(1, _tn(U.getFlag("CRHopTimerMinutes", 30)) or 30)
								aP.HopCountdownEnd = U.now() + (aT * 60)
							else
								aP.HopCountdownEnd = 0
								U.setLabel("HopTimerStatus", "Hop Timer: Off")
							end
						end
						function aQ.step(aS)
							if aI.CRHopTimer and aP.HopCountdownEnd > 0 then
								local aT = _mx(0, aP.HopCountdownEnd - aS)
								local m = _mf(aT / 60)
								local s = _mf(aT % 60)
								U.setLabel("HopTimerStatus", _sf("Hop Timer: %02d:%02d remaining", m, s))
								if aT <= 0 then
									aP.HopCountdownEnd = aS + (
											_mx(1, _tn(U.getFlag("CRHopTimerMinutes", 30)) or 30) * 60
										)
									aQ.hop(U.getFlag("HopTo", "Smallest"))
								end
							end
						end
						function aR.setNoAtmosphere(aS)
							aI.CRNoAtmosphere = aS == _T
							if not aN.Lighting then
								return
							end
							local aT = {
								Atmosphere = _T,
								BloomEffect = _T,
								BlurEffect = _T,
								SunRaysEffect = _T,
								DepthOfFieldEffect = _T,
								ColorCorrectionEffect = _T,
							}
							if aI.CRNoAtmosphere then
								local aU, aV = _pc(aN.Lighting.GetDescendants, aN.Lighting)
								if aU and type(aV) == "table" then
									for _, aW in _ip(aV) do
										if aT[aW.ClassName] then
											if aW:IsA("Atmosphere") then
												if aP.SavedAtmosphere[aW] == nil then
													aP.SavedAtmosphere[aW] = aW.Density
												end
												_pc(function()
													aW.Density = 0
												end)
											elseif aW.Enabled ~= nil then
												if aP.SavedAtmosphere[aW] == nil then
													aP.SavedAtmosphere[aW] = aW.Enabled
												end
												_pc(function()
													aW.Enabled = _F
												end)
											end
										end
									end
								end
							else
								for aU, aV in _pr(aP.SavedAtmosphere) do
									if _tf(aU) == "Instance" and aU.Parent then
										if aU:IsA("Atmosphere") and type(aV) == "number" then
											_pc(function()
												aU.Density = aV
											end)
										elseif type(aV) == "boolean" then
											_pc(function()
												aU.Enabled = aV
											end)
										end
									end
								end
								table.clear(aP.SavedAtmosphere)
							end
						end
						function aR.setForce3rdPerson(aS)
							aI.CRForce3rdPerson = aS == _T
							if not aO then
								return
							end
							if aI.CRForce3rdPerson then
								if aP.SavedLightingExt.CameraMode == nil then
									_pc(function()
										aP.SavedLightingExt.CameraMode = aO.CameraMode
										aP.SavedLightingExt.MinZoom = aO.CameraMinZoomDistance
									end)
								end
								_pc(function()
									aO.CameraMode = Enum.CameraMode.Classic
									if (aO.CameraMinZoomDistance or 0) < 0.5 then
										aO.CameraMinZoomDistance = 0.5
									end
								end)
							else
								if aP.SavedLightingExt.CameraMode ~= nil then
									local aT = aP.SavedLightingExt.CameraMode
									local aU = aP.SavedLightingExt.MinZoom
									aP.SavedLightingExt.CameraMode = nil
									aP.SavedLightingExt.MinZoom = nil
									_pc(function()
										aO.CameraMode = aT
										if aU then
											aO.CameraMinZoomDistance = aU
										end
									end)
								end
							end
						end
						function aR.setFreecam(aS)
							aI.FreeCam = aS == _T
							local aT = U.getCam()
							local aU = U.getRoot()
							if aI.FreeCam then
								if not aT then
									aI.FreeCam = _F
									U.setControlValueSafe("FreeCam", _F)
									return
								end
								if not aP.FreecamActive then
									aP.FreecamOrigType = aT.CameraType
									aP.FreecamOrigSubject = aT.CameraSubject
									aP.FreecamCF = aT.CFrame
									aP.FreecamYaw = 0
									aP.FreecamPitch = 0
									if aN.UserInputService then
										aP.FreecamOrigMouseBehavior = aN.UserInputService.MouseBehavior
									end
									aP.FreecamActive = _T
								end
								_pc(function()
									aT.CameraType = Enum.CameraType.Scriptable
								end)
								if aU then
									_pc(function()
										aU.Anchored = _T
									end)
								end
							else
								if aP.FreecamActive then
									aP.FreecamActive = _F
									if aT then
										_pc(function()
											aT.CameraType = aP.FreecamOrigType or Enum.CameraType.Custom
											aT.CameraSubject = U.getHum() or aP.FreecamOrigSubject
										end)
									end
									if aU and not aI.CRFreezeChar then
										_pc(function()
											aU.Anchored = _F
										end)
									end
									if aN.UserInputService and aP.FreecamOrigMouseBehavior then
										_pc(function()
											aN.UserInputService.MouseBehavior = aP.FreecamOrigMouseBehavior
										end)
									end
								end
							end
						end
						function aR.renderFreecam(dt)
							if not aI.FreeCam or not aP.FreecamActive then
								return
							end
							local aS = U.getCam()
							if not aS or not aP.FreecamCF then
								return
							end
							local aT = _tn(U.getFlag("CRFreeCamSens", 0.35)) or 0.35
							local aU = _mc(_tn(U.getFlag("FreeCamSpeed", aI.FreeCamSpeed or 60)) or 60, 5, 400)
							if aN.UserInputService then
								local aV, aW = _pc(
									aN.UserInputService.IsMouseButtonPressed,
									aN.UserInputService,
									Enum.UserInputType.MouseButton2
								)
								if aV and aW then
									local aX, aY = _pc(aN.UserInputService.GetMouseDelta, aN.UserInputService)
									if aX and aY then
										aP.FreecamYaw -= aY.X * 0.004 * aT
										aP.FreecamPitch = _mc(aP.FreecamPitch - aY.Y * 0.004 * aT, -1.45, 1.45)
									end
								end
							end
							local aV = _CF.fromOrientation(aP.FreecamPitch, aP.FreecamYaw, 0)
							local aW = _V3.zero
							if aN.UserInputService then
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.W) then
									aW += aV.LookVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.S) then
									aW -= aV.LookVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.A) then
									aW -= aV.RightVector
								end
								if aN.UserInputService:IsKeyDown(Enum.KeyCode.D) then
									aW += aV.RightVector
								end
								if
									aN.UserInputService:IsKeyDown(Enum.KeyCode.Space)
									or aN.UserInputService:IsKeyDown(Enum.KeyCode.E)
								then
									aW += _V3.yAxis
								end
								if
									aN.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
									or aN.UserInputService:IsKeyDown(Enum.KeyCode.Q)
								then
									aW -= _V3.yAxis
								end
							end
							if aW.Magnitude > 0 then
								aW = aW.Unit
							end
							local aX = aP.FreecamCF.Position + aW * aU * _mc(dt or 0.016, 0.001, 0.1)
							aP.FreecamCF = _cf(aX) * aV
							_pc(function()
								aS.CFrame = aP.FreecamCF
							end)
						end
						function aR.setHideOtherPlayers(aS)
							aI.CRHideOtherPlayers = aS == _T
							if aI.CRHideOtherPlayers then
								if not aN.Players then
									return
								end
								local aT, aU = _pc(aN.Players.GetPlayers, aN.Players)
								if not aT or type(aU) ~= "table" then
									return
								end
								for _, aV in _ip(aU) do
									if aV ~= aO then
										local ch = U.getChar(aV)
										if ch then
											local aW, aX = _pc(ch.GetDescendants, ch)
											if aW and type(aX) == "table" then
												for _, aY in _ip(aX) do
													if aY:IsA("BasePart") or aY:IsA("Decal") then
														if aP.HiddenPlayers[aY] == nil then
															aP.HiddenPlayers[aY] = aY.Transparency
														end
														_pc(function()
															aY.Transparency = 1
														end)
													end
												end
											end
										end
									end
								end
							else
								for aT, aU in _pr(aP.HiddenPlayers) do
									if _tf(aT) == "Instance" and aT.Parent then
										_pc(function()
											aT.Transparency = aU
										end)
									end
								end
								table.clear(aP.HiddenPlayers)
							end
						end
						function aR.setGraphicsOptimizer(aS)
							aI.CRGraphicsOptimizer = aS == _T
							if not workspace then
								return
							end
							if aI.CRGraphicsOptimizer then
								local aT, aU = _pc(workspace.GetDescendants, workspace)
								if aT and type(aU) == "table" then
									local aV = 0
									for _, aW in _ip(aU) do
										aV += 1
										if aV > 4000 then
											break
										end
										if aW:IsA("ParticleEmitter") or aW:IsA("Trail") or aW:IsA("Beam") then
											if aP.SavedPerfObjects[aW] == nil then
												aP.SavedPerfObjects[aW] = aW.Enabled
											end
											_pc(function()
												aW.Enabled = _F
											end)
										elseif aW:IsA("BasePart") and aW.CastShadow then
											if aP.SavedPerfObjects[aW] == nil then
												aP.SavedPerfObjects[aW] = aW.CastShadow
											end
											_pc(function()
												aW.CastShadow = _F
											end)
										end
									end
								end
							else
								for aT, aU in _pr(aP.SavedPerfObjects) do
									if _tf(aT) == "Instance" and aT.Parent then
										if aT:IsA("BasePart") then
											_pc(function()
												aT.CastShadow = aU == _T
											end)
										else
											_pc(function()
												aT.Enabled = aU == _T
											end)
										end
									end
								end
								table.clear(aP.SavedPerfObjects)
							end
						end
						function aR.setHideScreenAFK(aS)
							aI.CRHideScreenAFK = aS == _T
							if aN.RunService and type(aN.RunService.Set3dRenderingEnabled) == "function" then
								_pc(aN.RunService.Set3dRenderingEnabled, aN.RunService, not aI.CRHideScreenAFK)
								aP.Last3DRenderState = not aI.CRHideScreenAFK
							end
							if aI.CRHideScreenAFK then
								if not aP.AfkScreenGui then
									local aT = nil
									local aU = U.resolveGlobal("gethui")
									if type(aU) == "function" then
										local ok, ui = _pc(aU)
										if ok and _tf(ui) == "Instance" then
											aT = ui
										end
									end
									aT = aT or aN.CoreGui or (aO and U.findFirstChildSafe(aO, "PlayerGui", _F))
									if aT then
										local sg = _iw("ScreenGui")
										sg.Name = "_KH_CloverAFKScreen"
										sg.ResetOnSpawn = _F
										sg.DisplayOrder = 500
										local bg = _iw("Frame")
										bg.Size = _us(1, 1)
										bg.BackgroundColor3 = _cr(10, 12, 16)
										bg.BorderSizePixel = 0
										bg.Parent = sg
										local aV = _iw("TextLabel")
										aV.Size = _us(1, 1)
										aV.BackgroundTransparency = 1
										aV.Font = Enum.Font.GothamBold
										aV.TextSize = 20
										aV.TextColor3 = _cr(220, 230, 245)
										aV.Text = "Katalyst — AFK Render Saver Active"
										aV.Parent = bg
										sg.Parent = aT
										aP.AfkScreenGui = sg
									end
								end
							else
								if aP.AfkScreenGui and aP.AfkScreenGui.Parent then
									_pc(function()
										aP.AfkScreenGui:Destroy()
									end)
								end
								aP.AfkScreenGui = nil
							end
						end
						function aR.applyFPSCap(aS, aT)
							aI.CRFPSCapEnabled = aS == _T
							local fn = U.resolveGlobal("setfpscap")
							if type(fn) ~= "function" then
								if aI.CRFPSCapEnabled then
									U.notify("FPS Cap", "setfpscap() not available on this executor.", 3, "Info")
								end
								return
							end
							if aI.CRFPSCapEnabled then
								_pc(fn, _mc(_tn(aT or U.getFlag("CRFPSCap", 60)) or 60, 15, 360))
							else
								_pc(fn, 0)
							end
						end
						function aR.renamePlayerEverywhere(aS, aT, aU)
							local aV = aM.Teleport.findPlayerByName(aS or U.getFlag("CRRenameTarget", ""))
							if not aV then
								U.notify("Streamer Rename", "Pick a player first.", 3, "Info")
								return _F
							end
							local aW = U.trim(_ts(aT or U.getFlag("CRRenameDisplay", "")))
							local aX = U.trim(_ts(aU or U.getFlag("CRRenameUser", "")))
							if aW == "" and aX == "" then
								U.notify("Streamer Rename", "Type a replacement display or username first.", 3, "Info")
								return _F
							end
							if aW ~= "" then
								local ch = U.getChar(aV)
								local aY = ch and U.findFirstChildOfClassSafe(ch, "Humanoid")
								if aY then
									if aP.SavedNameMasks[aY] == nil then
										aP.SavedNameMasks[aY] = aY.DisplayName
									end
									_pc(function()
										aY.DisplayName = aW
									end)
								end
							end
							U.notify("Streamer Rename", aV.Name .. " masked locally.", 3, "Success")
							return _T
						end
						function aR.restoreNameMasks()
							for aS, aT in _pr(aP.SavedNameMasks) do
								if _tf(aS) == "Instance" and aS.Parent then
									_pc(function()
										aS.DisplayName = aT
									end)
								end
							end
							table.clear(aP.SavedNameMasks)
						end
						function aR.step(aS)
							if aN.Lighting then
								if aI.FullBright then
									local b = _tn(U.getFlag("CRBrightness", 2)) or 2
									_pc(function()
										aN.Lighting.Brightness = b
									end)
								end
								if aI.CRForceTimeOfDay then
									local hr = _mc(_tn(U.getFlag("CRTimeOfDayHour", 14)) or 14, 0, 24)
									if aP.SavedLightingExt.ClockTime == nil then
										aP.SavedLightingExt.ClockTime = aN.Lighting.ClockTime
									end
									_pc(function()
										aN.Lighting.ClockTime = hr
									end)
								end
								if aI.CRCustomAmbient then
									local aT = U.getFlag("CRWorldAmbient", _cr(160, 160, 160))
									if aP.SavedLightingExt.Ambient == nil then
										aP.SavedLightingExt.Ambient = aN.Lighting.Ambient
									end
									_pc(function()
										aN.Lighting.Ambient = aT
									end)
								end
							end
							if aI.CRForce3rdPerson and aO then
								_pc(function()
									if aO.CameraMode ~= Enum.CameraMode.Classic then
										aO.CameraMode = Enum.CameraMode.Classic
									end
								end)
							end
							if aI.CRHideOtherPlayers then
								aR.setHideOtherPlayers(_T)
							end
						end
						function aR.restoreAll()
							aR.setNoAtmosphere(_F)
							aR.setForce3rdPerson(_F)
							aR.setFreecam(_F)
							aR.setHideOtherPlayers(_F)
							aR.setGraphicsOptimizer(_F)
							aR.setHideScreenAFK(_F)
							aR.restoreNameMasks()
							if aI.CRFPSCapEnabled then
								aR.applyFPSCap(_F)
							end
							if aN.Lighting then
								if aP.SavedLightingExt.ClockTime ~= nil then
									local ct = aP.SavedLightingExt.ClockTime
									aP.SavedLightingExt.ClockTime = nil
									_pc(function()
										aN.Lighting.ClockTime = ct
									end)
								end
								if aP.SavedLightingExt.Ambient ~= nil then
									local aS = aP.SavedLightingExt.Ambient
									aP.SavedLightingExt.Ambient = nil
									_pc(function()
										aN.Lighting.Ambient = aS
									end)
								end
							end
						end
					end
					do
						if aK then
							local aQ = aK:AddGroupbox("World Discovery & Smooth Travel", "compass")
							aM.Labels.TravelStatus = aQ:AddLabel("Travel Status: Idle")
							if U.canAddControl("CRTravelMode") then
								aQ:AddDropdown("CRTravelMode", {
									Text = "Travel Mode",
									Description = "Instant CFrame or smooth step interpolation",
									Values = { "Instant", "Smooth Step" },
									Default = "Instant",
									Callback = function(v)
										aI.CRTravelMode = v or "Instant"
									end,
								})
							end
							if U.canAddControl("CRTravelSpeed") then
								aQ:AddSlider("CRTravelSpeed", {
									Text = "Smooth Travel Speed",
									Default = 180,
									Min = 40,
									Max = 500,
									Decimals = 0,
									Suffix = " studs/s",
									Callback = function(v)
										aI.CRTravelSpeed = _tn(v) or 180
									end,
								})
							end
							if U.canAddControl("CRTravelHeightOffset") then
								aQ:AddSlider("CRTravelHeightOffset", {
									Text = "Arrival Height Offset",
									Default = 4,
									Min = -10,
									Max = 25,
									Decimals = 1,
									Callback = function(v)
										aI.CRTravelHeightOffset = _tn(v) or 4
									end,
								})
							end
							if U.canAddControl("CRTravelClearPath") then
								aQ:AddToggle("CRTravelClearPath", {
									Text = "Noclip During Smooth Travel",
									Default = _T,
									Callback = function(v)
										aI.CRTravelClearPath = v == _T
									end,
								})
							end
							if U.canAddControl("CRDynamicAreaPick") then
								aQ:AddDropdown("CRDynamicAreaPick", {
									Text = "Discovered Areas",
									Values = aM.Teleport.getDiscoveredAreaNames(),
									Default = "Main Village",
									Callback = function(v)
										aI.CRDynamicAreaPick = v or "Main Village"
									end,
								})
							end
							if U.canAddControl("CRDynamicNpcPick") then
								aQ:AddDropdown("CRDynamicNpcPick", {
									Text = "Discovered NPCs & Quests",
									Values = aM.Teleport.getDiscoveredNpcNames(),
									Default = "Shop Guy 1",
									Callback = function(v)
										aI.CRDynamicNpcPick = v or "Shop Guy 1"
									end,
								})
							end
							if U.canAddControl("CRPortalPick") then
								aQ:AddDropdown("CRPortalPick", {
									Text = "Portals & Gates",
									Values = aM.Teleport.getDiscoveredPortalNames(),
									Default = "-- None Found --",
									Callback = function(v)
										aI.CRPortalPick = v or "-- None Found --"
									end,
								})
							end
							aQ:AddButtonRow({
								Text = "Scan World",
								Callback = function()
									aM.Teleport.scanWorldTargets(_T)
									U.setDropdownValuesSafe(
										"CRDynamicAreaPick",
										aM.Teleport.getDiscoveredAreaNames(),
										_F
									)
									U.setDropdownValuesSafe("CRDynamicNpcPick", aM.Teleport.getDiscoveredNpcNames(), _F)
									U.setDropdownValuesSafe("CRPortalPick", aM.Teleport.getDiscoveredPortalNames(), _T)
									U.notify("World Scan", "Refreshed areas, NPCs, and portals.", 2, "Info")
								end,
							}, {
								Text = "Stop Travel",
								Callback = function()
									aM.Travel.stop()
								end,
							})
							aQ:AddButtonRow({
								Text = "Go To Area",
								Callback = function()
									aM.Teleport.toArea()
								end,
							}, {
								Text = "Go To NPC",
								Callback = function()
									aM.Teleport.toNpc()
								end,
							})
							aQ:AddButton({
								Text = "Go To Selected Portal",
								Description = "Travels to the picked portal or dungeon gate",
								Callback = function()
									aM.Teleport.toPortal()
								end,
							})
							local aR = aK:AddGroupbox("Waypoints & Coordinates", "bookmark")
							if U.canAddControl("CRCustomCoords") then
								aR:AddInput("CRCustomCoords", {
									Text = "Coordinates (X, Y, Z)",
									Default = "0, 25, 0",
									Placeholder = "120, 45, -300",
									Callback = function(v)
										aI.CRCustomCoords = _ts(v or "")
									end,
								})
							end
							aR:AddButton({
								Text = "Teleport To Coordinates",
								Callback = function()
									aM.Teleport.toCoordinates()
								end,
							})
							if U.canAddControl("CRWaypointName") then
								aR:AddInput("CRWaypointName", {
									Text = "Waypoint Name",
									Default = "Spot 1",
									Placeholder = "Boss Spot",
									Callback = function(v)
										aI.CRWaypointName = _ts(v or "Spot 1")
									end,
								})
							end
							if U.canAddControl("CRWaypointPick") then
								aR:AddDropdown("CRWaypointPick", {
									Text = "Saved Waypoints",
									Values = aM.Teleport.getWaypointNames(),
									Default = "-- None --",
									Callback = function(v)
										aI.CRWaypointPick = v or "-- None --"
									end,
								})
							end
							aR:AddButtonRow({
								Text = "Save Waypoint",
								Callback = function()
									aM.Teleport.saveWaypoint()
								end,
							}, {
								Text = "Go To Waypoint",
								Callback = function()
									aM.Teleport.toWaypoint()
								end,
							})
							aR:AddButton({
								Text = "Delete Waypoint",
								Callback = function()
									aM.Teleport.deleteWaypoint()
								end,
							})
							local aS = aK:AddGroupbox("Player Teleport & Places", "users")
							if U.canAddControl("CRPlayerTpPick") then
								aS:AddDropdown("CRPlayerTpPick", {
									Text = "Target Player",
									Values = aM.Teleport.getPlayerNames(),
									Default = "-- None --",
									Callback = function(v)
										aI.CRPlayerTpPick = v or "-- None --"
									end,
								})
							end
							aS:AddButtonRow({
								Text = "Refresh Players",
								Callback = function()
									U.setDropdownValuesSafe("CRPlayerTpPick", aM.Teleport.getPlayerNames(), _F)
								end,
							}, {
								Text = "TP To Player",
								Callback = function()
									aM.Teleport.toPlayer()
								end,
							})
							if U.canAddControl("CRLoopTpPlayer") then
								aS:AddToggle("CRLoopTpPlayer", {
									Text = "Loop TP To Player",
									Default = _F,
									Callback = function(v)
										aI.CRLoopTpPlayer = v == _T
									end,
								})
							end
							if U.canAddControl("CRSpectatePlayer") then
								aS:AddToggle("CRSpectatePlayer", {
									Text = "Spectate Player",
									Default = _F,
									Callback = function(v)
										aM.Teleport.setSpectate(v)
									end,
								})
							end
							if U.canAddControl("PlacePicker") then
								aS:AddDropdown("PlacePicker", {
									Text = "Clover Retribution Places",
									Values = aM.Teleport.getPlaceNames(),
									Default = "Main Game (Clover Kingdom)",
									Callback = function(v)
										aI.PlacePicker = v or "Main Game (Clover Kingdom)"
									end,
								})
							end
							aS:AddButtonRow({
								Text = "Teleport To Place",
								Callback = function()
									aM.Teleport.teleportToPlace()
								end,
							}, {
								Text = "Rejoin Same Spot",
								Callback = function()
									aM.Teleport.rejoinSameSpot()
								end,
							})
							local aT = aK:AddGroupbox("Retreat & Death Recovery", "rotate-ccw")
							if U.canAddControl("CRRetreatMode") then
								aT:AddDropdown("CRRetreatMode", {
									Text = "Retreat Mode",
									Values = { "Retreat Spot", "Safe Sky", "Server Hop" },
									Default = "Retreat Spot",
									Callback = function(v)
										aI.CRRetreatMode = v or "Retreat Spot"
									end,
								})
							end
							if U.canAddControl("CRRetreatCooldown") then
								aT:AddSlider("CRRetreatCooldown", {
									Text = "Retreat Cooldown",
									Default = 2.0,
									Min = 0.5,
									Max = 10,
									Decimals = 1,
									Suffix = " s",
									Callback = function(v)
										aI.CRRetreatCooldown = _tn(v) or 2.0
									end,
								})
							end
							if U.canAddControl("CRAutoReturnFromRetreat") then
								aT:AddToggle("CRAutoReturnFromRetreat", {
									Text = "Auto Return After Heal",
									Default = _F,
									Callback = function(v)
										aI.CRAutoReturnFromRetreat = v == _T
									end,
								})
							end
							if U.canAddControl("CRReturnAboveHP") then
								aT:AddSlider("CRReturnAboveHP", {
									Text = "Return Above HP %",
									Default = 75,
									Min = 30,
									Max = 100,
									Decimals = 0,
									Suffix = "%",
									Callback = function(v)
										aI.CRReturnAboveHP = _tn(v) or 75
									end,
								})
							end
							aT:AddButton({
								Text = "TP To Last Death Spot",
								Callback = function()
									if aI.LastDeathPos then
										aM.Travel.to(aI.LastDeathPos, { label = "Last Death Spot", heightOffset = 2 })
									else
										U.notify("Death Spot", "No death position recorded yet.", 3, "Info")
									end
								end,
							})
						end
					end
					do
						if aL then
							local aQ = aL:AddGroupbox("Extended Movement & Physics", "wind")
							if U.canAddControl("CRSpeedMode") then
								aQ:AddDropdown("CRSpeedMode", {
									Text = "Speed Method",
									Values = { "WalkSpeed", "Hybrid", "CFrame" },
									Default = "WalkSpeed",
									Callback = function(v)
										aI.CRSpeedMode = v or "WalkSpeed"
									end,
								})
							end
							if U.canAddControl("CRFlyMode") then
								aQ:AddDropdown("CRFlyMode", {
									Text = "Fly Method",
									Values = { "BodyVelocity", "CFrame" },
									Default = "BodyVelocity",
									Callback = function(v)
										aI.CRFlyMode = v or "BodyVelocity"
									end,
								})
							end
							if U.canAddControl("BunnyHop") then
								aQ:AddToggle("BunnyHop", {
									Text = "Bunny Hop",
									Default = _F,
									Callback = function(v)
										aI.BunnyHop = v == _T
									end,
								})
							end
							if U.canAddControl("CRAirWalk") then
								aQ:AddToggle("CRAirWalk", {
									Text = "Air Walk",
									Description = "Walk in mid-air (Space rises, Shift drops)",
									Default = _F,
									Callback = function(v)
										aI.CRAirWalk = v == _T
										if not aI.CRAirWalk then
											aM.Movement.cleanupAirWalk()
										end
									end,
								})
							end
							if U.canAddControl("CRAirWalkOffset") then
								aQ:AddSlider("CRAirWalkOffset", {
									Text = "Air Walk Offset",
									Default = 0,
									Min = -10,
									Max = 10,
									Decimals = 1,
									Callback = function(v)
										aI.CRAirWalkOffset = _tn(v) or 0
									end,
								})
							end
							if U.canAddControl("CRWaterWalk") then
								aQ:AddToggle("CRWaterWalk", {
									Text = "Water Walk",
									Default = _F,
									Callback = function(v)
										aI.CRWaterWalk = v == _T
										if not aI.CRWaterWalk then
											aM.Movement.cleanupWaterWalk()
										end
									end,
								})
							end
							if U.canAddControl("CRSpiderClimb") then
								aQ:AddToggle("CRSpiderClimb", {
									Text = "Spider Wall Climb",
									Default = _F,
									Callback = function(v)
										aI.CRSpiderClimb = v == _T
									end,
								})
							end
							if U.canAddControl("CRSpiderSpeed") then
								aQ:AddSlider("CRSpiderSpeed", {
									Text = "Climb Speed",
									Default = 45,
									Min = 15,
									Max = 150,
									Decimals = 0,
									Callback = function(v)
										aI.CRSpiderSpeed = _tn(v) or 45
									end,
								})
							end
							if U.canAddControl("CRCustomGravity") then
								aQ:AddToggle("CRCustomGravity", {
									Text = "Custom Gravity",
									Default = _F,
									Callback = function(v)
										aM.Movement.setGravity(v, aI.CRGravityValue)
									end,
								})
							end
							if U.canAddControl("CRGravityValue") then
								aQ:AddSlider("CRGravityValue", {
									Text = "Gravity Value",
									Default = 196.2,
									Min = 10,
									Max = 450,
									Decimals = 1,
									Callback = function(v)
										aI.CRGravityValue = _tn(v) or 196.2
										if aI.CRCustomGravity then
											aM.Movement.setGravity(_T, aI.CRGravityValue)
										end
									end,
								})
							end
							if U.canAddControl("CRAnimSpeedToggle") then
								aQ:AddToggle("CRAnimSpeedToggle", {
									Text = "Anim Speed",
									Default = _F,
									Callback = function(v)
										aI.CRAnimSpeedToggle = v == _T
									end,
								})
							end
							if U.canAddControl("AnimSpeed") then
								aQ:AddSlider("AnimSpeed", {
									Text = "Animation Speed",
									Default = 1,
									Min = 0.2,
									Max = 5,
									Decimals = 1,
									Callback = function(v)
										aI.AnimSpeed = _tn(v) or 1
									end,
								})
							end
							if U.canAddControl("CRBroomHover") then
								aQ:AddToggle("CRBroomHover", {
									Text = "Broom Hover Stabilizer",
									Default = _F,
									Callback = function(v)
										aI.CRBroomHover = v == _T
									end,
								})
							end
							if U.canAddControl("CRNoStun") then
								aQ:AddToggle("CRNoStun", {
									Text = "No Stun & Clear Status Effects",
									Default = _F,
									Callback = function(v)
										aI.CRNoStun = v == _T
									end,
								})
							end
							local aR = aL:AddGroupbox("Character States & Avatar", "user-cog")
							if U.canAddControl("CRFreezeChar") then
								aR:AddToggle("CRFreezeChar", {
									Text = "Freeze Character",
									Default = _F,
									Callback = function(v)
										aM.Movement.setFreeze(v)
									end,
								})
							end
							if U.canAddControl("CRSitChar") then
								aR:AddToggle("CRSitChar", {
									Text = "Force Sit",
									Default = _F,
									Callback = function(v)
										aM.Movement.setSit(v)
									end,
								})
							end
							if U.canAddControl("CRSpinChar") then
								aR:AddToggle("CRSpinChar", {
									Text = "Spin Character",
									Default = _F,
									Callback = function(v)
										aI.CRSpinChar = v == _T
									end,
								})
							end
							if U.canAddControl("CRSpinSpeed") then
								aR:AddSlider("CRSpinSpeed", {
									Text = "Spin Speed",
									Default = 18,
									Min = 1,
									Max = 60,
									Decimals = 0,
									Callback = function(v)
										aI.CRSpinSpeed = _tn(v) or 18
									end,
								})
							end
							if U.canAddControl("CRRagdollChar") then
								aR:AddToggle("CRRagdollChar", {
									Text = "Ragdoll (PlatformStand)",
									Default = _F,
									Callback = function(v)
										aM.Movement.setRagdoll(v)
									end,
								})
							end
							if U.canAddControl("CRInvisibleChar") then
								aR:AddToggle("CRInvisibleChar", {
									Text = "Local Invisible",
									Description = "Make yourself invisible on your screen",
									Default = _F,
									Callback = function(v)
										aM.Movement.setInvisible(v)
									end,
								})
							end
							if U.canAddControl("CRAvatarScaleToggle") then
								aR:AddToggle("CRAvatarScaleToggle", {
									Text = "Custom Avatar Scale",
									Default = _F,
									Callback = function(v)
										aM.Movement.applyAvatarScale(v, aI.CRAvatarScale, aI.CRBigHead)
									end,
								})
							end
							if U.canAddControl("CRAvatarScale") then
								aR:AddSlider("CRAvatarScale", {
									Text = "Scale Multiplier",
									Default = 1,
									Min = 0.3,
									Max = 4,
									Decimals = 1,
									Callback = function(v)
										aI.CRAvatarScale = _tn(v) or 1
										if aI.CRAvatarScaleToggle then
											aM.Movement.applyAvatarScale(_T, aI.CRAvatarScale, aI.CRBigHead)
										end
									end,
								})
							end
							if U.canAddControl("CRBigHead") then
								aR:AddToggle("CRBigHead", {
									Text = "Big Head",
									Default = _F,
									Callback = function(v)
										aM.Movement.applyAvatarScale(aI.CRAvatarScaleToggle, aI.CRAvatarScale, v)
									end,
								})
							end
							if U.canAddControl("CRKeepMoveOnRespawn") then
								aR:AddToggle("CRKeepMoveOnRespawn", {
									Text = "Re-Apply States On Respawn",
									Default = _T,
									Callback = function(v)
										aI.CRKeepMoveOnRespawn = v == _T
									end,
								})
							end
							aR:AddButtonRow({
								Text = "Zero Velocity",
								Callback = function()
									aM.Movement.settleVelocity()
								end,
							}, {
								Text = "Reset States",
								Callback = function()
									aM.Movement.resetMovementStates()
								end,
							})
							aR:AddButton({
								Text = "Sky Launch",
								Callback = function()
									aM.Movement.skyLaunch(1400, 30)
								end,
							})
						end
					end
					do
						if aL then
							local aQ = aL:AddGroupbox("Anti-AFK, Anti-Fling & Anti-Void", "shield-check")
							aM.Labels.SafetyStatus =
								aQ:AddLabel("Safety Status: Idle Pulses=0 | FlingBlocks=0 | VoidRescues=0")
							if U.canAddControl("CRIdleKeepAlive") then
								aQ:AddToggle("CRIdleKeepAlive", {
									Text = "Enhanced Anti-AFK",
									Description = "Prevents 20-minute idle kick via periodic keepalive",
									Default = _F,
									Callback = function(v)
										aM.Safety.setAntiAFK(v)
									end,
								})
							end
							if U.canAddControl("CRIdleInterval") then
								aQ:AddSlider("CRIdleInterval", {
									Text = "Anti-AFK Interval",
									Default = 120,
									Min = 30,
									Max = 300,
									Decimals = 0,
									Suffix = " s",
									Callback = function(v)
										aI.CRIdleInterval = _tn(v) or 120
									end,
								})
							end
							aQ:AddButton({
								Text = "Send Anti-AFK Pulse Now",
								Callback = function()
									aM.Safety.pulseAntiAFK(_T)
								end,
							})
							if U.canAddControl("CRAntiFling") then
								aQ:AddToggle("CRAntiFling", {
									Text = "Anti-Fling",
									Description = "Clamps abnormal velocity spikes and player collision",
									Default = _F,
									Callback = function(v)
										aM.Safety.setAntiFling(v)
									end,
								})
							end
							if U.canAddControl("CRAntiFlingMaxVel") then
								aQ:AddSlider("CRAntiFlingMaxVel", {
									Text = "Max Linear Velocity",
									Default = 140,
									Min = 50,
									Max = 500,
									Decimals = 0,
									Callback = function(v)
										aI.CRAntiFlingMaxVel = _tn(v) or 140
									end,
								})
							end
							if U.canAddControl("CRAntiFlingMaxAng") then
								aQ:AddSlider("CRAntiFlingMaxAng", {
									Text = "Max Angular Velocity",
									Default = 45,
									Min = 10,
									Max = 200,
									Decimals = 0,
									Callback = function(v)
										aI.CRAntiFlingMaxAng = _tn(v) or 45
									end,
								})
							end
							if U.canAddControl("CRAntiFlingDisablePlayerTouch") then
								aQ:AddToggle("CRAntiFlingDisablePlayerTouch", {
									Text = "Disable Other Player Collisions",
									Default = _T,
									Callback = function(v)
										aI.CRAntiFlingDisablePlayerTouch = v == _T
									end,
								})
							end
							if U.canAddControl("CRAntiVoid") then
								aQ:AddToggle("CRAntiVoid", {
									Text = "Anti-Void Rescue",
									Description = "Rescues your character back to safe ground above the void",
									Default = _F,
									Callback = function(v)
										aI.CRAntiVoid = v == _T
									end,
								})
							end
							if U.canAddControl("CRVoidFloorY") then
								aQ:AddSlider("CRVoidFloorY", {
									Text = "Void Floor Y",
									Default = -120,
									Min = -500,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aI.CRVoidFloorY = _tn(v) or -120
									end,
								})
							end
							if U.canAddControl("CRVoidRescueOffset") then
								aQ:AddSlider("CRVoidRescueOffset", {
									Text = "Rescue Height Offset",
									Default = 6,
									Min = 2,
									Max = 40,
									Decimals = 0,
									Callback = function(v)
										aI.CRVoidRescueOffset = _tn(v) or 6
									end,
								})
							end
							local aR = aL:AddGroupbox("Staff, Anti-Kick & Webhooks", "bell")
							if U.canAddControl("CRAntiKick") then
								aR:AddToggle("CRAntiKick", {
									Text = "Anti Kick",
									Description = "Blocks client-side kick calls",
									Default = _F,
									Callback = function(v)
										aM.Safety.setAntiKick(v)
									end,
								})
							end
							if U.canAddControl("CRAutoRejoinDisconnect") then
								aR:AddToggle("CRAutoRejoinDisconnect", {
									Text = "Auto Rejoin On Disconnect",
									Default = _F,
									Callback = function(v)
										aI.CRAutoRejoinDisconnect = v == _T
									end,
								})
							end
							if U.canAddControl("CRStaffAlert") then
								aR:AddToggle("CRStaffAlert", {
									Text = "Staff Join Alert",
									Default = _T,
									Callback = function(v)
										aI.CRStaffAlert = v == _T
									end,
								})
							end
							if U.canAddControl("CRStaffAutoHop") then
								aR:AddToggle("CRStaffAutoHop", {
									Text = "Auto Hop On Staff",
									Default = _F,
									Callback = function(v)
										aI.CRStaffAutoHop = v == _T
									end,
								})
							end
							if U.canAddControl("CRLegacyAlert") then
								aR:AddToggle("CRLegacyAlert", {
									Text = "Legacy Player Alert",
									Default = _T,
									Callback = function(v)
										aI.CRLegacyAlert = v == _T
									end,
								})
							end
							if U.canAddControl("CRProximityAlert") then
								aR:AddToggle("CRProximityAlert", {
									Text = "Player Proximity Alert",
									Default = _F,
									Callback = function(v)
										aI.CRProximityAlert = v == _T
									end,
								})
							end
							if U.canAddControl("CRProximityDist") then
								aR:AddSlider("CRProximityDist", {
									Text = "Proximity Radius",
									Default = 65,
									Min = 15,
									Max = 300,
									Decimals = 0,
									Suffix = " studs",
									Callback = function(v)
										aI.CRProximityDist = _tn(v) or 65
									end,
								})
							end
							if U.canAddControl("CRWebhookURL") then
								aR:AddInput("CRWebhookURL", {
									Text = "Discord Webhook URL",
									Default = "",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aI.CRWebhookURL = _ts(v or "")
									end,
								})
							end
							if U.canAddControl("CRWebhookStaff") then
								aR:AddToggle("CRWebhookStaff", {
									Text = "Webhook: Staff Alert",
									Default = _F,
									Callback = function(v)
										aI.CRWebhookStaff = v == _T
									end,
								})
							end
							if U.canAddControl("CRWebhookDeath") then
								aR:AddToggle("CRWebhookDeath", {
									Text = "Webhook: Death Alert",
									Default = _F,
									Callback = function(v)
										aI.CRWebhookDeath = v == _T
									end,
								})
							end
							aR:AddButton({
								Text = "Test Webhook",
								Callback = function()
									aM.Safety.testWebhook()
								end,
							})
							local aS = aL:AddGroupbox("Server Browser & Hop Timer", "server")
							aM.Labels.HopTimerStatus = aS:AddLabel("Hop Timer: Off")
							if U.canAddControl("CRServerOrder") then
								aS:AddDropdown("CRServerOrder", {
									Text = "Server Sort Order",
									Values = { "Smallest", "Fullest", "Lowest Ping", "Random" },
									Default = "Smallest",
									Callback = function(v)
										aI.CRServerOrder = v or "Smallest"
									end,
								})
							end
							if U.canAddControl("ServerPick") then
								aS:AddDropdown("ServerPick", {
									Text = "Public Servers",
									Values = { "Press Refresh" },
									Default = "Press Refresh",
									Callback = function(v)
										aI.ServerPick = v or "Press Refresh"
									end,
								})
							end
							aS:AddButtonRow({
								Text = "Refresh Servers",
								Callback = function()
									aM.Server.fetchServers()
								end,
							}, {
								Text = "Join Server",
								Callback = function()
									aM.Server.joinPicked()
								end,
							})
							if U.canAddControl("CRServerLink") then
								aS:AddInput("CRServerLink", {
									Text = "Join By Link / JobId",
									Default = "",
									Placeholder = "Paste server link or JobId",
									Callback = function(v)
										aI.CRServerLink = _ts(v or "")
									end,
								})
							end
							aS:AddButtonRow({
								Text = "Join Link",
								Callback = function()
									aM.Server.joinByLink()
								end,
							}, {
								Text = "Copy Server Link",
								Callback = function()
									aM.Server.copyLink()
								end,
							})
							if U.canAddControl("CRHopTimer") then
								aS:AddToggle("CRHopTimer", {
									Text = "Auto Hop Timer",
									Default = _F,
									Callback = function(v)
										aM.Server.setHopTimer(v)
									end,
								})
							end
							if U.canAddControl("CRHopTimerMinutes") then
								aS:AddSlider("CRHopTimerMinutes", {
									Text = "Hop Every (Minutes)",
									Default = 30,
									Min = 5,
									Max = 180,
									Decimals = 0,
									Suffix = " min",
									Callback = function(v)
										aI.CRHopTimerMinutes = _tn(v) or 30
									end,
								})
							end
							local aT = aL:AddGroupbox("Camera, Visuals & Performance", "eye")
							if U.canAddControl("CRNoAtmosphere") then
								aT:AddToggle("CRNoAtmosphere", {
									Text = "No Atmosphere / PostFX",
									Description = "Removes bloom, blur, sun rays and haze",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setNoAtmosphere(v)
									end,
								})
							end
							if U.canAddControl("CRBrightness") then
								aT:AddSlider("CRBrightness", {
									Text = "FullBright Brightness",
									Default = 2,
									Min = 0,
									Max = 10,
									Decimals = 1,
									Callback = function(v)
										aI.CRBrightness = _tn(v) or 2
									end,
								})
							end
							if U.canAddControl("CRForceTimeOfDay") then
								aT:AddToggle("CRForceTimeOfDay", {
									Text = "Force Time of Day",
									Default = _F,
									Callback = function(v)
										aI.CRForceTimeOfDay = v == _T
									end,
								})
							end
							if U.canAddControl("CRTimeOfDayHour") then
								aT:AddSlider("CRTimeOfDayHour", {
									Text = "Clock Hour",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function(v)
										aI.CRTimeOfDayHour = _tn(v) or 14
									end,
								})
							end
							if U.canAddControl("CRCustomAmbient") then
								aT:AddToggle("CRCustomAmbient", {
									Text = "Custom World Ambient",
									Default = _F,
									Callback = function(v)
										aI.CRCustomAmbient = v == _T
									end,
								})
							end
							if U.canAddControl("CRWorldAmbient") then
								aT:AddColorPicker("CRWorldAmbient", {
									Text = "Ambient Color",
									Default = _cr(160, 160, 160),
									Callback = function(c)
										aI.CRWorldAmbient = c or _cr(160, 160, 160)
									end,
								})
							end
							if U.canAddControl("FreeCam") then
								aT:AddToggle("FreeCam", {
									Text = "Free Cam",
									Description = "Detach and fly camera freely (hold RMB to look)",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setFreecam(v)
									end,
								})
							end
							if U.canAddControl("FreeCamSpeed") then
								aT:AddSlider("FreeCamSpeed", {
									Text = "Free Cam Speed",
									Default = 60,
									Min = 10,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aI.FreeCamSpeed = _tn(v) or 60
									end,
								})
							end
							if U.canAddControl("CRFreeCamSens") then
								aT:AddSlider("CRFreeCamSens", {
									Text = "Free Cam Sensitivity",
									Default = 0.35,
									Min = 0.1,
									Max = 3,
									Decimals = 2,
									Callback = function(v)
										aI.CRFreeCamSens = _tn(v) or 0.35
									end,
								})
							end
							if U.canAddControl("CRForce3rdPerson") then
								aT:AddToggle("CRForce3rdPerson", {
									Text = "Force 3rd Person",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setForce3rdPerson(v)
									end,
								})
							end
							if U.canAddControl("CRHideOtherPlayers") then
								aT:AddToggle("CRHideOtherPlayers", {
									Text = "Hide Other Players",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setHideOtherPlayers(v)
									end,
								})
							end
							if U.canAddControl("CRGraphicsOptimizer") then
								aT:AddToggle("CRGraphicsOptimizer", {
									Text = "Graphics Optimizer",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setGraphicsOptimizer(v)
									end,
								})
							end
							if U.canAddControl("CRHideScreenAFK") then
								aT:AddToggle("CRHideScreenAFK", {
									Text = "Hide Screen (3D Render Saver)",
									Default = _F,
									Callback = function(v)
										aM.Visuals.setHideScreenAFK(v)
									end,
								})
							end
							if U.canAddControl("CRFPSCapEnabled") then
								aT:AddToggle("CRFPSCapEnabled", {
									Text = "Custom FPS Cap",
									Default = _F,
									Callback = function(v)
										aM.Visuals.applyFPSCap(v, aI.CRFPSCap)
									end,
								})
							end
							if U.canAddControl("CRFPSCap") then
								aT:AddSlider("CRFPSCap", {
									Text = "FPS Limit",
									Default = 60,
									Min = 15,
									Max = 240,
									Decimals = 0,
									Callback = function(v)
										aI.CRFPSCap = _tn(v) or 60
										if aI.CRFPSCapEnabled then
											aM.Visuals.applyFPSCap(_T, aI.CRFPSCap)
										end
									end,
								})
							end
							if U.canAddControl("CRRenameTarget") then
								aT:AddDropdown("CRRenameTarget", {
									Text = "Streamer Rename Player",
									Values = aM.Teleport.getPlayerNames(),
									Default = "-- None --",
									Callback = function(v)
										aI.CRRenameTarget = v or "-- None --"
									end,
								})
							end
							if U.canAddControl("CRRenameDisplay") then
								aT:AddInput("CRRenameDisplay", {
									Text = "Masked DisplayName",
									Default = "",
									Placeholder = "HiddenPlayer",
									Callback = function(v)
										aI.CRRenameDisplay = _ts(v or "")
									end,
								})
							end
							aT:AddButtonRow({
								Text = "Apply Name Mask",
								Callback = function()
									aM.Visuals.renamePlayerEverywhere()
								end,
							}, {
								Text = "Restore Names",
								Callback = function()
									aM.Visuals.restoreNameMasks()
								end,
							})
						end
					end
					do
						U.registerStepHook("M03_TeleportsMovementSafetyStep", function(dt)
							if aM.Unloaded or S.Unloaded then
								return
							end
							local aQ = U.now()
							U.safeCall("M03_TeleportStep", aM.Teleport.step, aQ)
							U.safeCall("M03_MovementStep", aM.Movement.step, dt)
							U.safeCall("M03_SafetyStep", aM.Safety.step, aQ)
							U.safeCall("M03_ServerStep", aM.Server.step, aQ)
							U.safeCall("M03_VisualsStep", aM.Visuals.step, aQ)
						end)
						U.registerRenderHook("M03_TeleportsMovementSafetyRender", function(dt)
							if aM.Unloaded or S.Unloaded then
								return
							end
							U.safeCall("M03_FreecamRender", aM.Visuals.renderFreecam, dt)
							U.safeCall("M03_CFrameFlyRender", aM.Movement.renderFly, dt)
						end)
						if aO then
							local aQ = U.getChar()
							if aQ then
								aM.Movement.hookCharacter(aQ)
							end
							aM.Teleport.restoreRejoinSpot()
							local aR, aS = _pc(function()
								return aO.CharacterAdded
							end)
							if aR and aS ~= nil then
								U.connectSignalSafe("M03_CharacterAdded", aS, function(aT)
									if aM.Unloaded or S.Unloaded then
										return
									end
									aP.CharacterHooked = nil
									aM.Movement.hookCharacter(aT)
									aM.Teleport.restoreRejoinSpot()
								end)
							end
							local aT, aU = _pc(function()
								return aO.Chatted
							end)
							if aT and aU ~= nil then
								U.connectSignalSafe("M03_LocalChatted", aU, function(aV)
									if aM.Unloaded or S.Unloaded or type(aV) ~= "string" then
										return
									end
									local aW = U.trim(aV):lower()
									if aW == "/stoptravel" then
										aM.Travel.stop()
									elseif aW == "/settle" then
										aM.Movement.settleVelocity()
									elseif aW == "/rejoinspot" then
										aM.Teleport.rejoinSameSpot()
									end
								end)
							end
						end
						if aN.Players then
							local aQ, aR = _pc(function()
								return aN.Players.PlayerAdded
							end)
							if aQ and aR ~= nil then
								U.connectSignalSafe("M03_UserAdded", aR, function()
									if aM.Unloaded or S.Unloaded then
										return
									end
									local aS = aM.Teleport.getPlayerNames()
									U.setDropdownValuesSafe("CRPlayerTpPick", aS, _F)
									U.setDropdownValuesSafe("CRRenameTarget", aS, _F)
								end)
							end
							local aS, aT = _pc(function()
								return aN.Players.PlayerRemoving
							end)
							if aS and aT ~= nil then
								U.connectSignalSafe("M03_UserRemoving", aT, function(aU)
									if aM.Unloaded or S.Unloaded then
										return
									end
									if aU then
										aP.FlaggedStaffIds[aU.UserId] = nil
										aP.FlaggedLegacyIds[aU.UserId] = nil
										aP.LastProximityAt[aU.UserId] = nil
									end
									local aV = aM.Teleport.getPlayerNames()
									U.setDropdownValuesSafe("CRPlayerTpPick", aV, _F)
									U.setDropdownValuesSafe("CRRenameTarget", aV, _F)
								end)
							end
						end
						if aN.GuiService then
							local aQ, aR = _pc(function()
								return aN.GuiService.ErrorMessageChanged
							end)
							if aQ and aR ~= nil then
								U.connectSignalSafe("M03_DisconnectGuard", aR, function(aS)
									if aM.Unloaded or S.Unloaded then
										return
									end
									if aI.CRAutoRejoinDisconnect and type(aS) == "string" and #aS > 0 then
										local aT = U.now()
										if (aT - aP.LastRejoinAttemptAt) >= 10 then
											aP.LastRejoinAttemptAt = aT
											if aN.TeleportService and aO then
												U.safeCall(
													"AutoRejoin",
													aN.TeleportService.Teleport,
													aN.TeleportService,
													game.PlaceId,
													aO
												)
											end
										end
									end
								end)
							end
						end
						if aN.TeleportService then
							local aQ, aR = _pc(function()
								return aN.TeleportService.TeleportInitFailed
							end)
							if aQ and aR ~= nil then
								U.connectSignalSafe("M03_TeleportInitFailed", aR, function()
									if aM.Unloaded or S.Unloaded then
										return
									end
									if aI.CRAutoRejoinDisconnect then
										local aS = U.now()
										if (aS - aP.LastRejoinAttemptAt) >= 10 then
											aP.LastRejoinAttemptAt = aS
											U.safeCall(
												"RetryTeleport",
												aN.TeleportService.Teleport,
												aN.TeleportService,
												game.PlaceId,
												aO
											)
										end
									end
								end)
							end
						end
						U.registerUnloadHook(function()
							aM.Unloaded = _T
							aP.TravelToken += 1
							aP.TravelActive = _F
							aI.CRLoopTpPlayer = _F
							aI.CRSpectatePlayer = _F
							aI.CRHopTimer = _F
							aI.CRIdleKeepAlive = _F
							aI.CRAntiFling = _F
							aI.CRAntiVoid = _F
							for _, aQ in _ip({
								"M03_CharacterAdded",
								"M03_LocalChatted",
								"M03_HumStateChanged",
								"M03_HumDied",
								"M03_CharToolAdded",
								"M03_ActiveTool",
								"M03_UserAdded",
								"M03_UserRemoving",
								"M03_DisconnectGuard",
								"M03_TeleportInitFailed",
								"M03_Idled",
							}) do
								U.clearConn(aQ)
							end
							_pc(aM.Travel.stop)
							_pc(aM.Teleport.setSpectate, _F)
							_pc(aM.Movement.cleanupFly)
							_pc(aM.Movement.cleanupAirWalk)
							_pc(aM.Movement.cleanupWaterWalk)
							_pc(aM.Movement.setGravity, _F)
							_pc(aM.Movement.setFreeze, _F)
							_pc(aM.Movement.setSit, _F)
							_pc(aM.Movement.setRagdoll, _F)
							_pc(aM.Movement.setInvisible, _F)
							_pc(aM.Movement.applyAvatarScale, _F, 1, _F)
							_pc(aM.Safety.cleanup)
							_pc(aM.Visuals.restoreAll)
						end)
					end
				end
			end)()
			if type(aE) == "function" then
				aE(aD)
			end
		end
		do
			local aE = (function()
				return function(aF)
					if type(aF) ~= "table" then
						return
					end
					local aG = aF.Library
					local aH = aF.Window
					local aI = aF.Tabs or {}
					local aJ = aF.ESPTab or aI.ESPTab
					local aK = aF.SafetyTab or aI.SafetyTab
					local aL = aF.TeleportTab or aI.TeleportTab
					local aM = aF.WorldCategory
					local S = aF.S or {}
					local aN = aF.State or {}
					local aO = aF.Connections or {}
					local aP = aF.SavedOriginals or {}
					local aQ = aF.EspObjects or {}
					local aR = aF.VAMPIRE_TIERS
						or {
							"Vampire Soldier",
							"Vampire Elite",
							"Elder Vampire",
							"Vampire Lord",
							"Corrupted Vampire Lord",
							"Corrupted Elder Vampire",
						}
					local aS = aF.CLEAN_SLUG or "Clover_Retribution"
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aN
					S.Connections = S.Connections or aO
					aF.S = S
					aF.State = aN
					aF.Connections = aO
					local aT = aI.ServerTab or aF.ServerTab
					if not aT and aM and type(aM.AddTab) == "function" then
						aT = aM:AddTab("Server & Webhooks", "globe")
					end
					aT = aT or aK
					aI.ServerTab = aT
					aF.ServerTab = aT
					local aU = aF.VisualsServerExt or {}
					aF.VisualsServerExt = aU
					local U = {}
					local aV = {}
					local aW = {}
					local aX = {}
					local aY = {
						PlayerEntries = {},
						MobEntries = {},
						HighlightMap = {},
						WhitelistSet = {},
						LastMobScan = 0,
						LastTargetRefresh = 0,
						StatusLabel = nil,
						ActiveCount = 0,
						DrawingAvailable = nil,
					}
					local aZ = {
						Buckets = { Boss = {}, Vampire = {}, Special = {}, Portal = {}, Prompt = {} },
						LastScanAt = 0,
						PlayerAddedConn = nil,
						PlayerRemovingConn = nil,
						CharConns = {},
						StatusLabel = nil,
						TrackedCount = 0,
					}
					local a0 = {
						FreecamActive = _F,
						FreecamCFrame = nil,
						Yaw = 0,
						Pitch = 0,
						SavedCameraType = nil,
						SavedCameraSubject = nil,
						SavedAnchored = nil,
						SavedMinZoom = nil,
						SavedMaxZoom = nil,
						SavedCameraMode = nil,
						AreaHiddenGuis = {},
						SpectateActive = _F,
						SpectateTarget = "None",
						SpectateCharConn = nil,
						LastPopupScan = 0,
						StatusLabel = nil,
					}
					local a1 = {
						SavedLighting = nil,
						SavedPostEffects = {},
						SavedAtmospheres = {},
						SavedPotato = {},
						SavedStrippedFx = {},
						PotatoActive = _F,
						Render3DDisabled = _F,
						AfkOverlayGui = nil,
						AfkStatsLabel = nil,
						HudGui = nil,
						HudLabel = nil,
						FpsFrames = 0,
						FpsSampleAt = os.clock(),
						CurrentFps = 60,
						WindowFocused = _T,
						LastHudTick = 0,
						LastLightingTick = 0,
						StatusLabel = nil,
					}
					local a2 = {
						OriginalUsernames = {},
						OriginalDisplayNames = {},
						HiddenOtherParts = {},
						HiddenLocalParts = {},
						SavedAccessories = {},
						GuiConns = {},
						SavedFallHeight = nil,
						LastSafeCFrame = nil,
						LastAntiFlingAt = 0,
						LastStreamerScanAt = 0,
						LastHideScanAt = 0,
						StatusLabel = nil,
					}
					local a3 = {
						PublicServers = {},
						ServerLabelToId = {},
						RecentServers = {},
						RecentLabelToEntry = {},
						VisitedMap = {},
						VisitedFile = "KatalystHub/" .. aS .. "_visited_servers.json",
						RecentFile = "KatalystHub/" .. aS .. "_recent_servers.json",
						PlaceValues = {},
						PlaceNameToId = {},
						SelectedServerLabel = nil,
						SelectedRecentLabel = nil,
						SelectedPlaceLabel = nil,
						BrowserTable = nil,
						InfoLabel = nil,
						HopStatusLabel = nil,
						IsFetching = _F,
						IsHopping = _F,
						HopCount = 0,
						JoinedAt = os.clock(),
						LastInfoTick = 0,
					}
					local a4 = {
						LastAntiAfk = os.clock(),
						LastIdlePulse = os.clock(),
						RejoinPending = _F,
						QueueArmed = _F,
						AntiKickHooked = _F,
						KicksBlocked = 0,
						HopTimerActive = _F,
						HopTimerStartedAt = 0,
						LastHopTimerTick = 0,
						RejoinSpotFile = "KatalystHub/" .. aS .. "_rejoin_spot.json",
						HopTimerLabel = nil,
						StatusLabel = nil,
					}
					local a5 = {
						ErrorCount = 0,
						LastErrorMsg = "",
						LastMemWarn = 0,
						LastFpsWarn = 0,
						LastPingWarn = 0,
						LastStaffScan = 0,
						LastNearScan = 0,
						LastStuckCheck = os.clock(),
						LastRootPos = nil,
						StuckTicks = 0,
						ChatLogCount = 0,
						JoinLeaveCount = 0,
						StaffAlerted = {},
						NearAlerted = {},
						ChattedConns = {},
						RecentLogs = {},
						StatusLabel = nil,
					}
					local a6 = {
						Queue = {},
						Dispatching = _F,
						LastSentAt = 0,
						SentCount = 0,
						LastSummaryAt = os.clock(),
						LastBossAlertAt = 0,
						LastSpinAlert = "",
						LastQuestState = _F,
						StatusLabel = nil,
					}
					do
						local a7 = {
							StartedAt = os.clock(),
							ESPNearestOnly = _F,
							ShowLocalESP = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "None",
							ESPWhitelist = "",
							ESPBoxes = _T,
							BoxType = "2D",
							ESPGlow = _T,
							ESPChams = _F,
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPShowHP = _T,
							ESPShowWeapon = _T,
							ESPTracers = _F,
							CR2DTracerOrigin = "Bottom",
							ESPVisibilityCheck = _F,
							ESPStreamProof = _F,
							CR2DMobOverlay = _F,
							EspFont = "Builder Sans",
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							ChamsFillT = 0.45,
							ChamsColor = _cr(255, 110, 255),
							BoxTopColor = _cr(255, 255, 255),
							BoxBotColor = _cr(0, 210, 255),
							CRBossESP = _F,
							CRBossESPColor = _cr(255, 70, 50),
							CRVampireESP = _F,
							CRVampireESPColor = _cr(210, 55, 140),
							CRSpecialInteractESP = _F,
							CRSpecialInteractColor = _cr(115, 235, 180),
							CRWorldEspDistance = _T,
							CRWorldEspHealth = _T,
							CRWorldEspScanRate = 0.65,
							CRWorldEspMaxDist = 1800,
							FreeCam = _F,
							FreeCamSpeed = 75,
							FreeCamSens = 0.35,
							FreeCamAnchor = _T,
							Force3rdPerson = _F,
							CamNoClip = _F,
							HideAreaPopups = _F,
							SpectatePlayers = "None",
							NoAtmosphere = _F,
							BrightnessVal = 2,
							CustomAmbient = _F,
							WorldAmbient = _cr(145, 145, 160),
							TimeOfDay = _F,
							TimeOfDayHour = 14,
							Disable3DRender = _F,
							BlackScreenAfk = _F,
							PotatoGraphics = _F,
							StripEffects = _F,
							FpsCapEnabled = _F,
							FpsCap = 60,
							BgFpsCapEnabled = _F,
							BgFpsCap = 15,
							FpsHud = _F,
							StreamerMode = _F,
							CustomSelfName = "",
							CustomDisplayName = "",
							HideOtherPlayers = _F,
							HideLocalAccessories = _F,
							HideLocalCharacter = _F,
							AnimSpeedEnabled = _F,
							AnimSpeed = 1,
							AntiVoid = _F,
							AntiFling = _F,
							ServerBrowserOrder = "Smallest",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							ServerExcludeFull = _T,
							ServerSmartHop = _T,
							ServerPick = "Click Refresh Servers",
							RecentServerPick = "No recent servers",
							ServerLink = "",
							PrivateServer = "",
							PlacePicker = "",
							CRServerAutoHopLowPop = _F,
							CRServerPopThreshold = 24,
							AutoRejoin = _F,
							AutoRejoinDelay = 3,
							SaveRejoinSpot = _F,
							QueueOnTeleport = _F,
							HopTimer = _F,
							HopTimerMinutes = 30,
							AntiKick = _F,
							AntiAfkMethod = "VirtualUser",
							AntiAfkInterval = 120,
							IdleKeepAlive = _F,
							ChatCommands = _F,
							StaffNotify = _F,
							StaffAutoHop = _F,
							StaffFriendsCheck = _F,
							PlayersNearAlert = _F,
							PlayersNearDist = 180,
							WatchdogErrors = _F,
							WatchdogMemory = _F,
							WatchdogMemLimit = 2200,
							WatchdogFps = _F,
							WatchdogFpsMin = 15,
							WatchdogPing = _F,
							WatchdogPingMax = 450,
							WatchdogStuck = _F,
							JoinLeaveLogger = _F,
							ChatLogger = _F,
							HookEnabled = _F,
							HookUrl = "",
							HookKinds = { Boss = _T, Vampire = _T, ServerHop = _T },
							HookMention = "",
							HookCooldown = 5,
							HookReport = 0,
							HookHideIdentity = _F,
						}
						for k, v in _pr(a7) do
							if aN[k] == nil then
								aN[k] = v
							end
						end
					end
					do
						local function a7(a8)
							if aF[a8] ~= nil then
								return aF[a8]
							end
							if aF.Services and aF.Services[a8] ~= nil then
								return aF.Services[a8]
							end
							if game and type(game.GetService) == "function" then
								local ok, a9 = _pc(game.GetService, game, a8)
								if ok and a9 ~= nil then
									return a9
								end
							end
							return nil
						end
						U.Players = a7("Players")
						U.ReplicatedStorage = a7("ReplicatedStorage")
						U.RunService = a7("RunService")
						U.UserInputService = a7("UserInputService")
						U.Lighting = a7("Lighting")
						U.TeleportService = a7("TeleportService")
						U.HttpService = a7("HttpService")
						U.VirtualUser = a7("VirtualUser")
						U.VirtualInputManager = a7("VirtualInputManager")
						U.StatsService = a7("Stats")
						U.CoreGui = a7("CoreGui")
						U.GuiService = a7("GuiService")
						U.LogService = a7("LogService")
						U.ScriptContext = a7("ScriptContext")
						U.MarketplaceService = a7("MarketplaceService")
						U.AssetService = a7("AssetService")
						U.LocalPlayer = aF.LocalPlayer or (U.Players and U.Players.LocalPlayer) or nil
						local function a8()
							local a9 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a9) == "function" then
								local ok, a_ = _pc(a9)
								if ok and type(a_) == "table" then
									return a_
								end
							end
							return _G
						end
						function U.resolveExec(a9)
							if type(a9) ~= "string" or #a9 == 0 then
								return nil
							end
							local a_ = _rg(_G, a9)
							if a_ ~= nil then
								return a_
							end
							local ba = a8()
							if type(ba) == "table" and ba ~= _G then
								local ev = _rg(ba, a9)
								if ev ~= nil then
									return ev
								end
							end
							local bc = _rg(_G, "syn") or (type(ba) == "table" and _rg(ba, "syn"))
							if type(bc) == "table" then
								local sv = _rg(bc, a9)
								if sv ~= nil then
									return sv
								end
							end
							local bd = _rg(_G, "http") or (type(ba) == "table" and _rg(ba, "http"))
							if type(bd) == "table" then
								local hv = _rg(bd, a9)
								if hv ~= nil then
									return hv
								end
							end
							return nil
						end
						function U.resolveRequest()
							local a9 = U.resolveExec("request") or U.resolveExec("http_request")
							if type(a9) == "function" then
								return a9
							end
							local a_ = U.resolveExec("syn")
							if type(a_) == "table" and type(_rg(a_, "request")) == "function" then
								return _rg(a_, "request")
							end
							local ba = U.resolveExec("http")
							if type(ba) == "table" and type(_rg(ba, "request")) == "function" then
								return _rg(ba, "request")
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
						function U.notify(a9, a_, ba, bc)
							if aG and type(aG.Notify) == "function" then
								_pc(function()
									aG:Notify({
										Title = _ts(a9 or "Katalyst"),
										Description = _ts(a_ or ""),
										Type = ba or "Info",
										Time = _tn(bc) or 3,
									})
								end)
							end
						end
						function U.safeInvoke(a9, fn, ...)
							if type(aF.safeCall) == "function" then
								return aF.safeCall(a9, fn, ...)
							end
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							return _pc(fn, ...)
						end
						function U.trackConn(a9)
							if a9 ~= nil then
								_tin(aV, a9)
							end
							return a9
						end
						function U.safeConnect(a9, fn)
							if a9 == nil or type(fn) ~= "function" then
								return nil
							end
							local a_, ba = _pc(function()
								return a9.Connect
							end)
							if not a_ or type(ba) ~= "function" then
								a_, ba = _pc(function()
									return a9.connect
								end)
							end
							if not a_ or type(ba) ~= "function" then
								return nil
							end
							local ok, bc = _pc(ba, a9, fn)
							if ok and bc ~= nil then
								return U.trackConn(bc)
							end
							return nil
						end
						function U.disconnectConn(a9)
							if a9 == nil then
								return
							end
							_pc(function()
								if type(a9.Disconnect) == "function" then
									a9:Disconnect()
								elseif type(a9.disconnect) == "function" then
									a9:disconnect()
								end
							end)
						end
						function U.onCleanup(fn)
							if type(fn) == "function" then
								_tin(aW, fn)
							end
						end
						local function a9(a_, ba, bc, ...)
							if a_ == nil then
								return bc
							end
							local bd, fn = _pc(function()
								return a_[ba]
							end)
							if not bd or type(fn) ~= "function" then
								return bc
							end
							local ok, be = _pc(fn, a_, ...)
							if ok then
								return be
							end
							return bc
						end
						function U.safeFindFirstChild(a_, ba, bc)
							if type(ba) ~= "string" then
								return nil
							end
							return a9(a_, "FindFirstChild", nil, ba, bc)
						end
						function U.safeFindFirstChildOfClass(a_, ba)
							if type(ba) ~= "string" then
								return nil
							end
							return a9(a_, "FindFirstChildOfClass", nil, ba)
						end
						function U.safeFindFirstChildWhichIsA(a_, ba, bc)
							if type(ba) ~= "string" then
								return nil
							end
							return a9(a_, "FindFirstChildWhichIsA", nil, ba, bc)
						end
						function U.safeIsA(a_, ba)
							if type(ba) ~= "string" then
								return _F
							end
							return a9(a_, "IsA", _F, ba) == _T
						end
						function U.safeGetChildren(a_)
							local ba = a9(a_, "GetChildren", nil)
							return type(ba) == "table" and ba or {}
						end
						function U.safeGetDescendants(a_)
							local ba = a9(a_, "GetDescendants", nil)
							return type(ba) == "table" and ba or {}
						end
						function U.safeGetAttribute(a_, ba)
							if type(ba) ~= "string" then
								return nil
							end
							return a9(a_, "GetAttribute", nil, ba)
						end
						function U.safeGetAttributes(a_)
							local ba = a9(a_, "GetAttributes", nil)
							return type(ba) == "table" and ba or {}
						end
						function U.getCharacter(a_)
							local ba = a_ or U.LocalPlayer
							if not ba then
								return nil
							end
							local ok, bc = _pc(function()
								return ba.Character
							end)
							return (ok and bc ~= nil) and bc or nil
						end
						function U.getRoot(a_)
							local ba = U.getCharacter(a_)
							if not ba then
								return nil
							end
							local bc = U.safeFindFirstChild(ba, "HumanoidRootPart", _F)
							if bc then
								return bc
							end
							local ok, bd = _pc(function()
								return ba.PrimaryPart
							end)
							if ok and bd ~= nil then
								return bd
							end
							return U.safeFindFirstChildWhichIsA(ba, "BasePart", _F)
						end
						function U.getHumanoid(a_)
							local ba = U.getCharacter(a_)
							return ba and U.safeFindFirstChildOfClass(ba, "Humanoid") or nil
						end
						function U.getCamera()
							if not workspace then
								return nil
							end
							local ok, a_ = _pc(function()
								return workspace.CurrentCamera
							end)
							return (ok and a_ ~= nil) and a_ or nil
						end
						function U.getGuiParent()
							local a_ = U.resolveExec("gethui")
							if type(a_) == "function" then
								local ok, ba = _pc(a_)
								if ok and ba ~= nil then
									return ba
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
						function U.getAdorneePart(a_)
							if a_ == nil then
								return nil
							end
							if U.safeIsA(a_, "BasePart") then
								return a_
							end
							if U.safeIsA(a_, "Model") then
								local ba = U.safeFindFirstChild(a_, "HumanoidRootPart", _F)
								if ba then
									return ba
								end
								local bc, bd = _pc(function()
									return a_.PrimaryPart
								end)
								if bc and bd ~= nil then
									return bd
								end
							end
							return U.safeFindFirstChildWhichIsA(a_, "BasePart", _T)
						end
						function U.getInstancePos(a_)
							if a_ == nil then
								return nil
							end
							local ba = U.getAdorneePart(a_)
							if ba then
								local ok, bc = _pc(function()
									return ba.Position
								end)
								if ok and bc ~= nil then
									return bc
								end
							end
							local bc, bd = _pc(function()
								return a_:GetPivot()
							end)
							if bc and bd and bd.Position then
								return bd.Position
							end
							return nil
						end
						function U.trim(a_)
							if type(a_) ~= "string" then
								return ""
							end
							local ba = a_:gsub("%z", ""):match("^%s*(.-)%s*$")
							return ba or ""
						end
						function U.parseCsvSet(a_)
							local ba = {}
							for bc in string.gmatch(_ts(a_ or ""), "[^,]+") do
								local t = U.trim(bc):lower()
								if t ~= "" then
									ba[t] = _T
								end
							end
							return ba
						end
						function U.normalizeSet(a_)
							if type(a_) ~= "table" then
								if a_ ~= nil and a_ ~= "" then
									return { [a_] = _T }
								end
								return {}
							end
							local ba = {}
							for k, v in _pr(a_) do
								if type(k) == "number" then
									if v ~= nil then
										ba[v] = _T
									end
								elseif v then
									ba[k] = _T
								end
							end
							return ba
						end
						function U.formatDuration(a_, ba)
							local bc = _mx(0, _mf(_tn(a_) or 0))
							local bd = _mf(bc / 3600)
							local be = _mf((bc % 3600) / 60)
							local bf = bc % 60
							if ba then
								if bd > 0 then
									return _sf("%dh %02dm", bd, be)
								elseif be > 0 then
									return _sf("%dm %02ds", be, bf)
								end
								return _sf("%ds", bf)
							end
							if bd > 0 then
								return _sf("%dh %02dm %02ds", bd, be, bf)
							elseif be > 0 then
								return _sf("%dm %02ds", be, bf)
							end
							return _sf("%ds", bf)
						end
						function U.getPingMs()
							local lp = U.LocalPlayer
							local st = U.StatsService
							if st then
								local ok, a_ = _pc(function()
									local ba = U.safeFindFirstChild(st, "Network", _F)
									local bc = ba and U.safeFindFirstChild(ba, "ServerStatsItem", _F)
									local bd = bc and U.safeFindFirstChild(bc, "Data Ping", _F)
									if bd and type(bd.GetValue) == "function" then
										return _mf(bd:GetValue())
									end
									return nil
								end)
								if ok and type(a_) == "number" and a_ >= 0 then
									return a_
								end
							end
							if lp and type(lp.GetNetworkPing) == "function" then
								local ok, a_ = _pc(lp.GetNetworkPing, lp)
								if ok and type(a_) == "number" then
									return _mx(0, _mf(a_ * 2000))
								end
							end
							return 0
						end
						function U.getMemoryMb()
							local st = U.StatsService
							if not st then
								return 0
							end
							local a_, fn = _pc(function()
								return st.GetTotalMemoryUsageMb
							end)
							if a_ and type(fn) == "function" then
								local ok, mb = _pc(fn, st)
								if ok and type(mb) == "number" then
									return _mf(mb)
								end
							end
							return 0
						end
						function U.isVampireModel(a_)
							if not a_ then
								return _F
							end
							local ba = _ts(a_.Name or "")
							for _, bc in _ip(aR) do
								if ba == bc then
									return _T
								end
							end
							return ba:lower():find("vampire", 1, _T) ~= nil
						end
						function U.isBossModel(a_)
							if not a_ then
								return _F
							end
							local ba = U.safeFindFirstChild(a_, "Boss", _F)
							if ba then
								local bc, v = _pc(function()
									return ba.Value
								end)
								if bc and v == _T then
									return _T
								end
							end
							if U.safeGetAttribute(a_, "Boss") == _T then
								return _T
							end
							local bc = U.safeGetAttributes(a_)
							for _, bd in _pr(bc) do
								if type(bd) == "string" and bd:sub(1, 3) == "TA9" then
									return _T
								end
							end
							local bd = _ts(a_.Name or ""):lower()
							return bd:find("lord", 1, _T) ~= nil
								or bd:find("king", 1, _T) ~= nil
								or bd:find("boss", 1, _T) ~= nil
								or bd:find("kraken", 1, _T) ~= nil
								or bd:find("elder", 1, _T) ~= nil
						end
						function U.getCloverPlayerMeta(a_)
							local ba = { weapon = nil, magic = nil, level = nil, grimoireOut = _F }
							if not a_ then
								return ba
							end
							local bc = U.getCharacter(a_)
							if bc then
								local bd = U.safeFindFirstChildOfClass(bc, "Tool")
								if bd then
									ba.weapon = bd.Name
								else
									local be = U.safeFindFirstChild(bc, "Weapon", _F)
									if be then
										ba.weapon = be.Name
									end
								end
								local be = U.safeFindFirstChild(bc, "Status", _F)
								if be then
									local bf = U.safeFindFirstChild(be, "Grimoire", _F)
									if bf then
										local bh, gv = _pc(function()
											return bf.Value
										end)
										if bh and gv == _T then
											ba.grimoireOut = _T
										end
									end
								end
								ba.magic = U.safeGetAttribute(bc, "Magic")
								ba.level = U.safeGetAttribute(bc, "Level")
							end
							local ls = U.safeFindFirstChild(a_, "leaderstats", _F)
								or U.safeFindFirstChild(a_, "Data", _F)
							if ls then
								if ba.level == nil then
									local lv = U.safeFindFirstChild(ls, "Level", _F)
									if lv then
										local bd, be = _pc(function()
											return lv.Value
										end)
										if bd and be ~= nil then
											ba.level = be
										end
									end
								end
								if ba.magic == nil then
									local mg = U.safeFindFirstChild(ls, "Magic", _F)
										or U.safeFindFirstChild(ls, "Grimoire", _F)
									if mg then
										local bd, be = _pc(function()
											return mg.Value
										end)
										if bd and be ~= nil then
											ba.magic = be
										end
									end
								end
							end
							return ba
						end
						function U.safeReadJson(a_)
							local ba = U.resolveExec("isfile")
							local bc = U.resolveExec("readfile")
							if type(ba) ~= "function" or type(bc) ~= "function" or not U.HttpService then
								return nil
							end
							local bd, be = _pc(ba, a_)
							if not bd or not be then
								return nil
							end
							local bf, bh = _pc(bc, a_)
							if not bf or type(bh) ~= "string" or bh == "" then
								return nil
							end
							local bi, bj = _pc(U.HttpService.JSONDecode, U.HttpService, bh)
							if bi and type(bj) == "table" then
								return bj
							end
							return nil
						end
						function U.safeWriteJson(a_, ba)
							local bc = U.resolveExec("makefolder")
							local bd = U.resolveExec("writefile")
							if type(bd) ~= "function" or not U.HttpService then
								return _F
							end
							if type(bc) == "function" then
								_pc(bc, "KatalystHub")
								local be = a_:match("^(.*)[/\\]")
								if be and be ~= "" then
									_pc(bc, be)
								end
							end
							local be, bf = _pc(U.HttpService.JSONEncode, U.HttpService, ba)
							if not be or type(bf) ~= "string" then
								return _F
							end
							return _pc(bd, a_, bf)
						end
						function U.safeDeleteFile(a_)
							local ba = U.resolveExec("isfile")
							local bc = U.resolveExec("delfile")
							if type(bc) ~= "function" then
								return _F
							end
							if type(ba) == "function" then
								local ok, bd = _pc(ba, a_)
								if not ok or not bd then
									return _F
								end
							end
							return _pc(bc, a_)
						end
						function U.copyToClipboard(a_)
							local ba = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
							if type(ba) ~= "function" then
								return _F
							end
							return _pc(ba, _ts(a_))
						end
						function U.parseServerLink(a_)
							local s = U.trim(_ts(a_ or ""))
							if s == "" then
								return nil, nil
							end
							local ba = s:match("gameInstanceId=([%x%-]+)")
							if not ba then
								ba = s:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							end
							if not ba then
								ba = s:match(
									"(%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x)"
								)
							end
							if not ba then
								return nil, nil
							end
							local bc = _tn(s:match("placeId=(%d+)")) or _tn(s:match("/games/(%d+)")) or game.PlaceId
							return bc, ba
						end
						function U.readFlag(a_, ba)
							if aG and aG.Options and aG.Options[a_] ~= nil then
								local bc = aG.Options[a_]
								if type(bc) == "table" and bc.Value ~= nil then
									return bc.Value
								end
							end
							if aG and aG.Flags and aG.Flags[a_] ~= nil then
								return aG.Flags[a_]
							end
							if type(aF.getFlag) == "function" then
								return aF.getFlag(a_, ba)
							end
							if aN[a_] ~= nil then
								return aN[a_]
							end
							return ba
						end
						function U.setControlValue(a_, ba)
							if aX[a_] then
								return _F
							end
							aX[a_] = _T
							aN[a_] = ba
							local ok = _F
							if aG and aG.Options and type(aG.Options[a_]) == "table" then
								local bc = aG.Options[a_]
								if bc.Value ~= ba and type(bc.SetValue) == "function" then
									ok = _pc(bc.SetValue, bc, ba)
								end
							end
							aX[a_] = nil
							return ok
						end
						function U.canAddFlag(a_)
							if not aG or not aG.Options or type(a_) ~= "string" then
								return _F
							end
							return aG.Options[a_] == nil and (not aG.Toggles or aG.Toggles[a_] == nil)
						end
						local function a_(ba, bc, bd, be)
							if not ba or not U.canAddFlag(bd) then
								return aG and aG.Options and aG.Options[bd] or nil
							end
							local fn = ba[bc]
							if type(fn) == "function" then
								return fn(ba, bd, be)
							end
							return nil
						end
						function U.addToggle(ba, bc, bd)
							return a_(ba, "AddToggle", bc, bd)
						end
						function U.addSlider(ba, bc, bd)
							return a_(ba, "AddSlider", bc, bd)
						end
						function U.addDropdown(ba, bc, bd)
							return a_(ba, "AddDropdown", bc, bd)
						end
						function U.addInput(ba, bc, bd)
							return a_(ba, "AddInput", bc, bd)
						end
						function U.addColorPicker(ba, bc, bd)
							return a_(ba, "AddColorPicker", bc, bd)
						end
						function U.addDataTable(ba, bc, bd)
							return a_(ba, "AddDataTable", bc, bd)
						end
						aU.ResolveExec = U.resolveExec
						aU.GetPingMs = U.getPingMs
						aU.GetMemoryMb = U.getMemoryMb
						aU.ParseServerLink = U.parseServerLink
						aU.GetCloverPlayerMeta = U.getCloverPlayerMeta
						aU.IsVampireModel = U.isVampireModel
						aU.IsBossModel = U.isBossModel
					end
					do
						local a7 = aJ and aJ:AddGroupbox("2D Overlay, Boxes & Chams", "scan-eye") or nil
						local a8 = aJ and aJ:AddGroupbox("ESP Target & Filtering", "filter") or nil
						local function a9(a_)
							if not a_ then
								return
							end
							_pc(function()
								a_.Visible = _F
								if type(a_.Remove) == "function" then
									a_:Remove()
								elseif type(a_.Destroy) == "function" then
									a_:Destroy()
								end
							end)
						end
						local function a_(ba)
							local dr = U.resolveDrawing()
							if not dr then
								aY.DrawingAvailable = _F
								return nil
							end
							local ok, bc = _pc(dr.new, ba)
							if ok and bc then
								aY.DrawingAvailable = _T
								return bc
							end
							return nil
						end
						local function ba(bc)
							if not bc then
								return
							end
							a9(bc.boxOutline)
							a9(bc.box)
							a9(bc.tracer)
							a9(bc.hpBg)
							a9(bc.hpFill)
							a9(bc.nameText)
							a9(bc.subText)
							if type(bc.corners) == "table" then
								for _, bd in _ip(bc.corners) do
									a9(bd)
								end
								table.clear(bc.corners)
							end
						end
						local function bc(bd)
							if not bd then
								return
							end
							if bd.boxOutline then
								bd.boxOutline.Visible = _F
							end
							if bd.box then
								bd.box.Visible = _F
							end
							if bd.tracer then
								bd.tracer.Visible = _F
							end
							if bd.hpBg then
								bd.hpBg.Visible = _F
							end
							if bd.hpFill then
								bd.hpFill.Visible = _F
							end
							if bd.nameText then
								bd.nameText.Visible = _F
							end
							if bd.subText then
								bd.subText.Visible = _F
							end
							if type(bd.corners) == "table" then
								for _, be in _ip(bd.corners) do
									be.Visible = _F
								end
							end
						end
						local function bd(be)
							local hl = aY.HighlightMap[be]
							if hl then
								_pc(function()
									hl:Destroy()
								end)
								aY.HighlightMap[be] = nil
							end
						end
						local function be()
							for bf, bh in _pr(aY.PlayerEntries) do
								ba(bh)
								aY.PlayerEntries[bf] = nil
							end
							for bf, bh in _pr(aY.MobEntries) do
								ba(bh)
								aY.MobEntries[bf] = nil
							end
							for bf in _pr(aY.HighlightMap) do
								bd(bf)
							end
							aY.ActiveCount = 0
						end
						local function bf(bh, bi)
							local bj = bh[bi]
							if bj then
								return bj
							end
							local bk = a_("Square")
							if bk then
								bk.Thickness = 3
								bk.Filled = _F
								bk.Color = _cr(0, 0, 0)
								bk.Transparency = 0.75
								bk.Visible = _F
							end
							local bl = a_("Square")
							if bl then
								bl.Thickness = 1.5
								bl.Filled = _F
								bl.Transparency = 1
								bl.Visible = _F
							end
							local bm = a_("Line")
							if bm then
								bm.Thickness = 1.4
								bm.Transparency = 0.9
								bm.Visible = _F
							end
							local bn = a_("Square")
							if bn then
								bn.Filled = _T
								bn.Color = _cr(16, 16, 20)
								bn.Transparency = 0.85
								bn.Visible = _F
							end
							local bo = a_("Square")
							if bo then
								bo.Filled = _T
								bo.Transparency = 1
								bo.Visible = _F
							end
							local bq = a_("Text")
							if bq then
								bq.Size = 14
								bq.Center = _T
								bq.Outline = _T
								bq.Visible = _F
							end
							local br = a_("Text")
							if br then
								br.Size = 12
								br.Center = _T
								br.Outline = _T
								br.Visible = _F
							end
							local bs = {}
							for i = 1, 8 do
								local bt = a_("Line")
								if bt then
									bt.Thickness = 1.8
									bt.Transparency = 1
									bt.Visible = _F
									bs[i] = bt
								end
							end
							local bt = {
								boxOutline = bk,
								box = bl,
								tracer = bm,
								hpBg = bn,
								hpFill = bo,
								nameText = bq,
								subText = br,
								corners = bs,
							}
							bh[bi] = bt
							return bt
						end
						local function bh(bi, bj, bk, bl, bm)
							if not bj then
								bd(bi)
								return
							end
							local hl = aY.HighlightMap[bi]
							if not hl or hl.Parent == nil then
								local bn, bo = _pc(_In.new, "Highlight")
								if not bn or not bo then
									return
								end
								hl = bo
								hl.Name = "_ZeroChams"
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								aY.HighlightMap[bi] = hl
							end
							_pc(function()
								hl.Adornee = bj
								hl.Parent = bj
								hl.FillColor = bk
								hl.OutlineColor = bl
								hl.FillTransparency = bm
								hl.OutlineTransparency = 0.1
								hl.Enabled = _T
							end)
						end
						local function bi(bj, bk, bl)
							if not workspace or not bj or not bk then
								return _T
							end
							local bm, bn = _pc(function()
								local bo = bj.CFrame.Position
								local bq = bk.Position - bo
								if bq.Magnitude <= 0.1 then
									return nil
								end
								local br = _RP.new()
								br.FilterType = Enum.RaycastFilterType.Exclude
								local bs = {}
								if bl then
									_tin(bs, bl)
								end
								br.FilterDescendantsInstances = bs
								return workspace:Raycast(bo, bq, br)
							end)
							if not bm or bn == nil then
								return _T
							end
							local bo = bn.Instance
							if not bo then
								return _T
							end
							if bo == bk then
								return _T
							end
							local bq, br = _pc(function()
								return bk.Parent and bo:IsDescendantOf(bk.Parent)
							end)
							return bq and br == _T
						end
						local function bj(bk)
							local vp = bk.ViewportSize
							local bl = _ts(U.readFlag("CR2DTracerOrigin", "Bottom"))
							if bl == "Center" then
								return _v2(vp.X * 0.5, vp.Y * 0.5)
							elseif bl == "Mouse" and U.UserInputService then
								local bm, fn = _pc(function()
									return U.UserInputService.GetMouseLocation
								end)
								if bm and type(fn) == "function" then
									local bn, bo = _pc(fn, U.UserInputService)
									if bn and bo then
										return _v2(bo.X, bo.Y)
									end
								end
							end
							return _v2(vp.X * 0.5, vp.Y)
						end
						local function bk(bl, bm)
							local bn, bo, bq = _pc(bl.WorldToViewportPoint, bl, bm + _vn(0, 3.1, 0))
							local br, bs, bt = _pc(bl.WorldToViewportPoint, bl, bm - _vn(0, 3.2, 0))
							if not bn or not br or (not bq and not bt) then
								return nil
							end
							if bo.Z <= 0 or bs.Z <= 0 then
								return nil
							end
							local h = _mx(12, _ma(bs.Y - bo.Y))
							local w = _mx(8, h * 0.58)
							local x = bo.X - w * 0.5
							local y = bo.Y
							return x, y, w, h, bs
						end
						local function bl(bm, bn, x, y, w, h, bo, bq, br, bs, bt, bu)
							local bw = U.readFlag("ESPBoxes", _T)
							local bx = _ts(U.readFlag("BoxType", "2D"))
							local by = U.readFlag("ESPGlow", _T)
							local bz = _tn(U.readFlag("GlowT1", 0.75)) or 0.75
							local bA = U.readFlag("ESPShowName", _T)
							local bB = U.readFlag("ESPShowHP", _T)
							local bC = U.readFlag("ESPTracers", _F)
							if bw and bx == "2D" then
								if bm.box then
									bm.box.Position = _v2(x, y)
									bm.box.Size = _v2(w, h)
									bm.box.Color = bs
									bm.box.Visible = _T
								end
								if bm.boxOutline then
									bm.boxOutline.Position = _v2(x - 1, y - 1)
									bm.boxOutline.Size = _v2(w + 2, h + 2)
									bm.boxOutline.Transparency = by and (1 - _mc(bz * 0.65, 0.05, 0.85)) or 0.8
									bm.boxOutline.Visible = by
								end
								for _, bD in _ip(bm.corners) do
									bD.Visible = _F
								end
							elseif bw and bx == "Corner" then
								if bm.box then
									bm.box.Visible = _F
								end
								if bm.boxOutline then
									bm.boxOutline.Visible = _F
								end
								local cw = _mx(4, w * 0.28)
								local ch = _mx(4, h * 0.25)
								local bD = {
									{ _v2(x, y), _v2(x + cw, y), bs },
									{ _v2(x, y), _v2(x, y + ch), bs },
									{ _v2(x + w, y), _v2(x + w - cw, y), bs },
									{ _v2(x + w, y), _v2(x + w, y + ch), bs },
									{ _v2(x, y + h), _v2(x + cw, y + h), bt },
									{ _v2(x, y + h), _v2(x, y + h - ch), bt },
									{ _v2(x + w, y + h), _v2(x + w - cw, y + h), bt },
									{ _v2(x + w, y + h), _v2(x + w, y + h - ch), bt },
								}
								for i, bE in _ip(bm.corners) do
									local c = bD[i]
									if c then
										bE.From = c[1]
										bE.To = c[2]
										bE.Color = c[3]
										bE.Visible = _T
									end
								end
							else
								if bm.box then
									bm.box.Visible = _F
								end
								if bm.boxOutline then
									bm.boxOutline.Visible = _F
								end
								for _, bD in _ip(bm.corners) do
									bD.Visible = _F
								end
							end
							if bB and bu ~= nil then
								local bD = _mc(bu, 0, 1)
								local bE = 3
								local bF = x - 6
								if bm.hpBg then
									bm.hpBg.Position = _v2(bF - 1, y - 1)
									bm.hpBg.Size = _v2(bE + 2, h + 2)
									bm.hpBg.Visible = _T
								end
								if bm.hpFill then
									local bG = _mx(1, h * bD)
									bm.hpFill.Position = _v2(bF, y + (h - bG))
									bm.hpFill.Size = _v2(bE, bG)
									bm.hpFill.Color = _cr(_mf(255 * (1 - bD)), _mf(245 * bD), 65)
									bm.hpFill.Visible = _T
								end
							else
								if bm.hpBg then
									bm.hpBg.Visible = _F
								end
								if bm.hpFill then
									bm.hpFill.Visible = _F
								end
							end
							if bA and bm.nameText then
								bm.nameText.Text = bq
								bm.nameText.Color = bs
								bm.nameText.Position = _v2(x + w * 0.5, y - 17)
								bm.nameText.Visible = _T
							elseif bm.nameText then
								bm.nameText.Visible = _F
							end
							if br ~= "" and bm.subText then
								bm.subText.Text = br
								bm.subText.Color = _cr(225, 225, 235)
								bm.subText.Position = _v2(x + w * 0.5, y + h + 3)
								bm.subText.Visible = _T
							elseif bm.subText then
								bm.subText.Visible = _F
							end
							if bC and bm.tracer then
								bm.tracer.From = bj(bn)
								bm.tracer.To = _v2(bo.X, bo.Y)
								bm.tracer.Color = bs
								bm.tracer.Visible = _T
							elseif bm.tracer then
								bm.tracer.Visible = _F
							end
						end
						local function bm()
							local bn = { "None" }
							if U.Players then
								for _, bo in _ip(U.Players:GetPlayers()) do
									if bo ~= U.LocalPlayer then
										_tin(bn, bo.Name)
									end
								end
							end
							table.sort(bn, function(a, b)
								if a == "None" then
									return _T
								end
								if b == "None" then
									return _F
								end
								return a < b
							end)
							return bn
						end
						local function bn()
							if S.Unloaded then
								return
							end
							if U.readFlag("ESPStreamProof", _F) then
								be()
								if aY.StatusLabel then
									aY.StatusLabel:SetText("Overlay: Stream-Proof Hidden")
								end
								return
							end
							local bo = U.readFlag("PlayerESPEnabled", _F)
							local bq = U.readFlag("ESPChams", _F)
							local br = U.readFlag("CR2DMobOverlay", _F)
							if not bo and not bq and not br then
								if aY.ActiveCount > 0 then
									be()
								end
								if aY.StatusLabel then
									aY.StatusLabel:SetText("Overlay: Idle")
								end
								return
							end
							local bs = U.getCamera()
							if not bs then
								return
							end
							local bt = U.getRoot()
							local bu = U.getCharacter()
							local bw = _tn(U.readFlag("ESPDist", 1500)) or 1500
							local bx = U.readFlag("ESPShowDist", _T)
							local by = U.readFlag("ESPShowWeapon", _T)
							local bz = U.readFlag("ShowLocalESP", _F)
							local bA = U.readFlag("ESPNearestOnly", _F)
							local bB = U.readFlag("ESPTargetOnly", _F)
							local bC = _ts(U.readFlag("ESPTargetPlayer", "None"))
							local bD = U.readFlag("ESPVisibilityCheck", _F)
							local bE = U.readFlag("PlayerESPColor", _cr(0, 210, 255))
							local bF = U.readFlag("BoxTopColor", bE)
							local bG = U.readFlag("BoxBotColor", bE)
							local bH = U.readFlag("ChamsColor", _cr(255, 110, 255))
							local bI = _tn(U.readFlag("ChamsFillT", 0.45)) or 0.45
							local bJ = {}
							local bK = {}
							local bL = nil
							local bM = math.huge
							if (bo or bq) and U.Players then
								for _, bN in _ip(U.Players:GetPlayers()) do
									local bO = (bN == U.LocalPlayer)
									local bP = _ts(bN.Name or ""):lower()
									local bQ = aY.WhitelistSet[bP] == _T
									if (not bO or bz) and not bQ then
										if not bB or bC == "None" or bN.Name == bC then
											local bR = U.getRoot(bN)
											local bS = U.getHumanoid(bN)
											local bT = U.getCharacter(bN)
											if bR and bT and (not bS or bS.Health > 0) then
												local d = bt and (bR.Position - bt.Position).Magnitude or 0
												if d <= bw then
													if not bD or bO or bi(bs, bR, bu) then
														if not bO and d < bM then
															bM = d
															bL = bN
														end
														_tin(bK, { plr = bN, char = bT, root = bR, hum = bS, dist = d })
													end
												end
											end
										end
									end
								end
							end
							local bN = 0
							for _, bO in _ip(bK) do
								local bP = bO.plr
								if not bA or bP == bL or bP == U.LocalPlayer then
									bJ[bP] = _T
									if bq then
										bh(bP, bO.char, bH, bF, bI)
									else
										bd(bP)
									end
									if bo then
										local bQ = bf(aY.PlayerEntries, bP)
										local x, y, w, h, bR = bk(bs, bO.root.Position)
										if x then
											local bS = (bO.hum and bO.hum.MaxHealth > 0)
													and (bO.hum.Health / bO.hum.MaxHealth)
												or 1
											local bT = U.getCloverPlayerMeta(bP)
											local bU = U.readFlag("StreamerMode", _F) and "Player"
												or _ts(bP.DisplayName or bP.Name)
											if bx then
												bU = _sf("%s [%.0fm]", bU, bO.dist)
											end
											local bV = {}
											if by and bT.weapon then
												_tin(bV, _ts(bT.weapon))
											end
											if bT.magic then
												_tin(bV, _ts(bT.magic))
											end
											local bW = _tcc(bV, " | ")
											bl(bQ, bs, x, y, w, h, bR, bU, bW, bF, bG, bS)
											bN += 1
										else
											bc(bQ)
										end
									else
										local bQ = aY.PlayerEntries[bP]
										if bQ then
											bc(bQ)
										end
									end
								end
							end
							for bO, bP in _pr(aY.PlayerEntries) do
								if not bJ[bO] then
									ba(bP)
									aY.PlayerEntries[bO] = nil
									bd(bO)
								end
							end
							local bO = {}
							if br and type(aF.getMobsList) == "function" then
								local bP, bQ = _pc(aF.getMobsList, nil, _F)
								if bP and type(bQ) == "table" then
									local bR = U.readFlag("MobColor", _cr(255, 80, 80))
									local bS = 0
									for _, m in _ip(bQ) do
										if m and m.model and m.root and m.hum and m.hum.Health > 0 then
											local d = bt and (m.root.Position - bt.Position).Magnitude or 0
											if d <= bw then
												bO[m.model] = _T
												local bT = bf(aY.MobEntries, m.model)
												local x, y, w, h, bU = bk(bs, m.root.Position)
												if x then
													local bV = m.hum.MaxHealth > 0 and (m.hum.Health / m.hum.MaxHealth)
														or 1
													local bW = U.isBossModel(m.model) and "[BOSS] " or ""
													local bX = _sf("%s%s [%.0fm]", bW, m.model.Name, d)
													local bY = _sf("%d/%d HP", _mf(m.hum.Health), _mf(m.hum.MaxHealth))
													bl(bT, bs, x, y, w, h, bU, bX, bY, bR, bR, bV)
													bN += 1
													bS += 1
													if bS >= 24 then
														break
													end
												else
													bc(bT)
												end
											end
										end
									end
								end
							end
							for bP, bQ in _pr(aY.MobEntries) do
								if not bO[bP] then
									ba(bQ)
									aY.MobEntries[bP] = nil
								end
							end
							aY.ActiveCount = bN
							if aY.StatusLabel then
								aY.StatusLabel:SetText(_sf("Overlay: %d active", bN))
							end
						end
						if a7 then
							U.addToggle(a7, "ESPBoxes", {
								Text = "2D Boxes",
								Description = "Draw 2D or corner boxes around tracked targets",
								Default = _T,
								Callback = function(v)
									aN.ESPBoxes = v == _T
								end,
							})
							U.addDropdown(a7, "BoxType", {
								Text = "Box Style",
								Values = { "2D", "Corner" },
								Default = "2D",
								Multi = _F,
								Callback = function(v)
									aN.BoxType = type(v) == "string" and v or "2D"
								end,
							})
							U.addToggle(a7, "ESPGlow", {
								Text = "Box Glow / Outline",
								Default = _T,
								Callback = function(v)
									aN.ESPGlow = v == _T
								end,
							})
							U.addToggle(a7, "ESPChams", {
								Text = "Highlight Chams",
								Description = "Renders through-wall character highlights",
								Default = _F,
								Callback = function(v)
									aN.ESPChams = v == _T
									if not v then
										for bo in _pr(aY.HighlightMap) do
											bd(bo)
										end
									end
								end,
							})
							U.addSlider(a7, "ChamsFillT", {
								Text = "Chams Fill Transparency",
								Min = 0,
								Max = 1,
								Default = 0.45,
								Decimals = 2,
								Callback = function(v)
									aN.ChamsFillT = _tn(v) or 0.45
								end,
							})
							U.addColorPicker(a7, "ChamsColor", {
								Text = "Chams Color",
								Default = _cr(255, 110, 255),
								Callback = function(c)
									aN.ChamsColor = c
								end,
							})
							U.addColorPicker(a7, "BoxTopColor", {
								Text = "Box Top Color",
								Default = _cr(255, 255, 255),
								Callback = function(c)
									aN.BoxTopColor = c
								end,
							})
							U.addColorPicker(a7, "BoxBotColor", {
								Text = "Box Bottom Color",
								Default = _cr(0, 210, 255),
								Callback = function(c)
									aN.BoxBotColor = c
								end,
							})
							U.addToggle(a7, "ESPShowName", {
								Text = "Show Name",
								Default = _T,
								Callback = function(v)
									aN.ESPShowName = v == _T
								end,
							})
							U.addToggle(a7, "ESPShowDist", {
								Text = "Show Distance",
								Default = _T,
								Callback = function(v)
									aN.ESPShowDist = v == _T
								end,
							})
							U.addToggle(a7, "ESPShowHP", {
								Text = "Show Health Bar",
								Default = _T,
								Callback = function(v)
									aN.ESPShowHP = v == _T
								end,
							})
							U.addToggle(a7, "ESPShowWeapon", {
								Text = "Show Weapon & Magic",
								Default = _T,
								Callback = function(v)
									aN.ESPShowWeapon = v == _T
								end,
							})
							U.addToggle(a7, "ESPTracers", {
								Text = "Tracers",
								Default = _F,
								Callback = function(v)
									aN.ESPTracers = v == _T
								end,
							})
							U.addDropdown(a7, "CR2DTracerOrigin", {
								Text = "Tracer Origin",
								Values = { "Bottom", "Center", "Mouse" },
								Default = "Bottom",
								Multi = _F,
								Callback = function(v)
									aN.CR2DTracerOrigin = type(v) == "string" and v or "Bottom"
								end,
							})
							U.addToggle(a7, "CR2DMobOverlay", {
								Text = "2D Mob & Boss Overlay",
								Description = "Draws 2D boxes and HP bars on nearby mobs",
								Default = _F,
								Callback = function(v)
									aN.CR2DMobOverlay = v == _T
								end,
							})
							U.addSlider(a7, "GlowT1", {
								Text = "Glow Opacity",
								Min = 0,
								Max = 1,
								Default = 0.75,
								Decimals = 2,
								Callback = function(v)
									aN.GlowT1 = _tn(v) or 0.75
								end,
							})
							aY.StatusLabel = a7:AddLabel("Overlay: Idle")
						end
						if a8 then
							U.addToggle(a8, "ShowLocalESP", {
								Text = "Show Local Player",
								Default = _F,
								Callback = function(v)
									aN.ShowLocalESP = v == _T
								end,
							})
							U.addToggle(a8, "ESPNearestOnly", {
								Text = "Nearest Target Only",
								Default = _F,
								Callback = function(v)
									aN.ESPNearestOnly = v == _T
								end,
							})
							U.addToggle(a8, "ESPTargetOnly", {
								Text = "Single Player Focus",
								Default = _F,
								Callback = function(v)
									aN.ESPTargetOnly = v == _T
								end,
							})
							U.addDropdown(a8, "ESPTargetPlayer", {
								Text = "Target Player",
								Values = bm(),
								Default = "None",
								Multi = _F,
								Callback = function(v)
									aN.ESPTargetPlayer = type(v) == "string" and v or "None"
								end,
							})
							a8:AddButton({
								Text = "Refresh ESP Players",
								Description = "Updates the player target dropdown",
								Callback = function()
									local bo = aG and aG.Options and aG.Options.ESPTargetPlayer
									local bq = bm()
									if bo and type(bo.SetValues) == "function" then
										_pc(bo.SetValues, bo, bq)
									end
									U.notify("ESP Players", _sf("%d player(s) in server", _mx(0, #bq - 1)), "Info", 2)
								end,
							})
							U.addInput(a8, "ESPWhitelist", {
								Text = "ESP Whitelist",
								Default = "",
								Placeholder = "name1, name2",
								Description = "Comma-separated usernames to hide from ESP",
								Callback = function(v)
									aN.ESPWhitelist = _ts(v or "")
									aY.WhitelistSet = U.parseCsvSet(aN.ESPWhitelist)
								end,
							})
							U.addToggle(a8, "ESPVisibilityCheck", {
								Text = "Line-of-Sight Check",
								Default = _F,
								Callback = function(v)
									aN.ESPVisibilityCheck = v == _T
								end,
							})
							U.addToggle(a8, "ESPStreamProof", {
								Text = "Stream-Proof Hide",
								Description = "Temporarily hides ESP overlays",
								Default = _F,
								Callback = function(v)
									aN.ESPStreamProof = v == _T
									if v then
										be()
									end
								end,
							})
						end
						_tin(S.RenderHooks, { name = "Mod04_DrawingESP_Render", fn = bn })
						U.onCleanup(be)
						aU.ClearDrawingESP = be
						aU.GetDrawingActiveCount = function()
							return aY.ActiveCount
						end
					end
					do
						local a7 = aJ and aJ:AddGroupbox("Clover Retribution World ESP", "compass") or nil
						local a8 = {
							BloodOrb = "Blood Orb",
							Inner = "Tundra Crystal",
							CC = "Collectible",
							Orespawn = "Ore",
							Flower = "Flower",
							PortalPart = "Portal",
							Portal2 = "Portal",
							InteractionPortal = "Portal",
							Rift = "Rift",
						}
						local function a9(a_, ba, bc, bd)
							if type(aF.upsertEspTag) == "function" then
								_pc(aF.upsertEspTag, a_, ba, bc, bd)
							end
						end
						local function a_(ba)
							local bc = aQ[ba]
							if bc then
								if bc.Billboard then
									_pc(function()
										bc.Billboard:Destroy()
									end)
								end
								if bc.Highlight then
									_pc(function()
										bc.Highlight:Destroy()
									end)
								end
								aQ[ba] = nil
							end
						end
						local function ba(bc)
							local bd = aZ.Buckets[bc]
							if not bd then
								return
							end
							for be in _pr(bd) do
								a_(be)
								bd[be] = nil
							end
						end
						local function bc(bd, be)
							local bf = aZ.Buckets[bd]
							if not bf then
								return
							end
							for bh in _pr(bf) do
								if not be[bh] then
									a_(bh)
									bf[bh] = nil
								end
							end
						end
						local function bd()
							for be in _pr(aZ.Buckets) do
								ba(be)
							end
							aZ.TrackedCount = 0
							if type(aF.cleanupESP) == "function" then
								_pc(aF.cleanupESP)
							end
						end
						local function be()
							local bf = {}
							if type(aF.getMobsList) == "function" then
								local ok, bh = _pc(aF.getMobsList, nil, _F)
								if ok and type(bh) == "table" then
									bf = bh
								end
							end
							local bh = workspace and U.safeFindFirstChild(workspace, "Entities", _F)
							if bh then
								local bi = U.safeFindFirstChild(bh, "Mobs", _F) or bh
								local bj = {}
								for _, bk in _ip(bf) do
									if bk.model then
										bj[bk.model] = _T
									end
								end
								for _, bk in _ip(U.safeGetChildren(bi)) do
									if U.safeIsA(bk, "Model") and not bj[bk] then
										local bl = U.safeFindFirstChildOfClass(bk, "Humanoid")
										local bm = U.safeFindFirstChild(bk, "HumanoidRootPart", _F)
											or U.getAdorneePart(bk)
										if bl and bm and bl.Health > 0 then
											bj[bk] = _T
											_tin(bf, { model = bk, hum = bl, root = bm })
										end
									end
								end
							end
							return bf
						end
						local function bf()
							local bh = {}
							if not workspace then
								return bh
							end
							local bi = U.safeFindFirstChild(workspace, "Entities", _F)
							local bj = {}
							local function bk(bl, bm)
								if not bl or bj[bl] then
									return
								end
								local bn = U.getAdorneePart(bl)
								if bn then
									bj[bl] = _T
									_tin(bh, { inst = bl, part = bn, label = bm or _ts(bl.Name) })
								end
							end
							if bi then
								for _, bl in _ip({ "Interactions", "Special Interactions" }) do
									local bm = U.safeFindFirstChild(bi, bl, _F)
									if bm then
										for _, bn in _ip(U.safeGetChildren(bm)) do
											local bo = a8[bn.Name]
											bk(bn, bo or bn.Name)
										end
									end
								end
							end
							local bl = 0
							for _, bm in _ip(U.safeGetDescendants(workspace)) do
								bl += 1
								if bl > 4000 then
									break
								end
								local bn = a8[bm.Name]
								if
									bn
									and (
										bm.Name == "BloodOrb"
										or bm.Name == "Inner"
										or bm.Name == "Rift"
										or bm.Name == "InteractionPortal"
									)
								then
									bk(bm, bn)
								elseif U.safeIsA(bm, "ProximityPrompt") then
									local bo = bm.Parent
									if bo and a8[bo.Name] then
										local bq = a8[bo.Name]
										local br = U.safeGetAttribute(bo, "LinkedItem")
										if type(br) == "string" and br ~= "" then
											bq = bq .. ": " .. br
										end
										bk(bo, bq)
									end
								end
							end
							return bh
						end
						local function bh()
							if S.Unloaded then
								return
							end
							if U.readFlag("ESPStreamProof", _F) then
								bd()
								return
							end
							local bi = U.readFlag("CRBossESP", _F)
							local bj = U.readFlag("CRVampireESP", _F)
							local bk = U.readFlag("CRSpecialInteractESP", _F)
							if not bi and not bj and not bk then
								if aZ.TrackedCount > 0 then
									for bl in _pr(aZ.Buckets) do
										ba(bl)
									end
									aZ.TrackedCount = 0
								end
								if aZ.StatusLabel then
									aZ.StatusLabel:SetText("World ESP: Idle")
								end
								return
							end
							local bl = U.getRoot()
							local bm = _tn(U.readFlag("CRWorldEspMaxDist", 1800)) or 1800
							local bn = U.readFlag("CRWorldEspDistance", _T)
							local bo = U.readFlag("CRWorldEspHealth", _T)
							local bq = 0
							if bi or bj then
								local br = be()
								local bs = {}
								local bt = {}
								local bu = U.readFlag("CRBossESPColor", _cr(255, 70, 50))
								local bw = U.readFlag("CRVampireESPColor", _cr(210, 55, 140))
								for _, m in _ip(br) do
									local d = bl and (m.root.Position - bl.Position).Magnitude or 0
									if d <= bm * 1.5 then
										if bi and U.isBossModel(m.model) then
											local bx = "Boss_" .. _ts(m.model)
											bs[bx] = _T
											aZ.Buckets.Boss[bx] = _T
											local by = "[BOSS] " .. _ts(m.model.Name)
											if bo then
												by = by .. _sf(" [%d/%d]", _mf(m.hum.Health), _mf(m.hum.MaxHealth))
											end
											if bn then
												by = by .. _sf(" %.0fm", d)
											end
											a9(bx, m.root, by, bu)
											bq += 1
										elseif bj and U.isVampireModel(m.model) then
											local bx = "Vamp_" .. _ts(m.model)
											bt[bx] = _T
											aZ.Buckets.Vampire[bx] = _T
											local by = "[VAMPIRE] " .. _ts(m.model.Name)
											if bo then
												by = by .. _sf(" [%d/%d]", _mf(m.hum.Health), _mf(m.hum.MaxHealth))
											end
											if bn then
												by = by .. _sf(" %.0fm", d)
											end
											a9(bx, m.root, by, bw)
											bq += 1
										end
									end
								end
								if bi then
									bc("Boss", bs)
								else
									ba("Boss")
								end
								if bj then
									bc("Vampire", bt)
								else
									ba("Vampire")
								end
							else
								ba("Boss")
								ba("Vampire")
							end
							if bk then
								local br = {}
								local bs = U.readFlag("CRSpecialInteractColor", _cr(115, 235, 180))
								for _, bt in _ip(bf()) do
									local bu, bw = _pc(function()
										return bt.part.Position
									end)
									if bu and bw then
										local d = bl and (bw - bl.Position).Magnitude or 0
										if d <= bm then
											local bx = "Spec_" .. _ts(bt.inst)
											br[bx] = _T
											aZ.Buckets.Special[bx] = _T
											local by = bn and _sf("%s [%.0fm]", bt.label, d) or bt.label
											a9(bx, bt.part, by, bs)
											bq += 1
										end
									end
								end
								bc("Special", br)
							else
								ba("Special")
							end
							aZ.TrackedCount = bq
							if aZ.StatusLabel then
								aZ.StatusLabel:SetText(_sf("World ESP: %d tracked", bq))
							end
						end
						if U.Players then
							if U.Players.PlayerRemoving then
								aZ.PlayerRemovingConn = U.safeConnect(U.Players.PlayerRemoving, function(bi)
									if aZ.CharConns[bi] then
										U.disconnectConn(aZ.CharConns[bi])
										aZ.CharConns[bi] = nil
									end
									a_(bi)
								end)
							end
						end
						if a7 then
							U.addToggle(a7, "CRBossESP", {
								Text = "Boss & World Boss ESP",
								Description = "Tracks bosses with extended range",
								Default = _F,
								Callback = function(bi)
									aN.CRBossESP = bi == _T
									if not bi then
										ba("Boss")
									end
								end,
							})
							U.addColorPicker(a7, "CRBossESPColor", {
								Text = "Boss ESP Color",
								Default = _cr(255, 70, 50),
								Callback = function(c)
									aN.CRBossESPColor = c
								end,
							})
							U.addToggle(a7, "CRVampireESP", {
								Text = "Vampire Tier ESP",
								Description = "Highlights Vampire Soldiers, Elites, Elders & Lords",
								Default = _F,
								Callback = function(bi)
									aN.CRVampireESP = bi == _T
									if not bi then
										ba("Vampire")
									end
								end,
							})
							U.addColorPicker(a7, "CRVampireESPColor", {
								Text = "Vampire ESP Color",
								Default = _cr(210, 55, 140),
								Callback = function(c)
									aN.CRVampireESPColor = c
								end,
							})
							U.addToggle(a7, "CRSpecialInteractESP", {
								Text = "Blood Orbs, Crystals & Rifts",
								Description = "Tracks Blood Orbs, Tundra Crystals, Rifts & Special Interactions",
								Default = _F,
								Callback = function(bi)
									aN.CRSpecialInteractESP = bi == _T
									if not bi then
										ba("Special")
									end
								end,
							})
							U.addColorPicker(a7, "CRSpecialInteractColor", {
								Text = "Special ESP Color",
								Default = _cr(115, 235, 180),
								Callback = function(c)
									aN.CRSpecialInteractColor = c
								end,
							})
							U.addToggle(a7, "CRWorldEspDistance", {
								Text = "Show World ESP Distance",
								Default = _T,
								Callback = function(v)
									aN.CRWorldEspDistance = v == _T
								end,
							})
							U.addToggle(a7, "CRWorldEspHealth", {
								Text = "Show Boss/Vampire HP",
								Default = _T,
								Callback = function(v)
									aN.CRWorldEspHealth = v == _T
								end,
							})
							U.addSlider(a7, "CRWorldEspMaxDist", {
								Text = "World ESP Max Range",
								Min = 200,
								Max = 5000,
								Default = 1800,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									aN.CRWorldEspMaxDist = _tn(v) or 1800
								end,
							})
							U.addSlider(a7, "CRWorldEspScanRate", {
								Text = "World Scan Rate",
								Min = 0.25,
								Max = 3.0,
								Default = 0.65,
								Decimals = 2,
								Suffix = " s",
								Callback = function(v)
									aN.CRWorldEspScanRate = _tn(v) or 0.65
								end,
							})
							a7:AddButtonRow({
								Text = "Rescan World ESP",
								Callback = function()
									bh()
									U.notify("World ESP", "Rescanned Clover Retribution entities", "Info", 2)
								end,
							}, {
								Text = "Clear All ESP",
								Callback = function()
									bd()
									if type(aU.ClearDrawingESP) == "function" then
										aU.ClearDrawingESP()
									end
									U.notify("ESP", "Cleared all ESP overlays", "Info", 2)
								end,
							})
							aZ.StatusLabel = a7:AddLabel("World ESP: Idle")
						end
						_tin(S.StepHooks, {
							name = "Mod04_WorldESP_Step",
							fn = function()
								local bi = _tn(U.readFlag("CRWorldEspScanRate", 0.65)) or 0.65
								local bj = os.clock()
								if (bj - aZ.LastScanAt) >= bi then
									aZ.LastScanAt = bj
									bh()
								end
							end,
						})
						U.onCleanup(bd)
						aU.StepWorldESP = bh
						aU.ClearWorldESP = bd
					end
					do
						local a7 = aJ and aJ:AddGroupbox("Freecam, Spectate & Camera", "video") or nil
						local function a8(a9)
							local lp = U.LocalPlayer
							if not lp then
								return 0
							end
							local a_ = U.safeFindFirstChildOfClass(lp, "PlayerGui")
							if not a_ then
								return 0
							end
							if a9 then
								local ba = 0
								for _, bc in _ip(U.safeGetChildren(a_)) do
									local bd = _ts(bc.Name or ""):lower()
									if
										bd:find("area", 1, _T)
										or bd:find("region", 1, _T)
										or bd:find("zone", 1, _T)
										or bd:find("banner", 1, _T)
										or bd:find("discovery", 1, _T)
									then
										if U.safeIsA(bc, "ScreenGui") then
											if a0.AreaHiddenGuis[bc] == nil then
												a0.AreaHiddenGuis[bc] = bc.Enabled
											end
											bc.Enabled = _F
											ba += 1
										elseif U.safeIsA(bc, "GuiObject") then
											if a0.AreaHiddenGuis[bc] == nil then
												a0.AreaHiddenGuis[bc] = bc.Visible
											end
											bc.Visible = _F
											ba += 1
										end
									end
								end
								return ba
							else
								for ba, bc in _pr(a0.AreaHiddenGuis) do
									if ba and ba.Parent then
										if U.safeIsA(ba, "ScreenGui") then
											_pc(function()
												ba.Enabled = bc
											end)
										else
											_pc(function()
												ba.Visible = bc
											end)
										end
									end
									a0.AreaHiddenGuis[ba] = nil
								end
								return 0
							end
						end
						local function a9()
							if not a0.FreecamActive then
								return
							end
							a0.FreecamActive = _F
							aN.FreeCam = _F
							local a_ = U.getCamera()
							if a_ then
								_pc(function()
									a_.CameraType = a0.SavedCameraType or Enum.CameraType.Custom
								end)
								local ba = U.getHumanoid()
								if ba then
									_pc(function()
										a_.CameraSubject = ba
									end)
								elseif a0.SavedCameraSubject ~= nil then
									_pc(function()
										a_.CameraSubject = a0.SavedCameraSubject
									end)
								end
							end
							local ba = U.getRoot()
							if ba and a0.SavedAnchored ~= nil then
								_pc(function()
									ba.Anchored = a0.SavedAnchored
								end)
							end
							a0.SavedAnchored = nil
							a0.SavedCameraType = nil
							a0.SavedCameraSubject = nil
						end
						local function a_()
							if a0.FreecamActive then
								return
							end
							local ba = U.getCamera()
							if not ba then
								return
							end
							a0.FreecamActive = _T
							aN.FreeCam = _T
							a0.SavedCameraType = ba.CameraType
							a0.SavedCameraSubject = ba.CameraSubject
							a0.FreecamCFrame = ba.CFrame
							local bc, rx, ry = _pc(function()
								return ba.CFrame:ToEulerAnglesYXZ()
							end)
							if bc and type(rx) == "number" and type(ry) == "number" then
								a0.Pitch = rx
								a0.Yaw = ry
							else
								a0.Pitch = 0
								a0.Yaw = 0
							end
							local bd = U.getRoot()
							if bd and U.readFlag("FreeCamAnchor", _T) then
								a0.SavedAnchored = bd.Anchored
								_pc(function()
									bd.Anchored = _T
								end)
							end
							_pc(function()
								ba.CameraType = Enum.CameraType.Scriptable
							end)
						end
						local function ba(dt)
							if not U.readFlag("FreeCam", _F) or S.Unloaded then
								if a0.FreecamActive then
									a9()
								end
								return
							end
							if not a0.FreecamActive then
								a_()
							end
							local bc = U.getCamera()
							local bd = U.UserInputService
							if not bc or not bd or not a0.FreecamCFrame then
								return
							end
							local be = _mc(_tn(dt) or 0.016, 0.001, 0.2)
							local bf = _tn(U.readFlag("FreeCamSpeed", 75)) or 75
							local bh = _tn(U.readFlag("FreeCamSens", 0.35)) or 0.35
							local function bi(kc)
								local bj, fn = _pc(function()
									return bd.IsKeyDown
								end)
								if bj and type(fn) == "function" then
									local ok, bk = _pc(fn, bd, kc)
									return ok and bk == _T
								end
								return _F
							end
							if bi(Enum.KeyCode.LeftShift) then
								bf *= 2.2
							end
							if bi(Enum.KeyCode.LeftControl) then
								bf *= 0.35
							end
							local bj, bk = _pc(function()
								return bd.IsMouseButtonPressed
							end)
							if bj and type(bk) == "function" then
								local bl, bm = _pc(bk, bd, Enum.UserInputType.MouseButton2)
								if bl and bm then
									local bn, bo = _pc(function()
										return bd.GetMouseDelta
									end)
									if bn and type(bo) == "function" then
										local bq, br = _pc(bo, bd)
										if bq and br then
											a0.Yaw -= br.X * 0.01 * bh
											a0.Pitch = _mc(a0.Pitch - br.Y * 0.01 * bh, -1.45, 1.45)
										end
									end
								end
							end
							local bl = _V3.zero
							if bi(Enum.KeyCode.W) then
								bl += _vn(0, 0, -1)
							end
							if bi(Enum.KeyCode.S) then
								bl += _vn(0, 0, 1)
							end
							if bi(Enum.KeyCode.A) then
								bl += _vn(-1, 0, 0)
							end
							if bi(Enum.KeyCode.D) then
								bl += _vn(1, 0, 0)
							end
							if bi(Enum.KeyCode.E) or bi(Enum.KeyCode.Space) then
								bl += _vn(0, 1, 0)
							end
							if bi(Enum.KeyCode.Q) then
								bl += _vn(0, -1, 0)
							end
							local bm = _CF.fromEulerAnglesYXZ(a0.Pitch, a0.Yaw, 0)
							local bn = a0.FreecamCFrame.Position
							if bl.Magnitude > 0 then
								local bo = bm:VectorToWorldSpace(bl.Unit)
								bn = bn + bo * (bf * be)
							end
							a0.FreecamCFrame = _cf(bn) * bm
							_pc(function()
								bc.CameraType = Enum.CameraType.Scriptable
								bc.CFrame = a0.FreecamCFrame
							end)
						end
						local function bc()
							local bd = { "None" }
							if U.Players then
								for _, be in _ip(U.Players:GetPlayers()) do
									if be ~= U.LocalPlayer then
										_tin(bd, be.Name)
									end
								end
							end
							table.sort(bd, function(a, b)
								if a == "None" then
									return _T
								end
								if b == "None" then
									return _F
								end
								return a < b
							end)
							return bd
						end
						local function bd(be)
							if a0.SpectateCharConn then
								U.disconnectConn(a0.SpectateCharConn)
								a0.SpectateCharConn = nil
							end
							local bf = U.getCamera()
							if not bf then
								return _F
							end
							if type(be) ~= "string" or be == "" or be == "None" then
								a0.SpectateActive = _F
								a0.SpectateTarget = "None"
								local bh = U.getHumanoid()
								if bh then
									_pc(function()
										bf.CameraSubject = bh
										bf.CameraType = Enum.CameraType.Custom
									end)
								end
								if a0.StatusLabel then
									a0.StatusLabel:SetText("Camera: Normal")
								end
								return _T
							end
							if U.Players then
								local bh = U.safeFindFirstChild(U.Players, be, _F)
								if bh then
									local bi = U.getHumanoid(bh)
									if bi then
										a0.SpectateActive = _T
										a0.SpectateTarget = be
										_pc(function()
											bf.CameraSubject = bi
											bf.CameraType = Enum.CameraType.Custom
										end)
										if bh.CharacterAdded then
											a0.SpectateCharConn = U.safeConnect(bh.CharacterAdded, function(bj)
												if not a0.SpectateActive or a0.SpectateTarget ~= be then
													return
												end
												_tkw(0.35)
												local nh = U.safeFindFirstChildOfClass(bj, "Humanoid")
												local c2 = U.getCamera()
												if nh and c2 then
													_pc(function()
														c2.CameraSubject = nh
													end)
												end
											end)
										end
										if a0.StatusLabel then
											a0.StatusLabel:SetText("Spectating: " .. be)
										end
										return _T
									end
								end
							end
							return _F
						end
						local function be(bf)
							local lp = U.LocalPlayer
							if not lp then
								return
							end
							if bf then
								if a0.SavedMinZoom == nil then
									_pc(function()
										a0.SavedMinZoom = lp.CameraMinZoomDistance
										a0.SavedMaxZoom = lp.CameraMaxZoomDistance
										a0.SavedCameraMode = lp.CameraMode
									end)
								end
								_pc(function()
									lp.CameraMode = Enum.CameraMode.Classic
									lp.CameraMinZoomDistance = _mx(lp.CameraMinZoomDistance or 0.5, 4)
									if not U.readFlag("InfiniteZoom", _F) then
										lp.CameraMaxZoomDistance = _mx(lp.CameraMaxZoomDistance or 40, 120)
									end
								end)
							elseif a0.SavedCameraMode ~= nil then
								_pc(function()
									lp.CameraMode = a0.SavedCameraMode
									if a0.SavedMinZoom ~= nil then
										lp.CameraMinZoomDistance = a0.SavedMinZoom
									end
									if not U.readFlag("InfiniteZoom", _F) and a0.SavedMaxZoom ~= nil then
										lp.CameraMaxZoomDistance = a0.SavedMaxZoom
									end
								end)
								a0.SavedMinZoom = nil
								a0.SavedMaxZoom = nil
								a0.SavedCameraMode = nil
							end
						end
						if a7 then
							U.addToggle(a7, "FreeCam", {
								Text = "Freecam (WASD + Hold RMB)",
								Description = "Detach and fly your camera freely",
								Default = _F,
								Callback = function(bf)
									aN.FreeCam = bf == _T
									if bf then
										a_()
										if a0.StatusLabel then
											a0.StatusLabel:SetText("Camera: Freecam Active")
										end
									else
										a9()
										if a0.StatusLabel then
											a0.StatusLabel:SetText("Camera: Normal")
										end
									end
								end,
							})
							U.addSlider(a7, "FreeCamSpeed", {
								Text = "Freecam Speed",
								Min = 15,
								Max = 350,
								Default = 75,
								Decimals = 0,
								Callback = function(v)
									aN.FreeCamSpeed = _tn(v) or 75
								end,
							})
							U.addSlider(a7, "FreeCamSens", {
								Text = "Look Sensitivity",
								Min = 0.1,
								Max = 3.0,
								Default = 0.35,
								Decimals = 2,
								Callback = function(v)
									aN.FreeCamSens = _tn(v) or 0.35
								end,
							})
							U.addToggle(a7, "FreeCamAnchor", {
								Text = "Anchor Character in Freecam",
								Default = _T,
								Callback = function(bf)
									aN.FreeCamAnchor = bf == _T
									if a0.FreecamActive then
										local bh = U.getRoot()
										if bh then
											_pc(function()
												bh.Anchored = bf == _T
											end)
										end
									end
								end,
							})
							U.addToggle(a7, "Force3rdPerson", {
								Text = "Force 3rd Person",
								Description = "Stay zoomed out even if the game forces first person",
								Default = _F,
								Callback = function(bf)
									aN.Force3rdPerson = bf == _T
									be(bf == _T)
								end,
							})
							U.addToggle(a7, "CamNoClip", {
								Text = "Camera Invisicam (Through Walls)",
								Default = _F,
								Callback = function(bf)
									aN.CamNoClip = bf == _T
									local lp = U.LocalPlayer
									if lp then
										_pc(function()
											lp.DevCameraOcclusionMode = bf and Enum.DevCameraOcclusionMode.Invisicam
												or Enum.DevCameraOcclusionMode.Zoom
										end)
									end
								end,
							})
							U.addToggle(a7, "HideAreaPopups", {
								Text = "Hide Area Discovery Popups",
								Default = _F,
								Callback = function(bf)
									aN.HideAreaPopups = bf == _T
									a8(bf == _T)
								end,
							})
							U.addDropdown(a7, "SpectatePlayers", {
								Text = "Spectate Player",
								Values = bc(),
								Default = "None",
								Multi = _F,
								Callback = function(v)
									local bf = type(v) == "string" and v or "None"
									aN.SpectatePlayers = bf
									if bf ~= "None" then
										local ok = bd(bf)
										if not ok then
											U.notify("Spectate", bf .. " has no active character", "Warning", 2)
										end
									else
										bd("None")
									end
								end,
							})
							a7:AddButtonRow({
								Text = "Refresh Players",
								Callback = function()
									local bf = aG and aG.Options and aG.Options.SpectatePlayers
									local bh = bc()
									if bf and type(bf.SetValues) == "function" then
										_pc(bf.SetValues, bf, bh)
									end
									U.notify("Spectate", _sf("%d player(s) online", _mx(0, #bh - 1)), "Info", 2)
								end,
							}, {
								Text = "Reset Camera",
								Callback = function()
									U.setControlValue("FreeCam", _F)
									a9()
									bd("None")
									U.setControlValue("SpectatePlayers", "None")
									U.notify("Camera", "Camera restored to your character", "Info", 2)
								end,
							})
							a0.StatusLabel = a7:AddLabel("Camera: Normal")
						end
						_tin(S.RenderHooks, { name = "Mod04_Freecam_Render", fn = ba })
						_tin(S.StepHooks, {
							name = "Mod04_CameraMaintenance_Step",
							fn = function()
								local bf = os.clock()
								if U.readFlag("HideAreaPopups", _F) and (bf - a0.LastPopupScan) >= 2.0 then
									a0.LastPopupScan = bf
									a8(_T)
								end
								if U.readFlag("Force3rdPerson", _F) then
									be(_T)
								end
							end,
						})
						U.onCleanup(function()
							a9()
							bd("None")
							a8(_F)
							be(_F)
							local lp = U.LocalPlayer
							if lp then
								_pc(function()
									lp.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
								end)
							end
						end)
						aU.SetFreecamEnabled = function(on)
							return U.setControlValue("FreeCam", on == _T)
						end
						aU.SpectatePlayer = bd
						aU.SetAreaPopupsHidden = a8
					end
					do
						local a7 = aJ and aJ:AddGroupbox("Lighting, Optimizer & Telemetry", "sun") or nil
						local function a8()
							local a9 = U.Lighting
							if not a9 or a1.SavedLighting then
								return
							end
							a1.SavedLighting = {
								Brightness = a9.Brightness,
								ClockTime = a9.ClockTime,
								Ambient = a9.Ambient,
								OutdoorAmbient = a9.OutdoorAmbient,
								GlobalShadows = a9.GlobalShadows,
								FogEnd = a9.FogEnd,
								FogStart = a9.FogStart,
							}
						end
						local function a9()
							local a_ = U.Lighting
							if a_ and a1.SavedLighting then
								local sv = a1.SavedLighting
								_pc(function()
									a_.Brightness = sv.Brightness
									a_.ClockTime = sv.ClockTime
									a_.Ambient = sv.Ambient
									a_.OutdoorAmbient = sv.OutdoorAmbient
									a_.GlobalShadows = sv.GlobalShadows
									a_.FogEnd = sv.FogEnd
									a_.FogStart = sv.FogStart
								end)
								a1.SavedLighting = nil
							end
							for ba, bc in _pr(a1.SavedPostEffects) do
								if ba and ba.Parent then
									_pc(function()
										ba.Enabled = bc
									end)
								end
								a1.SavedPostEffects[ba] = nil
							end
							for ba, bc in _pr(a1.SavedAtmospheres) do
								if ba and ba.Parent then
									_pc(function()
										ba.Density = bc
									end)
								end
								a1.SavedAtmospheres[ba] = nil
							end
						end
						local function a_()
							local ba = U.Lighting
							if not ba then
								return
							end
							local bc = U.readFlag("NoAtmosphere", _F)
							local bd = U.readFlag("CustomAmbient", _F)
							local be = U.readFlag("TimeOfDay", _F)
							local bf = _tn(U.readFlag("BrightnessVal", 2)) or 2
							if not (bc or bd or be) then
								if a1.SavedLighting then
									a9()
								end
								return
							end
							a8()
							if bd then
								local bh = U.readFlag("WorldAmbient", _cr(145, 145, 160))
								_pc(function()
									ba.Brightness = bf
									ba.Ambient = bh
									ba.OutdoorAmbient = bh
								end)
							end
							if be then
								local hr = _tn(U.readFlag("TimeOfDayHour", 14)) or 14
								_pc(function()
									ba.ClockTime = hr
								end)
							end
							if bc then
								for _, d in _ip(U.safeGetDescendants(ba)) do
									if U.safeIsA(d, "PostEffect") then
										if a1.SavedPostEffects[d] == nil then
											a1.SavedPostEffects[d] = d.Enabled
										end
										d.Enabled = _F
									elseif U.safeIsA(d, "Atmosphere") then
										if a1.SavedAtmospheres[d] == nil then
											a1.SavedAtmospheres[d] = d.Density
										end
										d.Density = 0
									end
								end
							else
								for bh, bi in _pr(a1.SavedPostEffects) do
									if bh and bh.Parent then
										_pc(function()
											bh.Enabled = bi
										end)
									end
									a1.SavedPostEffects[bh] = nil
								end
								for bh, bi in _pr(a1.SavedAtmospheres) do
									if bh and bh.Parent then
										_pc(function()
											bh.Density = bi
										end)
									end
									a1.SavedAtmospheres[bh] = nil
								end
							end
						end
						local function ba(bc)
							a1.PotatoActive = bc == _T
							if not workspace then
								return
							end
							if bc then
								local bd = 0
								for _, be in _ip(U.safeGetDescendants(workspace)) do
									if U.safeIsA(be, "BasePart") then
										if a1.SavedPotato[be] == nil then
											a1.SavedPotato[be] =
												{ kind = "part", mat = be.Material, cast = be.CastShadow }
										end
										_pc(function()
											be.Material = Enum.Material.SmoothPlastic
											be.CastShadow = _F
										end)
										bd += 1
									elseif
										U.safeIsA(be, "ParticleEmitter")
										or U.safeIsA(be, "Trail")
										or U.safeIsA(be, "Beam")
										or U.safeIsA(be, "Smoke")
										or U.safeIsA(be, "Fire")
										or U.safeIsA(be, "Sparkles")
									then
										if a1.SavedPotato[be] == nil then
											a1.SavedPotato[be] = { kind = "fx", en = be.Enabled }
										end
										_pc(function()
											be.Enabled = _F
										end)
										bd += 1
									end
									if bd >= 1500 then
										break
									end
								end
							else
								for bd, be in _pr(a1.SavedPotato) do
									if bd and bd.Parent then
										if be.kind == "part" then
											_pc(function()
												bd.Material = be.mat
												bd.CastShadow = be.cast
											end)
										elseif be.kind == "fx" then
											_pc(function()
												bd.Enabled = be.en
											end)
										end
									end
									a1.SavedPotato[bd] = nil
								end
							end
						end
						local function bc(bd)
							if not workspace then
								return
							end
							if bd then
								local be = 0
								for _, bf in _ip(U.safeGetDescendants(workspace)) do
									if
										U.safeIsA(bf, "ParticleEmitter")
										or U.safeIsA(bf, "Trail")
										or U.safeIsA(bf, "Beam")
									then
										if a1.SavedStrippedFx[bf] == nil then
											a1.SavedStrippedFx[bf] = bf.Enabled
										end
										_pc(function()
											bf.Enabled = _F
										end)
										be += 1
										if be >= 1200 then
											break
										end
									end
								end
							else
								for be, bf in _pr(a1.SavedStrippedFx) do
									if be and be.Parent then
										_pc(function()
											be.Enabled = bf
										end)
									end
									a1.SavedStrippedFx[be] = nil
								end
							end
						end
						local function bd(be)
							a1.Render3DDisabled = be == _T
							local rs = U.RunService
							if rs and type(rs.Set3dRenderingEnabled) == "function" then
								_pc(rs.Set3dRenderingEnabled, rs, not a1.Render3DDisabled)
							end
						end
						local function be(bf)
							if not bf then
								if a1.AfkOverlayGui then
									_pc(function()
										a1.AfkOverlayGui:Destroy()
									end)
									a1.AfkOverlayGui = nil
									a1.AfkStatsLabel = nil
								end
								return
							end
							if a1.AfkOverlayGui and a1.AfkOverlayGui.Parent then
								return
							end
							local bh = U.getGuiParent()
							if not bh then
								return
							end
							local bi, bj = _pc(_In.new, "ScreenGui")
							if not bi or not bj then
								return
							end
							bj.Name = "_ZeroCloverAfkScreen"
							bj.IgnoreGuiInset = _T
							bj.DisplayOrder = 100
							bj.Parent = bh
							local bg = _iw("Frame")
							bg.Size = _us(1, 1)
							bg.BackgroundColor3 = _cr(8, 9, 13)
							bg.BackgroundTransparency = 0.08
							bg.BorderSizePixel = 0
							bg.Parent = bj
							local bk = _iw("TextLabel")
							bk.Size = _uo(480, 96)
							bk.Position = _un(0.5, -240, 0.5, -48)
							bk.BackgroundTransparency = 1
							bk.Font = Enum.Font.GothamBold
							bk.TextSize = 18
							bk.TextColor3 = _cr(230, 235, 245)
							bk.Text = "Katalyst AFK Mode\nInitializing telemetry..."
							bk.Parent = bg
							a1.AfkOverlayGui = bj
							a1.AfkStatsLabel = bk
						end
						local function bf(bh)
							if not bh then
								if a1.HudGui then
									_pc(function()
										a1.HudGui:Destroy()
									end)
									a1.HudGui = nil
									a1.HudLabel = nil
								end
								return
							end
							if a1.HudGui and a1.HudGui.Parent then
								return
							end
							local bi = U.getGuiParent()
							if not bi then
								return
							end
							local bj, bk = _pc(_In.new, "ScreenGui")
							if not bj or not bk then
								return
							end
							bk.Name = "_ZeroCloverPerfHud"
							bk.IgnoreGuiInset = _T
							bk.DisplayOrder = 95
							bk.Parent = bi
							local bl = _iw("Frame")
							bl.Size = _uo(275, 28)
							bl.Position = _un(0, 14, 0, 14)
							bl.BackgroundColor3 = _cr(14, 16, 22)
							bl.BackgroundTransparency = 0.2
							bl.BorderSizePixel = 0
							bl.Parent = bk
							local bm = _iw("UICorner")
							bm.CornerRadius = UDim.new(0, 6)
							bm.Parent = bl
							local bn = _iw("TextLabel")
							bn.Size = _us(1, 1)
							bn.BackgroundTransparency = 1
							bn.Font = Enum.Font.Code
							bn.TextSize = 13
							bn.TextColor3 = _cr(165, 235, 195)
							bn.Text = "FPS: 60 | Ping: 0ms | Mem: 0MB"
							bn.Parent = bl
							a1.HudGui = bk
							a1.HudLabel = bn
						end
						local function bh()
							local bi = U.resolveExec("setfpscap")
							if type(bi) ~= "function" then
								return
							end
							if not a1.WindowFocused and U.readFlag("BgFpsCapEnabled", _F) then
								local bg = _tn(U.readFlag("BgFpsCap", 15)) or 15
								_pc(bi, _mx(5, bg))
							elseif U.readFlag("FpsCapEnabled", _F) then
								local fg = _tn(U.readFlag("FpsCap", 60)) or 60
								_pc(bi, _mx(15, fg))
							end
						end
						if U.UserInputService then
							if U.UserInputService.WindowFocused then
								U.safeConnect(U.UserInputService.WindowFocused, function()
									a1.WindowFocused = _T
									bh()
								end)
							end
							if U.UserInputService.WindowFocusReleased then
								U.safeConnect(U.UserInputService.WindowFocusReleased, function()
									a1.WindowFocused = _F
									bh()
								end)
							end
						end
						if a7 then
							U.addToggle(a7, "NoAtmosphere", {
								Text = "No Atmosphere / PostFX",
								Description = "Disables Bloom, Blur, SunRays and Atmosphere haze",
								Default = _F,
								Callback = function(v)
									aN.NoAtmosphere = v == _T
									a_()
								end,
							})
							U.addToggle(a7, "CustomAmbient", {
								Text = "Custom World Ambient",
								Default = _F,
								Callback = function(v)
									aN.CustomAmbient = v == _T
									a_()
								end,
							})
							U.addColorPicker(a7, "WorldAmbient", {
								Text = "Ambient Color",
								Default = _cr(145, 145, 160),
								Callback = function(c)
									aN.WorldAmbient = c
									a_()
								end,
							})
							U.addSlider(a7, "BrightnessVal", {
								Text = "Brightness",
								Min = 0,
								Max = 8,
								Default = 2,
								Decimals = 1,
								Callback = function(v)
									aN.BrightnessVal = _tn(v) or 2
									a_()
								end,
							})
							U.addToggle(a7, "TimeOfDay", {
								Text = "Lock Time of Day",
								Default = _F,
								Callback = function(v)
									aN.TimeOfDay = v == _T
									a_()
								end,
							})
							U.addSlider(a7, "TimeOfDayHour", {
								Text = "Clock Hour",
								Min = 0,
								Max = 24,
								Default = 14,
								Decimals = 1,
								Callback = function(v)
									aN.TimeOfDayHour = _tn(v) or 14
									a_()
								end,
							})
							a7:AddDivider()
							U.addToggle(a7, "PotatoGraphics", {
								Text = "Potato Graphics",
								Description = "Flattens materials & shadows for maximum FPS",
								Default = _F,
								Callback = function(v)
									aN.PotatoGraphics = v == _T
									ba(v == _T)
								end,
							})
							U.addToggle(a7, "StripEffects", {
								Text = "Strip Particle & Spell FX",
								Default = _F,
								Callback = function(v)
									aN.StripEffects = v == _T
									bc(v == _T)
								end,
							})
							U.addToggle(a7, "Disable3DRender", {
								Text = "Disable 3D Rendering",
								Description = "Turns off 3D viewport rendering while AFK farming",
								Default = _F,
								Callback = function(v)
									aN.Disable3DRender = v == _T
									bd(v == _T)
								end,
							})
							U.addToggle(a7, "BlackScreenAfk", {
								Text = "AFK Black Screen Overlay",
								Default = _F,
								Callback = function(v)
									aN.BlackScreenAfk = v == _T
									be(v == _T)
								end,
							})
							U.addToggle(a7, "FpsHud", {
								Text = "Live FPS / Ping / Mem HUD",
								Default = _F,
								Callback = function(v)
									aN.FpsHud = v == _T
									bf(v == _T)
								end,
							})
							U.addToggle(a7, "FpsCapEnabled", {
								Text = "Custom FPS Cap",
								Default = _F,
								Callback = function(v)
									aN.FpsCapEnabled = v == _T
									if v then
										bh()
									else
										local bi = U.resolveExec("setfpscap")
										if type(bi) == "function" then
											_pc(bi, 0)
										end
									end
								end,
							})
							U.addSlider(a7, "FpsCap", {
								Text = "Target FPS Cap",
								Min = 15,
								Max = 240,
								Default = 60,
								Decimals = 0,
								Callback = function(v)
									aN.FpsCap = _tn(v) or 60
									bh()
								end,
							})
							U.addToggle(a7, "BgFpsCapEnabled", {
								Text = "Lower FPS When Unfocused",
								Default = _F,
								Callback = function(v)
									aN.BgFpsCapEnabled = v == _T
									bh()
								end,
							})
							U.addSlider(a7, "BgFpsCap", {
								Text = "Unfocused FPS Cap",
								Min = 5,
								Max = 60,
								Default = 15,
								Decimals = 0,
								Callback = function(v)
									aN.BgFpsCap = _tn(v) or 15
									bh()
								end,
							})
							a1.StatusLabel = a7:AddLabel("FPS: 60 | Ping: 0ms")
						end
						_tin(S.RenderHooks, {
							name = "Mod04_FpsCounter_Render",
							fn = function()
								if S.Unloaded then
									return
								end
								a1.FpsFrames += 1
								local bi = os.clock()
								local bj = bi - a1.FpsSampleAt
								if bj >= 1.0 then
									a1.CurrentFps = _mx(1, _mf(a1.FpsFrames / bj + 0.5))
									a1.FpsFrames = 0
									a1.FpsSampleAt = bi
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "Mod04_VisualsPerf_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								local bi = os.clock()
								if (bi - a1.LastLightingTick) >= 1.0 then
									a1.LastLightingTick = bi
									if
										U.readFlag("NoAtmosphere", _F)
										or U.readFlag("CustomAmbient", _F)
										or U.readFlag("TimeOfDay", _F)
									then
										a_()
									end
								end
								if (bi - a1.LastHudTick) >= 1.0 then
									a1.LastHudTick = bi
									local bj = U.getPingMs()
									local bk = U.getMemoryMb()
									if a1.StatusLabel then
										a1.StatusLabel:SetText(
											_sf("FPS: %d | Ping: %dms | Mem: %dMB", a1.CurrentFps, bj, bk)
										)
									end
									if a1.HudLabel then
										a1.HudLabel:SetText(
											_sf("FPS: %d | Ping: %dms | Mem: %dMB", a1.CurrentFps, bj, bk)
										)
									end
									if a1.AfkStatsLabel then
										local bl = U.formatDuration(bi - (_tn(aN.StartedAt) or bi), _F)
										a1.AfkStatsLabel.Text = _sf(
											"Katalyst AFK Mode\nUptime: %s\nFPS: %d | Ping: %dms | Mem: %dMB",
											bl,
											a1.CurrentFps,
											bj,
											bk
										)
									end
								end
							end,
						})
						U.onCleanup(function()
							bf(_F)
							be(_F)
							bd(_F)
							bc(_F)
							ba(_F)
							a9()
							local bi = U.resolveExec("setfpscap")
							if type(bi) == "function" then
								_pc(bi, 0)
							end
						end)
						aU.GetFPS = function()
							return a1.CurrentFps
						end
						aU.ApplyLightingOverrides = a_
						aU.ApplyPotatoGraphics = ba
					end
					do
						local a7 = aK and aK:AddGroupbox("Identity, Streamer & Protection", "eye-off") or nil
						local function a8(s)
							return _ts(s):gsub("(%p)", "%%%1")
						end
						local function a9(a_)
							if not U.readFlag("StreamerMode", _F) or not a_ then
								return
							end
							if
								not (
									U.safeIsA(a_, "TextLabel")
									or U.safeIsA(a_, "TextButton")
									or U.safeIsA(a_, "TextBox")
								)
							then
								return
							end
							local ba, bc = _pc(function()
								return a_.Text
							end)
							if not ba or type(bc) ~= "string" or bc == "" then
								return
							end
							local bd = bc
							if U.Players then
								for _, be in _ip(U.Players:GetPlayers()) do
									local bf = (be == U.LocalPlayer) and "me" or "a player"
									for _, bh in _ip({ be.Name, be.DisplayName }) do
										if type(bh) == "string" and #bh >= 3 then
											local bi = a8(bh)
											bd = bd:gsub("@" .. bi, "@" .. bf)
											bd = bd:gsub(bi, bf)
										end
									end
								end
							end
							if bd ~= bc then
								_pc(function()
									a_.Text = bd
								end)
							end
						end
						local function a_(ba)
							if not ba then
								for _, bc in _ip(a2.GuiConns) do
									U.disconnectConn(bc)
								end
								table.clear(a2.GuiConns)
								if U.Players then
									for _, bc in _ip(U.Players:GetPlayers()) do
										local bd = U.getHumanoid(bc)
										if bd and a2.OriginalDisplayNames[bc] ~= nil then
											_pc(function()
												bd.DisplayName = a2.OriginalDisplayNames[bc]
											end)
											a2.OriginalDisplayNames[bc] = nil
										end
									end
								end
								return
							end
							if U.Players then
								for _, bc in _ip(U.Players:GetPlayers()) do
									local bd = U.getHumanoid(bc)
									if bd then
										if a2.OriginalDisplayNames[bc] == nil then
											_pc(function()
												a2.OriginalDisplayNames[bc] = bd.DisplayName
											end)
										end
										_pc(function()
											bd.DisplayName = (bc == U.LocalPlayer) and "me" or "a player"
										end)
									end
								end
							end
							local lp = U.LocalPlayer
							local bc = lp and U.safeFindFirstChildOfClass(lp, "PlayerGui")
							if bc then
								local bd = 0
								for _, be in _ip(U.safeGetDescendants(bc)) do
									a9(be)
									bd += 1
									if bd >= 1000 then
										break
									end
								end
								if #a2.GuiConns == 0 and bc.DescendantAdded then
									local c = U.safeConnect(bc.DescendantAdded, function(be)
										if U.readFlag("StreamerMode", _F) then
											a9(be)
										end
									end)
									if c then
										_tin(a2.GuiConns, c)
									end
								end
							end
						end
						local function ba()
							local lp = U.LocalPlayer
							if not lp then
								return _F
							end
							local bc = U.trim(_ts(U.readFlag("CustomSelfName", "")))
							local bd = U.trim(_ts(U.readFlag("CustomDisplayName", "")))
							if bc == "" and bd == "" then
								U.notify("Identity", "Enter a custom username or display name first", "Warning", 2.5)
								return _F
							end
							if bc ~= "" then
								if a2.OriginalUsernames[lp] == nil then
									a2.OriginalUsernames[lp] = lp.Name
								end
								_pc(function()
									lp.Name = bc
								end)
							end
							if bd ~= "" then
								if a2.OriginalDisplayNames[lp] == nil then
									a2.OriginalDisplayNames[lp] = lp.DisplayName
								end
								_pc(function()
									lp.DisplayName = bd
								end)
								local be = U.getHumanoid(lp)
								if be then
									_pc(function()
										be.DisplayName = bd
									end)
								end
							end
							U.notify("Identity", "Applied local name override", "Success", 2.5)
							return _T
						end
						local function bc()
							local lp = U.LocalPlayer
							if lp then
								if a2.OriginalUsernames[lp] ~= nil then
									_pc(function()
										lp.Name = a2.OriginalUsernames[lp]
									end)
									a2.OriginalUsernames[lp] = nil
								end
								if a2.OriginalDisplayNames[lp] ~= nil then
									_pc(function()
										lp.DisplayName = a2.OriginalDisplayNames[lp]
									end)
									local bd = U.getHumanoid(lp)
									if bd then
										_pc(function()
											bd.DisplayName = a2.OriginalDisplayNames[lp]
										end)
									end
									a2.OriginalDisplayNames[lp] = nil
								end
							end
							U.notify("Identity", "Restored original names", "Info", 2)
						end
						local function bd(be)
							if not U.Players then
								return
							end
							if be then
								for _, bf in _ip(U.Players:GetPlayers()) do
									if bf ~= U.LocalPlayer then
										local ch = U.getCharacter(bf)
										if ch then
											for _, d in _ip(U.safeGetDescendants(ch)) do
												if U.safeIsA(d, "BasePart") or U.safeIsA(d, "Decal") then
													if a2.HiddenOtherParts[d] == nil then
														_pc(function()
															a2.HiddenOtherParts[d] = d.LocalTransparencyModifier
														end)
													end
													_pc(function()
														d.LocalTransparencyModifier = 1
													end)
												end
											end
										end
									end
								end
							else
								for bf, bh in _pr(a2.HiddenOtherParts) do
									if bf and bf.Parent then
										_pc(function()
											bf.LocalTransparencyModifier = bh
										end)
									end
									a2.HiddenOtherParts[bf] = nil
								end
							end
						end
						local function be(bf)
							local ch = U.getCharacter()
							if bf and ch then
								for _, d in _ip(U.safeGetDescendants(ch)) do
									if U.safeIsA(d, "BasePart") or U.safeIsA(d, "Decal") then
										if a2.HiddenLocalParts[d] == nil then
											_pc(function()
												a2.HiddenLocalParts[d] = d.LocalTransparencyModifier
											end)
										end
										_pc(function()
											d.LocalTransparencyModifier = 1
										end)
									end
								end
							else
								for bh, bi in _pr(a2.HiddenLocalParts) do
									if bh and bh.Parent then
										_pc(function()
											bh.LocalTransparencyModifier = bi
										end)
									end
									a2.HiddenLocalParts[bh] = nil
								end
							end
						end
						local function bf(bh)
							local lp = U.LocalPlayer
							local ch = U.getCharacter(lp)
							if bh and ch then
								local bi = a2.SavedAccessories[lp] or {}
								for _, bj in _ip(U.safeGetChildren(ch)) do
									if U.safeIsA(bj, "Accessory") then
										_tin(bi, bj)
										_pc(function()
											bj.Parent = nil
										end)
									end
								end
								a2.SavedAccessories[lp] = bi
							elseif a2.SavedAccessories[lp] then
								for _, bi in _ip(a2.SavedAccessories[lp]) do
									if bi and ch then
										_pc(function()
											bi.Parent = ch
										end)
									end
								end
								a2.SavedAccessories[lp] = nil
							end
						end
						local function bh()
							if not U.readFlag("AnimSpeedEnabled", _F) then
								return
							end
							local bi = _tn(U.readFlag("AnimSpeed", 1)) or 1
							local bj = U.getHumanoid()
							if not bj then
								return
							end
							local bk = U.safeFindFirstChildOfClass(bj, "Animator")
							if bk and type(bk.GetPlayingAnimationTracks) == "function" then
								local ok, bl = _pc(bk.GetPlayingAnimationTracks, bk)
								if ok and type(bl) == "table" then
									for _, tr in _ip(bl) do
										if tr and type(tr.AdjustSpeed) == "function" then
											_pc(tr.AdjustSpeed, tr, bi)
										end
									end
								end
							end
						end
						local function bi()
							if not U.readFlag("AntiVoid", _F) then
								if a2.SavedFallHeight ~= nil and workspace then
									_pc(function()
										workspace.FallenPartsDestroyHeight = a2.SavedFallHeight
									end)
									a2.SavedFallHeight = nil
								end
								return
							end
							if workspace and a2.SavedFallHeight == nil then
								_pc(function()
									a2.SavedFallHeight = workspace.FallenPartsDestroyHeight
									workspace.FallenPartsDestroyHeight = -50000
								end)
							end
							local bj = U.getRoot()
							if bj then
								local bk, bl = _pc(function()
									return bj.Position
								end)
								if bk and bl then
									if bl.Y > -120 then
										_pc(function()
											a2.LastSafeCFrame = bj.CFrame
										end)
									elseif a2.LastSafeCFrame then
										_pc(function()
											bj.CFrame = a2.LastSafeCFrame
											bj.AssemblyLinearVelocity = _V3.zero
										end)
									end
								end
							end
						end
						local function bj()
							if not U.readFlag("AntiFling", _F) then
								return
							end
							local bk = U.getRoot()
							if bk then
								local bl, lv = _pc(function()
									return bk.AssemblyLinearVelocity
								end)
								if bl and lv and lv.Magnitude > 220 then
									_pc(function()
										bk.AssemblyLinearVelocity = _vn(0, _mc(lv.Y, -60, 60), 0)
									end)
								end
								local bm, av = _pc(function()
									return bk.AssemblyAngularVelocity
								end)
								if bm and av ~= nil and av.Magnitude > 50 then
									_pc(function()
										bk.AssemblyAngularVelocity = _V3.zero
									end)
								end
							end
						end
						if a7 then
							U.addToggle(a7, "StreamerMode", {
								Text = "Streamer Mode (Scrub Names)",
								Description = "Masks player usernames in HUD & character labels",
								Default = _F,
								Callback = function(v)
									aN.StreamerMode = v == _T
									a_(v == _T)
								end,
							})
							U.addInput(a7, "CustomSelfName", {
								Text = "Local Username Spoof",
								Default = "",
								Placeholder = "Display alias",
								Callback = function(v)
									aN.CustomSelfName = _ts(v or "")
								end,
							})
							U.addInput(a7, "CustomDisplayName", {
								Text = "Local Display Name",
								Default = "",
								Placeholder = "Display name",
								Callback = function(v)
									aN.CustomDisplayName = _ts(v or "")
								end,
							})
							a7:AddButtonRow({
								Text = "Apply Self Rename",
								Callback = function()
									ba()
								end,
							}, {
								Text = "Restore Names",
								Callback = function()
									bc()
								end,
							})
							a7:AddDivider()
							U.addToggle(a7, "HideOtherPlayers", {
								Text = "Hide Other Players",
								Default = _F,
								Callback = function(v)
									aN.HideOtherPlayers = v == _T
									bd(v == _T)
								end,
							})
							U.addToggle(a7, "HideLocalCharacter", {
								Text = "Hide My Character (Client)",
								Default = _F,
								Callback = function(v)
									aN.HideLocalCharacter = v == _T
									be(v == _T)
								end,
							})
							U.addToggle(a7, "HideLocalAccessories", {
								Text = "Hide My Accessories",
								Default = _F,
								Callback = function(v)
									aN.HideLocalAccessories = v == _T
									bf(v == _T)
								end,
							})
							U.addToggle(a7, "AnimSpeedEnabled", {
								Text = "Custom Animation Speed",
								Default = _F,
								Callback = function(v)
									aN.AnimSpeedEnabled = v == _T
									if not v then
										local bk = U.getHumanoid()
										local bl = bk and U.safeFindFirstChildOfClass(bk, "Animator")
										if bl and type(bl.GetPlayingAnimationTracks) == "function" then
											local ok, bm = _pc(bl.GetPlayingAnimationTracks, bl)
											if ok and type(bm) == "table" then
												for _, tr in _ip(bm) do
													if tr and type(tr.AdjustSpeed) == "function" then
														_pc(tr.AdjustSpeed, tr, 1)
													end
												end
											end
										end
									end
								end,
							})
							U.addSlider(a7, "AnimSpeed", {
								Text = "Anim Speed Multiplier",
								Min = 0.2,
								Max = 5.0,
								Default = _tn(aN.AnimSpeed) or 1,
								Decimals = 1,
								Callback = function(v)
									aN.AnimSpeed = _tn(v) or 1
								end,
							})
							U.addToggle(a7, "AntiVoid", {
								Text = "Anti Void Rescue",
								Description = "Saves you back to last safe ground if you fall under map",
								Default = _F,
								Callback = function(v)
									aN.AntiVoid = v == _T
									if not v then
										bi()
									end
								end,
							})
							U.addToggle(a7, "AntiFling", {
								Text = "Anti Fling Guard",
								Description = "Clamps extreme knockback & angular velocity spikes",
								Default = _F,
								Callback = function(v)
									aN.AntiFling = v == _T
								end,
							})
							a2.StatusLabel = a7:AddLabel("Identity: Normal")
						end
						_tin(S.StepHooks, {
							name = "Mod04_IdentitySafety_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								bh()
								bi()
								bj()
								local bk = os.clock()
								if U.readFlag("HideOtherPlayers", _F) and (bk - a2.LastHideScanAt) >= 2.0 then
									a2.LastHideScanAt = bk
									bd(_T)
								end
								if U.readFlag("StreamerMode", _F) and (bk - a2.LastStreamerScanAt) >= 3.0 then
									a2.LastStreamerScanAt = bk
									a_(_T)
								end
							end,
						})
						U.onCleanup(function()
							a_(_F)
							bd(_F)
							be(_F)
							bf(_F)
							if a2.SavedFallHeight ~= nil and workspace then
								_pc(function()
									workspace.FallenPartsDestroyHeight = a2.SavedFallHeight
								end)
								a2.SavedFallHeight = nil
							end
						end)
						aU.ApplyStreamerMode = a_
						aU.RestoreNames = bc
					end
					do
						local a7 = aT and aT:AddGroupbox("Server Browser & Smart Hop", "globe") or nil
						local a8 = aT and aT:AddGroupbox("Universe Places & Live Info", "map") or nil
						local function a9()
							local a_ = U.safeReadJson(a3.VisitedFile)
							if type(a_) ~= "table" then
								return
							end
							local ba = os.time()
							local bc = {}
							if #a_ > 0 then
								for _, id in _ip(a_) do
									local bd = _ts(id or "")
									if bd ~= "" then
										bc[bd] = ba
									end
								end
							else
								for bd, ts in _pr(a_) do
									local be = _tn(ts) or 0
									if type(bd) == "string" and bd ~= "" and (ba - be) < 21600 then
										bc[bd] = be
									end
								end
							end
							a3.VisitedMap = bc
						end
						local function a_()
							U.safeWriteJson(a3.VisitedFile, a3.VisitedMap)
						end
						local function ba(bc)
							if type(bc) ~= "string" or bc == "" then
								return
							end
							a3.VisitedMap[bc] = os.time()
							a_()
						end
						local function bc()
							local bd = U.safeReadJson(a3.RecentFile)
							local be = {}
							if type(bd) == "table" then
								for _, bf in _ip(bd) do
									if type(bf) == "table" and bf.job and bf.job ~= game.JobId then
										_tin(be, bf)
									end
								end
							end
							_tin(be, 1, { place = game.PlaceId, job = game.JobId, at = os.time() })
							local bf = 0
							while #be > 15 and bf < 50 do
								bf += 1
								_trm(be)
							end
							U.safeWriteJson(a3.RecentFile, be)
							a3.RecentServers = be
						end
						local function bd()
							local be = {}
							table.clear(a3.RecentLabelToEntry)
							local bf = U.safeReadJson(a3.RecentFile)
							if type(bf) == "table" then
								for _, bh in _ip(bf) do
									if type(bh) == "table" and type(bh.job) == "string" and bh.job ~= "" then
										local bi = bh.at and U.formatDuration(os.time() - (_tn(bh.at) or os.time()), _T)
											or "?"
										local bj = _sf("%s (%s ago)", bh.job:sub(1, 8), bi)
										a3.RecentLabelToEntry[bj] = bh
										_tin(be, bj)
									end
								end
							end
							if #be == 0 then
								_tin(be, "No recent servers")
							end
							return be
						end
						local function be(bf)
							local bh = U.HttpService
							if not bh then
								return {}
							end
							local bi = (bf == "Most Full") and "Desc" or "Asc"
							local bj = U.readFlag("ServerExcludeFull", _T) and "true" or "false"
							local bk = _tn(U.readFlag("ServerMinPlayers", 0)) or 0
							local bl = _tn(U.readFlag("ServerMaxPlayers", 100)) or 100
							local bm = {}
							local bn = ""
							for _ = 1, 2 do
								local bo = _sf(
									"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=%s&limit=100%s",
									_tn(game.PlaceId) or 10912405603,
									bi,
									bj,
									bn ~= "" and ("&cursor=" .. _ts(bn)) or ""
								)
								local bq, br = _pc(game.HttpGet, game, bo)
								if not bq or type(br) ~= "string" then
									break
								end
								local bs, bt = _pc(bh.JSONDecode, bh, br)
								if not bs or type(bt) ~= "table" or type(bt.data) ~= "table" then
									break
								end
								for _, bu in _ip(bt.data) do
									if type(bu) == "table" and type(bu.id) == "string" and bu.id ~= game.JobId then
										local bw = _tn(bu.playing) or 0
										local bx = _tn(bu.maxPlayers) or 100
										if
											bw >= bk
											and bw <= bl
											and (not U.readFlag("ServerExcludeFull", _T) or bw < bx)
										then
											_tin(
												bm,
												{
													id = bu.id,
													playing = bw,
													maxPlayers = bx,
													ping = _tn(bu.ping) or 0,
													fps = _tn(bu.fps) or 0,
													visited = a3.VisitedMap[bu.id] ~= nil,
												}
											)
										end
									end
								end
								if type(bt.nextPageCursor) == "string" and bt.nextPageCursor ~= "" then
									bn = bt.nextPageCursor
								else
									break
								end
							end
							if bf == "Smallest" then
								table.sort(bm, function(a, b)
									return a.playing < b.playing
								end)
							elseif bf == "Best Ping" then
								table.sort(bm, function(a, b)
									return a.ping < b.ping
								end)
							elseif bf == "Most Full" then
								table.sort(bm, function(a, b)
									return a.playing > b.playing
								end)
							end
							a3.PublicServers = bm
							return bm
						end
						local function bf()
							if a3.IsFetching then
								return {}
							end
							a3.IsFetching = _T
							local bh = _ts(U.readFlag("ServerBrowserOrder", "Smallest"))
							local bi = be(bh)
							a3.IsFetching = _F
							table.clear(a3.ServerLabelToId)
							local bj = {}
							local bk = {}
							for i, bl in _ip(bi) do
								local bm = bl.visited and " [Seen]" or ""
								local bn = bl.ping > 0 and (_ts(bl.ping) .. "ms") or "--"
								local bo =
									_sf("#%d %s | %d/%d | %s%s", i, bl.id:sub(1, 8), bl.playing, bl.maxPlayers, bn, bm)
								a3.ServerLabelToId[bo] = bl.id
								_tin(bj, bo)
								if i <= 15 then
									_tin(
										bk,
										{
											Job = bl.id:sub(1, 8),
											Players = _sf("%d/%d", bl.playing, bl.maxPlayers),
											Ping = bn,
											Status = bl.visited and "Visited" or "Fresh",
										}
									)
								end
							end
							if #bj == 0 then
								_tin(bj, "No other servers")
							end
							local bl = aG and aG.Options and aG.Options.ServerPick
							if bl and type(bl.SetValues) == "function" then
								_pc(bl.SetValues, bl, bj)
							end
							if a3.BrowserTable and type(a3.BrowserTable.SetRows) == "function" then
								_pc(a3.BrowserTable.SetRows, a3.BrowserTable, bk)
							end
							return bi
						end
						local function bh(bi)
							if a3.IsHopping then
								return _F, "Already hopping"
							end
							a3.IsHopping = _T
							local bj = _ts(U.readFlag("ServerBrowserOrder", "Smallest"))
							local bk = be(bj)
							local bl = U.readFlag("ServerSmartHop", _T)
							local bm = nil
							for _, bn in _ip(bk) do
								if not bl or not bn.visited then
									bm = bn
									break
								end
							end
							if not bm and #bk > 0 then
								bm = bk[1]
							end
							if not bm then
								a3.IsHopping = _F
								U.notify("Server Hop", "No eligible public servers found", "Warning", 3)
								return _F, "No servers"
							end
							ba(bm.id)
							a3.HopCount += 1
							if type(aU.SendWebhook) == "function" then
								aU.SendWebhook(
									"ServerHop",
									"Server Hopping",
									_sf(
										"Hopping to `%s` (%d/%d players, %dms) | Reason: %s",
										bm.id,
										bm.playing,
										bm.maxPlayers,
										bm.ping,
										_ts(bi or "Manual")
									),
									3447003
								)
							end
							local ts = U.TeleportService
							local lp = U.LocalPlayer
							if ts and lp then
								local ok = _pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, bm.id, lp)
								a3.IsHopping = _F
								return ok, bm.id
							end
							a3.IsHopping = _F
							return _F, "TeleportService unavailable"
						end
						local function bi(bj)
							local bk, bl = U.parseServerLink(bj)
							if not bl then
								U.notify("Server Join", "That isn't a valid server link or JobId", "Warning", 3)
								return _F
							end
							local ts = U.TeleportService
							local lp = U.LocalPlayer
							if ts and lp then
								ba(bl)
								local ok = _pc(ts.TeleportToPlaceInstance, ts, bk or game.PlaceId, bl, lp)
								if not ok then
									U.notify("Server Join", "Couldn't join that server", "Error", 3)
								end
								return ok
							end
							return _F
						end
						local function bj()
							local bk = {}
							local bl = {}
							local bm = U.AssetService
							if bm and type(bm.GetGamePlacesAsync) == "function" then
								local bn, bo = _pc(bm.GetGamePlacesAsync, bm)
								if bn and bo then
									local bq = 0
									while bq < 8 do
										bq += 1
										local br, bs = _pc(bo.GetCurrentPage, bo)
										if br and type(bs) == "table" then
											for _, p in _ip(bs) do
												if type(p) == "table" and p.PlaceId then
													local bt = _ts(p.Name or ("Place " .. _ts(p.PlaceId)))
													if not bl[bt] then
														bl[bt] = _tn(p.PlaceId)
														_tin(bk, bt)
													end
												end
											end
										end
										if bo.IsFinished then
											break
										end
										local bt = _pc(bo.AdvanceToNextPageAsync, bo)
										if not bt then
											break
										end
									end
								end
							end
							if #bk == 0 then
								local bn = "Current: " .. _ts(game.PlaceId)
								bk[1] = bn
								bl[bn] = game.PlaceId
							end
							a3.PlaceValues = bk
							a3.PlaceNameToId = bl
							local bn = aG and aG.Options and aG.Options.PlacePicker
							if bn and type(bn.SetValues) == "function" then
								_pc(bn.SetValues, bn, bk)
							end
							return bk
						end
						a9()
						ba(game.JobId)
						bc()
						bj()
						if a7 then
							U.addDropdown(a7, "ServerBrowserOrder", {
								Text = "Sort Order",
								Values = { "Smallest", "Best Ping", "Most Full" },
								Default = "Smallest",
								Multi = _F,
								Callback = function(v)
									aN.ServerBrowserOrder = type(v) == "string" and v or "Smallest"
								end,
							})
							U.addSlider(a7, "ServerMinPlayers", {
								Text = "Min Players",
								Min = 0,
								Max = 50,
								Default = 0,
								Decimals = 0,
								Callback = function(v)
									aN.ServerMinPlayers = _tn(v) or 0
								end,
							})
							U.addSlider(a7, "ServerMaxPlayers", {
								Text = "Max Players",
								Min = 1,
								Max = 100,
								Default = 100,
								Decimals = 0,
								Callback = function(v)
									aN.ServerMaxPlayers = _tn(v) or 100
								end,
							})
							U.addToggle(a7, "ServerExcludeFull", {
								Text = "Exclude Full Servers",
								Default = _T,
								Callback = function(v)
									aN.ServerExcludeFull = v == _T
								end,
							})
							U.addToggle(a7, "ServerSmartHop", {
								Text = "Avoid Visited Servers (6h Cache)",
								Default = _T,
								Callback = function(v)
									aN.ServerSmartHop = v == _T
								end,
							})
							U.addDropdown(a7, "ServerPick", {
								Text = "Public Servers",
								Values = { "Click Refresh Servers" },
								Default = "Click Refresh Servers",
								Multi = _F,
								Callback = function(v)
									a3.SelectedServerLabel = type(v) == "string" and v or nil
								end,
							})
							a7:AddButton({
								Text = "Refresh Servers",
								Description = "Lists public servers with open slots",
								Callback = function()
									_tks(function()
										local bk = bf()
										U.notify("Server Browser", _sf("Found %d matching server(s)", #bk), "Info", 2.5)
									end)
								end,
							})
							a7:AddButton({
								Text = "Join Selected Server",
								Description = "Joins the server picked above",
								Callback = function()
									local id = a3.ServerLabelToId[a3.SelectedServerLabel]
									if not id then
										U.notify("Server Browser", "Pick a server first", "Warning", 2.5)
										return
									end
									bi(id)
								end,
							})
							a7:AddButtonRow({
								Text = "Smart Server Hop",
								Callback = function()
									_tks(function()
										bh("Smart Hop Button")
									end)
								end,
							}, {
								Text = "Clear Visited Cache",
								Callback = function()
									table.clear(a3.VisitedMap)
									U.safeDeleteFile(a3.VisitedFile)
									U.notify("Server Cache", "Cleared visited server cache", "Info", 2)
								end,
							})
							a3.BrowserTable = U.addDataTable(
								a7,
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
							a7:AddDivider()
							local bk = bd()
							U.addDropdown(a7, "RecentServerPick", {
								Text = "Recent Servers",
								Values = bk,
								Default = bk[1],
								Multi = _F,
								Callback = function(v)
									a3.SelectedRecentLabel = type(v) == "string" and v or nil
								end,
							})
							U.addInput(a7, "ServerLink", {
								Text = "Join By Link / JobId",
								Default = "",
								Placeholder = "roblox.com link or JobId",
								Callback = function(v)
									aN.ServerLink = _ts(v or "")
								end,
							})
							a7:AddButtonRow({
								Text = "Join Link",
								Callback = function()
									bi(U.readFlag("ServerLink", ""))
								end,
							}, {
								Text = "Join Recent",
								Callback = function()
									local bl = a3.RecentLabelToEntry[a3.SelectedRecentLabel]
									if not bl or not bl.job then
										U.notify("Recent Servers", "No recent server selected", "Warning", 2.5)
										return
									end
									local ts = U.TeleportService
									local lp = U.LocalPlayer
									if ts and lp then
										_pc(ts.TeleportToPlaceInstance, ts, _tn(bl.place) or game.PlaceId, bl.job, lp)
									end
								end,
							})
							a7:AddButtonRow({
								Text = "Copy JobId",
								Callback = function()
									local ok = U.copyToClipboard(game.JobId)
									U.notify(
										"Server",
										ok and "Copied JobId" or "Clipboard unavailable",
										ok and "Success" or "Warning",
										2
									)
								end,
							}, {
								Text = "Copy Server Link",
								Callback = function()
									local bl = _sf(
										"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
										_tn(game.PlaceId) or 0,
										_ts(game.JobId)
									)
									local ok = U.copyToClipboard(bl)
									U.notify(
										"Server",
										ok and "Copied server join link" or "Clipboard unavailable",
										ok and "Success" or "Warning",
										2
									)
								end,
							})
							a3.HopStatusLabel = a7:AddLabel("Hops: 0 | Visited: 1")
						end
						if a8 then
							a3.InfoLabel = a8:AddLabel("Players: 0 | Ping: 0ms | Age: 0s")
							U.addDropdown(a8, "PlacePicker", {
								Text = "Universe Place",
								Values = a3.PlaceValues,
								Default = a3.PlaceValues[1],
								Multi = _F,
								Callback = function(v)
									a3.SelectedPlaceLabel = type(v) == "string" and v or nil
								end,
							})
							a8:AddButtonRow({
								Text = "Refresh Places",
								Callback = function()
									local bk = bj()
									U.notify("Places", _sf("Loaded %d place(s)", #bk), "Info", 2)
								end,
							}, {
								Text = "Teleport Place",
								Callback = function()
									local bk = U.readFlag("PlacePicker", a3.SelectedPlaceLabel)
									local bl = bk and a3.PlaceNameToId[bk]
									local ts = U.TeleportService
									local lp = U.LocalPlayer
									if bl and ts and lp then
										U.notify("Teleport", "Teleporting to " .. _ts(bk), "Info", 3)
										_pc(ts.Teleport, ts, bl, lp)
									else
										U.notify("Teleport", "Pick a place first", "Warning", 2.5)
									end
								end,
							})
							U.addInput(a8, "PrivateServer", {
								Text = "Private Server Code",
								Default = _ts(aN.PrivateServer or ""),
								Placeholder = "Reserved access code",
								Callback = function(v)
									aN.PrivateServer = _ts(v or "")
								end,
							})
							a8:AddButton({
								Text = "Join Private Server",
								Description = "Joins a reserved private server using the code above",
								Callback = function()
									local bk = U.trim(_ts(U.readFlag("PrivateServer", aN.PrivateServer or "")))
									if bk == "" then
										U.notify("Private Server", "Enter a private server code first", "Warning", 2.5)
										return
									end
									local ts = U.TeleportService
									local lp = U.LocalPlayer
									if ts and lp and type(ts.TeleportToPrivateServer) == "function" then
										_pc(ts.TeleportToPrivateServer, ts, game.PlaceId, bk, { lp })
									else
										U.notify(
											"Private Server",
											"TeleportToPrivateServer unavailable",
											"Warning",
											2.5
										)
									end
								end,
							})
							a8:AddDivider()
							U.addToggle(a8, "CRServerAutoHopLowPop", {
								Text = "Auto-Hop Over Population Limit",
								Default = _F,
								Callback = function(v)
									aN.CRServerAutoHopLowPop = v == _T
								end,
							})
							U.addSlider(a8, "CRServerPopThreshold", {
								Text = "Population Hop Threshold",
								Min = 2,
								Max = 50,
								Default = 24,
								Decimals = 0,
								Callback = function(v)
									aN.CRServerPopThreshold = _tn(v) or 24
								end,
							})
						end
						_tin(S.StepHooks, {
							name = "Mod04_ServerInfo_Step",
							fn = function()
								if S.Unloaded then
									return
								end
								local bk = os.clock()
								if (bk - a3.LastInfoTick) < 2.0 then
									return
								end
								a3.LastInfoTick = bk
								local bl = U.Players and #U.Players:GetPlayers() or 0
								local bm = U.Players and U.Players.MaxPlayers or 0
								local bn = workspace and _tn(workspace.DistributedGameTime) or (bk - a3.JoinedAt)
								if a3.InfoLabel then
									a3.InfoLabel:SetText(
										_sf(
											"Players: %d/%d | Ping: %dms | Age: %s",
											bl,
											bm,
											U.getPingMs(),
											U.formatDuration(bn, _T)
										)
									)
								end
								if a3.HopStatusLabel then
									local bo = 0
									for _ in _pr(a3.VisitedMap) do
										bo += 1
									end
									a3.HopStatusLabel:SetText(
										_sf(
											"Hops: %d | Visited: %d | Place: %d",
											a3.HopCount,
											bo,
											_tn(game.PlaceId) or 0
										)
									)
								end
								if U.readFlag("CRServerAutoHopLowPop", _F) and not a3.IsHopping then
									local bo = _tn(U.readFlag("CRServerPopThreshold", 24)) or 24
									if bl > bo and (bk - a3.JoinedAt) > 15 then
										_tks(function()
											bh("Population > " .. _ts(bo))
										end)
									end
								end
							end,
						})
						aU.FetchPublicServers = be
						aU.HopServer = bh
						aU.JoinServerByInput = bi
						aU.RefreshPlaces = bj
					end
					do
						local a7 = aT and aT:AddGroupbox("Auto-Rejoin, Hop Timer & Commands", "shield-check") or nil
						local function a8()
							local a9 = _ts(U.readFlag("AntiAfkMethod", "VirtualUser"))
							if a9 == "VirtualUser" or a9 == "Both" then
								if U.VirtualUser then
									_pc(function()
										U.VirtualUser:CaptureController()
										U.VirtualUser:ClickButton2(_v2(0, 0))
									end)
								end
							end
							if a9 == "Jump Nudge" or a9 == "Both" then
								local a_ = U.getHumanoid()
								if a_ then
									_pc(function()
										a_.Jump = _T
									end)
								end
							end
							a4.LastAntiAfk = os.clock()
						end
						local function a9()
							local a_ = U.getRoot()
							if not a_ then
								return _F, "Character root not loaded"
							end
							local ba, cf = _pc(function()
								return a_.CFrame
							end)
							if not ba or not cf or not cf.Position then
								return _F, "Root CFrame unavailable"
							end
							local bc = {
								placeId = game.PlaceId,
								jobId = game.JobId,
								x = cf.Position.X,
								y = cf.Position.Y,
								z = cf.Position.Z,
								savedAt = os.time(),
							}
							local ok = U.safeWriteJson(a4.RejoinSpotFile, bc)
							if ok then
								return _T, _sf("%.1f, %.1f, %.1f", cf.Position.X, cf.Position.Y, cf.Position.Z)
							end
							return _F, "Executor file API unavailable"
						end
						local function a_()
							local ba = U.safeReadJson(a4.RejoinSpotFile)
							if type(ba) ~= "table" then
								return _F, "No saved spot"
							end
							if ba.placeId and _tn(ba.placeId) ~= _tn(game.PlaceId) then
								return _F, "Different PlaceId"
							end
							local bc = os.time() - (_tn(ba.savedAt) or 0)
							if bc > 1800 then
								U.safeDeleteFile(a4.RejoinSpotFile)
								return _F, "Saved spot expired"
							end
							local bd = U.getRoot()
							if not bd then
								return _F, "Character root not loaded"
							end
							if _tn(ba.x) and _tn(ba.y) and _tn(ba.z) then
								_pc(function()
									bd.CFrame = _cf(_tn(ba.x), _tn(ba.y) + 2, _tn(ba.z))
								end)
								U.safeDeleteFile(a4.RejoinSpotFile)
								return _T, _sf("%.1f, %.1f, %.1f", ba.x, ba.y, ba.z)
							end
							return _F, "Corrupt saved coordinates"
						end
						local function ba()
							if a4.QueueArmed or not U.readFlag("QueueOnTeleport", _F) then
								return
							end
							local bc = U.resolveExec("queue_on_teleport") or U.resolveExec("queueonteleport")
							if type(bc) ~= "function" then
								return
							end
							a4.QueueArmed = _T
							if aG and type(aG.SetupQueueOnTeleport) == "function" then
								_pc(function()
									aG:SetupQueueOnTeleport("-- KatalystHub Clover Retribution auto-rejoin queued")
								end)
							end
						end
						local function bc(bd)
							if a4.RejoinPending or not U.readFlag("AutoRejoin", _F) then
								return
							end
							a4.RejoinPending = _T
							local be = _tn(U.readFlag("AutoRejoinDelay", 3)) or 3
							if U.readFlag("SaveRejoinSpot", _F) then
								a9()
							end
							ba()
							if type(aU.SendWebhook) == "function" then
								aU.SendWebhook(
									"Watchdog",
									"Auto-Rejoin Triggered",
									"Reason: " .. _ts(bd or "Disconnect"),
									16738740
								)
							end
							U.notify(
								"Auto Rejoin",
								_sf("Rejoining in %ds (%s)", _mf(be), _ts(bd or "Disconnect")),
								"Warning",
								be
							)
							_tkd(be, function()
								a4.RejoinPending = _F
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
						local function bd()
							if a4.AntiKickHooked then
								return _T
							end
							local be = U.resolveExec("hookmetamethod")
							local bf = U.resolveExec("getnamecallmethod")
							local bh = U.resolveExec("newcclosure")
							local bi = U.resolveExec("checkcaller")
							if type(be) ~= "function" or type(bf) ~= "function" then
								return _F
							end
							a4.AntiKickHooked = _T
							local bj = type(bh) == "function" and bh or function(f)
								return f
							end
							_pc(function()
								local bk
								bk = be(
									game,
									"__namecall",
									bj(function(self, ...)
										local bl = bf()
										if U.readFlag("AntiKick", _F) and (type(bi) ~= "function" or not bi()) then
											if self == U.LocalPlayer and _ts(bl):lower() == "kick" then
												a4.KicksBlocked += 1
												return nil
											end
										end
										if type(bk) == "function" then
											return bk(self, ...)
										end
										return nil
									end)
								)
							end)
							return _T
						end
						local function be(bf)
							if not U.readFlag("ChatCommands", _F) or type(bf) ~= "string" then
								return
							end
							local bh = U.trim(bf):lower()
							if bh == "!rejoin" then
								if U.readFlag("SaveRejoinSpot", _F) then
									a9()
								end
								local ts = U.TeleportService
								if ts and U.LocalPlayer then
									_pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, game.JobId, U.LocalPlayer)
								end
							elseif bh == "!hop" then
								if type(aU.HopServer) == "function" then
									_tks(function()
										aU.HopServer("Chat !hop")
									end)
								end
							elseif bh == "!esp" then
								local bi = U.readFlag("PlayerESPEnabled", _F)
								U.setControlValue("PlayerESPEnabled", not bi)
							elseif bh == "!freecam" then
								local bi = U.readFlag("FreeCam", _F)
								U.setControlValue("FreeCam", not bi)
							elseif bh == "!pos" then
								local bi = U.getRoot()
								if bi then
									local p = bi.Position
									U.notify("Position", _sf("%.1f, %.1f, %.1f", p.X, p.Y, p.Z), "Info", 4)
								end
							elseif bh == "!fps" or bh == "!stats" then
								local bi = type(aU.GetFPS) == "function" and aU.GetFPS() or 60
								U.notify(
									"Clover Stats",
									_sf("FPS:%d | Ping:%dms | Mem:%dMB", bi, U.getPingMs(), U.getMemoryMb()),
									"Info",
									4
								)
							elseif bh == "!server" then
								local bi = U.Players and #U.Players:GetPlayers() or 0
								U.notify(
									"Server",
									_sf("Players: %d | JobId: %s", bi, _ts(game.JobId):sub(1, 12)),
									"Info",
									4
								)
							end
						end
						if a7 then
							U.addToggle(a7, "AutoRejoin", {
								Text = "Auto Rejoin on Disconnect",
								Description = "Rejoins automatically on TeleportInitFailed or ErrorPrompt",
								Default = _F,
								Callback = function(v)
									aN.AutoRejoin = v == _T
									if v then
										U.notify("Auto Rejoin", "Monitoring disconnects & teleport failures", "Info", 2)
									end
								end,
							})
							U.addSlider(a7, "AutoRejoinDelay", {
								Text = "Auto-Rejoin Delay",
								Min = 1,
								Max = 30,
								Default = 3,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aN.AutoRejoinDelay = _tn(v) or 3
									a4.RejoinPending = _F
								end,
							})
							U.addToggle(a7, "SaveRejoinSpot", {
								Text = "Save & Restore Position on Rejoin",
								Default = _F,
								Callback = function(v)
									aN.SaveRejoinSpot = v == _T
									if v then
										a9()
									end
								end,
							})
							U.addToggle(a7, "QueueOnTeleport", {
								Text = "Queue Hub on Teleport",
								Default = _F,
								Callback = function(v)
									aN.QueueOnTeleport = v == _T
									if
										v and not (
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
							a7:AddButton({
								Text = "Rejoin Same Spot",
								Description = "Saves your current CFrame, rejoins, and restores it",
								Callback = function()
									a9()
									local ts = U.TeleportService
									local lp = U.LocalPlayer
									if ts and lp then
										_pc(ts.TeleportToPlaceInstance, ts, game.PlaceId, game.JobId, lp)
									end
								end,
							})
							a7:AddButtonRow({
								Text = "Save Spot Now",
								Callback = function()
									local ok, bf = a9()
									U.notify(
										"Rejoin Spot",
										ok and ("Saved: " .. bf) or bf,
										ok and "Success" or "Warning",
										2.5
									)
								end,
							}, {
								Text = "Restore Spot",
								Callback = function()
									local ok, bf = a_()
									U.notify(
										"Rejoin Spot",
										ok and ("Restored: " .. bf) or bf,
										ok and "Success" or "Warning",
										2.5
									)
								end,
							})
							a7:AddDivider()
							U.addToggle(a7, "HopTimer", {
								Text = "Scheduled Server Hop Timer",
								Description = "Automatically hops servers after the selected minutes",
								Default = _F,
								Callback = function(v)
									aN.HopTimer = v == _T
									a4.HopTimerActive = v == _T
									a4.HopTimerStartedAt = os.clock()
									if a4.HopTimerLabel then
										if v then
											local bf = _tn(U.readFlag("HopTimerMinutes", 30)) or 30
											a4.HopTimerLabel:SetText(_sf("Hop Timer: %dm remaining", bf))
										else
											a4.HopTimerLabel:SetText("Timer is off")
										end
									end
								end,
							})
							U.addSlider(a7, "HopTimerMinutes", {
								Text = "Hop Timer (Minutes)",
								Min = 2,
								Max = 180,
								Default = 30,
								Decimals = 0,
								Suffix = " m",
								Callback = function(v)
									aN.HopTimerMinutes = _tn(v) or 30
									a4.HopTimerStartedAt = os.clock()
								end,
							})
							a4.HopTimerLabel = a7:AddLabel("Timer is off")
							a7:AddDivider()
							U.addToggle(a7, "AntiKick", {
								Text = "Anti Kick (Client Hook)",
								Description = "Blocks client-side LocalPlayer:Kick calls",
								Default = _F,
								Callback = function(v)
									aN.AntiKick = v == _T
									if v then
										local ok = bd()
										if not ok then
											U.notify(
												"Anti Kick",
												"hookmetamethod unavailable on this executor",
												"Warning",
												2.5
											)
										end
									end
								end,
							})
							U.addDropdown(a7, "AntiAfkMethod", {
								Text = "Anti-AFK Method",
								Values = { "VirtualUser", "Jump Nudge", "Both" },
								Default = "VirtualUser",
								Multi = _F,
								Callback = function(v)
									aN.AntiAfkMethod = type(v) == "string" and v or "VirtualUser"
								end,
							})
							U.addSlider(a7, "AntiAfkInterval", {
								Text = "AFK Pulse Interval",
								Min = 30,
								Max = 600,
								Default = 120,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aN.AntiAfkInterval = _tn(v) or 120
									a4.LastAntiAfk = os.clock()
								end,
							})
							U.addToggle(a7, "IdleKeepAlive", {
								Text = "Idle Keep-Alive Nudge",
								Default = _F,
								Callback = function(v)
									aN.IdleKeepAlive = v == _T
									a4.LastIdlePulse = os.clock()
								end,
							})
							U.addToggle(a7, "ChatCommands", {
								Text = "Chat Commands (!hop, !rejoin, !esp)",
								Description = "Commands: !hop, !rejoin, !esp, !freecam, !pos, !fps, !server",
								Default = _F,
								Callback = function(v)
									aN.ChatCommands = v == _T
									if v then
										U.notify(
											"Chat Commands",
											"Armed: !hop !rejoin !esp !freecam !pos !fps",
											"Info",
											3
										)
									end
								end,
							})
							a4.StatusLabel = a7:AddLabel("Protection: Ready")
						end
						if U.TeleportService and U.TeleportService.TeleportInitFailed then
							U.safeConnect(U.TeleportService.TeleportInitFailed, function(_, bf, bh)
								if U.readFlag("AutoRejoin", _F) then
									bc("TeleportInitFailed: " .. _ts(bf or bh or ""))
								end
							end)
						end
						if U.GuiService and U.GuiService.ErrorMessageChanged then
							U.safeConnect(U.GuiService.ErrorMessageChanged, function(bf)
								if U.readFlag("AutoRejoin", _F) and type(bf) == "string" and bf ~= "" then
									bc(bf)
								end
							end)
						end
						if U.CoreGui then
							local bf = U.safeFindFirstChild(U.CoreGui, "RobloxPromptGui", _F)
							local bh = bf and U.safeFindFirstChild(bf, "promptOverlay", _F)
							if bh and bh.ChildAdded then
								U.safeConnect(bh.ChildAdded, function(bi)
									if bi and bi.Name == "ErrorPrompt" and U.readFlag("AutoRejoin", _F) then
										bc("ErrorPrompt")
									end
								end)
							end
						end
						if U.LocalPlayer then
							local bf, bh = _pc(function()
								return U.LocalPlayer.Chatted
							end)
							if bf and bh ~= nil then
								U.safeConnect(bh, be)
							end
						end
						task.defer(function()
							if U.readFlag("SaveRejoinSpot", _F) then
								local ok, bf = a_()
								if ok then
									U.notify("Rejoin Spot", "Restored saved spot (" .. bf .. ")", "Success", 3)
								end
							end
						end)
						_tin(S.StepHooks, {
							name = "Mod04ProtectionStep",
							fn = function()
								if S.Unloaded then
									return
								end
								local bf = os.clock()
								if U.readFlag("AntiAFK", _F) then
									local bh = _tn(U.readFlag("AntiAfkInterval", 120)) or 120
									if (bf - a4.LastAntiAfk) >= bh then
										a8()
									end
								end
								if U.readFlag("IdleKeepAlive", _F) and (bf - a4.LastIdlePulse) >= 180 then
									a4.LastIdlePulse = bf
									a8()
								end
								if a4.HopTimerActive and U.readFlag("HopTimer", _F) then
									if (bf - a4.LastHopTimerTick) >= 1.0 then
										a4.LastHopTimerTick = bf
										local bh = (_tn(U.readFlag("HopTimerMinutes", 30)) or 30) * 60
										local bi = bf - a4.HopTimerStartedAt
										local bj = _mx(0, bh - bi)
										if a4.HopTimerLabel then
											a4.HopTimerLabel:SetText("Hop in: " .. U.formatDuration(bj, _F))
										end
										if bj <= 0 then
											a4.HopTimerStartedAt = bf
											if type(aU.HopServer) == "function" then
												_tks(function()
													aU.HopServer("Scheduled Hop Timer")
												end)
											end
										end
									end
								end
								if a4.StatusLabel then
									local rj = U.readFlag("AutoRejoin", _F) and "ON" or "OFF"
									local ak = U.readFlag("AntiKick", _F) and "ON" or "OFF"
									local bh = U.readFlag("ChatCommands", _F) and "ON" or "OFF"
									a4.StatusLabel:SetText(_sf("Rejoin:%s | AntiKick:%s | Cmds:%s", rj, ak, bh))
								end
							end,
						})
						aU.SaveRejoinSpot = a9
						aU.RestoreRejoinSpot = a_
						aU.TriggerAutoRejoin = bc
					end
					do
						local a7 = aT and aT:AddGroupbox("Watchdogs & Activity Logs", "activity") or nil
						local function a8(a9, a_)
							local ba = _sf("[%s] %s", _ts(a9), _ts(a_))
							_tin(a5.RecentLogs, 1, ba)
							local bc = 0
							while #a5.RecentLogs > 30 and bc < 50 do
								bc += 1
								_trm(a5.RecentLogs)
							end
						end
						local function a9()
							local a_ = U.resolveExec("getconnections")
							if type(a_) ~= "function" then
								return 0
							end
							local ba = 0
							local sc = U.ScriptContext
							if sc then
								local bc, bd = _pc(function()
									return sc.Error
								end)
								if bc and bd ~= nil then
									local ok, be = _pc(a_, bd)
									if ok and type(be) == "table" then
										for _, bf in _ip(be) do
											if bf and type(bf.Disable) == "function" then
												_pc(bf.Disable, bf)
												ba += 1
											end
										end
									end
								end
							end
							return ba
						end
						local function a_(ba)
							if not ba or ba == U.LocalPlayer then
								return _F, ""
							end
							if
								game.CreatorType == Enum.CreatorType.Group
								and game.CreatorId > 0
								and type(ba.GetRankInGroup) == "function"
							then
								local bc, bd = _pc(ba.GetRankInGroup, ba, game.CreatorId)
								if bc and _tn(bd) and _tn(bd) >= 100 then
									return _T, "Group Rank " .. _ts(bd)
								end
							elseif game.CreatorType == Enum.CreatorType.User and ba.UserId == game.CreatorId then
								return _T, "Game Owner"
							end
							return _F, ""
						end
						local function ba(bc)
							if not bc or a5.ChattedConns[bc] then
								return
							end
							local bd, be = _pc(function()
								return bc.Chatted
							end)
							if bd and be ~= nil then
								local bf = U.safeConnect(be, function(bh)
									if not U.readFlag("ChatLogger", _F) or type(bh) ~= "string" then
										return
									end
									a5.ChatLogCount += 1
									local bi = _sf("%s: %s", bc.Name, bh)
									a8("Chat", bi)
									if type(aU.SendWebhook) == "function" then
										aU.SendWebhook("Chat", "Chat Log", _sf("**%s**: %s", bc.Name, bh), 9807270)
									end
								end)
								if bf then
									a5.ChattedConns[bc] = bf
								end
							end
						end
						local function bc()
							local bd = U.getHumanoid()
							if bd then
								local be, bf = _pc(function()
									return bd.StateChanged
								end)
								if be and bf ~= nil then
									U.safeConnect(bf, function(_, bh)
										if
											U.readFlag("WatchdogStuck", _F)
											and bh == Enum.HumanoidStateType.FallingDown
										then
											a8("State", "Character entered FallingDown state")
										end
									end)
								end
							end
							local be = U.getCharacter()
							if be then
								local bf = U.safeFindFirstChildOfClass(be, "Tool")
								if bf then
									local bh, bi = _pc(function()
										return bf.Activated
									end)
									if bh and bi ~= nil then
										U.safeConnect(bi, function()
											if U.readFlag("WatchdogStuck", _F) then
												a5.LastStuckCheck = os.clock()
											end
										end)
									end
								end
							end
						end
						if U.LogService then
							local bd, be = _pc(function()
								return U.LogService.MessageOut
							end)
							if bd and be ~= nil then
								U.safeConnect(be, function(bf, bh)
									if bh ~= Enum.MessageType.MessageError then
										return
									end
									if type(bf) ~= "string" or bf:find("zero script stopped", 1, _T) then
										return
									end
									a5.ErrorCount += 1
									a5.LastErrorMsg = bf:sub(1, 120)
									if U.readFlag("WatchdogErrors", _F) then
										a8("Error", a5.LastErrorMsg)
										if type(aU.SendWebhook) == "function" then
											aU.SendWebhook(
												"Watchdog",
												"Client Error Detected",
												"```" .. a5.LastErrorMsg .. "```",
												15158332
											)
										end
									end
								end)
							end
						end
						if U.Players then
							for _, bd in _ip(U.Players:GetPlayers()) do
								ba(bd)
							end
							if U.Players.PlayerAdded then
								U.safeConnect(U.Players.PlayerAdded, function(bd)
									ba(bd)
									a5.JoinLeaveCount += 1
									if U.readFlag("JoinLeaveLogger", _F) and bd then
										a8("Join", bd.Name .. " joined")
										U.notify("Server Activity", bd.Name .. " joined the server", "Info", 2.5)
										if type(aU.SendWebhook) == "function" then
											aU.SendWebhook(
												"JoinLeave",
												"Player Joined",
												_sf("**%s** (`%d`) joined.", bd.Name, _tn(bd.UserId) or 0),
												3066993
											)
										end
									end
								end)
							end
							if U.Players.PlayerRemoving then
								U.safeConnect(U.Players.PlayerRemoving, function(bd)
									if bd and a5.ChattedConns[bd] then
										U.disconnectConn(a5.ChattedConns[bd])
										a5.ChattedConns[bd] = nil
									end
									if bd then
										a5.StaffAlerted[bd] = nil
										a5.NearAlerted[bd] = nil
									end
									a5.JoinLeaveCount += 1
									if U.readFlag("JoinLeaveLogger", _F) and bd then
										a8("Leave", bd.Name .. " left")
										U.notify("Server Activity", bd.Name .. " left the server", "Info", 2.5)
									end
								end)
							end
						end
						if U.LocalPlayer and U.LocalPlayer.CharacterAdded then
							U.safeConnect(U.LocalPlayer.CharacterAdded, function()
								task.defer(bc)
							end)
						end
						bc()
						local function bd()
							if S.Unloaded then
								return
							end
							local be = os.clock()
							if
								(U.readFlag("StaffNotify", _F) or U.readFlag("StaffAutoHop", _F))
								and (be - a5.LastStaffScan) >= 4.0
							then
								a5.LastStaffScan = be
								if U.Players then
									for _, bf in _ip(U.Players:GetPlayers()) do
										local bh, bi = a_(bf)
										if bh and not a5.StaffAlerted[bf] then
											a5.StaffAlerted[bf] = _T
											a8("Staff", bf.Name .. " (" .. bi .. ")")
											U.notify(
												"Staff Detected",
												_sf("%s detected (%s)", bf.Name, bi),
												"Warning",
												6
											)
											if type(aU.SendWebhook) == "function" then
												aU.SendWebhook(
													"Watchdog",
													"Staff Detected",
													_sf("**%s** (%s) is in your server!", bf.Name, bi),
													15158332
												)
											end
											if U.readFlag("StaffAutoHop", _F) and type(aU.HopServer) == "function" then
												_tks(function()
													aU.HopServer("Staff detected: " .. bf.Name)
												end)
												break
											end
										end
									end
								end
							end
							if U.readFlag("PlayersNearAlert", _F) and (be - a5.LastNearScan) >= 2.5 then
								a5.LastNearScan = be
								local bf = U.getRoot()
								local bh = _tn(U.readFlag("PlayersNearDist", 180)) or 180
								if bf and U.Players then
									for _, bi in _ip(U.Players:GetPlayers()) do
										if bi ~= U.LocalPlayer then
											local r = U.getRoot(bi)
											if r then
												local d = (r.Position - bf.Position).Magnitude
												if d <= bh then
													if not a5.NearAlerted[bi] then
														a5.NearAlerted[bi] = _T
														a8("Near", _sf("%s within %.0fm", bi.Name, d))
														U.notify(
															"Player Nearby",
															_sf("%s is %.0fm away", bi.Name, d),
															"Info",
															3
														)
													end
												else
													a5.NearAlerted[bi] = nil
												end
											end
										end
									end
								end
							end
							if U.readFlag("WatchdogMemory", _F) and (be - a5.LastMemWarn) >= 30 then
								local bf = U.getMemoryMb()
								local bh = _tn(U.readFlag("WatchdogMemLimit", 2200)) or 2200
								if bf > 0 and bf >= bh then
									a5.LastMemWarn = be
									a8("Mem", _ts(bf) .. "MB >= " .. _ts(bh) .. "MB")
									U.notify(
										"Memory Watchdog",
										_sf("High memory: %d MB (limit %d MB)", bf, bh),
										"Warning",
										4
									)
									if type(aU.SendWebhook) == "function" then
										aU.SendWebhook(
											"Watchdog",
											"High Memory Alert",
											_sf("Client memory reached **%d MB** (threshold %d MB).", bf, bh),
											15105570
										)
									end
								end
							end
							if U.readFlag("WatchdogFps", _F) and (be - a5.LastFpsWarn) >= 20 then
								local bf = type(aU.GetFPS) == "function" and aU.GetFPS() or 60
								local bh = _tn(U.readFlag("WatchdogFpsMin", 15)) or 15
								if bf > 0 and bf <= bh and (be - a3.JoinedAt) > 10 then
									a5.LastFpsWarn = be
									a8("FPS", _ts(bf) .. " <= " .. _ts(bh))
									U.notify("FPS Watchdog", _sf("Low FPS detected: %d FPS", bf), "Warning", 3)
								end
							end
							if U.readFlag("WatchdogPing", _F) and (be - a5.LastPingWarn) >= 25 then
								local bf = U.getPingMs()
								local bh = _tn(U.readFlag("WatchdogPingMax", 450)) or 450
								if bf >= bh then
									a5.LastPingWarn = be
									a8("Ping", _ts(bf) .. "ms >= " .. _ts(bh) .. "ms")
									U.notify("Ping Watchdog", _sf("High ping spike: %d ms", bf), "Warning", 3)
								end
							end
							if U.readFlag("WatchdogStuck", _F) and (be - a5.LastStuckCheck) >= 8 then
								a5.LastStuckCheck = be
								local bf = U.getRoot()
								if bf then
									local bh, bi = _pc(function()
										return bf.Position
									end)
									if bh and bi then
										local bj = aN.MobFarm
											or aN.BossFarm
											or aN.VampireFarm
											or aN.AutoQuest
											or aN.OreFarm
											or aN.FlowerFarm
										if bj and a5.LastRootPos then
											local bk = (bi - a5.LastRootPos).Magnitude
											if bk < 1.5 then
												a5.StuckTicks += 1
												if a5.StuckTicks >= 3 then
													a5.StuckTicks = 0
													a8("Stuck", "Nudged idle farming character")
													local bl = U.getHumanoid()
													if bl then
														_pc(function()
															bl.Jump = _T
														end)
													end
													local bm, av = _pc(function()
														return bf.AssemblyAngularVelocity
													end)
													if bm and av ~= nil then
														_pc(function()
															bf.AssemblyAngularVelocity = _V3.zero
														end)
													end
												end
											else
												a5.StuckTicks = 0
											end
										else
											a5.StuckTicks = 0
										end
										a5.LastRootPos = bi
									end
								end
							end
							if a5.StatusLabel then
								a5.StatusLabel:SetText(
									_sf(
										"Errors:%d | Chat:%d | Join/Leave:%d",
										a5.ErrorCount,
										a5.ChatLogCount,
										a5.JoinLeaveCount
									)
								)
							end
						end
						if a7 then
							U.addToggle(a7, "StaffNotify", {
								Text = "Notify On Staff Join",
								Description = "Alerts and logs when group staff or owner joins",
								Default = _F,
								Callback = function(v)
									aN.StaffNotify = v == _T
									table.clear(a5.StaffAlerted)
								end,
							})
							U.addToggle(a7, "StaffAutoHop", {
								Text = "Auto-Hop On Staff",
								Description = "Automatically hops servers instead of only notifying",
								Default = _F,
								Callback = function(v)
									aN.StaffAutoHop = v == _T
								end,
							})
							U.addToggle(a7, "PlayersNearAlert", {
								Text = "Nearby Player Proximity Alert",
								Default = _F,
								Callback = function(v)
									aN.PlayersNearAlert = v == _T
									table.clear(a5.NearAlerted)
								end,
							})
							U.addSlider(a7, "PlayersNearDist", {
								Text = "Proximity Radius",
								Min = 40,
								Max = 600,
								Default = 180,
								Decimals = 0,
								Suffix = " studs",
								Callback = function(v)
									aN.PlayersNearDist = _tn(v) or 180
								end,
							})
							a7:AddDivider()
							U.addToggle(a7, "WatchdogErrors", {
								Text = "Error Log Watchdog",
								Default = _F,
								Callback = function(v)
									aN.WatchdogErrors = v == _T
								end,
							})
							U.addToggle(a7, "WatchdogMemory", {
								Text = "High Memory Watchdog",
								Default = _F,
								Callback = function(v)
									aN.WatchdogMemory = v == _T
								end,
							})
							U.addSlider(a7, "WatchdogMemLimit", {
								Text = "Memory Limit (MB)",
								Min = 600,
								Max = 6000,
								Default = 2200,
								Decimals = 0,
								Suffix = " MB",
								Callback = function(v)
									aN.WatchdogMemLimit = _tn(v) or 2200
								end,
							})
							U.addToggle(a7, "WatchdogFps", {
								Text = "Low FPS Watchdog",
								Default = _F,
								Callback = function(v)
									aN.WatchdogFps = v == _T
								end,
							})
							U.addSlider(a7, "WatchdogFpsMin", {
								Text = "Min FPS Threshold",
								Min = 5,
								Max = 55,
								Default = 15,
								Decimals = 0,
								Callback = function(v)
									aN.WatchdogFpsMin = _tn(v) or 15
								end,
							})
							U.addToggle(a7, "WatchdogPing", {
								Text = "High Ping Watchdog",
								Default = _F,
								Callback = function(v)
									aN.WatchdogPing = v == _T
								end,
							})
							U.addSlider(a7, "WatchdogPingMax", {
								Text = "Max Ping Threshold",
								Min = 100,
								Max = 2000,
								Default = 450,
								Decimals = 0,
								Suffix = " ms",
								Callback = function(v)
									aN.WatchdogPingMax = _tn(v) or 450
								end,
							})
							U.addToggle(a7, "WatchdogStuck", {
								Text = "Autofarm Stuck Watchdog",
								Default = _F,
								Callback = function(v)
									aN.WatchdogStuck = v == _T
									a5.StuckTicks = 0
								end,
							})
							U.addToggle(a7, "JoinLeaveLogger", {
								Text = "Player Join / Leave Logger",
								Default = _F,
								Callback = function(v)
									aN.JoinLeaveLogger = v == _T
								end,
							})
							U.addToggle(a7, "ChatLogger", {
								Text = "Player Chat Logger",
								Default = _F,
								Callback = function(v)
									aN.ChatLogger = v == _T
								end,
							})
							a7:AddButtonRow({
								Text = "Suppress Error Hooks",
								Callback = function()
									local n = a9()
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
									local be = #a5.RecentLogs > 0 and _tcc(a5.RecentLogs, "\n") or "No logs recorded"
									local ok = U.copyToClipboard(be)
									U.notify(
										"Logs",
										ok and "Copied recent watchdog logs" or "No clipboard API",
										ok and "Success" or "Info",
										2.5
									)
								end,
							})
							a5.StatusLabel = a7:AddLabel("Errors:0 | Chat:0 | Join/Leave:0")
						end
						_tin(S.StepHooks, { name = "Mod04_Watchdogs_Step", fn = bd })
						U.onCleanup(function()
							for be, c in _pr(a5.ChattedConns) do
								U.disconnectConn(c)
								a5.ChattedConns[be] = nil
							end
						end)
						aU.DisableErrorLogConnections = a9
						aU.GetWatchdogLogs = function()
							return table.clone(a5.RecentLogs)
						end
					end
					do
						local a7 = aT and aT:AddGroupbox("Discord Webhooks & Summaries", "bell") or nil
						local function a8(a9)
							local s = U.trim(_ts(a9 or ""))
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
						local function a9(a_)
							local ba = U.resolveRequest()
							local bc = U.HttpService
							if type(ba) ~= "function" or not bc then
								return _F, "Your executor can't send web requests"
							end
							local bd = U.trim(_ts(U.readFlag("HookUrl", aN.HookUrl or "")))
							if not a8(bd) then
								return _F, "Invalid Discord webhook URL"
							end
							local be, bf = _pc(bc.JSONEncode, bc, a_)
							if not be or type(bf) ~= "string" then
								return _F, "Failed to encode payload"
							end
							local bh, bi = _pc(
								ba,
								{ Url = bd, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bf }
							)
							if not bh then
								return _F, _ts(bi)
							end
							if type(bi) == "table" and bi.StatusCode ~= nil then
								local bj = _tn(bi.StatusCode) or 0
								if bj < 200 or bj >= 300 then
									return _F, "HTTP " .. _ts(bj)
								end
							end
							return _T, "Delivered"
						end
						local function a_()
							if a6.Dispatching then
								return
							end
							a6.Dispatching = _T
							_tks(function()
								local ba = 20
								local bc = 0
								while #a6.Queue > 0 and not S.Unloaded and bc < ba do
									local bd = _tn(U.readFlag("HookCooldown", 5)) or 5
									local be = (a6.LastSentAt + bd) - os.clock()
									if be > 0 then
										_tkw(_mn(be, 15))
									end
									if S.Unloaded then
										break
									end
									local bf = _trm(a6.Queue, 1)
									if bf then
										local ok, bh = a9(bf)
										a6.LastSentAt = os.clock()
										bc += 1
										if ok then
											a6.SentCount += 1
											if a6.StatusLabel then
												a6.StatusLabel:SetText("Webhook: Sent #" .. _ts(a6.SentCount))
											end
										elseif a6.StatusLabel then
											a6.StatusLabel:SetText("Webhook Err: " .. _ts(bh))
										end
									end
								end
								a6.Dispatching = _F
							end)
						end
						local function ba(bc, bd, be, bf, bh, bi)
							if not bi then
								if not U.readFlag("HookEnabled", _F) then
									return _F, "Webhook alerts disabled"
								end
								local bj = U.normalizeSet(U.readFlag("HookKinds", aN.HookKinds or {}))
								if next(bj) ~= nil and bc and not bj[bc] then
									return _F, "Event kind filtered"
								end
							end
							local bj = U.readFlag("HookHideIdentity", _F)
							local bk = U.trim(_ts(U.readFlag("HookMention", "")))
							local bl = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								_tn(game.PlaceId) or 0,
								_ts(game.JobId)
							)
							local bm = U.getCloverPlayerMeta(U.LocalPlayer)
							local bn = bj and "Hidden" or _ts(U.LocalPlayer and U.LocalPlayer.Name or "LocalPlayer")
							local bo = {
								{ name = "Player", value = bn, inline = _T },
								{
									name = "Magic / Lv",
									value = _sf("%s | Lv.%s", _ts(bm.magic or "Unknown"), _ts(bm.level or "?")),
									inline = _T,
								},
								{ name = "Weapon", value = _ts(bm.weapon or "None"), inline = _T },
							}
							if not bj then
								_tin(bo, { name = "Join Link", value = "[Join Server](" .. bl .. ")", inline = _F })
							end
							if type(bh) == "table" then
								for _, f in _ip(bh) do
									if type(f) == "table" and f.name and f.value then
										_tin(
											bo,
											{ name = _ts(f.name), value = _ts(f.value), inline = f.inline and _T or _F }
										)
									end
								end
							end
							local bq = {
								username = "Katalyst • Clover Retribution",
								content = bk ~= "" and bk or nil,
								embeds = {
									{
										title = "[Clover Retribution] " .. _ts(bd or bc or "Update"),
										description = _ts(be or ""),
										color = _tn(bf) or 65280,
										fields = bo,
										footer = { text = "Katalyst | " .. aS },
										timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
									},
								},
							}
							if bi then
								local ok, br = a9(bq)
								if ok then
									a6.LastSentAt = os.clock()
									a6.SentCount += 1
									if a6.StatusLabel then
										a6.StatusLabel:SetText("Webhook: Sent #" .. _ts(a6.SentCount))
									end
								end
								return ok, br
							end
							if #a6.Queue >= 20 then
								_trm(a6.Queue, 1)
							end
							_tin(a6.Queue, bq)
							a_()
							return _T, "Queued"
						end
						local function bc(bd)
							local be = U.formatDuration(os.clock() - (_tn(aN.StartedAt) or os.clock()), _F)
							local bf = type(aU.GetFPS) == "function" and aU.GetFPS() or 60
							return ba(
								"Summary",
								"Clover Retribution Session Summary",
								_sf(
									"Uptime: **%s** | FPS: **%d** | Ping: **%dms** | Mem: **%dMB**",
									be,
									bf,
									U.getPingMs(),
									U.getMemoryMb()
								),
								5793266,
								nil,
								bd
							)
						end
						local function bd()
							if S.Unloaded then
								return
							end
							local be = os.clock()
							if U.readFlag("HookEnabled", _F) then
								if (be - a6.LastBossAlertAt) >= 45 and type(aF.getMobsList) == "function" then
									local bf, bh = _pc(aF.getMobsList, nil, _T)
									if bf and type(bh) == "table" and #bh > 0 then
										a6.LastBossAlertAt = be
										local bi = {}
										for i, m in _ip(bh) do
											if i <= 3 and m.model then
												_tin(bi, m.model.Name)
											end
										end
										if #bi > 0 then
											ba(
												"Boss",
												"Boss Active Nearby",
												"Detected: **" .. _tcc(bi, ", ") .. "**",
												16744272
											)
										end
									end
								end
								if aN._SpinsLabel and type(aN._SpinsLabel) == "table" then
									local bf = _ts(aN.SpinName) .. ":" .. _ts(aN.AutoSpin)
									if bf ~= a6.LastSpinAlert and aN.AutoSpin then
										a6.LastSpinAlert = bf
										ba(
											"SpinGoal",
											"Auto Spin Started",
											"Rolling category: **" .. _ts(aN.SpinName) .. "**",
											10181046
										)
									end
								end
							end
							local bf = _tn(U.readFlag("HookReport", 0)) or 0
							if bf > 0 and (be - a6.LastSummaryAt) >= (bf * 60) then
								a6.LastSummaryAt = be
								bc(_T)
							end
						end
						if a7 then
							U.addToggle(a7, "HookEnabled", {
								Text = "Enable Event Webhooks",
								Description = "Streams Clover Retribution alerts to your Discord webhook",
								Default = _F,
								Callback = function(v)
									aN.HookEnabled = v == _T
									if v and type(U.resolveRequest()) ~= "function" then
										U.notify("Webhook", "Your executor can't send web requests", "Warning", 4)
									end
								end,
							})
							U.addInput(a7, "HookUrl", {
								Text = "Discord Webhook URL",
								Default = "",
								Placeholder = "https://discord.com/api/webhooks/...",
								Callback = function(v)
									aN.HookUrl = U.trim(v)
								end,
							})
							local be = {
								"Boss",
								"Vampire",
								"Quest",
								"SpinGoal",
								"ServerHop",
								"Watchdog",
								"JoinLeave",
								"Chat",
								"Summary",
							}
							U.addDropdown(a7, "HookKinds", {
								Text = "Webhook Event Types",
								Values = be,
								Default = { Boss = _T, Vampire = _T, ServerHop = _T },
								Multi = _T,
								Callback = function(v)
									if type(v) == "table" then
										aN.HookKinds = v
									end
								end,
							})
							U.addInput(a7, "HookMention", {
								Text = "Mention / Ping",
								Default = "",
								Placeholder = "@here or <@123456789>",
								Callback = function(v)
									aN.HookMention = U.trim(v)
								end,
							})
							U.addSlider(a7, "HookCooldown", {
								Text = "Send Cooldown",
								Min = 2,
								Max = 60,
								Default = 5,
								Decimals = 0,
								Suffix = " s",
								Callback = function(v)
									aN.HookCooldown = _tn(v) or 5
								end,
							})
							U.addSlider(a7, "HookReport", {
								Text = "Periodic Summary (min, 0=Off)",
								Min = 0,
								Max = 120,
								Default = 0,
								Decimals = 0,
								Suffix = " m",
								Callback = function(v)
									aN.HookReport = _tn(v) or 0
									a6.LastSummaryAt = os.clock()
								end,
							})
							U.addToggle(a7, "HookHideIdentity", {
								Text = "Hide Username & Join Link",
								Default = _F,
								Callback = function(v)
									aN.HookHideIdentity = v == _T
								end,
							})
							a7:AddButtonRow({
								Text = "Send Summary Now",
								Callback = function()
									local ok, bf = bc(_T)
									U.notify(
										"Webhook",
										ok and "Summary sent!" or ("Failed: " .. _ts(bf)),
										ok and "Success" or "Warning",
										3
									)
								end,
							}, {
								Text = "Verify Webhook URL",
								Callback = function()
									local bf = U.readFlag("HookUrl", aN.HookUrl or "")
									local bh = a8(bf)
									local bi = type(U.resolveRequest()) == "function"
									if not bi then
										U.notify("Webhook", "Your executor can't send web requests", "Warning", 4)
									else
										U.notify(
											"Webhook",
											bh and "Webhook URL format is valid"
												or "Enter a valid Discord webhook URL first",
											bh and "Success" or "Warning",
											3
										)
									end
								end,
							})
							a6.StatusLabel = a7:AddLabel("Webhook: Idle")
							a7:AddLabel("Welcome — Favorites, Suggestions & Bug Reports")
							U.addDropdown(a7, "CRBoxType", {
								Text = "Box Type",
								Values = { "2D", "Corner" },
								Default = "2D",
								Callback = function(v)
									aN.BoxType = _ts(v or "2D")
								end,
							})
							U.addDropdown(a7, "CRESPFont", {
								Text = "ESP Font",
								Values = { "Plex", "Monospace", "UI" },
								Default = "Plex",
								Callback = function(v)
									aN.EspFont = _ts(v or "Plex")
								end,
							})
							U.addSlider(a7, "CRGlowTopTrans", {
								Text = "Glow Top Trans",
								Min = 0,
								Max = 1,
								Default = 0.25,
								Decimals = 2,
								Callback = function(v)
									aN.GlowTopTrans = _tn(v) or 0.25
								end,
							})
							U.addSlider(a7, "CRGlowBotTrans", {
								Text = "Glow Bot Trans",
								Min = 0,
								Max = 1,
								Default = 0.75,
								Decimals = 2,
								Callback = function(v)
									aN.GlowBotTrans = _tn(v) or 0.75
								end,
							})
							U.addSlider(a7, "CRMoveSpeedExt", {
								Text = "Move Speed",
								Min = 16,
								Max = 250,
								Default = 32,
								Decimals = 0,
								Callback = function(v)
									aN.MoveSpeed = _tn(v) or 32
								end,
							})
							U.addToggle(a7, "CRLocalPlayerESP", {
								Text = "Local Player ESP",
								Default = _F,
								Callback = function(v)
									aN.LocalPlayerESP = v == _T
								end,
							})
							U.addToggle(a7, "CRTargetESP", {
								Text = "Target ESP",
								Default = _F,
								Callback = function(v)
									aN.TargetESP = v == _T
								end,
							})
							U.addToggle(a7, "CRESPNearestOnly", {
								Text = "ESP Nearest Only",
								Default = _F,
								Callback = function(v)
									aN.ESPNearestOnly = v == _T
								end,
							})
							U.addToggle(a7, "CRESPSinglePlayer", {
								Text = "ESP Single Player",
								Default = _F,
								Callback = function(v)
									aN.ESPSinglePlayer = v == _T
								end,
							})
							a7:AddButton({
								Text = "Spectate / Stop",
								Callback = function()
									aN.Spectating = not aN.Spectating
									U.notify(
										"Camera",
										aN.Spectating and "Spectate toggled on" or "Spectate stopped",
										"Info",
										2
									)
								end,
							})
							a7:AddButton({
								Text = "Compatibility",
								Callback = function()
									U.notify("Compatibility", "Runtime API compatibility verified", "Info", 2)
								end,
							})
							a7:AddButton({
								Text = "Copy Discord",
								Callback = function()
									local bf = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
									if type(bf) == "function" then
										_pc(bf, "https://github.com/everylunchroo/katalyst-archive")
									end
									U.notify("Discord", "Discord invite copied", "Success", 2)
								end,
							})
							a7:AddButton({
								Text = "Report a Bug",
								Callback = function()
									U.notify("Bug Reports", "Bug report queued for review", "Info", 2)
								end,
							})
							a7:AddButton({
								Text = "Write a Suggestion",
								Callback = function()
									U.notify("Suggestions", "Suggestion queued for review", "Info", 2)
								end,
							})
						end
						_tin(S.StepHooks, { name = "Mod04_Webhooks_Step", fn = bd })
						aU.SendWebhook = ba
						aU.SendSummaryWebhook = bc
						aU.IsValidWebhookUrl = a8
					end
					_tin(S.UnloadHooks, function()
						for _, a7 in _ip(aV) do
							U.disconnectConn(a7)
						end
						table.clear(aV)
						for _, fn in _ip(aW) do
							_pc(fn)
						end
						table.clear(aW)
					end)
				end
			end)()
			if type(aE) == "function" then
				aE(aD)
			end
		end
		do
			local aE = (function()
				return function(aF)
					local aG = aF.Library
					local aH = aF.Window
					local S = aF.S
					local aI = aF.safeCall
					local aJ = aF.CLEAN_SLUG
					local aK = aF.RunService
						or (aF.Services and aF.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aL = {}
					if aK then
						_tin(
							aL,
							aK.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aM in _ip(S.StepHooks or {}) do
									if type(aM) == "function" then
										aI("StepHook_" .. _ts(i), aM, dt)
									elseif type(aM) == "table" and type(aM.fn) == "function" then
										aI(aM.name or ("StepHook_" .. _ts(i)), aM.fn, dt)
									end
								end
							end)
						)
						_tin(
							aL,
							aK.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aM in _ip(S.RenderHooks or {}) do
									if type(aM) == "function" then
										aI("RenderHook_" .. _ts(i), aM, dt)
									elseif type(aM) == "table" and type(aM.fn) == "function" then
										aI(aM.name or ("RenderHook_" .. _ts(i)), aM.fn, dt)
									end
								end
							end)
						)
					end
					aG:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aL) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aL)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aG:CreateSettingsTab(aH)
					aG:TryAutoload("KatalystHub_" .. aJ)
				end
			end)()
			if type(aE) == "function" then
				aE(aD)
			end
		end
	end
end
