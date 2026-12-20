return function()
	return function(CTX)
		local e = game:GetService("Players")
		local f = game:GetService("ReplicatedStorage")
		local j = game:GetService("RunService")
		local l = game:GetService("TweenService")
		local o = game:GetService("Lighting")
		local r = game:GetService("UserInputService")
		local u = game:GetService("TeleportService")
		local A = game:GetService("HttpService")
		local B = game:GetService("VirtualUser")
		local C = e.LocalPlayer
		local D = CTX.ZeroUI()
		local E = "Pilgrammed_Early_Sunset_Ex_Machi"
		local F = "KatalystHub/Pilgrammed_rejoin_spot.json"
		local G = {
			["Beach Portal"] = { "Map", "Beach", "Portal", "Portal" },
			["BossIsland Plate"] = { "Map", "BossIsland", "Plate" },
			["CloudWilds Orb"] = { "Map", "CloudWilds", "Orb", "Orb", "Core" },
			["Denest Plate"] = { "Map", "Denest", "Plate", "Plate" },
			["IceWorld Elevator"] = { "Map", "IceWorld", "Elevator" },
			["IceWorld Teleport"] = { "Map", "IceWorld", "Teleport" },
			["Landfill Elevator"] = { "Map", "Landfill", "BowlElevator", "Root" },
			["Monastery Elevator"] = { "Map", "Monastery", "Elevator" },
			["NorthSea Labyrinth"] = { "Map", "NorthSea", "Labyrinth", "EntranceTrigger" },
			["Prairie Hole"] = { "Map", "Prairie", "Hole", "Teleport" },
			["SinisterSea Whirlpool"] = { "Map", "SinisterSea", "Whirlpool" },
			["TowerIsland Plate"] = { "Map", "TowerIsland", "Plate" },
		}
		local H = {
			"Beach Portal",
			"BossIsland Plate",
			"CloudWilds Orb",
			"Denest Plate",
			"IceWorld Elevator",
			"IceWorld Teleport",
			"Landfill Elevator",
			"Monastery Elevator",
			"NorthSea Labyrinth",
			"Prairie Hole",
			"SinisterSea Whirlpool",
			"TowerIsland Plate",
		}
		local I = {
			WeaponSelect = "",
			AutoEquip = _F,
			AutoM1 = _F,
			AutoCrit = _F,
			SemiGodMode = _F,
			NoRollCooldown = _F,
			AntiStun = _F,
			RemoveKnockback = _F,
			MobSelect = "Nearest Mob",
			MobFarm = _F,
			FarmOffX = 0,
			FarmOffY = 7,
			FarmOffZ = 4,
			OreZone = "Nearest",
			OreFarm = _F,
			GoldChestFarm = _F,
			AutoHarvest = _F,
			ZoneTPSelect = "",
			PortalTPSelect = "Beach Portal",
			MirrorTPSelect = "",
			RiftTPSelect = "",
			PaintingTPSelect = "",
			NpcTPSelect = "",
			ForceDialog = "",
			PlayerTPSelect = "",
			FlingTarget = "",
			Speedhack = _F,
			SpeedhackSpeed = 48,
			WalkSpeedEnabled = _F,
			WalkSpeed = 32,
			Fly = _F,
			FlySpeed = 75,
			InfiniteJump = _F,
			InfJumpHeight = 50,
			Noclip = _F,
			NoAnims = _F,
			AnimSpeedEnabled = _F,
			AnimSpeedVal = 1.5,
			MorphSelect = "None",
			PlayerESP = _F,
			PlayerESPColor = _cr(0, 210, 255),
			MobESP = _F,
			MobESPColor = _cr(255, 110, 75),
			NpcESP = _F,
			NpcESPColor = _cr(130, 255, 160),
			ESPMaxDistance = 1500,
			FullBright = _F,
			NoFog = _F,
			AdminKick = _F,
			AntiAFK = _F,
			HopTo = "Random",
			ServerPick = "",
			HopTimer = _F,
			HopTimerMinutes = 15,
		}
		local J = {}
		local K = {}
		local L = {}
		local M = {}
		local N = {}
		local O = nil
		local P = nil
		local Q = nil
		local R = nil
		local function T(U, fn, ...)
			local ok, V = _pc(fn, ...)
			if not ok and not K[U] then
				K[U] = _T
				warn("[KatalystHub:" .. E .. "] " .. _ts(U) .. ": " .. _ts(V))
			end
			return ok, V
		end
		local function U(V)
			local W = J[V]
			if W then
				if _tf(W) == "RBXScriptConnection" or (type(W) == "table" and type(W.Disconnect) == "function") then
					_pc(function()
						W:Disconnect()
					end)
				end
				J[V] = nil
			end
		end
		local function V(W, X, fn)
			U(W)
			I[W] = _T
			_tks(function()
				while I[W] and not D.Unloaded do
					T("Loop:" .. W, fn)
					_tkw(X)
				end
			end)
		end
		local function W()
			return C and C.Character or nil
		end
		local function X()
			local Y = W()
			if not Y then
				return nil
			end
			return Y:FindFirstChild("HumanoidRootPart") or Y.PrimaryPart
		end
		local function Y()
			local Z = W()
			if not Z then
				return nil
			end
			return Z:FindFirstChildOfClass("Humanoid")
		end
		local function Z(aa)
			local ab = f:FindFirstChild("Remotes")
			if ab then
				local ac = ab:FindFirstChild(aa, _T)
				if ac then
					return ac
				end
			end
			local ac = f:FindFirstChild(aa, _T)
			if ac and (ac:IsA("RemoteEvent") or ac:IsA("RemoteFunction")) then
				return ac
			end
			return nil
		end
		local function aa(ab, ...)
			local ac = Z(ab)
			if ac and ac:IsA("RemoteEvent") then
				T("Remote:" .. ab, ac.FireServer, ac, ...)
				return _T
			end
			return _F
		end
		local function ab(ac)
			if not ac then
				return nil
			end
			if ac:IsA("BasePart") then
				return ac
			end
			if ac:IsA("Model") then
				return ac.PrimaryPart
					or ac:FindFirstChild("HumanoidRootPart")
					or ac:FindFirstChildWhichIsA("BasePart", _T)
			end
			return ac:FindFirstChildWhichIsA("BasePart", _T)
		end
		local function ac(cf)
			local ad = X()
			if ad and cf then
				ad.AssemblyLinearVelocity = _V3.zero
				ad.CFrame = cf
				return _T
			end
			return _F
		end
		local function ad(ae, af)
			local ag = ab(ae)
			if not ag then
				return _F
			end
			local ah = af or _vn(0, 5, 0)
			return ac(_cf(ag.Position + ah))
		end
		local function ae(af)
			if _tf(af) ~= "Instance" or type(fireproximityprompt) ~= "function" then
				return _F
			end
			local ag = af:IsA("ProximityPrompt") and af or af:FindFirstChildWhichIsA("ProximityPrompt", _T)
			if not ag then
				return _F
			end
			local ok = _pc(fireproximityprompt, ag)
			return ok
		end
		local function af(ag, ah)
			local ai = ag
			for _, aj in _ip(ah) do
				if not ai then
					return nil
				end
				ai = ai:FindFirstChild(aj)
			end
			return ai
		end
		local function ag()
			local ah = {}
			local ai = {}
			local function aj(ak)
				if not ak then
					return
				end
				for _, al in _ip(ak:GetChildren()) do
					if al:IsA("Tool") and not ai[al.Name] then
						ai[al.Name] = _T
						_tin(ah, al.Name)
					end
				end
			end
			aj(W())
			aj(C and C:FindFirstChild("Backpack"))
			table.sort(ah)
			return ah
		end
		local function ah()
			local ai = W()
			local aj = Y()
			if not ai or not aj then
				return nil
			end
			local ak = I.WeaponSelect
			if type(ak) == "string" and #ak > 0 then
				local al = ai:FindFirstChild(ak)
				if al and al:IsA("Tool") then
					return al
				end
				local am = C and C:FindFirstChild("Backpack")
				local an = am and am:FindFirstChild(ak)
				if an and an:IsA("Tool") then
					aj:EquipTool(an)
					return an
				end
			end
			return ai:FindFirstChildOfClass("Tool")
		end
		local function ai(aj)
			return aj:GetAttribute("NpcName") or aj:GetAttribute("npcId") or aj.Name
		end
		local function aj()
			local ak = {}
			local al = workspace:FindFirstChild("Mobs")
			if not al then
				return ak
			end
			for _, am in _ip(al:GetChildren()) do
				for _, an in _ip(am:GetChildren()) do
					if an:IsA("Model") and an:GetAttribute("Friendly") ~= _T then
						local ao = an:FindFirstChildOfClass("Humanoid") or an:FindFirstChild("Humanoid")
						local ap = ab(an)
						if ao and ao.Health > 0 and ap then
							_tin(ak, an)
						end
					end
				end
				if am:IsA("Model") and am:GetAttribute("Friendly") ~= _T then
					local an = am:FindFirstChildOfClass("Humanoid") or am:FindFirstChild("Humanoid")
					local ao = ab(am)
					if an and an.Health > 0 and ao then
						_tin(ak, am)
					end
				end
			end
			return ak
		end
		local function ak()
			local al = { "Nearest Mob" }
			local am = {}
			for _, an in _ip(aj()) do
				local ao = ai(an)
				if not am[ao] then
					am[ao] = _T
					_tin(al, ao)
				end
			end
			table.sort(al, function(a, b)
				if a == "Nearest Mob" then
					return _T
				elseif b == "Nearest Mob" then
					return _F
				end
				return a < b
			end)
			return al
		end
		local function al()
			local am = X()
			if not am then
				return nil
			end
			local an = I.MobSelect
			local ao, ap = nil, math.huge
			for _, aq in _ip(aj()) do
				local ar = ai(aq)
				if an == "Nearest Mob" or an == "" or ar == an then
					local as = ab(aq)
					if as then
						local at = (as.Position - am.Position).Magnitude
						if at < ap then
							ap = at
							ao = aq
						end
					end
				end
			end
			return ao
		end
		local function am()
			local an = { "Nearest" }
			local ao = workspace:FindFirstChild("Ores")
			if ao then
				for _, ap in _ip(ao:GetChildren()) do
					local aq = _F
					for _, ar in _ip(ap:GetChildren()) do
						if ar:IsA("Model") and (ar:GetAttribute("HP") or 0) > 0 then
							aq = _T
							break
						end
					end
					if aq then
						_tin(an, ap.Name)
					end
				end
			end
			table.sort(an, function(a, b)
				if a == "Nearest" then
					return _T
				elseif b == "Nearest" then
					return _F
				end
				return a < b
			end)
			return an
		end
		local function an(ao)
			local ap = {}
			local aq = workspace:FindFirstChild(ao)
			if aq then
				for _, ar in _ip(aq:GetChildren()) do
					_tin(ap, ar.Name)
				end
			end
			table.sort(ap)
			return ap
		end
		local function ao()
			local ap = {}
			for _, aq in _ip(workspace:GetChildren()) do
				if aq:IsA("BasePart") and aq.Name:match("RiftSpawn") then
					_tin(ap, aq.Name)
				end
			end
			table.sort(ap)
			return ap
		end
		local function ap(aq)
			local ar = {}
			local as = {}
			local at = workspace:FindFirstChild("NPCs")
			if at then
				for _, au in _ip(at:GetChildren()) do
					if not as[au.Name] then
						if not aq then
							as[au.Name] = _T
							_tin(ar, au.Name)
						else
							local av = au:FindFirstChild("DialogClick", _T)
							if av and av:IsA("ProximityPrompt") then
								as[au.Name] = _T
								_tin(ar, au.Name)
							end
						end
					end
				end
			end
			table.sort(ar)
			return ar
		end
		local function aq()
			local ar = {}
			for _, as in _ip(e:GetPlayers()) do
				if as ~= C then
					_tin(ar, as.Name)
				end
			end
			table.sort(ar)
			return ar
		end
		local function ar(as)
			local at = L[as]
			if at then
				for _, au in _ip(at) do
					_pc(function()
						if au and au.Parent then
							au:Destroy()
						end
					end)
				end
				L[as] = nil
			end
		end
		local function as(at, au, av, aw)
			if not au or not au.Parent then
				return
			end
			local ax = ab(au)
			if not ax then
				return
			end
			L[at] = L[at] or {}
			local hl = _iw("Highlight")
			hl.Name = "_ZeroESP_HL"
			hl.FillColor = aw
			hl.OutlineColor = aw
			hl.FillTransparency = 0.72
			hl.OutlineTransparency = 0.15
			hl.Adornee = au
			hl.Parent = au
			_tin(L[at], hl)
			local bb = _iw("BillboardGui")
			bb.Name = "_ZeroESP_BB"
			bb.AlwaysOnTop = _T
			bb.Size = _uo(180, 38)
			bb.StudsOffset = _vn(0, 3.2, 0)
			bb.MaxDistance = I.ESPMaxDistance or 1500
			bb.Adornee = ax
			bb.Parent = ax
			local ay = _iw("TextLabel")
			ay.Size = _us(1, 1)
			ay.BackgroundTransparency = 1
			ay.Text = av
			ay.TextColor3 = aw
			ay.TextStrokeTransparency = 0.2
			ay.Font = Enum.Font.GothamBold
			ay.TextSize = 13
			ay.Parent = bb
			_tin(L[at], bb)
		end
		local function at()
			ar("Players")
			ar("Mobs")
			ar("NPCs")
			local au = X()
			if I.PlayerESP then
				for _, av in _ip(e:GetPlayers()) do
					if av ~= C and av.Character then
						local aw = ab(av.Character)
						if aw then
							local ax = au and _mf((aw.Position - au.Position).Magnitude) or 0
							if ax <= I.ESPMaxDistance then
								local ay = av.Character:FindFirstChildOfClass("Humanoid")
								local az = ay and _sf(" [%d/%d]", _mf(ay.Health), _mf(ay.MaxHealth)) or ""
								as("Players", av.Character, _sf("%s%s (%dm)", av.DisplayName, az, ax), I.PlayerESPColor)
							end
						end
					end
				end
			end
			if I.MobESP then
				for _, av in _ip(aj()) do
					local aw = ab(av)
					if aw then
						local ax = au and _mf((aw.Position - au.Position).Magnitude) or 0
						if ax <= I.ESPMaxDistance then
							local ay = av:FindFirstChildOfClass("Humanoid") or av:FindFirstChild("Humanoid")
							local az = ay and _sf(" [%d]", _mf(ay.Health)) or ""
							as("Mobs", av, _sf("%s%s (%dm)", ai(av), az, ax), I.MobESPColor)
						end
					end
				end
			end
			if I.NpcESP then
				local av = workspace:FindFirstChild("NPCs")
				if av then
					for _, aw in _ip(av:GetChildren()) do
						local ax = ab(aw)
						if ax then
							local ay = au and _mf((ax.Position - au.Position).Magnitude) or 0
							if ay <= I.ESPMaxDistance then
								as("NPCs", aw, _sf("%s (%dm)", aw.Name, ay), I.NpcESPColor)
							end
						end
					end
				end
			end
		end
		local function au()
			for av, aw in _pr(M) do
				if av and av.Parent then
					_pc(function()
						av.CanCollide = aw
					end)
				end
			end
			table.clear(M)
		end
		local function av()
			if P and P.Parent then
				P:Destroy()
			end
			if Q and Q.Parent then
				Q:Destroy()
			end
			P = nil
			Q = nil
			local aw = Y()
			if aw then
				aw.PlatformStand = _F
			end
		end
		local function aw()
			if O then
				_pc(function()
					o.Brightness = O.Brightness
					o.ClockTime = O.ClockTime
					o.FogStart = O.FogStart
					o.FogEnd = O.FogEnd
					o.GlobalShadows = O.GlobalShadows
					o.Ambient = O.Ambient
				end)
				O = nil
			end
		end
		local function ax()
			if not O then
				O = {
					Brightness = o.Brightness,
					ClockTime = o.ClockTime,
					FogStart = o.FogStart,
					FogEnd = o.FogEnd,
					GlobalShadows = o.GlobalShadows,
					Ambient = o.Ambient,
				}
			end
		end
		local function ay(az)
			local aA = _sf(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
				game.PlaceId,
				az or "Desc"
			)
			local ok, aB = _pc(game.HttpGet, game, aA)
			if not ok or type(aB) ~= "string" then
				return {}
			end
			local aC, aD = _pc(A.JSONDecode, A, aB)
			if not aC or type(aD) ~= "table" or type(aD.data) ~= "table" then
				return {}
			end
			local aE = {}
			for _, aF in _ip(aD.data) do
				if aF.id ~= game.JobId and (aF.playing or 0) < (aF.maxPlayers or 100) then
					_tin(aE, aF)
				end
			end
			return aE
		end
		local function az()
			local aA = I.HopTo == "Smallest" and "Asc" or "Desc"
			local aB = ay(aA)
			if #aB == 0 then
				D:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
				return
			end
			local aC = aB[1]
			if I.HopTo == "Random" then
				aC = aB[math.random(1, #aB)]
			elseif I.HopTo == "Smallest" then
				table.sort(aB, function(a, b)
					return (a.playing or 0) < (b.playing or 0)
				end)
				aC = aB[1]
			elseif I.HopTo == "Fullest" then
				table.sort(aB, function(a, b)
					return (a.playing or 0) > (b.playing or 0)
				end)
				aC = aB[1]
			elseif I.HopTo == "Lowest Ping" then
				table.sort(aB, function(a, b)
					return (a.ping or 9999) < (b.ping or 9999)
				end)
				aC = aB[1]
			end
			D:Notify({
				Title = "Server Hop",
				Description = _sf("Hopping to a server with %d players", aC.playing or 0),
				Time = 3,
			})
			T("ServerHop", u.TeleportToPlaceInstance, u, game.PlaceId, aC.id, C)
		end
		_tks(function()
			if type(isfile) == "function" and type(readfile) == "function" and isfile(F) then
				local ok, aA = _pc(readfile, F)
				if type(delfile) == "function" then
					_pc(delfile, F)
				end
				if ok and type(aA) == "string" then
					local aB, aC = _pc(A.JSONDecode, A, aA)
					if aB and type(aC) == "table" and aC.place == game.PlaceId then
						for _ = 1, 30 do
							local aD = X()
							if aD then
								aD.CFrame = _cf(aC.x or 0, aC.y or 10, aC.z or 0)
								break
							end
							_tkw(0.25)
						end
					end
				end
			end
		end)
		local aA = {}
		local aB = D:CreateWindow({
			Title = "KATALYST",
			SubTitle = "PILGRAMMED",
			ConfigFolder = "KatalystHub_" .. E,
			Width = 740,
			Height = 510,
			Keybind = Enum.KeyCode.RightControl,
		})
		aB:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Clean Luau rewrite over shared KatalystUI module",
				"Combat: Auto M1/Crit (Slash remote), Semi God Mode, No Roll Cooldown, Anti Stun, Remove Knockback",
				"Farming: Mob Farm with XYZ offset, Ore Farm, Gold Chest Farm, Auto Harvest",
				"Teleports: Map Portals/Plates/Orbs, Mirrors, Rifts, Paintings, NPCs, Force Dialog",
				"Movement, ESP, Admin Guard, Rejoin Same Spot & Server Browser",
			},
		})
		local aC = aB:AddCategory("Main")
		local aD = aC:AddTab("Combat", "swords")
		aA.CombatTab = aD
		local aE = aC:AddTab("Farming", "axe")
		aA.FarmTab = aE
		local aF = aC:AddTab("Teleports", "compass")
		aA.TeleportTab = aF
		local aG = aC:AddTab("Movement", "wind")
		aA.MovementTab = aG
		local aH = aB:AddCategory("Visuals")
		local aI = aH:AddTab("ESP & World", "eye")
		aA.ESPTab = aI
		local aJ = aB:AddCategory("Misc")
		local aK = aJ:AddTab("Utility", "settings")
		aA.UtilityTab = aK
		do
			local aL = aD:AddGroupbox("Weapon & Attack", "sword")
			aL:AddDropdown("WeaponSelect", {
				Text = "Weapon",
				Description = "Weapon Auto Equip & Auto M1 keep out",
				Values = ag(),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.WeaponSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Weapons",
				Description = "Scans your Backpack and Character for tools",
				Callback = function()
					local aM = ag()
					if D.Options.WeaponSelect and D.Options.WeaponSelect.SetValues then
						D.Options.WeaponSelect:SetValues(aM)
					end
					D:Notify({ Title = "Weapons", Description = "Found " .. _ts(#aM) .. " tool(s)", Time = 2 })
				end,
			})
			aL:AddToggle("AutoEquip", {
				Text = "Auto Equip",
				Description = "Keeps your chosen weapon equipped",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("AutoEquip", 0.25, function()
							ah()
						end)
					else
						I.AutoEquip = _F
						U("AutoEquip")
					end
				end,
			})
			aL:AddToggle("AutoM1", {
				Text = "Auto M1",
				Description = "Automatically swings your equipped weapon",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("AutoM1", 0.18, function()
							local aN = W()
							local aO = aN and aN:FindFirstChildOfClass("Tool")
							if not aO and I.AutoEquip then
								aO = ah()
							end
							local aP = aO and aO:FindFirstChild("Slash")
							if aP and aP:IsA("RemoteEvent") then
								aP:FireServer(1)
							end
						end)
					else
						I.AutoM1 = _F
						U("AutoM1")
					end
				end,
			})
			aL:AddToggle("AutoCrit", {
				Text = "Auto Crit",
				Description = "Fires heavy/crit Slash sequence automatically",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("AutoCrit", 0.6, function()
							local aN = W()
							local aO = aN and (aN:FindFirstChild(I.WeaponSelect) or aN:FindFirstChildOfClass("Tool"))
							local aP = aO and aO:FindFirstChild("Slash")
							if aP and aP:IsA("RemoteEvent") then
								aP:FireServer(3)
								_tkw(0.3)
								if I.AutoCrit and aP.Parent then
									aP:FireServer(4)
								end
							end
						end)
					else
						I.AutoCrit = _F
						U("AutoCrit")
					end
				end,
			})
		end
		do
			local aL = aD:AddGroupbox("Defense & Survivability", "shield")
			aL:AddToggle("SemiGodMode", {
				Text = "Semi God Mode",
				Description = "Spams Roll iframes via Roll remote",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("SemiGodMode", 0.08, function()
							aa("Roll")
						end)
					else
						I.SemiGodMode = _F
						U("SemiGodMode")
					end
				end,
			})
			aL:AddToggle("NoRollCooldown", {
				Text = "No Roll Cooldown",
				Description = "Removes roll and dive cooldown",
				Default = _F,
				Callback = function(aM)
					I.NoRollCooldown = aM
					if aM then
						V("NoRollCooldown", 0.15, function()
							local aN = W()
							if not aN then
								return
							end
							local cd = aN:FindFirstChild("ClientCooldown")
							if cd then
								cd:Destroy()
							end
							if not aN:FindFirstChild("FreeRoll") then
								local bv = _iw("BoolValue")
								bv.Name = "FreeRoll"
								bv.Value = _T
								bv.Parent = aN
							end
							local aO = X()
							if aO then
								for _, aP in _ip(aO:GetChildren()) do
									if aP.Name == "RollForce" then
										aP:Destroy()
									end
								end
							end
						end)
					else
						U("NoRollCooldown")
						local aN = W()
						local aO = aN and aN:FindFirstChild("FreeRoll")
						if aO then
							aO:Destroy()
						end
					end
				end,
			})
			aL:AddToggle("AntiStun", {
				Text = "Anti Stun",
				Description = "Clears negative stun/slow effects and keeps WalkSpeed >= 16",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("AntiStun", 0.12, function()
							local aN = W()
							if not aN then
								return
							end
							local aO = aN:FindFirstChild("Status")
							if aO then
								for _, aP in _ip(aO:GetChildren()) do
									local aQ = aP.Name:lower()
									if
										aQ:find("slow")
										or aQ:find("stun")
										or aQ:find("freeze")
										or aQ:find("root")
										or aQ:find("paraly")
										or aQ:find("bind")
										or aQ:find("snare")
									then
										_pc(aP.Destroy, aP)
									end
								end
							end
							local aP = Y()
							if aP and aP.WalkSpeed < 16 and not I.WalkSpeedEnabled then
								aP.WalkSpeed = 16
							end
						end)
					else
						I.AntiStun = _F
						U("AntiStun")
					end
				end,
			})
			aL:AddToggle("RemoveKnockback", {
				Text = "Remove Knockback",
				Description = "Strips knockback BodyVelocity / BodyPosition forces",
				Default = _F,
				Callback = function(aM)
					I.RemoveKnockback = aM
					U("RemoveKnockback")
					if aM then
						J.RemoveKnockback = j.Heartbeat:Connect(function()
							local aN = X()
							if not aN then
								return
							end
							for _, aO in _ip(aN:GetChildren()) do
								if
									(aO:IsA("BodyVelocity") or aO:IsA("BodyPosition"))
									and aO.Name ~= "WaterForce"
									and aO.Name ~= "_ZeroFly"
								then
									_pc(aO.Destroy, aO)
								end
							end
						end)
					end
				end,
			})
		end
		do
			local aL = aE:AddGroupbox("Mob Farm", "skull")
			aL:AddDropdown("MobSelect", {
				Text = "Target Mob",
				Description = "The mobs Mob Farm goes after",
				Values = ak(),
				Default = "Nearest Mob",
				Callback = function(aM)
					if type(aM) == "string" then
						I.MobSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					local aM = ak()
					if D.Options.MobSelect and D.Options.MobSelect.SetValues then
						D.Options.MobSelect:SetValues(aM)
					end
				end,
			})
			aL:AddSlider("FarmOffX", {
				Text = "Offset X",
				Default = 0,
				Min = -20,
				Max = 20,
				Decimals = 0,
				Callback = function(aM)
					I.FarmOffX = _tn(aM) or 0
				end,
			})
			aL:AddSlider("FarmOffY", {
				Text = "Offset Y",
				Default = 7,
				Min = -15,
				Max = 25,
				Decimals = 0,
				Callback = function(aM)
					I.FarmOffY = _tn(aM) or 7
				end,
			})
			aL:AddSlider("FarmOffZ", {
				Text = "Offset Z",
				Default = 4,
				Min = -20,
				Max = 20,
				Decimals = 0,
				Callback = function(aM)
					I.FarmOffZ = _tn(aM) or 4
				end,
			})
			aL:AddToggle("MobFarm", {
				Text = "Mob Farm",
				Description = "Farms nearby mobs",
				Default = _F,
				Callback = function(aM)
					I.MobFarm = aM
					U("MobFarmLoop")
					if aM then
						J.MobFarmLoop = j.Heartbeat:Connect(function()
							local aN = al()
							local aO = X()
							if not aN or not aO then
								return
							end
							local aP = ab(aN)
							if not aP then
								return
							end
							local aQ = aP.Position + _vn(I.FarmOffX, I.FarmOffY, I.FarmOffZ)
							aO.AssemblyLinearVelocity = _V3.zero
							aO.CFrame = _CF.lookAt(aQ, aP.Position)
							local aR = ah()
							local aS = aR and aR:FindFirstChild("Slash")
							if aS and aS:IsA("RemoteEvent") then
								aS:FireServer(1)
							end
						end)
					end
				end,
			})
		end
		do
			local aL = aE:AddGroupbox("Resources & Chests", "gem")
			aL:AddDropdown("OreZone", {
				Text = "Ore Zone",
				Description = "Where Ore Farm mines",
				Values = am(),
				Default = "Nearest",
				Callback = function(aM)
					if type(aM) == "string" then
						I.OreZone = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Ore Zones",
				Callback = function()
					local aM = am()
					if D.Options.OreZone and D.Options.OreZone.SetValues then
						D.Options.OreZone:SetValues(aM)
					end
				end,
			})
			aL:AddToggle("OreFarm", {
				Text = "Ore Farm",
				Description = "Mines ores automatically",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("OreFarm", 0.35, function()
							local aN = workspace:FindFirstChild("Ores")
							local aO = X()
							if not aN or not aO then
								return
							end
							local aP, aQ = nil, math.huge
							for _, aR in _ip(aN:GetChildren()) do
								if I.OreZone == "Nearest" or I.OreZone == "" or aR.Name == I.OreZone then
									for _, aS in _ip(aR:GetChildren()) do
										if aS:IsA("Model") and (aS:GetAttribute("HP") or 0) > 0 then
											local aT = ab(aS)
											if aT then
												local d = (aT.Position - aO.Position).Magnitude
												if d < aQ then
													aQ = d
													aP = aS
												end
											end
										end
									end
								end
							end
							if aP then
								local aR = ab(aP)
								if aR then
									ac(_cf(aR.Position + _vn(0, 4, 3)))
									local aS = ah()
									local aT = aS and aS:FindFirstChild("Slash")
									if aT and aT:IsA("RemoteEvent") then
										aT:FireServer(1)
									end
									ae(aP)
								end
							end
						end)
					else
						I.OreFarm = _F
						U("OreFarm")
					end
				end,
			})
			aL:AddToggle("GoldChestFarm", {
				Text = "Gold Chest Farm",
				Description = "Farms all gold chests",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("GoldChestFarm", 0.6, function()
							local aN = X()
							if not aN then
								return
							end
							for _, aO in _ip(workspace:GetDescendants()) do
								if not I.GoldChestFarm or D.Unloaded then
									break
								end
								if aO:IsA("ProximityPrompt") then
									local aP = aO.Parent
									local aQ = aP and aP:FindFirstAncestorOfClass("Model")
									local aR = (aQ and aQ.Name or (aP and aP.Name) or ""):lower()
									if aR:find("gold") and aR:find("chest") then
										ad(aP, _vn(0, 3, 2))
										_tkw(0.25)
										ae(aO)
										_tkw(0.25)
									end
								end
							end
						end)
					else
						I.GoldChestFarm = _F
						U("GoldChestFarm")
					end
				end,
			})
			aL:AddToggle("AutoHarvest", {
				Text = "Auto Harvest Items",
				Description = "TPs to harvestables and picks them",
				Default = _F,
				Callback = function(aM)
					if aM then
						V("AutoHarvest", 0.5, function()
							local aN = X()
							if not aN then
								return
							end
							local aO = workspace:FindFirstChild("Harvestables") or workspace:FindFirstChild("Items")
							local aP = aO or workspace
							for _, aQ in _ip(aP:GetChildren()) do
								if not I.AutoHarvest or D.Unloaded then
									break
								end
								local aR = aQ:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if aR then
									local aS = (aR.ActionText or ""):lower()
									if aO or aS:find("pick") or aS:find("harvest") or aS:find("gather") then
										ad(aQ, _vn(0, 3, 0))
										_tkw(0.25)
										ae(aR)
										_tkw(0.25)
									end
								end
							end
						end)
					else
						I.AutoHarvest = _F
						U("AutoHarvest")
					end
				end,
			})
		end
		do
			local aL = aF:AddGroupbox("Portals & World Locations", "map-pin")
			aL:AddDropdown("PortalTPSelect", {
				Text = "Select Portal",
				Values = H,
				Default = "Beach Portal",
				Callback = function(aM)
					if type(aM) == "string" then
						I.PortalTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Portal",
				Callback = function()
					local aM = G[I.PortalTPSelect]
					local aN = aM and af(workspace, aM)
					if not ad(aN, _vn(0, 5, 0)) then
						D:Notify({ Title = "Teleport", Description = "Portal not found in workspace", Time = 3 })
					end
				end,
			})
			aL:AddDivider()
			aL:AddDropdown("MirrorTPSelect", {
				Text = "Mirrors",
				Description = "The mirror Teleport takes you to",
				Values = an("Mirrors"),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.MirrorTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Mirror",
				Callback = function()
					local aM = workspace:FindFirstChild("Mirrors")
					local aN = aM and aM:FindFirstChild(I.MirrorTPSelect)
					if not ad(aN, _vn(0, 5, 0)) then
						D:Notify({ Title = "Teleport", Description = "Mirror not found", Time = 3 })
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Nearest Mirror",
				Callback = function()
					local aM = workspace:FindFirstChild("Mirrors")
					local aN = X()
					if not aM or not aN then
						return
					end
					local aO, aP = nil, math.huge
					for _, m in _ip(aM:GetChildren()) do
						local p = ab(m)
						if p then
							local d = (p.Position - aN.Position).Magnitude
							if d < aP then
								aP = d
								aO = p
							end
						end
					end
					if aO then
						ac(_cf(aO.Position + _vn(0, 5, 0)))
					end
				end,
			})
			aL:AddDivider()
			aL:AddDropdown("RiftTPSelect", {
				Text = "Rifts",
				Description = "The rift Teleport takes you to",
				Values = ao(),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.RiftTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Rift List",
				Callback = function()
					local aM = ao()
					if D.Options.RiftTPSelect and D.Options.RiftTPSelect.SetValues then
						D.Options.RiftTPSelect:SetValues(aM)
					end
					if D.Options.MirrorTPSelect and D.Options.MirrorTPSelect.SetValues then
						D.Options.MirrorTPSelect:SetValues(an("Mirrors"))
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Nearest Rift",
				Callback = function()
					local aM = X()
					if not aM then
						return
					end
					local aN, aO = nil, math.huge
					for _, aP in _ip(workspace:GetChildren()) do
						if aP:IsA("BasePart") and aP.Name:match("RiftSpawn") then
							local d = (aP.Position - aM.Position).Magnitude
							if d < aO then
								aO = d
								aN = aP
							end
						end
					end
					if aN then
						ac(_cf(aN.Position + _vn(0, 5, 0)))
					else
						D:Notify({ Title = "Rift", Description = "No RiftSpawn found", Time = 3 })
					end
				end,
			})
		end
		do
			local aL = aF:AddGroupbox("NPCs, Paintings & Players", "users")
			aL:AddDropdown("NpcTPSelect", {
				Text = "Select NPC",
				Description = "The NPC Teleport takes you to",
				Values = ap(_F),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.NpcTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to NPC",
				Description = "Puts you next to that NPC",
				Callback = function()
					local aM = workspace:FindFirstChild("NPCs")
					local aN = aM and aM:FindFirstChild(I.NpcTPSelect)
					if not ad(aN, _vn(0, 2, 4)) then
						D:Notify({ Title = "NPC", Description = "NPC not found", Time = 3 })
					end
				end,
			})
			aL:AddDropdown("ForceDialog", {
				Text = "Force NPC Dialogue",
				Description = "Opens the NPC's dialogue from wherever you are",
				Values = ap(_T),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.ForceDialog = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Trigger NPC Dialogue",
				Callback = function()
					local aM = workspace:FindFirstChild("NPCs")
					local aN = aM and aM:FindFirstChild(I.ForceDialog)
					local aO = aN and aN:FindFirstChild("DialogClick", _T)
					if not ae(aO) then
						D:Notify({ Title = "Dialogue", Description = "DialogClick prompt not found", Time = 3 })
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh NPC List",
				Description = "Updates the list of NPCs you can talk to",
				Callback = function()
					if D.Options.NpcTPSelect and D.Options.NpcTPSelect.SetValues then
						D.Options.NpcTPSelect:SetValues(ap(_F))
					end
					if D.Options.ForceDialog and D.Options.ForceDialog.SetValues then
						D.Options.ForceDialog:SetValues(ap(_T))
					end
				end,
			})
			aL:AddDivider()
			aL:AddDropdown("PaintingTPSelect", {
				Text = "Select Painting",
				Description = "The painting Teleport takes you to",
				Values = an("Paintings"),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.PaintingTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Painting",
				Callback = function()
					local aM = workspace:FindFirstChild("Paintings")
					local aN = aM and aM:FindFirstChild(I.PaintingTPSelect)
					if not ad(aN, _vn(0, 4, 3)) then
						D:Notify({ Title = "Painting", Description = "Painting not found", Time = 3 })
					end
				end,
			})
			aL:AddDropdown("PlayerTPSelect", {
				Text = "Select Player",
				Description = "The player Teleport takes you to",
				Values = aq(),
				Default = "",
				Callback = function(aM)
					if type(aM) == "string" then
						I.PlayerTPSelect = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Teleport to Player",
				Callback = function()
					local aM = e:FindFirstChild(I.PlayerTPSelect)
					local aN = aM and aM.Character and aM.Character:FindFirstChild("HumanoidRootPart")
					if aN then
						ac(aN.CFrame * _cf(0, 0, 5))
					else
						D:Notify({ Title = "Players", Description = "Player character not found", Time = 3 })
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Players",
				Callback = function()
					if D.Options.PlayerTPSelect and D.Options.PlayerTPSelect.SetValues then
						D.Options.PlayerTPSelect:SetValues(aq())
					end
				end,
			})
		end
		do
			local aL = aG:AddGroupbox("Speed, Flight & Jump", "zap")
			aL:AddToggle("Speedhack", {
				Text = "Speed Multiplier",
				Description = "CFrame-based movement speed boost",
				Default = _F,
				Callback = function(aM)
					I.Speedhack = aM
					_pc(function()
						j:UnbindFromRenderStep("KatalystHub_Pilgrammed_Speed")
					end)
					if aM then
						j:BindToRenderStep("KatalystHub_Pilgrammed_Speed", Enum.RenderPriority.Input.Value, function(dt)
							local aN = Y()
							local aO = X()
							if aN and aO and aN.Health > 0 and aN.MoveDirection.Magnitude > 0 then
								aO.CFrame = aO.CFrame + aN.MoveDirection * (I.SpeedhackSpeed or 48) * dt
							end
						end)
					end
				end,
			})
			aL:AddSlider("SpeedhackSpeed", {
				Text = "Speedhack Speed",
				Description = "How fast Speedhack moves you",
				Default = 48,
				Min = 10,
				Max = 250,
				Decimals = 0,
				Callback = function(aM)
					I.SpeedhackSpeed = _tn(aM) or 48
				end,
			})
			aL:AddToggle("WalkSpeedEnabled", {
				Text = "Custom WalkSpeed",
				Default = _F,
				Callback = function(aM)
					I.WalkSpeedEnabled = aM
					U("WalkSpeedLoop")
					if aM then
						J.WalkSpeedLoop = j.Heartbeat:Connect(function()
							local aN = Y()
							if aN then
								aN.WalkSpeed = I.WalkSpeed
							end
						end)
					else
						local aN = Y()
						if aN then
							aN.WalkSpeed = 16
						end
					end
				end,
			})
			aL:AddSlider("WalkSpeed", {
				Text = "WalkSpeed",
				Default = 32,
				Min = 16,
				Max = 200,
				Decimals = 0,
				Callback = function(aM)
					I.WalkSpeed = _tn(aM) or 32
				end,
			})
			aL:AddToggle("Fly", {
				Text = "Fly",
				Default = _F,
				Callback = function(aM)
					I.Fly = aM
					U("FlyLoop")
					av()
					if aM then
						J.FlyLoop = j.RenderStepped:Connect(function()
							local aN = X()
							local aO = Y()
							local aP = workspace.CurrentCamera
							if not aN or not aO or not aP then
								return
							end
							if not P or not P.Parent then
								P = _iw("BodyVelocity")
								P.Name = "_ZeroFly"
								P.MaxForce = _vn(9e9, 9e9, 9e9)
								P.Parent = aN
							end
							if not Q or not Q.Parent then
								Q = _iw("BodyGyro")
								Q.Name = "_ZeroFlyGyro"
								Q.MaxTorque = _vn(9e9, 9e9, 9e9)
								Q.P = 9e4
								Q.Parent = aN
							end
							aO.PlatformStand = _T
							local aQ = _V3.zero
							if r:IsKeyDown(Enum.KeyCode.W) then
								aQ = aQ + aP.CFrame.LookVector
							end
							if r:IsKeyDown(Enum.KeyCode.S) then
								aQ = aQ - aP.CFrame.LookVector
							end
							if r:IsKeyDown(Enum.KeyCode.A) then
								aQ = aQ - aP.CFrame.RightVector
							end
							if r:IsKeyDown(Enum.KeyCode.D) then
								aQ = aQ + aP.CFrame.RightVector
							end
							if r:IsKeyDown(Enum.KeyCode.Space) then
								aQ = aQ + _V3.yAxis
							end
							if r:IsKeyDown(Enum.KeyCode.LeftControl) then
								aQ = aQ - _V3.yAxis
							end
							P.Velocity = aQ.Magnitude > 0 and (aQ.Unit * I.FlySpeed) or _V3.zero
							Q.CFrame = aP.CFrame
						end)
					end
				end,
			})
			aL:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 75,
				Min = 20,
				Max = 300,
				Decimals = 0,
				Callback = function(aM)
					I.FlySpeed = _tn(aM) or 75
				end,
			})
			aL:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Description = "Unlimited jumps",
				Default = _F,
				Callback = function(aM)
					I.InfiniteJump = aM
					U("InfiniteJump")
					if aM then
						J.InfiniteJump = r.InputBegan:Connect(function(aN, aO)
							if aO or aN.KeyCode ~= Enum.KeyCode.Space then
								return
							end
							local aP = X()
							if aP then
								local v = aP.AssemblyLinearVelocity
								aP.AssemblyLinearVelocity = _vn(v.X, I.InfJumpHeight or 50, v.Z)
							end
						end)
					end
				end,
			})
			aL:AddSlider("InfJumpHeight", {
				Text = "Jump Height",
				Default = 50,
				Min = 20,
				Max = 150,
				Decimals = 0,
				Callback = function(aM)
					I.InfJumpHeight = _tn(aM) or 50
				end,
			})
			aL:AddToggle("Noclip", {
				Text = "Noclip",
				Description = "Walk through walls",
				Default = _F,
				Callback = function(aM)
					I.Noclip = aM
					U("NoclipLoop")
					if aM then
						J.NoclipLoop = j.Stepped:Connect(function()
							local aN = W()
							if not aN then
								return
							end
							for _, aO in _ip(aN:GetDescendants()) do
								if aO:IsA("BasePart") then
									if M[aO] == nil then
										M[aO] = aO.CanCollide
									end
									aO.CanCollide = _F
								end
							end
						end)
					else
						au()
					end
				end,
			})
		end
		do
			local aL = aG:AddGroupbox("Animations", "activity")
			aL:AddToggle("NoAnims", {
				Text = "No Animations",
				Default = _F,
				Callback = function(aM)
					I.NoAnims = aM
					U("NoAnimsLoop")
					if aM then
						J.NoAnimsLoop = j.Heartbeat:Connect(function()
							local aN = Y()
							if not aN then
								return
							end
							for _, aO in _ip(aN:GetPlayingAnimationTracks()) do
								aO:Stop(0)
							end
						end)
					end
				end,
			})
			aL:AddToggle("AnimSpeedEnabled", {
				Text = "Custom Anim Speed",
				Default = _F,
				Callback = function(aM)
					I.AnimSpeedEnabled = aM
					U("AnimSpeedLoop")
					if aM then
						J.AnimSpeedLoop = j.Heartbeat:Connect(function()
							local aN = Y()
							if not aN then
								return
							end
							for _, aO in _ip(aN:GetPlayingAnimationTracks()) do
								aO:AdjustSpeed(I.AnimSpeedVal or 1.5)
							end
						end)
					else
						local aN = Y()
						if aN then
							for _, aO in _ip(aN:GetPlayingAnimationTracks()) do
								aO:AdjustSpeed(1)
							end
						end
					end
				end,
			})
			aL:AddSlider("AnimSpeedVal", {
				Text = "Anim Speed",
				Default = 1.5,
				Min = 0.1,
				Max = 10,
				Decimals = 1,
				Callback = function(aM)
					I.AnimSpeedVal = _tn(aM) or 1.5
				end,
			})
		end
		do
			local aL = aI:AddGroupbox("ESP", "eye")
			aL:AddToggle("PlayerESP", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aM)
					I.PlayerESP = aM
					if not aM then
						ar("Players")
					end
					if I.PlayerESP or I.MobESP or I.NpcESP then
						if not J.ESPLoop then
							V("ESPLoop", 0.75, at)
						end
					else
						I.ESPLoop = _F
						U("ESPLoop")
					end
				end,
			})
			aL:AddColorPicker("PlayerESPColor", {
				Text = "Player ESP Color",
				Default = I.PlayerESPColor,
				Callback = function(aM)
					I.PlayerESPColor = aM
				end,
			})
			aL:AddToggle("MobESP", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aM)
					I.MobESP = aM
					if not aM then
						ar("Mobs")
					end
					if I.PlayerESP or I.MobESP or I.NpcESP then
						if not J.ESPLoop then
							V("ESPLoop", 0.75, at)
						end
					else
						I.ESPLoop = _F
						U("ESPLoop")
					end
				end,
			})
			aL:AddColorPicker("MobESPColor", {
				Text = "Mob ESP Color",
				Default = I.MobESPColor,
				Callback = function(aM)
					I.MobESPColor = aM
				end,
			})
			aL:AddToggle("NpcESP", {
				Text = "NPC ESP",
				Default = _F,
				Callback = function(aM)
					I.NpcESP = aM
					if not aM then
						ar("NPCs")
					end
					if I.PlayerESP or I.MobESP or I.NpcESP then
						if not J.ESPLoop then
							V("ESPLoop", 0.75, at)
						end
					else
						I.ESPLoop = _F
						U("ESPLoop")
					end
				end,
			})
			aL:AddSlider("ESPMaxDistance", {
				Text = "Max Distance",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Decimals = 0,
				Callback = function(aM)
					I.ESPMaxDistance = _tn(aM) or 1500
				end,
			})
		end
		do
			local aL = aI:AddGroupbox("World Visuals", "sun")
			aL:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(aM)
					I.FullBright = aM
					U("FullBrightLoop")
					if aM then
						ax()
						J.FullBrightLoop = j.RenderStepped:Connect(function()
							o.Brightness = 2
							o.ClockTime = 14
							o.GlobalShadows = _F
							o.Ambient = _cr(200, 200, 200)
						end)
					elseif not I.NoFog then
						aw()
					end
				end,
			})
			aL:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(aM)
					I.NoFog = aM
					U("NoFogLoop")
					if aM then
						ax()
						J.NoFogLoop = j.RenderStepped:Connect(function()
							o.FogStart = 1e9
							o.FogEnd = 1e9
						end)
					elseif not I.FullBright then
						aw()
					end
				end,
			})
		end
		do
			local aL = aK:AddGroupbox("Safety & AFK", "shield-alert")
			aL:AddToggle("AdminKick", {
				Text = "Kick on Admin/Mod",
				Description = "Leaves automatically if an Admin or Pry staff attribute is present",
				Default = _F,
				Callback = function(aM)
					I.AdminKick = aM
					U("AdminKickConn")
					if aM then
						local function aN(aO)
							if aO ~= C and (aO:GetAttribute("Admin") == _T or aO:GetAttribute("Pry") == _T) then
								C:Kick("Staff detected: " .. aO.Name)
							end
						end
						for _, aO in _ip(e:GetPlayers()) do
							aN(aO)
						end
						J.AdminKickConn = e.PlayerAdded:Connect(aN)
					end
				end,
			})
			aL:AddToggle("AntiAFK", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aM)
					I.AntiAFK = aM
					U("AntiAFK")
					if aM and C and C.Idled then
						J.AntiAFK = C.Idled:Connect(function()
							T("AntiAFK", function()
								B:CaptureController()
								B:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
		end
		do
			local aL = aK:AddGroupbox("Server Browser & Hop", "server")
			aL:AddDropdown("HopTo", {
				Text = "Hop To",
				Description = "Which server a hop picks",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aM)
					if type(aM) == "string" then
						I.HopTo = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Server Hop",
				Callback = function()
					az()
				end,
			})
			aL:AddButton({
				Text = "Rejoin Same Spot",
				Description = "Rejoins and puts you back here",
				Callback = function()
					T("RejoinSpot", function()
						local aM = X()
						if aM and type(writefile) == "function" then
							if type(makefolder) == "function" then
								_pc(makefolder, "KatalystHub")
							end
							local aN = A:JSONEncode({
								place = game.PlaceId,
								x = aM.Position.X,
								y = aM.Position.Y,
								z = aM.Position.Z,
							})
							_pc(writefile, F, aN)
						end
						u:TeleportToPlaceInstance(game.PlaceId, game.JobId, C)
					end)
				end,
			})
			aL:AddDropdown("ServerPick", {
				Text = "Servers",
				Description = "Other servers of this game",
				Values = { "Press Refresh" },
				Default = "Press Refresh",
				Callback = function(aM)
					if type(aM) == "string" then
						I.ServerPick = aM
					end
				end,
			})
			aL:AddButton({
				Text = "Refresh Servers",
				Description = "Lists the servers with room",
				Callback = function()
					_tks(function()
						local aM = ay("Desc")
						table.clear(N)
						local aN = {}
						for aO, aP in _ip(aM) do
							local aQ = aP.ping and (_ts(aP.ping) .. " ms") or ""
							local aR = _sf("#%d  %d/%d players  %s", aO, aP.playing or 0, aP.maxPlayers or 0, aQ)
							_tin(aN, aR)
							N[aR] = aP.id
						end
						if #aN == 0 then
							_tin(aN, "No other servers")
						end
						if D.Options.ServerPick and D.Options.ServerPick.SetValues then
							D.Options.ServerPick:SetValues(aN)
						end
						D:Notify({ Title = "Servers", Description = _ts(#aM) .. " server(s) found", Time = 2 })
					end)
				end,
			})
			aL:AddButton({
				Text = "Join Selected Server",
				Callback = function()
					local aM = N[I.ServerPick]
					if aM then
						T("JoinSelectedServer", u.TeleportToPlaceInstance, u, game.PlaceId, aM, C)
					else
						D:Notify({ Title = "Servers", Description = "Refresh and pick a server first", Time = 3 })
					end
				end,
			})
			aL:AddButton({
				Text = "Copy Server Link",
				Callback = function()
					local aM =
						_sf("https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s", game.PlaceId, game.JobId)
					if type(setclipboard) == "function" then
						_pc(setclipboard, aM)
						D:Notify({ Title = "Clipboard", Description = "Server link copied", Time = 2 })
					end
				end,
			})
		end
		D:OnUnload(function()
			for k in _pr(I) do
				if type(I[k]) == "boolean" then
					I[k] = _F
				end
			end
			for aL in _pr(J) do
				U(aL)
			end
			_pc(function()
				j:UnbindFromRenderStep("KatalystHub_Pilgrammed_Speed")
			end)
			if R then
				_pc(function()
					R:Cancel()
				end)
				R = nil
			end
			av()
			au()
			aw()
			ar("Players")
			ar("Mobs")
			ar("NPCs")
			local aL = Y()
			if aL then
				aL.WalkSpeed = 16
				for _, aM in _ip(aL:GetPlayingAnimationTracks()) do
					_pc(aM.AdjustSpeed, aM, 1)
				end
			end
			local aM = W()
			local aN = aM and aM:FindFirstChild("FreeRoll")
			if aN then
				aN:Destroy()
			end
		end)
		local S =
			{ Unloaded = _F, Connections = J, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = I }
		local function aL(aM, aN)
			if type(I) == "table" and I[aM] ~= nil then
				return I[aM]
			end
			local aO = D and D.Flags or {}
			if aO[aM] ~= nil then
				return aO[aM]
			end
			local aP = D and D.Options and D.Options[aM]
			if type(aP) == "table" and aP.Value ~= nil then
				return aP.Value
			end
			return aN
		end
		local aM = {
			CLEAN_SLUG = E,
			Library = D,
			Window = aB,
			Tabs = aA,
			S = S,
			safeCall = T,
			getFlag = aL,
			Players = e,
			ReplicatedStorage = f,
			RunService = j,
			TweenService = l,
			Lighting = o,
			UserInputService = r,
			TeleportService = u,
			HttpService = A,
			VirtualUser = B,
			LocalPlayer = C,
			REJOIN_SPOT_FILE = F,
			PORTAL_PATHS = G,
			PORTAL_NAMES = H,
			State = I,
			Connections = J,
			WarnedTags = K,
			ESPObjects = L,
			NoclipSaved = M,
			ServerIdMap = N,
			OrigLighting = O,
			FlyBodyVel = P,
			FlyBodyGyro = Q,
			ActiveTween = R,
			clearConnection = U,
			startWorkerLoop = V,
			getChar = W,
			getHRP = X,
			getHum = Y,
			findRemote = Z,
			fireRemote = aa,
			resolvePart = ab,
			tpToCFrame = ac,
			tpToObject = ad,
			firePrompt = ae,
			findByPath = af,
			getWeapons = ag,
			equipSelectedWeapon = ah,
			getMobLabel = ai,
			collectMobs = aj,
			getMobNames = ak,
			findBestMob = al,
			getOreZones = am,
			getContainerNames = an,
			getRiftNames = ao,
			getNpcNames = ap,
			getPlayerNames = aq,
			clearESPGroup = ar,
			addESPTag = as,
			refreshAllESP = at,
			restoreNoclip = au,
			restoreFly = av,
			restoreLighting = aw,
			snapshotLighting = ax,
			fetchPublicServers = ay,
			hopServer = az,
			MainCategory = aC,
			CombatTab = aD,
			FarmTab = aE,
			TeleportTab = aF,
			MovementTab = aG,
			VisualsCategory = aH,
			ESPTab = aI,
			MiscCategory = aJ,
			UtilityTab = aK,
		}
		do
			local aN = (function()
				return function(aO)
					assert(type(aO) == "table", "[KatalystHub:Pilgrammed:01] ctx table required")
					local aP = aO.Library
					local aQ = aO.Window
					local aR = aO.Tabs or {}
					local S = aO.S or {}
					local aS = aO.State or S.State or {}
					local aT = aO.Connections or S.Connections or {}
					local aU = aO.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local aV = aO.getFlag
						or function(aW, aX)
							if type(aS) == "table" and aS[aW] ~= nil then
								return aS[aW]
							end
							if aP and type(aP.Flags) == "table" and aP.Flags[aW] ~= nil then
								return aP.Flags[aW]
							end
							if aP and type(aP.Options) == "table" and type(aP.Options[aW]) == "table" then
								if aP.Options[aW].Value ~= nil then
									return aP.Options[aW].Value
								end
							end
							if aP and type(aP.Toggles) == "table" and type(aP.Toggles[aW]) == "table" then
								if aP.Toggles[aW].Value ~= nil then
									return aP.Toggles[aW].Value
								end
							end
							return aX
						end
					local aW = aO.clearConnection
						or function(aX)
							local aY = aT[aX]
							if aY then
								if
									_tf(aY) == "RBXScriptConnection"
									or (type(aY) == "table" and type(aY.Disconnect) == "function")
								then
									_pc(aY.Disconnect, aY)
								end
								aT[aX] = nil
							end
						end
					local aX = aO.CLEAN_SLUG or "Pilgrammed_Early_Sunset_Ex_Machi"
					local aY = aO.Players or game:GetService("Players")
					local aZ = aO.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a0 = aO.RunService or game:GetService("RunService")
					local a1 = aO.TweenService or game:GetService("TweenService")
					local a2 = aO.Lighting or game:GetService("Lighting")
					local a3 = aO.UserInputService or game:GetService("UserInputService")
					local a4 = aO.TeleportService or game:GetService("TeleportService")
					local a5 = aO.HttpService or game:GetService("HttpService")
					local a6 = aO.VirtualUser or game:GetService("VirtualUser")
					local a7 = aO.VirtualInputManager
					local a8 = aO.Workspace or workspace
					local a9 = aO.LocalPlayer or (aY and aY.LocalPlayer)
					local a_ = aR.CombatTab or aO.CombatTab
					local ba = aR.FarmTab or aO.FarmTab
					local bc = aR.TeleportTab or aO.TeleportTab
					local bd = aR.MovementTab or aO.MovementTab
					local be = aR.ESPTab or aO.ESPTab
					local bf = aR.UtilityTab or aO.UtilityTab
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.Remotes = S.Remotes or {}
					S.Combat = S.Combat or {}
					S.Modules = S.Modules or {}
					local bg = aO.RemotesExt or {}
					local bh = aO.HooksExt or {}
					local bi = aO.CombatExt or {}
					local bj = aO.Framework or {}
					aO.RemotesExt = bg
					aO.HooksExt = bh
					aO.Hooks = aO.Hooks or bh
					aO.CombatExt = bi
					aO.Framework = bj
					local bk = {}
					local function bl(bm, bn)
						if not bn then
							return nil
						end
						local bo = bk[bm]
						if bo then
							_pc(function()
								bo:Disconnect()
							end)
						end
						bk[bm] = bn
						_tin(S.TempConnections, bn)
						return bn
					end
					local function bm(bn)
						local bo = bk[bn]
						if bo then
							_pc(function()
								bo:Disconnect()
							end)
							bk[bn] = nil
						end
					end
					local function bn(bo)
						if not aP or type(bo) ~= "string" then
							return _F
						end
						local bq = aP.Options
						local br = aP.Toggles
						return (not bq or bq[bo] == nil) and (not br or br[bo] == nil)
					end
					local function bo(bq, fn)
						if not aP or type(fn) ~= "function" then
							return _F
						end
						local br = (type(aP.Toggles) == "table" and aP.Toggles[bq])
							or (type(aP.Options) == "table" and aP.Options[bq])
						if type(br) ~= "table" then
							return _F
						end
						if type(br.OnChanged) == "function" then
							_pc(br.OnChanged, br, fn)
							return _T
						end
						if type(br.Callback) == "function" then
							local bs = br.Callback
							br.Callback = function(bt, ...)
								local bu = bs(bt, ...)
								aU("FlagChange:" .. _ts(bq), fn, bt)
								return bu
							end
							return _T
						end
						return _F
					end
					local function bq(br, bs, bt, bu)
						if aP and type(aP.Notify) == "function" then
							_pc(
								aP.Notify,
								aP,
								{ Title = _ts(br or "Katalyst"), Description = _ts(bs or ""), Time = _tn(bt) or 3, Type = bu }
							)
						end
					end
					local function br()
						if type(os) == "table" and type(os.clock) == "function" then
							return os.clock()
						end
						return tick()
					end
					local bs = bj.Exec or {}
					bj.Exec = bs
					local bt = bj.Maid or {}
					bj.Maid = bt
					local bu
					local bw
					local bx
					local by
					local bz
					local bA
					local bB
					local bC
					local bD
					do
						local function bE()
							local fn = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(fn) == "function" then
								local ok, bF = _pc(fn)
								if ok and type(bF) == "table" then
									return bF
								end
							end
							return nil
						end
						local bF = bE()
						local function bG(bH)
							if type(bF) == "table" then
								local gv = _rg(bF, bH)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bH)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						local bH = {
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
							"get_thread_identity",
							"setthreadidentity",
							"set_thread_identity",
							"setthreadcontext",
							"queue_on_teleport",
							"queueonteleport",
							"identifyexecutor",
							"Drawing",
							"KRNL_LOADED",
							"WRD_LOADED",
						}
						for _, bI in _ip(bH) do
							bs[bI] = bG(bI)
						end
						if not bs.cloneref and type(bs.clonereference) == "function" then
							bs.cloneref = bs.clonereference
						end
						if not bs.setclipboard and type(bs.toclipboard) == "function" then
							bs.setclipboard = bs.toclipboard
						end
						if not bs.hookfunction and type(bs.replaceclosure) == "function" then
							bs.hookfunction = bs.replaceclosure
						end
						if not bs.request and type(bs.http_request) == "function" then
							bs.request = bs.http_request
						end
						if not bs.request then
							local bI = bG("syn")
							if type(bI) == "table" and type(_rg(bI, "request")) == "function" then
								bs.request = _rg(bI, "request")
							end
						end
						if not bs.getthreadidentity then
							bs.getthreadidentity = bs.getidentity or bs.get_thread_identity
						end
						if not bs.setthreadidentity then
							bs.setthreadidentity = bs.set_thread_identity or bs.setthreadcontext
						end
						if not bs.queue_on_teleport and type(bs.queueonteleport) == "function" then
							bs.queue_on_teleport = bs.queueonteleport
						end
						if not bs.newcclosure then
							bs.newcclosure = function(fn)
								return fn
							end
						end
						if not bs.checkcaller then
							bs.checkcaller = function()
								return _F
							end
						end
						bu = function(bI)
							if _tf(bI) ~= "Instance" then
								return bI
							end
							if type(bs.cloneref) == "function" then
								local ok, bJ = _pc(bs.cloneref, bI)
								if ok and _tf(bJ) == "Instance" then
									return bJ
								end
							end
							return bI
						end
						bw = function(bI)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bJ = _pc(game.GetService, game, bI)
							if ok and bJ ~= nil then
								return bu(bJ)
							end
							return nil
						end
						bx = bw("GuiService")
						by = bw("ScriptContext")
						bz = bw("LogService")
						bA = bw("Stats")
						bB = bw("CoreGui")
						bC = bw("TextChatService")
						bD = bw("CaptureService")
						if not a7 then
							a7 = bw("VirtualInputManager")
						end
						bs.Resolve = bG
						bs.GetGenv = bE
						bs.CloneRef = bu
						bs.GetService = bw
						function bs.GetExecutorName()
							if type(bs.identifyexecutor) == "function" then
								local ok, bI = _pc(bs.identifyexecutor)
								if ok and type(bI) == "string" and #bI > 0 then
									return bI
								end
							end
							if bs.KRNL_LOADED then
								return "Krnl"
							elseif bs.WRD_LOADED then
								return "WeAreDevs"
							end
							return "Unknown"
						end
						function bs.GetCompatibilityReport()
							local bI = {
								"writefile",
								"readfile",
								"isfile",
								"makefolder",
								"delfile",
								"listfiles",
								"getcustomasset",
								"loadstring",
								"hookmetamethod",
								"hookfunction",
								"getnamecallmethod",
								"newcclosure",
								"checkcaller",
								"getconnections",
								"getgc",
								"cloneref",
								"gethui",
								"setclipboard",
								"setfpscap",
								"request",
							}
							local bJ = 0
							local bK = {}
							local bL = _pc(function()
								return game.HttpGet
							end)
							if bL then
								bJ = bJ + 1
							else
								_tin(bK, "HttpGet")
							end
							for _, bM in _ip(bI) do
								if type(bs[bM]) == "function" then
									bJ = bJ + 1
								else
									_tin(bK, bM)
								end
							end
							local bM = #bI + 1
							local bN = _mf((bJ / bM) * 100)
							return { executor = bs.GetExecutorName(), supported = bJ, total = bM, percent = bN, missing = bK }
						end
						function bs.IsMenuOpenSafe()
							if not bx then
								return _F
							end
							local ok, bI = _pc(function()
								return bx.MenuIsOpen
							end)
							return ok and bI == _T
						end
						function bs.IsConsoleOpenSafe()
							if not bx then
								return _F
							end
							local ok, bI = _pc(bx.GetGuiInset, bx)
							return ok and _tf(bI) == "Vector2"
						end
						function bs.SafeIsFolder(bI)
							if type(bs.isfolder) ~= "function" then
								return _F
							end
							local ok, bJ = _pc(bs.isfolder, bI)
							return ok and bJ == _T
						end
						function bs.SafeMakeFolder(bI)
							if type(bs.makefolder) ~= "function" then
								return _F
							end
							if bs.SafeIsFolder(bI) then
								return _T
							end
							local ok = _pc(bs.makefolder, bI)
							return ok
						end
						function bs.SafeIsFile(bI)
							if type(bs.isfile) ~= "function" then
								return _F
							end
							local ok, bJ = _pc(bs.isfile, bI)
							return ok and bJ == _T
						end
						function bs.SafeReadFile(bI)
							if type(bs.readfile) ~= "function" or not bs.SafeIsFile(bI) then
								return nil
							end
							local ok, bJ = _pc(bs.readfile, bI)
							if ok and type(bJ) == "string" then
								return bJ
							end
							return nil
						end
						function bs.SafeWriteFile(bI, bJ)
							if type(bs.writefile) ~= "function" then
								return _F
							end
							local ok = _pc(bs.writefile, bI, _ts(bJ))
							return ok
						end
						function bs.SafeDelFile(bI)
							if type(bs.delfile) ~= "function" or not bs.SafeIsFile(bI) then
								return _F
							end
							local ok = _pc(bs.delfile, bI)
							return ok
						end
						function bs.SafeListFiles(bI)
							if type(bs.listfiles) ~= "function" or not bs.SafeIsFolder(bI) then
								return {}
							end
							local ok, bJ = _pc(bs.listfiles, bI)
							if ok and type(bJ) == "table" then
								return bJ
							end
							return {}
						end
						function bs.SafeHttpRequest(bI)
							if type(bs.request) ~= "function" then
								return _F, "no request function"
							end
							return _pc(bs.request, bI)
						end
						function bs.SafeSetClipboard(bI)
							if type(bs.setclipboard) ~= "function" then
								return _F
							end
							return _pc(bs.setclipboard, _ts(bI or ""))
						end
						function bs.SafeSetFpsCap(bI)
							if type(bs.setfpscap) ~= "function" then
								return _F
							end
							local bJ = _tn(bI) or 0
							if bJ <= 0 then
								bJ = 9999
							end
							return _pc(bs.setfpscap, bJ)
						end
						function bs.SafeFirePrompt(bI)
							if _tf(bI) ~= "Instance" or type(bs.fireproximityprompt) ~= "function" then
								return _F
							end
							local bJ = bI:IsA("ProximityPrompt") and bI
								or bI:FindFirstChildWhichIsA("ProximityPrompt", _T)
							if not bJ then
								return _F
							end
							return _pc(bs.fireproximityprompt, bJ)
						end
						function bs.SafeFireClick(bI)
							if _tf(bI) ~= "Instance" or type(bs.fireclickdetector) ~= "function" then
								return _F
							end
							local bJ = bI:IsA("ClickDetector") and bI or bI:FindFirstChildWhichIsA("ClickDetector", _T)
							if not bJ then
								return _F
							end
							return _pc(bs.fireclickdetector, bJ)
						end
						function bs.SafeFireTouch(bI, bJ, bK)
							if
								_tf(bI) ~= "Instance"
								or _tf(bJ) ~= "Instance"
								or type(bs.firetouchinterest) ~= "function"
							then
								return _F
							end
							local bL = _pc(bs.firetouchinterest, bI, bJ, 0)
							if type(bK) == "number" and bK > 0 then
								_tkw(bK)
							end
							local bM = _pc(bs.firetouchinterest, bI, bJ, 1)
							return bL and bM
						end
						function bs.SafeReplicateKill(bI)
							if _tf(bI) ~= "Instance" or type(bs.replicatesignal) ~= "function" then
								return _F
							end
							local ok, bJ = _pc(function()
								return bI.Kill
							end)
							if ok and bJ then
								return _pc(bs.replicatesignal, bJ)
							end
							return _F
						end
						function bs.SafeTapKey(bI, bJ)
							if not a7 or type(a7.SendKeyEvent) ~= "function" then
								return _F
							end
							local ok = _pc(function()
								a7:SendKeyEvent(_T, bI, _F, game)
								if type(bJ) == "number" and bJ > 0 then
									_tkw(bJ)
								end
								a7:SendKeyEvent(_F, bI, _F, game)
							end)
							return ok
						end
						function bs.SafeMouseClick(x, y, bI)
							if not a7 or type(a7.SendMouseButtonEvent) ~= "function" then
								return _F
							end
							local mx = _tn(x) or 0
							local my = _tn(y) or 0
							local bJ = _tn(bI) or 0
							local ok = _pc(function()
								a7:SendMouseButtonEvent(mx, my, bJ, _T, game, 1)
								a7:SendMouseButtonEvent(mx, my, bJ, _F, game, 1)
							end)
							return ok
						end
						function bs.GetPingSeconds()
							if bA then
								local bI, bJ = _pc(function()
									return bA:FindFirstChild("Network")
								end)
								if bI and bJ then
									local bK = bJ:FindFirstChild("ServerStatsItem")
									local bL = bK and bK:FindFirstChild("Data Ping")
									if bL and type(bL.GetValue) == "function" then
										local bM, bN = _pc(bL.GetValue, bL)
										if bM and type(bN) == "number" and bN >= 0 then
											return bN / 1000
										end
									end
								end
							end
							if a9 and type(a9.GetNetworkPing) == "function" then
								local bI, bJ = _pc(a9.GetNetworkPing, a9)
								if bI and type(bJ) == "number" and bJ >= 0 then
									return bJ
								end
							end
							return 0.05
						end
					end
					do
						bt.ClassName = "Maid"
						function bt.new()
							return _sm({ _tasks = {} }, bt)
						end
						function bt.isMaid(bE)
							return type(bE) == "table" and bE.ClassName == "Maid"
						end
						function bt:__index(bE)
							if bt[bE] ~= nil then
								return bt[bE]
							end
							return _rg(self, "_tasks")[bE]
						end
						local function bE(bF)
							if bF == nil then
								return
							end
							local t = type(bF)
							if t == "function" then
								_pc(bF)
							elseif t == "thread" then
								_pc(task.cancel, bF)
							elseif _tf(bF) == "RBXScriptConnection" then
								_pc(function()
									if bF.Connected then
										bF:Disconnect()
									end
								end)
							elseif t == "table" then
								if type(bF.Destroy) == "function" then
									_pc(bF.Destroy, bF)
								elseif type(bF.Disconnect) == "function" then
									_pc(bF.Disconnect, bF)
								elseif type(bF.DoCleaning) == "function" then
									_pc(bF.DoCleaning, bF)
								elseif type(bF.Remove) == "function" then
									_pc(bF.Remove, bF)
								end
							elseif _tf(bF) == "Instance" then
								_pc(function()
									bF:Destroy()
								end)
							end
						end
						function bt:__newindex(bF, bG)
							if bt[bF] ~= nil then
								error(_sf("[Maid] '%s' is reserved", _ts(bF)), 2)
							end
							local bH = _rg(self, "_tasks")
							local bI = bH[bF]
							if bI == bG then
								return
							end
							bH[bF] = bG
							if bI ~= nil then
								bE(bI)
							end
						end
						function bt:GiveTask(bF)
							if not bF then
								return nil
							end
							local bG = _rg(self, "_tasks")
							local bH = #bG + 1
							bG[bH] = bF
							return bH
						end
						function bt:DoCleaning()
							local bF = _rg(self, "_tasks")
							for bG, bH in _pr(bF) do
								if _tf(bH) == "RBXScriptConnection" then
									bF[bG] = nil
									bE(bH)
								end
							end
							local bG, bH = next(bF)
							while bH ~= nil do
								bF[bG] = nil
								bE(bH)
								bG, bH = next(bF)
							end
						end
						bt.Destroy = bt.DoCleaning
					end
					local bE = bt.new()
					bj.RootMaid = bE
					local bF = bj.ModuleRegistry or {}
					local bG = bj.LegacyDispatch or {}
					local bH = bj.RuntimeUtil or {}
					local bI = bj.ServerBrowser or {}
					local bJ = bj.GraphicsCtrl or {}
					bj.ModuleRegistry = bF
					bj.LegacyDispatch = bG
					bj.RuntimeUtil = bH
					bj.ServerBrowser = bI
					bj.GraphicsCtrl = bJ
					do
						local bK = newproxy and newproxy(_F) or {}
						local bL = newproxy and newproxy(_F) or {}
						S.Modules.Registry = S.Modules.Registry or {}
						S.Modules.Loaded = S.Modules.Loaded or {}
						S.Modules.Order = S.Modules.Order or {}
						function bF.Register(bM, bN)
							if type(bM) ~= "string" or type(bN) ~= "function" then
								return _F
							end
							S.Modules.Registry[bM] = bN
							return _T
						end
						function bF.GetThreadIdentity()
							if type(bs.getthreadidentity) == "function" then
								local ok, id = _pc(bs.getthreadidentity)
								if ok and type(id) == "number" then
									return id
								end
							end
							return 8
						end
						function bF.CreateCoreGameGuard()
							local bM = bF.GetThreadIdentity()
							return {
								identity = bM,
								require = function(bN)
									local bO = _rg(_G, "require")
									if type(bO) == "function" then
										return bO(bN)
									end
									return nil
								end,
								callback = function(fn)
									if type(fn) ~= "function" then
										return fn
									end
									return function(...)
										local bN = bF.GetThreadIdentity()
										if type(bs.setthreadidentity) == "function" and bM then
											_pc(bs.setthreadidentity, bM)
										end
										local bO = table.pack(_pc(fn, ...))
										if type(bs.setthreadidentity) == "function" and bN then
											_pc(bs.setthreadidentity, bN)
										end
										if bO[1] then
											return table.unpack(bO, 2, bO.n)
										end
										return nil
									end
								end,
							}
						end
						function bF.Require(bM)
							local bN = S.Modules.Loaded
							local bO = bN[bM]
							if bO ~= nil then
								if bO == bK or bO == bL then
									return nil
								end
								return bO
							end
							local bP = S.Modules.Registry[bM]
							if not bP then
								local bQ = _rg(_G, "require")
								if _tf(bM) == "Instance" and type(bQ) == "function" then
									return bQ(bM)
								end
								local bR = type(bM) == "string" and ('"' .. bM .. '"') or _ts(bM)
								error("Tried to require " .. bR .. ", but no such module has been registered")
							end
							bN[bM] = bK
							local bQ = bP(bF.Require, bN, S.Modules, S.Modules.Registry)
							bN[bM] = (bQ ~= nil) and bQ or bL
							_tin(S.Modules.Order, bM)
							return bQ
						end
						bF.Register("core/guard", function()
							return {
								suppressErrors = function()
									if bh and type(bh.SuppressScriptContextErrors) == "function" then
										return bh.SuppressScriptContextErrors()
									end
									return _F
								end,
							}
						end)
						bF.Register("core/game", function()
							return bF.CreateCoreGameGuard()
						end)
						bF.Register("hub/core", function()
							return {
								Library = aP,
								Window = aQ,
								Tabs = aR,
								State = aS,
								Host = {
									finish = function()
										S.FrameworkReady = _T
									end,
								},
							}
						end)
						bF.Register("hub/servers", function()
							return bI
						end)
					end
					do
						S.LegacyAcks = S.LegacyAcks or {}
						S.LegacyHandlers = S.LegacyHandlers or {}
						function bG.DecodeTypedValue(bK)
							if type(bK) ~= "table" then
								return bK
							end
							if bK.__t == "Color3" then
								return _cn(
									_tn(bK.r or bK[1] or bK["1"]) or 0,
									_tn(bK.g or bK[2] or bK["2"]) or 0,
									_tn(bK.b or bK[3] or bK.s) or 0
								)
							elseif bK.__t == "Enum" then
								local bL = bK.v or bK[1] or bK["1"]
								if type(bL) ~= "string" then
									return nil
								end
								local ok, bM = _pc(function()
									local bN = Enum
									local bO = string.split(bL, ".")
									for bP, bQ in _ip(bO) do
										if bP > 1 then
											bN = bN[bQ]
										end
									end
									return bN
								end)
								if ok and bM ~= nil then
									return bM
								end
								return nil
							end
							return bK
						end
						function bG.IsAutoloadCandidate(bK)
							if type(bK) ~= "string" then
								return _F
							end
							if bK:sub(1, 2) == "__" then
								return _T
							end
							if aP and type(aP.AutoloadEarly) == "function" then
								local ok, bL = _pc(aP.AutoloadEarly, bK)
								if ok and bL == _T then
									return _T
								end
							end
							return _F
						end
						function bG.CheckAutoloadHold()
							if aP and type(aP.AutoloadHold) == "function" then
								local ok, bK = _pc(aP.AutoloadHold)
								return ok and bK == _T
							end
							return _F
						end
						function bG.RegisterAction(bK, fn)
							if type(bK) == "string" and type(fn) == "function" then
								S.LegacyHandlers[bK] = fn
							end
						end
						function bG.ProcessBatch(bK)
							if type(bK) ~= "table" then
								return 0
							end
							local bL = 0
							for _, bM in _ip(bK) do
								if type(bM) == "table" and bM.id ~= nil and not S.LegacyAcks[bM.id] then
									S.LegacyAcks[bM.id] = _T
									local bN = S.LegacyHandlers[bM.action]
									if type(bN) == "function" then
										local ok, bO = _pc(bN, bM.args or {})
										if ok then
											bL = bL + 1
										else
											warn(
												"[KatalystHub:"
													.. aX
													.. "] LegacyAction "
													.. _ts(bM.action)
													.. ": "
													.. _ts(bO)
											)
										end
									end
								end
							end
							return bL
						end
					end
					do
						local bK = os.clock()
						local bL = 0
						local bM = _F
						local bN = {}
						local bO = {}
						local bP = 0
						function bH.WrapCallback(fn, bQ)
							return function(...)
								if S.Unloaded then
									return
								end
								local bR = table.pack(...)
								local ok, bS = _pc(fn, table.unpack(bR, 1, bR.n))
								if not ok and not S.Unloaded then
									if not _ts(bS):find("zero script stopped", 1, _T) then
										if type(bQ) == "function" then
											_pc(bQ, bS)
										else
											warn("[KatalystHub:" .. aX .. "] " .. _ts(bS))
										end
									end
								end
							end
						end
						function bH.CleanupBucket(bQ, bR, bS, bT)
							if type(bQ) == "table" then
								for _, bU in _ip(bQ) do
									_pc(bU.Disconnect, bU)
								end
								table.clear(bQ)
							end
							if type(bR) == "table" then
								for bU in _pr(bR) do
									aW(bU)
								end
							end
							if type(bS) == "table" then
								for _, bU in _ip(bS) do
									_pc(bU.Destroy, bU)
								end
								table.clear(bS)
							end
							if type(bT) == "table" then
								for _, cb in _ip(bT) do
									if type(cb) == "function" then
										_pc(cb)
									end
								end
								table.clear(bT)
							end
						end
						function bH.Tween(bQ, bR, bS, bT, bU)
							if not a1 or _tf(bQ) ~= "Instance" or type(bR) ~= "table" then
								return nil
							end
							local tw = a1:Create(
								bQ,
								_tw(_tn(bS) or 0.18, bT or Enum.EasingStyle.Quart, bU or Enum.EasingDirection.Out),
								bR
							)
							tw:Play()
							return tw
						end
						function bH.CreateSeededPRNG(bQ)
							local bR = 1103515245
							local bS = 12345
							local bT = 99999999
							local bU = (_tn(bQ) or os.clock()) % 2147483648
							local bV = 1
							return function(bW, bX)
								local bY = bR * bU + bS
								local bZ = (bY % bT) + bV
								bV = bV + 1
								bU = bZ
								bS = (bY % 4859 * bT) % 5781
								local lo = _tn(bW) or 1
								local hi = _tn(bX) or 100
								local b0 = _mx(1, (hi - lo) + 1)
								return lo + (bZ % b0)
							end
						end
						function bH.XorDecodeBytes(bQ)
							if type(bQ) ~= "table" then
								return ""
							end
							local bR = table.create(#bQ)
							for bS = 1, #bQ do
								bR[bS] = string.char(bit32.bxor(bQ[bS], (bS * 29 + 7) % 256))
							end
							return _tcc(bR)
						end
						function bH.TokenizeQuery(bQ)
							local bR = {}
							if type(bQ) ~= "string" then
								return bR
							end
							for bS in bQ:gmatch("%S+") do
								local bT = _slw(bS:gsub("^%s+", ""):gsub("%s+$", ""))
								if bT ~= "" then
									bR[#bR + 1] = bT
								end
							end
							return bR
						end
						function bH.GetMobAttributeLabel(bQ)
							if _tf(bQ) ~= "Instance" then
								return _ts(bQ)
							end
							return bQ:GetAttribute("NpcName")
								or bQ:GetAttribute("npcId")
								or bQ:GetAttribute("EnemyName")
								or bQ.Name
						end
						function bH.LoadSavedScripts(bQ, bR)
							if type(bQ) ~= "string" or type(bR) ~= "function" then
								return 0
							end
							local bS = bs.SafeListFiles(bQ)
							for _, bT in _ip(bS) do
								if bP >= 30 then
									break
								end
								local bU = _ts(bT)
								if bU:sub(-4) == ".lua" or bU:sub(-5) == ".luau" then
									local bV = bs.SafeReadFile(bU)
									if type(bV) == "string" then
										bP = bP + 1
										local bW = bU:match("([^/\\]+)$") or bU
										_pc(bR, bW, bV, _F, _T)
									end
								end
							end
							return bP
						end
						function bH.FormatUptime(bQ)
							local bR = _mx(0, _mf(os.clock() - bK))
							local bS = _mf(bR / 3600)
							local bT = _mf((bR % 3600) / 60)
							local bU = bR % 60
							if bQ then
								if bS > 0 then
									return _sf("%dh %02dm", bS, bT)
								end
								return _sf("%dm %02ds", bT, bU)
							end
							if bS > 0 then
								return _sf("%dh %dm up", bS, bT)
							elseif bT > 0 then
								return _sf("%dm up", bT)
							end
							return _sf("%ds up", bU)
						end
						function bH.GetInstancePath(bQ)
							if _tf(bQ) ~= "Instance" then
								return _ts(bQ)
							end
							local bR = {}
							local bS = bQ
							while bS and bS ~= game do
								_tin(bR, 1, bS.Name)
								bS = bS.Parent
							end
							return _tcc(bR, ".")
						end
						function bH.GetViewportSize()
							local bQ = a8 and a8.CurrentCamera
							if bQ then
								return bQ.ViewportSize
							end
							return _v2(1280, 720)
						end
						function bH.ResolveWorldPosition(bQ)
							local t = _tf(bQ)
							if t == "Vector3" then
								return bQ
							elseif t == "CFrame" then
								return bQ.Position
							elseif t ~= "Instance" then
								return nil
							end
							if bQ:IsA("Player") then
								bQ = bQ.Character
								if not bQ then
									return nil
								end
							end
							if bQ:IsA("BasePart") then
								return bQ.Position
							elseif bQ:IsA("Model") then
								local pp = bQ.PrimaryPart or bQ:FindFirstChild("HumanoidRootPart")
								if pp and pp:IsA("BasePart") then
									return pp.Position
								end
								local bR, bS = _pc(bQ.GetPivot, bQ)
								if bR and _tf(bS) == "CFrame" then
									return bS.Position
								end
							elseif bQ:IsA("Attachment") then
								return bQ.WorldPosition
							end
							local bp = bQ:FindFirstChildWhichIsA("BasePart", _T)
							return bp and bp.Position or nil
						end
						function bH.DescribeEntity(bQ)
							if not a9 then
								return _ts(bQ and bQ.Name or "unknown")
							end
							if bQ == a9 or (a9.Character and bQ == a9.Character) then
								return "me"
							end
							if _tf(bQ) == "Instance" and aY then
								if bQ:IsA("Player") then
									return bQ ~= a9 and "a player" or "me"
								end
								local bR = aY:GetPlayerFromCharacter(bQ)
								if bR ~= nil then
									return bR ~= a9 and "a player" or "me"
								end
							end
							return _tf(bQ) == "Instance" and bQ.Name or _ts(bQ)
						end
						function bH.BuildPlayerDirectoryLines(bQ)
							local bR = {}
							if not aY then
								return bR
							end
							for _, bS in _ip(aY:GetPlayers()) do
								if bS ~= bQ then
									if bS.DisplayName ~= bS.Name then
										_tin(bR, bS.DisplayName .. " (@" .. bS.Name .. ")")
									else
										_tin(bR, bS.DisplayName)
									end
								end
							end
							table.sort(bR)
							return bR
						end
						function bH.FindGroundBelow(bQ, bR)
							if not a8 or _tf(bQ) ~= "Vector3" then
								return nil
							end
							local bS = _RP.new()
							bS.FilterType = Enum.RaycastFilterType.Exclude
							local bT = {}
							local bU = a8:FindFirstChild("Mobs")
							local bV = a8:FindFirstChild("NPCs")
							if bU then
								_tin(bT, bU)
							end
							if bV then
								_tin(bT, bV)
							end
							if a9 and a9.Character then
								_tin(bT, a9.Character)
							end
							bS.FilterDescendantsInstances = bT
							return a8:Raycast(bQ + _vn(0, 60, 0), _vn(0, -(_tn(bR) or 400), 0), bS)
						end
						function bH.WalkTweenTo(bQ, bR, bS)
							if _tf(bQ) ~= "CFrame" then
								return _F
							end
							local bT = a9 and a9.Character
							local bU = bT and (bT:FindFirstChild("HumanoidRootPart") or bT.PrimaryPart)
							if not bU then
								return _F
							end
							local bV = bQ.Position
							if (bV - bU.Position).Magnitude < 1 then
								return _T
							end
							bU.AssemblyLinearVelocity = _V3.zero
							bL = bL + 1
							local bW = bL
							bM = _F
							local bX = "KatalystHub_Pilgrammed_WalkTween_" .. _ts(bW)
							local bY = _cf(bU.Position)
							local bZ = _mx(_tn(bR) or 120, 10)
							local b0 = _F
							local function b1()
								if b0 then
									return
								end
								b0 = _T
								_pc(function()
									a0:UnbindFromRenderStep(bX)
								end)
							end
							a0:BindToRenderStep(bX, Enum.RenderPriority.Input.Value, function(dt)
								if bL ~= bW or bM or S.Unloaded then
									b1()
									return
								end
								if type(bS) == "function" and bS() then
									b1()
									return
								end
								local b2 = a9 and a9.Character
								local b3 = b2 and (b2:FindFirstChild("HumanoidRootPart") or b2.PrimaryPart)
								if not b3 then
									b1()
									return
								end
								local b4 = bV - bY.Position
								if b4.Magnitude <= 1 then
									b3.AssemblyLinearVelocity = _V3.zero
									b3.CFrame = bQ
									b1()
									return
								end
								bY = bY + b4.Unit * _mn(bZ * dt, b4.Magnitude)
								local b5 = _vn(b4.X, 0, b4.Z)
								if b5.Magnitude > 0.01 then
									bY = _cf(bY.Position, bY.Position + b5.Unit)
								end
								b3.AssemblyLinearVelocity = _V3.zero
								b3.CFrame = bY
							end)
							while not b0 do
								_tkw()
							end
							return _T
						end
						function bH.CancelWalkTween()
							bM = _T
							bL = bL + 1
						end
						function bH.SetupQueueOnTeleport(bQ, bR)
							if type(bQ) == "table" then
								bQ.QueueScript = bR
							end
							if type(bR) ~= "string" or #bR == 0 then
								return _F
							end
							local bS = bs.queue_on_teleport
							if type(bS) ~= "function" then
								return _F
							end
							if a4 then
								local bT = nil
								local bU, bV = _pc(function()
									return a4.LocalPlayerArrivedFromTeleport
								end)
								if bU and bV then
									bT = bV
								else
									local bW, bX = _pc(function()
										return a4.TeleportInitFailed
									end)
									if bW and bX then
										bT = bX
									end
								end
								if bT then
									bl(
										"TeleportQueueReset",
										bT:Connect(function()
											_pc(bS, bR)
										end)
									)
								end
							end
							_pc(bS, bR)
							return _T
						end
						function bJ.ApplyPotato(bQ)
							if bQ then
								_pc(function()
									local bR = settings().Rendering
									if bN.quality == nil then
										bN.quality = bR.QualityLevel
									end
									bR.QualityLevel = Enum.QualityLevel.Level01
								end)
								if a2 then
									_pc(function()
										if bN.shadows == nil then
											bN.shadows = a2.GlobalShadows
										end
										if bN.brightness == nil then
											bN.brightness = a2.Brightness
										end
										a2.GlobalShadows = _F
										a2.Brightness = 2
									end)
								end
								local bR = a8 and a8:FindFirstChildOfClass("Terrain")
								if bR then
									_pc(function()
										if bN.waterWave == nil then
											bN.waterWave = bR.WaterWaveSize
										end
										bR.WaterWaveSize = 0
										bR.WaterTransparency = 1
										bR.Decoration = _F
									end)
								end
								for _, bS in _ip(game:GetDescendants()) do
									_pc(function()
										if
											bS:IsA("ParticleEmitter")
											or bS:IsA("Trail")
											or bS:IsA("Beam")
											or bS:IsA("Smoke")
											or bS:IsA("Fire")
											or bS:IsA("Sparkles")
										then
											bS.Enabled = _F
										elseif
											bS:IsA("BloomEffect")
											or bS:IsA("BlurEffect")
											or bS:IsA("DepthOfFieldEffect")
											or bS:IsA("SunRaysEffect")
											or bS:IsA("ColorCorrectionEffect")
										then
											bS.Enabled = _F
										elseif bS:IsA("Texture") or bS:IsA("Decal") then
											local p = bS.Parent
											local bT = p
												and (
													p:FindFirstChildOfClass("Humanoid") ~= nil
													or (p.Parent and p.Parent:FindFirstChildOfClass("Humanoid") ~= nil)
												)
											if not bT then
												bS.Transparency = 1
											end
										elseif bS:IsA("MeshPart") then
											local p = bS.Parent
											local bT = p
												and (
													p:FindFirstChildOfClass("Humanoid") ~= nil
													or (p.Parent and p.Parent:FindFirstChildOfClass("Humanoid") ~= nil)
												)
											if not bT then
												bS.RenderFidelity = Enum.RenderFidelity.Performance
											end
										end
									end)
								end
							else
								_pc(function()
									if bN.quality ~= nil then
										settings().Rendering.QualityLevel = bN.quality
									end
								end)
								if a2 then
									_pc(function()
										if bN.shadows ~= nil then
											a2.GlobalShadows = bN.shadows
										end
										if bN.brightness ~= nil then
											a2.Brightness = bN.brightness
										end
									end)
								end
								local bR = a8 and a8:FindFirstChildOfClass("Terrain")
								if bR then
									_pc(function()
										if bN.waterWave ~= nil then
											bR.WaterWaveSize = bN.waterWave
										end
										bR.WaterTransparency = 0
										bR.Decoration = _T
									end)
								end
								table.clear(bN)
							end
						end
						function bJ.StripAtmosphere()
							if not a2 then
								return
							end
							for _, bQ in _ip(a2:GetChildren()) do
								_pc(function()
									if bQ:IsA("PostEffect") then
										bQ.Enabled = _F
									elseif bQ:IsA("Atmosphere") then
										bQ.Density = 0
										bQ.Offset = 0
										bQ.Haze = 0
										bQ.Glare = 0
									end
								end)
							end
						end
						function bJ.ApplyFontOverride(bQ, bR)
							if _tf(bQ) ~= "Instance" or not bR then
								return
							end
							for _, bS in _ip(bQ:GetDescendants()) do
								if bS:IsA("TextLabel") or bS:IsA("TextButton") or bS:IsA("TextBox") then
									_pc(function()
										if bO[bS] == nil then
											bO[bS] = bS.Font
										end
										bS.Font = bR
									end)
								end
							end
							bl(
								"FontPatch_" .. bQ:GetDebugId(0),
								bQ.DescendantAdded:Connect(function(bS)
									task.defer(function()
										if
											bS
											and bS.Parent
											and (bS:IsA("TextLabel") or bS:IsA("TextButton") or bS:IsA("TextBox"))
										then
											_pc(function()
												if bO[bS] == nil then
													bO[bS] = bS.Font
												end
												bS.Font = bR
											end)
										end
									end)
								end)
							)
						end
					end
					do
						local bK = aO.REJOIN_SPOT_FILE or "KatalystHub/Pilgrammed_rejoin_spot.json"
						local bL = {}
						local bM = aO.ServerIdMap or {}
						local bN = nil
						local bO = _F
						function bI.FetchServers(bP)
							local bQ = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bP or "Desc"
							)
							local ok, bR = _pc(game.HttpGet, game, bQ)
							if not ok or type(bR) ~= "string" then
								return {}
							end
							local bS, bT = _pc(a5.JSONDecode, a5, bR)
							if not bS or type(bT) ~= "table" or type(bT.data) ~= "table" then
								return {}
							end
							local bU = {}
							table.clear(bM)
							for _, bV in _ip(bT.data) do
								if
									type(bV) == "table"
									and bV.id
									and bV.id ~= game.JobId
									and (bV.playing or 0) < (bV.maxPlayers or 100)
								then
									_tin(bU, bV)
									local bW = bV.ping and (_ts(_mf(bV.ping)) .. " ms") or ""
									local bX =
										_sf("#%d  %d/%d players  %s", #bU, bV.playing or 0, bV.maxPlayers or 0, bW)
									bM[bX] = bV.id
								end
							end
							bL = bU
							return bU, bM
						end
						function bI.DownloadAssetImage(bP, bQ)
							if type(bP) ~= "string" or type(bQ) ~= "string" then
								return nil
							end
							if type(bs.request) ~= "function" or type(bs.getcustomasset) ~= "function" then
								return nil
							end
							local bR, bS = bs.SafeHttpRequest({ Url = bP, Method = "GET" })
							if not bR or type(bS) ~= "table" or bS.StatusCode ~= 200 or type(bS.Body) ~= "string" then
								return nil
							end
							bs.SafeMakeFolder("KatalystHub/assets")
							local bT = "KatalystHub/assets/" .. bQ .. ".png"
							if bs.SafeWriteFile(bT, bS.Body) then
								local bU, bV = _pc(bs.getcustomasset, bT)
								if bU and bV then
									return bV
								end
							end
							return nil
						end
						function bI.ResolveBannerImage()
							while bO do
								_tkw()
							end
							if not bN then
								bO = _T
								local bP = bI.DownloadAssetImage(
									"",
									"pilgrammed_banner"
								)
								if bP then
									bN = { bP, 1.6 }
								else
									bN = { "rbxthumb://type=Asset&id=125352502492506&w=150&h=150", 2 }
								end
								bO = _F
							end
							return bN[1], bN[2]
						end
						function bI.SaveRejoinSpotAndRejoin()
							local bP = a9 and a9.Character
							local bQ = bP and bP:FindFirstChild("HumanoidRootPart")
							if bQ then
								bs.SafeMakeFolder("KatalystHub")
								local bR = a5:JSONEncode({
									place = game.PlaceId,
									at = os.time(),
									x = bQ.Position.X,
									y = bQ.Position.Y,
									z = bQ.Position.Z,
									cf = { bQ.CFrame:GetComponents() },
								})
								bs.SafeWriteFile(bK, bR)
							end
							bq("Rejoin", "Rejoining", 3)
							if a4 and a9 then
								_pc(a4.TeleportToPlaceInstance, a4, game.PlaceId, game.JobId, a9)
							end
						end
						function bI.GetCached()
							return bL, bM
						end
					end
					do
						S.Remotes.Cache = S.Remotes.Cache or {}
						S.Remotes.Discovered = S.Remotes.Discovered or {}
						S.Remotes.History = S.Remotes.History or {}
						S.Remotes.LastSent = S.Remotes.LastSent or {}
						S.Remotes.Cooldowns = S.Remotes.Cooldowns or {}
						S.Remotes.LogEnabled = S.Remotes.LogEnabled or _F
						local bK = {
							Slash = {
								path = "Character.<Tool>.Slash",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.03,
								description = "Equipped weapon slash sequence (1=M1, 2=Secondary, 3/4=Heavy/Crit)",
							},
							Roll = {
								path = "ReplicatedStorage.Remotes.Roll",
								kind = "RemoteEvent",
								category = "Defense",
								cooldown = 0.03,
								description = "Triggers roll/dodge iframe action",
							},
							Block = {
								path = "ReplicatedStorage.Remotes.Block",
								kind = "RemoteEvent",
								category = "Defense",
								cooldown = 0.04,
								description = "Toggles or holds guard/block state",
							},
							Parry = {
								path = "ReplicatedStorage.Remotes.Parry",
								kind = "RemoteEvent",
								category = "Defense",
								cooldown = 0.04,
								description = "Triggers parry timing window",
							},
							Swing = {
								path = "ReplicatedStorage.Remotes.Swing",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.04,
								description = "Fallback melee swing channel",
							},
							Heavy = {
								path = "ReplicatedStorage.Remotes.Heavy",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.08,
								description = "Fallback heavy/crit weapon attack channel",
							},
							Skill = {
								path = "ReplicatedStorage.Remotes.Skill",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.08,
								description = "Weapon or accessory skill trigger",
							},
							UseSkill = {
								path = "ReplicatedStorage.Remotes.UseSkill",
								kind = "RemoteEvent",
								category = "Combat",
								cooldown = 0.08,
								description = "Invokes active ability slot",
							},
							Dash = {
								path = "ReplicatedStorage.Remotes.Dash",
								kind = "RemoteEvent",
								category = "Movement",
								cooldown = 0.05,
								description = "Executes movement dash",
							},
							Dodge = {
								path = "ReplicatedStorage.Remotes.Dodge",
								kind = "RemoteEvent",
								category = "Defense",
								cooldown = 0.04,
								description = "Executes dodge/evade",
							},
							Mine = {
								path = "ReplicatedStorage.Remotes.Mine",
								kind = "RemoteEvent",
								category = "Gathering",
								cooldown = 0.12,
								description = "Ore mining remote fallback",
							},
							Harvest = {
								path = "ReplicatedStorage.Remotes.Harvest",
								kind = "RemoteEvent",
								category = "Gathering",
								cooldown = 0.12,
								description = "Harvestable interaction remote",
							},
							Dialog = {
								path = "ReplicatedStorage.Remotes.Dialog",
								kind = "RemoteEvent",
								category = "World",
								cooldown = 0.20,
								description = "NPC dialog progression remote",
							},
							Interact = {
								path = "ReplicatedStorage.Remotes.Interact",
								kind = "RemoteEvent",
								category = "World",
								cooldown = 0.10,
								description = "World object interaction remote",
							},
							Equip = {
								path = "ReplicatedStorage.Remotes.Equip",
								kind = "RemoteEvent",
								category = "Inventory",
								cooldown = 0.10,
								description = "Equips weapon, armor, or accessory slot",
							},
							QuestAccept = {
								path = "ReplicatedStorage.Remotes.QuestAccept",
								kind = "RemoteFunction",
								category = "Quests",
								cooldown = 0.25,
								description = "Accepts quest from NPC",
							},
						}
						local function bL(bM)
							return _tf(bM) == "Instance"
								and (
									bM:IsA("RemoteEvent")
									or bM:IsA("RemoteFunction")
									or bM:IsA("UnreliableRemoteEvent")
								)
						end
						local function bM(bN, bO, bP, ...)
							local bQ = br()
							S.Remotes.LastSent[bO] = bQ
							if not S.Remotes.LogEnabled then
								return
							end
							_tin(
								S.Remotes.History,
								{
									time = bQ,
									direction = bN,
									name = _ts(bO),
									fullName = (_tf(bP) == "Instance" and bP:GetFullName()) or "unresolved",
									argCount = _sl("#", ...),
								}
							)
							if #S.Remotes.History > 200 then
								_trm(S.Remotes.History, 1)
							end
						end
						function bg.GetSignatures()
							return bK
						end
						function bg.GetSignature(bN)
							return bK[bN]
						end
						function bg.GetRemotesFolder()
							if not aZ then
								return nil
							end
							return aZ:FindFirstChild("Remotes") or aZ
						end
						function bg.ScanRemotes()
							table.clear(S.Remotes.Discovered)
							if aZ then
								local bN = aZ:FindFirstChild("Remotes")
								if bN then
									for _, bO in _ip(bN:GetDescendants()) do
										if bL(bO) then
											S.Remotes.Discovered[bO.Name] = bO
											S.Remotes.Cache[bO.Name] = bO
										end
									end
								end
								for _, bO in _ip(aZ:GetDescendants()) do
									if bL(bO) and not S.Remotes.Discovered[bO.Name] then
										S.Remotes.Discovered[bO.Name] = bO
										S.Remotes.Cache[bO.Name] = bO
									end
								end
							end
							local bN = a9 and a9.Character
							if bN then
								for _, bO in _ip(bN:GetDescendants()) do
									if bL(bO) and not S.Remotes.Discovered[bO.Name] then
										S.Remotes.Discovered[bO.Name] = bO
									end
								end
							end
							local bO = a9 and a9:FindFirstChild("Backpack")
							if bO then
								for _, bP in _ip(bO:GetDescendants()) do
									if bL(bP) and not S.Remotes.Discovered[bP.Name] then
										S.Remotes.Discovered[bP.Name] = bP
									end
								end
							end
							return S.Remotes.Discovered
						end
						function bg.ResolveRemote(bN)
							if type(bN) ~= "string" or #bN == 0 then
								return nil
							end
							local bO = S.Remotes.Cache[bN]
							if bO and bO.Parent then
								return bO
							end
							if aZ then
								local bP = aZ:FindFirstChild("Remotes")
								if bP then
									local bQ = bP:FindFirstChild(bN, _T)
									if bL(bQ) then
										S.Remotes.Cache[bN] = bQ
										return bQ
									end
								end
								local bQ = aZ:FindFirstChild(bN, _T)
								if bL(bQ) then
									S.Remotes.Cache[bN] = bQ
									return bQ
								end
							end
							local bP = a9 and a9.Character
							if bP then
								local bQ = bP:FindFirstChild(bN, _T)
								if bL(bQ) then
									S.Remotes.Cache[bN] = bQ
									return bQ
								end
							end
							local bQ = a9 and a9:FindFirstChild("Backpack")
							if bQ then
								local bR = bQ:FindFirstChild(bN, _T)
								if bL(bR) then
									S.Remotes.Cache[bN] = bR
									return bR
								end
							end
							return nil
						end
						function bg.ResolveToolSlash(bN)
							if _tf(bN) ~= "Instance" then
								local bO = a9 and a9.Character
								bN = bO and bO:FindFirstChildOfClass("Tool")
							end
							if not bN then
								return nil
							end
							local bO = bN:FindFirstChild("Slash")
							if bO and (bO:IsA("RemoteEvent") or bO:IsA("UnreliableRemoteEvent")) then
								return bO
							end
							local bP = bN:FindFirstChildWhichIsA("RemoteEvent", _T)
							if bP then
								return bP
							end
							return nil
						end
						function bg.FireToolSlash(bN, bO)
							local bP = bg.ResolveToolSlash(bO)
							if not bP then
								return _F
							end
							bM("TOOL_SLASH", bP.Name, bP, bN)
							local ok = _pc(bP.FireServer, bP, bN)
							return ok
						end
						function bg.FireRaw(bN, ...)
							if not bL(bN) then
								return _F
							end
							if bN:IsA("RemoteEvent") or bN:IsA("UnreliableRemoteEvent") then
								bM("OUT_RAW", bN.Name, bN, ...)
								local ok = _pc(bN.FireServer, bN, ...)
								return ok
							end
							return _F
						end
						function bg.Fire(bN, ...)
							local bO = bK[bN]
							if bO and bO.cooldown and bO.cooldown > 0 then
								local bP = S.Remotes.Cooldowns[bN] or 0
								if (br() - bP) < bO.cooldown then
									return _F
								end
							end
							local bP = bg.ResolveRemote(bN)
							if bP and (bP:IsA("RemoteEvent") or bP:IsA("UnreliableRemoteEvent")) then
								S.Remotes.Cooldowns[bN] = br()
								bM("OUT", bN, bP, ...)
								local ok = _pc(bP.FireServer, bP, ...)
								return ok
							end
							return _F
						end
						function bg.FireTablePayload(bN, bO)
							if type(bO) ~= "table" then
								return _F
							end
							return bg.Fire(bN, bO)
						end
						function bg.Invoke(bN, ...)
							local bO = bg.ResolveRemote(bN)
							if bO and bO:IsA("RemoteFunction") then
								bM("INVOKE", bN, bO, ...)
								local ok, bP = aU("Invoke:" .. _ts(bN), bO.InvokeServer, bO, ...)
								if ok then
									return bP
								end
							end
							return nil
						end
						function bg.SendChat(bN)
							if type(bN) ~= "string" or #bN == 0 then
								return _F
							end
							local bO = _F
							if bC then
								local bP = _pc(function()
									local bQ = bC:FindFirstChild("TextChannels")
									local bR = bQ and bQ:FindFirstChild("RBXGeneral")
									if bR and type(bR.SendAsync) == "function" then
										bR:SendAsync(bN)
										bO = _T
									end
								end)
								if bP and bO then
									return _T
								end
							end
							if aZ then
								local bP = aZ:FindFirstChild("DefaultChatSystemChatEvents")
								local bQ = bP and bP:FindFirstChild("SayMessageRequest")
								if bQ and bQ:IsA("RemoteEvent") then
									local ok = _pc(bQ.FireServer, bQ, bN, "All")
									if ok then
										return _T
									end
								end
							end
							return _F
						end
						function bg.HookLocalChatted(bN)
							if type(bN) ~= "function" or not a9 then
								return nil
							end
							local bO, bP = _pc(function()
								return a9.Chatted
							end)
							if not bO or _tf(bP) ~= "RBXScriptSignal" then
								return nil
							end
							return bl(
								"LocalPlayerChatted",
								bP:Connect(function(bQ, bR)
									aU("LocalPlayerChatted", bN, bQ, bR)
								end)
							)
						end
						function bg.GetHistory()
							return S.Remotes.History
						end
						function bg.ClearHistory()
							table.clear(S.Remotes.History)
						end
						function bg.WatchFolder()
							bm("RemotesFolderWatch")
							if not aZ then
								return
							end
							local bN = aZ:FindFirstChild("Remotes") or aZ
							bl(
								"RemotesFolderWatch",
								bN.DescendantAdded:Connect(function(bO)
									if bL(bO) then
										S.Remotes.Discovered[bO.Name] = bO
										S.Remotes.Cache[bO.Name] = bO
									end
								end)
							)
						end
						bg.ScanRemotes()
						bg.WatchFolder()
					end
					do
						S.Hooks.Originals = S.Hooks.Originals or {}
						S.Hooks.Installed = S.Hooks.Installed or {}
						S.Hooks.DisabledConnections = S.Hooks.DisabledConnections or {}
						S.Hooks.DisabledTouchParts = S.Hooks.DisabledTouchParts or {}
						S.Hooks.WeaponStatsCache = S.Hooks.WeaponStatsCache or {}
						S.Hooks.WeaponOrigStats = S.Hooks.WeaponOrigStats or {}
						S.Hooks.Logs = S.Hooks.Logs or {}
						S.Hooks.LastGCScanAt = S.Hooks.LastGCScanAt or 0
						S.Hooks.SpoofedCFrame = nil
						local function bK(bL, bM)
							_tin(S.Hooks.Logs, { time = br(), tag = _ts(bL), detail = _ts(bM or "") })
							if #S.Hooks.Logs > 200 then
								_trm(S.Hooks.Logs, 1)
							end
						end
						function bh.GetLogs()
							return S.Hooks.Logs
						end
						function bh.DisableSignalConnections(bL, bM)
							if not bL or type(bs.getconnections) ~= "function" then
								return 0
							end
							local ok, bN = _pc(bs.getconnections, bL)
							if not ok or type(bN) ~= "table" then
								return 0
							end
							local bO = S.Hooks.DisabledConnections[bM or "default"]
							if not bO then
								bO = {}
								S.Hooks.DisabledConnections[bM or "default"] = bO
							end
							local bP = 0
							for _, bQ in _ip(bN) do
								if bQ then
									local bR = _F
									_pc(function()
										if type(bQ.Disable) == "function" then
											bQ:Disable()
											bR = _T
										elseif type(bQ.Disconnect) == "function" then
											bQ:Disconnect()
											bR = _T
										end
									end)
									if bR then
										_tin(bO, bQ)
										bP = bP + 1
									end
								end
							end
							return bP
						end
						function bh.EnableSignalBucket(bL)
							local bM = S.Hooks.DisabledConnections[bL or "default"]
							if type(bM) ~= "table" then
								return 0
							end
							local bN = 0
							for _, bO in _ip(bM) do
								_pc(function()
									if type(bO.Enable) == "function" then
										bO:Enable()
										bN = bN + 1
									end
								end)
							end
							table.clear(bM)
							return bN
						end
						function bh.SuppressScriptContextErrors()
							if not aV("HookErrSuppress", _T) then
								return _F
							end
							local bL = 0
							if by then
								local bM, bN = _pc(function()
									return by.Error
								end)
								if bM and bN then
									bL = bL + bh.DisableSignalConnections(bN, "ScriptContextError")
								end
							end
							if bx then
								_pc(function()
									if not S.Hooks.Installed.GuiServiceGuard then
										S.Hooks.Installed.GuiServiceGuard = _T
										if _tf(bx.ErrorMessageChanged) == "RBXScriptSignal" then
											bl(
												"GuiServiceErrWatch",
												bx.ErrorMessageChanged:Connect(function()
													local bM, bN = _pc(function()
														return bx:GetErrorMessage()
													end)
													if bM and type(bN) == "string" and #bN > 0 then
														bK("GuiServiceError", bN)
													end
												end)
											)
										end
									end
								end)
							end
							if bz and bz.MessageOut and not S.Hooks.Installed.LogServiceFilter then
								S.Hooks.Installed.LogServiceFilter = _T
								bl(
									"LogServiceErrWatch",
									bz.MessageOut:Connect(function(bM, bN)
										if bN == Enum.MessageType.MessageError then
											if
												type(bM) == "string"
												and bM:find("KatalystHub", 1, _T)
												and not bM:find("zero script stopped", 1, _T)
											then
												bK("ScriptError", bM)
											end
										end
									end)
								)
							end
							if not S.Hooks.Installed.ErrCharHook and a9 then
								S.Hooks.Installed.ErrCharHook = _T
								bl(
									"ErrSuppressCharAdded",
									a9.CharacterAdded:Connect(function()
										_tkw(0.5)
										if by and aV("HookErrSuppress", _T) then
											local bM, bN = _pc(function()
												return by.Error
											end)
											if bM and bN then
												bh.DisableSignalConnections(bN, "ScriptContextError")
											end
										end
									end)
								)
							end
							return bL > 0
						end
						function bh.SuppressPartTouch(bL)
							if _tf(bL) ~= "Instance" then
								return _F
							end
							if S.Hooks.DisabledTouchParts[bL] then
								return _T
							end
							local bM = {}
							if type(bs.getconnections) == "function" then
								local bN, bO = _pc(function()
									return bs.getconnections(bL.Touched)
								end)
								if bN and type(bO) == "table" then
									for _, bP in _ip(bO) do
										_pc(function()
											if type(bP.Disable) == "function" then
												bP:Disable()
											elseif type(bP.Disconnect) == "function" then
												bP:Disconnect()
											end
										end)
										_tin(bM, bP)
									end
								end
							end
							for _, bN in _ip(bL:GetChildren()) do
								if bN:IsA("TouchTransmitter") then
									_pc(function()
										bN.Parent = nil
									end)
								end
							end
							S.Hooks.DisabledTouchParts[bL] = bM
							return _T
						end
						function bh.RestoreAllPartTouch()
							for bL, bM in _pr(S.Hooks.DisabledTouchParts) do
								if type(bM) == "table" then
									for _, bN in _ip(bM) do
										_pc(function()
											if type(bN.Enable) == "function" then
												bN:Enable()
											end
										end)
									end
								end
								S.Hooks.DisabledTouchParts[bL] = nil
							end
						end
						local bL = {
							"Cooldown",
							"SwingCooldown",
							"AttackCooldown",
							"SwingSpeed",
							"AttackSpeed",
							"Windup",
							"Endlag",
							"StaminaCost",
							"RollCooldown",
							"PostureDamage",
							"Damage",
							"Range",
							"Spread",
							"MaxSpread",
							"MinSpread",
							"Recoil",
							"CameraRecoil",
							"Kickback",
							"FireRate",
							"ReloadTime",
							"ProjectileSpeed",
						}
						local function bM(bN)
							if type(bN) ~= "table" then
								return _F
							end
							if
								_rg(bN, "SwingCooldown") ~= nil
								or _rg(bN, "AttackCooldown") ~= nil
								or _rg(bN, "SwingSpeed") ~= nil
							then
								return _T
							end
							if
								_rg(bN, "Windup") ~= nil
								or _rg(bN, "Endlag") ~= nil
								or _rg(bN, "StaminaCost") ~= nil
							then
								return _T
							end
							if _rg(bN, "RollCooldown") ~= nil or _rg(bN, "PostureDamage") ~= nil then
								return _T
							end
							if _rg(bN, "Spread") ~= nil or _rg(bN, "Recoil") ~= nil or _rg(bN, "FireRate") ~= nil then
								return _T
							end
							return _F
						end
						function bh.ScanCombatGC(bN)
							if type(bs.getgc) ~= "function" then
								return 0
							end
							local bO = br()
							if not bN and (bO - (S.Hooks.LastGCScanAt or 0)) < 2.5 then
								return #S.Hooks.WeaponStatsCache
							end
							S.Hooks.LastGCScanAt = bO
							local ok, bP = _pc(bs.getgc, _T)
							if not ok or type(bP) ~= "table" then
								return 0
							end
							local bQ = {}
							for _, bR in _ip(S.Hooks.WeaponStatsCache) do
								bQ[bR] = _T
							end
							for _, bR in _ip(bP) do
								if type(bR) == "table" and not bQ[bR] then
									local bS, bT = _pc(bM, bR)
									if bS and bT then
										bQ[bR] = _T
										_tin(S.Hooks.WeaponStatsCache, bR)
										local bU = {}
										for _, k in _ip(bL) do
											local v = _rg(bR, k)
											if type(v) == "number" then
												bU[k] = v
											end
										end
										S.Hooks.WeaponOrigStats[bR] = bU
									end
								end
							end
							return #S.Hooks.WeaponStatsCache
						end
						function bh.RestoreGCWeaponStats()
							for bN, bO in _pr(S.Hooks.WeaponOrigStats) do
								if type(bN) == "table" and type(bO) == "table" then
									for k, v in _pr(bO) do
										_pc(function()
											_rs(bN, k, v)
										end)
									end
								end
							end
						end
						function bh.InstallNamecallHook()
							if S.Hooks.Installed.Namecall then
								return _T
							end
							if type(bs.hookmetamethod) ~= "function" or type(bs.getnamecallmethod) ~= "function" then
								return _F
							end
							local bN = bs.checkcaller
							local bO = bs.getnamecallmethod
							local bP = bs.newcclosure
							local bQ
							local bR, bS = _pc(
								bs.hookmetamethod,
								game,
								"__namecall",
								bP(function(self, ...)
									local bT = _ts(bO() or "")
									local bU = _slw(bT)
									local bV = bN()
									if not bV and self == a9 and bU == "kick" then
										if aV("AntiKick", _F) then
											bK("AntiKick", "Blocked LocalPlayer:Kick")
											bq("Anti Kick", "Blocked a kick", 3)
											return nil
										end
									end
									if (bU == "fireserver" or bU == "invokeserver") and _tf(self) == "Instance" then
										if S.Remotes.LogEnabled then
											local bW = _sl("#", ...)
											_tin(
												S.Remotes.History,
												{
													time = br(),
													direction = bV and "HOOK_SELF" or "HOOK_GAME",
													name = self.Name,
													fullName = self:GetFullName(),
													argCount = bW,
												}
											)
											if #S.Remotes.History > 200 then
												_trm(S.Remotes.History, 1)
											end
										end
										if
											not bV
											and aV("CombatSilentAim", _F)
											and bi
											and type(bi.ShouldRedirectRemote) == "function"
										then
											if bi.ShouldRedirectRemote(self) then
												local bW, bX = bi.GetSilentTargetPos()
												if bW then
													local bY = table.pack(...)
													local bZ = bi.RewriteTrajectoryArgs(bY, bW, bX)
													if bZ then
														return bQ(self, table.unpack(bY, 1, bY.n))
													end
												end
											end
										end
									end
									if not bV and self == a8 and bU == "raycast" then
										if
											aV("CombatSilentAim", _F)
											and bi
											and type(bi.GetSilentTargetPos) == "function"
										then
											local bW = bi.GetSilentTargetPos()
											local bX = _sl(1, ...)
											local bY = _sl(2, ...)
											local bZ = _sl(3, ...)
											if bW and _tf(bX) == "Vector3" and _tf(bY) == "Vector3" then
												local b0 = bW - bX
												if b0.Magnitude > 0.001 then
													local b1 = _mx(bY.Magnitude, b0.Magnitude + 4)
													return bQ(self, bX, b0.Unit * b1, bZ)
												end
											end
										end
									end
									return bQ(self, ...)
								end)
							)
							if bR and type(bS) == "function" then
								bQ = bS
								S.Hooks.Originals.__namecall = bS
								S.Hooks.Installed.Namecall = _T
								bK("Namecall", "Installed __namecall metamethod hook")
								return _T
							end
							return _F
						end
						function bh.InstallIndexHooks()
							if S.Hooks.Installed.NewIndex and S.Hooks.Installed.Index then
								return _T
							end
							if type(bs.hookmetamethod) ~= "function" then
								return _F
							end
							local bN = bs.checkcaller
							local bO = bs.newcclosure
							local bP = _F
							if not S.Hooks.Installed.Index then
								local bQ
								local bR, bS = _pc(
									bs.hookmetamethod,
									game,
									"__index",
									bO(function(self, bT)
										if not bN() and _tf(self) == "Instance" then
											if bT == "CFrame" and aV("CombatCFrameSpoof", _F) then
												local bU = a9 and a9.Character
												local bV = bU and bU:FindFirstChildOfClass("Humanoid")
												local bW = bU and bU:FindFirstChild("HumanoidRootPart")
												if
													bW
													and self == bW
													and bV
													and bV.Health > 0
													and _tf(S.Hooks.SpoofedCFrame) == "CFrame"
												then
													return S.Hooks.SpoofedCFrame
												end
											elseif
												bT == "WalkSpeed" and (aV("WalkSpeedEnabled", _F) or aV("AntiStun", _F))
											then
												local bU = a9 and a9.Character
												local bV = bU and bU:FindFirstChildOfClass("Humanoid")
												if bV and self == bV then
													return 16
												end
											end
										end
										return bQ(self, bT)
									end)
								)
								if bR and type(bS) == "function" then
									bQ = bS
									S.Hooks.Originals.__index = bS
									S.Hooks.Installed.Index = _T
									bP = _T
									bK("Index", "Installed __index spoof guard hook")
								end
							end
							if not S.Hooks.Installed.NewIndex then
								local bQ
								local bR, bS = _pc(
									bs.hookmetamethod,
									game,
									"__newindex",
									bO(function(self, bT, bU)
										if not bN() and _tf(self) == "Instance" then
											local bV = a8 and a8.CurrentCamera
											if
												bV
												and self == bV
												and bT == "FieldOfView"
												and aV("CombatCustomFOV", _F)
											then
												local bW = _tn(aV("CombatFOVValue", 70)) or 70
												return bQ(self, bT, bW)
											end
											if
												a8
												and self == a8
												and bT == "FallenPartsDestroyHeight"
												and aV("AntiVoid", _F)
											then
												return bQ(self, bT, -1e9)
											end
											if bT == "WalkSpeed" and (aV("AntiStun", _F) or aV("NoSlow", _F)) then
												local bW = a9 and a9.Character
												if
													bW
													and self:IsDescendantOf(bW)
													and type(bU) == "number"
													and bU < 16
												then
													return bQ(self, bT, 16)
												end
											end
										end
										return bQ(self, bT, bU)
									end)
								)
								if bR and type(bS) == "function" then
									bQ = bS
									S.Hooks.Originals.__newindex = bS
									S.Hooks.Installed.NewIndex = _T
									bP = _T
									bK("NewIndex", "Installed __newindex metamethod hook")
								end
							end
							return bP or (S.Hooks.Installed.NewIndex == _T and S.Hooks.Installed.Index == _T)
						end
						function bh.HookFunctionSafe(bN, bO, bP)
							if type(bN) ~= "function" or type(bO) ~= "function" then
								return _F
							end
							if type(bs.hookfunction) ~= "function" then
								return _F
							end
							if bP and S.Hooks.Installed[bP] then
								return _T
							end
							local bQ
							local bR = bs.newcclosure(bO(function(...)
								return bQ(...)
							end))
							local ok, bS = _pc(bs.hookfunction, bN, bR)
							if ok and type(bS) == "function" then
								bQ = bS
								if bP then
									S.Hooks.Originals[bP] = { target = bN, orig = bS }
									S.Hooks.Installed[bP] = _T
								end
								return _T
							end
							return _F
						end
						function bh.HookRequireWeaponPatches()
							if S.Hooks.Installed.RequireHook then
								return _T
							end
							local bN = _rg(_G, "require")
							if type(bN) ~= "function" or type(bs.hookfunction) ~= "function" then
								return _F
							end
							return bh.HookFunctionSafe(bN, function(bO)
								return function(bP, ...)
									local bQ = bO(bP, ...)
									if _tf(bP) == "Instance" and type(bQ) == "table" then
										local bR = _slw(bP.Name)
										if
											bR:find("weapon")
											or bR:find("combat")
											or bR:find("sword")
											or bR:find("bow")
											or bR:find("gun")
											or bR:find("staff")
											or bR:find("roll")
											or bR:find("stamina")
											or bR:find("style")
										then
											if bM(bQ) then
												if not S.Hooks.WeaponOrigStats[bQ] then
													local bS = {}
													for _, k in _ip(bL) do
														local v = _rg(bQ, k)
														if type(v) == "number" then
															bS[k] = v
														end
													end
													S.Hooks.WeaponOrigStats[bQ] = bS
													_tin(S.Hooks.WeaponStatsCache, bQ)
												end
												if bi and type(bi.ApplyTableWeaponMods) == "function" then
													_pc(bi.ApplyTableWeaponMods, bQ)
												end
											end
										end
									end
									return bQ
								end
							end, "RequireHook")
						end
						function bh.RestoreAllHooks()
							bh.RestoreGCWeaponStats()
							bh.RestoreAllPartTouch()
							bh.EnableSignalBucket("ScriptContextError")
							if type(bs.restorefunction) == "function" then
								for _, bN in _pr(S.Hooks.Originals) do
									if type(bN) == "table" and type(bN.target) == "function" then
										_pc(bs.restorefunction, bN.target)
									end
								end
							end
							if type(bs.hookmetamethod) == "function" then
								if type(S.Hooks.Originals.__namecall) == "function" then
									_pc(bs.hookmetamethod, game, "__namecall", S.Hooks.Originals.__namecall)
								end
								if type(S.Hooks.Originals.__index) == "function" then
									_pc(bs.hookmetamethod, game, "__index", S.Hooks.Originals.__index)
								end
								if type(S.Hooks.Originals.__newindex) == "function" then
									_pc(bs.hookmetamethod, game, "__newindex", S.Hooks.Originals.__newindex)
								end
							end
							S.Hooks.SpoofedCFrame = nil
							table.clear(S.Hooks.Installed)
							bK("Restore", "Restored all hooks and GC mutations")
						end
						function bh.EnsureBaseHooks()
							bh.SuppressScriptContextErrors()
							bh.InstallNamecallHook()
							bh.InstallIndexHooks()
							bh.HookRequireWeaponPatches()
						end
					end
					local bK
					local bL
					local bM
					local bN
					local bO
					do
						S.Combat.LockedTarget = nil
						S.Combat.CurrentTarget = nil
						S.Combat.LastM1At = 0
						S.Combat.LastCritAt = 0
						S.Combat.LastParryAt = 0
						S.Combat.LastDodgeAt = 0
						S.Combat.LastSemiGodAt = 0
						S.Combat.LastCritStep = 0
						S.Combat.SavedFov = nil
						S.Combat.FovCircle = nil
						S.Combat.TargetDot = nil
						S.Combat.TargetLine = nil
						S.Combat.OrigToolProps = S.Combat.OrigToolProps or {}
						S.Combat.OrigHitboxes = S.Combat.OrigHitboxes or {}
						S.Combat.ParryAnimSeen = S.Combat.ParryAnimSeen or {}
						local bP = {
							"slash",
							"swing",
							"shoot",
							"fire",
							"bow",
							"arrow",
							"projectile",
							"bullet",
							"cast",
							"spell",
							"hit",
							"attack",
							"throw",
						}
						bK = function()
							if not a8 then
								return nil
							end
							return a8.CurrentCamera
						end
						bL = function()
							if not a9 then
								return nil
							end
							local bQ = a9.Character
							if bQ and bQ.Parent then
								return bQ
							end
							return nil
						end
						bM = function(bQ)
							local bR = bQ or bL()
							if not bR then
								return nil
							end
							return bR:FindFirstChild("HumanoidRootPart")
								or bR.PrimaryPart
								or bR:FindFirstChildWhichIsA("BasePart")
						end
						bN = function(bQ)
							local bR = bQ or bL()
							if not bR then
								return nil
							end
							return bR:FindFirstChildOfClass("Humanoid") or bR:FindFirstChild("Humanoid")
						end
						bO = function()
							if a3 and type(a3.GetMouseLocation) == "function" then
								local ok, bQ = _pc(a3.GetMouseLocation, a3)
								if ok and _tf(bQ) == "Vector2" then
									return bQ
								end
							end
							local bQ = bK()
							if bQ then
								return bQ.ViewportSize * 0.5
							end
							return _v2(640, 360)
						end
						local function bQ(bR, bS)
							if not bR then
								return nil
							end
							if bS == "Head" then
								return bR:FindFirstChild("Head") or bM(bR)
							elseif bS == "UpperTorso" then
								return bR:FindFirstChild("UpperTorso") or bR:FindFirstChild("Torso") or bM(bR)
							elseif bS == "Nearest" then
								local bT = bK()
								local bU = nil
								local bV = math.huge
								if bT then
									for _, bW in _ip(bR:GetChildren()) do
										if bW:IsA("BasePart") then
											local d = (bW.Position - bT.CFrame.Position).Magnitude
											if d < bV then
												bV = d
												bU = bW
											end
										end
									end
								end
								return bU or bM(bR)
							end
							return bM(bR)
						end
						local function bR(bS)
							if _tf(bS) ~= "Instance" or not bS.Parent then
								return _F
							end
							local bT = bN(bS)
							local bU = bM(bS)
							if not bT or not bU or bT.Health <= 0 then
								return _F
							end
							return _T
						end
						bi._isAliveModel = bR
						local function bS(bT)
							if not bT or not a9 then
								return _F
							end
							if a9.Team ~= nil and bT.Team ~= nil and a9.Team == bT.Team then
								return _T
							end
							return _F
						end
						local function bT(bU)
							local bV = bK()
							if not bV or _tf(bU) ~= "Vector3" then
								return nil, _F
							end
							local ok, bW, bX = _pc(bV.WorldToViewportPoint, bV, bU)
							if not ok then
								return nil, _F
							end
							return _v2(bW.X, bW.Y), bX and bW.Z > 0
						end
						local function bU(bV, bW, bX)
							if not a8 or not bX then
								return _T
							end
							local bY = bL()
							local bZ = _RP.new()
							bZ.FilterType = Enum.RaycastFilterType.Exclude
							local b0 = {}
							if bY then
								_tin(b0, bY)
							end
							bZ.FilterDescendantsInstances = b0
							local b1 = bX.Position - bV
							if b1.Magnitude < 0.05 then
								return _T
							end
							local b2 = a8:Raycast(bV, b1, bZ)
							if not b2 then
								return _T
							end
							if b2.Instance and bW and b2.Instance:IsDescendantOf(bW) then
								return _T
							end
							return _F
						end
						function bi.CollectPilgrammedMobs()
							if type(aO.collectMobs) == "function" then
								local ok, bV = _pc(aO.collectMobs)
								if ok and type(bV) == "table" then
									return bV
								end
							end
							local bV = {}
							local bW = a8 and a8:FindFirstChild("Mobs")
							if not bW then
								return bV
							end
							for _, bX in _ip(bW:GetChildren()) do
								for _, bY in _ip(bX:GetChildren()) do
									if bY:IsA("Model") and bY:GetAttribute("Friendly") ~= _T and bR(bY) then
										_tin(bV, bY)
									end
								end
								if bX:IsA("Model") and bX:GetAttribute("Friendly") ~= _T and bR(bX) then
									_tin(bV, bX)
								end
							end
							return bV
						end
						function bi.GetTargetCandidates()
							local bV = {}
							local bW = bL()
							local bX = _ts(aV("CombatTargetMode", "Mobs"))
							local bY = aV("CombatTeamCheck", _T)
							if bX == "Players" or bX == "All" then
								if aY then
									for _, bZ in _ip(aY:GetPlayers()) do
										if bZ ~= a9 and bZ.Character and bZ.Character ~= bW then
											if not bY or not bS(bZ) then
												if bR(bZ.Character) then
													_tin(bV, { model = bZ.Character, player = bZ, isPlayer = _T })
												end
											end
										end
									end
								end
							end
							if bX == "Mobs" or bX == "All" then
								local bZ = _ts(aV("MobSelect", "Nearest Mob"))
								for _, b0 in _ip(bi.CollectPilgrammedMobs()) do
									if b0 ~= bW then
										local b1 = bH.GetMobAttributeLabel(b0)
										if bZ == "" or bZ == "Nearest Mob" or b1 == bZ then
											_tin(bV, { model = b0, player = nil, isPlayer = _F })
										end
									end
								end
							end
							return bV
						end
						function bi.PredictTargetPosition(bV, bW)
							if not bV or not bV:IsA("BasePart") then
								return nil
							end
							local bX = bV.Position
							if not aV("CombatAimPredict", _T) then
								return bX
							end
							local bY = bV.AssemblyLinearVelocity
							local bZ = _mx(_tn(aV("CombatProjectileSpeed", 450)) or 450, 40)
							local b0 = _tf(bW) == "Vector3" and (bX - bW).Magnitude or 0
							local b1 = (b0 / bZ) + (bs.GetPingSeconds() * 0.5)
							return bX + bY * _mc(b1, 0, 0.75)
						end
						function bi.GetBestTarget(bV)
							local bW = bK()
							local bX = bM()
							if not bW then
								return nil
							end
							local bY = bW.CFrame.Position
							local bZ = bO()
							local b0 = _tn(aV("CombatFOVRadius", 160)) or 160
							local b1 = _tn(aV("CombatMaxRange", 1200)) or 1200
							local b2 = _ts(aV("CombatAimPart", "HumanoidRootPart"))
							local b3 = aV("CombatWallCheck", _F)
							local b4 = aV("CombatTargetLock", _F)
							if b4 and S.Combat.LockedTarget and S.Combat.LockedTarget.model then
								local b5 = S.Combat.LockedTarget
								if bR(b5.model) then
									local lp = bQ(b5.model, b2)
									if lp then
										local b6 = bX and (lp.Position - bX.Position).Magnitude
											or (lp.Position - bY).Magnitude
										if b6 <= b1 and (not b3 or bU(bY, b5.model, lp)) then
											local b7, b8 = bT(lp.Position)
											if b8 and b7 then
												local b9 = (b7 - bZ).Magnitude
												if not bV or b9 <= (b0 * 1.45) then
													return b5.model, lp, b7, b9, b6
												end
											end
										end
									end
								end
								S.Combat.LockedTarget = nil
							end
							local b5, b6, b7, b8, b9 = nil, nil, nil, math.huge, math.huge
							for _, b_ in _ip(bi.GetTargetCandidates()) do
								local ca = bQ(b_.model, b2)
								if ca then
									local cc = bX and (ca.Position - bX.Position).Magnitude
										or (ca.Position - bY).Magnitude
									if cc <= b1 then
										local ce, cg = bT(ca.Position)
										if cg and ce then
											local ch = (ce - bZ).Magnitude
											if (not bV or ch <= b0) and ch < b8 then
												if not b3 or bU(bY, b_.model, ca) then
													b5 = b_
													b6 = ca
													b7 = ce
													b8 = ch
													b9 = cc
												end
											end
										end
									end
								end
							end
							if b5 and b4 then
								S.Combat.LockedTarget = b5
							end
							if b5 then
								return b5.model, b6, b7, b8, b9
							end
							return nil
						end
						function bi.EnsureDrawingObjects()
							local bV = bs.Drawing
							if type(bV) ~= "table" and type(bV) ~= "userdata" then
								return _F
							end
							if not S.Combat.FovCircle then
								local ok, bW = _pc(bV.new, "Circle")
								if ok and bW then
									_pc(function()
										bW.Visible = _F
										bW.Filled = _F
										bW.NumSides = 64
										bW.Thickness = 1.5
										bW.Transparency = 0.85
										bW.Radius = _tn(aV("CombatFOVRadius", 160)) or 160
										bW.Color = aV("CombatFOVColor", _cr(0, 210, 255))
									end)
									S.Combat.FovCircle = bW
								end
							end
							if not S.Combat.TargetDot then
								local ok, bW = _pc(bV.new, "Circle")
								if ok and bW then
									_pc(function()
										bW.Visible = _F
										bW.Filled = _T
										bW.NumSides = 16
										bW.Radius = 4
										bW.Transparency = 0.9
										bW.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetDot = bW
								end
							end
							if not S.Combat.TargetLine then
								local ok, bW = _pc(bV.new, "Line")
								if ok and bW then
									_pc(function()
										bW.Visible = _F
										bW.Thickness = 1.2
										bW.Transparency = 0.7
										bW.Color = _cr(255, 85, 85)
									end)
									S.Combat.TargetLine = bW
								end
							end
							return S.Combat.FovCircle ~= nil
						end
						function bi.DestroyDrawingObjects()
							for _, bV in _ip({ "FovCircle", "TargetDot", "TargetLine" }) do
								local bW = S.Combat[bV]
								if bW then
									_pc(function()
										bW.Visible = _F
									end)
									_pc(function()
										bW:Remove()
									end)
									S.Combat[bV] = nil
								end
							end
						end
						local function bV()
							local bW = _ts(aV("CombatAimKey", "RightMouse"))
							if bW == "Always" then
								return _T
							end
							if not a3 then
								return _F
							end
							if bW == "RightMouse" then
								local ok, bX = _pc(a3.IsMouseButtonPressed, a3, Enum.UserInputType.MouseButton2)
								return ok and bX == _T
							elseif bW == "KeyE" then
								local ok, bX = _pc(a3.IsKeyDown, a3, Enum.KeyCode.E)
								return ok and bX == _T
							elseif bW == "KeyQ" then
								local ok, bX = _pc(a3.IsKeyDown, a3, Enum.KeyCode.Q)
								return ok and bX == _T
							end
							return _F
						end
						function bi.UpdateFovAndAimRender(dt)
							if S.Unloaded then
								return
							end
							local bW = bK()
							if not bW then
								return
							end
							if aV("CombatCustomFOV", _F) then
								local bX = _tn(aV("CombatFOVValue", 70)) or 70
								if S.Combat.SavedFov == nil then
									S.Combat.SavedFov = bW.FieldOfView
								end
								if _ma(bW.FieldOfView - bX) > 0.05 then
									bW.FieldOfView = bX
								end
							elseif S.Combat.SavedFov ~= nil then
								bW.FieldOfView = S.Combat.SavedFov
								S.Combat.SavedFov = nil
							end
							local bX = aV("CombatShowFOV", _F)
							local bY = aV("CombatAimAssist", _F)
							local bZ = aV("CombatSilentAim", _F)
							local b0 = bO()
							local b1 = _tn(aV("CombatFOVRadius", 160)) or 160
							local b2 = aV("CombatFOVColor", _cr(0, 210, 255))
							local b3, b4, b5 = nil, nil, nil
							if bX or bY or bZ then
								b3, b4, b5 = bi.GetBestTarget(_T)
							end
							S.Combat.CurrentTarget = b3
							if bX or b4 then
								if bi.EnsureDrawingObjects() then
									if S.Combat.FovCircle then
										_pc(function()
											S.Combat.FovCircle.Visible = bX and not S.Unloaded
											S.Combat.FovCircle.Position = b0
											S.Combat.FovCircle.Radius = b1
											if _tf(b2) == "Color3" then
												S.Combat.FovCircle.Color = b2
											end
										end)
									end
									local b6 = (bY or bZ) and b4 ~= nil and b5 ~= nil
									if S.Combat.TargetDot then
										_pc(function()
											S.Combat.TargetDot.Visible = b6
											if b6 and b5 then
												S.Combat.TargetDot.Position = b5
											end
										end)
									end
									if S.Combat.TargetLine then
										_pc(function()
											S.Combat.TargetLine.Visible = b6 and aV("CombatShowSnapline", _F)
											if b6 and b5 then
												S.Combat.TargetLine.From = b0
												S.Combat.TargetLine.To = b5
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
							if bY and b4 and bV() then
								local b6 = bi.PredictTargetPosition(b4, bW.CFrame.Position)
								if b6 then
									local b7 = _CF.lookAt(bW.CFrame.Position, b6)
									local b8 = _mc(_tn(aV("CombatAimSmooth", 0.35)) or 0.35, 0.02, 1.0)
									local b9 = _mc(b8 * _mx((dt or 0.016) * 60, 0.5), 0.02, 1.0)
									bW.CFrame = bW.CFrame:Lerp(b7, b9)
								end
							end
						end
						function bi.ShouldRedirectRemote(bW)
							if _tf(bW) ~= "Instance" then
								return _F
							end
							local bX = _slw(bW.Name)
							for _, bY in _ip(bP) do
								if bX:find(bY, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bi.GetSilentTargetPos()
							local bW = _tn(aV("CombatSilentHitChance", 100)) or 100
							if bW < 100 and math.random(1, 100) > bW then
								return nil, nil
							end
							local bX = bK()
							local bY = bX and bX.CFrame.Position or nil
							local bZ, b0 = bi.GetBestTarget(_T)
							if not bZ or not b0 then
								return nil, nil
							end
							local b1 = bi.PredictTargetPosition(b0, bY)
							return b1, b0
						end
						function bi.RewriteTrajectoryArgs(bW, bX, bY)
							if type(bW) ~= "table" or _tf(bX) ~= "Vector3" then
								return _F
							end
							local bZ = _F
							local b0 = bK()
							local b1 = b0 and b0.CFrame.Position or bX
							for i = 1, bW.n do
								local v = bW[i]
								local tv = _tf(v)
								if tv == "Vector3" then
									if v.Magnitude <= 1.05 and b0 then
										local b2 = bX - b1
										if b2.Magnitude > 0.001 then
											bW[i] = b2.Unit
											bZ = _T
										end
									else
										bW[i] = bX
										bZ = _T
									end
								elseif tv == "CFrame" then
									bW[i] = _CF.lookAt(v.Position, bX)
									bZ = _T
								elseif tv == "table" then
									for k, b2 in _pr(v) do
										local lk = _slw(_ts(k))
										if
											_tf(b2) == "Vector3"
											and (
												lk:find("hit")
												or lk:find("pos")
												or lk:find("aim")
												or lk:find("target")
											)
										then
											v[k] = bX
											bZ = _T
										elseif
											_tf(b2) == "CFrame" and (lk:find("hit") or lk:find("cf") or lk:find("aim"))
										then
											v[k] = _CF.lookAt(b2.Position, bX)
											bZ = _T
										elseif
											_tf(b2) == "Instance"
											and bY
											and (lk:find("part") or lk:find("target"))
										then
											v[k] = bY
											bZ = _T
										end
									end
								end
							end
							return bZ
						end
					end
					do
						local bP = {
							"swing",
							"slash",
							"heavy",
							"crit",
							"lunge",
							"strike",
							"slam",
							"bite",
							"claw",
							"thrust",
							"stab",
							"cast",
							"attack",
							"windup",
							"uppercut",
							"spin",
							"smash",
							"shot",
						}
						local bQ = {
							"slow",
							"stun",
							"freeze",
							"root",
							"paraly",
							"bind",
							"snare",
							"ragdoll",
							"daze",
							"knockdown",
							"shock",
						}
						function bi.EnsureWeaponEquipped()
							if type(aO.equipSelectedWeapon) == "function" then
								local ok, bR = _pc(aO.equipSelectedWeapon)
								if ok and bR then
									return bR
								end
							end
							local bR = bL()
							local bS = bN(bR)
							if not bR or not bS then
								return nil
							end
							local bT = _ts(aV("WeaponSelect", ""))
							if #bT > 0 then
								local eq = bR:FindFirstChild(bT)
								if eq and eq:IsA("Tool") then
									return eq
								end
								local bU = a9 and a9:FindFirstChild("Backpack")
								local bV = bU and bU:FindFirstChild(bT)
								if bV and bV:IsA("Tool") then
									_pc(bS.EquipTool, bS, bV)
									return bV
								end
							end
							return bR:FindFirstChildOfClass("Tool")
						end
						function bi.TriggerSlashStep(bR)
							local bS = bL() and bL():FindFirstChildOfClass("Tool")
							if not bS and aV("AutoEquip", _F) then
								bS = bi.EnsureWeaponEquipped()
							end
							if not bS then
								return _F
							end
							return bg.FireToolSlash(bR or 1, bS)
						end
						function bi.ApplyTableWeaponMods(bR)
							if type(bR) ~= "table" then
								return _F
							end
							local bS = S.Hooks.WeaponOrigStats[bR]
							if not bS then
								return _F
							end
							local bT = aV("CombatFastSwing", _F)
							local bU = _mc(_tn(aV("CombatSwingScale", 0.35)) or 0.35, 0.05, 1.0)
							local bV = aV("NoRollCooldown", _F)
							local bW = aV("CombatInfStamina", _F)
							local bX = aV("CombatNoSpread", _F)
							local bY = aV("CombatNoRecoil", _F)
							for _, k in _ip({ "Cooldown", "SwingCooldown", "AttackCooldown", "Windup", "Endlag", "FireRate" }) do
								if bS[k] ~= nil then
									_rs(bR, k, bT and _mx(bS[k] * bU, 0.01) or bS[k])
								end
							end
							for _, k in _ip({ "SwingSpeed", "AttackSpeed" }) do
								if bS[k] ~= nil then
									_rs(bR, k, bT and (bS[k] / _mx(bU, 0.1)) or bS[k])
								end
							end
							if bS.RollCooldown ~= nil then
								_rs(bR, "RollCooldown", bV and 0 or bS.RollCooldown)
							end
							if bS.StaminaCost ~= nil then
								_rs(bR, "StaminaCost", bW and 0 or bS.StaminaCost)
							end
							for _, k in _ip({ "Spread", "MaxSpread", "MinSpread" }) do
								if bS[k] ~= nil then
									_rs(bR, k, bX and 0 or bS[k])
								end
							end
							for _, k in _ip({ "Recoil", "CameraRecoil", "Kickback" }) do
								if bS[k] ~= nil then
									_rs(bR, k, bY and 0 or bS[k])
								end
							end
							return _T
						end
						function bi.SyncWeaponAndToolMods()
							local bR = aV("CombatFastSwing", _F)
							local bS = aV("CombatNoSpread", _F)
							local bT = aV("CombatNoRecoil", _F)
							local bU = aV("CombatInfStamina", _F)
							local bV = aV("NoRollCooldown", _F)
							if (bR or bS or bT or bU or bV) and aV("HookGCWeaponPatch", _T) then
								bh.ScanCombatGC(_F)
							end
							for _, bW in _ip(S.Hooks.WeaponStatsCache) do
								bi.ApplyTableWeaponMods(bW)
							end
							local bW = bL()
							if not bW then
								return
							end
							local bX = _mc(_tn(aV("CombatSwingScale", 0.35)) or 0.35, 0.05, 1.0)
							for _, bY in _ip(bW:GetChildren()) do
								if bY:IsA("Tool") then
									S.Combat.OrigToolProps[bY] = S.Combat.OrigToolProps[bY] or {}
									local bZ = S.Combat.OrigToolProps[bY]
									for _, b0 in _ip({ "Cooldown", "SwingCooldown", "AttackCooldown", "Windup", "Endlag" }) do
										local b1 = bY:GetAttribute(b0)
										if type(b1) == "number" then
											if bZ[b0] == nil then
												bZ[b0] = b1
											end
											bY:SetAttribute(b0, bR and _mx(bZ[b0] * bX, 0.01) or bZ[b0])
										end
									end
									for _, b0 in _ip(bY:GetDescendants()) do
										if b0:IsA("NumberValue") or b0:IsA("IntValue") then
											local ln = _slw(b0.Name)
											if bZ[b0] == nil then
												bZ[b0] = b0.Value
											end
											if
												bR
												and (
													ln:find("cooldown")
													or ln:find("windup")
													or ln:find("endlag")
													or ln:find("delay")
												)
											then
												b0.Value = _mx(bZ[b0] * bX, 0.01)
											elseif bS and ln:find("spread") then
												b0.Value = 0
											elseif bT and ln:find("recoil") then
												b0.Value = 0
											elseif bU and ln:find("stamina") then
												b0.Value = 0
											elseif not bR and not bS and not bT and not bU then
												b0.Value = bZ[b0]
											end
										end
									end
								end
							end
						end
						function bi.UpdateHitboxExpander()
							local bR = aV("CombatHitboxExpand", _F)
							local bS = _mc(_tn(aV("CombatHitboxSize", 10)) or 10, 2, 40)
							local bT = _mc(_tn(aV("CombatHitboxTransparency", 0.7)) or 0.7, 0, 1)
							if not bR then
								for bU, bV in _pr(S.Combat.OrigHitboxes) do
									if bU and bU.Parent then
										_pc(function()
											bU.Size = bV.size
											bU.Transparency = bV.transparency
											bU.CanCollide = bV.canCollide
										end)
									end
									S.Combat.OrigHitboxes[bU] = nil
								end
								return
							end
							for _, bU in _ip(bi.CollectPilgrammedMobs()) do
								local bV = bM(bU)
								if bV and bV:IsA("BasePart") then
									if S.Combat.OrigHitboxes[bV] == nil then
										S.Combat.OrigHitboxes[bV] = {
											size = bV.Size,
											transparency = bV.Transparency,
											canCollide = bV.CanCollide,
										}
									end
									_pc(function()
										bV.Size = _vn(bS, bS, bS)
										bV.Transparency = bT
										bV.CanCollide = _F
									end)
								end
							end
						end
						function bi.IsAttackingAnimation(bR)
							if not bR then
								return _F
							end
							local bS = ""
							_pc(function()
								bS = bR.Name or ""
								if bR.Animation and bR.Animation.Name then
									bS = bS .. " " .. bR.Animation.Name
								end
							end)
							local bT = _slw(bS)
							for _, kw in _ip(bP) do
								if bT:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						function bi.TriggerParryOrBlock(bR)
							local bS = br()
							if bR then
								if (bS - (S.Combat.LastDodgeAt or 0)) < 0.16 then
									return _F
								end
								S.Combat.LastDodgeAt = bS
								if not bg.Fire("Roll") and not bg.Fire("Dodge") then
									bs.SafeTapKey(Enum.KeyCode.Q, 0.05)
								end
								return _T
							end
							if (bS - (S.Combat.LastParryAt or 0)) < 0.12 then
								return _F
							end
							S.Combat.LastParryAt = bS
							if not bg.Fire("Parry") then
								if not bg.Fire("Block", _T) then
									bs.SafeTapKey(Enum.KeyCode.F, 0.06)
								else
									_tkd(0.18, function()
										if not S.Unloaded then
											bg.Fire("Block", _F)
										end
									end)
								end
							end
							return _T
						end
						local bR = bi._isAliveModel
							or function(bS)
								if _tf(bS) ~= "Instance" or not bS.Parent then
									return _F
								end
								local bT = bN(bS)
								local bU = bM(bS)
								return bT ~= nil and bU ~= nil and bT.Health > 0
							end
						function bi.StepAutoParryAndDefense()
							local bS = aV("CombatAutoParry", _F)
							local bT = aV("CombatAutoBlock", _F)
							local bU = aV("CombatAutoDodge", _F)
							if not bS and not bT and not bU then
								return
							end
							local bV = bM()
							if not bV then
								return
							end
							local bW = _tn(aV("CombatParryRange", 22)) or 22
							local bX = _mc(_tn(aV("CombatParryDelay", 0.05)) or 0.05, 0, 0.45)
							local bY = bi.CollectPilgrammedMobs()
							if aY then
								for _, bZ in _ip(aY:GetPlayers()) do
									if bZ ~= a9 and bZ.Character and bR(bZ.Character) then
										_tin(bY, bZ.Character)
									end
								end
							end
							local bZ = _F
							for _, b0 in _ip(bY) do
								local b1 = bM(b0)
								local b2 = bN(b0)
								if b1 and b2 and (b1.Position - bV.Position).Magnitude <= bW then
									local b3 = b2:FindFirstChildOfClass("Animator") or b2
									local b4, b5 = _pc(b3.GetPlayingAnimationTracks, b3)
									if b4 and type(b5) == "table" then
										for _, b6 in _ip(b5) do
											if bi.IsAttackingAnimation(b6) then
												bZ = _T
												local b7 = S.Combat.ParryAnimSeen[b6] or 0
												if (br() - b7) > 0.35 then
													S.Combat.ParryAnimSeen[b6] = br()
													if bX > 0 then
														_tkd(bX, function()
															if not S.Unloaded then
																if bU then
																	bi.TriggerParryOrBlock(_T)
																elseif bS then
																	bi.TriggerParryOrBlock(_F)
																end
															end
														end)
													else
														if bU then
															bi.TriggerParryOrBlock(_T)
														elseif bS then
															bi.TriggerParryOrBlock(_F)
														end
													end
												end
												break
											end
										end
									end
								end
							end
							if bT then
								if bZ then
									bg.Fire("Block", _T)
								else
									bg.Fire("Block", _F)
								end
							end
						end
						function bi.StepStaminaAndPosture()
							local bS = bL()
							if not bS then
								return
							end
							local bT = aV("CombatInfStamina", _F)
							local bU = aV("CombatNoPostureBreak", _F)
							if bT then
								for _, bV in _ip({ "Stamina", "Energy", "Mana" }) do
									local bW = bS:GetAttribute(bV)
									local bX = bS:GetAttribute("Max" .. bV)
									if type(bW) == "number" then
										bS:SetAttribute(bV, type(bX) == "number" and bX or 100)
									end
								end
								for _, bV in _ip(bS:GetChildren()) do
									if bV:IsA("NumberValue") or bV:IsA("IntValue") then
										local ln = _slw(bV.Name)
										if ln == "stamina" or ln == "energy" or ln == "mana" then
											local bW = bS:FindFirstChild("Max" .. bV.Name)
											bV.Value = (bW and (bW:IsA("NumberValue") or bW:IsA("IntValue"))) and bW.Value
												or 100
										end
									end
								end
							end
							if bU then
								for _, bV in _ip({ "Posture", "PostureRatio", "GuardDamage", "Stagger" }) do
									if bS:GetAttribute(bV) ~= nil then
										bS:SetAttribute(bV, 0)
									end
								end
								if bS:GetAttribute("GuardBroken") == _T then
									bS:SetAttribute("GuardBroken", _F)
								end
								local bV = bS:FindFirstChild("Posture")
								if bV and (bV:IsA("NumberValue") or bV:IsA("IntValue")) then
									bV.Value = 0
								end
							end
						end
						function bi.StepAntiStunAndKnockback()
							local bS = bL()
							if not bS then
								return
							end
							local bT = bM(bS)
							local bU = bN(bS)
							if bT and bU and bU.Health > 0 then
								S.Hooks.SpoofedCFrame = bT.CFrame
							end
							if aV("AntiStun", _F) or aV("NoSlow", _F) then
								local bV = bS:FindFirstChild("Status")
								if bV then
									for _, bW in _ip(bV:GetChildren()) do
										local bX = _slw(bW.Name)
										for _, bY in _ip(bQ) do
											if bX:find(bY, 1, _T) then
												_pc(bW.Destroy, bW)
												break
											end
										end
									end
								end
								for _, bW in _ip({
									"Stunned",
									"Slowed",
									"Frozen",
									"Rooted",
									"Ragdolled",
									"CantMove",
									"NoAttack",
								}) do
									if bS:GetAttribute(bW) == _T then
										bS:SetAttribute(bW, _F)
									end
								end
								if bU and bU.WalkSpeed > 0 and bU.WalkSpeed < 16 and not aV("WalkSpeedEnabled", _F) then
									bU.WalkSpeed = 16
								end
							end
							if aV("NoRollCooldown", _F) then
								local cd = bS:FindFirstChild("ClientCooldown")
								if cd then
									_pc(cd.Destroy, cd)
								end
								if not bS:FindFirstChild("FreeRoll") then
									local bv = _iw("BoolValue")
									bv.Name = "FreeRoll"
									bv.Value = _T
									bv.Parent = bS
								end
								if bT then
									for _, bV in _ip(bT:GetChildren()) do
										if bV.Name == "RollForce" or bV.Name == "FktgDmpag" then
											_pc(bV.Destroy, bV)
										end
									end
								end
							end
							if aV("RemoveKnockback", _F) and bT then
								for _, bV in _ip(bT:GetChildren()) do
									if
										(
											bV:IsA("BodyVelocity")
											or bV:IsA("BodyPosition")
											or bV:IsA("LinearVelocity")
											or bV:IsA("AlignPosition")
											or bV:IsA("VectorForce")
										)
										and bV.Name ~= "WaterForce"
										and bV.Name ~= "_ZeroFly"
										and bV.Name ~= "IjggddeMdyhn"
									then
										_pc(bV.Destroy, bV)
									end
								end
							end
						end
						function bi.StepWeaponTimingAndFace()
							local bS = br()
							local bT = bL()
							if not bT then
								return
							end
							local bU = bM(bT)
							local bV = bN(bT)
							if
								aV("CombatAutoFaceTarget", _F)
								and bU
								and (aV("AutoM1", _F) or aV("AutoCrit", _F) or aV("CombatRapidFire", _F))
							then
								local bW = S.Combat.CurrentTarget
								if not bW or not bR(bW) then
									local bX = bi.CollectPilgrammedMobs()
									local bY = math.huge
									for _, m in _ip(bX) do
										local mp = bM(m)
										if mp then
											local d = (mp.Position - bU.Position).Magnitude
											if d < bY and d <= 65 then
												bY = d
												bW = m
											end
										end
									end
								end
								local bX = bW and bM(bW)
								if bX then
									local bY = _vn(bX.Position.X, bU.Position.Y, bX.Position.Z)
									if (bY - bU.Position).Magnitude > 0.1 then
										bU.CFrame = _CF.lookAt(bU.Position, bY)
									end
								end
							end
							if aV("CombatRapidFire", _F) then
								local bW = _mc(_tn(aV("CombatRapidDelay", 0.09)) or 0.09, 0.03, 0.5)
								if (bS - (S.Combat.LastM1At or 0)) >= bW then
									local bX = a3 and _pc(a3.IsMouseButtonPressed, a3, Enum.UserInputType.MouseButton1)
									if
										(bX and a3:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))
										or aV("AutoM1", _F)
									then
										S.Combat.LastM1At = bS
										if aV("CombatComboCycle", _F) then
											S.Combat.LastCritStep = (S.Combat.LastCritStep % 3) + 1
											bi.TriggerSlashStep(S.Combat.LastCritStep == 3 and 2 or 1)
										else
											bi.TriggerSlashStep(1)
										end
									end
								end
							end
							if aV("AnimSpeedEnabled", _F) and bV then
								local bW = _tn(aV("AnimSpeedVal", 1.5)) or 1.5
								local bX = bV:FindFirstChildOfClass("Animator")
								if bX then
									for _, bY in _ip(bX:GetPlayingAnimationTracks()) do
										if _ma(bY.Speed - bW) > 0.05 then
											_pc(bY.AdjustSpeed, bY, bW)
										end
									end
								end
							end
							bi.SyncWeaponAndToolMods()
							bi.UpdateHitboxExpander()
						end
						function bi.StepAll()
							if S.Unloaded then
								return
							end
							bi.StepAntiStunAndKnockback()
							bi.StepStaminaAndPosture()
							bi.StepAutoParryAndDefense()
							bi.StepWeaponTimingAndFace()
						end
					end
					do
						local bP = { "HumanoidRootPart", "Head", "UpperTorso", "Nearest" }
						local bQ = { "RightMouse", "Always", "KeyE", "KeyQ" }
						if a_ then
							if bn("CombatFastSwing") then
								local bR = a_:AddGroupbox("Timing, Parry & Resources", "zap")
								bR:AddToggle("CombatFastSwing", {
									Text = "Fast Swing / No Endlag",
									Description = "Scales weapon cooldowns, windup and endlag via GC/Tool patch",
									Default = _F,
									Callback = function(bS)
										aS.CombatFastSwing = bS
										bi.SyncWeaponAndToolMods()
									end,
								})
								if bn("CombatSwingScale") then
									bR:AddSlider("CombatSwingScale", {
										Text = "Swing Cooldown Scale",
										Default = 0.35,
										Min = 0.05,
										Max = 1.0,
										Decimals = 2,
										Callback = function(bS)
											aS.CombatSwingScale = _tn(bS) or 0.35
											bi.SyncWeaponAndToolMods()
										end,
									})
								end
								if bn("CombatRapidFire") then
									bR:AddToggle("CombatRapidFire", {
										Text = "Rapid M1 / Hold LMB",
										Description = "Fires Slash steps rapidly while holding LMB or Auto M1",
										Default = _F,
										Callback = function(bS)
											aS.CombatRapidFire = bS
										end,
									})
								end
								if bn("CombatRapidDelay") then
									bR:AddSlider("CombatRapidDelay", {
										Text = "Rapid Slash Delay (s)",
										Default = 0.09,
										Min = 0.03,
										Max = 0.50,
										Decimals = 2,
										Callback = function(bS)
											aS.CombatRapidDelay = _tn(bS) or 0.09
										end,
									})
								end
								if bn("CombatComboCycle") then
									bR:AddToggle("CombatComboCycle", {
										Text = "Cycle Heavy Slash (Step 2)",
										Description = "Alternates primary Slash(1) and heavy Slash(2) during Rapid M1",
										Default = _F,
										Callback = function(bS)
											aS.CombatComboCycle = bS
										end,
									})
								end
								if bn("CombatAutoFaceTarget") then
									bR:AddToggle("CombatAutoFaceTarget", {
										Text = "Auto Face Target",
										Description = "Rotates character toward nearby mob while swinging",
										Default = _F,
										Callback = function(bS)
											aS.CombatAutoFaceTarget = bS
										end,
									})
								end
								if bn("CombatAutoParry") then
									bR:AddToggle("CombatAutoParry", {
										Text = "Auto Parry",
										Description = "Parries nearby enemy attack animations automatically",
										Default = _F,
										Callback = function(bS)
											aS.CombatAutoParry = bS
										end,
									})
								end
								if bn("CombatAutoBlock") then
									bR:AddToggle("CombatAutoBlock", {
										Text = "Auto Block",
										Description = "Holds Block while nearby enemies are winding up attacks",
										Default = _F,
										Callback = function(bS)
											aS.CombatAutoBlock = bS
											if not bS then
												bg.Fire("Block", _F)
											end
										end,
									})
								end
								if bn("CombatAutoDodge") then
									bR:AddToggle("CombatAutoDodge", {
										Text = "Auto Dodge (Roll)",
										Description = "Fires Roll iframes when a nearby enemy starts an attack",
										Default = _F,
										Callback = function(bS)
											aS.CombatAutoDodge = bS
										end,
									})
								end
								if bn("CombatParryRange") then
									bR:AddSlider("CombatParryRange", {
										Text = "Parry / Dodge Range",
										Default = 22,
										Min = 6,
										Max = 60,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatParryRange = _tn(bS) or 22
										end,
									})
								end
								if bn("CombatParryDelay") then
									bR:AddSlider("CombatParryDelay", {
										Text = "Parry Reaction Delay (s)",
										Default = 0.05,
										Min = 0.0,
										Max = 0.45,
										Decimals = 2,
										Callback = function(bS)
											aS.CombatParryDelay = _tn(bS) or 0.05
										end,
									})
								end
								if bn("CombatInfStamina") then
									bR:AddToggle("CombatInfStamina", {
										Text = "Infinite Stamina",
										Description = "Keeps stamina attributes and values topped off",
										Default = _F,
										Callback = function(bS)
											aS.CombatInfStamina = bS
											bi.SyncWeaponAndToolMods()
										end,
									})
								end
								if bn("CombatNoPostureBreak") then
									bR:AddToggle("CombatNoPostureBreak", {
										Text = "No Posture Break",
										Description = "Resets posture buildup and clears GuardBroken state",
										Default = _F,
										Callback = function(bS)
											aS.CombatNoPostureBreak = bS
										end,
									})
								end
								if bn("CombatHitboxExpand") then
									bR:AddToggle("CombatHitboxExpand", {
										Text = "Mob Hitbox Expander",
										Description = "Enlarges hostile mob HumanoidRootPart hitboxes",
										Default = _F,
										Callback = function(bS)
											aS.CombatHitboxExpand = bS
											bi.UpdateHitboxExpander()
										end,
									})
								end
								if bn("CombatHitboxSize") then
									bR:AddSlider("CombatHitboxSize", {
										Text = "Hitbox Size",
										Default = 10,
										Min = 2,
										Max = 40,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatHitboxSize = _tn(bS) or 10
										end,
									})
								end
							end
							if bn("CombatAimAssist") then
								local bR = a_:AddGroupbox("Aim Assist & Silent Trajectory", "crosshair")
								if bn("CombatTargetMode") then
									bR:AddDropdown("CombatTargetMode", {
										Text = "Target Mode",
										Values = { "Mobs", "Players", "All" },
										Default = "Mobs",
										Callback = function(bS)
											if type(bS) == "string" then
												aS.CombatTargetMode = bS
											end
										end,
									})
								end
								if bn("CombatAimPart") then
									bR:AddDropdown("CombatAimPart", {
										Text = "Aim Part",
										Values = bP,
										Default = "HumanoidRootPart",
										Callback = function(bS)
											if type(bS) == "string" then
												aS.CombatAimPart = bS
											end
										end,
									})
								end
								if bn("CombatAimKey") then
									bR:AddDropdown("CombatAimKey", {
										Text = "Aim Activation",
										Values = bQ,
										Default = "RightMouse",
										Callback = function(bS)
											if type(bS) == "string" then
												aS.CombatAimKey = bS
											end
										end,
									})
								end
								bR:AddToggle("CombatAimAssist", {
									Text = "Smooth Aim Assist",
									Description = "Tracks valid targets inside the FOV circle",
									Default = _F,
									Callback = function(bS)
										aS.CombatAimAssist = bS
										if not bS then
											S.Combat.LockedTarget = nil
										end
									end,
								})
								if bn("CombatTargetLock") then
									bR:AddToggle("CombatTargetLock", {
										Text = "Sticky Target Lock",
										Default = _F,
										Callback = function(bS)
											aS.CombatTargetLock = bS
											if not bS then
												S.Combat.LockedTarget = nil
											end
										end,
									})
								end
								if bn("CombatAimSmooth") then
									bR:AddSlider("CombatAimSmooth", {
										Text = "Aim Smoothness",
										Default = 0.35,
										Min = 0.05,
										Max = 1.0,
										Decimals = 2,
										Callback = function(bS)
											aS.CombatAimSmooth = _tn(bS) or 0.35
										end,
									})
								end
								if bn("CombatAimPredict") then
									bR:AddToggle("CombatAimPredict", {
										Text = "Velocity Prediction",
										Default = _T,
										Callback = function(bS)
											aS.CombatAimPredict = bS
										end,
									})
								end
								if bn("CombatProjectileSpeed") then
									bR:AddSlider("CombatProjectileSpeed", {
										Text = "Projectile Speed",
										Default = 450,
										Min = 80,
										Max = 2000,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatProjectileSpeed = _tn(bS) or 450
										end,
									})
								end
								if bn("CombatWallCheck") then
									bR:AddToggle("CombatWallCheck", {
										Text = "Wall Check",
										Default = _F,
										Callback = function(bS)
											aS.CombatWallCheck = bS
										end,
									})
								end
								if bn("CombatTeamCheck") then
									bR:AddToggle("CombatTeamCheck", {
										Text = "Team Check",
										Default = _T,
										Callback = function(bS)
											aS.CombatTeamCheck = bS
										end,
									})
								end
								if bn("CombatMaxRange") then
									bR:AddSlider("CombatMaxRange", {
										Text = "Max Target Range",
										Default = 1200,
										Min = 50,
										Max = 3500,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatMaxRange = _tn(bS) or 1200
										end,
									})
								end
								if bn("CombatShowFOV") then
									bR:AddToggle("CombatShowFOV", {
										Text = "Show FOV Circle",
										Default = _F,
										Callback = function(bS)
											aS.CombatShowFOV = bS
										end,
									})
								end
								if bn("CombatFOVRadius") then
									bR:AddSlider("CombatFOVRadius", {
										Text = "FOV Radius",
										Default = 160,
										Min = 30,
										Max = 600,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatFOVRadius = _tn(bS) or 160
										end,
									})
								end
								if bn("CombatFOVColor") then
									bR:AddColorPicker("CombatFOVColor", {
										Text = "FOV Color",
										Default = _cr(0, 210, 255),
										Callback = function(bS)
											aS.CombatFOVColor = bS
										end,
									})
								end
								if bn("CombatShowSnapline") then
									bR:AddToggle("CombatShowSnapline", {
										Text = "Target Snapline",
										Default = _F,
										Callback = function(bS)
											aS.CombatShowSnapline = bS
										end,
									})
								end
								if bn("CombatSilentAim") then
									bR:AddToggle("CombatSilentAim", {
										Text = "Silent Trajectory Assist",
										Description = "Redirects bow/gun/projectile raycasts and remotes via __namecall hook",
										Default = _F,
										Callback = function(bS)
											aS.CombatSilentAim = bS
											if bS then
												bh.EnsureBaseHooks()
											end
										end,
									})
								end
								if bn("CombatSilentHitChance") then
									bR:AddSlider("CombatSilentHitChance", {
										Text = "Silent Hit Chance %",
										Default = 100,
										Min = 10,
										Max = 100,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatSilentHitChance = _tn(bS) or 100
										end,
									})
								end
								if bn("CombatNoSpread") then
									bR:AddToggle("CombatNoSpread", {
										Text = "No Spread",
										Default = _F,
										Callback = function(bS)
											aS.CombatNoSpread = bS
											bi.SyncWeaponAndToolMods()
										end,
									})
								end
								if bn("CombatNoRecoil") then
									bR:AddToggle("CombatNoRecoil", {
										Text = "No Recoil",
										Default = _F,
										Callback = function(bS)
											aS.CombatNoRecoil = bS
											bi.SyncWeaponAndToolMods()
										end,
									})
								end
								if bn("CombatCustomFOV") then
									bR:AddToggle("CombatCustomFOV", {
										Text = "Custom Camera FOV",
										Default = _F,
										Callback = function(bS)
											aS.CombatCustomFOV = bS
										end,
									})
								end
								if bn("CombatFOVValue") then
									bR:AddSlider("CombatFOVValue", {
										Text = "Camera FOV",
										Default = 70,
										Min = 40,
										Max = 120,
										Decimals = 0,
										Callback = function(bS)
											aS.CombatFOVValue = _tn(bS) or 70
										end,
									})
								end
							end
						end
						if bf and bn("AntiKick") then
							local bR = bf:AddGroupbox("Hooks & Network Guard", "shield-check")
							bR:AddToggle("AntiKick", {
								Text = "Anti Kick",
								Description = "Blocks kicks the game does on your side",
								Default = _F,
								Callback = function(bS)
									aS.AntiKick = bS
									if bS then
										if type(bs.hookmetamethod) ~= "function" then
											bq("Anti Kick", "Your executor can't block kicks", 3)
										else
											bh.EnsureBaseHooks()
										end
									end
								end,
							})
							if bn("HookErrSuppress") then
								bR:AddToggle("HookErrSuppress", {
									Text = "Suppress Error Telemetry",
									Default = _T,
									Callback = function(bS)
										aS.HookErrSuppress = bS
										if bS then
											bh.SuppressScriptContextErrors()
										else
											bh.EnableSignalBucket("ScriptContextError")
										end
									end,
								})
							end
							if bn("HookRemoteSpy") then
								bR:AddToggle("HookRemoteSpy", {
									Text = "Log Remote Traffic",
									Default = _F,
									Callback = function(bS)
										S.Remotes.LogEnabled = bS
										if bS then
											bh.EnsureBaseHooks()
										end
									end,
								})
							end
							if bn("HookGCWeaponPatch") then
								bR:AddToggle("HookGCWeaponPatch", {
									Text = "GC Weapon Stat Scanner",
									Default = _T,
									Callback = function(bS)
										aS.HookGCWeaponPatch = bS
										if not bS then
											bh.RestoreGCWeaponStats()
										end
									end,
								})
							end
							if bn("CombatCFrameSpoof") then
								bR:AddToggle("CombatCFrameSpoof", {
									Text = "CFrame Read Spoof",
									Description = "Guards non-caller HRP.CFrame checks via __index hook",
									Default = _F,
									Callback = function(bS)
										aS.CombatCFrameSpoof = bS
										if bS then
											bh.EnsureBaseHooks()
										end
									end,
								})
							end
							bR:AddButton({
								Text = "Rescan Remotes & GC",
								Callback = function()
									bg.ScanRemotes()
									local n = bh.ScanCombatGC(_T)
									bq("Hooks", _sf("Scanned %d weapon tables", n), 2)
								end,
							})
							bR:AddButton({
								Text = "Restore All Hooks",
								Callback = function()
									bh.RestoreAllHooks()
									bq("Hooks", "Restored all active hooks", 2)
								end,
							})
						end
						bo("AntiStun", function(bR)
							if bR then
								bh.EnsureBaseHooks()
							end
						end)
						bo("WalkSpeedEnabled", function(bR)
							if bR then
								bh.EnsureBaseHooks()
							end
						end)
					end
					do
						bh.EnsureBaseHooks()
						_tin(S.StepHooks, {
							name = "Pilgrammed_CombatStep",
							fn = function()
								bi.StepAll()
							end,
						})
						_tin(S.RenderHooks, {
							name = "Pilgrammed_AimAndFovRender",
							fn = function(dt)
								bi.UpdateFovAndAimRender(dt)
							end,
						})
						_tin(S.UnloadHooks, function()
							bi.DestroyDrawingObjects()
							aS.CombatHitboxExpand = _F
							bi.UpdateHitboxExpander()
							local bP = a8 and a8.CurrentCamera
							if bP and S.Combat.SavedFov ~= nil then
								_pc(function()
									bP.FieldOfView = S.Combat.SavedFov
								end)
								S.Combat.SavedFov = nil
							end
							bH.CancelWalkTween()
							bJ.ApplyPotato(_F)
							bh.RestoreAllHooks()
							for bQ in _pr(bk) do
								bm(bQ)
							end
							bE:DoCleaning()
						end)
					end
				end
			end)()
			if type(aN) == "function" then
				aN(aM)
			end
		end
		do
			local aN = (function()
				return function(aO)
					if type(aO) ~= "table" then
						return
					end
					local aP = aO.Library
					local aQ = aO.Tabs or {}
					local S = aO.S or {}
					local aR = aO.State or S.State or {}
					local aS = aO.FarmTab or aQ.FarmTab
					local aT = aO.TeleportTab or aQ.TeleportTab
					if not aS or not aT then
						return
					end
					local aU = aO.Players or game:GetService("Players")
					local aV = aO.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aW = aO.RunService or game:GetService("RunService")
					local aX = aO.TweenService or game:GetService("TweenService")
					local aY = aO.HttpService or game:GetService("HttpService")
					local aZ = aO.TeleportService or game:GetService("TeleportService")
					local a0 = aO.LocalPlayer or aU.LocalPlayer
					local a1 = aO.safeCall
						or function(a2, fn, ...)
							local ok, a3 = _pc(fn, ...)
							if not ok then
								warn("[KatalystHub:Pilgrammed] " .. _ts(a2) .. ": " .. _ts(a3))
							end
							return ok, a3
						end
					S.StepHooks = S.StepHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.Connections = S.Connections or {}
					local a2 = "KatalystHub/pilgrammed_waypoints.json"
					local a3 = "KatalystHub/pilgrammed_fish_spot.json"
					local a4 = {
						Version = "2.0.0",
						State = {
							TravelMode = "Instant",
							GlideSpeed = 140,
							TravelOffsetY = 4,
							NoclipDuringTravel = _T,
							TravelStatus = "Idle",
							ZoneTPSelect = aR.ZoneTPSelect or "",
							BossSpawnSelect = "Landfill (LorcanTrigger)",
							AutoRiftNotify = _F,
							NpcFilterMode = "All",
							NpcSearchQuery = "",
							WaypointName = "",
							WaypointSelect = "",
							FollowPlayer = _F,
							SpectatePlayer = _F,
							FlingTarget = aR.FlingTarget or "",
							FlingActive = _F,
							MobFarmExt = _F,
							MobTargetMode = "Selected",
							MobPositionMode = "StaticOffset",
							MobOrbitRadius = 7,
							MobOrbitSpeed = 3.5,
							MobFarmRadius = 1500,
							MobAutoCombo = _T,
							MobAutoHeavy = _F,
							MobAutoSkill = _F,
							MobRollDodge = _F,
							MobLowHPRetreat = _F,
							MobRetreatPct = 25,
							MobStealthHover = _F,
							BossFarmExt = _F,
							OreFarmExt = _F,
							OreTypeFilter = "All",
							OreTravelMode = "Instant",
							OreCycleZones = _F,
							OreMineTimeout = 8,
							AutoHarvestExt = _F,
							HarvestFilter = "All",
							HarvestRadius = 1500,
							AutoDropMagnet = _F,
							DropMagnetRadius = 120,
							ChestFarmExt = _F,
							ChestFilter = "GoldOnly",
							ChestTravelMode = "Instant",
							ChestHopOnEmpty = _F,
							AutoFish = _F,
							FishRodSelect = "",
							FishCastDelay = 1.2,
							FishMaxWait = 16,
							FishAutoReel = _T,
							CraftStationSelect = "",
							QuestNpcSelect = "",
							AutoQuestInteract = _F,
							QuestInteractInterval = 1.5,
							AutoTradeAccept = _F,
						},
						_attachedButtons = {},
						_noclipSaved = {},
						_depletedNodes = {},
						_openedChests = {},
						_knownRifts = {},
						_waypoints = {},
						_savedFishCFrame = nil,
						_savedCameraSubject = nil,
						_travel = {
							active = _F,
							mode = "Instant",
							startPos = nil,
							targetPos = nil,
							targetObj = nil,
							offset = _vn(0, 4, 0),
							speed = 140,
							startClock = 0,
							duration = 0,
							tween = nil,
							onArrive = nil,
							lastEta = -1,
						},
						_runtime = {
							mobTick = 0,
							heavyStep = 0,
							heavyWait = 0,
							orbitAngle = 0,
							retreating = _F,
							oreTick = 0,
							oreStart = 0,
							activeOre = nil,
							harvestTick = 0,
							chestTick = 0,
							dropTick = 0,
							fishState = "Idle",
							fishClock = 0,
							questTick = 0,
							tradeTick = 0,
							followTick = 0,
							flingTick = 0,
							riftConn = nil,
						},
					}
					aO.FarmTeleportExt = a4
					local function a5(a6)
						local g = _rg(_G, a6)
						if g ~= nil then
							return g
						end
						local a7 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(a7) == "function" then
							local ok, a8 = _pc(a7)
							if ok and type(a8) == "table" then
								local v = _rg(a8, a6)
								if v ~= nil then
									return v
								end
							end
						end
						if type(getfenv) == "function" then
							local ok, a8 = _pc(getfenv, 0)
							if ok and type(a8) == "table" then
								local v = _rg(a8, a6)
								if v ~= nil then
									return v
								end
							end
						end
						return nil
					end
					local function a6(a7, a8, a9)
						if aP and type(aP.Notify) == "function" then
							_pc(
								aP.Notify,
								aP,
								{ Title = _ts(a7 or "Katalyst"), Description = _ts(a8 or ""), Time = _tn(a9) or 3 }
							)
						end
					end
					local function a7()
						if aO.getChar then
							return aO.getChar()
						end
						return a0 and a0.Character or nil
					end
					local function a8()
						if aO.getHRP then
							return aO.getHRP()
						end
						local a9 = a7()
						if not a9 then
							return nil
						end
						return a9:FindFirstChild("HumanoidRootPart") or a9.PrimaryPart
					end
					local function a9()
						if aO.getHum then
							return aO.getHum()
						end
						local a_ = a7()
						if not a_ then
							return nil
						end
						return a_:FindFirstChildOfClass("Humanoid")
					end
					local function a_()
						local ba = a7()
						local bc = a8()
						local bd = a9()
						if not ba or not bc or not bd then
							return _F
						end
						return bd.Health > 0
					end
					local function ba(bc)
						if aO.resolvePart then
							local bd = aO.resolvePart(bc)
							if bd then
								return bd
							end
						end
						if _tf(bc) ~= "Instance" then
							return nil
						end
						if bc:IsA("BasePart") then
							return bc
						end
						if bc:IsA("Model") then
							return bc.PrimaryPart
								or bc:FindFirstChild("HumanoidRootPart")
								or bc:FindFirstChildWhichIsA("BasePart", _T)
						end
						return bc:FindFirstChildWhichIsA("BasePart", _T)
					end
					local function bc(bd)
						local t = _tf(bd)
						if t == "Vector3" then
							return bd
						elseif t == "CFrame" then
							return bd.Position
						elseif t == "Instance" then
							if bd:IsA("BasePart") then
								return bd.Position
							elseif bd:IsA("Attachment") then
								return bd.WorldPosition
							elseif bd:IsA("Model") then
								local be = ba(bd)
								if be then
									return be.Position
								end
								local ok, bf = _pc(bd.GetPivot, bd)
								if ok and _tf(bf) == "CFrame" then
									return bf.Position
								end
							else
								local be = ba(bd)
								if be then
									return be.Position
								end
							end
						end
						return nil
					end
					local function bd(be, bf)
						if aO.findByPath then
							return aO.findByPath(be, bf)
						end
						local bg = be
						for _, bh in _ip(bf) do
							if not bg then
								return nil
							end
							bg = bg:FindFirstChild(bh)
						end
						return bg
					end
					local function be(bf)
						if aO.findRemote then
							local bg = aO.findRemote(bf)
							if bg then
								return bg
							end
						end
						local bg = aV:FindFirstChild("Remotes")
						if bg then
							local bh = bg:FindFirstChild(bf, _T)
							if bh then
								return bh
							end
						end
						local bh = aV:FindFirstChild(bf, _T)
						if bh and (bh:IsA("RemoteEvent") or bh:IsA("RemoteFunction")) then
							return bh
						end
						return nil
					end
					local function bf(bg, ...)
						local bh = be(bg)
						if bh and bh:IsA("RemoteEvent") then
							a1("Remote:" .. bg, bh.FireServer, bh, ...)
							return _T
						end
						return _F
					end
					local function bg(bh)
						if _tf(bh) ~= "Instance" then
							return _F
						end
						local bi = bh:IsA("ProximityPrompt") and bh or bh:FindFirstChildWhichIsA("ProximityPrompt", _T)
						if not bi or not bi.Enabled then
							return _F
						end
						local bj = a5("fireproximityprompt")
						if type(bj) == "function" then
							local ok = _pc(bj, bi)
							if ok then
								return _T
							end
						end
						if aO.firePrompt then
							local ok = _pc(aO.firePrompt, bi)
							if ok then
								return _T
							end
						end
						return _F
					end
					local function bh(bi)
						if _tf(bi) ~= "Instance" then
							return _F
						end
						local bj = bi:IsA("ClickDetector") and bi or bi:FindFirstChildWhichIsA("ClickDetector", _T)
						if not bj then
							return _F
						end
						local bk = a5("fireclickdetector")
						if type(bk) == "function" then
							local ok = _pc(bk, bj)
							return ok
						end
						return _F
					end
					local function bi(bj, bk)
						if _tf(bj) ~= "Instance" or _tf(bk) ~= "Instance" then
							return _F
						end
						if not bj:IsA("BasePart") or not bk:IsA("BasePart") then
							return _F
						end
						local bl = a5("firetouchinterest")
						if type(bl) ~= "function" then
							return _F
						end
						local bm = _pc(bl, bj, bk, 0)
						_tkw(0.08)
						local bn = _pc(bl, bj, bk, 1)
						return bm and bn
					end
					local function bj(bk)
						if bg(bk) then
							return _T
						end
						if bh(bk) then
							return _T
						end
						local bl = a8()
						local bm = ba(bk)
						if bl and bm then
							return bi(bl, bm)
						end
						return _F
					end
					local function bk(bl)
						if not aP then
							return _T
						end
						if aP.Options and aP.Options[bl] ~= nil then
							return _T
						end
						if aP.Toggles and aP.Toggles[bl] ~= nil then
							return _T
						end
						return _F
					end
					local function bl(bm, bn)
						if a4.State[bm] ~= nil then
							return a4.State[bm]
						end
						if aR[bm] ~= nil then
							return aR[bm]
						end
						if aO.getFlag then
							return aO.getFlag(bm, bn)
						end
						return bn
					end
					local function bm(bn, bo)
						if aP and aP.Options and aP.Options[bn] then
							local bq = aP.Options[bn]
							if type(bq.SetValues) == "function" then
								_pc(bq.SetValues, bq, bo)
							end
						end
					end
					local function bn(bo, bq, br)
						if bk(bq) then
							return nil
						end
						return bo:AddToggle(bq, br)
					end
					local function bo(bq, br, bs)
						if bk(br) then
							return nil
						end
						return bq:AddDropdown(br, bs)
					end
					local function bq(br, bs, bt)
						if bk(bs) then
							return nil
						end
						return br:AddSlider(bs, bt)
					end
					local function br(bs, bt, bu)
						if bk(bt) then
							return nil
						end
						return bs:AddInput(bt, bu)
					end
					local function bs(bt, bu, bw)
						if a4._attachedButtons[bu] then
							return nil
						end
						a4._attachedButtons[bu] = _T
						return bt:AddButton(bw)
					end
					local function bt(bu, bw, bx, by)
						if a4._attachedButtons[bw] then
							return nil
						end
						a4._attachedButtons[bw] = _T
						if type(bu.AddButtonRow) == "function" then
							return bu:AddButtonRow(bx, by)
						end
						bu:AddButton(bx)
						return bu:AddButton(by)
					end
					local function bu(bw)
						local bx = a5("isfile")
						local by = a5("readfile")
						if type(bx) ~= "function" or type(by) ~= "function" then
							return nil
						end
						local bz, bA = _pc(bx, bw)
						if not bz or not bA then
							return nil
						end
						local bB, bC = _pc(by, bw)
						if not bB or type(bC) ~= "string" then
							return nil
						end
						local bD, bE = _pc(aY.JSONDecode, aY, bC)
						if bD and type(bE) == "table" then
							return bE
						end
						return nil
					end
					local function bw(bx, by)
						local bz = a5("writefile")
						local bA = a5("makefolder")
						if type(bz) ~= "function" then
							return _F
						end
						if type(bA) == "function" then
							_pc(bA, "KatalystHub")
						end
						local bB, bC = _pc(aY.JSONEncode, aY, by)
						if not bB or type(bC) ~= "string" then
							return _F
						end
						local bD = _pc(bz, bx, bC)
						return bD
					end
					do
						local function bx()
							for by, bz in _pr(a4._noclipSaved) do
								if by and by.Parent then
									_pc(function()
										by.CanCollide = bz
									end)
								end
							end
							table.clear(a4._noclipSaved)
						end
						local function by()
							if not a4.State.NoclipDuringTravel then
								return
							end
							local bz = a7()
							if not bz then
								return
							end
							for _, bA in _ip(bz:GetDescendants()) do
								if bA:IsA("BasePart") then
									if a4._noclipSaved[bA] == nil then
										a4._noclipSaved[bA] = bA.CanCollide
									end
									bA.CanCollide = _F
								end
							end
						end
						function a4.CancelTravel(bz)
							local tr = a4._travel
							if tr.tween then
								_pc(function()
									tr.tween:Cancel()
								end)
								tr.tween = nil
							end
							tr.active = _F
							tr.targetObj = nil
							tr.onArrive = nil
							tr.lastEta = -1
							a4.State.TravelStatus = "Idle"
							bx()
							local bA = a8()
							if bA then
								bA.AssemblyLinearVelocity = _V3.zero
							end
							if not bz then
								a6("Traversal", "Travel cancelled", 2)
							end
						end
						function a4.IsTraveling()
							return a4._travel.active == _T
						end
						function a4.TeleportTo(bz, bA)
							local bB = a8()
							local bC = bc(bz)
							if not bB or not bC then
								return _F
							end
							local bD = bA or _vn(0, a4.State.TravelOffsetY or 4, 0)
							local bE = bB.CFrame.Rotation
							bB.AssemblyLinearVelocity = _V3.zero
							bB.CFrame = _cf(bC + bD) * bE
							return _T
						end
						function a4.GlideTo(bz, bA, bB, bC)
							local bD = a8()
							local bE = bc(bz)
							if not bD or not bE then
								return _F
							end
							a4.CancelTravel(_T)
							local bF = bB or _vn(0, a4.State.TravelOffsetY or 4, 0)
							local bG = _mx(20, _tn(bA) or a4.State.GlideSpeed or 140)
							local bH = bE + bF
							local bI = (bH - bD.Position).Magnitude
							if bI <= 6 then
								a4.TeleportTo(bH, _V3.zero)
								if type(bC) == "function" then
									a1("GlideArriveImmediate", bC)
								end
								return _T
							end
							local bJ = _mx(0.08, bI / bG)
							local tr = a4._travel
							tr.active = _T
							tr.mode = "Glide"
							tr.startPos = bD.Position
							tr.targetPos = bH
							tr.targetObj = _tf(bz) == "Instance" and bz or nil
							tr.offset = bF
							tr.speed = bG
							tr.startClock = os.clock()
							tr.duration = bJ
							tr.onArrive = bC
							tr.lastEta = math.ceil(bJ)
							a4.State.TravelStatus = _sf("Gliding (~%ds)", tr.lastEta)
							if bJ >= 2 then
								a6("Traversal", _sf("On the way, about %d seconds", tr.lastEta), 2)
							end
							return _T
						end
						function a4.TweenTo(bz, bA, bB, bC)
							local bD = a8()
							local bE = bc(bz)
							if not bD or not bE then
								return _F
							end
							a4.CancelTravel(_T)
							local bF = bB or _vn(0, a4.State.TravelOffsetY or 4, 0)
							local bG = _mx(20, _tn(bA) or a4.State.GlideSpeed or 140)
							local bH = bE + bF
							local bI = (bH - bD.Position).Magnitude
							if bI <= 6 then
								a4.TeleportTo(bH, _V3.zero)
								if type(bC) == "function" then
									a1("TweenArriveImmediate", bC)
								end
								return _T
							end
							local bJ = _mx(0.08, bI / bG)
							local bK = _cf(bH) * bD.CFrame.Rotation
							local tw = aX:Create(bD, _tw(bJ, Enum.EasingStyle.Linear), { CFrame = bK })
							local tr = a4._travel
							tr.active = _T
							tr.mode = "Tween"
							tr.startPos = bD.Position
							tr.targetPos = bH
							tr.targetObj = _tf(bz) == "Instance" and bz or nil
							tr.offset = bF
							tr.speed = bG
							tr.startClock = os.clock()
							tr.duration = bJ
							tr.tween = tw
							tr.onArrive = bC
							a4.State.TravelStatus = _sf("Tweening (~%ds)", math.ceil(bJ))
							by()
							tw.Completed:Once(function(bL)
								if tr.tween == tw then
									tr.tween = nil
									tr.active = _F
									a4.State.TravelStatus = "Idle"
									bx()
									local bM = a8()
									if bM then
										bM.AssemblyLinearVelocity = _V3.zero
									end
									if bL == Enum.PlaybackState.Completed and type(bC) == "function" then
										a1("TweenArrive", bC)
									end
								end
							end)
							tw:Play()
							return _T
						end
						function a4.TravelTo(bz, bA)
							local bB = type(bA) == "table" and bA or {}
							local bC = bB.Mode or a4.State.TravelMode or "Instant"
							local bD = bB.Offset or _vn(0, a4.State.TravelOffsetY or 4, 0)
							local bE = bB.Speed or a4.State.GlideSpeed or 140
							local bF = bB.OnArrive
							if bC == "Glide" then
								return a4.GlideTo(bz, bE, bD, bF)
							elseif bC == "Tween" then
								return a4.TweenTo(bz, bE, bD, bF)
							end
							local ok = a4.TeleportTo(bz, bD)
							if ok and type(bF) == "function" then
								a1("InstantArrive", bF)
							end
							return ok
						end
						local function bz()
							local tr = a4._travel
							if not tr.active then
								return
							end
							local bA = a8()
							if not bA or not bA.Parent then
								a4.CancelTravel(_T)
								return
							end
							by()
							bA.AssemblyLinearVelocity = _V3.zero
							if tr.mode == "Tween" then
								local bB = _mx(0, math.ceil(tr.duration - (os.clock() - tr.startClock)))
								a4.State.TravelStatus = _sf("Tweening (~%ds)", bB)
								return
							end
							if tr.targetObj and tr.targetObj.Parent then
								local bB = bc(tr.targetObj)
								if bB then
									tr.targetPos = bB + tr.offset
								end
							end
							local bB = os.clock() - tr.startClock
							local bC = _mn(bB / _mx(0.01, tr.duration), 1)
							local bD = bA.CFrame.Rotation
							local bE = tr.startPos:Lerp(tr.targetPos, bC)
							bA.CFrame = _cf(bE) * bD
							local bF = _mx(0, math.ceil(tr.duration * (1 - bC)))
							if bF ~= tr.lastEta then
								tr.lastEta = bF
								a4.State.TravelStatus = _sf("Gliding (~%ds)", bF)
							end
							if bC >= 1 then
								local cb = tr.onArrive
								tr.active = _F
								tr.targetObj = nil
								tr.onArrive = nil
								a4.State.TravelStatus = "Idle"
								bx()
								bA.AssemblyLinearVelocity = _V3.zero
								if type(cb) == "function" then
									a1("GlideArrive", cb)
								end
							end
						end
						_tin(S.StepHooks, { name = "FarmTeleportExt_Travel", fn = bz })
						_tin(S.UnloadHooks, function()
							a4.CancelTravel(_T)
							bx()
						end)
						local bA = aT:AddGroupbox("Safe Traversal & Glide", "navigation")
						bo(bA, "TravelMode", {
							Text = "Traversal Mode",
							Description = "How Teleport actions move you (Glide is safer at long distance)",
							Values = { "Instant", "Glide", "Tween" },
							Default = "Instant",
							Callback = function(bB)
								if type(bB) == "string" then
									a4.State.TravelMode = bB
								end
							end,
						})
						bq(bA, "GlideSpeed", {
							Text = "Glide / Tween Speed",
							Description = "Studs per second for Glide and Tween traversal",
							Default = 140,
							Min = 30,
							Max = 450,
							Decimals = 0,
							Callback = function(bB)
								a4.State.GlideSpeed = _tn(bB) or 140
							end,
						})
						bq(bA, "TravelOffsetY", {
							Text = "Landing Height Offset",
							Description = "Vertical stud offset applied on teleport arrival",
							Default = 4,
							Min = 0,
							Max = 20,
							Decimals = 0,
							Callback = function(bB)
								a4.State.TravelOffsetY = _tn(bB) or 4
							end,
						})
						bn(bA, "NoclipDuringTravel", {
							Text = "Noclip During Glide/Tween",
							Description = "Disables character collision while gliding through terrain",
							Default = _T,
							Callback = function(bB)
								a4.State.NoclipDuringTravel = bB == _T
								if not a4.State.NoclipDuringTravel then
									bx()
								end
							end,
						})
						bs(bA, "CancelTravelBtn", {
							Text = "Cancel Active Travel",
							Description = "Stops any running glide or tween immediately",
							Callback = function()
								a4.CancelTravel(_F)
							end,
						})
					end
					do
						local bx = {
							["Beach Portal"] = { "Map", "Beach", "Portal", "Portal" },
							["BossIsland Plate"] = { "Map", "BossIsland", "Plate" },
							["CloudWilds Orb"] = { "Map", "CloudWilds", "Orb", "Orb", "Core" },
							["Denest Plate"] = { "Map", "Denest", "Plate", "Plate" },
							["IceWorld Elevator"] = { "Map", "IceWorld", "Elevator" },
							["IceWorld Teleport"] = { "Map", "IceWorld", "Teleport" },
							["Landfill Elevator"] = { "Map", "Landfill", "BowlElevator", "Root" },
							["Landfill LorcanTrigger"] = { "Map", "Landfill", "LorcanTrigger" },
							["Monastery Elevator"] = { "Map", "Monastery", "Elevator" },
							["NorthSea Labyrinth"] = { "Map", "NorthSea", "Labyrinth", "EntranceTrigger" },
							["Prairie Hole"] = { "Map", "Prairie", "Hole", "Teleport" },
							["Sinister Sea Whirlpool"] = { "Map", "SinisterSea", "Whirlpool" },
							["TowerIsland Plate"] = { "Map", "TowerIsland", "Plate" },
						}
						local by = {
							["Landfill (LorcanTrigger)"] = {
								path = { "Map", "Landfill", "LorcanTrigger" },
								mode = "touch",
								desc = "Sets off the boss spawn at the Landfill",
							},
							["BossIsland Plate"] = {
								path = { "Map", "BossIsland", "Plate" },
								mode = "touch",
								desc = "BossIsland spawn plate",
							},
							["Denest Plate"] = {
								path = { "Map", "Denest", "Plate", "Plate" },
								mode = "touch",
								desc = "Denest boss plate",
							},
							["TowerIsland Plate"] = {
								path = { "Map", "TowerIsland", "Plate" },
								mode = "touch",
								desc = "TowerIsland boss plate",
							},
							["CloudWilds Orb"] = {
								path = { "Map", "CloudWilds", "Orb", "Orb", "Core" },
								mode = "prompt",
								desc = "CloudWilds orb trigger",
							},
							["Prairie Hole"] = {
								path = { "Map", "Prairie", "Hole", "Teleport" },
								mode = "touch",
								desc = "Prairie hole entrance",
							},
							["SinisterSea Whirlpool"] = {
								path = { "Map", "SinisterSea", "Whirlpool" },
								mode = "touch",
								desc = "SinisterSea whirlpool",
							},
							["NorthSea Labyrinth"] = {
								path = { "Map", "NorthSea", "Labyrinth", "EntranceTrigger" },
								mode = "touch",
								desc = "NorthSea Labyrinth entrance",
							},
						}
						local bz = {
							"Landfill (LorcanTrigger)",
							"BossIsland Plate",
							"Denest Plate",
							"TowerIsland Plate",
							"CloudWilds Orb",
							"Prairie Hole",
							"SinisterSea Whirlpool",
							"NorthSea Labyrinth",
						}
						local bA = { "Zones", "Regions", "Areas", "Spawns", "Waypoints", "Landmarks" }
						local function bB()
							local bC = {}
							local bD = {}
							for _, bE in _ip(bA) do
								local bF = workspace:FindFirstChild(bE)
								if bF then
									for _, bG in _ip(bF:GetChildren()) do
										if bG:IsA("BasePart") or bG:IsA("Model") then
											if not bC[bG.Name] then
												bC[bG.Name] = bG
												_tin(bD, bG.Name)
											end
										end
									end
								end
							end
							local bE = workspace:FindFirstChild("Map")
							if bE then
								for _, bF in _ip(bE:GetChildren()) do
									if bF:IsA("Folder") or bF:IsA("Model") then
										local bG = "Map: " .. bF.Name
										local bH = bF:FindFirstChild("Spawn")
											or bF:FindFirstChild("Center")
											or bF:FindFirstChild("Teleport")
											or bF:FindFirstChild("Portal")
											or bF:FindFirstChild("Plate")
											or ba(bF)
										if bH and not bC[bG] then
											bC[bG] = bH
											_tin(bD, bG)
										end
									elseif bF:IsA("BasePart") then
										local bG = "Map: " .. bF.Name
										if not bC[bG] then
											bC[bG] = bF
											_tin(bD, bG)
										end
									end
								end
							end
							for bF, bG in _pr(bx) do
								local bH = bd(workspace, bG)
								if bH and not bC[bF] then
									bC[bF] = bH
									_tin(bD, bF)
								end
							end
							table.sort(bD)
							return bD, bC
						end
						function a4.GetZoneNames()
							local bC = bB()
							return bC
						end
						function a4.TeleportToZone(bC)
							local bD = type(bC) == "string" and #bC > 0 and bC or bl("ZoneTPSelect", "")
							if type(bD) ~= "string" or #bD == 0 then
								a6("Zones", "Select a zone first", 3)
								return _F
							end
							local _, bE = bB()
							local bF = bE[bD]
							if not bF then
								for _, bG in _ip(bA) do
									local bH = workspace:FindFirstChild(bG)
									local bI = bH and bH:FindFirstChild(bD)
									if bI then
										bF = bI
										break
									end
								end
							end
							if not bF then
								a6("Zones", "Zone not found: " .. bD, 3)
								return _F
							end
							return a4.TravelTo(bF, { Offset = _vn(0, 6, 0) })
						end
						function a4.TeleportToRift(bC)
							local bD = type(bC) == "string" and #bC > 0 and bC or bl("RiftTPSelect", "")
							if type(bD) ~= "string" or #bD == 0 then
								a6("Rifts", "Select a rift first", 3)
								return _F
							end
							local bE = workspace:FindFirstChild(bD)
							if not bE then
								for _, bF in _ip(workspace:GetChildren()) do
									if bF:IsA("BasePart") and bF.Name:match("RiftSpawn") and bF.Name == bD then
										bE = bF
										break
									end
								end
							end
							if not bE then
								a6("Rifts", "Rift not found: " .. bD, 3)
								return _F
							end
							return a4.TravelTo(bE, { Offset = _vn(0, 5, 0) })
						end
						function a4.TeleportToNearestPainting()
							local bC = a8()
							local bD = workspace:FindFirstChild("Paintings")
							if not bC or not bD then
								a6("Paintings", "Paintings folder not found", 3)
								return _F
							end
							local bE, bF = nil, math.huge
							for _, bG in _ip(bD:GetChildren()) do
								local bH = ba(bG)
								if bH then
									local d = (bH.Position - bC.Position).Magnitude
									if d < bF then
										bF = d
										bE = bG
									end
								end
							end
							if not bE then
								a6("Paintings", "No painting found", 3)
								return _F
							end
							return a4.TravelTo(bE, { Offset = _vn(0, 4, 3) })
						end
						function a4.TriggerBossSpawn(bC, bD)
							local bE = type(bC) == "string" and #bC > 0 and bC or a4.State.BossSpawnSelect
							local bF = by[bE]
							if not bF then
								a6("Boss Spawn", "Unknown boss spawn: " .. _ts(bE), 3)
								return _F
							end
							local bG = bd(workspace, bF.path)
							if not bG then
								a6("Boss Spawn", "Trigger not found in Map: " .. bE, 3)
								return _F
							end
							local function bH()
								local bI = a8()
								local bJ = ba(bG)
								if bF.mode == "prompt" then
									if bg(bG) then
										a6("Boss Spawn", "Triggered " .. bE, 3)
										return _T
									end
								end
								if bI and bJ and bi(bI, bJ) then
									a6("Boss Spawn", "Triggered " .. bE, 3)
									return _T
								end
								if bj(bG) then
									a6("Boss Spawn", "Activated " .. bE, 3)
									return _T
								end
								a6("Boss Spawn", "Moved to " .. bE .. " (walk onto trigger if needed)", 3)
								return _F
							end
							if bD then
								return a4.TravelTo(bG, { Offset = _vn(0, 4, 0), OnArrive = bH })
							end
							return bH()
						end
						local function bC()
							if a4._runtime.riftConn then
								_pc(function()
									a4._runtime.riftConn:Disconnect()
								end)
								a4._runtime.riftConn = nil
							end
							if not a4.State.AutoRiftNotify then
								return
							end
							a4._runtime.riftConn = workspace.ChildAdded:Connect(function(bD)
								if S.Unloaded or not a4.State.AutoRiftNotify then
									return
								end
								if bD:IsA("BasePart") and bD.Name:match("RiftSpawn") then
									local bE = a8()
									local bF = bE and _sf(" (%dm away)", _mf((bD.Position - bE.Position).Magnitude))
										or ""
									a6("Rift Spawned", bD.Name .. bF, 5)
									if aO.getRiftNames then
										bm("RiftTPSelect", aO.getRiftNames())
									end
								end
							end)
						end
						_tin(S.UnloadHooks, function()
							a4.State.AutoRiftNotify = _F
							bC()
						end)
						local bD = aT:AddGroupbox("Zones, Boss Spawns & Missing TPs", "map")
						local bE = bB()
						bo(bD, "ZoneTPSelect", {
							Text = "Select Zone",
							Description = "The zone Teleport takes you to",
							Values = bE,
							Default = "",
							Callback = function(bF)
								if type(bF) == "string" then
									aR.ZoneTPSelect = bF
									a4.State.ZoneTPSelect = bF
								end
							end,
						})
						bt(bD, "ZoneTPButtons", {
							Text = "Teleport to Zone",
							Description = "Puts you in that zone",
							Callback = function()
								a4.TeleportToZone(a4.State.ZoneTPSelect)
							end,
						}, {
							Text = "Refresh Zones",
							Description = "Scans Workspace zones and map regions",
							Callback = function()
								local bF = bB()
								bm("ZoneTPSelect", bF)
								a6("Zones", _ts(#bF) .. " zone(s) found", 2)
							end,
						})
						bD:AddDivider()
						bs(bD, "TeleportSelectedRiftBtn", {
							Text = "Teleport to Selected Rift",
							Description = "Puts you on the rift picked in RiftTPSelect",
							Callback = function()
								a4.TeleportToRift(aR.RiftTPSelect)
							end,
						})
						bn(bD, "AutoRiftNotify", {
							Text = "Rift Spawn Alerts",
							Description = "Notifies and refreshes list when a new RiftSpawn appears",
							Default = _F,
							Callback = function(bF)
								a4.State.AutoRiftNotify = bF == _T
								bC()
							end,
						})
						bt(bD, "RefreshMirrorPaintingRow", {
							Text = "Refresh Mirrors",
							Callback = function()
								if aO.getContainerNames then
									local bF = aO.getContainerNames("Mirrors")
									bm("MirrorTPSelect", bF)
									a6("Mirrors", _ts(#bF) .. " mirror(s) found", 2)
								end
							end,
						}, {
							Text = "Refresh Paintings",
							Callback = function()
								if aO.getContainerNames then
									local bF = aO.getContainerNames("Paintings")
									bm("PaintingTPSelect", bF)
									a6("Paintings", _ts(#bF) .. " painting(s) found", 2)
								end
							end,
						})
						bs(bD, "NearestPaintingBtn", {
							Text = "Teleport to Nearest Painting",
							Callback = function()
								a4.TeleportToNearestPainting()
							end,
						})
						bD:AddDivider()
						bo(bD, "BossSpawnSelect", {
							Text = "Boss Spawn / Landmark",
							Description = "Boss spawn plates, orbs, whirlpools and Landfill trigger",
							Values = bz,
							Default = "Landfill (LorcanTrigger)",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.BossSpawnSelect = bF
								end
							end,
						})
						bt(bD, "BossSpawnActions", {
							Text = "Trigger Boss Spawn",
							Description = "Fires touch/prompt on the chosen boss trigger",
							Callback = function()
								a4.TriggerBossSpawn(a4.State.BossSpawnSelect, _F)
							end,
						}, {
							Text = "Travel & Trigger",
							Description = "Moves to the trigger and activates it",
							Callback = function()
								a4.TriggerBossSpawn(a4.State.BossSpawnSelect, _T)
							end,
						})
					end
					do
						local function bx(by)
							local bz = by.Name:lower()
							local bA = by:FindFirstChild("DialogClick", _T) ~= nil
							local bB = by:FindFirstChildWhichIsA("ProximityPrompt", _T) ~= nil
							local bC = bz:find("shop")
								or bz:find("merchant")
								or bz:find("vendor")
								or bz:find("blacksmith")
								or bz:find("smith")
								or bz:find("forge")
								or bz:find("armorer")
								or bz:find("trader")
								or bz:find("alchemist")
								or bz:find("inn")
							local bD = bz:find("quest")
								or bz:find("guild")
								or bz:find("captain")
								or bz:find("king")
								or bz:find("wizard")
								or bz:find("elder")
								or bz:find("mage")
								or bz:find("guide")
							if by:GetAttribute("Quest") ~= nil or by:FindFirstChild("Quest") then
								bD = _T
							end
							if by:GetAttribute("Shop") ~= nil or by:FindFirstChild("Shop") then
								bC = _T
							end
							return { hasDialog = bA, hasPrompt = bB, hasShop = bC == _T, hasQuest = bD == _T }
						end
						function a4.GetFilteredNpcNames(by, bz)
							local bA = workspace:FindFirstChild("NPCs")
							if not bA then
								return {}
							end
							local bB = by or a4.State.NpcFilterMode or "All"
							local q = type(bz) == "string" and bz:lower() or (a4.State.NpcSearchQuery or ""):lower()
							local bC = {}
							local bD = {}
							for _, bE in _ip(bA:GetChildren()) do
								if not bD[bE.Name] then
									local bF = bx(bE)
									local bG = (bB == "All")
										or (bB == "Dialogue" and bF.hasDialog)
										or (bB == "Quest" and bF.hasQuest)
										or (bB == "Shop & Forge" and bF.hasShop)
										or (bB == "Interactive" and bF.hasPrompt)
									local bH = (#q == 0) or (bE.Name:lower():find(q, 1, _T) ~= nil)
									if bG and bH then
										bD[bE.Name] = _T
										_tin(bC, bE.Name)
									end
								end
							end
							table.sort(bC)
							return bC
						end
						function a4.TeleportNearestNPC()
							local by = a8()
							local bz = workspace:FindFirstChild("NPCs")
							if not by or not bz then
								a6("NPCs", "NPCs folder not found", 3)
								return _F
							end
							local bA, bB = nil, math.huge
							for _, bC in _ip(bz:GetChildren()) do
								local bD = ba(bC)
								if bD then
									local d = (bD.Position - by.Position).Magnitude
									if d < bB then
										bB = d
										bA = bC
									end
								end
							end
							if not bA then
								a6("NPCs", "No NPC found", 3)
								return _F
							end
							a6("NPCs", "Moving to " .. bA.Name, 2)
							return a4.TravelTo(bA, { Offset = _vn(0, 2, 4) })
						end
						function a4.TriggerNearestPrompt(by)
							local bz = a8()
							if not bz then
								return _F
							end
							local bA = _tn(by) or 45
							local bB, bC = nil, bA
							for _, bD in _ip(workspace:GetDescendants()) do
								if bD:IsA("ProximityPrompt") and bD.Enabled then
									local bE = bc(bD.Parent)
									if bE then
										local d = (bE - bz.Position).Magnitude
										if d < bC then
											bC = d
											bB = bD
										end
									end
								end
							end
							if bB and bg(bB) then
								a6("Interact", "Triggered " .. (bB.ObjectText ~= "" and bB.ObjectText or bB.Name), 2)
								return _T
							end
							a6("Interact", "No enabled prompt within " .. _ts(bA) .. " studs", 2)
							return _F
						end
						local function by()
							local bz = bu(a2)
							if type(bz) == "table" then
								a4._waypoints = bz
							end
						end
						local function bz()
							local bA = {}
							for bB in _pr(a4._waypoints) do
								_tin(bA, bB)
							end
							table.sort(bA)
							return bA
						end
						function a4.SaveWaypoint(bA)
							local bB = a8()
							if not bB then
								a6("Waypoints", "No character found", 3)
								return _F
							end
							local bC = type(bA) == "string" and bA:match("^%s*(.-)%s*$") or ""
							if #bC == 0 then
								bC = "Spot_" .. os.date("%H_%M_%S")
							end
							a4._waypoints[bC] = {
								place = game.PlaceId,
								x = _mf(bB.Position.X * 100) / 100,
								y = _mf(bB.Position.Y * 100) / 100,
								z = _mf(bB.Position.Z * 100) / 100,
							}
							a4.State.WaypointSelect = bC
							bw(a2, a4._waypoints)
							bm("WaypointSelect", bz())
							a6(
								"Waypoints",
								_sf("Saved '%s' at %.0f, %.0f, %.0f", bC, bB.Position.X, bB.Position.Y, bB.Position.Z),
								3
							)
							return _T
						end
						function a4.TeleportWaypoint(bA)
							local bB = type(bA) == "string" and #bA > 0 and bA or a4.State.WaypointSelect
							local wp = a4._waypoints[bB]
							if not wp then
								a6("Waypoints", "Waypoint not found", 3)
								return _F
							end
							return a4.TravelTo(_vn(wp.x or 0, wp.y or 10, wp.z or 0), { Offset = _V3.zero })
						end
						function a4.DeleteWaypoint(bA)
							local bB = type(bA) == "string" and #bA > 0 and bA or a4.State.WaypointSelect
							if not a4._waypoints[bB] then
								a6("Waypoints", "Pick a waypoint first", 3)
								return _F
							end
							a4._waypoints[bB] = nil
							a4.State.WaypointSelect = ""
							bw(a2, a4._waypoints)
							bm("WaypointSelect", bz())
							a6("Waypoints", "Deleted '" .. bB .. "'", 2)
							return _T
						end
						by()
						local function bA(bB)
							if type(bB) ~= "string" then
								return nil
							end
							local q = bB:match("^%s*(.-)%s*$"):lower()
							if #q == 0 then
								return nil
							end
							local bC = aU:FindFirstChild(bB)
							if bC and bC ~= a0 then
								return bC
							end
							for _, bD in _ip(aU:GetPlayers()) do
								if bD ~= a0 then
									if bD.Name:lower() == q or bD.DisplayName:lower() == q then
										return bD
									end
								end
							end
							for _, bD in _ip(aU:GetPlayers()) do
								if bD ~= a0 then
									if bD.Name:lower():find(q, 1, _T) or bD.DisplayName:lower():find(q, 1, _T) then
										return bD
									end
								end
							end
							return nil
						end
						local function bB(bC)
							a4.State.SpectatePlayer = bC == _T
							local bD = workspace.CurrentCamera
							if not bD then
								return
							end
							if bC then
								local bE = bA(bl("PlayerTPSelect", ""))
								local bF = bE and bE.Character and bE.Character:FindFirstChildOfClass("Humanoid")
								if bF then
									if not a4._savedCameraSubject then
										a4._savedCameraSubject = bD.CameraSubject
									end
									bD.CameraSubject = bF
								else
									a4.State.SpectatePlayer = _F
									a6("Spectate", "Target player Humanoid not found", 3)
								end
							else
								local bE = a9()
								if bE then
									bD.CameraSubject = bE
								elseif a4._savedCameraSubject then
									bD.CameraSubject = a4._savedCameraSubject
								end
								a4._savedCameraSubject = nil
							end
						end
						local function bC()
							a4.State.FlingActive = _F
							local bD = a8()
							if bD then
								bD.AssemblyAngularVelocity = _V3.zero
								bD.AssemblyLinearVelocity = _V3.zero
								local bv = bD:FindFirstChild("_ZeroFlingSpin")
								if bv then
									bv:Destroy()
								end
							end
						end
						function a4.FlingPlayerOnce(bD)
							local bE = type(bD) == "string" and #bD > 0 and bD or a4.State.FlingTarget
							local bF = bA(bE)
							local bG = bF and bF.Character and bF.Character:FindFirstChild("HumanoidRootPart")
							local bH = a8()
							if not bG or not bH then
								a6("Fling", "Target player or local HRP not found", 3)
								return _F
							end
							local bI = bH.CFrame
							bH.CFrame = bG.CFrame
							bH.AssemblyAngularVelocity = _vn(0, 9000, 0)
							bH.AssemblyLinearVelocity = _vn(math.random(-80, 80), 320, math.random(-80, 80))
							_tkd(0.35, function()
								if S.Unloaded then
									return
								end
								local bJ = a8()
								if bJ and not a4.State.FlingActive then
									bJ.AssemblyAngularVelocity = _V3.zero
									bJ.AssemblyLinearVelocity = _V3.zero
									bJ.CFrame = bI
								end
							end)
							return _T
						end
						local function bD()
							local bE = os.clock()
							if a4.State.FollowPlayer and bE - a4._runtime.followTick >= 0.08 then
								a4._runtime.followTick = bE
								local bF = bA(bl("PlayerTPSelect", ""))
								local bG = bF and bF.Character and bF.Character:FindFirstChild("HumanoidRootPart")
								local bH = a8()
								if bG and bH then
									bH.AssemblyLinearVelocity = _V3.zero
									bH.CFrame = bG.CFrame * _cf(0, 0, 4.5)
								end
							end
							if a4.State.SpectatePlayer then
								local bF = workspace.CurrentCamera
								local bG = bA(bl("PlayerTPSelect", ""))
								local bH = bG and bG.Character and bG.Character:FindFirstChildOfClass("Humanoid")
								if bF and bH and bF.CameraSubject ~= bH then
									bF.CameraSubject = bH
								end
							end
							if a4.State.FlingActive and bE - a4._runtime.flingTick >= 0.05 then
								a4._runtime.flingTick = bE
								local bF = bA(a4.State.FlingTarget)
								local bG = bF and bF.Character and bF.Character:FindFirstChild("HumanoidRootPart")
								local bH = a8()
								if bG and bH then
									local bI = bG.AssemblyLinearVelocity
									local bJ = bG.Position + _vn(bI.X * 0.12, 0, bI.Z * 0.12)
									bH.CFrame = _cf(bJ)
									bH.AssemblyAngularVelocity = _vn(4500, 9500, 4500)
									bH.AssemblyLinearVelocity = _vn(math.random(-30, 30), 1400, math.random(-30, 30))
								end
							end
						end
						_tin(S.StepHooks, { name = "FarmTeleportExt_PlayerTools", fn = bD })
						_tin(S.UnloadHooks, function()
							a4.State.FollowPlayer = _F
							bB(_F)
							bC()
						end)
						local bE = aT:AddGroupbox("NPC Filters, Waypoints & Player Tools", "bookmark")
						bo(bE, "NpcFilterMode", {
							Text = "NPC Role Filter",
							Values = { "All", "Dialogue", "Quest", "Shop & Forge", "Interactive" },
							Default = "All",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.NpcFilterMode = bF
									bm("NpcTPSelect", a4.GetFilteredNpcNames(bF, a4.State.NpcSearchQuery))
								end
							end,
						})
						br(bE, "NpcSearchQuery", {
							Text = "Filter NPCs by Name",
							Placeholder = "blacksmith, quest...",
							Default = "",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.NpcSearchQuery = bF
									bm("NpcTPSelect", a4.GetFilteredNpcNames(a4.State.NpcFilterMode, bF))
								end
							end,
						})
						bt(bE, "NpcNearestInteractRow", {
							Text = "Nearest NPC",
							Callback = function()
								a4.TeleportNearestNPC()
							end,
						}, {
							Text = "Trigger Nearest Prompt",
							Callback = function()
								a4.TriggerNearestPrompt(45)
							end,
						})
						bE:AddDivider()
						br(bE, "WaypointName", {
							Text = "Waypoint Name",
							Placeholder = "Boss Door, Cave...",
							Default = "",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.WaypointName = bF
								end
							end,
						})
						bo(bE, "WaypointSelect", {
							Text = "Saved Waypoints",
							Values = bz(),
							Default = "",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.WaypointSelect = bF
								end
							end,
						})
						bt(bE, "WaypointSaveGoRow", {
							Text = "Save Spot",
							Callback = function()
								a4.SaveWaypoint(a4.State.WaypointName)
							end,
						}, {
							Text = "Travel to Waypoint",
							Callback = function()
								a4.TeleportWaypoint(a4.State.WaypointSelect)
							end,
						})
						bs(bE, "DeleteWaypointBtn", {
							Text = "Delete Selected Waypoint",
							Callback = function()
								a4.DeleteWaypoint(a4.State.WaypointSelect)
							end,
						})
						bE:AddDivider()
						bn(bE, "FollowPlayer", {
							Text = "Follow Selected Player",
							Description = "Continuously stays behind the player selected in PlayerTPSelect",
							Default = _F,
							Callback = function(bF)
								a4.State.FollowPlayer = bF == _T
							end,
						})
						bn(bE, "SpectatePlayer", {
							Text = "Spectate Selected Player",
							Description = "Focuses camera on PlayerTPSelect",
							Default = _F,
							Callback = function(bF)
								bB(bF)
							end,
						})
						bo(bE, "FlingTarget", {
							Text = "Fling Target",
							Description = "Target player for velocity fling",
							Values = aO.getPlayerNames and aO.getPlayerNames() or {},
							Default = "",
							Callback = function(bF)
								if type(bF) == "string" then
									aR.FlingTarget = bF
									a4.State.FlingTarget = bF
								end
							end,
						})
						bt(bE, "FlingActionsRow", {
							Text = "Refresh Fling List",
							Callback = function()
								if aO.getPlayerNames then
									bm("FlingTarget", aO.getPlayerNames())
								end
							end,
						}, {
							Text = "Fling Once",
							Callback = function()
								a4.FlingPlayerOnce(a4.State.FlingTarget)
							end,
						})
						bn(bE, "FlingActive", {
							Text = "Continuous Fling Loop",
							Description = "Repeatedly sweeps target player with angular impulse",
							Default = _F,
							Callback = function(bF)
								a4.State.FlingActive = bF == _T
								if not bF then
									bC()
								end
							end,
						})
					end
					do
						local bx = {
							"lorcan",
							"lazurai",
							"kai",
							"highway son",
							"prism troll",
							"old fart",
							"granny",
							"cata",
							"mondo",
							"yalgoth",
							"false believer",
							"patriarch",
							"big iron",
							"shock marauder",
							"thief king",
							"goblin king",
							"sailor",
							"snow cultist",
							"sand pod",
							"n",
							"boss",
							"king",
							"dragon",
							"titan",
							"archmage",
							"warden",
							"overlord",
							"leviathan",
							"colossus",
						}
						local function by(bz)
							if aO.getMobLabel then
								return aO.getMobLabel(bz)
							end
							return bz:GetAttribute("NpcName") or bz:GetAttribute("npcId") or bz.Name
						end
						local function bz(bA, bB)
							if not bA or not bB then
								return _F
							end
							if
								bA:GetAttribute("Boss") == _T
								or bA:GetAttribute("IsBoss") == _T
								or bA:GetAttribute("WorldBoss") == _T
							then
								return _T
							end
							if bB.MaxHealth >= 800 then
								return _T
							end
							local bC = by(bA):lower()
							for _, kw in _ip(bx) do
								if #kw >= 3 and bC:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bA()
							local bB = {}
							local bC = {}
							local function bD(bE)
								if bC[bE] or not bE:IsA("Model") then
									return
								end
								if bE == a7() or bE:GetAttribute("Friendly") == _T then
									return
								end
								local bF = bE:FindFirstChildOfClass("Humanoid") or bE:FindFirstChild("Humanoid")
								local bG = ba(bE)
								if bF and bF.Health > 0 and bG then
									bC[bE] = _T
									_tin(bB, { model = bE, hum = bF, part = bG, label = by(bE), isBoss = bz(bE, bF) })
								end
							end
							local bE = workspace:FindFirstChild("Mobs")
							if bE then
								for _, bF in _ip(bE:GetChildren()) do
									if bF:IsA("Model") then
										bD(bF)
									else
										for _, bG in _ip(bF:GetChildren()) do
											bD(bG)
										end
									end
								end
							end
							local bF = workspace:FindFirstChild("Bosses")
							if bF then
								for _, bG in _ip(bF:GetChildren()) do
									bD(bG)
								end
							end
							return bB
						end
						function a4.GetBossNames()
							local bB = {}
							local bC = {}
							for _, bD in _ip(bA()) do
								if bD.isBoss and not bC[bD.label] then
									bC[bD.label] = _T
									_tin(bB, bD.label)
								end
							end
							table.sort(bB)
							if #bB == 0 then
								_tin(bB, "Any Active Boss")
							else
								_tin(bB, 1, "Any Active Boss")
							end
							return bB
						end
						function a4.FindSlashWeapon()
							local bB = a7()
							local bC = a9()
							if not bB or not bC then
								return nil
							end
							local bD = aR.WeaponSelect
							if type(bD) == "string" and #bD > 0 then
								local bE = bB:FindFirstChild(bD)
								if bE and bE:IsA("Tool") then
									return bE
								end
								local bp = a0 and a0:FindFirstChild("Backpack")
								local bF = bp and bp:FindFirstChild(bD)
								if bF and bF:IsA("Tool") then
									bC:EquipTool(bF)
									return bF
								end
							end
							for _, bE in _ip(bB:GetChildren()) do
								if bE:IsA("Tool") and bE:FindFirstChild("Slash") then
									return bE
								end
							end
							local bp = a0 and a0:FindFirstChild("Backpack")
							if bp then
								for _, bE in _ip(bp:GetChildren()) do
									if bE:IsA("Tool") and bE:FindFirstChild("Slash") then
										bC:EquipTool(bE)
										return bE
									end
								end
							end
							return bB:FindFirstChildOfClass("Tool")
						end
						function a4.SelectTargetMob(bB)
							local bC = a8()
							if not bC then
								return nil
							end
							local bD = bl("MobSelect", "Nearest Mob")
							local bE = bB and "BossPriority" or (a4.State.MobTargetMode or "Selected")
							local bF = _tn(a4.State.MobFarmRadius) or 1500
							local bG = nil
							local bH = math.huge
							for _, bI in _ip(bA()) do
								if not bB or bI.isBoss then
									local bJ = (bI.part.Position - bC.Position).Magnitude
									if bJ <= bF then
										local bK = (bD == "Nearest Mob" or bD == "" or bI.label == bD)
										if bE == "Selected" then
											if bK and bJ < bH then
												bH = bJ
												bG = bI
											end
										elseif bE == "Nearest" then
											if bJ < bH then
												bH = bJ
												bG = bI
											end
										elseif bE == "Lowest HP" then
											local bL = bI.hum.Health + bJ * 0.05
											if (bD == "Nearest Mob" or bD == "" or bK) and bL < bH then
												bH = bL
												bG = bI
											end
										elseif bE == "Highest HP" then
											local bL = -bI.hum.Health + bJ * 0.05
											if (bD == "Nearest Mob" or bD == "" or bK) and bL < bH then
												bH = bL
												bG = bI
											end
										elseif bE == "BossPriority" or bE == "Boss Priority" then
											local bL = bI.isBoss and -1000000 or 0
											local bM = bL + bJ
											if bM < bH then
												bH = bM
												bG = bI
											end
										end
									end
								end
							end
							return bG
						end
						local function bB(bC, dt)
							local bD = a4.State.MobPositionMode or "StaticOffset"
							local bE = _tn(aR.FarmOffX) or 0
							local bF = _tn(aR.FarmOffY) or 7
							local bG = _tn(aR.FarmOffZ) or 4
							local bH = bC.Position
							local bI
							if bD == "Behind" then
								local bJ = _mx(3, _ma(bG))
								bI = bH - bC.CFrame.LookVector * bJ + _vn(0, _mx(0, bF * 0.4), 0)
							elseif bD == "Above" then
								bI = bH + _vn(0, _mx(5, _ma(bF)), 0)
							elseif bD == "Under" then
								bI = bH + _vn(0, -_mx(5, _ma(bF)), 0)
							elseif bD == "CircleOrbit" then
								local bJ = _tn(a4.State.MobOrbitSpeed) or 3.5
								local bK = _mx(3, _tn(a4.State.MobOrbitRadius) or 7)
								a4._runtime.orbitAngle = (a4._runtime.orbitAngle + (dt or 0.016) * bJ) % (math.pi * 2)
								local ox = math.cos(a4._runtime.orbitAngle) * bK
								local oz = math.sin(a4._runtime.orbitAngle) * bK
								bI = bH + _vn(ox, bF * 0.5, oz)
							else
								bI = bH + _vn(bE, bF, bG)
							end
							return _CF.lookAt(bI, bH)
						end
						local function bC(bD)
							if not bD then
								return
							end
							local bE = bD:FindFirstChild("Slash")
							local bF = os.clock()
							if a4.State.MobAutoHeavy and bE and bE:IsA("RemoteEvent") then
								if a4._runtime.heavyStep == 0 and bF >= a4._runtime.heavyWait then
									_pc(bE.FireServer, bE, 3)
									a4._runtime.heavyStep = 1
									a4._runtime.heavyWait = bF + 0.3
									return
								elseif a4._runtime.heavyStep == 1 and bF >= a4._runtime.heavyWait then
									_pc(bE.FireServer, bE, 4)
									a4._runtime.heavyStep = 0
									a4._runtime.heavyWait = bF + 0.45
									return
								end
							end
							if a4.State.MobAutoCombo and bE and bE:IsA("RemoteEvent") then
								_pc(bE.FireServer, bE, 1)
								if a4.State.MobAutoSkill then
									_pc(bE.FireServer, bE, 2)
								end
							else
								_pc(bD.Activate, bD)
							end
						end
						local function bD(dt)
							if not a4.State.MobFarmExt and not a4.State.BossFarmExt then
								a4._runtime.retreating = _F
								return
							end
							if not a_() then
								return
							end
							local bE = a8()
							local bF = a9()
							if not bE or not bF then
								return
							end
							if a4.State.MobLowHPRetreat and bF.MaxHealth > 0 then
								local bG = (bF.Health / bF.MaxHealth) * 100
								local bH = _tn(a4.State.MobRetreatPct) or 25
								if bG <= bH then
									a4._runtime.retreating = _T
								elseif bG >= _mn(95, bH + 25) then
									a4._runtime.retreating = _F
								end
								if a4._runtime.retreating then
									bE.AssemblyLinearVelocity = _V3.zero
									bE.CFrame = bE.CFrame + _vn(0, 0.25, 0)
									return
								end
							end
							local bG = a4.SelectTargetMob(a4.State.BossFarmExt and not a4.State.MobFarmExt)
							if not bG then
								return
							end
							if a4.State.MobStealthHover then
								local bH = bG.part.Position + _vn(0, 14, 0)
								bE.AssemblyLinearVelocity = _V3.zero
								bE.CFrame = _CF.lookAt(bH, bG.part.Position)
							else
								local bH = (bG.part.Position - bE.Position).Magnitude
								if bH > 60 and a4.State.TravelMode ~= "Instant" then
									if not a4.IsTraveling() then
										a4.TravelTo(
											bG.part,
											{
												Mode = a4.State.TravelMode,
												Offset = _vn(aR.FarmOffX or 0, aR.FarmOffY or 7, aR.FarmOffZ or 4),
											}
										)
									end
									return
								end
								bE.AssemblyLinearVelocity = _V3.zero
								bE.CFrame = bB(bG.part, dt)
							end
							local bH = os.clock()
							if bH - a4._runtime.mobTick >= 0.16 then
								a4._runtime.mobTick = bH
								local bI = a4.FindSlashWeapon()
								bC(bI)
								if a4.State.MobRollDodge then
									bf("Roll")
								end
							end
						end
						_tin(S.StepHooks, { name = "FarmTeleportExt_MobBossFarm", fn = bD })
						_tin(S.UnloadHooks, function()
							a4.State.MobFarmExt = _F
							a4.State.BossFarmExt = _F
							a4._runtime.retreating = _F
						end)
						local bE = aS:AddGroupbox("Extended Mob & Boss Autofarm", "swords")
						bo(bE, "MobTargetMode", {
							Text = "Target Selection Mode",
							Description = "How Extended Mob Farm prioritizes targets",
							Values = { "Selected", "Nearest", "Lowest HP", "Highest HP", "Boss Priority" },
							Default = "Selected",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.MobTargetMode = bF
								end
							end,
						})
						bo(bE, "MobPositionMode", {
							Text = "Farm Positioning Mode",
							Description = "Static XYZ offset, behind, above, under, or orbiting",
							Values = { "StaticOffset", "Behind", "Above", "Under", "CircleOrbit" },
							Default = "StaticOffset",
							Callback = function(bF)
								if type(bF) == "string" then
									a4.State.MobPositionMode = bF
								end
							end,
						})
						bq(bE, "MobOrbitRadius", {
							Text = "Orbit Radius",
							Default = 7,
							Min = 3,
							Max = 25,
							Decimals = 0,
							Callback = function(bF)
								a4.State.MobOrbitRadius = _tn(bF) or 7
							end,
						})
						bq(bE, "MobOrbitSpeed", {
							Text = "Orbit Angular Speed",
							Default = 3.5,
							Min = 0.5,
							Max = 12,
							Decimals = 1,
							Callback = function(bF)
								a4.State.MobOrbitSpeed = _tn(bF) or 3.5
							end,
						})
						bq(bE, "MobFarmRadius", {
							Text = "Max Search Radius",
							Default = 1500,
							Min = 50,
							Max = 5000,
							Decimals = 0,
							Callback = function(bF)
								a4.State.MobFarmRadius = _tn(bF) or 1500
							end,
						})
						bn(bE, "MobFarmExt", {
							Text = "Extended Mob Autofarm",
							Description = "Smart positioning, weapon equip, combo attacks & dodge",
							Default = _F,
							Callback = function(bF)
								a4.State.MobFarmExt = bF == _T
							end,
						})
						bn(bE, "BossFarmExt", {
							Text = "Boss & World Boss Autofarm",
							Description = "Prioritizes active bosses across workspace.Mobs / Bosses",
							Default = _F,
							Callback = function(bF)
								a4.State.BossFarmExt = bF == _T
							end,
						})
						bn(bE, "MobAutoCombo", {
							Text = "Auto Slash (M1)",
							Default = _T,
							Callback = function(bF)
								a4.State.MobAutoCombo = bF == _T
							end,
						})
						bn(bE, "MobAutoHeavy", {
							Text = "Auto Heavy Combo (3->4)",
							Description = "Weaves heavy Slash(3)->Slash(4) hits during farm",
							Default = _F,
							Callback = function(bF)
								a4.State.MobAutoHeavy = bF == _T
							end,
						})
						bn(bE, "MobAutoSkill", {
							Text = "Auto Weapon Technique (2)",
							Description = "Fires Slash(2) weapon technique between swings",
							Default = _F,
							Callback = function(bF)
								a4.State.MobAutoSkill = bF == _T
							end,
						})
						bn(bE, "MobRollDodge", {
							Text = "Auto Roll Iframes",
							Description = "Pulses Roll remote while farming mobs/bosses",
							Default = _F,
							Callback = function(bF)
								a4.State.MobRollDodge = bF == _T
							end,
						})
						bn(bE, "MobStealthHover", {
							Text = "Stealth Hover (High Offset)",
							Description = "Hovers above mob aggro cone while swinging",
							Default = _F,
							Callback = function(bF)
								a4.State.MobStealthHover = bF == _T
							end,
						})
						bn(bE, "MobLowHPRetreat", {
							Text = "Low HP Safe Retreat",
							Description = "Lifts upward safely when health falls below threshold",
							Default = _F,
							Callback = function(bF)
								a4.State.MobLowHPRetreat = bF == _T
							end,
						})
						bq(bE, "MobRetreatPct", {
							Text = "Retreat HP %",
							Default = 25,
							Min = 5,
							Max = 75,
							Decimals = 0,
							Callback = function(bF)
								a4.State.MobRetreatPct = _tn(bF) or 25
							end,
						})
						bt(bE, "MobBossQuickActions", {
							Text = "Trigger Landfill Boss",
							Description = "Activates Map.Landfill.LorcanTrigger",
							Callback = function()
								a4.TriggerBossSpawn("Landfill (LorcanTrigger)", _T)
							end,
						}, {
							Text = "Refresh Bosses",
							Callback = function()
								local bF = a4.GetBossNames()
								if aO.getMobNames then
									bm("MobSelect", aO.getMobNames())
								end
								a6("Bosses", _ts(_mx(0, #bF - 1)) .. " active boss type(s)", 2)
							end,
						})
					end
					do
						local bx = { "pick up", "pick", "harvest", "gather", "collect", "grab", "forage", "take" }
						local by = { "GoldChests", "Chests", "Treasures", "LootChests" }
						local bz = { "Drops", "Loot", "Items", "Pickups", "WorldDrops" }
						local bA = { "Harvestables", "Herbs", "Plants", "Mushrooms", "Bushes", "Items" }
						local function bB(bC)
							return bC:GetAttribute("OreType")
								or bC:GetAttribute("Type")
								or bC:GetAttribute("Resource")
								or bC.Name
						end
						function a4.GetOreTypeNames()
							local bC = { "All" }
							local bD = {}
							local bE = workspace:FindFirstChild("Ores")
							if bE then
								for _, bF in _ip(bE:GetChildren()) do
									for _, bG in _ip(bF:GetChildren()) do
										if bG:IsA("Model") and (bG:GetAttribute("HP") or 0) > 0 then
											local t = _ts(bB(bG))
											if not bD[t] then
												bD[t] = _T
												_tin(bC, t)
											end
										end
									end
								end
							end
							table.sort(bC, function(a, b)
								if a == "All" then
									return _T
								elseif b == "All" then
									return _F
								end
								return a < b
							end)
							return bC
						end
						function a4.EquipPickaxe()
							local bC = a7()
							local bD = a9()
							if not bC or not bD then
								return nil
							end
							local bE = aR.WeaponSelect
							if type(bE) == "string" and bE:lower():find("pick") then
								local eq = bC:FindFirstChild(bE)
								if eq and eq:IsA("Tool") then
									return eq
								end
								local bp = a0 and a0:FindFirstChild("Backpack")
								local bF = bp and bp:FindFirstChild(bE)
								if bF and bF:IsA("Tool") then
									bD:EquipTool(bF)
									return bF
								end
							end
							for _, bF in _ip(bC:GetChildren()) do
								if bF:IsA("Tool") and bF.Name:lower():find("pick") then
									return bF
								end
							end
							local bp = a0 and a0:FindFirstChild("Backpack")
							if bp then
								local bF = bp:FindFirstChild("Old Pickaxe")
								if bF and bF:IsA("Tool") then
									bD:EquipTool(bF)
									return bF
								end
								for _, bG in _ip(bp:GetChildren()) do
									if bG:IsA("Tool") and bG.Name:lower():find("pick") then
										bD:EquipTool(bG)
										return bG
									end
								end
							end
							return a4.FindSlashWeapon and a4.FindSlashWeapon() or bC:FindFirstChildOfClass("Tool")
						end
						function a4.FindBestOreNode()
							local bC = workspace:FindFirstChild("Ores")
							local bD = a8()
							if not bC or not bD then
								return nil, nil
							end
							local bE = os.clock()
							for bF, bG in _pr(a4._depletedNodes) do
								if not bF or not bF.Parent or bE >= bG then
									a4._depletedNodes[bF] = nil
								end
							end
							local bF = bl("OreZone", "Nearest")
							local bG = a4.State.OreTypeFilter or "All"
							local function bH(bI)
								local bJ, bK, bL = nil, nil, math.huge
								for _, bM in _ip(bC:GetChildren()) do
									if bI or bF == "Nearest" or bF == "" or bM.Name == bF then
										for _, bN in _ip(bM:GetChildren()) do
											if
												bN:IsA("Model")
												and not a4._depletedNodes[bN]
												and (bN:GetAttribute("HP") or 0) > 0
											then
												local bO = _ts(bB(bN))
												if bG == "All" or bO == bG then
													local bP = ba(bN)
													if bP then
														local d = (bP.Position - bD.Position).Magnitude
														if d < bL then
															bL = d
															bJ = bN
															bK = bP
														end
													end
												end
											end
										end
									end
								end
								return bJ, bK
							end
							local bI, bJ = bH(_F)
							if not bI and a4.State.OreCycleZones and bF ~= "Nearest" then
								bI, bJ = bH(_T)
							end
							return bI, bJ
						end
						local function bC(bD)
							local bE = (bD.ActionText or ""):lower()
							for _, kw in _ip(bx) do
								if bE:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bD()
							local bE = a8()
							if not bE then
								return {}
							end
							local bF = a4.State.HarvestFilter or "All"
							local bG = _tn(a4.State.HarvestRadius) or 1500
							local bH = {}
							local bI = {}
							local function bJ(bK, bL, bM)
								if not bL or not bL.Enabled or bI[bL] then
									return
								end
								if bF == "Containers Only" and not bM then
									return
								end
								if bF == "Pick Up Prompts" and not bC(bL) then
									return
								end
								if bF == "Herbs & Plants" then
									local bN = ((bL.ObjectText or "") .. " " .. (bK and bK.Name or "")):lower()
									if
										not bM
										and not (
											bN:find("herb")
											or bN:find("plant")
											or bN:find("mushroom")
											or bN:find("flower")
											or bN:find("berry")
											or bN:find("root")
											or bN:find("leaf")
										)
									then
										return
									end
								end
								if bF == "All" and not bM and not bC(bL) then
									return
								end
								local bN = bc(bK or bL.Parent)
								if bN then
									local d = (bN - bE.Position).Magnitude
									if d <= bG then
										bI[bL] = _T
										_tin(bH, { obj = bK or bL.Parent, prompt = bL, dist = d })
									end
								end
							end
							for _, bK in _ip(bA) do
								local bL = workspace:FindFirstChild(bK)
								if bL then
									for _, bM in _ip(bL:GetChildren()) do
										local pr = bM:FindFirstChildWhichIsA("ProximityPrompt", _T)
										if pr then
											bJ(bM, pr, _T)
										end
									end
								end
							end
							if bF ~= "Containers Only" then
								for _, bK in _ip(workspace:GetDescendants()) do
									if bK:IsA("ProximityPrompt") and bK.Enabled then
										bJ(bK.Parent, bK, _F)
									end
								end
							end
							table.sort(bH, function(a, b)
								return a.dist < b.dist
							end)
							return bH
						end
						local function bE()
							local bF = a8()
							if not bF then
								return {}
							end
							local bG = os.clock()
							for bH, bI in _pr(a4._openedChests) do
								if not bH or not bH.Parent or bG >= bI then
									a4._openedChests[bH] = nil
								end
							end
							local bH = a4.State.ChestFilter or "GoldOnly"
							local bI = {}
							local bJ = {}
							local function bK(bL, bM)
								if not bL or bJ[bL] or a4._openedChests[bL] then
									return
								end
								local bN = bL:IsA("Model") and bL or bL:FindFirstAncestorOfClass("Model")
								local bO = ((bN and bN.Name) or bL.Name or ""):lower()
								if bH == "GoldOnly" and not bM then
									if not (bO:find("gold") and bO:find("chest")) then
										return
									end
								elseif bH == "AllChests" and not bM then
									if not (bO:find("chest") or bO:find("coffer") or bO:find("treasure")) then
										return
									end
								end
								local bP = bL:IsA("ProximityPrompt") and bL
									or bL:FindFirstChildWhichIsA("ProximityPrompt", _T)
								local bQ = bL:IsA("ClickDetector") and bL
									or bL:FindFirstChildWhichIsA("ClickDetector", _T)
								if bP and not bP.Enabled then
									return
								end
								local bR = bN or bL
								local bS = bc(bR)
								if bS then
									bJ[bL] = _T
									_tin(
										bI,
										{ target = bR, prompt = bP, click = bQ, dist = (bS - bF.Position).Magnitude }
									)
								end
							end
							for _, bL in _ip(by) do
								local bM = workspace:FindFirstChild(bL)
								if bM then
									local bN = bL:lower():find("gold") ~= nil
									for _, bO in _ip(bM:GetChildren()) do
										bK(bO, bN)
									end
								end
							end
							for _, bL in _ip(workspace:GetDescendants()) do
								if bL:IsA("ProximityPrompt") or bL:IsA("ClickDetector") then
									if bL.Parent then
										bK(bL.Parent, _F)
									end
								end
							end
							table.sort(bI, function(a, b)
								return a.dist < b.dist
							end)
							return bI
						end
						local function bF()
							local bG = a8()
							if not bG then
								return
							end
							local bH = _tn(a4.State.DropMagnetRadius) or 120
							for _, bI in _ip(bz) do
								local bJ = workspace:FindFirstChild(bI)
								if bJ then
									for _, bK in _ip(bJ:GetChildren()) do
										local bL = bc(bK)
										if bL and (bL - bG.Position).Magnitude <= bH then
											if not bg(bK) and not bh(bK) then
												local bM = ba(bK)
												if bM then
													bi(bG, bM)
												end
											end
										end
									end
								end
							end
							for _, bI in _ip(workspace:GetDescendants()) do
								if bI:IsA("ProximityPrompt") and bI.Enabled and bC(bI) then
									local bJ = bc(bI.Parent)
									if bJ and (bJ - bG.Position).Magnitude <= _mn(bH, 45) then
										bg(bI)
									end
								end
							end
						end
						local function bG()
							if not a_() then
								return
							end
							local bH = a8()
							if not bH then
								return
							end
							local bI = os.clock()
							if a4.State.AutoDropMagnet and bI - a4._runtime.dropTick >= 0.45 then
								a4._runtime.dropTick = bI
								bF()
							end
							if a4.State.OreFarmExt and bI - a4._runtime.oreTick >= 0.3 then
								a4._runtime.oreTick = bI
								local bJ, bK = a4.FindBestOreNode()
								if bJ and bK then
									if a4._runtime.activeOre ~= bJ then
										a4._runtime.activeOre = bJ
										a4._runtime.oreStart = bI
									elseif bI - a4._runtime.oreStart > (_tn(a4.State.OreMineTimeout) or 8) then
										a4._depletedNodes[bJ] = bI + 12
										a4._runtime.activeOre = nil
										return
									end
									local bL = (bK.Position - bH.Position).Magnitude
									local bM = a4.State.OreTravelMode or "Instant"
									if bL > 18 and bM ~= "Instant" then
										if not a4.IsTraveling() then
											a4.TravelTo(bK, { Mode = bM, Offset = _vn(0, 4, 3) })
										end
									else
										a4.TeleportTo(bK, _vn(0, 4, 3))
										local bN = a4.EquipPickaxe()
										if bN then
											local bO = bN:FindFirstChild("Slash")
											if bO and bO:IsA("RemoteEvent") then
												_pc(bO.FireServer, bO, 1)
											else
												_pc(bN.Activate, bN)
											end
										end
										bj(bJ)
									end
								else
									a4._runtime.activeOre = nil
								end
							end
							if
								a4.State.AutoHarvestExt
								and not a4.IsTraveling()
								and bI - a4._runtime.harvestTick >= 0.55
							then
								a4._runtime.harvestTick = bI
								local bJ = bD()
								local bK = bJ[1]
								if bK then
									a4.TravelTo(bK.obj, {
										Mode = a4.State.TravelMode,
										Offset = _vn(0, 3, 0),
										OnArrive = function()
											bg(bK.prompt)
										end,
									})
								end
							end
							if
								a4.State.ChestFarmExt
								and not a4.IsTraveling()
								and bI - a4._runtime.chestTick >= 0.85
							then
								a4._runtime.chestTick = bI
								local bJ = bE()
								local bK = bJ[1]
								if bK then
									a4.TravelTo(bK.target, {
										Mode = a4.State.ChestTravelMode or "Instant",
										Offset = _vn(0, 3, 2),
										OnArrive = function()
											if bK.prompt then
												bg(bK.prompt)
											elseif bK.click then
												bh(bK.click)
											else
												bj(bK.target)
											end
											a4._openedChests[bK.target] = os.clock() + 45
										end,
									})
								elseif a4.State.ChestHopOnEmpty and aO.hopServer then
									a4.State.ChestFarmExt = _F
									a6("Chest Farm", "No chests remaining, hopping servers", 3)
									_pc(aO.hopServer)
								end
							end
						end
						_tin(S.StepHooks, { name = "FarmTeleportExt_GatherFarm", fn = bG })
						_tin(S.UnloadHooks, function()
							a4.State.OreFarmExt = _F
							a4.State.AutoHarvestExt = _F
							a4.State.ChestFarmExt = _F
							a4.State.AutoDropMagnet = _F
							a4._runtime.activeOre = nil
							table.clear(a4._depletedNodes)
							table.clear(a4._openedChests)
						end)
						local bH = aS:AddGroupbox("Extended Mining, Harvesting & Chests", "pickaxe")
						bo(bH, "OreTypeFilter", {
							Text = "Ore Type Filter",
							Description = "Mine all ores or only a specific mineral type",
							Values = a4.GetOreTypeNames(),
							Default = "All",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.OreTypeFilter = bI
								end
							end,
						})
						bs(bH, "RefreshOreTypesBtn", {
							Text = "Refresh Ore Types",
							Callback = function()
								local bI = a4.GetOreTypeNames()
								bm("OreTypeFilter", bI)
								if aO.getOreZones then
									bm("OreZone", aO.getOreZones())
								end
								a6("Ores", _ts(_mx(0, #bI - 1)) .. " ore type(s) active", 2)
							end,
						})
						bo(bH, "OreTravelMode", {
							Text = "Ore Travel Mode",
							Values = { "Instant", "Glide", "Tween" },
							Default = "Instant",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.OreTravelMode = bI
								end
							end,
						})
						bn(bH, "OreCycleZones", {
							Text = "Cycle All Zones When Empty",
							Description = "Falls back to nearest ore anywhere when chosen OreZone clears",
							Default = _F,
							Callback = function(bI)
								a4.State.OreCycleZones = bI == _T
							end,
						})
						bq(bH, "OreMineTimeout", {
							Text = "Node Stuck Timeout (s)",
							Default = 8,
							Min = 3,
							Max = 25,
							Decimals = 0,
							Callback = function(bI)
								a4.State.OreMineTimeout = _tn(bI) or 8
							end,
						})
						bn(bH, "OreFarmExt", {
							Text = "Extended Ore Autofarm",
							Description = "Auto-equips pickaxe, filters ore type & avoids stuck nodes",
							Default = _F,
							Callback = function(bI)
								a4.State.OreFarmExt = bI == _T
								if not bI then
									a4._runtime.activeOre = nil
								end
							end,
						})
						bH:AddDivider()
						bo(bH, "HarvestFilter", {
							Text = "Harvest Filter",
							Values = { "All", "Pick Up Prompts", "Containers Only", "Herbs & Plants" },
							Default = "All",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.HarvestFilter = bI
								end
							end,
						})
						bq(bH, "HarvestRadius", {
							Text = "Harvest Radius",
							Default = 1500,
							Min = 50,
							Max = 5000,
							Decimals = 0,
							Callback = function(bI)
								a4.State.HarvestRadius = _tn(bI) or 1500
							end,
						})
						bn(bH, "AutoHarvestExt", {
							Text = "Extended Auto Harvest",
							Description = "Travels to herbs, Pick Up prompts and harvestables",
							Default = _F,
							Callback = function(bI)
								a4.State.AutoHarvestExt = bI == _T
							end,
						})
						bn(bH, "AutoDropMagnet", {
							Text = "Auto Loot / Drop Pickup",
							Description = "Automatically triggers nearby drop prompts & touch pickups",
							Default = _F,
							Callback = function(bI)
								a4.State.AutoDropMagnet = bI == _T
							end,
						})
						bq(bH, "DropMagnetRadius", {
							Text = "Drop Pickup Radius",
							Default = 120,
							Min = 15,
							Max = 350,
							Decimals = 0,
							Callback = function(bI)
								a4.State.DropMagnetRadius = _tn(bI) or 120
							end,
						})
						bH:AddDivider()
						bo(bH, "ChestFilter", {
							Text = "Chest Filter",
							Values = { "GoldOnly", "AllChests" },
							Default = "GoldOnly",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.ChestFilter = bI
								end
							end,
						})
						bo(bH, "ChestTravelMode", {
							Text = "Chest Travel Mode",
							Values = { "Instant", "Glide", "Tween" },
							Default = "Instant",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.ChestTravelMode = bI
								end
							end,
						})
						bn(bH, "ChestFarmExt", {
							Text = "Extended Chest Farm",
							Description = "Sweeps GoldChests / Chests with cooldown tracking",
							Default = _F,
							Callback = function(bI)
								a4.State.ChestFarmExt = bI == _T
							end,
						})
						bn(bH, "ChestHopOnEmpty", {
							Text = "Server Hop When Chests Empty",
							Default = _F,
							Callback = function(bI)
								a4.State.ChestHopOnEmpty = bI == _T
							end,
						})
					end
					do
						local bx = {
							"anvil",
							"forge",
							"cauldron",
							"alchemy",
							"campfire",
							"workbench",
							"furnace",
							"craft",
							"reforge",
							"upgrade",
							"enchant",
							"brew",
							"smith",
						}
						local function by()
							local bz = {}
							local bA = {}
							local function bB(bC)
								if not bC then
									return
								end
								for _, bD in _ip(bC:GetChildren()) do
									if bD:IsA("Tool") and not bA[bD.Name] then
										local ln = bD.Name:lower()
										if ln:find("rod") or ln:find("fish") or ln:find("pole") or ln:find("net") then
											bA[bD.Name] = _T
											_tin(bz, bD.Name)
										end
									end
								end
							end
							bB(a7())
							bB(a0 and a0:FindFirstChild("Backpack"))
							table.sort(bz)
							return bz
						end
						local function bz()
							local bA = a7()
							local bB = a9()
							if not bA or not bB then
								return nil
							end
							local bC = a4.State.FishRodSelect
							if type(bC) == "string" and #bC > 0 then
								local eq = bA:FindFirstChild(bC)
								if eq and eq:IsA("Tool") then
									return eq
								end
								local bp = a0 and a0:FindFirstChild("Backpack")
								local bD = bp and bp:FindFirstChild(bC)
								if bD and bD:IsA("Tool") then
									bB:EquipTool(bD)
									return bD
								end
							end
							local bD = by()
							if #bD > 0 then
								local bE = bD[1]
								local eq = bA:FindFirstChild(bE)
								if eq and eq:IsA("Tool") then
									return eq
								end
								local bp = a0 and a0:FindFirstChild("Backpack")
								local bF = bp and bp:FindFirstChild(bE)
								if bF and bF:IsA("Tool") then
									bB:EquipTool(bF)
									return bF
								end
							end
							return nil
						end
						local function bA(bB)
							local bC = a7()
							if bB then
								if
									bB:GetAttribute("Bite") == _T
									or bB:GetAttribute("Hooked") == _T
									or bB:GetAttribute("Ready") == _T
								then
									return _T
								end
								for _, bD in _ip(bB:GetDescendants()) do
									local ln = bD.Name:lower()
									if
										(ln:find("bite") or ln:find("hook") or ln:find("catch"))
										and bD:IsA("BoolValue")
										and bD.Value
									then
										return _T
									end
								end
							end
							if bC then
								if bC:GetAttribute("FishBite") == _T or bC:FindFirstChild("FishBite") then
									return _T
								end
							end
							local bD = a0 and a0:FindFirstChildOfClass("PlayerGui")
							if bD then
								for _, bE in _ip(bD:GetChildren()) do
									local ln = bE.Name:lower()
									if
										(ln:find("fish") or ln:find("bobber") or ln:find("reel"))
										and bE:IsA("ScreenGui")
										and bE.Enabled
									then
										return _T
									end
								end
							end
							return _F
						end
						local function bB(bC, bD)
							if not bC then
								return
							end
							local bE = bD and { "Reel", "Catch", "FishReel", "Fish" } or { "Cast", "FishCast", "Fish" }
							local bF = _F
							for _, bG in _ip(bE) do
								local bH = bC:FindFirstChild(bG, _T)
								if bH and bH:IsA("RemoteEvent") then
									_pc(bH.FireServer, bH, bD and "Reel" or "Cast")
									bF = _T
									break
								end
								if bf(bG, bD and "Reel" or "Cast") then
									bF = _T
									break
								end
							end
							if not bF then
								local bG = bC:FindFirstChild("Slash")
								if bG and bG:IsA("RemoteEvent") then
									_pc(bG.FireServer, bG, 1)
								else
									_pc(bC.Activate, bC)
								end
							end
						end
						function a4.SaveFishingSpot()
							local bC = a8()
							if not bC then
								a6("Fishing", "No character found", 3)
								return _F
							end
							a4._savedFishCFrame = bC.CFrame
							bw(a3, { place = game.PlaceId, x = bC.Position.X, y = bC.Position.Y, z = bC.Position.Z })
							a6("Fishing", "Fishing spot saved", 2)
							return _T
						end
						function a4.TeleportFishingSpot()
							if not a4._savedFishCFrame then
								local bC = bu(a3)
								if bC and bC.place == game.PlaceId then
									a4._savedFishCFrame = _cf(bC.x or 0, bC.y or 10, bC.z or 0)
								end
							end
							if not a4._savedFishCFrame then
								a6("Fishing", "Save a fishing spot first", 3)
								return _F
							end
							return a4.TravelTo(a4._savedFishCFrame.Position, { Offset = _V3.zero })
						end
						local function bC()
							local bD = {}
							local bE = {}
							local bF = {}
							local function bG(bH)
								if not bH or bF[bH] then
									return
								end
								local ln = bH.Name:lower()
								local bI = _F
								for _, kw in _ip(bx) do
									if ln:find(kw, 1, _T) then
										bI = _T
										break
									end
								end
								if not bI then
									return
								end
								local bJ = bH:FindFirstChildWhichIsA("ProximityPrompt", _T)
								local bK = bH:FindFirstChildWhichIsA("ClickDetector", _T)
								if bJ or bK or bH:IsA("Model") or bH:IsA("BasePart") then
									local bL = bH.Name
									if not bD[bL] then
										bF[bH] = _T
										bD[bL] = bH
										_tin(bE, bL)
									end
								end
							end
							for _, bH in _ip({ "Crafting", "Stations", "Map", "NPCs" }) do
								local bI = workspace:FindFirstChild(bH)
								if bI then
									for _, bJ in _ip(bI:GetDescendants()) do
										if bJ:IsA("Model") or bJ:IsA("BasePart") then
											bG(bJ)
										end
									end
								end
							end
							table.sort(bE)
							return bE, bD
						end
						function a4.OpenCraftStation(bD, bE)
							local bF = type(bD) == "string" and #bD > 0 and bD or a4.State.CraftStationSelect
							if type(bF) ~= "string" or #bF == 0 then
								a6("Crafting", "Select a crafting station first", 3)
								return _F
							end
							local _, bG = bC()
							local bH = bG[bF]
							if not bH then
								a6("Crafting", "Station not found: " .. bF, 3)
								return _F
							end
							if bE then
								return a4.TravelTo(bH, {
									Offset = _vn(0, 3, 3),
									OnArrive = function()
										bj(bH)
									end,
								})
							end
							return bj(bH)
						end
						local function bD()
							local bE = {}
							local bF = {}
							local bG = workspace:FindFirstChild("NPCs")
							if bG then
								for _, bH in _ip(bG:GetChildren()) do
									if not bF[bH.Name] then
										local bI = bH:FindFirstChild("DialogClick", _T)
											or bH:FindFirstChildWhichIsA("ProximityPrompt", _T)
										local ln = bH.Name:lower()
										if
											bI
											or ln:find("quest")
											or ln:find("guild")
											or ln:find("captain")
											or ln:find("elder")
											or bH:GetAttribute("Quest") ~= nil
										then
											bF[bH.Name] = _T
											_tin(bE, bH.Name)
										end
									end
								end
							end
							table.sort(bE)
							local bH = 0
							local bI = aV:FindFirstChild("Modules")
							local bJ = bI and bI:FindFirstChild("QuestContents")
							if bJ and bJ:IsA("ModuleScript") then
								local ok, bK = _pc(require, bJ)
								if ok and type(bK) == "table" then
									for _ in _pr(bK) do
										bH += 1
									end
								end
							end
							return bE, bH
						end
						function a4.InteractQuestNpc(bE, bF)
							local bG = type(bE) == "string" and #bE > 0 and bE or a4.State.QuestNpcSelect
							local bH = workspace:FindFirstChild("NPCs")
							local bI = bH and bH:FindFirstChild(bG)
							if not bI then
								a6("Quests", "Quest NPC not found", 3)
								return _F
							end
							local function bJ()
								local bK = bI:FindFirstChild("DialogClick", _T)
									or bI:FindFirstChildWhichIsA("ProximityPrompt", _T)
								if bK then
									bg(bK)
								end
								bf("Dialogue", bI.Name)
								bf("AcceptQuest", bI.Name)
								bf("CompleteQuest", bI.Name)
							end
							if bF then
								return a4.TravelTo(bI, { Offset = _vn(0, 2, 4), OnArrive = bJ })
							end
							bJ()
							return _T
						end
						local function bE()
							if not a_() then
								return
							end
							local bF = os.clock()
							if a4.State.AutoFish then
								local rt = a4._runtime
								local bG = bz()
								if bG then
									if rt.fishState == "Idle" then
										if bF - rt.fishClock >= (_tn(a4.State.FishCastDelay) or 1.2) then
											bB(bG, _F)
											rt.fishState = "WaitingBite"
											rt.fishClock = bF
										end
									elseif rt.fishState == "WaitingBite" then
										local bH = bA(bG)
										local bI = (bF - rt.fishClock) >= (_tn(a4.State.FishMaxWait) or 16)
										if (a4.State.FishAutoReel and bH) or bI then
											bB(bG, _T)
											rt.fishState = "Idle"
											rt.fishClock = bF
										end
									end
								end
							else
								a4._runtime.fishState = "Idle"
							end
							if
								a4.State.AutoQuestInteract
								and bF - a4._runtime.questTick >= (_tn(a4.State.QuestInteractInterval) or 1.5)
							then
								a4._runtime.questTick = bF
								local bG = workspace:FindFirstChild("NPCs")
								local bH = bG and bG:FindFirstChild(a4.State.QuestNpcSelect)
								if bH then
									local bI = bH:FindFirstChild("DialogClick", _T)
										or bH:FindFirstChildWhichIsA("ProximityPrompt", _T)
									if bI then
										bg(bI)
									end
								end
							end
							if a4.State.AutoTradeAccept and bF - a4._runtime.tradeTick >= 0.75 then
								a4._runtime.tradeTick = bF
								bf("TradeAccept")
								bf("AcceptTrade")
							end
						end
						_tin(S.StepHooks, { name = "FarmTeleportExt_MiscFarm", fn = bE })
						_tin(S.UnloadHooks, function()
							a4.State.AutoFish = _F
							a4.State.AutoQuestInteract = _F
							a4.State.AutoTradeAccept = _F
							a4._runtime.fishState = "Idle"
						end)
						local bF = aS:AddGroupbox("Fishing, Crafting & Quest Helpers", "anchor")
						bo(bF, "FishRodSelect", {
							Text = "Fishing Rod",
							Values = by(),
							Default = "",
							Callback = function(bG)
								if type(bG) == "string" then
									a4.State.FishRodSelect = bG
								end
							end,
						})
						bt(bF, "FishSpotRow", {
							Text = "Save Fish Spot",
							Callback = function()
								a4.SaveFishingSpot()
							end,
						}, {
							Text = "Go to Fish Spot",
							Callback = function()
								a4.TeleportFishingSpot()
							end,
						})
						bs(bF, "RefreshRodsBtn", {
							Text = "Refresh Fishing Rods",
							Callback = function()
								local bG = by()
								bm("FishRodSelect", bG)
								a6("Fishing", _ts(#bG) .. " rod(s) found", 2)
							end,
						})
						bn(bF, "AutoFish", {
							Text = "Auto Fish",
							Description = "Equips rod, casts and reels automatically on bite/timeout",
							Default = _F,
							Callback = function(bG)
								a4.State.AutoFish = bG == _T
								a4._runtime.fishState = "Idle"
								a4._runtime.fishClock = 0
							end,
						})
						bq(bF, "FishCastDelay", {
							Text = "Cast Delay (s)",
							Default = 1.2,
							Min = 0.3,
							Max = 5,
							Decimals = 1,
							Callback = function(bG)
								a4.State.FishCastDelay = _tn(bG) or 1.2
							end,
						})
						bq(bF, "FishMaxWait", {
							Text = "Max Bite Wait (s)",
							Default = 16,
							Min = 4,
							Max = 35,
							Decimals = 0,
							Callback = function(bG)
								a4.State.FishMaxWait = _tn(bG) or 16
							end,
						})
						bF:AddDivider()
						local bG = bC()
						bo(bF, "CraftStationSelect", {
							Text = "Crafting / Forge Station",
							Values = bG,
							Default = "",
							Callback = function(bH)
								if type(bH) == "string" then
									a4.State.CraftStationSelect = bH
								end
							end,
						})
						bt(bF, "CraftStationActions", {
							Text = "Travel & Open Station",
							Callback = function()
								a4.OpenCraftStation(a4.State.CraftStationSelect, _T)
							end,
						}, {
							Text = "Refresh Stations",
							Callback = function()
								local bH = bC()
								bm("CraftStationSelect", bH)
								a6("Crafting", _ts(#bH) .. " station(s) found", 2)
							end,
						})
						bF:AddDivider()
						local bH = bD()
						bo(bF, "QuestNpcSelect", {
							Text = "Quest / Dialogue NPC",
							Values = bH,
							Default = "",
							Callback = function(bI)
								if type(bI) == "string" then
									a4.State.QuestNpcSelect = bI
								end
							end,
						})
						bt(bF, "QuestNpcActions", {
							Text = "Travel & Talk Quest NPC",
							Callback = function()
								a4.InteractQuestNpc(a4.State.QuestNpcSelect, _T)
							end,
						}, {
							Text = "Scan QuestContents",
							Callback = function()
								local bI, bJ = bD()
								bm("QuestNpcSelect", bI)
								a6("Quests", _sf("%d NPC(s), %d QuestContents entries", #bI, bJ), 3)
							end,
						})
						bn(bF, "AutoQuestInteract", {
							Text = "Auto Quest NPC Prompt",
							Description = "Periodically triggers DialogClick on selected Quest NPC",
							Default = _F,
							Callback = function(bI)
								a4.State.AutoQuestInteract = bI == _T
							end,
						})
						bn(bF, "AutoTradeAccept", {
							Text = "Auto Accept Trade",
							Description = "Fires trade accept remotes when enabled",
							Default = _F,
							Callback = function(bI)
								a4.State.AutoTradeAccept = bI == _T
							end,
						})
					end
					_tin(S.UnloadHooks, function()
						a4.CancelTravel(_T)
						for bx, by in _pr(a4.State) do
							if type(by) == "boolean" then
								a4.State[bx] = _F
							end
						end
					end)
				end
			end)()
			if type(aN) == "function" then
				aN(aM)
			end
		end
		do
			local aN = (function()
				return function(aO)
					local aP = aO.Library
					local aQ = aO.Window
					local aR = aO.Tabs or {}
					local S = aO.S
					local aS = aO.State
					local aT = aO.safeCall
					local aU = aO.getFlag
					local aV = aO.Players or game:GetService("Players")
					local aW = aO.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local aX = aO.RunService or game:GetService("RunService")
					local aY = aO.TweenService or game:GetService("TweenService")
					local aZ = aO.Lighting or game:GetService("Lighting")
					local a0 = aO.UserInputService or game:GetService("UserInputService")
					local a1 = aO.TeleportService or game:GetService("TeleportService")
					local a2 = aO.HttpService or game:GetService("HttpService")
					local a3 = aO.VirtualUser or game:GetService("VirtualUser")
					local a4 = aO.LocalPlayer or aV.LocalPlayer
					local a5 = aO.CLEAN_SLUG or "Pilgrammed_Early_Sunset_Ex_Machi"
					local a6 = aR.MovementTab or aO.MovementTab
					local a7 = aR.ESPTab or aO.ESPTab
					local a8 = aR.UtilityTab or aO.UtilityTab
					local a9 = aO.clearConnection
					local a_ = aO.resolvePart
					local ba = aO.getChar
					local bc = aO.getHRP
					local bd = aO.getHum
					local be = aO.tpToCFrame
					local bf = aO.collectMobs
					local bg = aO.getMobLabel
					local bh = aO.getPlayerNames
					local bi = aO.fetchPublicServers
					local bj = aO.hopServer
					aO.MoveExt = aO.MoveExt or {}
					aO.VisualsExt = aO.VisualsExt or {}
					aO.UtilExt = aO.UtilExt or {}
					local bk = aO.MoveExt
					local bl = aO.VisualsExt
					local bm = aO.UtilExt
					local function bn(bo)
						local ok, bq = _pc(game.GetService, game, bo)
						if ok then
							return bq
						end
						return nil
					end
					local bo = bn("Workspace") or workspace
					local bq = bn("GuiService")
					local br = bn("CoreGui")
					local bs = bn("Stats")
					local function bt(bu)
						local bw = _rg(_G, bu)
						if bw ~= nil then
							return bw
						end
						local bx = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						if type(bx) == "function" then
							local ok, by = _pc(bx)
							if ok and type(by) == "table" then
								local bz = _rg(by, bu)
								if bz ~= nil then
									return bz
								end
							end
						end
						return nil
					end
					local function bu()
						local bw = { "request", "http_request", "httpget_post" }
						for _, bx in _ip(bw) do
							local fn = bt(bx)
							if type(fn) == "function" then
								return fn
							end
						end
						local bx = bt("syn")
						if type(bx) == "table" and type(bx.request) == "function" then
							return bx.request
						end
						local by = bt("http")
						if type(by) == "table" and type(by.request) == "function" then
							return by.request
						end
						local bz = bt("fluxus")
						if type(bz) == "table" and type(bz.request) == "function" then
							return bz.request
						end
						return nil
					end
					local function bw(bx)
						if not aP then
							return _F
						end
						local by = aP.Options
						local bz = aP.Toggles
						return (not by or by[bx] == nil) and (not bz or bz[bx] == nil)
					end
					local function bx()
						if bo and bo.CurrentCamera then
							return bo.CurrentCamera
						end
						return workspace and workspace.CurrentCamera or nil
					end
					local function by(bz, bA, bB, bC)
						if aP and type(aP.Notify) == "function" then
							_pc(aP.Notify, aP, { Title = bz, Description = bA, Time = bB or 3, Type = bC })
						end
					end
					local function bz(bA)
						local bB = bt("makefolder")
						local bC = bt("isfolder")
						if type(bB) ~= "function" then
							return
						end
						local bD = ""
						for bE in _ts(bA):gmatch("[^/\\]+") do
							bD = bD == "" and bE or (bD .. "/" .. bE)
							local bF = _F
							if type(bC) == "function" then
								local ok, bG = _pc(bC, bD)
								bF = ok and bG == _T
							end
							if not bF then
								_pc(bB, bD)
							end
						end
					end
					local function bA(bB)
						local bC = bt("isfile")
						local bD = bt("readfile")
						if type(bD) ~= "function" then
							return nil
						end
						if type(bC) == "function" then
							local ok, bE = _pc(bC, bB)
							if not ok or not bE then
								return nil
							end
						end
						local ok, bE = _pc(bD, bB)
						if not ok or type(bE) ~= "string" or bE == "" then
							return nil
						end
						local bF, bG = _pc(a2.JSONDecode, a2, bE)
						if bF and type(bG) == "table" then
							return bG
						end
						return nil
					end
					local function bB(bC, bD)
						local bE = bt("writefile")
						if type(bE) ~= "function" then
							return _F
						end
						local bF = _ts(bC):match("^(.*)[/\\]")
						if bF and bF ~= "" then
							bz(bF)
						end
						local bG, bH = _pc(a2.JSONEncode, a2, bD)
						if not bG or type(bH) ~= "string" then
							return _F
						end
						local ok = _pc(bE, bC, bH)
						return ok
					end
					do
						local bC = {
							origGravity = bo and bo.Gravity or 196.2,
							origJumpPower = nil,
							origUseJumpPower = nil,
							origTransparency = {},
							savedAppearance = nil,
							morphApplied = nil,
							waterPlatform = nil,
							activeGlideTween = nil,
							glideRunning = _F,
							flingActive = _F,
							spinAngle = 0,
							lastSeatPart = nil,
							origSeatMaxSpeed = {},
						}
						local bD = {
							Goku = {
								skin = _cr(245, 205, 165),
								shirt = _cr(255, 115, 25),
								pants = _cr(28, 68, 168),
								auraColor = _cr(255, 225, 80),
								hairColor = _cr(255, 230, 65),
								scale = 1.04,
							},
							Naruto = {
								skin = _cr(246, 206, 168),
								shirt = _cr(248, 130, 35),
								pants = _cr(32, 32, 38),
								auraColor = _cr(255, 165, 35),
								hairColor = _cr(250, 210, 55),
								scale = 1.0,
							},
							["Zero Two"] = {
								skin = _cr(250, 224, 216),
								shirt = _cr(215, 35, 55),
								pants = _cr(38, 32, 42),
								auraColor = _cr(255, 110, 165),
								hairColor = _cr(255, 165, 195),
								scale = 0.98,
							},
							Guts = {
								skin = _cr(220, 185, 155),
								shirt = _cr(24, 24, 28),
								pants = _cr(18, 18, 22),
								auraColor = _cr(185, 25, 35),
								hairColor = _cr(20, 20, 22),
								scale = 1.12,
							},
							Balthazar = {
								skin = _cr(175, 160, 195),
								shirt = _cr(58, 30, 95),
								pants = _cr(28, 18, 45),
								auraColor = _cr(155, 95, 255),
								hairColor = _cr(225, 225, 240),
								scale = 1.08,
							},
						}
						aS.NoFallDamage = aS.NoFallDamage or _F
						aS.NoFallClamp = aS.NoFallClamp or 90
						aS.CustomJumpPower = aS.CustomJumpPower or _F
						aS.JumpPowerVal = aS.JumpPowerVal or 65
						aS.CustomGravity = aS.CustomGravity or _F
						aS.GravityVal = aS.GravityVal or 196.2
						aS.BunnyHop = aS.BunnyHop or _F
						aS.FreezePlayer = aS.FreezePlayer or _F
						aS.InvisibleChar = aS.InvisibleChar or _F
						aS.WaterWalk = aS.WaterWalk or _F
						aS.AntiWaterForce = aS.AntiWaterForce or _F
						aS.BoatSpeedEnabled = aS.BoatSpeedEnabled or _F
						aS.BoatSpeed = aS.BoatSpeed or 95
						aS.MountSpeedEnabled = aS.MountSpeedEnabled or _F
						aS.MountSpeed = aS.MountSpeed or 70
						aS.SwimSpeedEnabled = aS.SwimSpeedEnabled or _F
						aS.SwimSpeed = aS.SwimSpeed or 55
						aS.SpinbotEnabled = aS.SpinbotEnabled or _F
						aS.SpinSpeed = aS.SpinSpeed or 25
						aS.AntiRagdoll = aS.AntiRagdoll or _F
						aS.FlingMode = aS.FlingMode or "Spin Launch"
						aS.FlingPower = aS.FlingPower or 1400
						aS.FlingActive = aS.FlingActive or _F
						local function bE()
							local bF = bC.waterPlatform
							if bF and bF.Parent then
								return bF
							end
							local p = _iw("Part")
							p.Name = "_ZeroWaterWalk"
							p.Anchored = _T
							p.CanCollide = _T
							p.Transparency = 1
							p.Size = _vn(14, 1.5, 14)
							p.Material = Enum.Material.SmoothPlastic
							p.Parent = bo
							bC.waterPlatform = p
							return p
						end
						local function bF()
							local bG = bC.waterPlatform
							if bG then
								_pc(function()
									if bG.Parent then
										bG:Destroy()
									end
								end)
								bC.waterPlatform = nil
							end
						end
						local function bG(bH)
							local bI = ba()
							if not bI then
								return
							end
							for _, bJ in _ip(bI:GetDescendants()) do
								if bJ:IsA("BasePart") or bJ:IsA("Decal") then
									if bH then
										if bC.origTransparency[bJ] == nil and bJ.Name ~= "HumanoidRootPart" then
											bC.origTransparency[bJ] = bJ.Transparency
										end
										if bJ.Name ~= "HumanoidRootPart" then
											bJ.Transparency = 1
										end
									else
										local bK = bC.origTransparency[bJ]
										if bK ~= nil then
											bJ.Transparency = bK
											bC.origTransparency[bJ] = nil
										end
									end
								end
							end
							if not bH then
								table.clear(bC.origTransparency)
							end
						end
						local function bH(bI)
							local bJ = bc()
							if not bJ then
								return
							end
							if bI then
								bJ.Anchored = _T
								bJ.AssemblyLinearVelocity = _V3.zero
								bJ.AssemblyAngularVelocity = _V3.zero
							else
								bJ.Anchored = _F
							end
						end
						local function bI()
							local bJ = ba()
							if bJ then
								local bK = bJ:FindFirstChild("_ZeroMorphAura", _T)
								if bK then
									_pc(bK.Destroy, bK)
								end
								local bL = bJ:FindFirstChild("_ZeroMorphHL")
								if bL then
									_pc(bL.Destroy, bL)
								end
								if bC.savedAppearance then
									for bM, bN in _pr(bC.savedAppearance.partColors) do
										if bM and bM.Parent then
											bM.Color = bN
										end
									end
									for _, bM in _ip(bC.savedAppearance.hiddenItems) do
										if bM and bM.Parent then
											if bM:IsA("BasePart") then
												bM.Transparency = 0
											elseif bM:IsA("Shirt") or bM:IsA("Pants") then
												local bN = bC.savedAppearance.clothingIds[bM]
												if bN then
													if bM:IsA("Shirt") then
														bM.ShirtTemplate = bN
													else
														bM.PantsTemplate = bN
													end
												end
											end
										end
									end
									local bM = bd()
									if bM and bC.savedAppearance.scales then
										for bN, bO in _pr(bC.savedAppearance.scales) do
											local bP = bM:FindFirstChild(bN)
											if bP and bP:IsA("NumberValue") then
												bP.Value = bO
											end
										end
									end
								end
							end
							bC.savedAppearance = nil
							bC.morphApplied = nil
							aS.MorphSelect = "None"
						end
						local function bJ(bK)
							if type(bK) ~= "string" or bK == "None" or bK == "" then
								bI()
								return _F
							end
							local bL = bD[bK]
							if not bL then
								return _F
							end
							local bM = ba()
							local bN = bd()
							local bO = bc()
							if not bM or not bN or not bO then
								return _F
							end
							if bC.morphApplied and bC.morphApplied ~= bK then
								bI()
							end
							if not bC.savedAppearance then
								local bP = { partColors = {}, hiddenItems = {}, clothingIds = {}, scales = {} }
								for _, bQ in _ip(bM:GetChildren()) do
									if bQ:IsA("BasePart") and bQ.Name ~= "HumanoidRootPart" then
										bP.partColors[bQ] = bQ.Color
									elseif bQ:IsA("Shirt") then
										bP.clothingIds[bQ] = bQ.ShirtTemplate
										_tin(bP.hiddenItems, bQ)
									elseif bQ:IsA("Pants") then
										bP.clothingIds[bQ] = bQ.PantsTemplate
										_tin(bP.hiddenItems, bQ)
									elseif bQ:IsA("Accessory") then
										local bR = bQ:FindFirstChild("Handle")
										if bR and bR:IsA("BasePart") then
											bP.partColors[bR] = bR.Color
										end
									end
								end
								for _, bQ in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }) do
									local sv = bN:FindFirstChild(bQ)
									if sv and sv:IsA("NumberValue") then
										bP.scales[bQ] = sv.Value
									end
								end
								bC.savedAppearance = bP
							end
							for _, bP in _ip(bM:GetChildren()) do
								if bP:IsA("BasePart") and bP.Name ~= "HumanoidRootPart" then
									local bQ = bP.Name:lower()
									if bQ:find("head") or bQ:find("hand") then
										bP.Color = bL.skin
									elseif bQ:find("torso") or bQ:find("arm") then
										bP.Color = bL.shirt
									elseif bQ:find("leg") or bQ:find("foot") then
										bP.Color = bL.pants
									end
								elseif bP:IsA("Shirt") then
									bP.ShirtTemplate = ""
								elseif bP:IsA("Pants") then
									bP.PantsTemplate = ""
								elseif bP:IsA("Accessory") then
									local bQ = bP:FindFirstChild("Handle")
									if bQ and bQ:IsA("BasePart") then
										bQ.Color = bL.hairColor
									end
								end
							end
							for _, bP in _ip({ "BodyHeightScale", "BodyWidthScale", "BodyDepthScale" }) do
								local sv = bN:FindFirstChild(bP)
								if sv and sv:IsA("NumberValue") then
									sv.Value = (bC.savedAppearance.scales[bP] or 1) * bL.scale
								end
							end
							local bP = bO:FindFirstChild("_ZeroMorphAura")
							if bP then
								bP:Destroy()
							end
							local bQ = _iw("ParticleEmitter")
							bQ.Name = "_ZeroMorphAura"
							bQ.Color = ColorSequence.new(bL.auraColor)
							bQ.Rate = 24
							bQ.Lifetime = _NR.new(0.45, 0.9)
							bQ.Speed = _NR.new(2, 5)
							bQ.Size = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0.8),
								NumberSequenceKeypoint.new(1, 0),
							})
							bQ.LightEmission = 0.85
							bQ.Parent = bO
							local bR = bM:FindFirstChild("_ZeroMorphHL")
							if bR then
								bR:Destroy()
							end
							local hl = _iw("Highlight")
							hl.Name = "_ZeroMorphHL"
							hl.FillColor = bL.auraColor
							hl.OutlineColor = bL.auraColor
							hl.FillTransparency = 0.85
							hl.OutlineTransparency = 0.35
							hl.Adornee = bM
							hl.Parent = bM
							aS.MorphSelect = bK
							bC.morphApplied = bK
							return _T
						end
						local function bK()
							bC.glideRunning = _F
							if bC.activeGlideTween then
								_pc(function()
									bC.activeGlideTween:Cancel()
								end)
								bC.activeGlideTween = nil
							end
							local bL = bc()
							if bL then
								local bv = bL:FindFirstChild("_ZeroGlideBV")
								if bv then
									_pc(bv.Destroy, bv)
								end
							end
						end
						local function bL(bM, bN)
							local bO = _tf(bM) == "Instance" and a_(bM) or nil
							local bP = _tf(bM) == "Vector3" and bM
								or (_tf(bM) == "CFrame" and bM.Position)
								or (bO and bO.Position)
							local bQ = bc()
							if not bQ or not bP then
								return _F
							end
							bK()
							local bR = _mc(_tn(bN) or 110, 15, 500)
							local bS = (bP - bQ.Position).Magnitude
							local bT = _mx(0.05, bS / bR)
							bC.glideRunning = _T
							local bU = _cf(bP + _vn(0, 3, 0))
							local tw = aY:Create(bQ, _tw(bT, Enum.EasingStyle.Linear), { CFrame = bU })
							bC.activeGlideTween = tw
							tw.Completed:Once(function()
								bC.glideRunning = _F
								if bC.activeGlideTween == tw then
									bC.activeGlideTween = nil
								end
							end)
							tw:Play()
							return _T
						end
						local function bM(bN)
							local bO = bc()
							if not bO then
								return _F
							end
							local bP = _mc(_tn(bN) or aS.FlingPower or 1400, 100, 5000)
							bO.AssemblyLinearVelocity = _vn(math.random(-35, 35), bP, math.random(-35, 35))
							return _T
						end
						local function bN(bO)
							if type(bO) ~= "string" or bO == "" then
								return nil
							end
							local bP = bO:match("^.-%(@([^%)]+)%)") or bO
							local bQ = aV:FindFirstChild(bP)
							if bQ and bQ ~= a4 then
								return bQ
							end
							local bR = bP:lower()
							for _, bS in _ip(aV:GetPlayers()) do
								if bS ~= a4 then
									if bS.Name:lower() == bR or bS.DisplayName:lower() == bR then
										return bS
									end
								end
							end
							return nil
						end
						local function bO(bP, bQ)
							local bR = bN(bP)
							local bS = bc()
							if not bR or not bS then
								return _F, "Target or character missing"
							end
							local bT = bR.Character
							local bU = bT and a_(bT)
							if not bU then
								return _F, "Target character has no root part"
							end
							if bC.flingActive then
								return _F, "Fling already running"
							end
							bC.flingActive = _T
							local bV = bS.CFrame
							local bW = aS.Noclip
							aS.Noclip = _T
							local bX = _iw("BodyAngularVelocity")
							bX.Name = "_ZeroFlingBAV"
							bX.MaxTorque = _vn(9e9, 9e9, 9e9)
							bX.AngularVelocity = _vn(0, 99999, 0)
							bX.P = 9e6
							bX.Parent = bS
							local bY = _tn(bQ) or 1.4
							_tks(function()
								local bZ = os.clock()
								while os.clock() - bZ < bY and bC.flingActive and not S.Unloaded do
									local b0 = bc()
									local b1 = bR and bR.Character
									local b2 = b1 and a_(b1)
									if not b0 or not b2 then
										break
									end
									if aS.FlingMode == "Under Launch" then
										b0.CFrame = b2.CFrame * _cf(0, -1.5, 0)
										b0.AssemblyLinearVelocity = _vn(0, aS.FlingPower or 1400, 0)
									else
										b0.CFrame = b2.CFrame * _cf(
											math.random(-2, 2) * 0.35,
											0,
											math.random(-2, 2) * 0.35
										)
										b0.AssemblyLinearVelocity =
											_vn(math.random(-120, 120), 220, math.random(-120, 120))
									end
									aX.Heartbeat:Wait()
								end
								if bX and bX.Parent then
									_pc(bX.Destroy, bX)
								end
								local b0 = bc()
								if b0 then
									b0.AssemblyLinearVelocity = _V3.zero
									b0.AssemblyAngularVelocity = _V3.zero
									b0.CFrame = bV
								end
								aS.Noclip = bW
								bC.flingActive = _F
							end)
							return _T
						end
						local function bP(dt)
							local bQ = ba()
							local bR = bc()
							local bS = bd()
							if aS.CustomGravity and bo then
								local bT = _tn(aS.GravityVal) or 196.2
								if _ma(bo.Gravity - bT) > 0.05 then
									bo.Gravity = bT
								end
							end
							if not bQ or not bR or not bS then
								return
							end
							if aS.NoFallDamage then
								local bT = -_ma(_tn(aS.NoFallClamp) or 90)
								local bU = bR.AssemblyLinearVelocity
								if bU.Y < bT then
									bR.AssemblyLinearVelocity = _vn(bU.X, bT, bU.Z)
								end
							end
							if aS.CustomJumpPower then
								if bC.origJumpPower == nil then
									bC.origJumpPower = bS.JumpPower
									bC.origUseJumpPower = bS.UseJumpPower
								end
								bS.UseJumpPower = _T
								bS.JumpPower = _tn(aS.JumpPowerVal) or 65
							end
							if aS.BunnyHop and bS.Health > 0 and bS.MoveDirection.Magnitude > 0.1 then
								if
									bS:GetState() ~= Enum.HumanoidStateType.Freefall
									and bS:GetState() ~= Enum.HumanoidStateType.Jumping
								then
									bS.Jump = _T
								end
							end
							if aS.FreezePlayer then
								if not bR.Anchored then
									bR.Anchored = _T
								end
								bR.AssemblyLinearVelocity = _V3.zero
							end
							if aS.AntiRagdoll then
								local st = bS:GetState()
								if
									st == Enum.HumanoidStateType.Ragdoll
									or st == Enum.HumanoidStateType.FallingDown
									or st == Enum.HumanoidStateType.PlatformStanding
								then
									if not aS.Fly then
										bS:ChangeState(Enum.HumanoidStateType.GettingUp)
									end
								end
								bS.PlatformStand = aS.Fly and _T or _F
							end
							if aS.AntiWaterForce then
								for _, bT in _ip(bR:GetChildren()) do
									if bT:IsA("BodyMover") and bT.Name == "WaterForce" then
										_pc(bT.Destroy, bT)
									end
								end
							end
							if aS.WaterWalk then
								local bT = bE()
								local bU = bR.Position
								local bV = _RP.new()
								bV.FilterType = Enum.RaycastFilterType.Include
								local bW = bo and bo:FindFirstChildOfClass("Terrain")
								if bW then
									bV.FilterDescendantsInstances = { bW }
									local bX = bo:Raycast(bU + _vn(0, 6, 0), _vn(0, -18, 0), bV)
									if bX and bX.Material == Enum.Material.Water then
										bT.CFrame = _cf(bU.X, bX.Position.Y - 0.65, bU.Z)
									else
										bT.CFrame = _cf(bU.X, -9000, bU.Z)
									end
								end
							else
								bF()
							end
							if
								aS.SwimSpeedEnabled
								and bS:GetState() == Enum.HumanoidStateType.Swimming
								and bS.MoveDirection.Magnitude > 0
							then
								local bT = _tn(aS.SwimSpeed) or 55
								bR.AssemblyLinearVelocity = bS.MoveDirection * bT
									+ _vn(0, bR.AssemblyLinearVelocity.Y * 0.4, 0)
							end
							local bT = bS.SeatPart
							if bT and (bT:IsA("VehicleSeat") or bT:IsA("Seat")) then
								local bU = _F
								local bV = bT.Parent
								while bV and bV ~= bo do
									local bW = bV.Name:lower()
									if
										bW:find("boat")
										or bW:find("ship")
										or bW:find("raft")
										or bW:find("skiff")
										or bW:find("sloop")
										or bW:find("brig")
									then
										bU = _T
										break
									end
									bV = bV.Parent
								end
								if bU and aS.BoatSpeedEnabled then
									if bT:IsA("VehicleSeat") then
										if bC.origSeatMaxSpeed[bT] == nil then
											bC.origSeatMaxSpeed[bT] = bT.MaxSpeed
										end
										bT.MaxSpeed = _tn(aS.BoatSpeed) or 95
									end
									if bS.MoveDirection.Magnitude > 0.05 then
										local bW = _tn(aS.BoatSpeed) or 95
										local bX = bT.AssemblyLinearVelocity
										local bY = _vn(bS.MoveDirection.X, 0, bS.MoveDirection.Z)
										if bY.Magnitude > 0.01 then
											bT.AssemblyLinearVelocity = bY.Unit * bW + _vn(0, bX.Y, 0)
										end
									end
								elseif not bU and aS.MountSpeedEnabled then
									if bT:IsA("VehicleSeat") then
										if bC.origSeatMaxSpeed[bT] == nil then
											bC.origSeatMaxSpeed[bT] = bT.MaxSpeed
										end
										bT.MaxSpeed = _tn(aS.MountSpeed) or 70
									end
									if bS.MoveDirection.Magnitude > 0.05 then
										local bW = _tn(aS.MountSpeed) or 70
										local bX = bT.AssemblyLinearVelocity
										local bY = _vn(bS.MoveDirection.X, 0, bS.MoveDirection.Z)
										if bY.Magnitude > 0.01 then
											bT.AssemblyLinearVelocity = bY.Unit * bW + _vn(0, bX.Y, 0)
										end
									end
								end
								bC.lastSeatPart = bT
							elseif bC.lastSeatPart then
								local bU = bC.lastSeatPart
								if bU and bU.Parent and bU:IsA("VehicleSeat") and bC.origSeatMaxSpeed[bU] ~= nil then
									bU.MaxSpeed = bC.origSeatMaxSpeed[bU]
									bC.origSeatMaxSpeed[bU] = nil
								end
								bC.lastSeatPart = nil
							end
							if aS.SpinbotEnabled and not aS.Fly and not bC.flingActive then
								local bU = _tn(aS.SpinSpeed) or 25
								bC.spinAngle = (bC.spinAngle + bU * (dt or 0.016)) % (math.pi * 2)
								bR.CFrame = _cf(bR.Position) * _ca(0, bC.spinAngle, 0)
							end
						end
						bk.setWalkSpeed = function(bQ, bR)
							aS.WalkSpeed = _mc(_tn(bQ) or aS.WalkSpeed or 32, 0, 500)
							if bR ~= nil then
								aS.WalkSpeedEnabled = bR == _T
							end
							if aP and aP.Options and aP.Options.WalkSpeed and aP.Options.WalkSpeed.SetValue then
								_pc(aP.Options.WalkSpeed.SetValue, aP.Options.WalkSpeed, aS.WalkSpeed)
							end
							if
								aP
								and aP.Options
								and aP.Options.WalkSpeedEnabled
								and aP.Options.WalkSpeedEnabled.SetValue
							then
								_pc(
									aP.Options.WalkSpeedEnabled.SetValue,
									aP.Options.WalkSpeedEnabled,
									aS.WalkSpeedEnabled
								)
							end
						end
						bk.setSpeedhack = function(bQ, bR)
							aS.SpeedhackSpeed = _mc(_tn(bQ) or aS.SpeedhackSpeed or 48, 5, 500)
							if bR ~= nil then
								aS.Speedhack = bR == _T
							end
							if
								aP
								and aP.Options
								and aP.Options.SpeedhackSpeed
								and aP.Options.SpeedhackSpeed.SetValue
							then
								_pc(aP.Options.SpeedhackSpeed.SetValue, aP.Options.SpeedhackSpeed, aS.SpeedhackSpeed)
							end
							if aP and aP.Options and aP.Options.Speedhack and aP.Options.Speedhack.SetValue then
								_pc(aP.Options.Speedhack.SetValue, aP.Options.Speedhack, aS.Speedhack)
							end
						end
						bk.setFly = function(bQ, bR)
							if bQ ~= nil then
								aS.FlySpeed = _mc(_tn(bQ) or 75, 10, 500)
							end
							if bR ~= nil then
								aS.Fly = bR == _T
							end
							if aP and aP.Options and aP.Options.FlySpeed and aP.Options.FlySpeed.SetValue then
								_pc(aP.Options.FlySpeed.SetValue, aP.Options.FlySpeed, aS.FlySpeed)
							end
							if aP and aP.Options and aP.Options.Fly and aP.Options.Fly.SetValue then
								_pc(aP.Options.Fly.SetValue, aP.Options.Fly, aS.Fly)
							end
						end
						bk.setNoclip = function(bQ)
							aS.Noclip = bQ == _T
							if aP and aP.Options and aP.Options.Noclip and aP.Options.Noclip.SetValue then
								_pc(aP.Options.Noclip.SetValue, aP.Options.Noclip, aS.Noclip)
							end
						end
						bk.setFreeze = function(bQ)
							aS.FreezePlayer = bQ == _T
							bH(aS.FreezePlayer)
						end
						bk.setInvisible = function(bQ)
							aS.InvisibleChar = bQ == _T
							bG(aS.InvisibleChar)
						end
						bk.setNoFall = function(bQ, bR)
							aS.NoFallDamage = bQ == _T
							if bR ~= nil then
								aS.NoFallClamp = _mc(_tn(bR) or 90, 20, 300)
							end
						end
						bk.setBoatSpeed = function(bQ, bR)
							if bQ ~= nil then
								aS.BoatSpeed = _mc(_tn(bQ) or 95, 16, 400)
							end
							if bR ~= nil then
								aS.BoatSpeedEnabled = bR == _T
							end
						end
						bk.setMountSpeed = function(bQ, bR)
							if bQ ~= nil then
								aS.MountSpeed = _mc(_tn(bQ) or 70, 16, 300)
							end
							if bR ~= nil then
								aS.MountSpeedEnabled = bR == _T
							end
						end
						bk.setGravity = function(bQ, bR)
							if bQ ~= nil then
								aS.GravityVal = _mc(_tn(bQ) or 196.2, 10, 500)
							end
							if bR ~= nil then
								aS.CustomGravity = bR == _T
							end
							if not aS.CustomGravity and bo then
								bo.Gravity = bC.origGravity
							end
						end
						bk.setJumpPower = function(bQ, bR)
							if bQ ~= nil then
								aS.JumpPowerVal = _mc(_tn(bQ) or 65, 10, 400)
							end
							if bR ~= nil then
								aS.CustomJumpPower = bR == _T
							end
							if not aS.CustomJumpPower then
								local bS = bd()
								if bS and bC.origJumpPower ~= nil then
									bS.JumpPower = bC.origJumpPower
									if bC.origUseJumpPower ~= nil then
										bS.UseJumpPower = bC.origUseJumpPower
									end
								end
							end
						end
						bk.applyMorph = bJ
						bk.resetMorph = bI
						bk.flingPlayer = bO
						bk.skyLaunch = bM
						bk.glideTo = bL
						bk.cancelGlide = bK
						bk.applyInvisibility = bG
						bk.applyFreeze = bH
						bk.step = bP
						bk.cleanup = function()
							bC.flingActive = _F
							bK()
							bF()
							if aS.InvisibleChar then
								bG(_F)
								aS.InvisibleChar = _F
							end
							if aS.FreezePlayer then
								bH(_F)
								aS.FreezePlayer = _F
							end
							if aS.MorphSelect and aS.MorphSelect ~= "None" then
								bI()
							end
							if bo then
								bo.Gravity = bC.origGravity
							end
							local bQ = bd()
							if bQ and bC.origJumpPower ~= nil then
								bQ.JumpPower = bC.origJumpPower
								if bC.origUseJumpPower ~= nil then
									bQ.UseJumpPower = bC.origUseJumpPower
								end
							end
							for bR, bS in _pr(bC.origSeatMaxSpeed) do
								if bR and bR.Parent and bR:IsA("VehicleSeat") then
									_pc(function()
										bR.MaxSpeed = bS
									end)
								end
							end
							table.clear(bC.origSeatMaxSpeed)
						end
						if a6 then
							local bQ = a6:AddGroupbox("Physics, Water & Vehicles", "sailboat")
							if bw("NoFallDamage") then
								bQ:AddToggle("NoFallDamage", {
									Text = "No Fall Damage",
									Description = "Negates fall damage by clamping downward velocity",
									Default = _F,
									Callback = function(bR)
										aS.NoFallDamage = bR == _T
									end,
								})
							end
							if bw("NoFallClamp") then
								bQ:AddSlider("NoFallClamp", {
									Text = "Fall Clamp Speed",
									Default = 90,
									Min = 30,
									Max = 200,
									Decimals = 0,
									Callback = function(bR)
										aS.NoFallClamp = _tn(bR) or 90
									end,
								})
							end
							if bw("CustomJumpPower") then
								bQ:AddToggle("CustomJumpPower", {
									Text = "Custom JumpPower",
									Default = _F,
									Callback = function(bR)
										bk.setJumpPower(aS.JumpPowerVal, bR)
									end,
								})
							end
							if bw("JumpPowerVal") then
								bQ:AddSlider("JumpPowerVal", {
									Text = "JumpPower",
									Default = 65,
									Min = 20,
									Max = 300,
									Decimals = 0,
									Callback = function(bR)
										aS.JumpPowerVal = _tn(bR) or 65
									end,
								})
							end
							if bw("CustomGravity") then
								bQ:AddToggle("CustomGravity", {
									Text = "Custom Gravity",
									Default = _F,
									Callback = function(bR)
										bk.setGravity(aS.GravityVal, bR)
									end,
								})
							end
							if bw("GravityVal") then
								bQ:AddSlider("GravityVal", {
									Text = "World Gravity",
									Default = 196,
									Min = 20,
									Max = 400,
									Decimals = 0,
									Callback = function(bR)
										aS.GravityVal = _tn(bR) or 196.2
									end,
								})
							end
							if bw("BunnyHop") then
								bQ:AddToggle("BunnyHop", {
									Text = "Auto Bunny Hop",
									Default = _F,
									Callback = function(bR)
										aS.BunnyHop = bR == _T
									end,
								})
							end
							bQ:AddDivider()
							if bw("WaterWalk") then
								bQ:AddToggle("WaterWalk", {
									Text = "Water Walk",
									Description = "Walk across ocean and water surfaces",
									Default = _F,
									Callback = function(bR)
										aS.WaterWalk = bR == _T
										if not bR then
											bF()
										end
									end,
								})
							end
							if bw("AntiWaterForce") then
								bQ:AddToggle("AntiWaterForce", {
									Text = "Remove Water Currents",
									Description = "Strips WaterForce push bodies",
									Default = _F,
									Callback = function(bR)
										aS.AntiWaterForce = bR == _T
									end,
								})
							end
							if bw("SwimSpeedEnabled") then
								bQ:AddToggle("SwimSpeedEnabled", {
									Text = "Swim Speed Boost",
									Default = _F,
									Callback = function(bR)
										aS.SwimSpeedEnabled = bR == _T
									end,
								})
							end
							if bw("SwimSpeed") then
								bQ:AddSlider("SwimSpeed", {
									Text = "Swim Speed",
									Default = 55,
									Min = 16,
									Max = 200,
									Decimals = 0,
									Callback = function(bR)
										aS.SwimSpeed = _tn(bR) or 55
									end,
								})
							end
							if bw("BoatSpeedEnabled") then
								bQ:AddToggle("BoatSpeedEnabled", {
									Text = "Boat Speed Boost",
									Description = "Boosts boat & ship seat speed",
									Default = _F,
									Callback = function(bR)
										aS.BoatSpeedEnabled = bR == _T
									end,
								})
							end
							if bw("BoatSpeed") then
								bQ:AddSlider("BoatSpeed", {
									Text = "Boat Speed",
									Default = 95,
									Min = 20,
									Max = 300,
									Decimals = 0,
									Callback = function(bR)
										aS.BoatSpeed = _tn(bR) or 95
									end,
								})
							end
							if bw("MountSpeedEnabled") then
								bQ:AddToggle("MountSpeedEnabled", {
									Text = "Mount Speed Boost",
									Description = "Boosts land mount speed",
									Default = _F,
									Callback = function(bR)
										aS.MountSpeedEnabled = bR == _T
									end,
								})
							end
							if bw("MountSpeed") then
								bQ:AddSlider("MountSpeed", {
									Text = "Mount Speed",
									Default = 70,
									Min = 20,
									Max = 250,
									Decimals = 0,
									Callback = function(bR)
										aS.MountSpeed = _tn(bR) or 70
									end,
								})
							end
							local bR = a6:AddGroupbox("Character, Stealth & Morphs", "user")
							if bw("FreezePlayer") then
								bR:AddToggle("FreezePlayer", {
									Text = "Freeze Character",
									Description = "Anchors your character in place",
									Default = _F,
									Callback = function(bS)
										bk.setFreeze(bS)
									end,
								})
							end
							if bw("InvisibleChar") then
								bR:AddToggle("InvisibleChar", {
									Text = "Client Invisibility",
									Description = "Makes your character parts and decals transparent",
									Default = _F,
									Callback = function(bS)
										bk.setInvisible(bS)
									end,
								})
							end
							if bw("AntiRagdoll") then
								bR:AddToggle("AntiRagdoll", {
									Text = "Anti Ragdoll",
									Default = _F,
									Callback = function(bS)
										aS.AntiRagdoll = bS == _T
									end,
								})
							end
							if bw("SpinbotEnabled") then
								bR:AddToggle("SpinbotEnabled", {
									Text = "Spinbot",
									Default = _F,
									Callback = function(bS)
										aS.SpinbotEnabled = bS == _T
									end,
								})
							end
							if bw("SpinSpeed") then
								bR:AddSlider("SpinSpeed", {
									Text = "Spin Speed",
									Default = 25,
									Min = 2,
									Max = 80,
									Decimals = 0,
									Callback = function(bS)
										aS.SpinSpeed = _tn(bS) or 25
									end,
								})
							end
							bR:AddButton({
								Text = "Sky Launch",
								Description = "Launches your character upward",
								Callback = function()
									if not bM(aS.FlingPower) then
										by("Movement", "Character not ready", 2)
									end
								end,
							})
							bR:AddDivider()
							if bw("MorphSelect") then
								bR:AddDropdown("MorphSelect", {
									Text = "Select Morph",
									Values = { "None", "Goku", "Naruto", "Zero Two", "Guts", "Balthazar" },
									Default = aS.MorphSelect or "None",
									Callback = function(bS)
										if type(bS) == "string" then
											aS.MorphSelect = bS
											if bS == "None" then
												bI()
											else
												bJ(bS)
											end
										end
									end,
								})
							end
							bR:AddButton({
								Text = "Apply Morph",
								Callback = function()
									if aS.MorphSelect == "None" or aS.MorphSelect == "" then
										by("Morphs", "Pick a morph first", 2)
									elseif bJ(aS.MorphSelect) then
										by("Morphs", "Applied " .. aS.MorphSelect, 2)
									end
								end,
							})
							bR:AddButton({
								Text = "Reset Morph",
								Description = "Takes the morph off",
								Callback = function()
									bI()
									if
										aP
										and aP.Options
										and aP.Options.MorphSelect
										and aP.Options.MorphSelect.SetValue
									then
										_pc(aP.Options.MorphSelect.SetValue, aP.Options.MorphSelect, "None")
									end
									by("Morphs", "Morph removed", 2)
								end,
							})
							local bS = a6:AddGroupbox("Player Fling", "wind")
							if bw("FlingTarget") then
								bS:AddDropdown("FlingTarget", {
									Text = "Fling Target",
									Values = bh(),
									Default = "",
									Callback = function(bT)
										if type(bT) == "string" then
											aS.FlingTarget = bT
										end
									end,
								})
							end
							if bw("FlingMode") then
								bS:AddDropdown("FlingMode", {
									Text = "Fling Mode",
									Values = { "Spin Launch", "Under Launch" },
									Default = "Spin Launch",
									Callback = function(bT)
										if type(bT) == "string" then
											aS.FlingMode = bT
										end
									end,
								})
							end
							if bw("FlingPower") then
								bS:AddSlider("FlingPower", {
									Text = "Fling Power",
									Default = 1400,
									Min = 300,
									Max = 4000,
									Decimals = 0,
									Callback = function(bT)
										aS.FlingPower = _tn(bT) or 1400
									end,
								})
							end
							bS:AddButton({
								Text = "Refresh Fling Targets",
								Callback = function()
									local bT = bh()
									if
										aP
										and aP.Options
										and aP.Options.FlingTarget
										and aP.Options.FlingTarget.SetValues
									then
										_pc(aP.Options.FlingTarget.SetValues, aP.Options.FlingTarget, bT)
									end
								end,
							})
							bS:AddButton({
								Text = "Fling Selected Player",
								Callback = function()
									local ok, bT = bO(aS.FlingTarget, 1.4)
									if ok then
										by("Fling", "Flinging " .. _ts(aS.FlingTarget), 2)
									else
										by("Fling", _ts(bT or "Select a player first"), 3)
									end
								end,
							})
							bS:AddButton({
								Text = "Stop Fling",
								Callback = function()
									bC.flingActive = _F
								end,
							})
						end
					end
					do
						local bC = {
							"kai guy",
							"old fart",
							"sailor",
							"king sandpod",
							"granny",
							"prism troll",
							"snow cultist",
							"mondo",
							"lost guys",
							"highway son",
							"false believer",
							"patris",
							"shock marauder",
							"big iron",
							"lazurai",
							"archmage",
							"democan",
							"cata",
							"jim",
							"n",
							"viperhead",
							"magma turtle",
							"ice king",
							"thief king",
							"skeleton king",
							"yeti",
							"krab",
							"mush",
							"elite",
							"boss",
						}
						aS.NpcESPColor = aS.NpcESPColor or _cr(130, 255, 160)
						aS.BossESP = aS.BossESP or _F
						aS.BossESPColor = aS.BossESPColor or _cr(255, 55, 95)
						aS.BossSpawnAlert = aS.BossSpawnAlert or _F
						aS.OreESP = aS.OreESP or _F
						aS.OreESPColor = aS.OreESPColor or _cr(255, 215, 70)
						aS.OreESPFilter = aS.OreESPFilter or "All"
						aS.ChestESP = aS.ChestESP or _F
						aS.ChestESPColor = aS.ChestESPColor or _cr(255, 190, 40)
						aS.RiftESP = aS.RiftESP or _F
						aS.RiftESPColor = aS.RiftESPColor or _cr(180, 95, 255)
						aS.MirrorESP = aS.MirrorESP or _F
						aS.MirrorESPColor = aS.MirrorESPColor or _cr(115, 225, 255)
						aS.ESPChamsEnabled = aS.ESPChamsEnabled or _F
						aS.ESPChamsDepthMode = aS.ESPChamsDepthMode or "AlwaysOnTop"
						aS.ESPChamsFillTrans = aS.ESPChamsFillTrans or 0.65
						aS.ESPChamsOutlineTrans = aS.ESPChamsOutlineTrans or 0.10
						aS.ESPDrawingEnabled = aS.ESPDrawingEnabled or _F
						aS.ESPShowBoxes = aS.ESPShowBoxes == nil and _T or aS.ESPShowBoxes
						aS.ESPShowNames = aS.ESPShowNames == nil and _T or aS.ESPShowNames
						aS.ESPShowDistance = aS.ESPShowDistance == nil and _T or aS.ESPShowDistance
						aS.ESPShowHealth = aS.ESPShowHealth == nil and _T or aS.ESPShowHealth
						aS.ESPShowTracers = aS.ESPShowTracers or _F
						aS.ESPTracerOrigin = aS.ESPTracerOrigin or "Bottom"
						local bD = {
							worldInstances = {},
							customTargets = {},
							drawingPool = {},
							watchedContainers = {},
							knownBosses = {},
							lastWorldScan = 0,
							lastChestScan = 0,
							cachedChests = {},
							bossCallbacks = {},
						}
						local function bE()
							local d = bt("Drawing")
							if type(d) == "table" and type(d.new) == "function" then
								return d.new
							end
							return nil
						end
						local function bF(bG)
							if not bG or not bG:IsA("Model") then
								return _F
							end
							if
								bG:GetAttribute("Boss") == _T
								or bG:GetAttribute("IsBoss") == _T
								or bG:GetAttribute("WorldBoss") == _T
							then
								return _T
							end
							local bH = bG:FindFirstChildOfClass("Humanoid") or bG:FindFirstChild("Humanoid")
							if bH and bH.MaxHealth >= 800 then
								return _T
							end
							local bI = (bg and bg(bG) or bG.Name):lower()
							for _, kw in _ip(bC) do
								if kw == "n" then
									if bI == "n" then
										return _T
									end
								elseif bI:find(kw, 1, _T) then
									return _T
								end
							end
							return _F
						end
						local function bG(bH)
							local bI = bD.worldInstances[bH]
							if bI then
								for _, bJ in _ip(bI) do
									_pc(function()
										if bJ and bJ.Parent then
											bJ:Destroy()
										end
									end)
								end
								bD.worldInstances[bH] = nil
							end
						end
						local function bH(bI, bJ, bK, bL, bM)
							if not bJ or not bJ.Parent then
								return
							end
							local bN = a_(bJ)
							if not bN then
								return
							end
							bD.worldInstances[bI] = bD.worldInstances[bI] or {}
							local hl = _iw("Highlight")
							hl.Name = "_ZeroWorldESP_HL"
							hl.FillColor = bL
							hl.OutlineColor = bL
							hl.FillTransparency = _tn(aS.ESPChamsFillTrans) or 0.65
							hl.OutlineTransparency = _tn(aS.ESPChamsOutlineTrans) or 0.10
							if bM == "Occluded" then
								hl.DepthMode = Enum.HighlightDepthMode.Occluded
							else
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							end
							hl.Adornee = bJ
							hl.Parent = bJ
							_tin(bD.worldInstances[bI], hl)
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroWorldESP_BB"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(195, 38)
							bb.StudsOffset = _vn(0, 3.3, 0)
							bb.MaxDistance = _tn(aS.ESPMaxDistance) or 1500
							bb.Adornee = bN
							bb.Parent = bN
							local bO = _iw("TextLabel")
							bO.Size = _us(1, 1)
							bO.BackgroundTransparency = 1
							bO.Text = bK
							bO.TextColor3 = bL
							bO.TextStrokeTransparency = 0.18
							bO.Font = Enum.Font.GothamBold
							bO.TextSize = 13
							bO.Parent = bb
							_tin(bD.worldInstances[bI], bb)
						end
						local function bI(bJ)
							local bK = os.clock()
							if not bJ and (bK - bD.lastChestScan) < 3.5 then
								return bD.cachedChests
							end
							bD.lastChestScan = bK
							local bL = {}
							local bM = {}
							if bo then
								for _, bN in _ip(bo:GetDescendants()) do
									if bN:IsA("ProximityPrompt") then
										local bO = bN.Parent
										local bP = bO and bO:FindFirstAncestorOfClass("Model")
										local bQ = bP or bO
										if bQ and not bM[bQ] then
											local bR = bQ.Name:lower()
											local bS = (bN.ActionText or ""):lower()
											if bR:find("chest") or bS:find("chest") or bR:find("treasure") then
												bM[bQ] = _T
												_tin(bL, bQ)
											end
										end
									end
								end
							end
							bD.cachedChests = bL
							return bL
						end
						local function bJ(bK)
							local bL = bc()
							local bM = _tn(aS.ESPMaxDistance) or 1500
							local bN = aS.ESPChamsDepthMode or "AlwaysOnTop"
							bG("Bosses")
							bG("Ores")
							bG("Chests")
							bG("Rifts")
							bG("Mirrors")
							local bO = {}
							local bP = bf and bf() or {}
							for _, bQ in _ip(bP) do
								if bF(bQ) then
									bO[bQ] = _T
									if aS.BossSpawnAlert and not bD.knownBosses[bQ] then
										bD.knownBosses[bQ] = _T
										local bR = bg and bg(bQ) or bQ.Name
										by("Boss Alert", bR .. " is active in the world!", 5, "Info")
										for _, cb in _ip(bD.bossCallbacks) do
											_pc(cb, bR, bQ)
										end
									end
									if aS.BossESP then
										local bR = a_(bQ)
										if bR then
											local bS = bL and _mf((bR.Position - bL.Position).Magnitude) or 0
											if bS <= bM then
												local bT = bQ:FindFirstChildOfClass("Humanoid")
													or bQ:FindFirstChild("Humanoid")
												local bU = bT and _sf(" [%d/%d]", _mf(bT.Health), _mf(bT.MaxHealth))
													or ""
												bH(
													"Bosses",
													bQ,
													_sf("[BOSS] %s%s (%dm)", bg(bQ), bU, bS),
													aS.BossESPColor,
													bN
												)
											end
										end
									end
								end
							end
							for bQ in _pr(bD.knownBosses) do
								if not bO[bQ] or not bQ.Parent then
									bD.knownBosses[bQ] = nil
								end
							end
							if aS.OreESP and bo then
								local bQ = bo:FindFirstChild("Ores")
								if bQ then
									local bR = _ts(aS.OreESPFilter or "All")
									for _, bS in _ip(bQ:GetChildren()) do
										if bR == "All" or bR == "" or bS.Name == bR then
											for _, bT in _ip(bS:GetChildren()) do
												local hp = bT:GetAttribute("HP")
												if bT:IsA("Model") and (hp == nil or hp > 0) then
													local bU = a_(bT)
													if bU then
														local bV = bL and _mf((bU.Position - bL.Position).Magnitude)
															or 0
														if bV <= bM then
															local bW = hp and (" [" .. _ts(_mf(hp)) .. " HP]") or ""
															bH(
																"Ores",
																bT,
																_sf("%s (%s)%s (%dm)", bT.Name, bS.Name, bW, bV),
																aS.OreESPColor,
																bN
															)
														end
													end
												end
											end
										end
									end
								end
							end
							if aS.ChestESP then
								for _, bQ in _ip(bI(bK)) do
									if bQ and bQ.Parent then
										local bR = a_(bQ)
										if bR then
											local bS = bL and _mf((bR.Position - bL.Position).Magnitude) or 0
											if bS <= bM then
												bH("Chests", bQ, _sf("%s (%dm)", bQ.Name, bS), aS.ChestESPColor, bN)
											end
										end
									end
								end
							end
							if aS.RiftESP and bo then
								for _, bQ in _ip(bo:GetChildren()) do
									if bQ:IsA("BasePart") and bQ.Name:match("RiftSpawn") then
										local bR = bL and _mf((bQ.Position - bL.Position).Magnitude) or 0
										if bR <= bM then
											bH("Rifts", bQ, _sf("%s (%dm)", bQ.Name, bR), aS.RiftESPColor, bN)
										end
									end
								end
							end
							if aS.MirrorESP and bo then
								local bQ = bo:FindFirstChild("Mirrors")
								if bQ then
									for _, bR in _ip(bQ:GetChildren()) do
										local bS = a_(bR)
										if bS then
											local bT = bL and _mf((bS.Position - bL.Position).Magnitude) or 0
											if bT <= bM then
												bH(
													"Mirrors",
													bR,
													_sf("Mirror: %s (%dm)", bR.Name, bT),
													aS.MirrorESPColor,
													bN
												)
											end
										end
									end
								end
							end
						end
						local function bK()
							if not bo then
								return
							end
							local bL = _tn(aS.ESPChamsFillTrans) or 0.65
							local bM = _tn(aS.ESPChamsOutlineTrans) or 0.10
							local bN = (aS.ESPChamsDepthMode == "Occluded") and Enum.HighlightDepthMode.Occluded
								or Enum.HighlightDepthMode.AlwaysOnTop
							for _, bO in _pr(bD.worldInstances) do
								for _, bP in _ip(bO) do
									if bP and bP.Parent and bP:IsA("Highlight") then
										bP.FillTransparency = bL
										bP.OutlineTransparency = bM
										bP.DepthMode = bN
									end
								end
							end
							for _, bO in _pr(bD.customTargets) do
								if bO.hl and bO.hl.Parent then
									bO.hl.FillTransparency = bL
									bO.hl.OutlineTransparency = bM
									bO.hl.DepthMode = bN
								end
							end
						end
						local function bL(bM)
							local bN = bD.drawingPool[bM]
							if not bN then
								return
							end
							for _, bO in _pr(bN.drawings) do
								_pc(function()
									bO.Visible = _F
									bO:Remove()
								end)
							end
							bD.drawingPool[bM] = nil
						end
						local function bM()
							local bN = {}
							for k in _pr(bD.drawingPool) do
								_tin(bN, k)
							end
							for _, k in _ip(bN) do
								bL(k)
							end
						end
						local function bN(bO, bP)
							local bQ = bD.drawingPool[bO]
							if bQ then
								return bQ
							end
							local bR = bP("Square")
							bR.Visible = _F
							bR.Filled = _F
							bR.Thickness = 3
							bR.Color = _cn(0, 0, 0)
							local bS = bP("Square")
							bS.Visible = _F
							bS.Filled = _F
							bS.Thickness = 1.4
							local bT = bP("Text")
							bT.Visible = _F
							bT.Center = _T
							bT.Outline = _T
							bT.Size = 13
							local bU = bP("Text")
							bU.Visible = _F
							bU.Center = _T
							bU.Outline = _T
							bU.Size = 12
							local bV = bP("Square")
							bV.Visible = _F
							bV.Filled = _T
							bV.Color = _cn(0, 0, 0)
							local bW = bP("Square")
							bW.Visible = _F
							bW.Filled = _T
							local bX = bP("Line")
							bX.Visible = _F
							bX.Thickness = 1.2
							local bY = {
								drawings = { boxOutline = bR, box = bS, nameText = bT, distText = bU, hpBg = bV, hpBar = bW, tracer = bX },
							}
							bD.drawingPool[bO] = bY
							return bY
						end
						local function bO(bP, bQ)
							if not bQ or not bQ.Parent then
								return nil
							end
							local cf, bR
							if bQ:IsA("Model") then
								local ok, c, s = _pc(bQ.GetBoundingBox, bQ)
								if ok and c and s then
									cf = c
									bR = _vn(_mn(s.X, 14), _mn(s.Y, 16), _mn(s.Z, 14))
								end
							end
							if not cf then
								local bS = a_(bQ)
								if not bS then
									return nil
								end
								cf = bS.CFrame
								bR = bS.Size
							end
							local bS = bR * 0.5
							local bT = {
								cf * _vn(-bS.X, -bS.Y, -bS.Z),
								cf * _vn(bS.X, -bS.Y, -bS.Z),
								cf * _vn(-bS.X, bS.Y, -bS.Z),
								cf * _vn(bS.X, bS.Y, -bS.Z),
								cf * _vn(-bS.X, -bS.Y, bS.Z),
								cf * _vn(bS.X, -bS.Y, bS.Z),
								cf * _vn(-bS.X, bS.Y, bS.Z),
								cf * _vn(bS.X, bS.Y, bS.Z),
							}
							local bU, bV = math.huge, math.huge
							local bW, bX = -math.huge, -math.huge
							local bY = _F
							for _, bZ in _ip(bT) do
								local vp, b0 = bP:WorldToViewportPoint(bZ)
								if vp.Z > 0 then
									if b0 then
										bY = _T
									end
									if vp.X < bU then
										bU = vp.X
									end
									if vp.Y < bV then
										bV = vp.Y
									end
									if vp.X > bW then
										bW = vp.X
									end
									if vp.Y > bX then
										bX = vp.Y
									end
								end
							end
							if not bY or bU == math.huge then
								return nil
							end
							local w = _mx(8, bW - bU)
							local h = _mx(10, bX - bV)
							return bU, bV, w, h, cf.Position
						end
						local function bP()
							local bQ = {}
							if aS.PlayerESP then
								for _, bR in _ip(aV:GetPlayers()) do
									if bR ~= a4 and bR.Character then
										local bS = bR.Character:FindFirstChildOfClass("Humanoid")
										_tin(
											bQ,
											{ obj = bR.Character, label = bR.DisplayName, color = aS.PlayerESPColor, hum = bS }
										)
									end
								end
							end
							if aS.MobESP or aS.BossESP then
								for _, bR in _ip(bf and bf() or {}) do
									local bS = bF(bR)
									if (bS and aS.BossESP) or (not bS and aS.MobESP) then
										local bT = bR:FindFirstChildOfClass("Humanoid") or bR:FindFirstChild("Humanoid")
										local bU = bg and bg(bR) or bR.Name
										_tin(
											bQ,
											{
												obj = bR,
												label = bS and ("[BOSS] " .. bU) or bU,
												color = bS and aS.BossESPColor or aS.MobESPColor,
												hum = bT,
											}
										)
									end
								end
							end
							for bR, bS in _pr(bD.customTargets) do
								if bR and bR.Parent then
									_tin(
										bQ,
										{
											obj = bR,
											label = bS.label,
											color = bS.color,
											hum = bR:FindFirstChildOfClass("Humanoid"),
										}
									)
								end
							end
							return bQ
						end
						local function bQ()
							if not aS.ESPDrawingEnabled then
								if next(bD.drawingPool) ~= nil then
									bM()
								end
								return
							end
							local bR = bE()
							local bS = bx()
							if not bR or not bS then
								return
							end
							local bT = bc()
							local bU = _tn(aS.ESPMaxDistance) or 1500
							local bV = bS.ViewportSize
							local bW
							if aS.ESPTracerOrigin == "Center" then
								bW = _v2(bV.X * 0.5, bV.Y * 0.5)
							elseif aS.ESPTracerOrigin == "Top" then
								bW = _v2(bV.X * 0.5, 0)
							else
								bW = _v2(bV.X * 0.5, bV.Y)
							end
							local bX = {}
							for _, bY in _ip(bP()) do
								local bZ = bY.obj
								local x, y, w, h, b0 = bO(bS, bZ)
								if x and b0 then
									local b1 = bT and (b0 - bT.Position).Magnitude or 0
									if b1 <= bU then
										bX[bZ] = _T
										local b2 = bN(bZ, bR)
										local d = b2.drawings
										local b3 = aS.ESPShowBoxes
										d.boxOutline.Visible = b3
										d.box.Visible = b3
										if b3 then
											d.boxOutline.Position = _v2(x, y)
											d.boxOutline.Size = _v2(w, h)
											d.box.Position = _v2(x, y)
											d.box.Size = _v2(w, h)
											d.box.Color = bY.color
										end
										d.nameText.Visible = aS.ESPShowNames
										if aS.ESPShowNames then
											d.nameText.Text = bY.label
											d.nameText.Color = bY.color
											d.nameText.Position = _v2(x + w * 0.5, y - 15)
										end
										d.distText.Visible = aS.ESPShowDistance
										if aS.ESPShowDistance then
											d.distText.Text = _sf("%dm", _mf(b1))
											d.distText.Color = _cr(235, 235, 235)
											d.distText.Position = _v2(x + w * 0.5, y + h + 2)
										end
										local b4 = bY.hum
										local b5 = aS.ESPShowHealth and b4 and b4.MaxHealth > 0
										d.hpBg.Visible = b5 == _T
										d.hpBar.Visible = b5 == _T
										if b5 then
											local b6 = _mc(b4.Health / b4.MaxHealth, 0, 1)
											local b7 = _mx(2, h * b6)
											d.hpBg.Position = _v2(x - 6, y - 1)
											d.hpBg.Size = _v2(4, h + 2)
											d.hpBar.Position = _v2(x - 5, y + (h - b7))
											d.hpBar.Size = _v2(2, b7)
											d.hpBar.Color = _cr(_mf((1 - b6) * 255), _mf(b6 * 255), 55)
										end
										d.tracer.Visible = aS.ESPShowTracers == _T
										if aS.ESPShowTracers then
											d.tracer.From = bW
											d.tracer.To = _v2(x + w * 0.5, y + h)
											d.tracer.Color = bY.color
										end
									end
								end
							end
							for bY in _pr(bD.drawingPool) do
								if not bX[bY] then
									bL(bY)
								end
							end
						end
						local function bR(bS)
							local bT = bD.customTargets[bS]
							if bT then
								if bT.hl and bT.hl.Parent then
									_pc(bT.hl.Destroy, bT.hl)
								end
								if bT.bb and bT.bb.Parent then
									_pc(bT.bb.Destroy, bT.bb)
								end
								if bT.conn then
									_pc(function()
										bT.conn:Disconnect()
									end)
								end
								bD.customTargets[bS] = nil
							end
							bL(bS)
						end
						local function bS(bT, bU)
							if _tf(bT) ~= "Instance" or not bT.Parent then
								return nil
							end
							bU = type(bU) == "table" and bU or {}
							bR(bT)
							local bV = a_(bT)
							if not bV then
								return nil
							end
							local bW = bU.color or _cr(255, 85, 85)
							local bX = _ts(bU.text or bT.Name)
							local hl = _iw("Highlight")
							hl.Name = "_ZeroCustomESP_HL"
							hl.FillColor = bW
							hl.OutlineColor = bW
							hl.FillTransparency = _tn(aS.ESPChamsFillTrans) or 0.65
							hl.OutlineTransparency = _tn(aS.ESPChamsOutlineTrans) or 0.10
							hl.DepthMode = (aS.ESPChamsDepthMode == "Occluded") and Enum.HighlightDepthMode.Occluded
								or Enum.HighlightDepthMode.AlwaysOnTop
							hl.Adornee = bT
							hl.Parent = bT
							local bb = _iw("BillboardGui")
							bb.Name = "_ZeroCustomESP_BB"
							bb.AlwaysOnTop = _T
							bb.Size = _uo(180, 34)
							bb.StudsOffset = _vn(0, 3, 0)
							bb.MaxDistance = _tn(bU.maxDistance) or _tn(aS.ESPMaxDistance) or 1500
							bb.Adornee = bV
							bb.Parent = bV
							local bY = _iw("TextLabel")
							bY.Size = _us(1, 1)
							bY.BackgroundTransparency = 1
							bY.Text = bX
							bY.TextColor3 = bW
							bY.TextStrokeTransparency = 0.2
							bY.Font = Enum.Font.GothamBold
							bY.TextSize = 13
							bY.Parent = bb
							local bZ = bT.AncestryChanged:Connect(function(_, b0)
								if not b0 then
									bR(bT)
								end
							end)
							bD.customTargets[bT] = { hl = hl, bb = bb, label = bX, color = bW, conn = bZ }
							return bD.customTargets[bT]
						end
						local function bT(bU, bV)
							local bW = bU
							if type(bU) == "string" and bo then
								bW = bo:FindFirstChild(bU, _T)
							end
							if _tf(bW) ~= "Instance" then
								return 0
							end
							local bX = 0
							for _, bY in _ip(bW:GetChildren()) do
								if bS(bY, bV) then
									bX += 1
								end
							end
							if not bD.watchedContainers[bW] then
								bD.watchedContainers[bW] = bW.ChildAdded:Connect(function(bY)
									_tkw(0.15)
									if bY and bY.Parent then
										bS(bY, bV)
									end
								end)
							end
							return bX
						end
						local function bU(bV)
							local bW = 0
							for _, bX in _ip(aV:GetPlayers()) do
								if bX ~= a4 then
									if bX.Character and bS(bX.Character, bV) then
										bW += 1
									end
									if not bD.watchedContainers[bX] then
										bD.watchedContainers[bX] = bX.CharacterAdded:Connect(function(bY)
											_tkw(0.3)
											if bY and bY.Parent then
												bS(bY, bV)
											end
										end)
									end
								end
							end
							return bW
						end
						local function bV()
							local bW = {}
							for k in _pr(bD.customTargets) do
								_tin(bW, k)
							end
							for _, k in _ip(bW) do
								bR(k)
							end
							for k, c in _pr(bD.watchedContainers) do
								_pc(function()
									if c and c.Disconnect then
										c:Disconnect()
									end
								end)
								bD.watchedContainers[k] = nil
							end
						end
						bl.esp = bS
						bl.unesp = bR
						bl.espAll = bT
						bl.espPlayers = bU
						bl.clearCustomESP = bV
						bl.refreshWorldESP = bJ
						bl.syncChamsAppearance = bK
						bl.onBossSpawn = function(cb)
							if type(cb) == "function" then
								_tin(bD.bossCallbacks, cb)
							end
						end
						bl.stepWorldESP = function()
							local bW = os.clock()
							if (bW - bD.lastWorldScan) < 0.85 then
								return
							end
							bD.lastWorldScan = bW
							if
								aS.BossESP
								or aS.BossSpawnAlert
								or aS.OreESP
								or aS.ChestESP
								or aS.RiftESP
								or aS.MirrorESP
							then
								bJ(_F)
							end
						end
						bl.renderDrawingESP = bQ
						bl.cleanupESP = function()
							bM()
							bV()
							bG("Bosses")
							bG("Ores")
							bG("Chests")
							bG("Rifts")
							bG("Mirrors")
							table.clear(bD.knownBosses)
							table.clear(bD.cachedChests)
						end
						if a7 then
							local bW = a7:AddGroupbox("World & Resource ESP", "compass")
							if bw("NpcESPColor") then
								bW:AddColorPicker("NpcESPColor", {
									Text = "NPC ESP Color",
									Default = aS.NpcESPColor,
									Callback = function(bX)
										aS.NpcESPColor = bX
									end,
								})
							end
							if bw("BossESP") then
								bW:AddToggle("BossESP", {
									Text = "Boss ESP",
									Description = "Highlights world bosses with HP and distance",
									Default = _F,
									Callback = function(bX)
										aS.BossESP = bX == _T
										if not bX then
											bG("Bosses")
										else
											bJ(_F)
										end
									end,
								})
							end
							if bw("BossESPColor") then
								bW:AddColorPicker("BossESPColor", {
									Text = "Boss ESP Color",
									Default = aS.BossESPColor,
									Callback = function(bX)
										aS.BossESPColor = bX
									end,
								})
							end
							if bw("BossSpawnAlert") then
								bW:AddToggle("BossSpawnAlert", {
									Text = "Boss Spawn Alerts",
									Description = "Notifies when a boss spawns or enters workspace",
									Default = _F,
									Callback = function(bX)
										aS.BossSpawnAlert = bX == _T
									end,
								})
							end
							if bw("OreESP") then
								bW:AddToggle("OreESP", {
									Text = "Ore ESP",
									Description = "Highlights active ore nodes with HP",
									Default = _F,
									Callback = function(bX)
										aS.OreESP = bX == _T
										if not bX then
											bG("Ores")
										else
											bJ(_F)
										end
									end,
								})
							end
							if bw("OreESPColor") then
								bW:AddColorPicker("OreESPColor", {
									Text = "Ore ESP Color",
									Default = aS.OreESPColor,
									Callback = function(bX)
										aS.OreESPColor = bX
									end,
								})
							end
							if bw("OreESPFilter") then
								local bX = { "All" }
								if bo then
									local bY = bo:FindFirstChild("Ores")
									if bY then
										for _, z in _ip(bY:GetChildren()) do
											_tin(bX, z.Name)
										end
									end
								end
								bW:AddDropdown("OreESPFilter", {
									Text = "Ore Zone Filter",
									Values = bX,
									Default = "All",
									Callback = function(bY)
										if type(bY) == "string" then
											aS.OreESPFilter = bY
											if aS.OreESP then
												bJ(_F)
											end
										end
									end,
								})
							end
							if bw("ChestESP") then
								bW:AddToggle("ChestESP", {
									Text = "Chest ESP",
									Description = "Highlights gold and treasure chests",
									Default = _F,
									Callback = function(bX)
										aS.ChestESP = bX == _T
										if not bX then
											bG("Chests")
										else
											bJ(_T)
										end
									end,
								})
							end
							if bw("ChestESPColor") then
								bW:AddColorPicker("ChestESPColor", {
									Text = "Chest ESP Color",
									Default = aS.ChestESPColor,
									Callback = function(bX)
										aS.ChestESPColor = bX
									end,
								})
							end
							if bw("RiftESP") then
								bW:AddToggle("RiftESP", {
									Text = "Rift ESP",
									Default = _F,
									Callback = function(bX)
										aS.RiftESP = bX == _T
										if not bX then
											bG("Rifts")
										else
											bJ(_F)
										end
									end,
								})
							end
							if bw("RiftESPColor") then
								bW:AddColorPicker("RiftESPColor", {
									Text = "Rift ESP Color",
									Default = aS.RiftESPColor,
									Callback = function(bX)
										aS.RiftESPColor = bX
									end,
								})
							end
							if bw("MirrorESP") then
								bW:AddToggle("MirrorESP", {
									Text = "Mirror ESP",
									Default = _F,
									Callback = function(bX)
										aS.MirrorESP = bX == _T
										if not bX then
											bG("Mirrors")
										else
											bJ(_F)
										end
									end,
								})
							end
							if bw("MirrorESPColor") then
								bW:AddColorPicker("MirrorESPColor", {
									Text = "Mirror ESP Color",
									Default = aS.MirrorESPColor,
									Callback = function(bX)
										aS.MirrorESPColor = bX
									end,
								})
							end
							local bX = a7:AddGroupbox("2D Drawing & Chams Style", "box")
							if bw("ESPDrawingEnabled") then
								bX:AddToggle("ESPDrawingEnabled", {
									Text = "2D Drawing Overlay",
									Description = "Renders 2D boxes, healthbars & tracers (if Drawing API supported)",
									Default = _F,
									Callback = function(bY)
										aS.ESPDrawingEnabled = bY == _T
										if not bY then
											bM()
										end
									end,
								})
							end
							if bw("ESPShowBoxes") then
								bX:AddToggle("ESPShowBoxes", {
									Text = "2D Boxes",
									Default = _T,
									Callback = function(bY)
										aS.ESPShowBoxes = bY == _T
									end,
								})
							end
							if bw("ESPShowNames") then
								bX:AddToggle("ESPShowNames", {
									Text = "2D Name Labels",
									Default = _T,
									Callback = function(bY)
										aS.ESPShowNames = bY == _T
									end,
								})
							end
							if bw("ESPShowDistance") then
								bX:AddToggle("ESPShowDistance", {
									Text = "2D Distance Labels",
									Default = _T,
									Callback = function(bY)
										aS.ESPShowDistance = bY == _T
									end,
								})
							end
							if bw("ESPShowHealth") then
								bX:AddToggle("ESPShowHealth", {
									Text = "2D Health Bars",
									Default = _T,
									Callback = function(bY)
										aS.ESPShowHealth = bY == _T
									end,
								})
							end
							if bw("ESPShowTracers") then
								bX:AddToggle("ESPShowTracers", {
									Text = "Tracers",
									Default = _F,
									Callback = function(bY)
										aS.ESPShowTracers = bY == _T
									end,
								})
							end
							if bw("ESPTracerOrigin") then
								bX:AddDropdown("ESPTracerOrigin", {
									Text = "Tracer Origin",
									Values = { "Bottom", "Center", "Top" },
									Default = "Bottom",
									Callback = function(bY)
										if type(bY) == "string" then
											aS.ESPTracerOrigin = bY
										end
									end,
								})
							end
							bX:AddDivider()
							if bw("ESPChamsDepthMode") then
								bX:AddDropdown("ESPChamsDepthMode", {
									Text = "Chams Depth Mode",
									Values = { "AlwaysOnTop", "Occluded" },
									Default = "AlwaysOnTop",
									Callback = function(bY)
										if type(bY) == "string" then
											aS.ESPChamsDepthMode = bY
											bK()
										end
									end,
								})
							end
							if bw("ESPChamsFillTrans") then
								bX:AddSlider("ESPChamsFillTrans", {
									Text = "Chams Fill Transparency",
									Default = 0.65,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(bY)
										aS.ESPChamsFillTrans = _tn(bY) or 0.65
										bK()
									end,
								})
							end
							if bw("ESPChamsOutlineTrans") then
								bX:AddSlider("ESPChamsOutlineTrans", {
									Text = "Chams Outline Transparency",
									Default = 0.10,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(bY)
										aS.ESPChamsOutlineTrans = _tn(bY) or 0.10
										bK()
									end,
								})
							end
						end
					end
					do
						local bC = bx()
						local bD = {
							origFOV = bC and bC.FieldOfView or 70,
							origMaxZoom = a4 and a4.CameraMaxZoomDistance or 128,
							origDevOcclusion = a4 and a4.DevCameraOcclusionMode or Enum.DevCameraOcclusionMode.Zoom,
							origGlobalShadows = aZ.GlobalShadows,
							origClockTime = aZ.ClockTime,
							origAmbient = aZ.Ambient,
							origOutdoorAmbient = aZ.OutdoorAmbient,
							savedPostFx = {},
							savedMaterials = {},
							savedParticles = {},
							savedTerrain = nil,
							freecamActive = _F,
							freecamCF = nil,
							freecamOrigType = nil,
							freecamOrigSubj = nil,
							freecamYaw = 0,
							freecamPitch = 0,
							weatherLayer = nil,
							weatherRun = 0,
						}
						aS.CustomFOVEnabled = aS.CustomFOVEnabled or _F
						aS.CameraFOV = aS.CameraFOV or 70
						aS.UnlockZoom = aS.UnlockZoom or _F
						aS.MaxZoomDistance = aS.MaxZoomDistance or 500
						aS.InvisicamEnabled = aS.InvisicamEnabled or _F
						aS.FreecamEnabled = aS.FreecamEnabled or _F
						aS.FreecamSpeed = aS.FreecamSpeed or 65
						aS.CustomTimeEnabled = aS.CustomTimeEnabled or _F
						aS.ClockTimeVal = aS.ClockTimeVal or 14
						aS.NoShadows = aS.NoShadows or _F
						aS.CustomAmbientEnabled = aS.CustomAmbientEnabled or _F
						aS.CustomAmbientColor = aS.CustomAmbientColor or _cr(165, 165, 185)
						aS.DisableAtmosphere = aS.DisableAtmosphere or _F
						aS.PerfBoostEnabled = aS.PerfBoostEnabled or _F
						aS.DisableParticles = aS.DisableParticles or _F
						aS.LowTextures = aS.LowTextures or _F
						aS.FPSCapEnabled = aS.FPSCapEnabled or _F
						aS.FPSCapVal = aS.FPSCapVal or 144
						aS.UIWeatherKind = aS.UIWeatherKind or "Off"
						aS.UIWeatherArea = aS.UIWeatherArea or "Fullscreen"
						aS.UIWeatherAmount = aS.UIWeatherAmount or 1.0
						local function bE(bF)
							for _, bG in _ip(aZ:GetChildren()) do
								if
									bG:IsA("PostEffect")
									or bG:IsA("BloomEffect")
									or bG:IsA("BlurEffect")
									or bG:IsA("ColorCorrectionEffect")
									or bG:IsA("SunRaysEffect")
									or bG:IsA("DepthOfFieldEffect")
								then
									if bF then
										if bD.savedPostFx[bG] == nil then
											bD.savedPostFx[bG] = bG.Enabled
										end
										bG.Enabled = _F
									else
										local bH = bD.savedPostFx[bG]
										if bH ~= nil then
											bG.Enabled = bH
											bD.savedPostFx[bG] = nil
										end
									end
								elseif bG:IsA("Atmosphere") then
									if bF then
										if bD.savedPostFx[bG] == nil then
											bD.savedPostFx[bG] = bG.Density
										end
										bG.Density = 0
									else
										local bH = bD.savedPostFx[bG]
										if bH ~= nil then
											bG.Density = bH
											bD.savedPostFx[bG] = nil
										end
									end
								end
							end
						end
						local function bF(bG, bH, bI)
							if bo then
								local bJ = bo:FindFirstChildOfClass("Terrain")
								if bJ then
									if bI then
										if not bD.savedTerrain then
											bD.savedTerrain = {
												waveSize = bJ.WaterWaveSize,
												waveSpeed = bJ.WaterWaveSpeed,
												reflectance = bJ.WaterReflectance,
												transparency = bJ.WaterTransparency,
											}
										end
										bJ.WaterWaveSize = 0
										bJ.WaterWaveSpeed = 0
										bJ.WaterReflectance = 0
										bJ.WaterTransparency = 0.25
									elseif bD.savedTerrain then
										bJ.WaterWaveSize = bD.savedTerrain.waveSize
										bJ.WaterWaveSpeed = bD.savedTerrain.waveSpeed
										bJ.WaterReflectance = bD.savedTerrain.reflectance
										bJ.WaterTransparency = bD.savedTerrain.transparency
										bD.savedTerrain = nil
									end
								end
								for _, bK in _ip(bo:GetDescendants()) do
									if
										bK:IsA("ParticleEmitter")
										or bK:IsA("Trail")
										or bK:IsA("Beam")
										or bK:IsA("Fire")
										or bK:IsA("Smoke")
										or bK:IsA("Sparkles")
									then
										if bG then
											if bD.savedParticles[bK] == nil then
												bD.savedParticles[bK] = bK.Enabled
											end
											bK.Enabled = _F
										else
											local bL = bD.savedParticles[bK]
											if bL ~= nil then
												bK.Enabled = bL
												bD.savedParticles[bK] = nil
											end
										end
									elseif bK:IsA("BasePart") and not bK:IsDescendantOf(aV) then
										if bH then
											if bD.savedMaterials[bK] == nil then
												bD.savedMaterials[bK] =
													{ mat = bK.Material, castShadow = bK.CastShadow }
											end
											bK.Material = Enum.Material.SmoothPlastic
											bK.CastShadow = _F
										else
											local bL = bD.savedMaterials[bK]
											if bL then
												bK.Material = bL.mat
												bK.CastShadow = bL.castShadow
												bD.savedMaterials[bK] = nil
											end
										end
									end
								end
							end
						end
						local function bG(bH, bI)
							local bJ = bt("setfpscap")
							if type(bJ) == "function" then
								if bH then
									_pc(bJ, _mc(_tn(bI) or 144, 15, 999))
								else
									_pc(bJ, 60)
								end
							end
						end
						local function bH(bI)
							local bJ = bx()
							local bK = bc()
							if bI then
								if not bJ then
									return
								end
								bD.freecamOrigType = bJ.CameraType
								bD.freecamOrigSubj = bJ.CameraSubject
								bD.freecamCF = bJ.CFrame
								local rx, ry = bJ.CFrame:ToOrientation()
								bD.freecamPitch = rx
								bD.freecamYaw = ry
								bJ.CameraType = Enum.CameraType.Scriptable
								if bK then
									bK.Anchored = _T
								end
								bD.freecamActive = _T
							else
								bD.freecamActive = _F
								if bJ and bD.freecamOrigType then
									bJ.CameraType = bD.freecamOrigType
									if bD.freecamOrigSubj then
										bJ.CameraSubject = bD.freecamOrigSubj
									end
								end
								if bK and not aS.FreezePlayer then
									bK.Anchored = _F
								end
								bD.freecamCF = nil
							end
						end
						local function bI()
							bD.weatherRun += 1
							if bD.weatherLayer then
								_pc(function()
									if bD.weatherLayer.Parent then
										bD.weatherLayer:Destroy()
									end
								end)
								bD.weatherLayer = nil
							end
						end
						local bJ = {
							Snow = { count = { 34, 18 }, color = _cr(235, 244, 255), size = _v2(4, 4), speedY = 65, driftX = 18 },
							Rain = { count = { 46, 24 }, color = _cr(150, 200, 255), size = _v2(2, 14), speedY = 320, driftX = -45 },
							Embers = { count = { 28, 14 }, color = _cr(255, 145, 55), size = _v2(4, 4), speedY = -70, driftX = 24 },
							Stars = { count = { 30, 16 }, color = _cr(255, 245, 195), size = _v2(3, 3), speedY = 20, driftX = 8 },
						}
						local function bK(bL, bM, bN)
							bI()
							if bL == "Off" or not bJ[bL] or not aQ then
								return
							end
							local bO = bJ[bL]
							local bP = bM == "Inside UI"
							local bQ = bP and (aQ.Main or aQ.Gui) or aQ.Gui
							if not bQ then
								return
							end
							local bR = _iw("Frame")
							bR.Name = "_ZeroWeatherLayer"
							bR.Size = _us(1, 1)
							bR.BackgroundTransparency = 1
							bR.ClipsDescendants = _T
							bR.ZIndex = 40
							bR.Parent = bQ
							bD.weatherLayer = bR
							local bS = bD.weatherRun
							local bT = bP and bO.count[2] or bO.count[1]
							local bU = _mx(1, _mf(bT * (_tn(bN) or 1)))
							for _ = 1, bU do
								_tks(function()
									while bD.weatherRun == bS and bR.Parent and not S.Unloaded do
										local bV = _iw("Frame")
										bV.BorderSizePixel = 0
										bV.BackgroundColor3 = bO.color
										bV.BackgroundTransparency = 0.35
										bV.Size = _uo(bO.size.X, bO.size.Y)
										local bW = math.random()
										local bX = bO.speedY >= 0 and -0.05 or 1.05
										local bY = bO.speedY >= 0 and 1.05 or -0.05
										local bZ = _mc(bW + (bO.driftX / 1000), 0, 1)
										bV.Position = _us(bW, bX)
										bV.ZIndex = 41
										bV.Parent = bR
										local b0 = _iw("UICorner")
										b0.CornerRadius = UDim.new(1, 0)
										b0.Parent = bV
										local b1 =
											_mc(450 / _mx(20, _ma(bO.speedY)) * (0.75 + math.random() * 0.5), 0.7, 8)
										local tw =
											aY:Create(bV, _tw(b1, Enum.EasingStyle.Linear), { Position = _us(bZ, bY) })
										tw:Play()
										tw.Completed:Wait()
										_pc(bV.Destroy, bV)
										_tkw(math.random() * 0.25)
									end
								end)
							end
						end
						local function bL(dt)
							local bM = bx()
							if bM then
								if aS.CustomFOVEnabled then
									local bN = _mc(_tn(aS.CameraFOV) or 70, 25, 120)
									if _ma(bM.FieldOfView - bN) > 0.05 then
										bM.FieldOfView = bN
									end
								end
								if bD.freecamActive and bD.freecamCF then
									local bN = a0:GetMouseDelta()
									if a0:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
										bD.freecamYaw -= bN.X * 0.0035
										bD.freecamPitch = _mc(bD.freecamPitch - bN.Y * 0.0035, -1.45, 1.45)
									end
									local bO = _CF.fromOrientation(bD.freecamPitch, bD.freecamYaw, 0)
									local bP = _V3.zero
									if a0:IsKeyDown(Enum.KeyCode.W) then
										bP += bO.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.S) then
										bP -= bO.LookVector
									end
									if a0:IsKeyDown(Enum.KeyCode.A) then
										bP -= bO.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.D) then
										bP += bO.RightVector
									end
									if a0:IsKeyDown(Enum.KeyCode.E) or a0:IsKeyDown(Enum.KeyCode.Space) then
										bP += _V3.yAxis
									end
									if a0:IsKeyDown(Enum.KeyCode.Q) or a0:IsKeyDown(Enum.KeyCode.LeftControl) then
										bP -= _V3.yAxis
									end
									local bQ = _tn(aS.FreecamSpeed) or 65
									if a0:IsKeyDown(Enum.KeyCode.LeftShift) then
										bQ *= 2.2
									end
									local bR = bD.freecamCF.Position
									if bP.Magnitude > 0 then
										bR += bP.Unit * bQ * (dt or 0.016)
									end
									bD.freecamCF = _cf(bR) * bO
									bM.CFrame = bD.freecamCF
								end
							end
							if a4 then
								if aS.UnlockZoom then
									a4.CameraMaxZoomDistance = _tn(aS.MaxZoomDistance) or 500
								end
								if aS.InvisicamEnabled then
									a4.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
								end
							end
							if aS.CustomTimeEnabled then
								aZ.ClockTime = _tn(aS.ClockTimeVal) or 14
							end
							if aS.NoShadows then
								aZ.GlobalShadows = _F
							end
							if aS.CustomAmbientEnabled then
								aZ.Ambient = aS.CustomAmbientColor
								aZ.OutdoorAmbient = aS.CustomAmbientColor
							end
						end
						bl.setFOV = function(bM, bN)
							if bM ~= nil then
								aS.CameraFOV = _mc(_tn(bM) or 70, 25, 120)
							end
							if bN ~= nil then
								aS.CustomFOVEnabled = bN == _T
							end
							if not aS.CustomFOVEnabled then
								local bO = bx()
								if bO then
									bO.FieldOfView = bD.origFOV
								end
							end
						end
						bl.setUnlockZoom = function(bM, bN)
							if bN ~= nil then
								aS.MaxZoomDistance = _mc(_tn(bN) or 500, 30, 3000)
							end
							aS.UnlockZoom = bM == _T
							if not aS.UnlockZoom and a4 then
								a4.CameraMaxZoomDistance = bD.origMaxZoom
							end
						end
						bl.setFreecam = bH
						bl.setWeather = function(bM, bN, bO)
							aS.UIWeatherKind = bM or aS.UIWeatherKind
							aS.UIWeatherArea = bN or aS.UIWeatherArea
							aS.UIWeatherAmount = _tn(bO) or aS.UIWeatherAmount
							bK(aS.UIWeatherKind, aS.UIWeatherArea, aS.UIWeatherAmount)
						end
						bl.renderCameraAndLighting = bL
						bl.cleanupWorld = function()
							bI()
							if bD.freecamActive then
								bH(_F)
							end
							local bM = bx()
							if bM then
								bM.FieldOfView = bD.origFOV
							end
							if a4 then
								a4.CameraMaxZoomDistance = bD.origMaxZoom
								a4.DevCameraOcclusionMode = bD.origDevOcclusion
							end
							aZ.GlobalShadows = bD.origGlobalShadows
							aZ.ClockTime = bD.origClockTime
							aZ.Ambient = bD.origAmbient
							aZ.OutdoorAmbient = bD.origOutdoorAmbient
							bE(_F)
							bF(_F, _F, _F)
							if aS.FPSCapEnabled then
								bG(_F, 60)
							end
						end
						if a7 then
							local bM = a7:AddGroupbox("Camera & FOV", "camera")
							if bw("CustomFOVEnabled") then
								bM:AddToggle("CustomFOVEnabled", {
									Text = "Custom FOV",
									Default = _F,
									Callback = function(bN)
										bl.setFOV(aS.CameraFOV, bN)
									end,
								})
							end
							if bw("CameraFOV") then
								bM:AddSlider("CameraFOV", {
									Text = "Field of View",
									Default = 70,
									Min = 30,
									Max = 120,
									Decimals = 0,
									Callback = function(bN)
										aS.CameraFOV = _tn(bN) or 70
									end,
								})
							end
							if bw("UnlockZoom") then
								bM:AddToggle("UnlockZoom", {
									Text = "Unlock Camera Zoom",
									Default = _F,
									Callback = function(bN)
										bl.setUnlockZoom(bN, aS.MaxZoomDistance)
									end,
								})
							end
							if bw("MaxZoomDistance") then
								bM:AddSlider("MaxZoomDistance", {
									Text = "Max Zoom Distance",
									Default = 500,
									Min = 50,
									Max = 2500,
									Decimals = 0,
									Callback = function(bN)
										aS.MaxZoomDistance = _tn(bN) or 500
									end,
								})
							end
							if bw("InvisicamEnabled") then
								bM:AddToggle("InvisicamEnabled", {
									Text = "See-Through Camera Occlusion",
									Default = _F,
									Callback = function(bN)
										aS.InvisicamEnabled = bN == _T
										if not bN and a4 then
											a4.DevCameraOcclusionMode = bD.origDevOcclusion
										end
									end,
								})
							end
							if bw("FreecamEnabled") then
								bM:AddToggle("FreecamEnabled", {
									Text = "Freecam (RMB + WASD)",
									Default = _F,
									Callback = function(bN)
										aS.FreecamEnabled = bN == _T
										bH(bN == _T)
									end,
								})
							end
							if bw("FreecamSpeed") then
								bM:AddSlider("FreecamSpeed", {
									Text = "Freecam Speed",
									Default = 65,
									Min = 15,
									Max = 300,
									Decimals = 0,
									Callback = function(bN)
										aS.FreecamSpeed = _tn(bN) or 65
									end,
								})
							end
							local bN = a7:AddGroupbox("Lighting, Performance & FX", "sun-dim")
							if bw("CustomTimeEnabled") then
								bN:AddToggle("CustomTimeEnabled", {
									Text = "Custom Time of Day",
									Default = _F,
									Callback = function(bO)
										aS.CustomTimeEnabled = bO == _T
										if not bO and not aS.FullBright then
											aZ.ClockTime = bD.origClockTime
										end
									end,
								})
							end
							if bw("ClockTimeVal") then
								bN:AddSlider("ClockTimeVal", {
									Text = "Clock Time",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function(bO)
										aS.ClockTimeVal = _tn(bO) or 14
									end,
								})
							end
							if bw("NoShadows") then
								bN:AddToggle("NoShadows", {
									Text = "Disable Global Shadows",
									Default = _F,
									Callback = function(bO)
										aS.NoShadows = bO == _T
										if not bO and not aS.FullBright then
											aZ.GlobalShadows = bD.origGlobalShadows
										end
									end,
								})
							end
							if bw("CustomAmbientEnabled") then
								bN:AddToggle("CustomAmbientEnabled", {
									Text = "Custom Ambient Color",
									Default = _F,
									Callback = function(bO)
										aS.CustomAmbientEnabled = bO == _T
										if not bO and not aS.FullBright then
											aZ.Ambient = bD.origAmbient
											aZ.OutdoorAmbient = bD.origOutdoorAmbient
										end
									end,
								})
							end
							if bw("CustomAmbientColor") then
								bN:AddColorPicker("CustomAmbientColor", {
									Text = "Ambient Color",
									Default = aS.CustomAmbientColor,
									Callback = function(bO)
										aS.CustomAmbientColor = bO
									end,
								})
							end
							if bw("DisableAtmosphere") then
								bN:AddToggle("DisableAtmosphere", {
									Text = "Disable Atmosphere & PostFX",
									Description = "Removes Bloom, Blur, SunRays, ColorCorrection & Atmosphere",
									Default = _F,
									Callback = function(bO)
										aS.DisableAtmosphere = bO == _T
										bE(bO == _T)
									end,
								})
							end
							bN:AddDivider()
							if bw("PerfBoostEnabled") then
								bN:AddToggle("PerfBoostEnabled", {
									Text = "FPS / Water Perf Boost",
									Description = "Simplifies terrain water reflections and waves",
									Default = _F,
									Callback = function(bO)
										aS.PerfBoostEnabled = bO == _T
										bF(aS.DisableParticles, aS.LowTextures, aS.PerfBoostEnabled)
									end,
								})
							end
							if bw("DisableParticles") then
								bN:AddToggle("DisableParticles", {
									Text = "Disable World Particles",
									Default = _F,
									Callback = function(bO)
										aS.DisableParticles = bO == _T
										bF(aS.DisableParticles, aS.LowTextures, aS.PerfBoostEnabled)
									end,
								})
							end
							if bw("LowTextures") then
								bN:AddToggle("LowTextures", {
									Text = "Potato Mode (SmoothPlastic)",
									Default = _F,
									Callback = function(bO)
										aS.LowTextures = bO == _T
										bF(aS.DisableParticles, aS.LowTextures, aS.PerfBoostEnabled)
									end,
								})
							end
							if bw("FPSCapEnabled") then
								bN:AddToggle("FPSCapEnabled", {
									Text = "Unlock / Custom FPS Cap",
									Default = _F,
									Callback = function(bO)
										aS.FPSCapEnabled = bO == _T
										bG(aS.FPSCapEnabled, aS.FPSCapVal)
									end,
								})
							end
							if bw("FPSCapVal") then
								bN:AddSlider("FPSCapVal", {
									Text = "FPS Cap",
									Default = 144,
									Min = 30,
									Max = 360,
									Decimals = 0,
									Callback = function(bO)
										aS.FPSCapVal = _tn(bO) or 144
										if aS.FPSCapEnabled then
											bG(_T, aS.FPSCapVal)
										end
									end,
								})
							end
							bN:AddDivider()
							if bw("UIWeatherKind") then
								bN:AddDropdown("UIWeatherKind", {
									Text = "UI Weather FX",
									Values = { "Off", "Snow", "Rain", "Embers", "Stars" },
									Default = "Off",
									Callback = function(bO)
										if type(bO) == "string" then
											aS.UIWeatherKind = bO
											bK(aS.UIWeatherKind, aS.UIWeatherArea, aS.UIWeatherAmount)
										end
									end,
								})
							end
							if bw("UIWeatherArea") then
								bN:AddDropdown("UIWeatherArea", {
									Text = "Weather Area",
									Values = { "Fullscreen", "Inside UI" },
									Default = "Fullscreen",
									Callback = function(bO)
										if type(bO) == "string" then
											aS.UIWeatherArea = bO
											bK(aS.UIWeatherKind, aS.UIWeatherArea, aS.UIWeatherAmount)
										end
									end,
								})
							end
							if bw("UIWeatherAmount") then
								bN:AddSlider("UIWeatherAmount", {
									Text = "Weather Amount",
									Default = 1.0,
									Min = 0.3,
									Max = 2.5,
									Decimals = 1,
									Callback = function(bO)
										aS.UIWeatherAmount = _tn(bO) or 1.0
										if aS.UIWeatherKind ~= "Off" then
											bK(aS.UIWeatherKind, aS.UIWeatherArea, aS.UIWeatherAmount)
										end
									end,
								})
							end
						end
					end
					do
						local bC = "KatalystHub/" .. a5 .. "/servers.json"
						local bD = "KatalystHub/" .. a5 .. "/webhook.json"
						aS.AntiKick = aS.AntiKick or _F
						aS.AutoRejoin = aS.AutoRejoin or _F
						aS.AutoRejoinDelay = aS.AutoRejoinDelay or 3
						aS.ServerLinkInput = aS.ServerLinkInput or ""
						aS.RecentServerPick = aS.RecentServerPick or ""
						aS.WatermarkEnabled = aS.WatermarkEnabled or _F
						aS.WatermarkPulse = aS.WatermarkPulse or _F
						aS.ChatCommandsEnabled = aS.ChatCommandsEnabled or _F
						aS.ChatPrefix = aS.ChatPrefix or "."
						aS.WebhookEnabled = aS.WebhookEnabled or _F
						aS.WebhookURL = aS.WebhookURL or ""
						aS.WebhookBossSpawn = aS.WebhookBossSpawn == nil and _T or aS.WebhookBossSpawn
						aS.WebhookAdminDetect = aS.WebhookAdminDetect == nil and _T or aS.WebhookAdminDetect
						aS.WebhookServerHop = aS.WebhookServerHop or _F
						local bE = {
							antiKickHooked = _F,
							hopTimerToken = 0,
							hopDeadline = 0,
							hopStatusLabel = nil,
							serverStatsLabel = nil,
							recentServers = {},
							recentLabelToId = {},
							rejoinTriggered = _F,
							lastTelemetryTick = 0,
							lastWebhookSent = 0,
							webhookCooldownUntil = 0,
							fpsFrames = 0,
							fpsAccum = 0,
							currentFps = 60,
							conns = {},
						}
						local function bF(bG)
							local s = _mx(0, _mf(_tn(bG) or 0))
							if s < 60 then
								return _ts(s) .. "s"
							elseif s < 3600 then
								return _sf("%dm %02ds", _mf(s / 60), s % 60)
							end
							return _sf("%dh %02dm", _mf(s / 3600), _mf((s % 3600) / 60))
						end
						local function bG()
							if bs then
								local bH = bs:FindFirstChild("Network")
								local bI = bH and bH:FindFirstChild("ServerStatsItem")
								local bJ = bI and bI:FindFirstChild("Data Ping")
								if bJ then
									local ok, bK = _pc(function()
										return bJ:GetValue()
									end)
									if ok and type(bK) == "number" then
										return _mf(bK)
									end
								end
							end
							return 0
						end
						local function bH()
							local bI = bt("identifyexecutor")
							if type(bI) == "function" then
								local ok, bJ, bK = _pc(bI)
								if ok and bJ then
									if bK and _ts(bK) ~= "" then
										return _ts(bJ) .. " " .. _ts(bK)
									end
									return _ts(bJ)
								end
							end
							return "Unknown Executor"
						end
						local function bI(bJ, bK, bL, bM)
							if not aS.WebhookEnabled then
								return _F, "Webhook disabled"
							end
							local bN = _ts(aS.WebhookURL or ""):match("^%s*(.-)%s*$")
							if
								bN == ""
								or not (
									bN:match("^https://discord%.com/api/webhooks/")
									or bN:match("^https://discordapp%.com/api/webhooks/")
									or bN:match("^https://ptb%.discord%.com/api/webhooks/")
									or bN:match("^https://canary%.discord%.com/api/webhooks/")
								)
							then
								return _F, "Invalid Discord webhook URL"
							end
							local bO = os.clock()
							if bO < bE.webhookCooldownUntil then
								return _F, "Webhook rate-limited"
							end
							if (bO - bE.lastWebhookSent) < 1.5 then
								return _F, "Webhook cooldown"
							end
							local bP = bu()
							if type(bP) ~= "function" then
								return _F, "Executor HTTP request API unavailable"
							end
							bE.lastWebhookSent = bO
							local bQ = {
								title = _ts(bJ or "Katalyst Notification"),
								description = _ts(bK or ""),
								color = _tn(bL) or 49151,
								fields = bM or {},
								footer = {
									text = _sf("Pilgrammed | Place %d | %s", game.PlaceId, a4 and a4.Name or "Player"),
								},
							}
							local bR = a2:JSONEncode({ username = "Katalyst | Pilgrammed", embeds = { bQ } })
							local ok, bS = _pc(
								bP,
								{ Url = bN, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bR }
							)
							if ok and type(bS) == "table" then
								if bS.StatusCode == 429 then
									local bT = 5
									if type(bS.Headers) == "table" then
										bT = _tn(bS.Headers["Retry-After"] or bS.Headers["retry-after"]) or 5
									end
									bE.webhookCooldownUntil = os.clock() + bT
									return _F, "Rate limited (" .. _ts(bT) .. "s)"
								end
								if bS.StatusCode == nil or (bS.StatusCode >= 200 and bS.StatusCode < 300) then
									return _T, "Sent"
								end
								return _F, "HTTP " .. _ts(bS.StatusCode)
							end
							return _F, "Request failed"
						end
						local function bJ()
							bB(
								bD,
								{
									enabled = aS.WebhookEnabled,
									url = aS.WebhookURL,
									boss = aS.WebhookBossSpawn,
									admin = aS.WebhookAdminDetect,
									hop = aS.WebhookServerHop,
								}
							)
						end
						local function bK()
							local bL = bA(bD)
							if type(bL) == "table" then
								if type(bL.url) == "string" and bL.url ~= "" then
									aS.WebhookURL = bL.url
								end
								if bL.boss ~= nil then
									aS.WebhookBossSpawn = bL.boss == _T
								end
								if bL.admin ~= nil then
									aS.WebhookAdminDetect = bL.admin == _T
								end
								if bL.hop ~= nil then
									aS.WebhookServerHop = bL.hop == _T
								end
							end
						end
						local function bL()
							local bM = bA(bC)
							if type(bM) ~= "table" then
								return {}
							end
							local bN = {}
							for _, bO in _ip(bM) do
								if type(bO) == "table" and type(bO.jobId) == "string" and bO.jobId ~= "" then
									_tin(bN, bO)
								end
							end
							bE.recentServers = bN
							return bN
						end
						local function bM()
							if not game.JobId or game.JobId == "" then
								return
							end
							local bN = bL()
							local bO = {
								{
									placeId = game.PlaceId,
									jobId = game.JobId,
									players = #aV:GetPlayers(),
									maxPlayers = aV.MaxPlayers,
									timestamp = os.time(),
								},
							}
							for _, bP in _ip(bN) do
								if bP.jobId ~= game.JobId and #bO < 15 then
									_tin(bO, bP)
								end
							end
							bE.recentServers = bO
							bB(bC, bO)
						end
						local function bN()
							local bO = bL()
							table.clear(bE.recentLabelToId)
							local bP = {}
							for bQ, bR in _ip(bO) do
								local bS = bR.jobId == game.JobId and " [Current]" or ""
								local bT = bR.timestamp and bF(_mx(0, os.time() - bR.timestamp)) or "?"
								local bU = _sf(
									"#%d  %d/%d players  (%s ago)%s",
									bQ,
									bR.players or 0,
									bR.maxPlayers or 0,
									bT,
									bS
								)
								_tin(bP, bU)
								bE.recentLabelToId[bU] = bR
							end
							if #bP == 0 then
								_tin(bP, "No recent servers")
							end
							return bP
						end
						local function bO(bP)
							if type(bP) ~= "string" then
								return nil, nil
							end
							local bQ = bP:match("^%s*(.-)%s*$") or ""
							if bQ == "" then
								return nil, nil
							end
							local bR = bQ:match("placeId=(%d+)")
							local bS = bQ:match("gameInstanceId=([%w%-]+)")
							if bR and bS then
								return _tn(bR), bS
							end
							local bT =
								bQ:match("^([0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+%-[0-9a-fA-F]+)$")
							if bT then
								return game.PlaceId, bT
							end
							local bU, bV = bQ:match("roblox%.com/games/(%d+).-/([0-9a-fA-F%-]+)")
							if bU and bV then
								return _tn(bU), bV
							end
							return nil, nil
						end
						local function bP()
							if bE.antiKickHooked then
								return _T
							end
							local bQ = bt("hookmetamethod")
							local bR = bt("newcclosure")
							local bS = bt("checkcaller")
							local bT = bt("getnamecallmethod")
							if type(bQ) ~= "function" or type(bT) ~= "function" then
								return _F, "Executor cannot hook metamethods"
							end
							local bU = type(bR) == "function" and bR or function(fn)
								return fn
							end
							local bV
							local ok = _pc(function()
								bV = bQ(
									game,
									"__namecall",
									bU(function(self, ...)
										if aS.AntiKick and self == a4 then
											local bW = type(bS) == "function" and bS() or _F
											if not bW then
												local bX = _ts(bT()):lower()
												if bX == "kick" then
													task.defer(function()
														by("Anti Kick", "Blocked a client-side kick attempt", 3, "Info")
													end)
													return nil
												end
											end
										end
										return bV(self, ...)
									end)
								)
							end)
							if ok then
								bE.antiKickHooked = _T
								return _T
							end
							return _F, "Failed to install __namecall hook"
						end
						local function bQ(bR)
							if bE.rejoinTriggered then
								return
							end
							bE.rejoinTriggered = _T
							by("Rejoin", "Rejoining server...", 3)
							if bR and game.JobId and game.JobId ~= "" then
								local ok = _pc(a1.TeleportToPlaceInstance, a1, game.PlaceId, game.JobId, a4)
								if not ok then
									_pc(a1.Teleport, a1, game.PlaceId, a4)
								end
							else
								_pc(a1.Teleport, a1, game.PlaceId, a4)
							end
						end
						local function bR(bS)
							if not aS.AutoRejoin or bE.rejoinTriggered or S.Unloaded then
								return
							end
							if type(bS) == "string" and bS ~= "" then
								local bT = _mc(_tn(aS.AutoRejoinDelay) or 3, 1, 15)
								by("Auto Rejoin", "Disconnect detected, rejoining in " .. _ts(bT) .. "s", bT)
								_tkd(bT, function()
									if aS.AutoRejoin and not S.Unloaded then
										bQ(_F)
									end
								end)
							end
						end
						if bq then
							local ok, bS = _pc(function()
								return bq.ErrorMessageChanged
							end)
							if ok and bS then
								_tin(
									bE.conns,
									bS:Connect(function(bT)
										bR(bT)
									end)
								)
							end
						end
						if br then
							local bS = br:FindFirstChild("RobloxPromptGui")
							if bS then
								local bT = bS:FindFirstChild("promptOverlay")
								if bT then
									_tin(
										bE.conns,
										bT.ChildAdded:Connect(function(bU)
											if bU and bU.Name == "ErrorPrompt" then
												bR("ErrorPrompt")
											end
										end)
									)
								end
							end
						end
						local function bS(bT)
							bE.hopTimerToken += 1
							aS.HopTimer = bT == _T
							if not bT then
								bE.hopDeadline = 0
								if bE.hopStatusLabel and bE.hopStatusLabel.SetText then
									_pc(bE.hopStatusLabel.SetText, bE.hopStatusLabel, "Timer is off")
								end
								return
							end
							local bU = bE.hopTimerToken
							local bV = _mc(_tn(aS.HopTimerMinutes) or 15, 1, 180)
							bE.hopDeadline = os.clock() + bV * 60
							_tks(function()
								while bE.hopTimerToken == bU and aS.HopTimer and not S.Unloaded do
									local bW = _mx(0, math.ceil(bE.hopDeadline - os.clock()))
									local m = _mf(bW / 60)
									local s = bW % 60
									local bX = _sf("Hopping in %d:%02d", m, s)
									if bE.hopStatusLabel and bE.hopStatusLabel.SetText then
										_pc(bE.hopStatusLabel.SetText, bE.hopStatusLabel, bX)
									end
									if bW <= 0 then
										by("Server Hop Timer", "Time's up, hopping servers", 3)
										if aS.WebhookServerHop then
											_tks(
												bI,
												"Server Hop Timer",
												"Hop timer expired; hopping to a new server.",
												16753920
											)
										end
										if type(bj) == "function" then
											bj()
										end
										break
									end
									_tkw(1)
								end
							end)
						end
						local function bT(dt)
							bE.fpsFrames += 1
							bE.fpsAccum += (dt or 0.016)
							if bE.fpsAccum >= 0.5 then
								bE.currentFps = _mf(bE.fpsFrames / bE.fpsAccum + 0.5)
								bE.fpsFrames = 0
								bE.fpsAccum = 0
							end
							local bU = os.clock()
							if (bU - bE.lastTelemetryTick) < 1.0 then
								return
							end
							bE.lastTelemetryTick = bU
							local bV = bG()
							local bW = bo and bo.DistributedGameTime or 0
							local bX = #aV:GetPlayers()
							local bY = aV.MaxPlayers
							if bE.serverStatsLabel and bE.serverStatsLabel.SetText then
								local bZ =
									_sf("Players: %d/%d | Age: %s | %d FPS | %d ms", bX, bY, bF(bW), bE.currentFps, bV)
								_pc(bE.serverStatsLabel.SetText, bE.serverStatsLabel, bZ)
							end
							if aS.WatermarkEnabled and aP and type(aP.SetWatermark) == "function" then
								local wm = _sf("KATALYST | Pilgrammed | %d FPS | %d ms | %s", bE.currentFps, bV, bF(bW))
								_pc(aP.SetWatermark, aP, wm)
							end
						end
						local function bU(bV)
							if not aS.ChatCommandsEnabled or type(bV) ~= "string" then
								return
							end
							local bW = _ts(aS.ChatPrefix or ".")
							if bV:sub(1, #bW) ~= bW then
								return
							end
							local bX = bV:sub(#bW + 1)
							local bY = {}
							for bZ in bX:gmatch("%S+") do
								_tin(bY, bZ)
							end
							local bZ = bY[1] and bY[1]:lower() or ""
							if bZ == "" then
								return
							end
							if bZ == "ws" or bZ == "walkspeed" then
								local n = _tn(bY[2])
								if n then
									bk.setWalkSpeed(n, _T)
									by("Command", "WalkSpeed set to " .. _ts(n), 2)
								else
									bk.setWalkSpeed(16, _F)
									by("Command", "WalkSpeed reset", 2)
								end
							elseif bZ == "speed" then
								local n = _tn(bY[2])
								if n then
									bk.setSpeedhack(n, _T)
								else
									bk.setSpeedhack(nil, not aS.Speedhack)
								end
							elseif bZ == "fly" then
								local n = _tn(bY[2])
								if n then
									bk.setFly(n, _T)
								elseif bY[2] == "off" then
									bk.setFly(nil, _F)
								else
									bk.setFly(nil, not aS.Fly)
								end
							elseif bZ == "noclip" then
								bk.setNoclip(not aS.Noclip)
							elseif bZ == "invis" or bZ == "invisible" then
								bk.setInvisible(not aS.InvisibleChar)
							elseif bZ == "freeze" then
								bk.setFreeze(_T)
							elseif bZ == "unfreeze" then
								bk.setFreeze(_F)
							elseif bZ == "fb" or bZ == "fullbright" then
								local b0 = not aS.FullBright
								if aP and aP.Options and aP.Options.FullBright and aP.Options.FullBright.SetValue then
									_pc(aP.Options.FullBright.SetValue, aP.Options.FullBright, b0)
								end
							elseif bZ == "hop" then
								if type(bj) == "function" then
									bj()
								end
							elseif bZ == "rejoin" or bZ == "rj" then
								bQ(_T)
							elseif bZ == "fling" and bY[2] then
								bk.flingPlayer(bY[2], 1.4)
							end
						end
						if a4 then
							local ok, bV = _pc(function()
								return a4.Chatted
							end)
							if ok and bV then
								_tin(bE.conns, bV:Connect(bU))
							end
						end
						if bl and type(bl.onBossSpawn) == "function" then
							bl.onBossSpawn(function(bV)
								if aS.WebhookEnabled and aS.WebhookBossSpawn then
									_tks(bI, "Boss Detected", _ts(bV) .. " spawned in the current server.", 16724787)
								end
							end)
						end
						_tin(
							bE.conns,
							aV.PlayerAdded:Connect(function(bV)
								if bV ~= a4 and aS.WebhookEnabled and aS.WebhookAdminDetect then
									_tkd(0.5, function()
										if
											bV
											and bV.Parent
											and (bV:GetAttribute("Admin") == _T or bV:GetAttribute("Pry") == _T)
										then
											_tks(
												bI,
												"Staff Detected",
												"Player `" .. bV.Name .. "` has staff attributes in your server.",
												16711680
											)
										end
									end)
								end
							end)
						)
						bK()
						_tks(bM)
						bm.sendWebhook = bI
						bm.installAntiKick = bP
						bm.startHopTimer = bS
						bm.parseServerLink = bO
						bm.triggerRejoin = bQ
						bm.getExecutorLabel = bH
						bm.stepTelemetry = bT
						bm.cleanup = function()
							bE.hopTimerToken += 1
							for _, c in _ip(bE.conns) do
								if c and c.Disconnect then
									_pc(function()
										c:Disconnect()
									end)
								end
							end
							table.clear(bE.conns)
						end
						if a8 then
							local bV = a8:AddGroupbox("Protection & Auto Rejoin", "shield")
							if bw("AntiKick") then
								bV:AddToggle("AntiKick", {
									Text = "Anti Kick",
									Description = "Blocks kicks the game does on your side",
									Default = _F,
									Callback = function(bW)
										aS.AntiKick = bW == _T
										if bW then
											local ok, bX = bP()
											if not ok then
												by("Anti Kick", _ts(bX or "Unavailable on this executor"), 3, "Error")
											end
										end
									end,
								})
							end
							if bw("AutoRejoin") then
								bV:AddToggle("AutoRejoin", {
									Text = "Auto Rejoin on Disconnect",
									Description = "Automatically rejoins if disconnected or error prompt opens",
									Default = _F,
									Callback = function(bW)
										aS.AutoRejoin = bW == _T
									end,
								})
							end
							if bw("AutoRejoinDelay") then
								bV:AddSlider("AutoRejoinDelay", {
									Text = "Auto Rejoin Delay (s)",
									Default = 3,
									Min = 1,
									Max = 15,
									Decimals = 0,
									Callback = function(bW)
										aS.AutoRejoinDelay = _tn(bW) or 3
									end,
								})
							end
							bV:AddButton({
								Text = "Rejoin Current Server",
								Description = "Rejoins this exact server instance",
								Callback = function()
									bQ(_T)
								end,
							})
							bV:AddButton({
								Text = "Reset Character",
								Description = "Resets your character",
								Callback = function()
									local bW = bd()
									if bW then
										bW.Health = 0
									end
								end,
							})
							local bW = a8:AddGroupbox("Hop Timer, Links & History", "clock")
							if bw("HopTimer") then
								bW:AddToggle("HopTimer", {
									Text = "Server Hop Timer",
									Description = "Hops servers when the time's up",
									Default = _F,
									Callback = function(bX)
										bS(bX == _T)
									end,
								})
							end
							if bw("HopTimerMinutes") then
								bW:AddSlider("HopTimerMinutes", {
									Text = "Hop Interval (minutes)",
									Description = "How long before it hops",
									Default = aS.HopTimerMinutes or 15,
									Min = 1,
									Max = 120,
									Decimals = 0,
									Callback = function(bX)
										aS.HopTimerMinutes = _tn(bX) or 15
										if aS.HopTimer then
											bS(_T)
										end
									end,
								})
							end
							bE.hopStatusLabel = bW:AddLabel("Timer is off")
							bW:AddDivider()
							if bw("ServerLinkInput") then
								bW:AddInput("ServerLinkInput", {
									Text = "Join By Link / Job ID",
									Placeholder = "Paste a server link or ID",
									Default = "",
									Callback = function(bX)
										aS.ServerLinkInput = _ts(bX or "")
									end,
								})
							end
							bW:AddButton({
								Text = "Join Link / Job ID",
								Description = "Joins the server you pasted",
								Callback = function()
									local bX, bY = bO(aS.ServerLinkInput)
									if not bX or not bY then
										by("Server Link", "That isn't a server link", 3, "Error")
										return
									end
									by("Server Link", "Joining server...", 2)
									local ok = _pc(a1.TeleportToPlaceInstance, a1, bX, bY, a4)
									if not ok then
										by("Server Link", "Couldn't join that server", 3, "Error")
									end
								end,
							})
							bW:AddButton({
								Text = "Copy Job ID",
								Callback = function()
									local bX = bt("setclipboard")
									if type(bX) == "function" then
										local ok = _pc(bX, _ts(game.JobId))
										by("Server", ok and "Job ID copied" or "Couldn't copy it", 2)
									else
										by("Server", "Clipboard API unavailable", 3)
									end
								end,
							})
							bW:AddDivider()
							if bw("RecentServerPick") then
								bW:AddDropdown("RecentServerPick", {
									Text = "Recent Servers",
									Description = "Servers of this game you were in",
									Values = bN(),
									Default = "",
									Callback = function(bX)
										if type(bX) == "string" then
											aS.RecentServerPick = bX
										end
									end,
								})
							end
							bW:AddButton({
								Text = "Refresh Recent Servers",
								Callback = function()
									local bX = bN()
									if
										aP
										and aP.Options
										and aP.Options.RecentServerPick
										and aP.Options.RecentServerPick.SetValues
									then
										_pc(aP.Options.RecentServerPick.SetValues, aP.Options.RecentServerPick, bX)
									end
								end,
							})
							bW:AddButton({
								Text = "Join Recent Server",
								Description = "Hops back to the one you picked",
								Callback = function()
									local bX = bE.recentLabelToId[aS.RecentServerPick]
									if not bX then
										by("Recent Servers", "Pick a recent server first", 3)
										return
									end
									local ok =
										_pc(a1.TeleportToPlaceInstance, a1, bX.placeId or game.PlaceId, bX.jobId, a4)
									if not ok then
										by("Recent Servers", "That server's gone", 3, "Error")
									end
								end,
							})
							bW:AddButton({
								Text = "Join Server",
								Description = "Joins the server selected from history or link",
								Callback = function()
									local bX = workspace:FindFirstChild("AijbEncuru")
									local bY = workspace:FindFirstChild("Fsryo")
									local bZ = bE.recentLabelToId[aS.RecentServerPick]
									if bZ then
										local ok = _pc(
											a1.TeleportToPlaceInstance,
											a1,
											bZ.placeId or game.PlaceId,
											bZ.jobId,
											a4
										)
										if not ok then
											by("Server", "Could not join selected server", 3, "Error")
										end
									elseif bX or bY then
										by("Server", "Pick a server or paste a link first", 3)
									else
										by("Server", "Pick a server or paste a link first", 3)
									end
								end,
							})
							local bX = a8:AddGroupbox("Telemetry, Webhooks & Chat", "rss")
							bE.serverStatsLabel = bX:AddLabel("Players: -- | Age: -- | -- FPS | -- ms")
							if bw("WatermarkEnabled") then
								bX:AddToggle("WatermarkEnabled", {
									Text = "Show Live Watermark",
									Description = "Rolls FPS, ping and server age",
									Default = _F,
									Callback = function(bY)
										aS.WatermarkEnabled = bY == _T
										if aP and type(aP.ToggleWatermark) == "function" then
											_pc(aP.ToggleWatermark, aP, bY == _T)
										end
									end,
								})
							end
							bX:AddDivider()
							if bw("WebhookEnabled") then
								bX:AddToggle("WebhookEnabled", {
									Text = "Enable Discord Webhooks",
									Default = aS.WebhookEnabled,
									Callback = function(bY)
										aS.WebhookEnabled = bY == _T
										bJ()
									end,
								})
							end
							if bw("WebhookURL") then
								bX:AddInput("WebhookURL", {
									Text = "Webhook URL",
									Placeholder = "https://discord.com/api/webhooks/...",
									Default = aS.WebhookURL or "",
									Callback = function(bY)
										aS.WebhookURL = _ts(bY or "")
										bJ()
									end,
								})
							end
							if bw("WebhookBossSpawn") then
								bX:AddToggle("WebhookBossSpawn", {
									Text = "Notify on Boss Spawn",
									Default = aS.WebhookBossSpawn,
									Callback = function(bY)
										aS.WebhookBossSpawn = bY == _T
										bJ()
									end,
								})
							end
							if bw("WebhookAdminDetect") then
								bX:AddToggle("WebhookAdminDetect", {
									Text = "Notify on Staff Join",
									Default = aS.WebhookAdminDetect,
									Callback = function(bY)
										aS.WebhookAdminDetect = bY == _T
										bJ()
									end,
								})
							end
							if bw("WebhookServerHop") then
								bX:AddToggle("WebhookServerHop", {
									Text = "Notify on Server Hop",
									Default = aS.WebhookServerHop,
									Callback = function(bY)
										aS.WebhookServerHop = bY == _T
										bJ()
									end,
								})
							end
							bX:AddButton({
								Text = "Send Test Webhook",
								Callback = function()
									_tks(function()
										local bY = aS.WebhookEnabled
										aS.WebhookEnabled = _T
										local ok, bZ = bI(
											"Katalyst Test",
											"Webhook connection verified for Pilgrammed (" .. bH() .. ").",
											5763719
										)
										aS.WebhookEnabled = bY
										by(
											"Webhook",
											ok and "Test message sent" or _ts(bZ),
											3,
											ok and "Success" or "Error"
										)
									end)
								end,
							})
							bX:AddDivider()
							if bw("ChatCommandsEnabled") then
								bX:AddToggle("ChatCommandsEnabled", {
									Text = "Enable Chat Commands",
									Description = "Supports .ws, .fly, .noclip, .invis, .freeze, .fb, .hop, .rj, .fling",
									Default = _F,
									Callback = function(bY)
										aS.ChatCommandsEnabled = bY == _T
									end,
								})
							end
							if bw("ChatPrefix") then
								bX:AddInput("ChatPrefix", {
									Text = "Command Prefix",
									Default = ".",
									Callback = function(bY)
										local s = _ts(bY or "."):match("^%s*(.-)%s*$")
										aS.ChatPrefix = (s ~= "") and s or "."
									end,
								})
							end
						end
					end
					do
						local bC = nil
						if a4 and a4.CharacterAdded then
							bC = a4.CharacterAdded:Connect(function()
								_tkw(0.35)
								if S.Unloaded then
									return
								end
								if aS.InvisibleChar then
									bk.applyInvisibility(_T)
								end
								if aS.FreezePlayer then
									bk.applyFreeze(_T)
								end
								if aS.MorphSelect and aS.MorphSelect ~= "None" and aS.MorphSelect ~= "" then
									bk.applyMorph(aS.MorphSelect)
								end
							end)
						end
						_tin(S.StepHooks, {
							name = "Mod03_MovementAndWorldESP",
							fn = function(dt)
								bk.step(dt)
								bl.stepWorldESP()
								bm.stepTelemetry(dt)
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod03_DrawingAndCamera",
							fn = function(dt)
								bl.renderCameraAndLighting(dt)
								bl.renderDrawingESP()
							end,
						})
						_tin(S.UnloadHooks, function()
							if bC then
								_pc(function()
									bC:Disconnect()
								end)
								bC = nil
							end
							bk.cleanup()
							bl.cleanupESP()
							bl.cleanupWorld()
							bm.cleanup()
						end)
					end
				end
			end)()
			if type(aN) == "function" then
				aN(aM)
			end
		end
		do
			local aN = (function()
				return function(aO)
					local aP = aO.Library
					local aQ = aO.Window
					local S = aO.S
					local aR = aO.safeCall
					local aS = aO.CLEAN_SLUG
					local aT = aO.RunService
						or (aO.Services and aO.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aU = {}
					if aT then
						_tin(
							aU,
							aT.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aV in _ip(S.StepHooks or {}) do
									if type(aV) == "function" then
										aR("StepHook_" .. _ts(i), aV, dt)
									elseif type(aV) == "table" and type(aV.fn) == "function" then
										aR(aV.name or ("StepHook_" .. _ts(i)), aV.fn, dt)
									end
								end
							end)
						)
						_tin(
							aU,
							aT.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, aV in _ip(S.RenderHooks or {}) do
									if type(aV) == "function" then
										aR("RenderHook_" .. _ts(i), aV, dt)
									elseif type(aV) == "table" and type(aV.fn) == "function" then
										aR(aV.name or ("RenderHook_" .. _ts(i)), aV.fn, dt)
									end
								end
							end)
						)
					end
					aP:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aU) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aU)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aP:CreateSettingsTab(aQ)
					aP:TryAutoload("KatalystHub_" .. aS)
				end
			end)()
			if type(aN) == "function" then
				aN(aM)
			end
		end
	end
end
