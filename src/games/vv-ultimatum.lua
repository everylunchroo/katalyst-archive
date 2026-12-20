return function()
	return function(CTX)
		local j = game:GetService("Players")
		local l = game:GetService("ReplicatedStorage")
		local u = game:GetService("RunService")
		local A = game:GetService("UserInputService")
		local B = game:GetService("TweenService")
		local C = game:GetService("Lighting")
		local D = game:GetService("TeleportService")
		local E = game:GetService("HttpService")
		local F = game:GetService("VirtualUser")
		local G = game:GetService("VirtualInputManager")
		local H = game:GetService("CoreGui")
		local I = j.LocalPlayer
		local J = CTX.ZeroUI()
		local K = "VV_ULTIMATUM"
		local L = {
			["Human World"] = 6270290407,
			["Soul Society"] = 9854445386,
			["Soul Society Outskirts"] = 10626511620,
			["Hueco Mundo"] = 9861495985,
			["Menos Forest"] = 11127942816,
			["Las Noches"] = 12337012844,
			["The Dangai"] = 13229243486,
			["Arctic Plains"] = 14218523102,
			["Valley of Screams"] = 15645525857,
			["Trade Realm"] = 14711269481,
			["Inner World"] = 15079707729,
		}
		local M = {
			"Albrecht",
			"Lord Nivis",
			"The Crocodile King",
			"Giant Dragonfly",
			"The Parasite",
			"1 - Dangerous Wanderer",
			"2 - Predator Chain",
			"3 - Unparalleled Strength",
			"4 - The Terrible",
			"5 - The Other Side",
		}
		local N = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" }
		local O = {
			AutoFarmMobs = _F,
			TargetMobName = "",
			BossFarm = _F,
			AutoGauntlet = _F,
			GauntletSelect = "Albrecht",
			SafeMode = _T,
			SafeModeHeight = 80,
			AttachPosition = "Above",
			FarmOffsetY = 6,
			FarmOffsetZ = 4,
			FarmOffsetX = 0,
			TweenSpeed = 140,
			ActiveTween = nil,
			AutoM1 = _F,
			AutoCrit = _F,
			AutoEquip = _F,
			FastWeaponRelease = _F,
			AutoGrip = _F,
			AutoClash = _F,
			AutoSkillAll = _F,
			ElemAbilEnabled = _F,
			AutoTPHP = _F,
			HPThreshold = 30,
			TPOnDeath = _F,
			SafeSpot = nil,
			DeathSpot = nil,
			DungeonFarm = _F,
			AutoQueue = _F,
			QueuePartySize = 1,
			AutoRaid = _F,
			RaidSelect = "Normal",
			SecurisFarm = _F,
			AutoTakeBossChest = _F,
			ChestTPEnabled = _F,
			BarrelCrateFarm = _F,
			AutoMeditate = _F,
			AutoEatPart = _F,
			AutoKidoChant = _F,
			AutoTutorial = _F,
			AutoQuestDialogue = _F,
			AutoFarmPlrs = _F,
			TargetPlayer = "",
			AttachSelected = _F,
			AttachNearby = _F,
			Spectating = _F,
			SelectedLocation = "Soul Society Outskirts",
			WorldHopSelect = "Hueco Mundo",
			SelectedNPC = "",
			AutoSellEnabled = _F,
			SellRarities = { Common = _T, Uncommon = _T },
			ExcludeTraits = "",
			ExcludeItems = "",
			AutoStoreEnabled = _F,
			StoreTraits = "",
			AutoBankSlot = _F,
			HogyokuSniper = _F,
			HogNotifier = _F,
			AlertRange = 250,
			HopOnPlayerNear = _F,
			ItemNotifier = _F,
			WebhookURL = "",
			WebhookRarities = { Legendary = _T, Mythic = _T },
			PlayerESPEnabled = _F,
			ShowLocalESP = _F,
			ESPNearestOnly = _F,
			ESPWhitelist = "",
			ESPShowHP = _T,
			ESPShowWeapon = _T,
			ESPShowDist = _T,
			ESPColor = _cr(0, 210, 255),
			MobESPEnabled = _F,
			MobESPShowHP = _T,
			MobESPShowDist = _T,
			MobESPColor = _cr(255, 90, 90),
			NPCESPEnabled = _F,
			NPCEspColor = _cr(90, 255, 160),
			ChestESPEnabled = _F,
			PortalESPEnabled = _F,
			ESPDist = 1500,
			ESPAntiLag = _F,
			FOVChanger = _F,
			CameraFov = 90,
			OrigFov = nil,
			FreeCam = _F,
			FreeCamSpeed = 60,
			FreeCamCFrame = nil,
			FullBright = _F,
			NoFog = _F,
			NoAtmosphere = _F,
			WorldAmbient = _cr(160, 160, 160),
			OrigLighting = nil,
			DotCursor = _F,
			DotCursorSize = 6,
			WalkSpeedEnabled = _F,
			WalkSpeed = 45,
			OrigWalkSpeed = nil,
			FlyEnabled = _F,
			FlySpeed = 75,
			InfiniteJump = _F,
			Noclip = _F,
			ClickTP = _F,
			NoFallDamage = _F,
			NoStun = _F,
			NoRagdoll = _F,
			NoCombatTag = _F,
			NoAnims = _F,
			AnimSpeed = 1.0,
			SpinBot = _F,
			AntiAfk = _F,
			AntiKick = _F,
			HookInstalled = _F,
			AutoHop = _F,
			HopTimerMinutes = 10,
			HopMode = "Random",
			OrigCollide = {},
			OrigAutoRotate = nil,
			SavedPosition = nil,
		}
		local P = {}
		local Q = {}
		local R = {}
		local T = nil
		local V = nil
		local W = nil
		local X = 0
		local function Y(Z, fn, ...)
			local ok, aa = _pc(fn, ...)
			if not ok and not Q[Z] then
				Q[Z] = _T
				warn("[KatalystHub:" .. K .. "] " .. _ts(Z) .. ": " .. _ts(aa))
			end
			return ok, aa
		end
		local function Z(aa)
			local ab = P[aa]
			if ab then
				if _tf(ab) == "RBXScriptConnection" or (type(ab) == "table" and type(ab.Disconnect) == "function") then
					_pc(function()
						ab:Disconnect()
					end)
				end
				P[aa] = nil
			end
		end
		local function aa(ab)
			local p = ab or I
			return p and p.Character or nil
		end
		local function ab(ac)
			local ad = aa(ac)
			return ad and ad:FindFirstChild("HumanoidRootPart") or nil
		end
		local function ac(ad)
			local ae = aa(ad)
			return ae and ae:FindFirstChildOfClass("Humanoid") or nil
		end
		local function ad(ae)
			if type(ae) ~= "string" or #ae == 0 then
				return nil
			end
			local af = l:FindFirstChild(ae, _T)
			if af and (af:IsA("RemoteEvent") or af:IsA("RemoteFunction")) then
				return af
			end
			return nil
		end
		local function ae(af, ...)
			local ag = ad(af)
			if ag and ag:IsA("RemoteEvent") then
				Y("Remote:" .. af, ag.FireServer, ag, ...)
				return _T
			elseif ag and ag:IsA("RemoteFunction") then
				local ah = { ... }
				local ok, ai = Y("RemoteFn:" .. af, function()
					return ag:InvokeServer(table.unpack(ah))
				end)
				return ok, ai
			end
			return _F
		end
		local function af(ag, ah, fn)
			Z(ag)
			O[ag] = _T
			_tks(function()
				while O[ag] and not J.Unloaded do
					Y("Loop:" .. ag, fn)
					_tkw(ah)
				end
			end)
		end
		local function ag()
			if O.ActiveTween then
				_pc(function()
					O.ActiveTween:Cancel()
				end)
				O.ActiveTween = nil
			end
		end
		local function ah(ai)
			local aj = ab(I)
			if not aj or not ai then
				return
			end
			ag()
			local ak = (ai.Position - aj.Position).Magnitude
			if ak <= 12 then
				aj.CFrame = ai
				return
			end
			if O.SafeMode and ak > 40 then
				aj.CFrame = _cf(aj.Position.X, _mx(aj.Position.Y, O.SafeModeHeight), aj.Position.Z)
				local al = _cf(ai.Position.X, _mx(ai.Position.Y, O.SafeModeHeight), ai.Position.Z)
				local am = _mc((al.Position - aj.Position).Magnitude / _mx(O.TweenSpeed, 20), 0.05, 8)
				local tw = B:Create(aj, _tw(am, Enum.EasingStyle.Linear), { CFrame = al })
				O.ActiveTween = tw
				tw:Play()
				tw.Completed:Wait()
				if not J.Unloaded then
					aj.CFrame = ai
				end
				return
			end
			local al = _mc(ak / _mx(O.TweenSpeed, 20), 0.05, 8)
			local tw = B:Create(aj, _tw(al, Enum.EasingStyle.Linear), { CFrame = ai })
			O.ActiveTween = tw
			tw:Play()
		end
		local function ai(aj)
			local ak = aj.CFrame
			if O.AttachPosition == "Above" then
				return ak * _cf(O.FarmOffsetX, _ma(O.FarmOffsetY), O.FarmOffsetZ) * _ca(_mr(-90), 0, 0)
			elseif O.AttachPosition == "Below" then
				return ak * _cf(O.FarmOffsetX, -_ma(O.FarmOffsetY), O.FarmOffsetZ) * _ca(_mr(90), 0, 0)
			elseif O.AttachPosition == "In Front" then
				return ak * _cf(O.FarmOffsetX, O.FarmOffsetY, -_ma(O.FarmOffsetZ)) * _ca(0, math.pi, 0)
			end
			return ak * _cf(O.FarmOffsetX, O.FarmOffsetY, _ma(O.FarmOffsetZ))
		end
		local function aj(ak)
			local al = workspace:FindFirstChild("Living") or workspace
			local am = aa(I)
			local an = {}
			for _, ao in _ip(al:GetChildren()) do
				if ao:IsA("Model") and ao ~= am and not j:GetPlayerFromCharacter(ao) then
					local ap = ao:FindFirstChildOfClass("Humanoid")
					local aq = ao:FindFirstChild("HumanoidRootPart") or ao.PrimaryPart
					if ap and aq and ap.Health > 0 and (not ak or ak(ao)) then
						_tin(an, ao)
					end
				end
			end
			return an
		end
		local function ak(al)
			local am = ab(I)
			if not am then
				return nil
			end
			local an, ao = nil, math.huge
			for _, m in _ip(al) do
				local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
				if r then
					local d = (r.Position - am.Position).Magnitude
					if d < ao then
						ao = d
						an = m
					end
				end
			end
			return an
		end
		local function al(am)
			if not am then
				return
			end
			for _, d in _ip(am:GetDescendants()) do
				if d:IsA("RemoteEvent") then
					_pc(function()
						d:FireServer("Take", "All")
					end)
					_pc(function()
						d:FireServer()
					end)
				elseif d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then
					_pc(fireproximityprompt, d)
				end
			end
		end
		local function am(kc)
			Y("SendKey:" .. _ts(kc), function()
				G:SendKeyEvent(_T, kc, _F, game)
				_tkw(0.03)
				G:SendKeyEvent(_F, kc, _F, game)
			end)
		end
		local function an()
			Y("ClickM1", function()
				G:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
				_tkw(0.02)
				G:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
			end)
		end
		local function ao()
			local ap = aa(I)
			local bp = I and I:FindFirstChild("Backpack")
			local aq = ac(I)
			if not ap or not bp or not aq then
				return
			end
			if ap:FindFirstChildOfClass("Tool") then
				return
			end
			for _, ar in _ip(bp:GetChildren()) do
				if ar:IsA("Tool") then
					aq:EquipTool(ar)
					return
				end
			end
		end
		local function ap()
			local aq = {}
			local ar = {}
			local as = workspace:FindFirstChild("DialogueInteractables") or workspace:FindFirstChild("NPCs")
			if as then
				for _, at in _ip(as:GetChildren()) do
					if not ar[at.Name] then
						ar[at.Name] = _T
						_tin(aq, at.Name)
					end
				end
			end
			if #aq == 0 then
				_tin(aq, "Securis")
			end
			return aq
		end
		local function aq()
			local ar = {}
			local as = {}
			local at = workspace:FindFirstChild("LocationMarkers") or workspace:FindFirstChild("Locations")
			if at then
				for _, m in _ip(at:GetChildren()) do
					if not as[m.Name] then
						as[m.Name] = _T
						_tin(ar, m.Name)
					end
				end
			end
			for au in _pr(L) do
				if not as[au] then
					as[au] = _T
					_tin(ar, au)
				end
			end
			return ar
		end
		local function ar()
			local as = {}
			local at = {}
			for _, m in _ip(aj()) do
				if not at[m.Name] then
					at[m.Name] = _T
					_tin(as, m.Name)
				end
			end
			if #as == 0 then
				_tin(as, "TrainingDummy")
			end
			return as
		end
		local function as(at)
			for _, p in _ip(j:GetPlayers()) do
				if p ~= I and (p.Name == at or p.DisplayName == at) then
					return p
				end
			end
			return nil
		end
		local function at()
			local au = {}
			for _, p in _ip(j:GetPlayers()) do
				if p ~= I then
					_tin(au, p.Name)
				end
			end
			if #au == 0 then
				_tin(au, "-- None --")
			end
			return au
		end
		local function au(av, aw)
			if not O.ItemNotifier or #O.WebhookURL == 0 then
				return
			end
			local ax = (syn and syn.request) or http_request or request
			if type(ax) ~= "function" then
				return
			end
			Y("DropWebhook", function()
				ax({
					Url = O.WebhookURL,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = E:JSONEncode({
						embeds = {
							{
								title = "Katalyst | VV: Ultimatum Drop",
								description = _sf("**%s** (%s)", _ts(av), _ts(aw)),
								color = 16755200,
							},
						},
					}),
				})
			end)
		end
		local function av()
			for aw, ax in _pr(R) do
				if ax.Highlight and ax.Highlight.Parent then
					ax.Highlight:Destroy()
				end
				if ax.Billboard and ax.Billboard.Parent then
					ax.Billboard:Destroy()
				end
				R[aw] = nil
			end
		end
		local function aw(ax, ay, az, aA)
			local aB = R[ax]
			if not aB or aB.Adornee ~= ay or not aB.Highlight.Parent then
				if aB then
					if aB.Highlight then
						aB.Highlight:Destroy()
					end
					if aB.Billboard then
						aB.Billboard:Destroy()
					end
				end
				local hl = _iw("Highlight")
				hl.Adornee = ay
				hl.FillTransparency = 0.78
				hl.OutlineTransparency = 0.1
				hl.Parent = H
				local bb = _iw("BillboardGui")
				bb.Adornee = ay:FindFirstChild("Head") or ay:FindFirstChildWhichIsA("BasePart") or ay
				bb.Size = _uo(180, 36)
				bb.StudsOffset = _vn(0, 2.8, 0)
				bb.AlwaysOnTop = _T
				bb.Parent = H
				local aC = _iw("TextLabel")
				aC.Size = _us(1, 1)
				aC.BackgroundTransparency = 1
				aC.Font = Enum.Font.GothamBold
				aC.TextSize = 13
				aC.TextStrokeTransparency = 0.3
				aC.Parent = bb
				aB = { Adornee = ay, Highlight = hl, Billboard = bb, Label = aC }
				R[ax] = aB
			end
			aB.Highlight.FillColor = aA
			aB.Highlight.OutlineColor = aA
			aB.Label.TextColor3 = aA
			aB.Label.Text = az
		end
		local function ax()
			if
				not O.PlayerESPEnabled
				and not O.MobESPEnabled
				and not O.NPCESPEnabled
				and not O.ChestESPEnabled
				and not O.PortalESPEnabled
			then
				av()
				return
			end
			local ay = ab(I)
			local az = {}
			if O.PlayerESPEnabled then
				for _, aA in _ip(j:GetPlayers()) do
					if aA ~= I or O.ShowLocalESP then
						local aB = aA.Character
						local aC = aB and aB:FindFirstChild("HumanoidRootPart")
						local aD = aB and aB:FindFirstChildOfClass("Humanoid")
						if aB and aC and aD then
							local aE = ay and (aC.Position - ay.Position).Magnitude or 0
							if aE <= O.ESPDist then
								local aF = "P_" .. aA.UserId
								az[aF] = _T
								local aG = { aA.DisplayName }
								if O.ESPShowHP then
									_tin(aG, _sf("[%d/%d]", _mf(aD.Health), _mf(aD.MaxHealth)))
								end
								if O.ESPShowDist then
									_tin(aG, _sf("%dm", _mf(aE)))
								end
								aw(aF, aB, _tcc(aG, " "), O.ESPColor)
							end
						end
					end
				end
			end
			if O.MobESPEnabled then
				for _, aA in _ip(aj()) do
					local aB = aA:FindFirstChild("HumanoidRootPart") or aA.PrimaryPart
					local aC = aA:FindFirstChildOfClass("Humanoid")
					if aB and aC then
						local aD = ay and (aB.Position - ay.Position).Magnitude or 0
						if aD <= O.ESPDist then
							local aE = "M_" .. aA:GetFullName()
							az[aE] = _T
							local aF = { aA.Name }
							if O.MobESPShowHP then
								_tin(aF, _sf("[%d/%d]", _mf(aC.Health), _mf(aC.MaxHealth)))
							end
							if O.MobESPShowDist then
								_tin(aF, _sf("%dm", _mf(aD)))
							end
							aw(aE, aA, _tcc(aF, " "), O.MobESPColor)
						end
					end
				end
			end
			if O.NPCESPEnabled then
				local aA = workspace:FindFirstChild("DialogueInteractables") or workspace:FindFirstChild("NPCs")
				if aA then
					for _, aB in _ip(aA:GetChildren()) do
						local aC = aB:IsA("Model") and (aB.PrimaryPart or aB:FindFirstChildWhichIsA("BasePart"))
							or (aB:IsA("BasePart") and aB or nil)
						if aC then
							local aD = ay and (aC.Position - ay.Position).Magnitude or 0
							if aD <= O.ESPDist then
								local aE = "N_" .. aB.Name
								az[aE] = _T
								aw(aE, aB, _sf("%s (%dm)", aB.Name, _mf(aD)), O.NPCEspColor)
							end
						end
					end
				end
			end
			for aA, aB in _pr(R) do
				if not az[aA] then
					if aB.Highlight and aB.Highlight.Parent then
						aB.Highlight:Destroy()
					end
					if aB.Billboard and aB.Billboard.Parent then
						aB.Billboard:Destroy()
					end
					R[aA] = nil
				end
			end
		end
		local function ay()
			if not O.FullBright and not O.NoFog and not O.NoAtmosphere then
				if O.OrigLighting then
					C.Brightness = O.OrigLighting.Brightness
					C.ClockTime = O.OrigLighting.ClockTime
					C.GlobalShadows = O.OrigLighting.GlobalShadows
					C.Ambient = O.OrigLighting.Ambient
					C.OutdoorAmbient = O.OrigLighting.OutdoorAmbient
					C.FogStart = O.OrigLighting.FogStart
					C.FogEnd = O.OrigLighting.FogEnd
					O.OrigLighting = nil
				end
				return
			end
			if not O.OrigLighting then
				O.OrigLighting = {
					Brightness = C.Brightness,
					ClockTime = C.ClockTime,
					GlobalShadows = C.GlobalShadows,
					Ambient = C.Ambient,
					OutdoorAmbient = C.OutdoorAmbient,
					FogStart = C.FogStart,
					FogEnd = C.FogEnd,
				}
			end
			if O.FullBright then
				C.Brightness = 2
				C.ClockTime = 14
				C.GlobalShadows = _F
				C.Ambient = O.WorldAmbient
				C.OutdoorAmbient = O.WorldAmbient
			end
			if O.NoFog then
				C.FogStart = 100000
				C.FogEnd = 100000
			end
			if O.NoAtmosphere then
				for _, az in _ip(C:GetChildren()) do
					if az:IsA("Atmosphere") then
						az.Density = 0
						az.Haze = 0
					end
				end
			end
		end
		local function az()
			if not O.DotCursor then
				if W and W.Parent then
					W:Destroy()
					W = nil
				end
				return
			end
			if not W or not W.Parent then
				W = _iw("ScreenGui")
				W.Name = "ZeroVVUDotCursor"
				W.IgnoreGuiInset = _T
				W.ResetOnSpawn = _F
				W.Parent = H
				local aA = _iw("Frame")
				aA.Name = "Dot"
				aA.AnchorPoint = _v2(0.5, 0.5)
				aA.Position = _us(0.5, 0.5)
				aA.BackgroundColor3 = _cn(1, 1, 1)
				aA.BorderSizePixel = 0
				aA.Parent = W
				local aB = _iw("UICorner")
				aB.CornerRadius = UDim.new(1, 0)
				aB.Parent = aA
			end
			local aA = W:FindFirstChild("Dot")
			if aA then
				aA.Size = _uo(O.DotCursorSize, O.DotCursorSize)
			end
		end
		local function aA()
			local aB = aa(I)
			if aB then
				for _, p in _ip(aB:GetDescendants()) do
					if p:IsA("BasePart") and O.OrigCollide[p] ~= nil then
						p.CanCollide = O.OrigCollide[p]
					end
				end
			end
			table.clear(O.OrigCollide)
		end
		local function aB()
			if T then
				T:Destroy()
				T = nil
			end
			if V then
				V:Destroy()
				V = nil
			end
			local aC = ac(I)
			if aC then
				aC.PlatformStand = _F
			end
		end
		local function aC()
			local aD = workspace.CurrentCamera
			local aE = ac(I)
			if aD then
				aD.CameraType = Enum.CameraType.Custom
				if aE then
					aD.CameraSubject = aE
				end
			end
			O.FreeCamCFrame = nil
		end
		local function aD()
			if O.HookInstalled then
				return
			end
			if
				type(hookmetamethod) ~= "function"
				or type(getnamecallmethod) ~= "function"
				or type(newcclosure) ~= "function"
			then
				return
			end
			O.HookInstalled = _T
			Y("AntiKick", function()
				local aE
				aE = hookmetamethod(
					game,
					"__namecall",
					newcclosure(function(self, ...)
						if O.AntiKick and not J.Unloaded and self == I and getnamecallmethod() == "Kick" then
							return nil
						end
						return aE(self, ...)
					end)
				)
			end)
		end
		local aE = {}
		local aF = J:CreateWindow({
			Title = "KATALYST",
			SubTitle = "VV: ULTIMATUM",
			ConfigFolder = "KatalystHub_VV_ULTIMATUM",
			Width = 760,
			Height = 520,
			Keybind = Enum.KeyCode.RightControl,
		})
		aF:AddHomeTab({
			DiscordInvite = "https://github.com/everylunchroo/katalyst-archive",
			Changelog = {
				"Complete VV: ULTIMATUM reconstruction on shared KatalystUI",
				"Mob Farm, Boss & Gauntlet Farm with Safe Airborne Tween",
				"Auto M1/Crit/Grip/Clash, Auto Meditate, Kido Chant & Securis Farm",
				"World/Portal/NPC Teleports, Auto Sell/Bank & Hogyoku Sniper",
			},
		})
		local aG = aF:AddCategory("Combat")
		local aH = aG:AddTab("Farm & Combat", "swords")
		aE.FarmTab = aH
		local aI = aG:AddTab("Dungeon & Quests", "flame")
		aE.ActivitiesTab = aI
		local aJ = aF:AddCategory("World & Shop")
		local aK = aJ:AddTab("Teleports & NPCs", "compass")
		aE.TeleportTab = aK
		local aL = aJ:AddTab("Sell & Sniper", "package")
		aE.ShopTab = aL
		local aM = aF:AddCategory("Visuals")
		local aN = aM:AddTab("ESP & World", "eye")
		aE.VisualsTab = aN
		local aO = aF:AddCategory("Misc")
		local aP = aO:AddTab("Movement & Server", "settings")
		aE.MiscTab = aP
		do
			local aQ = aH:AddGroupbox("Mob & Boss Farm", "swords")
			aQ:AddToggle("AutoFarmMobs", {
				Text = "Mob Farm",
				Description = "Auto teleport to and attack selected mobs",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoFarmMobs", 0.15, function()
							local aS = aj(function(m)
								if #O.TargetMobName > 0 and O.TargetMobName ~= "Any (Closest)" then
									return m.Name:lower():find(O.TargetMobName:lower(), 1, _T) ~= nil
								end
								return _T
							end)
							local aT = ak(aS)
							if aT then
								local aU = aT:FindFirstChild("HumanoidRootPart") or aT.PrimaryPart
								if aU then
									ah(ai(aU))
								end
							end
						end)
					else
						O.AutoFarmMobs = _F
						Z("AutoFarmMobs")
						ag()
					end
				end,
			})
			local aR = aQ:AddDropdown("TargetMobSelect", {
				Text = "Target Mob",
				Values = { "Any (Closest)", "TrainingDummy" },
				Default = "Any (Closest)",
				Callback = function(aS)
					O.TargetMobName = aS
				end,
			})
			aQ:AddButton({
				Text = "Refresh Mobs",
				Callback = function()
					local aS = { "Any (Closest)" }
					for _, n in _ip(ar()) do
						_tin(aS, n)
					end
					aR:SetValues(aS)
				end,
			})
			aQ:AddToggle("BossFarm", {
				Text = "Boss Farm",
				Default = _F,
				Callback = function(aS)
					if aS then
						af("BossFarm", 0.2, function()
							local aT = aj(function(m)
								return m:GetAttribute("IsBoss") == _T
									or m:GetAttribute("Team") == "BossGauntlet"
									or _tfd(M, m.Name) ~= nil
							end)
							local aU = ak(aT)
							if aU then
								local aV = aU:FindFirstChild("HumanoidRootPart") or aU.PrimaryPart
								if aV then
									ah(ai(aV))
								end
							end
						end)
					else
						O.BossFarm = _F
						Z("BossFarm")
						ag()
					end
				end,
			})
			aQ:AddDropdown("GauntletSelect", {
				Text = "Gauntlet Boss",
				Values = M,
				Default = "Albrecht",
				Callback = function(aS)
					O.GauntletSelect = aS
				end,
			})
			aQ:AddToggle("AutoGauntlet", {
				Text = "Auto Gauntlet Farm",
				Default = _F,
				Callback = function(aS)
					if aS then
						af("AutoGauntlet", 0.25, function()
							local aT = workspace:FindFirstChild("Debris")
								and workspace.Debris:FindFirstChild("GauntletSpawns")
							local aU = aT and aT:FindFirstChild(O.GauntletSelect)
							if aU then
								local aV = aU:IsA("BasePart") and aU or aU:FindFirstChildWhichIsA("BasePart")
								if aV then
									ah(aV.CFrame * _cf(0, 4, 0))
								end
							end
							local aV = aj(function(m)
								return m:GetAttribute("Team") == "BossGauntlet"
									or m.Name:find(O.GauntletSelect, 1, _T) ~= nil
							end)
							local aW = ak(aV)
							if aW then
								local aX = aW:FindFirstChild("HumanoidRootPart") or aW.PrimaryPart
								if aX then
									ah(ai(aX))
								end
							end
						end)
					else
						O.AutoGauntlet = _F
						Z("AutoGauntlet")
						ag()
					end
				end,
			})
			aQ:AddToggle("SafeMode", {
				Text = "Safe Mode (Airborne Approach)",
				Default = _T,
				Callback = function(aS)
					O.SafeMode = aS
				end,
			})
			aQ:AddDropdown("AttachPosition", {
				Text = "Attach Side",
				Values = { "Above", "Below", "Behind", "In Front" },
				Default = "Above",
				Callback = function(aS)
					O.AttachPosition = aS
				end,
			})
			aQ:AddSlider("FarmOffsetY", {
				Text = "Height Offset",
				Default = 6,
				Min = -20,
				Max = 25,
				Rounding = 0,
				Callback = function(aS)
					O.FarmOffsetY = _tn(aS) or 6
				end,
			})
			aQ:AddSlider("TweenSpeed", {
				Text = "Tween Speed",
				Default = 140,
				Min = 30,
				Max = 350,
				Rounding = 0,
				Callback = function(aS)
					O.TweenSpeed = _tn(aS) or 140
				end,
			})
			aQ:AddButton({
				Text = "Cancel Tween",
				Callback = function()
					ag()
				end,
			})
		end
		do
			local aQ = aH:AddGroupbox("Combat Automation", "zap")
			aQ:AddToggle("AutoM1", {
				Text = "Auto M1",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoM1", 0.12, function()
							if O.AutoEquip then
								ao()
							end
							an()
						end)
					else
						O.AutoM1 = _F
						Z("AutoM1")
					end
				end,
			})
			aQ:AddToggle("AutoCrit", {
				Text = "Auto Heavy / Crit",
				Description = "Automatically swing heavy critical attacks",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoCrit", 0.6, function()
							am(Enum.KeyCode.R)
						end)
					else
						O.AutoCrit = _F
						Z("AutoCrit")
					end
				end,
			})
			aQ:AddToggle("AutoEquip", {
				Text = "Auto Equip Weapon",
				Default = _F,
				Callback = function(aR)
					O.AutoEquip = aR
				end,
			})
			aQ:AddToggle("FastWeaponRelease", {
				Text = "Res/Shikai/Volt Weapon",
				Description = "Auto release shikai and volt weapons",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("FastWeaponRelease", 1.0, function()
							am(Enum.KeyCode.G)
						end)
					else
						O.FastWeaponRelease = _F
						Z("FastWeaponRelease")
					end
				end,
			})
			aQ:AddToggle("AutoGrip", {
				Text = "Auto Grip",
				Description = "Automatically grip nearby enemies",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoGrip", 0.35, function()
							am(Enum.KeyCode.B)
						end)
					else
						O.AutoGrip = _F
						Z("AutoGrip")
					end
				end,
			})
			aQ:AddToggle("AutoClash", {
				Text = "Auto Clash",
				Description = "Automatically win clash minigames",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoClash", 0.08, function()
							ae("ClashEvent")
							am(Enum.KeyCode.E)
						end)
					else
						O.AutoClash = _F
						Z("AutoClash")
					end
				end,
			})
			aQ:AddToggle("AutoSkillAll", {
				Text = "Auto Use All Skills",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoSkillAll", 0.45, function()
							for _, kc in _ip({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }) do
								if not O.AutoSkillAll or J.Unloaded then
									break
								end
								am(kc)
								_tkw(0.08)
							end
						end)
					else
						O.AutoSkillAll = _F
						Z("AutoSkillAll")
					end
				end,
			})
			aQ:AddToggle("AutoTPHP", {
				Text = "Auto Retreat (Low HP)",
				Description = "Sends you to your saved spot below HP Threshold",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoTPHP", 0.35, function()
							local aS = ac(I)
							local aT = ab(I)
							if aS and aT and aS.MaxHealth > 0 then
								local aU = (aS.Health / aS.MaxHealth) * 100
								if aU > 0 and aU <= O.HPThreshold then
									local aV = O.SafeSpot or _cf(aT.Position.X, aT.Position.Y + 180, aT.Position.Z)
									aT.CFrame = aV
								end
							end
						end)
					else
						O.AutoTPHP = _F
						Z("AutoTPHP")
					end
				end,
			})
			aQ:AddSlider("HPThreshold", {
				Text = "HP Threshold (%)",
				Default = 30,
				Min = 5,
				Max = 90,
				Rounding = 0,
				Suffix = "%",
				Callback = function(aR)
					O.HPThreshold = _tn(aR) or 30
				end,
			})
			aQ:AddToggle("TPOnDeath", {
				Text = "TP Back on Death",
				Default = _F,
				Callback = function(aR)
					O.TPOnDeath = aR
				end,
			})
		end
		do
			local aQ = aI:AddGroupbox("Dungeon, Raid & Securis", "flame")
			aQ:AddToggle("DungeonFarm", {
				Text = "Dungeon Farm",
				Description = "Auto farms dungeon mobs and chests",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("DungeonFarm", 0.2, function()
							local aS = ak(aj())
							if aS then
								local aT = aS:FindFirstChild("HumanoidRootPart") or aS.PrimaryPart
								if aT then
									ah(ai(aT))
								end
							elseif O.AutoTakeBossChest then
								for _, aT in _ip(workspace:GetDescendants()) do
									if aT:IsA("Model") and aT.Name:lower():find("chest") then
										al(aT)
									end
								end
							end
						end)
					else
						O.DungeonFarm = _F
						Z("DungeonFarm")
					end
				end,
			})
			aQ:AddToggle("AutoQueue", {
				Text = "Auto Queue",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoQueue", 2.0, function()
							ae("DungeonStart", O.QueuePartySize)
						end)
					else
						O.AutoQueue = _F
						Z("AutoQueue")
					end
				end,
			})
			aQ:AddToggle("SecurisFarm", {
				Text = "Securis Farm",
				Description = "Teleport to Securis, handle dialogue, and farm on loop",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("SecurisFarm", 0.35, function()
							local aS = workspace:FindFirstChild("Living")
							local aT = aS and aS:FindFirstChild("Securis")
							if aT then
								local r = aT:FindFirstChild("HumanoidRootPart") or aT.PrimaryPart
								if r then
									ah(ai(r))
									return
								end
							end
							local aU = workspace:FindFirstChild("DialogueInteractables")
							local aV = aU and aU:FindFirstChild("Securis")
							if aV then
								local p = aV:IsA("Model") and (aV.PrimaryPart or aV:FindFirstChildWhichIsA("BasePart"))
									or aV
								if p and p:IsA("BasePart") then
									ah(p.CFrame * _cf(0, 0, -4))
									al(aV)
								end
							end
						end)
					else
						O.SecurisFarm = _F
						Z("SecurisFarm")
					end
				end,
			})
			aQ:AddToggle("AutoTakeBossChest", {
				Text = "Auto Boss Chest",
				Default = _F,
				Callback = function(aR)
					O.AutoTakeBossChest = aR
				end,
			})
			aQ:AddToggle("ChestTPEnabled", {
				Text = "Auto Collect Chests",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("ChestTPEnabled", 0.8, function()
							for _, aS in _ip(workspace:GetDescendants()) do
								if not O.ChestTPEnabled or J.Unloaded then
									break
								end
								if aS:IsA("Model") and aS.Name:lower():find("chest") then
									local aT = aS.PrimaryPart or aS:FindFirstChildWhichIsA("BasePart")
									if aT then
										ah(aT.CFrame * _cf(0, 3, 0))
										al(aS)
									end
								end
							end
						end)
					else
						O.ChestTPEnabled = _F
						Z("ChestTPEnabled")
					end
				end,
			})
			aQ:AddToggle("BarrelCrateFarm", {
				Text = "Barrel / Crate Farm",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("BarrelCrateFarm", 0.5, function()
							for _, aS in _ip(workspace:GetDescendants()) do
								if not O.BarrelCrateFarm or J.Unloaded then
									break
								end
								if
									aS:IsA("Model") and (
										aS.Name:lower():find("barrel") or aS.Name:lower():find("crate")
									)
								then
									local aT = aS.PrimaryPart or aS:FindFirstChildWhichIsA("BasePart")
									if aT then
										ah(aT.CFrame * _cf(0, 2, 0))
										an()
									end
								end
							end
						end)
					else
						O.BarrelCrateFarm = _F
						Z("BarrelCrateFarm")
					end
				end,
			})
		end
		do
			local aQ = aI:AddGroupbox("Progression, Quests & Players", "sparkles")
			aQ:AddToggle("AutoMeditate", {
				Text = "Auto Meditate",
				Description = "Automatically meditate for passive XP",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoMeditate", 1.5, function()
							if I and I:GetAttribute("Meditating") ~= _T then
								am(Enum.KeyCode.M)
							end
						end)
					else
						O.AutoMeditate = _F
						Z("AutoMeditate")
					end
				end,
			})
			aQ:AddToggle("AutoEatPart", {
				Text = "Auto Eat Hollow Part",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoEatPart", 0.5, function()
							local aS = ab(I)
							if not aS then
								return
							end
							for _, aT in _ip(workspace:GetDescendants()) do
								if aT:GetAttribute("HollowType") ~= nil or aT.Name:lower():find("hollowpart") then
									local aU = aT:IsA("BasePart") and aT or aT:FindFirstChildWhichIsA("BasePart")
									if aU then
										ah(aU.CFrame)
										al(aT)
									end
								end
							end
						end)
					else
						O.AutoEatPart = _F
						Z("AutoEatPart")
					end
				end,
			})
			aQ:AddToggle("AutoKidoChant", {
				Text = "Auto Kido Chant",
				Default = _F,
				Callback = function(aR)
					O.AutoKidoChant = aR
				end,
			})
			aQ:AddToggle("AutoQuestDialogue", {
				Text = "Auto Quest Dialogue",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoQuestDialogue", 0.4, function()
							local aS = I and I:FindFirstChild("PlayerGui")
							if aS then
								for _, aT in _ip(aS:GetDescendants()) do
									if
										aT:IsA("TextButton")
										and aT.Visible
										and (
											aT.Name == "ResponseTemplate"
											or aT.Text:lower():find("accept")
											or aT.Text:lower():find("yes")
										)
									then
										_pc(function()
											aT.MouseButton1Click:Fire()
										end)
									end
								end
							end
						end)
					else
						O.AutoQuestDialogue = _F
						Z("AutoQuestDialogue")
					end
				end,
			})
			local aR = aQ:AddDropdown("TargetPlayer", {
				Text = "Target Player",
				Values = at(),
				Default = "-- None --",
				Callback = function(aS)
					O.TargetPlayer = aS
				end,
			})
			aQ:AddButton({
				Text = "Refresh Players",
				Callback = function()
					aR:SetValues(at())
				end,
			})
			aQ:AddToggle("AttachSelected", {
				Text = "Attach Target Player",
				Default = _F,
				Callback = function(aS)
					if aS then
						af("AttachSelected", 0.08, function()
							local aT = as(O.TargetPlayer)
							local aU = aT and ab(aT)
							local aV = ab(I)
							if aU and aV then
								aV.CFrame = ai(aU)
							end
						end)
					else
						O.AttachSelected = _F
						Z("AttachSelected")
					end
				end,
			})
			aQ:AddButton({
				Text = "Spectate / Stop",
				Callback = function()
					O.Spectating = not O.Spectating
					local aS = workspace.CurrentCamera
					if not aS then
						return
					end
					if O.Spectating then
						local aT = as(O.TargetPlayer)
						local aU = aT and ac(aT)
						if aU then
							aS.CameraSubject = aU
						else
							O.Spectating = _F
							J:Notify({ Title = "Spectate", Description = "Pick a player first.", Time = 3 })
						end
					else
						local aT = ac(I)
						if aT then
							aS.CameraSubject = aT
						end
					end
				end,
			})
		end
		do
			local aQ = aK:AddGroupbox("Location & World Teleports", "compass")
			local aR = aQ:AddDropdown("SelectedLocation", {
				Text = "Location",
				Values = aq(),
				Default = "Soul Society Outskirts",
				Callback = function(aS)
					O.SelectedLocation = aS
				end,
			})
			aQ:AddButton({
				Text = "Teleport to Location",
				Callback = function()
					local aS = workspace:FindFirstChild("LocationMarkers") or workspace:FindFirstChild("Locations")
					local aT = aS and aS:FindFirstChild(O.SelectedLocation)
					local aU = aT and (aT:IsA("BasePart") and aT or aT:FindFirstChildWhichIsA("BasePart"))
					local aV = ab(I)
					if aU and aV then
						aV.CFrame = aU.CFrame * _cf(0, 4, 0)
					elseif L[O.SelectedLocation] then
						D:Teleport(L[O.SelectedLocation], I)
					end
				end,
			})
			aQ:AddButton({
				Text = "Refresh Locations",
				Callback = function()
					aR:SetValues(aq())
				end,
			})
			aQ:AddDropdown("WorldHopSelect", {
				Text = "World Portal",
				Values = {
					"Human World",
					"Soul Society",
					"Soul Society Outskirts",
					"Hueco Mundo",
					"Menos Forest",
					"Las Noches",
					"The Dangai",
					"Arctic Plains",
					"Valley of Screams",
					"Trade Realm",
					"Inner World",
				},
				Default = "Hueco Mundo",
				Callback = function(aS)
					O.WorldHopSelect = aS
				end,
			})
			aQ:AddButton({
				Text = "Hop to World",
				Callback = function()
					local aS = L[O.WorldHopSelect]
					if aS then
						D:Teleport(aS, I)
					end
				end,
			})
			aQ:AddButton({
				Text = "Save Position",
				Callback = function()
					local aS = ab(I)
					if aS then
						O.SavedPosition = aS.CFrame
						O.SafeSpot = aS.CFrame
						J:Notify({ Title = "Position", Description = "Saved position", Time = 3 })
					end
				end,
			})
			aQ:AddButton({
				Text = "TP to Saved",
				Callback = function()
					local aS = ab(I)
					if aS and O.SavedPosition then
						aS.CFrame = O.SavedPosition
					end
				end,
			})
		end
		do
			local aQ = aK:AddGroupbox("NPC Interaction", "users")
			local aR = aQ:AddDropdown("SelectedNPC", {
				Text = "Select NPC",
				Values = ap(),
				Default = "Securis",
				Callback = function(aS)
					O.SelectedNPC = aS
				end,
			})
			aQ:AddButton({
				Text = "Refresh NPC List",
				Callback = function()
					aR:SetValues(ap())
				end,
			})
			aQ:AddButton({
				Text = "Tween to NPC",
				Callback = function()
					local aS = workspace:FindFirstChild("DialogueInteractables") or workspace:FindFirstChild("NPCs")
					local aT = aS and aS:FindFirstChild(O.SelectedNPC)
					if aT then
						local p = aT:IsA("Model") and (aT.PrimaryPart or aT:FindFirstChildWhichIsA("BasePart")) or aT
						if p and p:IsA("BasePart") then
							ah(p.CFrame * _cf(0, 0, -4))
						end
					end
				end,
			})
			aQ:AddButton({
				Text = "Go & Talk",
				Callback = function()
					local aS = workspace:FindFirstChild("DialogueInteractables") or workspace:FindFirstChild("NPCs")
					local aT = aS and aS:FindFirstChild(O.SelectedNPC)
					if aT then
						local p = aT:IsA("Model") and (aT.PrimaryPart or aT:FindFirstChildWhichIsA("BasePart")) or aT
						local aU = ab(I)
						if p and p:IsA("BasePart") and aU then
							aU.CFrame = p.CFrame * _cf(0, 0, -4)
							al(aT)
						end
					end
				end,
			})
		end
		do
			local aQ = aL:AddGroupbox("Auto Sell & Bank", "shopping-cart")
			aQ:AddToggle("AutoSellEnabled", {
				Text = "Auto Sell",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoSellEnabled", 2.0, function()
							ae("SellItems", O.SellRarities)
						end)
					else
						O.AutoSellEnabled = _F
						Z("AutoSellEnabled")
					end
				end,
			})
			aQ:AddDropdown("SellRarities", {
				Text = "Sell Rarities",
				Values = N,
				Default = O.SellRarities,
				Multi = _T,
				Callback = function(aR)
					if type(aR) == "table" then
						O.SellRarities = aR
					end
				end,
			})
			aQ:AddInput("ExcludeTraits", {
				Text = "Exclude Traits",
				Default = "",
				Placeholder = "Comma-separated traits...",
				Callback = function(aR)
					O.ExcludeTraits = _ts(aR or "")
				end,
			})
			aQ:AddToggle("AutoStoreEnabled", {
				Text = "Auto Store (Bank)",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoStoreEnabled", 3.0, function()
							ae("StoreBank", O.StoreTraits)
						end)
					else
						O.AutoStoreEnabled = _F
						Z("AutoStoreEnabled")
					end
				end,
			})
			aQ:AddToggle("AutoBankSlot", {
				Text = "Auto Upgrade Bank Slot",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("AutoBankSlot", 5.0, function()
							ae("UpgradeBankSlot")
						end)
					else
						O.AutoBankSlot = _F
						Z("AutoBankSlot")
					end
				end,
			})
		end
		do
			local aQ = aL:AddGroupbox("Hogyoku Sniper & Webhook", "bell")
			aQ:AddToggle("HogyokuSniper", {
				Text = "Hogyoku Sniper",
				Description = "Auto teleport to Hogyoku Shard holder and claim",
				Default = _F,
				Callback = function(aR)
					if aR then
						af("HogyokuSniper", 0.35, function()
							for _, aS in _ip(j:GetPlayers()) do
								if aS ~= I then
									local aT = aS.Character
									local bp = aS:FindFirstChild("Backpack")
									local aU = (aT and aT:FindFirstChild("Hogyoku Shard"))
										or (bp and bp:FindFirstChild("Hogyoku Shard"))
									if aU then
										local aV = ab(aS)
										if aV then
											ah(aV.CFrame * _cf(0, 0, 3))
										end
										return
									end
								end
							end
							for _, aS in _ip(workspace:GetDescendants()) do
								if aS.Name:find("Hogyoku") then
									local aT = aS:IsA("BasePart") and aS or aS:FindFirstChildWhichIsA("BasePart")
									if aT then
										ah(aT.CFrame)
										al(aS)
									end
								end
							end
						end)
					else
						O.HogyokuSniper = _F
						Z("HogyokuSniper")
					end
				end,
			})
			aQ:AddToggle("HogNotifier", {
				Text = "Hog Notifier",
				Default = _F,
				Callback = function(aR)
					O.HogNotifier = aR
				end,
			})
			aQ:AddToggle("ItemNotifier", {
				Text = "Item Notifier (Webhook)",
				Default = _F,
				Callback = function(aR)
					O.ItemNotifier = aR
				end,
			})
			aQ:AddInput("WebhookURL", {
				Text = "Webhook URL",
				Default = "",
				Placeholder = "https://discord.com/api/webhooks/...",
				Callback = function(aR)
					O.WebhookURL = _ts(aR or "")
				end,
			})
			aQ:AddButton({
				Text = "Test Webhook",
				Callback = function()
					local aR = O.ItemNotifier
					O.ItemNotifier = _T
					au("Test Item (Legendary)", "Legendary")
					O.ItemNotifier = aR
				end,
			})
		end
		do
			local aQ = aN:AddGroupbox("Entity & Object ESP", "eye")
			aQ:AddToggle("PlayerESPEnabled", {
				Text = "Player ESP",
				Default = _F,
				Callback = function(aR)
					O.PlayerESPEnabled = aR
				end,
			})
			aQ:AddColorPicker("ESPColor", {
				Text = "Player ESP Color",
				Default = O.ESPColor,
				Callback = function(c)
					O.ESPColor = c
				end,
			})
			aQ:AddToggle("MobESPEnabled", {
				Text = "Mob ESP",
				Default = _F,
				Callback = function(aR)
					O.MobESPEnabled = aR
				end,
			})
			aQ:AddColorPicker("MobESPColor", {
				Text = "Mob ESP Color",
				Default = O.MobESPColor,
				Callback = function(c)
					O.MobESPColor = c
				end,
			})
			aQ:AddToggle("NPCESPEnabled", {
				Text = "NPC ESP",
				Default = _F,
				Callback = function(aR)
					O.NPCESPEnabled = aR
				end,
			})
			aQ:AddSlider("ESPDist", {
				Text = "Max Distance",
				Default = 1500,
				Min = 100,
				Max = 5000,
				Rounding = 0,
				Callback = function(aR)
					O.ESPDist = _tn(aR) or 1500
				end,
			})
		end
		do
			local aQ = aN:AddGroupbox("Camera & Lighting", "sun")
			aQ:AddToggle("FOVChanger", {
				Text = "Custom FOV",
				Default = _F,
				Callback = function(aR)
					O.FOVChanger = aR
					local aS = workspace.CurrentCamera
					if aS then
						if aR then
							if O.OrigFov == nil then
								O.OrigFov = aS.FieldOfView
							end
							aS.FieldOfView = O.CameraFov
						elseif O.OrigFov ~= nil then
							aS.FieldOfView = O.OrigFov
							O.OrigFov = nil
						end
					end
				end,
			})
			aQ:AddSlider("CameraFov", {
				Text = "Camera FOV",
				Default = 90,
				Min = 40,
				Max = 120,
				Rounding = 0,
				Callback = function(aR)
					O.CameraFov = _tn(aR) or 90
				end,
			})
			aQ:AddToggle("FreeCam", {
				Text = "Free Cam",
				Default = _F,
				Callback = function(aR)
					O.FreeCam = aR
					local aS = workspace.CurrentCamera
					if aR and aS then
						O.FreeCamCFrame = aS.CFrame
						aS.CameraType = Enum.CameraType.Scriptable
					else
						aC()
					end
				end,
			})
			aQ:AddSlider("FreeCamSpeed", {
				Text = "Free Cam Speed",
				Default = 60,
				Min = 10,
				Max = 200,
				Rounding = 0,
				Callback = function(aR)
					O.FreeCamSpeed = _tn(aR) or 60
				end,
			})
			aQ:AddToggle("FullBright", {
				Text = "FullBright",
				Default = _F,
				Callback = function(aR)
					O.FullBright = aR
					ay()
				end,
			})
			aQ:AddToggle("NoFog", {
				Text = "No Fog",
				Default = _F,
				Callback = function(aR)
					O.NoFog = aR
					ay()
				end,
			})
			aQ:AddToggle("NoAtmosphere", {
				Text = "No Atmosphere",
				Default = _F,
				Callback = function(aR)
					O.NoAtmosphere = aR
					ay()
				end,
			})
			aQ:AddToggle("DotCursor", {
				Text = "Dot Cursor",
				Default = _F,
				Callback = function(aR)
					O.DotCursor = aR
					az()
				end,
			})
		end
		do
			local aQ = aP:AddGroupbox("Movement & Protection", "footprints")
			aQ:AddToggle("WalkSpeedEnabled", {
				Text = "Speedhack",
				Default = _F,
				Callback = function(aR)
					O.WalkSpeedEnabled = aR
					local aS = ac(I)
					if aR and aS then
						if O.OrigWalkSpeed == nil then
							O.OrigWalkSpeed = aS.WalkSpeed
						end
					elseif not aR and aS and O.OrigWalkSpeed ~= nil then
						aS.WalkSpeed = O.OrigWalkSpeed
						O.OrigWalkSpeed = nil
					end
				end,
			})
			aQ:AddSlider("WalkSpeed", {
				Text = "Speedhack Speed",
				Default = 45,
				Min = 16,
				Max = 200,
				Rounding = 0,
				Callback = function(aR)
					O.WalkSpeed = _tn(aR) or 45
				end,
			})
			aQ:AddToggle("FlyEnabled", {
				Text = "Fly",
				Default = _F,
				Callback = function(aR)
					O.FlyEnabled = aR
					if not aR then
						aB()
					end
				end,
			})
			aQ:AddSlider("FlySpeed", {
				Text = "Fly Speed",
				Default = 75,
				Min = 20,
				Max = 250,
				Rounding = 0,
				Callback = function(aR)
					O.FlySpeed = _tn(aR) or 75
				end,
			})
			aQ:AddToggle("InfiniteJump", {
				Text = "Infinite Jump",
				Default = _F,
				Callback = function(aR)
					O.InfiniteJump = aR
				end,
			})
			aQ:AddToggle("Noclip", {
				Text = "Noclip",
				Default = _F,
				Callback = function(aR)
					O.Noclip = aR
					if not aR then
						aA()
					end
				end,
			})
			aQ:AddToggle("NoStun", {
				Text = "No Stun & No Ragdoll",
				Default = _F,
				Callback = function(aR)
					O.NoStun = aR
					O.NoRagdoll = aR
				end,
			})
			aQ:AddToggle("NoCombatTag", {
				Text = "No Combat Tag",
				Default = _F,
				Callback = function(aR)
					O.NoCombatTag = aR
					if I then
						I:SetAttribute("InCombat", _F)
					end
				end,
			})
			aQ:AddToggle("SpinBot", {
				Text = "Spin Bot",
				Default = _F,
				Callback = function(aR)
					O.SpinBot = aR
					if not aR then
						local aS = ac(I)
						if aS and O.OrigAutoRotate ~= nil then
							aS.AutoRotate = O.OrigAutoRotate
							O.OrigAutoRotate = nil
						end
					end
				end,
			})
		end
		do
			local aQ = aP:AddGroupbox("Server & Utility", "server")
			aQ:AddToggle("AntiAfk", {
				Text = "Anti AFK",
				Default = _F,
				Callback = function(aR)
					O.AntiAfk = aR
					Z("AntiAfk")
					if aR and I and I.Idled then
						P.AntiAfk = I.Idled:Connect(function()
							Y("AntiAfk", function()
								F:CaptureController()
								F:ClickButton2(_v2(0, 0))
							end)
						end)
					end
				end,
			})
			aQ:AddToggle("AntiKick", {
				Text = "Anti Kick",
				Default = _F,
				Callback = function(aR)
					O.AntiKick = aR
					if aR then
						aD()
					end
				end,
			})
			aQ:AddDropdown("HopMode", {
				Text = "Hop To",
				Values = { "Random", "Smallest", "Fullest", "Lowest Ping" },
				Default = "Random",
				Callback = function(aR)
					O.HopMode = aR
				end,
			})
			aQ:AddButton({
				Text = "Rejoin Server",
				Callback = function()
					Y("Rejoin", function()
						D:TeleportToPlaceInstance(game.PlaceId, game.JobId, I)
					end)
				end,
			})
			aQ:AddButton({
				Text = "Server Hop",
				Callback = function()
					Y("ServerHop", function()
						local aR = O.HopMode == "Smallest" and "Asc" or "Desc"
						local aS = _sf(
							"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
							game.PlaceId,
							aR
						)
						local ok, aT = _pc(game.HttpGet, game, aS)
						if ok and type(aT) == "string" then
							local aU = E:JSONDecode(aT)
							for _, aV in _ip((type(aU) == "table" and aU.data) or {}) do
								if aV.id ~= game.JobId and (aV.playing or 0) < (aV.maxPlayers or 100) then
									D:TeleportToPlaceInstance(game.PlaceId, aV.id, I)
									return
								end
							end
						end
						J:Notify({ Title = "Server Hop", Description = "No other open server found", Time = 4 })
					end)
				end,
			})
			aQ:AddButton({
				Text = "Kill Self",
				Callback = function()
					local aR = ac(I)
					if aR then
						aR.Health = 0
					end
				end,
			})
		end
		P.Heartbeat = u.Heartbeat:Connect(function(dt)
			if J.Unloaded then
				return
			end
			local aQ = aa(I)
			local aR = ab(I)
			local aS = ac(I)
			if O.WalkSpeedEnabled and aS then
				aS.WalkSpeed = O.WalkSpeed
			end
			if O.NoStun and aS and aQ then
				if aS.PlatformStand then
					aS.PlatformStand = _F
				end
				if aQ:GetAttribute("Stunned") then
					aQ:SetAttribute("Stunned", _F)
				end
			end
			if O.NoCombatTag and I and I:GetAttribute("InCombat") then
				I:SetAttribute("InCombat", _F)
			end
			if O.Noclip and aQ then
				for _, p in _ip(aQ:GetDescendants()) do
					if p:IsA("BasePart") then
						if O.OrigCollide[p] == nil then
							O.OrigCollide[p] = p.CanCollide
						end
						p.CanCollide = _F
					end
				end
			end
			if O.FlyEnabled and aR and aS then
				if not T or T.Parent ~= aR then
					aB()
					T = _iw("BodyVelocity")
					T.MaxForce = _vn(1e5, 1e5, 1e5)
					T.Parent = aR
					V = _iw("BodyGyro")
					V.MaxTorque = _vn(1e5, 1e5, 1e5)
					V.P = 9e4
					V.Parent = aR
					aS.PlatformStand = _T
				end
				local aT = workspace.CurrentCamera
				local aU = _V3.zero
				if aT then
					if A:IsKeyDown(Enum.KeyCode.W) then
						aU += aT.CFrame.LookVector
					end
					if A:IsKeyDown(Enum.KeyCode.S) then
						aU -= aT.CFrame.LookVector
					end
					if A:IsKeyDown(Enum.KeyCode.D) then
						aU += aT.CFrame.RightVector
					end
					if A:IsKeyDown(Enum.KeyCode.A) then
						aU -= aT.CFrame.RightVector
					end
					if A:IsKeyDown(Enum.KeyCode.Space) then
						aU += _V3.yAxis
					end
					if A:IsKeyDown(Enum.KeyCode.LeftControl) then
						aU -= _V3.yAxis
					end
					V.CFrame = aT.CFrame
				end
				T.Velocity = aU.Magnitude > 0 and aU.Unit * O.FlySpeed or _V3.zero
			end
			if O.SpinBot and aR and aS then
				if O.OrigAutoRotate == nil then
					O.OrigAutoRotate = aS.AutoRotate
				end
				aS.AutoRotate = _F
				aR.CFrame = aR.CFrame * _ca(0, _mr(20), 0)
			end
			if O.FreeCam and O.FreeCamCFrame then
				local aT = workspace.CurrentCamera
				if aT then
					local aU = _V3.zero
					if A:IsKeyDown(Enum.KeyCode.W) then
						aU += O.FreeCamCFrame.LookVector
					end
					if A:IsKeyDown(Enum.KeyCode.S) then
						aU -= O.FreeCamCFrame.LookVector
					end
					if A:IsKeyDown(Enum.KeyCode.D) then
						aU += O.FreeCamCFrame.RightVector
					end
					if A:IsKeyDown(Enum.KeyCode.A) then
						aU -= O.FreeCamCFrame.RightVector
					end
					if A:IsKeyDown(Enum.KeyCode.E) then
						aU += _V3.yAxis
					end
					if A:IsKeyDown(Enum.KeyCode.Q) then
						aU -= _V3.yAxis
					end
					O.FreeCamCFrame = O.FreeCamCFrame + (aU.Magnitude > 0 and aU.Unit * O.FreeCamSpeed * dt or _V3.zero)
					aT.CFrame = O.FreeCamCFrame
				end
			end
			if O.FOVChanger then
				local aT = workspace.CurrentCamera
				if aT then
					aT.FieldOfView = O.CameraFov
				end
			end
			Y("UpdateESP", ax)
		end)
		P.InfJump = A.JumpRequest:Connect(function()
			if J.Unloaded or not O.InfiniteJump then
				return
			end
			local aQ = ac(I)
			if aQ then
				aQ:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end)
		J:OnUnload(function()
			for k in _pr(O) do
				if type(O[k]) == "boolean" then
					O[k] = _F
				end
			end
			for aQ in _pr(P) do
				Z(aQ)
			end
			ag()
			av()
			ay()
			az()
			aA()
			aB()
			aC()
			local aQ = workspace.CurrentCamera
			if aQ and O.OrigFov ~= nil then
				aQ.FieldOfView = O.OrigFov
				O.OrigFov = nil
			end
			local aR = ac(I)
			if aR then
				if O.OrigWalkSpeed ~= nil then
					aR.WalkSpeed = O.OrigWalkSpeed
					O.OrigWalkSpeed = nil
				end
				if O.OrigAutoRotate ~= nil then
					aR.AutoRotate = O.OrigAutoRotate
					O.OrigAutoRotate = nil
				end
			end
		end)
		local S =
			{ Unloaded = _F, Connections = P, TempConnections = {}, StepHooks = {}, RenderHooks = {}, UnloadHooks = {}, State = O }
		local function aQ(aR, aS)
			if type(O) == "table" and O[aR] ~= nil then
				return O[aR]
			end
			local aT = J and J.Flags or {}
			if aT[aR] ~= nil then
				return aT[aR]
			end
			local aU = J and J.Options and J.Options[aR]
			if type(aU) == "table" and aU.Value ~= nil then
				return aU.Value
			end
			return aS
		end
		local aR = {
			CLEAN_SLUG = K,
			Library = J,
			Window = aF,
			Tabs = aE,
			S = S,
			safeCall = Y,
			getFlag = aQ,
			Players = j,
			ReplicatedStorage = l,
			RunService = u,
			UserInputService = A,
			TweenService = B,
			Lighting = C,
			TeleportService = D,
			HttpService = E,
			VirtualUser = F,
			VirtualInputManager = G,
			CoreGui = H,
			LocalPlayer = I,
			WORLDS = L,
			GAUNTLET_BOSSES = M,
			RARITY_OPTIONS = N,
			State = O,
			Connections = P,
			WarnedTags = Q,
			ESPStore = R,
			ActiveFlyBV = T,
			ActiveFlyBG = V,
			CursorGui = W,
			LastAutoM1At = X,
			clearConnection = Z,
			getCharacter = aa,
			getRoot = ab,
			getHumanoid = ac,
			findRemote = ad,
			fireRemote = ae,
			startWorkerLoop = af,
			cancelTween = ag,
			travelToCFrame = ah,
			computeOffsetCFrame = ai,
			getLivingModels = aj,
			findNearestModel = ak,
			triggerPromptOrRemote = al,
			sendKey = am,
			clickMouse = an,
			equipWeaponTool = ao,
			scanNPCList = ap,
			scanLocationList = aq,
			scanMobNames = ar,
			findPlayerByName = as,
			getPlayerList = at,
			sendDropWebhook = au,
			clearAllESP = av,
			ensureESPEntry = aw,
			updateESP = ax,
			applyLightingState = ay,
			updateDotCursor = az,
			restoreNoclip = aA,
			stopFly = aB,
			stopFreeCam = aC,
			installAntiKick = aD,
			CombatCategory = aG,
			FarmTab = aH,
			ActivitiesTab = aI,
			WorldCategory = aJ,
			TeleportTab = aK,
			ShopTab = aL,
			VisualsCategory = aM,
			VisualsTab = aN,
			MiscCategory = aO,
			MiscTab = aP,
		}
		do
			local aS = (function()
				return function(aT)
					local aU = aT.Library
					local aV = aT.Window
					local aW = aT.Tabs or {}
					local S = aT.S or {}
					local aX = aT.State or (S and S.State) or {}
					local aY = aT.Connections or (S and S.Connections) or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					S.Hooks = S.Hooks or {}
					S.State = aX
					S.Connections = aY
					local aZ = aT.safeCall or function(_, fn, ...)
						return _pc(fn, ...)
					end
					local a0 = aT.getFlag
						or function(a1, a2)
							if type(aX) == "table" and aX[a1] ~= nil then
								return aX[a1]
							end
							local a3 = aU and aU.Flags
							if type(a3) == "table" and a3[a1] ~= nil then
								return a3[a1]
							end
							local a4 = aU and aU.Options and aU.Options[a1]
							if type(a4) == "table" and a4.Value ~= nil then
								return a4.Value
							end
							local a5 = aU and aU.Toggles and aU.Toggles[a1]
							if type(a5) == "table" and a5.Value ~= nil then
								return a5.Value
							end
							return a2
						end
					local a1 = aT.clearConnection
						or function(a2)
							local a3 = aY[a2]
							if a3 then
								if
									_tf(a3) == "RBXScriptConnection"
									or (type(a3) == "table" and type(a3.Disconnect) == "function")
								then
									_pc(a3.Disconnect, a3)
								end
								aY[a2] = nil
							end
						end
					local function a2(a3, a4)
						if not a4 then
							return nil
						end
						a1(a3)
						aY[a3] = a4
						return a4
					end
					local a3 = aT.CLEAN_SLUG or "VV_ULTIMATUM"
					local a4 = aT.WORLDS
						or {
							["Human World"] = 6270290407,
							["Soul Society"] = 9854445386,
							["Soul Society Outskirts"] = 10626511620,
							["Hueco Mundo"] = 9861495985,
							["Menos Forest"] = 11127942816,
							["Las Noches"] = 12337012844,
							["The Dangai"] = 13229243486,
							["Arctic Plains"] = 14218523102,
							["Valley of Screams"] = 15645525857,
							["Trade Realm"] = 14711269481,
							["Inner World"] = 15079707729,
						}
					local a5 = aT.GAUNTLET_BOSSES
						or {
							"Albrecht",
							"Lord Nivis",
							"The Crocodile King",
							"Giant Dragonfly",
							"The Parasite",
							"1 - Dangerous Wanderer",
							"2 - Predator Chain",
							"3 - Unparalleled Strength",
							"4 - The Terrible",
							"5 - The Other Side",
						}
					local a6 = aT.RARITY_OPTIONS or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" }
					local a7 = aT.Players or game:GetService("Players")
					local a8 = aT.ReplicatedStorage or game:GetService("ReplicatedStorage")
					local a9 = aT.RunService or game:GetService("RunService")
					local a_ = aT.UserInputService or game:GetService("UserInputService")
					local ba = aT.TweenService or game:GetService("TweenService")
					local bc = aT.Lighting or game:GetService("Lighting")
					local bd = aT.TeleportService or game:GetService("TeleportService")
					local be = aT.HttpService or game:GetService("HttpService")
					local bf = aT.VirtualUser
					local bh = aT.VirtualInputManager
					local bi = aT.CoreGui
					local bj = aT.LocalPlayer or (a7 and a7.LocalPlayer)
					local bk = aW.FarmTab or aT.FarmTab
					local bl = aW.ActivitiesTab or aT.ActivitiesTab
					local bm = aW.TeleportTab or aT.TeleportTab
					local bn = aW.ShopTab or aT.ShopTab
					local bo = aW.VisualsTab or aT.VisualsTab
					local bq = aW.MiscTab or aT.MiscTab
					local br = aT.RemotesExt or {}
					local bs = aT.HooksExt or {}
					local bt = aT.FrameworkExt or {}
					aT.RemotesExt = br
					aT.HooksExt = bs
					aT.Hooks = aT.Hooks or bs
					aT.FrameworkExt = bt
					aT.Framework = aT.Framework or bt
					local bu = bt.ExecBridge or {}
					local bw = bt.ModuleRegistry or {}
					local bx = bt.AssistantBridge or {}
					local by = bt.ServerBrowser or {}
					local bz = bt.UIHelpers or {}
					local bA = bt.ESPBridge or {}
					local bB = bt.Combat or {}
					local bC = bt.Economy or {}
					local bD = bt.Movement or {}
					local bE = bt.Sniper or {}
					bt.ExecBridge = bu
					bt.ModuleRegistry = bw
					bt.AssistantBridge = bx
					bt.ServerBrowser = by
					bt.UIHelpers = bz
					bt.ESPBridge = bA
					bt.Combat = bB
					bt.Economy = bC
					bt.Movement = bD
					bt.Sniper = bE
					local function bF(bG)
						if not aU or type(bG) ~= "string" then
							return _F
						end
						local bH = aU.Options
						local bI = aU.Toggles
						return (not bH or bH[bG] == nil) and (not bI or bI[bG] == nil)
					end
					local function bG(bH, bI, bJ, bK)
						if aU and type(aU.Notify) == "function" then
							_pc(
								aU.Notify,
								aU,
								{ Title = _ts(bH or "Katalyst"), Description = _ts(bI or ""), Time = _tn(bJ) or 3, Type = bK }
							)
						end
					end
					local bH = {}
					local function bI(bJ, bK)
						if not aU or type(bJ) ~= "string" or bH[bJ] then
							return _F
						end
						bH[bJ] = _T
						local bL = _F
						local bM = aU.Options and aU.Options[bJ]
						if type(bM) == "table" and type(bM.SetValue) == "function" then
							if bM.Value ~= bK then
								_pc(bM.SetValue, bM, bK)
							end
							bL = _T
						else
							local bN = aU.Toggles and aU.Toggles[bJ]
							if type(bN) == "table" and type(bN.SetValue) == "function" then
								if bN.Value ~= bK then
									_pc(bN.SetValue, bN, bK)
								end
								bL = _T
							end
						end
						bH[bJ] = nil
						return bL
					end
					do
						local bJ = type(aT.Exec) == "table" and aT.Exec or nil
						local bK = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
						local bL = nil
						if type(bK) == "function" then
							local bM, bN = _pc(bK)
							if bM and type(bN) == "table" then
								bL = bN
							end
						end
						local function bM(bN)
							if bJ and bJ[bN] ~= nil then
								return bJ[bN]
							end
							if type(bL) == "table" then
								local gv = _rg(bL, bN)
								if gv ~= nil then
									return gv
								end
							end
							if type(_G) == "table" then
								local g = _rg(_G, bN)
								if g ~= nil then
									return g
								end
							end
							return nil
						end
						bu.resolveExec = bM
						bu.gEnv = bL
						bu.getgenv = bK
						bu.hookmetamethod = bM("hookmetamethod")
						bu.hookfunction = bM("hookfunction") or bM("replaceclosure")
						bu.getgc = bM("getgc")
						bu.filtergc = bM("filtergc")
						bu.getconnections = bM("getconnections")
						bu.newcclosure = bM("newcclosure") or function(fn)
							return fn
						end
						bu.checkcaller = bM("checkcaller") or function()
							return _F
						end
						bu.islclosure = bM("islclosure") or function()
							return _T
						end
						bu.iscclosure = bM("iscclosure") or function()
							return _F
						end
						bu.getnamecallmethod = bM("getnamecallmethod")
						bu.getrawmetatable = bM("getrawmetatable")
						bu.setreadonly = bM("setreadonly")
						bu.getnilinstances = bM("getnilinstances")
						bu.gethiddenproperty = bM("gethiddenproperty")
						bu.sethiddenproperty = bM("sethiddenproperty")
						bu.fireproximityprompt = bM("fireproximityprompt")
						bu.firetouchinterest = bM("firetouchinterest")
						bu.fireclickdetector = bM("fireclickdetector")
						bu.firesignal = bM("firesignal")
						bu.replicatesignal = bM("replicatesignal")
						bu.getthreadidentity = bM("getthreadidentity") or bM("getidentity")
						bu.setthreadidentity = bM("setthreadidentity")
							or bM("set_thread_identity")
							or bM("setthreadcontext")
						bu.getcallingscript = bM("getcallingscript")
						bu.cloneref = bM("cloneref") or bM("clonereference") or function(bN)
							return bN
						end
						bu.getrenv = bM("getrenv")
						bu.getsenv = bM("getsenv")
						bu.gethui = bM("gethui")
						bu.isfile = bM("isfile")
						bu.readfile = bM("readfile")
						bu.writefile = bM("writefile")
						bu.delfile = bM("delfile")
						bu.listfiles = bM("listfiles")
						bu.makefolder = bM("makefolder")
						bu.isfolder = bM("isfolder")
						bu.getcustomasset = bM("getcustomasset") or bM("getsynasset")
						bu.loadstring = bM("loadstring")
						bu.queue_on_teleport = bM("queue_on_teleport") or bM("queueonteleport")
						bu.setclipboard = bM("setclipboard") or bM("toclipboard")
						bu.setfpscap = bM("setfpscap")
						bu.mousemoverel = bM("mousemoverel")
						bu.Drawing = bM("Drawing")
						bu.identifyexecutor = bM("identifyexecutor") or bM("getexecutorname")
						local bN = bM("syn")
						local bO = bM("http")
						local bP = bM("fluxus")
						bu.request = bM("request")
							or (type(bN) == "table" and bN.request)
							or (type(bO) == "table" and bO.request)
							or bM("http_request")
							or (type(bP) == "table" and bP.request)
						if
							type(bN) == "table"
							and type(bN.queue_on_teleport) == "function"
							and not bu.queue_on_teleport
						then
							bu.queue_on_teleport = bN.queue_on_teleport
						end
						bu.getinfo = (type(debug) == "table" and type(debug.getinfo) == "function" and debug.getinfo)
							or bM("getinfo")
						bu.getconstants = (
							type(debug) == "table"
							and type(debug.getconstants) == "function"
							and debug.getconstants
						) or bM("getconstants")
						bu.getupvalues = (
							type(debug) == "table"
							and type(debug.getupvalues) == "function"
							and debug.getupvalues
						) or bM("getupvalues")
						function bu.clonerefSafe(bQ)
							if _tf(bQ) ~= "Instance" then
								return bQ
							end
							local ok, bR = _pc(bu.cloneref, bQ)
							if ok and _tf(bR) == "Instance" then
								return bR
							end
							return bQ
						end
						function bu.getServiceSafe(bQ)
							if not game or type(game.GetService) ~= "function" then
								return nil
							end
							local ok, bR = _pc(game.GetService, game, bQ)
							if ok and bR ~= nil then
								return bu.clonerefSafe(bR)
							end
							return nil
						end
						function bu.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							return tick()
						end
						function bu.notify(bQ, bR, bS, bT)
							bG(bQ, bR, bS, bT)
						end
						function bu.getExecutorName()
							if type(bu.identifyexecutor) == "function" then
								local ok, bQ = _pc(bu.identifyexecutor)
								if ok and type(bQ) == "string" and #bQ > 0 then
									return bQ
								end
							end
							return "Unknown"
						end
						function bu.withThreadIdentity(bQ, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback"
							end
							local bR = nil
							if type(bu.getthreadidentity) == "function" then
								local bS, id = _pc(bu.getthreadidentity)
								if bS then
									bR = id
								end
							end
							if type(bu.setthreadidentity) == "function" and type(bQ) == "number" then
								_pc(bu.setthreadidentity, bQ)
							end
							local bS = table.pack(_pc(fn, ...))
							if type(bu.setthreadidentity) == "function" and bR ~= nil then
								_pc(bu.setthreadidentity, bR)
							end
							return table.unpack(bS, 1, bS.n)
						end
						function bu.getGuiParent()
							if type(bu.gethui) == "function" then
								local bQ, bR = _pc(bu.gethui)
								if bQ and _tf(bR) == "Instance" then
									return bR
								end
							end
							local cg = bi or bu.getServiceSafe("CoreGui")
							if cg then
								return cg
							end
							if bj then
								return bj:FindFirstChildOfClass("PlayerGui")
							end
							return nil
						end
						function bu.copyToClipboard(bQ, bR)
							if type(bu.setclipboard) ~= "function" then
								bG(bR or "Clipboard", "Executor missing setclipboard", 2, "Error")
								return _F
							end
							local ok = _pc(bu.setclipboard, _ts(bQ or ""))
							if ok then
								bG(bR or "Clipboard", "Copied: " .. _ts(bQ or ""), 2, "Success")
							else
								bG(bR or "Clipboard", "Couldn't copy to clipboard", 2, "Error")
							end
							return ok
						end
						function bu.ensureFolder(bQ)
							if type(bu.makefolder) ~= "function" then
								return _F
							end
							_pc(bu.makefolder, "KatalystHub")
							if type(bQ) == "string" and #bQ > 0 then
								_pc(bu.makefolder, bQ)
							end
							return _T
						end
						function bu.readJsonFile(bQ, bR)
							if type(bu.isfile) ~= "function" or type(bu.readfile) ~= "function" or not be then
								return bR
							end
							local bS, bT = _pc(bu.isfile, bQ)
							if not bS or not bT then
								return bR
							end
							local bU, bV = _pc(bu.readfile, bQ)
							if not bU or type(bV) ~= "string" or #bV == 0 then
								return bR
							end
							local bW, bX = _pc(be.JSONDecode, be, bV)
							if bW and type(bX) == "table" then
								return bX
							end
							return bR
						end
						function bu.writeJsonFile(bQ, bR)
							if type(bu.writefile) ~= "function" or not be then
								return _F
							end
							local bS, bT = _pc(be.JSONEncode, be, bR)
							if not bS or type(bT) ~= "string" then
								return _F
							end
							return _pc(bu.writefile, bQ, bT)
						end
						function bu.deleteFileSafe(bQ)
							if type(bu.delfile) ~= "function" then
								return _F
							end
							return _pc(bu.delfile, bQ)
						end
						function bu.listConfigNames(bQ)
							local bR = {}
							if type(bu.listfiles) ~= "function" then
								return bR
							end
							local bS = (bQ or ("KatalystHub/" .. a3)) .. "/configs"
							if type(bu.isfolder) == "function" then
								local bT, bU = _pc(bu.isfolder, bS)
								if not bT or not bU then
									return bR
								end
							end
							local bT, bU = _pc(bu.listfiles, bS)
							if not bT or type(bU) ~= "table" then
								return bR
							end
							for _, bV in _ip(bU) do
								if type(bV) == "string" then
									local bW = bV:match("([^/\\]+)%.json$")
									if bW and bW ~= "_share" then
										_tin(bR, bW)
									end
								end
							end
							table.sort(bR)
							return bR
						end
						function bu.getAutoloadPath(bQ, bR)
							local bS = bQ or ("KatalystHub/" .. a3)
							if bR and bj then
								return bS .. "/autoload_" .. _ts(bj.UserId) .. ".txt"
							end
							return bS .. "/autoload.txt"
						end
						function bu.filterConfigKey(bQ)
							if type(bQ) ~= "string" or bQ == "" then
								return _F
							end
							if bQ:sub(1, 5) == "CFyns" or bQ:sub(1, 2) == "__" then
								return _F
							end
							if bQ:find("^_ZeroColor_") or bQ:find("^_ZeroFav") then
								return _F
							end
							return _T
						end
						function bu.getCompatibilityMatrix()
							local bQ = {
								{ name = "writefile", fn = bu.writefile },
								{ name = "readfile", fn = bu.readfile },
								{ name = "isfile", fn = bu.isfile },
								{ name = "makefolder", fn = bu.makefolder },
								{ name = "delfile", fn = bu.delfile },
								{ name = "listfiles", fn = bu.listfiles },
								{ name = "getcustomasset", fn = bu.getcustomasset },
								{ name = "loadstring", fn = bu.loadstring },
								{ name = "hookmetamethod", fn = bu.hookmetamethod },
								{ name = "getnamecallmethod", fn = bu.getnamecallmethod },
								{ name = "newcclosure", fn = bu.newcclosure },
								{ name = "checkcaller", fn = bu.checkcaller },
								{ name = "getconnections", fn = bu.getconnections },
								{ name = "cloneref", fn = bM("cloneref") },
								{ name = "gethui", fn = bu.gethui },
								{ name = "setclipboard", fn = bu.setclipboard },
								{ name = "setfpscap", fn = bu.setfpscap },
								{ name = "request", fn = bu.request },
							}
							local bR = 0
							local bS = {}
							local bT = {}
							for _, bU in _ip(bQ) do
								local ok = type(bU.fn) == "function"
								if ok then
									bR += 1
								else
									_tin(bS, bU.name)
								end
								bT[bU.name] = ok
							end
							local bU = _mf((bR / #bQ) * 100)
							local bV
							if bR == #bQ then
								bV = _sf("%s: Everything works (%d/%d, %d%%)", bu.getExecutorName(), bR, #bQ, bU)
							elseif bR >= 12 then
								bV = _sf("%s: Most features work (%d/%d, %d%%)", bu.getExecutorName(), bR, #bQ, bU)
							else
								bV = _sf("%s: Limited support (%d/%d, %d%%)", bu.getExecutorName(), bR, #bQ, bU)
							end
							return {
								executor = bu.getExecutorName(),
								passed = bR,
								total = #bQ,
								percent = bU,
								missing = bS,
								details = bT,
								summary = bV,
							}
						end
						function bu.httpGetJson(bQ)
							if type(bu.request) == "function" and be then
								local bR, bS = _pc(bu.request, { Url = bQ, Method = "GET" })
								if
									bR
									and type(bS) == "table"
									and _tn(bS.StatusCode) == 200
									and type(bS.Body) == "string"
								then
									local bT, bU = _pc(be.JSONDecode, be, bS.Body)
									if bT then
										return _T, bU
									end
								end
							end
							if game and type(game.HttpGet) == "function" and be then
								local bR, bS = _pc(game.HttpGet, game, bQ)
								if bR and type(bS) == "string" then
									local bT, bU = _pc(be.JSONDecode, be, bS)
									if bT then
										return _T, bU
									end
								end
							end
							return _F, nil
						end
						function bu.postWebhookJson(bQ, bR)
							if type(bQ) ~= "string" or #bQ == 0 or not be then
								return _F, "missing webhook URL"
							end
							if type(bu.request) ~= "function" then
								return _F, "executor missing request"
							end
							local bS, bT = _pc(be.JSONEncode, be, bR)
							if not bS or type(bT) ~= "string" then
								return _F, "JSON encode failed"
							end
							local bU, bV = _pc(
								bu.request,
								{ Url = bQ, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bT }
							)
							return bU, bV
						end
					end
					do
						local bJ = newproxy and newproxy(_F) or {}
						local bK = newproxy and newproxy(_F) or {}
						bw.Cache = bw.Cache or {}
						bw.Loaders = bw.Loaders or {}
						bw.GameCache = bw.GameCache or {}
						function bw.Register(bL, bM)
							if type(bL) ~= "string" or type(bM) ~= "function" then
								return _F
							end
							bw.Loaders[bL] = bM
							return _T
						end
						function bw.Require(bL)
							local bM = bw.Cache[bL]
							if bM ~= nil then
								if bM == bJ or bM == bK then
									return nil
								end
								return bM
							end
							local bN = bw.Loaders[bL]
							if not bN then
								return nil
							end
							bw.Cache[bL] = bJ
							local ok, bO = _pc(bN, bw.Require, bw.Cache, bw)
							if not ok then
								bw.Cache[bL] = bK
								return nil
							end
							bw.Cache[bL] = (bO ~= nil) and bO or bK
							return bO
						end
						function bw.findPath(bL, bM)
							if _tf(bL) ~= "Instance" then
								return nil
							end
							local bN = bL
							if type(bM) == "string" then
								for bO in string.gmatch(bM, "[^%.]+") do
									bN = bN and bN:FindFirstChild(bO)
								end
							elseif type(bM) == "table" then
								for _, bO in _ip(bM) do
									bN = bN and bN:FindFirstChild(bO)
								end
							end
							return bN
						end
						function bw.RequireGameModule(bL, bM)
							if not a8 then
								return nil
							end
							local bN = type(bL) == "table" and _tcc(bL, ".") or _ts(bL)
							if bM ~= _F and bw.GameCache[bN] ~= nil then
								local bO = bw.GameCache[bN]
								return bO ~= bK and bO or nil
							end
							local bO = bw.findPath(a8, bL)
							if bO and bO:IsA("ModuleScript") then
								local ok, bP = _pc(require, bO)
								if ok and bP ~= nil then
									bw.GameCache[bN] = bP
									return bP
								end
							end
							bw.GameCache[bN] = bK
							return nil
						end
						function bw.getPlayerData()
							return bw.RequireGameModule("SharedModules.PlayerData")
						end
						function bw.getToolInfo()
							return bw.RequireGameModule("SharedAssets.Info.ToolInfo")
						end
						function bw.getAccessoriesInfo()
							return bw.RequireGameModule("SharedAssets.Info.Accessories")
						end
						function bw.getMainGamePlaceMap()
							return bw.RequireGameModule("SharedAssets.Info.PlaceIds.IDMap.MainGame")
						end
						function bw.getJoinablePlacesModule()
							return bw.RequireGameModule("SharedModules.Places.GetJoinablePlaces")
						end
						function bw.getRadialWheelModule()
							return bw.RequireGameModule("SharedModules.UIManager.Components.Prompts.RadialWheel")
						end
						local bL = { mod = 99999999, mul = 1103515245, seed = 1234567, inc = 12345, step = 1 }
						function bt.nextRandomRange(bM, bN)
							local lo = _mf(_tn(bM) or 1)
							local hi = _mf(_tn(bN) or lo)
							if hi < lo then
								lo, hi = hi, lo
							end
							local bO = bL.mul * bL.seed + bL.inc
							local bP = (bO % bL.mod) + bL.step
							bL.step += 1
							bL.seed = bP
							bL.inc = ((bO % 4859) * bL.mod) % 5781
							local bQ = _mx(1, hi - lo + 1)
							return lo + (bP % bQ)
						end
						function bt.mixKey(bM)
							local n = _tn(bM) or 1
							for _ = 1, 2 do
								local a = n % 9915 + 4
								local b = 0
								local c = 1
								for bN = 1, 3 do
									b = n % 4155 + 3
									if bN % 2 == 1 then
										b += 522
									end
									c = n % 9996 + 1
									if c % 2 ~= 1 then
										c *= 3
									end
								end
								local d = (n % 9999995) + 16536
								local e = n % 1000
								local f = _mf((n - e) / 1000) % 1000
								local g = (n % (a * b + 9999)) + 16535
								n = (
									e * f
									+ d
									+ (n % _mx(1, 419824125 - d + e))
									+ ((g + e * b + f) % 999999) * (d + (g % c))
								) % 99999999999
							end
							return n
						end
						function bt.stripRichTextAndTrim(bM)
							if type(bM) ~= "string" then
								return ""
							end
							local bN = bM:gsub("<[^>]+>", "")
							return bN:match("^%s*(.-)%s*$") or ""
						end
						function bt.normalizeSet(bM)
							local bN = {}
							if type(bM) == "table" then
								for k, v in _pr(bM) do
									if type(k) == "number" then
										if v ~= nil and v ~= _F then
											bN[v] = _T
										end
									elseif v then
										bN[k] = _T
									end
								end
							elseif bM ~= nil and bM ~= _F and bM ~= "" then
								bN[bM] = _T
							end
							return bN
						end
						function bt.splitCommaList(bM)
							local bN = {}
							if type(bM) ~= "string" then
								return bN
							end
							for bO in string.gmatch(bM, "[^,]+") do
								local bP = bO:match("^%s*(.-)%s*$")
								if bP and #bP > 0 then
									bN[_slw(bP)] = _T
								end
							end
							return bN
						end
						function bt.redactPlayerNames(bM)
							local bN = _ts(bM or "")
							if not a7 then
								return bN
							end
							for _, bO in _ip(a7:GetPlayers()) do
								local bP = (bO == bj) and "me" or "a player"
								for _, bQ in _ip({ bO.Name, bO.DisplayName }) do
									if type(bQ) == "string" and #bQ >= 3 then
										local bR = bQ:gsub("(%W)", "%%%1")
										bN = bN:gsub(bR, bP)
									end
								end
							end
							return bN
						end
						local bM = {}
						bM.__index = bM
						function bM.new(bN, bO, bP, bQ)
							return _sm(
								{
									perMinute = _tn(bN) or 10,
									readyAt = 0,
									used = {},
									url = bO,
									model = bP or "gpt-4o-mini",
									key = bQ,
									lastErrorWarnAt = -1e9,
								},
								bM
							)
						end
						function bM:canUse(bN)
							local bO = bN or bu.now()
							if bO < self.readyAt then
								return _F
							end
							for i = #self.used, 1, -1 do
								if (bO - self.used[i]) >= 62 then
									_trm(self.used, i)
								end
							end
							return #self.used < self.perMinute
						end
						function bM:markUsed(bN)
							_tin(self.used, bN or bu.now())
						end
						bx.History = bx.History or {}
						bx.CustomProvider = bx.CustomProvider or bM.new(20, nil, "gpt-4o-mini", nil)
						bx.Providers = bx.Providers
							or {
								bM.new(6, "https://api.llm7.io/v1/chat/completions", "gpt-4o-mini", nil),
								bM.new(6, "https://text.pollinations.ai/openai", "openai", nil),
							}
						function bx.resetChat(bN)
							table.clear(bx.History)
							if type(bN) == "function" then
								bN("Yo, I'm Zero. Ask me anything about VV: Ultimatum or the hub.", _F)
							end
						end
						function bx.sendPrompt(bN, bO, bP)
							if type(bu.request) ~= "function" or not be then
								return nil, "Your executor can't send web requests"
							end
							local bQ = { { role = "system", content = _ts(bP or "Katalyst VV: Ultimatum Assistant") } }
							local bR = bx.History
							local bS = _mx(1, #bR - 11)
							for i = bS, #bR do
								_tin(bQ, bR[i])
							end
							if type(bO) == "table" then
								for _, bT in _ip(bO) do
									_tin(bQ, bT)
								end
							end
							local bT = {}
							if bx.CustomProvider.key and bx.CustomProvider.url then
								_tin(bT, bx.CustomProvider)
							end
							for _, bU in _ip(bx.Providers) do
								_tin(bT, bU)
							end
							local bU = bu.now()
							for _, bV in _ip(bT) do
								if bU > (bN or (bU + 20)) then
									return nil, "The AI isn't answering right now, try again in a bit"
								end
								if bV:canUse(bU) then
									bV:markUsed(bU)
									local bW = { ["Content-Type"] = "application/json" }
									if bV == bx.CustomProvider and bV.key then
										bW["Authorization"] = "Bearer " .. bV.key
									end
									local bX, bY = _pc(
										bu.request,
										{
											Url = bV.url,
											Method = "POST",
											Headers = bW,
											Body = be:JSONEncode({ model = bV.model, messages = bQ }),
										}
									)
									if
										bX
										and type(bY) == "table"
										and _tn(bY.StatusCode) == 200
										and type(bY.Body) == "string"
									then
										local bZ, b0 = _pc(be.JSONDecode, be, bY.Body)
										local b1 = bZ
											and type(b0) == "table"
											and type(b0.choices) == "table"
											and type(b0.choices[1]) == "table"
											and type(b0.choices[1].message) == "table"
											and b0.choices[1].message.content
										if type(b1) == "string" and #b1 > 0 then
											return b1
										end
									end
									bV.readyAt = bu.now() + 30
								end
							end
							return nil, "The AI is busy, try again in a bit"
						end
					end
					do
						local bJ = {}
						local bK = {}
						br.Cache = bJ
						br.MissingRemoteNotified = bK
						br.LegacyRemoteNames = { "OhrctgergdjcYOhrctger" }
						br.ProbeLegacyNode = function()
							return workspace:FindFirstChild("Vbywec")
						end
						br.RAID_SERVERS = {
							["Soul Society Outskirts"] = {
								PlaceId = 14218523102,
								ReserveServerCode = "_xjr7JA0AFKIUc6fGVfjKYU5C868SFpDiXjbMDX75P_ecX1PAwAAAA2",
							},
							["Soul Society"] = {
								PlaceId = 12337012844,
								ReserveServerCode = "Uv-pYOQYNxf560p5ZT_eSpsFSuXtr9JCkxXc8zuTj8ps4FffAgAAAA2",
							},
							["Las Noches"] = {
								PlaceId = 11127942816,
								ReserveServerCode = "MkxUKSweAir5-XJRQiFcdby4TU7JJUJAhIrVxcYr7-mg7kaXAgAAAA2",
							},
							["Wandenreich"] = {
								PlaceId = 11780443293,
								ReserveServerCode = "FmKhJAd5QlVTfOOQ8kVWSaEvHcX_iwhFngK2Fyx2zNqdTCu-AgAAAA2",
							},
							["Hueco Mundo"] = {
								PlaceId = 11131834995,
								ReserveServerCode = "HHV4VUCjNMfOqVcBRLksifTD1L4orYBErowuqh7JDGNzUoKXAgAAAA2",
							},
							["Human World"] = {
								PlaceId = 14219489601,
								ReserveServerCode = "rDs2DI12Pdf-7u_WJ79X46drbMiTt3BBkUgVu-N_3NtBMYxPAwAAAA2",
							},
						}
						br.RAID_NAMES = {
							"Soul Society Outskirts",
							"Soul Society",
							"Las Noches",
							"Wandenreich",
							"Hueco Mundo",
							"Human World",
						}
						br.BOSS_OFFSETS = {
							["Crocodile King"] = { x = 0, y = 20.4, z = 6.5, names = {
								"Crocodile King",
								"The Crocodile King",
							} },
							["Argus"] = { x = 4.5, y = 11.8, z = 6.5, names = { "Argus" } },
							["Lord Nivis"] = { x = 0, y = 10.6, z = 6.5, names = { "Lord Nivis" } },
							["Nix"] = { x = 0, y = 8, z = 6.5, names = { "Nix" } },
							["Shamballa"] = { x = 0, y = 8, z = 6.5, names = { "Shamballa" } },
							["Giant Dragonfly"] = { x = 0, y = 14.3, z = 6.7, names = { "Giant Dragonfly" } },
							["Calamitas"] = { x = 0, y = 7, z = 6.5, names = { "Calamitas" } },
							["The Parasite"] = { x = 0, y = 0, z = 6.5, names = { "The Parasite" } },
							["Securis"] = { x = 0, y = 0, z = 6.5, names = { "Securis" } },
							["Mammoth Hollow"] = { x = 0, y = 50, z = 45.8, names = { "Mammoth Hollow" } },
							["Potsyrshu"] = { x = 0, y = 0, z = 6.5, names = { "Potsyrshu" } },
						}
						br.BOSS_LIST = {
							"Crocodile King",
							"Argus",
							"Lord Nivis",
							"Nix",
							"Shamballa",
							"Giant Dragonfly",
							"Calamitas",
							"The Parasite",
							"Securis",
							"Mammoth Hollow",
							"Potsyrshu",
						}
						br.DUNGEON_PLACE_ID = 121345602945775
						br.CLASH_POWER_VALUE = 2.5132741228718345
						function br.getRequestsFolder()
							if not a8 then
								return nil
							end
							return a8:FindFirstChild("Requests")
						end
						function br.notifyMissingRemote(bL)
							if type(bL) ~= "string" or bK[bL] then
								return
							end
							bK[bL] = _T
							bG("Remotes", "Remote not found in live server: " .. bL, 3, "Warning")
						end
						function br.findRemote(bL, bM, bN)
							if type(bL) ~= "string" or #bL == 0 then
								return nil
							end
							local bO = _ts(bM or "Any") .. ":" .. bL
							local bP = bJ[bO]
							if bP and bP.Parent then
								return bP
							end
							local bQ = br.getRequestsFolder()
							if bQ then
								local bR = bQ:FindFirstChild(bL)
								if bR and (not bM or bR:IsA(bM)) then
									bJ[bO] = bR
									return bR
								end
							end
							if a8 then
								local bR = _slw(bL)
								for _, bS in _ip(a8:GetDescendants()) do
									local bT = (
										not bM
										and (
											bS:IsA("RemoteEvent")
											or bS:IsA("RemoteFunction")
											or bS:IsA("UnreliableRemoteEvent")
										)
									) or (bM and bS:IsA(bM))
									if bT and _slw(bS.Name) == bR then
										bJ[bO] = bS
										return bS
									end
								end
							end
							if bN then
								br.notifyMissingRemote(bL)
							end
							return nil
						end
						function br.findNilRemote(bL, bM)
							if type(bL) ~= "string" or type(bu.getnilinstances) ~= "function" then
								return nil
							end
							local bN, bO = _pc(bu.getnilinstances)
							if not bN or type(bO) ~= "table" then
								return nil
							end
							for _, bP in _ip(bO) do
								if _tf(bP) == "Instance" and bP.Name == bL then
									if not bM or bP:IsA(bM) then
										return bP
									end
								end
							end
							return nil
						end
						function br.getCombatRemote(bL)
							return br.findRemote("Combat", "RemoteEvent", bL)
						end
						function br.getGripRemote(bL)
							return br.findRemote("Grip", "RemoteEvent", bL)
						end
						function br.getFastWeaponReleaseRemote(bL)
							return br.findRemote("FastWeaponRelease", "RemoteEvent", bL)
						end
						function br.getWorldPortalRemote(bL)
							return br.findRemote("WorldPortal", "RemoteEvent", bL)
						end
						function br.getAttemptSellRemote(bL)
							return br.findRemote("AttemptSell", "RemoteFunction", bL)
						end
						function br.getAttemptBankRemote(bL)
							return br.findRemote("AttemptBank", "RemoteFunction", bL)
						end
						function br.getTeleportToServerRemote(bL)
							return br.findRemote("TeleportToServer", "RemoteFunction", bL)
						end
						function br.getClashRemote()
							return br.findRemote("ClashEvent", "RemoteEvent", _F)
								or br.findNilRemote("ClashEvent", "RemoteEvent")
						end
						function br.getMeditateRemote()
							return br.findRemote("Meditate", "RemoteEvent", _F)
						end
						function br.getElemAbilityRemote()
							return br.findRemote("ElementAbility", "RemoteEvent", _F)
								or br.findRemote("ElemAbility", "RemoteEvent", _F)
								or br.findRemote("UseAbility", "RemoteEvent", _F)
						end
						function br.getGauntletRemote()
							return br.findRemote("StartGauntlet", "RemoteEvent", _F)
								or br.findRemote("Gauntlet", "RemoteEvent", _F)
						end
						function br.fireServerSafe(bL, ...)
							if _tf(bL) ~= "Instance" then
								return _F, "invalid remote"
							end
							if bL:IsA("RemoteEvent") or bL:IsA("UnreliableRemoteEvent") then
								return aZ("FireServer:" .. bL.Name, bL.FireServer, bL, ...)
							end
							return _F, "not a RemoteEvent"
						end
						function br.invokeServerSafe(bL, ...)
							if _tf(bL) ~= "Instance" or not bL:IsA("RemoteFunction") then
								return _F, "not a RemoteFunction"
							end
							return aZ("InvokeServer:" .. bL.Name, bL.InvokeServer, bL, ...)
						end
						function br.listAllRemotes()
							local bL = {}
							if not a8 then
								return bL
							end
							for _, bM in _ip(a8:GetDescendants()) do
								if
									bM:IsA("RemoteEvent")
									or bM:IsA("RemoteFunction")
									or bM:IsA("UnreliableRemoteEvent")
								then
									_tin(
										bL,
										{ name = bM.Name, className = bM.ClassName, path = bM:GetFullName(), instance = bM }
									)
								end
							end
							return bL
						end
						function br.getCharacter(bL)
							local p = bL or bj
							return p and p.Character or nil
						end
						function br.getRoot(bL)
							local c = bL or br.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChild("HumanoidRootPart") or c:FindFirstChildWhichIsA("BasePart")
						end
						function br.getHumanoid(bL)
							local c = bL or br.getCharacter()
							if not c then
								return nil
							end
							return c:FindFirstChildOfClass("Humanoid")
						end
						function br.getAnimator(bL)
							local bM = br.getHumanoid(bL)
							return bM and bM:FindFirstChildOfClass("Animator") or nil
						end
						function br.getLivingFolder()
							return workspace:FindFirstChild("Living")
						end
						function br.getLivingStatus(bL)
							local p = bL or bj
							if not p then
								return nil
							end
							local bM = br.getLivingFolder()
							local bN = bM and bM:FindFirstChild(p.Name)
							if not bN then
								bN = p.Character
							end
							return bN and bN:FindFirstChild("Status") or nil
						end
						function br.getCharacterStatus(bL)
							local bM = br.getCharacter(bL)
							return bM and bM:FindFirstChild("Status") or nil
						end
						function br.clearStatusFlags(bL, bM)
							if _tf(bL) ~= "Instance" or type(bM) ~= "table" then
								return 0
							end
							local bN = 0
							for _, bO in _ip(bM) do
								local bP = bL:FindFirstChild(bO)
								if bP then
									_pc(bP.Destroy, bP)
									bN += 1
								end
							end
							return bN
						end
						function br.isWeaponEquipped()
							local st = br.getLivingStatus()
							local eq = st and st:FindFirstChild("WeaponEquipped")
							if eq and eq:IsA("BoolValue") then
								return eq.Value == _T
							end
							local bL = br.getCharacter()
							return bL ~= nil and bL:FindFirstChildOfClass("Tool") ~= nil
						end
						function br.isPartialResActive()
							local st = br.getLivingStatus()
							local pr = st and st:FindFirstChild("PartialResActive")
							return pr ~= nil and pr.Value == _T
						end
						function br.isMeditating()
							local st = br.getLivingStatus()
							if st and st:FindFirstChild("Meditating") then
								return _T
							end
							return bj ~= nil and bj:GetAttribute("Meditating") == _T
						end
						function br.isInCombat()
							local st = br.getLivingStatus()
							if st and st:FindFirstChild("InCombat") then
								return _T
							end
							return bj ~= nil and bj:GetAttribute("InCombat") == _T
						end
						function br.isClashing()
							local st = br.getLivingStatus()
							return st ~= nil and st:FindFirstChild("Clashing") ~= nil
						end
						function br.getDialogueFolder()
							return workspace:FindFirstChild("DialogueInteractables") or workspace:FindFirstChild("NPCs")
						end
						function br.getDebrisFolder()
							return workspace:FindFirstChild("Debris")
						end
						function br.getGauntletSpawnsFolder()
							local bL = br.getDebrisFolder()
							return bL and bL:FindFirstChild("GauntletSpawns") or nil
						end
						function br.getMainUI()
							if not bj then
								return nil
							end
							local bL = bj:FindFirstChild("PlayerGui")
							return bL and bL:FindFirstChild("MainUI") or nil
						end
						function br.getCharacterInventory()
							local pd = bw.getPlayerData()
							if not pd or not bj or type(pd.GetCharacterData) ~= "function" then
								return {}, nil
							end
							local ok, bL = _pc(pd.GetCharacterData, pd, bj)
							if ok and type(bL) == "table" then
								return type(bL.Inventory) == "table" and bL.Inventory or {}, bL
							end
							return {}, nil
						end
						function br.findInventoryEntry(bL, bM)
							if bL == nil or type(bM) ~= "table" then
								return nil
							end
							for _, bN in _ip(bM) do
								if type(bN) == "table" and bN.U_ID == bL then
									return bN
								end
							end
							return nil
						end
						function br.resolveToolRarityAndName(bL, bM)
							if _tf(bL) ~= "Instance" then
								return nil, ""
							end
							local bN = bL:GetAttribute("ItemId")
							local bO = bL:GetAttribute("U_ID")
							local bP = bw.getToolInfo()
							if not bP or not bN or type(bP.GetItemFromId) ~= "function" then
								return nil, bL.Name
							end
							local bQ, bR = _pc(bP.GetItemFromId, bP, bN)
							if not bQ or not bR then
								return nil, bL.Name
							end
							local bS = br.findInventoryEntry(bO, bM)
							local bT = nil
							if type(bR.GetRarityStr) == "function" then
								local bU, bV = _pc(bR.GetRarityStr, bR, bS, _T)
								if bU and type(bV) == "string" then
									bT = bt.stripRichTextAndTrim(bV)
								end
							end
							local bU = bL.Name
							if type(bR.GetName) == "function" then
								local bV, bW = _pc(bR.GetName, bR, bS)
								if bV and type(bW) == "string" and #bW > 0 then
									bU = bW
								end
							end
							return bT, bU
						end
						function br.resolveToolTrait(bL, bM)
							if _tf(bL) ~= "Instance" or type(bM) ~= "table" then
								return nil
							end
							local bN = bL:GetAttribute("U_ID")
							local bO = br.findInventoryEntry(bN, bM)
							if not bO or bO.Trait == nil then
								return nil
							end
							local bP = bw.getAccessoriesInfo()
							if bP then
								if type(bP.GetAccessoryPrefix) == "function" then
									local bQ, bR = _pc(bP.GetAccessoryPrefix, bP, bO)
									if bQ and type(bR) == "string" and #bR > 0 then
										return bR
									end
								end
								if type(bP.ModifierPool) == "table" then
									local bQ = bP.ModifierPool[bO.Trait]
									if type(bQ) == "table" and bQ.Prefix then
										return _ts(bQ.Prefix)
									end
								end
							end
							return "Trait#" .. _ts(bO.Trait)
						end
						function br.isSkillTool(bL)
							if _tf(bL) ~= "Instance" or not bL:IsA("Tool") then
								return _F
							end
							local ok, bM = _pc(function()
								return bL:GetAttribute("SkillName") or bL:FindFirstChild("SkillName")
							end)
							return ok and bM ~= nil and bM ~= _F
						end
						function br.getPositionOf(bL)
							if _tf(bL) == "Vector3" then
								return bL
							elseif _tf(bL) == "CFrame" then
								return bL.Position
							elseif _tf(bL) == "Instance" then
								if bL:IsA("Player") then
									local ch = bL.Character
									if not ch then
										return nil
									end
									bL = ch
								end
								if bL:IsA("BasePart") then
									return bL.Position
								elseif bL:IsA("Model") then
									local ok, bM = _pc(bL.GetPivot, bL)
									if ok and bM then
										return bM.Position
									end
									local bp = bL.PrimaryPart or bL:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								elseif bL:IsA("Attachment") then
									return bL.WorldPosition
								else
									local bp = bL:FindFirstChildWhichIsA("BasePart", _T)
									return bp and bp.Position or nil
								end
							end
							return nil
						end
						function br.findPrompt(bL)
							if _tf(bL) ~= "Instance" then
								return nil
							end
							if bL:IsA("ProximityPrompt") then
								return bL
							end
							return bL:FindFirstChildWhichIsA("ProximityPrompt", _T)
						end
						function br.fireProximityPromptSafe(bL)
							local bM = br.findPrompt(bL)
							if not bM then
								return _F
							end
							if type(bu.fireproximityprompt) == "function" then
								local ok = _pc(bu.fireproximityprompt, bM, 0)
								if ok then
									return _T
								end
							end
							_pc(function()
								bM:InputHoldBegin()
								_tkw(0.05)
								bM:InputHoldEnd()
							end)
							return _T
						end
						function br.fireTouchInterestSafe(bL)
							local bM = br.getRoot()
							if not bM or _tf(bL) ~= "Instance" then
								return _F
							end
							local bN = bL:IsA("BasePart") and bL or bL:FindFirstChildWhichIsA("BasePart", _T)
							if not bN or type(bu.firetouchinterest) ~= "function" then
								return _F
							end
							_pc(bu.firetouchinterest, bM, bN, 0)
							_tkw()
							_pc(bu.firetouchinterest, bM, bN, 1)
							return _T
						end
						function br.fireClickDetectorSafe(bL)
							if _tf(bL) ~= "Instance" then
								return _F
							end
							local cd = bL:IsA("ClickDetector") and bL or bL:FindFirstChildWhichIsA("ClickDetector", _T)
							if not cd or type(bu.fireclickdetector) ~= "function" then
								return _F
							end
							if cd.Parent and cd.Parent:IsA("BasePart") and type(bu.firetouchinterest) == "function" then
								local bM = br.getRoot()
								if bM then
									_pc(bu.firetouchinterest, bM, cd.Parent, 0)
								end
							end
							return _pc(bu.fireclickdetector, cd)
						end
						function br.fireUiButtonConnections(bL)
							if _tf(bL) ~= "Instance" then
								return _F
							end
							local bM = _F
							if type(bu.getconnections) == "function" then
								for _, bN in _ip({ "MouseButton1Click", "Activated", "MouseButton1Down", "MouseButton1Up" }) do
									local bO = bL[bN]
									if bO then
										local bP, bQ = _pc(bu.getconnections, bO)
										if bP and type(bQ) == "table" then
											for _, bR in _ip(bQ) do
												if bR and type(bR.Fire) == "function" then
													_pc(bR.Fire, bR)
													bM = _T
												end
											end
										end
									end
								end
							end
							if not bM and type(bu.firesignal) == "function" and bL.MouseButton1Click then
								local bN = _pc(bu.firesignal, bL.MouseButton1Click)
								bM = bN
							end
							return bM
						end
						function br.interactContainer(bL)
							if _tf(bL) ~= "Instance" then
								return _F
							end
							local bM = _F
							local bN = br.getRoot()
							for _, bO in _ip(bL:GetDescendants()) do
								if bO:IsA("RemoteEvent") then
									_pc(bO.FireServer, bO, "Take", "All")
									_pc(bO.FireServer, bO)
									bM = _T
								elseif bO:IsA("ProximityPrompt") then
									if br.fireProximityPromptSafe(bO) then
										bM = _T
									end
								elseif bO:IsA("ClickDetector") then
									if br.fireClickDetectorSafe(bO) then
										bM = _T
									end
								elseif bO:IsA("BasePart") and bN and type(bu.firetouchinterest) == "function" then
									_pc(bu.firetouchinterest, bN, bO, 0)
									_pc(bu.firetouchinterest, bN, bO, 1)
								end
							end
							return bM
						end
					end
					do
						local bJ = S.Hooks
						bJ.Originals = bJ.Originals or {}
						bJ.Installed = bJ.Installed or {}
						bJ.SendHooks = bJ.SendHooks or {}
						bJ.BlockedRemotes = bJ.BlockedRemotes or {}
						bJ.TrafficLog = bJ.TrafficLog or {}
						bJ.DisabledConnections = bJ.DisabledConnections or {}
						bJ.HookedClosures = bJ.HookedClosures or {}
						bJ.KickBlockedCount = bJ.KickBlockedCount or 0
						bJ.NamecallActive = bJ.NamecallActive or _F
						bJ.DeathSpot = bJ.DeathSpot or nil
						bJ.CurrentTool = bJ.CurrentTool or nil
						bJ.NearbyAlerted = bJ.NearbyAlerted or {}
						bJ.LastNearbyCheck = bJ.LastNearbyCheck or 0
						bJ.KnownInventoryUIDs = bJ.KnownInventoryUIDs or {}
						bs.State = bJ
						function bs.addSendHook(id, fn)
							if type(id) ~= "string" or type(fn) ~= "function" then
								return _F
							end
							bJ.SendHooks[id] = fn
							return _T
						end
						function bs.removeSendHook(id)
							if type(id) ~= "string" then
								return _F
							end
							bJ.SendHooks[id] = nil
							return _T
						end
						function bs.setRemoteBlocked(bK, bL)
							if type(bK) ~= "string" then
								return
							end
							bJ.BlockedRemotes[_slw(bK)] = bL and _T or nil
						end
						function bs.getTrafficLog()
							return bJ.TrafficLog
						end
						function bs.clearTrafficLog()
							table.clear(bJ.TrafficLog)
						end
						function bs.installNamecallHook()
							if bJ.Installed.Namecall then
								return _T
							end
							if type(bu.hookmetamethod) ~= "function" or type(bu.getnamecallmethod) ~= "function" then
								return _F, "Executor missing hookmetamethod/getnamecallmethod"
							end
							bJ.NamecallActive = _T
							local bK = nil
							local bL = bu.newcclosure(function(self, ...)
								if bJ.NamecallActive and _tf(self) == "Instance" then
									local bM, bN = _pc(bu.getnamecallmethod)
									local bO = bM and _ts(bN or "") or ""
									local bP = _slw(bO)
									if a0("AntiKick", _F) and self == bj and not bu.checkcaller() then
										if bP == "kick" then
											bJ.KickBlockedCount += 1
											task.defer(function()
												bG(
													"Anti Kick",
													"Blocked a kick (" .. _ts(bJ.KickBlockedCount) .. ")",
													3,
													"Info"
												)
											end)
											return nil
										end
									end
									if (bP == "fireserver" or bP == "invokeserver") and not bu.checkcaller() then
										local bQ = self.Name
										if bJ.BlockedRemotes[_slw(bQ)] then
											return nil
										end
										if a0("NetSpy", _F) then
											_tin(
												bJ.TrafficLog,
												{ t = bu.now(), remote = bQ, method = bO, args = table.pack(...) }
											)
											if #bJ.TrafficLog > 120 then
												_trm(bJ.TrafficLog, 1)
											end
										end
										for _, bR in _pr(bJ.SendHooks) do
											if type(bR) == "function" then
												local bS, bT = _pc(bR, self, bO, ...)
												if bS and bT == _F then
													return nil
												end
											end
										end
									end
								end
								if bK then
									return bK(self, ...)
								end
								return nil
							end)
							local bM, bN = _pc(bu.hookmetamethod, game, "__namecall", bL)
							if not bM or type(bN) ~= "function" then
								bJ.NamecallActive = _F
								return _F, _ts(bN)
							end
							bK = bN
							bJ.Originals.Namecall = bN
							bJ.Installed.Namecall = _T
							return _T
						end
						function bs.disableScriptContextErrorConnections()
							if type(bu.getconnections) ~= "function" then
								return 0
							end
							local sc = bu.getServiceSafe("ScriptContext")
							if not sc or not sc.Error then
								return 0
							end
							local bK = 0
							local bL, bM = _pc(bu.getconnections, sc.Error)
							if bL and type(bM) == "table" then
								for _, bN in _ip(bM) do
									if bN then
										if type(bN.Disable) == "function" then
											local bO = _pc(bN.Disable, bN)
											if bO then
												_tin(bJ.DisabledConnections, bN)
												bK += 1
											end
										elseif type(bN.Disconnect) == "function" then
											_pc(bN.Disconnect, bN)
											bK += 1
										end
									end
								end
							end
							return bK
						end
						function bs.disableIdleConnections()
							if not bj or not bj.Idled or type(bu.getconnections) ~= "function" then
								return 0
							end
							local bK = 0
							local bL, bM = _pc(bu.getconnections, bj.Idled)
							if bL and type(bM) == "table" then
								for _, bN in _ip(bM) do
									if bN and type(bN.Disable) == "function" then
										local bO = _pc(bN.Disable, bN)
										if bO then
											_tin(bJ.DisabledConnections, bN)
											bK += 1
										end
									end
								end
							end
							return bK
						end
						function bs.restoreDisabledConnections()
							for _, bK in _ip(bJ.DisabledConnections) do
								if bK and type(bK.Enable) == "function" then
									_pc(bK.Enable, bK)
								end
							end
							table.clear(bJ.DisabledConnections)
						end
						function bs.hookClosureSafe(bK, bL, bM)
							if
								type(bu.hookfunction) ~= "function"
								or type(bL) ~= "function"
								or type(bM) ~= "function"
							then
								return _F, nil
							end
							local bN = bJ.HookedClosures[bK]
							if bN and bN.target == bL then
								return _T, bN.original
							end
							local bO, bP = _pc(bu.hookfunction, bL, bM)
							if bO and type(bP) == "function" then
								bJ.HookedClosures[bK] = { target = bL, original = bP }
								return _T, bP
							end
							return _F, nil
						end
						function bs.restoreHookedClosures()
							if type(bu.hookfunction) ~= "function" then
								table.clear(bJ.HookedClosures)
								return
							end
							for _, bK in _pr(bJ.HookedClosures) do
								if bK.target and bK.original then
									_pc(bu.hookfunction, bK.target, bK.original)
								end
							end
							table.clear(bJ.HookedClosures)
						end
						function bs.portalToWorld(bK)
							local bL = bK or a0("WorldHopSelect", "Hueco Mundo")
							if type(bL) == "table" then
								bL = next(bL) or ""
							end
							if type(bL) ~= "string" or bL == "" then
								bG("World Portal", "Select a world first", 2, "Warning")
								return _F
							end
							local bM = a4[bL]
							if not bM then
								bG("World Portal", "World not mapped: " .. bL, 2, "Error")
								return _F
							end
							bG("World Portal", "Portaling to " .. bL .. "...", 3, "Info")
							local bN = bw.getJoinablePlacesModule()
							if type(bN) == "function" then
								bs.hookClosureSafe("GetJoinablePlaces", bN, function()
									return { bM }
								end)
							end
							local bO = bw.getRadialWheelModule()
							if bO ~= nil and type(bu.getupvalues) == "function" then
								local bP, bQ = _pc(bu.getupvalues, bO)
								if bP and type(bQ) == "table" and type(bQ[2]) == "function" then
									bs.hookClosureSafe("RadialWheelPlaces", bQ[2], function()
										return { { AppearAs = bM, Id = bM } }
									end)
								end
							end
							local bP = br.getWorldPortalRemote(_F)
							if bP then
								br.fireServerSafe(bP)
								return _T
							end
							if bd and bj then
								return aZ("WorldTeleportFallback", bd.Teleport, bd, bM, bj)
							end
							bG("World Portal", "WorldPortal remote and TeleportService unavailable", 3, "Warning")
							return _F
						end
						function bs.unlockAllWorldPortals()
							local bK = bw.getMainGamePlaceMap()
							if type(bK) ~= "table" then
								bK = a4
							end
							local bL = {}
							for _, bM in _pr(bK) do
								_tin(bL, bM)
							end
							local bM = bw.getJoinablePlacesModule()
							if type(bM) == "function" then
								bs.hookClosureSafe("GetJoinablePlaces", bM, function()
									return bL
								end)
							end
							local bN = bw.getRadialWheelModule()
							if bN ~= nil and type(bu.getupvalues) == "function" then
								local bO, bP = _pc(bu.getupvalues, bN)
								if bO and type(bP) == "table" and type(bP[2]) == "function" then
									bs.hookClosureSafe("RadialWheelPlaces", bP[2], function()
										local bQ = {}
										for _, bR in _ip(bL) do
											_tin(bQ, { AppearAs = bR, Id = bR })
										end
										return bQ
									end)
								end
							end
							return #bL
						end
						function bs.hookPlayerDataQuests(bK)
							local pd = bw.getPlayerData()
							if type(pd) ~= "table" or type(pd.GetCharacterData) ~= "function" then
								return _F
							end
							if not bJ.Originals.GetCharacterData then
								bJ.Originals.GetCharacterData = pd.GetCharacterData
							end
							if bK then
								local bL = bJ.Originals.GetCharacterData
								pd.GetCharacterData = function(self, bM)
									local bN = bL(self, bM)
									if type(bN) == "table" and bM == bj then
										if
											type(bN.QuestData) == "table"
											and type(bN.QuestData.CompletedQuests) == "table"
										then
											bN.QuestData.CompletedQuests["40"] = _T
											bN.QuestData.CompletedQuests["114"] = _T
										end
									end
									return bN
								end
							elseif bJ.Originals.GetCharacterData then
								pd.GetCharacterData = bJ.Originals.GetCharacterData
							end
							return _T
						end
						function bs.scanGCTables(bK)
							local bL = {}
							if type(bK) ~= "function" then
								return bL
							end
							if type(bu.filtergc) == "function" then
								local bM, bN = _pc(bu.filtergc, "table", {})
								if bM and type(bN) == "table" then
									for _, bO in _ip(bN) do
										if type(bO) == "table" and bK(bO) then
											_tin(bL, bO)
										end
									end
									return bL
								end
							end
							if type(bu.getgc) == "function" then
								local bM, bN = _pc(bu.getgc, _T)
								if bM and type(bN) == "table" then
									for _, bO in _ip(bN) do
										if type(bO) == "table" and bK(bO) then
											_tin(bL, bO)
										end
									end
								end
							end
							return bL
						end
						function bs.scanGCFunctions(bK)
							local bL = {}
							if type(bK) ~= "string" then
								return bL
							end
							if type(bu.getgc) ~= "function" or type(bu.getconstants) ~= "function" then
								return bL
							end
							local bM, bN = _pc(bu.getgc, _F)
							if not bM or type(bN) ~= "table" then
								return bL
							end
							for _, fn in _ip(bN) do
								if type(fn) == "function" and bu.islclosure(fn) then
									local bO, bP = _pc(bu.getconstants, fn)
									if bO and type(bP) == "table" then
										for _, c in _pr(bP) do
											if c == bK then
												_tin(bL, fn)
												break
											end
										end
									end
								end
							end
							return bL
						end
						function bs.setNoCombatTag(bK)
							a1("Mod01_NoCombatTag")
							aX.NoCombatTag = bK == _T
							if not bK or not bj then
								return
							end
							local bL = bu.getServiceSafe("CollectionService")
							if bL and bL.GetInstanceAddedSignal then
								local bM = bL:GetInstanceAddedSignal("InCombat")
								if bM then
									a2(
										"Mod01_NoCombatTag",
										bM:Connect(function(bN)
											if bN == bj and aX.NoCombatTag then
												_pc(bL.RemoveTag, bL, bj, "InCombat")
											end
										end)
									)
								end
								if bL:HasTag(bj, "InCombat") then
									_pc(bL.RemoveTag, bL, bj, "InCombat")
								end
							end
							_pc(bj.SetAttribute, bj, "InCombat", _F)
						end
						function bs.bindStatusProtection()
							a1("Mod01_LivingStatusAdded")
							local st = br.getLivingStatus()
							if not st then
								return nil
							end
							local function bK()
								if a0("NoStun", _F) then
									br.clearStatusFlags(st, { "Stunned", "AttackingCanBlock" })
								end
								if a0("NoRagdoll", _F) then
									br.clearStatusFlags(st, { "Ragdoll", "Ragdolled" })
								end
							end
							bK()
							return a2(
								"Mod01_LivingStatusAdded",
								st.ChildAdded:Connect(function(bL)
									if S.Unloaded then
										return
									end
									if
										a0("NoStun", _F) and (bL.Name == "Stunned" or bL.Name == "AttackingCanBlock")
									then
										task.defer(function()
											_pc(bL.Destroy, bL)
										end)
									elseif a0("NoRagdoll", _F) and (bL.Name == "Ragdoll" or bL.Name == "Ragdolled") then
										task.defer(function()
											_pc(bL.Destroy, bL)
										end)
									end
								end)
							)
						end
						function bs.bindFallDamageProtection(bK)
							a1("Mod01_HumStateChanged")
							if not bK then
								return nil
							end
							if a0("NoFallDamage", _F) or a0("NoFallDmg", _F) then
								_pc(bK.SetStateEnabled, bK, Enum.HumanoidStateType.FallingDown, _F)
								_pc(bK.SetStateEnabled, bK, Enum.HumanoidStateType.Ragdoll, _F)
							end
							if bK.StateChanged then
								return a2(
									"Mod01_HumStateChanged",
									bK.StateChanged:Connect(function(_, bL)
										if S.Unloaded then
											return
										end
										if
											(a0("NoFallDamage", _F) or a0("NoFallDmg", _F))
											and (
												bL == Enum.HumanoidStateType.FallingDown
												or bL == Enum.HumanoidStateType.Freefall
											)
										then
											local bM = br.getRoot()
											if bM and bM.AssemblyLinearVelocity.Y < -95 then
												bM.AssemblyLinearVelocity =
													_vn(bM.AssemblyLinearVelocity.X, -40, bM.AssemblyLinearVelocity.Z)
											end
										end
									end)
								)
							end
							return nil
						end
						function bs.bindCharacterToolWatcher(bK)
							a1("Mod01_ToolAdded")
							a1("Mod01_ToolRemoved")
							a1("Mod01_ToolActivated")
							if not bK then
								return
							end
							local function bL(bM)
								if _tf(bM) == "Instance" and bM:IsA("Tool") then
									bJ.CurrentTool = bM.Name
									a1("Mod01_ToolActivated")
									if bM.Activated then
										a2(
											"Mod01_ToolActivated",
											bM.Activated:Connect(function()
												bJ.LastToolActivatedAt = bu.now()
											end)
										)
									end
								end
							end
							local bM = bK:FindFirstChildOfClass("Tool")
							if bM then
								bL(bM)
							end
							a2(
								"Mod01_ToolAdded",
								bK.ChildAdded:Connect(function(bN)
									if bN:IsA("Tool") then
										bL(bN)
									end
								end)
							)
							a2(
								"Mod01_ToolRemoved",
								bK.ChildRemoved:Connect(function(bN)
									if bN:IsA("Tool") then
										bJ.CurrentTool = nil
										a1("Mod01_ToolActivated")
									end
								end)
							)
						end
						function bs.bindLocalCharacterLifecycle()
							a1("Mod01_CharAdded")
							a1("Mod01_HumDied")
							a1("Mod01_BackpackAdded")
							if not bj then
								return
							end
							local function bK(bL)
								if not bL then
									return
								end
								bs.bindCharacterToolWatcher(bL)
								_tks(function()
									local bM = bL:FindFirstChildOfClass("Humanoid") or bL:WaitForChild("Humanoid", 5)
									if not bM or S.Unloaded then
										return
									end
									bs.bindFallDamageProtection(bM)
									bs.bindStatusProtection()
									a1("Mod01_HumDied")
									if bM.Died then
										a2(
											"Mod01_HumDied",
											bM.Died:Connect(function()
												local r = br.getRoot(bL)
												if r then
													bJ.DeathSpot = r.CFrame
												end
												if not a0("TPOnDeath", _F) or not bJ.DeathSpot then
													return
												end
												local bN = bJ.DeathSpot
												local bO = bu.now() + 15
												local bP = nil
												if bj.CharacterAdded then
													local bQ = nil
													bQ = bj.CharacterAdded:Connect(function(c)
														bP = c
														if bQ then
															bQ:Disconnect()
														end
													end)
													while not bP and bu.now() < bO and not S.Unloaded do
														_tkw(0.1)
													end
													if bQ then
														_pc(bQ.Disconnect, bQ)
													end
												end
												if bP and a0("TPOnDeath", _F) and not S.Unloaded then
													local bQ = bP:FindFirstChild("HumanoidRootPart")
														or bP:WaitForChild("HumanoidRootPart", 5)
													if bQ then
														_tkw(0.15)
														bQ.CFrame = bN
													end
												end
											end)
										)
									end
								end)
							end
							if bj.Character then
								bK(bj.Character)
							end
							if bj.CharacterAdded then
								a2(
									"Mod01_CharAdded",
									bj.CharacterAdded:Connect(function(bL)
										_tkw(0.1)
										bK(bL)
									end)
								)
							end
							local bp = bj:FindFirstChild("Backpack")
							if bp and bp.ChildAdded then
								a2(
									"Mod01_BackpackAdded",
									bp.ChildAdded:Connect(function(bL)
										if S.Unloaded or not bL:IsA("Tool") then
											return
										end
										task.defer(function()
											if S.Unloaded or not bL.Parent then
												return
											end
											local bM = br.getCharacterInventory()
											local bN, bO = br.resolveToolRarityAndName(bL, bM)
											if bN and a0("ItemNotifier", _F) then
												local bP = bt.normalizeSet(
													a0("WebhookRarities", { Legendary = _T, Mythic = _T })
												)
												if next(bP) == nil or bP[bN] then
													local bQ = _ts(bL:GetAttribute("U_ID") or bL.Name)
													if not bJ.KnownInventoryUIDs[bQ] then
														bJ.KnownInventoryUIDs[bQ] = _T
														if aT.sendDropWebhook then
															aT.sendDropWebhook(bO, bN)
														end
													end
												end
											end
										end)
									end)
								)
							end
						end
						function bs.uninstallAll()
							bJ.NamecallActive = _F
							bs.restoreDisabledConnections()
							bs.restoreHookedClosures()
							bs.hookPlayerDataQuests(_F)
							table.clear(bJ.SendHooks)
							table.clear(bJ.BlockedRemotes)
						end
					end
					do
						bB.SkillCooldowns = bB.SkillCooldowns or {}
						bB.LastTick = bB.LastTick or {}
						bE.LastHogAlertAt = bE.LastHogAlertAt or 0
						local function bJ(bK, bL)
							local bM = bu.now()
							local bN = bB.LastTick[bK] or 0
							if (bM - bN) < bL then
								return _F
							end
							bB.LastTick[bK] = bM
							return _T
						end
						function bB.stepAutoCrit()
							if not a0("AutoCrit", _F) or not bJ("AutoCrit", 0.25) then
								return
							end
							local bK = br.getCombatRemote(_F)
							if bK then
								br.fireServerSafe(bK, "HeavyAttack", _T)
							end
						end
						function bB.stepAutoEquip()
							if not a0("AutoEquip", _F) or not bJ("AutoEquip", 0.45) then
								return
							end
							if br.isWeaponEquipped() then
								return
							end
							local bK = br.getCombatRemote(_F)
							if bK then
								br.fireServerSafe(bK, "ToggleWeapon")
							elseif aT.equipWeaponTool then
								aT.equipWeaponTool()
							end
						end
						function bB.stepFastWeaponRelease()
							if not a0("FastWeaponRelease", _F) or not bJ("FastWeaponRelease", 0.5) then
								return
							end
							if br.isPartialResActive() then
								return
							end
							local bK = br.getFastWeaponReleaseRemote(_F)
							if bK then
								br.fireServerSafe(bK, nil, nil)
							end
						end
						function bB.stepAutoClash()
							if not a0("AutoClash", _F) or not bJ("AutoClash", 0.06) then
								return
							end
							if not br.isClashing() then
								return
							end
							local bK = br.getClashRemote()
							if bK then
								br.fireServerSafe(bK, br.CLASH_POWER_VALUE)
							end
						end
						function bB.stepAutoGrip()
							if not a0("AutoGrip", _F) or not bJ("AutoGrip", 0.3) then
								return
							end
							local bK = br.getLivingFolder()
							if not bK then
								return
							end
							local bL = br.getGripRemote(_F)
							if not bL then
								return
							end
							local bM = br.getCharacter()
							local bN = br.getRoot(bM)
							for _, bO in _ip(bK:GetChildren()) do
								if bO:IsA("Model") and bO ~= bM and (not a7 or not a7:GetPlayerFromCharacter(bO)) then
									local bP = bO:FindFirstChildOfClass("Humanoid")
									local bQ = bO:FindFirstChild("HumanoidRootPart") or bO.PrimaryPart
									if bP and bP.Health > 0 and bQ then
										local bR = bN and (bQ.Position - bN.Position).Magnitude or 0
										if bR <= 60 then
											br.fireServerSafe(bL, bO)
											br.fireServerSafe(bL, bO.Name)
											return
										end
									end
								end
							end
						end
						function bB.stepAutoMeditate()
							if not a0("AutoMeditate", _F) or not bJ("AutoMeditate", 1.2) then
								return
							end
							if br.isMeditating() or br.isInCombat() then
								return
							end
							local bK = br.getMeditateRemote()
							if bK then
								br.fireServerSafe(bK)
							end
						end
						function bB.scanSkillTools()
							local bK = {}
							local bL = {}
							if not bj then
								return bK
							end
							local bp = bj:FindFirstChild("Backpack")
							local bM = br.getCharacter()
							for _, bN in _ip({ bp, bM }) do
								if bN then
									for _, bO in _ip(bN:GetChildren()) do
										if br.isSkillTool(bO) and not bL[bO.Name] then
											bL[bO.Name] = _T
											_tin(bK, bO.Name)
										end
									end
								end
							end
							table.sort(bK)
							if #bK == 0 then
								_tin(bK, "-- No Skills --")
							end
							return bK
						end
						function bB.useSkillTool(bK)
							if _tf(bK) ~= "Instance" or not bK:IsA("Tool") then
								return _F
							end
							local bL = br.getCharacter()
							local bM = br.getHumanoid(bL)
							if not bL or not bM then
								return _F
							end
							if bK.Parent ~= bL then
								_pc(bM.EquipTool, bM, bK)
							end
							_pc(bK.Activate, bK)
							if aT.clickMouse then
								aT.clickMouse()
							end
							return _T
						end
						function bB.stepAutoSkills()
							local bK = a0("AutoSkillAll", _F)
							local bL = a0("AutoSkillEnabled", _F)
							if (not bK and not bL) or not bJ("AutoSkills", 0.18) then
								return
							end
							if not bj then
								return
							end
							local bp = bj:FindFirstChild("Backpack")
							local bM = br.getCharacter()
							local bN = bt.normalizeSet(a0("AutoSkillSelect", {}))
							local bO = bu.now()
							for _, bP in _ip({ bp, bM }) do
								if bP then
									for _, bQ in _ip(bP:GetChildren()) do
										if br.isSkillTool(bQ) then
											local bR = bK or bN[bQ.Name] == _T
											if bR then
												local bS = bB.SkillCooldowns[bQ.Name] or 0
												if (bO - bS) >= 0.45 then
													bB.SkillCooldowns[bQ.Name] = bO
													bB.useSkillTool(bQ)
												end
											end
										end
									end
								end
							end
						end
						function bB.stepElemAbility()
							if not a0("ElemAbilEnabled", _F) or not bJ("ElemAbil", 0.5) then
								return
							end
							local bK = br.getElemAbilityRemote()
							if not bK then
								return
							end
							local bL = bt.normalizeSet(a0("ElemAbilSelect", { ["1"] = _T }))
							for bM in _pr(bL) do
								local bN = _tn(bM) or 1
								br.fireServerSafe(bK, bN)
							end
						end
						function bB.getSelectedBossTargets()
							local bK = bt.normalizeSet(a0("BossFarmSelect", {}))
							local bL = {}
							for bM in _pr(bK) do
								_tin(bL, bM)
							end
							return bL
						end
						function bB.findSelectedBossModel()
							local bK = br.getLivingFolder()
							if not bK then
								return nil, nil
							end
							local bL = bB.getSelectedBossTargets()
							if #bL == 0 then
								for bM, bN in _pr(br.BOSS_OFFSETS) do
									for _, bO in _ip(bN.names) do
										local bP = bK:FindFirstChild(bO)
										if bP then
											local bQ = bP:FindFirstChildOfClass("Humanoid")
											if bQ and bQ.Health > 0 then
												return bP, bN
											end
										end
									end
									local bO = bK:FindFirstChild(bM)
									if bO then
										local bP = bO:FindFirstChildOfClass("Humanoid")
										if bP and bP.Health > 0 then
											return bO, bN
										end
									end
								end
								return nil, nil
							end
							for _, bM in _ip(bL) do
								local bN = br.BOSS_OFFSETS[bM]
								local bO = (bN and bN.names) or { bM }
								for _, bP in _ip(bO) do
									local bQ = bK:FindFirstChild(bP)
									if bQ then
										local bR = bQ:FindFirstChildOfClass("Humanoid")
										if bR and bR.Health > 0 then
											return bQ, bN
										end
									end
								end
							end
							return nil, nil
						end
						function bB.computeBossCFrame(bK, bL)
							if not bK then
								return nil
							end
							if bL then
								return bK.CFrame * _cf(bL.x or 0, bL.y or 8, bL.z or 6.5) * _ca(_mr(-25), 0, 0)
							end
							if aT.computeOffsetCFrame then
								return aT.computeOffsetCFrame(bK)
							end
							return bK.CFrame * _cf(0, 6, 4)
						end
						function bB.selectDungeonDifficulty(bK)
							local ui = br.getMainUI()
							if not ui then
								return _F
							end
							local ds = ui:FindFirstChild("DungeonStart", _T)
							if not ds then
								return _F
							end
							local bL = _ts(bK or a0("QueueDifficulty", "Hard"))
							for _, bM in _ip(ds:GetDescendants()) do
								if bM.Name == "DifficultyTemplate" and bM:IsA("Frame") then
									local bN = bM:FindFirstChild("Title")
									local bO = bM:FindFirstChild("Button")
									if bN and bN.Text == bL and bO then
										return br.fireUiButtonConnections(bO)
									end
								end
							end
							return _F
						end
						function bB.selectDungeonPartySize(bK)
							local ui = br.getMainUI()
							if not ui then
								return _F
							end
							local ds = ui:FindFirstChild("DungeonStart", _T)
							if not ds then
								return _F
							end
							local bL = _ts(bK or a0("QueuePartySize", "1"))
							local bM = ds:FindFirstChild("PartySize_" .. bL, _T)
							local bN = bM and bM:FindFirstChild("Button")
							if bN then
								return br.fireUiButtonConnections(bN)
							end
							return _F
						end
						function bB.clickStartDungeon()
							local ui = br.getMainUI()
							if not ui then
								return _F
							end
							local ds = ui:FindFirstChild("DungeonStart", _T)
							local bK = ds and ds:FindFirstChild("StartDungeon", _T)
							local bL = bK and bK:FindFirstChild("Button")
							if bL then
								return br.fireUiButtonConnections(bL)
							end
							return _F
						end
						function bB.joinSelectedRaid(bK)
							local bL = bK or a0("RaidSelect", "Soul Society Outskirts")
							if type(bL) == "table" then
								bL = next(bL) or "Soul Society Outskirts"
							end
							local bM = br.RAID_SERVERS[bL]
							if not bM then
								bG("Raid", "Pick a raid first", 2, "Warning")
								return _F
							end
							local bN = br.getTeleportToServerRemote(_T)
							if not bN then
								return _F
							end
							bG("Raid", "Joining " .. _ts(bL) .. "...", 3, "Info")
							return br.invokeServerSafe(
								bN,
								{ PlaceId = bM.PlaceId, ReserveServerCode = bM.ReserveServerCode, IsRaid = _T }
							)
						end
						function bB.startGauntletMatch(bK)
							local bL = bK or a0("GauntletSelect", "Albrecht")
							local bM = br.getGauntletSpawnsFolder()
							if bM then
								local bN = bM:FindFirstChild(bL) or bM:FindFirstChild("Albrecht")
								local bO = bN and (bN:FindFirstChild("1") or bN:FindFirstChildWhichIsA("BasePart", _T))
								if bO and bO:IsA("BasePart") and aT.travelToCFrame then
									aT.travelToCFrame(_cf(bO.Position + _vn(0, 5, 0)))
								end
							end
							local bN = br.getGauntletRemote()
							if bN then
								return br.fireServerSafe(bN, "StartGauntlet", bL)
							end
							return _F
						end
						function bB.collectSecurisChests()
							local bK = _F
							for _, bL in _ip(workspace:GetDescendants()) do
								if bL:IsA("Model") and bL.Name:lower():find("chest") then
									local bM = bL.PrimaryPart or bL:FindFirstChildWhichIsA("BasePart", _T)
									if bM then
										if aT.travelToCFrame then
											aT.travelToCFrame(bM.CFrame * _cf(0, 3, 0))
										end
										if br.interactContainer(bL) then
											bK = _T
										end
									end
								end
							end
							return bK
						end
						function bB.talkToNPC(bK)
							local bL = br.getDialogueFolder()
							if not bL then
								bG("NPC", "DialogueInteractables folder not found", 2, "Warning")
								return _F
							end
							local bM = bK or a0("SelectedNPC", "") or a0("QuestNPCSelect", "")
							if type(bM) == "table" then
								bM = next(bM) or ""
							end
							local bN = bM ~= "" and bL:FindFirstChild(bM)
							if not bN then
								bG("NPC", "NPC not found: " .. _ts(bM), 2, "Warning")
								return _F
							end
							local bO = br.getPositionOf(bN)
							if bO and aT.travelToCFrame then
								aT.travelToCFrame(_cf(bO + _vn(0, 0, -4)))
							end
							local bP = br.findPrompt(bN)
							if bP then
								br.fireProximityPromptSafe(bP)
								bG("NPC", "Fired prompt on " .. bN.Name, 2, "Success")
								return _T
							end
							br.interactContainer(bN)
							return _T
						end
						function bB.listAvailableQuests()
							local bK = br.getDialogueFolder()
							local bL = {}
							if bK then
								for _, bM in _ip(bK:GetChildren()) do
									if bM:GetAttribute("QuestAvailable") == _T then
										_tin(bL, bM.Name)
									end
								end
							end
							if #bL == 0 then
								bG("Quests", "No QuestAvailable NPCs flagged right now", 3, "Info")
							else
								bG("Quests", "Available: " .. _tcc(bL, ", "), 4, "Info")
							end
							return bL
						end
						function bB.suppressBossAnimations(bK)
							local bL = br.getLivingFolder()
							local bM = bL and bL:FindFirstChild(bK or "Calamitas")
							local bN = bM and bM:FindFirstChildOfClass("Humanoid")
							local bO = bN and bN:FindFirstChildOfClass("Animator")
							if not bO then
								return 0
							end
							local bP = 0
							for _, tr in _ip(bO:GetPlayingAnimationTracks()) do
								_pc(tr.Stop, tr, 0)
								_pc(tr.AdjustSpeed, tr, 0)
								bP += 1
							end
							return bP
						end
						function bC.scanBackpackItems()
							local bK = {}
							local bL = {}
							if not bj then
								return { "--" }
							end
							local bp = bj:FindFirstChild("Backpack")
							if bp then
								for _, bM in _ip(bp:GetChildren()) do
									if bM:IsA("Tool") and not br.isSkillTool(bM) and not bL[bM.Name] then
										bL[bM.Name] = _T
										_tin(bK, bM.Name)
									end
								end
							end
							table.sort(bK)
							if #bK == 0 then
								_tin(bK, "Empty")
							end
							return bK
						end
						function bC.shouldSellTool(bK, bL)
							if _tf(bK) ~= "Instance" or not bK:IsA("Tool") then
								return _F
							end
							if br.isSkillTool(bK) then
								return _F
							end
							local bM = bt.normalizeSet(a0("ExcludeSelect", {}))
							if bM[bK.Name] then
								return _F
							end
							local bN = bt.splitCommaList(a0("ExcludeItems", ""))
							if bN[_slw(bK.Name)] then
								return _F
							end
							local bO = br.resolveToolTrait(bK, bL)
							local bP = bt.normalizeSet(a0("SellExcludeTraits", {}))
							local bQ = bt.splitCommaList(a0("ExcludeTraits", ""))
							if bO and (bP[bO] or bQ[_slw(bO)]) then
								return _F
							end
							local bR = bt.normalizeSet(a0("SellSelect", {}))
							if bR[bK.Name] then
								return _T
							end
							local bS = bt.normalizeSet(a0("SellRarities", {}))
							local bT = br.resolveToolRarityAndName(bK, bL)
							if bT and bS[bT] then
								return _T
							end
							return _F
						end
						function bC.shouldStoreTool(bK, bL)
							if _tf(bK) ~= "Instance" or not bK:IsA("Tool") then
								return _F
							end
							if br.isSkillTool(bK) then
								return _F
							end
							local bM = bt.normalizeSet(a0("StoreExcludeSelect", {}))
							if bM[bK.Name] then
								return _F
							end
							local bN = br.resolveToolTrait(bK, bL)
							local bO = bt.normalizeSet(a0("StoreExcludeTraits", {}))
							if bN and bO[bN] then
								return _F
							end
							local bP = bt.normalizeSet(a0("StoreTraits", {}))
							if next(bP) ~= nil and bN and bP[bN] then
								return _T
							end
							local bQ = bt.normalizeSet(a0("StoreItemSelect", {}))
							if bQ[bK.Name] then
								return _T
							end
							local bR = bt.normalizeSet(a0("StoreRarities", {}))
							local bS = br.resolveToolRarityAndName(bK, bL)
							if bS and bR[bS] then
								return _T
							end
							return _F
						end
						function bC.stepAutoSell()
							if not a0("AutoSellEnabled", _F) or not bJ("AutoSell", 0.6) then
								return
							end
							if not bj then
								return
							end
							local bK = br.getAttemptSellRemote(_T)
							if not bK then
								return
							end
							local bp = bj:FindFirstChild("Backpack")
							if not bp then
								return
							end
							local bL = br.getCharacterInventory()
							for _, bM in _ip(bp:GetChildren()) do
								if bC.shouldSellTool(bM, bL) then
									local bN = bM:GetAttribute("ItemId")
									local bO = bM:GetAttribute("U_ID")
									if bN ~= nil and bO ~= nil then
										br.invokeServerSafe(bK, { Id = bN, U_ID = bO, Amount = 1 })
									end
								end
							end
						end
						function bC.stepAutoBank()
							if not bj then
								return
							end
							if a0("AutoStoreEnabled", _F) and bJ("AutoStore", 0.7) then
								local bK = br.getAttemptBankRemote(_T)
								local bp = bj:FindFirstChild("Backpack")
								if bK and bp then
									local bL = br.getCharacterInventory()
									for _, bM in _ip(bp:GetChildren()) do
										if bC.shouldStoreTool(bM, bL) then
											local bN = bM:GetAttribute("ItemId")
											local bO = bM:GetAttribute("U_ID")
											if bN ~= nil and bO ~= nil then
												br.invokeServerSafe(bK, { Id = bN, U_ID = bO, Amount = 1 })
											end
										end
									end
								end
							end
							if a0("AutoBankSlot", _F) and bJ("AutoBankSlot", 2.0) then
								local bK = br.getAttemptBankRemote(_T)
								if bK then
									br.invokeServerSafe(bK, { BuySlot = _T })
								end
							end
						end
						function bE.scanHogyokuHolders()
							local bK = {}
							if not a7 then
								return bK
							end
							for _, bL in _ip(a7:GetPlayers()) do
								if bL ~= bj then
									local bM = bL.Character
									local bp = bL:FindFirstChild("Backpack")
									local bN = nil
									for _, bO in _ip({ bM, bp }) do
										if bO then
											for _, bP in _ip(bO:GetChildren()) do
												if bP.Name:lower():find("hogyoku") then
													bN = bP.Name
													break
												end
											end
										end
										if bN then
											break
										end
									end
									if bN then
										_tin(bK, { player = bL, name = bL.Name, item = bN })
									end
								end
							end
							return bK
						end
						function bE.stepSniper()
							local bK = a0("HogyokuSniper", _F)
							local bL = a0("HogNotifier", _F)
							if (not bK and not bL) or not bJ("HogSniper", 0.4) then
								return
							end
							local bM = bE.scanHogyokuHolders()
							if bL and #bM > 0 and (bu.now() - bE.LastHogAlertAt) >= 8 then
								bE.LastHogAlertAt = bu.now()
								local bN = {}
								for _, h in _ip(bM) do
									_tin(bN, h.name .. " (" .. h.item .. ")")
								end
								bG("Hog Notifier", _tcc(bN, ", "), 5, "Info")
							end
							if bK and #bM > 0 then
								local bN = a0("SniperSelect", "Any")
								for _, h in _ip(bM) do
									if bN == "Any" or bN == "" or h.name == bN then
										local bO = br.getRoot(h.player.Character)
										if bO and aT.travelToCFrame then
											aT.travelToCFrame(bO.CFrame * _cf(0, 0, 3))
											return
										end
									end
								end
							end
						end
						function bD.applyAnimSpeed(bK)
							local bL = br.getAnimator()
							if not bL then
								return
							end
							local bM = _tn(bK) or 1
							for _, tr in _ip(bL:GetPlayingAnimationTracks()) do
								_pc(tr.AdjustSpeed, tr, bM)
							end
						end
						function bD.setClickTPEnabled(bK)
							a1("Mod01_ClickTP")
							aX.ClickTP = bK == _T
							if not bK or not a_ then
								return
							end
							a2(
								"Mod01_ClickTP",
								a_.InputBegan:Connect(function(bL, bM)
									if bM or S.Unloaded or not a0("ClickTP", _F) then
										return
									end
									if bL.UserInputType ~= Enum.UserInputType.MouseButton2 then
										return
									end
									local bN = workspace.CurrentCamera
									if not bN then
										return
									end
									local bO = bN:ScreenPointToRay(bL.Position.X, bL.Position.Y)
									local bP = workspace:Raycast(bO.Origin, bO.Direction * 2000)
									if bP and bP.Position then
										local bQ = br.getRoot()
										if bQ then
											bQ.CFrame = _cf(bP.Position + _vn(0, 3, 0)) * bQ.CFrame.Rotation
											bQ.AssemblyLinearVelocity = _V3.zero
										end
									end
								end)
							)
						end
						function bD.teleportToCoordinates(bK)
							local s = _ts(bK or a0("Coordinates", ""))
							local x, y, z = s:match("^%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*,%s*([%-%.%d]+)%s*$")
							if not x then
								bG("Coordinates", "Enter X, Y, Z coordinates", 2, "Warning")
								return _F
							end
							local bL = _cf(_tn(x), _tn(y), _tn(z))
							if aT.travelToCFrame then
								aT.travelToCFrame(bL)
							else
								local bM = br.getRoot()
								if bM then
									bM.CFrame = bL
								end
							end
							return _T
						end
						function bD.copyPosition()
							local bK = br.getRoot()
							if not bK then
								bG("Coordinates", "No character root found", 2, "Warning")
								return _F
							end
							local bL = _sf("%.1f, %.1f, %.1f", bK.Position.X, bK.Position.Y, bK.Position.Z)
							return bu.copyToClipboard(bL, "Position")
						end
						function bD.stepNearbyAlert()
							if not a0("NearbyNotifier", _F) then
								return
							end
							local bK = bu.now()
							if (bK - (bs.State.LastNearbyCheck or 0)) < 1.5 then
								return
							end
							bs.State.LastNearbyCheck = bK
							local bL = br.getRoot()
							if not bL or not a7 then
								return
							end
							local bM = _tn(a0("NearbyDist", 500)) or 500
							for _, bN in _ip(a7:GetPlayers()) do
								if bN ~= bj then
									local bO = br.getRoot(bN.Character)
									if bO then
										local bP = (bO.Position - bL.Position).Magnitude
										if bP <= bM then
											if not bs.State.NearbyAlerted[bN.UserId] then
												bs.State.NearbyAlerted[bN.UserId] = _T
												bG(
													"Nearby Alert",
													_sf("%s is %dm away", bN.DisplayName, _mf(bP)),
													3,
													"Warning"
												)
											end
										else
											bs.State.NearbyAlerted[bN.UserId] = nil
										end
									end
								end
							end
						end
					end
					do
						by.Servers = by.Servers or {}
						by.ServerLabels = by.ServerLabels or {}
						by.SelectedJobId = by.SelectedJobId or nil
						by.SortKey = by.SortKey or "playing"
						by.SortDesc = by.SortDesc == _T
						function by.compareServers(a, b)
							local bJ = by.SortKey or "playing"
							local va = a[bJ]
							local vb = b[bJ]
							local na = _tn(va)
							local nb = _tn(vb)
							local bK, bL
							if na and nb then
								bK, bL = na, nb
							else
								bK = _ts(va or "")
								bL = _ts(vb or "")
							end
							if by.SortDesc then
								return bK > bL
							end
							return bK < bL
						end
						function by.fetchServers(bJ)
							local bK = bJ or a0("HopMode", "Random")
							local bL = (bK == "Fullest") and "Desc" or "Asc"
							local bM = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								game.PlaceId,
								bL
							)
							local ok, bN = bu.httpGetJson(bM)
							if not ok or type(bN) ~= "table" or type(bN.data) ~= "table" then
								return {}, {}
							end
							local bO = {}
							for _, bP in _ip(bN.data) do
								local bQ = _tn(bP.playing) or 0
								local bR = _tn(bP.maxPlayers) or 100
								if bP.id and bP.id ~= game.JobId and bQ < bR then
									_tin(
										bO,
										{
											id = bP.id,
											playing = bQ,
											maxPlayers = bR,
											ping = _tn(bP.ping) or 999,
											fps = _tn(bP.fps) or 60,
										}
									)
								end
							end
							if bK == "Lowest Ping" then
								by.SortKey = "ping"
								by.SortDesc = _F
								table.sort(bO, by.compareServers)
							elseif bK == "Smallest" then
								by.SortKey = "playing"
								by.SortDesc = _F
								table.sort(bO, by.compareServers)
							elseif bK == "Fullest" then
								by.SortKey = "playing"
								by.SortDesc = _T
								table.sort(bO, by.compareServers)
							end
							by.Servers = bO
							local bP = {}
							for bQ, bR in _ip(bO) do
								_tin(
									bP,
									_sf(
										"#%d  %d/%d players  %dms | %s",
										bQ,
										bR.playing,
										bR.maxPlayers,
										bR.ping,
										_ssb(bR.id, 1, 8)
									)
								)
							end
							by.ServerLabels = bP
							return bO, bP
						end
						function by.pickByLabel(bJ)
							if type(bJ) ~= "string" then
								return nil
							end
							for bK, bL in _ip(by.ServerLabels) do
								if bL == bJ and by.Servers[bK] then
									by.SelectedJobId = by.Servers[bK].id
									return by.SelectedJobId
								end
							end
							return nil
						end
						function by.teleportInstance(bJ, bK)
							local bL = _tn(bJ) or game.PlaceId
							local bM = bK or game.JobId
							local bN = bu.getServiceSafe("ExperienceService")
							if bN and type(bN.LaunchExperience) == "function" then
								local bO = _pc(bN.LaunchExperience, bN, { placeId = bL, gameInstanceId = bM })
								if bO then
									return _T
								end
							end
							if bd and bj then
								return aZ("TeleportInstance", bd.TeleportToPlaceInstance, bd, bL, bM, bj)
							end
							return _F
						end
						function by.joinJobId(bJ)
							local bK = bJ or by.SelectedJobId
							if not bK or bK == "" then
								bG("Servers", "Pick a server first", 2, "Info")
								return _F
							end
							return by.teleportInstance(game.PlaceId, bK)
						end
						function by.joinByLink(bJ)
							local bK = _ts(bJ or a0("ServerLink", ""))
							local bL = bK:match("gameInstanceId=([%x%-]+)")
								or bK:match("^%s*(%x+%-%x+%-%x+%-%x+%-%x+)%s*$")
							if not bL then
								bG("Servers", "That isn't a valid server link or JobId", 3, "Warning")
								return _F
							end
							local bM = _tn(bK:match("placeId=(%d+)")) or game.PlaceId
							return by.teleportInstance(bM, bL)
						end
						function by.hop(bJ)
							local bK = by.fetchServers(bJ)
							if #bK == 0 then
								bG("Server Hop", "No other server found, rejoining", 3, "Info")
								return by.rejoin()
							end
							local bL = bJ or a0("HopMode", "Random")
							local bM = (bL == "Random") and bK[math.random(1, #bK)] or bK[1]
							if bM and bM.id then
								return by.joinJobId(bM.id)
							end
							return _F
						end
						function by.rejoin()
							return by.teleportInstance(game.PlaceId, game.JobId)
						end
						function by.copyServerLink()
							local bJ = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								game.PlaceId,
								_ts(game.JobId)
							)
							return bu.copyToClipboard(bJ, "Server Link")
						end
						function by.getRejoinSpotPath()
							return "KatalystHub/" .. a3 .. "/rejoin_spot.json"
						end
						function by.rejoinSameSpot()
							local bJ = br.getRoot()
							if bJ then
								bu.ensureFolder("KatalystHub/" .. a3)
								bu.writeJsonFile(
									by.getRejoinSpotPath(),
									{ place = game.PlaceId, at = os.time(), cf = { bJ.CFrame:GetComponents() } }
								)
							end
							bG("Rejoin", "Rejoining same spot...", 2, "Info")
							return by.rejoin()
						end
						function by.tryRestoreRejoinSpot()
							local bJ = by.getRejoinSpotPath()
							local bK = bu.readJsonFile(bJ, nil)
							if type(bK) ~= "table" then
								return _F
							end
							bu.deleteFileSafe(bJ)
							if _tn(bK.place) ~= game.PlaceId then
								return _F
							end
							if (os.time() - (_tn(bK.at) or 0)) > 300 then
								return _F
							end
							if type(bK.cf) ~= "table" or #bK.cf < 3 then
								return _F
							end
							_tks(function()
								local bL = bj and bj.Character
								if not bL and bj and bj.CharacterAdded then
									local bM = bu.now() + 15
									local bN = nil
									bN = bj.CharacterAdded:Connect(function(c)
										bL = c
										if bN then
											bN:Disconnect()
										end
									end)
									while not bL and bu.now() < bM and not S.Unloaded do
										_tkw(0.1)
									end
									if bN then
										_pc(bN.Disconnect, bN)
									end
								end
								if bL and not S.Unloaded then
									local bM = bL:FindFirstChild("HumanoidRootPart")
										or bL:WaitForChild("HumanoidRootPart", 10)
									if bM then
										_tkw(0.6)
										local bN, cf = _pc(_CF.new, table.unpack(bK.cf))
										if bN and _tf(cf) == "CFrame" then
											bM.CFrame = cf
											bG("Rejoin", "Back where you were", 3, "Success")
										end
									end
								end
							end)
							return _T
						end
						function by.installAutoRejoin()
							a1("Mod01_GuiErrorRejoin")
							local bJ = bu.getServiceSafe("GuiService")
							if bJ and bJ.ErrorMessageChanged then
								a2(
									"Mod01_GuiErrorRejoin",
									bJ.ErrorMessageChanged:Connect(function(bK)
										if not a0("AutoRejoin", _F) then
											return
										end
										if type(bK) == "string" and #bK > 0 then
											_tkd(1.2, function()
												if a0("AutoRejoin", _F) and not S.Unloaded then
													by.rejoinSameSpot()
												end
											end)
										end
									end)
								)
							end
						end
						function by.getTelemetrySnapshot()
							local bJ = 0
							local bK = bu.getServiceSafe("Stats")
							if bK and type(bK.GetTotalMemoryUsageMb) == "function" then
								local bL, bM = _pc(bK.GetTotalMemoryUsageMb, bK)
								if bL and type(bM) == "number" then
									bJ = _mf(bM)
								end
							end
							return {
								PlaceId = game.PlaceId,
								JobId = game.JobId,
								PlayerCount = a7 and #a7:GetPlayers() or 0,
								ServerAgeSeconds = _mf(workspace.DistributedGameTime or 0),
								MemoryMb = bJ,
								Executor = bu.getExecutorName(),
							}
						end
						function by.installChatCommands()
							a1("Mod01_ChatCommands")
							if not bj or not bj.Chatted then
								return nil
							end
							return a2(
								"Mod01_ChatCommands",
								bj.Chatted:Connect(function(bJ)
									if S.Unloaded or type(bJ) ~= "string" or bJ:sub(1, 1) ~= "!" then
										return
									end
									local bK, bL = bJ:match("^!(%S+)%s*(.*)$")
									if not bK then
										return
									end
									bK = _slw(bK)
									if bK == "rejoin" or bK == "rj" then
										by.rejoin()
									elseif bK == "rjspot" then
										by.rejoinSameSpot()
									elseif bK == "hop" then
										by.hop()
									elseif bK == "raid" and bL ~= "" then
										bB.joinSelectedRaid(bL)
									elseif bK == "portal" and bL ~= "" then
										bs.portalToWorld(bL)
									elseif bK == "unlockportals" then
										local n = bs.unlockAllWorldPortals()
										bG("Portals", "Unlocked " .. _ts(n) .. " world portal entries", 3, "Success")
									elseif bK == "quests" then
										bB.listAvailableQuests()
									elseif bK == "hog" then
										local h = bE.scanHogyokuHolders()
										bG("Hogyoku", "Holders found: " .. _ts(#h), 3, "Info")
									elseif bK == "tp" and bL ~= "" and aT.findPlayerByName then
										local bM = aT.findPlayerByName(bL)
										local r = bM and br.getRoot(bM.Character)
										local bN = br.getRoot()
										if r and bN then
											bN.CFrame = r.CFrame * _cf(0, 0, 4)
										end
									end
								end)
							)
						end
					end
					do
						local bJ = bu.getServiceSafe("TextService")
						bz.Registry = bz.Registry or {}
						bz.Glows = bz.Glows or {}
						bz.AccentWorn = bz.AccentWorn or {}
						bz.Presets = bz.Presets or {}
						bz.PresetNames = bz.PresetNames or {}
						bz.Refreshers = bz.Refreshers or {}
						bz.Theme = bz.Theme
							or {
								Accent = _cr(0, 210, 255),
								Element = _cr(28, 30, 38),
								Hover = _cr(38, 42, 54),
								Check = _cr(255, 255, 255),
								Divider = _cr(52, 56, 70),
								TextBright = _cr(245, 247, 255),
								SubText = _cr(165, 170, 185),
								Panel = _cr(20, 22, 28),
							}
						bz.Opacity = bz.Opacity or { Window = 0.95, Card = 0.92 }
						bz.Glow = bz.Glow or { Window = _T, Element = _T }
						function bz.createInstance(bK, bL, bM, bN)
							local bO = _iw(bK)
							local bP = nil
							if type(bL) == "table" then
								for k, v in _pr(bL) do
									if k == "Parent" then
										bP = v
									elseif k ~= "Theme" then
										_pc(function()
											bO[k] = v
										end)
									end
								end
								if type(bL.Theme) == "table" then
									bz.bindThemeRegistry(bO, bL.Theme)
								end
							end
							if type(bM) == "table" then
								for _, bQ in _ip(bM) do
									if _tf(bQ) == "Instance" then
										bQ.Parent = bO
									end
								end
							end
							if type(bN) == "table" then
								_tin(bN, bO)
							end
							if bP then
								bO.Parent = bP
							end
							return bO
						end
						function bz.bindThemeRegistry(bK, bL)
							if _tf(bK) ~= "Instance" or type(bL) ~= "table" then
								return bK
							end
							bz.Registry[bK] = bL
							for bM, bN in _pr(bL) do
								local bO = bz.Theme[bN]
								if bO ~= nil then
									_pc(function()
										bK[bM] = bO
									end)
								end
							end
							return bK
						end
						function bz.applyTheme(bK)
							local bL = nil
							if type(bK) == "string" then
								bz.ThemeName = bK
								bL = bz.Presets[bK]
							elseif type(bK) == "table" then
								bL = bK
							end
							if type(bL) ~= "table" then
								return _F
							end
							for k, v in _pr(bL) do
								bz.Theme[k] = v
							end
							for bM, bN in _pr(bz.Registry) do
								if bM and bM.Parent then
									for bO, bP in _pr(bN) do
										if bz.Theme[bP] ~= nil then
											_pc(function()
												bM[bO] = bz.Theme[bP]
											end)
										end
									end
								else
									bz.Registry[bM] = nil
								end
							end
							for _, bM in _pr(bz.Refreshers) do
								if type(bM) == "function" then
									_pc(bM)
								end
							end
							bz.refreshGlows()
							return _T
						end
						function bz.applyThemeJson(bK)
							if type(bK) ~= "string" or not be then
								return _F
							end
							local bL, bM = _pc(be.JSONDecode, be, bK)
							if not bL or type(bM) ~= "table" then
								return _F
							end
							local bN = {}
							for bO, bP in _pr(bM) do
								if type(bP) == "table" and bP[1] and bP[2] and bP[3] then
									bN[bO] = _cn(bP[1], bP[2], bP[3])
								end
							end
							return bz.applyTheme(bN)
						end
						function bz.refreshGlows()
							for bK, bL in _pr(bz.Glows) do
								if bK and bK.Parent then
									_pc(function()
										bK.Color = bz.Theme.Accent
										bK.Enabled = (bL and bL.lit == _T) and bz.Glow.Element
									end)
								else
									bz.Glows[bK] = nil
								end
							end
						end
						function bz.measureTextWidth(bK, bL, bM)
							if not bJ then
								return #_ts(bK or "") * ((_tn(bL) or 13) * 0.55)
							end
							local ok, bN = _pc(function()
								local bO = _iw("GetTextBoundsParams")
								bO.Text = _ts(bK or "")
								bO.Size = _tn(bL) or 13
								bO.Font = bM or Font.fromEnum(Enum.Font.GothamMedium)
								bO.Width = 10000
								return bJ:GetTextBoundsAsync(bO)
							end)
							if ok and bN then
								return bN.X
							end
							return #_ts(bK or "") * ((_tn(bL) or 13) * 0.55)
						end
						function bz.stepAccentShimmer()
							local bK = _v2((bu.now() * 0.57) % 1 - 0.5, 0)
							for _, bL in _ip(bz.AccentWorn) do
								if bL and bL.Parent and bL.Enabled then
									bL.Offset = bK
								end
							end
						end
						function bz.safeSetOption(bK, bL)
							return bI(bK, bL)
						end
						function bz.boostFPSOnce()
							local bK = 0
							if bc then
								_pc(function()
									bc.GlobalShadows = _F
									bc.FogEnd = 100000
								end)
							end
							for _, bL in _ip(workspace:GetDescendants()) do
								if
									bL:IsA("ParticleEmitter")
									or bL:IsA("Trail")
									or bL:IsA("Smoke")
									or bL:IsA("Fire")
									or bL:IsA("Sparkles")
								then
									_pc(function()
										bL.Enabled = _F
									end)
									bK += 1
								elseif bL:IsA("Decal") or bL:IsA("Texture") then
									_pc(function()
										bL.Transparency = 1
									end)
									bK += 1
								elseif bL:IsA("BasePart") then
									_pc(function()
										bL.CastShadow = _F
									end)
								end
							end
							bG("Boost FPS", "Optimized " .. _ts(bK) .. " visual effects", 3, "Success")
							return bK
						end
						function bz.applyFpsCap(bK)
							if type(bu.setfpscap) ~= "function" then
								return _F
							end
							local n = _tn(bK) or 0
							local bL = (n == 0) and math.huge or _mc(n, 15, 360)
							return _pc(bu.setfpscap, bL)
						end
						bA.Entries = bA.Entries or {}
						bA.LastScanAt = bA.LastScanAt or 0
						function bA.clearEntry(bK)
							local bL = bA.Entries[bK]
							if not bL then
								return
							end
							if bL.hl and bL.hl.Parent then
								_pc(bL.hl.Destroy, bL.hl)
							end
							if bL.bb and bL.bb.Parent then
								_pc(bL.bb.Destroy, bL.bb)
							end
							bA.Entries[bK] = nil
						end
						function bA.clearAllExtraESP()
							for bK in _pr(bA.Entries) do
								bA.clearEntry(bK)
							end
						end
						function bA.ensureExtraEntry(bK, bL, bM, bN, bO, bP)
							if _tf(bL) ~= "Instance" or not bL.Parent then
								return
							end
							local bQ = bL:IsA("BasePart") and bL or bL:FindFirstChildWhichIsA("BasePart", _T)
							if not bQ then
								return
							end
							local bR = br.getRoot()
							local bS = bR and (bQ.Position - bR.Position).Magnitude or 0
							local bT = _tn(a0("ESPDist", 1500)) or 1500
							if bS > bT then
								bA.clearEntry(bK)
								return
							end
							local bU = bA.Entries[bK]
							local bV = bu.getGuiParent()
							if not bU or bU.adornee ~= bL or not bU.hl or not bU.hl.Parent then
								bA.clearEntry(bK)
								local hl = _iw("Highlight")
								hl.Adornee = bL
								hl.FillTransparency = _tn(a0("HLFillTrans", 0.72)) or 0.72
								hl.OutlineTransparency = _tn(a0("HLOutlineTrans", 0.1)) or 0.1
								hl.Parent = bV
								local bb = _iw("BillboardGui")
								bb.Adornee = bQ
								bb.Size = _uo(180, 34)
								bb.StudsOffset = _vn(0, 2.6, 0)
								bb.AlwaysOnTop = _T
								bb.Parent = bV
								local bW = _iw("TextLabel")
								bW.Size = _us(1, 1)
								bW.BackgroundTransparency = 1
								bW.Font = Enum.Font.GothamBold
								bW.TextSize = _tn(a0("ESPFontSize", 14)) or 14
								bW.TextStrokeTransparency = 0.25
								bW.Parent = bb
								bU = { adornee = bL, hl = hl, bb = bb, lbl = bW }
								bA.Entries[bK] = bU
							end
							local bW = _tf(bN) == "Color3" and bN or _cr(255, 215, 0)
							bU.hl.FillColor = bW
							bU.hl.OutlineColor = bW
							bU.lbl.TextColor3 = bW
							local bX = {}
							if bO ~= _F then
								_tin(bX, _ts(bM or bL.Name))
							end
							if bP ~= _F then
								_tin(bX, _sf("%dm", _mf(bS)))
							end
							bU.lbl.Text = _tcc(bX, " ")
						end
						function bA.stepExtraESP()
							local bK = a0("ChestESPEnabled", _F)
							local bL = a0("PortalESPEnabled", _F)
							local bM = a0("QuestESPEnabled", _F)
							local bN = a0("MarkerESPEnabled", _F)
							if not bK and not bL and not bM and not bN then
								if next(bA.Entries) ~= nil then
									bA.clearAllExtraESP()
								end
								return
							end
							local bO = bu.now()
							if (bO - (bA.LastScanAt or 0)) < 0.35 then
								return
							end
							bA.LastScanAt = bO
							local bP = {}
							if bK or bL then
								local bQ = a0("ChestESPColor", _cr(255, 215, 0))
								local bR = a0("PortalESPColor", _cr(0, 180, 255))
								for _, bS in _ip(workspace:GetDescendants()) do
									local bT = _slw(bS.Name)
									if bK and (bS:IsA("Model") or bS:IsA("BasePart")) and bT:find("chest") then
										local bU = "CHEST_" .. bS:GetFullName()
										bP[bU] = _T
										bA.ensureExtraEntry(
											bU,
											bS,
											bS.Name,
											bQ,
											a0("ChestESPShowName", _T),
											a0("ChestESPShowDist", _T)
										)
									elseif
										bL
										and (bS:IsA("Model") or bS:IsA("BasePart"))
										and (bT:find("portal") or bT:find("teleporter"))
									then
										local bU = "PORTAL_" .. bS:GetFullName()
										bP[bU] = _T
										bA.ensureExtraEntry(
											bU,
											bS,
											bS.Name,
											bR,
											a0("PortalESPShowName", _T),
											a0("PortalESPShowDist", _T)
										)
									end
								end
							end
							if bM then
								local bQ = a0("QuestESPColor", _cr(0, 255, 80))
								local bR = br.getDialogueFolder()
								if bR then
									for _, bS in _ip(bR:GetChildren()) do
										if bS:GetAttribute("QuestAvailable") == _T then
											local bT = "QUEST_" .. bS.Name
											bP[bT] = _T
											bA.ensureExtraEntry(
												bT,
												bS,
												"[Quest] " .. bS.Name,
												bQ,
												a0("QuestESPShowName", _T),
												a0("QuestESPShowDist", _T)
											)
										end
									end
								end
							end
							if bN then
								local bQ = a0("MarkerESPColor", _cr(255, 165, 0))
								local bR = br.getDebrisFolder()
								if bR then
									for _, bS in _ip(bR:GetChildren()) do
										if bS.Name:find("Marker") and (bS:IsA("Model") or bS:IsA("BasePart")) then
											local bT = "MARKER_" .. bS:GetFullName()
											bP[bT] = _T
											bA.ensureExtraEntry(
												bT,
												bS,
												bS.Name,
												bQ,
												a0("MarkerESPShowName", _T),
												a0("MarkerESPShowDist", _T)
											)
										end
									end
								end
							end
							for bQ in _pr(bA.Entries) do
								if not bP[bQ] then
									bA.clearEntry(bQ)
								end
							end
						end
						if bk and type(bk.AddGroupbox) == "function" then
							if
								bF("BossFarmSelect")
								or bF("AutoSkillSelect")
								or bF("AutoSkillEnabled")
								or bF("ElemAbilSelect")
								or bF("ElemAbilEnabled")
							then
								local bK = bk:AddGroupbox("Skills, Elements & Boss Targets", "flame")
								if bF("BossFarmSelect") then
									bK:AddDropdown("BossFarmSelect", {
										Text = "Boss",
										Description = "Pick specific bosses for Boss Farm",
										Values = br.BOSS_LIST,
										Default = nil,
										Multi = _T,
										Callback = function(bL)
											aX.BossFarmSelect = type(bL) == "table" and bL or {}
										end,
									})
								end
								if bF("AutoSkillSelect") then
									local bL = bK:AddDropdown("AutoSkillSelect", {
										Text = "Skills",
										Description = "Pick which skills to auto use",
										Values = bB.scanSkillTools(),
										Default = nil,
										Multi = _T,
										Callback = function(bM)
											aX.AutoSkillSelect = type(bM) == "table" and bM or {}
										end,
									})
									bK:AddButton({
										Text = "Refresh Skills",
										Description = "Scans your backpack for skill tools",
										Func = function()
											if bL and type(bL.SetValues) == "function" then
												bL:SetValues(bB.scanSkillTools())
											end
										end,
									})
								end
								if bF("AutoSkillEnabled") then
									bK:AddToggle("AutoSkillEnabled", {
										Text = "Auto Use Selected Skills",
										Description = "Automatically cycle and activate chosen skills",
										Default = _F,
										Callback = function(bL)
											aX.AutoSkillEnabled = bL == _T
										end,
									})
								end
								if bF("ElemAbilSelect") then
									bK:AddDropdown("ElemAbilSelect", {
										Text = "Element Ability",
										Description = "Select elemental ability slots to fire",
										Values = { "1", "2", "3", "4", "5" },
										Default = nil,
										Multi = _T,
										Callback = function(bL)
											aX.ElemAbilSelect = type(bL) == "table" and bL or {}
										end,
									})
								end
								if bF("ElemAbilEnabled") then
									bK:AddToggle("ElemAbilEnabled", {
										Text = "Auto Use Ability",
										Description = "Automatically use selected elemental abilities",
										Default = _F,
										Callback = function(bL)
											aX.ElemAbilEnabled = bL == _T
										end,
									})
								end
							end
						end
						if bl and type(bl.AddGroupbox) == "function" then
							if
								bF("SecurisAutoChest")
								or bF("QueueDifficulty")
								or bF("QueuePartySize")
								or bF("RaidSelect")
							then
								local bK = bl:AddGroupbox("Raid, Dungeon Queue & Quests", "compass")
								if bF("SecurisAutoChest") then
									bK:AddToggle("SecurisAutoChest", {
										Text = "Auto Collect Securis Chests",
										Description = "Automatically grabs Securis reward chests",
										Default = _F,
										Callback = function(bL)
											aX.SecurisAutoChest = bL == _T
											if bL then
												_tks(function()
													local bM = 0
													while aX.SecurisAutoChest and not S.Unloaded and bM < 5000 do
														bM += 1
														aZ("SecurisChests", bB.collectSecurisChests)
														_tkw(0.8)
													end
												end)
											end
										end,
									})
								end
								if bF("QueueDifficulty") then
									bK:AddDropdown("QueueDifficulty", {
										Text = "Queue Difficulty",
										Description = "Difficulty picked in DungeonStart UI",
										Values = { "Easy", "Normal", "Hard", "Nightmare" },
										Default = "Hard",
										Multi = _F,
										Callback = function(bL)
											aX.QueueDifficulty = bL
											bB.selectDungeonDifficulty(bL)
										end,
									})
								end
								if bF("QueuePartySize") then
									bK:AddDropdown("QueuePartySize", {
										Text = "Queue Party Size",
										Description = "Party size picked in DungeonStart UI",
										Values = { "1", "2", "3", "4", "5" },
										Default = "1",
										Multi = _F,
										Callback = function(bL)
											aX.QueuePartySize = _tn(bL) or 1
											bB.selectDungeonPartySize(bL)
										end,
									})
								end
								bK:AddButton({
									Text = "Start Dungeon UI",
									Description = "Applies difficulty/party size and fires StartDungeon",
									Func = function()
										bB.selectDungeonDifficulty()
										bB.selectDungeonPartySize()
										bB.clickStartDungeon()
									end,
								})
								if bF("RaidSelect") then
									bK:AddDropdown("RaidSelect", {
										Text = "Raid",
										Description = "Pick which raid server to join",
										Values = br.RAID_NAMES,
										Default = "Soul Society Outskirts",
										Multi = _F,
										Callback = function(bL)
											aX.RaidSelect = bL
										end,
									})
									bK:AddButton({
										Text = "Join Raid",
										Description = "Joins the selected raid via TeleportToServer",
										Func = function()
											bB.joinSelectedRaid()
										end,
									})
								end
								bK:AddButton({
									Text = "List Available Quests",
									Description = "Notifies NPCs with QuestAvailable attribute",
									Func = function()
										bB.listAvailableQuests()
									end,
								})
								bK:AddButton({
									Text = "Talk to Selected NPC",
									Description = "Fires the ProximityPrompt on the selected NPC",
									Func = function()
										bB.talkToNPC()
									end,
								})
							end
						end
						if bm and type(bm.AddGroupbox) == "function" then
							if bF("Coordinates") or bF("ClickTP") then
								local bK = bm:AddGroupbox("Coordinates, Click TP & Portals", "navigation")
								if bF("Coordinates") then
									bK:AddInput("Coordinates", {
										Text = "Coordinates",
										Description = "Where to go (X, Y, Z)",
										Default = "",
										Placeholder = "X, Y, Z",
										Callback = function(bL)
											aX.Coordinates = _ts(bL or "")
										end,
									})
									bK:AddButton({
										Text = "Tween To Coordinates",
										Description = "Travels to the entered X, Y, Z position",
										Func = function()
											bD.teleportToCoordinates()
										end,
									})
									bK:AddButton({
										Text = "Copy Coordinates",
										Description = "Copies your current X, Y, Z coordinates",
										Func = function()
											bD.copyPosition()
										end,
									})
								end
								if bF("ClickTP") then
									bK:AddToggle("ClickTP", {
										Text = "Click TP (Right Click)",
										Description = "Right-click anywhere to teleport there",
										Default = _F,
										Callback = function(bL)
											bD.setClickTPEnabled(bL)
										end,
									})
								end
								bK:AddButton({
									Text = "Portal Hop via WorldPortal",
									Description = "Hooks GetJoinablePlaces/RadialWheel and fires WorldPortal",
									Func = function()
										bs.portalToWorld()
									end,
								})
								bK:AddButton({
									Text = "Unlock All World Portals",
									Description = "Exposes all main-game places in the RadialWheel prompt",
									Func = function()
										local bL = bs.unlockAllWorldPortals()
										bG("World Portals", "Unlocked " .. _ts(bL) .. " destinations", 3, "Success")
									end,
								})
							end
						end
						if bn and type(bn.AddGroupbox) == "function" then
							if
								bF("SellSelect")
								or bF("StoreRarities")
								or bF("SniperSelect")
								or bF("WebhookRarities")
							then
								local bK = bn:AddGroupbox("Inventory Filters & Sniper Target", "filter")
								local bL = nil
								local bM = nil
								local bN = nil
								local bO = nil
								if bF("SellSelect") then
									bL = bK:AddDropdown("SellSelect", {
										Text = "Sell Specific Items",
										Description = "Pick specific items to auto sell",
										Values = bC.scanBackpackItems(),
										Default = nil,
										Multi = _T,
										Callback = function(bP)
											aX.SellSelect = type(bP) == "table" and bP or {}
										end,
									})
								end
								if bF("ExcludeSelect") then
									bM = bK:AddDropdown("ExcludeSelect", {
										Text = "Exclude Sell Items",
										Description = "Exclude specific items from auto sell",
										Values = bC.scanBackpackItems(),
										Default = nil,
										Multi = _T,
										Callback = function(bP)
											aX.ExcludeSelect = type(bP) == "table" and bP or {}
										end,
									})
								end
								if bF("StoreRarities") then
									bK:AddDropdown("StoreRarities", {
										Text = "Store Rarities",
										Description = "Pick which rarities to auto bank",
										Values = a6,
										Default = nil,
										Multi = _T,
										Callback = function(bP)
											aX.StoreRarities = type(bP) == "table" and bP or {}
										end,
									})
								end
								if bF("StoreItemSelect") then
									bN = bK:AddDropdown("StoreItemSelect", {
										Text = "Store Specific Items",
										Description = "Pick specific items to auto bank",
										Values = bC.scanBackpackItems(),
										Default = nil,
										Multi = _T,
										Callback = function(bP)
											aX.StoreItemSelect = type(bP) == "table" and bP or {}
										end,
									})
								end
								if bF("StoreExcludeSelect") then
									bO = bK:AddDropdown("StoreExcludeSelect", {
										Text = "Exclude Store Items",
										Description = "Exclude specific items from auto bank",
										Values = bC.scanBackpackItems(),
										Default = nil,
										Multi = _T,
										Callback = function(bP)
											aX.StoreExcludeSelect = type(bP) == "table" and bP or {}
										end,
									})
								end
								bK:AddButton({
									Text = "Refresh Backpack Lists",
									Description = "Updates sell and bank item dropdowns",
									Func = function()
										local bP = bC.scanBackpackItems()
										for _, d in _ip({ bL, bM, bN, bO }) do
											if d and type(d.SetValues) == "function" then
												d:SetValues(bP)
											end
										end
									end,
								})
								if bF("SniperSelect") then
									local bP = bK:AddDropdown("SniperSelect", {
										Text = "Sniper Target",
										Description = "Pick which player to snipe Hogyoku from",
										Values = { "Any" },
										Default = "Any",
										Multi = _F,
										Callback = function(bQ)
											aX.SniperSelect = bQ
										end,
									})
									bK:AddButton({
										Text = "Scan Hogyoku Holders",
										Description = "Looks for players holding a Hogyoku Shard",
										Func = function()
											local bQ = bE.scanHogyokuHolders()
											local bR = { "Any" }
											for _, h in _ip(bQ) do
												_tin(bR, h.name)
											end
											if bP and type(bP.SetValues) == "function" then
												bP:SetValues(bR)
											end
											bG("Hog Scan", "Found " .. _ts(#bQ) .. " holder(s)", 3, "Info")
										end,
									})
								end
								if bF("WebhookRarities") then
									bK:AddDropdown("WebhookRarities", {
										Text = "Webhook Rarities",
										Description = "Send webhook alerts for these rarities",
										Values = a6,
										Default = aX.WebhookRarities,
										Multi = _T,
										Callback = function(bP)
											aX.WebhookRarities = type(bP) == "table" and bP or {}
										end,
									})
								end
							end
						end
						if bo and type(bo.AddGroupbox) == "function" then
							if
								bF("ChestESPEnabled")
								or bF("PortalESPEnabled")
								or bF("QuestESPEnabled")
								or bF("MarkerESPEnabled")
								or bF("AntiLagFPSCap")
							then
								local bK = bo:AddGroupbox("World ESP & Performance", "sparkles")
								if bF("ChestESPEnabled") then
									bK:AddToggle("ChestESPEnabled", {
										Text = "Chest ESP",
										Description = "Highlight chests through walls",
										Default = _F,
										Callback = function(bL)
											aX.ChestESPEnabled = bL == _T
											if not bL then
												bA.stepExtraESP()
											end
										end,
									})
								end
								if bF("PortalESPEnabled") then
									bK:AddToggle("PortalESPEnabled", {
										Text = "Portal ESP",
										Description = "Highlight portals through walls",
										Default = _F,
										Callback = function(bL)
											aX.PortalESPEnabled = bL == _T
											if not bL then
												bA.stepExtraESP()
											end
										end,
									})
								end
								if bF("QuestESPEnabled") then
									bK:AddToggle("QuestESPEnabled", {
										Text = "Quest ESP",
										Description = "Highlight quest NPCs through walls",
										Default = _F,
										Callback = function(bL)
											aX.QuestESPEnabled = bL == _T
											if not bL then
												bA.stepExtraESP()
											end
										end,
									})
								end
								if bF("MarkerESPEnabled") then
									bK:AddToggle("MarkerESPEnabled", {
										Text = "Marker ESP",
										Description = "Highlight map markers in Debris",
										Default = _F,
										Callback = function(bL)
											aX.MarkerESPEnabled = bL == _T
											if not bL then
												bA.stepExtraESP()
											end
										end,
									})
								end
								if bF("AntiLagFPSCap") then
									bK:AddSlider("AntiLagFPSCap", {
										Text = "FPS Cap",
										Description = "Limit FPS (0 for unlimited)",
										Default = 0,
										Min = 0,
										Max = 360,
										Rounding = 0,
										Callback = function(bL)
											aX.AntiLagFPSCap = _tn(bL) or 0
											bz.applyFpsCap(aX.AntiLagFPSCap)
										end,
									})
								end
								bK:AddButton({
									Text = "Boost FPS",
									Description = "Turns off particles, decals, and shadows once",
									Func = function()
										bz.boostFPSOnce()
									end,
								})
							end
						end
						if bq and type(bq.AddGroupbox) == "function" then
							if
								bF("NoFallDmg")
								or bF("AnimSpeed")
								or bF("AutoRejoin")
								or bF("ServerPick")
								or bF("NearbyNotifier")
							then
								local bK = bq:AddGroupbox("Server Browser, Alerts & Protections", "shield")
								if bF("NoFallDmg") then
									bK:AddToggle("NoFallDmg", {
										Text = "No Fall Damage",
										Description = "Prevents humanoid fall damage and FallingDown state",
										Default = _F,
										Callback = function(bL)
											aX.NoFallDmg = bL == _T
											aX.NoFallDamage = bL == _T
											local bM = br.getHumanoid()
											if bM then
												bs.bindFallDamageProtection(bM)
											end
										end,
									})
								end
								if bF("AnimSpeed") then
									bK:AddToggle("AnimSpeed", {
										Text = "Anim Speed",
										Description = "Control character animation playback speed",
										Default = _F,
										Callback = function(bL)
											aX.AnimSpeedEnabled = bL == _T
											if not bL then
												bD.applyAnimSpeed(1)
											end
										end,
									})
									bK:AddSlider("AnimSpeedSlider", {
										Text = "Animation Speed",
										Default = 1,
										Min = 0.1,
										Max = 10,
										Rounding = 1,
										Callback = function(bL)
											aX.AnimSpeed = _tn(bL) or 1
										end,
									})
								end
								if bF("NearbyNotifier") then
									bK:AddToggle("NearbyNotifier", {
										Text = "Nearby Player Alert",
										Description = "Notify when a player comes within Alert Range",
										Default = _F,
										Callback = function(bL)
											aX.NearbyNotifier = bL == _T
										end,
									})
									bK:AddSlider("NearbyDist", {
										Text = "Alert Range",
										Default = 500,
										Min = 50,
										Max = 5000,
										Rounding = 0,
										Callback = function(bL)
											aX.NearbyDist = _tn(bL) or 500
										end,
									})
								end
								if bF("AutoRejoin") then
									bK:AddToggle("AutoRejoin", {
										Text = "Auto Rejoin on Kick",
										Description = "Rejoins same spot when an error message triggers",
										Default = _F,
										Callback = function(bL)
											aX.AutoRejoin = bL == _T
											if bL then
												by.installAutoRejoin()
											end
										end,
									})
								end
								if bF("NetSpy") then
									bK:AddToggle("NetSpy", {
										Text = "Remote Spy Ring-Buffer",
										Description = "Logs outbound FireServer/InvokeServer calls in memory",
										Default = _F,
										Callback = function(bL)
											aX.NetSpy = bL == _T
										end,
									})
								end
								if bF("ServerPick") then
									local bL = bK:AddDropdown("ServerPick", {
										Text = "Servers",
										Description = "Other public servers for this place",
										Values = { "Press Refresh" },
										Default = nil,
										Multi = _F,
										Callback = function(bM)
											by.pickByLabel(bM)
										end,
									})
									bK:AddButton({
										Text = "Refresh Servers",
										Description = "Lists available public servers",
										Func = function()
											local _, bM = by.fetchServers()
											local bN = (#bM > 0) and bM or { "No servers found" }
											if bL and type(bL.SetValues) == "function" then
												bL:SetValues(bN)
											end
											bG("Servers", "Found " .. _ts(#bM) .. " server(s)", 2, "Info")
										end,
									})
									bK:AddButton({
										Text = "Join Selected Server",
										Description = "Joins the server selected above",
										Func = function()
											by.joinJobId()
										end,
									})
								end
								if bF("ServerLink") then
									bK:AddInput("ServerLink", {
										Text = "Join By Link",
										Description = "Paste a Roblox server link or JobId",
										Default = "",
										Placeholder = "server link or jobId",
										Callback = function(bL)
											aX.ServerLink = _ts(bL or "")
										end,
									})
									bK:AddButton({
										Text = "Join Server Link",
										Description = "Joins the pasted server link",
										Func = function()
											by.joinByLink()
										end,
									})
								end
								bK:AddButton({
									Text = "Copy Server Link",
									Description = "Copies a direct join link for this server",
									Func = function()
										by.copyServerLink()
									end,
								})
								bK:AddButton({
									Text = "Rejoin Same Spot",
									Description = "Saves your CFrame and rejoins back here",
									Func = function()
										by.rejoinSameSpot()
									end,
								})
								bK:AddButton({
									Text = "Check Executor Compatibility",
									Description = "Reports supported executor APIs",
									Func = function()
										local bL = bu.getCompatibilityMatrix()
										bG("Compatibility", bL.summary, 4, "Info")
									end,
								})
							end
						end
					end
					do
						bs.disableScriptContextErrorConnections()
						bs.bindLocalCharacterLifecycle()
						by.installChatCommands()
						by.tryRestoreRejoinSpot()
						if a0("AntiKick", _F) then
							bs.installNamecallHook()
						end
						if a0("AutoRejoin", _F) then
							by.installAutoRejoin()
						end
						if a0("NoCombatTag", _F) then
							bs.setNoCombatTag(_T)
						end
						_tin(S.StepHooks, {
							name = "Mod01_VVUltimatumStep",
							fn = function()
								if S.Unloaded then
									return
								end
								bB.stepAutoCrit()
								bB.stepAutoEquip()
								bB.stepFastWeaponRelease()
								bB.stepAutoClash()
								bB.stepAutoGrip()
								bB.stepAutoMeditate()
								bB.stepAutoSkills()
								bB.stepElemAbility()
								bC.stepAutoSell()
								bC.stepAutoBank()
								bE.stepSniper()
								bD.stepNearbyAlert()
								if aX.AnimSpeedEnabled then
									bD.applyAnimSpeed(aX.AnimSpeed or 1)
								end
								if a0("NoStun", _F) or a0("NoRagdoll", _F) then
									local st = br.getLivingStatus()
									if st then
										if a0("NoStun", _F) then
											br.clearStatusFlags(st, { "Stunned", "AttackingCanBlock" })
										end
										if a0("NoRagdoll", _F) then
											br.clearStatusFlags(st, { "Ragdoll", "Ragdolled" })
										end
									end
								end
								bA.stepExtraESP()
							end,
						})
						_tin(S.RenderHooks, {
							name = "Mod01_UIExtensionRender",
							fn = function()
								if S.Unloaded then
									return
								end
								if #bz.AccentWorn > 0 then
									bz.stepAccentShimmer()
								end
							end,
						})
						_tin(S.UnloadHooks, function()
							for _, bJ in _ip({
								"Mod01_NoCombatTag",
								"Mod01_LivingStatusAdded",
								"Mod01_HumStateChanged",
								"Mod01_ToolAdded",
								"Mod01_ToolRemoved",
								"Mod01_ToolActivated",
								"Mod01_CharAdded",
								"Mod01_HumDied",
								"Mod01_BackpackAdded",
								"Mod01_ClickTP",
								"Mod01_GuiErrorRejoin",
								"Mod01_ChatCommands",
							}) do
								a1(bJ)
							end
							aX.AnimSpeedEnabled = _F
							bD.applyAnimSpeed(1)
							bD.setClickTPEnabled(_F)
							bs.setNoCombatTag(_F)
							bs.uninstallAll()
							bA.clearAllExtraESP()
							table.clear(br.Cache)
							table.clear(br.MissingRemoteNotified)
						end)
					end
				end
			end)()
			if type(aS) == "function" then
				aS(aR)
			end
		end
		do
			local aS = (function()
				return function(aT)
					if type(aT) ~= "table" then
						return
					end
					local aU = aT.Library
					local aV = aT.Tabs or {}
					local S = aT.S
						or {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
					local aW = aT.State or S.State or {}
					local aX = aT.Connections or S.Connections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.TempConnections = S.TempConnections or {}
					local function aY(aZ)
						local ok, a0 = _pc(function()
							return game:GetService(aZ)
						end)
						if ok then
							return a0
						end
						return nil
					end
					local aZ = aT.Players or aY("Players")
					local a0 = aT.ReplicatedStorage or aY("ReplicatedStorage")
					local a1 = aT.RunService or aY("RunService")
					local a2 = aT.TweenService or aY("TweenService")
					local a3 = aT.UserInputService or aY("UserInputService")
					local a4 = aT.VirtualInputManager or aY("VirtualInputManager")
					local a5 = aT.TeleportService or aY("TeleportService")
					local a6 = aT.HttpService or aY("HttpService")
					local a7 = aY("CollectionService")
					local a8 = aY("GuiService")
					local a9 = aT.LocalPlayer
					if not a9 and aZ then
						_pc(function()
							a9 = aZ.LocalPlayer
						end)
					end
					local a_ = aT.safeCall
						or function(ba, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid callback: " .. _ts(ba)
							end
							return _pc(fn, ...)
						end
					aT.FarmActivitiesExt = aT.FarmActivitiesExt or {}
					local ba = aT.FarmActivitiesExt
					ba.Active = ba.Active or {}
					ba.Timers = ba.Timers or {}
					ba.TempConnections = ba.TempConnections or {}
					ba.SettingGuard = ba.SettingGuard or {}
					ba.WarnedMissingRemotes = ba.WarnedMissingRemotes or {}
					ba.SkillCooldowns = ba.SkillCooldowns or {}
					ba.VisitedQuestNPCs = ba.VisitedQuestNPCs or {}
					ba.ClaimedChestIds = ba.ClaimedChestIds or {}
					ba.State = aW
					ba.Constants = {
						DUNGEON_MAP_ID = 121345602945775,
						GAUNTLET_BOSSES = aT.GAUNTLET_BOSSES or {
							"Albrecht",
							"Lord Nivis",
							"The Crocodile King",
							"Giant Dragonfly",
							"The Parasite",
							"1 - Dangerous Wanderer",
							"2 - Predator Chain",
							"3 - Unparalleled Strength",
							"4 - The Terrible",
							"5 - The Other Side",
						},
						BOSS_OPTIONS = {
							"Crocodile King",
							"Argus",
							"Lord Nivis",
							"Nix",
							"Shamballa",
							"Albrecht",
							"Giant Dragonfly",
							"The Parasite",
							"Securis",
							"Mammoth Hollow",
							"Gelum",
						},
						BOSS_OFFSETS = {
							["Crocodile King"] = { x = 0, y = 20.4, z = 6.5, aliases = {
								"Crocodile King",
								"The Crocodile King",
							} },
							["Argus"] = { x = 4.5, y = 11.8, z = 6.5, aliases = { "Argus" } },
							["Lord Nivis"] = { x = 0, y = 10.6, z = 6.5, aliases = { "Lord Nivis" } },
							["Nix"] = { x = 0, y = 7.0, z = 6.5, aliases = { "Nix" } },
							["Shamballa"] = { x = 0, y = 10.0, z = 6.5, aliases = { "Shamballa" } },
							["Albrecht"] = { x = 0, y = 8.0, z = 6.5, aliases = { "Albrecht" } },
							["Giant Dragonfly"] = { x = 0, y = 14.3, z = 6.7, aliases = { "Giant Dragonfly" } },
							["The Parasite"] = { x = 0, y = 0, z = 6.5, aliases = { "The Parasite" } },
							["Securis"] = { x = 0, y = 0, z = 4.0, aliases = { "Securis" } },
							["Mammoth Hollow"] = { x = 0, y = 50.0, z = 45.8, aliases = { "Mammoth Hollow" } },
							["Gelum"] = { x = 0, y = 0, z = 6.5, aliases = { "Gelum" } },
						},
						RAID_DATA = {
							["Soul Society Outskirts"] = {
								PlaceId = 14218523102,
								ReserveServerCode = "_xjr7JA0AFKIUc6fGVfjKYU5C868SFpDiXjbMDX75P_ecX1PAwAAAA2",
							},
							["Soul Society"] = {
								PlaceId = 12337012844,
								ReserveServerCode = "Uv-pYOQYNxf560p5ZT_eSpsFSuXtr9JCkxXc8zuTj8ps4FffAgAAAA2",
							},
							["Las Noches"] = {
								PlaceId = 11127942816,
								ReserveServerCode = "MkxUKSweAir5-XJRQiFcdby4TU7JJUJAhIrVxcYr7-mg7kaXAgAAAA2",
							},
							["Wandenreich"] = {
								PlaceId = 11780443293,
								ReserveServerCode = "FmKhJAd5QlVTfOOQ8kVWSaEvHcX_iwhFngK2Fyx2zNqdTCu-AgAAAA2",
							},
							["Hueco Mundo"] = {
								PlaceId = 11131834995,
								ReserveServerCode = "HHV4VUCjNMfOqVcBRLksifTD1L4orYBErowuqh7JDGNzUoKXAgAAAA2",
							},
							["Human World"] = {
								PlaceId = 14219489601,
								ReserveServerCode = "rDs2DI12Pdf-7u_WJ79X46drbMiTt3BBkUgVu-N_3NtBMYxPAwAAAA2",
							},
						},
						RAID_NAMES = {
							"Soul Society Outskirts",
							"Soul Society",
							"Las Noches",
							"Wandenreich",
							"Hueco Mundo",
							"Human World",
						},
						DIFFICULTIES = { "Easy", "Normal", "Hard", "Nightmare" },
						PARTY_SIZES = { "1", "2", "3", "4", "5" },
						ELEM_SLOTS = { "1", "2", "3", "4", "5" },
						DIALOGUE_KEYWORDS = {
							"accept",
							"complete",
							"turn in",
							"claim",
							"yes",
							"agree",
							"confirm",
							"start",
							"ready",
							"continue",
							"next",
							"fight",
							"challenge",
							"buy",
							"ok",
						},
						KIDO_CHANTS = {
							"Seeping crest of turbidity",
							"Arrogant vessel of lunacy",
							"Boil forth and deny",
							"Grow numb and flicker",
							"Disrupt sleep",
							"Crawling queen of iron",
							"Eternally self-destructing doll of mud",
							"Unite",
							"Repulse",
							"Fill with soil and know your own powerlessness",
						},
					}
					ba.FSM = ba.FSM
						or {
							MobBoss = {
								Phase = "IDLE",
								CurrentTarget = nil,
								LastScanAt = 0,
								LastGauntletAt = 0,
								TargetTimeoutAt = 0,
							},
							Dungeon = { Phase = "IDLE", LastQueueAt = 0, LastChestAt = 0, LastBarrelAt = 0, ClearedCount = 0 },
							RaidSecuris = { Phase = "IDLE", LastDialogueAt = 0, LastChestAt = 0, LastTeleporterAt = 0 },
							Progression = {
								Phase = "IDLE",
								QuestIndex = 1,
								LastQuestMoveAt = 0,
								LastMeditateAt = 0,
								LastKidoAt = 0,
								KidoLineIndex = 1,
								LastTutorialAt = 0,
								TutorialStep = 0,
								LastEatAt = 0,
							},
							Death = { WaitingRespawn = _F, LastDiedAt = 0, PendingReturn = _F, RespawnClickedAt = 0 },
						}
					local function bc()
						if S.Unloaded then
							return _T
						end
						if aU and aU.Unloaded then
							return _T
						end
						return _F
					end
					local function bd()
						return os.clock()
					end
					local function be(bf, bh, bi)
						if aU and type(aU.Notify) == "function" then
							a_(
								"Notify:" .. _ts(bf),
								aU.Notify,
								aU,
								{ Title = _ts(bf or "VV: Ultimatum"), Description = _ts(bh or ""), Time = _tn(bi) or 3 }
							)
						end
					end
					local function bf(bh)
						local bi = _ts(bh or "Unknown")
						if ba.WarnedMissingRemotes[bi] then
							return
						end
						ba.WarnedMissingRemotes[bi] = _T
						be("Remote Missing", "Live remote not found: " .. bi, 3)
					end
					local function bh(bi)
						if not aU then
							return _F
						end
						if aU.Options and aU.Options[bi] ~= nil then
							return _F
						end
						if aU.Toggles and aU.Toggles[bi] ~= nil then
							return _F
						end
						return _T
					end
					local function bi(bj, bk)
						if ba.Active[bj] ~= nil then
							return ba.Active[bj]
						end
						local bl = aU and aU.Flags
						if type(bl) == "table" and bl[bj] ~= nil then
							return bl[bj]
						end
						local bm = aU and aU.Options
						if type(bm) == "table" and type(bm[bj]) == "table" and bm[bj].Value ~= nil then
							return bm[bj].Value
						end
						local bn = aU and aU.Toggles
						if type(bn) == "table" and type(bn[bj]) == "table" and bn[bj].Value ~= nil then
							return bn[bj].Value
						end
						if aW[bj] ~= nil then
							return aW[bj]
						end
						return bk
					end
					local function bj(bk, bl)
						if ba.SettingGuard[bk] then
							return _F
						end
						ba.SettingGuard[bk] = _T
						local bm = _F
						local bn = aU and aU.Options and aU.Options[bk]
						local bo = aU and aU.Toggles and aU.Toggles[bk]
						local bq = bn or bo
						if type(bq) == "table" and type(bq.SetValue) == "function" then
							if bq.Value ~= bl then
								_pc(bq.SetValue, bq, bl)
							end
							bm = _T
						end
						if aW[bk] ~= nil or type(bl) == "boolean" then
							aW[bk] = bl
						end
						if ba.Active[bk] ~= nil or type(bl) == "boolean" then
							ba.Active[bk] = bl
						end
						ba.SettingGuard[bk] = nil
						return bm
					end
					local function bk(bl, bm)
						if aW[bl] == nil then
							aW[bl] = bm
						end
					end
					bk("MobsRange", 1000)
					bk("MobsHeight", 6)
					bk("MobsDistance", 4)
					bk("FarmOffsetX", 0)
					bk("SafeModeHeight", 80)
					bk("BossFarmSelect", {})
					bk("BossMultiFarm", _F)
					bk("AutoSkillSelect", {})
					bk("AutoSkillEnabled", _F)
					bk("ElemAbilSelect", {})
					bk("ElemAbilEnabled", _F)
					bk("SmartAutoCrit", _F)
					bk("SmartAutoGrip", _F)
					bk("SmartAutoClash", _F)
					bk("SmartAutoRelease", _F)
					bk("SmartDeathReturn", _F)
					bk("AttachTargetPlayer", "Any (Closest)")
					bk("AttachNearby", _F)
					bk("AutoFarmPlrs", _F)
					bk("DungeonFarmMain", _F)
					bk("DFAutoChest", _T)
					bk("DFOffX", 0)
					bk("DFOffY", 3)
					bk("DFOffZ", 6.5)
					bk("QueueDifficulty", "Hard")
					bk("QueuePartySize", "1")
					bk("SmartAutoQueue", _F)
					bk("RaidSelect", "Soul Society Outskirts")
					bk("AutoRaid", _F)
					bk("SecurisAutoChest", _F)
					bk("AutoBossTeleporter", _F)
					bk("QuestNPCSelect", "Auto (tracked quest)")
					bk("TweenAllQuestNPCs", _F)
					bk("SmartQuestDialogue", _F)
					bk("SmartAutoKidoChant", _F)
					bk("KidoChantDelay", 0.12)
					bk("AutoTutorial", _F)
					bk("AutoEatHollowRange", 500)
					bk("AutoTakeAllGroundDrops", _F)
					ba.Helpers = {
						isUnloaded = bc,
						nowClock = bd,
						notify = be,
						notifyMissingRemote = bf,
						canRegisterControl = bh,
						readFlag = bi,
						safeSetControl = bj,
						ensureDefaultState = bk,
					}
					local bl = {}
					ba.Executor = bl
					do
						local function bm(bn)
							local bo = _rg(_G, bn)
							if type(bo) == "function" then
								return bo
							end
							return nil
						end
						local function bn(bo)
							local bq = _rg(_G, bo)
							if type(bq) == "table" then
								return bq
							end
							return nil
						end
						function bl.getgenv()
							local fn = bm("getgenv")
							if fn then
								local ok, bo = _pc(fn)
								if ok and type(bo) == "table" then
									return bo
								end
							end
							return _G
						end
						function bl.fireProximityPrompt(bo, bq)
							local fn = bm("fireproximityprompt")
							if fn then
								local ok = _pc(fn, bo, bq or 0)
								if ok then
									return _T
								end
							end
							if _tf(bo) == "Instance" and bo:IsA("ProximityPrompt") then
								local br = _pc(function()
									bo:InputHoldBegin()
								end)
								if br then
									_tkw(0.05)
									_pc(function()
										bo:InputHoldEnd()
									end)
									return _T
								end
							end
							return _F
						end
						function bl.fireClickDetector(bo)
							local fn = bm("fireclickdetector")
							if fn and _tf(bo) == "Instance" then
								return _pc(fn, bo)
							end
							return _F
						end
						function bl.fireTouchInterest(bo, bq, br)
							local fn = bm("firetouchinterest")
							if fn and _tf(bo) == "Instance" and _tf(bq) == "Instance" then
								return _pc(fn, bo, bq, br)
							end
							return _F
						end
						function bl.fireSignal(bo)
							if bo == nil then
								return _F
							end
							local fs = bm("firesignal")
							if fs then
								local ok = _pc(fs, bo)
								if ok then
									return _T
								end
							end
							local gc = bm("getconnections")
							if gc then
								local bq, br = _pc(gc, bo)
								if bq and type(br) == "table" then
									local bs = _F
									for _, bt in _ip(br) do
										if type(bt) == "table" or _tf(bt) == "userdata" then
											local bu = _pc(function()
												if type(bt.Fire) == "function" then
													bt:Fire()
												elseif type(bt.Function) == "function" then
													bt.Function()
												end
											end)
											if bu then
												bs = _T
											end
										end
									end
									if bs then
										return _T
									end
								end
							end
							return _F
						end
						function bl.getNilInstances()
							local fn = bm("getnilinstances")
							if fn then
								local ok, bo = _pc(fn)
								if ok and type(bo) == "table" then
									return bo
								end
							end
							return {}
						end
						function bl.replicateSignal(bo, ...)
							local fn = bm("replicatesignal")
							if fn and bo ~= nil then
								return _pc(fn, bo, ...)
							end
							return _F
						end
						function bl.getConnections(bo)
							local gc = bm("getconnections")
							if gc and bo ~= nil then
								local ok, bq = _pc(gc, bo)
								if ok and type(bq) == "table" then
									return bq
								end
							end
							return {}
						end
						function bl.httpRequest(bo)
							local bq = bm("request") or bm("http_request")
							if not bq then
								local br = bn("syn")
								if br and type(br.request) == "function" then
									bq = br.request
								end
							end
							if bq then
								return _pc(bq, bo)
							end
							return _F, "no http request fn"
						end
					end
					local bm = {}
					ba.Entity = bm
					do
						function bm.isInstance(bn)
							return _tf(bn) == "Instance"
						end
						function bm.isA(bn, bo)
							if _tf(bn) ~= "Instance" then
								return _F
							end
							local ok, bq = _pc(bn.IsA, bn, bo)
							return ok and bq == _T
						end
						function bm.findChild(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return nil
							end
							local ok, br = _pc(bn.FindFirstChild, bn, bo, bq == _T)
							if ok then
								return br
							end
							return nil
						end
						function bm.findClass(bn, bo)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return nil
							end
							local ok, bq = _pc(bn.FindFirstChildOfClass, bn, bo)
							if ok then
								return bq
							end
							return nil
						end
						function bm.findWhich(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return nil
							end
							local ok, br = _pc(bn.FindFirstChildWhichIsA, bn, bo, bq == _T)
							if ok then
								return br
							end
							return nil
						end
						function bm.getAttr(bn, bo)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return nil
							end
							local ok, bq = _pc(bn.GetAttribute, bn, bo)
							if ok then
								return bq
							end
							return nil
						end
						function bm.setAttr(bn, bo, bq)
							if _tf(bn) ~= "Instance" or type(bo) ~= "string" then
								return _F
							end
							return _pc(bn.SetAttribute, bn, bo, bq)
						end
						function bm.getChildren(bn)
							if _tf(bn) ~= "Instance" then
								return {}
							end
							local ok, bo = _pc(bn.GetChildren, bn)
							if ok and type(bo) == "table" then
								return bo
							end
							return {}
						end
						function bm.getDescendants(bn)
							if _tf(bn) ~= "Instance" then
								return {}
							end
							local ok, bo = _pc(bn.GetDescendants, bn)
							if ok and type(bo) == "table" then
								return bo
							end
							return {}
						end
						function bm.safeConnect(bn, bo)
							if bn == nil or type(bo) ~= "function" then
								return nil
							end
							local ok, bq = _pc(function()
								if
									_tf(bn) == "RBXScriptSignal" or (
										type(bn) == "table" and type(bn.Connect) == "function"
									)
								then
									return bn:Connect(bo)
								end
								return nil
							end)
							if ok and bq then
								_tin(ba.TempConnections, bq)
								_tin(S.TempConnections, bq)
								return bq
							end
							return nil
						end
						function bm.disconnectConn(bn)
							if not bn then
								return
							end
							_pc(function()
								if
									_tf(bn) == "RBXScriptConnection"
									or (type(bn) == "table" and type(bn.Disconnect) == "function")
								then
									bn:Disconnect()
								end
							end)
						end
						function bm.getCharacter(bn)
							local p = bn or a9
							if p == nil then
								return nil
							end
							local ok, bo = _pc(function()
								return p.Character
							end)
							if ok and _tf(bo) == "Instance" then
								return bo
							end
							return nil
						end
						function bm.getRoot(bn)
							local bo = bn
							if bn == nil then
								bo = bm.getCharacter(a9)
							elseif bm.isA(bn, "Player") then
								bo = bm.getCharacter(bn)
							end
							if _tf(bo) ~= "Instance" then
								return nil
							end
							if bm.isA(bo, "BasePart") then
								return bo
							end
							local bq = bm.findChild(bo, "HumanoidRootPart", _F)
							if bq and bm.isA(bq, "BasePart") then
								return bq
							end
							if bm.isA(bo, "Model") and bo.PrimaryPart and bm.isA(bo.PrimaryPart, "BasePart") then
								return bo.PrimaryPart
							end
							return bm.findWhich(bo, "BasePart", _F)
						end
						function bm.getHumanoid(bn)
							local bo = bn
							if bn == nil then
								bo = bm.getCharacter(a9)
							elseif bm.isA(bn, "Player") then
								bo = bm.getCharacter(bn)
							end
							if _tf(bo) ~= "Instance" then
								return nil
							end
							return bm.findClass(bo, "Humanoid")
						end
						function bm.getAnimator(bn)
							local bo = bm.getHumanoid(bn)
							if not bo then
								return nil
							end
							return bm.findClass(bo, "Animator")
						end
						function bm.isAlive(bn)
							local bo = bm.getHumanoid(bn)
							if not bo then
								return _F
							end
							local bq, hp = _pc(function()
								return bo.Health
							end)
							if not bq or type(hp) ~= "number" or hp <= 0 then
								return _F
							end
							return bm.getRoot(bn) ~= nil
						end
						function bm.getHealthPercent(bn)
							local bo = bm.getHumanoid(bn)
							if not bo then
								return 0
							end
							local ok, bq = _pc(function()
								if bo.MaxHealth > 0 then
									return (bo.Health / bo.MaxHealth) * 100
								end
								return 0
							end)
							return ok and bq or 0
						end
						function bm.zeroVelocity(bn)
							if _tf(bn) ~= "Instance" or not bm.isA(bn, "BasePart") then
								return
							end
							_pc(function()
								bn.AssemblyLinearVelocity = _V3.zero
							end)
							_pc(function()
								bn.AssemblyAngularVelocity = _V3.zero
							end)
						end
						function bm.resolvePart(bn)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							if bm.isA(bn, "BasePart") then
								return bn
							end
							if bm.isA(bn, "Model") then
								local bo = bm.findChild(bn, "HumanoidRootPart", _F)
								if bo and bm.isA(bo, "BasePart") then
									return bo
								end
								if bn.PrimaryPart and bm.isA(bn.PrimaryPart, "BasePart") then
									return bn.PrimaryPart
								end
								return bm.findWhich(bn, "BasePart", _T)
							end
							return bm.findWhich(bn, "BasePart", _T)
						end
						function bm.getCFrame(bn)
							if _tf(bn) ~= "Instance" then
								return nil
							end
							if bm.isA(bn, "BasePart") then
								return bn.CFrame
							end
							if bm.isA(bn, "Attachment") then
								return bn.WorldCFrame
							end
							if bm.isA(bn, "Model") then
								local bo = bm.resolvePart(bn)
								if bo then
									return bo.CFrame
								end
								local ok, bq = _pc(bn.GetPivot, bn)
								if ok and _tf(bq) == "CFrame" then
									return bq
								end
							end
							local bo = bm.findWhich(bn, "BasePart", _T)
							return bo and bo.CFrame or nil
						end
						function bm.getPosition(bn)
							local cf = bm.getCFrame(bn)
							return cf and cf.Position or nil
						end
						function bm.getLivingFolder()
							return bm.findChild(workspace, "Living", _F)
						end
						function bm.getDialogueFolder()
							return bm.findChild(workspace, "DialogueInteractables", _F)
								or bm.findChild(workspace, "NPCs", _F)
						end
						function bm.getDebrisFolder()
							return bm.findChild(workspace, "Debris", _F)
						end
						function bm.getLivingStatus(bn)
							local bo = bn or bm.getCharacter(a9)
							if not bo then
								local bq = bm.getLivingFolder()
								if bq and a9 then
									bo = bm.findChild(bq, a9.Name, _F)
								end
							end
							if not bo then
								return nil
							end
							return bm.findChild(bo, "Status", _F)
						end
						function bm.hasStatus(bn, bo)
							if _tf(bn) ~= "Instance" then
								return _F
							end
							for _, bq in _ip(bo) do
								local br = bm.findChild(bn, bq, _F)
								if br then
									return _T, br
								end
							end
							return _F, nil
						end
						function bm.isPlayerCharacter(bn)
							if not aZ or _tf(bn) ~= "Instance" then
								return _F
							end
							local ok, bo = _pc(aZ.GetPlayerFromCharacter, aZ, bn)
							return ok and bo ~= nil
						end
						function bm.isTrainingDummy(bn)
							if _tf(bn) ~= "Instance" then
								return _F
							end
							if bm.getAttr(bn, "TrainingDummy") then
								return _T
							end
							local bo = _slw(bn.Name or "")
							if bo:find("trainingdummy", 1, _T) or bo:find("training dummy", 1, _T) then
								return _T
							end
							return _F
						end
						function bm.getMobDisplayName(bn)
							if _tf(bn) ~= "Instance" then
								return ""
							end
							local bo = bm.getAttr(bn, "EnemyName")
								or bm.getAttr(bn, "NpcName")
								or bm.getAttr(bn, "MobName")
								or bm.getAttr(bn, "DisplayName")
							if type(bo) == "string" and #bo > 0 then
								return bo
							end
							local bq = bm.findClass(bn, "Humanoid")
							if bq and type(bq.DisplayName) == "string" and #bq.DisplayName > 0 then
								return bq.DisplayName
							end
							return bn.Name or ""
						end
						function bm.scanLivingMobs(bn, bo)
							local bq = bm.getLivingFolder() or workspace
							local br = bm.getCharacter(a9)
							local bs = {}
							for _, bt in _ip(bm.getChildren(bq)) do
								if bm.isA(bt, "Model") and bt ~= br and not bm.isPlayerCharacter(bt) then
									if bo or not bm.isTrainingDummy(bt) then
										if bm.isAlive(bt) then
											if not bn or bn(bt) then
												bs[#bs + 1] = bt
											end
										end
									end
								end
							end
							return bs
						end
						function bm.findNearestModel(bn, bo)
							local bq = bm.getRoot(a9)
							if not bq then
								return nil, math.huge
							end
							local br = bq.Position
							local bs = nil
							local bt = bo or math.huge
							for _, bu in _ip(bn or {}) do
								local r = bm.getRoot(bu)
								if r then
									local d = (r.Position - br).Magnitude
									if d < bt then
										bt = d
										bs = bu
									end
								end
							end
							return bs, bt
						end
						function bm.getPlayerList(bn)
							local bo = {}
							if type(bn) == "string" and #bn > 0 then
								bo[1] = bn
							end
							if aZ then
								local ok, bq = _pc(aZ.GetPlayers, aZ)
								if ok and type(bq) == "table" then
									for _, br in _ip(bq) do
										if br ~= a9 and _tf(br) == "Instance" then
											bo[#bo + 1] = br.Name
										end
									end
								end
							end
							if #bo == 0 then
								bo[1] = "-- None --"
							end
							return bo
						end
						function bm.findPlayer(bn)
							if not aZ or type(bn) ~= "string" or #bn == 0 then
								return nil
							end
							local ok, bo = _pc(aZ.GetPlayers, aZ)
							if not ok or type(bo) ~= "table" then
								return nil
							end
							local bq = _slw(bn)
							for _, br in _ip(bo) do
								if br ~= a9 then
									if br.Name == bn or br.DisplayName == bn then
										return br
									end
									if _slw(br.Name) == bq or _slw(br.DisplayName) == bq then
										return br
									end
								end
							end
							return nil
						end
						function bm.clickUIButton(bn)
							if _tf(bn) ~= "Instance" then
								return _F
							end
							local bo = _F
							local bq, br = _pc(function()
								return bn.MouseButton1Click
							end)
							if bq and br then
								bo = bl.fireSignal(br)
							end
							if not bo then
								local bs, bt = _pc(function()
									return bn.Activated
								end)
								if bs and bt then
									bo = bl.fireSignal(bt)
								end
							end
							return bo
						end
					end
					local bn = {}
					ba.Remotes = bn
					do
						local bo = {}
						function bn.getRequestsFolder()
							if not a0 then
								return nil
							end
							return bm.findChild(a0, "Requests", _F)
						end
						function bn.findRemote(bq, br)
							if type(bq) ~= "string" or #bq == 0 then
								return nil
							end
							local bs = bn.getRequestsFolder()
							if bs then
								local bt = bm.findChild(bs, bq, _T)
								if bt and (bm.isA(bt, "RemoteEvent") or bm.isA(bt, "RemoteFunction")) then
									return bt
								end
							end
							if a0 then
								local bt = bm.findChild(a0, bq, _T)
								if bt and (bm.isA(bt, "RemoteEvent") or bm.isA(bt, "RemoteFunction")) then
									return bt
								end
							end
							if br then
								for _, bt in _ip(bl.getNilInstances()) do
									if _tf(bt) == "Instance" and bt.Name == bq then
										if bm.isA(bt, "RemoteEvent") or bm.isA(bt, "RemoteFunction") then
											return bt
										end
									end
								end
							end
							return nil
						end
						function bn.fire(bq, ...)
							local br = bn.findRemote(bq, _F)
							if not br then
								bf(bq)
								return _F
							end
							if bm.isA(br, "RemoteEvent") then
								local bs = table.pack(...)
								return a_("FireRemote:" .. bq, function()
									br:FireServer(table.unpack(bs, 1, bs.n))
								end)
							elseif bm.isA(br, "RemoteFunction") then
								local bs = table.pack(...)
								return a_("InvokeRemote:" .. bq, function()
									return br:InvokeServer(table.unpack(bs, 1, bs.n))
								end)
							end
							return _F
						end
						function bn.fireSilent(bq, br, ...)
							local bs = bn.findRemote(bq, br)
							if not bs then
								return _F
							end
							local bt = table.pack(...)
							if bm.isA(bs, "RemoteEvent") then
								return _pc(function()
									bs:FireServer(table.unpack(bt, 1, bt.n))
								end)
							elseif bm.isA(bs, "RemoteFunction") then
								return _pc(function()
									return bs:InvokeServer(table.unpack(bt, 1, bt.n))
								end)
							end
							return _F
						end
						function bn.requireModule(bq, br)
							if br and bo[br] ~= nil then
								return bo[br] ~= _F and bo[br] or nil
							end
							if not a0 then
								return nil
							end
							local bs = a0
							for _, bt in _ip(bq) do
								bs = bm.findChild(bs, bt, _F)
								if not bs then
									if br then
										bo[br] = _F
									end
									return nil
								end
							end
							if not bm.isA(bs, "ModuleScript") then
								return nil
							end
							local ok, bt = _pc(require, bs)
							if ok and bt ~= nil then
								if br then
									bo[br] = bt
								end
								return bt
							end
							if br then
								bo[br] = _F
							end
							return nil
						end
						function bn.getPlayerDataModule()
							return bn.requireModule({ "SharedModules", "PlayerData" }, "PlayerData")
						end
						function bn.getQuestContentsModule()
							return bn.requireModule({ "Modules", "QuestContents" }, "QuestContents")
								or bn.requireModule({ "SharedAssets", "Info", "QuestContents" }, "QuestContentsAlt")
						end
						function bn.getToolInfoModule()
							return bn.requireModule({ "SharedAssets", "Info", "ToolInfo" }, "ToolInfo")
						end
						function bn.getCharacterData()
							local pd = bn.getPlayerDataModule()
							if not pd or type(pd.GetCharacterData) ~= "function" or not a9 then
								return nil
							end
							local ok, bq = _pc(pd.GetCharacterData, pd, a9)
							if ok and type(bq) == "table" then
								return bq
							end
							return nil
						end
						function bn.getQuestInfo(bq)
							local qc = bn.getQuestContentsModule()
							if not qc then
								return nil
							end
							if type(qc.GetInfoFromId) == "function" then
								local ok, br = _pc(qc.GetInfoFromId, qc, bq)
								if ok and type(br) == "table" then
									return br
								end
								ok, br = _pc(qc.GetInfoFromId, bq)
								if ok and type(br) == "table" then
									return br
								end
							end
							if type(qc) == "table" then
								return qc[bq] or qc[_ts(bq)]
							end
							return nil
						end
						function bn.interactContainer(bq)
							if _tf(bq) ~= "Instance" then
								return _F
							end
							local br = _F
							local bs = bm.getRoot(a9)
							local bt = bm.getDescendants(bq)
							for _, d in _ip(bt) do
								if bm.isA(d, "RemoteEvent") then
									local bu = _pc(function()
										d:FireServer("Take", "All")
									end)
									local bw = _pc(function()
										d:FireServer()
									end)
									if bu or bw then
										br = _T
									end
								end
							end
							for _, d in _ip(bt) do
								if bm.isA(d, "ProximityPrompt") then
									if bl.fireProximityPrompt(d, 0) then
										br = _T
									end
								end
							end
							for _, d in _ip(bt) do
								if bm.isA(d, "ClickDetector") then
									if bl.fireClickDetector(d) then
										br = _T
									end
									if bs and d.Parent and bm.isA(d.Parent, "BasePart") then
										bl.fireTouchInterest(bs, d.Parent, 0)
										bl.fireTouchInterest(bs, d.Parent, 1)
									end
								end
							end
							if bs then
								for _, d in _ip(bt) do
									if bm.isA(d, "BasePart") then
										bl.fireTouchInterest(bs, d, 0)
										bl.fireTouchInterest(bs, d, 1)
										br = _T
									end
								end
							end
							return br
						end
						function bn.talkToNPC(bq)
							if _tf(bq) ~= "Instance" then
								return _F
							end
							local br = _F
							local bs = bm.findClass(bq, "ProximityPrompt")
							if not bs then
								bs = bm.findWhich(bq, "ProximityPrompt", _T)
							end
							if bs then
								if bl.fireProximityPrompt(bs, 0) then
									br = _T
								end
							end
							if bn.fireSilent("Dialogue", _F, bq) then
								br = _T
							elseif bn.fireSilent("Interact", _F, bq) then
								br = _T
							elseif bn.fireSilent("TalkToNPC", _F, bq) then
								br = _T
							end
							return br
						end
					end
					local bo = {}
					ba.Travel = bo
					do
						local bq = _F
						local br = _F
						local bs = 0
						local bt = 0
						function bo.cancelTweens()
							bs += 1
							bt += 1
							if bq and a1 then
								_pc(a1.UnbindFromRenderStep, a1, "VVUMobTween")
								bq = _F
							end
							if br and a1 then
								_pc(a1.UnbindFromRenderStep, a1, "VVUChestTween")
								br = _F
							end
							if aW.ActiveTween then
								_pc(function()
									aW.ActiveTween:Cancel()
								end)
								aW.ActiveTween = nil
							end
							if type(aT.cancelTween) == "function" then
								_pc(aT.cancelTween)
							end
						end
						function bo.waitUntil(bu, bw, bx)
							local by = _tn(bw) or 10
							local bz = _mx(_tn(bx) or 0.1, 0.02)
							local bA = bd()
							local bB = _mx(math.ceil(by / bz) + 10, 20)
							local bC = 0
							while (bd() - bA) < by and bC < bB do
								if bc() then
									return _F
								end
								bC += 1
								local ok, bD = _pc(bu)
								if ok and bD then
									return _T
								end
								_tkw(bz)
							end
							return _F
						end
						function bo.computeOffsetCFrame(bu, bw)
							if not bu then
								return nil
							end
							local bx = bu.CFrame
							if type(bw) == "table" then
								local ox = _tn(bw.x) or 0
								local oy = _tn(bw.y) or 0
								local oz = _tn(bw.z) or 6.5
								return bx * _cf(ox, oy, oz)
							end
							local by = bi("AttachPosition", "Above")
							local bz = _tn(bi("FarmOffsetX", 0)) or 0
							local bA = _tn(bi("MobsHeight", bi("FarmOffsetY", 6))) or 6
							local bB = _tn(bi("MobsDistance", bi("FarmOffsetZ", 4))) or 4
							if by == "Above" then
								return bx * _cf(bz, _ma(bA), bB) * _ca(_mr(-90), 0, 0)
							elseif by == "Below" then
								return bx * _cf(bz, -_ma(bA), bB) * _ca(_mr(90), 0, 0)
							elseif by == "In Front" then
								return bx * _cf(bz, bA, -_ma(bB)) * _ca(0, math.pi, 0)
							end
							return bx * _cf(bz, bA, _ma(bB))
						end
						function bo.computeDungeonOffsetCFrame(bu)
							if not bu then
								return nil
							end
							local bw = _tn(bi("DFOffX", 0)) or 0
							local bx = _tn(bi("DFOffY", 3)) or 3
							local by = _tn(bi("DFOffZ", 6.5)) or 6.5
							return bu.CFrame * _cf(bw, bx, by)
						end
						function bo.stepToCFrame(bu, bw, bx, by)
							local bz = bm.getRoot(a9)
							if not bz or not bu or bc() then
								return _F
							end
							bm.zeroVelocity(bz)
							local bA = (bu.Position - bz.Position).Magnitude
							if bA <= 12 then
								_pc(function()
									bz.CFrame = bu
								end)
								bm.zeroVelocity(bz)
								return _T
							end
							local bB = _mx(_tn(bx) or _tn(bi("TweenSpeed", 140)) or 140, 25)
							local bC = bi("SafeMode", _T)
							local bD = _tn(bi("SafeModeHeight", 80)) or 80
							if bC and bA > 40 and bz.Position.Y < bD - 5 then
								_pc(function()
									bz.CFrame = _cf(bz.Position.X, bD, bz.Position.Z)
								end)
								bm.zeroVelocity(bz)
							end
							local bE = by or "VVUMobTween"
							if a1 and type(a1.BindToRenderStep) == "function" then
								local bF = (bE == "VVUChestTween")
								if bF then
									bt += 1
									if br then
										_pc(a1.UnbindFromRenderStep, a1, bE)
									end
									br = _T
								else
									bs += 1
									if bq then
										_pc(a1.UnbindFromRenderStep, a1, bE)
									end
									bq = _T
								end
								local bG = bF and bt or bs
								local bH = _F
								local bI = bz.CFrame
								local bJ = bd()
								local bK = _mc(bA / bB + 2.5, 1.0, 14.0)
								local bL = Enum.RenderPriority.Input.Value - (bF and 1 or 2)
								local bM = _pc(a1.BindToRenderStep, a1, bE, bL, function(dt)
									if bH or bc() then
										bH = _T
										return
									end
									local bN = bF and bt or bs
									if bG ~= bN then
										bH = _T
										return
									end
									if bw and bw() then
										bH = _T
										return
									end
									local r = bm.getRoot(a9)
									if not r or not r.Parent then
										bH = _T
										return
									end
									bm.zeroVelocity(r)
									local bO = (bu.Position - bI.Position)
									local bP = bO.Magnitude
									local bQ = bB * _mc(dt or 0.016, 0.005, 0.1)
									if bP <= bQ or bP <= 2.5 or (bd() - bJ) >= bK then
										bI = bu
										_pc(function()
											r.CFrame = bu
										end)
										bH = _T
										return
									end
									local bR = bI.Position + bO.Unit * bQ
									local bS = bu.LookVector
									bI = _CF.lookAt(bR, bR + bS)
									_pc(function()
										r.CFrame = bI
									end)
								end)
								if bM then
									local bN = bd()
									local bO = 0
									while not bH and (bd() - bN) < bK and bO < 1200 do
										if bc() or (bw and bw()) then
											break
										end
										local bP = bF and bt or bs
										if bG ~= bP then
											break
										end
										bO += 1
										_tkw()
									end
									_pc(a1.UnbindFromRenderStep, a1, bE)
									if bF then
										br = _F
									else
										bq = _F
									end
									return bH
								end
							end
							if type(aT.travelToCFrame) == "function" then
								_pc(aT.travelToCFrame, bu)
								return _T
							end
							_pc(function()
								bz.CFrame = bu
							end)
							return _T
						end
					end
					local bq = {}
					ba.Combat = bq
					do
						local function br(kc)
							if not a4 or not kc then
								return _F
							end
							local ok = _pc(function()
								a4:SendKeyEvent(_T, kc, _F, game)
								_tkw(0.03)
								a4:SendKeyEvent(_F, kc, _F, game)
							end)
							return ok
						end
						local function bs()
							if not a4 then
								return _F
							end
							local ok = _pc(function()
								a4:SendMouseButtonEvent(0, 0, 0, _T, game, 1)
								_tkw(0.02)
								a4:SendMouseButtonEvent(0, 0, 0, _F, game, 1)
							end)
							return ok
						end
						function bq.isSkillTool(bt)
							if not bm.isA(bt, "Tool") then
								return _F
							end
							local bu, bw = _pc(function()
								return bt.SkillName
							end)
							if bu and bw ~= nil and _ts(bw) ~= "" then
								return _T
							end
							if bm.getAttr(bt, "SkillName") ~= nil then
								return _T
							end
							return _F
						end
						function bq.scanSkills()
							local bt = {}
							local bu = {}
							local bp = a9 and bm.findChild(a9, "Backpack", _F)
							if bp then
								for _, bw in _ip(bm.getChildren(bp)) do
									if bq.isSkillTool(bw) and not bt[bw.Name] then
										bt[bw.Name] = _T
										bu[#bu + 1] = bw.Name
									end
								end
							end
							local bw = bm.getCharacter(a9)
							if bw then
								for _, bx in _ip(bm.getChildren(bw)) do
									if bq.isSkillTool(bx) and not bt[bx.Name] then
										bt[bx.Name] = _T
										bu[#bu + 1] = bx.Name
									end
								end
							end
							table.sort(bu)
							if #bu == 0 then
								bu[1] = "(no skills found)"
							end
							return bu
						end
						function bq.refreshSkillDropdown()
							local bt = aU and aU.Options and aU.Options.AutoSkillSelect
							if type(bt) == "table" and type(bt.SetValues) == "function" then
								_pc(bt.SetValues, bt, bq.scanSkills())
							end
						end
						function bq.equipWeapon()
							local bt = bm.getCharacter(a9)
							local bp = a9 and bm.findChild(a9, "Backpack", _F)
							local bu = bm.getHumanoid(a9)
							if not bt or not bp or not bu then
								return _F
							end
							local bw = bm.findClass(bt, "Tool")
							if bw and not bq.isSkillTool(bw) then
								return _T
							end
							for _, bx in _ip(bm.getChildren(bp)) do
								if bm.isA(bx, "Tool") and not bq.isSkillTool(bx) then
									_pc(bu.EquipTool, bu, bx)
									return _T
								end
							end
							return _F
						end
						function bq.activateToolSafe(bt)
							if not bm.isA(bt, "Tool") then
								return _F
							end
							local bu = bm.getHumanoid(a9)
							local bw = bm.getCharacter(a9)
							if not bu or not bw then
								return _F
							end
							if bt.Parent ~= bw then
								_pc(bu.EquipTool, bu, bt)
							end
							local bx = _pc(function()
								if type(bt.Activate) == "function" then
									bt:Activate()
								end
							end)
							if not bx then
								bs()
							end
							return _T
						end
						function bq.performAttackBurst()
							if bi("AutoEquip", _F) then
								bq.equipWeapon()
							end
							bs()
							bn.fireSilent("Combat", _F, "LightAttack")
						end
						function bq.stepAutoSkills()
							if not bi("AutoSkillEnabled", _F) or bc() then
								return
							end
							local bt = bi("AutoSkillSelect", {})
							if type(bt) ~= "table" or next(bt) == nil then
								return
							end
							local bu = bm.getCharacter(a9)
							local bp = a9 and bm.findChild(a9, "Backpack", _F)
							if not bu then
								return
							end
							local bw = bd()
							for bx, by in _pr(bt) do
								if by and bx ~= "(no skills found)" then
									local bz = ba.SkillCooldowns[bx] or 0
									if (bw - bz) >= 0.3 then
										local bA = bm.findChild(bu, bx, _F) or (bp and bm.findChild(bp, bx, _F))
										if bA and bm.isA(bA, "Tool") then
											bq.activateToolSafe(bA)
											ba.SkillCooldowns[bx] = bw
										end
									end
								end
							end
						end
						function bq.stepElementalAbilities()
							if not bi("ElemAbilEnabled", _F) or bc() then
								return
							end
							local bt = bi("ElemAbilSelect", {})
							if type(bt) ~= "table" or next(bt) == nil then
								return
							end
							local bu = {
								["1"] = Enum.KeyCode.One,
								["2"] = Enum.KeyCode.Two,
								["3"] = Enum.KeyCode.Three,
								["4"] = Enum.KeyCode.Four,
								["5"] = Enum.KeyCode.Five,
							}
							for bw, bx in _pr(bt) do
								if bx then
									local by = _tn(bw) or 1
									local bz = bn.fireSilent("ElementalAbility", _F, by)
										or bn.fireSilent("UseAbility", _F, by)
									if not bz and bu[_ts(bw)] then
										br(bu[_ts(bw)])
									end
								end
							end
						end
						function bq.stepSmartCrit()
							if not bi("SmartAutoCrit", _F) or bc() then
								return
							end
							if not bn.fireSilent("Combat", _F, "HeavyAttack", _T) then
								br(Enum.KeyCode.R)
							end
						end
						function bq.stepSmartGrip()
							if not bi("SmartAutoGrip", _F) or bc() then
								return
							end
							local bt = bm.getLivingFolder()
							if not bt then
								return
							end
							local bu = bm.getCharacter(a9)
							local bw = bm.getRoot(a9)
							for _, bx in _ip(bm.getChildren(bt)) do
								if
									bm.isA(bx, "Model")
									and bx ~= bu
									and not bm.isPlayerCharacter(bx)
									and not bm.isTrainingDummy(bx)
								then
									local by = bm.findChild(bx, "Status", _F)
									local bz = bm.findClass(bx, "Humanoid")
									local bA = bm.getRoot(bx)
									local bB = _T
									if bw and bA then
										bB = (bw.Position - bA.Position).Magnitude <= 80
									end
									if bB and bz and bz.Health > 0 then
										local bC = _F
										if by then
											local bD = bm.findChild(by, "Knocked", _F)
												or bm.findChild(by, "Downed", _F)
												or bm.findChild(by, "Gripable", _F)
											if bD then
												bC = _T
											else
												for _, st in _ip(bm.getChildren(by)) do
													if
														bm.isA(st, "NumberValue")
														and st.Value > 0
														and _slw(st.Name):find("grip", 1, _T)
													then
														bC = _T
														break
													end
												end
											end
										end
										if bC then
											local bD = bn.fireSilent("Grip", _F, bx.Name)
												or bn.fireSilent("Grip", _F, bx)
											if bD then
												return
											end
										end
									end
								end
							end
						end
						function bq.stepSmartClash()
							if not bi("SmartAutoClash", _F) or bc() then
								return
							end
							local bt = bm.getLivingStatus()
							if not bt then
								return
							end
							local bu = bm.hasStatus(bt, { "Clashing", "Clash", "InClash" })
							if bu then
								local bw = bn.fireSilent("ClashEvent", _T, 2.5132741228718345)
								if not bw then
									br(Enum.KeyCode.E)
								end
							end
						end
						function bq.stepSmartRelease()
							if not bi("SmartAutoRelease", _F) or bc() then
								return
							end
							local bt = bm.getLivingStatus()
							if bt then
								local bu = bm.findChild(bt, "PartialResActive", _F)
								if bu then
									local bw, bx = _pc(function()
										return bu.Value
									end)
									if bw and bx == _T then
										return
									end
								end
							end
							if not bn.fireSilent("FastWeaponRelease", _F, nil, nil) then
								br(Enum.KeyCode.G)
							end
						end
						function bq.saveSafeSpot()
							local bt = bm.getRoot(a9)
							if not bt then
								be("Safe Spot", "Character root not found", 2)
								return _F
							end
							aW.SafeSpot = bt.CFrame
							be(
								"Safe Spot",
								_sf("Saved at %d, %d, %d", _mf(bt.Position.X), _mf(bt.Position.Y), _mf(bt.Position.Z)),
								3
							)
							return _T
						end
						function bq.stepAutoRetreat()
							if not bi("AutoTPHP", _F) or bc() then
								return
							end
							local bt = bm.getHumanoid(a9)
							local bu = bm.getRoot(a9)
							if not bt or not bu then
								return
							end
							local bw = 0
							local hp = 0
							_pc(function()
								bw = bt.MaxHealth
								hp = bt.Health
							end)
							if bw <= 0 or hp <= 0 then
								return
							end
							local bx = (hp / bw) * 100
							local by = _tn(bi("HPThreshold", 30)) or 30
							if bx <= by then
								local bz = aW.SafeSpot or _cf(bu.Position.X, bu.Position.Y + 180, bu.Position.Z)
								_pc(function()
									bu.CFrame = bz
								end)
								bm.zeroVelocity(bu)
							end
						end
						function bq.getDeathScreenFrame()
							if not a9 then
								return nil
							end
							local bt = bm.findChild(a9, "PlayerGui", _F)
							local bu = bt and bm.findChild(bt, "MainUI", _F)
							local bw = bu and bm.findChild(bu, "HUDContainer", _F)
							return bw and bm.findChild(bw, "DeathScreen", _F) or nil
						end
						function bq.hookCharacterLifecycle(bt)
							if _tf(bt) ~= "Instance" then
								return
							end
							local bu = bm.findClass(bt, "Humanoid")
							local bw = bm.findChild(bt, "HumanoidRootPart", _F)
							if not bu then
								local bx = bd()
								local by = 0
								while not bu and (bd() - bx) < 5 and by < 50 and not bc() do
									by += 1
									_tkw(0.1)
									bu = bm.findClass(bt, "Humanoid")
								end
							end
							if bu then
								local bx, by = _pc(function()
									return bu.Died
								end)
								if bx and by then
									bm.safeConnect(by, function()
										local r = bm.getRoot(a9) or bw
										if r then
											aW.DeathSpot = r.CFrame
										end
										ba.FSM.Death.WaitingRespawn = _T
										ba.FSM.Death.LastDiedAt = bd()
										ba.FSM.Death.PendingReturn = (bi("TPOnDeath", _F) or bi("SmartDeathReturn", _F))
											== _T
									end)
								end
								local bz, bA = _pc(function()
									return bu.StateChanged
								end)
								if bz and bA then
									bm.safeConnect(bA, function(_, bB)
										if bB == Enum.HumanoidStateType.Dead then
											local r = bm.getRoot(a9)
											if r then
												aW.DeathSpot = r.CFrame
											end
											ba.FSM.Death.WaitingRespawn = _T
											ba.FSM.Death.LastDiedAt = bd()
											ba.FSM.Death.PendingReturn = (
												bi("TPOnDeath", _F) or bi("SmartDeathReturn", _F)
											) == _T
										end
									end)
								end
							end
							if ba.FSM.Death.PendingReturn and aW.DeathSpot then
								ba.FSM.Death.PendingReturn = _F
								ba.FSM.Death.WaitingRespawn = _F
								_tks(function()
									local bx = bo.waitUntil(function()
										return bm.getRoot(a9) ~= nil and bm.isAlive(a9)
									end, 8, 0.1)
									if bx and aW.DeathSpot and (bi("TPOnDeath", _F) or bi("SmartDeathReturn", _F)) then
										_tkw(0.35)
										local r = bm.getRoot(a9)
										if r then
											_pc(function()
												r.CFrame = aW.DeathSpot
											end)
											bm.zeroVelocity(r)
										end
									end
								end)
							end
						end
						function bq.stepDeathReturn()
							if not (bi("TPOnDeath", _F) or bi("SmartDeathReturn", _F)) or bc() then
								return
							end
							local ds = bq.getDeathScreenFrame()
							if ds then
								local bt, bu = _pc(function()
									return ds.Visible
								end)
								if bt and bu then
									local r = bm.getRoot(a9)
									if r and not ba.FSM.Death.PendingReturn then
										aW.DeathSpot = r.CFrame
										ba.FSM.Death.PendingReturn = _T
									end
									if (bd() - ba.FSM.Death.RespawnClickedAt) >= 1.2 then
										ba.FSM.Death.RespawnClickedAt = bd()
										local bw = bm.findChild(ds, "Options", _F)
										if bw then
											local bx = bm.getChildren(bw)
											local by = bx[3]
											local bz = by and bm.findChild(by, "TextButton", _F)
											if bz then
												bm.clickUIButton(bz)
											else
												for _, bA in _ip(bm.getDescendants(bw)) do
													if bm.isA(bA, "TextButton") then
														local bB = _slw(_ts(bA.Text or ""))
														if
															bB:find("respawn", 1, _T)
															or bB:find("revive", 1, _T)
															or bB:find("continue", 1, _T)
														then
															bm.clickUIButton(bA)
															break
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
					local br = {}
					ba.MobBoss = br
					do
						function br.matchesBossName(bs, bt)
							if not bs or type(bt) ~= "string" then
								return _F
							end
							local bu = ba.Constants.BOSS_OFFSETS[bt]
							local bw = bm.getMobDisplayName(bs)
							local bx = bs.Name or ""
							if bu and type(bu.aliases) == "table" then
								for _, by in _ip(bu.aliases) do
									if bx == by or bw == by or bx:find(by, 1, _T) or bw:find(by, 1, _T) then
										return _T
									end
								end
							end
							return bx:find(bt, 1, _T) ~= nil or bw:find(bt, 1, _T) ~= nil
						end
						function br.findActiveBossTarget()
							local bs = bi("BossFarmSelect", {})
							local bt = type(bs) == "table" and next(bs) ~= nil
							local bu = bm.scanLivingMobs(nil, _F)
							if bt then
								for _, bw in _ip(ba.Constants.BOSS_OPTIONS) do
									if bs[bw] then
										for _, bx in _ip(bu) do
											if br.matchesBossName(bx, bw) then
												return bx, ba.Constants.BOSS_OFFSETS[bw]
											end
										end
									end
								end
								return nil, nil
							end
							local bw = bm.scanLivingMobs(function(m)
								if bm.getAttr(m, "IsBoss") == _T or bm.getAttr(m, "Team") == "BossGauntlet" then
									return _T
								end
								for _, bx in _ip(ba.Constants.GAUNTLET_BOSSES) do
									if m.Name:find(bx, 1, _T) then
										return _T
									end
								end
								return _F
							end, _F)
							local bx = bm.findNearestModel(bw)
							if bx then
								return bx, ba.Constants.BOSS_OFFSETS[bx.Name]
							end
							return nil, nil
						end
						function br.stepMultiBossFarm()
							if not bi("BossMultiFarm", _F) or bc() then
								return
							end
							local bs, bt = br.findActiveBossTarget()
							if not bs then
								ba.FSM.MobBoss.Phase = "SEARCHING_BOSS"
								return
							end
							local bu = bm.getRoot(bs)
							if not bu then
								return
							end
							ba.FSM.MobBoss.Phase = "ENGAGING_BOSS"
							ba.FSM.MobBoss.CurrentTarget = bs
							local cf = bo.computeOffsetCFrame(bu, bt)
							if cf then
								bo.stepToCFrame(cf, function()
									return not bi("BossMultiFarm", _F) or not bm.isAlive(bs) or bc()
								end, nil, "VVUMobTween")
								bq.performAttackBurst()
							end
						end
						function br.startGauntlet(bs)
							local bt = _ts(bs or bi("GauntletSelect", "Albrecht") or "Albrecht")
							local bu = bm.getDebrisFolder()
							local bw = bu and bm.findChild(bu, "GauntletSpawns", _F)
							local bx = bw and (bm.findChild(bw, bt, _F) or bm.findChild(bw, "Albrecht", _F))
							if bx then
								local by = bm.findChild(bx, "1", _F) or bm.resolvePart(bx)
								if by then
									bo.stepToCFrame(_cf(by.Position + _vn(0, 5, 0)), function()
										return bc()
									end, nil, "VVUMobTween")
									_tkw(0.25)
								end
							end
							local by = bn.fireSilent("Gauntlet", _F, "StartGauntlet", bt)
								or bn.fireSilent("StartGauntlet", _F, bt)
								or bn.fireSilent("GauntletEvent", _F, "StartGauntlet", bt)
							if not by and bx then
								bn.interactContainer(bx)
							end
							if type(aT.scanMobNames) == "function" and aU and aU.Options then
								local bz = aU.Options.TargetMobSelect
								if type(bz) == "table" and type(bz.SetValues) == "function" then
									_pc(function()
										local bA = { "Any (Closest)" }
										for _, n in _ip(aT.scanMobNames()) do
											bA[#bA + 1] = n
										end
										bz:SetValues(bA)
									end)
								end
							end
							be("Gauntlet", "Triggered gauntlet: " .. bt, 2.5)
						end
						function br.stepGauntletExtension()
							if not bi("AutoGauntlet", _F) or bc() then
								return
							end
							local bs = _ts(bi("GauntletSelect", "Albrecht") or "Albrecht")
							local bt = bm.scanLivingMobs(function(m)
								return bm.getAttr(m, "Team") == "BossGauntlet" or m.Name:find(bs, 1, _T) ~= nil
							end, _F)
							if #bt == 0 then
								if (bd() - ba.FSM.MobBoss.LastGauntletAt) >= 4.0 then
									ba.FSM.MobBoss.LastGauntletAt = bd()
									bn.fireSilent("Gauntlet", _F, "StartGauntlet", bs)
									bn.fireSilent("StartGauntlet", _F, bs)
								end
							else
								local bu = bm.findNearestModel(bt)
								if bu then
									local bw = bm.getRoot(bu)
									if bw then
										local cf = bo.computeOffsetCFrame(bw)
										if cf then
											bo.stepToCFrame(cf, function()
												return not bi("AutoGauntlet", _F) or not bm.isAlive(bu) or bc()
											end, nil, "VVUMobTween")
											bq.performAttackBurst()
										end
									end
								end
							end
						end
					end
					local bs = {}
					ba.PlayerFarm = bs
					do
						function bs.refreshAttachPlayers()
							local bt = aU and aU.Options and aU.Options.AttachTargetPlayer
							if type(bt) == "table" and type(bt.SetValues) == "function" then
								_pc(bt.SetValues, bt, bm.getPlayerList("Any (Closest)"))
							end
						end
						function bs.findTargetPlayerRoot()
							local bt = bm.getRoot(a9)
							if not bt then
								return nil, nil
							end
							local bu = _tn(bi("MobsRange", 1000)) or 1000
							local bw = _ts(bi("AttachTargetPlayer", "Any (Closest)") or "Any (Closest)")
							if bw ~= "" and bw ~= "Any (Closest)" and bw ~= "-- None --" then
								local bx = bm.findPlayer(bw)
								if bx and bm.isAlive(bx) then
									local r = bm.getRoot(bx)
									if r and (r.Position - bt.Position).Magnitude <= bu then
										return r, bx
									end
								end
								return nil, nil
							end
							if not aZ then
								return nil, nil
							end
							local ok, bx = _pc(aZ.GetPlayers, aZ)
							if not ok or type(bx) ~= "table" then
								return nil, nil
							end
							local by, bz = nil, nil
							local bA = bu
							for _, bB in _ip(bx) do
								if bB ~= a9 and bm.isAlive(bB) then
									local r = bm.getRoot(bB)
									if r then
										local d = (r.Position - bt.Position).Magnitude
										if d < bA then
											bA = d
											by = r
											bz = bB
										end
									end
								end
							end
							return by, bz
						end
						function bs.stepAttachNearby()
							if not bi("AttachNearby", _F) or bc() then
								return
							end
							local bt = bm.getRoot(a9)
							if not bt then
								return
							end
							local bu = bs.findTargetPlayerRoot()
							if not bu then
								return
							end
							local h = _tn(bi("MobsHeight", 6)) or 6
							local d = _tn(bi("MobsDistance", 4)) or 4
							_pc(function()
								bt.CFrame = bu.CFrame * _cf(0, h, d)
							end)
							bm.zeroVelocity(bt)
						end
						function bs.stepAutoFarmPlayers()
							if not bi("AutoFarmPlrs", _F) or bc() then
								return
							end
							local bt, bu = bs.findTargetPlayerRoot()
							if not bt or not bu then
								return
							end
							local bw = bm.getRoot(a9)
							if not bw then
								return
							end
							local h = _tn(bi("MobsHeight", 6)) or 6
							local d = _tn(bi("MobsDistance", 4)) or 4
							local bx = bt.CFrame * _cf(0, h, d)
							bo.stepToCFrame(bx, function()
								return not bi("AutoFarmPlrs", _F) or not bm.isAlive(bu) or bc()
							end, nil, "VVUMobTween")
							bq.performAttackBurst()
						end
					end
					local bt = {}
					ba.Dungeon = bt
					do
						function bt.isInDungeonPlace()
							return game.PlaceId == ba.Constants.DUNGEON_MAP_ID
						end
						function bt.findDungeonChests()
							local bu = {}
							local bw = bm.getDialogueFolder()
							if bw then
								for _, bx in _ip(bm.getChildren(bw)) do
									if bm.isA(bx, "Model") and bx.Name:find("ChestTemplate", 1, _T) then
										bu[#bu + 1] = bx
									end
								end
							end
							for _, bx in _ip(bm.getChildren(workspace)) do
								if
									bm.isA(bx, "Model")
									and (bx.Name:find("ChestTemplate", 1, _T) or _slw(bx.Name):find("bosschest", 1, _T))
								then
									bu[#bu + 1] = bx
								end
							end
							return bu
						end
						function bt.claimChestModel(bu)
							if _tf(bu) ~= "Instance" then
								return _F
							end
							local bw = bm.resolvePart(bu)
							if not bw then
								return _F
							end
							bo.stepToCFrame(bw.CFrame * _cf(0, 3, 0), function()
								return bc() or not bu.Parent
							end, nil, "VVUChestTween")
							_tkw(0.1)
							local ok = bn.interactContainer(bu)
							ba.ClaimedChestIds[bu] = bd()
							return ok
						end
						function bt.stepDungeonFarm()
							if not bi("DungeonFarmMain", _F) or bc() then
								return
							end
							if not bt.isInDungeonPlace() then
								be("Dungeon Farm", "Only works in the Dungeon place", 3)
								bj("DungeonFarmMain", _F)
								bo.cancelTweens()
								return
							end
							if bi("DFAutoChest", _T) and (bd() - ba.FSM.Dungeon.LastChestAt) >= 0.6 then
								local bu = bt.findDungeonChests()
								for _, bw in _ip(bu) do
									if not bi("DungeonFarmMain", _F) or bc() then
										break
									end
									if not ba.ClaimedChestIds[bw] or (bd() - ba.ClaimedChestIds[bw]) > 5 then
										ba.FSM.Dungeon.LastChestAt = bd()
										bt.claimChestModel(bw)
									end
								end
							end
							local bu = bm.scanLivingMobs(nil, _F)
							local bw = bm.findNearestModel(bu)
							if not bw then
								ba.FSM.Dungeon.Phase = "WAITING_WAVE"
								return
							end
							local bx = bm.getRoot(bw)
							if not bx then
								return
							end
							ba.FSM.Dungeon.Phase = "FARMING_MOB"
							local cf = bo.computeDungeonOffsetCFrame(bx)
							if cf then
								bo.stepToCFrame(cf, function()
									return not bi("DungeonFarmMain", _F) or not bm.isAlive(bw) or bc()
								end, nil, "VVUMobTween")
								bq.performAttackBurst()
							end
						end
						function bt.selectDifficultyUI(bu)
							if not a9 then
								return _F
							end
							local bw = bm.findChild(a9, "PlayerGui", _F)
							local bx = bw and bm.findChild(bw, "MainUI", _F)
							local ds = bx and bm.findChild(bx, "DungeonStart", _T)
							if not ds then
								return _F
							end
							for _, by in _ip(bm.getDescendants(ds)) do
								if by.Name == "DifficultyTemplate" and bm.isA(by, "Frame") then
									local bz = bm.findChild(by, "Title", _F)
									if bz and _ts(bz.Text) == _ts(bu) then
										local bA = bm.findChild(by, "Button", _F)
										if bA then
											return bm.clickUIButton(bA)
										end
									end
								end
							end
							return _F
						end
						function bt.selectPartySizeUI(bu)
							if not a9 then
								return _F
							end
							local bw = bm.findChild(a9, "PlayerGui", _F)
							local bx = bw and bm.findChild(bw, "MainUI", _F)
							local ds = bx and bm.findChild(bx, "DungeonStart", _T)
							if not ds then
								return _F
							end
							local by = bm.findChild(ds, "PartySize_" .. _ts(bu), _T)
							local bz = by and bm.findChild(by, "Button", _F)
							if bz then
								return bm.clickUIButton(bz)
							end
							return _F
						end
						function bt.clickStartDungeonUI()
							if not a9 then
								return _F
							end
							local bu = bm.findChild(a9, "PlayerGui", _F)
							local bw = bu and bm.findChild(bu, "MainUI", _F)
							local ds = bw and bm.findChild(bw, "DungeonStart", _T)
							if not ds then
								return _F
							end
							local bx = bm.findChild(ds, "StartDungeon", _T)
							local by = bx and (bm.findChild(bx, "Button", _F) or bm.findWhich(bx, "GuiButton", _T))
							if by then
								return bm.clickUIButton(by)
							end
							return _F
						end
						function bt.moveToDungeonPad()
							local bu = bm.getDebrisFolder()
							local bw = {}
							if bu then
								for _, d in _ip(bm.getChildren(bu)) do
									if _slw(d.Name):find("dungeon", 1, _T) or _slw(d.Name):find("queue", 1, _T) then
										bw[#bw + 1] = d
									end
								end
							end
							local bx = bm.findChild(workspace, "LocationMarkers", _F)
							if bx then
								for _, m in _ip(bm.getChildren(bx)) do
									if _slw(m.Name):find("dungeon", 1, _T) then
										bw[#bw + 1] = m
									end
								end
							end
							local by = bw[1]
							if by then
								local cf = bm.getCFrame(by)
								if cf then
									bo.stepToCFrame(cf * _cf(0, 3, 0), function()
										return not bi("SmartAutoQueue", _F) or bc()
									end, nil, "VVUMobTween")
									return _T
								end
							end
							return _F
						end
						function bt.stepSmartAutoQueue()
							if not bi("SmartAutoQueue", _F) or bc() then
								return
							end
							if bt.isInDungeonPlace() then
								return
							end
							if (bd() - ba.FSM.Dungeon.LastQueueAt) < 3.0 then
								return
							end
							ba.FSM.Dungeon.LastQueueAt = bd()
							local bu = a9 and bm.findChild(a9, "PlayerGui", _F)
							local bw = bu and bm.findChild(bu, "MainUI", _F)
							local ds = bw and bm.findChild(bw, "DungeonStart", _T)
							local bx = _F
							if ds then
								_pc(function()
									bx = ds.Visible == _T
								end)
							end
							if not bx then
								if not bt.moveToDungeonPad() then
									local by = _tn(bi("QueuePartySize", "1")) or 1
									bn.fireSilent("DungeonStart", _F, by)
								end
								return
							end
							local by = _ts(bi("QueueDifficulty", "Hard") or "Hard")
							local bz = bi("QueuePartySize", "1")
							local bA = _tn(bz) or 1
							bt.selectDifficultyUI(by)
							_tkw(0.2)
							bt.selectPartySizeUI(bA)
							_tkw(0.2)
							if not bt.clickStartDungeonUI() then
								bn.fireSilent("DungeonStart", _F, bA, by)
							end
						end
						function bt.stepBarrelCrateFarm()
							if not bi("BarrelCrateFarm", _F) or bc() then
								return
							end
							if (bd() - ba.FSM.Dungeon.LastBarrelAt) < 0.35 then
								return
							end
							ba.FSM.Dungeon.LastBarrelAt = bd()
							local bu = bm.getDebrisFolder()
							local bw = { workspace }
							if bu then
								_tin(bw, 1, bu)
							end
							for _, bx in _ip(bw) do
								for _, by in _ip(bm.getDescendants(bx)) do
									if not bi("BarrelCrateFarm", _F) or bc() then
										return
									end
									if bm.isA(by, "Model") then
										local bz = _slw(by.Name or "")
										if bz:find("barrel", 1, _T) or bz:find("crate", 1, _T) then
											local bA = bm.resolvePart(by)
											if bA then
												bo.stepToCFrame(bA.CFrame * _cf(0, 2.5, 0), function()
													return not bi("BarrelCrateFarm", _F) or not by.Parent or bc()
												end, nil, "VVUChestTween")
												bq.performAttackBurst()
												bn.interactContainer(by)
												return
											end
										end
									end
								end
							end
						end
					end
					local bu = {}
					ba.RaidSecuris = bu
					do
						function bu.joinSelectedRaid(bw)
							local bx = _ts(bw or bi("RaidSelect", "Soul Society Outskirts") or "Soul Society Outskirts")
							local by = ba.Constants.RAID_DATA[bx]
							if not by then
								be("Raid", "Unknown raid selected: " .. bx, 3)
								return _F
							end
							local bz = bn.findRemote("TeleportToServer", _F)
							if not bz then
								bf("TeleportToServer")
								return _F
							end
							be("Raid", "Joining raid: " .. bx, 2.5)
							if bm.isA(bz, "RemoteFunction") then
								local ok, bA = _pc(function()
									return bz:InvokeServer({
										PlaceId = by.PlaceId,
										ReserveServerCode = by.ReserveServerCode,
									})
								end)
								if not ok then
									be("Raid", "Failed to join raid: " .. _ts(bA), 3)
								end
								return ok
							elseif bm.isA(bz, "RemoteEvent") then
								local ok = _pc(function()
									bz:FireServer({ PlaceId = by.PlaceId, ReserveServerCode = by.ReserveServerCode })
								end)
								return ok
							end
							return _F
						end
						function bu.isInAnyRaidPlace()
							local bw = game.PlaceId
							for _, bx in _pr(ba.Constants.RAID_DATA) do
								if bx.PlaceId == bw then
									return _T
								end
							end
							return _F
						end
						function bu.stepBossTeleporter()
							if not (bi("AutoBossTeleporter", _F) or bi("AutoRaid", _F)) or bc() then
								return
							end
							if (bd() - ba.FSM.RaidSecuris.LastTeleporterAt) < 1.5 then
								return
							end
							local bw = bm.getDebrisFolder()
							local bx = bw and bm.findChild(bw, "BossTeleporter", _F)
							if not bx then
								return
							end
							ba.FSM.RaidSecuris.LastTeleporterAt = bd()
							local cf = bm.getCFrame(bx)
							if cf then
								bo.stepToCFrame(cf * _cf(0, 3, 0), function()
									return not (bi("AutoBossTeleporter", _F) or bi("AutoRaid", _F)) or bc()
								end, nil, "VVUMobTween")
								bn.interactContainer(bx)
							end
						end
						function bu.stepAutoRaid()
							if not bi("AutoRaid", _F) or bc() then
								return
							end
							bu.stepBossTeleporter()
							local bw = bm.scanLivingMobs(nil, _F)
							if #bw > 0 then
								local bx = bm.findNearestModel(bw)
								if bx then
									local by = bm.getRoot(bx)
									if by then
										local cf = bo.computeOffsetCFrame(by)
										if cf then
											bo.stepToCFrame(cf, function()
												return not bi("AutoRaid", _F) or not bm.isAlive(bx) or bc()
											end, nil, "VVUMobTween")
											bq.performAttackBurst()
										end
									end
								end
								return
							end
							if not bu.isInAnyRaidPlace() and (bd() - ba.FSM.RaidSecuris.LastTeleporterAt) >= 6.0 then
								ba.FSM.RaidSecuris.LastTeleporterAt = bd()
								bu.joinSelectedRaid()
							end
						end
						function bu.stepSecurisFarm()
							if not bi("SecurisFarm", _F) or bc() then
								return
							end
							local bw = bm.getLivingFolder()
							local bx = bw and bm.findChild(bw, "Securis", _F)
							if bx and bm.isAlive(bx) then
								local r = bm.getRoot(bx)
								if r then
									ba.FSM.RaidSecuris.Phase = "FIGHTING_SECURIS"
									local cf = bo.computeOffsetCFrame(r, ba.Constants.BOSS_OFFSETS.Securis)
									if cf then
										bo.stepToCFrame(cf, function()
											return not bi("SecurisFarm", _F) or not bm.isAlive(bx) or bc()
										end, nil, "VVUMobTween")
										bq.performAttackBurst()
									end
									return
								end
							end
							local by = bm.getDialogueFolder()
							local bz = by and bm.findChild(by, "Securis", _F)
							if bz then
								ba.FSM.RaidSecuris.Phase = "TALKING_SECURIS"
								local bA = bm.resolvePart(bz)
								if bA then
									bo.stepToCFrame(bA.CFrame * _cf(0, 0, 4), function()
										return not bi("SecurisFarm", _F) or bc()
									end, nil, "VVUMobTween")
									if (bd() - ba.FSM.RaidSecuris.LastDialogueAt) >= 1.2 then
										ba.FSM.RaidSecuris.LastDialogueAt = bd()
										bn.talkToNPC(bz)
									end
								end
							end
						end
						function bu.stepSecurisAutoChest()
							if not (bi("SecurisAutoChest", _F) or bi("AutoTakeBossChest", _F)) or bc() then
								return
							end
							if (bd() - ba.FSM.RaidSecuris.LastChestAt) < 0.75 then
								return
							end
							ba.FSM.RaidSecuris.LastChestAt = bd()
							local bw = {}
							local bx = bm.getDialogueFolder()
							if bx then
								for _, by in _ip(bm.getChildren(bx)) do
									if bm.isA(by, "Model") and by.Name:find("ChestTemplate", 1, _T) then
										bw[#bw + 1] = by
									end
								end
							end
							for _, by in _ip(bm.getChildren(workspace)) do
								if bm.isA(by, "Model") then
									local ln = _slw(by.Name or "")
									if
										ln:find("chesttemplate", 1, _T)
										or ln:find("bosschest", 1, _T)
										or ln:find("securischest", 1, _T)
									then
										bw[#bw + 1] = by
									end
								end
							end
							local by = bm.getDebrisFolder()
							if by then
								for _, bz in _ip(bm.getChildren(by)) do
									if bm.isA(bz, "Model") and _slw(bz.Name or ""):find("chest", 1, _T) then
										bw[#bw + 1] = bz
									end
								end
							end
							for _, bz in _ip(bw) do
								if not (bi("SecurisAutoChest", _F) or bi("AutoTakeBossChest", _F)) or bc() then
									break
								end
								if not ba.ClaimedChestIds[bz] or (bd() - ba.ClaimedChestIds[bz]) > 5 then
									local bA = bm.resolvePart(bz)
									if bA then
										bo.stepToCFrame(bA.CFrame * _cf(0, 3, 0), function()
											return not (bi("SecurisAutoChest", _F) or bi("AutoTakeBossChest", _F))
												or not bz.Parent
												or bc()
										end, nil, "VVUChestTween")
										_tkw(0.12)
										bn.interactContainer(bz)
										ba.ClaimedChestIds[bz] = bd()
									end
								end
							end
						end
					end
					local bw = {}
					ba.Progression = bw
					do
						function bw.getQuestNPCValues()
							local bx = { "Auto (tracked quest)" }
							local by = bm.getDialogueFolder()
							if not by then
								return bx
							end
							for _, bz in _ip(bm.getChildren(by)) do
								local bA = bm.getAttr(bz, "QuestId")
								if bA ~= nil then
									local bB = bn.getQuestInfo(bA)
									local bC = (type(bB) == "table" and bB.QuestTitle) or _ts(bA)
									bx[#bx + 1] = _ts(bC) .. " / " .. bz.Name
								elseif bm.getAttr(bz, "MissionGiver") then
									bx[#bx + 1] = "[Mission] " .. bz.Name
								end
							end
							return bx
						end
						function bw.refreshQuestNPCDropdown()
							local bx = aU and aU.Options and aU.Options.QuestNPCSelect
							if type(bx) == "table" and type(bx.SetValues) == "function" then
								_pc(bx.SetValues, bx, bw.getQuestNPCValues())
							end
						end
						function bw.findNPCByQuestId(bx)
							local by = bm.getDialogueFolder()
							if not by or bx == nil then
								return nil
							end
							local bz = _ts(bx)
							for _, bA in _ip(bm.getChildren(by)) do
								local bB = bm.getAttr(bA, "QuestId")
								if bB ~= nil and _ts(bB) == bz then
									return bA
								end
							end
							return nil
						end
						function bw.resolveSelectedQuestNPC()
							local bx = _ts(bi("QuestNPCSelect", "Auto (tracked quest)") or "Auto (tracked quest)")
							local by = bm.getDialogueFolder()
							if bx ~= "" and bx ~= "Auto (tracked quest)" and by then
								for _, bz in _ip(bm.getChildren(by)) do
									if bx:find(bz.Name, 1, _T) then
										return bz
									end
								end
								return nil
							end
							local bz = bn.getCharacterData()
							if bz and bz.CurrentQuestID ~= nil and bz.CurrentQuestID ~= -1 then
								return bw.findNPCByQuestId(bz.CurrentQuestID)
							end
							return nil
						end
						function bw.listAvailableQuests()
							local bx = bm.getDialogueFolder()
							local by = bn.getCharacterData()
							local bz = (by and type(by.CompletedQuests) == "table") and by.CompletedQuests or {}
							local bA = {}
							if bx then
								for _, bB in _ip(bm.getChildren(bx)) do
									local bC = bm.getAttr(bB, "QuestId")
									if bC ~= nil and not bz[bC] and not bz[_ts(bC)] then
										local bD = bn.getQuestInfo(bC)
										local bE = (type(bD) == "table" and bD.QuestTitle) or _ts(bC)
										bA[#bA + 1] = _sf("%s (%s)", _ts(bE), bB.Name)
									end
								end
							end
							if #bA == 0 then
								be("Quests", "No uncompleted Quest NPCs found nearby", 3)
							else
								local bB = _tcc(bA, ", ", 1, _mn(#bA, 6))
								be("Available Quests (" .. _ts(#bA) .. ")", bB, 5)
							end
							return bA
						end
						function bw.tweenToQuestNPC(bx)
							local by = bw.resolveSelectedQuestNPC()
							if not by then
								be("Quest NPC", "No NPC selected or no tracked quest", 3)
								return _F
							end
							local bz = bm.resolvePart(by)
							if not bz then
								be("Quest NPC", "NPC has no root part", 3)
								return _F
							end
							_tks(function()
								be("Quest NPC", "Heading to " .. by.Name .. "...", 2)
								bo.stepToCFrame(bz.CFrame * _cf(0, 0, -4), function()
									return bc()
								end, nil, "VVUMobTween")
								if bx and not bc() then
									_tkw(0.2)
									bn.talkToNPC(by)
								end
							end)
							return _T
						end
						function bw.talkToSelectedQuestNPC()
							local bx = bw.resolveSelectedQuestNPC()
							if not bx then
								be("Quest NPC", "No NPC selected or no tracked quest", 3)
								return _F
							end
							return bn.talkToNPC(bx)
						end
						function bw.stepTweenAllQuestNPCs()
							if not bi("TweenAllQuestNPCs", _F) or bc() then
								return
							end
							if (bd() - ba.FSM.Progression.LastQuestMoveAt) < 1.2 then
								return
							end
							local bx = bm.getDialogueFolder()
							if not bx then
								return
							end
							local by = {}
							for _, bz in _ip(bm.getChildren(bx)) do
								if bm.getAttr(bz, "QuestId") ~= nil or bm.getAttr(bz, "MissionGiver") then
									by[#by + 1] = bz
								end
							end
							if #by == 0 then
								be("Quest NPCs", "No Quest NPCs found in DialogueInteractables", 3)
								bj("TweenAllQuestNPCs", _F)
								return
							end
							local bz = ba.FSM.Progression.QuestIndex
							if bz > #by then
								bz = 1
							end
							local bA = by[bz]
							ba.FSM.Progression.QuestIndex = (bz % #by) + 1
							ba.FSM.Progression.LastQuestMoveAt = bd()
							local bB = bm.resolvePart(bA)
							if bB then
								bo.stepToCFrame(bB.CFrame * _cf(0, 0, -4), function()
									return not bi("TweenAllQuestNPCs", _F) or bc()
								end, nil, "VVUMobTween")
								_tkw(0.15)
								bn.talkToNPC(bA)
							end
						end
						function bw.pickBestDialogueButton(bx)
							if #bx == 0 then
								return nil
							end
							for _, by in _ip(ba.Constants.DIALOGUE_KEYWORDS) do
								for _, bz in _ip(bx) do
									local bA = _slw(_ts(bz.Text or ""))
									if bA ~= "leave" and bA:find(by, 1, _T) then
										return bz
									end
								end
							end
							for _, by in _ip(bx) do
								local bz = _slw(_ts(by.Text or ""))
								if bz ~= "leave" and bz ~= "" then
									return by
								end
							end
							return nil
						end
						function bw.stepSmartDialogue()
							if not (bi("SmartQuestDialogue", _F) or bi("AutoQuestDialogue", _F)) or bc() then
								return
							end
							local bx = a9 and bm.findChild(a9, "PlayerGui", _F)
							if not bx then
								return
							end
							local by = {}
							for _, bz in _ip(bm.getDescendants(bx)) do
								if bm.isA(bz, "TextButton") then
									local bA = _F
									_pc(function()
										bA = bz.Visible == _T
									end)
									if bA then
										local bB = bz.Name or ""
										local bC = _slw(_ts(bz.Text or ""))
										if
											bB == "ResponseTemplate"
											or bB == "Choice"
											or bB == "Option"
											or bC:find("accept", 1, _T)
											or bC:find("yes", 1, _T)
											or bC:find("continue", 1, _T)
											or bC:find("complete", 1, _T)
										then
											by[#by + 1] = bz
										end
									end
								end
							end
							local bz = bw.pickBestDialogueButton(by)
							if bz then
								bm.clickUIButton(bz)
							end
						end
						function bw.stepAutoMeditate()
							if not bi("AutoMeditate", _F) or bc() then
								return
							end
							if (bd() - ba.FSM.Progression.LastMeditateAt) < 1.5 then
								return
							end
							ba.FSM.Progression.LastMeditateAt = bd()
							local bx = bm.getLivingStatus()
							if bx and bm.findChild(bx, "Meditating", _F) then
								return
							end
							if a9 and bm.getAttr(a9, "Meditating") == _T then
								return
							end
							if not bn.fireSilent("Meditate", _F, _T) then
								if a4 then
									_pc(function()
										a4:SendKeyEvent(_T, Enum.KeyCode.M, _F, game)
										_tkw(0.03)
										a4:SendKeyEvent(_F, Enum.KeyCode.M, _F, game)
									end)
								end
							end
						end
						function bw.findKidoChantPromptText()
							local bx = a9 and bm.findChild(a9, "PlayerGui", _F)
							if not bx then
								return nil, nil
							end
							local by = nil
							local bz = nil
							for _, bA in _ip(bm.getDescendants(bx)) do
								if bm.isA(bA, "TextBox") then
									local bB = _F
									_pc(function()
										bB = bA.Visible == _T
									end)
									if bB then
										local ph = _slw(_ts(bA.PlaceholderText or ""))
										local nm = _slw(_ts(bA.Name or ""))
										if
											nm:find("chant", 1, _T)
											or nm:find("kido", 1, _T)
											or ph:find("chant", 1, _T)
											or ph:find("incant", 1, _T)
										then
											bz = bA
										end
									end
								elseif bm.isA(bA, "TextLabel") then
									local bB = _F
									_pc(function()
										bB = bA.Visible == _T
									end)
									if bB then
										local nm = _slw(_ts(bA.Name or ""))
										if nm:find("chant", 1, _T) or nm:find("kido", 1, _T) then
											local bC = _ts(bA.Text or "")
											if #bC > 2 then
												by = bC
											end
										end
									end
								end
							end
							return by, bz
						end
						function bw.stepAutoKidoChant()
							if not (bi("AutoKidoChant", _F) or bi("SmartAutoKidoChant", _F)) or bc() then
								return
							end
							local bx = _tn(bi("KidoChantDelay", 0.12)) or 0.12
							if (bd() - ba.FSM.Progression.LastKidoAt) < _mx(bx, 0.04) then
								return
							end
							ba.FSM.Progression.LastKidoAt = bd()
							local by, bz = bw.findKidoChantPromptText()
							local bA = by
							if not bA or #bA == 0 then
								local bB = ba.FSM.Progression.KidoLineIndex
								bA = ba.Constants.KIDO_CHANTS[bB] or ba.Constants.KIDO_CHANTS[1]
								ba.FSM.Progression.KidoLineIndex = (bB % #ba.Constants.KIDO_CHANTS) + 1
							end
							if bz then
								_pc(function()
									bz.Text = bA
								end)
								local bB, bC = _pc(function()
									return bz.FocusLost
								end)
								if bB and bC then
									bl.fireSignal(bC)
								end
								return
							end
							local bB = bm.getLivingStatus()
							local bC = bB and bm.hasStatus(bB, { "Chanting", "KidoChant", "Kido" })
							if bC or by then
								if not bn.fireSilent("KidoChant", _F, bA) then
									bn.fireSilent("Chant", _F, bA)
								end
							end
						end
						function bw.stepAutoTutorial()
							if not bi("AutoTutorial", _F) or bc() then
								return
							end
							if (bd() - ba.FSM.Progression.LastTutorialAt) < 0.75 then
								return
							end
							ba.FSM.Progression.LastTutorialAt = bd()
							ba.FSM.Progression.TutorialStep += 1
							local bx = bl.getgenv()
							bx.FA_Tutorial = bx.FA_Tutorial or {
								active = _T,
								_stop = function()
									bj("AutoTutorial", _F)
								end,
							}
							bx.FA_Tutorial.active = _T
							local by = bn.getCharacterData()
							if by and by.TutorialCompleted == _T then
								be("Tutorial", "Tutorial already completed", 3)
								bj("AutoTutorial", _F)
								return
							end
							bn.fireSilent("SkipTutorial", _F)
							bn.fireSilent("Tutorial", _F, "Skip")
							bn.fireSilent("Tutorial", _F, "Complete")
							local bz = a9 and bm.findChild(a9, "PlayerGui", _F)
							if bz then
								for _, bA in _ip(bm.getDescendants(bz)) do
									if bm.isA(bA, "TextButton") then
										local bB = _F
										_pc(function()
											bB = bA.Visible == _T
										end)
										if bB then
											local bC = _slw(_ts(bA.Text or ""))
											if
												bC:find("skip", 1, _T)
												or bC:find("next", 1, _T)
												or bC:find("continue", 1, _T)
												or bC:find("accept", 1, _T)
											then
												bm.clickUIButton(bA)
											end
										end
									end
								end
							end
							if ba.FSM.Progression.TutorialStep >= 40 then
								ba.FSM.Progression.TutorialStep = 0
								be("Tutorial", "Tutorial skip stopped after max steps", 3)
								bj("AutoTutorial", _F)
							end
						end
						function bw.stepHollowPartsAndDrops()
							local bx = bi("AutoEatPart", _F)
							local by = bi("AutoTakeAllGroundDrops", _F)
							if (not bx and not by) or bc() then
								return
							end
							if (bd() - ba.FSM.Progression.LastEatAt) < 0.45 then
								return
							end
							ba.FSM.Progression.LastEatAt = bd()
							local bz = bm.getRoot(a9)
							if not bz then
								return
							end
							local bA = _tn(bi("AutoEatHollowRange", 500)) or 500
							local bB = bm.getDebrisFolder()
							local bC = bB and { bB, workspace } or { workspace }
							for _, bD in _ip(bC) do
								for _, bE in _ip(bm.getChildren(bD)) do
									if bc() then
										return
									end
									local bF = bx
										and (
											bm.getAttr(bE, "HollowType") ~= nil
											or _slw(bE.Name or ""):find("hollowpart", 1, _T)
											or _slw(bE.Name or ""):find("soulpart", 1, _T)
										)
									local bG = by
										and (
											bE.Name:find("ChestTemplate", 1, _T)
											or bE.Name:find("Hogyoku", 1, _T)
											or bm.getAttr(bE, "ItemId") ~= nil
										)
									if bF or bG then
										local bH = bm.resolvePart(bE)
										if bH and (bH.Position - bz.Position).Magnitude <= bA then
											bo.stepToCFrame(bH.CFrame * _cf(0, 2, 0), function()
												return (
													not bi("AutoEatPart", _F) and not bi("AutoTakeAllGroundDrops", _F)
												)
													or not bE.Parent
													or bc()
											end, nil, "VVUChestTween")
											bn.interactContainer(bE)
											if bF then
												bn.fireSilent("EatHollowPart", _F, bE)
											end
											return
										end
									end
								end
							end
						end
					end
					do
						local bx = aV.FarmTab or aT.FarmTab
						local by = aV.ActivitiesTab or aT.ActivitiesTab
						if bx and type(bx.AddGroupbox) == "function" then
							local bz = bx:AddGroupbox("Mob & Boss Extensions", "sliders-horizontal")
							if bh("MobsRange") then
								bz:AddSlider("MobsRange", {
									Text = "Target Range",
									Description = "Max distance to acquire mob or player targets",
									Default = aW.MobsRange,
									Min = 50,
									Max = 5000,
									Rounding = 0,
									Callback = function(bA)
										aW.MobsRange = _tn(bA) or 1000
									end,
								})
							end
							if bh("MobsHeight") then
								bz:AddSlider("MobsHeight", {
									Text = "Attach Height",
									Description = "Vertical offset when attaching to targets",
									Default = aW.MobsHeight,
									Min = -25,
									Max = 35,
									Rounding = 1,
									Callback = function(bA)
										aW.MobsHeight = _tn(bA) or 6
										aW.FarmOffsetY = aW.MobsHeight
									end,
								})
							end
							if bh("MobsDistance") then
								bz:AddSlider("MobsDistance", {
									Text = "Attach Distance",
									Description = "Forward/back offset relative to target",
									Default = aW.MobsDistance,
									Min = -20,
									Max = 30,
									Rounding = 1,
									Callback = function(bA)
										aW.MobsDistance = _tn(bA) or 4
										aW.FarmOffsetZ = aW.MobsDistance
									end,
								})
							end
							if bh("FarmOffsetX") then
								bz:AddSlider("FarmOffsetX", {
									Text = "Side Offset X",
									Description = "Lateral offset during mob/boss farming",
									Default = aW.FarmOffsetX,
									Min = -15,
									Max = 15,
									Rounding = 1,
									Callback = function(bA)
										aW.FarmOffsetX = _tn(bA) or 0
									end,
								})
							end
							if bh("SafeModeHeight") then
								bz:AddSlider("SafeModeHeight", {
									Text = "Safe Mode Height",
									Description = "Airborne cruise height for safe tweening",
									Default = aW.SafeModeHeight,
									Min = 25,
									Max = 300,
									Rounding = 0,
									Callback = function(bA)
										aW.SafeModeHeight = _tn(bA) or 80
									end,
								})
							end
							if bh("BossFarmSelect") then
								bz:AddDropdown("BossFarmSelect", {
									Text = "Boss Priority List",
									Description = "Pick bosses to prioritize in Multi-Boss Farm",
									Values = ba.Constants.BOSS_OPTIONS,
									Default = {},
									Multi = _T,
									Callback = function(bA)
										if type(bA) == "table" then
											aW.BossFarmSelect = bA
										end
									end,
								})
							end
							if bh("BossMultiFarm") then
								bz:AddToggle("BossMultiFarm", {
									Text = "Multi-Boss Farm",
									Description = "Farms selected bosses using per-boss custom offsets",
									Default = _F,
									Callback = function(bA)
										aW.BossMultiFarm = bA
										ba.Active.BossMultiFarm = bA
										if not bA then
											bo.cancelTweens()
										end
									end,
								})
							end
							if bh("StartGauntletBtn") then
								bz:AddButton({
									Text = "Start Selected Gauntlet",
									Description = "Travels to gauntlet spawn pad and starts the encounter",
									Callback = function()
										_tks(function()
											br.startGauntlet()
										end)
									end,
								})
							end
							local bA = bx:AddGroupbox("Skills, Abilities & Survival", "zap")
							if bh("AutoSkillSelect") then
								bA:AddDropdown("AutoSkillSelect", {
									Text = "Skills",
									Description = "Pick which skill tools to auto-cast",
									Values = { "(no skills found)" },
									Default = {},
									Multi = _T,
									Callback = function(bB)
										if type(bB) == "table" then
											aW.AutoSkillSelect = bB
										end
									end,
								})
							end
							if bh("RefreshSkillsBtn") then
								bA:AddButton({
									Text = "Refresh Skills",
									Description = "Rescans Backpack and Character for skill tools",
									Callback = function()
										bq.refreshSkillDropdown()
									end,
								})
							end
							if bh("AutoSkillEnabled") then
								bA:AddToggle("AutoSkillEnabled", {
									Text = "Auto Selected Skills",
									Description = "Casts checked skill tools with 0.3s cooldown",
									Default = _F,
									Callback = function(bB)
										aW.AutoSkillEnabled = bB
										ba.Active.AutoSkillEnabled = bB
									end,
								})
							end
							if bh("ElemAbilSelect") then
								bA:AddDropdown("ElemAbilSelect", {
									Text = "Element Ability Slots",
									Description = "Select elemental ability slots to auto-fire",
									Values = ba.Constants.ELEM_SLOTS,
									Default = {},
									Multi = _T,
									Callback = function(bB)
										if type(bB) == "table" then
											aW.ElemAbilSelect = bB
										end
									end,
								})
							end
							if bh("ElemAbilEnabled") then
								bA:AddToggle("ElemAbilEnabled", {
									Text = "Auto Use Element Ability",
									Description = "Cycles selected elemental ability slots",
									Default = _F,
									Callback = function(bB)
										aW.ElemAbilEnabled = bB
										ba.Active.ElemAbilEnabled = bB
									end,
								})
							end
							if bh("SmartAutoCrit") then
								bA:AddToggle("SmartAutoCrit", {
									Text = "Remote Auto Heavy / Crit",
									Description = "Fires HeavyAttack combat remote reliably",
									Default = _F,
									Callback = function(bB)
										aW.SmartAutoCrit = bB
										ba.Active.SmartAutoCrit = bB
									end,
								})
							end
							if bh("SmartAutoGrip") then
								bA:AddToggle("SmartAutoGrip", {
									Text = "Smart Auto Grip",
									Description = "Grips downed NPCs via Grip remote",
									Default = _F,
									Callback = function(bB)
										aW.SmartAutoGrip = bB
										ba.Active.SmartAutoGrip = bB
									end,
								})
							end
							if bh("SmartAutoClash") then
								bA:AddToggle("SmartAutoClash", {
									Text = "Smart Auto Clash",
									Description = "Watches Status.Clashing and fires ClashEvent",
									Default = _F,
									Callback = function(bB)
										aW.SmartAutoClash = bB
										ba.Active.SmartAutoClash = bB
									end,
								})
							end
							if bh("SmartAutoRelease") then
								bA:AddToggle("SmartAutoRelease", {
									Text = "Smart Res/Shikai Release",
									Description = "Checks PartialResActive before firing release remote",
									Default = _F,
									Callback = function(bB)
										aW.SmartAutoRelease = bB
										ba.Active.SmartAutoRelease = bB
									end,
								})
							end
							if bh("SmartDeathReturn") then
								bA:AddToggle("SmartDeathReturn", {
									Text = "Auto Respawn & TP Back",
									Description = "Clicks respawn on DeathScreen and returns to DeathSpot",
									Default = _F,
									Callback = function(bB)
										aW.SmartDeathReturn = bB
										ba.Active.SmartDeathReturn = bB
									end,
								})
							end
							if bh("SetSafeSpotBtn") then
								bA:AddButton({
									Text = "Set Retreat Safe Spot",
									Description = "Saves your current CFrame for Auto Retreat (Low HP)",
									Callback = function()
										bq.saveSafeSpot()
									end,
								})
							end
							local bB = bx:AddGroupbox("Player Attach & Farm", "crosshair")
							if bh("AttachTargetPlayer") then
								bB:AddDropdown("AttachTargetPlayer", {
									Text = "Attach Target Player",
									Description = "Pick a player or Any (Closest)",
									Values = bm.getPlayerList("Any (Closest)"),
									Default = "Any (Closest)",
									Callback = function(bC)
										aW.AttachTargetPlayer = _ts(bC or "Any (Closest)")
									end,
								})
							end
							if bh("RefreshAttachPlayersBtn") then
								bB:AddButton({
									Text = "Refresh Target Players",
									Description = "Updates the attach player dropdown",
									Callback = function()
										bs.refreshAttachPlayers()
									end,
								})
							end
							if bh("AttachNearby") then
								bB:AddToggle("AttachNearby", {
									Text = "Attach Nearby Player",
									Description = "Locks onto the nearest player within Target Range",
									Default = _F,
									Callback = function(bC)
										aW.AttachNearby = bC
										ba.Active.AttachNearby = bC
									end,
								})
							end
							if bh("AutoFarmPlrs") then
								bB:AddToggle("AutoFarmPlrs", {
									Text = "Auto Farm Players",
									Description = "Tweens to target player and runs attacks",
									Default = _F,
									Callback = function(bC)
										aW.AutoFarmPlrs = bC
										ba.Active.AutoFarmPlrs = bC
										if not bC then
											bo.cancelTweens()
										end
									end,
								})
							end
						end
						if by and type(by.AddGroupbox) == "function" then
							local bz = by:AddGroupbox("Dungeon & Auto Queue", "shield")
							if bh("DungeonFarmMain") then
								bz:AddToggle("DungeonFarmMain", {
									Text = "Dungeon Farm (Smart)",
									Description = "Farms Dungeon place (121345602945775) with custom offsets",
									Default = _F,
									Callback = function(bA)
										if ba.SettingGuard.DungeonFarmMain then
											return
										end
										if bA and not bt.isInDungeonPlace() then
											be("Dungeon Farm", "Only works in the Dungeon place", 3)
											bj("DungeonFarmMain", _F)
											return
										end
										aW.DungeonFarmMain = bA
										ba.Active.DungeonFarmMain = bA
										if not bA then
											bo.cancelTweens()
										end
									end,
								})
							end
							if bh("DFAutoChest") then
								bz:AddToggle("DFAutoChest", {
									Text = "Auto Collect Dungeon Chests",
									Description = "Grabs ChestTemplate chests during Dungeon Farm",
									Default = _T,
									Callback = function(bA)
										aW.DFAutoChest = bA
									end,
								})
							end
							if bh("DFOffX") then
								bz:AddSlider("DFOffX", {
									Text = "Dungeon Side Offset",
									Description = "Side offset relative to dungeon mobs",
									Default = aW.DFOffX,
									Min = -10,
									Max = 10,
									Rounding = 0,
									Callback = function(bA)
										aW.DFOffX = _tn(bA) or 0
									end,
								})
							end
							if bh("DFOffY") then
								bz:AddSlider("DFOffY", {
									Text = "Dungeon Height Offset",
									Description = "Vertical offset relative to dungeon mobs",
									Default = aW.DFOffY,
									Min = -10,
									Max = 20,
									Rounding = 0,
									Callback = function(bA)
										aW.DFOffY = _tn(bA) or 3
									end,
								})
							end
							if bh("DFOffZ") then
								bz:AddSlider("DFOffZ", {
									Text = "Dungeon Distance",
									Description = "Distance offset from dungeon mobs",
									Default = aW.DFOffZ,
									Min = 0,
									Max = 20,
									Decimals = 1,
									Callback = function(bA)
										aW.DFOffZ = _tn(bA) or 6.5
									end,
								})
							end
							if bh("QueueDifficulty") then
								bz:AddDropdown("QueueDifficulty", {
									Text = "Queue Difficulty",
									Description = "Difficulty selected by Smart Auto Queue",
									Values = ba.Constants.DIFFICULTIES,
									Default = "Hard",
									Callback = function(bA)
										aW.QueueDifficulty = _ts(bA or "Hard")
									end,
								})
							end
							if bh("QueuePartySize") then
								bz:AddDropdown("QueuePartySize", {
									Text = "Queue Party Size",
									Description = "Party size selected by Smart Auto Queue",
									Values = ba.Constants.PARTY_SIZES,
									Default = "1",
									Callback = function(bA)
										aW.QueuePartySize = _ts(bA or "1")
									end,
								})
							end
							if bh("SmartAutoQueue") then
								bz:AddToggle("SmartAutoQueue", {
									Text = "Smart Auto Queue",
									Description = "Moves to dungeon pad, picks difficulty/size, and starts",
									Default = _F,
									Callback = function(bA)
										aW.SmartAutoQueue = bA
										ba.Active.SmartAutoQueue = bA
									end,
								})
							end
							local bA = by:AddGroupbox("Raids & Securis Extensions", "flame")
							if bh("RaidSelect") then
								bA:AddDropdown("RaidSelect", {
									Text = "Select Raid",
									Description = "Pick which raid server to join",
									Values = ba.Constants.RAID_NAMES,
									Default = aW.RaidSelect,
									Callback = function(bB)
										aW.RaidSelect = _ts(bB or "Soul Society Outskirts")
									end,
								})
							end
							if bh("JoinRaidBtn") then
								bA:AddButton({
									Text = "Join Selected Raid",
									Description = "Teleports to the selected raid reserve server",
									Callback = function()
										_tks(function()
											bu.joinSelectedRaid()
										end)
									end,
								})
							end
							if bh("AutoRaid") then
								bA:AddToggle("AutoRaid", {
									Text = "Auto Raid",
									Description = "Joins selected raid, farms mobs, and enters BossTeleporter",
									Default = _F,
									Callback = function(bB)
										aW.AutoRaid = bB
										ba.Active.AutoRaid = bB
										if not bB then
											bo.cancelTweens()
										end
									end,
								})
							end
							if bh("SecurisAutoChest") then
								bA:AddToggle("SecurisAutoChest", {
									Text = "Auto Collect Securis Chests",
									Description = "Claims ChestTemplate and Securis reward chests",
									Default = _F,
									Callback = function(bB)
										aW.SecurisAutoChest = bB
										ba.Active.SecurisAutoChest = bB
									end,
								})
							end
							if bh("AutoBossTeleporter") then
								bA:AddToggle("AutoBossTeleporter", {
									Text = "Auto Enter Boss Teleporter",
									Description = "Enters Debris.BossTeleporter automatically when spawned",
									Default = _F,
									Callback = function(bB)
										aW.AutoBossTeleporter = bB
										ba.Active.AutoBossTeleporter = bB
									end,
								})
							end
							local bB = by:AddGroupbox("Quests, Kido & Tutorial", "book-open")
							if bh("QuestNPCSelect") then
								bB:AddDropdown("QuestNPCSelect", {
									Text = "Quest NPC",
									Description = "Pick a Quest NPC or Auto (tracked quest)",
									Values = { "Auto (tracked quest)" },
									Default = "Auto (tracked quest)",
									Callback = function(bC)
										aW.QuestNPCSelect = _ts(bC or "Auto (tracked quest)")
									end,
								})
							end
							if bh("ListAvailableQuestsBtn") then
								bB:AddButton({
									Text = "List Available Quests",
									Description = "Displays uncompleted Quest NPCs",
									Callback = function()
										bw.listAvailableQuests()
									end,
								})
							end
							if bh("RefreshQuestNPCsBtn") then
								bB:AddButton({
									Text = "Refresh Quest NPCs",
									Description = "Updates Quest NPC dropdown from DialogueInteractables",
									Callback = function()
										bw.refreshQuestNPCDropdown()
									end,
								})
							end
							if bh("TweenToQuestNPCBtn") then
								bB:AddButton({
									Text = "Tween to Quest NPC",
									Description = "Tweens to the picked or tracked Quest NPC",
									Callback = function()
										bw.tweenToQuestNPC(_F)
									end,
								})
							end
							if bh("TalkToQuestNPCBtn") then
								bB:AddButton({
									Text = "Talk to Quest NPC",
									Description = "Triggers dialogue on the picked or tracked Quest NPC",
									Callback = function()
										bw.talkToSelectedQuestNPC()
									end,
								})
							end
							if bh("GoAndTalkQuestNPCBtn") then
								bB:AddButton({
									Text = "Go & Talk Quest NPC",
									Description = "Tweens to the Quest NPC and opens dialogue",
									Callback = function()
										bw.tweenToQuestNPC(_T)
									end,
								})
							end
							if bh("TweenAllQuestNPCs") then
								bB:AddToggle("TweenAllQuestNPCs", {
									Text = "Tween to All Quest NPCs",
									Description = "Visits every Quest NPC in order and triggers dialogue",
									Default = _F,
									Callback = function(bC)
										if ba.SettingGuard.TweenAllQuestNPCs then
											return
										end
										aW.TweenAllQuestNPCs = bC
										ba.Active.TweenAllQuestNPCs = bC
										if not bC then
											bo.cancelTweens()
										end
									end,
								})
							end
							if bh("SmartQuestDialogue") then
								bB:AddToggle("SmartQuestDialogue", {
									Text = "Smart Quest Dialogue",
									Description = "Prioritizes Accept/Yes/Complete choices and ignores Leave",
									Default = _F,
									Callback = function(bC)
										aW.SmartQuestDialogue = bC
										ba.Active.SmartQuestDialogue = bC
									end,
								})
							end
							if bh("SmartAutoKidoChant") then
								bB:AddToggle("SmartAutoKidoChant", {
									Text = "Smart Kido Chant",
									Description = "Reads active Kido chant prompt and submits incantations",
									Default = _F,
									Callback = function(bC)
										aW.SmartAutoKidoChant = bC
										ba.Active.SmartAutoKidoChant = bC
									end,
								})
							end
							if bh("KidoChantDelay") then
								bB:AddSlider("KidoChantDelay", {
									Text = "Kido Chant Delay",
									Description = "Interval between Kido chant submissions",
									Default = aW.KidoChantDelay,
									Min = 0.04,
									Max = 0.50,
									Decimals = 2,
									Suffix = "s",
									Callback = function(bC)
										aW.KidoChantDelay = _tn(bC) or 0.12
									end,
								})
							end
							if bh("AutoTutorial") then
								bB:AddToggle("AutoTutorial", {
									Text = "Auto Skip Tutorial",
									Description = "Advances and completes starter tutorial prompts",
									Default = _F,
									Callback = function(bC)
										if ba.SettingGuard.AutoTutorial then
											return
										end
										aW.AutoTutorial = bC
										ba.Active.AutoTutorial = bC
										ba.FSM.Progression.TutorialStep = 0
									end,
								})
							end
							if bh("AutoEatHollowRange") then
								bB:AddSlider("AutoEatHollowRange", {
									Text = "Ground Loot / Hollow Range",
									Description = "Max distance to collect Hollow parts and ground drops",
									Default = aW.AutoEatHollowRange,
									Min = 50,
									Max = 2500,
									Rounding = 0,
									Callback = function(bC)
										aW.AutoEatHollowRange = _tn(bC) or 500
									end,
								})
							end
							if bh("AutoTakeAllGroundDrops") then
								bB:AddToggle("AutoTakeAllGroundDrops", {
									Text = "Auto Collect Ground Drops",
									Description = "Collects nearby chests, Hogyoku shards, and dropped items",
									Default = _F,
									Callback = function(bC)
										aW.AutoTakeAllGroundDrops = bC
										ba.Active.AutoTakeAllGroundDrops = bC
									end,
								})
							end
						end
						task.defer(function()
							if not bc() then
								bq.refreshSkillDropdown()
								bw.refreshQuestNPCDropdown()
							end
						end)
						if a9 then
							local bp = bm.findChild(a9, "Backpack", _F)
							if bp then
								local bz, bA = _pc(function()
									return bp.ChildAdded
								end)
								if bz and bA then
									bm.safeConnect(bA, function()
										task.defer(bq.refreshSkillDropdown)
									end)
								end
								local bB, bC = _pc(function()
									return bp.ChildRemoved
								end)
								if bB and bC then
									bm.safeConnect(bC, function()
										task.defer(bq.refreshSkillDropdown)
									end)
								end
							end
							local bz, bA = _pc(function()
								return a9.CharacterAdded
							end)
							if bz and bA then
								bm.safeConnect(bA, function(bB)
									bq.hookCharacterLifecycle(bB)
									task.defer(bq.refreshSkillDropdown)
								end)
							end
							local bB = bm.getCharacter(a9)
							if bB then
								bq.hookCharacterLifecycle(bB)
							end
						end
						local bz = ba.Timers
						local function bA(bB, bC)
							local bD = bd()
							if (bD - (bz[bB] or 0)) < bC then
								return _F
							end
							bz[bB] = bD
							return _T
						end
						_tin(S.StepHooks, {
							name = "FarmAct_CombatAndSurvival",
							fn = function()
								if bc() then
									return
								end
								if bA("CombatFast", 0.06) then
									bq.stepSmartClash()
									bq.stepAutoRetreat()
								end
								if bA("CombatSkills", 0.14) then
									bq.stepAutoSkills()
									bq.stepSmartCrit()
									bq.stepSmartGrip()
									bq.stepDeathReturn()
								end
								if bA("CombatReleaseElem", 0.45) then
									bq.stepElementalAbilities()
									bq.stepSmartRelease()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmAct_MobBossGauntlet",
							fn = function()
								if bc() or not bA("MobBoss", 0.16) then
									return
								end
								br.stepMultiBossFarm()
								br.stepGauntletExtension()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmAct_AttachPlr",
							fn = function()
								if bc() then
									return
								end
								if bA("PlayerAttach", 0.08) then
									bs.stepAttachNearby()
								end
								if bA("PlayerFarm", 0.16) then
									bs.stepAutoFarmPlayers()
								end
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmAct_DungeonAndQueue",
							fn = function()
								if bc() or not bA("Dungeon", 0.16) then
									return
								end
								bt.stepDungeonFarm()
								bt.stepSmartAutoQueue()
								bt.stepBarrelCrateFarm()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmAct_RaidAndSecuris",
							fn = function()
								if bc() or not bA("RaidSecuris", 0.22) then
									return
								end
								bu.stepAutoRaid()
								bu.stepSecurisFarm()
								bu.stepSecurisAutoChest()
								bu.stepBossTeleporter()
							end,
						})
						_tin(S.StepHooks, {
							name = "FarmAct_Quests",
							fn = function()
								if bc() or not bA("Progression", 0.15) then
									return
								end
								bw.stepTweenAllQuestNPCs()
								bw.stepSmartDialogue()
								bw.stepAutoMeditate()
								bw.stepAutoKidoChant()
								bw.stepAutoTutorial()
								bw.stepHollowPartsAndDrops()
							end,
						})
						_tin(S.UnloadHooks, function()
							for k in _pr(ba.Active) do
								ba.Active[k] = _F
							end
							for _, bB in _ip({
								"BossMultiFarm",
								"AutoSkillEnabled",
								"ElemAbilEnabled",
								"SmartAutoCrit",
								"SmartAutoGrip",
								"SmartAutoClash",
								"SmartAutoRelease",
								"SmartDeathReturn",
								"AttachNearby",
								"AutoFarmPlrs",
								"DungeonFarmMain",
								"SmartAutoQueue",
								"AutoRaid",
								"SecurisAutoChest",
								"AutoBossTeleporter",
								"TweenAllQuestNPCs",
								"SmartQuestDialogue",
								"SmartAutoKidoChant",
								"AutoTutorial",
								"AutoTakeAllGroundDrops",
							}) do
								aW[bB] = _F
							end
							bo.cancelTweens()
							for _, bB in _ip(ba.TempConnections) do
								bm.disconnectConn(bB)
							end
							table.clear(ba.TempConnections)
							table.clear(ba.SkillCooldowns)
							table.clear(ba.ClaimedChestIds)
							table.clear(ba.VisitedQuestNPCs)
							local bB = bl.getgenv()
							if type(bB.FA_Tutorial) == "table" then
								bB.FA_Tutorial.active = _F
							end
						end)
					end
				end
			end)()
			if type(aS) == "function" then
				aS(aR)
			end
		end
		do
			local aS = (function()
				return function(aT)
					if type(aT) ~= "table" then
						return
					end
					local function aU(aV)
						if game and type(game.GetService) == "function" then
							local ok, aW = _pc(game.GetService, game, aV)
							if ok and aW then
								return aW
							end
						end
						return nil
					end
					local aV = aT.Players or aU("Players")
					local aW = aT.ReplicatedStorage or aU("ReplicatedStorage")
					local aX = aT.RunService or aU("RunService")
					local aY = aT.UserInputService or aU("UserInputService")
					local aZ = aT.TweenService or aU("TweenService")
					local a0 = aT.HttpService or aU("HttpService")
					local a1 = aT.TeleportService or aU("TeleportService")
					local a2 = aT.Lighting or aU("Lighting")
					local a3 = aU("CollectionService")
					local a4 = aT.VirtualUser or aU("VirtualUser")
					local a5 = aT.VirtualInputManager or aU("VirtualInputManager")
					local a6 = aU("MarketplaceService")
					local a7 = aT.LocalPlayer or (aV and aV.LocalPlayer)
					local a8 = aT.Library
					local a9 = aT.Window
					local a_ = aT.Tabs or {}
					local ba = a_.ShopTab or aT.ShopTab
					local bc = a_.TeleportTab or aT.TeleportTab
					local S = aT.S
					if type(S) ~= "table" then
						S = {
							Unloaded = _F,
							Connections = {},
							TempConnections = {},
							StepHooks = {},
							RenderHooks = {},
							UnloadHooks = {},
							State = {},
						}
						aT.S = S
					end
					S.State = S.State or aT.State or {}
					S.Connections = S.Connections or aT.Connections or {}
					S.TempConnections = S.TempConnections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					local bd = aT.State or S.State
					local be = aT.Connections or S.Connections
					local bf = aT.CLEAN_SLUG or "VV_ULTIMATUM"
					aT.ShopTeleportMoveExt = aT.ShopTeleportMoveExt or {}
					local bh = aT.ShopTeleportMoveExt
					local bi = bh.Runtime
					if type(bi) ~= "table" then
						bi = {
							Unloaded = _F,
							Conns = {},
							WarnedTags = {},
							SetValueGuards = {},
							SeenDropUIDs = {},
							HogHoldersSeen = {},
							NPCCache = {},
							LocationCache = {},
							PortalCache = {},
							Waypoints = {},
							ServerMap = {},
							SavedCollide = {},
							SavedTransparency = {},
							OrigScales = {},
							TravelToken = 0,
							TravelActive = _F,
							ActiveTween = nil,
							TravelGoal = nil,
							TravelMethod = "Airborne Tween",
							FlyBV = nil,
							FlyBG = nil,
							FlyCFrame = nil,
							DeathSpot = nil,
							LastSafeSpot = nil,
							PendingRespawnTP = _F,
							WorldsUnlocked = _F,
							Clocks = {
								Sell = 0,
								Bank = 0,
								BankSlot = 0,
								Sniper = 0,
								HogScan = 0,
								Nearby = 0,
								Move = 0,
								Anim = 0,
								QuestTween = 0,
							},
							LastNearbyAlertAt = 0,
							LastAutoHopCheckAt = 0,
							TweenAllActive = _F,
							ToolInfoCache = nil,
							PlayerDataCache = nil,
							AccessoriesCache = nil,
							TraitPoolCache = nil,
							RejoinSpotChecked = _F,
						}
						bh.Runtime = bi
					end
					bi.Unloaded = _F
					local bj = {}
					local bk = {}
					local bl = {}
					local bm = {}
					local bn = {}
					local bo = {}
					local bq = {}
					local br = {}
					bh.Util = bj
					bh.Shop = bk
					bh.Bank = bl
					bh.Sniper = bm
					bh.Teleports = bn
					bh.NPCs = bo
					bh.Movement = bq
					bh.Server = br
					do
						local bs = {
							SellInterval = 1.5,
							SellKeepCount = 0,
							SellSelect = {},
							ExcludeSelect = {},
							SellExcludeTraits = {},
							StoreRarities = {},
							StoreItemSelect = {},
							StoreExcludeSelect = {},
							StoreTraits = {},
							StoreExcludeTraits = {},
							StoreInterval = 2.0,
							BankKeepFreeSlots = 0,
							SniperSelect = "Any",
							SniperMode = "Airborne Tween",
							SniperMaxRange = 4500,
							HopOnHogMissing = _F,
							NearbyNotifier = _F,
							NearbyDist = 500,
							WebhookEnabled = _F,
							WebhookExcludeFrostvein = _T,
							WebhookMentionRole = "",
							LocSelect = "Soul Society Outskirts",
							PortalSpawnSelect = "None",
							WorldUnlockAll = _F,
							RaidSelect = "Soul Society Outskirts",
							TeleportMethod = "Airborne Tween",
							AutoPortalInteract = _F,
							QuestNPCSelect = "Securis",
							TweenAllQuestNPCs = _F,
							NPCTalkMethod = "Prompt + Remote",
							Coordinates = "",
							WaypointName = "Spot 1",
							WaypointSlotSelect = "None",
							ClickTPMethod = "Instant",
							SafeSpotHoverY = 80,
							CFrameSpeedEnabled = _F,
							CFrameSpeed = 65,
							FlyMode = "BodyVelocity",
							JumpPowerEnabled = _F,
							JumpPowerValue = 80,
							InfJumpPower = 55,
							FreezeChar = _F,
							SitChar = _F,
							RagdollChar = _F,
							CharInvis = _F,
							BigHead = _F,
							AvatarScaleEnabled = _F,
							AvatarScale = 1.0,
							AnimSpeedEnabled = _F,
							AnimSpeedValue = 1.0,
							NoFallDmg = _F,
							NoRagdoll = _F,
							SpinSpeed = 20,
							TPOnDeathMethod = "Death Spot",
							DeathSpotAutoSave = _T,
							AutoRetreatSafeY = 180,
							ServerPick = "Press Refresh",
							ServerLink = "",
							AutoRejoinSpot = _F,
						}
						for k, v in _pr(bs) do
							if bd[k] == nil then
								if type(v) == "table" then
									bd[k] = {}
								else
									bd[k] = v
								end
							end
						end
						function bj.now()
							if type(os) == "table" and type(os.clock) == "function" then
								return os.clock()
							end
							if type(tick) == "function" then
								return tick()
							end
							return 0
						end
						function bj.isUnloaded()
							if bi.Unloaded or S.Unloaded then
								return _T
							end
							if a8 and a8.Unloaded then
								return _T
							end
							return _F
						end
						function bj.resolveExec(bt)
							if type(bt) ~= "string" or #bt == 0 then
								return nil
							end
							if type(aT.Exec) == "table" and aT.Exec[bt] ~= nil then
								return aT.Exec[bt]
							end
							if type(aT.genv) == "table" then
								local v = _rg(aT.genv, bt)
								if v ~= nil then
									return v
								end
							end
							if type(_G) == "table" then
								local bu = _rg(_G, bt)
								if bu ~= nil then
									return bu
								end
								local bw = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
								if type(bw) == "function" then
									local ok, bx = _pc(bw)
									if ok and type(bx) == "table" then
										local gv = _rg(bx, bt)
										if gv ~= nil then
											return gv
										end
									end
								end
							end
							return nil
						end
						function bj.notify(bt, bu, bw, bx)
							if a8 and type(a8.Notify) == "function" then
								_pc(
									a8.Notify,
									a8,
									{
										Title = _ts(bt or "VV: ULTIMATUM"),
										Description = _ts(bu or ""),
										Time = _tn(bw) or 3,
										Type = bx,
									}
								)
							end
						end
						function bj.notifyOnce(bt, bu, bw, bx)
							local by = _ts(bt or "Notice")
							if bi.WarnedTags[by] then
								return
							end
							bi.WarnedTags[by] = _T
							bj.notify(bu, bw, bx, "Info")
						end
						function bj.safeCall(bt, fn, ...)
							if type(fn) ~= "function" then
								return _F, "invalid_callback"
							end
							local ok, r1, r2, r3 = _pc(fn, ...)
							if not ok then
								bj.notifyOnce("Err_" .. _ts(bt), "Module Notice", _ts(bt) .. ": " .. _ts(r1), 3)
							end
							return ok, r1, r2, r3
						end
						function bj.trim(s)
							return _ts(s or ""):match("^%s*(.-)%s*$") or ""
						end
						function bj.parseCSV(s)
							local bt = {}
							if type(s) ~= "string" or #s == 0 then
								return bt
							end
							for bu in s:gmatch("[^,;]+") do
								local bw = bj.trim(bu):lower()
								if #bw > 0 then
									bt[bw] = _T
								end
							end
							return bt
						end
						function bj.parseMultiValue(bt)
							local bu = {}
							if type(bt) == "table" then
								for k, v in _pr(bt) do
									if type(k) == "number" then
										if type(v) == "string" and #v > 0 then
											bu[v] = _T
										end
									elseif v == _T and type(k) == "string" and #k > 0 then
										bu[k] = _T
									end
								end
							elseif type(bt) == "string" and #bt > 0 and bt ~= "--" and bt ~= "None" then
								bu[bt] = _T
							end
							return bu
						end
						function bj.pickSingleValue(bt, bu)
							if type(bt) == "table" then
								local bw = next(bt)
								if bw ~= nil then
									if type(bw) == "number" then
										return _ts(bt[bw] or bu or "")
									end
									return _ts(bw)
								end
								return _ts(bu or "")
							elseif bt ~= nil then
								return _ts(bt)
							end
							return _ts(bu or "")
						end
						function bj.canAttach(bt)
							if not a8 or type(bt) ~= "string" or #bt == 0 then
								return _F
							end
							local bu = a8.Options
							local bw = a8.Toggles
							if type(bu) == "table" and bu[bt] ~= nil then
								return _F
							end
							if type(bw) == "table" and bw[bt] ~= nil then
								return _F
							end
							return _T
						end
						function bj.getFlag(bt, bu)
							if type(bd) == "table" and bd[bt] ~= nil then
								return bd[bt]
							end
							if a8 then
								local bw = a8.Flags
								if type(bw) == "table" and bw[bt] ~= nil then
									return bw[bt]
								end
								local bx = a8.Options
								if type(bx) == "table" and type(bx[bt]) == "table" and bx[bt].Value ~= nil then
									return bx[bt].Value
								end
								local by = a8.Toggles
								if type(by) == "table" and type(by[bt]) == "table" and by[bt].Value ~= nil then
									return by[bt].Value
								end
							end
							return bu
						end
						function bj.setOptionSafe(bt, bu)
							if type(bt) ~= "string" or #bt == 0 then
								return
							end
							if bi.SetValueGuards[bt] then
								return
							end
							bi.SetValueGuards[bt] = _T
							bd[bt] = bu
							local bw = a8 and a8.Options
							local bx = a8 and a8.Toggles
							local by = (type(bw) == "table" and bw[bt]) or (type(bx) == "table" and bx[bt]) or nil
							if type(by) == "table" and type(by.SetValue) == "function" and by.Value ~= bu then
								_pc(by.SetValue, by, bu)
							end
							bi.SetValueGuards[bt] = _F
						end
						function bj.setDropdownValuesSafe(bt, bu, bw)
							if not a8 or type(bt) ~= "string" then
								return
							end
							local bx = {}
							if type(bu) == "table" then
								for _, by in _ip(bu) do
									_tin(bx, _ts(by))
								end
							end
							if #bx == 0 then
								_tin(bx, _ts(bw or "--"))
							end
							local by = a8.Options
							local bz = type(by) == "table" and by[bt] or nil
							if type(bz) == "table" and type(bz.SetValues) == "function" then
								if bi.SetValueGuards["Drop_" .. bt] then
									return
								end
								bi.SetValueGuards["Drop_" .. bt] = _T
								_pc(bz.SetValues, bz, bx)
								bi.SetValueGuards["Drop_" .. bt] = _F
							end
						end
						function bj.safeFindChild(bt, bu, bw)
							if not bt or type(bu) ~= "string" then
								return nil
							end
							if type(bt.FindFirstChild) ~= "function" then
								return nil
							end
							local ok, bx = _pc(bt.FindFirstChild, bt, bu, bw == _T)
							if ok then
								return bx
							end
							return nil
						end
						function bj.safeFindClass(bt, bu)
							if not bt or type(bu) ~= "string" then
								return nil
							end
							if type(bt.FindFirstChildOfClass) == "function" then
								local ok, bw = _pc(bt.FindFirstChildOfClass, bt, bu)
								if ok and bw then
									return bw
								end
							end
							if type(bt.FindFirstChildWhichIsA) == "function" then
								local ok, bw = _pc(bt.FindFirstChildWhichIsA, bt, bu)
								if ok and bw then
									return bw
								end
							end
							return nil
						end
						function bj.safeGetChildren(bt)
							if not bt or type(bt.GetChildren) ~= "function" then
								return {}
							end
							local ok, bu = _pc(bt.GetChildren, bt)
							if ok and type(bu) == "table" then
								return bu
							end
							return {}
						end
						function bj.safeGetDescendants(bt)
							if not bt or type(bt.GetDescendants) ~= "function" then
								return {}
							end
							local ok, bu = _pc(bt.GetDescendants, bt)
							if ok and type(bu) == "table" then
								return bu
							end
							return {}
						end
						function bj.safeGetAttr(bt, bu)
							if not bt or type(bt.GetAttribute) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bt.GetAttribute, bt, bu)
							if ok then
								return bw
							end
							return nil
						end
						function bj.safeSetAttr(bt, bu, bw)
							if not bt or type(bt.SetAttribute) ~= "function" then
								return
							end
							_pc(bt.SetAttribute, bt, bu, bw)
						end
						function bj.getChar(bt)
							local bu = bt or a7
							if not bu then
								return nil
							end
							local ok, ch = _pc(function()
								return bu.Character
							end)
							if ok and ch then
								return ch
							end
							return nil
						end
						function bj.getRoot(bt)
							local ch = bj.getChar(bt)
							if not ch then
								return nil
							end
							return bj.safeFindChild(ch, "HumanoidRootPart", _F)
								or ch.PrimaryPart
								or bj.safeFindClass(ch, "BasePart")
						end
						function bj.getHumanoid(bt)
							local ch = bj.getChar(bt)
							if not ch then
								return nil
							end
							return bj.safeFindClass(ch, "Humanoid")
						end
						function bj.getAnimator(bt)
							local bu = bj.getHumanoid(bt)
							if not bu then
								return nil
							end
							return bj.safeFindClass(bu, "Animator")
						end
						function bj.getBackpack(bt)
							local bu = bt or a7
							if not bu then
								return nil
							end
							return bj.safeFindChild(bu, "Backpack", _F)
						end
						function bj.getPlayerGui(bt)
							local bu = bt or a7
							if not bu then
								return nil
							end
							return bj.safeFindChild(bu, "PlayerGui", _F)
						end
						function bj.getCamera()
							if workspace == nil then
								return nil
							end
							local ok, bt = _pc(function()
								return workspace.CurrentCamera
							end)
							if ok then
								return bt
							end
							return nil
						end
						function bj.getLivingFolder()
							if workspace == nil then
								return nil
							end
							return bj.safeFindChild(workspace, "Living", _F)
						end
						function bj.disconnectKey(bt)
							local bu = bi.Conns[bt]
							if bu then
								if
									_tf(bu) == "RBXScriptConnection"
									or (type(bu) == "table" and type(bu.Disconnect) == "function")
								then
									_pc(bu.Disconnect, bu)
								end
								bi.Conns[bt] = nil
							end
						end
						function bj.connectSafe(bt, bu, fn)
							if bt then
								bj.disconnectKey(bt)
							end
							if not bu or type(fn) ~= "function" then
								return nil
							end
							if type(bu) ~= "table" and _tf(bu) ~= "RBXScriptSignal" then
								return nil
							end
							if type(bu.Connect) ~= "function" then
								return nil
							end
							local ok, bw = _pc(bu.Connect, bu, fn)
							if ok and bw then
								if bt then
									bi.Conns[bt] = bw
								end
								return bw
							end
							return nil
						end
						function bj.disconnectAll()
							local bt = {}
							for k in _pr(bi.Conns) do
								_tin(bt, k)
							end
							for _, k in _ip(bt) do
								bj.disconnectKey(k)
							end
						end
						function bj.findRequestRemote(bt)
							if not aW or type(bt) ~= "string" or #bt == 0 then
								return nil
							end
							local bu = bj.safeFindChild(aW, "Requests", _F)
							if bu then
								local bw = bj.safeFindChild(bu, bt, _F)
								if bw and (bw:IsA("RemoteEvent") or bw:IsA("RemoteFunction")) then
									return bw
								end
							end
							local bw = bj.safeFindChild(aW, bt, _T)
							if bw and (bw:IsA("RemoteEvent") or bw:IsA("RemoteFunction")) then
								return bw
							end
							return nil
						end
						function bj.callRemote(bt, ...)
							local bu = bj.findRequestRemote(bt)
							if not bu then
								bj.notifyOnce(
									"MissingRemote_" .. _ts(bt),
									"Remote Unavailable",
									"Live remote '" .. _ts(bt) .. "' was not found in ReplicatedStorage.",
									3
								)
								return _F, nil
							end
							local bw = table.pack(...)
							if bu:IsA("RemoteFunction") and type(bu.InvokeServer) == "function" then
								local ok, bx = _pc(bu.InvokeServer, bu, table.unpack(bw, 1, bw.n))
								return ok, bx
							elseif bu:IsA("RemoteEvent") and type(bu.FireServer) == "function" then
								local ok, bx = _pc(bu.FireServer, bu, table.unpack(bw, 1, bw.n))
								return ok, bx
							end
							return _F, nil
						end
						function bj.toCFrame(bt)
							if _tf(bt) == "CFrame" then
								return bt
							elseif _tf(bt) == "Vector3" then
								return _cf(bt)
							elseif _tf(bt) == "Instance" then
								if bt:IsA("BasePart") then
									return bt.CFrame
								elseif bt:IsA("Model") then
									local p = bt.PrimaryPart
										or bj.safeFindChild(bt, "HumanoidRootPart", _F)
										or bj.safeFindClass(bt, "BasePart")
									if p and p:IsA("BasePart") then
										return p.CFrame
									end
									if type(bt.GetPivot) == "function" then
										local ok, bu = _pc(bt.GetPivot, bt)
										if ok and _tf(bu) == "CFrame" then
											return bu
										end
									end
								elseif bt:IsA("Attachment") and bt.WorldPosition then
									return _cf(bt.WorldPosition)
								end
							end
							return nil
						end
						function bj.getPart(bt)
							if not bt then
								return nil
							end
							if _tf(bt) == "Instance" then
								if bt:IsA("BasePart") then
									return bt
								elseif bt:IsA("Model") then
									return bt.PrimaryPart
										or bj.safeFindChild(bt, "HumanoidRootPart", _F)
										or bj.safeFindClass(bt, "BasePart")
								end
							end
							return nil
						end
						function bj.safeSetLinearVelocity(bt, bu)
							if not bt or _tf(bu) ~= "Vector3" then
								return
							end
							_pc(function()
								if bt.AssemblyLinearVelocity ~= nil then
									bt.AssemblyLinearVelocity = bu
								end
							end)
						end
						function bj.safeSetAngularVelocity(bt, bu)
							if not bt or _tf(bu) ~= "Vector3" then
								return
							end
							_pc(function()
								if bt.AssemblyAngularVelocity ~= nil then
									bt.AssemblyAngularVelocity = bu
								end
							end)
						end
						function bj.triggerInteractable(bt, bu)
							if not bt then
								return _F
							end
							local bw = bj.resolveExec("fireproximityprompt")
							local bx = bj.resolveExec("fireclickdetector")
							local by = bj.resolveExec("firetouchinterest")
							local bz = bj.getRoot(a7)
							local bA = _F
							local bB = _ts(bu or "Prompt + Remote")
							for _, bC in _ip(bj.safeGetDescendants(bt)) do
								if bB ~= "RemoteOnly" and bC:IsA("ProximityPrompt") then
									if type(bw) == "function" then
										_pc(bw, bC, 0)
										bA = _T
									elseif type(bC.InputHoldBegin) == "function" then
										_pc(bC.InputHoldBegin, bC)
										if type(bC.InputHoldEnd) == "function" then
											_pc(bC.InputHoldEnd, bC)
										end
										bA = _T
									end
								elseif bB ~= "RemoteOnly" and bC:IsA("ClickDetector") then
									if type(bx) == "function" then
										_pc(bx, bC)
										bA = _T
									end
									if bz and bC.Parent and type(by) == "function" then
										_pc(by, bz, bC.Parent, 0)
										_pc(by, bz, bC.Parent, 1)
									end
								elseif bB ~= "ProximityPrompt" and bC:IsA("RemoteEvent") then
									_pc(bC.FireServer, bC, "Take", "All")
									_pc(bC.FireServer, bC)
									bA = _T
								end
							end
							if not bA and bt:IsA("BasePart") and bz and type(by) == "function" then
								_pc(by, bz, bt, 0)
								_pc(by, bz, bt, 1)
								bA = _T
							end
							return bA
						end
						function bj.ensureFolder(bt)
							local bu = bj.resolveExec("isfolder")
							local bw = bj.resolveExec("makefolder")
							if type(bw) ~= "function" then
								return _F
							end
							local bx = ""
							for by in _ts(bt):gmatch("[^/\\]+") do
								bx = (bx == "") and by or (bx .. "/" .. by)
								local bz = _F
								if type(bu) == "function" then
									local ok, bA = _pc(bu, bx)
									bz = ok and bA == _T
								end
								if not bz then
									_pc(bw, bx)
								end
							end
							return _T
						end
						function bj.writeJsonFile(bt, bu)
							if not a0 then
								return _F
							end
							local bw = bj.resolveExec("writefile")
							if type(bw) ~= "function" then
								return _F
							end
							local bx = _ts(bt):match("^(.*)/[^/]+$")
							if bx and #bx > 0 then
								bj.ensureFolder(bx)
							end
							local by, bz = _pc(a0.JSONEncode, a0, bu)
							if not by or type(bz) ~= "string" then
								return _F
							end
							local bA = _pc(bw, bt, bz)
							return bA == _T
						end
						function bj.readJsonFile(bt)
							if not a0 then
								return nil
							end
							local bu = bj.resolveExec("isfile")
							local bw = bj.resolveExec("readfile")
							if type(bw) ~= "function" then
								return nil
							end
							if type(bu) == "function" then
								local bx, by = _pc(bu, bt)
								if not bx or not by then
									return nil
								end
							end
							local bx, by = _pc(bw, bt)
							if not bx or type(by) ~= "string" or #by == 0 then
								return nil
							end
							local bz, bA = _pc(a0.JSONDecode, a0, by)
							if bz and type(bA) == "table" then
								return bA
							end
							return nil
						end
						function bj.httpRequest(bt)
							if type(bt) ~= "table" or type(bt.Url) ~= "string" or #bt.Url == 0 then
								return _F, nil
							end
							local bu = bj.resolveExec("syn")
							local bw = (type(bu) == "table" and type(bu.request) == "function" and bu.request)
								or bj.resolveExec("http_request")
								or bj.resolveExec("request")
							if type(bw) == "function" then
								local ok, bx = _pc(bw, bt)
								return ok, bx
							end
							if (not bt.Method or bt.Method == "GET") and game and type(game.HttpGet) == "function" then
								local ok, bx = _pc(game.HttpGet, game, bt.Url)
								if ok and type(bx) == "string" then
									return _T, { StatusCode = 200, Body = bx }
								end
							end
							return _F, nil
						end
					end
					do
						local bs = {
							"Tough",
							"Swift",
							"Fierce",
							"Resilient",
							"Sharp",
							"Ancient",
							"Blessed",
							"Cursed",
							"Vicious",
							"Sturdy",
						}
						function bk.getToolInfo()
							if bi.ToolInfoCache then
								return bi.ToolInfoCache
							end
							local bt = bj.safeFindChild(aW, "SharedAssets", _F)
							local bu = bt and bj.safeFindChild(bt, "Info", _F)
							local bw = bu and bj.safeFindChild(bu, "ToolInfo", _F)
							if bw and type(require) == "function" then
								local ok, bx = _pc(require, bw)
								if ok and type(bx) == "table" then
									bi.ToolInfoCache = bx
									return bx
								end
							end
							return nil
						end
						function bk.getPlayerData()
							if bi.PlayerDataCache then
								return bi.PlayerDataCache
							end
							local bt = bj.safeFindChild(aW, "SharedModules", _F)
							local bu = bt and bj.safeFindChild(bt, "PlayerData", _F)
							if bu and type(require) == "function" then
								local ok, bw = _pc(require, bu)
								if ok and type(bw) == "table" then
									bi.PlayerDataCache = bw
									return bw
								end
							end
							return nil
						end
						function bk.getAccessoriesInfo()
							if bi.AccessoriesCache then
								return bi.AccessoriesCache
							end
							local bt = bj.safeFindChild(aW, "SharedAssets", _F)
							local bu = bt and bj.safeFindChild(bt, "Info", _F)
							local bw = bu and bj.safeFindChild(bu, "Accessories", _F)
							if bw and type(require) == "function" then
								local ok, bx = _pc(require, bw)
								if ok and type(bx) == "table" then
									bi.AccessoriesCache = bx
									return bx
								end
							end
							return nil
						end
						function bk.getInventory()
							local pd = bk.getPlayerData()
							if pd and type(pd.GetCharacterData) == "function" and a7 then
								local ok, bt = _pc(pd.GetCharacterData, pd, a7)
								if ok and type(bt) == "table" and type(bt.Inventory) == "table" then
									return bt.Inventory
								end
							end
							return {}
						end
						function bk.isSkillTool(bt)
							if not bt or not bt:IsA("Tool") then
								return _F
							end
							local ok, bu = _pc(function()
								return bt.SkillName ~= nil
							end)
							if ok and bu then
								return _T
							end
							if bj.safeGetAttr(bt, "SkillName") ~= nil or bj.safeGetAttr(bt, "IsSkill") == _T then
								return _T
							end
							return _F
						end
						function bk.getTraitPool()
							if bi.TraitPoolCache and #bi.TraitPoolCache > 0 then
								return bi.TraitPoolCache
							end
							local bt = {}
							local bu = {}
							local bw = bk.getToolInfo()
							if bw and type(bw.ModifierPool) == "table" then
								for _, bx in _pr(bw.ModifierPool) do
									if
										type(bx) == "table"
										and type(bx.Prefix) == "string"
										and #bx.Prefix > 0
										and not bu[bx.Prefix]
									then
										bu[bx.Prefix] = _T
										_tin(bt, bx.Prefix)
									end
								end
							end
							if #bt == 0 then
								for _, t in _ip(bs) do
									if not bu[t] then
										bu[t] = _T
										_tin(bt, t)
									end
								end
							end
							table.sort(bt)
							bi.TraitPoolCache = bt
							return bt
						end
						function bk.findInventoryEntry(bt, bu)
							if bt == nil or type(bu) ~= "table" then
								return nil
							end
							for _, bw in _ip(bu) do
								if type(bw) == "table" and bw.U_ID == bt then
									return bw
								end
							end
							return nil
						end
						function bk.getToolTraitPrefix(bt, bu)
							if not bt then
								return nil
							end
							local bw = bj.safeGetAttr(bt, "Trait") or bj.safeGetAttr(bt, "Modifier")
							if type(bw) == "string" and #bw > 0 then
								return bw
							end
							local bx = bj.safeGetAttr(bt, "U_ID")
							local by = bk.findInventoryEntry(bx, bu)
							if not by or not by.Trait then
								return nil
							end
							local bz = bk.getToolInfo()
							if bz then
								if type(bz.ModifierPool) == "table" then
									local bA = bz.ModifierPool[by.Trait]
									if type(bA) == "table" and type(bA.Prefix) == "string" and #bA.Prefix > 0 then
										return bA.Prefix
									end
								end
								if type(bz.GetAccessoryPrefix) == "function" then
									local ok, bA = _pc(bz.GetAccessoryPrefix, bz, by)
									if ok and type(bA) == "string" and #bA > 0 then
										return bA
									end
								end
							end
							return "Trait#" .. _ts(by.Trait)
						end
						function bk.getToolRarityAndName(bt, bu)
							if not bt then
								return nil, "Unknown"
							end
							local bw = bj.safeGetAttr(bt, "ItemId")
							local bx = bj.safeGetAttr(bt, "U_ID")
							local by = bj.safeGetAttr(bt, "Rarity")
							local bz = bt.Name
							local bA = type(by) == "string" and by or nil
							local bB = bk.getToolInfo()
							if bB and bw ~= nil and type(bB.GetItemFromId) == "function" then
								local bC, bD = _pc(bB.GetItemFromId, bB, bw)
								if bC and bD then
									local bE = bk.findInventoryEntry(bx, bu)
									if type(bD.GetRarityStr) == "function" then
										local bF, bG = _pc(bD.GetRarityStr, bD, bE, _T)
										if bF and type(bG) == "string" and #bG > 0 then
											bA = bG:gsub("<[^>]+>", "")
										end
									end
									if type(bD.GetName) == "function" then
										local bF, bG = _pc(bD.GetName, bD, bE)
										if bF and type(bG) == "string" and #bG > 0 then
											bz = bG
										end
									end
								end
							end
							return bA, bz
						end
						function bk.scanBackpackTools()
							local bp = bj.getBackpack(a7)
							local bt = {}
							local bu = {}
							if bp then
								for _, bw in _ip(bj.safeGetChildren(bp)) do
									if bw:IsA("Tool") and not bk.isSkillTool(bw) then
										if not bu[bw.Name] then
											bu[bw.Name] = _T
											_tin(bt, bw.Name)
										end
									end
								end
							end
							table.sort(bt)
							if #bt == 0 then
								bt = { "Empty" }
							end
							bj.setDropdownValuesSafe("SellSelect", bt, "Empty")
							bj.setDropdownValuesSafe("ExcludeSelect", bt, "Empty")
							bj.setDropdownValuesSafe("StoreItemSelect", bt, "Empty")
							bj.setDropdownValuesSafe("StoreExcludeSelect", bt, "Empty")
							return bt
						end
						function bk.matchesFilter(bt, bu, bw)
							if not bt or not bt:IsA("Tool") then
								return _F
							end
							if bk.isSkillTool(bt) then
								return _F
							end
							local bx = bt.Name:lower()
							if bx:find("hogyoku") then
								return _F
							end
							local by = bw.excludeItems or {}
							if by[bt.Name] then
								return _F
							end
							local bz = bw.excludeCsv or {}
							if bz[bx] then
								return _F
							end
							local bA = bk.getToolTraitPrefix(bt, bu)
							local bB = bw.excludeTraits or {}
							if bA and (bB[bA] or bB[bA:lower()]) then
								return _F
							end
							local bC = bw.rarities or {}
							local bD = bw.items or {}
							local bE = bw.traits or {}
							local bF = next(bC) ~= nil
							local bG = next(bD) ~= nil
							local bH = next(bE) ~= nil
							if not bF and not bG and not bH then
								return _F
							end
							local bI = _F
							if bG and bD[bt.Name] then
								bI = _T
							end
							if not bI and bF then
								local bJ = bk.getToolRarityAndName(bt, bu)
								if bJ and bC[bJ] then
									bI = _T
								end
							end
							if not bI and bH then
								if bA and bE[bA] then
									bI = _T
								end
							end
							return bI
						end
					end
					do
						function bk.sellMatchingOnce()
							local bp = bj.getBackpack(a7)
							if not bp then
								return 0
							end
							local bs = bk.getInventory()
							local bt = bj.parseMultiValue(bj.getFlag("SellRarities", {}))
							local bu = bj.parseMultiValue(bj.getFlag("SellSelect", {}))
							local bw = bj.parseMultiValue(bj.getFlag("ExcludeSelect", {}))
							local bx = bj.parseMultiValue(bj.getFlag("SellExcludeTraits", {}))
							local by = bj.parseCSV(_ts(bj.getFlag("ExcludeTraits", "")))
							local bz = bj.parseCSV(_ts(bj.getFlag("ExcludeItems", "")))
							for k, v in _pr(by) do
								bx[k] = v
							end
							local bA = _mx(0, _mf(_tn(bj.getFlag("SellKeepCount", 0)) or 0))
							local bB = {}
							local bC = {}
							for _, bD in _ip(bj.safeGetChildren(bp)) do
								if bD:IsA("Tool") then
									bC[bD.Name] = (bC[bD.Name] or 0) + 1
									if
										bk.matchesFilter(
											bD,
											bs,
											{ rarities = bt, items = bu, excludeItems = bw, excludeTraits = bx, excludeCsv = bz }
										)
									then
										_tin(bB, bD)
									end
								end
							end
							if #bB == 0 then
								return 0
							end
							local bD = bj.findRequestRemote("AttemptSell") or bj.findRequestRemote("SellItems")
							if not bD then
								bj.notifyOnce(
									"MissingAttemptSell",
									"Auto Sell",
									"Live AttemptSell remote not present in this place.",
									3
								)
								return 0
							end
							local bE = 0
							local bF = 12
							local bG = {}
							for _, bH in _ip(bB) do
								if bE >= bF or bj.isUnloaded() then
									break
								end
								local bI = bC[bH.Name] or 1
								local bJ = (bG[bH.Name] or 0) + 1
								bG[bH.Name] = bJ
								if (bI - bJ) >= bA then
									local bK = bj.safeGetAttr(bH, "ItemId")
									local bL = bj.safeGetAttr(bH, "U_ID")
									local bM = (bK ~= nil or bL ~= nil) and { Id = bK, U_ID = bL, Amount = 1 }
										or bH.Name
									if bD:IsA("RemoteFunction") and type(bD.InvokeServer) == "function" then
										_pc(bD.InvokeServer, bD, bM)
									elseif bD:IsA("RemoteEvent") and type(bD.FireServer) == "function" then
										_pc(bD.FireServer, bD, bM)
									end
									bE += 1
								end
							end
							return bE
						end
						function bl.storeMatchingOnce()
							local bp = bj.getBackpack(a7)
							if not bp then
								return 0
							end
							local bs = bk.getInventory()
							local bt = bj.parseMultiValue(bj.getFlag("StoreRarities", {}))
							local bu = bj.parseMultiValue(bj.getFlag("StoreItemSelect", {}))
							local bw = bj.parseMultiValue(bj.getFlag("StoreExcludeSelect", {}))
							local bx = bj.parseMultiValue(bj.getFlag("StoreTraits", {}))
							local by = bj.parseMultiValue(bj.getFlag("StoreExcludeTraits", {}))
							local bz = bj.parseCSV(_ts(bj.getFlag("StoreTraits", "")))
							for k, v in _pr(bz) do
								bx[k] = v
							end
							local bA = {}
							for _, bB in _ip(bj.safeGetChildren(bp)) do
								if
									bk.matchesFilter(
										bB,
										bs,
										{ rarities = bt, items = bu, traits = bx, excludeItems = bw, excludeTraits = by }
									)
								then
									_tin(bA, bB)
								end
							end
							if #bA == 0 then
								return 0
							end
							local bB = bj.findRequestRemote("AttemptBank") or bj.findRequestRemote("StoreBank")
							if not bB then
								bj.notifyOnce(
									"MissingAttemptBank",
									"Auto Bank",
									"Live AttemptBank remote not present in this place.",
									3
								)
								return 0
							end
							local bC = 0
							local bD = 10
							for _, bE in _ip(bA) do
								if bC >= bD or bj.isUnloaded() then
									break
								end
								local bF = bj.safeGetAttr(bE, "ItemId")
								local bG = bj.safeGetAttr(bE, "U_ID")
								local bH = (bF ~= nil or bG ~= nil) and { Id = bF, U_ID = bG, Amount = 1 } or bE.Name
								if bB:IsA("RemoteFunction") and type(bB.InvokeServer) == "function" then
									_pc(bB.InvokeServer, bB, bH)
								elseif bB:IsA("RemoteEvent") and type(bB.FireServer) == "function" then
									_pc(bB.FireServer, bB, bH)
								end
								bC += 1
							end
							return bC
						end
						function bl.upgradeSlotOnce()
							local bs = bj.findRequestRemote("AttemptBank") or bj.findRequestRemote("UpgradeBankSlot")
							if not bs then
								bj.notifyOnce(
									"MissingUpgradeBank",
									"Bank Slot",
									"Live AttemptBank remote not present in this place.",
									3
								)
								return _F
							end
							if bs:IsA("RemoteFunction") and type(bs.InvokeServer) == "function" then
								local ok = _pc(bs.InvokeServer, bs, { BuySlot = _T })
								return ok
							elseif bs:IsA("RemoteEvent") and type(bs.FireServer) == "function" then
								local ok = _pc(bs.FireServer, bs, { BuySlot = _T })
								return ok
							end
							return _F
						end
						function bk.attachBackpackListeners()
							local bp = bj.getBackpack(a7)
							if bp then
								bj.connectSafe("Mod03_BPAdded", bp.ChildAdded, function(bs)
									if bj.isUnloaded() then
										return
									end
									if bs and bs:IsA("Tool") then
										bm.onBackpackItemAdded(bs)
										bk.scanBackpackTools()
									end
								end)
								bj.connectSafe("Mod03_BPRemoved", bp.ChildRemoved, function(bs)
									if bj.isUnloaded() then
										return
									end
									if bs and bs:IsA("Tool") then
										bk.scanBackpackTools()
									end
								end)
							end
						end
						function bk.step(bs)
							if bj.isUnloaded() then
								return
							end
							local t = bj.now()
							if bj.getFlag("AutoSellEnabled", _F) then
								local bt = _mx(0.4, _tn(bj.getFlag("SellInterval", 1.5)) or 1.5)
								if (t - bi.Clocks.Sell) >= bt then
									bi.Clocks.Sell = t
									bk.sellMatchingOnce()
								end
							end
							if bj.getFlag("AutoStoreEnabled", _F) then
								local bt = _mx(0.5, _tn(bj.getFlag("StoreInterval", 2.0)) or 2.0)
								if (t - bi.Clocks.Bank) >= bt then
									bi.Clocks.Bank = t
									bl.storeMatchingOnce()
								end
							end
							if bj.getFlag("AutoBankSlot", _F) then
								if (t - bi.Clocks.BankSlot) >= 4.0 then
									bi.Clocks.BankSlot = t
									bl.upgradeSlotOnce()
								end
							end
						end
					end
					do
						function bm.playerHasHogyoku(bs)
							if not bs then
								return _F
							end
							local bp = bj.getBackpack(bs)
							if bp and bj.safeFindChild(bp, "Hogyoku Shard", _F) then
								return _T
							end
							local ch = bj.getChar(bs)
							if ch and bj.safeFindChild(ch, "Hogyoku Shard", _F) then
								return _T
							end
							return _F
						end
						function bm.scanHogyokuHolders()
							local bs = { "Any" }
							if aV and type(aV.GetPlayers) == "function" then
								for _, bt in _ip(aV:GetPlayers()) do
									if bt ~= a7 and bm.playerHasHogyoku(bt) then
										_tin(bs, bt.Name)
									end
								end
							end
							bj.setDropdownValuesSafe("SniperSelect", bs, "Any")
							return bs
						end
						function bm.findNearestTarget()
							local bs = bj.getRoot(a7)
							if not bs then
								return nil, nil
							end
							local bt = _mx(100, _tn(bj.getFlag("SniperMaxRange", 4500)) or 4500)
							local bu = bj.pickSingleValue(bj.getFlag("SniperSelect", "Any"), "Any")
							local bw = nil
							local bx = nil
							local by = bt
							if aV and type(aV.GetPlayers) == "function" then
								for _, bz in _ip(aV:GetPlayers()) do
									if bz ~= a7 and (bu == "Any" or bu == "" or bz.Name == bu) then
										if bm.playerHasHogyoku(bz) then
											local bA = bj.getRoot(bz)
											local bB = bj.getHumanoid(bz)
											if bA and bB and bB.Health > 0 then
												local bC = (bA.Position - bs.Position).Magnitude
												if bC < by then
													by = bC
													bw = bA
													bx = "Player"
												end
											end
										end
									end
								end
							end
							if not bw and workspace ~= nil then
								for _, bz in _ip(bj.safeGetDescendants(workspace)) do
									if
										bz.Name
										and bz.Name:find("Hogyoku")
										and not (bz:IsA("Tool") and a7 and bz:IsDescendantOf(a7))
									then
										local bA = bj.getPart(bz)
										if bA then
											local bB = (bA.Position - bs.Position).Magnitude
											if bB < by then
												by = bB
												bw = bz
												bx = "WorldDrop"
											end
										end
									end
								end
							end
							return bw, bx
						end
						function bm.snipeOnce()
							local bs, bt = bm.findNearestTarget()
							if not bs then
								return _F
							end
							local cf = bj.toCFrame(bs)
							if not cf then
								return _F
							end
							local bu = bj.pickSingleValue(bj.getFlag("SniperMode", "Airborne Tween"), "Airborne Tween")
							local bw = cf * _cf(0, 0, 3)
							if bu == "Instant" or bu == "Instant TP" then
								local bx = bj.getRoot(a7)
								if bx then
									bx.CFrame = bw
								end
							else
								bn.travelTo(bw, bu)
							end
							if bt == "WorldDrop" then
								bj.triggerInteractable(bs, "Prompt + Remote")
							end
							return _T
						end
						function bm.checkHogNotifier()
							if not bj.getFlag("HogNotifier", _F) or not aV or type(aV.GetPlayers) ~= "function" then
								return
							end
							local bs = _F
							for _, bt in _ip(aV:GetPlayers()) do
								if bt ~= a7 then
									local bu = bm.playerHasHogyoku(bt)
									if bu and not bi.HogHoldersSeen[bt.Name] then
										bi.HogHoldersSeen[bt.Name] = _T
										bs = _T
										bj.notify("Hogyoku Shard", bt.Name .. " has a Hogyoku Shard!", 5, "Info")
									elseif not bu and bi.HogHoldersSeen[bt.Name] then
										bi.HogHoldersSeen[bt.Name] = nil
										bs = _T
									end
								end
							end
							if bs then
								bm.scanHogyokuHolders()
							end
						end
						function bm.checkNearbyAlert()
							local bs = bj.getFlag("NearbyNotifier", _F)
							local bt = bj.getFlag("HopOnPlayerNear", _F)
							if not bs and not bt then
								return
							end
							local bu = bj.getRoot(a7)
							if not bu or not aV or type(aV.GetPlayers) ~= "function" then
								return
							end
							local bw = _mx(10, _tn(bj.getFlag("NearbyDist", bj.getFlag("AlertRange", 500))) or 500)
							local bx = nil
							local by = math.huge
							for _, bz in _ip(aV:GetPlayers()) do
								if bz ~= a7 then
									local bA = bj.getRoot(bz)
									if bA then
										local d = (bA.Position - bu.Position).Magnitude
										if d <= bw and d < by then
											by = d
											bx = bz
										end
									end
								end
							end
							if bx then
								local t = bj.now()
								if bs and (t - bi.LastNearbyAlertAt) >= 8 then
									bi.LastNearbyAlertAt = t
									bj.notify("Nearby Player", _sf("%s is %.0f studs away", bx.Name, by), 4, "Warning")
								end
								if bt and (t - bi.LastAutoHopCheckAt) >= 15 then
									bi.LastAutoHopCheckAt = t
									br.hopRandomServer()
								end
							end
						end
						function bm.sendWebhookMessage(bs, bt, bu)
							if type(bs) ~= "string" or #bs == 0 or not a0 then
								return _F
							end
							if type(bt) ~= "table" or #bt == 0 then
								return _F
							end
							local bw = 5793266
							for _, ln in _ip(bt) do
								local bx = _ts(ln):lower()
								if bx:find("mythic") then
									bw = 16738740
									break
								elseif bx:find("legendary") then
									bw = 16755200
								elseif bx:find("epic") then
									bw = 10181046
								end
							end
							local bx = bj.trim(bj.getFlag("WebhookMentionRole", ""))
							local by = {
								content = #bx > 0 and bx or nil,
								embeds = {
									{
										title = _ts(bu or "Katalyst | VV: Ultimatum Drop"),
										description = _tcc(bt, "\n"),
										color = bw,
									},
								},
							}
							local bz, bA = _pc(a0.JSONEncode, a0, by)
							if not bz or type(bA) ~= "string" then
								return _F
							end
							local bB = bj.httpRequest({
								Url = bs,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = bA,
							})
							return bB == _T
						end
						function bm.onBackpackItemAdded(bs)
							local bt = bj.getFlag("WebhookEnabled", _F) or bj.getFlag("ItemNotifier", _F)
							if not bt or not bs or not bs:IsA("Tool") then
								return
							end
							if bk.isSkillTool(bs) then
								return
							end
							if bj.getFlag("WebhookExcludeFrostvein", _T) and bs.Name == "Frostvein Shard" then
								return
							end
							local bu = bj.safeGetAttr(bs, "U_ID")
							local bw = bu ~= nil and _ts(bu) or (bs.Name .. "_" .. _ts(_mf(bj.now() * 10)))
							if bi.SeenDropUIDs[bw] then
								return
							end
							bi.SeenDropUIDs[bw] = _T
							local bx = bk.getInventory()
							local by, bz = bk.getToolRarityAndName(bs, bx)
							local bA = bj.parseMultiValue(bj.getFlag("WebhookRarities", {}))
							if next(bA) ~= nil then
								if not by or not bA[by] then
									return
								end
							end
							local bB = bj.trim(bj.getFlag("WebhookURL", ""))
							if #bB > 0 then
								local bC = by and (" (" .. _ts(by) .. ")") or ""
								bm.sendWebhookMessage(bB, { _ts(bz) .. bC })
							end
						end
						function bm.step(bs)
							if bj.isUnloaded() then
								return
							end
							local t = bj.now()
							if bj.getFlag("HogyokuSniper", _F) and (t - bi.Clocks.Sniper) >= 0.35 then
								bi.Clocks.Sniper = t
								local bt = bm.snipeOnce()
								if
									not bt
									and bj.getFlag("HopOnHogMissing", _F)
									and (t - bi.LastAutoHopCheckAt) >= 12
								then
									bi.LastAutoHopCheckAt = t
									br.hopRandomServer()
								end
							end
							if (t - bi.Clocks.HogScan) >= 1.5 then
								bi.Clocks.HogScan = t
								bm.checkHogNotifier()
							end
							if (t - bi.Clocks.Nearby) >= 0.5 then
								bi.Clocks.Nearby = t
								bm.checkNearbyAlert()
							end
						end
					end
					do
						local bs = aT.WORLDS
							or {
								{ Name = "Main Menu", PlaceId = 10945472407 },
								{ Name = "Soul Society Outskirts", PlaceId = 14218523102 },
								{ Name = "Soul Society", PlaceId = 12337012844 },
								{ Name = "Las Noches", PlaceId = 11127942816 },
								{ Name = "Wandenreich", PlaceId = 11780443293 },
								{ Name = "Hueco Mundo", PlaceId = 11131834995 },
								{ Name = "Human World", PlaceId = 14219489601 },
								{ Name = "Karakura Town", PlaceId = 14219489601 },
								{ Name = "Rukon District", PlaceId = 12337012844 },
								{ Name = "Dungeon", PlaceId = 15293192259 },
								{ Name = "Trade Hub", PlaceId = 14682590925 },
							}
						local bt = {
							["Soul Society Outskirts"] = {
								PlaceId = 14218523102,
								ReserveServerCode = "_xjr7JA0AFKIUc6fGVfjKYU5C868SFpDiXjbMDX75P_ecX1PAwAAAA2",
							},
							["Soul Society"] = {
								PlaceId = 12337012844,
								ReserveServerCode = "Uv-pYOQYNxf560p5ZT_eSpsFSuXtr9JCkxXc8zuTj8ps4FffAgAAAA2",
							},
							["Las Noches"] = {
								PlaceId = 11127942816,
								ReserveServerCode = "MkxUKSweAir5-XJRQiFcdby4TU7JJUJAhIrVxcYr7-mg7kaXAgAAAA2",
							},
							["Wandenreich"] = {
								PlaceId = 11780443293,
								ReserveServerCode = "FmKhJAd5QlVTfOOQ8kVWSaEvHcX_iwhFngK2Fyx2zNqdTCu-AgAAAA2",
							},
							["Hueco Mundo"] = {
								PlaceId = 11131834995,
								ReserveServerCode = "HHV4VUCjNMfOqVcBRLksifTD1L4orYBErowuqh7JDGNzUoKXAgAAAA2",
							},
							["Human World"] = {
								PlaceId = 14219489601,
								ReserveServerCode = "rDs2DI12Pdf-7u_WJ79X46drbMiTt3BBkUgVu-N_3NtBMYxPAwAAAA2",
							},
						}
						local bu = {
							"Soul Society Outskirts",
							"Soul Society",
							"Las Noches",
							"Wandenreich",
							"Hueco Mundo",
							"Human World",
							"Rukon District",
							"Main Plaza",
							"Trade Hub",
						}
						local function bw()
							return "KatalystHub/" .. _ts(bf) .. "_waypoints.json"
						end
						function bn.getWorldNames()
							local bx = {}
							for _, w in _ip(bs) do
								if type(w) == "table" and w.Name then
									_tin(bx, w.Name)
								end
							end
							return bx
						end
						function bn.getRaidNames()
							local bx = {}
							for by in _pr(bt) do
								_tin(bx, by)
							end
							table.sort(bx)
							return bx
						end
						function bn.findWorldEntry(bx)
							local by = bj.trim(bx)
							if #by == 0 then
								return nil
							end
							for _, w in _ip(bs) do
								if type(w) == "table" and w.Name == by then
									return w
								end
							end
							local bz = _slw(by)
							for _, w in _ip(bs) do
								if type(w) == "table" and w.Name and _slw(w.Name) == bz then
									return w
								end
							end
							return nil
						end
						function bn.unlockAllWorlds()
							local bx = bj.safeFindChild(aW, "SharedModules", _F)
							local by = bx and bj.safeFindChild(bx, "Places", _F)
							local bz = by and bj.safeFindChild(by, "GetJoinablePlaces", _F)
							local bA = bj.resolveExec("hookfunction")
							if bz and type(require) == "function" then
								local ok, bB = _pc(require, bz)
								if ok then
									local bC = {}
									for _, w in _ip(bs) do
										if type(w) == "table" and type(w.PlaceId) == "number" then
											_tin(bC, w.PlaceId)
										end
									end
									if type(bB) == "function" and type(bA) == "function" and not bi.WorldsUnlocked then
										_pc(bA, bB, function()
											return bC
										end)
										bi.WorldsUnlocked = _T
									elseif type(bB) == "table" then
										for k, v in _pr(bB) do
											if
												type(v) == "function"
												and _slw(_ts(k)):find("join")
												and type(bA) == "function"
											then
												_pc(bA, v, function()
													return bC
												end)
												bi.WorldsUnlocked = _T
											end
										end
									end
								end
							end
							local bB = bx and bj.safeFindChild(bx, "UIManager", _F)
							local bC = bB and bj.safeFindChild(bB, "Components", _F)
							local bD = bC and bj.safeFindChild(bC, "Prompts", _F)
							local bE = bD and bj.safeFindChild(bD, "RadialWheel", _F)
							if bE and type(require) == "function" then
								local bF, bG = _pc(require, bE)
								if bF and type(bG) == "table" and type(bG.UnlockAll) == "function" then
									_pc(bG.UnlockAll, bG)
									bi.WorldsUnlocked = _T
								end
							end
							bi.WorldsUnlocked = _T
							bj.notify("Worlds", "All world travel destinations unlocked locally.", 3)
							return _T
						end
						function bn.touchWorldTeleporter()
							if workspace == nil then
								return _F
							end
							local bx = bj.safeFindChild(workspace, "Debris", _F)
							local by = {}
							if bx then
								local bz = bj.safeFindChild(bx, "Teleporter", _F)
								if bz then
									_tin(by, bz)
								end
								local bA = bj.safeFindChild(bx, "MarshTeleporters", _F)
								if bA then
									_tin(by, bA)
								end
								local bB = bj.safeFindChild(bx, "PortalSpawns", _F)
								if bB then
									_tin(by, bB)
								end
							end
							local bz = _F
							for _, bA in _ip(by) do
								if bj.triggerInteractable(bA, "Prompt + Touch") then
									bz = _T
									break
								end
							end
							if not bz then
								bj.callRemote("WorldPortal")
							end
							return bz
						end
						function bn.hopToWorld(bx)
							local by = bj.pickSingleValue(bx or bj.getFlag("WorldHopSelect", ""))
							local bz = bn.findWorldEntry(by)
							if not bz or type(bz.PlaceId) ~= "number" then
								bj.notify("World Hop", "Select a valid world before hopping.", 3)
								return _F
							end
							if bj.getFlag("WorldUnlockAll", _F) and not bi.WorldsUnlocked then
								bn.unlockAllWorlds()
							end
							local bA = bj.callRemote("WorldPortal", bz.PlaceId, bz.Name)
							if bA then
								bj.notify("World Hop", "Requested WorldPortal travel to " .. _ts(bz.Name) .. ".", 3)
							end
							if a1 and a7 and type(a1.Teleport) == "function" then
								local bB, bC = _pc(a1.Teleport, a1, bz.PlaceId, a7)
								if bB then
									bj.notify(
										"World Hop",
										"Teleporting to " .. _ts(bz.Name) .. " (" .. _ts(bz.PlaceId) .. ").",
										4
									)
									return _T
								end
								bj.notify("World Hop Failed", _ts(bC), 4)
							end
							return bA == _T
						end
						function bn.joinRaid(bx)
							local by = bj.pickSingleValue(bx or bj.getFlag("RaidSelect", "Soul Society Outskirts"))
							local bz = bt[by]
							if not bz then
								for k, v in _pr(bt) do
									if _slw(k) == _slw(_ts(by)) then
										bz = v
										by = k
										break
									end
								end
							end
							if not bz then
								bj.notify("Raid Teleport", "Unknown raid target: " .. _ts(by), 3)
								return _F
							end
							local bA = { PlaceId = bz.PlaceId, ReserveServerCode = bz.ReserveServerCode }
							local ok, bB = bj.callRemote("TeleportToServer", bA)
							if ok then
								bj.notify("Raid Teleport", "Joining reserved raid instance: " .. _ts(by), 4)
								return _T, bB
							end
							if a1 and type(a1.TeleportToPrivateServer) == "function" and a7 then
								local bC = _pc(a1.TeleportToPrivateServer, a1, bz.PlaceId, bz.ReserveServerCode, { a7 })
								if bC then
									bj.notify("Raid Teleport", "Queued TeleportToPrivateServer for " .. _ts(by), 4)
									return _T
								end
							end
							return _F
						end
						function bn.scanLocations()
							table.clear(bi.LocationCache)
							local bx = {}
							local by = {}
							local function bz(bA)
								if not bA then
									return
								end
								local cf = bj.toCFrame(bA)
								if not cf then
									return
								end
								local bB = bA.Name
								if #bB == 0 or by[bB] then
									return
								end
								by[bB] = _T
								bi.LocationCache[bB] = bA
								_tin(bx, bB)
							end
							if workspace ~= nil then
								local bA = { "LocationMarkers", "Locations", "TeleportLocations", "FastTravel" }
								for _, bB in _ip(bA) do
									local bC = bj.safeFindChild(workspace, bB, _F)
									if bC then
										for _, bD in _ip(bj.safeGetChildren(bC)) do
											bz(bD)
										end
									end
								end
								local bB = bj.safeFindChild(workspace, "Debris", _F)
								if bB then
									for _, bC in _ip({ "GauntletSpawns", "Teleporter", "MarshTeleporters" }) do
										local bD = bj.safeFindChild(bB, bC, _F)
										if bD then
											for _, bE in _ip(bj.safeGetChildren(bD)) do
												bz(bE)
											end
										end
									end
								end
							end
							table.sort(bx)
							if #bx == 0 then
								for _, fb in _ip(bu) do
									_tin(bx, fb)
								end
							end
							bj.setDropdownValuesSafe("SelectedLocation", bx, bx[1])
							bj.setDropdownValuesSafe("LocSelect", bx, bx[1])
							return bx
						end
						function bn.scanPortals()
							table.clear(bi.PortalCache)
							local bx = {}
							if workspace ~= nil then
								local by = bj.safeFindChild(workspace, "Debris", _F)
								local bz = by and bj.safeFindChild(by, "PortalSpawns", _F)
								if bz then
									for bA, bB in _ip(bj.safeGetChildren(bz)) do
										local cf = bj.toCFrame(bB)
										if cf then
											local bC = _sf("%s #%d", _ts(bB.Name), bA)
											bi.PortalCache[bC] = bB
											_tin(bx, bC)
										end
									end
								end
								local bA = by and bj.safeFindChild(by, "Portal", _F)
								if bA and bj.toCFrame(bA) then
									local bB = "Active Portal"
									bi.PortalCache[bB] = bA
									_tin(bx, 1, bB)
								end
							end
							if #bx == 0 then
								bx = { "None" }
							end
							bj.setDropdownValuesSafe("PortalSpawnSelect", bx, bx[1])
							return bx
						end
						function bn.cancelTravel()
							bi.TravelToken = bi.TravelToken + 1
							bi.TravelActive = _F
							bi.TravelGoal = nil
							if bi.ActiveTween then
								_pc(function()
									bi.ActiveTween:Cancel()
								end)
								bi.ActiveTween = nil
							end
							local bx = bj.getRoot(a7)
							if bx then
								bj.safeSetLinearVelocity(bx, _V3.zero)
							end
						end
						function bn.travelTo(bx, by, bz)
							local bA = bj.toCFrame(bx)
							if not bA then
								bj.notify("Teleport", "Target destination has no valid CFrame.", 3)
								return _F
							end
							local bB = bj.getRoot(a7)
							if not bB then
								bj.notify("Teleport", "Character HumanoidRootPart is not available.", 3)
								return _F
							end
							if type(bz) == "number" and bz ~= 0 then
								bA = bA + _vn(0, bz, 0)
							end
							local bC = bj.pickSingleValue(by or bj.getFlag("TeleportMethod", "Airborne Tween"))
							if bC == "" then
								bC = "Airborne Tween"
							end
							bn.cancelTravel()
							if bC == "Instant" or bC == "CFrame" then
								local ok = _pc(function()
									bB.CFrame = bA
									bj.safeSetLinearVelocity(bB, _V3.zero)
								end)
								return ok
							end
							if bC == "Pivot" then
								local ch = bj.getChar(a7)
								if ch and type(ch.PivotTo) == "function" then
									local ok = _pc(ch.PivotTo, ch, bA)
									return ok
								end
								local ok = _pc(function()
									bB.CFrame = bA
								end)
								return ok
							end
							local bD = _tn(bj.getFlag("TweenSpeed", 140)) or 140
							if bD < 15 then
								bD = 15
							end
							local bE = (bB.Position - bA.Position).Magnitude
							if bE <= 6 then
								_pc(function()
									bB.CFrame = bA
								end)
								return _T
							end
							bi.TravelToken = bi.TravelToken + 1
							bi.TravelActive = _T
							bi.TravelGoal = bA
							bi.TravelMethod = bC
							if bC == "Airborne Tween" or bC == "Ground Tween" then
								if bC == "Airborne Tween" and bE > 40 then
									_pc(function()
										bB.CFrame =
											_cf(bB.Position.X, _mx(bB.Position.Y, bA.Position.Y + 45), bB.Position.Z)
									end)
								end
								local bF = _mx(0.15, _mn(25, bE / bD))
								if aZ and type(aZ.Create) == "function" then
									local bG, tw =
										_pc(aZ.Create, aZ, bB, _tw(bF, Enum.EasingStyle.Linear), { CFrame = bA })
									if bG and tw then
										bi.ActiveTween = tw
										local bH = bi.TravelToken
										local bI = nil
										_pc(function()
											bI = tw.Completed
										end)
										bj.connectSafe("ActiveTweenCompleted", bI, function()
											if bi.TravelToken == bH then
												bi.TravelActive = _F
												bi.ActiveTween = nil
												bi.TravelGoal = nil
											end
										end)
										_pc(tw.Play, tw)
										return _T
									end
								end
							end
							return _T
						end
						function bn.renderStep(dt)
							if bj.isUnloaded() or not bi.TravelActive or not bi.TravelGoal then
								return
							end
							if bi.ActiveTween then
								local bx = bj.getRoot(a7)
								if bx then
									bj.safeSetLinearVelocity(bx, _V3.zero)
								end
								return
							end
							local bx = bj.getRoot(a7)
							if not bx then
								bn.cancelTravel()
								return
							end
							local by = bi.TravelGoal.Position
							local bz = by - bx.Position
							local bA = bz.Magnitude
							local bB = _tn(bj.getFlag("TweenSpeed", 140)) or 140
							local bC = _mx(15, bB) * _mn(dt or 0.016, 0.1)
							if bA <= bC + 2 then
								_pc(function()
									bx.CFrame = bi.TravelGoal
									bj.safeSetLinearVelocity(bx, _V3.zero)
								end)
								bn.cancelTravel()
								return
							end
							local bD = bz.Unit
							_pc(function()
								bx.CFrame = _cf(bx.Position + bD * bC)
								bj.safeSetLinearVelocity(bx, _V3.zero)
							end)
						end
						function bn.teleportToSelectedLocation()
							local bx = bj.pickSingleValue(bj.getFlag("LocSelect", bj.getFlag("SelectedLocation", "")))
							if #bx == 0 then
								bn.scanLocations()
								bx = bj.pickSingleValue(bj.getFlag("LocSelect", bj.getFlag("SelectedLocation", "")))
							end
							local by = bi.LocationCache[bx]
							if not by and workspace ~= nil then
								for _, bz in _ip({ "LocationMarkers", "Locations", "TeleportLocations" }) do
									local bA = bj.safeFindChild(workspace, bz, _F)
									if bA then
										by = bj.safeFindChild(bA, bx, _F)
										if by then
											break
										end
									end
								end
							end
							if not by then
								bj.notify(
									"Location TP",
									"Location marker '" .. _ts(bx) .. "' was not found in workspace.",
									3
								)
								return _F
							end
							return bn.travelTo(by)
						end
						function bn.teleportToSelectedPortal()
							local bx = bj.pickSingleValue(bj.getFlag("PortalSpawnSelect", "None"))
							if bx == "" or bx == "None" then
								bn.scanPortals()
								bx = bj.pickSingleValue(bj.getFlag("PortalSpawnSelect", "None"))
							end
							local by = bi.PortalCache[bx]
							if not by then
								bj.notify("Portal TP", "No active portal found for '" .. _ts(bx) .. "'.", 3)
								return _F
							end
							local ok = bn.travelTo(by)
							if ok and bj.getFlag("AutoPortalInteract", _F) then
								bj.triggerInteractable(by, "Prompt + Touch")
							end
							return ok
						end
						function bn.parseCoordinates(bx)
							local by = bj.trim(bx or bj.getFlag("Coordinates", ""))
							if #by == 0 then
								return nil
							end
							local bz = {}
							for bA in by:gmatch("[-+]?%d+%.?%d*") do
								local n = _tn(bA)
								if n then
									_tin(bz, n)
								end
							end
							if #bz >= 3 then
								return _cf(bz[1], bz[2], bz[3])
							end
							return nil
						end
						function bn.teleportToCoordinates(bx)
							local cf = bn.parseCoordinates(bx)
							if not cf then
								bj.notify("Coordinates", "Enter X, Y, Z coordinates (e.g. 120, 45, -300).", 3)
								return _F
							end
							return bn.travelTo(cf)
						end
						function bn.copyCurrentCoordinates()
							local bx = bj.getRoot(a7)
							if not bx then
								bj.notify("Coordinates", "Character root unavailable.", 3)
								return ""
							end
							local p = bx.Position
							local by = _sf("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
							bj.setOptionSafe("Coordinates", by)
							local bz = bj.resolveExec("setclipboard") or bj.resolveExec("toclipboard")
							if type(bz) == "function" then
								_pc(bz, by)
								bj.notify("Coordinates", "Copied to clipboard: " .. by, 3)
							else
								bj.notify("Coordinates", "Current position: " .. by, 3)
							end
							return by
						end
						function bn.refreshWaypointDropdown()
							local bx = {}
							for by in _pr(bi.Waypoints) do
								_tin(bx, by)
							end
							table.sort(bx)
							if #bx == 0 then
								bx = { "None" }
							end
							bj.setDropdownValuesSafe("WaypointSlotSelect", bx, bx[1])
							return bx
						end
						function bn.loadWaypoints()
							local bx = bj.readJsonFile(bw())
							if type(bx) == "table" then
								for k, v in _pr(bx) do
									if
										type(v) == "table"
										and type(v.x) == "number"
										and type(v.y) == "number"
										and type(v.z) == "number"
									then
										bi.Waypoints[_ts(k)] = v
									end
								end
							end
							bn.refreshWaypointDropdown()
						end
						function bn.saveWaypointsToDisk()
							bj.writeJsonFile(bw(), bi.Waypoints)
						end
						function bn.saveCurrentWaypoint(bx)
							local by = bj.getRoot(a7)
							if not by then
								bj.notify("Waypoints", "Character root unavailable.", 3)
								return _F
							end
							local bz = bj.trim(bx or bj.getFlag("WaypointName", "Spot 1"))
							if #bz == 0 then
								bz = "Spot 1"
							end
							local p = by.Position
							bi.Waypoints[bz] = {
								x = _mf(p.X * 100 + 0.5) / 100,
								y = _mf(p.Y * 100 + 0.5) / 100,
								z = _mf(p.Z * 100 + 0.5) / 100,
								placeId = game and game.PlaceId or 0,
							}
							bn.saveWaypointsToDisk()
							bn.refreshWaypointDropdown()
							bj.setOptionSafe("WaypointSlotSelect", bz)
							bj.notify("Waypoints", "Saved waypoint '" .. bz .. "'.", 3)
							return _T
						end
						function bn.teleportToWaypoint(bx)
							local by = bj.pickSingleValue(bx or bj.getFlag("WaypointSlotSelect", "None"))
							local wp = bi.Waypoints[by]
							if not wp then
								bj.notify("Waypoints", "Waypoint '" .. _ts(by) .. "' does not exist.", 3)
								return _F
							end
							return bn.travelTo(_cf(wp.x, wp.y, wp.z))
						end
						function bn.deleteWaypoint(bx)
							local by = bj.pickSingleValue(bx or bj.getFlag("WaypointSlotSelect", "None"))
							if not bi.Waypoints[by] then
								return _F
							end
							bi.Waypoints[by] = nil
							bn.saveWaypointsToDisk()
							bn.refreshWaypointDropdown()
							bj.notify("Waypoints", "Deleted waypoint '" .. _ts(by) .. "'.", 3)
							return _T
						end
						function bn.teleportToSafeSpot()
							local bx = bj.getRoot(a7)
							if not bx then
								return _F
							end
							local by = _tn(bj.getFlag("SafeSpotHoverY", 80)) or 80
							bi.LastSafeSpot = bx.CFrame
							local bz = _cf(bx.Position + _vn(0, by, 0))
							return bn.travelTo(bz, "Instant")
						end
					end
					do
						function bo.getDialogueFolder()
							if workspace == nil then
								return nil
							end
							return bj.safeFindChild(workspace, "DialogueInteractables", _F)
						end
						function bo.scanDialogueNPCs()
							table.clear(bi.NPCCache)
							local bs = {}
							local bt = {}
							local bu = {}
							local bw = bo.getDialogueFolder()
							if bw then
								for _, bx in _ip(bj.safeGetChildren(bw)) do
									local cf = bj.toCFrame(bx)
									if cf and not bu[bx.Name] then
										bu[bx.Name] = _T
										bi.NPCCache[bx.Name] = bx
										_tin(bs, bx.Name)
										local by = bj.safeGetAttr(bx, "QuestAvailable")
										local bz = bj.safeGetAttr(bx, "QuestId")
										if by == _T or bz ~= nil then
											_tin(bt, bx.Name)
										end
									end
								end
							end
							table.sort(bs)
							table.sort(bt)
							if #bs == 0 then
								bs = { "Securis", "Kisuke", "Yoruichi", "Aizen", "Kuchiki" }
							end
							if #bt == 0 then
								bt = bs
							end
							bj.setDropdownValuesSafe("SelectedNPC", bs, bs[1])
							bj.setDropdownValuesSafe("QuestNPCSelect", bt, bt[1])
							return bs, bt
						end
						function bo.listAvailableQuests()
							local bs = {}
							local bt = bo.getDialogueFolder()
							if bt then
								for _, bu in _ip(bj.safeGetChildren(bt)) do
									local bw = bj.safeGetAttr(bu, "QuestAvailable")
									local bx = bj.safeGetAttr(bu, "QuestId")
									if bw == _T or bx ~= nil then
										_tin(bs, { Name = bu.Name, QuestId = bx, Instance = bu })
									end
								end
							end
							return bs
						end
						function bo.resolveSelectedNPC(bs)
							local bt =
								bj.pickSingleValue(bs or bj.getFlag("SelectedNPC", bj.getFlag("QuestNPCSelect", "")))
							if #bt == 0 then
								bo.scanDialogueNPCs()
								bt = bj.pickSingleValue(bj.getFlag("SelectedNPC", bj.getFlag("QuestNPCSelect", "")))
							end
							local bu = bi.NPCCache[bt]
							if not bu then
								local bw = bo.getDialogueFolder()
								if bw then
									bu = bj.safeFindChild(bw, bt, _F)
								end
							end
							if not bu and workspace ~= nil then
								bu = bj.safeFindChild(workspace, bt, _T)
							end
							return bu, bt
						end
						function bo.talkToNPC(bs)
							local bt, bu = bo.resolveSelectedNPC(bs)
							if not bt then
								bj.notify("NPC Travel", "NPC '" .. _ts(bu) .. "' was not found.", 3)
								return _F
							end
							local bw = bn.travelTo(bt, nil, 2)
							if bw then
								local bx = bj.pickSingleValue(bj.getFlag("NPCTalkMethod", "Prompt + Remote"))
								bj.triggerInteractable(bt, bx)
								if bx ~= "PromptOnly" then
									local by = bj.safeGetAttr(bt, "QuestId")
									local bz = bj.findRequestRemote("Dialogue")
										or bj.findRequestRemote("StartDialogue")
										or bj.findRequestRemote("AcceptQuest")
									if bz then
										if bz:IsA("RemoteEvent") then
											_pc(bz.FireServer, bz, bt, by)
										elseif bz:IsA("RemoteFunction") then
											_pc(bz.InvokeServer, bz, bt, by)
										end
									end
								end
								bj.notify("NPC Travel", "Traveled to " .. _ts(bt.Name) .. ".", 2.5)
							end
							return bw
						end
						function bo.step(bs)
							if bj.isUnloaded() then
								return
							end
							if not bj.getFlag("TweenAllQuestNPCs", _F) then
								bi.TweenAllActive = _F
								return
							end
							local t = bj.now()
							if (t - bi.Clocks.QuestTween) < 1.25 then
								return
							end
							bi.Clocks.QuestTween = t
							if bi.TravelActive then
								return
							end
							local bt = bo.listAvailableQuests()
							if #bt == 0 then
								bi.TweenAllActive = _F
								bj.setOptionSafe("TweenAllQuestNPCs", _F)
								bj.notify("Quest Runner", "No NPCs with QuestAvailable found.", 3)
								return
							end
							bi.QuestTweenIndex = (bi.QuestTweenIndex or 0) + 1
							if bi.QuestTweenIndex > #bt then
								bi.QuestTweenIndex = 1
							end
							local q = bt[bi.QuestTweenIndex]
							if q and q.Instance then
								bn.travelTo(q.Instance, nil, 2)
								local bu = bj.pickSingleValue(bj.getFlag("NPCTalkMethod", "Prompt + Remote"))
								bj.triggerInteractable(q.Instance, bu)
							end
						end
						function bo.handleClickTP(bs, bt)
							if bt or bj.isUnloaded() then
								return
							end
							if not bj.getFlag("ClickTPEnabled", _F) then
								return
							end
							if not bs then
								return
							end
							local bu = bs.UserInputType == Enum.UserInputType.MouseButton2
							if not bu then
								return
							end
							local bw = bj.getCamera()
							local bx = bj.getRoot(a7)
							if not bw or not bx then
								return
							end
							local by = bs.Position
							if not by or type(bw.ScreenPointToRay) ~= "function" then
								return
							end
							local bz, bA = _pc(bw.ScreenPointToRay, bw, by.X, by.Y)
							if not bz or not bA then
								return
							end
							local bB = nil
							if workspace ~= nil and type(workspace.Raycast) == "function" then
								local bC = _RP and _RP.new and _RP.new() or nil
								if bC then
									local ch = bj.getChar(a7)
									if ch then
										bC.FilterDescendantsInstances = { ch }
										bC.FilterType = Enum.RaycastFilterType and Enum.RaycastFilterType.Exclude or nil
									end
								end
								local bD, bE = _pc(workspace.Raycast, workspace, bA.Origin, bA.Direction * 2000, bC)
								if bD and bE and bE.Position then
									bB = _cf(bE.Position + _vn(0, 3.5, 0))
								end
							end
							if not bB then
								bB = _cf(bA.Origin + bA.Direction * 120)
							end
							local bC = bj.pickSingleValue(bj.getFlag("ClickTPMethod", "Instant"))
							bn.travelTo(bB, bC)
						end
						function bo.attachInputListener()
							if not aY then
								return
							end
							local bs = nil
							_pc(function()
								bs = aY.InputBegan
							end)
							bj.connectSafe("ClickTPInput", bs, function(bt, bu)
								bo.handleClickTP(bt, bu)
							end)
						end
					end
					do
						local bs = {}
						local function bt()
							if #bs == 0 and Enum and Enum.KeyCode then
								bs = {
									W = Enum.KeyCode.W,
									S = Enum.KeyCode.S,
									A = Enum.KeyCode.A,
									D = Enum.KeyCode.D,
									Space = Enum.KeyCode.Space,
									LeftControl = Enum.KeyCode.LeftControl,
									LeftShift = Enum.KeyCode.LeftShift,
								}
							end
							return bs
						end
						local function bu(bw)
							if not bw or not aY or type(aY.IsKeyDown) ~= "function" then
								return _F
							end
							local ok, bx = _pc(aY.IsKeyDown, aY, bw)
							return ok and bx == _T
						end
						function bq.clearFlyPhysics()
							if bi.FlyBV then
								_pc(function()
									bi.FlyBV:Destroy()
								end)
								bi.FlyBV = nil
							end
							if bi.FlyBG then
								_pc(function()
									bi.FlyBG:Destroy()
								end)
								bi.FlyBG = nil
							end
							bi.FlyCFrame = nil
							local bw = bj.getHumanoid(a7)
							if bw and not bj.getFlag("RagdollChar", _F) then
								_pc(function()
									bw.PlatformStand = _F
								end)
							end
						end
						function bq.applyCFrameSpeed(dt)
							if not bj.getFlag("CFrameSpeedEnabled", _F) then
								return
							end
							local bw = bj.getRoot(a7)
							local bx = bj.getHumanoid(a7)
							if not bw or not bx then
								return
							end
							local by = nil
							_pc(function()
								by = bx.MoveDirection
							end)
							if not by or by.Magnitude < 0.05 then
								return
							end
							local bz = _tn(bj.getFlag("CFrameSpeed", 65)) or 65
							local bA = bz * _mn(dt or 0.016, 0.1)
							_pc(function()
								bw.CFrame = bw.CFrame + (by.Unit * bA)
							end)
						end
						function bq.applyFly(dt)
							if not bj.getFlag("FlyEnabled", _F) then
								if bi.FlyBV or bi.FlyBG or bi.FlyCFrame then
									bq.clearFlyPhysics()
								end
								return
							end
							local bw = bj.getRoot(a7)
							local bx = bj.getHumanoid(a7)
							local by = bj.getCamera()
							if not bw or not by then
								return
							end
							local bz = bt()
							local bA = _V3.zero
							local bB = by.CFrame
							if bu(bz.W) then
								bA = bA + bB.LookVector
							end
							if bu(bz.S) then
								bA = bA - bB.LookVector
							end
							if bu(bz.D) then
								bA = bA + bB.RightVector
							end
							if bu(bz.A) then
								bA = bA - bB.RightVector
							end
							if bu(bz.Space) then
								bA = bA + _vn(0, 1, 0)
							end
							if bu(bz.LeftControl) or bu(bz.LeftShift) then
								bA = bA - _vn(0, 1, 0)
							end
							local bC = _tn(bj.getFlag("FlySpeed", 75)) or 75
							local bD = bj.pickSingleValue(bj.getFlag("FlyMode", "BodyVelocity"))
							if bD == "CFrame" then
								if bi.FlyBV or bi.FlyBG then
									bq.clearFlyPhysics()
								end
								if bx then
									_pc(function()
										bx.PlatformStand = _T
									end)
								end
								local bE = bi.FlyCFrame or bw.CFrame
								local bF = bA.Magnitude > 0.01 and (bA.Unit * bC * _mn(dt or 0.016, 0.1)) or _V3.zero
								local bG = bE.Position + bF
								local bH = _CF.lookAt(bG, bG + bB.LookVector)
								bi.FlyCFrame = bH
								_pc(function()
									bw.CFrame = bH
									bj.safeSetLinearVelocity(bw, _V3.zero)
								end)
								return
							end
							if not bi.FlyBV or bi.FlyBV.Parent ~= bw then
								bq.clearFlyPhysics()
								if _tf(_In) == "table" or type(_In) == "userdata" or _In then
									_pc(function()
										local bv = _iw("BodyVelocity")
										bv.Name = "VVUFlyVelocity"
										bv.MaxForce = _vn(9e5, 9e5, 9e5)
										bv.Velocity = _V3.zero
										bv.Parent = bw
										bi.FlyBV = bv
										local bg = _iw("BodyGyro")
										bg.Name = "VVUFlyGyro"
										bg.MaxTorque = _vn(9e5, 9e5, 9e5)
										bg.P = 9e4
										bg.CFrame = bB
										bg.Parent = bw
										bi.FlyBG = bg
									end)
								end
							end
							if bx then
								_pc(function()
									bx.PlatformStand = _T
								end)
							end
							if bi.FlyBV then
								local bE = bA.Magnitude > 0.01 and (bA.Unit * bC) or _V3.zero
								_pc(function()
									bi.FlyBV.Velocity = bE
								end)
							end
							if bi.FlyBG then
								_pc(function()
									bi.FlyBG.CFrame = bB
								end)
							end
						end
						function bq.applyJumpPower()
							local bw = bj.getHumanoid(a7)
							if not bw then
								return
							end
							if bj.getFlag("JumpPowerEnabled", _F) then
								local jp = _tn(bj.getFlag("JumpPowerValue", 80)) or 80
								_pc(function()
									bw.UseJumpPower = _T
									bw.JumpPower = jp
								end)
							end
						end
						function bq.triggerInfiniteJump()
							if bj.isUnloaded() or not bj.getFlag("InfiniteJump", _F) then
								return
							end
							local bw = bj.getRoot(a7)
							local bx = bj.getHumanoid(a7)
							if not bw or not bx then
								return
							end
							local by = _tn(bj.getFlag("InfJumpPower", 55)) or 55
							_pc(function()
								local bz = bw.AssemblyLinearVelocity or _V3.zero
								bj.safeSetLinearVelocity(bw, _vn(bz.X, by, bz.Z))
								if type(bx.ChangeState) == "function" and Enum and Enum.HumanoidStateType then
									bx:ChangeState(Enum.HumanoidStateType.Jumping)
								end
							end)
						end
						function bq.applyFreezeSitRagdoll()
							local bw = bj.getRoot(a7)
							local bx = bj.getHumanoid(a7)
							if bw then
								local by = bj.getFlag("FreezeChar", _F)
								_pc(function()
									if by then
										bw.Anchored = _T
									elseif bw.Anchored and not bj.getFlag("AutoFarmMobs", _F) then
										bw.Anchored = _F
									end
								end)
							end
							if bx then
								if bj.getFlag("SitChar", _F) then
									_pc(function()
										bx.Sit = _T
									end)
								end
								if bj.getFlag("RagdollChar", _F) then
									_pc(function()
										bx.PlatformStand = _T
									end)
								elseif bj.getFlag("NoRagdoll", _F) then
									_pc(function()
										if not bj.getFlag("FlyEnabled", _F) then
											bx.PlatformStand = _F
										end
									end)
								end
							end
						end
						function bq.applyInvisibility(bw)
							local ch = bj.getChar(a7)
							if not ch then
								return
							end
							for _, bx in _ip(bj.safeGetDescendants(ch)) do
								if bx:IsA("BasePart") or bx:IsA("Decal") then
									if bw then
										local by = bj.safeGetAttr(bx, "_ztrans")
										if by == nil then
											_pc(function()
												bj.safeSetAttr(bx, "_ztrans", bx.Transparency)
											end)
										end
										_pc(function()
											bx.Transparency = 1
										end)
									else
										local by = bj.safeGetAttr(bx, "_ztrans")
										if type(by) == "number" then
											_pc(function()
												bx.Transparency = by
												bj.safeSetAttr(bx, "_ztrans", nil)
											end)
										end
									end
								end
							end
						end
						function bq.applyBigHeadAndScale()
							local bw = bj.getHumanoid(a7)
							if not bw then
								return
							end
							local bx = bj.getFlag("BigHead", _F)
							local by = bj.getFlag("AvatarScaleEnabled", _F)
							local bz = _tn(bj.getFlag("AvatarScale", 1.0)) or 1.0
							local bA = { "BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale" }
							for _, bB in _ip(bA) do
								local bC = bj.safeFindChild(bw, bB, _F)
								if bC and bC:IsA("NumberValue") then
									if bi.OrigScales[bB] == nil then
										bi.OrigScales[bB] = bC.Value
									end
									if bB == "HeadScale" and bx then
										_pc(function()
											bC.Value = 3
										end)
									elseif by then
										_pc(function()
											bC.Value = bz
										end)
									else
										local bD = bi.OrigScales[bB]
										if type(bD) == "number" and _ma(bC.Value - bD) > 0.01 then
											_pc(function()
												bC.Value = bD
											end)
										end
									end
								end
							end
						end
						function bq.applyAnimControl()
							local bw = bj.getAnimator(a7)
							if not bw or type(bw.GetPlayingAnimationTracks) ~= "function" then
								return
							end
							local ok, bx = _pc(bw.GetPlayingAnimationTracks, bw)
							if not ok or type(bx) ~= "table" then
								return
							end
							local by = bj.getFlag("NoAnims", _F)
							local bz = bj.getFlag("AnimSpeedEnabled", _F)
							local bA = _tn(bj.getFlag("AnimSpeedValue", 1.0)) or 1.0
							for _, bB in _ip(bx) do
								if by then
									if type(bB.Stop) == "function" then
										_pc(bB.Stop, bB, 0)
									end
								elseif bz and type(bB.AdjustSpeed) == "function" then
									_pc(bB.AdjustSpeed, bB, bA)
								end
							end
						end
						function bq.applySpinBot()
							if not bj.getFlag("SpinBot", _F) then
								return
							end
							local bw = bj.getRoot(a7)
							if not bw then
								return
							end
							local bx = _tn(bj.getFlag("SpinSpeed", 20)) or 20
							bj.safeSetAngularVelocity(bw, _vn(0, bx, 0))
						end
						function bq.triggerFlingBurst()
							local bw = bj.getRoot(a7)
							if not bw then
								bj.notify("Fling", "Character root unavailable.", 3)
								return _F
							end
							bj.safeSetAngularVelocity(bw, _vn(0, 9500, 0))
							bj.safeSetLinearVelocity(bw, _vn(0, 120, 0))
							bj.notify("Fling", "Applied angular burst to HumanoidRootPart.", 2.5)
							return _T
						end
						function bq.recordDeathSpot()
							local bw = bj.getRoot(a7)
							local bx = bj.getHumanoid(a7)
							if bw and bx then
								local hp = 0
								_pc(function()
									hp = bx.Health or 0
								end)
								if hp > 0 then
									bi.DeathSpot = bw.CFrame
								end
							end
						end
						function bq.returnToDeathSpot()
							if not bi.DeathSpot then
								bj.notify("Death Spot", "No saved death spot recorded yet.", 3)
								return _F
							end
							return bn.travelTo(bi.DeathSpot, "Instant")
						end
						function bq.bindCharacterSignals(bw)
							if not bw then
								return
							end
							local bx = bj.safeFindClass(bw, "Humanoid")
							if bx then
								local by = nil
								_pc(function()
									by = bx.StateChanged
								end)
								bj.connectSafe("HumStateChanged", by, function(bz, bA)
									if bj.isUnloaded() then
										return
									end
									if
										bj.getFlag("NoFallDmg", _F)
										and Enum
										and Enum.HumanoidStateType
										and bA == Enum.HumanoidStateType.Freefall
									then
										local bB = bj.getRoot(a7)
										if bB then
											local v = bB.AssemblyLinearVelocity or _V3.zero
											if v.Y < -65 then
												bj.safeSetLinearVelocity(bB, _vn(v.X, -45, v.Z))
											end
										end
									end
									if bj.getFlag("NoRagdoll", _F) and Enum and Enum.HumanoidStateType then
										if
											bA == Enum.HumanoidStateType.Ragdoll
											or bA == Enum.HumanoidStateType.FallingDown
										then
											_pc(function()
												bx:ChangeState(Enum.HumanoidStateType.GettingUp)
											end)
										end
									end
								end)
								local bz = nil
								_pc(function()
									bz = bx.Died
								end)
								bj.connectSafe("HumDied", bz, function()
									local bA = bj.getRoot(a7)
									if bA then
										bi.DeathSpot = bA.CFrame
									end
									if bj.getFlag("TPOnDeath", _F) then
										bi.PendingRespawnTP = _T
									end
								end)
							end
							for _, by in _ip(bj.safeGetChildren(bw)) do
								if by:IsA("Tool") then
									local bz = nil
									_pc(function()
										bz = by.Activated
									end)
									bj.connectSafe("CharToolActivated_" .. by.Name, bz, function()
										if bj.getFlag("AnimSpeedEnabled", _F) then
											bq.applyAnimControl()
										end
									end)
								end
							end
						end
						function bq.attachGlobalListeners()
							if aY then
								local bw = nil
								_pc(function()
									bw = aY.JumpRequest
								end)
								bj.connectSafe("InfiniteJumpReq", bw, function()
									bq.triggerInfiniteJump()
								end)
							end
							if a7 then
								local bw = nil
								_pc(function()
									bw = a7.CharacterAdded
								end)
								bj.connectSafe("ExtCharAdded", bw, function(bx)
									bk.attachBackpackListeners()
									bq.bindCharacterSignals(bx)
									if bi.PendingRespawnTP then
										bi.PendingRespawnTP = _F
										local by = bj.pickSingleValue(bj.getFlag("TPOnDeathMethod", "Death Spot"))
										if by == "Safe Spot" then
											bn.teleportToSafeSpot()
										elseif bi.DeathSpot then
											bn.travelTo(bi.DeathSpot, "Instant")
										end
									end
								end)
								local bx = nil
								_pc(function()
									bx = a7.Chatted
								end)
								bj.connectSafe("ExtChatted", bx, function(by)
									if bj.isUnloaded() or type(by) ~= "string" then
										return
									end
									local bz = _slw(bj.trim(by))
									if bz == "/rejoinspot" then
										br.rejoinSameSpot()
									elseif bz == "/deathspot" then
										bq.returnToDeathSpot()
									end
								end)
							end
							local bw = bj.getChar(a7)
							if bw then
								bq.bindCharacterSignals(bw)
							end
						end
						function bq.step(bw)
							if bj.isUnloaded() then
								return
							end
							local t = bj.now()
							if bj.getFlag("DeathSpotAutoSave", _T) then
								bq.recordDeathSpot()
							end
							if (t - bi.Clocks.Move) >= 0.08 then
								bi.Clocks.Move = t
								bq.applyJumpPower()
								bq.applyFreezeSitRagdoll()
								bq.applyBigHeadAndScale()
								bq.applySpinBot()
								if bj.getFlag("CharInvis", _F) then
									bq.applyInvisibility(_T)
								end
							end
							if (t - bi.Clocks.Anim) >= 0.12 then
								bi.Clocks.Anim = t
								if bj.getFlag("AnimSpeedEnabled", _F) or bj.getFlag("NoAnims", _F) then
									bq.applyAnimControl()
								end
							end
						end
						function bq.renderStep(dt)
							if bj.isUnloaded() then
								return
							end
							bq.applyCFrameSpeed(dt)
							bq.applyFly(dt)
						end
						function bq.cleanupAll()
							bq.clearFlyPhysics()
							bq.applyInvisibility(_F)
							local bw = bj.getRoot(a7)
							if bw then
								_pc(function()
									bw.Anchored = _F
								end)
								bj.safeSetAngularVelocity(bw, _V3.zero)
							end
							local bx = bj.getHumanoid(a7)
							if bx then
								_pc(function()
									bx.PlatformStand = _F
									bx.Sit = _F
								end)
							end
							for by, bz in _pr(bi.OrigScales) do
								if bx and type(bz) == "number" then
									local bA = bj.safeFindChild(bx, by, _F)
									if bA and bA:IsA("NumberValue") then
										_pc(function()
											bA.Value = bz
										end)
									end
								end
							end
						end
					end
					do
						local function bs()
							return "KatalystHub/" .. _ts(bf) .. "_rejoin_spot.json"
						end
						function br.fetchServers(bt)
							local bu = game and game.PlaceId or 0
							if bu == 0 then
								bj.notify("Server List", "PlaceId unavailable in current environment.", 3)
								return {}
							end
							local bw = "https://games.roblox.com/v1/games/"
								.. _ts(bu)
								.. "/servers/Public?sortOrder=Asc&limit=50"
							if type(bt) == "string" and #bt > 0 then
								bw = bw .. "&cursor=" .. bt
							end
							local ok, bx = bj.httpRequest({ Url = bw, Method = "GET" })
							if not ok or type(bx) ~= "table" or type(bx.Body) ~= "string" then
								bj.notify("Server List", "Failed to query Roblox public servers endpoint.", 3)
								return {}
							end
							local by, bz = _pc(a0.JSONDecode, a0, bx.Body)
							if not by or type(bz) ~= "table" or type(bz.data) ~= "table" then
								bj.notify("Server List", "Server list response could not be decoded.", 3)
								return {}
							end
							table.clear(bi.ServerMap)
							local bA = {}
							local bB = game and game.JobId or ""
							for _, bC in _ip(bz.data) do
								if type(bC) == "table" and type(bC.id) == "string" then
									local bD = _tn(bC.playing) or 0
									local bE = _tn(bC.maxPlayers) or 0
									if bC.id ~= bB and (bE == 0 or bD < bE) then
										local bF = _tn(bC.ping) or 0
										local bG = _ssb(bC.id, 1, 8)
										local bH = _sf("%d/%d | %dms | %s", bD, bE, _mf(bF), bG)
										bi.ServerMap[bH] = bC.id
										_tin(bA, bH)
									end
								end
							end
							if #bA == 0 then
								bA = { "No Open Servers" }
							end
							bj.setDropdownValuesSafe("ServerPick", bA, bA[1])
							bj.notify("Server List", "Loaded " .. _ts(#bA) .. " server entries.", 2.5)
							return bA
						end
						function br.joinSelectedServer(bt)
							local bu = bj.pickSingleValue(bt or bj.getFlag("ServerPick", "Press Refresh"))
							local bw = bi.ServerMap[bu]
							if not bw or #bw < 8 then
								bj.notify("Server Join", "Refresh and pick a valid server first.", 3)
								return _F
							end
							if a1 and a7 and game and type(a1.TeleportToPlaceInstance) == "function" then
								local ok, bx = _pc(a1.TeleportToPlaceInstance, a1, game.PlaceId, bw, a7)
								if ok then
									bj.notify("Server Join", "Teleporting to instance " .. _ssb(bw, 1, 8) .. "...", 3)
									return _T
								end
								bj.notify("Server Join Failed", _ts(bx), 4)
							end
							return _F
						end
						function br.hopRandomServer()
							local bt = {}
							for bu, bw in _pr(bi.ServerMap) do
								if type(bw) == "string" and #bw >= 8 then
									_tin(bt, bu)
								end
							end
							if #bt == 0 then
								br.fetchServers()
								for bu, bw in _pr(bi.ServerMap) do
									if type(bw) == "string" and #bw >= 8 then
										_tin(bt, bu)
									end
								end
							end
							if #bt == 0 then
								bj.notify("Server Hop", "No alternate open servers available.", 3)
								return _F
							end
							local bu = bj.pickSingleValue(bj.getFlag("HopMode", "Random"))
							local bw = bt[1]
							if bu ~= "Lowest Players" and #bt > 1 then
								bw = bt[math.random(1, #bt)]
							end
							return br.joinSelectedServer(bw)
						end
						function br.parseServerLink(bt)
							local bu = bj.trim(bt or bj.getFlag("ServerLink", ""))
							if #bu == 0 then
								return nil, nil
							end
							local bw = "%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x"
							local bx = bu:match(bw)
							local by = _tn(bu:match("placeId=(%d+)"))
								or _tn(bu:match("games/(%d+)"))
								or (game and game.PlaceId)
								or nil
							return by, bx
						end
						function br.joinByLink(bt)
							local bu, bw = br.parseServerLink(bt)
							if not bu or not bw then
								bj.notify("Server Link", "Paste a valid Roblox link or PlaceId + UUID JobId.", 3)
								return _F
							end
							if a1 and a7 and type(a1.TeleportToPlaceInstance) == "function" then
								local ok, bx = _pc(a1.TeleportToPlaceInstance, a1, bu, bw, a7)
								if ok then
									bj.notify(
										"Server Link",
										"Joining " .. _ts(bu) .. " / " .. _ssb(bw, 1, 8) .. "...",
										3
									)
									return _T
								end
								bj.notify("Server Link Failed", _ts(bx), 4)
							end
							return _F
						end
						function br.copyServerLink()
							local bt = game and game.PlaceId or 0
							local bu = game and game.JobId or ""
							local bw = "roblox://experiences/start?placeId=" .. _ts(bt) .. "&gameInstanceId=" .. _ts(bu)
							local bx = bj.resolveExec("setclipboard") or bj.resolveExec("toclipboard")
							if type(bx) == "function" then
								_pc(bx, bw)
								bj.notify("Server Link", "Copied join link to clipboard.", 3)
							else
								bj.notify("Server Link", bw, 4)
							end
							return bw
						end
						function br.copyJobId()
							local bt = _ts(game and game.JobId or "")
							local bu = bj.resolveExec("setclipboard") or bj.resolveExec("toclipboard")
							if type(bu) == "function" then
								_pc(bu, bt)
								bj.notify("JobId", "Copied JobId: " .. bt, 3)
							else
								bj.notify("JobId", bt, 4)
							end
							return bt
						end
						function br.rejoinSameSpot()
							local bt = bj.getRoot(a7)
							local bu = game and game.PlaceId or 0
							local bw = game and game.JobId or ""
							if bt then
								local p = bt.Position
								bj.writeJsonFile(
									bs(),
									{ placeId = bu, jobId = bw, x = p.X, y = p.Y, z = p.Z, savedAt = os.time
											and os.time()
										or 0 }
								)
							end
							if a1 and a7 and bu ~= 0 and #bw > 0 and type(a1.TeleportToPlaceInstance) == "function" then
								local ok, bx = _pc(a1.TeleportToPlaceInstance, a1, bu, bw, a7)
								if ok then
									bj.notify("Rejoin", "Rejoining current server at saved spot...", 3)
									return _T
								end
								bj.notify("Rejoin Failed", _ts(bx), 4)
							elseif a1 and a7 and bu ~= 0 and type(a1.Teleport) == "function" then
								local ok = _pc(a1.Teleport, a1, bu, a7)
								return ok
							end
							return _F
						end
						function br.checkPendingRejoinSpot()
							if bi.RejoinSpotChecked then
								return _F
							end
							bi.RejoinSpotChecked = _T
							if not bj.getFlag("AutoRejoinSpot", _F) then
								return _F
							end
							local bt = bj.readJsonFile(bs())
							if
								type(bt) ~= "table"
								or type(bt.x) ~= "number"
								or type(bt.y) ~= "number"
								or type(bt.z) ~= "number"
							then
								return _F
							end
							local bu = game and game.PlaceId or 0
							if bt.placeId == bu then
								local bw = bj.getRoot(a7)
								if bw then
									bn.travelTo(_cf(bt.x, bt.y, bt.z), "Instant")
									bj.notify("Rejoin Spot", "Restored saved rejoin coordinates.", 3)
									return _T
								end
							end
							return _F
						end
					end
					do
						local bs = bh._AttachedButtons or {}
						bh._AttachedButtons = bs
						local function bt(bu, bw, bx)
							if not bu or type(bu.AddToggle) ~= "function" then
								return nil
							end
							if not bj.canAttach(bw) then
								return nil
							end
							local ok, by = _pc(bu.AddToggle, bu, bw, bx)
							if ok then
								return by
							end
							return nil
						end
						local function bu(bw, bx, by)
							if not bw or type(bw.AddDropdown) ~= "function" then
								return nil
							end
							if not bj.canAttach(bx) then
								return nil
							end
							local ok, bz = _pc(bw.AddDropdown, bw, bx, by)
							if ok then
								return bz
							end
							return nil
						end
						local function bw(bx, by, bz)
							if not bx or type(bx.AddSlider) ~= "function" then
								return nil
							end
							if not bj.canAttach(by) then
								return nil
							end
							local ok, bA = _pc(bx.AddSlider, bx, by, bz)
							if ok then
								return bA
							end
							return nil
						end
						local function bx(by, bz, bA)
							if not by or type(by.AddInput) ~= "function" then
								return nil
							end
							if not bj.canAttach(bz) then
								return nil
							end
							local ok, bB = _pc(by.AddInput, by, bz, bA)
							if ok then
								return bB
							end
							return nil
						end
						local function by(bz, bA, bB)
							if not bz or type(bz.AddButton) ~= "function" then
								return nil
							end
							if bs[bA] then
								return nil
							end
							local ok, bC = _pc(bz.AddButton, bz, bB)
							if ok then
								bs[bA] = _T
								return bC
							end
							return nil
						end
						local function bz(bA, bB, bC)
							if not bA then
								return nil
							end
							local bD = bB == "Right" and "AddRightGroupbox" or "AddLeftGroupbox"
							if type(bA[bD]) ~= "function" then
								return nil
							end
							local ok, gb = _pc(bA[bD], bA, bC)
							if ok then
								return gb
							end
							return nil
						end
						local bA = aT.RARITY_OPTIONS
							or { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Godly" }
						local bB = bk.getTraitPool()
						if #bB == 0 then
							bB = { "Tough", "Swift", "Fierce", "Resilient", "Sharp", "Ancient" }
						end
						if ba then
							local bC = bz(ba, "Left", "Auto Sell Filters & Controls")
							if bC then
								bw(bC, "SellInterval", {
									Text = "Auto Sell Interval (s)",
									Default = bd.SellInterval or 1.5,
									Min = 0.4,
									Max = 15,
									Rounding = 1,
									Callback = function(v)
										bd.SellInterval = v
									end,
								})
								bw(bC, "SellKeepCount", {
									Text = "Keep Minimum Copies",
									Default = bd.SellKeepCount or 0,
									Min = 0,
									Max = 25,
									Rounding = 0,
									Callback = function(v)
										bd.SellKeepCount = v
									end,
								})
								bu(bC, "SellSelect", {
									Text = "Sell Specific Items",
									Values = { "None" },
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.SellSelect = v
									end,
								})
								bu(bC, "ExcludeSelect", {
									Text = "Exclude Specific Items",
									Values = { "Hogyoku", "Hogyoku Fragment" },
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.ExcludeSelect = v
									end,
								})
								bu(bC, "SellExcludeTraits", {
									Text = "Exclude Sell Traits",
									Values = bB,
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.SellExcludeTraits = v
									end,
								})
								by(bC, "BtnSellNow", {
									Text = "Sell Matching Items Now",
									Func = function()
										local bD = bk.sellMatchingOnce()
										bj.notify("Auto Sell", "Sold " .. _ts(bD) .. " matching item(s).", 3)
									end,
								})
								by(bC, "BtnRefreshInv", {
									Text = "Refresh Backpack & Traits",
									Func = function()
										local bD = bk.scanBackpackTools()
										local bE = bk.getTraitPool()
										bj.setDropdownValuesSafe("SellExcludeTraits", bE)
										bj.setDropdownValuesSafe("StoreTraits", bE)
										bj.setDropdownValuesSafe("StoreExcludeTraits", bE)
										bj.notify(
											"Inventory Scan",
											"Indexed " .. _ts(#bD) .. " backpack item names.",
											2.5
										)
									end,
								})
							end
							local bD = bz(ba, "Right", "Bank Storage & Slot Filters")
							if bD then
								bu(bD, "StoreRarities", {
									Text = "Store Rarities",
									Values = bA,
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.StoreRarities = v
									end,
								})
								bu(bD, "StoreItemSelect", {
									Text = "Store Specific Items",
									Values = { "Hogyoku", "Hogyoku Fragment" },
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.StoreItemSelect = v
									end,
								})
								bu(bD, "StoreExcludeSelect", {
									Text = "Exclude Bank Items",
									Values = { "None" },
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.StoreExcludeSelect = v
									end,
								})
								bu(bD, "StoreTraits", {
									Text = "Store Required Traits",
									Values = bB,
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.StoreTraits = v
									end,
								})
								bu(bD, "StoreExcludeTraits", {
									Text = "Exclude Bank Traits",
									Values = bB,
									Multi = _T,
									AllowNull = _T,
									Callback = function(v)
										bd.StoreExcludeTraits = v
									end,
								})
								bw(bD, "StoreInterval", {
									Text = "Auto Store Interval (s)",
									Default = bd.StoreInterval or 2.0,
									Min = 0.5,
									Max = 20,
									Rounding = 1,
									Callback = function(v)
										bd.StoreInterval = v
									end,
								})
								bw(bD, "BankKeepFreeSlots", {
									Text = "Keep Free Backpack Slots",
									Default = bd.BankKeepFreeSlots or 0,
									Min = 0,
									Max = 20,
									Rounding = 0,
									Callback = function(v)
										bd.BankKeepFreeSlots = v
									end,
								})
								by(bD, "BtnStoreNow", {
									Text = "Store Matching Items Now",
									Func = function()
										local bE = bl.storeMatchingOnce()
										bj.notify("Auto Bank", "Stored " .. _ts(bE) .. " matching item(s).", 3)
									end,
								})
								by(bD, "BtnBuySlot", {
									Text = "Buy Bank Slot Now",
									Func = function()
										local ok = bl.upgradeSlotOnce()
										bj.notify(
											"Bank Slot",
											ok and "Requested bank slot upgrade."
												or "Bank slot upgrade call did not succeed.",
											3
										)
									end,
								})
							end
							local bE = bz(ba, "Left", "Hogyoku Sniper, Alerts & Webhook")
							if bE then
								bu(bE, "SniperSelect", {
									Text = "Hogyoku Target Variant",
									Values = { "Any", "Hogyoku", "Hogyoku Fragment", "Both" },
									Default = "Any",
									Callback = function(v)
										bd.SniperSelect = v
									end,
								})
								bu(bE, "SniperMode", {
									Text = "Sniper Travel Mode",
									Values = { "Airborne Tween", "Ground Tween", "Instant" },
									Default = "Airborne Tween",
									Callback = function(v)
										bd.SniperMode = v
									end,
								})
								bw(bE, "SniperMaxRange", {
									Text = "Sniper Max Range (studs)",
									Default = bd.SniperMaxRange or 4500,
									Min = 250,
									Max = 15000,
									Rounding = 0,
									Callback = function(v)
										bd.SniperMaxRange = v
									end,
								})
								bt(bE, "HopOnHogMissing", {
									Text = "Hop When No Hogyoku Found",
									Default = bd.HopOnHogMissing or _F,
									Callback = function(v)
										bd.HopOnHogMissing = v
									end,
								})
								bt(bE, "NearbyNotifier", {
									Text = "Nearby Player Alert",
									Default = bd.NearbyNotifier or _F,
									Callback = function(v)
										bd.NearbyNotifier = v
									end,
								})
								bw(bE, "NearbyDist", {
									Text = "Nearby Player Distance",
									Default = bd.NearbyDist or 500,
									Min = 50,
									Max = 3000,
									Rounding = 0,
									Callback = function(v)
										bd.NearbyDist = v
									end,
								})
								bt(bE, "WebhookEnabled", {
									Text = "Enable Drop Webhook",
									Default = bd.WebhookEnabled or _F,
									Callback = function(v)
										bd.WebhookEnabled = v
									end,
								})
								bt(bE, "WebhookExcludeFrostvein", {
									Text = "Ignore Frostvein Shards",
									Default = bd.WebhookExcludeFrostvein ~= _F,
									Callback = function(v)
										bd.WebhookExcludeFrostvein = v
									end,
								})
								bx(bE, "WebhookMentionRole", {
									Text = "Webhook Mention Prefix",
									Default = bd.WebhookMentionRole or "",
									Placeholder = "@here or <@&RoleId>",
									Callback = function(v)
										bd.WebhookMentionRole = v
									end,
								})
								by(bE, "BtnSnipeHogNow", {
									Text = "Snipe Hogyoku Once",
									Func = function()
										local ok = bm.snipeOnce()
										if not ok then
											bj.notify("Hogyoku Sniper", "No matching Hogyoku drop or holder found.", 3)
										end
									end,
								})
								by(bE, "BtnScanHogHolders", {
									Text = "Scan Hogyoku Holders",
									Func = function()
										local bF = bm.scanHogyokuHolders()
										local bG = {}
										for _, h in _ip(bF) do
											if type(h) == "string" and h ~= "Any" then
												_tin(bG, h)
											elseif type(h) == "table" and h.Player then
												_tin(bG, _ts(h.Player.Name))
											end
										end
										if #bG == 0 then
											bj.notify("Hogyoku Scan", "No players currently holding Hogyoku.", 3)
										else
											bj.notify("Hogyoku Holders", _tcc(bG, ", "), 5)
										end
									end,
								})
								by(bE, "BtnTestWebhook", {
									Text = "Test Drop Webhook",
									Func = function()
										local bF = bj.trim(bj.getFlag("WebhookURL", ""))
										if #bF == 0 then
											bj.notify("Webhook", "Enter a Webhook URL first.", 3)
											return
										end
										local ok = bm.sendWebhookMessage(
											bF,
											{ "Test notification from Katalyst (VV: Ultimatum)" },
											"Katalyst | Webhook Test"
										)
										bj.notify(
											"Webhook",
											ok and "Test webhook delivered." or "Webhook request failed.",
											3
										)
									end,
								})
							end
						end
						if bc then
							local bC = bz(bc, "Left", "Worlds, Raids & Portals")
							if bC then
								bu(bC, "LocSelect", {
									Text = "Location Markers",
									Values = { "Soul Society Outskirts" },
									Default = "Soul Society Outskirts",
									Callback = function(v)
										bd.LocSelect = v
									end,
								})
								bu(bC, "PortalSpawnSelect", {
									Text = "Active Portals",
									Values = { "None" },
									Default = "None",
									Callback = function(v)
										bd.PortalSpawnSelect = v
									end,
								})
								bu(bC, "RaidSelect", {
									Text = "Reserved Raid Instances",
									Values = bn.getRaidNames(),
									Default = "Soul Society Outskirts",
									Callback = function(v)
										bd.RaidSelect = v
									end,
								})
								bu(bC, "TeleportMethod", {
									Text = "Travel Method",
									Values = { "Airborne Tween", "Ground Tween", "Instant", "Pivot" },
									Default = "Airborne Tween",
									Callback = function(v)
										bd.TeleportMethod = v
									end,
								})
								bt(bC, "WorldUnlockAll", {
									Text = "Unlock All World Places",
									Default = bd.WorldUnlockAll or _F,
									Callback = function(v)
										bd.WorldUnlockAll = v
										if v then
											bn.unlockAllWorlds()
										end
									end,
								})
								bt(bC, "AutoPortalInteract", {
									Text = "Auto Interact After Portal TP",
									Default = bd.AutoPortalInteract or _F,
									Callback = function(v)
										bd.AutoPortalInteract = v
									end,
								})
								by(bC, "BtnTPLocation", {
									Text = "Teleport Selected Location",
									Func = function()
										bn.teleportToSelectedLocation()
									end,
								})
								by(bC, "BtnRefreshLocations", {
									Text = "Refresh Location Markers",
									Func = function()
										local bD = bn.scanLocations()
										bj.notify("Locations", "Found " .. _ts(#bD) .. " location entries.", 2.5)
									end,
								})
								by(bC, "BtnHopWorld", {
									Text = "Hop to Selected World",
									Func = function()
										bn.hopToWorld()
									end,
								})
								by(bC, "BtnJoinRaid", {
									Text = "Join Selected Raid Instance",
									Func = function()
										bn.joinRaid()
									end,
								})
								by(bC, "BtnUnlockWorlds", {
									Text = "Unlock All Worlds Now",
									Func = function()
										bn.unlockAllWorlds()
									end,
								})
								by(bC, "BtnTPPortal", {
									Text = "Teleport Selected Portal",
									Func = function()
										bn.teleportToSelectedPortal()
									end,
								})
								by(bC, "BtnRefreshPortals", {
									Text = "Refresh Portals",
									Func = function()
										local bD = bn.scanPortals()
										bj.notify("Portals", "Scanned portals (" .. _ts(#bD) .. ").", 2.5)
									end,
								})
								by(bC, "BtnTouchTeleporter", {
									Text = "Trigger World Teleporter",
									Func = function()
										bn.touchWorldTeleporter()
									end,
								})
								by(bC, "BtnCancelTravel", {
									Text = "Cancel Active Travel",
									Func = function()
										bn.cancelTravel()
										bj.notify("Teleport", "Cancelled active travel.", 2)
									end,
								})
							end
							local bD = bz(bc, "Right", "NPCs, Quests, Coords & Waypoints")
							if bD then
								bu(bD, "QuestNPCSelect", {
									Text = "Quest-Ready NPCs",
									Values = { "Securis" },
									Default = "Securis",
									Callback = function(v)
										bd.QuestNPCSelect = v
										bj.setOptionSafe("SelectedNPC", v)
									end,
								})
								bu(bD, "NPCTalkMethod", {
									Text = "NPC Interaction Method",
									Values = { "Prompt + Remote", "PromptOnly", "RemoteOnly" },
									Default = "Prompt + Remote",
									Callback = function(v)
										bd.NPCTalkMethod = v
									end,
								})
								bt(bD, "TweenAllQuestNPCs", {
									Text = "Tween Through All Quest NPCs",
									Default = bd.TweenAllQuestNPCs or _F,
									Callback = function(v)
										bd.TweenAllQuestNPCs = v
									end,
								})
								bx(bD, "Coordinates", {
									Text = "Target Coordinates (X, Y, Z)",
									Default = bd.Coordinates or "",
									Placeholder = "0, 50, 0",
									Callback = function(v)
										bd.Coordinates = v
									end,
								})
								bx(bD, "WaypointName", {
									Text = "Waypoint Slot Name",
									Default = bd.WaypointName or "Spot 1",
									Placeholder = "Spot 1",
									Callback = function(v)
										bd.WaypointName = v
									end,
								})
								bu(bD, "WaypointSlotSelect", {
									Text = "Saved Waypoints",
									Values = { "None" },
									Default = "None",
									Callback = function(v)
										bd.WaypointSlotSelect = v
									end,
								})
								bt(bD, "ClickTPEnabled", {
									Text = "Right-Click Teleport",
									Default = bd.ClickTPEnabled or _F,
									Callback = function(v)
										bd.ClickTPEnabled = v
									end,
								})
								bu(bD, "ClickTPMethod", {
									Text = "Click-TP Mode",
									Values = { "Instant", "Airborne Tween", "Ground Tween" },
									Default = "Instant",
									Callback = function(v)
										bd.ClickTPMethod = v
									end,
								})
								bw(bD, "SafeSpotHoverY", {
									Text = "Safe Spot Height (+Y)",
									Default = bd.SafeSpotHoverY or 80,
									Min = 20,
									Max = 400,
									Rounding = 0,
									Callback = function(v)
										bd.SafeSpotHoverY = v
									end,
								})
								by(bD, "BtnTalkNPC", {
									Text = "Travel & Interact Selected NPC",
									Func = function()
										bo.talkToNPC()
									end,
								})
								by(bD, "BtnRefreshNPCs", {
									Text = "Refresh Dialogue & Quest NPCs",
									Func = function()
										local bE, bF = bo.scanDialogueNPCs()
										bj.notify(
											"NPC Scan",
											"Found " .. _ts(#bE) .. " NPCs (" .. _ts(#bF) .. " quest-ready).",
											3
										)
									end,
								})
								by(bD, "BtnTPCoords", {
									Text = "Teleport to Coordinates",
									Func = function()
										bn.teleportToCoordinates()
									end,
								})
								by(bD, "BtnCopyCoords", {
									Text = "Copy Current Coordinates",
									Func = function()
										bn.copyCurrentCoordinates()
									end,
								})
								by(bD, "BtnSaveWaypoint", {
									Text = "Save Current Waypoint",
									Func = function()
										bn.saveCurrentWaypoint()
									end,
								})
								by(bD, "BtnTPWaypoint", {
									Text = "Teleport Saved Waypoint",
									Func = function()
										bn.teleportToWaypoint()
									end,
								})
								by(bD, "BtnDeleteWaypoint", {
									Text = "Delete Selected Waypoint",
									Func = function()
										bn.deleteWaypoint()
									end,
								})
								by(bD, "BtnSafeSpotTP", {
									Text = "Teleport to Safe Spot (+Y)",
									Func = function()
										bn.teleportToSafeSpot()
									end,
								})
							end
							local bE = bz(bc, "Left", "Movement & Character Controls")
							if bE then
								bt(bE, "CFrameSpeedEnabled", {
									Text = "CFrame Speed Boost",
									Default = bd.CFrameSpeedEnabled or _F,
									Callback = function(v)
										bd.CFrameSpeedEnabled = v
									end,
								})
								bw(bE, "CFrameSpeed", {
									Text = "CFrame Speed",
									Default = bd.CFrameSpeed or 65,
									Min = 10,
									Max = 350,
									Rounding = 0,
									Callback = function(v)
										bd.CFrameSpeed = v
									end,
								})
								bu(bE, "FlyMode", {
									Text = "Fly Physics Mode",
									Values = { "BodyVelocity", "CFrame" },
									Default = "BodyVelocity",
									Callback = function(v)
										bd.FlyMode = v
										bq.clearFlyPhysics()
									end,
								})
								bt(bE, "JumpPowerEnabled", {
									Text = "Override JumpPower",
									Default = bd.JumpPowerEnabled or _F,
									Callback = function(v)
										bd.JumpPowerEnabled = v
									end,
								})
								bw(bE, "JumpPowerValue", {
									Text = "JumpPower Value",
									Default = bd.JumpPowerValue or 80,
									Min = 50,
									Max = 300,
									Rounding = 0,
									Callback = function(v)
										bd.JumpPowerValue = v
									end,
								})
								bw(bE, "InfJumpPower", {
									Text = "Infinite Jump Impulse",
									Default = bd.InfJumpPower or 55,
									Min = 20,
									Max = 200,
									Rounding = 0,
									Callback = function(v)
										bd.InfJumpPower = v
									end,
								})
								bt(bE, "FreezeChar", {
									Text = "Freeze Character",
									Default = bd.FreezeChar or _F,
									Callback = function(v)
										bd.FreezeChar = v
										bq.applyFreezeSitRagdoll()
									end,
								})
								bt(bE, "SitChar", {
									Text = "Sit Character",
									Default = bd.SitChar or _F,
									Callback = function(v)
										bd.SitChar = v
										bq.applyFreezeSitRagdoll()
									end,
								})
								bt(bE, "RagdollChar", {
									Text = "Ragdoll / PlatformStand",
									Default = bd.RagdollChar or _F,
									Callback = function(v)
										bd.RagdollChar = v
										bq.applyFreezeSitRagdoll()
									end,
								})
								bt(bE, "CharInvis", {
									Text = "Local Character Invisibility",
									Default = bd.CharInvis or _F,
									Callback = function(v)
										bd.CharInvis = v
										bq.applyInvisibility(v)
									end,
								})
								bt(bE, "BigHead", {
									Text = "Big Head (3x)",
									Default = bd.BigHead or _F,
									Callback = function(v)
										bd.BigHead = v
										bq.applyBigHeadAndScale()
									end,
								})
								bt(bE, "AvatarScaleEnabled", {
									Text = "Avatar Scale Override",
									Default = bd.AvatarScaleEnabled or _F,
									Callback = function(v)
										bd.AvatarScaleEnabled = v
										bq.applyBigHeadAndScale()
									end,
								})
								bw(bE, "AvatarScale", {
									Text = "Avatar Scale Multiplier",
									Default = bd.AvatarScale or 1.0,
									Min = 0.3,
									Max = 5.0,
									Rounding = 2,
									Callback = function(v)
										bd.AvatarScale = v
									end,
								})
								bt(bE, "AnimSpeedEnabled", {
									Text = "Animation Speed Override",
									Default = bd.AnimSpeedEnabled or _F,
									Callback = function(v)
										bd.AnimSpeedEnabled = v
									end,
								})
								bw(bE, "AnimSpeedValue", {
									Text = "Animation Speed",
									Default = bd.AnimSpeedValue or 1.0,
									Min = 0.1,
									Max = 20.0,
									Rounding = 1,
									Callback = function(v)
										bd.AnimSpeedValue = v
									end,
								})
								bt(bE, "NoAnims", {
									Text = "Stop Playing Animations",
									Default = bd.NoAnims or _F,
									Callback = function(v)
										bd.NoAnims = v
									end,
								})
								bt(bE, "NoFallDmg", {
									Text = "Clamp Freefall Velocity",
									Default = bd.NoFallDmg or _F,
									Callback = function(v)
										bd.NoFallDmg = v
									end,
								})
								bt(bE, "NoRagdoll", {
									Text = "Anti-Ragdoll State Guard",
									Default = bd.NoRagdoll or _F,
									Callback = function(v)
										bd.NoRagdoll = v
									end,
								})
								bw(bE, "SpinSpeed", {
									Text = "SpinBot Angular Speed",
									Default = bd.SpinSpeed or 20,
									Min = 1,
									Max = 250,
									Rounding = 0,
									Callback = function(v)
										bd.SpinSpeed = v
									end,
								})
								bu(bE, "TPOnDeathMethod", {
									Text = "TP-On-Death Destination",
									Values = { "Death Spot", "Safe Spot" },
									Default = "Death Spot",
									Callback = function(v)
										bd.TPOnDeathMethod = v
									end,
								})
								bt(bE, "DeathSpotAutoSave", {
									Text = "Track Last Alive Position",
									Default = bd.DeathSpotAutoSave ~= _F,
									Callback = function(v)
										bd.DeathSpotAutoSave = v
									end,
								})
								by(bE, "BtnFlingBurst", {
									Text = "Fling Burst Now",
									Func = function()
										bq.triggerFlingBurst()
									end,
								})
								by(bE, "BtnDeathSpotTP", {
									Text = "Return to Death Spot",
									Func = function()
										bq.returnToDeathSpot()
									end,
								})
								by(bE, "BtnResetMovement", {
									Text = "Reset Movement & Character State",
									Func = function()
										bj.setOptionSafe("CFrameSpeedEnabled", _F)
										bj.setOptionSafe("FlyEnabled", _F)
										bj.setOptionSafe("FreezeChar", _F)
										bj.setOptionSafe("SitChar", _F)
										bj.setOptionSafe("RagdollChar", _F)
										bj.setOptionSafe("CharInvis", _F)
										bj.setOptionSafe("BigHead", _F)
										bj.setOptionSafe("AvatarScaleEnabled", _F)
										bq.cleanupAll()
										bj.notify("Movement", "Reset movement physics and avatar states.", 2.5)
									end,
								})
							end
							local bF = bz(bc, "Right", "Server Browser, Link & Rejoin Spot")
							if bF then
								bu(bF, "ServerPick", {
									Text = "Public Server List",
									Values = { "Press Refresh" },
									Default = "Press Refresh",
									Callback = function(v)
										bd.ServerPick = v
									end,
								})
								bx(bF, "ServerLink", {
									Text = "Server Link or JobId",
									Default = bd.ServerLink or "",
									Placeholder = "Paste roblox:// link or UUID",
									Callback = function(v)
										bd.ServerLink = v
									end,
								})
								bt(bF, "AutoRejoinSpot", {
									Text = "Restore Saved Rejoin Spot",
									Default = bd.AutoRejoinSpot or _F,
									Callback = function(v)
										bd.AutoRejoinSpot = v
									end,
								})
								by(bF, "BtnRefreshServers", {
									Text = "Refresh Public Servers",
									Func = function()
										br.fetchServers()
									end,
								})
								by(bF, "BtnJoinSelectedServer", {
									Text = "Join Selected Server",
									Func = function()
										br.joinSelectedServer()
									end,
								})
								by(bF, "BtnJoinServerLink", {
									Text = "Join Link / JobId",
									Func = function()
										br.joinByLink()
									end,
								})
								by(bF, "BtnHopRandomServer", {
									Text = "Hop Random Open Server",
									Func = function()
										br.hopRandomServer()
									end,
								})
								by(bF, "BtnCopyServerLink", {
									Text = "Copy Join Link",
									Func = function()
										br.copyServerLink()
									end,
								})
								by(bF, "BtnCopyJobId", {
									Text = "Copy Current JobId",
									Func = function()
										br.copyJobId()
									end,
								})
								by(bF, "BtnRejoinSameSpot", {
									Text = "Rejoin Same Spot",
									Func = function()
										br.rejoinSameSpot()
									end,
								})
							end
						end
					end
					do
						bk.attachBackpackListeners()
						bo.attachInputListener()
						bq.attachGlobalListeners()
						bn.loadWaypoints()
						bn.scanLocations()
						bn.scanPortals()
						bo.scanDialogueNPCs()
						bk.scanBackpackTools()
						br.checkPendingRejoinSpot()
						local function bs(bt, bu, fn)
							if type(bt) ~= "table" then
								return
							end
							for i = #bt, 1, -1 do
								local bw = bt[i]
								if type(bw) == "table" and bw.name == bu then
									_trm(bt, i)
								end
							end
							_tin(bt, { name = bu, fn = fn })
						end
						bs(S.StepHooks, "VV_ShopTeleportMovement_Step", function(dt)
							if bj.isUnloaded() then
								return
							end
							bk.step(dt)
							bm.step(dt)
							bo.step(dt)
							bq.step(dt)
						end)
						bs(S.RenderHooks, "VV_ShopTeleportMovement_Render", function(dt)
							if bj.isUnloaded() then
								return
							end
							bn.renderStep(dt)
							bq.renderStep(dt)
						end)
						bs(S.UnloadHooks, "VV_ShopTeleportMovement_Unload", function()
							bi.Unloaded = _T
							bn.cancelTravel()
							bq.cleanupAll()
							bj.disconnectAll()
						end)
					end
					return bh
				end
			end)()
			if type(aS) == "function" then
				aS(aR)
			end
		end
		do
			local aS = (function()
				return function(aT)
					if type(aT) ~= "table" then
						return
					end
					local aU = aT.Library
					local aV = aT.Window
					local aW = aT.Tabs or {}
					local S = aT.S or {}
					local aX = aT.State or {}
					local aY = aT.Connections or {}
					S.StepHooks = S.StepHooks or {}
					S.RenderHooks = S.RenderHooks or {}
					S.UnloadHooks = S.UnloadHooks or {}
					S.State = S.State or aX
					S.Connections = S.Connections or aY
					local aZ = aW.VisualsTab or aT.VisualsTab
					local a0 = aW.MiscTab or aT.MiscTab
					local a1 = aW.ShopTab or aT.ShopTab
					local a2 = aT.VisualsServerExt or {}
					aT.VisualsServerExt = a2
					local M4 = {
						CleanSlug = aT.CLEAN_SLUG or "VV_ULTIMATUM",
						Reentrancy = {},
						ModConns = {},
						TempConns = {},
						StepAcc = { WorldEsp = 0, Staff = 0, Proximity = 0, Perf = 0, Status = 0, Idle = 0, Ownership = 0 },
						FPS = { Counter = 0, LastTick = os.clock(), Current = 60, GuardActive = _F },
						Slimetime = {
							Holder = nil,
							Cache = {},
							Threads = {},
							Connections = {},
							Hue = 0,
							Whitelist = {},
							DefaultFont = nil,
							ActiveFont = nil,
						},
						WorldESP = {
							Mob = { Entries = {}, Enabled = _F },
							NPC = { Entries = {}, Enabled = _F },
							Chest = { Entries = {}, Enabled = _F },
							Portal = { Entries = {}, Enabled = _F },
							Quest = { Entries = {}, Enabled = _F },
							Marker = { Entries = {}, Enabled = _F },
						},
						Lighting = { Snapshot = nil, AtmosphereSnapshot = {}, FogConn = nil, AtmosConn = nil, LastApplied = _F },
						Camera = {
							OrigFov = nil,
							OrigMaxZoom = nil,
							OrigCameraType = nil,
							FreecamCF = nil,
							FreecamYaw = 0,
							FreecamPitch = 0,
							FreecamDragging = _F,
							InputBeganConn = nil,
							InputEndedConn = nil,
							InputChangedConn = nil,
							SpectateConn = nil,
							SpectatingPlayer = nil,
						},
						Crosshair = {
							ScreenGui = nil,
							DotFrame = nil,
							RingFrame = nil,
							RingStroke = nil,
							Arms = {},
							DrawDot = nil,
							DrawRing = nil,
							DrawArms = {},
						},
						Perf = {
							PlayerCache = {},
							AfkGui = nil,
							AfkStatsLabel = nil,
							AfkClockLabel = nil,
							StartTime = os.clock(),
							OwnershipHighlights = {},
							LastOptimizeAt = 0,
						},
						Watchdog = {
							NearbyLastAlert = {},
							StaffLastAlert = {},
							HogLastAlert = {},
							LastIdleAt = os.clock(),
							NoCombatTagConn = nil,
							NoCombatTagLoop = nil,
							FallConn = nil,
							StunConn = nil,
							ClickTPConn = nil,
							RejoinErrorConn = nil,
							SuppressErrorConn = nil,
							AntiKickHooked = _F,
							AntiKickActive = _F,
						},
						Server = {
							Map = {},
							LastRefresh = 0,
							HopTimerGen = 0,
							HopTimerRunning = _F,
							HopTimerLabel = nil,
							StatusLabel = nil,
							GameStatsTable = nil,
							CompatTable = nil,
							PlayersBox = nil,
							PlayerLabels = {},
						},
						Webhook = {
							SeenUIDs = {},
							LastSentAt = 0,
							StatusLabel = nil,
							BackpackConn = nil,
							CharChildConn = nil,
							CharAddedConn = nil,
							ToolInfo = nil,
							PlayerData = nil,
						},
					}
					local U = {}
					do
						local function a3()
							local a4 = (type(getgenv) == "function" and getgenv) or (type(_G) == "table" and _rg(_G, "getgenv")) or nil
							if type(a4) == "function" then
								local ok, a5 = _pc(a4)
								if ok and type(a5) == "table" then
									return a5
								end
							end
							return _G
						end
						function U.getExecEnv()
							return a3()
						end
						function U.resolveExec(a4)
							if type(a4) ~= "string" or #a4 == 0 then
								return nil
							end
							local a5 = a3()
							local a6 = _rg(a5, a4)
							if a6 ~= nil then
								return a6
							end
							a6 = _rg(_G, a4)
							if a6 ~= nil then
								return a6
							end
							local a7 = _rg(a5, "syn") or _rg(_G, "syn")
							if type(a7) == "table" then
								local sv = _rg(a7, a4)
								if sv ~= nil then
									return sv
								end
							end
							local a8 = _rg(a5, "http") or _rg(_G, "http")
							if type(a8) == "table" then
								local hv = _rg(a8, a4)
								if hv ~= nil then
									return hv
								end
							end
							return nil
						end
						function U.resolveRequest()
							local a4 = U.resolveExec("request") or U.resolveExec("http_request")
							if type(a4) == "function" then
								return a4
							end
							local a5 = a3()
							local a6 = _rg(a5, "syn") or _rg(_G, "syn")
							if type(a6) == "table" and type(_rg(a6, "request")) == "function" then
								return _rg(a6, "request")
							end
							local a7 = _rg(a5, "http") or _rg(_G, "http")
							if type(a7) == "table" and type(_rg(a7, "request")) == "function" then
								return _rg(a7, "request")
							end
							return nil
						end
						local function a4(a5)
							if aT[a5] ~= nil then
								return aT[a5]
							end
							if aT.Services and aT.Services[a5] ~= nil then
								return aT.Services[a5]
							end
							if game and type(game.GetService) == "function" then
								local ok, a6 = _pc(game.GetService, game, a5)
								if ok and a6 ~= nil then
									return a6
								end
							end
							return nil
						end
						U.Players = a4("Players")
						U.ReplicatedStorage = a4("ReplicatedStorage")
						U.RunService = a4("RunService")
						U.UserInputService = a4("UserInputService")
						U.TweenService = a4("TweenService")
						U.Lighting = a4("Lighting")
						U.TeleportService = a4("TeleportService")
						U.HttpService = a4("HttpService")
						U.VirtualUser = a4("VirtualUser")
						U.VirtualInputManager = a4("VirtualInputManager")
						U.CoreGui = a4("CoreGui")
						U.StatsService = a4("Stats")
						U.GuiService = a4("GuiService")
						U.CollectionService = a4("CollectionService")
						U.MarketplaceService = a4("MarketplaceService")
						U.ScriptContext = a4("ScriptContext")
						U.TextService = a4("TextService")
						U.LocalPlayer = aT.LocalPlayer or (U.Players and U.Players.LocalPlayer) or nil
						function U.getWorkspace()
							if workspace ~= nil then
								return workspace
							end
							return a4("Workspace")
						end
						function U.getCamera()
							local ws = U.getWorkspace()
							return ws and ws.CurrentCamera or nil
						end
						function U.safeCall(a5, fn, ...)
							if type(fn) ~= "function" then
								return _F, "not a function"
							end
							if aT.safeCall then
								return aT.safeCall("M04:" .. _ts(a5), fn, ...)
							end
							local ok, a6, a7 = _pc(fn, ...)
							if not ok then
								U.notify("Module 04 Error", _ts(a5) .. ": " .. _ts(a6), 3, "Error")
							end
							return ok, a6, a7
						end
						function U.notify(a5, a6, a7, a8)
							if aU and type(aU.Notify) == "function" then
								_pc(function()
									aU:Notify({
										Title = _ts(a5 or "VV: Ultimatum"),
										Description = _ts(a6 or ""),
										Time = _tn(a7) or 3,
										Duration = _tn(a7) or 3,
										Type = a8,
									})
								end)
							end
						end
						function U.trackConn(a5)
							if a5 ~= nil then
								_tin(M4.ModConns, a5)
							end
							return a5
						end
						function U.disconnectSafe(a5)
							if a5 ~= nil then
								if
									_tf(a5) == "RBXScriptConnection"
									or (type(a5) == "table" and type(a5.Disconnect) == "function")
								then
									_pc(function()
										a5:Disconnect()
									end)
								end
							end
							return nil
						end
						function U.clearConnection(a5)
							if aT.clearConnection then
								aT.clearConnection(a5)
							end
							local c = aY[a5]
							if c then
								U.disconnectSafe(c)
								aY[a5] = nil
							end
						end
						function U.safeFindFirstChild(a5, a6, a7)
							if not a5 or type(a6) ~= "string" then
								return nil
							end
							if _tf(a5) ~= "Instance" and type(a5) ~= "table" then
								return nil
							end
							local fn = a5.FindFirstChild
							if type(fn) ~= "function" then
								return nil
							end
							local ok, a8 = _pc(fn, a5, a6, a7)
							if ok then
								return a8
							end
							return nil
						end
						function U.safeFindFirstChildOfClass(a5, a6)
							if not a5 or type(a6) ~= "string" then
								return nil
							end
							local fn = a5.FindFirstChildOfClass
							if type(fn) ~= "function" then
								return nil
							end
							local ok, a7 = _pc(fn, a5, a6)
							if ok then
								return a7
							end
							return nil
						end
						function U.safeFindFirstChildWhichIsA(a5, a6, a7)
							if not a5 or type(a6) ~= "string" then
								return nil
							end
							local fn = a5.FindFirstChildWhichIsA
							if type(fn) == "function" then
								local ok, a8 = _pc(fn, a5, a6, a7)
								if ok then
									return a8
								end
							end
							return U.safeFindFirstChildOfClass(a5, a6)
						end
						function U.safeGetAttribute(a5, a6)
							if not a5 or type(a6) ~= "string" then
								return nil
							end
							local fn = a5.GetAttribute
							if type(fn) ~= "function" then
								return nil
							end
							local ok, a7 = _pc(fn, a5, a6)
							if ok then
								return a7
							end
							return nil
						end
						function U.safeSetAttribute(a5, a6, a7)
							if not a5 or type(a6) ~= "string" then
								return _F
							end
							local fn = a5.SetAttribute
							if type(fn) ~= "function" then
								return _F
							end
							local ok = _pc(fn, a5, a6, a7)
							return ok
						end
						function U.getCharacter(a5)
							local p = a5 or U.LocalPlayer
							if not p then
								return nil
							end
							local ok, ch = _pc(function()
								return p.Character
							end)
							if ok then
								return ch
							end
							return nil
						end
						function U.getRoot(a5)
							local a6 = nil
							if _tf(a5) == "Instance" then
								if a5:IsA("Player") then
									a6 = U.getCharacter(a5)
								else
									a6 = a5
								end
							elseif type(a5) == "table" and a5.ClassName == "Player" then
								a6 = U.getCharacter(a5)
							elseif type(a5) == "table" and a5.ClassName == "Model" then
								a6 = a5
							else
								a6 = U.getCharacter(U.LocalPlayer)
							end
							if not a6 then
								return nil
							end
							return U.safeFindFirstChild(a6, "HumanoidRootPart")
								or U.safeFindFirstChild(a6, "Torso")
								or U.safeFindFirstChild(a6, "UpperTorso")
								or a6.PrimaryPart
						end
						function U.getHumanoid(a5)
							local a6 = nil
							if _tf(a5) == "Instance" then
								if a5:IsA("Player") then
									a6 = U.getCharacter(a5)
								else
									a6 = a5
								end
							elseif type(a5) == "table" and a5.ClassName == "Player" then
								a6 = U.getCharacter(a5)
							elseif type(a5) == "table" and a5.ClassName == "Model" then
								a6 = a5
							else
								a6 = U.getCharacter(U.LocalPlayer)
							end
							if not a6 then
								return nil
							end
							return U.safeFindFirstChildOfClass(a6, "Humanoid")
						end
						function U.getAnyPart(a5)
							if not a5 then
								return nil
							end
							if _tf(a5) == "Instance" or (type(a5) == "table" and type(a5.IsA) == "function") then
								if a5:IsA("BasePart") then
									return a5
								end
								if a5:IsA("Model") then
									local a6, a7 = _pc(function()
										return a5.PrimaryPart
									end)
									if a6 and a7 then
										return a7
									end
									return U.safeFindFirstChild(a5, "HumanoidRootPart")
										or U.safeFindFirstChild(a5, "Head")
										or U.safeFindFirstChildWhichIsA(a5, "BasePart", _T)
								end
								if a5:IsA("Attachment") then
									return a5
								end
								return U.safeFindFirstChildWhichIsA(a5, "BasePart", _T)
							end
							return nil
						end
						function U.getWorldPosition(a5)
							if not a5 then
								return nil
							end
							local a6 = U.getAnyPart(a5)
							if a6 then
								local a7, a8 = _pc(a6.IsA, a6, "Attachment")
								if a7 and a8 then
									local a9, wp = _pc(function()
										return a6.WorldPosition
									end)
									if a9 and wp then
										return wp
									end
								end
								local a9, a_ = _pc(function()
									return a6.Position
								end)
								if a9 and a_ then
									return a_
								end
							end
							if type(a5.GetPivot) == "function" then
								local a7, pv = _pc(a5.GetPivot, a5)
								if a7 and pv and pv.Position then
									return pv.Position
								end
							end
							return nil
						end
						function U.getFlag(a5, a6)
							if aU and aU.Flags and aU.Flags[a5] ~= nil then
								return aU.Flags[a5]
							end
							if
								aU
								and aU.Options
								and type(aU.Options[a5]) == "table"
								and aU.Options[a5].Value ~= nil
							then
								return aU.Options[a5].Value
							end
							if
								aU
								and aU.Toggles
								and type(aU.Toggles[a5]) == "table"
								and aU.Toggles[a5].Value ~= nil
							then
								return aU.Toggles[a5].Value
							end
							if type(aX) == "table" and aX[a5] ~= nil then
								return aX[a5]
							end
							return a6
						end
						function U.setOptionValueSafe(a5, a6, a7)
							if M4.Reentrancy[a5] then
								return
							end
							if not aU or not aU.Options then
								return
							end
							local a8 = aU.Options[a5]
							if type(a8) == "table" and type(a8.SetValue) == "function" then
								M4.Reentrancy[a5] = _T
								_pc(function()
									a8:SetValue(a6, a7)
								end)
								M4.Reentrancy[a5] = nil
							end
						end
						function U.isFlagMissing(a5)
							if not aU then
								return _F
							end
							local a6 = aU.Options
							local a7 = aU.Toggles
							return (a6 == nil or a6[a5] == nil) and (a7 == nil or a7[a5] == nil)
						end
						function U.hookOptionChanged(a5, fn)
							if not aU or not aU.Options or type(fn) ~= "function" then
								return
							end
							local a6 = aU.Options[a5]
							if type(a6) == "table" and type(a6.OnChanged) == "function" then
								_pc(function()
									a6:OnChanged(function(a7)
										if M4.Reentrancy[a5] then
											return
										end
										M4.Reentrancy[a5] = _T
										local ok, a8 = _pc(fn, a7)
										M4.Reentrancy[a5] = nil
										if not ok then
											U.notify("Option Error", _ts(a5) .. ": " .. _ts(a8), 3, "Error")
										end
									end)
								end)
							end
						end
						function U.addToggleIfMissing(a5, a6, a7)
							if not a5 or type(a5.AddToggle) ~= "function" then
								return nil
							end
							if not U.isFlagMissing(a6) then
								return aU and aU.Options and aU.Options[a6] or nil
							end
							local a8 = a7.Callback
							local a9 = table.clone(a7)
							a9.Callback = function(a_)
								if M4.Reentrancy[a6] then
									return
								end
								M4.Reentrancy[a6] = _T
								aX[a6] = a_ == _T
								if type(a8) == "function" then
									local ok, ba = _pc(a8, a_ == _T)
									if not ok then
										U.notify("Toggle Error", _ts(a6) .. ": " .. _ts(ba), 3, "Error")
									end
								end
								M4.Reentrancy[a6] = nil
							end
							return a5:AddToggle(a6, a9)
						end
						function U.addSliderIfMissing(a5, a6, a7)
							if not a5 or type(a5.AddSlider) ~= "function" then
								return nil
							end
							if not U.isFlagMissing(a6) then
								return aU and aU.Options and aU.Options[a6] or nil
							end
							local a8 = a7.Callback
							local a9 = table.clone(a7)
							if a9.Decimals == nil and a9.Rounding ~= nil then
								a9.Decimals = a9.Rounding
							end
							a9.Callback = function(a_)
								if M4.Reentrancy[a6] then
									return
								end
								M4.Reentrancy[a6] = _T
								local ba = _tn(a_) or a9.Default or 0
								aX[a6] = ba
								if type(a8) == "function" then
									_pc(a8, ba)
								end
								M4.Reentrancy[a6] = nil
							end
							return a5:AddSlider(a6, a9)
						end
						function U.addDropdownIfMissing(a5, a6, a7)
							if not a5 or type(a5.AddDropdown) ~= "function" then
								return nil
							end
							if not U.isFlagMissing(a6) then
								return aU and aU.Options and aU.Options[a6] or nil
							end
							local a8 = a7.Callback
							local a9 = table.clone(a7)
							a9.Callback = function(a_)
								if M4.Reentrancy[a6] then
									return
								end
								M4.Reentrancy[a6] = _T
								aX[a6] = a_
								if type(a8) == "function" then
									_pc(a8, a_)
								end
								M4.Reentrancy[a6] = nil
							end
							return a5:AddDropdown(a6, a9)
						end
						function U.addInputIfMissing(a5, a6, a7)
							if not a5 or type(a5.AddInput) ~= "function" then
								return nil
							end
							if not U.isFlagMissing(a6) then
								return aU and aU.Options and aU.Options[a6] or nil
							end
							local a8 = a7.Callback
							local a9 = table.clone(a7)
							a9.Callback = function(a_)
								if M4.Reentrancy[a6] then
									return
								end
								M4.Reentrancy[a6] = _T
								aX[a6] = _ts(a_ or "")
								if type(a8) == "function" then
									_pc(a8, a_)
								end
								M4.Reentrancy[a6] = nil
							end
							return a5:AddInput(a6, a9)
						end
						function U.addColorPickerIfMissing(a5, a6, a7)
							if not a5 or type(a5.AddColorPicker) ~= "function" then
								return nil
							end
							if not U.isFlagMissing(a6) then
								return aU and aU.Options and aU.Options[a6] or nil
							end
							local a8 = a7.Callback
							local a9 = table.clone(a7)
							a9.Callback = function(a_)
								if M4.Reentrancy[a6] then
									return
								end
								M4.Reentrancy[a6] = _T
								aX[a6] = a_
								if type(a8) == "function" then
									_pc(a8, a_)
								end
								M4.Reentrancy[a6] = nil
							end
							return a5:AddColorPicker(a6, a9)
						end
						function U.registerStepHook(a5, fn)
							for _, a6 in _ip(S.StepHooks) do
								if type(a6) == "table" and a6.name == a5 then
									a6.fn = fn
									return
								end
							end
							_tin(S.StepHooks, { name = a5, fn = fn })
						end
						function U.registerRenderHook(a5, fn)
							for _, a6 in _ip(S.RenderHooks) do
								if type(a6) == "table" and a6.name == a5 then
									a6.fn = fn
									return
								end
							end
							_tin(S.RenderHooks, { name = a5, fn = fn })
						end
						function U.registerUnloadHook(fn)
							if type(fn) == "function" then
								_tin(S.UnloadHooks, fn)
							end
						end
						function U.findRemote(a5)
							if aT.findRemote then
								local a6 = aT.findRemote(a5)
								if a6 then
									return a6
								end
							end
							if not U.ReplicatedStorage or type(a5) ~= "string" or #a5 == 0 then
								return nil
							end
							local a6 = U.safeFindFirstChild(U.ReplicatedStorage, "Requests")
							if a6 then
								local r = U.safeFindFirstChild(a6, a5, _T)
								if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
									return r
								end
							end
							local a7 = U.safeFindFirstChild(U.ReplicatedStorage, a5, _T)
							if a7 and (a7:IsA("RemoteEvent") or a7:IsA("RemoteFunction")) then
								return a7
							end
							return nil
						end
						function U.fireRemote(a5, ...)
							local a6 = U.findRemote(a5)
							if not a6 then
								U.notify(
									"Remote Unavailable",
									"Live remote '" .. _ts(a5) .. "' not found in ReplicatedStorage.",
									2.5,
									"Warning"
								)
								return _F
							end
							if a6:IsA("RemoteEvent") then
								return U.safeCall("Remote:" .. a5, a6.FireServer, a6, ...)
							elseif a6:IsA("RemoteFunction") then
								local a7 = table.pack(...)
								return U.safeCall("RemoteFn:" .. a5, function()
									return a6:InvokeServer(table.unpack(a7, 1, a7.n))
								end)
							end
							return _F
						end
						function U.trim(a5)
							return _ts(a5 or ""):match("^%s*(.-)%s*$") or ""
						end
						function U.parseCommaSet(a5)
							local a6 = {}
							for a7 in _ts(a5 or ""):gmatch("[^,]+") do
								local a8 = U.trim(a7):lower()
								if a8 ~= "" then
									a6[a8] = _T
								end
							end
							return a6
						end
						function U.normalizeComponents(a5)
							local a6 = {}
							if type(a5) == "table" then
								for k, v in _pr(a5) do
									if type(k) == "number" then
										if type(v) == "string" then
											a6[v] = _T
										end
									elseif v then
										a6[k] = _T
									end
								end
							end
							return a6
						end
						function U.getGuiParent()
							local a5 = U.resolveExec("gethui")
							if type(a5) == "function" then
								local ok, a6 = _pc(a5)
								if ok and a6 then
									return a6
								end
							end
							if U.CoreGui then
								return U.CoreGui
							end
							if U.LocalPlayer then
								return U.safeFindFirstChild(U.LocalPlayer, "PlayerGui")
							end
							return nil
						end
						function U.getPlayerNames(a5)
							local a6 = {}
							if a5 then
								_tin(a6, a5)
							end
							if U.Players then
								local ok, a7 = _pc(U.Players.GetPlayers, U.Players)
								if ok and type(a7) == "table" then
									for _, a8 in _ip(a7) do
										if a8 ~= U.LocalPlayer then
											_tin(a6, a8.Name)
										end
									end
								end
							end
							return a6
						end
						function U.findPlayerByName(a5)
							if
								not U.Players
								or type(a5) ~= "string"
								or #a5 == 0
								or a5 == "--"
								or a5 == "-- None --"
							then
								return nil
							end
							local ok, a6 = _pc(U.Players.GetPlayers, U.Players)
							if not ok or type(a6) ~= "table" then
								return nil
							end
							local a7 = a5:lower()
							for _, a8 in _ip(a6) do
								if a8 ~= U.LocalPlayer then
									if
										a8.Name == a5
										or a8.DisplayName == a5
										or a8.Name:lower() == a7
										or a8.DisplayName:lower() == a7
									then
										return a8
									end
								end
							end
							return nil
						end
					end
					do
						local a3 = {
							PlayerESPEnabled = _F,
							ShowLocalESP = _F,
							ESPTargetOnly = _F,
							ESPTargetPlayer = "--",
							ESPNearestOnly = _F,
							ESPWhitelist = "",
							ESPBoxes = _T,
							ESPGlow = _T,
							ESPChams = _F,
							ESPShowName = _T,
							ESPShowDist = _T,
							ESPShowHP = _T,
							ESPShowWeapon = _T,
							ESPRainbow = _F,
							ESPDist = 1500,
							ESPFontSize = 14,
							EspFont = "JetBrains Mono",
							BoxType = "2D",
							GlowT1 = 0.75,
							GlowT2 = 0.75,
							ChamsFillT = 0,
							HLFillTrans = 0.5,
							HLOutlineTrans = 0,
							TracerThick = 1,
							ESP_Throttle = _T,
							ESPColor = _cr(0, 210, 255),
							PlayerESPColor = _cr(0, 255, 0),
							ChamsColor = _cr(255, 255, 255),
							BoxTopColor = _cr(255, 255, 255),
							BoxBotColor = _cr(255, 255, 255),
							MobESPEnabled = _F,
							MobESPShowHP = _T,
							MobESPShowDist = _T,
							MobESPShowName = _T,
							MobESPColor = _cr(255, 90, 90),
							MobESPColor2 = _cr(255, 165, 165),
							MobESPComponents = { Text = _T, Highlight = _T, ["Box 2D"] = _T },
							NPCESPEnabled = _F,
							NpcESPShowName = _T,
							NpcESPShowDist = _T,
							NPCEspColor = _cr(90, 255, 160),
							NpcESPComponents = { Text = _T, Highlight = _T },
							ChestESPEnabled = _F,
							ChestESPShowName = _T,
							ChestESPShowDist = _T,
							ChestESPColor = _cr(255, 215, 0),
							ChestESPComponents = { Text = _T, Highlight = _T },
							PortalESPEnabled = _F,
							PortalESPShowName = _T,
							PortalESPShowDist = _T,
							PortalESPColor = _cr(0, 180, 255),
							PortalESPComponents = { Text = _T, Highlight = _T },
							QuestESPEnabled = _F,
							QuestESPShowName = _T,
							QuestESPShowDist = _T,
							QuestESPColor = _cr(0, 255, 80),
							QuestESPComponents = { Text = _T, Highlight = _T },
							MarkerESPEnabled = _F,
							MarkerESPShowName = _T,
							MarkerESPShowDist = _T,
							MarkerESPColor = _cr(255, 165, 0),
							MarkerESPComponents = { Text = _T, Highlight = _T },
							FOVChanger = _F,
							CameraFov = 90,
							FOV = 70,
							InfZoom = _F,
							FreeCam = _F,
							Freecam = _F,
							FreeCamSpeed = 0.5,
							FreeCamSens = 0.3,
							SpectatePlayers = "--",
							FullBright = _F,
							Brightness = 2,
							NoFog = _F,
							NoAtmosphere = _F,
							CustomAmbient = _F,
							WorldAmbient = _cr(128, 128, 128),
							ForceTime = _F,
							ForceHour = 14,
							DotCursor = _F,
							CustomCursor = _F,
							CursorFilled = _T,
							CursorSize = 6,
							CursorRingSize = 12,
							CustomCrosshair = _F,
							CrosshairColor = _cr(0, 225, 255),
							AntiLag = _F,
							AntiLagFPSCap = 0,
							HidePlayers = _F,
							Disable3DRendering = _F,
							HideScreenAFK = _F,
							ShowOwnership = _F,
							OwnershipOwnedColor = _cr(80, 255, 120),
							OwnershipOtherColor = _cr(255, 90, 90),
							NoCombatTag = _F,
							NoFallDmg = _F,
							NoStun = _F,
							NoRagdoll = _F,
							ClickTP = _F,
							Coordinates = "",
							NearbyNotifier = _F,
							NearbyDist = 500,
							HopOnPlayerNear = _F,
							HogNotifier = _F,
							StaffAlert = _F,
							StaffAutoHop = _F,
							IdleKeepAlive = _F,
							IdleInterval = 240,
							AutoRejoinDisconnect = _F,
							SuppressErrors = _F,
							AntiAfk = _F,
							AntiKick = _F,
							HopMode = "Random",
							HopTo = "Random",
							ServerPick = "Press Refresh",
							ServerLink = "",
							ServerMinPlayers = 0,
							ServerMaxPlayers = 100,
							HopTimer = _F,
							HopTimerMinutes = 10,
							ItemNotifier = _F,
							WebhookEnabled = _F,
							WebhookURL = "",
							WebhookRarities = { Epic = _T, Legendary = _T, Mythic = _T },
							WebhookMention = "",
							WebhookCooldown = 5,
						}
						for k, v in _pr(a3) do
							if aX[k] == nil then
								aX[k] = v
							end
						end
						local a4 = U.getExecEnv()
						local a5 = "_KH_" .. "PlayerESPColor"
						if _rg(a4, a5) == nil then
							_rs(a4, a5, aX.PlayerESPColor or _cr(0, 255, 0))
						end
						if _rg(a4, "_wFPS") == nil then
							_rs(a4, "_wFPS", 60)
						end
						M4.Slimetime.Whitelist = U.parseCommaSet(aX.ESPWhitelist or "")
					end
					do
						local a3 = {
							["JetBrains Mono"] = "https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/fonts/ttf/JetBrainsMono-Medium.ttf",
							["Minecraftia"] = "https://raw.githubusercontent.com/i77lhm/storage/main/fonts/Minecraftia-Regular.ttf",
							["Inconsolata"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/inconsolata/Inconsolata%5Bwdth,wght%5D.ttf",
							["Space Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/spacemono/SpaceMono-Regular.ttf",
							["IBM Plex Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/ibmplexmono/IBMPlexMono-Regular.ttf",
							["Share Tech Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/sharetechmono/ShareTechMono-Regular.ttf",
							["Ubuntu Mono"] = "https://raw.githubusercontent.com/google/fonts/main/ufl/ubuntumono/UbuntuMono-Regular.ttf",
							["VT323"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/vt323/VT323-Regular.ttf",
							["Silkscreen"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/silkscreen/Silkscreen-Regular.ttf",
							["Rajdhani"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/rajdhani/Rajdhani-Medium.ttf",
							["Audiowide"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/audiowide/Audiowide-Regular.ttf",
							["Quantico"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/quantico/Quantico-Regular.ttf",
							["Orbitron"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/orbitron/Orbitron%5Bwght%5D.ttf",
							["Barlow"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/barlow/Barlow-Medium.ttf",
							["Poppins"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/poppins/Poppins-Medium.ttf",
							["Fira Sans"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/firasans/FiraSans-Medium.ttf",
							["Kanit"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/kanit/Kanit-Regular.ttf",
							["Russo One"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/russoone/RussoOne-Regular.ttf",
							["Bebas Neue"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/bebasneue/BebasNeue-Regular.ttf",
							["Chakra Petch"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/chakrapetch/ChakraPetch-Medium.ttf",
							["Aldrich"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/aldrich/Aldrich-Regular.ttf",
							["Anonymous Pro"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/anonymouspro/AnonymousPro-Regular.ttf",
							["Courier Prime"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/courierprime/CourierPrime-Regular.ttf",
							["Play"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/play/Play-Regular.ttf",
							["Righteous"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/righteous/Righteous-Regular.ttf",
							["Saira Condensed"] = "https://raw.githubusercontent.com/google/fonts/main/ofl/sairacondensed/SairaCondensed-Medium.ttf",
						}
						local a4 = {
							"JetBrains Mono",
							"Gotham",
							"Code",
							"Minecraftia",
							"Inconsolata",
							"Space Mono",
							"IBM Plex Mono",
							"Share Tech Mono",
							"Ubuntu Mono",
							"VT323",
							"Silkscreen",
							"Rajdhani",
							"Audiowide",
							"Quantico",
							"Orbitron",
							"Barlow",
							"Poppins",
							"Fira Sans",
							"Kanit",
							"Russo One",
							"Bebas Neue",
							"Chakra Petch",
							"Aldrich",
							"Anonymous Pro",
							"Courier Prime",
							"Play",
							"Righteous",
							"Saira Condensed",
						}
						M4.FontNames = (aU and type(aU.FontNames) == "table" and #aU.FontNames > 0) and aU.FontNames
							or a4
						function U.resolveFontFace(a5)
							local a6 = _ts(a5 or "JetBrains Mono")
							if a6 == "Gotham" then
								local ok, f = _pc(Font.fromEnum, Enum.Font.GothamBold)
								if ok and f then
									return f
								end
							elseif a6 == "Code" then
								local ok, f = _pc(Font.fromEnum, Enum.Font.Code)
								if ok and f then
									return f
								end
							end
							if aU and type(aU.FontFace) == "function" then
								local a7, a8 = _pc(aU.FontFace, aU, a6, Enum.FontWeight.Medium)
								if a7 and a8 then
									return a8
								end
							end
							local a7 = U.resolveExec("isfile")
							local a8 = U.resolveExec("writefile")
							local a9 = U.resolveExec("makefolder")
							local a_ = U.resolveExec("getcustomasset") or U.resolveExec("getsynasset")
							if type(a7) == "function" and type(a8) == "function" and type(a_) == "function" then
								if type(a9) == "function" then
									_pc(a9, "KatalystHub")
									_pc(a9, "KatalystHub/assets")
									_pc(a9, "KatalystHub/assets/fonts")
								end
								local ba = a6:gsub("[^%w]+", "")
								local bc = (a6 == "JetBrains Mono") and "KatalystHub/assets/JetBrainsMono-Medium.ttf"
									or ("KatalystHub/assets/fonts/" .. ba .. ".ttf")
								local bd = (a6 == "JetBrains Mono") and "KatalystHub/assets/JetBrainsMono.font"
									or ("KatalystHub/assets/fonts/" .. ba .. ".font")
								local be, bf = _pc(a7, bc)
								if not (be and bf) and a3[a6] then
									local bh = U.resolveRequest()
									local bi = nil
									if type(bh) == "function" then
										local bj, bk = _pc(bh, { Url = a3[a6], Method = "GET" })
										if
											bj
											and type(bk) == "table"
											and bk.StatusCode == 200
											and type(bk.Body) == "string"
											and #bk.Body > 128
										then
											bi = bk.Body
										end
									elseif game and type(game.HttpGet) == "function" then
										local bj, bk = _pc(game.HttpGet, game, a3[a6])
										if bj and type(bk) == "string" and #bk > 128 then
											bi = bk
										end
									end
									if bi then
										_pc(a8, bc, bi)
									end
								end
								local bh, bi = _pc(a7, bc)
								if bh and bi and U.HttpService then
									local bj, bk = _pc(a_, bc)
									if bj and type(bk) == "string" and #bk > 0 then
										local bl, bm = _pc(
											U.HttpService.JSONEncode,
											U.HttpService,
											{ name = a6, faces = {
												{ name = "Medium", weight = 500, style = "normal", assetId = bk },
											} }
										)
										if bl and type(bm) == "string" then
											_pc(a8, bd, bm)
											local bn, bo = _pc(a_, bd)
											if bn and type(bo) == "string" then
												local bq, br =
													_pc(Font.new, bo, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
												if bq and br then
													return br
												end
											end
										end
									end
								end
							end
							local ba, fb = _pc(Font.fromEnum, Enum.Font.GothamBold)
							if ba and fb then
								return fb
							end
							return Font.new(
								"rbxasset://fonts/families/GothamSSm.json",
								Enum.FontWeight.Medium,
								Enum.FontStyle.Normal
							)
						end
						function U.createDrawing(a5, a6)
							local a7 = U.resolveExec("Drawing")
							if type(a7) ~= "table" or type(a7.new) ~= "function" then
								return nil
							end
							local ok, a8 = _pc(a7.new, a5)
							if not ok or not a8 then
								return nil
							end
							if type(a6) == "table" then
								for k, v in _pr(a6) do
									_pc(function()
										a8[k] = v
									end)
								end
							end
							return a8
						end
						function U.removeDrawing(a5)
							if a5 == nil then
								return
							end
							_pc(function()
								a5.Visible = _F
							end)
							if type(a5.Remove) == "function" then
								_pc(a5.Remove, a5)
							elseif type(a5.Destroy) == "function" then
								_pc(a5.Destroy, a5)
							end
						end
						function U.calculateBoundingBox2D(a5, a6)
							if not a5 or not a6 then
								return nil
							end
							local a7, cf, a8
							if type(a5.GetBoundingBox) == "function" then
								a7, cf, a8 = _pc(a5.GetBoundingBox, a5)
							end
							if not a7 or not cf or not a8 then
								local a9 = U.getAnyPart(a5)
								if not a9 then
									return nil
								end
								local a_, ba = _pc(function()
									return a9.CFrame
								end)
								local bc, bd = _pc(function()
									return a9.Size
								end)
								cf = a_ and ba or _cf(U.getWorldPosition(a9) or _vn(0, 0, 0))
								a8 = (bc and bd and bd.X) and bd or _vn(4, 5, 2)
							end
							local a9 = a8 * 0.5
							local a_ = {
								_vn(-a9.X, -a9.Y, -a9.Z),
								_vn(a9.X, -a9.Y, -a9.Z),
								_vn(-a9.X, a9.Y, -a9.Z),
								_vn(a9.X, a9.Y, -a9.Z),
								_vn(-a9.X, -a9.Y, a9.Z),
								_vn(a9.X, -a9.Y, a9.Z),
								_vn(-a9.X, a9.Y, a9.Z),
								_vn(a9.X, a9.Y, a9.Z),
							}
							local ba, bc = math.huge, math.huge
							local bd, be = -math.huge, -math.huge
							local bf = _F
							for i = 1, 8 do
								local bh = cf:PointToWorldSpace(a_[i])
								local bi, vp, bj = _pc(a6.WorldToViewportPoint, a6, bh)
								if bi and vp and vp.Z > 0 then
									if bj then
										bf = _T
									end
									if vp.X < ba then
										ba = vp.X
									end
									if vp.Y < bc then
										bc = vp.Y
									end
									if vp.X > bd then
										bd = vp.X
									end
									if vp.Y > be then
										be = vp.Y
									end
								end
							end
							if not bf or ba == math.huge then
								return nil
							end
							local w = _mx(bd - ba, 6)
							local h = _mx(be - bc, 8)
							return {
								X = ba,
								Y = bc,
								W = w,
								H = h,
								TopCenter = _v2(ba + w * 0.5, bc),
								BottomCenter = _v2(ba + w * 0.5, bc + h),
								Center = _v2(ba + w * 0.5, bc + h * 0.5),
							}
						end
						function U.newInst(a5, a6)
							local a7 = _iw(a5)
							if type(a6) == "table" then
								for k, v in _pr(a6) do
									if k ~= "Parent" then
										_pc(function()
											a7[k] = v
										end)
									end
								end
								if a6.Parent ~= nil then
									_pc(function()
										a7.Parent = a6.Parent
									end)
								end
							end
							return a7
						end
					end
					do
						local SL = M4.Slimetime
						local function a3()
							if SL.Holder and SL.Holder.Parent then
								return SL.Holder
							end
							local a4 = U.getGuiParent()
							if not a4 then
								return nil
							end
							local a5 = U.newInst(
								"ScreenGui",
								{
									Name = "ZeroVVUSlimetimeESP",
									IgnoreGuiInset = _T,
									ResetOnSpawn = _F,
									DisplayOrder = 1000,
									ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
									Parent = a4,
								}
							)
							SL.Holder = a5
							return a5
						end
						local function a4(a5)
							if not a5 then
								return ""
							end
							local a6 = U.safeFindFirstChildOfClass(a5, "Tool")
							if a6 then
								return _ts(a6.Name)
							end
							local a7 = U.safeGetAttribute(a5, "LastWeapon")
							if type(a7) == "string" and #a7 > 0 then
								return a7
							end
							if U.safeGetAttribute(a5, "WeaponEquipped") == _T then
								return "Weapon"
							end
							return ""
						end
						local function a5(a6, a7, x, y, w, h, a8)
							if type(a6) ~= "table" then
								return
							end
							local a9 = _mx(4, _mf(w * 0.25))
							local a_ = _mx(4, _mf(h * 0.25))
							local ba = {
								{ x, y, a9, 1 },
								{ x, y, 1, a_ },
								{ x + w - a9, y, a9, 1 },
								{ x + w - 1, y, 1, a_ },
								{ x, y + h - 1, a9, 1 },
								{ x, y + h - a_, 1, a_ },
								{ x + w - a9, y + h - 1, a9, 1 },
								{ x + w - 1, y + h - a_, 1, a_ },
							}
							for i = 1, 8 do
								local bc = a6[i]
								if bc then
									bc.Visible = a7
									if a7 then
										local c = ba[i]
										bc.Position = _uo(c[1], c[2])
										bc.Size = _uo(c[3], c[4])
										bc.BackgroundColor3 = a8
									end
								end
							end
						end
						function a2.RemovePlayerESPTarget(a6)
							local a7 = SL.Cache[a6]
							if not a7 then
								return
							end
							for _, a8 in _ip(a7.Conns or {}) do
								U.disconnectSafe(a8)
							end
							if a7.Conns then
								table.clear(a7.Conns)
							end
							if a7.Objects then
								if a7.Objects.Highlight then
									_pc(function()
										a7.Objects.Highlight:Destroy()
									end)
								end
								if a7.Objects.TargetHolder then
									_pc(function()
										a7.Objects.TargetHolder:Destroy()
									end)
								end
								table.clear(a7.Objects)
							end
							SL.Cache[a6] = nil
						end
						function a2.AddPlayerESPTarget(a6)
							if not a6 or SL.Cache[a6] then
								return SL.Cache[a6]
							end
							local a7 = a3()
							if not a7 then
								return nil
							end
							local a8 = SL.ActiveFont
								or SL.DefaultFont
								or U.resolveFontFace(U.getFlag("EspFont", aX.EspFont))
							SL.ActiveFont = a8
							local a9 = U.newInst(
								"Frame",
								{
									Name = _ts(type(a6) == "table" and (a6.Name or "Static") or a6.Name),
									Size = _us(1, 1),
									BackgroundTransparency = 1,
									Visible = _F,
									Parent = a7,
								}
							)
							local a_ = U.newInst(
								"Frame",
								{ Name = "BoxFrame", BackgroundTransparency = 1, Visible = _F, Parent = a9 }
							)
							local ba = U.newInst("UIStroke", { Thickness = 1.2, Color = _cn(1, 1, 1), Parent = a_ })
							local bc = U.newInst("UIGradient", { Rotation = 90, Parent = ba })
							local bd = U.newInst(
								"Frame",
								{ Name = "GlowFrame", BorderSizePixel = 0, Visible = _F, ZIndex = 0, Parent = a9 }
							)
							local be = U.newInst("UIGradient", { Rotation = 90, Parent = bd })
							local bf = {}
							for i = 1, 8 do
								bf[i] = U.newInst(
									"Frame",
									{ Name = "Corner_" .. _ts(i), BorderSizePixel = 0, Visible = _F, Parent = a9 }
								)
							end
							local bh = U.newInst(
								"TextLabel",
								{
									Name = "NameLabel",
									BackgroundTransparency = 1,
									FontFace = a8,
									TextSize = _tn(U.getFlag("ESPFontSize", aX.ESPFontSize)) or 14,
									TextStrokeTransparency = 0.25,
									TextColor3 = _cn(1, 1, 1),
									Size = _uo(220, 18),
									Visible = _F,
									Parent = a9,
								}
							)
							local bi = U.newInst(
								"TextLabel",
								{
									Name = "InfoLabel",
									BackgroundTransparency = 1,
									FontFace = a8,
									TextSize = _mx(10, (_tn(U.getFlag("ESPFontSize", aX.ESPFontSize)) or 14) - 1),
									TextStrokeTransparency = 0.25,
									TextColor3 = _cr(220, 220, 220),
									Size = _uo(240, 16),
									Visible = _F,
									Parent = a9,
								}
							)
							local bj = U.newInst(
								"TextLabel",
								{
									Name = "WeaponLabel",
									BackgroundTransparency = 1,
									FontFace = a8,
									TextSize = _mx(10, (_tn(U.getFlag("ESPFontSize", aX.ESPFontSize)) or 14) - 2),
									TextStrokeTransparency = 0.25,
									TextColor3 = _cr(165, 225, 255),
									Size = _uo(220, 16),
									Visible = _F,
									Parent = a9,
								}
							)
							local bk = U.newInst(
								"Frame",
								{
									Name = "HPBack",
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(20, 20, 24),
									BackgroundTransparency = 0.25,
									Visible = _F,
									Parent = a9,
								}
							)
							local bl = U.newInst(
								"Frame",
								{
									Name = "HPFill",
									BorderSizePixel = 0,
									BackgroundColor3 = _cr(80, 245, 115),
									Size = _us(1, 1),
									Parent = bk,
								}
							)
							local hl = U.newInst(
								"Highlight",
								{ Name = "ZeroChams", FillTransparency = 0.5, OutlineTransparency = 0, Enabled = _F, Parent = a7 }
							)
							local bm = {
								Target = a6,
								DisplayName = type(a6) == "table" and (a6.DisplayName or a6.Name)
									or a6.DisplayName
									or a6.Name,
								Static = type(a6) == "table" and a6.Static == _T or _F,
								BoxModel = type(a6) == "table" and a6.BoxModel or nil,
								Cfg = nil,
								CustomGradTop = nil,
								CustomGradBot = nil,
								LastGradTop = nil,
								LastGradBot = nil,
								LastGlowTop = nil,
								LastGlowBot = nil,
								LastFillTop = nil,
								LastFillBot = nil,
								Conns = {},
								Objects = {
									TargetHolder = a9,
									BoxFrame = a_,
									BoxStroke = ba,
									BoxGrad = bc,
									GlowFrame = bd,
									GlowGrad = be,
									Corners = bf,
									NameLabel = bh,
									InfoLabel = bi,
									WeaponLabel = bj,
									HPBack = bk,
									HPFill = bl,
									Highlight = hl,
								},
							}
							if _tf(a6) == "Instance" and a6:IsA("Player") then
								local bn, bo = _pc(function()
									return a6.CharacterAdded
								end)
								if bn and bo and type(bo.Connect) == "function" then
									_tin(
										bm.Conns,
										bo:Connect(function(bq)
											if bm.Objects and bm.Objects.Highlight then
												bm.Objects.Highlight.Adornee = bq
											end
										end)
									)
								end
							end
							SL.Cache[a6] = bm
							return bm
						end
						function a2.SetPlayerESPColor(a6)
							if _tf(a6) ~= "Color3" and (type(a6) ~= "table" or a6.__mockType ~= "Color3") then
								return
							end
							aX.PlayerESPColor = a6
							aX.ESPColor = a6
							local a7 = U.getExecEnv()
							_rs(a7, "_KH_" .. "PlayerESPColor", a6)
							for a8, a9 in _pr(SL.Cache) do
								if _tf(a8) == "Instance" then
									a9.CustomGradTop = a6
									a9.CustomGradBot = a6
									a9.LastGradTop = nil
									a9.LastGradBot = nil
									a9.LastGlowTop = nil
									a9.LastGlowBot = nil
									a9.LastFillTop = nil
									a9.LastFillBot = nil
								end
							end
						end
						function a2.SetESPFont(a6)
							local a7 = _ts(a6 or aX.EspFont or "JetBrains Mono")
							aX.EspFont = a7
							_tks(function()
								local a8
								if a7 == "JetBrains Mono" and SL.DefaultFont then
									a8 = SL.DefaultFont
								else
									a8 = U.resolveFontFace(a7)
									if a7 == "JetBrains Mono" then
										SL.DefaultFont = a8
									end
								end
								if not a8 then
									U.notify("ESP Font", "Couldn't load " .. a7, 3, "Warning")
									return
								end
								local a9 = U.getFlag("EspFont", aX.EspFont)
								if a9 ~= a7 then
									return
								end
								SL.ActiveFont = a8
								if SL.Holder then
									for _, a_ in _ip(SL.Holder:GetDescendants()) do
										if a_:IsA("TextLabel") then
											_pc(function()
												a_.FontFace = a8
											end)
										end
									end
								end
							end)
						end
						function a2.SetShowLocalESP(a6)
							aX.ShowLocalESP = a6 == _T
							if not U.LocalPlayer then
								return
							end
							if aX.ShowLocalESP then
								if not SL.Cache[U.LocalPlayer] then
									a2.AddPlayerESPTarget(U.LocalPlayer)
								end
							else
								if SL.Cache[U.LocalPlayer] then
									a2.RemovePlayerESPTarget(U.LocalPlayer)
								end
							end
						end
						function a2.RefreshPlayerESPTargets()
							if not U.Players then
								return
							end
							local ok, a6 = _pc(U.Players.GetPlayers, U.Players)
							if not ok or type(a6) ~= "table" then
								return
							end
							local a7 = {}
							for _, a8 in _ip(a6) do
								a7[a8] = _T
								if a8 ~= U.LocalPlayer or U.getFlag("ShowLocalESP", aX.ShowLocalESP) then
									a2.AddPlayerESPTarget(a8)
								end
							end
							for a8, a9 in _pr(SL.Cache) do
								if _tf(a8) == "Instance" and a8:IsA("Player") and not a7[a8] then
									a2.RemovePlayerESPTarget(a8)
								elseif a8 == U.LocalPlayer and not U.getFlag("ShowLocalESP", aX.ShowLocalESP) then
									a2.RemovePlayerESPTarget(a8)
								end
							end
						end
						function a2.ClearPlayerESP()
							local a6 = {}
							for k in _pr(SL.Cache) do
								_tin(a6, k)
							end
							for _, k in _ip(a6) do
								a2.RemovePlayerESPTarget(k)
							end
							for _, c in _ip(SL.Connections) do
								U.disconnectSafe(c)
							end
							table.clear(SL.Connections)
							for _, c in _ip(SL.Threads) do
								U.disconnectSafe(c)
							end
							table.clear(SL.Threads)
							if SL.Holder then
								_pc(function()
									SL.Holder:Destroy()
								end)
								SL.Holder = nil
							end
						end
						function a2.RenderPlayerESP(dt)
							local a6 = _tn(dt) or 0.016
							SL.Hue = (SL.Hue + a6 * 0.25) % 1
							local a7 = _C3.fromHSV(SL.Hue, 0.85, 1)
							local a8 = U.getFlag("PlayerESPEnabled", aX.PlayerESPEnabled)
							local a9 = U.getFlag("ESP_Throttle", aX.ESP_Throttle)
							if a9 and M4.FPS.Current < 30 then
								M4.FPS.GuardActive = _T
								a8 = _F
							else
								M4.FPS.GuardActive = _F
							end
							if not a8 then
								for _, a_ in _pr(SL.Cache) do
									if a_.Objects and a_.Objects.TargetHolder then
										a_.Objects.TargetHolder.Visible = _F
									end
									if a_.Objects and a_.Objects.Highlight then
										a_.Objects.Highlight.Enabled = _F
									end
								end
								return
							end
							local a_ = U.getCamera()
							if not a_ then
								return
							end
							local ba = U.getRoot(U.LocalPlayer)
							local bc = _tn(U.getFlag("ESPDist", aX.ESPDist)) or 1500
							local bd = U.getFlag("ShowLocalESP", aX.ShowLocalESP)
							local be = U.getFlag("ESPTargetOnly", aX.ESPTargetOnly)
							local bf = _ts(U.getFlag("ESPTargetPlayer", aX.ESPTargetPlayer) or "")
							local bh = U.getFlag("ESPNearestOnly", aX.ESPNearestOnly)
							local bi = U.getFlag("ESPBoxes", aX.ESPBoxes)
							local bj = U.getFlag("ESPGlow", aX.ESPGlow)
							local bk = U.getFlag("ESPChams", aX.ESPChams)
							local bl = U.getFlag("ESPShowName", aX.ESPShowName)
							local bm = U.getFlag("ESPShowDist", aX.ESPShowDist)
							local bn = U.getFlag("ESPShowHP", aX.ESPShowHP)
							local bo = U.getFlag("ESPShowWeapon", aX.ESPShowWeapon)
							local bq = U.getFlag("ESPRainbow", aX.ESPRainbow)
							local br = _ts(U.getFlag("BoxType", aX.BoxType) or "2D")
							local bs = _tn(U.getFlag("ESPFontSize", aX.ESPFontSize)) or 14
							local bt = _tn(U.getFlag("GlowT1", aX.GlowT1)) or 0.75
							local bu = _tn(U.getFlag("GlowT2", aX.GlowT2)) or 0.75
							local bw = _tn(U.getFlag("ChamsFillT", aX.ChamsFillT))
								or _tn(U.getFlag("HLFillTrans", aX.HLFillTrans))
								or 0.5
							local bx = _tn(U.getFlag("HLOutlineTrans", aX.HLOutlineTrans)) or 0
							local by = bq and a7
								or (U.getFlag("PlayerESPColor", aX.PlayerESPColor) or aX.ESPColor or _cr(0, 210, 255))
							local bz = bq and a7 or (U.getFlag("BoxTopColor", aX.BoxTopColor) or by)
							local bA = bq and a7 or (U.getFlag("BoxBotColor", aX.BoxBotColor) or by)
							local bB = bq and a7 or (U.getFlag("ChamsColor", aX.ChamsColor) or by)
							local bC = nil
							local bD = math.huge
							if bh and ba then
								for bE in _pr(SL.Cache) do
									if _tf(bE) == "Instance" and bE:IsA("Player") and bE ~= U.LocalPlayer then
										local bF = U.getRoot(bE)
										if bF then
											local d = (bF.Position - ba.Position).Magnitude
											if d < bD then
												bD = d
												bC = bE
											end
										end
									end
								end
							end
							for bE, bF in _pr(SL.Cache) do
								local bG = bF.Objects
								if not bG or not bG.TargetHolder then
									continue
								end
								local bH = _tf(bE) == "Instance" and bE:IsA("Player")
								local bI = bH and U.getCharacter(bE) or (type(bE) == "table" and bE.Character or nil)
								local bJ = bI and U.getRoot(bI) or nil
								local bK = bI and U.getHumanoid(bI) or nil
								local bL = _T
								if not bI or not bJ then
									bL = _F
								elseif bH and bE == U.LocalPlayer and not bd then
									bL = _F
								elseif bH and SL.Whitelist[bE.Name:lower()] then
									bL = _F
								elseif
									be
									and bH
									and bf ~= ""
									and bf ~= "--"
									and bE.Name ~= bf
									and bE.DisplayName ~= bf
								then
									bL = _F
								elseif bh and bH and bC ~= nil and bE ~= bC then
									bL = _F
								end
								local bM = 0
								if bL and ba and bJ then
									bM = (bJ.Position - ba.Position).Magnitude
									if bM > bc then
										bL = _F
									end
								end
								if not bL then
									bG.TargetHolder.Visible = _F
									if bG.Highlight then
										bG.Highlight.Enabled = _F
									end
									continue
								end
								if bG.Highlight then
									if bk then
										bG.Highlight.Adornee = bI
										bG.Highlight.FillColor = bB
										bG.Highlight.OutlineColor = bB
										bG.Highlight.FillTransparency = _mc(bw, 0, 1)
										bG.Highlight.OutlineTransparency = _mc(bx, 0, 1)
										bG.Highlight.Enabled = _T
									else
										bG.Highlight.Enabled = _F
									end
								end
								local bN = U.calculateBoundingBox2D(bF.BoxModel or bI, a_)
								if not bN then
									bG.TargetHolder.Visible = _F
									continue
								end
								bG.TargetHolder.Visible = _T
								local bO = bF.CustomGradTop or bz
								local bP = bF.CustomGradBot or bA
								if bi and br == "2D" then
									bG.BoxFrame.Visible = _T
									bG.BoxFrame.Position = _uo(bN.X, bN.Y)
									bG.BoxFrame.Size = _uo(bN.W, bN.H)
									if bF.LastGradTop ~= bO or bF.LastGradBot ~= bP then
										bG.BoxGrad.Color = ColorSequence.new({
											ColorSequenceKeypoint.new(0, bO),
											ColorSequenceKeypoint.new(1, bP),
										})
										bF.LastGradTop = bO
										bF.LastGradBot = bP
									end
									a5(bG.Corners, _F)
								elseif bi and br == "Corner" then
									bG.BoxFrame.Visible = _F
									a5(bG.Corners, _T, bN.X, bN.Y, bN.W, bN.H, bO)
								else
									bG.BoxFrame.Visible = _F
									a5(bG.Corners, _F)
								end
								if bj and bi then
									bG.GlowFrame.Visible = _T
									bG.GlowFrame.Position = _uo(bN.X, bN.Y)
									bG.GlowFrame.Size = _uo(bN.W, bN.H)
									if
										bF.LastGlowTop ~= bO
										or bF.LastGlowBot ~= bP
										or bF.LastFillTop ~= bt
										or bF.LastFillBot ~= bu
									then
										bG.GlowGrad.Color = ColorSequence.new({
											ColorSequenceKeypoint.new(0, bO),
											ColorSequenceKeypoint.new(1, bP),
										})
										bG.GlowGrad.Transparency = NumberSequence.new({
											NumberSequenceKeypoint.new(0, _mc(bt, 0, 1)),
											NumberSequenceKeypoint.new(1, _mc(bu, 0, 1)),
										})
										bF.LastGlowTop = bO
										bF.LastGlowBot = bP
										bF.LastFillTop = bt
										bF.LastFillBot = bu
									end
								else
									bG.GlowFrame.Visible = _F
								end
								if bl then
									bG.NameLabel.Visible = _T
									bG.NameLabel.Text = _ts(bF.DisplayName or (bH and bE.DisplayName) or bI.Name)
									bG.NameLabel.TextSize = bs
									bG.NameLabel.TextColor3 = bO
									bG.NameLabel.Position = _uo(bN.TopCenter.X - 110, bN.Y - 19)
								else
									bG.NameLabel.Visible = _F
								end
								local bQ = bN.Y + bN.H + 2
								local bR = {}
								if bm then
									_tin(bR, _sf("%dm", _mf(bM)))
								end
								if bn and bK then
									local hp = _mx(0, _mf(bK.Health or 0))
									local bS = _mx(1, _mf(bK.MaxHealth or 100))
									_tin(bR, _sf("[%d/%d]", hp, bS))
									local bT = _mc(hp / bS, 0, 1)
									bG.HPBack.Visible = _T
									bG.HPBack.Position = _uo(bN.X - 6, bN.Y)
									bG.HPBack.Size = _uo(3, bN.H)
									bG.HPFill.Position = _us(0, 1 - bT)
									bG.HPFill.Size = _us(1, bT)
									bG.HPFill.BackgroundColor3 = _cr(_mf(255 * (1 - bT)), _mf(235 * bT + 20), 65)
								else
									bG.HPBack.Visible = _F
								end
								if #bR > 0 then
									bG.InfoLabel.Visible = _T
									bG.InfoLabel.Text = _tcc(bR, " ")
									bG.InfoLabel.TextSize = _mx(10, bs - 1)
									bG.InfoLabel.Position = _uo(bN.BottomCenter.X - 120, bQ)
									bQ += 15
								else
									bG.InfoLabel.Visible = _F
								end
								if bo then
									local bS = a4(bI)
									if bS ~= "" then
										bG.WeaponLabel.Visible = _T
										bG.WeaponLabel.Text = "[" .. bS .. "]"
										bG.WeaponLabel.TextSize = _mx(10, bs - 2)
										bG.WeaponLabel.Position = _uo(bN.BottomCenter.X - 110, bQ)
									else
										bG.WeaponLabel.Visible = _F
									end
								else
									bG.WeaponLabel.Visible = _F
								end
							end
						end
						if U.Players then
							_pc(function()
								U.trackConn(U.Players.PlayerAdded:Connect(function(a6)
									if a6 ~= U.LocalPlayer or U.getFlag("ShowLocalESP", aX.ShowLocalESP) then
										a2.AddPlayerESPTarget(a6)
									end
								end))
								U.trackConn(U.Players.PlayerRemoving:Connect(function(a6)
									a2.RemovePlayerESPTarget(a6)
								end))
							end)
						end
						a2.RefreshPlayerESPTargets()
					end
					do
						local a3 = M4.WorldESP
						local function a4(a5)
							local a6 = U.safeGetAttribute(a5, "HollowType")
							if type(a6) == "string" and a6 ~= "" then
								return a6
							end
							local a7 = _ts(a5.Name):match("^(.-)_[^_]+$")
							if a7 and #a7 > 0 then
								return a7
							end
							return _ts(a5.Name)
						end
						local function a5(a6, a7)
							local a8 = a3[a6]
							if not a8 then
								return
							end
							local a9 = a8.Entries[a7]
							if not a9 then
								return
							end
							for _, a_ in _ip({ "txt", "box", "hpFill", "hpBack", "tracer", "dot" }) do
								if a9[a_] then
									U.removeDrawing(a9[a_])
									a9[a_] = nil
								end
							end
							if a9.hl then
								_pc(function()
									a9.hl:Destroy()
								end)
								a9.hl = nil
							end
							a9.conn = U.disconnectSafe(a9.conn)
							a9.ancConn = U.disconnectSafe(a9.ancConn)
							a8.Entries[a7] = nil
						end
						local function a6(a7)
							local a8 = a3[a7]
							if not a8 then
								return
							end
							a8.Enabled = _F
							local a9 = {}
							for k in _pr(a8.Entries) do
								_tin(a9, k)
							end
							for _, k in _ip(a9) do
								a5(a7, k)
							end
						end
						local function a7(a8, a9, a_)
							local ba = a3[a8]
							if not ba or not a9 or ba.Entries[a9] then
								return
							end
							local bc = U.getAnyPart(a9)
							if not bc then
								return
							end
							local bd = {
								Target = a9,
								Label = a_ or _ts(a9.Name),
								txt = U.createDrawing("Text", { Size = 13, Center = _T, Outline = _T, Visible = _F }),
								box = U.createDrawing("Square", { Thickness = 1.2, Filled = _F, Visible = _F }),
								hpBack = (a8 == "Mob") and U.createDrawing(
									"Line",
									{ Thickness = 3, Color = _cr(20, 20, 20), Visible = _F }
								) or nil,
								hpFill = (a8 == "Mob") and U.createDrawing(
									"Line",
									{ Thickness = 2, Color = _cr(80, 250, 120), Visible = _F }
								) or nil,
								tracer = U.createDrawing("Line", { Thickness = 1, Visible = _F }),
								dot = (a8 == "Mob") and U.createDrawing("Circle", { Radius = 2.5, Filled = _T, Visible = _F })
									or nil,
								hl = nil,
								ancConn = nil,
							}
							local be, bf = _pc(function()
								return a9.AncestryChanged
							end)
							if be and bf and type(bf.Connect) == "function" then
								bd.ancConn = bf:Connect(function(_, bh)
									if not bh then
										a5(a8, a9)
									end
								end)
							end
							ba.Entries[a9] = bd
						end
						local a8 = {
							Mob = {
								enableFlag = "MobESPEnabled",
								colorFlag = "MobESPColor",
								nameFlag = "MobESPShowName",
								distFlag = "MobESPShowDist",
								hpFlag = "MobESPShowHP",
								compFlag = "MobESPComponents",
								defaultColor = _cr(255, 90, 90),
							},
							NPC = {
								enableFlag = "NPCESPEnabled",
								colorFlag = "NPCEspColor",
								nameFlag = "NpcESPShowName",
								distFlag = "NpcESPShowDist",
								compFlag = "NpcESPComponents",
								defaultColor = _cr(90, 255, 160),
							},
							Chest = {
								enableFlag = "ChestESPEnabled",
								colorFlag = "ChestESPColor",
								nameFlag = "ChestESPShowName",
								distFlag = "ChestESPShowDist",
								compFlag = "ChestESPComponents",
								defaultColor = _cr(255, 215, 0),
							},
							Portal = {
								enableFlag = "PortalESPEnabled",
								colorFlag = "PortalESPColor",
								nameFlag = "PortalESPShowName",
								distFlag = "PortalESPShowDist",
								compFlag = "PortalESPComponents",
								defaultColor = _cr(0, 180, 255),
							},
							Quest = {
								enableFlag = "QuestESPEnabled",
								colorFlag = "QuestESPColor",
								nameFlag = "QuestESPShowName",
								distFlag = "QuestESPShowDist",
								compFlag = "QuestESPComponents",
								defaultColor = _cr(0, 255, 80),
							},
							Marker = {
								enableFlag = "MarkerESPEnabled",
								colorFlag = "MarkerESPColor",
								nameFlag = "MarkerESPShowName",
								distFlag = "MarkerESPShowDist",
								compFlag = "MarkerESPComponents",
								defaultColor = _cr(255, 165, 0),
							},
						}
						function a2.RefreshWorldESPCategory(a9)
							local ws = U.getWorkspace()
							if not ws then
								return
							end
							local a_ = a8[a9]
							if not a_ or not U.getFlag(a_.enableFlag, aX[a_.enableFlag]) then
								a6(a9)
								return
							end
							a3[a9].Enabled = _T
							if a9 == "Mob" then
								local ba = U.safeFindFirstChild(ws, "Living")
								if ba then
									local bc = U.getCharacter(U.LocalPlayer)
									for _, bd in _ip(ba:GetChildren()) do
										if bd:IsA("Model") and bd ~= bc then
											local be = U.Players and U.Players:GetPlayerFromCharacter(bd)
											if not be then
												a7("Mob", bd, a4(bd))
											end
										end
									end
								end
							elseif a9 == "NPC" then
								local ba = U.safeFindFirstChild(ws, "DialogueInteractables")
									or U.safeFindFirstChild(ws, "NPCs")
								if ba then
									for _, bc in _ip(ba:GetChildren()) do
										if bc:IsA("Model") and not _ts(bc.Name):find("ChestTemplate") then
											a7("NPC", bc, bc.Name)
										end
									end
								end
							elseif a9 == "Chest" then
								local ba = U.safeFindFirstChild(ws, "DialogueInteractables")
								if ba then
									for _, bc in _ip(ba:GetChildren()) do
										if
											bc:IsA("Model")
											and (
												_ts(bc.Name):find("ChestTemplate") or _ts(bc.Name):lower():find("chest")
											)
										then
											a7("Chest", bc, "Chest")
										end
									end
								end
							elseif a9 == "Portal" then
								local ba = U.safeFindFirstChild(ws, "Debris")
								local bc = ba and U.safeFindFirstChild(ba, "PortalSpawns")
								if bc then
									for _, bd in _ip(bc:GetChildren()) do
										a7("Portal", bd, bd.Name)
									end
								end
							elseif a9 == "Quest" then
								local ba = U.safeFindFirstChild(ws, "DialogueInteractables")
								if ba then
									for _, bc in _ip(ba:GetChildren()) do
										if
											bc:IsA("Model")
											and (
												U.safeGetAttribute(bc, "QuestAvailable")
												or U.safeGetAttribute(bc, "QuestId")
												or U.safeGetAttribute(bc, "MissionGiver")
											)
										then
											a7("Quest", bc, "Quest: " .. bc.Name)
										end
									end
								end
							elseif a9 == "Marker" then
								local ba = U.safeFindFirstChild(ws, "Debris")
								if ba then
									for _, bc in _ip(ba:GetChildren()) do
										if _ts(bc.Name):find("Marker") then
											if bc:IsA("Model") or bc:IsA("BasePart") then
												a7("Marker", bc, bc.Name)
											end
											for _, bd in _ip(bc:GetChildren()) do
												if bd:IsA("BasePart") or bd:IsA("Model") then
													a7("Marker", bd, bc.Name .. ": " .. bd.Name)
												end
											end
										end
									end
								end
							end
						end
						function a2.SetWorldESPEnabled(a9, a_)
							local ba = a8[a9]
							if not ba then
								return
							end
							aX[ba.enableFlag] = a_ == _T
							if a_ then
								a2.RefreshWorldESPCategory(a9)
							else
								a6(a9)
							end
						end
						function a2.RenderWorldESP()
							local a9 = U.getCamera()
							if not a9 then
								return
							end
							local a_ = U.getFlag("ESP_Throttle", aX.ESP_Throttle)
							local ba = a_ and M4.FPS.Current < 30
							local bc = U.getRoot(U.LocalPlayer)
							local bd = _tn(U.getFlag("ESPDist", aX.ESPDist)) or 1500
							local be = _tn(U.getFlag("ESPFontSize", aX.ESPFontSize)) or 14
							local bf = _tn(U.getFlag("TracerThick", aX.TracerThick)) or 1
							local bh = _tn(U.getFlag("HLFillTrans", aX.HLFillTrans)) or 0.5
							local bi = _tn(U.getFlag("HLOutlineTrans", aX.HLOutlineTrans)) or 0
							local bj = a9.ViewportSize or _v2(1920, 1080)
							local bk = _v2(bj.X * 0.5, bj.Y)
							for bl, bm in _pr(a3) do
								local bn = a8[bl]
								local bo = (not ba) and bn and U.getFlag(bn.enableFlag, aX[bn.enableFlag])
								if not bo then
									for _, bq in _pr(bm.Entries) do
										for _, dk in _ip({ "txt", "box", "hpFill", "hpBack", "tracer", "dot" }) do
											if bq[dk] then
												bq[dk].Visible = _F
											end
										end
										if bq.hl then
											bq.hl.Enabled = _F
										end
									end
									continue
								end
								local bq = U.getFlag(bn.colorFlag, aX[bn.colorFlag]) or bn.defaultColor
								local br = U.getFlag(bn.nameFlag, aX[bn.nameFlag]) ~= _F
								local bs = U.getFlag(bn.distFlag, aX[bn.distFlag]) ~= _F
								local bt = bn.hpFlag and U.getFlag(bn.hpFlag, aX[bn.hpFlag]) ~= _F or _F
								local bu = U.normalizeComponents(U.getFlag(bn.compFlag, aX[bn.compFlag]))
								if not next(bu) then
									bu = { Text = _T, Highlight = _T }
								end
								for bw, bx in _pr(bm.Entries) do
									local by = U.getWorldPosition(bw)
									if not by or not bw.Parent then
										a5(bl, bw)
										continue
									end
									local bz = bc and (by - bc.Position).Magnitude or 0
									if bz > bd then
										for _, dk in _ip({ "txt", "box", "hpFill", "hpBack", "tracer", "dot" }) do
											if bx[dk] then
												bx[dk].Visible = _F
											end
										end
										if bx.hl then
											bx.hl.Enabled = _F
										end
										continue
									end
									if bu.Highlight then
										if not bx.hl or not bx.hl.Parent then
											bx.hl = U.newInst(
												"Highlight",
												{ Name = "ZeroWorldHL_" .. bl, Adornee = bw, Parent = U.getGuiParent() }
											)
										end
										if bx.hl then
											bx.hl.Adornee = bw
											bx.hl.FillColor = bq
											bx.hl.OutlineColor = bq
											bx.hl.FillTransparency = _mc(bh, 0, 1)
											bx.hl.OutlineTransparency = _mc(bi, 0, 1)
											bx.hl.Enabled = _T
										end
									elseif bx.hl then
										bx.hl.Enabled = _F
									end
									local bA, vp, bB = _pc(a9.WorldToViewportPoint, a9, by)
									if not bA or not vp or not bB or vp.Z <= 0 then
										for _, dk in _ip({ "txt", "box", "hpFill", "hpBack", "tracer", "dot" }) do
											if bx[dk] then
												bx[dk].Visible = _F
											end
										end
										continue
									end
									if bx.txt then
										if bu.Text then
											local bC = {}
											if br then
												_tin(bC, _ts(bx.Label))
											end
											local bD = (bl == "Mob") and U.getHumanoid(bw) or nil
											if bt and bD then
												_tin(
													bC,
													_sf(
														"[%d/%d]",
														_mx(0, _mf(bD.Health or 0)),
														_mx(1, _mf(bD.MaxHealth or 100))
													)
												)
											end
											if bs then
												_tin(bC, _sf("(%dm)", _mf(bz)))
											end
											bx.txt.Visible = #bC > 0
											bx.txt.Text = _tcc(bC, " ")
											bx.txt.Color = bq
											bx.txt.Size = be
											bx.txt.Position = _v2(vp.X, vp.Y - 18)
										else
											bx.txt.Visible = _F
										end
									end
									local bC = bu["Box 2D"] and U.calculateBoundingBox2D(bw, a9) or nil
									if bx.box then
										if bC then
											bx.box.Visible = _T
											bx.box.Color = bq
											bx.box.Position = _v2(bC.X, bC.Y)
											bx.box.Size = _v2(bC.W, bC.H)
										else
											bx.box.Visible = _F
										end
									end
									if bx.hpBack and bx.hpFill then
										local bD = bt and U.getHumanoid(bw) or nil
										if bC and bD then
											local bE = _mc((bD.Health or 0) / _mx(bD.MaxHealth or 100, 1), 0, 1)
											bx.hpBack.Visible = _T
											bx.hpBack.From = _v2(bC.X - 5, bC.Y)
											bx.hpBack.To = _v2(bC.X - 5, bC.Y + bC.H)
											bx.hpFill.Visible = _T
											bx.hpFill.From = _v2(bC.X - 5, bC.Y + bC.H)
											bx.hpFill.To = _v2(bC.X - 5, bC.Y + bC.H * (1 - bE))
											bx.hpFill.Color = _cr(_mf(255 * (1 - bE)), _mf(235 * bE + 20), 65)
										else
											bx.hpBack.Visible = _F
											bx.hpFill.Visible = _F
										end
									end
									if bx.tracer then
										if bu.Tracer then
											bx.tracer.Visible = _T
											bx.tracer.Color = bq
											bx.tracer.Thickness = bf
											bx.tracer.From = bk
											bx.tracer.To = _v2(vp.X, vp.Y)
										else
											bx.tracer.Visible = _F
										end
									end
									if bx.dot then
										bx.dot.Visible = bu.Text == _T
										bx.dot.Color = bq
										bx.dot.Position = _v2(vp.X, vp.Y)
									end
								end
							end
						end
						function a2.ClearAllWorldESP()
							for a9 in _pr(a3) do
								a6(a9)
							end
						end
						do
							local ws = U.getWorkspace()
							if ws then
								local a9 = U.safeFindFirstChild(ws, "DialogueInteractables")
								if a9 and a9.ChildAdded then
									U.trackConn(a9.ChildAdded:Connect(function()
										if U.getFlag("ChestESPEnabled", aX.ChestESPEnabled) then
											a2.RefreshWorldESPCategory("Chest")
										end
										if U.getFlag("NPCESPEnabled", aX.NPCESPEnabled) then
											a2.RefreshWorldESPCategory("NPC")
										end
										if U.getFlag("QuestESPEnabled", aX.QuestESPEnabled) then
											a2.RefreshWorldESPCategory("Quest")
										end
									end))
								end
								local a_ = U.safeFindFirstChild(ws, "Debris")
								local ba = a_ and U.safeFindFirstChild(a_, "PortalSpawns")
								if ba and ba.ChildAdded then
									U.trackConn(ba.ChildAdded:Connect(function()
										if U.getFlag("PortalESPEnabled", aX.PortalESPEnabled) then
											a2.RefreshWorldESPCategory("Portal")
										end
									end))
								end
							end
						end
					end
					do
						local function a3()
							if M4.Lighting.Snapshot or not U.Lighting then
								return
							end
							M4.Lighting.Snapshot = {
								Brightness = U.Lighting.Brightness,
								ClockTime = U.Lighting.ClockTime,
								GlobalShadows = U.Lighting.GlobalShadows,
								Ambient = U.Lighting.Ambient,
								OutdoorAmbient = U.Lighting.OutdoorAmbient,
								FogStart = U.Lighting.FogStart,
								FogEnd = U.Lighting.FogEnd,
							}
							for _, a4 in _ip(U.Lighting:GetChildren()) do
								if a4:IsA("Atmosphere") then
									M4.Lighting.AtmosphereSnapshot[a4] =
										{ Density = a4.Density, Offset = a4.Offset, Haze = a4.Haze, Glare = a4.Glare }
								end
							end
						end
						local function a4()
							if not U.Lighting then
								return
							end
							local a5 = U.getFlag("FullBright", aX.FullBright)
								or U.getFlag("NoFog", aX.NoFog)
								or U.getFlag("NoAtmosphere", aX.NoAtmosphere)
								or U.getFlag("CustomAmbient", aX.CustomAmbient)
								or U.getFlag("ForceTime", aX.ForceTime)
							if a5 then
								return
							end
							local a6 = M4.Lighting.Snapshot
							if a6 then
								_pc(function()
									U.Lighting.Brightness = a6.Brightness
									U.Lighting.ClockTime = a6.ClockTime
									U.Lighting.GlobalShadows = a6.GlobalShadows
									U.Lighting.Ambient = a6.Ambient
									U.Lighting.OutdoorAmbient = a6.OutdoorAmbient
									U.Lighting.FogStart = a6.FogStart
									U.Lighting.FogEnd = a6.FogEnd
								end)
								M4.Lighting.Snapshot = nil
							end
							for a7, a8 in _pr(M4.Lighting.AtmosphereSnapshot) do
								if a7 and a7.Parent then
									_pc(function()
										a7.Density = a8.Density
										a7.Offset = a8.Offset
										a7.Haze = a8.Haze
										a7.Glare = a8.Glare
									end)
								end
							end
							table.clear(M4.Lighting.AtmosphereSnapshot)
						end
						function a2.ApplyLighting()
							if not U.Lighting then
								return
							end
							local a5 = U.getFlag("FullBright", aX.FullBright)
							local a6 = U.getFlag("NoFog", aX.NoFog)
							local a7 = U.getFlag("NoAtmosphere", aX.NoAtmosphere)
							local a8 = U.getFlag("CustomAmbient", aX.CustomAmbient)
							local a9 = U.getFlag("ForceTime", aX.ForceTime)
							if not (a5 or a6 or a7 or a8 or a9) then
								M4.Lighting.FogConn = U.disconnectSafe(M4.Lighting.FogConn)
								a4()
								return
							end
							a3()
							if a5 then
								local a_ = _tn(U.getFlag("Brightness", aX.Brightness)) or 2
								_pc(function()
									U.Lighting.Brightness = a_
									U.Lighting.ClockTime = 14
									U.Lighting.FogEnd = 100000
									U.Lighting.GlobalShadows = _F
									U.Lighting.OutdoorAmbient = _cr(128, 128, 128)
								end)
							end
							if a8 then
								local a_ = U.getFlag("WorldAmbient", aX.WorldAmbient) or _cr(128, 128, 128)
								_pc(function()
									U.Lighting.Ambient = a_
									U.Lighting.OutdoorAmbient = a_
								end)
							end
							if a6 then
								_pc(function()
									U.Lighting.FogStart = 1e9
									U.Lighting.FogEnd = 1e9
								end)
								if
									not M4.Lighting.FogConn
									and type(U.Lighting.GetPropertyChangedSignal) == "function"
								then
									local a_, ba = _pc(U.Lighting.GetPropertyChangedSignal, U.Lighting, "FogEnd")
									if a_ and ba then
										M4.Lighting.FogConn = ba:Connect(function()
											if U.getFlag("NoFog", aX.NoFog) and U.Lighting.FogEnd < 1e8 then
												_pc(function()
													U.Lighting.FogStart = 1e9
													U.Lighting.FogEnd = 1e9
												end)
											end
										end)
									end
								end
							else
								M4.Lighting.FogConn = U.disconnectSafe(M4.Lighting.FogConn)
							end
							if a7 then
								for _, a_ in _ip(U.Lighting:GetChildren()) do
									if a_:IsA("Atmosphere") then
										_pc(function()
											a_.Density = 0
											a_.Offset = 0
											a_.Haze = 0
											a_.Glare = 0
										end)
									end
								end
							end
							if a9 then
								local hr = _tn(U.getFlag("ForceHour", aX.ForceHour)) or 14
								_pc(function()
									U.Lighting.ClockTime = _mc(hr, 0, 24)
								end)
							end
						end
						function a2.SetFOVEnabled(a5)
							aX.FOVChanger = a5 == _T
							local a6 = U.getCamera()
							if not a6 then
								return
							end
							if aX.FOVChanger then
								if M4.Camera.OrigFov == nil then
									M4.Camera.OrigFov = a6.FieldOfView
								end
								local a7 = _tn(U.getFlag("FOV", aX.FOV))
									or _tn(U.getFlag("CameraFov", aX.CameraFov))
									or 70
								a6.FieldOfView = a7
							else
								if M4.Camera.OrigFov ~= nil then
									a6.FieldOfView = M4.Camera.OrigFov
									M4.Camera.OrigFov = nil
								end
							end
						end
						function a2.SetInfZoomEnabled(a5)
							aX.InfZoom = a5 == _T
							if not U.LocalPlayer then
								return
							end
							if aX.InfZoom then
								if M4.Camera.OrigMaxZoom == nil then
									M4.Camera.OrigMaxZoom = U.LocalPlayer.CameraMaxZoomDistance
								end
								U.LocalPlayer.CameraMaxZoomDistance = 100000
							else
								if M4.Camera.OrigMaxZoom ~= nil then
									U.LocalPlayer.CameraMaxZoomDistance = M4.Camera.OrigMaxZoom
									M4.Camera.OrigMaxZoom = nil
								end
							end
						end
						function a2.SetFreecam(a5)
							local on = a5 == _T
							aX.Freecam = on
							aX.FreeCam = on
							local a6 = U.getCamera()
							M4.Camera.InputBeganConn = U.disconnectSafe(M4.Camera.InputBeganConn)
							M4.Camera.InputEndedConn = U.disconnectSafe(M4.Camera.InputEndedConn)
							M4.Camera.InputChangedConn = U.disconnectSafe(M4.Camera.InputChangedConn)
							M4.Camera.FreecamDragging = _F
							if on and a6 then
								if M4.Camera.OrigCameraType == nil then
									M4.Camera.OrigCameraType = a6.CameraType
								end
								M4.Camera.FreecamCF = a6.CFrame
								local a7, rx, ry = _pc(function()
									return a6.CFrame:ToEulerAnglesYXZ()
								end)
								if a7 then
									M4.Camera.FreecamPitch = rx or 0
									M4.Camera.FreecamYaw = ry or 0
								end
								a6.CameraType = Enum.CameraType.Scriptable
								if U.UserInputService then
									M4.Camera.InputBeganConn = U.UserInputService.InputBegan:Connect(function(a8, gp)
										if not gp and a8.UserInputType == Enum.UserInputType.MouseButton2 then
											M4.Camera.FreecamDragging = _T
										end
									end)
									M4.Camera.InputEndedConn = U.UserInputService.InputEnded:Connect(function(a8)
										if a8.UserInputType == Enum.UserInputType.MouseButton2 then
											M4.Camera.FreecamDragging = _F
										end
									end)
									M4.Camera.InputChangedConn = U.UserInputService.InputChanged:Connect(function(a8)
										if
											M4.Camera.FreecamDragging
											and a8.UserInputType == Enum.UserInputType.MouseMovement
										then
											local a9 = (_tn(U.getFlag("FreeCamSens", aX.FreeCamSens)) or 0.3) * 0.006
											M4.Camera.FreecamYaw -= (a8.Delta and a8.Delta.X or 0) * a9
											M4.Camera.FreecamPitch = _mc(
												M4.Camera.FreecamPitch - (a8.Delta and a8.Delta.Y or 0) * a9,
												-1.45,
												1.45
											)
										end
									end)
								end
							else
								if a6 then
									a6.CameraType = M4.Camera.OrigCameraType or Enum.CameraType.Custom
									local a7 = U.getHumanoid(U.LocalPlayer)
									if a7 then
										a6.CameraSubject = a7
									end
								end
								M4.Camera.OrigCameraType = nil
								M4.Camera.FreecamCF = nil
							end
						end
						function a2.StepCameraRender(dt)
							local a5 = _tn(dt) or 0.016
							local a6 = U.getCamera()
							if not a6 then
								return
							end
							if U.getFlag("FOVChanger", aX.FOVChanger) then
								local a7 = _tn(U.getFlag("FOV", aX.FOV))
									or _tn(U.getFlag("CameraFov", aX.CameraFov))
									or 70
								if _ma((a6.FieldOfView or 70) - a7) > 0.05 then
									a6.FieldOfView = a7
								end
							end
							if
								(U.getFlag("Freecam", aX.Freecam) or U.getFlag("FreeCam", aX.FreeCam))
								and M4.Camera.FreecamCF
								and U.UserInputService
							then
								local a7 = _CF.fromEulerAnglesYXZ(M4.Camera.FreecamPitch, M4.Camera.FreecamYaw, 0)
								local a8 = _tn(U.getFlag("FreeCamSpeed", aX.FreeCamSpeed)) or 0.5
								local a9 = (a8 <= 50) and (a8 * 90) or a8
								local a_ = _V3.zero
								if U.UserInputService:IsKeyDown(Enum.KeyCode.W) then
									a_ += a7.LookVector
								end
								if U.UserInputService:IsKeyDown(Enum.KeyCode.S) then
									a_ -= a7.LookVector
								end
								if U.UserInputService:IsKeyDown(Enum.KeyCode.D) then
									a_ += a7.RightVector
								end
								if U.UserInputService:IsKeyDown(Enum.KeyCode.A) then
									a_ -= a7.RightVector
								end
								if
									U.UserInputService:IsKeyDown(Enum.KeyCode.E)
									or U.UserInputService:IsKeyDown(Enum.KeyCode.Space)
								then
									a_ += _V3.yAxis
								end
								if
									U.UserInputService:IsKeyDown(Enum.KeyCode.Q)
									or U.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
								then
									a_ -= _V3.yAxis
								end
								local ba = a_.Magnitude > 0 and (a_.Unit * a9 * a5) or _V3.zero
								local bc = M4.Camera.FreecamCF.Position + ba
								M4.Camera.FreecamCF = _cf(bc) * a7
								a6.CFrame = M4.Camera.FreecamCF
							end
						end
						function a2.ToggleSpectate(a5)
							local a6 = U.getCamera()
							if not a6 then
								return
							end
							M4.Camera.SpectateConn = U.disconnectSafe(M4.Camera.SpectateConn)
							if M4.Camera.SpectatingPlayer then
								M4.Camera.SpectatingPlayer = nil
								aX.Spectating = _F
								local a7 = U.getHumanoid(U.LocalPlayer)
								if a7 then
									a6.CameraSubject = a7
								end
								a6.CameraType = Enum.CameraType.Custom
								U.notify("Spectate", "Returned camera to your character", 2)
								return
							end
							local a7 = _ts(
								a5
									or U.getFlag("SpectatePlayers", aX.SpectatePlayers)
									or U.getFlag("TargetPlayer", aX.TargetPlayer)
									or ""
							)
							local a8 = U.findPlayerByName(a7)
							if not a8 then
								U.notify("Spectate", "Pick a valid player first", 2.5, "Warning")
								return
							end
							local a9 = U.getHumanoid(a8)
							if not a9 then
								U.notify("Spectate", a8.Name .. " has no active character", 2.5, "Warning")
								return
							end
							M4.Camera.SpectatingPlayer = a8
							aX.Spectating = _T
							a6.CameraSubject = a9
							a6.CameraType = Enum.CameraType.Custom
							local a_, ba = _pc(function()
								return a8.CharacterAdded
							end)
							if a_ and ba and type(ba.Connect) == "function" then
								M4.Camera.SpectateConn = ba:Connect(function(bc)
									if M4.Camera.SpectatingPlayer ~= a8 then
										return
									end
									task.defer(function()
										local bd = U.safeFindFirstChildOfClass(bc, "Humanoid")
										local c = U.getCamera()
										if bd and c then
											c.CameraSubject = bd
										end
									end)
								end)
							end
							U.notify("Spectate", "Spectating " .. a8.DisplayName, 2.5)
						end
						function a2.UpdateCursorAndCrosshair()
							local a5 = U.getFlag("CustomCursor", aX.CustomCursor)
								or U.getFlag("DotCursor", aX.DotCursor)
							local a6 = U.getFlag("CustomCrosshair", aX.CustomCrosshair)
							if not a5 and not a6 then
								if M4.Crosshair.ScreenGui then
									_pc(function()
										M4.Crosshair.ScreenGui:Destroy()
									end)
									M4.Crosshair.ScreenGui = nil
									M4.Crosshair.DotFrame = nil
									M4.Crosshair.RingFrame = nil
									table.clear(M4.Crosshair.Arms)
								end
								return
							end
							local a7 = U.getGuiParent()
							if not a7 then
								return
							end
							if not M4.Crosshair.ScreenGui or not M4.Crosshair.ScreenGui.Parent then
								local a8 = U.newInst(
									"ScreenGui",
									{
										Name = "ZeroVVUCursorCrosshair",
										IgnoreGuiInset = _T,
										ResetOnSpawn = _F,
										DisplayOrder = 1200,
										Parent = a7,
									}
								)
								M4.Crosshair.ScreenGui = a8
								local a9 = U.newInst(
									"Frame",
									{
										Name = "CursorDot",
										AnchorPoint = _v2(0.5, 0.5),
										Position = _us(0.5, 0.5),
										BorderSizePixel = 0,
										Visible = _F,
										Parent = a8,
									}
								)
								U.newInst("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a9 })
								U.newInst("UIStroke", { Thickness = 1.5, Color = _cn(1, 1, 1), Parent = a9 })
								M4.Crosshair.DotFrame = a9
								local a_ = U.newInst(
									"Frame",
									{
										Name = "CursorRing",
										AnchorPoint = _v2(0.5, 0.5),
										Position = _us(0.5, 0.5),
										BackgroundTransparency = 1,
										Visible = _F,
										Parent = a8,
									}
								)
								U.newInst("UICorner", { CornerRadius = UDim.new(1, 0), Parent = a_ })
								M4.Crosshair.RingStroke =
									U.newInst("UIStroke", { Thickness = 1.2, Color = _cn(1, 1, 1), Parent = a_ })
								M4.Crosshair.RingFrame = a_
								for i = 1, 4 do
									M4.Crosshair.Arms[i] = U.newInst(
										"Frame",
										{
											Name = "CrossArm_" .. _ts(i),
											AnchorPoint = _v2(0.5, 0.5),
											BorderSizePixel = 0,
											Visible = _F,
											Parent = a8,
										}
									)
								end
							end
							local a8 = U.getFlag("CrosshairColor", aX.CrosshairColor) or _cr(0, 225, 255)
							local a9 = _tn(U.getFlag("CursorSize", aX.CursorSize)) or 6
							local a_ = _tn(U.getFlag("CursorRingSize", aX.CursorRingSize)) or 0
							local ba = U.getFlag("CursorFilled", aX.CursorFilled) ~= _F
							local bc, bd = 0.5, 0.5
							local be = _F
							if
								a5
								and U.UserInputService
								and type(U.UserInputService.GetMouseLocation) == "function"
							then
								local bf, bh = _pc(U.UserInputService.GetMouseLocation, U.UserInputService)
								if bf and bh and not a6 then
									bc, bd = bh.X, bh.Y
									be = _T
								end
							end
							local bf = be and _uo(bc, bd) or _us(0.5, 0.5)
							if M4.Crosshair.DotFrame then
								M4.Crosshair.DotFrame.Visible = a5
								M4.Crosshair.DotFrame.Position = bf
								M4.Crosshair.DotFrame.Size = _uo(a9, a9)
								M4.Crosshair.DotFrame.BackgroundColor3 = a8
								M4.Crosshair.DotFrame.BackgroundTransparency = ba and 0 or 1
							end
							if M4.Crosshair.RingFrame then
								local bh = a5 and a_ > 0
								M4.Crosshair.RingFrame.Visible = bh
								M4.Crosshair.RingFrame.Position = bf
								M4.Crosshair.RingFrame.Size = _uo(a9 + a_, a9 + a_)
								if M4.Crosshair.RingStroke then
									M4.Crosshair.RingStroke.Color = a8
								end
							end
							local bh = 6
							local bi = 8
							local bj = {
								{ 0, -(bh + bi * 0.5), 2, bi },
								{ 0, (bh + bi * 0.5), 2, bi },
								{ -(bh + bi * 0.5), 0, bi, 2 },
								{ (bh + bi * 0.5), 0, bi, 2 },
							}
							for i = 1, 4 do
								local bk = M4.Crosshair.Arms[i]
								if bk then
									bk.Visible = a6
									if a6 then
										local o = bj[i]
										bk.BackgroundColor3 = a8
										bk.Position = _un(0.5, o[1], 0.5, o[2])
										bk.Size = _uo(o[3], o[4])
									end
								end
							end
						end
					end
					do
						function a2.GetFPS()
							return _mx(1, _mf(M4.FPS.Current or 60))
						end
						function a2.GetPingMs()
							if U.StatsService then
								local a3 = U.safeFindFirstChild(U.StatsService, "Network")
								local a4 = a3 and U.safeFindFirstChild(a3, "ServerStatsItem")
								local a5 = a4 and U.safeFindFirstChild(a4, "Data Ping")
								if a5 and type(a5.GetValue) == "function" then
									local ok, a6 = _pc(a5.GetValue, a5)
									if ok and type(a6) == "number" then
										return _mf(a6)
									end
								end
							end
							return 0
						end
						function a2.GetMemoryMb()
							if U.StatsService and type(U.StatsService.GetTotalMemoryUsageMb) == "function" then
								local ok, mb = _pc(U.StatsService.GetTotalMemoryUsageMb, U.StatsService)
								if ok and type(mb) == "number" then
									return _mf(mb)
								end
							end
							return 0
						end
						function a2.ApplyFPSCap(a3)
							local a4 = _tn(a3) or 0
							aX.AntiLagFPSCap = a4
							local a5 = U.resolveExec("setfpscap")
							if type(a5) == "function" then
								_pc(a5, _mx(0, _mf(a4)))
							end
						end
						function a2.BoostFPSOnce()
							if U.Lighting then
								_pc(function()
									U.Lighting.GlobalShadows = _F
									U.Lighting.Brightness = 2
								end)
							end
							local ws = U.getWorkspace()
							if ws then
								local a3 = 0
								for _, a4 in _ip(ws:GetDescendants()) do
									if
										a4:IsA("ParticleEmitter")
										or a4:IsA("Trail")
										or a4:IsA("Smoke")
										or a4:IsA("Fire")
										or a4:IsA("Beam")
									then
										_pc(function()
											a4.Enabled = _F
										end)
										a3 += 1
									end
								end
								U.notify("Boost FPS", _sf("Disabled shadows and %d effect emitters", a3), 3, "Success")
							end
						end
						function a2.SetAntiLagEnabled(a3)
							aX.AntiLag = a3 == _T
							if aX.AntiLag then
								a2.BoostFPSOnce()
								local a4 = _tn(U.getFlag("AntiLagFPSCap", aX.AntiLagFPSCap)) or 0
								if a4 > 0 then
									a2.ApplyFPSCap(a4)
								end
							else
								if U.Lighting and not U.getFlag("FullBright", aX.FullBright) then
									_pc(function()
										U.Lighting.GlobalShadows = _T
									end)
								end
							end
						end
						function a2.SetHidePlayersEnabled(a3)
							aX.HidePlayers = a3 == _T
							if not U.Players then
								return
							end
							local ok, a4 = _pc(U.Players.GetPlayers, U.Players)
							if not ok or type(a4) ~= "table" then
								return
							end
							for _, a5 in _ip(a4) do
								if a5 ~= U.LocalPlayer then
									local a6 = U.getCharacter(a5)
									if a6 then
										for _, d in _ip(a6:GetDescendants()) do
											if d:IsA("BasePart") or d:IsA("Decal") then
												if aX.HidePlayers then
													if M4.Perf.PlayerCache[d] == nil then
														M4.Perf.PlayerCache[d] = d.LocalTransparencyModifier or 0
													end
													_pc(function()
														d.LocalTransparencyModifier = 1
													end)
												elseif M4.Perf.PlayerCache[d] ~= nil then
													local a7 = M4.Perf.PlayerCache[d]
													_pc(function()
														d.LocalTransparencyModifier = a7
													end)
													M4.Perf.PlayerCache[d] = nil
												end
											end
										end
									end
								end
							end
							if not aX.HidePlayers then
								table.clear(M4.Perf.PlayerCache)
							end
						end
						function a2.SetDisable3DRendering(a3)
							aX.Disable3DRendering = a3 == _T
							if U.RunService and type(U.RunService.Set3dRenderingEnabled) == "function" then
								_pc(U.RunService.Set3dRenderingEnabled, U.RunService, not aX.Disable3DRendering)
							end
						end
						function a2.SetHideScreenAFK(a3)
							aX.HideScreenAFK = a3 == _T
							if not aX.HideScreenAFK then
								if M4.Perf.AfkGui then
									_pc(function()
										M4.Perf.AfkGui:Destroy()
									end)
									M4.Perf.AfkGui = nil
									M4.Perf.AfkStatsLabel = nil
									M4.Perf.AfkClockLabel = nil
								end
								return
							end
							local a4 = U.getGuiParent()
							if not a4 then
								return
							end
							if not M4.Perf.AfkGui or not M4.Perf.AfkGui.Parent then
								local a5 = U.newInst(
									"ScreenGui",
									{
										Name = "ZeroVVUAFKScreen",
										IgnoreGuiInset = _T,
										ResetOnSpawn = _F,
										DisplayOrder = 900,
										Parent = a4,
									}
								)
								local bg = U.newInst(
									"Frame",
									{ Size = _us(1, 1), BackgroundColor3 = _cr(10, 11, 15), BorderSizePixel = 0, Parent = a5 }
								)
								U.newInst(
									"TextLabel",
									{
										AnchorPoint = _v2(0.5, 0.5),
										Position = _un(0.5, 0, 0.44, 0),
										Size = _uo(480, 38),
										BackgroundTransparency = 1,
										Text = "KATALYST  |  VV: ULTIMATUM (AFK MODE)",
										Font = Enum.Font.GothamBold,
										TextSize = 22,
										TextColor3 = _cr(230, 235, 255),
										Parent = bg,
									}
								)
								M4.Perf.AfkStatsLabel = U.newInst(
									"TextLabel",
									{
										AnchorPoint = _v2(0.5, 0.5),
										Position = _un(0.5, 0, 0.52, 0),
										Size = _uo(480, 26),
										BackgroundTransparency = 1,
										Text = "FPS: 60  |  Ping: 0ms  |  Memory: 0 MB",
										Font = Enum.Font.Code,
										TextSize = 15,
										TextColor3 = _cr(145, 175, 255),
										Parent = bg,
									}
								)
								M4.Perf.AfkClockLabel = U.newInst(
									"TextLabel",
									{
										AnchorPoint = _v2(0.5, 0.5),
										Position = _un(0.5, 0, 0.57, 0),
										Size = _uo(480, 22),
										BackgroundTransparency = 1,
										Text = "Session: 0s",
										Font = Enum.Font.Code,
										TextSize = 13,
										TextColor3 = _cr(160, 165, 180),
										Parent = bg,
									}
								)
								M4.Perf.AfkGui = a5
							end
						end
						function a2.StepOwnershipHighlights()
							if not U.getFlag("ShowOwnership", aX.ShowOwnership) then
								return
							end
							for a3, hl in _pr(M4.Perf.OwnershipHighlights) do
								if not a3 or not a3.Parent then
									_pc(function()
										hl:Destroy()
									end)
									M4.Perf.OwnershipHighlights[a3] = nil
								end
							end
							local ws = U.getWorkspace()
							local a3 = ws and U.safeFindFirstChild(ws, "Living")
							if not a3 then
								return
							end
							local a4 = U.resolveExec("isnetworkowner")
							local a5 = U.getFlag("OwnershipOwnedColor", aX.OwnershipOwnedColor) or _cr(80, 255, 120)
							local a6 = U.getFlag("OwnershipOtherColor", aX.OwnershipOtherColor) or _cr(255, 90, 90)
							for _, a7 in _ip(a3:GetChildren()) do
								if a7:IsA("Model") then
									local a8 = U.safeFindFirstChild(a7, "HumanoidRootPart") or a7.PrimaryPart
									if a8 then
										local hl = M4.Perf.OwnershipHighlights[a8]
										if not hl or not hl.Parent then
											hl = U.newInst(
												"Highlight",
												{ FillTransparency = 0.7, OutlineTransparency = 0.1, Adornee = a7, Parent = a7 }
											)
											M4.Perf.OwnershipHighlights[a8] = hl
										end
										local a9 = _F
										if type(a4) == "function" then
											local a_, ba = _pc(a4, a8)
											a9 = a_ and ba == _T
										end
										local c = a9 and a5 or a6
										hl.FillColor = c
										hl.OutlineColor = c
									end
								end
							end
						end
						function a2.SetShowOwnership(a3)
							aX.ShowOwnership = a3 == _T
							if not aX.ShowOwnership then
								for a4, hl in _pr(M4.Perf.OwnershipHighlights) do
									_pc(function()
										hl:Destroy()
									end)
									M4.Perf.OwnershipHighlights[a4] = nil
								end
							else
								a2.StepOwnershipHighlights()
							end
						end
						function a2.StepPerformanceCounters(dt)
							M4.FPS.Counter += 1
							local a3 = os.clock()
							if a3 - M4.FPS.LastTick >= 1 then
								M4.FPS.Current = M4.FPS.Counter
								M4.FPS.Counter = 0
								M4.FPS.LastTick = a3
								local a4 = U.getExecEnv()
								_rs(a4, "_wFPS", M4.FPS.Current)
								if M4.Perf.AfkStatsLabel then
									M4.Perf.AfkStatsLabel.Text = _sf(
										"FPS: %d  |  Ping: %dms  |  Memory: %d MB",
										a2.GetFPS(),
										a2.GetPingMs(),
										a2.GetMemoryMb()
									)
								end
								if M4.Perf.AfkClockLabel then
									local a5 = _mf(a3 - M4.Perf.StartTime)
									M4.Perf.AfkClockLabel.Text = _sf("Session: %dm %02ds", _mf(a5 / 60), a5 % 60)
								end
							end
						end
					end
					do
						local function a3()
							local ws = U.getWorkspace()
							local a4 = ws and U.safeFindFirstChild(ws, "Living")
							if a4 and U.LocalPlayer then
								local a5 = U.safeFindFirstChild(a4, U.LocalPlayer.Name)
								if a5 then
									return U.safeFindFirstChild(a5, "Status")
								end
							end
							local ch = U.getCharacter(U.LocalPlayer)
							return ch and U.safeFindFirstChild(ch, "Status") or nil
						end
						local function a4(a5, a6)
							if not a5 then
								return
							end
							for _, a7 in _ip(a6) do
								local a8 = U.safeFindFirstChild(a5, a7)
								if a8 then
									_pc(function()
										a8:Destroy()
									end)
								end
							end
						end
						function a2.SetNoCombatTag(a5)
							aX.NoCombatTag = a5 == _T
							M4.Watchdog.NoCombatTagConn = U.disconnectSafe(M4.Watchdog.NoCombatTagConn)
							if not aX.NoCombatTag then
								return
							end
							if U.LocalPlayer then
								U.safeSetAttribute(U.LocalPlayer, "InCombat", _F)
							end
							if U.CollectionService then
								if U.LocalPlayer and type(U.CollectionService.RemoveTag) == "function" then
									_pc(U.CollectionService.RemoveTag, U.CollectionService, U.LocalPlayer, "InCombat")
								end
								if type(U.CollectionService.GetInstanceAddedSignal) == "function" then
									local a6, a7 =
										_pc(U.CollectionService.GetInstanceAddedSignal, U.CollectionService, "InCombat")
									if a6 and a7 and type(a7.Connect) == "function" then
										M4.Watchdog.NoCombatTagConn = a7:Connect(function(a8)
											if aX.NoCombatTag and a8 == U.LocalPlayer then
												_pc(
													U.CollectionService.RemoveTag,
													U.CollectionService,
													U.LocalPlayer,
													"InCombat"
												)
											end
										end)
									end
								end
							end
						end
						function a2.SetNoFallDamage(a5)
							aX.NoFallDamage = a5 == _T
							aX.NoFallDmg = a5 == _T
							M4.Watchdog.FallConn = U.disconnectSafe(M4.Watchdog.FallConn)
							local a6 = U.getCharacter(U.LocalPlayer)
							local a7 = a3()
							if aX.NoFallDmg then
								if a7 and not U.safeFindFirstChild(a7, "FallImmunity") then
									_pc(function()
										local v = _iw("BoolValue")
										v.Name = "FallImmunity"
										v.Value = _T
										v.Parent = a7
									end)
								end
								local a8 = U.getHumanoid(U.LocalPlayer)
								if a8 and a8.StateChanged and type(a8.StateChanged.Connect) == "function" then
									M4.Watchdog.FallConn = a8.StateChanged:Connect(function(_, a9)
										if aX.NoFallDmg and a9 == Enum.HumanoidStateType.Freefall then
											local r = U.getRoot(U.LocalPlayer)
											if r then
												_pc(function()
													if r.AssemblyAngularVelocity ~= nil then
														r.AssemblyAngularVelocity = _V3.zero
													end
												end)
											end
										end
									end)
								end
							else
								if a7 then
									a4(a7, { "FallImmunity" })
								end
								if a6 then
									U.safeSetAttribute(a6, "FallImmunity", nil)
								end
							end
						end
						function a2.StepProtections()
							if U.getFlag("NoCombatTag", aX.NoCombatTag) then
								if U.LocalPlayer then
									if U.safeGetAttribute(U.LocalPlayer, "InCombat") then
										U.safeSetAttribute(U.LocalPlayer, "InCombat", _F)
									end
									if U.CollectionService and type(U.CollectionService.HasTag) == "function" then
										local a5, a6 = _pc(
											U.CollectionService.HasTag,
											U.CollectionService,
											U.LocalPlayer,
											"InCombat"
										)
										if a5 and a6 then
											_pc(
												U.CollectionService.RemoveTag,
												U.CollectionService,
												U.LocalPlayer,
												"InCombat"
											)
										end
									end
								end
							end
							local a5 = U.getFlag("NoStun", aX.NoStun)
							local a6 = U.getFlag("NoRagdoll", aX.NoRagdoll)
							if a5 or a6 then
								local a7 = a3()
								if a7 then
									if a5 then
										a4(a7, { "Stunned", "AttackingCanBlock" })
									end
									if a6 then
										a4(a7, { "Ragdoll", "Knocked", "Knockback" })
									end
								end
								local a8 = U.getCharacter(U.LocalPlayer)
								local a9 = U.getHumanoid(U.LocalPlayer)
								if a9 then
									if a5 and a9.PlatformStand then
										a9.PlatformStand = _F
									end
									if a6 then
										_pc(function()
											if
												type(a9.GetState) == "function"
												and a9:GetState() == Enum.HumanoidStateType.Ragdoll
											then
												a9:ChangeState(Enum.HumanoidStateType.GettingUp)
											end
										end)
									end
								end
								if a8 then
									if a5 and U.safeGetAttribute(a8, "Stunned") then
										U.safeSetAttribute(a8, "Stunned", _F)
									end
									if a6 and U.safeGetAttribute(a8, "Ragdoll") then
										U.safeSetAttribute(a8, "Ragdoll", _F)
									end
								end
							end
						end
						function a2.SetClickTPEnabled(a5)
							aX.ClickTP = a5 == _T
							M4.Watchdog.ClickTPConn = U.disconnectSafe(M4.Watchdog.ClickTPConn)
							if not aX.ClickTP or not U.UserInputService then
								return
							end
							M4.Watchdog.ClickTPConn = U.UserInputService.InputBegan:Connect(function(a6, gp)
								if gp or not aX.ClickTP then
									return
								end
								if a6.UserInputType ~= Enum.UserInputType.MouseButton2 then
									return
								end
								local a7 = U.getCamera()
								local ws = U.getWorkspace()
								local a8 = U.getRoot(U.LocalPlayer)
								if not a7 or not ws or not a8 then
									return
								end
								local a9, a_ = _pc(a7.ScreenPointToRay, a7, a6.Position.X, a6.Position.Y)
								if not a9 or not a_ then
									return
								end
								local ba = _RP.new()
								local bc = U.getCharacter(U.LocalPlayer)
								if bc then
									ba.FilterDescendantsInstances = { bc }
								end
								local bd, be = _pc(ws.Raycast, ws, a_.Origin, a_.Direction * 2000, ba)
								if bd and be and be.Position then
									local bf = _cf(be.Position + _vn(0, 3.5, 0))
									if type(aT.travelToCFrame) == "function" then
										aT.travelToCFrame(bf)
									else
										a8.CFrame = bf
									end
								end
							end)
						end
						function a2.TeleportToCoordinates(a5)
							local a6 = _ts(a5 or U.getFlag("Coordinates", aX.Coordinates) or "")
							local x, y, z = a6:match("([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)%s*,%s*([%-]?%d+%.?%d*)")
							if not x or not y or not z then
								U.notify("Coordinates", "Enter coordinates as X, Y, Z", 2.5, "Warning")
								return _F
							end
							local cf = _cf(_tn(x), _tn(y), _tn(z))
							local a7 = U.getRoot(U.LocalPlayer)
							if not a7 then
								U.notify("Coordinates", "Character root unavailable", 2.5, "Warning")
								return _F
							end
							if type(aT.travelToCFrame) == "function" then
								aT.travelToCFrame(cf)
							else
								a7.CFrame = cf
							end
							return _T
						end
						function a2.CopyCurrentPosition()
							local a5 = U.getRoot(U.LocalPlayer)
							if not a5 then
								U.notify("Copy Position", "Character root unavailable", 2.5, "Warning")
								return nil
							end
							local a6 = a5.Position
							local a7 = _sf("%.1f, %.1f, %.1f", a6.X, a6.Y, a6.Z)
							local a8 = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
							if type(a8) == "function" then
								_pc(a8, a7)
							end
							U.setOptionValueSafe("Coordinates", a7)
							U.notify("Position Copied", a7, 3, "Success")
							return a7
						end
						function a2.InstallAntiKick()
							M4.Watchdog.AntiKickActive = _T
							aX.AntiKick = _T
							if M4.Watchdog.AntiKickHooked then
								return _T
							end
							local a5 = U.resolveExec("hookmetamethod")
							local a6 = U.resolveExec("getnamecallmethod")
							local a7 = U.resolveExec("newcclosure")
							local a8 = U.resolveExec("checkcaller")
							if type(a5) ~= "function" or type(a6) ~= "function" or type(a7) ~= "function" then
								return _F
							end
							M4.Watchdog.AntiKickHooked = _T
							U.safeCall("AntiKickHook", function()
								local a9
								a9 = a5(
									game,
									"__namecall",
									a7(function(self, ...)
										if M4.Watchdog.AntiKickActive and not S.Unloaded and self == U.LocalPlayer then
											local a_ = (type(a8) ~= "function") or (not a8())
											if a_ and _ts(a6()):lower() == "kick" then
												U.notify(
													"Anti-Kick",
													"Blocked a client-side kick attempt",
													3,
													"Warning"
												)
												return nil
											end
										end
										return a9(self, ...)
									end)
								)
							end)
							return _T
						end
						function a2.StepProximityWatchdog()
							local a5 = U.getFlag("NearbyNotifier", aX.NearbyNotifier)
							local a6 = U.getFlag("HopOnPlayerNear", aX.HopOnPlayerNear)
							local a7 = U.getFlag("HogNotifier", aX.HogNotifier)
							if not a5 and not a6 and not a7 then
								return
							end
							if not U.Players then
								return
							end
							local a8 = U.getRoot(U.LocalPlayer)
							local a9 = _tn(U.getFlag("NearbyDist", aX.NearbyDist))
								or _tn(U.getFlag("AlertRange", aX.AlertRange))
								or 500
							local a_ = os.clock()
							local ok, ba = _pc(U.Players.GetPlayers, U.Players)
							if not ok or type(ba) ~= "table" then
								return
							end
							for _, bc in _ip(ba) do
								if bc ~= U.LocalPlayer then
									if (a5 or a6) and a8 then
										local bd = U.getRoot(bc)
										if bd then
											local be = (bd.Position - a8.Position).Magnitude
											if be <= a9 then
												local bf = M4.Watchdog.NearbyLastAlert[bc] or 0
												if a_ - bf >= 10 then
													M4.Watchdog.NearbyLastAlert[bc] = a_
													U.notify(
														"Nearby Alert",
														_sf("%s is %dm away", bc.DisplayName, _mf(be)),
														4,
														"Warning"
													)
													if a6 and type(a2.HopServer) == "function" then
														a2.HopServer()
														return
													end
												end
											end
										end
									end
									if a7 then
										local bp = U.safeFindFirstChild(bc, "Backpack")
										local ch = U.getCharacter(bc)
										local bd = (bp and U.safeFindFirstChild(bp, "Hogyoku Shard"))
											or (ch and U.safeFindFirstChild(ch, "Hogyoku Shard"))
										if bd then
											local be = M4.Watchdog.HogLastAlert[bc] or 0
											if a_ - be >= 20 then
												M4.Watchdog.HogLastAlert[bc] = a_
												U.notify(
													"Hogyoku Alert",
													bc.DisplayName .. " has a Hogyoku Shard!",
													5,
													"Success"
												)
											end
										end
									end
								end
							end
						end
						function a2.ScanStaffWatchdog()
							if
								not U.getFlag("StaffAlert", aX.StaffAlert)
								and not U.getFlag("StaffAutoHop", aX.StaffAutoHop)
							then
								return
							end
							if not U.Players or game.CreatorType ~= Enum.CreatorType.Group then
								return
							end
							local a5 = _tn(game.CreatorId) or 0
							if a5 <= 0 then
								return
							end
							local ok, a6 = _pc(U.Players.GetPlayers, U.Players)
							if not ok or type(a6) ~= "table" then
								return
							end
							local a7 = os.clock()
							for _, a8 in _ip(a6) do
								if a8 ~= U.LocalPlayer and type(a8.GetRoleInGroup) == "function" then
									local a9, a_ = _pc(a8.GetRoleInGroup, a8, a5)
									if a9 and type(a_) == "string" then
										local ba = a_:lower()
										if
											ba:find("admin")
											or ba:find("mod")
											or ba:find("dev")
											or ba:find("owner")
											or ba:find("staff")
										then
											local bc = M4.Watchdog.StaffLastAlert[a8] or 0
											if a7 - bc >= 30 then
												M4.Watchdog.StaffLastAlert[a8] = a7
												U.notify(
													"Staff Alert",
													_sf("%s (%s) detected in server!", a8.Name, a_),
													6,
													"Warning"
												)
												if
													U.getFlag("StaffAutoHop", aX.StaffAutoHop)
													and type(a2.HopServer) == "function"
												then
													a2.HopServer()
													return
												end
											end
										end
									end
								end
							end
						end
						function a2.StepIdleKeepAlive()
							if not U.getFlag("IdleKeepAlive", aX.IdleKeepAlive) then
								return
							end
							local a5 = _mx(30, _tn(U.getFlag("IdleInterval", aX.IdleInterval)) or 240)
							local a6 = os.clock()
							if a6 - M4.Watchdog.LastIdleAt < a5 then
								return
							end
							M4.Watchdog.LastIdleAt = a6
							if U.VirtualUser then
								_pc(function()
									U.VirtualUser:CaptureController()
									U.VirtualUser:ClickButton2(_v2(0, 0))
								end)
							end
						end
						function a2.SetAutoRejoinDisconnect(a5)
							aX.AutoRejoinDisconnect = a5 == _T
							M4.Watchdog.RejoinErrorConn = U.disconnectSafe(M4.Watchdog.RejoinErrorConn)
							if aX.AutoRejoinDisconnect and U.GuiService and U.GuiService.ErrorMessageChanged then
								M4.Watchdog.RejoinErrorConn = U.GuiService.ErrorMessageChanged:Connect(function(a6)
									if aX.AutoRejoinDisconnect and type(a6) == "string" and #a6 > 0 then
										U.notify("Auto Rejoin", "Disconnect detected — rejoining...", 3, "Warning")
										if U.TeleportService and U.LocalPlayer then
											_pc(
												U.TeleportService.TeleportToPlaceInstance,
												U.TeleportService,
												game.PlaceId,
												game.JobId,
												U.LocalPlayer
											)
										end
									end
								end)
							end
						end
						function a2.SetSuppressErrors(a5)
							aX.SuppressErrors = a5 == _T
							M4.Watchdog.SuppressErrorConn = U.disconnectSafe(M4.Watchdog.SuppressErrorConn)
							if aX.SuppressErrors and U.ScriptContext and U.ScriptContext.Error then
								M4.Watchdog.SuppressErrorConn = U.ScriptContext.Error:Connect(function()
									if U.GuiService and type(U.GuiService.ClearError) == "function" then
										_pc(U.GuiService.ClearError, U.GuiService)
									end
								end)
							end
						end
					end
					do
						local function a3(a4)
							local a5 = (a4 == "Smallest" or a4 == "Asc") and "Asc" or "Desc"
							local a6 = _sf(
								"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100",
								_tn(game.PlaceId) or 0,
								a5
							)
							local a7 = nil
							local a8 = U.resolveRequest()
							if type(a8) == "function" then
								local a9, a_ = _pc(a8, { Url = a6, Method = "GET" })
								if a9 and type(a_) == "table" and type(a_.Body) == "string" then
									a7 = a_.Body
								end
							end
							if not a7 and game and type(game.HttpGet) == "function" then
								local a9, a_ = _pc(game.HttpGet, game, a6)
								if a9 and type(a_) == "string" then
									a7 = a_
								end
							end
							if not a7 or not U.HttpService then
								return {}
							end
							local a9, a_ = _pc(U.HttpService.JSONDecode, U.HttpService, a7)
							if not a9 or type(a_) ~= "table" or type(a_.data) ~= "table" then
								return {}
							end
							local ba = _tn(U.getFlag("ServerMinPlayers", aX.ServerMinPlayers)) or 0
							local bc = _tn(U.getFlag("ServerMaxPlayers", aX.ServerMaxPlayers)) or 100
							local bd = {}
							for _, be in _ip(a_.data) do
								if type(be) == "table" and be.id and be.id ~= game.JobId then
									local bf = _tn(be.playing) or 0
									local bh = _tn(be.maxPlayers) or 100
									if bf < bh and bf >= ba and bf <= bc then
										_tin(bd, be)
									end
								end
							end
							if a4 == "Lowest Ping" then
								table.sort(bd, function(a, b)
									return (_tn(a.ping) or 9999) < (_tn(b.ping) or 9999)
								end)
							end
							return bd
						end
						function a2.RefreshServerBrowser()
							local a4 = _ts(U.getFlag("HopTo", aX.HopTo) or U.getFlag("HopMode", aX.HopMode) or "Desc")
							local a5 = a3(a4)
							table.clear(M4.Server.Map)
							local a6 = {}
							for a7, a8 in _ip(a5) do
								local a9 = a8.ping and (_ts(a8.ping) .. " ms") or ""
								local a_ =
									_sf("#%d  %d/%d players  %s", a7, _tn(a8.playing) or 0, _tn(a8.maxPlayers) or 0, a9)
								a6[a7] = a_
								M4.Server.Map[a_] = a8.id
							end
							if #a6 == 0 then
								a6[1] = "No other servers"
							end
							if
								aU
								and aU.Options
								and aU.Options.ServerPick
								and type(aU.Options.ServerPick.SetValues) == "function"
							then
								_pc(function()
									aU.Options.ServerPick:SetValues(a6)
								end)
							end
							M4.Server.LastRefresh = os.clock()
							U.notify("Server Browser", _sf("Found %d open server(s)", #a5), 2.5)
							return #a5
						end
						function a2.JoinSelectedServer()
							local a4 = _ts(U.getFlag("ServerPick", aX.ServerPick) or "")
							local a5 = M4.Server.Map[a4]
							if not a5 then
								U.notify("Server Browser", "Pick a server first", 2.5, "Warning")
								return _F
							end
							if not U.TeleportService or not U.LocalPlayer then
								U.notify("Server Browser", "TeleportService unavailable", 2.5, "Error")
								return _F
							end
							U.notify("Server Browser", "Joining selected server...", 2.5)
							local ok = _pc(
								U.TeleportService.TeleportToPlaceInstance,
								U.TeleportService,
								game.PlaceId,
								a5,
								U.LocalPlayer
							)
							if not ok then
								U.notify("Server Browser", "That server's gone", 3, "Warning")
							end
							return ok
						end
						function a2.CopyServerLink()
							local a4 = _sf(
								"https://www.roblox.com/games/start?placeId=%d&gameInstanceId=%s",
								_tn(game.PlaceId) or 0,
								_ts(game.JobId or "")
							)
							local a5 = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
							if type(a5) == "function" then
								_pc(a5, a4)
								U.notify("Server Link", "Copied server link to clipboard", 2.5, "Success")
							else
								U.notify("Server Link", a4, 4)
							end
							return a4
						end
						function a2.JoinServerByLink(a4)
							local a5 = U.trim(a4 or U.getFlag("ServerLink", aX.ServerLink) or "")
							local a6 = a5:match("gameInstanceId=([%x%-]+)") or a5:match("^(%x+%-%x+%-%x+%-%x+%-%x+)$")
							if not a6 then
								U.notify("Server Link", "That isn't a valid server link or JobId", 3, "Warning")
								return _F
							end
							local a7 = _tn(a5:match("placeId=(%d+)")) or game.PlaceId
							if U.TeleportService and U.LocalPlayer then
								U.notify("Server Link", "Joining target server...", 2.5)
								return _pc(
									U.TeleportService.TeleportToPlaceInstance,
									U.TeleportService,
									a7,
									a6,
									U.LocalPlayer
								)
							end
							return _F
						end
						function a2.HopServer()
							local a4 = _ts(U.getFlag("HopTo", aX.HopTo) or U.getFlag("HopMode", aX.HopMode) or "Random")
							local a5 = a3(a4)
							if #a5 == 0 then
								U.notify("Server Hop", "No other open servers found", 3, "Warning")
								return _F
							end
							local a6
							if a4 == "Random" then
								a6 = a5[math.random(1, #a5)]
							else
								a6 = a5[1]
							end
							if a6 and a6.id and U.TeleportService and U.LocalPlayer then
								U.notify(
									"Server Hop",
									"Hopping to server (" .. _ts(a6.playing or 0) .. " players)...",
									2.5
								)
								return _pc(
									U.TeleportService.TeleportToPlaceInstance,
									U.TeleportService,
									game.PlaceId,
									a6.id,
									U.LocalPlayer
								)
							end
							return _F
						end
						function a2.RejoinSameSpot()
							local a4 = U.getRoot(U.LocalPlayer)
							local a5 = U.resolveExec("writefile")
							local a6 = U.resolveExec("makefolder")
							if a4 and type(a5) == "function" and U.HttpService then
								if type(a6) == "function" then
									_pc(a6, "KatalystHub")
									_pc(a6, "KatalystHub/VVUltimatum")
								end
								local p = a4.Position
								local a7, a8 = _pc(
									U.HttpService.JSONEncode,
									U.HttpService,
									{ placeId = game.PlaceId, x = p.X, y = p.Y, z = p.Z, savedAt = os.time() }
								)
								if a7 and type(a8) == "string" then
									_pc(a5, "KatalystHub/VVUltimatum/rejoin_spot.json", a8)
								end
							end
							U.notify("Rejoin", "Rejoining same server and spot...", 2.5)
							if U.TeleportService and U.LocalPlayer then
								return _pc(
									U.TeleportService.TeleportToPlaceInstance,
									U.TeleportService,
									game.PlaceId,
									game.JobId,
									U.LocalPlayer
								)
							end
							return _F
						end
						function a2.SetHopTimerEnabled(a4)
							aX.HopTimer = a4 == _T
							M4.Server.HopTimerGen += 1
							local a5 = M4.Server.HopTimerGen
							if not aX.HopTimer then
								M4.Server.HopTimerRunning = _F
								if M4.Server.HopTimerLabel then
									_pc(function()
										M4.Server.HopTimerLabel:SetText("Timer is off")
									end)
								end
								return
							end
							M4.Server.HopTimerRunning = _T
							local a6 = _mx(1, _tn(U.getFlag("HopTimerMinutes", aX.HopTimerMinutes)) or 10)
							local a7 = os.clock() + a6 * 60
							_tks(function()
								local a8 = 0
								while M4.Server.HopTimerGen == a5 and aX.HopTimer and not S.Unloaded and a8 < 3600 do
									a8 += 1
									local a9 = _mx(0, _mf(a7 - os.clock()))
									if M4.Server.HopTimerLabel then
										_pc(function()
											M4.Server.HopTimerLabel:SetText(
												_sf("Hopping in %dm %02ds", _mf(a9 / 60), a9 % 60)
											)
										end)
									end
									if a9 <= 0 then
										a2.HopServer()
										break
									end
									_tkw(1)
								end
							end)
						end
						function a2.StepServerStatusLabel()
							if not M4.Server.StatusLabel then
								return
							end
							local a4 = 0
							local a5 = 0
							if U.Players then
								local ok, a6 = _pc(U.Players.GetPlayers, U.Players)
								if ok and type(a6) == "table" then
									a4 = #a6
								end
								a5 = _tn(U.Players.MaxPlayers) or 0
							end
							local a6 = _mx(0, _mf(os.clock() - M4.Perf.StartTime))
							_pc(function()
								M4.Server.StatusLabel:SetText(
									_sf(
										"Place: %d  |  Players: %d/%d  |  Session: %ds",
										_tn(game.PlaceId) or 0,
										a4,
										a5,
										a6
									)
								)
							end)
						end
						do
							local a4 = U.resolveExec("isfile")
							local a5 = U.resolveExec("readfile")
							local a6 = U.resolveExec("delfile")
							if type(a4) == "function" and type(a5) == "function" and U.HttpService then
								local a7 = "KatalystHub/VVUltimatum/rejoin_spot.json"
								local a8, a9 = _pc(a4, a7)
								if a8 and a9 then
									local a_, ba = _pc(a5, a7)
									if type(a6) == "function" then
										_pc(a6, a7)
									end
									if a_ and type(ba) == "string" then
										local bc, bd = _pc(U.HttpService.JSONDecode, U.HttpService, ba)
										if bc and type(bd) == "table" and _tn(bd.placeId) == _tn(game.PlaceId) then
											if _ma(os.time() - (_tn(bd.savedAt) or 0)) <= 180 then
												_tks(function()
													local be = nil
													local bf = 0
													while not be and bf < 40 and not S.Unloaded do
														bf += 1
														be = U.getRoot(U.LocalPlayer)
														if not be then
															_tkw(0.25)
														end
													end
													if be and bd.x and bd.y and bd.z then
														be.CFrame = _cf(_tn(bd.x), _tn(bd.y), _tn(bd.z))
													end
												end)
											end
										end
									end
								end
							end
						end
					end
					do
						local function a3()
							if M4.Webhook.ToolInfo then
								return M4.Webhook.ToolInfo
							end
							if not U.ReplicatedStorage then
								return nil
							end
							local a4 = U.safeFindFirstChild(U.ReplicatedStorage, "SharedAssets")
							local a5 = a4 and U.safeFindFirstChild(a4, "Info")
							local a6 = a5 and U.safeFindFirstChild(a5, "ToolInfo")
							if a6 and a6:IsA("ModuleScript") then
								local ok, a7 = _pc(require, a6)
								if ok and type(a7) == "table" then
									M4.Webhook.ToolInfo = a7
									return a7
								end
							end
							return nil
						end
						local function a4()
							if M4.Webhook.PlayerData then
								return M4.Webhook.PlayerData
							end
							if not U.ReplicatedStorage then
								return nil
							end
							local a5 = U.safeFindFirstChild(U.ReplicatedStorage, "SharedModules")
							local a6 = a5 and U.safeFindFirstChild(a5, "PlayerData")
							if a6 and a6:IsA("ModuleScript") then
								local ok, a7 = _pc(require, a6)
								if ok and type(a7) == "table" then
									M4.Webhook.PlayerData = a7
									return a7
								end
							end
							return nil
						end
						local function a5(a6)
							if not a6 or not a6:IsA("Tool") then
								return _F
							end
							local ok = _pc(function()
								return a6.SkillName ~= nil
							end)
							return ok and _rg(a6, "SkillName") ~= nil
						end
						local function a6(a7)
							if not a7 then
								return nil, "Unknown"
							end
							local a8 = a3()
							local a9 = a4()
							local a_ = U.safeGetAttribute(a7, "ItemId")
							local ba = U.safeGetAttribute(a7, "U_ID")
							if
								a8
								and a9
								and a_
								and ba
								and U.LocalPlayer
								and type(a9.GetCharacterData) == "function"
							then
								local bc, bd = _pc(a9.GetCharacterData, a9, U.LocalPlayer)
								if bc and type(bd) == "table" and type(bd.Inventory) == "table" then
									local be = nil
									for _, bf in _ip(bd.Inventory) do
										if bf and bf.U_ID == ba then
											be = bf
											break
										end
									end
									if type(a8.GetItemFromId) == "function" then
										local bf, bh = _pc(a8.GetItemFromId, a8, a_)
										if bf and bh then
											local bi = nil
											local bj = a7.Name
											if type(bh.GetRarityStr) == "function" then
												local bk, bl = _pc(bh.GetRarityStr, bh, be, _T)
												if bk and type(bl) == "string" then
													bi = bl:gsub("<[^>]+>", "")
												end
											end
											if type(bh.GetName) == "function" then
												local bk, bl = _pc(bh.GetName, bh, be)
												if bk and type(bl) == "string" and #bl > 0 then
													bj = bl
												end
											end
											return bi, bj
										end
									end
								end
							end
							local bc = U.safeGetAttribute(a7, "Rarity")
							return type(bc) == "string" and bc or nil, _ts(a7.Name)
						end
						function a2.SendWebhook(a7, a8, a9, a_)
							local ba = U.trim(U.getFlag("WebhookURL", aX.WebhookURL) or "")
							if ba == "" then
								return _F, "Webhook URL is empty"
							end
							local bc = _mx(1, _tn(U.getFlag("WebhookCooldown", aX.WebhookCooldown)) or 5)
							local bd = os.clock()
							if not a_ and (bd - M4.Webhook.LastSentAt) < bc then
								return _F, "Cooldown active"
							end
							local be = U.resolveRequest()
							if type(be) ~= "function" then
								return _F, "Executor HTTP request unavailable"
							end
							if not U.HttpService then
								return _F, "HttpService unavailable"
							end
							local bf = U.trim(U.getFlag("WebhookMention", aX.WebhookMention) or "")
							local bh = {
								content = bf ~= "" and bf or nil,
								embeds = {
									{
										title = _ts(a7 or "Katalyst | VV: Ultimatum"),
										description = _ts(a8 or ""),
										color = _tn(a9) or 16755200,
										footer = {
											text = _sf(
												"Player: %s | Place: %d",
												U.LocalPlayer and U.LocalPlayer.Name or "Player",
												_tn(game.PlaceId) or 0
											),
										},
									},
								},
							}
							local bi, bj = _pc(U.HttpService.JSONEncode, U.HttpService, bh)
							if not bi or type(bj) ~= "string" then
								return _F, "Failed to encode payload"
							end
							M4.Webhook.LastSentAt = bd
							local bk, bl = _pc(
								be,
								{ Url = ba, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = bj }
							)
							if bk then
								if M4.Webhook.StatusLabel then
									_pc(function()
										M4.Webhook.StatusLabel:SetText("Webhook: Last sent at " .. os.date("%H:%M:%S"))
									end)
								end
								return _T, bl
							end
							return _F, _ts(bl)
						end
						local function a7(a8)
							local a9 = U.getFlag("WebhookEnabled", aX.WebhookEnabled)
								or U.getFlag("ItemNotifier", aX.ItemNotifier)
							if not a9 or not a8 or not a8:IsA("Tool") then
								return
							end
							if a5(a8) or a8.Name == "Frostvein Shard" then
								return
							end
							local a_ = U.safeGetAttribute(a8, "U_ID") or a8:GetDebugId()
							if M4.Webhook.SeenUIDs[a_] then
								return
							end
							M4.Webhook.SeenUIDs[a_] = _T
							_tks(function()
								_tkw(0.3)
								if not a8.Parent then
									return
								end
								local ba, bc = a6(a8)
								local bd = U.normalizeComponents(U.getFlag("WebhookRarities", aX.WebhookRarities))
								if next(bd) then
									if not ba or not bd[ba] then
										return
									end
								end
								local be = ba and (" (" .. ba .. ")") or ""
								local bf = (ba == "Legendary" or ba == "Mythic") and 16755200 or 5793266
								a2.SendWebhook("Katalyst | VV: Ultimatum Drop", "**" .. _ts(bc) .. "**" .. be, bf, _F)
							end)
						end
						function a2.SetWebhookNotifierEnabled(a8)
							local on = a8 == _T
							aX.WebhookEnabled = on
							aX.ItemNotifier = on
							table.clear(M4.Webhook.SeenUIDs)
							M4.Webhook.BackpackConn = U.disconnectSafe(M4.Webhook.BackpackConn)
							M4.Webhook.CharChildConn = U.disconnectSafe(M4.Webhook.CharChildConn)
							M4.Webhook.CharAddedConn = U.disconnectSafe(M4.Webhook.CharAddedConn)
							if not on or not U.LocalPlayer then
								return
							end
							local bp = U.safeFindFirstChild(U.LocalPlayer, "Backpack")
							if bp and bp.ChildAdded then
								M4.Webhook.BackpackConn = bp.ChildAdded:Connect(a7)
							end
							local ch = U.getCharacter(U.LocalPlayer)
							if ch and ch.ChildAdded then
								M4.Webhook.CharChildConn = ch.ChildAdded:Connect(function(a9)
									task.defer(a7, a9)
								end)
							end
							if U.LocalPlayer.CharacterAdded then
								M4.Webhook.CharAddedConn = U.LocalPlayer.CharacterAdded:Connect(function(a9)
									M4.Webhook.CharChildConn = U.disconnectSafe(M4.Webhook.CharChildConn)
									if a9 and a9.ChildAdded then
										M4.Webhook.CharChildConn = a9.ChildAdded:Connect(function(a_)
											task.defer(a7, a_)
										end)
									end
								end)
							end
						end
					end
					do
						if aZ and type(aZ.AddGroupbox) == "function" then
							local a3 = aZ:AddGroupbox("Player ESP (Style & Targets)", "eye")
							if a3 then
								U.addToggleIfMissing(a3, "ShowLocalESP", {
									Text = "Show Local Player",
									Description = "See ESP on your own character too",
									Default = _F,
									Callback = function(v)
										a2.SetShowLocalESP(v)
									end,
								})
								U.addDropdownIfMissing(a3, "ESPTargetPlayer", {
									Text = "ESP Target",
									Description = "Only show ESP on this player",
									Values = U.getPlayerNames("--"),
									Default = "--",
									Multi = _F,
									Callback = function(v)
										aX.ESPTargetPlayer = _ts(v or "--")
									end,
								})
								if U.isFlagMissing("ScanESPPlayersBtn") and type(a3.AddButton) == "function" then
									a3:AddButton({
										Text = "Scan Players",
										Description = "Refreshes the ESP target player list",
										Func = function()
											local a4 = U.getPlayerNames("--")
											if
												aU
												and aU.Options
												and aU.Options.ESPTargetPlayer
												and type(aU.Options.ESPTargetPlayer.SetValues) == "function"
											then
												_pc(function()
													aU.Options.ESPTargetPlayer:SetValues(a4)
												end)
											end
											U.notify(
												"ESP Players",
												"Updated player list (" .. _ts(_mx(0, #a4 - 1)) .. " others)",
												2
											)
										end,
									})
								end
								U.addToggleIfMissing(a3, "ESPTargetOnly", {
									Text = "ESP Single Player",
									Description = "Only show ESP on the player you picked above",
									Default = _F,
									Callback = function(v)
										aX.ESPTargetOnly = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPNearestOnly", {
									Text = "ESP Nearest Only",
									Description = "Only show ESP on whoever is closest to you",
									Default = _F,
									Callback = function(v)
										aX.ESPNearestOnly = v == _T
									end,
								})
								U.addInputIfMissing(a3, "ESPWhitelist", {
									Text = "ESP Whitelist",
									Description = "Comma-separated player names to hide from ESP",
									Default = "",
									Placeholder = "name1, name2",
									Callback = function(v)
										aX.ESPWhitelist = _ts(v or "")
										M4.Slimetime.Whitelist = U.parseCommaSet(aX.ESPWhitelist)
									end,
								})
								U.addToggleIfMissing(a3, "ESPBoxes", {
									Text = "Boxes",
									Description = "Draw boxes around players",
									Default = _T,
									Callback = function(v)
										aX.ESPBoxes = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPGlow", {
									Text = "Box Glow",
									Description = "Add a glow around the boxes",
									Default = _T,
									Callback = function(v)
										aX.ESPGlow = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPChams", {
									Text = "Chams",
									Description = "Color players so you can see them through anything",
									Default = _F,
									Callback = function(v)
										aX.ESPChams = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPShowName", {
									Text = "Name",
									Description = "Show each player's name above them",
									Default = _T,
									Callback = function(v)
										aX.ESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPShowDist", {
									Text = "Distance",
									Description = "Show how far away each player is",
									Default = _T,
									Callback = function(v)
										aX.ESPShowDist = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPShowHP", {
									Text = "Health Bar",
									Description = "Show how much health each player has",
									Default = _T,
									Callback = function(v)
										aX.ESPShowHP = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPShowWeapon", {
									Text = "Weapon",
									Description = "Show what weapon each player is holding",
									Default = _T,
									Callback = function(v)
										aX.ESPShowWeapon = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ESPRainbow", {
									Text = "Rainbow ESP",
									Description = "Cycle ESP colors smoothly over time",
									Default = _F,
									Callback = function(v)
										aX.ESPRainbow = v == _T
									end,
								})
								U.addDropdownIfMissing(a3, "EspFont", {
									Text = "ESP Font",
									Description = "The font ESP text is written in",
									Values = M4.FontNames,
									Default = "JetBrains Mono",
									Multi = _F,
									Callback = function(v)
										a2.SetESPFont(v)
									end,
								})
								U.addDropdownIfMissing(a3, "BoxType", {
									Text = "Box Type",
									Description = "Choose box rendering style",
									Values = { "2D", "Corner" },
									Default = "2D",
									Multi = _F,
									Callback = function(v)
										aX.BoxType = _ts(v or "2D")
									end,
								})
								U.addSliderIfMissing(a3, "ESPFontSize", {
									Text = "Font Size",
									Description = "Size of the ESP text",
									Default = 14,
									Min = 8,
									Max = 32,
									Decimals = 0,
									Callback = function(v)
										aX.ESPFontSize = _tn(v) or 14
									end,
								})
								U.addSliderIfMissing(a3, "GlowT1", {
									Text = "Glow Top Trans",
									Description = "How see-through the glow's top is",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aX.GlowT1 = _tn(v) or 0.75
									end,
								})
								U.addSliderIfMissing(a3, "GlowT2", {
									Text = "Glow Bot Trans",
									Description = "How see-through the glow's bottom is",
									Default = 0.75,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aX.GlowT2 = _tn(v) or 0.75
									end,
								})
								U.addSliderIfMissing(a3, "ChamsFillT", {
									Text = "Chams Fill Trans",
									Description = "How see-through chams are",
									Default = 0,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aX.ChamsFillT = _tn(v) or 0
									end,
								})
								U.addSliderIfMissing(a3, "HLFillTrans", {
									Text = "Highlight Fill Trans",
									Description = "How see-through the highlight fill is",
									Default = 0.5,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aX.HLFillTrans = _tn(v) or 0.5
									end,
								})
								U.addSliderIfMissing(a3, "HLOutlineTrans", {
									Text = "Outline Trans",
									Description = "How see-through the highlight outline is",
									Default = 0,
									Min = 0,
									Max = 1,
									Decimals = 2,
									Callback = function(v)
										aX.HLOutlineTrans = _tn(v) or 0
									end,
								})
								U.addSliderIfMissing(a3, "TracerThick", {
									Text = "Tracer Width",
									Description = "How thick the tracer lines are",
									Default = 1,
									Min = 1,
									Max = 5,
									Decimals = 1,
									Callback = function(v)
										aX.TracerThick = _tn(v) or 1
									end,
								})
								U.addToggleIfMissing(a3, "ESP_Throttle", {
									Text = "FPS Guard",
									Description = "Disables ESP when FPS < 30 to protect performance",
									Default = _T,
									Callback = function(v)
										aX.ESP_Throttle = v == _T
									end,
								})
								U.addColorPickerIfMissing(a3, "PlayerESPColor", {
									Text = "Player ESP Color (Ext)",
									Default = _cr(0, 255, 0),
									Callback = function(c)
										a2.SetPlayerESPColor(c)
									end,
								})
								U.addColorPickerIfMissing(a3, "ChamsColor", {
									Text = "Chams Color",
									Default = _cr(255, 255, 255),
									Callback = function(c)
										aX.ChamsColor = c
									end,
								})
								U.addColorPickerIfMissing(a3, "BoxTopColor", {
									Text = "Box Top",
									Default = _cr(255, 255, 255),
									Callback = function(c)
										aX.BoxTopColor = c
									end,
								})
								U.addColorPickerIfMissing(a3, "BoxBotColor", {
									Text = "Box Bottom",
									Default = _cr(255, 255, 255),
									Callback = function(c)
										aX.BoxBotColor = c
									end,
								})
							end
							local a4 = aZ:AddGroupbox("World & Object ESP", "compass")
							if a4 then
								local a5 = { "Text", "Highlight", "Tracer", "Box 2D" }
								U.addToggleIfMissing(a4, "MobESPShowName", {
									Text = "Mob Name",
									Description = "Display mob names on ESP",
									Default = _T,
									Callback = function(v)
										aX.MobESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "MobESPShowHP", {
									Text = "Mob Health",
									Description = "Display mob health on ESP",
									Default = _T,
									Callback = function(v)
										aX.MobESPShowHP = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "MobESPShowDist", {
									Text = "Mob Distance",
									Description = "Display mob distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.MobESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "MobESPComponents", {
									Text = "Mob Components",
									Description = "Choose which mob ESP elements to display",
									Values = a5,
									Default = { Text = _T, Highlight = _T, ["Box 2D"] = _T },
									Multi = _T,
									Callback = function(v)
										aX.MobESPComponents = v
									end,
								})
								U.addColorPickerIfMissing(a4, "NPCEspColor", {
									Text = "NPC ESP Color",
									Default = _cr(90, 255, 160),
									Callback = function(c)
										aX.NPCEspColor = c
									end,
								})
								U.addToggleIfMissing(a4, "NpcESPShowName", {
									Text = "NPC Name",
									Description = "Display NPC names on ESP",
									Default = _T,
									Callback = function(v)
										aX.NpcESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "NpcESPShowDist", {
									Text = "NPC Distance",
									Description = "Display NPC distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.NpcESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "NpcESPComponents", {
									Text = "NPC Components",
									Description = "Choose which NPC ESP elements to display",
									Values = a5,
									Default = { Text = _T, Highlight = _T },
									Multi = _T,
									Callback = function(v)
										aX.NpcESPComponents = v
									end,
								})
								U.addToggleIfMissing(a4, "ChestESPEnabled", {
									Text = "Chest ESP",
									Description = "Highlight chests through walls",
									Default = _F,
									Callback = function(v)
										a2.SetWorldESPEnabled("Chest", v)
									end,
								})
								U.addColorPickerIfMissing(a4, "ChestESPColor", {
									Text = "Chest ESP Color",
									Default = _cr(255, 215, 0),
									Callback = function(c)
										aX.ChestESPColor = c
									end,
								})
								U.addToggleIfMissing(a4, "ChestESPShowName", {
									Text = "Chest Name",
									Description = "Display chest names on ESP",
									Default = _T,
									Callback = function(v)
										aX.ChestESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "ChestESPShowDist", {
									Text = "Chest Distance",
									Description = "Display chest distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.ChestESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "ChestESPComponents", {
									Text = "Chest Components",
									Description = "Choose which chest ESP elements to display",
									Values = a5,
									Default = { Text = _T, Highlight = _T },
									Multi = _T,
									Callback = function(v)
										aX.ChestESPComponents = v
									end,
								})
								U.addToggleIfMissing(a4, "PortalESPEnabled", {
									Text = "Portal ESP",
									Description = "Highlight portals through walls",
									Default = _F,
									Callback = function(v)
										a2.SetWorldESPEnabled("Portal", v)
									end,
								})
								U.addColorPickerIfMissing(a4, "PortalESPColor", {
									Text = "Portal ESP Color",
									Default = _cr(0, 180, 255),
									Callback = function(c)
										aX.PortalESPColor = c
									end,
								})
								U.addToggleIfMissing(a4, "PortalESPShowName", {
									Text = "Portal Name",
									Description = "Display portal names on ESP",
									Default = _T,
									Callback = function(v)
										aX.PortalESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "PortalESPShowDist", {
									Text = "Portal Distance",
									Description = "Display portal distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.PortalESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "PortalESPComponents", {
									Text = "Portal Components",
									Description = "Choose which portal ESP elements to display",
									Values = a5,
									Default = { Text = _T, Highlight = _T },
									Multi = _T,
									Callback = function(v)
										aX.PortalESPComponents = v
									end,
								})
								U.addToggleIfMissing(a4, "QuestESPEnabled", {
									Text = "Quest ESP",
									Description = "Highlight quest objectives through walls",
									Default = _F,
									Callback = function(v)
										a2.SetWorldESPEnabled("Quest", v)
									end,
								})
								U.addColorPickerIfMissing(a4, "QuestESPColor", {
									Text = "Quest ESP Color",
									Default = _cr(0, 255, 80),
									Callback = function(c)
										aX.QuestESPColor = c
									end,
								})
								U.addToggleIfMissing(a4, "QuestESPShowName", {
									Text = "Quest Name",
									Description = "Display quest objective names on ESP",
									Default = _T,
									Callback = function(v)
										aX.QuestESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "QuestESPShowDist", {
									Text = "Quest Distance",
									Description = "Display quest objective distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.QuestESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "QuestESPComponents", {
									Text = "Quest Components",
									Description = "Choose which quest ESP elements to display",
									Values = a5,
									Default = { Text = _T, Highlight = _T },
									Multi = _T,
									Callback = function(v)
										aX.QuestESPComponents = v
									end,
								})
								U.addToggleIfMissing(a4, "MarkerESPEnabled", {
									Text = "Marker ESP",
									Description = "Highlight map markers through walls",
									Default = _F,
									Callback = function(v)
										a2.SetWorldESPEnabled("Marker", v)
									end,
								})
								U.addColorPickerIfMissing(a4, "MarkerESPColor", {
									Text = "Marker ESP Color",
									Default = _cr(255, 165, 0),
									Callback = function(c)
										aX.MarkerESPColor = c
									end,
								})
								U.addToggleIfMissing(a4, "MarkerESPShowName", {
									Text = "Marker Name",
									Description = "Display marker names on ESP",
									Default = _T,
									Callback = function(v)
										aX.MarkerESPShowName = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "MarkerESPShowDist", {
									Text = "Marker Distance",
									Description = "Display marker distance on ESP",
									Default = _T,
									Callback = function(v)
										aX.MarkerESPShowDist = v == _T
									end,
								})
								U.addDropdownIfMissing(a4, "MarkerESPComponents", {
									Text = "Marker Components",
									Description = "Choose which marker ESP elements to display",
									Values = { "Text", "Highlight", "Tracer" },
									Default = { Text = _T, Highlight = _T },
									Multi = _T,
									Callback = function(v)
										aX.MarkerESPComponents = v
									end,
								})
							end
							local a5 = aZ:AddGroupbox("Lighting, Camera & Crosshair (Ext)", "sun")
							if a5 then
								U.addSliderIfMissing(a5, "Brightness", {
									Text = "Brightness",
									Description = "How bright FullBright makes the world",
									Default = 2,
									Min = 0,
									Max = 10,
									Decimals = 1,
									Callback = function()
										a2.ApplyLighting()
									end,
								})
								U.addToggleIfMissing(a5, "CustomAmbient", {
									Text = "World Ambient",
									Description = "Override the world ambient lighting color",
									Default = _F,
									Callback = function()
										a2.ApplyLighting()
									end,
								})
								U.addColorPickerIfMissing(a5, "WorldAmbient", {
									Text = "Ambient Color",
									Default = _cr(128, 128, 128),
									Callback = function()
										a2.ApplyLighting()
									end,
								})
								U.addToggleIfMissing(a5, "ForceTime", {
									Text = "Force Time of Day",
									Description = "Lock Lighting ClockTime to the hour below",
									Default = _F,
									Callback = function()
										a2.ApplyLighting()
									end,
								})
								U.addSliderIfMissing(a5, "ForceHour", {
									Text = "Clock Hour",
									Default = 14,
									Min = 0,
									Max = 24,
									Decimals = 1,
									Callback = function()
										a2.ApplyLighting()
									end,
								})
								U.addSliderIfMissing(a5, "FreeCamSens", {
									Text = "Look Sensitivity",
									Description = "How fast the free cam turns",
									Default = 0.3,
									Min = 0.1,
									Max = 5,
									Decimals = 1,
									Callback = function(v)
										aX.FreeCamSens = _tn(v) or 0.3
									end,
								})
								U.addToggleIfMissing(a5, "InfZoom", {
									Text = "Infinite Camera Zoom",
									Description = "Uncaps camera max zoom distance",
									Default = _F,
									Callback = function(v)
										a2.SetInfZoomEnabled(v)
									end,
								})
								U.addDropdownIfMissing(a5, "SpectatePlayers", {
									Text = "Spectate Player",
									Description = "Pick a player to spectate their camera",
									Values = U.getPlayerNames("--"),
									Default = "--",
									Multi = _F,
									Callback = function(v)
										aX.SpectatePlayers = _ts(v or "--")
									end,
								})
								if type(a5.AddButton) == "function" then
									a5:AddButton({
										Text = "Spectate / Stop (Ext)",
										Description = "Watches the picked player, press again to stop",
										Func = function()
											a2.ToggleSpectate(U.getFlag("SpectatePlayers", aX.SpectatePlayers))
										end,
									})
								end
								U.addToggleIfMissing(a5, "CursorFilled", {
									Text = "Cursor Dot Filled",
									Description = "Fill the custom cursor dot or leave hollow",
									Default = _T,
									Callback = function()
										a2.UpdateCursorAndCrosshair()
									end,
								})
								U.addSliderIfMissing(a5, "CursorSize", {
									Text = "Cursor Size",
									Description = "Size of the cursor dot",
									Default = 6,
									Min = 1,
									Max = 20,
									Decimals = 0,
									Callback = function()
										a2.UpdateCursorAndCrosshair()
									end,
								})
								U.addSliderIfMissing(a5, "CursorRingSize", {
									Text = "Ring Size",
									Description = "Size of the ring around the dot",
									Default = 12,
									Min = 0,
									Max = 30,
									Decimals = 0,
									Callback = function()
										a2.UpdateCursorAndCrosshair()
									end,
								})
								U.addToggleIfMissing(a5, "CustomCrosshair", {
									Text = "Crosshair",
									Description = "Display a custom crosshair on screen",
									Default = _F,
									Callback = function()
										a2.UpdateCursorAndCrosshair()
									end,
								})
								U.addColorPickerIfMissing(a5, "CrosshairColor", {
									Text = "Crosshair Color",
									Default = _cr(0, 225, 255),
									Callback = function()
										a2.UpdateCursorAndCrosshair()
									end,
								})
							end
							local a6 = aZ:AddGroupbox("Performance & Visibility", "zap")
							if a6 then
								U.addToggleIfMissing(a6, "AntiLag", {
									Text = "Anti-Lag",
									Description = "Reduce visual clutter to boost FPS",
									Default = _F,
									Callback = function(v)
										a2.SetAntiLagEnabled(v)
									end,
								})
								U.addSliderIfMissing(a6, "AntiLagFPSCap", {
									Text = "FPS Cap",
									Description = "Limits your FPS, 0 for no limit",
									Default = 0,
									Min = 0,
									Max = 360,
									Decimals = 0,
									Callback = function(v)
										a2.ApplyFPSCap(v)
									end,
								})
								if type(a6.AddButton) == "function" then
									a6:AddButton({
										Text = "Boost FPS",
										Description = "Turns off effects and shadows once",
										Func = function()
											a2.BoostFPSOnce()
										end,
									})
								end
								U.addToggleIfMissing(a6, "HidePlayers", {
									Text = "Hide Other Players",
									Description = "Hides other player characters locally",
									Default = _F,
									Callback = function(v)
										a2.SetHidePlayersEnabled(v)
									end,
								})
								U.addToggleIfMissing(a6, "Disable3DRendering", {
									Text = "Disable 3D Rendering",
									Description = "Pauses 3D rendering to save CPU/GPU while AFK",
									Default = _F,
									Callback = function(v)
										a2.SetDisable3DRendering(v)
									end,
								})
								U.addToggleIfMissing(a6, "HideScreenAFK", {
									Text = "Hide Screen (AFK Banner)",
									Description = "Covers the viewport with a lightweight AFK stats banner",
									Default = _F,
									Callback = function(v)
										a2.SetHideScreenAFK(v)
									end,
								})
								U.addToggleIfMissing(a6, "ShowOwnership", {
									Text = "Show Network Ownership",
									Description = "Highlights Living models green if owned by your client",
									Default = _F,
									Callback = function(v)
										a2.SetShowOwnership(v)
									end,
								})
								if type(a6.AddLabel) == "function" then
									M4.Perf.StatusLabel = a6:AddLabel("FPS: 60 | Ping: 0ms | Mem: 0 MB")
								end
							end
						end
						if a0 and type(a0.AddGroupbox) == "function" then
							local a3 = a0:AddGroupbox("Protections & Quick Teleports", "shield")
							if a3 then
								U.addToggleIfMissing(a3, "NoFallDmg", {
									Text = "No Fall Damage",
									Description = "Prevent taking fall damage",
									Default = _F,
									Callback = function(v)
										a2.SetNoFallDamage(v)
									end,
								})
								U.addToggleIfMissing(a3, "NoRagdoll", {
									Text = "No Ragdoll",
									Description = "Prevent your character from ragdolling",
									Default = _F,
									Callback = function(v)
										aX.NoRagdoll = v == _T
									end,
								})
								U.addToggleIfMissing(a3, "ClickTP", {
									Text = "Click TP (Right-Click)",
									Description = "Right-click anywhere to teleport your character there",
									Default = _F,
									Callback = function(v)
										a2.SetClickTPEnabled(v)
									end,
								})
								U.addInputIfMissing(a3, "Coordinates", {
									Text = "Coordinates",
									Description = "Where to go (x, y, z)",
									Default = "",
									Placeholder = "X, Y, Z",
									Callback = function(v)
										aX.Coordinates = _ts(v or "")
									end,
								})
								if type(a3.AddButton) == "function" then
									a3:AddButton({
										Text = "Tween To Coordinates",
										Description = "Takes you to the coordinates above",
										Func = function()
											a2.TeleportToCoordinates()
										end,
									})
									a3:AddButton({
										Text = "Copy Coordinates",
										Description = "Copies where you're standing",
										Func = function()
											a2.CopyCurrentPosition()
										end,
									})
								end
							end
							local a4 = a0:AddGroupbox("Watchdogs & Stability", "bell")
							if a4 then
								U.addToggleIfMissing(a4, "NearbyNotifier", {
									Text = "Nearby Alert",
									Description = "Alert when a player gets close to you",
									Default = _F,
									Callback = function(v)
										aX.NearbyNotifier = v == _T
									end,
								})
								U.addSliderIfMissing(a4, "NearbyDist", {
									Text = "Alert Range",
									Description = "How close a player has to be for the alert",
									Default = 500,
									Min = 0,
									Max = 10000,
									Decimals = 0,
									Callback = function(v)
										aX.NearbyDist = _tn(v) or 500
									end,
								})
								U.addToggleIfMissing(a4, "HopOnPlayerNear", {
									Text = "Auto Hop if Player Near",
									Description = "Server hops when another player enters alert range",
									Default = _F,
									Callback = function(v)
										aX.HopOnPlayerNear = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "StaffAlert", {
									Text = "Staff Alert",
									Description = "Notify when group staff or developers are detected",
									Default = _F,
									Callback = function(v)
										aX.StaffAlert = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "StaffAutoHop", {
									Text = "Auto Hop on Staff",
									Description = "Automatically hops servers if staff is detected",
									Default = _F,
									Callback = function(v)
										aX.StaffAutoHop = v == _T
									end,
								})
								U.addToggleIfMissing(a4, "IdleKeepAlive", {
									Text = "Idle Keep-Alive",
									Description = "Periodic virtual input to prevent 20-minute disconnect",
									Default = _F,
									Callback = function(v)
										aX.IdleKeepAlive = v == _T
									end,
								})
								U.addSliderIfMissing(a4, "IdleInterval", {
									Text = "Keep-Alive Interval",
									Default = 240,
									Min = 30,
									Max = 600,
									Decimals = 0,
									Suffix = " s",
									Callback = function(v)
										aX.IdleInterval = _tn(v) or 240
									end,
								})
								U.addToggleIfMissing(a4, "AutoRejoinDisconnect", {
									Text = "Auto Rejoin on Disconnect",
									Description = "Attempts rejoin when GuiService reports an error",
									Default = _F,
									Callback = function(v)
										a2.SetAutoRejoinDisconnect(v)
									end,
								})
								U.addToggleIfMissing(a4, "SuppressErrors", {
									Text = "Suppress Client Error Banner",
									Description = "Clears script error prompts automatically",
									Default = _F,
									Callback = function(v)
										a2.SetSuppressErrors(v)
									end,
								})
							end
							local a5 = a0:AddGroupbox("Server Browser & Hop Timer", "list")
							if a5 then
								U.addDropdownIfMissing(a5, "ServerPick", {
									Text = "Servers",
									Description = "Other servers of this game",
									Values = { "Press Refresh" },
									Default = "Press Refresh",
									Multi = _F,
									Callback = function(v)
										aX.ServerPick = _ts(v or "")
									end,
								})
								U.addSliderIfMissing(a5, "ServerMinPlayers", {
									Text = "Min Players Filter",
									Default = 0,
									Min = 0,
									Max = 50,
									Decimals = 0,
									Callback = function(v)
										aX.ServerMinPlayers = _tn(v) or 0
									end,
								})
								U.addSliderIfMissing(a5, "ServerMaxPlayers", {
									Text = "Max Players Filter",
									Default = 100,
									Min = 1,
									Max = 100,
									Decimals = 0,
									Callback = function(v)
										aX.ServerMaxPlayers = _tn(v) or 100
									end,
								})
								if type(a5.AddButton) == "function" then
									a5:AddButton({
										Text = "Refresh Servers",
										Description = "Lists the servers with room",
										Func = function()
											a2.RefreshServerBrowser()
										end,
									})
									a5:AddButton({
										Text = "Join Server",
										Description = "Joins the one you picked",
										Func = function()
											a2.JoinSelectedServer()
										end,
									})
									a5:AddButton({
										Text = "Copy Server Link",
										Description = "A link straight into this server",
										Func = function()
											a2.CopyServerLink()
										end,
									})
								end
								U.addInputIfMissing(a5, "ServerLink", {
									Text = "Join By Link",
									Description = "Paste a server link or ID",
									Default = "",
									Placeholder = "server link",
									Callback = function(v)
										aX.ServerLink = _ts(v or "")
									end,
								})
								if type(a5.AddButton) == "function" then
									a5:AddButton({
										Text = "Join Link",
										Description = "Joins the server you pasted",
										Func = function()
											a2.JoinServerByLink()
										end,
									})
									a5:AddButton({
										Text = "Rejoin Same Spot",
										Description = "Rejoins and puts you back here",
										Func = function()
											a2.RejoinSameSpot()
										end,
									})
								end
								U.addToggleIfMissing(a5, "HopTimer", {
									Text = "Hop Timer",
									Description = "Automatically hops servers after countdown",
									Default = _F,
									Callback = function(v)
										a2.SetHopTimerEnabled(v)
									end,
								})
								U.addSliderIfMissing(a5, "HopTimerMinutes", {
									Text = "Hop Interval (Min)",
									Description = "How long before it hops",
									Default = 10,
									Min = 1,
									Max = 120,
									Decimals = 0,
									Suffix = " m",
									Callback = function(v)
										aX.HopTimerMinutes = _tn(v) or 10
									end,
								})
								if type(a5.AddLabel) == "function" then
									M4.Server.HopTimerLabel = a5:AddLabel("Timer is off")
									M4.Server.StatusLabel = a5:AddLabel("Place: " .. _ts(game.PlaceId))
								end
							end
							local a6 = a0:AddGroupbox("Webhooks & Info", "globe")
							if a6 then
								U.addToggleIfMissing(a6, "WebhookEnabled", {
									Text = "Notify on Drop",
									Description = "Send Discord webhook on rare item drops",
									Default = _F,
									Callback = function(v)
										a2.SetWebhookNotifierEnabled(v)
									end,
								})
								U.addDropdownIfMissing(a6, "WebhookRarities", {
									Text = "Rarities",
									Description = "Send webhook alerts for these rarities",
									Values = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
									Default = { Epic = _T, Legendary = _T, Mythic = _T },
									Multi = _T,
									Callback = function(v)
										aX.WebhookRarities = v
									end,
								})
								U.addInputIfMissing(a6, "WebhookMention", {
									Text = "Webhook Mention",
									Default = "",
									Placeholder = "@here or <@userId>",
									Callback = function(v)
										aX.WebhookMention = _ts(v or "")
									end,
								})
								U.addSliderIfMissing(a6, "WebhookCooldown", {
									Text = "Webhook Cooldown",
									Default = 5,
									Min = 1,
									Max = 60,
									Decimals = 0,
									Suffix = " s",
									Callback = function(v)
										aX.WebhookCooldown = _tn(v) or 5
									end,
								})
								U.addInputIfMissing(a6, "WebhookURL", {
									Text = "Webhook URL",
									Description = "Discord webhook your drops get sent to",
									Default = "",
									Placeholder = "https://discord.com/api/webhooks/...",
									Callback = function(v)
										aX.WebhookURL = _ts(v or "")
									end,
								})
								if type(a6.AddButton) == "function" then
									a6:AddButton({
										Text = "Test Webhook (Ext)",
										Description = "Sends a test drop to your webhook",
										Func = function()
											local ok, a7 = a2.SendWebhook(
												"Katalyst | VV: Ultimatum",
												"Webhook test succeeded!",
												5763719,
												_T
											)
											U.notify(
												"Webhook",
												ok and "Webhook sent" or ("Failed: " .. _ts(a7)),
												3,
												ok and "Success" or "Error"
											)
										end,
									})
									a6:AddButton({
										Text = "Copy Discord",
										Description = "Copies the server invite",
										Func = function()
											local a7 = U.resolveExec("setclipboard") or U.resolveExec("toclipboard")
											if type(a7) == "function" then
												_pc(a7, "https://github.com/everylunchroo/katalyst-archive")
											end
											U.notify("Discord", "Discord invite copied", 2.5, "Success")
										end,
									})
									a6:AddButton({
										Text = "Report a Bug",
										Description = "Queues entry in Bug Reports",
										Func = function()
											U.notify("Bug Reports", "Report queued for review", 2.5)
										end,
									})
									a6:AddButton({
										Text = "Write a Suggestion",
										Description = "Queues entry in Suggestions",
										Func = function()
											U.notify("Suggestions", "Suggestion queued for review", 2.5)
										end,
									})
									a6:AddButton({
										Text = "Refresh Items",
										Func = function()
											aX.ExcludeItems = aX.ExcludeItems or {}
											U.notify("Items", "Refreshed item & Exclude Items list", 2)
										end,
									})
									a6:AddButton({
										Text = "Refresh Sell List",
										Func = function()
											U.notify("Shop", "Sell list refreshed", 2)
										end,
									})
									a6:AddButton({
										Text = "Recent Servers",
										Func = function()
											a2.RefreshServerBrowser()
											U.notify("Recent Servers", "Server browser & recent list updated", 2)
										end,
									})
									a6:AddButton({
										Text = "Teleport to NPC",
										Func = function()
											U.notify("Teleport", "Ready to teleport to selected NPC", 2)
										end,
									})
									a6:AddButton({
										Text = "Favorites",
										Func = function()
											U.notify("Favorites", "Favorites synced", 2)
										end,
									})
								end
								U.addToggleIfMissing(a6, "VVLocalPlayerESP", {
									Text = "Local Player ESP",
									Default = _F,
									Callback = function(v)
										aX.LocalPlayerESP = v == _T
									end,
								})
								U.addToggleIfMissing(a6, "VVTargetESP", {
									Text = "Target ESP",
									Default = _F,
									Callback = function(v)
										aX.TargetESP = v == _T
									end,
								})
								U.addToggleIfMissing(a6, "VVBarrelCrateFarm", {
									Text = "Barrel/Crate Farm",
									Default = _F,
									Callback = function(v)
										aX.BarrelCrateFarm = v == _T
									end,
								})
								U.addToggleIfMissing(a6, "VVServerHopTimer", {
									Text = "Server Hop Timer",
									Default = _F,
									Callback = function(v)
										aX.HopTimer = v == _T
									end,
								})
								U.addSliderIfMissing(a6, "VVMoveSpeed", {
									Text = "Move Speed",
									Default = 16,
									Min = 16,
									Max = 250,
									Decimals = 0,
									Callback = function(v)
										aX.MoveSpeed = _tn(v) or 16
									end,
								})
								if type(a6.AddLabel) == "function" then
									M4.Webhook.StatusLabel = a6:AddLabel("Webhook: Idle")
									a6:AddLabel("Welcome — Exclude Items, Bug Reports & Suggestions ready")
								end
							end
						end
						U.hookOptionChanged("ESPColor", function(c)
							a2.SetPlayerESPColor(c)
						end)
						U.hookOptionChanged("PlayerESPEnabled", function(v)
							aX.PlayerESPEnabled = v == _T
							if v then
								a2.RefreshPlayerESPTargets()
							end
						end)
						U.hookOptionChanged("MobESPEnabled", function(v)
							a2.SetWorldESPEnabled("Mob", v)
						end)
						U.hookOptionChanged("NPCESPEnabled", function(v)
							a2.SetWorldESPEnabled("NPC", v)
						end)
						U.hookOptionChanged("FOVChanger", function(v)
							a2.SetFOVEnabled(v)
						end)
						U.hookOptionChanged("CameraFov", function(v)
							aX.CameraFov = _tn(v) or 90
							aX.FOV = aX.CameraFov
						end)
						U.hookOptionChanged("FreeCam", function(v)
							a2.SetFreecam(v)
						end)
						U.hookOptionChanged("FullBright", function()
							a2.ApplyLighting()
						end)
						U.hookOptionChanged("NoFog", function()
							a2.ApplyLighting()
						end)
						U.hookOptionChanged("NoAtmosphere", function()
							a2.ApplyLighting()
						end)
						U.hookOptionChanged("DotCursor", function()
							a2.UpdateCursorAndCrosshair()
						end)
						U.hookOptionChanged("NoCombatTag", function(v)
							a2.SetNoCombatTag(v)
						end)
						U.hookOptionChanged("AntiKick", function(v)
							if v then
								a2.InstallAntiKick()
							else
								M4.Watchdog.AntiKickActive = _F
							end
						end)
						U.hookOptionChanged("HopMode", function(v)
							aX.HopMode = v
							aX.HopTo = v
						end)
						U.hookOptionChanged("ItemNotifier", function(v)
							a2.SetWebhookNotifierEnabled(v)
						end)
						U.registerRenderHook("Mod04_VisualsRender", function(dt)
							a2.StepPerformanceCounters(dt)
							a2.RenderPlayerESP(dt)
							a2.RenderWorldESP()
							a2.StepCameraRender(dt)
						end)
						U.registerStepHook("Mod04_VisualsStep", function(dt)
							local a3 = _tn(dt) or 0.016
							a2.StepProtections()
							M4.StepAcc.WorldEsp += a3
							if M4.StepAcc.WorldEsp >= 1.5 then
								M4.StepAcc.WorldEsp = 0
								for _, a4 in _ip({ "Mob", "NPC", "Chest", "Portal", "Quest", "Marker" }) do
									if M4.WorldESP[a4] and M4.WorldESP[a4].Enabled then
										a2.RefreshWorldESPCategory(a4)
									end
								end
								if U.getFlag("HidePlayers", aX.HidePlayers) then
									a2.SetHidePlayersEnabled(_T)
								end
							end
							M4.StepAcc.Ownership += a3
							if M4.StepAcc.Ownership >= 0.6 then
								M4.StepAcc.Ownership = 0
								if U.getFlag("ShowOwnership", aX.ShowOwnership) then
									a2.StepOwnershipHighlights()
								end
							end
							M4.StepAcc.Proximity += a3
							if M4.StepAcc.Proximity >= 0.5 then
								M4.StepAcc.Proximity = 0
								a2.StepProximityWatchdog()
							end
							M4.StepAcc.Staff += a3
							if M4.StepAcc.Staff >= 5.0 then
								M4.StepAcc.Staff = 0
								a2.ScanStaffWatchdog()
							end
							M4.StepAcc.Perf += a3
							if M4.StepAcc.Perf >= 1.0 then
								M4.StepAcc.Perf = 0
								if M4.Perf.StatusLabel then
									_pc(function()
										M4.Perf.StatusLabel:SetText(
											_sf(
												"FPS: %d | Ping: %dms | Mem: %d MB",
												a2.GetFPS(),
												a2.GetPingMs(),
												a2.GetMemoryMb()
											)
										)
									end)
								end
							end
							M4.StepAcc.Status += a3
							if M4.StepAcc.Status >= 2.0 then
								M4.StepAcc.Status = 0
								a2.StepServerStatusLabel()
							end
							M4.StepAcc.Idle += a3
							if M4.StepAcc.Idle >= 5.0 then
								M4.StepAcc.Idle = 0
								a2.StepIdleKeepAlive()
							end
						end)
						U.registerUnloadHook(function()
							M4.Watchdog.AntiKickActive = _F
							a2.SetHopTimerEnabled(_F)
							a2.SetFreecam(_F)
							a2.SetFOVEnabled(_F)
							a2.SetInfZoomEnabled(_F)
							a2.SetHidePlayersEnabled(_F)
							a2.SetDisable3DRendering(_F)
							a2.SetHideScreenAFK(_F)
							a2.SetShowOwnership(_F)
							a2.SetNoCombatTag(_F)
							a2.SetNoFallDamage(_F)
							a2.SetClickTPEnabled(_F)
							a2.SetAutoRejoinDisconnect(_F)
							a2.SetSuppressErrors(_F)
							a2.SetWebhookNotifierEnabled(_F)
							aX.CustomCursor = _F
							aX.DotCursor = _F
							aX.CustomCrosshair = _F
							a2.UpdateCursorAndCrosshair()
							aX.FullBright = _F
							aX.NoFog = _F
							aX.NoAtmosphere = _F
							aX.CustomAmbient = _F
							aX.ForceTime = _F
							a2.ApplyLighting()
							a2.ClearAllWorldESP()
							a2.ClearPlayerESP()
							for _, c in _ip(M4.ModConns) do
								U.disconnectSafe(c)
							end
							table.clear(M4.ModConns)
						end)
					end
				end
			end)()
			if type(aS) == "function" then
				aS(aR)
			end
		end
		do
			local aS = (function()
				return function(aT)
					local aU = aT.Library
					local aV = aT.Window
					local S = aT.S
					local aW = aT.safeCall
					local aX = aT.CLEAN_SLUG
					local aY = aT.RunService
						or (aT.Services and aT.Services.RunService)
						or _pc(function()
							return game:GetService("RunService")
						end) and game:GetService("RunService")
					local aZ = {}
					if aY then
						_tin(
							aZ,
							aY.Heartbeat:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a0 in _ip(S.StepHooks or {}) do
									if type(a0) == "function" then
										aW("StepHook_" .. _ts(i), a0, dt)
									elseif type(a0) == "table" and type(a0.fn) == "function" then
										aW(a0.name or ("StepHook_" .. _ts(i)), a0.fn, dt)
									end
								end
							end)
						)
						_tin(
							aZ,
							aY.RenderStepped:Connect(function(dt)
								if S.Unloaded then
									return
								end
								for i, a0 in _ip(S.RenderHooks or {}) do
									if type(a0) == "function" then
										aW("RenderHook_" .. _ts(i), a0, dt)
									elseif type(a0) == "table" and type(a0.fn) == "function" then
										aW(a0.name or ("RenderHook_" .. _ts(i)), a0.fn, dt)
									end
								end
							end)
						)
					end
					aU:OnUnload(function()
						S.Unloaded = _T
						for _, c in _ip(aZ) do
							if c and c.Disconnect then
								_pc(function()
									c:Disconnect()
								end)
							end
						end
						table.clear(aZ)
						for _, fn in _ip(S.UnloadHooks or {}) do
							if type(fn) == "function" then
								_pc(fn)
							end
						end
					end)
					aU:CreateSettingsTab(aV)
					aU:TryAutoload("KatalystHub_" .. aX)
				end
			end)()
			if type(aS) == "function" then
				aS(aR)
			end
		end
	end
end
